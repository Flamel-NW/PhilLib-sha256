import PhilLib.Ethics.Dilemmas

/-! # Factual detachment in a ranked contrary-to-duty model -/

namespace PhilLib.Deontic
open Counterfactual Comparison
variable {W : Type}

/-- The global optima at the current index. -/
def Best (r : W → W → Nat) (w v : W) := closest r w (fun _ => True) v

/-- Can one detach an unconditional obligation from any true condition?
The quantification is over all possible consequents. -/
def DetachAt (r : W → W → Nat) (w : W) (p : Intension W) :=
  ∀ q, p w → Would (closest r) p q w → Box (Best r) q w

/-- Factual detachment for a true condition is safe exactly when it holds
throughout the globally optimal alternatives. -/
theorem detach_iff (r : W → W → Nat) (w : W) :
    Equivalent (DetachAt r w) (fun p => p w → Box (Best r) p w) := by
  intro p
  constructor
  · exact fun h a => h p a (fun _ b => b.1)
  · intro h q a b v best
    exact b v ⟨h a v best, fun x _ => best.2 x trivial⟩

/-- Detaching under every true condition requires that the current point
be the only global optimum. Singleton conditions suffice for necessity. -/
theorem unrestricted_iff (w : W) :
    Equivalent (fun r => ∀ p, DetachAt r w p)
      (fun r => ∀ v, Best r w v → v = w) := by
  intro r
  constructor
  · exact fun h => (detach_iff r w (· = w)).mp (h _) rfl
  · exact fun h p => (detach_iff r w p).mpr fun a v hv => (h v hv).symm ▸ a

/-- Among global optima one goes, so the conditional duty to tell applies.
The actual failure to go does not move the reparative duty to those optima. -/
theorem dyadic_tell (r : W → W → Nat) (g t : Intension W) (w : W)
    (h : Dyadic r g t w) : Box (Best r) t w ∧ ¬ DetachAt r w (fun x => ¬ g x) := by
  constructor
  · exact fun v a => h.2.1 v ⟨h.1 v a, fun x _ => a.2 x trivial⟩
  · intro detach
    obtain ⟨v, a⟩ := closest_nonempty r w (fun _ => True) ⟨w,trivial⟩
    exact (detach_iff r w _).mp detach h.2.2.2 v a (h.1 v a)

/-- Both readings use exactly the same data and global optima. The
dyadic reading has a model in which the monadic formulation fails. -/
theorem scope_separation :
    Separates (fun r => Dyadic r Chisholm.go Chisholm.tell (false,false))
      (fun r => Monadic (Best r) Chisholm.go Chisholm.tell (false,false)) :=
  ⟨Chisholm.rank, Chisholm.dyadic_consistent, monadic_inconsistent
    (fun w => closest_nonempty _ w _ ⟨w,trivial⟩) _ _ _⟩

/-- Keeping the actual violation, the dyadic duties conflict with unrestricted
detachment for that violation. Making all optima satisfy the violation supplies a
model for detachment alone. -/
theorem reparation_conflict :
    Conflict (fun r => Dyadic r Chisholm.go Chisholm.tell (false,false))
      (fun r => DetachAt r (false,false) (fun x => ¬ Chisholm.go x)) := by
  let r : Chisholm.World → Chisholm.World → Nat := fun _ x => if x.1 then 1 else 0
  refine ⟨⟨_,Chisholm.dyadic_consistent⟩, ⟨r,(detach_iff r _ _).mpr ?_⟩,
    fun ⟨_,h,a⟩ => (dyadic_tell _ _ _ _ h).2 a⟩
  intro _ v b e
  have le := b.2 (false,false) trivial
  change v.1 = true at e
  simp [r,e] at le

end PhilLib.Deontic
