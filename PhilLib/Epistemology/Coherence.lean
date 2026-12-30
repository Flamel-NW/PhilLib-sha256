import PhilLib.Logic.Basic
import PhilLib.Logic.Comparison

/-!
# Deductive coherence and rival belief systems

A family of propositions is jointly satisfiable and each member follows from
all the others together. This strong form of coherence can be tested without
selecting an order of justification or endorsing a circular proof.
-/

namespace PhilLib.Coherence

open Comparison

variable {I W : Type}

/-- All beliefs in the family are true at this world. -/
def Accepts (b : I → Intension W) (w : W) := ∀ i, b i w

/-- All beliefs except the indicated one hold at this world. -/
def Without (b : I → Intension W) (i : I) (w : W) := ∀ j, j ≠ i → b j w

/-- There is a possible world verifying the entire family. -/
def Consistent (b : I → Intension W) := ∃ w, Accepts b w

/-- Derivability from the rest with consistency, omitting the interlinkage
condition discussed by Rescher. -/
def Deductive (b : I → Intension W) :=
  Consistent b ∧ ∀ i, Entails (Without b i) (b i)

/-- Any one belief can be deleted without changing the models of the whole theory. -/
def Redundant (b : I → Intension W) := ∀ i, Equivalent (Without b i) (Accepts b)

/-- The deductive test amounts to consistency and invariance under single deletions. -/
theorem deletion_iff :
    Equivalent (Deductive (I := I) (W := W)) (fun b => Consistent b ∧ Redundant b) := by
  intro b
  constructor
  · rintro ⟨hc, h⟩
    refine ⟨hc, fun i w => ⟨?_, fun all j _ => all j⟩⟩
    intro others j
    by_cases e : j = i
    · subst j
      exact h i w others
    · exact others j e
  · exact fun h => ⟨h.1, fun i w rest => ((h.2 i w).mp rest) i⟩

/-- The global entailments could be strengthened by requiring a single other supporting member. -/
def SingleSupport (b : I → Intension W) :=
  Consistent b ∧ ∀ i, ∃ j, j ≠ i ∧ Entails (b j) (b i)

/-- One sufficient reason for each claim suffices for collective entailment. -/
theorem single_suffices : Implies (SingleSupport (I := I) (W := W)) Deductive := by
  rintro b ⟨hc, hs⟩
  refine ⟨hc, fun i w h => ?_⟩
  obtain ⟨j, hj, he⟩ := hs i
  exact he w (h j hj)

/-- Two claims and their conjunction. -/
inductive Claim where
  | first | second | both
  deriving DecidableEq

/-- The two elementary claims can vary independently. -/
abbrev State := Bool × Bool

/-- One system affirms both coordinates. Its rival denies both. Each adds the conjunction. -/
def triple (b : Bool) : Claim → Intension State
  | .first => fun w => w.1 = b
  | .second => fun w => w.2 = b
  | .both => fun w => w.1 = b ∧ w.2 = b

/-- Each member of the example follows from the remaining two. -/
theorem triple_coherent (b : Bool) : Deductive (triple b) := by
  refine ⟨⟨(b, b), ?_⟩, ?_⟩
  · intro i
    cases i <;> simp [triple]
  · intro i w h
    cases i with
    | first => exact (h .both (by decide)).1
    | second => exact (h .both (by decide)).2
    | both => exact ⟨h .first (by decide), h .second (by decide)⟩

/-- The conjunction requires the other beliefs together. Neither conjunct alone suffices. -/
theorem collective_only : ¬ SingleSupport (triple true) := by
  intro h
  obtain ⟨j, hj, he⟩ := h.2 .both
  cases j with
  | first => exact Bool.false_ne_true (he (true, false) rfl).2
  | second => exact Bool.false_ne_true (he (false, true) rfl).1
  | both => exact hj rfl

/-- Collective entailment can hold even when a single-premise requirement fails. -/
theorem single_strict : Strict (SingleSupport (I := Claim) (W := State)) Deductive := by
  refine ⟨single_suffices, ⟨_, triple_coherent true, collective_only⟩,
    ⟨fun _ _ => True, ⟨(true, true), fun _ => trivial⟩, ?_⟩⟩
  intro i
  cases i with
  | first => exact ⟨.second, by decide, fun _ => id⟩
  | second => exact ⟨.both, by decide, fun _ => id⟩
  | both => exact ⟨.first, by decide, fun _ => id⟩

/-- Replacing the conjunction with a tautology removes support for the first conjunct. -/
def weakened : Claim → Intension State
  | .both => fun _ => True
  | i => triple true i

/-- A consistent family can fail to support one of its own members. -/
theorem coherence_strict : Strict (Deductive (I := Claim) (W := State)) Consistent := by
  refine ⟨fun _ => And.left, ⟨weakened, ⟨(true, true), ?_⟩, ?_⟩, ⟨_, triple_coherent true⟩⟩
  · intro i
    cases i <;> simp [weakened, triple]
  · intro h
    apply Bool.false_ne_true
    apply h.2 .first (false, true)
    intro j hj
    cases j <;> simp_all [weakened, triple]

/-- The two deductively coherent triples cannot both be true at a single world. -/
theorem rival_systems : Conflict (Accepts (triple true)) (Accepts (triple false)) := by
  refine ⟨(triple_coherent true).1, (triple_coherent false).1, ?_⟩
  rintro ⟨w, hp, hn⟩
  exact Bool.false_ne_true ((hn .first).symm.trans (hp .first))

end PhilLib.Coherence
