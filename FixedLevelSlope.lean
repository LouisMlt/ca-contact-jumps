module

public import FixedLevelFaithful

public section

/-! First-principles pieces of manuscript Lemma 3.1.
The final analytic inequality is only certified if a theorem below proves it;
no hExactBound input is used to claim that inequality. -/
noncomputable section
namespace FixedLevelFaithful

@[expose] def A (k : ℕ) (z : ℝ) : ℝ := (1 + 1/z)^k - 1
@[expose] def slope (k : ℕ) (alpha : ℝ) (n m : ℕ) : ℝ :=
  (Y k m - Y k n) / (X alpha m - X alpha n)

theorem rho_mul {m n : ℕ} (h : m.Coprime n) : rho (m*n) = rho m * rho n := by
  unfold rho sigma
  rw [ArithmeticFunction.isMultiplicative_sigma.map_mul_of_coprime h]
  push_cast
  ring

theorem rho_prime {p : ℕ} (hp : Nat.Prime p) : rho p = 1 + 1/(p : ℝ) := by
  have hs : sigma p = p + 1 := by
    simpa [sigma, Finset.sum_range_succ, add_comm] using
      (ArithmeticFunction.sigma_one_apply_prime_pow (i := 1) hp)
  unfold rho
  rw [hs]
  push_cast
  field_simp [show (p : ℝ) ≠ 0 by exact_mod_cast hp.ne_zero]

theorem rho_mul_fresh_prime {n p : ℕ} (hp : Nat.Prime p) (hfresh : ¬ p ∣ n) :
    rho (n*p) = rho n * (1 + 1/(p : ℝ)) := by
  rw [rho_mul (hp.coprime_iff_not_dvd.mpr hfresh).symm, rho_prime hp]

theorem A_pos {k : ℕ} (hk : 1 ≤ k) {z : ℝ} (hz : 0 < z) : 0 < A k z := by
  unfold A
  have hbase : 1 < 1 + 1/z := by linarith [one_div_pos.mpr hz]
  exact sub_pos.mpr (one_lt_pow₀ hbase (by omega))

theorem ordinate_increment_ratio
    {n p q k : ℕ} (hn : 0 < n) (hk : 1 ≤ k)
    (hp : Nat.Prime p) (hq : Nat.Prime q) (hpq : p < q)
    (hpn : ¬ p ∣ n) (hqn : ¬ q ∣ n) :
    (Y k (n*p*q) - Y k (n*p)) / (Y k (n*p) - Y k n) =
      (1 + 1/(p : ℝ))^k * A k (q : ℝ) / A k (p : ℝ) := by
  have hqnp : ¬ q ∣ n*p := by
    intro h
    rcases hq.dvd_mul.mp h with h | h
    · exact hqn h
    · have := (Nat.le_of_dvd hp.pos h)
      omega
  have hr : rho n ≠ 0 := (rho_pos hn).ne'
  have hA : A k (p : ℝ) ≠ 0 := (A_pos hk (by exact_mod_cast hp.pos)).ne'
  simp only [Y, rho_mul_fresh_prime hp hpn, rho_mul_fresh_prime hq hqnp, mul_pow]
  unfold A at *
  field_simp

/-- Polynomial comparison underlying the binomial-summand bound. Proved by
induction, so it does not rely on a binomial bound supplied as a premise. -/
theorem power_increment_monotone (k : ℕ) {p q : ℝ} (hp : 0 ≤ p) (hpq : p ≤ q) :
    (p+1)^k - p^k ≤ (q+1)^k - q^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hq : 0 ≤ q := hp.trans hpq
    have hD : 0 ≤ (p+1)^k - p^k := sub_nonneg.mpr (by gcongr; linarith)
    calc
      (p+1)^(k+1) - p^(k+1) = p*((p+1)^k-p^k) + (p+1)^k := by ring
      _ ≤ q*((q+1)^k-q^k) + (q+1)^k := by gcongr
      _ = (q+1)^(k+1) - q^(k+1) := by ring

theorem A_eq_increment_div (k : ℕ) {z : ℝ} (hz : z ≠ 0) :
    A k z = ((z+1)^k-z^k)/z^k := by
  unfold A
  rw [show 1 + 1/z = (z+1)/z by field_simp, div_pow, sub_div,
    div_self (pow_ne_zero _ hz)]

theorem A_ratio_lower_bound {k : ℕ} (hk : 1 ≤ k) {p q : ℝ}
    (hp : 0 < p) (hpq : p ≤ q) : (p/q)^k ≤ A k q / A k p := by
  have hq : 0 < q := hp.trans_le hpq
  have hAp := A_pos hk hp
  rw [le_div_iff₀ hAp, div_pow, div_mul_eq_mul_div, div_le_iff₀ (pow_pos hq _)]
  have hi := power_increment_monotone k hp.le hpq
  rw [A_eq_increment_div k hp.ne', A_eq_increment_div k hq.ne']
  field_simp
  nlinarith

theorem log_prime_ratio_le {p q H : ℝ} (hp : 0 < p) (hq : 0 < q)
    (hgap : q-p ≤ H) : Real.log (q/p) ≤ H/p := by
  have h := Real.log_le_sub_one_of_pos (div_pos hq hp)
  have heq : q/p-1 = (q-p)/p := by field_simp
  rw [heq] at h
  exact h.trans ((div_le_div_iff_of_pos_right hp).2 hgap)

@[expose] def avgDerivative (t d alpha : ℝ) : ℝ :=
  ∫ u in (0 : ℝ)..1, (t + u*d)^(alpha-1)

theorem avgDerivative_continuous {t d alpha : ℝ} (ht : 0 < t) (hd : 0 < d) :
    ContinuousOn (fun u : ℝ => (t+u*d)^(alpha-1)) (Set.Icc 0 1) := by
  apply (continuousOn_const.add (continuousOn_id.mul_const d)).rpow_const
  intro u hu
  left
  exact (add_pos_of_pos_of_nonneg ht (mul_nonneg hu.1 hd.le)).ne'

theorem power_increment_integral {t d alpha : ℝ}
    (_ht : 0 < t) (_hd : 0 < d) (ha : 0 < alpha) :
    (t+d)^alpha-t^alpha = d*alpha*avgDerivative t d alpha := by
  have hI : d * avgDerivative t d alpha = ((t+d)^alpha-t^alpha)/alpha := by
    calc
      d * avgDerivative t d alpha = ∫ x in t..(t+d), x^(alpha-1) := by
        simpa only [avgDerivative, mul_zero, mul_one, zero_add, add_zero, add_comm, mul_comm]
          using (intervalIntegral.mul_integral_comp_mul_add
            (f := fun x : ℝ => x^(alpha-1)) d t (a := 0) (b := 1))
      _ = ((t+d)^alpha-t^alpha)/alpha := by
        simpa only [sub_add_cancel] using
          (integral_rpow (a := t) (b := t+d) (r := alpha-1) (Or.inl (by linarith)))
  have := (eq_div_iff ha.ne').mp hI
  nlinarith

theorem avgDerivative_pos {t d alpha : ℝ}
    (ht : 0 < t) (hd : 0 < d) (ha : 0 < alpha) :
    0 < avgDerivative t d alpha := by
  have hinc : 0 < (t+d)^alpha-t^alpha :=
    sub_pos.mpr (Real.rpow_lt_rpow ht.le (by linarith) ha)
  rw [power_increment_integral ht hd ha] at hinc
  exact ((mul_pos_iff.mp hinc).resolve_right (by
    intro h
    exact (not_lt_of_ge (mul_nonneg hd.le ha.le)) h.1)).2

/-- A pointwise scaling comparison proves the averaged derivative bound;
no differentiation under the integral sign is needed. -/
theorem avgDerivative_ratio_bound {t d d' alpha : ℝ}
    (ht : 0 < t) (hd : 0 < d) (hdd : d ≤ d')
    (ha0 : 0 < alpha) (ha1 : alpha < 1) :
    ((t+d)/(t+2*d))^(alpha-1) ≤
      avgDerivative t d alpha / avgDerivative (t+d) d' alpha := by
  have hd' : 0 < d' := hd.trans_le hdd
  have ht1 : 0 < t+d := by linarith
  have ht2 : 0 < t+2*d := by linarith
  let c := (t+d)/(t+2*d)
  have hc : 0 < c := div_pos ht1 ht2
  have hf := avgDerivative_continuous (alpha := alpha) ht hd
  have hg := avgDerivative_continuous (alpha := alpha) ht1 hd'
  rw [← Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hf hg
  have hInt := intervalIntegral.integral_mono_on (a := (0 : ℝ)) (b := 1)
    (μ := MeasureTheory.volume)
    (by norm_num : (0 : ℝ) ≤ 1)
    (hg.const_mul (c^(alpha-1))).intervalIntegrable hf.intervalIntegrable
    (fun u hu => show c^(alpha-1) * (t+d+u*d')^(alpha-1) ≤ (t+u*d)^(alpha-1) from by
      have hbase : t+u*d ≤ c*(t+d+u*d') := by
        dsimp [c]
        have hmul : u*d ≤ u*d' := mul_le_mul_of_nonneg_left hdd hu.1
        have hpoly : (t+u*d)*(t+2*d) ≤ (t+d)*(t+d+u*d') := by
          nlinarith [mul_nonneg (sub_nonneg.mpr hu.2) (sq_nonneg d),
            mul_nonneg ht1.le (sub_nonneg.mpr hmul)]
        simpa only [div_mul_eq_mul_div] using (le_div_iff₀ ht2).mpr hpoly
      have hpos : 0 < t+u*d := add_pos_of_pos_of_nonneg ht (mul_nonneg hu.1 hd.le)
      have hpos' : 0 < t+d+u*d' := add_pos_of_pos_of_nonneg ht1 (mul_nonneg hu.1 hd'.le)
      rw [← Real.mul_rpow hc.le hpos'.le]
      exact Real.rpow_le_rpow_of_nonpos hpos hbase (by linarith))
  rw [intervalIntegral.integral_const_mul] at hInt
  exact (le_div_iff₀ (avgDerivative_pos ht1 hd' ha0)).mpr hInt

theorem avgDerivative_log_ratio_bound {t d d' alpha : ℝ}
    (ht : 0 < t) (hd : 0 < d) (hdd : d ≤ d')
    (ha0 : 0 < alpha) (ha1 : alpha < 1) :
    (1-alpha)*d/(t+2*d) ≤
      Real.log (avgDerivative t d alpha / avgDerivative (t+d) d' alpha) := by
  have ht1 : 0 < t+d := by linarith
  have ht2 : 0 < t+2*d := by linarith
  have hc : 0 < (t+d)/(t+2*d) := div_pos ht1 ht2
  have hR : 0 < avgDerivative t d alpha / avgDerivative (t+d) d' alpha :=
    div_pos (avgDerivative_pos ht hd ha0) (avgDerivative_pos ht1 (hd.trans_le hdd) ha0)
  have hlog := (Real.log_le_log_iff (Real.rpow_pos_of_pos hc _) hR).2
    (avgDerivative_ratio_bound ht hd hdd ha0 ha1)
  rw [Real.log_rpow hc] at hlog
  have hlow : d/(t+2*d) ≤ Real.log ((t+2*d)/(t+d)) := by
    have h := Real.one_sub_inv_le_log_of_pos (div_pos ht2 ht1)
    have heq : 1-((t+2*d)/(t+d))⁻¹ = d/(t+2*d) := by
      field_simp
      ring
    rwa [heq] at h
  have hscaled := mul_le_mul_of_nonneg_left hlow (show 0 ≤ 1-alpha by linarith)
  have heq : (alpha-1)*Real.log ((t+d)/(t+2*d)) =
      (1-alpha)*Real.log ((t+2*d)/(t+d)) := by
    rw [Real.log_div ht1.ne' ht2.ne', Real.log_div ht2.ne' ht1.ne']
    ring
  rw [heq] at hlog
  calc
    (1-alpha)*d/(t+2*d) ≤ (1-alpha)*Real.log ((t+2*d)/(t+d)) := by
      simpa only [mul_div_assoc] using hscaled
    _ ≤ _ := hlog

theorem log_ordinate_ratio_bound {k : ℕ} (hk : 1 ≤ k) {p q H : ℝ}
    (hp : 0 < p) (hpq : p ≤ q) (hgap : q-p ≤ H) :
    -(k : ℝ)*H/p ≤ Real.log ((1+1/p)^k*A k q/A k p) := by
  have hq : 0 < q := hp.trans_le hpq
  have hAp := A_pos hk hp
  have hAq := A_pos hk hq
  have hbase : 1 ≤ (1+1/p)^k := one_le_pow₀ (by linarith [one_div_pos.mpr hp])
  have hR : 0 < (1+1/p)^k*A k q/A k p := by positivity
  have hcomp : (p/q)^k ≤ (1+1/p)^k*A k q/A k p := by
    calc
      (p/q)^k ≤ A k q/A k p := A_ratio_lower_bound hk hp hpq
      _ ≤ (1+1/p)^k * (A k q/A k p) :=
        le_mul_of_one_le_left (le_of_lt (div_pos hAq hAp)) hbase
      _ = _ := by ring
  have hlog := (Real.log_le_log_iff (pow_pos (div_pos hp hq) k) hR).2 hcomp
  rw [Real.log_pow, Real.log_div hp.ne' hq.ne'] at hlog
  have hgaplog := mul_le_mul_of_nonneg_left (log_prime_ratio_le hp hq hgap)
    (Nat.cast_nonneg k : (0 : ℝ) ≤ k)
  rw [Real.log_div hq.ne' hp.ne'] at hgaplog
  simp only [neg_mul, neg_div, mul_div_assoc] at *
  nlinarith

theorem log_log_ratio_bound {p q H : ℝ}
    (hp : 1 < p) (hpq : p ≤ q) (hgap : q-p ≤ H) :
    -H/(p*Real.log p) ≤ Real.log (Real.log p / Real.log q) := by
  have hp0 : 0 < p := by linarith
  have hq0 : 0 < q := hp0.trans_le hpq
  have hd : 0 < Real.log p := Real.log_pos hp
  have hd' : 0 < Real.log q := Real.log_pos (hp.trans_le hpq)
  have hlog := Real.log_le_sub_one_of_pos (div_pos hd' hd)
  have hgaplog := log_prime_ratio_le hp0 hq0 hgap
  rw [Real.log_div hq0.ne' hp0.ne'] at hgaplog
  have hdiv : Real.log q/Real.log p-1 ≤ H/(p*Real.log p) := by
    have h := (div_le_div_iff_of_pos_right hd).2 hgaplog
    convert h using 1 <;> field_simp
  have heq : Real.log (Real.log p/Real.log q) =
      -Real.log (Real.log q/Real.log p) := by
    rw [Real.log_div hd.ne' hd'.ne', Real.log_div hd'.ne' hd.ne']
    ring
  rw [heq]
  simpa only [neg_div] using neg_le_neg (hlog.trans hdiv)

theorem log_abscissa_ratio_bound {t p q H alpha : ℝ}
    (ht : 0 < t) (hp : 1 < p) (hpq : p ≤ q) (hgap : q-p ≤ H)
    (ha0 : 0 < alpha) (ha1 : alpha < 1) :
    (1-alpha)*Real.log p/(t+2*Real.log p) - H/(p*Real.log p) ≤
      Real.log (((t+Real.log p)^alpha-t^alpha) /
        ((t+Real.log p+Real.log q)^alpha-(t+Real.log p)^alpha)) := by
  have hd : 0 < Real.log p := Real.log_pos hp
  have hd' : 0 < Real.log q := Real.log_pos (hp.trans_le hpq)
  have hdd : Real.log p ≤ Real.log q :=
    (Real.log_le_log_iff (by linarith : 0 < p) (by linarith : 0 < q)).2 hpq
  have ht1 : 0 < t+Real.log p := by positivity
  rw [power_increment_integral ht hd ha0, power_increment_integral ht1 hd' ha0]
  have heq : (Real.log p*alpha*avgDerivative t (Real.log p) alpha) /
      (Real.log q*alpha*avgDerivative (t+Real.log p) (Real.log q) alpha) =
      (Real.log p/Real.log q) *
        (avgDerivative t (Real.log p) alpha/avgDerivative (t+Real.log p) (Real.log q) alpha) := by
    field_simp
  rw [heq, Real.log_mul (div_pos hd hd').ne'
    (div_pos (avgDerivative_pos ht hd ha0) (avgDerivative_pos ht1 hd' ha0)).ne']
  have h1 := avgDerivative_log_ratio_bound ht hd hdd ha0 ha1
  have h2 := log_log_ratio_bound hp hpq hgap
  simp only [neg_div] at h2
  linarith

theorem ordinate_increment_pos {n p k : ℕ} (hn : 0 < n) (hk : 1 ≤ k)
    (hp : Nat.Prime p) (hfresh : ¬ p ∣ n) : 0 < Y k (n*p) - Y k n := by
  have heq : Y k (n*p) - Y k n = rho n^k * A k (p : ℝ) := by
    rw [Y, Y, rho_mul_fresh_prime hp hfresh, mul_pow]
    unfold A
    ring
  rw [heq]
  exact mul_pos (pow_pos (rho_pos hn) _) (A_pos hk (by exact_mod_cast hp.pos))

theorem X_mul (alpha : ℝ) {n m : ℕ} (hn : 0 < n) (hm : 0 < m) :
    X alpha (n*m) = (Real.log (n : ℝ) + Real.log (m : ℝ))^alpha := by
  unfold X
  rw [Nat.cast_mul, Real.log_mul (by exact_mod_cast hn.ne') (by exact_mod_cast hm.ne')]

theorem slope_pos_fresh_prime {n p k : ℕ} {alpha : ℝ}
    (hn : 1 < n) (hk : 1 ≤ k) (hp : Nat.Prime p) (hpn : ¬ p ∣ n)
    (ha : 0 < alpha) : 0 < slope k alpha n (n*p) := by
  apply div_pos (ordinate_increment_pos (by omega) hk hp hpn)
  apply sub_pos.mpr (X_lt_of_lt hn ?_ ha)
  exact lt_mul_of_one_lt_right (by omega : 0 < n) hp.one_lt

/-- Manuscript (6), for the actual transformed arithmetic points. The proof
uses no CA hypothesis and no assumed slope inequality. -/
theorem local_slope_log_bound {n p q k : ℕ} {alpha H : ℝ}
    (hn : 1 < n) (hk : 1 ≤ k)
    (hp : Nat.Prime p) (hq : Nat.Prime q) (hpq : p < q)
    (hpn : ¬ p ∣ n) (hqn : ¬ q ∣ n)
    (hgap : (q : ℝ)-(p : ℝ) ≤ H) (ha0 : 0 < alpha) (ha1 : alpha < 1) :
    FixedLevelAudit.localSlopeLowerBound (Real.log (n : ℝ)) (p : ℝ) H alpha k ≤
      Real.log (slope k alpha (n*p) (n*p*q) / slope k alpha n (n*p)) := by
  have hn0 : 0 < n := by omega
  have ht : 0 < Real.log (n : ℝ) := Real.log_pos (by exact_mod_cast hn)
  have hp1 : (1 : ℝ) < p := by exact_mod_cast hp.one_lt
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq.pos
  have hpqR : (p : ℝ) ≤ q := by exact_mod_cast hpq.le
  have hd : 0 < Real.log (p : ℝ) := Real.log_pos hp1
  have hd' : 0 < Real.log (q : ℝ) := Real.log_pos (hp1.trans_le hpqR)
  have ht1 : 0 < Real.log (n : ℝ)+Real.log (p : ℝ) := by positivity
  have hqnp : ¬ q ∣ n*p := by
    intro h
    rcases hq.dvd_mul.mp h with h | h
    · exact hqn h
    · have := Nat.le_of_dvd hp.pos h
      omega
  have hyp := ordinate_increment_pos hn0 hk hp hpn
  have hyq := ordinate_increment_pos (Nat.mul_pos hn0 hp.pos) hk hq hqnp
  have hlog1 : Real.log ((n*p : ℕ) : ℝ) = Real.log (n : ℝ)+Real.log (p : ℝ) := by
    rw [Nat.cast_mul, Real.log_mul (by exact_mod_cast hn0.ne') (by exact_mod_cast hp.ne_zero)]
  have hXp : X alpha (n*p)-X alpha n =
      (Real.log (n : ℝ)+Real.log (p : ℝ))^alpha-(Real.log (n : ℝ))^alpha := by
    simp only [X, hlog1]
  have hXq : X alpha (n*p*q)-X alpha (n*p) =
      (Real.log (n : ℝ)+Real.log (p : ℝ)+Real.log (q : ℝ))^alpha-
        (Real.log (n : ℝ)+Real.log (p : ℝ))^alpha := by
    rw [X_mul alpha (Nat.mul_pos hn0 hp.pos) hq.pos]
    simp only [X, hlog1]
  have hxp : 0 < X alpha (n*p)-X alpha n := by
    rw [hXp]
    exact sub_pos.mpr (Real.rpow_lt_rpow ht.le (by linarith) ha0)
  have hxq : 0 < X alpha (n*p*q)-X alpha (n*p) := by
    rw [hXq]
    exact sub_pos.mpr (Real.rpow_lt_rpow ht1.le (by linarith) ha0)
  have heq : slope k alpha (n*p) (n*p*q) / slope k alpha n (n*p) =
      ((Y k (n*p*q)-Y k (n*p))/(Y k (n*p)-Y k n)) *
        ((X alpha (n*p)-X alpha n)/(X alpha (n*p*q)-X alpha (n*p))) := by
    unfold slope
    field_simp
  rw [heq, Real.log_mul (div_pos hyq hyp).ne' (div_pos hxp hxq).ne',
    ordinate_increment_ratio hn0 hk hp hq hpq hpn hqn, hXp, hXq]
  have hnum := log_ordinate_ratio_bound hk hp0 hpqR hgap
  have hden := log_abscissa_ratio_bound ht hp1 hpqR hgap ha0 ha1
  unfold FixedLevelAudit.localSlopeLowerBound
  simp only [neg_mul, neg_div, mul_div_assoc] at hnum hden ⊢
  linarith

theorem local_slope_strict_of_positive_bound {n p q k : ℕ} {alpha H : ℝ}
    (hn : 1 < n) (hk : 1 ≤ k)
    (hp : Nat.Prime p) (hq : Nat.Prime q) (hpq : p < q)
    (hpn : ¬ p ∣ n) (hqn : ¬ q ∣ n)
    (hgap : (q : ℝ)-(p : ℝ) ≤ H) (ha0 : 0 < alpha) (ha1 : alpha < 1)
    (hPositive : 0 < FixedLevelAudit.localSlopeLowerBound
      (Real.log (n : ℝ)) (p : ℝ) H alpha k) :
    slope k alpha n (n*p) < slope k alpha (n*p) (n*p*q) := by
  have hqnp : ¬ q ∣ n*p := by
    intro h
    rcases hq.dvd_mul.mp h with h | h
    · exact hqn h
    · have := Nat.le_of_dvd hp.pos h
      omega
  have hnp : 1 < n*p := lt_of_lt_of_le hn (Nat.le_mul_of_pos_right _ hp.pos)
  exact FixedLevelAudit.slope_strict_of_local_log_bound _ _ _ _ _ _ k
    (slope_pos_fresh_prime hn hk hp hpn ha0)
    (slope_pos_fresh_prime hnp hk hq hqnp ha0)
    (local_slope_log_bound hn hk hp hq hpq hpn hqn hgap ha0 ha1) hPositive

#print axioms rho_mul
#print axioms rho_prime
#print axioms rho_mul_fresh_prime
#print axioms A_pos
#print axioms ordinate_increment_ratio
#print axioms power_increment_monotone
#print axioms A_eq_increment_div
#print axioms A_ratio_lower_bound
#print axioms log_prime_ratio_le
#print axioms avgDerivative_continuous
#print axioms power_increment_integral
#print axioms avgDerivative_pos
#print axioms avgDerivative_ratio_bound
#print axioms avgDerivative_log_ratio_bound
#print axioms log_ordinate_ratio_bound
#print axioms log_log_ratio_bound
#print axioms log_abscissa_ratio_bound
#print axioms ordinate_increment_pos
#print axioms X_mul
#print axioms slope_pos_fresh_prime
#print axioms local_slope_log_bound
#print axioms local_slope_strict_of_positive_bound
end FixedLevelFaithful
