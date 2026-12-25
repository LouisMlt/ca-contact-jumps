module

public import CAThresholdFiniteness

public section

/-! Eventual strict slope increase, with the numerical margin proved rather
than supplied. The pre-event size bound is kept explicit until established. -/
noncomputable section
open Filter Topology
namespace FixedLevelFaithful

theorem localSlopeLowerBound_pos_of_size {t p H alpha : ℝ} {k : ℕ}
    (ht : 0 < t) (hp : 0 < p) (hH : 0 ≤ H) (ha : alpha < 1)
    (hsize : t ≤ 5*p) (hlog : 1 ≤ Real.log p) (hlogsize : 2*Real.log p ≤ p)
    (hmargin : 6*((k : ℝ)+1)*H < (1-alpha)*Real.log p) :
    0 < FixedLevelAudit.localSlopeLowerBound t p H alpha k := by
  have hnum : 0 ≤ (1-alpha)*Real.log p := by positivity
  have hd : 0 < t+2*Real.log p := by linarith
  have hfirst : (1-alpha)*Real.log p/(6*p) ≤
      (1-alpha)*Real.log p/(t+2*Real.log p) :=
    div_le_div_of_nonneg_left hnum hd (by linarith)
  have hthird : H/(p*Real.log p) ≤ H/p :=
    div_le_div_of_nonneg_left hH hp (by nlinarith)
  have hpos : 0 < ((1-alpha)*Real.log p/6-(k : ℝ)*H-H)/p := by
    apply div_pos _ hp
    nlinarith
  have hid : ((1-alpha)*Real.log p/6-(k : ℝ)*H-H)/p =
      (1-alpha)*Real.log p/(6*p)-(k : ℝ)*H/p-H/p := by ring
  rw [hid] at hpos
  unfold FixedLevelAudit.localSlopeLowerBound
  linarith

theorem eventually_localSlopeLowerBound_pos {H alpha : ℝ} (k : ℕ)
    (hH : 0 ≤ H) (ha : alpha < 1) :
    ∀ᶠ p : ℝ in atTop, ∀ t : ℝ, 0 < t → t ≤ 5*p →
      0 < FixedLevelAudit.localSlopeLowerBound t p H alpha k := by
  have hsmall := Real.isLittleO_log_id_atTop.bound (by norm_num : (0 : ℝ) < 1/2)
  have hlarge := Real.tendsto_log_atTop.eventually
    (eventually_gt_atTop (6*((k : ℝ)+1)*H/(1-alpha)))
  have hone := Real.tendsto_log_atTop.eventually (eventually_ge_atTop 1)
  filter_upwards [hsmall, hlarge, hone, eventually_gt_atTop 1] with p hs hl h1 hp
  intro t ht hsize
  have hp0 : 0 < p := by linarith
  have hlogsize : 2*Real.log p ≤ p := by
    simp only [id_eq, Real.norm_eq_abs, abs_of_nonneg (by linarith : 0 ≤ Real.log p),
      abs_of_pos hp0] at hs
    linarith
  apply localSlopeLowerBound_pos_of_size ht hp0 hH ha hsize h1 hlogsize
  have hm := (div_lt_iff₀ (by linarith : 0 < 1-alpha)).mp hl
  nlinarith

/-- Fixed k, alpha, and cluster width H have one uniform prime cutoff.
Only the mathematical pre-event size bound remains an input here. -/
theorem eventually_local_slope_strict {H alpha : ℝ} {k : ℕ}
    (hk : 1 ≤ k) (ha0 : 0 < alpha) (ha1 : alpha < 1) (hH : 0 ≤ H) :
    ∃ P : ℕ, ∀ n p q : ℕ, P ≤ p → 1 < n → Nat.Prime p → Nat.Prime q → p < q →
      ¬ p ∣ n → ¬ q ∣ n → (q : ℝ)-(p : ℝ) ≤ H → Real.log n ≤ 5*(p : ℝ) →
      slope k alpha n (n*p) < slope k alpha (n*p) (n*p*q) := by
  obtain ⟨P, hP⟩ := eventually_atTop.mp
    ((tendsto_natCast_atTop_atTop : Tendsto (fun p : ℕ => (p : ℝ)) atTop atTop).eventually
      (eventually_localSlopeLowerBound_pos k hH ha1))
  refine ⟨P, ?_⟩
  intro n p q hpP hn hp hq hpq hpn hqn hgap hsize
  exact local_slope_strict_of_positive_bound hn hk hp hq hpq hpn hqn hgap ha0 ha1
    (hP p hpP (Real.log n) (Real.log_pos (by exact_mod_cast hn)) hsize)

end FixedLevelFaithful
