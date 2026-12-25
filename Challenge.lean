module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.NumberTheory.ArithmeticFunction.Misc

/-!
For fixed k ≥ 1 and 0 < alpha < 1, the classical CA contacts form a
strictly increasing infinite sequence. Consecutive contacts divide one another,
and their quotients have arbitrarily many distinct prime factors beyond every
finite initial segment. The reference integer 55440 competes in the supporting
line test and is excluded from the sequence.

The theorem takes a quantitative fixed-shift consequence of James Maynard's
*Dense clusters of primes in subsets*, Theorem 3.4, as its sole external
mathematical premise. The proof placeholder below marks the statement for
Comparator. The Solution imports the original proof and uses its original definitions.
-/

public section

noncomputable section

namespace FixedLevelFaithful

/-- Sum of the positive divisors of n. -/
@[expose] def sigma (n : ℕ) : ℕ := ArithmeticFunction.sigma 1 n
/-- Divisor sum normalized by n. -/
@[expose] def rho (n : ℕ) : ℝ := (sigma n : ℝ) / (n : ℝ)
/-- Classical CA objective σ(n) / n^(1 + eps). -/
@[expose] def caObjective (eps : ℝ) (n : ℕ) : ℝ := rho n * (n : ℝ) ^ (-eps)

/-- At a positive parameter eps, n maximizes the CA objective over all positive integers. Ties are allowed. -/
@[expose] def GlobalCAMax (eps : ℝ) (n : ℕ) : Prop :=
  0 < n ∧ 0 < eps ∧ ∀ m : ℕ, 0 < m → caObjective eps m ≤ caObjective eps n

/-- A classical colossally abundant integer at some positive parameter. -/
@[expose] def CA (n : ℕ) : Prop := ∃ eps : ℝ, GlobalCAMax eps n
/-- CA competitors at or above the reference integer 55440. -/
@[expose] def D (n : ℕ) : Prop := CA n ∧ 55440 ≤ n
/-- Horizontal coordinate, the alpha-th power of the natural logarithm. -/
@[expose] def X (alpha : ℝ) (n : ℕ) : ℝ := (Real.log (n : ℝ)) ^ alpha
/-- Vertical coordinate, the k-th power of the normalized divisor sum. -/
@[expose] def Y (k : ℕ) (n : ℕ) : ℝ := rho n ^ k

/-- An allowed point admitting a global upper supporting line of nonnegative slope. -/
@[expose] def GlobalContact (Allowed : ℕ → Prop) (x y : ℕ → ℝ) (n : ℕ) : Prop :=
  Allowed n ∧ ∃ lam : ℝ, 0 ≤ lam ∧
    ∀ m : ℕ, Allowed m → y m - lam * x m ≤ y n - lam * x n

/-- A contact on the CA competitor set, excluding the reference integer from the contacts. -/
@[expose] def Contact (k : ℕ) (alpha : ℝ) (n : ℕ) : Prop :=
  n ≠ 55440 ∧ GlobalContact D (X alpha) (Y k) n

/-- The number of distinct prime divisors. -/
@[expose] def omega (n : ℕ) : ℕ := n.primeFactors.card

/-- Zero-based enumeration of exactly the manuscript's contact set. -/
@[expose] def ContactEnumeration (k : ℕ) (alpha : ℝ) (b : ℕ → ℕ) : Prop :=
  StrictMono b ∧ ∀ n, Contact k alpha n ↔ ∃ j, b j = n

/-- Positive distinct shifts that omit a residue class modulo every prime after negation. -/
@[expose] def AdmissiblePositiveShifts {K : ℕ} (h : Fin K → ℕ) : Prop :=
  Function.Injective h ∧ (∀ i, 0 < h i) ∧
    ∀ p : ℕ, Nat.Prime p → ∃ a : ℕ, ∀ i : Fin K, ¬ p ∣ a+h i

/-- Starts in the inclusive interval [T, 2T] for which at least m shifts give primes. -/
@[expose] def clusterStarts {K : ℕ} (h : Fin K → ℕ) (m T : ℕ) : Finset ℕ :=
  (Finset.Icc T (2*T)).filter (fun v => m ≤
    (Finset.univ.filter (fun i : Fin K => Nat.Prime (v+h i))).card)

/-- Uniform positive dyadic density for every fixed positive admissible tuple.
K is chosen for m before the tuple; c and T₀ may depend on that tuple. Mere
infinitude does not meet this interface. No assertion of this proposition occurs. -/
@[expose] def QuantitativeMaynardRequired : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∃ K : ℕ, m ≤ K ∧
    ∀ h : Fin K → ℕ, AdmissiblePositiveShifts h →
      ∃ c : ℝ, 0 < c ∧ ∃ T₀ : ℕ, 2 ≤ T₀ ∧ ∀ T : ℕ, T₀ ≤ T →
        c*(T : ℝ)/(Real.log (T : ℝ))^K ≤ (clusterStarts h m T).card

/-- The fixed-level contact jump theorem, conditional on the quantitative Maynard premise. -/
theorem fixed_level_target_of_quantitative_maynard
    (hMaynard : QuantitativeMaynardRequired) :
    ∀ k : ℕ, 1 ≤ k → ∀ alpha : ℝ, 0 < alpha → alpha < 1 →
      ∃ b : ℕ → ℕ, ContactEnumeration k alpha b ∧
        (∀ j, b j ∣ b (j+1)) ∧
        ∀ M J : ℕ, ∃ j, J ≤ j ∧ M ≤ omega (b (j+1)/b j) := by
  sorry

end FixedLevelFaithful
