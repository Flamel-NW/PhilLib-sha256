import PhilLib.Metaphysics.Atomism
import PhilLib.Logic.Background

/-!
# Descent, supplementation and fusion
-/

namespace PhilLib.Grounding
open Comparison

/-- Each fact is fundamental or has a fundamental ground. -/
def Founded {F : Type} (g : Relation F) :=
  ∀ x, ∃ y, Fundamental g y ∧ (y = x ∨ g y x)

/-- With transitivity, well-founded induction reaches a base from every fact. -/
theorem descent {F : Type} :
    Implies (restrict (Frame.Transitive (W := F)) WellFounded) (restrict Frame.Transitive Founded) :=
  fun g h => has_foundation _ g.property h

/-- A well-founded strict order is more demanding than a strict order.
The infinite regress witnesses the difference. -/
theorem order_strict :
    Comparison.Strict (fun g : Relation Nat => Strict g ∧ WellFounded g) Strict :=
  ⟨fun _ h => h.1, ⟨regress, regress_strict, fun h => regress_not_wellFounded h.2⟩,
    ⟨Nat.lt, ⟨Nat.lt_irrefl, fun _ _ _ => Nat.lt_trans⟩, Nat.lt_wfRel.wf⟩⟩

/-- Asymmetry alone does not ensure that every fact reaches a base. -/
theorem no_base :
    Separates (fun g : Relation Nat => ∀ x y, g x y → ¬ g y x) Founded := by
  refine ⟨regress, fun _ _ => asymmetry _ regress_strict, ?_⟩
  intro h
  obtain ⟨y, a, _⟩ := h 0
  exact regress_no_base y a

end PhilLib.Grounding

namespace PhilLib.Mereology
open Comparison

/-- Overlap profiles recover parthood just under strong supplementation. -/
theorem recover_iff {A : Type} :
    Equivalent (restrict (Parthood (A := A)) StrongSupplementation)
      (fun r => ∀ x y, r.val x y ↔ ∀ z, Overlap r.val z x → Overlap r.val z y) :=
  fun r => strong_iff r.val r.property

/-- In an equality order, every nonempty collection has at most one fusion,
yet the collection of both atoms lacks one. -/
theorem fusion_strict :
    Strict (fun f : Bool → Prop => ∃ x, Fusion Eq f x)
      (fun f => ∀ x y, Fusion Eq f x → Fusion Eq f y → x = y) := by
  have overlap : ∀ x y : Bool, Overlap Eq x y ↔ x = y :=
    fun x y => ⟨fun ⟨_, a, b⟩ => a.symm.trans b, fun h => ⟨x, rfl, h⟩⟩
  have order : Parthood (@Eq Bool) := ⟨fun _ => rfl, fun _ _ _ => Eq.trans, fun _ _ e _ => e⟩
  have supp : StrongSupplementation (@Eq Bool) :=
    fun x _ ne => ⟨x, rfl, fun h => ne ((overlap _ _).mp h)⟩
  have uniq : ∀ f x y, Fusion (@Eq Bool) f x → Fusion Eq f y → x = y :=
    fun _ _ _ => fusion_unique _ order supp
  refine ⟨fun f _ => uniq f, ⟨fun _ => True, uniq _, ?_⟩, ⟨fun x => x = true, true, ?_⟩⟩
  · rintro ⟨x, h⟩
    have all : ∀ z, z = x := fun z => (overlap z x).mp
      ((h z).mpr ⟨z, trivial, z, rfl, rfl⟩)
    exact Bool.false_ne_true ((all false).trans (all true).symm)
  · intro z
    exact ⟨fun h => ⟨true, rfl, h⟩, fun ⟨_, e, h⟩ => e ▸ h⟩

end PhilLib.Mereology
