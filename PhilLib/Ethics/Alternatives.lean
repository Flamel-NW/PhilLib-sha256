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

/-! ## Attribution across descriptions

The agent, causal source and chosen notion of an alternative are supplied
by an application. A verdict based on a description must be constant
on cases that receive the same description.
-/

/-- A rule using only the given description can respect a necessary and a
sufficient condition iff each sufficient case meets the necessary test
at every indistinguishable case. The rule may withhold attribution on
descriptions with no sufficient cases. -/
theorem attribution_iff {C X : Type} (view : C → X) (necessary sufficient : C → Prop) :
    (∃ r : X → Prop, Implies (r ∘ view) necessary ∧ Implies sufficient (r ∘ view)) ↔
      ∀ x y, sufficient x → view x = view y → necessary y := by
  constructor
  · rintro ⟨r,need,give⟩ x y h same
    exact need y ((congrArg r same).mp (give x h))
  · intro h
    exact ⟨fun d => ∃ x, sufficient x ∧ view x = d,
      fun y ⟨x,g,same⟩ => h x y g same,fun x g => ⟨x,g,rfl⟩⟩

/-- Each boundary on attributions is feasible separately. Their conflict
therefore amounts to failure of the condition on the given descriptions.
No positive attribution is assumed by the necessary condition alone. -/
theorem attribution_conflict_iff {C X : Type} (view : C → X) (necessary sufficient : C → Prop) :
    Conflict (fun r : X → Prop => Implies (r ∘ view) necessary)
      (fun r => Implies sufficient (r ∘ view)) ↔
      ¬ (∀ x y, sufficient x → view x = view y → necessary y) :=
  (conflict_iff_of_instances ⟨fun _ => False,fun _ => False.elim⟩
    ⟨fun _ => True,fun _ _ => trivial⟩).trans (not_congr (attribution_iff view necessary sufficient))

/-- For unrestricted rules, a positive verdict can be carried from one
case to a second exactly when both meet the proposed necessary condition.
Agreement on this pair leaves other pairs unconstrained. -/
theorem pair_iff {C : Type} (necessary : C → Prop) (x y : C) :
    (∃ r : C → Prop, r x ∧ (r x ↔ r y) ∧ Implies r necessary) ↔
      necessary x ∧ necessary y :=
  ⟨fun ⟨_,h,same,k⟩ => ⟨k x h,k y (same.mp h)⟩,
    fun ⟨a,b⟩ => ⟨necessary,a,⟨fun _ => b,fun _ => a⟩,fun _ => id⟩⟩

/-! ## Intervention with binary decisions -/

/-- A binary decision and a controller that may override either choice. -/
structure Situation where
  decision : Bool
  override : Bool → Option Bool

/-- The action after applying any override to the proposed decision. -/
def result (s : Situation) (decision : Bool) :=
  (s.override decision).getD decision

/-- The controller does not intervene on the actual decision. -/
def Unblocked (s : Situation) := s.override s.decision = none

/-- Some possible decision would change the final action. -/
def Alternative (s : Situation) :=
  ∃ d, result s d ≠ result s s.decision

/-- An agent chooses true with no controller intervention on either branch. -/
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

/-- A rule assigning responsibility to an agent in a situation. -/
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
  intro h
  exact frankfurt.2 ((attribution_iff id Alternative Unblocked).mp h standby standby frankfurt.1 rfl)

/-- Requiring both conditions allows positive responsibility judgments without violating PAP. -/
theorem joint_rule : ∃ r, PAP r ∧ Implies r Unblocked ∧ r openChoice ∧ ¬ r standby :=
  ⟨fun s => Alternative s ∧ Unblocked s, fun _ h => h.1, fun _ h => h.2,
    ⟨⟨false, by simp [result, openChoice]⟩, rfl⟩, fun h => frankfurt.2 h.1⟩

/-- Assigning responsibility on eligible unblocked cases conflicts with PAP exactly when one such case lacks an alternative. -/
theorem eligible_conflict_iff (eligible : Situation → Prop) :
    Conflict PAP (fun r => Implies (fun s => Unblocked s ∧ eligible s) r) ↔
      ∃ s, Unblocked s ∧ eligible s ∧ ¬ Alternative s := by
  refine (attribution_conflict_iff id Alternative (fun s => Unblocked s ∧ eligible s)).trans ?_
  simp

/-- Black receives an advance indication of how Jones would decide if left alone.
A positive alarm prompts an effective intervention before the final choice. -/
def monitored (alarm : Bool → Bool) : Situation :=
  ⟨true,fun inclination => if alarm inclination then some true else none⟩

/-- With no actual intervention, a different final action is possible precisely
when the alarm misses the contrary inclination. -/
theorem missed_alarm_iff (alarm : Bool → Bool) (quiet : alarm true = false) :
    Alternative (monitored alarm) ↔ alarm false = false := by
  unfold Alternative result monitored
  cases e : alarm false <;> simp [quiet,e,Bool.exists_bool]

/-- An attribution is unchanged when a standby device is added without
altering the agent's actual grounds. This is a local evaluative premise. -/
def SameResponsibility (r : Attribution) := r openChoice ↔ r standby

/-- PAP, responsibility in the uncontrolled case, and transfer of the
verdict to the standby case are jointly inconsistent. Every pair has a model.
No general sufficiency of nonintervention is used. -/
theorem standby_trilemma : Trilemma PAP (fun r => r openChoice) SameResponsibility := by
  refine ⟨⟨Alternative,fun _ => id,false,by decide⟩,⟨fun _ => False,fun _ => False.elim,Iff.rfl⟩,
    ⟨fun _ => True,trivial,Iff.rfl⟩,?_⟩
  intro r p original same
  exact frankfurt.2 ((pair_iff Alternative openChoice standby).mp ⟨r,original,same,p⟩).2

/-- A more fine-grained test can count a change in the causal route as an
alternative even when it leaves the final action unchanged. -/
def RouteAlternative (s : Situation) :=
  ∃ d, (s.override d, result s d) ≠ (s.override s.decision, result s s.decision)

/-- Responsibility can be assigned to both cases under the route test. -/
theorem routes_compatible :
    ∃ r : Attribution, r openChoice ∧ SameResponsibility r ∧ Implies r RouteAlternative := by
  apply (pair_iff RouteAlternative openChoice standby).mpr
  exact ⟨⟨false,by decide⟩,⟨false,by decide⟩⟩

end PhilLib.Agency
