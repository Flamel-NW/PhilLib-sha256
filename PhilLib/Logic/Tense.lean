import PhilLib.Logic.Time
import PhilLib.Logic.Background

/-!
# Prior's tense operators and the minimal tense calculus

F and G look forward along a supplied relation. P and H look backward.
The base calculus Kt uses converse relations and makes no assumption that
time is transitive, linear, discrete or unbounded. On a strict ordering the
present is excluded in all four clauses.
-/

namespace PhilLib.Tense

open Comparison

variable {T A : Type}

/-- Reverse the temporal direction. -/
def reverse (r : Relation T) : Relation T := fun t u => r u t

/-- Some later instant. -/
abbrev F (r : Relation T) := Diamond r

/-- All later instants. -/
abbrev G (r : Relation T) := Box r

/-- Some earlier instant. -/
abbrev P (r : Relation T) := Diamond (reverse r)

/-- All earlier instants. -/
abbrev H (r : Relation T) := Box (reverse r)

/-- Testing both interaction schemata recovers the converse relation
even if future and past were initially specified independently. -/
theorem converse_iff :
    Equivalent (fun rs : Relation T × Relation T =>
      (∀ p, Entails p (Box rs.1 (Diamond rs.2 p))) ∧
      (∀ p, Entails p (Box rs.2 (Diamond rs.1 p))))
      (fun rs => rs.2 = reverse rs.1) := by
  rintro ⟨r, s⟩
  dsimp only
  rw [box_diamond_return_iff, box_diamond_return_iff]
  constructor
  · rintro ⟨gp, hf⟩
    funext t u
    exact propext ⟨hf t u, gp u t⟩
  · rintro rfl
    exact ⟨fun _ _ => id, fun _ _ => id⟩

/-- A past or future universal modality. -/
inductive Direction where
  | past | future

/-- A two-modal propositional language. -/
inductive Formula (A : Type) where
  | atom (a : A)
  | bot
  | imp (p q : Formula A)
  | box (d : Direction) (p : Formula A)

/-- Use the same ordering for both directions. -/
def access (r : Relation T) : Direction → Relation T
  | .past => reverse r
  | .future => r

/-- The dual existential modality gives P or F, according to the direction. -/
def sometime (d : Direction) (p : Formula A) : Formula A :=
  .imp (.box d (.imp p .bot)) .bot

/-- Interpret nested changes of direction at their successive instants. -/
def eval (r : Relation T) (v : A → Intension T) : Formula A → Intension T
  | .atom a => v a
  | .bot => fun _ => False
  | .imp p q => fun w => eval r v p w → eval r v q w
  | .box d p => Box (access r d) (eval r v p)

/-- The two derived operators recover existential quantification. -/
theorem sometime_iff (r : Relation T) (v : A → Intension T) (d : Direction)
    (p : Formula A) : Equivalent (eval r v (sometime d p)) (Diamond (access r d) (eval r v p)) :=
  fun w => (diamond_dual _ _ w).symm

/-- Truth under an assignment to the Boolean skeleton. -/
def propositional (v : Formula A → Prop) : Formula A → Prop
  | .bot => False
  | .imp p q => propositional v p → propositional v q
  | p => v p

/-- Kt with the two interaction schemata and necessitation in either direction. -/
inductive Derives : Formula A → Prop where
  | taut {p} : (∀ v, propositional v p) → Derives p
  | k (d p q) : Derives (.imp (.box d (.imp p q)) (.imp (.box d p) (.box d q)))
  | gp (p) : Derives (.imp p (.box .future (sometime .past p)))
  | hf (p) : Derives (.imp p (.box .past (sometime .future p)))
  | mp {p q} : Derives (.imp p q) → Derives p → Derives q
  | nec (d) {p} : Derives p → Derives (.box d p)

/-- Fixing the current instant supplies a propositional valuation. -/
theorem skeleton (r : Relation T) (v : A → Intension T) (p : Formula A) (t : T) :
    propositional (fun q => eval r v q t) p ↔ eval r v p t := by
  induction p with
  | imp _ _ ih ik => exact imp_congr ih ik
  | _ => exact Iff.rfl

/-- Soundness of Kt on arbitrary temporal relations. -/
theorem sound {p : Formula A} (h : Derives p) (r : Relation T) (v : A → Intension T) :
    Valid (eval r v p) := by
  induction h with
  | taut e => exact fun t => (skeleton r v _ t).mp (e _)
  | k d a b => exact fun _ h g => box_mp (p := eval r v a) (q := eval r v b) h g
  | gp a => exact fun t h u e => (sometime_iff r v .past a u).mpr ⟨t, e, h⟩
  | hf a => exact fun t h u e => (sometime_iff r v .future a u).mpr ⟨t, e, h⟩
  | mp _ _ ih ik => exact fun t => ih t (ik t)
  | nec _ _ ih => exact necessitate _ ih

/-- Not every temporal flow continues. A last instant refutes the schema Gp → Fp. -/
theorem end_counterexample (a : A) :
    ¬ Derives (.imp (.box .future (.atom a)) (sometime .future (.atom a))) := by
  intro h
  let r : Relation Unit := fun _ _ => False
  let v : A → Intension Unit := fun _ _ => False
  obtain ⟨_, e, _⟩ := (sometime_iff r v .future (.atom a) ()).mp
    (sound h r v () (fun _ e => e))
  exact e

/-- Every pair of related instants has an intermediate instant. -/
def Dense (r : Relation T) := ∀ x y, r x y → ∃ z, r x z ∧ r z y

/-- Collapsing an iterated future is exactly transitivity. -/
theorem collapse_iff :
    Equivalent (fun r : Relation T => ∀ p, Entails (F r (F r p)) (F r p)) Frame.Transitive := by
  intro r
  constructor
  · exact fun h x y z e => (diamond_transfer_iff r r y x).mp (fun p a => h p x ⟨y, e, a⟩) z
  · rintro h p x ⟨y, e, a⟩
    exact (diamond_transfer_iff r r y x).mpr (fun z => h x y z e) p a

/-- The reverse implication is exactly density, with no ordering assumptions. -/
theorem expansion_iff :
    Equivalent (fun r : Relation T => ∀ p, Entails (F r p) (F r (F r p))) Dense := by
  intro r
  have nest := Time.during_followedBy r r
  constructor
  · exact fun h x => (diamond_transfer_iff r (Time.followedBy r r) x x).mp
      fun p a => (nest p x).mpr (h p x a)
  · exact fun h p x a => (nest p x).mp
      ((diamond_transfer_iff r (Time.followedBy r r) x x).mpr (h x) p a)

/-- Successors of one instant are comparable, allowing equality. -/
def ForwardLinear (r : Relation T) :=
  ∀ t u z, r t u → r t z → Time.Comparable r u z

/-- A point is comparable with any point sharing a predecessor with it.
This is the frame test expressed by PFp → (Pp ∨ p ∨ Fp). -/
def LinF (r : Relation T) :=
  ∀ p, Entails (P r (F r p)) (fun w => P r p w ∨ p w ∨ F r p w)

/-- Forward linearity is local above each instant. -/
theorem lin_iff : Equivalent (LinF (T := T)) ForwardLinear := by
  intro r
  have nest := Time.during_followedBy (reverse r) r
  constructor
  · intro h t u z e g
    exact (diamond_intro_iff_edge (Time.Comparable r) u z).mp fun p a =>
      (Time.during_comparable r p u).mpr (h p u ⟨t,e,z,g,a⟩)
  · intro h p w a
    obtain ⟨z,⟨t,e,g⟩,b⟩ := (nest p w).mpr a
    exact (Time.during_comparable r p w).mp ⟨z,h t w z e g,b⟩

/-- The past-linearity postulate of the existing future cones validates the
time-reversed schema even when future branches are unresolved. -/
theorem cone_past {J : Type} (c : Time.Cone T J) : LinF (reverse c.before) := by
  apply (lin_iff _).mpr
  intro t u z e g
  rcases c.pastLinear u z t e g with eq | b | b
  · exact .inl eq
  · exact .inr (.inr b)
  · exact .inr (.inl b)

/-- Strict, transitive flows used to test the independence of the two linearities. -/
def StrictFlow (r : Relation T) := (∀ x, ¬ r x x) ∧ Frame.Transitive r

/-- Future and past linearity are independent even on strict partial orders.
A split, a merge, an antichain and a two-by-two order witness the four cases. -/
theorem linearities :
    Independent (restrict (StrictFlow (T := Fin 4)) LinF)
      (restrict StrictFlow (fun r => LinF (reverse r))) := by
  let split : Relation (Fin 4) := fun x y => x = 0 ∧ y ≠ 0
  let merge : Relation (Fin 4) := fun x y => x ≠ 0 ∧ y = 0
  let flat : Relation (Fin 4) := fun _ _ => False
  let grid : Relation (Fin 4) := fun x y => x.val < 2 ∧ 2 ≤ y.val
  refine ⟨⟨⟨⟨merge, ?_⟩, ?_, ?_⟩, ⟨⟨split, ?_⟩, ?_, ?_⟩⟩,
    ⟨⟨flat, ?_⟩, ?_, ?_⟩, ⟨⟨grid, ?_⟩, ?_, ?_⟩⟩
  all_goals simp only [restrict, lin_iff _, ForwardLinear, Time.Comparable, reverse,
    StrictFlow, Frame.Transitive, merge, split, flat, grid] <;> decide

end PhilLib.Tense
