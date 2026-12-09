#!/usr/bin/env python3
"""Rally summary tables of two runs side by side: Metric | Task | Elasticsearch | ryntar | Unit.

usage: rally-table.py ES_DIR RYNTAR_DIR OUT_DIR
Node-level rows that ryntar does not report (indexing/merge/refresh/flush times, GC, heap) are left out.
"""
import os, re, sys

SKIP = re.compile(r"cumulative|Young Gen|Old Gen|Heap used|Translog|Ingest Pipeline", re.I)
KEEP = re.compile(r"^(Store size|Segment count|Min Throughput|Mean Throughput|Median Throughput|Max Throughput|"
                  r"50(\.0)?th percentile service time|90(\.0)?th percentile service time|99(\.0)?th percentile service time|"
                  r"100th percentile service time|error rate)$")

def load(path):
    rows, order = {}, []
    for line in open(path):
        c = [x.strip() for x in line.strip().strip("|").split("|")]
        if len(c) != 4 or c[0] in ("Metric", "") or set(c[0]) <= set("-:"):
            continue
        m, t, v, u = c
        if SKIP.search(m) or not KEEP.match(m):
            continue
        k = (m, t)
        if k not in rows:
            order.append(k)
        rows[k] = (v, u)
    return rows, order

def fmt(v):
    try:
        f = float(v)
    except ValueError:
        return v
    return f"{f:.4g}" if abs(f) < 1e6 else f"{f:.0f}"

es_dir, ry_dir, out = sys.argv[1:4]
os.makedirs(out, exist_ok=True)
for f in sorted(os.listdir(ry_dir)):
    if not f.endswith("-ryntar.md"):
        continue
    track = f[: -len("-ryntar.md")]
    es_path = os.path.join(es_dir, f"{track}-es.md")
    if not os.path.exists(es_path):
        continue
    es, es_order = load(es_path)
    ry, ry_order = load(os.path.join(ry_dir, f))
    keys = es_order + [k for k in ry_order if k not in es]
    w = [max(len(x) for x in col) for col in zip(*([("Metric", "Task", "Elasticsearch", "ryntar", "Unit")] +
         [(k[0], k[1], fmt(es.get(k, ("", ""))[0]), fmt(ry.get(k, ("", ""))[0]), (es.get(k) or ry.get(k))[1]) for k in keys]))]
    lines = [f"# Rally {track}: Elasticsearch 9.5.7 vs ryntar 1.0.0 (same Mac, 2026-12-09)", ""]
    def row(*c):
        return "| " + " | ".join(str(x).rjust(w[i]) for i, x in enumerate(c)) + " |"
    lines.append(row("Metric", "Task", "Elasticsearch", "ryntar", "Unit"))
    lines.append("|" + "|".join("-" * (x + 1) + ":" for x in w) + "|")
    for k in keys:
        lines.append(row(k[0], k[1], fmt(es.get(k, ("", ""))[0]), fmt(ry.get(k, ("", ""))[0]),
                         (es.get(k) or ry.get(k))[1]))
    open(os.path.join(out, f"rally-table-{track}.md"), "w").write("\n".join(lines) + "\n")
    print(track, len(keys))
