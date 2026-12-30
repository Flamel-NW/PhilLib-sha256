import PhilLib.Logic.Comparison
import PhilLib.Ethics.SocialChoice

/-!
# Distributive comparisons for two persons

Coordinates are interpersonally comparable welfare levels. Pareto comparisons
preserve personal identities. The three anonymous rules ignore permutations.
The maximin comparison does not attempt to represent all of Rawls's principles.
-/

namespace PhilLib.Distribution

open Comparison SocialChoice

/-- A pair of nonnegative integer welfare levels for two people. -/
abbrev Allocation := Nat × Nat
/-- An ordered comparison of two allocations. -/
abbrev Pair := Allocation × Allocation

/-- Welfare of the worse-off person. -/
def worst (x : Allocation) := min x.1 x.2
/-- Welfare of the better-off person. -/
def best (x : Allocation) := max x.1 x.2
/-- The combined welfare of both people. -/
def sum (x : Allocation) := x.1 + x.2

/-- A weak gain for both persons and a strict gain for at least one. -/
def Pareto (x y : Allocation) : Prop :=
  y.1 ≤ x.1 ∧ y.2 ≤ x.2 ∧ (y.1 < x.1 ∨ y.2 < x.2)

/-- Strict preference for the allocation with greater total welfare. -/
def Total (x y : Allocation) := sum y < sum x
/-- Strict preference for higher welfare of the worse-off person. -/
def Maximin (x y : Allocation) := worst y < worst x
/-- First compare the minimum welfare, breaking ties by the maximum. -/
def Leximin (x y : Allocation) :=
  Maximin x y ∨ (worst x = worst y ∧ best y < best x)

/-- Read a strict comparison as a position on ordered pairs of allocations. -/
def prefers (r : Preference Allocation) (p : Pair) := r p.1 p.2

/-- Every Pareto improvement raises total welfare. A higher total can leave
one person worse off. -/
theorem pareto_total : Strict (prefers Pareto) (prefers Total) := by
  refine ⟨?_, ⟨((0, 3), (1, 1)), ?_, ?_⟩, ⟨((2, 1), (1, 1)), ?_⟩⟩
  · intro p
    simp only [prefers, Pareto, Total, sum]
    omega
  all_goals simp only [prefers, Pareto, Total, sum] <;> decide

/-- A Pareto improvement increases the minimum or, with the minimum fixed, the
maximum. The converse fails because leximin permits a cost to the better-off. -/
theorem pareto_leximin : Strict (prefers Pareto) (prefers Leximin) := by
  refine ⟨?_, ⟨((2, 2), (1, 4)), ?_, ?_⟩, ⟨((2, 1), (1, 1)), ?_⟩⟩
  · intro p
    simp only [prefers, Pareto, Leximin, Maximin, worst, best]
    omega
  all_goals simp only [prefers, Pareto, Leximin, Maximin, worst, best] <;> decide

/-- Leximin preserves all strict maximin comparisons and breaks some ties. -/
theorem maximin_leximin : Strict (prefers Maximin) (prefers Leximin) := by
  refine ⟨fun _ h => .inl h, ⟨((1, 3), (1, 2)), ?_, ?_⟩, ⟨((2, 2), (1, 3)), ?_⟩⟩
  all_goals simp only [prefers, Leximin, Maximin, worst, best] <;> decide

/-- An increase for the worst-off need not help both people. Conversely, raising
only the better-off person's welfare makes a Pareto improvement without raising the minimum. -/
theorem pareto_maximin_independent : Independent (prefers Pareto) (prefers Maximin) := by
  refine ⟨⟨⟨((1, 3), (1, 2)), ?_, ?_⟩, ⟨((2, 2), (1, 4)), ?_, ?_⟩⟩,
    ⟨((2, 3), (1, 2)), ?_, ?_⟩, ⟨((1, 1), (2, 2)), ?_, ?_⟩⟩
  all_goals simp only [prefers, Pareto, Maximin, worst] <;> decide

/-- With fixed total welfare, the minimum fixes the maximum, so the two rules agree. -/
theorem fixed_sum :
    Equivalent (fun p : {z : Pair // sum z.1 = sum z.2} => prefers Maximin p.val)
      (fun p => prefers Leximin p.val) := by
  intro p
  have h := p.property
  unfold sum at h
  simp only [prefers, Leximin, Maximin, worst, best]
  omega

/-- Leximin and total welfare give opposite strict verdicts on equality at four
versus an allocation with levels one and ten. -/
theorem leximin_total_reversal : Reversal Leximin Total := by
  refine ⟨(4, 4), (1, 10), ?_, ?_⟩ <;>
    simp only [Leximin, Maximin, worst, best, Total, sum] <;> decide

/-- At a fixed total, any higher minimum must be strictly preferred,
even when the identities of the two ranks change. -/
def PigouDalton (r : Preference Allocation) :=
  ∀ x y, sum x = sum y → worst y < worst x → r x y

/-- The rule never ranks one equal-total allocation strictly above another. -/
def SumIndifference (r : Preference Allocation) :=
  ∀ x y, sum x = sum y → ¬ r x y

/-- Leximin respects progressive transfers for two people. -/
theorem leximin_transfer : PigouDalton Leximin :=
  fun _ _ _ h => .inl h

/-- Total utilitarianism is indifferent about the distribution of a fixed sum. -/
theorem total_indifference : SumIndifference Total :=
  fun _ _ h ht => (Nat.ne_of_lt ht) h.symm

/-- The rules have incompatible requirements even if the only transfer considered
is from (0,2) to (1,1). Each principle has a concrete model. -/
theorem transfer_conflict : Conflict PigouDalton SumIndifference := by
  refine ⟨⟨Leximin, leximin_transfer⟩, ⟨Total, total_indifference⟩, ?_⟩
  rintro ⟨_, tr, eq⟩
  exact eq (1, 1) (0, 2) rfl (tr (1, 1) (0, 2) rfl (by unfold worst; decide))

/-! ## Additive priority on a bounded welfare scale -/

/-- Each score is strictly increasing on levels zero through n. -/
abbrev Scale (n : Nat) :=
  {f : Nat → Nat // ∀ i j, i < j → j ≤ n → f i < f j}

/-- Rank allocations by the sum of individually transformed welfare levels. -/
def Additive (f : Nat → Nat) (x y : Allocation) :=
  f y.1 + f y.2 < f x.1 + f x.2

/-- Discrete strict concavity on the admissible interval. -/
def Diminishing (n : Nat) (f : Nat → Nat) :=
  ∀ i j, i < j → j < n → f (j+1) - f j < f (i+1) - f i

/-- A one-unit transfer from j+1 to i preserves ranks when i is below j. -/
def UnitTransfers (n : Nat) (r : Preference Allocation) :=
  ∀ i j, i < j → j < n → r (i+1, j) (i, j+1)

/-- For increasing scores, strictly decreasing increments characterize the
additive rules that favor every rank-preserving one-unit transfer. -/
theorem diminishing_iff_transfers (n : Nat) :
    Equivalent (fun f : Scale n => Diminishing n f.val)
      (fun f => UnitTransfers n (Additive f.val)) := by
  intro f
  constructor <;> intro h i j hij hj
  all_goals
    have hi' := f.property i (i+1) (Nat.lt_succ_self _) (by omega)
    have hj' := f.property j (j+1) (Nat.lt_succ_self _) (by omega)
    have step := h i j hij hj
  · simp only [Additive]
    omega
  · simp only [Additive] at step
    omega

/-- Marginal values of the five steps are 5, 4, 3, 2 and 1. -/
def priority : Scale 5 :=
  ⟨fun x => min x 1 + min x 2 + min x 3 + min x 4 + min x 5, by
    intro i j hij hj
    dsimp only
    omega⟩

/-- A concrete increasing transformation satisfies every transfer test on this scale. -/
theorem priority_transfers : UnitTransfers 5 (Additive priority.val) := by
  apply (diminishing_iff_transfers 5 priority).mp
  intro i j hij hj
  simp only [priority]
  omega

/-- Allocations in which each welfare level is at most five. -/
abbrev Bounded := {x : Allocation // x.1 ≤ 5 ∧ x.2 ≤ 5}

/-- On the bounded domain, priority favors (2,2) over (0,5), reversing the total. -/
theorem priority_total_reversal :
    Reversal (fun x y : Bounded => Additive priority.val x.val y.val)
      (fun x y => Total x.val y.val) := by
  refine ⟨⟨(2, 2), by decide⟩, ⟨(0, 5), by decide⟩, ?_, ?_⟩ <;>
    simp only [Additive, Total, sum, priority] <;> decide

/-- Priority favors (1,5) over (2,2), reversing leximin on the same scale. -/
theorem priority_leximin_reversal :
    Reversal (fun x y : Bounded => Additive priority.val x.val y.val)
      (fun x y => Leximin x.val y.val) := by
  refine ⟨⟨(1, 5), by decide⟩, ⟨(2, 2), by decide⟩, ?_, ?_⟩ <;>
    simp only [Additive, Leximin, Maximin, worst, best, priority] <;> decide

end PhilLib.Distribution
