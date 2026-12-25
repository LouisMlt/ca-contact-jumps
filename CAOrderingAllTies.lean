module

public import Mathlib

public section

/-
# CA parameter ordering and all-ties bridge (AUDIT DRAFT)

Compilation and dependency evidence is recorded in reports/FOLLOWUP_STATUS.md.
The original uncompiled source is preserved in reports/original/.

Interpretation:
* `maxAt eps n` models maximization of log ρ(n) - eps * log n.
* `critical p j` models the classical CA exponent transition F(p,j).
* The first three theorems are abstract algebra/finite-state consequences.
* `no_hidden_between_simple_event` formalizes precisely the remaining
  tie-sensitive logic, conditional on local stability and simple-event facts.
* No Maynard/Musin theorem is proved in this file.
-/

namespace CAOrderingAllTies

/- Weak parameter ordering holds for arbitrary, possibly tied maximizers. -/
theorem parameter_antitone_all_ties
    (u v Ra Rb epsA epsB : ℝ)
    (huv : u < v)
    (hA : Ra - epsA * u ≥ Rb - epsA * v)
    (hB : Rb - epsB * v ≥ Ra - epsB * u) :
    epsB ≤ epsA := by
  by_contra hn
  have hlt : epsA < epsB := lt_of_not_ge hn
  have hpositive : 0 < (epsB - epsA) * (v - u) :=
    mul_pos (sub_pos.mpr hlt) (sub_pos.mpr huv)
  nlinarith

/- Strict at only ONE endpoint suffices for strictly ordered parameters;
   this is stronger than assuming uniqueness at both endpoints. -/
theorem parameter_strict_if_left_unique
    (u v Ra Rb epsA epsB : ℝ)
    (huv : u < v)
    (hA : Ra - epsA * u > Rb - epsA * v)
    (hB : Rb - epsB * v ≥ Ra - epsB * u) :
    epsB < epsA := by
  have hle : epsB ≤ epsA := parameter_antitone_all_ties
    u v Ra Rb epsA epsB huv (le_of_lt hA) hB
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact hlt
  · rw [heq] at hB
    nlinarith

/- A two-sided variant for when the larger state is the unique optimizer. -/
theorem parameter_strict_if_right_unique
    (u v Ra Rb epsA epsB : ℝ)
    (huv : u < v)
    (hA : Ra - epsA * u ≥ Rb - epsA * v)
    (hB : Rb - epsB * v > Ra - epsB * u) :
    epsB < epsA := by
  have hle : epsB ≤ epsA := parameter_antitone_all_ties
    u v Ra Rb epsA epsB huv hA (le_of_lt hB)
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact hlt
  · rw [heq] at hB
    nlinarith

/- The correct all-ties exponent comparison:
   every increment present at epsA has critical value >= epsA;
   every increment of critical value > epsB is mandatory at epsB.
   Strict epsA > epsB makes all increments present in A mandatory in B.
   Crucially, a strict-count model ALONE does not model tied optimizers. -/
theorem exponent_monotone_strict_parameters
    (critical : ℕ → ℕ → ℝ) (valuationA valuationB : ℕ → ℕ)
    (epsA epsB : ℝ) (horder : epsB < epsA)
    (presentA : ∀ p j, 1 ≤ j → j ≤ valuationA p → epsA ≤ critical p j)
    (mandatoryB : ∀ p j, 1 ≤ j → epsB < critical p j → j ≤ valuationB p) :
    ∀ p, valuationA p ≤ valuationB p := by
  intro p
  by_contra hn
  have hlarge : valuationB p < valuationA p := Nat.lt_of_not_ge hn
  have hpos : 1 ≤ valuationA p := by omega
  have hcrit : epsA ≤ critical p (valuationA p) :=
    presentA p (valuationA p) hpos (le_refl _)
  have hmust : valuationA p ≤ valuationB p :=
    mandatoryB p (valuationA p) hpos (lt_of_lt_of_le horder hcrit)
  omega

/- An abstract *all-ties* exclusion of hidden numerical CA states.
   `hBefore` and `hAfter` model existence of unique stable side states
   arbitrarily close to a simple threshold c. `hAt` models EXACTLY two
   maximizing states at that threshold. These MUST ultimately come from
   the prime-by-prime classical increment theorem and local finiteness.

   This is NOT the clean-transition theorem itself: it proves the logical
   bridge once its precise, visible assumptions are established. -/
theorem no_hidden_between_simple_event
    (maxAt : ℝ → ℕ → Prop)
    (Nleft Nright M : ℕ) (c : ℝ)
    (hLM : Nleft < M) (hMR : M < Nright)
    (hM : ∃ epsM : ℝ, maxAt epsM M)
    (hParam : ∀ ⦃a b : ℕ⦄ ⦃ea eb : ℝ⦄,
      a < b → maxAt ea a → maxAt eb b → eb ≤ ea)
    (hBefore : ∀ epsM : ℝ, c < epsM →
      ∃ epsL : ℝ, c < epsL ∧ epsL < epsM ∧ maxAt epsL Nleft)
    (hAfter : ∀ epsM : ℝ, epsM < c →
      ∃ epsR : ℝ, epsM < epsR ∧ epsR < c ∧ maxAt epsR Nright)
    (hAt : ∀ n, maxAt c n → n = Nleft ∨ n = Nright) :
    False := by
  rcases hM with ⟨epsM, hmaxM⟩
  rcases lt_trichotomy epsM c with hlow | heq | hhigh
  · rcases hAfter epsM hlow with ⟨epsR, hless, _, hmaxR⟩
    have horder := hParam hMR hmaxM hmaxR
    exact (not_le_of_gt hless) horder
  · have hc : maxAt c M := by simpa [heq] using hmaxM
    rcases hAt M hc with hleft | hright
    · omega
    · omega
  · rcases hBefore epsM hhigh with ⟨epsL, _, hless, hmaxL⟩
    have horder := hParam hLM hmaxL hmaxM
    exact (not_le_of_gt hless) horder

/- A small finite-set abstraction of new-prime persistence.
   This lemma does NOT show that p divides the quotient: that further
   requires divisibility bj | bjnext and the prime-divisor cancellation. -/
theorem new_prime_support_bracket
    (S : Finset ℕ) (bj N0 Nr bjnext : ℕ)
    (hleft : bj ∣ N0) (hright : Nr ∣ bjnext)
    (habsent : ∀ p ∈ S, ¬ p ∣ N0)
    (hpresent : ∀ p ∈ S, p ∣ Nr) :
    ∀ p ∈ S, ¬ p ∣ bj ∧ p ∣ bjnext := by
  intro p hp
  constructor
  · intro hpbj
    exact habsent p hp (dvd_trans hpbj hleft)
  · exact dvd_trans (hpresent p hp) hright

#print axioms parameter_antitone_all_ties
#print axioms parameter_strict_if_left_unique
#print axioms parameter_strict_if_right_unique
#print axioms exponent_monotone_strict_parameters
#print axioms no_hidden_between_simple_event
#print axioms new_prime_support_bracket

end CAOrderingAllTies
