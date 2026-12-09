# Rally dense_vector: Elasticsearch 9.5.7 vs ryntar 1.0.0 (same Mac, 2026-12-09)

|                        Metric |                                         Task | Elasticsearch |    ryntar |   Unit |
|------------------------------:|---------------------------------------------:|--------------:|----------:|-------:|
|                    Store size |                                              |         1.324 |     1.075 |     GB |
|                 Segment count |                                              |             2 |         2 |        |
|                Min Throughput |                                 index-append |     1.416e+04 |           | docs/s |
|               Mean Throughput |                                 index-append |     1.575e+04 |           | docs/s |
|             Median Throughput |                                 index-append |     1.514e+04 |           | docs/s |
|                Max Throughput |                                 index-append |     1.868e+04 |           | docs/s |
|  50th percentile service time |                                 index-append |         433.6 |           |     ms |
|  90th percentile service time |                                 index-append |         476.4 |           |     ms |
|  99th percentile service time |                                 index-append |         506.1 |           |     ms |
| 100th percentile service time |                                 index-append |          1064 |           |     ms |
|                    error rate |                                 index-append |             0 |         0 |      % |
|                Min Throughput |                          refresh-after-index |          1.39 |     201.2 |  ops/s |
|               Mean Throughput |                          refresh-after-index |          1.39 |     201.2 |  ops/s |
|             Median Throughput |                          refresh-after-index |          1.39 |     201.2 |  ops/s |
|                Max Throughput |                          refresh-after-index |          1.39 |     201.2 |  ops/s |
| 100th percentile service time |                          refresh-after-index |           718 |     3.619 |     ms |
|                    error rate |                          refresh-after-index |             0 |         0 |      % |
|                Min Throughput |        index-update-concurrent-with-searches |     2.261e+04 |           | docs/s |
|               Mean Throughput |        index-update-concurrent-with-searches |     2.273e+04 |           | docs/s |
|             Median Throughput |        index-update-concurrent-with-searches |     2.273e+04 |           | docs/s |
|                Max Throughput |        index-update-concurrent-with-searches |     2.281e+04 |           | docs/s |
|  50th percentile service time |        index-update-concurrent-with-searches |         205.4 |           |     ms |
|  90th percentile service time |        index-update-concurrent-with-searches |         258.2 |           |     ms |
| 100th percentile service time |        index-update-concurrent-with-searches |         276.2 |           |     ms |
|                    error rate |        index-update-concurrent-with-searches |             0 |         0 |      % |
|                Min Throughput | knn-search-100-1000-concurrent-with-indexing |         388.2 |           |  ops/s |
|               Mean Throughput | knn-search-100-1000-concurrent-with-indexing |         400.8 |           |  ops/s |
|             Median Throughput | knn-search-100-1000-concurrent-with-indexing |         398.1 |           |  ops/s |
|                Max Throughput | knn-search-100-1000-concurrent-with-indexing |           417 |           |  ops/s |
|  50th percentile service time | knn-search-100-1000-concurrent-with-indexing |         1.972 |           |     ms |
|  90th percentile service time | knn-search-100-1000-concurrent-with-indexing |         3.096 |           |     ms |
|  99th percentile service time | knn-search-100-1000-concurrent-with-indexing |         3.963 |           |     ms |
| 100th percentile service time | knn-search-100-1000-concurrent-with-indexing |         21.78 |           |     ms |
|                    error rate | knn-search-100-1000-concurrent-with-indexing |             0 |         0 |      % |
|                Min Throughput |                         refresh-after-update |         369.2 |     266.8 |  ops/s |
|               Mean Throughput |                         refresh-after-update |         369.2 |     266.8 |  ops/s |
|             Median Throughput |                         refresh-after-update |         369.2 |     266.8 |  ops/s |
|                Max Throughput |                         refresh-after-update |         369.2 |     266.8 |  ops/s |
| 100th percentile service time |                         refresh-after-update |         1.872 |     1.358 |     ms |
|                    error rate |                         refresh-after-update |             0 |         0 |      % |
|                Min Throughput |          knn-search-10-100_multiple_segments |          1164 |      1938 |  ops/s |
|               Mean Throughput |          knn-search-10-100_multiple_segments |          1164 |      1938 |  ops/s |
|             Median Throughput |          knn-search-10-100_multiple_segments |          1164 |      1938 |  ops/s |
|                Max Throughput |          knn-search-10-100_multiple_segments |          1164 |      1938 |  ops/s |
|  50th percentile service time |          knn-search-10-100_multiple_segments |        0.6408 |    0.3984 |     ms |
|  90th percentile service time |          knn-search-10-100_multiple_segments |         0.773 |    0.4453 |     ms |
|  99th percentile service time |          knn-search-10-100_multiple_segments |         1.078 |    0.5813 |     ms |
| 100th percentile service time |          knn-search-10-100_multiple_segments |         3.588 |     1.155 |     ms |
|                    error rate |          knn-search-10-100_multiple_segments |             0 |         0 |      % |
|                Min Throughput |        knn-search-100-1000_multiple_segments |         894.3 |      1087 |  ops/s |
|               Mean Throughput |        knn-search-100-1000_multiple_segments |         894.3 |      1087 |  ops/s |
|             Median Throughput |        knn-search-100-1000_multiple_segments |         894.3 |      1087 |  ops/s |
|                Max Throughput |        knn-search-100-1000_multiple_segments |         894.3 |      1087 |  ops/s |
|  50th percentile service time |        knn-search-100-1000_multiple_segments |        0.9507 |    0.7891 |     ms |
|  90th percentile service time |        knn-search-100-1000_multiple_segments |         1.178 |    0.9044 |     ms |
|  99th percentile service time |        knn-search-100-1000_multiple_segments |         1.462 |     1.041 |     ms |
| 100th percentile service time |        knn-search-100-1000_multiple_segments |         14.92 |     1.292 |     ms |
|                    error rate |        knn-search-100-1000_multiple_segments |             0 |         0 |      % |
|                Min Throughput |                                  force-merge |          0.01 |      0.02 |  ops/s |
|               Mean Throughput |                                  force-merge |          0.01 |      0.02 |  ops/s |
|             Median Throughput |                                  force-merge |          0.01 |      0.02 |  ops/s |
|                Max Throughput |                                  force-merge |          0.01 |      0.02 |  ops/s |
| 100th percentile service time |                                  force-merge |     1.601e+05 | 5.002e+04 |     ms |
|                    error rate |                                  force-merge |             0 |         0 |      % |
|                Min Throughput |                            knn-search-10-100 |          1644 |      2477 |  ops/s |
|               Mean Throughput |                            knn-search-10-100 |          1644 |      2477 |  ops/s |
|             Median Throughput |                            knn-search-10-100 |          1644 |      2477 |  ops/s |
|                Max Throughput |                            knn-search-10-100 |          1644 |      2477 |  ops/s |
|  50th percentile service time |                            knn-search-10-100 |        0.4572 |    0.2706 |     ms |
|  90th percentile service time |                            knn-search-10-100 |        0.5172 |    0.2994 |     ms |
|  99th percentile service time |                            knn-search-10-100 |          0.66 |    0.4229 |     ms |
| 100th percentile service time |                            knn-search-10-100 |         27.12 |    0.5676 |     ms |
|                    error rate |                            knn-search-10-100 |             0 |         0 |      % |
|                Min Throughput |                          knn-search-100-1000 |         922.5 |      1211 |  ops/s |
|               Mean Throughput |                          knn-search-100-1000 |         922.5 |      1211 |  ops/s |
|             Median Throughput |                          knn-search-100-1000 |         922.5 |      1211 |  ops/s |
|                Max Throughput |                          knn-search-100-1000 |         922.5 |      1211 |  ops/s |
|  50th percentile service time |                          knn-search-100-1000 |        0.9234 |    0.7117 |     ms |
|  90th percentile service time |                          knn-search-100-1000 |         1.185 |    0.8219 |     ms |
|  99th percentile service time |                          knn-search-100-1000 |         1.433 |    0.9807 |     ms |
| 100th percentile service time |                          knn-search-100-1000 |         22.33 |     1.123 |     ms |
|                    error rate |                          knn-search-100-1000 |             0 |         0 |      % |
|                Min Throughput |                           script-score-query |         25.13 |     42.01 |  ops/s |
|               Mean Throughput |                           script-score-query |         26.19 |     42.03 |  ops/s |
|             Median Throughput |                           script-score-query |         26.27 |     42.03 |  ops/s |
|                Max Throughput |                           script-score-query |         26.65 |     42.06 |  ops/s |
|  50th percentile service time |                           script-score-query |         34.86 |     23.55 |     ms |
|  90th percentile service time |                           script-score-query |         38.89 |     23.89 |     ms |
|  99th percentile service time |                           script-score-query |         86.49 |     24.57 |     ms |
| 100th percentile service time |                           script-score-query |         91.05 |     25.44 |     ms |
|                    error rate |                           script-score-query |             0 |         0 |      % |
