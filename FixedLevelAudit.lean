module

public import Mathlib

public section

/-
# Fixed-level CA jump audit — FORMALIZATION DRAFT ONLY

Compiled with the pinned Lean/Mathlib release; see reports/VERIFICATION_STATUS.md
and the literal compiler logs for evidence and the dependency ledger.
Deep number-theoretic connections remain explicit hypotheses.
-/

noncomputable section

namespace FixedLevelAudit

/-! ## I. Parameter ordering: the part following from the two optimization
inequalities alone. The logarithmic interpretation is outside this lemma. -/

theorem parameter_order_of_distinct_unique_optimizers
    (u v Ra Rb epsA epsB : ℝ)
    (huv : u < v)
    (hA : Ra - epsA * u ≥ Rb - epsA * v)
    (hB : Rb - epsB * v ≥ Ra - epsB * u)
    (hDistinct : epsA ≠ epsB) :
    epsB < epsA := by
  have hle : epsB ≤ epsA := by
    by_contra hn
    have he : epsA < epsB := lt_of_not_ge hn
    have hp : 0 < (epsB - epsA) * (v - u) :=
      mul_pos (sub_pos.mpr he) (sub_pos.mpr huv)
    nlinarith
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact hlt
  · exact False.elim (hDistinct heq.symm)

/-! ## II. Finite threshold model for prime-exponent monotonicity.
The connection between this count and the exponent of a genuine classical
CA maximizer is a DEEP UNVERIFIED INPUT from the CA threshold theorem.
The finite cutoff K must exceed the actual exponent for that prime/state.
-/

@[expose] def thresholdCount (F : ℕ → ℕ → ℝ) (K p : ℕ) (eps : ℝ) : ℕ :=
  ((Finset.range K).filter (fun a => eps < F p (a+1))).card

theorem threshold_count_monotone
    (F : ℕ → ℕ → ℝ) (K p : ℕ) (epsA epsB : ℝ)
    (hOrder : epsB ≤ epsA) :
    thresholdCount F K p epsA ≤ thresholdCount F K p epsB := by
  unfold thresholdCount
  apply Finset.card_le_card
  intro a ha
  simp only [Finset.mem_filter] at ha ⊢
  exact ⟨ha.1, lt_of_le_of_lt hOrder ha.2⟩

theorem threshold_support_monotone
    (F : ℕ → ℕ → ℝ) (K p : ℕ) (epsA epsB : ℝ)
    (hOrder : epsB ≤ epsA)
    (hSupported : 0 < thresholdCount F K p epsA) :
    0 < thresholdCount F K p epsB := by
  exact lt_of_lt_of_le hSupported
    (threshold_count_monotone F K p epsA epsB hOrder)

/-! ## III. Three-point strict supporting-line exclusion.
This is the real-geometry content of manuscript Lemma 4.1. -/

theorem three_point_exclusion
    (x0 x1 x2 y0 y1 y2 lam : ℝ)
    (hx01 : x0 < x1) (hx12 : x1 < x2)
    (hSlope : (y1 - y0) / (x1 - x0) <
              (y2 - y1) / (x2 - x1)) :
    y1 - lam * x1 < y0 - lam * x0 ∨
      y1 - lam * x1 < y2 - lam * x2 := by
  have hcross : (y1 - y0) * (x2 - x1) <
      (y2 - y1) * (x1 - x0) :=
    (div_lt_div_iff₀ (sub_pos.mpr hx01) (sub_pos.mpr hx12)).mp hSlope
  by_contra hh
  push Not at hh
  obtain ⟨hleft, hright⟩ := hh
  have hl : lam * (x1 - x0) ≤ y1 - y0 := by
    nlinarith
  have hr : y2 - y1 ≤ lam * (x2 - x1) := by
    nlinarith
  have hla := mul_le_mul_of_nonneg_right hl
    (le_of_lt (sub_pos.mpr hx12))
  have hra := mul_le_mul_of_nonneg_right hr
    (le_of_lt (sub_pos.mpr hx01))
  nlinarith

/-! Exclusion along any finite strictly-increasing-slope chain.
`Allowed` means comparison points; `Contact` includes the supporting-line
maximizer property as an EXPLICIT hypothesis (no CA results hidden here). -/

theorem exclude_internal_chain_points
    (Allowed Contact : ℕ → Prop)
    (state : ℕ → ℕ) (X Y : ℕ → ℝ) (r : ℕ)
    (hAllowed : ∀ i, i ≤ r → Allowed (state i))
    (hX : ∀ i, i < r → X (state i) < X (state (i+1)))
    (hSlopes : ∀ i, i+2 ≤ r →
      (Y (state (i+1)) - Y (state i)) /
          (X (state (i+1)) - X (state i)) <
      (Y (state (i+2)) - Y (state (i+1))) /
          (X (state (i+2)) - X (state (i+1))))
    (hContact : ∀ n, Contact n → ∃ lam : ℝ,
      ∀ m, Allowed m → Y n - lam * X n ≥ Y m - lam * X m) :
    ∀ i, i+2 ≤ r → ¬ Contact (state (i+1)) := by
  intro i hi hCenter
  obtain ⟨lam, hMax⟩ := hContact _ hCenter
  have hi0 : i ≤ r := by omega
  have hi1 : i+1 < r := by omega
  have hi2 : i+2 ≤ r := hi
  have hex := three_point_exclusion
    (X (state i)) (X (state (i+1))) (X (state (i+2)))
    (Y (state i)) (Y (state (i+1))) (Y (state (i+2))) lam
    (hX i (by omega)) (hX (i+1) hi1) (hSlopes i hi)
  rcases hex with hLeft | hRight
  · exact (not_lt_of_ge (hMax _ (hAllowed i hi0))) hLeft
  · exact (not_lt_of_ge (hMax _ (hAllowed (i+2) hi2))) hRight

/-! ## IV. Exactly what remains from the transformed-slope calculation.
This inequality is merely restated as an EXPLICIT input. The nontrivial
calculus/multiplicativity proof of manuscript formula (6) is NOT provided.
-/

@[expose] def localSlopeLowerBound (t p H alpha : ℝ) (k : ℕ) : ℝ :=
  (1 - alpha) * Real.log p / (t + 2 * Real.log p)
  - (k : ℝ) * H / p - H / (p * Real.log p)

/-! A conditional consequence of the exact (unformalized) logarithmic bound.
The proof of formula (6) itself is NOT present; `hExactBound` is intentionally
an explicit mathematical premise. -/

theorem slope_strict_of_local_log_bound
    (sp sq t p H alpha : ℝ) (k : ℕ)
    (hsp : 0 < sp) (hsq : 0 < sq)
    (hExactBound : localSlopeLowerBound t p H alpha k ≤
       Real.log (sq / sp))
    (hPositive : 0 < localSlopeLowerBound t p H alpha k) :
    sp < sq := by
  have hlogpos : 0 < Real.log (sq / sp) :=
    lt_of_lt_of_le hPositive hExactBound
  have hquotpos : 0 < sq / sp := div_pos hsq hsp
  have hloglt : Real.log (1 : ℝ) < Real.log (sq / sp) := by
    simpa using hlogpos
  have hquot : (1 : ℝ) < sq / sp :=
    (Real.log_lt_log_iff (by norm_num : (0 : ℝ) < 1) hquotpos).mp hloglt
  have hmul : (1 : ℝ) * sp < sq :=
    (lt_div_iff₀ hsp).mp hquot
  simpa using hmul

/-! ## V. Abstract 'limsup = +infinity' equivalence.
For nonnegative integer jump counts, this cofinal formulation is equivalent
to an infinite limsup, once the contact enumeration/division is established.
-/

@[expose] def CofinallyUnboundedJumps (b : ℕ → ℕ) (jumpCount : ℕ → ℕ) : Prop :=
  ∀ m J : ℕ, ∃ j : ℕ,
    J ≤ j ∧ m ≤ jumpCount (b (j+1) / b j)

/-! The crucial global bridge is represented by hBlocks. It MUST be proved
from: clean prime blocks, the strict-slope exclusion above, CA contact
uniqueness and divisibility, and enumeration/bracketing of contacts. The
arithmetical meaning of jumpCount is represented by hPrimeCount. Both are
explicit dependencies. This theorem alone is NOT the original CA claim. -/

theorem cofinally_unbounded_of_absorbed_prime_blocks
    (b : ℕ → ℕ) (jumpCount : ℕ → ℕ)
    (hBlocks : ∀ m J : ℕ, ∃ r j : ℕ, ∃ S : Finset ℕ,
      m ≤ r ∧ J ≤ j ∧ r ≤ S.card ∧
      0 < b (j+1) / b j ∧
      (∀ p ∈ S, Nat.Prime p ∧ p ∣ b (j+1) / b j))
    (hPrimeCount : ∀ (q : ℕ) (S : Finset ℕ),
      0 < q → (∀ p ∈ S, Nat.Prime p ∧ p ∣ q) →
      S.card ≤ jumpCount q) :
    CofinallyUnboundedJumps b jumpCount := by
  intro m J
  obtain ⟨r, j, S, hmr, hJj, hrS, hqpos, hp⟩ := hBlocks m J
  refine ⟨j, hJj, ?_⟩
  exact le_trans hmr (le_trans hrS (hPrimeCount _ S hqpos hp))

/-! Pending compilation checks; no output is asserted. -/
#print axioms parameter_order_of_distinct_unique_optimizers
#print axioms threshold_count_monotone
#print axioms threshold_support_monotone
#print axioms three_point_exclusion
#print axioms exclude_internal_chain_points
#print axioms slope_strict_of_local_log_bound
#print axioms cofinally_unbounded_of_absorbed_prime_blocks

end FixedLevelAudit
