
## dense_vector

- Store size: ryntar 1.84e-05 GB, ES 1.324 GB
- Dataset size: ryntar 1.84e-05 GB, ES 1.324 GB
- Segment count: ryntar 2 , ES 2 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 432 | 474 |  |  | | | | nodata |
| refresh-after-index | 631 |  | 97.6 |  | 1.58 | 10.05 | ops/s | pass |
| index-update-concurrent-with-searches | 212 | 263 |  |  | | | | nodata |
| knn-search-100-1000-concurrent-with-indexing | 1.84 | 3 |  |  | | | | nodata |
| refresh-after-update | 2.14 |  | 1.49 |  | 332.8 | 268.1 | ops/s | FAIL: throughput |
| knn-search-10-100_multiple_segments | 0.679 | 0.838 | 0.44 | 0.504 | 1019 | 1554 | ops/s | pass |
| knn-search-100-1000_multiple_segments | 0.926 | 1.15 | 0.957 | 1.09 | 925.5 | 919.1 | ops/s | FAIL: p50 |
| force-merge | 160074 |  | 50016 |  | 0.01 | 0.02 | ops/s | pass |
| knn-search-10-100 | 0.451 | 0.513 | 0.294 | 0.325 | 1671 | 1112 | ops/s | FAIL: throughput |
| knn-search-100-1000 | 0.907 | 1.15 | 0.832 | 0.969 | 942.7 | 1042 | ops/s | pass |
| script-score-query | 31.4 | 32.8 | 22.8 | 23.3 | 29.5 | 43.14 | ops/s | pass |

dense_vector: pass 5, FAIL 3, nodata 3

## geonames

- Store size: ryntar 0.6699 GB, ES 2.77 GB
- Dataset size: ryntar 0.6699 GB, ES 2.77 GB
- Segment count: ryntar 94 , ES 41 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| index-stats | 1.87 | 2.14 | 1.14 | 1.65 | 90 | 90.05 | ops/s | pass |
| node-stats | 0.627 | 0.773 | 0.174 | 0.206 | 1004 | 3531 | ops/s | pass |
| default | 2.54 | 3.34 | 0.821 | 1.07 | 49.85 | 50.03 | ops/s | pass |
| term | 2.09 | 2.43 | 0.984 | 1.19 | 99.85 | 99.92 | ops/s | pass |
| phrase | 1.61 | 2.18 | 1.21 | 1.33 | 109.7 | 109.7 | ops/s | pass |
| country_agg_uncached | 61.6 | 63.6 | 22.1 | 26.6 | 3.01 | 3.01 | ops/s | pass |
| country_agg_cached | 1.53 | 1.75 | 0.459 | 0.567 | 99.66 | 99.88 | ops/s | pass |
| scroll | 113 | 115 | 75.1 | 83.8 | 20.07 | 20.07 | pages/s | pass |
| expression | 100 | 104 | 52.7 | 56 | 1.5 | 1.51 | ops/s | pass |
| painless_static | 128 | 133 | 53.5 | 58.1 | 1.1 | 1.1 | ops/s | pass |
| painless_dynamic | 128 | 134 | 51 | 56.5 | 1.4 | 1.41 | ops/s | pass |
| decay_geo_gauss_function_score | 113 | 120 | 75.6 | 78.5 | 1 | 1 | ops/s | pass |
| decay_geo_gauss_script_score | 125 | 132 | 107 | 112 | 1 | 1 | ops/s | pass |
| field_value_function_score | 48.9 | 53.5 | 37.5 | 43.7 | 1.51 | 1.51 | ops/s | pass |
| field_value_script_score | 71.6 | 78.1 | 46.6 | 53.8 | 1.5 | 1.51 | ops/s | pass |
| large_terms | 64 | 74.8 | 41.8 | 51.1 | 1.1 | 1.1 | ops/s | pass |
| large_filtered_terms | 63.7 | 75.4 | 51 | 57.7 | 1.1 | 1.1 | ops/s | pass |
| large_prohibited_terms | 63.6 | 72.9 | 43.1 | 51.9 | 1.1 | 1.1 | ops/s | pass |
| desc_sort_population | 4.66 | 5.5 | 1.68 | 1.96 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_can_match_shortcut | 5.12 | 6.06 | 2.38 | 2.83 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_no_can_match_shortcut | 4.6 | 5.33 | 2.32 | 2.77 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_population | 3.9 | 4.27 | 1.36 | 1.58 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_with_after_population | 4.04 | 4.56 | 1.62 | 1.91 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_geonameid | 12.5 | 13.5 | 1.12 | 1.28 | 6.02 | 6.02 | ops/s | pass |
| desc_sort_with_after_geonameid | 16.4 | 19 | 1.16 | 1.27 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_geonameid | 3.88 | 4.28 | 1.07 | 1.19 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_with_after_geonameid | 5.55 | 6.25 | 1.17 | 1.34 | 6.02 | 6.02 | ops/s | pass |
| sort_country_code_can_match_shortcut | 8.71 | 12.6 | 2.01 | 2.38 | 1.51 | 1.51 | ops/s | pass |
| sort_country_code_no_can_match_shortcut | 8.32 | 11.7 | 2.13 | 2.42 | 1.51 | 1.51 | ops/s | pass |

geonames: pass 29, nodata 1

## geopoint

- Store size: ryntar 0.4474 GB, ES 3.124 GB
- Dataset size: ryntar 0.4474 GB, ES 3.124 GB
- Segment count: ryntar 130 , ES 53 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| polygon-intersects | 2.89 | 3.52 | 0.708 | 0.727 | 168.2 | 1143 | ops/s | pass |
| polygon-intersects-esql | 2.84 | 3.45 | 0.177 | 0.188 | 181.6 | 2567 | ops/s | pass |
| polygon-intersects-count-esql | 5.24 | 6.55 | 3.05 | 4.31 | 146.1 | 287.7 | ops/s | pass |
| polygon-contains | 0.335 | 0.428 | 0.255 | 0.282 | 1746 | 2588 | ops/s | pass |
| polygon-contains-esql | 0.964 | 1.04 | 0.125 | 0.129 | 768.3 | 3306 | ops/s | pass |
| polygon-contains-count-esql | 1.12 | 1.28 | 0.194 | 0.23 | 575.7 | 2748 | ops/s | pass |
| polygon-disjoint | 2.71 | 3.33 | 1.49 | 1.52 | 221.9 | 611.2 | ops/s | pass |
| polygon-disjoint-esql | 1.93 | 2.3 | 0.217 | 0.227 | 416.5 | 2313 | ops/s | pass |
| polygon-disjoint-count-esql | 6.78 | 7.2 | 3.04 | 4.28 | 132.1 | 277.7 | ops/s | pass |
| polygon-within | 2.74 | 3.15 | 0.711 | 0.73 | 317.4 | 1117 | ops/s | pass |
| polygon-within-esql | 2 | 2.36 | 0.176 | 0.181 | 460.6 | 2704 | ops/s | pass |
| polygon-within-count-esql | 4.93 | 5.37 | 3.04 | 4.25 | 191.7 | 280.7 | ops/s | pass |
| polygon-centroid | 21.5 | 22.9 | 19.4 | 19.8 | 40.24 | 48.89 | ops/s | pass |
| polygon-centroid-esql | 24.4 | 27.4 | 24.3 | 28.7 | 31.49 | 38.82 | ops/s | FAIL: p90 |
| centroid | 91.2 | 99.2 | 16.9 | 17 | 10.5 | 55.68 | ops/s | pass |
| centroid-esql | 95.6 | 98.7 | 79.7 | 81.7 | 10.13 | 12.34 | ops/s | pass |
| centroid-to_geopoint-esql | 96.7 | 99.8 | 80.1 | 82.4 | 10.05 | 12.37 | ops/s | pass |
| bbox-intersects | 7.99 | 9.09 | 0.506 | 0.519 | 104.4 | 1377 | ops/s | pass |
| bbox-intersects-esql | 0.451 | 0.68 | 0.14 | 0.166 | 817.3 | 2863 | ops/s | pass |
| distanceFilter | 4.44 | 5.17 | 2.68 | 2.75 | 191.5 | 363.5 | ops/s | pass |
| distanceFilter-esql | 1.51 | 1.73 | 0.29 | 0.314 | 479.2 | 1857 | ops/s | pass |
| distanceFilterEQ | 1.5 | 2.21 | 0.535 | 0.552 | 458.6 | 1309 | ops/s | pass |
| distanceFilterEQ-esql | 3.84 | 4.33 | 0.488 | 0.576 | 227.6 | 1340 | ops/s | pass |
| distanceFilterGTE | 1.56 | 1.92 | 1.57 | 1.59 | 407.1 | 578.8 | ops/s | FAIL: p50 |
| distanceFilterGTE-esql | 1.32 | 1.38 | 0.306 | 0.328 | 617.1 | 2006 | ops/s | pass |
| distanceFilter10kGTE | 37.6 | 38 | 5.51 | 5.56 | 24.09 | 142.1 | ops/s | pass |
| distanceFilter10kGTE-esql | 15.9 | 16.1 | 0.816 | 0.823 | 55.57 | 584.7 | ops/s | pass |
| distanceFilterCount100 | 1.15 | 1.38 | 0.575 | 0.613 | 539.1 | 1069 | ops/s | pass |
| distanceFilterCount100-esql | 1.84 | 2.07 | 0.471 | 0.597 | 339.9 | 1207 | ops/s | pass |
| distanceFilterCount100x200 | 3.46 | 4.79 | 4.36 | 4.47 | 214.3 | 213.1 | ops/s | FAIL: p50 |
| distanceFilterCount100x200-esql | 2.84 | 3.31 | 1.54 | 2.17 | 248.7 | 475 | ops/s | pass |
| distanceFilterCount200 | 2.52 | 2.81 | 2.85 | 2.9 | 330.5 | 346.6 | ops/s | FAIL: p50, p90 |
| distanceFilterCount200-esql | 1.87 | 2.04 | 1.43 | 2.02 | 378.4 | 500.9 | ops/s | pass |
| distanceFilterCount200x300 | 10.9 | 11.4 | 5.29 | 5.4 | 86.28 | 172.1 | ops/s | pass |
| distanceFilterCount200x300-alt | 6.46 | 7.82 | 5.49 | 5.9 | 116 | 168.1 | ops/s | pass |
| distanceFilterCount200x300-esql | 4.45 | 4.62 | 2.93 | 4.15 | 175.4 | 271.3 | ops/s | pass |
| distanceFilterCount200x300-esql-evals | 4.79 | 5.05 | 3.01 | 4.58 | 141.6 | 215.8 | ops/s | pass |
| distanceFilterCount300 | 5.7 | 6.14 | 3 | 3.06 | 161.2 | 301.8 | ops/s | pass |
| distanceFilterCount300-esql | 3.16 | 3.51 | 1.85 | 2.63 | 248.8 | 396.8 | ops/s | pass |
| distanceFilterCount300x400 | 18.9 | 20.7 | 8.34 | 8.57 | 50.82 | 113.4 | ops/s | pass |
| distanceFilterCount300x400-esql | 5.1 | 5.81 | 4.36 | 6.16 | 103.8 | 188.8 | ops/s | FAIL: p90 |
| distanceSort | 92.5 | 98 | 0.209 | 0.246 | 10.46 | 2226 | ops/s | pass |
| distanceSort-esql | 106 | 119 | 0.489 | 0.524 | 8.98 | 1162 | ops/s | pass |
| distanceSort-esql-partial | 13002 |  | 1.7 |  | 0.08 | 230.1 | ops/s | pass |
| distanceFilterSort | 10.7 | 10.9 | 2.68 | 2.75 | 87.48 | 349.4 | ops/s | pass |
| distanceFilterSort-esql | 14 | 15.5 | 0.488 | 0.522 | 64.63 | 1126 | ops/s | pass |
| distanceFilterSort-esql-partial | 2057 |  | 0.833 |  | 0.48 | 391.7 | ops/s | pass |
| distanceRange | 403 | 432 | 92.4 | 93.4 | 2.37 | 10.52 | ops/s | pass |
| distanceFilterRange | 33.9 | 35.7 | 27.9 | 28.8 | 28.62 | 35.15 | ops/s | pass |
| geoGrid_geohash | 1.79 | 2.06 | 0.265 | 0.321 | 390.5 | 1603 | ops/s | pass |
| geoGrid_geohash-esql | 33.6 | 35.9 | 0.247 | 0.277 | 27.81 | 1852 | ops/s | pass |
| geoGrid_geotile | 1.14 | 1.26 | 0.644 | 0.676 | 586.4 | 1055 | ops/s | pass |
| geoGrid_geotile-esql | 33.7 | 34.8 | 0.213 | 0.233 | 29.26 | 2435 | ops/s | pass |
| geoGrid_geohex | 7.16 | 8.03 | 3.22 | 3.25 | 66.75 | 283.2 | ops/s | pass |
| geoGrid_geohex-esql | 0.347 | 0.388 | 0.512 | 0.534 | | | | n/c (ES errors) |
| geoGrid_aggs_geohash | 1.76 | 1.95 | 1.29 | 1.33 | 407.4 | 673.8 | ops/s | pass |
| geoGrid_aggs_geohash-esql | 4.17 | 4.8 | 2.69 | 2.79 | 182.8 | 347.6 | ops/s | pass |
| geoGrid_aggs_geotile | 1.4 | 1.63 | 1.45 | 1.5 | 483.1 | 638.2 | ops/s | FAIL: p50 |
| geoGrid_aggs_geotile-esql | 2.61 | 2.82 | 2.81 | 2.9 | 265.4 | 327.8 | ops/s | FAIL: p50, p90 |
| geoGrid_aggs_geohex | 0.163 | 0.178 | 5.19 | 5.24 | | | | n/c (ES errors) |
| geoGrid_aggs_geohex-esql | 0.337 | 0.364 | 102 | 103 | | | | n/c (ES errors) |

geopoint: pass 51, FAIL 7, n/c 3, nodata 1

## http_logs

- Store size: ryntar 3.176 GB, ES 17.42 GB
- Dataset size: ryntar 3.176 GB, ES 17.42 GB
- Segment count: ryntar 35 , ES 35 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 49.9 | 70.9 | 26 | 62.3 | 6.178e+05 | 8.61e+05 | docs/s | pass |
| default | 3.92 | 4.56 | 0.987 | 1.23 | 19.96 | 20.02 | ops/s | pass |
| term | 4.77 | 5.55 | 2.54 | 2.66 | 48.9 | 48.9 | ops/s | pass |
| terms_enum | 3.83 | 5.38 | 1.32 | 2.58 | 49.91 | 49.89 | ops/s | pass |
| range | 4.64 | 5.43 | 1.9 | 1.99 | 25.03 | 24.93 | ops/s | pass |
| 200s-in-range | 5.32 | 6.51 | 3.06 | 3.31 | 24.97 | 25 | ops/s | pass |
| 400s-in-range | 3.15 | 3.82 | 2.78 | 2.89 | 49.98 | 50.04 | ops/s | pass |
| hourly_agg | 858 | 877 | 11.6 | 12.8 | 0.2 | 0.2 | ops/s | pass |
| scroll | 96.2 | 103 | 86.9 | 88.6 | 25.1 | 25.11 | pages/s | pass |
| desc_sort_timestamp | 14 | 17 | 1.67 | 2.01 | 2.01 | 2.01 | ops/s | pass |
| asc_sort_timestamp | 7.07 | 8.45 | 1.47 | 1.83 | 2.71 | 2.71 | ops/s | pass |
| desc_sort_with_after_timestamp | 35.4 | 38.5 | 2.02 | 2.17 | 0.61 | 0.61 | ops/s | pass |
| asc_sort_with_after_timestamp | 16.8 | 18.4 | 1.99 | 2.07 | 0.51 | 0.51 | ops/s | pass |
| desc_sort_timestamp_can_match_shortcut | 13.2 | 16.9 | 1.73 | 2.13 | 2.01 | 2.01 | ops/s | pass |
| desc_sort_timestamp_no_can_match_shortcut | 29.5 | 31.5 | 1.71 | 2.1 | 2.01 | 2.01 | ops/s | pass |
| sort_size_desc | 2.05 | 2.24 | 0.268 | 0.302 | 340.2 | 519.5 | ops/s | pass |
| sort_size_asc | 1.3 | 1.48 | 0.262 | 0.305 | 617.5 | 2497 | ops/s | pass |
| sort_status_desc | 1.58 | 2.16 | 0.268 | 0.31 | 513.2 | 2216 | ops/s | pass |
| sort_status_asc | 1.24 | 1.44 | 0.248 | 0.29 | 627.8 | 2379 | ops/s | pass |
| sort_keyword_can_match_shortcut | 7.54 | 8.78 | 2.08 | 2.46 | 2.01 | 2.01 | ops/s | pass |
| sort_keyword_no_can_match_shortcut | 6.13 | 7.09 | 2.23 | 2.61 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_can_match_shortcut | 11.9 | 13.5 | 1.93 | 2.33 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_no_can_match_shortcut | 10.4 | 11.6 | 1.99 | 2.3 | 2.01 | 2.01 | ops/s | pass |
| desc-sort-timestamp-after-force-merge-1-seg | 63.5 | 69.5 | 1.6 | 1.8 | 1 | 1 | ops/s | pass |
| asc-sort-timestamp-after-force-merge-1-seg | 5.09 | 5.89 | 1.44 | 1.71 | 1.61 | 1.61 | ops/s | pass |
| desc-sort-with-after-timestamp-after-force-merge-1-seg | 62.8 | 66.8 | 1.45 | 1.62 | 0.71 | 0.71 | ops/s | pass |
| asc-sort-with-after-timestamp-after-force-merge-1-seg | 9.4 | 9.85 | 1.7 | 1.78 | 0.31 | 0.31 | ops/s | pass |
| sort-size-desc-after-force-merge-1-seg | 12.8 | 13.6 | 0.228 | 0.258 | 56.88 | 804.9 | ops/s | n/c (ES errors) |
| sort-size-asc-after-force-merge-1-seg | 0.939 | 1.03 | 0.226 | 0.27 | 819.2 | 2494 | ops/s | pass |
| sort-status-desc-after-force-merge-1-seg | 3.76 | 3.99 | 0.229 | 0.269 | 232.4 | 2242 | ops/s | pass |
| sort-status-asc-after-force-merge-1-seg | 0.868 | 1.25 | 0.225 | 0.26 | 896.5 | 2553 | ops/s | pass |

http_logs: pass 30, n/c 1

## nested

- Store size: ryntar 0.2746 GB, ES 3.279 GB
- Dataset size: ryntar 0.2746 GB, ES 3.279 GB
- Segment count: ryntar 20 , ES 14 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| randomized-nested-queries | 20.8 | 29.5 | 14.6 | 24.5 | 19.98 | 19.99 | ops/s | pass |
| randomized-term-queries | 3.12 | 3.86 | 1.32 | 1.63 | 25.01 | 25.02 | ops/s | pass |
| randomized-sorted-term-queries | 28.7 | 50.5 | 19.3 | 32.1 | 15.99 | 16.01 | ops/s | pass |
| match-all | 3.19 | 3.78 | 1.01 | 1.27 | 5 | 5 | ops/s | pass |
| nested-date-histo | 318 | 327 | 6.12 | 7.23 | 1 | 1 | ops/s | pass |
| randomized-nested-queries-with-inner-hits_default | 20.8 | 28.7 | 14.7 | 24.6 | 18 | 18.01 | ops/s | pass |
| randomized-nested-queries-with-inner-hits_default_big_size | 27.5 | 35.8 | 17.6 | 26.8 | 16 | 16.01 | ops/s | pass |

nested: pass 7, nodata 1

## nyc_taxis

- Store size: ryntar 4.259 GB, ES 26.47 GB
- Dataset size: ryntar 4.259 GB, ES 26.47 GB
- Segment count: ryntar 43 , ES 21 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index | 166 | 208 | 83.4 | 238 | 3.623e+05 | 3.629e+05 | docs/s | FAIL: p90 |
| default_no_target | 1.61 | 1.8 | 0.175 | 0.214 | 351.6 | 2477 | ops/s | pass |
| default | 7.46 | 9.3 | 1 | 1.29 | 3.03 | 3.03 | ops/s | pass |
| default_1k | 11.5 | 12.9 | 4.27 | 4.87 | 3.03 | 3.03 | ops/s | pass |
| range | 15.2 | 16.3 | 0.299 | 0.308 | 56.73 | 692.7 | ops/s | pass |
| distance_amount_agg | 1183 | 1197 | 1022 | 1024 | 0.83 | 0.96 | ops/s | pass |
| autohisto_agg | 65.8 | 68.2 | 41 | 41.3 | 14.2 | 21.25 | ops/s | pass |
| date_histogram_agg | 2.82 | 2.93 | 0.721 | 0.73 | 306.3 | 1126 | ops/s | pass |

nyc_taxis: pass 7, FAIL 1

## pmc

- Store size: ryntar 0.01538 GB, ES 19.59 GB
- Dataset size: ryntar 0.01538 GB, ES 19.59 GB
- Segment count: ryntar 29 , ES 85 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| default | 5.72 | 7.06 | 1.37 | 1.59 | 19.97 | 20.02 | ops/s | pass |
| term | 4.35 | 5.37 | 1.99 | 2.57 | 20.01 | 20.01 | ops/s | pass |
| phrase | 3.65 | 4.26 | 2.07 | 2.32 | 20.01 | 20.01 | ops/s | pass |
| articles_monthly_agg_uncached | 8.93 | 10.7 | 2.81 | 3.35 | 19.98 | 20.02 | ops/s | pass |
| articles_monthly_agg_cached | 2.26 | 2.58 | 0.5 | 0.608 | 20.02 | 20.03 | ops/s | pass |
| scroll | 120 | 125 | 96.4 | 98.4 | 12.61 | 12.61 | pages/s | pass |

pmc: pass 6, nodata 1

## Summary

| track | pass | fail | not comparable | no data | missing |
|---|---|---|---|---|---|
| dense_vector | 5 | 3 | 0 | 3 | 0 |
| geonames | 29 | 0 | 0 | 1 | 0 |
| geopoint | 51 | 7 | 3 | 1 | 0 |
| http_logs | 30 | 0 | 1 | 0 | 0 |
| nested | 7 | 0 | 0 | 1 | 0 |
| nyc_taxis | 7 | 1 | 0 | 0 | 0 |
| pmc | 6 | 0 | 0 | 1 | 0 |
