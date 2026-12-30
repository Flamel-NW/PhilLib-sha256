import PhilLib.Logic.Comparison
import PhilLib.Logic.Determination
import PhilLib.Metaphysics.Mereology
import PhilLib.Mind.Global

/-!
# Leibniz's Law and the identity of indiscernibles

A property family specifies which unary tests count. We compare unrestricted
properties, properties invariant under a relational structure's automorphisms,
and families explicitly enriched with individual thisnesses.
-/

namespace PhilLib.Identity

open Comparison

variable {D : Type}

/-- A criterion determining which unary predicates are admissible. -/
abbrev Family (D : Type) := (D → Prop) → Prop

/-- The objects agree on every admissible predicate. -/
def Indiscernible (F : Family D) (x y : D) :=
  ∀ p, F p → (p x ↔ p y)

/-- Indiscernibility of identicals, sometimes called Leibniz's Law. -/
def Leibniz (F : Family D) := ∀ x y, x = y → Indiscernible F x y

/-- Identity of indiscernibles relative to the chosen family of properties. -/
def PII (F : Family D) := ∀ x y, Indiscernible F x y → x = y

/-- Equal objects agree on every admitted predicate, regardless of the family. -/
theorem leibniz (F : Family D) : Leibniz F :=
  fun _ _ e p _ => iff_of_eq (congrArg p e)

/-- Record the truth value of each admissible test. -/
def profile (F : Family D) (x : D) : Subtype F → Prop :=
  fun p => p.val x

/-- Agreement in every admissible property is equality of property profiles. -/
theorem profile_iff (F : Family D) (x y : D) :
    profile F x = profile F y ↔ Indiscernible F x y :=
  Predication.predicate_eq_iff.trans
    ⟨fun h p hp => h ⟨p,hp⟩, fun h p => h p.val p.property⟩

/-- Identity of indiscernibles holds exactly when profiles recover individual identity. -/
theorem pii_equivalent_determination :
    Equivalent (PII (D := D)) (fun F => Determines (profile F) id) :=
  fun F => ⟨fun h x y e => h x y ((profile_iff F x y).mp e),
    fun h x y he => h x y ((profile_iff F x y).mpr he)⟩

/-- Adding predicates preserves any separation already achieved. -/
theorem pii_mono {F G : Family D} (incl : ∀ p, F p → G p) (h : PII F) : PII G :=
  fun x y he => h x y (fun p hp => he p (incl p hp))

/-- The family includes a predicate singling out each object. -/
def Thisnesses (F : Family D) := ∀ a, F (fun x => x = a)

/-- Extend the admissible predicates with every individual singleton. -/
def Enriched (F : Family D) : Family D :=
  fun p => F p ∨ ∃ a, p = (fun x => x = a)

/-- If the test of being identical with each object is available, separation follows. -/
theorem pii_of_thisnesses : Implies (Thisnesses (D := D)) PII :=
  fun _ h _ y he => (he (fun z => z = y) (h y)).mpr rfl

/-- The unrestricted second-order reading permits singleton predicates. -/
theorem pii_all (D : Type) : PII (fun _ : D → Prop => True) :=
  pii_of_thisnesses _ (fun _ => trivial)

/-- Explicitly adjoining thisnesses restores separation for any initial family. -/
theorem pii_enriched (F : Family D) : PII (Enriched F) :=
  pii_of_thisnesses _ (fun a => .inr ⟨a, rfl⟩)

/-- For a binary primitive, automorphisms are permutations preserving and reflecting its truth. -/
def Automorphism (R : Relation D) (f : D → D) :=
  Supervenience.Permutation f ∧ ∀ x y, R x y ↔ R (f x) (f y)

/-- All unary properties invariant under automorphisms of the structure. -/
def Invariant (R : Relation D) : Family D :=
  fun p => ∀ f, Automorphism R f → ∀ x, p x ↔ p (f x)

/-- Every automorphism of the relation fixes all individuals. -/
def RigidStructure (R : Relation D) := ∀ f, Automorphism R f → ∀ x, x = f x

/-- The full invariant family separates objects exactly on structures without moving automorphisms. -/
theorem invariant_pii_equivalent_rigidity :
    Equivalent (fun R : Relation D => PII (Invariant R)) RigidStructure := by
  intro R
  constructor
  · intro h f hf x
    exact h x (f x) (fun _ hp => hp f hf x)
  · intro h
    apply pii_of_thisnesses
    intro a f hf x
    rw [← h f hf x]

/-- The family of all overlap tests separates wholes under strong supplementation.
These tests allow the probing object as a parameter. -/
theorem pii_overlap {P : Relation D} (h : Mereology.Parthood P)
    (s : Mereology.StrongSupplementation P) :
    PII (fun p => ∃ z, p = Mereology.Overlap P z) :=
  fun _ _ he => Mereology.extensionality P h s (fun z => he _ ⟨z, rfl⟩)

namespace Spheres

/-- A two-object structure with a single symmetric positive-distance primitive. -/
def apart : Relation Bool
  | false, true | true, false => True
  | _, _ => False

/-- Swapping the two objects leaves the distance primitive unchanged. -/
theorem exchange : Automorphism apart Bool.not := by
  refine ⟨⟨?_, fun x => ⟨!x, by cases x <;> rfl⟩⟩, ?_⟩
  · intro x y
    cases x <;> cases y <;> decide
  · intro x y
    cases x <;> cases y <;> rfl

/-- The spheres agree on every invariant unary property, even though a symmetric
irreflexive primitive relates them and can witness weak discernibility. -/
theorem weakly_discernible :
    Indiscernible (Invariant apart) false true ∧ Frame.Symmetric apart ∧
    (∀ x, ¬ apart x x) ∧ apart false true := by
  refine ⟨fun _ hp => hp _ exchange false, ?_, ?_, trivial⟩
  · intro x y
    cases x <;> cases y <;> exact id
  · intro x
    cases x <;> exact id

/-- The invariant unary reading of the identity of indiscernibles fails. -/
theorem invariant_failure : ¬ PII (Invariant apart) :=
  fun h => Bool.false_ne_true (h false true weakly_discernible.1)

/-- The converse of Leibniz's Law imposes a strictly stronger condition on property families. -/
theorem pii_strict_leibniz : Strict (PII (D := Bool)) Leibniz :=
  ⟨fun F _ => leibniz F, ⟨_, leibniz _, invariant_failure⟩, ⟨_, pii_all Bool⟩⟩

/-- For the two-sphere model, restricting every test to an invariant property conflicts
with the demand that unary tests distinguish every pair of distinct objects. -/
theorem invariant_conflict :
    Conflict (fun F : Family Bool => ∀ p, F p → Invariant apart p) PII := by
  refine ⟨⟨Invariant apart, fun _ hp => hp⟩, ⟨_, pii_enriched (Invariant apart)⟩, ?_⟩
  rintro ⟨_, incl, h⟩
  exact invariant_failure (pii_mono incl h)

/-- Although a simultaneous exchange preserves the distance relation, no
binary relation on the two invariant unary profiles can reproduce it. -/
theorem no_invariant_representation :
    ¬ ∃ r : (Subtype (Invariant apart) → Prop) → (Subtype (Invariant apart) → Prop) → Prop,
      ∀ x y, apart x y ↔ r (profile (Invariant apart) x) (profile (Invariant apart) y) :=
  Predication.blocks_relation (r := apart)
    ((profile_iff _ _ _).mpr weakly_discernible.1)
    weakly_discernible.2.2.2 (weakly_discernible.2.2.1 false)

end Spheres

/-- For a profile that separates individuals, every binary relation factors
through the profiles. This requires no name for an unobserved profile. -/
theorem relation_of_pii {F : Family D} (h : PII F) (R : Relation D) :
    ∃ r : (Subtype F → Prop) → (Subtype F → Prop) → Prop,
      ∀ x y, R x y ↔ r (profile F x) (profile F y) := by
  have d := (pii_equivalent_determination F).mp h
  apply (Predication.relation_iff _ _ _).mpr
  constructor
  · intro x x' e y
    exact iff_of_eq (congrArg (fun z => R z y) (d x x' e))
  · intro y y' e x
    exact iff_of_eq (congrArg (R x) (d y y' e))

end PhilLib.Identity
