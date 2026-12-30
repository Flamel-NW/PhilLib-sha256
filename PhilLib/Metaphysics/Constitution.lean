import PhilLib.Logic.Background
import PhilLib.Metaphysics.Identity

/-!
# Material constitution and persistence

A profile records material and spatial information at one world and time.
None represents absence. The constitution relation is primitive and directed.
A pointed case designates the constituter and the artifact by rigid names.
This models the temporal and modal variants of the statue puzzle without
identifying material constitution with mereological composition.
-/

namespace PhilLib.Constitution

open Comparison

variable {W T D K : Type}

/-- A designated pair, a constitution claim, pointwise profiles and designated crushing scenarios. -/
structure Case (W T D K : Type) where
  actual : W
  now : T
  clay : D
  statue : D
  constitutes : W → T → D → D → Prop
  stage : W → T → D → Option K
  crushed : W → T → Prop

/-- The designated clay constitutes the statue and both occupy the same material profile now. -/
def AtIssue (m : Case W T D K) :=
  m.constitutes m.actual m.now m.clay m.statue ∧
  ∃ k, m.stage m.actual m.now m.clay = some k ∧ m.stage m.actual m.now m.statue = some k

/-- The identity view for every instance of the stipulated constitution relation. -/
def ConstitutionIdentity (m : Case W T D K) :=
  ∀ w t x y, m.constitutes w t x y → x = y

/-- Numerical identity of the designated objects. -/
def Identical (m : Case W T D K) := m.clay = m.statue

/-- All actual stages agree, including absence before creation or after destruction. -/
def ActualAgreement (m : Case W T D K) :=
  ∀ t, m.stage m.actual t m.clay = m.stage m.actual t m.statue

/-- Profiles agree at every time in every scenario. -/
def ModalAgreement (m : Case W T D K) :=
  ∀ w t, m.stage w t m.clay = m.stage w t m.statue

/-- At some actual time the clay exists and the statue does not. -/
def TemporalDifference (m : Case W T D K) :=
  ∃ t k, m.stage m.actual t m.clay = some k ∧ m.stage m.actual t m.statue = none

/-- Some crushing scenario leaves the clay present. No such scenario leaves the statue present. -/
def SurvivalDifference (m : Case W T D K) :=
  (∃ w t k, m.crushed w t ∧ m.stage w t m.clay = some k) ∧
  ∀ w t, m.crushed w t → m.stage w t m.statue = none

/-- An extensional criterion individuating all objects by their actual histories. -/
def HistoricalCriterion (m : Case W T D K) :=
  ∀ x y, (∀ t, m.stage m.actual t x = m.stage m.actual t y) → x = y

/-- Admissible properties specify the profile, possibly absent, at one actual time. -/
def tests (m : Case W T D K) : Identity.Family D :=
  fun p => ∃ t k, p = fun x => m.stage m.actual t x = k

/-- The identity of indiscernibles applied only to actual profile tests. -/
def HistoricalPII (m : Case W T D K) := Identity.PII (tests m)

/-- The historical criterion is precisely PII for the selected tests. -/
theorem historical_iff :
    Equivalent (HistoricalCriterion (W := W) (T := T) (D := D) (K := K)) HistoricalPII :=
  fun m => by
    have e := Predication.readings_iff (fun x t => m.stage m.actual t x)
    exact ⟨fun h x y p => h x y ((e x y).mp p), fun h x y p => h x y ((e x y).mpr p)⟩

/-- The identity view implies identity of this pair if the constitution claim is true. -/
theorem identity_at_issue :
    Implies (restrict (AtIssue (W := W) (T := T) (D := D) (K := K)) ConstitutionIdentity)
      (restrict AtIssue Identical) :=
  fun m h => h _ _ _ _ m.property.1

/-- Rigidly designating equal objects guarantees identical profiles everywhere. -/
theorem identical_modal :
    Implies (Identical (W := W) (T := T) (D := D) (K := K)) ModalAgreement :=
  fun m h w t => congrArg (m.stage w t) h

/-- Universal agreement includes agreement throughout the actual history. -/
theorem modal_actual :
    Implies (ModalAgreement (W := W) (T := T) (D := D) (K := K)) ActualAgreement :=
  fun m h => h m.actual

/-- The temporal argument needs only one point of divergent existence. -/
theorem temporal_distinct {m : Case W T D K} (h : TemporalDifference m) : ¬ Identical m := by
  obtain ⟨t, k, hx, hy⟩ := h
  intro e
  cases hx.symm.trans ((identical_modal m e m.actual t).trans hy)

/-- A possible survivor and a necessary non-survivor cannot have the same modal history. -/
theorem survival_diverges {m : Case W T D K} (h : SurvivalDifference m) :
    ¬ ModalAgreement m := by
  obtain ⟨⟨w, t, k, hc, hx⟩, hy⟩ := h
  intro e
  cases hx.symm.trans ((e w t).trans (hy w t hc))

/-- The modal argument uses a difference in survival even if the whole actual history agrees. -/
theorem survival_distinct {m : Case W T D K} (h : SurvivalDifference m) : ¬ Identical m :=
  fun e => survival_diverges h (identical_modal m e)

/-- Finite test cases use one material profile. False designates actual, now, and the clay. -/
abbrev ExampleCase := Case Bool Bool Bool Unit

/-- The artifact designator and its presence at the other time vary.
The clay is always present. Crushing occurs only at the alternative world's other time. -/
def scenario (artifact : Bool) (survives : Bool → Bool) : ExampleCase where
  actual := false
  now := false
  clay := false
  statue := artifact
  constitutes w t x y := w = false ∧ t = false ∧ x = false ∧ y = artifact
  stage w t x := if x = false ∨ t = false ∨ survives w = true then some () else none
  crushed w t := w = true ∧ t = true

/-- Every scenario realizes constitution with nonempty coinciding profiles. -/
theorem scenario_at_issue (a : Bool) (f : Bool → Bool) : AtIssue (scenario a f) :=
  ⟨⟨rfl, rfl, rfl, rfl⟩, (), rfl, by simp [scenario]⟩

/-- If the second individual is absent at another actual time, the histories separate both objects. -/
theorem scenario_criterion (a : Bool) (f : Bool → Bool) (h : f false = false) :
    HistoricalCriterion (scenario a f) := by
  intro x y e
  have k := e true
  cases x <;> cases y <;> simp_all [scenario]

/-- Two actual histories coincide, yet one object can survive crushing and the other cannot. -/
theorem gibbard :
    ActualAgreement (scenario true Bool.not) ∧ SurvivalDifference (scenario true Bool.not) := by
  refine ⟨fun t => by simp [scenario], ⟨true, true, (), ⟨rfl, rfl⟩, rfl⟩, ?_⟩
  rintro w t ⟨rfl, rfl⟩
  rfl

/-- A constitution instance with the clay alone at another actual time refutes the identity view. -/
theorem temporal_conflict :
    Conflict (restrict (AtIssue (W := Bool) (T := Bool) (D := Bool) (K := Unit)) ConstitutionIdentity)
      (restrict AtIssue TemporalDifference) := by
  refine ⟨⟨⟨_, scenario_at_issue false id⟩, ?_⟩,
    ⟨⟨_, scenario_at_issue true id⟩, true, (), rfl, rfl⟩, ?_⟩
  · rintro w t x y ⟨_, _, rfl, rfl⟩
    rfl
  · rintro ⟨m, h, k⟩
    exact temporal_distinct k (identity_at_issue m h)

/-- Numerical identity is strictly stronger than matching even all modal profiles. -/
theorem identity_strict :
    Strict (restrict (AtIssue (W := Bool) (T := Bool) (D := Bool) (K := Unit)) Identical)
      (restrict AtIssue ModalAgreement) := by
  refine ⟨fun m => identical_modal m.val,
    ⟨⟨_, scenario_at_issue true (fun _ => true)⟩, ?_, by intro e; cases e⟩,
    ⟨⟨_, scenario_at_issue false id⟩, rfl⟩⟩
  intro w t
  simp [scenario]

/-- Agreement across worlds is strictly stronger than actual historical agreement. -/
theorem modal_strict :
    Strict (restrict (AtIssue (W := Bool) (T := Bool) (D := Bool) (K := Unit)) ModalAgreement)
      (restrict AtIssue ActualAgreement) :=
  ⟨fun m => modal_actual m.val,
    ⟨⟨_, scenario_at_issue true Bool.not⟩, gibbard.1, survival_diverges gibbard.2⟩,
    ⟨⟨_, scenario_at_issue false id⟩, fun _ _ => rfl⟩⟩

/-- The historical criterion, complete actual coincidence and modal divergence form a trilemma. -/
theorem history_trilemma :
    Trilemma (restrict (AtIssue (W := Bool) (T := Bool) (D := Bool) (K := Unit)) HistoricalCriterion)
      (restrict AtIssue ActualAgreement) (restrict AtIssue SurvivalDifference) := by
  refine ⟨⟨⟨_, scenario_at_issue false id⟩, scenario_criterion false id rfl, fun _ => rfl⟩,
    ⟨⟨_, scenario_at_issue true (fun _ => false)⟩, scenario_criterion _ _ rfl, ?_⟩,
    ⟨⟨_, scenario_at_issue true Bool.not⟩, gibbard⟩, ?_⟩
  · refine ⟨⟨true, true, (), ⟨rfl, rfl⟩, rfl⟩, ?_⟩
    rintro w t ⟨rfl, rfl⟩
    rfl
  · exact fun _ h k d => survival_distinct d (h _ _ k)

end PhilLib.Constitution
