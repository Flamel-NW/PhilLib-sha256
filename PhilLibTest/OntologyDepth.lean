import PhilLib.Metaphysics.BinaryParts
import PhilLib.Metaphysics.StageGrowth
import PhilLib.Mind.JointReference
import PhilLib.Mind.RealizationLaws
import PhilLib.Religion.Indifference

/-!
# Boundary checks for the source reassessment
-/

namespace PhilLib.OntologyDepthTest
open Comparison

section
open TemporalOntology Inventory Quantified

example : ¬ Fresh beforeLimit atLimit := by
  intro h
  obtain ⟨x,_,n⟩ := h none
  exact n (some x) trivial (Nat.le_refl x)

example : ¬ Compatible (Fresh (D := Bool) earlier) Eternalism :=
  fresh_conflict.incompatible

example (m : Model Bool Bool) :
    (Increasing earlier m.counts ∧ Fresh earlier m) ↔ ProperGrowth earlier m := by
  apply predecessor_iff
  rintro (_ | _)
  · exact .inl fun _ e => Bool.false_ne_true e.2
  · exact .inr ⟨false,⟨rfl,rfl⟩,fun _ e => .inl e.1⟩

example : ∃ m : Model Bool Bool, Growing earlier m ∧ ¬ Fresh earlier m := by
  obtain ⟨m,g,n⟩ := fresh_strict.converseFails
  exact ⟨m,g,fun f => n ⟨g,f⟩⟩
end

section
open Mereology BinaryParts

example : Proper part [false,true] [false] := child [false] true

example : ¬ Overlap part [false,false] [false,true,false] :=
  separated [false] [false] true

example : Gunk part [] := fun x _ => atomless x

example : WeakSupplementation part := weak_of_strong part order supplemented

example {w : Address} (h : Fusion part (fun y => ∃ b, y = [b]) w) : w = [] :=
  fusion_unique part order supplemented h (split [])
end

section
open FolkTheory

example : Refers false partialTuple := partial_gap.1

example : ¬ JointRefers false partialTuple :=
  fun h => partial_gap.2 ((all_iff false _).mp h true)

example : ¬ JointRefers true partialTuple :=
  fun h => partial_gap.2 ((all_iff true _).mp h true)

example (p : Prop) : JointRefers () (fixed p) :=
  (single_iff () _).mpr ⟨true,fixed_denotes p⟩

example : ¬ UniqueRealization partialTuple :=
  fun h => partial_gap.2 ((all_iff false _).mp ((joint_iff false _).mpr h) true)
end

section
open MindBody

example : LocalRealized splitKinds (fun _ => ()) := (single_iff _).mpr split_realized

example : LocalLaws splitKinds id := by
  intro x p h _
  refine ⟨some x,⟨x,rfl⟩,fun y e => ?_⟩
  exact ⟨fun _ => .inl h, fun _ => .inr (congrArg some (show y = x from e).symm)⟩

example : ¬ LocalLaws splitKinds (fun _ => ()) := no_uniform

example : ¬ Disjunctive splitKinds := fun d =>
  no_uniform ((disjunctive_iff (fun _ => ()) ⟨splitKinds,d⟩).mpr
    ((single_iff _).mpr split_realized))

example : Disjunctive coinstantiated := by
  rintro f ⟨p,h⟩ hp
  exact ⟨p,hp p h,fun _ => ⟨fun a => ⟨p,h,a⟩,fun ⟨_,_,a⟩ => a⟩⟩

example : LocalRealized duplicates id := by
  intro x p _ a
  exact ⟨true,rfl,.inl rfl,fun y e _ => (show y = x from e).symm ▸ a⟩

example : ¬ LocalRealized duplicates (fun _ => ()) :=
  fun h => duplicate_gap.2 (realization_determines _ ((single_iff _).mp h))
end

section
open Evil

example : Specific (contest true false) ∧ ¬ Against (pooled (contest true false)) :=
  ⟨(contest_iff _ _).1.mpr rfl,fun h => Bool.false_ne_true ((contest_iff _ _).2.mp h)⟩

example : ¬ Specific (contest false true) ∧ Against (pooled (contest false true)) :=
  ⟨fun h => Bool.false_ne_true ((contest_iff _ _).1.mp h),(contest_iff _ _).2.mpr rfl⟩

example (m : Alternatives) (h : Neutral m) : Specific m ↔ Against (pooled m) :=
  neutral_iff ⟨m,h⟩

example : Against (pooled (contest true true)) :=
  both_against _ ⟨(contest_iff _ _).1.mpr rfl,by simp [contest,Design.Beats]⟩
end

end PhilLib.OntologyDepthTest
