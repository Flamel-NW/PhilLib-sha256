import Std

/-!
# Preference laws and the Condorcet paradox

The preference lemmas apply independently of voter counts. The majority
example fixes three voters, with arbitrary alternatives and strict preferences.
-/

namespace PhilLib.SocialChoice

universe u v
variable {A : Type u}

/-- A binary comparison of alternatives, with ranking axioms supplied separately. -/
abbrev Preference (A : Type u) := A → A → Prop

/-- Irreflexivity and transitivity exclude opposite victories even on
an incomplete relation. No comparison between distinct options is required. -/
theorem Preference.asym_of_irrefl_trans {r : Preference A} (irr : ∀ x, ¬ r x x)
    (tr : ∀ x y z, r x y → r y z → r x z) {x y : A} (h : r x y) : ¬ r y x :=
  fun k => irr x (tr x y x h k)

/-- For one candidate, only the challengers in the given menu need be
represented by a higher score. Membership of the candidate is a separate
condition. Ties survive and no existence of an optimum is asserted. -/
theorem Preference.undefeated_on_iff (r : Preference A) (score : A → Nat) (menu : A → Prop)
    (x : A) (agrees : ∀ y, menu y → (r y x ↔ score x < score y)) :
    (∀ y, menu y → ¬ r y x) ↔ ∀ y, menu y → score y ≤ score x :=
  forall_congr' fun y => forall_congr' fun hy => (not_congr (agrees y hy)).trans Nat.not_lt

/-- When the type itself is the feasible set, a local representation
of defeats suffices to characterize maximizing alternatives. -/
theorem Preference.undefeated_iff (r : Preference A) (score : A → Nat)
    (x : A) (agrees : ∀ y, r y x ↔ score x < score y) :
    (∀ y, ¬ r y x) ↔ ∀ y, score y ≤ score x := by
  have on := Preference.undefeated_on_iff r score (fun _ => True) x (fun y _ => agrees y)
  exact ⟨fun h y => on.mp (fun z _ => h z) y trivial,
    fun h y => on.mpr (fun z _ => h z) y trivial⟩

/-- A strict total order excludes indifference between distinct options. -/
structure StrictRanking (r : Preference A) : Prop where
  irrefl : ∀ x, ¬ r x x
  trans : ∀ {x y z}, r x y → r y z → r x z
  total : ∀ {x y}, x ≠ y → r x y ∨ r y x

/-- Strict preferences cannot run in both directions. -/
theorem StrictRanking.asym {r : Preference A} (hr : StrictRanking r)
    {x y : A} (hxy : r x y) : ¬ r y x :=
  Preference.asym_of_irrefl_trans hr.irrefl (fun _ _ _ => hr.trans) hxy

/-- Off the diagonal a single comparison determines its reverse on
strict total rankings. This fails when distinct candidates can tie. -/
theorem StrictRanking.reverse_iff {r : Preference A} (hr : StrictRanking r)
    {x y : A} (ne : x ≠ y) : r y x ↔ ¬ r x y :=
  ⟨hr.asym, (hr.total ne).resolve_left⟩

/-- An injective description map pulls a strict ranking back to the
alternatives. Unused descriptions present no obstacle. -/
theorem StrictRanking.pullback {B : Type v} {r : Preference A} (hr : StrictRanking r)
    (f : B → A) (inj : ∀ x y, f x = f y → x = y) :
    StrictRanking (fun x y => r (f x) (f y)) :=
  ⟨fun _ => hr.irrefl _, fun a b => hr.trans a b,
    fun ne => hr.total (fun e => ne (inj _ _ e))⟩

/-- A lower numerical rank represents a strictly better alternative. -/
def byRank (rank : A → Nat) : Preference A := fun x y => rank x < rank y

/-- Distinct numerical ranks induce a strict total order. -/
theorem strictRanking_byRank (rank : A → Nat)
    (hinj : ∀ x y, rank x = rank y → x = y) :
    StrictRanking (byRank rank) := by
  have lower : StrictRanking (fun x y : Nat => x < y) :=
    ⟨Nat.lt_irrefl, fun a b => Nat.lt_trans a b, Nat.lt_or_gt_of_ne⟩
  exact lower.pullback rank hinj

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

/-- An alternative preferred to every distinct rival. -/
def CondorcetWinner (r : Preference A) (x : A) : Prop :=
  ∀ y, y ≠ x → r x y

namespace Condorcet

/-- The three alternatives of the voting example. -/
inductive Candidate where
  | a | b | c
  deriving DecidableEq

open Candidate

/-- The first voter ranks a above b above c. -/
def rank₁ : Candidate → Nat
  | a => 0
  | b => 1
  | c => 2

/-- The second voter ranks b above c above a. -/
def rank₂ : Candidate → Nat
  | a => 2
  | b => 0
  | c => 1

/-- The third voter ranks c above a above b. -/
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

/-- The pairwise majority relation obtained from the three rankings. -/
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
