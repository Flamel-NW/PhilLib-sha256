import PhilLib.Science.Ravens

/-! Regression tests for Hempel's paradox and the white-shoe comparison. -/

open PhilLib Comparison Ravens Ravens.Observation Confirmation

/-- A black raven gives the intended positive instance. -/
example {r : Rule Observation} (h : Positive r) : r ravensBlack blackRaven :=
  h _ _ (.inl rfl) (.inl rfl)

/-- The white shoe supports the original conditional through its contrapositive. -/
example {r : Rule Observation} (p : Positive r) (i : Invariant r) :
    r ravensBlack whiteShoe :=
  contrapositive_support p i _ _ (by simp [ravensBlack]) (by simp [ravensBlack])

/-- Contraposition alone suffices for the conflict with the proposed irrelevance rule. -/
example : Conflict (fun r => Positive r ∧ ContrapositiveInvariant r) (Irrelevant ravensBlack) :=
  (contraposition_trilemma ravensBlack whiteShoe
    (by simp [ravensBlack]) (by simp [ravensBlack])).combine

/-- Even a rule excluding counterexamples can support the white shoe while
withholding support from the black shoe when only contraposition is required. -/
example : ∃ r : Rule Observation, Positive r ∧ ContrapositiveInvariant r ∧
    ExcludesCounterexamples r ∧ r ravensBlack whiteShoe ∧ ¬ r ravensBlack blackShoe := by
  obtain ⟨p, i, e⟩ := matching_properties (A := Observation)
  exact ⟨matching, p, i, e, matching_least p i _ _ (by simp [matching, ravensBlack]),
    by simp [matching, ravensBlack]⟩

/-- A domain containing only black objects retains the pointwise conflict even
though no observation can positively instantiate the contrapositive. -/
example :
    let h : Law Bool := ⟨fun b => b = true, fun _ => True⟩
    Trilemma Positive Invariant (Irrelevant h) ∧
      ¬ Trilemma Positive ContrapositiveInvariant (Irrelevant h) := by
  intro h
  refine ⟨(pointwise_trilemma_iff h).mpr ⟨false, by simp [h]⟩, ?_⟩
  intro t
  obtain ⟨_, _, nb⟩ := (contraposition_trilemma_iff h).mp t
  exact nb trivial

/-- The characterization permits positive evidence even if the observed object
is black and neither presentation has that object as a positive instance. -/
example {r : Rule Observation} (p : Positive r) (i : Invariant r)
    (ex : ExcludesCounterexamples r) :
    r ravensBlack blackShoe ∧ ¬ r ravensBlack whiteRaven := by
  refine ⟨black_shoe_support p i, ?_⟩
  rw [((material_characterization r).mp ⟨p, i, ex⟩) ravensBlack whiteRaven]
  simp [ravensBlack, Law.holds]

/-- Even the two principles that permit positive instances but rule out
positive support by non-ravens have a common interpretation. -/
example : Compatible Positive (Irrelevant ravensBlack) :=
  (hempel_trilemma ravensBlack whiteShoe (by simp [ravensBlack]) (by simp [ravensBlack])).pr

/-- A favorable association permits local Bayesian agreement. -/
example :
    let t : Table := ⟨2, 1, 1, 2, by decide, by decide, by decide⟩
    Compatible (fun r => Positive r ∧ Invariant r) (Agrees t) := by
  intro t
  exact (compatibility_iff_raises t).mpr (by simp [Raises, t])

/-- A neutral update yields a conflict even with contingent observations. -/
example : ∃ t, Admissible t ∧ 0 < t.b + t.d ∧
    Conflict (fun r => Positive r ∧ Invariant r) (Agrees t) := by
  obtain ⟨t, ha, hh, hn, _⟩ := neutral_update
  exact ⟨t, ha, hh, nonraising_conflict t hn⟩
