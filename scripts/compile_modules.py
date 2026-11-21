#!/usr/bin/env python3
"""Compile the complete local import closure, reusing pinned dependency artifacts."""
from pathlib import Path
import json
import subprocess

root = Path(__file__).resolve().parents[1]
order = json.loads((root / 'review/MODULE_ORDER.json').read_text())
output = root / '.lake/build/lib/lean'
output.mkdir(parents=True, exist_ok=True)
for module in order:
    cmd = ['lake', 'env', 'lean', '-o', str(output / (module + '.olean')), module + '.lean']
    print('COMMAND:', ' '.join(cmd), flush=True)
    subprocess.run(cmd, cwd=root, check=True)
print('ALL_24_LOCAL_MODULES_COMPILED', flush=True)
