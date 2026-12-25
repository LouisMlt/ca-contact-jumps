module

public import CAFoundation

public section

/-! Precise fixed-shift specialization needed from published Maynard Theorem
3.4 (2016), with x=y=T. This file defines the input proposition only. It does
not postulate it as an axiom, prove it, or import the prime-gap research library. -/
noncomputable section
open scoped BigOperators
namespace FixedLevelFaithful

@[expose] def AdmissiblePositiveShifts {K : ℕ} (h : Fin K → ℕ) : Prop :=
  Function.Injective h ∧ (∀ i, 0 < h i) ∧
    ∀ p : ℕ, Nat.Prime p → ∃ a : ℕ, ∀ i : Fin K, ¬ p ∣ a+h i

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

end FixedLevelFaithful
