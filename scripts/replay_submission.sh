#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
mkdir -p reports/verification reports/artifacts
submission_toolchain="$(lean --print-prefix)"
submission_export=reports/artifacts/final_proof.export.jsonl
set +e
lake env "$submission_toolchain/bin/leanexport" CACleanBlockConstruction -- \
  FixedLevelFaithful.fixed_level_target_of_quantitative_maynard \
  > "$submission_export" 2> reports/verification/export_stderr.log
submission_status=$?
set -e
printf 'COMMAND: leanexport CACleanBlockConstruction -- FixedLevelFaithful.fixed_level_target_of_quantitative_maynard\nEXIT_CODE=%s\n' \
  "$submission_status" > reports/verification/export.log
if [[ "$submission_status" -ne 0 ]]; then exit "$submission_status"; fi
set +e
lake env "$submission_toolchain/bin/leanchecker" --from-export "$submission_export" \
  > reports/verification/kernel_replay.log 2>&1
submission_status=$?
set -e
printf '\nEXIT_CODE=%s\n' "$submission_status" >> reports/verification/kernel_replay.log
cat reports/verification/kernel_replay.log
if [[ "$submission_status" -ne 0 ]]; then exit "$submission_status"; fi
python3 scripts/audit_proof_export.py "$submission_export" reports/verification/proof_export_audit.json
python3 scripts/verify_submission.py results
printf 'SUBMISSION_PROOF_REPLAY_PASSED\n'
