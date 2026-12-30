import PhilLib.Ethics.Distribution

/-!
# Equalizing transfers and changes of rank

For two people an anonymous rise of the minimum at fixed total allows
the poorer person to become the richer one. A transfer without rank
reversal imposes a weaker condition on the social comparison.
-/
namespace PhilLib.Distribution
open Comparison SocialChoice

/-- The names of the lower and upper ranks can be kept fixed.
Ties at either endpoint allow either compatible ordering. -/
def Aligned (x y : Allocation) :=
  (x.1 ≤ x.2 ∧ y.1 ≤ y.2) ∨ (x.2 ≤ x.1 ∧ y.2 ≤ y.1)

/-- Require strict improvement only for equalizing transfers that do not
reverse relative positions. -/
def NoCrossing (r : Preference Allocation) :=
  ∀ x y, sum x = sum y → worst y < worst x → Aligned x y → r x y

/-- Invariance under exchanging the names in the proposed allocation. -/
def AnonymousProposal (r : Preference Allocation) :=
  ∀ x y, r x.swap y ↔ r x y

/-- On this domain every crossing comparison can be aligned by a swap. -/
theorem aligned_or_swap (x y : Allocation) : Aligned x y ∨ Aligned x.swap y := by
  simp only [Aligned,Prod.fst_swap,Prod.snd_swap]
  omega

/-- Independent anonymity on the proposed pair suffices for equivalence.
Simultaneously relabeling both outcomes would not realign them. -/
theorem anonymous_transfer :
    Equivalent (fun r : {r : Preference Allocation // AnonymousProposal r} => NoCrossing r.val)
      (fun r => PigouDalton r.val) := by
  intro r
  constructor
  · intro h x y s w
    rcases aligned_or_swap x y with a|a
    · exact h x y s w a
    apply (r.property x y).mp
    apply h _ _ _ _ a
    · simpa [sum,Nat.add_comm] using s
    · simpa [worst,Nat.min_comm] using w
  · exact fun h x y s w _ => h x y s w

/-- The two readings differ when named positions matter. Both are
compatible with a strict preference on some equal-total pairs. -/
theorem crossing_strict : Strict PigouDalton NoCrossing := by
  refine ⟨fun _ h x y s w _ => h x y s w, ?_,Leximin,leximin_transfer⟩
  let r : Preference Allocation := fun x y => Maximin x y ∧ Aligned x y
  refine ⟨r,fun _ _ _ w a => ⟨w,a⟩,fun h => ?_⟩
  have a := (h (3,1) (0,4) rfl (by decide)).2
  simp [Aligned] at a

/-- The dispute about crossing cannot remove the conflict with strict
indifference to fixed-total redistribution. A move to equality suffices. -/
theorem transfer_conflict_without_crossing : Conflict NoCrossing SumIndifference := by
  refine ⟨⟨_,crossing_strict.forward _ leximin_transfer⟩,⟨_,total_indifference⟩,?_⟩
  rintro ⟨r,h,k⟩
  exact k (1,1) (0,2) rfl (h _ _ rfl (by decide) (.inl ⟨by decide,by decide⟩))

end PhilLib.Distribution
