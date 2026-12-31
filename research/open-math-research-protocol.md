# Research continuity protocol

**Current method.** For Open Math OS, use the Checkpoint 82 **swarms + backlog** method. For Codex, use local recovery records and durable Git synchronization to preserve work when credit runs out. These are separate environments with separate records; neither environment’s worker availability is inferred from the other, and this document sets no worker cap.

**Pack status through Checkpoint 84.** The active mathematical document and failed-approach ledger preserve the research state through §86 (Checkpoint 84). The last swarm programme was Checkpoint 82: five swarms ran, the user stopped it after swarm 5, and the planned 6- and 4-member swarms were not run. Checkpoints 83–84 were direct coordinator work. The Checkpoint 82 swarms + backlog method remains the preferred Open Math OS working method. Orchestrator-internal files (`plan.md`, `backlog.md`, raw member records) are not part of this handoff pack.

**Purpose.** Preserve the operating method in a form a fresh generalist frontier model can use without the historical conversation. This is an operational handoff, not a mathematical proof and not a rigid workflow.

**Companions in this pack.** [Active mathematical research document](alpha1-separation.md) · [Failed-approach ledger](alpha1-separation-failed-approaches.md) · [Paper I.5 LaTeX source](paper1_5_alpha1.tex). Source section numbers in the mathematical document and ledger are provenance labels only.

**Document authority.** `alpha1-separation.md` is the sole primary living mathematical document and the default destination for every checkpoint, including direct frontier research and swarm research. Update the failed-approach ledger only when negative knowledge or reopening conditions change, and this protocol only when the methodology evolves. Paper I.5 is read-only.

The active mathematical document incorporates results from earlier research checkpoints whose complete records are preserved separately for historical provenance and eventual formalization. These records are outside the active research environment and are not required for routine continuation. Do not seek or reconstruct historical context by default.

## 1. Outcome and evidence standard

The programme’s accepted outcome is an **unconditional proof of WSC/bounded jumps or a genuine prime-event counterexample**. Progress is measured by reduction of proof burden: hypotheses eliminated, residual configurations excluded, required rates weakened, and quantifiers simplified.

Every result carries an evidence label:

- **written:** an argument is displayed;
- **conditional:** it depends on a hypothetical failure configuration;
- **member-reported:** a swarm member supplied it;
- **coordinator-checked:** the coordinator read the decisive argument or reran the decisive check;
- **external:** a cited theorem with its exact source and hypotheses;
- **barrier:** a model or calculation limiting a method, not a prime counterexample.

Audits, reductions, real or algebraic models, finite computations, exact Lean cores, and branch closure are progress markers. Each marker states **proof burden before/after** and its remaining gap. The goal ledger remains `NOT YET` until the accepted outcome is checked.

## 2. Checkpoint appends and continuity against credit loss

Codex checkpoints preserve research against credit exhaustion and workspace deletion. The research branch `alpha1-research` of `https://github.com/LouisMlt/ca-contact-jumps` is the durable storage destination, separate from Lean formalization. Use `research/` for the four handoff files and `research/ongoing_checkpoint/recovery/` for live recovery material. Confirm the branch, access permissions and successful push/read-back before relying on remote persistence. Never push to the default branch or force-push.

**Shared branch handoff (both environments).** Open Math OS initializes the branch from the latest four-file package and publishes consolidated checkpoint updates after each swarm synthesis; its internal swarm workflow is unchanged. Codex and Open Math OS must not write concurrently to the same research branch without explicit coordination. Fetch and reconcile the latest branch state before writing; never overwrite another run's work. The four handoff files alone constitute normal reading context. Recovery files are not routine reading material. Do not import the full historical archive, old ZIPs, or redundant transcripts into the active research directory.

**Live synchronization (Codex only).** Keep each round in a distinct `research/ongoing_checkpoint/recovery/CP<number>/` directory. Use `current-state.md` there as a small resume index and its `scratch/`, `scripts/` and `member-reports/` subdirectories for exact working material. From the repository root set `CHECKPOINT` to the number and export it before running `bash research/ongoing_checkpoint/recovery/scripts/sync.sh once`. Confirm the remote save and read-back, then use `watch` in place of `once`. The helper collects Markdown directly in `scratch/` and `member-reports/` and Python files directly in `scripts/`. Its stop and verification files are `research-sync-<number>.stop` and `research-sync-<number>.verified` in the Git directory. At consolidation, verify the last remote save and stop the watcher. Summarize unfinished work in the handoff and record the verified commit and paths for the exact notes and reproducible scripts. Once preserved, those files can remain in Git history without a separate live checkpoint folder.

During research, direct scratchpad writes and subagent output to the live numbered directory or copy meaningful changes there immediately. Prefer a deterministic filesystem watcher or periodic synchronization process if the environment supports it. Serialize Git operations, debounce changes, stage only the designated research paths, commit changed files, push and verify the remote commit. Test this mechanism before deep research; do not assume background processes or network access survive tool calls. If unavailable, explicitly commit and push after each meaningful saved proof-state change or member report, before further substantial work. Do not wait for final synthesis. Record failed pushes and retry when possible; local-only work is not durable. If remote access is blocked, report the limitation and use local recovery plus downloadable exports when possible. Never stage credentials, environment files, caches, or unrelated repository changes. Preserve exact mathematics and relevant reproducible scripts, not hidden reasoning or indiscriminate logs. At consolidation, remove superseded recovery files from the live tree only after their useful content is incorporated or preserved in verified remote history; retain unresolved work. Git history is storage, not a default retrieval target.

### During a round — Codex only

**Interruption-safe persistence.** Assume Codex credit may run out abruptly, without a warning or a visible remaining budget. This rule applies to direct frontier work and Codex subagents, not to Open Math OS, whose existing swarm and persistence procedures remain unchanged.

Maintain lightweight, unnumbered recovery records in the temporary Codex workspace throughout the run. Save each substantial discovery, intermediate argument, unfinished proof state, and received subagent report as soon as it becomes available, before starting another substantial investigation or review. Subagents should save their own intermediate work rather than waiting to return a final report. For prolonged work without a completed result, save the current mathematical state at natural intermediate milestones. Do not defer persistence until final synthesis or rely on awareness of remaining credits.

After each meaningful result, proof-state change, or member report, persist locally:

```text
Run/member and direction:
Current claim and exact proof state:
Current inequality, calculation, or construction:
Files and scripts produced:
Checks run and their scope:
First unproved step and next action:
Review status (unreviewed / rejected with gap / accepted):
Credit or call usage remaining, if visible:
```

These recovery records are written continuously and kept lightweight. They are not numbered mathematical checkpoints, do not require a full document rewrite or ZIP rebuild, and do not replace the mandatory consolidated checkpoint. Preserve exact mathematical details sufficient to resume, not merely a progress summary.

**After an interruption (Codex only).** On resumption, fetch the verified remote research branch, reconcile any surviving local changes, read the recovery index and selectively recover saved coordinator and member records, scripts, unfinished arguments, and pending reviews before launching new work. Reconcile them with the last consolidated checkpoint, identify the first unresolved step, and continue without repeating completed work. Mark missing or unrecoverable material explicitly; do not assume unsaved reasoning or unfinished subagent outputs survived. Consolidate recovered results into the active mathematical document under the normal checkpoint procedure. Recovery depends on successful remote synchronization or surviving local files; unsaved reasoning is not recoverable.

### End of a round

**One checkpoint append is always required.** Append it to `alpha1-separation.md`, the primary living mathematical document, not to a separate results file or to this protocol. Preserve complete new mathematical arguments, not just summaries. This is the only mandatory update among the handoff documents; internal operational records remain governed by their own workflow.

The append contains the run parameters, member directions, results with evidence labels, proof burden before/after, checks and their scope, corrections, active next actions, blocked routes with reopening conditions, pending reviews, and file paths/hashes.

Use this append procedure:

1. Back up the primary document to `.scratch/` and record its hash.
2. Update its header and any reading guide or checkpoint index present.
3. Append the new checkpoint after the last section.
4. Verify that earlier mathematical sections remain byte-identical except for explicitly documented corrections; header and index updates are allowed. Record the new hash.
5. Leave historical snapshots unchanged.
6. Publish the consolidated checkpoint to the research branch and verify the remote commit; retain the normal downloadable ZIP handoff.

Compaction is optional between rounds. It is not required during a Codex round and is never a reason to interrupt active work.

## 3. Open Math OS: launch card and adaptive swarm management

Before the first swarm, state the parameters explicitly in the conversation and in the orchestrator's internal `plan.md` (not part of this pack):

```text
Goal and acceptance criterion:
Planned worker sequence:
Model(s) and reasoning effort:
Minutes per swarm:
Model calls per member and total call budget:
Member directions and success criteria:
Coordinator/reviewer capacity:
Checkpoint required after every swarm:
```

**Checkpoint 82 launch example.** The planned worker sequence was **16, 14, 12, 10, 8, 6, 4**. The first five swarms used `mistralai/mistral-5-flash`, maximum reasoning effort, 120 minutes, and 500 calls per member, with total budgets 16,000, 14,000, 12,000, 10,000, and 8,000 respectively. The fifth was stopped early by the user; the 6- and 4-worker swarms were not started. This is a historical launch record, not a fixed allocation rule.

Within an already launched swarm programme, after its initial launch card has been stated, subsequent swarms may start **without waiting for further user confirmation**. Worker availability is inspected at each launch and recorded; this document imposes no numerical cap. A user stop or plan-change instruction takes precedence and is recorded. If the backlog supplies no genuinely new mechanism, the coordinator moves to synthesis rather than launching mechanically.

## 4. Autonomous exploration: member operating record

Each member begins by registering a distinct direction. The brief contains the exact target, necessary definitions, known obstructions, blocked routes, success criterion, and required report format.

During the swarm, the member:

- works in its own directory and shares findings on the common board;
- preserves reports, scripts, transcripts, and the exact current proof state;
- continues or pivots until the time/call limit rather than stopping at an intermediate promising result;
- records the current inequality, next calculation, unresolved quantifier, and proof burden before/after;
- labels its reports as member-reported working mathematics pending review.

Primary-document edits are made by the coordinator during synthesis, not independently by members.

## 5. Subagent orchestration: coordinator review and verdicts

While a swarm runs, the coordinator monitors duplicate directions and pending reports. Submitted work receives independent review where available, followed by the coordinator’s verdict.

For each decisive submission, the coordinator:

1. reads the clean claim and its hypotheses, quantifiers, and parameter order;
2. checks the decisive logical steps and cited external statements;
3. reruns decisive scripts or hand calculations and records their exact scope;
4. records checks skipped, reviewer/model identity, and any remaining gap.

An acceptance verdict requires the checked unconditional outcome. A rejection identifies the first gap precisely and returns it to the member, which continues in the same direction. A later closure records the obstruction and a reopening condition.

Frontier models are used for new mechanisms, dependency synthesis, and final judgment. Smaller or faster models are used for scouts, routine algebra, finite computations, literature search, and first-pass falsification. An independent critic reviews results others will rely on; model diversity assists review but does not replace reading the proof.

Resource usage, early exits, and unused time/calls are recorded separately from mathematical exhaustion. A budget ending is a process event, not evidence of impossibility.

## 6. End-of-swarm synthesis and mandatory checkpoint

After every swarm, the coordinator:

1. reads the final reports and reruns decisive checks;
2. synthesizes compatible results, contradictions, and missing dependencies;
3. records proof burden before/after and the exact remaining target;
4. updates the orchestrator's internal `backlog.md` (if used; not part of this pack);
5. decides the next allocation or moves to synthesis;
6. appends **one checkpoint** to the primary working research document using §2’s procedure.

The checkpoint records run parameters and usage, member results with evidence labels, corrections/retractions, verification scope, proof burden before/after, active next actions, blocked reopening conditions, pending verdicts, the next-allocation rationale, and file paths/hashes.

The mathematical results section contains results only. Comparisons of models, checkpoints, or allocation strategies belong in a separate methodological note.

## 7. Backlog and research prioritisation

The orchestrator's internal backlog (if used; not part of this pack) is the continuity record. Preserve these fields:

| Backlog area | Required fields |
|---|---|
| **Active** | ID, direction and evidence, exact next action |
| **Blocked** | ID, mechanism and present obstruction, reopening condition |
| **Dormant** | ID, direction, reason dormant and review trigger |
| **Review log** | Verdict, checks performed, backlog changes, next assignment |
| **Next plan** | Members, model, reasoning effort, time, calls/budget, directions, success criteria |

The next allocation uses active directions or directions with an explicit reopening condition. Each assignment states its own success criterion and quantifier order. Fixed $R,t,k,J,\eta$ and height limsups precede outer limits; independence graphs are recomputed after recentering.

Promising partial work stays active with its current inequality and next calculation. When a swarm exhausts its assignments, the backlog drives synthesis or a new mechanism rather than repetition of exhausted directions.

## 8. Verification and acceptance standards

Inherited results may be used according to their stated hypotheses, scope and evidence labels without systematic retrospective re-verification. Prioritize forward mathematical progress and verification of new arguments. Investigate inherited results when a concrete inconsistency or consequential mathematical doubt arises; prefer independent mathematical reasoning rather than historical retrieval. Full Lean formalization is a separate downstream phase, not a prerequisite for routine checkpoint progress. The unconditional outcome and its decisive dependencies must still be checked before acceptance.

Every checkpoint distinguishes the following:

- finite computations are consistency checks, not asymptotic evidence;
- real-base and algebraic-integer models are barriers, not prime counterexamples;
- Lean modules certify only the statements actually built and audited, with `#print axioms` and statement comparison recorded;
- external theorems are used with their exact hypotheses and primary source;
- corrections and retractions are recorded immediately, with dependent claims re-derived.

Fixed parameters and height limits retain their stated order. A fixed-dimension estimate is not applied to a growing list without a uniformity argument. Member confidence and board consensus are not substitutes for the coordinator’s reading.

## 9. Documentation, compaction and fresh-model handoff

Compaction is an optional between-round operation by the user or coordinator. It is not required during an active Codex or Open Math OS round.

Before each compaction, preserve an immutable snapshot of the current primary mathematical document and retain raw member records separately. Compact the active document in place for the next round; it remains `alpha1-separation.md`. Update the failed-approach ledger and this protocol only if their respective content needs revision. Historical snapshots remain read-only and outside the active research environment; do not include them in fresh-model handoff packages.

Original section and theorem references remain attached to compressed claims as provenance labels. Record file hashes, compression ratios, and unverified items as appropriate, without introducing historical retrieval instructions into the active package.

**Notation normalisation is part of compaction.** Before releasing a compressed pack, reserve unambiguous global symbols (in the Checkpoint 84 map the six global assertions are sans-serif $\mathsf F,\mathsf G,\mathsf H,\mathsf P,\mathsf A,\mathsf B$), patch or list every local reuse of those letters, keep a symbol table near the top, and update it whenever a symbol is renamed relative to the source.

A fresh-model handoff fits on one page:

```text
Goal and acceptance criterion:
Current exact target and first missing inequality:
Proof burden before/after the latest result:
Active directions and next actions:
Blocked routes and reopening conditions:
Files and source hashes:
Checks run and checks skipped:
Models, members, budgets, and pending reviews:
First gap and next recommended action:
```

The three documents have distinct roles: the active mathematical document records **what is known**, the failed-approach ledger records **what has failed and why**, and this protocol records **how work continues without loss**.

## 10. Evidence and limits of the current method

Checkpoint 82 ran five swarms with zero accepted solutions. It produced useful restrictions, corrections, and a sharper remaining occupancy target, but no unconditional resolution. Checkpoints 83–84 were direct coordinator work after the swarm programme; they produced further pair exclusions and prime-power arithmetic restrictions and again no unconditional resolution. Early member exits and unused allocations demonstrate resource limits, not mathematical impossibility.

The preference for Checkpoint 82’s swarms + backlog method is the user’s current assessment, not a controlled proof that it is superior to every alternative. Worker sequences, models, and budgets are experimental inputs adapted to direction supply and review capacity. Checkpoints 83–84 did not change the preferred swarm method; they were conducted without a swarm.

The method improves when raw work is persisted earlier, swarms are sized to genuine directions, decisive dependency chains receive independent review, syntheses remain results-only, and corrections remain visible. Its central purpose is simple: **continue the proof from recorded state, without losing performed work or mistaking activity for resolution.**
