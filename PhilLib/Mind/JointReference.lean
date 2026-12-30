import PhilLib.Mind.Elimination

/-!
# Simultaneous and componentwise reference

Lewis's requirement that an entire theory have a unique realization is
stronger at a particular term than extracting whatever value is fixed by
all realizations. Both policies use exact realization.
-/

namespace PhilLib.FolkTheory
open Comparison
variable {N D : Type}

/-- A theory has precisely one simultaneous assignment. -/
def UniqueRealization (t : Theory N D) :=
  Successful t ∧ ∀ f g, t.realizes f → t.realizes g → f = g

/-- Under the joint policy only a unique realizing tuple can assign a denotation. -/
def JointDenotes (n : N) (t : Theory N D) (d : D) :=
  ∃ f, t.realizes f ∧ f n = d ∧ ∀ g, t.realizes g → g = f

/-- There is a value for the given term under the joint policy. -/
def JointRefers (n : N) (t : Theory N D) := ∃ d, JointDenotes n t d

/-- Extracting a component is legitimate under the joint policy exactly
when the theory has a unique tuple. -/
theorem joint_iff (n : N) :
    Equivalent (JointRefers (D := D) n) UniqueRealization := by
  intro t
  constructor
  · rintro ⟨_,f,h,_,k⟩
    exact ⟨⟨f,h⟩,fun g i a b => (k g a).trans (k i b).symm⟩
  · rintro ⟨⟨f,h⟩,k⟩
    exact ⟨f n,f,h,rfl,fun g a => k g f a h⟩

/-- One joint denotation is equivalent to full success of the
componentwise policy, since a term is supplied. -/
theorem all_iff (n : N) :
    Equivalent (JointRefers (D := D) n) (fun t => ∀ i, Refers i t) := by
  letI : Nonempty N := ⟨n⟩
  exact fun t => (joint_iff n t).trans (uniqueness t).symm

/-- A theory determining exactly the first component. -/
def partialTuple : Theory Bool Bool := ⟨fun f => f false = false,fun _ => True⟩

/-- Identity and the constant false map realize the same constraints and
differ at the second component. -/
theorem partial_gap :
    Refers false partialTuple ∧ ¬ Refers true partialTuple := by
  refine ⟨⟨false,⟨id,rfl⟩,fun _ h => h⟩,fun h => ?_⟩
  exact Bool.false_ne_true (((refers_iff true _).mp h).2 (fun _ => false) id rfl rfl)

/-- Global uniqueness is strictly more demanding on a two-term vocabulary. -/
theorem joint_strict :
    Strict (JointRefers (D := Bool) false) (Refers false) := by
  let t : Theory Bool Bool := ⟨fun f => f = id,fun _ => True⟩
  exact ⟨fun u e => (all_iff false u).mp e false,
    ⟨partialTuple,partial_gap.1,fun e => partial_gap.2 ((all_iff false _).mp e true)⟩,
    t,false,id,rfl,rfl,fun _ h => h⟩

/-- A singleton vocabulary removes the gap. -/
theorem single_iff [Subsingleton N] (n : N) :
    Equivalent (JointRefers (D := D) n) (Refers n) :=
  fun t => (all_iff n t).trans ⟨fun h => h n,fun h i => Subsingleton.elim n i ▸ h⟩

end PhilLib.FolkTheory
