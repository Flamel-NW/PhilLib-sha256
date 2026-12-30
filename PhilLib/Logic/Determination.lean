import Std

/-!
# When one observation determines another

The same relation captures substitution, supervenience, and identification in scientific models.
-/

namespace PhilLib

universe u v w z
variable {X : Type u} {B : Type v} {C : Type w} {D : Type z}

/-- Equal base values guarantee equal target values for any two inputs. -/
def Determines (base : X → B) (target : X → C) : Prop :=
  ∀ x y, base x = base y → target x = target y

namespace Determines

/-- Every observation determines itself. -/
theorem refl (b : X → B) : Determines b b := fun _ _ h => h

/-- Determination is transitive. -/
theorem trans {b : X → B} {c : X → C} {d : X → D}
    (h : Determines b c) (k : Determines c d) : Determines b d :=
  fun x y e => k x y (h x y e)

/-- A function of an observation cannot separate inputs that the observation identifies. -/
theorem post (b : X → B) (f : B → C) : Determines b (fun x => f (b x)) :=
  fun _ _ h => congrArg f h

/-- A determining observation lets us reconstruct the target on its image.
Restricting to the image avoids assumptions about empty types, unseen values, or defaults. -/
theorem iff_factor (b : X → B) (c : X → C) :
    Determines b c ↔
      ∃ f : {v : B // ∃ x, b x = v} → C, ∀ x, f ⟨b x, x, rfl⟩ = c x := by
  constructor
  · intro h
    refine ⟨fun v => c (Classical.choose v.property), ?_⟩
    intro x
    exact h _ x (Classical.choose_spec (show ∃ y, b y = b x from ⟨x, rfl⟩))
  · rintro ⟨f, hf⟩ x y e
    exact (hf x).symm.trans ((congrArg f (Subtype.ext e)).trans (hf y))

/-- Two inputs with the same base value but different targets refute determination. -/
theorem refute {b : X → B} {c : X → C} {x y : X}
    (same : b x = b y) (diff : c x ≠ c y) : ¬ Determines b c :=
  fun h => diff (h x y same)

/-- Restrict or reindex the cases on both sides. No coverage of the original cases is needed. -/
theorem pullback {b : X → B} {c : X → C} (h : Determines b c) (f : D → X) :
    Determines (b ∘ f) (c ∘ f) :=
  fun x y e => h (f x) (f y) e

/-- Recovering a pair of target values amounts to recovering each from the same observation. -/
theorem pair_iff (b : X → B) (c : X → C) (d : X → D) :
    Determines b (fun x => (c x, d x)) ↔ Determines b c ∧ Determines b d :=
  ⟨fun h => ⟨fun x y e => congrArg Prod.fst (h x y e),
             fun x y e => congrArg Prod.snd (h x y e)⟩,
   fun h x y e => Prod.ext (h.1 x y e) (h.2 x y e)⟩

/-- A function-valued target is determined exactly when every evaluation is determined.
The index set may be empty. -/
theorem pointwise_iff (b : X → B) (c : X → D → C) :
    Determines b c ↔ ∀ i, Determines b (fun x => c x i) :=
  ⟨fun h i x y e => congrFun (h x y e) i,
   fun h x y e => funext fun i => h i x y e⟩

/-- Making the context observable restricts comparisons to cases in the same context.
This characterization does not license forgetting the context. -/
theorem context_iff (b : X → D → B) (c : X → D → C) :
    Determines (fun z : X × D => (z.1, b z.1 z.2)) (fun z => c z.1 z.2) ↔
      ∀ x, Determines (b x) (c x) := by
  constructor
  · exact fun h x i j e => h (x, i) (x, j) (congrArg (Prod.mk x) e)
  · rintro h ⟨x, i⟩ ⟨y, j⟩ e
    have same : x = y := congrArg Prod.fst e
    subst y
    exact h x i j (congrArg Prod.snd e)

/-- A verdict factors through a predicate on all observation values. The existential
construction assigns false off the image, where the verdict imposes no constraint. -/
theorem predicate_iff (b : X → B) (p : X → Prop) :
    Determines b p ↔ ∃ q : B → Prop, ∀ x, p x ↔ q (b x) := by
  constructor
  · intro h
    refine ⟨fun v => ∃ x, b x = v ∧ p x, fun y => ⟨fun a => ⟨y, rfl, a⟩, ?_⟩⟩
    rintro ⟨x, e, a⟩
    exact (h x y e).mp a
  · rintro ⟨q, h⟩ x y e
    exact propext ((h x).trans ((iff_of_eq (congrArg q e)).trans (h y).symm))

/-- Classically, failure of determination is witnessed by a pair of cases in one
observation cell with distinct target values. -/
theorem not_iff (b : X → B) (c : X → C) :
    ¬ Determines b c ↔ ∃ x y, b x = b y ∧ c x ≠ c y := by
  constructor
  · intro no
    exact Classical.byContradiction fun h =>
      no fun x y eq => Classical.byContradiction fun ne => h ⟨x, y, eq, ne⟩
  · rintro ⟨x, y, eq, ne⟩
    exact refute (x := x) (y := y) eq ne

/-- Opposite verdicts in one observation cell refute determination constructively. -/
theorem refute_verdict {b : X → B} {p : X → Prop} {x y : X}
    (same : b x = b y) (yes : p x) (no : ¬ p y) : ¬ Determines b p :=
  refute (x := x) (y := y) same (fun e => no (e.mp yes))

end Determines

namespace Predication

/-- Equality of predicates as functions into Prop coincides with agreement
at every argument. This says nothing about the identity of property names. -/
theorem predicate_eq_iff {p q : X → Prop} :
    p = q ↔ ∀ x, p x ↔ q x :=
  ⟨fun h x => iff_of_eq (congrFun h x), fun h => funext fun x => propext (h x)⟩

/-- A profile recovers a target precisely when agreement on every test forces
the target values to agree. No test need name an individual. -/
theorem profile_determines_iff (holds : X → B → Prop) (target : X → C) :
    Determines holds target ↔
      ∀ x y, (∀ b, holds x b ↔ holds y b) → target x = target y :=
  ⟨fun h x y e => h x y (predicate_eq_iff.mpr e),
   fun h x y e => h x y (predicate_eq_iff.mp e)⟩

/-- Turn an indexed incidence relation into a family of unary predicates.
Repeating a predicate or having no indices at all is allowed. -/
theorem indexed_iff (holds : X → B → Prop) (x y : X) :
    (∀ p : X → Prop, (∃ b, p = fun z => holds z b) → (p x ↔ p y)) ↔
      ∀ b, holds x b ↔ holds y b := by
  refine ⟨fun h b => h _ ⟨b,rfl⟩, ?_⟩
  rintro h p ⟨b,rfl⟩
  exact h b

/-- Testing equality to every possible reading at each index recovers the
whole record, including any explicit absence value. Testing a restricted
set of values may instead merge distinct records. -/
theorem readings_iff (record : X → B → C) (x y : X) :
    (∀ p : X → Prop, (∃ b c, p = fun z => record z b = c) → (p x ↔ p y)) ↔
      ∀ b, record x b = record y b := by
  refine ⟨fun h b => (h _ ⟨b,record y b,rfl⟩).mpr rfl, ?_⟩
  rintro h p ⟨b,c,rfl⟩
  exact iff_of_eq (congrArg (· = c) (h b))

/-- A relation has a representation on two observation spaces precisely when
each argument can be replaced independently by one with the same observation.
The representing relation can be arbitrary off the observed product. -/
theorem relation_iff (f : X → B) (g : D → C) (r : X → D → Prop) :
    (∃ s : B → C → Prop, ∀ x y, r x y ↔ s (f x) (g y)) ↔
      (∀ x x', f x = f x' → ∀ y, r x y ↔ r x' y) ∧
      (∀ y y', g y = g y' → ∀ x, r x y ↔ r x y') := by
  constructor
  · rintro ⟨s,h⟩
    constructor
    · intro x x' e y
      rw [h, h, e]
    · intro y y' e x
      rw [h, h, e]
  · rintro ⟨left,right⟩
    have d : Determines (fun p : X × D => (f p.1, g p.2)) (fun p => r p.1 p.2) :=
      fun x y e => propext ((left _ _ (congrArg Prod.fst e) _).trans
        (right _ _ (congrArg Prod.snd e) _))
    obtain ⟨s,h⟩ := (Determines.predicate_iff _ _).mp d
    exact ⟨fun a b => s (a,b),fun x y => h (x,y)⟩

/-- On an irreflexive relation, a related pair that receives the same
description blocks representation of the relation by those descriptions. -/
theorem blocks_relation {f : X → B} {r : X → X → Prop} {x y : X}
    (same : f x = f y) (related : r x y) (diagonal : ¬ r x x) :
    ¬ ∃ s : B → B → Prop, ∀ u v, r u v ↔ s (f u) (f v) :=
  fun h => diagonal ((((relation_iff f f r).mp h).2 x y same x).mpr related)

end Predication

end PhilLib
