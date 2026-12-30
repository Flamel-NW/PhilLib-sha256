import PhilLib.Decision.Newcomb
import PhilLib.Decision.SleepingBeauty

/-! Client checks for the competing conditioning and state-partition arguments. -/

namespace PhilLibTest.DecisionCases

open PhilLib PhilLib.Comparison

section Beauty

open SleepingBeauty Agreement

-- Tails awakenings share a toss outcome but differ in day.
-- case: sleeping-beauty
example : trial .t1 = trial .t2 ∧ monday .t1 ≠ monday .t2 := ⟨rfl, by decide⟩

-- Learning Monday eliminates Tuesday.
-- case: sleeping-beauty
example (w : Weights) : w.learnMonday.book.quote (Credence.atom .t2) = 0 := by
  rw [(monday_update w _).1]
  rfl

-- Monday fairness and Tails symmetry imply a waking third.
-- case: sleeping-beauty
example (w : Weights) (s : TailsSymmetry w) (m : FairOnMonday w) :
    Same (wakingHeads w) ⟨1, 3, by decide, by decide⟩ := (elga_iff w s).mp m

-- Preservation of the prior and Tails symmetry give two thirds on Monday.
-- case: sleeping-beauty
example (w : Weights) (s : TailsSymmetry w) (p : PreservesPrior w) :
    Same (wakingHeads w.learnMonday) ⟨2, 3, by decide, by decide⟩ := (lewis_iff w s).mp p

-- With unequal Tails weights, a fair Monday can follow a waking quarter.
-- case: sleeping-beauty
example : ∃ w, FairOnMonday w ∧ ¬ TailsSymmetry w ∧
    Same (wakingHeads w) ⟨1, 4, by decide, by decide⟩ :=
  ⟨⟨1, 1, 2, by decide⟩, rfl, by unfold TailsSymmetry; decide, rfl⟩

-- A waking half can likewise lead to a Monday probability of four sevenths.
-- case: sleeping-beauty
example : ∃ w, PreservesPrior w ∧ ¬ TailsSymmetry w ∧
    Same (wakingHeads w.learnMonday) ⟨4, 7, by decide, by decide⟩ :=
  ⟨⟨4, 3, 1, by decide⟩, rfl, by unfold TailsSymmetry; decide, rfl⟩

-- The two half judgments coexist at zero Tuesday weight.
-- case: sleeping-beauty
example : ∃ w, FairOnMonday w ∧ PreservesPrior w ∧ w.t2 = 0 := by
  obtain ⟨w, m, p⟩ := waking_trilemma.qr
  exact ⟨w, m, p, ((both_halves_iff w).mp ⟨m, p⟩).2⟩

-- Positive Tuesday weight makes the two judgments incompatible.
-- case: sleeping-beauty
example (w : Weights) (pos : 0 < w.t2) (m : FairOnMonday w) : ¬ PreservesPrior w :=
  fun p => positive_tuesday_conflict.incompatible ⟨⟨w, pos⟩, m, p⟩

-- Zero Heads weight prevents a strict increase.
-- case: sleeping-beauty
example (w : Weights) (h : w.h1 = 0) :
    ¬ (wakingHeads w).num * (wakingHeads w.learnMonday).den <
      (wakingHeads w.learnMonday).num * (wakingHeads w).den := by
  simp [monday_increase_iff, h]

end Beauty

section Prediction

open Newcomb Newcomb.Act

-- Recover the intervention payoff from the forecast and its correctness.
-- case: newcomb
example (a b : Act) :
    payout standard (forecastAt (decide (b = a)) a) a =
      Science.intervene a (mechanism standard) (a, decide (b = one)) := by
  rw [recover_forecast, forecast_payoff standard b a]

-- A delayed prediction from fixed data preserves the thousand-dollar gain.
-- case: newcomb
example (d : Nat) (predict : Nat → Act) :
    payout standard (predict d) two = payout standard (predict d) one + 1000 :=
  delayed_gain standard (fun _ => d) predict rfl

-- Fixing correctness when varying the act changes the forecast in both columns.
-- case: newcomb
example (s : Stakes) (correct : Bool) :
    payout s (forecastAt correct two) two ≠ payout s (forecastAt correct one) one + s.bonus := by
  rw [Ne, bonus_iff_fixed_forecast]
  cases correct <;> decide

-- Two boxes fail to dominate on the correctness partition.
-- case: newcomb
example (s : Stakes) : ¬ ∀ b, payout s (forecastAt b one) one < payout s (forecastAt b two) two :=
  fun h => Nat.lt_asymm (correctness_crossing s).1 (h true)

-- The hit-weighted payoff agrees with the evidential calculation.
-- case: newcomb
example (a : Act) :
    999 * payout standard (forecastAt true a) a + payout standard (forecastAt false a) a =
      evidentialValue (symmetric standard 999 1 (by decide)) a := by
  rw [← correctness_value, Nat.one_mul]

-- Strong symmetric accuracy precludes identical filling rates.
-- case: newcomb
example (p : Problem) (hit : p.givenOne.full = p.givenTwo.empty)
    (strong : p.givenOne.empty < p.givenOne.full) : p.givenOne.full ≠ p.givenTwo.full :=
  fun h => Nat.ne_of_gt strong ((both_partitions_iff p).mp ⟨hit, h⟩).1

-- At 999 hits in 1,000 the two decision rules reverse.
-- case: newcomb
example : Reversal (EDT (symmetric standard 999 1 (by decide)))
    (CDT (symmetric standard 999 1 (by decide))) :=
  (reversal_iff _).mpr (by unfold AboveThreshold; decide)

-- Strictly better than chance can still give an exact evidential tie.
-- case: newcomb
example : evidentialValue (symmetric standard 1001 999 (by decide)) one =
    evidentialValue (symmetric standard 1001 999 (by decide)) two :=
  (evidential_tie _).mpr (by decide)

end Prediction

end PhilLibTest.DecisionCases
