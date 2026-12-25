module

public import CACleanWindows

public section

/-! Assemble actual simple events across critical-free parameter intervals. -/
noncomputable section
namespace FixedLevelFaithful

theorem maximizers_equal_in_critical_free_interval {N M : ℕ} {epsN epsM lo hi : ℝ}
    (hN : GlobalCAMax epsN N) (hM : GlobalCAMax epsM M)
    (hNlo : lo < epsN) (hNhi : epsN < hi) (hMlo : lo < epsM) (hMhi : epsM < hi)
    (hfree : ∀ q a : ℕ, Nat.Prime q → 1 ≤ a → ¬ (lo < criticalValue q a ∧ criticalValue q a < hi)) :
    N = M := by
  apply Nat.eq_of_factorization_eq hN.1.ne' hM.1.ne'
  intro q
  by_cases hq : Nat.Prime q
  · have hbN := (globalCAMax_iff_exponent_boundaries hN.1 hN.2.1).mp hN q hq
    have hbM := (globalCAMax_iff_exponent_boundaries hM.1 hM.2.1).mp hM q hq
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hlM : epsM ≤ criticalValue q (M.factorization q) := hbM.2.resolve_left (by omega)
      have ha := criticalValue_antitone_exponent hq (by omega : 1 ≤ N.factorization q+1) hlt
      exact hfree q (N.factorization q+1) hq (by omega)
        ⟨hMlo.trans_le (hlM.trans ha), hbN.1.trans_lt hNhi⟩
    · have hlN : epsN ≤ criticalValue q (N.factorization q) := hbN.2.resolve_left (by omega)
      have ha := criticalValue_antitone_exponent hq (by omega : 1 ≤ M.factorization q+1) hgt
      exact hfree q (M.factorization q+1) hq (by omega)
        ⟨hNlo.trans_le (hlN.trans ha), hbM.1.trans_lt hMhi⟩
  · simp only [Nat.factorization_eq_zero_of_not_prime _ hq]

theorem simple_first_transition_in_clean_window {v H p : ℕ} (hclean : CleanWindow v H)
    (hpS : p ∈ primeWindow v H) : Nonempty (SimpleFirstTransition p (criticalValue p 1)) := by
  obtain ⟨hpI, hp⟩ := Finset.mem_filter.mp hpS
  obtain ⟨hvp, hpvH⟩ := Finset.mem_Icc.mp hpI
  apply simple_first_transition hp
  intro q a hq ha heq
  by_cases ha1 : a = 1
  · subst a
    refine ⟨?_, rfl⟩
    by_contra hqp
    rcases lt_or_gt_of_ne hqp with hlt | hgt
    · have h := critical_first_strictAnti hq hp hlt
      linarith
    · have h := critical_first_strictAnti hp hq hgt
      linarith
  · have ha2 : 2 ≤ a := by omega
    have hpfirst : firstCritical p = criticalValue q a := by rw [firstCritical_nat, heq]
    have hlow : firstCritical ((v+H : ℕ) : ℝ) ≤ firstCritical p := firstCritical_antitone
      (by exact_mod_cast hp.one_lt) (by exact_mod_cast hpvH)
    have hhigh : firstCritical p ≤ firstCritical v := firstCritical_antitone
      (by exact_mod_cast (show 1 < v by have := hclean.1; omega)) (by exact_mod_cast hvp)
    exact False.elim (hclean.2 q a hq ha2 ⟨by rw [← hpfirst]; exact hlow,
      by rw [← hpfirst]; exact hhigh⟩)

theorem critical_free_between_window_primes {v H p q : ℕ} (hclean : CleanWindow v H)
    (hpS : p ∈ primeWindow v H) (hqS : q ∈ primeWindow v H) (_hpq : p < q)
    (hadj : ∀ t : ℕ, Nat.Prime t → p < t → t < q → False) :
    ∀ t a : ℕ, Nat.Prime t → 1 ≤ a →
      ¬ (criticalValue q 1 < criticalValue t a ∧ criticalValue t a < criticalValue p 1) := by
  obtain ⟨hpI, hp⟩ := Finset.mem_filter.mp hpS
  obtain ⟨hqI, hq⟩ := Finset.mem_filter.mp hqS
  obtain ⟨hvp, hpvH⟩ := Finset.mem_Icc.mp hpI
  obtain ⟨hvq, hqvH⟩ := Finset.mem_Icc.mp hqI
  intro t a ht ha ⟨hlow, hhigh⟩
  by_cases ha1 : a = 1
  · subst a
    have hpt : p < t := by
      by_contra h
      have h := critical_first_antitone ht hp (le_of_not_gt h)
      linarith
    have htq : t < q := by
      by_contra h
      have h := critical_first_antitone hq ht (le_of_not_gt h)
      linarith
    exact hadj t ht hpt htq
  · have hleft : firstCritical ((v+H : ℕ) : ℝ) ≤ criticalValue q 1 := by
      rw [← firstCritical_nat]
      exact firstCritical_antitone (by exact_mod_cast hq.one_lt) (by exact_mod_cast hqvH)
    have hright : criticalValue p 1 ≤ firstCritical v := by
      rw [← firstCritical_nat]
      exact firstCritical_antitone
        (by exact_mod_cast (show 1 < v by have := hclean.1; omega)) (by exact_mod_cast hvp)
    exact hclean.2 t a ht (by omega) ⟨hleft.trans hlow.le, hhigh.le.trans hright⟩

theorem simple_transitions_join {p q : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q) (hpq : p < q)
    (Tp : SimpleFirstTransition p (criticalValue p 1))
    (Tq : SimpleFirstTransition q (criticalValue q 1))
    (hfree : ∀ t a : ℕ, Nat.Prime t → 1 ≤ a →
      ¬ (criticalValue q 1 < criticalValue t a ∧ criticalValue t a < criticalValue p 1)) :
    Tp.left*p = Tq.left := by
  let cp := criticalValue p 1
  let cq := criticalValue q 1
  have hc : cq < cp := critical_first_strictAnti hp hq hpq
  let ep := (max (cp-Tp.delta) cq+cp)/2
  let eq := (cq+min (cq+Tq.delta) cp)/2
  have hmax : max (cp-Tp.delta) cq < cp := max_lt (by have := Tp.delta_pos; linarith) hc
  have hmin : cq < min (cq+Tq.delta) cp := lt_min (by have := Tq.delta_pos; linarith) hc
  have hep0 : cp-Tp.delta < ep := by dsimp [ep]; have := le_max_left (cp-Tp.delta) cq; linarith
  have hep1 : ep < cp := by dsimp [ep]; linarith
  have heplo : cq < ep := by dsimp [ep]; have := le_max_right (cp-Tp.delta) cq; linarith
  have heq0 : cq < eq := by dsimp [eq]; linarith
  have heq1 : eq < cq+Tq.delta := by dsimp [eq]; have := min_le_left (cq+Tq.delta) cp; linarith
  have heqhi : eq < cp := by dsimp [eq]; have := min_le_right (cq+Tq.delta) cp; linarith
  exact maximizers_equal_in_critical_free_interval
    (Tp.right_unique ep hep0 hep1).1 (Tq.left_unique eq heq0 heq1).1
    heplo hep1 heq0 heqhi hfree

end FixedLevelFaithful
