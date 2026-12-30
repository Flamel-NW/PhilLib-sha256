import PhilLib.Language.ProjectionSyntax

/-!
# Pointwise and uniform orders of presupposition checks

On one pair of inputs the strong test agrees with passing at least one
sequential order. Requiring a common order across a context is stronger.
-/

namespace PhilLib.Language.ProjectionOrders

open Comparison Projection

variable {W A : Type}

/-- Support computed by strong conjunction throughout a formula. -/
def parallel (v : A → PartialTruth) : Formula A → PartialTruth
  | .atom a => v a
  | .neg p => negate (parallel v p)
  | .conj p q => strong (parallel v p,parallel v q)

/-- Preservation of positive and negative support. -/
def Extends (x y : PartialTruth) := (x.positive → y.positive) ∧ (x.negative → y.negative)

/-- Switching all conjunctions to strong evaluation preserves either
kind of determinate answer, even under negation. -/
theorem preserves (v : A → PartialTruth) (p : Formula A) :
    Extends (eval v p) (parallel v p) := by
  induction p with
  | atom => exact ⟨id,id⟩
  | neg p h => exact ⟨h.2,h.1⟩
  | conj p q h k =>
    refine ⟨fun a => ⟨h.1 a.1,k.1 a.2⟩,?_⟩
    rintro (a|b)
    · exact .inl (h.2 a)
    · exact .inr (k.2 b.2)

/-- Strong evaluation is defined throughout the context. -/
def Symmetric (v : W → A → PartialTruth) (p : Formula A) (c : Intension W) :=
  ∀ w, c w → (parallel (v w) p).Defined

/-- The dynamic projection test suffices for strong definedness. -/
theorem license (v : W → A → PartialTruth) (p : Formula A) :
    Implies (Licensed v p) (Symmetric v p) := by
  intro c h w a
  exact ((projection_iff _ _ _).mp h w a).imp
    (preserves _ _).1 (preserves _ _).2

/-- Present a pair of values to the atomic conjunction. -/
def input (v : W → Inputs) (w : W) (b : Bool) := if b then (v w).1 else (v w).2

/-- The order parameter chooses which atom goes first. -/
def pair (b : Bool) : Formula Bool := .conj (.atom b) (.atom (!b))

/-- An order may be chosen separately at each world. -/
theorem adaptive (v : W → Inputs) :
    Equivalent (Symmetric (input v) (pair true))
      (fun c => ∀ w, c w → ∃ b, (eval (input v w) (pair b)).Defined) := by
  intro c
  constructor
  · intro h w a
    rcases (either_order (v w)).mp (h w a) with k|k
    · exact ⟨true,k⟩
    · exact ⟨false,k⟩
  · intro h w a
    obtain ⟨b,e⟩ := h w a
    apply (either_order (v w)).mpr
    cases b
    · exact .inr e
    · exact .inl e

/-- A single order must pass the dynamic test on the entire context. -/
def Uniform (v : W → Inputs) (c : Intension W) :=
  ∃ b, Licensed (input v) (pair b) c

/-- A common order exists exactly when all worlds pass forward
or all worlds pass backward. -/
theorem uniform_iff (v : W → Inputs) :
    Equivalent (Uniform v) (fun c =>
      (∀ w, c w → Forward (v w)) ∨ (∀ w, c w → Backward (v w))) := by
  intro c
  constructor
  · rintro ⟨b,h⟩
    cases b
    · exact .inr ((projection_iff _ _ _).mp h)
    · exact .inl ((projection_iff _ _ _).mp h)
  · rintro (h|h)
    · exact ⟨true,(projection_iff _ _ _).mpr h⟩
    · exact ⟨false,(projection_iff _ _ _).mpr h⟩

/-- With one live world the two orders of quantification agree. -/
theorem singleton (w : W) :
    Equivalent (fun v => Uniform v (fun x => x = w))
      (fun v => Symmetric (input v) (pair true) (fun x => x = w)) := by
  intro v
  refine Iff.trans ?_ (adaptive v _).symm
  constructor
  · rintro ⟨b,h⟩ x e
    exact ⟨b,(projection_iff _ _ _).mp h x e⟩
  · intro h
    obtain ⟨b,k⟩ := h w rfl
    exact ⟨b,(projection_iff _ _ _).mpr (by rintro _ rfl; exact k)⟩

/-- One world requires forward order and the other the reverse order. -/
theorem uniform_strict :
    Strict (fun v : Bool → Inputs => Uniform v (fun _ => True))
      (fun v => Symmetric (input v) (pair true) (fun _ => True)) := by
  obtain ⟨x,f,n⟩ := order_independent.leftOnly
  obtain ⟨y,b,m⟩ := order_independent.rightOnly
  refine ⟨?_,⟨fun w => if w then x else y,?_,?_⟩,
    ⟨fun _ => x,(uniform_iff _ _).mpr (.inl fun _ _ => f)⟩⟩
  · rintro v ⟨a,h⟩
    exact (adaptive v _).mpr fun w e => ⟨a,(projection_iff _ _ _).mp h w e⟩
  · rintro (_|_) _
    · exact (either_order y).mpr (.inr b)
    · exact (either_order x).mpr (.inl f)
  · intro h
    rcases (uniform_iff _ _).mp h with u|u
    · exact m (u false trivial)
    · exact n (u true trivial)

/-- Negating a conjunction exposes the extra negative support of the
strong reading as a difference in positive support. -/
theorem negated_strict :
    Strict (fun v : Inputs => (eval (input (fun _ : Unit => v) ()) (.neg (pair true))).positive)
      (fun v => (parallel (input (fun _ : Unit => v) ()) (.neg (pair true))).positive) := by
  refine ⟨fun v => (preserves (input (fun _ : Unit => v) ()) (.neg (pair true))).1,
    ⟨(missing,assertion False),.inr id,?_⟩,
    ⟨(assertion False,missing),.inl id⟩⟩
  rintro (h|h)
  · exact h
  · exact h.1

end PhilLib.Language.ProjectionOrders
