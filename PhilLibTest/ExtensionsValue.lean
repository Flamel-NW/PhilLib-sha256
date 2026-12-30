import PhilLib.Social.Preferences
import PhilLib.Ethics.Distribution
import PhilLib.Ethics.Alternatives

/-! Local tests for additional comparisons of preference, welfare and agency. -/

namespace PhilLibTest.ExtensionsValue
open PhilLib Preferences SocialChoice

namespace Recovery
variable {A : Type}

-- Each query reports either an indifference or its denial. Unasked pairs supply no such data.
def SameReport (ask r s : Preference A) :=
  strictPart r = strictPart s ∧
  ∀ x y, ask x y → (r x y ∧ r y x ↔ s x y ∧ s y x)

def Identified (ask r : Preference A) (x y : A) :=
  ∀ s, SameReport ask r s → (r x y ↔ s x y)

def Visible (ask r : Preference A) (x y : A) :=
  strictPart r x y ∨ strictPart r y x ∨ ask x y ∨ ask y x

theorem visible_iff (ask r : Preference A) (x y : A) :
    Identified ask r x y ↔ Visible ask r x y := by
  classical
  constructor
  · intro identified
    apply Classical.byContradiction
    intro miss
    have f : ¬ strictPart r x y := fun h => miss (.inl h)
    have g : ¬ strictPart r y x := fun h => miss (.inr (.inl h))
    let pair := fun a b => (a = x ∧ b = y) ∨ (a = y ∧ b = x)
    let s := fun a b => if pair a b then ¬ r x y else r a b
    have symm (a b) : pair a b ↔ pair b a := by
      simp only [pair, and_comm, or_comm]
    have report : SameReport ask r s := by
      constructor
      · funext a b
        apply propext
        by_cases h : pair a b
        · have absent : ¬ strictPart r a b := by
            rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
            · exact f
            · exact g
          exact iff_of_false absent (by simp [strictPart, s, h, (symm a b).mp h])
        · simp [strictPart, s, h, mt (symm a b).mpr h]
      · intro a b asked
        have h : ¬ pair a b := by
          rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
          · exact miss (.inr (.inr (.inl asked)))
          · exact miss (.inr (.inr (.inr asked)))
        simp [s, h, mt (symm a b).mpr h]
    have flip : r x y ↔ ¬ r x y := by simpa [s, pair] using identified s report
    have n : ¬ r x y := fun a => flip.mp a a
    exact n (flip.mpr n)
  · rintro visible s ⟨same, answers⟩
    have f := Iff.of_eq (congrFun (congrFun same x) y)
    have g := Iff.of_eq (congrFun (congrFun same y) x)
    have answer (tie : r x y ∧ r y x ↔ s x y ∧ s y x) : r x y ↔ s x y := by
      constructor
      · intro e
        by_cases t : r y x
        · exact (tie.mp ⟨e, t⟩).1
        · exact (f.mp ⟨e, t⟩).1
      · intro e
        by_cases t : s y x
        · exact (tie.mpr ⟨e, t⟩).1
        · exact (f.mpr ⟨e, t⟩).1
    rcases visible with h | h | h | h
    · exact iff_of_true h.1 (f.mp h).1
    · exact iff_of_false h.2 (g.mp h).2
    · exact answer (answers x y h)
    · exact answer (and_comm.trans ((answers y x h).trans and_comm))

-- Each unqueried non-strict pair admits a local switch between a gap and a tie.
-- extension: weak-recovery
example (ask r : Preference A) (x y : A) :
    Identified ask r x y ↔ Visible ask r x y := visible_iff ask r x y

-- To identify every possible relation, inspect each unordered pair, including the diagonal.
-- extension: weak-recovery
example (ask : Preference A) :
    (∀ r s, SameReport ask r s → r = s) ↔ ∀ x y, ask x y ∨ ask y x := by
  constructor
  · intro all x y
    have h : Identified ask (fun _ _ => False) x y :=
      fun s e => by rw [all _ s e]
    simpa [Visible, strictPart] using (visible_iff _ _ _ _).mp h
  · intro cover r s report
    funext x y
    exact propext ((visible_iff ask r x y).mpr (.inr (.inr (cover x y))) s report)

-- Querying only the diagonal leaves an equality order indistinguishable from universal ties.
-- extension: weak-recovery
example : SameReport (Eq (α := Bool)) Eq (fun _ _ => True) ∧
    ¬ Identified (Eq (α := Bool)) Eq true false := by
  constructor
  · constructor
    · funext x y
      simp [strictPart, eq_comm]
    · rintro x _ rfl
      simp
  · rw [visible_iff]
    simp [Visible, strictPart]

end Recovery

namespace Lotteries
open Decision
variable {A : Type}

def draw (p : A × A) : Lottery A := ⟨[p.1, p.2], by simp⟩

def Safe (f : A × A → Prop) :=
  ∀ u v : A → Nat, OrdinalAgreement (u, v) →
    ∀ p q, f p → f q → (EU u (draw p) (draw q) ↔ EU v (draw p) (draw q))

def Overlap (p q : A × A) :=
  p.1 = q.1 ∨ p.1 = q.2 ∨ p.2 = q.1 ∨ p.2 = q.2

theorem compare (u : A → Nat) (p q : A × A) :
    EU u (draw p) (draw q) ↔ u q.1 + u q.2 ≤ u p.1 + u p.2 := by
  rw [equal_size u (draw p) (draw q) rfl]
  simp [draw, total]

-- Give both tickets of p utility three, and the two distinct tickets of q zero and five.
theorem reversal (p q : A × A) (disjoint : ¬ Overlap p q) (risk : q.1 ≠ q.2) :
    ∃ u v : A → Nat, OrdinalAgreement (u, v) ∧
      strictPart (EU u) (draw p) (draw q) ∧ strictPart (EU v) (draw q) (draw p) := by
  classical
  let u := fun x => if x = q.1 then 0 else if x = q.2 then 5 else 3
  have l : u p.1 = 3 := by
    simp [u, show p.1 ≠ q.1 from fun h => disjoint (.inl h),
      show p.1 ≠ q.2 from fun h => disjoint (.inr (.inl h))]
  have r : u p.2 = 3 := by
    simp [u, show p.2 ≠ q.1 from fun h => disjoint (.inr (.inr (.inl h))),
      show p.2 ≠ q.2 from fun h => disjoint (.inr (.inr (.inr h)))]
  have a : u q.1 = 0 := by simp [u]
  have b : u q.2 = 5 := by simp [u, Ne.symm risk]
  refine ⟨u, fun x => u x * u x, ?_, ?_, ?_⟩
  · funext x y
    exact propext Nat.mul_self_lt_mul_self_iff.symm
  all_goals simp [strictPart, compare, l, r, a, b]

theorem safe_iff (f : A × A → Prop) :
    Safe f ↔ ∀ p q, f p → f q → Overlap p q ∨ (p.1 = p.2 ∧ q.1 = q.2) := by
  constructor
  · intro safe p q fp fq
    have sure : ∀ i j, f i → f j → ¬ Overlap i j → j.1 = j.2 := by
      intro i j fi fj disjoint
      apply Classical.byContradiction
      intro risk
      obtain ⟨u, v, h, win, lose⟩ := reversal i j disjoint risk
      exact lose.2 ((safe u v h i j fi fj).mp win.1)
    by_cases h : Overlap p q
    · exact .inl h
    · have rev : ¬ Overlap q p := by
        rintro (e | e | e | e)
        · exact h (.inl e.symm)
        · exact h (.inr (.inr (.inl e.symm)))
        · exact h (.inr (.inl e.symm))
        · exact h (.inr (.inr (.inr e.symm)))
      exact .inr ⟨sure q p fq fp rev, sure p q fp fq h⟩
  · intro family u v h p q fp fq
    have same (x y) : u x ≤ u y ↔ v x ≤ v y :=
      Nat.not_lt.symm.trans ((not_congr (Iff.of_eq (congrFun (congrFun h x) y))).trans Nat.not_lt)
    rw [compare, compare]
    have a := same q.1 p.1
    have b := same q.2 p.2
    have c := same q.1 p.2
    have d := same q.2 p.1
    rcases family p q fp fq with (e | e | e | e) | ⟨e, g⟩
    all_goals first | rw [e, g]; omega | rw [e]; omega

-- For two equally likely tickets, only disjoint pairs with genuine risk permit reversals.
-- extension: utility-information
example (f : A × A → Prop) :
    Safe f ↔ ∀ p q, f p → f q → Overlap p q ∨ (p.1 = p.2 ∧ q.1 = q.2) :=
  safe_iff f

-- A common ticket allows the other prize to vary over all natural numbers.
-- extension: utility-information
example (a : Nat) : Safe (fun p => p.1 = a) :=
  (safe_iff _).mpr fun _ _ x y => .inl (.inl (x.trans y.symm))

-- A disjoint third prize permits strict reversal against a nondegenerate lottery.
-- extension: utility-information
example : ∃ u v : Nat → Nat, OrdinalAgreement (u, v) ∧
    strictPart (EU u) (draw (2, 2)) (draw (0, 1)) ∧
    strictPart (EU v) (draw (0, 1)) (draw (2, 2)) :=
  reversal _ _ (by simp [Overlap]) (by decide)

end Lotteries

namespace Welfare
open Distribution

-- Permit each person to recode their welfare independently while preserving all strict rankings.
def Preserves (f : Nat → Nat) := OrdinalAgreement (id, f)

def Robust (x y : Allocation) :=
  ∀ f g : Nat → Nat, Preserves f → Preserves g →
    Total (f x.1, g x.2) (f y.1, g y.2)

theorem rescale (a : Nat) (positive : 0 < a) : Preserves (fun n => a * n) := by
  funext x y
  exact propext (Nat.mul_lt_mul_left positive).symm

theorem increasing {f : Nat → Nat} (h : Preserves f) (x y : Nat) :
    x < y ↔ f x < f y := Iff.of_eq (congrFun (congrFun h y) x)

theorem robust_iff (x y : Allocation) : Robust x y ↔ Pareto x y := by
  constructor
  · intro robust
    have baseline : y.1 + y.2 < x.1 + x.2 := robust id id rfl rfl
    have left : y.1 ≤ x.1 := by
      have check : (x.2 + 1) * y.1 + y.2 < (x.2 + 1) * x.1 + x.2 :=
        robust _ id (rescale (x.2 + 1) (Nat.zero_lt_succ _)) rfl
      apply Nat.le_of_not_gt
      intro loss
      have large := Nat.mul_le_mul_left (x.2 + 1) (show x.1 + 1 ≤ y.1 from loss)
      rw [Nat.mul_add, Nat.mul_one] at large
      omega
    have right : y.2 ≤ x.2 := by
      have check : y.1 + (x.1 + 1) * y.2 < x.1 + (x.1 + 1) * x.2 :=
        robust id _ rfl (rescale (x.1 + 1) (Nat.zero_lt_succ _))
      apply Nat.le_of_not_gt
      intro loss
      have large := Nat.mul_le_mul_left (x.1 + 1) (show x.2 + 1 ≤ y.2 from loss)
      rw [Nat.mul_add, Nat.mul_one] at large
      omega
    exact ⟨left, right, by omega⟩
  · rintro ⟨l, r, gain⟩ f g hf hg
    have := increasing hf x.1 y.1
    have := increasing hg x.2 y.2
    have := increasing hf y.1 x.1
    have := increasing hg y.2 x.2
    change f y.1 + g y.2 < f x.1 + g x.2
    omega

-- Exactly Pareto improvements survive all independent ordinal recodings of the two scales.
-- extension: distributive-improvement
example (x y : Allocation) : Robust x y ↔ Pareto x y := robust_iff x y

-- Weighting one person's unit twice as heavily reverses a total ranking with both ballots fixed.
-- extension: distributive-improvement
example : let double := fun n : Nat => 2 * n
    let x : Allocation := (1, 0)
    let y : Allocation := (0, 1)
    Preserves double ∧ Preserves id ∧
    Total (double x.1, x.2) (double y.1, y.2) ∧
    Total (y.1, double y.2) (x.1, double x.2) ∧
    Robust (1, 1) x :=
  ⟨rescale 2 (by decide), rfl, Nat.lt_succ_self 1, Nat.lt_succ_self 1,
    (robust_iff _ _).mpr (by simp [Distribution.Pareto])⟩

end Welfare

namespace Reasons
open Agency

-- An admissible reason profile favors one of the binary actions. The decision procedure
-- is fixed across profiles and can ignore their recommendations, even at actuality.
structure Mechanism (s : Situation) (R : Type) where
  actual : R
  live : R → Prop
  favors : R → Bool
  decideAt : R → Bool
  present : live actual
  anchored : decideAt actual = s.decision

variable {s : Situation} {R X : Type}

-- A deliberately weak test requires agreement at actuality and at one live contrary profile.
def Follows (m : Mechanism s R) :=
  m.favors m.actual = s.decision ∧
  ∃ r, m.live r ∧ m.favors r ≠ m.favors m.actual ∧ m.decideAt r = m.favors r

-- A change in what is observed under some live contrary reason, fixing the override policy.
def Responds (m : Mechanism s R) (read : Bool → X) :=
  m.favors m.actual = s.decision ∧
  ∃ r, m.live r ∧ m.favors r ≠ m.favors m.actual ∧
    read (m.decideAt r) ≠ read (m.decideAt m.actual)

def route (s : Situation) (d : Bool) := (s.override d, result s d)

theorem other (a b c : Bool) : b ≠ a → c ≠ a → b = c := by
  cases a <;> cases b <;> cases c <;> decide

theorem responds_iff (m : Mechanism s R) (read : Bool → X) :
    Responds m read ↔ Follows m ∧ ∃ d, read d ≠ read s.decision := by
  constructor
  · rintro ⟨aligned, r, live, contrary, change⟩
    rw [m.anchored] at change
    rw [aligned] at contrary
    have moves : m.decideAt r ≠ s.decision := fun h => change (congrArg read h)
    exact ⟨⟨aligned, r, live, by rwa [aligned], other _ _ _ moves contrary⟩,
      m.decideAt r, change⟩
  · rintro ⟨⟨aligned, r, live, contrary, agrees⟩, d, change⟩
    refine ⟨aligned, r, live, contrary, ?_⟩
    rw [aligned] at contrary
    have moves : d ≠ s.decision := fun h => change (congrArg read h)
    rwa [agrees, m.anchored, other _ _ _ contrary moves]

-- The following two mechanisms have the same admissible reasons and actual decision.
def responsive (s : Situation) : Mechanism s Bool :=
  ⟨s.decision, fun _ => True, id, id, trivial, rfl⟩

def inert (s : Situation) : Mechanism s Bool :=
  ⟨s.decision, fun _ => True, id, fun _ => s.decision, trivial, rfl⟩

theorem reacts (s : Situation) : Follows (responsive s) :=
  ⟨rfl, !s.decision, trivial, by simp [responsive], rfl⟩

-- A final action or route changes for a contrary reason exactly when both factors are present.
-- extension: responsibility-alternatives
example (m : Mechanism s R) :
    (Responds m (result s) ↔ Follows m ∧ Alternative s) ∧
    (Responds m (route s) ↔ Follows m ∧ RouteAlternative s) :=
  ⟨responds_iff _ _, responds_iff _ _⟩

-- In the open case the very same action opportunities coexist with either mechanism.
-- extension: responsibility-alternatives
example : Responds (responsive openChoice) (result openChoice) ∧
    ¬ Responds (inert openChoice) (result openChoice) :=
  ⟨(responds_iff _ _).mpr ⟨reacts _, false, by decide⟩, fun ⟨_, _, _, _, change⟩ => change rfl⟩

-- A standby controller blocks action variation even while the reason-sensitive route changes.
-- extension: responsibility-alternatives
example : Responds (responsive standby) (route standby) ∧
    ¬ Responds (responsive standby) (result standby) :=
  ⟨(responds_iff _ _).mpr ⟨reacts _, false, by decide⟩,
    fun h => frankfurt.2 ((responds_iff _ _).mp h).2⟩

-- Granting responsibility for unblocked responsive decisions conflicts with action-based PAP.
-- extension: responsibility-alternatives
example (mechanism : ∀ s : Situation, Mechanism s R) (h : Follows (mechanism standby)) :
    Comparison.Conflict PAP (fun judge =>
      Comparison.Implies (fun s => Unblocked s ∧ Follows (mechanism s)) judge) :=
  (eligible_conflict_iff _).mpr ⟨standby, frankfurt.1, h, frankfurt.2⟩

end Reasons

end PhilLibTest.ExtensionsValue
