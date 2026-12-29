import PhilLib.Logic.Comparison

/-!
# Alternate possibilities and actual intervention

A binary intervention model inspired by Frankfurt cases. The agent forms a
decision. A controller may replace it, depending on the decision. Changing the
decision holds the controller's policy fixed. Only final actions count as
alternatives here. Responsibility is an independent predicate on cases.
-/

namespace PhilLib.Agency

open Comparison

structure Situation where
  decision : Bool
  override : Bool → Option Bool

def result (s : Situation) (decision : Bool) :=
  (s.override decision).getD decision

def Unblocked (s : Situation) := s.override s.decision = none

def Alternative (s : Situation) :=
  ∃ d, result s d ≠ result s s.decision

def openChoice : Situation := ⟨true, fun _ => none⟩

/-- The controller acts only if the agent would decide against the preferred outcome. -/
def standby : Situation := ⟨true, fun d => if d then none else some true⟩

/-- Varying the decision changes no final action even though the actual decision goes through. -/
theorem frankfurt : Unblocked standby ∧ ¬ Alternative standby := by
  refine ⟨rfl, ?_⟩
  rintro ⟨d, h⟩
  cases d <;> exact h rfl

/-- Having alternatives and acting without actual intervention vary independently.
A controller may intervene and still allow both outcomes under different decisions. -/
theorem independent : Independent Unblocked Alternative := by
  let reverse : Situation := ⟨true, fun d => some (!d)⟩
  let force : Situation := ⟨true, fun _ => some true⟩
  exact ⟨⟨⟨standby, frankfurt⟩,
      ⟨reverse, ⟨false, by simp [result, reverse]⟩, by simp [Unblocked, reverse]⟩⟩,
    ⟨openChoice, rfl, false, by simp [result, openChoice]⟩,
    ⟨force, by simp [Unblocked, force], fun ⟨_, h⟩ => h rfl⟩⟩

abbrev Attribution := Situation → Prop

/-- The principle of alternate possibilities in this action-based interpretation. -/
def PAP (responsible : Attribution) := Implies responsible Alternative

/-- An explicit, disputable sufficiency principle holding other eligibility conditions fixed. -/
def ActualSuffices (responsible : Attribution) := Implies Unblocked responsible

/-- PAP conflicts with treating the absence of actual intervention as sufficient.
Both witnesses used below hold the agent responsible in the open-choice case.
PAP alone also allows withholding responsibility in every case. -/
theorem pap_conflict : Conflict PAP ActualSuffices := by
  refine ⟨⟨Alternative, fun _ h => h⟩, ⟨Unblocked, fun _ h => h⟩, ?_⟩
  rintro ⟨r, pap, sufficient⟩
  exact frankfurt.2 (pap standby (sufficient standby frankfurt.1))

/-- Requiring both conditions allows positive responsibility judgments without violating PAP. -/
theorem joint_rule : ∃ r, PAP r ∧ Implies r Unblocked ∧ r openChoice ∧ ¬ r standby :=
  ⟨fun s => Alternative s ∧ Unblocked s, fun _ h => h.1, fun _ h => h.2,
    ⟨⟨false, by simp [result, openChoice]⟩, rfl⟩, fun h => frankfurt.2 h.1⟩

end PhilLib.Agency
