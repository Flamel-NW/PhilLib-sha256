import PhilLib.Logic.RestrictedFitch
import PhilLib.Logic.LinearTime
import PhilLib.Logic.Quantified
import PhilLib.Logic.SelectionMaps

/-! Independent checks of semantic boundaries. Each negative test fixes
the background and records the lost property in its conclusion. -/

namespace PhilLibTest.SemanticsAudit
open PhilLib Epistemology Comparison

-- Full vocabulary. Neither implication uses all the assumptions of the equivalence.
example {W : Type} {M : Relation W} {K : Operator W} (h : FactiveConjunctive K) :
    Knowable M K → Omniscient K := fitch h

example {W : Type} {M : Relation W} {K : Operator W} (h : Frame.Reflexive M) :
    Omniscient K → Knowable M K :=
  fun known p w a => ⟨w,h w,known p w a⟩

-- With arbitrary operators the reverse transfer characterizes reflexivity.
example {W : Type} (M : Relation W) :
    (∀ K, Omniscient K → Knowable M K) ↔ Frame.Reflexive M := by
  constructor
  · intro transfer w
    obtain ⟨v,access,same⟩ := transfer id (fun _ _ a => a) (fun v => v = w) w rfl
    exact same ▸ access
  · exact fun h _ known p w a => ⟨w,h w,known p w a⟩

-- The loss of reflexivity matters for the reverse direction.
example : FactiveConjunctive (id : Operator Unit) ∧ Omniscient (id : Operator Unit) ∧
    ¬ Knowable (fun (_ _ : Unit) => False) id := by
  refine ⟨⟨fun _ _ a => a, fun _ _ _ a => a⟩,fun _ _ a => a,?_⟩
  rintro k
  obtain ⟨_,e,_⟩ := k (fun _ => True) () trivial
  exact e

private def Split (K : Operator Bool) :=
  ∀ p q w, K (fun v => p v ∧ q v) w → K p w ∧ K q w

private def Factive (K : Operator Bool) := ∀ p, Entails (K p) p

-- Every content is accepted at true, including false ones.
example : ∃ K : Operator Bool, Split K ∧ ¬ Factive K ∧
    Knowable (fun _ _ => True) K ∧ ¬ Omniscient K := by
  refine ⟨fun _ w => w = true, fun _ _ _ h => ⟨h,h⟩,?_,
    fun _ _ _ => ⟨true,trivial,rfl⟩,?_⟩
  · exact fun h => h (fun _ => False) true rfl
  · exact fun h => Bool.false_ne_true (h (fun _ => True) false trivial)

-- A true content is accepted at one preferred point of its extension.
example : ∃ K : Operator Bool, Factive K ∧ ¬ Split K ∧
    Knowable (fun _ _ => True) K ∧ ¬ Omniscient K := by
  let K : Operator Bool := fun p w => p w ∧ (w = true ∨ ¬ p true)
  refine ⟨K,fun _ _ h => h.1,?_,?_,?_⟩
  · intro h
    have bad := (h (fun _ => True) (fun b => b = false) false
      ⟨⟨trivial,rfl⟩,.inr (fun a => (Ne.symm Bool.false_ne_true) a.2)⟩).1
    exact bad.2.elim Bool.false_ne_true (fun n => n trivial)
  · intro p w a
    by_cases h : p true
    · exact ⟨true,trivial,h,.inl rfl⟩
    · exact ⟨w,trivial,a,.inr h⟩
  · exact fun h => (h (fun _ => True) false trivial).2.elim Bool.false_ne_true (fun n => n trivial)

-- Distinct epistemic and modal relations block a transfer to modal collapse.
example : Knowable (fun (_ _ : Bool) => True) (Box Eq) ∧
    ¬ (∀ p : Intension Bool, Entails p (Box (fun _ _ => True) p)) := by
  refine ⟨fun _ w a => ⟨w,trivial,fun _ h => h ▸ a⟩,?_⟩
  exact fun h => (Ne.symm Bool.false_ne_true) (h (fun b => b = false) false rfl true trivial)

-- Moore closure is needed by the forward proof even with S5 knowledge.
open RestrictedFitch in
example : Frame.S5 sees ∧ Possible Factual (fun _ _ => True) (Box sees) ∧
    ¬ Closed Factual (Box sees) ∧ ¬ Actual Factual (Box sees) :=
  ⟨equivalence,learnable,not_closed,unknown⟩

-- A reflexive singleton satisfies relational density.
open Tense in
example : (∀ p, Entails (F (@Eq Unit) p) (F Eq (F Eq p))) ∧
    ¬ (∃ x y : Unit, x ≠ y) :=
  ⟨(expansion_iff Eq).mpr (fun x _ h => ⟨x,rfl,h⟩),
    fun ⟨_,_,n⟩ => n (Subsingleton.elim _ _)⟩

-- Joint Barcan validity need not yield a single global quantifier range.
open Quantified in
example : ∃ E : Domain Bool Bool, Barcan Eq E ∧ ConverseBarcan Eq E ∧
    (∀ w, ∃ x, E w x) ∧ E false ≠ E true := by
  have both := (both_iff Eq (@Eq Bool)).mpr (fun _ _ e => congrArg _ e)
  exact ⟨Eq,both.1,both.2,fun w => ⟨w,rfl⟩,
    fun e => (Ne.symm Bool.false_ne_true) ((congrFun e false).mp rfl)⟩

-- A dead end validates a box of falsity, but refutes seriality.
example : Box (fun _ _ => False) (fun _ => False) () ∧
    ¬ Frame.Serial (fun (_ _ : Unit) => False) :=
  ⟨fun _ h => h,fun h => (h ()).elim fun _ e => e⟩

-- A last instant separates the two operators, yet cannot realize strong next.
open LTL in
example : (∀ p, WeakNext (through 0) p 0) ∧ ¬ (∃ p, Next (through 0) p 0) :=
  ⟨fun _ h => False.elim (Nat.not_succ_le_self 0 h),
    fun ⟨_,h⟩ => Nat.not_succ_le_self 0 h.1⟩

-- An empty selection validates opposite consequents.
open Counterfactual in
example : ∃ s : Selection Bool, ∀ w p q, Would s p q w ∧ Would s p (fun v => ¬ q v) w :=
  ⟨fun _ _ _ => False,fun _ _ _ => ⟨fun _ h => h.elim,fun _ h => h.elim⟩⟩

end PhilLibTest.SemanticsAudit
