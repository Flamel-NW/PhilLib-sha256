import PhilLib.Logic.Comparison

/-! # Character, reliable conduct and the evidence of observed cases -/

namespace PhilLib.Character

open Comparison

variable {C : Type}

/-- Responses in a chosen range of circumstances. -/
structure Profile (C : Type) where
  right : C → Prop
  understands : C → Prop
  forItsSake : C → Prop

/-- Outward conformity in the sample. -/
def Conforms (seen : C → Prop) (p : Profile C) := ∀ c, seen c → p.right c

/-- A well-motivated performance in a particular circumstance. -/
def ActsWell (p : Profile C) (c : C) := p.right c ∧ p.understands c ∧ p.forItsSake c

/-- A disposition extending to all represented circumstances. -/
def Disposed (p : Profile C) := ∀ c, ActsWell p c

/-- Complete behavioral reliability cannot distinguish the conscientious
agent from a uniformly successful opportunist. -/
theorem motive_strict (c : C) :
    Strict (Disposed (C := C)) (Conforms (fun _ => True)) :=
  ⟨fun _ h i _ => (h i).1,
   ⟨⟨fun _ => True,fun _ => True,fun _ => False⟩,fun _ _ => trivial,fun h => (h c).2.2⟩,
   ⟨⟨fun _ => True,fun _ => True,fun _ => True⟩,fun _ => ⟨trivial,trivial,trivial⟩⟩⟩

/-- Exact identification of disposition by even richly observed episodes
requires coverage, absent constraints on responses at unobserved cases. -/
theorem coverage :
    Equivalent (fun seen : C → Prop =>
      ∀ p : Profile C, (∀ c, seen c → ActsWell p c) → Disposed p)
      (fun seen => ∀ c, seen c) := by
  intro seen
  exact ⟨fun h c => (h ⟨fun _ => True,fun _ => True,seen⟩
    (fun _ h => ⟨trivial,trivial,h⟩) c).2.2, fun h _ k c => k c (h c)⟩

/-- A good episode at one date and outward reliability can come apart. -/
theorem episode_independent :
    Independent (fun p : Profile Bool => ActsWell p true) (Conforms (fun _ => True)) := by
  let exemplar (r m : Prop) : Profile Bool :=
    ⟨fun c => c = true ∨ r, fun _ => True, fun _ => m⟩
  have fails (m) : ¬ Conforms (fun _ => True) (exemplar False m) :=
    fun h => (h false trivial).elim (by decide) id
  have good (r) : ActsWell (exemplar r True) true := ⟨.inl rfl,trivial,trivial⟩
  exact ⟨⟨⟨exemplar False True,good _,fails _⟩,
    ⟨exemplar True False,fun _ _ => .inr trivial,fun h => h.2.2⟩⟩,
    ⟨exemplar True True,good _,fun _ _ => .inr trivial⟩,
    ⟨exemplar False False,fun h => h.2.2,fails _⟩⟩

end PhilLib.Character
