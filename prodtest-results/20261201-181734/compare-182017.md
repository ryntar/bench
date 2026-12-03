# Сравнение с эталоном

Сервер: `http://localhost:30920` (client=raw), 2026-12-01T18:20:17+06:00

**Совпало: 461 из 498 (92.6%)**. Суммарное время: эталон 4377 мс, текущий 56619 мс.

## Расхождения

### ml_en_icu

Файл: `queries/358_ml_en_icu.json`, различий: 20

```diff
$.hits.hits[0]._score:
  - golden: 4.585451
  + actual: 4.6119003
$.hits.hits[0].sort[0]:
  - golden: 4.585451
  + actual: 4.6119003
$.hits.hits[1]._score:
  - golden: 4.4345765
  + actual: 4.4564695
$.hits.hits[1].sort[0]:
  - golden: 4.4345765
  + actual: 4.4564695
$.hits.hits[2]._score:
  - golden: 3.9215422
  + actual: 3.9501429
$.hits.hits[2].sort[0]:
  - golden: 3.9215422
  + actual: 3.9501429
$.hits.hits[3]._score:
  - golden: 3.7994032
  + actual: 3.8327186
$.hits.hits[3].sort[0]:
  - golden: 3.7994032
  + actual: 3.8327186
$.hits.hits[4]._score:
  - golden: 3.7994032
  + actual: 3.8327186
$.hits.hits[4].sort[0]:
  - golden: 3.7994032
  + actual: 3.8327186
$.hits.hits[5]._score:
  - golden: 3.7994032
  + actual: 3.8327186
$.hits.hits[5].sort[0]:
  - golden: 3.7994032
  + actual: 3.8327186
$.hits.hits[6]._score:
  - golden: 3.7071056
  + actual: 3.7378056
$.hits.hits[6].sort[0]:
  - golden: 3.7071056
  + actual: 3.7378056
$.hits.hits[7]._score:
  - golden: 3.6584783
  + actual: 3.692736
$.hits.hits[7].sort[0]:
  - golden: 3.6584783
  + actual: 3.692736
$.hits.hits[8]._score:
  - golden: 3.514904
  + actual: 3.5471318
$.hits.hits[8].sort[0]:
  - golden: 3.514904
  + actual: 3.5471318
$.hits.hits[9]._score:
  - golden: 3.514904
  + actual: 3.5471318
$.hits.hits[9].sort[0]:
  - golden: 3.514904
  + actual: 3.5471318
```

### ml_zh_match_0

Файл: `queries/368_ml_zh_match_0.json`, различий: 59

```diff
$.hits.hits[0]._score:
  - golden: 2.8746386
  + actual: 5.6188674
$.hits.hits[0].highlight.desc_zh[0]:
  - golden: "疫苗 \u003cem\u003e结果\u003c/em\u003e \u003cem\u003e结果\u003c/em\u003e \u003cem\u003e结果\u003c/em\u003e"
  + actual: "疫苗 \u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e \u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e \u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e"
$.hits.hits[0].sort[0]:
  - golden: 2.8746386
  + actual: 5.6188674
$.hits.hits[1]._score:
  - golden: 2.8746386
  + actual: 5.6188674
$.hits.hits[1].highlight.desc_zh[0]:
  - golden: "\u003cem\u003e结果\u003c/em\u003e 服务 \u003cem\u003e结果\u003c/em\u003e \u003cem\u003e结果\u003c/em\u003e"
  + actual: "\u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e 服务 \u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e \u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e"
$.hits.hits[1].sort[0]:
  - golden: 2.8746386
  + actual: 5.6188674
$.hits.hits[2]._score:
  - golden: 2.8746386
  + actual: 5.6188674
$.hits.hits[2].highlight.desc_zh[0]:
  - golden: "\u003cem\u003e结果\u003c/em\u003e\u003cem\u003e结果\u003c/em\u003e医生\u003cem\u003e结果\u003c/em\u003e"
  + actual: "\u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e\u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e医生\u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e"
$.hits.hits[2].sort[0]:
  - golden: 2.8746386
  + actual: 5.6188674
$.hits.hits[3]._id:
  - golden: "hs24-0379589"
  + actual: "hs24-0240764"
$.hits.hits[3]._score:
  - golden: 2.7850459
  + actual: 5.4342628
$.hits.hits[3]._source.desc_zh:
  - golden: "结果 健康 结果 结果 血液"
  + actual: "结果随访结果筛查结果"
$.hits.hits[3]._source.doc_id:
  - golden: "hs24-0379589"
  + actual: "hs24-0240764"
$.hits.hits[3].highlight.desc_zh[0]:
  - golden: "\u003cem\u003e结果\u003c/em\u003e 健康 \u003cem\u003e结果\u003c/em\u003e \u003cem\u003e结果\u003c/em\u003e 血液"
  + actual: "\u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e随访\u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e筛查\u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e"
$.hits.hits[3].sort[0]:
  - golden: 2.7850459
  + actual: 5.4342628
$.hits.hits[3].sort[1]:
  - golden: "hs24-0379589"
  + actual: "hs24-0240764"
$.hits.hits[4]._id:
  - golden: "hs24-0001384"
  + actual: "hs24-0379589"
$.hits.hits[4]._score:
  - golden: 2.7229943
  + actual: 5.4342628
$.hits.hits[4]._source.desc_zh:
  - golden: "控制结果结果"
  + actual: "结果 健康 结果 结果 血液"
$.hits.hits[4]._source.doc_id:
  - golden: "hs24-0001384"
  + actual: "hs24-0379589"
$.hits.hits[4].highlight.desc_zh[0]:
  - golden: "控制\u003cem\u003e结果\u003c/em\u003e\u003cem\u003e结果\u003c/em\u003e"
  + actual: "\u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e 健康 \u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e \u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e 血液"
$.hits.hits[4].sort[0]:
  - golden: 2.7229943
  + actual: 5.4342628
$.hits.hits[4].sort[1]:
  - golden: "hs24-0001384"
  + actual: "hs24-0379589"
$.hits.hits[5]._id:
  - golden: "hs24-0019162"
  + actual: "hs24-0381284"
$.hits.hits[5]._score:
  - golden: 2.7229943
  + actual: 5.4342628
$.hits.hits[5]._source.desc_zh:
  - golden: "结果 结果 药物"
  + actual: "结果结果网络结果筛查"
$.hits.hits[5]._source.doc_id:
  - golden: "hs24-0019162"
  + actual: "hs24-0381284"
$.hits.hits[5].highlight.desc_zh[0]:
  - golden: "\u003cem\u003e结果\u003c/em\u003e \u003cem\u003e结果\u003c/em\u003e 药物"
  + actual: "\u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e\u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e网络\u003cem\u003e结\u003c/em\u003e\u003cem\u003e果\u003c/em\u003e筛查"
$.hits.hits[5].sort[0]:
  - golden: 2.7229943
  + actual: 5.4342628
$.hits.hits[5].sort[1]:
  - golden: "hs24-0019162"
  + actual: "hs24-0381284"
```

### ml_zh_phrase_0

Файл: `queries/369_ml_zh_phrase_0.json`, различий: 33

```diff
$.hits.hits[0]._score:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[0].sort[0]:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[1]._score:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[1].sort[0]:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[2]._id:
  - golden: "hs24-0097506"
  + actual: "hs24-0072884"
$.hits.hits[2]._score:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[2]._source.desc_zh:
  - golden: "结果网络药物"
  + actual: "筛查结果网络"
$.hits.hits[2]._source.doc_id:
  - golden: "hs24-0097506"
  + actual: "hs24-0072884"
$.hits.hits[2].sort[0]:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[2].sort[1]:
  - golden: "hs24-0097506"
  + actual: "hs24-0072884"
$.hits.hits[3]._id:
  - golden: "hs24-0136607"
  + actual: "hs24-0097506"
$.hits.hits[3]._score:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[3]._source.desc_zh:
  - golden: "结果网络指标"
  + actual: "结果网络药物"
$.hits.hits[3]._source.doc_id:
  - golden: "hs24-0136607"
  + actual: "hs24-0097506"
$.hits.hits[3].sort[0]:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[3].sort[1]:
  - golden: "hs24-0136607"
  + actual: "hs24-0097506"
$.hits.hits[4]._id:
  - golden: "hs24-0154314"
  + actual: "hs24-0136607"
$.hits.hits[4]._score:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[4]._source.desc_zh:
  - golden: "结果 网络 糖尿病"
  + actual: "结果网络指标"
$.hits.hits[4]._source.doc_id:
  - golden: "hs24-0154314"
  + actual: "hs24-0136607"
$.hits.hits[4].sort[0]:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[4].sort[1]:
  - golden: "hs24-0154314"
  + actual: "hs24-0136607"
$.hits.hits[5]._score:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[5].sort[0]:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[6]._score:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[6].sort[0]:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[7]._score:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[7].sort[0]:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[8]._score:
  - golden: 4.339587
  + actual: 8.495035
$.hits.hits[8].sort[0]:
  - golden: 4.339587
  + actual: 8.495035
```

### ml_zh_match_1

Файл: `queries/370_ml_zh_match_1.json`, различий: 51

```diff
$.hits.hits[0]._score:
  - golden: 2.478108
  + actual: 3.8256366
$.hits.hits[0].highlight.desc_zh[0]:
  - golden: "控制 医生 \u003cem\u003e中心\u003c/em\u003e 初级 \u003cem\u003e中心\u003c/em\u003e"
  + actual: "控制 医生 \u003cem\u003e中\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e 初级 \u003cem\u003e中\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e"
$.hits.hits[0].sort[0]:
  - golden: 2.478108
  + actual: 3.8256366
$.hits.hits[1]._score:
  - golden: 2.2870383
  + actual: 3.7830153
$.hits.hits[1].highlight.desc_zh[0]:
  - golden: "控制药物\u003cem\u003e中心\u003c/em\u003e\u003cem\u003e中心\u003c/em\u003e心脏科区域"
  + actual: "控制药物\u003cem\u003e中\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e\u003cem\u003e中\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e脏科区域"
$.hits.hits[1].sort[0]:
  - golden: 2.2870383
  + actual: 3.7830153
$.hits.hits[2]._id:
  - golden: "en-000553"
  + actual: "en-002324"
$.hits.hits[2]._score:
  - golden: 2.2870383
  + actual: 3.7830153
$.hits.hits[2]._source.desc_zh:
  - golden: "初级中心服务血液初级服务中心"
  + actual: "中心 结果 心脏科 就诊 年度 中心"
$.hits.hits[2]._source.doc_id:
  - golden: "en-000553"
  + actual: "en-002324"
$.hits.hits[2].highlight.desc_zh[0]:
  - golden: "初级\u003cem\u003e中心\u003c/em\u003e服务血液初级服务\u003cem\u003e中心\u003c/em\u003e"
  + actual: "\u003cem\u003e中\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e 结果 \u003cem\u003e心\u003c/em\u003e脏科 就诊 年度 \u003cem\u003e中\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e"
$.hits.hits[2].sort[0]:
  - golden: 2.2870383
  + actual: 3.7830153
$.hits.hits[2].sort[1]:
  - golden: "en-000553"
  + actual: "en-002324"
$.hits.hits[3]._id:
  - golden: "en-002324"
  + actual: "en-000553"
$.hits.hits[3]._score:
  - golden: 2.2870383
  + actual: 3.5171766
$.hits.hits[3]._source.desc_zh:
  - golden: "中心 结果 心脏科 就诊 年度 中心"
  + actual: "初级中心服务血液初级服务中心"
$.hits.hits[3]._source.doc_id:
  - golden: "en-002324"
  + actual: "en-000553"
$.hits.hits[3].highlight.desc_zh[0]:
  - golden: "\u003cem\u003e中心\u003c/em\u003e 结果 心脏科 就诊 年度 \u003cem\u003e中心\u003c/em\u003e"
  + actual: "初级\u003cem\u003e中\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e服务血液初级服务\u003cem\u003e中\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e"
$.hits.hits[3].sort[0]:
  - golden: 2.2870383
  + actual: 3.5171766
$.hits.hits[3].sort[1]:
  - golden: "en-002324"
  + actual: "en-000553"
$.hits.hits[4]._score:
  - golden: 2.1643538
  + actual: 3.3391635
$.hits.hits[4].highlight.desc_zh[0]:
  - golden: "\u003cem\u003e中心\u003c/em\u003e疫苗接种"
  + actual: "\u003cem\u003e中\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e疫苗接种"
$.hits.hits[4].sort[0]:
  - golden: 2.1643538
  + actual: 3.3391635
$.hits.hits[5]._score:
  - golden: 2.1643538
  + actual: 3.3391635
$.hits.hits[5].highlight.desc_zh[0]:
  - golden: "\u003cem\u003e中心\u003c/em\u003e护理护理"
  + actual: "\u003cem\u003e中\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e护理护理"
$.hits.hits[5].sort[0]:
  - golden: 2.1643538
  + actual: 3.3391635
$.hits.hits[6]._score:
  - golden: 2.1643538
  + actual: 3.3391635
$.hits.hits[6].highlight.desc_zh[0]:
  - golden: "\u003cem\u003e中心\u003c/em\u003e指标药物"
  + actual: "\u003cem\u003e中\u003c/em\u003e\u003cem\u003e心\u003c/em\u003e指标药物"
$.hits.hits[6].sort[0]:
  - golden: 2.1643538
  + actual: 3.3391635
$.hits.hits[7]._id:
  - golden: "en-003926"
  + actual: "en-003868"
```

### ml_zh_phrase_1

Файл: `queries/371_ml_zh_phrase_1.json`, различий: 12

```diff
$.hits.hits.length:
  - golden: 7
  + actual: 5
$.hits.hits[0]._score:
  - golden: 3.6386616
  + actual: 5.7839055
$.hits.hits[0].sort[0]:
  - golden: 3.6386616
  + actual: 5.7839055
$.hits.hits[1]._score:
  - golden: 3.6386616
  + actual: 5.598089
$.hits.hits[1].sort[0]:
  - golden: 3.6386616
  + actual: 5.598089
$.hits.hits[2]._score:
  - golden: 3.4208407
  + actual: 5.2601132
$.hits.hits[2].sort[0]:
  - golden: 3.4208407
  + actual: 5.2601132
$.hits.hits[3]._score:
  - golden: 2.759963
  + actual: 4.3425097
$.hits.hits[3].sort[0]:
  - golden: 2.759963
  + actual: 4.3425097
$.hits.hits[4]._score:
  - golden: 2.6328034
  + actual: 4.236922
$.hits.hits[4].sort[0]:
  - golden: 2.6328034
  + actual: 4.236922
$.hits.total.value:
  - golden: 7
  + actual: 5
```

### ml_zh_match_2

Файл: `queries/372_ml_zh_match_2.json`, различий: 50

```diff
$.hits.hits[0]._score:
  - golden: 2.4371285
  + actual: 5.0138865
$.hits.hits[0].highlight.desc_zh[0]:
  - golden: "\u003cem\u003e随访\u003c/em\u003e 筛查 儿科 儿科 \u003cem\u003e随访\u003c/em\u003e"
  + actual: "\u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e 筛查 儿科 儿科 \u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e"
$.hits.hits[0].sort[0]:
  - golden: 2.4371285
  + actual: 5.0138865
$.hits.hits[1]._score:
  - golden: 2.4371285
  + actual: 4.904374
$.hits.hits[1].highlight.desc_zh[0]:
  - golden: "指标提供者医院\u003cem\u003e随访\u003c/em\u003e\u003cem\u003e随访\u003c/em\u003e"
  + actual: "指标提供者医院\u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e\u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e"
$.hits.hits[1].sort[0]:
  - golden: 2.4371285
  + actual: 4.904374
$.hits.hits[2]._score:
  - golden: 2.3856037
  + actual: 4.7500324
$.hits.hits[2].highlight.desc_zh[0]:
  - golden: "指标\u003cem\u003e随访\u003c/em\u003e指标血压血液\u003cem\u003e随访\u003c/em\u003e提供者病人\u003cem\u003e随访\u003c/em\u003e病人"
  + actual: "指标\u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e指标血压血液\u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e提供者病人\u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e病人"
$.hits.hits[2].sort[0]:
  - golden: 2.3856037
  + actual: 4.7500324
$.hits.hits[3]._score:
  - golden: 2.2531757
  + actual: 4.5103216
$.hits.hits[3].highlight.desc_zh[0]:
  - golden: "\u003cem\u003e随访\u003c/em\u003e指标区域指标\u003cem\u003e随访\u003c/em\u003e年度心脏科"
  + actual: "\u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e指标区域指标\u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e年度心脏科"
$.hits.hits[3].sort[0]:
  - golden: 2.2531757
  + actual: 4.5103216
$.hits.hits[4]._id:
  - golden: "rm-000473"
  + actual: "rm-001115"
$.hits.hits[4]._score:
  - golden: 2.2186208
  + actual: 4.4794416
$.hits.hits[4]._source.desc_zh:
  - golden: "指标初级随访"
  + actual: "筛查随访服务"
$.hits.hits[4]._source.doc_id:
  - golden: "rm-000473"
  + actual: "rm-001115"
$.hits.hits[4].highlight.desc_zh[0]:
  - golden: "指标初级\u003cem\u003e随访\u003c/em\u003e"
  + actual: "筛查\u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e服务"
$.hits.hits[4].sort[0]:
  - golden: 2.2186208
  + actual: 4.4794416
$.hits.hits[4].sort[1]:
  - golden: "rm-000473"
  + actual: "rm-001115"
$.hits.hits[5]._score:
  - golden: 2.152542
  + actual: 4.444191
$.hits.hits[5].highlight.desc_zh[0]:
  - golden: "心脏科 \u003cem\u003e随访\u003c/em\u003e 提供者 依从性 \u003cem\u003e随访\u003c/em\u003e 初级 医生"
  + actual: "心脏科 \u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e 提供者 依从性 \u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e 初级 医生"
$.hits.hits[5].sort[0]:
  - golden: 2.152542
  + actual: 4.444191
$.hits.hits[6]._id:
  - golden: "rm-001115"
  + actual: "rm-000473"
$.hits.hits[6]._score:
  - golden: 2.1190252
  + actual: 4.3752403
$.hits.hits[6]._source.desc_zh:
  - golden: "筛查随访服务"
  + actual: "指标初级随访"
$.hits.hits[6]._source.doc_id:
  - golden: "rm-001115"
  + actual: "rm-000473"
$.hits.hits[6].highlight.desc_zh[0]:
  - golden: "筛查\u003cem\u003e随访\u003c/em\u003e服务"
  + actual: "指标初级\u003cem\u003e随\u003c/em\u003e\u003cem\u003e访\u003c/em\u003e"
$.hits.hits[6].sort[0]:
  - golden: 2.1190252
  + actual: 4.3752403
$.hits.hits[6].sort[1]:
  - golden: "rm-001115"
  + actual: "rm-000473"
$.hits.hits[7]._id:
  - golden: "rm-001806"
  + actual: "rm-002429"
```

### ml_zh_phrase_2

Файл: `queries/373_ml_zh_phrase_2.json`, различий: 16

```diff
$.hits.hits.length:
  - golden: 6
  + actual: 3
$.hits.hits[0]._score:
  - golden: 3.3993711
  + actual: 6.8411646
$.hits.hits[0].sort[0]:
  - golden: 3.3993711
  + actual: 6.8411646
$.hits.hits[1]._id:
  - golden: "rm-002876"
  + actual: "rm-002098"
$.hits.hits[1]._score:
  - golden: 1.8067822
  + actual: 2.6905766
$.hits.hits[1]._source.desc_zh:
  - golden: "病人 护理 疫苗 心脏科 急诊 医院 随访 血液 药物"
  + actual: "提供者儿科指标提供者筛查随访接种药物"
$.hits.hits[1]._source.doc_id:
  - golden: "rm-002876"
  + actual: "rm-002098"
$.hits.hits[1].sort[0]:
  - golden: 1.8067822
  + actual: 2.6905766
$.hits.hits[1].sort[1]:
  - golden: "rm-002876"
  + actual: "rm-002098"
$.hits.hits[2]._id:
  - golden: "rm-002098"
  + actual: "rm-002876"
$.hits.hits[2]._score:
  - golden: 1.7038279
  + actual: 2.5967903
$.hits.hits[2]._source.desc_zh:
  - golden: "提供者儿科指标提供者筛查随访接种药物"
  + actual: "病人 护理 疫苗 心脏科 急诊 医院 随访 血液 药物"
$.hits.hits[2]._source.doc_id:
  - golden: "rm-002098"
  + actual: "rm-002876"
$.hits.hits[2].sort[0]:
  - golden: 1.7038279
  + actual: 2.5967903
$.hits.hits[2].sort[1]:
  - golden: "rm-002098"
  + actual: "rm-002876"
$.hits.total.value:
  - golden: 6
  + actual: 3
```

### ml_zh_icu

Файл: `queries/374_ml_zh_icu.json`, различий: 42

```diff
$.hits.hits[0]._score:
  - golden: 5.2690754
  + actual: 6.693828
$.hits.hits[0].sort[0]:
  - golden: 5.2690754
  + actual: 6.693828
$.hits.hits[1]._score:
  - golden: 4.964116
  + actual: 6.2494564
$.hits.hits[1].sort[0]:
  - golden: 4.964116
  + actual: 6.2494564
$.hits.hits[2]._id:
  - golden: "en-001217"
  + actual: "en-002377"
$.hits.hits[2]._score:
  - golden: 4.726507
  + actual: 5.958373
$.hits.hits[2]._source.doc_id:
  - golden: "en-001217"
  + actual: "en-002377"
$.hits.hits[2].sort[0]:
  - golden: 4.726507
  + actual: 5.958373
$.hits.hits[2].sort[1]:
  - golden: "en-001217"
  + actual: "en-002377"
$.hits.hits[3]._id:
  - golden: "en-004292"
  + actual: "en-000267"
$.hits.hits[3]._score:
  - golden: 4.726507
  + actual: 5.8604107
$.hits.hits[3]._source.doc_id:
  - golden: "en-004292"
  + actual: "en-000267"
$.hits.hits[3].sort[0]:
  - golden: 4.726507
  + actual: 5.8604107
$.hits.hits[3].sort[1]:
  - golden: "en-004292"
  + actual: "en-000267"
$.hits.hits[4]._id:
  - golden: "en-000267"
  + actual: "en-002786"
$.hits.hits[4]._score:
  - golden: 4.692526
  + actual: 5.847336
$.hits.hits[4]._source.doc_id:
  - golden: "en-000267"
  + actual: "en-002786"
$.hits.hits[4].sort[0]:
  - golden: 4.692526
  + actual: 5.847336
$.hits.hits[4].sort[1]:
  - golden: "en-000267"
  + actual: "en-002786"
$.hits.hits[5]._id:
  - golden: "en-002377"
  + actual: "en-001217"
$.hits.hits[5]._score:
  - golden: 4.646829
  + actual: 5.7380857
$.hits.hits[5]._source.doc_id:
  - golden: "en-002377"
  + actual: "en-001217"
$.hits.hits[5].sort[0]:
  - golden: 4.646829
  + actual: 5.7380857
$.hits.hits[5].sort[1]:
  - golden: "en-002377"
  + actual: "en-001217"
$.hits.hits[6]._id:
  - golden: "en-002786"
  + actual: "en-004292"
$.hits.hits[6]._score:
  - golden: 4.4949894
  + actual: 5.6212173
$.hits.hits[6]._source.doc_id:
  - golden: "en-002786"
  + actual: "en-004292"
$.hits.hits[6].sort[0]:
  - golden: 4.4949894
  + actual: 5.6212173
$.hits.hits[6].sort[1]:
  - golden: "en-002786"
  + actual: "en-004292"
$.hits.hits[7]._score:
  - golden: 4.0733275
  + actual: 5.4627647
```

### ml_ja_match_0

Файл: `queries/376_ml_ja_match_0.json`, различий: 58

```diff
$.hits.hits[0]._score:
  - golden: 5.218379
  + actual: 7.899225
$.hits.hits[0].highlight.desc_ja[0]:
  - golden: "血圧\u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e\u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e\u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e"
  + actual: "血圧\u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e\u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e\u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e"
$.hits.hits[0].sort[0]:
  - golden: 5.218379
  + actual: 7.899225
$.hits.hits[1]._score:
  - golden: 5.0723147
  + actual: 7.762141
$.hits.hits[1].highlight.desc_ja[0]:
  - golden: "センター\u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e健康\u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e\u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e"
  + actual: "センター\u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e健康\u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e\u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/e…
$.hits.hits[1].sort[0]:
  - golden: 5.0723147
  + actual: 7.762141
$.hits.hits[2]._score:
  - golden: 5.0723147
  + actual: 7.762141
$.hits.hits[2].highlight.desc_ja[0]:
  - golden: "救急 \u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e \u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e \u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e フォローアップ"
  + actual: "救急 \u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e \u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e \u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e �…
$.hits.hits[2].sort[0]:
  - golden: 5.0723147
  + actual: 7.762141
$.hits.hits[3]._id:
  - golden: "hs24-0006043"
  + actual: "hs24-0164466"
$.hits.hits[3]._score:
  - golden: 4.96662
  + actual: 7.6856117
$.hits.hits[3]._source.desc_ja:
  - golden: "小児科 小児科 検診"
  + actual: "小児科 小児科 センター"
$.hits.hits[3]._source.doc_id:
  - golden: "hs24-0006043"
  + actual: "hs24-0164466"
$.hits.hits[3].highlight.desc_ja[0]:
  - golden: "\u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e \u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e 検診"
  + actual: "\u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e \u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e センター"
$.hits.hits[3].sort[0]:
  - golden: 4.96662
  + actual: 7.6856117
$.hits.hits[3].sort[1]:
  - golden: "hs24-0006043"
  + actual: "hs24-0164466"
$.hits.hits[4]._id:
  - golden: "hs24-0022351"
  + actual: "hs24-0185645"
$.hits.hits[4]._score:
  - golden: 4.96662
  + actual: 7.6856117
$.hits.hits[4]._source.desc_ja:
  - golden: "小児科 小児科 品質"
  + actual: "サービス 小児科 小児科"
$.hits.hits[4]._source.doc_id:
  - golden: "hs24-0022351"
  + actual: "hs24-0185645"
$.hits.hits[4].highlight.desc_ja[0]:
  - golden: "\u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e \u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e 品質"
  + actual: "サービス \u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e \u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e"
$.hits.hits[4].sort[0]:
  - golden: 4.96662
  + actual: 7.6856117
$.hits.hits[4].sort[1]:
  - golden: "hs24-0022351"
  + actual: "hs24-0185645"
$.hits.hits[5]._id:
  - golden: "hs24-0067524"
  + actual: "hs24-0222267"
$.hits.hits[5]._score:
  - golden: 4.96662
  + actual: 7.6856117
$.hits.hits[5]._source.desc_ja:
  - golden: "小児科小児科がんがん"
  + actual: "サービス小児科小児科"
$.hits.hits[5]._source.doc_id:
  - golden: "hs24-0067524"
  + actual: "hs24-0222267"
$.hits.hits[5].highlight.desc_ja[0]:
  - golden: "\u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e\u003cem\u003e小児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003eがんがん"
  + actual: "サービス\u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e\u003cem\u003e小\u003c/em\u003e\u003cem\u003e児\u003c/em\u003e\u003cem\u003e科\u003c/em\u003e"
$.hits.hits[5].sort[0]:
  - golden: 4.96662
  + actual: 7.6856117
$.hits.hits[5].sort[1]:
  - golden: "hs24-0067524"
  + actual: "hs24-0222267"
```

### ml_ja_phrase_0

Файл: `queries/377_ml_ja_phrase_0.json`, различий: 49

```diff
$.hits.hits[0]._score:
  - golden: 6.652281
  + actual: 9.294796
$.hits.hits[0].sort[0]:
  - golden: 6.652281
  + actual: 9.294796
$.hits.hits[1]._score:
  - golden: 6.4174213
  + actual: 8.888893
$.hits.hits[1].sort[0]:
  - golden: 6.4174213
  + actual: 8.888893
$.hits.hits[2]._score:
  - golden: 6.0904574
  + actual: 8.860341
$.hits.hits[2].sort[0]:
  - golden: 6.0904574
  + actual: 8.860341
$.hits.hits[3]._id:
  - golden: "hs24-0080687"
  + actual: "hs24-0025085"
$.hits.hits[3]._score:
  - golden: 6.0904574
  + actual: 8.860341
$.hits.hits[3]._source.desc_ja:
  - golden: "接種小児科ワクチン"
  + actual: "ケアセンター小児科ワクチン"
$.hits.hits[3]._source.doc_id:
  - golden: "hs24-0080687"
  + actual: "hs24-0025085"
$.hits.hits[3].sort[0]:
  - golden: 6.0904574
  + actual: 8.860341
$.hits.hits[3].sort[1]:
  - golden: "hs24-0080687"
  + actual: "hs24-0025085"
$.hits.hits[4]._id:
  - golden: "hs24-0083694"
  + actual: "hs24-0080687"
$.hits.hits[4]._score:
  - golden: 6.0904574
  + actual: 8.490743
$.hits.hits[4]._source.desc_ja:
  - golden: "小児科 ワクチン 医師"
  + actual: "接種小児科ワクチン"
$.hits.hits[4]._source.doc_id:
  - golden: "hs24-0083694"
  + actual: "hs24-0080687"
$.hits.hits[4].sort[0]:
  - golden: 6.0904574
  + actual: 8.490743
$.hits.hits[4].sort[1]:
  - golden: "hs24-0083694"
  + actual: "hs24-0080687"
$.hits.hits[5]._id:
  - golden: "hs24-0092038"
  + actual: "hs24-0083694"
$.hits.hits[5]._score:
  - golden: 6.0904574
  + actual: 8.490743
$.hits.hits[5]._source.desc_ja:
  - golden: "小児科 ワクチン 管理"
  + actual: "小児科 ワクチン 医師"
$.hits.hits[5]._source.doc_id:
  - golden: "hs24-0092038"
  + actual: "hs24-0083694"
$.hits.hits[5].sort[0]:
  - golden: 6.0904574
  + actual: 8.490743
$.hits.hits[5].sort[1]:
  - golden: "hs24-0092038"
  + actual: "hs24-0083694"
$.hits.hits[6]._id:
  - golden: "hs24-0188982"
  + actual: "hs24-0092038"
$.hits.hits[6]._score:
  - golden: 6.0904574
  + actual: 8.490743
$.hits.hits[6]._source.desc_ja:
  - golden: "小児科ワクチン救急"
  + actual: "小児科 ワクチン 管理"
$.hits.hits[6]._source.doc_id:
  - golden: "hs24-0188982"
  + actual: "hs24-0092038"
$.hits.hits[6].sort[0]:
  - golden: 6.0904574
  + actual: 8.490743
$.hits.hits[6].sort[1]:
  - golden: "hs24-0188982"
  + actual: "hs24-0092038"
```

### ml_ja_match_1

Файл: `queries/378_ml_ja_match_1.json`, различий: 58

```diff
$.hits.hits[0]._score:
  - golden: 2.2759635
  + actual: 4.4685564
$.hits.hits[0].highlight.desc_ja[0]:
  - golden: "指標病院\u003cem\u003e遵守\u003c/em\u003eセンター\u003cem\u003e遵守\u003c/em\u003e管理循環器"
  + actual: "指標病院\u003cem\u003e遵\u003c/em\u003e\u003cem\u003e守\u003c/em\u003eセンター\u003cem\u003e遵\u003c/em\u003e\u003cem\u003e守\u003c/em\u003e管理循環器"
$.hits.hits[0].sort[0]:
  - golden: 2.2759635
  + actual: 4.4685564
$.hits.hits[1]._score:
  - golden: 2.2759635
  + actual: 4.3721566
$.hits.hits[1].highlight.desc_ja[0]:
  - golden: "病院 \u003cem\u003e遵守\u003c/em\u003e \u003cem\u003e遵守\u003c/em\u003e 管理 年次 患者 指標 ネットワーク"
  + actual: "病院 \u003cem\u003e遵\u003c/em\u003e\u003cem\u003e守\u003c/em\u003e \u003cem\u003e遵\u003c/em\u003e\u003cem\u003e守\u003c/em\u003e 管理 年次 患者 指標 ネットワーク"
$.hits.hits[1].sort[0]:
  - golden: 2.2759635
  + actual: 4.3721566
$.hits.hits[2]._score:
  - golden: 2.2759635
  + actual: 4.3721566
$.hits.hits[2].highlight.desc_ja[0]:
  - golden: "受診 医師 小児科 がん \u003cem\u003e遵守\u003c/em\u003e 血液 \u003cem\u003e遵守\u003c/em\u003e"
  + actual: "受診 医師 小児科 がん \u003cem\u003e遵\u003c/em\u003e\u003cem\u003e守\u003c/em\u003e 血液 \u003cem\u003e遵\u003c/em\u003e\u003cem\u003e守\u003c/em\u003e"
$.hits.hits[2].sort[0]:
  - golden: 2.2759635
  + actual: 4.3721566
$.hits.hits[3]._id:
  - golden: "en-000655"
  + actual: "en-004466"
$.hits.hits[3]._score:
  - golden: 2.2359219
  + actual: 4.2798276
$.hits.hits[3]._source.desc_ja:
  - golden: "検診遵守品質"
  + actual: "小児科 救急 血圧 ネットワーク 遵守 遵守 病院 血圧"
$.hits.hits[3]._source.doc_id:
  - golden: "en-000655"
  + actual: "en-004466"
$.hits.hits[3].highlight.desc_ja[0]:
  - golden: "検診\u003cem\u003e遵守\u003c/em\u003e品質"
  + actual: "小児科 救急 血圧 ネットワーク \u003cem\u003e遵\u003c/em\u003e\u003cem\u003e守\u003c/em\u003e \u003cem\u003e遵\u003c/em\u003e\u003cem\u003e守\u003c/em\u003e 病院 血圧"
$.hits.hits[3].sort[0]:
  - golden: 2.2359219
  + actual: 4.2798276
$.hits.hits[3].sort[1]:
  - golden: "en-000655"
  + actual: "en-004466"
$.hits.hits[4]._id:
  - golden: "en-001790"
  + actual: "en-000655"
$.hits.hits[4]._score:
  - golden: 2.2359219
  + actual: 4.271738
$.hits.hits[4]._source.desc_ja:
  - golden: "受診 遵守 品質"
  + actual: "検診遵守品質"
$.hits.hits[4]._source.doc_id:
  - golden: "en-001790"
  + actual: "en-000655"
$.hits.hits[4].highlight.desc_ja[0]:
  - golden: "受診 \u003cem\u003e遵守\u003c/em\u003e 品質"
  + actual: "検診\u003cem\u003e遵\u003c/em\u003e\u003cem\u003e守\u003c/em\u003e品質"
$.hits.hits[4].sort[0]:
  - golden: 2.2359219
  + actual: 4.271738
$.hits.hits[4].sort[1]:
  - golden: "en-001790"
  + actual: "en-000655"
$.hits.hits[5]._id:
  - golden: "en-002737"
  + actual: "en-001463"
$.hits.hits[5]._score:
  - golden: 2.2359219
  + actual: 4.271738
$.hits.hits[5]._source.desc_ja:
  - golden: "受診服薬遵守"
  + actual: "ケア 接種 ネットワーク 遵守"
$.hits.hits[5]._source.doc_id:
  - golden: "en-002737"
  + actual: "en-001463"
$.hits.hits[5].highlight.desc_ja[0]:
  - golden: "受診服薬\u003cem\u003e遵守\u003c/em\u003e"
  + actual: "ケア 接種 ネットワーク \u003cem\u003e遵\u003c/em\u003e\u003cem\u003e守\u003c/em\u003e"
$.hits.hits[5].sort[0]:
  - golden: 2.2359219
  + actual: 4.271738
$.hits.hits[5].sort[1]:
  - golden: "en-002737"
  + actual: "en-001463"
```

### ml_ja_phrase_1

Файл: `queries/379_ml_ja_phrase_1.json`, различий: 4

```diff
$.hits.hits.length:
  - golden: 3
  + actual: 1
$.hits.hits[0]._score:
  - golden: 2.9899578
  + actual: 6.044341
$.hits.hits[0].sort[0]:
  - golden: 2.9899578
  + actual: 6.044341
$.hits.total.value:
  - golden: 3
  + actual: 1
```

### ml_ja_match_2

Файл: `queries/380_ml_ja_match_2.json`, различий: 63

```diff
$.hits.hits[0]._score:
  - golden: 2.7436872
  + actual: 4.4246354
$.hits.hits[0].highlight.desc_ja[0]:
  - golden: "接種 \u003cem\u003e患者\u003c/em\u003e \u003cem\u003e患者\u003c/em\u003e 結果"
  + actual: "接種 \u003cem\u003e患\u003c/em\u003e\u003cem\u003e者\u003c/em\u003e \u003cem\u003e患\u003c/em\u003e\u003cem\u003e者\u003c/em\u003e 結果"
$.hits.hits[0].sort[0]:
  - golden: 2.7436872
  + actual: 4.4246354
$.hits.hits[1]._id:
  - golden: "rm-001723"
  + actual: "rm-000742"
$.hits.hits[1]._score:
  - golden: 2.510562
  + actual: 4.065089
$.hits.hits[1]._source.desc_ja:
  - golden: "病院センターサービス年次患者患者ケア医師患者"
  + actual: "患者患者血圧フォローアップ提供者ケア循環器"
$.hits.hits[1]._source.doc_id:
  - golden: "rm-001723"
  + actual: "rm-000742"
$.hits.hits[1].highlight.desc_ja[0]:
  - golden: "病院センターサービス年次\u003cem\u003e患者\u003c/em\u003e\u003cem\u003e患者\u003c/em\u003eケア医師\u003cem\u003e患者\u003c/em\u003e"
  + actual: "\u003cem\u003e患\u003c/em\u003e\u003cem\u003e者\u003c/em\u003e\u003cem\u003e患\u003c/em\u003e\u003cem\u003e者\u003c/em\u003e血圧フォローアップ提供\u003cem\u003e者\u003c/em\u003eケア循環器"
$.hits.hits[1].sort[0]:
  - golden: 2.510562
  + actual: 4.065089
$.hits.hits[1].sort[1]:
  - golden: "rm-001723"
  + actual: "rm-000742"
$.hits.hits[2]._id:
  - golden: "rm-001329"
  + actual: "rm-001723"
$.hits.hits[2]._score:
  - golden: 2.483918
  + actual: 3.9881759
$.hits.hits[2]._source.desc_ja:
  - golden: "患者管理フォローアップ品質健康検診患者受診サービス"
  + actual: "病院センターサービス年次患者患者ケア医師患者"
$.hits.hits[2]._source.doc_id:
  - golden: "rm-001329"
  + actual: "rm-001723"
$.hits.hits[2].highlight.desc_ja[0]:
  - golden: "\u003cem\u003e患者\u003c/em\u003e管理フォローアップ品質健康検診\u003cem\u003e患者\u003c/em\u003e受診サービス"
  + actual: "病院センターサービス年次\u003cem\u003e患\u003c/em\u003e\u003cem\u003e者\u003c/em\u003e\u003cem\u003e患\u003c/em\u003e\u003cem\u003e者\u003c/em\u003eケア医師\u003cem\u003e患\u003c/em\u003e\u003cem\u003e者\u003c/em\u003e"
$.hits.hits[2].sort[0]:
  - golden: 2.483918
  + actual: 3.9881759
$.hits.hits[2].sort[1]:
  - golden: "rm-001329"
  + actual: "rm-001723"
$.hits.hits[3]._id:
  - golden: "rm-000520"
  + actual: "rm-001329"
$.hits.hits[3]._score:
  - golden: 2.3596797
  + actual: 3.9269338
$.hits.hits[3]._source.desc_ja:
  - golden: "患者 センター 年次 サービス"
  + actual: "患者管理フォローアップ品質健康検診患者受診サービス"
$.hits.hits[3]._source.doc_id:
  - golden: "rm-000520"
  + actual: "rm-001329"
$.hits.hits[3].highlight.desc_ja[0]:
  - golden: "\u003cem\u003e患者\u003c/em\u003e センター 年次 サービス"
  + actual: "\u003cem\u003e患\u003c/em\u003e\u003cem\u003e者\u003c/em\u003e管理フォローアップ品質健康検診\u003cem\u003e患\u003c/em\u003e\u003cem\u003e者\u003c/em\u003e受診サービス"
$.hits.hits[3].sort[0]:
  - golden: 2.3596797
  + actual: 3.9269338
$.hits.hits[3].sort[1]:
  - golden: "rm-000520"
  + actual: "rm-001329"
$.hits.hits[4]._id:
  - golden: "rm-000601"
  + actual: "rm-000520"
$.hits.hits[4]._score:
  - golden: 2.3357317
  + actual: 3.9264293
$.hits.hits[4]._source.desc_ja:
  - golden: "血液 血液 年次 患者 受診 患者 血圧"
  + actual: "患者 センター 年次 サービス"
$.hits.hits[4]._source.doc_id:
  - golden: "rm-000601"
  + actual: "rm-000520"
$.hits.hits[4].highlight.desc_ja[0]:
  - golden: "血液 血液 年次 \u003cem\u003e患者\u003c/em\u003e 受診 \u003cem\u003e患者\u003c/em\u003e 血圧"
  + actual: "\u003cem\u003e患\u003c/em\u003e\u003cem\u003e者\u003c/em\u003e センター 年次 サービス"
$.hits.hits[4].sort[0]:
  - golden: 2.3357317
  + actual: 3.9264293
```

### ml_ja_phrase_2

Файл: `queries/381_ml_ja_phrase_2.json`, различий: 34

```diff
$.hits.hits.length:
  - golden: 10
  + actual: 6
$.hits.hits[0]._score:
  - golden: 2.9414372
  + actual: 4.768785
$.hits.hits[0].sort[0]:
  - golden: 2.9414372
  + actual: 4.768785
$.hits.hits[1]._id:
  - golden: "rm-001982"
  + actual: "rm-000341"
$.hits.hits[1]._score:
  - golden: 2.7303424
  + actual: 3.8227267
$.hits.hits[1]._source.desc_ja:
  - golden: "年次 遵守 患者 結果 患者 ケア 糖尿病 一次 循環器"
  + actual: "ネットワーク 患者 サービス ケア 医師"
$.hits.hits[1]._source.doc_id:
  - golden: "rm-001982"
  + actual: "rm-000341"
$.hits.hits[1].sort[0]:
  - golden: 2.7303424
  + actual: 3.8227267
$.hits.hits[1].sort[1]:
  - golden: "rm-001982"
  + actual: "rm-000341"
$.hits.hits[2]._id:
  - golden: "rm-000341"
  + actual: "rm-001982"
$.hits.hits[2]._score:
  - golden: 2.5673752
  + actual: 3.7493858
$.hits.hits[2]._source.desc_ja:
  - golden: "ネットワーク 患者 サービス ケア 医師"
  + actual: "年次 遵守 患者 結果 患者 ケア 糖尿病 一次 循環器"
$.hits.hits[2]._source.doc_id:
  - golden: "rm-000341"
  + actual: "rm-001982"
$.hits.hits[2].sort[0]:
  - golden: 2.5673752
  + actual: 3.7493858
$.hits.hits[2].sort[1]:
  - golden: "rm-000341"
  + actual: "rm-001982"
$.hits.hits[3]._id:
  - golden: "rm-000809"
  + actual: "rm-000987"
$.hits.hits[3]._score:
  - golden: 1.9415874
  + actual: 1.770194
$.hits.hits[3]._source.desc_ja:
  - golden: "血圧ケア患者遵守品質"
  + actual: "サービス 一次 ネットワーク がん 検診 血圧 年次 患者 管理 ケア"
$.hits.hits[3]._source.doc_id:
  - golden: "rm-000809"
  + actual: "rm-000987"
$.hits.hits[3].sort[0]:
  - golden: 1.9415874
  + actual: 1.770194
$.hits.hits[3].sort[1]:
  - golden: "rm-000809"
  + actual: "rm-000987"
$.hits.hits[4]._id:
  - golden: "rm-000987"
  + actual: "rm-002106"
$.hits.hits[4]._score:
  - golden: 1.6916656
  + actual: 1.7032862
$.hits.hits[4]._source.desc_ja:
  - golden: "サービス 一次 ネットワーク がん 検診 血圧 年次 患者 管理 ケア"
  + actual: "一次患者地域ケア救急病院遵守フォローアップ検診服薬"
$.hits.hits[4]._source.doc_id:
  - golden: "rm-000987"
  + actual: "rm-002106"
$.hits.hits[4].sort[0]:
  - golden: 1.6916656
  + actual: 1.7032862
$.hits.hits[4].sort[1]:
  - golden: "rm-000987"
  + actual: "rm-002106"
$.hits.hits[5]._id:
  - golden: "rm-002106"
  + actual: "rm-002867"
$.hits.hits[5]._score:
  - golden: 1.6916656
  + actual: 1.5680666
$.hits.hits[5]._source.desc_ja:
  - golden: "一次患者地域ケア救急病院遵守フォローアップ検診服薬"
  + actual: "患者医師ケア結果品質提供者提供者血圧一次"
```

### ml_ja_icu

Файл: `queries/382_ml_ja_icu.json`, различий: 45

```diff
$.hits.hits[0]._score:
  - golden: 4.2836313
  + actual: 7.6465874
$.hits.hits[0].sort[0]:
  - golden: 4.2836313
  + actual: 7.6465874
$.hits.hits[1]._id:
  - golden: "en-000655"
  + actual: "en-001198"
$.hits.hits[1]._score:
  - golden: 4.051135
  + actual: 7.1657567
$.hits.hits[1]._source.doc_id:
  - golden: "en-000655"
  + actual: "en-001198"
$.hits.hits[1].sort[0]:
  - golden: 4.051135
  + actual: 7.1657567
$.hits.hits[1].sort[1]:
  - golden: "en-000655"
  + actual: "en-001198"
$.hits.hits[2]._id:
  - golden: "en-001296"
  + actual: "en-000655"
$.hits.hits[2]._score:
  - golden: 3.9390578
  + actual: 7.13351
$.hits.hits[2]._source.doc_id:
  - golden: "en-001296"
  + actual: "en-000655"
$.hits.hits[2].sort[0]:
  - golden: 3.9390578
  + actual: 7.13351
$.hits.hits[2].sort[1]:
  - golden: "en-001296"
  + actual: "en-000655"
$.hits.hits[3]._id:
  - golden: "en-000268"
  + actual: "en-003233"
$.hits.hits[3]._score:
  - golden: 3.758317
  + actual: 7.015982
$.hits.hits[3]._source.doc_id:
  - golden: "en-000268"
  + actual: "en-003233"
$.hits.hits[3].sort[0]:
  - golden: 3.758317
  + actual: 7.015982
$.hits.hits[3].sort[1]:
  - golden: "en-000268"
  + actual: "en-003233"
$.hits.hits[4]._score:
  - golden: 3.758317
  + actual: 6.947011
$.hits.hits[4].sort[0]:
  - golden: 3.758317
  + actual: 6.947011
$.hits.hits[5]._id:
  - golden: "en-001198"
  + actual: "en-000268"
$.hits.hits[5]._score:
  - golden: 3.7038536
  + actual: 6.84496
$.hits.hits[5]._source.doc_id:
  - golden: "en-001198"
  + actual: "en-000268"
$.hits.hits[5].sort[0]:
  - golden: 3.7038536
  + actual: 6.84496
$.hits.hits[5].sort[1]:
  - golden: "en-001198"
  + actual: "en-000268"
$.hits.hits[6]._id:
  - golden: "en-002665"
  + actual: "en-001296"
$.hits.hits[6]._score:
  - golden: 3.7021286
  + actual: 6.721214
$.hits.hits[6]._source.doc_id:
  - golden: "en-002665"
  + actual: "en-001296"
$.hits.hits[6].sort[0]:
  - golden: 3.7021286
  + actual: 6.721214
$.hits.hits[6].sort[1]:
  - golden: "en-002665"
  + actual: "en-001296"
$.hits.hits[7]._id:
  - golden: "en-001039"
  + actual: "en-002665"
```

### ml_ko_match_0

Файл: `queries/384_ml_ko_match_0.json`, различий: 70

```diff
$.hits.hits[0]._id:
  - golden: "hs24-0232946"
  + actual: "hs24-0109369"
$.hits.hits[0]._score:
  - golden: 6.958394
  + actual: 2.6926365
$.hits.hits[0]._source.desc_ko:
  - golden: "심장내과 지역 심장내과"
  + actual: "심장내과 심장내과 심장내과 지표 의사"
$.hits.hits[0]._source.doc_id:
  - golden: "hs24-0232946"
  + actual: "hs24-0109369"
$.hits.hits[0].highlight.desc_ko[0]:
  - golden: "\u003cem\u003e심장\u003c/em\u003e\u003cem\u003e내과\u003c/em\u003e 지역 \u003cem\u003e심장\u003c/em\u003e\u003cem\u003e내과\u003c/em\u003e"
  + actual: "\u003cem\u003e심장내과\u003c/em\u003e \u003cem\u003e심장내과\u003c/em\u003e \u003cem\u003e심장내과\u003c/em\u003e 지표 의사"
$.hits.hits[0].sort[0]:
  - golden: 6.958394
  + actual: 2.6926365
$.hits.hits[0].sort[1]:
  - golden: "hs24-0232946"
  + actual: "hs24-0109369"
$.hits.hits[1]._id:
  - golden: "hs24-0307535"
  + actual: "hs24-0270333"
$.hits.hits[1]._score:
  - golden: 6.958394
  + actual: 2.6926365
$.hits.hits[1]._source.desc_ko:
  - golden: "심장내과 지역 심장내과"
  + actual: "심장내과 심장내과 연간 심장내과 추적"
$.hits.hits[1]._source.doc_id:
  - golden: "hs24-0307535"
  + actual: "hs24-0270333"
$.hits.hits[1].highlight.desc_ko[0]:
  - golden: "\u003cem\u003e심장\u003c/em\u003e\u003cem\u003e내과\u003c/em\u003e 지역 \u003cem\u003e심장\u003c/em\u003e\u003cem\u003e내과\u003c/em\u003e"
  + actual: "\u003cem\u003e심장내과\u003c/em\u003e \u003cem\u003e심장내과\u003c/em\u003e 연간 \u003cem\u003e심장내과\u003c/em\u003e 추적"
$.hits.hits[1].sort[0]:
  - golden: 6.958394
  + actual: 2.6926365
$.hits.hits[1].sort[1]:
  - golden: "hs24-0307535"
  + actual: "hs24-0270333"
$.hits.hits[2]._id:
  - golden: "hs24-0326527"
  + actual: "hs24-0027938"
$.hits.hits[2]._score:
  - golden: 6.425618
  + actual: 2.6393082
$.hits.hits[2]._source.desc_ko:
  - golden: "검진 건강 심장내과 지역 심장내과"
  + actual: "진료 심장내과 심장내과"
$.hits.hits[2]._source.doc_id:
  - golden: "hs24-0326527"
  + actual: "hs24-0027938"
$.hits.hits[2].highlight.desc_ko[0]:
  - golden: "검진 건강 \u003cem\u003e심장\u003c/em\u003e\u003cem\u003e내과\u003c/em\u003e 지역 \u003cem\u003e심장\u003c/em\u003e\u003cem\u003e내과\u003c/em\u003e"
  + actual: "진료 \u003cem\u003e심장내과\u003c/em\u003e \u003cem\u003e심장내과\u003c/em\u003e"
$.hits.hits[2].sort[0]:
  - golden: 6.425618
  + actual: 2.6393082
$.hits.hits[2].sort[1]:
  - golden: "hs24-0326527"
  + actual: "hs24-0027938"
$.hits.hits[3]._id:
  - golden: "hs24-0344186"
  + actual: "hs24-0037764"
$.hits.hits[3]._score:
  - golden: 6.425618
  + actual: 2.6393082
$.hits.hits[3]._source.desc_ko:
  - golden: "심장내과 병원 지역 지역 심장내과"
  + actual: "심장내과 심장내과 혈압"
$.hits.hits[3]._source.doc_id:
  - golden: "hs24-0344186"
  + actual: "hs24-0037764"
$.hits.hits[3].highlight.desc_ko[0]:
  - golden: "\u003cem\u003e심장\u003c/em\u003e\u003cem\u003e내과\u003c/em\u003e 병원 지역 지역 \u003cem\u003e심장\u003c/em\u003e\u003cem\u003e내과\u003c/em\u003e"
  + actual: "\u003cem\u003e심장내과\u003c/em\u003e \u003cem\u003e심장내과\u003c/em\u003e 혈압"
$.hits.hits[3].sort[0]:
  - golden: 6.425618
  + actual: 2.6393082
$.hits.hits[3].sort[1]:
  - golden: "hs24-0344186"
  + actual: "hs24-0037764"
$.hits.hits[4]._id:
  - golden: "hs24-0089399"
  + actual: "hs24-0039854"
$.hits.hits[4]._score:
  - golden: 6.188697
  + actual: 2.6393082
```

### ml_ko_phrase_0

Файл: `queries/385_ml_ko_phrase_0.json`, различий: 56

```diff
$.hits.hits[0]._score:
  - golden: 6.3584776
  + actual: 4.185933
$.hits.hits[0].sort[0]:
  - golden: 6.3584776
  + actual: 4.185933
$.hits.hits[1]._id:
  - golden: "hs24-0022348"
  + actual: "hs24-0005617"
$.hits.hits[1]._score:
  - golden: 6.3584776
  + actual: 4.185933
$.hits.hits[1]._source.desc_ko:
  - golden: "백신 심장내과 서비스"
  + actual: "심장내과 서비스 당뇨병"
$.hits.hits[1]._source.doc_id:
  - golden: "hs24-0022348"
  + actual: "hs24-0005617"
$.hits.hits[1].sort[0]:
  - golden: 6.3584776
  + actual: 4.185933
$.hits.hits[1].sort[1]:
  - golden: "hs24-0022348"
  + actual: "hs24-0005617"
$.hits.hits[2]._id:
  - golden: "hs24-0033825"
  + actual: "hs24-0022348"
$.hits.hits[2]._score:
  - golden: 6.3584776
  + actual: 4.185933
$.hits.hits[2]._source.desc_ko:
  - golden: "심장내과 서비스 지역"
  + actual: "백신 심장내과 서비스"
$.hits.hits[2]._source.doc_id:
  - golden: "hs24-0033825"
  + actual: "hs24-0022348"
$.hits.hits[2].sort[0]:
  - golden: 6.3584776
  + actual: 4.185933
$.hits.hits[2].sort[1]:
  - golden: "hs24-0033825"
  + actual: "hs24-0022348"
$.hits.hits[3]._id:
  - golden: "hs24-0050917"
  + actual: "hs24-0033825"
$.hits.hits[3]._score:
  - golden: 6.3584776
  + actual: 4.185933
$.hits.hits[3]._source.desc_ko:
  - golden: "심장내과 서비스 접종"
  + actual: "심장내과 서비스 지역"
$.hits.hits[3]._source.doc_id:
  - golden: "hs24-0050917"
  + actual: "hs24-0033825"
$.hits.hits[3].sort[0]:
  - golden: 6.3584776
  + actual: 4.185933
$.hits.hits[3].sort[1]:
  - golden: "hs24-0050917"
  + actual: "hs24-0033825"
$.hits.hits[4]._id:
  - golden: "hs24-0058682"
  + actual: "hs24-0050917"
$.hits.hits[4]._score:
  - golden: 6.3584776
  + actual: 4.185933
$.hits.hits[4]._source.desc_ko:
  - golden: "심장내과 서비스 진료"
  + actual: "심장내과 서비스 접종"
$.hits.hits[4]._source.doc_id:
  - golden: "hs24-0058682"
  + actual: "hs24-0050917"
$.hits.hits[4].sort[0]:
  - golden: 6.3584776
  + actual: 4.185933
$.hits.hits[4].sort[1]:
  - golden: "hs24-0058682"
  + actual: "hs24-0050917"
$.hits.hits[5]._id:
  - golden: "hs24-0108552"
  + actual: "hs24-0058494"
$.hits.hits[5]._score:
  - golden: 6.3584776
  + actual: 4.185933
$.hits.hits[5]._source.desc_ko:
  - golden: "혈액 심장내과 서비스"
  + actual: "소아과 심장내과 서비스"
$.hits.hits[5]._source.doc_id:
  - golden: "hs24-0108552"
  + actual: "hs24-0058494"
```

### ml_ko_match_1

Файл: `queries/386_ml_ko_match_1.json`, различий: 71

```diff
$.hits.hits[0]._id:
  - golden: "en-000937"
  + actual: "en-002597"
$.hits.hits[0]._score:
  - golden: 3.065059
  + actual: 2.7378066
$.hits.hits[0]._source.desc_ko:
  - golden: "암 환자 일차"
  + actual: "접종 일차 일차 일차"
$.hits.hits[0]._source.doc_id:
  - golden: "en-000937"
  + actual: "en-002597"
$.hits.hits[0].highlight.desc_ko[0]:
  - golden: "암 환자 \u003cem\u003e일차\u003c/em\u003e"
  + actual: "접종 \u003cem\u003e일차\u003c/em\u003e \u003cem\u003e일차\u003c/em\u003e \u003cem\u003e일차\u003c/em\u003e"
$.hits.hits[0].sort[0]:
  - golden: 3.065059
  + actual: 2.7378066
$.hits.hits[0].sort[1]:
  - golden: "en-000937"
  + actual: "en-002597"
$.hits.hits[1]._id:
  - golden: "en-002882"
  + actual: "en-001801"
$.hits.hits[1]._score:
  - golden: 3.065059
  + actual: 2.3506198
$.hits.hits[1]._source.desc_ko:
  - golden: "일차 제공자 품질"
  + actual: "일차 일차 혈액 네트워크 제공자"
$.hits.hits[1]._source.doc_id:
  - golden: "en-002882"
  + actual: "en-001801"
$.hits.hits[1].highlight.desc_ko[0]:
  - golden: "\u003cem\u003e일차\u003c/em\u003e 제공자 품질"
  + actual: "\u003cem\u003e일차\u003c/em\u003e \u003cem\u003e일차\u003c/em\u003e 혈액 네트워크 제공자"
$.hits.hits[1].sort[0]:
  - golden: 3.065059
  + actual: 2.3506198
$.hits.hits[1].sort[1]:
  - golden: "en-002882"
  + actual: "en-001801"
$.hits.hits[2]._id:
  - golden: "en-003666"
  + actual: "en-002467"
$.hits.hits[2]._score:
  - golden: 3.0084207
  + actual: 2.3506198
$.hits.hits[2]._source.desc_ko:
  - golden: "일차 추적 일차 추적 혈액 지역 혈압 병원 지역"
  + actual: "혈압 일차 일차 지역 접종"
$.hits.hits[2]._source.doc_id:
  - golden: "en-003666"
  + actual: "en-002467"
$.hits.hits[2].highlight.desc_ko[0]:
  - golden: "\u003cem\u003e일차\u003c/em\u003e 추적 \u003cem\u003e일차\u003c/em\u003e 추적 혈액 지역 혈압 병원 지역"
  + actual: "혈압 \u003cem\u003e일차\u003c/em\u003e \u003cem\u003e일차\u003c/em\u003e 지역 접종"
$.hits.hits[2].sort[0]:
  - golden: 3.0084207
  + actual: 2.3506198
$.hits.hits[2].sort[1]:
  - golden: "en-003666"
  + actual: "en-002467"
$.hits.hits[3]._id:
  - golden: "en-000183"
  + actual: "en-004084"
$.hits.hits[3]._score:
  - golden: 2.857337
  + actual: 2.1514454
$.hits.hits[3]._source.desc_ko:
  - golden: "추적 일차 접종 지역"
  + actual: "센터 일차 지표 연간 순응도 서비스 일차"
$.hits.hits[3]._source.doc_id:
  - golden: "en-000183"
  + actual: "en-004084"
$.hits.hits[3].highlight.desc_ko[0]:
  - golden: "추적 \u003cem\u003e일차\u003c/em\u003e 접종 지역"
  + actual: "센터 \u003cem\u003e일차\u003c/em\u003e 지표 연간 순응도 서비스 \u003cem\u003e일차\u003c/em\u003e"
$.hits.hits[3].sort[0]:
  - golden: 2.857337
  + actual: 2.1514454
$.hits.hits[3].sort[1]:
  - golden: "en-000183"
  + actual: "en-004084"
$.hits.hits[4]._id:
  - golden: "en-001440"
  + actual: "en-002231"
$.hits.hits[4]._score:
  - golden: 2.857337
  + actual: 2.064001
```

### ml_ko_phrase_1

Файл: `queries/387_ml_ko_phrase_1.json`, различий: 14

```diff
$.hits.hits.length:
  - golden: 4
  + actual: 9
$.hits.hits[0]._score:
  - golden: 6.763556
  + actual: 3.8527913
$.hits.hits[0].sort[0]:
  - golden: 6.763556
  + actual: 3.8527913
$.hits.hits[1]._score:
  - golden: 6.0017056
  + actual: 3.3519297
$.hits.hits[1].sort[0]:
  - golden: 6.0017056
  + actual: 3.3519297
$.hits.hits[2]._id:
  - golden: "en-004836"
  + actual: "en-002458"
$.hits.hits[2]._score:
  - golden: 5.134223
  + actual: 3.147352
$.hits.hits[2]._source.desc_ko:
  - golden: "일차 의사 추적 지역 제공자 혈압 당뇨병 암"
  + actual: "심장내과 제공자 관리 진료 일차 의사 의사"
$.hits.hits[2]._source.doc_id:
  - golden: "en-004836"
  + actual: "en-002458"
$.hits.hits[2].sort[0]:
  - golden: 5.134223
  + actual: 3.147352
$.hits.hits[2].sort[1]:
  - golden: "en-004836"
  + actual: "en-002458"
$.hits.hits[3]._score:
  - golden: 4.8982277
  + actual: 2.96631
$.hits.hits[3].sort[0]:
  - golden: 4.8982277
  + actual: 2.96631
$.hits.total.value:
  - golden: 4
  + actual: 9
```

### ml_ko_match_2

Файл: `queries/388_ml_ko_match_2.json`, различий: 55

```diff
$.hits.hits[0]._score:
  - golden: 2.5506988
  + actual: 2.5464866
$.hits.hits[0].sort[0]:
  - golden: 2.5506988
  + actual: 2.5464866
$.hits.hits[1]._id:
  - golden: "rm-001743"
  + actual: "rm-000565"
$.hits.hits[1]._score:
  - golden: 2.5071387
  + actual: 2.4423892
$.hits.hits[1]._source.desc_ko:
  - golden: "결과 환자 혈액"
  + actual: "혈액 응급실 혈액 검진 방문 접종 접종 환자"
$.hits.hits[1]._source.doc_id:
  - golden: "rm-001743"
  + actual: "rm-000565"
$.hits.hits[1].highlight.desc_ko[0]:
  - golden: "결과 환자 \u003cem\u003e혈액\u003c/em\u003e"
  + actual: "\u003cem\u003e혈액\u003c/em\u003e 응급실 \u003cem\u003e혈액\u003c/em\u003e 검진 방문 접종 접종 환자"
$.hits.hits[1].sort[0]:
  - golden: 2.5071387
  + actual: 2.4423892
$.hits.hits[1].sort[1]:
  - golden: "rm-001743"
  + actual: "rm-000565"
$.hits.hits[2]._id:
  - golden: "rm-000565"
  + actual: "rm-001743"
$.hits.hits[2]._score:
  - golden: 2.4593382
  + actual: 2.4277716
$.hits.hits[2]._source.desc_ko:
  - golden: "혈액 응급실 혈액 검진 방문 접종 접종 환자"
  + actual: "결과 환자 혈액"
$.hits.hits[2]._source.doc_id:
  - golden: "rm-000565"
  + actual: "rm-001743"
$.hits.hits[2].highlight.desc_ko[0]:
  - golden: "\u003cem\u003e혈액\u003c/em\u003e 응급실 \u003cem\u003e혈액\u003c/em\u003e 검진 방문 접종 접종 환자"
  + actual: "결과 환자 \u003cem\u003e혈액\u003c/em\u003e"
$.hits.hits[2].sort[0]:
  - golden: 2.4593382
  + actual: 2.4277716
$.hits.hits[2].sort[1]:
  - golden: "rm-000565"
  + actual: "rm-001743"
$.hits.hits[3]._score:
  - golden: 2.2949386
  + actual: 2.2577968
$.hits.hits[3].sort[0]:
  - golden: 2.2949386
  + actual: 2.2577968
$.hits.hits[4]._score:
  - golden: 2.2949386
  + actual: 2.2577968
$.hits.hits[4].sort[0]:
  - golden: 2.2949386
  + actual: 2.2577968
$.hits.hits[5]._id:
  - golden: "rm-000931"
  + actual: "rm-002169"
$.hits.hits[5]._score:
  - golden: 2.2740352
  + actual: 2.2453
$.hits.hits[5]._source.desc_ko:
  - golden: "혈액 혈액 방문"
  + actual: "혈액 당뇨병 네트워크 제공자"
$.hits.hits[5]._source.doc_id:
  - golden: "rm-000931"
  + actual: "rm-002169"
$.hits.hits[5].highlight.desc_ko[0]:
  - golden: "\u003cem\u003e혈액\u003c/em\u003e \u003cem\u003e혈액\u003c/em\u003e 방문"
  + actual: "\u003cem\u003e혈액\u003c/em\u003e 당뇨병 네트워크 제공자"
$.hits.hits[5].sort[0]:
  - golden: 2.2740352
  + actual: 2.2453
$.hits.hits[5].sort[1]:
  - golden: "rm-000931"
  + actual: "rm-002169"
$.hits.hits[6]._id:
  - golden: "rm-001318"
  + actual: "rm-000931"
$.hits.hits[6]._score:
  - golden: 2.187623
  + actual: 2.2240307
$.hits.hits[6]._source.desc_ko:
  - golden: "방문 혈액 순응도 암 건강"
  + actual: "혈액 혈액 방문"
```

### ml_ko_phrase_2

Файл: `queries/389_ml_ko_phrase_2.json`, различий: 10

```diff
$.hits.hits[0]._score:
  - golden: 3.0451193
  + actual: 3.060548
$.hits.hits[0].sort[0]:
  - golden: 3.0451193
  + actual: 3.060548
$.hits.hits[1]._score:
  - golden: 1.834084
  + actual: 2.256013
$.hits.hits[1].sort[0]:
  - golden: 1.834084
  + actual: 2.256013
$.hits.hits[2]._score:
  - golden: 1.7533078
  + actual: 1.629744
$.hits.hits[2].sort[0]:
  - golden: 1.7533078
  + actual: 1.629744
$.hits.hits[3]._score:
  - golden: 1.5943661
  + actual: 1.4725375
$.hits.hits[3].sort[0]:
  - golden: 1.5943661
  + actual: 1.4725375
$.hits.hits[4]._score:
  - golden: 1.5943661
  + actual: 1.4725375
$.hits.hits[4].sort[0]:
  - golden: 1.5943661
  + actual: 1.4725375
```

### ml_hi_keyword_agg

Файл: `queries/415_ml_hi_keyword_agg.json`, различий: 0

Ошибка: `Post "http://localhost:30920/hedis_scorecard_*/_search": EOF`

### ml_th_match_0

Файл: `queries/416_ml_th_match_0.json`, различий: 61

```diff
$.hits.hits[0]._score:
  - golden: 2.9535968
  + actual: 3.7938385
$.hits.hits[0].sort[0]:
  - golden: 2.9535968
  + actual: 3.7938385
$.hits.hits[1]._score:
  - golden: 2.867287
  + actual: 3.5803277
$.hits.hits[1].sort[0]:
  - golden: 2.867287
  + actual: 3.5803277
$.hits.hits[2]._id:
  - golden: "hs24-0172541"
  + actual: "hs24-0233107"
$.hits.hits[2]._score:
  - golden: 2.867287
  + actual: 3.5803277
$.hits.hits[2]._source.desc_th:
  - golden: "มะเร็งมะเร็งมะเร็งฉุกเฉิน"
  + actual: "มะเร็ง มะเร็ง เยี่ยม มะเร็ง"
$.hits.hits[2]._source.doc_id:
  - golden: "hs24-0172541"
  + actual: "hs24-0233107"
$.hits.hits[2].highlight.desc_th[0]:
  - golden: "\u003cem\u003eมะเร็ง\u003c/em\u003e\u003cem\u003eมะเร็ง\u003c/em\u003e\u003cem\u003eมะเร็ง\u003c/em\u003eฉุกเฉิน"
  + actual: "\u003cem\u003eมะเร็ง\u003c/em\u003e \u003cem\u003eมะเร็ง\u003c/em\u003e เยี่ยม \u003cem\u003eมะเร็ง\u003c/em\u003e"
$.hits.hits[2].sort[0]:
  - golden: 2.867287
  + actual: 3.5803277
$.hits.hits[2].sort[1]:
  - golden: "hs24-0172541"
  + actual: "hs24-0233107"
$.hits.hits[3]._id:
  - golden: "hs24-0233107"
  + actual: "hs24-0318570"
$.hits.hits[3]._score:
  - golden: 2.867287
  + actual: 3.3895683
$.hits.hits[3]._source.desc_th:
  - golden: "มะเร็ง มะเร็ง เยี่ยม มะเร็ง"
  + actual: "มะเร็ง มะเร็ง ภูมิภาค ฉีด มะเร็ง"
$.hits.hits[3]._source.doc_id:
  - golden: "hs24-0233107"
  + actual: "hs24-0318570"
$.hits.hits[3].highlight.desc_th[0]:
  - golden: "\u003cem\u003eมะเร็ง\u003c/em\u003e \u003cem\u003eมะเร็ง\u003c/em\u003e เยี่ยม \u003cem\u003eมะเร็ง\u003c/em\u003e"
  + actual: "\u003cem\u003eมะเร็ง\u003c/em\u003e \u003cem\u003eมะเร็ง\u003c/em\u003e ภูมิภาค ฉีด \u003cem\u003eมะเร็ง\u003c/em\u003e"
$.hits.hits[3].sort[0]:
  - golden: 2.867287
  + actual: 3.3895683
$.hits.hits[3].sort[1]:
  - golden: "hs24-0233107"
  + actual: "hs24-0318570"
$.hits.hits[4]._id:
  - golden: "hs24-0163852"
  + actual: "hs24-0015180"
$.hits.hits[4]._score:
  - golden: 2.7858782
  + actual: 3.366991
$.hits.hits[4]._source.desc_th:
  - golden: "มะเร็งมะเร็งมะเร็งฉีดชุมชน"
  + actual: "บริการ มะเร็ง มะเร็ง"
$.hits.hits[4]._source.doc_id:
  - golden: "hs24-0163852"
  + actual: "hs24-0015180"
$.hits.hits[4].highlight.desc_th[0]:
  - golden: "\u003cem\u003eมะเร็ง\u003c/em\u003e\u003cem\u003eมะเร็ง\u003c/em\u003e\u003cem\u003eมะเร็ง\u003c/em\u003eฉีดชุมชน"
  + actual: "บริการ \u003cem\u003eมะเร็ง\u003c/em\u003e \u003cem\u003eมะเร็ง\u003c/em\u003e"
$.hits.hits[4].sort[0]:
  - golden: 2.7858782
  + actual: 3.366991
$.hits.hits[4].sort[1]:
  - golden: "hs24-0163852"
  + actual: "hs24-0015180"
$.hits.hits[5]._id:
  - golden: "hs24-0318570"
  + actual: "hs24-0049811"
$.hits.hits[5]._score:
  - golden: 2.7858782
  + actual: 3.366991
$.hits.hits[5]._source.desc_th:
  - golden: "มะเร็ง มะเร็ง ภูมิภาค ฉีด มะเร็ง"
  + actual: "ผู้ป่วย มะเร็ง มะเร็ง"
$.hits.hits[5]._source.doc_id:
  - golden: "hs24-0318570"
  + actual: "hs24-0049811"
$.hits.hits[5].highlight.desc_th[0]:
  - golden: "\u003cem\u003eมะเร็ง\u003c/em\u003e \u003cem\u003eมะเร็ง\u003c/em\u003e ภูมิภาค ฉีด \u003cem\u003eมะเร็ง\u003c/em\u003e"
  + actual: "ผู้ป่วย \u003cem\u003eมะเร็ง\u003c/em\u003e \u003cem\u003eมะเร็ง\u003c/em\u003e"
```

### ml_th_phrase_0

Файл: `queries/417_ml_th_phrase_0.json`, различий: 53

```diff
$.hits.hits[0]._score:
  - golden: 4.397958
  + actual: 5.0365763
$.hits.hits[0].sort[0]:
  - golden: 4.397958
  + actual: 5.0365763
$.hits.hits[1]._score:
  - golden: 4.397958
  + actual: 5.0365763
$.hits.hits[1].sort[0]:
  - golden: 4.397958
  + actual: 5.0365763
$.hits.hits[2]._id:
  - golden: "hs24-0170869"
  + actual: "hs24-0151902"
$.hits.hits[2]._score:
  - golden: 4.397958
  + actual: 5.0365763
$.hits.hits[2]._source.desc_th:
  - golden: "มะเร็งหัวใจบริการ"
  + actual: "ตัวชี้วัด มะเร็ง หัวใจ"
$.hits.hits[2]._source.doc_id:
  - golden: "hs24-0170869"
  + actual: "hs24-0151902"
$.hits.hits[2].sort[0]:
  - golden: 4.397958
  + actual: 5.0365763
$.hits.hits[2].sort[1]:
  - golden: "hs24-0170869"
  + actual: "hs24-0151902"
$.hits.hits[3]._id:
  - golden: "hs24-0208403"
  + actual: "hs24-0347575"
$.hits.hits[3]._score:
  - golden: 4.397958
  + actual: 5.0365763
$.hits.hits[3]._source.desc_th:
  - golden: "มะเร็งหัวใจยา"
  + actual: "มะเร็ง หัวใจ มะเร็ง"
$.hits.hits[3]._source.doc_id:
  - golden: "hs24-0208403"
  + actual: "hs24-0347575"
$.hits.hits[3].sort[0]:
  - golden: 4.397958
  + actual: 5.0365763
$.hits.hits[3].sort[1]:
  - golden: "hs24-0208403"
  + actual: "hs24-0347575"
$.hits.hits[4]._id:
  - golden: "hs24-0233288"
  + actual: "hs24-0395171"
$.hits.hits[4]._score:
  - golden: 4.397958
  + actual: 5.0365763
$.hits.hits[4]._source.desc_th:
  - golden: "มะเร็งหัวใจแพทย์"
  + actual: "เบาหวาน มะเร็ง หัวใจ"
$.hits.hits[4]._source.doc_id:
  - golden: "hs24-0233288"
  + actual: "hs24-0395171"
$.hits.hits[4].sort[0]:
  - golden: 4.397958
  + actual: 5.0365763
$.hits.hits[4].sort[1]:
  - golden: "hs24-0233288"
  + actual: "hs24-0395171"
$.hits.hits[5]._id:
  - golden: "hs24-0269067"
  + actual: "hs24-0047401"
$.hits.hits[5]._score:
  - golden: 4.397958
  + actual: 4.5021396
$.hits.hits[5]._source.desc_th:
  - golden: "มะเร็งหัวใจฉุกเฉิน"
  + actual: "ผู้ให้บริการ มะเร็ง หัวใจ ยา"
$.hits.hits[5]._source.doc_id:
  - golden: "hs24-0269067"
  + actual: "hs24-0047401"
$.hits.hits[5].sort[0]:
  - golden: 4.397958
  + actual: 4.5021396
$.hits.hits[5].sort[1]:
  - golden: "hs24-0269067"
  + actual: "hs24-0047401"
$.hits.hits[6]._id:
  - golden: "hs24-0347575"
  + actual: "hs24-0053830"
$.hits.hits[6]._score:
  - golden: 4.397958
  + actual: 4.5021396
```

### ml_th_match_1

Файл: `queries/418_ml_th_match_1.json`, различий: 71

```diff
$.hits.hits[0]._id:
  - golden: "en-001219"
  + actual: "en-004919"
$.hits.hits[0]._score:
  - golden: 3.7168384
  + actual: 2.8330405
$.hits.hits[0]._source.desc_th:
  - golden: "ผู้ป่วยควบคุมมะเร็งผู้ป่วยมะเร็งประจำปีผู้ป่วยคัดกรอง"
  + actual: "เยี่ยม ผู้ป่วย ความดัน เยี่ยม สุขภาพ ผู้ป่วย"
$.hits.hits[0]._source.doc_id:
  - golden: "en-001219"
  + actual: "en-004919"
$.hits.hits[0].highlight.desc_th[0]:
  - golden: "\u003cem\u003eผู้\u003c/em\u003e\u003cem\u003eป่วย\u003c/em\u003eควบคุมมะเร็ง\u003cem\u003eผู้\u003c/em\u003e\u003cem\u003eป่วย\u003c/em\u003eมะเร็งประจำปี\u003cem\u003eผู้\u003c/em\u003e\u003cem\u003eป่วย\u…
  + actual: "เยี่ยม \u003cem\u003eผู้ป่วย\u003c/em\u003e ความดัน เยี่ยม สุขภาพ \u003cem\u003eผู้ป่วย\u003c/em\u003e"
$.hits.hits[0].sort[0]:
  - golden: 3.7168384
  + actual: 2.8330405
$.hits.hits[0].sort[1]:
  - golden: "en-001219"
  + actual: "en-004919"
$.hits.hits[1]._id:
  - golden: "en-004919"
  + actual: "en-000688"
$.hits.hits[1]._score:
  - golden: 3.6855836
  + actual: 2.6588485
$.hits.hits[1]._source.desc_th:
  - golden: "เยี่ยม ผู้ป่วย ความดัน เยี่ยม สุขภาพ ผู้ป่วย"
  + actual: "ผู้ป่วย หัวใจ ผู้ป่วย ติดตาม เลือด เครือข่าย ยา"
$.hits.hits[1]._source.doc_id:
  - golden: "en-004919"
  + actual: "en-000688"
$.hits.hits[1].highlight.desc_th[0]:
  - golden: "เยี่ยม \u003cem\u003eผู้\u003c/em\u003e\u003cem\u003eป่วย\u003c/em\u003e ความดัน เยี่ยม สุขภาพ \u003cem\u003eผู้\u003c/em\u003e\u003cem\u003eป่วย\u003c/em\u003e"
  + actual: "\u003cem\u003eผู้ป่วย\u003c/em\u003e หัวใจ \u003cem\u003eผู้ป่วย\u003c/em\u003e ติดตาม เลือด เครือข่าย ยา"
$.hits.hits[1].sort[0]:
  - golden: 3.6855836
  + actual: 2.6588485
$.hits.hits[1].sort[1]:
  - golden: "en-004919"
  + actual: "en-000688"
$.hits.hits[2]._id:
  - golden: "en-004497"
  + actual: "en-001803"
$.hits.hits[2]._score:
  - golden: 3.5330524
  + actual: 2.6588485
$.hits.hits[2]._source.desc_th:
  - golden: "ผู้ให้บริการ มะเร็ง ผู้ป่วย"
  + actual: "ฉุกเฉิน การดูแล การดูแล ผู้ป่วย เครือข่าย คลินิก ผู้ป่วย"
$.hits.hits[2]._source.doc_id:
  - golden: "en-004497"
  + actual: "en-001803"
$.hits.hits[2].highlight.desc_th[0]:
  - golden: "\u003cem\u003eผู้\u003c/em\u003eให้บริการ มะเร็ง \u003cem\u003eผู้\u003c/em\u003e\u003cem\u003eป่วย\u003c/em\u003e"
  + actual: "ฉุกเฉิน การดูแล การดูแล \u003cem\u003eผู้ป่วย\u003c/em\u003e เครือข่าย คลินิก \u003cem\u003eผู้ป่วย\u003c/em\u003e"
$.hits.hits[2].sort[0]:
  - golden: 3.5330524
  + actual: 2.6588485
$.hits.hits[2].sort[1]:
  - golden: "en-004497"
  + actual: "en-001803"
$.hits.hits[3]._id:
  - golden: "en-000883"
  + actual: "en-002479"
$.hits.hits[3]._score:
  - golden: 3.4574103
  + actual: 2.6252208
$.hits.hits[3]._source.desc_th:
  - golden: "ผู้ให้บริการ คลินิก เบาหวาน เลือด ผู้ป่วย ยา ศูนย์ ผู้ป่วย ยา"
  + actual: "ควบคุม ฉุกเฉิน ผู้ป่วย"
$.hits.hits[3]._source.doc_id:
  - golden: "en-000883"
  + actual: "en-002479"
$.hits.hits[3].highlight.desc_th[0]:
  - golden: "\u003cem\u003eผู้\u003c/em\u003eให้บริการ คลินิก เบาหวาน เลือด \u003cem\u003eผู้\u003c/em\u003e\u003cem\u003eป่วย\u003c/em\u003e ยา ศูนย์ \u003cem\u003eผู้\u003c/em\u003e\u003cem\u003eป่วย\u003c/em…
  + actual: "ควบคุม ฉุกเฉิน \u003cem\u003eผู้ป่วย\u003c/em\u003e"
$.hits.hits[3].sort[0]:
  - golden: 3.4574103
  + actual: 2.6252208
$.hits.hits[3].sort[1]:
  - golden: "en-000883"
  + actual: "en-002479"
$.hits.hits[4]._id:
  - golden: "en-000602"
  + actual: "en-004497"
$.hits.hits[4]._score:
  - golden: 3.4472523
  + actual: 2.6252208
```

### ml_th_phrase_1

Файл: `queries/419_ml_th_phrase_1.json`, различий: 8

```diff
$.hits.hits.length:
  - golden: 4
  + actual: 3
$.hits.hits[0]._score:
  - golden: 3.6956286
  + actual: 3.162859
$.hits.hits[0].sort[0]:
  - golden: 3.6956286
  + actual: 3.162859
$.hits.hits[1]._score:
  - golden: 2.7608285
  + actual: 2.0476933
$.hits.hits[1].sort[0]:
  - golden: 2.7608285
  + actual: 2.0476933
$.hits.hits[2]._score:
  - golden: 2.188025
  + actual: 1.5830908
$.hits.hits[2].sort[0]:
  - golden: 2.188025
  + actual: 1.5830908
$.hits.total.value:
  - golden: 4
  + actual: 3
```

### ml_th_match_2

Файл: `queries/420_ml_th_match_2.json`, различий: 61

```diff
$.hits.hits[0]._score:
  - golden: 2.5284657
  + actual: 2.9374554
$.hits.hits[0].sort[0]:
  - golden: 2.5284657
  + actual: 2.9374554
$.hits.hits[1]._id:
  - golden: "rm-002142"
  + actual: "rm-002749"
$.hits.hits[1]._score:
  - golden: 2.436758
  + actual: 2.8212852
$.hits.hits[1]._source.desc_th:
  - golden: "เลือดยาศูนย์เบาหวานเบาหวานคลินิกคลินิก"
  + actual: "เบาหวาน ปฐมภูมิ มะเร็ง เบาหวาน เบาหวาน สุขภาพ หัวใจ"
$.hits.hits[1]._source.doc_id:
  - golden: "rm-002142"
  + actual: "rm-002749"
$.hits.hits[1].highlight.desc_th[0]:
  - golden: "เลือดยาศูนย์\u003cem\u003eเบาหวาน\u003c/em\u003e\u003cem\u003eเบาหวาน\u003c/em\u003eคลินิกคลินิก"
  + actual: "\u003cem\u003eเบาหวาน\u003c/em\u003e ปฐมภูมิ มะเร็ง \u003cem\u003eเบาหวาน\u003c/em\u003e \u003cem\u003eเบาหวาน\u003c/em\u003e สุขภาพ หัวใจ"
$.hits.hits[1].sort[0]:
  - golden: 2.436758
  + actual: 2.8212852
$.hits.hits[1].sort[1]:
  - golden: "rm-002142"
  + actual: "rm-002749"
$.hits.hits[2]._score:
  - golden: 2.3532047
  + actual: 2.3784761
$.hits.hits[2].sort[0]:
  - golden: 2.3532047
  + actual: 2.3784761
$.hits.hits[3]._id:
  - golden: "rm-002749"
  + actual: "rm-001065"
$.hits.hits[3]._score:
  - golden: 2.3522234
  + actual: 2.3203297
$.hits.hits[3]._source.desc_th:
  - golden: "เบาหวาน ปฐมภูมิ มะเร็ง เบาหวาน เบาหวาน สุขภาพ หัวใจ"
  + actual: "คลินิก การดูแล เบาหวาน"
$.hits.hits[3]._source.doc_id:
  - golden: "rm-002749"
  + actual: "rm-001065"
$.hits.hits[3].highlight.desc_th[0]:
  - golden: "\u003cem\u003eเบาหวาน\u003c/em\u003e ปฐมภูมิ มะเร็ง \u003cem\u003eเบาหวาน\u003c/em\u003e \u003cem\u003eเบาหวาน\u003c/em\u003e สุขภาพ หัวใจ"
  + actual: "คลินิก การดูแล \u003cem\u003eเบาหวาน\u003c/em\u003e"
$.hits.hits[3].sort[0]:
  - golden: 2.3522234
  + actual: 2.3203297
$.hits.hits[3].sort[1]:
  - golden: "rm-002749"
  + actual: "rm-001065"
$.hits.hits[4]._id:
  - golden: "rm-001699"
  + actual: "rm-001400"
$.hits.hits[4]._score:
  - golden: 2.0628428
  + actual: 2.2661226
$.hits.hits[4]._source.desc_th:
  - golden: "ฉุกเฉินควบคุมเบาหวาน"
  + actual: "คุณภาพ เบาหวาน ควบคุม ประจำปี"
$.hits.hits[4]._source.doc_id:
  - golden: "rm-001699"
  + actual: "rm-001400"
$.hits.hits[4].highlight.desc_th[0]:
  - golden: "ฉุกเฉินควบคุม\u003cem\u003eเบาหวาน\u003c/em\u003e"
  + actual: "คุณภาพ \u003cem\u003eเบาหวาน\u003c/em\u003e ควบคุม ประจำปี"
$.hits.hits[4].sort[0]:
  - golden: 2.0628428
  + actual: 2.2661226
$.hits.hits[4].sort[1]:
  - golden: "rm-001699"
  + actual: "rm-001400"
$.hits.hits[5]._id:
  - golden: "rm-001400"
  + actual: "rm-002278"
$.hits.hits[5]._score:
  - golden: 2.0203133
  + actual: 2.2661226
$.hits.hits[5]._source.desc_th:
  - golden: "คุณภาพ เบาหวาน ควบคุม ประจำปี"
  + actual: "ฉุกเฉิน สุขภาพ เบาหวาน ปฐมภูมิ"
$.hits.hits[5]._source.doc_id:
  - golden: "rm-001400"
  + actual: "rm-002278"
$.hits.hits[5].highlight.desc_th[0]:
  - golden: "คุณภาพ \u003cem\u003eเบาหวาน\u003c/em\u003e ควบคุม ประจำปี"
  + actual: "ฉุกเฉิน สุขภาพ \u003cem\u003eเบาหวาน\u003c/em\u003e ปฐมภูมิ"
```

### ml_th_phrase_2

Файл: `queries/421_ml_th_phrase_2.json`, различий: 4

```diff
$.hits.hits.length:
  - golden: 4
  + actual: 1
$.hits.hits[0]._score:
  - golden: 4.106388
  + actual: 4.532245
$.hits.hits[0].sort[0]:
  - golden: 4.106388
  + actual: 4.532245
$.hits.total.value:
  - golden: 4
  + actual: 1
```

### ml_th_icu

Файл: `queries/422_ml_th_icu.json`, различий: 48

```diff
$.hits.hits[0]._id:
  - golden: "en-004045"
  + actual: "en-003899"
$.hits.hits[0]._score:
  - golden: 8.137218
  + actual: 4.825392
$.hits.hits[0]._source.doc_id:
  - golden: "en-004045"
  + actual: "en-003899"
$.hits.hits[0].sort[0]:
  - golden: 8.137218
  + actual: 4.825392
$.hits.hits[0].sort[1]:
  - golden: "en-004045"
  + actual: "en-003899"
$.hits.hits[1]._score:
  - golden: 7.8126173
  + actual: 4.709445
$.hits.hits[1].sort[0]:
  - golden: 7.8126173
  + actual: 4.709445
$.hits.hits[2]._id:
  - golden: "en-004495"
  + actual: "en-004045"
$.hits.hits[2]._score:
  - golden: 7.6489553
  + actual: 4.4823914
$.hits.hits[2]._source.doc_id:
  - golden: "en-004495"
  + actual: "en-004045"
$.hits.hits[2].sort[0]:
  - golden: 7.6489553
  + actual: 4.4823914
$.hits.hits[2].sort[1]:
  - golden: "en-004495"
  + actual: "en-004045"
$.hits.hits[3]._id:
  - golden: "en-003899"
  + actual: "en-004495"
$.hits.hits[3]._score:
  - golden: 7.470973
  + actual: 4.1706104
$.hits.hits[3]._source.doc_id:
  - golden: "en-003899"
  + actual: "en-004495"
$.hits.hits[3].sort[0]:
  - golden: 7.470973
  + actual: 4.1706104
$.hits.hits[3].sort[1]:
  - golden: "en-003899"
  + actual: "en-004495"
$.hits.hits[4]._id:
  - golden: "en-001146"
  + actual: "en-001972"
$.hits.hits[4]._score:
  - golden: 7.0901628
  + actual: 3.6179483
$.hits.hits[4]._source.doc_id:
  - golden: "en-001146"
  + actual: "en-001972"
$.hits.hits[4].sort[0]:
  - golden: 7.0901628
  + actual: 3.6179483
$.hits.hits[4].sort[1]:
  - golden: "en-001146"
  + actual: "en-001972"
$.hits.hits[5]._id:
  - golden: "en-002898"
  + actual: "en-002287"
$.hits.hits[5]._score:
  - golden: 6.6672974
  + actual: 3.0712698
$.hits.hits[5]._source.doc_id:
  - golden: "en-002898"
  + actual: "en-002287"
$.hits.hits[5].sort[0]:
  - golden: 6.6672974
  + actual: 3.0712698
$.hits.hits[5].sort[1]:
  - golden: "en-002898"
  + actual: "en-002287"
$.hits.hits[6]._id:
  - golden: "en-000480"
  + actual: "en-003754"
$.hits.hits[6]._score:
  - golden: 6.537333
  + actual: 3.0712698
$.hits.hits[6]._source.doc_id:
  - golden: "en-000480"
  + actual: "en-003754"
```

### ml_mixed_match_0

Файл: `queries/448_ml_mixed_match_0.json`, различий: 60

```diff
$.hits.hits[0]._id:
  - golden: "hs24-0154738"
  + actual: "hs24-0226162"
$.hits.hits[0]._score:
  - golden: 6.03076
  + actual: 6.1639614
$.hits.hits[0]._source.desc_mixed:
  - golden: "vaccination תוצאה годовой 质量 vaccination"
  + actual: "acil center vaccination vaccination bölgesel"
$.hits.hits[0]._source.doc_id:
  - golden: "hs24-0154738"
  + actual: "hs24-0226162"
$.hits.hits[0].highlight.desc_mixed[0]:
  - golden: "\u003cem\u003evaccination\u003c/em\u003e תוצאה годовой 质量 \u003cem\u003evaccination\u003c/em\u003e"
  + actual: "acil center \u003cem\u003evaccination\u003c/em\u003e \u003cem\u003evaccination\u003c/em\u003e bölgesel"
$.hits.hits[0].sort[0]:
  - golden: 6.03076
  + actual: 6.1639614
$.hits.hits[0].sort[1]:
  - golden: "hs24-0154738"
  + actual: "hs24-0226162"
$.hits.hits[1]._id:
  - golden: "hs24-0226162"
  + actual: "hs24-0154738"
$.hits.hits[1]._score:
  - golden: 6.03076
  + actual: 5.922551
$.hits.hits[1]._source.desc_mixed:
  - golden: "acil center vaccination vaccination bölgesel"
  + actual: "vaccination תוצאה годовой 质量 vaccination"
$.hits.hits[1]._source.doc_id:
  - golden: "hs24-0226162"
  + actual: "hs24-0154738"
$.hits.hits[1].highlight.desc_mixed[0]:
  - golden: "acil center \u003cem\u003evaccination\u003c/em\u003e \u003cem\u003evaccination\u003c/em\u003e bölgesel"
  + actual: "\u003cem\u003evaccination\u003c/em\u003e תוצאה годовой 质量 \u003cem\u003evaccination\u003c/em\u003e"
$.hits.hits[1].sort[0]:
  - golden: 6.03076
  + actual: 5.922551
$.hits.hits[1].sort[1]:
  - golden: "hs24-0226162"
  + actual: "hs24-0154738"
$.hits.hits[2]._score:
  - golden: 5.7754707
  + actual: 5.922551
$.hits.hits[2].sort[0]:
  - golden: 5.7754707
  + actual: 5.922551
$.hits.hits[3]._score:
  - golden: 5.540917
  + actual: 5.699338
$.hits.hits[3].sort[0]:
  - golden: 5.540917
  + actual: 5.699338
$.hits.hits[4]._id:
  - golden: "hs24-0395920"
  + actual: "hs24-0325395"
$.hits.hits[4]._score:
  - golden: 5.540917
  + actual: 5.492339
$.hits.hits[4]._source.desc_mixed:
  - golden: "vaccination 検診 糖尿病 건강 תוצאה 地域 vaccination"
  + actual: "vaccination ראשוני ネットワーク regional Diabetes 품질 Arzt vaccination"
$.hits.hits[4]._source.doc_id:
  - golden: "hs24-0395920"
  + actual: "hs24-0325395"
$.hits.hits[4].highlight.desc_mixed[0]:
  - golden: "\u003cem\u003evaccination\u003c/em\u003e 検診 糖尿病 건강 תוצאה 地域 \u003cem\u003evaccination\u003c/em\u003e"
  + actual: "\u003cem\u003evaccination\u003c/em\u003e ראשוני ネットワーク regional Diabetes 품질 Arzt \u003cem\u003evaccination\u003c/em\u003e"
$.hits.hits[4].sort[0]:
  - golden: 5.540917
  + actual: 5.492339
$.hits.hits[4].sort[1]:
  - golden: "hs24-0395920"
  + actual: "hs24-0325395"
$.hits.hits[5]._id:
  - golden: "hs24-0325395"
  + actual: "hs24-0008848"
$.hits.hits[5]._score:
  - golden: 5.3246717
  + actual: 5.3851943
$.hits.hits[5]._source.desc_mixed:
  - golden: "vaccination ראשוני ネットワーク regional Diabetes 품질 Arzt vaccination"
  + actual: "vaccination अनुवर्ती приёмный"
$.hits.hits[5]._source.doc_id:
  - golden: "hs24-0325395"
  + actual: "hs24-0008848"
$.hits.hits[5].highlight.desc_mixed[0]:
  - golden: "\u003cem\u003evaccination\u003c/em\u003e ראשוני ネットワーク regional Diabetes 품질 Arzt \u003cem\u003evaccination\u003c/em\u003e"
  + actual: "\u003cem\u003evaccination\u003c/em\u003e अनुवर्ती приёмный"
```

### ml_mixed_match_1

Файл: `queries/450_ml_mixed_match_1.json`, различий: 37

```diff
$.hits.hits[0]._id:
  - golden: "en-004003"
  + actual: "en-004642"
$.hits.hits[0]._score:
  - golden: 4.156245
  + actual: 4.345391
$.hits.hits[0]._source.desc_mixed:
  - golden: "服薬 Arzt خدمة ภูมิภาค İstanbul kalite сеть pediatric"
  + actual: "मधुमेह जांच quality 일차 خدمة помощь เยี่ยม Straße"
$.hits.hits[0]._source.doc_id:
  - golden: "en-004003"
  + actual: "en-004642"
$.hits.hits[0].highlight.desc_mixed[0]:
  - golden: "服薬 Arzt \u003cem\u003eخدمة\u003c/em\u003e ภูมิภาค İstanbul kalite сеть pediatric"
  + actual: "मधुमेह जांच quality 일차 \u003cem\u003eخدمة\u003c/em\u003e помощь เยี่ยม Straße"
$.hits.hits[0].sort[0]:
  - golden: 4.156245
  + actual: 4.345391
$.hits.hits[0].sort[1]:
  - golden: "en-004003"
  + actual: "en-004642"
$.hits.hits[1]._id:
  - golden: "en-004642"
  + actual: "en-004003"
$.hits.hits[1]._score:
  - golden: 4.156245
  + actual: 4.128636
$.hits.hits[1]._source.desc_mixed:
  - golden: "मधुमेह जांच quality 일차 خدمة помощь เยี่ยม Straße"
  + actual: "服薬 Arzt خدمة ภูมิภาค İstanbul kalite сеть pediatric"
$.hits.hits[1]._source.doc_id:
  - golden: "en-004642"
  + actual: "en-004003"
$.hits.hits[1].highlight.desc_mixed[0]:
  - golden: "मधुमेह जांच quality 일차 \u003cem\u003eخدمة\u003c/em\u003e помощь เยี่ยม Straße"
  + actual: "服薬 Arzt \u003cem\u003eخدمة\u003c/em\u003e ภูมิภาค İstanbul kalite сеть pediatric"
$.hits.hits[1].sort[0]:
  - golden: 4.156245
  + actual: 4.128636
$.hits.hits[1].sort[1]:
  - golden: "en-004642"
  + actual: "en-004003"
$.hits.hits[2]._score:
  - golden: 3.93712
  + actual: 3.7541137
$.hits.hits[2].sort[0]:
  - golden: 3.93712
  + actual: 3.7541137
$.hits.hits[3]._id:
  - golden: "en-003771"
  + actual: "en-003519"
$.hits.hits[3]._score:
  - golden: 3.93712
  + actual: 3.7541137
$.hits.hits[3]._source.desc_mixed:
  - golden: "טיפול 控制 medida خدمة إقليمي 네트워크 центр แพทย์ 儿科"
  + actual: "atención خدمة pediatría детский 약물 clinic outcome 服务 تطعيم रक्त"
$.hits.hits[3]._source.doc_id:
  - golden: "en-003771"
  + actual: "en-003519"
$.hits.hits[3].highlight.desc_mixed[0]:
  - golden: "טיפול 控制 medida \u003cem\u003eخدمة\u003c/em\u003e إقليمي 네트워크 центр แพทย์ 儿科"
  + actual: "atención \u003cem\u003eخدمة\u003c/em\u003e pediatría детский 약물 clinic outcome 服务 تطعيم रक्त"
$.hits.hits[3].sort[0]:
  - golden: 3.93712
  + actual: 3.7541137
$.hits.hits[3].sort[1]:
  - golden: "en-003771"
  + actual: "en-003519"
$.hits.hits[4]._id:
  - golden: "en-003519"
  + actual: "en-003636"
$.hits.hits[4]._score:
  - golden: 3.7399435
  + actual: 3.7541137
$.hits.hits[4]._source.desc_mixed:
  - golden: "atención خدمة pediatría детский 약물 clinic outcome 服务 تطعيم रक्त"
  + actual: "תרופות regional acil центр Ergebnis 年度 regional ชุมชน เลือด خدمة"
$.hits.hits[4]._source.doc_id:
  - golden: "en-003519"
  + actual: "en-003636"
$.hits.hits[4].highlight.desc_mixed[0]:
  - golden: "atención \u003cem\u003eخدمة\u003c/em\u003e pediatría детский 약물 clinic outcome 服务 تطعيم रक्त"
  + actual: "תרופות regional acil центр Ergebnis 年度 regional ชุมชน เลือด \u003cem\u003eخدمة\u003c/em\u003e"
$.hits.hits[4].sort[0]:
  - golden: 3.7399435
  + actual: 3.7541137
$.hits.hits[4].sort[1]:
  - golden: "en-003519"
  + actual: "en-003636"
```

### ml_mixed_match_2

Файл: `queries/452_ml_mixed_match_2.json`, различий: 20

```diff
$.hits.hits[0]._score:
  - golden: 4.943264
  + actual: 5.047882
$.hits.hits[0].sort[0]:
  - golden: 4.943264
  + actual: 5.047882
$.hits.hits[1]._score:
  - golden: 4.1273117
  + actual: 4.082979
$.hits.hits[1].sort[0]:
  - golden: 4.1273117
  + actual: 4.082979
$.hits.hits[2]._score:
  - golden: 3.6169295
  + actual: 3.3837943
$.hits.hits[2].sort[0]:
  - golden: 3.6169295
  + actual: 3.3837943
$.hits.hits[3]._id:
  - golden: "rm-001783"
  + actual: "rm-001270"
$.hits.hits[3]._score:
  - golden: 3.1827502
  + actual: 3.225758
$.hits.hits[3]._source.desc_mixed:
  - golden: "חירום 随访 糖尿病 ziyaret médico Patient דם proveedor איכות"
  + actual: "médico ziyaret takip การดูแล מעקב בדיקה 就诊 centro regional Straße"
$.hits.hits[3]._source.doc_id:
  - golden: "rm-001783"
  + actual: "rm-001270"
$.hits.hits[3].highlight.desc_mixed[0]:
  - golden: "חירום 随访 糖尿病 ziyaret \u003cem\u003emédico\u003c/em\u003e Patient דם proveedor איכות"
  + actual: "\u003cem\u003emédico\u003c/em\u003e ziyaret takip การดูแล מעקב בדיקה 就诊 centro regional Straße"
$.hits.hits[3].sort[0]:
  - golden: 3.1827502
  + actual: 3.225758
$.hits.hits[3].sort[1]:
  - golden: "rm-001783"
  + actual: "rm-001270"
$.hits.hits[4]._id:
  - golden: "rm-001270"
  + actual: "rm-001783"
$.hits.hits[4]._score:
  - golden: 2.9468522
  + actual: 3.0358763
$.hits.hits[4]._source.desc_mixed:
  - golden: "médico ziyaret takip การดูแล מעקב בדיקה 就诊 centro regional Straße"
  + actual: "חירום 随访 糖尿病 ziyaret médico Patient דם proveedor איכות"
$.hits.hits[4]._source.doc_id:
  - golden: "rm-001270"
  + actual: "rm-001783"
$.hits.hits[4].highlight.desc_mixed[0]:
  - golden: "\u003cem\u003emédico\u003c/em\u003e ziyaret takip การดูแล מעקב בדיקה 就诊 centro regional Straße"
  + actual: "חירום 随访 糖尿病 ziyaret \u003cem\u003emédico\u003c/em\u003e Patient דם proveedor איכות"
$.hits.hits[4].sort[0]:
  - golden: 2.9468522
  + actual: 3.0358763
$.hits.hits[4].sort[1]:
  - golden: "rm-001270"
  + actual: "rm-001783"
```

### ml_mixed_icu

Файл: `queries/454_ml_mixed_icu.json`, различий: 45

```diff
$.hits.hits[0]._score:
  - golden: 4.9081874
  + actual: 8.761436
$.hits.hits[0].sort[0]:
  - golden: 4.9081874
  + actual: 8.761436
$.hits.hits[1]._score:
  - golden: 4.9081874
  + actual: 8.761436
$.hits.hits[1].sort[0]:
  - golden: 4.9081874
  + actual: 8.761436
$.hits.hits[2]._id:
  - golden: "en-000195"
  + actual: "en-002199"
$.hits.hits[2]._score:
  - golden: 4.808077
  + actual: 8.2154665
$.hits.hits[2]._source.doc_id:
  - golden: "en-000195"
  + actual: "en-002199"
$.hits.hits[2].sort[0]:
  - golden: 4.808077
  + actual: 8.2154665
$.hits.hits[2].sort[1]:
  - golden: "en-000195"
  + actual: "en-002199"
$.hits.hits[3]._id:
  - golden: "en-000545"
  + actual: "en-002087"
$.hits.hits[3]._score:
  - golden: 4.808077
  + actual: 6.9215207
$.hits.hits[3]._source.doc_id:
  - golden: "en-000545"
  + actual: "en-002087"
$.hits.hits[3].sort[0]:
  - golden: 4.808077
  + actual: 6.9215207
$.hits.hits[3].sort[1]:
  - golden: "en-000545"
  + actual: "en-002087"
$.hits.hits[4]._id:
  - golden: "en-001328"
  + actual: "en-004390"
$.hits.hits[4]._score:
  - golden: 4.808077
  + actual: 6.9215207
$.hits.hits[4]._source.doc_id:
  - golden: "en-001328"
  + actual: "en-004390"
$.hits.hits[4].sort[0]:
  - golden: 4.808077
  + actual: 6.9215207
$.hits.hits[4].sort[1]:
  - golden: "en-001328"
  + actual: "en-004390"
$.hits.hits[5]._id:
  - golden: "en-002199"
  + actual: "en-003489"
$.hits.hits[5]._score:
  - golden: 4.5567856
  + actual: 6.4707756
$.hits.hits[5]._source.doc_id:
  - golden: "en-002199"
  + actual: "en-003489"
$.hits.hits[5].sort[0]:
  - golden: 4.5567856
  + actual: 6.4707756
$.hits.hits[5].sort[1]:
  - golden: "en-002199"
  + actual: "en-003489"
$.hits.hits[6]._id:
  - golden: "en-000370"
  + actual: "en-004414"
$.hits.hits[6]._score:
  - golden: 4.4638424
  + actual: 6.2638154
$.hits.hits[6]._source.doc_id:
  - golden: "en-000370"
  + actual: "en-004414"
$.hits.hits[6].sort[0]:
  - golden: 4.4638424
  + actual: 6.2638154
$.hits.hits[6].sort[1]:
  - golden: "en-000370"
  + actual: "en-004414"
$.hits.hits[7]._id:
  - golden: "en-001381"
  + actual: "en-002086"
```

### ml_all_0

Файл: `queries/456_ml_all_0.json`, различий: 56

```diff
$.hits.hits[0]._id:
  - golden: "en-002859"
  + actual: "rm-002167"
$.hits.hits[0]._index:
  - golden: "entities_search_20250301000000"
  + actual: "report_metrics_index_20250301000000"
$.hits.hits[0]._score:
  - golden: 5.8107066
  + actual: 10.356126
$.hits.hits[0]._source.doc_id:
  - golden: "en-002859"
  + actual: "rm-002167"
$.hits.hits[0].sort[0]:
  - golden: 5.8107066
  + actual: 10.356126
$.hits.hits[0].sort[1]:
  - golden: "en-002859"
  + actual: "rm-002167"
$.hits.hits[1]._id:
  - golden: "rm-002064"
  + actual: "en-001377"
$.hits.hits[1]._index:
  - golden: "report_metrics_index_20250301000000"
  + actual: "entities_search_20250301000000"
$.hits.hits[1]._score:
  - golden: 5.707139
  + actual: 10.221715
$.hits.hits[1]._source.doc_id:
  - golden: "rm-002064"
  + actual: "en-001377"
$.hits.hits[1].sort[0]:
  - golden: 5.707139
  + actual: 10.221715
$.hits.hits[1].sort[1]:
  - golden: "rm-002064"
  + actual: "en-001377"
$.hits.hits[2]._id:
  - golden: "rm-001706"
  + actual: "rm-000059"
$.hits.hits[2]._score:
  - golden: 5.6257653
  + actual: 9.658708
$.hits.hits[2]._source.doc_id:
  - golden: "rm-001706"
  + actual: "rm-000059"
$.hits.hits[2].sort[0]:
  - golden: 5.6257653
  + actual: 9.658708
$.hits.hits[2].sort[1]:
  - golden: "rm-001706"
  + actual: "rm-000059"
$.hits.hits[3]._id:
  - golden: "rm-001934"
  + actual: "en-002189"
$.hits.hits[3]._index:
  - golden: "report_metrics_index_20250301000000"
  + actual: "entities_search_20250301000000"
$.hits.hits[3]._score:
  - golden: 5.130013
  + actual: 9.622111
$.hits.hits[3]._source.doc_id:
  - golden: "rm-001934"
  + actual: "en-002189"
$.hits.hits[3].sort[0]:
  - golden: 5.130013
  + actual: 9.622111
$.hits.hits[3].sort[1]:
  - golden: "rm-001934"
  + actual: "en-002189"
$.hits.hits[4]._id:
  - golden: "rm-001749"
  + actual: "rm-002889"
$.hits.hits[4]._score:
  - golden: 5.0255365
  + actual: 9.166555
$.hits.hits[4]._source.doc_id:
  - golden: "rm-001749"
  + actual: "rm-002889"
$.hits.hits[4].sort[0]:
  - golden: 5.0255365
  + actual: 9.166555
$.hits.hits[4].sort[1]:
  - golden: "rm-001749"
  + actual: "rm-002889"
$.hits.hits[5]._id:
  - golden: "rm-001239"
  + actual: "en-001826"
$.hits.hits[5]._index:
  - golden: "report_metrics_index_20250301000000"
  + actual: "entities_search_20250301000000"
```

### ml_all_1

Файл: `queries/457_ml_all_1.json`, различий: 44

```diff
$.hits.hits[0]._id:
  - golden: "en-000373"
  + actual: "en-000808"
$.hits.hits[0]._score:
  - golden: 4.888214
  + actual: 5.02901
$.hits.hits[0]._source.doc_id:
  - golden: "en-000373"
  + actual: "en-000808"
$.hits.hits[0].sort[0]:
  - golden: 4.888214
  + actual: 5.02901
$.hits.hits[0].sort[1]:
  - golden: "en-000373"
  + actual: "en-000808"
$.hits.hits[1]._id:
  - golden: "en-000801"
  + actual: "en-000373"
$.hits.hits[1]._score:
  - golden: 4.888214
  + actual: 4.7156267
$.hits.hits[1]._source.doc_id:
  - golden: "en-000801"
  + actual: "en-000373"
$.hits.hits[1].sort[0]:
  - golden: 4.888214
  + actual: 4.7156267
$.hits.hits[1].sort[1]:
  - golden: "en-000801"
  + actual: "en-000373"
$.hits.hits[2]._id:
  - golden: "en-000808"
  + actual: "en-000801"
$.hits.hits[2]._score:
  - golden: 4.888214
  + actual: 4.7156267
$.hits.hits[2]._source.doc_id:
  - golden: "en-000808"
  + actual: "en-000801"
$.hits.hits[2].sort[0]:
  - golden: 4.888214
  + actual: 4.7156267
$.hits.hits[2].sort[1]:
  - golden: "en-000808"
  + actual: "en-000801"
$.hits.hits[3]._score:
  - golden: 4.363734
  + actual: 4.495863
$.hits.hits[3].sort[0]:
  - golden: 4.363734
  + actual: 4.495863
$.hits.hits[4]._score:
  - golden: 3.5996351
  + actual: 3.97291
$.hits.hits[4].sort[0]:
  - golden: 3.5996351
  + actual: 3.97291
$.hits.hits[5]._id:
  - golden: "en-001113"
  + actual: "en-001152"
$.hits.hits[5]._score:
  - golden: 3.5996351
  + actual: 3.7747345
$.hits.hits[5]._source.doc_id:
  - golden: "en-001113"
  + actual: "en-001152"
$.hits.hits[5].sort[0]:
  - golden: 3.5996351
  + actual: 3.7747345
$.hits.hits[5].sort[1]:
  - golden: "en-001113"
  + actual: "en-001152"
$.hits.hits[6]._id:
  - golden: "en-001152"
  + actual: "en-002323"
$.hits.hits[6]._score:
  - golden: 3.5996351
  + actual: 3.7747345
$.hits.hits[6]._source.doc_id:
  - golden: "en-001152"
  + actual: "en-002323"
$.hits.hits[6].sort[0]:
  - golden: 3.5996351
  + actual: 3.7747345
$.hits.hits[6].sort[1]:
  - golden: "en-001152"
  + actual: "en-002323"
$.hits.hits[7]._id:
  - golden: "en-002323"
  + actual: "en-002867"
```

### ml_all_2

Файл: `queries/458_ml_all_2.json`, различий: 34

```diff
$.hits.hits[0]._score:
  - golden: 4.888214
  + actual: 4.7156267
$.hits.hits[0].sort[0]:
  - golden: 4.888214
  + actual: 4.7156267
$.hits.hits[1]._score:
  - golden: 4.561625
  + actual: 4.4390087
$.hits.hits[1].sort[0]:
  - golden: 4.561625
  + actual: 4.4390087
$.hits.hits[2]._score:
  - golden: 4.2759423
  + actual: 4.193046
$.hits.hits[2].sort[0]:
  - golden: 4.2759423
  + actual: 4.193046
$.hits.hits[3]._score:
  - golden: 3.7999773
  + actual: 3.97291
$.hits.hits[3].sort[0]:
  - golden: 3.7999773
  + actual: 3.97291
$.hits.hits[4]._score:
  - golden: 3.7999773
  + actual: 3.97291
$.hits.hits[4].sort[0]:
  - golden: 3.7999773
  + actual: 3.97291
$.hits.hits[5]._id:
  - golden: "en-004699"
  + actual: "rm-002551"
$.hits.hits[5]._index:
  - golden: "entities_search_20250301000000"
  + actual: "report_metrics_index_20250301000000"
$.hits.hits[5]._score:
  - golden: 3.7999773
  + actual: 3.808736
$.hits.hits[5]._source.doc_id:
  - golden: "en-004699"
  + actual: "rm-002551"
$.hits.hits[5].sort[0]:
  - golden: 3.7999773
  + actual: 3.808736
$.hits.hits[5].sort[1]:
  - golden: "en-004699"
  + actual: "rm-002551"
$.hits.hits[6]._id:
  - golden: "rm-002551"
  + actual: "en-003038"
$.hits.hits[6]._index:
  - golden: "report_metrics_index_20250301000000"
  + actual: "entities_search_20250301000000"
$.hits.hits[6]._score:
  - golden: 3.696801
  + actual: 3.7747345
$.hits.hits[6]._source.doc_id:
  - golden: "rm-002551"
  + actual: "en-003038"
$.hits.hits[6].sort[0]:
  - golden: 3.696801
  + actual: 3.7747345
$.hits.hits[6].sort[1]:
  - golden: "rm-002551"
  + actual: "en-003038"
$.hits.hits[7]._id:
  - golden: "en-003038"
  + actual: "en-003557"
$.hits.hits[7]._score:
  - golden: 3.5996351
  + actual: 3.7747345
$.hits.hits[7]._source.doc_id:
  - golden: "en-003038"
  + actual: "en-003557"
$.hits.hits[7].sort[0]:
  - golden: 3.5996351
  + actual: 3.7747345
$.hits.hits[7].sort[1]:
  - golden: "en-003038"
  + actual: "en-003557"
$.hits.hits[8]._id:
  - golden: "en-003557"
  + actual: "en-004699"
$.hits.hits[8]._score:
  - golden: 3.5996351
  + actual: 3.5953908
$.hits.hits[8]._source.doc_id:
  - golden: "en-003557"
  + actual: "en-004699"
```

### ml_all_5

Файл: `queries/461_ml_all_5.json`, различий: 45

```diff
$.hits.hits[0]._score:
  - golden: 8.331213
  + actual: 8.612477
$.hits.hits[0].sort[0]:
  - golden: 8.331213
  + actual: 8.612477
$.hits.hits[1]._score:
  - golden: 8.331213
  + actual: 8.612477
$.hits.hits[1].sort[0]:
  - golden: 8.331213
  + actual: 8.612477
$.hits.hits[2]._id:
  - golden: "rm-002799"
  + actual: "en-004341"
$.hits.hits[2]._index:
  - golden: "report_metrics_index_20250301000000"
  + actual: "entities_search_20250301000000"
$.hits.hits[2]._score:
  - golden: 7.96391
  + actual: 8.107271
$.hits.hits[2]._source.doc_id:
  - golden: "rm-002799"
  + actual: "en-004341"
$.hits.hits[2].sort[0]:
  - golden: 7.96391
  + actual: 8.107271
$.hits.hits[2].sort[1]:
  - golden: "rm-002799"
  + actual: "en-004341"
$.hits.hits[3]._id:
  - golden: "en-004341"
  + actual: "en-004818"
$.hits.hits[3]._score:
  - golden: 7.809451
  + actual: 8.107271
$.hits.hits[3]._source.doc_id:
  - golden: "en-004341"
  + actual: "en-004818"
$.hits.hits[3].sort[0]:
  - golden: 7.809451
  + actual: 8.107271
$.hits.hits[3].sort[1]:
  - golden: "en-004341"
  + actual: "en-004818"
$.hits.hits[4]._id:
  - golden: "en-004818"
  + actual: "rm-002799"
$.hits.hits[4]._index:
  - golden: "entities_search_20250301000000"
  + actual: "report_metrics_index_20250301000000"
$.hits.hits[4]._score:
  - golden: 7.809451
  + actual: 7.727165
$.hits.hits[4]._source.doc_id:
  - golden: "en-004818"
  + actual: "rm-002799"
$.hits.hits[4].sort[0]:
  - golden: 7.809451
  + actual: 7.727165
$.hits.hits[4].sort[1]:
  - golden: "en-004818"
  + actual: "rm-002799"
$.hits.hits[5]._id:
  - golden: "rm-000428"
  + actual: "en-003939"
$.hits.hits[5]._index:
  - golden: "report_metrics_index_20250301000000"
  + actual: "entities_search_20250301000000"
$.hits.hits[5]._score:
  - golden: 7.471501
  + actual: 7.6580524
$.hits.hits[5]._source.doc_id:
  - golden: "rm-000428"
  + actual: "en-003939"
$.hits.hits[5].sort[0]:
  - golden: 7.471501
  + actual: 7.6580524
$.hits.hits[5].sort[1]:
  - golden: "rm-000428"
  + actual: "en-003939"
$.hits.hits[6]._id:
  - golden: "rm-002835"
  + actual: "rm-000428"
$.hits.hits[6]._score:
  - golden: 7.3418074
  + actual: 7.3018837
$.hits.hits[6]._source.doc_id:
  - golden: "rm-002835"
  + actual: "rm-000428"
```

## Все запросы

| # | запрос | результат | эталон, мс | текущий, мс |
|---|---|---|---:|---:|
| 1 | hedis_filter_BCS_2024 | ✅ | 142.0 | 14.4 |
| 2 | hedis_terms_BCS_2024 | ✅ | 218.5 | 3.3 |
| 3 | hedis_filter_CCS_2025 | ✅ | 76.8 | 10.8 |
| 4 | hedis_terms_CCS_2025 | ✅ | 44.3 | 2.9 |
| 5 | hedis_filter_COL_2024 | ✅ | 22.8 | 4.9 |
| 6 | hedis_terms_COL_2024 | ✅ | 103.1 | 2.0 |
| 7 | hedis_filter_CDC_2025 | ✅ | 5.4 | 8.0 |
| 8 | hedis_terms_CDC_2025 | ✅ | 26.1 | 2.7 |
| 9 | hedis_filter_CBP_2024 | ✅ | 28.5 | 5.2 |
| 10 | hedis_terms_CBP_2024 | ✅ | 41.4 | 1.9 |
| 11 | hedis_filter_AMM_2025 | ✅ | 5.5 | 3.5 |
| 12 | hedis_terms_AMM_2025 | ✅ | 9.1 | 2.1 |
| 13 | hedis_filter_ADD_2024 | ✅ | 16.7 | 4.7 |
| 14 | hedis_terms_ADD_2024 | ✅ | 33.3 | 1.8 |
| 15 | hedis_filter_W30_2025 | ✅ | 31.9 | 3.9 |
| 16 | hedis_terms_W30_2025 | ✅ | 20.3 | 1.9 |
| 17 | hedis_filter_WCV_2024 | ✅ | 20.1 | 9.4 |
| 18 | hedis_terms_WCV_2024 | ✅ | 17.4 | 2.1 |
| 19 | hedis_filter_IMA_2025 | ✅ | 11.6 | 3.4 |
| 20 | hedis_terms_IMA_2025 | ✅ | 3.6 | 2.2 |
| 21 | hedis_filter_CIS_2024 | ✅ | 17.9 | 5.1 |
| 22 | hedis_terms_CIS_2024 | ✅ | 2.8 | 3.9 |
| 23 | hedis_filter_SPC_2025 | ✅ | 12.4 | 4.3 |
| 24 | hedis_terms_SPC_2025 | ✅ | 3.6 | 2.2 |
| 25 | hedis_filter_SPD_2024 | ✅ | 17.3 | 9.4 |
| 26 | hedis_terms_SPD_2024 | ✅ | 6.3 | 1.7 |
| 27 | hedis_filter_PPC_2025 | ✅ | 4.6 | 7.1 |
| 28 | hedis_terms_PPC_2025 | ✅ | 6.3 | 5.0 |
| 29 | hedis_filter_OMW_2024 | ✅ | 8.3 | 9.3 |
| 30 | hedis_terms_OMW_2024 | ✅ | 10.2 | 1.6 |
| 31 | hedis_filter_TRC_2025 | ✅ | 16.0 | 9.8 |
| 32 | hedis_terms_TRC_2025 | ✅ | 5.1 | 1.9 |
| 33 | hedis_filter_FUH_2024 | ✅ | 16.6 | 8.0 |
| 34 | hedis_terms_FUH_2024 | ✅ | 2.7 | 1.8 |
| 35 | hedis_filter_FUM_2025 | ✅ | 2.8 | 3.5 |
| 36 | hedis_terms_FUM_2025 | ✅ | 8.3 | 1.8 |
| 37 | hedis_filter_AAB_2024 | ✅ | 21.8 | 4.5 |
| 38 | hedis_terms_AAB_2024 | ✅ | 2.7 | 1.7 |
| 39 | hedis_filter_LBP_2025 | ✅ | 12.4 | 3.7 |
| 40 | hedis_terms_LBP_2025 | ✅ | 3.3 | 1.7 |
| 41 | hedis_owner0_2024 | ✅ | 1.0 | 0.3 |
| 42 | hedis_owner0_2025 | ✅ | 1.1 | 0.7 |
| 43 | hedis_owner1_2024 | ✅ | 13.8 | 1.2 |
| 44 | hedis_owner1_2025 | ✅ | 3.0 | 1.2 |
| 45 | hedis_owner2_2024 | ✅ | 2.3 | 1.0 |
| 46 | hedis_owner2_2025 | ✅ | 3.2 | 1.2 |
| 47 | hedis_owner3_2024 | ✅ | 1.7 | 1.0 |
| 48 | hedis_owner3_2025 | ✅ | 2.3 | 1.2 |
| 49 | hedis_owner4_2024 | ✅ | 1.2 | 0.3 |
| 50 | hedis_owner4_2025 | ✅ | 1.5 | 0.5 |
| 51 | hedis_ties_rate | ✅ | 3.4 | 1.6 |
| 52 | hedis_ties_target_rate | ✅ | 3.0 | 3.0 |
| 53 | hedis_ties_gap_count | ✅ | 8.5 | 1.7 |
| 54 | hedis_ties_compliant | ✅ | 2.5 | 3.1 |
| 55 | hedis_ties_year_month | ✅ | 3.0 | 2.6 |
| 56 | hedis_ties_pcp_id | ✅ | 6.9 | 2.1 |
| 57 | medical_range0_2024 | ✅ | 63.2 | 12.4 |
| 58 | medical_range0_2025 | ✅ | 2.9 | 14.0 |
| 59 | medical_range1_2024 | ✅ | 3.2 | 3.5 |
| 60 | medical_range1_2025 | ✅ | 1.9 | 3.6 |
| 61 | medical_range2_2024 | ✅ | 5.5 | 3.3 |
| 62 | medical_range2_2025 | ✅ | 2.1 | 3.4 |
| 63 | medical_range3_2024 | ✅ | 1.4 | 1.0 |
| 64 | medical_range3_2025 | ✅ | 0.8 | 0.3 |
| 65 | medical_range4_2024 | ✅ | 1.1 | 0.8 |
| 66 | medical_range4_2025 | ✅ | 0.9 | 0.3 |
| 67 | medical_range5_2024 | ✅ | 1.3 | 0.6 |
| 68 | medical_range5_2025 | ✅ | 0.7 | 0.4 |
| 69 | medical_range6_2024 | ✅ | 1.7 | 3.0 |
| 70 | medical_range6_2025 | ✅ | 1.4 | 3.5 |
| 71 | medical_cat_IP | ✅ | 14.3 | 7.3 |
| 72 | medical_cat_OP | ✅ | 3.9 | 6.2 |
| 73 | medical_cat_ER | ✅ | 4.0 | 5.0 |
| 74 | medical_cat_RX | ✅ | 3.3 | 4.2 |
| 75 | medical_cat_PROF | ✅ | 3.4 | 5.9 |
| 76 | medical_cat_SNF | ✅ | 4.3 | 5.1 |
| 77 | medical_cat_HH | ✅ | 3.8 | 4.3 |
| 78 | medical_cat_DME | ✅ | 3.7 | 5.1 |
| 79 | medical_cat_LAB | ✅ | 4.1 | 5.2 |
| 80 | medical_cat_RAD | ✅ | 3.9 | 4.5 |
| 81 | medical_missing_rate | ✅ | 1.6 | 1.0 |
| 82 | medical_missing_owner | ✅ | 1.3 | 1.1 |
| 83 | medical_sort_missing_first | ✅ | 2.2 | 4.1 |
| 84 | quality_sort_qp2_admit_cnt_b1_cl1_2024 | ✅ | 14.9 | 15.2 |
| 85 | quality_sort_qp2_admit_rate_b2_cl1_2025 | ✅ | 4.2 | 12.0 |
| 86 | quality_sort_qp2_admit_pmpm_b3_cl1_2024 | ✅ | 4.7 | 11.7 |
| 87 | quality_sort_qp2_admit_obs_b4_cl1_2025 | ✅ | 4.6 | 9.2 |
| 88 | quality_sort_qp2_admit_exp_b5_cl1_2024 | ✅ | 4.6 | 9.3 |
| 89 | quality_sort_qp2_er_cnt_b6_cl1_2025 | ✅ | 4.3 | 8.6 |
| 90 | quality_sort_qp2_er_rate_b1_cl2_2024 | ✅ | 3.5 | 10.4 |
| 91 | quality_sort_qp2_er_pmpm_b2_cl2_2025 | ✅ | 4.4 | 9.0 |
| 92 | quality_sort_qp2_er_obs_b3_cl2_2024 | ✅ | 4.2 | 9.3 |
| 93 | quality_sort_qp2_er_exp_b4_cl2_2025 | ✅ | 3.7 | 8.5 |
| 94 | quality_sort_qp2_readmit_cnt_b5_cl2_2024 | ✅ | 4.7 | 9.8 |
| 95 | quality_sort_qp2_readmit_rate_b6_cl2_2025 | ✅ | 3.8 | 9.1 |
| 96 | quality_sort_qp2_readmit_pmpm_b1_cl3_2024 | ✅ | 3.8 | 9.4 |
| 97 | quality_sort_qp2_readmit_obs_b2_cl3_2025 | ✅ | 3.7 | 8.2 |
| 98 | quality_sort_qp2_readmit_exp_b3_cl3_2024 | ✅ | 4.4 | 10.0 |
| 99 | quality_sort_qp2_cost_cnt_b4_cl3_2025 | ✅ | 4.3 | 10.6 |
| 100 | quality_sort_qp2_cost_rate_b5_cl3_2024 | ✅ | 4.7 | 10.6 |
| 101 | quality_sort_qp2_cost_pmpm_b6_cl3_2025 | ✅ | 4.2 | 8.6 |
| 102 | quality_sort_qp2_cost_obs_b1_cl4_2024 | ✅ | 3.3 | 9.3 |
| 103 | quality_sort_qp2_cost_exp_b2_cl4_2025 | ✅ | 3.6 | 8.1 |
| 104 | quality_sort_qp2_util_cnt_b3_cl4_2024 | ✅ | 3.2 | 10.8 |
| 105 | quality_sort_qp2_util_rate_b4_cl4_2025 | ✅ | 3.3 | 9.6 |
| 106 | quality_sort_qp2_util_pmpm_b5_cl4_2024 | ✅ | 4.6 | 9.8 |
| 107 | quality_sort_qp2_util_obs_b6_cl4_2025 | ✅ | 3.9 | 9.6 |
| 108 | quality_sort_qp2_util_exp_b1_cl5_2024 | ✅ | 3.4 | 11.0 |
| 109 | quality_sort_qp2_rx_cnt_b2_cl5_2025 | ✅ | 3.8 | 8.0 |
| 110 | quality_sort_qp2_rx_rate_b3_cl5_2024 | ✅ | 3.8 | 10.7 |
| 111 | quality_sort_qp2_rx_pmpm_b4_cl5_2025 | ✅ | 4.0 | 9.1 |
| 112 | quality_sort_qp2_rx_obs_b5_cl5_2024 | ✅ | 3.6 | 9.3 |
| 113 | quality_sort_qp2_rx_exp_b6_cl5_2025 | ✅ | 4.0 | 8.4 |
| 114 | quality_sort_qp2_lab_cnt_b1_cl6_2024 | ✅ | 4.4 | 9.8 |
| 115 | quality_sort_qp2_lab_rate_b2_cl6_2025 | ✅ | 3.8 | 8.7 |
| 116 | quality_sort_qp2_lab_pmpm_b3_cl6_2024 | ✅ | 3.8 | 9.7 |
| 117 | quality_sort_qp2_lab_obs_b4_cl6_2025 | ✅ | 3.7 | 9.2 |
| 118 | quality_sort_qp2_lab_exp_b5_cl6_2024 | ✅ | 3.5 | 10.0 |
| 119 | quality_sort_qp2_img_cnt_b6_cl6_2025 | ✅ | 3.3 | 8.6 |
| 120 | quality_sort_qp2_img_rate_b1_cl1_2024 | ✅ | 2.7 | 9.0 |
| 121 | quality_sort_qp2_img_pmpm_b2_cl1_2025 | ✅ | 3.5 | 8.4 |
| 122 | quality_sort_qp2_img_obs_b3_cl1_2024 | ✅ | 3.5 | 10.9 |
| 123 | quality_sort_qp2_img_exp_b4_cl1_2025 | ✅ | 3.5 | 8.5 |
| 124 | quality_sort_qp2_ov_cnt_b5_cl1_2024 | ✅ | 3.1 | 9.6 |
| 125 | quality_sort_qp2_ov_rate_b6_cl1_2025 | ✅ | 3.6 | 8.4 |
| 126 | quality_sort_qp2_ov_pmpm_b1_cl2_2024 | ✅ | 2.8 | 8.2 |
| 127 | quality_sort_qp2_ov_obs_b2_cl2_2025 | ✅ | 3.8 | 8.6 |
| 128 | quality_sort_qp2_ov_exp_b3_cl2_2024 | ✅ | 5.2 | 8.7 |
| 129 | quality_sort_qp2_snf_cnt_b4_cl2_2025 | ✅ | 4.7 | 8.1 |
| 130 | quality_sort_qp2_snf_rate_b5_cl2_2024 | ✅ | 3.0 | 10.1 |
| 131 | quality_sort_qp2_snf_pmpm_b6_cl2_2025 | ✅ | 3.9 | 8.9 |
| 132 | quality_sort_qp2_snf_obs_b1_cl3_2024 | ✅ | 3.2 | 9.4 |
| 133 | quality_sort_qp2_snf_exp_b2_cl3_2025 | ✅ | 3.5 | 8.8 |
| 134 | quality_sort_qp2_hh_cnt_b3_cl3_2024 | ✅ | 3.4 | 9.6 |
| 135 | quality_sort_qp2_hh_rate_b4_cl3_2025 | ✅ | 4.6 | 8.1 |
| 136 | quality_sort_qp2_hh_pmpm_b5_cl3_2024 | ✅ | 4.8 | 9.5 |
| 137 | quality_sort_qp2_hh_obs_b6_cl3_2025 | ✅ | 4.9 | 8.6 |
| 138 | quality_sort_qp2_hh_exp_b1_cl4_2024 | ✅ | 6.5 | 9.7 |
| 139 | quality_owner0 | ✅ | 2.6 | 6.2 |
| 140 | quality_owner1 | ✅ | 4.0 | 7.3 |
| 141 | quality_owner2 | ✅ | 3.1 | 7.7 |
| 142 | quality_owner3 | ✅ | 1.6 | 2.2 |
| 143 | quality_aggs_admit_cnt | ✅ | 3.7 | 2.9 |
| 144 | quality_aggs_er_cnt | ✅ | 2.4 | 3.9 |
| 145 | quality_aggs_readmit_cnt | ✅ | 3.5 | 3.1 |
| 146 | quality_aggs_cost_cnt | ✅ | 3.8 | 2.5 |
| 147 | quality_aggs_util_cnt | ✅ | 3.9 | 2.0 |
| 148 | quality_aggs_rx_cnt | ✅ | 2.5 | 2.4 |
| 149 | quality_aggs_lab_cnt | ✅ | 2.4 | 2.5 |
| 150 | quality_aggs_img_cnt | ✅ | 1.7 | 2.3 |
| 151 | quality_aggs_ov_cnt | ✅ | 2.8 | 2.0 |
| 152 | quality_aggs_snf_cnt | ✅ | 1.6 | 1.9 |
| 153 | agg_rate_by_pcp_BCS_2024 | ✅ | 6.5 | 3.4 |
| 154 | agg_stats_BCS_2024 | ✅ | 13.0 | 2.2 |
| 155 | agg_rate_by_pcp_CCS_2025 | ✅ | 7.5 | 4.3 |
| 156 | agg_stats_CCS_2025 | ✅ | 5.2 | 2.0 |
| 157 | agg_rate_by_pcp_COL_2024 | ✅ | 5.3 | 3.5 |
| 158 | agg_stats_COL_2024 | ✅ | 4.1 | 1.5 |
| 159 | agg_rate_by_pcp_CDC_2025 | ✅ | 6.6 | 4.4 |
| 160 | agg_stats_CDC_2025 | ✅ | 5.4 | 1.5 |
| 161 | agg_rate_by_pcp_CBP_2024 | ✅ | 5.2 | 2.5 |
| 162 | agg_stats_CBP_2024 | ✅ | 4.6 | 1.2 |
| 163 | agg_rate_by_pcp_AMM_2025 | ✅ | 6.3 | 3.6 |
| 164 | agg_stats_AMM_2025 | ✅ | 4.6 | 1.3 |
| 165 | agg_rate_by_pcp_ADD_2024 | ✅ | 5.2 | 2.3 |
| 166 | agg_stats_ADD_2024 | ✅ | 4.3 | 1.1 |
| 167 | agg_rate_by_pcp_W30_2025 | ✅ | 6.7 | 3.5 |
| 168 | agg_stats_W30_2025 | ✅ | 5.2 | 1.4 |
| 169 | agg_rate_by_pcp_WCV_2024 | ✅ | 5.7 | 2.5 |
| 170 | agg_stats_WCV_2024 | ✅ | 4.6 | 1.1 |
| 171 | agg_rate_by_pcp_IMA_2025 | ✅ | 6.2 | 3.7 |
| 172 | agg_stats_IMA_2025 | ✅ | 6.3 | 1.4 |
| 173 | agg_rate_by_pcp_CIS_2024 | ✅ | 5.3 | 2.4 |
| 174 | agg_stats_CIS_2024 | ✅ | 5.0 | 1.1 |
| 175 | agg_rate_by_pcp_SPC_2025 | ✅ | 5.8 | 3.7 |
| 176 | agg_stats_SPC_2025 | ✅ | 4.1 | 1.3 |
| 177 | agg_rate_by_pcp_SPD_2024 | ✅ | 5.1 | 2.4 |
| 178 | agg_stats_SPD_2024 | ✅ | 4.6 | 1.1 |
| 179 | agg_rate_by_pcp_PPC_2025 | ✅ | 7.8 | 3.6 |
| 180 | agg_stats_PPC_2025 | ✅ | 5.8 | 1.4 |
| 181 | agg_rate_by_pcp_OMW_2024 | ✅ | 6.6 | 2.3 |
| 182 | agg_stats_OMW_2024 | ✅ | 6.7 | 1.1 |
| 183 | agg_rate_by_pcp_TRC_2025 | ✅ | 7.2 | 3.6 |
| 184 | agg_stats_TRC_2025 | ✅ | 5.2 | 1.4 |
| 185 | agg_rate_by_pcp_FUH_2024 | ✅ | 5.3 | 2.3 |
| 186 | agg_stats_FUH_2024 | ✅ | 5.2 | 1.2 |
| 187 | agg_rate_by_pcp_FUM_2025 | ✅ | 5.8 | 3.8 |
| 188 | agg_stats_FUM_2025 | ✅ | 8.0 | 1.5 |
| 189 | agg_rate_by_pcp_AAB_2024 | ✅ | 5.7 | 2.5 |
| 190 | agg_stats_AAB_2024 | ✅ | 4.8 | 1.4 |
| 191 | agg_rate_by_pcp_LBP_2025 | ✅ | 8.1 | 3.8 |
| 192 | agg_stats_LBP_2025 | ✅ | 7.1 | 1.4 |
| 193 | agg_extreme_paid_amount_2024 | ✅ | 7.8 | 2.2 |
| 194 | agg_extreme_paid_amount_2025 | ✅ | 6.1 | 2.3 |
| 195 | agg_extreme_rate_2024 | ✅ | 5.4 | 1.6 |
| 196 | agg_extreme_rate_2025 | ✅ | 6.6 | 2.2 |
| 197 | agg_extreme_pmpm_2024 | ✅ | 6.2 | 2.1 |
| 198 | agg_extreme_pmpm_2025 | ✅ | 5.0 | 2.0 |
| 199 | agg_extreme_allowed_amount_2024 | ✅ | 4.7 | 3.7 |
| 200 | agg_extreme_allowed_amount_2025 | ✅ | 5.2 | 3.2 |
| 201 | agg_terms_payer_name | ✅ | 31.4 | 8.0 |
| 202 | agg_terms_data_owner_name | ✅ | 19.6 | 4.2 |
| 203 | agg_terms_group_row | ✅ | 20.6 | 6.3 |
| 204 | agg_terms_data_owner_id | ✅ | 13.5 | 3.7 |
| 205 | agg_terms_row_type | ✅ | 9.1 | 6.0 |
| 206 | agg_terms_line_of_business_id | ✅ | 8.3 | 4.3 |
| 207 | agg_owner_rank_0 | ✅ | 17.9 | 7.5 |
| 208 | agg_owner_rank_1 | ✅ | 10.8 | 5.6 |
| 209 | agg_owner_rank_2 | ✅ | 5.8 | 7.9 |
| 210 | pit_BCS_2024 | ✅ | 99.3 | 69.4 |
| 211 | pit_CCS_2025 | ✅ | 88.5 | 78.8 |
| 212 | pit_COL_2024 | ✅ | 75.3 | 67.4 |
| 213 | pit_CDC_2025 | ✅ | 54.0 | 71.5 |
| 214 | pit_CBP_2024 | ✅ | 62.5 | 65.0 |
| 215 | pit_AMM_2025 | ✅ | 47.7 | 82.0 |
| 216 | pit_ADD_2024 | ✅ | 61.8 | 79.9 |
| 217 | pit_W30_2025 | ✅ | 49.9 | 66.7 |
| 218 | pit_WCV_2024 | ✅ | 65.2 | 62.2 |
| 219 | pit_IMA_2025 | ✅ | 51.8 | 63.7 |
| 220 | pit_full_0 | ✅ | 55.5 | 94.0 |
| 221 | pit_full_1 | ✅ | 60.0 | 79.8 |
| 222 | pit_full_2 | ✅ | 494.4 | 1834.0 |
| 223 | pit_full_3 | ✅ | 49.4 | 56.0 |
| 224 | pit_full_4 | ✅ | 7.9 | 13.1 |
| 225 | scroll_CIS_2024 | ✅ | 34.3 | 54.0 |
| 226 | scroll_SPC_2025 | ✅ | 39.0 | 51.3 |
| 227 | scroll_SPD_2024 | ✅ | 37.9 | 46.2 |
| 228 | scroll_PPC_2025 | ✅ | 31.4 | 53.1 |
| 229 | scroll_OMW_2024 | ✅ | 40.9 | 43.6 |
| 230 | scroll_TRC_2025 | ✅ | 29.0 | 45.7 |
| 231 | scroll_FUH_2024 | ✅ | 34.9 | 41.0 |
| 232 | scroll_FUM_2025 | ✅ | 24.6 | 44.1 |
| 233 | scroll_AAB_2024 | ✅ | 38.2 | 42.2 |
| 234 | scroll_LBP_2025 | ✅ | 23.9 | 43.0 |
| 235 | multi_owner_0 | ✅ | 3.4 | 3.1 |
| 236 | multi_agg_0 | ✅ | 8.2 | 15.0 |
| 237 | count_multi_0 | ✅ | 1.2 | 0.8 |
| 238 | multi_owner_1 | ✅ | 2.3 | 1.3 |
| 239 | multi_agg_1 | ✅ | 1.7 | 14.4 |
| 240 | count_multi_1 | ✅ | 0.7 | 0.8 |
| 241 | multi_owner_2 | ✅ | 2.0 | 2.9 |
| 242 | multi_agg_2 | ✅ | 2.7 | 13.1 |
| 243 | count_multi_2 | ✅ | 0.7 | 0.8 |
| 244 | multi_owner_3 | ✅ | 2.2 | 4.0 |
| 245 | multi_agg_3 | ✅ | 2.7 | 13.5 |
| 246 | count_multi_3 | ✅ | 1.1 | 1.5 |
| 247 | multi_owner_4 | ✅ | 2.4 | 3.5 |
| 248 | multi_agg_4 | ✅ | 3.5 | 10.6 |
| 249 | count_multi_4 | ✅ | 1.5 | 1.3 |
| 250 | multi_owner_5 | ✅ | 2.9 | 6.3 |
| 251 | multi_agg_5 | ✅ | 1.8 | 5.7 |
| 252 | count_multi_5 | ✅ | 1.0 | 1.2 |
| 253 | multi_owner_6 | ✅ | 2.5 | 1.3 |
| 254 | multi_agg_6 | ✅ | 1.4 | 9.2 |
| 255 | count_multi_6 | ✅ | 0.7 | 0.6 |
| 256 | multi_owner_7 | ✅ | 1.9 | 5.4 |
| 257 | multi_agg_7 | ✅ | 1.9 | 1.1 |
| 258 | count_multi_7 | ✅ | 0.9 | 0.6 |
| 259 | autocomplete_00 | ✅ | 4.3 | 46.8 |
| 260 | autocomplete_01 | ✅ | 3.1 | 0.8 |
| 261 | autocomplete_02 | ✅ | 3.5 | 0.7 |
| 262 | autocomplete_03 | ✅ | 6.1 | 0.7 |
| 263 | autocomplete_04 | ✅ | 3.6 | 0.6 |
| 264 | autocomplete_05 | ✅ | 1.5 | 0.3 |
| 265 | autocomplete_06 | ✅ | 2.9 | 0.6 |
| 266 | autocomplete_07 | ✅ | 11.3 | 0.6 |
| 267 | autocomplete_08 | ✅ | 3.0 | 0.6 |
| 268 | autocomplete_09 | ✅ | 2.6 | 0.5 |
| 269 | autocomplete_10 | ✅ | 3.4 | 0.5 |
| 270 | autocomplete_11 | ✅ | 11.1 | 0.6 |
| 271 | autocomplete_12 | ✅ | 2.9 | 0.4 |
| 272 | autocomplete_13 | ✅ | 2.3 | 0.4 |
| 273 | autocomplete_14 | ✅ | 1.2 | 0.3 |
| 274 | autocomplete_15 | ✅ | 0.9 | 0.3 |
| 275 | autocomplete_16 | ✅ | 1.3 | 0.3 |
| 276 | autocomplete_17 | ✅ | 1.7 | 0.4 |
| 277 | autocomplete_18 | ✅ | 4.1 | 0.5 |
| 278 | autocomplete_19 | ✅ | 1.8 | 0.3 |
| 279 | autocomplete_20 | ✅ | 1.3 | 0.2 |
| 280 | autocomplete_21 | ✅ | 0.8 | 0.2 |
| 281 | autocomplete_22 | ✅ | 2.5 | 0.5 |
| 282 | autocomplete_23 | ✅ | 5.2 | 0.5 |
| 283 | autocomplete_24 | ✅ | 6.1 | 0.6 |
| 284 | autocomplete_25 | ✅ | 2.5 | 0.5 |
| 285 | autocomplete_26 | ✅ | 1.0 | 0.3 |
| 286 | autocomplete_27 | ✅ | 1.9 | 0.4 |
| 287 | autocomplete_28 | ✅ | 2.0 | 0.5 |
| 288 | autocomplete_29 | ✅ | 1.1 | 0.3 |
| 289 | autocomplete_30 | ✅ | 1.4 | 0.3 |
| 290 | autocomplete_31 | ✅ | 4.3 | 0.5 |
| 291 | autocomplete_32 | ✅ | 2.6 | 0.2 |
| 292 | autocomplete_33 | ✅ | 1.2 | 0.2 |
| 293 | autocomplete_34 | ✅ | 1.3 | 0.3 |
| 294 | report_sayt_00 | ✅ | 6.2 | 45.5 |
| 295 | report_syn_00 | ✅ | 6.2 | 19.1 |
| 296 | report_sayt_01 | ✅ | 2.7 | 1.7 |
| 297 | report_syn_01 | ✅ | 10.4 | 1.2 |
| 298 | report_sayt_02 | ✅ | 3.7 | 8.7 |
| 299 | report_syn_02 | ✅ | 3.9 | 1.4 |
| 300 | report_sayt_03 | ✅ | 3.1 | 1.9 |
| 301 | report_syn_03 | ✅ | 4.5 | 1.0 |
| 302 | report_sayt_04 | ✅ | 1.9 | 1.0 |
| 303 | report_syn_04 | ✅ | 4.0 | 1.1 |
| 304 | report_sayt_05 | ✅ | 7.2 | 1.6 |
| 305 | report_syn_05 | ✅ | 16.4 | 1.2 |
| 306 | report_sayt_06 | ✅ | 3.3 | 0.9 |
| 307 | report_syn_06 | ✅ | 6.2 | 0.9 |
| 308 | report_sayt_07 | ✅ | 3.8 | 1.1 |
| 309 | report_syn_07 | ✅ | 6.4 | 0.8 |
| 310 | report_sayt_08 | ✅ | 3.3 | 0.9 |
| 311 | report_syn_08 | ✅ | 3.9 | 1.1 |
| 312 | report_sayt_09 | ✅ | 4.7 | 1.0 |
| 313 | report_syn_09 | ✅ | 6.5 | 0.9 |
| 314 | report_sayt_10 | ✅ | 5.8 | 3.8 |
| 315 | report_syn_10 | ✅ | 4.2 | 1.0 |
| 316 | report_sayt_11 | ✅ | 3.1 | 1.0 |
| 317 | report_syn_11 | ✅ | 3.2 | 1.0 |
| 318 | report_sayt_12 | ✅ | 1.8 | 0.7 |
| 319 | report_syn_12 | ✅ | 4.8 | 1.0 |
| 320 | report_sayt_13 | ✅ | 3.6 | 0.9 |
| 321 | report_syn_13 | ✅ | 5.0 | 1.0 |
| 322 | report_sayt_14 | ✅ | 3.8 | 1.0 |
| 323 | report_syn_14 | ✅ | 3.0 | 1.1 |
| 324 | report_sayt_15 | ✅ | 1.9 | 1.3 |
| 325 | report_syn_15 | ✅ | 1.9 | 0.7 |
| 326 | report_sayt_16 | ✅ | 4.9 | 1.0 |
| 327 | report_syn_16 | ✅ | 3.6 | 1.2 |
| 328 | report_sayt_17 | ✅ | 1.5 | 0.7 |
| 329 | report_syn_17 | ✅ | 1.0 | 0.6 |
| 330 | report_sayt_18 | ✅ | 1.1 | 0.7 |
| 331 | report_syn_18 | ✅ | 0.7 | 0.7 |
| 332 | report_sayt_19 | ✅ | 0.7 | 0.6 |
| 333 | report_syn_19 | ✅ | 0.6 | 0.6 |
| 334 | geo_point_box0 | ✅ | 2.7 | 1.1 |
| 335 | geo_shape_box0 | ✅ | 3.1 | 0.8 |
| 336 | geo_point_box1 | ✅ | 2.0 | 1.0 |
| 337 | geo_shape_box1 | ✅ | 1.6 | 1.0 |
| 338 | geo_point_box2 | ✅ | 1.8 | 0.8 |
| 339 | geo_shape_box2 | ✅ | 1.9 | 1.1 |
| 340 | geo_point_box3 | ✅ | 1.0 | 0.3 |
| 341 | geo_shape_box3 | ✅ | 1.1 | 0.3 |
| 342 | geo_point_box4 | ✅ | 1.1 | 0.4 |
| 343 | geo_shape_box4 | ✅ | 0.8 | 0.6 |
| 344 | geo_point_box5 | ✅ | 1.4 | 0.7 |
| 345 | geo_shape_box5 | ✅ | 2.0 | 0.7 |
| 346 | geo_point_box6 | ✅ | 1.7 | 0.5 |
| 347 | geo_shape_box6 | ✅ | 1.5 | 0.5 |
| 348 | geo_point_box7 | ✅ | 2.5 | 0.5 |
| 349 | geo_shape_box7 | ✅ | 3.0 | 0.8 |
| 350 | geo_shape_intersects | ✅ | 5.6 | 2.3 |
| 351 | geo_missing | ✅ | 4.9 | 1.1 |
| 352 | ml_en_match_0 | ✅ | 16.1 | 1534.2 |
| 353 | ml_en_phrase_0 | ✅ | 13.3 | 1.1 |
| 354 | ml_en_match_1 | ✅ | 1.9 | 13.5 |
| 355 | ml_en_phrase_1 | ✅ | 1.1 | 0.4 |
| 356 | ml_en_match_2 | ✅ | 2.2 | 6.2 |
| 357 | ml_en_phrase_2 | ✅ | 1.7 | 7.1 |
| 358 | ml_en_icu | ❌ (20) | 1.7 | 12.0 |
| 359 | ml_en_keyword_agg | ✅ | 14.3 | 2450.9 |
| 360 | ml_ru_match_0 | ✅ | 20.1 | 1523.2 |
| 361 | ml_ru_phrase_0 | ✅ | 7.4 | 1.3 |
| 362 | ml_ru_match_1 | ✅ | 2.1 | 14.4 |
| 363 | ml_ru_phrase_1 | ✅ | 1.1 | 0.5 |
| 364 | ml_ru_match_2 | ✅ | 2.4 | 14.6 |
| 365 | ml_ru_phrase_2 | ✅ | 1.6 | 2.8 |
| 366 | ml_ru_icu | ✅ | 1.7 | 11.9 |
| 367 | ml_ru_keyword_agg | ✅ | 10.5 | 2493.9 |
| 368 | ml_zh_match_0 | ❌ (59) | 12.4 | 1478.3 |
| 369 | ml_zh_phrase_0 | ❌ (33) | 1.9 | 1.3 |
| 370 | ml_zh_match_1 | ❌ (51) | 2.5 | 11.8 |
| 371 | ml_zh_phrase_1 | ❌ (12) | 1.4 | 0.4 |
| 372 | ml_zh_match_2 | ❌ (50) | 3.1 | 6.9 |
| 373 | ml_zh_phrase_2 | ❌ (16) | 2.3 | 7.0 |
| 374 | ml_zh_icu | ❌ (42) | 2.8 | 11.2 |
| 375 | ml_zh_keyword_agg | ✅ | 14.6 | 2674.4 |
| 376 | ml_ja_match_0 | ❌ (58) | 18.6 | 1479.2 |
| 377 | ml_ja_phrase_0 | ❌ (49) | 2.2 | 1.3 |
| 378 | ml_ja_match_1 | ❌ (58) | 2.4 | 12.4 |
| 379 | ml_ja_phrase_1 | ❌ (4) | 1.1 | 0.4 |
| 380 | ml_ja_match_2 | ❌ (63) | 1.9 | 11.9 |
| 381 | ml_ja_phrase_2 | ❌ (34) | 2.3 | 2.3 |
| 382 | ml_ja_icu | ❌ (45) | 1.5 | 10.7 |
| 383 | ml_ja_keyword_agg | ✅ | 7.9 | 2462.1 |
| 384 | ml_ko_match_0 | ❌ (70) | 4.2 | 1431.5 |
| 385 | ml_ko_phrase_0 | ❌ (56) | 2.0 | 1.3 |
| 386 | ml_ko_match_1 | ❌ (71) | 2.6 | 12.1 |
| 387 | ml_ko_phrase_1 | ❌ (14) | 1.2 | 0.6 |
| 388 | ml_ko_match_2 | ❌ (55) | 2.1 | 8.0 |
| 389 | ml_ko_phrase_2 | ❌ (10) | 1.5 | 5.9 |
| 390 | ml_ko_icu | ✅ | 1.0 | 11.0 |
| 391 | ml_ko_keyword_agg | ✅ | 3.5 | 2438.0 |
| 392 | ml_ar_match_0 | ✅ | 1.8 | 1497.3 |
| 393 | ml_ar_phrase_0 | ✅ | 1.5 | 1.7 |
| 394 | ml_ar_match_1 | ✅ | 1.4 | 12.7 |
| 395 | ml_ar_phrase_1 | ✅ | 0.7 | 0.4 |
| 396 | ml_ar_match_2 | ✅ | 1.4 | 11.0 |
| 397 | ml_ar_phrase_2 | ✅ | 1.0 | 1.5 |
| 398 | ml_ar_icu | ✅ | 1.2 | 10.6 |
| 399 | ml_ar_keyword_agg | ✅ | 4.4 | 2404.9 |
| 400 | ml_he_match_0 | ✅ | 2.3 | 1427.9 |
| 401 | ml_he_phrase_0 | ✅ | 1.4 | 1.3 |
| 402 | ml_he_match_1 | ✅ | 1.8 | 13.6 |
| 403 | ml_he_phrase_1 | ✅ | 1.0 | 0.4 |
| 404 | ml_he_match_2 | ✅ | 2.5 | 7.7 |
| 405 | ml_he_phrase_2 | ✅ | 1.2 | 5.9 |
| 406 | ml_he_icu | ✅ | 1.0 | 11.5 |
| 407 | ml_he_keyword_agg | ✅ | 4.2 | 2411.7 |
| 408 | ml_hi_match_0 | ✅ | 2.0 | 1654.3 |
| 409 | ml_hi_phrase_0 | ✅ | 1.5 | 1.4 |
| 410 | ml_hi_match_1 | ✅ | 2.2 | 14.1 |
| 411 | ml_hi_phrase_1 | ✅ | 0.9 | 0.4 |
| 412 | ml_hi_match_2 | ✅ | 2.0 | 13.1 |
| 413 | ml_hi_phrase_2 | ✅ | 1.6 | 1.5 |
| 414 | ml_hi_icu | ✅ | 1.0 | 11.1 |
| 415 | ml_hi_keyword_agg | ❌ (0) | 5.3 | 1530.3 |
| 416 | ml_th_match_0 | ❌ (61) | 2.3 | 71.2 |
| 417 | ml_th_phrase_0 | ❌ (53) | 1.5 | 3.6 |
| 418 | ml_th_match_1 | ❌ (71) | 2.0 | 17.6 |
| 419 | ml_th_phrase_1 | ❌ (8) | 1.1 | 0.6 |
| 420 | ml_th_match_2 | ❌ (61) | 1.8 | 18.4 |
| 421 | ml_th_phrase_2 | ❌ (4) | 1.2 | 2.9 |
| 422 | ml_th_icu | ❌ (48) | 1.2 | 23.0 |
| 423 | ml_th_keyword_agg | ✅ | 2.8 | 2425.2 |
| 424 | ml_de_match_0 | ✅ | 2.0 | 41.7 |
| 425 | ml_de_phrase_0 | ✅ | 2.1 | 2.3 |
| 426 | ml_de_match_1 | ✅ | 1.3 | 15.0 |
| 427 | ml_de_phrase_1 | ✅ | 1.0 | 22.0 |
| 428 | ml_de_match_2 | ✅ | 1.4 | 2.4 |
| 429 | ml_de_phrase_2 | ✅ | 1.2 | 12.2 |
| 430 | ml_de_icu | ✅ | 1.2 | 14.5 |
| 431 | ml_de_keyword_agg | ✅ | 3.1 | 4013.3 |
| 432 | ml_es_match_0 | ✅ | 2.1 | 1549.3 |
| 433 | ml_es_phrase_0 | ✅ | 1.8 | 15.4 |
| 434 | ml_es_match_1 | ✅ | 1.9 | 14.6 |
| 435 | ml_es_phrase_1 | ✅ | 1.0 | 14.0 |
| 436 | ml_es_match_2 | ✅ | 2.3 | 18.7 |
| 437 | ml_es_phrase_2 | ✅ | 1.3 | 2.8 |
| 438 | ml_es_icu | ✅ | 1.1 | 14.3 |
| 439 | ml_es_keyword_agg | ✅ | 3.0 | 2746.3 |
| 440 | ml_tr_match_0 | ✅ | 2.3 | 18.2 |
| 441 | ml_tr_phrase_0 | ✅ | 1.3 | 1569.9 |
| 442 | ml_tr_match_1 | ✅ | 1.4 | 15.7 |
| 443 | ml_tr_phrase_1 | ✅ | 1.0 | 15.6 |
| 444 | ml_tr_match_2 | ✅ | 1.9 | 3.1 |
| 445 | ml_tr_phrase_2 | ✅ | 1.5 | 12.1 |
| 446 | ml_tr_icu | ✅ | 1.2 | 11.8 |
| 447 | ml_tr_keyword_agg | ✅ | 2.9 | 3437.0 |
| 448 | ml_mixed_match_0 | ❌ (60) | 2.2 | 1468.1 |
| 449 | ml_mixed_phrase_0 | ✅ | 0.9 | 9.9 |
| 450 | ml_mixed_match_1 | ❌ (37) | 1.8 | 14.3 |
| 451 | ml_mixed_phrase_1 | ✅ | 0.7 | 11.9 |
| 452 | ml_mixed_match_2 | ❌ (20) | 1.6 | 11.0 |
| 453 | ml_mixed_phrase_2 | ✅ | 0.8 | 4.9 |
| 454 | ml_mixed_icu | ❌ (45) | 1.1 | 13.2 |
| 455 | ml_mixed_keyword_agg | ✅ | 2.7 | 2936.3 |
| 456 | ml_all_0 | ❌ (56) | 3.2 | 94.8 |
| 457 | ml_all_1 | ❌ (44) | 1.8 | 0.9 |
| 458 | ml_all_2 | ❌ (34) | 1.7 | 0.8 |
| 459 | ml_all_3 | ✅ | 2.2 | 0.5 |
| 460 | ml_all_4 | ✅ | 1.1 | 0.4 |
| 461 | ml_all_5 | ❌ (45) | 1.9 | 0.8 |
| 462 | edge_special_00 | ✅ | 4.0 | 15.4 |
| 463 | edge_special_01 | ✅ | 1.6 | 1.7 |
| 464 | edge_special_02 | ✅ | 1.3 | 0.7 |
| 465 | edge_special_03 | ✅ | 1.3 | 1.0 |
| 466 | edge_special_04 | ✅ | 1.4 | 0.9 |
| 467 | edge_special_05 | ✅ | 2.8 | 0.7 |
| 468 | edge_special_06 | ✅ | 1.7 | 0.9 |
| 469 | edge_special_07 | ✅ | 1.6 | 5.4 |
| 470 | edge_special_08 | ✅ | 1.5 | 1.0 |
| 471 | edge_special_09 | ✅ | 1.3 | 0.9 |
| 472 | edge_special_10 | ✅ | 1.4 | 1.3 |
| 473 | edge_special_11 | ✅ | 1.4 | 0.9 |
| 474 | edge_special_12 | ✅ | 1.5 | 0.6 |
| 475 | edge_special_13 | ✅ | 1.3 | 0.6 |
| 476 | edge_special_14 | ✅ | 1.2 | 1.0 |
| 477 | edge_nulls_0 | ✅ | 11.6 | 2.5 |
| 478 | edge_ties_0 | ✅ | 8.9 | 1.0 |
| 479 | edge_nulls_1 | ✅ | 2.5 | 1.1 |
| 480 | edge_ties_1 | ✅ | 1.3 | 0.7 |
| 481 | edge_nulls_2 | ✅ | 1.0 | 0.9 |
| 482 | edge_ties_2 | ✅ | 0.9 | 0.5 |
| 483 | edge_nulls_3 | ✅ | 2.0 | 2.8 |
| 484 | edge_ties_3 | ✅ | 1.7 | 2.8 |
| 485 | edge_nulls_4 | ✅ | 2.0 | 8.8 |
| 486 | edge_ties_4 | ✅ | 5.3 | 11.4 |
| 487 | edge_value_0 | ✅ | 2.2 | 6.0 |
| 488 | edge_value_1 | ✅ | 1.9 | 1.7 |
| 489 | edge_value_2 | ✅ | 1.8 | 1.7 |
| 490 | edge_value_3 | ✅ | 1.4 | 0.5 |
| 491 | edge_value_4 | ✅ | 1.0 | 0.5 |
| 492 | edge_value_5 | ✅ | 1.1 | 1.2 |
| 493 | edge_value_6 | ✅ | 1.0 | 1.4 |
| 494 | edge_long_string_match | ✅ | 1.6 | 3.3 |
| 495 | edge_size0 | ✅ | 0.6 | 0.2 |
| 496 | edge_from_beyond | ✅ | 8.4 | 8.1 |
| 497 | edge_no_hits | ✅ | 2.0 | 1.5 |
| 498 | count_all | ✅ | 1.6 | 1.4 |
