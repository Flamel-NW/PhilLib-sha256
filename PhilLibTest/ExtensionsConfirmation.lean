import PhilLib.Science.Confirmation

/-!
# Confirmation at fixed prior odds

The odds specify a ratio of positive row totals. No reduction to lowest
terms and no common upper bound on the size of a table is assumed.
-/

namespace PhilLibTest.ExtensionsConfirmation
open PhilLib Comparison Confirmation

structure Odds where
  h : Nat
  r : Nat
  positive : 0 < h
  rival : 0 < r

abbrev Ray (p : Odds) :=
  {t : Table // (t.a + t.b) * p.r = (t.c + t.d) * p.h}

def Rise {p : Odds} (t : Ray p) := Raises t.val
def Advantage {p : Odds} (t : Ray p) := Favors t.val
def High {p : Odds} (t : Ray p) := Probable t.val
def Prediction {p : Odds} (t : Ray p) := Predicts t.val
def Opposite {p : Odds} (t : Ray p) := Raises (complement t.val)

variable (p : Odds)

private theorem row_le (t : Ray p) (h : p.h ≤ p.r) :
    t.val.a + t.val.b ≤ t.val.c + t.val.d :=
  Nat.le_of_mul_le_mul_right
    (Nat.le_trans (Nat.le_of_eq t.property) (Nat.mul_le_mul_left _ h)) p.rival

private theorem row_ge (t : Ray p) (h : p.r ≤ p.h) :
    t.val.c + t.val.d ≤ t.val.a + t.val.b :=
  Nat.le_of_mul_le_mul_right
    (Nat.le_trans (Nat.le_of_eq t.property.symm) (Nat.mul_le_mul_left _ h)) p.positive

private theorem high_rise (h : p.h ≤ p.r) : Implies (@High p) Rise := by
  intro t high
  apply (bayes_likelihood _).mpr
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left t.val.c (row_le p t h))
    (Nat.mul_lt_mul_of_pos_right high t.val.rival)

private theorem rise_high (h : p.r ≤ p.h) : Implies (@Rise p) High := by
  intro t up
  have lt := (bayes_likelihood _).mp up
  exact Nat.lt_of_not_ge fun le => Nat.not_lt_of_ge (Nat.mul_le_mul le (row_ge p t h)) lt

private theorem exhaustive (h : p.r < p.h) (t : Ray p) : Opposite t ∨ High t := by
  by_cases high : t.val.c < t.val.a
  · exact .inr high
  have le := Nat.le_of_not_gt high
  have c : 0 < t.val.c := by have := t.val.evidence; omega
  have gt : t.val.c + t.val.d < t.val.a + t.val.b := by
    apply Nat.lt_of_mul_lt_mul_right
    rw [t.property]
    exact Nat.mul_lt_mul_of_pos_left h t.val.rival
  left
  apply (bayes_likelihood _).mpr
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ le) (Nat.mul_lt_mul_of_pos_left gt c)

-- The first two tables place all evidence on one side. The third doubles
-- both row totals to leave a missed prediction while keeping posterior one.
private def hit : Ray p :=
  ⟨⟨p.h, 0, 0, p.r, by simpa using p.positive, by simpa using p.rival, by simpa using p.positive⟩,
    by simp [Nat.mul_comm]⟩

private def miss : Ray p :=
  ⟨⟨0, p.h, p.r, 0, by simpa using p.positive, by simpa using p.rival, by simpa using p.rival⟩,
    by simp [Nat.mul_comm]⟩

private def partialHit : Ray p :=
  ⟨⟨p.h, p.h, 0, p.r + p.r, Nat.add_pos_left p.positive _, by have := p.rival; omega,
    by simpa using p.positive⟩,
    by simp [Nat.mul_add, Nat.mul_comm]⟩

private theorem positive : Prediction (hit p) ∧ High (hit p) :=
  ⟨⟨rfl, by simpa [hit] using p.rival⟩, p.positive⟩

private theorem negative : Opposite (miss p) ∧ ¬ High (miss p) ∧ ¬ Prediction (miss p) :=
  ⟨prediction_strict.forward _ ⟨rfl, by simpa [miss, complement] using p.positive⟩,
    Nat.not_lt_zero _, fun h => Nat.ne_of_gt p.positive h.1⟩

private theorem partialVerdicts :
    Rise (partialHit p) ∧ High (partialHit p) ∧ ¬ Prediction (partialHit p) := by
  refine ⟨(raises_iff _).mpr ?_, p.positive, fun h => Nat.ne_of_gt p.positive h.1⟩
  change p.h * 0 < p.h * (p.r + p.r)
  rw [Nat.mul_zero]
  exact Nat.mul_pos p.positive (Nat.add_pos_left p.rival _)

private theorem predicts_rise : Strict (@Prediction p) Rise :=
  ⟨fun t => prediction_strict.forward t.val,
    ⟨_, (partialVerdicts p).1, (partialVerdicts p).2.2⟩,
    ⟨_, (positive p).1⟩⟩

private theorem conflict : Conflict (@Rise p) Opposite :=
  ⟨⟨_, (predicts_rise p).forward _ (positive p).1⟩, ⟨_, (negative p).1⟩,
    fun ⟨t, h, g⟩ => complement_conflict.incompatible ⟨t.val, h, g⟩⟩

-- If the prior is below one half, a nontrivial prediction can land exactly at one half.
private theorem tied (low : p.h < p.r) : Separates (@Prediction p) High := by
  have pos := p.positive
  let t : Ray p :=
    ⟨⟨p.h, 0, p.h, p.r - p.h, by omega, by omega, by omega⟩,
      by simp [Nat.add_sub_of_le (Nat.le_of_lt low), Nat.mul_comm]⟩
  exact ⟨t, ⟨rfl, by change 0 < 0 + (p.r - p.h); omega⟩, Nat.lt_irrefl _⟩

-- If the prior is above one half, removing one favorable observation from
-- a doubled table leaves a high posterior despite supporting the rival.
private theorem lowered (high : p.r < p.h) : Compatible (@Opposite p) High := by
  have pos := p.rival
  have eq : p.h + p.h - 1 + 1 = p.h + p.h := by omega
  let t : Ray p :=
    ⟨⟨p.h + p.h - 1, 1, p.r + p.r, 0, by omega, by omega, by omega⟩,
      by simp [eq, Nat.mul_add, Nat.mul_comm]⟩
  refine ⟨t, (raises_iff _).mpr ?_, ?_⟩
  · change 0 * (p.h + p.h - 1) < (p.r + p.r) * 1
    simp only [Nat.zero_mul, Nat.mul_one]
    omega
  · change p.r + p.r < p.h + p.h - 1
    omega

private theorem same : Equivalent (@Rise p) Advantage := fun t => bayes_likelihood t.val

private theorem no_independence : ¬ Independent (@Rise p) High := by
  intro h
  rcases Nat.le_total p.h p.r with le | ge
  · obtain ⟨t, up, notRise⟩ := h.rightOnly
    exact notRise (high_rise p le t up)
  · obtain ⟨t, up, notHigh⟩ := h.leftOnly
    exact notHigh (rise_high p ge t up)

-- All six comparisons that omit the absolute posterior test persist on every positive odds ray.
-- extension: confirmation
example : Equivalent (@Rise p) Advantage ∧ Strict (@Prediction p) Rise ∧
    Strict (@Prediction p) Advantage ∧ Conflict (@Rise p) Opposite ∧
    Conflict (@Advantage p) Opposite ∧ Conflict (@Prediction p) Opposite := by
  rw [← (same p).eq]
  exact ⟨fun _ => Iff.rfl, predicts_rise p, predicts_rise p, conflict p, conflict p,
    (conflict p).strengthen (predicts_rise p).forward (predicts_rise p).witness⟩

-- Raising and likelihood advantage each lose independence from absolute probability at every fixed prior.
-- extension: confirmation
example : ¬ Independent (@Rise p) High ∧ ¬ Independent (@Advantage p) High := by
  rw [← (same p).eq]
  exact ⟨no_independence p, no_independence p⟩

-- The order between raising and absolute probability reverses as the prior crosses one half.
-- extension: confirmation
example : (p.h < p.r → Strict (@High p) Rise) ∧ (p.h = p.r → Equivalent (@Rise p) High) ∧
    (p.r < p.h → Strict (@Rise p) High) := by
  refine ⟨?_, fun e t => ⟨rise_high p (Nat.le_of_eq e.symm) t, high_rise p (Nat.le_of_eq e) t⟩, ?_⟩
  · intro low
    obtain ⟨t, pred, notHigh⟩ := tied p low
    exact ⟨high_rise p (Nat.le_of_lt low),
      ⟨t, (predicts_rise p).forward t pred, notHigh⟩, ⟨_, (positive p).2⟩⟩
  · intro high
    obtain ⟨t, opp, prob⟩ := lowered p high
    exact ⟨rise_high p (Nat.le_of_lt high),
      ⟨t, prob, fun r => (conflict p).incompatible ⟨t, r, opp⟩⟩, (conflict p).left⟩

-- Prediction retains independence exactly below prior one half and strictly implies high probability otherwise.
-- extension: confirmation
example : (Independent (@Prediction p) High ↔ p.h < p.r) ∧
    (p.r ≤ p.h → Strict (@Prediction p) High) := by
  have strong (ge : p.r ≤ p.h) : Strict (@Prediction p) High :=
    ⟨(predicts_rise p).forward.trans (rise_high p ge),
      ⟨_, (partialVerdicts p).2⟩, (predicts_rise p).witness⟩
  refine ⟨⟨?_, ?_⟩, strong⟩
  · intro h
    obtain ⟨t, pred, notHigh⟩ := h.leftOnly
    exact Nat.lt_of_not_ge fun ge => notHigh ((strong ge).forward t pred)
  · intro low
    exact ⟨⟨tied p low, ⟨_, (partialVerdicts p).2⟩⟩, ⟨_, positive p⟩,
      ⟨_, (negative p).2.2, (negative p).2.1⟩⟩

-- Complement confirmation and a high posterior can overlap above prior one half, but then they exhaust the possibilities.
-- extension: confirmation
example : Incomparable (@Opposite p) High ∧ ¬ Independent (@Opposite p) High ∧
    (Conflict (@Opposite p) High ↔ p.h ≤ p.r) ∧
    (p.r < p.h → Compatible (@Opposite p) High ∧ ∀ t : Ray p, Opposite t ∨ High t) := by
  have apart (le : p.h ≤ p.r) : Conflict (@Opposite p) High :=
    ⟨(conflict p).right, ⟨_, (positive p).2⟩,
      fun ⟨t, opp, prob⟩ => (conflict p).incompatible ⟨t, high_rise p le t prob, opp⟩⟩
  refine ⟨⟨⟨_, (negative p).1, (negative p).2.1⟩,
    ⟨_, (positive p).2, fun opp => (conflict p).incompatible
      ⟨_, (predicts_rise p).forward _ (positive p).1, opp⟩⟩⟩,
    ?_, ⟨fun h => Nat.le_of_not_gt fun gt => h.incompatible (lowered p gt), apart⟩,
    fun gt => ⟨lowered p gt, exhaustive p gt⟩⟩
  intro h
  obtain ⟨t, noOpp, noHigh⟩ := h.neither
  have gt := Nat.lt_of_not_ge fun le => (apart le).incompatible h.both
  exact (exhaustive p gt t).elim noOpp noHigh

-- At or below the boundary, evidence occupying both full rows witnesses the joint failure of the two tests.
-- extension: confirmation
example : (∃ t : Ray p, ¬ Opposite t ∧ ¬ High t) ↔ p.h ≤ p.r := by
  constructor
  · rintro ⟨t, noOpp, noHigh⟩
    exact Nat.le_of_not_gt fun gt => (exhaustive p gt t).elim noOpp noHigh
  · intro le
    let t : Ray p :=
      ⟨⟨p.h, 0, p.r, 0, by simpa using p.positive, by simpa using p.rival,
        Nat.add_pos_left p.positive _⟩, by simp [Nat.mul_comm]⟩
    exact ⟨t, (tautology_neutral t.val rfl rfl).2, Nat.not_lt_of_ge le⟩

end PhilLibTest.ExtensionsConfirmation
