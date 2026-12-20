# prod-test 2026-12-20 10:00

Load: test-bench mix with 8 threads, client with 3 retries (like the go/php clients); _bulk writes of 200 into prodtest_writes.

| scenario | QPS | errors after retries | retries | error types | to green, s | written / lost | compare | result |
|---|---|---|---|---|---|---|---|---|
| kill_data | 1237 | 0 | 2 | — | 0 | 800 / 0; kv 14101 / 0 | 498/498 | OK |
| kill9_data | 2027 | 0 | 2 | — | 4 | 11200 / 0; kv 27154 / 0 | 498/498 | OK |
| drain_data | 2070 | 0 | 0 | — | 0 | 7400 / 0; kv 23514 / 0 | 498/498 | OK |
| kill_master_leader | 2713 | 0 | 0 | — | 0 | 18400 / 0; kv 28003 / 0 | 498/498 | OK |
| kill_coordinator | 2760 | 0 | 2 | — | 0 | 20200 / 0; kv 29694 / 0 | 498/498 | OK |
| kill_two_nodes | 1746 | 150 | 473 | 503:search_phase_execution_exception: 150, partial: 437 | 3 | 29000 / 0; kv 27166 / 0 | 498/498 | OK |
| partition_node | 735 | 0 | 0 | — | 10 | 90600 / 0; kv 18499 / 0 | 498/498 | OK |
| slow_network | 1345 | 0 | 0 | — | 0 | 154200 / 0; kv 13912 / 0 | 498/498 | OK |
| storage_down | 2611 | 0 | 0 | — | 0 | 156400 / 0; kv 26208 / 0 | 498/498 | OK |
| rolling_upgrade | 2361 | 0 | 0 | — | 0 | 164600 / 0; kv 20767 / 0 | 498/498 | OK |
| add_remove_node | 2665 | 0 | 0 | — | 0 | 380400 / 0; kv 33605 / 0 | 498/498 | OK |
| replicas_change | 2321 | 0 | 5 | — | 0 | 97400 / 0; kv 37148 / 0 | 498/498 | OK |
| full_restore | — | — | — | snapshot 190 s, indices in the new cluster before restore: 0, restore to green 91 s | 19 | indices and docs.count match: yes | 498/498 | OK |
