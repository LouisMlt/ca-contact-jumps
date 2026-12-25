module

public import CAPreEventBound

public section

/-! Discharge both growth and block-size inputs in the connected target. -/
noncomputable section
namespace FixedLevelFaithful

theorem eventually_fresh_CA_size_bound :
    ∃ P : ℕ, ∀ p N : ℕ, P ≤ p → Nat.Prime p → CA N → ¬ p ∣ N →
      Real.log N ≤ 5*(p : ℝ) := by
  obtain ⟨P, hP⟩ := eventually_pre_event_size_bound
  refine ⟨P, ?_⟩
  intro p N hpP hp hN hfresh
  obtain ⟨eps, hN⟩ := hN
  have he : N.factorization p = 0 := Nat.factorization_eq_zero_of_not_dvd hfresh
  have hB := (globalCAMax_iff_exponent_boundaries hN.1 hN.2.1).mp hN p hp
  have hcrit : criticalValue p 1 ≤ eps := by simpa only [he, zero_add] using hB.1
  exact hP p N hpP hp eps hN hcrit

/-- Actual clean blocks with cofinal labels and starting states. No growth,
size estimate, contact existence, or slope inequality is included as an input. -/
@[expose] def CofinalCleanBlocks : Prop :=
  ∀ M : ℕ, ∃ H : ℝ, 0 ≤ H ∧ ∀ P A : ℕ, ∃ B : CleanPrimeBlock D,
    M ≤ B.r ∧ A ≤ B.state 0 ∧
    (∀ i : Fin B.r, P ≤ B.label i) ∧ StrictMono B.label ∧
    (∀ i j : Fin B.r, (B.label j : ℝ)-(B.label i : ℝ) ≤ H)

theorem sized_clean_blocks_of_clean_blocks (hblocks : CofinalCleanBlocks) :
    CofinalSizedCleanBlocks := by
  obtain ⟨Psize, hsize⟩ := eventually_fresh_CA_size_bound
  intro M
  obtain ⟨H, hH, hB⟩ := hblocks M
  refine ⟨H, hH, ?_⟩
  intro P A
  obtain ⟨B, hr, hA, hlabels, hinc, hgap⟩ := hB (max P Psize) A
  refine ⟨B, hr, hA, (fun i => (le_max_left _ _).trans (hlabels i)), hinc, hgap, ?_⟩
  intro i
  exact hsize (B.label i) (B.state i.val) ((le_max_right _ _).trans (hlabels i))
    (B.prime i) (B.allowed i.val i.isLt.le).1 (block_label_fresh_at B i i.val le_rfl)

/-- Strongest connected result after the first two elementary inputs are
discharged. The remaining actual clean-block construction is explicit. -/
theorem fixed_level_of_clean_blocks (hblocks : CofinalCleanBlocks) : FixedLevelTarget :=
  fixed_level_of_sized_clean_blocks (sized_clean_blocks_of_clean_blocks hblocks)

end FixedLevelFaithful
