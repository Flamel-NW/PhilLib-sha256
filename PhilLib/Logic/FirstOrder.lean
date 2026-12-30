import PhilLib.Foundations.Translation
import PhilLib.Logic.Comparison

/-!
# First-order formulas with equality

Function and relation symbols are indexed by arity. A substitution maps free
variables to terms. Passing a quantifier lifts that map so the new witness
cannot capture any variables in the replacement terms.
-/

namespace PhilLib.FO

open Semantics

/-- The two families of symbols include constants and sentence letters at arity zero. -/
structure Signature where
  func : Nat → Type
  rel : Nat → Type

/-- A finite term tree. Each function takes exactly its declared number of arguments. -/
inductive Term (L : Signature) (V : Type) where
  | var (x : V)
  | app {n : Nat} (f : L.func n) (args : Fin n → Term L V)

/-- A binder adds a new variable at none and embeds the old ones via some. -/
inductive Formula (L : Signature) : Type → Type 1 where
  | pred {V n} (p : L.rel n) (args : Fin n → Term L V) : Formula L V
  | eq {V} (x y : Term L V) : Formula L V
  | neg {V} (p : Formula L V) : Formula L V
  | conj {V} (p q : Formula L V) : Formula L V
  | ex {V} (p : Formula L (Option V)) : Formula L V

/-- An interpretation with total functions and classical relations. -/
structure Model (L : Signature) (D : Type) where
  func : ∀ {n}, L.func n → (Fin n → D) → D
  rel : ∀ {n}, L.rel n → (Fin n → D) → Prop

variable {L : Signature} {V U D : Type}

/-- Extend a variable environment with the bound object. -/
def extend (ρ : V → D) (d : D) : Option V → D
  | none => d
  | some x => ρ x

/-- Interpret all occurrences of a function by the same operation. -/
def value (m : Model L D) (ρ : V → D) : Term L V → D
  | .var x => ρ x
  | .app f ts => m.func f (fun i => value m ρ (ts i))

/-- Evaluate with quantifiers restricted to E. Equality compares the objects themselves. -/
def evalOn (E : D → Prop) (m : Model L D) {V : Type} (ρ : V → D) : Formula L V → Prop
  | .pred p ts => m.rel p (fun i => value m ρ (ts i))
  | .eq t u => value m ρ t = value m ρ u
  | .neg p => ¬ evalOn E m ρ p
  | .conj p q => evalOn E m ρ p ∧ evalOn E m ρ q
  | .ex p => ∃ d, E d ∧ evalOn E m (extend ρ d) p

/-- Standard unrestricted evaluation. Impose Nonempty D for the usual nonempty convention. -/
def eval (m : Model L D) (ρ : V → D) := evalOn (fun _ => True) m ρ

/-- Satisfaction for closed formulas on a fixed carrier. -/
def holds (D : Type) : Satisfaction (Formula L Empty) (Model L D) :=
  fun m p => eval m Empty.elim p

/-- Universal quantification defined by classical duality. -/
def all (p : Formula L (Option V)) : Formula L V := .neg (.ex (.neg p))

/-- A universal tests precisely the objects in the quantifier range. -/
theorem all_iff (E : D → Prop) (m : Model L D) (ρ : V → D) (p : Formula L (Option V)) :
    evalOn E m ρ (all p) ↔ ∀ d, E d → evalOn E m (extend ρ d) p :=
  ⟨fun h d e => Classical.byContradiction fun n => h ⟨d, e, n⟩,
    fun h ⟨d, e, n⟩ => n (h d e)⟩

/-- Parallel term substitution evaluates each replacement in the original environment. -/
def replace (σ : V → Term L U) : Term L V → Term L U
  | .var x => σ x
  | .app f ts => .app f (fun i => replace σ (ts i))

/-- Substitution on terms agrees with changing the assignment. -/
theorem value_replace (m : Model L D) (ρ : U → D) (σ : V → Term L U) (t : Term L V) :
    value m ρ (replace σ t) = value m (fun x => value m ρ (σ x)) t := by
  induction t with
  | var => rfl
  | app f ts ih => exact congrArg (m.func f) (funext ih)

/-- Shift a term under one new binder. -/
def weaken (t : Term L V) : Term L (Option V) := replace (fun x => .var (some x)) t

/-- The value of a shifted term cannot depend on the new witness. -/
theorem value_weaken (m : Model L D) (ρ : V → D) (d : D) (t : Term L V) :
    value m (extend ρ d) (weaken t) = value m ρ t :=
  value_replace m (extend ρ d) (fun x => .var (some x)) t

/-- Keep the bound variable fixed and shift each replacement under the binder. -/
def lift (σ : V → Term L U) : Option V → Term L (Option U)
  | none => .var none
  | some x => weaken (σ x)

/-- Capture-avoiding simultaneous substitution for all free variables. -/
def substitute {V U : Type} (σ : V → Term L U) : Formula L V → Formula L U
  | .pred p ts => .pred p (fun i => replace σ (ts i))
  | .eq t u => .eq (replace σ t) (replace σ u)
  | .neg p => .neg (substitute σ p)
  | .conj p q => .conj (substitute σ p) (substitute σ q)
  | .ex p => .ex (substitute (lift σ) p)

/-- The substitution lemma holds for arbitrary quantifier ranges, including empty ones. -/
theorem substitution (E : D → Prop) (m : Model L D) (ρ : U → D)
    (σ : V → Term L U) (p : Formula L V) :
    evalOn E m ρ (substitute σ p) ↔ evalOn E m (fun x => value m ρ (σ x)) p := by
  induction p generalizing U with
  | pred | eq => simp only [substitute, evalOn, value_replace]
  | neg _ ih => exact not_congr (ih ρ σ)
  | conj _ _ ih ik => exact and_congr (ih ρ σ) (ik ρ σ)
  | ex p ih =>
    refine exists_congr fun d => and_congr_right' ?_
    have eq : (fun x => value m (extend ρ d) (lift σ x)) =
        extend (fun x => value m ρ (σ x)) d := by
      funext x
      cases x with
      | none => rfl
      | some x => exact value_weaken m ρ d (σ x)
    exact (ih (extend ρ d) (lift σ)).trans (by rw [eq])

/-- Instantiate the distinguished variable by a term, leaving all other variables free. -/
def instantiate (t : Term L V) (p : Formula L (Option V)) : Formula L V :=
  substitute (extend Term.var t) p

/-- Instantiating a formula has the same effect as assigning the value of the term. -/
theorem instance_iff (E : D → Prop) (m : Model L D) (ρ : V → D)
    (t : Term L V) (p : Formula L (Option V)) :
    evalOn E m ρ (instantiate t p) ↔ evalOn E m (extend ρ (value m ρ t)) p := by
  apply (substitution E m ρ (extend Term.var t) p).trans
  have eq : (fun x => value m ρ (extend Term.var t x)) = extend ρ (value m ρ t) := by
    funext x
    cases x <;> rfl
  rw [eq]

/-- Co-denoting terms are substitutable in this extensional first-order language. -/
theorem substitutivity (E : D → Prop) (m : Model L D) (ρ : V → D) (t u : Term L V) :
    Comparison.Equivalent (fun p => evalOn E m ρ (instantiate t p))
      (fun p => evalOn E m ρ (instantiate u p)) ↔ value m ρ t = value m ρ u := by
  constructor
  · intro h
    let p : Formula L (Option V) := .eq (.var none) (weaken u)
    have b := ((instance_iff E m ρ t p).symm.trans (h p)).trans (instance_iff E m ρ u p)
    simp only [p, evalOn, value, value_weaken] at b
    exact b.mpr rfl
  · intro e p
    simp only [instance_iff, e]

end PhilLib.FO
