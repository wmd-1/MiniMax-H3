#!/bin/sh
# pika-h3-flex 掉线取证监控（每个 docker-compose.x.yml 自带一个 monitor 服务，
# 各盯各的实例：compose.0 → video-p-0，compose.1 → video-p-1，以此类推）
#
# 产物：$LOG_DIR/<MONITOR_TAG>-<监控开始时间>.log
#   例：/model_nas/models/wmd/lh/monitor_logs/docker-compose.1.yml-20261201-153000.log
#   - 启动时的 docker / 内核 / 容器清单快照
#   - 目标容器的 stdout+stderr 实时跟随（docker logs -f --timestamps，容器重启后自动续接）
#   - 目标容器的 docker events（start / die / kill / oom / health_status / restart…）
#   - 每 MONITOR_INTERVAL 秒的资源快照：docker stats + 宿主 /proc/meminfo
#   - 每次日志流断开（= 容器退出或被重启）时的取证块：
#       State 全字段 + 最近健康检查原始输出 + 内核 dmesg（OOM-Kill / GPU Xid / 掉卡）
#   - 内核消息实时跟随（/dev/kmsg，需要 privileged: true）
#
# 全程只读 docker.sock，不启动、不重启、不改动任何容器。

set -u

LOG_DIR=${LOG_DIR:-/monitor_logs}
# 每个实例一个监控容器，默认只盯自己那一个（compose 里显式传 MONITOR_TARGETS）
TARGETS=${MONITOR_TARGETS:-video-p-0}
INTERVAL=${MONITOR_INTERVAL:-30}
# 文件名前缀，由 compose 传入，如 docker-compose.1.yml
TAG=${MONITOR_TAG:-monitor}

mkdir -p "$LOG_DIR" 2>/dev/null

# 文件名 = <compose 文件名>-<监控开始运行的时间>
STAMP=$(date '+%Y%m%d-%H%M%S')
LOG="$LOG_DIR/$TAG-$STAMP.log"

# 写不进去就立刻失败退出（容器会显示 Restarting + docker logs 里有原因），
# 否则会静默地一条日志都留不下来，等于白监控。
if ! ( : >> "$LOG" ) 2>/dev/null; then
  echo "FATAL: 无法写入 $LOG" >&2
  echo "  容器用户：uid=$(id -u) gid=$(id -g) $LOG_DIR 属主/权限：$(ls -ld "$LOG_DIR" 2>&1)" >&2
  echo "  处理：在宿主上用有权限的账号 mkdir -p 该目录，或用 MONITOR_UID/MONITOR_GID 指定 uid:gid；" >&2
  echo "        NAS 走 NFS root_squash 时容器 root 会被映射成 nobody，必须改成宿主真实 uid。" >&2
  exit 78
fi

# 纯离线部署下 monitor 复用宿主机的 docker CLI（把 /usr/bin/docker 挂进来），
# 挂错路径会得到一个空目录，命令存在但执行不了。这里先验证，避免容器“看着在跑”
# 却一条日志都采不到。
if ! docker version >/dev/null 2>&1; then
  echo "FATAL: 容器内无法使用 docker 客户端 / 连不上 docker.sock" >&2
  echo "  找到的 docker：$(command -v docker 2>&1)" >&2
  echo "  处理：1) 宿主机 which docker，把该路径通过 MONITOR_DOCKER_BIN 指过来" >&2
  echo "        2) 确认 /var/run/docker.sock 已挂载且可读" >&2
  exit 79
fi

say() {
  printf '%s | %s\n' "$(date '+%F %T')" "$*" >> "$LOG"
}

# docker logs 自带 --timestamps，这里只加容器标签
relay_tag() {
  tag=$1
  while IFS= read -r line; do
    printf '[%s] %s\n' "$tag" "$line" >> "$LOG"
  done
}

# 没有自带时间戳的流（docker events / kmsg），补上本地时间
relay_tag_ts() {
  tag=$1
  while IFS= read -r line; do
    printf '%s [%s] %s\n' "$(date '+%F %T')" "$tag" "$line" >> "$LOG"
  done
}

inspect_fmt() {
  docker inspect -f "$2" "$1" 2>/dev/null
}

# 容器退出（日志流断开）时的取证块
state_report() {
  c=$1
  why=$2
  say "==================== [$c] $why ===================="
  docker inspect -f '状态 status={{.State.Status}} running={{.State.Running}} exitCode={{.State.ExitCode}} oomKilled={{.State.OOMKilled}} restartCount={{.RestartCount}} startedAt={{.State.StartedAt}} finishedAt={{.State.FinishedAt}} error={{.State.Error}}' "$c" 2>/dev/null >> "$LOG"
  docker inspect -f '{{with .State.Health}}健康 {{.Status}} 连续失败={{.FailingStreak}}{{end}}' "$c" 2>/dev/null >> "$LOG"
  # 最近几次健康探针的原始输出（最后一行就是最近一次的报错）
  docker inspect -f '{{range .State.Health.Log}}  探针 {{.Start}} exit={{.ExitCode}} {{.Output}}{{end}}' "$c" 2>/dev/null | tail -n 12 | relay_tag "$c|health"
  # 内核侧的真实死因：OOM-Kill、GPU Xid、NVRM 掉卡
  dmesg 2>/dev/null | grep -iE 'xid|out of memory|oom|killed process|nvidia|nvrm|fallen off' | tail -n 30 | relay_tag "$c|dmesg"
  dmesg 2>/dev/null | tail -n 20 | relay_tag "$c|dmesg-tail"
  say "==================== [$c] 取证结束 ===================="
}

# 等容器处于 running（含「还没创建」的情况），期间每 2 分钟留一行心跳
wait_running() {
  c=$1
  n=0
  while :; do
    if [ "$(inspect_fmt "$c" '{{.State.Running}}')" = "true" ]; then
      return 0
    fi
    n=$((n + 1))
    if [ $((n % 24)) -eq 0 ]; then
      st=$(inspect_fmt "$c" '{{.State.Status}}')
      say "worker[$c] 容器未运行（${st:-尚未创建}），已等 $((n * 5))s，继续等…"
    fi
    sleep 5
  done
}

watch_target() {
  c=$1
  say "worker[$c] 已启动，等待容器出现…"
  n=0
  while ! docker inspect "$c" >/dev/null 2>&1; do
    n=$((n + 1))
    if [ $((n % 60)) -eq 0 ]; then
      say "worker[$c] 容器还不存在，继续等（$((n * 5))s）…"
    fi
    sleep 5
  done
  say "worker[$c] 容器已存在，开始采集日志与事件"

  # 事件流：只订阅这一个容器（流断开就重连，否则 dockerd 重启后从此再也收不到事件）
  (
    while :; do
      docker events \
        --filter type=container \
        --filter "container=$c" \
        --format "{{.Time}} {{.Action}} name={{.Actor.Attributes.name}} exitCode={{.Actor.Attributes.exitCode}} image={{.Actor.Attributes.image}}" \
        2>&1 | relay_tag_ts "$c|event"
      sleep 5
    done
  ) &

  since=""
  while :; do
    wait_running "$c"
    say "worker[$c] 开始跟随日志${since:+（自 $since 起）}"
    if [ -n "$since" ]; then
      docker logs --timestamps --since "$since" -f "$c" 2>&1 | relay_tag "$c|log"
    else
      docker logs --timestamps -f "$c" 2>&1 | relay_tag "$c|log"
    fi
    # 流断开 = 容器退出/被重启：先取证，再从断开时刻续接（避免重复刷历史日志）
    # 必须用 epoch 秒：docker --since 对不带时区的字符串按「本机时区」解析，
    # 这里若写 UTC 就会被当成 +08:00 的时刻再减 8 小时，每次重启回放 8 小时旧日志。
    since=$(date '+%s')
    state_report "$c" "日志流断开（容器退出或重启）"
    sleep 3
  done
}

# 周期资源快照：宿主内存 + 各容器 CPU/内存 + 状态
sampler() {
  sleep 5
  while :; do
    sleep "$INTERVAL"
    say "-------- 资源快照（间隔 ${INTERVAL}s） --------"
    awk '/^(MemTotal|MemAvailable|CommitLimit|Committed_AS)/ {printf "  宿主内存 %-12s %d MiB\n", $1, $2 / 1024}' /proc/meminfo >> "$LOG"
    if [ -n "$TARGETS" ]; then
      docker stats --no-stream --format '  stats {{.Name}} cpu={{.CPUPerc}} mem={{.MemUsage}}' $TARGETS 2>/dev/null | relay_tag "stats"
    fi
    for c in $TARGETS; do
      st=$(docker inspect -f '状态={{.State.Status}} restart={{.RestartCount}} oom={{.State.OOMKilled}} exit={{.State.ExitCode}}' "$c" 2>/dev/null)
      if [ -n "$st" ]; then
        printf '  %-10s %s\n' "$c" "$st" >> "$LOG"
      fi
    done
  done
}

say "=================================================================="
say "pika-h3-flex 监控启动（$TAG）→ $LOG"
say "本地时间：$(date '+%F %T %Z')    UTC：$(date -u '+%F %T')"
say "内核：$(uname -a)"
say "docker：$(docker version --format '{{.Server.Version}}' 2>/dev/null || echo '无法连接 docker.sock')"
say "目标容器：$TARGETS"
say "快照间隔：${INTERVAL}s"
say "------------------------------------------------------------------"
for c in $TARGETS; do
  docker ps -a --filter "name=^${c}$" --format '  {{.Names}}\t{{.Status}}\t{{.Image}}' 2>/dev/null >> "$LOG"
done
say "=================================================================="

# 内核消息实时跟随（GPU Xid / OOM-Kill 都在这里），没有就退化为退出时抓 dmesg
# 注意：每次 open /dev/kmsg 都从 ring buffer 最早一条开始回放，直接 cat 会把整段
# 开机日志灌进文件（多个监控就是多份）。kmsg 每行第 2 个字段是「开机以来的微秒
# 数」，这里只保留启动这一刻之后产生的行；启动前的旧 Xid 由 state_report 里的
# dmesg 兜底抓取。
if [ -e /dev/kmsg ] && [ ! -d /dev/kmsg ]; then
  t0=$(awk '{printf "%.0f", $1 * 1000000}' /proc/uptime)
  say "内核消息跟随中：/dev/kmsg（已丢弃启动前的 ring buffer 积压）"
  cat /dev/kmsg 2>/dev/null | awk -F'[;,]' -v t0="$t0" '($2 + 0) >= t0' | relay_tag_ts "kmsg" &
else
  say "内核消息：/dev/kmsg 不可读（需要 privileged: true），改为只在容器退出时抓 dmesg"
fi

sampler &
for c in $TARGETS; do
  watch_target "$c" &
done

wait
