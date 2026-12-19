"""Loads the corpus (stdin, one JSON document per line) into an Elasticsearch-compatible server."""
import json, sys, threading, queue, http.client, urllib.parse

url = urllib.parse.urlparse(sys.argv[1])
INDEX = "wiki"

def conn():
    return http.client.HTTPConnection(url.hostname, url.port, timeout=3600)

def call(c, method, path, body=None, ctype="application/json"):
    c.request(method, path, body=body, headers={"Content-Type": ctype})
    r = c.getresponse()
    data = r.read()
    if r.status >= 300:
        raise SystemExit(f"{method} {path}: {r.status} {data[:500]!r}")
    return json.loads(data or b"{}")

c = conn()
try:
    c.request("DELETE", f"/{INDEX}"); c.getresponse().read()
except Exception:
    c = conn()
# like the Lucene engine: one segment, the id stored only, no stemming, no stop words
call(c, "PUT", f"/{INDEX}", json.dumps({
    "settings": {"number_of_shards": 1, "number_of_replicas": 0, "refresh_interval": "-1"},
    "mappings": {"_source": {"enabled": False}, "properties": {
        "id": {"type": "keyword", "index": False, "doc_values": False, "store": True},
        "text": {"type": "text", "analyzer": "standard"},
        "sort_field": {"type": "long"}}}}))

q = queue.Queue(maxsize=16)
def worker():
    c = conn()
    while True:
        b = q.get()
        if b is None:
            return
        r = call(c, "POST", "/_bulk", b, "application/x-ndjson")
        if r.get("errors"):
            raise SystemExit("bulk errors: " + json.dumps(r)[:500])
ts = [threading.Thread(target=worker) for _ in range(4)]
for t in ts: t.start()
action = b'{"index":{"_index":"' + INDEX.encode() + b'"}}\n'
buf, n = [], 0
for line in sys.stdin.buffer:
    buf.append(action); buf.append(line if line.endswith(b"\n") else line + b"\n"); n += 1
    if len(buf) >= 10000:
        q.put(b"".join(buf)); buf = []
    if n % 500000 == 0:
        print(f"{n} documents", flush=True)
if buf: q.put(b"".join(buf))
for _ in ts: q.put(None)
for t in ts: t.join()
call(c, "POST", f"/{INDEX}/_refresh")
call(c, "POST", f"/{INDEX}/_forcemerge?max_num_segments=1")
call(c, "POST", f"/{INDEX}/_refresh")
print(n, "documents,", call(c, "GET", f"/{INDEX}/_count")["count"], "counted", flush=True)
