module

public import CAHigherSparsity
public import MaynardRequired

public section

/-! Quantitative deletion of spoiled windows. The sole analytic input in the
clean-window theorem is the exact explicit Maynard specialization. -/
noncomputable section
open scoped BigOperators
open Filter Topology
namespace FixedLevelFaithful

theorem firstCritical_antitone {x y : ℝ} (hx : 1 < x) (hxy : x ≤ y) :
    firstCritical y ≤ firstCritical x := by
  rcases eq_or_lt_of_le hxy with rfl | hlt
  · rfl
  · exact (firstCritical_strictAnti hx hlt).le

@[expose] def criticalWindowStarts (T H : ℕ) (qa : ℕ × ℕ) : Finset ℕ :=
  (Finset.Icc T (2*T)).filter (fun v =>
    firstCritical ((v+H : ℕ) : ℝ) ≤ criticalValue qa.1 qa.2 ∧ criticalValue qa.1 qa.2 ≤ firstCritical v)

@[expose] def spoiledStarts (T H : ℕ) : Finset ℕ := by
  classical
  exact (Finset.Icc T (2*T)).filter (fun v => ∃ q a : ℕ,
    Nat.Prime q ∧ 2 ≤ a ∧ firstCritical ((v+H : ℕ) : ℝ) ≤ criticalValue q a ∧ criticalValue q a ≤ firstCritical v)

theorem criticalWindowStarts_card_le {T H : ℕ} (hT : 2 ≤ T) (qa : ℕ × ℕ) :
    (criticalWindowStarts T H qa).card ≤ H+1 := by
  classical
  let S := criticalWindowStarts T H qa
  by_cases hS : S.Nonempty
  · let v0 := S.min' hS
    have hv0 : v0 ∈ S := S.min'_mem hS
    have hv0T : T ≤ v0 := (Finset.mem_Icc.mp (Finset.mem_filter.mp hv0).1).1
    have hv0crit := (Finset.mem_filter.mp hv0).2
    have hsub : S ⊆ Finset.Icc v0 (v0+H) := by
      intro v hv
      have hvmin : v0 ≤ v := S.min'_le v hv
      have hvcrit := (Finset.mem_filter.mp hv).2
      refine Finset.mem_Icc.mpr ⟨hvmin, ?_⟩
      by_contra h
      have hgt : v0+H < v := lt_of_not_ge h
      have hF := firstCritical_strictAnti
        (show (1 : ℝ) < (v0+H : ℕ) by exact_mod_cast (show 1 < v0+H by omega))
        (show (v0+H : ℕ) < (v : ℝ) by exact_mod_cast hgt)
      linarith
    have hcard := Finset.card_le_card hsub
    have he : v0+H+1-v0 = H+1 := by omega
    simpa only [Nat.card_Icc, he] using hcard
  · have he : S = ∅ := Finset.not_nonempty_iff_eq_empty.mp hS
    simp only [← show S = criticalWindowStarts T H qa from rfl, he, Finset.card_empty]
    omega

theorem spoiledStarts_card_le {T H : ℕ} (hT : 2 ≤ T) (hH : H ≤ T) :
    (spoiledStarts T H).card ≤ (higherCriticalPairs (3*(T : ℝ))).card*(H+1) := by
  classical
  have hsub : spoiledStarts T H ⊆ (higherCriticalPairs (3*(T : ℝ))).biUnion (criticalWindowStarts T H) := by
    intro v hv
    obtain ⟨hvT, q, a, hq, ha, hlow, hhigh⟩ := Finset.mem_filter.mp hv
    obtain ⟨hTv, hv2T⟩ := Finset.mem_Icc.mp hvT
    have hval : (v+H : ℕ) ≤ 3*(T : ℝ) := by exact_mod_cast (show v+H ≤ 3*T by omega)
    have hF := firstCritical_antitone
      (show (1 : ℝ) < (v+H : ℕ) by exact_mod_cast (show 1 < v+H by omega)) hval
    have hqa : (q,a) ∈ higherCriticalPairs (3*(T : ℝ)) :=
      (mem_higherCriticalPairs_iff (by exact_mod_cast (show 2 ≤ 3*T by omega)) q a).mpr
        ⟨hq, ha, hF.trans hlow⟩
    exact Finset.mem_biUnion.mpr ⟨(q,a), hqa, Finset.mem_filter.mpr ⟨hvT, hlow, hhigh⟩⟩
  exact (Finset.card_le_card hsub).trans
    (Finset.card_biUnion_le_card_mul _ _ (H+1) (fun qa _ => criticalWindowStarts_card_le hT qa))

theorem spoiledStarts_quantitative_sparsity (H K : ℕ) :
    Tendsto (fun T : ℕ => ((spoiledStarts T H).card : ℝ)*(Real.log (T : ℝ))^K/(T : ℝ))
      atTop (𝓝 0) := by
  have harg : Tendsto (fun T : ℕ => 3*(T : ℝ)) atTop atTop :=
    Tendsto.const_mul_atTop (by norm_num) tendsto_natCast_atTop_atTop
  have hlim := ((higherCriticalPairs_quantitative_sparsity K).comp harg).const_mul (3*((H : ℝ)+1))
  simp only [mul_zero, Function.comp_def] at hlim
  apply squeeze_zero' _ _ hlim
  · filter_upwards [eventually_ge_atTop 2] with T hT
    have hlog : 0 ≤ Real.log (T : ℝ) := Real.log_nonneg (by exact_mod_cast (show 1 ≤ T by omega))
    positivity
  · filter_upwards [eventually_ge_atTop 2, eventually_ge_atTop H] with T hT hH
    have hT0 : (0 : ℝ) < T := by exact_mod_cast (show 0 < T by omega)
    have hcard : ((spoiledStarts T H).card : ℝ) ≤
        ((higherCriticalPairs (3*(T : ℝ))).card : ℝ)*(H+1 : ℕ) := by
      exact_mod_cast spoiledStarts_card_le hT hH
    have hlog : 0 ≤ Real.log (T : ℝ) := Real.log_nonneg (by exact_mod_cast (show 1 ≤ T by omega))
    have hlogs : Real.log (T : ℝ) ≤ Real.log (3*(T : ℝ)) := Real.log_le_log hT0 (by linarith)
    have hpow := pow_le_pow_left₀ hlog hlogs K
    have hmul := mul_le_mul hcard hpow (pow_nonneg hlog K) (by positivity)
    have hh := div_le_div_of_nonneg_right hmul hT0.le
    convert hh using 1; push_cast; field_simp

@[expose] def primeWindow (v H : ℕ) : Finset ℕ := (Finset.Icc v (v+H)).filter Nat.Prime

@[expose] def CleanWindow (v H : ℕ) : Prop :=
  2 ≤ v ∧ ∀ q a : ℕ, Nat.Prime q → 2 ≤ a →
    ¬ (firstCritical ((v+H : ℕ) : ℝ) ≤ criticalValue q a ∧ criticalValue q a ≤ firstCritical v)

@[expose] def CofinalCleanPrimeWindows : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∃ H : ℕ, ∀ P : ℕ, ∃ v : ℕ,
    P ≤ v ∧ m ≤ (primeWindow v H).card ∧ CleanWindow v H

theorem factorial_shifts_admissible (K : ℕ) :
    AdmissiblePositiveShifts (fun i : Fin K => (i.val+1)*K.factorial) := by
  classical
  refine ⟨?_, (fun i => mul_pos (by omega) (Nat.factorial_pos K)), ?_⟩
  · intro i j hij
    have hfac : K.factorial ≠ 0 := (Nat.factorial_pos K).ne'
    have heq := (mul_left_inj' hfac).mp hij
    exact Fin.ext (by omega)
  · intro p hp
    by_cases hpK : p ≤ K
    · refine ⟨1, ?_⟩
      intro i hdiv
      have hfac : p ∣ K.factorial := Nat.dvd_factorial hp.pos hpK
      have hhi : p ∣ (i.val+1)*K.factorial := dvd_mul_of_dvd_right hfac _
      have hone : p ∣ 1 := by simpa using Nat.dvd_sub hdiv hhi
      exact hp.not_dvd_one hone
    · have hpK' : K < p := by omega
      haveI : NeZero p := ⟨hp.ne_zero⟩
      let S : Finset (ZMod p) := Finset.univ.image (fun i : Fin K => -(((i.val+1)*K.factorial : ℕ) : ZMod p))
      have hcard : S.card < (Finset.univ : Finset (ZMod p)).card := by
        have hle := Finset.card_image_le (s := (Finset.univ : Finset (Fin K)))
          (f := fun i => -(((i.val+1)*K.factorial : ℕ) : ZMod p))
        simpa [S] using lt_of_le_of_lt hle (by simpa using hpK')
      obtain ⟨a, _, ha⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
      refine ⟨a.val, ?_⟩
      intro i hdiv
      have hzero : ((a.val+(i.val+1)*K.factorial : ℕ) : ZMod p) = 0 :=
        (ZMod.natCast_eq_zero_iff _ _).mpr hdiv
      have he : a = -(((i.val+1)*K.factorial : ℕ) : ZMod p) := by
        rw [Nat.cast_add, ZMod.natCast_zmod_val] at hzero
        exact eq_neg_of_add_eq_zero_left hzero
      apply ha
      exact Finset.mem_image.mpr ⟨i, Finset.mem_univ _, he.symm⟩

theorem clean_prime_windows_of_maynard (hMaynard : QuantitativeMaynardRequired) :
    CofinalCleanPrimeWindows := by
  classical
  intro m hm
  obtain ⟨K, hKm, hMay⟩ := hMaynard m hm
  let h : Fin K → ℕ := fun i => (i.val+1)*K.factorial
  have hadm : AdmissiblePositiveShifts h := factorial_shifts_admissible K
  obtain ⟨c, hc, T0, hT0, hcount⟩ := hMay h hadm
  let H := K*K.factorial
  have hhi : ∀ i : Fin K, h i ≤ H := by
    intro i
    exact Nat.mul_le_mul_right K.factorial (by have := i.isLt; omega)
  refine ⟨H, ?_⟩
  intro P
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((spoiledStarts_quantitative_sparsity H K).eventually (gt_mem_nhds hc))
  let T := max N (max T0 (max P (max H 2)))
  have hTN : N ≤ T := le_max_left _ _
  have hTT0 : T0 ≤ T := (le_max_left _ _).trans (le_max_right _ _)
  have hTP : P ≤ T := (le_max_left _ _).trans ((le_max_right _ _).trans (le_max_right _ _))
  have hTH : H ≤ T := by dsimp [T]; omega
  have hT2 : 2 ≤ T := by dsimp [T]; omega
  have hT0R : (0 : ℝ) < T := by exact_mod_cast (show 0 < T by omega)
  have hlog : 0 < Real.log (T : ℝ) := Real.log_pos (by exact_mod_cast (show 1 < T by omega))
  have hsmall := (div_lt_iff₀ hT0R).mp (hN T hTN)
  have hbad : ((spoiledStarts T H).card : ℝ) < c*(T : ℝ)/(Real.log (T : ℝ))^K :=
    (lt_div_iff₀ (pow_pos hlog K)).mpr hsmall
  have hlt : (spoiledStarts T H).card < (clusterStarts h m T).card := by
    exact_mod_cast hbad.trans_le (hcount T hTT0)
  obtain ⟨v, hv, hvclean⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  obtain ⟨hvIcc, hvcount⟩ := Finset.mem_filter.mp hv
  obtain ⟨hTv, hv2T⟩ := Finset.mem_Icc.mp hvIcc
  have hprimecard : ((Finset.univ.filter (fun i : Fin K => Nat.Prime (v+h i))).card) ≤
      (primeWindow v H).card := by
    apply Finset.card_le_card_of_injOn (fun i : Fin K => v+h i)
    · intro i hi
      have hiprime := (Finset.mem_filter.mp hi).2
      change v+h i ∈ primeWindow v H
      exact Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr
        ⟨Nat.le_add_right v _, Nat.add_le_add_left (hhi i) v⟩, hiprime⟩
    · intro i _ j _ hij
      exact hadm.1 (Nat.add_left_cancel hij)
  refine ⟨v, hTP.trans hTv, hvcount.trans hprimecard, (by omega), ?_⟩
  intro q a hq ha hbadpair
  apply hvclean
  exact Finset.mem_filter.mpr ⟨hvIcc, q, a, hq, ha, hbadpair.1, hbadpair.2⟩

end FixedLevelFaithful
