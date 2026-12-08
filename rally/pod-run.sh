#!/usr/bin/env bash
# Full Rally runs of ryntar and Elasticsearch on one Linux box (RunPod CPU pod, Ubuntu, root).
#
# From the Mac, copy the source (the repo is private) and this script:
#   rsync -az --exclude target --exclude .git -e "ssh -p PORT" ~/Documents/ryntar-main/ryntar root@HOST:/root/
#   scp -P PORT ~/Documents/ryntar-main/bench/rally/pod-run.sh root@HOST:/root/
# On the pod:
#   bash pod-run.sh setup                 # packages, Rust, esrally, ES tarball, ryntar build
#   nohup bash pod-run.sh run > run.log 2>&1 &   # all tracks, both engines
# Back on the Mac, before stopping the pod (the container disk is erased):
#   rsync -az -e "ssh -p PORT" root@HOST:/root/results/ ~/Documents/ryntar-main/bench/rally/<date>/
#
# Settings (environment):
#   TRACKS        tracks to run, in order
#   ENGINES       "ryntar es" or one of them
#   MEM_GB        memory for the engine: ryntar --memory-limit, ES heap = MEM_GB/2 (rest is page cache)
#   RALLY_CORES   cores given to Rally; the engine gets the rest
#   NYC_PCT       ingest_percentage for nyc_taxis and http_logs (100 = full corpus)
#   KEEP_CORPUS   1 keeps the unpacked corpus after a track (default: delete, to save disk)
set -euo pipefail

TRACKS=${TRACKS:-"geonames pmc http_logs nested dense_vector nyc_taxis"}
ENGINES=${ENGINES:-"ryntar es"}
MEM_GB=${MEM_GB:-16}
RALLY_CORES=${RALLY_CORES:-4}
NYC_PCT=${NYC_PCT:-100}
KEEP_CORPUS=${KEEP_CORPUS:-0}
ES_VERSION=9.5.7

ROOT=/root
SRC=$ROOT/ryntar
ES_HOME=$ROOT/elasticsearch-$ES_VERSION
VENV=$ROOT/rally-venv
OUT=$ROOT/results
DATA=$ROOT/engine-data
RYNTAR_PORT=9302
ES_PORT=9201

N=$(nproc)
ENGINE_CPUS="0-$((N - RALLY_CORES - 1))"
RALLY_CPUS="$((N - RALLY_CORES))-$((N - 1))"

setup() {
  export DEBIAN_FRONTEND=noninteractive
  apt-get update -q
  apt-get install -yq build-essential pkg-config clang git curl rsync pbzip2 zstd \
    python3 python3-venv python3-dev util-linux
  if ! command -v cargo >/dev/null; then
    curl -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal
  fi
  # shellcheck disable=SC1091
  . "$ROOT/.cargo/env"
  python3 -m venv "$VENV"
  "$VENV/bin/pip" install -q --upgrade pip esrally

  if [ ! -d "$ES_HOME" ]; then
    curl -sSfL "https://artifacts.elastic.co/downloads/elasticsearch/elasticsearch-$ES_VERSION-linux-x86_64.tar.gz" \
      | tar -xz -C "$ROOT"
    "$ES_HOME/bin/elasticsearch-plugin" install --batch analysis-icu analysis-smartcn analysis-kuromoji analysis-nori
    id es >/dev/null 2>&1 || useradd -m es   # ES refuses to run as root
  fi

  (cd "$SRC" && cargo build --release -p ryntar-server)
  echo "setup done: $(nproc) cores, engine $ENGINE_CPUS, rally $RALLY_CPUS"
}

wait_up() {  # port
  for _ in $(seq 1 180); do
    curl -sf "http://127.0.0.1:$1/_cluster/health" >/dev/null && return 0
    sleep 1
  done
  echo "engine on :$1 did not start" >&2; return 1
}

start_engine() {  # engine
  rm -rf "$DATA"; mkdir -p "$DATA"
  case $1 in
    ryntar)
      RYNTAR_DESTRUCTIVE_REQUIRES_NAME=false taskset -c "$ENGINE_CPUS" \
        "$SRC/target/release/ryntar-server" --http-addr 127.0.0.1:$RYNTAR_PORT \
        --data-dir "$DATA" --memory-limit "${MEM_GB}GB" > "$OUT/logs/$TRACK-ryntar-server.log" 2>&1 &
      PORT=$RYNTAR_PORT ;;
    es)
      chown -R es "$DATA" "$ES_HOME"
      cat > "$ES_HOME/config/elasticsearch.yml" <<EOF
cluster.name: bench
discovery.type: single-node
network.host: 127.0.0.1
http.port: $ES_PORT
path.data: $DATA
xpack.security.enabled: false
cluster.routing.allocation.disk.threshold_enabled: false
EOF
      local heap=$((MEM_GB / 2))
      runuser -u es -- env ES_JAVA_OPTS="-Xms${heap}g -Xmx${heap}g" \
        taskset -c "$ENGINE_CPUS" "$ES_HOME/bin/elasticsearch" > "$OUT/logs/$TRACK-es-server.log" 2>&1 &
      PORT=$ES_PORT ;;
  esac
  wait_up "$PORT"
}

stop_engine() {
  pkill -f ryntar-server || true
  pkill -u es -f org.elasticsearch || true
  sleep 5
  pkill -9 -f ryntar-server || true
  pkill -9 -u es -f org.elasticsearch || true
  rm -rf "$DATA"
}

track_params() {  # track
  case $1 in
    nyc_taxis|http_logs) [ "$NYC_PCT" != 100 ] && echo "--track-params=ingest_percentage:$NYC_PCT" ;;
  esac
  return 0
}

run() {
  mkdir -p "$OUT/logs"
  { lscpu; free -g; df -h "$ROOT"; uname -a; "$VENV/bin/esrally" --version
    (cd "$SRC" && git rev-parse HEAD 2>/dev/null || echo "source copied without .git")
    echo "engine cores $ENGINE_CPUS, rally cores $RALLY_CPUS, MEM_GB=$MEM_GB, NYC_PCT=$NYC_PCT"
  } > "$OUT/environment.txt" 2>&1

  for TRACK in $TRACKS; do
    for ENGINE in $ENGINES; do
      echo "=== $(date -u +%FT%TZ) $TRACK on $ENGINE"
      stop_engine
      start_engine "$ENGINE"
      # shellcheck disable=SC2046
      taskset -c "$RALLY_CPUS" "$VENV/bin/esrally" race --track="$TRACK" $(track_params "$TRACK") \
        --pipeline=benchmark-only --target-hosts="127.0.0.1:$PORT" --kill-running-processes \
        --on-error=continue --report-format=markdown --report-file="$OUT/$TRACK-$ENGINE.md" \
        --user-tags="engine:$ENGINE,track:$TRACK" \
        || echo "race $TRACK/$ENGINE failed, see $OUT/logs" >&2
      cp "$ROOT/.rally/logs/rally.log" "$OUT/logs/$TRACK-$ENGINE-rally.log" 2>/dev/null || true
      echo "$TRACK $ENGINE $(du -sh "$DATA" | cut -f1)" >> "$OUT/logs/store-size.txt" 2>/dev/null || true
      stop_engine
    done
    [ "$KEEP_CORPUS" = 1 ] || rm -rf "$ROOT/.rally/benchmarks/data/$TRACK"
  done
  echo "=== all done $(date -u +%FT%TZ); results in $OUT"
}

case ${1:-} in
  setup) setup ;;
  run) run ;;
  *) echo "usage: $0 setup|run" >&2; exit 1 ;;
esac
