import PhilLib.Science.Explanation
import PhilLib.Decision.DaySignal

namespace PhilLibTest.ExtensionsScope
open PhilLib Comparison

namespace Direction
open Explanation Science

variable {U X Y : Type}

/-- Treat the complete observational regularity as a candidate law.
The lawhood judgment is still a separate input. -/
private def fromData (m : Model U X Y) (u : U) (lawful : Prop) : Argument (X × Y) :=
  ⟨observe m u,fun w => ∃ v, observe m v = w,
    fun w => w.1 = m.treatment u,fun w => w.2 = (observe m u).2,lawful,
    ∃ x, intervene x m u ≠ (observe m u).2⟩

private theorem criterion (m : Model U X Y) (u : U) (l : Prop) :
    DN (fromData m u l) ↔
      (∀ v, m.treatment v = m.treatment u → (observe m v).2 = (observe m u).2) ∧
      l ∧ ∃ y, y ≠ (observe m u).2 := by
  rw [dn_iff]
  constructor
  · rintro ⟨h,k,⟨w,_,n⟩,_⟩
    exact ⟨fun v e => h _ ⟨v,rfl⟩ e,k,w.2,n⟩
  · rintro ⟨h,k,⟨y,n⟩⟩
    refine ⟨?_,k,⟨(m.treatment u,y),rfl,n⟩,⟨u,rfl⟩,rfl⟩
    rintro _ ⟨v,rfl⟩ e
    exact h v e

-- The directional test requires a contrast within the actual background.
-- extension: explanation
example (m : Model U X Y) (u : U) (l : Prop) :
    DirectedDN (fromData m u l) ↔
      (∀ v, m.treatment v = m.treatment u → (observe m v).2 = (observe m u).2) ∧
        l ∧ ∃ x, intervene x m u ≠ (observe m u).2 := by
  rw [DirectedDN, criterion]
  exact ⟨fun h => ⟨h.1.1,h.1.2.1,h.2⟩,
    fun ⟨a,b,x,e⟩ => ⟨⟨a,b,intervene x m u,e⟩,x,e⟩⟩

-- Fix even the complete observational record and the lawhood judgment.
-- extension: explanation
example : observe direct = observe commonCause ∧
    DirectedDN (fromData direct false True) ∧ DN (fromData commonCause false True) ∧
    ¬ DirectedDN (fromData commonCause false True) := by
  refine ⟨same_observations, ⟨(criterion ..).mpr ⟨fun _ e => e,trivial,true,by decide⟩,
    true,by decide⟩, (criterion ..).mpr ⟨fun _ e => e,trivial,true,by decide⟩, ?_⟩
  rintro ⟨_,_,h⟩
  exact h rfl

-- An intervention effect can coexist with failure of observational deduction.
-- extension: explanation
example : let m : Model Bool Bool Bool := ⟨fun _ => false, Bool.xor⟩
    (fromData m false True).directed ∧ ¬ DN (fromData m false True) := by
  intro m
  exact ⟨⟨true,by decide⟩,fun h => Bool.false_ne_true (((criterion ..).mp h).1 true rfl).symm⟩

end Direction

namespace Offers
open SleepingBeauty

-- Even under a fixed half-preserving book, the two schedules cannot both break even.
-- extension: waking
example : ∃ w, TailsSymmetry w ∧ PreservesPrior w ∧
    (∀ price prize, 0 < price →
      ¬ (EvenTicket (fun c => if c = .t2 then 0 else 1) price prize ∧
          EvenTicket (fun _ => 1) price prize)) := by
  refine ⟨⟨2,1,1,by decide⟩,rfl,rfl,?_⟩
  intro p z h
  rw [(offer_frequency p z).1,(offer_frequency p z).2]
  omega

-- The exact criterion also covers a second schedule with no purchases.
-- extension: waking
example (n : Purchases) :
    EvenTicket n 1 3 ↔ 2 * n .h1 = n .t1 + n .t2 := by
  have e := schedule_ratio (fun _ => 1) n 1 3 (by decide) (by decide) rfl
  simpa [purchasesOn,Nat.mul_comm] using e

-- A zero price invalidates cancellation even with a positive purchase count.
-- extension: waking
example : let m : Purchases := fun _ => 1
    let n : Purchases := fun c => if c = .t2 then 0 else 1
    EvenTicket m 0 0 ∧ EvenTicket n 0 0 ∧
    purchasesOn n .heads * purchasesOn m .tails ≠ purchasesOn m .heads * purchasesOn n .tails :=
  ⟨rfl,rfl,by decide⟩

abbrev Positive := {w : Weights // 0 < w.t2}
private def before (w : Positive) := PreservesPrior w.val
private def after (s : DaySignal) (w : Positive) := PreservesPrior (received s w.val)

private def witness (s : DaySignal) : Positive :=
  ⟨⟨s.mon+s.tue,s.mon,s.mon,by have := s.live; omega⟩,s.live⟩
private theorem restored (s : DaySignal) : after s (witness s) := by
  apply (fair_weights _).2.mpr
  simp [received,witness,Nat.mul_add,Nat.mul_comm]

-- A fallible informative day signal still yields conflict even without Tails symmetry.
-- extension: positive-tuesday
example (s : DaySignal) : Conflict before (after s) ↔ s.mon ≠ s.tue := by
  have p : before ⟨⟨2,1,1,by decide⟩,by decide⟩ := rfl
  constructor
  · intro h e
    exact h.incompatible ⟨_,p,(signal_boundary s _ p).mpr (.inl e)⟩
  · intro h
    refine ⟨⟨_,p⟩,⟨_,restored s⟩,?_⟩
    rintro ⟨w,a,b⟩
    exact ((signal_boundary s _ a).mp b).elim h (Nat.ne_of_gt w.property)

-- An uninformative report leaves the entire half test invariant.
-- extension: positive-tuesday
example (s : DaySignal) (h : s.mon = s.tue) : Equivalent before (after s) := by
  intro w
  unfold before after
  rw [(fair_weights _).2,(fair_weights _).2]
  change _ ↔ s.mon * w.val.h1 = s.mon * w.val.t1 + s.tue * w.val.t2
  rw [← h, ← Nat.mul_add,Nat.mul_right_inj (Nat.ne_of_gt s.live)]

-- All four regions for symmetry and the posterior half remain inhabited for any report.
-- extension: positive-tuesday
example (s : DaySignal) : Independent (fun w : Positive => TailsSymmetry w.val) (after s) := by
  have pos := s.live
  refine ⟨⟨⟨⟨⟨0,1,1,by decide⟩,by decide⟩,rfl,?_⟩,
    ⟨⟨⟨s.mon + 1 + s.tue,s.mon + 1,s.mon,by omega⟩,pos⟩,?_,?_⟩⟩,
    ⟨witness s,rfl,restored s⟩,⟨⟨⟨0,2,1,by decide⟩,by decide⟩,?_,?_⟩⟩ <;>
    simp [after,TailsSymmetry,(fair_weights _).2,received,Nat.mul_add,Nat.mul_comm] <;> omega

end Offers
end PhilLibTest.ExtensionsScope
