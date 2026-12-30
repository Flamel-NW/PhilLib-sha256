import PhilLib.Logic.Tense

/-!
# Linear temporal logic on finite and infinite traces

Only positions in a nonempty initial segment of the natural numbers are
evaluated. Operators that look ahead guard every observation beyond the
current instant. Until includes the current instant as a possible witness.
-/

namespace PhilLib.LTL

open Comparison

/-- A finite or infinite prefix of discrete time, starting at zero. -/
structure Horizon where
  live : Nat → Prop
  start : live 0
  downward : ∀ {i j}, i ≤ j → live j → live i

/-- A trace ending at the indicated index, inclusive. -/
def through (last : Nat) : Horizon :=
  ⟨fun i => i ≤ last, Nat.zero_le _, fun h e => Nat.le_trans h e⟩

/-- All natural times are available. -/
def infinite : Horizon := ⟨fun _ => True, trivial, fun _ _ => trivial⟩

/-- Next requires a successor. -/
def Next (h : Horizon) (p : Intension Nat) (i : Nat) := h.live (i+1) ∧ p (i+1)

/-- Weak next puts no constraint on a final instant. -/
def WeakNext (h : Horizon) (p : Intension Nat) (i : Nat) := h.live (i+1) → p (i+1)

/-- A right-hand witness must occur. The left-hand side holds up to but excluding it. -/
def Until (h : Horizon) (p q : Intension Nat) (i : Nat) :=
  ∃ j, i ≤ j ∧ h.live j ∧ q j ∧ ∀ k, i ≤ k → k < j → p k

/-- Inclusive future possibility. -/
def Eventually (h : Horizon) (p : Intension Nat) (i : Nat) := ∃ j, i ≤ j ∧ h.live j ∧ p j

/-- Inclusive future necessity. -/
def Always (h : Horizon) (p : Intension Nat) (i : Nat) := ∀ j, i ≤ j → h.live j → p j

/-- Weak until permits indefinitely sustaining the left-hand condition. -/
def WeakUntil (h : Horizon) (p q : Intension Nat) (i : Nat) :=
  Until h p q i ∨ Always h p i

/-- A vocabulary for finite-trace LTL as well as the standard infinite reading. -/
inductive Formula (A : Type) where
  | atom (a : A)
  | neg (p : Formula A)
  | conj (p q : Formula A)
  | next (p : Formula A)
  | untilOp (p q : Formula A)

variable {A : Type} {h : Horizon} {i : Nat}

/-- The atomic stream may have arbitrary values outside the horizon. -/
def eval (h : Horizon) (v : A → Intension Nat) : Formula A → Intension Nat
  | .atom a => v a
  | .neg p => fun i => ¬ eval h v p i
  | .conj p q => fun i => eval h v p i ∧ eval h v q i
  | .next p => Next h (eval h v p)
  | .untilOp p q => Until h (eval h v p) (eval h v q)

/-- Changing any part of a stream beyond the trace cannot affect truth on the trace. -/
theorem trace_ext {v u : A → Intension Nat} (agree : ∀ a j, h.live j → (v a j ↔ u a j))
    (p : Formula A) (ok : h.live i) : eval h v p i ↔ eval h u p i := by
  induction p generalizing i with
  | atom a => exact agree a i ok
  | neg _ ih => exact not_congr (ih ok)
  | conj _ _ ih ik => exact and_congr (ih ok) (ik ok)
  | next p ih =>
    exact ⟨fun a => ⟨a.1, (ih a.1).mp a.2⟩, fun a => ⟨a.1, (ih a.1).mpr a.2⟩⟩
  | untilOp p q ih ik =>
    constructor
    · rintro ⟨j, e, a, b, c⟩
      exact ⟨j, e, a, (ik a).mp b, fun k l r => (ih (h.downward (Nat.le_of_lt r) a)).mp (c k l r)⟩
    · rintro ⟨j, e, a, b, c⟩
      exact ⟨j, e, a, (ik a).mpr b, fun k l r => (ih (h.downward (Nat.le_of_lt r) a)).mpr (c k l r)⟩

/-- Strong and weak next are dual under classical negation. -/
theorem next_dual (p : Intension Nat) :
    Equivalent (WeakNext h p) (fun t => ¬ Next h (fun k => ¬ p k) t) :=
  fun _ => ⟨fun a b => b.2 (a b.1), fun n e => Classical.byContradiction fun a => n ⟨e, a⟩⟩

/-- Agreement on all continuations holds exactly at nonfinal instants. -/
theorem next_iff (h : Horizon) :
    Equivalent (fun t => Equivalent (fun p => Next h p t) (fun p => WeakNext h p t))
      (fun t => h.live (t+1)) :=
  fun _ => ⟨fun e => ((e (fun _ => True)).mpr (fun _ => trivial)).1, fun ok _ =>
    ⟨fun a _ => a.2, fun a => ⟨ok, a ok⟩⟩⟩

/-- A horizon without a final instant already contains the whole natural timeline. -/
theorem no_end_iff :
    Equivalent (fun h : Horizon => ∀ i, h.live i →
      Equivalent (fun p => Next h p i) (fun p => WeakNext h p i))
      (fun h => ∀ i, h.live i) := by
  intro s
  constructor
  · intro e i
    induction i with
    | zero => exact s.start
    | succ i ih => exact (next_iff s i).mp (e i ih)
  · exact fun g i _ => (next_iff s i).mpr (g _)

/-- Strong next strictly implies weak next across all live positions of a
finite trace with at least one transition. -/
theorem next_strict (last : Nat) :
    Strict (fun x : Fin (last+2) × Intension Nat => Next (through (last+1)) x.2 x.1.val)
      (fun x => WeakNext (through (last+1)) x.2 x.1.val) := by
  refine ⟨fun _ a _ => a.2,
    ⟨(⟨last+1, by omega⟩, fun _ => True), fun _ => trivial, fun a => ?_⟩,
    ⟨(⟨0, by omega⟩, fun _ => True), Nat.succ_le_succ (Nat.zero_le last), trivial⟩⟩
  exact Nat.not_succ_le_self _ a.1

/-- Unfold until using strong next. The present is eligible as the witness. -/
theorem until_step (p q : Intension Nat) (ok : h.live i) :
    Until h p q i ↔ q i ∨ (p i ∧ Next h (Until h p q) i) := by
  constructor
  · rintro ⟨j, e, a, b, c⟩
    rcases Nat.eq_or_lt_of_le e with rfl | lt
    · exact .inl b
    · exact .inr ⟨c i (Nat.le_refl _) lt, h.downward lt a,
        j, lt, a, b, fun k l => c k (Nat.le_of_succ_le l)⟩
  · rintro (a | ⟨b, _, j, e, ok', a, c⟩)
    · exact ⟨i, Nat.le_refl _, ok, a, by intros; omega⟩
    · refine ⟨j, Nat.le_of_succ_le e, ok', a, ?_⟩
      intro k l r
      rcases Nat.eq_or_lt_of_le l with rfl | gt
      · exact b
      · exact c k gt r

/-- Any predicate closed under the two unfolding cases contains every true
until instance. The distance to the right-hand witness decreases. -/
theorem until_least (p q x : Intension Nat)
    (closed : ∀ i, h.live i → q i ∨ (p i ∧ Next h x i) → x i) :
    Entails (Until h p q) x := by
  rintro t ⟨j, e, a, b, c⟩
  suffices ∀ n i, j - i = n → i ≤ j → (∀ k, i ≤ k → k < j → p k) → x i by
    exact this _ t rfl e c
  intro n
  induction n with
  | zero =>
    intro i d le _
    have eq : i = j := by omega
    exact eq.symm ▸ closed j a (.inl b)
  | succ n ih =>
    intro i d le g
    have lt : i < j := by omega
    exact closed i (h.downward le a) (.inr ⟨g i (Nat.le_refl _) lt, h.downward lt a,
      ih (i+1) (by omega) lt (fun k u => g k (Nat.le_of_succ_le u))⟩)

/-- On the last instant strong until requires the right conjunct immediately. -/
theorem last_until (n : Nat) (p q : Intension Nat) :
    Until (through n) p q n ↔ q n := by
  rw [until_step p q (show (through n).live n from Nat.le_refl _)]
  exact ⟨fun e => e.elim id fun a => (Nat.not_succ_le_self n a.2.1).elim, Or.inl⟩

/-- Strong until needs eventual fulfillment in addition to weak until. -/
theorem until_iff (p q : Intension Nat) :
    Equivalent (Until h p q) (fun t => WeakUntil h p q t ∧ Eventually h q t) := by
  intro t
  constructor
  · rintro a
    obtain ⟨j, e, l, b, c⟩ := a
    exact ⟨.inl ⟨j, e, l, b, c⟩, j, e, l, b⟩
  · rintro ⟨a | g, j, e, l, b⟩
    · exact a
    · exact ⟨j, e, l, b, fun k u r => g k u (h.downward (Nat.le_of_lt r) l)⟩

/-- Strict future on this trace omits the current instant. -/
def before (h : Horizon) : Relation Nat := fun i j => i < j ∧ h.live j

/-- The strict Prior future adds the present as a separate disjunct to yield LTL eventuality. -/
theorem prior_eventually (p : Intension Nat) (ok : h.live i) :
    Eventually h p i ↔ p i ∨ Tense.F (before h) p i := by
  constructor
  · rintro ⟨j, e, a, b⟩
    rcases Nat.eq_or_lt_of_le e with rfl | lt
    · exact .inl b
    · exact .inr ⟨j, ⟨lt, a⟩, b⟩
  · rintro (a | ⟨j, ⟨lt, l⟩, b⟩)
    · exact ⟨i, Nat.le_refl _, ok, a⟩
    · exact ⟨j, Nat.le_of_lt lt, l, b⟩

/-- Strict future and strong next followed by inclusive eventuality agree. -/
theorem strict_future (h : Horizon) (p : Intension Nat) :
    Equivalent (Tense.F (before h) p) (Next h (Eventually h p)) := by
  let suffix := fun i j => i ≤ j ∧ h.live j
  have split := Time.during_next_iff (before h) Nat.succ (fun i => h.live (i+1)) suffix
  have repr := split.mpr (fun _ _ => ⟨fun a => ⟨h.downward a.1 a.2,a⟩, And.right⟩)
  intro i
  exact (repr p i).trans (and_congr Iff.rfl
    ⟨fun ⟨j,⟨e,l⟩,a⟩ => ⟨j,e,l,a⟩, fun ⟨j,e,l,a⟩ => ⟨j,⟨e,l⟩,a⟩⟩)

/-- Repeated occurrence in every remaining suffix. -/
def Recurs (h : Horizon) (p : Intension Nat) := Always h (Eventually h p) 0

/-- Some suffix satisfies p throughout. -/
def Stabilizes (h : Horizon) (p : Intension Nat) := Eventually h (Always h p) 0

/-- On a finite trace both GF and FG reduce to the final truth value. -/
theorem finite_limit (n : Nat) :
    Equivalent (Recurs (through n)) (Stabilizes (through n)) := by
  intro p
  constructor
  · intro h
    obtain ⟨j, e, l, a⟩ := h n (Nat.zero_le _) (Nat.le_refl _)
    have eq := Nat.le_antisymm e l
    refine ⟨n, Nat.zero_le _, Nat.le_refl _, ?_⟩
    intro k u v
    exact (Nat.le_antisymm u v) ▸ (eq.symm ▸ a : p n)
  · rintro ⟨i, _, l, g⟩ j _ e
    exact ⟨n, e, Nat.le_refl _, g n l (Nat.le_refl _)⟩

/-- Alternating truth on an infinite run separates recurrence from stabilization. -/
theorem infinite_limit : Strict (Stabilizes infinite) (Recurs infinite) := by
  constructor
  · rintro p ⟨i, _, _, a⟩ j _ _
    exact ⟨max i j, Nat.le_max_right _ _, trivial, a _ (Nat.le_max_left _ _) trivial⟩
  · refine ⟨fun n => n % 2 = 0, ?_, ?_⟩
    · intro j _ _
      exact ⟨2*j, by omega, trivial, by omega⟩
    · rintro ⟨i, _, _, g⟩
      have a : (2*i+1) % 2 = 0 := g _ (by omega) trivial
      omega
  · exact ⟨fun _ => True, 0, Nat.le_refl _, trivial, fun _ _ _ => trivial⟩

/-- On a finite prefix recurrence reads the final truth value and stabilization excludes recurrence of the negation. -/
theorem finite_endpoint (n : Nat) (p : Intension Nat) :
    (Recurs (through n) p ↔ p n) ∧
    (Stabilizes (through n) p ↔ ¬ Recurs (through n) (fun i => ¬ p i)) := by
  have last (q : Intension Nat) : Recurs (through n) q ↔ q n := by
    refine ⟨fun h => ?_, fun a _ _ e => ⟨n, e, Nat.le_refl _, a⟩⟩
    obtain ⟨j, a, b, c⟩ := h n (Nat.zero_le _) (Nat.le_refl _)
    exact (Nat.le_antisymm a b).symm ▸ c
  exact ⟨last p, ((finite_limit n _).symm.trans (last p)).trans
    (Classical.not_not.symm.trans (not_congr (last (fun i => ¬ p i))).symm)⟩

end PhilLib.LTL
