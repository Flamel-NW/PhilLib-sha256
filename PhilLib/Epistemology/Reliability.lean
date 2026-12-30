import PhilLib.Logic.Determination
import PhilLib.Logic.Comparison

/-!
# Process types, truth ratios and internal duplicates

The unit of assessment is a non-inferential belief token in an environment with
a finite comparison sample. The current token counts once. A classifier chooses
which other outputs count as products of the same process type. The model uses
frequencies, with no inference from a sample to a propensity.
-/

namespace PhilLib.Reliability

open Comparison

/-- A process token carries features used for classification and the truth value of its output. -/
structure Token (F : Type) where
  features : F
  correct : Bool

/-- An output to assess and a list of other outputs in the reference population. -/
structure Sample (F : Type) where
  current : Token F
  others : List (Token F)

/-- A rational threshold or observed success rate, with no assumption of reduced form. -/
structure Rate where
  hits : Nat
  total : Nat
  positive : 0 < total
  bounded : hits ≤ total

/-- Compare rates without rounding. -/
def Meets (cutoff score : Rate) : Prop :=
  cutoff.hits * score.total ≤ score.hits * cutoff.total

/-- Numerical equality of rates allows unequal sample sizes. -/
def SameRate (x y : Rate) : Prop := x.hits * y.total = y.hits * x.total

variable {F T X B A : Type}

/-- The comparison population always contains the target token. -/
def population [DecidableEq T] (kind : F → T) (s : Sample F) :=
  s.current :: s.others.filter (fun t => kind t.features == kind s.current.features)

/-- The proportion of correct outputs among tokens of the selected type. -/
def score [DecidableEq T] (kind : F → T) (s : Sample F) : Rate where
  hits := ((population kind s).filter Token.correct).length
  total := (population kind s).length
  positive := Nat.succ_pos _
  bounded := List.length_filter_le _ _

/-- The simple process criterion uses one cutoff across all samples. -/
def Reliable [DecidableEq T] (kind : F → T) (cutoff : Rate) (s : Sample F) : Prop :=
  Meets cutoff (score kind s)

/-- The lower of two thresholds accepts every output accepted by the higher threshold. -/
theorem lower_cutoff {low high : Rate} (h : Meets low high) :
    Implies (Meets high) (Meets low) := by
  intro r hr
  apply Nat.le_of_mul_le_mul_right _ high.positive
  calc
    low.hits * r.total * high.total = low.hits * high.total * r.total := by ac_rfl
    _ ≤ high.hits * low.total * r.total := Nat.mul_le_mul_right _ h
    _ = high.hits * r.total * low.total := by ac_rfl
    _ ≤ r.hits * high.total * low.total := Nat.mul_le_mul_right _ hr
    _ = _ := by ac_rfl

/-- A cutoff of one accepts precisely error-free populations. -/
theorem perfect_iff [DecidableEq T] (kind : F → T) (s : Sample F) :
    Reliable kind ⟨1, 1, by decide, by decide⟩ s ↔
      ∀ t ∈ population kind s, t.correct = true := by
  change 1 * (population kind s).length ≤
    ((population kind s).filter Token.correct).length * 1 ↔ _
  rw [Nat.one_mul, Nat.mul_one, ← List.length_filter_eq_length_iff]
  exact ⟨Nat.le_antisymm (List.length_filter_le _ _), fun e => Nat.le_of_eq e.symm⟩

/-- A verdict supervenes on the selected internal description. -/
def Internal (base : X → B) (verdict : X → Prop) := Determines base verdict

/-- The verdict separates at least one pair of internal duplicates. -/
def Diverges (base : X → B) (verdict : X → Prop) :=
  ∃ x y, base x = base y ∧ verdict x ∧ ¬ verdict y

/-- On the specified case space, failure of supervenience has an oriented witness. -/
theorem divergence_iff (base : X → B) :
    Equivalent (Diverges base) (fun verdict => ¬ Internal base verdict) := by
  classical
  intro v
  constructor
  · rintro ⟨x, y, h, hx, hy⟩
    exact Determines.refute_verdict h hx hy
  · intro h
    apply Classical.byContradiction
    intro hn
    exact h fun x y e => propext
      ⟨fun hx => Classical.byContradiction (fun hy => hn ⟨x, y, e, hx, hy⟩),
        fun hy => Classical.byContradiction (fun hx => hn ⟨y, x, e.symm, hy, hx⟩)⟩

/-- If mental states fix reflective access, dependence on accessible facts suffices for mentalism.
The implication is strict if a mental difference can be inaccessible. -/
theorem access_strict (mental : X → B) (access : X → A)
    (fixed : Determines mental access)
    (hidden : ∃ x y, access x = access y ∧ mental x ≠ mental y) :
    Strict (Internal access) (Internal mental) := by
  obtain ⟨x, y, e, ne⟩ := hidden
  refine ⟨fun _ h => fixed.trans h, ⟨fun z => mental x = mental z, ?_, ?_⟩,
    ⟨fun _ => True, fun _ _ _ => rfl⟩⟩
  · exact Determines.post mental (fun m => mental x = m)
  · exact Determines.refute_verdict (x := x) (y := y) e rfl ne

/-- Invariance under every rational cutoff is exactly invariance of the rate itself. -/
theorem all_cutoffs_iff (base : X → B) (rates : X → Rate) :
    (∀ c, Internal base (fun x => Meets c (rates x))) ↔
      ∀ x y, base x = base y → SameRate (rates x) (rates y) := by
  constructor
  · intro hi x y e
    exact Nat.le_antisymm
      (Eq.mp (hi (rates x) x y e) (Nat.le_refl _))
      (Eq.mp (hi (rates y) y x e.symm) (Nat.le_refl _))
  · intro same c x y e
    have h := same x y e
    exact propext ⟨fun hx => lower_cutoff hx _ (Nat.le_of_eq h),
      fun hy => lower_cutoff hy _ (Nat.le_of_eq (Eq.symm h))⟩

/-- A verdict set by a process model conflicts with internalism exactly if duplicates split.
The target verdict itself witnesses the satisfiability of the process analysis. -/
theorem conflict_iff (base : X → B) (target : X → Prop) :
    Conflict (Internal base) (fun v => Equivalent v target) ↔ Diverges base target := by
  rw [divergence_iff base target]
  exact conflict_criterion_iff ⟨fun _ => True, fun _ _ _ => rfl⟩

/-- Three quarters is a test value, with no claim to identify a privileged cutoff. -/
def standard : Rate := ⟨3, 4, by decide, by decide⟩

/-- The two subjects share internal states but one environment systematically deceives. -/
def environment (ordinary : Bool) : Sample Unit :=
  ⟨⟨(), ordinary⟩, List.replicate 3 ⟨(), ordinary⟩⟩

/-- At the example threshold, the same process type yields divergent verdicts for duplicates. -/
theorem demon_conflict :
    Conflict (Internal (fun _ : Bool => ()))
      (fun v => Equivalent v (fun b => Reliable id standard (environment b))) := by
  apply (conflict_iff _ _).mpr
  refine ⟨true, false, rfl, ?_, ?_⟩ <;> unfold Reliable Meets <;> decide

/-- One detailed classifier and one that pools both subclasses disagree in both directions. -/
theorem generality :
    Incomparable (Reliable (id : Bool → Bool) standard)
      (Reliable (fun _ : Bool => ()) standard) := by
  refine ⟨⟨⟨⟨true, true⟩, [⟨false, false⟩]⟩, ?_, ?_⟩,
    ⟨⟨⟨true, false⟩, List.replicate 3 ⟨false, true⟩⟩, ?_, ?_⟩⟩ <;>
    unfold Reliable Meets <;> decide

end PhilLib.Reliability
