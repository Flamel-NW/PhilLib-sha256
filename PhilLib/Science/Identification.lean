import PhilLib.Logic.Comparison
import PhilLib.Logic.Frames
import PhilLib.Science.Intervention
import PhilLib.Mind.Global

/-!
# Identification as knowledge of a value

An ideal observer has exactly the worlds compatible with an observation
as epistemic alternatives. A target value may itself be a response function.
Every predicate of a target value is available as an epistemic test.
-/

namespace PhilLib.Identification

open Comparison

variable {X B C : Type}

/-- Two possible states are indistinguishable when their records coincide. -/
def Indistinguishable (obs : X → B) : Relation X := fun x y => obs x = obs y

/-- Exact records partition the possible states into S5 information cells. -/
theorem observation_s5 (obs : X → B) : Frame.S5 (Indistinguishable obs) :=
  ⟨⟨fun _ => rfl, fun _ _ _ h k => Eq.trans h k⟩, fun _ _ h => Eq.symm h⟩

/-- The target's actual value is known at each state. -/
def Known (obs : X → B) (target : X → C) :=
  ∀ x, Box (Indistinguishable obs) (fun y => target y = target x) x

/-- Every true claim about the target passes the observer's knowledge test. -/
def Tests (obs : X → B) (target : X → C) :=
  ∀ q : C → Prop, Entails (fun x => q (target x))
    (Box (Indistinguishable obs) (fun x => q (target x)))

/-- Determination by the record coincides with knowledge of the value throughout the model. -/
theorem determination_equivalent_known (obs : X → B) :
    Equivalent (Determines (C := C) obs) (Known obs) :=
  fun _ => ⟨fun h x y he => (h x y he).symm, fun h x y he => (h x y he).symm⟩

/-- A single-value equality predicate at each state suffices to recover knowledge from all tests. -/
theorem known_equivalent_tests (obs : X → B) :
    Equivalent (Known (C := C) obs) (Tests obs) := by
  intro f
  constructor
  · intro h q x hx y hy
    exact (h x y hy).symm ▸ hx
  · intro h x
    exact h (fun v => v = f x) x rfl

/-- An observer can recover a known target using only realized observations. -/
theorem known_equivalent_reconstruction (obs : X → B) :
    Equivalent (Known (C := C) obs)
      (fun t => ∃ f : {b : B // ∃ x, obs x = b} → C, ∀ x, f ⟨obs x, x, rfl⟩ = t x) :=
  fun t => (determination_equivalent_known obs t).symm.trans (Determines.iff_factor obs t)

/-- One measurement determines another exactly when it preserves everything the latter reveals. -/
theorem refinement_equivalent_knowledge (fine : X → B) :
    Equivalent (Determines (C := C) fine)
      (fun coarse => ∀ p, Entails (Box (Indistinguishable coarse) p)
        (Box (Indistinguishable fine) p)) :=
  fun coarse => ⟨fun h _ x hp y hy => hp y (h x y hy),
    fun h x y he => h (Indistinguishable coarse x) x (fun _ hx => hx) y he⟩

/-- Collecting extra observations preserves identification, regardless of their content. -/
theorem known_with_extra (obs : X → B) {D : Type} (extra : X → D) :
    Implies (Known (C := C) obs) (Known (fun x => (obs x, extra x))) :=
  fun _ h x y he => h x y (congrArg Prod.fst he)

/-- In the direct-cause model, observations leave the forced-true outcome at false background open. -/
theorem direct_ignorance :
    ¬ Box (Indistinguishable Science.observe)
      (fun m => Science.intervene true m false = true) Science.direct := by
  intro h
  have bad : false = true := h Science.commonCause Science.same_observations
  cases bad

/-- Knowing every natural observation fails to identify the intervention response in general. -/
theorem intervention_unknown :
    ¬ Known (Science.observe (U := Bool) (X := Bool) (Y := Bool)) (Science.intervene true) :=
  fun h => Science.not_identified ((determination_equivalent_known _ _).mpr h)

/-- In the homogeneous class, coverage of the treatment value suffices for knowledge of the response. -/
theorem covered_intervention_known {U Y : Type} (x : X) :
    Known (fun m : Science.Covered U Y x => Science.observe m.val.toModel)
      (fun m => Science.intervene x m.val.toModel) :=
  (determination_equivalent_known _ _).mp (Science.identified x)

/-- Observing the response under intervention can strictly improve information over natural records. -/
theorem experiment_strict :
    Strict (Known (C := Bool → Bool)
      (Science.observe (U := Bool) (X := Bool) (Y := Bool)))
      (Known (fun m => (Science.observe m, Science.intervene true m))) := by
  refine ⟨known_with_extra _ _, ⟨Science.intervene true, ?_, intervention_unknown⟩,
    ⟨fun _ => id, fun _ _ _ => rfl⟩⟩
  exact fun _ _ he => (congrArg Prod.snd he).symm

variable {W I P M : Type}

/-- Strong supervenience lets an ideal observer recover mental values from individual physical profiles. -/
theorem strong_equivalent_known (physical : W → I → P) :
    Equivalent (Supervenience.Strong (M := M) physical)
      (fun mental => Known (fun z : W × I => physical z.1 z.2) (fun z => mental z.1 z.2)) :=
  fun _ => determination_equivalent_known _ _

/-- Weak supervenience grants the same recovery when the world label is also observed. -/
theorem weak_equivalent_known (physical : W → I → P) :
    Equivalent (Supervenience.Weak (M := M) physical)
      (fun mental => Known (fun z : W × I => (z.1, physical z.1 z.2))
        (fun z => mental z.1 z.2)) := by
  intro mental
  refine Iff.trans ?_ (determination_equivalent_known
    (fun z : W × I => (z.1, physical z.1 z.2)) (fun z => mental z.1 z.2))
  constructor
  · rintro h ⟨w, i⟩ ⟨v, j⟩ he
    have same : w = v := congrArg Prod.fst he
    subst v
    exact h w i j (congrArg Prod.snd he)
  · exact fun h w i j he => h (w, i) (w, j) (congrArg (Prod.mk w) he)

/-- Fixed-label global supervenience concerns knowing the whole mental distribution. -/
theorem global_equivalent_known (physical : W → I → P) :
    Equivalent (Supervenience.Global (M := M) physical) (Known physical) :=
  determination_equivalent_known _

end PhilLib.Identification
