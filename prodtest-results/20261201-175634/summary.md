# prod-test 2026-12-01 17:56

Load: test-bench mix with 8 threads, client with 3 retries (like the go/php clients); _bulk writes of 200 into prodtest_writes.

| scenario | QPS | errors after retries | retries | error types | to green, s | written / lost | compare | result |
|---|---|---|---|---|---|---|---|---|
| drain_data | 1008 | 0 | 3 | — | 1 | 479400 / 0 | 462/462 | OK |
| rolling_upgrade | 1112 | 0 | 0 | — | 0 | 943200 / 0 | 462/462 | OK |
| kill_data | 755 | 0 | 0 | — | 0 | 514800 / 0 | 462/462 | OK |
| drain_data | 621 | 0 | 0 | — | 1 | 456200 / 0 | 462/462 | OK |
| full_restore | — | — | — | snapshot 11 s, indices in the new cluster before restore: 0, restore to green 12 s | 2 | indices and docs.count match: yes | 462/462 | OK |
