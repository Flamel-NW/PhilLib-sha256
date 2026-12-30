import PhilLib.Metaphysics.Atomism

/-!
# Supplemented atomless parthood

Finite binary addresses stand for regions. Extending an address selects
a subregion. Siblings are disjoint, and their parent is their fusion.
No claim of unrestricted composition is needed.
-/

namespace PhilLib.Mereology.BinaryParts
open Comparison

/-- Addresses of regions, including the empty address for the whole. -/
abbrev Address := List Bool

/-- Longer addresses denote finer regions. -/
def part (x y : Address) := y.IsPrefix x

/-- Parthood reverses the prefix order. -/
theorem order : Parthood part :=
  ⟨List.prefix_refl, fun _ _ _ h k => List.IsPrefix.trans k h,
    fun _ _ h k => List.IsPrefix.eq_of_length_le k (List.IsPrefix.length_le h)⟩

/-- A shared descendant exists exactly when the regions are comparable. -/
theorem overlap_iff (x y : Address) :
    Overlap part x y ↔ part x y ∨ part y x := by
  constructor
  · rintro ⟨z,h,k⟩
    exact List.prefix_or_prefix_of_prefix k h
  · rintro (h | h)
    · exact ⟨x,order.refl _,h⟩
    · exact ⟨y,h,order.refl _⟩

/-- Either first refinement is a proper part. -/
theorem child (x : Address) (b : Bool) : Proper part (x ++ [b]) x := by
  refine ⟨List.prefix_append _ _,fun h => ?_⟩
  simpa using congrArg List.length h

/-- No represented region is atomic. -/
theorem atomless : Atomless part := fun x => ⟨_,child x false⟩

/-- Distinct refinements at the first differing bit have no common part. -/
theorem separated (x t : Address) (b : Bool) :
    ¬ Overlap part (x ++ [!b]) (x ++ b :: t) := by
  rw [overlap_iff]
  simp [part]

/-- If the excluded region lies inside the first, take its opposite branch.
Disjoint regions already supply their own supplements. -/
theorem supplemented : StrongSupplementation part := by
  intro x y h
  by_cases k : part y x
  · obtain ⟨t,rfl⟩ := k
    cases t with
    | nil => exact (h (by simpa using order.refl x)).elim
    | cons b t => exact ⟨_,(child x (!b)).1,separated x t b⟩
  · exact ⟨x,order.refl _,fun a => ((overlap_iff x y).mp a).elim h k⟩

/-- Both immediate subregions together account for all overlaps with the parent. -/
theorem split (x : Address) : Fusion part (fun y => ∃ b, y = x ++ [b]) x := by
  intro z
  constructor
  · intro h
    obtain ⟨w,a,⟨t,rfl⟩⟩ := h
    cases t with
    | nil =>
      have k : part x z := by simpa using a
      exact ⟨_,⟨false,rfl⟩,_,order.trans _ _ _ (child x false).1 k,order.refl _⟩
    | cons b t =>
      refine ⟨_,⟨b,rfl⟩,_,a,?_⟩
      exact ⟨t,by simp⟩
  · rintro ⟨_,⟨b,rfl⟩,w,h,k⟩
    exact ⟨w,h,order.trans _ _ _ k (child x b).1⟩

/-- Order and strong supplementation on one shared nonempty carrier. -/
abbrev Supplemented := {r : Relation Address // Parthood r ∧ StrongSupplementation r}

/-- The conflict persists under strong supplementation, without an empty
domain and without a universal null part. -/
theorem supplemented_conflict :
    Conflict (fun r : Supplemented => Atomic r.val) (fun r => Atomless r.val) := by
  obtain ⟨a,s,w⟩ := discrete Address
  refine ⟨⟨⟨Eq,a,s⟩,atomic_of_wellFounded _ a w⟩,⟨⟨part,order,supplemented⟩,atomless⟩,?_⟩
  rintro ⟨r,h,k⟩
  obtain ⟨x,_,hx⟩ := h []
  obtain ⟨y,hy,n⟩ := k x
  exact n (hx y hy)

end PhilLib.Mereology.BinaryParts
