# ryntar-bench

Raw benchmark and prod-test results for [coredb](https://github.com/ryntar/ryntar).
The analysis and conclusions live in `coredb/docs` (`bench.md`, `server-report.md`, `perf-*.md`, `cmp-*.md`).

- `prodtest-results/<timestamp>/` — failure/restore scenario runs from `coredb/scripts/prodtest/run.sh`
- `perf-results/<run>/` — large-scale load/query runs (coredb vs Elasticsearch)
- `bench/` — JSON output of the engine bench (`bench-*.json`) and `scripts/server/bench_vs_es.py` (`server-bench*.json`)
