# prod-test 2026-12-01 18:17

Load: test-bench mix with 8 threads, client with 3 retries (like the go/php clients); _bulk writes of 200 into prodtest_writes.

| scenario | QPS | errors after retries | retries | error types | to green, s | written / lost | compare | result |
|---|---|---|---|---|---|---|---|---|
| kill_data | 1959 | 0 | 2 | — | 0 | 1504200 / 200 | 461/462 | FAIL |
| drain_data | 1655 | 0 | 3 | — | 0 | 1295000 / 0 | 462/462 | OK |
| kill_master_leader | 1315 | 0 | 5 | — | 0 | 989000 / 0 | 462/462 | OK |
| kill_coordinator | 1371 | 0 | 0 | — | 0 | 1071200 / 0 | 462/462 | OK |
| kill_two_nodes | 1334 | 0 | 4 | — | 0 | 1442600 / 3588 | 462/462 | FAIL |
