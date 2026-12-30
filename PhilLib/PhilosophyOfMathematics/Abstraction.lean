import Std

/-!
# Abstraction principles

The quotient by equinumerosity realizes a many-sorted version of Hume's Principle.
A diagonal argument rules out encoding all extensions back into the original domain.
The scope excludes single-sorted second-order Hume's Principle and a derivation of arithmetic.
-/

namespace PhilLib.Abstraction

variable {D : Type}

/-- The two concepts have instances that can be paired in a bijection. -/
def Equinumerous (F G : D → Prop) : Prop :=
  ∃ (f : Subtype F → Subtype G) (g : Subtype G → Subtype F),
    (∀ x, g (f x) = x) ∧ ∀ y, f (g y) = y

/-- Equinumerosity is reflexive, symmetric, and transitive, so it supports a quotient. -/
theorem equinumerous_equivalence : Equivalence (Equinumerous (D := D)) where
  refl _ := ⟨id, id, fun _ => rfl, fun _ => rfl⟩
  symm := by
    rintro _ _ ⟨f, g, l, r⟩
    exact ⟨g, f, r, l⟩
  trans := by
    rintro _ _ _ ⟨f, g, l, r⟩ ⟨i, j, a, b⟩
    refine ⟨fun x => i (f x), fun y => g (j y), ?_, ?_⟩
    · intro x
      exact (congrArg g (a (f x))).trans (l x)
    · intro y
      exact (congrArg i (r (j y))).trans (b y)

/-- The equivalence relation used to form the quotient of concepts by cardinality. -/
def equinumerosity (D : Type) : Setoid (D → Prop) :=
  ⟨Equinumerous, equinumerous_equivalence⟩

/-- Cardinalities realized within one fixed domain of individuals. -/
abbrev Number (D : Type) := Quotient (equinumerosity D)

/-- The equivalence class of a concept under equinumerosity. -/
def number (F : D → Prop) : Number D := Quotient.mk _ F

/-- Two number objects coincide exactly when their concepts are equinumerous. -/
theorem hume (F G : D → Prop) : number F = number G ↔ Equinumerous F G :=
  ⟨fun h => Quotient.exact h, fun h => Quotient.sound h⟩

/-- Any two singleton concepts have the same number. -/
theorem singleton (a b : D) :
    number (fun x => x = a) = number (fun x => x = b) := by
  apply (hume _ _).mpr
  exact ⟨fun _ => ⟨b, rfl⟩, fun _ => ⟨a, rfl⟩,
    fun x => Subtype.ext x.property.symm, fun y => Subtype.ext y.property.symm⟩

/-- A concept has number zero exactly when it has no instances. -/
theorem zero_iff (F : D → Prop) :
    number F = number (fun _ => False) ↔ ∀ x, ¬ F x := by
  rw [hume]
  constructor
  · rintro ⟨f, _⟩ x hx
    exact (f ⟨x, hx⟩).property
  · intro empty
    exact ⟨fun x => (empty x.val x.property).elim, fun x => x.property.elim,
      fun x => (empty x.val x.property).elim, fun x => x.property.elim⟩

/-- Basic Law V with all predicates and a single domain of individuals. -/
def BasicLawV (extension : (D → Prop) → D) : Prop :=
  ∀ F G, extension F = extension G ↔ ∀ x, F x ↔ G x

/-- The diagonal argument uses only the implication from equal extensions to coextensive concepts. -/
theorem no_basicLawV (extension : (D → Prop) → D) : ¬ BasicLawV extension := by
  intro law
  let russell : D → Prop := fun x => ∃ F, extension F = x ∧ ¬ F x
  have neg : ¬ russell (extension russell) := by
    rintro ⟨F, he, hn⟩
    exact hn ((law F russell |>.mp he) _ |>.mpr ⟨F, he, hn⟩)
  exact neg ⟨russell, rfl, neg⟩

end PhilLib.Abstraction
