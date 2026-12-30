import PhilLib.Logic.Comparison

/-!
# Expected utility on objective lotteries

Each entry is one equally likely ticket. Outcomes may repeat and two
lotteries may have different ticket counts. We compare rational means
by cross multiplication. The utility scale is nonnegative integral.
-/

namespace PhilLib.Decision
open Comparison
variable {X Y : Type}

/-- A finite uniform draw on tickets, allowing repeated prizes. -/
structure Lottery (X : Type) where
  tickets : List X
  live : 0 < tickets.length

/-- Unnormalized sum on a list of tickets. -/
def total (u : X → Nat) (xs : List X) : Nat := (xs.map u).sum

/-- Weak preference for the first lottery by its normalized expectation. -/
def EU (u : X → Nat) (p q : Lottery X) :=
  total u q.tickets * p.tickets.length ≤ total u p.tickets * q.tickets.length

/-- A one-ticket prospect. -/
def sure (x : X) : Lottery X := ⟨[x], by simp⟩

/-- Concatenation mixes in proportion to the original numbers of tickets. -/
def pool (p q : Lottery X) : Lottery X :=
  ⟨p.tickets ++ q.tickets, by simp only [List.length_append]; have := p.live; omega⟩

/-- Map states to prizes while retaining ticket multiplicity. -/
def Lottery.map (p : Lottery X) (f : X → Y) : Lottery Y :=
  ⟨p.tickets.map f, by simpa using p.live⟩

/-- A choice between certainties recovers the utility ordering. -/
theorem certain_iff (u : X → Nat) :
    Equivalent (fun xy : X × X => EU u (sure xy.1) (sure xy.2))
      (fun xy => u xy.2 ≤ u xy.1) := by
  intro xy
  simp [EU, total, sure]

/-- With equal denominators the unnormalized sum gives the same ordering. -/
theorem equal_size (u : X → Nat) (p q : Lottery X) (e : p.tickets.length = q.tickets.length) :
    EU u p q ↔ total u q.tickets ≤ total u p.tickets := by
  unfold EU
  rw [e]
  exact Nat.mul_le_mul_right_iff q.live

/-- A shared mixture preserves and reflects a comparison when the two
original prospects supply the same fraction of the enlarged lottery. -/
theorem independence (u : X → Nat) (p q : Lottery X) (e : p.tickets.length = q.tickets.length) :
    Equivalent (fun r => EU u (pool p r) (pool q r)) (fun _ => EU u p q) := by
  intro r
  change EU u (pool p r) (pool q r) ↔ EU u p q
  rw [equal_size u (pool p r) (pool q r) (by simp [pool, e]), equal_size u p q e]
  simp [pool, total]

/-- A lottery induces exactly the same preferences as the corresponding
state-contingent acts evaluated under the ticket distribution. -/
theorem induced_iff (p : Lottery X) (u : Y → Nat) :
    Equivalent (fun ab : (X → Y) × (X → Y) => EU u (p.map ab.1) (p.map ab.2))
      (fun ab => total (u ∘ ab.2) p.tickets ≤ total (u ∘ ab.1) p.tickets) := by
  intro ab
  dsimp only
  rw [equal_size _ _ _ (by simp [Lottery.map])]
  simp [Lottery.map, total]

/-- Affine changes of utility scale act linearly on the total. -/
theorem affine_total (u : X → Nat) (a b : Nat) (xs : List X) :
    total (fun x => a * u x + b) xs = a * total u xs + xs.length * b := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    unfold total at *
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih, Nat.mul_add, Nat.succ_mul]
    omega

/-- Positive integral affine transformations preserve every normalized ranking. -/
theorem affine_iff (u : X → Nat) {a : Nat} (positive : 0 < a) (b : Nat) :
    Equivalent (fun pq : Lottery X × Lottery X => EU (fun x => a * u x + b) pq.1 pq.2)
      (fun pq => EU u pq.1 pq.2) := by
  rintro ⟨p,q⟩
  change EU _ p q ↔ EU _ p q
  unfold EU
  rw [affine_total, affine_total, Nat.add_mul, Nat.add_mul,
    Nat.mul_assoc a, Nat.mul_assoc a, Nat.mul_right_comm _ b, Nat.mul_right_comm _ b,
    Nat.mul_comm q.tickets.length p.tickets.length, Nat.add_le_add_iff_right]
  exact Nat.mul_le_mul_left_iff positive

/-- An order-preserving nonlinear change can reverse a comparison under risk. -/
theorem square_reversal :
    Reversal (fun p q : Lottery Nat => EU id p q ∧ ¬ EU id q p)
      (fun p q => EU (fun n => n*n) p q ∧ ¬ EU (fun n => n*n) q p) := by
  refine ⟨sure 3, ⟨[0,5], by decide⟩, ?_, ?_⟩ <;> simp [EU, total, sure]

end PhilLib.Decision
