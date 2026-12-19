import json, sys, statistics
r = json.load(open(sys.argv[1]))["results"]
for cmd, engines in r.items():
    print(f"## {cmd}")
    for e, qs in engines.items():
        meds = [q["duration"][len(q["duration"])//2] for q in qs if q["duration"]]
        uns = sum(1 for q in qs if q["count"] == -1)
        if meds:
            print(f"{e:22s} mean of medians {statistics.mean(meds)/1000:8.2f} ms   p50 {statistics.median(meds)/1000:7.2f} ms   unsupported {uns}")
        else:
            print(f"{e:22s} unsupported {uns}")
