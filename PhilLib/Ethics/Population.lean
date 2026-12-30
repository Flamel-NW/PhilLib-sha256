import PhilLib.Logic.Comparison
import PhilLib.Ethics.Distribution

/-!
# Population rankings

Each nonempty population is summarized by its size and total nonnegative,
integer-valued welfare. The rules are anonymous and ignore the internal
distribution. Cross multiplication preserves exact average comparisons, and
moving the critical-level penalties to opposite sides avoids truncated subtraction.
-/

namespace PhilLib.Population

open Comparison

/-- A nonempty population summarized by its size and total nonnegative welfare. -/
structure Population where
  size : Nat
  welfare : Nat
  positive : 0 < size

/-- An ordered pair of populations for comparing welfare criteria. -/
abbrev Pair := Population × Population
/-- Ordered comparisons between populations of equal size. -/
abbrev Fixed := {p : Pair // p.1.size = p.2.size}
/-- Ordered comparisons where the first population is larger. -/
abbrev Larger := {p : Pair // p.2.size < p.1.size}

/-- Compare populations by aggregate welfare alone. -/
def Total (x y : Population) := y.welfare < x.welfare

/-- Compare mean welfare by multiplying by the two positive population sizes. -/
def Average (x y : Population) :=
  y.welfare * x.size < x.welfare * y.size

/-- Compare total welfare after charging a fixed cost per person. -/
def Critical (c : Nat) (x y : Population) :=
  y.welfare + c * x.size < x.welfare + c * y.size

/-- With equal population sizes, comparing means and comparing sums agree. -/
theorem fixed_average :
    Equivalent (fun p : Fixed => Average p.val.1 p.val.2)
      (fun p => Total p.val.1 p.val.2) := by
  intro p
  simp only [Average, Total, p.property]
  exact Nat.mul_lt_mul_right p.val.2.positive

/-- For fixed size, the choice of a common critical level has no effect on rankings. -/
theorem fixed_critical (c : Nat) :
    Equivalent (fun p : Fixed => Critical c p.val.1 p.val.2)
      (fun p => Total p.val.1 p.val.2) := by
  intro p
  simp only [Critical, Total, p.property]
  omega

/-- A zero critical level recovers total utilitarianism even when population sizes differ. -/
theorem zero_critical :
    Equivalent (fun p : Pair => Critical 0 p.1 p.2) (fun p => Total p.1 p.2) := by
  intro p
  simp [Critical, Total]

/-- Append one life without changing any existing welfare. -/
def extend (p : Population) (w : Nat) : Population :=
  ⟨p.size + 1, p.welfare + w, Nat.succ_pos _⟩

/-- Total welfare rises exactly for additions above zero. -/
theorem total_addition (p : Population) (w : Nat) : Total (extend p w) p ↔ 0 < w := by
  simp [Total, extend]

/-- An addition raises average welfare exactly when it exceeds the prior mean. -/
theorem average_addition (p : Population) (w : Nat) :
    Average (extend p w) p ↔ p.welfare < w * p.size := by
  simp only [Average, extend, Nat.mul_succ, Nat.add_mul]
  omega

/-- Adding a life below the prior mean strictly lowers the average. -/
theorem average_decline (p : Population) (w : Nat) :
    Average p (extend p w) ↔ w * p.size < p.welfare := by
  simp only [Average, extend, Nat.mul_succ, Nat.add_mul]
  omega

/-- Under the critical-level rule the threshold is constant across populations. -/
theorem critical_addition (p : Population) (w c : Nat) :
    Critical c (extend p w) p ↔ c < w := by
  simp only [Critical, extend, Nat.mul_succ]
  omega

/-- A positive life can lower critical-level value if its welfare falls below the threshold. -/
theorem critical_decline (p : Population) (w c : Nat) :
    Critical c p (extend p w) ↔ w < c := by
  simp only [Critical, extend, Nat.mul_succ]
  omega

/-- A positive critical level strictly strengthens the total-welfare test
when the proposed population is larger. An addition at the threshold separates them. -/
theorem larger_critical_total (c : Nat) (hc : 0 < c) :
    Strict (fun p : Larger => Critical c p.val.1 p.val.2)
      (fun p => Total p.val.1 p.val.2) := by
  let p : Population := ⟨1, 1, by decide⟩
  refine ⟨?_, ⟨⟨(extend p c, p), Nat.lt_succ_self _⟩, (total_addition p c).mpr hc, ?_⟩,
    ⟨⟨(extend p (c+1), p), Nat.lt_succ_self _⟩, (critical_addition p _ c).mpr (Nat.lt_succ_self c)⟩⟩
  · intro z h
    have hsize := (Nat.mul_lt_mul_left hc).mpr z.property
    unfold Critical at h
    unfold Total
    omega
  · exact fun h => (Nat.lt_irrefl _) ((critical_addition p c c).mp h)

/-- Mere addition at a positive welfare level below the existing mean
gives opposite strict verdicts under total and average utilitarianism. -/
theorem mere_addition_reversal : Reversal Total Average := by
  let p : Population := ⟨1, 10, by decide⟩
  exact ⟨extend p 1, p, (total_addition p 1).mpr (by decide),
    (average_decline p 1).mpr (by change 1 * 1 < 10; decide)⟩

/-- If at least one positive level lies below the critical level, adding such a
life reverses the comparison between total and critical-level value. -/
theorem critical_total_reversal {c : Nat} (hc : 1 < c) : Reversal Total (Critical c) := by
  let p : Population := ⟨1, c, by decide⟩
  exact ⟨extend p 1, p, (total_addition p 1).mpr (by decide), (critical_decline p 1 c).mpr hc⟩

/-- An addition above the critical level can still fall below an existing mean. -/
theorem critical_average_reversal (c : Nat) : Reversal (Critical c) Average := by
  let p : Population := ⟨1, c+2, by decide⟩
  refine ⟨extend p (c+1), p, (critical_addition p _ c).mpr (Nat.lt_succ_self c),
    (average_decline p _).mpr ?_⟩
  simp [p]

/-- A population of the specified positive size with equal individual welfare. -/
def uniform (n w : Nat) (hn : 0 < n) : Population := ⟨n, w * n, hn⟩

/-- On uniform populations, average welfare ignores the number of lives. -/
theorem average_uniform (n m w v : Nat) (hn : 0 < n) (hm : 0 < m) :
    Average (uniform n w hn) (uniform m v hm) ↔ v < w := by
  simp only [Average, uniform]
  rw [Nat.mul_assoc, Nat.mul_assoc, Nat.mul_comm m n]
  exact Nat.mul_lt_mul_right (Nat.mul_pos hn hm)

/-- A discrete uniform version of the Repugnant Conclusion. However large the initial
population, enough lives at the lowest positive level win by total and lose by average. -/
theorem uniform_reversal (n high : Nat) (hn : 0 < n) (hh : 1 < high) :
    ∃ m, ∃ hm : n < m,
      Total (uniform m 1 (Nat.lt_trans hn hm)) (uniform n high hn) ∧
      Average (uniform n high hn) (uniform m 1 (Nat.lt_trans hn hm)) := by
  have h : n < high * n + 1 := Nat.lt_succ_of_le (Nat.le_mul_of_pos_left n (by omega))
  refine ⟨_, h, ?_, (average_uniform _ _ _ _ _ _).mpr hh⟩
  simp [Total, uniform]

/-- Forgetting identities gives an exact population summary for total welfare. -/
def ofTwo (x : Distribution.Allocation) : Population := ⟨2, Distribution.sum x, by decide⟩

/-- A two-person average and the distribution module's total ranking coincide. -/
theorem two_average :
    Equivalent (fun p : Distribution.Pair => Average (ofTwo p.1) (ofTwo p.2))
      (Distribution.prefers Distribution.Total) :=
  fun p => fixed_average ⟨(ofTwo p.1, ofTwo p.2), rfl⟩

/-- At any constant critical level, the same two-person conflict with leximin persists. -/
theorem critical_leximin_reversal (c : Nat) :
    Reversal Distribution.Leximin (fun x y => Critical c (ofTwo x) (ofTwo y)) := by
  obtain ⟨x, y, h, ht⟩ := Distribution.leximin_total_reversal
  exact ⟨x, y, h, (fixed_critical c ⟨(ofTwo y, ofTwo x), rfl⟩).mpr ht⟩

/-- Allowing arbitrary population pairs, even a unit critical charge can reverse total welfare. The exact condition is positivity. -/
theorem critical_total_reversal_iff (c : Nat) : Reversal Total (Critical c) ↔ 0 < c := by
  constructor
  · rintro ⟨x,y,h,k⟩
    cases c with
    | zero => exact False.elim (Nat.lt_asymm h ((zero_critical (y,x)).mp k))
    | succ n => exact Nat.succ_pos n
  · intro hc
    refine ⟨⟨3,1,by decide⟩,⟨1,0,by decide⟩,Nat.zero_lt_one,?_⟩
    change 1 + c * 1 < 0 + c * 3
    omega

/-- Among larger populations, strict implication from the critical comparison to the total comparison holds precisely for a positive charge. -/
theorem larger_critical_total_iff (c : Nat) :
    Strict (fun p : Larger => Critical c p.val.1 p.val.2)
      (fun p => Total p.val.1 p.val.2) ↔ 0 < c := by
  refine ⟨?_,larger_critical_total c⟩
  intro s
  obtain ⟨p,h,deny⟩ := s.converseFails
  cases c with
  | zero => exact False.elim (deny ((zero_critical p.val).mpr h))
  | succ n => exact Nat.succ_pos n

end PhilLib.Population
