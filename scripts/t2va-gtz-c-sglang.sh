#!/usr/bin/env bash
set -euo pipefail

# =========================
# 日志：stdout/stderr 同步写入日志文件（可用 LOG_DIR / LOG_FILE 覆盖）
# =========================
LOG_DIR="${LOG_DIR:-logs}"
LOG_NAME="${LOG_NAME:-$(basename "$0" .sh)}"
LOG_FILE="${LOG_FILE:-${LOG_DIR}/${LOG_NAME}-$(date +%Y%m%d-%H%M%S).log}"
mkdir -p "$(dirname "${LOG_FILE}")"
exec > >(tee -a "${LOG_FILE}") 2> >(tee -a "${LOG_FILE}" >&2)
echo "[log] LOG_FILE : ${LOG_FILE}"
echo "[log] start    : $(date '+%F %T')"

command -v jq >/dev/null 2>&1 || {
  echo "需要 jq。请先安装： apt-get install -y jq  或  brew install jq"; exit 1
}

# =========================
# MiniMax-H3 sglang T2VA ——《柜台债业务竞赛宣传视频》【C：段18–25 → :30012】
#   三脚本并行：A 段1–8(70s) / B 段9–17(74s) / C 段18–25(80s)，各打一个服务实例
# =========================
#
# 源文档：scripts/柜台债业务竞赛宣传视频_T2VA分段提示词.md
#   25 段 / 224s（3'44"），逐段时长 6–12s。T2VA 纯文本模式，无参考图。
#
# ⚠ 与 Ref2VA 脚本的唯一本质差异：请求体 task="t2va" 且 conditions=[]（不上传任何参考图）。
#   三段提示词已按源 md 的 ```text 围栏逐字抽取到 scripts/prompts/gtz/segN.txt。
#
# ⚠ 三个脚本的 SEG_DUR_BY_IDX 是同一份剧本的完整 25 段时长表，
#   **改一个必须同步另三个**（冒烟测试里有逐字比对断言，改漏会立刻失败）。
#   之所以按段号查表而不是按循环序号：重跑任意子集（如只跑 seg8、seg9）时长也不错位。
#
# ── 切分与时长 ──────────────────────────────────────────────────────
#   A 段1–8  = 9+12+10+6+8+7+8+10        = 70s（开篇·观大势 + 谋布局）
#   B 段9–17 = 6+12+6+8+7+8+7+10+10      = 74s（走出去 + 精服务 + 强练兵）
#   C 段18–25= 12+7+9+8+10+11+11+12      = 80s（强练兵尾 + 破难题 + 收官升华）
#   合计 224s，与源文档声明总时长一致。
#
# ── 图片前缀 ────────────────────────────────────────────────────────
#   IMAGE_PREFIX 默认独立子目录 gtz/（与其他场景隔离，避免同名图串台）：
#     IMAGE_PREFIX 默认 = http://53.192.28.254:8210/images/gtz/
#   本片为 T2VA，不上传参考图，conditions 恒为 []；该前缀仅作统一约定保留，
#   若日后要混入参考图可沿用。可用环境变量覆盖：IMAGE_PREFIX=http://其他/目录/
#
# ⚠ 画幅：源文档未写明比例，三个脚本一律默认 16:9；若改竖屏必须 A/B/C 一起改，否则无法 concat。
#
# 协议（sglang 服务端）：
#   POST /v1/videos (JSON body) -> 取 .id -> 轮询 GET /v1/videos/{id} -> 下载 GET /v1/videos/{id}/content
#   请求体要点：task="t2va"，conditions=[]，target.duration_seconds 取逐段真实秒数（4–15s），
#               顶层 seconds 取整数（向下取整）。
#
# 用法（三个终端/后台并跑，各占一个端口）：
#   bash scripts/t2va-gtz-a-sglang.sh &   # 段1–8   → :30010
#   bash scripts/t2va-gtz-b-sglang.sh &   # 段9–17  → :30011
#   bash scripts/t2va-gtz-c-sglang.sh &   # 段18–25 → :30012
#   # 换服务地址/端口：HOST=127.0.0.1 PORT=30021 bash scripts/t2va-gtz-a-sglang.sh
#   # 只重跑其中几段：直接改下面「段提示词文件」处的 for i in ... 段号
#
# ⚠ 端口 30010–30012 与《惠民贷风波》《工会活动回顾》《信用卡逾期》等场景的默认端口相同：
#   同一时刻只跑一个场景没问题；两个场景要同时跑时，请把其中一个换端口。
#
# 其它：DURATION(未设=按段取时长；显式设定=所有段统一)
#   SHORT_EDGE(768) / ASPECT_RATIO(16:9) / SEED(3101) / HOST(127.0.0.1) / PORT(30010)
#   FLOW_SHIFT(12.0) / AUDIO_FLOW_SHIFT(3.0) / STEPS(50) / NUM_OUTPUTS(1) / MODEL(MiniMaxAI/MiniMax-H3)
#   OUTPUT_PREFIX(gtz_)  输出名 = 前缀 + 段提示词文件名 stem，如 seg6.txt -> gtz_seg6.mp4
#
# 覆盖段/时长（高级，须与段数一致）：
#   SEGMENT_FILES="a.txt b.txt"  SEGMENT_DURATIONS_STR="15|15"

HOST="${HOST:-127.0.0.1}"
PORT="${PORT:-30012}"
BASE_URL="http://${HOST}:${PORT}"

MODEL="${MODEL:-MiniMaxAI/MiniMax-H3}"
SHORT_EDGE="${SHORT_EDGE:-768}"
ASPECT_RATIO="${ASPECT_RATIO:-16:9}"
STEPS="${STEPS:-50}"
FLOW_SHIFT="${FLOW_SHIFT:-12.0}"
AUDIO_FLOW_SHIFT="${AUDIO_FLOW_SHIFT:-3.0}"
NUM_OUTPUTS="${NUM_OUTPUTS:-1}"
SEED="${SEED:-3101}"
OUTPUT_PREFIX="${OUTPUT_PREFIX:-gtz_}"
IMAGE_PREFIX="${IMAGE_PREFIX-http://53.192.28.254:8210/images/gtz/}"

# -------------------------
# 全部 25 段的时长：按「段号」索引（段号取自提示词文件名 stem）
#   ⚠ 必须与 t2va-gtz-b/c-sglang.sh 中的同名表保持一致。
# -------------------------
declare -A SEG_DUR_BY_IDX=(
  [1]=9 [2]=12 [3]=10 [4]=6 [5]=8 [6]=7 [7]=8 [8]=10
  [9]=6 [10]=12 [11]=6 [12]=8 [13]=7 [14]=8 [15]=7 [16]=10 [17]=10
  [18]=12 [19]=7 [20]=9 [21]=8 [22]=10 [23]=11 [24]=11 [25]=12
)
DEFAULT_DURATION="${DEFAULT_DURATION:-10}"   # 段号不在表里时的兜底时长

# 显式覆盖（用 | 逐段给定，须与段数一致）；不覆盖则按段号查上面的表
if [ -n "${SEGMENT_DURATIONS_STR:-}" ]; then
  IFS='|' read -ra SEG_DUR_LIST <<< "${SEGMENT_DURATIONS_STR}"; DUR_OVERRIDE=1
else
  SEG_DUR_LIST=(); DUR_OVERRIDE=0
fi

# -------------------------
# 段提示词文件 —— 本脚本负责 段18–25（强练兵尾 → 破难题 → 收官升华）
# -------------------------
if [ -z "${SEGMENT_FILES:-}" ]; then
  SEGMENT_DIR="${SEGMENT_DIR:-scripts/prompts/gtz}"
  SEGMENT_FILES=()
  # 本脚本出片范围 段18–25；只重跑失败段时临时改这里的段号（时长按段号自动对上，输出名不变）。
  # 段1–8 用 -a，段9–17 用 -b；想一次跑完可改成 1..25。
  for i in 18 19 20 21 22 23 24 25; do SEGMENT_FILES+=("${SEGMENT_DIR}/seg${i}.txt"); done
else
  # 环境里传的是空格分隔字符串（bash 数组无法经环境传递），直接切分成数组。
  # 不要对这种标量用 ${#VAR[@]} 或 ${VAR[0]}：set -u 下会报 unbound variable。
  read -ra SEGMENT_FILES <<< "${SEGMENT_FILES}"
fi

N_SEG=${#SEGMENT_FILES[@]}

if [ "$DUR_OVERRIDE" -eq 1 ] && [ "$N_SEG" -ne "${#SEG_DUR_LIST[@]}" ]; then
  echo "错误：段数(${N_SEG}) 与 SEGMENT_DURATIONS_STR 的个数(${#SEG_DUR_LIST[@]}) 不一致（用 | 分隔每段）。"
  exit 1
fi

for f in "${SEGMENT_FILES[@]}"; do
  [ -f "$f" ] || { echo "错误：段提示词文件不存在：$f"; exit 1; }
done

TMPD="$(mktemp -d)"
cleanup() { rm -rf "$TMPD"; }
trap cleanup EXIT

# 输出名由段提示词文件名推导（不用循环序号）：stem(seg2.txt)=seg2 -> ${OUTPUT_PREFIX}seg2.mp4
seg_out() {  # $1=prompt_file
  local stem; stem="$(basename "$1")"; stem="${stem%.*}"
  printf '%s%s.mp4' "${OUTPUT_PREFIX}" "${stem}"
}

# 从段提示词文件名推段号：seg2.txt -> 2；取不到数字时回退为位置序号
seg_idx() {  # $1=prompt_file  $2=0-based position
  local stem num
  stem="$(basename "$1")"; stem="${stem%.*}"
  num="$(printf '%s' "$stem" | grep -oE '[0-9]+' | tail -1 || true)"
  if [ -n "$num" ]; then printf '%s' "$((10#$num))"; else printf '%s' "$(( $2 + 1 ))"; fi
}

# 取某段时长：DURATION 全局 > SEGMENT_DURATIONS_STR 逐段 > 段号查表 > DEFAULT_DURATION
seg_dur() {  # $1=prompt_file  $2=0-based position
  local v
  if [ -n "${DURATION:-}" ]; then printf '%s' "${DURATION}"; return; fi
  if [ "$DUR_OVERRIDE" -eq 1 ]; then printf '%s' "${SEG_DUR_LIST[$2]}"; return; fi
  v="${SEG_DUR_BY_IDX[$(seg_idx "$1" "$2")]:-}"
  printf '%s' "${v:-$DEFAULT_DURATION}"
}

# T2VA 请求体：task="t2va"、conditions=[]；提示词整段从文件读入。
build_body() {
  local dur="$3" secs
  secs="${dur%%.*}"
  jq -Rs \
    --arg model "$MODEL" \
    --argjson seconds "$secs" \
    --argjson short_edge "$SHORT_EDGE" \
    --arg aspect_ratio "$ASPECT_RATIO" \
    --argjson duration "$dur" \
    --argjson steps "$STEPS" \
    --argjson flow_shift "$FLOW_SHIFT" \
    --argjson audio_flow_shift "$AUDIO_FLOW_SHIFT" \
    --argjson num_outputs "$NUM_OUTPUTS" \
    --argjson seed "$SEED" \
    '{
      model: $model,
      prompt: .,
      seconds: $seconds,
      task: "t2va",
      conditions: [],
      target: {short_edge: $short_edge, aspect_ratio: $aspect_ratio, duration_seconds: $duration},
      num_outputs_per_prompt: $num_outputs,
      num_inference_steps: $steps,
      flow_shift: $flow_shift,
      audio_flow_shift: $audio_flow_shift,
      seed: $seed
    }' \
    "$1"
}

echo "========================================"
echo "MiniMax-H3 sglang T2VA ——《柜台债业务竞赛宣传视频》C（段18–25 → ${BASE_URL}）"
echo "========================================"

TOTAL_DUR=0
for ((s=0; s<N_SEG; s++)); do
  _d="$(seg_dur "${SEGMENT_FILES[s]}" "$s")"; TOTAL_DUR=$((TOTAL_DUR + ${_d%%.*}))
done

echo "Server     : ${BASE_URL}"
echo "Model      : ${MODEL}"
echo "Task       : t2va (no reference images, conditions=[])"
echo "ImagePrefix: ${IMAGE_PREFIX:-<空>}（T2VA 不送图，仅作约定保留）"
if [ -n "${DURATION:-}" ]; then
  echo "Duration   : ${DURATION}s/段（已由 DURATION 全局覆盖，合计 ${TOTAL_DUR}s）"
else
  echo "Duration   : 逐段取值（本脚本合计 ${TOTAL_DUR}s / ${N_SEG} 段；全片 25 段=224s）"
fi
echo "Aspect     : ${ASPECT_RATIO}  ShortEdge: ${SHORT_EDGE}"
echo "Steps/Flow : ${STEPS}/${FLOW_SHIFT}/${AUDIO_FLOW_SHIFT}  Seed: ${SEED}  Out: ${OUTPUT_PREFIX}<段名>.mp4"
echo "Log file   : ${LOG_FILE}"
echo "段数       : ${N_SEG}"
echo "----------------------------------------"
for ((s=0; s<N_SEG; s++)); do
  printf '  段%-3s %3ss  %-22s <- %s\n' \
    "$(seg_idx "${SEGMENT_FILES[s]}" "$s")" "$(seg_dur "${SEGMENT_FILES[s]}" "$s")" \
    "$(seg_out "${SEGMENT_FILES[s]}")" "${SEGMENT_FILES[s]}"
done
echo "========================================"

# =========================
# 韧性配置（可被环境变量覆盖）
#   服务端最终会把视频生成到磁盘，但 scheduler/client 有约 100 分钟超时，到时标 failed。
#     - 状态 failed/超时但服务端在线 → 不重提（会重复生成），继续等落盘（url/content）。
#     - 仅当服务端真挂了（job 丢失，拿不到状态）→ 才重提该段。
#   真实请求错误（如 400）不靠重试自愈，直接放弃该段并打印返回体。
# =========================
MAX_RETRIES="${MAX_RETRIES:-5}"
POLL_INTERVAL="${POLL_INTERVAL:-5}"
POLL_TIMEOUT="${POLL_TIMEOUT:-14400}"
SERVER_WAIT_RETRIES="${SERVER_WAIT_RETRIES:-90}"
SERVER_WAIT_INTERVAL="${SERVER_WAIT_INTERVAL:-10}"
DOWNLOAD_TIMEOUT="${DOWNLOAD_TIMEOUT:-10800}"

echo "韧性配置   : 单段轮询上限 ${POLL_TIMEOUT}s / 下载上限 ${DOWNLOAD_TIMEOUT}s / 重提上限 ${MAX_RETRIES} 次"

wait_for_server() {
  local i
  for ((i=1; i<=SERVER_WAIT_RETRIES; i++)); do
    if curl -sS -o /dev/null -w '%{http_code}' --max-time 10 "${BASE_URL}/health" 2>/dev/null | grep -q 200; then
      return 0
    fi
    echo "    [wait] 服务端未就绪（${i}/${SERVER_WAIT_RETRIES}），${SERVER_WAIT_INTERVAL}s 后重试..."
    sleep "$SERVER_WAIT_INTERVAL"
  done
  return 1
}

echo "[0/${N_SEG}] 等待服务端就绪（最长约 $((SERVER_WAIT_RETRIES*SERVER_WAIT_INTERVAL/60))min）..."
if ! wait_for_server; then
  echo "  [warn] 启动检查：服务端在等待期内未就绪，仍会逐段重试。"
fi

download_video() {  # $1=vid $2=out
  local vid="$1" out="$2" url
  url=$(jq -r '.url // empty' "$TMPD/job_${vid}.json" 2>/dev/null || true)
  if [ -n "$url" ]; then
    echo "    下载 url: ${url}"
    if curl -sS -L --max-time "${DOWNLOAD_TIMEOUT}" "$url" -o "${out}" 2>/dev/null; then
      [ -s "${out}" ] && return 0
    fi
  fi
  echo "    下载 content 端点..."
  if curl -sS -X GET --max-time "${DOWNLOAD_TIMEOUT}" "${BASE_URL}/v1/videos/${vid}/content" -o "${out}" 2>/dev/null; then
    [ -s "${out}" ] && return 0
  fi
  return 1
}

# 单段生成（韧性版）。$1=prompt_file $2=output $3=duration
gen_one() {
  local pf="$1" out="$2" dur="$3"
  local vid="" st="" elapsed=0 http_code="" resubmits=0

  while true; do
    if ! wait_for_server; then
      echo "    [fatal] 等待服务端超时，放弃段：${pf}"
      return 1
    fi

    if [ -z "$vid" ]; then
      build_body "$pf" "" "$dur" > "$TMPD/body.json"
      http_code=$(curl -sS -o "$TMPD/resp_body.bin" -w '%{http_code}' --max-time 120 \
        -X POST "${BASE_URL}/v1/videos" \
        --header 'Content-Type: application/json' \
        --data-binary @"$TMPD/body.json" 2>/dev/null || echo "000")
      echo "    POST /v1/videos -> HTTP ${http_code}"
      if [ "$http_code" != "200" ] && [ "$http_code" != "201" ]; then
        echo "    ---- 服务端返回体（错误原因）----"
        cat "$TMPD/resp_body.bin" 2>/dev/null; echo
        echo "    [fatal] 提交被拒（HTTP ${http_code}），放弃本段（真实请求错误不靠重试自愈）。"
        return 1
      fi
      vid=$(jq -er '.id' "$TMPD/resp_body.bin" 2>/dev/null || true)
      if [ -z "$vid" ]; then
        echo "    [warn] 响应缺少 id，稍后重试提交..."
        sleep 3
        continue
      fi
      echo "    job id: ${vid}"
      elapsed=0
    fi

    if ! curl -sS --max-time 30 "${BASE_URL}/v1/videos/${vid}" -o "$TMPD/job_${vid}.json" 2>/dev/null; then
      if [ "$resubmits" -ge "$MAX_RETRIES" ]; then
        echo "    [fatal] 服务端反复掉线，重提已达 ${MAX_RETRIES} 次，放弃本段。"
        return 1
      fi
      resubmits=$((resubmits + 1))
      echo "    [warn] 轮询失败（服务端掉线），job 丢失，将重提（${resubmits}/${MAX_RETRIES}）..."
      vid=""
      sleep 5
      continue
    fi

    st=$(jq -r '.status // empty' "$TMPD/job_${vid}.json" 2>/dev/null || true)
    echo "    status: ${st}  (已等 ${elapsed}s)"

    case "$st" in
      completed)
        if download_video "$vid" "$out"; then
          echo "    ✓ 下载成功：${out}"
          return 0
        fi
        echo "    [warn] completed 但下载失败，继续尝试下载..."
        sleep "$POLL_INTERVAL"; elapsed=$((elapsed + POLL_INTERVAL))
        if [ "$elapsed" -ge "$POLL_TIMEOUT" ]; then
          echo "    [fail] 等待 ${POLL_TIMEOUT}s 后仍无法下载，放弃本段。"
          return 1
        fi
        ;;
      failed|error|cancelled)
        if download_video "$vid" "$out"; then
          echo "    ✓ 兜底拿到视频（尽管 status=${st}）：${out}"
          return 0
        fi
        echo "    [warn] status=${st} 但暂无可下载视频；服务端仍在，继续等待（不重提）..."
        sleep "$POLL_INTERVAL"; elapsed=$((elapsed + POLL_INTERVAL))
        if [ "$elapsed" -ge "$POLL_TIMEOUT" ]; then
          echo "    [fail] 等待 ${POLL_TIMEOUT}s 后仍为 ${st} 且无视频，放弃本段。"
          return 1
        fi
        ;;
      *)
        sleep "$POLL_INTERVAL"; elapsed=$((elapsed + POLL_INTERVAL))
        if [ "$elapsed" -ge "$POLL_TIMEOUT" ]; then
          echo "    [fail] 轮询超时 ${POLL_TIMEOUT}s（状态仍为 ${st}），放弃本段。"
          return 1
        fi
        ;;
    esac
  done
}

# ===== 主循环：任一段失败也不中止整个脚本 =====
FAILED=()
OUT_FILES=()
for ((s=0; s<N_SEG; s++)); do
  out="$(seg_out "${SEGMENT_FILES[s]}")"
  dur="$(seg_dur "${SEGMENT_FILES[s]}" "$s")"
  echo "[$((s+1))/${N_SEG}] ${out} (${dur}s) <- ${SEGMENT_FILES[s]}  开始 $(date '+%F %T')"
  if gen_one "${SEGMENT_FILES[s]}" "${out}" "${dur}"; then
    ls -lh "${out}" 2>/dev/null || true
    echo "    完成时刻: $(date '+%F %T')"
    OUT_FILES+=("${out}")
  else
    echo "  !!! ${out} 最终失败（$(date '+%F %T')），继续下一段..."
    FAILED+=("${out}")
  fi
done

echo
echo "========================================"
if [ "${#FAILED[@]}" -eq 0 ]; then
  echo "C（段18–25）${N_SEG} 段完成："
  for o in "${OUT_FILES[@]}"; do echo "  ${o}"; done
  echo "  注：与 B（段9–17）、C（段18–25）的产物按 seg1..seg25 顺序合并后再 concat。"
else
  echo "完成，但以下段失败：${FAILED[*]}"
  echo "  可单独重跑对应段（输出名跟段提示词文件名走，不会错位）：SEGMENT_FILES=<该段.txt> bash $0"
fi
echo "========================================"
echo "[log] end      : $(date '+%F %T')"
