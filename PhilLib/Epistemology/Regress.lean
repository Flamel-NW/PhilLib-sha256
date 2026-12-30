import PhilLib.Logic.Comparison

/-!
# The regress of reasons

Each node is a claim put forward as justified and available for further challenge.
An edge from x to y offers y as a reason for x. Alternative edges are different
ways to continue a request for reasons. Basic nodes terminate this dialectic.
No assumption says that all candidate supports actually confer justification.
-/

namespace PhilLib.Regress

open Comparison

/-- A nonempty network of accessible claims. Only basic claims may stop without a reason. -/
structure System where
  Claim : Type
  start : Claim
  basic : Claim → Prop
  reason : Claim → Claim → Prop
  terminal : ∀ x, basic x → ∀ y, ¬ reason x y
  continueAt : ∀ x, ¬ basic x → ∃ y, reason x y

/-- An endless sequence of responses to challenges. -/
def Chain (s : System) (f : Nat → s.Claim) := ∀ i, s.reason (f i) (f (i + 1))

/-- Each new response differs from every earlier response, including the initial claim. -/
def Fresh {X : Type} (f : Nat → X) := ∀ i j, i < j → f i ≠ f j

/-- No accepted claim has a basic status. -/
def NoBasics (s : System) := ∀ x, ¬ s.basic x

/-- Endless chains with a repeated claim are excluded. -/
def NoRepetition (s : System) := ∀ f, Chain s f → Fresh f

/-- No endless chain offers a different claim at every stage. -/
def NoFreshRegress (s : System) := ∀ f, Chain s f → ¬ Fresh f

/-- Every sequence of responses must terminate. -/
def Terminating (s : System) := ∀ f, ¬ Chain s f

/-- There is a finite route from this claim to a claim with non-inferential support. -/
inductive Rooted (s : System) : s.Claim → Prop where
  | base (x) : s.basic x → Rooted s x
  | step (x y) : s.reason x y → Rooted s y → Rooted s x

/-- Every claim has at least one finite route to a basic claim. -/
def Foundations (s : System) := ∀ x, Rooted s x

/-- Every claim can be defended along an available, endless, nonrepeating sequence. -/
def InfiniteDefense (s : System) :=
  ∀ x, ∃ f, f 0 = x ∧ Chain s f ∧ Fresh f

/-- An invariant class that always offers another reason generates a chain by choice. -/
theorem chain_of_extension (s : System) (p : s.Claim → Prop)
    (step : ∀ x, p x → ∃ y, s.reason x y ∧ p y) (a : s.Claim) (ha : p a) :
    ∃ f, f 0 = a ∧ Chain s f ∧ ∀ n, p (f n) := by
  have next (x : {z // p z}) : ∃ y : {z // p z}, s.reason x.val y.val := by
    obtain ⟨y, hy, hp⟩ := step x.val x.property
    exact ⟨⟨y, hp⟩, hy⟩
  let walk : Nat → {z // p z} := Nat.rec ⟨a, ha⟩ (fun _ x => Classical.choose (next x))
  exact ⟨fun n => (walk n).val, rfl, fun n => Classical.choose_spec (next (walk n)),
    fun n => (walk n).property⟩

/-- Absent basic claims, challenges can continue from any starting point. -/
theorem chain_of_no_basics (s : System) (h : NoBasics s) (a : s.Claim) :
    ∃ f, f 0 = a ∧ Chain s f := by
  have step (x : s.Claim) (_ : True) : ∃ y, s.reason x y ∧ True := by
    obtain ⟨y, hy⟩ := s.continueAt x (h x)
    exact ⟨y, hy, trivial⟩
  obtain ⟨f, hf, hc, _⟩ := chain_of_extension s (fun _ => True) step a trivial
  exact ⟨f, hf, hc⟩

/-- Prohibiting repetition and fresh infinite regress together forces termination. -/
theorem termination_iff :
    Equivalent Terminating (fun s => NoRepetition s ∧ NoFreshRegress s) :=
  fun _ => ⟨fun h => ⟨fun f hc => False.elim (h f hc), fun f hc => False.elim (h f hc)⟩,
    fun h f hc => h.2 f hc (h.1 f hc)⟩

/-- If a claim had no route to a base, every reason for it would have that same defect. -/
theorem foundations_of_termination : Implies Terminating Foundations := by
  intro s ht x
  apply Classical.byContradiction
  intro hx
  have step (a : s.Claim) (ha : ¬ Rooted s a) : ∃ y, s.reason a y ∧ ¬ Rooted s y := by
    obtain ⟨y, hy⟩ := s.continueAt a (fun b => ha (.base a b))
    exact ⟨y, hy, fun hr => ha (.step a y hy hr)⟩
  obtain ⟨f, _, hc, _⟩ := chain_of_extension s (fun a => ¬ Rooted s a) step x hx
  exact ht f hc

/-- A single, non-inferentially supported belief. -/
def baseOnly : System where
  Claim := Unit
  start := ()
  basic _ := True
  reason _ _ := False
  terminal := fun _ _ _ => id
  continueAt := fun _ h => False.elim (h trivial)

/-- The singleton without any inferential edges terminates. -/
theorem base_terminates : Terminating baseOnly := fun _ h => h 0

/-- Every positive number can be defended either by the basic zero or by its successor. -/
def branching : System where
  Claim := Nat
  start := 1
  basic x := x = 0
  reason x y := x ≠ 0 ∧ (y = 0 ∨ y = x + 1)
  terminal := fun _ e _ h => h.1 e
  continueAt := fun _ hn => ⟨0, hn, .inl rfl⟩

/-- An available terminating route need not be the only route. -/
theorem termination_strict : Strict Terminating Foundations := by
  refine ⟨foundations_of_termination, ⟨branching, ?_, ?_⟩, ⟨_, base_terminates⟩⟩
  · intro x
    change Nat at x
    by_cases h : x = 0
    · exact Rooted.base (s := branching) x h
    · exact Rooted.step (s := branching) x (0 : Nat) ⟨h, .inl rfl⟩
        (Rooted.base (s := branching) (0 : Nat) rfl)
  · exact fun h => h (fun i => i + 1) (fun i => ⟨Nat.succ_ne_zero i, .inr rfl⟩)

/-- Two claims answer challenges to each other. -/
def circle : System where
  Claim := Bool
  start := true
  basic _ := False
  reason x y := y = !x
  terminal := fun _ h => False.elim h
  continueAt := fun x _ => ⟨!x, rfl⟩

/-- The two-step return suffices to prevent any nonrepeating infinite defense. -/
theorem circle_repeats : NoFreshRegress circle := by
  intro f hc hf
  have h₀ : f 1 = !(f 0) := hc 0
  have h₁ : f 2 = !(f 1) := hc 1
  apply hf 0 2 (by decide)
  rw [h₁, h₀]
  exact (Bool.not_not _).symm

/-- Each natural number can be defended by its successor. -/
def ascending : System where
  Claim := Nat
  start := 0
  basic _ := False
  reason x y := y = x + 1
  terminal := fun _ h => False.elim h
  continueAt := fun x _ => ⟨x + 1, rfl⟩

/-- Every challenge in the ascending example introduces a strictly larger number. -/
theorem ascending_fresh : NoRepetition ascending := by
  intro f hc i j h
  change Nat → Nat at f
  have eq (n : Nat) : f n = f 0 + n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      have e : f (n + 1) = f n + 1 := hc n
      rw [e, ih, Nat.add_assoc]
  rw [eq i, eq j]
  exact Nat.ne_of_lt (Nat.add_lt_add_left h (f 0))

/-- The three exclusions in the structural regress argument are jointly impossible.
The circle, ascending chain and singleton separately witness each possible pair. -/
theorem agrippa : Trilemma NoBasics NoRepetition NoFreshRegress := by
  refine ⟨⟨ascending, fun _ => id, ascending_fresh⟩, ⟨circle, fun _ => id, circle_repeats⟩,
    ⟨_, (termination_iff _).mp base_terminates⟩, ?_⟩
  intro s hn hr hf
  obtain ⟨f, _, hc⟩ := chain_of_no_basics s hn s.start
  exact hf f hc (hr f hc)

/-- Denying basics while prohibiting returns supplies an infinitist defense at each node. -/
theorem infinite_of_nonrepetition :
    Implies (fun s => NoBasics s ∧ NoRepetition s) InfiniteDefense := by
  intro s h x
  obtain ⟨f, e, hc⟩ := chain_of_no_basics s h.1 x
  exact ⟨f, e, hc, h.2 f hc⟩

/-- An infinitist defense from every claim leaves no room for a terminal basic node. -/
theorem infinite_no_basics : Implies InfiniteDefense NoBasics := by
  intro s h x hb
  obtain ⟨f, e, hc, _⟩ := h x
  exact s.terminal x hb (f 1) (e ▸ hc 0)

/-- Even the weaker, existential route to a foundation conflicts with universal infinite defense. -/
theorem regress_conflict : Conflict Foundations InfiniteDefense := by
  refine ⟨⟨baseOnly, foundations_of_termination _ base_terminates⟩,
    ⟨ascending, infinite_of_nonrepetition _ ⟨fun _ => id, ascending_fresh⟩⟩, ?_⟩
  rintro ⟨s, hf, hi⟩
  have hn := infinite_no_basics s hi
  have impossible (x : s.Claim) (hx : Rooted s x) : False := by
    induction hx with
    | base a h => exact hn a h
    | step _ _ _ _ ih => exact ih
  exact impossible _ (hf s.start)

end PhilLib.Regress
