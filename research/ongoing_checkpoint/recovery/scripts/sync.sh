#!/usr/bin/env bash
# Run from repository root during an active checkpoint. Only named recovery records.
set -eu
d=research/ongoing_checkpoint/recovery
base=$d
label="Active checkpoint"
if [[ -n ${CHECKPOINT:-} ]]; then
  [[ $CHECKPOINT =~ ^[0-9]+$ ]] || exit 2
  d="$base/CP$CHECKPOINT"
  label="Checkpoint $CHECKPOINT"
fi
ref=refs/heads/alpha1-research
state=$(git rev-parse --git-dir)/research-sync${CHECKPOINT:+-$CHECKPOINT}
if ! test -f "$d/current-state.md" || test -L "$d/current-state.md"; then
  echo "Create $d/current-state.md for this round before starting the watcher." >&2
  exit 1
fi
sync_research () (
  set -eu
  exec 9>"$state.lock"
  flock 9
  test "$(git symbolic-ref HEAD)" = "$ref"
  test "$(git remote get-url --push origin)" = https://github.com/LouisMlt/ca-contact-jumps.git
  git diff --cached --quiet
  set -- "$d/current-state.md" "$base/scripts/sync.sh"
  for f in "$d"/scratch/*.md "$d"/member-reports/*.md "$d"/scripts/*.py; do
    if test -f "$f" && ! test -L "$f"; then set -- "$@" "$f"; fi
  done
  if test -z "$(git status --porcelain -- "$@")" && test "$(cat "$state.verified" 2>/dev/null || true)" = "$(git rev-parse HEAD)"; then exit 0; fi
  git fetch --no-tags origin "$ref"
  git merge-base --is-ancestor FETCH_HEAD HEAD || { echo "Divergence: stop and reconcile"; exit 1; }
  git add -- "$@"
  if ! git diff --cached --quiet; then
    git commit --only -m "$label — save research and recovery records" -- "$@"
  fi
  sha=$(git rev-parse HEAD)
  git push origin "HEAD:$ref"
  test "$(git ls-remote --exit-code origin "$ref" | cut -f1)" = "$sha"
  echo "$sha" > "$state.verified"
  echo "Verified $sha"
)
if test "${1:-}" = watch; then
  while ! test -e "$state.stop"; do
    if ! bash "$0" once; then date -u; echo "Sync failed, retry pending"; fi
    sleep 25
  done
else
  sync_research
fi
