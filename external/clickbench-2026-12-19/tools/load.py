"""Bulk-loads ClickBench NDJSON (argv[2]) into index `hits` on argv[1], with the ClickBench mapping (argv[3])."""
import json, sys, threading, queue, http.client, urllib.parse, time
u = urllib.parse.urlparse(sys.argv[1])
def conn(): return http.client.HTTPConnection(u.hostname, u.port, timeout=3600)
def call(c, m, p, b=None, ct="application/json"):
    c.request(m, p, body=b, headers={"Content-Type": ct}); r = c.getresponse(); d = r.read()
    if r.status >= 300 and not (m == "DELETE" and r.status == 404): raise SystemExit(f"{m} {p}: {r.status} {d[:400]!r}")
    return json.loads(d or b"{}")
c = conn(); call(c, "DELETE", "/hits")
m = json.load(open(sys.argv[3])); m.setdefault("settings", {}).setdefault("index", {}).update({"number_of_replicas": 0, "refresh_interval": "-1"})
call(c, "PUT", "/hits", json.dumps(m))
q = queue.Queue(maxsize=8); err = []
def w():
    c = conn()
    while (b := q.get()) is not None:
        r = call(c, "POST", "/_bulk", b, "application/x-ndjson")
        if r.get("errors"): err.append(json.dumps(r)[:400])
ts = [threading.Thread(target=w) for _ in range(4)]; [t.start() for t in ts]
a = b'{"index":{"_index":"hits"}}\n'; buf = []; n = 0; s = time.time()
for line in open(sys.argv[2], "rb"):
    buf += [a, line]; n += 1
    if n % 10000 == 0: q.put(b"".join(buf)); buf = []
    if n % 1000000 == 0: print(n, f"{time.time()-s:.0f}s", flush=True)
if buf: q.put(b"".join(buf))
[q.put(None) for _ in ts]; [t.join() for t in ts]
call(c, "POST", "/hits/_refresh"); call(c, "POST", "/hits/_forcemerge?max_num_segments=1"); call(c, "POST", "/hits/_refresh")
print("loaded", n, "count", call(c, "GET", "/hits/_count")["count"], f"{time.time()-s:.0f}s", "bulk errors", len(err), err[:1], flush=True)
