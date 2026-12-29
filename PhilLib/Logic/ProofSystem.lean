import PhilLib.Logic.Frames

/-!
# From syntax to semantics

An inductive type separates formulas from their interpretations. The Hilbert calculus includes all
classical tautologies, K, additional axioms supplied by the user, modus ponens, and necessitation.
We prove soundness without assuming completeness.
-/

namespace PhilLib.Modal

inductive Formula (Atom : Type) where
  | atom (a : Atom)
  | bot
  | imp (p q : Formula Atom)
  | box (p : Formula Atom)

variable {A W : Type}

/-- Interpret propositional connectives while treating atoms and boxed formulas as inputs. -/
def propositional (v : Formula A → Prop) : Formula A → Prop
  | .bot => False
  | .imp p q => propositional v p → propositional v q
  | f => v f

def Tautology (p : Formula A) := ∀ v, propositional v p

/-- Interpret the syntactic box using the semantic Box operator. -/
def eval (R : Relation W) (v : A → Intension W) : Formula A → Intension W
  | .atom a => v a
  | .bot => fun _ => False
  | .imp p q => fun w => eval R v p w → eval R v q w
  | .box p => Box R (eval R v p)

/-- Assigning atoms and boxed subformulas their current truth values preserves the formula's truth value. -/
theorem eval_propositional (R : Relation W) (v : A → Intension W)
    (w : W) (p : Formula A) :
    propositional (fun f => eval R v f w) p ↔ eval R v p w := by
  induction p with
  | imp p q ih iq => exact imp_congr ih iq
  | _ => rfl

/-- Additional axioms must hold globally to support necessitation. -/
inductive Provable (extra : Formula A → Prop) : Formula A → Prop
  | taut {p} : Tautology p → Provable extra p
  | ax {p} : extra p → Provable extra p
  | k (p q) : Provable extra (.imp (.box (.imp p q)) (.imp (.box p) (.box q)))
  | mp {p q} : Provable extra (.imp p q) → Provable extra p → Provable extra q
  | nec {p} : Provable extra p → Provable extra (.box p)

/-- Induction on derivations establishes global validity from globally valid additional axioms. -/
theorem sound {extra : Formula A → Prop} {p : Formula A}
    (h : Provable extra p) (R : Relation W) (v : A → Intension W)
    (valid : ∀ f, extra f → Valid (eval R v f)) : Valid (eval R v p) := by
  induction h with
  | taut ht => exact fun w => (eval_propositional R v w _).mp (ht _)
  | ax he => exact valid _ he
  | k p q =>
    exact fun _ h hp => box_mp (p := eval R v p) (q := eval R v q) h hp
  | mp _ _ ih ip => exact fun w => ih w (ip w)
  | nec _ ih => exact necessitate R ih

/-- Derive monotonicity of necessity inside the calculus. -/
theorem regularity {extra : Formula A → Prop} {p q : Formula A}
    (h : Provable extra (.imp p q)) : Provable extra (.imp (.box p) (.box q)) :=
  .mp (.k p q) (.nec h)

/-- One atom under all valuations suffices to test reflexivity. -/
theorem valid_T_iff (R : Relation W) (a : A) :
    (∀ v : A → Intension W, Valid (eval R v (.imp (.box (.atom a)) (.atom a)))) ↔
      Frame.Reflexive R := by
  rw [← Frame.t_iff]
  exact ⟨fun h p => h (fun _ => p), fun h v => h (v a)⟩

/-- Soundness and a one-world frame without edges show that K cannot derive T. -/
theorem not_provable_T (a : A) :
    ¬ Provable (fun _ => False) (.imp (.box (.atom a)) (.atom a)) := by
  intro h
  have ht := sound h (fun (_ _ : Unit) => False) (fun _ _ => False)
    (fun _ he => False.elim he)
  exact ht () (fun _ he => he)

end PhilLib.Modal
