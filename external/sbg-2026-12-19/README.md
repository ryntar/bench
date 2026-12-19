# search-benchmark-game, 2026-12-19

Harness: quickwit-oss/search-benchmark-game at 4c3b748, its own `queries.txt` (962 queries),
`src/client.py` (60 s warm-up, 10 iterations, one query at a time), the Wikipedia corpus
(5 032 104 documents after `corpus_transform.py`).

Machine: Mac mini M-series, 16 GB, everything in OrbStack containers on one Docker network.
Run once, one engine at a time, nothing else heavy running. These numbers are for comparison
within this run only.

| engine | how |
|---|---|
| tantivy-0.26, lucene-10.4.0 | the harness's own engines, built in `adapter/Dockerfile.runner` |
| elasticsearch-9.5.7 | official image, heap 2 GB, container 4 GB |
| ryntar | develop 1459609 (its search path is unchanged at 7155664), container 4 GB, `--memory-limit 3000MB` |

ES and ryntar get the same index (`adapter/index.py`): one shard, `standard` analyzer (no stemming,
no stop words, as the Lucene engine), forced to one segment. Queries go through `adapter/serve.py`:
`query_string` with `default_operator: OR`, `request_cache=false`; COUNT is `size: 0` with
`track_total_hits: true`. The HTTP round trip (about 0.2–0.4 ms) is part of every ES and ryntar time.
Lucene and ES keep their query cache on, as they do by default; repeated COUNTs over
disjunctions are served from it (Tantivy has no such cache).

Answers: COUNT gave the same number for ES and ryntar on all 962 queries.

Mean of per-query medians, ms (`summary.py results.json`):

| command | tantivy | lucene | ES | ryntar |
|---|---:|---:|---:|---:|
| TOP_10 | 0.80 | 0.58 | 1.01 | 2.43 |
| TOP_100 | 0.94 | 0.80 | 1.98 | 2.83 |
| TOP_1000 | 1.30 | 1.19 | 6.65 | 3.96 |
| TOP_100_COUNT | 1.58 | 2.28 | 4.69 | 8.42 |
| COUNT | 0.96 | 0.73 | 1.28 | 9.28 |

Where ryntar loses (sum of medians by tag, COUNT: union 7020 ms against ES 240, Tantivy far less too):

- counting a long disjunction: `lord of the rings` COUNT 143 ms, Tantivy 14.6, ES 1.4 (cached);
- phrases with common words: `"to be or not to be"` 226–242 ms, Tantivy 53, ES 64–114;
- a phrase inside a conjunction: `+"the who" +uk` 262–287 ms, Tantivy 15, ES 40;
- top 10 of a single very common term: `the` 17.8 ms, Tantivy 1.0, ES 0.7.

Indexing (wall time including force merge to one segment): ryntar 129 s, ES 221 s,
Tantivy 112 s, Lucene 263 s (both harness engines through stdin, 4 / all threads).
