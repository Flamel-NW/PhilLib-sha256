import PhilLib.Science.Ravens
import PhilLib.Logic.MinimalConflict

/-!
# Joint confirmation profiles for the raven hypothesis

A single rule must realize all four judgments about the same law. A single
distribution on pairs of objects provides all four Bayesian evidence tables.
The two requirements prevent choosing a different rule or prior for each case.
-/

namespace PhilLib.Ravens.Scope

open Comparison Confirmation Observation

variable {A : Type}

/-- Nicod's positive clause and exclusion of counterexamples, with contraposition. -/
def Weak (r : Rule A) :=
  Positive r ∧ ContrapositiveInvariant r ∧ ExcludesCounterexamples r

/-- The corresponding package requiring invariance under pointwise agreement. -/
def Full (r : Rule A) :=
  Positive r ∧ Invariant r ∧ ExcludesCounterexamples r

/-- Support every matching pair, plus any satisfying observation selected by S. -/
def extend (S : A → Prop) : Rule A := fun h x => matching h x ∨ (S x ∧ h.holds x)

/-- The extra support can be chosen at will without losing contraposition invariance. -/
theorem extend_weak (S : A → Prop) : Weak (extend S) := by
  obtain ⟨p, i, e⟩ := matching_properties (A := A)
  exact ⟨fun h x a b => .inl (p h x a b),
    fun h x => or_congr (i h x) (and_congr_right fun _ => contraposition h x),
    fun h x a nb k => k.elim (e h x a nb) (fun w => nb (w.2 a))⟩

/-- A proposed support profile for one law extends to a weak rule on all laws
exactly when it contains matching and lies within material satisfaction. -/
theorem weak_profiles (h : Law A) :
    Equivalent (fun S => Compatible Weak (fun r => Equivalent (r h) S))
      (fun S => Implies (matching h) S ∧ Implies S h.holds) := by
  intro S
  constructor
  · rintro ⟨r, ⟨p, i, e⟩, eq⟩
    exact ⟨fun x m => (eq x).mp (matching_least p i h x m),
      fun x s a => Classical.byContradiction (fun nb => e h x a nb ((eq x).mpr s))⟩
  · rintro ⟨lo, hi⟩
    exact ⟨extend S, extend_weak S, fun x =>
      ⟨fun k => k.elim (lo x) And.left, fun s => .inr ⟨s, hi x s⟩⟩⟩

/-- Pointwise invariance leaves exactly one possible support profile for each law. -/
theorem full_profiles (h : Law A) :
    Equivalent (fun S => Compatible Full (fun r => Equivalent (r h) S))
      (fun S => Equivalent S h.holds) := by
  intro S
  constructor
  · rintro ⟨r, axioms, eq⟩
    exact eq.symm.trans (((material_characterization r).mp axioms) h)
  · intro eq
    exact ⟨fun k => k.holds, (material_characterization _).mpr (fun _ _ => Iff.rfl), eq.symm⟩

/-! ## A single sample space for four evidence events -/

/-- Multiplicities by truth of the hypothesis and identity of the first object.
Each row starts with black ravens, black shoes and white shoes. Only the rival
row can contain white ravens. Every observation has positive marginal mass. -/
structure Sample where
  yesRaven : Nat
  yesBlackShoe : Nat
  yesWhiteShoe : Nat
  noRaven : Nat
  noBlackShoe : Nat
  noWhiteShoe : Nat
  noWhiteRaven : Nat
  possible : 0 < yesRaven + yesBlackShoe + yesWhiteShoe
  observed : 0 < yesRaven + noRaven ∧ 0 < yesBlackShoe + noBlackShoe ∧
    0 < yesWhiteShoe + noWhiteShoe ∧ 0 < noWhiteRaven

/-- Counts in the row where both objects satisfy the law. -/
def Sample.hit (s : Sample) : Observation → Nat
  | blackRaven => s.yesRaven
  | blackShoe => s.yesBlackShoe
  | whiteShoe => s.yesWhiteShoe
  | whiteRaven => 0

/-- Counts in the row where at least one object falsifies the law. -/
def Sample.miss (s : Sample) : Observation → Nat
  | blackRaven => s.noRaven
  | blackShoe => s.noBlackShoe
  | whiteShoe => s.noWhiteShoe
  | whiteRaven => s.noWhiteRaven

/-- Number of samples satisfying the hypothesis. -/
def Sample.yes (s : Sample) := s.yesRaven + s.yesBlackShoe + s.yesWhiteShoe

/-- Number of samples falsifying the hypothesis. -/
def Sample.no (s : Sample) := s.noRaven + s.noBlackShoe + s.noWhiteShoe + s.noWhiteRaven

/-- Each positive cell can be realized by repeating one world with the specified
first object. A second white raven suffices for falsity in every column. -/
theorem realizable_cells (s : Sample) (x : Observation) :
    (0 < s.hit x → ∃ w : World, w.1 = x ∧ Hypothesis w) ∧
    (0 < s.miss x → ∃ w : World, w.1 = x ∧ ¬ Hypothesis w) := by
  constructor
  · intro pos
    refine ⟨(x, blackRaven), rfl, ?_⟩
    cases x <;> simp [Sample.hit, Hypothesis, ravensBlack, Law.holds] at *
  · exact fun _ => ⟨(x, whiteRaven), rfl, by simp [Hypothesis, ravensBlack, Law.holds]⟩

/-- Collapse one evidence column against the other three, preserving both row totals. -/
def Sample.table (s : Sample) (x : Observation) : Table where
  a := s.hit x
  b := s.yes - s.hit x
  c := s.miss x
  d := s.no - s.miss x
  hypothesis := by have h : 0 < s.yes := s.possible; omega
  rival := by have h := s.observed; unfold Sample.no; omega
  evidence := by have h := s.observed; cases x <;> simp only [Sample.hit, Sample.miss] <;> omega

/-- Evidence x raises the probability of the law in this population. -/
def Supports (s : Sample) (x : Observation) := Raises (s.table x)

/-- Each collapsed table uses exactly the same prior row totals. -/
theorem row_totals (s : Sample) (x : Observation) :
    (s.table x).a + (s.table x).b = s.yes ∧ (s.table x).c + (s.table x).d = s.no := by
  cases x <;> simp only [Sample.table, Sample.hit, Sample.miss, Sample.yes, Sample.no] <;> omega

/-- Bayesian relevance amounts to a strict excess of the conditional cell frequency
in the H row over that in the rival row. -/
theorem supports_iff (s : Sample) (x : Observation) :
    Supports s x ↔ s.hit x * s.no > s.miss x * s.yes := by
  rw [Supports, bayes_likelihood, Favors, (row_totals s x).1, (row_totals s x).2]
  rfl

/-- A first white raven has zero probability under the hypothesis. -/
theorem white_raven_excluded (s : Sample) : ¬ Supports s whiteRaven := by
  simp [supports_iff, Sample.hit]

/-- The weaker package can reproduce the positive support verdict for every object. -/
def WeakFit (s : Sample) := Compatible Weak (fun r => Equivalent (r ravensBlack) (Supports s))

/-- The stronger package can reproduce the positive support verdict for every object. -/
def FullFit (s : Sample) := Compatible Full (fun r => Equivalent (r ravensBlack) (Supports s))

/-- Contraposition requires two specific positive Bayesian updates. The black shoe
may also confirm. A white raven is automatically excluded. -/
theorem weak_fit_iff :
    Equivalent WeakFit (fun s => Supports s blackRaven ∧ Supports s whiteShoe) := by
  intro s
  refine (weak_profiles ravensBlack (Supports s)).trans ?_
  constructor
  · exact fun h => ⟨h.1 _ (by simp [matching, ravensBlack]),
      h.1 _ (by simp [matching, ravensBlack])⟩
  · rintro ⟨r, w⟩
    constructor
    · intro x
      cases x <;> simp [r, w, matching, ravensBlack]
    · intro x
      cases x <;> simp [white_raven_excluded, Law.holds, ravensBlack]

/-- Full pointwise invariance adds precisely the requirement that a black shoe confirm. -/
theorem full_fit_iff :
    Equivalent FullFit (fun s => WeakFit s ∧ Supports s blackShoe) := by
  intro s
  refine (full_profiles ravensBlack (Supports s)).trans ?_
  change Equivalent (Supports s) ravensBlack.holds ↔ WeakFit s ∧ Supports s blackShoe
  rw [weak_fit_iff s]
  constructor
  · intro h
    exact ⟨⟨(h _).mpr (by simp [Law.holds, ravensBlack]),
      (h _).mpr (by simp [Law.holds, ravensBlack])⟩, (h _).mpr (by simp [Law.holds, ravensBlack])⟩
  · rintro ⟨⟨r, w⟩, b⟩ x
    cases x <;> simp [r, w, b, white_raven_excluded, Law.holds, ravensBlack]

/-- Fitting the full package strictly entails fitting the weaker one. With
row counts (6,2,4) and (1,1,1,1), only the black shoe blocks full agreement. -/
theorem full_fit_strict : Strict FullFit WeakFit := by
  let a : Sample := ⟨6, 2, 4, 1, 1, 1, 1, by decide, by decide⟩
  let b : Sample := ⟨4, 4, 4, 1, 1, 1, 1, by decide, by decide⟩
  apply (Equivalent.strict_conj_iff (Q := fun s => Supports s blackShoe) full_fit_iff).mpr
  refine ⟨⟨a, ?_, ?_⟩, b, ?_, ?_⟩ <;> simp only [weak_fit_iff _, supports_iff] <;> decide

/-- Agreement on the white shoe in isolation leaves open the black raven verdict. -/
theorem weak_fit_strict :
    Strict WeakFit (fun s => Compatible (fun r => Positive r ∧ Invariant r)
      (Agrees (s.table whiteShoe))) := by
  let a : Sample := ⟨2, 3, 7, 1, 1, 1, 1, by decide, by decide⟩
  exact ⟨fun s h => (compatibility_iff_raises _).mpr ((weak_fit_iff s).mp h).2,
    ⟨a, (compatibility_iff_raises _).mpr (by unfold Raises; decide),
      fun h => (show ¬ Supports a blackRaven by rw [supports_iff]; decide)
        ((weak_fit_iff a).mp h).1⟩, full_fit_strict.weaker⟩

/-! ## What follows from keeping the raven frequency fixed? -/

/-- The first object is equally likely to be a raven in the two rows.
Every raven in the H row is black. -/
def RavenNeutral (s : Sample) :=
  s.yesRaven * s.no = (s.noRaven + s.noWhiteRaven) * s.yes

/-- Observing x leaves the probability of H unchanged. -/
def Neutral (x : Observation) (s : Sample) := s.hit x * s.no = s.miss x * s.yes

/-- Only a black raven gives positive support. The two shoes may be neutral or adverse. -/
def RavenOnly (s : Sample) :=
  Supports s blackRaven ∧ ¬ Supports s blackShoe ∧ ¬ Supports s whiteShoe

/-- Fixing the raven frequency is equivalent to conserving the combined shoe
frequency, after both rows have been put over a common denominator. -/
theorem balance_iff :
    Equivalent RavenNeutral (fun s =>
      s.yesBlackShoe * s.no + s.yesWhiteShoe * s.no =
        s.noBlackShoe * s.yes + s.noWhiteShoe * s.yes) := by
  intro s
  have sums : (s.yesRaven + s.yesBlackShoe + s.yesWhiteShoe) * s.no =
      (s.noRaven + s.noBlackShoe + s.noWhiteShoe + s.noWhiteRaven) * s.yes :=
    Nat.mul_comm s.yes s.no
  simp only [RavenNeutral, Nat.add_mul] at sums ⊢
  omega

/-- Since a white raven can occur, fixing the raven frequency ensures a
strict increase in the proportion of black ravens given the hypothesis. -/
theorem raven_positive : Implies RavenNeutral (fun s => Supports s blackRaven) := by
  intro s h
  have pos : 0 < s.noWhiteRaven * s.yes := Nat.mul_pos s.observed.2.2.2 s.possible
  rw [supports_iff]
  simp only [RavenNeutral, Nat.add_mul, Sample.hit, Sample.miss] at h ⊢
  omega

/-- Under raven neutrality a white shoe confirms precisely when a black shoe
disconfirms, with disconfirmation measured by raising the complement. -/
theorem shoe_reversal :
    Equivalent (restrict RavenNeutral (fun s => Supports s whiteShoe))
      (restrict RavenNeutral (fun s => Raises (complement (s.table blackShoe)))) := by
  rintro ⟨s, h⟩
  have eq := (balance_iff s).mp h
  change Supports s whiteShoe ↔ Raises (complement (s.table blackShoe))
  rw [supports_iff, bayes_likelihood, Favors]
  change s.yesWhiteShoe * s.no > s.noWhiteShoe * s.yes ↔
    s.noBlackShoe * ((s.table blackShoe).a + (s.table blackShoe).b) >
      s.yesBlackShoe * ((s.table blackShoe).c + (s.table blackShoe).d)
  rw [(row_totals s blackShoe).1, (row_totals s blackShoe).2]
  omega

/-- Under raven neutrality there is support only from black ravens precisely
when a black shoe is neutral. The white shoe must then also be neutral. -/
theorem raven_only_iff :
    Equivalent (restrict RavenNeutral RavenOnly) (restrict RavenNeutral (Neutral blackShoe)) := by
  rintro ⟨s, h⟩
  have pos := (supports_iff s blackRaven).mp (raven_positive s h)
  have eq := (balance_iff s).mp h
  change RavenOnly s ↔ Neutral blackShoe s
  simp only [RavenOnly, supports_iff, Neutral, Sample.hit, Sample.miss] at pos ⊢
  omega

/-- The two shoe observations are neutral together exactly when raven status
and black shoe status are both neutral. -/
theorem joint_neutrality :
    Equivalent (fun s => RavenNeutral s ∧ Neutral blackShoe s)
      (fun s => Neutral whiteShoe s ∧ Neutral blackShoe s) := by
  intro s
  simp only [balance_iff s, Neutral, Sample.hit, Sample.miss]
  omega

/-- Contraposition agreement and raven neutrality realize all four joint verdicts. -/
theorem weak_independent : Independent RavenNeutral WeakFit := by
  let a : Sample := ⟨6, 3, 3, 1, 1, 1, 1, by decide, by decide⟩
  let b : Sample := ⟨4, 4, 4, 1, 1, 1, 1, by decide, by decide⟩
  let c : Sample := ⟨6, 2, 4, 1, 1, 1, 1, by decide, by decide⟩
  let d : Sample := ⟨7, 3, 2, 1, 1, 1, 1, by decide, by decide⟩
  refine ⟨⟨⟨a, ?_, ?_⟩, ⟨b, ?_, ?_⟩⟩, ⟨c, ?_, ?_⟩, d, ?_, ?_⟩ <;>
    simp only [weak_fit_iff _, supports_iff, RavenNeutral] <;> decide

/-- With raven frequency fixed the two shoes cannot both confirm. Each of
raven neutrality and full agreement is separately consistent. -/
theorem full_conflict : Conflict RavenNeutral FullFit := by
  refine complement_conflict.transfer (fun t : Sample => t.table blackShoe) ?_
    (weak_independent.both.imp fun _ h => h.1) full_fit_strict.witness
  intro t n f
  obtain ⟨w, b⟩ := (full_fit_iff t).mp f
  exact ⟨b, (shoe_reversal ⟨t, n⟩).mp ((weak_fit_iff t).mp w).2⟩

/-- Joint neutrality suffices for the black-raven-only profile. With (7,3,2)
in the H row a white shoe instead lowers the probability, giving the same positives. -/
theorem neutrality_strict :
    Strict (fun s => RavenNeutral s ∧ Neutral blackShoe s) RavenOnly := by
  let a : Sample := ⟨7, 3, 2, 1, 1, 1, 1, by decide, by decide⟩
  let b : Sample := ⟨6, 3, 3, 1, 1, 1, 1, by decide, by decide⟩
  refine ⟨fun s h => (raven_only_iff ⟨s, h.1⟩).mpr h.2, ⟨a, ?_, ?_⟩, b, ?_⟩ <;>
    simp only [RavenOnly, supports_iff, RavenNeutral, Neutral] <;> decide

/-- Each neutrality constraint is indispensable within this sufficient pair.
Deleting either allows positive confirmation by a white shoe. -/
theorem neutrality_minimal :
    MinimalSufficient (fun _ => True) (pairFamily RavenNeutral (Neutral blackShoe)) RavenOnly := by
  obtain ⟨s, hn, hb⟩ := neutrality_strict.witness
  apply minimalSufficient_pair_iff.mpr
  refine ⟨⟨⟨s,trivial⟩,hn,hb⟩, fun x => neutrality_strict.forward x.val, ?_, ?_⟩
  · obtain ⟨t, n, w⟩ := weak_independent.both
    exact ⟨⟨t,trivial⟩, n, fun k => k.2.2 ((weak_fit_iff t).mp w).2⟩
  · let t : Sample := ⟨5, 3, 4, 1, 1, 1, 1, by decide, by decide⟩
    have w : Supports t whiteShoe := by rw [supports_iff]; decide
    exact ⟨⟨t,trivial⟩, by unfold restrict Neutral; decide, fun k => k.2.2 w⟩

/-! ## Change what is already known about the first observation -/

/-- Condition on a nonblack first object, then test whether it is a nonraven.
The two retained columns are white shoe and white raven. A positive white-shoe
count in the H row keeps H possible after conditioning. -/
def nonblackTable (s : {s : Sample // 0 < s.yesWhiteShoe}) : Table where
  a := s.val.yesWhiteShoe
  b := 0
  c := s.val.noWhiteShoe
  d := s.val.noWhiteRaven
  hypothesis := by simpa using s.property
  rival := Nat.add_pos_right _ s.val.observed.2.2.2
  evidence := Nat.add_pos_left s.property _

/-- Given a nonblack first object, H predicts a nonraven and a white raven is
still a possible alternative in the selected sample. -/
theorem nonblack_predicts (s : {s : Sample // 0 < s.yesWhiteShoe}) :
    Predicts (nonblackTable s) :=
  ⟨rfl, by simpa [nonblackTable] using s.val.observed.2.2.2⟩

/-- On one population the unrestricted white shoe lowers the probability of H.
Finding a nonraven given a nonblack object increases it. -/
theorem selection_reversal :
    Compatible (fun s => Raises (nonblackTable s))
      (fun s => Raises (complement (s.val.table whiteShoe))) := by
  let s : Sample := ⟨7, 3, 2, 1, 1, 1, 1, by decide, by decide⟩
  let t : {s : Sample // 0 < s.yesWhiteShoe} := ⟨s, by decide⟩
  exact ⟨t, prediction_strict.forward _ (nonblack_predicts t), by unfold Raises; decide⟩

/-- Unrestricted positive relevance for a white shoe strictly entails positive
relevance for a nonraven after selection. Both tests use the same population. -/
theorem selection_strict :
    Strict (fun s => Supports s.val whiteShoe)
      (fun s : {s : Sample // 0 < s.yesWhiteShoe} => Raises (nonblackTable s)) := by
  obtain ⟨t, pos, neg⟩ := selection_reversal
  let s : Sample := ⟨4, 4, 4, 1, 1, 1, 1, by decide, by decide⟩
  exact ⟨fun x _ => prediction_strict.forward _ (nonblack_predicts x),
    ⟨t, pos, fun p => complement_conflict.incompatible ⟨_, p, neg⟩⟩,
    ⟨s, by decide⟩, (supports_iff s whiteShoe).mpr (by decide)⟩

end PhilLib.Ravens.Scope
