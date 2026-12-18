#!/usr/bin/env python3
"""One-off: rewrite cofactors written as (a/b) by an earlier zpoly.to_str into plain a/b form."""
import sys, json, re
def fix(s):
    s = re.sub(r"\+\(-(\d+/\d+)\)", r"-\1", s)
    s = re.sub(r"^\(-(\d+/\d+)\)", r"-\1", s)
    s = re.sub(r"\((\d+/\d+)\)", r"\1", s)
    return s
out = []
for l in open(sys.argv[1]):
    r = json.loads(l)
    for c in r.get("certificates", []): c["cofactors"] = [fix(h) for h in c["cofactors"]]
    out.append(json.dumps(r))
open(sys.argv[2], "w").write("\n".join(out) + "\n")
