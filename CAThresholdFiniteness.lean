module

public import CARealOrdering

public section

/-! Actual classical critical values: finite above every positive cutoff.
This does not assume or prove the full optimizer/threshold representation. -/
noncomputable section
open scoped BigOperators
namespace FixedLevelFaithful

@[expose] def primePowerSum (p a : ℕ) : ℝ := ∑ j ∈ Finset.range a, (p : ℝ)^(j+1)
@[expose] def criticalValue (p a : ℕ) : ℝ :=
  Real.log (1+1/primePowerSum p a) / Real.log (p : ℝ)

theorem primePowerSum_ge_last {p a : ℕ} (ha : 1 ≤ a) :
    (p : ℝ)^a ≤ primePowerSum p a := by
  unfold primePowerSum
  calc
    (p : ℝ)^a = (p : ℝ)^(a-1+1) := by congr 1; omega
    _ ≤ ∑ j ∈ Finset.range a, (p : ℝ)^(j+1) :=
      Finset.single_le_sum (s := Finset.range a) (f := fun j : ℕ => (p : ℝ)^(j+1))
        (a := a-1) (fun _ _ => pow_nonneg (Nat.cast_nonneg p) _)
        (Finset.mem_range.mpr (by omega))

theorem criticalValue_pos {p a : ℕ} (hp : Nat.Prime p) (ha : 1 ≤ a) :
    0 < criticalValue p a := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hS : 0 < primePowerSum p a := lt_of_lt_of_le (pow_pos hp0 _) (primePowerSum_ge_last ha)
  apply div_pos
  · apply Real.log_pos
    linarith [one_div_pos.mpr hS]
  · exact Real.log_pos (by exact_mod_cast hp.one_lt)

theorem criticalValue_upper_bound {p a : ℕ} (hp : Nat.Prime p) (ha : 1 ≤ a) :
    criticalValue p a ≤ 1/((p : ℝ)^a*Real.log (p : ℝ)) := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hd : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
  have hS : 0 < primePowerSum p a := lt_of_lt_of_le (pow_pos hp0 _) (primePowerSum_ge_last ha)
  have hlog : Real.log (1+1/primePowerSum p a) ≤ 1/primePowerSum p a := by
    have := Real.log_le_sub_one_of_pos (by positivity : 0 < 1+1/primePowerSum p a)
    linarith
  calc
    criticalValue p a ≤ (1/primePowerSum p a)/Real.log (p : ℝ) :=
      div_le_div_of_nonneg_right hlog hd.le
    _ ≤ (1/(p : ℝ)^a)/Real.log (p : ℝ) :=
      div_le_div_of_nonneg_right
        (one_div_le_one_div_of_le (pow_pos hp0 _) (primePowerSum_ge_last ha)) hd.le
    _ = _ := by ring

/-- Includes exponent index one; collisions between different pairs are allowed. -/
theorem finite_critical_pairs_above {eps : ℝ} (heps : 0 < eps) :
    Set.Finite {pa : ℕ × ℕ | Nat.Prime pa.1 ∧ 1 ≤ pa.2 ∧ eps ≤ criticalValue pa.1 pa.2} := by
  have hlog2 : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  obtain ⟨B, hB⟩ := exists_nat_gt (1/(eps*Real.log (2 : ℝ)))
  apply ((Finset.range B).product (Finset.range B)).finite_toSet.subset
  rintro ⟨p,a⟩ ⟨hp, ha, hcrit⟩
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hd : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
  have hlog2p : Real.log (2 : ℝ) ≤ Real.log (p : ℝ) :=
    (Real.log_le_log_iff (by norm_num) hp0).2 (by exact_mod_cast hp.two_le)
  have hupper := hcrit.trans (criticalValue_upper_bound hp ha)
  have hmul : eps*((p : ℝ)^a*Real.log (p : ℝ)) ≤ 1 :=
    (le_div_iff₀ (mul_pos (pow_pos hp0 _) hd)).mp hupper
  have hsmall : eps*((p : ℝ)^a*Real.log (2 : ℝ)) ≤ 1 := by
    exact (mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left hlog2p (pow_pos hp0 _).le) heps.le).trans hmul
  have hpow : (p : ℝ)^a ≤ 1/(eps*Real.log (2 : ℝ)) := by
    apply (le_div_iff₀ (mul_pos heps hlog2)).mpr
    nlinarith
  have hpowB : (p : ℝ)^a < B := hpow.trans_lt hB
  have hp_le : (p : ℝ) ≤ (p : ℝ)^a := by
    exact_mod_cast (le_self_pow hp.one_lt.le (by omega : a ≠ 0))
  have htwo : (2 : ℝ)^a ≤ (p : ℝ)^a := by gcongr; exact_mod_cast hp.two_le
  have ha_two : (a : ℝ) < (2 : ℝ)^a := by
    exact_mod_cast (show a < 2^a from Nat.lt_two_pow_self)
  have hpB : p < B := by exact_mod_cast hp_le.trans_lt hpowB
  have haB : a < B := by exact_mod_cast (ha_two.trans_le htwo).trans hpowB
  exact Finset.mem_product.mpr ⟨Finset.mem_range.mpr hpB, Finset.mem_range.mpr haB⟩

theorem finite_critical_values_above {eps : ℝ} (heps : 0 < eps) :
    Set.Finite ((fun pa : ℕ × ℕ => criticalValue pa.1 pa.2) ''
      {pa : ℕ × ℕ | Nat.Prime pa.1 ∧ 1 ≤ pa.2 ∧ eps ≤ criticalValue pa.1 pa.2}) :=
  (finite_critical_pairs_above heps).image _

/-- Every positive real has a neighborhood containing no different critical
value. This allows coincident events at c; it does not assume distinctness. -/
theorem critical_value_isolated {c : ℝ} (hc : 0 < c) :
    ∃ eta : ℝ, 0 < eta ∧ eta < c ∧
      ∀ p a : ℕ, Nat.Prime p → 1 ≤ a →
        |criticalValue p a-c| < eta → criticalValue p a = c := by
  let T : Set ℝ := ((fun pa : ℕ × ℕ => criticalValue pa.1 pa.2) ''
    {pa : ℕ × ℕ | Nat.Prime pa.1 ∧ 1 ≤ pa.2 ∧ c/2 ≤ criticalValue pa.1 pa.2}) \ {c}
  have hfin : T.Finite := (finite_critical_values_above (by linarith : 0 < c/2)).sdiff
  have hnot : c ∈ Tᶜ := by simp [T]
  obtain ⟨eta, heta, hball⟩ := Metric.isOpen_iff.mp hfin.isClosed.isOpen_compl c hnot
  refine ⟨min eta (c/2), lt_min heta (by linarith), lt_of_le_of_lt (min_le_right _ _) (by linarith), ?_⟩
  intro p a hp ha hnear
  by_contra hne
  have hhalf : c/2 ≤ criticalValue p a := by
    have hlow := (abs_lt.mp hnear).1
    have hmin := min_le_right eta (c/2)
    linarith
  have hT : criticalValue p a ∈ T :=
    ⟨⟨(p,a), ⟨hp,ha,hhalf⟩, rfl⟩, by simpa only [Set.mem_singleton_iff] using hne⟩
  have hmem : criticalValue p a ∈ Metric.ball c eta := by
    rw [Metric.mem_ball, Real.dist_eq]
    exact hnear.trans_le (min_le_left _ _)
  exact hball hmem hT

#print axioms primePowerSum_ge_last
#print axioms criticalValue_pos
#print axioms criticalValue_upper_bound
#print axioms finite_critical_pairs_above
#print axioms finite_critical_values_above
#print axioms critical_value_isolated
end FixedLevelFaithful
