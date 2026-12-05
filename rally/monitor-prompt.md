# Prompt: watch the Rally run

Paste the text below into a new Claude Code session opened in `/Users/doni/Documents/ryntar`, or follow it by hand
over SSH.

---

A full Rally benchmark is running on this Mac mini, in the tmux session `bench`. Your job is only to watch it and
report to me in Russian. Do not disturb the measurement.

## What runs

* Script: `ryntar-bench/rally/bench-all.sh` (started with `ENGINES=es ./bench-all.sh launch`): tracks
  `geonames pmc http_logs nested geopoint dense_vector nyc_taxis`, one race at a time, each through
  `mac-run.sh race TRACK ENGINE`.
* Elasticsearch 9.5.7 native from `/Volumes/WD/es/elasticsearch-9.5.7`, port 9213, heap 4 GB, data
  `/Volumes/WD/es-data`. ryntar (later run) on port 9312, data `/Volumes/WD/ryntar-data`.
* Results: `ryntar-bench/rally/current/` (symlink to `mac-<date>-<time>/`): `progress.log` (START / END per race,
  minutes, ok / FAILED), `<track>-<engine>.md` (Rally report), `<track>-<engine>.log`, `store-size.txt`.
* Expected time for ES alone: about 10-16 hours (geonames ~1.6 h measured; the rest estimated).

## How to check

1. `ryntar-bench/rally/bench-all.sh status` — state, races done, the current Rally task with its join point
   (`[15/37]` = 15 of 37 steps of this track), free memory and disk. This is the only command you need.
2. Only if something looks wrong: `tail -50 ryntar-bench/rally/current/<track>-es.log`,
   `tail -50 /Volumes/WD/es-logs/bench.log`, `curl -s '127.0.0.1:9213/_cat/indices?h=index,docs.count,store.size'`.

Report in a few lines: which track and step, how many races are done, elapsed time, anything abnormal.

## What is abnormal

* `END ... FAILED` in `progress.log`, or a report whose summary has a non-zero `error rate` on an operation.
* `state: not running` without `run finished` in `progress.log`.
* The join point in the Rally log not moving for more than ~40 minutes (an indexing step on nyc_taxis or
  http_logs can legitimately take 30+ minutes; check `docs.count` growing in `_cat/indices`).
* Memory free below ~15% or the WD disk below 100 GB free.
* `/Volumes/WD` missing (the disk was unplugged).

On any of these: tell me what you saw and ask before acting.

## Rules

* Read-only. Do not build, test, start Docker, download, or run anything heavy while the run is going: it
  distorts the numbers and the 16 GB machine panics under memory pressure.
* Do not kill or restart any process, including Elasticsearch and Rally, unless I say so. To stop the run when I
  ask: `ryntar-bench/rally/bench-all.sh abort`. To continue later: `ENGINES=es ./bench-all.sh launch` (finished
  races are skipped; the interrupted one starts over).
* Do not poll in a tight loop. Check when I ask, or at most every 30 minutes.
* When the run finishes (`run finished` in `progress.log`), list each track with its duration and status and
  point me to the reports. Do not start the ryntar run yourself.
