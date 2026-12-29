import Std

/-!
# Possible-world semantics

Propositions are predicates on worlds. Coextensive predicates cannot distinguish modes of presentation.
Independent relations let epistemic, deontic, and metaphysical modalities share the same worlds.
-/

namespace PhilLib

/-- A proposition with a truth value at each world. -/
abbrev Intension (W : Type) := W → Prop

/-- A binary relation between worlds. -/
abbrev Relation (W : Type) := W → W → Prop

variable {W : Type}

/-- Truth at every world. -/
def Valid (p : Intension W) : Prop := ∀ w, p w

/-- Pointwise entailment. -/
def Entails (p q : Intension W) : Prop := ∀ w, p w → q w

/-- Truth at all accessible worlds. -/
def Box (R : Relation W) (p : Intension W) : Intension W :=
  fun w => ∀ v, R w v → p v

/-- Truth at some accessible world. -/
def Diamond (R : Relation W) (p : Intension W) : Intension W :=
  fun w => ∃ v, R w v ∧ p v

/-- Necessitation applies to globally valid propositions. -/
theorem necessitate (R : Relation W) {p : Intension W} (hp : Valid p) :
    Valid (Box R p) := fun _ v _ => hp v

/-- The normal modal axiom K needs no restrictions on accessibility. -/
theorem box_mp {R : Relation W} {p q : Intension W} {w : W}
    (h : Box R (fun v => p v → q v) w) (hp : Box R p w) :
    Box R q w := fun v hv => h v hv (hp v hv)

/-- Necessity preserves pointwise entailment. -/
theorem box_mono (R : Relation W) {p q : Intension W} (h : Entails p q) :
    Entails (Box R p) (Box R q) :=
  fun _ hp v hv => h v (hp v hv)

/-- A conjunction is necessary exactly when both conjuncts are necessary. -/
@[simp] theorem box_and (R : Relation W) (p q : Intension W) (w : W) :
    Box R (fun v => p v ∧ q v) w ↔ Box R p w ∧ Box R q w :=
  ⟨fun h => ⟨fun v hv => (h v hv).1, fun v hv => (h v hv).2⟩,
   fun h v hv => ⟨h.1 v hv, h.2 v hv⟩⟩

/-- Classically, possibility is dual to necessity under negation. -/
theorem diamond_dual (R : Relation W) (p : Intension W) (w : W) :
    Diamond R p w ↔ ¬ Box R (fun v => ¬ p v) w := by
  constructor
  · rintro ⟨v, hv, hp⟩ h
    exact h v hv hp
  · intro h
    exact Classical.byContradiction fun hn => h fun v hv hp => hn ⟨v, hv, hp⟩

end PhilLib
