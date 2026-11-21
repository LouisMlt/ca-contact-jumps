#!/usr/bin/env python3
"""Inspect the proof-only export independently of cached #print axioms metadata."""
from pathlib import Path
import hashlib
import json
import sys

TARGET = "FixedLevelFaithful.fixed_level_target_of_quantitative_maynard"
INPUT = "FixedLevelFaithful.QuantitativeMaynardRequired"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def inspect(path):
    names = {0: ""}
    axioms = []
    declarations = {}
    metadata = None
    rows = 0
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for raw in stream:
            digest.update(raw)
            row = json.loads(raw)
            rows += 1
            if "meta" in row:
                metadata = row["meta"]
            if "in" in row:
                value = row.get("str", row.get("num"))
                suffix = value.get("str", str(value.get("i")))
                prefix = names[value["pre"]]
                names[row["in"]] = prefix + ("." if prefix else "") + suffix
            for kind in ("axiom", "def", "thm", "opaque", "quot"):
                if kind in row:
                    value = row[kind]
                    name = names[value["name"]]
                    declarations[name] = {"kind": kind, "has_value": "value" in value}
                    if kind == "axiom":
                        axioms.append(name)
    assert set(axioms) == ALLOWED, axioms
    assert declarations[TARGET] == {"kind": "thm", "has_value": True}
    assert declarations[INPUT] == {"kind": "def", "has_value": True}
    return {
        "file": path.name,
        "bytes": path.stat().st_size,
        "sha256": digest.hexdigest(),
        "export_metadata": metadata,
        "json_records": rows,
        "ordinary_constant_records": len(declarations),
        "axiom_records": axioms,
        "final_theorem_record": declarations[TARGET],
        "maynard_proposition_record": declarations[INPUT],
        "note": "Kernel replay is a separate required check; this inspection does not replace it.",
    }


if __name__ == "__main__":
    result = inspect(Path(sys.argv[1]))
    output = json.dumps(result, indent=2) + "\n"
    if len(sys.argv) > 2:
        Path(sys.argv[2]).write_text(output)
    print(output, end="")
