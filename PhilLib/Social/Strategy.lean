import PhilLib.Social.Arrow

/-!
# Strategy-proof choice from an unrestricted domain

A report is a strict total ranking and an outcome is a single alternative.
The reduction builds social comparisons by putting two alternatives first.
The outcome on a promoted triple prevents a cycle among the three binary choices.
-/

namespace PhilLib.SocialChoice

open Comparison

variable {A V : Type}

/-- Resoluteness and an unrestricted domain are part of the type. -/
abbrev Choice (V A : Type) := Profile V A → A

/-- Every alternative is selected on some profile. -/
def Onto (f : Choice V A) := ∀ x, ∃ p, f p = x

/-- At a truthful profile the named voter cannot gain by any unilateral change. -/
def StrategyProof (f : Choice V A) :=
  ∀ (p q : Profile V A) (i : V), (∀ j, j ≠ i → p j = q j) → ¬ (p i).above (f q) (f p)

/-- A single voter always gets their strictly best alternative. -/
def ChoosesTop (f : Choice V A) := ∃ i, ∀ p y, y ≠ f p → (p i).above (f p) y

/-- Every voter preserves all the old victories of the named alternative. -/
def Rises (p q : Profile V A) (x : A) := ∀ i y, (p i).above x y → (q i).above x y

/-- A rule keeps its choice when that alternative only rises. -/
def MonotoneChoice (f : Choice V A) := ∀ p q, Rises p q (f p) → f q = f p

/-- Change one remaining report at a time. If a winner changes, either the
old reporter could gain by switching or the new reporter could gain by reverting. -/
theorem switch_list {f : Choice V A} (sp : StrategyProof f) (p q : Profile V A)
    (l : List V) (agree : ∀ i, i ∉ l → p i = q i) (up : Rises p q (f p)) : f q = f p := by
  classical
  induction l generalizing p with
  | nil => exact congrArg f (funext fun i => (agree i (by simp)).symm)
  | cons i l ih =>
    let m : Profile V A := fun j => if j = i then q j else p j
    have same : ∀ j, j ≠ i → p j = m j := fun j e => (ite_eq_right e).symm
    have mi : m i = q i := ite_eq_left rfl
    have step : f m = f p := by
      apply Classical.byContradiction
      intro ne
      have better := ((p i).law.total ne).resolve_left (sp p m i same)
      have better' := up i _ better
      rw [← mi] at better'
      exact sp m p i (fun j e => (same j e).symm) better'
    refine Eq.trans (ih m ?_ ?_) step
    · intro j out
      by_cases e : j = i
      · exact e.symm ▸ mi
      · exact (same j e).symm.trans (agree j (by simp [e, out]))
    · rw [step]
      intro j y a
      by_cases e : j = i
      · subst j
        exact mi ▸ a
      · exact up j y ((same j e).symm ▸ a)

/-- On a finite roll strategy-proofness entails monotonicity of the chosen alternative. -/
theorem strategy_monotone (r : Roll V) :
    Implies (StrategyProof (V := V) (A := A)) MonotoneChoice :=
  fun _ h p q up => switch_list h p q r.voters (fun i out => (out (r.covers i)).elim) up

/-- A unanimous top must be selected when the rule is onto and monotone. -/
theorem unanimous_top {f : Choice V A} (onto : Onto f) (mono : MonotoneChoice f)
    (p : Profile V A) (x : A) (all : ∀ i y, x ≠ y → (p i).above x y) : f p = x := by
  obtain ⟨q, h⟩ := onto x
  refine (mono q p ?_).trans h
  rw [h]
  intro i y a
  exact all i y (by rintro rfl; exact (q i).law.irrefl _ a)

/-- Put an entire subset before its complement on every ballot. -/
def promote (p : Profile V A) (s : A → Prop) : Profile V A := fun i => (p i).raise s

/-- Raising a unanimous superior and the winner together would force contradictory choices. -/
theorem efficient {f : Choice V A} (onto : Onto f) (mono : MonotoneChoice f)
    (p : Profile V A) (x : A) (ne : x ≠ f p) (all : ∀ i, (p i).above x (f p)) : False := by
  let q := promote p (fun y => y = x ∨ y = f p)
  apply ne
  refine Eq.trans (unanimous_top onto mono q x ?_).symm (mono p q ?_)
  · intro i y xy
    by_cases e : y = f p
    · subst y
      exact .inr ⟨iff_of_true (.inl rfl) (.inr rfl), all i⟩
    exact .inl ⟨.inl rfl, fun a => a.elim (Ne.symm xy) e⟩
  · intro i y a
    by_cases e : y = x ∨ y = f p
    · exact .inr ⟨iff_of_true (.inr rfl) e, a⟩
    exact .inl ⟨.inr rfl, e⟩

/-- Promotion of any inhabited set forces a winner within that set. -/
theorem in_promoted {f : Choice V A} (onto : Onto f) (mono : MonotoneChoice f)
    (p : Profile V A) (s : A → Prop) (x : A) (a : s x) : s (f (promote p s)) := by
  apply Classical.byContradiction
  intro no
  exact efficient onto mono _ x (fun e => no (e ▸ a)) (fun _ => .inl ⟨a, no⟩)

/-- The binary contest promotes just x and y, preserving their relative ranking. -/
def duel (p : Profile V A) (x y : A) := promote p (fun z => z = x ∨ z = y)

/-- The induced social preference ranks a distinct candidate above its defeated rival. -/
def induced (f : Choice V A) : Welfare V A :=
  fun p x y => x ≠ y ∧ f (duel p x y) = x

/-- The same two-element agenda is promoted in either notation. -/
theorem duel_swap (p : Profile V A) (x y : A) : duel p x y = duel p y x :=
  congrArg (promote p) (funext fun _ => propext or_comm)

/-- A winner stays chosen after promotion against a single opponent,
even from another profile agreeing on the relevant comparison. -/
theorem pair_win {f : Choice V A} (mono : MonotoneChoice f)
    {p q : Profile V A} {x y : A} (win : f p = x)
    (same : ∀ i, (p i).above x y → (q i).above x y) : f (duel q x y) = x := by
  refine (mono p _ ?_).trans win
  rw [win]
  intro i z a
  by_cases zx : z = x
  · exact ((p i).law.irrefl x (zx ▸ a)).elim
  by_cases zy : z = y
  · subst z
    exact .inr ⟨iff_of_true (.inl rfl) (.inr rfl), same i a⟩
  exact .inl ⟨.inl rfl, fun e => e.elim zx zy⟩

/-- Pairwise independence follows from monotonicity alone. -/
theorem induced_iia {f : Choice V A} (mono : MonotoneChoice f) : IIA (induced f) := by
  have step (p q : Profile V A) (x y : A) (same : ∀ i, (p i).above x y ↔ (q i).above x y)
      (a : induced f p x y) : induced f q x y := by
    refine ⟨a.1, pair_win mono a.2 ?_⟩
    intro i b
    exact (same i).mp (b.elim (fun h => (h.2 (.inr rfl)).elim) And.right)
  exact fun p q x y same => ⟨step p q x y same, step q p x y (fun i => (same i).symm)⟩

/-- Any promoted pair yields a strict social verdict. -/
theorem induced_total {f : Choice V A} (onto : Onto f) (mono : MonotoneChoice f)
    (p : Profile V A) (x y : A) (ne : x ≠ y) : induced f p x y ∨ induced f p y x := by
  rcases in_promoted onto mono p (fun z => z = x ∨ z = y) x (.inl rfl) with a | a
  · exact .inl ⟨ne, a⟩
  · exact .inr ⟨ne.symm, (congrArg f (duel_swap p y x)).trans a⟩

/-- The winner on a promoted triple defeats each other member in its binary contest. -/
theorem promoted_win {f : Choice V A} (mono : MonotoneChoice f) (p : Profile V A)
    (s : A → Prop) {x y : A} (win : f (promote p s) = x) (hy : s y) :
    f (duel p x y) = x := by
  apply pair_win mono win
  intro i a
  exact a.elim (fun h => (h.2 hy).elim) And.right

/-- A cycle would leave no possible choice from the promoted triple. -/
theorem induced_trans {f : Choice V A} (onto : Onto f) (mono : MonotoneChoice f)
    (p : Profile V A) (x y z : A) (l : induced f p x y) (r : induced f p y z) :
    induced f p x z := by
  have xz : x ≠ z := by
    rintro rfl
    exact l.1 (l.2.symm.trans ((congrArg f (duel_swap p x y)).trans r.2))
  let s := fun a => a = x ∨ a = y ∨ a = z
  rcases in_promoted onto mono p s x (.inl rfl) with a | a | a
  · exact ⟨xz, promoted_win mono p s a (.inr (.inr rfl))⟩
  · have b := promoted_win mono p s (y := x) a (.inl rfl)
    exact (l.1 (l.2.symm.trans ((congrArg f (duel_swap p x y)).trans b))).elim
  · have b := promoted_win mono p s (y := y) a (.inr (.inl rfl))
    exact (r.1 (r.2.symm.trans ((congrArg f (duel_swap p y z)).trans b))).elim

/-- The binary choices define an Arrow rule. This is the reduction step. -/
theorem reduction {f : Choice V A} (onto : Onto f) (mono : MonotoneChoice f) :
    ArrowRule (induced f) := by
  refine ⟨⟨fun _ _ a => a.1 rfl, induced_trans onto mono, ?_⟩, ?_, induced_iia mono⟩
  · intro p x y z a
    by_cases e : x = y
    · exact .inr (e ▸ a)
    rcases induced_total onto mono p x y e with b | b
    · exact .inl b
    · exact .inr (induced_trans onto mono p _ _ _ b a)
  · intro p x y xy same
    refine ⟨xy, unanimous_top onto mono _ x ?_⟩
    intro i z xz
    by_cases zy : z = y
    · subst z
      exact .inr ⟨iff_of_true (.inl rfl) (.inr rfl), same i⟩
    exact .inl ⟨.inl rfl, fun a => a.elim xz.symm zy⟩

/-- An onto monotone choice must give the Arrow dictator their top alternative. -/
theorem top_of_monotone (d : Agenda A) (r : Roll V) {f : Choice V A}
    (onto : Onto f) (mono : MonotoneChoice f) : ChoosesTop f := by
  obtain ⟨i, e⟩ := (arrow d r _).mp (reduction onto mono)
  exact ⟨i, fun p y ne => (e p _ y).mp ⟨ne.symm, pair_win mono rfl (fun _ => id)⟩⟩

/-- Choosing one fixed voter's top alternative prevents every unilateral gain. -/
theorem top_strategy :
    Implies (ChoosesTop (V := V) (A := A)) StrategyProof := by
  rintro f ⟨i, h⟩ p q j others gain
  have ne : f q ≠ f p := by
    intro e
    rw [e] at gain
    exact (p j).law.irrefl _ gain
  by_cases ij : i = j
  · subst j
    exact (p i).law.asym gain (h p _ ne)
  have a := h q _ ne.symm
  rw [← others i ij] at a
  exact (p i).law.asym a (h p _ ne)

/-- Gibbard–Satterthwaite for resolute rules onto the given agenda.
The two implications use unrestricted strict rankings and a finite roll. -/
theorem gibbard (d : Agenda A) (r : Roll V) :
    Equivalent (fun f : Choice V A => Onto f ∧ StrategyProof f) ChoosesTop := by
  intro f
  constructor
  · exact fun h => top_of_monotone d r h.1 (strategy_monotone r f h.2)
  · intro h
    refine ⟨?_, top_strategy _ h⟩
    obtain ⟨i, a⟩ := h
    intro x
    let p : Profile V A := fun _ => d.base.raise (· = x)
    refine ⟨p, Classical.byContradiction fun ne => ?_⟩
    exact (p i).law.asym (a p x (Ne.symm ne)) (.inl ⟨rfl, ne⟩)

/-- Among onto rules the lower-contour monotonicity test is also sufficient. -/
theorem strategy_iff (d : Agenda A) (r : Roll V) :
    Equivalent (fun f : Choice V A => Onto f ∧ StrategyProof f)
      (fun f => Onto f ∧ MonotoneChoice f) :=
  fun _ => ⟨fun h => ⟨h.1, strategy_monotone r _ h.2⟩,
    fun h => ⟨h.1, top_strategy _ (top_of_monotone d r h.1 h.2)⟩⟩

/-- A concrete opportunity to improve by changing just one report. -/
def Manipulable (f : Choice V A) :=
  ∃ (p q : Profile V A) (i : V), (∀ j, j ≠ i → p j = q j) ∧ (p i).above (f q) (f p)

/-- Every onto rule without a dictator admits an actual beneficial misreport. -/
theorem manipulation (d : Agenda A) (r : Roll V) :
    Implies (fun f : Choice V A => Onto f ∧ ¬ ChoosesTop f) Manipulable := by
  intro f h
  apply Classical.byContradiction
  intro no
  exact h.2 ((gibbard d r f).mp ⟨h.1, fun p q i a b => no ⟨p, q, i, a, b⟩⟩)

/-- Strategy-proofness is equivalent to preserving choices under rises that change only finitely many reports. -/
theorem strategy_iff_finite_changes (f : Choice V A) :
    StrategyProof f ↔ ∀ (p q : Profile V A) (l : List V),
      (∀ i, i ∉ l → p i = q i) → Rises p q (f p) → f q = f p := by
  refine ⟨fun sp => switch_list sp,?_⟩
  intro h
  classical
  intro p q i e gain
  let m : Profile V A := fun j => if j = i then (p i).raise (· = f q) else p j
  have a : f m = f p := by
    apply h p m [i]
    · intro j hj
      simp [m, show j ≠ i by simpa using hj]
    intro j y r
    by_cases ji : j = i
    · subst j
      simp only [m,ite_true]
      have x : f p ≠ f q := by
        intro eq
        rw [eq] at gain
        exact (p i).law.irrefl _ gain
      have y' : y ≠ f q := by rintro rfl; exact (p i).law.asym gain r
      exact .inr ⟨iff_of_false x y',r⟩
    · simpa [m,ji] using r
  have b : f m = f q := by
    apply h q m [i]
    · intro j hj
      have ne : j ≠ i := by simpa using hj
      simp [m,ne,e j ne]
    intro j y r
    by_cases ji : j = i
    · subst j
      simp only [m,ite_true]
      exact .inl ⟨rfl,by rintro rfl; exact (q i).law.irrefl _ r⟩
    · simpa [m,ji,e j ji] using r
  rw [← a,← b] at gain
  exact (p i).law.irrefl _ gain

/-- A global rise test suffices for strategy-proofness even with infinitely many voters. -/
theorem strategy_of_monotone (f : Choice V A) (h : MonotoneChoice f) : StrategyProof f :=
  (strategy_iff_finite_changes f).mpr fun p q _ _ => h p q

/-- On a finite roll, the two tests agree without surjectivity or an agenda size condition. -/
theorem strategy_iff_monotone (r : Roll V) (f : Choice V A) :
    StrategyProof f ↔ MonotoneChoice f :=
  ⟨strategy_monotone r f,strategy_of_monotone f⟩

end PhilLib.SocialChoice
