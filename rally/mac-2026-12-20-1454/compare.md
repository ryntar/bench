
## dense_vector

- Store size: ryntar 1.077 GB, ES 1.324 GB
- Dataset size: ryntar 1.077 GB, ES 1.324 GB
- Segment count: ryntar 2 , ES 2 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 436 | 477 |  |  | | | | nodata |
| refresh-after-index | 732 |  | 14.1 |  | 1.36 | 62.68 | ops/s | pass |
| index-update-concurrent-with-searches | 214 | 256 |  |  | | | | nodata |
| knn-search-100-1000-concurrent-with-indexing | 1.83 | 2.96 |  |  | | | | nodata |
| refresh-after-update | 2.13 |  | 1.19 |  | 351 | 411.3 | ops/s | pass |
| knn-search-10-100_multiple_segments | 0.69 | 0.83 | 0.408 | 0.461 | 1087 | 1881 | ops/s | pass |
| knn-search-100-1000_multiple_segments | 0.948 | 1.19 | 0.72 | 0.83 | 900.3 | 1183 | ops/s | pass |
| force-merge | 170093 |  | 50020 |  | 0.01 | 0.02 | ops/s | pass |
| knn-search-10-100 | 0.46 | 0.518 | 0.278 | 0.373 | 1591 | 2333 | ops/s | pass |
| knn-search-100-1000 | 0.932 | 1.19 | 0.626 | 0.751 | 912.9 | 1337 | ops/s | pass |
| script-score-query | 31.9 | 38.1 | 23.6 | 24 | 28.47 | 41.88 | ops/s | pass |

dense_vector: pass 8, nodata 3

## geonames

- Store size: ryntar 2.379 GB, ES 2.785 GB
- Dataset size: ryntar 2.379 GB, ES 2.785 GB
- Segment count: ryntar 83 , ES 53 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| index-stats | 2 | 2.41 | 0.811 | 0.941 | 90.04 | 90.04 | ops/s | pass |
| node-stats | 0.645 | 0.811 | 0.126 | 0.181 | 936.3 | 4043 | ops/s | pass |
| default | 2.8 | 3.85 | 0.747 | 0.872 | 49.85 | 50.02 | ops/s | pass |
| term | 2.28 | 2.75 | 0.807 | 0.893 | 99.83 | 99.93 | ops/s | pass |
| phrase | 1.74 | 2.4 | 0.953 | 1.06 | 109.7 | 109.8 | ops/s | pass |
| country_agg_uncached | 63.5 | 66.5 | 19.9 | 22.5 | 3.01 | 3.01 | ops/s | pass |
| country_agg_cached | 1.54 | 2.08 | 0.461 | 0.542 | 99.62 | 99.94 | ops/s | pass |
| scroll | 116 | 119 | 74.7 | 76.5 | 20.07 | 20.08 | pages/s | pass |
| expression | 101 | 105 | 62 | 65.8 | 1.5 | 1.51 | ops/s | pass |
| painless_static | 151 | 160 | 62.8 | 66.6 | 1.1 | 1.1 | ops/s | pass |
| painless_dynamic | 129 | 137 | 61.9 | 65.2 | 1.4 | 1.41 | ops/s | pass |
| decay_geo_gauss_function_score | 118 | 123 | 83.2 | 86.3 | 1 | 1 | ops/s | pass |
| decay_geo_gauss_script_score | 124 | 130 | 118 | 122 | 1 | 1 | ops/s | pass |
| field_value_function_score | 52.6 | 55.5 | 46.6 | 48.9 | 1.5 | 1.51 | ops/s | pass |
| field_value_script_score | 67.7 | 72.2 | 50.7 | 54.6 | 1.5 | 1.51 | ops/s | pass |
| large_terms | 75.1 | 84 | 17.4 | 22.6 | 1.1 | 1.1 | ops/s | pass |
| large_filtered_terms | 74.6 | 85.7 | 25.7 | 32.2 | 1.1 | 1.1 | ops/s | pass |
| large_prohibited_terms | 77 | 85.3 | 17.5 | 24.1 | 1.1 | 1.1 | ops/s | pass |
| desc_sort_population | 4.63 | 5.39 | 1.7 | 1.95 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_can_match_shortcut | 5.51 | 6.46 | 2.4 | 2.84 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_no_can_match_shortcut | 5.21 | 5.94 | 2.41 | 2.89 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_population | 3.94 | 4.45 | 1.37 | 1.58 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_with_after_population | 4.25 | 4.86 | 1.74 | 2 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_geonameid | 7.87 | 8.82 | 1.13 | 1.24 | 6.02 | 6.02 | ops/s | pass |
| desc_sort_with_after_geonameid | 18.1 | 21.2 | 1.18 | 1.37 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_geonameid | 3.79 | 4.32 | 1.1 | 1.27 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_with_after_geonameid | 4.39 | 4.98 | 1.15 | 1.26 | 6.02 | 6.02 | ops/s | pass |
| sort_country_code_can_match_shortcut | 6.36 | 7.66 | 1.85 | 2.2 | 1.51 | 1.51 | ops/s | pass |
| sort_country_code_no_can_match_shortcut | 6.21 | 7.42 | 1.87 | 2.25 | 1.51 | 1.51 | ops/s | pass |

geonames: pass 29, nodata 1

## geopoint

- Store size: ryntar 2.377 GB, ES 3.15 GB
- Dataset size: ryntar 2.377 GB, ES 3.15 GB
- Segment count: ryntar 90 , ES 55 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| polygon-intersects | 3.77 | 4.53 | 0.745 | 0.753 | 157.1 | 1047 | ops/s | pass |
| polygon-intersects-esql | 2.79 | 3.34 | 0.176 | 0.204 | 182.1 | 2491 | ops/s | pass |
| polygon-intersects-count-esql | 6.32 | 6.98 | 2.31 | 3.07 | 124.3 | 371.4 | ops/s | pass |
| polygon-contains | 0.34 | 0.408 | 0.241 | 0.26 | 1678 | 2650 | ops/s | pass |
| polygon-contains-esql | 0.997 | 1.16 | 0.124 | 0.127 | 754.8 | 3623 | ops/s | pass |
| polygon-contains-count-esql | 1.13 | 1.24 | 0.2 | 0.231 | 566.2 | 2548 | ops/s | pass |
| polygon-disjoint | 3.68 | 4.04 | 1.46 | 1.48 | 182 | 621.5 | ops/s | pass |
| polygon-disjoint-esql | 2.23 | 2.5 | 0.249 | 0.265 | 345.7 | 1945 | ops/s | pass |
| polygon-disjoint-count-esql | 8.97 | 9.4 | 2.33 | 3.08 | 103 | 363.5 | ops/s | pass |
| polygon-within | 3.65 | 4.24 | 0.74 | 0.75 | 231.3 | 1089 | ops/s | pass |
| polygon-within-esql | 1.84 | 2.06 | 0.188 | 0.203 | 460.4 | 2788 | ops/s | pass |
| polygon-within-count-esql | 5.48 | 6.13 | 2.31 | 3.1 | 160.3 | 374.8 | ops/s | pass |
| polygon-centroid | 32.9 | 33.7 | 27.4 | 27.8 | 27.53 | 35.4 | ops/s | pass |
| polygon-centroid-esql | 26.9 | 29.6 | 36 | 38.6 | 32.14 | 27.92 | ops/s | FAIL: p50, p90, throughput |
| centroid | 97.1 | 105 | 65.4 | 66.6 | 10.29 | 15.01 | ops/s | pass |
| centroid-esql | 99.1 | 102 | 93.4 | 98.6 | 9.76 | 10.71 | ops/s | pass |
| centroid-to_geopoint-esql | 100 | 102 | 96.6 | 100 | 9.66 | 10.53 | ops/s | pass |
| bbox-intersects | 8.3 | 9.31 | 0.535 | 0.547 | 92.96 | 1423 | ops/s | pass |
| bbox-intersects-esql | 0.477 | 0.642 | 0.135 | 0.154 | 788.4 | 2882 | ops/s | pass |
| distanceFilter | 4.79 | 5.15 | 0.594 | 0.602 | 167.2 | 1310 | ops/s | pass |
| distanceFilter-esql | 1.66 | 2.13 | 0.33 | 0.35 | 414 | 1736 | ops/s | pass |
| distanceFilterEQ | 1.51 | 2.11 | 0.45 | 0.46 | 431.9 | 1474 | ops/s | pass |
| distanceFilterEQ-esql | 3.78 | 4.23 | 0.412 | 0.475 | 226.4 | 1551 | ops/s | pass |
| distanceFilterGTE | 2.03 | 2.21 | 1.52 | 1.54 | 341.4 | 594.2 | ops/s | pass |
| distanceFilterGTE-esql | 1.52 | 1.82 | 0.351 | 0.375 | 535.6 | 1686 | ops/s | pass |
| distanceFilter10kGTE | 39.1 | 39.5 | 4.79 | 4.83 | 22.39 | 175.2 | ops/s | pass |
| distanceFilter10kGTE-esql | 16.1 | 16.3 | 1.1 | 1.12 | 52.52 | 468.3 | ops/s | pass |
| distanceFilterCount100 | 1.25 | 1.46 | 0.482 | 0.52 | 553.8 | 1228 | ops/s | pass |
| distanceFilterCount100-esql | 1.85 | 2.08 | 0.433 | 0.495 | 314.4 | 1490 | ops/s | pass |
| distanceFilterCount100x200 | 3.48 | 4.23 | 1.9 | 2.14 | 208.5 | 429.6 | ops/s | pass |
| distanceFilterCount100x200-esql | 3.27 | 3.56 | 1.31 | 1.65 | 231 | 558.8 | ops/s | pass |
| distanceFilterCount200 | 2.84 | 3.03 | 1.53 | 1.64 | 313.9 | 584.1 | ops/s | pass |
| distanceFilterCount200-esql | 2.13 | 2.24 | 1.25 | 1.52 | 344.4 | 591.2 | ops/s | pass |
| distanceFilterCount200x300 | 10.5 | 11.5 | 3.73 | 3.85 | 88.73 | 237.6 | ops/s | pass |
| distanceFilterCount200x300-alt | 7.89 | 8.63 | 4.02 | 4.18 | 101 | 221.7 | ops/s | pass |
| distanceFilterCount200x300-esql | 5.05 | 5.49 | 2.37 | 3.19 | 156.3 | 337.7 | ops/s | pass |
| distanceFilterCount200x300-esql-evals | 5.26 | 5.5 | 2.93 | 3.4 | 121.3 | 285.7 | ops/s | pass |
| distanceFilterCount300 | 6.42 | 6.87 | 2.24 | 2.34 | 147.4 | 373.6 | ops/s | pass |
| distanceFilterCount300-esql | 3.42 | 3.7 | 1.57 | 2 | 233.2 | 511.5 | ops/s | pass |
| distanceFilterCount300x400 | 18.2 | 19.1 | 6.52 | 6.78 | 51.99 | 140.7 | ops/s | pass |
| distanceFilterCount300x400-esql | 5.7 | 5.98 | 3.46 | 4.77 | 102 | 249.8 | ops/s | pass |
| distanceSort | 86.5 | 89.2 | 0.213 | 0.239 | 11.22 | 2086 | ops/s | pass |
| distanceSort-esql | 106 | 109 | 0.386 | 0.421 | 9.08 | 1511 | ops/s | pass |
| distanceSort-esql-partial | 13526 |  | 1.47 |  | 0.07 | 279.4 | ops/s | pass |
| distanceFilterSort | 10.5 | 10.8 | 0.609 | 0.768 | 89.08 | 1111 | ops/s | pass |
| distanceFilterSort-esql | 14.4 | 16.5 | 0.398 | 0.45 | 63.35 | 1355 | ops/s | pass |
| distanceFilterSort-esql-partial | 2092 |  | 1.32 |  | 0.47 | 321.4 | ops/s | pass |
| distanceRange | 406 | 412 | 104 | 105 | 2.32 | 9.18 | ops/s | pass |
| distanceFilterRange | 35.6 | 37.2 | 25.9 | 26.5 | 27.5 | 37.66 | ops/s | pass |
| geoGrid_geohash | 2.44 | 2.69 | 0.277 | 0.294 | 298.3 | 1922 | ops/s | pass |
| geoGrid_geohash-esql | 34.7 | 37.5 | 0.524 | 0.583 | 27.34 | 1080 | ops/s | pass |
| geoGrid_geotile | 1.53 | 1.65 | 0.323 | 0.35 | 449.1 | 1867 | ops/s | pass |
| geoGrid_geotile-esql | 34.3 | 36.8 | 0.631 | 0.684 | 28.04 | 949.9 | ops/s | pass |
| geoGrid_geohex | 9.03 | 9.41 | 3.33 | 3.36 | 62.82 | 269 | ops/s | pass |
| geoGrid_geohex-esql | 0.344 | 0.389 | 0.642 | 0.695 | | | | n/c (ES errors) |
| geoGrid_aggs_geohash | 1.91 | 2.34 | 1.16 | 1.21 | 351.6 | 720.6 | ops/s | pass |
| geoGrid_aggs_geohash-esql | 4.35 | 5.28 | 1.11 | 1.43 | 176.7 | 726 | ops/s | pass |
| geoGrid_aggs_geotile | 1.54 | 1.7 | 1.16 | 1.25 | 453.9 | 754.3 | ops/s | pass |
| geoGrid_aggs_geotile-esql | 2.7 | 2.88 | 1.15 | 1.43 | 264.8 | 700.4 | ops/s | pass |
| geoGrid_aggs_geohex | 0.17 | 0.177 | 4.99 | 5.04 | | | | n/c (ES errors) |
| geoGrid_aggs_geohex-esql | 0.327 | 0.356 | 99.7 | 100 | | | | n/c (ES errors) |

geopoint: pass 57, FAIL 1, n/c 3, nodata 1

## http_logs

- Store size: ryntar 15.59 GB, ES 17.47 GB
- Dataset size: ryntar 15.59 GB, ES 17.47 GB
- Segment count: ryntar 35 , ES 35 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 81.1 | 170 | 31.9 | 67.2 | 4.532e+05 | 9.362e+05 | docs/s | pass |
| default | 4.37 | 4.76 | 0.972 | 1.13 | 19.98 | 20.03 | ops/s | pass |
| term | 4.93 | 5.57 | 1.65 | 1.75 | 49.8 | 49.34 | ops/s | pass |
| terms_enum | 3.99 | 4.94 | 1.46 | 1.65 | 49.9 | 49.94 | ops/s | pass |
| range | 5.16 | 6.19 | 1.17 | 1.28 | 24.94 | 25.1 | ops/s | pass |
| 200s-in-range | 5.42 | 5.94 | 2.79 | 3.11 | 24.96 | 24.98 | ops/s | pass |
| 400s-in-range | 3.24 | 4.29 | 2.82 | 3 | 49.97 | 50.04 | ops/s | pass |
| hourly_agg | 505 | 517 | 12.1 | 13.1 | 0.2 | 0.2 | ops/s | pass |
| scroll | 98.7 | 104 | 81.1 | 82.6 | 25.1 | 25.11 | pages/s | pass |
| desc_sort_timestamp | 35.9 | 37.7 | 1.88 | 2.23 | 2.01 | 2.01 | ops/s | pass |
| asc_sort_timestamp | 8.66 | 9.92 | 1.56 | 1.89 | 2.71 | 2.71 | ops/s | pass |
| desc_sort_with_after_timestamp | 57.2 | 60.2 | 2.22 | 2.29 | 0.61 | 0.61 | ops/s | pass |
| asc_sort_with_after_timestamp | 17.1 | 18.9 | 1.97 | 2.16 | 0.51 | 0.51 | ops/s | pass |
| desc_sort_timestamp_can_match_shortcut | 34.1 | 35.7 | 1.87 | 2.19 | 2.01 | 2.01 | ops/s | pass |
| desc_sort_timestamp_no_can_match_shortcut | 39 | 42.1 | 1.81 | 2.07 | 2.01 | 2.01 | ops/s | pass |
| sort_size_desc | 2.86 | 3.17 | 0.245 | 0.265 | 259.1 | 830.8 | ops/s | pass |
| sort_size_asc | 1.33 | 1.45 | 0.227 | 0.251 | 585.3 | 2467 | ops/s | pass |
| sort_status_desc | 1.73 | 1.93 | 0.254 | 0.272 | 471.7 | 2208 | ops/s | pass |
| sort_status_asc | 1.35 | 1.84 | 0.229 | 0.249 | 573.4 | 2672 | ops/s | pass |
| sort_keyword_can_match_shortcut | 8.5 | 9.29 | 2.18 | 2.5 | 2.01 | 2.01 | ops/s | pass |
| sort_keyword_no_can_match_shortcut | 6.61 | 7.58 | 2.2 | 2.53 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_can_match_shortcut | 15.4 | 16.3 | 2.05 | 2.42 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_no_can_match_shortcut | 13.6 | 14.7 | 2.07 | 2.42 | 2.01 | 2.01 | ops/s | pass |
| desc-sort-timestamp-after-force-merge-1-seg | 65.5 | 71.3 | 1.66 | 1.84 | 1 | 1 | ops/s | pass |
| asc-sort-timestamp-after-force-merge-1-seg | 4.38 | 5.08 | 1.46 | 1.7 | 1.61 | 1.61 | ops/s | pass |
| desc-sort-with-after-timestamp-after-force-merge-1-seg | 61 | 63.3 | 1.41 | 1.53 | 0.71 | 0.71 | ops/s | pass |
| asc-sort-with-after-timestamp-after-force-merge-1-seg | 15.2 | 16.7 | 1.59 | 1.75 | 0.31 | 0.31 | ops/s | pass |
| sort-size-desc-after-force-merge-1-seg | 12.3 | 12.9 | 0.221 | 0.266 | 61.99 | 1083 | ops/s | n/c (ES errors) |
| sort-size-asc-after-force-merge-1-seg | 0.994 | 1.07 | 0.185 | 0.21 | 799.6 | 2743 | ops/s | pass |
| sort-status-desc-after-force-merge-1-seg | 4.07 | 4.15 | 0.226 | 0.272 | 226 | 2487 | ops/s | pass |
| sort-status-asc-after-force-merge-1-seg | 0.926 | 1.28 | 0.185 | 0.208 | 843.1 | 2742 | ops/s | pass |

http_logs: pass 30, n/c 1

## nested

- Store size: ryntar 2.877 GB, ES 3.292 GB
- Dataset size: ryntar 2.877 GB, ES 3.292 GB
- Segment count: ryntar 21 , ES 14 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| randomized-nested-queries | 19.7 | 27.7 | 17.3 | 28.2 | 19.97 | 20 | ops/s | FAIL: p90 |
| randomized-term-queries | 3.26 | 3.74 | 1.21 | 1.81 | 25.01 | 25.02 | ops/s | pass |
| randomized-sorted-term-queries | 28.5 | 50.5 | 18.9 | 35.8 | 15.99 | 16.01 | ops/s | pass |
| match-all | 3 | 3.53 | 1.01 | 1.26 | 5 | 5 | ops/s | pass |
| nested-date-histo | 313 | 320 | 7.1 | 8.27 | 1 | 1 | ops/s | pass |
| randomized-nested-queries-with-inner-hits_default | 19.8 | 27.9 | 17.5 | 28.2 | 18 | 18.01 | ops/s | FAIL: p90 |
| randomized-nested-queries-with-inner-hits_default_big_size | 27.2 | 34.8 | 20.6 | 30.8 | 16 | 16 | ops/s | pass |

nested: pass 5, FAIL 2, nodata 1

## nyc_taxis

- Store size: ryntar 20.08 GB, ES 26.5 GB
- Dataset size: ryntar 20.08 GB, ES 26.5 GB
- Segment count: ryntar 41 , ES 21 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index | 270 | 855 | 96.7 | 268 | 2.175e+05 | 4.877e+05 | docs/s | pass |
| default_no_target | 1.68 | 1.89 | 0.176 | 0.22 | 335.3 | 2131 | ops/s | pass |
| default | 7.45 | 9.55 | 1.03 | 1.39 | 3.03 | 3.03 | ops/s | pass |
| default_1k | 11.9 | 12.9 | 3.37 | 4.17 | 3.03 | 3.03 | ops/s | pass |
| range | 15.4 | 16.6 | 0.169 | 0.21 | 55.85 | 1790 | ops/s | pass |
| distance_amount_agg | 1290 | 1301 | 994 | 997 | 0.77 | 0.99 | ops/s | pass |
| autohisto_agg | 52.8 | 56.1 | 44.1 | 44.4 | 17.43 | 20.49 | ops/s | pass |
| date_histogram_agg | 3.58 | 3.68 | 0.93 | 0.937 | 250.6 | 914 | ops/s | pass |

nyc_taxis: pass 8

## pmc

- Store size: ryntar 14.37 GB, ES 19.58 GB
- Dataset size: ryntar 14.37 GB, ES 19.58 GB
- Segment count: ryntar 41 , ES 80 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 1441 | 4304 |  |  | | | | nodata |
| default | 6.35 | 7.94 | 1.4 | 1.56 | 19.97 | 20.02 | ops/s | pass |
| term | 4.21 | 4.79 | 1.82 | 2.03 | 19.99 | 20.01 | ops/s | pass |
| phrase | 3.96 | 4.65 | 2.14 | 2.35 | 20 | 20.02 | ops/s | pass |
| articles_monthly_agg_uncached | 8.84 | 10.6 | 3.15 | 3.45 | 19.98 | 20.02 | ops/s | pass |
| articles_monthly_agg_cached | 2.26 | 2.56 | 0.538 | 0.646 | 20.02 | 20.03 | ops/s | pass |
| scroll | 114 | 118 | 91.9 | 95.1 | 12.61 | 12.62 | pages/s | pass |

pmc: pass 6, nodata 1

## Summary

| track | pass | fail | not comparable | no data | missing |
|---|---|---|---|---|---|
| dense_vector | 8 | 0 | 0 | 3 | 0 |
| geonames | 29 | 0 | 0 | 1 | 0 |
| geopoint | 57 | 1 | 3 | 1 | 0 |
| http_logs | 30 | 0 | 1 | 0 | 0 |
| nested | 5 | 2 | 0 | 1 | 0 |
| nyc_taxis | 8 | 0 | 0 | 0 | 0 |
| pmc | 6 | 0 | 0 | 1 | 0 |
