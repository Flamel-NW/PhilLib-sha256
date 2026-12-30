import PhilLib.Science.Adequacy

/-!
# Inference to the best explanation

The available candidates, evidence and comparative merit are inputs.
Only candidates fitting the recorded sample compete for acceptance.
-/

namespace PhilLib.Abduction

open Comparison Science.Adequacy
variable {H Q A : Type}

/-- A pool of proposed explanations with a comparative ranking.
Higher natural numbers record better explanatory merit. -/
structure Pool (H Q A : Type) where
  inquiry : Inquiry Q A
  theory : H → Theory Q A
  considered : H → Prop
  merit : H → Nat

/-- A live competitor must have been proposed and fit the observations. -/
def Live (p : Pool H Q A) (x : H) :=
  p.considered x ∧ ConfirmedData p.inquiry (p.theory x)

/-- Ties are allowed for the highest-ranked candidates. -/
def Best (p : Pool H Q A) (x : H) :=
  Live p x ∧ ∀ y, Live p y → p.merit y ≤ p.merit x

/-- A unique explanatory winner must strictly outrank every live rival. -/
def Wins (p : Pool H Q A) (x : H) :=
  Live p x ∧ ∀ y, Live p y → y ≠ x → p.merit y < p.merit x

/-- A threshold rule accepts only winners of sufficient quality. -/
def Accept (p : Pool H Q A) (k : Nat) (x : H) :=
  Wins p x ∧ k ≤ p.merit x

/-- A strict winner is a best explanation. -/
theorem wins_best (p : Pool H Q A) : Implies (Wins p) (Best p) := by
  intro x h
  refine ⟨h.1,fun y g => ?_⟩
  rcases Classical.em (y = x) with rfl | n
  · exact Nat.le_refl _
  · exact Nat.le_of_lt (h.2 _ g n)

/-- A strict winner is precisely a unique best. -/
theorem unique_iff (p : Pool H Q A) :
    Equivalent (Wins p) (fun x => Best p x ∧ ∀ y, Best p y → y = x) := by
  intro x
  constructor
  · intro h
    refine ⟨wins_best p x h,fun y g => Classical.byContradiction ?_⟩
    exact fun n => Nat.not_lt_of_ge (g.2 _ h.1) (h.2 _ g.1 n)
  · rintro ⟨b,u⟩
    refine ⟨b.1,fun y h n => Nat.lt_of_not_ge ?_⟩
    exact fun e => n (u y ⟨h,fun z g => Nat.le_trans (b.2 z g) e⟩)

/-- A previous winner survives an enlarged pool exactly when it remains
ahead of each newly available candidate. -/
theorem enlarge (p : Pool H Q A) (add : H → Prop) (x : H) (h : Wins p x) :
    Wins {p with considered := fun y => p.considered y ∨ add y} x ↔
      ∀ y, add y → ConfirmedData p.inquiry (p.theory y) → y ≠ x →
        p.merit y < p.merit x := by
  constructor
  · exact fun w y a g n => w.2 y ⟨.inr a,g⟩ n
  · intro k
    refine ⟨⟨.inl h.1.1,h.1.2⟩, ?_⟩
    rintro y ⟨a|b,g⟩ n
    · exact h.2 y ⟨a,g⟩ n
    · exact k y b g n

/-- One candidate requires a false hidden answer. The other requires the
correct answer. Both accommodate the recorded data. -/
def contest (score : Bool → Nat) : Pool Bool (Option Bool) Bool where
  inquiry := lab
  theory x m := m none = x
  considered _ := True
  merit := score

/-- Both candidates fit all observable answers. -/
theorem both_fit (score : Bool → Nat) (x : Bool) :
    Adequate lab ((contest score).theory x) := by
  refine ⟨fun q => if q.isSome then true else x, rfl, ?_⟩
  rintro (_|_) h
  · exact False.elim (h rfl)
  · rfl

/-- Given the same data, the merit ordering alone selects the winner. -/
theorem contest_iff (s : Bool → Nat) (x : Bool) :
    Wins (contest s) x ↔ s (!x) < s x := by
  have live : ∀ y, Live (contest s) y :=
    fun y => ⟨trivial,adequate_data lab _ (both_fit s y)⟩
  refine ⟨fun h => h.2 (!x) (live _) (by cases x <;> decide),
    fun h => ⟨live x, fun y _ n => ?_⟩⟩
  have e : y = !x := by cases x <;> cases y <;> first | rfl | contradiction
  exact e.symm ▸ h

/-- A relative winner may fail the absolute quality requirement. -/
theorem threshold_strict :
    Strict (fun s => Accept (contest s) 2 false) (fun s => Wins (contest s) false) :=
  ⟨fun _ h => h.1, ⟨fun x => if x then 0 else 1, (contest_iff _ _).mpr (by decide),
    fun h => (by decide : ¬ 2 ≤ 1) h.2⟩, fun x => if x then 0 else 2,
    (contest_iff _ _).mpr (by decide), Nat.le_refl 2⟩

/-- A truth-directed inference requires a bridge beyond unique victory,
even at the specified absolute threshold. -/
theorem bad_winner :
    Separates (fun p : Pool Bool (Option Bool) Bool => Accept p 2 false)
      (fun p => TrueTheory p.inquiry (p.theory false)) :=
  ⟨contest (fun x => if x then 0 else 2),
    ⟨(contest_iff _ _).mpr (by decide),Nat.le_refl 2⟩, Ne.symm Bool.false_ne_true⟩

end PhilLib.Abduction
