import PhilLib.Metaphysics.Constitution
import PhilLib.Metaphysics.Qualities
import PhilLib.PhilosophyOfMathematics.Principles

/-! Unary information, relation arguments and equality of predicates. -/

namespace PhilLibTest.PredicationInterface

open PhilLib PhilLib.Identity

-- A coextensive interpretation can have two different property names.
example : ∃ holds : Bool → Unit → Prop, holds false = holds true ∧
    Abstraction.Coextensive (holds false) (holds true) ∧ false ≠ true :=
  ⟨fun _ _ => True, rfl, Predication.predicate_eq_iff.mp rfl, Bool.false_ne_true⟩

-- The empty family has no means of distinguishing the two bearers.
example : ¬ Determines (fun _ : Bool => (fun _ : Empty => True)) id :=
  fun h => Bool.false_ne_true (h false true rfl)

-- Each side of a relation can have its own observational vocabulary.
example {X Y : Type} (r : X → Y → Prop) :
    ∃ s : X → Y → Prop, ∀ (x : X × Bool) (y : Unit × Y), r x.1 y.2 ↔ s x.1 y.2 := by
  apply (Predication.relation_iff Prod.fst Prod.snd (fun x y => r x.1 y.2)).mpr
  exact ⟨fun _ _ h y => iff_of_eq (congrArg (fun a => r a y.2) h),
    fun _ _ h x => iff_of_eq (congrArg (r x.1) h)⟩

-- Observing the first argument alone never identifies equality on two objects.
example : ¬ ∃ s : Bool → Unit → Prop, ∀ x y : Bool, x = y ↔ s x () := by
  rintro ⟨s,h⟩
  exact Bool.false_ne_true ((h false true).mpr ((h false false).mp rfl))

-- The two-object symmetry preserves the primitive while a unary quotient loses it.
example : Automorphism Spheres.apart Bool.not ∧
    ¬ ∃ r : (Subtype (Invariant Spheres.apart) → Prop) →
      (Subtype (Invariant Spheres.apart) → Prop) → Prop,
      ∀ x y, Spheres.apart x y ↔
        r (profile (Invariant Spheres.apart) x) (profile (Invariant Spheres.apart) y) :=
  ⟨Spheres.exchange, Spheres.no_invariant_representation⟩

-- Allowing singular predicates restores relational recovery in that very model.
example :
    let F := Enriched (Invariant Spheres.apart)
    ∃ r : (Subtype F → Prop) → (Subtype F → Prop) → Prop,
      ∀ x y, Spheres.apart x y ↔ r (profile F x) (profile F y) :=
  relation_of_pii (pii_enriched _) _

-- Agreement on a constant relation cannot by itself force separation.
example : (∃ s : Unit → Unit → Prop, ∀ _ _ : Bool, True ↔ s () ()) ∧
    ¬ Determines (fun _ : Bool => ()) id :=
  ⟨⟨fun _ _ => True, fun _ _ => Iff.rfl⟩, fun h => Bool.false_ne_true (h false true rfl)⟩

end PhilLibTest.PredicationInterface
