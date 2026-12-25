module

public import CAElementaryIntegration

public section

/-! Quantitative sparsity of actual higher-exponent events. Coordinates are
encoded by their defining decreasing first-critical function, so no inverse
function or numerical approximation is assumed. -/
noncomputable section
open scoped BigOperators
open Filter Topology
namespace FixedLevelFaithful

@[expose] def firstCritical (x : ℝ) : ℝ := Real.log (1+1/x)/Real.log x

theorem firstCritical_nat (n : ℕ) : firstCritical n = criticalValue n 1 := by
  simp [firstCritical, criticalValue, primePowerSum]

theorem firstCritical_pos {x : ℝ} (hx : 1 < x) : 0 < firstCritical x := by
  have hx0 : 0 < x := by linarith
  exact div_pos (Real.log_pos (by linarith [one_div_pos.mpr hx0])) (Real.log_pos hx)

theorem firstCritical_strictAnti {x y : ℝ} (hx : 1 < x) (hxy : x < y) :
    firstCritical y < firstCritical x := by
  have hx0 : 0 < x := by linarith
  have hy0 : 0 < y := by linarith
  have hlogx : 0 < Real.log x := Real.log_pos hx
  have hlogy : Real.log x ≤ Real.log y := Real.log_le_log hx0 hxy.le
  have hnum : Real.log (1+1/y) < Real.log (1+1/x) :=
    Real.log_lt_log (by positivity) (by linarith [one_div_lt_one_div_of_lt hx0 hxy])
  have hnpos : 0 ≤ Real.log (1+1/x) := (Real.log_pos (by linarith [one_div_pos.mpr hx0])).le
  exact ((div_lt_div_iff_of_pos_right (hlogx.trans_le hlogy)).mpr hnum).trans_le
    (div_le_div_of_nonneg_left hnpos hlogx hlogy)

theorem firstCritical_lower {x : ℝ} (hx : 2 ≤ x) : 1/(2*x*Real.log x) ≤ firstCritical x := by
  have hx0 : 0 < x := by linarith
  have hlog : 0 < Real.log x := Real.log_pos (by linarith)
  have hu : 0 < 1+1/x := by positivity
  have ht := Real.log_le_sub_one_of_pos (inv_pos.mpr hu)
  rw [Real.log_inv] at ht
  have he : 1-(1+1/x)⁻¹ = 1/(x+1) := by field_simp; ring
  have hlower : 1/(x+1) ≤ Real.log (1+1/x) := by rw [← he]; linarith
  have hfrac : 1/(2*x) ≤ 1/(x+1) := one_div_le_one_div_of_le (by linarith) (by linarith)
  calc 1/(2*x*Real.log x) = (1/(2*x))/Real.log x := by ring
       _ ≤ Real.log (1+1/x)/Real.log x := div_le_div_of_nonneg_right (hfrac.trans hlower) hlog.le

theorem preEventBudget_ge_one_real {x : ℝ} (hx : 2 ≤ x) : 1 ≤ preEventBudget x := by
  have hlog2 : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  have hlogx : Real.log (2 : ℝ) ≤ Real.log x := Real.log_le_log (by norm_num) hx
  unfold preEventBudget
  rw [show (2/Real.log 2)*x*Real.log x = (2*x*Real.log x)/Real.log 2 by ring]
  apply (le_div_iff₀ hlog2).mpr
  have hprod := mul_le_mul_of_nonneg_left hlogx (by linarith : 0 ≤ 2*x)
  have hcoarse := mul_le_mul_of_nonneg_right (by linarith : 1 ≤ 2*x) hlog2.le
  nlinarith

theorem higher_pair_power_bound {x : ℝ} {q a : ℕ} (hx : 2 ≤ x)
    (hq : Nat.Prime q) (ha : 1 ≤ a) (hcrit : firstCritical x ≤ criticalValue q a) :
    (q : ℝ)^a ≤ preEventBudget x := by
  have hx0 : 0 < x := by linarith
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq.pos
  have hlx : 0 < Real.log x := Real.log_pos (by linarith)
  have hlq : 0 < Real.log (q : ℝ) := Real.log_pos (by exact_mod_cast hq.one_lt)
  have hl2 : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  have h2q : Real.log (2 : ℝ) ≤ Real.log q := Real.log_le_log (by norm_num) (by exact_mod_cast hq.two_le)
  have hrecip := (firstCritical_lower hx).trans (hcrit.trans (criticalValue_upper_bound hq ha))
  have hprod : (q : ℝ)^a*Real.log q ≤ 2*x*Real.log x :=
    (one_div_le_one_div (mul_pos (mul_pos (by norm_num) hx0) hlx) (mul_pos (pow_pos hq0 _) hlq)).mp hrecip
  have hmul : (q : ℝ)^a*Real.log 2 ≤ 2*x*Real.log x :=
    (mul_le_mul_of_nonneg_left h2q (pow_pos hq0 _).le).trans hprod
  unfold preEventBudget
  rw [show (2/Real.log 2)*x*Real.log x = (2*x*Real.log x)/Real.log 2 by ring]
  exact (le_div_iff₀ hl2).mpr hmul

@[expose] def higherCriticalPairs (x : ℝ) : Finset (ℕ × ℕ) :=
  (((Finset.range (⌈Real.sqrt (preEventBudget x)⌉₊+1)).product
    (Finset.range (⌈Real.log (preEventBudget x)/Real.log 2⌉₊+1)))).filter
      (fun qa => Nat.Prime qa.1 ∧ 2 ≤ qa.2 ∧ firstCritical x ≤ criticalValue qa.1 qa.2)

/-- The finite grid loses no actual higher event. -/
theorem mem_higherCriticalPairs_iff {x : ℝ} (hx : 2 ≤ x) (q a : ℕ) :
    (q,a) ∈ higherCriticalPairs x ↔
      Nat.Prime q ∧ 2 ≤ a ∧ firstCritical x ≤ criticalValue q a := by
  constructor
  · intro h
    exact (Finset.mem_filter.mp h).2
  · rintro ⟨hq, ha, hcrit⟩
    have hpow := higher_pair_power_bound hx hq (by omega) hcrit
    have hq1 : (1 : ℝ) ≤ q := by exact_mod_cast hq.one_lt.le
    have hsq : (q : ℝ)^2 ≤ preEventBudget x := (pow_le_pow_right₀ hq1 ha).trans hpow
    have hsqrt : (q : ℝ) ≤ Real.sqrt (preEventBudget x) :=
      (Real.le_sqrt (Nat.cast_nonneg q) (by linarith [preEventBudget_ge_one_real hx])).mpr hsq
    have hqceil : q ≤ ⌈Real.sqrt (preEventBudget x)⌉₊ := by
      exact_mod_cast hsqrt.trans (Nat.le_ceil _)
    have htwo : (2 : ℝ)^a ≤ preEventBudget x :=
      (pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 2) (by exact_mod_cast hq.two_le) a).trans hpow
    have hloga := Real.log_le_log (by positivity : (0 : ℝ) < (2 : ℝ)^a) htwo
    rw [Real.log_pow] at hloga
    have haReal : (a : ℝ) ≤ Real.log (preEventBudget x)/Real.log 2 :=
      (le_div_iff₀ (Real.log_pos (by norm_num : (1 : ℝ) < 2))).mpr hloga
    have haceil : a ≤ ⌈Real.log (preEventBudget x)/Real.log 2⌉₊ := by
      exact_mod_cast haReal.trans (Nat.le_ceil _)
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_product.mpr ⟨Finset.mem_range.mpr (by omega), Finset.mem_range.mpr (by omega)⟩,
      hq, ha, hcrit⟩

theorem higherCriticalPairs_card_bound {x : ℝ} (hx : 2 ≤ x) :
    ((higherCriticalPairs x).card : ℝ) ≤
      (Real.sqrt (preEventBudget x)+2)*(Real.log (preEventBudget x)/Real.log 2+2) := by
  have hcard := Finset.card_filter_le
    (s := (Finset.range (⌈Real.sqrt (preEventBudget x)⌉₊+1)).product
      (Finset.range (⌈Real.log (preEventBudget x)/Real.log 2⌉₊+1)))
    (p := fun qa => Nat.Prime qa.1 ∧ 2 ≤ qa.2 ∧ firstCritical x ≤ criticalValue qa.1 qa.2)
  have hcardN : (higherCriticalPairs x).card ≤
      (⌈Real.sqrt (preEventBudget x)⌉₊+1)*(⌈Real.log (preEventBudget x)/Real.log 2⌉₊+1) := by
    simpa only [higherCriticalPairs, Finset.product_eq_sprod, Finset.card_product, Finset.card_range] using hcard
  have hcardR : ((higherCriticalPairs x).card : ℝ) ≤
      (⌈Real.sqrt (preEventBudget x)⌉₊+1 : ℕ)*(⌈Real.log (preEventBudget x)/Real.log 2⌉₊+1 : ℕ) := by
    exact_mod_cast hcardN
  have hceil1 := Nat.ceil_lt_add_one (Real.sqrt_nonneg (preEventBudget x))
  have hlog : 0 ≤ Real.log (preEventBudget x) := Real.log_nonneg (preEventBudget_ge_one_real hx)
  have hceil2 := Nat.ceil_lt_add_one
    (div_nonneg hlog (Real.log_pos (by norm_num : (1 : ℝ) < 2)).le)
  push_cast at hcardR
  apply hcardR.trans
  apply mul_le_mul (by linarith) (by linarith) (by positivity) (by positivity)

/-- Pair count, hence also the number of distinct higher critical coordinates
up to x, is o(x/(log x)^K) for every fixed K. -/
theorem higherCriticalPairs_quantitative_sparsity (K : ℕ) :
    Tendsto (fun x : ℝ => ((higherCriticalPairs x).card : ℝ)*(Real.log x)^K/x)
      atTop (𝓝 0) := by
  let D : ℝ := 1/Real.log 2+2
  have hl2 : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  have hD : 0 ≤ D := by dsimp [D]; positivity
  have hmajor := (preEventError_logpow_ratio_tendsto_zero K).const_mul D
  simp only [mul_zero] at hmajor
  have hlog := Real.tendsto_log_atTop.eventually (eventually_ge_atTop 1)
  have hpoint : ∀ᶠ x : ℝ in atTop,
      0 ≤ ((higherCriticalPairs x).card : ℝ)*(Real.log x)^K/x ∧
      ((higherCriticalPairs x).card : ℝ)*(Real.log x)^K/x ≤ D*(preEventError x*(Real.log x)^K/x) := by
    filter_upwards [eventually_ge_atTop 2, hlog] with x hx hxlog
    have hx0 : 0 < x := by linarith
    have hC : 1 ≤ 2/Real.log 2 := (le_div_iff₀ hl2).mpr (by
      have := Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 2)
      linarith)
    have hBge : x ≤ preEventBudget x := by
      unfold preEventBudget
      have h1 := mul_le_mul_of_nonneg_right hC hx0.le
      have h2 := mul_le_mul_of_nonneg_left hxlog
        (mul_nonneg (div_nonneg (by norm_num : (0 : ℝ) ≤ 2) hl2.le) hx0.le)
      nlinarith
    have hlogB : 1 ≤ Real.log (preEventBudget x) :=
      hxlog.trans (Real.log_le_log hx0 hBge)
    have hfactor : Real.log (preEventBudget x)/Real.log 2+2 ≤ D*Real.log (preEventBudget x) := by
      dsimp [D]
      have he : Real.log (preEventBudget x)/Real.log 2 = (1/Real.log 2)*Real.log (preEventBudget x) := by ring
      rw [he]
      nlinarith
    have hcount := (higherCriticalPairs_card_bound hx).trans
      (mul_le_mul_of_nonneg_left hfactor (by positivity : 0 ≤ Real.sqrt (preEventBudget x)+2))
    have hcount' : ((higherCriticalPairs x).card : ℝ) ≤ D*preEventError x := by
      convert hcount using 1; unfold preEventError; ring
    refine ⟨by positivity, ?_⟩
    have h := div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right hcount' (pow_nonneg (by linarith : 0 ≤ Real.log x) K)) hx0.le
    convert h using 1; ring
  exact squeeze_zero' (hpoint.mono (fun _ h => h.1)) (hpoint.mono (fun _ h => h.2)) hmajor

end FixedLevelFaithful
