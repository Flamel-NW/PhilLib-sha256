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

end Determines
end PhilLib
