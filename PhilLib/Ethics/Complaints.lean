import PhilLib.Ethics.Consequences

/-! # Individual rejection, aggregation and tie cases -/

namespace PhilLib.Complaints

open Comparison

variable {A I : Type}

/-- A person objects more strongly than anyone could to an alternative. -/
def Reject (c : A → I → Nat) (a : A) :=
  ∃ b i, ∀ j, c b j < c a i

/-- No individual objection defeats the proposal. -/
def Accept (c : A → I → Nat) (a : A) := ¬ Reject c a

/-- Every objection can be matched by an objection against the rival. -/
theorem matched (c : A → I → Nat) :
    Equivalent (Accept c) (fun a => ∀ b i, ∃ j, c a i ≤ c b j) := by
  classical
  simp [Equivalent, Accept, Reject]

/-- If each proposal has a strongest objection, the individual test
minimizes its strength, independently of population size. -/
theorem minimax (c : A → I → Nat) (top : A → I)
    (peak : ∀ a i, c a i ≤ c a (top a)) :
    Equivalent (Accept c) (fun a => ∀ b, c a (top a) ≤ c b (top b)) := by
  apply (matched c).trans
  intro a
  constructor
  · intro h b
    obtain ⟨j,hj⟩ := h b (top a)
    exact Nat.le_trans hj (peak b j)
  · exact fun h b i => ⟨top b, Nat.le_trans (peak a i) (h b)⟩

/-- Two persons' complaints, lower is better. -/
abbrev Pair := Nat × Nat

/-- Minimize the sum of two burdens. -/
def SumBetter (a b : Pair) := a.1 + a.2 < b.1 + b.2

/-- Minimize the greater individual burden. -/
def MaxBetter (a b : Pair) := max a.1 a.2 < max b.1 b.2

/-- A burden of five on one person versus three each. -/
theorem reversal : Reversal SumBetter MaxBetter :=
  ⟨(5,0),(3,3),by unfold SumBetter; decide,by unfold MaxBetter; decide⟩

/-- Improving both people's situations strictly improves the worst complaint. -/
theorem unanimity :
    Strict (fun p : Pair × Pair => p.1.1 < p.2.1 ∧ p.1.2 < p.2.2)
      (fun p => MaxBetter p.1 p.2) := by
  refine ⟨?_,⟨((1,1),(2,0)), by unfold MaxBetter; decide, by decide⟩,
    ⟨((0,0),(1,1)), by decide⟩⟩
  rintro ⟨⟨a,b⟩,⟨c,d⟩⟩ h
  simp only [MaxBetter] at *
  omega

/-- One strictly smaller burden with no increase can leave minimax tied. -/
theorem tie :
    Separates (fun p : Pair × Pair => p.1.1 = p.2.1 ∧ p.1.2 < p.2.2 ∧ SumBetter p.1 p.2)
      (fun p => MaxBetter p.1 p.2) :=
  ⟨((4,1),(4,2)),by unfold SumBetter; decide,by unfold MaxBetter; decide⟩

/-- Compare complaints to a welfare scale with a fixed per-person reference.
The bound ensures that natural subtraction represents exact differences. -/
def welfare (c : A → Bool → Nat) (bound : Nat) (a : A) :=
  (bound - c a true) + (bound - c a false)

/-- Minimizing total complaints and maximizing welfare agree when each
complaint is assessed as a loss from the same reference. -/
theorem utility_iff (c : A → Bool → Nat) (bound : Nat) (le : ∀ a i, c a i ≤ bound) :
    Equivalent (Consequences.Best (welfare c bound))
      (fun a => ∀ b, c a true + c a false ≤ c b true + c b false) := by
  intro a
  apply forall_congr'
  intro b
  unfold welfare
  have := le a true
  have := le a false
  have := le b true
  have := le b false
  omega

/-- The same two principles and two persons as in the ranking reversal. -/
def burden (concentrate person : Bool) :=
  if concentrate then (if person then 5 else 0) else 3

/-- The individual rejection test licenses only the distributed burden. -/
theorem distributed_iff :
    Equivalent (Accept burden) (fun a => a = false) := by
  have top (a i) : burden a i ≤ burden a true := by cases a <;> cases i <;> decide
  apply (minimax burden (fun _ => true) top).trans
  intro a
  constructor
  · intro h
    have := h false
    cases a <;> simp_all [burden]
  · rintro rfl b
    cases b <;> decide

/-- The two decision rules give disjoint permissions on a common menu
even with interpersonal comparability of all burdens. -/
theorem utility_conflict :
    Conflict (Accept burden) (Consequences.Best (welfare burden 5)) := by
  refine ⟨⟨false,(distributed_iff _).mpr rfl⟩, ⟨true,?_⟩,?_⟩
  · intro b
    cases b <;> decide
  · rintro ⟨a,h,k⟩
    have e := (distributed_iff a).mp h
    subst a
    exact absurd (k true) (by decide)

end PhilLib.Complaints
