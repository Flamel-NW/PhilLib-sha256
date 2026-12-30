import PhilLib.Language.Descriptions
import PhilLib.Logic.Background

/-!
# Character, content and circumstance

A use context supplies content. A circumstance evaluates that content. The term
fragment retains object and descriptive contributions as distinct constructors.
The sentence fragment compares only truth conditions within one structure.
-/

namespace PhilLib.Language.Character

open Comparison
variable {C W D : Type}

/-- Two possible contributions of a singular term in a context. -/
inductive Contribution (W D : Type) where
  | object (d : D)
  | description (a : Description W D)

/-- Extensional evaluation forgets how the contribution was presented. -/
def denote : Contribution W D → W → D
  | .object d => fun _ => d
  | .description a => a.bearer

/-- A term character supplies a contribution for each context of use. -/
abbrev Term (C W D : Type) := C → Contribution W D

/-- The contextual contribution of a directly referring term is the object itself. -/
def Direct (t : Term C W D) := ∀ c, ∃ d, t c = .object d

/-- Variation of circumstance leaves designation unchanged when the context is fixed. -/
def RigidAtUse (t : Term C W D) := ∀ c, Rigid (denote (t c))

/-- The content supplied by a character is independent of the context. -/
def Constant {A : Type} (t : C → A) := ∀ c c', t c = t c'

/-- A pure agent indexical takes the agent of a context as its contribution. -/
def speaker (agent : C → D) : Term C W D := fun c => .object (agent c)

/-- A uniquely identifying condition with a constant bearer. -/
def singleton (d : D) : Description W D :=
  ⟨fun _ x => x = d, fun _ => d, fun _ => rfl, fun _ _ h => h⟩

/-- An agent indexical has constant content exactly when the agent never changes. -/
theorem speaker_constant :
    Equivalent (fun agent : C → D => Constant (speaker (W := W) agent)) Constant := by
  intro agent
  constructor
  · intro h c c'
    exact Contribution.object.inj (h c c')
  · intro h c c'
    exact congrArg Contribution.object (h c c')

/-- Object contribution guarantees rigidity for every context of use. -/
theorem direct_rigid : Implies (Direct (C := C) (W := W) (D := D)) RigidAtUse := by
  intro t direct c
  obtain ⟨d, h⟩ := direct c
  rw [h]
  exact fun _ _ => rfl

/-- A description can be rigid and extensionally indistinguishable from the indexical. -/
theorem rigid_descriptive_copy (agent : C → D) (c₀ : C) :
    ∃ t : Term C W D, (∀ c, denote (t c) = denote (speaker agent c)) ∧
      RigidAtUse t ∧ ¬ Direct t := by
  refine ⟨fun c => .description (singleton (agent c)), fun _ => rfl, fun _ _ _ => rfl, ?_⟩
  intro h
  obtain ⟨_, he⟩ := h c₀
  cases he

/-- Direct contribution is strictly stronger than fixed-context rigidity. -/
theorem direct_strict (c₀ : C) (agent : C → D) :
    Strict (Direct (C := C) (W := W) (D := D)) RigidAtUse := by
  obtain ⟨t, _, hr, hn⟩ := rigid_descriptive_copy (W := W) agent c₀
  exact ⟨direct_rigid, ⟨t, hr, hn⟩, ⟨speaker agent, fun c => ⟨agent c, rfl⟩⟩⟩

/-- Descriptive rigidity amounts to agreement of both modal scopes at every context. -/
theorem descriptive_scope :
    Equivalent (fun a : C → Description W D => RigidAtUse (fun c => .description (a c)))
      (fun a => ∀ c w, Equivalent (a c).Dicto ((a c).Re w)) := by
  intro a
  exact ⟨fun h c => (Description.scope_iff_rigid (a c)).mpr (h c),
    fun h c => (Description.scope_iff_rigid (a c)).mp (h c)⟩

/-- A term can vary along either axis, both axes, or neither. -/
theorem rigidity_constant_independent :
    Independent (RigidAtUse (C := Bool) (W := Bool) (D := Bool)) Constant := by
  let mixed : Term Bool Bool Bool :=
    fun c => if c then .object true else .description Description.varies
  refine ⟨⟨⟨speaker id, fun _ _ _ => rfl, ?_⟩,
    ⟨fun _ => .description Description.varies, fun _ _ => rfl, ?_⟩⟩,
    ⟨fun _ => .object true, fun _ _ _ => rfl, fun _ _ => rfl⟩, ⟨mixed, ?_, ?_⟩⟩
  · exact fun h => Bool.false_ne_true (Contribution.object.inj (h false true))
  · exact fun h => Bool.false_ne_true (h false false true)
  · exact fun h => Bool.false_ne_true (h false false true)
  · intro h
    have bad : Contribution.object true = Contribution.description Description.varies :=
      h true false
    cases bad

/-- A sentence character is represented by its truth conditions at each context. -/
abbrev Sentence (C W : Type) := C → Intension W

/-- Truth in each context at its own circumstance, within a fixed structure. -/
def AtUse (actual : C → W) (s : Sentence C W) := ∀ c, s c (actual c)

/-- Every content expressed is true throughout the space of circumstances. -/
def Everywhere (s : Sentence C W) := ∀ c, Valid (s c)

/-- Actuality resets the circumstance while keeping the context fixed. -/
def actually (actual : C → W) (s : Sentence C W) : Sentence C W :=
  fun c _ => s c (actual c)

/-- Each sentence agrees with its actuality claim at every context of use. -/
theorem actuality_agreement (actual : C → W) (s : Sentence C W) :
    AtUse actual (fun c w => s c w ↔ actually actual s c w) :=
  fun _ => Iff.rfl

/-- Necessity at every context entails truth at every context of use. -/
theorem everywhere_atUse (actual : C → W) : Implies Everywhere (AtUse actual) :=
  fun _ h c => h c (actual c)

/-- Truth at use need not survive evaluation away from the use circumstance. -/
theorem contingent_atUse :
    Strict Everywhere (AtUse (id : Bool → Bool)) := by
  let s : Sentence Bool Bool := fun _ w => w = true
  refine ⟨everywhere_atUse _, ⟨fun c w => s c w ↔ actually id s c w,
    actuality_agreement id s, ?_⟩, ⟨fun _ _ => True, fun _ _ => trivial⟩⟩
  exact fun h => Bool.false_ne_true ((h true false).mpr rfl)

/-- On constant sentence characters, the reverse inference works for all sentences
exactly when every circumstance occurs as the actual circumstance of some context. -/
theorem coverage_iff (c₀ : C) (actual : C → W) :
    Implies (restrict Constant (AtUse actual)) (restrict Constant Everywhere) ↔
      ∀ w, ∃ c, actual c = w := by
  constructor
  · intro h w
    let s : Sentence C W := fun _ v => ∃ c, actual c = v
    exact h ⟨s, fun _ _ => rfl⟩ (fun c => ⟨c, rfl⟩) c₀ w
  · intro cover s h c w
    obtain ⟨d, rfl⟩ := cover w
    exact (show s.val d = s.val c from s.property d c) ▸ h d

/-- Coverage and invariant content recover equivalence on the restricted carrier. -/
theorem constant_equivalence (actual : C → W) (cover : ∀ w, ∃ c, actual c = w) :
    Equivalent (restrict Constant (AtUse actual)) (restrict Constant Everywhere) := by
  intro s
  constructor
  · intro h c
    exact (coverage_iff c actual).mpr cover s h c
  · exact everywhere_atUse actual s.val

end PhilLib.Language.Character
