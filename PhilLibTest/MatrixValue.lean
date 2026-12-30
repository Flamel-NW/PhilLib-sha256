import PhilLib.Social.Preferences
import PhilLib.Ethics.Distribution
import PhilLib.Ethics.Alternatives

/-! Comparisons of orders, lottery rules, welfare judgments and attribution policies. -/
namespace PhilLibTest.MatrixValue
open PhilLib Comparison

-- panel: weak-recovery | What does the strict part of an ordering retain?
-- scope: Arbitrary binary relations on the three candidates in the majority example, read as weak comparisons. Comparability includes the diagonal.
-- limit: Equating absence of strict defeat with weak preference fills every gap. A cyclic majority can pass this recovery test.
namespace WeakRecovery
open SocialChoice Condorcet Candidate Preferences

-- position: Every pair comparable
abbrev Comparable : Preference Candidate → Prop := Complete
-- position: Recovery from the strict part
abbrev Recovery : Preference Candidate → Prop := Recovered
-- position: Transitivity
abbrev Chain : Preference Candidate → Prop := fun r => ∀ x y z, r x y → r y z → r x z
-- position: Complete transitive weak order
abbrev Ordering : Preference Candidate → Prop := fun r => Comparable r ∧ Chain r

theorem variation : Independent Comparable Chain := by
  have asym := @majority_asym Candidate _ _ _
    individual_orders.1 individual_orders.2.1 individual_orders.2.2
  obtain ⟨ab,bc,ca⟩ := cycle
  have gap : ¬ Comparable Eq := fun h => (h a b).elim (by decide) (by decide)
  have irr : ¬ Comparable social :=
    fun h => (h a a).elim (fun k => asym k k) (fun k => asym k k)
  refine ⟨⟨⟨atLeast social,?_,fun t => t a b c (asym ab) (asym bc) ca⟩,
    ⟨Eq,fun _ _ _ => Eq.trans,gap⟩⟩,
    ⟨fun _ _ => True,fun _ _ => .inl trivial,fun _ _ _ _ _ => trivial⟩,
    ⟨social,irr,not_transitive⟩⟩
  exact fun x y => (Classical.em (social y x)).symm.imp_right fun e => asym e

theorem strengthens : Strict Ordering Comparable :=
  ⟨fun _ => And.left,by
    obtain ⟨m,h,n⟩ := variation.leftOnly
    exact ⟨m,h,fun k => n k.2⟩,variation.both⟩

example : Equivalent Comparable Recovery := complete_iff
example : Independent Comparable Chain := variation
example : Independent Recovery Chain := (show Equivalent Comparable Recovery from complete_iff).eq ▸ variation
example : Strict Ordering Comparable := strengthens
example : Strict Ordering Recovery := (show Equivalent Comparable Recovery from complete_iff).eq ▸ strengthens
example : Strict Ordering Chain := by
  obtain ⟨m,h,n⟩ := variation.rightOnly
  exact ⟨fun _ => And.right,⟨m,h,fun k => n k.1⟩,variation.both⟩
end WeakRecovery

-- panel: utility-information | Which changes of utility scale can a lottery rule ignore?
-- scope: Each rule gives complete transitive weak rankings over finite lotteries for every natural utility on natural prizes. Sure comparisons follow utility.
-- limit: Ordinal invariance uses only the ranking of sure prizes. With at most two prizes even expected utility would satisfy it. The affine maps here have integral coefficients and positive slope.
namespace UtilityInformation
open Preferences Decision

-- position: Depend only on prize rankings
abbrev Rankings : Rule Nat → Prop := Ordinal
-- position: Maximize expected utility
abbrev Means : Rule Nat → Prop := Expected
-- position: Preserve positive affine changes
abbrev Affine : Rule Nat → Prop := fun r => ∀ u a b, 0 < a → r.rank (fun x => a * u x + b) = r.rank u

theorem byOrder : Implies Rankings Affine := by
  intro r h u a b ha
  apply h
  funext x y
  change (a * u y + b < a * u x + b) = (u y < u x)
  exact propext (Nat.add_lt_add_iff_right.trans (Nat.mul_lt_mul_left ha))

theorem byMean : Implies Means Affine := by
  intro r h u a b ha
  rw [show r.rank = EU from h]
  funext p q
  exact propext (affine_iff u ha b (p,q))

example : Conflict Rankings Means := ordinal_conflict
example : Strict Rankings Affine := by
  obtain ⟨r,h,n⟩ := ordinal_conflict.incomparable.rightOnly
  exact ⟨byOrder,⟨r,byMean r h,n⟩,ordinal_conflict.left⟩
example : Strict Means Affine := by
  obtain ⟨r,h,n⟩ := ordinal_conflict.incomparable.leftOnly
  exact ⟨byMean,⟨r,byOrder r h,n⟩,ordinal_conflict.right⟩
end UtilityInformation

-- panel: distributive-improvement | Which two-person changes count as improvements?
-- scope: Ordered pairs of allocations on a common interpersonal scale of nonnegative integers. Persons keep their coordinate identities.
-- limit: Independence concerns strict verdicts about a given change. Holding total welfare fixed makes maximin and leximin coincide here.
namespace DistributiveImprovement
open Distribution

-- position: Pareto improvement
abbrev Gain : Pair → Prop := prefers Pareto
-- position: Greater total welfare
abbrev Aggregate : Pair → Prop := prefers Total
-- position: Higher minimum welfare
abbrev Floor : Pair → Prop := prefers Maximin
-- position: Leximin improvement
abbrev Lexical : Pair → Prop := prefers Leximin

example : Strict Gain Aggregate := pareto_total
example : Strict Gain Lexical := pareto_leximin
example : Strict Floor Lexical := maximin_leximin
example : Independent Gain Floor := pareto_maximin_independent
example : Independent Aggregate Floor := by
  refine ⟨⟨⟨((1,10),(4,4)),?_,?_⟩,⟨((4,4),(1,10)),?_,?_⟩⟩,
    ⟨((2,2),(1,1)),?_,?_⟩,⟨((1,1),(2,2)),?_,?_⟩⟩ <;>
    simp only [Aggregate,Floor,prefers,Total,Maximin,sum,worst] <;> decide
example : Independent Aggregate Lexical := by
  refine ⟨⟨⟨((1,10),(4,4)),?_,?_⟩,⟨((4,4),(1,10)),?_,?_⟩⟩,
    ⟨((2,2),(1,1)),?_,?_⟩,⟨((1,1),(2,2)),?_,?_⟩⟩ <;>
    simp only [Aggregate,Lexical,prefers,Total,Leximin,Maximin,sum,worst,best] <;> decide
end DistributiveImprovement

-- panel: responsibility-alternatives | Does responsibility require an alternative action or a different route?
-- scope: Attribution rules on binary decisions. Vary the decision at a fixed intervention policy. A route records the intervention and the final action.
-- limit: Transfer includes a positive judgment in the open case. Counting a different route as a morally relevant alternative is a substantive choice.
namespace ResponsibilityAlternatives
open Agency

-- position: Require another final action
abbrev Action : Attribution → Prop := PAP
-- position: Require another route
abbrev Route : Attribution → Prop := fun r => Implies r RouteAlternative
-- position: Actual nonintervention suffices
abbrev Actual : Attribution → Prop := ActualSuffices
-- position: Transfer a positive judgment to standby
abbrev Transfer : Attribution → Prop := fun r => r openChoice ∧ SameResponsibility r

def fixed : Situation := ⟨true,fun _ => some true⟩

theorem intervenes : ¬ Unblocked fixed := by simp [Unblocked,fixed]

theorem noRoute : ¬ RouteAlternative fixed := fun ⟨_,n⟩ => n rfl

theorem actorRoute : Route Alternative := by
  rintro s ⟨d,ne⟩
  exact ⟨d,fun h => ne (congrArg Prod.snd h)⟩

theorem pass : Implies Actual Transfer :=
  fun _ h => ⟨h openChoice rfl,iff_of_true (h openChoice rfl) (h standby frankfurt.1)⟩

example : Strict Action Route := by
  obtain ⟨r,o,e,k⟩ := routes_compatible
  exact ⟨fun _ h s h' => actorRoute s (h s h'),
    ⟨r,k,fun h => frankfurt.2 (h standby (e.mp o))⟩,pap_conflict.left⟩
example : Conflict Action Actual := pap_conflict
example : Conflict Action Transfer := by
  refine ⟨pap_conflict.left,standby_trilemma.qr,?_⟩
  exact fun ⟨r,h,o,e⟩ => standby_trilemma.impossible r h o e
example : Strict Actual Transfer := by
  refine ⟨pass,⟨fun s => s.decision,⟨rfl,Iff.rfl⟩,?_⟩,pap_conflict.right⟩
  exact fun h => Bool.false_ne_true (h ⟨false,fun _ => none⟩ rfl)
example : Independent Route Transfer := by
  obtain ⟨r,o,e,k⟩ := routes_compatible
  exact ⟨⟨⟨Alternative,actorRoute,fun h => frankfurt.2 (h.2.mp h.1)⟩,
    ⟨fun _ => True,⟨trivial,Iff.rfl⟩,fun h => noRoute (h fixed trivial)⟩⟩,
    ⟨r,k,o,e⟩,⟨fun s => ¬ Unblocked s,fun h => noRoute (h fixed intervenes),
      fun h => h.1 rfl⟩⟩
example : Independent Route Actual := by
  have clean : Route Unblocked := by
    rintro ⟨d,f⟩ (h : f d = none)
    refine ⟨!d,?_⟩
    simp only [result,h]
    cases d <;> cases e : f (!_) <;> simp_all
  exact ⟨⟨⟨Alternative,actorRoute,fun h => frankfurt.2 (h standby frankfurt.1)⟩,
    ⟨fun _ => True,fun _ _ => trivial,fun h => noRoute (h fixed trivial)⟩⟩,
    ⟨Unblocked,clean,fun _ => id⟩,⟨fun s => ¬ Unblocked s,fun h => noRoute (h fixed intervenes),
      fun h => h openChoice rfl rfl⟩⟩
end ResponsibilityAlternatives

end PhilLibTest.MatrixValue
