import PhilLib.Decision.Lottery
import PhilLib.Epistemology.Credence

/-!
# Recovering beliefs from additive act scores

We start with cardinal state contributions. A common zero and a positive
benchmark normalize the utility scale. The representation theorem tests
whether all act scores factor into a single state-independent utility
and a uniquely determined vector of weights at that scale.
-/

namespace PhilLib.Decision
open Comparison
variable {W X : Type}

/-- Observed contributions to an additive act score. The benchmark is
valuable in aggregate but can have zero weight in particular states. -/
structure Scores (Ω : Credence.Space W) (zero unit : X) where
  value : W → X → Nat
  low : ∀ w, value w zero = 0
  positive : 0 < total (fun w => value w unit) Ω.states

variable {Ω : Credence.Space W} {zero unit : X}

/-- A chosen cardinal utility scale with a zero and positive benchmark. -/
structure Scale (zero unit : X) where
  u : X → Nat
  bottom : u zero = 0
  positive : 0 < u unit

/-- Contribution of the benchmark in each state, in the original score units. -/
def Scores.weight (m : Scores Ω zero unit) (w : W) := m.value w unit

/-- Score from a possibly state-dependent table. -/
def Scores.score (m : Scores Ω zero unit) (f : W → X) :=
  total (fun w => m.value w (f w)) Ω.states

/-- Expected utility numerator with state weights b. Its denominator is
the sum of those weights, common to all acts in a given comparison. -/
def weighted (Ω : Credence.Space W) (u : X → Nat) (b : W → Nat) (f : W → X) :=
  total (fun w => b w * u (f w)) Ω.states

/-- All rows use the same tradeoffs, allowing zero rows. -/
def Aligned (u : Scale zero unit) (m : Scores Ω zero unit) :=
  ∀ w x, u.u unit * m.value w x = m.weight w * u.u x

/-- Representation of the whole cardinal score with the scale pinned at the benchmark. -/
def Represents (u : Scale zero unit) (m : Scores Ω zero unit) (b : W → Nat) :=
  0 < total b Ω.states ∧ ∀ f, u.u unit * m.score f = weighted Ω u.u b f

/-- A scaled sum is the sum of the scaled contributions. -/
theorem scale_sum (a : Nat) (v : W → Nat) (l : List W) :
    total (fun w => a * v w) l = a * total v l := by
  simpa using affine_total v a 0 l

/-- On a complete enumeration without repetitions an isolated contribution
is the entire score of an act zero elsewhere. -/
theorem isolate (Ω : Credence.Space W) (v : W → Nat) (w : W)
    (h : ∀ i, i ≠ w → v i = 0) : total v Ω.states = v w := by
  have aux (l : List W) (nd : l.Nodup) (mem : w ∈ l) : total v l = v w := by
    induction l with
    | nil => simp at mem
    | cons x l ih =>
      obtain ⟨fresh, tail⟩ := List.nodup_cons.mp nd
      rcases List.mem_cons.mp mem with e | m
      · subst x
        have all : ∀ i ∈ l, v i = 0 := fun i hi => h i (fun a => fresh (a ▸ hi))
        have vanishes : total v l = 0 := by
          clear fresh tail ih nd mem
          induction l with
          | nil => rfl
          | cons i l step =>
            have a := all i (List.mem_cons_self ..)
            have b := step (fun j hj => all j (List.mem_cons_of_mem _ hj))
            simp [total] at b
            simp [total, a, b]
        simpa [total] using congrArg (v w + ·) vanishes
      · have a := h x (fun e => fresh (e.symm ▸ m))
        simpa [total, a] using ih tail m
  exact aux _ Ω.nodup (Ω.complete w)

/-- Representation forces pointwise equalities, by varying one state at a time. -/
theorem pointwise {u : Scale zero unit} {m : Scores Ω zero unit} {b : W → Nat}
    (h : Represents u m b) (w : W) (x : X) :
    u.u unit * m.value w x = b w * u.u x := by
  classical
  let f := fun i => if i = w then x else zero
  have t := h.2 f
  unfold Scores.score weighted at t
  rw [isolate Ω _ w (fun i ne => by simp [f, ne, m.low]),
      isolate Ω _ w (fun i ne => by simp [f, ne, u.bottom])] at t
  simpa [f] using t

/-- Benchmark bets identify the weights even at null states. -/
theorem unique_weights {u : Scale zero unit} {m : Scores Ω zero unit} {b : W → Nat}
    (h : Represents u m b) : b = m.weight := by
  funext w
  have e := pointwise h w unit
  rw [Nat.mul_comm] at e
  exact Nat.eq_of_mul_eq_mul_right u.positive e.symm

/-- A common set of state tradeoffs is necessary and sufficient for
a state-independent utility representation on the given cardinal scale. -/
theorem representation (Ω : Credence.Space W) (u : Scale zero unit) :
    Equivalent (Aligned (Ω := Ω) u) (fun m => ∃ b, Represents u m b) := by
  intro m
  constructor
  · intro h
    refine ⟨m.weight, m.positive, fun f => ?_⟩
    unfold Scores.score weighted
    rw [← scale_sum]
    exact congrArg (fun v => total v Ω.states) (funext fun w => h w (f w))
  · rintro ⟨b, h⟩
    have e := unique_weights h
    subst b
    exact pointwise h

/-- The recovered weights order the acts exactly as the input scores do. -/
theorem ranking_iff {u : Scale zero unit} {m : Scores Ω zero unit} {b : W → Nat}
    (h : Represents u m b) :
    Equivalent (fun fg : (W → X) × (W → X) => m.score fg.2 ≤ m.score fg.1)
      (fun fg => weighted Ω u.u b fg.2 ≤ weighted Ω u.u b fg.1) := by
  intro fg
  dsimp only
  rw [← h.2, ← h.2, Nat.mul_le_mul_left_iff u.positive]

end PhilLib.Decision
