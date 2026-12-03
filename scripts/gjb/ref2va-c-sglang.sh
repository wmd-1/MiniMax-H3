#!/usr/bin/env bash
set -euo pipefail

# =========================
# 日志：stdout/stderr 同步写入日志文件（可用 LOG_DIR / LOG_FILE 覆盖）
# =========================
LOG_DIR="${LOG_DIR:-logs}"
LOG_NAME="${LOG_NAME:-gjb-c}"
LOG_FILE="${LOG_FILE:-${LOG_DIR}/${LOG_NAME}-$(date +%Y%m%d-%H%M%S).log}"
mkdir -p "$(dirname "${LOG_FILE}")"
exec > >(tee -a "${LOG_FILE}") 2> >(tee -a "${LOG_FILE}" >&2)
echo "[log] LOG_FILE : ${LOG_FILE}"
echo "[log] start    : $(date '+%F %T')"

command -v jq >/dev/null 2>&1 || {
  echo "需要 jq。请先安装： apt-get install -y jq  或  brew install jq"; exit 1
}

# =========================
# MiniMax-H3 sglang Ref2VA ——《2026 工会活动回顾》【C：P21–P32 → :30012】
#   三脚本并行：A P01–P11 / B P12–P20 / C P21–P32，各打一个服务实例
# =========================
#
# 源文档：scripts/H3-Ref2VA_工会活动回顾_分段提示词.md
#   32 段共 297.5s（约 4'57.5"），单段 6–13.5s，多数带小数。
#   切分：A 102s / B 91.5s / C 104s。输出名取自提示词文件名，p07.txt -> gjb_p07.mp4，互不覆盖。
#
# ⚠ 三个脚本的 SEG_IMG_BY_IDX / SEG_DUR_BY_IDX 是同一份剧本的完整 32 段映射，
#   **改一个必须同步另两个**（冒烟测试里有逐字比对断言，改漏会立刻失败）。
#
# ── 本版与前几版不同的三点 ──────────────────────────────────────────
#   1) MODEL 默认 = Pika-Labs/Pika-H3-Flex，STEPS 默认 = 6（其余参数不变）。
#   2) 每段参考图 = 人物形象图（对应 <Subject N>）+ 活动照片（对应 <Picture N>），
#      两者都进 conditions[]，且**顺序严格等于该段「上传顺序」行**：先人物后照片。
#      服务端按条件顺序解释一对多的素材标签，顺序错一位就整段串图。
#   3) 时长有小数：target.duration_seconds 原样传小数（4–15s 合规），
#      顶层 seconds 向下取整（11.5 -> 11）。文档明确生效字段是 target.duration_seconds。
#
# ⚠⚠ 中文文件名已换成 ASCII：源文档用 `姣姣.jpg`、`小鹿.png`、`主视觉.jpg`、`陈总.jpg` 等 9 个中文名，
#   URL 里带中文容易被静态服务或网关拒。本套脚本一律用下表名，**请把图片按这个名字上传**：
#     姣姣.jpg   -> jiaojiao.jpg        小鹿.png   -> xiaolu.png
#     主视觉.jpg -> main-visual.jpg     陈总.jpg   -> chen-zong.jpg
#     宋总.jpg   -> song-zong.jpg       李总.jpg   -> li-zong.jpg
#     杜总.jpg   -> du-zong.jpg         刘总.jpg   -> liu-zong.jpg
#     王总.jpg   -> wang-zong.jpg
#   活动照片 85 张本来就是 ASCII 名（1-1-1.jpg … 2-9-6.jpg），按原名上传即可。
#   默认前缀（独立子目录，避免与其他场景同名图互相覆盖）：
#     IMAGE_PREFIX 默认 = http://53.192.28.254:8210/images/gjb/
#   要换路径仍可用环境变量覆盖：IMAGE_PREFIX=http://其他/目录/  或  IMAGE_PREFIX=/abs/目录/
#
# ── 已逐段核对（32/32 通过）──────────────────────────────────────────
#   · 段内 <Subject 1..k> 连续，k == 「上传顺序」里的人物图数
#   · <Picture 1..m> 连续，m == 「上传顺序」里的活动照片数（P31 有 8 位人物、0 张照片）
#   · 每句 <d> 都有显式 (Sx)，唯一例外是 P30 收尾句 —— 剧本写明两人齐声
#     （"The two then deliver the closing line together"），故无单一说话人标签，抽取时未改写
#   · P19 / P32 为无台词段（转场与落版），<d> 数为 0，符合剧本
#   · 画面内不出现文字、配乐一律 N/A，均由剧本钉死，脚本不改
#
# ── 段号 ↔ 时长 ↔ 上传顺序（人 → 照片）───────────────────────────────
#   P01  8s    jiaojiao xiaolu                    P02  10s    jiaojiao xiaolu
#   P03  10s    jiaojiao + 1-1-1                   P04  11.5s  jiaojiao + 1-1-2
#   P05  11.5s  jiaojiao + 1-2-1,2                 P06  12.5s  jiaojiao + 1-3-1,2,3
#   P07  6s     jiaojiao + 1-3-4                   P08  8s     jiaojiao + 1-4-1,2,3
#   P09  8s     jiaojiao + 1-4-4,5,6               P10  7s     jiaojiao + 1-5-1,2,3
#   P11  9.5s   jiaojiao + 1-5-4,5,6               P12  11s    jiaojiao + 1-6-1..4
#   P13  13.5s  jiaojiao + 1-7-1..4                P14  7.5s   jiaojiao + 1-8-1..3
#   P15  11.5s  jiaojiao + 1-8-4..6                P16  11.5s  jiaojiao + 1-9-1..6
#   P17  10.5s  jiaojiao + 1-10-1..3               P18  11s    jiaojiao + 1-10-4..6
#   P19  6s     jiaojiao xiaolu                    P20  9s     xiaolu + 2-1-1..3
#   P21  7.5s   xiaolu + 2-1-4..6                  P22  8.5s   xiaolu + 2-2-1..4
#   P23  7s     xiaolu + 2-3-1,2                   P24  9s     xiaolu + 2-4-1..5
#   P25  7.5s   xiaolu + 2-5-1..4                  P26  9s     xiaolu + 2-6-1..3
#   P27  9.5s   xiaolu + 2-7-1..5                  P28  7.5s   xiaolu + 2-8-1..4
#   P29  11s    xiaolu + 2-9-1..6                  P30  12.5s  jiaojiao xiaolu main-visual
#   P31  7s     jiaojiao xiaolu chen/song/li/du/liu/wang-zong（8 张，无照片）
#   P32  8s     jiaojiao xiaolu
#
# 参考图硬性约束（迁移服务器实测）：宽高比必须落在 1:4 ~ 4:1，否则服务端直接 400。
# 本套脚本放在 scripts/gjb/，会自动切到仓库根目录执行，输出与日志都落在仓库根。
#
# 协议（sglang 服务端）：
#   POST /v1/videos (JSON body) -> 取 .id -> 轮询 GET /v1/videos/{id} -> 下载 GET /v1/videos/{id}/content
#
# 用法：
#   bash scripts/gjb/ref2va-a-sglang.sh &   # P01–P11  → :30010
#   bash scripts/gjb/ref2va-b-sglang.sh &   # P12–P20  → :30011
#   bash scripts/gjb/ref2va-c-sglang.sh &   # P21–P32  → :30012
#   # 换服务地址/端口：HOST=127.0.0.1 PORT=30021 bash scripts/gjb/ref2va-c-sglang.sh
#   # 只重跑其中几段：直接改下面「段提示词文件」处的 for i in ... 段号
#
# 其它：DURATION(未设=按段取时长；显式设定=所有段统一)
#   SHORT_EDGE(768) / ASPECT_RATIO(16:9) / SEED(3101) / HOST(127.0.0.1) / PORT(30012)
#   FLOW_SHIFT(12.0) / AUDIO_FLOW_SHIFT(3.0) / STEPS(6) / NUM_OUTPUTS(1) / MODEL(Pika-Labs/Pika-H3-Flex)
#   OUTPUT_PREFIX(gjb_)  输出名 = 前缀 + 段提示词文件名 stem，如 p07.txt -> gjb_p07.mp4
#
# 覆盖段/图/时长（高级，覆盖模式下按「位置」对应而非段号，须与段数一致）：
#   SEGMENT_FILES="a.txt b.txt"  SEGMENT_IMAGES_STR="jiaojiao.jpg xiaolu.png|jiaojiao.jpg 1-1-1.jpg"  SEGMENT_DURATIONS_STR="8|10"

HOST="${HOST:-127.0.0.1}"
PORT="${PORT:-30012}"
BASE_URL="http://${HOST}:${PORT}"

# 本脚本在 scripts/gjb/ 下；切到仓库根，保证提示词路径与输出位置跟其他场景一致
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/../.." && pwd)"
cd "${ROOT_DIR}"

MODEL="${MODEL:-Pika-Labs/Pika-H3-Flex}"
SHORT_EDGE="${SHORT_EDGE:-768}"
ASPECT_RATIO="${ASPECT_RATIO:-16:9}"
STEPS="${STEPS:-6}"
FLOW_SHIFT="${FLOW_SHIFT:-12.0}"
AUDIO_FLOW_SHIFT="${AUDIO_FLOW_SHIFT:-3.0}"
NUM_OUTPUTS="${NUM_OUTPUTS:-1}"
SEED="${SEED:-3101}"
OUTPUT_PREFIX="${OUTPUT_PREFIX:-gjb_}"
IMAGE_PREFIX="${IMAGE_PREFIX-http://53.192.28.254:8210/images/gjb/}"

# -------------------------
# 全部 32 段的参考图与时长：按「段号」索引（段号取自提示词文件名 stem）
#   顺序 = 该段「上传顺序」行：先人物图(<Subject 1..k>)，后活动照片(<Picture 1..m>)。
#   ⚠ 必须与 ref2va-b/c-sglang.sh 中的同名表保持一致。
# -------------------------
declare -A SEG_IMG_BY_IDX=(
  [1]="jiaojiao.jpg xiaolu.png"
  [2]="jiaojiao.jpg xiaolu.png"
  [3]="jiaojiao.jpg 1-1-1.jpg"
  [4]="jiaojiao.jpg 1-1-2.jpg"
  [5]="jiaojiao.jpg 1-2-1.jpg 1-2-2.jpg"
  [6]="jiaojiao.jpg 1-3-1.jpg 1-3-2.jpg 1-3-3.jpg"
  [7]="jiaojiao.jpg 1-3-4.jpg"
  [8]="jiaojiao.jpg 1-4-1.jpg 1-4-2.jpg 1-4-3.jpg"
  [9]="jiaojiao.jpg 1-4-4.jpg 1-4-5.jpg 1-4-6.jpg"
  [10]="jiaojiao.jpg 1-5-1.jpg 1-5-2.jpg 1-5-3.jpg"
  [11]="jiaojiao.jpg 1-5-4.jpg 1-5-5.jpg 1-5-6.jpg"
  [12]="jiaojiao.jpg 1-6-1.jpg 1-6-2.jpg 1-6-3.jpg 1-6-4.jpg"
  [13]="jiaojiao.jpg 1-7-1.jpg 1-7-2.jpg 1-7-3.jpg 1-7-4.jpg"
  [14]="jiaojiao.jpg 1-8-1.jpg 1-8-2.jpg 1-8-3.jpg"
  [15]="jiaojiao.jpg 1-8-4.jpg 1-8-5.jpg 1-8-6.jpg"
  [16]="jiaojiao.jpg 1-9-1.jpg 1-9-2.jpg 1-9-3.jpg 1-9-4.jpg 1-9-5.jpg 1-9-6.jpg"
  [17]="jiaojiao.jpg 1-10-1.jpg 1-10-2.jpg 1-10-3.jpg"
  [18]="jiaojiao.jpg 1-10-4.jpg 1-10-5.jpg 1-10-6.jpg"
  [19]="jiaojiao.jpg xiaolu.png"
  [20]="xiaolu.png 2-1-1.jpg 2-1-2.jpg 2-1-3.jpg"
  [21]="xiaolu.png 2-1-4.jpg 2-1-5.jpg 2-1-6.jpg"
  [22]="xiaolu.png 2-2-1.jpg 2-2-2.jpg 2-2-3.jpg 2-2-4.jpg"
  [23]="xiaolu.png 2-3-1.jpg 2-3-2.jpg"
  [24]="xiaolu.png 2-4-1.jpg 2-4-2.jpg 2-4-3.jpg 2-4-4.jpg 2-4-5.jpg"
  [25]="xiaolu.png 2-5-1.jpg 2-5-2.jpg 2-5-3.jpg 2-5-4.jpg"
  [26]="xiaolu.png 2-6-1.jpg 2-6-2.jpg 2-6-3.jpg"
  [27]="xiaolu.png 2-7-1.jpg 2-7-2.jpg 2-7-3.jpg 2-7-4.jpg 2-7-5.jpg"
  [28]="xiaolu.png 2-8-1.jpg 2-8-2.jpg 2-8-3.jpg 2-8-4.jpg"
  [29]="xiaolu.png 2-9-1.jpg 2-9-2.jpg 2-9-3.jpg 2-9-4.jpg 2-9-5.jpg 2-9-6.jpg"
  [30]="jiaojiao.jpg xiaolu.png main-visual.jpg"
  [31]="jiaojiao.jpg xiaolu.png chen-zong.jpg song-zong.jpg li-zong.jpg du-zong.jpg liu-zong.jpg wang-zong.jpg"
  [32]="jiaojiao.jpg xiaolu.png"
)
declare -A SEG_DUR_BY_IDX=(
  [1]=8 [2]=10 [3]=10 [4]=11.5 [5]=11.5 [6]=12.5 [7]=6 [8]=8 [9]=8 [10]=7 [11]=9.5
  [12]=11 [13]=13.5 [14]=7.5 [15]=11.5 [16]=11.5 [17]=10.5 [18]=11 [19]=6 [20]=9
  [21]=7.5 [22]=8.5 [23]=7 [24]=9 [25]=7.5 [26]=9 [27]=9.5 [28]=7.5 [29]=11
  [30]=12.5 [31]=7 [32]=8
)
DEFAULT_DURATION="${DEFAULT_DURATION:-10}"   # 段号不在表里时的兜底时长

# 显式覆盖（用 | 逐段给定，须与段数一致）；不覆盖则按段号查上面的表
if [ -n "${SEGMENT_IMAGES_STR:-}" ]; then
  IFS='|' read -ra SEG_IMG_LIST <<< "${SEGMENT_IMAGES_STR}"; IMG_OVERRIDE=1
else
  SEG_IMG_LIST=(); IMG_OVERRIDE=0
fi
if [ -n "${SEGMENT_DURATIONS_STR:-}" ]; then
  IFS='|' read -ra SEG_DUR_LIST <<< "${SEGMENT_DURATIONS_STR}"; DUR_OVERRIDE=1
else
  SEG_DUR_LIST=(); DUR_OVERRIDE=0
fi

# -------------------------
# 段提示词文件 —— 本脚本负责 P21–P32（下篇主体 → 片尾三幕）
# -------------------------
if [ -z "${SEGMENT_FILES:-}" ]; then
  SEGMENT_DIR="${SEGMENT_DIR:-scripts/prompts/gjb}"
  SEGMENT_FILES=()
  # 本脚本出片范围 P21–P32；只重跑失败段时临时改这里的段号（图与时长按段号自动对上，输出名不变）。
  # P01–P11 用 ref2va-a-sglang.sh，P12–P20 用 ref2va-b-sglang.sh；想一次跑完可改成 1..32。
  for i in 21 22 23 24 25 26 27 28 29 30 31 32; do
    SEGMENT_FILES+=("${SEGMENT_DIR}/p$(printf '%02d' "$i").txt")
  done
else
  # 环境里传的是空格分隔字符串（bash 数组无法经环境传递），直接切分成数组。
  # 不要对这种标量用 ${#VAR[@]} 或 ${VAR[0]}：set -u 下会报 unbound variable。
  read -ra SEGMENT_FILES <<< "${SEGMENT_FILES}"
fi

N_SEG=${#SEGMENT_FILES[@]}

if [ "$IMG_OVERRIDE" -eq 1 ] && [ "$N_SEG" -ne "${#SEG_IMG_LIST[@]}" ]; then
  echo "错误：段数(${N_SEG}) 与 SEGMENT_IMAGES_STR 的分组数(${#SEG_IMG_LIST[@]}) 不一致（用 | 分隔每段）。"
  exit 1
fi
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

# 相对文件名（非 URL/绝对/file://）拼上 IMAGE_PREFIX；已含 http/file/绝对路径的项原样保留。
prefix_dir() {
  local u="$1"
  if [ -n "${IMAGE_PREFIX}" ] && [[ "$u" != http* ]] && [[ "$u" != file://* ]] && [[ "$u" != /* ]]; then
    printf '%s%s' "${IMAGE_PREFIX%/}/" "$u"
  else
    printf '%s' "$u"
  fi
}

# 本地文件 -> file://<绝对路径>；URL / file:// 原样
to_uri() {
  local u="$1"
  if [[ "$u" == http* || "$u" == file://* ]]; then
    printf '%s' "$u"
  else
    printf 'file://%s' "$(realpath -m "$u")"
  fi
}

# 校验某段参考图是否存在（URL/file:// 跳过本地校验）
validate_images() {
  local u resolved
  for u in "$@"; do
    resolved="$(prefix_dir "$u")"
    [ -f "$resolved" ] || [[ "$resolved" == http* ]] || [[ "$resolved" == file://* ]] \
      || { echo "错误：参考图不存在（也不是 URL）：${resolved}"; exit 1; }
  done
}

# 为某段构建 conditions JSON 数组（顺序即 <Subject 1..k> 后接 <Picture 1..m>）
build_conditions() {
  local json='[]' u uri
  for u in "$@"; do
    uri="$(to_uri "$(prefix_dir "$u")")"
    json=$(printf '%s' "$json" | jq --arg uri "$uri" '. + [{type:"image", uri:$uri, role:"reference"}]')
  done
  printf '%s' "$json"
}

# 输出名由段提示词文件名推导（不用循环序号）：stem(p07.txt)=p07 -> ${OUTPUT_PREFIX}p07.mp4
seg_out() {  # $1=prompt_file
  local stem; stem="$(basename "$1")"; stem="${stem%.*}"
  printf '%s%s.mp4' "${OUTPUT_PREFIX}" "${stem}"
}

# $1=prompt_file  $2=conditions_json  $3=duration  -> stdout = body.json
#   小数时长：duration_seconds 原样传（文档认定为生效字段），顶层 seconds 取整数部分。
build_body() {
  local dur="$3" secs
  secs="${dur%%.*}"
  jq -Rs --argjson cond "$2" \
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
      task: "ref2va",
      conditions: $cond,
      target: {short_edge: $short_edge, aspect_ratio: $aspect_ratio, duration_seconds: $duration},
      num_outputs_per_prompt: $num_outputs,
      num_inference_steps: $steps,
      flow_shift: $flow_shift,
      audio_flow_shift: $audio_flow_shift,
      seed: $seed
    }' \
    "$1"
}

# 从段提示词文件名推段号：p07.txt -> 7（10# 前缀保证 08/09 不当八进制）；取不到数字时回退位置序号
seg_idx() {  # $1=prompt_file  $2=0-based position
  local stem num
  stem="$(basename "$1")"; stem="${stem%.*}"
  num="$(printf '%s' "$stem" | grep -oE '[0-9]+' | tail -1 || true)"
  if [ -n "$num" ]; then printf '%s' "$((10#$num))"; else printf '%s' "$(( $2 + 1 ))"; fi
}

# 取某段参考图（显式覆盖走位置序号，否则走段号查表）
seg_imgs() {  # $1=prompt_file  $2=0-based position
  if [ "$IMG_OVERRIDE" -eq 1 ]; then printf '%s' "${SEG_IMG_LIST[$2]}"; return; fi
  printf '%s' "${SEG_IMG_BY_IDX[$(seg_idx "$1" "$2")]:-}"
}

# 取某段时长：DURATION 全局 > SEGMENT_DURATIONS_STR 逐段 > 段号查表 > DEFAULT_DURATION
seg_dur() {  # $1=prompt_file  $2=0-based position
  local v
  if [ -n "${DURATION:-}" ]; then printf '%s' "${DURATION}"; return; fi
  if [ "$DUR_OVERRIDE" -eq 1 ]; then printf '%s' "${SEG_DUR_LIST[$2]}"; return; fi
  v="${SEG_DUR_BY_IDX[$(seg_idx "$1" "$2")]:-}"
  printf '%s' "${v:-$DEFAULT_DURATION}"
}

echo "========================================"
echo "MiniMax-H3 sglang Ref2VA ——《工会活动回顾》C（P21–P32 → ${BASE_URL}）"
echo "========================================"

TOTAL_DUR=0
for ((s=0; s<N_SEG; s++)); do
  _d="$(seg_dur "${SEGMENT_FILES[s]}" "$s")"; TOTAL_DUR=$((TOTAL_DUR + ${_d%%.*}))
done

echo "Server     : ${BASE_URL}"
echo "Model      : ${MODEL}   Steps: ${STEPS}"
echo "ImagePrefix: ${IMAGE_PREFIX:-<空/相对当前目录>}"
if [ -n "${DURATION:-}" ]; then
  echo "Duration   : ${DURATION}s/段（已由 DURATION 全局覆盖，合计约 ${TOTAL_DUR}s）"
else
  echo "Duration   : 逐段取值（本脚本约 ${TOTAL_DUR}s / ${N_SEG} 段；全片 32 段=297.5s，小数向下取整计）"
fi
echo "Aspect     : ${ASPECT_RATIO}  ShortEdge: ${SHORT_EDGE}"
echo "Flow/Seed  : ${FLOW_SHIFT}/${AUDIO_FLOW_SHIFT}  Seed: ${SEED}  Out: ${OUTPUT_PREFIX}<段名>.mp4"
echo "Log file   : ${LOG_FILE}"
echo "段数       : ${N_SEG}"
echo "----------------------------------------"
for ((s=0; s<N_SEG; s++)); do
  _imgs_i="$(seg_imgs "${SEGMENT_FILES[s]}" "$s")"
  read -ra _chk <<< "${_imgs_i}"
  printf '  %-4s %5ss  %-20s <- %s  参考图 %s 张\n' \
    "P$(printf '%02d' "$(seg_idx "${SEGMENT_FILES[s]}" "$s")")" "$(seg_dur "${SEGMENT_FILES[s]}" "$s")" \
    "$(seg_out "${SEGMENT_FILES[s]}")" "${SEGMENT_FILES[s]}" "${#_chk[@]}"
done
echo "========================================"

# 全量参考图校验（缺图/查不到段号对应图则立即中止）
for ((s=0; s<N_SEG; s++)); do
  _imgs_i="$(seg_imgs "${SEGMENT_FILES[s]}" "$s")"
  if [ -z "${_imgs_i// /}" ]; then
    echo "错误：${SEGMENT_FILES[s]} 未解析到参考图（段号 $(seg_idx "${SEGMENT_FILES[s]}" "$s") 不在内置表里）。"
    echo "      请用 SEGMENT_IMAGES_STR=\"图1 图2|图3\" 显式指定每段参考图。"
    exit 1
  fi
  read -ra _imgs <<< "${_imgs_i}"
  validate_images "${_imgs[@]}"
done

# =========================
# 韧性配置（可被环境变量覆盖）
#   服务端最终会把视频生成到磁盘，但 scheduler/client 有约 100 分钟超时，到时标 failed。
#     - 状态 failed/超时但服务端在线 → 不重提（会重复生成），继续等落盘（url/content）。
#     - 仅当服务端真挂了（job 丢失，拿不到状态）→ 才重提该段。
#   真实请求错误（如 400 参考图比例不合规）不靠重试自愈，直接放弃该段并打印返回体。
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

# 单段生成（韧性版）。$1=prompt_file $2=conditions_json $3=output $4=duration
gen_one() {
  local pf="$1" cond_json="$2" out="$3" dur="$4"
  local vid="" st="" elapsed=0 http_code="" resubmits=0

  while true; do
    if ! wait_for_server; then
      echo "    [fatal] 等待服务端超时，放弃段：${pf}"
      return 1
    fi

    if [ -z "$vid" ]; then
      build_body "$pf" "$cond_json" "$dur" > "$TMPD/body.json"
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
  imgs_i="$(seg_imgs "${SEGMENT_FILES[s]}" "$s")"
  read -ra _imgs <<< "${imgs_i}"
  cond_json="$(build_conditions "${_imgs[@]}")"
  echo "[P$(printf '%02d' "$(seg_idx "${SEGMENT_FILES[s]}" "$s")")] ${out} (${dur}s) <- ${SEGMENT_FILES[s]}   (参考图 ${#_imgs[@]} 张  开始 $(date '+%F %T'))"
  if gen_one "${SEGMENT_FILES[s]}" "${cond_json}" "${out}" "${dur}"; then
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
  echo "C（P21–P32）${N_SEG} 段完成："
  for o in "${OUT_FILES[@]}"; do echo "  ${o}"; done
  echo "  与 A（P01–P11）、B（P12–P20）的产物按 p01..p32 顺序合并后再 concat。"
else
  echo "完成，但以下段失败：${FAILED[*]}"
  echo "  可单独重跑对应段（输出名跟段提示词文件名走，不会错位）：SEGMENT_FILES=<该段.txt> bash $0"
  echo "  若出现 HTTP 400，优先查参考图宽高比是否在 1:4~4:1、URL 是否可被服务端取到。"
fi
echo "========================================"
echo "[log] end      : $(date '+%F %T')"
