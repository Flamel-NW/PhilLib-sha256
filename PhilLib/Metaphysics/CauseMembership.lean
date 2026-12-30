import PhilLib.Metaphysics.Causation

/-!
# But-for causes, parts of minimal causes and contingency tests

In a two-input response model the target is a positive Boolean event.
The candidate input is Boolean. The other input can have more than two values.
No descendants of the inputs other than the outcome are present.
-/
namespace PhilLib.CauseMembership
open Comparison

variable {Z : Type}

/-- The inputs are independently manipulable. The proposed cause is X = true. -/
structure Case (Z : Type) where
  x : Bool
  z : Z
  result : Bool → Z → Bool

/-- The candidate and the outcome are both actual. -/
def Actual (s : Case Z) := s.x = true ∧ s.result s.x s.z = true

/-- Singleton dependence with all other inputs at their actual values. -/
def Alone (s : Case Z) := Actual s ∧ s.result false s.z = false

/-- A joint change defeats the outcome, and neither input can do so alone.
Minimality quantifies over every possible alternative value of Z. -/
def Joint (s : Case Z) :=
  Actual s ∧ (∃ z, s.result false z = false) ∧
    s.result false s.z = true ∧ ∀ z, s.result true z = true

/-- X is a member of a minimal input set whose alteration defeats the outcome. -/
def Part (s : Case Z) := Alone s ∨ Joint s

/-- Some common background exposes a positive difference made by X. -/
def Contrast (s : Case Z) :=
  Actual s ∧ ∃ z, s.result true z = true ∧ s.result false z = false

/-- Eliminating the joint predicate gives a robustness requirement for
attribution of causal membership beyond singleton dependence. -/
theorem part_iff :
    Equivalent (Part (Z := Z))
      (fun s => Contrast s ∧ (Alone s ∨ ∀ z, s.result true z = true)) := by
  intro s
  constructor
  · rintro (h | ⟨a,⟨z,g⟩,_,k⟩)
    · exact ⟨⟨h.1,s.z,(congrArg (fun x => s.result x s.z) h.1.1).symm.trans h.1.2,h.2⟩,.inl h⟩
    · exact ⟨⟨a,z,k z,g⟩,.inr k⟩
  · rintro ⟨⟨a,z,_,g⟩, h | k⟩
    · exact .inl h
    · cases e : s.result false s.z with
      | false => exact .inl ⟨a,e⟩
      | true => exact .inr ⟨a,⟨z,g⟩,e,k⟩

/-- Even strictly binary inputs distinguish the whole singleton cause
from participation in a minimal cause. Disjunction supplies the witness. -/
theorem alone_strict : Strict (Alone (Z := Bool)) Part := by
  refine ⟨fun _ => Or.inl,⟨⟨true,true,Bool.or⟩,.inr ⟨⟨rfl,rfl⟩,⟨false,rfl⟩,rfl,?_⟩,?_⟩,
    ⟨true,true,Bool.and⟩,⟨rfl,rfl⟩,rfl⟩
  · intro z
    cases z <;> rfl
  · exact fun a => Bool.false_ne_true a.2.symm

/-- Recover the library's Boolean situation as a special case. -/
def fromSituation (s : Causation.Situation) : Case Bool := ⟨s.x,s.z,s.response⟩

/-- With only two values, an exposing alternative to the actual background
exhausts the nonactual possibilities for Z. -/
theorem binary_iff :
    Equivalent Causation.Contingent (fun s => Part (fromSituation s)) := by
  intro s
  constructor
  · rintro ⟨a,z,h,g⟩
    apply (part_iff _).mpr
    refine ⟨⟨a,z,h,g⟩,?_⟩
    by_cases b : s.response false s.z = false
    · exact .inl ⟨a,b⟩
    · right
      intro u
      have ne : z ≠ s.z := fun e => b (e ▸ g)
      have alt : u = z ∨ u = s.z := by
        generalize s.z = w at ne ⊢
        cases w <;> cases z <;> cases u <;> simp_all
      rcases alt with rfl | rfl
      · exact h
      · exact (congrArg (fun x => s.response x s.z) a.1).symm.trans a.2
  · exact fun h => ((part_iff _).mp h).1

/-- A background with three choices. At 0, either value of X succeeds.
At 1, success requires X. At 2, neither value succeeds. -/
def three : Case (Fin 3) := ⟨true,0,fun x z => if z = 0 then true else if z = 1 then x else false⟩

/-- A third possible value of Z breaks the Boolean equivalence. Z alone
can defeat the outcome even though another setting exposes X. -/
theorem three_strict : Strict (Part (Z := Fin 3)) Contrast := by
  refine ⟨fun _ h => ((part_iff _).mp h).1,⟨three,⟨⟨rfl,rfl⟩,1,rfl,rfl⟩,?_⟩,
    ⟨true,0,fun x _ => x⟩,.inl ⟨⟨rfl,rfl⟩,rfl⟩⟩
  rintro (a | h)
  · exact Bool.false_ne_true a.2.symm
  · exact Bool.false_ne_true (h.2.2.2 2)

end PhilLib.CauseMembership
