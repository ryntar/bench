# Rally geonames: Elasticsearch 9.5.7 vs ryntar 1.0.0 (same Mac, 2026-12-09)

|                        Metric |                                       Task | Elasticsearch | ryntar |    Unit |
|------------------------------:|-------------------------------------------:|--------------:|-------:|--------:|
|                    Store size |                                            |          2.77 |  2.434 |      GB |
|                 Segment count |                                            |            44 |     80 |         |
|                    error rate |                               index-append |             0 |      0 |       % |
|                Min Throughput |                                index-stats |         90.03 |  90.04 |   ops/s |
|               Mean Throughput |                                index-stats |         90.04 |  90.06 |   ops/s |
|             Median Throughput |                                index-stats |         90.04 |  90.05 |   ops/s |
|                Max Throughput |                                index-stats |         90.07 |  90.12 |   ops/s |
|  50th percentile service time |                                index-stats |         1.726 | 0.6707 |      ms |
|  90th percentile service time |                                index-stats |         2.501 | 0.7736 |      ms |
|  99th percentile service time |                                index-stats |         3.294 | 0.9469 |      ms |
| 100th percentile service time |                                index-stats |         13.31 |  4.773 |      ms |
|                    error rate |                                index-stats |             0 |      0 |       % |
|                Min Throughput |                                 node-stats |         991.6 |   4116 |   ops/s |
|               Mean Throughput |                                 node-stats |         991.6 |   4116 |   ops/s |
|             Median Throughput |                                 node-stats |         991.6 |   4116 |   ops/s |
|                Max Throughput |                                 node-stats |         991.6 |   4116 |   ops/s |
|  50th percentile service time |                                 node-stats |        0.6098 |  0.118 |      ms |
|  90th percentile service time |                                 node-stats |        0.7737 | 0.1669 |      ms |
|  99th percentile service time |                                 node-stats |         1.003 | 0.2441 |      ms |
| 100th percentile service time |                                 node-stats |         1.262 | 0.4843 |      ms |
|                    error rate |                                 node-stats |             0 |      0 |       % |
|                Min Throughput |                                    default |         49.74 |  50.02 |   ops/s |
|               Mean Throughput |                                    default |         49.85 |  50.03 |   ops/s |
|             Median Throughput |                                    default |         49.86 |  50.03 |   ops/s |
|                Max Throughput |                                    default |          49.9 |  50.05 |   ops/s |
|  50th percentile service time |                                    default |           2.5 |  0.738 |      ms |
|  90th percentile service time |                                    default |         3.401 | 0.8513 |      ms |
|  99th percentile service time |                                    default |         4.893 |  1.709 |      ms |
| 100th percentile service time |                                    default |         10.53 |  4.758 |      ms |
|                    error rate |                                    default |             0 |      0 |       % |
|                Min Throughput |                                       term |         99.85 |   99.8 |   ops/s |
|               Mean Throughput |                                       term |         99.91 |  99.87 |   ops/s |
|             Median Throughput |                                       term |         99.91 |  99.89 |   ops/s |
|                Max Throughput |                                       term |         99.94 |  99.92 |   ops/s |
|  50th percentile service time |                                       term |         1.865 | 0.8485 |      ms |
|  90th percentile service time |                                       term |         2.333 |  0.938 |      ms |
|  99th percentile service time |                                       term |         2.791 |  1.756 |      ms |
| 100th percentile service time |                                       term |         3.685 |  5.706 |      ms |
|                    error rate |                                       term |             0 |      0 |       % |
|                Min Throughput |                                     phrase |         109.7 |  109.4 |   ops/s |
|               Mean Throughput |                                     phrase |         109.8 |  109.6 |   ops/s |
|             Median Throughput |                                     phrase |         109.8 |  109.7 |   ops/s |
|                Max Throughput |                                     phrase |         109.9 |  109.8 |   ops/s |
|  50th percentile service time |                                     phrase |         1.626 | 0.9303 |      ms |
|  90th percentile service time |                                     phrase |         2.151 |  1.037 |      ms |
|  99th percentile service time |                                     phrase |         3.007 |  1.757 |      ms |
| 100th percentile service time |                                     phrase |         22.39 |  4.486 |      ms |
|                    error rate |                                     phrase |             0 |      0 |       % |
|                Min Throughput |                       country_agg_uncached |             3 |   3.01 |   ops/s |
|               Mean Throughput |                       country_agg_uncached |          3.01 |   3.01 |   ops/s |
|             Median Throughput |                       country_agg_uncached |          3.01 |   3.01 |   ops/s |
|                Max Throughput |                       country_agg_uncached |          3.01 |   3.01 |   ops/s |
|  50th percentile service time |                       country_agg_uncached |          59.7 |  21.86 |      ms |
|  90th percentile service time |                       country_agg_uncached |          66.5 |  27.27 |      ms |
|  99th percentile service time |                       country_agg_uncached |         69.61 |  29.94 |      ms |
| 100th percentile service time |                       country_agg_uncached |         70.44 |  30.09 |      ms |
|                    error rate |                       country_agg_uncached |             0 |      0 |       % |
|                Min Throughput |                         country_agg_cached |         99.48 |  99.83 |   ops/s |
|               Mean Throughput |                         country_agg_cached |         99.62 |  99.88 |   ops/s |
|             Median Throughput |                         country_agg_cached |         99.63 |  99.88 |   ops/s |
|                Max Throughput |                         country_agg_cached |         99.71 |  99.91 |   ops/s |
|  50th percentile service time |                         country_agg_cached |          1.51 | 0.4441 |      ms |
|  90th percentile service time |                         country_agg_cached |         1.777 | 0.5257 |      ms |
|  99th percentile service time |                         country_agg_cached |         2.429 |  1.222 |      ms |
| 100th percentile service time |                         country_agg_cached |         21.14 |  2.537 |      ms |
|                    error rate |                         country_agg_cached |             0 |      0 |       % |
|                Min Throughput |                                     scroll |         20.06 |  20.06 | pages/s |
|               Mean Throughput |                                     scroll |         20.07 |  20.08 | pages/s |
|             Median Throughput |                                     scroll |         20.07 |  20.07 | pages/s |
|                Max Throughput |                                     scroll |         20.08 |  20.09 | pages/s |
|  50th percentile service time |                                     scroll |         110.6 |  78.25 |      ms |
|  90th percentile service time |                                     scroll |         112.8 |  81.01 |      ms |
|  99th percentile service time |                                     scroll |         121.4 |  89.07 |      ms |
| 100th percentile service time |                                     scroll |         124.9 |  91.23 |      ms |
|                    error rate |                                     scroll |             0 |      0 |       % |
|                Min Throughput |                                 expression |           1.5 |    1.5 |   ops/s |
|               Mean Throughput |                                 expression |           1.5 |   1.51 |   ops/s |
|             Median Throughput |                                 expression |           1.5 |   1.51 |   ops/s |
|                Max Throughput |                                 expression |          1.51 |   1.51 |   ops/s |
|  50th percentile service time |                                 expression |         97.34 |  56.05 |      ms |
|  90th percentile service time |                                 expression |         101.8 |  60.94 |      ms |
|  99th percentile service time |                                 expression |         106.8 |  62.85 |      ms |
| 100th percentile service time |                                 expression |         109.6 |  63.24 |      ms |
|                    error rate |                                 expression |             0 |      0 |       % |
|                Min Throughput |                            painless_static |           1.1 |    1.1 |   ops/s |
|               Mean Throughput |                            painless_static |           1.1 |    1.1 |   ops/s |
|             Median Throughput |                            painless_static |           1.1 |    1.1 |   ops/s |
|                Max Throughput |                            painless_static |           1.1 |   1.11 |   ops/s |
|  50th percentile service time |                            painless_static |         135.7 |  57.02 |      ms |
|  90th percentile service time |                            painless_static |         142.4 |  62.98 |      ms |
|  99th percentile service time |                            painless_static |         148.7 |  64.87 |      ms |
| 100th percentile service time |                            painless_static |         149.7 |  67.47 |      ms |
|                    error rate |                            painless_static |             0 |      0 |       % |
|                Min Throughput |                           painless_dynamic |           1.4 |    1.4 |   ops/s |
|               Mean Throughput |                           painless_dynamic |           1.4 |   1.41 |   ops/s |
|             Median Throughput |                           painless_dynamic |           1.4 |   1.41 |   ops/s |
|                Max Throughput |                           painless_dynamic |           1.4 |   1.41 |   ops/s |
|  50th percentile service time |                           painless_dynamic |           138 |  53.51 |      ms |
|  90th percentile service time |                           painless_dynamic |         144.4 |  61.44 |      ms |
|  99th percentile service time |                           painless_dynamic |         148.4 |  62.71 |      ms |
| 100th percentile service time |                           painless_dynamic |         149.9 |  62.81 |      ms |
|                    error rate |                           painless_dynamic |             0 |      0 |       % |
|                Min Throughput |             decay_geo_gauss_function_score |             1 |      1 |   ops/s |
|               Mean Throughput |             decay_geo_gauss_function_score |             1 |      1 |   ops/s |
|             Median Throughput |             decay_geo_gauss_function_score |             1 |      1 |   ops/s |
|                Max Throughput |             decay_geo_gauss_function_score |             1 |      1 |   ops/s |
|  50th percentile service time |             decay_geo_gauss_function_score |           111 |  72.22 |      ms |
|  90th percentile service time |             decay_geo_gauss_function_score |         115.3 |   76.4 |      ms |
|  99th percentile service time |             decay_geo_gauss_function_score |         123.2 |  79.91 |      ms |
| 100th percentile service time |             decay_geo_gauss_function_score |         123.8 |   80.2 |      ms |
|                    error rate |             decay_geo_gauss_function_score |             0 |      0 |       % |
|                Min Throughput |               decay_geo_gauss_script_score |             1 |      1 |   ops/s |
|               Mean Throughput |               decay_geo_gauss_script_score |             1 |      1 |   ops/s |
|             Median Throughput |               decay_geo_gauss_script_score |             1 |      1 |   ops/s |
|                Max Throughput |               decay_geo_gauss_script_score |             1 |      1 |   ops/s |
|  50th percentile service time |               decay_geo_gauss_script_score |         122.4 |  111.4 |      ms |
|  90th percentile service time |               decay_geo_gauss_script_score |           127 |    125 |      ms |
|  99th percentile service time |               decay_geo_gauss_script_score |         131.2 |  128.4 |      ms |
| 100th percentile service time |               decay_geo_gauss_script_score |         131.4 |  134.1 |      ms |
|                    error rate |               decay_geo_gauss_script_score |             0 |      0 |       % |
|                Min Throughput |                 field_value_function_score |           1.5 |    1.5 |   ops/s |
|               Mean Throughput |                 field_value_function_score |          1.51 |   1.51 |   ops/s |
|             Median Throughput |                 field_value_function_score |          1.51 |   1.51 |   ops/s |
|                Max Throughput |                 field_value_function_score |          1.51 |   1.51 |   ops/s |
|  50th percentile service time |                 field_value_function_score |         48.76 |  44.85 |      ms |
|  90th percentile service time |                 field_value_function_score |         52.65 |  48.85 |      ms |
|  99th percentile service time |                 field_value_function_score |         56.14 |  59.13 |      ms |
| 100th percentile service time |                 field_value_function_score |         58.99 |  61.09 |      ms |
|                    error rate |                 field_value_function_score |             0 |      0 |       % |
|                Min Throughput |                   field_value_script_score |           1.5 |    1.5 |   ops/s |
|               Mean Throughput |                   field_value_script_score |           1.5 |   1.51 |   ops/s |
|             Median Throughput |                   field_value_script_score |           1.5 |   1.51 |   ops/s |
|                Max Throughput |                   field_value_script_score |          1.51 |   1.51 |   ops/s |
|  50th percentile service time |                   field_value_script_score |         70.52 |  48.73 |      ms |
|  90th percentile service time |                   field_value_script_score |         74.37 |  54.61 |      ms |
|  99th percentile service time |                   field_value_script_score |         79.13 |  59.13 |      ms |
| 100th percentile service time |                   field_value_script_score |         79.65 |  60.31 |      ms |
|                    error rate |                   field_value_script_score |             0 |      0 |       % |
|                Min Throughput |                                large_terms |           1.1 |    1.1 |   ops/s |
|               Mean Throughput |                                large_terms |           1.1 |    1.1 |   ops/s |
|             Median Throughput |                                large_terms |           1.1 |    1.1 |   ops/s |
|                Max Throughput |                                large_terms |           1.1 |    1.1 |   ops/s |
|  50th percentile service time |                                large_terms |         69.06 |   40.7 |      ms |
|  90th percentile service time |                                large_terms |         78.06 |  48.14 |      ms |
|  99th percentile service time |                                large_terms |         81.09 |  51.12 |      ms |
| 100th percentile service time |                                large_terms |         82.45 |  51.91 |      ms |
|                    error rate |                                large_terms |             0 |      0 |       % |
|                Min Throughput |                       large_filtered_terms |           1.1 |    1.1 |   ops/s |
|               Mean Throughput |                       large_filtered_terms |           1.1 |    1.1 |   ops/s |
|             Median Throughput |                       large_filtered_terms |           1.1 |    1.1 |   ops/s |
|                Max Throughput |                       large_filtered_terms |           1.1 |   1.11 |   ops/s |
|  50th percentile service time |                       large_filtered_terms |         66.92 |  46.24 |      ms |
|  90th percentile service time |                       large_filtered_terms |         77.84 |  54.41 |      ms |
|  99th percentile service time |                       large_filtered_terms |         83.19 |  57.42 |      ms |
| 100th percentile service time |                       large_filtered_terms |         86.29 |  57.53 |      ms |
|                    error rate |                       large_filtered_terms |             0 |      0 |       % |
|                Min Throughput |                     large_prohibited_terms |           1.1 |    1.1 |   ops/s |
|               Mean Throughput |                     large_prohibited_terms |           1.1 |    1.1 |   ops/s |
|             Median Throughput |                     large_prohibited_terms |           1.1 |    1.1 |   ops/s |
|                Max Throughput |                     large_prohibited_terms |           1.1 |   1.11 |   ops/s |
|  50th percentile service time |                     large_prohibited_terms |          67.1 |  43.37 |      ms |
|  90th percentile service time |                     large_prohibited_terms |         76.13 |  48.52 |      ms |
|  99th percentile service time |                     large_prohibited_terms |         79.92 |  51.32 |      ms |
| 100th percentile service time |                     large_prohibited_terms |         83.71 |  51.68 |      ms |
|                    error rate |                     large_prohibited_terms |             0 |      0 |       % |
|                Min Throughput |                       desc_sort_population |           1.5 |    1.5 |   ops/s |
|               Mean Throughput |                       desc_sort_population |          1.51 |   1.51 |   ops/s |
|             Median Throughput |                       desc_sort_population |          1.51 |   1.51 |   ops/s |
|                Max Throughput |                       desc_sort_population |          1.51 |   1.51 |   ops/s |
|  50th percentile service time |                       desc_sort_population |         4.816 |  1.755 |      ms |
|  90th percentile service time |                       desc_sort_population |         5.486 |  2.011 |      ms |
|  99th percentile service time |                       desc_sort_population |         6.294 |  3.031 |      ms |
| 100th percentile service time |                       desc_sort_population |         7.917 |  3.214 |      ms |
|                    error rate |                       desc_sort_population |             0 |      0 |       % |
|                Min Throughput |    desc_sort_population_can_match_shortcut |           1.5 |    1.5 |   ops/s |
|               Mean Throughput |    desc_sort_population_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|             Median Throughput |    desc_sort_population_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|                Max Throughput |    desc_sort_population_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|  50th percentile service time |    desc_sort_population_can_match_shortcut |         5.288 |   2.32 |      ms |
|  90th percentile service time |    desc_sort_population_can_match_shortcut |         6.242 |  2.747 |      ms |
|  99th percentile service time |    desc_sort_population_can_match_shortcut |         6.631 |   3.93 |      ms |
| 100th percentile service time |    desc_sort_population_can_match_shortcut |         6.935 |  4.074 |      ms |
|                    error rate |    desc_sort_population_can_match_shortcut |             0 |      0 |       % |
|                Min Throughput | desc_sort_population_no_can_match_shortcut |           1.5 |    1.5 |   ops/s |
|               Mean Throughput | desc_sort_population_no_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|             Median Throughput | desc_sort_population_no_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|                Max Throughput | desc_sort_population_no_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|  50th percentile service time | desc_sort_population_no_can_match_shortcut |         4.706 |  2.314 |      ms |
|  90th percentile service time | desc_sort_population_no_can_match_shortcut |         5.533 |  2.711 |      ms |
|  99th percentile service time | desc_sort_population_no_can_match_shortcut |         6.321 |  3.331 |      ms |
| 100th percentile service time | desc_sort_population_no_can_match_shortcut |         6.554 |  3.619 |      ms |
|                    error rate | desc_sort_population_no_can_match_shortcut |             0 |      0 |       % |
|                Min Throughput |                        asc_sort_population |           1.5 |    1.5 |   ops/s |
|               Mean Throughput |                        asc_sort_population |          1.51 |   1.51 |   ops/s |
|             Median Throughput |                        asc_sort_population |          1.51 |   1.51 |   ops/s |
|                Max Throughput |                        asc_sort_population |          1.51 |   1.51 |   ops/s |
|  50th percentile service time |                        asc_sort_population |         4.037 |   1.44 |      ms |
|  90th percentile service time |                        asc_sort_population |           4.3 |  1.626 |      ms |
|  99th percentile service time |                        asc_sort_population |         5.138 |  2.619 |      ms |
| 100th percentile service time |                        asc_sort_population |         5.373 |  2.836 |      ms |
|                    error rate |                        asc_sort_population |             0 |      0 |       % |
|                Min Throughput |             asc_sort_with_after_population |           1.5 |    1.5 |   ops/s |
|               Mean Throughput |             asc_sort_with_after_population |          1.51 |   1.51 |   ops/s |
|             Median Throughput |             asc_sort_with_after_population |          1.51 |   1.51 |   ops/s |
|                Max Throughput |             asc_sort_with_after_population |          1.51 |   1.51 |   ops/s |
|  50th percentile service time |             asc_sort_with_after_population |         4.207 |  1.756 |      ms |
|  90th percentile service time |             asc_sort_with_after_population |         4.783 |  1.979 |      ms |
|  99th percentile service time |             asc_sort_with_after_population |         12.53 |  2.239 |      ms |
| 100th percentile service time |             asc_sort_with_after_population |         25.63 |  2.318 |      ms |
|                    error rate |             asc_sort_with_after_population |             0 |      0 |       % |
|                Min Throughput |                        desc_sort_geonameid |          6.02 |   6.02 |   ops/s |
|               Mean Throughput |                        desc_sort_geonameid |          6.02 |   6.02 |   ops/s |
|             Median Throughput |                        desc_sort_geonameid |          6.02 |   6.02 |   ops/s |
|                Max Throughput |                        desc_sort_geonameid |          6.03 |   6.03 |   ops/s |
|  50th percentile service time |                        desc_sort_geonameid |         7.713 |   1.15 |      ms |
|  90th percentile service time |                        desc_sort_geonameid |         8.329 |  1.375 |      ms |
|  99th percentile service time |                        desc_sort_geonameid |         9.731 |  1.768 |      ms |
| 100th percentile service time |                        desc_sort_geonameid |         10.42 |   1.81 |      ms |
|                    error rate |                        desc_sort_geonameid |             0 |      0 |       % |
|                Min Throughput |             desc_sort_with_after_geonameid |          6.02 |   6.02 |   ops/s |
|               Mean Throughput |             desc_sort_with_after_geonameid |          6.02 |   6.02 |   ops/s |
|             Median Throughput |             desc_sort_with_after_geonameid |          6.02 |   6.02 |   ops/s |
|                Max Throughput |             desc_sort_with_after_geonameid |          6.03 |   6.03 |   ops/s |
|  50th percentile service time |             desc_sort_with_after_geonameid |         14.28 |  1.142 |      ms |
|  90th percentile service time |             desc_sort_with_after_geonameid |         15.79 |  1.338 |      ms |
|  99th percentile service time |             desc_sort_with_after_geonameid |         21.97 |  1.475 |      ms |
| 100th percentile service time |             desc_sort_with_after_geonameid |         22.75 |  1.506 |      ms |
|                    error rate |             desc_sort_with_after_geonameid |             0 |      0 |       % |
|                Min Throughput |                         asc_sort_geonameid |          6.02 |   6.02 |   ops/s |
|               Mean Throughput |                         asc_sort_geonameid |          6.02 |   6.02 |   ops/s |
|             Median Throughput |                         asc_sort_geonameid |          6.02 |   6.02 |   ops/s |
|                Max Throughput |                         asc_sort_geonameid |          6.03 |   6.03 |   ops/s |
|  50th percentile service time |                         asc_sort_geonameid |         4.607 |  1.088 |      ms |
|  90th percentile service time |                         asc_sort_geonameid |         5.417 |   1.28 |      ms |
|  99th percentile service time |                         asc_sort_geonameid |         6.358 |  1.481 |      ms |
| 100th percentile service time |                         asc_sort_geonameid |         6.447 |  1.576 |      ms |
|                    error rate |                         asc_sort_geonameid |             0 |      0 |       % |
|                Min Throughput |              asc_sort_with_after_geonameid |          6.02 |   6.02 |   ops/s |
|               Mean Throughput |              asc_sort_with_after_geonameid |          6.02 |   6.02 |   ops/s |
|             Median Throughput |              asc_sort_with_after_geonameid |          6.02 |   6.02 |   ops/s |
|                Max Throughput |              asc_sort_with_after_geonameid |          6.03 |   6.03 |   ops/s |
|  50th percentile service time |              asc_sort_with_after_geonameid |         7.956 |  1.171 |      ms |
|  90th percentile service time |              asc_sort_with_after_geonameid |         9.957 |   1.35 |      ms |
|  99th percentile service time |              asc_sort_with_after_geonameid |         10.66 |  1.677 |      ms |
| 100th percentile service time |              asc_sort_with_after_geonameid |         10.97 |  1.809 |      ms |
|                    error rate |              asc_sort_with_after_geonameid |             0 |      0 |       % |
|                Min Throughput |       sort_country_code_can_match_shortcut |           1.5 |    1.5 |   ops/s |
|               Mean Throughput |       sort_country_code_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|             Median Throughput |       sort_country_code_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|                Max Throughput |       sort_country_code_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|  50th percentile service time |       sort_country_code_can_match_shortcut |         5.741 |  1.852 |      ms |
|  90th percentile service time |       sort_country_code_can_match_shortcut |          6.82 |  2.117 |      ms |
|  99th percentile service time |       sort_country_code_can_match_shortcut |         7.453 |  2.283 |      ms |
| 100th percentile service time |       sort_country_code_can_match_shortcut |         7.498 |  3.017 |      ms |
|                    error rate |       sort_country_code_can_match_shortcut |             0 |      0 |       % |
|                Min Throughput |    sort_country_code_no_can_match_shortcut |           1.5 |    1.5 |   ops/s |
|               Mean Throughput |    sort_country_code_no_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|             Median Throughput |    sort_country_code_no_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|                Max Throughput |    sort_country_code_no_can_match_shortcut |          1.51 |   1.51 |   ops/s |
|  50th percentile service time |    sort_country_code_no_can_match_shortcut |         5.471 |  1.906 |      ms |
|  90th percentile service time |    sort_country_code_no_can_match_shortcut |         6.232 |  2.187 |      ms |
|  99th percentile service time |    sort_country_code_no_can_match_shortcut |         6.755 |  2.907 |      ms |
| 100th percentile service time |    sort_country_code_no_can_match_shortcut |          6.81 |   3.25 |      ms |
|                    error rate |    sort_country_code_no_can_match_shortcut |             0 |      0 |       % |
