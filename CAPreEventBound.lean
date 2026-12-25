module

public import CASublinearGrowth

public section

/-! Uniform size bound for actual maximizers before a first-prime event. -/
noncomputable section
open scoped BigOperators
open Filter Topology
namespace FixedLevelFaithful

@[expose] def preEventBudget (x : ℝ) : ℝ := (2/Real.log 2)*x*Real.log x

theorem critical_first_antitone {p q : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q)
    (hpq : p ≤ q) : criticalValue q 1 ≤ criticalValue p 1 := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq.pos
  have hpqR : (p : ℝ) ≤ q := by exact_mod_cast hpq
  have hlogp : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
  have hlogq : Real.log (p : ℝ) ≤ Real.log (q : ℝ) := Real.log_le_log hp0 hpqR
  have hnum : Real.log (1+1/(q : ℝ)) ≤ Real.log (1+1/(p : ℝ)) :=
    Real.log_le_log (by positivity) (by gcongr)
  have hnpos : 0 ≤ Real.log (1+1/(p : ℝ)) :=
    (Real.log_pos (by linarith [one_div_pos.mpr hp0] : 1 < 1+1/(p : ℝ))).le
  simp only [criticalValue, primePowerSum, Finset.sum_range_succ, Finset.sum_range_zero,
    zero_add, pow_one] at *
  exact (div_le_div_of_nonneg_right hnum (hlogp.le.trans hlogq)).trans
    (div_le_div_of_nonneg_left hnpos hlogp hlogq)

theorem critical_first_lower_bound {p : ℕ} (hp : Nat.Prime p) :
    1/(2*(p : ℝ)*Real.log p) ≤ criticalValue p 1 := by
  have hp1 : (1 : ℝ) < p := by exact_mod_cast hp.one_lt
  have hlog : 0 < Real.log (p : ℝ) := Real.log_pos hp1
  have hu : 0 < 1+1/(p : ℝ) := by positivity
  have ht := Real.log_le_sub_one_of_pos (inv_pos.mpr hu)
  rw [Real.log_inv] at ht
  have he : 1-(1+1/(p : ℝ))⁻¹ = 1/((p : ℝ)+1) := by field_simp; ring
  have hlower : 1/((p : ℝ)+1) ≤ Real.log (1+1/(p : ℝ)) := by rw [← he]; linarith
  have hfrac : 1/(2*(p : ℝ)) ≤ 1/((p : ℝ)+1) :=
    one_div_le_one_div_of_le (by linarith) (by linarith)
  have h := div_le_div_of_nonneg_right (hfrac.trans hlower) hlog.le
  calc 1/(2*(p : ℝ)*Real.log p) = (1/(2*(p : ℝ)))/Real.log p := by ring
       _ ≤ Real.log (1+1/(p : ℝ))/Real.log p := h
       _ = criticalValue p 1 := by simp [criticalValue, primePowerSum]

theorem critical_first_strictAnti {p q : ℕ} (hp : Nat.Prime p) (_hq : Nat.Prime q)
    (hpq : p < q) : criticalValue q 1 < criticalValue p 1 := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hpqR : (p : ℝ) < q := by exact_mod_cast hpq
  have hlogp : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
  have hlogq : Real.log (p : ℝ) ≤ Real.log (q : ℝ) := Real.log_le_log hp0 hpqR.le
  have hnum : Real.log (1+1/(q : ℝ)) < Real.log (1+1/(p : ℝ)) :=
    Real.log_lt_log (by positivity) (by linarith [one_div_lt_one_div_of_lt hp0 hpqR])
  have hnpos : 0 ≤ Real.log (1+1/(p : ℝ)) :=
    (Real.log_pos (by linarith [one_div_pos.mpr hp0] : 1 < 1+1/(p : ℝ))).le
  simp only [criticalValue, primePowerSum, Finset.sum_range_succ, Finset.sum_range_zero,
    zero_add, pow_one]
  exact ((div_lt_div_iff_of_pos_right (hlogp.trans_le hlogq)).mpr hnum).trans_le
    (div_le_div_of_nonneg_left hnpos hlogp hlogq)

theorem pre_event_prime_le {N p q : ℕ} {eps : ℝ} (hp : Nat.Prime p)
    (hN : GlobalCAMax eps N) (hpre : criticalValue p 1 ≤ eps)
    (hq : q ∈ N.primeFactors) : q ≤ p := by
  have hqprime := Nat.prime_of_mem_primeFactors hq
  have he : 1 ≤ N.factorization q := hqprime.factorization_pos_of_dvd hN.1.ne'
    (Nat.dvd_of_mem_primeFactors hq)
  have hb := (globalCAMax_iff_exponent_boundaries hN.1 hN.2.1).mp hN q hqprime
  have hleft : eps ≤ criticalValue q (N.factorization q) := hb.2.resolve_left (by omega)
  have hfirst := hleft.trans (criticalValue_antitone_exponent hqprime (by omega) he)
  by_contra h
  have hanti := critical_first_strictAnti hp hqprime (lt_of_not_ge h)
  linarith

theorem pre_event_prime_power_le {N p q : ℕ} {eps : ℝ} (hp : Nat.Prime p)
    (hN : GlobalCAMax eps N) (hpre : criticalValue p 1 ≤ eps)
    (hq : q ∈ N.primeFactors) : (q : ℝ)^N.factorization q ≤ preEventBudget p := by
  have hqprime := Nat.prime_of_mem_primeFactors hq
  have he : 1 ≤ N.factorization q := hqprime.factorization_pos_of_dvd hN.1.ne'
    (Nat.dvd_of_mem_primeFactors hq)
  have hb := (globalCAMax_iff_exponent_boundaries hN.1 hN.2.1).mp hN q hqprime
  have hleft : eps ≤ criticalValue q (N.factorization q) := hb.2.resolve_left (by omega)
  have hupper := criticalValue_upper_bound hqprime he
  have hlower := critical_first_lower_bound hp
  have hlogp : 0 < Real.log (p : ℝ) := Real.log_pos (by exact_mod_cast hp.one_lt)
  have hlogq : 0 < Real.log (q : ℝ) := Real.log_pos (by exact_mod_cast hqprime.one_lt)
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hqprime.pos
  have hlog2 : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  have h2q : Real.log (2 : ℝ) ≤ Real.log q := Real.log_le_log (by norm_num) (by exact_mod_cast hqprime.two_le)
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hrecip : 1/(2*(p : ℝ)*Real.log p) ≤ 1/((q : ℝ)^N.factorization q*Real.log q) :=
    hlower.trans (hpre.trans (hleft.trans hupper))
  have hprod : (q : ℝ)^N.factorization q*Real.log q ≤ 2*(p : ℝ)*Real.log p :=
    (one_div_le_one_div (mul_pos (mul_pos (by norm_num) hp0) hlogp)
      (mul_pos (pow_pos hq0 _) hlogq)).mp hrecip
  unfold preEventBudget
  have hmul : (q : ℝ)^N.factorization q*Real.log 2 ≤ 2*(p : ℝ)*Real.log p :=
    (mul_le_mul_of_nonneg_left h2q (pow_pos hq0 _).le).trans hprod
  rw [show (2/Real.log 2)*(p : ℝ)*Real.log p = (2*(p : ℝ)*Real.log p)/Real.log 2 by ring]
  exact (le_div_iff₀ hlog2).mpr hmul

theorem preEventBudget_ge_one {p : ℕ} (hp : Nat.Prime p) : 1 ≤ preEventBudget p := by
  have hp2 : (2 : ℝ) ≤ p := by exact_mod_cast hp.two_le
  have hlog2 : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  have hlogp : Real.log (2 : ℝ) ≤ Real.log p := Real.log_le_log (by norm_num) hp2
  unfold preEventBudget
  rw [show (2/Real.log 2)*(p : ℝ)*Real.log p = (2*(p : ℝ)*Real.log p)/Real.log 2 by ring]
  apply (le_div_iff₀ hlog2).mpr
  have hprod := mul_le_mul_of_nonneg_left hlogp (by linarith : (0 : ℝ) ≤ 2*p)
  have hcoarse := mul_le_mul_of_nonneg_right (by linarith : (1 : ℝ) ≤ 2*p) hlog2.le
  nlinarith

theorem pre_event_higher_factor_sqrt {N p q : ℕ} {eps : ℝ} (hp : Nat.Prime p)
    (hN : GlobalCAMax eps N) (hpre : criticalValue p 1 ≤ eps)
    (hq : q ∈ N.primeFactors) (he : 2 ≤ N.factorization q) :
    (q : ℝ) ≤ Real.sqrt (preEventBudget p) := by
  have hqprime := Nat.prime_of_mem_primeFactors hq
  have hq1 : (1 : ℝ) ≤ q := by exact_mod_cast hqprime.one_lt.le
  have hpow : (q : ℝ)^2 ≤ (q : ℝ)^N.factorization q := pow_le_pow_right₀ hq1 he
  exact (Real.le_sqrt (Nat.cast_nonneg q) (preEventBudget_ge_one hp |>.trans' (by norm_num))).mpr
    (hpow.trans (pre_event_prime_power_le hp hN hpre hq))

theorem pre_event_higher_card_bound {N p : ℕ} {eps : ℝ} (hp : Nat.Prime p)
    (hN : GlobalCAMax eps N) (hpre : criticalValue p 1 ≤ eps) :
    ((N.primeFactors.filter (fun q => 2 ≤ N.factorization q)).card : ℝ) ≤
      Real.sqrt (preEventBudget p)+2 := by
  let Q := ⌈Real.sqrt (preEventBudget p)⌉₊+1
  have hsub : N.primeFactors.filter (fun q => 2 ≤ N.factorization q) ⊆ Finset.range Q := by
    intro q hq
    obtain ⟨hq, he⟩ := Finset.mem_filter.mp hq
    have hbound := pre_event_higher_factor_sqrt hp hN hpre hq he
    have hceil := Nat.le_ceil (Real.sqrt (preEventBudget p))
    have hqQ : q ≤ ⌈Real.sqrt (preEventBudget p)⌉₊ := by exact_mod_cast hbound.trans hceil
    exact Finset.mem_range.mpr (by dsimp [Q]; omega)
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_range] at hcard
  have hcardR : ((N.primeFactors.filter (fun q => 2 ≤ N.factorization q)).card : ℝ) ≤ Q := by exact_mod_cast hcard
  have hceil := Nat.ceil_lt_add_one (Real.sqrt_nonneg (preEventBudget p))
  dsimp [Q] at hcardR
  push_cast at hcardR
  linarith

theorem pre_event_log_bound {N p : ℕ} {eps : ℝ} (hp : Nat.Prime p)
    (hN : GlobalCAMax eps N) (hpre : criticalValue p 1 ≤ eps) :
    Real.log (N : ℝ) ≤ Real.log 4*(p : ℝ)+
      (Real.sqrt (preEventBudget p)+2)*Real.log (preEventBudget p) := by
  have hB : 0 < preEventBudget p := lt_of_lt_of_le (by norm_num) (preEventBudget_ge_one hp)
  have hlogB : 0 ≤ Real.log (preEventBudget p) := Real.log_nonneg (preEventBudget_ge_one hp)
  have hpoint : ∀ q ∈ N.primeFactors,
      (N.factorization q : ℝ)*Real.log q ≤ Real.log q+
        (if 2 ≤ N.factorization q then Real.log (preEventBudget p) else 0) := by
    intro q hq
    have hqprime := Nat.prime_of_mem_primeFactors hq
    have hq0 : (0 : ℝ) < q := by exact_mod_cast hqprime.pos
    have he : 1 ≤ N.factorization q := hqprime.factorization_pos_of_dvd hN.1.ne'
      (Nat.dvd_of_mem_primeFactors hq)
    have hlogq : 0 ≤ Real.log (q : ℝ) := (Real.log_pos (by exact_mod_cast hqprime.one_lt)).le
    split_ifs with hhigh
    · have hlog := Real.log_le_log (pow_pos hq0 _) (pre_event_prime_power_le hp hN hpre hq)
      rw [Real.log_pow] at hlog
      linarith
    · have he1 : N.factorization q = 1 := by omega
      simp [he1]
  have hsum := Finset.sum_le_sum hpoint
  rw [Finset.sum_add_distrib, ← Finset.sum_filter] at hsum
  simp only [Finset.sum_const, nsmul_eq_mul] at hsum
  have hbase : (∑ q ∈ N.primeFactors, Real.log (q : ℝ)) ≤ Chebyshev.theta p := by
    rw [Chebyshev.theta_eq_sum_primesLE_log]
    apply Finset.sum_le_sum_of_subset_of_nonneg
    · intro q hq
      exact Nat.mem_primesLE.mpr ⟨pre_event_prime_le hp hN hpre hq, Nat.prime_of_mem_primeFactors hq⟩
    · intro q hq _
      exact (Real.log_pos (by exact_mod_cast (Nat.mem_primesLE.mp hq).2.one_lt)).le
  have htheta := Chebyshev.theta_le_log4_mul_x (by positivity : (0 : ℝ) ≤ p)
  have hcard := mul_le_mul_of_nonneg_right (pre_event_higher_card_bound hp hN hpre) hlogB
  rw [Real.log_nat_eq_sum_factorization]
  change (∑ q ∈ N.primeFactors, (N.factorization q : ℝ)*Real.log q) ≤ _
  linarith

@[expose] def preEventError (x : ℝ) : ℝ :=
  (Real.sqrt (preEventBudget x)+2)*Real.log (preEventBudget x)

theorem preEventError_logpow_ratio_tendsto_zero (K : ℕ) :
    Tendsto (fun x : ℝ => preEventError x*(Real.log x)^K/x) atTop (𝓝 0) := by
  let C : ℝ := 2/Real.log 2
  let D : ℝ := |Real.log C|+2
  have hC : 0 < C := div_pos (by norm_num) (Real.log_pos (by norm_num))
  have hD : 0 < D := by dsimp [D]; positivity
  have hlim1 : Tendsto (fun x : ℝ => (Real.log x)^(K+2)/Real.sqrt x) atTop (𝓝 0) := by
    simpa only [Real.rpow_natCast, ← Real.sqrt_eq_rpow] using
      (isLittleO_log_rpow_rpow_atTop ((K+2 : ℕ) : ℝ) (by norm_num : (0 : ℝ) < 1/2)).tendsto_div_nhds_zero
  have hlim2 : Tendsto (fun x : ℝ => (Real.log x)^(K+1)/x) atTop (𝓝 0) := by
    simpa only [Real.rpow_natCast, Real.rpow_one] using
      (isLittleO_log_rpow_rpow_atTop ((K+1 : ℕ) : ℝ) (by norm_num : (0 : ℝ) < 1)).tendsto_div_nhds_zero
  have hmajor : Tendsto (fun x : ℝ => Real.sqrt C*D*(Real.log x)^(K+2)/Real.sqrt x+
      2*D*(Real.log x)^(K+1)/x) atTop (𝓝 0) := by
    simpa only [mul_zero, zero_add, ← mul_div_assoc] using
      (hlim1.const_mul (Real.sqrt C*D)).add (hlim2.const_mul (2*D))
  have hlog := Real.tendsto_log_atTop.eventually (eventually_ge_atTop 1)
  have hpoint : ∀ᶠ x : ℝ in atTop, 0 ≤ preEventError x*(Real.log x)^K/x ∧
      preEventError x*(Real.log x)^K/x ≤
        Real.sqrt C*D*(Real.log x)^(K+2)/Real.sqrt x+2*D*(Real.log x)^(K+1)/x := by
    filter_upwards [eventually_gt_atTop 1, hlog, eventually_ge_atTop (1/C)] with x hx hxlog hxC
    have hx0 : 0 < x := by linarith
    have hlog0 : 0 < Real.log x := by linarith
    have hCx : 1 ≤ C*x := by
      have h := (div_le_iff₀ hC).mp hxC
      nlinarith
    have hB : 1 ≤ preEventBudget x := by
      change 1 ≤ C*x*Real.log x
      have hm := mul_le_mul_of_nonneg_left hxlog (mul_pos hC hx0).le
      linarith
    have hBLog : 0 ≤ Real.log (preEventBudget x) := Real.log_nonneg hB
    have hsqrtlog : Real.sqrt (Real.log x) ≤ Real.log x :=
      Real.sqrt_le_self_iff.mpr (Or.inr hxlog)
    have hsqrt : Real.sqrt (preEventBudget x) ≤ Real.sqrt C*Real.sqrt x*Real.log x := by
      change Real.sqrt (C*x*Real.log x) ≤ _
      rw [Real.sqrt_mul (mul_pos hC hx0).le, Real.sqrt_mul hC.le]
      exact mul_le_mul_of_nonneg_left hsqrtlog (mul_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))
    have hbudgetLog : Real.log (preEventBudget x) = Real.log C+Real.log x+Real.log (Real.log x) := by
      change Real.log (C*x*Real.log x) = _
      rw [Real.log_mul (mul_pos hC hx0).ne' hlog0.ne', Real.log_mul hC.ne' hx0.ne']
    have hloglog := Real.log_le_sub_one_of_pos hlog0
    have hconst : Real.log C ≤ |Real.log C| * Real.log x :=
      (le_abs_self _).trans (le_mul_of_one_le_right (abs_nonneg _) hxlog)
    have hlogBound : Real.log (preEventBudget x) ≤ D*Real.log x := by
      rw [hbudgetLog]
      dsimp [D]
      nlinarith
    have hsqrt2 : Real.sqrt (preEventBudget x)+2 ≤ Real.sqrt C*Real.sqrt x*Real.log x+2 := by linarith
    have hmul : preEventError x ≤ (Real.sqrt C*Real.sqrt x*Real.log x+2)*(D*Real.log x) :=
      mul_le_mul hsqrt2 hlogBound hBLog (by positivity)
    have heq : (Real.sqrt C*Real.sqrt x*Real.log x+2)*(D*Real.log x)/x =
        Real.sqrt C*D*(Real.log x)^2/Real.sqrt x+2*D*Real.log x/x := by
      field_simp [hx0.ne', (Real.sqrt_pos.mpr hx0).ne']
      ring_nf
      simp only [Real.sq_sqrt hx0.le]
      ring
    have herr0 : 0 ≤ preEventError x := mul_nonneg (by positivity) hBLog
    refine ⟨div_nonneg (mul_nonneg herr0 (pow_nonneg hlog0.le K)) hx0.le, ?_⟩
    have hupper : preEventError x/x ≤
        Real.sqrt C*D*(Real.log x)^2/Real.sqrt x+2*D*Real.log x/x := by
      rw [← heq]
      exact div_le_div_of_nonneg_right hmul hx0.le
    calc preEventError x*(Real.log x)^K/x = (preEventError x/x)*(Real.log x)^K := by ring
         _ ≤ (Real.sqrt C*D*(Real.log x)^2/Real.sqrt x+2*D*Real.log x/x)*(Real.log x)^K :=
           mul_le_mul_of_nonneg_right hupper (pow_nonneg hlog0.le K)
         _ = _ := by simp only [pow_succ, pow_zero]; ring
  exact squeeze_zero' (hpoint.mono (fun _ h => h.1)) (hpoint.mono (fun _ h => h.2)) hmajor

theorem preEventError_ratio_tendsto_zero :
    Tendsto (fun x : ℝ => preEventError x/x) atTop (𝓝 0) := by
  simpa only [pow_zero, mul_one] using preEventError_logpow_ratio_tendsto_zero 0

/-- Uniform in the maximizing integer and its parameter; only the event prime
must exceed one fixed cutoff. This proves the manuscript's numerical constant 5. -/
theorem eventually_pre_event_size_bound :
    ∃ P : ℕ, ∀ p N : ℕ, P ≤ p → Nat.Prime p → ∀ eps : ℝ,
      GlobalCAMax eps N → criticalValue p 1 ≤ eps → Real.log N ≤ 5*(p : ℝ) := by
  have herr := preEventError_ratio_tendsto_zero.eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 1))
  obtain ⟨P, hP⟩ := eventually_atTop.mp
    ((tendsto_natCast_atTop_atTop : Tendsto (fun p : ℕ => (p : ℝ)) atTop atTop).eventually herr)
  refine ⟨P, ?_⟩
  intro p N hpP hp eps hN hpre
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have he : preEventError p < (p : ℝ) := (div_lt_one hp0).mp (hP p hpP)
  have hbound := pre_event_log_bound hp hN hpre
  have hlog4 := Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 4)
  have hcoeff : Real.log 4*(p : ℝ) ≤ 4*(p : ℝ) :=
    mul_le_mul_of_nonneg_right (by linarith : Real.log 4 ≤ 4) hp0.le
  change Real.log (N : ℝ) ≤ Real.log 4*(p : ℝ)+preEventError p at hbound
  linarith

end FixedLevelFaithful
