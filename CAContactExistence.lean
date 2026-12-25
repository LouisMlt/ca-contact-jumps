module

public import CAContactUniqueness

public section

/-! Actual contact existence and enumeration from the explicit sublinear-growth
dependency. That analytic dependency is not asserted as an axiom or proved here. -/
noncomputable section
open scoped BigOperators
open Filter Topology
namespace FixedLevelFaithful

@[expose] def SublinearContactGrowth (k : ℕ) (alpha : ℝ) : Prop :=
  Tendsto (fun n : ℕ => Y k n / X alpha n) atTop (𝓝 0)

theorem X_tendsto_atTop {alpha : ℝ} (ha : 0 < alpha) :
    Tendsto (X alpha) atTop atTop :=
  (tendsto_rpow_atTop ha).comp (Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop)

theorem X_pos_on_D {alpha : ℝ} {n : ℕ} (hn : D n) : 0 < X alpha n := by
  apply Real.rpow_pos_of_pos
  apply Real.log_pos
  exact_mod_cast (show 1 < n by have := hn.2; omega)

theorem contact_objective_tendsto_atBot {k : ℕ} {alpha lam : ℝ}
    (ha : 0 < alpha) (hgrowth : SublinearContactGrowth k alpha) (hlam : 0 < lam) :
    Tendsto (fun n : ℕ => Y k n-lam*X alpha n) atTop atBot := by
  apply tendsto_atBot.mpr
  intro R
  have hratio := hgrowth.eventually (gt_mem_nhds (by linarith : (0 : ℝ) < lam/2))
  have hx := (X_tendsto_atTop ha).eventually (eventually_ge_atTop (-2*R/lam))
  filter_upwards [hratio, hx, eventually_ge_atTop 2] with n hnratio hnX hn
  have hxpos : 0 < X alpha n := Real.rpow_pos_of_pos
    (Real.log_pos (by exact_mod_cast (show 1 < n by omega))) _
  have hy := (div_lt_iff₀ hxpos).mp hnratio
  have hbound := (div_le_iff₀ hlam).mp hnX
  nlinarith

theorem exists_max_on_nat_of_tendsto_atBot (Allowed : ℕ → Prop) (f : ℕ → ℝ)
    (hAllowed : ∃ a, Allowed a) (hf : Tendsto f atTop atBot) :
    ∃ n, Allowed n ∧ ∀ m, Allowed m → f m ≤ f n := by
  classical
  obtain ⟨a, ha⟩ := hAllowed
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hf.eventually (eventually_le_atBot (f a)))
  let S := (Finset.range (max N (a+1))).filter Allowed
  have haS : a ∈ S := by simp only [S, Finset.mem_filter, Finset.mem_range]; exact ⟨by omega, ha⟩
  obtain ⟨n, hn, hmax⟩ := S.exists_max_image f ⟨a, haS⟩
  refine ⟨n, (Finset.mem_filter.mp hn).2, ?_⟩
  intro m hm
  by_cases hmN : m < max N (a+1)
  · exact hmax m (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hmN, hm⟩)
  · exact (hN m (by omega)).trans (hmax a haS)

theorem exists_contact_support_max {k : ℕ} {alpha lam : ℝ} (ha : 0 < alpha)
    (hgrowth : SublinearContactGrowth k alpha) (hlam : 0 < lam) :
    ∃ n, D n ∧ ∀ m, D m → Y k m-lam*X alpha m ≤ Y k n-lam*X alpha n := by
  obtain ⟨a, haD, _⟩ := D_rho_unbounded 0
  exact exists_max_on_nat_of_tendsto_atBot D _ ⟨a, haD⟩
    (contact_objective_tendsto_atBot ha hgrowth hlam)

theorem contacts_cofinal_of_sublinear {k : ℕ} {alpha : ℝ} (hk : 1 ≤ k)
    (ha : 0 < alpha) (hgrowth : SublinearContactGrowth k alpha) :
    ∀ A : ℕ, ∃ n, A < n ∧ Contact k alpha n := by
  intro A
  let C := ∑ u ∈ Finset.range (max A 55440+1), max 0 (Y k u)
  have hC : ∀ u, u ≤ max A 55440 → Y k u ≤ C := by
    intro u hu
    apply (le_max_right 0 (Y k u)).trans
    exact Finset.single_le_sum (fun v _ => le_max_left 0 (Y k v))
      (Finset.mem_range.mpr (by omega))
  obtain ⟨m, hmD, hYm⟩ := D_Y_unbounded hk C
  let lam := (Y k m-C)/(2*X alpha m)
  have hlam : 0 < lam := div_pos (sub_pos.mpr hYm) (mul_pos (by norm_num) (X_pos_on_D hmD))
  obtain ⟨n, hnD, hmax⟩ := exists_contact_support_max ha hgrowth hlam
  have hlarge : max A 55440 < n := by
    by_contra h
    have hnC := hC n (le_of_not_gt h)
    have hm := hmax m hmD
    have hnX := mul_pos hlam (X_pos_on_D (alpha := alpha) hnD)
    have hlamX : lam*X alpha m = (Y k m-C)/2 := by
      dsimp [lam]
      field_simp [(X_pos_on_D (alpha := alpha) hmD).ne']
    rw [hlamX] at hm
    linarith
  exact ⟨n, lt_of_le_of_lt (le_max_left _ _) hlarge,
    ⟨by have := le_max_right A 55440; omega, hnD, lam, hlam.le, hmax⟩⟩

theorem contactEnumeration_of_sublinear {k : ℕ} {alpha : ℝ} (hk : 1 ≤ k)
    (ha : 0 < alpha) (hgrowth : SublinearContactGrowth k alpha) :
    ∃ b : ℕ → ℕ, ContactEnumeration k alpha b := by
  classical
  have hinf : (Set.ofPred (Contact k alpha)).Infinite := by
    by_contra h
    have hfin : (Set.ofPred (Contact k alpha)).Finite := Set.not_infinite.mp h
    obtain ⟨A, hA⟩ := hfin.bddAbove
    obtain ⟨n, hAn, hn⟩ := contacts_cofinal_of_sublinear hk ha hgrowth A
    exact (not_le_of_gt hAn) (hA hn)
  refine ⟨Nat.nth (Contact k alpha), Nat.nth_strictMono hinf, ?_⟩
  intro n
  exact (Set.ext_iff.mp (Nat.range_nth_of_infinite hinf) n).symm

end FixedLevelFaithful
