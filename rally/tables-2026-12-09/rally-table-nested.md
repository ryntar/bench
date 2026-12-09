# Rally nested: Elasticsearch 9.5.7 vs ryntar 1.0.0 (same Mac, 2026-12-09)

|                        Metric |                                                       Task | Elasticsearch | ryntar |  Unit |
|------------------------------:|-----------------------------------------------------------:|--------------:|-------:|------:|
|                    Store size |                                                            |         3.316 |  2.972 |    GB |
|                 Segment count |                                                            |            18 |     25 |       |
|                    error rate |                                               index-append |             0 |      0 |     % |
|                Min Throughput |                                  randomized-nested-queries |         19.93 |  19.99 | ops/s |
|               Mean Throughput |                                  randomized-nested-queries |         19.96 |     20 | ops/s |
|             Median Throughput |                                  randomized-nested-queries |         19.97 |     20 | ops/s |
|                Max Throughput |                                  randomized-nested-queries |         19.98 |     20 | ops/s |
|  50th percentile service time |                                  randomized-nested-queries |         18.31 |  15.14 |    ms |
|  90th percentile service time |                                  randomized-nested-queries |         24.09 |     25 |    ms |
|  99th percentile service time |                                  randomized-nested-queries |         29.05 |  39.11 |    ms |
| 100th percentile service time |                                  randomized-nested-queries |         35.29 |  41.19 |    ms |
|                    error rate |                                  randomized-nested-queries |             0 |      0 |     % |
|                Min Throughput |                                    randomized-term-queries |         25.01 |  25.02 | ops/s |
|               Mean Throughput |                                    randomized-term-queries |         25.01 |  25.02 | ops/s |
|             Median Throughput |                                    randomized-term-queries |         25.01 |  25.02 | ops/s |
|                Max Throughput |                                    randomized-term-queries |         25.02 |  25.02 | ops/s |
|  50th percentile service time |                                    randomized-term-queries |         3.015 |  1.318 |    ms |
|  90th percentile service time |                                    randomized-term-queries |         3.668 |  2.005 |    ms |
|  99th percentile service time |                                    randomized-term-queries |         4.525 |  2.701 |    ms |
| 100th percentile service time |                                    randomized-term-queries |          5.32 |  2.735 |    ms |
|                    error rate |                                    randomized-term-queries |             0 |      0 |     % |
|                Min Throughput |                             randomized-sorted-term-queries |         15.99 |     16 | ops/s |
|               Mean Throughput |                             randomized-sorted-term-queries |            16 |  16.01 | ops/s |
|             Median Throughput |                             randomized-sorted-term-queries |            16 |  16.01 | ops/s |
|                Max Throughput |                             randomized-sorted-term-queries |            16 |  16.01 | ops/s |
|  50th percentile service time |                             randomized-sorted-term-queries |         28.55 |  19.96 |    ms |
|  90th percentile service time |                             randomized-sorted-term-queries |         51.13 |   34.7 |    ms |
|  99th percentile service time |                             randomized-sorted-term-queries |         67.55 |   43.1 |    ms |
| 100th percentile service time |                             randomized-sorted-term-queries |         69.87 |  46.24 |    ms |
|                    error rate |                             randomized-sorted-term-queries |             0 |      0 |     % |
|                Min Throughput |                                                  match-all |             5 |      5 | ops/s |
|               Mean Throughput |                                                  match-all |             5 |      5 | ops/s |
|             Median Throughput |                                                  match-all |             5 |      5 | ops/s |
|                Max Throughput |                                                  match-all |             5 |      5 | ops/s |
|  50th percentile service time |                                                  match-all |         2.769 |  1.119 |    ms |
|  90th percentile service time |                                                  match-all |         3.486 |  1.323 |    ms |
|  99th percentile service time |                                                  match-all |         3.763 |  1.456 |    ms |
| 100th percentile service time |                                                  match-all |         6.157 |  1.495 |    ms |
|                    error rate |                                                  match-all |             0 |      0 |     % |
|                Min Throughput |                                          nested-date-histo |             1 |      1 | ops/s |
|               Mean Throughput |                                          nested-date-histo |             1 |      1 | ops/s |
|             Median Throughput |                                          nested-date-histo |             1 |      1 | ops/s |
|                Max Throughput |                                          nested-date-histo |             1 |      1 | ops/s |
|  50th percentile service time |                                          nested-date-histo |         288.1 |  6.993 |    ms |
|  90th percentile service time |                                          nested-date-histo |         294.6 |   8.32 |    ms |
|  99th percentile service time |                                          nested-date-histo |         306.9 |  10.09 |    ms |
| 100th percentile service time |                                          nested-date-histo |         310.2 |   10.9 |    ms |
|                    error rate |                                          nested-date-histo |             0 |      0 |     % |
|                Min Throughput |          randomized-nested-queries-with-inner-hits_default |            18 |     18 | ops/s |
|               Mean Throughput |          randomized-nested-queries-with-inner-hits_default |            18 |  18.01 | ops/s |
|             Median Throughput |          randomized-nested-queries-with-inner-hits_default |            18 |  18.01 | ops/s |
|                Max Throughput |          randomized-nested-queries-with-inner-hits_default |            18 |  18.01 | ops/s |
|  50th percentile service time |          randomized-nested-queries-with-inner-hits_default |         18.42 |  16.32 |    ms |
|  90th percentile service time |          randomized-nested-queries-with-inner-hits_default |         23.25 |  25.43 |    ms |
|  99th percentile service time |          randomized-nested-queries-with-inner-hits_default |          26.6 |  38.89 |    ms |
| 100th percentile service time |          randomized-nested-queries-with-inner-hits_default |         31.21 |  41.37 |    ms |
|                    error rate |          randomized-nested-queries-with-inner-hits_default |             0 |      0 |     % |
|                Min Throughput | randomized-nested-queries-with-inner-hits_default_big_size |            16 |     16 | ops/s |
|               Mean Throughput | randomized-nested-queries-with-inner-hits_default_big_size |            16 |  16.01 | ops/s |
|             Median Throughput | randomized-nested-queries-with-inner-hits_default_big_size |            16 |     16 | ops/s |
|                Max Throughput | randomized-nested-queries-with-inner-hits_default_big_size |         16.01 |  16.01 | ops/s |
|  50th percentile service time | randomized-nested-queries-with-inner-hits_default_big_size |         22.71 |  20.08 |    ms |
|  90th percentile service time | randomized-nested-queries-with-inner-hits_default_big_size |         28.28 |  27.86 |    ms |
|  99th percentile service time | randomized-nested-queries-with-inner-hits_default_big_size |          32.4 |  40.09 |    ms |
| 100th percentile service time | randomized-nested-queries-with-inner-hits_default_big_size |         35.47 |  55.46 |    ms |
|                    error rate | randomized-nested-queries-with-inner-hits_default_big_size |             0 |      0 |     % |
