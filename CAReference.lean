module

public import CAThresholdRule
public import CAContactUniqueness

public section

/-! The fixed reference integer is certified against every positive integer.
The finite integer tests alone are not substituted for this global result. -/
noncomputable section
namespace FixedLevelFaithful

theorem uniqueCAMax_of_strict_boundaries {n : ℕ} {eps : ℝ} (hn : 0 < n)
    (heps : 0 < eps)
    (hstrict : ∀ p : ℕ, Nat.Prime p →
      criticalValue p (n.factorization p+1) < eps ∧
        (n.factorization p = 0 ∨ eps < criticalValue p (n.factorization p))) :
    UniqueCAMax eps n := by
  have hnmax : GlobalCAMax eps n := (globalCAMax_iff_exponent_boundaries hn heps).mpr
    (fun p hp => ⟨(hstrict p hp).1.le, (hstrict p hp).2.imp id le_of_lt⟩)
  refine ⟨hnmax, ?_⟩
  intro m hm heq
  have hmmax : GlobalCAMax eps m := ⟨hm, heps, fun u hu => by rw [heq]; exact hnmax.2.2 u hu⟩
  apply Nat.eq_of_factorization_eq hm.ne' hn.ne'
  intro p
  by_cases hp : Nat.Prime p
  · have hmB := (globalCAMax_iff_exponent_boundaries hm heps).mp hmmax p hp
    have hnB := hstrict p hp
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hnleft : eps < criticalValue p (n.factorization p) := hnB.2.resolve_left (by omega)
      have hc := criticalValue_antitone_exponent hp (by omega : 1 ≤ m.factorization p+1) hlt
      exact (not_lt_of_ge (hc.trans hmB.1)) hnleft
    · have hmleft : eps ≤ criticalValue p (m.factorization p) := hmB.2.resolve_left (by omega)
      have hc := criticalValue_antitone_exponent hp (by omega : 1 ≤ n.factorization p+1) hgt
      exact (not_lt_of_ge (hmleft.trans hc)) hnB.1
  · simp only [Nat.factorization_eq_zero_of_not_prime _ hp]

theorem critical_lt_thirtieth_of_power_lt {p a : ℕ} (hp : Nat.Prime p) (ha : 1 ≤ a)
    (hpow : (1+1/primePowerSum p a)^30 < (p : ℝ)) : criticalValue p a < 1/30 := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hS : 0 < primePowerSum p a :=
    lt_of_lt_of_le (pow_pos hp0 _) (primePowerSum_ge_last ha)
  have hbase : 0 < 1+1/primePowerSum p a := by positivity
  have hlog := Real.log_lt_log (pow_pos hbase 30) hpow
  rw [Real.log_pow] at hlog
  unfold criticalValue
  apply (div_lt_iff₀ (Real.log_pos (by exact_mod_cast hp.one_lt))).mpr
  norm_num only [Nat.cast_ofNat] at hlog
  linarith

theorem thirtieth_lt_critical_of_power_lt {p a : ℕ} (hp : Nat.Prime p)
    (hpow : (p : ℝ) < (1+1/primePowerSum p a)^30) : 1/30 < criticalValue p a := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hlog := Real.log_lt_log hp0 hpow
  rw [Real.log_pow] at hlog
  unfold criticalValue
  apply (lt_div_iff₀ (Real.log_pos (by exact_mod_cast hp.one_lt))).mpr
  norm_num only [Nat.cast_ofNat] at hlog
  linarith

theorem critical_first_lt_thirtieth_of_large {p : ℕ} (hp : Nat.Prime p) (hp13 : 13 ≤ p) :
    criticalValue p 1 < 1/30 := by
  apply critical_lt_thirtieth_of_power_lt hp (by omega)
  have hpR : (13 : ℝ) ≤ p := by exact_mod_cast hp13
  have hratio : 1+1/(p : ℝ) ≤ 1+1/(13 : ℝ) := by gcongr
  have hpow := pow_le_pow_left₀ (by positivity : (0 : ℝ) ≤ 1+1/(p : ℝ)) hratio 30
  have hcert : (1+1/(13 : ℝ))^30 < 13 := by norm_num
  simpa [primePowerSum, Finset.sum_range_succ] using hpow.trans_lt (hcert.trans_le hpR)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem reference_factorization : (55440 : ℕ).factorization =
    Finsupp.single 2 4+Finsupp.single 3 2+Finsupp.single 5 1+
      Finsupp.single 7 1+Finsupp.single 11 1 := by
  rw [show (55440 : ℕ) = 2^4*3^2*5*7*11 by norm_num]
  rw [Nat.factorization_mul (by norm_num) (by norm_num),
    Nat.factorization_mul (by norm_num) (by norm_num),
    Nat.factorization_mul (by norm_num) (by norm_num),
    Nat.factorization_mul (by norm_num) (by norm_num),
    Nat.factorization_pow, Nat.factorization_pow]
  norm_num [(show Nat.Prime 2 by norm_num).factorization,
    (show Nat.Prime 3 by norm_num).factorization,
    (show Nat.Prime 5 by norm_num).factorization,
    (show Nat.Prime 7 by norm_num).factorization,
    (show Nat.Prime 11 by norm_num).factorization, Finsupp.smul_single]

theorem reference_strict_boundaries : ∀ p : ℕ, Nat.Prime p →
    criticalValue p ((55440 : ℕ).factorization p+1) < 1/30 ∧
      ((55440 : ℕ).factorization p = 0 ∨ 1/30 < criticalValue p ((55440 : ℕ).factorization p)) := by
  intro p hp
  rw [reference_factorization]
  by_cases hp13 : 13 ≤ p
  · have he0 : (Finsupp.single 2 4+Finsupp.single 3 2+Finsupp.single 5 1+
        Finsupp.single 7 1+Finsupp.single 11 1 : ℕ →₀ ℕ) p = 0 := by
      simp only [Finsupp.add_apply, Finsupp.single_apply]
      split_ifs <;> omega
    rw [he0]
    exact ⟨by simpa using critical_first_lt_thirtieth_of_large hp hp13, Or.inl rfl⟩
  · have hpLt : p < 13 := by omega
    have hprime := hp
    interval_cases p <;> norm_num at hp
    all_goals
      norm_num only [Finsupp.add_apply, Finsupp.single_apply]
      constructor
      · apply critical_lt_thirtieth_of_power_lt hprime (by omega)
        norm_num [primePowerSum, Finset.sum_range_succ]
      · right
        apply thirtieth_lt_critical_of_power_lt hprime
        norm_num [primePowerSum, Finset.sum_range_succ]

theorem reference_uniqueCAMax : UniqueCAMax (1/30) 55440 :=
  uniqueCAMax_of_strict_boundaries (by norm_num) (by norm_num) reference_strict_boundaries

theorem reference_CA : CA 55440 := ⟨1/30, reference_uniqueCAMax.1⟩

/-- Contact uniqueness now has no arithmetic or mathematical assumptions. -/
theorem contact_unique {n k : ℕ} {alpha : ℝ} (hk : 1 ≤ k)
    (ha0 : 0 < alpha) (ha1 : alpha < 1) (hc : Contact k alpha n) :
    ∃ eps : ℝ, UniqueCAMax eps n :=
  contact_unique_of_reference hk ha0 ha1 reference_CA hc

end FixedLevelFaithful
