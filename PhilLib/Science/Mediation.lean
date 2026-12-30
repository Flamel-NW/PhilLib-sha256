import PhilLib.Science.Graphs
import PhilLib.Logic.Background

/-!
# Direct and total response with one mediator

The reduced equation lets the mediator follow treatment. Controlled contrasts
set its value independently. Natural contrasts fix it to its value under the
first treatment for that same unit. All comparisons ask about a change for
some unit, without averaging or a claim about statistical identification.
-/

namespace PhilLib.Science.Mediation
open Comparison
variable {U X Z Y : Type}

/-- An ordered system of treatment, mediator and outcome equations. -/
structure System (U X Z Y : Type) where
  assign : U → X
  mediator : U → X → Z
  outcome : U → X → Z → Y

/-- Substitute the mediator equation to recover the two-variable model. -/
def reduced (m : System U X Z Y) : Model U X Y :=
  ⟨m.assign, fun u x => m.outcome u x (m.mediator u x)⟩

/-- Intervene on the mediator, keeping the same value for both treatments. -/
def fixed (m : System U X Z Y) (z : Z) : Model U X Y :=
  ⟨m.assign, fun u x => m.outcome u x z⟩

/-- At least one unit has a nonzero total contrast. -/
def Total (m : System U X Z Y) := ∃ x y, intervene x (reduced m) ≠ intervene y (reduced m)

/-- Some joint intervention detects a direct path to the outcome. -/
def Controlled (m : System U X Z Y) := ∃ z, Graph.Direct (fixed m z)

/-- A direct contrast at the mediator value obtained under baseline x. -/
def Natural (m : System U X Z Y) :=
  ∃ u x y, m.outcome u x (m.mediator u x) ≠ m.outcome u y (m.mediator u x)

/-- The original edge test on the reduced model measures total response. -/
theorem reduced_iff :
    Equivalent (fun m : System U X Z Y => Graph.Direct (reduced m)) Total :=
  fun m => Graph.direct_iff (reduced m)

/-- A natural contrast supplies a controlled one at a unit-specific setting. -/
theorem natural_controlled :
    Implies (Natural (U := U) (X := X) (Z := Z) (Y := Y)) Controlled := by
  rintro m ⟨u, x, y, h⟩
  exact ⟨m.mediator u x, u, x, y, h⟩

/-- If treatment cannot change the mediator then total and natural tests agree. -/
theorem stable_iff :
    Equivalent (restrict (fun m : System U X Z Y => ∀ u x y, m.mediator u x = m.mediator u y)
      Total) (restrict _ Natural) := by
  rintro ⟨m, stable⟩
  change Total m ↔ Natural m
  rw [← reduced_iff m]
  unfold Graph.Direct reduced Natural
  exact exists_congr fun u => exists_congr fun x => exists_congr fun y => by
    simp only [stable u y x]

/-- A controlled contrast can require a setting outside the mediator's range. -/
theorem controlled_strict :
    Strict (Natural (U := Unit) (X := Bool) (Z := Bool) (Y := Bool)) Controlled := by
  let hidden : System Unit Bool Bool Bool :=
    ⟨fun _ => false, fun _ _ => false, fun _ x z => if z then x else false⟩
  refine ⟨natural_controlled, ⟨hidden, ⟨true, (), false, true, by decide⟩, ?_⟩,
    ⟨fun _ => false, fun _ x => x, fun _ x _ => x⟩, (), false, true, by decide⟩
  exact fun ⟨_, _, _, n⟩ => n rfl

/-- A pure mediator transmits a total effect without a natural direct effect.
Conversely, a direct effect and a mediating path can cancel at every unit. -/
theorem independent :
    Independent (Natural (U := Unit) (X := Bool) (Z := Bool) (Y := Bool)) Total := by
  let mk (f : Bool → Bool → Bool) : System Unit Bool Bool Bool :=
    ⟨fun _ => false, fun _ x => x, fun _ => f⟩
  refine ⟨⟨⟨mk (· ^^ ·), ⟨(), false, true, by decide⟩, ?_⟩,
    ⟨mk (fun _ z => z), ?_, fun ⟨_, _, _, n⟩ => n rfl⟩⟩,
    ⟨mk (fun x _ => x), ⟨(), false, true, by decide⟩, ?_⟩,
    mk (fun _ _ => false), fun ⟨_, _, _, n⟩ => n rfl, ?_⟩
  · rw [← reduced_iff]
    rintro ⟨_, x, y, n⟩
    cases x <;> cases y <;> exact n rfl
  · exact (reduced_iff _).mp ⟨(), false, true, by decide⟩
  · exact (reduced_iff _).mp ⟨(), false, true, by decide⟩
  · exact fun ⟨_, _, n⟩ => n rfl

/-- With a subsingleton mediator the controlled and total tests both coincide with the natural test. -/
theorem effects_of_subsingleton [Subsingleton Z] (m : System U X Z Y) :
    (Controlled m ↔ Natural m) ∧ (Total m ↔ Natural m) := by
  refine ⟨⟨?_,natural_controlled _⟩,?_⟩
  · rintro ⟨z,u,x,y,h⟩
    rw [Subsingleton.elim z (m.mediator u x)] at h
    exact ⟨u,x,y,h⟩
  · exact stable_iff ⟨m,fun _ _ _ => Subsingleton.elim _ _⟩

end PhilLib.Science.Mediation
