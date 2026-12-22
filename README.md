# bench

Benchmarks of [ryntar](https://github.com/ryntar/ryntar) against Elasticsearch: scripts and raw results.

## Rally (`rally/`)

Elastic's own benchmark tool, seven tracks: geonames, pmc, http_logs, nested, geopoint, dense_vector, nyc_taxis.

- `bench-all.sh launch|status|attach` runs all tracks for one or both engines (`ENGINES=ryntar|es`, `MEM_GB=4`);
  `mac-run.sh` runs one track; `compare.py ES_DIR RYNTAR_DIR` builds the comparison table.
- Rule per operation: p50 and p90 not above Elasticsearch, throughput not below it (2% tolerance).
- Results before release 1.3.0 (commit `8275c50`), 2026-12-21, one engine after the other (`BY=engine`): both in
  `rally/mac-2026-12-21-1745`, comparison in its `compare.md` (141 pass, 5 fail of 157 operations).
- Results of release 1.0.0, both engines on the same Mac on 2026-12-09, Elasticsearch 9.5.7:
  ryntar in `rally/mac-2026-12-09-1000`, Elasticsearch in `rally/mac-2026-12-09-1349`, comparison in
  `rally/mac-2026-12-09-1000/compare-vs-es-1209.md` (143 pass, 3 fail of 157 operations).

## Older results

- `prodtest-results/<timestamp>/` — failure and restore scenario runs
- `perf-results/<run>/` — large-scale load and query runs (ryntar vs Elasticsearch)
- `bench/` — JSON output of the engine bench (`bench-*.json`) and of the server comparison (`server-bench*.json`)

## Video

`media/ryntar-vs-es.mp4` — 30-second summary of the benchmark against Elasticsearch.
