import PhilLib.Logic.FirstOrder
import PhilLib.Logic.ManyValued

/-!
# Free logic with an inner quantifier range

Every term receives an outer value. Denotation here means that this value
lies in E. Negative and neutral readings test the whole tuple of arguments
at the point of predication. The neutral variant uses strong Kleene clauses.
-/

namespace PhilLib.FO.Free

open ManyValued (Value NoGap NoGlut)
open Comparison

variable {L : Signature} {V D : Type}

/-- Positive, strict negative and truth-gappy atomic predication. -/
inductive Policy where
  | positive
  | negative
  | neutral

/-- P gives the classical outer verdict and definedness covers every argument. -/
def atom (definedness P : Prop) : Policy → Value
  | .positive => ⟨P, ¬ P⟩
  | .negative => ⟨definedness ∧ P, ¬ (definedness ∧ P)⟩
  | .neutral => ⟨definedness ∧ P, definedness ∧ ¬ P⟩

/-- Truth and falsity support on the entire first-order syntax.
Existential falsity requires refutation at every inner object. -/
def assess (k : Policy) (E : D → Prop) (m : Model L D) {V : Type} (ρ : V → D) :
    Formula L V → Value
  | .pred p ts => atom (∀ i, E (value m ρ (ts i))) (m.rel p (fun i => value m ρ (ts i))) k
  | .eq t u => atom (E (value m ρ t) ∧ E (value m ρ u)) (value m ρ t = value m ρ u) k
  | .neg p => (assess k E m ρ p).negate
  | .conj p q => ⟨(assess k E m ρ p).pos ∧ (assess k E m ρ q).pos,
      (assess k E m ρ p).neg ∨ (assess k E m ρ q).neg⟩
  | .ex p => ⟨∃ d, E d ∧ (assess k E m (extend ρ d) p).pos,
      ∀ d, E d → (assess k E m (extend ρ d) p).neg⟩

/-- No atomic policy here ever both affirms and denies the same predication. -/
theorem consistent_atom (k : Policy) (d p : Prop) : NoGlut (atom d p k) := by
  cases k with
  | positive | negative => exact fun h => h.2 h.1
  | neutral => exact fun h => h.2.2 h.1.2

/-- Truth gaps are allowed but truth gluts never arise, including under binders. -/
theorem consistent (k : Policy) (E : D → Prop) (m : Model L D) (ρ : V → D)
    (p : Formula L V) : NoGlut (assess k E m ρ p) := by
  induction p with
  | pred | eq => exact consistent_atom _ _ _
  | neg _ ih => exact fun h => ih ρ h.symm
  | conj _ _ ih ik =>
    exact fun h => h.2.elim (fun n => ih ρ ⟨h.1.1, n⟩) (fun n => ik ρ ⟨h.1.2, n⟩)
  | ex _ ih =>
    rintro ⟨⟨d, e, a⟩, b⟩
    exact ih _ ⟨a, b d e⟩

/-- On the positive reading, truth support is exactly restricted classical evaluation. -/
theorem positive_iff (E : D → Prop) (m : Model L D) (ρ : V → D) (p : Formula L V) :
    ((assess .positive E m ρ p).pos ↔ evalOn E m ρ p) ∧
    ((assess .positive E m ρ p).neg ↔ ¬ evalOn E m ρ p) := by
  induction p with
  | pred | eq => exact ⟨Iff.rfl, Iff.rfl⟩
  | neg _ ih => exact ⟨(ih ρ).2, (ih ρ).1.trans
      ⟨fun a n => n a, fun h => Classical.byContradiction h⟩⟩
  | conj _ _ ih ik =>
    refine ⟨and_congr (ih ρ).1 (ik ρ).1, (or_congr (ih ρ).2 (ik ρ).2).trans ?_⟩
    exact ⟨fun h a => h.elim (fun n => n a.1) (fun n => n a.2), fun h =>
      (Classical.em _).symm.imp_right fun a b => h ⟨a, b⟩⟩
  | ex _ ih =>
    refine ⟨exists_congr fun d => and_congr_right' (ih (extend ρ d)).1, ?_⟩
    exact ⟨fun h ⟨d, e, a⟩ => (ih _).2.mp (h d e) a,
      fun h d e => (ih _).2.mpr fun a => h ⟨d, e, a⟩⟩

/-- If every outer object denotes, the three policies agree even under quantifiers. -/
theorem total_agreement (k : Policy) (E : D → Prop) (h : ∀ x, E x)
    (m : Model L D) (ρ : V → D) (p : Formula L V) :
    assess k E m ρ p = assess .positive E m ρ p := by
  induction p with
  | pred | eq =>
    cases k <;> simp [assess, atom, h]
  | neg _ ih => exact congrArg Value.negate (ih ρ)
  | conj _ _ ih ik => simp only [assess, ih, ik]
  | ex _ ih => simp only [assess, ih]

/-- Under strict negative semantics, self-identity expresses existence. -/
theorem negative_identity (E : D → Prop) (m : Model L D) (ρ : V → D) :
    Equivalent (fun t => (assess .negative E m ρ (.eq t t)).pos)
      (fun t => E (value m ρ t)) :=
  fun _ => ⟨fun h => h.1.1, fun e => ⟨⟨e, e⟩, rfl⟩⟩

/-- Under neutral semantics, self-identity is determinate exactly for denoting terms. -/
theorem neutral_identity (E : D → Prop) (m : Model L D) (ρ : V → D) :
    Equivalent (fun t => NoGap (assess .neutral E m ρ (.eq t t)))
      (fun t => E (value m ρ t)) :=
  fun _ => ⟨fun h => h.elim (fun a => a.1.1) (fun b => b.1.1), fun e => .inl ⟨⟨e, e⟩, rfl⟩⟩

/-- Outside the inner domain self-identity is true, false or gappy, respectively. -/
theorem empty_name (E : D → Prop) (m : Model L D) (ρ : V → D) (t : Term L V)
    (h : ¬ E (value m ρ t)) :
    (assess .positive E m ρ (.eq t t)).pos ∧
    (assess .negative E m ρ (.eq t t)).neg ∧
    ¬ NoGap (assess .neutral E m ρ (.eq t t)) :=
  ⟨rfl, fun a => h a.1.1, fun a => h ((neutral_identity E m ρ t).mp a)⟩

/-- Universal instantiation for a fixed term, uniformly over all matrix formulas. -/
def UI (E : D → Prop) (m : Model L D) (ρ : V → D) (t : Term L V) :=
  ∀ p, evalOn E m ρ (all p) → evalOn E m ρ (instantiate t p)

/-- Existential generalization in the same positive semantics. -/
def EG (E : D → Prop) (m : Model L D) (ρ : V → D) (t : Term L V) :=
  ∀ p, evalOn E m ρ (instantiate t p) → evalOn E m ρ (.ex p)

/-- The converse uses the matrix x ≠ t, with t shifted under the binder. -/
theorem ui_iff (E : D → Prop) (m : Model L D) (ρ : V → D) :
    Equivalent (UI E m ρ) (fun t => E (value m ρ t)) := by
  intro t
  constructor
  · intro h
    apply Classical.byContradiction
    intro n
    let p : Formula L (Option V) := .neg (.eq (.var none) (weaken t))
    have a : evalOn E m ρ (all p) := by
      apply (all_iff E m ρ p).mpr
      intro d e
      change d ≠ value m (extend ρ d) (weaken t)
      rw [value_weaken]
      exact fun eq => n (Eq.mp (congrArg E eq) e)
    exact (instance_iff E m ρ t p).mp (h p a) (value_weaken m ρ _ t).symm
  · exact fun e p a => (instance_iff E m ρ t p).mpr ((all_iff E m ρ p).mp a _ e)

/-- The converse uses x = t, and so depends on outer identity. -/
theorem eg_iff (E : D → Prop) (m : Model L D) (ρ : V → D) :
    Equivalent (EG E m ρ) (fun t => E (value m ρ t)) := by
  intro t
  constructor
  · intro h
    let p : Formula L (Option V) := .eq (.var none) (weaken t)
    obtain ⟨d, e, a⟩ := h p ((instance_iff E m ρ t p).mpr (value_weaken m ρ _ t).symm)
    have eq : d = value m ρ t := Eq.trans a (value_weaken m ρ d t)
    exact Eq.mp (congrArg E eq) e
  · exact fun e p a => ⟨_, e, (instance_iff E m ρ t p).mp a⟩

/-- Both unrestricted inference schemata have exactly the same domain of safe terms. -/
theorem ui_eg (E : D → Prop) (m : Model L D) (ρ : V → D) :
    Equivalent (UI E m ρ) (EG E m ρ) :=
  (ui_iff E m ρ).trans (eg_iff E m ρ).symm

end PhilLib.FO.Free
