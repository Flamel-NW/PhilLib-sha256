import PhilLib.Social.Preferences
import PhilLib.Politics.Distribution
import PhilLib.Decision.Ambiguity

/-! Tests of the common preference laws at changes of domain, ties and feasible menus. -/

namespace PhilLibTest.OrderReuse
open PhilLib PhilLib.SocialChoice

-- An injective restriction need not cover all alternatives of the original ranking.
example {A : Type} (p : Ballot A) (eligible : A → Prop) (x y : {a // eligible a})
    (ne : x ≠ y) : p.above y.val x.val ↔ ¬ p.above x.val y.val :=
  (p.law.pullback Subtype.val (fun _ _ => Subtype.ext)).reverse_iff ne

-- Two distinct options with the same description become incomparable in the pullback.
example {A B : Type} (p : Ballot A) (f : B → A) {x y : B} (ne : x ≠ y) (e : f x = f y) :
    ¬ StrictRanking (fun u v => p.above (f u) (f v)) := by
  intro h
  have a : p.above (f x) (f y) ∨ p.above (f y) (f x) := h.total ne
  rw [e] at a
  exact p.law.irrefl _ (a.elim id id)

-- Asymmetry still holds on a tied ballot, while one-bit recovery fails.
example : let b := Preferences.ballot (fun _ : Bool => 1)
    (∀ x y, b.above x y → ¬ b.above y x) ∧
    ¬ (b.above true false ↔ ¬ b.above false true) := by
  intro b
  exact ⟨fun _ _ => Preference.asym_of_irrefl_trans b.irrefl b.trans,
    fun h => Nat.lt_irrefl 1 (h.mpr (Nat.lt_irrefl 1))⟩

-- On a single prior, total ticket utility represents every relevant defeat.
open PhilLib.Decision
example {W : Type} (p : Lottery W) (x : W → Nat) :
    Preferences.Undefeated (maxmin (known p)) x ↔
      Consequences.Best (fun y => total y p.tickets) x :=
  Preference.undefeated_iff _ _ _ (fun y => risk_iff p (y,x))

-- Packing admissibility into the type or the premise gives the same test.
example {W : Type} (p : Lottery W) (menu : (W → Nat) → Prop) (x : {a // menu a}) :
    (∀ y, menu y → ¬ maxmin (known p) y x.val) ↔
      Consequences.Best (fun y : {a // menu a} => total y.val p.tickets) x := by
  rw [Preference.undefeated_on_iff _ (fun y => total y p.tickets) menu x.val
    (fun y _ => risk_iff p (y, x.val))]
  exact ⟨fun h y => h y.val y.property, fun h y hy => h ⟨y,hy⟩⟩

-- Without a membership check, the test for an empty menu passes vacuously.
example {A : Type} (r : Preference A) (u : A → Nat) (x : A) :
    (∀ y, False → ¬ r y x) ∧ (∀ y, False → u y ≤ u x) := by
  have empty : ∀ y, False → ¬ r y x := fun _ h => h.elim
  exact ⟨empty, (Preference.undefeated_on_iff r u (fun _ => False) x
    (fun _ h => h.elim)).mp empty⟩

-- A larger floor for an ineligible scheme does not defeat an eligible one.
open PhilLib.Fairness
example : let a : Scheme := ⟨True,True,(1,1)⟩
    let b : Scheme := ⟨False,True,(2,2)⟩
    Chosen (fun x => x = a ∨ x = b) a ∧ Distribution.Maximin b.goods a.goods := by
  intro a b
  have pass : Eligible a := ⟨trivial,trivial⟩
  have existsEligible : ∃ z, (z = a ∨ z = b) ∧ Eligible z := ⟨a,.inl rfl,pass⟩
  refine ⟨(feasible_iff existsEligible a).mpr ⟨.inl rfl,pass,?_⟩,by unfold Distribution.Maximin; decide⟩
  rintro y (rfl | rfl) hy
  · exact Nat.le_refl _
  · exact False.elim hy.1

end PhilLibTest.OrderReuse
