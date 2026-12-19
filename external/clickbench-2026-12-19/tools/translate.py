"""Writes dsl.jsonl: one search body per ClickBench query, from ES _sql/translate (argv[1]) or as written."""
import json, sys, http.client, urllib.parse
u = urllib.parse.urlparse(sys.argv[1]); c = http.client.HTTPConnection(u.hostname, u.port)
out = open(sys.argv[3], "w")
for i, q in enumerate(open(sys.argv[2])):
    q = q.strip()
    if q.startswith("{"): out.write(json.dumps({"n": i+1, "sql": None, "dsl": json.loads(q)}) + "\n"); continue
    c.request("POST", "/_sql/translate", json.dumps({"query": q}), {"Content-Type": "application/json"})
    d = json.loads(c.getresponse().read())
    out.write(json.dumps({"n": i+1, "sql": q, "dsl": None if "error" in d else d, "err": d.get("error", {}).get("reason") if "error" in d else None}) + "\n")
