# ClickBench (Elasticsearch variant), 10M rows, 2026-12-19

Harness: ClickHouse/ClickBench at fcf82741, directory `elasticsearch`: its `mapping.json` (index sorted by
CounterID, EventDate, UserID, EventTime, WatchID) and `queries.sql` (43 queries; the exact distinct counts are
written as `scripted_metric` DSL). The data is the first 10 000 000 rows of `hits.json.gz` (of 99 997 497), on
one Mac mini (16 GB) in OrbStack, one server at a time. One run, three tries per query, the query cache
cleared before each try, `request_cache=false`; the best of three, seconds, measured by the client.

| server | how |
|---|---|
| Elasticsearch 9.5.7 | official image, heap 2 GB, container 4 GB |
| ryntar | develop 7155664, container 4 GB, `--memory-limit 3000MB` |

The same search bodies go to both (`dsl.jsonl`): ES's own `_sql/translate` made them (ryntar has no SQL).
`tools/run.py` saves the answers; they are compared without `_id` (auto ids differ) and `took`.

Load (`tools/load.py`, 4 bulk threads of 10 000 rows, then refresh and force merge to one segment):
ES 671 s, ryntar 162 s plus 208 s of force merge.

| # | ES | ryntar | |
|---:|---:|---:|---|
| 1 | 0.003 | 0.000 | same answer |
| 2 | 0.004 | 0.001 | same answer |
| 3 | 0.283 | 0.001 | same answer |
| 4 | 0.135 | 0.053 | same answer |
| 5 | 1.323 | refused | `new HashSet` in painless |
| 6 | 11.017 | refused | `new HashSet` in painless |
| 7 | 0.102 | 0.045 | same answer |
| 8 | 0.046 | 0.005 | same answer |
| 9 | 1.127 | refused | `new HashSet` in painless |
| 10 | 0.969 | refused | `new HashSet` in painless |
| 11 | 0.089 | refused | `new HashSet` in painless |
| 12 | 0.105 | refused | `new HashSet` in painless |
| 13 | 0.114 | 0.137 | same answer |
| 14 | 9.212 | refused | `new HashSet` in painless |
| 15 | 0.115 | 0.147 | same answer |
| 16 | 0.175 | 0.165 | same answer |
| 17 | 0.231 | 0.393 | same answer |
| 18 | 0.206 | 0.380 | same answer |
| 19 | 0.802 | refused | a script in an aggregation (SQL functions) |
| 20 | 0.002 | 0.000 | same answer |
| 21 | 0.489 | 0.015 | same answer |
| 22 | 0.484 | 0.017 | same answer |
| 23 | 1.962 | refused | `new HashSet` in painless |
| 24 | 0.475 | 0.016 | same answer |
| 25 | 0.070 | 0.000 | same answer |
| 26 | 0.149 | 0.106 | same answer |
| 27 | 0.072 | 0.000 | same answer |
| 28 | 27.208 | refused | a script in an aggregation (SQL functions) |
| 29 | — | — | ES SQL cannot translate |
| 30 | 53.647 | refused | a script in an aggregation (SQL functions) |
| 31 | 0.127 | 0.054 | same answer |
| 32 | 0.126 | 0.053 | same answer |
| 33 | 0.302 | 0.290 | same answer |
| 34 | 0.161 | 0.601 | same answer |
| 35 | 0.157 | 0.594 | same answer |
| 36 | 1.685 | refused | a script in an aggregation (SQL functions) |
| 37 | 0.028 | 0.060 | same answer |
| 38 | 0.033 | 0.030 | same answer |
| 39 | 0.018 | 0.004 | same answer |
| 40 | 3.475 | refused | a script in an aggregation (SQL functions) |
| 41 | 0.014 | 0.008 | same answer |
| 42 | 0.012 | 0.007 | same answer |
| 43 | 0.074 | refused | a script in an aggregation (SQL functions) |

Of the 42 queries ES answers, ryntar answers 28, all with the same answer. On those 28 the sum of best times
is ES 4.13 s, ryntar 3.18 s; ryntar is slower on the group-bys of 34, 35, 17, 18, 37 (0.38–0.60 s against
0.16–0.23 s).

Refusals left:
- 8 queries (5, 6, 9–12, 14, 23): the exact distinct count as `scripted_metric` with `new HashSet()`.
  Painless sets are refused: the state of a scripted metric goes through JSON for every document, which
  cannot keep a set (and would be quadratic on millions of values).
- 7 queries (19, 28, 30, 36, 40, 43 and 29 that ES cannot translate either): scripts inside aggregations
  (`InternalSqlScriptUtils` calls that ES SQL generates).

Found and fixed on the way (ryntar develop):
- `_forcemerge` of 1379 segments failed with "Too many open files": now in rounds of 30 (ee81b0a);
- `composite` over more distinct keys than a shard holds failed with too_many_buckets: a shard keeps
  only its page while collecting, as ES does (b405898);
- `fields` rounded 64-bit ids written as strings (7155664);
- `stats` on a date with a sum past a long printed a date instead of null; `terminated_early: false`
  missing on exact counts (454ea48);
- `new HashSet()` in painless gave a list with duplicates: refused now (3331c8f).

ES itself drops the connection for a plain `sum` on this date field (the formatted sum overflows a long:
"failure encoding chunk"); ryntar answers it.
