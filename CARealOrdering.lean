module

public import CAOrderingAllTies
public import FixedLevelSlope

public section

/-! Actual CA parameter order and divisibility, retaining all ties.
Divisibility is proved by the gcd/lcm identity for the divisor sum, rather than
assumed via the classical threshold description. -/
noncomputable section
namespace FixedLevelFaithful

theorem caObjective_pos {n : ℕ} (hn : 0 < n) (eps : ℝ) : 0 < caObjective eps n :=
  mul_pos (rho_pos hn) (Real.rpow_pos_of_pos (by exact_mod_cast hn) _)

theorem global_log_optimality {n : ℕ} {eps : ℝ} (h : GlobalCAMax eps n)
    {m : ℕ} (hm : 0 < m) :
    Real.log (rho m) - eps*Real.log (m : ℝ) ≤
      Real.log (rho n) - eps*Real.log (n : ℝ) := by
  have hh := (Real.log_le_log_iff (caObjective_pos hm eps) (caObjective_pos h.1 eps)).2
    (h.2.2 m hm)
  simpa only [log_caObjective hm, log_caObjective h.1] using hh

theorem ca_parameter_antitone_all_ties {a b : ℕ} {epsA epsB : ℝ}
    (hab : a < b) (hA : GlobalCAMax epsA a) (hB : GlobalCAMax epsB b) :
    epsB ≤ epsA := by
  exact CAOrderingAllTies.parameter_antitone_all_ties _ _ _ _ _ _
    (Real.log_lt_log (by exact_mod_cast hA.1) (by exact_mod_cast hab))
    (global_log_optimality hA hB.1) (global_log_optimality hB hA.1)

theorem ca_parameter_strict_left_unique {a b : ℕ} {epsA epsB : ℝ}
    (hab : a < b) (hA : UniqueCAMax epsA a) (hB : GlobalCAMax epsB b) :
    epsB < epsA := by
  have hle := ca_parameter_antitone_all_ties hab hA.1 hB
  apply lt_of_le_of_ne hle
  intro he
  have hobj : caObjective epsA b = caObjective epsA a := by
    apply le_antisymm (hA.1.2.2 b hB.1)
    simpa only [he] using hB.2.2 a hA.1.1
  exact (ne_of_lt hab) (hA.2 b hB.1 hobj).symm

theorem ca_parameter_strict_right_unique {a b : ℕ} {epsA epsB : ℝ}
    (hab : a < b) (hA : GlobalCAMax epsA a) (hB : UniqueCAMax epsB b) :
    epsB < epsA := by
  have hle := ca_parameter_antitone_all_ties hab hA hB.1
  apply lt_of_le_of_ne hle
  intro he
  have hobj : caObjective epsB a = caObjective epsB b := by
    apply le_antisymm (hB.1.2.2 a hA.1)
    simpa only [he] using hA.2.2 b hB.1.1
  exact (ne_of_lt hab) (hB.2 a hA.1 hobj)

theorem rho_lcm_mul_gcd (a b : ℕ) :
    rho (Nat.lcm a b) * rho (Nat.gcd a b) = rho a * rho b := by
  have hs : (sigma (Nat.lcm a b) : ℝ) * (sigma (Nat.gcd a b) : ℝ) =
      (sigma a : ℝ) * (sigma b : ℝ) := by
    exact_mod_cast (ArithmeticFunction.isMultiplicative_sigma
      (k := 1)).lcm_apply_mul_gcd_apply (x := a) (y := b)
  have hn : (Nat.lcm a b : ℝ) * (Nat.gcd a b : ℝ) = (a : ℝ)*(b : ℝ) := by
    exact_mod_cast Nat.lcm_mul_gcd a b
  unfold rho
  rw [div_mul_div_comm, div_mul_div_comm, hs, hn]

theorem log_lcm_add_log_gcd {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    Real.log (Nat.lcm a b : ℝ) + Real.log (Nat.gcd a b : ℝ) =
      Real.log (a : ℝ) + Real.log (b : ℝ) := by
  have hn : (Nat.lcm a b : ℝ) * (Nat.gcd a b : ℝ) = (a : ℝ)*(b : ℝ) := by
    exact_mod_cast Nat.lcm_mul_gcd a b
  have hlog := congrArg Real.log hn
  rw [Real.log_mul (by exact_mod_cast Nat.lcm_ne_zero ha.ne' hb.ne')
    (by exact_mod_cast Nat.gcd_ne_zero_left ha.ne'),
    Real.log_mul (by exact_mod_cast ha.ne') (by exact_mod_cast hb.ne')] at hlog
  exact hlog

theorem log_rho_lcm_add_log_rho_gcd {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    Real.log (rho (Nat.lcm a b)) + Real.log (rho (Nat.gcd a b)) =
      Real.log (rho a) + Real.log (rho b) := by
  have hlog := congrArg Real.log (rho_lcm_mul_gcd a b)
  rw [Real.log_mul (rho_pos (Nat.pos_of_ne_zero (Nat.lcm_ne_zero ha.ne' hb.ne'))).ne'
    (rho_pos (Nat.pos_of_ne_zero (Nat.gcd_ne_zero_left ha.ne'))).ne',
    Real.log_mul (rho_pos ha).ne' (rho_pos hb).ne'] at hlog
  exact hlog

/-- Strict parameter order gives divisibility for arbitrary tied maximizers.
This proof needs no exponent-threshold theorem and no uniqueness assumption. -/
theorem ca_divides_of_strict_parameters {a b : ℕ} {epsA epsB : ℝ}
    (hA : GlobalCAMax epsA a) (hB : GlobalCAMax epsB b) (he : epsB < epsA) :
    a ∣ b := by
  have hg : 0 < Nat.gcd a b := Nat.pos_of_ne_zero (Nat.gcd_ne_zero_left hA.1.ne')
  have hl : 0 < Nat.lcm a b := Nat.pos_of_ne_zero (Nat.lcm_ne_zero hA.1.ne' hB.1.ne')
  have h1 := global_log_optimality hA hg
  have h2 := global_log_optimality hB hl
  have h3 := log_lcm_add_log_gcd hA.1 hB.1
  have h4 := log_rho_lcm_add_log_rho_gcd hA.1 hB.1
  have hscaled := congrArg (fun x : ℝ => epsB*x) h3
  have hcross : (epsA-epsB)*(Real.log (a : ℝ)-Real.log (Nat.gcd a b : ℝ)) ≤ 0 := by
    nlinarith
  have hlog : Real.log (a : ℝ) ≤ Real.log (Nat.gcd a b : ℝ) := by
    by_contra hn
    have hpos := mul_pos (sub_pos.mpr he) (sub_pos.mpr (lt_of_not_ge hn))
    linarith
  have hag : a ≤ Nat.gcd a b := by
    exact_mod_cast (Real.log_le_log_iff (by exact_mod_cast hA.1) (by exact_mod_cast hg)).mp hlog
  have heq : a = Nat.gcd a b := le_antisymm hag (Nat.le_of_dvd hA.1 (Nat.gcd_dvd_left a b))
  exact heq.symm ▸ Nat.gcd_dvd_right a b

theorem unique_ca_divisibility {a b : ℕ}
    (hA : ∃ eps, UniqueCAMax eps a) (hB : ∃ eps, UniqueCAMax eps b) (hab : a ≤ b) :
    a ∣ b := by
  rcases lt_or_eq_of_le hab with hlt | rfl
  · obtain ⟨epsA, hA⟩ := hA
    obtain ⟨epsB, hB⟩ := hB
    exact ca_divides_of_strict_parameters hA.1 hB.1 (unique_ca_parameter_order hlt hA hB)
  · exact dvd_refl _

theorem unique_left_ca_divisibility {a b : ℕ}
    (hA : ∃ eps, UniqueCAMax eps a) (hB : CA b) (hab : a ≤ b) : a ∣ b := by
  rcases lt_or_eq_of_le hab with hlt | rfl
  · obtain ⟨epsA, hA⟩ := hA
    obtain ⟨epsB, hB⟩ := hB
    exact ca_divides_of_strict_parameters hA.1 hB (ca_parameter_strict_left_unique hlt hA hB)
  · exact dvd_refl _

theorem unique_right_ca_divisibility {a b : ℕ}
    (hA : CA a) (hB : ∃ eps, UniqueCAMax eps b) (hab : a ≤ b) : a ∣ b := by
  rcases lt_or_eq_of_le hab with hlt | rfl
  · obtain ⟨epsA, hA⟩ := hA
    obtain ⟨epsB, hB⟩ := hB
    exact ca_divides_of_strict_parameters hA hB.1 (ca_parameter_strict_right_unique hlt hA hB)
  · exact dvd_refl _

theorem unique_ca_factorization_monotone {a b : ℕ}
    (hA : ∃ eps, UniqueCAMax eps a) (hB : ∃ eps, UniqueCAMax eps b) (hab : a ≤ b) :
    ∀ p, a.factorization p ≤ b.factorization p := by
  have ha := hA.choose_spec.1.1
  have hb := hB.choose_spec.1.1
  exact (Nat.factorization_le_iff_dvd ha.ne' hb.ne').2 (unique_ca_divisibility hA hB hab)

theorem unique_ca_support_monotone {a b : ℕ}
    (hA : ∃ eps, UniqueCAMax eps a) (hB : ∃ eps, UniqueCAMax eps b) (hab : a ≤ b) :
    ∀ p, p ∣ a → p ∣ b := by
  intro p hp
  exact dvd_trans hp (unique_ca_divisibility hA hB hab)

theorem no_hidden_actual_simple_event (Nleft Nright M : ℕ) (c : ℝ)
    (hLM : Nleft < M) (hMR : M < Nright) (hM : CA M)
    (hBefore : ∀ epsM : ℝ, c < epsM →
      ∃ epsL, c < epsL ∧ epsL < epsM ∧ GlobalCAMax epsL Nleft)
    (hAfter : ∀ epsM : ℝ, epsM < c →
      ∃ epsR, epsM < epsR ∧ epsR < c ∧ GlobalCAMax epsR Nright)
    (hAt : ∀ n, GlobalCAMax c n → n = Nleft ∨ n = Nright) : False := by
  exact CAOrderingAllTies.no_hidden_between_simple_event GlobalCAMax Nleft Nright M c
    hLM hMR hM (by
      intro a b ea eb hab ha hb
      exact ca_parameter_antitone_all_ties hab ha hb)
    hBefore hAfter hAt

theorem no_hidden_of_stable_sides (Nleft Nright M : ℕ) (c delta : ℝ)
    (hdelta : 0 < delta) (_hdelta_c : delta < c)
    (hLM : Nleft < M) (hMR : M < Nright) (hM : CA M)
    (hLeft : ∀ eps : ℝ, c < eps → eps < c+delta → GlobalCAMax eps Nleft)
    (hRight : ∀ eps : ℝ, c-delta < eps → eps < c → GlobalCAMax eps Nright)
    (hAt : ∀ n, GlobalCAMax c n → n = Nleft ∨ n = Nright) : False := by
  apply no_hidden_actual_simple_event Nleft Nright M c hLM hMR hM _ _ hAt
  · intro epsM hhigh
    have hmin : c < min (c+delta) epsM := lt_min (by linarith) hhigh
    refine ⟨(c+min (c+delta) epsM)/2, by linarith, ?_, ?_⟩
    · have := min_le_right (c+delta) epsM
      linarith
    · apply hLeft
      · linarith
      · have := min_le_left (c+delta) epsM
        linarith
  · intro epsM hlow
    have hmax : max (c-delta) epsM < c := max_lt (by linarith) hlow
    refine ⟨(max (c-delta) epsM+c)/2, ?_, by linarith, ?_⟩
    · have := le_max_right (c-delta) epsM
      linarith
    · apply hRight
      · have := le_max_left (c-delta) epsM
        linarith
      · linarith

/-- Same actual target, with the formerly assumed unique-divisibility field
and endpoint-uniqueness premises removed. A block's endpoints belong to D.
Existence of the remaining data is still an explicit hypothesis. -/
structure ReducedFixedLevelInputs (k : ℕ) (alpha : ℝ) where
  b : ℕ → ℕ
  enumeration : ContactEnumeration k alpha b
  contact_unique : ∀ n, Contact k alpha n → ∃ eps, UniqueCAMax eps n
  blocks : ∀ M J : ℕ, ∃ B : CleanPrimeBlock D,
    M ≤ B.r ∧ b J ≤ B.state 0 ∧
    (∀ i, i+2 ≤ B.r →
      (Y k (B.state (i+1))-Y k (B.state i))/(X alpha (B.state (i+1))-X alpha (B.state i)) <
      (Y k (B.state (i+2))-Y k (B.state (i+1)))/(X alpha (B.state (i+2))-X alpha (B.state (i+1))))

theorem conditional_jumps_reduced {k : ℕ} {alpha : ℝ}
    (ha0 : 0 < alpha) (I : ReducedFixedLevelInputs k alpha) :
    (∀ j, I.b j ∣ I.b (j+1)) ∧
      ∀ M J : ℕ, ∃ j, J ≤ j ∧ M ≤ omega (I.b (j+1)/I.b j) := by
  have hc : ∀ j, Contact k alpha (I.b j) :=
    fun j => (I.enumeration.2 _).2 ⟨j,rfl⟩
  constructor
  · intro j
    exact unique_ca_divisibility (I.contact_unique _ (hc j))
      (I.contact_unique _ (hc (j+1))) (I.enumeration.1.monotone (by omega))
  intro M J
  obtain ⟨B,hm,hJ,hs⟩ := I.blocks M J
  have hx : ∀ i, i < B.r → X alpha (B.state i) < X alpha (B.state (i+1)) := by
    intro i hi
    exact X_lt_of_lt (by have := (B.allowed i hi.le).2; omega)
      (B.increasing hi.le (Nat.succ_le_of_lt hi) (Nat.lt_succ_self i)) ha0
  have he : ∀ i, 0 < i → i < B.r → ¬ Contact k alpha (B.state i) := by
    intro i hi hir hc'
    have h := global_contact_chain_exclusion D B.state (X alpha) (Y k) B.r
      B.allowed hx hs (i-1) (by omega)
    have hieq : i-1+1 = i := by omega
    rw [hieq] at h
    exact h hc'.2
  obtain ⟨j,hJj,_,_,_,hcount⟩ := block_absorption B I.b I.enumeration.1 hc
    (fun _ h => h.2.1) he
    (fun j hj => unique_left_ca_divisibility (I.contact_unique _ (hc j))
      (B.allowed 0 (Nat.zero_le _)).1 hj)
    (fun j hj => unique_right_ca_divisibility (B.allowed B.r le_rfl).1
      (I.contact_unique _ (hc j)) hj) J hJ
  exact ⟨j,hJj,hm.trans hcount⟩

theorem conditional_target_reduced
    (hInputs : ∀ k : ℕ, 1 ≤ k → ∀ alpha : ℝ, 0 < alpha → alpha < 1 →
      Nonempty (ReducedFixedLevelInputs k alpha)) : FixedLevelTarget := by
  intro k hk alpha ha0 ha1
  obtain ⟨I⟩ := hInputs k hk alpha ha0 ha1
  exact ⟨I.b,I.enumeration,conditional_jumps_reduced ha0 I⟩

#print axioms caObjective_pos
#print axioms global_log_optimality
#print axioms ca_parameter_antitone_all_ties
#print axioms ca_parameter_strict_left_unique
#print axioms ca_parameter_strict_right_unique
#print axioms rho_lcm_mul_gcd
#print axioms log_lcm_add_log_gcd
#print axioms log_rho_lcm_add_log_rho_gcd
#print axioms ca_divides_of_strict_parameters
#print axioms unique_ca_divisibility
#print axioms unique_left_ca_divisibility
#print axioms unique_right_ca_divisibility
#print axioms unique_ca_factorization_monotone
#print axioms unique_ca_support_monotone
#print axioms no_hidden_actual_simple_event
#print axioms no_hidden_of_stable_sides
#print axioms conditional_jumps_reduced
#print axioms conditional_target_reduced
end FixedLevelFaithful
