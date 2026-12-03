# prod-test 2026-12-01 18:45

Load: test-bench mix with 8 threads, client with 3 retries (like the go/php clients); _bulk writes of 200 into prodtest_writes.

| scenario | QPS | errors after retries | retries | error types | to green, s | written / lost | compare | result |
|---|---|---|---|---|---|---|---|---|
| kill_data | 2175 | 1 | 2 | 404:search_context_missing_exception: 1 | 0 | 398400 / 0 | 462/462 | FAIL |
| drain_data | 1845 | 0 | 1 | — | 0 | 386200 / 0 | 462/462 | OK |
| kill_master_leader | 1735 | 0 | 0 | — | 0 | 409000 / 0 | 462/462 | OK |
| kill_coordinator | 1797 | 0 | 4 | — | 0 | 352600 / 0 | 462/462 | OK |
| kill_two_nodes | 1345 | 0 | 4 | — | 0 | 426000 / 0 | 462/462 | OK |
| partition_node | 1478 | 0 | 0 | — | 0 | 103600 / 0 | 462/462 | OK |
| slow_network | 1722 | 0 | 0 | — | 0 | 269800 / 0 | 462/462 | OK |
| storage_down | 1572 | 0 | 0 | — | 0 | 195400 / 0 | 462/462 | OK |
| rolling_upgrade | 1321 | 0 | 6 | — | 1 | 156400 / 70 | 462/462 | FAIL |
| add_remove_node | 1981 | 0 | 0 | — | 0 | 322600 / 0 | 462/462 | OK |
| replicas_change | 1080 | 0 | 7 | — | 0 | 69800 / 0 | 462/462 | OK |
| full_restore | — | — | — | snapshot 5 s, indices in the new cluster before restore: 0, restore to green 17 s | 2 | indices and docs.count match: yes | 462/462 | OK |
