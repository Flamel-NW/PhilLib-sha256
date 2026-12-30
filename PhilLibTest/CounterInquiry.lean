import PhilLib.Foundations.WitnessTransfer
import PhilLib.Epistemology.Agreement
import PhilLib.Epistemology.DutchBook
import PhilLib.Epistemology.Jeffrey
import PhilLib.Religion.Ontological
import PhilLib.Science.Abduction
import PhilLib.Science.Explanation
import PhilLib.Science.Mediation
import PhilLib.Science.StructuralAdequacy
import PhilLib.Science.NicodDirect
import PhilLib.Decision.Ambiguity
import PhilLib.Decision.ConditionalChoice
import PhilLib.Decision.Subjective
import PhilLib.Social.Range
import PhilLib.PhilosophyOfMathematics.Access
import PhilLib.PhilosophyOfMathematics.Calculus
import PhilLib.PhilosophyOfMathematics.Positions
import PhilLib.PhilosophyOfMathematics.Predecessor
import PhilLib.Language.ProjectionOrders

/-! Model changes for the science, decision and mathematical examples. -/
namespace PhilLibTest.CounterInquiry
open PhilLib Comparison

section
open Agreement Original Original.World

-- One mutual step holds, but another step reaches the state that breaks the report.
-- argument: agreement
example : Mutual first second reports alpha ∧
    ¬ Mutual first second (Mutual first second reports) alpha :=
  ⟨four_state.1,fun h =>
    four_state.2.2.2.2 ((h.2 gamma four_state.2.2.1).1 delta four_state.2.2.2.1)⟩

-- Keeping both verdicts requires no map identifying the two state spaces or report values.
-- argument: agreement
example :
    Separates (Mutual first second reports) (Common first second reports) ∧
    Separates (Mutual Example.alice Example.bob Example.reports)
      (Common Example.alice Example.bob Example.reports) :=
  ⟨⟨_,four_state.1,not_common⟩,_,Example.mutual_disagreement.1,
    fun h => Example.mutual_disagreement.2
      (agreement Example.prior Example.alice Example.bob Example.target Example.high Example.low h)⟩
end

-- Local stability suffices for the incompatibility without any seriality requirement.
-- argument: ontological
example {W : Type} {r : Relation W} (eu : Frame.Euclidean r) (p : Intension W) (w : W)
    (s : Ontological.StableAt r p w) (yes : Diamond r p w) :
    ¬ Diamond r (fun v => ¬ p v) w := by
  rintro ⟨v,e,n⟩
  exact n (Ontological.forward_necessary eu s yes v e)

section
open Science

-- Every coarsening of the observed table retains the direct versus common-cause obstruction.
-- argument: confounding
example {A : Type} (summarize : (Bool → Bool × Bool) → A) :
    ¬ Determines (summarize ∘ observe) (intervene true : Model Bool Bool Bool → _) :=
  transfer_failure id (Determines.post _ summarize) (Determines.refl _) not_identified

-- The same observational pair defeats recovery of the direction of the pole explanation.
-- argument: pole-orientation
example : ¬ Determines (observe ∘ Explanation.manipulation)
    (fun f => Explanation.DirectedDN (Explanation.pole f True)) := by
  apply Determines.refute (x := true) (y := false) Explanation.records
  intro e
  have h : Explanation.DirectedDN (Explanation.pole true True) :=
    ⟨(Explanation.pole_iff _ _).mpr trivial,rfl⟩
  rw [e] at h
  exact Bool.false_ne_true h.2

-- The uncovered cell is fatal for Boolean outcomes but harmless for a singleton response.
-- argument: stratified-response
example : ¬ Graph.Identifies (id : Bool → Bool) true id Bool ∧
    Graph.Identifies (id : Bool → Bool) true id Unit := by
  refine ⟨fun h => ?_,fun _ _ _ => Subsingleton.elim ..⟩
  obtain ⟨_,e,t⟩ := (Graph.overlap_iff id true id).mp h false
  exact Bool.false_ne_true (e.symm.trans t)

-- Coarsening the strata restores the support test but restricts responses to the coarser groups.
-- argument: stratified-response
example : Graph.Identifies (fun _ : Bool => ()) true id Bool ∧
    ¬ Graph.Identifies (id : Bool → Bool) true id Bool := by
  refine ⟨(Graph.overlap_iff _ _ _).mpr (fun _ => ⟨true,rfl,rfl⟩),fun h => ?_⟩
  obtain ⟨_,e,t⟩ := (Graph.overlap_iff id true id).mp h false
  exact Bool.false_ne_true (e.symm.trans t)

-- The same reduced equation can transmit all of a change directly or via the mediator.
-- argument: mediated-response
example : ¬ Determines (Mediation.reduced (U := Unit) (X := Bool) (Z := Bool) (Y := Bool))
    Mediation.Natural := by
  let m : Mediation.System Unit Bool Bool Bool := ⟨fun _ => false,fun _ x => x,fun _ x _ => x⟩
  let n : Mediation.System Unit Bool Bool Bool := ⟨fun _ => false,fun _ x => x,fun _ _ z => z⟩
  refine Determines.refute (x := m) (y := n) rfl fun e => ?_
  have h : Mediation.Natural m := ⟨(),false,true,Bool.false_ne_true⟩
  rw [e] at h
  obtain ⟨_,_,_,ne⟩ := h
  exact ne rfl

open Adequacy
-- Promoting every question to observable removes the false-but-adequate witness.
-- argument: hidden-question
example (i : Inquiry (Option Bool) Bool) :
    ¬ Separates (Adequate {i with observable := fun _ => True, access := fun _ _ => trivial})
      (TrueTheory {i with observable := fun _ => True, access := fun _ _ => trivial}) := by
  rintro ⟨t,a,n⟩
  exact n ((recovery_iff _).mpr (fun _ => trivial) t a)

-- No finite merit floor alone excludes the false candidate in the hidden-answer contest.
-- argument: abductive-choice
example (k : Nat) :
    ∃ s, Abduction.Accept (Abduction.contest s) k false ∧
      Adequate lab ((Abduction.contest s).theory false) ∧
      ¬ TrueTheory lab ((Abduction.contest s).theory false) := by
  let s := fun x : Bool => if x then 0 else k+1
  exact ⟨s,⟨(Abduction.contest_iff _ _).mpr (Nat.succ_pos k),Nat.le_succ k⟩,
    Abduction.both_fit _ _,Ne.symm Bool.false_ne_true⟩

-- Relabeling cannot rescue the reversed singleton if its theory is closed under the renamings.
-- argument: observable-network
example : ¬ StructureFit.Closed StructureFit.network StructureFit.reversed :=
  fun h => StructureFit.reversed_fails
    (((StructureFit.closed_iff _ _ _).mp ⟨h,StructureFit.observable _ _ StructureFit.reversed_fit⟩).2)
end

-- Observing only the failed prediction does not determine which part failed.
-- argument: failed-package
example : ¬ Determines (Falsification.Failed ∘ Falsification.conjunction)
    (Falsification.Refuted ∘ Falsification.conjunction) := by
  refine Determines.refute (x := (true,false)) (y := (false,true))
    (propext ⟨fun _ h => Bool.false_ne_true h.1,fun _ h => Bool.false_ne_true h.2⟩) ?_
  intro e
  have h : Falsification.Refuted (Falsification.conjunction (false,true)) := Bool.false_ne_true
  exact (Eq.mpr e h) rfl

section
open Ravens

-- A black nonraven can defeat full invariance even when contraposition alone has no such witness.
-- argument: ravens
example : ∃ h : Law Unit,
    ¬ Trilemma Positive ContrapositiveInvariant (Irrelevant h) ∧
    ¬ Compatible (fun r => Positive r ∧ Invariant r) (Irrelevant h) := by
  let h : Law Unit := ⟨fun _ => False,fun _ => True⟩
  refine ⟨h,fun t => ?_,?_⟩
  · obtain ⟨_,_,no⟩ := (contraposition_trilemma_iff h).mp t
    exact no trivial
  · rintro ⟨r,⟨p,i⟩,n⟩
    exact n () id (support_of_satisfaction p i h () (fun _ => trivial))

-- Only the return of the white-shoe judgment is needed to contradict direct irrelevance.
-- argument: transferred-shoe
example (r s : Rule Observation) (p : Positive r) (e : Nicod.Extends r s)
    (i : ContrapositiveInvariant s) (n : Irrelevant ravensBlack r) :
    ¬ (s ravensBlack .whiteShoe → r ravensBlack .whiteShoe) := by
  intro back
  exact n _ (by simp [ravensBlack]) (back (support_of_neither
    (fun h x a b => e h x (p h x a b)) i _ _ (by simp [ravensBlack]) (by simp [ravensBlack])))
end

section
open Credence
-- A coherent prior with a zero-price atom remains vulnerable to weak loss after sharp updating.
-- argument: dutch
example {W : Type} [DecidableEq W] [Nonempty W] (Ω : Space W) (b c : Book W) (e : Event W)
    (x : W) (h : Coherent b) (z : weights b x = 0) (u : Update b e c) :
    NoBook c ∧ ¬ NoWeakBook c :=
  ⟨(dutch_iff Ω _).mp (coherent_update h u),fun n =>
    Nat.ne_of_gt (((weak_iff Ω c).mp n).2 x) (preserve_zero (f := atom x) h u z)⟩

-- If the evidence cell is a null event then the update relation has no posterior at all.
-- argument: updating
example {W : Type} (b : Book W) (e : Event W) (z : b.quote e = 0) :
    ¬ ∃ c, Update b e c := fun ⟨_,u⟩ => Nat.ne_of_gt u.1 z

-- On the shared positive domain the soft-update counterexample is exactly a failure of certainty.
-- argument: uncertain-answer
example {W : Type} {b c : Book W} {e : Event W}
    (h : Coherent b) (k : Coherent c) (p : 0 < b.quote e) (q : 0 < b.quote (outside e))
    (mix : Mixture b e c) : Update b e c ↔ Certain e c :=
  ⟨fun u => update_certain u,fun yes => (sharp_iff b e p ⟨c,k⟩).mpr
    ⟨(mixture_iff b e h p q ⟨c,k⟩).mpr mix,yes⟩⟩
end

section
open FregeStep Abstraction
-- Any representative with an unused point prevents the stopping phenomenon.
-- argument: singleton-domain
example {D : Type} (f : D → Prop) (a : D) (free : ¬ f a) :
    (∃ n, Before (number f) n) ∧ ¬ ∃ n, Before (number (fun _ : Unit => True)) n :=
  ⟨(room_iff _).mpr ⟨f,a,rfl,free⟩,saturated⟩
end

-- Every separating pair of numeral positions survives a change of presentation.
-- argument: arithmetic-transport
example {A B : Type} (s : Positions.Presentation A) (t : Positions.Presentation B)
    (P Q : A → Prop) (bad : Separates P Q) :
    Separates (P ∘ Positions.transport t s) (Q ∘ Positions.transport t s) :=
  bad.pullback fun a => ⟨_,Positions.inverse s t a⟩

section
open FormalGame
-- Copying both signs can be consistent as a game yet have no model under the same valuation clauses.
-- argument: signed-tokens
example {A : Type} (a : A) :
    ∃ Γ, Consistent (fun Γ => Γ) (Token.bot (A := A)) Γ ∧ ¬ Semantics.Satisfiable reads Γ := by
  obtain ⟨Γ,c,n⟩ := (rules_strict a).converseFails
  exact ⟨Γ,c,fun h => n ((play_iff Γ).mpr h)⟩
end

-- Only the known object's isolation and causal requirement are used in the clash.
-- argument: abstract-access
example {D : Type} (m : MathAccess.Model D) (x : D) (a : m.abstract x)
    (k : m.knows x) : ¬ (m.knows x → m.contact x) := fun c => m.isolated x a (c k)

section
open Decision
-- A positive affine change of the squared scale preserves the original reversal.
-- argument: squaring
example (a b : Nat) (p : 0 < a) :
    Reversal (fun x y => EU id x y ∧ ¬ EU id y x)
      (fun x y => EU (fun n => a * (n*n) + b) x y ∧ ¬ EU (fun n => a * (n*n) + b) y x) := by
  obtain ⟨x,y,h,t,n⟩ := square_reversal
  exact ⟨x,y,h,(affine_iff _ p b (y,x)).mpr t,fun q => n ((affine_iff _ p b (x,y)).mp q)⟩

-- Two successful representations of a fixed score table have the same weights.
-- argument: benchmark
example {W X : Type} {Ω : Credence.Space W} {zero unit : X} {u : Scale zero unit}
    {m : Scores Ω zero unit} {b c : W → Nat}
    (h : Represents u m b) (k : Represents u m c) : b = c :=
  (unique_weights h).trans (unique_weights k).symm

open Urn
-- Two adjacent departures from a balanced urn suffice, while a one-sided family fails.
-- argument: ellsberg
example :
    let narrow : Counts := ⟨fun b => b = 29 ∨ b = 31,29,31,.inl rfl,rfl⟩
    let low : Counts := ⟨fun b => b ≤ 30,30,30,Nat.le_refl _,rfl⟩
    Ellsberg (maxmin (family narrow)) ∧ ¬ Ellsberg (maxmin (family low)) := by
  intro narrow low
  refine ⟨(pattern_iff _).mpr ⟨⟨29,.inl rfl,by decide⟩,31,.inr rfl,by decide,by decide⟩,?_⟩
  intro h
  obtain ⟨_,le,gt,_⟩ := ((pattern_iff _).mp h).2
  exact Nat.not_lt_of_ge le gt

-- Failure of sure-thing cancellation uses only asymmetry at the two yellow-inclusive bets.
-- argument: ellsberg
example (r : Ranking Color) (e : Ellsberg r)
    (a : r (ticket .black 1) (ticket .red 1) → ¬ r (ticket .red 1) (ticket .black 1)) :
    ¬ SureThing r := fun h => a e.2 ((h (· != Color.yellow) (bet .red) (bet .black)
      (fun _ => 0) (fun _ => 1)).mp e.1)
end

section
open SocialChoice
-- A single disagreement with each projection rules out the full Arrow package.
-- argument: arrowsplit
example {A V : Type} (d : Agenda A) (r : Roll V) (f : Welfare V A)
    (h : ∀ i, ∃ p x y, f p x y ∧ ¬ (p i).above x y) : ¬ ArrowRule f := by
  intro k
  obtain ⟨i,t⟩ := (arrow d r f).mp k
  obtain ⟨p,x,y,a,n⟩ := h i
  exact n ((t p x y).mp a)

-- At three attainable outcomes every strategy-proof rule must select the top on its range.
-- argument: promotion-vote
example {A V : Type} (s : A → Prop) (d : Agenda {x // s x}) (b : Ballot A)
    (r : Roll V) (f : Choice V A) (h : RangeIs s f) (n : ¬ RangeTop s f) :
    ¬ StrategyProof f := fun p => n (((range_iff s d b r f).mp ⟨h,p⟩).2)

-- A binary agenda cannot supply the third option needed by the promotion argument.
-- argument: veto
example : ¬ Nonempty (Agenda Bool) := by
  rintro ⟨d⟩
  obtain ⟨_,a,b,c,ab,bc,ac⟩ := d
  cases a <;> cases b <;> cases c <;> contradiction
end

section
open Newcomb ConditionalChoice
-- A policy invariant on every intervention has the sealed payoff at every background.
-- argument: unbalanced-newcomb
example (s : Stakes) (m : Mechanism)
    (h : ∀ a b x, m.content a b x = m.content a b a) (a : Act) (b : Bool) (x : Act) :
    value s m a b x = value s sealed a b x := by
  unfold value
  rw [h a b x,m.consistent]
  rfl
end

section
open Language.ProjectionOrders
-- Every singleton restriction of the nonuniform context admits one order.
-- argument: uniform-order
example : ∃ v : Bool → Language.Projection.Inputs,
    ¬ Uniform v (fun _ => True) ∧ ∀ x, Uniform v (fun w => w = x) := by
  obtain ⟨v,s,n⟩ := uniform_strict.converseFails
  exact ⟨v,n,fun x => (singleton x v).mpr fun w _ => s w trivial⟩
end
end PhilLibTest.CounterInquiry
