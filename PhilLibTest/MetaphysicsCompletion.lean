import PhilLib.Metaphysics.Actualism
import PhilLib.Metaphysics.TemporalOntology
import PhilLib.Metaphysics.Worlds
import PhilLib.Metaphysics.Counterpart
import PhilLib.Metaphysics.Nominalism
import PhilLib.Metaphysics.Substance
import PhilLib.Metaphysics.Laws

/-! Cross-checks on fixed inventories, resemblance classes and systems. -/

namespace PhilLibTest.MetaphysicsCompletion

open PhilLib Comparison

section Inventories
open Inventory TemporalOntology

-- A label missing at every index is outside even the comprehensive range.
example : ¬ (total (fun _ : Bool => fun x : Bool => x = true)).counts true false :=
  fun ⟨_, e⟩ => Bool.false_ne_true e

example : Global (total (@Eq Bool)) := fun _ _ a => a

example : ¬ Local (total (@Eq Bool)) :=
  fun h => Bool.false_ne_true (h false true ⟨true, rfl⟩)

example : Quantified.Barcan (fun _ _ => True) (total (@Eq Bool)).counts :=
  (global_barcan _).mp fun _ _ a => a

example : ¬ Quantified.Barcan (fun _ _ => True) (localOnly (@Eq Bool)).counts := by
  intro h
  have p := (global_barcan (localOnly (@Eq Bool))).mpr h
  exact Bool.false_ne_true (p false true ⟨true, rfl⟩)

-- Without turnover the two descriptions may coincide.
example : Compatible (Presentism (T := Bool) (D := Bool)) Eternalism :=
  ⟨localOnly (fun _ _ => True), fun _ _ h => h, fun _ _ _ => trivial⟩

def past : Relation Bool := fun t u => earlier u t

-- A presentist may allow an existential under past tense without
-- quantifying now over a witness to that predication.
example : Tensed past (localOnly Eq) true (fun _ x => x = false) :=
  ⟨false, ⟨rfl, rfl⟩, false, rfl, rfl⟩

example : ¬ Witness past (localOnly Eq) true (fun _ x => x = false) := by
  rintro ⟨x, h, _, _, _, e⟩
  exact Bool.false_ne_true (Eq.trans (Eq.symm e) (Eq.symm h))

example : Witness past (accumulate earlier Eq) true (fun _ x => x = false) :=
  (growing_past earlier _ (fun _ _ => Iff.rfl) true _).mp
    ⟨false, ⟨rfl, rfl⟩, false, rfl, rfl⟩

example : ¬ Witness earlier (accumulate earlier Eq) false (fun _ x => x = true) := by
  rintro ⟨x, h, _, _, _, e⟩
  exact h.elim (fun b => Bool.false_ne_true (Eq.trans b e))
    (fun ⟨_, f, _⟩ => Bool.false_ne_true f.2)

end Inventories

section Correspondence
open Worlds Counterpart

example : Inventory.PossibilistAt false (Inventory.total twins.member) :=
  other_world lawful_twins.2.bound Bool.false_ne_true

example : ¬ actualFor twins none (some true) :=
  fun h => Bool.false_ne_true
    (Eq.symm ((actual_iff lawful_twins.1 (w := false) (s := none) rfl (some true)).mp h))

example : actualFor twins (some false) (some true) := ⟨true, rfl, rfl⟩

example : Strict (Could twins Eq none) (Could twins matchTwin none) :=
  possibility_strict (w := false) (u := true) (y := some true) lawful_twins.2
    rfl rfl Bool.false_ne_true (.inr Bool.false_ne_true)

example : Strict (Must twins matchTwin none) (Must twins Eq none) :=
  necessity_strict (w := false) (u := true) (y := some true) lawful_twins.2
    rfl rfl Bool.false_ne_true (.inr Bool.false_ne_true)

example : AtWorld twins matchTwin none true (fun y => y = some false) ∧
    AtWorld twins matchTwin none true (fun y => y = some true) ∧
    ¬ AtWorld twins matchTwin none true (fun y => y = some false ∧ y = some true) := by
  refine ⟨⟨some false, rfl, .inr Bool.false_ne_true, rfl⟩,
    ⟨some true, rfl, .inr Bool.false_ne_true, rfl⟩, ?_⟩
  rintro ⟨_, _, _, a, b⟩
  exact Bool.false_ne_true (Option.some.inj (a.symm.trans b))

-- The box on individuals need not inherit 4 from S5 accessibility between worlds.
example : ¬ Frame.Four matchTwin := by
  intro h
  have a := (Frame.four_iff _).mp h (some false) none (some true)
    (.inr (Ne.symm Bool.false_ne_true)) (.inr Bool.false_ne_true)
  exact Bool.false_ne_true (Option.some.inj (a.resolve_right (fun n => n rfl)))

end Correspondence

section Classification
open Nominalism

example : ¬ Agreement triangle := by
  intro a
  obtain ⟨p, k⟩ := ((agreement_iff triangle).mp a).2.2 _ imperfect.2.1
  exact k p trivial rfl

example : ∃ p, triangle.applies p 1 ∧ triangle.applies p 2 :=
  (triangle_sharing 1 2).mp trivial

example : ¬ Agreement nested := by
  intro a
  have h := no_nesting a (p := false) (q := true) (fun _ _ => .inl rfl)
  exact ((h false).mpr (.inl rfl)).elim Bool.false_ne_true Bool.false_ne_true

example : Identity.PII (Cluster (⟨Eq, Eq, Eq.refl, fun _ _ e => e.symm⟩ :
    Profile Bool Bool)) := by
  apply (pii_iff ⟨_, singleton_agreement Bool⟩).mp
  exact fun _ y h => (h _ ⟨y, rfl⟩).mpr rfl |>.symm

end Classification

section Change
open Substance

def paint (s : Bool × Bool) (q : Bool) := s.1 = q

example : AllSortals (careers false paint) := careers_all paint

example : ¬ Unchanging (careers false paint) :=
  fun h => Bool.false_ne_true ((congrFun (h (false, false) (true, false) rfl) true).mpr rfl)

example : ¬ ByProfile (careers false paint) :=
  fun h => Bool.false_ne_true (h (true, false) (true, true) rfl)

example : SomeSortal (careers true paint) ∧ ¬ AllSortals (careers true paint) := by
  refine ⟨careers_some _ _, phase_excludes ?_⟩
  exact ⟨(false, false), (true, false), true, rfl, .inr ⟨rfl, rfl⟩,
    fun h => h.elim (fun e => Bool.false_ne_true e.symm)
      (fun e => Bool.false_ne_true e.2.symm)⟩

end Change

section Regularities
open Laws

example : ¬ Law (study true true true) (false, true) :=
  fun h => Bool.false_ne_true ((study_law _ _ _).mp h).2.symm

example : Law (study true false false) (false, true) ∧
    ¬ Governs (study true false false) (false, true) :=
  ⟨(study_law _ _ _).mpr ⟨rfl, rfl⟩, fun h => Bool.false_ne_true h.2.2⟩

example : Governs (study false true true) (false, true) ∧
    ¬ InSomeBest (study false true true) (false, true) := by
  refine ⟨⟨rfl, rfl, rfl⟩, ?_⟩
  rintro ⟨i, h, k⟩
  obtain rfl := (study_theorem _ _ _ _).mp k
  have e := h false
  simp [study] at e

example : ¬ Agreement (fun x => study true false x) :=
  incompatible (fun _ _ _ => rfl) ⟨true, false, (false, true), rfl,
    ⟨rfl, rfl, rfl⟩, fun h => Bool.false_ne_true h.2.2⟩

end Regularities
end PhilLibTest.MetaphysicsCompletion
