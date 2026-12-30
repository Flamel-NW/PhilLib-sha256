import PhilLib.Epistemology.Gettier
import PhilLib.Logic.Comparison

/-! Research example. Derive strictness by comparing the ranges of two tests. -/

namespace Workshop.Knowledge
open PhilLib PhilLib.Gettier PhilLib.Comparison

/-- A missed alternative makes knowledge strictly stronger than JTB in this model. -/
theorem strict_iff_gap {W : Type} (m : Model W) (w : W) :
    Strict (fun p => Knows m p w) (fun p => JTB m p w) ↔
      ∃ v, m.knowledgeRange w v ∧ ¬ m.jtbRange w v := by
  have sub : Implies (m.jtbRange w) (m.knowledgeRange w) := by
    rintro v (rfl | belief | normal)
    · exact .inr (m.actual _)
    · exact .inl belief
    · exact .inr (m.normal_possible _ _ normal)
  have k : Equivalent (fun p => Knows m p w) (Implies (m.knowledgeRange w)) :=
    fun p => knows_iff_box m p w
  have j : Equivalent (fun p => JTB m p w) (Implies (m.jtbRange w)) :=
    fun p => jtb_iff_box m p w
  exact (Strict.congr k j).trans (strict_universal_iff sub)

/-- Admitting every world as relevant allows a missed alternative. -/
def wide : Model Bool :=
  ⟨Eq, Eq, fun _ _ => True, fun w => ⟨w,rfl⟩, fun w => ⟨w,rfl⟩,
    fun _ => trivial, fun _ _ _ => trivial⟩

example : Strict (fun p => Knows wide p false) (fun p => JTB wide p false) := by
  apply (strict_iff_gap _ _).mpr
  exact ⟨true,.inr trivial,by unfold Model.jtbRange wide; decide⟩

/-- Only the actual world is relevant under this rival specification. -/
def narrow : Model Bool :=
  { wide with
    relevant := Eq
    actual := fun _ => rfl
    normal_possible := fun _ _ e => e }

-- Removing the unobserved relevant alternative closes the gap.
example : ¬ Strict (fun p => Knows narrow p false) (fun p => JTB narrow p false) := by
  intro h
  obtain ⟨v,b | r,n⟩ := (strict_iff_gap narrow false).mp h
  · exact n (.inr (.inl b))
  · exact n (.inl r.symm)

end Workshop.Knowledge
