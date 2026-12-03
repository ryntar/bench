# prod-test 2026-12-01 17:36

Load: test-bench mix with 8 threads, client with 3 retries (like the go/php clients); _bulk writes of 200 into prodtest_writes.

| scenario | QPS | errors after retries | retries | error types | to green, s | written / lost | compare | result |
|---|---|---|---|---|---|---|---|---|
| rolling_upgrade | 1821 | 0 | 0 | — | 2 | 1262800 / 0 | 462/462 | OK |
| drain_data | 1604 | 0 | 2 | — | 0 | 734800 / 121 | 462/462 | FAIL |
| full_restore | — | — | — | snapshot 5 s, indices in the new cluster before restore: 0, restore to green 12 s | 1 | indices and docs.count match: no | 462/462 | FAIL |
