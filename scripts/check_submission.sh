#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
mkdir -p reports/verification
submission_logs=reports/verification
run_logged() {
  local submission_log="$1"
  shift
  printf 'COMMAND:' > "$submission_log"
  printf ' %q' "$@" >> "$submission_log"
  printf '\n' >> "$submission_log"
  set +e
  "$@" >> "$submission_log" 2>&1
  local submission_status=$?
  set -e
  printf '\nEXIT_CODE=%s\n' "$submission_status" >> "$submission_log"
  cat "$submission_log"
  return "$submission_status"
}
run_logged "$submission_logs/lean_version.log" lean --version
run_logged "$submission_logs/lake_version.log" lake --version
run_logged "$submission_logs/source_check.log" python3 scripts/verify_submission.py sources
run_logged "$submission_logs/dependencies.log" python3 scripts/bootstrap_review_dependencies.py
python3 - <<'PY'
from pathlib import Path
import shutil
p = Path('.lake/build')
if p.is_symlink():
    raise SystemExit('Refusing to clean a symlinked project build directory')
if p.exists():
    shutil.rmtree(p)
print('CLEAN START: all project build artifacts removed; dependency caches retained')
PY
run_logged "$submission_logs/build.log" python3 scripts/compile_modules.py
run_logged "$submission_logs/statement_audit.log" lake env lean audit/StatementAudit.lean
run_logged "$submission_logs/all_axioms.log" lake env lean audit/AllAxioms.lean
printf 'ALL_SUBMISSION_COMPILATION_CHECKS_PASSED\n'
