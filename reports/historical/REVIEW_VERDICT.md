# Final statement and reproducibility audit

25 October 2026. Verdict: **the Maynard-only conditional milestone passes this
audit**. No additional unverified number-theoretic premise, stronger-than-published
Maynard requirement, statement mismatch or circular proof dependency was found.
The mathematical source is unchanged. This is conditional kernel verification,
not an unconditional machine-checked proof of the published Maynard theorem.

## 1. Exact connected declaration

The declaration in `CACleanBlockConstruction.lean` is:

```lean
namespace FixedLevelFaithful

theorem fixed_level_target_of_quantitative_maynard
    (hMaynard : QuantitativeMaynardRequired) :
    ∀ k : ℕ, 1 ≤ k → ∀ alpha : ℝ, 0 < alpha → alpha < 1 →
      ∃ b : ℕ → ℕ, ContactEnumeration k alpha b ∧
        (∀ j, b j ∣ b (j+1)) ∧
        ∀ M J : ℕ, ∃ j, J ≤ j ∧ M ≤ omega (b (j+1)/b j) :=
  fixed_level_of_clean_blocks
    (cofinal_clean_blocks_of_windows (clean_prime_windows_of_maynard hMaynard))

end FixedLevelFaithful
```

Inspection of the actual declaration, rather than just its source spelling,
finds no universe parameters and **six explicit binders**:
`hMaynard`, `k`, a proof of `1 ≤ k`, `alpha`, a proof of `0 < alpha`, and a
proof of `alpha < 1`. There are no implicit proposition or instance arguments.
The sequence `b` is chosen after `k, alpha`, and before `M, J`.
`statement_audit.log` contains the full elaborated kernel type with `pp.all`,
the proof term, the binder metadata, and all underlying definitions.

The complete external proposition in `MaynardRequired.lean` is:

```lean
def AdmissiblePositiveShifts {K : ℕ} (h : Fin K → ℕ) : Prop :=
  Function.Injective h ∧ (∀ i, 0 < h i) ∧
    ∀ p : ℕ, Nat.Prime p → ∃ a : ℕ, ∀ i : Fin K, ¬ p ∣ a+h i

def clusterStarts {K : ℕ} (h : Fin K → ℕ) (m T : ℕ) : Finset ℕ :=
  (Finset.Icc T (2*T)).filter (fun v => m ≤
    (Finset.univ.filter (fun i : Fin K => Nat.Prime (v+h i))).card)

def QuantitativeMaynardRequired : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∃ K : ℕ, m ≤ K ∧
    ∀ h : Fin K → ℕ, AdmissiblePositiveShifts h →
      ∃ c : ℝ, 0 < c ∧ ∃ T₀ : ℕ, 2 ≤ T₀ ∧ ∀ T : ℕ, T₀ ≤ T →
        c*(T : ℝ)/(Real.log (T : ℝ))^K ≤ (clusterStarts h m T).card
```

It is a definition of a proposition, never an asserted axiom or a theorem
claiming to prove Maynard. Its quantifier order is
`∀ m, ∃ K, ∀ h, ∃ c, ∃ T₀, ∀ T ≥ T₀`.

## 2. Comparison with the published theorem

Primary source: J. Maynard, *Dense clusters of primes in subsets*,
Compositio Mathematica **152** (2016), 1517–1554,
[Theorem 3.4, printed p. 1520](https://doi.org/10.1112/S0010437X16007296).
The publisher's final PDF and its theorem page were independently inspected.
The PDF SHA-256 is
`f532bf2a4f0474c3d9620f34a72f2de9ae76b769cddd27d19ad8fae3508575a0`.

The published result chooses a number of forms depending on the requested
prime multiplicity before choosing the admissible forms. It supplies a positive
lower bound proportional to `y/(log x)^K`, for sufficiently large `x`, in the
range `x^(7/12+ε) ≤ y ≤ x`, subject to the stated bounds on coefficients.
The formal interface is a sufficient **weaker specialization**, not a verbatim
formalization of the entire published theorem.

| Issue | Exact application and audit finding |
|---|---|
| Interval range | Fix `ε = 1/100`, take `x = y = T`. Since `7/12+1/100 = 89/150 < 1`, every sufficiently large integer `T` satisfies the required range. |
| Forms and coefficient conditions | Use `L_i(n)=n+h_i`. The leading coefficients are 1; each positive shift is fixed before the threshold is chosen. Enlarge that threshold so `h_i ≤ T` for all finitely many indices and the logarithmic coefficient bound holds. |
| Admissibility | The paper's absence of a fixed prime divisor of the product is equivalent to the displayed prime-by-prime condition. An integer residue can be replaced by its nonnegative representative modulo the prime, so using natural witnesses loses nothing. |
| Distinctness and counting | Injectivity makes the forms and their values distinct. Counting prime indices therefore agrees with counting the prime form values. |
| Quantifiers | `K` is chosen for `m` before the tuple, as required by the paper. Allowing the positive constant and threshold to depend on the fixed tuple asks for less uniformity. No constant is required to work for all tuples simultaneously. |
| Extra displayed `m ≤ K` | This follows from any positive lower bound on a nonempty admissible tuple's cluster count: a tuple of length less than `m` has count zero. A compiled compatibility example establishes this implication, using an explicit admissible factorial-shift tuple for every `K`. |
| Other restrictions | The formal interface drops the paper's exponential upper bound on `K`, restricts to integer dyadic intervals, positive shifts and `m ≥ 2`; these are weaker requirements. |
| Effectivity | Neither a computable constant nor an effective threshold is requested. The paper's discussion of ineffectivity causes no mismatch. |

Thus the published theorem supplies the exact proposition needed. This
specialization argument is an ordinary mathematical verification against a
published theorem; the published theorem itself and its general statement
have not been formalized in this project. No additional theorem about primes
is needed to justify the specialization.

## 3. Fidelity to the original mathematical target

| Object | Checked formal meaning |
|---|---|
| Divisor sum and abundance | `sigma n = ArithmeticFunction.sigma 1 n`; `rho n = sigma n / n` in the reals. A compiled example identifies `sigma` with the sum of positive divisors. |
| Classical CA integers | `CA n` means that for some real `eps > 0`, the positive integer `n` maximizes `rho n * n^(-eps)` over **all positive integers**. Weak comparison includes all ties. This is the classical `sigma(n)/n^(1+eps)` objective. |
| Domain | `D n` means `CA n ∧ 55440 ≤ n`. It contains the reference integer. |
| Fixed-level contacts | `X n = (log n)^alpha`, `Y n = rho n^k`. A contact other than 55440 globally maximizes `Y-lam*X` over all of `D`, for some `lam ≥ 0`. The reference remains a competitor. |
| Enumeration | `StrictMono b` and `Contact n ↔ ∃ j, b j=n` enumerate **every** contact exactly once in increasing order. This is an infinite sequence, not a selected subsequence. Zero-based indexing merely shifts the manuscript's index labels. |
| Divisibility and quotient | Actual natural-number divisibility `b j ∣ b (j+1)` is proved. Every denominator is at least 55440, so the natural quotient is exact and positive. A compiled example checks the multiplication identity and positivity. |
| Jump count and cofinality | `omega n = n.primeFactors.card` counts distinct prime divisors. `∀ M J, ∃ j ≥ J, M ≤ omega(b(j+1)/b j)` states unbounded jumps arbitrarily far along the enumeration. For nonnegative integer counts this is exactly the intended infinite limsup. |

The proof constructs clean prime windows from the quantitative prime count
after excluding the quantitatively sparse higher-exponent critical coordinates.
It turns each window into an actual consecutive CA block, including exact tie
behavior. The elementary growth and size estimates provide the needed contact
existence and geometric slope estimates. Interior block points are excluded
as contacts, forcing two consecutive contacts to span arbitrarily many fresh
prime factors. Divisibility transfers those factors to their exact quotient.
All these steps occur in the checked implication; they are not premises of
the final theorem. Earlier conditional interface lemmas remain in the source
but do not introduce extra hypotheses into this final declaration.

## 4. Compilation, dependencies and kernel evidence

* Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
* Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; all nine dependency
  revisions are locked in `lake-manifest.json`.
* The project was copied into a separate clean directory with **zero project
  oleans**. Official cached dependency archives were obtained in fresh
  dependency worktrees. `bash scripts/check.sh` compiled the entire project,
  the separately checked ordering/original-draft files, and all verification
  commands. Every command exited 0. This does not claim Mathlib was rebuilt
  from source.
* The supplied `scripts/reproduce_review.sh` was subsequently tested end to
  end. It again removed the project build directory, rebuilt all project
  proofs, repeated every declaration check and kernel replay, and exited 0.
  Its proof export is byte-for-byte identical to the first run. The preserved
  compiler output includes nonfatal module-system warnings.
* All 185 canonical theorem axiom reports reproduced identically, plus the
  separately preserved seven original draft reports. Every reported kernel
  axiom is among `propext`, `Classical.choice`, `Quot.sound`.
* The final theorem specifically reports exactly those three axioms. Its
  explicit `hMaynard` premise is not a kernel axiom. The statement audit also
  prints the three axiom types, rather than relying only on their names.
* The actual transitive proof closure was exported with proof bodies and
  replayed into an empty **standard Lean kernel**. `leanchecker` returned
  `Lean default kernel accepts the solution`, exit 0. This checks the final
  proof's dependencies independently of trusting imported theorem bodies
  merely because they were present in cached environments. It uses the same
  kernel implementation, not a separate proof assistant.
* The 273,460,891-byte export contains exactly three axiom records, with the
  standard names above. The final declaration is a theorem with a proof body;
  `QuantitativeMaynardRequired` is a proposition definition with a body.
  SHA-256: `d93e8ff5c3e5a2d41bd2be9cb12724af35be32aeea6a4acf6d803e5b165d9fb6`.
  See `proof_export_audit.json`, `export.log`, and `kernel_replay.log`.
* All 28 original root Lean source hashes were preserved. The audit file adds
  inspection commands and unnamed compatibility examples, not named theorem
  accumulation. The project import graph is acyclic. Kernel replay additionally
  checks that proof dependencies are legitimate declarations.

A reproducibility defect was found in the pre-existing shared Git stores:
full integrity scans reported missing objects belonging to historical commits.
The pinned working trees were complete. Each exact pin was then fetched afresh
from its upstream into an independent shallow repository; every tracked source
file was compared with the dependency used for compilation and was identical.
The review checkout's Git metadata was replaced with these verified shallow
repositories; all nine final full integrity scans passed. Both the initial
failure and successful resolution are preserved. No mathematical source was
changed to resolve this issue.

## 5. Remaining status

**Ordinary mathematics:** accepting the published Theorem 3.4, the inspected
specialization justifies the sole external input. No further unverified
number-theoretic claim was identified in the connected proof.

**Machine verification:** the project proves
`QuantitativeMaynardRequired → FixedLevelTarget`. It does not prove
`QuantitativeMaynardRequired`, and therefore does not provide an unconditional
machine-checked proof. The usual Lean kernel foundations and the checked
statement-to-mathematics correspondence remain part of the ordinary trust
boundary. No hidden custom axioms, proof holes or circular dependency were
found in the final proof closure.

The compact review archive contains complete project Lean sources, immutable
dependency pins, build/replay scripts, source hashes, and the detailed evidence.
The large proof export and original mathematical manuscripts remain preserved
in the working project; the export is regenerated by the reproduction script.
