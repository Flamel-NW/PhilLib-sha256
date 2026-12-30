import PhilLib.Logic.ManyValued

/-!
# Truth-value equations for the liar

A transparent truth predicate and a self-denying sentence motivate a single
fixed-point equation. This module classifies its solutions. It presupposes the
equation and does not construct a language with its own truth predicate.
-/

namespace PhilLib.Truth

open Comparison ManyValued

/-- A support value solves the self-denial equation if negation fixes it. -/
def Liar (v : Value) := v.negate = v
/-- Neither truth nor falsity receives support. -/
def Gap (v : Value) := ¬ v.pos ∧ ¬ v.neg
/-- Both truth and falsity receive support. -/
def Glut (v : Value) := v.pos ∧ v.neg

/-- Negation fixes a value precisely when the two support conditions agree. -/
theorem fixed_iff : Equivalent Liar (fun v => v.pos ↔ v.neg) := by
  intro v
  constructor
  · intro h
    exact Iff.of_eq (congrArg Value.neg h)
  · cases v with
    | mk p n =>
      intro h
      change p ↔ n at h
      have e : p = n := propext h
      subst n
      rfl

/-- Exactly gaps and gluts solve the transparency equation. -/
theorem solutions : Equivalent Liar (fun v => Gap v ∨ Glut v) := by
  intro v
  rw [fixed_iff v]
  constructor
  · intro h
    rcases Classical.em v.pos with hp | hn
    · exact .inr ⟨hp, h.mp hp⟩
    · exact .inl ⟨hn, fun hneg => hn (h.mpr hneg)⟩
  · rintro (⟨hp, hn⟩ | ⟨hp, hn⟩)
    · exact ⟨fun p => (hp p).elim, fun n => (hn n).elim⟩
    · exact ⟨fun _ => hn, fun _ => hp⟩

/-- Fixed-point transparency, exhaustiveness, and consistency are pairwise compatible only. -/
theorem liar_trilemma : Trilemma Liar NoGap NoGlut := by
  refine ⟨⟨⟨True, True⟩, rfl, .inl trivial⟩,
    ⟨⟨False, False⟩, rfl, fun h => h.1⟩,
    ⟨⟨True, False⟩, .inl trivial, fun h => h.2⟩, ?_⟩
  intro v fixed exhaustive consistent
  have h := (fixed_iff v).mp fixed
  rcases exhaustive with hp | hn
  · exact consistent ⟨hp, h.mp hp⟩
  · exact consistent ⟨h.mpr hn, hn⟩

/-- Among K3 values exactly the gap solves the liar equation. -/
theorem k3_iff : Equivalent (fun v => Liar v ∧ Allows .k3 v) Gap := by
  intro v
  constructor
  · rintro ⟨hl, hg⟩
    exact ((solutions v).mp hl).resolve_right hg
  · exact fun h => ⟨(solutions v).mpr (.inl h), fun bad => h.1 bad.1⟩

/-- Among LP values exactly the glut solves the liar equation. -/
theorem lp_iff : Equivalent (fun v => Liar v ∧ Allows .lp v) Glut := by
  intro v
  constructor
  · rintro ⟨hl, hg⟩
    exact ((solutions v).mp hl).resolve_left fun h => Or.elim hg h.1 h.2
  · exact fun h => ⟨(solutions v).mpr (.inr h), .inl h.1⟩

/-- Bivalence is individually satisfiable but incompatible with the liar equation. -/
theorem classical_conflict : Conflict Liar (Allows .classical) := by
  refine ⟨⟨⟨False, False⟩, rfl⟩, ⟨⟨True, False⟩, fun h => h.2, .inl trivial⟩, ?_⟩
  rintro ⟨v, hl, hc⟩
  exact liar_trilemma.impossible v hl hc.2 hc.1

/-- Across the four logics a solution exists precisely when explosion or excluded middle fails. -/
theorem solvable_iff :
    Equivalent (fun L => ∃ v, Allows L v ∧ Liar v)
      (fun L => ¬ Explosive L ∨ ¬ ExcludedMiddle L) := by
  intro L
  constructor
  · rintro ⟨v, hv, hl⟩
    rcases Classical.em (Explosive L) with he | he
    · exact .inr fun hm => liar_trilemma.impossible v hl
        ((excludedMiddle_iff L).mp hm v hv) ((explosion_iff L).mp he v hv)
    · exact .inl he
  · intro h
    cases L with
    | classical =>
      exact False.elim (h.elim
        (fun hn => hn ((explosion_iff _).mpr fun _ hc => hc.1))
        (fun hn => hn ((excludedMiddle_iff _).mpr fun _ hc => hc.2)))
    | k3 => exact ⟨⟨False, False⟩, fun h => h.1, rfl⟩
    | lp => exact ⟨⟨True, True⟩, .inl trivial, rfl⟩
    | fde => exact ⟨⟨False, False⟩, trivial, rfl⟩

end PhilLib.Truth
