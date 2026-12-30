import PhilLib.Logic.Time
import PhilLib.Logic.Determination

/-! A joint observation can be lost even when both coordinates survive. -/

namespace Workshop.Schedule
open PhilLib PhilLib.Time

/-- A date and an event both have Boolean labels. Only matching pairs occur. -/
def calendar : Unit → Bool × Bool → Prop :=
  occurrences (fun _ _ => True) Eq

-- Every date and every label occurs.
example : (∀ d, ∃ e, calendar () (d,e)) ∧ (∀ e, ∃ d, calendar () (d,e)) :=
  ⟨fun d => ⟨d,trivial,rfl⟩, fun e => ⟨e,trivial,rfl⟩⟩

-- The missing joint event has a separating test.
example : ¬ (∀ p, During calendar p () ↔ ∃ t, p t) := by
  intro h
  exact Bool.false_ne_true (((during_total_iff _ _).mp h (false,true)).2)

-- Recording only a constant description for both coordinates loses the match.
example : ¬ ∃ r : Unit → Unit → Prop,
    ∀ d e, calendar () (d,e) ↔ r () () := by
  intro h
  have right := ((Predication.relation_iff (fun _ : Bool => ()) (fun _ : Bool => ())
    (fun d e => calendar () (d,e))).mp h).2
  exact Bool.false_ne_true ((right false true rfl false).mp ⟨trivial,rfl⟩).2

end Workshop.Schedule
