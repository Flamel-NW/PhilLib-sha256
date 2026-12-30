import PhilLib.Mind.Roles
import PhilLib.Mind.Global

/-!
# World-dependent mental labels

A fixed label function on complete physical profiles builds strong
supervenience in at the outset. Here each world has its own assignment.
The issue is whether the assignments agree on their overlapping ranges.
-/

namespace PhilLib.Supervenience
open Comparison
variable {W I P M : Type}

/-- The observations available at a given world. -/
def Occurs (p : W → I → P) (w : W) (a : P) := ∃ i, p w i = a

/-- Apply the labeling prevailing in each world to that world's observations. -/
def classify (p : W → I → P) (f : W → P → M) (w : W) (i : I) := f w (p w i)

/-- Local labeling guarantees the within-world comparison. -/
theorem classify_weak (p : W → I → P) (f : W → P → M) : Weak p (classify p f) :=
  fun w _ _ h => congrArg (f w) h

/-- The labels need only agree at profiles jointly represented in both worlds. -/
def AgreeWhereShared (p : W → I → P) (f : W → P → M) :=
  ∀ w v a, Occurs p w a → Occurs p v a → f w a = f v a

/-- The missing condition for strong supervenience is agreement across the
overlap. Labels on unrepresented profiles cannot matter. -/
theorem match_iff (p : W → I → P) :
    Equivalent (fun f : W → P → M => Strong p (classify p f)) (AgreeWhereShared p) := by
  intro f
  constructor
  · rintro h w v a ⟨i,rfl⟩ ⟨j,e⟩
    have k : f w (p w i) = f v (p v j) := h (w,i) (v,j) e.symm
    exact k.trans (congrArg (f v) e)
  · rintro h ⟨w,i⟩ ⟨v,j⟩ e
    change p w i = p v j at e
    exact (h w v (p w i) ⟨i,rfl⟩ ⟨j,e.symm⟩).trans (congrArg (f v) e)

/-- Within-world determination forces cross-world determination for every
Boolean verdict exactly when no two worlds share an observed profile. -/
theorem collapse_iff :
    Equivalent (fun p : W → I → P => Implies (Weak (M := Bool) p) (Strong p))
      (fun p => ∀ w v i j, p w i = p v j → w = v) := by
  classical
  intro p
  constructor
  · intro h w v i j e
    let b : W → I → Bool := fun u _ => decide (w = u)
    have k : b w i = b v j := h b (fun _ _ _ _ => rfl) (w,i) (v,j) e
    simpa [b] using k.symm
  · exact fun g _ h => strong_of_weak h g

/-- Separation is possible even when the same machine implements each
role and each world labels every role consistently within that world. -/
theorem variable_labels :
    Strict (fun f : Bool → Bool → Bool =>
      Strong (fun _ => Machine.latch.role) (classify (fun _ => Machine.latch.role) f))
      (fun f => ∀ w, Machine.Functional Machine.latch
        (classify (fun _ => Machine.latch.role) f w)) := by
  refine ⟨fun f _ w => classify_weak (fun _ => Machine.latch.role) f w,
    ⟨fun w r => w ^^ r,fun w _ _ e => congrArg (fun b => w ^^ b) e,?_⟩,
    fun _ => id,fun _ _ e => e⟩
  intro h
  exact Bool.false_ne_true (h (false,false,false) (true,false,true) rfl)

/-- A sharp strict comparison on a common bare physical profile. -/
theorem strong_strict :
    Strict (Strong (M := Bool) (fun _ : Bool => @Prod.fst Bool Bool))
      (Weak (fun _ : Bool => @Prod.fst Bool Bool)) := by
  refine ⟨fun _ => weak_of_strong,⟨fun w i => w ^^ i.1,?_,?_⟩,fun _ => Prod.fst,fun _ _ e => e⟩
  · exact fun w _ _ h => congrArg (fun b => w ^^ b) h
  · exact fun h => Bool.false_ne_true (h (false,false,false) (true,false,true) rfl)

end PhilLib.Supervenience
