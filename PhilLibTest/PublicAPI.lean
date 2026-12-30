import PhilLib.Foundations
import PhilLib.Epistemology

/-! Use the client entry points without importing the whole collection. -/

open PhilLib PhilLib.Comparison PhilLib.Frame PhilLib.Epistemology

example : Equivalent (S5 (W := Empty)) KD45 := FrameScope.small_agreement

example : ¬ Strict (S5 (W := Unit)) KD45 := by
  intro h
  obtain ⟨a, b, ne⟩ := FrameScope.strict_iff.mp h
  exact ne (Subsingleton.elim a b)

example : Strict (S5 (W := Nat)) KD45 := FrameScope.strict_of_distinct (Nat.zero_ne_one)

example : EquivalentUnder T (S5 (W := Bool)) KD45 := FrameScope.factive_agreement

example {M I : Type} {B : M → Prop} {F : I → M → Prop} (h : MinimalConflict B F) :
    ∃ m, B m := h.background
