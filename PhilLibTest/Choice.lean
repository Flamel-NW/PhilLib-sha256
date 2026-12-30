import PhilLib.Decision.Subjective
import PhilLib.Decision.Ambiguity
import PhilLib.Social.Range

/-! External uses of the voting theorems, the representation and the urn. -/

open PhilLib PhilLib.Comparison

namespace PhilLibTest.Choice
open SocialChoice Condorcet Candidate

def three : Agenda Candidate :=
  ⟨⟨byRank rank₁, individual_orders.1⟩, a, b, c, by decide, by decide, by decide⟩

def two : Roll Bool := ⟨[false,true], by intro i; cases i <;> simp⟩

example {F : Welfare Bool Candidate} (h : ArrowRule F) : Dictatorial F := h.dictator three two
example {F : Welfare Bool Candidate} (h : Projection F) : IIA F :=
  ((arrow three two F).mpr h).independent

example : ¬ Compatible (ArrowRule (V := Bool) (A := Candidate)) (fun F => ¬ Dictatorial F) :=
  (arrow_conflict three two false).incompatible

example {f : Choice Bool Candidate} (s : StrategyProof f) (o : Onto f) :
    Projection (induced f) :=
  (arrow three two _).mp (reduction o (strategy_monotone two _ s))

example {f : Choice Bool Candidate} (o : Onto f) (no : ¬ ChoosesTop f) :
    ∃ (p q : Profile Bool Candidate) (i : Bool),
      (∀ j, j ≠ i → p j = q j) ∧ (p i).above (f q) (f p) :=
  manipulation three two f ⟨o, no⟩

example {V A : Type} (s : A → Prop) (d : Agenda {x // s x}) (base : Ballot A) (r : Roll V)
    (f : Choice V A) (e : RangeIs s f) (h : StrategyProof f) : RangeTop s f :=
  ((range_iff s d base r f).mp ⟨e, h⟩).2

example : StrategyProof veto := veto_strategy
example : ∃ f : Choice Bool Bool, (Onto f ∧ StrategyProof f) ∧ ¬ ChoosesTop f := binary_exception

open Decision
def even : Lottery Nat := ⟨[0, 6], by decide⟩
example : EU id (sure 3) even ∧ EU id even (sure 3) := by simp [EU, sure, even, total]

example : EU (fun n => 2 * n + 7) (sure 3) even :=
  (affine_iff id (a := 2) (by decide) 7 (sure 3, even)).mpr (by simp [EU, sure, even, total])

example (r : Lottery Nat) : EU id (pool even r) (pool ⟨[3,3], by decide⟩ r) :=
  (independence id even ⟨[3,3], by decide⟩ rfl r).mpr (by simp [EU, even, total])

def worlds : Credence.Space Bool :=
  ⟨[false,true], by simp, fun i => by cases i <;> simp⟩

def binaryScale : Scale false true :=
  ⟨fun x => if x then 2 else 0, rfl, by decide⟩

def table : Scores worlds false true :=
  ⟨fun w x => if x then (if w then 5 else 1) else 0, fun _ => rfl, by decide⟩

example : ∃ b, Represents binaryScale table b := by
  apply (representation worlds binaryScale table).mp
  intro w x
  cases w <;> cases x <;> rfl

example (b : Bool → Nat) (h : Represents binaryScale table b) : b true = 5 ∧ b false = 1 := by
  rw [unique_weights h]
  exact ⟨rfl,rfl⟩

open Urn

example (p : Lottery Color) : ¬ Ellsberg (precise p) :=
  fun h => sure_conflict.incompatible
    ⟨⟨_, fun _ _ a b => Nat.lt_asymm a b⟩, precise_sure p, h⟩

example : ¬ SureThing (maxmin uncertain) :=
  fun h => sure_conflict.incompatible ⟨⟨_, lower_asymm⟩, h, ambiguity⟩

example (p : Lottery Color) (f g : Color → Nat) :
    maxmin (known p) f g ↔ precise p f g := risk_iff p (f,g)

end PhilLibTest.Choice
