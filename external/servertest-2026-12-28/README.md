# ryntar against Elasticsearch on a rented Linux server, 2026-12-28

`scripts/servertest/run.sh load measure report` of `ryntar/main`, the first whole run. Every number: `report.md`; every single time:
`times.json.gz` (server and round, then the query, in ms).

- Machine: Hetzner CCX43 (Helsinki), 16 dedicated vCPUs of an AMD EPYC Milan (8 cores, 2 threads each), 64 GB, local disk, Ubuntu 26.04.
- ryntar: develop `3d0835e` (after 1.4.0), the image of `deploy/docker/Dockerfile.alpine`. Elasticsearch 9.5.7, the official image.
- Each in a container of 30 GB with 12 vCPUs, the client on the other 4. One shard, one segment. One server at a time, 4 rounds,
  A B, B A, A B, B A.
- Data: 5,032,104 articles of Wikipedia (search-benchmark-game), the first 10,000,000 rows of ClickBench.

| | ryntar | Elasticsearch |
|---|---|---|
| Text search, top 10, 962 queries, one client, mean | 1.21 ms | 2.18 ms |
| the same at 2000 queries a second: p50 / p99 / p99.9 | 1.14 / 10.7 / 53 ms | 1.58 / 20.8 / 174 ms |
| ClickBench, 42 queries one after another, sum | 78 s | 138 s |
| Loading and merging, articles / rows | 177 / 329 s | 311 / 423 s |
| On disk, articles / rows | 5.95 / 4.56 GB | 3.95 / 7.76 GB |

Query by query (geometric mean of the ratios): text 1.95 times as fast, faster in 874 of 962; ClickBench 1.69 times, faster in
31 of 42. No errors at any rate.

**Answers**: all equal. The report names two of ClickBench, 22 and 23: they print `_id`, which each server made up itself at loading;
without it they are the same.

**Slower than Elasticsearch**: ClickBench 21 to 24 (`LIKE '%google%'`: 25 to 55 ms against 1.5 to 15), 9 (6.1 against 1.9 s), 2, 11, 12,
26, and 5 and 42 by little; loading the rows of ClickBench without the merge (189 against 168 s).

**What to know about it**

- The size of the articles: the index is made with `_source: {"enabled": false}`, which ryntar did not heed at `3d0835e`: it kept the
  source, 2.82 of its 5.95 GB. Elasticsearch did not keep it.
- Query 29 of ClickBench is not among the 42: Elasticsearch SQL, which the queries were made with, has no `REGEXP_REPLACE`.
- The memory was more than the data: it is a test of the processor, not of the disk. One run on one machine.
