# prod-test 2026-12-01 19:17

Load: test-bench mix with 8 threads, client with 3 retries (like the go/php clients); _bulk writes of 200 into prodtest_writes.

| scenario | QPS | errors after retries | retries | error types | to green, s | written / lost | compare | result |
|---|---|---|---|---|---|---|---|---|
| kill_data | 1793 | 0 | 1 | — | 0 | 694600 / 0 | 462/462 | OK |
| drain_data | 1806 | 0 | 1 | — | 0 | 506200 / 0 | 462/462 | OK |
| kill_master_leader | 1856 | 0 | 0 | — | 0 | 514600 / 0 | 462/462 | OK |
| kill_coordinator | 1552 | 0 | 1 | — | 1 | 490600 / 0 | 462/462 | OK |
| kill_two_nodes | 1391 | 0 | 5 | — | 0 | 445400 / 0 | 462/462 | OK |
| partition_node | 939 | 0 | 0 | — | 0 | 105800 / 0 | 462/462 | OK |
| slow_network | 1950 | 0 | 0 | — | 0 | 295000 / 0 | 462/462 | OK |
| storage_down | 1849 | 0 | 0 | — | 0 | 269400 / 0 | 462/462 | OK |
| rolling_upgrade | 1280 | 0 | 6 | — | 0 | 206400 / 0 | 462/462 | OK |
| add_remove_node | 1916 | 0 | 0 | — | 0 | 437000 / 0 | 462/462 | OK |
| replicas_change | 795 | 0 | 8 | — | 0 | 83600 / 0 | 462/462 | OK |
| full_restore | — | — | — | snapshot 6 s, indices in the new cluster before restore: 0, restore to green 15 s | 1 | indices and docs.count match: yes | 462/462 | OK |
