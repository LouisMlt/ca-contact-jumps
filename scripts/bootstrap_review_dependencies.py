#!/usr/bin/env python3
"""Fetch only the immutable commits recorded by lake-manifest.json."""
from pathlib import Path
import concurrent.futures
import json
import subprocess

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = json.loads((ROOT / "lake-manifest.json").read_text())


def run(command):
    subprocess.run(command, check=True)


def prepare(dep):
    dest = ROOT / MANIFEST["packagesDir"] / dep["name"]
    if not dest.exists():
        dest.mkdir(parents=True)
        run(["git", "init", str(dest)])
        run(["git", "-C", str(dest), "remote", "add", "origin", dep["url"]])
        run(["git", "-C", str(dest), "fetch", "--depth=1", "origin", dep["rev"]])
        run(["git", "-C", str(dest), "checkout", "--detach", "FETCH_HEAD"])
    head = subprocess.check_output(["git", "-C", str(dest), "rev-parse", "HEAD"], text=True).strip()
    if head != dep["rev"]:
        raise RuntimeError(f"Wrong dependency revision: {dep['name']}: {head}")
    dirty = subprocess.check_output(
        ["git", "-C", str(dest), "status", "--porcelain", "--untracked-files=all"], text=True
    ).strip()
    if dirty:
        raise RuntimeError(f"Modified dependency worktree: {dep['name']}\n{dirty}")
    run(["git", "-C", str(dest), "fsck", "--full", "--no-reflogs", "--no-dangling"])
    print(f"DEPENDENCY VERIFIED: {dep['name']} {head}", flush=True)


if __name__ == "__main__":
    with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
        list(pool.map(prepare, MANIFEST["packages"]))
