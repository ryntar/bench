# ryntar against Elasticsearch

```
Linux ryntar-servertest 7.0.0-48-generic #48-Ubuntu SMP PREEMPT_DYNAMIC Wed Dec  2 13:12:37 UTC 2026 x86_64 GNU/Linux
Architecture:                            x86_64
CPU op-mode(s):                          32-bit, 64-bit
Address sizes:                           40 bits physical, 48 bits virtual
Byte Order:                              Little Endian
CPU(s):                                  16
On-line CPU(s) list:                     0-15
Vendor ID:                               AuthenticAMD
Model name:                              AMD EPYC-Milan Processor
CPU family:                              25
Model:                                   1
Thread(s) per core:                      2
Core(s) per socket:                      8
Socket(s):                               1
Stepping:                                1
BogoMIPS:                                4393.88
Flags:                                   fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush mmx fxsr sse sse2 ht syscall nx mmxext fxsr_opt pdpe1gb rdtscp lm rep_good nopl xtopology cpuid extd_apicid tsc_known_freq pni pclmulqdq ssse3 fma cx16 pcid sse4_1 sse4_2 x2apic movbe popcnt aes xsave avx f16c rdrand hypervisor lahf_lm cmp_legacy cr8_legacy abm sse4a misalignsse 3dnowprefetch osvw topoext perfctr_core ssbd ibrs ibpb stibp vmmcall fsgsbase bmi1 avx2 smep bmi2 invpcid rdseed adx smap clflushopt clwb sha_ni xsaveopt xsavec xgetbv1 xsaves clzero xsaveerptr wbnoinvd arat umip pku ospke rdpid
Hypervisor vendor:                       KVM
Virtualization type:                     full
L1d cache:                               256 KiB (8 instances)
L1i cache:                               256 KiB (8 instances)
L2 cache:                                4 MiB (8 instances)
L3 cache:                                32 MiB (1 instance)
NUMA node(s):                            1
NUMA node0 CPU(s):                       0-15
Vulnerability Gather data sampling:      Not affected
Vulnerability Ghostwrite:                Not affected
Vulnerability Indirect target selection: Not affected
Vulnerability Itlb multihit:             Not affected
Vulnerability L1tf:                      Not affected
Vulnerability Mds:                       Not affected
Vulnerability Meltdown:                  Not affected
Vulnerability Mmio stale data:           Not affected
Vulnerability Old microcode:             Not affected
Vulnerability Reg file data sampling:    Not affected
Vulnerability Retbleed:                  Not affected
Vulnerability Spec rstack overflow:      Vulnerable: Safe RET, no microcode
Vulnerability Spec store bypass:         Mitigation; Speculative Store Bypass disabled via prctl
Vulnerability Spectre v1:                Mitigation; usercopy/swapgs barriers and __user pointer sanitization
Vulnerability Spectre v2:                Mitigation; Retpolines; IBPB conditional; IBRS_FW; STIBP conditional; RSB filling; PBRSB-eIBRS Not affected; BHI Not affected
Vulnerability Srbds:                     Not affected
Vulnerability Tsa:                       Vulnerable: No microcode
Vulnerability Tsx async abort:           Not affected
Vulnerability Vmscape:                   Not affected
               total        used        free      shared  buff/cache   available
Mem:              61          17          12           0          31          43
Swap:              0           0           0
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1       338G   58G  267G  18% /
[ryntar/ryntar:develop-3d0835e] sha256:7a0c4fe6ada4abf5f59ecc8586d35bc40af0f6dc36c78170e6d929522ba8db0c
[docker.elastic.co/elasticsearch/elasticsearch:9.5.7] sha256:8aa3b18f6a26880f4c2fa1ffb37a48213e201b0b6a1a47412c66b1f5d533de91
ROWS=10000000
SRV_CPUS=0-11
CLI_CPUS=12-15
ROUNDS=4
MEM=30g
SECONDS_EACH=60
RATES=100 400 1000 2000
```

## Text search, top 10, one client

Mean over the queries of the median of each round, ms; in brackets the lowest and the highest round.

| Queries | n | ryntar | Elasticsearch | ratio |
|---|---|---|---|---|
| all | 962 | 1.21 (1.21 to 1.27) | 2.18 (2.08 to 2.2) | 1.8 |
| term | 1 | 0.318 (0.307 to 0.329) | 3.09 (3.02 to 3.34) | 9.72 |
| intersection | 300 | 0.672 (0.658 to 0.699) | 1.38 (1.32 to 1.38) | 2.05 |
| phrase | 300 | 1.46 (1.46 to 1.53) | 3.17 (3.06 to 3.2) | 2.17 |
| union | 301 | 1.28 (1.28 to 1.34) | 1.6 (1.54 to 1.63) | 1.25 |
| two-phase-critic | 1 | 12.8 (11.2 to 14.4) | 101 (91 to 107) | 7.89 |
| intersection_union | 40 | 2.81 (2.7 to 2.97) | 3.11 (2.75 to 3.36) | 1.11 |
| negated | 19 | 0.824 (0.808 to 0.833) | 0.916 (0.898 to 0.94) | 1.11 |

Different answers: 0 []. Failed: ryntar [], Elasticsearch [].

## ClickBench, one client

Mean over the queries of the median of each round, ms; in brackets the lowest and the highest round.

| Queries | n | ryntar | Elasticsearch | ratio |
|---|---|---|---|---|
| query 1 | 1 | 0.167 (0.161 to 0.174) | 0.496 (0.477 to 0.551) | 2.98 |
| query 2 | 1 | 1.77 (1.71 to 1.8) | 1.01 (0.887 to 1.08) | 0.57 |
| query 3 | 1 | 1.72 (1.7 to 1.82) | 348 (343 to 350) | 202 |
| query 4 | 1 | 79.5 (75.4 to 81.2) | 149 (144 to 158) | 1.88 |
| query 5 | 1 | 1.65e+03 (1.42e+03 to 1.75e+03) | 1.57e+03 (1.4e+03 to 1.63e+03) | 0.949 |
| query 6 | 1 | 1.9e+03 (1.68e+03 to 1.91e+03) | 1.37e+04 (1.33e+04 to 1.37e+04) | 7.17 |
| query 7 | 1 | 60.9 (59.9 to 63.2) | 181 (179 to 185) | 2.97 |
| query 8 | 1 | 5.95 (5.59 to 6.32) | 9.49 (9.3 to 9.7) | 1.6 |
| query 9 | 1 | 6.14e+03 (5.7e+03 to 6.2e+03) | 1.91e+03 (1.64e+03 to 1.99e+03) | 0.311 |
| query 10 | 1 | 1.25e+03 (1.12e+03 to 1.26e+03) | 1.42e+03 (1.39e+03 to 1.5e+03) | 1.14 |
| query 11 | 1 | 222 (201 to 224) | 136 (131 to 146) | 0.614 |
| query 12 | 1 | 301 (272 to 303) | 161 (160 to 171) | 0.536 |
| query 13 | 1 | 29 (27.4 to 29.6) | 48.4 (46.8 to 51.2) | 1.67 |
| query 14 | 1 | 9.73e+03 (9.19e+03 to 9.75e+03) | 1.26e+04 (1.24e+04 to 1.29e+04) | 1.3 |
| query 15 | 1 | 43.7 (42.2 to 44.1) | 70.3 (69.3 to 73.9) | 1.61 |
| query 16 | 1 | 98.2 (98 to 98.8) | 302 (282 to 310) | 3.07 |
| query 17 | 1 | 101 (97.7 to 102) | 360 (356 to 377) | 3.58 |
| query 18 | 1 | 95.5 (92.9 to 97.7) | 345 (335 to 356) | 3.61 |
| query 19 | 1 | 463 (452 to 473) | 1.32e+03 (1.3e+03 to 1.34e+03) | 2.86 |
| query 20 | 1 | 0.554 (0.543 to 0.56) | 0.579 (0.486 to 0.655) | 1.04 |
| query 21 | 1 | 25.2 (23.8 to 25.6) | 1.47 (1.42 to 1.67) | 0.0583 |
| query 22 | 1 | 26.9 (25.6 to 27) | 8.52 (8.42 to 8.63) | 0.317 |
| query 23 | 1 | 55.4 (52.7 to 56.4) | 15.3 (14.9 to 16) | 0.276 |
| query 24 | 1 | 26.8 (25.6 to 27.4) | 5.22 (4.6 to 6.06) | 0.195 |
| query 25 | 1 | 0.359 (0.352 to 0.393) | 3.61 (2.98 to 4.35) | 10 |
| query 26 | 1 | 181 (178 to 185) | 83.4 (82.4 to 97.2) | 0.461 |
| query 27 | 1 | 0.378 (0.361 to 0.398) | 3.06 (2.35 to 3.58) | 8.09 |
| query 28 | 1 | 2.07e+03 (1.72e+03 to 2.08e+03) | 3.12e+04 (3.06e+04 to 3.17e+04) | 15.1 |
| query 30 | 1 | 5.11e+04 (4.92e+04 to 5.15e+04) | 6.45e+04 (6.26e+04 to 6.53e+04) | 1.26 |
| query 31 | 1 | 80.3 (78.4 to 81.3) | 81 (78.2 to 82) | 1.01 |
| query 32 | 1 | 76.5 (76 to 76.8) | 91.6 (89.7 to 95.4) | 1.2 |
| query 33 | 1 | 194 (194 to 197) | 469 (456 to 472) | 2.41 |
| query 34 | 1 | 78 (76.8 to 80.2) | 267 (258 to 286) | 3.43 |
| query 35 | 1 | 77.3 (73.9 to 78.3) | 273 (256 to 283) | 3.53 |
| query 36 | 1 | 1.26e+03 (1.25e+03 to 1.28e+03) | 2.26e+03 (2.23e+03 to 2.3e+03) | 1.79 |
| query 37 | 1 | 15.1 (14.9 to 15.5) | 23.8 (22.7 to 24.8) | 1.58 |
| query 38 | 1 | 15.7 (15.5 to 15.8) | 29.3 (27.9 to 30.5) | 1.86 |
| query 39 | 1 | 4.23 (4.03 to 4.57) | 7.83 (7.72 to 8.08) | 1.85 |
| query 40 | 1 | 746 (582 to 786) | 3.72e+03 (3.61e+03 to 3.86e+03) | 4.99 |
| query 41 | 1 | 7.5 (7.23 to 7.76) | 9.53 (8.59 to 10.5) | 1.27 |
| query 42 | 1 | 9.67 (9.55 to 10.1) | 8.56 (7.99 to 9.03) | 0.885 |
| query 43 | 1 | 30.3 (29.9 to 30.5) | 89.6 (86.7 to 91) | 2.96 |

Different answers: 2 ['22', '23']. Failed: ryntar [], Elasticsearch [].

## Text search at a fixed rate

Median of the rounds, ms from the moment a query was due; in brackets the highest round.

| Queries a second | server | p50 | p99 | p99.9 | errors |
|---|---|---|---|---|---|
| 100 | ryntar | 1.4 (1.44) | 10.2 (10.5) | 49 (74.6) | 0 |
| 100 | Elasticsearch | 2.24 (2.26) | 13.8 (14.1) | 111 (118) | 0 |
| 400 | ryntar | 1.21 (1.22) | 10.2 (10.5) | 48.5 (75.1) | 0 |
| 400 | Elasticsearch | 1.62 (1.69) | 13 (13.7) | 112 (124) | 0 |
| 1000 | ryntar | 1.15 (1.17) | 10.3 (10.7) | 30.2 (75.3) | 0 |
| 1000 | Elasticsearch | 1.52 (1.56) | 14.6 (15.6) | 124 (136) | 0 |
| 2000 | ryntar | 1.14 (1.15) | 10.7 (10.9) | 53.3 (77.6) | 0 |
| 2000 | Elasticsearch | 1.58 (1.65) | 20.8 (22) | 174 (192) | 0 |

## Loading

| Server | Index | documents | load, s | merge, s | size, GB |
|---|---|---|---|---|---|
| ryntar | wiki | 5032104 | 96 | 81 | 5.95 |
| ryntar | hits | 10000000 | 189 | 140 | 4.56 |
| Elasticsearch | wiki | 5032104 | 105 | 206 | 3.95 |
| Elasticsearch | hits | 10000000 | 168 | 255 | 7.76 |
