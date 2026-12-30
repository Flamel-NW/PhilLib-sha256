import PhilLib.Epistemology.Credence

/-!
# Sleeping Beauty before sleep, on awakening and after the Monday announcement

Elga (2000, §2) distinguishes three centered possibilities in just two kinds
of trial. Lewis (2001, §§2–5) agrees on conditioning after the announcement.
They disagree about where to carry the fair toss probability forward.

Sunday has a book on tosses. The indistinguishable experimental awakenings
share a single book on centers, with no Wednesday center. Its weights are
parameters. Learning Monday restricts that book to the two surviving centers.
Only Monday must have positive mass so that even the boundary case of zero
Tuesday weight can be tested. All fractions are exact.
-/

namespace PhilLib.SleepingBeauty

open Agreement Comparison

/-- An uncentered trial records the result of the fair toss. -/
inductive Toss where
  | heads | tails
  deriving DecidableEq

/-- The three brief awakenings compatible with Beauty's initial evidence. -/
inductive Center where
  | h1 | t1 | t2
  deriving DecidableEq

/-- Forget the day. Both Tails centers belong to the same toss outcome. -/
def trial : Center → Toss
  | .h1 => .heads
  | .t1 | .t2 => .tails

/-- Revealing Monday removes exactly the Tails-Tuesday possibility. -/
def monday : Credence.Event Center := fun c => decide (c ≠ .t2)

/-- Sunday's book gives one unit to each toss outcome. -/
def sunday : Credence.Book Toss :=
  Credence.weighted ⟨[.heads, .tails], by decide, by intro t; cases t <;> decide⟩
    (fun _ => 1) (by decide)

/-- The waking distribution may give different weights to the three centers. -/
structure Weights where
  h1 : Nat
  t1 : Nat
  t2 : Nat
  support : 0 < h1 + t1

/-- Read a weight at the specified awakening. -/
def Weights.atCenter (w : Weights) : Center → Nat
  | .h1 => w.h1
  | .t1 => w.t1
  | .t2 => w.t2

/-- The centered possibilities constitute a complete finite event space. -/
def centers : Credence.Space Center :=
  ⟨[.h1, .t1, .t2], by decide, by intro c; cases c <;> decide⟩

/-- Divide each event's mass by the sum over all three awakenings. -/
def Weights.book (w : Weights) : Credence.Book Center :=
  Credence.weighted centers w.atCenter (by
    have := w.support
    simp [centers, mass, Credence.full, atCenter]
    omega)

/-- Every admissible assignment, including both rival assignments, is coherent. -/
theorem waking_coherent (w : Weights) : Credence.Coherent w.book :=
  Credence.coherent_weighted _ _ _

/-- Knowing the day retains the two Monday weights before renormalization. -/
def Weights.learnMonday (w : Weights) : Weights := ⟨w.h1, w.t1, 0, w.support⟩

/-- For every event the new quote is its old joint mass with Monday.
The new price of certainty is the old mass of Monday. -/
theorem monday_update (w : Weights) (e : Credence.Event Center) :
    w.learnMonday.book.quote e = w.book.quote (Credence.meet e monday) ∧
      w.learnMonday.book.scale = w.book.quote monday := by
  simp [Weights.learnMonday, Weights.book, Credence.weighted, centers, mass,
    Weights.atCenter, Credence.meet, Credence.full, monday]

/-- A coherent book gives an exact rate for an event. -/
def rate {W : Type} (b : Credence.Book W) (h : Credence.Coherent b)
    (e : Credence.Event W) : Rate :=
  ⟨b.quote e, b.scale, b.positive, Credence.bounded h e⟩

/-- The pre-sleep probability of Heads, computed on tosses. -/
def priorHeads : Rate :=
  rate sunday (Credence.coherent_weighted _ _ _) (Credence.atom .heads)

/-- The waking probability of Heads, computed by projecting centers onto tosses. -/
def wakingHeads (w : Weights) : Rate :=
  rate w.book (waking_coherent w) (Credence.atom .heads ∘ trial)

/-- Sunday's fair probability, the waking fraction and the conditional fraction
are read at different stages of the experiment. -/
theorem heads_rates (w : Weights) :
    priorHeads.num = 1 ∧ priorHeads.den = 2 ∧
    (wakingHeads w).num = w.h1 ∧ (wakingHeads w).den = w.h1 + w.t1 + w.t2 ∧
    (wakingHeads w.learnMonday).num = w.h1 ∧
    (wakingHeads w.learnMonday).den = w.h1 + w.t1 := by
  simp [priorHeads, sunday, rate, wakingHeads, Weights.learnMonday, Weights.book,
    Credence.weighted, centers, mass, Credence.full, Credence.atom, trial,
    Weights.atCenter, Nat.add_assoc]

/-- Learning Monday strictly raises the probability of Heads exactly when both
Heads and the eliminated Tuesday awakening initially have positive weight. -/
theorem monday_increase_iff (w : Weights) :
    (wakingHeads w).num * (wakingHeads w.learnMonday).den <
      (wakingHeads w.learnMonday).num * (wakingHeads w).den ↔
    0 < w.h1 ∧ 0 < w.t2 := by
  obtain ⟨_, _, n, d, n', d'⟩ := heads_rates w
  rw [n, d, n', d', Nat.mul_add w.h1 (w.h1 + w.t1), Nat.lt_add_right_iff_pos]
  simp only [← Nat.ne_zero_iff_zero_lt, Nat.mul_ne_zero_iff]

/-- Indifference between the two centers within a Tails trial, common to both readings. -/
def TailsSymmetry (w : Weights) := w.t1 = w.t2

/-- Elga's Monday premise gives the fair toss probability once Monday is known. -/
def FairOnMonday (w : Weights) := Same (wakingHeads w.learnMonday) priorHeads

/-- The numerical consequence of Lewis's irrelevance premise preserves the
Sunday toss probability on awakening, before the day is announced. -/
def PreservesPrior (w : Weights) := Same (wakingHeads w) priorHeads

/-- The two uses of the fair probability require equality of different masses. -/
theorem fair_weights (w : Weights) :
    (FairOnMonday w ↔ w.h1 = w.t1) ∧ (PreservesPrior w ↔ w.h1 = w.t1 + w.t2) := by
  obtain ⟨p, q, n, d, n', d'⟩ := heads_rates w
  unfold FairOnMonday PreservesPrior Same
  rw [n, d, n', d', p, q]
  omega

/-- With Tails symmetry, Elga's Monday premise is necessary and sufficient
for a waking Heads credence of one third. -/
theorem elga_iff (w : Weights) (s : TailsSymmetry w) :
    FairOnMonday w ↔ Same (wakingHeads w) ⟨1, 3, by decide, by decide⟩ := by
  obtain ⟨_, _, n, d, _, _⟩ := heads_rates w
  rw [(fair_weights w).1]
  unfold Same
  rw [n, d]
  unfold TailsSymmetry at s
  dsimp
  omega

/-- With the same symmetry, Lewis's waking half is necessary and sufficient
for a Heads credence of two thirds after the Monday announcement. -/
theorem lewis_iff (w : Weights) (s : TailsSymmetry w) :
    PreservesPrior w ↔ Same (wakingHeads w.learnMonday) ⟨2, 3, by decide, by decide⟩ := by
  obtain ⟨_, _, _, _, n, d⟩ := heads_rates w
  rw [(fair_weights w).2]
  unfold Same
  rw [n, d]
  unfold TailsSymmetry at s
  dsimp
  omega

/-- With a positive Monday event, preserving half at both stages requires
ignoring the Tuesday center altogether and weighting Monday's centers equally. -/
theorem both_halves_iff (w : Weights) :
    FairOnMonday w ∧ PreservesPrior w ↔ w.h1 = w.t1 ∧ w.t2 = 0 := by
  rw [(fair_weights w).1, (fair_weights w).2]
  omega

/-- Each pair of premises is realizable. The pair without Tails symmetry
requires the zero-Tuesday boundary, outside the usual full-support reading. -/
theorem waking_trilemma : Trilemma TailsSymmetry FairOnMonday PreservesPrior := by
  refine ⟨⟨⟨1, 1, 1, by decide⟩, rfl, rfl⟩, ⟨⟨2, 1, 1, by decide⟩, rfl, rfl⟩,
    ⟨⟨1, 1, 0, by decide⟩, rfl, rfl⟩, ?_⟩
  intro w s m p
  obtain ⟨e, z⟩ := (both_halves_iff w).mp ⟨m, p⟩
  have := w.support
  unfold TailsSymmetry at s
  omega

/-- With positive Tuesday mass the two fairness requirements conflict even
without imposing indifference between the Tails awakenings. -/
theorem positive_tuesday_conflict :
    Conflict (fun w : {w : Weights // 0 < w.t2} => FairOnMonday w.val)
      (fun w => PreservesPrior w.val) := by
  refine ⟨⟨⟨⟨1, 1, 1, by decide⟩, by decide⟩, rfl⟩,
    ⟨⟨⟨2, 1, 1, by decide⟩, by decide⟩, rfl⟩, ?_⟩
  rintro ⟨w, m, p⟩
  exact Nat.ne_of_gt w.property ((both_halves_iff w.val).mp ⟨m, p⟩).2

end PhilLib.SleepingBeauty
