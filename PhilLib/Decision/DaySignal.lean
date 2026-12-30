import PhilLib.Decision.SleepingBeauty

/-!
# Conditioning and offers at indistinguishable awakenings

Two separate variations on the experiment. A day signal has a common
likelihood on the two Mondays, irrespective of the toss. A schedule of
accepted offers instead specifies a count at each center before sleep.
The fair toss governs Sunday accounting. No rule for choosing a policy or
a waking probability is assumed.
-/

namespace PhilLib.SleepingBeauty

/-- Relative likelihoods of receiving the same report on Monday and Tuesday.
Monday has positive likelihood. No reliability ordering is imposed. -/
structure DaySignal where
  mon : Nat
  tue : Nat
  live : 0 < mon

/-- Update by multiplying each centered mass by the report's likelihood.
The discarded common denominator is the same at all three centers. -/
def received (s : DaySignal) (w : Weights) : Weights :=
  ⟨s.mon * w.h1, s.mon * w.t1, s.tue * w.t2, by
    rw [← Nat.mul_add]
    exact Nat.mul_pos s.live w.support⟩

/-- Perfect revelation of Monday gives the original restriction exactly. -/
theorem announcement_specializes (w : Weights) :
    received ⟨1,0,by decide⟩ w = w.learnMonday := by
  simp [received, Weights.learnMonday]

/-- If awakening already preserves the prior, a report preserves it precisely
when it is uninformative between days or Tuesday has zero prior mass. -/
theorem signal_boundary (s : DaySignal) (w : Weights) (h : PreservesPrior w) :
    PreservesPrior (received s w) ↔ s.mon = s.tue ∨ w.t2 = 0 := by
  rw [(fair_weights _).2]
  change s.mon * w.h1 = s.mon * w.t1 + s.tue * w.t2 ↔ _
  rw [(fair_weights w).2.mp h, Nat.mul_add, Nat.add_right_inj]
  constructor
  · intro e
    by_cases t : w.t2 = 0
    · exact .inr t
    · exact .inl (Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero t) e)
  · rintro (e | e) <;> simp [e]

/-- A report biased toward Monday can restore a half even when the original
Monday restriction and the waking distribution both fail the half test. -/
theorem imperfect_half :
    ∃ w : Weights, 0 < w.t2 ∧ TailsSymmetry w ∧ ¬ FairOnMonday w ∧ ¬ PreservesPrior w ∧
      PreservesPrior (received ⟨2,1,by decide⟩ w) := by
  refine ⟨⟨3,2,2,by decide⟩,by decide,rfl,?_,?_,?_⟩ <;>
    simp [received, (fair_weights _).1, (fair_weights _).2]

/-- An offer schedule records accepted tickets at each center. It need not
be implementable by an agent unable to distinguish the centers. -/
abbrev Purchases := Center → Nat

/-- Sum purchases over the awakenings actually reached in a trial. -/
def purchasesOn (n : Purchases) : Toss → Nat
  | .heads => n .h1
  | .tails => n .t1 + n .t2

/-- Sunday break-even for an additive ticket paying a fixed prize on Heads.
Multiply both expected totals by two to work in whole units. -/
def EvenTicket (n : Purchases) (price prize : Nat) :=
  purchasesOn n .heads * prize = (purchasesOn n .heads + purchasesOn n .tails) * price

/-- For a positive price fair on the first schedule with a Heads purchase,
break-even on another schedule is equivalent to a cross-product equality.
This includes the empty second schedule. -/
theorem schedule_ratio (m n : Purchases) (price prize : Nat) (hp : 0 < price)
    (hm : 0 < purchasesOn m .heads) (fair : EvenTicket m price prize) :
    EvenTicket n price prize ↔
    purchasesOn n .heads * purchasesOn m .tails =
    purchasesOn m .heads * purchasesOn n .tails := by
  unfold EvenTicket at *
  generalize purchasesOn m .heads = a, purchasesOn m .tails = b,
    purchasesOn n .heads = c, purchasesOn n .tails = d at *
  have e : c * (a * prize) = c * ((a+b) * price) := congrArg (c * ·) fair
  rw [Nat.mul_left_comm c a prize] at e
  rw [← Nat.mul_right_inj (Nat.ne_of_gt hm), e, ← Nat.mul_assoc, ← Nat.mul_assoc,
    Nat.mul_left_inj (Nat.ne_of_gt hp), Nat.mul_add, Nat.mul_add, Nat.mul_comm c a, Nat.add_right_inj]

/-- One ticket per trial and one at every awakening use different break-even
prices for the same toss. The same waking book can accompany either schedule. -/
theorem offer_frequency (price prize : Nat) :
    (EvenTicket (fun c => if c = .t2 then 0 else 1) price prize ↔ prize = 2 * price) ∧
    (EvenTicket (fun _ => 1) price prize ↔ prize = 3 * price) := by
  simp [EvenTicket, purchasesOn]

end PhilLib.SleepingBeauty
