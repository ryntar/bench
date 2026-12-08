Ты по SSH (`ssh <user>@<mac-mini>`) следишь за бенчмарком Rally на Mac mini (16 ГБ). Цель: полный прогон
ryntar с `MEM_GB=4`, без ошибок стенда. Отвечай мне по-русски.

**Где что:** скрипты `~/Documents/ryntar-main/bench/rally/` (`bench-all.sh launch|status|abort`,
`mac-run.sh`), результаты в `rally/current/` (`progress.log`, `<трек>-ryntar.md/.log`, `ryntar-server.log`),
бинарник `/Volumes/WD/bin/ryntar-server` (коммит в `ryntar-server.commit`), исходники
`~/Documents/ryntar-main/ryntar`, лог Rally `~/.rally/logs/rally.log`. Эталон ES с 4 ГБ:
`rally/mac-2026-12-05-1322/` (у ES ожидаемы ошибки: http_logs sort-size-desc 35%, geohex в geopoint 100%).

**Запуск:** сначала убедись, что нет остатков (`pgrep -fl "esrally|ryntar-server|tmux"`; если остались от
мёртвого прогона — `pkill -f "esrally race"; tmux kill-session -t bench`), затем
`cd ~/Documents/ryntar-main/bench/rally && MEM_GB=4 ENGINES=ryntar ./bench-all.sh launch`.

**Известное:** нехватка файловых дескрипторов исправлена (ulimit + сервер сам поднимает лимит). Не
разобрано: несколько прогонов умирали через 20 с–1 мин после старта — разом пропадали tmux, скрипт и
ryntar-server, без ошибок в логах. Если повторится — сначала найди причину (пошаговый `ps` раз в секунду).

**Правила:** во время гонки ничего тяжёлого (сборки, тесты) — машина падает от нехватки памяти; сборка
`cargo build --release -j 4 -p cdb-server --bin ryntar-server` и тесты только между прогонами. Не трогай
чужие процессы и контейнеры. Не удаляй `rally-data` и папки `mac-*`. Коммиты только по моей просьбе, автор —
только я, без строк Co-Authored-By; без пуша. Проверяй раз в 20–30 минут.

**В конце:** таблица по трекам ryntar против ES (время, статус, ошибки) и 5 самых больших различий.
