import PhilLib.Language.Support
import PhilLib.Logic.Conditionals
import PhilLib.Logic.Quantified
import PhilLib.Logic.ProofSystem

/-! Boundary cases for interpreting results about descriptions, consequence and modal scope. -/

namespace PhilLibTest.LogicFidelity

open PhilLib

section Descriptions
open Language

-- Nonuniqueness with two bearers has the same effect as nonexistence here.
example (G : Bool → Prop) :
    ¬ The (fun _ => True) G ∧ ¬ (presupposing (fun _ => True) G).Defined := by
  apply gap
  rintro ⟨x, _, only⟩
  exact Bool.false_ne_true ((only false trivial).trans (only true trivial).symm)

-- Agreement on a fixed property cannot entail rigidity.
example : (∀ w, Description.varies.Dicto (fun _ _ => True) ↔
                  Description.varies.Re w (fun _ _ => True)) ∧
    ¬ Rigid Description.varies.bearer := by
  refine ⟨fun w => ?_, fun h => Bool.false_ne_true (h false true)⟩
  rw [Description.dicto_iff, Description.re_iff]

-- Opposite endpoints alone allow more than one failure of tolerance.
example : ∃ p : Nat → Prop, p 0 ∧ ¬ p 3 ∧ (p 0 ∧ ¬ p 1) ∧ (p 2 ∧ ¬ p 3) :=
  ⟨fun n => n = 0 ∨ n = 2, by decide⟩

end Descriptions

-- A factor on the image need not extend to every value of the base type.
example : Determines (fun _ : Empty => ()) (id : Empty → Empty) ∧
    ¬ Nonempty (Unit → Empty) :=
  ⟨(fun x => nomatch x), fun ⟨f⟩ => nomatch f ()⟩

-- A false-only conclusion is sufficient but not necessary to refute explosion.
-- The second atom receives a gap here, with neither kind of support.
open ManyValued in
example : ∃ v : Bool → Value, (∀ b, Allows .fde (v b)) ∧
    (eval v (.conj p (.neg p))).pos ∧ Truth.Gap (eval v q) :=
  ⟨fun b => ⟨b = true, b = true⟩, fun _ => trivial, ⟨rfl, rfl⟩,
    Bool.false_ne_true, Bool.false_ne_true⟩

section Conditionals
open Counterfactual Comparison

-- An arbitrary selection can be empty even at a tautological antecedent.
example : CEM (fun (_ : Unit) _ _ => False) () (fun _ => True) ∧
    Would (fun (_ : Unit) _ _ => False) (fun _ => True) (fun _ => False) () :=
  ⟨(cem_iff_atMostOne _ _ _).mpr (fun _ _ h => h.elim), fun _ h => h⟩

-- The flat ranking validates modus ponens while failing unique centering.
example : Implies (Ranked (fun (_ _ : Bool) => 0)) Material ∧
    ¬ Center (fun (_ _ : Bool) => 0) :=
  ⟨(modus_ponens_iff _).mpr (fun _ _ => Nat.le_refl _),
   fun h => Nat.lt_irrefl 0 (h true false Bool.false_ne_true)⟩

-- Failure of antecedent strengthening does not require tied alternatives.
example : ∃ r : Bool → Bool → Nat, (∀ w a, CEM (closest r) w a) ∧
    Would (closest r) (fun _ => True) (fun x => x = false) false ∧
    ¬ Would (closest r) (fun x => x = true) (fun x => x = false) false := by
  let r : Bool → Bool → Nat := fun _ v => if v then 1 else 0
  refine ⟨r, ?_, ?_, ?_⟩
  · intro w
    apply (cem_all_iff_noTies r w).mpr
    intro a b
    cases a <;> cases b <;> simp [r]
  · intro v hv
    have h := hv.2 false trivial
    cases v
    · rfl
    · exact False.elim (Nat.not_succ_le_zero _ h)
  · intro h
    exact Bool.false_ne_true (h true ⟨rfl, by rintro _ rfl; exact Nat.le_refl _⟩).symm

end Conditionals

-- Necessitation of an added axiom can fail if the axiom is only true here.
open Modal in
example : Provable (fun f => f = Formula.atom ()) (.box (.atom ())) ∧
    eval Quantified.step (fun _ w => w = false) (.atom ()) false ∧
    ¬ eval Quantified.step (fun _ w => w = false) (.box (.atom ())) false :=
  ⟨.nec (.ax rfl), rfl, fun h => Bool.false_ne_true (h true ⟨rfl, rfl⟩).symm⟩

-- Both Barcan directions can hold with different populated domains on
-- disconnected components of a reflexive relation.
open Quantified in
example : ∃ E : Domain Bool Bool, Barcan Eq E ∧ ConverseBarcan Eq E ∧
    (∀ w, ∃ x, E w x) ∧ E false ≠ E true := by
  let E : Domain Bool Bool := fun w x => w = x
  have e := (both_iff Eq E).mpr (fun _ _ h => congrArg E h)
  exact ⟨E, e.1, e.2, fun w => ⟨w, rfl⟩,
    fun h => Bool.false_ne_true (Eq.symm ((congrFun h false).mp rfl))⟩

end PhilLibTest.LogicFidelity
