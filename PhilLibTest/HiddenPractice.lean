import PhilLib

/-! Tests of assumptions in action, ethics, the arts, politics and law.
Unbundled predicates below test which fields do the work. Each witness
concerns the stated reading and leaves other interpretations open. -/
namespace PhilLibTest.HiddenPractice
open PhilLib Comparison

section Plans
open Intention

-- Removing all foresight preserves adoption of both ends and means.
-- probe: hp_dark
example : ∃ p : Plan Light, Equivalent (Intended p) (Intended lamp) ∧
    ¬ Implies (Intended p) p.foreseen ∧ ¬ Implies (Intended p) p.aim := by
  let p := {lamp with foreseen := fun _ => False}
  have eqv : Equivalent (Intended p) (Intended lamp) :=
    fun d => (closure p d).trans (closure lamp d).symm
  exact ⟨p,eqv,fun h => h .illuminate (.goal _ rfl),
    fun h => (show Light.flip ≠ Light.illuminate by decide)
      (h .flip (.means ⟨rfl,rfl⟩ (.goal _ rfl)))⟩

-- A goal-free means cycle is closed on the whole domain yet adopts nothing.
-- probe: hp_cycle
example : ∃ p : Plan Unit, p.meansTo () () ∧ p.foreseen () ∧ ¬ Intended p () :=
  ⟨⟨fun _ => False,fun _ _ => True,fun _ => True⟩,trivial,trivial,
    fun h => ((action_iff _).mp ⟨(),h⟩).elim fun _ a => a⟩

-- Completion need only retain goals as intentions and close on adopted means.
-- probe: hp_finish
example {D : Type} (p q : Plan D) :
    Implies (Intended p) (Intended q) ↔ Implies p.aim (Intended q) ∧
      ∀ x y, p.meansTo x y → Intended p y → Intended q y → Intended q x :=
  preserves_iff p q

-- Pairwise agreement over an empty family fails to identify universal and possible adoption.
-- probe: hp_no_finish
example (f : Empty → Plan Unit) :
    (∀ i j, Equivalent (Intended (f i)) (Intended (f j))) ∧
    (∀ i, Intended (f i) ()) ∧ ¬ ∃ i, Intended (f i) () :=
  ⟨fun i => Empty.elim i,fun i => Empty.elim i,fun ⟨i,_⟩ => Empty.elim i⟩

-- With only one train completion its chosen service becomes required.
-- probe: hp_one_train
example : ∃ p : Prospect Journey Unit, p.prior = trip.prior ∧
    Required p (.train true) ∧ Required p .ticket ∧ Equivalent (Required p) (OpenStep p) := by
  let p : Prospect Journey Unit := ⟨trip.prior,fun _ => trip.finish true,⟨()⟩,
    fun _ => trip.goals true,fun _ => trip.choices true⟩
  exact ⟨p,rfl,fun _ => (train_iff true true).mpr rfl,
    fun _ => .means ⟨.inl rfl,rfl⟩ (.goal _ rfl),fun _ =>
      ⟨fun h => ⟨(),h ()⟩,fun ⟨_,h⟩ _ => h⟩⟩
end Plans

section HistoriesTests
open Histories

-- Quantifying over readouts recovers determination by testing the identity readout.
-- probe: hp_readout
example {H P L F A : Type} (m : Model H P L F A) :
    Deterministic m ↔ ∀ f : F → F, Settled ({m with act := f} : Model H P L F F) := by
  constructor
  · exact fun h f => fixes _ h
  · exact fun h => (settled_iff _).mp (h id)

-- A change in past labels can block a different decision without changing the policy.
-- probe: hp_past
example : Agency.Alternative Agency.openChoice ∧
    Settled (⟨id,fun _ => (),id,Agency.result Agency.openChoice⟩ : Model Bool Bool Unit Bool Bool) :=
  ⟨⟨false,by decide⟩,fixes _ (fun _ _ h => congrArg Prod.fst h)⟩

-- Determinism is stronger than required for the impossibility step.
-- probe: hp_settled
example (r : Rule) (h : Settled r.1) (a : Requires r) : ¬ Positive r :=
  fun ⟨i,b⟩ => h i (a i b)
end HistoriesTests

section Processes
open Initiation

-- Minimal exclusion only bars a mixed pair at the target.
-- probe: hp_kinds
example {A E : Type} (m : Process A E) :
    ¬ (Agent m ∧ Event m) ↔ ∀ a e, m.produces (.inl a) m.target → ¬ link m e m.target :=
  ⟨fun h a e x y => h ⟨⟨a,x⟩,e,y⟩,fun h ⟨⟨a,x⟩,e,y⟩ => h a e x y⟩

-- Allowing zero edges would put the target in its own past even without production.
-- probe: hp_empty_path
example : ∃ m : Process Unit Unit, Frame.Reach (link m) m.target m.target ∧
    ¬ Event m ∧ ¬ Source m := by
  let m : Process Unit Unit := ⟨(),fun _ _ => False⟩
  exact ⟨m,.start,fun ⟨_,h⟩ => h,fun h => ((origin_iff
    ⟨m,fun ⟨_,e⟩ => e⟩).mp h).elim fun _ a => a⟩
end Processes

section ReasonTests
open Reasons
-- Unbundle guidedCause. Only guidance on taken reasons has to be causal.
-- probe: hp_guidance
example {R : Type} (take guide cause : R → Prop) :
    Implies (fun r => take r ∧ guide r) (fun r => take r ∧ cause r) ↔
    ∀ r, take r → guide r → cause r :=
  ⟨fun h r t g => (h r ⟨t,g⟩).2,fun h r a => ⟨a.1,h r a.1 a.2⟩⟩

-- Even factive motivation does not supply favorable normative force.
-- probe: hp_against
example : ∃ m : Episode Unit, Factive m () ∧ ¬ Norm m () :=
  ⟨⟨fun _ => True,fun _ => False,fun _ => True,fun _ => True,fun _ => True,fun _ _ => trivial⟩,
    ⟨trivial,trivial,trivial⟩,fun a => a.2⟩

-- The two existential witnesses coincide on a subsingleton.
-- probe: hp_one_reason
example {R : Type} [Subsingleton R] (m : Episode R) (h : ∃ r, Norm m r) (k : ∃ r, Motive m r) :
    ∃ r, Norm m r ∧ Motive m r := by
  obtain ⟨a,b⟩ := h
  obtain ⟨x,y⟩ := k
  exact ⟨a,b,Subsingleton.elim x a ▸ y⟩

-- Covering every goal and adopted means may still explain an unintended side effect.
-- probe: hp_extra
example : ∃ e : Intention.Light → Episode Unit, (∀ d, Rationalized e d) ∧
    ¬ Equivalent (Intention.Intended Intention.lamp) (Rationalized e) := by
  obtain ⟨d,_,k⟩ := Intention.foresight_strict.converseFails
  exact ⟨fun _ => disturbance true,fun _ => ⟨(),trivial,rfl⟩,
    fun h => k ((h d).mpr ⟨(),trivial,rfl⟩)⟩
end ReasonTests

section ArtTests
open Art
-- Replace strict temporal priority by a self-link. Two recursive answers survive without a seed.
-- probe: hp_art_cycle
example : ∃ a : Archive Unit Unit Unit, (¬ ∃ w, Historical a w) ∧
    ∀ k : Prop, ∀ w, k ↔ a.seed w ∨ ∃ u, k ∧ a.proper u () ∧ a.intended w () := by
  let a : Archive Unit Unit Unit :=
    ⟨fun _ => True,fun _ => True,fun _ _ => True,fun _ => 0,fun _ => False,
      fun _ _ => True,fun _ _ => True⟩
  exact ⟨a,fun h => ((first_iff a).mp h).elim fun _ k => k,
    fun _ _ => ⟨fun h => .inr ⟨(),h,trivial,trivial⟩,fun h => h.elim False.elim fun ⟨_,k,_⟩ => k⟩⟩

-- Authorize every recorded intention. Filtering then preserves institutional and historical status.
-- probe: hp_title
example {W P M : Type} (a : Archive W P M) (s : Provenance a)
    (h : ∀ w m, a.intended w m → ∃ p, s.title p w ∧ s.plans p w m) :
    screened a s = a := by
  have eq : (fun w m => ∃ p, s.title p w ∧ s.plans p w m) = a.intended := by
    funext w m
    exact propext ⟨fun ⟨p,_,k⟩ => (s.records w m).mpr ⟨p,k⟩,h w m⟩
  unfold screened
  rw [eq]

-- Requiring conferral only on historical works removes a cell of independence.
-- probe: hp_conferral
example {W P M : Type} (a : Archive W P M)
    (h : ∀ p w, a.official p → a.confers p w → Historical a w) :
    ¬ Independent (Institutional a) (Historical a) := by
  intro i
  obtain ⟨w,⟨_,p,b,c⟩,n⟩ := i.leftOnly
  exact n (h p w b c)
end ArtTests

section TasteTests
open Taste
-- With one possible value no verdict can detect an extra category distinction.
-- probe: hp_value
example : Equivalent (Formal (V := Unit) (fun _ : Bool => ()))
    (Contextual (fun _ => ()) id) ∧ ¬ Determines (fun _ : Bool => ()) id := by
  have k (v : Bool → Unit) (x y) : v x = v y := Subsingleton.elim _ _
  exact ⟨fun v => ⟨fun _ i j _ => k v i j,fun _ i j _ => k v i j⟩,
    fun h => Bool.false_ne_true (h false true rfl)⟩

-- A shared verdict may be constant while both reports and descriptions differ.
-- probe: hp_panel
example : ∃ p : Panel Bool Bool Bool, Shared p ∧ Agrees p.verdict ∧
    ¬ Agrees p.response ∧ ¬ Agrees p.description :=
  ⟨⟨id,id,fun _ => true⟩,fun _ _ _ => rfl,fun _ _ => rfl,
    fun h => Bool.false_ne_true (h false true),fun h => Bool.false_ne_true (h false true)⟩

-- A single omitted judge suffices to break the converse on a panel of at least two.
-- probe: hp_judges
example {J : Type} (q : J → Prop) (x y : J) (n : x ≠ y) (k : ¬ q y) :
    ¬ Implies (Among (V := Prop) q) Agrees := by
  intro h
  have e := h (fun i => i = y) (fun i j a b => propext
    ⟨fun z => False.elim (k (z ▸ a)),fun z => False.elim (k (z ▸ b))⟩) x y
  exact n (e.mpr rfl)
end TasteTests

open Agency in
-- The precise obstruction is a case the sufficiency rule includes but alternatives exclude.
-- probe: hp_pap
example (eligible : Situation → Prop) :
    Conflict PAP (fun r => Implies (fun s => Unblocked s ∧ eligible s) r) ↔
      ∃ s, Unblocked s ∧ eligible s ∧ ¬ Alternative s :=
  eligible_conflict_iff eligible

open Character in
-- A single type of circumstance removes the good-episode versus general conduct separation.
-- probe: hp_character
example {C : Type} [Subsingleton C] (x : C) (p : Profile C) (h : ActsWell p x) :
    Disposed p ∧ Conforms (fun _ => True) p :=
  ⟨fun i => Subsingleton.elim x i ▸ h,fun i _ => Subsingleton.elim x i ▸ h.1⟩

open Character in
-- With no circumstances the strictness witness is impossible.
-- probe: hp_no_case
example : ¬ Strict (Disposed (C := Empty)) (Conforms (fun _ => True)) := by
  intro h
  obtain ⟨p,_,n⟩ := h.converseFails
  exact n fun i => Empty.elim i

open Consequences in
-- The tie retains the zero-fee winner. Only a larger charge creates conflict.
-- probe: hp_teaching
example (fee : Nat) : Conflict (Curriculum 0) (Curriculum fee) ↔ 2 < fee :=
  teaching_conflict_iff fee

section Objections
open Complaints
-- Equal complaints within each proposal remove every reversal and tie discrepancy.
-- probe: hp_equal_burdens
example (a b : Nat) :
    (SumBetter (a,a) (b,b) ↔ MaxBetter (a,a) (b,b)) ∧
    (MaxBetter (a,a) (b,b) ↔ a < b) := by
  simp [SumBetter, MaxBetter]
  <;> omega

-- Empty claimant populations accept everything under this rejection test.
-- probe: hp_no_complaints
example {A : Type} (c : A → Empty → Nat) (a : A) : Accept c a :=
  fun ⟨_,i,_⟩ => Empty.elim i

-- Lowering the concentrated complaint to four keeps the disagreement at the same ceiling.
-- probe: hp_concentrated
example : ∃ c : Bool → Bool → Nat, Accept c false ∧ ¬ Accept c true ∧
    Consequences.Best (welfare c 5) true ∧ ¬ Consequences.Best (welfare c 5) false := by
  let c := fun a i : Bool => if a then (if i then 4 else 0) else 3
  refine ⟨c,(matched c false).mpr ?_,fun h => h ⟨false,true,?_⟩,?_,fun h => ?_⟩
  · intro b i
    exact ⟨true,by cases b <;> cases i <;> decide⟩
  · intro j
    cases j <;> decide
  · intro j
    cases j <;> decide
  · exact (by decide : ¬ welfare c 5 true ≤ welfare c 5 false) (h true)
end Objections

section Rankings
open Consequences
-- Freeing the two coordinates restores a common optimum for the same component scores.
-- probe: hp_free_code
example : Compatible (Optimal (fun _ => True)
    (fun a : Bool => if a then 1 else 0) (fun a => if a then 0 else 2))
    (fun r => Best (fun a : Bool => if a then 1 else 0) r.1) := by
  refine ⟨(true,false),⟨trivial,?_⟩,?_⟩
  · rintro ⟨a,b⟩ _
    cases a <;> cases b <;> decide
  · intro b
    cases b <;> decide

-- A constant population size restores joint choice whenever a total optimum exists.
-- probe: hp_constant
example {A : Type} (out : A → Population.Population)
    (eq : ∀ a b, (out a).size = (out b).size) (a : A) (h : Unbeaten out Population.Total a) :
    Compatible (Act out Population.Population.welfare) (Unbeaten out Population.Average) :=
  ⟨a,(total_iff out a).mp h,(fixed out eq a).mpr ((total_iff out a).mp h)⟩
end Rankings

section Duties
open Deontic
-- An empty choice would vacuously guarantee even falsity without the existence clause.
-- probe: hp_empty_cell
example : ∃ out : Options Unit Unit, (∀ v, out () () v → False) ∧
    ¬ Ensure out () (fun _ => False) ∧ ¬ OughtControl out Eq :=
  ⟨fun _ _ _ => False,fun _ => id,fun ⟨_,⟨_,a⟩,_⟩ => a,
    fun h => ((control_iff _ _).mp h ()).elim fun _ k => k.1.elim fun _ b => b⟩

-- One dead point makes the two universal control tests coincide even with a live nonsingleton cell.
-- probe: hp_dead_control
example : ∃ out : Options Bool Unit, Equivalent (OughtControl out) (OughtImpliesCan (possible out)) ∧
    possible out true false ∧ ¬ Ensure out true (· = false) := by
  let out : Options Bool Unit := fun w _ _ => w = true
  refine ⟨out,(control_recovery out).mpr ?_,⟨(),rfl⟩,?_⟩
  · intro h
    obtain ⟨_,_,a⟩ := h false
    exact False.elim (Bool.false_ne_true a)
  · exact fun ⟨_,_,k⟩ => Bool.false_ne_true (k true rfl).symm

-- With only tautologies the ability transfer can miss disjoint ideal and feasible rows.
-- probe: hp_vocabulary
example : ∃ f i : Relation Bool, Frame.Serial f ∧ Frame.Serial i ∧
    (∀ p : Intension Bool, Valid p → Entails (Box i p) (Diamond f p)) ∧ ¬ OughtImpliesCan f i := by
  refine ⟨Eq,fun x y => x ≠ y,fun x => ⟨x,rfl⟩,
    fun x => ⟨!x,by cases x <;> decide⟩,fun _ v w _ => ⟨w,rfl,v w⟩,?_⟩
  intro h
  obtain ⟨v,e,n⟩ := (ability_iff _ _).mp h false
  exact n e

-- Necessity of a common point at a single world requires just the ideal-row predicate.
-- probe: hp_row
example {W : Type} (f i : Relation W) (w : W) :
    (∀ p, Box i p w → Diamond f p w) ↔ Diamond f (i w) w :=
  ⟨fun h => h _ (fun _ a => a),fun ⟨v,a,b⟩ _ k => ⟨v,a,k v b⟩⟩

-- The contradiction uses feasibility only at the conjunction of this particular pair.
-- probe: hp_pair
example {A : Type} (o : Code A) (h : Dilemma o) (agg : Agglomerates o) :
    ∃ p q, o p ∧ o q ∧ o (fun a => p a ∧ q a) ∧ ¬ ∃ a, p a ∧ q a := by
  obtain ⟨p,q,a,b,_,_,n⟩ := h
  exact ⟨p,q,a,b,agg p q a b,n⟩

-- A single option cannot support incompatible individually possible requirements even at a dead end.
-- probe: hp_one_act
example {A : Type} [Subsingleton A] (o : Code A) : ¬ Dilemma o := by
  rintro ⟨p,q,_,_,⟨a,x⟩,⟨b,y⟩,n⟩
  exact n ⟨a,x,Subsingleton.elim b a ▸ y⟩

-- Actual violation and a duty to go alone exclude detachment for the violation.
-- probe: hp_failure
example {W : Type} (r : W → W → Nat) (w : W) (go : Intension W)
    (ideal : Box (Best r) go w) (fails : ¬ go w) : ¬ DetachAt r w (fun x => ¬ go x) := by
  obtain ⟨v,h⟩ := Counterfactual.closest_nonempty r w (fun _ => True) ⟨w,trivial⟩
  exact fun d => (detach_iff r w _).mp d fails v h (ideal v h)

-- Singletons suffice for the unrestricted test. One live optimum need not be the actual point.
-- probe: hp_singleton
example {W : Type} (r : W → W → Nat) (w : W) :
    DetachAt r w (· = w) ↔ ∀ p, DetachAt r w p :=
  ⟨fun h => (unrestricted_iff w r).mpr ((detach_iff r w _).mp h rfl),fun h => h _⟩
end Duties

section DistributionTests
open Distribution
-- Without an increasing scale, natural subtraction erases a larger loss to the better off.
-- probe: hp_truncation
example : ∃ f : Nat → Nat, UnitTransfers 2 (Additive f) ∧ ¬ Diminishing 2 f := by
  let f := fun n : Nat => 3 - n*n
  refine ⟨f,?_,fun h => (by decide : ¬ (f 2 - f 1 < f 1 - f 0)) (h 0 1 (by decide) (by decide))⟩
  intro i j a b
  have : i = 0 := by omega
  have : j = 1 := by omega
  subst i j
  unfold Additive
  decide

-- At equal individual levels both distributive ranks and strict Pareto reduce to one comparison.
-- probe: hp_diagonal
example (a b : Nat) :
    (Leximin (a,a) (b,b) ↔ Total (a,a) (b,b)) ∧
    (Pareto (a,a) (b,b) ↔ Maximin (a,a) (b,b)) ∧
    (Maximin (a,a) (b,b) ↔ Total (a,a) (b,b)) := by
  simp [Leximin,Maximin,Total,sum,worst,best,Pareto]
  <;> omega

-- Every increasing scale agrees with both rankings on equal allocations within its bound.
-- probe: hp_bounded
example {n : Nat} (f : Scale n) (x y : Nat) (a : x ≤ n) (b : y ≤ n) :
    Additive f.val (x,x) (y,y) ↔ y < x := by
  change f.val y + f.val y < f.val x + f.val x ↔ _
  rcases Nat.lt_trichotomy x y with h|h|h
  · have := f.property x y h b
    omega
  · subst x
    omega
  · have := f.property y x h a
    omega

-- One aligned equal-sum improvement suffices for incompatibility, without a global transfer principle.
-- probe: hp_balanced
example (r : SocialChoice.Preference Allocation)
    (h : r (1,1) (0,2)) : ¬ SumIndifference r :=
  fun indifferent => indifferent (1,1) (0,2) rfl h

-- Proposal anonymity closes the comparison gap caused by crossings.
-- probe: hp_crossing
example (r : SocialChoice.Preference Allocation) (h : AnonymousProposal r) :
    NoCrossing r ↔ PigouDalton r := anonymous_transfer ⟨r,h⟩
end DistributionTests

section Harm
open DoubleEffect
-- A side effect suffices to block intentional means even if the permission test fails.
-- probe: hp_harm
example {D : Type} (m : Case D) (s : Side m) : ¬ m.plan.meansTo m.harm m.good :=
  fun e => s (.means e (.goal _ m.aims))

-- Equating all mediators with adopted means loses a cell even before proportionality is considered.
-- probe: hp_mediator
example {D : Type} (m : Case D) (h : m.mediates m.harm m.good → m.plan.meansTo m.harm m.good)
    (s : Side m) : Direct m :=
  fun k => s (.means (h k) (.goal _ m.aims))

-- All four permission conditions can vary independently on the same two descriptions.
-- probe: hp_four
example (eligible side direct proportionate : Prop) :
    ∃ m : Case Bool, (m.eligible ↔ eligible) ∧ (Side m ↔ side) ∧ (Direct m ↔ direct) ∧
      (m.proportionate ↔ proportionate) := by
  refine ⟨{routes (¬ side) (¬ direct) proportionate with eligible},Iff.rfl,?_,?_,Iff.rfl⟩
  · exact (routes_side (¬ side) (¬ direct) proportionate).trans Classical.not_not
  · simp [Direct,routes]

-- Allowing just one episode makes common victim sufficient without any assumptions on victims.
-- probe: hp_episode
example {D V E : Type} [Subsingleton E] (m : Involvement D V E) :
    DirectAgency m ↔ CommonVictim m := by
  refine ⟨common _,?_⟩
  rintro ⟨i,j,_,h,k⟩
  exact ⟨i,h,Subsingleton.elim j i ▸ k⟩

-- If strategic injury always mediates the good, the original compatibility is lost.
-- probe: hp_strategic
example {D V E : Type} (m : Involvement D V E)
    (h : DirectAgency m → m.mediates m.harm m.good) (p : Permitted m.toCase) :
    ¬ DirectAgency m := fun a => p.2.2.1 (h a)
end Harm

section Numbers
open Population
-- A single added life reverses the two rankings exactly in the interval above the charge and below the mean.
-- probe: hp_interval
example (p : Population) (a c : Nat) :
    Critical c (extend p a) p ∧ Average p (extend p a) ↔ c < a ∧ a * p.size < p.welfare :=
  and_congr (critical_addition p a c) (average_decline p a)

-- Equal positive sizes exclude conflict with either total or average, for every charge.
-- probe: hp_fixed
example (c : Nat) (p : Fixed) : Critical c p.val.1 p.val.2 ↔ Average p.val.1 p.val.2 :=
  (fixed_critical c p).trans (fixed_average p).symm

-- The charge cancels within each size. Uniform agreement across sizes forces a zero charge.
-- probe: hp_charge
example (c : Nat) :
    (∀ x y, Critical c x y ↔ Total x y) ↔ c = 0 := by
  constructor
  · intro k
    apply Nat.eq_zero_of_not_pos
    intro pos
    obtain ⟨x,y,a,b⟩ := (critical_total_reversal_iff c).mpr pos
    exact Nat.lt_asymm a ((k y x).mp b)
  · rintro rfl x y
    exact zero_critical (x,y)

-- Redistributing within a fixed aggregate can change leximin while leaving both population tests tied.
-- probe: hp_aggregate
example (c : Nat) : Distribution.Leximin (1,1) (0,2) ∧
    ¬ Average (ofTwo (1,1)) (ofTwo (0,2)) ∧ ¬ Critical c (ofTwo (1,1)) (ofTwo (0,2)) :=
  ⟨.inl (by unfold Distribution.Maximin; decide),Nat.lt_irrefl _,Nat.lt_irrefl _⟩

open Complaints in
-- If only one side has a member, abandoning that side is rejected by the peak test itself.
-- probe: hp_vacant
example : ∃ c : Bool → Unit → Nat, Accept c true ∧ ¬ Accept c false := by
  let c := fun b : Bool => fun _ : Unit => if b then 0 else 1
  exact ⟨c,(matched _ _).mpr (fun _ _ => ⟨(),Nat.zero_le _⟩),
    fun h => h ⟨true,(),fun _ => Nat.zero_lt_one⟩⟩

open Complaints in
-- The strict gap depends exactly on unequal group size in the occupied equal-loss model.
-- probe: hp_sizes
example (r : Rescue) : Strict (Count r) (Accept (loss r)) ↔ r.size true ≠ r.size false :=
  rescue_strict_iff r
end Numbers

section Votes
open SocialChoice SocialChoice.Sen SocialChoice.Sen.RightsScope SocialChoice.Condorcet
open SocialChoice.Condorcet.Candidate
-- Retaining only asymmetry permits the book votes, protected pairs and unanimity at once.
-- probe: hp_cycle_votes
example : ∃ r, Asymmetric r ∧ Unanimous (byRank rank₁) (byRank rank₃) r ∧
    Decisive (byRank rank₁) b c r ∧ Decisive (byRank rank₃) a c r ∧ ¬ Viable r := by
  let p : Profile := (⟨_,individual_orders.1⟩,⟨_,individual_orders.2.2⟩)
  have d := (least_relation p (required p)).mpr (fun _ _ => id)
  exact ⟨_,required_asymmetric p,d.1,d.2.1,d.2.2,fun h => book_unsafe (viable_safe p ⟨_,h,d⟩)⟩

-- Safety is exactly viability of the least required relation, with no completion choice.
-- probe: hp_least
example (p : Profile) : Viable (required p) ↔ Safe p :=
  ⟨fun h => viable_safe p ⟨_,h,(least_relation p _).mpr (fun _ _ => id)⟩,required_viable p⟩

-- Every single safe profile admits a strict independent rule on its singleton domain.
-- probe: hp_one_profile
example (p : Profile) (s : Safe p) : AdmitsIIA StrictRanking (fun q => q = p) := by
  refine (strict_domains _).mpr ⟨fun _ e => e.symm ▸ s,?_⟩
  intro q eq v ev _ ha hb
  subst q v
  exact p.1.property.asym ha.2 hb.1

-- The incompatible chains require the protected comparisons but no Pareto edges.
-- probe: hp_rights
example (f : Rule) (rank : Ranks Safe f) (rights : RespectsRights Safe f) : ¬ IIA Safe f := by
  intro iia
  apply safety_not_coherent
  rintro p hp q hq same ⟨ac,cb⟩ ⟨bc,ca⟩
  exact (rank q hq).asym ((iia p hp q hq a b same).mp
    ((rank p hp).trans ((rights p hp).2.1 ac) ((rights p hp).1.2 cb)))
    ((rank q hq).trans ((rights q hq).1.1 bc) ((rights q hq).2.2 ca))

-- Weakening the output standard preserves all other requirements on this entire domain.
-- probe: hp_incomplete
example : Acceptable Viable Safe required ∧ IIA Safe required ∧ ¬ Ranks Safe required := by
  have ok (p : Profile) := (least_relation p _).mpr (fun _ _ => id)
  exact ⟨fun p h => ⟨required_viable p h,ok p⟩,required_iia _,
    fun h => strict_iia_conflict.incompatible ⟨required,fun p s => ⟨h p s,ok p⟩,required_iia _⟩⟩
end Votes

open UniversalLaw in
-- In the same borrowing menu a tie suffices for a shared policy.
-- probe: hp_borrow
example (u : Bool → Nat) :
    Conflict (fun a => Viable (borrowing a)) (Consequences.Best u) ↔ u false < u true :=
  borrowing_conflict_iff u

section Statutes
open Statute

-- If the available questions are insensitive to the reading, distinct methods agree on them.
-- probe: hp_language
example : (∀ q : Bool → Prop, (q false ↔ q true) → (Secure purpose q ↔ Secure intent q)) ∧
    ¬ Implies purpose.val intent.val ∧ ¬ Compatible purpose.val intent.val := by
  refine ⟨fun q h => ⟨?_,?_⟩, fun h => Bool.false_ne_true (h true rfl).symm,?_⟩
  · rintro k r (hr : r = false)
    subst r
    exact h.mpr (k true rfl)
  · rintro k r (hr : r = true)
    subst r
    exact h.mp (k false rfl)
  · rintro ⟨b,h,k⟩
    exact Bool.false_ne_true (Eq.trans (Eq.symm k) h)

-- An empty set of readings supports both verdicts under the same universal test.
-- probe: hp_empty_reading
example : ∃ readings : Bool → Prop, (∀ r, readings r → purpose.val r) ∧
    (∀ r, readings r → intent.val r) :=
  ⟨fun _ => False,fun _ => False.elim,fun _ => False.elim⟩

-- For nested methods, strictness requires and is guaranteed by at least one excluded reading.
-- probe: hp_narrow
example {R : Type} (m n : Method R) (h : Implies n.val m.val) :
    Strict (Secure m) (Secure n) ↔ Separates m.val n.val :=
  narrowing_iff m n h
end Statutes

section Sources
open Recognition

-- Agreement on enactments leaves the two tests free to disagree elsewhere.
-- probe: hp_outside
example : ∃ s : System Bool, Equivalent s.source (Incorporated s) ∧
    Equivalent (Incorporated s) (Authority s) ∧ ¬ Equivalent s.qualifies (fun n => ¬ s.grave n) ∧
    (∃ n, s.source n) := by
  refine ⟨⟨fun b => b = true,fun b => b = true,fun _ => False⟩,
    fun _ => ⟨fun h => ⟨h,h⟩,And.left⟩,fun _ => ⟨fun h => ⟨h.1,id⟩,fun h => ⟨h.1,h.1⟩⟩,
    fun e => Bool.false_ne_true ((e false).mpr id),true,rfl⟩

-- Source authority strictly narrows the source test precisely with both a defeated and a surviving rule.
-- probe: hp_rules
example {N : Type} (s : System N) :
    Strict (Authority s) s.source ↔ (∃ n, s.source n ∧ s.grave n) ∧ (∃ n, Authority s n) :=
  authority_strict_iff s

-- Eliminating collateral demands restores one direction and eliminating prohibitions restores the other.
-- probe: hp_bars
example {N : Type} (s : System N) (c : Circumstances N) :
    ((∀ n, ¬ c.collateral n) → Implies (Required s c) (Authority s)) ∧
    ((∀ n, ¬ c.barred n) → Implies (Authority s) (Required s c)) :=
  ⟨fun h n p => p.1.resolve_right (h n),fun h n p => ⟨.inl p,h n⟩⟩
end Sources

section Standards
open NormEmbedding

-- Empty states accept every sentence, so adding them preserves consequence.
-- probe: hp_empty_live
example {F N : Type} (s : ManyValued.Sequent (F ⊕ N)) :
    AtStates s ↔ ∀ live, (∀ p, p ∈ s.premises → Accept live p) → Accept live s.conclusion :=
  ⟨fun h l k w hw => h l ⟨w,hw⟩ k w hw,fun h l _ => h l⟩

-- One matching standard per world suffices despite correlation between worlds and standards.
-- probe: hp_correlated
example : ∃ live : Point Unit Unit → Prop,
    Equivalent (factual (update live (.atom (.inr ())))) (factual live) ∧
    ∃ a b, live a ∧ live b ∧ ¬ live (a.1,b.2) := by
  let live : Point Unit Unit → Prop := fun w => w.1 () → w.2 ()
  exact ⟨live,(factual_iff () live).mpr (fun _ _ => ⟨fun _ => True,fun _ => trivial,trivial⟩),
    (fun _ => True,fun _ => True),(fun _ => False,fun _ => False),id,id,fun h => h trivial⟩

-- Detachment survives a strictly more permissive embedded reading.
-- probe: hp_embed
example : ∃ a b : Bool → Prop,
    (∀ q : Bool → Prop, ∀ w, a w → (b w → q w) → q w) ∧ Separates b a ∧ (∃ w, a w) :=
  ⟨fun w => w = true,fun _ => True,fun _ _ _ h => h trivial,⟨false,trivial,Bool.false_ne_true⟩,true,rfl⟩
end Standards

section Claims
open MoralClaims

-- Without soundness, total belief reports need not have any apt subject matter.
-- probe: hp_unsound
example : ∃ (m : Practice Bool Unit) (apt : Unit → Prop), Cognitive m ∧ ¬ (∀ a, apt a) ∧
    ¬ (∀ s a b, m.verdict s a = some b → apt a) :=
  ⟨constant,fun _ => False,⟨fun _ => trivial,fun _ _ => ⟨true,rfl⟩⟩,
    fun h => h (),fun h => h true () true rfl⟩

-- On a singleton state space actual errors already give global bivalence.
-- probe: hp_single
example {S A : Type} [Subsingleton S] (m : Speech S A) :
    ActualError m → Error m.data := by
  intro e
  refine ⟨⟨fun a => (e.1 a).2,fun s a => ⟨false,?_⟩⟩,e.2⟩
  rw [Subsingleton.elim s m.data.actual]
  exact e.2 a

-- A gap alone does not rule out a successful claim about a different act.
-- probe: hp_gap
example : ∃ m : Speech Unit Bool, Propositional m ∧ Gap m ∧ Success m.data :=
  ⟨⟨⟨(),fun _ b => if b then some true else none,fun _ => True,fun _ => False⟩,
    fun _ => True,fun _ _ _ _ => trivial⟩,fun _ => ⟨trivial,trivial⟩,⟨false,trivial,rfl⟩,true,rfl⟩

-- Remove the last claim and purity, cognitive status and error coexist.
-- probe: hp_no_claims
example : ∃ m : Practice Unit Empty, Pure m ∧ Cognitive m ∧ Error m ∧ ¬ Minimal m := by
  let m : Practice Unit Empty := ⟨(),fun _ _ => none,fun _ => False,fun _ => False⟩
  have c : Cognitive m := ⟨fun e => (nomatch e),fun _ e => nomatch e⟩
  exact ⟨m,⟨fun e => (nomatch e),fun _ => id,fun _ _ => rfl⟩,c,⟨c,fun e => nomatch e⟩,
    fun h => by obtain ⟨e,_⟩ := h.2; cases e⟩

-- At the actual state alone, failure and uniform falsity agree under totality.
-- probe: hp_actual
example {S A : Type} (m : Practice S A) (h : ∀ a, ∃ b, m.verdict m.actual a = some b) :
    ¬ Success m ↔ ∀ a, m.verdict m.actual a = some false :=
  no_success_iff m h

-- Invariance adds nothing on a singleton state space.
-- probe: hp_invariant
example {S A : Type} [Subsingleton S] (m : Practice S A) : Robust m ↔ Minimal m :=
  ⟨And.left,fun h => ⟨h,fun s t => congrArg m.verdict (Subsingleton.elim s t)⟩⟩

-- Believing and expressing an attitude are jointly realizable even with invariant verdicts.
-- probe: hp_both
example : ∃ m : Practice Bool Unit, Expressive m ∧ Robust m :=
  ⟨report (fun _ => true) True,fun _ => trivial,⟨⟨fun _ => trivial,fun _ _ => ⟨true,rfl⟩⟩,(),rfl⟩,
    fun _ _ => rfl⟩
end Claims

section Policies
open Fairness Distribution

-- Liberty alone suffices against its loss even if opportunity also fails on the winning side.
-- probe: hp_priority
example : ∃ a b : Scheme, ¬ Eligible a ∧ Beats a b ∧ Total b.goods a.goods :=
  ⟨⟨True,False,(0,0)⟩,⟨False,True,(3,3)⟩,fun e => e.2,.inl ⟨trivial,id⟩,by simp [Total,sum]⟩

-- At a tied minimum the equal option remains selectable beside an unequal one.
-- probe: hp_tied
example : ∃ b : Scheme, Eligible b ∧ b.goods.1 ≠ b.goods.2 ∧ Total b.goods baseline.goods ∧
    Chosen (fun x => x = baseline ∨ x = b) baseline := by
  let b : Scheme := ⟨True,True,(1,3)⟩
  refine ⟨b,⟨trivial,trivial⟩,by decide,by simp [Total,sum,b,baseline],.inl rfl,?_⟩
  rintro y (rfl | rfl) <;> simp [b,baseline,Beats,Eligible,Maximin,worst]

-- Restricting feasible allocations to a small range leaves schedules unidentified outside it.
-- probe: hp_income
example : ∃ c : Conversion, c.1 ≠ c.2 ∧
    ∀ p : Allocation, p.1 ≤ 1 → p.2 ≤ 1 → (Same c p ↔ p.1 = p.2) := by
  refine ⟨(id,fun x => min x 1),fun e => ?_,fun p _ b => ?_⟩
  · have h := congrFun e 2
    exact (by decide : (2:Nat) ≠ min 2 1) h
  · change p.1 = min p.2 1 ↔ _
    rw [Nat.min_eq_left b]
end Policies

section Titles
open Title

-- Even with a sound origin and a fixed final holder, changing only the license defeats title.
-- probe: hp_license
example {P : Type} (x y : P) : ∃ a b : History P, a.origin ∧ b.origin ∧
    holder a = holder b ∧ Valid a ∧ ¬ Valid b := by
  refine ⟨⟨x,True,[⟨x,y,True⟩]⟩,⟨x,True,[⟨x,y,False⟩]⟩,trivial,trivial,rfl,
    (path_iff _ _ _ _).mpr ⟨trivial,⟨rfl,trivial,trivial⟩,rfl⟩,?_⟩
  exact fun v => ((path_iff _ _ _ _).mp v).2.1.2.1

-- Resetting title by fresh acquisition at the same endpoint escapes the restriction to appends.
-- probe: hp_reset
example {P : Type} (h : History P) : ∃ k : History P, holder k = holder h ∧ Valid k :=
  ⟨⟨holder h,True,[]⟩,rfl,.acquire trivial⟩

-- Without a viable alternative the universal title test and agreement on holders hold vacuously.
-- probe: hp_no_history
example {P : Type} (x : P) : ∃ e : History P → Prop,
    (∀ h k, e h → Valid h → e k → Valid k → holder h = holder k) ∧
    (∀ h, e h → Valid h → Entitled h.claimant h.origin h.log x) ∧
    ¬ (∃ h, e h ∧ Valid h ∧ Entitled h.claimant h.origin h.log x) :=
  ⟨fun _ => False,fun _ _ f => f.elim,fun _ f => f.elim,fun ⟨_,f,_⟩ => f⟩

-- With only one possible holder, broadening an inquiry cannot separate the two tests.
-- probe: hp_owner
example {P : Type} [Subsingleton P] (i : Inquiry P) :
    Equivalent (Secure i) (Possible i) :=
  (agreement_iff_unique i).mpr fun _ _ _ _ _ _ => Subsingleton.elim _ _
end Titles

section Citizens
open Civic SocialChoice.Sen

-- Empty citizenship makes all schemes satisfy even nonempty basic lists.
-- probe: hp_no_citizens
example {L : Type} (b : L → Prop) (s : Empty → L → Prop) :
    Civic.Scheme b s ∧ ∃ p, (∀ j, s j = p) ∧ ∀ l, b l → p l :=
  ⟨⟨fun i => (nomatch i),fun i => (nomatch i)⟩,b,fun i => (nomatch i),fun _ => id⟩

-- With two citizens one pair already tests common support.
-- probe: hp_two
example {R : Type} (s : Bool → R → Prop) :
    (∀ i j, ∃ r, s i r ∧ s j r) ↔ Common s := by
  refine ⟨fun h => ?_,fun ⟨r,h⟩ i j => ⟨r,h i,h j⟩⟩
  obtain ⟨r,a,b⟩ := h false true
  exact ⟨r,fun i => by cases i <;> assumption⟩

-- With only one available reason, individual witnesses guarantee a common one.
-- probe: hp_reason
example {C : Type} (s : C → Unit → Prop) : Overlap s ↔ Common s :=
  ⟨fun h => ⟨(),fun i => by obtain ⟨⟨⟩,a⟩ := h i; exact a⟩,fun ⟨r,h⟩ i => ⟨r,h i⟩⟩

-- The impossibility on rankings survives any constitutional component, including a failed guarantee.
-- probe: hp_polity
example (p : Polity) : LewdRight p.2 → PrudeRight p.2 → ¬ Pareto p.2 :=
  fun l r a => rights_conflict.incompatible ⟨p.2,⟨l,r⟩,a⟩
end Citizens

end PhilLibTest.HiddenPractice
