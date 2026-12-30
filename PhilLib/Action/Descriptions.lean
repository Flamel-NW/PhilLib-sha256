import PhilLib.Action.Reasons

/-! # The switch and an unsuspected alert -/

namespace PhilLib.Intention
open Comparison Light

/-- Hold ends and adopted means fixed while varying anticipation of the alert. -/
def switchCase (expects : Prop) : Plan Light :=
  { lamp with foreseen := fun d => d ≠ alert ∨ expects }

/-- Davidson's unanticipated alert, with the flip represented as a chosen means. -/
def unnoticed := switchCase False

/-- The two switch cases agree on exactly which descriptions are intended. -/
theorem same_plan (e : Prop) : Equivalent (Intended (switchCase e)) (Intended lamp) :=
  fun d => ⟨Intended.map (switchCase e) lamp id (fun _ => id) (fun _ _ => id) d,
    Intended.reflect (switchCase e) lamp id (fun _ => id) (fun _ y h _ => ⟨y,h,rfl⟩) d⟩

/-- The unintended result is the sole description outside the plan in this vocabulary. -/
theorem plan_iff (e : Prop) :
    Equivalent (Intended (switchCase e)) (fun d => d ≠ alert) := by
  apply (same_plan e).trans
  intro d
  refine ⟨least lamp _ (fun i h => h ▸ (by decide : illuminate ≠ alert))
    (fun _ _ m _ => m.1 ▸ (by decide : Light.flip ≠ alert)) d, ?_⟩
  cases d with
  | illuminate => exact fun _ => .goal _ rfl
  | flip => exact fun _ => .means (e := illuminate) ⟨rfl,rfl⟩ (.goal _ rfl)
  | alert => exact fun h => (h rfl).elim

/-- In this restricted description space the two tests agree exactly
when the alert is unexpected. -/
theorem foresight_iff :
    Equivalent (fun e => Equivalent (Intended (switchCase e)) (switchCase e).foreseen) Not := by
  intro e
  constructor
  · exact fun h a => (plan_iff e alert).mp ((h alert).mpr (.inr a)) rfl
  · exact fun h d => (plan_iff e d).trans ⟨Or.inl,fun a => a.resolve_right h⟩

/-- The anticipated variant strictly widens the foresight verdict of the original. -/
theorem alert_strict : Strict unnoticed.foreseen lamp.foreseen :=
  ⟨fun _ _ => trivial, ⟨alert,trivial,fun h => h.elim (· rfl) id⟩,
    illuminate, .inl (by decide)⟩

end PhilLib.Intention
