import PhilLib.Logic.Frames
import PhilLib.Logic.Comparison

/-!
# Agreement under a common prior

Agents condition the same finite, full-support prior on their own information
cells. A posterior that is constant throughout a union of cells also obtains
on the union. Common knowledge supplies one such union for both agents.
-/

namespace PhilLib.Agreement

open Comparison

variable {W : Type}

/-- Natural-number masses encode a finite rational prior up to normalization. -/
structure Prior (W : Type) where
  states : List W
  nodup : states.Nodup
  complete : ∀ w, w ∈ states
  weight : W → Nat
  positive : ∀ w, 0 < weight w

/-- A testable information partition, with knowledge interpreted on its S5 frame. -/
structure Partition (W : Type) where
  cell : W → W → Bool
  s5 : Frame.S5 (fun x y => cell x y = true)

/-- Two worlds are epistemic alternatives exactly when the observations agree. -/
def observe {S : Type} [DecidableEq S] (signal : W → S) : Partition W where
  cell x y := decide (signal x = signal y)
  s5 := by
    refine ⟨⟨fun _ => by simp, ?_⟩, ?_⟩
    · intro x y z h k
      exact decide_eq_true ((of_decide_eq_true h).trans (of_decide_eq_true k))
    · intro x y h
      exact decide_eq_true (of_decide_eq_true h).symm

/-- An exact probability, with no requirement that the fraction be reduced. -/
structure Rate where
  num : Nat
  den : Nat
  positive : 0 < den
  bounded : num ≤ den

/-- Equality of reports by cross multiplication, allowing unreduced fractions. -/
def Same (a b : Rate) := a.num * b.den = b.num * a.den

/-- Sum the given weights on the states passing the test. -/
def mass (f : W → Nat) (C : W → Bool) : List W → Nat
  | [] => 0
  | x :: xs => (if C x then f x else 0) + mass f C xs

/-- Every event containing a state has strictly positive prior mass. -/
theorem mass_positive (μ : Prior W) (C : W → Bool) {x : W} (hx : C x = true) :
    0 < mass μ.weight C μ.states := by
  suffices ∀ xs : List W, x ∈ xs → 0 < mass μ.weight C xs from
    this μ.states (μ.complete x)
  intro xs
  induction xs with
  | nil => simp
  | cons y ys ih =>
    intro h
    rcases List.mem_cons.mp h with rfl | h
    · simp only [mass, hx, ite_true]
      exact Nat.add_pos_left (μ.positive _) _
    · exact Nat.add_pos_right _ (ih h)

/-- In particular, no agent ever conditions on a null information cell. -/
theorem cell_positive (μ : Prior W) (A : Partition W) (x : W) :
    0 < mass μ.weight (A.cell x) μ.states :=
  mass_positive μ _ (A.s5.refl x)

/-- Split the sum on C into the sum on its subset D and the remainder. -/
theorem mass_split (f : W → Nat) (C D : W → Bool)
    (sub : ∀ x, D x = true → C x = true) (xs : List W) :
    mass f C xs = mass f D xs + mass f (fun x => C x && !D x) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [mass, ih]
    by_cases hd : D x = true
    · simp [hd, sub x hd, Nat.add_assoc]
    · simp [Bool.eq_false_iff.mpr hd, Nat.add_left_comm]

/-- The conditional probability equation, homogeneous even for an empty remainder. -/
def Balanced (μ : Prior W) (E : W → Bool) (q : Rate) (C : W → Bool) :=
  mass (fun x => if E x then μ.weight x else 0) C μ.states * q.den =
    mass μ.weight C μ.states * q.num

/-- The agent reports q after conditioning on the actual information cell. -/
def Posterior (μ : Prior W) (A : Partition W) (E : W → Bool) (q : Rate) : Intension W :=
  fun x => Balanced μ E q (A.cell x)

/-- A union of whole information cells. -/
def Closed (A : Partition W) (C : W → Bool) :=
  ∀ x, C x = true → ∀ y, A.cell x y = true → C y = true

/-- A constant cell posterior is preserved on a union of those cells.
The induction removes an entire cell at a time from the event under consideration. -/
theorem aggregate (μ : Prior W) (A : Partition W) (E : W → Bool) (q : Rate)
    (C : W → Bool) (closed : Closed A C)
    (constant : ∀ x, C x = true → Posterior μ A E q x) :
    Balanced μ E q C := by
  suffices ∀ xs : List W, (∀ x, C x = true → x ∈ xs) → Balanced μ E q C from
    this μ.states (fun x _ => μ.complete x)
  intro xs
  induction xs generalizing C with
  | nil =>
    intro cover
    have empty (x : W) : C x = false := by
      cases h : C x with
      | false => rfl
      | true => exact False.elim (List.not_mem_nil (cover x h))
    have zero (f : W → Nat) (ys : List W) : mass f C ys = 0 := by
      induction ys with
      | nil => rfl
      | cons y ys ih => simp [mass, empty, ih]
    simp [Balanced, zero]
  | cons x xs ih =>
    intro cover
    by_cases hx : C x = true
    · let D := fun y => C y && !A.cell x y
      have rest : Balanced μ E q D := by
        apply ih D
        · intro y hy z hyz
          obtain ⟨cy, ny⟩ := Bool.and_eq_true_iff.mp hy
          refine Bool.and_eq_true_iff.mpr ⟨closed y cy z hyz, ?_⟩
          cases hz : A.cell x z with
          | false => rfl
          | true =>
            have hxy := A.s5.trans x z y hz (A.s5.symm y z hyz)
            simp [hxy] at ny
        · exact fun y hy => constant y (Bool.and_eq_true_iff.mp hy).1
        · intro y hy
          obtain ⟨cy, ny⟩ := Bool.and_eq_true_iff.mp hy
          rcases List.mem_cons.mp (cover y cy) with rfl | h
          · simp [A.s5.refl y] at ny
          · exact h
      have first : Balanced μ E q (A.cell x) := constant x hx
      unfold Balanced at first rest ⊢
      rw [mass_split _ C (A.cell x) (closed x hx), mass_split μ.weight C (A.cell x) (closed x hx),
        Nat.add_mul, Nat.add_mul, first, rest]
    · apply ih C closed constant
      intro y hy
      rcases List.mem_cons.mp (cover y hy) with rfl | h
      · contradiction
      · exact h

/-- Both agents know the proposition at the current state. -/
def Mutual (A B : Partition W) (p : Intension W) : Intension W :=
  fun x => Box (fun y z => A.cell y z = true) p x ∧ Box (fun y z => B.cell y z = true) p x

/-- A common-knowledge witness contains the actual state, is closed under either
agent's alternatives and entails the proposition throughout. -/
def Common (A B : Partition W) (p : Intension W) : Intension W :=
  fun x => ∃ C : W → Bool, C x = true ∧ Closed A C ∧ Closed B C ∧ ∀ y, C y = true → p y

/-- Iterating mutual knowledge zero times gives the original proposition. -/
def level (A B : Partition W) (p : Intension W) : Nat → Intension W
  | 0 => p
  | n + 1 => Mutual A B (level A B p n)

/-- The closed-event characterization is equivalent to truth at every finite
depth of mutual knowledge, including depth zero. -/
theorem common_iff_all_levels (A B : Partition W) (p : Intension W) :
    Equivalent (Common A B p) (fun x => ∀ n, level A B p n x) := by
  intro x
  constructor
  · rintro ⟨C, hx, hA, hB, hp⟩ n
    induction n generalizing x with
    | zero => exact hp x hx
    | succ n ih => exact ⟨fun y hy => ih y (hA x hx y hy), fun y hy => ih y (hB x hx y hy)⟩
  · classical
    intro h
    refine ⟨fun y => decide (∀ n, level A B p n y), decide_eq_true h, ?_, ?_, ?_⟩
    · intro y hy z hz
      exact decide_eq_true (fun n => (of_decide_eq_true hy (n + 1)).1 z hz)
    · intro y hy z hz
      exact decide_eq_true (fun n => (of_decide_eq_true hy (n + 1)).2 z hz)
    · exact fun y hy => of_decide_eq_true hy 0

/-- Aumann agreement for two finite information partitions and a common prior.
The fractions may differ in representation, so the conclusion is a cross-product. -/
theorem agreement (μ : Prior W) (A B : Partition W) (E : W → Bool) (a b : Rate)
    {x : W} (h : Common A B (fun y => Posterior μ A E a y ∧ Posterior μ B E b y) x) :
    Same a b := by
  obtain ⟨C, hx, hA, hB, hp⟩ := h
  have ha := aggregate μ A E a C hA (fun y hy => (hp y hy).1)
  have hb := aggregate μ B E b C hB (fun y hy => (hp y hy).2)
  unfold Balanced at ha hb
  unfold Same
  apply Nat.eq_of_mul_eq_mul_left (mass_positive μ C hx)
  rw [← Nat.mul_assoc, ← ha, ← Nat.mul_assoc, ← hb, Nat.mul_right_comm]

namespace Example

/-- The two middle states share both signals but differ on the target event. -/
inductive State where
  | left | west | middle | twin | east | right
  deriving DecidableEq

open State

/-- Six states with double weight on the two endpoints. -/
def prior : Prior State where
  states := [left, west, middle, twin, east, right]
  nodup := by decide
  complete x := by cases x <;> decide
  weight
    | left | right => 2
    | _ => 1
  positive x := by cases x <;> decide

/-- Alice groups middle, twin and east in one information cell. -/
def alice : Partition State := observe fun x =>
  match x with
  | left | west => 0
  | middle | twin | east => 1
  | right => 2

/-- Bob groups west, middle and twin in one information cell. -/
def bob : Partition State := observe fun x =>
  match x with
  | left => 0
  | west | middle | twin => 1
  | east | right => 2

/-- The event consisting of the left, middle and east states. -/
def target : State → Bool
  | left | middle | east => true
  | _ => false

/-- The higher posterior report of two thirds. -/
def high : Rate := ⟨2, 3, by decide, by decide⟩
/-- The lower posterior report of one third. -/
def low : Rate := ⟨1, 3, by decide, by decide⟩

/-- Alice reports the higher rate and Bob the lower rate for the same event. -/
def reports : Intension State :=
  fun y => Posterior prior alice target high y ∧ Posterior prior bob target low y

/-- With the same prior, both agents know both reports at the middle state,
yet Alice assigns two thirds and Bob assigns one third. -/
theorem mutual_disagreement :
    Mutual alice bob reports middle ∧ ¬ Same high low := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro y
    unfold reports Posterior Balanced
    cases y <;> decide
  · intro y
    unfold reports Posterior Balanced
    cases y <;> decide
  · unfold Same
    decide

/-- Common knowledge strictly strengthens one round of mutual knowledge
even for fully supported finite partitions. -/
theorem common_stronger :
    Strict (fun p => Common alice bob p middle) (fun p => Mutual alice bob p middle) where
  forward p h := (common_iff_all_levels alice bob p middle).mp h 1
  converseFails := ⟨reports, mutual_disagreement.1, fun h =>
    mutual_disagreement.2 (agreement prior alice bob target high low h)⟩
  witness := ⟨fun _ => True, fun _ => true, rfl, fun _ _ _ _ => rfl,
    fun _ _ _ _ => rfl, fun _ _ => trivial⟩

/-- The favored state has twice the mass of its alternative. -/
def biased (favor : Bool) : Prior Bool where
  states := [false, true]
  nodup := by decide
  complete x := by cases x <;> decide
  weight x := if x = favor then 2 else 1
  positive x := by cases x <;> cases favor <;> decide

/-- A constant signal that leaves both states possible. -/
def uninformative : Partition Bool := observe fun _ => ()

/-- With different priors the reports can be common knowledge and unequal
even when the agents have exactly the same information partition. -/
theorem different_priors :
    Common uninformative uninformative
      (fun y => Posterior (biased true) uninformative id high y ∧
        Posterior (biased false) uninformative id low y) true ∧ ¬ Same high low := by
  refine ⟨⟨fun _ => true, rfl, fun _ _ _ _ => rfl, fun _ _ _ _ => rfl, ?_⟩,
    mutual_disagreement.2⟩
  intro y _
  exact ⟨rfl, rfl⟩

end Example


namespace Original

/-- Aumann (1976, p. 1237) uses four equally likely states. -/
inductive World where
  | alpha | beta | gamma | delta
  deriving DecidableEq

open World

/-- The uniform prior on the four states in the printed example. -/
def uniform : Prior World :=
  ⟨[alpha,beta,gamma,delta],by decide,fun x => by cases x <;> decide,
    fun _ => 1,fun _ => by decide⟩

/-- Agent one distinguishes the first pair from the second pair. -/
def first : Partition World := observe fun w => w == alpha || w == beta

/-- Agent two distinguishes the last state from the other three. -/
def second : Partition World := observe fun w => w == delta

/-- The event contains just the first and last states. -/
def event (w : World) := w == alpha || w == delta

/-- One half is the first agent's posterior in either cell. -/
def half : Rate := ⟨1,2,by decide,by decide⟩

/-- The two report values jointly at issue at alpha. -/
def reports : Intension World :=
  fun w => Posterior uniform first event half w ∧ Posterior uniform second event Example.low w

/-- Mutual knowledge of the reports coexists with disagreement at alpha.
Gamma remains live for agent two, and at gamma agent one considers delta possible. -/
theorem four_state :
    Mutual first second reports alpha ∧ ¬ Same half Example.low ∧
    second.cell alpha gamma = true ∧ first.cell gamma delta = true ∧ ¬ reports delta := by
  refine ⟨⟨?_,?_⟩,?_,rfl,rfl,?_⟩
  · intro y
    unfold reports Posterior Balanced
    cases y <;> decide
  · intro y
    unfold reports Posterior Balanced
    cases y <;> decide
  · unfold Same
    decide
  · unfold reports Posterior Balanced
    decide

/-- The disagreement already excludes common knowledge in the four-state model. -/
theorem not_common : ¬ Common first second reports alpha :=
  fun h => four_state.2.1 (agreement uniform first second event half Example.low h)

end Original

end PhilLib.Agreement
