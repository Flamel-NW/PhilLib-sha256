import PhilLib.Ethics.Complaints

/-!
# Rescue, ties, and the limits of a minimax reconstruction

Two mutually exclusive rescue plans save disjoint teams. Each person
left behind has the same unit complaint. The comparison first holds
complaint strength fixed, then asks whether numbers can break a tie.
-/

namespace PhilLib.Complaints
open Comparison

/-- The numbers on the two sides are positive. A member is identified
by a side and an index there. -/
structure Rescue where
  size : Bool → Nat
  occupied : ∀ b, 0 < size b

/-- Distinct persons on the two sides. -/
abbrev Rescue.Person (r : Rescue) := (b : Bool) × Fin (r.size b)

/-- Losing a rescue opportunity generates the same complaint on either side. -/
def loss (r : Rescue) (b : Bool) (i : r.Person) : Nat := if i.1 = b then 0 else 1

/-- Among plans passing the strongest-complaint test, choose a largest rescue. -/
def Count (r : Rescue) (b : Bool) := Accept (loss r) b ∧
  ∀ a, Accept (loss r) a → r.size a ≤ r.size b

/-- A member of the other side has a maximal complaint against either plan. -/
theorem equal_peak (r : Rescue) (b : Bool) : Accept (loss r) b := by
  apply (matched _ _).mpr
  intro a i
  refine ⟨⟨!a,0,r.occupied _⟩,?_⟩
  cases a <;> simp [loss] <;> split <;> decide

/-- Under equal claims, the refined test coincides with saving a largest group. -/
theorem count_iff (r : Rescue) :
    Equivalent (Count r) (fun b => ∀ a, r.size a ≤ r.size b) :=
  fun b => ⟨fun h a => h.2 a (equal_peak r a), fun h => ⟨equal_peak r b,fun a _ => h a⟩⟩

/-- The two permission sets agree exactly when the groups have the same size. -/
theorem numbers_iff :
    Equivalent (fun r => Equivalent (Count r) (Accept (loss r)))
      (fun r => r.size true = r.size false) := by
  intro r
  constructor
  · intro h
    have k (a b) := (count_iff r b).mp ((h b).mpr (equal_peak r b)) a
    exact Nat.le_antisymm (k _ _) (k _ _)
  · intro e b
    exact ⟨And.left, fun _ => (count_iff r b).mpr (by
      intro a; cases a <;> cases b <;> simp [e])⟩

/-- A rescue of two versus one separates the numerical refinement from pure minimax. -/
def crossing : Rescue := ⟨fun b => if b then 2 else 1,by intro b; cases b <;> decide⟩

/-- The smaller rescue is permissible by pure minimax and excluded by the refinement. -/
theorem rescue_strict : Strict (Count crossing) (Accept (loss crossing)) :=
  ⟨fun _ => And.left, ⟨false,equal_peak _ _,fun h => (by decide : ¬ 2 ≤ 1)
    ((count_iff _ _).mp h true)⟩, true, (count_iff _ _).mpr (by intro a; cases a <;> decide)⟩

/-- Counting strictly narrows permission precisely for unequal group sizes in the rescue model. -/
theorem rescue_strict_iff (r : Rescue) : Strict (Count r) (Accept (loss r)) ↔ r.size true ≠ r.size false := by
  constructor
  · intro h e
    obtain ⟨b,k,n⟩ := h.converseFails
    exact n (((numbers_iff r).mpr e b).mpr k)
  · intro n
    have pick (x : Bool) (k : r.size (!x) < r.size x) : Strict (Count r) (Accept (loss r)) := by
      refine ⟨fun _ => And.left,⟨!x,equal_peak _ _,fun h =>
        Nat.not_le_of_lt k ((count_iff r _).mp h x)⟩,x,(count_iff r _).mpr ?_⟩
      intro a
      cases a <;> cases x <;> simp at * <;> omega
    rcases Nat.lt_or_gt_of_ne n with a|b
    · exact pick false a
    · exact pick true b

end PhilLib.Complaints
