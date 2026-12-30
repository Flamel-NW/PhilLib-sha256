import PhilLib.Epistemology.Virtue
import PhilLib.Epistemology.Testimony
import PhilLib.Epistemology.DutchBook

/-! Independent client checks on the four completed epistemological topics. -/

namespace PhilLibTest.EpistemologyCompletion

open PhilLib Comparison

section
open CausalKnowledge

example : Appropriate prediction ∧ ¬ Path (Link prediction) prediction.fact prediction.formation :=
  ⟨prediction_fork.1, fun h => prediction_fork.2 ⟨prediction_fork.1.1, h⟩⟩

example : Bare (report True False) ∧ ¬ Appropriate (report True False) :=
  ⟨report_bare _ _, fun h => ((report_iff (True,False)).mp h).2⟩

example : Bare (report False True) ∧ ¬ Appropriate (report False True) :=
  ⟨report_bare _ _, fun h => ((report_iff (False,True)).mp h).1⟩

example : Strict (FromFact (E := Event)) Bare := directed_strict.trans appropriate_strict

example {X : Type} {r : Relation X} {x y z : X} (p : Path r x y) (q : Path r y z) :
    Connected r x z := relay (.inl p) q

end

section
open Virtue

example : Apt (trial true false) ∧ ¬ SafeAt 1 (trial true false) :=
  ⟨(trial_apt _ _).mpr rfl, fun h => Bool.false_ne_true ((trial_safe _ _).mp h).symm⟩

example : SafeAt 1 (trial false true) ∧ ¬ Apt (trial false true) :=
  ⟨(trial_safe _ _).mpr rfl, fun h => Bool.false_ne_true ((trial_apt _ _).mp h).symm⟩

example : Adroit (adverse True) ∧ ¬ Accurate (adverse True) :=
  ⟨⟨trivial, fun _ h _ => h⟩, Bool.false_ne_true⟩

example : ¬ Reflective (trial false false) (trial false true) :=
  fun h => Bool.false_ne_true ((trial_apt _ _).mp h.2.1).symm

example : SafeAt 0 (trial true false) := by
  intro x
  cases x with
  | false => exact fun h => False.elim (Nat.not_succ_le_zero _ h)
  | true => exact fun _ _ => rfl

end

section
open Testimony

example : Generates (exchange False True True True) :=
  ⟨false,true,⟨rfl,rfl⟩,trivial,fun h => h.1⟩

example : ¬ Sufficient interrupted :=
  fun h => h none (some false) (.inl ⟨rfl,rfl⟩) (show none ≠ some false by decide) trivial rfl

example : ¬ Necessary interrupted :=
  fun h => h (some false) (some true) (.inr ⟨rfl,rfl⟩) (show some true ≠ some false by decide) rfl

example : Generated (bases False true) ∧ ¬ Inherits (bases False true) :=
  ⟨⟨false,true,⟨⟨rfl,rfl⟩,id,trivial⟩,id⟩, fun h => ((bases_iff ..).mp h).1⟩

example : PriorReasons (bases True true).network ∧ ¬ Inherits (bases True true) :=
  ⟨(exchange_iff ..).2.2.mpr trivial, fun h => Bool.false_ne_true ((bases_iff ..).mp h).2.symm⟩

-- If the listener already had justification, a static status gap alone cannot show acquisition.
example : let m := { bases False true with before := fun _ => True }
    NewReasons m.network ∧ ¬ Generated m := by
  refine ⟨⟨false,true,⟨rfl,rfl⟩,trivial,id⟩, ?_⟩
  rintro ⟨_,_,h,_⟩
  exact h.2.1 trivial

example : ¬ Hybrid (occasion False True True id true) := fun h => h.1

end

section
open Credence

def revised := condition flat news (by change 0 < 2; decide)

example : revised.quote (atom none) = 1 ∧ revised.scale = 2 ∧
    revised.quote (atom (some true)) = 0 := ⟨rfl,rfl,rfl⟩

example : Coherent revised := coherent_update (coherent_weighted _ _ _) (condition_update ..)

example : ¬ Update concentrated (atom (some false)) flat :=
  fun h => (Nat.lt_irrefl 0) h.1

example : Coherent concentrated ∧ Certain news concentrated ∧ ¬ Update flat news concentrated := by
  refine ⟨coherent_weighted _ _ _, rfl, fun h => ?_⟩
  have bad := h.2 (atom none)
  change 1 * 2 = 1 * 1 at bad
  contradiction

example : NoBook concentrated ∧ ¬ NoWeakBook concentrated := by
  refine ⟨(dutch_iff three _).mp (coherent_weighted _ _ _), fun h => ?_⟩
  exact (Nat.lt_irrefl 0) (((weak_iff three _).mp h).2 (some false))

-- With every price set to one, two complementary tickets cost two and pay one.
def inflated : Book Bool := ⟨1, by decide, fun _ => 1⟩

example : ¬ NoBook inflated :=
  fun h => h [id, outside id] [] (by
    intro x
    cases x <;> simp [inflated, receipts, bill, payout, outside])

example : ¬ Coherent inflated :=
  fun h => (show ¬ 1 + 1 = 1 by decide) (complement h id)

example (μ : Agreement.Prior Bool) (x : Bool) :
    NoBook (priorBook μ x) :=
  (dutch_iff (space μ) _).mp (coherent_prior μ x)

example : Agree (condition revised news (by change 0 < 2; decide)) revised := by
  have u : Update flat news revised := condition_update ..
  have q := successive u (condition_update revised news (by change 0 < 2; decide))
  have e : meet news news = news := by funext x; simp [meet]
  rw [e] at q
  exact unique q u

end
end PhilLibTest.EpistemologyCompletion
