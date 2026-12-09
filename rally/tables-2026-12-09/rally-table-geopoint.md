# Rally geopoint: Elasticsearch 9.5.7 vs ryntar 1.0.0 (same Mac, 2026-12-09)

|                        Metric |                                  Task | Elasticsearch | ryntar |  Unit |
|------------------------------:|--------------------------------------:|--------------:|-------:|------:|
|                    Store size |                                       |         3.136 |  2.433 |    GB |
|                 Segment count |                                       |            49 |     75 |       |
|                    error rate |                          index-append |             0 |      0 |     % |
|                Min Throughput |                    polygon-intersects |         193.2 |   1125 | ops/s |
|               Mean Throughput |                    polygon-intersects |         193.2 |   1125 | ops/s |
|             Median Throughput |                    polygon-intersects |         193.2 |   1125 | ops/s |
|                Max Throughput |                    polygon-intersects |         193.2 |   1125 | ops/s |
|  50th percentile service time |                    polygon-intersects |         2.619 | 0.7332 |    ms |
|  90th percentile service time |                    polygon-intersects |          3.18 | 0.7434 |    ms |
|  99th percentile service time |                    polygon-intersects |         3.904 | 0.8573 |    ms |
| 100th percentile service time |                    polygon-intersects |         6.235 | 0.8747 |    ms |
|                    error rate |                    polygon-intersects |             0 |      0 |     % |
|                Min Throughput |               polygon-intersects-esql |         182.2 |   2737 | ops/s |
|               Mean Throughput |               polygon-intersects-esql |         182.2 |   2737 | ops/s |
|             Median Throughput |               polygon-intersects-esql |         182.2 |   2737 | ops/s |
|                Max Throughput |               polygon-intersects-esql |         182.2 |   2737 | ops/s |
|  50th percentile service time |               polygon-intersects-esql |         2.826 | 0.1891 |    ms |
|  90th percentile service time |               polygon-intersects-esql |         3.571 | 0.2031 |    ms |
|  99th percentile service time |               polygon-intersects-esql |          5.56 | 0.2064 |    ms |
| 100th percentile service time |               polygon-intersects-esql |         6.486 | 0.2097 |    ms |
|                    error rate |               polygon-intersects-esql |             0 |      0 |     % |
|                Min Throughput |         polygon-intersects-count-esql |           137 |  395.9 | ops/s |
|               Mean Throughput |         polygon-intersects-count-esql |           137 |  395.9 | ops/s |
|             Median Throughput |         polygon-intersects-count-esql |           137 |  395.9 | ops/s |
|                Max Throughput |         polygon-intersects-count-esql |           137 |  395.9 | ops/s |
|  50th percentile service time |         polygon-intersects-count-esql |         5.592 |  2.201 |    ms |
|  90th percentile service time |         polygon-intersects-count-esql |         6.311 |  2.603 |    ms |
|  99th percentile service time |         polygon-intersects-count-esql |         8.045 |  2.676 |    ms |
| 100th percentile service time |         polygon-intersects-count-esql |         8.257 |  2.682 |    ms |
|                    error rate |         polygon-intersects-count-esql |             0 |      0 |     % |
|                Min Throughput |                      polygon-contains |          1712 |   2654 | ops/s |
|               Mean Throughput |                      polygon-contains |          1712 |   2654 | ops/s |
|             Median Throughput |                      polygon-contains |          1712 |   2654 | ops/s |
|                Max Throughput |                      polygon-contains |          1712 |   2654 | ops/s |
|  50th percentile service time |                      polygon-contains |        0.3356 | 0.2425 |    ms |
|  90th percentile service time |                      polygon-contains |        0.4004 | 0.2588 |    ms |
|  99th percentile service time |                      polygon-contains |        0.5241 |  0.352 |    ms |
| 100th percentile service time |                      polygon-contains |        0.7115 |  0.364 |    ms |
|                    error rate |                      polygon-contains |             0 |      0 |     % |
|                Min Throughput |                 polygon-contains-esql |         736.1 |   3734 | ops/s |
|               Mean Throughput |                 polygon-contains-esql |         736.1 |   3734 | ops/s |
|             Median Throughput |                 polygon-contains-esql |         736.1 |   3734 | ops/s |
|                Max Throughput |                 polygon-contains-esql |         736.1 |   3734 | ops/s |
|  50th percentile service time |                 polygon-contains-esql |         1.082 | 0.1135 |    ms |
|  90th percentile service time |                 polygon-contains-esql |         1.267 | 0.1239 |    ms |
|  99th percentile service time |                 polygon-contains-esql |         1.446 | 0.1307 |    ms |
| 100th percentile service time |                 polygon-contains-esql |         1.552 | 0.1345 |    ms |
|                    error rate |                 polygon-contains-esql |             0 |      0 |     % |
|                Min Throughput |           polygon-contains-count-esql |         565.7 |   2542 | ops/s |
|               Mean Throughput |           polygon-contains-count-esql |         565.7 |   2542 | ops/s |
|             Median Throughput |           polygon-contains-count-esql |         565.7 |   2542 | ops/s |
|                Max Throughput |           polygon-contains-count-esql |         565.7 |   2542 | ops/s |
|  50th percentile service time |           polygon-contains-count-esql |         1.129 | 0.1858 |    ms |
|  90th percentile service time |           polygon-contains-count-esql |         1.315 | 0.2189 |    ms |
|  99th percentile service time |           polygon-contains-count-esql |           1.6 | 0.2508 |    ms |
| 100th percentile service time |           polygon-contains-count-esql |         1.606 | 0.2844 |    ms |
|                    error rate |           polygon-contains-count-esql |             0 |      0 |     % |
|                Min Throughput |                      polygon-disjoint |         229.2 |  621.9 | ops/s |
|               Mean Throughput |                      polygon-disjoint |         229.2 |  621.9 | ops/s |
|             Median Throughput |                      polygon-disjoint |         229.2 |  621.9 | ops/s |
|                Max Throughput |                      polygon-disjoint |         229.2 |  621.9 | ops/s |
|  50th percentile service time |                      polygon-disjoint |           2.5 |  1.467 |    ms |
|  90th percentile service time |                      polygon-disjoint |         2.948 |  1.485 |    ms |
|  99th percentile service time |                      polygon-disjoint |         3.403 |  1.587 |    ms |
| 100th percentile service time |                      polygon-disjoint |         3.461 |  1.597 |    ms |
|                    error rate |                      polygon-disjoint |             0 |      0 |     % |
|                Min Throughput |                 polygon-disjoint-esql |         396.5 |   1976 | ops/s |
|               Mean Throughput |                 polygon-disjoint-esql |         396.5 |   1976 | ops/s |
|             Median Throughput |                 polygon-disjoint-esql |         396.5 |   1976 | ops/s |
|                Max Throughput |                 polygon-disjoint-esql |         396.5 |   1976 | ops/s |
|  50th percentile service time |                 polygon-disjoint-esql |         1.915 | 0.2516 |    ms |
|  90th percentile service time |                 polygon-disjoint-esql |         2.061 | 0.2626 |    ms |
| 100th percentile service time |                 polygon-disjoint-esql |         2.247 | 0.5743 |    ms |
|                    error rate |                 polygon-disjoint-esql |             0 |      0 |     % |
|                Min Throughput |           polygon-disjoint-count-esql |           128 |  400.1 | ops/s |
|               Mean Throughput |           polygon-disjoint-count-esql |           128 |  400.1 | ops/s |
|             Median Throughput |           polygon-disjoint-count-esql |           128 |  400.1 | ops/s |
|                Max Throughput |           polygon-disjoint-count-esql |           128 |  400.1 | ops/s |
|  50th percentile service time |           polygon-disjoint-count-esql |         6.968 |  2.229 |    ms |
|  90th percentile service time |           polygon-disjoint-count-esql |         7.586 |  2.615 |    ms |
|  99th percentile service time |           polygon-disjoint-count-esql |          7.98 |   2.69 |    ms |
| 100th percentile service time |           polygon-disjoint-count-esql |         8.236 |  2.779 |    ms |
|                    error rate |           polygon-disjoint-count-esql |             0 |      0 |     % |
|                Min Throughput |                        polygon-within |         344.4 |   1157 | ops/s |
|               Mean Throughput |                        polygon-within |         344.4 |   1157 | ops/s |
|             Median Throughput |                        polygon-within |         344.4 |   1157 | ops/s |
|                Max Throughput |                        polygon-within |         344.4 |   1157 | ops/s |
|  50th percentile service time |                        polygon-within |         2.395 | 0.7217 |    ms |
|  90th percentile service time |                        polygon-within |         2.767 | 0.7343 |    ms |
|  99th percentile service time |                        polygon-within |         3.467 | 0.8424 |    ms |
| 100th percentile service time |                        polygon-within |         3.585 | 0.8455 |    ms |
|                    error rate |                        polygon-within |             0 |      0 |     % |
|                Min Throughput |                   polygon-within-esql |         451.6 |   2726 | ops/s |
|               Mean Throughput |                   polygon-within-esql |         451.6 |   2726 | ops/s |
|             Median Throughput |                   polygon-within-esql |         451.6 |   2726 | ops/s |
|                Max Throughput |                   polygon-within-esql |         451.6 |   2726 | ops/s |
|  50th percentile service time |                   polygon-within-esql |         1.794 | 0.1978 |    ms |
|  90th percentile service time |                   polygon-within-esql |         2.183 | 0.2033 |    ms |
|  99th percentile service time |                   polygon-within-esql |          2.57 | 0.2048 |    ms |
| 100th percentile service time |                   polygon-within-esql |         4.266 |  0.211 |    ms |
|                    error rate |                   polygon-within-esql |             0 |      0 |     % |
|                Min Throughput |             polygon-within-count-esql |         179.9 |  407.8 | ops/s |
|               Mean Throughput |             polygon-within-count-esql |         179.9 |  407.8 | ops/s |
|             Median Throughput |             polygon-within-count-esql |         179.9 |  407.8 | ops/s |
|                Max Throughput |             polygon-within-count-esql |         179.9 |  407.8 | ops/s |
|  50th percentile service time |             polygon-within-count-esql |         5.076 |  2.203 |    ms |
|  90th percentile service time |             polygon-within-count-esql |         5.824 |  2.606 |    ms |
|  99th percentile service time |             polygon-within-count-esql |         6.415 |  2.678 |    ms |
| 100th percentile service time |             polygon-within-count-esql |         6.644 |  2.727 |    ms |
|                    error rate |             polygon-within-count-esql |             0 |      0 |     % |
|                Min Throughput |                      polygon-centroid |         26.69 |  49.62 | ops/s |
|               Mean Throughput |                      polygon-centroid |         27.42 |  49.62 | ops/s |
|             Median Throughput |                      polygon-centroid |         27.42 |  49.62 | ops/s |
|                Max Throughput |                      polygon-centroid |         28.15 |  49.62 | ops/s |
|  50th percentile service time |                      polygon-centroid |         31.68 |  19.28 |    ms |
|  90th percentile service time |                      polygon-centroid |         32.82 |  19.63 |    ms |
| 100th percentile service time |                      polygon-centroid |         48.56 |  19.78 |    ms |
|                    error rate |                      polygon-centroid |             0 |      0 |     % |
|                Min Throughput |                 polygon-centroid-esql |         32.78 |  55.19 | ops/s |
|               Mean Throughput |                 polygon-centroid-esql |         32.78 |  55.19 | ops/s |
|             Median Throughput |                 polygon-centroid-esql |         32.78 |  55.19 | ops/s |
|                Max Throughput |                 polygon-centroid-esql |         32.78 |  55.19 | ops/s |
|  50th percentile service time |                 polygon-centroid-esql |         25.18 |  15.89 |    ms |
|  90th percentile service time |                 polygon-centroid-esql |         27.66 |   21.5 |    ms |
| 100th percentile service time |                 polygon-centroid-esql |         29.42 |  24.54 |    ms |
|                    error rate |                 polygon-centroid-esql |             0 |      0 |     % |
|                Min Throughput |                              centroid |         10.39 |  54.97 | ops/s |
|               Mean Throughput |                              centroid |         10.41 |  54.97 | ops/s |
|             Median Throughput |                              centroid |         10.41 |  54.97 | ops/s |
|                Max Throughput |                              centroid |         10.43 |  54.97 | ops/s |
|  50th percentile service time |                              centroid |            95 |  16.99 |    ms |
|  90th percentile service time |                              centroid |         98.08 |  17.03 |    ms |
| 100th percentile service time |                              centroid |         99.51 |   17.1 |    ms |
|                    error rate |                              centroid |             0 |      0 |     % |
|                Min Throughput |                         centroid-esql |          9.72 |  18.72 | ops/s |
|               Mean Throughput |                         centroid-esql |          9.73 |  18.72 | ops/s |
|             Median Throughput |                         centroid-esql |          9.73 |  18.72 | ops/s |
|                Max Throughput |                         centroid-esql |          9.74 |  18.72 | ops/s |
|  50th percentile service time |                         centroid-esql |         99.09 |  52.44 |    ms |
|  90th percentile service time |                         centroid-esql |         101.9 |  53.75 |    ms |
| 100th percentile service time |                         centroid-esql |           115 |  54.27 |    ms |
|                    error rate |                         centroid-esql |             0 |      0 |     % |
|                Min Throughput |             centroid-to_geopoint-esql |          9.78 |  18.76 | ops/s |
|               Mean Throughput |             centroid-to_geopoint-esql |          9.81 |  18.76 | ops/s |
|             Median Throughput |             centroid-to_geopoint-esql |          9.81 |  18.76 | ops/s |
|                Max Throughput |             centroid-to_geopoint-esql |          9.83 |  18.76 | ops/s |
|  50th percentile service time |             centroid-to_geopoint-esql |         99.39 |  52.47 |    ms |
|  90th percentile service time |             centroid-to_geopoint-esql |         101.5 |  54.06 |    ms |
| 100th percentile service time |             centroid-to_geopoint-esql |         103.4 |  54.72 |    ms |
|                    error rate |             centroid-to_geopoint-esql |             0 |      0 |     % |
|                Min Throughput |                       bbox-intersects |         105.9 |   1453 | ops/s |
|               Mean Throughput |                       bbox-intersects |         105.9 |   1453 | ops/s |
|             Median Throughput |                       bbox-intersects |         105.9 |   1453 | ops/s |
|                Max Throughput |                       bbox-intersects |         105.9 |   1453 | ops/s |
|  50th percentile service time |                       bbox-intersects |         8.009 | 0.5159 |    ms |
|  90th percentile service time |                       bbox-intersects |         8.551 | 0.5275 |    ms |
|  99th percentile service time |                       bbox-intersects |         9.879 | 0.6421 |    ms |
| 100th percentile service time |                       bbox-intersects |         10.81 | 0.6524 |    ms |
|                    error rate |                       bbox-intersects |             0 |      0 |     % |
|                Min Throughput |                  bbox-intersects-esql |         767.6 |   2941 | ops/s |
|               Mean Throughput |                  bbox-intersects-esql |         767.6 |   2941 | ops/s |
|             Median Throughput |                  bbox-intersects-esql |         767.6 |   2941 | ops/s |
|                Max Throughput |                  bbox-intersects-esql |         767.6 |   2941 | ops/s |
|  50th percentile service time |                  bbox-intersects-esql |        0.4659 | 0.1354 |    ms |
|  90th percentile service time |                  bbox-intersects-esql |        0.6243 | 0.1526 |    ms |
|  99th percentile service time |                  bbox-intersects-esql |         1.778 | 0.1655 |    ms |
| 100th percentile service time |                  bbox-intersects-esql |         1.792 | 0.3571 |    ms |
|                    error rate |                  bbox-intersects-esql |             0 |      0 |     % |
|                Min Throughput |                        distanceFilter |         184.6 |   1350 | ops/s |
|               Mean Throughput |                        distanceFilter |         184.6 |   1350 | ops/s |
|             Median Throughput |                        distanceFilter |         184.6 |   1350 | ops/s |
|                Max Throughput |                        distanceFilter |         184.6 |   1350 | ops/s |
|  50th percentile service time |                        distanceFilter |         4.343 | 0.5748 |    ms |
|  90th percentile service time |                        distanceFilter |         4.721 | 0.5814 |    ms |
|  99th percentile service time |                        distanceFilter |          5.35 | 0.6896 |    ms |
| 100th percentile service time |                        distanceFilter |         5.616 |  0.696 |    ms |
|                    error rate |                        distanceFilter |             0 |      0 |     % |
|                Min Throughput |                   distanceFilter-esql |         438.2 |   1951 | ops/s |
|               Mean Throughput |                   distanceFilter-esql |         438.2 |   1951 | ops/s |
|             Median Throughput |                   distanceFilter-esql |         438.2 |   1951 | ops/s |
|                Max Throughput |                   distanceFilter-esql |         438.2 |   1951 | ops/s |
|  50th percentile service time |                   distanceFilter-esql |         1.542 | 0.3117 |    ms |
|  90th percentile service time |                   distanceFilter-esql |         1.698 | 0.3271 |    ms |
|  99th percentile service time |                   distanceFilter-esql |         2.025 | 0.3372 |    ms |
| 100th percentile service time |                   distanceFilter-esql |         2.039 | 0.4849 |    ms |
|                    error rate |                   distanceFilter-esql |             0 |      0 |     % |
|                Min Throughput |                      distanceFilterEQ |           417 |   1568 | ops/s |
|               Mean Throughput |                      distanceFilterEQ |           417 |   1568 | ops/s |
|             Median Throughput |                      distanceFilterEQ |           417 |   1568 | ops/s |
|                Max Throughput |                      distanceFilterEQ |           417 |   1568 | ops/s |
|  50th percentile service time |                      distanceFilterEQ |         1.508 | 0.4182 |    ms |
|  90th percentile service time |                      distanceFilterEQ |         2.142 | 0.4283 |    ms |
|  99th percentile service time |                      distanceFilterEQ |         2.376 |  0.538 |    ms |
| 100th percentile service time |                      distanceFilterEQ |         2.459 |  0.553 |    ms |
|                    error rate |                      distanceFilterEQ |             0 |      0 |     % |
|                Min Throughput |                 distanceFilterEQ-esql |         228.3 |   1559 | ops/s |
|               Mean Throughput |                 distanceFilterEQ-esql |         228.3 |   1559 | ops/s |
|             Median Throughput |                 distanceFilterEQ-esql |         228.3 |   1559 | ops/s |
|                Max Throughput |                 distanceFilterEQ-esql |         228.3 |   1559 | ops/s |
|  50th percentile service time |                 distanceFilterEQ-esql |         3.778 | 0.3893 |    ms |
|  90th percentile service time |                 distanceFilterEQ-esql |         4.127 | 0.4482 |    ms |
|  99th percentile service time |                 distanceFilterEQ-esql |         4.451 | 0.4636 |    ms |
| 100th percentile service time |                 distanceFilterEQ-esql |         4.677 | 0.5566 |    ms |
|                    error rate |                 distanceFilterEQ-esql |             0 |      0 |     % |
|                Min Throughput |                     distanceFilterGTE |         416.2 |  579.9 | ops/s |
|               Mean Throughput |                     distanceFilterGTE |         416.2 |  579.9 | ops/s |
|             Median Throughput |                     distanceFilterGTE |         416.2 |  579.9 | ops/s |
|                Max Throughput |                     distanceFilterGTE |         416.2 |  579.9 | ops/s |
|  50th percentile service time |                     distanceFilterGTE |         1.582 |  1.526 |    ms |
|  90th percentile service time |                     distanceFilterGTE |         1.926 |  1.547 |    ms |
|  99th percentile service time |                     distanceFilterGTE |         2.002 |  1.659 |    ms |
| 100th percentile service time |                     distanceFilterGTE |         2.019 |  1.679 |    ms |
|                    error rate |                     distanceFilterGTE |             0 |      0 |     % |
|                Min Throughput |                distanceFilterGTE-esql |           605 |   1710 | ops/s |
|               Mean Throughput |                distanceFilterGTE-esql |           605 |   1710 | ops/s |
|             Median Throughput |                distanceFilterGTE-esql |           605 |   1710 | ops/s |
|                Max Throughput |                distanceFilterGTE-esql |           605 |   1710 | ops/s |
|  50th percentile service time |                distanceFilterGTE-esql |         1.302 | 0.3388 |    ms |
|  90th percentile service time |                distanceFilterGTE-esql |         1.414 | 0.3626 |    ms |
|  99th percentile service time |                distanceFilterGTE-esql |         1.514 | 0.3737 |    ms |
| 100th percentile service time |                distanceFilterGTE-esql |         1.559 | 0.5187 |    ms |
|                    error rate |                distanceFilterGTE-esql |             0 |      0 |     % |
|                Min Throughput |                  distanceFilter10kGTE |         22.51 |  142.7 | ops/s |
|               Mean Throughput |                  distanceFilter10kGTE |         22.51 |  142.7 | ops/s |
|             Median Throughput |                  distanceFilter10kGTE |         22.51 |  142.7 | ops/s |
|                Max Throughput |                  distanceFilter10kGTE |         22.51 |  142.7 | ops/s |
|  50th percentile service time |                  distanceFilter10kGTE |         39.23 |   5.56 |    ms |
|  90th percentile service time |                  distanceFilter10kGTE |         39.49 |  5.636 |    ms |
| 100th percentile service time |                  distanceFilter10kGTE |         39.79 |  5.646 |    ms |
|                    error rate |                  distanceFilter10kGTE |             0 |      0 |     % |
|                Min Throughput |             distanceFilter10kGTE-esql |         54.52 |  587.8 | ops/s |
|               Mean Throughput |             distanceFilter10kGTE-esql |         54.52 |  587.8 | ops/s |
|             Median Throughput |             distanceFilter10kGTE-esql |         54.52 |  587.8 | ops/s |
|                Max Throughput |             distanceFilter10kGTE-esql |         54.52 |  587.8 | ops/s |
|  50th percentile service time |             distanceFilter10kGTE-esql |         15.98 | 0.8274 |    ms |
|  90th percentile service time |             distanceFilter10kGTE-esql |          16.3 | 0.8665 |    ms |
| 100th percentile service time |             distanceFilter10kGTE-esql |         16.35 | 0.8777 |    ms |
|                    error rate |             distanceFilter10kGTE-esql |             0 |      0 |     % |
|                Min Throughput |                distanceFilterCount100 |         624.7 |   1261 | ops/s |
|               Mean Throughput |                distanceFilterCount100 |         624.7 |   1261 | ops/s |
|             Median Throughput |                distanceFilterCount100 |         624.7 |   1261 | ops/s |
|                Max Throughput |                distanceFilterCount100 |         624.7 |   1261 | ops/s |
|  50th percentile service time |                distanceFilterCount100 |         1.113 | 0.4679 |    ms |
|  90th percentile service time |                distanceFilterCount100 |         1.469 | 0.5084 |    ms |
| 100th percentile service time |                distanceFilterCount100 |         1.669 | 0.6485 |    ms |
|                    error rate |                distanceFilterCount100 |             0 |      0 |     % |
|                Min Throughput |           distanceFilterCount100-esql |         328.6 |   1353 | ops/s |
|               Mean Throughput |           distanceFilterCount100-esql |         328.6 |   1353 | ops/s |
|             Median Throughput |           distanceFilterCount100-esql |         328.6 |   1353 | ops/s |
|                Max Throughput |           distanceFilterCount100-esql |         328.6 |   1353 | ops/s |
|  50th percentile service time |           distanceFilterCount100-esql |         1.948 |  0.421 |    ms |
|  90th percentile service time |           distanceFilterCount100-esql |         2.069 | 0.4632 |    ms |
| 100th percentile service time |           distanceFilterCount100-esql |         2.261 | 0.4939 |    ms |
|                    error rate |           distanceFilterCount100-esql |             0 |      0 |     % |
|                Min Throughput |            distanceFilterCount100x200 |         215.4 |  432.1 | ops/s |
|               Mean Throughput |            distanceFilterCount100x200 |         215.4 |  432.1 | ops/s |
|             Median Throughput |            distanceFilterCount100x200 |         215.4 |  432.1 | ops/s |
|                Max Throughput |            distanceFilterCount100x200 |         215.4 |  432.1 | ops/s |
|  50th percentile service time |            distanceFilterCount100x200 |         3.336 |  1.939 |    ms |
|  90th percentile service time |            distanceFilterCount100x200 |         4.152 |  2.027 |    ms |
| 100th percentile service time |            distanceFilterCount100x200 |         4.727 |  2.294 |    ms |
|                    error rate |            distanceFilterCount100x200 |             0 |      0 |     % |
|                Min Throughput |       distanceFilterCount100x200-esql |         239.6 |  650.8 | ops/s |
|               Mean Throughput |       distanceFilterCount100x200-esql |         239.6 |  650.8 | ops/s |
|             Median Throughput |       distanceFilterCount100x200-esql |         239.6 |  650.8 | ops/s |
|                Max Throughput |       distanceFilterCount100x200-esql |         239.6 |  650.8 | ops/s |
|  50th percentile service time |       distanceFilterCount100x200-esql |         2.913 |   1.23 |    ms |
|  90th percentile service time |       distanceFilterCount100x200-esql |         3.282 |  1.312 |    ms |
| 100th percentile service time |       distanceFilterCount100x200-esql |         3.394 |  1.383 |    ms |
|                    error rate |       distanceFilterCount100x200-esql |             0 |      0 |     % |
|                Min Throughput |                distanceFilterCount200 |         320.3 |  571.1 | ops/s |
|               Mean Throughput |                distanceFilterCount200 |         320.3 |  571.1 | ops/s |
|             Median Throughput |                distanceFilterCount200 |         320.3 |  571.1 | ops/s |
|                Max Throughput |                distanceFilterCount200 |         320.3 |  571.1 | ops/s |
|  50th percentile service time |                distanceFilterCount200 |         2.511 |  1.488 |    ms |
|  90th percentile service time |                distanceFilterCount200 |         2.684 |  1.542 |    ms |
| 100th percentile service time |                distanceFilterCount200 |         2.883 |  1.672 |    ms |
|                    error rate |                distanceFilterCount200 |             0 |      0 |     % |
|                Min Throughput |           distanceFilterCount200-esql |         349.8 |  629.4 | ops/s |
|               Mean Throughput |           distanceFilterCount200-esql |         349.8 |  629.4 | ops/s |
|             Median Throughput |           distanceFilterCount200-esql |         349.8 |  629.4 | ops/s |
|                Max Throughput |           distanceFilterCount200-esql |         349.8 |  629.4 | ops/s |
|  50th percentile service time |           distanceFilterCount200-esql |         1.971 |  1.165 |    ms |
|  90th percentile service time |           distanceFilterCount200-esql |         2.063 |  1.267 |    ms |
| 100th percentile service time |           distanceFilterCount200-esql |         2.181 |  1.362 |    ms |
|                    error rate |           distanceFilterCount200-esql |             0 |      0 |     % |
|                Min Throughput |            distanceFilterCount200x300 |          90.1 |  242.9 | ops/s |
|               Mean Throughput |            distanceFilterCount200x300 |          90.1 |  242.9 | ops/s |
|             Median Throughput |            distanceFilterCount200x300 |          90.1 |  242.9 | ops/s |
|                Max Throughput |            distanceFilterCount200x300 |          90.1 |  242.9 | ops/s |
|  50th percentile service time |            distanceFilterCount200x300 |         10.19 |  3.631 |    ms |
|  90th percentile service time |            distanceFilterCount200x300 |         11.49 |  3.762 |    ms |
| 100th percentile service time |            distanceFilterCount200x300 |         12.48 |  3.903 |    ms |
|                    error rate |            distanceFilterCount200x300 |             0 |      0 |     % |
|                Min Throughput |        distanceFilterCount200x300-alt |         107.5 |    235 | ops/s |
|               Mean Throughput |        distanceFilterCount200x300-alt |         107.5 |    235 | ops/s |
|             Median Throughput |        distanceFilterCount200x300-alt |         107.5 |    235 | ops/s |
|                Max Throughput |        distanceFilterCount200x300-alt |         107.5 |    235 | ops/s |
|  50th percentile service time |        distanceFilterCount200x300-alt |         7.894 |  3.922 |    ms |
|  90th percentile service time |        distanceFilterCount200x300-alt |         8.435 |  4.036 |    ms |
| 100th percentile service time |        distanceFilterCount200x300-alt |         9.052 |  4.172 |    ms |
|                    error rate |        distanceFilterCount200x300-alt |             0 |      0 |     % |
|                Min Throughput |       distanceFilterCount200x300-esql |         178.3 |  354.7 | ops/s |
|               Mean Throughput |       distanceFilterCount200x300-esql |         178.3 |  354.7 | ops/s |
|             Median Throughput |       distanceFilterCount200x300-esql |         178.3 |  354.7 | ops/s |
|                Max Throughput |       distanceFilterCount200x300-esql |         178.3 |  354.7 | ops/s |
|  50th percentile service time |       distanceFilterCount200x300-esql |         4.328 |  2.275 |    ms |
|  90th percentile service time |       distanceFilterCount200x300-esql |         4.507 |  2.681 |    ms |
| 100th percentile service time |       distanceFilterCount200x300-esql |         7.622 |  2.748 |    ms |
|                    error rate |       distanceFilterCount200x300-esql |             0 |      0 |     % |
|                Min Throughput | distanceFilterCount200x300-esql-evals |         142.9 |  247.2 | ops/s |
|               Mean Throughput | distanceFilterCount200x300-esql-evals |         142.9 |  247.2 | ops/s |
|             Median Throughput | distanceFilterCount200x300-esql-evals |         142.9 |  247.2 | ops/s |
|                Max Throughput | distanceFilterCount200x300-esql-evals |         142.9 |  247.2 | ops/s |
|  50th percentile service time | distanceFilterCount200x300-esql-evals |         4.649 |  2.593 |    ms |
|  90th percentile service time | distanceFilterCount200x300-esql-evals |         4.701 |  2.901 |    ms |
| 100th percentile service time | distanceFilterCount200x300-esql-evals |         4.761 |  3.195 |    ms |
|                    error rate | distanceFilterCount200x300-esql-evals |             0 |      0 |     % |
|                Min Throughput |                distanceFilterCount300 |         157.2 |    374 | ops/s |
|               Mean Throughput |                distanceFilterCount300 |         157.2 |    374 | ops/s |
|             Median Throughput |                distanceFilterCount300 |         157.2 |    374 | ops/s |
|                Max Throughput |                distanceFilterCount300 |         157.2 |    374 | ops/s |
|  50th percentile service time |                distanceFilterCount300 |         5.777 |  2.234 |    ms |
|  90th percentile service time |                distanceFilterCount300 |         6.231 |  2.298 |    ms |
| 100th percentile service time |                distanceFilterCount300 |         6.557 |  2.383 |    ms |
|                    error rate |                distanceFilterCount300 |             0 |      0 |     % |
|                Min Throughput |           distanceFilterCount300-esql |         247.3 |  547.6 | ops/s |
|               Mean Throughput |           distanceFilterCount300-esql |         247.3 |  547.6 | ops/s |
|             Median Throughput |           distanceFilterCount300-esql |         247.3 |  547.6 | ops/s |
|                Max Throughput |           distanceFilterCount300-esql |         247.3 |  547.6 | ops/s |
|  50th percentile service time |           distanceFilterCount300-esql |         3.182 |  1.526 |    ms |
|  90th percentile service time |           distanceFilterCount300-esql |         3.313 |  1.758 |    ms |
| 100th percentile service time |           distanceFilterCount300-esql |         3.474 |  1.837 |    ms |
|                    error rate |           distanceFilterCount300-esql |             0 |      0 |     % |
|                Min Throughput |            distanceFilterCount300x400 |         52.41 |  147.2 | ops/s |
|               Mean Throughput |            distanceFilterCount300x400 |         52.41 |  147.2 | ops/s |
|             Median Throughput |            distanceFilterCount300x400 |         52.41 |  147.2 | ops/s |
|                Max Throughput |            distanceFilterCount300x400 |         52.41 |  147.2 | ops/s |
|  50th percentile service time |            distanceFilterCount300x400 |         17.44 |  6.394 |    ms |
|  90th percentile service time |            distanceFilterCount300x400 |         19.01 |  6.582 |    ms |
| 100th percentile service time |            distanceFilterCount300x400 |         19.28 |  6.722 |    ms |
|                    error rate |            distanceFilterCount300x400 |             0 |      0 |     % |
|                Min Throughput |       distanceFilterCount300x400-esql |         106.5 |  257.8 | ops/s |
|               Mean Throughput |       distanceFilterCount300x400-esql |         106.5 |  257.8 | ops/s |
|             Median Throughput |       distanceFilterCount300x400-esql |         106.5 |  257.8 | ops/s |
|                Max Throughput |       distanceFilterCount300x400-esql |         106.5 |  257.8 | ops/s |
|  50th percentile service time |       distanceFilterCount300x400-esql |         4.927 |   3.33 |    ms |
|  90th percentile service time |       distanceFilterCount300x400-esql |         5.288 |  4.011 |    ms |
| 100th percentile service time |       distanceFilterCount300x400-esql |         5.774 |  4.204 |    ms |
|                    error rate |       distanceFilterCount300x400-esql |             0 |      0 |     % |
|                Min Throughput |                          distanceSort |          9.96 |   2366 | ops/s |
|               Mean Throughput |                          distanceSort |            10 |   2366 | ops/s |
|             Median Throughput |                          distanceSort |         10.01 |   2366 | ops/s |
|                Max Throughput |                          distanceSort |         10.04 |   2366 | ops/s |
|  50th percentile service time |                          distanceSort |          96.8 | 0.1947 |    ms |
|  90th percentile service time |                          distanceSort |         101.7 | 0.2214 |    ms |
| 100th percentile service time |                          distanceSort |         113.6 |  0.362 |    ms |
|                    error rate |                          distanceSort |             0 |      0 |     % |
|                Min Throughput |                     distanceSort-esql |          9.04 |   1366 | ops/s |
|               Mean Throughput |                     distanceSort-esql |          9.08 |   1366 | ops/s |
|             Median Throughput |                     distanceSort-esql |          9.09 |   1366 | ops/s |
|                Max Throughput |                     distanceSort-esql |          9.13 |   1366 | ops/s |
|  50th percentile service time |                     distanceSort-esql |         106.6 | 0.3827 |    ms |
|  90th percentile service time |                     distanceSort-esql |         111.7 | 0.4143 |    ms |
| 100th percentile service time |                     distanceSort-esql |         119.7 | 0.4521 |    ms |
|                    error rate |                     distanceSort-esql |             0 |      0 |     % |
|                Min Throughput |             distanceSort-esql-partial |          0.08 |  322.1 | ops/s |
|               Mean Throughput |             distanceSort-esql-partial |          0.08 |  322.1 | ops/s |
|             Median Throughput |             distanceSort-esql-partial |          0.08 |  322.1 | ops/s |
|                Max Throughput |             distanceSort-esql-partial |          0.08 |  322.1 | ops/s |
|  50th percentile service time |             distanceSort-esql-partial |     1.328e+04 |    1.2 |    ms |
| 100th percentile service time |             distanceSort-esql-partial |     1.335e+04 |  1.246 |    ms |
|                    error rate |             distanceSort-esql-partial |             0 |      0 |     % |
|                Min Throughput |                    distanceFilterSort |          89.6 |   1179 | ops/s |
|               Mean Throughput |                    distanceFilterSort |          89.6 |   1179 | ops/s |
|             Median Throughput |                    distanceFilterSort |          89.6 |   1179 | ops/s |
|                Max Throughput |                    distanceFilterSort |          89.6 |   1179 | ops/s |
|  50th percentile service time |                    distanceFilterSort |         10.52 | 0.5934 |    ms |
|  90th percentile service time |                    distanceFilterSort |          10.6 | 0.6362 |    ms |
| 100th percentile service time |                    distanceFilterSort |         10.77 | 0.7215 |    ms |
|                    error rate |                    distanceFilterSort |             0 |      0 |     % |
|                Min Throughput |               distanceFilterSort-esql |         67.54 |   1366 | ops/s |
|               Mean Throughput |               distanceFilterSort-esql |         67.54 |   1366 | ops/s |
|             Median Throughput |               distanceFilterSort-esql |         67.54 |   1366 | ops/s |
|                Max Throughput |               distanceFilterSort-esql |         67.54 |   1366 | ops/s |
|  50th percentile service time |               distanceFilterSort-esql |         13.57 | 0.3891 |    ms |
|  90th percentile service time |               distanceFilterSort-esql |          14.9 | 0.4227 |    ms |
| 100th percentile service time |               distanceFilterSort-esql |         17.93 |  0.444 |    ms |
|                    error rate |               distanceFilterSort-esql |             0 |      0 |     % |
|                Min Throughput |       distanceFilterSort-esql-partial |          0.46 |    335 | ops/s |
|               Mean Throughput |       distanceFilterSort-esql-partial |          0.46 |    335 | ops/s |
|             Median Throughput |       distanceFilterSort-esql-partial |          0.46 |    335 | ops/s |
|                Max Throughput |       distanceFilterSort-esql-partial |          0.46 |    335 | ops/s |
|  50th percentile service time |       distanceFilterSort-esql-partial |          2167 |  1.267 |    ms |
| 100th percentile service time |       distanceFilterSort-esql-partial |          2175 |  1.294 |    ms |
|                    error rate |       distanceFilterSort-esql-partial |             0 |      0 |     % |
|                Min Throughput |                         distanceRange |          2.42 |  10.54 | ops/s |
|               Mean Throughput |                         distanceRange |          2.43 |  10.54 | ops/s |
|             Median Throughput |                         distanceRange |          2.43 |  10.54 | ops/s |
|                Max Throughput |                         distanceRange |          2.44 |  10.54 | ops/s |
|  50th percentile service time |                         distanceRange |         406.3 |  91.82 |    ms |
|  90th percentile service time |                         distanceRange |           419 |  92.01 |    ms |
| 100th percentile service time |                         distanceRange |         431.9 |  92.03 |    ms |
|                    error rate |                         distanceRange |             0 |      0 |     % |
|                Min Throughput |                   distanceFilterRange |         27.91 |  37.63 | ops/s |
|               Mean Throughput |                   distanceFilterRange |         28.05 |  37.63 | ops/s |
|             Median Throughput |                   distanceFilterRange |         28.05 |  37.63 | ops/s |
|                Max Throughput |                   distanceFilterRange |         28.19 |  37.63 | ops/s |
|  50th percentile service time |                   distanceFilterRange |         34.35 |  25.94 |    ms |
|  90th percentile service time |                   distanceFilterRange |         35.73 |  26.68 |    ms |
| 100th percentile service time |                   distanceFilterRange |         37.66 |  27.63 |    ms |
|                    error rate |                   distanceFilterRange |             0 |      0 |     % |
|                Min Throughput |                       geoGrid_geohash |         423.9 |   1610 | ops/s |
|               Mean Throughput |                       geoGrid_geohash |         423.9 |   1610 | ops/s |
|             Median Throughput |                       geoGrid_geohash |         423.9 |   1610 | ops/s |
|                Max Throughput |                       geoGrid_geohash |         423.9 |   1610 | ops/s |
|  50th percentile service time |                       geoGrid_geohash |          1.49 | 0.2731 |    ms |
|  90th percentile service time |                       geoGrid_geohash |          1.61 | 0.2987 |    ms |
| 100th percentile service time |                       geoGrid_geohash |         1.669 | 0.4511 |    ms |
|                    error rate |                       geoGrid_geohash |             0 |      0 |     % |
|                Min Throughput |                  geoGrid_geohash-esql |         28.06 |   1338 | ops/s |
|               Mean Throughput |                  geoGrid_geohash-esql |         28.41 |   1338 | ops/s |
|             Median Throughput |                  geoGrid_geohash-esql |         28.41 |   1338 | ops/s |
|                Max Throughput |                  geoGrid_geohash-esql |         28.76 |   1338 | ops/s |
|  50th percentile service time |                  geoGrid_geohash-esql |         33.06 | 0.4717 |    ms |
|  90th percentile service time |                  geoGrid_geohash-esql |         34.62 | 0.5191 |    ms |
| 100th percentile service time |                  geoGrid_geohash-esql |         40.25 | 0.5266 |    ms |
|                    error rate |                  geoGrid_geohash-esql |             0 |      0 |     % |
|                Min Throughput |                       geoGrid_geotile |         573.2 |   1618 | ops/s |
|               Mean Throughput |                       geoGrid_geotile |         573.2 |   1618 | ops/s |
|             Median Throughput |                       geoGrid_geotile |         573.2 |   1618 | ops/s |
|                Max Throughput |                       geoGrid_geotile |         573.2 |   1618 | ops/s |
|  50th percentile service time |                       geoGrid_geotile |         1.074 | 0.3236 |    ms |
|  90th percentile service time |                       geoGrid_geotile |         1.146 | 0.3615 |    ms |
| 100th percentile service time |                       geoGrid_geotile |          1.37 |  0.737 |    ms |
|                    error rate |                       geoGrid_geotile |             0 |      0 |     % |
|                Min Throughput |                  geoGrid_geotile-esql |          28.6 |  974.6 | ops/s |
|               Mean Throughput |                  geoGrid_geotile-esql |         28.81 |  974.6 | ops/s |
|             Median Throughput |                  geoGrid_geotile-esql |         28.81 |  974.6 | ops/s |
|                Max Throughput |                  geoGrid_geotile-esql |         29.03 |  974.6 | ops/s |
|  50th percentile service time |                  geoGrid_geotile-esql |         33.68 | 0.5922 |    ms |
|  90th percentile service time |                  geoGrid_geotile-esql |         35.31 | 0.6569 |    ms |
| 100th percentile service time |                  geoGrid_geotile-esql |         36.32 | 0.6605 |    ms |
|                    error rate |                  geoGrid_geotile-esql |             0 |      0 |     % |
|                Min Throughput |                        geoGrid_geohex |          75.7 |  276.8 | ops/s |
|               Mean Throughput |                        geoGrid_geohex |          75.7 |  276.8 | ops/s |
|             Median Throughput |                        geoGrid_geohex |          75.7 |  276.8 | ops/s |
|                Max Throughput |                        geoGrid_geohex |          75.7 |  276.8 | ops/s |
|  50th percentile service time |                        geoGrid_geohex |         7.055 |  3.229 |    ms |
|  90th percentile service time |                        geoGrid_geohex |         9.472 |  3.254 |    ms |
| 100th percentile service time |                        geoGrid_geohex |         10.22 |  3.339 |    ms |
|                    error rate |                        geoGrid_geohex |             0 |      0 |     % |
|  50th percentile service time |                   geoGrid_geohex-esql |        0.3698 | 0.6165 |    ms |
|  90th percentile service time |                   geoGrid_geohex-esql |        0.4028 |  0.641 |    ms |
| 100th percentile service time |                   geoGrid_geohex-esql |        0.4218 | 0.7332 |    ms |
|                    error rate |                   geoGrid_geohex-esql |           100 |      0 |     % |
|                Min Throughput |                  geoGrid_aggs_geohash |         396.4 |  844.2 | ops/s |
|               Mean Throughput |                  geoGrid_aggs_geohash |         396.4 |  844.2 | ops/s |
|             Median Throughput |                  geoGrid_aggs_geohash |         396.4 |  844.2 | ops/s |
|                Max Throughput |                  geoGrid_aggs_geohash |         396.4 |  844.2 | ops/s |
|  50th percentile service time |                  geoGrid_aggs_geohash |         1.917 |  1.012 |    ms |
|  90th percentile service time |                  geoGrid_aggs_geohash |         2.233 |  1.157 |    ms |
|  99th percentile service time |                  geoGrid_aggs_geohash |          2.48 |  1.205 |    ms |
| 100th percentile service time |                  geoGrid_aggs_geohash |         4.486 |  1.222 |    ms |
|                    error rate |                  geoGrid_aggs_geohash |             0 |      0 |     % |
|                Min Throughput |             geoGrid_aggs_geohash-esql |         183.6 |  439.6 | ops/s |
|               Mean Throughput |             geoGrid_aggs_geohash-esql |         183.6 |  439.6 | ops/s |
|             Median Throughput |             geoGrid_aggs_geohash-esql |         183.6 |  439.6 | ops/s |
|                Max Throughput |             geoGrid_aggs_geohash-esql |         183.6 |  439.6 | ops/s |
|  50th percentile service time |             geoGrid_aggs_geohash-esql |         3.926 |  2.088 |    ms |
|  90th percentile service time |             geoGrid_aggs_geohash-esql |         4.678 |  2.242 |    ms |
|  99th percentile service time |             geoGrid_aggs_geohash-esql |         4.922 |  2.339 |    ms |
| 100th percentile service time |             geoGrid_aggs_geohash-esql |         5.171 |  2.348 |    ms |
|                    error rate |             geoGrid_aggs_geohash-esql |             0 |      0 |     % |
|                Min Throughput |                  geoGrid_aggs_geotile |         450.4 |    733 | ops/s |
|               Mean Throughput |                  geoGrid_aggs_geotile |         450.4 |    733 | ops/s |
|             Median Throughput |                  geoGrid_aggs_geotile |         450.4 |    733 | ops/s |
|                Max Throughput |                  geoGrid_aggs_geotile |         450.4 |    733 | ops/s |
|  50th percentile service time |                  geoGrid_aggs_geotile |          1.73 |  1.161 |    ms |
|  90th percentile service time |                  geoGrid_aggs_geotile |         1.937 |  1.295 |    ms |
|  99th percentile service time |                  geoGrid_aggs_geotile |         2.115 |  1.363 |    ms |
| 100th percentile service time |                  geoGrid_aggs_geotile |         2.129 |  1.372 |    ms |
|                    error rate |                  geoGrid_aggs_geotile |             0 |      0 |     % |
|                Min Throughput |             geoGrid_aggs_geotile-esql |         254.2 |  417.4 | ops/s |
|               Mean Throughput |             geoGrid_aggs_geotile-esql |         254.2 |  417.4 | ops/s |
|             Median Throughput |             geoGrid_aggs_geotile-esql |         254.2 |  417.4 | ops/s |
|                Max Throughput |             geoGrid_aggs_geotile-esql |         254.2 |  417.4 | ops/s |
|  50th percentile service time |             geoGrid_aggs_geotile-esql |         2.643 |  2.175 |    ms |
|  90th percentile service time |             geoGrid_aggs_geotile-esql |         2.941 |  2.368 |    ms |
|  99th percentile service time |             geoGrid_aggs_geotile-esql |         3.084 |  2.479 |    ms |
| 100th percentile service time |             geoGrid_aggs_geotile-esql |         3.354 |  2.487 |    ms |
|                    error rate |             geoGrid_aggs_geotile-esql |             0 |      0 |     % |
|  50th percentile service time |                   geoGrid_aggs_geohex |        0.1556 |  4.909 |    ms |
|  90th percentile service time |                   geoGrid_aggs_geohex |        0.1768 |  5.081 |    ms |
|  99th percentile service time |                   geoGrid_aggs_geohex |        0.2755 |  5.187 |    ms |
| 100th percentile service time |                   geoGrid_aggs_geohex |        0.4482 |  5.218 |    ms |
|                    error rate |                   geoGrid_aggs_geohex |           100 |      0 |     % |
|  50th percentile service time |              geoGrid_aggs_geohex-esql |        0.3383 |  96.86 |    ms |
|  90th percentile service time |              geoGrid_aggs_geohex-esql |        0.3547 |  97.34 |    ms |
|  99th percentile service time |              geoGrid_aggs_geohex-esql |        0.3698 |  98.18 |    ms |
| 100th percentile service time |              geoGrid_aggs_geohex-esql |        0.3729 |  99.39 |    ms |
|                    error rate |              geoGrid_aggs_geohex-esql |           100 |      0 |     % |
|                Min Throughput |                   geoGrid_geohex-esql |               |  844.6 | ops/s |
|               Mean Throughput |                   geoGrid_geohex-esql |               |  844.6 | ops/s |
|             Median Throughput |                   geoGrid_geohex-esql |               |  844.6 | ops/s |
|                Max Throughput |                   geoGrid_geohex-esql |               |  844.6 | ops/s |
|                Min Throughput |                   geoGrid_aggs_geohex |               |  197.5 | ops/s |
|               Mean Throughput |                   geoGrid_aggs_geohex |               |  197.5 | ops/s |
|             Median Throughput |                   geoGrid_aggs_geohex |               |  197.5 | ops/s |
|                Max Throughput |                   geoGrid_aggs_geohex |               |  197.5 | ops/s |
|                Min Throughput |              geoGrid_aggs_geohex-esql |               |  10.32 | ops/s |
|               Mean Throughput |              geoGrid_aggs_geohex-esql |               |  10.32 | ops/s |
|             Median Throughput |              geoGrid_aggs_geohex-esql |               |  10.32 | ops/s |
|                Max Throughput |              geoGrid_aggs_geohex-esql |               |  10.33 | ops/s |
