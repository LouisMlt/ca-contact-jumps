module

public import CAEulerBound
public import CAIntegrated

public section

/-! Discharge the growth input of the existing connected theorem. -/
noncomputable section
open Filter Topology
namespace FixedLevelFaithful

@[expose] def rhoLoglogConstant : ℝ :=
  Real.exp (2/Real.log 2)*(1+1/Real.log 2)^4

theorem rhoLoglogConstant_pos : 0 < rhoLoglogConstant := by
  have hlog2 : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  unfold rhoLoglogConstant
  positivity

theorem rho_le_loglog_pow {n : ℕ} (hn : 0 < n) (hlog : 1 < Real.log (n : ℝ))
    (hloglog : 1 ≤ Real.log (Real.log (n : ℝ))) :
    rho n ≤ rhoLoglogConstant*(Real.log (Real.log (n : ℝ)))^4 := by
  have hlog2 : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  let B := 1+Real.log (Real.log (n : ℝ))/Real.log 2
  have hB : 0 < B := by dsimp [B]; positivity
  have hbound := log_rho_loglog_bound hn hlog
  have hexp : Real.exp (4*Real.log B) = B^4 := by
    have he : Real.log (B^4) = 4*Real.log B := by rw [Real.log_pow]; norm_num
    rw [← he, Real.exp_log (pow_pos hB 4)]
  have hrho : rho n ≤ Real.exp (2/Real.log 2)*B^4 := by
    calc rho n = Real.exp (Real.log (rho n)) := (Real.exp_log (rho_pos hn)).symm
         _ ≤ Real.exp (4*Real.log B+2/Real.log 2) := Real.exp_le_exp.mpr hbound
         _ = _ := by rw [Real.exp_add, hexp]; ring
  have hBbound : B ≤ (1+1/Real.log 2)*Real.log (Real.log (n : ℝ)) := by
    dsimp [B]
    have hdiv : Real.log (Real.log (n : ℝ))/Real.log 2 =
        (1/Real.log 2)*Real.log (Real.log (n : ℝ)) := by ring
    rw [hdiv]
    nlinarith
  calc rho n ≤ Real.exp (2/Real.log 2)*B^4 := hrho
       _ ≤ Real.exp (2/Real.log 2)*((1+1/Real.log 2)*Real.log (Real.log (n : ℝ)))^4 :=
         mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hB.le hBbound 4) (Real.exp_pos _).le
       _ = _ := by unfold rhoLoglogConstant; ring

/-- Elementary sublinear growth for every fixed natural power and positive alpha.
This is a proved theorem, not an imported manuscript assumption. -/
theorem sublinearContactGrowth (k : ℕ) {alpha : ℝ} (ha : 0 < alpha) :
    SublinearContactGrowth k alpha := by
  have hlog : Tendsto (fun n : ℕ => Real.log (n : ℝ)) atTop atTop :=
    Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have hloglog : Tendsto (fun n : ℕ => Real.log (Real.log (n : ℝ))) atTop atTop :=
    Real.tendsto_log_atTop.comp hlog
  have hlim : Tendsto (fun x : ℝ => (Real.log x)^(4*k)/x^alpha) atTop (𝓝 0) := by
    simpa only [Real.rpow_natCast] using
      (isLittleO_log_rpow_rpow_atTop ((4*k : ℕ) : ℝ) ha).tendsto_div_nhds_zero
  have hmajor : Tendsto (fun n : ℕ => rhoLoglogConstant^k*
      (Real.log (Real.log (n : ℝ)))^(4*k)/(Real.log (n : ℝ))^alpha) atTop (𝓝 0) := by
    have h := (hlim.const_mul (rhoLoglogConstant^k)).comp hlog
    simpa only [Function.comp_def, mul_zero, ← mul_div_assoc] using h
  apply squeeze_zero' _ _ hmajor
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have hrho := rho_pos (by omega : 0 < n)
    unfold Y X
    positivity
  · filter_upwards [hlog.eventually (eventually_gt_atTop 1),
      hloglog.eventually (eventually_ge_atTop 1), eventually_ge_atTop 1] with n hnlog hnll hn
    have hbound := rho_le_loglog_pow (by omega : 0 < n) hnlog hnll
    have hpow := pow_le_pow_left₀ (rho_pos (by omega : 0 < n)).le hbound k
    unfold Y X
    apply div_le_div_of_nonneg_right _ (Real.rpow_nonneg (by linarith) _)
    simpa only [mul_pow, ← pow_mul] using hpow

/-- The exact contact enumeration and consecutive divisibility are now unconditional. -/
theorem unconditional_contact_enumeration_and_divisibility {k : ℕ} {alpha : ℝ}
    (hk : 1 ≤ k) (ha0 : 0 < alpha) (ha1 : alpha < 1) :
    ∃ b : ℕ → ℕ, ContactEnumeration k alpha b ∧ ∀ j, b j ∣ b (j+1) :=
  contact_enumeration_and_divisibility hk ha0 ha1 (sublinearContactGrowth k ha0)

/-- The previous connected theorem with its growth assumption discharged. -/
theorem fixed_level_of_sized_clean_blocks (hblocks : CofinalSizedCleanBlocks) :
    FixedLevelTarget :=
  fixed_level_of_growth_and_sized_clean_blocks
    (fun k _ _ ha0 _ => sublinearContactGrowth k ha0) hblocks

end FixedLevelFaithful
