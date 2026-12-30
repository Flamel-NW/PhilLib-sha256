import PhilLib.Decision.Ambiguity
import PhilLib.Decision.ConditionalChoice
import PhilLib.Decision.Lottery
import PhilLib.Decision.Newcomb
import PhilLib.Decision.Subjective
import PhilLib.Epistemology.Agreement
import PhilLib.Epistemology.Armchair
import PhilLib.Epistemology.Basing
import PhilLib.Epistemology.BeliefRevision
import PhilLib.Epistemology.BeliefScope
import PhilLib.Epistemology.CausalKnowledge
import PhilLib.Epistemology.Closure
import PhilLib.Epistemology.Coherence
import PhilLib.Epistemology.Conditionalization
import PhilLib.Epistemology.Credence
import PhilLib.Epistemology.DutchBook
import PhilLib.Epistemology.Evidence
import PhilLib.Epistemology.EvidenceBase
import PhilLib.Epistemology.FalseLemmas
import PhilLib.Epistemology.FitchScope
import PhilLib.Epistemology.FrameScope
import PhilLib.Epistemology.InferentialReliability
import PhilLib.Epistemology.KnowledgeBelief
import PhilLib.Epistemology.Learning
import PhilLib.Epistemology.MethodTracking
import PhilLib.Epistemology.PublicAnnouncement
import PhilLib.Epistemology.Regress
import PhilLib.Epistemology.Reliability
import PhilLib.Epistemology.Skepticism
import PhilLib.Epistemology.Testimony
import PhilLib.Epistemology.Transmission
import PhilLib.Epistemology.Virtue
import PhilLib.Science.Abduction
import PhilLib.Science.Adequacy
import PhilLib.Science.Confirmation
import PhilLib.Science.Explanation
import PhilLib.Science.Falsification
import PhilLib.Science.Graphs
import PhilLib.Science.Identification
import PhilLib.Science.Mediation
import PhilLib.Science.NicodDirect
import PhilLib.Science.Ravens
import PhilLib.Science.RavenScope
import PhilLib.Science.StructuralAdequacy
import PhilLib.Social.Arrow
import PhilLib.Social.Domain
import PhilLib.Social.Range
import PhilLib.Social.Strategy
import PhilLib.Social.WeakArrow

/-! Local checks on the scope of comparisons. Each example varies one reading or tests
a boundary. No claim of global minimality is intended. -/
namespace PhilLibTest.HiddenKnowledge
open PhilLib PhilLib.Comparison

section
open Decision Decision.Urn Decision.Urn.Color

-- An extra equal-size prior defeats a strict ranking certified by the original prior.
-- probe: hk_endpoint
example : precise (endpoint black) (ticket black 0) (ticket red 0) ∧
    ¬ Guarantees uncertain (ticket black 0) 1 ∧
    maxmin uncertain (ticket red 0) (ticket black 0) :=
  ⟨by unfold precise; decide, fun h => (by decide : ¬ 1 ≤ total (ticket black 0)
    (endpoint yellow).tickets) (h _ (.inr rfl)), ambiguity.1⟩

-- Repeating a certain prize inflates its raw score but neither its mean nor its squared mean.
-- probe: hk_repeated
example : let p : Lottery Nat := ⟨[2,2], by decide⟩
    total id (sure 3).tickets < total id p.tickets ∧ ¬ EU id p (sure 3) ∧
    ¬ EU (fun x => x*x) p (sure 3) := by
  simp [EU, total, sure]

private def twoStates : Credence.Space Bool :=
  ⟨[true,false], by decide, by intro b; cases b <;> decide⟩

-- Swapping all weight across two states is invisible to every constant act.
-- probe: hk_constants
example : let a := fun w : Bool => if w then 1 else 0
    let b := fun w : Bool => if w then 0 else 1
    (∀ x, weighted twoStates id a (fun _ => x) = weighted twoStates id b (fun _ => x)) ∧
    weighted twoStates id a a ≠ weighted twoStates id b a := by
  simp [weighted, twoStates, total]
end

section
open Newcomb Newcomb.Act ConditionalChoice

-- Undoing unequal replication leaves identical rows with the same ordering by totals and means.
-- probe: hk_unequal
example : let d : Data := { unequal with row := fun _ => ⟨1,1⟩, support := by intro; decide }
    observed d one < observed d two ∧ Conditional d two one ∧
    observed unequal two < observed unequal one := by
  dsimp only
  unfold Conditional
  decide

-- A consistent response makes causal and evidential verdicts oppose each other below the sealed cutoff.
-- probe: hk_response
example : BelowThreshold (balanced unequal) ∧ Conditional unequal two one ∧
    Causal unequal responsive one two ∧ ¬ Causal unequal responsive two one := by
  unfold BelowThreshold Conditional Causal
  decide

-- Replication preserves conditional means but can reverse a responsive device's causal ranking.
-- probe: hk_rebalance
example : let d : Data :=
      ⟨⟨1,3,by decide,by decide⟩,fun a => if a = one then ⟨0,4⟩ else ⟨0,1⟩,
        by intro a; cases a <;> decide⟩
    let b : Data := ⟨d.stakes,fun a => if a = one then (balanced d).givenOne else
      (balanced d).givenTwo,by intro a; cases a <;> decide⟩
    Conditional d two one ∧ Conditional b two one ∧ Causal d responsive two one ∧
    Causal b responsive one two := by
  intro d b
  unfold Conditional Causal b d
  decide

-- With nine hits to one miss a prize of five against a bonus of four yields an evidential tie.
-- probe: hk_cutoff
example : let p := symmetric ⟨4,5,by decide,by decide⟩ 9 1 (by decide)
    ¬ EDT p one two ∧ ¬ EDT p two one ∧ CDT p two one ∧
    ¬ Reversal (EDT p) (CDT p) := by
  intro p
  refine ⟨?_, ?_, causal_two _, fun h => ?_⟩
  · unfold EDT p
    decide
  · unfold EDT p
    decide
  · have := (reversal_iff p).mp h
    exact (by unfold AboveThreshold p; decide : ¬ AboveThreshold p) this
end

section
open Agreement

-- When agents share one cell partition, iterating mutual knowledge adds nothing.
-- probe: hk_same_cells
example {W : Type} (A : Partition W) (p : Intension W) (x : W)
    (h : Mutual A A p x) : Common A A p x :=
  ⟨A.cell x, A.s5.1.1 x, fun _ a _ b => A.s5.1.2 _ _ _ a b,
    fun _ a _ b => A.s5.1.2 _ _ _ a b, h.1⟩
end

section
open Armchair Language.Externalism

-- Identity accessibility masks a failure of determination between distinct uses.
-- probe: hk_local_link
example : let p : Profile Bool Unit Unit Bool := ⟨fun _ => (), fun _ => (), id⟩
    (∀ w, Link (atUse p w (fun q => Box Eq q w))) ∧ ¬ Fixes p := by
  intro p
  exact ⟨fun _ _ e _ => e, fun h => Bool.false_ne_true (h false true rfl)⟩

-- Only the bridge instance of detachment is needed, with no truth assumptions.
-- probe: hk_local_mp
example {W : Type} (m : Case W) (rule : Self m → Link m → m.available m.environment) :
    ¬ (Self m ∧ Link m ∧ Empirical m) :=
  fun ⟨a,b,c⟩ => c (rule a b)
end

section
open Evidence

-- A constant fit rule transfers to mental duplicates even with varying evidence.
-- probe: hk_fit
example : let s := pair (fun x => x = true)
    Evidentialist s (fun _ _ => True) ∧ Determines s.mental (fun _ (_ : Unit) => True) ∧
    ¬ InternalEvidence s := by
  intro s
  refine ⟨fun _ _ _ => rfl, fun _ _ _ => rfl, fun h => ?_⟩
  have e := congrFun (h true false rfl) ()
  exact Bool.false_ne_true (Eq.mp e rfl)

-- Holding the basing difference fixed, a rejecting standard masks it.
-- probe: hk_masking
example : let s := pair (fun _ => True)
    let b := fun x : Bool => fun _ : Unit => x = true
    Evidentialist s (Based (fun _ _ => False) (fun _ _ => True) b) ∧
    ¬ Evidentialist s b := by
  intro s b
  refine ⟨fun _ _ _ => funext fun _ => by simp [Based], fun h => ?_⟩
  exact Bool.false_ne_true (Eq.mp (congrFun (h true false rfl) ()) rfl)
end

section
open BeliefRevision

-- Empty outputs satisfy success and recovery but both round trips reconstruct a missing prior point.
-- probe: hk_empty_change
example : let B := fun _ : Unit => True
    let R : Change Unit := fun _ _ => False
    Success R ∧ Recovery B R ∧ ¬ (∃ x, R B x) ∧ levi (harper B R) ≠ R ∧
    harper B (levi R) ≠ R := by
  intro B R
  refine ⟨fun _ _ h => h.elim, fun _ _ _ => trivial, fun ⟨_,h⟩ => h, ?_, ?_⟩
  · exact fun e => Eq.mp (congrFun (congrFun e B) ()) ⟨.inl trivial,trivial⟩
  · exact fun e => Eq.mp (congrFun (congrFun e B) ()) (.inl trivial)

-- A nonempty refined input can select a new minimum when every earlier minimum was removed.
-- probe: hk_rerank
example : let R := revise (fun (_ x : Bool) => if x then 1 else 0) false
    let p := fun _ : Bool => True
    let q := fun x : Bool => x = true
    R (expand p q) true ∧ ¬ expand (R p) q true := by
  intro R p q
  refine ⟨⟨⟨trivial,rfl⟩,fun v h => ?_⟩, fun h => ?_⟩
  · rw [show v = true from h.2]
    exact Nat.le_refl _
  · exact Nat.not_succ_le_zero 0 (h.1.2 false trivial)

-- Without success the constant universal selector factors but fails conditional expansion.
-- probe: hk_irregular
example : let R : Change Bool := fun _ _ => True
    DisjunctiveFactoring R ∧ ¬ Supplementary R := by
  intro R
  exact ⟨fun _ _ => .inl rfl, fun h => Bool.false_ne_true
    (((h (fun _ => True) (fun v => v = true)).2 ⟨true,trivial,rfl⟩ false trivial).2)⟩

-- A singleton permits a flat, decisive and monotone ranking at once.
-- probe: hk_singleton_rank
example : let R := revise (fun (_ _ : Unit) => 0) ()
    MonotoneInputs R ∧ Decisive R := by
  intro R
  refine ⟨fun _ _ h _ a => ⟨h _ a.1,fun _ _ => Nat.le_refl _⟩,fun p q => ?_⟩
  exact (Classical.em (q ())).imp (fun h _ _ => h) (fun h _ _ => h)
end

-- An empty belief relation validates even falsehood until the actual edge is added.
-- probe: hk_reflexive_edge
example : Box (fun (_ _ : Unit) => False) (fun _ => False) () ∧
    ¬ Box (Epistemology.BeliefScope.lower (fun _ _ => False)) (fun _ => False) () :=
  ⟨fun _ h => h, fun h => h () (.inl rfl)⟩

section
open CausalKnowledge

-- Keeping the common cause while adding a direct eligible edge restores the stronger verdict.
-- probe: hk_fork
example : ¬ FromFact prediction ∧ FromFact { prediction with
    causes := fun a b => prediction.causes a b ∨ (a = prediction.fact ∧ b = prediction.formation) } :=
  ⟨prediction_fork.2,⟨trivial,trivial⟩,.edge ⟨.inr ⟨rfl,rfl⟩,trivial,fun _ => ⟨trivial,trivial⟩⟩⟩

-- Removing the inferential classification lets a chain pass without reconstruction or warrant.
-- probe: hk_noninferential
example : Appropriate { report False False with inferential := fun _ _ => False } :=
  ⟨⟨trivial,trivial⟩,.inl (.more
    (.edge (y := Event.middle) ⟨.inl ⟨rfl,rfl⟩,trivial,False.elim⟩)
    ⟨.inr ⟨rfl,rfl⟩,trivial,False.elim⟩)⟩
end

section
open Epistemology

-- Keep the entire belief and support structure but admit only actual and normal alternatives.
-- probe: hk_cover
example {W : Type} (m : Gettier.Model W) (w : W) :
    let n := { m with
      relevant := fun x y => y = x ∨ m.normal x y,
      actual := fun _ => .inl rfl, normal_possible := fun _ _ h => .inr h }
    Equivalent (Relevant n w) (Justified n w) := by
  intro n
  apply (relevant_iff_covered n w).mpr
  exact fun _ h => h.imp_right Or.inr

-- A transparent observer tracks every actual truth, so modus ponens is preserved.
-- probe: hk_transparent
example {W : Type} (m : Tracking.Model W) :
    Closed (Tracking.Tracks { m with seen := id }) :=
  fun _ _ a b => ⟨b.1 a.1, b.1 a.1, fun _ h => h.1, fun _ h => h.1⟩
end

section
open Coherence

-- Every deletion still leaves a contradiction, so redundancy alone admits inconsistency.
-- probe: hk_impossible
example : let b := fun (_ : Bool) (_ : Unit) => False
    Redundant b ∧ ¬ Consistent b := by
  intro b
  exact ⟨fun i _ => ⟨fun h _ => h (!i) (by cases i <;> decide), fun h j _ => h j⟩,
    fun ⟨_,h⟩ => h true⟩

-- Two occurrences of the same contingent content count as mutual support.
-- probe: hk_duplicates
example : SingleSupport (fun (_ : Bool) (w : Bool) => w = true) :=
  ⟨⟨true,fun _ => rfl⟩, fun i => ⟨!i,by cases i <;> decide,fun _ => id⟩⟩

-- The rivals share a substantive consequence even though they cannot both be accepted.
-- probe: hk_rivals
example (b : Bool) : Entails (Accepts (triple b)) (fun w => w.1 = w.2) ∧
    ¬ Valid (fun w : State => w.1 = w.2) :=
  ⟨fun _ h => (show _ = b from h .first).trans (show _ = b from h .second).symm,
    fun h => Bool.false_ne_true (h (false,true))⟩
end

section
open Credence

-- News can be certain while a nonempty subevent cannot serve as the next observation.
-- probe: hk_null_news
example : Coherent concentrated ∧ Certain news concentrated ∧
    ¬ Ratios flat news concentrated ∧ atom (some false) (some false) = true ∧
    ¬ ∃ c, Update concentrated (atom (some false)) c :=
  ⟨coherent_weighted _ _ _,rfl,fun h => Nat.succ_ne_zero 0 (h (atom none) (atom (some false))),
    rfl,fun ⟨_,h⟩ => Nat.lt_irrefl 0 h.1⟩

-- Double counting an atom breaks the sum formula for a coherent point mass.
-- probe: hk_duplicate_atom
example : Coherent concentrated ∧ concentrated.quote full ≠
    Agreement.mass (weights concentrated) full [none,none,some false,some true] :=
  ⟨coherent_weighted _ _ _,by decide⟩

-- Every purchase at zero price is lossless, yet selling certainty for zero incurs sure loss.
-- probe: hk_trade
example : let b : Book Unit := ⟨1,by decide,fun _ => 0⟩
    (∀ buy w, receipts b [] buy w ≤ receipts b buy [] w) ∧ ¬ NoBook b := by
  intro b
  have zeroBill (l : List (Event Unit)) : bill b l = 0 := by
    induction l with
    | nil => rfl
    | cons a l ih => simp [bill,b,show bill ⟨1,by decide,fun _ => 0⟩ l = 0 from ih]
  exact ⟨fun buy w => by simp [receipts,payout,zeroBill],fun h => h [] [full] (fun _ => by
    change 0 < 1
    decide)⟩

-- Selling the null singleton ties off that state but loses strictly on it.
-- probe: hk_zero_atom
example : let a := atom (some false)
    receipts concentrated [] [a] none = receipts concentrated [a] [] none ∧
    receipts concentrated [] [a] (some false) < receipts concentrated [a] [] (some false) :=
  ⟨rfl,by decide⟩
end

section
open Evidence

-- Empty evidence is factive and knowledge-bounded but omits a known truth.
-- probe: hk_empty_evidence
example : let s := pair (fun _ => False)
    OnlyKnowledge s ∧ FactiveEvidence s ∧ ¬ IncludesKnowledge s :=
  ⟨fun _ _ h => h.elim,fun _ _ h => h.elim,fun h => h true () rfl⟩

-- Enriching the description separates the very pair supplying the original twin witness.
-- probe: hk_enriched_base
example : let s := pair (fun _ => True)
    Twins s ∧ (enrich s).mental true ≠ (enrich s).mental false ∧
    (enrich s).knows = s.knows := by
  intro s
  refine ⟨pair_twins _, fun e => ?_, rfl⟩
  exact Bool.false_ne_true (Eq.mp (congrFun (congrArg Prod.snd e) ()) rfl)
end

-- Deleting the usage record changes the no-false-lemma verdict while leaving JTB intact.
-- probe: hk_erase_lemma
example (e : FalseLemmas.Episode) (h : FalseLemmas.Tripartite e) :
    FalseLemmas.Augmented { e with used := fun _ => False, supported := fun _ => False.elim } :=
  ⟨h,fun _ => False.elim⟩

section
open Epistemology Epistemology.FitchScope

-- Two sensors cover the bits one by one but neither knows the joint truth.
-- probe: hk_pooled_bits
example : (∀ p, Bits p → ever (sensors True) p (true,true)) ∧
    ¬ ever (sensors True) (fun w => w.1 = true ∧ w.2 = true) (true,true) := by
  constructor
  · rintro _ (rfl|rfl)
    · exact ⟨true,(),fun _ e => (e trivial).symm⟩
    · exact ⟨false,(),fun _ e => (e trivial).symm⟩
  · rintro ⟨(_|_),_,h⟩
    · exact Bool.false_ne_true (h (false,true) (fun _ => rfl)).1
    · exact Bool.false_ne_true (h (true,false) (fun _ => rfl)).2

-- On a singleton seriality already forces all the S5 conditions.
-- probe: hk_singleton_frame
example (r : Relation Unit) (h : Frame.Serial r) : Frame.S5 r := by
  obtain ⟨v,hv⟩ := h ()
  exact ⟨⟨fun _ => hv,fun _ _ _ _ _ => hv⟩,fun _ _ _ => hv⟩
end

section
open InferenceReliability Reliability

-- Three ineligible successes hide the only eligible error, while warrant can fail even at perfection.
-- probe: hk_trial_cutoff
example : Unconditional standard (batch false true True) ∧
    ¬ Conditional standard (batch false true True) ∧
    Unconditional standard (batch true true False) ∧ ¬ Supported standard (batch true true False) :=
  ⟨(unconditional_iff ..).mpr rfl,fun h => Bool.false_ne_true ((conditional_iff ..).mp h),
    (unconditional_iff ..).mpr rfl,fun h => h.2⟩
end

section
open PublicAnnouncement PublicAnnouncement.TwoWorlds

-- After a factual revelation the previously true Moore sentence is false, yet ignorance survives its own announcement.
-- probe: hk_moore_update
example : moore heads indistinguishable true ∧
    ¬ moore heads (PublicAnnouncement.restrict indistinguishable heads) true ∧
    Successful indistinguishable ignorant := by
  refine ⟨⟨rfl,fun h => Bool.false_ne_true (h false trivial)⟩,
    fun h => h.2 (fun _ e => e.2.2), ?_⟩
  intro w h k
  exact Bool.false_ne_true (k false ⟨trivial,h,fun b => Bool.false_ne_true (b false trivial)⟩)

-- Evaluating the second guard before the first update gives a different composite announcement.
-- probe: hk_sequential
example : let p := fact heads
    let q := moore heads
    let f := fact (fun _ => False)
    after p (after q f) indistinguishable true ∧
    ¬ after (fun r w => p r w ∧ q r w) f indistinguishable true ∧
    after p (knows f) indistinguishable false ∧
    ¬ Box indistinguishable (after p f indistinguishable) false :=
  ⟨fun _ h => h.2 (fun _ e => e.2.2),fun h => h ⟨rfl,rfl,fun b => Bool.false_ne_true
    (b false trivial)⟩,fun h => (Bool.false_ne_true h).elim,fun h => h true trivial rfl⟩

-- A biased relation survives trivial news and passes constant Moore tests, but singleton news leaves a dead end.
-- probe: hk_surviving_news
example : let R := Epistemology.biased
    (∀ w, ∃ v, PublicAnnouncement.restrict R (fun _ => True) w v) ∧
    (∀ P : Prop, Successful R (moore (fun _ => P))) ∧
    ¬ ∃ v, PublicAnnouncement.restrict R (fun x => x = false) false v := by
  intro R
  refine ⟨fun _ => ⟨true,rfl,trivial,trivial⟩,fun _ _ h => (h.2 (fun _ _ => h.1)).elim, ?_⟩
  exact fun ⟨_,a,_,b⟩ => Bool.false_ne_true (b.symm.trans a)
end

section
open Epistemology

-- Empty modal access turns known truth into an unknowable truth in the possibility test.
-- probe: hk_dead_history
example : UnknowableTruth (fun _ _ => False) id () ∧ ¬ Ignorance id () :=
  ⟨⟨fun _ => True,trivial,fun ⟨_,h,_⟩ => h⟩,fun ⟨_,a,b⟩ => b a⟩

-- The same truth missed now enters the pooled record at the second date.
-- probe: hk_dated
example : let p := fun x : Bool => x = true
    ¬ (later true).atDate () false p true ∧ ever (later true) p true :=
  ⟨fun h => Bool.false_ne_true (h false trivial),(),true,rfl⟩
end

section
open MethodTracking Tracking

-- A nearby error is excluded by method use. The first same-method error lies beyond radius one.
-- probe: hk_switch_radius
example : SafeBy (switch false false) 1 claim ∧ ¬ Safe (switch false false).scene 1 claim ∧
    ¬ Detects (switch false false) claim ∧ Through (switch false true) claim ∧
    ¬ Tracks (switch false true).scene claim := by
  refine ⟨?_,fun h => (by decide : some false ≠ (none : Option Bool))
    (h (some false) (by decide) rfl),?_,(through_iff ..).mpr rfl,
    fun h => Bool.false_ne_true ((ordinary_iff ..).mp h)⟩
  · rintro (_|(_|_)) <;> simp [switch,claim]
  · intro h
    exact h (some true) ⟨by simp [switch,claim], by
      rintro (_|(_|_)) a <;> simp [switch,claim] at *⟩ rfl
end

section
open Regress

-- A repeating chain survives when freshness is dropped from infinite defense.
-- probe: hk_circular_chain
example : (∀ x, ∃ f, f 0 = x ∧ Chain circle f) ∧ ¬ InfiniteDefense circle := by
  refine ⟨fun x => chain_of_no_basics circle (fun _ => id) x,fun h => ?_⟩
  obtain ⟨f,_,a,b⟩ := h circle.start
  exact circle_repeats f a b

-- Restrict defense to the starting claim and it can coexist with a direct path to a basic claim.
-- probe: hk_branching_chain
example : Rooted branching branching.start ∧
    ∃ f, f 0 = branching.start ∧ Chain branching f ∧ Fresh f := by
  refine ⟨.step _ (0 : Nat) ⟨Nat.succ_ne_zero 0,.inl rfl⟩ (.base _ rfl),
    fun i => i+1,rfl,fun i => ⟨Nat.succ_ne_zero _,.inr rfl⟩,?_⟩
  exact fun _ _ h => Nat.ne_of_lt (Nat.succ_lt_succ h)
end

section
open Reliability

-- Recording which environment obtains makes the reliability verdict internal to that enriched base.
-- probe: hk_demon_base
example : let v := fun b => Reliable id standard (environment b)
    Diverges (fun _ => ()) v ∧ Internal id v :=
  ⟨⟨true,false,rfl,by unfold Reliable Meets; decide,by unfold Reliable Meets; decide⟩,
    fun _ _ h => congrArg (fun b => Reliable id standard (environment b)) h⟩

-- With no other tokens even the coarsest and finest classifications agree.
-- probe: hk_lone_token
example (t : Token Bool) : score id ⟨t,[]⟩ = score (fun _ => ()) ⟨t,[]⟩ := rfl
end

section
open Skepticism Skepticism.Paddock

-- Adding only belief alternatives may change the relevance field but cannot sharpen the attribution.
-- probe: hk_redundant_scrutiny
example (s : Policy Bool Bool) :
    let r := { s with extra := fun c w v => c = true ∧ s.base.belief w v }
    Equivalent (Attributed r true true) (Attributed r true false) := by
  intro r
  apply (invariance_iff ..).mpr
  intro v
  simp [Effective,r]
  exact ⟨fun h => h.elim Or.inl (fun e => e.elim Or.inr Or.inl), fun h => h.imp_right Or.inl⟩
end

section
open Testimony

-- Remove every report and both backward principles hold, regardless of endpoint verdicts.
-- probe: hk_disconnected
example {X : Type} (m : Network X) :
    let n := { m with based := fun _ _ => False, uptake := fun _ _ => False.elim }
    Necessary n ∧ PriorReasons n :=
  ⟨fun _ _ => False.elim,fun _ _ => False.elim⟩

-- Restoring the teacher's belief while keeping reasons and knowledge conditions reinstates necessity.
-- probe: hk_teacher_knows
example : Necessary (exchange True True True True) ∧
    Generates (exchange False True True True) :=
  ⟨(exchange_iff ..).1.mpr (fun _ => ⟨trivial,trivial,trivial⟩),
    false,true,⟨rfl,rfl⟩,trivial,fun h => h.1⟩

-- Giving the previously merely justified hearer knowledge turns the same gap into generation.
-- probe: hk_reasons_enabled
example : NewReasons (exchange True False True True) ∧
    Generates (exchange True False True True) :=
  ⟨⟨false,true,⟨rfl,rfl⟩,trivial,id⟩,false,true,⟨rfl,rfl⟩,trivial,fun h => h.2.1⟩

private def blocked : Network Bool :=
  { exchange True True True False with
    clear := fun x => x = false
    status := by
      rintro (_|_) h
      · exact ⟨trivial,trivial,trivial,rfl⟩
      · exact False.elim h }

-- Defeat permits a knowledgeable speaker and ignorant recipient under both transmission clauses.
-- probe: hk_defeated
example : Necessary blocked ∧ Sufficient blocked ∧ blocked.knows false ∧ ¬ blocked.knows true := by
  refine ⟨?_,?_,⟨trivial,trivial,trivial⟩,id⟩
  · rintro _ _ ⟨rfl,rfl⟩ h
    exact False.elim h
  · rintro _ _ ⟨rfl,rfl⟩ _ h
    exact False.elim (Bool.false_ne_true h.symm)

-- Mere preservation without a nonempty source is compatible with generation and fails sharing.
-- probe: hk_retention_empty
example : let m := bases False true
    (∀ x y, Acquires m x y → ∀ r, m.reason x r → m.reason y r) ∧ Generated m ∧ ¬ Shared m := by
  intro m
  refine ⟨?_,⟨false,true,⟨⟨rfl,rfl⟩,id,trivial⟩,id⟩,?_⟩
  · rintro _ _ ⟨⟨rfl,rfl⟩,_,_⟩ _ h
    exact False.elim h.1
  · intro h
    obtain ⟨_,a,_⟩ := h false true ⟨⟨rfl,rfl⟩,id,trivial⟩
    exact a.1

-- Vary strong reasons and sample accuracy independently while holding modest reasons and clearance fixed.
-- probe: hk_strong_weak
example (s : Prop) (r : Bool) : let u := occasion True s True (fun _ => trivial) r
    Presumption u ∧ (Reduction u ↔ s) ∧ (Hybrid u ↔ r = true) := by
  cases r <;> simp [Presumption, Reduction, Hybrid, occasion, Reliability.Reliable,
    Reliability.Meets, Reliability.score, Reliability.population]

-- Each knower can supply a source on a loop, yet cannot be prior to itself.
-- probe: hk_relay_loop
example : CausalKnowledge.Path circular.based true true ∧
    ∀ x, circular.knows x → CausalKnowledge.Path circular.based true x := by
  have h : CausalKnowledge.Path circular.based true true :=
    .more (.edge (y := false) (Ne.symm Bool.false_ne_true)) Bool.false_ne_true
  exact ⟨h,by rintro x e; change x = true at e; rw [e]; exact h⟩

-- Cut off the first report in the interrupted relay and no knowledgeable predecessor remains.
-- probe: hk_relay_break
example : ¬ UpstreamSource (along interrupted (fun b => some b)) := by
  intro h
  rcases h false true (.inr ⟨rfl,rfl⟩) (show some true ≠ some false by decide) with a|⟨_,p,_⟩
  · exact a rfl
  · have no (z : Bool) : ¬ interrupted.based (some z) (some false) := by
      simp [interrupted]
    cases p with
    | edge a => exact no _ a
    | more _ a => exact no _ a

-- Counting only a single type of ground collapses the distinction between some and all.
-- probe: hk_sole_ground
example {X : Type} (m : Grounds X Unit) (h : Shared m) : Inherits m := by
  intro x y a
  obtain ⟨r,u,v⟩ := h x y a
  exact ⟨⟨r,u⟩,fun _ _ => v⟩
end

section
open Virtue

-- If actual conditions count as normal, exercise and normal reliability guarantee accuracy.
-- probe: hk_normal_actual
example {W E : Type} (a : Performance W E) (h : Adroit a) (n : a.normal a.scene.actual) :
    Accurate a := h.2 _ n a.believes

-- Adding a direct explanatory link gives even the rescued success credit on the path reading.
-- probe: hk_credit_restore
example : let a := trial false true
    Apt { a with explains := fun x y => a.explains x y ∨ (x = a.source ∧ y = a.outcome) } :=
  ⟨rfl,trial_adroit false true,.edge (.inr ⟨rfl,rfl⟩)⟩

-- A second apt judgment of a tautology misses the first performance's content at the other world.
-- probe: hk_other_claim
example : let a := trial false false
    let b := { a with claim := fun _ => True, believes := trivial }
    Apt a ∧ Apt b ∧ ¬ Reflective a b := by
  intro a b
  have h : Apt a := (trial_apt ..).mpr rfl
  exact ⟨h,⟨trivial,⟨trivial,fun _ _ _ => trivial⟩,h.2.2⟩,
    fun k => Bool.false_ne_true (((k.2.2 false).mp trivial).1)⟩
end

section
open Abduction Science.Adequacy

-- Equal merit leaves both rivals best and neither a winner.
-- probe: hk_tied_merit
example (x : Bool) : let p := contest (fun _ => 1)
    Best p x ∧ ¬ Wins p x := by
  intro p
  exact ⟨⟨⟨trivial,adequate_data lab _ (both_fit _ x)⟩,fun _ _ => Nat.le_refl _⟩,
    fun h => Nat.lt_irrefl 1 ((contest_iff ..).mp h)⟩

-- Raising the cutoff cannot guarantee truth if merit is unrestricted, while zero never screens a winner.
-- probe: hk_threshold
example (k : Nat) : let p := contest (fun b => if b then 0 else k+1)
    Accept p k false ∧ ¬ TrueTheory lab (p.theory false) ∧ (Wins p false → Accept p 0 false) :=
  ⟨⟨(contest_iff ..).mpr (Nat.succ_pos _),Nat.le_succ _⟩,Ne.symm Bool.false_ne_true,
    fun h => ⟨h,Nat.zero_le _⟩⟩

-- With only one possible answer, even no questions determine the whole answer function.
-- probe: hk_unit_answers
example {Q : Type} (i : Inquiry Q Unit) (t : Theory Q Unit)
    (h : Fits i (fun _ => False) t) : TrueTheory i t := by
  obtain ⟨m,a,_⟩ := h
  exact Eq.mp (congrArg t (show m = i.actual from funext fun _ => rfl)) a

-- An extra datum outside the observable domain can contradict an empirically adequate theory.
-- probe: hk_observed_outside
example : let t := (contest (fun _ => 0)).theory false
    Adequate lab t ∧ ¬ Fits lab (fun q => q = none) t := by
  intro t
  exact ⟨both_fit _ _,fun ⟨_,a,b⟩ => Bool.false_ne_true
    ((show _ = false from a).symm.trans (b none rfl))⟩

-- The other observable question is untested by the recorded sample.
-- probe: hk_unobserved
example : let t : Theory (Option Bool) Bool := fun m => m (some false) = false
    ConfirmedData lab t ∧ ¬ Adequate lab t := by
  intro t
  refine ⟨⟨fun q => q.getD false,rfl,?_⟩,fun ⟨_,a,b⟩ =>
    Bool.false_ne_true (a.symm.trans (b (some false) (by simp [lab])))⟩
  rintro _ rfl
  rfl

-- An empty doxastic range permits belief even in an impossible theory.
-- probe: hk_no_beliefs
example : let t : Theory (Option Bool) Bool := fun _ => False
    Believes (fun _ => False) t ∧ ¬ Adequate lab t :=
  ⟨fun _ => id,fun ⟨_,h,_⟩ => h⟩
end

section
open Confirmation

-- The evidence has equal likelihood under unequal priors. Weak comparisons would favor both rows.
-- probe: hk_neutral_table
example : let t : Table := ⟨2,2,1,1,by decide,by decide,by decide⟩
    Probable t ∧ ¬ Raises t ∧ ¬ Favors t ∧
    t.b*t.c ≤ t.a*t.d ∧ (complement t).b*(complement t).c ≤ (complement t).a*(complement t).d := by
  intro t
  unfold Probable Raises Favors t
  decide

-- An entailed but certain observation has no confirmatory force.
-- probe: hk_sure_evidence
example : let t : Table := ⟨1,0,1,0,by decide,by decide,by decide⟩
    t.b = 0 ∧ ¬ Raises t ∧ ¬ Raises (complement t) := by
  intro t
  unfold Raises t
  decide
end

section
open Explanation

-- Even sound, lawlike derivations of a constant truth can lack any contrasting test.
-- probe: hk_constant_law
example : let a : Argument Unit := ⟨(),fun _ => True,fun _ => True,fun _ => True,True,True⟩
    Derives a ∧ a.lawful ∧ SoundPremises a ∧ ¬ Needed a ∧ ¬ Testable a :=
  ⟨fun _ _ _ => trivial,trivial,⟨trivial,trivial⟩,fun ⟨_,_,h⟩ => h trivial,
    fun ⟨_,h⟩ => h () trivial trivial Iff.rfl⟩

-- Moving actuality off the law preserves derivability, necessity and testability but defeats factivity.
-- probe: hk_false_actual
example : let a := { pole true True with actual := (true,false) }
    Derives a ∧ Needed a ∧ Testable a ∧ ¬ a.result a.actual := by
  have h := (pole_iff true True).mpr trivial
  exact ⟨h.1,h.2.2.1,h.2.2.2.1, Bool.false_ne_true⟩

-- Keep the same natural record and vary whether an imposed value changes the response.
-- probe: hk_direction
example : Science.observe (manipulation true) = Science.observe (manipulation false) ∧
    Science.intervene true (manipulation true) false ≠
      Science.intervene true (manipulation false) false ∧ DN (pole false True) :=
  ⟨records,Ne.symm Bool.false_ne_true,(pole_iff ..).mpr trivial⟩

-- A direct effect survives withdrawal of lawhood while directed explanation does not.
-- probe: hk_lawless
example : Science.Graph.Direct (manipulation true) ∧ ¬ DirectedDN (pole true False) :=
  ⟨⟨false,false,true,Bool.false_ne_true⟩,fun h => h.1.2.1⟩
end

section
open Falsification

-- Exactly one broken auxiliary suffices for failure while the tested theory remains true.
-- probe: hk_broken_aux
example : let t := conjunction (true,false)
    Failed t ∧ Broken t ∧ ¬ Refuted t :=
  ⟨fun h => Bool.false_ne_true h.2,⟨(),Bool.false_ne_true⟩,fun n => n rfl⟩

-- Keep the same prediction and move actuality from failure to success.
-- probe: hk_possible_failure
example : let t := conjunction (true,true)
    Risk t ∧ ¬ Failed t ∧ t.prediction = (conjunction (false,true)).prediction :=
  ⟨⟨(false,true),fun h => Bool.false_ne_true h.1⟩,fun n => n ⟨rfl,rfl⟩,rfl⟩

-- A proper sample checks every constant predicate while missing an actual counterinstance to a varying one.
-- probe: hk_missed_case
example : let s := fun x : Bool => x = true
    (∀ P : Prop, (∀ w, s w → P) → ∀ _ : Bool, P) ∧
    (∀ w, s w → s w) ∧ ¬ ∀ w, s w :=
  ⟨fun _ h _ => h true rfl, fun _ => id,fun h => Bool.false_ne_true (h false)⟩
end

section
open Science Science.Graph

-- A direct effect visible at just one background survives cutting the assignment edge.
-- probe: hk_intervention_point
example : let m : Model Bool Bool Bool := ⟨id,fun u x => u && x⟩
    intervene false m false = intervene true m false ∧ Fork m ∧
    Direct (surgery false m) ∧ ¬ Fork (surgery false m) :=
  ⟨rfl,⟨⟨false,true,Bool.false_ne_true⟩,false,true,true,Bool.false_ne_true⟩,
    ⟨true,false,true,Bool.false_ne_true⟩,(cut _ _).2⟩

-- Coarsening strata restores overlap. A singleton outcome restores identification even without overlap.
-- probe: hk_overlap
example : let a := (id : Bool → Bool)
    Overlap (fun _ => ()) true a ∧ ¬ Overlap id true a ∧
    Identifies id true a Unit ∧ ¬ Identifies id true a Bool := by
  intro a
  have n : ¬ Overlap id true a := by
    intro h
    obtain ⟨_,e,f⟩ := h false
    exact Bool.false_ne_true (e.symm.trans f)
  exact ⟨fun _ => ⟨true,rfl,rfl⟩,n,fun _ _ _ => funext fun _ => rfl,
    fun h => n ((overlap_iff ..).mp h)⟩
end

section
open Identification

-- Adding the world label resolves an individual ambiguity that also defeats global identification.
-- probe: hk_label
example : let p := fun (_ : Bool) (_ : Unit) => ()
    let m := fun (w : Bool) (_ : Unit) => w
    Known (fun z : Bool × Unit => (z.1,p z.1 z.2)) (fun z => m z.1 z.2) ∧
    ¬ Known (fun z : Bool × Unit => p z.1 z.2) (fun z => m z.1 z.2) ∧
    ¬ Known p m ∧ (∀ P : Prop, ∀ x, P → Box (Indistinguishable p) (fun _ => P) x) := by
  intro p m
  exact ⟨fun _ _ e => (congrArg Prod.fst e).symm,
    fun h => Bool.false_ne_true (h (true,()) (false,()) rfl),
    fun h => Bool.false_ne_true (congrFun (h true false rfl) ()),fun _ _ a _ _ => a⟩

-- Extending reconstruction to unrealized records would demand an element of the empty type.
-- probe: hk_empty_range
example : Known (fun _ : Empty => ()) id ∧ ¬ Nonempty (Unit → Empty) :=
  ⟨(fun x => nomatch x),fun ⟨f⟩ => nomatch f ()⟩

-- One imposed value can leave the opposite response unknown even with the entire observational record.
-- probe: hk_experiment
example : ¬ Known (fun m : Science.Model Bool Bool Bool =>
    (Science.observe m,Science.intervene true m)) (Science.intervene false) := by
  intro h
  let a : Science.Model Bool Bool Bool := ⟨fun _ => true,fun _ _ => true⟩
  let b : Science.Model Bool Bool Bool := ⟨fun _ => true,fun _ x => x⟩
  exact Bool.false_ne_true (congrFun (h a b rfl) false)
end

section
open Science.Mediation

-- With one mediator setting, every controlled effect is natural and every total effect uses that setting.
-- probe: hk_mediator_setting
example {U X Y : Type} (m : Science.Mediation.System U X Unit Y) :
    (Controlled m ↔ Natural m) ∧ (Total m ↔ Natural m) :=
  effects_of_subsingleton m
end

section
open Ravens Ravens.Observation Nicod

-- Contraposition exchanges which instance is direct, so unrestricted transfer cannot feed back into Direct.
-- probe: hk_transfer_gap
example : Direct ravensBlack blackRaven ∧ ¬ Direct ravensBlack.contrapose blackRaven ∧
    Direct ravensBlack.contrapose whiteShoe ∧ ¬ Direct ravensBlack whiteShoe ∧
    ¬ Extends (Transfer (Direct (A := Observation))) Direct := by
  refine ⟨by simp [Direct,ravensBlack],by simp [Direct,Law.contrapose,ravensBlack],
    by simp [Direct,Law.contrapose,ravensBlack],by simp [Direct,ravensBlack],?_⟩
  intro h
  have a := h ravensBlack whiteShoe
    ⟨_,contraposition _,by simp [Direct,Law.contrapose,ravensBlack]⟩
  simp [Direct,ravensBlack] at a

-- Two weak rules can disagree on the black shoe, whereas full transfer accepts it.
-- probe: hk_black_shoe
example : Scope.Weak (matching (A := Observation)) ∧ Scope.Weak (Scope.extend (fun _ : Observation => True)) ∧
    ¬ matching ravensBlack blackShoe ∧ Scope.extend (fun _ => True) ravensBlack blackShoe ∧
    Transfer Direct ravensBlack blackShoe := by
  refine ⟨matching_properties, Scope.extend_weak _, ?_, ?_, (transfer_iff ..).mpr ?_⟩ <;>
    simp [matching,ravensBlack,Scope.extend,Law.holds]

-- Without exclusion an invariant positive rule can even accept a white raven.
-- probe: hk_permissive
example : let r : Rule Observation := fun _ _ => True
    Positive r ∧ Invariant r ∧ r ravensBlack whiteRaven ∧ ¬ ravensBlack.holds whiteRaven :=
  ⟨fun _ _ _ _ => trivial,fun _ _ _ _ => Iff.rfl,trivial,by simp [Law.holds,ravensBlack]⟩

-- A law with a positive instance but only black objects admits weak irrelevance but still has a supported noninstance under transfer.
-- probe: hk_only_black
example : let h : Law Bool := ⟨fun x => x = true,fun _ => True⟩
    Direct h true ∧ Irrelevant h matching ∧ Transfer Direct h false :=
  ⟨⟨rfl,trivial⟩,fun _ n e => n (e.mpr trivial),(transfer_iff ..).mpr (fun _ => trivial)⟩

-- Neutral evidence fits the direct rule and raises neither side despite every cell having positive mass.
-- probe: hk_shoe_update
example : let t : Confirmation.Table := ⟨1,2,2,4,by decide,by decide,by decide⟩
    Admissible t ∧ Agrees t Direct ∧ ¬ Confirmation.Raises (Confirmation.complement t) := by
  intro t
  refine ⟨all_admissible _,?_,?_⟩
  · simp [Agrees,Direct,ravensBlack,Confirmation.Raises,t]
  · unfold Confirmation.Raises t
    decide
end

section
open Ravens Ravens.Scope Ravens.Observation

-- Redistribute two shoe counts while holding the whole raven margin and both row totals fixed.
-- probe: hk_shoe_shift
example : let a : Sample := ⟨4,2,2,1,1,1,1,by decide,by decide⟩
    let b : Sample := ⟨4,1,3,1,1,1,1,by decide,by decide⟩
    RavenNeutral a ∧ RavenNeutral b ∧ Neutral blackShoe a ∧ Neutral whiteShoe a ∧
    ¬ WeakFit a ∧ WeakFit b ∧ ¬ FullFit b ∧ ¬ Neutral whiteShoe b := by
  intro a b
  simp only [full_fit_iff _,weak_fit_iff _,supports_iff,RavenNeutral,Neutral]
  unfold a b
  decide

-- The white shoe alone can raise probability even as the black raven lowers it.
-- probe: hk_shoe_only
example : let a : Sample := ⟨1,2,5,1,1,1,1,by decide,by decide⟩
    Supports a whiteShoe ∧ Confirmation.Raises (Confirmation.complement (a.table blackRaven)) ∧
    ¬ WeakFit a := by
  intro a
  simp only [weak_fit_iff _,Supports,Confirmation.Raises]
  unfold a
  decide

-- Allowing zero white-raven mass leaves the black-raven column neutral at identical raven margins.
-- probe: hk_white_raven_mass
example : let t : Confirmation.Table := ⟨1,2,1,2,by decide,by decide,by decide⟩
    t.a * (t.c + t.d) = (t.c + 0) * (t.a + t.b) ∧ ¬ Confirmation.Raises t := by
  intro t
  unfold Confirmation.Raises t
  decide

-- Retain black-shoe neutrality alone. Moving two ravens to white shoes changes the positive profile.
-- probe: hk_neutrality_deletion
example : let a : Sample := ⟨5,2,1,1,1,1,1,by decide,by decide⟩
    let b : Sample := ⟨3,2,3,1,1,1,1,by decide,by decide⟩
    Neutral blackShoe a ∧ Neutral blackShoe b ∧ RavenOnly a ∧
    ¬ RavenNeutral a ∧ Supports b whiteShoe ∧ ¬ RavenOnly b := by
  intro a b
  simp only [RavenOnly,supports_iff,Neutral,RavenNeutral]
  unfold a b
  decide
end

section
open Science.StructureFit Science.Adequacy

-- The sole reversed model fits after swapping labels but its renamed version leaves the theory.
-- probe: hk_renaming
example : Empirical network reversed ∧ ¬ Closed network reversed := by
  refine ⟨observable _ _ reversed_fit,fun h => ?_⟩
  have e := h swap (fun q => !q.2) rfl
  exact Bool.false_ne_true (congrFun e (false,false))

-- Irrespective of relabeling, the hidden true loop cannot be matched by a loopless model.
-- probe: hk_loops
example (s : Renaming network) (m : Bool × Bool → Bool) (h : loopless m) :
    rename s m (true,true) ≠ network.actual (true,true) ∧ ¬ network.observable (true,true) :=
  ⟨fun e => Bool.false_ne_true ((h (s.send true)).symm.trans e),fun n => n rfl⟩
end

section
open SocialChoice

private def commonPair : Weak.Rule Bool Bool := fun p x y => ∀ i, (p i).above x y

private theorem commonPairLaw : Weak.Admissible commonPair := by
  refine ⟨fun p => ⟨⟨commonPair p,?_,?_,?_⟩,rfl⟩,fun _ _ _ _ h => h,
    fun _ _ _ _ e _ => forall_congr' e⟩
  · exact fun x h => (p false).irrefl x (h false)
  · exact fun x y z a b i => (p i).trans x y z (a i) (b i)
  · intro x y z a
    by_cases h : x = z
    · subst z
      exact False.elim ((p true).irrefl x (a true))
    have k : x = y ∨ y = z := by cases x <;> cases y <;> cases z <;> simp_all
    rcases k with e|e
    · exact .inr (e ▸ a)
    · exact .inl (e.symm ▸ a)

-- On two alternatives unanimity can leave disagreement tied and satisfy both Arrow packages without a dictator.
-- probe: hk_binary_arrow
example : let f : Welfare Bool Bool := fun p => commonPair (fun i => Weak.embed (p i))
    (ArrowRule f ∧ ¬ Dictatorial f) ∧ (Weak.Admissible commonPair ∧ ¬ Weak.Binds commonPair) := by
  intro f
  have no : ¬ Dictatorial f := by
    rintro ⟨i,h⟩
    let p : Profile Bool Bool := binary
    have win := h p i (!i) ⟨rfl,by cases i <;> decide⟩ (!i)
    exact (show i ≠ !i by cases i <;> decide) win.1
  refine ⟨⟨Weak.restrict_rule commonPairLaw,no⟩,commonPairLaw,?_⟩
  rintro ⟨i,h⟩
  exact no ⟨i,fun p => h (fun j => Weak.embed (p j))⟩

open Condorcet Condorcet.Candidate

-- Change just the third ballot from c-a-b to a-c-b. Every candidate is still last somewhere.
-- probe: hk_no_axis
example : ∃ t : Trio Candidate, t.1 = cyclic.1 ∧ t.2.1 = cyclic.2.1 ∧
    StrictRanking (tally t) ∧ ¬ Protected t ∧ ¬ ∃ axis, Peaks axis t := by
  let p := cyclic.1.firstThree a c b
  let t : Trio Candidate := (cyclic.1,cyclic.2.1,p)
  have e : tally t = byRank rank₁ := by
    funext x y
    apply propext
    cases x <;> cases y <;> simp [t,tally,majority,cyclic,p,Ballot.firstThree,
      Ballot.raise,byRank,rank₁,rank₂]
  have n : ¬ Protected t := by
    intro h
    rcases h a b c (by decide) (by decide) (by decide) with x|x|x
    · have z := cyclic.1.triple (show a ≠ c by decide) (show c ≠ b by decide) (by decide)
      exact x p (by simp [t]) ⟨z.2.2,z.2.1⟩
    · exact x t.1 (by simp [t]) ⟨by change 1 < 2; decide,by change 0 < 2; decide⟩
    · exact x t.2.1 (by simp [t]) ⟨by change 1 < 2; decide,by change 0 < 2; decide⟩
  exact ⟨t,rfl,rfl,e.symm ▸ individual_orders.1,n,fun ⟨axis,h⟩ => n (peaks_protect axis _ h)⟩

-- A priority rule can distinguish a tie from a defeat with the same forward bit.
-- probe: hk_tied_bits
example : let t := Weak.byScore (fun _ : Bool => 0)
    let d := Weak.embed (binary true)
    let f := fun p => (Weak.priority (binary false) p).above false true
    (t.above false true ↔ d.above false true) ∧ f t ∧ ¬ f d ∧ BothBits false true f := by
  intro t d f
  exact ⟨iff_of_false (Nat.lt_irrefl _) (fun h => Bool.false_ne_true h.1),
    .inr ⟨Nat.lt_irrefl _,rfl,Ne.symm Bool.false_ne_true⟩,
    fun h => h.elim (fun a => Bool.false_ne_true a.1)
      (fun a => a.1 ⟨rfl,Bool.false_ne_true⟩),
    fun _ _ l r => or_congr l (and_congr (not_congr r) Iff.rfl)⟩

-- Even restricting the top-choice demand to the exact binary range cannot rescue the veto rule.
-- probe: hk_binary_range
example : RangeIs (fun _ => True) veto ∧ StrategyProof veto ∧ ¬ RangeTop (fun _ => True) veto := by
  have direct : Onto veto := by
    intro x
    refine ⟨fun _ => binary x,?_⟩
    cases x <;> simp [veto,binary]
  refine ⟨fun x => ⟨fun _ => direct x,fun _ => trivial⟩,veto_strategy,?_⟩
  rintro ⟨i,h⟩
  let p : Profile Bool Bool := fun j => binary (j != i)
  have win : veto p = true := by
    unfold veto
    exact ite_eq_left ⟨!i,by cases i <;> simp [p,binary]⟩
  have a := h p false trivial (by rw [win]; decide)
  simp [p,binary] at a

-- On an infinite roll unilateral reports cannot alter a tail condition, yet a simultaneous rise can undo the winner.
-- probe: hk_infinite_roll
example : ∃ f : Choice Nat Bool, StrategyProof f ∧ ¬ MonotoneChoice f :=
  infinite_separation

-- On any three-option agenda a constant choice is immune to manipulation without selecting a voter's top.
-- probe: hk_constant_choice
example {A : Type} (d : Agenda A) : let f : Choice Unit A := fun _ => d.a
    StrategyProof f ∧ ¬ Onto f ∧ ¬ ChoosesTop f ∧ ¬ Manipulable f := by
  intro f
  refine ⟨fun p _ i _ => (p i).law.irrefl _,fun h => ?_,?_,?_⟩
  · obtain ⟨_,e⟩ := h d.b
    exact d.ab e
  · rintro ⟨i,h⟩
    have a := h (fun _ => d.base.firstThree d.b d.a d.c) d.b d.ab.symm
    exact (d.base.firstThree d.b d.a d.c).law.asym (d.base.triple d.ab.symm d.ac d.bc).1 a
  · rintro ⟨p,_,i,_,h⟩
    exact (p i).law.irrefl _ h

-- The reverse monotonicity implication needs neither surjectivity, three alternatives nor a finite roll.
-- probe: hk_monotone_reverse
example {V A : Type} (f : Choice V A) (h : MonotoneChoice f) : StrategyProof f :=
  strategy_of_monotone f h
end

end PhilLibTest.HiddenKnowledge
