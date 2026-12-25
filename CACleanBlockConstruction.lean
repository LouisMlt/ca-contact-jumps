module

public import CACriticalGapBridge

public section

/-! Actual all-ties CA blocks from clean prime windows, with no block, size,
contact, or transition hypotheses added to the final Maynard implication. -/
noncomputable section
namespace FixedLevelFaithful

theorem cofinal_clean_blocks_of_windows (hWindows : CofinalCleanPrimeWindows) :
    CofinalCleanBlocks := by
  classical
  intro M
  obtain ⟨H, hW⟩ := hWindows (max M 2) (le_max_right _ _)
  refine ⟨(H : ℝ), by positivity, ?_⟩
  intro P A
  obtain ⟨ell, hell, hellprime⟩ := Nat.exists_infinite_primes (max A 55440)
  obtain ⟨v, hvlarge, hcard, hclean⟩ := hW (max P (ell+1))
  let S := primeWindow v H
  let r := S.card
  have hr : 2 ≤ r := (le_max_right M 2).trans hcard
  have hr0 : 0 < r := by omega
  let label : Fin r → ℕ := S.orderEmbOfFin rfl
  have hinc : StrictMono label := (S.orderEmbOfFin rfl).strictMono
  have hmem : ∀ i : Fin r, label i ∈ primeWindow v H := fun i => S.orderEmbOfFin_mem rfl i
  have hprime : ∀ i : Fin r, Nat.Prime (label i) := fun i => (Finset.mem_filter.mp (hmem i)).2
  have hbounds : ∀ i : Fin r, v ≤ label i ∧ label i ≤ v+H :=
    fun i => Finset.mem_Icc.mp (Finset.mem_filter.mp (hmem i)).1
  have hcover : ∀ q ∈ S, ∃ i : Fin r, label i = q := by
    intro q hq
    have hqRange : q ∈ Set.range (S.orderEmbOfFin rfl) := by
      rw [S.range_orderEmbOfFin rfl]
      exact hq
    exact hqRange
  let tr : (i : Fin r) → SimpleFirstTransition (label i) (criticalValue (label i) 1) :=
    fun i => Classical.choice (simple_first_transition_in_clean_window hclean (hmem i))
  have hleft : ∀ i : Fin r, GlobalCAMax (criticalValue (label i) 1) (tr i).left :=
    fun i => ((tr i).at_event _).mpr (Or.inl rfl)
  have hright : ∀ i : Fin r, GlobalCAMax (criticalValue (label i) 1) ((tr i).left*label i) :=
    fun i => ((tr i).at_event _).mpr (Or.inr rfl)
  have hjoin : ∀ i : ℕ, ∀ hi : i+2 ≤ r,
      (tr ⟨i, by omega⟩).left*label ⟨i, by omega⟩ = (tr ⟨i+1, by omega⟩).left := by
    intro i hi
    let ip : Fin r := ⟨i, by omega⟩
    let iq : Fin r := ⟨i+1, by omega⟩
    have hpq : label ip < label iq := hinc (by simp [ip, iq])
    apply simple_transitions_join (hprime ip) (hprime iq) hpq (tr ip) (tr iq)
    apply critical_free_between_window_primes hclean (hmem ip) (hmem iq) hpq
    intro t ht hpt htq
    have htS : t ∈ S := Finset.mem_filter.mpr
      ⟨Finset.mem_Icc.mpr ⟨(hbounds ip).1.trans hpt.le, htq.le.trans (hbounds iq).2⟩, ht⟩
    obtain ⟨j, hj⟩ := hcover t htS
    have hij : ip < j := hinc.lt_iff_lt.mp (by rw [hj]; exact hpt)
    have hji : j < iq := hinc.lt_iff_lt.mp (by rw [hj]; exact htq)
    change i < j.val at hij
    change j.val < i+1 at hji
    omega
  let izero : Fin r := ⟨0, hr0⟩
  let ilast : Fin r := ⟨r-1, by omega⟩
  let state : ℕ → ℕ := fun i => if hi : i < r then (tr ⟨i, hi⟩).left else (tr ilast).left*label ilast
  have hstate : ∀ i : Fin r, state i.val = (tr i).left := by
    intro i
    simp only [state, dite_eq_left i.isLt]
  have hstateLast : state r = (tr ilast).left*label ilast := by simp only [state, lt_self_iff_false, dite_false]
  have hstep : ∀ i : Fin r, state (i.val+1) = state i.val*label i := by
    intro i
    by_cases hi : i.val+1 < r
    · rw [hstate ⟨i.val+1, hi⟩, hstate i]
      exact (hjoin i.val (by omega)).symm
    · have hiLast : i = ilast := Fin.ext (by dsimp [ilast]; omega)
      subst i
      have he : ilast.val+1 = r := by dsimp [ilast]; omega
      rw [he, hstateLast, hstate ilast]
  have hstepLt : ∀ i : ℕ, i < r → state i < state (i+1) := by
    intro i hi
    let ii : Fin r := ⟨i, hi⟩
    rw [hstep ii, hstate ii]
    simpa only [mul_one] using mul_lt_mul_of_pos_left (hprime ii).one_lt (tr ii).left_pos
  have hmono : ∀ j : ℕ, j ≤ r → ∀ i : ℕ, i < j → state i < state j := by
    intro j
    induction j with
    | zero => intro _ i hi; omega
    | succ j ih =>
      intro hj i hij
      have hlast := hstepLt j (by omega)
      by_cases hlt : i < j
      · exact (ih (by omega) i hlt).trans hlast
      · have he : i = j := by omega
        simpa only [he] using hlast
  have hIncreasing : StrictMonoOn state (Set.Iic r) := by
    intro i hi j hj hij
    exact hmono j hj i hij
  have hlabel0 : ell < label izero := by
    have hvell := (le_max_right P (ell+1)).trans hvlarge
    have hbound := (hbounds izero).1
    omega
  have hellDvd : ell ∣ (tr izero).left := by
    by_contra hfresh
    have he : ((tr izero).left).factorization ell = 0 := Nat.factorization_eq_zero_of_not_dvd hfresh
    have hb := (globalCAMax_iff_exponent_boundaries (tr izero).left_pos
      (hleft izero).2.1).mp (hleft izero) ell hellprime
    have hcrit : criticalValue ell 1 ≤ criticalValue (label izero) 1 := by simpa only [he, zero_add] using hb.1
    exact (not_le_of_gt (critical_first_strictAnti hellprime (hprime izero) hlabel0)) hcrit
  have hstart : max A 55440 ≤ state 0 := by
    rw [hstate izero]
    exact hell.trans (Nat.le_of_dvd (tr izero).left_pos hellDvd)
  have hfresh : ∀ i : Fin r, ¬ label i ∣ state 0 := by
    intro i hdiv
    rw [hstate izero] at hdiv
    by_cases hi : i = izero
    · subst i
      exact (tr izero).fresh hdiv
    · have hizi : izero < i := by
        have hne : i.val ≠ 0 := by intro he; apply hi; exact Fin.ext he
        change 0 < i.val
        omega
      have hpq := hinc hizi
      have he : 1 ≤ ((tr izero).left).factorization (label i) :=
        (hprime i).factorization_pos_of_dvd (tr izero).left_pos.ne' hdiv
      have hb := (globalCAMax_iff_exponent_boundaries (tr izero).left_pos
        (hleft izero).2.1).mp (hleft izero) (label i) (hprime i)
      have hleft' : criticalValue (label izero) 1 ≤ criticalValue (label i) (((tr izero).left).factorization (label i)) :=
        hb.2.resolve_left (by omega)
      have hanti := criticalValue_antitone_exponent (hprime i) (by omega) he
      have hstrict := critical_first_strictAnti (hprime izero) (hprime i) hpq
      linarith
  have hAllowed : ∀ i : ℕ, i ≤ r → D (state i) := by
    intro i hi
    have hCA : CA (state i) := by
      by_cases hir : i < r
      · rw [hstate ⟨i, hir⟩]
        exact ⟨_, hleft ⟨i, hir⟩⟩
      · have hieq : i = r := by omega
        rw [hieq, hstateLast]
        exact ⟨_, hright ilast⟩
    refine ⟨hCA, ?_⟩
    have h0i : state 0 ≤ state i := by
      by_cases hi0 : i = 0
      · simp [hi0]
      · exact (hmono i hi 0 (by omega)).le
    exact (le_max_right A 55440).trans (hstart.trans h0i)
  have hconsecutive : ∀ i : ℕ, i < r → ∀ n : ℕ, CA n → ¬ (state i < n ∧ n < state (i+1)) := by
    intro i hi n hn
    let ii : Fin r := ⟨i, hi⟩
    rw [hstep ii, hstate ii]
    exact (tr ii).consecutive n hn
  have hchain : ∀ j : ℕ, j ≤ r → ∀ n : ℕ, CA n → state 0 < n → n < state j →
      ∃ i : ℕ, 0 < i ∧ i < j ∧ state i = n := by
    intro j
    induction j with
    | zero => intro _ n _ h0 hn; omega
    | succ j ih =>
      intro hj n hn h0n hnj
      by_cases hprev : n < state j
      · obtain ⟨i, hi, hij, he⟩ := ih (by omega) n hn h0n hprev
        exact ⟨i, hi, by omega, he⟩
      · have hle : state j ≤ n := le_of_not_gt hprev
        rcases eq_or_lt_of_le hle with he | hlt
        · refine ⟨j, ?_, by omega, he⟩
          by_contra h
          have hj0 : j = 0 := by omega
          subst j
          omega
        · exact False.elim (hconsecutive j (by omega) n hn ⟨hlt, hnj⟩)
  let B : CleanPrimeBlock D := {
    r := r, rpos := hr0, state := state, label := label, prime := hprime,
    distinct := hinc.injective, step := hstep, fresh := hfresh, increasing := hIncreasing,
    allowed := hAllowed,
    consecutive := fun n hn h0 hnlast => hchain r le_rfl n hn.1 h0 hnlast }
  refine ⟨B, (le_max_left M 2).trans hcard, (le_max_left A 55440).trans hstart, ?_, hinc, ?_⟩
  · intro i
    exact (le_max_left P (ell+1)).trans (hvlarge.trans (hbounds i).1)
  · intro i j
    have hli : (v : ℝ) ≤ label i := by exact_mod_cast (hbounds i).1
    have hlj : (label j : ℝ) ≤ (v+H : ℕ) := by exact_mod_cast (hbounds j).2
    push_cast at hlj
    linarith

/-- Original theorem, with its complete original quantifiers, conditional only
on the precise quantitative Maynard proposition. -/
theorem fixed_level_target_of_quantitative_maynard
    (hMaynard : QuantitativeMaynardRequired) :
    ∀ k : ℕ, 1 ≤ k → ∀ alpha : ℝ, 0 < alpha → alpha < 1 →
      ∃ b : ℕ → ℕ, ContactEnumeration k alpha b ∧
        (∀ j, b j ∣ b (j+1)) ∧
        ∀ M J : ℕ, ∃ j, J ≤ j ∧ M ≤ omega (b (j+1)/b j) :=
  fixed_level_of_clean_blocks
    (cofinal_clean_blocks_of_windows (clean_prime_windows_of_maynard hMaynard))

end FixedLevelFaithful
