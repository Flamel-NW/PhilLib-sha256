import PhilLib.Logic.Comparison

/-!
# Falsifiability, counterevidence and auxiliary hypotheses
-/

namespace PhilLib.Falsification

open Comparison
variable {W I : Type}

/-- A prediction is made by a hypothesis together with all its auxiliaries.
The worlds record possible assignments. The observed world is designated. -/
structure Test (W I : Type) where
  actual : W
  theory : W → Prop
  auxiliary : I → W → Prop
  prediction : W → Prop
  derived : ∀ w, theory w → (∀ i, auxiliary i w) → prediction w

/-- The observational prediction could fail. -/
def Risk (t : Test W I) := ∃ w, ¬ t.prediction w

/-- The prediction fails at the designated world. -/
def Failed (t : Test W I) := ¬ t.prediction t.actual

/-- The hypothesis is false at the designated world. -/
def Refuted (t : Test W I) := ¬ t.theory t.actual

/-- At least one auxiliary is false there. -/
def Broken (t : Test W I) := ∃ i, ¬ t.auxiliary i t.actual

/-- The joint prediction can fail only if the hypothesis or some
auxiliary is false. The index family can be infinite. -/
theorem disjunction :
    Implies (Failed (W := W) (I := I)) (fun t => Refuted t ∨ Broken t) := by
  classical
  intro t h
  by_cases e : t.theory t.actual
  · right
    have a : ¬ ∀ i, t.auxiliary i t.actual := fun g => h (t.derived t.actual e g)
    exact Classical.not_forall.mp a
  · exact .inl e

/-- Holding all auxiliaries fixed recovers an isolated refutation. -/
theorem isolate :
    Implies (fun t : Test W I => Failed t ∧ ∀ i, t.auxiliary i t.actual) Refuted :=
  fun t h g => h.1 (t.derived _ g h.2)

/-- The prediction is exactly the conjunction of the two inputs.
Both occurrences of failure therefore have the same observed verdict. -/
def conjunction (x : Bool × Bool) : Test (Bool × Bool) Unit :=
  ⟨x, fun w => w.1 = true, fun _ w => w.2 = true,
    fun w => w.1 = true ∧ w.2 = true, fun _ h a => ⟨h,a ()⟩⟩

/-- Falsifiability alone need not yield an actual failure. -/
theorem risk_strict : Strict (Failed (W := Bool × Bool) (I := Unit)) Risk :=
  ⟨fun t h => ⟨t.actual,h⟩,
    ⟨conjunction (true,true), ⟨(false,true), fun h => Bool.false_ne_true h.1⟩,
      fun n => n ⟨rfl,rfl⟩⟩,
    conjunction (true,false), fun h => Bool.false_ne_true h.2⟩

/-- Failure, retaining the hypothesis and retaining all auxiliaries
are minimally incompatible. -/
theorem test_trilemma :
    Trilemma (Failed (W := Bool × Bool) (I := Unit))
      (fun t => t.theory t.actual) (fun t => ∀ i, t.auxiliary i t.actual) :=
  ⟨⟨conjunction (true,false), fun h => Bool.false_ne_true h.2, rfl⟩,
    ⟨conjunction (false,true), fun h => Bool.false_ne_true h.1, fun _ => rfl⟩,
    ⟨conjunction (true,true), rfl, fun _ => rfl⟩,
    fun t n h a => isolate t ⟨n,a⟩ h⟩

/-- A universally quantified hypothesis predicts a positive verdict at
every inspected point. A single counterinstance is decisive. -/
theorem counterinstance :
    Equivalent (fun p : W → Prop => ¬ ∀ w, p w) (fun p => ∃ w, ¬ p w) :=
  fun _ => Classical.not_forall

/-- Uniform success on a sample guarantees the universal hypothesis for
arbitrary predicates exactly when that sample covers the domain. -/
theorem exhaustiveness :
    Equivalent (fun sampled : W → Prop =>
      ∀ p : W → Prop, (∀ w, sampled w → p w) → ∀ w, p w)
      (fun sampled => ∀ w, sampled w) :=
  fun s => ⟨fun h => h s (fun _ e => e), fun h _ f w => f w (h w)⟩

/-- Which assumptions belong in a failed package can be tested by
allowing the world to change when one component is withdrawn. -/
def Essential (t : Test W I) (i : I) :=
  ∃ w, t.theory w ∧ (∀ j, j ≠ i → t.auxiliary j w) ∧ ¬ t.prediction w

/-- An essential auxiliary must be false in any such witness. -/
theorem essential_false (t : Test W I) (i : I) (h : Essential t i) :
    ∃ w, t.theory w ∧ ¬ t.auxiliary i w ∧ ¬ t.prediction w := by
  obtain ⟨w,g,a,e⟩ := h
  refine ⟨w,g,fun c => e (t.derived w g ?_), e⟩
  intro j
  rcases Classical.em (j = i) with rfl | n
  · exact c
  · exact a j n

end PhilLib.Falsification
