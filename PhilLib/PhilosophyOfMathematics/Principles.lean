import PhilLib.PhilosophyOfMathematics.Abstraction
import PhilLib.Logic.Determination
import PhilLib.Logic.Comparison

/-!
# Abstraction principles and relative interpretation

An abstraction operator assigns objects of a separate type to concepts.
Two such operators can be compared even if their codomains differ. In particular,
we can separate the issue of which concepts count as the same from the issue of
whether the original domain is large enough to contain all abstractions.
-/

namespace PhilLib.Abstraction

open Comparison

variable {D A B : Type}

/-- A concept is a predicate on the domain of individuals. -/
abbrev Concept (D : Type) := D → Prop

/-- The outputs of an abstraction operator coincide precisely on pairs related by the criterion. -/
def Abstracts (R : Concept D → Concept D → Prop) (f : Concept D → A) :=
  ∀ F G, f F = f G ↔ R F G

/-- The two concepts have exactly the same instances. -/
def Coextensive (F G : Concept D) := ∀ x, F x ↔ G x

/-- Every pair identified by the first criterion is identified by the second. -/
def Refines (R S : Concept D → Concept D → Prop) := ∀ F G, R F G → S F G

/-- Comparing identity criteria is equivalent to comparing what their operators determine. -/
theorem determines_iff {R S : Concept D → Concept D → Prop}
    {f : Concept D → A} {g : Concept D → B} (hf : Abstracts R f) (hg : Abstracts S g) :
    Determines f g ↔ Refines R S :=
  ⟨fun h F G e => (hg F G).mp (h F G ((hf F G).mpr e)),
    fun h F G e => (hg F G).mpr (h F G ((hf F G).mp e))⟩

/-- Realizations of a common criterion recover each other on their images. -/
theorem same_criterion {R : Concept D → Concept D → Prop}
    {f : Concept D → A} {g : Concept D → B} (hf : Abstracts R f) (hg : Abstracts R g) :
    Determines f g ∧ Determines g f :=
  ⟨(determines_iff hf hg).mpr (fun _ _ e => e), (determines_iff hg hf).mpr (fun _ _ e => e)⟩

/-- Every realization of Hume's Principle admits a canonical translation from quotient numbers. -/
theorem translate_numbers {f : Concept D → A} (hf : Abstracts Equinumerous f) :
    ∃ g : Number D → A, (∀ F, g (number F) = f F) ∧ ∀ x y, g x = g y → x = y := by
  let g : Number D → A := Quotient.lift f (fun F G h => (hf F G).mpr h)
  refine ⟨g, fun _ => rfl, ?_⟩
  intro x y
  induction x using Quotient.inductionOn with
  | _ F =>
    induction y using Quotient.inductionOn with
    | _ G => exact fun e => (hume F G).mpr ((hf F G).mp e)

/-- The extensional criterion has a model when the codomain may be the type of concepts. -/
theorem extensional_model : Abstracts (Coextensive (D := D)) id :=
  fun _ _ => Predication.predicate_eq_iff

/-- Coextensive concepts have the same number of instances. -/
theorem coextension_refines : Refines (Coextensive (D := D)) Equinumerous :=
  (determines_iff extensional_model hume).mp (fun _ _ e => congrArg number e)

/-- With two distinct individuals, coextension is strictly finer than equinumerosity. -/
theorem strict_criteria {a b : D} (hab : a ≠ b) :
    Strict (fun fg : Concept D × Concept D => Coextensive fg.1 fg.2)
      (fun fg => Equinumerous fg.1 fg.2) := by
  refine ⟨fun fg => coextension_refines fg.1 fg.2,
    ⟨(fun x => x = a, fun x => x = b), (hume _ _).mp (singleton a b), ?_⟩,
    ⟨(fun _ => False, fun _ => False), fun _ => Iff.rfl⟩⟩
  exact fun h => hab ((h a).mp rfl)

/-- As competing criteria for one identity relation, the two principles conflict
even when each can be realized in its own type. -/
theorem criterion_conflict {a b : D} (hab : a ≠ b) :
    Conflict (fun R : Concept D → Concept D → Prop => ∀ F G, R F G ↔ Coextensive F G)
      (fun R => ∀ F G, R F G ↔ Equinumerous F G) := by
  refine ⟨⟨Coextensive, fun _ _ => Iff.rfl⟩, ⟨Equinumerous, fun _ _ => Iff.rfl⟩, ?_⟩
  rintro ⟨R, he, hn⟩
  obtain ⟨⟨F,G⟩, n, e⟩ := (strict_criteria hab).converseFails
  exact e ((he F G).mp ((hn F G).mpr n))

/-- Extensional abstraction becomes impossible when outputs must be individuals of the original domain. -/
theorem same_domain_impossible : ¬ ∃ f : Concept D → D, Abstracts Coextensive f :=
  fun ⟨f, hf⟩ => no_basicLawV f hf

end PhilLib.Abstraction
