
## dense_vector

- Store size: ryntar 1.08 GB, ES 1.324 GB
- Dataset size: ryntar 1.08 GB, ES 1.324 GB
- Segment count: ryntar 2 , ES 2 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 438 | 480 |  |  | | | | nodata |
| refresh-after-index | 711 |  | 43 |  | 1.4 | 22.58 | ops/s | pass |
| index-update-concurrent-with-searches | 218 | 263 |  |  | | | | nodata |
| knn-search-100-1000-concurrent-with-indexing | 2.08 | 3.15 |  |  | | | | nodata |
| refresh-after-update | 2.02 |  | 1.27 |  | 339.5 | 260.7 | ops/s | FAIL: throughput |
| knn-search-10-100_multiple_segments | 0.648 | 0.78 | 0.392 | 0.437 | 1152 | 1963 | ops/s | pass |
| knn-search-100-1000_multiple_segments | 0.966 | 1.21 | 0.722 | 0.837 | 878.5 | 1160 | ops/s | pass |
| force-merge | 160086 |  | 50016 |  | 0.01 | 0.02 | ops/s | pass |
| knn-search-10-100 | 0.458 | 0.518 | 0.277 | 0.316 | 1635 | 2402 | ops/s | pass |
| knn-search-100-1000 | 0.941 | 1.21 | 0.631 | 0.753 | 926.8 | 1310 | ops/s | pass |
| script-score-query | 32.9 | 38.1 | 23.5 | 23.9 | 28.1 | 41.88 | ops/s | pass |

dense_vector: pass 7, FAIL 1, nodata 3

## geonames

- Store size: ryntar 2.378 GB, ES 2.793 GB
- Dataset size: ryntar 2.378 GB, ES 2.793 GB
- Segment count: ryntar 86 , ES 54 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| index-stats | 1.87 | 2.25 | 0.788 | 0.906 | 90.02 | 90.05 | ops/s | pass |
| node-stats | 0.63 | 0.775 | 0.121 | 0.159 | 948 | 4116 | ops/s | pass |
| default | 2.52 | 3.2 | 0.739 | 1.02 | 49.89 | 50.03 | ops/s | pass |
| term | 2.2 | 2.56 | 0.892 | 1.12 | 99.82 | 99.89 | ops/s | pass |
| phrase | 1.79 | 2.28 | 1.01 | 1.12 | 109.8 | 109.7 | ops/s | pass |
| country_agg_uncached | 68.4 | 70.7 | 20.4 | 24.1 | 3.01 | 3.01 | ops/s | pass |
| country_agg_cached | 1.55 | 1.83 | 0.453 | 0.552 | 99.64 | 99.91 | ops/s | pass |
| scroll | 109 | 113 | 76.2 | 79.7 | 20.07 | 20.07 | pages/s | pass |
| expression | 102 | 106 | 66.6 | 70 | 1.5 | 1.51 | ops/s | pass |
| painless_static | 127 | 138 | 68.3 | 71.6 | 1.1 | 1.1 | ops/s | pass |
| painless_dynamic | 127 | 135 | 67.2 | 69.9 | 1.4 | 1.41 | ops/s | pass |
| decay_geo_gauss_function_score | 121 | 128 | 81.8 | 86.9 | 1 | 1 | ops/s | pass |
| decay_geo_gauss_script_score | 127 | 135 | 125 | 138 | 1 | 1 | ops/s | FAIL: p90 |
| field_value_function_score | 51.5 | 56.7 | 47.9 | 49.8 | 1.51 | 1.51 | ops/s | pass |
| field_value_script_score | 67.2 | 72.2 | 51.9 | 55.2 | 1.5 | 1.51 | ops/s | pass |
| large_terms | 75.4 | 85.7 | 16.8 | 22.4 | 1.1 | 1.1 | ops/s | pass |
| large_filtered_terms | 80.4 | 87.7 | 25.9 | 32.5 | 1.1 | 1.1 | ops/s | pass |
| large_prohibited_terms | 79.7 | 85.7 | 17.1 | 23.4 | 1.1 | 1.1 | ops/s | pass |
| desc_sort_population | 5.25 | 6.15 | 1.8 | 2.13 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_can_match_shortcut | 5.58 | 6.56 | 2.43 | 2.81 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_no_can_match_shortcut | 5.05 | 5.89 | 2.37 | 2.77 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_population | 3.98 | 4.47 | 1.53 | 1.72 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_with_after_population | 4.3 | 4.91 | 1.83 | 2.1 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_geonameid | 7.51 | 9.08 | 1.23 | 1.6 | 6.02 | 6.02 | ops/s | pass |
| desc_sort_with_after_geonameid | 16.1 | 18.3 | 1.25 | 1.59 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_geonameid | 5.68 | 6.3 | 1.18 | 1.51 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_with_after_geonameid | 6.78 | 8.35 | 1.23 | 1.61 | 6.02 | 6.02 | ops/s | pass |
| sort_country_code_can_match_shortcut | 7.56 | 10.3 | 2.31 | 2.91 | 1.51 | 1.51 | ops/s | pass |
| sort_country_code_no_can_match_shortcut | 6.87 | 9.4 | 2.56 | 3.02 | 1.51 | 1.51 | ops/s | pass |

geonames: pass 28, FAIL 1, nodata 1

## geopoint

- Store size: ryntar 2.377 GB, ES 3.149 GB
- Dataset size: ryntar 2.377 GB, ES 3.149 GB
- Segment count: ryntar 90 , ES 45 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| polygon-intersects | 4.08 | 4.83 | 0.758 | 0.769 | 132.4 | 1059 | ops/s | pass |
| polygon-intersects-esql | 3.15 | 3.81 | 0.19 | 0.204 | 169.1 | 2508 | ops/s | pass |
| polygon-intersects-count-esql | 6.96 | 8.52 | 2.32 | 3.08 | 112.2 | 368.9 | ops/s | pass |
| polygon-contains | 0.393 | 0.547 | 0.242 | 0.258 | 1610 | 2703 | ops/s | pass |
| polygon-contains-esql | 0.975 | 1.09 | 0.115 | 0.13 | 763 | 3345 | ops/s | pass |
| polygon-contains-count-esql | 1.18 | 1.51 | 0.195 | 0.225 | 565 | 2459 | ops/s | pass |
| polygon-disjoint | 4.13 | 4.41 | 1.46 | 1.48 | 175.7 | 613.4 | ops/s | pass |
| polygon-disjoint-esql | 2.47 | 2.64 | 0.25 | 0.265 | 343.5 | 1947 | ops/s | pass |
| polygon-disjoint-count-esql | 9.61 | 10.3 | 2.3 | 3.1 | 96.24 | 377.3 | ops/s | pass |
| polygon-within | 3.93 | 4.42 | 0.756 | 0.766 | 215.9 | 1072 | ops/s | pass |
| polygon-within-esql | 2.18 | 2.56 | 0.2 | 0.207 | 384.7 | 2524 | ops/s | pass |
| polygon-within-count-esql | 6.61 | 7.54 | 2.32 | 3.05 | 138.2 | 364.5 | ops/s | pass |
| polygon-centroid | 23.2 | 24.3 | 4.66 | 4.8 | 35.99 | 174.2 | ops/s | pass |
| polygon-centroid-esql | 26.2 | 27.7 | 2.77 | 3.63 | 31.84 | 292.1 | ops/s | pass |
| centroid | 95.5 | 105 | 0.303 | 0.32 | 10.23 | 273.3 | ops/s | pass |
| centroid-esql | 101 | 104 | 0.428 | 0.456 | 9.58 | 1069 | ops/s | pass |
| centroid-to_geopoint-esql | 101 | 104 | 0.4 | 0.515 | 9.29 | 1092 | ops/s | pass |
| bbox-intersects | 8.23 | 9.03 | 0.542 | 0.558 | 98.57 | 1318 | ops/s | pass |
| bbox-intersects-esql | 0.475 | 0.589 | 0.137 | 0.153 | 853.5 | 2892 | ops/s | pass |
| distanceFilter | 4.73 | 5.12 | 0.57 | 0.579 | 176.9 | 1271 | ops/s | pass |
| distanceFilter-esql | 1.69 | 2.08 | 0.332 | 0.348 | 430.5 | 1873 | ops/s | pass |
| distanceFilterEQ | 1.48 | 1.76 | 0.453 | 0.463 | 486.7 | 1484 | ops/s | pass |
| distanceFilterEQ-esql | 3.68 | 4 | 0.417 | 0.462 | 234.5 | 1529 | ops/s | pass |
| distanceFilterGTE | 2.11 | 2.7 | 1.53 | 1.55 | 334.2 | 560.6 | ops/s | pass |
| distanceFilterGTE-esql | 1.56 | 1.71 | 0.354 | 0.373 | 523.6 | 1663 | ops/s | pass |
| distanceFilter10kGTE | 39.1 | 40.4 | 4.79 | 4.87 | 22.37 | 143.8 | ops/s | pass |
| distanceFilter10kGTE-esql | 16 | 16.4 | 1.09 | 1.15 | 54.25 | 416.3 | ops/s | pass |
| distanceFilterCount100 | 1.16 | 1.35 | 0.484 | 0.528 | 607.8 | 1216 | ops/s | pass |
| distanceFilterCount100-esql | 1.84 | 2.07 | 0.423 | 0.512 | 359.1 | 1310 | ops/s | pass |
| distanceFilterCount100x200 | 3.49 | 4.56 | 1.93 | 2.06 | 207.1 | 429.3 | ops/s | pass |
| distanceFilterCount100x200-esql | 3.13 | 3.54 | 1.38 | 1.65 | 213.4 | 550.7 | ops/s | pass |
| distanceFilterCount200 | 2.58 | 2.79 | 1.55 | 1.63 | 341.8 | 517.5 | ops/s | pass |
| distanceFilterCount200-esql | 2.31 | 2.42 | 1.25 | 1.51 | 312.8 | 636.4 | ops/s | pass |
| distanceFilterCount200x300 | 10.5 | 11.5 | 3.76 | 3.84 | 90.48 | 244.2 | ops/s | pass |
| distanceFilterCount200x300-alt | 7.78 | 8.46 | 4.09 | 4.28 | 98.42 | 218.3 | ops/s | pass |
| distanceFilterCount200x300-esql | 5.45 | 5.72 | 2.4 | 3.16 | 152.7 | 330.4 | ops/s | pass |
| distanceFilterCount200x300-esql-evals | 5.45 | 5.74 | 2.65 | 2.92 | 116.4 | 242.5 | ops/s | pass |
| distanceFilterCount300 | 6.43 | 7.28 | 2.24 | 2.3 | 148.2 | 376.2 | ops/s | pass |
| distanceFilterCount300-esql | 3.64 | 5.93 | 1.63 | 2.01 | 211.8 | 472.2 | ops/s | pass |
| distanceFilterCount300x400 | 18.1 | 19.1 | 6.55 | 6.68 | 50.47 | 141.2 | ops/s | pass |
| distanceFilterCount300x400-esql | 6.4 | 7.02 | 3.51 | 4.82 | 80.74 | 243.6 | ops/s | pass |
| distanceSort | 91.8 | 96.5 | 0.207 | 0.223 | 10.51 | 2097 | ops/s | pass |
| distanceSort-esql | 110 | 117 | 0.398 | 0.441 | 8.74 | 1319 | ops/s | pass |
| distanceSort-esql-partial | 14048 |  | 0.709 |  | 0.07 | 500.6 | ops/s | pass |
| distanceFilterSort | 10.8 | 10.8 | 0.597 | 0.649 | 86.66 | 1039 | ops/s | pass |
| distanceFilterSort-esql | 14.4 | 16.3 | 0.402 | 0.435 | 63.28 | 1319 | ops/s | pass |
| distanceFilterSort-esql-partial | 2122 |  | 1.3 |  | 0.46 | 309.9 | ops/s | pass |
| distanceRange | 403 | 424 | 103 | 105 | 2.3 | 9.23 | ops/s | pass |
| distanceFilterRange | 34.8 | 38.2 | 26.3 | 26.9 | 27.53 | 37.13 | ops/s | pass |
| geoGrid_geohash | 2.58 | 2.93 | 0.285 | 0.313 | 307.2 | 1649 | ops/s | pass |
| geoGrid_geohash-esql | 35.1 | 37.3 | 0.514 | 0.562 | 25.81 | 1142 | ops/s | pass |
| geoGrid_geotile | 1.65 | 1.81 | 0.325 | 0.344 | 430 | 1832 | ops/s | pass |
| geoGrid_geotile-esql | 34.8 | 36.5 | 0.626 | 0.675 | 27.09 | 951.5 | ops/s | pass |
| geoGrid_geohex | 9.87 | 10.5 | 3.3 | 3.34 | 61.64 | 278.1 | ops/s | pass |
| geoGrid_geohex-esql | 0.361 | 0.397 | 0.626 | 0.674 | | | | n/c (ES errors) |
| geoGrid_aggs_geohash | 1.87 | 2.2 | 1.18 | 1.21 | 386.9 | 706.8 | ops/s | pass |
| geoGrid_aggs_geohash-esql | 4.17 | 5.02 | 1 | 1.29 | 182.4 | 777.2 | ops/s | pass |
| geoGrid_aggs_geotile | 1.54 | 1.64 | 1.18 | 1.24 | 466.8 | 748 | ops/s | pass |
| geoGrid_aggs_geotile-esql | 2.69 | 2.95 | 1.1 | 1.38 | 257.4 | 750.3 | ops/s | pass |
| geoGrid_aggs_geohex | 0.166 | 0.177 | 4.96 | 5.01 | | | | n/c (ES errors) |
| geoGrid_aggs_geohex-esql | 0.333 | 0.353 | 99.2 | 99.9 | | | | n/c (ES errors) |

geopoint: pass 58, n/c 3, nodata 1

## http_logs

- Store size: ryntar 15.59 GB, ES 17.45 GB
- Dataset size: ryntar 15.59 GB, ES 17.45 GB
- Segment count: ryntar 35 , ES 35 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 82.2 | 168 | 26 | 65.3 | 4.279e+05 | 8.941e+05 | docs/s | pass |
| default | 4.42 | 5.76 | 0.941 | 1.05 | 19.97 | 20.03 | ops/s | pass |
| term | 4.84 | 5.8 | 1.69 | 1.93 | 49.71 | 49.12 | ops/s | pass |
| terms_enum | 4.04 | 4.98 | 1.43 | 1.57 | 49.87 | 49.95 | ops/s | pass |
| range | 5.05 | 5.82 | 1.47 | 1.6 | 24.95 | 25.11 | ops/s | pass |
| 200s-in-range | 5.48 | 6.17 | 2.91 | 3.47 | 24.97 | 24.98 | ops/s | pass |
| 400s-in-range | 2.79 | 3.92 | 2.84 | 3.08 | 49.99 | 50.04 | ops/s | FAIL: p50 |
| hourly_agg | 548 | 563 | 12.8 | 14 | 0.2 | 0.2 | ops/s | pass |
| scroll | 101 | 104 | 81 | 82.8 | 25.09 | 25.11 | pages/s | pass |
| desc_sort_timestamp | 24.7 | 25.4 | 1.85 | 2.12 | 2.01 | 2.01 | ops/s | pass |
| asc_sort_timestamp | 7.85 | 8.9 | 1.68 | 2.06 | 2.71 | 2.71 | ops/s | pass |
| desc_sort_with_after_timestamp | 34.2 | 36.7 | 2.22 | 2.42 | 0.61 | 0.61 | ops/s | pass |
| asc_sort_with_after_timestamp | 17 | 19 | 2.02 | 2.15 | 0.51 | 0.51 | ops/s | pass |
| desc_sort_timestamp_can_match_shortcut | 24.1 | 24.8 | 1.92 | 2.25 | 2.01 | 2.01 | ops/s | pass |
| desc_sort_timestamp_no_can_match_shortcut | 33.5 | 39.6 | 1.98 | 2.23 | 2.01 | 2.01 | ops/s | pass |
| sort_size_desc | 2.23 | 2.26 | 0.247 | 0.266 | 324 | 628.9 | ops/s | pass |
| sort_size_asc | 1.42 | 1.53 | 0.225 | 0.255 | 534.8 | 2444 | ops/s | pass |
| sort_status_desc | 1.71 | 1.89 | 0.247 | 0.272 | 494.8 | 2202 | ops/s | pass |
| sort_status_asc | 1.39 | 1.56 | 0.227 | 0.243 | 556.8 | 2402 | ops/s | pass |
| sort_keyword_can_match_shortcut | 9.48 | 9.99 | 2.45 | 2.76 | 2.01 | 2.01 | ops/s | pass |
| sort_keyword_no_can_match_shortcut | 7.37 | 8.19 | 2.48 | 2.77 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_can_match_shortcut | 14 | 14.9 | 2.24 | 2.52 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_no_can_match_shortcut | 11.2 | 12.8 | 2.21 | 2.51 | 2.01 | 2.01 | ops/s | pass |
| desc-sort-timestamp-after-force-merge-1-seg | 54.4 | 55.7 | 1.66 | 1.83 | 1 | 1 | ops/s | pass |
| asc-sort-timestamp-after-force-merge-1-seg | 4.53 | 4.86 | 1.51 | 1.71 | 1.61 | 1.61 | ops/s | pass |
| desc-sort-with-after-timestamp-after-force-merge-1-seg | 62.4 | 65.1 | 1.37 | 1.52 | 0.71 | 0.71 | ops/s | pass |
| asc-sort-with-after-timestamp-after-force-merge-1-seg | 28.7 | 30.3 | 1.6 | 1.79 | 0.3 | 0.31 | ops/s | pass |
| sort-size-desc-after-force-merge-1-seg | 12.9 | 16.8 | 0.224 | 0.27 | 60.53 | 1085 | ops/s | n/c (ES errors) |
| sort-size-asc-after-force-merge-1-seg | 1.02 | 1.11 | 0.202 | 0.263 | 767.3 | 2576 | ops/s | pass |
| sort-status-desc-after-force-merge-1-seg | 4.08 | 4.15 | 0.228 | 0.273 | 219.4 | 2275 | ops/s | pass |
| sort-status-asc-after-force-merge-1-seg | 0.943 | 1.02 | 0.186 | 0.201 | 907 | 2716 | ops/s | pass |

http_logs: pass 29, FAIL 1, n/c 1

## nested

- Store size: ryntar 2.899 GB, ES 3.291 GB
- Dataset size: ryntar 2.899 GB, ES 3.291 GB
- Segment count: ryntar 30 , ES 15 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| randomized-nested-queries | 18.7 | 26.6 | 20.5 | 28.4 | 19.97 | 20 | ops/s | FAIL: p50, p90 |
| randomized-term-queries | 3.04 | 3.79 | 1.28 | 1.64 | 25.02 | 25.02 | ops/s | pass |
| randomized-sorted-term-queries | 28 | 50.4 | 15 | 25 | 15.99 | 16.01 | ops/s | pass |
| match-all | 3.23 | 3.86 | 1.04 | 1.32 | 5 | 5 | ops/s | pass |
| nested-date-histo | 322 | 329 | 8.26 | 9.51 | 1 | 1 | ops/s | pass |
| randomized-nested-queries-with-inner-hits_default | 19.4 | 26.4 | 21.5 | 29.4 | 18 | 18 | ops/s | FAIL: p50, p90 |
| randomized-nested-queries-with-inner-hits_default_big_size | 26 | 34 | 23.5 | 30.9 | 16 | 16 | ops/s | pass |

nested: pass 5, FAIL 2, nodata 1

## nyc_taxis

- Store size: ryntar 20.11 GB, ES 26.2 GB
- Dataset size: ryntar 20.11 GB, ES 26.2 GB
- Segment count: ryntar 49 , ES 27 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index | 252 | 938 | 84.1 | 285 | 2.186e+05 | 4.635e+05 | docs/s | pass |
| default_no_target | 1.73 | 1.87 | 0.171 | 0.206 | 336.1 | 2682 | ops/s | pass |
| default | 7.51 | 8.85 | 1.11 | 1.47 | 3.03 | 3.03 | ops/s | pass |
| default_1k | 12.6 | 13.8 | 3.74 | 4.2 | 3.03 | 3.03 | ops/s | pass |
| range | 14.7 | 15.7 | 0.184 | 0.229 | 58.06 | 1816 | ops/s | pass |
| distance_amount_agg | 1362 | 1387 | 1013 | 1029 | 0.73 | 0.97 | ops/s | pass |
| autohisto_agg | 53.5 | 55.5 | 44.6 | 45.1 | 17.27 | 20.04 | ops/s | pass |
| date_histogram_agg | 4.23 | 4.34 | 1.2 | 1.21 | 215 | 704.2 | ops/s | pass |

nyc_taxis: pass 8

## pmc

- Store size: ryntar 14.33 GB, ES 19.6 GB
- Dataset size: ryntar 14.33 GB, ES 19.6 GB
- Segment count: ryntar 31 , ES 83 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| default | 6.03 | 7.84 | 1.37 | 1.74 | 19.98 | 20.02 | ops/s | pass |
| term | 4.7 | 5.79 | 1.8 | 2.08 | 20 | 20.01 | ops/s | pass |
| phrase | 3.85 | 4.69 | 2 | 2.29 | 20.01 | 20.01 | ops/s | pass |
| articles_monthly_agg_uncached | 8.98 | 10.7 | 2.91 | 3.26 | 19.97 | 20.02 | ops/s | pass |
| articles_monthly_agg_cached | 2.22 | 2.59 | 0.555 | 0.731 | 20.02 | 20.03 | ops/s | pass |
| scroll | 109 | 113 | 92.9 | 95.7 | 12.61 | 12.62 | pages/s | pass |

pmc: pass 6, nodata 1

## Summary

| track | pass | fail | not comparable | no data | missing |
|---|---|---|---|---|---|
| dense_vector | 7 | 1 | 0 | 3 | 0 |
| geonames | 28 | 1 | 0 | 1 | 0 |
| geopoint | 58 | 0 | 3 | 1 | 0 |
| http_logs | 29 | 1 | 1 | 0 | 0 |
| nested | 5 | 2 | 0 | 1 | 0 |
| nyc_taxis | 8 | 0 | 0 | 0 | 0 |
| pmc | 6 | 0 | 0 | 1 | 0 |
