import PhilLib.Epistemology.Conditionalization

/-!
# Finite Dutch books with exact prices

A ticket costs the quoted price and pays the book's unit on its event.
The bettor accepts both sides and any finite package at these prices.
Receipts and obligations are compared in natural numbers without subtraction.
No premise here identifies rational belief with willingness to trade.
-/

namespace PhilLib.Credence

open Comparison Agreement

variable {W : Type}

/-- Sum the acquisition prices of a list of tickets, allowing repetitions. -/
def bill (b : Book W) : List (Event W) → Nat
  | [] => 0
  | a :: t => b.quote a + bill b t

/-- Total amount paid out by tickets when the possibility w obtains. -/
def payout (b : Book W) (w : W) : List (Event W) → Nat
  | [] => 0
  | a :: t => (if a w then b.scale else 0) + payout b w t

/-- Ticket proceeds on purchases plus the initial receipts from sales. -/
def receipts (b : Book W) (buy sell : List (Event W)) (w : W) :=
  payout b w buy + bill b sell

/-- No package of purchases and sales imposes a strictly negative net payoff
at every possibility. Exchange buy and sell to get the amount owed. -/
def NoBook (b : Book W) :=
  ∀ buy sell, ¬ ∀ w, receipts b buy sell w < receipts b sell buy w

/-- Also exclude packages that never gain and sometimes lose. -/
def NoWeakBook (b : Book W) :=
  ∀ buy sell, (∀ w, receipts b buy sell w ≤ receipts b sell buy w) →
    ¬ ∃ w, receipts b buy sell w < receipts b sell buy w

/-- Any two portfolios with identical statewise payoffs must command equal prices. -/
theorem same_price {b : Book W} (h : NoBook b) {a f : List (Event W)}
    (eq : ∀ w, payout b w a = payout b w f) : bill b a = bill b f := by
  apply Nat.le_antisymm
  · exact Nat.le_of_not_gt fun g => h a f fun w => by
      unfold receipts
      rw [eq w]
      exact Nat.add_lt_add_left g _
  · exact Nat.le_of_not_gt fun g => h f a fun w => by
      unfold receipts
      rw [eq w]
      exact Nat.add_lt_add_left g _

/-- Unit bets suffice for the necessity of finite additivity and normalization. -/
theorem noBook_coherent : Implies (NoBook (W := W)) Coherent := by
  intro b h
  constructor
  · apply Nat.le_antisymm
    · exact Nat.le_of_not_gt fun g => h [full] [] fun _ => by
        simpa [receipts, bill, payout, full] using g
    · exact Nat.le_of_not_gt fun g => h [] [full] fun _ => by
        simpa [receipts, bill, payout, full] using g
  · intro a f d
    have eq : bill b [union a f] = bill b [a,f] := by
      apply same_price h
      intro w
      cases x : a w <;> cases y : f w
      · simp [payout, union, x, y]
      · simp [payout, union, x, y]
      · simp [payout, union, x, y]
      · exact (d w x y).elim
    simpa [bill] using eq

/-- Unnormalized expectation in a finite weighted space. -/
def total (weights f : W → Nat) : List W → Nat
  | [] => 0
  | x :: xs => weights x * f x + total weights f xs

/-- Pointwise addition commutes with summing weighted payoffs. -/
theorem total_add (μ f g : W → Nat) (xs : List W) :
    total μ (fun x => f x + g x) xs = total μ f xs + total μ g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [total, Nat.mul_add, ih]
    omega

/-- The weighted sum of a constant is its product with total mass. -/
theorem total_const (μ : W → Nat) (n : Nat) (xs : List W) :
    total μ (fun _ => n) xs = mass μ full xs * n := by
  induction xs with
  | nil => simp [total, mass]
  | cons x xs ih => simp [total, mass, full, ih, Nat.add_mul]

/-- The weighted sum of a unit payoff reads off the event mass. -/
theorem total_ticket (μ : W → Nat) (n : Nat) (a : Event W) (xs : List W) :
    total μ (fun x => if a x then n else 0) xs = mass μ a xs * n := by
  induction xs with
  | nil => simp [total, mass]
  | cons x xs ih =>
    cases e : a x <;> simp [total, mass, ih, Nat.add_mul, e]

/-- Weighted payoffs respect pointwise comparison. -/
theorem total_mono (μ f g : W → Nat) (h : ∀ x, f x ≤ g x) (xs : List W) :
    total μ f xs ≤ total μ g xs := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih => exact Nat.add_le_add (Nat.mul_le_mul_left _ (h x)) ih

/-- One strictly worse outcome of positive weight forces a strict expectation loss. -/
theorem total_strict (μ f g : W → Nat) (h : ∀ x, f x ≤ g x) (x : W)
    (p : 0 < μ x) (s : f x < g x) (xs : List W) (mem : x ∈ xs) :
    total μ f xs < total μ g xs := by
  induction xs with
  | nil => cases mem
  | cons y ys ih =>
    rw [total,total]
    rcases List.mem_cons.mp mem with e | m
    · subst y
      exact Nat.add_lt_add_of_lt_of_le (Nat.mul_lt_mul_of_pos_left s p) (total_mono μ f g h _)
    · exact Nat.add_lt_add_of_le_of_lt (Nat.mul_le_mul_left _ (h y)) (ih m)

variable [DecidableEq W]

/-- On a coherent book the weighted payoff equals the billed amount times the scale. -/
theorem fair_tickets (Ω : Space W) {b : Book W} (h : Coherent b) (a : List (Event W)) :
    total (weights b) (fun x => payout b x a) Ω.states = bill b a * b.scale := by
  induction a with
  | nil => simp [bill, payout, total_const]
  | cons e a ih =>
    simp only [payout, bill, total_add, total_ticket, ih, Nat.add_mul]
    rw [← ((atomic_iff Ω b).mp h).2 e]

/-- Total receipts and total obligations have identical expectations. -/
theorem balanced (Ω : Space W) {b : Book W} (h : Coherent b) (a f : List (Event W)) :
    total (weights b) (receipts b a f) Ω.states =
      total (weights b) (receipts b f a) Ω.states := by
  unfold receipts
  rw [total_add,total_add, fair_tickets Ω h, fair_tickets Ω h, total_const, total_const,
    ← ((atomic_iff Ω b).mp h).2 full, h.norm]
  ac_rfl

/-- Normalization guarantees at least one possibility of positive weight. -/
theorem some_positive (Ω : Space W) {b : Book W} (h : Coherent b) :
    ∃ x, 0 < weights b x := by
  apply Classical.byContradiction
  intro n
  have z (x : W) : weights b x = 0 := Nat.eq_zero_of_not_pos (fun p => n ⟨x,p⟩)
  have m (xs : List W) : mass (weights b) full xs = 0 := by
    induction xs with
    | nil => rfl
    | cons x xs ih => simp [mass, z, ih]
  have a := ((atomic_iff Ω b).mp h).2 full
  rw [h.norm, m] at a
  exact Nat.ne_of_gt b.positive a

/-- The converse Dutch book theorem on finite spaces, paired with necessity. -/
theorem dutch_iff (Ω : Space W) : Equivalent Coherent (NoBook (W := W)) := by
  intro b
  refine ⟨?_, noBook_coherent b⟩
  intro h a f loss
  obtain ⟨x,p⟩ := some_positive Ω h
  exact (Nat.ne_of_lt (total_strict _ _ _ (fun w => Nat.le_of_lt (loss w))
    x p (loss x) _ (Ω.complete x))) (balanced Ω h a f)

/-- Regularity on a finite space means every singleton has positive probability. -/
def Regular (b : Book W) := ∀ x, 0 < weights b x

/-- Avoiding weak books requires regularity as well as coherence. -/
theorem weak_iff [Nonempty W] (Ω : Space W) :
    Equivalent NoWeakBook (fun b : Book W => Coherent b ∧ Regular b) := by
  intro b
  constructor
  · intro h
    obtain ⟨w⟩ := (inferInstance : Nonempty W)
    have n : NoBook b := fun a f l => h a f (fun x => Nat.le_of_lt (l x)) ⟨w, l w⟩
    refine ⟨noBook_coherent b n, ?_⟩
    intro x
    apply Nat.pos_of_ne_zero
    intro z
    change b.quote (atom x) = 0 at z
    apply h [] [atom x]
    · intro y
      simp [receipts, payout, bill, z]
    · exact ⟨x, by simp [receipts, payout, bill, z, atom, b.positive]⟩
  · rintro ⟨h, reg⟩ a f l ⟨x, s⟩
    exact (Nat.ne_of_lt (total_strict _ _ _ l x (reg x) s _ (Ω.complete x)))
      (balanced Ω h a f)

/-- Concentrating on one possibility avoids sure losses but permits a
weak book. Equal weights prevent both. -/
theorem weak_strict : Strict (NoWeakBook (W := Option Bool)) NoBook := by
  refine ⟨fun _ h a f l => h a f (fun x => Nat.le_of_lt (l x)) ⟨none,l none⟩,
    ⟨concentrated, (dutch_iff three _).mp (coherent_weighted _ _ _), ?_⟩,
    flat, (weak_iff three _).mpr ⟨coherent_weighted _ _ _,?_⟩⟩
  · intro h
    have p := ((weak_iff three _).mp h).2 (some false)
    exact (Nat.lt_irrefl 0) p
  · intro x
    cases x with
    | none => exact Nat.zero_lt_succ _
    | some b => cases b <;> exact Nat.zero_lt_succ _

end PhilLib.Credence
