# Ongoing checkpoint workspace

All models and agents (Ultramath, Codex, or any other) doing active mathematical research during an ongoing checkpoint must stay in this folder while they work.

Keep here: progress and interim reports, scratch calculations, scripts, member reports, recovery notes, reviewer reports, and unfinished proof states. Save early and save often.

Do not edit the four handoff files in the parent `research/` directory during the round.

Between rounds the coordinator consolidates the material in this folder into the canonical research files and organizes everything outside this folder. Do not import historical archives, old ZIPs, or redundant transcripts.

Never push to `main`. Commit and push frequently on `alpha1-research` so work survives interruption or credit exhaustion. Fetch and reconcile the latest branch state before writing; never overwrite another run's work.

Checkpoint **89** is consolidated in [the active document, §11](../alpha1-separation.md). The next checkpoint is **90**.

Create `recovery/CP90/current-state.md` before the first save. From the repository root run `CHECKPOINT=90 bash research/ongoing_checkpoint/recovery/scripts/sync.sh once`, then verify the push and read the file back. Use `watch` in place of `once` for checks every 25 seconds. The helper includes Markdown directly under `recovery/CP90/scratch/` and `recovery/CP90/member-reports/` and Python files directly under `recovery/CP90/scripts/`. After the last verified save, stop the watcher before consolidation by creating `$(git rev-parse --git-dir)/research-sync-90.stop`. Move any previous stop file for that number aside before restarting.
