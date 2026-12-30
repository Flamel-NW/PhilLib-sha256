import PhilLib.Logic.Comparison
import PhilLib.Science.Intervention

/-!
# Dependence, contingencies, and sufficiency

Two independently settable binary inputs X and Z determine a binary outcome.
All tests concern the positive event X = true and outcome Y = true.
Contingencies vary Z alone. This is a comparison of difference-making tests,
not a full definition of actual causation in arbitrary structural models.
-/

namespace PhilLib.Causation

open Comparison

/-- The actual values of X and Z together with the structural response Y = f(X,Z). -/
structure Situation where
  x : Bool
  z : Bool
  response : Bool → Bool → Bool

/-- Holding Z as background lets the science library intervene on X. -/
def asModel (s : Situation) : Science.Model Bool Bool Bool :=
  ⟨fun _ => s.x, fun z x => s.response x z⟩

/-- The candidate event and the outcome both occur. -/
def Actual (s : Situation) := s.x = true ∧ s.response s.x s.z = true

/-- Removing X defeats the outcome with the other input fixed at its actual value. -/
def ButFor (s : Situation) := Actual s ∧ s.response false s.z = false

/-- X makes a positive difference in at least one admissible setting of Z. -/
def Contingent (s : Situation) :=
  Actual s ∧ ∃ z, s.response true z = true ∧ s.response false z = false

/-- The actual positive X guarantees the outcome at every setting of Z. -/
def Sufficient (s : Situation) := Actual s ∧ ∀ z, s.response true z = true

/-- The outcome fails at some joint setting of the inputs. -/
def Avoidable (s : Situation) := ∃ x z, s.response x z = false

/-- Turning on X can never turn a positive outcome into a negative one. -/
def MonotoneX (s : Situation) :=
  ∀ z, s.response false z = true → s.response true z = true

/-- The observational record and one intervention at the actual background test dependence. -/
theorem butFor_equivalent_intervention :
    Equivalent ButFor (fun s =>
      Science.observe (asModel s) s.z = (true, true) ∧
      Science.intervene false (asModel s) s.z = false) := by
  intro s
  simp [ButFor, Actual, Science.observe, asModel, Science.intervene]

/-- Ordinary dependence is the special case using the actual background as contingency. -/
theorem butFor_implies_contingent : Implies ButFor Contingent := by
  rintro s ⟨ha, hf⟩
  refine ⟨ha, s.z, ?_, hf⟩
  exact (congrArg (fun x => s.response x s.z) ha.1).symm.trans ha.2

/-- Sufficiency guarantees positive difference making exactly when the outcome is avoidable. -/
theorem sufficient_contingent_iff {s : Situation} (hs : Sufficient s) :
    Contingent s ↔ Avoidable s := by
  constructor
  · rintro ⟨_, z, _, hf⟩
    exact ⟨false, z, hf⟩
  · rintro ⟨x, z, hf⟩
    cases x with
    | false => exact ⟨hs.1, z, hs.2 z, hf⟩
    | true => exact False.elim (Bool.false_ne_true (hf.symm.trans (hs.2 z)))

/-- A positive witness separates the two interventional response functions. -/
theorem interventions_differ {s : Situation} (h : Contingent s) :
    Science.intervene true (asModel s) ≠ Science.intervene false (asModel s) := by
  obtain ⟨_, z, ht, hf⟩ := h
  intro e
  exact Bool.false_ne_true (hf.symm.trans (((congrFun e z).symm).trans ht))

/-- Without prevention, an interventional difference must have the positive direction. -/
theorem monotone_contingent_iff {s : Situation} (hm : MonotoneX s) :
    Contingent s ↔ Actual s ∧
      Science.intervene true (asModel s) ≠ Science.intervene false (asModel s) := by
  constructor
  · exact fun h => ⟨h.1, interventions_differ h⟩
  · rintro ⟨ha, diff⟩
    refine ⟨ha, ?_⟩
    apply Classical.byContradiction
    intro hn
    apply diff
    funext z
    change s.response true z = s.response false z
    cases e : s.response false z with
    | true => exact hm z e
    | false =>
      cases k : s.response true z with
      | false => rfl
      | true => exact False.elim (hn ⟨z, k, e⟩)

/-- When X can prevent the outcome, a difference in response need not be a positive contribution. -/
theorem prevention :
    Separates (fun s => Actual s ∧
      Science.intervene true (asModel s) ≠ Science.intervene false (asModel s)) Contingent := by
  refine ⟨⟨true, true, fun x z => !x || z⟩, ⟨⟨rfl, rfl⟩, ?_⟩, ?_⟩
  · intro e
    have bad : false = true := congrFun e false
    cases bad
  · rintro ⟨_, z, _, e⟩
    have bad : true = false := e
    cases bad

/-- Exchange X and Z to test the other contributor using the very same definitions. -/
def swap (s : Situation) : Situation :=
  ⟨s.z, s.x, fun x z => s.response z x⟩

/-- Two active inputs, either sufficient alone, with a negative outcome in their joint absence. -/
def Overdetermined (s : Situation) :=
  Sufficient s ∧ Sufficient (swap s) ∧ s.response false false = false

/-- The alternate sufficient input defeats simple dependence, but switching it off exposes a difference. -/
theorem overdetermination_verdict {s : Situation} (h : Overdetermined s) :
    Contingent s ∧ ¬ ButFor s ∧ Contingent (swap s) ∧ ¬ ButFor (swap s) := by
  obtain ⟨hx, hz, off⟩ := h
  refine ⟨⟨hx.1, false, hx.2 false, off⟩, ?_, ⟨hz.1, false, hz.2 false, off⟩, ?_⟩
  · intro bf
    have he : s.z = true := hz.1.1
    have bad := bf.2
    rw [he] at bad
    exact Bool.false_ne_true (bad.symm.trans (hz.2 false))
  · intro bf
    have bad : s.response s.x false = false := bf.2
    rw [hx.1.1] at bad
    exact Bool.false_ne_true (bad.symm.trans (hx.2 false))

namespace Examples

/-- Either active input is enough to produce the outcome. -/
def redundant : Situation := ⟨true, true, Bool.or⟩
/-- Both active inputs are needed to produce the outcome. -/
def joint : Situation := ⟨true, true, Bool.and⟩
/-- Only the candidate input controls the outcome. -/
def direct : Situation := ⟨true, true, fun x _ => x⟩
/-- Only the background input controls the outcome. -/
def irrelevant : Situation := ⟨true, true, fun _ z => z⟩

/-- Two independently sufficient inputs realize symmetric overdetermination. -/
theorem redundant_overdetermined : Overdetermined redundant :=
  ⟨⟨⟨rfl, rfl⟩, fun _ => rfl⟩, ⟨⟨rfl, rfl⟩, fun z => by cases z <;> rfl⟩, rfl⟩

/-- Where both inputs are needed, X is necessary in context but insufficient on its own. -/
theorem joint_verdict : ButFor joint ∧ ¬ Sufficient joint :=
  ⟨⟨⟨rfl, rfl⟩, rfl⟩, fun h => Bool.false_ne_true (h.2 false)⟩

/-- A direct copy of X satisfies both dependence and sufficiency. -/
theorem direct_verdict : ButFor direct ∧ Sufficient direct :=
  ⟨⟨⟨rfl, rfl⟩, rfl⟩, ⟨⟨rfl, rfl⟩, fun _ => rfl⟩⟩

/-- The input X is present but irrelevant when the outcome copies Z. -/
theorem irrelevant_verdict : Actual irrelevant ∧ ¬ Contingent irrelevant ∧ ¬ Sufficient irrelevant := by
  refine ⟨⟨rfl, rfl⟩, ?_, fun h => Bool.false_ne_true (h.2 false)⟩
  rintro ⟨_, z, ht, hf⟩
  exact Bool.false_ne_true ((show z = false from hf).symm.trans ht)

/-- Simple dependence strictly implies contingency-based difference making. -/
theorem butFor_strict_contingent : Strict ButFor Contingent := by
  have h := overdetermination_verdict redundant_overdetermined
  exact ⟨butFor_implies_contingent, ⟨redundant, h.1, h.2.1⟩, ⟨direct, direct_verdict.1⟩⟩

/-- Simple dependence and sufficiency vary independently even with both inputs on and outcome true. -/
theorem butFor_sufficient_independent : Independent ButFor Sufficient := by
  have h := overdetermination_verdict redundant_overdetermined
  exact ⟨⟨⟨joint, joint_verdict⟩, ⟨redundant, redundant_overdetermined.1, h.2.1⟩⟩,
    ⟨direct, direct_verdict⟩,
    ⟨irrelevant, fun bf => irrelevant_verdict.2.1 (butFor_implies_contingent _ bf),
      irrelevant_verdict.2.2⟩⟩

/-- A constant positive outcome witnesses sufficiency without any possible difference. -/
theorem contingent_sufficient_independent : Independent Contingent Sufficient := by
  let constant : Situation := ⟨true, true, fun _ _ => true⟩
  have hs : Sufficient constant := ⟨⟨rfl, rfl⟩, fun _ => rfl⟩
  refine ⟨⟨⟨joint, butFor_implies_contingent _ joint_verdict.1, joint_verdict.2⟩,
    ⟨constant, hs, ?_⟩⟩, ⟨direct, butFor_implies_contingent _ direct_verdict.1, direct_verdict.2⟩,
    ⟨irrelevant, irrelevant_verdict.2⟩⟩
  intro h
  obtain ⟨_, _, e⟩ := (sufficient_contingent_iff hs).mp h
  exact Bool.false_ne_true e.symm

end Examples
end PhilLib.Causation
