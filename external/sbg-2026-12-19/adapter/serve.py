"""The search-benchmark-game protocol over HTTP: `COMMAND\tlucene query` on stdin, a count (or 1) on stdout."""
import json, sys, http.client, urllib.parse

url = urllib.parse.urlparse(sys.argv[1])
c = http.client.HTTPConnection(url.hostname, url.port, timeout=600)

def call(path, body):
    global c
    for attempt in range(2):
        try:
            c.request("POST", path, body=body, headers={"Content-Type": "application/json"})
            r = c.getresponse()
            data = r.read()
            if r.status >= 300:
                return None
            return json.loads(data)
        except (http.client.HTTPException, OSError):
            c = http.client.HTTPConnection(url.hostname, url.port, timeout=600)
    return None

for line in sys.stdin:
    cmd, _, query = line.rstrip("\n").partition("\t")
    qs = {"query_string": {"query": query, "default_field": "text", "default_operator": "OR"}}
    if cmd == "COUNT":
        # (_search, not _count: _count has no request_cache parameter in Elasticsearch)
        r = call("/wiki/_search?request_cache=false", json.dumps({"query": qs, "size": 0, "track_total_hits": True}))
        out = r["hits"]["total"]["value"] if r else "UNSUPPORTED"
    elif cmd.startswith("TOP_"):
        k = int(cmd.split("_")[1])
        count = cmd.endswith("_COUNT")
        body = {"query": qs, "size": k, "_source": False, "track_total_hits": count}
        r = call("/wiki/_search?request_cache=false", json.dumps(body))
        out = (r["hits"]["total"]["value"] if count else 1) if r else "UNSUPPORTED"
    else:
        out = "UNSUPPORTED"
    sys.stdout.write(f"{out}\n")
    sys.stdout.flush()
