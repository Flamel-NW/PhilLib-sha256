import PhilLib.Language.InferentialRole
import PhilLib.Language.Tarski
import PhilLib.Language.Implicature

/-! Tests for recursive semantics, named truth, acts and stronger alternatives. -/

namespace PhilLibTest.LanguageCompletion

open PhilLib PhilLib.Comparison PhilLib.ManyValued PhilLib.Language

section Conditions

open TruthConditions

-- The all-yes record cannot represent classical sentence truth at a sampled world.
example : ¬ ∃ v, Fits (⟨fun _ => True, fun _ _ => True⟩ : Record Unit Unit) v := by
  intro h
  have bad := ((interpretable_iff _).mp h () trivial).1 (.atom ())
  exact bad.mp trivial trivial

-- Complete lack of observations leaves opposite lexica open.
example : ∃ v u, v ≠ u ∧
    Fits (⟨fun _ => False, fun _ _ => True⟩ : Record Unit Unit) v ∧
    Fits (⟨fun _ => False, fun _ _ => True⟩ : Record Unit Unit) u := by
  refine ⟨fun _ _ => True, fun _ _ => False, ?_, fun _ h => False.elim h, fun _ h => False.elim h⟩
  exact fun h => Eq.mp (congrFun (congrFun h ()) ()) trivial

example (v : Unit → Intension Bool) :
    ∀ u, Fits ⟨fun _ => True, fun w p => content v p w⟩ u → u = v :=
  (unique_iff () _ v (fun _ _ _ => Iff.rfl)).mpr (fun _ => trivial)

end Conditions

section Roles

open InferentialRole

example (v : Unit → Intension Bool) :
    ¬ Implies (SameTruth (TruthConditions.content v))
      (SameRole (⟨Eq, fun _ => rfl, fun _ _ _ h e => h.trans e⟩ : Practice (Formula Unit))) :=
  not_implies_iff.mpr (sound_strict v).converseFails

example (r : Practice Bool) :
    SameRole r (true, false) ↔ ∀ x, r.allows x true ↔ r.allows x false :=
  represented_role r _

-- A local practice permits the truth of an atom to be inferred from its excluded middle.
example : ¬ Sound localPractice (TruthConditions.content readings) :=
  fun h => not_implies_iff.mpr complete_strict.converseFails (sound_transfer h)

end Roles

section NamedTruth

open TruthConditions FixedPointTruth RevisionTruth Tarski

-- An interpretation that falsely calls every sentence true fails on a contradiction.
example (v : Unit → Prop) : ¬ Adequate v (fun _ => True) := by
  intro h
  have n := ((clauses_iff v _).mp h).1.1 (.atom ())
  exact n.mp trivial trivial

example (Γ : Semantics.Theory (Formula Bool)) :
    (hierarchy Bool).Conservative Γ ((hierarchy Bool).image Γ) := conservative _

example (p : Formula Unit) (h : Formula Unit → Prop) (v : Unit → Prop) :
    run (typed v) h 3 p ↔ satisfies v p :=
  Iff.of_eq (congrFun (revision_one v _) p)

-- At a typed level even a compound containing negation is grounded.
example (p : Formula Unit) (v : Unit → Prop) : Grounded (typed v) (.neg p) := by
  unfold Grounded
  rw [least_typed]
  exact Classical.em _

example : Truth.Gap (least exampleScheme .liar) :=
  liar_gap _ rfl

example (h : Name → Prop) : ¬ Stable exampleScheme h .liar :=
  unstable exampleScheme rfl h

example (h : Name → Prop) (k : Nat) :
    run exampleScheme h (k+2) .liar ↔ run exampleScheme h k .liar := by
  rw [alternates exampleScheme (i := .liar) rfl, alternates exampleScheme (i := .liar) rfl]
  exact ⟨fun a => Classical.byContradiction a, fun a n => n a⟩

example : ¬ Grounded exampleScheme .teller :=
  fun g => (teller exampleScheme (i := .teller) rfl).2
    (uniform_agreed _ _ (grounded_uniform _ _ g))

example : Strict (Grounded exampleScheme) (Runwise exampleScheme) :=
  ⟨(grounded_uniform _).trans ((uniform_agreed _).trans (agreed_runwise _)),
    ⟨.excluded, agreed_runwise _ _ (uniform_agreed _ _ excluded_case.1), excluded_case.2⟩,
    grounded_strict.witness⟩

-- No finite uniform cutoff across the entire hierarchy of reports.
example (n : Nat) : ¬ (stage reports n n).pos :=
  fun a => Nat.lt_irrefl n ((report_stage _ _).mp a)

example (i : Nat) : (least reports i).pos :=
  ⟨i+1, (report_stage (i+1) i).mpr (Nat.lt_succ_self i)⟩

end NamedTruth

section Acts

open SpeechActs

example : Felicitous (directive False true) ⟨.request, done⟩ ∧
    ¬ Felicitous (directive False true) ⟨.command, done⟩ :=
  ⟨⟨trivial, trivial, trivial⟩, fun h => h.2.1.2⟩

example : Satisfied (undertaking False true) ⟨.promise, done⟩ ∧
    ¬ Sincere (undertaking False true) ⟨.promise, done⟩ :=
  ⟨rfl, id⟩

open Gettier.Ford Gettier.Ford.World in
example : ¬ (∀ u, scene.relevant barcelona u → u = barcelona ∨ scene.belief barcelona u) :=
  fun h => not_known (((norms_iff barcelona scene).mpr h conclusion).mpr
    ⟨lucky_truth.1, lucky_truth.2.1⟩)

end Acts

section Quantity

open Implicature

example : ¬ Settled allDo unsure :=
  fun h => uncertainty.2.1 (((opinionated_iff _ _).mp h).mp (uncertainty.1.2 _ (.inl rfl) competitors.1))

example : Strict (fun s => Choice someDo (fun q => q = allDo) (Believes s))
    (fun s => Choice someDo (fun _ => False) (Believes s)) :=
  relevance_strict competitors.1 ⟨both, fun _ => trivial⟩

example : Conflict (fun s => Believes s someDo ∧ Strong allDo s) (Strong someNotAll) :=
  symmetry_trilemma.combine

-- The stronger conclusion can fail in actuality when the speaker is mistaken.
example : Strong allDo (certain one) ∧ allDo both := by
  refine ⟨?_, fun _ => trivial⟩
  rintro _ rfl h
  exact Bool.false_ne_true (h false)

end Quantity
end PhilLibTest.LanguageCompletion
