
## dense_vector

- Store size: ryntar 1.84e-05 GB, ES 1.324 GB
- Dataset size: ryntar 1.84e-05 GB, ES 1.324 GB
- Segment count: ryntar 2 , ES 2 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 432 | 474 |  |  | | | | nodata |
| refresh-after-index | 631 |  | 35.9 |  | 1.58 | 27.31 | ops/s | pass |
| index-update-concurrent-with-searches | 212 | 263 |  |  | | | | nodata |
| knn-search-100-1000-concurrent-with-indexing | 1.84 | 3 |  |  | | | | nodata |
| refresh-after-update | 2.14 |  | 1.34 |  | 332.8 | 221.4 | ops/s | FAIL: throughput |
| knn-search-10-100_multiple_segments | 0.679 | 0.838 | 0.381 | 0.431 | 1019 | 2020 | ops/s | pass |
| knn-search-100-1000_multiple_segments | 0.926 | 1.15 | 0.795 | 0.915 | 925.5 | 1089 | ops/s | pass |
| force-merge | 160074 |  | 50018 |  | 0.01 | 0.02 | ops/s | pass |
| knn-search-10-100 | 0.451 | 0.513 | 0.271 | 0.304 | 1671 | 2477 | ops/s | pass |
| knn-search-100-1000 | 0.907 | 1.15 | 0.71 | 0.823 | 942.7 | 1210 | ops/s | pass |
| script-score-query | 31.4 | 32.8 | 23.2 | 23.6 | 29.5 | 42.74 | ops/s | pass |

dense_vector: pass 7, FAIL 1, nodata 3

## geonames

- Store size: ryntar 0.6737 GB, ES 2.77 GB
- Dataset size: ryntar 0.6737 GB, ES 2.77 GB
- Segment count: ryntar 99 , ES 41 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| index-stats | 1.87 | 2.14 | 1.08 | 1.24 | 90 | 90.06 | ops/s | pass |
| node-stats | 0.627 | 0.773 | 0.17 | 0.207 | 1004 | 3421 | ops/s | pass |
| default | 2.54 | 3.34 | 0.798 | 0.959 | 49.85 | 50.03 | ops/s | pass |
| term | 2.09 | 2.43 | 0.913 | 1.03 | 99.85 | 99.88 | ops/s | pass |
| phrase | 1.61 | 2.18 | 1.01 | 1.14 | 109.7 | 109.7 | ops/s | pass |
| country_agg_uncached | 61.6 | 63.6 | 23.8 | 27.9 | 3.01 | 3.01 | ops/s | pass |
| country_agg_cached | 1.53 | 1.75 | 0.499 | 0.636 | 99.66 | 99.93 | ops/s | pass |
| scroll | 113 | 115 | 82.1 | 84.8 | 20.07 | 20.07 | pages/s | pass |
| expression | 100 | 104 | 53.7 | 57.3 | 1.5 | 1.51 | ops/s | pass |
| painless_static | 128 | 133 | 55.2 | 58.1 | 1.1 | 1.1 | ops/s | pass |
| painless_dynamic | 128 | 134 | 52.5 | 57.1 | 1.4 | 1.41 | ops/s | pass |
| decay_geo_gauss_function_score | 113 | 120 | 71.9 | 78.5 | 1 | 1 | ops/s | pass |
| decay_geo_gauss_script_score | 125 | 132 | 106 | 110 | 1 | 1 | ops/s | pass |
| field_value_function_score | 48.9 | 53.5 | 38.2 | 43.9 | 1.51 | 1.51 | ops/s | pass |
| field_value_script_score | 71.6 | 78.1 | 47.4 | 53.1 | 1.5 | 1.51 | ops/s | pass |
| large_terms | 64 | 74.8 | 46 | 51.8 | 1.1 | 1.1 | ops/s | pass |
| large_filtered_terms | 63.7 | 75.4 | 51.5 | 59.7 | 1.1 | 1.1 | ops/s | pass |
| large_prohibited_terms | 63.6 | 72.9 | 47.6 | 53.9 | 1.1 | 1.1 | ops/s | pass |
| desc_sort_population | 4.66 | 5.5 | 1.86 | 2.09 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_can_match_shortcut | 5.12 | 6.06 | 2.48 | 2.87 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_population_no_can_match_shortcut | 4.6 | 5.33 | 2.69 | 2.87 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_population | 3.9 | 4.27 | 1.54 | 1.69 | 1.51 | 1.51 | ops/s | pass |
| asc_sort_with_after_population | 4.04 | 4.56 | 1.92 | 2.07 | 1.51 | 1.51 | ops/s | pass |
| desc_sort_geonameid | 12.5 | 13.5 | 1.29 | 1.58 | 6.02 | 6.02 | ops/s | pass |
| desc_sort_with_after_geonameid | 16.4 | 19 | 1.27 | 1.47 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_geonameid | 3.88 | 4.28 | 1.21 | 1.39 | 6.02 | 6.02 | ops/s | pass |
| asc_sort_with_after_geonameid | 5.55 | 6.25 | 1.26 | 1.42 | 6.02 | 6.02 | ops/s | pass |
| sort_country_code_can_match_shortcut | 8.71 | 12.6 | 2.44 | 2.59 | 1.51 | 1.51 | ops/s | pass |
| sort_country_code_no_can_match_shortcut | 8.32 | 11.7 | 2.46 | 2.58 | 1.51 | 1.51 | ops/s | pass |

geonames: pass 29, nodata 1

## geopoint

- Store size: ryntar 0.4473 GB, ES 3.124 GB
- Dataset size: ryntar 0.4473 GB, ES 3.124 GB
- Segment count: ryntar 80 , ES 53 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| polygon-intersects | 2.89 | 3.52 | 0.686 | 0.696 | 168.2 | 1143 | ops/s | pass |
| polygon-intersects-esql | 2.84 | 3.45 | 0.19 | 0.2 | 181.6 | 2482 | ops/s | pass |
| polygon-intersects-count-esql | 5.24 | 6.55 | 2.27 | 3 | 146.1 | 379.6 | ops/s | pass |
| polygon-contains | 0.335 | 0.428 | 0.24 | 0.251 | 1746 | 2670 | ops/s | pass |
| polygon-contains-esql | 0.964 | 1.04 | 0.126 | 0.13 | 768.3 | 3287 | ops/s | pass |
| polygon-contains-count-esql | 1.12 | 1.28 | 0.191 | 0.23 | 575.7 | 2679 | ops/s | pass |
| polygon-disjoint | 2.71 | 3.33 | 1.46 | 1.48 | 221.9 | 624 | ops/s | pass |
| polygon-disjoint-esql | 1.93 | 2.3 | 0.241 | 0.255 | 416.5 | 2243 | ops/s | pass |
| polygon-disjoint-count-esql | 6.78 | 7.2 | 2.29 | 2.99 | 132.1 | 382.9 | ops/s | pass |
| polygon-within | 2.74 | 3.15 | 0.681 | 0.691 | 317.4 | 1171 | ops/s | pass |
| polygon-within-esql | 2 | 2.36 | 0.19 | 0.204 | 460.6 | 2770 | ops/s | pass |
| polygon-within-count-esql | 4.93 | 5.37 | 2.28 | 3 | 191.7 | 388.2 | ops/s | pass |
| polygon-centroid | 21.5 | 22.9 | 19 | 19.4 | 40.24 | 49.9 | ops/s | pass |
| polygon-centroid-esql | 24.4 | 27.4 | 17.6 | 22.2 | 31.49 | 52.3 | ops/s | pass |
| centroid | 91.2 | 99.2 | 16.9 | 17.1 | 10.5 | 56.67 | ops/s | pass |
| centroid-esql | 95.6 | 98.7 | 54.5 | 57.4 | 10.13 | 18.12 | ops/s | pass |
| centroid-to_geopoint-esql | 96.7 | 99.8 | 52.9 | 56.2 | 10.05 | 18.19 | ops/s | pass |
| bbox-intersects | 7.99 | 9.09 | 0.5 | 0.512 | 104.4 | 1477 | ops/s | pass |
| bbox-intersects-esql | 0.451 | 0.68 | 0.133 | 0.139 | 817.3 | 3322 | ops/s | pass |
| distanceFilter | 4.44 | 5.17 | 0.655 | 0.663 | 191.5 | 1200 | ops/s | pass |
| distanceFilter-esql | 1.51 | 1.73 | 0.313 | 0.33 | 479.2 | 1946 | ops/s | pass |
| distanceFilterEQ | 1.5 | 2.21 | 0.431 | 0.44 | 458.6 | 1661 | ops/s | pass |
| distanceFilterEQ-esql | 3.84 | 4.33 | 0.414 | 0.487 | 227.6 | 1518 | ops/s | pass |
| distanceFilterGTE | 1.56 | 1.92 | 1.52 | 1.54 | 407.1 | 578.5 | ops/s | pass |
| distanceFilterGTE-esql | 1.32 | 1.38 | 0.343 | 0.368 | 617.1 | 1689 | ops/s | pass |
| distanceFilter10kGTE | 37.6 | 38 | 5.52 | 5.62 | 24.09 | 143.9 | ops/s | pass |
| distanceFilter10kGTE-esql | 15.9 | 16.1 | 0.866 | 0.928 | 55.57 | 467.9 | ops/s | pass |
| distanceFilterCount100 | 1.15 | 1.38 | 0.502 | 0.539 | 539.1 | 1203 | ops/s | pass |
| distanceFilterCount100-esql | 1.84 | 2.07 | 0.422 | 0.493 | 339.9 | 1530 | ops/s | pass |
| distanceFilterCount100x200 | 3.46 | 4.79 | 3.57 | 3.63 | 214.3 | 248.1 | ops/s | FAIL: p50 |
| distanceFilterCount100x200-esql | 2.84 | 3.31 | 1.31 | 1.6 | 248.7 | 566.4 | ops/s | pass |
| distanceFilterCount200 | 2.52 | 2.81 | 1.77 | 1.84 | 330.5 | 450.6 | ops/s | pass |
| distanceFilterCount200-esql | 1.87 | 2.04 | 1.28 | 1.49 | 378.4 | 622.4 | ops/s | pass |
| distanceFilterCount200x300 | 10.9 | 11.4 | 6.92 | 7.12 | 86.28 | 151.7 | ops/s | pass |
| distanceFilterCount200x300-alt | 6.46 | 7.82 | 5.75 | 5.87 | 116 | 164.7 | ops/s | pass |
| distanceFilterCount200x300-esql | 4.45 | 4.62 | 2.38 | 3.02 | 175.4 | 355.6 | ops/s | pass |
| distanceFilterCount200x300-esql-evals | 4.79 | 5.05 | 2.66 | 3.19 | 141.6 | 286.9 | ops/s | pass |
| distanceFilterCount300 | 5.7 | 6.14 | 2.56 | 2.63 | 161.2 | 328.5 | ops/s | pass |
| distanceFilterCount300-esql | 3.16 | 3.51 | 1.59 | 1.95 | 248.8 | 488.2 | ops/s | pass |
| distanceFilterCount300x400 | 18.9 | 20.7 | 7.93 | 8.36 | 50.82 | 118.1 | ops/s | pass |
| distanceFilterCount300x400-esql | 5.1 | 5.81 | 3.49 | 4.5 | 103.8 | 239.5 | ops/s | pass |
| distanceSort | 92.5 | 98 | 0.196 | 0.225 | 10.46 | 2343 | ops/s | pass |
| distanceSort-esql | 106 | 119 | 0.395 | 0.419 | 8.98 | 1334 | ops/s | pass |
| distanceSort-esql-partial | 13002 |  | 1.37 |  | 0.08 | 302.8 | ops/s | pass |
| distanceFilterSort | 10.7 | 10.9 | 0.672 | 0.709 | 87.48 | 1062 | ops/s | pass |
| distanceFilterSort-esql | 14 | 15.5 | 0.399 | 0.43 | 64.63 | 1351 | ops/s | pass |
| distanceFilterSort-esql-partial | 2057 |  | 0.652 |  | 0.48 | 455.3 | ops/s | pass |
| distanceRange | 403 | 432 | 93 | 93.7 | 2.37 | 10.44 | ops/s | pass |
| distanceFilterRange | 33.9 | 35.7 | 26.2 | 27.3 | 28.62 | 36.99 | ops/s | pass |
| geoGrid_geohash | 1.79 | 2.06 | 0.276 | 0.297 | 390.5 | 1627 | ops/s | pass |
| geoGrid_geohash-esql | 33.6 | 35.9 | 0.487 | 0.53 | 27.81 | 1157 | ops/s | pass |
| geoGrid_geotile | 1.14 | 1.26 | 0.324 | 0.351 | 586.4 | 1644 | ops/s | pass |
| geoGrid_geotile-esql | 33.7 | 34.8 | 0.595 | 0.659 | 29.26 | 989.8 | ops/s | pass |
| geoGrid_geohex | 7.16 | 8.03 | 3.05 | 3.08 | 66.75 | 290.7 | ops/s | pass |
| geoGrid_geohex-esql | 0.347 | 0.388 | 0.646 | 0.701 | | | | n/c (ES errors) |
| geoGrid_aggs_geohash | 1.76 | 1.95 | 1.15 | 1.17 | 407.4 | 724 | ops/s | pass |
| geoGrid_aggs_geohash-esql | 4.17 | 4.8 | 2.36 | 2.47 | 182.8 | 391.4 | ops/s | pass |
| geoGrid_aggs_geotile | 1.4 | 1.63 | 1.3 | 1.35 | 483.1 | 668.7 | ops/s | pass |
| geoGrid_aggs_geotile-esql | 2.61 | 2.82 | 2.48 | 2.58 | 265.4 | 369.2 | ops/s | pass |
| geoGrid_aggs_geohex | 0.163 | 0.178 | 5.06 | 5.22 | | | | n/c (ES errors) |
| geoGrid_aggs_geohex-esql | 0.337 | 0.364 | 96.3 | 97.3 | | | | n/c (ES errors) |

geopoint: pass 57, FAIL 1, n/c 3, nodata 1

## http_logs

- Store size: ryntar 3.177 GB, ES 17.42 GB
- Dataset size: ryntar 3.177 GB, ES 17.42 GB
- Segment count: ryntar 35 , ES 35 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append | 49.9 | 70.9 | 25.7 | 57.2 | 6.178e+05 | 8.577e+05 | docs/s | pass |
| default | 3.92 | 4.56 | 0.984 | 1.26 | 19.96 | 20.03 | ops/s | pass |
| term | 4.77 | 5.55 | 1.81 | 1.96 | 48.9 | 48.92 | ops/s | pass |
| terms_enum | 3.83 | 5.38 | 1.31 | 1.45 | 49.91 | 49.87 | ops/s | pass |
| range | 4.64 | 5.43 | 1.48 | 1.62 | 25.03 | 24.9 | ops/s | pass |
| 200s-in-range | 5.32 | 6.51 | 2.82 | 2.99 | 24.97 | 25 | ops/s | pass |
| 400s-in-range | 3.15 | 3.82 | 2.59 | 3.12 | 49.98 | 50.04 | ops/s | pass |
| hourly_agg | 858 | 877 | 11.8 | 13.3 | 0.2 | 0.2 | ops/s | pass |
| scroll | 96.2 | 103 | 85.8 | 87.7 | 25.1 | 25.11 | pages/s | pass |
| desc_sort_timestamp | 14 | 17 | 1.87 | 2.11 | 2.01 | 2.01 | ops/s | pass |
| asc_sort_timestamp | 7.07 | 8.45 | 1.67 | 1.91 | 2.71 | 2.71 | ops/s | pass |
| desc_sort_with_after_timestamp | 35.4 | 38.5 | 2.11 | 2.22 | 0.61 | 0.61 | ops/s | pass |
| asc_sort_with_after_timestamp | 16.8 | 18.4 | 1.99 | 2.07 | 0.51 | 0.51 | ops/s | pass |
| desc_sort_timestamp_can_match_shortcut | 13.2 | 16.9 | 1.93 | 2.16 | 2.01 | 2.01 | ops/s | pass |
| desc_sort_timestamp_no_can_match_shortcut | 29.5 | 31.5 | 1.9 | 2.15 | 2.01 | 2.01 | ops/s | pass |
| sort_size_desc | 2.05 | 2.24 | 0.247 | 0.269 | 340.2 | 477.3 | ops/s | pass |
| sort_size_asc | 1.3 | 1.48 | 0.229 | 0.27 | 617.5 | 2378 | ops/s | pass |
| sort_status_desc | 1.58 | 2.16 | 0.234 | 0.258 | 513.2 | 2384 | ops/s | pass |
| sort_status_asc | 1.24 | 1.44 | 0.228 | 0.268 | 627.8 | 2414 | ops/s | pass |
| sort_keyword_can_match_shortcut | 7.54 | 8.78 | 2.46 | 2.72 | 2.01 | 2.01 | ops/s | pass |
| sort_keyword_no_can_match_shortcut | 6.13 | 7.09 | 2.49 | 2.71 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_can_match_shortcut | 11.9 | 13.5 | 2.13 | 2.4 | 2.01 | 2.01 | ops/s | pass |
| sort_numeric_no_can_match_shortcut | 10.4 | 11.6 | 2.1 | 2.38 | 2.01 | 2.01 | ops/s | pass |
| desc-sort-timestamp-after-force-merge-1-seg | 63.5 | 69.5 | 1.71 | 1.87 | 1 | 1 | ops/s | pass |
| asc-sort-timestamp-after-force-merge-1-seg | 5.09 | 5.89 | 1.55 | 1.74 | 1.61 | 1.61 | ops/s | pass |
| desc-sort-with-after-timestamp-after-force-merge-1-seg | 62.8 | 66.8 | 1.45 | 1.52 | 0.71 | 0.71 | ops/s | pass |
| asc-sort-with-after-timestamp-after-force-merge-1-seg | 9.4 | 9.85 | 1.7 | 1.77 | 0.31 | 0.31 | ops/s | pass |
| sort-size-desc-after-force-merge-1-seg | 12.8 | 13.6 | 0.229 | 0.276 | 56.88 | 814.5 | ops/s | n/c (ES errors) |
| sort-size-asc-after-force-merge-1-seg | 0.939 | 1.03 | 0.186 | 0.208 | 819.2 | 2684 | ops/s | pass |
| sort-status-desc-after-force-merge-1-seg | 3.76 | 3.99 | 0.224 | 0.27 | 232.4 | 2244 | ops/s | pass |
| sort-status-asc-after-force-merge-1-seg | 0.868 | 1.25 | 0.191 | 0.225 | 896.5 | 2948 | ops/s | pass |

http_logs: pass 30, n/c 1

## nested

- Store size: ryntar 0.2741 GB, ES 3.279 GB
- Dataset size: ryntar 0.2741 GB, ES 3.279 GB
- Segment count: ryntar 26 , ES 14 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| randomized-nested-queries | 20.8 | 29.5 | 17.4 | 25.4 | 19.98 | 20 | ops/s | pass |
| randomized-term-queries | 3.12 | 3.86 | 1.47 | 2.05 | 25.01 | 25.02 | ops/s | pass |
| randomized-sorted-term-queries | 28.7 | 50.5 | 21.3 | 35.7 | 15.99 | 16.01 | ops/s | pass |
| match-all | 3.19 | 3.78 | 1.1 | 1.36 | 5 | 5 | ops/s | pass |
| nested-date-histo | 318 | 327 | 7.76 | 8.7 | 1 | 1 | ops/s | pass |
| randomized-nested-queries-with-inner-hits_default | 20.8 | 28.7 | 18.3 | 26.3 | 18 | 18.01 | ops/s | pass |
| randomized-nested-queries-with-inner-hits_default_big_size | 27.5 | 35.8 | 20.9 | 29.3 | 16 | 16 | ops/s | pass |

nested: pass 7, nodata 1

## nyc_taxis

- Store size: ryntar 4.255 GB, ES 26.47 GB
- Dataset size: ryntar 4.255 GB, ES 26.47 GB
- Segment count: ryntar 29 , ES 21 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index | 166 | 208 | 84.8 | 195 | 3.623e+05 | 3.841e+05 | docs/s | pass |
| default_no_target | 1.61 | 1.8 | 0.173 | 0.204 | 351.6 | 2783 | ops/s | pass |
| default | 7.46 | 9.3 | 1.13 | 1.47 | 3.03 | 3.03 | ops/s | pass |
| default_1k | 11.5 | 12.9 | 4.65 | 5.4 | 3.03 | 3.03 | ops/s | pass |
| range | 15.2 | 16.3 | 0.196 | 0.202 | 56.73 | 579 | ops/s | pass |
| distance_amount_agg | 1183 | 1197 | 1017 | 1019 | 0.83 | 0.96 | ops/s | pass |
| autohisto_agg | 65.8 | 68.2 | 40.3 | 40.5 | 14.2 | 22.13 | ops/s | pass |
| date_histogram_agg | 2.82 | 2.93 | 0.707 | 0.716 | 306.3 | 1118 | ops/s | pass |

nyc_taxis: pass 8

## pmc

- Store size: ryntar 0.01544 GB, ES 19.59 GB
- Dataset size: ryntar 0.01544 GB, ES 19.59 GB
- Segment count: ryntar 36 , ES 85 

| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |
|---|---|---|---|---|---|---|---|---|
| index-append |  |  |  |  | | | | nodata |
| default | 5.72 | 7.06 | 1.65 | 1.96 | 19.97 | 20.01 | ops/s | pass |
| term | 4.35 | 5.37 | 1.75 | 1.93 | 20.01 | 20.01 | ops/s | pass |
| phrase | 3.65 | 4.26 | 2.03 | 2.22 | 20.01 | 20.01 | ops/s | pass |
| articles_monthly_agg_uncached | 8.93 | 10.7 | 2.84 | 3.13 | 19.98 | 20.02 | ops/s | pass |
| articles_monthly_agg_cached | 2.26 | 2.58 | 0.545 | 0.624 | 20.02 | 20.03 | ops/s | pass |
| scroll | 120 | 125 | 97.5 | 99.2 | 12.61 | 12.62 | pages/s | pass |

pmc: pass 6, nodata 1

## Summary

| track | pass | fail | not comparable | no data | missing |
|---|---|---|---|---|---|
| dense_vector | 7 | 1 | 0 | 3 | 0 |
| geonames | 29 | 0 | 0 | 1 | 0 |
| geopoint | 57 | 1 | 3 | 1 | 0 |
| http_logs | 30 | 0 | 1 | 0 | 0 |
| nested | 7 | 0 | 0 | 1 | 0 |
| nyc_taxis | 8 | 0 | 0 | 0 | 0 |
| pmc | 6 | 0 | 0 | 1 | 0 |
