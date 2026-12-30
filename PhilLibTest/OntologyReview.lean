import PhilLib.Metaphysics.RootedDescent
import PhilLib.Metaphysics.CauseMembership
import PhilLib.Mind.CoCauses
import PhilLib.Mind.WorldLabels
import PhilLib.Religion.Prevention
import PhilLib.PhilosophyOfMathematics.Practice

/-!
# Boundary cases in the individual fidelity reviews
-/

namespace PhilLib.OntologyReviewTest
open Comparison

section
open Grounding
example : Founded ladder ∧ ¬ WellFounded ladder := ⟨ladder_founded,ladder_regress⟩

example : Fundamental ladder 0 := fun _ h => Nat.lt_irrefl _ h.1

example (n : Nat) : ladder 0 (n+1) ∧ ladder (n+2) (n+1) :=
  ⟨⟨Nat.zero_lt_succ _,.inl rfl⟩,Nat.zero_lt_succ _,.inr (Nat.lt_succ_self _)⟩
end

section
open CauseMembership Causation.Examples

example : Part (fromSituation redundant) :=
  (binary_iff _).mp ⟨⟨rfl,rfl⟩,false,rfl,rfl⟩

example : ¬ Alone (fromSituation redundant) :=
  fun h => Bool.false_ne_true h.2.symm

example : Alone (fromSituation joint) := ⟨⟨rfl,rfl⟩,rfl⟩

example : Contrast three := ⟨⟨rfl,rfl⟩,1,rfl,rfl⟩

example : ¬ Part three := by
  rintro (a | h)
  · exact Bool.false_ne_true a.2.symm
  · exact Bool.false_ne_true (h.2.2.2 2)
end

section
open Supervenience
example : Weak (fun _ : Bool => id) (fun w i : Bool => w ^^ i) :=
  classify_weak (fun _ => id) (fun w i => w ^^ i)

example : ¬ Strong (fun _ : Bool => id) (fun w i : Bool => w ^^ i) :=
  fun h => Bool.false_ne_true (h (false,false) (true,false) rfl)

example : Implies (Weak (M := Bool) (fun w : Bool => fun _ : Unit => w))
    (Strong (fun w : Bool => fun _ : Unit => w)) :=
  (collapse_iff _).mpr fun _ _ _ _ e => e

example (f : Bool → Bool → Bool) :
    Strong (fun w : Bool => fun _ : Unit => w)
      (classify (fun w : Bool => fun _ : Unit => w) f) :=
  (collapse_iff _).mpr (fun _ _ _ _ e => e) _ (classify_weak _ _)
end

section
open Exclusion

example : Compatible (fun e : Episode Bool => Closed e ∧ Distinct e) (Defeasible Ne) :=
  (exception_iff _).mpr ⟨false,true,Bool.false_ne_true,Bool.false_ne_true,Ne.symm Bool.false_ne_true⟩

example : ¬ Compatible (fun e : Episode Nat => Closed e ∧ Distinct e) (Defeasible Nat.lt) := by
  intro h
  obtain ⟨x,y,_,a,b⟩ := (exception_iff _).mp h
  exact Nat.lt_irrefl _ (Nat.lt_trans a b)

example : Strict (Exclusive (K := Bool)) (Defeasible Ne) :=
  permission_strict Bool.false_ne_true Bool.false_ne_true (Ne.symm Bool.false_ne_true)
end

section
open Prevention

example : Costly crossed () := by
  intro a _
  cases a <;> simp [crossed]

example : ¬ Uniform crossed () := by
  rintro (k | h)
  · exact Bool.false_ne_true (k false trivial)
  · exact Bool.false_ne_true (h true trivial).symm

example : ¬ Evil.Gratuitous (situation crossed) := by
  rintro ⟨_,_,k⟩
  apply k
  intro a _
  cases a <;> simp [crossed]

example (m : Menu Nat Unit) : Equivalent (Uniform m) (Costly m) :=
  unique_iff m (fun _ _ _ _ _ => Subsingleton.elim _ _)
end

section
open MathAccess

example : Record (trial True True False).val := (trial _ _ _).property

example : Platonism (trial True True False).val.objects :=
  (sample_iff _ _ _).mpr ⟨trivial,trivial⟩

example : ¬ Access (trial True True False).val.objects := fun ⟨_,_,k⟩ => k

example : ¬ Barrier (trial True True False).val :=
  fun h => h ((sample_iff _ _ _).mpr ⟨trivial,trivial⟩) trivial
end

end PhilLib.OntologyReviewTest
