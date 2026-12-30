import PhilLib

/-! Local changes to the backgrounds of comparisons. -/
namespace PhilLibTest.PracticalLimits
open PhilLib Comparison

section Possibility
open Ontological Frame
variable {W : Type} {R : Relation W}

-- Each successor can reach each other one, possibly through other worlds.
-- probe: stable_conflict
example (w : W) :
    Conflict (fun p : {q // Stable R q} => Diamond R p.val w)
      (fun p => Diamond R (fun v => ¬ p.val v) w) ↔
    (∃ x, R w x) ∧ ∀ x y, R w x → R w y → Reach R x y :=
  premises_conflict_iff w

-- probe: cycle
example : ∃ R : Relation Bool, Frame.Serial R ∧ ¬ Frame.Euclidean R ∧
    ∀ p w, Diamond R p w ↔ Box R p w := by
  refine ⟨fun x y => y = !x, fun x => ⟨!x,rfl⟩,?_,?_⟩
  · exact fun h => (by decide : true ≠ !true) (h false true true rfl rfl)
  · intro p w
    constructor
    · rintro ⟨v,rfl,pv⟩ y rfl
      exact pv
    · exact fun h => ⟨!w,rfl,h _ rfl⟩

-- probe: row_unanimity
example (p : Intension W) (w : W) :
    ((Diamond R p w ↔ Box R p w) ↔
      (Diamond R (fun v => ¬ p v) w ↔ Box R (fun v => ¬ p v) w)) ∧
    ((Diamond R p w ↔ Box R p w) ↔
      (∃ x, R w x) ∧ ∀ x y, R w x → R w y → (p x ↔ p y)) :=
  possibility_necessity_iff p w

-- probe: possible_actual
example (w : W) :
    (∀ p, Stable R p → (Diamond R p w ↔ p w)) ↔
      (∃ x, R w x) ∧ ∀ x, R w x → Reach R x w :=
  stable_forward_iff w

-- probe: negative_actual
example (w : W) :
    (∀ p, Stable R p → (Diamond R (fun x => ¬ p x) w ↔ ¬ p w)) ↔
      ∃ x, R w x ∧ Reach R x w :=
  stable_reverse_iff w

end Possibility

section Choices
open Newcomb Newcomb.Act

-- Even a tie admits a joint recommendation extending both strict parts.
-- probe: threshold_exact
example (p : Problem) :
    Conflict (fun r : {r : Act → Act → Prop // ∀ a b, r a b → ¬ r b a} =>
        ∀ x y, CDT p x y → r.val x y) (fun r => ∀ x y, EDT p x y → r.val x y) ↔
    AboveThreshold p :=
  recommendation_conflict_iff p

-- probe: opposite_acts
example (p : Problem) : ∃ r : Act → Act → Prop, (∀ a, ¬ r a a) ∧
    (∀ x y, CDT p x y → r x y) ∧ (∀ x y, EDT p x y → r x y) := by
  refine ⟨Ne,fun _ h => h rfl,?_,?_⟩ <;> rintro x _ h rfl <;> exact Nat.lt_irrefl _ h
end Choices

section UrnTests
open Decision Decision.Urn Decision.Urn.Color

-- probe: urn_pair
example (r : Ranking Color) (ban : r (ticket red 1) (ticket black 1) →
    ¬ r (ticket black 1) (ticket red 1)) (sure : SureThing r) : ¬ Ellsberg r :=
  fun h => ban ((sure (· != yellow) (bet red) (bet black)
    (fun _ => 0) (fun _ => 1)).mp h.1) h.2

-- Inequality of payouts on red gives a symmetric, irreflexive joint model.
-- probe: urn_joint
example : ∃ r : Ranking Color, (∀ f, ¬ r f f) ∧ SureThing r ∧ Ellsberg r := by
  refine ⟨fun f g => f red ≠ g red,fun _ h => h rfl,?_,?_⟩
  · intro e f g c d
    cases a : e red <;> simp [paste,a]
  · exact ⟨by decide, by decide⟩
end UrnTests

section Support
open Ravens Confirmation
-- probe: white_shoe
example (t : Table) :
    (Conflict (fun r => Positive r ∧ ContrapositiveInvariant r) (Agrees t) ↔ ¬ Raises t) ∧
    (¬ Raises t → Compatible Positive (Agrees t) ∧ Compatible ContrapositiveInvariant (Agrees t)) :=
  Nicod.white_shoe_conflict_iff t

-- probe: strict_direct
example {A : Type} (h : Law A) :
    Strict (Nicod.Direct h) (Nicod.Transfer Nicod.Direct h) ↔
    (∃ x, Nicod.Direct h x) ∧ (∃ y, ¬ h.antecedent y) := by
  constructor
  · intro s
    obtain ⟨y,a,b⟩ := s.converseFails
    exact ⟨s.witness,y,fun yes => b ⟨yes,(Nicod.transfer_iff h y).mp a yes⟩⟩
  · rintro ⟨⟨x,p⟩,y,n⟩
    exact Nicod.strict h x y p n

-- probe: transfer_scope
example : ∃ h : Law Unit, Trilemma Positive Invariant (Irrelevant h) ∧
    Compatible (fun r => Positive r ∧ ContrapositiveInvariant r) (Irrelevant h) := by
  let h : Law Unit := ⟨fun _ => False,fun _ => True⟩
  exact ⟨h,pointwise_trilemma h () id, matching,
    ⟨matching_properties.1,matching_properties.2.1⟩,fun _ _ m => m.mpr trivial⟩

-- probe: matching_deletions
example : ∃ h : Law Unit, (∃ r, Positive r ∧ ¬ Implies (matching h) (r h)) ∧
    ∃ r, ContrapositiveInvariant r ∧ ¬ Implies (matching h) (r h) := by
  let h : Law Unit := ⟨fun _ => False,fun _ => False⟩
  exact ⟨h,⟨Nicod.Direct,fun _ _ a b => ⟨a,b⟩,fun f => (f () Iff.rfl).1⟩,
    fun _ _ => False,fun _ _ => Iff.rfl,fun f => f () Iff.rfl⟩
end Support

section Science
open Ravens Ravens.Scope Ravens.Observation Confirmation

-- Same population, no fixed raven frequency. A neutral black shoe can coexist with a confirming white shoe.
-- probe: two_shoes
example : ∃ s : Sample, ¬ RavenNeutral s ∧ Supports s whiteShoe ∧
    ¬ Raises (complement (s.table blackShoe)) ∧ Neutral blackShoe s ∧ ¬ RavenOnly s := by
  let s : Sample := ⟨5,3,4,1,1,1,1,by decide,by decide⟩
  refine ⟨s,?_,?_,?_,?_,fun r => r.2.2 ((supports_iff s whiteShoe).mpr (by decide))⟩
  · unfold RavenNeutral; decide
  · rw [supports_iff]; decide
  · unfold Raises; decide
  · unfold Neutral; decide

-- The proposed H row after selection has no positive mass in this sample.
-- probe: lost_row
example : ∃ s : Sample, s.yesWhiteShoe = 0 ∧ ¬ Supports s whiteShoe ∧
    ¬ ∃ t : Table, t.a = s.yesWhiteShoe ∧ t.b = 0 := by
  refine ⟨⟨1,1,0,1,1,1,1,by decide,by decide⟩,rfl,?_,?_⟩
  · rw [supports_iff]; decide
  · rintro ⟨t,ha,hb⟩
    have h := t.hypothesis
    rw [ha,hb] at h
    exact Nat.lt_irrefl 0 h

open PhilLib.Science.Mediation in
-- probe: mediator_response
example {U X Z Y : Type} (m : System U X Z Y)
    (insensitive : ∀ u x y, m.outcome u y (m.mediator u x) = m.outcome u y (m.mediator u y)) :
    Total m ↔ Natural m := by
  rw [← reduced_iff m]
  unfold PhilLib.Science.Graph.Direct reduced Natural
  exact exists_congr fun u => exists_congr fun x => exists_congr fun y => by
    dsimp
    rw [insensitive u x y]

open PhilLib.Science.Adequacy in
-- probe: fit_exact
example {Q : Type} (i : Inquiry Q Bool) (d e : Q → Prop) :
    Implies (Fits i d) (Fits i e) ↔ ∀ q, e q → d q := by
  classical
  refine ⟨?_,domain i d e⟩
  intro h q a
  apply Classical.byContradiction
  intro outside
  let m := fun x => if x = q then !(i.actual x) else i.actual x
  obtain ⟨f,rfl',fit⟩ := h (fun v => v = m)
    ⟨m,rfl,fun x dx => by simp [m,show x ≠ q from fun t => outside (t ▸ dx)]⟩
  have bad := fit q a
  rw [rfl'] at bad
  cases t : i.actual q <;> simp [m,t] at bad
end Science

section Other
open Evil Confirmation in
-- probe: residual_variation
example : (∃ m : Alternatives, ¬ Neutral m ∧ Specific m ∧ Against (pooled m)) ∧
    (∃ m : Alternatives, Specific m ∧ ¬ Against (pooled m)) ∧
    ∃ m : Alternatives, Against (pooled m) ∧ ¬ Specific m :=
  ⟨⟨contest true true,by unfold Neutral; decide,(contest_iff true true).1.mpr rfl,(contest_iff true true).2.mpr rfl⟩,
    rival_independent.leftOnly,rival_independent.rightOnly⟩

open Prevention in
-- probe: no_split
example {E A : Type} (m : Menu E A) (e : E) :
    Uniform m e ↔ ¬ ∃ a b, m.available e a ∧ m.available e b ∧ ¬ m.harm e a ∧ ¬ m.loss e b := by
  constructor
  · rintro h ⟨a,b,f,g,n,k⟩
    exact h.elim (fun l => k (l b g)) (fun r => n (r a f))
  · intro no
    by_cases all : ∀ a, m.available e a → m.loss e a
    · exact .inl all
    · right
      intro a f
      exact Classical.byContradiction fun n => all fun b g =>
        Classical.byContradiction fun k => no ⟨a,b,f,g,n,k⟩

open Cosmological in
-- probe: empty_explanation
example : ∃ a : Account Empty, PSR a ∧ Founded a ∧ ¬ ∃ x, Root a x ∧ ¬ a.contingent x :=
  ⟨⟨fun _ _ => False,fun _ => False,fun _ => 0⟩, fun x => Empty.elim x,
    ⟨fun x => Empty.elim x⟩,fun ⟨x,_⟩ => Empty.elim x⟩
end Other

section ComplaintsTests
open Complaints
-- probe: missed_peak
example : ∃ (c : Bool → Bool → Nat) (top : Bool → Bool) (a : Bool),
    (∀ b, c a (top a) ≤ c b (top b)) ∧ ¬ Accept c a := by
  let c := fun x i : Bool => if x && i then 1 else 0
  exact ⟨c,fun _ => false,true,fun _ => Nat.zero_le _,fun h => h ⟨false,true,fun i => by cases i <;> decide⟩⟩

-- Saturating subtraction can turn a larger complaint into a tie.
-- probe: clipped
example : ∃ c : Bool → Bool → Nat, Consequences.Best (welfare c 1) true ∧
    c false true + c false false < c true true + c true false := by
  refine ⟨fun a _ => if a then 2 else 1,?_,by decide⟩
  intro a
  cases a <;> decide
end ComplaintsTests

section Codes
open Consequences

-- probe: coupled
example : ∃ (ok : Code Bool → Prop) (u v : Bool → Nat) (r : Code Bool),
    Optimal ok u v r ∧ Net ok u v (fun _ => 0) r ∧
    ¬ Best u r.1 ∧ ¬ LocalNet u (fun _ => 0) r.1 := by
  obtain ⟨⟨r,h⟩,_,k⟩ := uniform_conflict
  have n := fun a => k ⟨r,h,a⟩
  exact ⟨_,_,_,r,h,⟨h.1,fun s e => Nat.add_le_add_right (h.2 s e) 0⟩,n,
    fun a => n (fun b => a b)⟩

-- probe: unequal_costs
example : ∃ (u v : Bool → Nat) (fee : Code Bool → Nat) (r : Code Bool),
    Optimal (fun _ => True) u v r ∧ ¬ Net (fun _ => True) u v fee r := by
  refine ⟨fun _ => 0,fun _ => 0,teach 1,(true,false),⟨trivial,fun _ _ => Nat.le_refl _⟩,?_⟩
  exact fun h => (by decide : ¬ (0+0+1 ≤ 0+0+0)) (h.2 (true,true) trivial)

-- probe: different_sizes
example : (∃ a, Act menu Population.Population.welfare a ∧ ¬ Unbeaten menu Population.Average a) ∧
    ∃ a, Unbeaten menu Population.Average a ∧ ¬ Act menu Population.Population.welfare a := by
  obtain ⟨⟨a,h⟩,⟨b,k⟩,n⟩ := welfare_conflict
  exact ⟨⟨a,h,fun g => n ⟨a,h,g⟩⟩,b,k,fun g => n ⟨b,g,k⟩⟩

-- probe: no_permission
example : Extensional (id : Unit → Unit) (fun _ => False) ∧
    ¬ ∃ v, Equivalent (fun _ => False) (Act (id : Unit → Unit) v) :=
  ⟨fun _ _ _ => rfl,fun ⟨_,h⟩ => (h ()).mpr (fun _ => Nat.le_refl _)⟩
end Codes

section LotteryTests
open Decision
-- probe: flat_scale
example : ∃ (u : Nat → Nat) (p q : Lottery Nat), ¬ EU u p q ∧
    EU (fun x => 0 * u x + 1) p q := by
  refine ⟨id,sure 0,sure 1,?_⟩
  unfold EU
  decide

-- probe: uneven_pool
example : ∃ p q r : Lottery Nat, EU id p q ∧ ¬ EU id (pool p r) (pool q r) := by
  refine ⟨sure 1,⟨[1,1],by decide⟩,sure 0,?_⟩
  unfold EU
  decide

-- probe: scale_only
example {W X : Type} {Ω : Credence.Space W} {z o : X} (u : Scale z o)
    (m : Scores Ω z o) (b : W → Nat) (k : Nat) (pos : 0 < k)
    (scale : ∀ f, k * m.score f = weighted Ω u.u b f) (f g : W → X) :
    m.score g ≤ m.score f ↔ weighted Ω u.u b g ≤ weighted Ω u.u b f := by
  rw [← scale, ← scale, Nat.mul_le_mul_left_iff pos]
end LotteryTests

section Equality
open Distribution

-- probe: tied_worst
example (x y : Allocation) :
    (Maximin x y ↔ Leximin x y) ↔ (worst x = worst y → best x ≤ best y) := by
  unfold Leximin Maximin
  omega

-- probe: directed_swap
example (r : SocialChoice.Preference Allocation)
    (swap : ∀ x y, sum x = sum y → worst y < worst x → r x.swap y → r x y) :
    NoCrossing r ↔ PigouDalton r := by
  constructor
  · intro h x y eq improve
    rcases aligned_or_swap x y with a|b
    · exact h x y eq improve a
    · apply swap x y eq improve
      apply h _ _ _ _ b
      · simpa [sum,Nat.add_comm] using eq
      · simpa [worst,Nat.min_comm] using improve
  · exact fun h x y e g _ => h x y e g

open Fairness in
-- probe: ineligible
example : ∃ x : Scheme, ¬ Eligible x ∧ ¬ Beats x x ∧ Chosen (fun y => y = x) x := by
  let x : Scheme := ⟨False,True,(1,1)⟩
  have n : ¬ Beats x x := by simp [Beats,x,Eligible]
  exact ⟨x,fun h => h.1,n,rfl,fun _ e => e.symm ▸ n⟩

open Fairness in
-- probe: choice_reverse
example (menu : Scheme → Prop) (x : Scheme) (a : menu x) (c : Eligible x)
    (g : ∀ y, menu y → Eligible y → worst y.goods ≤ worst x.goods) : Chosen menu x :=
  (feasible_iff (menu := menu) ⟨x,a,c⟩ x).mpr ⟨a,c,g⟩
end Equality

section Agency
open DoubleEffect

-- probe: injury
example : ∃ m : Case Bool, m.eligible ∧ Side m ∧ m.proportionate ∧ ¬ Permitted m :=
  ⟨routes False True True,trivial,(routes_side ..).mpr id,trivial,
    fun h => h.2.2.1 ⟨rfl,rfl,trivial⟩⟩

-- probe: local_victim
example {D V E : Type} (m : Involvement D V E)
    (same : ∀ e f, m.victim e = m.victim f → m.strategic e → m.contributes f → e = f) :
    DirectAgency m ↔ CommonVictim m := by
  refine ⟨common m,?_⟩
  rintro ⟨e,f,h,s,c⟩
  exact ⟨e,s,(same e f h s c).symm ▸ c⟩

-- probe: agency_unrestricted
example : Independent (DirectAgency (D := Bool) (V := Unit) (E := Bool))
    (fun m => Direct m.toCase) := by
  obtain ⟨⟨⟨a,h,k⟩,⟨b,i,j⟩⟩,⟨c,l,n⟩,⟨d,u,v⟩⟩ := agency_independent
  exact ⟨⟨⟨a.val,h,k⟩,⟨b.val,i,j⟩⟩,⟨c.val,l,n⟩,d.val,u,v⟩
end Agency

section Size
open Population
-- The displayed c > 1 in the original reversal uses a one-person extension.
-- probe: critical_exact
example (c : Nat) : Reversal Total (Critical c) ↔ 0 < c :=
  critical_total_reversal_iff c

-- probe: larger_exact
example (c : Nat) :
    Strict (fun p : Larger => Critical c p.val.1 p.val.2)
      (fun p => Total p.val.1 p.val.2) ↔ 0 < c :=
  larger_critical_total_iff c
end Size

section MindTests
open Exclusion in
-- probe: exceptions
example {K : Type} (permit : K → K → Prop) :
    Strict Exclusive (Defeasible permit) ↔ ∃ x y, x ≠ y ∧ permit x y ∧ permit y x := by
  constructor
  · intro h
    obtain ⟨e,d,n⟩ := h.converseFails
    apply Classical.byContradiction
    intro none
    exact n (fun x y a b => Classical.byContradiction fun ne =>
      none ⟨x,y,ne,d x y a b ne,d y x b a (Ne.symm ne)⟩)
  · rintro ⟨x,y,n,a,b⟩
    exact permission_strict n a b

open FolkTheory in
-- probe: empty_names
example : ∃ t : Theory Empty Unit, (∀ n, Refers n t) ∧ ¬ UniqueRealization t :=
  ⟨⟨fun _ => False,fun _ => True⟩,fun n => Empty.elim n,fun h => h.1.elim fun _ e => e⟩

open FolkTheory in
-- probe: anchored_tuple
example {N D : Type} (n : N) (t : Theory N D)
    (anchor : ∀ f g, t.realizes f → t.realizes g → f n = g n → f = g) :
    JointRefers n t ↔ Refers n t := by
  refine ⟨fun h => (all_iff n t).mp h n,?_⟩
  rintro ⟨d,h,k⟩
  exact (joint_iff n t).mpr ⟨h,fun f g a b => anchor f g a b ((k f a).trans (k g b).symm)⟩

open Machine in
-- probe: role_exact
example {S I O R : Type} (a : Implementation S I O R) :
    Implies (Functional (M := R) a) Multiple ↔ Multiple a.role :=
  ⟨fun h => h a.role (Determines.refl _),many a⟩

open MindBody in
-- probe: split_kinds
example : LocalRealized splitKinds (fun _ => ()) ∧ LocalLaws splitKinds id ∧
    ¬ LocalLaws splitKinds (fun _ => ()) ∧ ¬ Determines (fun _ : Bool => ()) id := by
  refine ⟨(single_iff _).mpr split_realized,?_,no_uniform,fun h => Bool.false_ne_true (h _ _ rfl)⟩
  intro x p _ b
  refine ⟨some x,⟨x,rfl⟩,?_⟩
  intro y e
  change y = x at e
  subst y
  exact ⟨fun _ => b,fun _ => .inr rfl⟩
end MindTests

section ActionTests
open Histories in
-- probe: coarse_acts
example : ∃ m : Binary, Settled m ∧ ¬ Deterministic m ∧
    ∃ i j, access m i j ∧ m.act (m.future i) = m.act (m.future j) ∧ m.future i ≠ m.future j :=
  ⟨branches id (fun _ => true),fun _ ⟨_,_,n⟩ => n rfl,
    fun h => Bool.false_ne_true (h false true rfl),false,true,rfl,rfl,Bool.false_ne_true⟩

open Histories Agency in
-- probe: ownership
example (owns : Attribution) :
    Strict (fun s => OwnSource owns s ∧ Alternative (branches id (result s)) s.decision)
      (OwnSource owns) ↔
    (∃ s, OwnSource owns s ∧ Alternative (branches id (result s)) s.decision) ∧
      ∃ s, OwnSource owns s ∧ ¬ Alternative (branches id (result s)) s.decision := by
  constructor
  · intro h
    obtain ⟨s,a,b⟩ := h.converseFails
    exact ⟨h.witness,s,a,fun p => b ⟨a,p⟩⟩
  · rintro ⟨a,s,h,n⟩
    exact ⟨fun _ => And.left,⟨s,h,fun p => n p.2⟩,a⟩

open Initiation in
-- probe: relay
example : ∃ m : Process Unit Bool, Source m ∧ ¬ Agent m ∧ Event m := by
  obtain ⟨m,h,n⟩ := direct_strict.converseFails
  exact ⟨m,h,n,Classical.byContradiction fun no => n ((origin_iff ⟨m,no⟩).mp h)⟩

open Intention in
-- probe: means_closure
example {D : Type} (p : Plan D) (q : D → Prop) :
    Implies (Intended p) q ↔ Implies p.aim q ∧
    ∀ d e, p.meansTo d e → Intended p e → q e → q d := by
  constructor
  · intro h
    exact ⟨fun d a => h d (.goal d a),fun d _ m i _ => h d (.means m i)⟩
  · rintro ⟨a,k⟩ d i
    induction i with
    | goal x hx => exact a x hx
    | means m h ih => exact k _ _ m h ih

open Reasons in
-- probe: mixed_motives
example : Rationalized (fun _ : Unit => casesFour) () ∧ Explained (fun _ : Unit => casesFour) () ∧
    ∃ r, Causal casesFour r ∧ ¬ Motive casesFour r :=
  ⟨⟨(true,true),trivial,rfl⟩,⟨(true,true),trivial,trivial⟩,
    (true,false),⟨trivial,trivial⟩,fun m => Bool.false_ne_true m.2⟩
end ActionTests

section Rights
open SocialChoice SocialChoice.Sen SocialChoice.Sen.RightsScope
open SocialChoice.Condorcet SocialChoice.Condorcet.Candidate

-- Both forced chains use personal decisions. Neither uses unanimity.
-- probe: remove_pareto
example : Trilemma (Ranks Safe) (RespectsRights Safe) (IIA Safe) := by
  obtain ⟨⟨f,r,h⟩,⟨g,rankG,bg⟩,⟨k,s,t⟩,_⟩ := safe_trilemma
  refine ⟨⟨f.val,r,h⟩,⟨g.val,rankG,bg⟩,⟨k.val,s,t⟩,?_⟩
  intro rule ranks rights iia
  apply safety_not_coherent
  rintro p dp q dq same ⟨ac,cb⟩ ⟨bc,ca⟩
  obtain ⟨lp,pp⟩ := rights p dp
  obtain ⟨lq,pq⟩ := rights q dq
  exact (ranks q dq).asym
    ((iia p dp q dq a b same).mp ((ranks p dp).trans (pp.1 ac) (lp.2 cb)))
    ((ranks q dq).trans (lq.1 bc) (pq.2 ca))

-- probe: viable_escape
example : AdmitsIIA Viable Safe := (viable_domains _).mpr (fun _ => id)
end Rights

section Maxims
open UniversalLaw

-- probe: trust_population
example {I : Type} (need : I → Prop) :
    Viable (loan need) ↔ (¬ ∃ i, need i) ∨ ∃ j, ¬ need j := by
  constructor
  · intro h
    by_cases e : ∃ i, need i
    · exact .inr ((trust_iff ⟨need,e⟩).mp h)
    · exact .inl e
  · rintro (n|s) i a
    · exact False.elim (n ⟨i,a⟩)
    · exact s

-- probe: futile
example : ∃ m : Maxim Unit, ¬ SelfDefeat m ∧ ¬ Viable m :=
  ⟨⟨fun _ => True,fun _ _ => False⟩,fun ⟨_,_,a,_⟩ => a,fun h => h () trivial⟩
end Maxims

open NormEmbedding in
-- probe: standard_witness
example {F N : Type} (n : N) (worlds : (F → Prop) → Prop) (norms : (N → Prop) → Prop) :
    Equivalent (factual (update (fun w => worlds w.1 ∧ norms w.2) (.atom (.inr n))))
      worlds ↔ ((∃ f, worlds f) → ∃ s, norms s ∧ s n) := by
  constructor
  · rintro h ⟨f,a⟩
    obtain ⟨s,⟨_,b⟩,k⟩ := (h f).mpr a
    exact ⟨s,b,k⟩
  · exact fun h f => ⟨fun ⟨_,a⟩ => a.1.1,fun a => (rectangular n worlds norms (h ⟨f,a⟩) f).mpr a⟩

end PhilLibTest.PracticalLimits
