module

public import CAContactExistence
public import CAEventualSlope
public import CASimpleTransitions

public section

/-! Integrated original target. Exactly two mathematical dependencies remain
in this interface; neither is asserted to have been proved in Lean. In particular,
the sized clean-block dependency is stronger than the Maynard input alone. -/
noncomputable section
namespace FixedLevelFaithful

theorem block_label_fresh_at {Allowed : ℕ → Prop} (B : CleanPrimeBlock Allowed)
    (j : Fin B.r) : ∀ i : ℕ, i ≤ j.val → ¬ B.label j ∣ B.state i := by
  intro i
  induction i with
  | zero => intro _; exact B.fresh j
  | succ i ih =>
    intro hij hdiv
    let ii : Fin B.r := ⟨i, by omega⟩
    rw [B.step ii] at hdiv
    rcases (B.prime j).dvd_mul.mp hdiv with h | h
    · exact ih (by omega) h
    · have heq := (Nat.prime_dvd_prime_iff_eq (B.prime j) (B.prime ii)).mp h
      have hi := congrArg Fin.val (B.distinct heq)
      dsimp [ii] at hi
      omega

/-- Fixed width is chosen before demanding arbitrarily large prime labels and
starting states. The local size estimate is explicit; no slope is assumed. -/
@[expose] def CofinalSizedCleanBlocks : Prop :=
  ∀ M : ℕ, ∃ H : ℝ, 0 ≤ H ∧ ∀ P A : ℕ, ∃ B : CleanPrimeBlock D,
    M ≤ B.r ∧ A ≤ B.state 0 ∧
    (∀ i : Fin B.r, P ≤ B.label i) ∧ StrictMono B.label ∧
    (∀ i j : Fin B.r, (B.label j : ℝ)-(B.label i : ℝ) ≤ H) ∧
    (∀ i : Fin B.r, Real.log (B.state i.val : ℝ) ≤ 5*(B.label i : ℝ))

theorem reducedInputs_of_growth_and_sized_blocks {k : ℕ} {alpha : ℝ}
    (hk : 1 ≤ k) (ha0 : 0 < alpha) (ha1 : alpha < 1)
    (hgrowth : SublinearContactGrowth k alpha) (hblocks : CofinalSizedCleanBlocks) :
    Nonempty (ReducedFixedLevelInputs k alpha) := by
  obtain ⟨b, hb⟩ := contactEnumeration_of_sublinear hk ha0 hgrowth
  refine ⟨⟨b, hb, (fun n hn => contact_unique hk ha0 ha1 hn), ?_⟩⟩
  intro M J
  obtain ⟨H, hH, hB⟩ := hblocks M
  obtain ⟨P, hP⟩ := eventually_local_slope_strict hk ha0 ha1 hH
  obtain ⟨B, hr, hJ, hlabels, hinc, hgap, hsize⟩ := hB P (b J)
  refine ⟨B, hr, hJ, ?_⟩
  intro i hi
  let ip : Fin B.r := ⟨i, by omega⟩
  let iq : Fin B.r := ⟨i+1, by omega⟩
  have hn : 1 < B.state i := by have := (B.allowed i (by omega)).2; omega
  have hstep1 : B.state (i+1) = B.state i*B.label ip := B.step ip
  have hstep2 : B.state (i+2) = B.state i*B.label ip*B.label iq := by
    calc B.state (i+2) = B.state (i+1)*B.label iq := B.step iq
         _ = _ := by rw [hstep1]
  change slope k alpha (B.state i) (B.state (i+1)) <
    slope k alpha (B.state (i+1)) (B.state (i+2))
  rw [hstep2, hstep1]
  exact hP (B.state i) (B.label ip) (B.label iq) (hlabels ip) hn (B.prime ip)
    (B.prime iq) (hinc (by simp [ip, iq]))
    (block_label_fresh_at B ip i le_rfl)
    (block_label_fresh_at B iq i (by dsimp [iq]; omega)) (hgap ip iq) (hsize ip)

/-- The conclusion is the original theorem, with all quantifiers unchanged.
Growth and the actual sized clean-block construction remain explicit inputs. -/
theorem fixed_level_of_growth_and_sized_clean_blocks
    (hgrowth : ∀ k : ℕ, 1 ≤ k → ∀ alpha : ℝ, 0 < alpha → alpha < 1 →
      SublinearContactGrowth k alpha)
    (hblocks : CofinalSizedCleanBlocks) : FixedLevelTarget := by
  apply conditional_target_reduced
  intro k hk alpha ha0 ha1
  exact reducedInputs_of_growth_and_sized_blocks hk ha0 ha1
    (hgrowth k hk alpha ha0 ha1) hblocks

/-- Even before the clean-block construction, consecutive contacts divide.
Only the elementary growth estimate is still needed for this conclusion. -/
theorem contact_enumeration_and_divisibility {k : ℕ} {alpha : ℝ}
    (hk : 1 ≤ k) (ha0 : 0 < alpha) (ha1 : alpha < 1)
    (hgrowth : SublinearContactGrowth k alpha) :
    ∃ b : ℕ → ℕ, ContactEnumeration k alpha b ∧ ∀ j, b j ∣ b (j+1) := by
  obtain ⟨b, hb⟩ := contactEnumeration_of_sublinear hk ha0 hgrowth
  refine ⟨b, hb, ?_⟩
  intro j
  exact unique_ca_divisibility
    (contact_unique hk ha0 ha1 ((hb.2 _).mpr ⟨j, rfl⟩))
    (contact_unique hk ha0 ha1 ((hb.2 _).mpr ⟨j+1, rfl⟩))
    (hb.1.monotone (by omega))

end FixedLevelFaithful
