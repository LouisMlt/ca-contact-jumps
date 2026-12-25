module

public import CAThresholdFiniteness

public section

/-! Elementary foundations for the actual CA objective. All maximizers here range
over every positive integer, including all ties. No external analytic input is used. -/
noncomputable section
open scoped BigOperators
open Filter Topology
namespace FixedLevelFaithful

theorem rho_eq_sum_inv_divisors {n : ℕ} (hn : 0 < n) :
    rho n = ∑ d ∈ n.divisors, (d : ℝ)⁻¹ := by
  unfold rho sigma
  rw [ArithmeticFunction.sigma_eq_sum_div]
  simp only [pow_one, Nat.cast_sum, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro d hd
  have hd0 : (d : ℝ) ≠ 0 := by exact_mod_cast (Nat.pos_of_mem_divisors hd).ne'
  have hn0 : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [Nat.cast_div (Nat.dvd_of_mem_divisors hd) hd0]
  field_simp

theorem rho_le_harmonic {n : ℕ} (hn : 0 < n) : rho n ≤ (harmonic n : ℝ) := by
  rw [rho_eq_sum_inv_divisors hn]
  simp only [harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast]
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · intro d hd
    exact Finset.mem_Icc.mpr ⟨Nat.pos_of_mem_divisors hd,
      Nat.le_of_dvd hn (Nat.dvd_of_mem_divisors hd)⟩
  · intro d _ _
    positivity

theorem rho_le_one_add_log {n : ℕ} (hn : 0 < n) : rho n ≤ 1 + Real.log n :=
  (rho_le_harmonic hn).trans (harmonic_le_one_add_log n)

theorem caObjective_tendsto_zero {eps : ℝ} (heps : 0 < eps) :
    Tendsto (caObjective eps) atTop (𝓝 0) := by
  have hlog : Tendsto (fun x : ℝ => Real.log x / x ^ eps) atTop (𝓝 0) :=
    (isLittleO_log_rpow_atTop heps).tendsto_div_nhds_zero
  have hinv : Tendsto (fun x : ℝ => 1 / x ^ eps) atTop (𝓝 0) := by
    simpa only [one_div, Function.comp_def] using
      tendsto_inv_atTop_zero.comp (tendsto_rpow_atTop heps)
  have hbound : Tendsto (fun n : ℕ => (1 + Real.log n) / (n : ℝ) ^ eps)
      atTop (𝓝 0) := by
    have h := (hinv.add hlog).comp tendsto_natCast_atTop_atTop
    simpa only [Function.comp_def, zero_add, ← add_div] using h
  apply squeeze_zero' _ _ hbound
  · filter_upwards [eventually_ge_atTop 1] with n hn
    exact (mul_pos (rho_pos (by omega)) (Real.rpow_pos_of_pos (by exact_mod_cast
      (show 0 < n by omega)) _)).le
  · filter_upwards [eventually_ge_atTop 1] with n hn
    unfold caObjective
    rw [Real.rpow_neg (by positivity), ← div_eq_mul_inv]
    exact div_le_div_of_nonneg_right (rho_le_one_add_log (by omega)) (by positivity)

/-- The classical CA optimization problem actually attains its maximum. -/
theorem exists_globalCAMax {eps : ℝ} (heps : 0 < eps) :
    ∃ n : ℕ, GlobalCAMax eps n := by
  have htail := (caObjective_tendsto_zero heps).eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 1))
  obtain ⟨N, hN⟩ := eventually_atTop.mp htail
  let S := Finset.Icc 1 (max N 1)
  have h1 : 1 ∈ S := by simp [S]
  obtain ⟨n, hn, hmax⟩ := S.exists_max_image (caObjective eps) ⟨1, h1⟩
  refine ⟨n, (Finset.mem_Icc.mp hn).1, heps, ?_⟩
  intro m hm
  by_cases hmN : m ≤ max N 1
  · exact hmax m (Finset.mem_Icc.mpr ⟨hm, hmN⟩)
  · have ht : caObjective eps m < 1 := hN m (by omega)
    have hone : caObjective eps 1 = 1 := by
      simp [caObjective, rho, sigma]
    exact ht.le.trans (hone ▸ hmax 1 h1)

theorem harmonic_le_rho_factorial (n : ℕ) : (harmonic n : ℝ) ≤ rho n.factorial := by
  rw [rho_eq_sum_inv_divisors (Nat.factorial_pos n)]
  simp only [harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast]
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · intro d hd
    obtain ⟨hd0, hdn⟩ := Finset.mem_Icc.mp hd
    exact Nat.mem_divisors.mpr ⟨Nat.dvd_factorial hd0 hdn, (Nat.factorial_pos n).ne'⟩
  · intro d _ _
    positivity

theorem rho_unbounded : ∀ R : ℝ, ∃ n : ℕ, 0 < n ∧ R < rho n := by
  intro R
  obtain ⟨t, ht⟩ := exists_nat_gt (Real.exp R)
  have hlog : R < Real.log (t + 1 : ℕ) := by
    rw [← Real.log_exp R]
    apply Real.log_lt_log (Real.exp_pos R)
    push_cast
    linarith
  exact ⟨t.factorial, Nat.factorial_pos t,
    hlog.trans_le ((log_add_one_le_harmonic t).trans (harmonic_le_rho_factorial t))⟩

theorem exists_positive_parameter_above {n : ℕ} (hn : 0 < n) {R : ℝ}
    (hR : R < rho n) : ∃ eps : ℝ, 0 < eps ∧ R < caObjective eps n := by
  have hcont : ContinuousAt (fun eps : ℝ => caObjective eps n) 0 := by
    unfold caObjective
    exact continuousAt_const.mul
      ((Real.continuous_const_rpow (by exact_mod_cast hn.ne')).comp continuous_neg).continuousAt
  have hzero : caObjective 0 n = rho n := by simp [caObjective]
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp
    (hcont (lt_mem_nhds (hzero ▸ hR)))
  refine ⟨δ/2, by linarith, hball ?_⟩
  simp only [Metric.mem_ball, Real.dist_eq, sub_zero]
  rw [abs_of_pos (by linarith : 0 < δ/2)]
  linarith

theorem caObjective_le_rho {n : ℕ} (hn : 0 < n) {eps : ℝ} (heps : 0 < eps) :
    caObjective eps n ≤ rho n := by
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  unfold caObjective
  apply mul_le_of_le_one_right (rho_pos hn).le
  exact Real.rpow_le_one_of_one_le_of_nonpos hn1 (by linarith)

/-- The actual CA numbers have unbounded abundancy. -/
theorem ca_rho_unbounded : ∀ R : ℝ, ∃ n : ℕ, CA n ∧ R < rho n := by
  intro R
  obtain ⟨u, hu, hRu⟩ := rho_unbounded R
  obtain ⟨eps, heps, hReps⟩ := exists_positive_parameter_above hu hRu
  obtain ⟨n, hn⟩ := exists_globalCAMax heps
  exact ⟨n, ⟨eps, hn⟩,
    hReps.trans_le ((hn.2.2 u hu).trans (caObjective_le_rho hn.1 heps))⟩

theorem rho_le_self {n : ℕ} (hn : 0 < n) : rho n ≤ n := by
  have hs : (sigma n : ℝ) ≤ (n : ℝ)^2 := by
    exact_mod_cast (ArithmeticFunction.sigma_le_pow_succ 1 n)
  apply (div_le_iff₀ (by exact_mod_cast hn : (0 : ℝ) < n)).mpr
  nlinarith

theorem D_rho_unbounded : ∀ R : ℝ, ∃ n : ℕ, D n ∧ R < rho n := by
  intro R
  obtain ⟨n, hn, hRn⟩ := ca_rho_unbounded (max R 55440)
  have hlarge : (55440 : ℝ) < n :=
    (lt_of_le_of_lt (le_max_right _ _) hRn).trans_le (rho_le_self hn.choose_spec.1)
  exact ⟨n, ⟨hn, by exact_mod_cast hlarge.le⟩,
    lt_of_le_of_lt (le_max_left _ _) hRn⟩

end FixedLevelFaithful
