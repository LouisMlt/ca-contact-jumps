module

public import CAFoundation

public section

/-! The multiplicative optimization problem is reduced to genuine prime-power
optimization. This module uses actual objectives, not an assumed threshold model. -/
noncomputable section
open scoped BigOperators
namespace FixedLevelFaithful

theorem caObjective_mul {m n : ℕ} (h : m.Coprime n) (eps : ℝ) :
    caObjective eps (m*n) = caObjective eps m*caObjective eps n := by
  unfold caObjective
  rw [rho_mul h, Nat.cast_mul, Real.mul_rpow (by positivity) (by positivity)]
  ring

@[expose] def caArithmetic (eps : ℝ) : ArithmeticFunction ℝ :=
  ⟨caObjective eps, by simp [caObjective, rho]⟩

theorem caArithmetic_multiplicative (eps : ℝ) : (caArithmetic eps).IsMultiplicative := by
  constructor
  · simp [caArithmetic, caObjective, rho, sigma]
  · intro m n h
    exact caObjective_mul h eps

theorem caObjective_prod_factorization {n : ℕ} (hn : 0 < n) (eps : ℝ) :
    caObjective eps n = ∏ p ∈ n.primeFactors, caObjective eps (p^n.factorization p) := by
  have hpw : (n.primeFactors : Set ℕ).Pairwise
      (fun p q => Nat.Coprime (p^n.factorization p) (q^n.factorization q)) := by
    intro p hp q hq hpq
    exact ((Nat.coprime_primes (Nat.prime_of_mem_primeFactors hp)
      (Nat.prime_of_mem_primeFactors hq)).mpr hpq).pow _ _
  have h := ArithmeticFunction.IsMultiplicative.map_prod
    (fun p => p^n.factorization p) (caArithmetic_multiplicative eps) n.primeFactors hpw
  rw [← Nat.prod_primeFactors_pow_factorization hn.ne'] at h
  exact h

theorem caObjective_prod_on_superset {n : ℕ} (hn : 0 < n) (eps : ℝ)
    (S : Finset ℕ) (hS : n.primeFactors ⊆ S) :
    caObjective eps n = ∏ p ∈ S, caObjective eps (p^n.factorization p) := by
  rw [caObjective_prod_factorization hn]
  apply Finset.prod_subset hS
  intro p _ hp
  have he : n.factorization p = 0 := Finsupp.notMem_support_iff.mp hp
  simp [he, caObjective, rho, sigma]

theorem globalCAMax_prime_power {n p : ℕ} {eps : ℝ} (hn : GlobalCAMax eps n)
    (hp : Nat.Prime p) :
    ∀ a : ℕ, caObjective eps (p^a) ≤ caObjective eps (p^n.factorization p) := by
  intro a
  let u := n / p^n.factorization p
  have hu0 : 0 < u := Nat.ordCompl_pos p hn.1.ne'
  have hcop : p.Coprime u := Nat.coprime_ordCompl hp hn.1.ne'
  have hmax := hn.2.2 (p^a*u) (mul_pos (pow_pos hp.pos _) hu0)
  have heq : p^n.factorization p*u = n := Nat.ordProj_mul_ordCompl_eq_self n p
  rw [← heq, caObjective_mul (hcop.pow_left a), caObjective_mul (hcop.pow_left _)] at hmax
  exact (mul_le_mul_iff_left₀ (caObjective_pos hu0 eps)).mp hmax

/-- Exact equivalence, retaining every tied maximizing exponent. -/
theorem globalCAMax_iff_prime_power {n : ℕ} {eps : ℝ} (hn : 0 < n) (heps : 0 < eps) :
    GlobalCAMax eps n ↔ ∀ p : ℕ, Nat.Prime p →
      ∀ a : ℕ, caObjective eps (p^a) ≤ caObjective eps (p^n.factorization p) := by
  classical
  constructor
  · exact fun h p hp => globalCAMax_prime_power h hp
  intro hlocal
  refine ⟨hn, heps, ?_⟩
  intro m hm
  let S := m.primeFactors ∪ n.primeFactors
  rw [caObjective_prod_on_superset hm eps S Finset.subset_union_left,
    caObjective_prod_on_superset hn eps S Finset.subset_union_right]
  apply Finset.prod_le_prod₀
  · intro p _
    exact (caObjective_pos (pow_pos (by
      have : Nat.Prime p := by
        rcases Finset.mem_union.mp ‹p ∈ S› with hp | hp
        · exact Nat.prime_of_mem_primeFactors hp
        · exact Nat.prime_of_mem_primeFactors hp
      exact this.pos) _) eps).le
  · intro p hp
    have hprime : Nat.Prime p := by
      rcases Finset.mem_union.mp hp with hp | hp
      · exact Nat.prime_of_mem_primeFactors hp
      · exact Nat.prime_of_mem_primeFactors hp
    exact hlocal p hprime (m.factorization p)

theorem primePowerSum_succ_sigma {p a : ℕ} (hp : Nat.Prime p) :
    primePowerSum p (a+1) = (p : ℝ)*(sigma (p^a) : ℝ) := by
  unfold primePowerSum sigma
  rw [ArithmeticFunction.sigma_one_apply_prime_pow hp]
  push_cast
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem sigma_prime_pow_eq_one_add_sum {p a : ℕ} (hp : Nat.Prime p) :
    (sigma (p^(a+1)) : ℝ) = 1+primePowerSum p (a+1) := by
  unfold sigma primePowerSum
  rw [ArithmeticFunction.sigma_one_apply_prime_pow hp]
  push_cast
  rw [Finset.sum_range_succ']
  simp only [pow_zero]
  ring

theorem rho_prime_pow_succ {p a : ℕ} (hp : Nat.Prime p) :
    rho (p^(a+1)) = rho (p^a)*(1+1/primePowerSum p (a+1)) := by
  have hp0 : (p : ℝ) ≠ 0 := by exact_mod_cast hp.ne_zero
  have hs0 : (sigma (p^a) : ℝ) ≠ 0 := by
    exact_mod_cast (ArithmeticFunction.sigma_pos 1 (p^a) (pow_ne_zero _ hp.ne_zero)).ne'
  unfold rho
  rw [sigma_prime_pow_eq_one_add_sum hp, primePowerSum_succ_sigma hp]
  push_cast
  rw [pow_succ]
  field_simp
  ring

theorem log_caObjective_prime_pow_step {p a : ℕ} (hp : Nat.Prime p) (eps : ℝ) :
    Real.log (caObjective eps (p^(a+1)))-Real.log (caObjective eps (p^a)) =
      (criticalValue p (a+1)-eps)*Real.log p := by
  have hpa : 0 < p^a := pow_pos hp.pos _
  have hpas : 0 < p^(a+1) := pow_pos hp.pos _
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hS : 0 < primePowerSum p (a+1) := lt_of_lt_of_le
    (pow_pos hp0 _) (primePowerSum_ge_last (by omega))
  rw [log_caObjective hpas, log_caObjective hpa, rho_prime_pow_succ hp,
    Real.log_mul (rho_pos hpa).ne' (by positivity : (1+1/primePowerSum p (a+1)) ≠ 0)]
  simp only [Nat.cast_pow, Real.log_pow, Nat.cast_add, Nat.cast_one]
  unfold criticalValue
  have hd : Real.log (p : ℝ) ≠ 0 := (Real.log_pos (by exact_mod_cast hp.one_lt)).ne'
  field_simp
  ring

end FixedLevelFaithful
