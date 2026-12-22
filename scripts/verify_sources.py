#!/usr/bin/env python3
"""Check manifest of locally acquired, owner-approved data files."""
import csv,hashlib,sys
from pathlib import Path
root=Path(__file__).resolve().parents[1]
rows=list(csv.DictReader(open(sys.argv[1],encoding="utf-8-sig")))
assert rows,"No sources recorded"
for row in rows:
    assert row["source_id"] and row["url"] and row["license"] and row["allowed_uses"] and row["status"]=="approved",row["source_id"]
    if row["local_path"]:
        p=(root/row["local_path"]).resolve()
        assert p.is_relative_to(root) and p.is_file(), p
        h=hashlib.sha256()
        with p.open("rb") as f:
            for chunk in iter(lambda:f.read(1024*1024),b""):h.update(chunk)
        assert h.hexdigest()==row["hash"],p
print("Manifest metadata and local SHA256 checks passed; rights still require human review.")
