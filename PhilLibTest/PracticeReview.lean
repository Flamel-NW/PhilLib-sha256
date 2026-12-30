import PhilLib.Action.Descriptions
import PhilLib.Aesthetics.Standing
import PhilLib.Ethics.Reparation
import PhilLib.Ethics.Rescue
import PhilLib.Metaethics.Partial
import PhilLib.Social.Domain

/-! Changes of domain and competing readings of the same examples. -/

namespace PhilLibTest.PracticeReview
open PhilLib Comparison

section
open Intention
example : ¬ unnoticed.foreseen .alert := fun h => h.elim (· rfl) id
example : lamp.foreseen .alert ∧ ¬ Intended lamp .alert :=
  ⟨trivial,fun h => (plan_iff True .alert).mp ((same_plan True _).mpr h) rfl⟩
example : Equivalent (Intended unnoticed) unnoticed.foreseen :=
  (foresight_iff False).mpr id
example : ¬ Equivalent (Intended (switchCase True)) (switchCase True).foreseen :=
  fun h => (foresight_iff True).mp h trivial
end

section
open Deontic
example : ¬ DetachAt Chisholm.rank (false,false) (fun x => ¬ Chisholm.go x) :=
  (dyadic_tell _ _ _ _ Chisholm.dyadic_consistent).2
example : ¬ ∀ p, DetachAt Chisholm.rank (false,false) p :=
  fun h => (dyadic_tell _ _ _ _ Chisholm.dyadic_consistent).2 (h _)
example : ∀ p, DetachAt (fun _ b : Bool => if b then 0 else 1) true p :=
  (unrestricted_iff _ _).mpr (by
    intro v h
    have e := h.2 true trivial
    cases v <;> simp_all)
end

section
open Complaints
example : Accept (loss crossing) false ∧ ¬ Count crossing false :=
  ⟨equal_peak _ _,fun h => (by decide : ¬ 2 ≤ 1) ((count_iff _ _).mp h true)⟩
example : Count crossing true :=
  (count_iff _ _).mpr (by intro a; cases a <;> decide)
example (r : Rescue) (h : r.size true = r.size false) : Count r false :=
  ((numbers_iff r).mpr h false).mpr (equal_peak _ _)
end

section
open MoralClaims
example : Gap (assertion (fun _ => none)) := ⟨(),trivial,rfl⟩
example : ¬ ActualError (assertion (fun _ => none)) := fun h => by cases h.2 ()
example : ActualError (assertion (fun s => if s then some false else none)) :=
  ⟨fun _ => ⟨trivial,trivial⟩,fun _ => rfl⟩
example : ¬ Error (assertion (fun s => if s then some false else none)).data := by
  intro h
  obtain ⟨_,e⟩ := h.1.2 false ()
  cases e
end

section
open SocialChoice
example {A V : Type} (f : Welfare V A) (h : PairIndependence f) : IIA f :=
  (strict_iia_iff f).mpr h
example : Separates (BothBits false true) (OneBit false true) :=
  weak_iia.converseFails
example : ¬ ∃ a, Peaks a Condorcet.cyclic :=
  fun ⟨a,h⟩ => Condorcet.not_transitive (fun _ _ _ => (peaks_order a _ h).trans)
end

section
open Art
example : Historical loan true :=
  .later (.first (w := false) rfl) ⟨by decide,(),trivial,rfl⟩
example : ¬ Closed loan (Historical (screened loan visitor)) := by
  obtain ⟨w,u,v⟩ := standing_strict.converseFails
  exact fun h => v (((preservation_iff loan visitor).mpr h w).mpr u)
example : Taste.Among (fun b => b = true) (id : Bool → Bool) :=
  fun _ _ a b => a.trans b.symm
end

end PhilLibTest.PracticeReview
