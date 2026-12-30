import PhilLib.Ethics.Alternatives
import PhilLib.Ethics.Dilemmas
import PhilLib.Ethics.Population
import PhilLib.Ethics.RightsScope
import PhilLib.Metaphysics.Atomism
import PhilLib.Metaphysics.Causation
import PhilLib.Metaphysics.FissionScope
import PhilLib.Mind.Global
import PhilLib.PhilosophyOfMathematics.Principles
import PhilLib.Religion.Ontological

/-! Cases in which changing the carrier, quantifier or background changes the reading. -/

namespace PhilLibTest.Fidelity

open PhilLib

-- PAP can hold without a single positive attribution.
example : Agency.PAP (fun _ => False) ∧ ¬ Agency.ActualSuffices (fun _ => False) :=
  ⟨fun _ h => h.elim, fun h => h Agency.standby Agency.frankfurt.1⟩

-- The monadic premises have a model when the actual world has no ideal successor.
example : Deontic.Monadic (fun _ _ => False) (fun _ => False) (fun _ => True) () :=
  ⟨fun _ h => h, fun _ _ _ => trivial, fun _ _ h _ => h, id⟩

section Population

open PhilLib.Population

-- At threshold one a single addition cannot both increase total and lower critical value.
example (p : Population) (w : Nat) :
    ¬ (Total (extend p w) p ∧ Critical 1 p (extend p w)) := by
  rw [total_addition, critical_decline]
  omega

-- An unrestricted reversal at the same threshold needs no positive integer below one.
example : Comparison.Reversal Total (Critical 1) := by
  refine ⟨⟨3, 4, by decide⟩, ⟨1, 3, by decide⟩, ?_, ?_⟩ <;>
    simp only [Total, Critical] <;> decide

-- A population summary can lose a strict improvement under leximin.
example : ofTwo (0, 2) = ofTwo (1, 1) ∧ Distribution.Leximin (1, 1) (0, 2) :=
  ⟨rfl, .inl (by unfold Distribution.Maximin Distribution.worst; decide)⟩

end Population

-- Even a rule returning the empty relation meets all demands on the empty profile domain.
example : SocialChoice.Sen.RightsScope.AdmitsIIA SocialChoice.StrictRanking
    (fun _ => False) := by
  exact ⟨fun _ _ _ => False, fun _ h => h.elim, fun _ h => h.elim⟩

-- A population of no objects would satisfy both universal claims vacuously.
example : Mereology.Atomic (Eq (α := Empty)) ∧ Mereology.Atomless (Eq (α := Empty)) :=
  ⟨fun x => x.elim, fun x => x.elim⟩

-- There can be strong supplementation yet no fusion of two disjoint objects.
example : Mereology.StrongSupplementation (Eq (α := Bool)) ∧
    ¬ ∃ x, Mereology.Fusion Eq (fun _ => True) (x : Bool) := by
  refine ⟨(Mereology.discrete Bool).2.1, ?_⟩
  rintro ⟨x, h⟩
  have hx (b : Bool) : b = x := by
    obtain ⟨a, ha, e⟩ := (h b).mpr ⟨b, trivial, b, rfl, rfl⟩
    exact ha.symm.trans e
  exact Bool.false_ne_true ((hx false).trans (hx true).symm)

-- The positive constant response is sufficient and never makes a difference.
example : ∃ s, Causation.Sufficient s ∧ ¬ Causation.Contingent s := by
  refine ⟨⟨true, true, fun _ _ => true⟩, ⟨⟨rfl, rfl⟩, fun _ => rfl⟩, ?_⟩
  rintro ⟨_, _, _, impossible⟩
  exact Bool.false_ne_true impossible.symm

-- Exact representation constrains earlier-to-later pairs. It does not force forward links.
example : PersonalIdentity.FissionScope.Exact (fun _ : Unit => 0) Eq ∧
    ¬ PersonalIdentity.Forward (fun _ : Unit => 0) Eq :=
  ⟨⟨fun _ _ => True, fun _ _ _ _ => Subsingleton.elim _ _, fun _ _ _ => rfl,
      fun _ _ lt => (Nat.lt_irrefl _ lt).elim⟩, fun h => Nat.lt_irrefl _ (h () () rfl)⟩

-- The fixed-label global test alone leaves within-world duplicates unconstrained.
example : Supervenience.Global (fun _ _ : Bool => false) (fun _ i => i) ∧
    ¬ Supervenience.Weak (fun _ _ : Bool => false) (fun _ i => i) :=
  ⟨fun _ _ _ => rfl, fun h => Bool.false_ne_true (h false false true rfl)⟩

-- On a singleton domain equinumerosity entails coextension.
example {D : Type} [Subsingleton D] (F G : D → Prop) :
    Abstraction.Equinumerous F G → Abstraction.Coextensive F G := by
  rintro ⟨f, g, _, _⟩ x
  constructor
  · intro h
    exact (Subsingleton.elim (f ⟨x, h⟩).val x) ▸ (f ⟨x, h⟩).property
  · intro h
    exact (Subsingleton.elim (g ⟨x, h⟩).val x) ▸ (g ⟨x, h⟩).property

-- Every world sees only true. The proposition is stable at accessible worlds
-- but fails global stability and the conclusion of reverse_actual at false.
example : ∃ (R : Relation Bool) (p : Intension Bool),
    Frame.Serial R ∧ Frame.Euclidean R ∧ Ontological.StableAt R p false ∧
    ¬ Ontological.Stable R p ∧ Diamond R (fun w => ¬ p w) false ∧ p false := by
  let R : Relation Bool := fun _ v => v = true
  let p : Intension Bool := fun w => w = false
  refine ⟨R, p, fun _ => ⟨true, rfl⟩, fun _ _ _ _ h => h, ?_, ?_,
    ⟨true, rfl, fun h => Bool.false_ne_true (Eq.symm h)⟩, rfl⟩
  · intro v hv h
    exact (Bool.false_ne_true (Eq.trans (Eq.symm h) hv)).elim
  · exact fun h => Bool.false_ne_true (Eq.symm (h false rfl true rfl))

end PhilLibTest.Fidelity
