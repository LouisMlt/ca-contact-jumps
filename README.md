# Fixed-level CA contact jumps in Lean

[![Lean build and kernel replay](https://github.com/LouisMlt/ca-contact-jumps/actions/workflows/verify-lean.yml/badge.svg?branch=main)](https://github.com/LouisMlt/ca-contact-jumps/actions/workflows/verify-lean.yml)
[![Source and archive checks](https://github.com/LouisMlt/ca-contact-jumps/actions/workflows/verify-archive.yml/badge.svg?branch=main)](https://github.com/LouisMlt/ca-contact-jumps/actions/workflows/verify-archive.yml)

Lean 4 sources for the fixed-level unbounded-jump theorem. For every fixed integer `k ≥ 1` and real `0 < α < 1`, the contact set is infinite, consecutive contacts divide one another, and their quotients have arbitrarily many distinct prime factors beyond every finite initial segment.

**Formal status:** the connected Lean theorem assumes one explicit mathematical hypothesis, `QuantitativeMaynardRequired`, a specialization of Maynard's published quantitative prime-cluster theorem. Maynard's theorem itself is not formalized here. This repository therefore supplies a conditional machine-checked implication, not an unconditional machine-checked proof.

## Main declaration

In namespace `FixedLevelFaithful`, [CACleanBlockConstruction.lean](CACleanBlockConstruction.lean) proves:

```lean
theorem fixed_level_target_of_quantitative_maynard
    (hMaynard : QuantitativeMaynardRequired) :
    ∀ k : ℕ, 1 ≤ k → ∀ alpha : ℝ, 0 < alpha → alpha < 1 →
      ∃ b : ℕ → ℕ, ContactEnumeration k alpha b ∧
        (∀ j, b j ∣ b (j+1)) ∧
        ∀ M J : ℕ, ∃ j, J ≤ j ∧ M ≤ omega (b (j+1)/b j)
```

The definitions in [FixedLevelFaithful.lean](FixedLevelFaithful.lean) retain classical CA maximization over all positive integers, all maximizing ties, the reference integer `55440`, and global supporting-line comparison with `λ ≥ 0`. The reference remains a competitor and is excluded from the reported contacts. `ContactEnumeration` enumerates every contact exactly once, starting at index zero. Divisibility makes the natural-number quotient exact; `omega` counts distinct prime divisors.

The endpoint `α = 1` is outside this theorem. The later endpoint and AC2 developments are outside this repository.

## External mathematical input

[MaynardRequired.lean](MaynardRequired.lean) defines the precise hypothesis. Its quantifier order is:

```text
For every m ≥ 2, choose K ≥ m before the admissible shift tuple h.
For every fixed positive, distinct, admissible tuple of length K,
choose c > 0 and T₀ ≥ 2 such that, for every integer T ≥ T₀,
at least c T/(log T)^K starts v in [T,2T] have at least m primes
among the distinct values v + hᵢ.
```

This is a weaker specialization of J. Maynard, *Dense clusters of primes in subsets*, Compositio Mathematica **152** (2016), 1517–1554, [Theorem 3.4](https://doi.org/10.1112/S0010437X16007296). Fix the short-interval parameter to `1/100`, use unit leading coefficients and `x = y = T`, and enlarge the threshold for the fixed shifts. The positive constant and threshold may depend on the tuple.

Contact existence and uniqueness, divisibility, the elementary growth and size estimates, threshold transitions, higher-power sparsity, clean windows and the local slope inequality are proved in the included sources; they are not additional premises of the final declaration.

## Palomar

[Challenge.lean](Challenge.lean) gives the auditable statement and its definitions using only Mathlib imports. [Solution.lean](Solution.lean) imports the existing proof without importing the Challenge. [comparator.json](comparator.json) selects the original theorem, and [formalization.yaml](formalization.yaml) records provenance and the quantitative Maynard premise.

## Verification evidence

The 24 mathematical source modules retain the proofs and definitions from the successful final review of **25 October 2026**. The Palomar version adds module headers and visibility annotations. The historical review recorded clean compilation, complete declaration and axiom reports, and replay of the final theorem's proof dependencies in Lean's standard kernel.

The only reported kernel axioms are `propext`, `Classical.choice` and `Quot.sound`. The explicit Maynard hypothesis is a theorem argument, not a kernel axiom. No proof holes or custom axioms are introduced.

Proof source correspondence and the archived verification evidence can be checked without installing Lean:

```sh
python3 scripts/verify_submission.py archive
```

See [the exact type and binders](reports/historical/statement_audit.log), [compilation log](reports/historical/clean_build.log), [kernel replay](reports/historical/kernel_replay.log), [proof-export audit](reports/historical/proof_export_audit.json), and [verification checks](reports/PACKAGE_CHECKS.json).

GitHub Actions has two checks. **Source and archived evidence checks** validates source identity, the historical reports, and script syntax. **Lean build and kernel replay** runs on pushes to `main` and can be dispatched manually. It starts from a clean checkout, installs the toolchain from `lean-toolchain`, fetches the exact dependency commits in `lake-manifest.json`, then compiles all 24 modules, prints the theorem types and axiom dependencies, and replays the proof with the pinned Lean kernel. [GitHub Actions runs](https://github.com/LouisMlt/ca-contact-jumps/actions)

The archive check uses the original packaging commit for historical checksums of the README, citation metadata, and the CI files that have since evolved. It checks the current mathematical sources and dependency pins against the unchanged source manifest, and compares every historical report with the original published tree. Use a full clone for these comparisons. Fresh archive logs are uploaded as `archive-verification-<commit>`.

The `lean-verification-<commit>` artifact on each run includes the commit and workflow identity, dependency pins, build and audit logs, and replay evidence. A successful replay produces `SUMMARY.json` with the scope and the external hypothesis. The successful 25 October evidence remains in `reports/historical/`.

## Reproduce the Lean build

Requirements: Bash, Python 3, Git, `elan`, network access for setup, and sufficient storage for Lean and the full Mathlib cache. Allow approximately 16 GB of free disk for a straightforward setup and proof export.

- Lean: `leanprover/lean4:v4.35.0`
- Mathlib: `56a005855ea17e0b0958f73ec801ae140b0a1679`
- All nine dependency revisions: [lake-manifest.json](lake-manifest.json)

Do not run `lake update`.

```sh
elan toolchain install leanprover/lean4:v4.35.0
python3 scripts/bootstrap_review_dependencies.py
lake exe cache get
bash scripts/check_submission.sh
bash scripts/replay_submission.sh
```

The check script removes local project artifacts and compiles every local module in dependency order against the pinned third-party cache. The replay script regenerates the proof export and checks it using the standard pinned Lean kernel; it is not a separate implementation of the kernel. If your home cache is unwritable, set `XDG_CACHE_HOME` to a writable directory before setup.

## Repository layout

- Root `*.lean`: the 24 mathematical modules in the final theorem's local import closure.
- `audit/`: complete declaration, hypothesis, binder and axiom inspection commands.
- `scripts/`: bootstrap, compilation, proof replay and evidence checks.
- `review/`: module order, original proof hashes and dependency/source manifests.
- `reports/historical/`: preserved successful verification evidence.

The article, cheat sheet, figures, dependency caches, compiled artifacts and large regenerable proof exports are intentionally excluded. Earlier conditional intermediate lemmas remain in the unchanged source, but add no hypotheses to the final theorem above.

## Citation and license

To cite the formalization, use the repository title and the commit you verified. The formalization is licensed under Apache-2.0. Louis Milhiet’s Paper I is available under CC BY 4.0. [Paper I on Hexagon](https://hexagonmath.org/2612.07269v1)
