import Std

/-!
# Comparing positions on a common class of models

A position is a predicate on models. The carrier can also be a profile, a pair of
alternatives, or a subtype specifying background assumptions. Each strong relation
below records the witnesses needed to distinguish it from a weaker claim.
-/

namespace PhilLib.Comparison

universe u v
variable {M : Type u}

/-- Every model of P is a model of Q. -/
def Implies (P Q : M → Prop) := ∀ m, P m → Q m

/-- The positions agree on every admissible model. -/
def Equivalent (P Q : M → Prop) := ∀ m, P m ↔ Q m

/-- A countermodel to the proposed implication. -/
def Separates (P Q : M → Prop) := ∃ m, P m ∧ ¬ Q m

/-- At least one admissible model satisfies both positions. -/
def Compatible (P Q : M → Prop) := ∃ m, P m ∧ Q m

/-- Strict implication with a satisfiable antecedent and a countermodel to the converse. -/
structure Strict (P Q : M → Prop) : Prop where
  forward : Implies P Q
  converseFails : Separates Q P
  witness : ∃ m, P m

/-- Neither position implies the other. They may still be incompatible. -/
structure Incomparable (P Q : M → Prop) : Prop where
  leftOnly : Separates P Q
  rightOnly : Separates Q P

/-- Logical independence requires witnesses to all four truth-value combinations. -/
structure Independent (P Q : M → Prop) : Prop extends Incomparable P Q where
  both : Compatible P Q
  neither : ∃ m, ¬ P m ∧ ¬ Q m

/-- Each commitment is individually satisfiable, but there is no joint model. -/
structure Conflict (P Q : M → Prop) : Prop where
  left : ∃ m, P m
  right : ∃ m, Q m
  incompatible : ¬ Compatible P Q

/-- Each pair is compatible while the conjunction of all three is impossible. -/
structure Trilemma (P Q R : M → Prop) : Prop where
  pq : Compatible P Q
  pr : Compatible P R
  qr : Compatible Q R
  impossible : ∀ m, P m → Q m → R m → False

/-- Two strict rankings reverse their judgments on at least one pair. -/
def Reversal (P Q : M → M → Prop) := ∃ x y, P x y ∧ Q y x

variable {P Q R : M → Prop}

/-- Extensionally equivalent positions may be substituted in any comparison. -/
theorem Equivalent.eq (h : Equivalent P Q) : P = Q :=
  funext fun m => propext (h m)

/-- Agreement can be read in the reverse direction. -/
theorem Equivalent.symm (h : Equivalent P Q) : Equivalent Q P :=
  fun m => (h m).symm

/-- Chain two characterizations on a common model class. -/
theorem Equivalent.trans (h : Equivalent P Q) (k : Equivalent Q R) : Equivalent P R :=
  fun m => (h m).trans (k m)

/-- A change of model representation preserves validity in the forward direction,
even when some original models have no representative. -/
theorem Implies.pullback {N : Type v} (h : Implies P Q) (f : N → M) :
    Implies (P ∘ f) (Q ∘ f) :=
  fun n => h (f n)

/-- Both directions of an equivalence survive restriction to a subclass of models. -/
theorem Equivalent.pullback {N : Type v} (h : Equivalent P Q) (f : N → M) :
    Equivalent (P ∘ f) (Q ∘ f) :=
  fun n => h (f n)

/-- A countermodel can be transported if every old model has a representative. -/
theorem Separates.pullback {N : Type v} (h : Separates P Q) {f : N → M}
    (onto : ∀ m, ∃ n, f n = m) : Separates (P ∘ f) (Q ∘ f) := by
  obtain ⟨m, hp, hq⟩ := h
  obtain ⟨n, rfl⟩ := onto m
  exact ⟨n, hp, hq⟩

/-- A surjective change of representation preserves both witnesses of strictness. -/
theorem Strict.pullback {N : Type v} (h : Strict P Q) {f : N → M}
    (onto : ∀ m, ∃ n, f n = m) : Strict (P ∘ f) (Q ∘ f) := by
  obtain ⟨m, hp⟩ := h.witness
  obtain ⟨n, rfl⟩ := onto m
  exact ⟨h.forward.pullback f, h.converseFails.pullback onto, n, hp⟩

/-- A semantic implication fails exactly when it has a countermodel. -/
theorem not_implies_iff : ¬ Implies P Q ↔ Separates P Q := by
  classical
  simp [Implies, Separates]

/-- Equivalence amounts to implication in both directions. -/
theorem equivalent_iff : Equivalent P Q ↔ Implies P Q ∧ Implies Q P :=
  ⟨fun h => ⟨fun m => (h m).mp, fun m => (h m).mpr⟩,
    fun h m => ⟨h.1 m, h.2 m⟩⟩

/-- Entailments compose without choices of witnesses. -/
theorem Implies.trans (h : Implies P Q) (k : Implies Q R) : Implies P R :=
  fun m hp => k m (h m hp)

/-- The intermediate countermodel also separates the endpoints. -/
theorem Strict.trans (h : Strict P Q) (k : Strict Q R) : Strict P R := by
  obtain ⟨m, hq, hn⟩ := h.converseFails
  exact ⟨h.forward.trans k.forward, ⟨m, k.forward m hq, hn⟩, h.witness⟩

/-- The stronger theory supplies a joint model. -/
theorem Strict.compatible (h : Strict P Q) : Compatible P Q := by
  obtain ⟨m, hm⟩ := h.witness
  exact ⟨m, hm, h.forward m hm⟩

/-- Strengthening one side preserves incompatibility if the stronger side is realizable. -/
theorem Conflict.strengthen (h : Conflict Q R) (k : Implies P Q) (hp : ∃ m, P m) :
    Conflict P R := by
  refine ⟨hp, h.right, ?_⟩
  rintro ⟨m, hm, hr⟩
  exact h.incompatible ⟨m, k m hm, hr⟩

/-- Separate satisfiability turns incompatibility into two countermodels. -/
theorem Conflict.incomparable (h : Conflict P Q) : Incomparable P Q := by
  obtain ⟨m, hp⟩ := h.left
  obtain ⟨n, hq⟩ := h.right
  exact ⟨⟨m, hp, fun q => h.incompatible ⟨m, hp, q⟩⟩,
    ⟨n, hq, fun p => h.incompatible ⟨n, p, hq⟩⟩⟩

/-- A minimal three-way conflict becomes a binary conflict after combining two positions. -/
theorem Trilemma.combine (h : Trilemma P Q R) : Conflict (fun m => P m ∧ Q m) R := by
  obtain ⟨m, _, hr⟩ := h.pr
  exact ⟨h.pq, ⟨m, hr⟩, fun ⟨n, ⟨p, q⟩, r⟩ => h.impossible n p q r⟩

end PhilLib.Comparison
