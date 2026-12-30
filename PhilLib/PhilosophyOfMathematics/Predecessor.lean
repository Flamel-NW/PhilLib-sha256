import PhilLib.PhilosophyOfMathematics.Principles

/-!
# Frege's predecessor relation on quotient numbers

All representatives live in one domain of individuals. Deleting a witness
defines a relation on their numbers. Extending a bijection by a fresh point
makes the successor unique wherever extension is possible.
-/

namespace PhilLib.FregeStep
open Abstraction Comparison

variable {D : Type}

/-- Number of the empty concept. -/
def zero (D : Type) : Number D := number (fun _ => False)

/-- Remove the designated point. -/
def erase (f : Concept D) (a : D) : Concept D := fun x => f x ∧ x ≠ a

/-- The upper concept has a distinguished member whose removal yields the lower number. -/
def Before (m n : Number D) :=
  ∃ (f : Concept D) (a : D), f a ∧ m = number (erase f a) ∧ n = number f

/-- A concept with a member determines a predecessor of its number. -/
theorem remove {f : Concept D} {a : D} (h : f a) : Before (number (erase f a)) (number f) :=
  ⟨f,a,h,rfl,rfl⟩

/-- Exactly the nonzero numbers have a predecessor, including the
infinite cardinalities represented in the chosen domain. -/
theorem nonzero_iff :
    Equivalent (fun n : Number D => ∃ m, Before m n) (fun n => n ≠ zero D) := by
  intro n
  constructor
  · rintro ⟨_,f,a,h,_,rfl⟩ e
    exact (zero_iff f).mp e a h
  · induction n using Quotient.inductionOn with
    | _ f =>
      intro e
      have k : ∃ a, f a := Classical.byContradiction fun h =>
        e ((zero_iff f).mpr fun a t => h ⟨a,t⟩)
      obtain ⟨a,h⟩ := k
      exact ⟨_,remove h⟩

/-- Extend a function between the remainders by sending one distinguished
point to the other. -/
noncomputable def extend {f g : Concept D} {a b : D} (h : g b)
    (i : Subtype (erase f a) → Subtype (erase g b)) (x : Subtype f) : Subtype g := by
  classical
  exact if e : x.val = a then ⟨b,h⟩ else
    ⟨(i ⟨x.val,x.property,e⟩).val,(i ⟨x.val,x.property,e⟩).property.1⟩

/-- An inverse on remainders extends to an inverse on the full concepts. -/
theorem extend_inverse {f g : Concept D} {a b : D} (h : f a) (k : g b)
    {i : Subtype (erase f a) → Subtype (erase g b)}
    {j : Subtype (erase g b) → Subtype (erase f a)}
    (inv : ∀ x, j (i x) = x) (x : Subtype f) : extend h j (extend k i x) = x := by
  classical
  by_cases e : x.val = a
  · exact Subtype.ext (by simp [extend,e])
  · let u : Subtype (erase f a) := ⟨x.val,x.property,e⟩
    have d := (i u).property.2
    have z : extend k i x = ⟨(i u).val,(i u).property.1⟩ := by
      simp [extend,e,u]
    rw [z]
    apply Subtype.ext
    unfold extend
    rw [dite_eq_right d]
    exact congrArg (@Subtype.val D (erase f a)) (inv u)

/-- Hume's Principle transfers an equality after deletion to an equality
before deletion. -/
theorem restore {f g : Concept D} {a b : D} (h : f a) (k : g b)
    (e : number (erase f a) = number (erase g b)) : number f = number g := by
  obtain ⟨i,j,p,q⟩ := (hume _ _).mp e
  exact (hume _ _).mpr ⟨extend k i,extend h j,extend_inverse h k p,extend_inverse k h q⟩

/-- A predecessor has at most one immediate successor. -/
theorem functional {m n p : Number D} (h : Before m n) (k : Before m p) : n = p := by
  obtain ⟨f,a,ha,rfl,rfl⟩ := h
  obtain ⟨g,b,hb,e,rfl⟩ := k
  exact restore ha hb e

/-- Removing the only instance leaves the empty number. -/
theorem singleton_step (a : D) : Before (zero D) (number (fun x => x = a)) :=
  ⟨fun x => x = a,a,rfl,((zero_iff _).mpr (fun _ h => h.2 h.1)).symm,rfl⟩

/-- The successor of zero is precisely the number of any singleton. -/
theorem one_iff (a : D) :
    Equivalent (Before (zero D)) (fun n => n = number (fun x => x = a)) :=
  fun _ => ⟨fun h => functional h (singleton_step a),fun e => e.symm ▸ singleton_step a⟩

/-- A number has a successor exactly when some representative has room
for one further individual. -/
theorem room_iff :
    Equivalent (fun m : Number D => ∃ n, Before m n)
      (fun m => ∃ (f : Concept D) (a : D), m = number f ∧ ¬ f a) := by
  intro m
  constructor
  · rintro ⟨_,f,a,_,rfl,_⟩
    exact ⟨_,a,rfl,fun h => h.2 rfl⟩
  · rintro ⟨f,a,rfl,h⟩
    refine ⟨_,fun x => f x ∨ x = a,a,.inr rfl,?_,rfl⟩
    apply congrArg number
    funext x
    apply propext
    unfold erase
    grind

/-- A one-individual domain supports zero and one but no successor of one. -/
theorem saturated : ¬ ∃ n, Before (number (fun _ : Unit => True)) n := by
  intro h
  obtain ⟨f,a,e,k⟩ := (room_iff _).mp h
  obtain ⟨i,_⟩ := (hume _ _).mp e
  exact k (show f (i ⟨a,trivial⟩).val from (i ⟨a,trivial⟩).property)

end PhilLib.FregeStep
