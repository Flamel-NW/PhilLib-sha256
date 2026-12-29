import PhilLib.Ethics.LiberalParadox
import PhilLib.Ethics.Population
import PhilLib.Decision.Newcomb

/-!
# Welfare and social-choice regression cases
-/

open PhilLib Comparison

section Sen
open SocialChoice.Sen

/-- Holding both rights is consistent on its own. -/
example : Compatible LewdRight PrudeRight := liberal_paradox.qr

/-- Unanimity also remains compatible with either right taken separately. -/
example : Compatible Pareto LewdRight ∧ Compatible Pareto PrudeRight :=
  ⟨liberal_paradox.pq, liberal_paradox.pr⟩

/-- Combining both rights rules out unanimity for every admissible order. -/
example (r : Order) (hl : LewdRight r) (hp : PrudeRight r) : ¬ Pareto r :=
  fun h => rights_conflict.incompatible ⟨r, ⟨hl, hp⟩, h⟩

end Sen

section Distribution
open Distribution

/-- The same strict Pareto improvement can leave the minimum unchanged. -/
example : ∃ x y, Pareto x y ∧ Total x y ∧ Leximin x y ∧ ¬ Maximin x y := by
  obtain ⟨p, h, hn⟩ := pareto_maximin_independent.leftOnly
  exact ⟨p.1, p.2, h, pareto_total.forward p h, pareto_leximin.forward p h, hn⟩

/-- The fixed-sum equivalence rules out a leximin-only strict verdict. -/
example {x y : Allocation} (eq : sum x = sum y) (h : Leximin x y) : Maximin x y :=
  (fixed_sum ⟨(x, y), eq⟩).mpr h

/-- The bounded transformation has strictly diminishing increments. -/
example : Diminishing 5 priority.val :=
  (diminishing_iff_transfers 5 priority).mpr priority_transfers

/-- Equality in a one-unit transfer is included in the no-reversal condition. -/
example : Additive priority.val (1,1) (0,2) :=
  priority_transfers 0 1 (by decide) (by decide)

end Distribution

section Population
open Population

/-- Equal size removes the critical-level and average differences, even for a large penalty. -/
example (p : Fixed) (c : Nat) :
    Critical c p.val.1 p.val.2 ↔ Average p.val.1 p.val.2 :=
  (fixed_critical c p).trans (fixed_average p).symm

/-- At the threshold itself, the total rises and the critical-level value ties. -/
example (p : Population.Population) (c : Nat) (hc : 0 < c) :
    Total (extend p c) p ∧ ¬ Critical c (extend p c) p ∧ ¬ Critical c p (extend p c) :=
  ⟨(total_addition p c).mpr hc, fun h => Nat.lt_irrefl c ((critical_addition p c c).mp h),
    fun h => Nat.lt_irrefl c ((critical_decline p c c).mp h)⟩

/-- At a positive critical level the larger-population ranking is a genuine restriction. -/
example : Separates (fun p : Larger => Total p.val.1 p.val.2)
    (fun p => Critical 1 p.val.1 p.val.2) :=
  (larger_critical_total 1 (by decide)).converseFails

end Population

section Newcomb
open Newcomb Act

/-- At chance the acts provide identical evidence about the box. -/
example (x y : Act) :
    EDT (symmetric standard 1 1 (by decide)) x y ↔
      CDT (symmetric standard 1 1 (by decide)) x y :=
  agreement_without_signal _ rfl x y

/-- A threshold tie is neither strict reversal nor agreement on strict comparisons. -/
example :
    let p := symmetric standard 1001 999 (by decide)
    evidentialValue p one = evidentialValue p two ∧
    ¬ Reversal (EDT p) (CDT p) ∧ ¬ (∀ x y, EDT p x y ↔ CDT p x y) := by
  intro p
  refine ⟨(evidential_tie p).mpr ?_, fun h => ?_, fun h => ?_⟩
  · unfold p
    decide
  · exact (show ¬ AboveThreshold p by unfold AboveThreshold p; decide) ((reversal_iff p).mp h)
  · exact (show ¬ BelowThreshold p by unfold BelowThreshold p; decide) ((agreement_iff p).mp h)

/-- The opaque box contains the prize in nine of ten one-box cases but only
one of ten two-box cases. The recommendations point in opposite directions. -/
example :
    let p := symmetric standard 9 1 (by decide)
    EDT p one two ∧ CDT p two one := by
  intro p
  exact ⟨(symmetric_cutoff _ _ _ _).mpr (by unfold standard; decide), causal_two p⟩

end Newcomb
