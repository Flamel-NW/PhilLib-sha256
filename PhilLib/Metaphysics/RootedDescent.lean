import PhilLib.Metaphysics.FoundationsAndParts

/-!
# A fundamental ground alongside an infinite regress

Every fact can be grounded in something fundamental while admitting
another sequence of grounds that never reaches the base.
-/
namespace PhilLib.Grounding
open Comparison

/-- The fundamental point grounds every positive rank. Higher positive
ranks ground lower positive ranks. -/
def ladder (x y : Nat) := 0 < y ∧ (x = 0 ∨ y < x)

/-- All links are strict and transitive, including links from the foundation. -/
theorem ladder_strict : Strict ladder := by
  constructor
  · intro x
    unfold ladder
    omega
  · intro x y z
    unfold ladder
    omega

/-- Zero witnesses the foundation condition at every point. -/
theorem ladder_founded : Founded ladder := by
  intro x
  refine ⟨0,fun _ h => Nat.lt_irrefl _ h.1,?_⟩
  cases x with
  | zero => exact .inl rfl
  | succ n => exact .inr ⟨Nat.zero_lt_succ _,.inl rfl⟩

/-- The positive ranks cannot be accessible through all their predecessors. -/
theorem ladder_regress : ¬ WellFounded ladder := by
  intro h
  suffices all : ∀ n, ¬ 0 < n from all 1 (Nat.zero_lt_succ _)
  intro n
  induction n using h.induction with
  | h n ih =>
    exact fun e => ih (n+1) ⟨e,.inr (Nat.lt_succ_self n)⟩ (Nat.zero_lt_succ n)

/-- Even among strict orders, demanding well-foundedness is stronger than
requiring that each nonfundamental item have some fundamental ground. -/
theorem founded_strict :
    Comparison.Strict (restrict (Strict (F := Nat)) WellFounded) (restrict Strict Founded) :=
  ⟨fun g h => has_foundation _ g.property.trans h,
    ⟨⟨ladder,ladder_strict⟩,ladder_founded,ladder_regress⟩,
    ⟨Nat.lt,⟨Nat.lt_irrefl,fun _ _ _ => Nat.lt_trans⟩⟩,Nat.lt_wfRel.wf⟩

end PhilLib.Grounding
