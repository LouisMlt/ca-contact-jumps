module

public import FixedLevelAudit

public section

/-! Faithful definitions and elementary bridges. External number-theoretic inputs
are theorem parameters, never axioms. No claim of a completed CA theorem is made. -/
noncomputable section
open scoped BigOperators
namespace FixedLevelFaithful

@[expose] def sigma (n : ℕ) : ℕ := ArithmeticFunction.sigma 1 n
@[expose] def rho (n : ℕ) : ℝ := (sigma n : ℝ) / (n : ℝ)
@[expose] def caObjective (eps : ℝ) (n : ℕ) : ℝ := rho n * (n : ℝ) ^ (-eps)

@[expose] def GlobalCAMax (eps : ℝ) (n : ℕ) : Prop :=
  0 < n ∧ 0 < eps ∧ ∀ m : ℕ, 0 < m → caObjective eps m ≤ caObjective eps n

@[expose] def UniqueCAMax (eps : ℝ) (n : ℕ) : Prop :=
  GlobalCAMax eps n ∧
    ∀ m : ℕ, 0 < m → caObjective eps m = caObjective eps n → m = n

@[expose] def CA (n : ℕ) : Prop := ∃ eps : ℝ, GlobalCAMax eps n
@[expose] def D (n : ℕ) : Prop := CA n ∧ 55440 ≤ n
@[expose] def X (alpha : ℝ) (n : ℕ) : ℝ := (Real.log (n : ℝ)) ^ alpha
@[expose] def Y (k : ℕ) (n : ℕ) : ℝ := rho n ^ k

@[expose] def GlobalContact (Allowed : ℕ → Prop) (x y : ℕ → ℝ) (n : ℕ) : Prop :=
  Allowed n ∧ ∃ lam : ℝ, 0 ≤ lam ∧
    ∀ m : ℕ, Allowed m → y m - lam * x m ≤ y n - lam * x n

@[expose] def Contact (k : ℕ) (alpha : ℝ) (n : ℕ) : Prop :=
  n ≠ 55440 ∧ GlobalContact D (X alpha) (Y k) n

@[expose] def omega (n : ℕ) : ℕ := n.primeFactors.card

/-- Zero-based enumeration of exactly the manuscript's contact set. -/
@[expose] def ContactEnumeration (k : ℕ) (alpha : ℝ) (b : ℕ → ℕ) : Prop :=
  StrictMono b ∧ ∀ n, Contact k alpha n ↔ ∃ j, b j = n

@[expose] def FixedLevelTarget : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∀ alpha : ℝ, 0 < alpha → alpha < 1 →
    ∃ b : ℕ → ℕ, ContactEnumeration k alpha b ∧
      (∀ j, b j ∣ b (j+1)) ∧
      ∀ M J : ℕ, ∃ j, J ≤ j ∧ M ≤ omega (b (j+1) / b j)

theorem rho_pos {n : ℕ} (hn : 0 < n) : 0 < rho n := by
  apply div_pos
  · exact_mod_cast (ArithmeticFunction.sigma_pos 1 n hn.ne')
  · exact_mod_cast hn

theorem X_lt_of_lt {n m : ℕ} {alpha : ℝ} (hn : 1 < n) (hnm : n < m)
    (ha : 0 < alpha) : X alpha n < X alpha m := by
  apply Real.rpow_lt_rpow
  · exact (Real.log_pos (by exact_mod_cast hn)).le
  · exact Real.log_lt_log (by exact_mod_cast (show 0 < n by omega)) (by exact_mod_cast hnm)
  · exact ha

theorem log_caObjective {n : ℕ} (hn : 0 < n) (eps : ℝ) :
    Real.log (caObjective eps n) = Real.log (rho n) - eps * Real.log (n : ℝ) := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  rw [caObjective, Real.log_mul (rho_pos hn).ne'
    (Real.rpow_pos_of_pos hnR (-eps)).ne', Real.log_rpow hnR]
  ring

/-- The actual global optimization inequalities imply parameter order.
Uniqueness supplies distinct parameters; no exponent-threshold theorem is used. -/
theorem unique_ca_parameter_order {a b : ℕ} {epsA epsB : ℝ}
    (hab : a < b) (hA : UniqueCAMax epsA a) (hB : UniqueCAMax epsB b) :
    epsB < epsA := by
  have hne : epsA ≠ epsB := by
    intro he
    have heq : caObjective epsA b = caObjective epsA a := by
      apply le_antisymm (hA.1.2.2 b hB.1.1)
      simpa only [he] using hB.1.2.2 a hA.1.1
    exact (ne_of_lt hab) (hA.2 b hB.1.1 heq).symm
  have hlogA := (Real.log_le_log_iff
    (mul_pos (rho_pos hB.1.1) (Real.rpow_pos_of_pos (by exact_mod_cast hB.1.1) _))
    (mul_pos (rho_pos hA.1.1) (Real.rpow_pos_of_pos (by exact_mod_cast hA.1.1) _))).2
    (hA.1.2.2 b hB.1.1)
  have hlogB := (Real.log_le_log_iff
    (mul_pos (rho_pos hA.1.1) (Real.rpow_pos_of_pos (by exact_mod_cast hA.1.1) _))
    (mul_pos (rho_pos hB.1.1) (Real.rpow_pos_of_pos (by exact_mod_cast hB.1.1) _))).2
    (hB.1.2.2 a hA.1.1)
  change Real.log (caObjective epsA b) ≤ Real.log (caObjective epsA a) at hlogA
  change Real.log (caObjective epsB a) ≤ Real.log (caObjective epsB b) at hlogB
  rw [log_caObjective hA.1.1, log_caObjective hB.1.1] at hlogA hlogB
  exact FixedLevelAudit.parameter_order_of_distinct_unique_optimizers
    _ _ _ _ _ _ (Real.log_lt_log (by exact_mod_cast hA.1.1) (by exact_mod_cast hab))
    hlogA hlogB hne

theorem global_contact_chain_exclusion
    (Allowed : ℕ → Prop) (state : ℕ → ℕ) (x y : ℕ → ℝ) (r : ℕ)
    (hAllowed : ∀ i, i ≤ r → Allowed (state i))
    (hX : ∀ i, i < r → x (state i) < x (state (i+1)))
    (hSlopes : ∀ i, i+2 ≤ r →
      (y (state (i+1)) - y (state i)) / (x (state (i+1)) - x (state i)) <
      (y (state (i+2)) - y (state (i+1))) / (x (state (i+2)) - x (state (i+1)))) :
    ∀ i, i+2 ≤ r → ¬ GlobalContact Allowed x y (state (i+1)) := by
  apply FixedLevelAudit.exclude_internal_chain_points Allowed
    (GlobalContact Allowed x y) state x y r hAllowed hX hSlopes
  intro n hn
  obtain ⟨_, lam, _, hmax⟩ := hn
  exact ⟨lam, hmax⟩

theorem prime_set_card_le_omega {q : ℕ} (hq : q ≠ 0) (S : Finset ℕ)
    (hS : ∀ p ∈ S, Nat.Prime p ∧ p ∣ q) : S.card ≤ omega q := by
  apply Finset.card_le_card
  intro p hp
  exact Nat.mem_primeFactors.mpr ⟨(hS p hp).1, (hS p hp).2, hq⟩

theorem fresh_prime_dvd_exact_quotient {a b p : ℕ}
    (hab : a ∣ b) (hp : Nat.Prime p) (hpb : p ∣ b) (hpa : ¬ p ∣ a) :
    p ∣ b / a := by
  have hm : p ∣ a * (b / a) := by simpa only [Nat.mul_div_cancel' hab] using hpb
  exact (hp.dvd_mul.mp hm).resolve_left hpa

/-- Explicitly prevents interpreting a truncated quotient as an exact one. -/
theorem exact_quotient_identity {a b : ℕ} (hab : a ∣ b) : a * (b / a) = b :=
  Nat.mul_div_cancel' hab

/-- Consecutive allowed states, each introducing one distinct fresh prime.
No assertion that such a block exists is built into this definition. -/
structure CleanPrimeBlock (Allowed : ℕ → Prop) where
  r : ℕ
  rpos : 0 < r
  state : ℕ → ℕ
  label : Fin r → ℕ
  prime : ∀ i, Nat.Prime (label i)
  distinct : Function.Injective label
  step : ∀ i : Fin r, state (i.val+1) = state i.val * label i
  fresh : ∀ i, ¬ label i ∣ state 0
  increasing : StrictMonoOn state (Set.Iic r)
  allowed : ∀ i, i ≤ r → Allowed (state i)
  consecutive : ∀ n, Allowed n → state 0 < n → n < state r →
    ∃ i, 0 < i ∧ i < r ∧ state i = n

theorem block_state_dvd {Allowed : ℕ → Prop} (B : CleanPrimeBlock Allowed)
    {i j : ℕ} (hij : i ≤ j) (hjr : j ≤ B.r) : B.state i ∣ B.state j := by
  induction j, hij using Nat.le_induction with
  | base => exact dvd_refl _
  | succ j hij ih =>
    have hstep : B.state j ∣ B.state (j+1) := by
      rw [B.step ⟨j, by omega⟩]
      exact dvd_mul_right _ _
    exact dvd_trans (ih (by omega)) hstep

theorem block_label_dvd_last {Allowed : ℕ → Prop} (B : CleanPrimeBlock Allowed)
    (i : Fin B.r) : B.label i ∣ B.state B.r := by
  apply dvd_trans (b := B.state (i.val+1))
  · rw [B.step i]
    exact dvd_mul_left _ _
  · exact block_state_dvd B (by omega) (by omega)

theorem bracket_enumeration (b : ℕ → ℕ) (hb : StrictMono b) (N J : ℕ)
    (hJN : b J ≤ N) : ∃ j, J ≤ j ∧ b j ≤ N ∧ N < b (j+1) := by
  have hbound : N+1 ≤ b (N+1) := hb.id_le (N+1)
  have hex : ∃ t, N < b t := ⟨N+1, lt_of_lt_of_le (Nat.lt_succ_self N) hbound⟩
  let t := Nat.find hex
  have ht : N < b t := Nat.find_spec hex
  have hJt : J < t := by
    by_contra hn
    have := hb.monotone (show t ≤ J by omega)
    omega
  have htpos : 0 < t := by omega
  refine ⟨t-1, by omega, ?_, ?_⟩
  · exact le_of_not_gt (Nat.find_min hex (show t-1 < t by omega))
  · simpa only [Nat.sub_add_cancel htpos] using ht

/-- The absorption argument is proved here, rather than assumed as hBlocks.
Endpoint divisibility remains a visible input from unique-CA exponent ordering. -/
theorem block_absorption
    {Allowed C : ℕ → Prop} (B : CleanPrimeBlock Allowed)
    (b : ℕ → ℕ) (hb : StrictMono b)
    (hC : ∀ j, C (b j)) (hAllowed : ∀ n, C n → Allowed n)
    (hExcluded : ∀ i, 0 < i → i < B.r → ¬ C (B.state i))
    (hLeft : ∀ j, b j ≤ B.state 0 → b j ∣ B.state 0)
    (hRight : ∀ j, B.state B.r ≤ b j → B.state B.r ∣ b j)
    (J : ℕ) (hJ : b J ≤ B.state 0) :
    ∃ j, J ≤ j ∧ b j ≤ B.state 0 ∧ B.state B.r ≤ b (j+1) ∧
      b j ∣ b (j+1) ∧ B.r ≤ omega (b (j+1) / b j) := by
  obtain ⟨j, hJj, hj, hnext⟩ := bracket_enumeration b hb (B.state 0) J hJ
  have hr : B.state B.r ≤ b (j+1) := by
    by_contra hn
    obtain ⟨i, hi0, hir, heq⟩ :=
      B.consecutive _ (hAllowed _ (hC (j+1))) hnext (lt_of_not_ge hn)
    exact hExcluded i hi0 hir (heq.symm ▸ hC (j+1))
  have hdiv : b j ∣ b (j+1) :=
    dvd_trans (hLeft j hj) (dvd_trans (block_state_dvd B (Nat.zero_le _) le_rfl)
      (hRight (j+1) hr))
  have hnpos : 0 < b (j+1) := lt_of_le_of_lt (Nat.zero_le _) hnext
  have hqne : b (j+1) / b j ≠ 0 := by
    intro hzero
    have := exact_quotient_identity hdiv
    rw [hzero, mul_zero] at this
    omega
  let S : Finset ℕ := Finset.univ.image B.label
  have hcard : S.card = B.r := by
    simp only [S, Finset.card_image_of_injective _ B.distinct, Finset.card_univ, Fintype.card_fin]
  have hS : ∀ p ∈ S, Nat.Prime p ∧ p ∣ b (j+1) / b j := by
    intro p hp
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
    refine ⟨B.prime i, fresh_prime_dvd_exact_quotient hdiv (B.prime i)
      (dvd_trans (block_label_dvd_last B i) (hRight (j+1) hr)) ?_⟩
    intro hpi
    exact B.fresh i (dvd_trans hpi (hLeft j hj))
  refine ⟨j, hJj, hj, hr, hdiv, ?_⟩
  rw [← hcard]
  exact prime_set_card_le_omega hqne S hS

/-- The unresolved inputs are exposed in one interface, over the actual D and
contact set. In particular, slopes are required, not the desired quotient count. -/
structure FixedLevelInputs (k : ℕ) (alpha : ℝ) where
  b : ℕ → ℕ
  enumeration : ContactEnumeration k alpha b
  contact_unique : ∀ n, Contact k alpha n → ∃ eps, UniqueCAMax eps n
  unique_divides : ∀ a b, (∃ eps, UniqueCAMax eps a) →
    (∃ eps, UniqueCAMax eps b) → a ≤ b → a ∣ b
  blocks : ∀ M J : ℕ, ∃ B : CleanPrimeBlock D,
    M ≤ B.r ∧ b J ≤ B.state 0 ∧
    (∃ eps, UniqueCAMax eps (B.state 0)) ∧
    (∃ eps, UniqueCAMax eps (B.state B.r)) ∧
    (∀ i, i+2 ≤ B.r →
      (Y k (B.state (i+1)) - Y k (B.state i)) /
        (X alpha (B.state (i+1)) - X alpha (B.state i)) <
      (Y k (B.state (i+2)) - Y k (B.state (i+1))) /
        (X alpha (B.state (i+2)) - X alpha (B.state (i+1))))

theorem conditional_fixed_level_jumps {k : ℕ} {alpha : ℝ}
    (ha0 : 0 < alpha) (I : FixedLevelInputs k alpha) :
    (∀ j, I.b j ∣ I.b (j+1)) ∧
    ∀ M J : ℕ, ∃ j, J ≤ j ∧ M ≤ omega (I.b (j+1) / I.b j) := by
  have hc : ∀ j, Contact k alpha (I.b j) :=
    fun j => (I.enumeration.2 _).2 ⟨j, rfl⟩
  constructor
  · intro j
    exact I.unique_divides _ _ (I.contact_unique _ (hc j))
      (I.contact_unique _ (hc (j+1))) (I.enumeration.1.monotone (by omega))
  intro M J
  obtain ⟨B, hm, hJ, hU0, hUr, hs⟩ := I.blocks M J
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
  obtain ⟨j, hJj, _, _, _, hcount⟩ := block_absorption B I.b I.enumeration.1 hc
    (fun _ h => h.2.1) he
    (fun j hj => I.unique_divides _ _ (I.contact_unique _ (hc j)) hU0 hj)
    (fun j hj => I.unique_divides _ _ hUr (I.contact_unique _ (hc j)) hj) J hJ
  exact ⟨j, hJj, hm.trans hcount⟩

/-- Faithful conditional integration; existence of the inputs is NOT proved. -/
theorem conditional_fixed_level_target
    (hInputs : ∀ k : ℕ, 1 ≤ k → ∀ alpha : ℝ, 0 < alpha → alpha < 1 →
      Nonempty (FixedLevelInputs k alpha)) : FixedLevelTarget := by
  intro k hk alpha ha0 ha1
  obtain ⟨I⟩ := hInputs k hk alpha ha0 ha1
  exact ⟨I.b, I.enumeration, conditional_fixed_level_jumps ha0 I⟩

#print axioms rho_pos
#print axioms X_lt_of_lt
#print axioms log_caObjective
#print axioms unique_ca_parameter_order
#print axioms global_contact_chain_exclusion
#print axioms prime_set_card_le_omega
#print axioms fresh_prime_dvd_exact_quotient
#print axioms exact_quotient_identity
#print axioms block_state_dvd
#print axioms block_label_dvd_last
#print axioms bracket_enumeration
#print axioms block_absorption
#print axioms conditional_fixed_level_jumps
#print axioms conditional_fixed_level_target
end FixedLevelFaithful
