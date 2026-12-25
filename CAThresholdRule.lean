module

public import CAOptimizer

public section

/-! The exact all-ties threshold rule, derived from the actual global objective. -/
noncomputable section
namespace FixedLevelFaithful

theorem primePowerSum_lt_succ {p a : ℕ} (hp : Nat.Prime p) :
    primePowerSum p a < primePowerSum p (a+1) := by
  unfold primePowerSum
  rw [Finset.sum_range_succ]
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  linarith [pow_pos hp0 (a+1)]

theorem criticalValue_succ_lt {p a : ℕ} (hp : Nat.Prime p) (ha : 1 ≤ a) :
    criticalValue p (a+1) < criticalValue p a := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hS : 0 < primePowerSum p a :=
    lt_of_lt_of_le (pow_pos hp0 _) (primePowerSum_ge_last ha)
  have hi := one_div_lt_one_div_of_lt hS (primePowerSum_lt_succ hp)
  have hSnext : 0 < primePowerSum p (a+1) := hS.trans (primePowerSum_lt_succ hp)
  have hl := Real.log_lt_log (by positivity : 0 < 1+1/primePowerSum p (a+1))
    (by linarith : 1+1/primePowerSum p (a+1) < 1+1/primePowerSum p a)
  exact (div_lt_div_iff_of_pos_right (Real.log_pos (by exact_mod_cast hp.one_lt))).mpr hl

theorem criticalValue_antitone_exponent {p a b : ℕ} (hp : Nat.Prime p)
    (ha : 1 ≤ a) (hab : a ≤ b) : criticalValue p b ≤ criticalValue p a := by
  exact (antitoneOn_nat_Ici_of_succ_le (fun j hj => (criticalValue_succ_lt hp hj).le)) ha
    (ha.trans hab) hab

@[expose] def ExponentBoundary (eps : ℝ) (p e : ℕ) : Prop :=
  criticalValue p (e+1) ≤ eps ∧ (e = 0 ∨ eps ≤ criticalValue p e)

theorem prime_power_max_iff_boundary {p e : ℕ} {eps : ℝ} (hp : Nat.Prime p) :
    (∀ a : ℕ, caObjective eps (p^a) ≤ caObjective eps (p^e)) ↔
      ExponentBoundary eps p e := by
  have hp0 : 0 < p := hp.pos
  have hd : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
  let f := fun a : ℕ => Real.log (caObjective eps (p^a))
  have hstep : ∀ a, f (a+1)-f a = (criticalValue p (a+1)-eps)*Real.log p :=
    fun a => log_caObjective_prime_pow_step hp eps
  have hlogiff : ∀ a, caObjective eps (p^a) ≤ caObjective eps (p^e) ↔ f a ≤ f e :=
    fun a => (Real.log_le_log_iff (caObjective_pos (pow_pos hp0 _) eps)
      (caObjective_pos (pow_pos hp0 _) eps)).symm
  constructor
  · intro h
    have hnext : f (e+1) ≤ f e := (hlogiff _).mp (h _)
    have hright : criticalValue p (e+1) ≤ eps := by
      have hs := hstep e
      have hm : (criticalValue p (e+1)-eps)*Real.log p ≤ 0 := by linarith
      by_contra h
      have hpos := mul_pos (sub_pos.mpr (lt_of_not_ge h)) hd
      linarith
    refine ⟨hright, ?_⟩
    by_cases he : e = 0
    · exact Or.inl he
    · right
      have hprev : f (e-1) ≤ f e := (hlogiff _).mp (h _)
      have hs := hstep (e-1)
      rw [show e-1+1 = e by omega] at hs
      have hm : 0 ≤ (criticalValue p e-eps)*Real.log p := by linarith
      exact sub_nonneg.mp ((mul_nonneg_iff_of_pos_right hd).mp hm)
  · rintro ⟨hright, hleft⟩ a
    apply (hlogiff a).mpr
    by_cases hae : a ≤ e
    · have hmono : Monotone (fun j => f (min j e)) := by
        apply monotone_nat_of_le_succ
        intro j
        by_cases hj : j < e
        · rw [min_eq_left hj.le, min_eq_left (by omega : j+1 ≤ e)]
          have hepos : 1 ≤ e := by omega
          have hl : eps ≤ criticalValue p e := hleft.resolve_left (by omega)
          have hcrit := hl.trans (criticalValue_antitone_exponent hp (by omega) (by omega : j+1 ≤ e))
          have hm := mul_nonneg (sub_nonneg.mpr hcrit) hd.le
          have hs := hstep j
          linarith
        · simp only [min_eq_right (by omega : e ≤ j), min_eq_right (by omega : e ≤ j+1), le_refl]
      simpa only [min_eq_left hae, min_self] using hmono hae
    · have hea : e ≤ a := by omega
      have hanti : AntitoneOn f {j : ℕ | e ≤ j} := by
        apply antitoneOn_nat_Ici_of_succ_le
        intro j hj
        have hcrit := (criticalValue_antitone_exponent hp (by omega : 1 ≤ e+1)
          (by omega : e+1 ≤ j+1)).trans hright
        have hm := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hcrit) hd.le
        have hs := hstep j
        linarith
      exact hanti (a := e) (b := a) (by simp) (by exact hea) hea

/-- Every optional equality is retained. No genericity or uniqueness hypothesis. -/
theorem globalCAMax_iff_exponent_boundaries {n : ℕ} {eps : ℝ}
    (hn : 0 < n) (heps : 0 < eps) :
    GlobalCAMax eps n ↔ ∀ p : ℕ, Nat.Prime p → ExponentBoundary eps p (n.factorization p) := by
  rw [globalCAMax_iff_prime_power hn heps]
  exact forall_congr' (fun p => imp_congr_right (fun hp => prime_power_max_iff_boundary hp))

theorem exponent_boundary_eq_of_noncritical {p e f : ℕ} {eps : ℝ}
    (hp : Nat.Prime p) (he : ExponentBoundary eps p e) (hf : ExponentBoundary eps p f)
    (hno : ∀ a : ℕ, 1 ≤ a → criticalValue p a ≠ eps) : e = f := by
  have hnotlt : ∀ e f : ℕ, ExponentBoundary eps p e → ExponentBoundary eps p f → ¬ e < f := by
    intro u v hu hv huv
    have hvleft : eps ≤ criticalValue p v := hv.2.resolve_left (by omega)
    have hc := hvleft.trans (criticalValue_antitone_exponent hp (by omega : 1 ≤ u+1) huv)
    exact hno (u+1) (by omega) (le_antisymm hu.1 hc)
  exact le_antisymm (le_of_not_gt (hnotlt f e hf he)) (le_of_not_gt (hnotlt e f he hf))

/-- Unconditional existence and uniqueness at every positive noncritical parameter. -/
theorem exists_uniqueCAMax_of_noncritical {eps : ℝ} (heps : 0 < eps)
    (hno : ∀ p a : ℕ, Nat.Prime p → 1 ≤ a → criticalValue p a ≠ eps) :
    ∃ n : ℕ, UniqueCAMax eps n := by
  obtain ⟨n, hn⟩ := exists_globalCAMax heps
  refine ⟨n, hn, ?_⟩
  intro m hm heq
  have hmmax : GlobalCAMax eps m := ⟨hm, heps, fun u hu => by rw [heq]; exact hn.2.2 u hu⟩
  apply Nat.eq_of_factorization_eq hm.ne' hn.1.ne'
  intro p
  by_cases hp : Nat.Prime p
  · exact exponent_boundary_eq_of_noncritical hp
      ((globalCAMax_iff_exponent_boundaries hm heps).mp hmmax p hp)
      ((globalCAMax_iff_exponent_boundaries hn.1 heps).mp hn p hp) (fun a ha => hno p a hp ha)
  · simp only [Nat.factorization_eq_zero_of_not_prime _ hp]

end FixedLevelFaithful
