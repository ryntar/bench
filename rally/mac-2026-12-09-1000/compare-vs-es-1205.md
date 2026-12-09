
## dense_vector

- Store size: ryntar 1.075 GB, ES 1.324 GB
- Dataset size: ryntar 1.075 GB, ES 1.324 GB
- Segment count: ryntar 2 , ES 2 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 432 | 474 |  |  | | | | nodata |
| refresh-after-index | 631 |  | 3.62 |  | 1.58 | 201.2 | ops/s | pass |
| index-update-concurrent-with-searches | 212 | 263 |  |  | | | | nodata |
| knn-search-100-1000-concurrent-with-indexing | 1.84 | 3 |  |  | | | | nodata |
| refresh-after-update | 2.14 |  | 1.36 |  | 332.8 | 266.8 | ops/s | FAIL: throughput |
| knn-search-10-100_multiple_segments | 0.679 | 0.838 | 0.398 | 0.445 | 1019 | 1938 | ops/s | pass |
| knn-search-100-1000_multiple_segments | 0.926 | 1.15 | 0.789 | 0.904 | 925.5 | 1087 | ops/s | pass |
| force-merge | 160074 |  | 50018 |  | 0.01 | 0.02 | ops/s | pass |
| knn-search-10-100 | 0.451 | 0.513 | 0.271 | 0.299 | 1671 | 2477 | ops/s | pass |
| knn-search-100-1000 | 0.907 | 1.15 | 0.712 | 0.822 | 942.7 | 1211 | ops/s | pass |
| script-score-query | 31.4 | 32.8 | 23.5 | 23.9 | 29.5 | 42.03 | ops/s | pass |

dense_vector: pass 7, FAIL 1, nodata 3

## geonames

- Store size: ryntar 2.434 GB, ES 2.77 GB
- Dataset size: ryntar 2.434 GB, ES 2.77 GB
- Segment count: ryntar 80 , ES 41 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| index-stats | 1.87 | 2.14 | 0.671 | 0.774 | 90 | 90.05 | ops/s | pass |
| node-stats | 0.627 | 0.773 | 0.118 | 0.167 | 1004 | 4116 | ops/s | pass |
| default | 2.54 | 3.34 | 0.738 | 0.851 | 49.85 | 50.03 | ops/s | pass |
| term | 2.09 | 2.43 | 0.849 | 0.938 | 99.85 | 99.89 | ops/s | pass |
| phrase | 1.61 | 2.18 | 0.93 | 1.04 | 109.7 | 109.7 | ops/s | pass |
| country_agg_uncached | 61.6 | 63.6 | 21.9 | 27.3 | 3.01 | 3.01 | ops/s | pass |
| country_agg_cached | 1.53 | 1.75 | 0.444 | 0.526 | 99.66 | 99.88 | ops/s | pass |
| scroll | 113 | 115 | 78.3 | 81 | 20.07 | 20.07 | pages/s | pass |
| expression | 100 | 104 | 56 | 60.9 | 1.5 | 1.51 | ops/s | pass |
| painless_static | 128 | 133 | 57 | 63 | 1.1 | 1.1 | ops/s | pass |
| painless_dynamic | 128 | 134 | 53.5 | 61.4 | 1.4 | 1.41 | ops/s | pass |
| decay_geo_gauss_function_score | 113 | 120 | 72.2 | 76.4 | 1 | 1 | ops/s | pass |
| decay_geo_gauss_script_score | 125 | 132 | 111 | 125 | 1 | 1 | ops/s | pass |
| field_value_function_score | 48.9 | 53.5 | 44.9 | 48.9 | 1.51 | 1.51 | ops/s | pass |
| field_value_script_score | 71.6 | 78.1 | 48.7 | 54.6 | 1.5 | 1.51 | ops/s | pass |
| large_terms | 64 | 74.8 | 40.7 | 48.1 | 1.1 | 1.1 | ops/s | pass |
| large_filtered_terms | 63.7 | 75.4 | 46.2 | 54.4 | 1.1 | 1.1 | ops/s | pass |
| large_prohibited_terms | 63.6 | 72.9 | 43.4 | 48.5 | 1.1 | 1.1 | ops/s | pass |
| desc_sort_population | 4.66 | 5.5 | 1.76 | 2.01 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_can_match_shortcut | 5.12 | 6.06 | 2.32 | 2.75 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_no_can_match_shortcut | 4.6 | 5.33 | 2.31 | 2.71 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_population | 3.9 | 4.27 | 1.44 | 1.63 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_with_after_population | 4.04 | 4.56 | 1.76 | 1.98 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_geonameid | 12.5 | 13.5 | 1.15 | 1.37 | 6.02 | 6.02 | ops/s | pass |
| desc_sort_with_after_geonameid | 16.4 | 19 | 1.14 | 1.34 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_geonameid | 3.88 | 4.28 | 1.09 | 1.28 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_with_after_geonameid | 5.55 | 6.25 | 1.17 | 1.35 | 6.02 | 6.02 | ops/s | pass |
| sort_country_code_can_match_shortcut | 8.71 | 12.6 | 1.85 | 2.12 | 1.51 | 1.51 | ops/s | pass |
| sort_country_code_no_can_match_shortcut | 8.32 | 11.7 | 1.91 | 2.19 | 1.51 | 1.51 | ops/s | pass |

geonames: pass 29, nodata 1

## geopoint

- Store size: ryntar 2.433 GB, ES 3.124 GB
- Dataset size: ryntar 2.433 GB, ES 3.124 GB
- Segment count: ryntar 75 , ES 53 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| polygon-intersects | 2.89 | 3.52 | 0.733 | 0.743 | 168.2 | 1125 | ops/s | pass |
| polygon-intersects-esql | 2.84 | 3.45 | 0.189 | 0.203 | 181.6 | 2737 | ops/s | pass |
| polygon-intersects-count-esql | 5.24 | 6.55 | 2.2 | 2.6 | 146.1 | 395.9 | ops/s | pass |
| polygon-contains | 0.335 | 0.428 | 0.242 | 0.259 | 1746 | 2654 | ops/s | pass |
| polygon-contains-esql | 0.964 | 1.04 | 0.113 | 0.124 | 768.3 | 3734 | ops/s | pass |
| polygon-contains-count-esql | 1.12 | 1.28 | 0.186 | 0.219 | 575.7 | 2542 | ops/s | pass |
| polygon-disjoint | 2.71 | 3.33 | 1.47 | 1.48 | 221.9 | 621.9 | ops/s | pass |
| polygon-disjoint-esql | 1.93 | 2.3 | 0.252 | 0.263 | 416.5 | 1976 | ops/s | pass |
| polygon-disjoint-count-esql | 6.78 | 7.2 | 2.23 | 2.61 | 132.1 | 400.1 | ops/s | pass |
| polygon-within | 2.74 | 3.15 | 0.722 | 0.734 | 317.4 | 1157 | ops/s | pass |
| polygon-within-esql | 2 | 2.36 | 0.198 | 0.203 | 460.6 | 2726 | ops/s | pass |
| polygon-within-count-esql | 4.93 | 5.37 | 2.2 | 2.61 | 191.7 | 407.8 | ops/s | pass |
| polygon-centroid | 21.5 | 22.9 | 19.3 | 19.6 | 40.24 | 49.62 | ops/s | pass |
| polygon-centroid-esql | 24.4 | 27.4 | 15.9 | 21.5 | 31.49 | 55.19 | ops/s | pass |
| centroid | 91.2 | 99.2 | 17 | 17 | 10.5 | 54.97 | ops/s | pass |
| centroid-esql | 95.6 | 98.7 | 52.4 | 53.8 | 10.13 | 18.72 | ops/s | pass |
| centroid-to_geopoint-esql | 96.7 | 99.8 | 52.5 | 54.1 | 10.05 | 18.76 | ops/s | pass |
| bbox-intersects | 7.99 | 9.09 | 0.516 | 0.527 | 104.4 | 1453 | ops/s | pass |
| bbox-intersects-esql | 0.451 | 0.68 | 0.135 | 0.153 | 817.3 | 2941 | ops/s | pass |
| distanceFilter | 4.44 | 5.17 | 0.575 | 0.581 | 191.5 | 1350 | ops/s | pass |
| distanceFilter-esql | 1.51 | 1.73 | 0.312 | 0.327 | 479.2 | 1951 | ops/s | pass |
| distanceFilterEQ | 1.5 | 2.21 | 0.418 | 0.428 | 458.6 | 1568 | ops/s | pass |
| distanceFilterEQ-esql | 3.84 | 4.33 | 0.389 | 0.448 | 227.6 | 1559 | ops/s | pass |
| distanceFilterGTE | 1.56 | 1.92 | 1.53 | 1.55 | 407.1 | 579.9 | ops/s | pass |
| distanceFilterGTE-esql | 1.32 | 1.38 | 0.339 | 0.363 | 617.1 | 1710 | ops/s | pass |
| distanceFilter10kGTE | 37.6 | 38 | 5.56 | 5.64 | 24.09 | 142.7 | ops/s | pass |
| distanceFilter10kGTE-esql | 15.9 | 16.1 | 0.827 | 0.866 | 55.57 | 587.8 | ops/s | pass |
| distanceFilterCount100 | 1.15 | 1.38 | 0.468 | 0.508 | 539.1 | 1261 | ops/s | pass |
| distanceFilterCount100-esql | 1.84 | 2.07 | 0.421 | 0.463 | 339.9 | 1353 | ops/s | pass |
| distanceFilterCount100x200 | 3.46 | 4.79 | 1.94 | 2.03 | 214.3 | 432.1 | ops/s | pass |
| distanceFilterCount100x200-esql | 2.84 | 3.31 | 1.23 | 1.31 | 248.7 | 650.8 | ops/s | pass |
| distanceFilterCount200 | 2.52 | 2.81 | 1.49 | 1.54 | 330.5 | 571.1 | ops/s | pass |
| distanceFilterCount200-esql | 1.87 | 2.04 | 1.16 | 1.27 | 378.4 | 629.4 | ops/s | pass |
| distanceFilterCount200x300 | 10.9 | 11.4 | 3.63 | 3.76 | 86.28 | 242.9 | ops/s | pass |
| distanceFilterCount200x300-alt | 6.46 | 7.82 | 3.92 | 4.04 | 116 | 235 | ops/s | pass |
| distanceFilterCount200x300-esql | 4.45 | 4.62 | 2.28 | 2.68 | 175.4 | 354.7 | ops/s | pass |
| distanceFilterCount200x300-esql-evals | 4.79 | 5.05 | 2.59 | 2.9 | 141.6 | 247.2 | ops/s | pass |
| distanceFilterCount300 | 5.7 | 6.14 | 2.23 | 2.3 | 161.2 | 374 | ops/s | pass |
| distanceFilterCount300-esql | 3.16 | 3.51 | 1.53 | 1.76 | 248.8 | 547.6 | ops/s | pass |
| distanceFilterCount300x400 | 18.9 | 20.7 | 6.39 | 6.58 | 50.82 | 147.2 | ops/s | pass |
| distanceFilterCount300x400-esql | 5.1 | 5.81 | 3.33 | 4.01 | 103.8 | 257.8 | ops/s | pass |
| distanceSort | 92.5 | 98 | 0.195 | 0.221 | 10.46 | 2366 | ops/s | pass |
| distanceSort-esql | 106 | 119 | 0.383 | 0.414 | 8.98 | 1366 | ops/s | pass |
| distanceSort-esql-partial | 13002 |  | 1.2 |  | 0.08 | 322.1 | ops/s | pass |
| distanceFilterSort | 10.7 | 10.9 | 0.593 | 0.636 | 87.48 | 1179 | ops/s | pass |
| distanceFilterSort-esql | 14 | 15.5 | 0.389 | 0.423 | 64.63 | 1366 | ops/s | pass |
| distanceFilterSort-esql-partial | 2057 |  | 1.27 |  | 0.48 | 335 | ops/s | pass |
| distanceRange | 403 | 432 | 91.8 | 92 | 2.37 | 10.54 | ops/s | pass |
| distanceFilterRange | 33.9 | 35.7 | 25.9 | 26.7 | 28.62 | 37.63 | ops/s | pass |
| geoGrid_geohash | 1.79 | 2.06 | 0.273 | 0.299 | 390.5 | 1610 | ops/s | pass |
| geoGrid_geohash-esql | 33.6 | 35.9 | 0.472 | 0.519 | 27.81 | 1338 | ops/s | pass |
| geoGrid_geotile | 1.14 | 1.26 | 0.324 | 0.362 | 586.4 | 1618 | ops/s | pass |
| geoGrid_geotile-esql | 33.7 | 34.8 | 0.592 | 0.657 | 29.26 | 974.6 | ops/s | pass |
| geoGrid_geohex | 7.16 | 8.03 | 3.23 | 3.25 | 66.75 | 276.8 | ops/s | pass |
| geoGrid_geohex-esql | 0.347 | 0.388 | 0.616 | 0.641 | | | | n/c (ES errors) |
| geoGrid_aggs_geohash | 1.76 | 1.95 | 1.01 | 1.16 | 407.4 | 844.2 | ops/s | pass |
| geoGrid_aggs_geohash-esql | 4.17 | 4.8 | 2.09 | 2.24 | 182.8 | 439.6 | ops/s | pass |
| geoGrid_aggs_geotile | 1.4 | 1.63 | 1.16 | 1.3 | 483.1 | 733 | ops/s | pass |
| geoGrid_aggs_geotile-esql | 2.61 | 2.82 | 2.18 | 2.37 | 265.4 | 417.4 | ops/s | pass |
| geoGrid_aggs_geohex | 0.163 | 0.178 | 4.91 | 5.08 | | | | n/c (ES errors) |
| geoGrid_aggs_geohex-esql | 0.337 | 0.364 | 96.9 | 97.3 | | | | n/c (ES errors) |

geopoint: pass 58, n/c 3, nodata 1

## http_logs

- Store size: ryntar 16.22 GB, ES 17.42 GB
- Dataset size: ryntar 16.22 GB, ES 17.42 GB
- Segment count: ryntar 35 , ES 35 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 49.9 | 70.9 | 25.9 | 58 | 6.178e+05 | 8.974e+05 | docs/s | pass |
| default | 3.92 | 4.56 | 1.01 | 1.61 | 19.96 | 20.02 | ops/s | pass |
| term | 4.77 | 5.55 | 1.97 | 2.14 | 48.9 | 48.94 | ops/s | pass |
| terms_enum | 3.83 | 5.38 | 1.42 | 1.59 | 49.91 | 49.84 | ops/s | pass |
| range | 4.64 | 5.43 | 1.42 | 1.54 | 25.03 | 24.91 | ops/s | pass |
| 200s-in-range | 5.32 | 6.51 | 2.87 | 3.09 | 24.97 | 25 | ops/s | pass |
| 400s-in-range | 3.15 | 3.82 | 2.59 | 2.71 | 49.98 | 50.04 | ops/s | pass |
| hourly_agg | 858 | 877 | 12.3 | 13.2 | 0.2 | 0.2 | ops/s | pass |
| scroll | 96.2 | 103 | 85.7 | 88.2 | 25.1 | 25.11 | pages/s | pass |
| desc_sort_timestamp | 14 | 17 | 1.84 | 2.1 | 2.01 | 2.01 | ops/s | pass |
| asc_sort_timestamp | 7.07 | 8.45 | 1.58 | 1.86 | 2.71 | 2.71 | ops/s | pass |
| desc_sort_with_after_timestamp | 35.4 | 38.5 | 2.17 | 2.38 | 0.61 | 0.61 | ops/s | pass |
| asc_sort_with_after_timestamp | 16.8 | 18.4 | 1.89 | 2.07 | 0.51 | 0.51 | ops/s | pass |
| desc_sort_timestamp_can_match_shortcut | 13.2 | 16.9 | 1.85 | 2.05 | 2.01 | 2.01 | ops/s | pass |
| desc_sort_timestamp_no_can_match_shortcut | 29.5 | 31.5 | 1.82 | 2.06 | 2.01 | 2.01 | ops/s | pass |
| sort_size_desc | 2.05 | 2.24 | 0.248 | 0.266 | 340.2 | 541.2 | ops/s | pass |
| sort_size_asc | 1.3 | 1.48 | 0.219 | 0.245 | 617.5 | 3022 | ops/s | pass |
| sort_status_desc | 1.58 | 2.16 | 0.233 | 0.259 | 513.2 | 2211 | ops/s | pass |
| sort_status_asc | 1.24 | 1.44 | 0.227 | 0.272 | 627.8 | 2708 | ops/s | pass |
| sort_keyword_can_match_shortcut | 7.54 | 8.78 | 2.29 | 2.55 | 2.01 | 2.01 | ops/s | pass |
| sort_keyword_no_can_match_shortcut | 6.13 | 7.09 | 2.23 | 2.58 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_can_match_shortcut | 11.9 | 13.5 | 2.06 | 2.41 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_no_can_match_shortcut | 10.4 | 11.6 | 2.06 | 2.42 | 2.01 | 2.01 | ops/s | pass |
| desc-sort-timestamp-after-force-merge-1-seg | 63.5 | 69.5 | 1.67 | 1.81 | 1 | 1 | ops/s | pass |
| asc-sort-timestamp-after-force-merge-1-seg | 5.09 | 5.89 | 1.5 | 1.69 | 1.61 | 1.61 | ops/s | pass |
| desc-sort-with-after-timestamp-after-force-merge-1-seg | 62.8 | 66.8 | 1.4 | 1.48 | 0.71 | 0.71 | ops/s | pass |
| asc-sort-with-after-timestamp-after-force-merge-1-seg | 9.4 | 9.85 | 1.65 | 1.75 | 0.31 | 0.31 | ops/s | pass |
| sort-size-desc-after-force-merge-1-seg | 12.8 | 13.6 | 0.217 | 0.263 | 56.88 | 821.9 | ops/s | n/c (ES errors) |
| sort-size-asc-after-force-merge-1-seg | 0.939 | 1.03 | 0.191 | 0.215 | 819.2 | 2678 | ops/s | pass |
| sort-status-desc-after-force-merge-1-seg | 3.76 | 3.99 | 0.224 | 0.273 | 232.4 | 2301 | ops/s | pass |
| sort-status-asc-after-force-merge-1-seg | 0.868 | 1.25 | 0.193 | 0.228 | 896.5 | 2680 | ops/s | pass |

http_logs: pass 30, n/c 1

## nested

- Store size: ryntar 2.972 GB, ES 3.279 GB
- Dataset size: ryntar 2.972 GB, ES 3.279 GB
- Segment count: ryntar 25 , ES 14 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| randomized-nested-queries | 20.8 | 29.5 | 15.1 | 25 | 19.98 | 20 | ops/s | pass |
| randomized-term-queries | 3.12 | 3.86 | 1.32 | 2 | 25.01 | 25.02 | ops/s | pass |
| randomized-sorted-term-queries | 28.7 | 50.5 | 20 | 34.7 | 15.99 | 16.01 | ops/s | pass |
| match-all | 3.19 | 3.78 | 1.12 | 1.32 | 5 | 5 | ops/s | pass |
| nested-date-histo | 318 | 327 | 6.99 | 8.32 | 1 | 1 | ops/s | pass |
| randomized-nested-queries-with-inner-hits_default | 20.8 | 28.7 | 16.3 | 25.4 | 18 | 18.01 | ops/s | pass |
| randomized-nested-queries-with-inner-hits_default_big_size | 27.5 | 35.8 | 20.1 | 27.9 | 16 | 16 | ops/s | pass |

nested: pass 7, nodata 1

## nyc_taxis

- Store size: ryntar 20.65 GB, ES 26.47 GB
- Dataset size: ryntar 20.65 GB, ES 26.47 GB
- Segment count: ryntar 43 , ES 21 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index | 166 | 208 | 73.9 | 203 | 3.623e+05 | 3.758e+05 | docs/s | pass |
| default_no_target | 1.61 | 1.8 | 0.189 | 0.23 | 351.6 | 2279 | ops/s | pass |
| default | 7.46 | 9.3 | 1.04 | 1.33 | 3.03 | 3.03 | ops/s | pass |
| default_1k | 11.5 | 12.9 | 4.34 | 5.24 | 3.03 | 3.03 | ops/s | pass |
| range | 15.2 | 16.3 | 0.214 | 0.216 | 56.73 | 554 | ops/s | pass |
| distance_amount_agg | 1183 | 1197 | 1016 | 1023 | 0.83 | 0.96 | ops/s | pass |
| autohisto_agg | 65.8 | 68.2 | 40.3 | 40.5 | 14.2 | 21.79 | ops/s | pass |
| date_histogram_agg | 2.82 | 2.93 | 0.735 | 0.741 | 306.3 | 1070 | ops/s | pass |

nyc_taxis: pass 8

## pmc

- Store size: ryntar 14.95 GB, ES 19.59 GB
- Dataset size: ryntar 14.95 GB, ES 19.59 GB
- Segment count: ryntar 33 , ES 85 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| default | 5.72 | 7.06 | 1.5 | 1.65 | 19.97 | 20.02 | ops/s | pass |
| term | 4.35 | 5.37 | 1.91 | 2.54 | 20.01 | 20 | ops/s | pass |
| phrase | 3.65 | 4.26 | 1.99 | 2.13 | 20.01 | 20.01 | ops/s | pass |
| articles_monthly_agg_uncached | 8.93 | 10.7 | 2.7 | 2.89 | 19.98 | 20.02 | ops/s | pass |
| articles_monthly_agg_cached | 2.26 | 2.58 | 0.521 | 0.611 | 20.02 | 20.03 | ops/s | pass |
| scroll | 120 | 125 | 94 | 98.1 | 12.61 | 12.62 | pages/s | pass |

pmc: pass 6, nodata 1

## Summary

| track | pass | fail | not comparable | no data | missing |
|---|---|---|---|---|---|
| dense_vector | 7 | 1 | 0 | 3 | 0 |
| geonames | 29 | 0 | 0 | 1 | 0 |
| geopoint | 58 | 0 | 3 | 1 | 0 |
| http_logs | 30 | 0 | 1 | 0 | 0 |
| nested | 7 | 0 | 0 | 1 | 0 |
| nyc_taxis | 8 | 0 | 0 | 0 | 0 |
| pmc | 6 | 0 | 0 | 1 | 0 |
