import PhilLib.Logic.ManyValued
import PhilLib.Logic.Basic

/-!
# Supervaluation and the sorites

Supervaluation computes support after evaluating a formula at each classical
precisification. Strong Kleene connectives combine the supports of its parts.
Only nonempty collections give K3 values. On an empty carrier both support
conditions hold vacuously, though the algebraic comparisons still make sense.
-/

namespace PhilLib.Vagueness

open Comparison ManyValued

variable {W : Type}

/-- Record universal truth and universal falsity across precisifications separately. -/
def support (p : Intension W) : Value := ⟨Valid p, Valid (fun w => ¬ p w)⟩

/-- Some precisifications affirm and others deny the sentence. -/
def Borderline (p : Intension W) := (∃ w, p w) ∧ ∃ v, ¬ p v

/-- Supervaluation forbids gluts provided at least one precisification exists. -/
theorem consistent [Nonempty W] (p : Intension W) : Allows .k3 (support p) := by
  obtain ⟨w⟩ := (inferInstance : Nonempty W)
  exact fun h => h.2 w (h.1 w)

/-- A gap at the level of a sentence amounts to disagreement between precisifications. -/
theorem borderline_iff :
    Equivalent (Borderline (W := W)) (fun p => ¬ NoGap (support p)) := by
  classical
  intro p
  simp [Borderline, NoGap, support, Valid, and_comm]

/-- Positive support requires either disjunct to have it. Negative support requires both to have it. -/
def disjoin (x y : Value) : Value := ⟨x.pos ∨ y.pos, x.neg ∧ y.neg⟩

/-- Combine the two support values before testing for positive support. -/
def KleeneOr (pq : Intension W × Intension W) :=
  (disjoin (support pq.1) (support pq.2)).pos

/-- Disjoin at each precisification before testing for universal truth. -/
def SuperOr (pq : Intension W × Intension W) :=
  (support (fun w => pq.1 w ∨ pq.2 w)).pos

/-- A designated disjunct suffices for supertruth of a disjunction. -/
theorem kleene_implies_super : Implies (KleeneOr (W := W)) SuperOr :=
  fun _ h w => Or.imp (fun hp => hp w) (fun hq => hq w) h

/-- Excluded middle is supertrue even for a borderline sentence. -/
theorem super_em (p : Intension W) : SuperOr (p, fun w => ¬ p w) :=
  fun w => Classical.em (p w)

/-- The two disjunction tests disagree on excluded middle exactly in borderline cases. -/
theorem disagreement_iff :
    Equivalent (Borderline (W := W))
      (fun p => SuperOr (p, fun w => ¬ p w) ∧ ¬ KleeneOr (p, fun w => ¬ p w)) :=
  fun p => ⟨fun h => ⟨super_em p, (borderline_iff p).mp h⟩,
    fun h => (borderline_iff p).mpr h.2⟩

/-- Combining support compositionally is strictly stronger than supertruth for disjunctions. -/
theorem disjunction_strict : Strict (KleeneOr (W := Bool)) SuperOr := by
  let p : Intension Bool := fun w => w = true
  have h : Borderline p := ⟨⟨true, rfl⟩, ⟨false, by simp [p]⟩⟩
  exact ⟨kleene_implies_super, ⟨_, (disagreement_iff p).mp h⟩,
    ⟨(fun _ => True, fun _ => False), Or.inl (fun _ => trivial)⟩⟩

/-- A positive start and a negative endpoint force a failed tolerance step
somewhere along a finite sequence, without assuming monotonicity. -/
theorem boundary (p : Nat → Prop) (n : Nat) (first : p 0) (last : ¬ p n) :
    ∃ i, i < n ∧ p i ∧ ¬ p (i+1) := by
  induction n with
  | zero => exact (last first).elim
  | succ n ih =>
    rcases Classical.em (p n) with h | h
    · exact ⟨n, Nat.lt_succ_self n, h, last⟩
    · obtain ⟨i, hi, a⟩ := ih h
      exact ⟨i, Nat.lt_succ_of_lt hi, a⟩

/-- Each precisification has a sharp boundary, but no particular boundary need be supertrue. -/
theorem no_uniform_boundary :
    ∃ p : Bool → Nat → Prop,
      (∀ w, p w 0 ∧ ¬ p w 2) ∧ (∀ w, ∃ i, i < 2 ∧ p w i ∧ ¬ p w (i+1)) ∧
      ¬ ∃ i, ∀ w, p w i ∧ ¬ p w (i+1) := by
  let p : Bool → Nat → Prop := fun w n => n < (if w then 2 else 1)
  have ends : ∀ w, p w 0 ∧ ¬ p w 2 := by intro w; cases w <;> simp [p]
  refine ⟨p, ends, fun w => boundary _ _ (ends w).1 (ends w).2, ?_⟩
  rintro ⟨i, hi⟩
  have a := (hi false).1
  have b := (hi true).2
  simp [p] at a b
  omega

end PhilLib.Vagueness
