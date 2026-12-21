#!/usr/bin/env bash
# Run every track on both engines, one race at a time, inside a tmux session that survives SSH disconnects.
#   bench-all.sh launch     start the whole run in tmux session "bench" (Mac kept awake)
#   bench-all.sh status     progress: finished races, the current race, memory, disk
#   bench-all.sh attach     watch the live Rally output (detach: Ctrl-b then d)
#   bench-all.sh abort      stop the run and both engines
# Settings: TRACKS, ENGINES (order: ES first), MEM_GB, BY (track: both engines per track; engine: all tracks of
# the first engine, then all of the next). A finished race (its report exists) is skipped,
# so `launch` again after an interruption continues where it stopped.
set -euo pipefail

HERE=${HERE:-$(cd "$(dirname "$0")" && pwd)}
TRACKS=${TRACKS:-"geonames pmc http_logs nested geopoint dense_vector nyc_taxis"}
ENGINES=${ENGINES:-"es ryntar"}
BY=${BY:-track}
CURRENT=$HERE/current      # symlink to the results directory of the latest run
export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"

run() {
  local out=$1 race
  export OUT=$out
  local log=$out/progress.log
  echo "$(date '+%F %T') run started: tracks [$TRACKS], engines [$ENGINES], MEM_GB=${MEM_GB:-4}" >> "$log"
  { sw_vers; sysctl -n machdep.cpu.brand_string hw.memsize; esrally --version
    git -C "$HOME/Documents/ryntar-main/ryntar" rev-parse HEAD; df -h /Volumes/WD; } > "$out/environment.txt" 2>&1
  local races="" track engine t e
  if [ "$BY" = engine ]; then
    for e in $ENGINES; do for t in $TRACKS; do races+=" $t/$e"; done; done
  else
    for t in $TRACKS; do for e in $ENGINES; do races+=" $t/$e"; done; done
  fi
  for race in $races; do
      track=${race%/*} engine=${race#*/}
      if [ -f "$out/$track-$engine.md" ]; then
        echo "$(date '+%F %T') skip $track/$engine (report exists)" >> "$log"; continue
      fi
      echo "$(date '+%F %T') START $track/$engine" >> "$log"
      local t0=$SECONDS
      bash "$out/.mac-run.sh" race "$track" "$engine" 2>&1 | tee "$out/$track-$engine.log"
      local status=ok
      [ -f "$out/$track-$engine.md" ] || status=FAILED
      if [ -f "$out/$track-$engine.LOWMEM" ]; then
        echo "$(date '+%F %T') ABORTED $track/$engine: low memory ($(cat "$out/$track-$engine.LOWMEM")); run stopped" >> "$log"
        return 1
      fi
      echo "$(date '+%F %T') END   $track/$engine $status in $(((SECONDS - t0) / 60)) min" >> "$log"
  done
  echo "$(date '+%F %T') run finished" >> "$log"
}

launch() {
  tmux has-session -t bench 2>/dev/null && { echo "already running: $0 status / $0 attach"; exit 1; }
  [ -d /Volumes/WD/rally-data ] || { echo "WD disk is not mounted" >&2; exit 1; }
  local out
  if [ -L "$CURRENT" ] && ! grep -q "run finished" "$CURRENT/progress.log" 2>/dev/null \
     && grep -q "MEM_GB=${MEM_GB:-4}" "$CURRENT/progress.log" 2>/dev/null; then
    out=$(readlink "$CURRENT")          # an unfinished run: continue it
  else
    out=$HERE/mac-$(date +%F-%H%M); mkdir -p "$out"; ln -sfn "$out" "$CURRENT"
  fi
  # Run a frozen copy: bash reads a script while executing it, so editing this file mid-run would break the run.
  cp "$0" "$out/.bench-all.sh"; cp "$HERE/mac-run.sh" "$out/.mac-run.sh"
  tmux new-session -d -s bench \
    "HERE='$HERE' TRACKS='$TRACKS' ENGINES='$ENGINES' BY='$BY' MEM_GB='${MEM_GB:-4}' caffeinate -i bash '$out/.bench-all.sh' _run '$out'; echo; echo 'run ended, press Enter'; read -r"
  echo "started in tmux session 'bench', results in $out"
  echo "progress: $0 status    live output: $0 attach"
}

status() {
  [ -L "$CURRENT" ] || { echo "no run yet"; exit 0; }
  local out; out=$(readlink "$CURRENT")
  echo "results: $out"
  tmux has-session -t bench 2>/dev/null && echo "state: RUNNING" || echo "state: not running"
  echo "--- races"
  cat "$out/progress.log" 2>/dev/null || true
  local race="" cur
  race=$(grep ' START ' "$out/progress.log" 2>/dev/null | tail -1 | awk '{print $4}' || true)
  cur=$out/${race/\//-}.log
  if [ -n "$race" ] && [ -f "$cur" ]; then
    echo "--- current Rally output ($(basename "$cur"))"
    tr '\r' '\n' < "$cur" | grep -v '^\s*$' | tail -4
  fi
  echo "--- current task (Rally log)"
  grep -E "join point|executing tasks:" "$HOME/.rally/logs/rally.log" 2>/dev/null | tail -2 \
    | sed -E 's/^([0-9-]+ [0-9:]+),[0-9]+ .*(INFO|WARNING) /\1 UTC  /' || true
  echo "--- machine"
  memory_pressure 2>/dev/null | grep -i "free percentage" || true
  df -h /Volumes/WD / | awk 'NR>1 {print $NF ": " $4 " free"}'
}

case ${1:-} in
  launch) launch ;;
  status) status ;;
  attach) exec tmux attach -t bench ;;
  abort) tmux kill-session -t bench 2>/dev/null || true
         # Rally's actor processes outlive the tmux session: stop the ones of this run
         [ -L "$CURRENT" ] && pkill -f -- "--report-file=$(readlink "$CURRENT")/" 2>/dev/null || true
         "$HERE/mac-run.sh" stop; echo "aborted" ;;
  _run) run "$2" ;;
  *) sed -n '2,8p' "$0"; exit 1 ;;
esac
