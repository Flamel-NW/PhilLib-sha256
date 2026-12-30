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

/-! ## Extensional descriptions and stronger readings -/

/-- Replacing the two verdicts pointwise preserves existence of a joint model.
No witness on a different carrier is supplied by this rule. -/
theorem Compatible.congr {S : M → Prop} (p : Equivalent P R) (q : Equivalent Q S) :
    Compatible P Q ↔ Compatible R S :=
  exists_congr fun m => and_congr (p m) (q m)

/-- A stronger reading specified by one extra clause is strict precisely if the
base admits both a failure and a success of the extra clause. -/
theorem Equivalent.strict_conj_iff (h : Equivalent R (fun m => P m ∧ Q m)) :
    Strict R P ↔ Separates P Q ∧ Compatible P Q := by
  constructor
  · rintro ⟨_, ⟨m, p, n⟩, x, r⟩
    exact ⟨⟨m, p, fun q => n ((h m).mpr ⟨p, q⟩)⟩, x, (h x).mp r⟩
  · rintro ⟨⟨m, p, n⟩, x, a, b⟩
    exact ⟨fun y r => ((h y).mp r).1,
      ⟨m, p, fun r => n ((h m).mp r).2⟩, x, (h x).mpr ⟨a, b⟩⟩

/-- A conjunction is equivalent to its first clause exactly if that clause
already suffices for the second. Neither clause need have a model. -/
theorem equivalent_and_iff :
    Equivalent P (fun m => P m ∧ Q m) ↔ Implies P Q :=
  ⟨fun h m p => ((h m).mp p).2, fun h m => ⟨fun p => ⟨p, h m p⟩, And.left⟩⟩

/-- A pointwise redescription on each side preserves strictness, including
the witness and the failure of the converse. -/
theorem Strict.congr {S : M → Prop} (p : Equivalent P R) (q : Equivalent Q S) :
    Strict P Q ↔ Strict R S := by
  constructor
  · rintro ⟨h, ⟨x, b, a⟩, y, w⟩
    exact ⟨fun m r => (q m).mp (h m ((p m).mpr r)),
      ⟨x, (q x).mp b, fun r => a ((p x).mpr r)⟩, y, (p y).mp w⟩
  · rintro ⟨h, ⟨x, b, a⟩, y, w⟩
    exact ⟨fun m r => (q m).mpr (h m ((p m).mp r)),
      ⟨x, (q x).mpr b, fun r => a ((p x).mp r)⟩, y, (p y).mpr w⟩

/-- A strict comparison supplies nonemptiness of the weaker reading too. -/
theorem Strict.weaker (h : Strict P Q) : ∃ m, Q m :=
  h.witness.imp h.forward

/-- A separating instance of the first reading can also refute a stronger
conclusion, or support a weaker premise. Both directions matter. -/
theorem Separates.weaken {S : M → Prop} (h : Separates P Q)
    (left : Implies P R) (right : Implies S Q) : Separates R S := by
  obtain ⟨m, p, n⟩ := h
  exact ⟨m, left m p, fun s => n (right m s)⟩

/-! ## Conflicts with explicit feasibility -/

/-- Incompatibility suffices for conflict once each position has its own model. -/
theorem conflict_iff_of_instances (p : ∃ m, P m) (q : ∃ m, Q m) :
    Conflict P Q ↔ ¬ Compatible P Q :=
  ⟨Conflict.incompatible, fun no => ⟨p, q, no⟩⟩

/-- A conflict has no preferred order of presentation. -/
theorem Conflict.symm (h : Conflict P Q) : Conflict Q P :=
  ⟨h.right, h.left, fun ⟨m, q, p⟩ => h.incompatible ⟨m, p, q⟩⟩

/-- A conflict transfers along a common interpretation of the two new readings.
Only joint models must map to joint models. Individual feasibility must be
checked on the new carrier. No translation of either reading in isolation
or coverage of all the old models follows from the joint condition. -/
theorem Conflict.transfer {N : Type v} {U V : N → Prop} (h : Conflict P Q)
    (f : N → M) (joint : ∀ n, U n → V n → P (f n) ∧ Q (f n))
    (u : ∃ n, U n) (v : ∃ n, V n) : Conflict U V :=
  ⟨u, v, fun ⟨n, a, b⟩ => h.incompatible ⟨f n, joint n a b⟩⟩

/-- Two individually realizable conflicting readings both imply a weaker one.
The first is then strictly stronger than that common consequence. -/
theorem Conflict.strict_of_common (h : Conflict P Q) (p : Implies P R) (q : Implies Q R) :
    Strict P R :=
  ⟨p, h.incomparable.rightOnly.weaken q (fun _ => id), h.left⟩

/-- With unrestricted verdict predicates, prescribing exactly Q conflicts with
an otherwise possible constraint A precisely when Q fails A. -/
theorem conflict_criterion_iff {A : (M → Prop) → Prop} (possible : ∃ v, A v) :
    Conflict A (fun v => Equivalent v Q) ↔ ¬ A Q := by
  rw [conflict_iff_of_instances possible ⟨Q, fun _ => Iff.rfl⟩]
  exact ⟨fun no a => no ⟨Q, a, fun _ => Iff.rfl⟩,
    fun no ⟨_, a, e⟩ => no (e.eq ▸ a)⟩

/-! ## Universal tests on a domain -/

/-- Universal tests on all predicates reverse domain inclusion. The converse
uses P itself as a test, which a restricted object language may lack. -/
theorem universal_iff_subset : Implies (Implies P) (Implies Q) ↔ Implies Q P :=
  ⟨fun h => h P (fun _ => id), fun h _ k => h.trans k⟩

/-- For nested domains a lost point gives a strict expansion of the universal
verdicts. The always-true test supplies feasibility, even on empty domains. -/
theorem strict_universal_iff (h : Implies Q P) :
    Strict (Implies P) (Implies Q) ↔ Separates P Q := by
  rw [← not_implies_iff, ← universal_iff_subset, not_implies_iff]
  exact ⟨Strict.converseFails, fun s =>
    ⟨universal_iff_subset.mpr h, s, fun _ => True, fun _ _ => trivial⟩⟩

end PhilLib.Comparison
