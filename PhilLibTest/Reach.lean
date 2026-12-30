import PhilLib.Logic.Quantified
import PhilLib.Religion.Ontological

/-! Cross-check two characterizations on the same serial frame.
Changing local domains is independent of varying the stable proposition. -/
namespace PhilLibTest
open PhilLib Comparison Quantified Ontological

example {W D : Type} [Nonempty D] {R : Relation W} (s : Frame.Serial R) :
    Equivalent (Barcan (D := D) R) (ConverseBarcan R) ↔
      ∀ w p, Stable R p → (Diamond R p w ↔ p w) := by
  rw [equivalence_iff_return]
  exact ⟨fun h w => (stable_forward_iff w).mpr ⟨s w,h w⟩,
    fun h w => ((stable_forward_iff w).mp (h w)).2⟩

-- The Barcan tests agree on an empty relation. Actual stable truth at a
-- dead end still need not be possible there.
example : ∃ R : Relation Unit, Equivalent (Barcan (D := Unit) R) (ConverseBarcan R) ∧
    ∃ p, Stable R p ∧ p () ∧ ¬ Diamond R p () :=
  ⟨fun _ _ => False,(equivalence_iff_return _).mpr (fun _ _ e => e.elim),
    fun _ => True,fun _ _ _ _ => trivial,trivial,fun ⟨_,e,_⟩ => e⟩

end PhilLibTest
