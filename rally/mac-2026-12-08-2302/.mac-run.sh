#!/usr/bin/env bash
# Rally on the Mac mini with both engines native and their data on the WD disk.
#   mac-run.sh start es|ryntar    start one engine on an empty data directory
#   mac-run.sh stop               stop both, keep nothing
#   mac-run.sh race TRACK es|ryntar [extra esrally args]   start, race, stop
# Same conditions for both: native process, data on /Volumes/WD, 4 GB (ES heap / ryntar --memory-limit),
# empty data directory before each race. Stop Docker and anything heavy before a race.
set -euo pipefail

WD=/Volumes/WD
ES_HOME=$WD/es/elasticsearch-9.5.7
RYNTAR_BIN=${RYNTAR_BIN:-/Volumes/WD/bin/ryntar-server}
MEM_GB=${MEM_GB:-4}
OUT=${OUT:-$HOME/Documents/ryntar/ryntar-bench/rally/mac-$(date +%F)}
MIN_FREE_PCT=${MIN_FREE_PCT:-10}   # memory guard: abort the race below this system-wide free memory
ES_PORT=9213
RYNTAR_PORT=9312

[ -d "$WD/rally-data" ] || { echo "WD disk is not mounted" >&2; exit 1; }

wait_up() {
  for _ in $(seq 1 180); do
    curl -sf "http://127.0.0.1:$1/_cluster/health" >/dev/null && return 0
    sleep 1
  done
  echo "engine on :$1 did not start" >&2; return 1
}

# Only the processes this script started (pid files on WD): other sessions may run their own
# ryntar-server, Elasticsearch or Rally on this machine.
stop() {
  local f pid
  for f in "$WD/es.pid" "$WD/ryntar.pid"; do
    [ -f "$f" ] || continue
    pid=$(cat "$f")
    kill "$pid" 2>/dev/null || true
    for _ in $(seq 1 60); do kill -0 "$pid" 2>/dev/null || break; sleep 1; done
    kill -9 "$pid" 2>/dev/null || true
    rm -f "$f"
  done
  rm -rf "$WD/es-data" "$WD/ryntar-data"
  mkdir -p "$WD/es-data" "$WD/ryntar-data"
}

start() {
  stop
  # A process started from Terminal/tmux on macOS gets a soft limit of 256 open files; a search engine
  # keeps far more segment files open (ES asks for 65535). Both engines inherit this limit.
  ulimit -n 65536 2>/dev/null || ulimit -n "$(sysctl -n kern.maxfilesperproc)"
  local p
  for p in $ES_PORT $RYNTAR_PORT; do   # never benchmark someone else's server on our port
    if nc -z -G 1 127.0.0.1 "$p" 2>/dev/null; then echo "port $p is taken by another process" >&2; exit 1; fi
  done
  mkdir -p "$OUT"
  case $1 in
    es)
      # Direct memory defaults to the heap size; cap it so the process stays near heap + 1 GB.
      ES_JAVA_OPTS="-Xms${MEM_GB}g -Xmx${MEM_GB}g -XX:MaxDirectMemorySize=1g" nohup "$ES_HOME/bin/elasticsearch" -d -p "$WD/es.pid" \
        > "$OUT/es-stdout.log" 2>&1
      PORT=$ES_PORT ;;
    ryntar)
      # In its own session (setsid), like the daemonised ES: whatever kills tmux and this script's process
      # group must not take the engine with it. exec keeps the pid, so $! is the server's pid.
      RYNTAR_DESTRUCTIVE_REQUIRES_NAME=false nohup perl -MPOSIX -e 'POSIX::setsid(); exec @ARGV or die "exec: $!"' \
        "$RYNTAR_BIN" --http-addr 127.0.0.1:$RYNTAR_PORT \
        --data-dir "$WD/ryntar-data" --memory-limit "${MEM_GB}GB" > "$OUT/ryntar-server.log" 2>&1 < /dev/null &
      echo $! > "$WD/ryntar.pid"
      PORT=$RYNTAR_PORT ;;
    *) echo "engine: es or ryntar" >&2; exit 1 ;;
  esac
  wait_up "$PORT"
  echo "$1 up on :$PORT"
}

free_pct() { memory_pressure 2>/dev/null | awk '/free percentage/ {gsub("%", "", $NF); print $NF}'; }
# Swap in use, MB. macOS compresses and swaps instead of failing allocations, so free memory alone does not show
# an engine that outgrows its limit: the swap files fill the system disk and the OS then kills processes wholesale.
swap_mb() { sysctl -n vm.swapusage | awk '{for (i = 1; i < NF; i++) if ($i == "used") {v = $(i + 2); sub("M", "", v); print int(v)}}'; }
# Free space on the system disk (where the swap files live), GB.
root_free_gb() { df -g / | awk 'NR == 2 {print $4}'; }
# Physical footprint of the engine (resident + compressed + swapped), MB.
footprint_mb() {
  footprint -p "$1" 2>/dev/null | awk '{for (i = 1; i < NF; i++) if ($i == "Footprint:") {v = $(i + 1); u = $(i + 2); if (u ~ /^G/) v *= 1024; if (u ~ /^K/) v /= 1024; print int(v); exit}}'
}
MAX_SWAP_MB=${MAX_SWAP_MB:-6144}
MIN_ROOT_GB=${MIN_ROOT_GB:-20}
MAX_FOOTPRINT_MB=${MAX_FOOTPRINT_MB:-$((MEM_GB * 1024 * 2 + 2048))}

# This Mac hangs (kernel panic) under memory pressure. The guard stops Rally and the engine before that
# happens and leaves a LOWMEM marker that bench-all.sh treats as "stop the whole run".
guard() {  # rally_pid track engine
  local free
  while kill -0 "$1" 2>/dev/null; do
    free=$(free_pct)
    local why="" swap root fp epid
    swap=$(swap_mb); root=$(root_free_gb)
    epid=$(cat "$WD/$3.pid" 2>/dev/null || true)
    fp=""; [ -n "$epid" ] && fp=$(footprint_mb "$epid")
    if [ -n "$free" ] && [ "$free" -lt "$MIN_FREE_PCT" ]; then why="free memory ${free}% < ${MIN_FREE_PCT}%"
    elif [ -n "$swap" ] && [ "$swap" -gt "$MAX_SWAP_MB" ]; then why="swap ${swap} MB > ${MAX_SWAP_MB} MB"
    elif [ -n "$root" ] && [ "$root" -lt "$MIN_ROOT_GB" ]; then why="system disk free ${root} GB < ${MIN_ROOT_GB} GB"
    elif [ -n "$fp" ] && [ "$fp" -gt "$MAX_FOOTPRINT_MB" ]; then why="$3 footprint ${fp} MB > ${MAX_FOOTPRINT_MB} MB"
    fi
    [ -n "$fp" ] && echo "$(date '+%T') $2/$3 footprint=${fp}MB swap=${swap}MB" >> "$OUT/$2-$3.mem.log"
    if [ -n "$why" ]; then
      echo "$(date '+%F %T') $why: aborting $2/$3" | tee "$OUT/$2-$3.LOWMEM" >&2
      pkill -f -- "--target-hosts=127.0.0.1:$PORT" || true
      stop
      return
    fi
    sleep 15
  done
}

race() {
  local track=$1 engine=$2; shift 2
  start "$engine"
  esrally race --track="$track" --pipeline=benchmark-only --target-hosts="127.0.0.1:$PORT" \
    --on-error=continue --kill-running-processes --report-format=markdown \
    --report-file="$OUT/$track-$engine.md" --user-tags="engine:$engine,track:$track" "$@" &
  local rally=$!
  guard "$rally" "$track" "$engine" &
  local guard_pid=$!
  wait "$rally" || echo "race $track/$engine failed" >&2
  kill "$guard_pid" 2>/dev/null || true
  if [ -f "$OUT/$track-$engine.LOWMEM" ]; then rm -f "$OUT/$track-$engine.md"; fi
  # measured while the engine still runs; file count and the engine's own figure help to spot a wrong reading
  echo "$track $engine store $(du -sh "$WD/$engine-data" | cut -f1) files=$(find "$WD/$engine-data" -type f | wc -l | tr -d ' ') api_bytes=$(curl -s -m 20 "127.0.0.1:$PORT/_stats/store" | python3 -c 'import json,sys; print(json.load(sys.stdin)["_all"]["primaries"]["store"]["size_in_bytes"])' 2>/dev/null)" >> "$OUT/store-size.txt"
  stop
}

case ${1:-} in
  start) start "${2:?engine}" ;;
  stop) stop ;;
  race) shift; race "$@" ;;
  *) echo "usage: $0 start es|ryntar | stop | race TRACK es|ryntar [args]" >&2; exit 1 ;;
esac
