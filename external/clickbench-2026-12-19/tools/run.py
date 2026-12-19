"""Runs each search body 3 times on argv[1] (cache cleared before each), writes times and the last answer."""
import json, sys, time, http.client, urllib.parse
u = urllib.parse.urlparse(sys.argv[1]); c = http.client.HTTPConnection(u.hostname, u.port, timeout=600)
def call(m, p, b=None):
    c.request(m, p, b, {"Content-Type": "application/json"}); r = c.getresponse(); return r.status, json.loads(r.read() or b"{}")
out = open(sys.argv[3], "w")
for l in open(sys.argv[2]):
    q = json.loads(l); rec = {"n": q["n"], "times": [], "error": None, "answer": None}
    if q["dsl"] is None: rec["error"] = "untranslatable: " + str(q.get("err"))
    else:
        for _ in range(3):
            call("POST", "/hits/_cache/clear")
            s = time.monotonic(); st, d = call("POST", "/hits/_search?request_cache=false", json.dumps(q["dsl"])); t = time.monotonic() - s
            if st >= 300: rec["error"] = json.dumps(d)[:300]; break
            rec["times"].append(round(t, 4)); d.pop("took", None); d.pop("_shards", None); rec["answer"] = d
    out.write(json.dumps(rec) + "\n"); out.flush()
    print(q["n"], rec["times"], (rec["error"] or "")[:120], flush=True)
