import PhilLib.Logic.Determination

/-!
# Observation, intervention, and identification

A deterministic acyclic model has two variables and a background state U. We retain treatment and
outcome for every background state, without assuming a probability distribution.
-/

namespace PhilLib.Science

variable {U X Y : Type}

/-- The background determines X. The response Y can depend on both the background and X. -/
structure Model (U X Y : Type) where
  treatment : U → X
  response : U → X → Y

/-- The complete record of natural observations. -/
def observe (m : Model U X Y) (u : U) : X × Y :=
  (m.treatment u, m.response u (m.treatment u))

/-- Intervention replaces the treatment equation while preserving the response function. -/
def intervene (x : X) (m : Model U X Y) (u : U) : Y := m.response u x

/-- Setting treatment to its natural value leaves the outcome unchanged. -/
theorem consistency (m : Model U X Y) (u : U) :
    intervene (m.treatment u) m u = (observe m u).2 := rfl

/-- Two models give identical observations on the same background states. -/
def direct : Model Bool Bool Bool := ⟨id, fun _ x => x⟩
/-- A shared background determines treatment and outcome with no treatment effect. -/
def commonCause : Model Bool Bool Bool := ⟨id, fun u _ => u⟩

/-- Direct causation and a common cause agree observationally in every background state. -/
theorem same_observations : observe direct = observe commonCause := rfl

/-- Setting treatment to true gives opposite outcomes when the background is false. -/
theorem different_interventions : intervene true direct ≠ intervene true commonCause := by
  intro h
  have bad : true = false := congrFun h false
  cases bad

/-- Even complete observations across background states need not identify an intervention. -/
theorem not_identified :
    ¬ Determines (observe (U := Bool) (X := Bool) (Y := Bool)) (intervene true) :=
  Determines.refute (x := direct) (y := commonCause) same_observations different_interventions

/-- Each treatment has a constant response across backgrounds. This is stronger than statistical unconfoundedness. -/
structure Homogeneous (U X Y : Type) where
  assign : U → X
  outcome : X → Y

/-- Embed a homogeneous response in the larger class of causal models. -/
def Homogeneous.toModel (m : Homogeneous U X Y) : Model U X Y :=
  ⟨m.assign, fun _ => m.outcome⟩

/-- Only the treatment value of interest needs to occur in the data. -/
abbrev Covered (U Y : Type) (x : X) := {m : Homogeneous U X Y // ∃ u, m.assign u = x}

/-- Homogeneous responses and coverage of the target treatment identify the intervention. -/
theorem identified (x : X) :
    Determines (fun m : Covered U Y x => observe m.val.toModel)
      (fun m => intervene x m.val.toModel) := by
  rintro ⟨a, u, hu⟩ ⟨b, _⟩ h
  have e : (a.assign u, a.outcome (a.assign u)) = (b.assign u, b.outcome (b.assign u)) :=
    congrFun h u
  have ex : a.assign u = b.assign u := congrArg Prod.fst e
  have ey : a.outcome (a.assign u) = b.outcome (b.assign u) := congrArg Prod.snd e
  rw [← ex, hu] at ey
  funext _
  exact ey

/-- Even homogeneous responses leave an unobserved treatment value unidentified. -/
theorem missing_coverage :
    ¬ Determines (fun m : Homogeneous Unit Bool Bool => observe m.toModel)
      (fun m => intervene true m.toModel) :=
  Determines.refute (x := ⟨fun _ => false, id⟩) (y := ⟨fun _ => false, fun _ => false⟩)
    rfl (fun e => Bool.false_ne_true (congrFun e ()).symm)

end PhilLib.Science
