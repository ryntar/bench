# Rally pmc: Elasticsearch 9.5.7 vs ryntar 1.0.0 (same Mac, 2026-12-09)

|                        Metric |                          Task | Elasticsearch | ryntar |    Unit |
|------------------------------:|------------------------------:|--------------:|-------:|--------:|
|                    Store size |                               |         19.57 |  14.95 |      GB |
|                 Segment count |                               |            72 |     33 |         |
|                Min Throughput |                  index-append |          1267 |        |  docs/s |
|               Mean Throughput |                  index-append |          1389 |        |  docs/s |
|             Median Throughput |                  index-append |          1391 |        |  docs/s |
|                Max Throughput |                  index-append |          1535 |        |  docs/s |
|  50th percentile service time |                  index-append |          2175 |        |      ms |
|  90th percentile service time |                  index-append |          6658 |        |      ms |
|  99th percentile service time |                  index-append |     1.352e+04 |        |      ms |
| 100th percentile service time |                  index-append |     1.725e+04 |        |      ms |
|                    error rate |                  index-append |             0 |      0 |       % |
|                Min Throughput |                       default |         19.96 |  20.02 |   ops/s |
|               Mean Throughput |                       default |         19.97 |  20.02 |   ops/s |
|             Median Throughput |                       default |         19.97 |  20.02 |   ops/s |
|                Max Throughput |                       default |         19.97 |  20.03 |   ops/s |
|  50th percentile service time |                       default |         5.826 |  1.496 |      ms |
|  90th percentile service time |                       default |         7.206 |  1.654 |      ms |
|  99th percentile service time |                       default |         8.032 |  2.407 |      ms |
| 100th percentile service time |                       default |         8.319 |  3.214 |      ms |
|                    error rate |                       default |             0 |      0 |       % |
|                Min Throughput |                          term |            20 |     20 |   ops/s |
|               Mean Throughput |                          term |            20 |     20 |   ops/s |
|             Median Throughput |                          term |            20 |     20 |   ops/s |
|                Max Throughput |                          term |            20 |  20.01 |   ops/s |
|  50th percentile service time |                          term |         4.189 |  1.905 |      ms |
|  90th percentile service time |                          term |         5.028 |  2.545 |      ms |
|  99th percentile service time |                          term |         5.732 |  3.347 |      ms |
| 100th percentile service time |                          term |         6.263 |  10.37 |      ms |
|                    error rate |                          term |             0 |      0 |       % |
|                Min Throughput |                        phrase |         20.01 |  20.01 |   ops/s |
|               Mean Throughput |                        phrase |         20.01 |  20.01 |   ops/s |
|             Median Throughput |                        phrase |         20.01 |  20.01 |   ops/s |
|                Max Throughput |                        phrase |         20.01 |  20.02 |   ops/s |
|  50th percentile service time |                        phrase |         4.049 |  1.987 |      ms |
|  90th percentile service time |                        phrase |          4.68 |  2.133 |      ms |
|  99th percentile service time |                        phrase |         5.554 |  3.323 |      ms |
| 100th percentile service time |                        phrase |         5.878 |  3.457 |      ms |
|                    error rate |                        phrase |             0 |      0 |       % |
|                Min Throughput | articles_monthly_agg_uncached |         19.98 |  20.02 |   ops/s |
|               Mean Throughput | articles_monthly_agg_uncached |         19.98 |  20.02 |   ops/s |
|             Median Throughput | articles_monthly_agg_uncached |         19.98 |  20.02 |   ops/s |
|                Max Throughput | articles_monthly_agg_uncached |         19.98 |  20.03 |   ops/s |
|  50th percentile service time | articles_monthly_agg_uncached |          8.82 |  2.698 |      ms |
|  90th percentile service time | articles_monthly_agg_uncached |         10.42 |  2.885 |      ms |
|  99th percentile service time | articles_monthly_agg_uncached |         11.66 |  3.423 |      ms |
| 100th percentile service time | articles_monthly_agg_uncached |         12.94 |  4.062 |      ms |
|                    error rate | articles_monthly_agg_uncached |             0 |      0 |       % |
|                Min Throughput |   articles_monthly_agg_cached |         20.02 |  20.03 |   ops/s |
|               Mean Throughput |   articles_monthly_agg_cached |         20.02 |  20.03 |   ops/s |
|             Median Throughput |   articles_monthly_agg_cached |         20.02 |  20.03 |   ops/s |
|                Max Throughput |   articles_monthly_agg_cached |         20.02 |  20.03 |   ops/s |
|  50th percentile service time |   articles_monthly_agg_cached |         2.288 | 0.5211 |      ms |
|  90th percentile service time |   articles_monthly_agg_cached |         2.719 |  0.611 |      ms |
|  99th percentile service time |   articles_monthly_agg_cached |         3.572 |  1.572 |      ms |
| 100th percentile service time |   articles_monthly_agg_cached |         4.221 |  1.669 |      ms |
|                    error rate |   articles_monthly_agg_cached |             0 |      0 |       % |
|                Min Throughput |                        scroll |         12.57 |  12.58 | pages/s |
|               Mean Throughput |                        scroll |         12.62 |  12.63 | pages/s |
|             Median Throughput |                        scroll |         12.61 |  12.62 | pages/s |
|                Max Throughput |                        scroll |         12.72 |  12.73 | pages/s |
|  50th percentile service time |                        scroll |         112.3 |  94.01 |      ms |
|  90th percentile service time |                        scroll |         117.5 |  98.15 |      ms |
|  99th percentile service time |                        scroll |         121.2 |    100 |      ms |
| 100th percentile service time |                        scroll |         121.8 |  100.1 |      ms |
|                    error rate |                        scroll |             0 |      0 |       % |
| 100th percentile service time |                  put-settings |               | 0.9137 |      ms |
|                    error rate |                  put-settings |               |    100 |       % |
