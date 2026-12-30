import PhilLib.Action.Intention

/-!
# Prior commitment and alternative completions of a partial plan

Descriptions here denote contemplated steps. There is no presupposition
of successful performance. Every admitted completion keeps the ends and
selected means of the present plan. An agent can revise a plan in other
ways, which this persistence assumption deliberately sets aside.
-/
namespace PhilLib.Intention
open Comparison
variable {D I : Type}

/-- An inhabited menu of possible elaborations of a prior plan. -/
structure Prospect (D I : Type) where
  prior : Plan D
  finish : I → Plan D
  live : Nonempty I
  goals : ∀ i, Implies prior.aim (finish i).aim
  choices : ∀ i x y, prior.meansTo x y → (finish i).meansTo x y

/-- A step occurs in every admitted completion. -/
def Required (p : Prospect D I) (d : D) := ∀ i, Intended (p.finish i) d

/-- A step occurs in some admitted completion. -/
def OpenStep (p : Prospect D I) (d : D) := ∃ i, Intended (p.finish i) d

/-- Committed means persist by induction on adoption, with no assumption
about the agent's foresight of the remaining choices. -/
theorem keeps (p : Prospect D I) : Implies (Intended p.prior) (Required p) :=
  fun d h i => Intended.map p.prior (p.finish i) id (p.goals i) (p.choices i) d h

/-- The prior plan coincides with the common core just when each
uncommitted step is omitted by at least one admitted completion. -/
theorem commitment_iff :
    Equivalent (fun p : Prospect D I => Equivalent (Intended p.prior) (Required p))
      (fun p => ∀ d, ¬ Intended p.prior d → ∃ i, ¬ Intended (p.finish i) d) := by
  intro p
  constructor
  · intro e d h
    exact Classical.byContradiction fun n => h ((e d).mpr (fun i =>
      Classical.byContradiction fun k => n ⟨i,k⟩))
  · exact fun h d => ⟨keeps p _,fun a => Classical.byContradiction fun n =>
      let ⟨i,k⟩ := h d n
      k (a i)⟩

/-- An option is no longer open to variation precisely when every
completion agrees on it. -/
theorem settled_iff :
    Equivalent (fun p : Prospect D I => Equivalent (Required p) (OpenStep p))
      (fun p => ∀ i j, Equivalent (Intended (p.finish i)) (Intended (p.finish j))) := by
  intro p
  constructor
  · intro e i j d
    exact ⟨fun h => (e d).mpr ⟨i,h⟩ j,fun h => (e d).mpr ⟨j,h⟩ i⟩
  · obtain ⟨i⟩ := p.live
    exact fun h d => ⟨fun a => ⟨i,a i⟩,fun ⟨j,b⟩ k => (h j k d).mp b⟩

/-- A trip requires a ticket and a choice of two trains. -/
inductive Journey where
  | arrive
  | ticket
  | train (early : Bool)
  deriving DecidableEq

open Journey

/-- Prior adoption of a destination leaves both selection of a service
and adoption of the necessary purchase to later deliberation. -/
def trip : Prospect Journey Bool :=
  ⟨⟨(· = arrive),fun _ _ => False,fun _ => True⟩,
    fun i => ⟨(· = arrive), fun d e => (d = ticket ∨ d = train i) ∧ e = arrive,
      fun _ => True⟩,⟨true⟩,fun _ _ => id,fun _ _ _ h => h.elim⟩

/-- Every completion contains exactly its own train choice. -/
theorem train_iff (i : Bool) :
    Equivalent (fun j => Intended (trip.finish i) (train j)) (· = i) := by
  intro j
  constructor
  · intro h
    cases h with
    | goal _ e => cases e
    | means m _ =>
      rcases m.1 with a|a
      · cases a
      · cases a
        rfl
  · rintro rfl
    exact .means (e := arrive) ⟨.inr rfl,rfl⟩ (.goal _ rfl)

/-- The ticket is unavoidable but has not yet been adopted. -/
theorem ticket_strict : Strict (Intended trip.prior) (Required trip) := by
  refine ⟨keeps _,⟨ticket,fun i => .means (e := arrive) ⟨.inl rfl,rfl⟩ (.goal _ rfl),?_⟩,
    arrive,.goal _ rfl⟩
  intro h
  cases h with
  | goal _ a => cases a
  | means m _ => exact m.elim

/-- Taking the early train is a possible choice without being required. -/
theorem train_strict : Strict (Required trip) (OpenStep trip) :=
  ⟨fun _ h => ⟨true,h true⟩,⟨train true,⟨true,(train_iff _ _).mpr rfl⟩,
    fun h => Bool.false_ne_true ((train_iff false true).mp (h false)).symm⟩,
    arrive,fun _ => .goal _ rfl⟩

end PhilLib.Intention
