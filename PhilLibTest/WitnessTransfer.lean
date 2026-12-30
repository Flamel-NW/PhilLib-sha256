import PhilLib.Foundations.WitnessTransfer
import PhilLib.Decision.SleepingBeauty
import PhilLib.Science.Intervention
import PhilLib.Epistemology.Agreement

/-! Sharpness and failure tests for changes in presentation. -/
namespace PhilLibTest.WitnessTransfer
open PhilLib Comparison

-- Retaining a specific counterexample does not require all old points to be present.
example : let f := fun _ : Unit => false
    Separates ((fun _ => True) ∘ f) ((fun b => b = true) ∘ f) ∧
    ¬ (∀ p q, Separates p q → Separates (p ∘ f) (q ∘ f)) :=
  ⟨⟨(),trivial,Bool.false_ne_true⟩,fun h => by
    obtain ⟨_,e⟩ := (all_separations_iff _).mp h true
    exact Bool.false_ne_true e⟩

-- A missing positive witness blocks strictness despite survival of the reverse counterexample.
example : let f := fun _ : Unit => false
    let P := fun b => b = true
    let Q := fun _ : Bool => True
    Separates (Q ∘ f) (P ∘ f) ∧ ¬ Strict (P ∘ f) (Q ∘ f) := by
  intro f P Q
  have h : Implies P Q := fun _ _ => trivial
  exact ⟨⟨(),trivial,Bool.false_ne_true⟩,fun k =>
    let ⟨_,e⟩ := ((strict_iff_hits h f).mp k).1
    Bool.false_ne_true e⟩

-- Losing one party leaves mutual exclusion but destroys a witnessed conflict.
example : let f := fun _ : Unit => false
    let P := fun b => b = true
    let Q := fun b => b = false
    ¬ Compatible (P ∘ f) (Q ∘ f) ∧ ¬ Conflict (P ∘ f) (Q ∘ f) := by
  intro f P Q
  have h : ¬ Compatible P Q := fun ⟨_,p,q⟩ => Bool.false_ne_true (q.symm.trans p)
  exact ⟨fun ⟨_,e,_⟩ => Bool.false_ne_true e,fun c =>
    let ⟨_,e⟩ := ((conflict_iff_hits h f).mp c).1
    Bool.false_ne_true e⟩

-- With positive Tuesday weight the former three-way clash loses exactly one pair.
example : let f := @Subtype.val SleepingBeauty.Weights (fun w => 0 < w.t2)
    let S := SleepingBeauty.TailsSymmetry
    let M := SleepingBeauty.FairOnMonday
    let W := SleepingBeauty.PreservesPrior
    Hits f (fun w => S w ∧ M w) ∧ Hits f (fun w => S w ∧ W w) ∧
      ¬ Trilemma (S ∘ f) (M ∘ f) (W ∘ f) := by
  intro f S M W
  refine ⟨⟨⟨⟨1,1,1,by decide⟩,by decide⟩,rfl,rfl⟩,
    ⟨⟨⟨2,1,1,by decide⟩,by decide⟩,rfl,rfl⟩,fun c => ?_⟩
  have pairs := (trilemma_iff_hits SleepingBeauty.waking_trilemma.impossible f).mp c
  exact SleepingBeauty.positive_tuesday_conflict.incompatible pairs.2.2

-- If the new conclusion is always true, forward preservation of both predicates is insufficient.
example : let P := fun _ : Unit => True
    let Q := fun _ : Unit => False
    Separates P Q ∧ Implies P P ∧ Implies Q P ∧ ¬ Separates P P :=
  ⟨⟨(),trivial,id⟩,fun _ => id,fun _ _ => trivial,fun ⟨_,h,n⟩ => n h⟩

-- If the premise is lost, reflection of both predicates alone also fails.
example : let P := fun _ : Unit => True
    let Q := fun _ : Unit => False
    Separates P Q ∧ Implies Q P ∧ Implies Q Q ∧ ¬ Separates Q Q :=
  ⟨⟨(),trivial,id⟩,fun _ _ => trivial,fun _ => id,fun ⟨_,h,n⟩ => n h⟩

-- A concrete witness only needs translation of the two verdicts at that point.
example {M N : Type} {P Q : M → Prop} {U V : N → Prop} (s : Separates P Q)
    (h : ∀ m, P m → ¬ Q m → ∃ n, (P m → U n) ∧ (V n → Q m)) :
    Separates U V := by
  obtain ⟨m,p,q⟩ := s
  obtain ⟨n,k,r⟩ := h m p q
  exact ⟨n,transfer_at p q k r⟩

section
open Science

-- A single background suffices to distinguish these intervention functions after transport.
example : ¬ Determines (fun m : Model Bool Bool Bool => observe m true)
    (fun m => intervene true m false) :=
  transfer_pair (a := direct) (b := commonCause) (record := observe)
    (answer := intervene true) (c := direct) (d := commonCause)
    same_observations different_interventions (fun h => congrFun h true)
    (fun h => (Bool.false_ne_true h.symm).elim)

-- Retaining only the other background in the target restores recoverability on the pair.
example :
    let pair := fun b : Bool => if b then direct else commonCause
    Determines (observe ∘ pair) (fun b => intervene true (pair b) true) ∧
    ¬ Determines (observe ∘ pair) (intervene true ∘ pair) := by
  intro pair
  refine ⟨?_,Determines.refute (x := true) (y := false) same_observations different_interventions⟩
  intro x y _
  cases x <;> cases y <;> rfl
end
end PhilLibTest.WitnessTransfer
