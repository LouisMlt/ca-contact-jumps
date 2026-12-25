module

public import CAOptimizer

public section

/-! Elementary, quantitative Euler-product bounds for the actual abundancy.
Only proved Mathlib finite Euler products and the integral test are used. -/
noncomputable section
open scoped BigOperators
open Filter Topology
namespace FixedLevelFaithful

@[expose] def natNegRpowHom (s : ℝ) : ℕ →* ℝ where
  toFun n := (n : ℝ)^(-s)
  map_one' := by simp
  map_mul' m n := by simp only [Nat.cast_mul, Real.mul_rpow (Nat.cast_nonneg _) (Nat.cast_nonneg _)]

theorem nat_rpow_tsum_le {s : ℝ} (hs : 1 < s) :
    (∑' n : ℕ, (n : ℝ)^(-s)) ≤ 1+1/(s-1) := by
  have hsum : Summable (fun n : ℕ => (n : ℝ)^(-s)) :=
    Real.summable_nat_rpow.mpr (by linarith)
  have hanti : AntitoneOn (fun x : ℝ => x^(-s)) (Set.Ici (1 : ℝ)) := by
    intro x hx y hy hxy
    change (1 : ℝ) ≤ x at hx
    exact Real.rpow_le_rpow_of_nonpos (by linarith) hxy (by linarith)
  have htail := AntitoneOn.tsum_comp_add_le_integral (f := fun x : ℝ => x^(-s)) 1
    (by simpa only [Nat.cast_one] using hanti)
    (by simpa only [Nat.cast_one] using
      integrableOn_Ioi_rpow_of_lt (by linarith : -s < -1) (by norm_num : (0 : ℝ) < 1))
    (fun x hx => Real.rpow_nonneg (by
      have hx' : (1 : ℝ) < x := by simpa using hx
      linarith) _)
  norm_num only [Nat.cast_one] at htail
  rw [integral_Ioi_rpow_of_lt (by linarith : -s < -1) (by norm_num : (0 : ℝ) < 1)] at htail
  have he : -((1 : ℝ)^(-s+1))/(-s+1) = 1/(s-1) := by
    rw [Real.one_rpow, show -s+1 = -(s-1) by ring]
    rw [div_neg, neg_div, neg_neg]
  rw [he] at htail
  simp only [Nat.cast_add, add_assoc, one_add_one_eq_two] at htail
  have hsplit := hsum.sum_add_tsum_nat_add 2
  norm_num [Finset.sum_range_succ, Real.zero_rpow (by linarith : -s ≠ 0)] at hsplit
  linarith

theorem finite_euler_product_le {s : ℝ} (hs : 1 < s) (S : Finset ℕ)
    (hS : ∀ p ∈ S, Nat.Prime p) :
    (∏ p ∈ S, (1-(p : ℝ)^(-s))⁻¹) ≤ 1+1/(s-1) := by
  have hsum : Summable (natNegRpowHom s) := Real.summable_nat_rpow.mpr (by linarith)
  have h := EulerProduct.prod_filter_prime_geometric_eq_tsum_factoredNumbers hsum S
  have hfilter : S.filter Nat.Prime = S := Finset.filter_true_of_mem hS
  rw [hfilter] at h
  change (∏ p ∈ S, (1-(p : ℝ)^(-s))⁻¹) = _ at h
  rw [h]
  exact (hsum.tsum_subtype_le _ _ (fun n => Real.rpow_nonneg (Nat.cast_nonneg n) _)).trans
    (nat_rpow_tsum_le hs)

theorem rho_prime_pow_le_euler {p a : ℕ} (hp : Nat.Prime p) :
    rho (p^a) ≤ (p : ℝ)/((p : ℝ)-1) := by
  have hp1 : (1 : ℝ) < p := by exact_mod_cast hp.one_lt
  have hpa : (0 : ℝ) < (p : ℝ)^a := pow_pos (by linarith) _
  have hgeom := geom_sum_mul (p : ℝ) (a+1)
  have hsigma : (sigma (p^a) : ℝ) = ∑ j ∈ Finset.range (a+1), (p : ℝ)^j := by
    unfold sigma
    rw [ArithmeticFunction.sigma_one_apply_prime_pow hp]
    push_cast
    rfl
  unfold rho
  rw [hsigma, Nat.cast_pow]
  apply (div_le_div_iff₀ hpa (by linarith : (0 : ℝ) < p-1)).mpr
  rw [pow_succ] at hgeom
  nlinarith

theorem log_rho_prime_pow_le {p a : ℕ} (hp : Nat.Prime p) :
    Real.log (rho (p^a)) ≤ 2/(p : ℝ) := by
  have hp1 : (1 : ℝ) < p := by exact_mod_cast hp.one_lt
  have hp2 : (2 : ℝ) ≤ p := by exact_mod_cast hp.two_le
  have hlog := Real.log_le_log (rho_pos (pow_pos hp.pos a)) (rho_prime_pow_le_euler (a := a) hp)
  have heq : (p : ℝ)/((p : ℝ)-1) = 1+1/((p : ℝ)-1) := by field_simp; ring
  rw [heq] at hlog
  have ht := Real.log_le_sub_one_of_pos (by positivity : (0 : ℝ) < 1+1/((p : ℝ)-1))
  have hfrac : 1/((p : ℝ)-1) ≤ 2/(p : ℝ) := by
    apply (div_le_div_iff₀ (by linarith : (0 : ℝ) < p-1) (by linarith : (0 : ℝ) < p)).mpr
    nlinarith
  linarith

theorem log_rho_eq_sum {n : ℕ} (hn : 0 < n) :
    Real.log (rho n) = ∑ p ∈ n.primeFactors, Real.log (rho (p^n.factorization p)) := by
  have h := caObjective_prod_factorization hn 0
  simp only [caObjective, neg_zero, Real.rpow_zero, mul_one] at h
  rw [h, Real.log_prod]
  intro p hp
  exact (rho_pos (pow_pos (Nat.prime_of_mem_primeFactors hp).pos _)).ne'

theorem primeFactors_card_log_two_le {n : ℕ} (hn : 0 < n) :
    (n.primeFactors.card : ℝ)*Real.log 2 ≤ Real.log n := by
  rw [Real.log_nat_eq_sum_factorization]
  change (n.primeFactors.card : ℝ)*Real.log 2 ≤
    ∑ p ∈ n.primeFactors, (n.factorization p : ℝ)*Real.log p
  have hconst : (∑ p ∈ n.primeFactors, Real.log 2) =
      (n.primeFactors.card : ℝ)*Real.log 2 := by simp
  rw [← hconst]
  apply Finset.sum_le_sum
  intro p hp
  have hprime := Nat.prime_of_mem_primeFactors hp
  have hlog : Real.log 2 ≤ Real.log (p : ℝ) :=
    Real.log_le_log (by norm_num) (by exact_mod_cast hprime.two_le)
  have he : 1 ≤ n.factorization p := hprime.factorization_pos_of_dvd hn.ne'
    (Nat.dvd_of_mem_primeFactors hp)
  have heR : (1 : ℝ) ≤ n.factorization p := by exact_mod_cast he
  have hlpos : 0 ≤ Real.log (p : ℝ) := (Real.log_pos (by exact_mod_cast hprime.one_lt)).le
  nlinarith

theorem sum_prime_rpow_le_log_bound {s : ℝ} (hs : 1 < s) (S : Finset ℕ)
    (hS : ∀ p ∈ S, Nat.Prime p) :
    (∑ p ∈ S, (p : ℝ)^(-s)) ≤ Real.log (1+1/(s-1)) := by
  have hxpos : ∀ p ∈ S, 0 < 1-(p : ℝ)^(-s) := by
    intro p hp
    exact sub_pos.mpr (Real.rpow_lt_one_of_one_lt_of_neg
      (by exact_mod_cast (hS p hp).one_lt) (by linarith))
  have hprod : 0 < ∏ p ∈ S, (1-(p : ℝ)^(-s))⁻¹ :=
    Finset.prod_pos (fun p hp => inv_pos.mpr (hxpos p hp))
  calc
    (∑ p ∈ S, (p : ℝ)^(-s)) ≤ ∑ p ∈ S, Real.log ((1-(p : ℝ)^(-s))⁻¹) := by
      apply Finset.sum_le_sum
      intro p hp
      have h := Real.log_le_sub_one_of_pos (hxpos p hp)
      rw [Real.log_inv]
      linarith
    _ = Real.log (∏ p ∈ S, (1-(p : ℝ)^(-s))⁻¹) :=
      (Real.log_prod (fun p hp => (inv_pos.mpr (hxpos p hp)).ne')).symm
    _ ≤ Real.log (1+1/(s-1)) := Real.log_le_log hprod (finite_euler_product_le hs S hS)

theorem small_prime_reciprocal_bound {p : ℕ} (hp : Nat.Prime p) {y : ℝ}
    (hy : 1 < y) (hpy : (p : ℝ) ≤ y) :
    2/(p : ℝ) ≤ 4*(p : ℝ)^(-(1+Real.log 2/Real.log y)) := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hy0 : 0 < y := by linarith
  have hlog : 0 < Real.log y := Real.log_pos hy
  have hdelta : 0 < Real.log 2/Real.log y := div_pos (Real.log_pos (by norm_num)) hlog
  have hyPow : y^(Real.log 2/Real.log y) = 2 := by
    rw [Real.rpow_def_of_pos hy0]
    have he : Real.log y*(Real.log 2/Real.log y) = Real.log 2 := by field_simp
    rw [he, Real.exp_log (by norm_num : (0 : ℝ) < 2)]
  have hpPow : (p : ℝ)^(Real.log 2/Real.log y) ≤ 2 :=
    (Real.rpow_le_rpow hp0.le hpy hdelta.le).trans_eq hyPow
  rw [Real.rpow_neg hp0.le, Real.rpow_add hp0, Real.rpow_one]
  rw [← one_div]
  have hden : 0 < (p : ℝ)*(p : ℝ)^(Real.log 2/Real.log y) :=
    mul_pos hp0 (Real.rpow_pos_of_pos hp0 _)
  have hfrac : 2/(p : ℝ) ≤ 4/((p : ℝ)*(p : ℝ)^(Real.log 2/Real.log y)) := by
    apply (div_le_div_iff₀ hp0 hden).mpr
    nlinarith
  simpa only [mul_one_div] using hfrac

theorem log_rho_bound_at_cutoff {n : ℕ} (hn : 0 < n) {y : ℝ} (hy : 1 < y) :
    Real.log (rho n) ≤ 4*Real.log (1+Real.log y/Real.log 2)+
      2*(n.primeFactors.card : ℝ)/y := by
  let s := 1+Real.log 2/Real.log y
  have hlog2 : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  have hlogy : 0 < Real.log y := Real.log_pos hy
  have hs : 1 < s := by dsimp [s]; linarith [div_pos hlog2 hlogy]
  have hsum := sum_prime_rpow_le_log_bound hs n.primeFactors (fun _ hp => Nat.prime_of_mem_primeFactors hp)
  have he : 1+1/(s-1) = 1+Real.log y/Real.log 2 := by
    dsimp [s]
    rw [show 1+Real.log 2/Real.log y-1 = Real.log 2/Real.log y by ring, one_div_div]
  rw [he] at hsum
  have hlocal : ∀ p ∈ n.primeFactors,
      Real.log (rho (p^n.factorization p)) ≤ 4*(p : ℝ)^(-s)+2/y := by
    intro p hp
    have hprime := Nat.prime_of_mem_primeFactors hp
    have h := log_rho_prime_pow_le (a := n.factorization p) hprime
    by_cases hpy : (p : ℝ) ≤ y
    · have hsmall := small_prime_reciprocal_bound hprime hy hpy
      have htail : 0 ≤ 2/y := by positivity
      dsimp [s]
      linarith
    · have hlarge : 2/(p : ℝ) ≤ 2/y :=
        div_le_div_of_nonneg_left (by norm_num) (by linarith) (le_of_not_ge hpy)
      have hrpow : 0 ≤ (p : ℝ)^(-s) := Real.rpow_nonneg (Nat.cast_nonneg p) _
      linarith
  rw [log_rho_eq_sum hn]
  have h := Finset.sum_le_sum hlocal
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul] at h
  have heq : (n.primeFactors.card : ℝ)*(2/y) = 2*(n.primeFactors.card : ℝ)/y := by ring
  rw [heq] at h
  nlinarith

theorem log_rho_loglog_bound {n : ℕ} (hn : 0 < n) (hlog : 1 < Real.log (n : ℝ)) :
    Real.log (rho n) ≤ 4*Real.log (1+Real.log (Real.log n)/Real.log 2)+2/Real.log 2 := by
  have h := log_rho_bound_at_cutoff hn hlog
  have hc := primeFactors_card_log_two_le hn
  have hlog2 : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  have htail : 2*(n.primeFactors.card : ℝ)/Real.log n ≤ 2/Real.log 2 := by
    apply (div_le_div_iff₀ (by linarith : 0 < Real.log (n : ℝ)) hlog2).mpr
    nlinarith
  linarith

end FixedLevelFaithful
