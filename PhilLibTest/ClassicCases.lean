import PhilLib.Epistemology.FalseLemmas
import PhilLib.Epistemology.CausalKnowledge
import PhilLib.Language.Externalism
import PhilLib.Ethics.Alternatives

/-! Tests separating the motivating inferences from added semantic assumptions. -/
namespace PhilLibTest.ClassicCases
open PhilLib

section Hire
open FalseLemmas FalseLemmas.Job

-- The modal test still passes when there was no actual deduction.
-- case: gettier-one
example (a : World → Prop) : Gettier.JTB (scene a) conclusion actual ∧
    ¬ AcceptedStep (scene a) actual premise conclusion False :=
  ⟨(case_one _).1,fun h => (description_only a False).1.mp h⟩

-- Without full closure, withdrawing the sole accepted step can remove warrant.
-- case: gettier-one
example (takes : Prop) :
    let accepted := fun q => q = conclusion ∧ takes
    let J := fromBasis premise accepted
    SupportsSteps premise accepted J ∧ (J conclusion ∧ conclusion actual ↔ takes) := by
  intro accepted J
  have yes : conclusion actual := rfl
  have no : ¬ premise actual := fun h => by cases h.1
  refine ⟨(least_basis ..).mpr (fun _ => id), ?_, fun t => ⟨.inr ⟨entailment,rfl,t⟩,yes⟩⟩
  rintro ⟨eq | ⟨_,_,t⟩,_⟩
  · exact (no (eq ▸ yes)).elim
  · exact t

-- The inference survives a change to Smith's pocket but its truth does not.
-- case: gettier-one
example (a : World → Prop) :
    let w : World := ⟨.smith,fun | .smith => 9 | .jones => 10⟩
    AcceptedStep (scene a) w premise conclusion True ∧ ¬ Gettier.JTB (scene a) conclusion w :=
  ⟨(vary_count a 9).2.1, fun h => (by decide : (9:Nat) ≠ 10) ((vary_count a 9).2.2.mp h)⟩

-- With no additional alternative the same false basis passes the relevance test.
-- case: gettier-one
example : Relevant (inference (fun _ => False)) ∧ ¬ Clean (inference (fun _ => False)) ∧
    ¬ Relevant (inference (fun _ => True)) :=
  ⟨(relevant_iff _).mpr (fun _ h => h.elim),(case_one _).2,open_alternatives⟩
end Hire

section Ford
open FalseLemmas FalseLemmas.Cities

-- One basis, three accepted disjunctions, just one true at the actual world.
-- case: gettier
example (a : World → Prop) :
    AcceptedStep (scene a) actual World.owns (claim .boston) (selected .boston) ∧
    AcceptedStep (scene a) actual World.owns (claim .barcelona) (selected .barcelona) ∧
    AcceptedStep (scene a) actual World.owns (claim .brestLitovsk) (selected .brestLitovsk) ∧
    ¬ Gettier.JTB (scene a) (claim .boston) actual ∧
    Gettier.JTB (scene a) (claim .barcelona) actual ∧
    ¬ Gettier.JTB (scene a) (claim .brestLitovsk) actual :=
  ⟨(three_inferences a .boston).1.mpr (by decide),
   (three_inferences a .barcelona).1.mpr (by decide),
   (three_inferences a .brestLitovsk).1.mpr (by decide),
   fun h => (by decide : City.barcelona ≠ .boston) ((three_inferences a _).2.mp h),
   (three_inferences a _).2.mpr rfl,
   fun h => (by decide : City.barcelona ≠ .brestLitovsk) ((three_inferences a _).2.mp h)⟩

-- The residual location is possible and its disjunction supported, yet never selected.
-- case: gettier
example (a : World → Prop) :
    Box (scene a).normal (claim .elsewhere) actual ∧
    ¬ AcceptedStep (scene a) actual World.owns (claim .elsewhere) (selected .elsewhere) :=
  ⟨fun _ => Or.inl,fun h => (three_inferences a .elsewhere).1.mp h rfl⟩

-- Every permitted extension contains the lucky belief even under selective transfer.
-- case: gettier
example (J : Epistemology.Analysis World) (h : SupportsSteps World.owns deductions J) :
    J (claim .barcelona) ∧ claim .barcelona actual ∧ ¬ World.owns actual :=
  ⟨(selective_case J h).2.1,(selective_case J h).2.2,(selective_case J h).1.2⟩

-- Relevance alone switches the verdict without changing the supported premise.
-- case: gettier
example : Gettier.Knows (scene (fun _ => False)) (claim .barcelona) actual ∧
    ¬ Gettier.Knows (scene (fun _ => True)) (claim .barcelona) actual :=
  ⟨(knowledge_iff _).mpr fun _ h => h.elim, fun h =>
    (by decide : City.boston ≠ .barcelona) ((knowledge_iff _).mp h ⟨False,True,.boston⟩ trivial id)⟩

-- Rental and ownership can coincide. The coarse world then forgets Brown's location.
-- case: gettier
example : ∃ v : World, v.rental ∧ v.owns ∧ v.location = .barcelona ∧
    collapse v = .ford ∧ Gettier.Ford.conclusion (collapse v) :=
  ⟨⟨True,True,.barcelona⟩,trivial,trivial,rfl,(collapse_preserves _).1.mpr trivial,
    (collapse_preserves _).2.mpr (.inl trivial)⟩
end Ford

section Causal
open CausalKnowledge CausalKnowledge.Event

-- A postmarked letter can link the Barcelona fact to the belief.
-- Disconnect only that first edge to represent reliance on the unrelated ride.
-- case: gettier
example (letter : Prop) :
    let h := {report True True with causes := fun a b =>
      (a = fact ∧ b = middle ∧ letter) ∨ (a = middle ∧ b = formation)}
    TrueBelief h ∧ (Appropriate h ↔ letter) := by
  intro h
  have root : ∀ x, ¬ h.causes x h.fact := by
    rintro _ (⟨_,e,_⟩ | ⟨_,e⟩) <;> cases e
  refine ⟨⟨trivial,trivial⟩,?_,?_⟩
  · intro c
    have p := ((root_iff h root).mp c).2
    apply Classical.byContradiction
    intro n
    have only : formation = fact := p.invariant (fun x => x = fact) (by
      rintro _ _ ⟨(e|e),_⟩ a
      · exact False.elim (n e.2.2)
      · cases a.symm.trans e.1) rfl
    cases only
  · intro l
    exact ⟨⟨trivial,trivial⟩,.inl (.more
      (.edge ⟨.inl ⟨rfl,rfl,l⟩,trivial,fun _ => ⟨trivial,trivial⟩⟩)
      ⟨.inr ⟨rfl,rfl⟩,trivial,fun _ => ⟨trivial,trivial⟩⟩)⟩
end Causal

section Road
open FalseLemmas.Barn

-- Incidental differences can leave every causally salient cue unchanged.
-- case: barn
example : ∃ s : Sight Bool Unit, s.percept true ≠ s.percept false ∧ Reports s true ∧
    ¬ Discriminates s ∧ Discriminates {s with localRisk := False} :=
  ⟨⟨id,fun _ => (),fun _ => True,True⟩,Ne.symm Bool.false_ne_true,trivial,
    fun h => h.2 ⟨trivial,trivial,rfl⟩,trivial,fun h => h.1⟩

-- A new diagnostic cue changes the classification while the facade remains nearby.
-- case: barn
example : ∃ s : Sight Bool Bool, s.localRisk ∧ Reports s true ∧ ¬ Reports s false ∧
    Discriminates s :=
  ⟨⟨id,id,(· = true),True⟩,trivial,rfl,Bool.false_ne_true,rfl,fun h => Bool.false_ne_true h.2.1⟩
end Road

section Twins
open Language.Externalism Water

-- Agreement about the appearance of all samples hides a difference picked up by chemistry.
-- case: twin-earth
example (m : Use → Bool) : Twins (usage chemistry m) ∧ ¬ Twins (usage (fun _ => ()) m) :=
  ⟨(twin_iff _ _).mpr (by decide),fun h => (twin_iff _ _).mp h rfl⟩

-- The extension difference alone is compatible with using a constant meaning code.
-- case: twin-earth
example : let p := usage chemistry (fun _ => ())
    Internal p ∧ Twins p ∧ ¬ Fixes p :=
  ⟨fun _ _ _ => rfl,(twin_iff _ _).mpr (by decide),fun h =>
    (chemical_variation _ h).elim fun _ ⟨_,_,ne⟩ => ne rfl⟩
end Twins

section Black
open Agency

-- Both devices leave the actual action alone. Only the second misses an adverse signal.
-- case: frankfurt
example : let reliable := monitored Bool.not
    let misses := monitored (fun _ => false)
    Unblocked reliable ∧ Unblocked misses ∧ ¬ Alternative reliable ∧ Alternative misses :=
  ⟨rfl,rfl,fun h => Bool.false_ne_true ((missed_alarm_iff _ rfl).mp h).symm,
    (missed_alarm_iff _ rfl).mpr rfl⟩

-- Preserve both attributions while requiring only an alternative route.
-- case: frankfurt
example : ∃ r : Attribution, r openChoice ∧ r standby ∧ Comparison.Implies r RouteAlternative ∧ ¬ PAP r := by
  obtain ⟨r,h,s,p⟩ := routes_compatible
  exact ⟨r,h,s.mp h,p,fun a => standby_trilemma.impossible r a h s⟩
end Black
end PhilLibTest.ClassicCases
