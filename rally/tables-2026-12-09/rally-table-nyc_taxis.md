# Rally nyc_taxis: Elasticsearch 9.5.7 vs ryntar 1.0.0 (same Mac, 2026-12-09)

|                        Metric |                Task | Elasticsearch |    ryntar |   Unit |
|------------------------------:|--------------------:|--------------:|----------:|-------:|
|                    Store size |                     |         26.17 |     20.65 |     GB |
|                 Segment count |                     |            27 |        43 |        |
|                Min Throughput |               index |      1.33e+05 | 3.495e+05 | docs/s |
|               Mean Throughput |               index |     1.575e+05 | 3.723e+05 | docs/s |
|             Median Throughput |               index |      1.53e+05 | 3.758e+05 | docs/s |
|                Max Throughput |               index |     1.986e+05 |  3.89e+05 | docs/s |
|  50th percentile service time |               index |           234 |      73.9 |     ms |
|  90th percentile service time |               index |          1462 |       203 |     ms |
|  99th percentile service time |               index |          4817 |      1640 |     ms |
| 100th percentile service time |               index |     1.777e+04 |      6980 |     ms |
|                    error rate |               index |             0 |         0 |      % |
|                Min Throughput |   default_no_target |         339.2 |      2279 |  ops/s |
|               Mean Throughput |   default_no_target |         339.2 |      2279 |  ops/s |
|             Median Throughput |   default_no_target |         339.2 |      2279 |  ops/s |
|                Max Throughput |   default_no_target |         339.2 |      2279 |  ops/s |
|  50th percentile service time |   default_no_target |         1.717 |    0.1891 |     ms |
|  90th percentile service time |   default_no_target |         1.958 |    0.2303 |     ms |
|  99th percentile service time |   default_no_target |         2.344 |    0.2895 |     ms |
| 100th percentile service time |   default_no_target |         2.512 |    0.3895 |     ms |
|                    error rate |   default_no_target |             0 |         0 |      % |
|                Min Throughput |             default |          3.02 |      3.02 |  ops/s |
|               Mean Throughput |             default |          3.03 |      3.03 |  ops/s |
|             Median Throughput |             default |          3.03 |      3.03 |  ops/s |
|                Max Throughput |             default |          3.06 |      3.06 |  ops/s |
|  50th percentile service time |             default |         7.592 |     1.042 |     ms |
|  90th percentile service time |             default |         9.279 |      1.33 |     ms |
|  99th percentile service time |             default |         10.51 |     1.533 |     ms |
| 100th percentile service time |             default |         27.26 |      2.35 |     ms |
|                    error rate |             default |             0 |         0 |      % |
|                Min Throughput |          default_1k |          3.02 |      3.02 |  ops/s |
|               Mean Throughput |          default_1k |          3.03 |      3.03 |  ops/s |
|             Median Throughput |          default_1k |          3.03 |      3.03 |  ops/s |
|                Max Throughput |          default_1k |          3.05 |      3.06 |  ops/s |
|  50th percentile service time |          default_1k |         11.84 |     4.345 |     ms |
|  90th percentile service time |          default_1k |         13.08 |     5.237 |     ms |
|  99th percentile service time |          default_1k |         13.63 |     5.551 |     ms |
| 100th percentile service time |          default_1k |         14.03 |     5.746 |     ms |
|                    error rate |          default_1k |             0 |         0 |      % |
|                Min Throughput |               range |         51.62 |       554 |  ops/s |
|               Mean Throughput |               range |         54.66 |       554 |  ops/s |
|             Median Throughput |               range |         54.66 |       554 |  ops/s |
|                Max Throughput |               range |         57.71 |       554 |  ops/s |
|  50th percentile service time |               range |          14.6 |    0.2141 |     ms |
|  90th percentile service time |               range |         16.23 |    0.2163 |     ms |
|  99th percentile service time |               range |          24.4 |    0.3203 |     ms |
| 100th percentile service time |               range |         29.79 |    0.3223 |     ms |
|                    error rate |               range |             0 |         0 |      % |
|                Min Throughput | distance_amount_agg |          0.81 |      0.95 |  ops/s |
|               Mean Throughput | distance_amount_agg |          0.81 |      0.96 |  ops/s |
|             Median Throughput | distance_amount_agg |          0.81 |      0.96 |  ops/s |
|                Max Throughput | distance_amount_agg |          0.81 |      0.97 |  ops/s |
|  50th percentile service time | distance_amount_agg |          1224 |      1016 |     ms |
|  90th percentile service time | distance_amount_agg |          1239 |      1023 |     ms |
| 100th percentile service time | distance_amount_agg |          1248 |      1027 |     ms |
|                    error rate | distance_amount_agg |             0 |         0 |      % |
|                Min Throughput |       autohisto_agg |         17.14 |      20.4 |  ops/s |
|               Mean Throughput |       autohisto_agg |         18.28 |     21.64 |  ops/s |
|             Median Throughput |       autohisto_agg |         18.46 |     21.79 |  ops/s |
|                Max Throughput |       autohisto_agg |         19.04 |     22.56 |  ops/s |
|  50th percentile service time |       autohisto_agg |         48.73 |     40.28 |     ms |
|  90th percentile service time |       autohisto_agg |         49.76 |     40.47 |     ms |
|  99th percentile service time |       autohisto_agg |         51.81 |     41.14 |     ms |
| 100th percentile service time |       autohisto_agg |         52.41 |     41.61 |     ms |
|                    error rate |       autohisto_agg |             0 |         0 |      % |
|                Min Throughput |  date_histogram_agg |         235.8 |      1070 |  ops/s |
|               Mean Throughput |  date_histogram_agg |         237.7 |      1070 |  ops/s |
|             Median Throughput |  date_histogram_agg |         237.7 |      1070 |  ops/s |
|                Max Throughput |  date_histogram_agg |         239.6 |      1070 |  ops/s |
|  50th percentile service time |  date_histogram_agg |         3.775 |    0.7351 |     ms |
|  90th percentile service time |  date_histogram_agg |         3.855 |    0.7414 |     ms |
|  99th percentile service time |  date_histogram_agg |         4.698 |     0.858 |     ms |
| 100th percentile service time |  date_histogram_agg |         24.92 |    0.9726 |     ms |
|                    error rate |  date_histogram_agg |             0 |         0 |      % |
