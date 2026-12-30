import PhilLib.Logic.ManyValued
import PhilLib.Foundations.Semantics

/-!
# Positive support as a satisfaction interface

Keep the admissibility test in the valuation type. Failure of positive support
for a formula need not be positive support for its object-language negation.
-/

namespace PhilLib.ManyValued
variable {A : Type}

/-- Admissible valuations over the selected atoms. -/
abbrev Assignment (L : Logic) (A : Type) := {v : A → Value // ∀ a, Allows L (v a)}

/-- Satisfaction designates positive support only. -/
def supports (L : Logic) : Semantics.Satisfaction (Formula A) (Assignment L A) :=
  fun v p => (eval v.val p).pos

/-- List order and multiplicity are irrelevant for this premise semantics. -/
def Sequent.context (s : Sequent A) : Semantics.Theory (Formula A) :=
  fun p => p ∈ s.premises

/-- The general consequence interface recovers the original sequent test. -/
theorem supports_iff (L : Logic) (s : Sequent A) :
    Semantics.Consequence (supports L) s.context s.conclusion ↔ Consequence L s :=
  ⟨fun h v a => h ⟨v,a⟩,fun h v => h v.val v.property⟩

/-- Failure yields a single admissible premise model lacking positive support. -/
theorem countermodel_iff (L : Logic) (s : Sequent A) :
    Semantics.Countermodel (supports L) s.context s.conclusion ↔ ¬ Consequence L s := by
  rw [← supports_iff, Semantics.not_consequence_iff]

/-- Inferring failure from supported negation for every formula requires
and suffices for the absence of atomic gluts at this valuation. -/
theorem exclusion_iff {L : Logic} (v : Assignment L A) :
    (∀ p, supports L v (.neg p) → ¬ supports L v p) ↔ ∀ a, NoGlut (v.val a) :=
  ⟨fun h a t => h (.atom a) t.2 t.1,
    fun h p n t => noGlut_eval h p ⟨t,n⟩⟩

/-- The converse inference instead requires the absence of atomic gaps. -/
theorem exhaustiveness_iff {L : Logic} (v : Assignment L A) :
    (∀ p, ¬ supports L v p → supports L v (.neg p)) ↔ ∀ a, NoGap (v.val a) :=
  ⟨fun h a => Classical.or_iff_not_imp_left.mpr (h (.atom a)),
    fun h p n => (noGap_eval h p).resolve_left n⟩

end PhilLib.ManyValued
