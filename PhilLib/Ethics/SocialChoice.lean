import Std

/-!
# Three voters and the Condorcet paradox

The number of voters is fixed. The alternatives and individual strict preferences are arbitrary.
-/

namespace PhilLib.SocialChoice

universe u
variable {A : Type u}

abbrev Preference (A : Type u) := A → A → Prop

/-- A strict total order excludes indifference between distinct options. -/
structure StrictRanking (r : Preference A) : Prop where
  irrefl : ∀ x, ¬ r x x
  trans : ∀ {x y z}, r x y → r y z → r x z
  total : ∀ {x y}, x ≠ y → r x y ∨ r y x

/-- Strict preferences cannot run in both directions. -/
theorem StrictRanking.asym {r : Preference A} (hr : StrictRanking r)
    {x y : A} (hxy : r x y) : ¬ r y x :=
  fun hyx => hr.irrefl x (hr.trans hxy hyx)

def byRank (rank : A → Nat) : Preference A := fun x y => rank x < rank y

/-- Distinct numerical ranks induce a strict total order. -/
theorem strictRanking_byRank (rank : A → Nat)
    (hinj : ∀ x y, rank x = rank y → x = y) :
    StrictRanking (byRank rank) where
  irrefl x := Nat.lt_irrefl (rank x)
  trans h₁ h₂ := Nat.lt_trans h₁ h₂
  total := by
    intro x y h
    rcases Nat.lt_trichotomy (rank x) (rank y) with hlt | heq | hgt
    · exact Or.inl hlt
    · exact False.elim (h (hinj x y heq))
    · exact Or.inr hgt

/-- Any two of the three voters suffice for a majority. -/
def majority (p q r : Preference A) : Preference A :=
  fun x y => (p x y ∧ q x y) ∨ (p x y ∧ r x y) ∨ (q x y ∧ r x y)

/-- Three-person pairwise majority respects unanimity. -/
theorem majority_of_unanimous {p q r : Preference A} {x y : A}
    (hp : p x y) (hq : q x y) (_hr : r x y) : majority p q r x y :=
  Or.inl ⟨hp, hq⟩

/-- If the first voter supports a comparison and the third opposes it, the second voter decides it. -/
theorem majority_iff_second {p q r : Preference A} {x y : A}
    (hp : p x y) (hr : ¬ r x y) : majority p q r x y ↔ q x y := by
  simp [majority, hp, hr]

/-- Two majorities must intersect, ruling out simultaneous victories in opposite directions. -/
theorem majority_asym {p q r : Preference A}
    (hp : StrictRanking p) (hq : StrictRanking q) (hr : StrictRanking r)
    {x y : A} (hxy : majority p q r x y) : ¬ majority p q r y x := by
  intro hyx
  have np : p x y → ¬ p y x := hp.asym
  have nq : q x y → ¬ q y x := hq.asym
  have nr : r x y → ¬ r y x := hr.asym
  unfold majority at hxy hyx
  grind

def CondorcetWinner (r : Preference A) (x : A) : Prop :=
  ∀ y, y ≠ x → r x y

namespace Condorcet

inductive Candidate where
  | a | b | c
  deriving DecidableEq

open Candidate

def rank₁ : Candidate → Nat
  | a => 0
  | b => 1
  | c => 2

def rank₂ : Candidate → Nat
  | a => 2
  | b => 0
  | c => 1

def rank₃ : Candidate → Nat
  | a => 1
  | b => 2
  | c => 0

/-- Each of the three voters has a strict total order. -/
theorem individual_orders :
    StrictRanking (byRank rank₁) ∧ StrictRanking (byRank rank₂) ∧
    StrictRanking (byRank rank₃) := by
  refine ⟨?_, ?_, ?_⟩ <;> apply strictRanking_byRank <;>
    intro x y <;> cases x <;> cases y <;> decide

def social : Preference Candidate :=
  majority (byRank rank₁) (byRank rank₂) (byRank rank₃)

/-- Three strict total orders produce a majority cycle. -/
theorem cycle : social a b ∧ social b c ∧ social c a := by
  unfold social majority byRank
  decide

/-- The majority relation fails transitivity. -/
theorem not_transitive :
    ¬ (∀ x y z, social x y → social y z → social x z) := by
  intro ht
  obtain ⟨hp, hq, hr⟩ := individual_orders
  obtain ⟨hab, hbc, hca⟩ := cycle
  exact majority_asym hp hq hr hca (ht a b c hab hbc)

/-- No option defeats every rival in pairwise voting. -/
theorem no_winner : ¬ ∃ x, CondorcetWinner social x := by
  rintro ⟨x, hx⟩
  obtain ⟨hp, hq, hr⟩ := individual_orders
  obtain ⟨hab, hbc, hca⟩ := cycle
  cases x with
  | a => exact majority_asym hp hq hr hca (hx c (by decide))
  | b => exact majority_asym hp hq hr hab (hx a (by decide))
  | c => exact majority_asym hp hq hr hbc (hx b (by decide))

/-- No strict social ranking can preserve every majority victory. -/
theorem no_strict_extension :
    ¬ ∃ r : Preference Candidate, StrictRanking r ∧
      ∀ x y, social x y → r x y := by
  rintro ⟨r, hr, h⟩
  obtain ⟨hab, hbc, hca⟩ := cycle
  exact hr.asym (hr.trans (h a b hab) (h b c hbc)) (h c a hca)

end Condorcet
end PhilLib.SocialChoice
