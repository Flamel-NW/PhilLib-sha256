import PhilLib.Logic.Basic
import PhilLib.Logic.ManyValued

/-!
# Basic relevant implication

Choose one normal point at which to test validity. At this point the ternary
relation compares every site with itself. At other points it can relate
different sites. Negation tests the Routley star. There are no constants.
-/

namespace PhilLib.Relevance

open Comparison

/-- A pointed simplified Routley–Meyer frame for basic relevant logic B. -/
structure Frame (W : Type) where
  normal : W
  star : W → W
  involution : ∀ w, star (star w) = w
  link : W → W → W → Prop
  diagonal : ∀ u v, link normal u v ↔ u = v

/-- The conditional can be nested on either side of another conditional. -/
inductive Formula (A : Type) where
  | atom (a : A)
  | neg (p : Formula A)
  | conj (p q : Formula A)
  | disj (p q : Formula A)
  | imp (p q : Formula A)

variable {A W : Type}

/-- Evaluate on arbitrary sites, including non-normal ones. -/
def eval (f : Frame W) (v : A → Intension W) : Formula A → Intension W
  | .atom a => v a
  | .neg p => fun w => ¬ eval f v p (f.star w)
  | .conj p q => fun w => eval f v p w ∧ eval f v q w
  | .disj p q => fun w => eval f v p w ∨ eval f v q w
  | .imp p q => fun w => ∀ x y, f.link w x y → eval f v p x → eval f v q y

/-- Quantify over all frames and valuations at the chosen normal point. -/
def Theorem (p : Formula A) :=
  ∀ (W : Type) (f : Frame W) (v : A → Intension W), eval f v p f.normal

/-- At the normal point relevant implication tests inclusion across all sites. -/
theorem normal_iff (f : Frame W) (v : A → Intension W) (p q : Formula A) :
    eval f v (.imp p q) f.normal ↔ Entails (eval f v p) (eval f v q) := by
  refine ⟨fun h x => h x x ((f.diagonal x x).mpr rfl), ?_⟩
  intro h x y e a
  exact (f.diagonal x y).mp e ▸ h x a

/-- Self-implication holds at every normal point. -/
theorem identity (p : Formula A) : Theorem (.imp p p) :=
  fun _ f v => (normal_iff f v p p).mpr fun _ h => h

/-- Detachment at a normal point needs no consistency assumption. -/
theorem detach (f : Frame W) (v : A → Intension W) (p q : Formula A) :
    eval f v (.imp p q) f.normal → eval f v p f.normal → eval f v q f.normal :=
  fun h => (normal_iff f v p q).mp h _

/-- Star involution yields double negation at every site. -/
theorem double_neg (f : Frame W) (v : A → Intension W) (p : Formula A) :
    Equivalent (eval f v (.neg (.neg p))) (eval f v p) := by
  intro w
  simp [eval, f.involution]

/-- Contraposition preserves and reflects validity of the outer implication. -/
theorem contraposition :
    Equivalent (fun pq : Formula A × Formula A => Theorem (.imp pq.1 pq.2))
      (fun pq => Theorem (.imp (.neg pq.2) (.neg pq.1))) := by
  intro pq
  constructor
  · exact fun h _ f v => (normal_iff f v _ _).mpr fun x n a =>
      n ((normal_iff f v _ _).mp (h _ f v) (f.star x) a)
  · intro h W f v
    apply (normal_iff f v _ _).mpr
    intro x a
    exact (double_neg f v _ x).mp fun n => (double_neg f v _ x).mpr a
      ((normal_iff f v _ _).mp (h _ f v) (f.star x) n)

/-- Syntactic occurrence, including negative and embedded positions. -/
def Occurs (a : A) : Formula A → Prop
  | .atom b => a = b
  | .neg p => Occurs a p
  | .conj p q | .disj p q | .imp p q => Occurs a p ∨ Occurs a q

/-- The two sides have at least one atom in common. -/
def Shares (pq : Formula A × Formula A) := ∃ a, Occurs a pq.1 ∧ Occurs a pq.2

/-- At none the link is diagonal. Each other point compares its twin to itself. -/
def separating : Frame (Option Bool) where
  normal := none
  star w := w.map Bool.not
  involution w := by cases w with
    | none => rfl
    | some b => cases b <;> rfl
  link w x y := match w with
    | none => x = y
    | some b => x = some (!b) ∧ y = some b
  diagonal _ _ := Iff.rfl

/-- If all atoms of a formula hold just on the designated side of the pair,
its entire truth pattern on the two non-normal sites is preserved. -/
theorem twin_pattern (v : A → Intension (Option Bool)) (p : Formula A) (b : Bool)
    (h : ∀ a, Occurs a p → ∀ i, v a (some i) ↔ i = b) :
    ∀ i, eval separating v p (some i) ↔ i = b := by
  induction p with
  | atom a => exact h a rfl
  | neg p ih =>
    intro i
    change (¬ eval separating v p (some (!i))) ↔ _
    rw [ih h]
    cases i <;> cases b <;> decide
  | conj p q ih ik =>
    intro i
    simp only [eval, ih (fun a ha => h a (.inl ha)), ik (fun a ha => h a (.inr ha)), and_self]
  | disj p q ih ik =>
    intro i
    simp only [eval, ih (fun a ha => h a (.inl ha)), ik (fun a ha => h a (.inr ha)), or_self]
  | imp p q ih ik =>
    have l := ih (fun a ha => h a (.inl ha))
    have r := ik (fun a ha => h a (.inr ha))
    intro i
    constructor
    · intro himp
      by_cases e : i = b
      · exact e
      · have e' : (!i) = b := by cases i <;> cases b <;> simp_all
        exact (r i).mp (himp _ _ ⟨rfl, rfl⟩ ((l _).mpr e'))
    · rintro e x y ⟨_, rfl⟩ _
      exact (r i).mpr e

/-- Variable sharing is necessary even in the presence of nested implications. -/
theorem variable_sharing :
    Implies (fun pq : Formula A × Formula A => Theorem (.imp pq.1 pq.2)) Shares := by
  rintro ⟨p, q⟩ valid
  apply Classical.byContradiction
  intro n
  let v : A → Intension (Option Bool) := fun a w =>
    (Occurs a p ∧ w = some true) ∨ (¬ Occurs a p ∧ w = some false)
  have l := twin_pattern v p true (by intro a ha i; simp [v, ha])
  have r := twin_pattern v q false (by
    intro a ha i
    have no : ¬ Occurs a p := fun e => n ⟨a, e, ha⟩
    simp [v, no])
  have result := (normal_iff separating v p q).mp (valid _ _ v) _ ((l true).mpr rfl)
  exact Bool.false_ne_true ((r true).mp result).symm

/-- The singleton with fixed star realizes ordinary bivalent truth tables. -/
def singleton : Frame Unit :=
  ⟨(), id, fun _ => rfl, fun _ x y => x = y, fun _ _ => Iff.rfl⟩

/-- The classical reading uses the singleton frame throughout a formula. -/
def ClassicalReading (p : Formula A) := ∀ v, eval singleton v p ()

/-- All occurrences of the conditional reduce to material implication on the singleton. -/
theorem material (v : A → Intension Unit) (p q : Formula A) :
    eval singleton v (.imp p q) () ↔ (eval singleton v p () → eval singleton v q ()) :=
  (normal_iff singleton v p q).trans ⟨fun h => h (), fun h _ => h⟩

/-- A shared atom cannot rescue the inference from p to its negation. -/
theorem sharing_strict (a : A) :
    Strict (fun pq : Formula A × Formula A => Theorem (.imp pq.1 pq.2)) Shares := by
  refine ⟨variable_sharing, ⟨(.atom a, .neg (.atom a)), ⟨a, rfl, rfl⟩, ?_⟩,
    ⟨(.atom a, .atom a), identity _⟩⟩
  exact fun h => detach singleton (fun _ _ => True) _ _ (h _ _ _) trivial trivial

/-- A material implication with a tautological consequent need not be relevant. -/
theorem relevant_strict_classical :
    Strict (Theorem (A := Bool)) ClassicalReading := by
  let pq : Formula Bool × Formula Bool := (.atom true, .imp (.atom false) (.atom false))
  refine ⟨fun _ h => h Unit singleton,
    ⟨.imp pq.1 pq.2, fun v => (material v _ _).mpr fun _ => identity (.atom false) _ singleton v,
      fun h => ?_⟩, ⟨_, identity (.atom true)⟩⟩
  obtain ⟨a, e, d⟩ := variable_sharing pq h
  change a = true at e
  change a = false ∨ a = false at d
  exact Bool.false_ne_true (d.elim id id |>.symm.trans e)

end PhilLib.Relevance
