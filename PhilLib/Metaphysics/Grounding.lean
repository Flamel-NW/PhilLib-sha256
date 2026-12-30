import PhilLib.Logic.Frames

/-!
# Grounding and foundationalism

G x y means that x grounds y. Transitivity is an explicit assumption about partial grounding.
Well-foundedness is stronger than the absence of finite cycles.
-/

namespace PhilLib.Grounding

variable {F : Type} (G : Relation F)

/-- A fact is fundamental relative to the grounding relation if nothing grounds it. -/
def Fundamental (x : F) := ∀ y, ¬ G y x

/-- Strict grounding is irreflexive and transitive. -/
structure Strict : Prop where
  irrefl : ∀ x, ¬ G x x
  trans : Frame.Transitive G

/-- Irreflexivity and transitivity rule out mutual grounding. -/
theorem asymmetry (h : Strict G) {x y : F} (hxy : G x y) : ¬ G y x :=
  fun hyx => h.irrefl x (h.trans x y x hxy hyx)

/-- With transitivity and well-foundedness, every derivative fact has a fundamental ground. -/
theorem has_foundation (ht : Frame.Transitive G) (wf : WellFounded G) (x : F) :
    ∃ y, Fundamental G y ∧ (y = x ∨ G y x) := by
  induction x using wf.induction with
  | h x ih =>
    rcases Classical.em (∃ z, G z x) with ⟨z, hz⟩ | hn
    · obtain ⟨y, hy, rfl | h⟩ := ih z hz
      · exact ⟨y, hy, .inr hz⟩
      · exact ⟨y, hy, .inr (ht y z x h hz)⟩
    · exact ⟨x, fun z hz => hn ⟨z, hz⟩, .inl rfl⟩

/-- The reverse order on natural numbers models an infinite regress. -/
def regress : Relation Nat := fun x y => y < x

/-- The regress satisfies both requirements for a strict order. -/
theorem regress_strict : Strict regress :=
  ⟨Nat.lt_irrefl, fun _ _ _ h k => Nat.lt_trans k h⟩

/-- Every natural number is grounded in its successor, so no fact is fundamental. -/
theorem regress_no_base (x : Nat) : ¬ Fundamental regress x :=
  fun h => h (x + 1) (Nat.lt_succ_self x)

/-- A strict order can fail to be well-founded. -/
theorem regress_not_wellFounded : ¬ WellFounded regress := by
  intro hw
  obtain ⟨y, hy, _⟩ := has_foundation regress regress_strict.trans hw 0
  exact regress_no_base y hy

end PhilLib.Grounding
