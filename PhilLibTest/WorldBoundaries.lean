import PhilLib.Logic.Quantified
import PhilLib.Logic.Counterfactual
import PhilLib.Epistemology.KnowledgeBelief
import PhilLib.Religion.Ontological

/-! Clients that vary the object domain, observables or paths one at a time. -/

namespace PhilLibTest.WorldBoundaries
open PhilLib Frame Quantified Counterfactual
universe u v

-- A one-way edge with no return. The invariant is true at the terminal point.
private theorem noReturn : ¬ Reach Quantified.step true false := by
  intro route
  have h := (Reach.iff_invariants _ _ _).mp route (fun b => b = true)
    (fun _ _ _ e => e.2) rfl
  cases h

-- Leaving the frame fixed, the population of the outer type decides whether
-- the two schemata are equivalent for all assignments.
example (D : Type v) :
    Comparison.Equivalent (Barcan (D := D) Quantified.step) (ConverseBarcan Quantified.step) ↔
      ¬ Nonempty D := by
  rw [equivalence_iff_return_if_inhabited]
  exact ⟨fun h pop => noReturn (h pop false true ⟨rfl,rfl⟩), fun empty pop => (empty pop).elim⟩

-- The world carrier is small, but the domain includes small types as objects.
example : ¬ Comparison.Equivalent (Barcan (D := Type) Quantified.step)
    (ConverseBarcan Quantified.step) := fun h =>
  noReturn ((equivalence_iff_return _).mp h false true ⟨rfl,rfl⟩)

-- An empty outer domain gives equivalence even on the directed edge.
example : Comparison.Equivalent (Barcan (D := ULift.{1} Empty) Quantified.step)
    (ConverseBarcan Quantified.step) :=
  (equivalence_iff_return_if_inhabited _).mpr fun ⟨d⟩ => d.down.elim

-- Here the worlds are small types, and individuals are booleans.
-- A symmetric frame is sufficient, though a finite return path suffices too.
example : Comparison.Equivalent (Barcan (W := Type) (D := Bool) Eq) (ConverseBarcan Eq) :=
  symmetric_equivalence fun _ _ h => h.symm

-- A zero-step path can exist on a dead end. It carries no possibility witness.
example : Reach (fun _ _ : Type => False) Bool Bool ∧
    ¬ Diamond (fun _ _ => False) (fun _ => True) Bool :=
  ⟨.start,fun ⟨_,e,_⟩ => e⟩

-- Global stability transfers along concatenated paths of arbitrary finite
-- lengths. Reachability makes no shortcut edge.
example {W : Type u} {R : Relation W} {x y z : W} {p : Intension W}
    (stable : Ontological.Stable R p) (left : Reach R x y) (right : Reach R y z) :
    p x → p z := Ontological.stable_along stable (left.trans right)

-- Factivity is still needed when worlds are entire possible domains.
example : Comparison.Equivalent (Frame.S5 (W := Type))
    (fun r => Epistemology.KD45 r ∧ Frame.T r) := Epistemology.s5_iff_factive_kd45

-- The test index may be larger than the worlds. A single positive test on
-- two worlds suffices even though no index denotes its complement.
example :
    let test : Type → Intension Bool := fun _ b => b = true
    (∀ s w p, CEMFor test s w p → CEM s w p) ∧
      ¬ ∃ i, test i = (fun b => b = false) := by
  intro test
  constructor
  · apply (cemFor_recovery_iff _).mpr
    intro x y same
    have agree : (x = true) ↔ (y = true) := Iff.of_eq (congrFun same Unit)
    cases x <;> cases y <;> simp_all
  · rintro ⟨i,h⟩
    exact Bool.false_ne_true ((Iff.of_eq (congrFun h true)).mp rfl).symm

-- One observable distinguishes change from stasis but misses the two-way tie.
open ThreeWorlds in
example : CEMFor (fun _ : Unit => changed) (closest distance) none changed ∧
    ¬ CEM (closest distance) none changed :=
  ⟨fun _ => .inl (fun _ e => e.1), not_cem⟩

-- Over single-valued selectors full and restricted CEM agree even if
-- the empty vocabulary distinguishes no pair of different worlds.
example :
    let test : Empty → Intension Bool := fun i => nomatch i
    (∀ (s : Selection Bool) w p, (∀ x y, s w p x → s w p y → x = y) →
      (CEMFor test s w p ↔ CEM s w p)) ∧ ¬ Determines (fun x i => test i x) id := by
  intro test
  constructor
  · intro s w p single
    exact ⟨fun _ => (cem_iff_atMostOne s w p).mpr single, cemFor_of_cem test⟩
  · exact Determines.refute (x := false) (y := true) (funext (fun i => i.elim)) Bool.false_ne_true

end PhilLibTest.WorldBoundaries
