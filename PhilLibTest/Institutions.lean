import PhilLib.Politics.Liberties
import PhilLib.Politics.Distribution
import PhilLib.Politics.Entitlement
import PhilLib.Law.Interpretation
import PhilLib.Law.Validity
import PhilLib.Aesthetics.Art
import PhilLib.Aesthetics.Judgment
import PhilLib.PhilosophyOfMathematics.Access
import PhilLib.PhilosophyOfMathematics.Calculus
import PhilLib.PhilosophyOfMathematics.Positions
import PhilLib.PhilosophyOfMathematics.Predecessor
import PhilLib.PhilosophyOfMathematics.Witnesses

/-!
# Checks on interpretation, classification and mathematical practice
-/
namespace PhilLib.InstitutionsTest
open Comparison

section
open Civic
example : Equal (fun _ : Bool => fun _ : Unit => False) := fun _ _ => rfl

example : ¬ Scheme (fun _ : Unit => True) (fun _ : Bool => fun _ => False) :=
  fun h => h.2 false () trivial

example : Overlap (Eq (α := Bool)) := fun i => ⟨i,rfl⟩

example : ¬ Common (Eq (α := Bool)) :=
  fun ⟨_,h⟩ => Bool.false_ne_true ((h false).trans (h true).symm)

example : Separates Basic (fun p => SocialChoice.Sen.LewdRight p.2) :=
  decisive_independent.leftOnly

example : ¬ Compatible (fun p : Polity => Basic p ∧ SocialChoice.Sen.LewdRight p.2 ∧
    SocialChoice.Sen.PrudeRight p.2) (fun p => Basic p ∧ SocialChoice.Sen.Pareto p.2) :=
  both_rights_conflict.incompatible
end

section
open Fairness
example : Beats baseline ⟨False,True,(100,100)⟩ := .inl ⟨trivial,id⟩

example : Beats baseline ⟨True,False,(100,100)⟩ :=
  .inr (.inl ⟨⟨trivial,trivial⟩,trivial,id⟩)

example : ¬ Chosen (fun x => x = baseline ∨ x = improved) baseline :=
  fun h => equality_conflict.incompatible ⟨baseline,h,.inl rfl,rfl⟩

example : Equivalent (Same (Nat.succ,Nat.succ)) (fun p => p.1 = p.2) :=
  (currency_iff _).mpr ⟨rfl,fun _ _ => Nat.succ.inj⟩

example : Same (fun x => 2*x,id) (1,2) := rfl
end

section
open Title
example : Entitled false True [⟨false,true,True⟩] true :=
  .move (ts := []) (t := ⟨false,true,True⟩) (.acquire trivial) trivial

example : ¬ Title.Valid (⟨false,False,[⟨false,true,True⟩]⟩ : History Bool) :=
  fun h => ((path_iff _ _ _ _).mp h).1

example (p : Nat) : ¬ Determines holder (Title.Valid (P := Nat)) :=
  fun h => (endpoint_conflict p).incompatible ⟨Title.Valid,fun _ => Iff.rfl,h⟩
end

section
open Recognition
example : Required mixed ⟨fun _ => True, fun _ => False⟩ false ∧ ¬ Authority mixed false :=
  ⟨⟨.inr trivial,id⟩,fun h => h.2 rfl⟩

example : ¬ Required mixed ⟨fun _ => True, fun _ => True⟩ false := fun h => h.2 trivial

example {N : Type} (s : System N) :
    Equivalent (Authority s) (Required s ⟨fun _ => False, fun _ => False⟩) :=
  (practical_iff s _).mpr ⟨fun _ _ => id, fun _ h => h.elim⟩

example : mixed.source false ∧ ¬ Authority mixed false :=
  (unjust_iff _ _).mpr ⟨trivial,rfl⟩

example : ¬ Incorporated mixed false := fun h => Bool.false_ne_true h.2

example : Conflict (fun p => Equivalent p mixed.source)
    (fun p => Equivalent p (Incorporated mixed)) :=
  incorporation_conflict ⟨false,trivial,Bool.false_ne_true⟩

example : Equivalent (Incorporated mixed) (Authority mixed) :=
  (agreement_iff _).mpr (by intro n _; cases n <;> simp [mixed])
end

section
open Statute
example : ¬ Secure text purpose.val := fun h => Bool.false_ne_true (h false trivial)

example : Secure purpose purpose.val ∧ Secure intent (fun r => ¬ purpose.val r) :=
  ⟨fun _ => id,fun _ e k => Bool.false_ne_true (e.symm.trans k)⟩

example : ¬ Compatible purpose.val intent.val :=
  fun ⟨_,h,k⟩ => Bool.false_ne_true (k.symm.trans h)
end

section
open Art
example : Institutional sample (some (true,false)) ∧ ¬ Historical sample (some (true,false)) :=
  ⟨(conferred _).mpr rfl,fun h => Bool.false_ne_true ((precedent _).mp h)⟩

example : Historical sample (some (false,true)) ∧ ¬ Institutional sample (some (false,true)) :=
  ⟨(precedent _).mpr rfl,fun h => Bool.false_ne_true ((conferred _).mp h)⟩

example (a : Archive Nat Unit Unit) (empty : ∀ x, ¬ a.seed x) :
    ¬ ∃ w, Historical a w := by
  intro h
  obtain ⟨x,g⟩ := (first_iff a).mp h
  exact empty x g
end

section
open Taste
example : ¬ Formal (fun _ : Bool => ()) (id : Bool → Bool) :=
  fun h => Bool.false_ne_true (h false true rfl)

example : Contextual (fun _ : Bool => ()) id (id : Bool → Bool) :=
  fun _ _ e => congrArg Prod.snd e

example : ¬ Shared (⟨fun _ => true,id,id⟩ : Panel Bool Bool Bool) :=
  fun h => Bool.false_ne_true (h false true rfl)
end

section
open FregeStep Abstraction
example : ¬ ∃ m, Before m (zero Bool) := fun h => (nonzero_iff _).mp h rfl

example : Before (zero Bool) (number (fun x => x = true)) := singleton_step true

example : Before (number (fun x => x = true)) (number (fun _ : Bool => True)) := by
  refine ⟨fun _ => True,false,trivial,?_,rfl⟩
  apply congrArg number
  funext x
  cases x <;> simp [erase]

example : ¬ ∃ n, Before (number (fun _ : Unit => True)) n := saturated
end

section
open Positions
example {A B : Type} (s : Presentation A) (t : Presentation B) :
    transport t s ∘ transport s t = id := funext (inverse s t)

example {A : Type} (s : Presentation A) :
    transport s s = id := ((categorical s s id).mp ⟨rfl,fun _ => rfl⟩).symm

example {A : Type} (s : Presentation A) (p : A → Prop)
    (b : p s.val.base) (step : ∀ x, p x → p (s.val.next x)) :
    ∀ x, p x := (induction_iff _).mpr s.property p b step
end

section
open FormalGame
example (d : Semantics.Calculus Bool) (h : Explosive d false) :
    Equivalent (Consistent d false) (Nontrivial d) := (explosion_iff _ _).mpr h

example : ¬ Consistent (Play (A := Bool)) .bot (fun _ => True) :=
  fun h => h (.clash (a := false) (.given trivial) (.given trivial))

example : Consistent (Play (A := Bool)) .bot (fun p => p = .sign false true) := by
  apply (play_iff _).mpr
  refine ⟨fun _ => true,?_⟩
  rintro _ rfl
  exact rfl
end

section
open Witnesses IPC
example : ¬ Extract chain := fun h =>
  absurd ((em_iff _).mp ((extract_iff chain).mp h) 0 1 (by unfold chain; decide))
    (by unfold chain; decide)

example : Strict (Present delayed Formula.atom) (Named delayed Formula.atom) := delay_strict

example : Separates (Irrefutable split Formula.atom) (Named split Formula.atom) :=
  branch_strict.converseFails
end

section
open MathAccess
example : Platonism (sample True True False) :=
  (sample_iff _ _ _).mpr ⟨trivial,trivial⟩

example : ¬ Platonism (sample True False True) :=
  fun h => ((sample_iff _ _ _).mp h).2

example (m : Model Bool) (p : Platonism m) (c : Causal m) : ¬ Access m :=
  fun h => obstruction m p.2.1 h c
end

end PhilLib.InstitutionsTest
