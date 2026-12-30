import PhilLib.Action.Intention

/-! # Foreseen harm, intention and causal mediation -/

namespace PhilLib.DoubleEffect

open Comparison Intention

variable {D : Type}

/-- A good aim and a distinct foreseen harm of the same act. -/
structure Case (D : Type) where
  plan : Plan D
  good : D
  harm : D
  distinct : harm ≠ good
  aims : plan.aim good
  foresees : plan.foreseen harm
  mediates : D → D → Prop
  eligible : Prop
  proportionate : Prop

/-- The harm lies outside the agent's adopted plan. -/
def Side (m : Case D) := ¬ Intended m.plan m.harm

/-- The harm does not causally mediate production of the good. -/
def Direct (m : Case D) := ¬ m.mediates m.harm m.good

/-- A four-clause test for this class of foreseen side effects. -/
def Permitted (m : Case D) := m.eligible ∧ Side m ∧ Direct m ∧ m.proportionate

/-- A proposed intentional route through the harm suffices to block permission. -/
theorem means_block :
    Implies (Permitted (D := D)) (fun m => ¬ m.plan.meansTo m.harm m.good) :=
  fun m h path => h.2.1 (.means path (.goal _ m.aims))

/-- If every causal intermediary is adopted as a means, the causal check is redundant. -/
theorem mediation_iff :
    Equivalent (fun m : {c : Case D // c.mediates c.harm c.good →
      c.plan.meansTo c.harm c.good} => Permitted m.val)
      (fun m => m.val.eligible ∧ Side m.val ∧ m.val.proportionate) :=
  fun m => ⟨fun h => ⟨h.1,h.2.1,h.2.2.2⟩, fun h =>
    ⟨h.1,h.2.1,fun e => h.2.1 (.means (m.property e) (.goal _ m.val.aims)),h.2.2⟩⟩

/-- The agent aims at true and foresees false. Vary the planned and actual routes. -/
def routes (adopt via adequate : Prop) : Case Bool :=
  ⟨⟨fun d => d = true,fun d e => d = false ∧ e = true ∧ adopt,fun _ => True⟩,
    true,false,by decide,rfl,trivial,fun d e => d = false ∧ e = true ∧ via,True,adequate⟩

/-- Derive the distinction between an adopted means and a predicted harm. -/
theorem routes_side (a v p : Prop) : Side (routes a v p) ↔ ¬ a := by
  refine ⟨fun h ha => h (.means ⟨rfl,rfl,ha⟩ (.goal true rfl)),fun n h => ?_⟩
  exact absurd (least (routes a v p).plan (fun d => d = true)
    (fun _ h => h) (fun _ _ e _ => (n e.2.2).elim) false h) (by decide)

/-- All combinations occur if the agent can be mistaken about the route. -/
theorem independent : Independent (Side (D := Bool)) Direct := by
  have lemmaD (a v p : Prop) : Direct (routes a v p) ↔ ¬ v := by simp [Direct,routes]
  exact ⟨⟨⟨routes False True True,(routes_side ..).mpr id,
    fun h => (lemmaD ..).mp h trivial⟩,⟨routes True False True,(lemmaD ..).mpr id,
    fun h => (routes_side ..).mp h trivial⟩⟩,
    ⟨routes False False True,(routes_side ..).mpr id,(lemmaD ..).mpr id⟩,
    ⟨routes True True True,fun h => (routes_side ..).mp h trivial,
       fun h => (lemmaD ..).mp h trivial⟩⟩

/-- A foreseen, unintended and unmediating harm can still be disproportionate. -/
theorem proportion_strict :
    Strict (Permitted (D := Bool)) (fun m => m.eligible ∧ Side m ∧ Direct m) := by
  have direct (p) : Direct (routes False False p) := fun h => h.2.2
  exact ⟨fun _ h => ⟨h.1,h.2.1,h.2.2.1⟩,
    ⟨routes False False False,⟨trivial,(routes_side ..).mpr id,direct _⟩,fun h => h.2.2.2⟩,
    ⟨routes False False True,trivial,(routes_side ..).mpr id,direct _,trivial⟩⟩

end PhilLib.DoubleEffect
