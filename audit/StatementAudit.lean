module

import CACleanBlockConstruction

/-! Audit commands and compatibility examples only. No new named mathematical
theorems or assumptions are introduced. -/
open Lean Elab Command Meta

#print FixedLevelFaithful.fixed_level_target_of_quantitative_maynard
#print axioms FixedLevelFaithful.fixed_level_target_of_quantitative_maynard
#print propext
#print Classical.choice
#print Quot.sound

run_cmd do
  let ci ← getConstInfo `FixedLevelFaithful.fixed_level_target_of_quantitative_maynard
  logInfo m!"UNIVERSE_PARAMETERS: {repr ci.levelParams}"
  liftTermElabM do
    forallTelescope ci.type fun xs result => do
      for i in [:xs.size] do
        let d ← getFVarLocalDecl xs[i]!
        logInfo m!"BINDER[{i}]: name={d.userName}; binderInfo={repr d.binderInfo}; type={d.type}"
      logInfo m!"FINAL_RESULT: {result}"

set_option pp.all true in
#check @FixedLevelFaithful.fixed_level_target_of_quantitative_maynard

#print FixedLevelFaithful.QuantitativeMaynardRequired
#print FixedLevelFaithful.AdmissiblePositiveShifts
#print FixedLevelFaithful.clusterStarts
#print FixedLevelFaithful.sigma
#print FixedLevelFaithful.rho
#print FixedLevelFaithful.caObjective
#print FixedLevelFaithful.GlobalCAMax
#print FixedLevelFaithful.CA
#print FixedLevelFaithful.D
#print FixedLevelFaithful.X
#print FixedLevelFaithful.Y
#print FixedLevelFaithful.GlobalContact
#print FixedLevelFaithful.Contact
#print FixedLevelFaithful.ContactEnumeration
#print FixedLevelFaithful.omega
#print FixedLevelFaithful.FixedLevelTarget

open scoped BigOperators
open FixedLevelFaithful

example (n : ℕ) : sigma n = ∑ d ∈ n.divisors, d :=
  ArithmeticFunction.sigma_one_apply n

example (hMaynard : QuantitativeMaynardRequired) : FixedLevelTarget :=
  fixed_level_target_of_quantitative_maynard hMaynard

example {k : ℕ} {alpha : ℝ} {b : ℕ → ℕ}
    (hb : ContactEnumeration k alpha b) (hd : ∀ j, b j ∣ b (j+1)) :
    ∀ j, 0 < b j ∧ 0 < b (j+1)/b j ∧ b j*(b (j+1)/b j) = b (j+1) := by
  intro j
  have hc : Contact k alpha (b j) := (hb.2 _).mpr ⟨j, rfl⟩
  have hbpos : 0 < b j := by have := hc.2.1.2; omega
  exact ⟨hbpos, Nat.div_pos (hb.1.monotone (by omega)) hbpos,
    exact_quotient_identity (hd j)⟩

/- The additional displayed condition K ≥ m is redundant in the positive-count
specialization. This compatibility check does not assert the published theorem. -/
example (hPublishedSpecialization :
    ∀ m : ℕ, 2 ≤ m → ∃ K : ℕ,
      ∀ h : Fin K → ℕ, AdmissiblePositiveShifts h →
        ∃ c : ℝ, 0 < c ∧ ∃ T₀ : ℕ, 2 ≤ T₀ ∧ ∀ T : ℕ, T₀ ≤ T →
          c*(T : ℝ)/(Real.log (T : ℝ))^K ≤ (clusterStarts h m T).card) :
    QuantitativeMaynardRequired := by
  intro m hm
  obtain ⟨K, hK⟩ := hPublishedSpecialization m hm
  have hKm : m ≤ K := by
    let h : Fin K → ℕ := fun i => (i.val+1)*K.factorial
    obtain ⟨c, hc, T₀, hT₀, hcount⟩ := hK h (factorial_shifts_admissible K)
    have hTpos : (0 : ℝ) < T₀ := by exact_mod_cast (show 0 < T₀ by omega)
    have hlog : 0 < Real.log (T₀ : ℝ) := Real.log_pos (by exact_mod_cast
      (show 1 < T₀ by omega))
    have hposR : (0 : ℝ) < (clusterStarts h m T₀).card :=
      (div_pos (mul_pos hc hTpos) (pow_pos hlog K)).trans_le (hcount T₀ le_rfl)
    have hpos : 0 < (clusterStarts h m T₀).card := by exact_mod_cast hposR
    obtain ⟨v, hv⟩ := Finset.card_pos.mp hpos
    have hvcount := (Finset.mem_filter.mp hv).2
    have hcard := Finset.card_filter_le (Finset.univ : Finset (Fin K))
      (fun i => Nat.Prime (v+h i))
    exact hvcount.trans (by simpa using hcard)
  exact ⟨K, hKm, hK⟩
