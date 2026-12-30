import PhilLib.Logic.Quantified
import PhilLib.Logic.Background

/-!
# Existential dependence

The modal-existential readings EDR, EDG and EDA in *Ontological Dependence*
(§§2.1, 3) quantify over all worlds in a common space. Necessitation has
no explanatory force here. Kinds can vary by world. Keeping a single witness
for a role requires more than the presence of a designated individual.
-/

namespace PhilLib.Dependence

open Comparison Quantified

variable {W D : Type}

/-- EDR. Whenever the dependent exists, the particular requisite exists. -/
def Rigid (x y : D) (E : Domain W D) :=
  Entails (fun w => E w x) (fun w => E w y)

/-- EDG. Wherever the dependent exists, some existing individual fills the role. -/
def Generic (x : D) (F E : Domain W D) :=
  ∀ w, E w x → ∃ y, E w y ∧ F w y

/-- A single individual fills the role in every world containing the dependent. -/
def Uniform (x : D) (F E : Domain W D) :=
  ∃ y, ∀ w, E w x → E w y ∧ F w y

/-- There is some rigid requisite from a world-independent class of candidates. -/
def FixedMember (x : D) (K : D → Prop) (E : Domain W D) :=
  ∃ y, K y ∧ Rigid x y E

/-- The dependent exists somewhere. This rules out vacuous necessitation. -/
def Possible (x : D) (E : Domain W D) := ∃ w, E w x

/-- Both individuals occur in precisely the same worlds. -/
def Covary (x y : D) (E : Domain W D) := ∀ w, E w x ↔ E w y

/-- EDA. Rigid necessitation holds in exactly the indicated direction. -/
def Asymmetric (x y : D) (E : Domain W D) := Rigid x y E ∧ ¬ Rigid y x E

/-- Rigid existential dependence is reflexive, even for an impossible object. -/
theorem rigid_self (x : D) (E : Domain W D) : Rigid x x E :=
  fun _ h => h

/-- Rigid existential requirements compose on a common space of worlds. -/
theorem rigid_trans {x y z : D} {E : Domain W D} (h : Rigid x y E) (k : Rigid y z E) :
    Rigid x z E :=
  fun w hw => k w (h w hw)

/-- Mutual rigid dependence records exactly co-variation in existence. -/
theorem covary_iff (x y : D) (E : Domain W D) :
    Covary x y E ↔ Rigid x y E ∧ Rigid y x E :=
  ⟨fun h => ⟨fun w => (h w).mp, fun w => (h w).mpr⟩,
    fun h w => ⟨h.1 w, h.2 w⟩⟩

/-- EDA combines rigid dependence with a world where the requisite exists without the dependent. -/
theorem asymmetric_iff (x y : D) (E : Domain W D) :
    Asymmetric x y E ↔ Rigid x y E ∧ ∃ w, E w y ∧ ¬ E w x := by
  classical
  simp [Asymmetric, Rigid, Entails]

/-- The asymmetric part of rigid existential dependence is transitive. -/
theorem asymmetric_trans {x y z : D} {E : Domain W D}
    (h : Asymmetric x y E) (k : Asymmetric y z E) : Asymmetric x z E :=
  ⟨rigid_trans h.1 k.1, fun hz => h.2 (rigid_trans k.1 hz)⟩

/-- Distinct individuals can co-vary. Their co-variation precludes EDA in either direction. -/
theorem asymmetric_conflict :
    Conflict (restrict (Possible (W := Bool) false) (Asymmetric false true))
      (restrict (Possible false) (Covary false true)) := by
  let E : Domain Bool Bool := fun w x => x = true ∨ w = false
  refine ⟨⟨⟨E, false, .inr rfl⟩, ?_⟩,
    ⟨⟨fun _ _ => True, false, trivial⟩, fun _ => Iff.rfl⟩, ?_⟩
  · exact (asymmetric_iff false true E).mpr
      ⟨fun _ _ => .inl rfl, true, .inl rfl, by simp [E]⟩
  · rintro ⟨m, ha, hc⟩
    exact ha.2 ((covary_iff false true m.val).mp hc).2

/-- A role which picks out a specified individual recovers rigid dependence. -/
theorem singleton_iff (x y : D) :
    Equivalent (Generic (W := W) x (fun _ z => z = y)) (Rigid x y) := by
  intro E
  constructor
  · intro h w hw
    obtain ⟨z, hz, rfl⟩ := h w hw
    exact hz
  · exact fun h w hw => ⟨y, h w hw, rfl⟩

/-- A particular requisite suffices for EDG when it is eligible at every world. -/
theorem generic_of_rigid (x y : D) (F : Domain W D) (hy : ∀ w, F w y) :
    Implies (Rigid x y) (Generic x F) :=
  fun _ h w hx => ⟨y, h w hx, hy w⟩

/-- A uniform bearer supplies a witness to the local existential in every relevant world. -/
theorem uniform_implies_generic (x : D) (F : Domain W D) :
    Implies (Uniform x F) (Generic x F) := by
  rintro E ⟨y, h⟩ w hw
  exact ⟨y, h w hw⟩

/-- On a fixed class and with a possible subject, a uniform witness is exactly a rigid member. -/
theorem fixed_iff (x : D) (K : D → Prop) :
    Equivalent (restrict (Possible (W := W) x) (FixedMember x K))
      (restrict (Possible x) (Uniform x (fun _ => K))) := by
  intro m
  constructor
  · rintro ⟨y, hy, h⟩
    exact ⟨y, fun w hw => ⟨h w hw, hy⟩⟩
  · rintro ⟨y, h⟩
    obtain ⟨w, hw⟩ := m.property
    exact ⟨y, (h w hw).2, fun v hv => (h v hv).1⟩

/-- A subject and two distinct eligible bearers. The subject cannot fill its own role. -/
def bearer : Option Bool → Prop := fun y => y ≠ none

/-- Exactly one bearer is present in each world. Its identity varies across worlds. -/
def alternating : Domain Bool (Option Bool) :=
  fun w y => y = none ∨ y = some w

/-- Switching the unique bearer suffices for EDG without any rigidly required bearer. -/
theorem switching :
    Generic none (fun _ => bearer) alternating ∧ ¬ FixedMember none bearer alternating := by
  refine ⟨fun w _ => ⟨some w, .inr rfl, by simp [bearer]⟩, ?_⟩
  rintro ⟨y, hy, h⟩
  have h₀ := (h false (.inl rfl)).resolve_left hy
  have h₁ := (h true (.inl rfl)).resolve_left hy
  cases h₀.symm.trans h₁

/-- Even with possible subjects and fixed eligibility, requiring one bearer is strictly stronger. -/
theorem fixed_strict :
    Strict (restrict (Possible (W := Bool) none) (FixedMember none bearer))
      (restrict (Possible none) (Generic none (fun _ => bearer))) := by
  refine ⟨fun m h => uniform_implies_generic _ _ m.val ((fixed_iff _ _ m).mp h),
    ⟨⟨alternating, false, .inl rfl⟩, switching⟩, ?_⟩
  exact ⟨⟨fun _ _ => True, false, trivial⟩, some true, by simp [bearer], fun _ _ => trivial⟩

/-- A permanent individual need not keep a contingent role, so EDR alone cannot ensure EDG. -/
theorem role_loss :
    Separates (Rigid (W := Bool) false true)
      (Generic false (fun w y => w = false ∧ y = true)) := by
  refine ⟨fun _ _ => True, fun _ _ => trivial, ?_⟩
  intro h
  obtain ⟨_, _, hw, _⟩ := h true trivial
  cases hw

end PhilLib.Dependence
