
## dense_vector

- Store size: ryntar 1.075 GB, ES 1.324 GB
- Dataset size: ryntar 1.075 GB, ES 1.324 GB
- Segment count: ryntar 2 , ES 2 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 434 | 476 |  |  | | | | nodata |
| refresh-after-index | 718 |  | 3.62 |  | 1.39 | 201.2 | ops/s | pass |
| index-update-concurrent-with-searches | 205 | 258 |  |  | | | | nodata |
| knn-search-100-1000-concurrent-with-indexing | 1.97 | 3.1 |  |  | | | | nodata |
| refresh-after-update | 1.87 |  | 1.36 |  | 369.2 | 266.8 | ops/s | FAIL: throughput |
| knn-search-10-100_multiple_segments | 0.641 | 0.773 | 0.398 | 0.445 | 1164 | 1938 | ops/s | pass |
| knn-search-100-1000_multiple_segments | 0.951 | 1.18 | 0.789 | 0.904 | 894.3 | 1087 | ops/s | pass |
| force-merge | 160081 |  | 50018 |  | 0.01 | 0.02 | ops/s | pass |
| knn-search-10-100 | 0.457 | 0.517 | 0.271 | 0.299 | 1644 | 2477 | ops/s | pass |
| knn-search-100-1000 | 0.923 | 1.19 | 0.712 | 0.822 | 922.5 | 1211 | ops/s | pass |
| script-score-query | 34.9 | 38.9 | 23.5 | 23.9 | 26.27 | 42.03 | ops/s | pass |

dense_vector: pass 7, FAIL 1, nodata 3

## geonames

- Store size: ryntar 2.434 GB, ES 2.77 GB
- Dataset size: ryntar 2.434 GB, ES 2.77 GB
- Segment count: ryntar 80 , ES 44 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| index-stats | 1.73 | 2.5 | 0.671 | 0.774 | 90.04 | 90.05 | ops/s | pass |
| node-stats | 0.61 | 0.774 | 0.118 | 0.167 | 991.6 | 4116 | ops/s | pass |
| default | 2.5 | 3.4 | 0.738 | 0.851 | 49.86 | 50.03 | ops/s | pass |
| term | 1.86 | 2.33 | 0.849 | 0.938 | 99.91 | 99.89 | ops/s | pass |
| phrase | 1.63 | 2.15 | 0.93 | 1.04 | 109.8 | 109.7 | ops/s | pass |
| country_agg_uncached | 59.7 | 66.5 | 21.9 | 27.3 | 3.01 | 3.01 | ops/s | pass |
| country_agg_cached | 1.51 | 1.78 | 0.444 | 0.526 | 99.63 | 99.88 | ops/s | pass |
| scroll | 111 | 113 | 78.3 | 81 | 20.07 | 20.07 | pages/s | pass |
| expression | 97.3 | 102 | 56 | 60.9 | 1.5 | 1.51 | ops/s | pass |
| painless_static | 136 | 142 | 57 | 63 | 1.1 | 1.1 | ops/s | pass |
| painless_dynamic | 138 | 144 | 53.5 | 61.4 | 1.4 | 1.41 | ops/s | pass |
| decay_geo_gauss_function_score | 111 | 115 | 72.2 | 76.4 | 1 | 1 | ops/s | pass |
| decay_geo_gauss_script_score | 122 | 127 | 111 | 125 | 1 | 1 | ops/s | pass |
| field_value_function_score | 48.8 | 52.7 | 44.9 | 48.9 | 1.51 | 1.51 | ops/s | pass |
| field_value_script_score | 70.5 | 74.4 | 48.7 | 54.6 | 1.5 | 1.51 | ops/s | pass |
| large_terms | 69.1 | 78.1 | 40.7 | 48.1 | 1.1 | 1.1 | ops/s | pass |
| large_filtered_terms | 66.9 | 77.8 | 46.2 | 54.4 | 1.1 | 1.1 | ops/s | pass |
| large_prohibited_terms | 67.1 | 76.1 | 43.4 | 48.5 | 1.1 | 1.1 | ops/s | pass |
| desc_sort_population | 4.82 | 5.49 | 1.76 | 2.01 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_can_match_shortcut | 5.29 | 6.24 | 2.32 | 2.75 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_no_can_match_shortcut | 4.71 | 5.53 | 2.31 | 2.71 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_population | 4.04 | 4.3 | 1.44 | 1.63 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_with_after_population | 4.21 | 4.78 | 1.76 | 1.98 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_geonameid | 7.71 | 8.33 | 1.15 | 1.37 | 6.02 | 6.02 | ops/s | pass |
| desc_sort_with_after_geonameid | 14.3 | 15.8 | 1.14 | 1.34 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_geonameid | 4.61 | 5.42 | 1.09 | 1.28 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_with_after_geonameid | 7.96 | 9.96 | 1.17 | 1.35 | 6.02 | 6.02 | ops/s | pass |
| sort_country_code_can_match_shortcut | 5.74 | 6.82 | 1.85 | 2.12 | 1.51 | 1.51 | ops/s | pass |
| sort_country_code_no_can_match_shortcut | 5.47 | 6.23 | 1.91 | 2.19 | 1.51 | 1.51 | ops/s | pass |

geonames: pass 29, nodata 1

## geopoint

- Store size: ryntar 2.433 GB, ES 3.136 GB
- Dataset size: ryntar 2.433 GB, ES 3.136 GB
- Segment count: ryntar 75 , ES 49 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| polygon-intersects | 2.62 | 3.18 | 0.733 | 0.743 | 193.2 | 1125 | ops/s | pass |
| polygon-intersects-esql | 2.83 | 3.57 | 0.189 | 0.203 | 182.2 | 2737 | ops/s | pass |
| polygon-intersects-count-esql | 5.59 | 6.31 | 2.2 | 2.6 | 137 | 395.9 | ops/s | pass |
| polygon-contains | 0.336 | 0.4 | 0.242 | 0.259 | 1712 | 2654 | ops/s | pass |
| polygon-contains-esql | 1.08 | 1.27 | 0.113 | 0.124 | 736.1 | 3734 | ops/s | pass |
| polygon-contains-count-esql | 1.13 | 1.31 | 0.186 | 0.219 | 565.7 | 2542 | ops/s | pass |
| polygon-disjoint | 2.5 | 2.95 | 1.47 | 1.48 | 229.2 | 621.9 | ops/s | pass |
| polygon-disjoint-esql | 1.91 | 2.06 | 0.252 | 0.263 | 396.5 | 1976 | ops/s | pass |
| polygon-disjoint-count-esql | 6.97 | 7.59 | 2.23 | 2.61 | 128 | 400.1 | ops/s | pass |
| polygon-within | 2.4 | 2.77 | 0.722 | 0.734 | 344.4 | 1157 | ops/s | pass |
| polygon-within-esql | 1.79 | 2.18 | 0.198 | 0.203 | 451.6 | 2726 | ops/s | pass |
| polygon-within-count-esql | 5.08 | 5.82 | 2.2 | 2.61 | 179.9 | 407.8 | ops/s | pass |
| polygon-centroid | 31.7 | 32.8 | 19.3 | 19.6 | 27.42 | 49.62 | ops/s | pass |
| polygon-centroid-esql | 25.2 | 27.7 | 15.9 | 21.5 | 32.78 | 55.19 | ops/s | pass |
| centroid | 95 | 98.1 | 17 | 17 | 10.41 | 54.97 | ops/s | pass |
| centroid-esql | 99.1 | 102 | 52.4 | 53.8 | 9.73 | 18.72 | ops/s | pass |
| centroid-to_geopoint-esql | 99.4 | 101 | 52.5 | 54.1 | 9.81 | 18.76 | ops/s | pass |
| bbox-intersects | 8.01 | 8.55 | 0.516 | 0.527 | 105.9 | 1453 | ops/s | pass |
| bbox-intersects-esql | 0.466 | 0.624 | 0.135 | 0.153 | 767.6 | 2941 | ops/s | pass |
| distanceFilter | 4.34 | 4.72 | 0.575 | 0.581 | 184.6 | 1350 | ops/s | pass |
| distanceFilter-esql | 1.54 | 1.7 | 0.312 | 0.327 | 438.2 | 1951 | ops/s | pass |
| distanceFilterEQ | 1.51 | 2.14 | 0.418 | 0.428 | 417 | 1568 | ops/s | pass |
| distanceFilterEQ-esql | 3.78 | 4.13 | 0.389 | 0.448 | 228.3 | 1559 | ops/s | pass |
| distanceFilterGTE | 1.58 | 1.93 | 1.53 | 1.55 | 416.2 | 579.9 | ops/s | pass |
| distanceFilterGTE-esql | 1.3 | 1.41 | 0.339 | 0.363 | 605 | 1710 | ops/s | pass |
| distanceFilter10kGTE | 39.2 | 39.5 | 5.56 | 5.64 | 22.51 | 142.7 | ops/s | pass |
| distanceFilter10kGTE-esql | 16 | 16.3 | 0.827 | 0.866 | 54.52 | 587.8 | ops/s | pass |
| distanceFilterCount100 | 1.11 | 1.47 | 0.468 | 0.508 | 624.7 | 1261 | ops/s | pass |
| distanceFilterCount100-esql | 1.95 | 2.07 | 0.421 | 0.463 | 328.6 | 1353 | ops/s | pass |
| distanceFilterCount100x200 | 3.34 | 4.15 | 1.94 | 2.03 | 215.4 | 432.1 | ops/s | pass |
| distanceFilterCount100x200-esql | 2.91 | 3.28 | 1.23 | 1.31 | 239.6 | 650.8 | ops/s | pass |
| distanceFilterCount200 | 2.51 | 2.68 | 1.49 | 1.54 | 320.3 | 571.1 | ops/s | pass |
| distanceFilterCount200-esql | 1.97 | 2.06 | 1.16 | 1.27 | 349.8 | 629.4 | ops/s | pass |
| distanceFilterCount200x300 | 10.2 | 11.5 | 3.63 | 3.76 | 90.1 | 242.9 | ops/s | pass |
| distanceFilterCount200x300-alt | 7.89 | 8.44 | 3.92 | 4.04 | 107.5 | 235 | ops/s | pass |
| distanceFilterCount200x300-esql | 4.33 | 4.51 | 2.28 | 2.68 | 178.3 | 354.7 | ops/s | pass |
| distanceFilterCount200x300-esql-evals | 4.65 | 4.7 | 2.59 | 2.9 | 142.9 | 247.2 | ops/s | pass |
| distanceFilterCount300 | 5.78 | 6.23 | 2.23 | 2.3 | 157.2 | 374 | ops/s | pass |
| distanceFilterCount300-esql | 3.18 | 3.31 | 1.53 | 1.76 | 247.3 | 547.6 | ops/s | pass |
| distanceFilterCount300x400 | 17.4 | 19 | 6.39 | 6.58 | 52.41 | 147.2 | ops/s | pass |
| distanceFilterCount300x400-esql | 4.93 | 5.29 | 3.33 | 4.01 | 106.5 | 257.8 | ops/s | pass |
| distanceSort | 96.8 | 102 | 0.195 | 0.221 | 10.01 | 2366 | ops/s | pass |
| distanceSort-esql | 107 | 112 | 0.383 | 0.414 | 9.09 | 1366 | ops/s | pass |
| distanceSort-esql-partial | 13284 |  | 1.2 |  | 0.08 | 322.1 | ops/s | pass |
| distanceFilterSort | 10.5 | 10.6 | 0.593 | 0.636 | 89.6 | 1179 | ops/s | pass |
| distanceFilterSort-esql | 13.6 | 14.9 | 0.389 | 0.423 | 67.54 | 1366 | ops/s | pass |
| distanceFilterSort-esql-partial | 2167 |  | 1.27 |  | 0.46 | 335 | ops/s | pass |
| distanceRange | 406 | 419 | 91.8 | 92 | 2.43 | 10.54 | ops/s | pass |
| distanceFilterRange | 34.4 | 35.7 | 25.9 | 26.7 | 28.05 | 37.63 | ops/s | pass |
| geoGrid_geohash | 1.49 | 1.61 | 0.273 | 0.299 | 423.9 | 1610 | ops/s | pass |
| geoGrid_geohash-esql | 33.1 | 34.6 | 0.472 | 0.519 | 28.41 | 1338 | ops/s | pass |
| geoGrid_geotile | 1.07 | 1.15 | 0.324 | 0.362 | 573.2 | 1618 | ops/s | pass |
| geoGrid_geotile-esql | 33.7 | 35.3 | 0.592 | 0.657 | 28.81 | 974.6 | ops/s | pass |
| geoGrid_geohex | 7.05 | 9.47 | 3.23 | 3.25 | 75.7 | 276.8 | ops/s | pass |
| geoGrid_geohex-esql | 0.37 | 0.403 | 0.616 | 0.641 | | | | n/c (ES errors) |
| geoGrid_aggs_geohash | 1.92 | 2.23 | 1.01 | 1.16 | 396.4 | 844.2 | ops/s | pass |
| geoGrid_aggs_geohash-esql | 3.93 | 4.68 | 2.09 | 2.24 | 183.6 | 439.6 | ops/s | pass |
| geoGrid_aggs_geotile | 1.73 | 1.94 | 1.16 | 1.3 | 450.4 | 733 | ops/s | pass |
| geoGrid_aggs_geotile-esql | 2.64 | 2.94 | 2.18 | 2.37 | 254.2 | 417.4 | ops/s | pass |
| geoGrid_aggs_geohex | 0.156 | 0.177 | 4.91 | 5.08 | | | | n/c (ES errors) |
| geoGrid_aggs_geohex-esql | 0.338 | 0.355 | 96.9 | 97.3 | | | | n/c (ES errors) |

geopoint: pass 58, n/c 3, nodata 1

## http_logs

- Store size: ryntar 16.22 GB, ES 17.43 GB
- Dataset size: ryntar 16.22 GB, ES 17.43 GB
- Segment count: ryntar 35 , ES 35 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 75.7 | 172 | 25.9 | 58 | 3.801e+05 | 8.974e+05 | docs/s | pass |
| default | 5.88 | 6.32 | 1.01 | 1.61 | 19.96 | 20.02 | ops/s | pass |
| term | 4.62 | 5.55 | 1.97 | 2.14 | 49.74 | 48.94 | ops/s | pass |
| terms_enum | 3.03 | 5.46 | 1.42 | 1.59 | 49.89 | 49.84 | ops/s | pass |
| range | 5.55 | 8.57 | 1.42 | 1.54 | 24.95 | 24.91 | ops/s | pass |
| 200s-in-range | 6.1 | 7.16 | 2.87 | 3.09 | 24.97 | 25 | ops/s | pass |
| 400s-in-range | 3.25 | 4 | 2.59 | 2.71 | 49.95 | 50.04 | ops/s | pass |
| hourly_agg | 552 | 562 | 12.3 | 13.2 | 0.2 | 0.2 | ops/s | pass |
| scroll | 101 | 105 | 85.7 | 88.2 | 25.09 | 25.11 | pages/s | pass |
| desc_sort_timestamp | 31.5 | 35.4 | 1.84 | 2.1 | 2.01 | 2.01 | ops/s | pass |
| asc_sort_timestamp | 7.89 | 9.33 | 1.58 | 1.86 | 2.71 | 2.71 | ops/s | pass |
| desc_sort_with_after_timestamp | 57.9 | 60.2 | 2.17 | 2.38 | 0.61 | 0.61 | ops/s | pass |
| asc_sort_with_after_timestamp | 18 | 19.8 | 1.89 | 2.07 | 0.51 | 0.51 | ops/s | pass |
| desc_sort_timestamp_can_match_shortcut | 28.9 | 34.3 | 1.85 | 2.05 | 2.01 | 2.01 | ops/s | pass |
| desc_sort_timestamp_no_can_match_shortcut | 38.4 | 40.6 | 1.82 | 2.06 | 2.01 | 2.01 | ops/s | pass |
| sort_size_desc | 3.32 | 3.42 | 0.248 | 0.266 | 231.6 | 541.2 | ops/s | pass |
| sort_size_asc | 1.41 | 1.54 | 0.219 | 0.245 | 552.6 | 3022 | ops/s | pass |
| sort_status_desc | 1.84 | 2.06 | 0.233 | 0.259 | 431.9 | 2211 | ops/s | pass |
| sort_status_asc | 1.44 | 1.91 | 0.227 | 0.272 | 554.6 | 2708 | ops/s | pass |
| sort_keyword_can_match_shortcut | 8.6 | 9.39 | 2.29 | 2.55 | 2.01 | 2.01 | ops/s | pass |
| sort_keyword_no_can_match_shortcut | 6.59 | 7.36 | 2.23 | 2.58 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_can_match_shortcut | 13.3 | 16.9 | 2.06 | 2.41 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_no_can_match_shortcut | 14 | 15 | 2.06 | 2.42 | 2.01 | 2.01 | ops/s | pass |
| desc-sort-timestamp-after-force-merge-1-seg | 70.9 | 80.2 | 1.67 | 1.81 | 1 | 1 | ops/s | pass |
| asc-sort-timestamp-after-force-merge-1-seg | 5.81 | 7.53 | 1.5 | 1.69 | 1.61 | 1.61 | ops/s | pass |
| desc-sort-with-after-timestamp-after-force-merge-1-seg | 51 | 54.6 | 1.4 | 1.48 | 0.71 | 0.71 | ops/s | pass |
| asc-sort-with-after-timestamp-after-force-merge-1-seg | 32.2 | 34.2 | 1.65 | 1.75 | 0.3 | 0.31 | ops/s | pass |
| sort-size-desc-after-force-merge-1-seg | 13.4 | 14.1 | 0.217 | 0.263 | 57.55 | 821.9 | ops/s | n/c (ES errors) |
| sort-size-asc-after-force-merge-1-seg | 0.989 | 1.08 | 0.191 | 0.215 | 758.5 | 2678 | ops/s | pass |
| sort-status-desc-after-force-merge-1-seg | 4.09 | 4.16 | 0.224 | 0.273 | 217.1 | 2301 | ops/s | pass |
| sort-status-asc-after-force-merge-1-seg | 0.884 | 1.19 | 0.193 | 0.228 | 890.8 | 2680 | ops/s | pass |

http_logs: pass 30, n/c 1

## nested

- Store size: ryntar 2.972 GB, ES 3.316 GB
- Dataset size: ryntar 2.972 GB, ES 3.316 GB
- Segment count: ryntar 25 , ES 18 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| randomized-nested-queries | 18.3 | 24.1 | 15.1 | 25 | 19.97 | 20 | ops/s | FAIL: p90 |
| randomized-term-queries | 3.02 | 3.67 | 1.32 | 2 | 25.01 | 25.02 | ops/s | pass |
| randomized-sorted-term-queries | 28.6 | 51.1 | 20 | 34.7 | 16 | 16.01 | ops/s | pass |
| match-all | 2.77 | 3.49 | 1.12 | 1.32 | 5 | 5 | ops/s | pass |
| nested-date-histo | 288 | 295 | 6.99 | 8.32 | 1 | 1 | ops/s | pass |
| randomized-nested-queries-with-inner-hits_default | 18.4 | 23.2 | 16.3 | 25.4 | 18 | 18.01 | ops/s | FAIL: p90 |
| randomized-nested-queries-with-inner-hits_default_big_size | 22.7 | 28.3 | 20.1 | 27.9 | 16 | 16 | ops/s | pass |

nested: pass 5, FAIL 2, nodata 1

## nyc_taxis

- Store size: ryntar 20.65 GB, ES 26.17 GB
- Dataset size: ryntar 20.65 GB, ES 26.17 GB
- Segment count: ryntar 43 , ES 27 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index | 234 | 1462 | 73.9 | 203 | 1.53e+05 | 3.758e+05 | docs/s | pass |
| default_no_target | 1.72 | 1.96 | 0.189 | 0.23 | 339.2 | 2279 | ops/s | pass |
| default | 7.59 | 9.28 | 1.04 | 1.33 | 3.03 | 3.03 | ops/s | pass |
| default_1k | 11.8 | 13.1 | 4.34 | 5.24 | 3.03 | 3.03 | ops/s | pass |
| range | 14.6 | 16.2 | 0.214 | 0.216 | 54.66 | 554 | ops/s | pass |
| distance_amount_agg | 1224 | 1239 | 1016 | 1023 | 0.81 | 0.96 | ops/s | pass |
| autohisto_agg | 48.7 | 49.8 | 40.3 | 40.5 | 18.46 | 21.79 | ops/s | pass |
| date_histogram_agg | 3.77 | 3.86 | 0.735 | 0.741 | 237.7 | 1070 | ops/s | pass |

nyc_taxis: pass 8

## pmc

- Store size: ryntar 14.95 GB, ES 19.57 GB
- Dataset size: ryntar 14.95 GB, ES 19.57 GB
- Segment count: ryntar 33 , ES 72 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 2175 | 6658 |  |  | | | | nodata |
| default | 5.83 | 7.21 | 1.5 | 1.65 | 19.97 | 20.02 | ops/s | pass |
| term | 4.19 | 5.03 | 1.91 | 2.54 | 20 | 20 | ops/s | pass |
| phrase | 4.05 | 4.68 | 1.99 | 2.13 | 20.01 | 20.01 | ops/s | pass |
| articles_monthly_agg_uncached | 8.82 | 10.4 | 2.7 | 2.89 | 19.98 | 20.02 | ops/s | pass |
| articles_monthly_agg_cached | 2.29 | 2.72 | 0.521 | 0.611 | 20.02 | 20.03 | ops/s | pass |
| scroll | 112 | 118 | 94 | 98.1 | 12.61 | 12.62 | pages/s | pass |

pmc: pass 6, nodata 1

## Summary

| track | pass | fail | not comparable | no data | missing |
|---|---|---|---|---|---|
| dense_vector | 7 | 1 | 0 | 3 | 0 |
| geonames | 29 | 0 | 0 | 1 | 0 |
| geopoint | 58 | 0 | 3 | 1 | 0 |
| http_logs | 30 | 0 | 1 | 0 | 0 |
| nested | 5 | 2 | 0 | 1 | 0 |
| nyc_taxis | 8 | 0 | 0 | 0 | 0 |
| pmc | 6 | 0 | 0 | 1 | 0 |
