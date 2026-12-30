import PhilLib.Language.TruthConditions
import PhilLib.Language.Truth

/-!
# A least transparent valuation for a language of named sentences

A name can refer to a compound that contains truth ascriptions to any of the
names, including itself. The support operations allow all four values.
On consistent inputs they implement the strong Kleene tables. The iteration
from gaps stays consistent. Every support for a compound is already
witnessed at a finite stage of approximation.
-/

namespace PhilLib.Language.FixedPointTruth

open ManyValued Comparison TruthConditions

variable {A N : Type}

/-- Ground letters and truth ascriptions to sentence names share a formula grammar. -/
abbrev Sentence (A N : Type) := Formula (Sum A N)

/-- A reference system assigns each name a sentence and each ground letter a truth value. -/
structure Scheme (A N : Type) where
  ground : A → Prop
  text : N → Sentence A N

/-- The atom asserting truth of the sentence named by i. -/
def says (i : N) : Sentence A N := .atom (.inr i)

/-- A valuation grows by retaining both kinds of support. -/
def Refines (u v : Value) := (u.pos → v.pos) ∧ (u.neg → v.neg)

/-- Refinement is reflexive even at a gap. -/
theorem Refines.refl (v : Value) : Refines v v := ⟨id, id⟩

/-- Refinements compose. -/
theorem Refines.trans {u v w : Value} (h : Refines u v) (k : Refines v w) :
    Refines u w := ⟨k.1 ∘ h.1, k.2 ∘ h.2⟩

/-- Complete agreement of supports gives equality of values. -/
theorem equal_value {u v : Value} (a : u.pos ↔ v.pos) (b : u.neg ↔ v.neg) : u = v := by
  cases u
  cases v
  exact Value.mk.injEq .. |>.mpr ⟨propext a, propext b⟩

/-- Evaluation preserves information growth even on inconsistent inputs. -/
theorem monotone_eval {u v : A → Value} (h : ∀ i, Refines (u i) (v i)) (p : Formula A) :
    Refines (eval u p) (eval v p) := by
  induction p with
  | atom i => exact h i
  | neg _ ih => exact ih.symm
  | conj _ _ ih ik => exact ⟨fun a => ⟨ih.1 a.1, ik.1 a.2⟩, Or.imp ih.2 ik.2⟩
  | disj _ _ ih ik => exact ⟨Or.imp ih.1 ik.1, fun a => ⟨ih.2 a.1, ik.2 a.2⟩⟩

/-- The two supports at the union of a sequence of approximations. -/
def unionValue (f : Nat → Value) : Value :=
  ⟨∃ k, (f k).pos, ∃ k, (f k).neg⟩

/-- Two supports acquired at possibly different stages have a joint witness. -/
theorem joint_stage {p q : Nat → Prop} (hp : ∀ i j, i ≤ j → p i → p j)
    (hq : ∀ i j, i ≤ j → q i → q j) :
    ((∃ i, p i) ∧ (∃ j, q j)) ↔ ∃ k, p k ∧ q k := by
  constructor
  · rintro ⟨⟨i, a⟩, ⟨j, b⟩⟩
    exact ⟨max i j, hp _ _ (Nat.le_max_left _ _) a, hq _ _ (Nat.le_max_right _ _) b⟩
  · exact fun ⟨k, a, b⟩ => ⟨⟨k, a⟩, ⟨k, b⟩⟩

/-- Disjunctive support requires a witness for just one side. -/
theorem either_stage {p q : Nat → Prop} :
    ((∃ i, p i) ∨ (∃ j, q j)) ↔ ∃ k, p k ∨ q k := by
  constructor
  · rintro (⟨i, a⟩ | ⟨j, b⟩)
    · exact ⟨i, .inl a⟩
    · exact ⟨j, .inr b⟩
  · rintro ⟨k, a | b⟩
    · exact .inl ⟨k, a⟩
    · exact .inr ⟨k, b⟩

/-- Continuity follows by induction on the finite expression, independently
of how many names the language has. -/
theorem eval_union (v : Nat → A → Value)
    (h : ∀ i j, i ≤ j → ∀ a, Refines (v i a) (v j a)) (p : Formula A) :
    eval (fun a => unionValue (fun i => v i a)) p = unionValue (fun i => eval (v i) p) := by
  induction p with
  | atom => rfl
  | neg _ ih =>
    rw [eval, ih]
    rfl
  | conj p q ih ik =>
    rw [eval, ih, ik]
    exact equal_value
      (joint_stage (fun i j e => (monotone_eval (h i j e) p).1)
        (fun i j e => (monotone_eval (h i j e) q).1))
      (either_stage (p := fun i => (eval (v i) p).neg) (q := fun i => (eval (v i) q).neg))
  | disj p q ih ik =>
    rw [eval, ih, ik]
    exact equal_value
      (either_stage (p := fun i => (eval (v i) p).pos) (q := fun i => (eval (v i) q).pos))
      (joint_stage (fun i j e => (monotone_eval (h i j e) p).2)
        (fun i j e => (monotone_eval (h i j e) q).2))

variable (s : Scheme A N)

/-- Ground atoms are settled. A truth ascription consults the current approximation. -/
def input (v : N → Value) : Sum A N → Value := Sum.elim (crisp ∘ s.ground) v

/-- Evaluate every named sentence at the preceding assignment. -/
def jump (v : N → Value) (i : N) : Value := eval (input s v) (s.text i)

/-- Transparency for named sentences requires agreement of both supports. -/
def Transparent (v : N → Value) := ∀ i, jump s v i = v i

/-- The semantic jump preserves pointwise refinement. -/
theorem jump_mono {u v : N → Value} (h : ∀ i, Refines (u i) (v i)) (i : N) :
    Refines (jump s u i) (jump s v i) := by
  apply monotone_eval
  rintro (a | j)
  · exact Refines.refl _
  · exact h j

/-- Initially no truth ascription has support. -/
def stage : Nat → N → Value
  | 0 => fun _ => ⟨False, False⟩
  | k+1 => jump s (stage k)

/-- The iteration never loses information. -/
theorem grows (k l : Nat) (h : k ≤ l) (i : N) :
    Refines (stage s k i) (stage s l i) := by
  have step (n : Nat) (j : N) : Refines (stage s n j) (stage s (n+1) j) := by
    induction n generalizing j with
    | zero => exact ⟨False.elim, False.elim⟩
    | succ _ ih => exact jump_mono s ih j
  induction h with
  | refl => exact Refines.refl _
  | step h ih => exact ih.trans (step _ i)

/-- At no finite stage can a sentence be supported both ways. -/
theorem consistent_stage (k : Nat) (i : N) : NoGlut (stage s k i) := by
  induction k generalizing i with
  | zero => exact fun h => h.1
  | succ k ih =>
    apply noGlut_eval (v := input s (stage s k))
    rintro (a | j)
    · exact fun h => h.2 h.1
    · exact ih j

/-- The union of all finite stages. -/
def least (i : N) := unionValue (fun k => stage s k i)

/-- Refinement prevents incompatible supports from first appearing at the union. -/
theorem consistent_least (i : N) : NoGlut (least s i) := by
  intro h
  obtain ⟨k, a⟩ := (joint_stage (fun k l e => (grows s k l e i).1)
    (fun k l e => (grows s k l e i).2)).mp h
  exact consistent_stage s k i a

/-- The union is a genuine fixed point, even for cyclic naming schemes. -/
theorem transparent_least : Transparent s (least s) := by
  intro i
  have e : input s (least s) = fun a => unionValue (fun k => input s (stage s k) a) := by
    funext a
    cases a with
    | inl a =>
      exact equal_value ⟨fun h => ⟨0, h⟩, fun ⟨_, h⟩ => h⟩ ⟨fun h => ⟨0, h⟩, fun ⟨_, h⟩ => h⟩
    | inr => rfl
  have h : ∀ k l, k ≤ l → ∀ a, Refines (input s (stage s k) a) (input s (stage s l) a) := by
    rintro k l e (a | j)
    · exact Refines.refl _
    · exact grows s k l e j
  unfold jump
  rw [e, eval_union (fun k => input s (stage s k)) h]
  apply equal_value
  · constructor
    · exact fun ⟨k, a⟩ => ⟨k+1, a⟩
    · rintro ⟨_ | k, a⟩
      · exact False.elim a
      · exact ⟨k, a⟩
  · constructor
    · exact fun ⟨k, a⟩ => ⟨k+1, a⟩
    · rintro ⟨_ | k, a⟩
      · exact False.elim a
      · exact ⟨k, a⟩

/-- Every transparent valuation contains all supports in the construction. -/
theorem least_refines {v : N → Value} (h : Transparent s v) (i : N) :
    Refines (least s i) (v i) := by
  have bound (k : Nat) (j : N) : Refines (stage s k j) (v j) := by
    induction k generalizing j with
    | zero => exact ⟨False.elim, False.elim⟩
    | succ k ih =>
      rw [← h j]
      exact jump_mono s ih j
  exact ⟨fun ⟨k, a⟩ => (bound k i).1 a, fun ⟨k, a⟩ => (bound k i).2 a⟩

/-- A sentence is grounded when its value is settled at the least fixed point. -/
def Grounded (i : N) := NoGap (least s i)

/-- For the finitary language each grounded sentence settles at some finite stage. -/
theorem grounded_iff :
    Equivalent (Grounded s) (fun i => ∃ k, NoGap (stage s k i)) :=
  fun i => either_stage (p := fun k => (stage s k i).pos) (q := fun k => (stage s k i).neg)

/-- A self-denying name must be gappy in the consistent least fixed point. -/
theorem liar_gap {i : N} (h : s.text i = .neg (says i)) : Truth.Gap (least s i) := by
  have e := transparent_least s i
  unfold jump at e
  rw [h] at e
  exact (Truth.k3_iff _).mp ⟨e, consistent_least s i⟩

end PhilLib.Language.FixedPointTruth
