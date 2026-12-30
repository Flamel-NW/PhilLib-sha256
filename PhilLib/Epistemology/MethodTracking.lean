import PhilLib.Epistemology.Tracking
import PhilLib.Logic.Comparison

/-!
# Counterfactuals holding a method fixed

The actual method may go unused at another world. Restricting an
antecedent to its continued use can move the closest selected world.
-/

namespace PhilLib.MethodTracking

open Tracking Comparison Counterfactual

variable {W : Type}

/-- The actual method is used here and at some specified alternatives. -/
structure Episode (W : Type) where
  scene : Model W
  uses : Intension W
  here : uses scene.actual

/-- Select the closest counterexamples among worlds in which the
subject still uses the actual method. -/
def Detects (a : Episode W) (p : Intension W) :=
  Would (closest a.scene.rank) (fun w => ¬ p w ∧ a.uses w)
    (fun w => ¬ Believes a.scene w p) a.scene.actual

/-- Hold the method fixed also when testing continued true belief. -/
def Retains (a : Episode W) (p : Intension W) :=
  Would (closest a.scene.rank) (fun w => p w ∧ a.uses w)
    (fun w => Believes a.scene w p) a.scene.actual

/-- Truth, belief and the two method-sensitive counterfactuals. -/
def Through (a : Episode W) (p : Intension W) :=
  p a.scene.actual ∧ Believes a.scene a.scene.actual p ∧ Detects a p ∧ Retains a p

/-- Compare only those nearby errors that arise through this method. -/
def SafeBy (a : Episode W) (r : Nat) (p : Intension W) :=
  ∀ w, a.scene.rank a.scene.actual w ≤ r → a.uses w → Believes a.scene w p → p w

/-- Designate a method used at every world. -/
def constant (m : Model W) : Episode W := ⟨m,fun _ => True,trivial⟩

/-- The original four clauses apply when every alternative retains the method. -/
theorem constant_iff (m : Model W) : Equivalent (Through (constant m)) (Tracks m) := by
  intro p
  simp [Through, Tracks, constant, Detects, Retains, Sensitive, Adherent]

/-- Neighborhood safety always survives restriction to uses of a basis. -/
theorem safety (a : Episode W) (r : Nat) :
    Implies (Safe a.scene r) (SafeBy a r) :=
  fun _ h w e _ => h w e

/-- A nearby same-method counterexample places the closest same-method
counterexamples inside the safe radius. -/
theorem safeguard (a : Episode W) (r : Nat) :
    Implies (fun p => SafeBy a r p ∧ ∃ w, a.scene.rank a.scene.actual w ≤ r ∧
        a.uses w ∧ ¬ p w) (Detects a) := by
  rintro p ⟨s,u,h,g,n⟩ w ⟨⟨f,k⟩,e⟩ b
  exact f (s w (Nat.le_trans (e u ⟨n,g⟩) h) k b)

/-- The actual state is none. The nearer counterexample uses a different
method. At each counterexample the report can be correct or mistaken. -/
def switch (near far : Bool) : Episode (Option Bool) where
  scene := {
    actual := none
    rank := fun _ w => match w with
      | none => 0
      | some false => 1
      | some true => 2
    seen := fun w => match w with
      | none => none
      | some false => if near then w else none
      | some true => if far then w else none }
  uses w := w ≠ some false
  here := by change (none : Option Bool) ≠ some false; decide

/-- The claim holds exactly at the actual world. -/
def claim (w : Option Bool) := w = none

/-- Unrestricted tracking depends only on accuracy in the nearer case. -/
theorem ordinary_iff (n f : Bool) :
    Tracks (switch n f).scene claim ↔ n = true := by
  constructor
  · intro h
    have e := h.2.2.1 (some false) ⟨by simp [claim],by
      rintro (_|(_|_)) g <;> simp [switch,claim] at *⟩
    simpa [Believes, switch, claim] using e
  · rintro rfl
    refine ⟨rfl,rfl,?_,?_⟩
    · rintro (_|(_|_)) ⟨g,h⟩
      · exact False.elim (g rfl)
      · simp [Believes, switch, claim]
      · have e := h (some false) (by simp [claim])
        contradiction
    · rintro _ ⟨rfl,_⟩
      rfl

/-- The continued-use antecedent instead selects the farther case.
Both counterfactual tests have nonempty selections. -/
theorem through_iff (n f : Bool) :
    Through (switch n f) claim ↔ f = true := by
  constructor
  · intro h
    have e := h.2.2.1 (some true) ⟨by simp [claim,switch],by
      rintro (_|(_|_)) g <;> simp [switch,claim] at *⟩
    simpa [Believes, switch, claim] using e
  · rintro rfl
    refine ⟨rfl,rfl,?_,?_⟩
    · rintro (_|(_|_)) ⟨⟨g,h⟩,_⟩
      · exact False.elim (g rfl)
      · exact False.elim (h rfl)
      · simp [Believes, switch, claim]
    · rintro _ ⟨⟨rfl,_⟩,_⟩
      rfl

/-- Reselecting worlds can change the verdict in either direction. -/
theorem independent :
    Independent (fun a : Episode (Option Bool) => Through a claim)
      (fun a => Tracks a.scene claim) := by
  refine ⟨⟨⟨switch false true, ?_, ?_⟩, ⟨switch true false, ?_, ?_⟩⟩,
    ⟨switch true true, ?_, ?_⟩, ⟨switch false false, ?_, ?_⟩⟩ <;>
    simp [ordinary_iff,through_iff]

/-- Safety at fixed radius simply drops some erroneous beliefs from the
test. The change is strict even with a same-method false case in range. -/
theorem safety_strict :
    Strict (Safe (switch false true).scene 2) (SafeBy (switch false true) 2) := by
  refine ⟨safety _ _, ⟨claim,?_,?_⟩,fun _ => True,fun _ _ _ => trivial⟩
  · rintro (_|(_|_)) _ h b <;> simp [switch,claim,Believes] at *
  · intro h
    have e := h (some false) (by change 1 ≤ 2; decide) rfl
    cases e

end PhilLib.MethodTracking
