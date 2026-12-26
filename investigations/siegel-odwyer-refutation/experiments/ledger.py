"""Regenerate the graph from DEPENDENCY_AUDIT.md. Edges run from use to user."""
import json
import sys
from pathlib import Path

root = Path(__file__).resolve().parents[1]
status = dict(V="verified independently", E="inherited", C="conditional",
              I="invalid or refuted", U="unsupported or affected", O="open or unchecked")
nodes = []
seen = set()
for line in (root / "DEPENDENCY_AUDIT.md").read_text().splitlines():
    if not line.startswith("| ") or line.startswith("| ID "):
        continue
    name, kind, uses, loc, evidence = (x.strip() for x in line.strip("|").split("|"))
    deps = [] if uses == "-" else uses.split()
    assert name not in seen and kind in status and set(deps) <= seen and loc and evidence, line
    nodes.append(dict(id=name, status=status[kind], uses=deps, source=loc, evidence=evidence))
    seen.add(name)
edges = [{"from": dep, "to": node["id"]} for node in nodes for dep in node["uses"]]
assert {"main","comparison","reweight","Tmix","scalar","oddShift","strip","signed","two"} <= seen
doc = dict(key="S = Siegel–O'Dwyer v1, T = Tao v7, O = OBSTRUCTION.md, R = REPAIR_AND_STRUCTURE.md, GGM = Gonçalves–Greenfeld–Madrid v2, N = Nashida r5",
           meaning="Proof uses, including failed inferences. See DEPENDENCY_AUDIT.md.",
           nodes=nodes, edges=edges)
path = root / "dependencies.json"
if sys.argv[1:] == ["--check"]:
    assert json.loads(path.read_text()) == doc, "Dependency graph differs from ledger"
elif not sys.argv[1:]:
    path.write_text(json.dumps(doc, indent=2, ensure_ascii=False) + "\n")
else:
    raise SystemExit("expected --check or no arguments")
print(len(nodes), "nodes,", len(edges), "edges, acyclic")
