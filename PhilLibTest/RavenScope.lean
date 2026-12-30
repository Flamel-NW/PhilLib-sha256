import PhilLib.Science.RavenScope

/-! Regression checks on qualitative profiles, shared samples and conditioning. -/

open PhilLib Comparison Confirmation Ravens Ravens.Scope Ravens.Observation

-- The two observations have identical predicate values. The weak package
-- allows different support verdicts about them, even for the same law.
example :
    let h : Law Bool := ⟨fun _ => False, fun _ => True⟩
    Compatible Weak (fun r => Equivalent (r h) (fun x => x = true)) ∧
      ¬ Compatible Full (fun r => Equivalent (r h) (fun x => x = true)) := by
  intro h
  constructor
  · apply (weak_profiles h _).mpr
    simp [Implies, matching, h, Law.holds]
  · intro k
    have bad := (full_profiles h _).mp k false
    simp [h, Law.holds] at bad

-- A joint profile can fit the weak package and still fail full invariance.
example :
    let s : Sample := ⟨6, 2, 4, 1, 1, 1, 1, by decide, by decide⟩
    RavenNeutral s ∧ WeakFit s ∧ ¬ FullFit s := by
  intro s
  exact ⟨by unfold RavenNeutral; decide,
    (weak_fit_iff s).mpr (by simp only [supports_iff]; decide),
    fun h => full_conflict.incompatible ⟨s, by unfold RavenNeutral; decide, h⟩⟩

-- Full agreement is also possible. In the witness the three satisfiers
-- each have posterior 4/5 against the same prior of 3/4.
example :
    let s : Sample := ⟨4, 4, 4, 1, 1, 1, 1, by decide, by decide⟩
    FullFit s ∧ ¬ RavenNeutral s := by
  intro s
  simp only [full_fit_iff s, weak_fit_iff s, supports_iff, RavenNeutral]
  decide

-- Agreement on the white shoe alone cannot enforce agreement on the black raven.
example :
    let s : Sample := ⟨2, 3, 7, 1, 1, 1, 1, by decide, by decide⟩
    Compatible (fun r => Positive r ∧ Invariant r) (Agrees (s.table whiteShoe)) ∧
      Raises (complement (s.table blackRaven)) ∧ ¬ WeakFit s := by
  intro s
  refine ⟨(compatibility_iff_raises _).mpr (by unfold Raises; decide), ?_⟩
  rw [weak_fit_iff s]
  simp only [Supports, Raises]
  decide

-- An equality of conditional frequencies gives neutrality in both directions.
example :
    let s : Sample := ⟨6, 3, 3, 1, 1, 1, 1, by decide, by decide⟩
    RavenOnly s ∧ Neutral whiteShoe s ∧ ¬ Raises (complement (s.table whiteShoe)) := by
  intro s
  have h : RavenNeutral s ∧ Neutral blackShoe s := by unfold RavenNeutral Neutral; decide
  exact ⟨neutrality_strict.forward s h, ((joint_neutrality s).mp h).1, by unfold Raises; decide⟩

-- Single deletion removes sufficiency even when all sample conditions remain mandatory.
example (i : Bool) :
    ¬ ImpliesUnder (fun _ => True)
      (omitOne (pairFamily RavenNeutral (Neutral blackShoe)) i) RavenOnly :=
  not_impliesUnder_iff.mpr (neutrality_minimal.remove i)

-- Adjoining denial converts this pair into a minimal inconsistent triple.
example : MinimalConflict (fun _ => True)
    (tripleFamily RavenNeutral (Neutral blackShoe) (fun s => ¬ RavenOnly s)) :=
  minimalSufficient_iff_minimalConflict.mp neutrality_minimal

-- Conditioning leaves the evidence cells intact and changes the alternatives.
example (s : {s : Sample // 0 < s.yesWhiteShoe}) :
    (nonblackTable s).a = (s.val.table whiteShoe).a ∧
    (nonblackTable s).c = (s.val.table whiteShoe).c ∧
    Raises (nonblackTable s) :=
  ⟨rfl, rfl, prediction_strict.forward _ (nonblack_predicts s)⟩

-- On a single sample the same final observation of a white shoe gives
-- opposite updates from the unrestricted and selected priors.
example :
    let s : Sample := ⟨7, 3, 2, 1, 1, 1, 1, by decide, by decide⟩
    let t : {s : Sample // 0 < s.yesWhiteShoe} := ⟨s, by decide⟩
    Raises (complement (s.table whiteShoe)) ∧ Raises (nonblackTable t) := by
  intro s t
  exact ⟨by unfold Raises; decide, prediction_strict.forward _ (nonblack_predicts t)⟩

-- Every object category can be observed even when selecting a nonblack
-- object already refutes the hypothesis, outside the conditioning theorem.
example : ∃ s : Sample, s.yesWhiteShoe = 0 ∧ 0 < s.noWhiteShoe ∧ ¬ Supports s whiteShoe := by
  let s : Sample := ⟨1, 1, 0, 1, 1, 1, 1, by decide, by decide⟩
  exact ⟨s, rfl, by decide, by rw [supports_iff]; decide⟩
