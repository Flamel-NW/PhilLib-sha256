import PhilLib.Epistemology.Agreement
import PhilLib.Logic.Background

/-!
# Probabilism on a finite algebra of events

A subject quotes a nonnegative amount for each event, using one positive
integer as the price of certainty. A book may violate normalization or
additivity. Coherence is equivalent to representation by its atomic weights
on a complete finite list of distinct possibilities.
-/

namespace PhilLib.Credence

open Comparison Agreement

/-- A decidable event on the space of possibilities. -/
abbrev Event (W : Type) := W → Bool

/-- A finite enumeration without repetitions. -/
structure Space (W : Type) where
  states : List W
  nodup : states.Nodup
  complete : ∀ w, w ∈ states

/-- Integer quotes with a common denominator allow unreduced rational credences. -/
structure Book (W : Type) where
  scale : Nat
  positive : 0 < scale
  quote : Event W → Nat

variable {W : Type}

/-- The certain event. -/
def full : Event W := fun _ => true

/-- The complement of an event. -/
def outside (e : Event W) : Event W := fun x => !(e x)

/-- Joint occurrence. -/
def meet (e f : Event W) : Event W := fun x => e x && f x

/-- Inclusive disjunction of two events. -/
def union (e f : Event W) : Event W := fun x => e x || f x

/-- No possibility realizes both events. -/
def Apart (e f : Event W) := ∀ x, e x = true → f x = true → False

/-- Normalization and finite additivity on the Boolean algebra of all events. -/
structure Coherent (b : Book W) : Prop where
  norm : b.quote full = b.scale
  add : ∀ e f, Apart e f → b.quote (union e f) = b.quote e + b.quote f

/-- Each event and its complement together have unit credence. -/
theorem complement {b : Book W} (h : Coherent b) (e : Event W) :
    b.quote e + b.quote (outside e) = b.scale := by
  have d : Apart e (outside e) := by
    intro x t
    simp [outside, t]
  have a : union e (outside e) = full := by
    funext x
    cases u : e x <;> simp [union, outside, full, u]
  rw [← h.add e _ d, a, h.norm]

/-- In a coherent book no quote exceeds the price of certainty. -/
theorem bounded {b : Book W} (h : Coherent b) (e : Event W) : b.quote e ≤ b.scale := by
  have c := complement h e
  omega

/-- An impossible event receives a zero quote. -/
theorem zero {b : Book W} (h : Coherent b) : b.quote (fun _ => false) = 0 := by
  have c := complement h full
  rw [h.norm] at c
  change b.quote (outside full) = 0
  omega

/-- Splitting a larger event proves monotonicity without enumerating the space. -/
theorem monotone {b : Book W} (h : Coherent b) {e f : Event W}
    (sub : ∀ x, e x = true → f x = true) : b.quote e ≤ b.quote f := by
  have d : Apart e (meet f (outside e)) := by
    intro x t
    simp [meet, outside, t]
  have a : union e (meet f (outside e)) = f := by
    funext x
    cases u : e x with
    | true => simp [union, u, sub x u]
    | false => simp [union, meet, outside, u]
  calc
    b.quote e ≤ b.quote e + b.quote (meet f (outside e)) := Nat.le_add_right _ _
    _ = b.quote f := (h.add _ _ d).symm.trans (congrArg _ a)

/-- Disjoint events split the sum of atomic weights. -/
theorem mass_union (w : W → Nat) (xs : List W) {e f : Event W} (h : Apart e f) :
    mass w (union e f) xs = mass w e xs + mass w f xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [mass, ih]
    cases a : e x <;> cases b : f x
    · simp [union, a, b]
    · simp [union, a, b, Nat.add_left_comm]
    · simp [union, a, b, Nat.add_assoc]
    · exact (h x a b).elim

/-- Build a book by normalizing the total weight. Individual weights may vanish. -/
def weighted (Ω : Space W) (w : W → Nat) (h : 0 < mass w full Ω.states) : Book W :=
  ⟨mass w full Ω.states, h, fun e => mass w e Ω.states⟩

/-- Every normalized list of weights represents a coherent book. -/
theorem coherent_weighted (Ω : Space W) (w : W → Nat) (h : 0 < mass w full Ω.states) :
    Coherent (weighted Ω w h) :=
  ⟨rfl, fun _ _ d => mass_union _ _ d⟩

/-- The enumeration underlying a full-support agreement prior. -/
def space (μ : Prior W) : Space W := ⟨μ.states, μ.nodup, μ.complete⟩

/-- The agreement library provides strictly positive weights.
A witness to inhabitation is needed for a nonzero total. -/
def priorBook (μ : Prior W) (x : W) : Book W :=
  weighted (space μ) μ.weight (mass_positive μ full (x := x) rfl)

/-- The common prior in the agreement model satisfies probabilism. -/
theorem coherent_prior (μ : Prior W) (x : W) : Coherent (priorBook μ x) :=
  coherent_weighted _ _ _

variable [DecidableEq W]

/-- The event that this very possibility obtains. -/
def atom (x : W) : Event W := fun y => decide (x = y)

/-- Atomic weights are read from the subject's own quotes. -/
def weights (b : Book W) (x : W) := b.quote (atom x)

/-- A quote is the sum of atomic quotes over any duplicate-free list
containing the entire event. -/
theorem decomposition {b : Book W} (h : Coherent b) (xs : List W) (d : xs.Nodup)
    (e : Event W) (support : ∀ x, e x = true → x ∈ xs) :
    b.quote e = mass (weights b) e xs := by
  induction xs generalizing e with
  | nil =>
    have n : e = fun _ => false := by
      funext x
      exact Bool.eq_false_iff.mpr fun t => List.not_mem_nil (support x t)
    rw [n]
    exact zero h
  | cons x xs ih =>
    obtain ⟨hx, dx⟩ := List.nodup_cons.mp d
    cases a : e x with
    | false =>
      have s : ∀ y, e y = true → y ∈ xs := by
        intro y t
        exact (List.mem_cons.mp (support y t)).resolve_left (by rintro rfl; simp_all)
      simp only [mass, a, Bool.false_eq_true, ↓reduceIte, Nat.zero_add]
      exact ih dx e s
    | true =>
      let rem := meet e (outside (atom x))
      have u : e = union (atom x) rem := by
        funext y
        by_cases hxy : x = y
        · subst y
          simp [union, atom, a]
        · simp [union, atom, hxy, rem, meet, outside]
      have s : ∀ y, rem y = true → y ∈ xs := by
        intro y t
        simp [rem, meet, outside, atom] at t
        exact (List.mem_cons.mp (support y t.1)).resolve_left (Ne.symm t.2)
      have z : Apart (atom x) rem := by
        intro y t
        simp [rem, meet, outside, t]
      have rest : mass (weights b) rem xs = mass (weights b) e xs := by
        suffices ∀ ys : List W, x ∉ ys →
            mass (weights b) rem ys = mass (weights b) e ys from this xs hx
        intro ys
        induction ys with
        | nil => exact fun _ => rfl
        | cons y ys step =>
          intro no
          simp only [List.mem_cons, not_or] at no
          rw [mass, mass, step no.2]
          simp [rem, meet, outside, atom, no.1]
      calc
        b.quote e = b.quote (union (atom x) rem) := congrArg _ u
        _ = b.quote (atom x) + b.quote rem := h.add _ _ z
        _ = mass (weights b) e (x :: xs) := by
          rw [ih dx rem s, rest]
          simp [mass, a, weights]

/-- Representation by the subject's own atomic prices. -/
def Atomic (Ω : Space W) (b : Book W) :=
  b.quote full = b.scale ∧ ∀ e, b.quote e = mass (weights b) e Ω.states

/-- On finite spaces, disjoint additivity and atomic representation are equivalent. -/
theorem atomic_iff (Ω : Space W) : Equivalent Coherent (Atomic Ω) := by
  intro b
  constructor
  · exact fun h => ⟨h.norm, fun e =>
      decomposition h Ω.states Ω.nodup e (fun x _ => Ω.complete x)⟩
  · intro h
    refine ⟨h.1, fun e f d => ?_⟩
    rw [h.2, h.2 e, h.2 f]
    exact mass_union _ _ d

end PhilLib.Credence
