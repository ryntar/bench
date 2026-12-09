# Rally http_logs: Elasticsearch 9.5.7 vs ryntar 1.0.0 (same Mac, 2026-12-09)

|                        Metric |                                                   Task | Elasticsearch |    ryntar |    Unit |
|------------------------------:|-------------------------------------------------------:|--------------:|----------:|--------:|
|                    Store size |                                                        |         17.43 |     16.22 |      GB |
|                 Segment count |                                                        |            35 |        35 |         |
|                Min Throughput |                                           index-append |     3.506e+05 | 8.918e+05 |  docs/s |
|               Mean Throughput |                                           index-append |     3.817e+05 | 8.971e+05 |  docs/s |
|             Median Throughput |                                           index-append |     3.801e+05 | 8.974e+05 |  docs/s |
|                Max Throughput |                                           index-append |     4.269e+05 | 9.022e+05 |  docs/s |
|  50th percentile service time |                                           index-append |         75.74 |     25.91 |      ms |
|  90th percentile service time |                                           index-append |         171.7 |     58.04 |      ms |
|  99th percentile service time |                                           index-append |         891.5 |     120.6 |      ms |
| 100th percentile service time |                                           index-append |          7723 |     237.8 |      ms |
|                    error rate |                                           index-append |             0 |         0 |       % |
|                Min Throughput |                                                default |         19.96 |     20.02 |   ops/s |
|               Mean Throughput |                                                default |         19.96 |     20.02 |   ops/s |
|             Median Throughput |                                                default |         19.96 |     20.02 |   ops/s |
|                Max Throughput |                                                default |         19.96 |     20.03 |   ops/s |
|  50th percentile service time |                                                default |         5.881 |     1.015 |      ms |
|  90th percentile service time |                                                default |          6.32 |     1.606 |      ms |
|  99th percentile service time |                                                default |         6.817 |     2.052 |      ms |
| 100th percentile service time |                                                default |         8.679 |     2.111 |      ms |
|                    error rate |                                                default |             0 |         0 |       % |
|                Min Throughput |                                                   term |         49.73 |      48.9 |   ops/s |
|               Mean Throughput |                                                   term |         49.74 |     48.94 |   ops/s |
|             Median Throughput |                                                   term |         49.74 |     48.94 |   ops/s |
|                Max Throughput |                                                   term |         49.75 |     48.99 |   ops/s |
|  50th percentile service time |                                                   term |         4.622 |     1.968 |      ms |
|  90th percentile service time |                                                   term |         5.546 |     2.135 |      ms |
|  99th percentile service time |                                                   term |         6.657 |     3.148 |      ms |
| 100th percentile service time |                                                   term |         31.22 |     3.208 |      ms |
|                    error rate |                                                   term |             0 |         0 |       % |
|                Min Throughput |                                             terms_enum |         49.88 |     49.83 |   ops/s |
|               Mean Throughput |                                             terms_enum |         49.89 |     49.84 |   ops/s |
|             Median Throughput |                                             terms_enum |         49.89 |     49.84 |   ops/s |
|                Max Throughput |                                             terms_enum |         49.89 |     49.84 |   ops/s |
|  50th percentile service time |                                             terms_enum |         3.032 |     1.418 |      ms |
|  90th percentile service time |                                             terms_enum |         5.459 |     1.593 |      ms |
|  99th percentile service time |                                             terms_enum |         7.296 |     2.636 |      ms |
| 100th percentile service time |                                             terms_enum |         37.76 |     3.147 |      ms |
|                    error rate |                                             terms_enum |             0 |         0 |       % |
|                Min Throughput |                                                  range |         24.93 |     24.88 |   ops/s |
|               Mean Throughput |                                                  range |         24.95 |      24.9 |   ops/s |
|             Median Throughput |                                                  range |         24.95 |     24.91 |   ops/s |
|                Max Throughput |                                                  range |         24.96 |     24.92 |   ops/s |
|  50th percentile service time |                                                  range |         5.546 |     1.423 |      ms |
|  90th percentile service time |                                                  range |          8.57 |     1.542 |      ms |
|  99th percentile service time |                                                  range |         9.606 |     2.421 |      ms |
| 100th percentile service time |                                                  range |         15.59 |     2.782 |      ms |
|                    error rate |                                                  range |             0 |         0 |       % |
|                Min Throughput |                                          200s-in-range |         24.97 |        25 |   ops/s |
|               Mean Throughput |                                          200s-in-range |         24.97 |        25 |   ops/s |
|             Median Throughput |                                          200s-in-range |         24.97 |        25 |   ops/s |
|                Max Throughput |                                          200s-in-range |         24.98 |        25 |   ops/s |
|  50th percentile service time |                                          200s-in-range |         6.099 |     2.867 |      ms |
|  90th percentile service time |                                          200s-in-range |         7.158 |     3.094 |      ms |
|  99th percentile service time |                                          200s-in-range |         8.518 |      3.41 |      ms |
| 100th percentile service time |                                          200s-in-range |         9.024 |     3.923 |      ms |
|                    error rate |                                          200s-in-range |             0 |         0 |       % |
|                Min Throughput |                                          400s-in-range |         49.95 |     50.04 |   ops/s |
|               Mean Throughput |                                          400s-in-range |         49.95 |     50.04 |   ops/s |
|             Median Throughput |                                          400s-in-range |         49.95 |     50.04 |   ops/s |
|                Max Throughput |                                          400s-in-range |         49.96 |     50.05 |   ops/s |
|  50th percentile service time |                                          400s-in-range |         3.247 |     2.591 |      ms |
|  90th percentile service time |                                          400s-in-range |         3.997 |     2.714 |      ms |
|  99th percentile service time |                                          400s-in-range |         4.697 |     3.753 |      ms |
| 100th percentile service time |                                          400s-in-range |         4.707 |     4.016 |      ms |
|                    error rate |                                          400s-in-range |             0 |         0 |       % |
|                Min Throughput |                                             hourly_agg |           0.2 |       0.2 |   ops/s |
|               Mean Throughput |                                             hourly_agg |           0.2 |       0.2 |   ops/s |
|             Median Throughput |                                             hourly_agg |           0.2 |       0.2 |   ops/s |
|                Max Throughput |                                             hourly_agg |           0.2 |       0.2 |   ops/s |
|  50th percentile service time |                                             hourly_agg |         552.3 |     12.29 |      ms |
|  90th percentile service time |                                             hourly_agg |         561.9 |     13.16 |      ms |
|  99th percentile service time |                                             hourly_agg |           571 |     13.56 |      ms |
| 100th percentile service time |                                             hourly_agg |         571.4 |     13.77 |      ms |
|                    error rate |                                             hourly_agg |             0 |         0 |       % |
|                Min Throughput |                                                 scroll |         25.06 |     25.08 | pages/s |
|               Mean Throughput |                                                 scroll |          25.1 |     25.12 | pages/s |
|             Median Throughput |                                                 scroll |         25.09 |     25.11 | pages/s |
|                Max Throughput |                                                 scroll |         25.19 |     25.23 | pages/s |
|  50th percentile service time |                                                 scroll |         100.5 |     85.71 |      ms |
|  90th percentile service time |                                                 scroll |         104.9 |     88.18 |      ms |
|  99th percentile service time |                                                 scroll |         116.8 |     89.32 |      ms |
| 100th percentile service time |                                                 scroll |         122.5 |     97.07 |      ms |
|                    error rate |                                                 scroll |             0 |         0 |       % |
|                Min Throughput |                                    desc_sort_timestamp |          2.01 |      2.01 |   ops/s |
|               Mean Throughput |                                    desc_sort_timestamp |          2.01 |      2.01 |   ops/s |
|             Median Throughput |                                    desc_sort_timestamp |          2.01 |      2.01 |   ops/s |
|                Max Throughput |                                    desc_sort_timestamp |          2.01 |      2.01 |   ops/s |
|  50th percentile service time |                                    desc_sort_timestamp |         31.49 |     1.843 |      ms |
|  90th percentile service time |                                    desc_sort_timestamp |         35.39 |     2.099 |      ms |
|  99th percentile service time |                                    desc_sort_timestamp |         36.41 |     2.699 |      ms |
| 100th percentile service time |                                    desc_sort_timestamp |         36.92 |     3.238 |      ms |
|                    error rate |                                    desc_sort_timestamp |             0 |         0 |       % |
|                Min Throughput |                                     asc_sort_timestamp |          2.71 |      2.71 |   ops/s |
|               Mean Throughput |                                     asc_sort_timestamp |          2.71 |      2.71 |   ops/s |
|             Median Throughput |                                     asc_sort_timestamp |          2.71 |      2.71 |   ops/s |
|                Max Throughput |                                     asc_sort_timestamp |          2.71 |      2.71 |   ops/s |
|  50th percentile service time |                                     asc_sort_timestamp |         7.886 |      1.58 |      ms |
|  90th percentile service time |                                     asc_sort_timestamp |         9.325 |     1.863 |      ms |
|  99th percentile service time |                                     asc_sort_timestamp |         10.46 |     2.479 |      ms |
| 100th percentile service time |                                     asc_sort_timestamp |         10.87 |      3.19 |      ms |
|                    error rate |                                     asc_sort_timestamp |             0 |         0 |       % |
|                Min Throughput |                         desc_sort_with_after_timestamp |          0.61 |      0.61 |   ops/s |
|               Mean Throughput |                         desc_sort_with_after_timestamp |          0.61 |      0.61 |   ops/s |
|             Median Throughput |                         desc_sort_with_after_timestamp |          0.61 |      0.61 |   ops/s |
|                Max Throughput |                         desc_sort_with_after_timestamp |          0.66 |      0.66 |   ops/s |
|  50th percentile service time |                         desc_sort_with_after_timestamp |         57.85 |     2.166 |      ms |
|  90th percentile service time |                         desc_sort_with_after_timestamp |         60.21 |     2.377 |      ms |
|  99th percentile service time |                         desc_sort_with_after_timestamp |         64.63 |     3.049 |      ms |
| 100th percentile service time |                         desc_sort_with_after_timestamp |         77.21 |     3.776 |      ms |
|                    error rate |                         desc_sort_with_after_timestamp |             0 |         0 |       % |
|                Min Throughput |                          asc_sort_with_after_timestamp |           0.5 |       0.5 |   ops/s |
|               Mean Throughput |                          asc_sort_with_after_timestamp |          0.51 |      0.51 |   ops/s |
|             Median Throughput |                          asc_sort_with_after_timestamp |          0.51 |      0.51 |   ops/s |
|                Max Throughput |                          asc_sort_with_after_timestamp |          0.55 |      0.55 |   ops/s |
|  50th percentile service time |                          asc_sort_with_after_timestamp |         18.01 |     1.892 |      ms |
|  90th percentile service time |                          asc_sort_with_after_timestamp |         19.84 |     2.073 |      ms |
|  99th percentile service time |                          asc_sort_with_after_timestamp |         21.16 |     2.178 |      ms |
| 100th percentile service time |                          asc_sort_with_after_timestamp |         33.82 |     2.411 |      ms |
|                    error rate |                          asc_sort_with_after_timestamp |             0 |         0 |       % |
|                Min Throughput |                 desc_sort_timestamp_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|               Mean Throughput |                 desc_sort_timestamp_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|             Median Throughput |                 desc_sort_timestamp_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|                Max Throughput |                 desc_sort_timestamp_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|  50th percentile service time |                 desc_sort_timestamp_can_match_shortcut |         28.85 |     1.854 |      ms |
|  90th percentile service time |                 desc_sort_timestamp_can_match_shortcut |         34.34 |     2.053 |      ms |
|  99th percentile service time |                 desc_sort_timestamp_can_match_shortcut |          41.5 |     2.299 |      ms |
| 100th percentile service time |                 desc_sort_timestamp_can_match_shortcut |         51.95 |     2.326 |      ms |
|                    error rate |                 desc_sort_timestamp_can_match_shortcut |             0 |         0 |       % |
|                Min Throughput |              desc_sort_timestamp_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|               Mean Throughput |              desc_sort_timestamp_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|             Median Throughput |              desc_sort_timestamp_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|                Max Throughput |              desc_sort_timestamp_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|  50th percentile service time |              desc_sort_timestamp_no_can_match_shortcut |         38.37 |     1.824 |      ms |
|  90th percentile service time |              desc_sort_timestamp_no_can_match_shortcut |          40.6 |     2.057 |      ms |
|  99th percentile service time |              desc_sort_timestamp_no_can_match_shortcut |         43.26 |     2.366 |      ms |
| 100th percentile service time |              desc_sort_timestamp_no_can_match_shortcut |         57.03 |     2.536 |      ms |
|                    error rate |              desc_sort_timestamp_no_can_match_shortcut |             0 |         0 |       % |
|                Min Throughput |                                         sort_size_desc |         231.6 |     541.2 |   ops/s |
|               Mean Throughput |                                         sort_size_desc |         231.6 |     541.2 |   ops/s |
|             Median Throughput |                                         sort_size_desc |         231.6 |     541.2 |   ops/s |
|                Max Throughput |                                         sort_size_desc |         231.6 |     541.2 |   ops/s |
|  50th percentile service time |                                         sort_size_desc |         3.325 |    0.2478 |      ms |
|  90th percentile service time |                                         sort_size_desc |         3.424 |    0.2662 |      ms |
|  99th percentile service time |                                         sort_size_desc |         5.895 |     0.342 |      ms |
| 100th percentile service time |                                         sort_size_desc |         17.05 |    0.3623 |      ms |
|                    error rate |                                         sort_size_desc |             0 |         0 |       % |
|                Min Throughput |                                          sort_size_asc |         552.6 |      3022 |   ops/s |
|               Mean Throughput |                                          sort_size_asc |         552.6 |      3022 |   ops/s |
|             Median Throughput |                                          sort_size_asc |         552.6 |      3022 |   ops/s |
|                Max Throughput |                                          sort_size_asc |         552.6 |      3022 |   ops/s |
|  50th percentile service time |                                          sort_size_asc |         1.411 |    0.2189 |      ms |
|  90th percentile service time |                                          sort_size_asc |         1.537 |    0.2449 |      ms |
|  99th percentile service time |                                          sort_size_asc |         1.593 |    0.3106 |      ms |
| 100th percentile service time |                                          sort_size_asc |         1.611 |    0.4494 |      ms |
|                    error rate |                                          sort_size_asc |             0 |         0 |       % |
|                Min Throughput |                                       sort_status_desc |         431.9 |      2211 |   ops/s |
|               Mean Throughput |                                       sort_status_desc |         431.9 |      2211 |   ops/s |
|             Median Throughput |                                       sort_status_desc |         431.9 |      2211 |   ops/s |
|                Max Throughput |                                       sort_status_desc |         431.9 |      2211 |   ops/s |
|  50th percentile service time |                                       sort_status_desc |         1.843 |    0.2327 |      ms |
|  90th percentile service time |                                       sort_status_desc |         2.057 |    0.2586 |      ms |
|  99th percentile service time |                                       sort_status_desc |         4.832 |    0.3291 |      ms |
| 100th percentile service time |                                       sort_status_desc |         22.02 |    0.3803 |      ms |
|                    error rate |                                       sort_status_desc |             0 |         0 |       % |
|                Min Throughput |                                        sort_status_asc |         554.6 |      2708 |   ops/s |
|               Mean Throughput |                                        sort_status_asc |         554.6 |      2708 |   ops/s |
|             Median Throughput |                                        sort_status_asc |         554.6 |      2708 |   ops/s |
|                Max Throughput |                                        sort_status_asc |         554.6 |      2708 |   ops/s |
|  50th percentile service time |                                        sort_status_asc |         1.439 |    0.2268 |      ms |
|  90th percentile service time |                                        sort_status_asc |         1.914 |    0.2718 |      ms |
|  99th percentile service time |                                        sort_status_asc |         8.182 |    0.3331 |      ms |
| 100th percentile service time |                                        sort_status_asc |         24.08 |     0.376 |      ms |
|                    error rate |                                        sort_status_asc |             0 |         0 |       % |
|                Min Throughput |                        sort_keyword_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|               Mean Throughput |                        sort_keyword_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|             Median Throughput |                        sort_keyword_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|                Max Throughput |                        sort_keyword_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|  50th percentile service time |                        sort_keyword_can_match_shortcut |         8.605 |     2.295 |      ms |
|  90th percentile service time |                        sort_keyword_can_match_shortcut |         9.392 |     2.549 |      ms |
|  99th percentile service time |                        sort_keyword_can_match_shortcut |         20.35 |     2.724 |      ms |
| 100th percentile service time |                        sort_keyword_can_match_shortcut |          47.7 |     2.737 |      ms |
|                    error rate |                        sort_keyword_can_match_shortcut |             0 |         0 |       % |
|                Min Throughput |                     sort_keyword_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|               Mean Throughput |                     sort_keyword_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|             Median Throughput |                     sort_keyword_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|                Max Throughput |                     sort_keyword_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|  50th percentile service time |                     sort_keyword_no_can_match_shortcut |          6.59 |     2.229 |      ms |
|  90th percentile service time |                     sort_keyword_no_can_match_shortcut |          7.36 |     2.583 |      ms |
|  99th percentile service time |                     sort_keyword_no_can_match_shortcut |         12.46 |     2.728 |      ms |
| 100th percentile service time |                     sort_keyword_no_can_match_shortcut |         38.94 |     3.086 |      ms |
|                    error rate |                     sort_keyword_no_can_match_shortcut |             0 |         0 |       % |
|                Min Throughput |                        sort_numeric_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|               Mean Throughput |                        sort_numeric_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|             Median Throughput |                        sort_numeric_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|                Max Throughput |                        sort_numeric_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|  50th percentile service time |                        sort_numeric_can_match_shortcut |          13.3 |     2.057 |      ms |
|  90th percentile service time |                        sort_numeric_can_match_shortcut |         16.89 |      2.41 |      ms |
|  99th percentile service time |                        sort_numeric_can_match_shortcut |         20.39 |      2.63 |      ms |
| 100th percentile service time |                        sort_numeric_can_match_shortcut |         31.43 |      3.84 |      ms |
|                    error rate |                        sort_numeric_can_match_shortcut |             0 |         0 |       % |
|                Min Throughput |                     sort_numeric_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|               Mean Throughput |                     sort_numeric_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|             Median Throughput |                     sort_numeric_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|                Max Throughput |                     sort_numeric_no_can_match_shortcut |          2.01 |      2.01 |   ops/s |
|  50th percentile service time |                     sort_numeric_no_can_match_shortcut |         13.97 |     2.065 |      ms |
|  90th percentile service time |                     sort_numeric_no_can_match_shortcut |         15.01 |     2.416 |      ms |
|  99th percentile service time |                     sort_numeric_no_can_match_shortcut |         17.63 |     2.619 |      ms |
| 100th percentile service time |                     sort_numeric_no_can_match_shortcut |         26.36 |     2.642 |      ms |
|                    error rate |                     sort_numeric_no_can_match_shortcut |             0 |         0 |       % |
|                Min Throughput |            desc-sort-timestamp-after-force-merge-1-seg |             1 |         1 |   ops/s |
|               Mean Throughput |            desc-sort-timestamp-after-force-merge-1-seg |             1 |         1 |   ops/s |
|             Median Throughput |            desc-sort-timestamp-after-force-merge-1-seg |             1 |         1 |   ops/s |
|                Max Throughput |            desc-sort-timestamp-after-force-merge-1-seg |             1 |         1 |   ops/s |
|  50th percentile service time |            desc-sort-timestamp-after-force-merge-1-seg |         70.85 |     1.673 |      ms |
|  90th percentile service time |            desc-sort-timestamp-after-force-merge-1-seg |         80.17 |      1.81 |      ms |
|  99th percentile service time |            desc-sort-timestamp-after-force-merge-1-seg |         82.28 |     2.622 |      ms |
| 100th percentile service time |            desc-sort-timestamp-after-force-merge-1-seg |         92.48 |      3.19 |      ms |
|                    error rate |            desc-sort-timestamp-after-force-merge-1-seg |             0 |         0 |       % |
|                Min Throughput |             asc-sort-timestamp-after-force-merge-1-seg |          1.61 |      1.61 |   ops/s |
|               Mean Throughput |             asc-sort-timestamp-after-force-merge-1-seg |          1.61 |      1.61 |   ops/s |
|             Median Throughput |             asc-sort-timestamp-after-force-merge-1-seg |          1.61 |      1.61 |   ops/s |
|                Max Throughput |             asc-sort-timestamp-after-force-merge-1-seg |          1.61 |      1.61 |   ops/s |
|  50th percentile service time |             asc-sort-timestamp-after-force-merge-1-seg |         5.808 |     1.497 |      ms |
|  90th percentile service time |             asc-sort-timestamp-after-force-merge-1-seg |         7.534 |      1.69 |      ms |
|  99th percentile service time |             asc-sort-timestamp-after-force-merge-1-seg |         7.995 |     2.938 |      ms |
| 100th percentile service time |             asc-sort-timestamp-after-force-merge-1-seg |         8.852 |     3.276 |      ms |
|                    error rate |             asc-sort-timestamp-after-force-merge-1-seg |             0 |         0 |       % |
|                Min Throughput | desc-sort-with-after-timestamp-after-force-merge-1-seg |          0.71 |      0.71 |   ops/s |
|               Mean Throughput | desc-sort-with-after-timestamp-after-force-merge-1-seg |          0.72 |      0.72 |   ops/s |
|             Median Throughput | desc-sort-with-after-timestamp-after-force-merge-1-seg |          0.71 |      0.71 |   ops/s |
|                Max Throughput | desc-sort-with-after-timestamp-after-force-merge-1-seg |          0.77 |      0.77 |   ops/s |
|  50th percentile service time | desc-sort-with-after-timestamp-after-force-merge-1-seg |         50.96 |     1.402 |      ms |
|  90th percentile service time | desc-sort-with-after-timestamp-after-force-merge-1-seg |         54.56 |     1.482 |      ms |
|  99th percentile service time | desc-sort-with-after-timestamp-after-force-merge-1-seg |         62.93 |     2.678 |      ms |
| 100th percentile service time | desc-sort-with-after-timestamp-after-force-merge-1-seg |          67.2 |     2.744 |      ms |
|                    error rate | desc-sort-with-after-timestamp-after-force-merge-1-seg |             0 |         0 |       % |
|                Min Throughput |  asc-sort-with-after-timestamp-after-force-merge-1-seg |           0.3 |       0.3 |   ops/s |
|               Mean Throughput |  asc-sort-with-after-timestamp-after-force-merge-1-seg |          0.31 |      0.31 |   ops/s |
|             Median Throughput |  asc-sort-with-after-timestamp-after-force-merge-1-seg |           0.3 |      0.31 |   ops/s |
|                Max Throughput |  asc-sort-with-after-timestamp-after-force-merge-1-seg |          0.33 |      0.33 |   ops/s |
|  50th percentile service time |  asc-sort-with-after-timestamp-after-force-merge-1-seg |          32.2 |     1.646 |      ms |
|  90th percentile service time |  asc-sort-with-after-timestamp-after-force-merge-1-seg |          34.2 |     1.754 |      ms |
|  99th percentile service time |  asc-sort-with-after-timestamp-after-force-merge-1-seg |         36.03 |     1.828 |      ms |
| 100th percentile service time |  asc-sort-with-after-timestamp-after-force-merge-1-seg |         46.17 |     1.854 |      ms |
|                    error rate |  asc-sort-with-after-timestamp-after-force-merge-1-seg |             0 |         0 |       % |
|                Min Throughput |                 sort-size-desc-after-force-merge-1-seg |         57.55 |     821.9 |   ops/s |
|               Mean Throughput |                 sort-size-desc-after-force-merge-1-seg |         57.55 |     821.9 |   ops/s |
|             Median Throughput |                 sort-size-desc-after-force-merge-1-seg |         57.55 |     821.9 |   ops/s |
|                Max Throughput |                 sort-size-desc-after-force-merge-1-seg |         57.55 |     821.9 |   ops/s |
|  50th percentile service time |                 sort-size-desc-after-force-merge-1-seg |         13.43 |    0.2173 |      ms |
|  90th percentile service time |                 sort-size-desc-after-force-merge-1-seg |         14.13 |    0.2634 |      ms |
|  99th percentile service time |                 sort-size-desc-after-force-merge-1-seg |         21.59 |    0.3277 |      ms |
| 100th percentile service time |                 sort-size-desc-after-force-merge-1-seg |          63.1 |    0.3466 |      ms |
|                    error rate |                 sort-size-desc-after-force-merge-1-seg |            42 |         0 |       % |
|                Min Throughput |                  sort-size-asc-after-force-merge-1-seg |         758.5 |      2678 |   ops/s |
|               Mean Throughput |                  sort-size-asc-after-force-merge-1-seg |         758.5 |      2678 |   ops/s |
|             Median Throughput |                  sort-size-asc-after-force-merge-1-seg |         758.5 |      2678 |   ops/s |
|                Max Throughput |                  sort-size-asc-after-force-merge-1-seg |         758.5 |      2678 |   ops/s |
|  50th percentile service time |                  sort-size-asc-after-force-merge-1-seg |        0.9892 |    0.1911 |      ms |
|  90th percentile service time |                  sort-size-asc-after-force-merge-1-seg |         1.077 |    0.2151 |      ms |
|  99th percentile service time |                  sort-size-asc-after-force-merge-1-seg |         1.317 |    0.3121 |      ms |
| 100th percentile service time |                  sort-size-asc-after-force-merge-1-seg |          1.32 |    0.4553 |      ms |
|                    error rate |                  sort-size-asc-after-force-merge-1-seg |             0 |         0 |       % |
|                Min Throughput |               sort-status-desc-after-force-merge-1-seg |         217.1 |      2301 |   ops/s |
|               Mean Throughput |               sort-status-desc-after-force-merge-1-seg |         217.1 |      2301 |   ops/s |
|             Median Throughput |               sort-status-desc-after-force-merge-1-seg |         217.1 |      2301 |   ops/s |
|                Max Throughput |               sort-status-desc-after-force-merge-1-seg |         217.1 |      2301 |   ops/s |
|  50th percentile service time |               sort-status-desc-after-force-merge-1-seg |         4.089 |    0.2242 |      ms |
|  90th percentile service time |               sort-status-desc-after-force-merge-1-seg |         4.155 |    0.2731 |      ms |
|  99th percentile service time |               sort-status-desc-after-force-merge-1-seg |         4.311 |    0.3454 |      ms |
| 100th percentile service time |               sort-status-desc-after-force-merge-1-seg |          4.36 |    0.4141 |      ms |
|                    error rate |               sort-status-desc-after-force-merge-1-seg |             0 |         0 |       % |
|                Min Throughput |                sort-status-asc-after-force-merge-1-seg |         890.8 |      2680 |   ops/s |
|               Mean Throughput |                sort-status-asc-after-force-merge-1-seg |         890.8 |      2680 |   ops/s |
|             Median Throughput |                sort-status-asc-after-force-merge-1-seg |         890.8 |      2680 |   ops/s |
|                Max Throughput |                sort-status-asc-after-force-merge-1-seg |         890.8 |      2680 |   ops/s |
|  50th percentile service time |                sort-status-asc-after-force-merge-1-seg |        0.8838 |     0.193 |      ms |
|  90th percentile service time |                sort-status-asc-after-force-merge-1-seg |         1.191 |    0.2276 |      ms |
|  99th percentile service time |                sort-status-asc-after-force-merge-1-seg |         1.519 |    0.3346 |      ms |
| 100th percentile service time |                sort-status-asc-after-force-merge-1-seg |         5.306 |    0.3677 |      ms |
|                    error rate |                sort-status-asc-after-force-merge-1-seg |             0 |         0 |       % |
