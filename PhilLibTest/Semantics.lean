import PhilLib.Foundations
import PhilLib.Logic.ModalTranslation
import PhilLib.Language.DescriptionSyntax

/-! Negative tests for the distinction between syntax, proof and model classes. -/

namespace PhilLibTest.Semantics

open PhilLib PhilLib.Semantics

private def say : Satisfaction Bool Bool := fun m a => m = a

example : Countermodel say (fun _ => False) true :=
  ⟨false, fun _ h => h.elim, Bool.false_ne_true⟩

example : ¬ Satisfiable say (fun _ => True) :=
  fun ⟨_, h⟩ => Bool.false_ne_true ((Eq.symm (h false trivial)).trans (h true trivial))

example : Comparison.Strict (Models say (fun a => a = true)) (Models say (fun _ => False)) := by
  apply strict_iff.mpr
  exact ⟨fun _ h => h.elim, ⟨false, fun _ h => h.elim,
    fun h => Bool.false_ne_true (h true rfl)⟩, true, fun _ e => e.symm⟩

example : Consequence say (assume (fun a => a = false) true) false :=
  premise (.inl rfl)

-- Strengthening the target can break reflection even if every valuation can be reduced.
example : ¬ (Translation.identity say).Conservative (fun _ => False) (fun a => a = true) := by
  intro h
  exact Bool.false_ne_true ((h true).mpr (premise rfl) false (fun _ g => g.elim))

-- Two source models may satisfy exactly the same sentences. Hitting both models
-- is sufficient for conservativity but is not necessary.
private def invisible : Translation (fun (_ : Bool) (a : Bool) => a = true)
    (fun (_ : Unit) (a : Bool) => a = true) := ⟨id, fun _ => true, fun _ _ => Iff.rfl⟩

example : invisible.Conservative (fun _ => False) (fun _ => False) ∧
    ¬ invisible.Expands (fun _ => False) (fun _ => False) := by
  refine ⟨fun _ => ⟨fun h _ _ => h false (fun _ e => e.elim),
    fun h _ _ => h () (fun _ e => e.elim)⟩, ?_⟩
  intro h
  obtain ⟨_, _, e⟩ := h false (fun _ e => e.elim)
  exact Bool.false_ne_true e.symm

example : (Modal.fresh Unit Bool).Conservative (fun _ => False)
    ((Modal.fresh Unit Bool).image (fun _ => False)) :=
  Modal.fresh_conservative _ _

example : ¬ (Modal.translation Unit (fun _ : Bool => Modal.Formula.atom ())).Conservative
    (fun _ => False) (fun _ => False) := Modal.merging_not_conservative Unit

example : ¬ Consequence (Modal.localTruth Bool) (fun q => q = .atom ()) (.box (.atom ())) :=
  not_consequence_iff.mpr (Modal.local_nec_fails ())

example : Consequence (Modal.global Bool) (fun q => q = .atom ()) (.box (.atom ())) :=
  Modal.global_nec _ _

-- A non-surjective inclusion preserves truth at the image but not global validity.
private def one : Modal.Model Unit Unit := ⟨fun _ _ => False, fun _ _ => True⟩
private def two : Modal.Model Unit Bool := ⟨fun _ _ => False, fun _ b => b = true⟩

example : Modal.BoundedMap one two (fun _ => true) ∧
    Modal.global Unit one (.atom ()) ∧ ¬ Modal.global Bool two (.atom ()) :=
  ⟨⟨fun _ _ => ⟨fun _ => rfl, fun _ => trivial⟩, fun _ _ h => h, fun _ _ h => h.elim⟩,
    fun _ => trivial, fun h => Bool.false_ne_true (h false)⟩

open PhilLib.Language.Monadic

example : (translation Bool (some : Bool → Option Bool)).Conservative (fun _ => False)
    ((translation Bool some).image (fun _ => False)) := fresh_conservative _ _

example (I : Bool → Empty → Prop) :
    holds Empty I (.neg (description true false false)) ∧ ¬ holds Empty I (description true false true) :=
  ⟨fun h => (Exists.choose ((positive_iff _ _ I).mp h)).elim,
    fun h => (Exists.choose ((narrow_iff _ _ I).mp h)).elim⟩

example : ¬ holds Bool (fun (_ _ : Bool) => True) (description true false false) := by
  intro h
  obtain ⟨x, _, uniq, _⟩ := (positive_iff _ _ _).mp h
  exact Bool.false_ne_true ((uniq false trivial).trans (uniq true trivial).symm)

example : holds Unit (fun b _ => b = true) (description true false true) :=
  (narrow_iff _ _ _).mpr ⟨(), rfl, fun _ _ => rfl, Bool.false_ne_true⟩

end PhilLibTest.Semantics
