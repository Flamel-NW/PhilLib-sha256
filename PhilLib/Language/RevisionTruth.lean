import PhilLib.Language.FixedPointTruth

/-!
# Revision on the same syntax as partial fixed points

A classical hypothesis about the named sentences is replaced by evaluating
their texts using that hypothesis. We compare natural-number iterations.
No policy for resetting unsettled sentences at limit ordinals is assumed.
-/

namespace PhilLib.Language.RevisionTruth

open ManyValued Comparison FixedPointTruth TruthConditions

variable {A N : Type} (s : Scheme A N)

/-- A single classical revision from an arbitrary hypothesis. -/
def revise (h : N → Prop) (i : N) := satisfies (Sum.elim s.ground h) (s.text i)

/-- Natural-number stages of revision, including the starting hypothesis. -/
def run (h : N → Prop) : Nat → N → Prop
  | 0 => h
  | k+1 => revise s (run h k)

/-- The strong Kleene jump on a classical hypothesis implements classical revision. -/
theorem jump_crisp (h : N → Prop) (i : N) :
    jump s (crisp ∘ h) i = crisp (revise s h i) := by
  have e : input s (crisp ∘ h) = crisp ∘ Sum.elim s.ground h := by
    funext a
    cases a <;> rfl
  unfold jump
  rw [e]
  exact classical_eval _ _

/-- A constant revision hypothesis is precisely a transparent bivalent assignment. -/
theorem constant_iff :
    Equivalent (fun h => revise s h = h) (fun h => Transparent s (crisp ∘ h)) := by
  intro h
  constructor
  · intro eq i
    exact (jump_crisp s h i).trans (congrArg crisp (congrFun eq i))
  · intro e
    funext i
    exact congrArg Value.pos ((jump_crisp s h i).symm.trans (e i))

/-- Each classical revision extends the corresponding partial stage,
regardless of which initial hypothesis was chosen. -/
theorem stage_bound (h : N → Prop) (k : Nat) (i : N) :
    Refines (stage s k i) (crisp (run s h k i)) := by
  induction k generalizing i with
  | zero => exact ⟨False.elim, False.elim⟩
  | succ k ih =>
    rw [run, ← jump_crisp]
    exact jump_mono s (v := crisp ∘ run s h k) ih i

/-- One fixed verdict after some finite stage in a given run. -/
def Stable (h : N → Prop) (i : N) :=
  ∃ (k : Nat) (p : Prop), ∀ n, k ≤ n → (run s h n i ↔ p)

/-- Each run settles, possibly to a different verdict or after a different delay. -/
def Runwise (i : N) := ∀ h, Stable s h i

/-- All starts agree on the eventual verdict, but delays may vary. -/
def Agreed (i : N) :=
  ∃ p : Prop, ∀ h, ∃ k, ∀ n, k ≤ n → (run s h n i ↔ p)

/-- Both verdict and finite bound are common to all starting hypotheses. -/
def Uniform (i : N) :=
  ∃ (k : Nat) (p : Prop), ∀ h n, k ≤ n → (run s h n i ↔ p)

/-- Supports found in the least fixed point give a common bound and verdict. -/
theorem grounded_uniform : Implies (Grounded s) (Uniform s) := by
  intro i g
  obtain ⟨k, a | b⟩ := (grounded_iff s i).mp g
  · exact ⟨k, True, fun h n e => ⟨fun _ => trivial,
      fun _ => (stage_bound s h n i).1 ((grows s k n e i).1 a)⟩⟩
  · exact ⟨k, False, fun h n e => ⟨(stage_bound s h n i).2 ((grows s k n e i).2 b),
      False.elim⟩⟩

/-- A uniform bound suffices for an agreed verdict. -/
theorem uniform_agreed : Implies (Uniform s) (Agreed s) :=
  fun _ ⟨k, p, a⟩ => ⟨p, fun h => ⟨k, a h⟩⟩

/-- Agreement implies stability in each individual run. -/
theorem agreed_runwise : Implies (Agreed s) (Runwise s) := by
  intro _ a h
  obtain ⟨p, b⟩ := a
  obtain ⟨k, c⟩ := b h
  exact ⟨k, p, c⟩

/-- Exact alternation at a self-denying name holds from the first revision onward. -/
theorem alternates {i : N} (e : s.text i = .neg (says i)) (h : N → Prop) (k : Nat) :
    run s h (k+1) i ↔ ¬ run s h k i := by
  rw [run, revise, e]
  exact Iff.rfl

/-- No starting hypothesis settles the liar. -/
theorem unstable {i : N} (e : s.text i = .neg (says i)) (h : N → Prop) :
    ¬ Stable s h i := by
  rintro ⟨k, _, b⟩
  have t := ((b k (Nat.le_refl _)).trans (b (k+1) (Nat.le_succ k)).symm).trans
    (alternates s e h k)
  have no := fun a => t.mp a a
  exact no (t.mpr no)

/-- A self-affirming name simply retains the original hypothesis. -/
theorem retains {i : N} (e : s.text i = says i) (h : N → Prop) (k : Nat) :
    run s h k i ↔ h i := by
  induction k with
  | zero => exact Iff.rfl
  | succ k ih =>
    rw [run, revise, e]
    exact ih

/-- A self-affirming name is stable in every run but lacks a common verdict. -/
theorem teller {i : N} (e : s.text i = says i) : Runwise s i ∧ ¬ Agreed s i := by
  refine ⟨fun h => ⟨0, h i, fun n _ => retains s e h n⟩, ?_⟩
  rintro ⟨p, agree⟩
  obtain ⟨a, yes⟩ := agree (fun _ => True)
  obtain ⟨b, no⟩ := agree (fun _ => False)
  have hp := (yes a (Nat.le_refl _)).mp ((retains s e _ a).mpr trivial)
  exact (retains s e _ b).mp ((no b (Nat.le_refl _)).mpr hp)

/-- Five names in a shared ground model. -/
inductive Name where
  | base | report | liar | excluded | teller

/-- A true ground fact, a report of it, self-denial, excluded middle about
self-denial, and a truth teller. -/
def exampleScheme : Scheme Unit Name where
  ground _ := True
  text
    | .base => .atom (.inl ())
    | .report => says .base
    | .liar => .neg (says .liar)
    | .excluded => .disj (says .liar) (.neg (says .liar))
    | .teller => says .teller

/-- The report is grounded one stage later than the fact it reports. -/
theorem report_delay :
    Truth.Gap (stage exampleScheme 1 .report) ∧ (stage exampleScheme 2 .report).pos :=
  ⟨⟨id, id⟩, trivial⟩

/-- The excluded-middle sentence settles in one classical step even though
neither disjunct acquires support at the least fixed point. -/
theorem excluded_case :
    Uniform exampleScheme .excluded ∧ ¬ Grounded exampleScheme .excluded := by
  constructor
  · refine ⟨1, True, ?_⟩
    intro h n hn
    cases n with
    | zero => exact False.elim (Nat.not_succ_le_zero _ hn)
    | succ k => exact ⟨fun _ => trivial, fun _ => Classical.em (run exampleScheme h k .liar)⟩
  · intro g
    have gap := liar_gap exampleScheme (i := .liar) rfl
    change NoGap (least exampleScheme .excluded) at g
    rw [← transparent_least exampleScheme .excluded] at g
    exact g.elim (fun a => a.elim gap.1 gap.2) (fun a => gap.2 a.1)

/-- Grounding is strictly stronger than uniform finite stabilization on these names. -/
theorem grounded_strict :
    Strict (Grounded exampleScheme) (Uniform exampleScheme) :=
  ⟨grounded_uniform _, ⟨_, excluded_case⟩, .report, .inl ⟨2, report_delay.2⟩⟩

/-- Agreement on an eventual verdict is strictly stronger than per-run stability. -/
theorem agreed_strict : Strict (Agreed exampleScheme) (Runwise exampleScheme) :=
  ⟨agreed_runwise _, ⟨.teller, teller exampleScheme rfl⟩,
    .excluded, uniform_agreed _ _ excluded_case.1⟩

/-- There is both a transparent partial valuation and a classical valuation,
but no classical valuation is transparent for all these texts. -/
theorem transparency_conflict :
    Conflict (Transparent exampleScheme) (fun v => ∀ i, Allows .classical (v i)) := by
  refine ⟨⟨_, transparent_least _⟩, ⟨fun _ => crisp True, fun _ =>
    ⟨fun h => h.2 h.1, .inl trivial⟩⟩, ?_⟩
  rintro ⟨v, h, total⟩
  exact Truth.classical_conflict.incompatible ⟨v .liar, h .liar, total .liar⟩

/-- A countable chain begins with a true ground letter. Each subsequent
name reports the truth of its immediate predecessor. -/
def reports : Scheme Unit Nat where
  ground _ := True
  text
    | 0 => .atom (.inl ())
    | n+1 => says n

/-- The support for report i first arrives at stage i+1. -/
theorem report_stage (n i : Nat) : (stage reports n i).pos ↔ i < n := by
  induction n generalizing i with
  | zero => exact ⟨False.elim, Nat.not_lt_zero _⟩
  | succ n ih =>
    cases i with
    | zero => exact ⟨fun _ => Nat.zero_lt_succ _, fun _ => trivial⟩
    | succ i => exact (ih i).trans (Nat.succ_lt_succ_iff.symm)

/-- Starting from all false, exactly the same finite initial segments
turn true in the classical revision sequence. -/
theorem report_revision (n i : Nat) :
    run reports (fun _ => False) n i ↔ i < n := by
  induction n generalizing i with
  | zero => exact ⟨False.elim, Nat.not_lt_zero _⟩
  | succ n ih =>
    cases i with
    | zero => exact ⟨fun _ => Nat.zero_lt_succ _, fun _ => trivial⟩
    | succ i => exact (ih i).trans (Nat.succ_lt_succ_iff.symm)

/-- Each sentence settles uniformly across hypotheses. No finite stage
even in the all-false run suffices for simultaneous stabilization. -/
theorem pointwise_only :
    (∀ i, Grounded reports i ∧ Uniform reports i) ∧
    ¬ ∃ k, ∀ n, k ≤ n → run reports (fun _ => False) n = run reports (fun _ => False) k := by
  constructor
  · intro i
    have g : Grounded reports i :=
      .inl ⟨i+1, (report_stage _ _).mpr (Nat.lt_succ_self i)⟩
    exact ⟨g, grounded_uniform _ i g⟩
  · rintro ⟨k, h⟩
    have yes := (report_revision _ _).mpr (Nat.lt_succ_self k)
    have old := Eq.mp (congrFun (h (k+1) (Nat.le_succ k)) k) yes
    exact Nat.lt_irrefl _ ((report_revision _ _).mp old)

/-- For one fixed name, all starts can agree eventually with no common finite bound.
Name 0 reports the first signal, name 1 remembers whether a signal was seen,
and each later name copies the next name in a countable chain. -/
theorem agreed_without_uniform :
    ∃ t : Scheme Unit Nat, Agreed t 0 ∧ ¬ Uniform t 0 := by
  let t : Scheme Unit Nat := {
    ground := fun _ => False
    text := fun
      | 0 => .conj (says 2) (.neg (says 1))
      | 1 => .disj (says 1) (says 2)
      | i+2 => says (i+3) }
  have flag (h : Nat → Prop) (n : Nat) :
      run t h (n+1) 1 ↔ run t h n 1 ∨ run t h n 2 := Iff.rfl
  have signal (h : Nat → Prop) (n : Nat) :
      run t h (n+1) 0 ↔ run t h n 2 ∧ ¬ run t h n 1 := Iff.rfl
  have stays (h : Nat → Prop) (k : Nat) (a : run t h k 1) (n : Nat) (e : k ≤ n) :
      run t h n 1 := by
    induction e with
    | refl => exact a
    | step _ ih => exact (flag h _).mpr (.inl ih)
  refine ⟨t,⟨False,?_⟩,?_⟩
  · intro h
    by_cases seen : ∃ k, run t h k 1
    · obtain ⟨k,a⟩ := seen
      refine ⟨k+1,?_⟩
      rintro (_|n) e
      · omega
      · exact iff_false_intro fun b => ((signal h n).mp b).2 (stays h k a n (by omega))
    · refine ⟨1,?_⟩
      rintro (_|n) e
      · omega
      · exact iff_false_intro fun b => seen ⟨n+1,(flag h n).mpr (.inr ((signal h n).mp b).1)⟩
  · rintro ⟨k,p, bound⟩
    let h := fun i => i = k+2
    have copies (n i : Nat) : run t h n (i+2) ↔ i+n = k := by
      induction n generalizing i with
      | zero => exact ⟨fun e => Nat.add_right_cancel e,fun e => congrArg (· + 2) e⟩
      | succ n ih =>
        change run t h n (i+1+2) ↔ _
        rw [ih]
        omega
    have feed (n : Nat) : run t h n 2 ↔ n = k := by simpa using copies n 0
    have clear (n : Nat) (le : n ≤ k) : ¬ run t h n 1 := by
      induction n with
      | zero => change ¬ 1 = k+2; omega
      | succ n ih =>
        rw [flag,feed]
        exact fun a => a.elim (ih (by omega)) (by omega)
    have b := (bound h (k+1) (by omega)).mp
      ((signal h k).mpr ⟨(feed k).mpr rfl,clear k (Nat.le_refl _)⟩)
    have late := (signal h (k+1)).mp ((bound h (k+2) (by omega)).mpr b)
    exact Nat.succ_ne_self k ((feed (k+1)).mp late.1)

end PhilLib.Language.RevisionTruth
