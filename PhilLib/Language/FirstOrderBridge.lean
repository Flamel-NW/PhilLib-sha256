import PhilLib.Language.DescriptionSyntax
import PhilLib.Logic.FirstOrder

/-!
# Descriptions and quantifier order

Inject the existing unary vocabulary into first-order syntax with additional
binary relations. In the expansion part of the argument those relations
can even be empty. They are unrestricted in the target semantics.
-/

namespace PhilLib.Language.Monadic

open Semantics Comparison

/-- Keep unary and binary predicate symbols distinct. -/
inductive Predicate (P B : Type) : Nat → Type where
  | unary (p : P) : Predicate P B 1
  | binary (b : B) : Predicate P B 2

/-- No constants are needed, even when the object domain is empty. -/
def relational (P B : Type) : FO.Signature := ⟨fun _ => Empty, Predicate P B⟩

variable {P B D V : Type}

/-- Translate every monadic formula, preserving binder depth and equality. -/
def intoFO (B : Type) {V : Type} : Formula P V → FO.Formula (relational P B) V
  | .pred p x => .pred (Predicate.unary p) (fun _ => .var x)
  | .eq x y => .eq (.var x) (.var y)
  | .neg p => .neg (intoFO B p)
  | .conj p q => .conj (intoFO B p) (intoFO B q)
  | .ex p => .ex (intoFO B p)

/-- Forget all binary predicates and read a unary tuple as its sole member. -/
def unaryPart (m : FO.Model (relational P B) D) : P → D → Prop :=
  fun p x => m.rel (Predicate.unary p) (fun _ => x)

/-- Interpret unary and binary predicate symbols on the same objects. -/
def expandRelations (I : P → D → Prop) (R : B → D → D → Prop) :
    FO.Model (relational P B) D where
  func f := Empty.elim f
  rel := fun {_} a xs => match a with
    | Predicate.unary p => I p (xs 0)
    | Predicate.binary b => R b (xs 0) (xs 1)

/-- Truth is preserved even for open formulas with nested quantifiers. -/
theorem intoFO_truth (m : FO.Model (relational P B) D) (p : Formula P V) (ρ : V → D) :
    FO.eval m ρ (intoFO B p) ↔ eval (unaryPart m) ρ p := by
  induction p with
  | pred | eq => exact Iff.rfl
  | neg _ ih => exact not_congr (ih ρ)
  | conj _ _ ih ik => exact and_congr (ih ρ) (ik ρ)
  | ex p ih =>
    refine exists_congr fun d => ?_
    have e : FO.extend ρ d = extend ρ d := by funext x; cases x <;> rfl
    exact (and_iff_right trivial).trans (by rw [e]; exact ih _)

/-- A conservative change of vocabulary for sentences. -/
def firstOrder (P B D : Type) :
    Translation (holds (P := P) D) (FO.holds (L := relational P B) D) :=
  ⟨intoFO B, unaryPart, fun m p => intoFO_truth m p Empty.elim⟩

/-- No assumption on the new binary relations can enter the direct image. -/
theorem relational_conservative (B D : Type) (Γ : Theory (Sentence P)) :
    (firstOrder P B D).Conservative Γ ((firstOrder P B D).image Γ) := by
  apply Translation.conservative_image
  exact fun I => ⟨expandRelations I (fun _ _ _ => False), rfl⟩

/-- The earlier analysis of a Russellian description survives in the larger language. -/
theorem relational_description (F G : P) :
    Equivalent (fun m : FO.Model (relational P B) D =>
      FO.holds D m (intoFO B (description F G false)))
      (fun m => The (unaryPart m F) (unaryPart m G)) :=
  fun m => (intoFO_truth m _ Empty.elim).trans (positive_iff F G _)

/-- The binary formula Rxy with its arguments in the indicated order. -/
def pair (b : B) (x y : V) : FO.Formula (relational P B) V :=
  .pred (Predicate.binary b) (fun i => if i.val = 0 then .var x else .var y)

/-- Every object bears the relation to some possibly different object. -/
def dependent (b : B) : FO.Formula (relational P B) Empty :=
  FO.all (.ex (pair b (some none) none))

/-- A single object is related from every object. -/
def uniform (b : B) : FO.Formula (relational P B) Empty :=
  .ex (FO.all (pair b none (some none)))

/-- The difference in binding order recovers the two readings of the binary relation. -/
theorem orders (I : P → D → Prop) (R : B → D → D → Prop) (b : B) :
    (FO.holds D (expandRelations I R) (uniform b) ↔ ∃ y, ∀ x, R b x y) ∧
    (FO.holds D (expandRelations I R) (dependent b) ↔ ∀ x, ∃ y, R b x y) := by
  simp only [FO.holds, FO.eval, uniform, dependent, pair, FO.evalOn, FO.all_iff,
    true_and, true_implies]
  exact ⟨Iff.rfl, Iff.rfl⟩

/-- On two objects the identity relation separates dependent and uniform witnesses. -/
theorem quantifier_strict :
    Strict (fun R : Unit → Bool → Bool → Prop =>
      FO.holds Bool (expandRelations (fun _ : Empty => fun _ => False) R) (uniform ()))
      (fun R => FO.holds Bool (expandRelations (fun _ : Empty => fun _ => False) R)
        (dependent ())) := by
  let I : Empty → Bool → Prop := fun _ _ => False
  constructor
  · intro R h
    obtain ⟨y, hy⟩ := (orders I R ()).1.mp h
    exact (orders I R ()).2.mpr fun x => ⟨y, hy x⟩
  · refine ⟨fun _ => Eq, (orders I _ ()).2.mpr (fun x => ⟨x, rfl⟩), fun h => ?_⟩
    obtain ⟨y, hy⟩ := (orders I _ ()).1.mp h
    exact Bool.false_ne_true ((hy false).trans (hy true).symm)
  · exact ⟨fun _ _ _ => True, (orders I _ ()).1.mpr ⟨true, fun _ => trivial⟩⟩

end PhilLib.Language.Monadic
