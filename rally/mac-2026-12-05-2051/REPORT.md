# Прогон ryntar, MEM_GB=4 — 2026-12-05 20:51, остановлен 2026-12-06 ~00:25

Бинарник: `/Volumes/WD/bin/ryntar-server`, коммит `833afb4` (Raise the open files limit at startup).
Эталон ES (4 ГБ): `rally/mac-2026-12-05-1322/`.

## Итог

| трек | ryntar | ES | статус |
|---|---:|---:|---|
| geonames | 82 мин | 81 мин | ok, ошибок 0% |
| pmc | 94 мин | 12 мин | ok, ошибок 0% (70 мин — force-merge) |
| http_logs | — | 80 мин | прерван на index-append (остановлен вручную) |
| nested, geopoint, dense_vector, nyc_taxis | — | 10–29 мин | не запускались |

Остановлен вручную: своп был почти исчерпан, системный диск таял (56 → 28 ГБ свободно).

## Находка 1 (главная): `--memory-limit 4GB` не ограничивает реальную память

Во время индексации http_logs (00:22):
- `top`: ryntar-server **MEM 54 ГБ, CMPRS 50 ГБ**, при RSS ~3,6 ГБ;
- `vm.swapusage`: занято 27,2 из 27,6 ГБ;
- после остановки своп упал до 0,76 ГБ, на `/` свободно 54 ГБ — то есть всё это было у сервера.
- На pmc после force-merge RSS доходил до 7,5 ГБ.

Вероятно, это и есть причина прежних «тихих» смертей прогона (разом пропадали tmux, скрипт и сервер без ошибок):
macOS при исчерпании свопа/диска убивает процессы. Подтвердить по `log show` (jetsam / swap) при следующем падении.

**Разобрать:**
- что держит эту память: анонимные mmap, буферы индексации и слияния, кэши — то, что лимит не учитывает
  (`vmmap --summary <pid>`, `footprint <pid>` на ранней стадии индексации);
- учитывать в лимите реальный footprint, а не только кэши; ограничить буферы индексации и слияния;
- в стенде: мониторить `top -stats mem,cmprs` и `vm.swapusage`, и останавливать прогон до исчерпания свопа.

## Находка 2: однопоточный force-merge (pmc: 4224 с против ~0 у ES)

Профиль стека (`sample`, 2 с) во время force-merge:
`Server::forcemerge` → `Index::force_merge_shards` (index.rs:3917) → `Index::merge_segments` (index.rs:3951)
→ `Seg::prebuild_text`/`build_text` (index.rs:1095–1102) → `TextField::build` (cdb-engine/src/text.rs:130–155).
Работает одно ядро (~99% CPU), 10 потоков rayon ждут; видна работа аллокатора (`madvise`/purge) — память у лимита.

У ES суммарное время слияний 23 мин, но оно идёт в фоне во время индексации, параллельно по 5 шардам,
и в конце у ES остаётся 85 сегментов — force-merge без `max_num_segments` почти ничего не делает.
ryntar же на force-merge с нуля пересобирает весь полнотекстовый индекс в один сегмент.

**Разобрать:**
- распараллелить `TextField::build` (по полям или диапазонам терминов);
- инкрементальные фоновые слияния во время индексации;
- force-merge без `max_num_segments` — не сливать всё в один сегмент (как ES);
- снизить пик памяти при построении (огромный HashMap терминов на весь корпус).

Ожидается то же на http_logs и nyc_taxis (там тоже есть force-merge).

## geonames: ryntar против ES (p50 service time, мс)

ryntar быстрее примерно в 20 запросах из 28. Примеры:

| запрос | ryntar | ES |
|---|---:|---:|
| term | 0,85 | 2,09 |
| country_agg_uncached | 30,5 | 61,6 |
| painless_static | 80,8 | 128,2 |
| large_terms | 41,7 | 64,0 |
| desc_sort_geonameid | 1,46 | 12,5 |

ES быстрее:

| запрос | ryntar | ES |
|---|---:|---:|
| phrase | 2,16 | 1,61 |
| decay_geo_gauss_function_score | 139 | 113 |
| field_value_function_score | 60,7 | 48,9 |
| asc_sort_with_after_geonameid | 10,8 | 5,6 |
| desc_sort_population_can_match_shortcut | 7,3 | 5,1 |

**Разобрать:** phrase, decay/field_value function_score, сортировки с search_after и can_match.

## Прочее

- SSH к Mac mini работает только с ключом `-i ~/.ssh/id_ed25519_personal -o IdentitiesOnly=yes`,
  иначе «Too many authentication failures».
