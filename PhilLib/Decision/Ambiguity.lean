import PhilLib.Decision.Lottery

/-!
# Risk and ambiguity in a three-color urn

A precise prior induces an additive score and common consequences cancel.
A set of possible priors supports a lower expectation. Comparing lower bounds
makes sense for any nonempty collection with a common ticket denominator.
-/

namespace PhilLib.Decision
open Comparison

variable {W : Type}

/-- A strict ranking on state-contingent utility acts. -/
abbrev Ranking (W : Type) := (W → Nat) → (W → Nat) → Prop

/-- Maximize expected utility under one given draw. -/
def precise (p : Lottery W) : Ranking W := fun f g => total g p.tickets < total f p.tickets

/-- A nonempty collection of distributions with a common denominator. -/
structure Ambiguity (W : Type) where
  allows : Lottery W → Prop
  possible : ∃ p, allows p
  equal : ∀ p q, allows p → allows q → p.tickets.length = q.tickets.length

/-- A lower bound on the expected utility numerator under every allowed distribution. -/
def Guarantees (m : Ambiguity W) (f : W → Nat) (k : Nat) :=
  ∀ p, m.allows p → k ≤ total f p.tickets

/-- Strictly greater lower expectation, witnessed by a threshold. -/
def maxmin (m : Ambiguity W) : Ranking W :=
  fun f g => ∃ k, Guarantees m f k ∧ ¬ Guarantees m g k

/-- Unambiguous risk represented as a singleton set of priors. -/
def known (p : Lottery W) : Ambiguity W :=
  ⟨fun q => q = p, ⟨p, rfl⟩, fun _ _ h k => by rw [h,k]⟩

/-- Lower-expectation ranking coincides with ordinary expectation on a singleton. -/
theorem risk_iff (p : Lottery W) :
    Equivalent (fun fg : (W → Nat) × (W → Nat) => maxmin (known p) fg.1 fg.2)
      (fun fg => precise p fg.1 fg.2) := by
  rintro ⟨f,g⟩
  constructor
  · rintro ⟨i, h, no⟩
    have bad : ¬ i ≤ total g p.tickets := fun a => no (by rintro _ rfl; exact a)
    exact Nat.lt_of_lt_of_le (Nat.lt_of_not_ge bad) (h p rfl)
  · intro h
    exact ⟨total f p.tickets, by rintro _ rfl; exact Nat.le_refl _,
      fun a => (Nat.not_le.mpr h) (a p rfl)⟩

/-- Paste one common consequence outside the event being compared. -/
def paste (e : W → Bool) (f c : W → Nat) (w : W) := if e w then f w else c w

/-- Sure-thing cancellation in a strict preference. -/
def SureThing (r : Ranking W) := ∀ e f g c d,
  r (paste e f c) (paste e g c) ↔ r (paste e f d) (paste e g d)

/-- Exchanging the common consequences preserves the cross-sum of scores. -/
theorem exchange_sum (l : List W) (e : W → Bool) (f g c d : W → Nat) :
    total (paste e f c) l + total (paste e g d) l =
      total (paste e f d) l + total (paste e g c) l := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    unfold total at *
    simp only [List.map_cons, List.sum_cons]
    have a : paste e f c x + paste e g d x = paste e f d x + paste e g c x := by
      cases h : e x <;> simp [paste, h, Nat.add_comm]
    omega

/-- A single prior never reverses a strict comparison just because the common part changes. -/
theorem precise_sure (p : Lottery W) : SureThing (precise p) := by
  intro e f g c d
  have := exchange_sum p.tickets e f g c d
  unfold precise
  omega

namespace Urn

/-- Three payoff-relevant colors. -/
inductive Color where
  | red | black | yellow
  deriving DecidableEq

open Color

/-- The two extremal distributions put the unspecified mass on one color each. -/
def endpoint (x : Color) : Lottery Color := ⟨[red, x, x], by simp⟩

/-- One third is red. The remaining two thirds can be black or yellow. -/
def uncertain : Ambiguity Color where
  allows p := p = endpoint black ∨ p = endpoint yellow
  possible := ⟨_, .inl rfl⟩
  equal := by
    rintro _ _ (rfl|rfl) (rfl|rfl) <;> rfl

/-- A unit prize exactly on the selected color. -/
def bet (x : Color) (y : Color) : Nat := if y = x then 1 else 0

/-- Both bets receive the same payoff k on yellow. -/
def ticket (x : Color) (k : Nat) := paste (· != yellow) (bet x) (fun _ => k)

/-- Prefer red alone to black alone and black-or-yellow to red-or-yellow. -/
def Ellsberg (r : Ranking Color) :=
  r (ticket red 0) (ticket black 0) ∧ r (ticket black 1) (ticket red 1)

/-- Worst-case evaluation compares the smaller of two expectation numerators. -/
theorem lower_iff (f : Color → Nat) :
    Equivalent (Guarantees uncertain f)
      (fun k => k ≤ total f [red,black,black] ∧ k ≤ total f [red,yellow,yellow]) := by
  intro k
  constructor
  · exact fun h => ⟨h _ (.inl rfl), h _ (.inr rfl)⟩
  · rintro h _ (rfl|rfl)
    · exact h.1
    · exact h.2

/-- The strict Ellsberg pattern arises from the two endpoint distributions. -/
theorem ambiguity : Ellsberg (maxmin uncertain) := by
  refine ⟨⟨1, (lower_iff _ _).mpr ?_, ?_⟩, ⟨2, (lower_iff _ _).mpr ?_, ?_⟩⟩
  · decide
  · exact fun h => (by decide : ¬ 1 ≤ total (ticket black 0) [red,yellow,yellow])
      ((lower_iff _ _).mp h).2
  · decide
  · exact fun h => (by decide : ¬ 2 ≤ total (ticket red 1) [red,black,black])
      ((lower_iff _ _).mp h).1

/-- Rankings used as strict preferences must be asymmetric. -/
def Asymmetric (r : Ranking Color) := ∀ f g, r f g → ¬ r g f

/-- Lower expectations cannot strictly exceed one another in both directions. -/
theorem lower_asymm : Asymmetric (maxmin uncertain) := by
  rintro f g ⟨i, a, b⟩ ⟨j, c, d⟩
  rcases Nat.le_total i j with u | u
  · exact b (fun p h => Nat.le_trans u (c p h))
  · exact d (fun p h => Nat.le_trans u (a p h))

/-- Among asymmetric rankings the Ellsberg pair conflicts with sure-thing cancellation. -/
theorem sure_conflict :
    Conflict (fun r : {r // Asymmetric r} => SureThing r.val) (fun r => Ellsberg r.val) := by
  let p := endpoint black
  refine ⟨⟨⟨precise p, fun _ _ a b => Nat.lt_asymm a b⟩, precise_sure p⟩,
    ⟨⟨_, lower_asymm⟩, ambiguity⟩, ?_⟩
  rintro ⟨r, h, a, b⟩
  exact r.property _ _ ((h (· != yellow) (bet red) (bet black)
    (fun _ => 0) (fun _ => 1)).mp a) b

/-- The lower-expectation family strictly extends the precise family on this act space. -/
theorem extension :
    Strict (fun r : Ranking Color => ∃ p, r = precise p)
      (fun r => ∃ m, r = maxmin m) := by
  refine ⟨?_, ⟨maxmin uncertain, ⟨_, rfl⟩, ?_⟩, ⟨_, endpoint black, rfl⟩⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨known p, funext fun f => funext fun g => propext (risk_iff p (f,g)).symm⟩
  · rintro ⟨p, e⟩
    have h : SureThing (maxmin uncertain) := e.symm ▸ precise_sure p
    exact sure_conflict.incompatible ⟨⟨_, lower_asymm⟩, h, ambiguity⟩


/-- A family of possible counts of black balls, with at least one feasible count.
Only counts from zero to sixty can occur in the urn. -/
structure Counts where
  allows : Nat → Prop
  feasible : ∃ b y, allows b ∧ b + y = 60

/-- A full-size draw list for a given composition, with thirty known red balls. -/
def bag (b y : Nat) : Lottery Color :=
  ⟨List.replicate 30 red ++ List.replicate b black ++ List.replicate y yellow,by simp⟩

/-- Every admitted composition has the same ninety-ticket denominator. -/
def family (s : Counts) : Ambiguity Color where
  allows p := ∃ b y, s.allows b ∧ b + y = 60 ∧ p = bag b y
  possible := by
    obtain ⟨b,y,h,e⟩ := s.feasible
    exact ⟨_,b,y,h,e,rfl⟩
  equal := by
    rintro _ _ ⟨b,y,_,e,rfl⟩ ⟨c,z,_,f,rfl⟩
    simp only [bag,List.length_append,List.length_replicate]
    omega

/-- Scores of arbitrary color acts on the ninety-ball representation. -/
theorem bag_score (b y : Nat) (f : Color → Nat) :
    total f (bag b y).tickets = 30 * f red + b * f black + y * f yellow := by
  have repeatSum (n : Nat) (x : Color) :
      ((List.replicate n x).map f).sum = n * f x := by
    induction n with
    | zero => simp
    | succ n ih => simp only [List.replicate_succ,List.map_cons,List.sum_cons,ih,Nat.succ_mul,Nat.add_comm]
  simp only [total,bag,List.map_append,List.sum_append,repeatSum]

/-- Under lower expectation the two preferences require and suffice to have
some admitted count below thirty and another above thirty. No endpoint
distribution or continuity across intermediate compositions is required. -/
theorem pattern_iff (s : Counts) :
    Ellsberg (maxmin (family s)) ↔
      (∃ b, s.allows b ∧ b < 30) ∧ (∃ b, s.allows b ∧ 30 < b ∧ b ≤ 60) := by
  have scores (b y : Nat) (e : b + y = 60) :
      total (ticket red 0) (bag b y).tickets = 30 ∧
      total (ticket black 0) (bag b y).tickets = b ∧
      total (ticket black 1) (bag b y).tickets = 60 ∧
      total (ticket red 1) (bag b y).tickets = 30 + y := by
    simp [bag_score,ticket,paste,bet,e]
  constructor
  · rintro ⟨⟨k,h,n⟩,l,g,m⟩
    obtain ⟨b,y,a,e⟩ := s.feasible
    have ok : (family s).allows (bag b y) := ⟨b,y,a,e,rfl⟩
    have h₀ := h _ ok
    have g₀ := g _ ok
    rw [(scores b y e).1] at h₀
    rw [(scores b y e).2.2.1] at g₀
    constructor
    · apply Classical.byContradiction
      intro no
      apply n
      rintro _ ⟨c,z,p,f,rfl⟩
      rw [(scores c z f).2.1]
      exact Nat.le_trans h₀ (Nat.le_of_not_lt fun t => no ⟨c,p,t⟩)
    · apply Classical.byContradiction
      intro no
      apply m
      rintro _ ⟨c,z,p,f,rfl⟩
      rw [(scores c z f).2.2.2]
      have : ¬ 30 < c := fun t => no ⟨c,p,t,by omega⟩
      omega
  · rintro ⟨⟨b,h,lt⟩,c,g,gt,le⟩
    refine ⟨⟨30,?_,?_⟩,60,?_,?_⟩
    · rintro _ ⟨d,y,_,e,rfl⟩
      rw [(scores d y e).1]
      exact Nat.le_refl _
    · intro bound
      have e : b + (60 - b) = 60 := by omega
      have a := bound _ ⟨b,60-b,h,e,rfl⟩
      rw [(scores _ _ e).2.1] at a
      omega
    · rintro _ ⟨d,y,_,e,rfl⟩
      rw [(scores d y e).2.2.1]
      exact Nat.le_refl _
    · intro bound
      have e : c + (60 - c) = 60 := by omega
      have a := bound _ ⟨c,60-c,g,e,rfl⟩
      rw [(scores _ _ e).2.2.2] at a
      omega

end Urn
end PhilLib.Decision
