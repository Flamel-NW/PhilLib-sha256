import PhilLib.Logic.Comparison

/-!
# Comparisons under background assumptions

Restrict the class of models once, then apply the ordinary comparison predicates.
The witness fields in strictness, conflict and independence now range over the
same restricted class as their universal conditions. A stronger background
preserves a universal implication but may discard its converse countermodel.
-/

namespace PhilLib.Comparison

universe u
variable {M : Type u}

/-- Restrict a position to models satisfying the background B. -/
def restrict (B P : M → Prop) (m : {x : M // B x}) : Prop := P m.val

/-- Some admissible model realizes P. -/
def RealizableUnder (B P : M → Prop) := ∃ m, B m ∧ P m

/-- P implies Q on all B-models. This may hold vacuously. -/
def ImpliesUnder (B P Q : M → Prop) := Implies (restrict B P) (restrict B Q)

/-- P and Q agree on every B-model, possibly without any positive instance. -/
def EquivalentUnder (B P Q : M → Prop) := Equivalent (restrict B P) (restrict B Q)

/-- Some B-model satisfies P and falsifies Q. -/
def SeparatesUnder (B P Q : M → Prop) := Separates (restrict B P) (restrict B Q)

/-- P and Q have a joint model satisfying the background. -/
def CompatibleUnder (B P Q : M → Prop) := Compatible (restrict B P) (restrict B Q)

/-- P implies Q, with a positive instance and a converse countermodel inside B. -/
def StrictUnder (B P Q : M → Prop) := Strict (restrict B P) (restrict B Q)

/-- No B-model realizes both positions, but B admits each separately. -/
def ConflictUnder (B P Q : M → Prop) := Conflict (restrict B P) (restrict B Q)

/-- All four combinations of P and Q occur among B-models. -/
def IndependentUnder (B P Q : M → Prop) := Independent (restrict B P) (restrict B Q)

variable {B C P Q R : M → Prop}

/-- Use an ordinary implication under any additional assumption. -/
theorem Implies.under (h : Implies P Q) (B : M → Prop) : ImpliesUnder B P Q :=
  fun m => h m.val

/-- Read a relative implication without constructing a subtype. -/
theorem impliesUnder_iff : ImpliesUnder B P Q ↔ ∀ m, B m → P m → Q m :=
  ⟨fun h m b => h ⟨m, b⟩, fun h m => h m.val m.property⟩

/-- A relative implication can fail only in a model satisfying the background. -/
theorem not_impliesUnder_iff : ¬ ImpliesUnder B P Q ↔ SeparatesUnder B P Q :=
  not_implies_iff

/-- The two directions of a relative equivalence use the same background. -/
theorem equivalentUnder_iff :
    EquivalentUnder B P Q ↔ ImpliesUnder B P Q ∧ ImpliesUnder B Q P :=
  equivalent_iff

/-- Strengthening the background preserves implication. -/
theorem ImpliesUnder.strengthen (h : ImpliesUnder B P Q) (k : Implies C B) :
    ImpliesUnder C P Q :=
  fun m => h ⟨m.val, k m.val m.property⟩

/-- Strengthening the background preserves equivalence. -/
theorem EquivalentUnder.strengthen (h : EquivalentUnder B P Q) (k : Implies C B) :
    EquivalentUnder C P Q :=
  fun m => h ⟨m.val, k m.val m.property⟩

/-- With different backgrounds the composed implication holds on their intersection. -/
theorem ImpliesUnder.compose (h : ImpliesUnder B P Q) (k : ImpliesUnder C Q R) :
    ImpliesUnder (fun m => B m ∧ C m) P R :=
  fun m p => k ⟨m.val, m.property.2⟩ (h ⟨m.val, m.property.1⟩ p)

/-- A relative implication and a positive antecedent yield a joint witness. -/
theorem ImpliesUnder.compatible (h : ImpliesUnder B P Q) (hp : RealizableUnder B P) :
    CompatibleUnder B P Q := by
  obtain ⟨m, b, p⟩ := hp
  exact ⟨⟨m, b⟩, p, h ⟨m, b⟩ p⟩

/-- Expose both witnesses needed to certify strictness on a restricted model class. -/
theorem strictUnder_iff :
    StrictUnder B P Q ↔ ImpliesUnder B P Q ∧ RealizableUnder B P ∧ SeparatesUnder B Q P := by
  constructor
  · rintro ⟨h, k, ⟨m, hp⟩⟩
    exact ⟨h, ⟨m.val, m.property, hp⟩, k⟩
  · rintro ⟨h, ⟨m, b, hp⟩, k⟩
    exact ⟨h, k, ⟨m, b⟩, hp⟩

/-- An implication becomes an equivalence precisely when the background rules out
every converse countermodel. The equivalence can still be vacuous. -/
theorem ImpliesUnder.equivalent_iff (h : ImpliesUnder B P Q) :
    EquivalentUnder B P Q ↔ ¬ SeparatesUnder B Q P := by
  rw [equivalentUnder_iff, ← not_impliesUnder_iff]
  exact ⟨fun e n => n e.2, fun nn => ⟨h, Classical.byContradiction nn⟩⟩

/-- A realized implication either collapses to equivalence or is strict. -/
theorem ImpliesUnder.strict_iff (h : ImpliesUnder B P Q) (hp : RealizableUnder B P) :
    StrictUnder B P Q ↔ ¬ EquivalentUnder B P Q := by
  rw [strictUnder_iff, h.equivalent_iff]
  exact ⟨fun w n => n w.2.2, fun nn => ⟨h, hp, Classical.byContradiction nn⟩⟩

/-- Conflict requires separate satisfiability under the same background. -/
theorem conflictUnder_iff :
    ConflictUnder B P Q ↔
      RealizableUnder B P ∧ RealizableUnder B Q ∧ ¬ CompatibleUnder B P Q := by
  constructor
  · rintro ⟨⟨m, p⟩, ⟨n, q⟩, k⟩
    exact ⟨⟨m.val, m.property, p⟩, ⟨n.val, n.property, q⟩, k⟩
  · rintro ⟨⟨m, b, p⟩, ⟨n, c, q⟩, k⟩
    exact ⟨⟨⟨m, b⟩, p⟩, ⟨⟨n, c⟩, q⟩, k⟩

/-- An existing conflict survives restriction exactly when both separate witnesses survive. -/
theorem Conflict.restrict_iff (h : Conflict P Q) (B : M → Prop) :
    ConflictUnder B P Q ↔ RealizableUnder B P ∧ RealizableUnder B Q := by
  rw [conflictUnder_iff]
  refine ⟨fun k => ⟨k.1, k.2.1⟩, fun k => ⟨k.1, k.2, ?_⟩⟩
  rintro ⟨m, p, q⟩
  exact h.incompatible ⟨m.val, p, q⟩

/-- Fixing the third commitment of a trilemma turns the first two into a conflict. -/
theorem Trilemma.conflictUnder (h : Trilemma P Q R) : ConflictUnder R P Q := by
  obtain ⟨m, p, r⟩ := h.pr
  obtain ⟨n, q, s⟩ := h.qr
  refine conflictUnder_iff.mpr ⟨⟨m, r, p⟩, ⟨n, s, q⟩, ?_⟩
  rintro ⟨x, a, b⟩
  exact h.impossible x.val a b x.property

/-- Recover a trilemma by also checking that the two positions agree somewhere
when the third commitment is dropped. -/
theorem trilemma_iff_conflictUnder :
    Trilemma P Q R ↔ Compatible P Q ∧ ConflictUnder R P Q := by
  refine ⟨fun h => ⟨h.pq, h.conflictUnder⟩, ?_⟩
  rintro ⟨pq, ⟨⟨m, p⟩, ⟨n, q⟩, k⟩⟩
  exact ⟨pq, ⟨m.val, p, m.property⟩, ⟨n.val, q, n.property⟩,
    fun x a b r => k ⟨⟨x, r⟩, a, b⟩⟩

/-- A restricted class exhibiting all four combinations supplies unrestricted witnesses. -/
theorem IndependentUnder.forget (h : IndependentUnder B P Q) : Independent P Q := by
  obtain ⟨⟨⟨m, p, nq⟩, ⟨n, q, np⟩⟩, ⟨o, a, b⟩, ⟨x, c, d⟩⟩ := h
  exact ⟨⟨⟨m.val, p, nq⟩, ⟨n.val, q, np⟩⟩, ⟨o.val, a, b⟩, x.val, c, d⟩

end PhilLib.Comparison
