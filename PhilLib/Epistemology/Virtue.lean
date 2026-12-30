import PhilLib.Epistemology.CausalKnowledge
import PhilLib.Epistemology.Tracking
import PhilLib.Logic.Background

/-!
# Accurate, adroit and apt belief

The assessed belief has a fixed basis. Its modal performance in normal
conditions is tested independently of a supplied explanation of its actual
success. The latter is a graph of credit-bearing links, so a mere causal
chain need not count as a manifestation of competence.
-/

namespace PhilLib.Virtue

open Comparison Tracking CausalKnowledge

variable {W E : Type}

/-- A performance and its explanatory history. At least one case is normal.
The same proposition and method are used throughout. -/
structure Performance (W E : Type) where
  scene : Tracking.Model W
  claim : Intension W
  believes : Believes scene scene.actual claim
  normal : Intension W
  inhabited : ∃ w, normal w
  exercises : Prop
  source : E
  outcome : E
  explains : Relation E

/-- The actual belief is true. -/
def Accurate (a : Performance W E) := a.claim a.scene.actual

/-- This strong competence test requires a manifested ability whose outputs
on the same basis in normal cases are always true. -/
def Adroit (a : Performance W E) :=
  a.exercises ∧ ∀ w, a.normal w → Believes a.scene w a.claim → a.claim w

/-- The explanatory history credits the ability for the successful outcome. -/
def Credit (a : Performance W E) := Path a.explains a.source a.outcome

/-- Sosa's aptness with a graph supplying the explanatory component. -/
def Apt (a : Performance W E) := Accurate a ∧ Adroit a ∧ Credit a

/-- Safety uses all sufficiently close cases under the same observation method. -/
def SafeAt (r : Nat) (a : Performance W E) := Safe a.scene r a.claim

/-- Combining aptness with a nearby-error exclusion. -/
def AntiLuck (r : Nat) (a : Performance W E) := Apt a ∧ SafeAt r a

/-- Under the strong normal-case test and actual normality, adroitness already
guarantees truth. This implication is specific to this idealization. -/
theorem adroit_accurate :
    Implies (restrict (fun a => a.normal a.scene.actual) (Adroit (W := W) (E := E)))
      (restrict (fun a => a.normal a.scene.actual) Accurate) :=
  fun a h => h.2 _ a.property a.val.believes

/-- For normal performances the explanatory condition is exactly what
remains to add to adroitness. -/
theorem credit_iff :
    Equivalent (restrict (fun a => a.normal a.scene.actual) (Apt (W := W) (E := E)))
      (restrict (fun a => a.normal a.scene.actual) (fun a => Adroit a ∧ Credit a)) :=
  fun a => ⟨fun h => h.2, fun h => ⟨adroit_accurate a h.1, h⟩⟩

/-- If every nearby case is normal, the strong competence test guarantees safety. -/
theorem normal_nearby (r : Nat) :
    Implies (restrict (fun a => ∀ w, a.scene.rank a.scene.actual w ≤ r → a.normal w)
      (Adroit (W := W) (E := E))) (restrict _ (SafeAt r)) :=
  fun a h w hw => h.2 w (a.property w hw)

/-- Under the same inclusion, adding the safety clause to aptness changes no verdict. -/
theorem antiluck_iff (r : Nat) :
    Equivalent (restrict (fun a => ∀ w, a.scene.rank a.scene.actual w ≤ r → a.normal w)
      (AntiLuck (W := W) (E := E) r)) (restrict _ Apt) :=
  fun a => ⟨And.left, fun h => ⟨h, normal_nearby r a h.2.1⟩⟩

/-- The missing safety check is precisely the one on nearby abnormal cases. -/
theorem residual_iff (r : Nat) :
    Equivalent (restrict (Apt (W := W) (E := E)) (SafeAt r))
      (fun a => ∀ w, a.val.scene.rank a.val.scene.actual w ≤ r → ¬ a.val.normal w →
        Believes a.val.scene w a.val.claim → a.val.claim w) := by
  intro a
  refine ⟨fun h w hw _ => h w hw, ?_⟩
  intro h w hw hb
  by_cases n : a.val.normal w
  · exact a.property.2.1.2 w n hb
  · exact h w hw n hb

/-- A skill, its initial product, an intervening correction and the success. -/
inductive LinkNode where
  | skill | product | rescue | success
  deriving DecidableEq

open LinkNode

/-- The intervention explains success in the rescue case. The product of
skill reaches the success directly only in the unrescued case. -/
def creditGraph (rescued : Bool) : Relation LinkNode := fun x y =>
  (x = skill ∧ y = product) ∨
    ((if rescued then x = rescue else x = product) ∧ y = success)

/-- Only the actual world is normal. Both worlds are nearby. A fragile method
indiscriminately reports the positive case in both worlds. -/
def trial (fragile rescued : Bool) : Performance Bool LinkNode where
  scene := ⟨true, fun x y => if x = y then 0 else 1, fun w => if fragile then true else w⟩
  claim w := w = true
  believes := by cases fragile <;> rfl
  normal w := w = true
  inhabited := ⟨true, rfl⟩
  exercises := True
  source := skill
  outcome := success
  explains := creditGraph rescued

/-- The exercises and strong normal reliability are held fixed across the four cases. -/
theorem trial_adroit (f r : Bool) : Adroit (trial f r) :=
  ⟨trivial, fun _ h _ => h⟩

/-- In adverse surroundings a method may still manifest an ability yet err. -/
def adverse (ability : Prop) : Performance Bool LinkNode :=
  { trial true false with
    scene := ⟨false, fun _ _ => 0, fun _ => true⟩
    believes := rfl
    exercises := ability
    explains := fun _ _ => False }

/-- Accurate success and an adroit exercise vary independently when normality
at the point of assessment is left open. -/
theorem accuracy_independent :
    Independent (Accurate (W := Bool) (E := LinkNode)) Adroit := by
  let guess := { trial false true with exercises := False }
  exact ⟨⟨⟨guess, rfl, fun h => h.1⟩,
    ⟨adverse True, ⟨trivial, fun _ h _ => h⟩, Bool.false_ne_true⟩⟩,
    ⟨trial false false, rfl, trial_adroit _ _⟩,
    ⟨adverse False, Bool.false_ne_true, fun h => h.1⟩⟩

/-- The credit test fails exactly when an independent rescue explains the success. -/
theorem trial_apt (f r : Bool) : Apt (trial f r) ↔ r = false := by
  constructor
  · intro h
    cases r with
    | false => rfl
    | true =>
      have kept : ∀ x y, creditGraph true x y → (x = skill ∨ x = product) →
          (y = skill ∨ y = product) := by
        rintro _ _ (⟨_, e⟩ | ⟨e, _⟩) q
        · exact .inr e
        · change _ = rescue at e
          subst_vars
          rcases q with a | a <;> cases a
      have bad := h.2.2.invariant (fun x => x = skill ∨ x = product) kept (.inl rfl)
      rcases bad with e | e <;> cases e
  · rintro rfl
    exact ⟨rfl, trial_adroit f _, .more (.edge (.inl ⟨rfl, rfl⟩)) (.inr ⟨rfl, rfl⟩)⟩

/-- The safety verdict at distance one depends only on whether the method is fragile. -/
theorem trial_safe (f r : Bool) : SafeAt 1 (trial f r) ↔ f = false := by
  constructor
  · intro h
    cases f with
    | false => rfl
    | true => exact False.elim (Bool.false_ne_true (h false (Nat.le_refl 1) rfl))
  · rintro rfl
    exact fun _ _ b => b

/-- A rescue after an adroit exercise separates aptness from accurate adroitness. -/
theorem apt_strict :
    Strict (Apt (W := Bool) (E := LinkNode)) (fun a => Accurate a ∧ Adroit a) :=
  ⟨fun _ h => ⟨h.1, h.2.1⟩, ⟨trial false true, ⟨rfl, trial_adroit _ _⟩,
    fun h => Bool.false_ne_true ((trial_apt _ _).mp h).symm⟩,
    trial false false, (trial_apt _ _).mpr rfl⟩

/-- Safety and aptness vary independently even among adroit performances. -/
theorem independent :
    Independent (restrict (Adroit (W := Bool) (E := LinkNode)) Apt)
      (restrict Adroit (SafeAt 1)) := by
  have a (f : Bool) := (trial_apt f false).mpr rfl
  have b (r : Bool) := (trial_safe false r).mpr rfl
  have na (f : Bool) : ¬ Apt (trial f true) :=
    fun h => Bool.false_ne_true ((trial_apt _ _).mp h).symm
  have nb (r : Bool) : ¬ SafeAt 1 (trial true r) :=
    fun h => Bool.false_ne_true ((trial_safe _ _).mp h).symm
  exact ⟨⟨⟨⟨_, trial_adroit true false⟩, a _, nb _⟩,
    ⟨⟨_, trial_adroit false true⟩, b _, na _⟩⟩,
    ⟨⟨_, trial_adroit false false⟩, a _, b _⟩,
    ⟨⟨_, trial_adroit true true⟩, na _, nb _⟩⟩

/-- Require an apt second-order assessment of the aptness of a first-order belief. -/
def Reflective (a b : Performance W E) :=
  Apt a ∧ Apt b ∧ ∀ w, b.claim w ↔
    (a.claim w ∧ Believes a.scene w a.claim ∧ Adroit a ∧ Credit a)

/-- The second performance must target aptness and also succeed through competence. -/
theorem reflective_strict :
    Strict (fun p : Performance Bool LinkNode × Performance Bool LinkNode =>
      Reflective p.1 p.2) (fun p => Apt p.1) := by
  let a := trial false false
  have h : Apt a := (trial_apt _ _).mpr rfl
  refine ⟨fun _ b => b.1, ⟨(a, trial false true), h,
    fun k => Bool.false_ne_true ((trial_apt _ _).mp k.2.1).symm⟩,
    (a, trial true false), h, (trial_apt _ _).mpr rfl, ?_⟩
  exact fun _ => ⟨fun e => ⟨e, e, h.2⟩, And.left⟩

end PhilLib.Virtue
