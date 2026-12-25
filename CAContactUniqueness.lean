module

public import CAFoundation

public section

/-! A direct strict-tangent proof of contact uniqueness. The sole reference
input in the final theorem is CA membership of the fixed integer 55440. -/
noncomputable section
open Filter Topology
namespace FixedLevelFaithful

theorem D_Y_unbounded {k : ℕ} (hk : 1 ≤ k) :
    ∀ R : ℝ, ∃ n : ℕ, D n ∧ R < Y k n := by
  intro R
  obtain ⟨n, hn, hRn⟩ := D_rho_unbounded (max R 1)
  have h1 : 1 ≤ rho n := (le_max_right _ _).trans hRn.le
  have hp : rho n ≤ rho n ^ k := le_self_pow₀ h1 (by omega)
  exact ⟨n, hn, ((le_max_left _ _).trans_lt hRn).trans_le hp⟩

theorem contact_parameter_pos {n k : ℕ} {alpha lam : ℝ} (hk : 1 ≤ k)
    (hlam : 0 ≤ lam)
    (hmax : ∀ m, D m → Y k m-lam*X alpha m ≤ Y k n-lam*X alpha n) : 0 < lam := by
  by_contra h
  have he : lam = 0 := by linarith
  obtain ⟨m, hm, hmn⟩ := D_Y_unbounded hk (Y k n)
  have := hmax m hm
  simp only [he, zero_mul, sub_zero] at this
  exact (not_le_of_gt hmn) this

theorem strict_rpow_tangent {x y alpha : ℝ} (hx : 0 < x) (hy : 0 < y)
    (hne : y ≠ x) (ha0 : 0 < alpha) (ha1 : alpha < 1) :
    y^alpha-x^alpha < alpha*x^(alpha-1)*(y-x) := by
  have hs : -1 ≤ y/x-1 := by have := div_pos hy hx; linarith
  have hsne : y/x-1 ≠ 0 := by
    intro h
    apply hne
    apply (div_eq_one_iff_eq hx.ne').mp
    linarith
  have h := rpow_one_add_lt_one_add_mul_self hs hsne ha0 ha1
  rw [show 1+(y/x-1) = y/x by ring, Real.div_rpow hy.le hx.le] at h
  have hmul := mul_lt_mul_of_pos_right h (Real.rpow_pos_of_pos hx alpha)
  rw [div_mul_cancel₀ _ (Real.rpow_pos_of_pos hx alpha).ne'] at hmul
  calc
    y^alpha-x^alpha < (1+alpha*(y/x-1))*x^alpha-x^alpha := sub_lt_sub_right hmul _
    _ = alpha*x^(alpha-1)*(y-x) := by
      rw [Real.rpow_sub hx, Real.rpow_one]
      field_simp
      ring

theorem pow_log_tangent {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (k : ℕ) :
    (k : ℝ)*a^k*(Real.log b-Real.log a) ≤ b^k-a^k := by
  have h := Real.log_le_sub_one_of_pos (div_pos (pow_pos hb k) (pow_pos ha k))
  rw [Real.log_div (pow_pos hb k).ne' (pow_pos ha k).ne', Real.log_pow,
    Real.log_pow] at h
  have hm := mul_le_mul_of_nonneg_right h (pow_pos ha k).le
  have he : (b^k/a^k-1)*a^k = b^k-a^k := by
    field_simp
  rw [he] at hm
  nlinarith

/-- Strict optimality on D, at an explicitly computed positive classical parameter. -/
theorem contact_strict_log_on_D {n k : ℕ} {alpha : ℝ} (hk : 1 ≤ k)
    (ha0 : 0 < alpha) (ha1 : alpha < 1) (hc : Contact k alpha n) :
    ∃ eps : ℝ, 0 < eps ∧ ∀ m, D m → m ≠ n →
      Real.log (rho m)-eps*Real.log m < Real.log (rho n)-eps*Real.log n := by
  obtain ⟨hne, hnD, lam, hlam, hmax⟩ := hc
  have hn0 : 0 < n := hnD.1.choose_spec.1
  have ht : 0 < Real.log (n : ℝ) := Real.log_pos (by exact_mod_cast
    (show 1 < n by have := hnD.2; omega))
  have hlam0 := contact_parameter_pos hk hlam hmax
  let c := (k : ℝ)*rho n^k
  have hc0 : 0 < c := mul_pos (by exact_mod_cast (show 0 < k by omega)) (pow_pos (rho_pos hn0) k)
  let d := lam*alpha*(Real.log (n : ℝ))^(alpha-1)
  have hd0 : 0 < d := mul_pos (mul_pos hlam0 ha0) (Real.rpow_pos_of_pos ht _)
  refine ⟨d/c, div_pos hd0 hc0, ?_⟩
  intro m hmD hmn
  have hm0 : 0 < m := hmD.1.choose_spec.1
  have hu : 0 < Real.log (m : ℝ) := Real.log_pos (by exact_mod_cast
    (show 1 < m by have := hmD.2; omega))
  have hlogs : Real.log (m : ℝ) ≠ Real.log (n : ℝ) := by
    intro he
    have := Real.log_injOn_pos (show (0 : ℝ) < m by exact_mod_cast hm0)
      (show (0 : ℝ) < n by exact_mod_cast hn0) he
    exact hmn (by exact_mod_cast this)
  have htan := strict_rpow_tangent ht hu hlogs ha0 ha1
  have hlog := pow_log_tangent (rho_pos hn0) (rho_pos hm0) k
  have hm := hmax m hmD
  change rho m^k-lam*(Real.log (m : ℝ))^alpha ≤
    rho n^k-lam*(Real.log (n : ℝ))^alpha at hm
  have hstrict : c*(Real.log (rho m)-Real.log (rho n)) <
      d*(Real.log (m : ℝ)-Real.log (n : ℝ)) := by
    have hlt := mul_lt_mul_of_pos_left htan hlam0
    dsimp [c, d]
    nlinarith
  have hdiv : Real.log (rho m)-Real.log (rho n) <
      d*(Real.log (m : ℝ)-Real.log (n : ℝ))/c :=
    (lt_div_iff₀ hc0).mpr (by nlinarith [hstrict])
  have hid : d*(Real.log (m : ℝ)-Real.log (n : ℝ))/c =
      (d/c)*Real.log (m : ℝ)-(d/c)*Real.log (n : ℝ) := by ring
  rw [hid] at hdiv
  linarith

theorem uniqueCAMax_of_strict_on_D {n : ℕ} {eps : ℝ} (hnD : D n)
    (hne : n ≠ 55440) (heps : 0 < eps) (hReference : CA 55440)
    (hstrict : ∀ m, D m → m ≠ n →
      Real.log (rho m)-eps*Real.log m < Real.log (rho n)-eps*Real.log n) :
    UniqueCAMax eps n := by
  have hn0 : 0 < n := hnD.1.choose_spec.1
  obtain ⟨theta, href⟩ := hReference
  have hrefD : D 55440 := ⟨⟨theta, href⟩, le_rfl⟩
  have htail := hstrict 55440 hrefD hne.symm
  have htheta := global_log_optimality href hn0
  norm_num only [Nat.cast_ofNat] at htail htheta
  have hlog : Real.log (55440 : ℝ) < Real.log (n : ℝ) :=
    Real.log_lt_log (by norm_num) (by exact_mod_cast (show 55440 < n by
      have := hnD.2; omega))
  have hepsTheta : eps < theta := by
    by_contra h
    have hprod := mul_nonneg (sub_nonneg.mpr (le_of_not_gt h)) (sub_pos.mpr hlog).le
    nlinarith
  have hall : ∀ m, 0 < m → CA m → m ≠ n →
      Real.log (rho m)-eps*Real.log m < Real.log (rho n)-eps*Real.log n := by
    intro m hm hmCA hmn
    by_cases hmref : 55440 ≤ m
    · exact hstrict m ⟨hmCA, hmref⟩ hmn
    · have hmref' : m < 55440 := by omega
      have hmlog : Real.log (m : ℝ) < Real.log (55440 : ℝ) :=
        Real.log_lt_log (by exact_mod_cast hm) (by exact_mod_cast hmref')
      have hmtheta := global_log_optimality href hm
      norm_num only [Nat.cast_ofNat] at hmtheta
      have hprod := mul_pos (sub_pos.mpr hepsTheta) (sub_pos.mpr hmlog)
      nlinarith
  obtain ⟨N, hN⟩ := exists_globalCAMax heps
  have hNn : N = n := by
    by_contra hneN
    have hs := hall N hN.1 ⟨eps, hN⟩ hneN
    have hopt := global_log_optimality hN hn0
    linarith
  subst N
  refine ⟨hN, ?_⟩
  intro m hm heq
  by_contra hmn
  have hmGlobal : GlobalCAMax eps m := ⟨hm, heps, fun u hu => by
    rw [heq]
    exact hN.2.2 u hu⟩
  have hs := hall m hm ⟨eps, hmGlobal⟩ hmn
  have heqlog := congrArg Real.log heq
  rw [log_caObjective hm, log_caObjective hn0] at heqlog
  linarith

/-- No manuscript uniqueness result is assumed. The reference membership
is an explicit arithmetic dependency awaiting the optimizer characterization. -/
theorem contact_unique_of_reference {n k : ℕ} {alpha : ℝ} (hk : 1 ≤ k)
    (ha0 : 0 < alpha) (ha1 : alpha < 1) (hReference : CA 55440)
    (hc : Contact k alpha n) : ∃ eps : ℝ, UniqueCAMax eps n := by
  obtain ⟨eps, heps, hs⟩ := contact_strict_log_on_D hk ha0 ha1 hc
  exact ⟨eps, uniqueCAMax_of_strict_on_D hc.2.1 hc.1 heps hReference hs⟩

end FixedLevelFaithful
