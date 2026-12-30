import PhilLib.Ethics.Distribution

/-!
# Priority and currencies of equality

Two representative positions receive primary goods measured on a common
integer scale. The first two constraints are measured only as pass or fail.
-/

namespace PhilLib.Fairness
open Comparison Distribution

/-- A possible basic structure with two priority tests and an index of primary goods. -/
structure Scheme where
  liberty : Prop
  opportunity : Prop
  goods : Allocation

/-- Both prior requirements hold. -/
def Eligible (x : Scheme) := x.liberty ∧ x.opportunity

/-- A priority ordering, with the floor consulted only after prior tests pass. -/
def Beats (x y : Scheme) :=
  (x.liberty ∧ ¬ y.liberty) ∨
  (Eligible x ∧ y.liberty ∧ ¬ y.opportunity) ∨
  (Eligible x ∧ Eligible y ∧ Maximin x.goods y.goods)

/-- A compliant alternative defeats another exactly for failure of either
gate or inferior prospects for the least advantaged. -/
theorem eligible_iff {x : Scheme} (h : Eligible x) :
    Equivalent (Beats x) (fun y => ¬ Eligible y ∨ Maximin x.goods y.goods) := by
  intro y
  unfold Beats Eligible at *
  grind

/-- An increase in the minimum cannot compensate for giving up liberty. -/
theorem blocked_strict :
    Strict (fun p : Scheme × Scheme => Eligible p.1 ∧ ¬ p.2.liberty)
      (fun p => Beats p.1 p.2) := by
  let a : Scheme := ⟨True,True,(1,1)⟩
  let b : Scheme := ⟨True,False,(2,2)⟩
  let c : Scheme := ⟨False,True,(3,3)⟩
  have e : Eligible a := ⟨trivial,trivial⟩
  exact ⟨fun _ k => .inl ⟨k.1.1,k.2⟩,
    ⟨(a,b), .inr (.inl ⟨e,trivial,id⟩), fun k => k.2 trivial⟩, (a,c), e, id⟩

/-- Unbeaten among feasible schemes. -/
def Chosen (menu : Scheme → Prop) (x : Scheme) :=
  menu x ∧ ∀ y, menu y → ¬ Beats y x

/-- If both gates are jointly feasible, exactly the eligible schemes with
a maximal floor survive comparison. -/
theorem feasible_iff {menu : Scheme → Prop} (h : ∃ y, menu y ∧ Eligible y) :
    Equivalent (Chosen menu) (fun x => menu x ∧ Eligible x ∧
      ∀ y, menu y → Eligible y → worst y.goods ≤ worst x.goods) := by
  obtain ⟨z,m,e⟩ := h
  intro x
  -- The score represents defeats only after both priority tests pass.
  have best (hx : Eligible x) :=
    SocialChoice.Preference.undefeated_on_iff Beats (fun y => worst y.goods)
      (fun y => menu y ∧ Eligible y) x
      (fun y hy => (eligible_iff hy.2 x).trans (or_iff_right (not_not_intro hx)))
  constructor
  · rintro ⟨a,b⟩
    have c : Eligible x := Classical.byContradiction fun n =>
      b z m ((eligible_iff e x).mpr (.inl n))
    exact ⟨a,c,fun y d f => (best c).mp (fun i hi => b i hi.1) y ⟨d,f⟩⟩
  · rintro ⟨a,c,g⟩
    refine ⟨a,fun y d b => ?_⟩
    have pass : Eligible y := b.elim (fun u => (u.2 c.1).elim) (fun u => u.elim And.left And.left)
    exact (best c).mpr (fun i hi => g i hi.1 hi.2) y ⟨d,pass⟩ b

/-- Full compliance permits a reversal against total primary goods. -/
theorem total_reversal : Reversal Beats (fun x y => Total x.goods y.goods) := by
  refine ⟨⟨True,True,(2,2)⟩,⟨True,True,(1,5)⟩,
    .inr (.inr ⟨⟨trivial,trivial⟩,⟨trivial,trivial⟩,?_⟩),?_⟩ <;>
    simp [Maximin, worst, Total, sum]

/-- A baseline with equal primary goods. -/
def baseline : Scheme := ⟨True,True,(1,1)⟩

/-- A feasible scheme improving the goods of each position. -/
def improved : Scheme := ⟨True,True,(2,3)⟩

/-- If one feasible unequal allocation raises both prospects, equality and
choosing the better floor can conflict even with both priority tests met. -/
theorem equality_conflict :
    Conflict (Chosen (fun x => x = baseline ∨ x = improved))
      (fun x => (x = baseline ∨ x = improved) ∧ x.goods.1 = x.goods.2) := by
  let a := baseline
  let b := improved
  refine ⟨⟨b,.inr rfl,?_⟩,⟨a,.inl rfl,rfl⟩,?_⟩
  · rintro y (rfl | rfl) <;> simp [b,baseline,improved,Beats,Eligible,Maximin,worst]
  · rintro ⟨x,c,(rfl | rfl),h⟩
    · exact c.2 b (.inr rfl) (by simp [b,baseline,improved,Beats,Eligible,Maximin,worst])
    · exact (by decide : (2:Nat) ≠ 3) h

/-- A conversion schedule assigns welfare to each amount for each of two people. -/
abbrev Conversion := (Nat → Nat) × (Nat → Nat)

/-- The two welfare levels agree after conversion. -/
def Same (c : Conversion) (p : Allocation) := c.1 p.1 = c.2 p.2

/-- Agreement with resource equality requires identical conversion functions
with no saturation or other collisions. -/
theorem currency_iff : Equivalent
    (fun c => Equivalent (Same c) (fun p => p.1 = p.2))
    (fun c => c.1 = c.2 ∧ ∀ x y, c.1 x = c.1 y → x = y) := by
  intro c
  constructor
  · intro h
    have e : c.1 = c.2 := funext fun x => (h (x,x)).mpr rfl
    exact ⟨e,fun x y g => (h (x,y)).mp (g.trans (congrFun e y))⟩
  · rintro ⟨e,h⟩ p
    unfold Same
    rw [← e]
    exact ⟨h _ _, congrArg c.1⟩

/-- Different positive conversion rates give all four patterns of agreement. -/
theorem currencies_independent :
    Independent (Same (fun x => 2*x, id)) (fun p => p.1 = p.2) := by
  refine ⟨⟨⟨(1,2),?_,?_⟩, ⟨(1,1),?_,?_⟩⟩, ⟨(0,0),?_,?_⟩, (1,3),?_,?_⟩ <;> simp [Same]

/-- Matching conversions ensure that equal resources yield equal welfare.
They can also yield equality at distinct resource levels. -/
theorem conversion_strict :
    Strict (fun c => Equivalent (Same c) (fun p => p.1 = p.2))
      (fun c => c.1 = c.2) := by
  refine ⟨fun c h => ((currency_iff c).mp h).1,
    ⟨(fun _ => 0, fun _ => 0),rfl,fun h => Nat.zero_ne_one ((h (0,1)).mp rfl)⟩,
    (id,id),fun _ => Iff.rfl⟩

end PhilLib.Fairness
