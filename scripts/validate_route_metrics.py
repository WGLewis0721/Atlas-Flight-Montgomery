#!/usr/bin/env python3
"""Validate recorded route data, not simulated route generation. Input JSON list of observed routes."""
import json,sys,math
rows=json.load(open(sys.argv[1],encoding="utf-8"))
assert rows, "no evidence"
for x in rows:
    assert x["completed"] is True and x["collisions"]==0, x
    assert math.isfinite(x["distance_m"]) and x["distance_m"]>0, x
    if x["type"]=="scenic":
        assert x["direct_same_stops_m"]>0 and x["distance_m"]<=1.2*x["direct_same_stops_m"]+1e-6, x
print("Recorded route metric checks passed:",len(rows))
