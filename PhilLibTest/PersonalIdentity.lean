import PhilLib.Metaphysics.PersonalIdentity

open PhilLib PhilLib.PersonalIdentity

example : ¬ Frame.Transitive (fun i j : Nat => j = i + 1) :=
  fun h => Nat.one_ne_zero (Nat.succ.inj (h 0 1 2 rfl rfl))

example : ¬ Fission Split.date (UniqueAt Split.date (Continuous Split.fork)) :=
  unique_excludes_fission _ _

example : Comparison.Conflict (fun c => Split.SingleStage c ∧ Split.Sufficient c) Split.Branches :=
  Split.fission_trilemma.combine

example : ¬ Frame.Transitive DelayedSplit.unique := by
  obtain ⟨h, k, hn⟩ := DelayedSplit.local_failure
  exact fun ht => hn (ht _ _ _ h k)

example : ¬ Comparison.Implies (Pairs (Continuous DelayedSplit.link))
    (Pairs DelayedSplit.unique) :=
  Comparison.not_implies_iff.mpr DelayedSplit.unique_strict.converseFails
