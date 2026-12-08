
## dense_vector

- Store size: ryntar 1.84e-05 GB, ES 1.324 GB
- Dataset size: ryntar 1.84e-05 GB, ES 1.324 GB
- Segment count: ryntar 2 , ES 2 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 432 | 474 |  |  | | | | nodata |
| refresh-after-index | 631 |  | 0.986 |  | 1.58 | 365.5 | ops/s | pass |
| index-update-concurrent-with-searches | 212 | 263 |  |  | | | | nodata |
| knn-search-100-1000-concurrent-with-indexing | 1.84 | 3 |  |  | | | | nodata |
| refresh-after-update | 2.14 |  | 1.4 |  | 332.8 | 194 | ops/s | FAIL: throughput |
| knn-search-10-100_multiple_segments | 0.679 | 0.838 | 0.441 | 0.507 | 1019 | 1804 | ops/s | pass |
| knn-search-100-1000_multiple_segments | 0.926 | 1.15 | 0.984 | 1.12 | 925.5 | 902.6 | ops/s | FAIL: p50, throughput |
| force-merge | 160074 |  | 50019 |  | 0.01 | 0.02 | ops/s | pass |
| knn-search-10-100 | 0.451 | 0.513 | 0.286 | 0.323 | 1671 | 2527 | ops/s | pass |
| knn-search-100-1000 | 0.907 | 1.15 | 0.833 | 0.975 | 942.7 | 1024 | ops/s | pass |
| script-score-query | 31.4 | 32.8 | 22.9 | 23.4 | 29.5 | 43.18 | ops/s | pass |

dense_vector: pass 6, FAIL 2, nodata 3

## geonames

- Store size: ryntar 0.6717 GB, ES 2.77 GB
- Dataset size: ryntar 0.6717 GB, ES 2.77 GB
- Segment count: ryntar 91 , ES 41 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| index-stats | 1.87 | 2.14 | 1.17 | 1.71 | 90 | 90.06 | ops/s | pass |
| node-stats | 0.627 | 0.773 | 0.173 | 0.216 | 1004 | 3414 | ops/s | pass |
| default | 2.54 | 3.34 | 1.07 | 1.46 | 49.85 | 50.03 | ops/s | pass |
| term | 2.09 | 2.43 | 0.968 | 1.14 | 99.85 | 99.88 | ops/s | pass |
| phrase | 1.61 | 2.18 | 1.08 | 1.71 | 109.7 | 109.6 | ops/s | pass |
| country_agg_uncached | 61.6 | 63.6 | 24.6 | 27.2 | 3.01 | 3.01 | ops/s | pass |
| country_agg_cached | 1.53 | 1.75 | 0.487 | 0.69 | 99.66 | 99.88 | ops/s | pass |
| scroll | 113 | 115 | 81.2 | 84.3 | 20.07 | 20.07 | pages/s | pass |
| expression | 100 | 104 | 55.6 | 58.6 | 1.5 | 1.51 | ops/s | pass |
| painless_static | 128 | 133 | 50.3 | 57.7 | 1.1 | 1.1 | ops/s | pass |
| painless_dynamic | 128 | 134 | 53.8 | 56.5 | 1.4 | 1.41 | ops/s | pass |
| decay_geo_gauss_function_score | 113 | 120 | 76.3 | 79.3 | 1 | 1 | ops/s | pass |
| decay_geo_gauss_script_score | 125 | 132 | 103 | 109 | 1 | 1 | ops/s | pass |
| field_value_function_score | 48.9 | 53.5 | 38.5 | 43 | 1.51 | 1.51 | ops/s | pass |
| field_value_script_score | 71.6 | 78.1 | 45.4 | 53.2 | 1.5 | 1.51 | ops/s | pass |
| large_terms | 64 | 74.8 | 44.8 | 50.3 | 1.1 | 1.1 | ops/s | pass |
| large_filtered_terms | 63.7 | 75.4 | 50.3 | 56.2 | 1.1 | 1.1 | ops/s | pass |
| large_prohibited_terms | 63.6 | 72.9 | 45 | 52.7 | 1.1 | 1.1 | ops/s | pass |
| desc_sort_population | 4.66 | 5.5 | 1.82 | 2.06 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_can_match_shortcut | 5.12 | 6.06 | 2.51 | 2.97 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_no_can_match_shortcut | 4.6 | 5.33 | 2.56 | 2.97 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_population | 3.9 | 4.27 | 1.54 | 1.67 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_with_after_population | 4.04 | 4.56 | 1.83 | 2.03 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_geonameid | 12.5 | 13.5 | 1.23 | 1.54 | 6.02 | 6.02 | ops/s | pass |
| desc_sort_with_after_geonameid | 16.4 | 19 | 1.27 | 1.49 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_geonameid | 3.88 | 4.28 | 1.19 | 1.38 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_with_after_geonameid | 5.55 | 6.25 | 1.28 | 1.54 | 6.02 | 6.02 | ops/s | pass |
| sort_country_code_can_match_shortcut | 8.71 | 12.6 | 2.55 | 2.81 | 1.51 | 1.51 | ops/s | pass |
| sort_country_code_no_can_match_shortcut | 8.32 | 11.7 | 2.68 | 2.84 | 1.51 | 1.51 | ops/s | pass |

geonames: pass 29, nodata 1

## geopoint

- Store size: ryntar 0.4473 GB, ES 3.124 GB
- Dataset size: ryntar 0.4473 GB, ES 3.124 GB
- Segment count: ryntar 75 , ES 53 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| polygon-intersects | 2.89 | 3.52 | 1.67 | 1.71 | 168.2 | 537.9 | ops/s | pass |
| polygon-intersects-esql | 2.84 | 3.45 | 0.192 | 0.204 | 181.6 | 2502 | ops/s | pass |
| polygon-intersects-count-esql | 5.24 | 6.55 | 2.27 | 2.65 | 146.1 | 395.1 | ops/s | pass |
| polygon-contains | 0.335 | 0.428 | 0.242 | 0.259 | 1746 | 2513 | ops/s | pass |
| polygon-contains-esql | 0.964 | 1.04 | 0.127 | 0.131 | 768.3 | 3323 | ops/s | pass |
| polygon-contains-count-esql | 1.12 | 1.28 | 0.192 | 0.233 | 575.7 | 2695 | ops/s | pass |
| polygon-disjoint | 2.71 | 3.33 | 1.47 | 1.49 | 221.9 | 612.9 | ops/s | pass |
| polygon-disjoint-esql | 1.93 | 2.3 | 0.254 | 0.268 | 416.5 | 1950 | ops/s | pass |
| polygon-disjoint-count-esql | 6.78 | 7.2 | 2.24 | 2.66 | 132.1 | 402.8 | ops/s | pass |
| polygon-within | 2.74 | 3.15 | 1.67 | 1.7 | 317.4 | 552.4 | ops/s | pass |
| polygon-within-esql | 2 | 2.36 | 0.187 | 0.198 | 460.6 | 2809 | ops/s | pass |
| polygon-within-count-esql | 4.93 | 5.37 | 2.24 | 2.66 | 191.7 | 391.1 | ops/s | pass |
| polygon-centroid | 21.5 | 22.9 | 19.3 | 19.7 | 40.24 | 49.64 | ops/s | pass |
| polygon-centroid-esql | 24.4 | 27.4 | 15.5 | 19.6 | 31.49 | 59.62 | ops/s | pass |
| centroid | 91.2 | 99.2 | 16.9 | 17 | 10.5 | 56.75 | ops/s | pass |
| centroid-esql | 95.6 | 98.7 | 43.3 | 47.2 | 10.13 | 21.95 | ops/s | pass |
| centroid-to_geopoint-esql | 96.7 | 99.8 | 46 | 48.9 | 10.05 | 20.99 | ops/s | pass |
| bbox-intersects | 7.99 | 9.09 | 1.65 | 1.68 | 104.4 | 539.2 | ops/s | pass |
| bbox-intersects-esql | 0.451 | 0.68 | 0.134 | 0.145 | 817.3 | 3230 | ops/s | pass |
| distanceFilter | 4.44 | 5.17 | 1.93 | 1.99 | 191.5 | 466.7 | ops/s | pass |
| distanceFilter-esql | 1.51 | 1.73 | 0.313 | 0.328 | 479.2 | 1922 | ops/s | pass |
| distanceFilterEQ | 1.5 | 2.21 | 0.417 | 0.429 | 458.6 | 1707 | ops/s | pass |
| distanceFilterEQ-esql | 3.84 | 4.33 | 0.387 | 0.438 | 227.6 | 1686 | ops/s | pass |
| distanceFilterGTE | 1.56 | 1.92 | 1.54 | 1.56 | 407.1 | 591.1 | ops/s | pass |
| distanceFilterGTE-esql | 1.32 | 1.38 | 0.34 | 0.363 | 617.1 | 1673 | ops/s | pass |
| distanceFilter10kGTE | 37.6 | 38 | 5.55 | 5.64 | 24.09 | 152.8 | ops/s | pass |
| distanceFilter10kGTE-esql | 15.9 | 16.1 | 0.848 | 0.872 | 55.57 | 581.7 | ops/s | pass |
| distanceFilterCount100 | 1.15 | 1.38 | 0.5 | 0.533 | 539.1 | 1197 | ops/s | pass |
| distanceFilterCount100-esql | 1.84 | 2.07 | 0.401 | 0.467 | 339.9 | 1551 | ops/s | pass |
| distanceFilterCount100x200 | 3.46 | 4.79 | 2.6 | 2.69 | 214.3 | 350.8 | ops/s | pass |
| distanceFilterCount100x200-esql | 2.84 | 3.31 | 1.29 | 1.47 | 248.7 | 577.3 | ops/s | pass |
| distanceFilterCount200 | 2.52 | 2.81 | 1.79 | 1.88 | 330.5 | 439.6 | ops/s | pass |
| distanceFilterCount200-esql | 1.87 | 2.04 | 1.2 | 1.35 | 378.4 | 662 | ops/s | pass |
| distanceFilterCount200x300 | 10.9 | 11.4 | 5.95 | 7.44 | 86.28 | 150.9 | ops/s | pass |
| distanceFilterCount200x300-alt | 6.46 | 7.82 | 5.97 | 6.31 | 116 | 161.7 | ops/s | pass |
| distanceFilterCount200x300-esql | 4.45 | 4.62 | 2.31 | 2.77 | 175.4 | 352.6 | ops/s | pass |
| distanceFilterCount200x300-esql-evals | 4.79 | 5.05 | 2.62 | 3.03 | 141.6 | 242.4 | ops/s | pass |
| distanceFilterCount300 | 5.7 | 6.14 | 2.58 | 2.66 | 161.2 | 330.5 | ops/s | pass |
| distanceFilterCount300-esql | 3.16 | 3.51 | 1.52 | 1.79 | 248.8 | 497.2 | ops/s | pass |
| distanceFilterCount300x400 | 18.9 | 20.7 | 7.94 | 8.49 | 50.82 | 116.2 | ops/s | pass |
| distanceFilterCount300x400-esql | 5.1 | 5.81 | 3.44 | 4.28 | 103.8 | 246.1 | ops/s | pass |
| distanceSort | 92.5 | 98 | 0.195 | 0.219 | 10.46 | 2471 | ops/s | pass |
| distanceSort-esql | 106 | 119 | 0.379 | 0.399 | 8.98 | 1358 | ops/s | pass |
| distanceSort-esql-partial | 13002 |  | 1.18 |  | 0.08 | 356.5 | ops/s | pass |
| distanceFilterSort | 10.7 | 10.9 | 1.95 | 1.99 | 87.48 | 416.8 | ops/s | pass |
| distanceFilterSort-esql | 14 | 15.5 | 0.39 | 0.418 | 64.63 | 1374 | ops/s | pass |
| distanceFilterSort-esql-partial | 2057 |  | 0.603 |  | 0.48 | 473.8 | ops/s | pass |
| distanceRange | 403 | 432 | 92.3 | 93.3 | 2.37 | 9.87 | ops/s | pass |
| distanceFilterRange | 33.9 | 35.7 | 26.2 | 26.9 | 28.62 | 37.12 | ops/s | pass |
| geoGrid_geohash | 1.79 | 2.06 | 1.03 | 1.05 | 390.5 | 721.5 | ops/s | pass |
| geoGrid_geohash-esql | 33.6 | 35.9 | 0.473 | 0.516 | 27.81 | 1186 | ops/s | pass |
| geoGrid_geotile | 1.14 | 1.26 | 0.95 | 0.977 | 586.4 | 851.9 | ops/s | pass |
| geoGrid_geotile-esql | 33.7 | 34.8 | 0.582 | 0.628 | 29.26 | 1116 | ops/s | pass |
| geoGrid_geohex | 7.16 | 8.03 | 3.12 | 3.17 | 66.75 | 293 | ops/s | pass |
| geoGrid_geohex-esql | 0.347 | 0.388 | 0.607 | 0.647 | | | | n/c (ES errors) |
| geoGrid_aggs_geohash | 1.76 | 1.95 | 1.14 | 1.17 | 407.4 | 745.4 | ops/s | pass |
| geoGrid_aggs_geohash-esql | 4.17 | 4.8 | 2.01 | 2.12 | 182.8 | 445.4 | ops/s | pass |
| geoGrid_aggs_geotile | 1.4 | 1.63 | 1.3 | 1.36 | 483.1 | 687.3 | ops/s | pass |
| geoGrid_aggs_geotile-esql | 2.61 | 2.82 | 2.08 | 2.23 | 265.4 | 434.3 | ops/s | pass |
| geoGrid_aggs_geohex | 0.163 | 0.178 | 5.06 | 5.17 | | | | n/c (ES errors) |
| geoGrid_aggs_geohex-esql | 0.337 | 0.364 | 96.8 | 97.5 | | | | n/c (ES errors) |

geopoint: pass 58, n/c 3, nodata 1

## http_logs

- Store size: ryntar 3.176 GB, ES 17.42 GB
- Dataset size: ryntar 3.176 GB, ES 17.42 GB
- Segment count: ryntar 35 , ES 35 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 49.9 | 70.9 | 25.8 | 58.6 | 6.178e+05 | 8.686e+05 | docs/s | pass |
| default | 3.92 | 4.56 | 1.13 | 1.4 | 19.96 | 20.03 | ops/s | pass |
| term | 4.77 | 5.55 | 1.91 | 2.12 | 48.9 | 49.02 | ops/s | pass |
| terms_enum | 3.83 | 5.38 | 1.35 | 1.47 | 49.91 | 49.85 | ops/s | pass |
| range | 4.64 | 5.43 | 1.72 | 2.41 | 25.03 | 24.94 | ops/s | pass |
| 200s-in-range | 5.32 | 6.51 | 2.89 | 3.26 | 24.97 | 25 | ops/s | pass |
| 400s-in-range | 3.15 | 3.82 | 2.59 | 2.98 | 49.98 | 50.02 | ops/s | pass |
| hourly_agg | 858 | 877 | 11.8 | 13.4 | 0.2 | 0.2 | ops/s | pass |
| scroll | 96.2 | 103 | 85.7 | 87.4 | 25.1 | 25.11 | pages/s | pass |
| desc_sort_timestamp | 14 | 17 | 1.87 | 2.09 | 2.01 | 2.01 | ops/s | pass |
| asc_sort_timestamp | 7.07 | 8.45 | 1.71 | 2 | 2.71 | 2.71 | ops/s | pass |
| desc_sort_with_after_timestamp | 35.4 | 38.5 | 2.11 | 2.32 | 0.61 | 0.61 | ops/s | pass |
| asc_sort_with_after_timestamp | 16.8 | 18.4 | 2 | 2.08 | 0.51 | 0.51 | ops/s | pass |
| desc_sort_timestamp_can_match_shortcut | 13.2 | 16.9 | 1.79 | 2.04 | 2.01 | 2.01 | ops/s | pass |
| desc_sort_timestamp_no_can_match_shortcut | 29.5 | 31.5 | 1.87 | 2.16 | 2.01 | 2.01 | ops/s | pass |
| sort_size_desc | 2.05 | 2.24 | 0.23 | 0.249 | 340.2 | 500 | ops/s | pass |
| sort_size_asc | 1.3 | 1.48 | 0.226 | 0.248 | 617.5 | 2470 | ops/s | pass |
| sort_status_desc | 1.58 | 2.16 | 0.224 | 0.247 | 513.2 | 2470 | ops/s | pass |
| sort_status_asc | 1.24 | 1.44 | 0.228 | 0.258 | 627.8 | 2495 | ops/s | pass |
| sort_keyword_can_match_shortcut | 7.54 | 8.78 | 1.78 | 2.03 | 2.01 | 2.01 | ops/s | pass |
| sort_keyword_no_can_match_shortcut | 6.13 | 7.09 | 1.75 | 2 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_can_match_shortcut | 11.9 | 13.5 | 2.13 | 2.41 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_no_can_match_shortcut | 10.4 | 11.6 | 2.17 | 2.47 | 2.01 | 2.01 | ops/s | pass |
| desc-sort-timestamp-after-force-merge-1-seg | 63.5 | 69.5 | 1.78 | 1.85 | 1 | 1 | ops/s | pass |
| asc-sort-timestamp-after-force-merge-1-seg | 5.09 | 5.89 | 1.51 | 1.75 | 1.61 | 1.61 | ops/s | pass |
| desc-sort-with-after-timestamp-after-force-merge-1-seg | 62.8 | 66.8 | 1.41 | 1.51 | 0.71 | 0.71 | ops/s | pass |
| asc-sort-with-after-timestamp-after-force-merge-1-seg | 9.4 | 9.85 | 1.72 | 1.77 | 0.31 | 0.31 | ops/s | pass |
| sort-size-desc-after-force-merge-1-seg | 12.8 | 13.6 | 0.22 | 0.267 | 56.88 | 813.7 | ops/s | n/c (ES errors) |
| sort-size-asc-after-force-merge-1-seg | 0.939 | 1.03 | 0.187 | 0.233 | 819.2 | 2698 | ops/s | pass |
| sort-status-desc-after-force-merge-1-seg | 3.76 | 3.99 | 0.22 | 0.271 | 232.4 | 2287 | ops/s | pass |
| sort-status-asc-after-force-merge-1-seg | 0.868 | 1.25 | 0.186 | 0.207 | 896.5 | 2730 | ops/s | pass |

http_logs: pass 30, n/c 1

## nested

- Store size: ryntar 0.2767 GB, ES 3.279 GB
- Dataset size: ryntar 0.2767 GB, ES 3.279 GB
- Segment count: ryntar 30 , ES 14 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| randomized-nested-queries | 20.8 | 29.5 | 15.9 | 26.4 | 19.98 | 20 | ops/s | pass |
| randomized-term-queries | 3.12 | 3.86 | 1.46 | 1.78 | 25.01 | 25.02 | ops/s | pass |
| randomized-sorted-term-queries | 28.7 | 50.5 | 18.9 | 33.6 | 15.99 | 16.01 | ops/s | pass |
| match-all | 3.19 | 3.78 | 1.09 | 1.38 | 5 | 5 | ops/s | pass |
| nested-date-histo | 318 | 327 | 8 | 10.5 | 1 | 1 | ops/s | pass |
| randomized-nested-queries-with-inner-hits_default | 20.8 | 28.7 | 16.9 | 26.6 | 18 | 18.01 | ops/s | pass |
| randomized-nested-queries-with-inner-hits_default_big_size | 27.5 | 35.8 | 19.1 | 28.1 | 16 | 16 | ops/s | pass |

nested: pass 7, nodata 1

## nyc_taxis

- Store size: ryntar 4.257 GB, ES 26.47 GB
- Dataset size: ryntar 4.257 GB, ES 26.47 GB
- Segment count: ryntar 29 , ES 21 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index | 166 | 208 | 82.1 | 195 | 3.623e+05 | 3.79e+05 | docs/s | pass |
| default_no_target | 1.61 | 1.8 | 0.188 | 0.233 | 351.6 | 2277 | ops/s | pass |
| default | 7.46 | 9.3 | 1.02 | 1.41 | 3.03 | 3.03 | ops/s | pass |
| default_1k | 11.5 | 12.9 | 4.18 | 4.92 | 3.03 | 3.03 | ops/s | pass |
| range | 15.2 | 16.3 | 0.268 | 0.282 | 56.73 | 567 | ops/s | pass |
| distance_amount_agg | 1183 | 1197 | 1001 | 1003 | 0.83 | 0.97 | ops/s | pass |
| autohisto_agg | 65.8 | 68.2 | 40.4 | 40.7 | 14.2 | 21.81 | ops/s | pass |
| date_histogram_agg | 2.82 | 2.93 | 0.689 | 0.698 | 306.3 | 1136 | ops/s | pass |

nyc_taxis: pass 8

## pmc

- Store size: ryntar 0.01544 GB, ES 19.59 GB
- Dataset size: ryntar 0.01544 GB, ES 19.59 GB
- Segment count: ryntar 34 , ES 85 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| default | 5.72 | 7.06 | 1.49 | 1.68 | 19.97 | 20.03 | ops/s | pass |
| term | 4.35 | 5.37 | 1.88 | 2.17 | 20.01 | 20.02 | ops/s | pass |
| phrase | 3.65 | 4.26 | 2 | 2.16 | 20.01 | 20.01 | ops/s | pass |
| articles_monthly_agg_uncached | 8.93 | 10.7 | 2.78 | 3.01 | 19.98 | 20.02 | ops/s | pass |
| articles_monthly_agg_cached | 2.26 | 2.58 | 0.564 | 0.686 | 20.02 | 20.03 | ops/s | pass |
| scroll | 120 | 125 | 90.2 | 98 | 12.61 | 12.61 | pages/s | pass |

pmc: pass 6, nodata 1

## Summary

| track | pass | fail | not comparable | no data | missing |
|---|---|---|---|---|---|
| dense_vector | 6 | 2 | 0 | 3 | 0 |
| geonames | 29 | 0 | 0 | 1 | 0 |
| geopoint | 58 | 0 | 3 | 1 | 0 |
| http_logs | 30 | 0 | 1 | 0 | 0 |
| nested | 7 | 0 | 0 | 1 | 0 |
| nyc_taxis | 8 | 0 | 0 | 0 | 0 |
| pmc | 6 | 0 | 0 | 1 | 0 |
