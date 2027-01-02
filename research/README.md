# alpha1-research branch

This branch holds the active mathematical research for the alpha=1 separation programme, separate from the Lean formalization on `main`. The four handoff files live in this directory:

- [alpha1-separation.md](alpha1-separation.md) — the sole primary living mathematical document; append checkpoints here between rounds.
- [alpha1-separation-failed-approaches.md](alpha1-separation-failed-approaches.md) — the failed-approach and corrections ledger.
- [open-math-research-protocol.md](open-math-research-protocol.md) — the operating protocol.
- [paper1_5_alpha1.tex](paper1_5_alpha1.tex) — Paper I.5 LaTeX source (read-only).

## During a checkpoint: work only inside `ongoing_checkpoint/`

All models and agents (Ultramath, Codex, or any other) doing mathematics research during an ongoing checkpoint must keep their working material inside `research/ongoing_checkpoint/`:

- progress and interim reports;
- scratch calculations, scripts, member reports, and recovery notes;
- unfinished proof states and reviewer reports.

Do not edit the four top-level handoff files while a checkpoint is in progress. In particular, do not append to `alpha1-separation.md` during the round; save the progress report in `ongoing_checkpoint/` first.

## Between rounds: reorganize everything outside `ongoing_checkpoint/`

Between rounds the coordinator consolidates the work in `ongoing_checkpoint/` into the canonical files (append the completed checkpoint to `alpha1-separation.md`, update the failed-approach ledger and protocol only when needed), preserves or archives useful material, and organizes the rest of the tree outside `ongoing_checkpoint/`. Do not import historical archives, old ZIPs, or redundant transcripts. Remove superseded checkpoint material only after its useful content is recorded in the canonical files or preserved in verified Git history.

Never push to `main`. Commit and push frequently on `alpha1-research` so work survives interruption or credit exhaustion. Fetch and reconcile the latest branch state before writing; never overwrite another run's work.

Checkpoint **86** is consolidated in [§8](alpha1-separation.md#8-checkpoint-86--offset-laws-and-recurrence-of-local-prime-patterns). Checkpoint **87** is consolidated in [§9](alpha1-separation.md#9-checkpoint-87--the-first-unbounded-level-and-arithmetic-of-higher-hits), including the post-consolidation correction to (376). Checkpoint **88** is consolidated in [§10](alpha1-separation.md#10-checkpoint-88--prime-power-convergents-and-selected-radii). Checkpoint **89** is consolidated in [§11](alpha1-separation.md#11-checkpoint-89--congruences-ratio-counts-and-translated-patterns). Its [separate folder](checkpoints/CP89/) retains research notes and checks outside the active reading pack. Checkpoint **90** is consolidated in [§12](alpha1-separation.md#12-checkpoint-90--testing-the-arithmetic-of-a-common-height). See the [strategic assessment](alpha1-separation.md#125-strategic-assessment-and-transfer-of-proof-methods) and [separate supporting material](checkpoints/CP90/). Earlier recovery records remain in Git history. The next checkpoint is **91** with an empty workspace in [ongoing_checkpoint/recovery/CP91/](ongoing_checkpoint/recovery/CP91/).
