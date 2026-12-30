import PhilLib.Metaphysics.FissionScope

/-! Regression clients for the distinct scopes of sufficiency and necessity. -/

open PhilLib PhilLib.PersonalIdentity PhilLib.PersonalIdentity.FissionScope PhilLib.Comparison

example : ¬ Fits Fusion.time Fusion.merge := by
  intro h
  apply (fits_local Fusion.time _ h).2
  exact ⟨some true, some false, none, by decide, rfl, by decide,
    ⟨by decide, rfl⟩, ⟨by decide, rfl⟩⟩

example : ¬ Exact Split.date (Continuous Split.fork) := by
  rintro ⟨p, s, h, _⟩
  exact excludes_fission s h Split.branches

example : Fits DelayedSplit.date DelayedSplit.unique ∧
    ¬ Exact DelayedSplit.date DelayedSplit.unique := by
  refine ⟨Delayed.fits_unique, ?_⟩
  rintro ⟨p, _, h, complete⟩
  exact DelayedSplit.no_identity_representation p fun a b lt => ⟨h a b, complete a b lt⟩

example : Exact id (Continuous (fun a b : Nat => b = a + 1)) := by
  apply (adjacent_fits id ⟨_, fun _ _ h => h⟩).mp
  exact ⟨fun _ _ => True, fun _ _ e _ => e, fun _ _ _ => rfl⟩

example {S : Type} (d : S → Nat) (R : Relation S) (step : Adjacent d R) :
    Fits d R ↔ Local d R :=
  (adjacent_fits d ⟨R, step⟩).trans (adjacent_exact d ⟨R, step⟩).symm

example : Compatible (restrict (Adjacent TwoDates.time) (fun R => ¬ Fission TwoDates.time R))
    (restrict (Adjacent TwoDates.time) (fun R => ¬ Merger TwoDates.time R)) :=
  TwoDates.independent.both

example : ¬ Adjacent Crossed.time Crossed.links :=
  fun h => (by decide : Crossed.time 1 ≠ Crossed.time 0 + 1) (h _ _ (.inl ⟨rfl, rfl⟩))

example : ¬ Fits Crossed.time (Continuous Crossed.links) :=
  fun h => Crossed.conflict.incompatible ((fits_continuous _ _).mpr h)

example : ¬ Implies (fun R => Local Crossed.time (Continuous R)) (Fits Crossed.time) :=
  fun imp => Crossed.conflict.incompatible (imp Crossed.links Crossed.no_rivals)

example (i : Fin 4) : SeparatesUnder (Single Crossed.time)
    (omitOne Crossed.demand i) (Crossed.demand i) :=
  Crossed.minimal.removalWitness i

example (keep : Fin 4 → Prop) :
    RealizableUnder (Single Crossed.time) (jointOn Crossed.demand keep) ↔ ∃ i, ¬ keep i :=
  Crossed.minimal.realizable_iff keep

example : ¬ EquivalentUnder (Forward Skipped.time) (Fits Skipped.time)
    (fun R => Exact Skipped.time (Continuous R)) := by
  obtain ⟨R, fits, notExact⟩ := Skipped.incomplete
  exact fun equal => notExact ((equal R).mp fits)

example (d : Fin 3 → Nat) (C : Relation (Fin 3)) (f : Forward d C) (ok : Local d C) :
    Fits d C := by
  apply Classical.byContradiction
  intro bad
  obtain ⟨x, y, a, b, _, xy, ax, ay, bx, by', ab⟩ := four_needed f ok bad
  omega

example : ¬ ImpliesUnder (Forward SmallCrossed.time)
    (fun C => Local SmallCrossed.time (Continuous C)) (Fits SmallCrossed.time) :=
  fun h => SmallCrossed.conflict.incompatible
    (h ⟨SmallCrossed.links, SmallCrossed.forward⟩ SmallCrossed.no_rivals.2)

example : ¬ Adjacent SmallCrossed.time SmallCrossed.links :=
  fun step => (by decide : SmallCrossed.time 3 ≠ SmallCrossed.time 0 + 1)
    (step 0 3 (.inl ⟨rfl, .inr rfl⟩))
