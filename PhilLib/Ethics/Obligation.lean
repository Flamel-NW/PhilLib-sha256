import PhilLib.Logic.Frames
import PhilLib.Logic.Counterfactual

/-!
# Chisholm's contrary-to-duty paradox

The monadic reading quantifies over ideal worlds. The dyadic reading selects the best worlds
for each condition separately. The satisfiability claims concern only the four statements below.
-/

namespace PhilLib.Deontic

open Counterfactual

variable {W : Type}

/-- One ought to go. It ought to be the case that if one goes, one tells.
If one stays home, one ought to remain silent. In fact one stays home. -/
def Monadic (R : Relation W) (go tell : Intension W) (w : W) : Prop :=
  Box R go w ∧ Box R (fun v => go v → tell v) w ∧
  (¬ go w → Box R (fun v => ¬ tell v) w) ∧ ¬ go w

/-- The four monadic statements leave no ideal successor. -/
theorem no_ideal {R : Relation W} {go tell : Intension W} {w : W}
    (h : Monadic R go tell w) : ¬ ∃ v, R w v := by
  rintro ⟨v, hr⟩
  exact h.2.2.1 h.2.2.2 v hr (box_mp (p := go) (q := tell) h.2.1 h.1 v hr)

/-- Seriality rules out a joint model of the four monadic statements. -/
theorem monadic_inconsistent {R : Relation W} (serial : Frame.Serial R)
    (go tell : Intension W) (w : W) : ¬ Monadic R go tell w :=
  fun h => no_ideal h (serial w)

/-- The dyadic reading selects the morally best worlds satisfying each antecedent. -/
def Dyadic (rank : W → W → Nat) (go tell : Intension W) (w : W) : Prop :=
  Would (closest rank) (fun _ => True) go w ∧
  Would (closest rank) go tell w ∧
  Would (closest rank) (fun v => ¬ go v) (fun v => ¬ tell v) w ∧ ¬ go w

namespace Chisholm

/-- The first coordinate records going and the second records telling. -/
abbrev World := Bool × Bool

/-- The agent goes in worlds with the first component set to true. -/
def go : Intension World := fun v => v.1 = true
/-- The agent tells in worlds with the second component set to true. -/
def tell : Intension World := fun v => v.2 = true

/-- Going and telling is best. Staying and remaining silent is next.
The two mixed outcomes tie for last place. -/
def rank (_ : World) : World → Nat
  | (true, true) => 0
  | (false, false) => 1
  | _ => 2

/-- All antecedents have instances. Going and telling is best overall. Staying silent is best among failures to go. -/
theorem dyadic_consistent : Dyadic rank go tell (false, false) := by
  refine ⟨?_, ?_, ?_, by simp [go]⟩
  · rintro ⟨g,t⟩ h
    have le := h.2 (true, true) trivial
    cases g <;> cases t <;> simp [rank, go] at le ⊢
  · rintro ⟨g,t⟩ h
    have le := h.2 (true, true) rfl
    cases g <;> cases t <;> simp [rank, tell] at le ⊢
  · rintro ⟨g,t⟩ h
    have le := h.2 (false, false) (by simp [go])
    have hn := h.1
    cases g <;> cases t <;> simp [rank, go, tell] at le hn ⊢

end Chisholm
end PhilLib.Deontic
