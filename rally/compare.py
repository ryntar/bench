#!/usr/bin/env python3
"""Compare two Rally runs task by task: compare.py ES_DIR RYNTAR_DIR [--md]
Reads TRACK-es.md from ES_DIR and TRACK-ryntar.md from RYNTAR_DIR. Gate "not worse than ES": 50th and 90th
percentile service time <= ES, median throughput >= ES (2% tolerance for throttled tasks), error rate 0.
A task ES itself fails (error rate > 0) is "n/c": not comparable."""
import pathlib, re, sys

def read(path):
    out, order, glob = {}, [], {}
    for line in open(path):
        c = [x.strip() for x in line.strip().strip('|').split('|')]
        if len(c) != 4 or c[0] in ('Metric', '') or set(c[0]) <= set('-:'):
            continue
        metric, task, value, unit = c
        try: v = float(value)
        except ValueError: continue
        if not task:
            glob[metric] = (v, unit); continue
        if task not in out: out[task] = {}; order.append(task)
        out[task][metric] = (v, unit)
    return out, order, glob

def ms(x):
    if x is None: return ''
    v, u = x
    if u == 's': v *= 1000
    return f'{v:.3g}' if v < 100 else f'{v:.0f}'

def main():
    es_dir, ry_dir = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
    total = {}
    for es_md in sorted(es_dir.glob('*-es.md')):
        track = es_md.name[:-6]
        ry_md = ry_dir / f'{track}-ryntar.md'
        if not ry_md.exists():
            print(f'\n## {track}: no ryntar report'); continue
        es, order, eg = read(es_md); ry, _, rg = read(ry_md)
        print(f'\n## {track}\n')
        for m in ('Store size', 'Dataset size', 'Segment count'):
            if m in eg and m in rg: print(f'- {m}: ryntar {rg[m][0]:.4g} {rg[m][1]}, ES {eg[m][0]:.4g} {eg[m][1]}')
        print('\n| task | ES p50 | ES p90 | ryntar p50 | ryntar p90 | ES thr | ryntar thr | unit | verdict |')
        print('|---|---|---|---|---|---|---|---|---|')
        n = {'pass': 0, 'FAIL': 0, 'n/c': 0, 'nodata': 0, 'missing': 0}
        for t in order:
            e, r = es[t], ry.get(t)
            ep50, ep90 = e.get('50th percentile service time'), e.get('90th percentile service time')
            if ep50 is None: ep50, ep90 = e.get('100th percentile service time'), None
            eth = e.get('Median Throughput'); eerr = e.get('error rate', (0, '%'))[0]
            if r is None:
                n['missing'] += 1
                print(f'| {t} | {ms(ep50)} | {ms(ep90)} | | | | | | missing |'); continue
            rp50, rp90 = r.get('50th percentile service time'), r.get('90th percentile service time')
            if rp50 is None: rp50, rp90 = r.get('100th percentile service time'), None
            rth = r.get('Median Throughput'); rerr = r.get('error rate', (0, '%'))[0]
            why = []
            if rerr > 0: why.append(f'errors {rerr:g}%')
            if ep50 and rp50 and rp50[0] > ep50[0]: why.append('p50')
            if ep90 and rp90 and rp90[0] > ep90[0]: why.append('p90')
            if eth and rth and rth[0] < eth[0] * 0.98: why.append('throughput')
            if rp50 is None and rth is None and not why: v = 'nodata'
            elif eerr > 0: v = 'n/c' + (' (ES errors)')
            elif why: v = 'FAIL: ' + ', '.join(why)
            else: v = 'pass'
            n[v.split(':')[0].split(' ')[0]] += 1
            print(f'| {t} | {ms(ep50)} | {ms(ep90)} | {ms(rp50)} | {ms(rp90)} | {eth[0]:.4g} | {rth[0]:.4g} | {eth[1]} | {v} |'
                  if eth and rth else f'| {t} | {ms(ep50)} | {ms(ep90)} | {ms(rp50)} | {ms(rp90)} | | | | {v} |')
        print(f'\n{track}: ' + ', '.join(f'{k} {v}' for k, v in n.items() if v))
        total[track] = n
    print('\n## Summary\n\n| track | pass | fail | not comparable | no data | missing |\n|---|---|---|---|---|---|')
    for t, n in total.items(): print(f"| {t} | {n['pass']} | {n['FAIL']} | {n['n/c']} | {n['nodata']} | {n['missing']} |")

main()
