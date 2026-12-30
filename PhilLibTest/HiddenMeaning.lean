import PhilLib.Language.Boundaries
import PhilLib.Language.Character
import PhilLib.Language.Descriptions
import PhilLib.Language.DescriptionSyntax
import PhilLib.Language.Externalism
import PhilLib.Language.FirstOrderBridge
import PhilLib.Language.FixedPointTruth
import PhilLib.Language.Implicature
import PhilLib.Language.InferentialRole
import PhilLib.Language.MaterialInference
import PhilLib.Language.PartialDesignation
import PhilLib.Language.Projection
import PhilLib.Language.ProjectionOrders
import PhilLib.Language.ProjectionSyntax
import PhilLib.Language.RevisionTruth
import PhilLib.Language.SecondaryImplicature
import PhilLib.Language.SpeechActs
import PhilLib.Language.Support
import PhilLib.Language.Tarski
import PhilLib.Language.Transmission
import PhilLib.Language.Truth
import PhilLib.Language.TruthConditions
import PhilLib.Language.TruthSupport
import PhilLib.Language.Uptake
import PhilLib.Language.Vagueness
import PhilLib.Mind.CoCauses
import PhilLib.Mind.Elimination
import PhilLib.Mind.Exclusion
import PhilLib.Mind.Global
import PhilLib.Mind.Identity
import PhilLib.Mind.JointReference
import PhilLib.Mind.RealizationLaws
import PhilLib.Mind.Roles
import PhilLib.Mind.WorldLabels
import PhilLib.PhilosophyOfMathematics.Access
import PhilLib.PhilosophyOfMathematics.Calculus
import PhilLib.PhilosophyOfMathematics.Positions
import PhilLib.PhilosophyOfMathematics.Practice
import PhilLib.PhilosophyOfMathematics.Predecessor
import PhilLib.PhilosophyOfMathematics.Witnesses
import PhilLib.Religion.Cosmological
import PhilLib.Religion.Design
import PhilLib.Religion.Evil
import PhilLib.Religion.Indifference
import PhilLib.Religion.Ontological
import PhilLib.Religion.Prevention

/-! Local variations on the assumptions used in meaning, mind, mathematics and religion.
These examples test particular choices of domain, representation and strength of premises.
They make no general claim of minimality. -/

namespace PhilLibTest.HiddenMeaning

open PhilLib PhilLib.Comparison PhilLib.Language

section Reference

-- Adding an unmentioned object makes the representing predicate nonunique, still excluding recognition.
-- probe: hm_guise
example :
    let d := fun g : Venus.Guise => some (Venus.denote g)
    let p := fun x : Option Unit => x = some ()
    let q := fun _ : Option Unit => True
    p ≠ q ∧ (∀ g, p (d g) ↔ q (d g)) ∧
      ¬ ∃ r : Option Unit → Prop, ∀ g, Venus.recognized g ↔ r (d g) := by
  intro d p q
  refine ⟨fun h => ?_, fun _ => iff_true_intro rfl, ?_⟩
  · have e : (none : Option Unit) = some () := Eq.mpr (congrFun h none) trivial
    cases e
  · rintro ⟨r,h⟩
    have no := (h .evening).mpr ((h .morning).mp rfl)
    cases no

-- A one-step series forces a common cut even when predicates vary elsewhere.
-- probe: hm_cut
example (p : Bool → Nat → Prop) (ends : ∀ w, p w 0 ∧ ¬ p w 1) :
    (∀ w, ¬ Vagueness.Tolerant 1 (p w)) ∧ ∃ i, i < 1 ∧ ∀ w, p w i ∧ ¬ p w (i+1) :=
  ⟨fun w h => (ends w).2 (h 0 (by decide) (ends w).1), 0, by decide, ends⟩

open Character

-- Empty worlds cannot erase speaker distinctions, while empty contexts erase failure of directness.
-- probe: hm_empty_context
example :
    let t := speaker (W := Empty) (id : Bool → Bool)
    Direct t ∧ RigidAtUse t ∧ ¬ Constant t ∧ (∀ u : Term Empty Bool Bool, Direct u) :=
  ⟨fun c => ⟨c,rfl⟩, fun _ w => (nomatch w),
    fun h => Bool.false_ne_true (Contribution.object.inj (h false true)), fun _ c => nomatch c⟩

-- Context-independent sentences recover universal truth under full coverage.
-- probe: hm_diagonal
example (s : Sentence Bool Bool) (h : Constant s) (a : AtUse id s) : Everywhere s :=
  fun c w => (show s w = s c from h w c) ▸ a w

-- Two bearers already give a gap for every predicate, including a constant one.
-- probe: hm_plural
example (G : Bool → Prop) : ¬ The (fun _ => True) G ∧
    ¬ (presupposing (fun _ => True) G).Defined := by
  apply gap
  rintro ⟨_, _, u⟩
  exact Bool.false_ne_true ((u false trivial).trans (u true trivial).symm)

-- One test predicate in one direction detects every change from a fixed bearer.
-- probe: hm_scope
example (a : Description Bool Bool) :
    (a.Dicto a.condition → a.Re true a.condition) ↔ Rigid a.bearer :=
  a.single_test_iff_rigid true

open Monadic

-- Multiple candidates defeat both embedded polarities and survive arbitrary binary expansions.
-- probe: hm_syntax_gap
example (R : Unit → Bool → Bool → Prop) :
    let I := fun (_ _ : Bool) => True
    holds Bool I (.neg (description true false false)) ∧
      ¬ holds Bool I (description true false true) ∧
      ¬ FO.holds Bool (expandRelations I R) (intoFO Unit (description true false false)) := by
  intro I
  have no (G : Bool → Prop) : ¬ The (I true) G := by
    rintro ⟨_, _, u, _⟩
    exact Bool.false_ne_true ((u false trivial).trans (u true trivial).symm)
  exact ⟨fun h => no _ ((positive_iff _ _ I).mp h), fun h => no _ ((narrow_iff _ _ I).mp h),
    fun h => no (I false) ((relational_description true false _).mp h)⟩

-- A single individual permits the dependent witness to be reused uniformly.
-- probe: hm_dependent
example (I : Bool → Unit → Prop) (R : Unit → Unit → Unit → Prop)
    (h : FO.holds Unit (expandRelations I R) (dependent ())) :
    FO.holds Unit (expandRelations I R) (uniform ()) := by
  obtain ⟨y, hy⟩ := (orders I R ()).2.mp h ()
  exact (orders I R ()).1.mpr ⟨y, fun _ => hy⟩

open Externalism

-- Extension agreement just for state duplicates with equal meaning suffices to refute internalism.
-- probe: hm_twins
example {X I M E : Type} (p : Profile X I M E) (a : Twins p)
    (h : ∀ x y, p.state x = p.state y → p.meaning x = p.meaning y →
      p.extension x = p.extension y) : Variation p ∧ ¬ Internal p := by
  obtain ⟨x, y, s, n⟩ := a
  have d : p.meaning x ≠ p.meaning y := fun e => n (h x y s e)
  exact ⟨⟨x, y, s, d⟩,fun i => d (i x y s)⟩

-- A common evaluation world blocks descriptive twins without requiring rigid meanings.
-- probe: hm_worlds
example : let t : Term Bool Bool Bool := fun _ => .description Description.varies
    ¬ RigidAtUse t ∧ Fixes (lexical (fun _ => ()) (fun _ => true) t) ∧
      ¬ Twins (lexical (fun _ => ()) (fun _ => true) t) := by
  intro t
  exact ⟨fun h => Bool.false_ne_true (h true false true), fun _ _ _ => rfl,
    fun ⟨_, _, _, n⟩ => n rfl⟩

end Reference

section Alternatives

open Implicature

-- Dropping the inhabited field permits both belief and denial, even for the competing scales.
-- probe: hm_inhabited
example : let live : Intension Outcome := fun _ => False
    Entails live someDo ∧ Entails live allDo ∧ Entails live (fun w => ¬ allDo w) ∧
      Entails live (fun w => ¬ someNotAll w) :=
  ⟨fun _ e => e.elim, fun _ e => e.elim, fun _ e => e.elim, fun _ e => e.elim⟩

-- A mixed view is unsettled even though it meets the weak condition.
-- probe: hm_split
example : Weak allDo unsure ∧ ¬ Settled allDo unsure := by
  have no : Weak allDo unsure := fun h => Bool.false_ne_true (h one (.inl rfl) false)
  exact ⟨no, fun h => h.elim no uncertainty.2.1⟩

-- A particular strong denial may be correct despite excluding actuality.
-- probe: hm_factive
example : Strong (fun _ => False) (certain true) ∧
    ¬ (certain true).possible false ∧ Strong (fun w => w = false) (certain true) :=
  ⟨fun _ _ => id, Bool.false_ne_true, fun _ h e => Bool.false_ne_true (e.symm.trans h)⟩

open SpeechActs

-- If belief already covers relevant alternatives, knowledge and belief license the same choices.
-- probe: hm_norms
example (m : Gettier.Model Bool) (w : Bool)
    (cover : ∀ u, m.relevant w u → m.belief w u) (p : Intension Bool)
    (A : Intension Bool → Prop) :
    Choice p A (KnowledgeTest m w) ↔ Choice p A (BeliefTest m w) := by
  have e : KnowledgeTest m w = BeliefTest m w := by
    funext q
    exact propext ⟨fun h => h.1, fun b => ⟨b, fun u a => b u (cover u a)⟩⟩
  rw [e]

end Alternatives

section Roles

open InferentialRole

-- A transitive but nonreflexive practice has identical profiles without mutual permission.
-- probe: hm_preorder
example : let r : Relation Bool := fun _ _ => False
    (∀ a b c, r a b → r b c → r a c) ∧
    (∀ x, r x false ↔ r x true) ∧ (∀ x, r false x ↔ r true x) ∧
    Entails (fun x => r x false) (fun x => r x true) ∧ ¬ r false true :=
  ⟨fun _ _ _ e => e.elim, fun _ => Iff.rfl, fun _ => Iff.rfl, fun _ => id, id⟩

-- Restricting to one world still identifies distinct formulas under semantic rather than copying rules.
-- probe: hm_roles
example (w : Bool) :
    let p : ManyValued.Formula Bool := .atom true
    let q := ManyValued.Formula.conj p p
    let v := fun f (_ : Unit) => TruthConditions.content readings f w
    p ≠ q ∧ SameTruth (TruthConditions.content readings) (p,q) ∧
      SameRole (semantic v) (p,q) := by
  intro p q v
  have a : SameTruth (TruthConditions.content readings) (p,q) :=
    fun _ => ⟨fun h => ⟨h,h⟩,And.left⟩
  refine ⟨?_, a, (semantic_iff v _).mpr (fun _ => a w)⟩
  unfold q p
  intro h
  cases h

open MaterialInference MaterialInference.Letter

-- With premises included but no composition, two one-step rules outrun direct consequence.
-- probe: hm_closure
example :
    let gives := fun (Γ : Letter → Prop) p =>
      Γ p ∨ (Γ a ∧ p = b) ∨ (Γ b ∧ p = c)
    (∀ T, Implies (gives T) T → T a → T c) ∧ ¬ gives (fun p => p = a) c := by
  intro gives
  refine ⟨fun T h u => h c (.inr (.inr ⟨h b (.inr (.inl ⟨u,rfl⟩)),rfl⟩)), ?_⟩
  simp [gives]

-- Removing one trigger restores unary generation for all conclusions in this model.
-- probe: hm_singleton
example (Γ : Letter → Prop) (h : ¬ Γ b) (x : Letter) (e : paired.gives Γ x) :
    (generated (unary paired)).gives Γ x :=
  ⟨x, e.resolve_right (fun r => h r.2.1), (singles x x).mpr rfl⟩

end Roles

section Names

open PartialDesignation

-- The same true predicate passes guarded evaluation but fails required evaluation.
-- probe: hm_absent
example : let b := fun w : Bool => if w then some () else none
    let r : Relation Bool := fun _ _ => True
    Stable r b ∧ Guarded r b true (fun _ _ => True) ∧ ¬ Required r b true (fun _ _ => True) :=
  ⟨fun _ _ _ _ _ _ _ => rfl, fun _ _ _ _ => trivial, fun h => by
    obtain ⟨_, e, _⟩ := h false trivial
    cases e⟩

-- For two worlds even one cross-world edge suffices to recover rigidity of total names.
-- probe: hm_edges
example (f : Bool → Bool) (h : Stable (fun x y => x = true ∧ y = false) (some ∘ f)) :
    Rigid f := by
  have e := h true false ⟨rfl,rfl⟩ _ _ rfl rfl
  intro x y
  cases x <;> cases y <;> first | rfl | exact e | exact e.symm

end Names

section ProjectionChecks

open Projection ProjectionOrders

-- A gap before a false conjunct forces exactly one order and exposes extra negated support.
-- probe: hm_orders
example : let v := (missing, assertion False)
    let i := input (fun _ : Unit => v) ()
    ¬ (weak v).Defined ∧ ¬ Forward v ∧ Backward v ∧ Settled v ∧
      ¬ (eval i (.neg (pair true))).positive ∧ (parallel i (.neg (pair true))).positive := by
  intro v i
  have no : ¬ missing.Defined := fun h => h.elim id id
  exact ⟨fun h => no ((weak_iff v).mp h).1, fun h => no ((middle_iff v).mp h).1,
    .inr (.inl id), .inr (.inr id), fun h => h.elim id And.left, .inr id⟩

-- A vacuous restriction on a description can disappear after an initial denial.
-- probe: hm_description_order
example (G : Unit → Prop) : let d := presupposing (fun _ => False) G
    Forward (assertion False, d) ∧ ¬ Forward (d, assertion False) :=
  ⟨.inr (.inl id), fun h => (gap G (fun ⟨_, e, _⟩ => e)).2 ((middle_iff _).mp h).1⟩

-- Constant inputs suffice for uniformity on any inhabited context.
-- probe: hm_adaptive
example (v : Inputs) (c : Intension Bool) (a : c true)
    (h : Symmetric (input (fun _ => v)) (pair true) c) :
    Uniform (fun _ => v) c := by
  obtain ⟨b, e⟩ := (adaptive _ _).mp h true a
  exact ⟨b, (projection_iff _ _ _).mpr (fun _ _ => e)⟩

-- Two probe frames suffice without quantifying over arbitrary substitutions.
-- probe: hm_frames
example (v : Bool → PartialTruth) (p q : Formula Bool)
    (a : (eval v p).positive ↔ (eval v q).positive)
    (b : (eval v (.neg p)).positive ↔ (eval v (.neg q)).positive) :
    Interchangeable v (p,q) := by
  apply (substitution_iff _ _).mpr
  change (eval v p).negative ↔ (eval v q).negative at b
  cases e : eval v p
  cases f : eval v q
  rw [e,f] at a b
  simp only at a b
  simp only [propext a, propext b]

-- Opposite licensing verdicts can have identical empty updates.
-- probe: hm_updates
example : let v := fun (_ : Unit) (a : Bool) => if a then missing else assertion False
    let c := fun _ : Unit => True
    ¬ Licensed v (pair true) c ∧ Licensed v (pair false) c ∧
      ∀ w, ¬ update v c (pair true) w ∧ ¬ update v c (pair false) w := by
  intro v c
  exact ⟨fun h => (h.1 () trivial).elim id id, ⟨fun _ _ => .inr id, fun _ h => h.2.elim⟩,
    fun _ => ⟨fun h => h.2.1, fun h => h.2.1⟩⟩

end ProjectionChecks

section Revision

open RevisionTruth FixedPointTruth TruthConditions

-- Hold the name fixed and vary only the initial hypothesis. Agreement can lack a common deadline.
-- probe: hm_fixed_name
example : ∃ t : Scheme Unit Nat, Agreed t 0 ∧ ¬ Uniform t 0 :=
  agreed_without_uniform

-- No proposed stage settles every grounded report, even for a single fixed starting hypothesis.
-- probe: hm_delay
example (k : Nat) : Grounded reports k ∧ ¬ (stage reports k k).pos ∧
    ¬ run reports (fun _ => False) k k ∧ run reports (fun _ => False) (k+1) k :=
  ⟨(grounded_iff _ _).mpr ⟨k+1, .inl ((report_stage _ _).mpr (Nat.lt_succ_self _))⟩,
    fun h => Nat.lt_irrefl _ ((report_stage _ _).mp h),
    fun h => Nat.lt_irrefl _ ((report_revision _ _).mp h),
    (report_revision _ _).mpr (Nat.lt_succ_self _)⟩

-- A truth teller admits opposite transparent crisp assignments at every stage.
-- probe: hm_teller
example (k : Nat) : let s : Scheme Unit Unit := ⟨fun _ => True, fun _ => says ()⟩
    Transparent s (crisp ∘ fun _ => True) ∧ Transparent s (crisp ∘ fun _ => False) ∧
      run s (fun _ => True) k () ∧ ¬ run s (fun _ => False) k () := by
  intro s
  exact ⟨fun _ => rfl, fun _ => rfl, (retains s rfl _ k).mpr trivial, (retains s rfl _ k).mp⟩

-- Uniform revision need not settle at stage zero or add even negative support to the least value.
-- probe: hm_excluded
example : ¬ run exampleScheme (fun _ => False) 0 .excluded ∧
    (∀ h, run exampleScheme h 1 .excluded) ∧ Truth.Gap (least exampleScheme .excluded) :=
  ⟨id, fun h => Classical.em (h .liar), fun a => excluded_case.2 (.inl a),
    fun b => excluded_case.2 (.inr b)⟩

-- Classical support at the liar alone blocks even local transparency.
-- probe: hm_denial
example (v : RevisionTruth.Name → ManyValued.Value)
    (h : ManyValued.Allows .classical (v .liar)) :
    jump exampleScheme v .liar ≠ v .liar :=
  fun e => Truth.liar_trilemma.impossible _ e h.2 h.1

end Revision

section Secondary

open Implicature SecondaryImplicature

-- An unfiltered self-alternative precludes primary compliance but cannot defeat choice.
-- probe: hm_relevance
example : Choice someDo (fun q => q = someDo) (Believes (certain one)) ∧
    ¬ Primary someDo (fun q => q = someDo) (certain one) := by
  refine ⟨⟨?_, ?_⟩, fun h => h.2 _ rfl h.1⟩
  · rintro _ rfl
    exact ⟨true,rfl⟩
  · rintro _ rfl h
    exact (h.2 h.1).elim

-- Removing one rival permits strong denial while the same primary state faces both rivals.
-- probe: hm_cover
example : Primary someDo (fun q => q = allDo ∨ q = someNotAll) unsure ∧
    Secondary someDo (fun q => q = someNotAll) someNotAll := by
  refine ⟨⟨uncertainty.1.1, ?_⟩, (SecondaryImplicature.singleton _ _).mpr
    ⟨both, ⟨true,trivial⟩, fun h => h.2 (fun _ => trivial)⟩⟩
  rintro q (rfl | rfl)
  · exact uncertainty.1.2 _ (.inl rfl) competitors.1
  · exact uncertainty.1.2 _ (.inr rfl) competitors.2

-- Two singleton options on three worlds permit joint denial, while two worlds already block it.
-- probe: hm_cover3
example :
    let a := fun q : Intension (Fin 3) => ∃ i, i ≠ (2 : Fin 3) ∧ q = fun w => w = i
    (∃ s, Primary (fun _ => True) a s ∧ ∀ q, a q → Strong q s) ∧
      ¬ Secondary (fun _ => True) (fun q : Intension Bool => ∃ i, q = fun w => w = i)
        (fun w => w = true) := by
  intro a
  have yes : ∀ q, a q → Strong q (certain 2) := by
    rintro _ ⟨i,n,rfl⟩ _ e k
    exact n (k.symm.trans e)
  refine ⟨⟨certain 2,⟨fun _ _ => trivial,fun q e => strong_weak q _ (yes q e)⟩,yes⟩,?_⟩
  intro h
  obtain ⟨w, _, b, c⟩ := ((consistency_iff _ _ _).mp h).2 (fun w => w = false) ⟨false,rfl⟩
  cases w
  · exact c rfl
  · exact b rfl

end Secondary

section Acts

open SpeechActs

-- Losing ability defeats both directives even with authority and actual performance.
-- probe: hm_authority
example : let s := { directive True true with hearerCan := fun _ => False }
    s.authority ∧ Satisfied s ⟨.command,done⟩ ∧
      ¬ Felicitous s ⟨.request,done⟩ ∧ ¬ Felicitous s ⟨.command,done⟩ :=
  ⟨trivial, rfl, fun h => h.2.1, fun h => h.2.1.1⟩

-- Agreement on the performed action fails to identify the two attitude predicates.
-- probe: hm_promise
example : let s := { undertaking False true with intends := fun p => ¬ p true }
    (Sincere s ⟨.assertion,done⟩ ↔ Sincere s ⟨.promise,done⟩) ∧
      Satisfied s ⟨.promise,done⟩ ∧ ¬ Equivalent s.believes s.intends :=
  ⟨⟨False.elim, fun h => h rfl⟩, rfl, fun h => (h (fun _ => False)).mpr id⟩

-- Serial alternatives alone can support belief and relevant truth while missing actuality.
-- probe: hm_reflexive
example : let r : Relation Bool := fun _ u => u = true
    Frame.Serial r ∧ Box r done false ∧ ¬ TruthTest false done ∧
      (∀ m : Gettier.Model Bool, m.belief false false → BeliefTest m false done → False) :=
  ⟨fun _ => ⟨true,rfl⟩, fun _ h => h, Bool.false_ne_true,
    fun _ e b => Bool.false_ne_true (b false e)⟩

open Uptake

-- With no live interpretation, universal recognition fails to imply retention.
-- probe: hm_hearing_empty
example (x : Move Bool) : let live := fun _ : Move Bool => False
    (∀ m, live m → m = x) ∧ ¬ live x := ⟨fun _ e => e.elim, id⟩

-- A hearer can instead get the force right and the content wrong despite full felicity.
-- probe: hm_content
example :
    let h : Hearing Bool := ⟨directive True true, ⟨.command,done⟩,
      fun m => m = ⟨.command, fun _ => False⟩, _, rfl⟩
    Conditions h ∧ Certain h ∧ ForceKnown h ∧ ¬ Recognized h := by
  intro h
  refine ⟨⟨trivial, ⟨trivial,trivial⟩, trivial⟩, fun _ _ a b => a.trans b.symm, ?_, fun k => ?_⟩
  · rintro _ rfl
    rfl
  have eq := congrArg (fun m => m.content true) (k _ rfl)
  exact Eq.mpr eq rfl

end Acts

section TruthTests

open ManyValued TruthConditions FixedPointTruth

-- One direction of support transfer still permits a classical asymmetric value.
-- probe: hm_one_way
example : ∃ v : Value, Allows .classical v ∧ (v.pos → v.neg) ∧ ¬ Truth.Liar v :=
  ⟨⟨False,True⟩, ⟨fun h => h.1, .inr trivial⟩, False.elim,
    fun e => (Truth.fixed_iff _).mp e |>.mpr trivial⟩

-- Both symmetric values are transparent for denial, but LP and K3 select opposite ones.
-- probe: hm_gaps
example : let u := SemanticSupport.encode Projection.missing
    let v : Value := ⟨True,True⟩
    Transparent denial (fun _ => u) ∧ Allows .k3 u ∧ ¬ Allows .lp u ∧
    Transparent denial (fun _ => v) ∧ Allows .lp v ∧ ¬ Allows .k3 v ∧ u ≠ v := by
  intro u v
  exact ⟨fun _ => rfl, fun h => h.1, fun h => h.elim id id, fun _ => rfl, .inl trivial,
    fun h => h ⟨trivial,trivial⟩, fun e => Eq.mpr (congrArg Value.pos e) trivial⟩

-- Only local consistency at a grounded coordinate is needed for agreement there.
-- probe: hm_grounded
example (s : Scheme Bool Bool) (v : Bool → Value) (h : Transparent s v)
    (a : Grounded s true) (b : NoGlut (v true)) : v true = least s true := by
  obtain ⟨p,n⟩ := least_refines s h true
  exact equal_value ⟨fun u => a.resolve_right (fun e => b ⟨u,n e⟩),p⟩
    ⟨fun u => a.resolve_left (fun e => b ⟨p e,u⟩),n⟩

-- Omitting negation leaves conjunction, disjunction and all atomic tests intact.
-- probe: hm_recursive
example : let h := fun _ : Formula Unit => True
    (∀ p q, h (.conj p q) ↔ h p ∧ h q) ∧ (∀ p q, h (.disj p q) ↔ h p ∨ h q) ∧
    (∀ a, h (.atom a) ↔ True) ∧ ¬ Recursive h ∧ ¬ Tarski.Adequate (fun _ => True) h :=
  ⟨fun _ _ => ⟨fun e => ⟨e,e⟩,And.left⟩, fun _ _ => ⟨Or.inl,fun _ => trivial⟩,
    fun _ => Iff.rfl, fun r => (r.1 (.atom ())).mp trivial trivial,
    fun t => (t (.neg (.atom ()))).mp trivial trivial⟩

-- Even glut and gap initializations become identical after one typed jump.
-- probe: hm_typed
example (v : Bool → Prop) :
    jump (Tarski.typed v) (fun _ => ⟨True,True⟩) =
      jump (Tarski.typed v) (fun _ => ⟨False,False⟩) := by
  funext p
  exact (Tarski.partial_copy v _ p).trans (Tarski.partial_copy v _ p).symm

-- A nonrecursive record away from the sample does not obstruct interpretation.
-- probe: hm_sample
example :
    let r : Record Unit Bool := ⟨fun w => w = true,
      fun w => if w then satisfies (fun _ => True) else fun _ => True⟩
    Fits r (fun _ w => w = true) ∧ ¬ Recursive (r.answer false) := by
  intro r
  constructor
  · rintro w rfl p
    change satisfies (fun _ => True) p ↔ satisfies (fun _ => true = true) p
    simp
  · exact fun e => (e.1 (.atom ())).mp trivial trivial

end TruthTests

section Loans

open Transmission Character

-- Removing just the transmission edge reconciles the direct assignment with local origins.
-- probe: hm_borrowing
example : let h := { relay with borrows := fun _ _ => False }
    Local h id ∧ Identifies (fun x d : Bool => d = x) id ∧
      Direct (speaker (W := Bool) (id : Bool → Bool)) ∧
      ¬ Tracks relay id (speaker id) :=
  ⟨⟨fun _ _ e => e.1.trans e.2.symm, fun _ _ e => e.elim⟩,
    fun _ => ⟨rfl,fun _ e => e⟩, fun x => ⟨x,rfl⟩,
    fun t => Bool.false_ne_true (t.2 false true ⟨rfl,rfl⟩).symm⟩

end Loans

section Precision

open Vagueness

-- Empty precisifications yield a fixed glut with no actual disagreement.
-- probe: hm_empty_support
example (p : Intension Empty) : Truth.Glut (support p) ∧ Truth.Liar (support p) ∧
    ¬ Borderline p := by
  have g : Truth.Glut (support p) := ⟨fun w => (nomatch w), fun w => nomatch w⟩
  exact ⟨g, (Truth.solutions _).mpr (.inr g), fun ⟨⟨w,_⟩,_⟩ => nomatch w⟩

-- On one precisification the converse holds, with no restriction to excluded middle.
-- probe: hm_one_world
example (p q : Intension Unit) (h : SuperOr (p,q)) : KleeneOr (p,q) :=
  (h ()).imp (fun a _ => a) (fun b _ => b)

end Precision

section Causes

open Exclusion

-- Allowing a cause to coexist with itself does not relax exclusion.
-- probe: hm_diagonal_permission
example (e : Episode Bool) (h : Defeasible Eq e) : Exclusive e := by
  intro x y a b
  by_cases same : x = y
  · exact same
  · exact h x y a b same

-- Reciprocal permission admits a nonphysical sufficient mental cause where one-way permission fails.
-- probe: hm_mixed
example :
    let e : Episode Bool := ⟨fun _ => True, fun x => x = false, fun x => x = true⟩
    Closed e ∧ Distinct e ∧ ¬ Exclusive e ∧ Defeasible Ne e ∧
      ¬ Defeasible (fun x y => x = false ∧ y = true) e :=
  ⟨⟨true,trivial,rfl⟩, ⟨false,trivial,rfl,Bool.false_ne_true⟩,
    fun h => Bool.false_ne_true (h false true trivial trivial), fun _ _ _ _ n => n,
    fun h => Bool.false_ne_true (h true false trivial trivial (Ne.symm Bool.false_ne_true)).2⟩

-- A single event with disjoint classifications cannot satisfy efficacy, closure and exclusion.
-- probe: hm_efficacy
example (e : Episode Bool) (d : ∀ x, e.mental x → ¬ e.physical x)
    (a : Closed e) (b : Exclusive e) : ¬ Efficacious e := by
  rintro ⟨x,s,m⟩
  exact d x m (sufficient_physical e ⟨a,b⟩ x s)

-- Without exclusion a common mental cause can coexist with varying selected substrates.
-- probe: hm_uniform
example :
    let m : Family Bool Bool := ⟨fun _ => ⟨fun _ => True, fun x => x = false, fun _ => True⟩,
      id, fun _ => ⟨trivial,trivial⟩⟩
    Uniform m ∧ (∀ s, Efficacious (m.event s)) ∧ m.cause false ≠ m.cause true :=
  ⟨⟨false,fun _ => ⟨rfl,trivial⟩⟩, fun _ => ⟨false,trivial,rfl⟩, Bool.false_ne_true⟩

end Causes

section Folk

open FolkTheory

-- A failed theory permits vacuous agreement on a recognized object but no actual reduction.
-- probe: hm_failed
example : let t : Theory Unit Bool := ⟨fun _ => False, fun _ => True⟩
    Failed t ∧ (∀ f, t.realizes f → f () = true) ∧ t.recognized true ∧ ¬ Reduced () t :=
  ⟨fun ⟨_,e⟩ => e, fun _ e => e.elim, trivial, fun ⟨_,⟨⟨_,e⟩,_⟩,_⟩ => e⟩

-- Recognizing only denoted kinds already makes every successful reference a reduction.
-- probe: hm_recognized
example (t : Theory Bool Bool) (a : ∀ d, Denotes false t d → t.recognized d)
    (b : Refers false t) : Reduced false t := by
  obtain ⟨d,h⟩ := b
  exact ⟨d,h,a d h⟩

-- Fixing the second coordinate repairs the joint failure while preserving the first referent.
-- probe: hm_tuple
example : let t := { partialTuple with realizes := fun f => partialTuple.realizes f ∧ f true = true }
    Successful partialTuple ∧ ¬ Refers true partialTuple ∧ JointDenotes false t false := by
  intro t
  refine ⟨⟨id,rfl⟩,partial_gap.2,id,⟨rfl,rfl⟩,rfl,?_⟩
  intro g h
  funext x
  cases x
  · exact h.1
  · exact h.2

-- With no name, componentwise reference no longer guarantees a unique realization.
-- probe: hm_vocabulary
example : let t : Theory Empty Bool := ⟨fun _ => False, fun _ => True⟩
    (∀ n, Refers n t) ∧ ¬ UniqueRealization t :=
  ⟨fun n => (nomatch n), fun h => h.1.elim (fun _ e => e)⟩

end Folk

section Matching

open Supervenience

-- Constant physical value makes separate matches sufficient for shared matches.
-- probe: hm_constant_profile
example (p : Bool → Bool → Bool) (m : Bool → Bool → Bool)
    (c : ∀ w i, p w i = false) :
    (WeakGlobal p m → Intermediate p m) ∧ (Weak p m → Global p m → Strong p m) := by
  constructor
  · intro h w v k
    obtain ⟨f,a,b⟩ := h w v k
    exact ⟨f,a,fun i => Prod.ext ((c w i).trans (c v _).symm) (b i)⟩
  · rintro a b ⟨w,i⟩ ⟨v,j⟩ _
    have e := b w v (funext fun k => (c w k).trans (c v k).symm)
    exact (a w i j ((c w i).trans (c w j).symm)).trans (congrFun e j)

-- Individual comparisons follow if each matched pair extends to a physical permutation.
-- probe: hm_extend
example (p m : Bool → Bool → Bool) (h : Isomorphic p m)
    (extend : ∀ w v i j, p w i = p v j →
      ∃ f, Permutation f ∧ f i = j ∧ ∀ k, p w k = p v (f k)) : Strong p m := by
  rintro ⟨w,i⟩ ⟨v,j⟩ e
  obtain ⟨f,a,rfl,b⟩ := extend w v i j e
  exact h w v f a b i

-- Within-world determination makes every physical match as good as a shared one.
-- probe: hm_permutation
example (p m : Bool → Bool → Bool) (h : Intermediate p m) (d : Weak p m) :
    Isomorphic p m := by
  intro w v f a b i
  obtain ⟨g,_,e⟩ := h w v ⟨f,a,b⟩
  exact (congrArg Prod.snd (e i)).trans (d v _ _ ((congrArg Prod.fst (e i)).symm.trans (b i)))

end Matching

section Kinds

open MindBody

-- Without the carrier field, identity and local realization no longer ensure materiality.
-- probe: hm_carrier
example :
    let has : Unit → Unit → Prop := fun _ _ => True
    let mental : Unit → Prop := fun _ => True
    let physical : Unit → Prop := fun _ => True
    let material : Unit → Prop := fun _ => False
    (∀ p, mental p → (∃ x, has x p) → physical p) ∧
      (∀ x p, mental p → has x p → ∃ q, physical q ∧ has x q ∧ ∀ y, has y q → has y p) ∧
      (∃ x, (∃ p, mental p ∧ has x p) ∧ ¬ material x) ∧
      ¬ (∀ x p, has x p → physical p → material x) :=
  ⟨fun _ _ _ => trivial,fun _ p _ _ => ⟨p,trivial,trivial,fun _ => id⟩,
    ⟨(),⟨(),trivial,trivial⟩,id⟩,fun c => c () () trivial trivial⟩

-- A purely mental inventory refutes both theses without supplying either two-sided dualism.
-- probe: hm_only_mental
example :
    let m : Inventory Unit Unit :=
      ⟨fun _ _ => True, fun _ => True, fun _ => False, fun _ => False, fun _ _ _ e => e⟩
    ¬ Token m ∧ ¬ Identity m ∧ ¬ SubstanceDual m ∧ ¬ PropertyDual m :=
  ⟨fun t => t () ⟨(),trivial,trivial⟩, fun h => h () trivial ⟨(),trivial⟩,
    fun h => h.2.elim (fun _ e => e), fun h => h.2.elim (fun _ e => e.1)⟩

-- A one-kind case rules out distinct realizers, while dual kinds admit even a uniform law.
-- probe: hm_self_realizer
example :
    let m : Inventory Unit Unit :=
      ⟨fun _ _ => True, fun _ => True, fun _ => True, fun _ => True, fun _ _ _ _ => trivial⟩
    (Identity m ∧ Realized m ∧ ¬ ∃ q, m.physical q ∧ q ≠ ()) ∧
    (PropertyDual coinstantiated ∧ LocalLaws coinstantiated (fun _ => ())) :=
  ⟨⟨fun _ _ _ => trivial, fun _ _ _ _ => ⟨(),trivial,trivial,fun _ => id⟩,
    fun ⟨_,_,n⟩ => n rfl⟩, coincident.2,fun _ _ _ _ => ⟨true,rfl,fun _ _ => Iff.rfl⟩⟩

-- Physical co-instantiation suffices for materiality even with no transfer law.
-- probe: hm_token
example (m : Inventory Bool Bool)
    (h : ∀ x, Subject m x → ∃ q, m.physical q ∧ m.has x q) : Token m := by
  intro x s
  obtain ⟨q,a,b⟩ := h x s
  exact m.carrier x q b a

-- Even biconditional laws in singleton classes need not preserve duplicate profiles globally.
-- probe: hm_duplicates
example : LocalLaws duplicates id ∧ ¬ Realized duplicates := by
  refine ⟨?_, fun r => duplicate_gap.2 (realization_determines _ r)⟩
  intro x p _ b
  refine ⟨true,rfl,fun y e => ?_⟩
  change y = x at e
  subst y
  exact ⟨fun _ => b,fun _ => .inl rfl⟩

-- Refining classes by subject restores biconditional laws in the split-kind inventory.
-- probe: hm_local
example : LocalLaws splitKinds id ∧ ¬ LocalLaws splitKinds (fun _ => ()) := by
  refine ⟨?_,no_uniform⟩
  intro x p _ b
  refine ⟨some x, ⟨x,rfl⟩, fun y e => ?_⟩
  change y = x at e
  subst y
  exact ⟨fun _ => b,fun _ => .inr rfl⟩

end Kinds

section Labels

open Machine Supervenience

-- A finer role that records the entire substrate permits an injective functional classification.
-- probe: hm_latch
example :
    let a : Implementation (Bool × Bool) Bool Bool (Bool × Bool) :=
      ⟨latch.step, latch.output, id, latch.step, latch.output, fun _ _ => rfl, fun _ _ => rfl⟩
    Functional a id ∧ TypeMatch (id : Bool × Bool → Bool × Bool) ∧ ¬ Multiple a.role :=
  ⟨fun _ _ e => e,fun _ _ => Iff.rfl,fun ⟨_,_,e,n⟩ => n e⟩

-- Functional labeling does not imply a total map from unoccupied roles.
-- probe: hm_unoccupied
example :
    let a : Implementation Empty Unit Unit Unit :=
      ⟨fun x => Empty.elim x, fun _ _ => (), fun _ => (), fun _ _ => (),
        fun _ _ => (), fun x => (nomatch x), fun x => nomatch x⟩
    Functional a (id : Empty → Empty) ∧ ¬ Nonempty (Unit → Empty) :=
  ⟨fun x => (nomatch x),fun ⟨f⟩ => nomatch f ()⟩

-- A fixed substrate label strongly supervenes on states while failing the latch role test.
-- probe: hm_nonfunctional
example (p : Bool → Bool → Bool × Bool) :
    Strong p (fun w i => (p w i).2) ∧ ¬ Functional latch Prod.snd :=
  ⟨fun _ _ e => congrArg Prod.snd e,
    fun h => Bool.false_ne_true (h (true,false) (true,true) rfl)⟩

-- Varying labels on unoccupied profiles is harmless.
-- probe: hm_missing_label
example : let p := fun (_ _ : Bool) => false
    let f := fun w a : Bool => w && a
    Strong p (classify p f) ∧ f true true ≠ f false true := by
  intro p f
  refine ⟨?_,Ne.symm Bool.false_ne_true⟩
  rintro ⟨w,_⟩ ⟨v,_⟩ _
  change (w && false) = (v && false)
  simp

-- A singleton mental range cannot witness overlap between distinct worlds.
-- probe: hm_verdict
example : let p := fun (_ _ : Bool) => false
    p false true = p true true ∧ ∀ m : Bool → Bool → Unit, Strong p m :=
  ⟨rfl,fun _ _ _ _ => rfl⟩

-- Even constant functions within each world can violate cross-world agreement on the same state.
-- probe: hm_shared_labels
example : let p := fun _ : Bool => latch.role
    let f := fun w (_ : Bool) => w
    (∀ w, Functional latch (classify p f w)) ∧ ¬ Strong p (classify p f) :=
  ⟨fun _ _ _ _ => rfl,fun h => Bool.false_ne_true (h (false,true,true) (true,true,true) rfl)⟩

end Labels

section Mathematics

open MathAccess

-- Independence plus causal access is compatible with realism once abstractness is dropped.
-- probe: hm_causal
example : let m := sample False True True
    Realism m ∧ Independence m ∧ Access m ∧ Causal m ∧ ¬ Platonism m :=
  ⟨⟨(),trivial⟩,fun _ _ => trivial,⟨(),trivial,trivial⟩,
    fun _ _ => id, fun h => h.2.1 () trivial⟩

-- It suffices to demand contact only for known abstract mathematical objects.
-- probe: hm_isolation
example (m : Model Bool) (access : ∃ x, m.mathematical x ∧ m.abstract x ∧ m.knows x) :
    ¬ (∀ x, m.mathematical x → m.abstract x → m.knows x → m.contact x) := by
  obtain ⟨x,t,a,k⟩ := access
  exact fun h => m.isolated x a (h x t a k)

-- Making every acceptance exceptional hides a wholly inaccurate practice.
-- probe: hm_exception
example :
    let p : Practice Unit Unit := ⟨sample True True False,fun _ => True,fun _ => False,
      fun _ => True,True,False⟩
    Reliable p ∧ ¬ MathAccess.Record p ∧ ¬ p.correct () :=
  ⟨fun _ _ n => (n trivial).elim,fun h => h.2.elim (fun _ e => e.2 trivial),id⟩

-- Holding all responses and access fixed leaves explanation unconstrained.
-- probe: hm_practice
example : let a := (trial True True True).val
    let b := (trial True False True).val
    a.accepts = b.accepts ∧ a.correct = b.correct ∧ Access a.objects ∧
      Access b.objects ∧ Demand a ∧ ¬ Demand b :=
  ⟨rfl,rfl,⟨(),trivial,trivial⟩,⟨(),trivial,trivial⟩,id,fun h => h trivial⟩

end Mathematics

section Calculi

open FormalGame Semantics

-- In a copying calculus the bottom premise leaves an unrelated sentence underivable.
-- probe: hm_explosion
example : let d : Calculus Bool := fun Γ => Γ
    let Γ : Theory Bool := fun x => x = false
    ¬ Consistent d false Γ ∧ Nontrivial d Γ :=
  ⟨fun h => h rfl,true,Ne.symm Bool.false_ne_true⟩

-- Dropping clash leaves the contradictory signs copy-consistent but unsatisfiable.
-- probe: hm_clash
example :
    let Γ : Theory (Token Unit) := fun p => p = .sign () true ∨ p = .sign () false
    Consistent (fun Δ => Δ) .bot Γ ∧ ¬ Satisfiable reads Γ ∧ ¬ Consistent Play .bot Γ := by
  intro Γ
  refine ⟨?_,?_,fun h => h (.clash (a := ()) (.given (.inl rfl)) (.given (.inr rfl)))⟩
  · rintro (e|e) <;> cases e
  · rintro ⟨v,h⟩
    have a : v () = false := h _ (.inr rfl)
    exact Bool.false_ne_true (a.symm.trans (h _ (.inl rfl)))

-- With no letters the intended model is forced by consistency.
-- probe: hm_intended
example (Γ : Theory (Token Empty)) (h : Consistent Play .bot Γ) :
    Models reads Γ (fun _ => false) := by
  intro p a
  cases p with
  | sign x => exact Empty.elim x
  | bot => exact (h (.given a)).elim

end Calculi

section Arithmetic

open Positions

-- A second chain admits a map fixing every numeral but moving other codes.
-- probe: hm_generation
example :
    let s : System Code := ⟨(false,0),fun x => (x.1,x.2+1),
      fun _ e => Nat.succ_ne_zero _ (congrArg Prod.snd e),
      fun x y e => Prod.ext (show x.1 = y.1 from (Prod.mk.inj e).1) (Nat.succ.inj (Prod.mk.inj e).2)⟩
    let f := fun x : Code => (false,x.2)
    ¬ Induction s ∧ (∀ n, f (atStep s n) = atStep s n) ∧
      (∀ x, f (s.next x) = s.next (f x)) ∧ f (true,0) ≠ (true,0) := by
  intro s f
  refine ⟨fun h => Bool.false_ne_true
    (h (fun x => x.1 = false) rfl (fun _ e => e) (true,0)).symm,?_,fun _ => rfl,
    fun e => Bool.false_ne_true (congrArg Prod.fst e)⟩
  intro n
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg s.next ih

open Abstraction FregeStep

-- In a one-object universe a nonzero number has a predecessor but lacks a successor.
-- probe: hm_saturated
example : let n := number (fun _ : Unit => True)
    n ≠ zero Unit ∧ Before (zero Unit) n ∧ ¬ ∃ p, Before n p := by
  intro n
  have e : (fun _ : Unit => True) = (fun x => x = ()) :=
    funext (fun _ => propext (iff_true_intro rfl).symm)
  have h : Before (zero Unit) n := by
    unfold n
    rw [e]
    exact singleton_step ()
  exact ⟨(nonzero_iff _).mp ⟨_,h⟩, h, saturated⟩

-- Different singleton concepts yield the same first successor.
-- probe: hm_singleton_number
example : (fun x : Bool => x = true) ≠ (fun x => x = false) ∧
    number (fun x => x = true) = number (fun x => x = false) :=
  ⟨fun e => Bool.false_ne_true (Eq.mp (congrFun e true) rfl : true = false).symm,
    functional (singleton_step true) (singleton_step false)⟩

end Arithmetic

section Forcing

open IPC Witnesses

-- With no candidates universal refutation is automatic, and irrefutability fails.
-- probe: hm_empty_witness
example (p : Witnesses.Family Empty Unit) :
    NonePossible delayed p 0 ∧ ¬ Irrefutable delayed p 0 := by
  have e : NonePossible delayed p 0 := fun d => nomatch d
  exact ⟨e,fun h => h 0 (chain.property.refl _) e⟩

-- A single candidate reverses the named-to-irrefutable implication even on a fork.
-- probe: hm_one_candidate
example (p : Witnesses.Family Unit (Fin 3)) (w : Fin 4) (h : Irrefutable split p w) :
    Named split p w :=
  ⟨(),fun u e k => h u e (fun _ => k)⟩

-- Local terminality makes present and irrefutable existence equivalent without a global schema.
-- probe: hm_terminal
example {W D A : Type} {s : Base W} (v : Valuation s A) (p : Witnesses.Family D A)
    (w : W) (last : ∀ u, s.val w u → u = w) : Irrefutable v p w ↔ Present v p w := by
  constructor
  · intro h
    obtain ⟨u,e,d,k⟩ := (dense v p w).mp h w (s.property.refl _)
    exact ⟨d,last u e ▸ k⟩
  · rintro ⟨d,h⟩ u e n
    have eq := last u e
    subst u
    exact n d w (s.property.refl _) h

end Forcing

section Explanation

open Cosmological

-- Allowing self-explanation gives PSR with universal contingency but no root.
-- probe: hm_regress
example : let a : Account Unit := ⟨Eq,fun _ => True,fun _ => 0⟩
    PSR a ∧ (∀ x, a.contingent x) ∧ ¬ ∃ x, Root a x :=
  ⟨fun x _ => ⟨x,rfl⟩,fun _ => trivial,fun ⟨x,h⟩ => h x rfl⟩

-- Without any items even the full regress package holds vacuously.
-- probe: hm_empty_domain
example : let a : Account Empty := ⟨Eq,fun _ => True,fun _ => 0⟩
    PSR a ∧ Founded a ∧ (∀ x, a.contingent x) :=
  ⟨fun x => (nomatch x),⟨fun x => nomatch x⟩,fun _ => trivial⟩

-- Allowing simultaneous explanations admits an infinite descending explanatory sequence.
-- probe: hm_dates
example : let a := { regress with date := fun _ => 0 }
    (∀ x y, a.explains x y → a.date x ≤ a.date y) ∧ ¬ Founded a := by
  intro a
  refine ⟨fun _ _ _ => Nat.le_refl _, fun f => ?_⟩
  obtain ⟨x,_,n⟩ := existence a ⟨fun k _ => ⟨k+1,Nat.lt_succ_self k⟩,f⟩
  exact n trivial

end Explanation

section Evidence

open Design Confirmation

-- Replicating the first rival reverses pooled confirmation without changing either ranking.
-- probe: hm_pool
example :
    let a : Contest := ⟨⟨1,1,by decide⟩,⟨1,0,by decide⟩,⟨0,2,by decide⟩,by decide⟩
    let b := { a with first := ⟨3,0,by decide⟩ }
    ¬ Each a ∧ ¬ Each b ∧ Aggregate a ∧ ¬ Aggregate b ∧ Raises (table a) ∧ ¬ Raises (table b) := by
  simp [Each, Aggregate, Beats, pool, Raises, table]

-- With equal prior mass on design and its complement, beating both rivals suffices for a majority.
-- probe: hm_balanced
example (m : Contest) (h : Each m)
    (e : (table m).a + (table m).b = (table m).c + (table m).d) : Probable (table m) :=
  (balanced_iff m e).mp (mix _ _ _ h.1 h.2)

open Evil

-- Two adverse tables with positive joint support differ on posterior majority.
-- probe: hm_adverse
example :
    let a : Table := ⟨4,6,2,1,by decide,by decide,by decide⟩
    let b : Table := ⟨1,2,2,1,by decide,by decide,by decide⟩
    Against a ∧ Against b ∧ ¬ Excluded a ∧ ¬ Excluded b ∧ Probable a ∧ ¬ Probable b := by
  simp [Against, Favors, complement, Excluded, Probable]

-- A tied residual rival leaves a specific advantage intact without two strict advantages.
-- probe: hm_residual
example :
    let m : Alternatives :=
      ⟨⟨1,1,by decide⟩,⟨2,1,by decide⟩,⟨3,3,by decide⟩,by decide⟩
    Neutral m ∧ Specific m ∧ ¬ BothRivals m ∧ Against (pooled m) := by
  simp [Neutral, Specific, BothRivals, Beats, Against, Favors, complement, pooled, table, pool]

end Evidence

section Occurrence

open Evil

-- Power restricted to actual occurrences still suffices for the contradiction.
-- probe: hm_local_power
example (s : Situation Bool) (k : Knowledge s) (g : Good s)
    (p : ∀ e, s.occurs e → s.preventable e) : ¬ Gratuitous s :=
  fun ⟨e,a,n⟩ => n (g e a (k e a) (p e a))

-- Changing only the reason preserves knowledge, ability and occurrence but defeats goodness.
-- probe: hm_reason
example : let a := single True True True
    let b := { a with reason := fun _ => False }
    Attributes a ∧ a.occurs () ∧ Knowledge b ∧ Power b ∧ Gratuitous b ∧ ¬ Good b :=
  ⟨⟨fun _ _ => trivial,fun _ => trivial,fun _ _ _ _ => trivial⟩,trivial,fun _ _ => trivial,
    fun _ => trivial,⟨(),trivial,id⟩,fun g => g () trivial trivial trivial⟩

open Prevention

-- An empty menu counts as costly and supplies a reason despite lack of power.
-- probe: hm_unavailable
example : let m := { crossed with available := fun _ _ => False }
    Costly m () ∧ ¬ Free m () ∧ ¬ Power (situation m) ∧ ¬ Gratuitous (situation m) := by
  intro m
  have c : Costly m () := fun _ h => h.elim
  exact ⟨c,fun ⟨_,e,_⟩ => e,fun h => (h ()).elim (fun _ e => e),fun ⟨_,_,n⟩ => n c⟩

-- Unknown occurrence and a free remedy are compatible with the conditional goodness rule.
-- probe: hm_free
example :
    let m := { crossed with known := fun _ => False, loss := fun _ _ => False }
    Free m () ∧ Good (situation m) ∧ Gratuitous (situation m) :=
  ⟨⟨true,trivial,id,Ne.symm Bool.false_ne_true⟩,fun _ _ e => e.elim,(),
    trivial,fun c => (c true trivial).elim id (Ne.symm Bool.false_ne_true)⟩

-- Removing one available intervention from the crossed menu restores a uniform loss.
-- probe: hm_crossed
example : let m := { Prevention.crossed with available := fun _ a => a = true }
    Uniform m () ∧ Costly m () ∧ ¬ Uniform Prevention.crossed () :=
  ⟨.inl (fun _ e => e),fun _ e => .inl e,fun h => h.elim
    (fun a => Bool.false_ne_true (a false trivial))
    (fun a => Bool.false_ne_true (a true trivial).symm)⟩

end Occurrence

section Frames

open Ontological

-- Testing just successor predicates forces B for arbitrary propositions.
-- probe: hm_actual_schema
example (r : Relation Bool) (h : ∀ y, Entails (Diamond r (Box r (r y))) (r y)) :
    Frame.B r :=
  (Frame.b_iff r).mpr fun x y e => h y x ⟨y,e,fun _ u => u⟩

-- Testing just successor predicates forces axiom 5 without assuming seriality.
-- probe: hm_necessary_schema
example (r : Relation Bool) (h : ∀ y, Entails (Diamond r (Box r (r y))) (Box r (r y))) :
    Frame.Five r :=
  (Frame.five_iff r).mpr fun x y z e f => h y x ⟨y,e,fun _ u => u⟩ z f

-- Requiring reflexivity eliminates one of the two separating possibilities.
-- probe: hm_reflexive_frame
example (r : Relation Bool) (h : Frame.Reflexive r) (a : ToNecessary r) : ToActual r :=
  fun p w d => a p w d w (h w)

-- Even reflexivity and transitivity allow both possibilities under local stability.
-- probe: hm_stable
example : let r : Relation Bool := fun x y => x = true → y = true
    let p := fun x : Bool => x = true
    Frame.S4 r ∧ StableAt r p false ∧ Diamond r p false ∧ Diamond r (fun x => ¬ p x) false :=
  ⟨⟨fun _ => id,fun _ _ _ h k a => k (h a)⟩,fun _ _ a _ e => e a,
    ⟨true,fun _ => rfl,rfl⟩,false,id,Bool.false_ne_true⟩

end Frames

end PhilLibTest.HiddenMeaning
