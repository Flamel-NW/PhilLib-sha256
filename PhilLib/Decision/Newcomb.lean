import PhilLib.Logic.Comparison
import PhilLib.Science.Intervention

/-!
# Causal and evidential decision rules in Newcomb's problem

The opaque box has already been filled or left empty. The agent does not see
its contents. A table assigns equal positive mass to each act. The evidential
rule uses the row for that act. The causal rule fixes the contents and applies
the intervention to both rows. Each rule compares numerators with its own
common denominator. No division or rounding occurs.
-/

namespace PhilLib.Newcomb

open Comparison

inductive Act where
  | one | two
  deriving DecidableEq

open Act

structure Stakes where
  bonus : Nat
  prize : Nat
  positive : 0 < bonus
  larger : bonus < prize

/-- Counts for the two states of the opaque box conditional on an act. -/
structure Row where
  full : Nat
  empty : Nat

def Row.mass (r : Row) := r.full + r.empty

structure Problem where
  stakes : Stakes
  givenOne : Row
  givenTwo : Row
  balance : givenOne.mass = givenTwo.mass
  support : 0 < givenOne.mass

/-- The background records the naturally chosen act and the preexisting contents.
Intervention changes the act without changing those contents. -/
def mechanism (s : Stakes) : Science.Model (Act × Bool) Act Nat where
  treatment := Prod.fst
  response u a := (if u.2 then s.prize else 0) + (if a = two then s.bonus else 0)

/-- For either state of the opaque box, taking both collects exactly the extra bonus. -/
theorem statewise_gain (s : Stakes) (u : Act × Bool) :
    Science.intervene two (mechanism s) u =
      Science.intervene one (mechanism s) u + s.bonus := by
  simp [Science.intervene, mechanism]

/-- Weighted payoff in a fixed row of the background table. -/
def evaluate (s : Stakes) (r : Row) (natural chosen : Act) : Nat :=
  r.full * Science.intervene chosen (mechanism s) (natural, true) +
  r.empty * Science.intervene chosen (mechanism s) (natural, false)

def causalValue (p : Problem) (a : Act) :=
  evaluate p.stakes p.givenOne one a + evaluate p.stakes p.givenTwo two a

def evidentialValue (p : Problem) : Act → Nat
  | one => evaluate p.stakes p.givenOne one one
  | two => evaluate p.stakes p.givenTwo two two

def CDT (p : Problem) (a b : Act) := causalValue p b < causalValue p a
def EDT (p : Problem) (a b : Act) := evidentialValue p b < evidentialValue p a

/-- The weighted gain from intervention is the mass of the row times the bonus. -/
theorem row_gain (s : Stakes) (r : Row) (a : Act) :
    evaluate s r a two = evaluate s r a one + r.mass * s.bonus := by
  unfold evaluate Row.mass
  rw [statewise_gain, statewise_gain, Nat.mul_add, Nat.mul_add, Nat.add_mul]
  omega

/-- Statewise dominance survives averaging over the full background population. -/
theorem causal_two (p : Problem) : CDT p two one := by
  unfold CDT causalValue
  rw [row_gain, row_gain]
  have h := Nat.mul_pos p.support p.stakes.positive
  omega

/-- The evidential gain in expected opaque-box contents exceeds the guaranteed bonus. -/
def AboveThreshold (p : Problem) : Prop :=
  p.givenTwo.full * p.stakes.prize + p.givenOne.mass * p.stakes.bonus <
    p.givenOne.full * p.stakes.prize

/-- The expected information advantage of one-boxing is smaller than the bonus. -/
def BelowThreshold (p : Problem) : Prop :=
  p.givenOne.full * p.stakes.prize <
    p.givenTwo.full * p.stakes.prize + p.givenOne.mass * p.stakes.bonus

/-- One-boxing pays only in the full state. -/
theorem one_value (s : Stakes) (r : Row) (a : Act) :
    evaluate s r a one = r.full * s.prize := by
  simp [evaluate, Science.intervene, mechanism]

/-- Evidence favors one box exactly above the threshold. Equal row masses
are needed to compare the unnormalized expected payoffs. -/
theorem evidential_one : Equivalent (fun p => EDT p one two) AboveThreshold := by
  intro p
  simp only [EDT, evidentialValue, row_gain, one_value, AboveThreshold, p.balance]

/-- Evidence favors both boxes exactly below the threshold. -/
theorem evidential_two : Equivalent (fun p => EDT p two one) BelowThreshold := by
  intro p
  simp only [EDT, evidentialValue, row_gain, one_value, BelowThreshold, p.balance]

/-- At the exact cutoff the two acts tie by evidential expected utility. -/
theorem evidential_tie (p : Problem) :
    evidentialValue p one = evidentialValue p two ↔
      p.givenOne.full * p.stakes.prize =
        p.givenTwo.full * p.stakes.prize + p.givenOne.mass * p.stakes.bonus := by
  simp only [evidentialValue, row_gain, one_value, p.balance]

/-- With only two acts, a strict reversal occurs exactly above the cutoff. -/
theorem reversal_iff :
    Equivalent (fun p => Reversal (EDT p) (CDT p)) AboveThreshold := by
  intro p
  constructor
  · rintro ⟨a, b, he, hc⟩
    cases a <;> cases b
    · exact False.elim (Nat.lt_irrefl _ he)
    · exact (evidential_one p).mp he
    · exact False.elim ((Nat.lt_asymm (causal_two p)) hc)
    · exact False.elim (Nat.lt_irrefl _ he)
  · exact fun h => ⟨one, two, (evidential_one p).mpr h, causal_two p⟩

/-- Agreement on the full strict ranking requires being below the cutoff.
At the cutoff, lack of a reversal does not imply agreement. -/
theorem agreement_iff :
    Equivalent
      (fun p => ∀ x y, EDT p x y ↔ CDT p x y)
      BelowThreshold := by
  intro p
  constructor
  · exact fun h => (evidential_two p).mp ((h two one).mpr (causal_two p))
  · intro h a b
    have he := (evidential_two p).mpr h
    have hc := causal_two p
    cases a <;> cases b
    · simp [EDT, CDT]
    · exact ⟨fun hn => False.elim (Nat.lt_asymm he hn),
        fun hn => False.elim (Nat.lt_asymm hc hn)⟩
    · exact ⟨fun _ => hc, fun _ => he⟩
    · simp [EDT, CDT]

/-- A predictor with the same correctness rate conditional on each act. -/
def symmetric (s : Stakes) (hits misses : Nat) (h : 0 < hits + misses) : Problem :=
  ⟨s, ⟨hits, misses⟩, ⟨misses, hits⟩, Nat.add_comm _ _, h⟩

/-- For symmetric prediction, the cutoff compares the weighted extra hits
with the bonus weighted by the whole row. -/
theorem symmetric_cutoff (s : Stakes) (hits misses : Nat) (h : 0 < hits + misses) :
    EDT (symmetric s hits misses h) one two ↔
      misses * s.prize + (hits + misses) * s.bonus < hits * s.prize :=
  evidential_one _

/-- If the acts provide identical evidence about the contents, the two rules
agree on every comparison, regardless of the prior probability of a full box. -/
theorem agreement_without_signal (p : Problem) (h : p.givenOne.full = p.givenTwo.full) :
    ∀ x y, EDT p x y ↔ CDT p x y := by
  apply (agreement_iff p).mpr
  unfold BelowThreshold
  rw [h]
  exact Nat.lt_add_of_pos_right (Nat.mul_pos p.support p.stakes.positive)

/-- If causal and evidential values give opposite strict verdicts, no
asymmetric recommendation can honor both. Either rule alone is feasible. -/
theorem recommendation_conflict (p : Problem) (h : AboveThreshold p) :
    Conflict
      (fun r : {r : Act → Act → Prop // ∀ a b, r a b → ¬ r b a} =>
        ∀ x y, CDT p x y → r.val x y)
      (fun r => ∀ x y, EDT p x y → r.val x y) := by
  refine ⟨⟨⟨CDT p, fun _ _ hxy => Nat.lt_asymm hxy⟩, fun _ _ hx => hx⟩,
    ⟨⟨EDT p, fun _ _ hxy => Nat.lt_asymm hxy⟩, fun _ _ hx => hx⟩, ?_⟩
  rintro ⟨r, hc, he⟩
  exact r.property two one (hc two one (causal_two p)) (he one two ((evidential_one p).mpr h))

def standard : Stakes := ⟨1000, 1000000, by decide, by decide⟩

/-- A 90 percent predictor reverses the two strict judgments at the standard stakes. -/
theorem standard_reversal :
    Reversal (EDT (symmetric standard 9 1 (by decide)))
      (CDT (symmetric standard 9 1 (by decide))) :=
  (reversal_iff _).mpr (by unfold AboveThreshold; decide)

/-- On admissible problems, an evidential preference for both boxes entails
the causal preference. Predictors at chance and at 90 percent witness strictness. -/
theorem two_box_implication :
    Strict (fun p => EDT p two one) (fun p => CDT p two one) := by
  let strong := symmetric standard 9 1 (by decide)
  let chance := symmetric standard 1 1 (by decide)
  have he : EDT strong one two := (evidential_one _).mpr (by unfold AboveThreshold strong; decide)
  exact ⟨fun p _ => causal_two p,
    ⟨strong, causal_two strong, Nat.lt_asymm he⟩,
    ⟨chance, (evidential_two _).mpr (by unfold BelowThreshold chance; decide)⟩⟩

end PhilLib.Newcomb
