module

public import CAReference

public section

/-! Simple first-prime events: exactly two tied states, unique stable sides,
and actual numeric consecutiveness among all CA integers. -/
noncomputable section
namespace FixedLevelFaithful

theorem exactly_two_at_simple_first_event {p : ℕ} (hp : Nat.Prime p)
    (hsimple : ∀ q a : ℕ, Nat.Prime q → 1 ≤ a →
      criticalValue q a = criticalValue p 1 → q = p ∧ a = 1) :
    ∃ L : ℕ, 0 < L ∧ ¬ p ∣ L ∧
      GlobalCAMax (criticalValue p 1) L ∧ GlobalCAMax (criticalValue p 1) (L*p) ∧
      ∀ n, GlobalCAMax (criticalValue p 1) n ↔ n = L ∨ n = L*p := by
  let c := criticalValue p 1
  have hc : 0 < c := criticalValue_pos hp (by omega)
  obtain ⟨N, hN⟩ := exists_globalCAMax hc
  let L := N / p^N.factorization p
  have hL0 : 0 < L := Nat.ordCompl_pos p hN.1.ne'
  have hfresh : ¬ p ∣ L := Nat.not_dvd_ordCompl hp hN.1.ne'
  have hfacL : L.factorization = N.factorization.erase p := Nat.factorization_ordCompl N p
  have hLp : L.factorization p = 0 := Nat.factorization_eq_zero_of_not_dvd hfresh
  have hfacR : (L*p).factorization = L.factorization+Finsupp.single p 1 := by
    rw [Nat.factorization_mul hL0.ne' hp.ne_zero, hp.factorization]
  have hRp : (L*p).factorization p = 1 := by simp [hfacR, hLp]
  have hL : GlobalCAMax c L := (globalCAMax_iff_exponent_boundaries hL0 hc).mpr (by
    intro q hq
    by_cases hqp : q = p
    · subst q
      exact ⟨by simp [hLp, c], Or.inl hLp⟩
    · simpa only [hfacL, Finsupp.erase_ne hqp] using
        (globalCAMax_iff_exponent_boundaries hN.1 hc).mp hN q hq)
  have hR : GlobalCAMax c (L*p) :=
    (globalCAMax_iff_exponent_boundaries (mul_pos hL0 hp.pos) hc).mpr (by
      intro q hq
      by_cases hqp : q = p
      · subst q
        rw [hRp]
        exact ⟨(criticalValue_succ_lt hp (by omega : 1 ≤ 1)).le, Or.inr le_rfl⟩
      · simpa [hfacR, hfacL, hqp, Ne.symm hqp] using
          (globalCAMax_iff_exponent_boundaries hN.1 hc).mp hN q hq)
  refine ⟨L, hL0, hfresh, hL, hR, ?_⟩
  intro m
  constructor
  · intro hm
    have hother : ∀ q, Nat.Prime q → q ≠ p → m.factorization q = L.factorization q := by
      intro q hq hqp
      rw [hfacL, Finsupp.erase_ne hqp]
      apply exponent_boundary_eq_of_noncritical hq
        ((globalCAMax_iff_exponent_boundaries hm.1 hc).mp hm q hq)
        ((globalCAMax_iff_exponent_boundaries hN.1 hc).mp hN q hq)
      intro a ha heq
      exact hqp (hsimple q a hq ha heq).1
    have hMp : m.factorization p ≤ 1 := by
      by_contra h
      have he : 2 ≤ m.factorization p := by omega
      have hmB := (globalCAMax_iff_exponent_boundaries hm.1 hc).mp hm p hp
      have hleft : c ≤ criticalValue p (m.factorization p) := hmB.2.resolve_left (by omega)
      have hanti := criticalValue_antitone_exponent hp (by omega : 1 ≤ 2) he
      exact (not_lt_of_ge (hleft.trans hanti)) (criticalValue_succ_lt hp (by omega : 1 ≤ 1))
    by_cases he0 : m.factorization p = 0
    · left
      apply Nat.eq_of_factorization_eq hm.1.ne' hL0.ne'
      intro q
      by_cases hqp : q = p
      · simpa only [hqp, hLp] using he0
      · by_cases hq : Nat.Prime q
        · exact hother q hq hqp
        · simp only [Nat.factorization_eq_zero_of_not_prime _ hq]
    · right
      have he1 : m.factorization p = 1 := by omega
      apply Nat.eq_of_factorization_eq hm.1.ne' (mul_pos hL0 hp.pos).ne'
      intro q
      by_cases hqp : q = p
      · simpa only [hqp, hRp] using he1
      · by_cases hq : Nat.Prime q
        · simpa [hfacR, hqp, Ne.symm hqp] using hother q hq hqp
        · simp only [Nat.factorization_eq_zero_of_not_prime _ hq]
  · rintro (rfl | rfl)
    · exact hL
    · exact hR

structure SimpleFirstTransition (p : ℕ) (c : ℝ) where
  left : ℕ
  left_pos : 0 < left
  fresh : ¬ p ∣ left
  delta : ℝ
  delta_pos : 0 < delta
  delta_lt : delta < c
  left_unique : ∀ eps, c < eps → eps < c+delta → UniqueCAMax eps left
  right_unique : ∀ eps, c-delta < eps → eps < c → UniqueCAMax eps (left*p)
  at_event : ∀ n, GlobalCAMax c n ↔ n = left ∨ n = left*p
  consecutive : ∀ m, CA m → ¬ (left < m ∧ m < left*p)

theorem simple_first_transition {p : ℕ} (hp : Nat.Prime p)
    (hsimple : ∀ q a : ℕ, Nat.Prime q → 1 ≤ a →
      criticalValue q a = criticalValue p 1 → q = p ∧ a = 1) :
    Nonempty (SimpleFirstTransition p (criticalValue p 1)) := by
  let c := criticalValue p 1
  have hc : 0 < c := criticalValue_pos hp (by omega)
  obtain ⟨L, hL0, hfresh, hL, hR, hAt⟩ := exactly_two_at_simple_first_event hp hsimple
  obtain ⟨delta, hd, hdc, hiso⟩ := critical_value_isolated hc
  have hLp : L.factorization p = 0 := Nat.factorization_eq_zero_of_not_dvd hfresh
  have hRp : (L*p).factorization p = 1 := by
    rw [Nat.factorization_mul hL0.ne' hp.ne_zero, hp.factorization]
    simp [hLp]
  have hLeft : ∀ eps, c < eps → eps < c+delta → UniqueCAMax eps L := by
    intro eps heps hepsd
    apply uniqueCAMax_of_strict_boundaries hL0 (hc.trans heps)
    intro q hq
    have hb := (globalCAMax_iff_exponent_boundaries hL0 hc).mp hL q hq
    refine ⟨hb.1.trans_lt heps, ?_⟩
    rcases hb.2 with hz | hl
    · exact Or.inl hz
    · by_cases hz : L.factorization q = 0
      · exact Or.inl hz
      · right
        have hgt : c < criticalValue q (L.factorization q) := by
          apply lt_of_le_of_ne hl
          intro heq
          have hh := hsimple q (L.factorization q) hq (by omega) heq.symm
          rw [hh.1] at hz
          exact hz hLp
        have hfar : delta ≤ criticalValue q (L.factorization q)-c := by
          by_contra h
          have habs : |criticalValue q (L.factorization q)-c| < delta := by
            rw [abs_of_pos (sub_pos.mpr hgt)]
            exact lt_of_not_ge h
          have heq := hiso q (L.factorization q) hq (by omega) habs
          exact (ne_of_gt hgt) heq
        linarith
  have hRight : ∀ eps, c-delta < eps → eps < c → UniqueCAMax eps (L*p) := by
    intro eps hepsd heps
    apply uniqueCAMax_of_strict_boundaries (mul_pos hL0 hp.pos) (by linarith)
    intro q hq
    have hb := (globalCAMax_iff_exponent_boundaries (mul_pos hL0 hp.pos) hc).mp hR q hq
    have hlt : criticalValue q ((L*p).factorization q+1) < c := by
      apply lt_of_le_of_ne hb.1
      intro heq
      have hh := hsimple q ((L*p).factorization q+1) hq (by omega) heq
      have hqeq := hh.1
      rw [hqeq, hRp] at hh
      omega
    have hfar : delta ≤ c-criticalValue q ((L*p).factorization q+1) := by
      by_contra h
      have habs : |criticalValue q ((L*p).factorization q+1)-c| < delta := by
        rw [abs_of_neg (sub_neg.mpr hlt)]
        linarith
      have heq := hiso q ((L*p).factorization q+1) hq (by omega) habs
      exact (ne_of_lt hlt) heq
    refine ⟨by linarith, ?_⟩
    exact hb.2.imp id (fun hl => heps.trans_le hl)
  refine ⟨⟨L, hL0, hfresh, delta, hd, hdc, hLeft, hRight, hAt, ?_⟩⟩
  intro m hm ⟨hLm, hmR⟩
  exact no_hidden_of_stable_sides L (L*p) m c delta hd hdc hLm hmR hm
    (fun eps hl hr => (hLeft eps hl hr).1) (fun eps hl hr => (hRight eps hl hr).1)
    (fun n hn => (hAt n).mp hn)

end FixedLevelFaithful
