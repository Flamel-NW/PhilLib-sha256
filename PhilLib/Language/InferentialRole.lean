import PhilLib.Language.TruthConditions

/-!
# Inferential role and truth conditions

The practice of permitting single-premise inferences is represented by a
preorder. This fragment measures inferential role by both upstream and
downstream links. Truth conditions are supplied separately unless a
representation is explicitly constructed.
-/

namespace PhilLib.Language.InferentialRole

open Comparison TruthConditions ManyValued

/-- Single-premise licenses with identity and chaining. -/
structure Practice (S : Type) where
  allows : S → S → Prop
  identity : ∀ p, allows p p
  chain : ∀ p q r, allows p q → allows q r → allows p r

variable {S W : Type}

/-- An inference is licensed by the proposed truth conditions if it preserves truth. -/
def semantic (v : S → Intension W) : Practice S :=
  ⟨fun p q => Entails (v p) (v q), fun _ _ => id, fun _ _ _ a b w h => b w (a w h)⟩

/-- Both the licenses leading to the sentences and those flowing from them coincide. -/
def SameRole (r : Practice S) (pq : S × S) :=
  (∀ x, r.allows x pq.1 ↔ r.allows x pq.2) ∧
  (∀ x, r.allows pq.1 x ↔ r.allows pq.2 x)

/-- Mutual single-premise derivability. -/
def Mutual (r : Practice S) (pq : S × S) := r.allows pq.1 pq.2 ∧ r.allows pq.2 pq.1

/-- Agreement of truth conditions over all circumstances in the model. -/
def SameTruth (v : S → Intension W) (pq : S × S) := Equivalent (v pq.1) (v pq.2)

/-- Reflexivity and chaining reduce the whole role test to two licenses. -/
theorem role_iff (r : Practice S) : Equivalent (SameRole r) (Mutual r) := by
  rintro ⟨p, q⟩
  constructor
  · exact fun h => ⟨(h.1 p).mp (r.identity p), (h.1 q).mpr (r.identity q)⟩
  · rintro ⟨a, b⟩
    exact ⟨fun x => ⟨fun h => r.chain x p q h a, fun h => r.chain x q p h b⟩,
      fun x => ⟨r.chain q p x b, r.chain p q x a⟩⟩

/-- All licensed steps preserve truth. -/
def Sound (r : Practice S) (v : S → Intension W) :=
  ∀ p q, r.allows p q → Entails (v p) (v q)

/-- The practice licenses every step that preserves truth. -/
def Complete (r : Practice S) (v : S → Intension W) :=
  ∀ p q, Entails (v p) (v q) → r.allows p q

/-- Soundness suffices to transfer agreement from roles to truth conditions. -/
theorem sound_transfer {r : Practice S} {v : S → Intension W} (h : Sound r v) :
    Implies (SameRole r) (SameTruth v) := by
  intro pq e
  obtain ⟨a, b⟩ := (role_iff r pq).mp e
  exact fun w => ⟨h _ _ a w, h _ _ b w⟩

/-- Completeness gives the converse transfer. -/
theorem complete_transfer {r : Practice S} {v : S → Intension W} (h : Complete r v) :
    Implies (SameTruth v) (SameRole r) :=
  fun pq e => (role_iff _ pq).mpr
    ⟨h _ _ (fun w => (e w).mp), h _ _ (fun w => (e w).mpr)⟩

/-- Taking semantic entailment as the practice reproduces the original identity test. -/
theorem semantic_iff (v : S → Intension W) :
    Equivalent (SameRole (semantic v)) (SameTruth v) :=
  equivalent_iff.mpr ⟨sound_transfer (fun _ _ h => h), complete_transfer (fun _ _ h => h)⟩

/-- Starting with the practice instead, a circumstance can represent everything
licensed by one supposition. -/
def fromPremise (r : Practice S) (p : S) : Intension S := fun x => r.allows x p

/-- Every preorder is represented by truth preservation in its principal theories. -/
theorem representation (r : Practice S) (p : S) :
    Equivalent (r.allows p) (fun q => Entails (fromPremise r p) (fromPremise r q)) :=
  fun q => ⟨fun a x b => r.chain x p q b a, fun h => h p (r.identity p)⟩

/-- The representation also recovers role identity. -/
theorem represented_role (r : Practice S) :
    Equivalent (SameRole r) (SameTruth (fromPremise r)) :=
  equivalent_iff.mpr ⟨sound_transfer (fun p q => (representation r p q).mp),
    complete_transfer (fun p q => (representation r p q).mpr)⟩

/-- In a practice licensing only identity, one cannot infer a sentence
from its double negation even when they have identical truth conditions. -/
theorem sound_strict (v : Unit → Intension W) :
    Strict (SameRole (⟨Eq, fun _ => rfl, fun _ _ _ h e => h.trans e⟩ : Practice (Formula Unit)))
      (SameTruth (content v)) := by
  let p : Formula Unit := .atom ()
  let r : Practice (Formula Unit) := ⟨Eq, fun _ => rfl, fun _ _ _ h e => h.trans e⟩
  refine ⟨sound_transfer ?_, ⟨(p, .neg (.neg p)), ?_, ?_⟩, (p, p), ?_⟩
  · rintro _ _ rfl
    exact fun _ => id
  · exact fun _ => ⟨fun a n => n a, fun h => Classical.byContradiction h⟩
  · exact fun h => nomatch ((role_iff r _).mp h).1
  · exact (role_iff r _).mpr ⟨rfl, rfl⟩

/-- Two letters obtain at opposite circumstances. -/
def readings (a : Bool) : Intension Bool := fun w => a = w

/-- Restrict the practice to truth preservation at one designated circumstance. -/
def localPractice : Practice (Formula Bool) :=
  semantic (fun p (_ : Unit) => content readings p true)

/-- Full truth agreement suffices in this complete but unsound local practice.
The atom true and a tautology agree locally and diverge elsewhere. -/
theorem complete_strict : Strict (SameTruth (content readings)) (SameRole localPractice) := by
  let p : Formula Bool := .atom true
  let q : Formula Bool := .disj p (.neg p)
  refine ⟨complete_transfer (fun _ _ h _ => h true), ⟨(p, q), ?_, ?_⟩,
    (p, p), fun _ => Iff.rfl⟩
  · exact (role_iff _ _).mpr ⟨fun _ h => .inl h, fun _ _ => rfl⟩
  · exact fun h => Bool.false_ne_true ((h false).mpr
      (.inr (fun e => Bool.false_ne_true e.symm))).symm

/-- With two different designated circumstances and no soundness or
completeness assumption, the tests can vary independently. -/
theorem local_independence :
    Independent (SameRole localPractice)
      (SameTruth (fun p (_ : Unit) => content readings p false)) := by
  let p : Formula Bool := .atom true
  let q : Formula Bool := .atom false
  let t : Formula Bool := .disj p (.neg p)
  have truth : ∀ w, content readings t w := fun w => Classical.em (true = w)
  have no : ¬ content readings p false := fun h => Bool.false_ne_true h.symm
  have bad : ¬ content readings q true := Bool.false_ne_true
  refine ⟨⟨⟨(p, t), (role_iff _ _).mpr ⟨fun _ _ => truth _, fun _ _ => rfl⟩,
      fun h => no ((h ()).mpr (truth _))⟩,
    ⟨(q, t), fun _ => ⟨fun _ => truth _, fun _ => rfl⟩, ?_⟩⟩,
    ⟨(p, p), (role_iff _ _).mpr ⟨fun _ => id, fun _ => id⟩, fun _ => Iff.rfl⟩,
    ⟨(p, q), ?_, fun h => no ((h ()).mpr rfl)⟩⟩
  · exact fun h => bad (((role_iff _ _).mp h).2 () (truth _))
  · exact fun h => bad (((role_iff _ _).mp h).1 () rfl)

end PhilLib.Language.InferentialRole
