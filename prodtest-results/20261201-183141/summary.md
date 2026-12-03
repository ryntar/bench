# prod-test 2026-12-01 18:31

Load: test-bench mix with 8 threads, client with 3 retries (like the go/php clients); _bulk writes of 200 into prodtest_writes.

| scenario | QPS | errors after retries | retries | error types | to green, s | written / lost | compare | result |
|---|---|---|---|---|---|---|---|---|
| kill_data | 1470 | 0 | 10 | — | 0 | 558400 / 69 | 462/462 | FAIL |
| drain_data | 1921 | 0 | 3 | — | 0 | 527400 / 0 | 462/462 | OK |
| kill_master_leader | 1667 | 0 | 0 | — | 0 | 538200 / 0 | 462/462 | OK |
| kill_coordinator | 1553 | 0 | 1 | — | 0 | 484600 / 0 | 462/462 | OK |
| kill_two_nodes | 1390 | 0 | 4 | — | 0 | 469000 / 0 | 462/462 | OK |
| partition_node | 1315 | 0 | 0 | — | 0 | 171200 / 70 | 462/462 | FAIL |
| slow_network | 1390 | 0 | 0 | — | 0 | 201200 / 0 | 462/462 | OK |
