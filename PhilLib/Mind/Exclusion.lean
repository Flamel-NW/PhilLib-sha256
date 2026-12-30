import PhilLib.Mind.Roles

/-!
# Exclusion and the grain of a cause

The first model asks which sufficient causes a single physical effect has.
The second compares property identity across a family of effects.
-/

namespace PhilLib.Exclusion

open Comparison
variable {K S : Type}

/-- Classifications of sufficient causes of one physical effect. A cause
can fall under more than one classification. -/
structure Episode (K : Type) where
  sufficient : K → Prop
  mental : K → Prop
  physical : K → Prop

/-- A physical sufficient cause for the effect. -/
def Closed (e : Episode K) := ∃ k, e.sufficient k ∧ e.physical k

/-- Some mental item is itself sufficient for the effect. -/
def Efficacious (e : Episode K) := ∃ k, e.sufficient k ∧ e.mental k

/-- Some sufficient mental cause is nonphysical. -/
def Distinct (e : Episode K) :=
  ∃ k, e.sufficient k ∧ e.mental k ∧ ¬ e.physical k

/-- No two distinct sufficient causes are allowed at this grain. -/
def Exclusive (e : Episode K) :=
  ∀ k l, e.sufficient k → e.sufficient l → k = l

/-- Closure and exclusion force every sufficient cause to be physical. -/
theorem sufficient_physical :
    Implies (fun e : Episode K => Closed e ∧ Exclusive e)
      (fun e => ∀ k, e.sufficient k → e.physical k) := by
  rintro e ⟨⟨l,h,p⟩,x⟩ k g
  exact (x l k h g) ▸ p

/-- Excluding a distinct sufficient mental cause is precisely
the requirement that every sufficient mental cause be physical. -/
theorem distinction_iff :
    Equivalent (fun e : Episode K => ¬ Distinct e)
      (fun e => ∀ k, e.sufficient k → e.mental k → e.physical k) := by
  classical
  simp [Equivalent, Distinct]

/-- Closure, exclusion and a distinct mental sufficient cause are jointly
inconsistent. Removing any one of the three permits an episode. -/
theorem exclusion_trilemma : Trilemma (Closed (K := Bool)) Exclusive Distinct := by
  refine ⟨⟨⟨fun k => k = true, fun _ => True, fun _ => True⟩, ⟨true, rfl, trivial⟩,
      fun _ _ h g => Eq.trans h (Eq.symm g)⟩,
    ⟨⟨fun _ => True, fun _ => True, fun k => k = true⟩, ⟨true, trivial, rfl⟩,
      false, trivial, trivial, Bool.false_ne_true⟩,
    ⟨⟨fun k => k = false, fun _ => True, fun _ => False⟩,
      fun _ _ h g => Eq.trans h (Eq.symm g), false, rfl, trivial, id⟩, ?_⟩
  rintro e c x ⟨k,h,_,n⟩
  exact n (sufficient_physical e ⟨c,x⟩ k h)

/-- Counting the same sufficient cause under both descriptions preserves
efficacy even with physical closure and exclusion. -/
theorem efficacy_compatible :
    Compatible (fun e : Episode Bool => Closed e ∧ Exclusive e) Efficacious :=
  ⟨⟨fun k => k = true, fun _ => True, fun _ => True⟩,
    ⟨⟨true, rfl, trivial⟩, fun _ _ h g => Eq.trans h (Eq.symm g)⟩,
    true, rfl, trivial⟩

/-- One physical sufficient cause is selected in each case. -/
structure Family (S K : Type) where
  event : S → Episode K
  cause : S → K
  selected : ∀ s, (event s).sufficient (cause s) ∧ (event s).physical (cause s)

/-- For each case, the same proposed mental kind is sufficient throughout
the entire family. -/
def Uniform (m : Family S K) :=
  ∃ k, ∀ s, (m.event s).mental k ∧ (m.event s).sufficient k

/-- If every effect has a unique sufficient cause, two different physical
realizers preclude a single common sufficient kind at that same grain. -/
theorem uniform_realizer :
    Implies (fun m : Family S K => Uniform m ∧ ∀ s, Exclusive (m.event s))
      (fun m => ∀ s t, m.cause s = m.cause t) := by
  rintro m ⟨⟨k,h⟩,x⟩ s t
  exact (x s _ k (m.selected s).1 (h s).2).trans (x t k _ (h t).2 (m.selected t).1)

/-- Each implementation of one abstract role produces the same output
by its own physical state. Sufficiency is indexed by that state. -/
def substrates : Family Bool (Bool × Bool) where
  event s := ⟨fun k => k = (true,s), fun k => Machine.latch.role k = true, fun _ => True⟩
  cause s := (true, s)
  selected _ := ⟨rfl, trivial⟩

/-- The episode-by-episode claim is strictly weaker than the uniform one.
The latch implementations each have a single efficacious state. -/
theorem uniform_strict :
    Strict (Uniform (S := Bool) (K := Bool × Bool))
      (fun m => ∀ s, Efficacious (m.event s)) := by
  refine ⟨fun _ ⟨k,h⟩ s => ⟨k, (h s).2, (h s).1⟩,
    ⟨substrates, fun s => ⟨(true,s), rfl, rfl⟩, ?_⟩,
    ⟨fun _ => substrates.event true, fun _ => (true,true), fun _ => ⟨rfl, trivial⟩⟩,
    (true,true), fun _ => ⟨rfl,rfl⟩⟩
  intro h
  have e := uniform_realizer substrates
    ⟨h, fun _ _ _ a b => Eq.trans a (Eq.symm b)⟩ true false
  exact (Ne.symm Bool.false_ne_true) (congrArg Prod.snd e)

end PhilLib.Exclusion
