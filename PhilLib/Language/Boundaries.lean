import PhilLib.Language.Reference
import PhilLib.Language.Vagueness
import PhilLib.Logic.MinimalConflict

/-!
# Recovering a verdict from its inputs

Co-reference constrains extensional tests. A finite series constrains
tolerance separately at each precisification.
-/

namespace PhilLib.Language
open Comparison

/-- An extensional verdict on guises factors through an object predicate.
A witness outside the image of the denotation is unnecessary. -/
theorem extensional_iff {S D : Type} (d : S → D) :
    Equivalent (Determines d) (fun v : S → Prop => ∃ p : D → Prop, ∀ s, v s ↔ p (d s)) :=
  Determines.predicate_iff d

/-- The two guises distinguish tests on a presentation from tests on its referent. -/
theorem guise_strict :
    Strict (Determines Venus.denote) (Determines (id : Venus.Guise → Venus.Guise) (C := Prop)) :=
  ⟨fun _ _ _ _ e => congrArg _ e, ⟨Venus.recognized, fun _ _ e => congrArg _ e,
    Venus.recognition_not_extensional⟩, ⟨_, substitutable Venus.denote (fun _ => True)⟩⟩

end PhilLib.Language

namespace PhilLib.Vagueness
open Comparison

/-- Tolerance through a specified finite series. -/
def Tolerant (n : Nat) (p : Nat → Prop) := ∀ i, i < n → p i → p (i+1)

/-- Each pair of endpoint and tolerance requirements is realizable for a nonempty series. -/
theorem sorites (n : Nat) (pos : 0 < n) :
    Trilemma (fun p : Nat → Prop => p 0) (fun p => ¬ p n) (Tolerant n) := by
  refine ⟨⟨fun i => i < n, pos, Nat.lt_irrefl n⟩,
    ⟨fun _ => True, trivial, fun _ _ a => a⟩,
    ⟨fun _ => False, id, fun _ _ a => a⟩, ?_⟩
  intro p a b h
  obtain ⟨i, hi, x, y⟩ := boundary p n a b
  exact y (h i hi x)

/-- Removing any one of the three commitments restores consistency. -/
theorem sorites_minimal (n : Nat) (pos : 0 < n) :
    MinimalConflict (fun _ => True) (tripleFamily (fun p : Nat → Prop => p 0)
      (fun p => ¬ p n) (Tolerant n)) :=
  trilemma_iff_minimalConflict.mp (sorites n pos)

/-- A common cut is stronger than each reading having some cut. -/
theorem uniform_strict :
    Strict (fun p : Bool → Nat → Prop => ∃ i, i < 2 ∧ ∀ w, p w i ∧ ¬ p w (i+1))
      (fun p => ∀ w, ∃ i, i < 2 ∧ p w i ∧ ¬ p w (i+1)) := by
  obtain ⟨p, _, localCuts, no⟩ := no_uniform_boundary
  refine ⟨?_, ⟨p, localCuts, ?_⟩, ⟨fun _ i => i = 0, 0, by decide, fun _ => ⟨rfl, Nat.one_ne_zero⟩⟩⟩
  · rintro v ⟨i, h, pair⟩ w
    exact ⟨i, h, pair w⟩
  · rintro ⟨i, _, h⟩
    exact no ⟨i, h⟩

end PhilLib.Vagueness
