# Ongoing checkpoint workspace

All models and agents (Ultramath, Codex, or any other) doing active mathematical research during an ongoing checkpoint must stay in this folder while they work.

Keep here: progress and interim reports, scratch calculations, scripts, member reports, recovery notes, reviewer reports, and unfinished proof states. Save early and save often.

Do not edit the four handoff files in the parent `research/` directory during the round.

Between rounds the coordinator consolidates the material in this folder into the canonical research files and organizes everything outside this folder. Do not import historical archives, old ZIPs, or redundant transcripts.

Never push to `main`. Commit and push frequently on `alpha1-research` so work survives interruption or credit exhaustion. Fetch and reconcile the latest branch state before writing; never overwrite another run's work.

Checkpoint **86** is consolidated in [the active document, §8](../alpha1-separation.md). The next checkpoint is **87**.

For the next round, create `recovery/current-state.md`. From the repository root run `bash research/ongoing_checkpoint/recovery/scripts/sync.sh once` and verify the first remote save. Use `watch` in place of `once` for repeated checks every 25 seconds. The helper includes Markdown directly under `recovery/scratch/` and `recovery/member-reports/` and Python files directly under `recovery/scripts/`. Stop the watcher after a verified final save and before consolidation. A stop file at `$(git rev-parse --git-dir)/research-sync.stop` ends the loop. Move any previous stop file aside before a new run.
