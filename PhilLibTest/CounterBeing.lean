import PhilLib.Epistemology.Armchair
import PhilLib.Epistemology.Basing
import PhilLib.Epistemology.FalseLemmas
import PhilLib.Epistemology.BeliefScope
import PhilLib.Epistemology.CausalKnowledge
import PhilLib.Epistemology.Coherence
import PhilLib.Epistemology.Evidence
import PhilLib.Epistemology.EvidenceBase
import PhilLib.Epistemology.InferentialReliability
import PhilLib.Epistemology.Knowledge
import PhilLib.Epistemology.MethodTracking
import PhilLib.Epistemology.Regress
import PhilLib.Epistemology.Reliability
import PhilLib.Epistemology.Skepticism
import PhilLib.Epistemology.Testimony
import PhilLib.Epistemology.Tracking
import PhilLib.Epistemology.Transmission
import PhilLib.Epistemology.Virtue
import PhilLib.Language.PartialDesignation
import PhilLib.Language.SpeechActs
import PhilLib.Logic.RestrictedFitch
import PhilLib.Metaphysics.Actualism
import PhilLib.Metaphysics.Constitution
import PhilLib.Metaphysics.Counterpart
import PhilLib.Metaphysics.Essence
import PhilLib.Metaphysics.FoundationsAndParts
import PhilLib.Metaphysics.Identity
import PhilLib.Metaphysics.Laws
import PhilLib.Metaphysics.Mereology
import PhilLib.Metaphysics.Nominalism
import PhilLib.Metaphysics.Persistence
import PhilLib.Metaphysics.PersonalIdentity
import PhilLib.Metaphysics.Qualities
import PhilLib.Metaphysics.Substance
import PhilLib.Metaphysics.TemporalOntology
import PhilLib.Metaphysics.Worlds

/-! Counterexample transfer and local premise tests for knowledge and metaphysics. -/
namespace PhilLibTest.CounterBeing
open PhilLib Comparison

section
open Epistemology

-- A single true Moore conjunction suffices to refute knowability on any possibility frame.
-- argument: fitch
example {W : Type} (K : Operator W) (h : FactiveConjunctive K) (p : Intension W)
    (w : W) (yes : p w) (no : ¬ K p w) (M : Relation W) : ¬ Knowable M K := by
  intro know
  obtain ⟨v,_,hv⟩ := know (fun x => p x ∧ ¬ K p x) w ⟨yes,no⟩
  exact moore_unknowable h p v hv

open BeliefScope

-- On a fixed KD45 frame explicit definition of the cell holds exactly at endpoint collapse.
-- argument: knowledge
example {W : Type} {B : Relation W} (h : KD45 B) :
    Expresses () B (cell B) ↔ lower B = cell B :=
  (expresses_cell_iff () h).trans (endpoints_iff h).symm
end

section
open Tracking Tracking.Zoo

-- The mule denial stays safe at precisely the radii below the painted mule.
-- argument: zoo
example (r : Nat) : Safe scene r notPaintedMule ↔ r < 3 := by
  constructor
  · intro h
    exact Nat.lt_of_not_ge fun ge => h .paintedMule ge (by change World.zebra ≠ World.paintedMule; decide) rfl
  · exact fun h => safe_antitone (by omega) conclusion_safe_two
end

section
open Identity

-- A single identity-sensitive predicate separates the spheres but breaks exchange invariance.
-- argument: spheres
example (F : Family Bool) (h : F (· = true)) :
    PII F ∧ ¬ (∀ p, F p → Invariant Spheres.apart p) := by
  have separates : PII F := by
    intro x y eq
    have cross := eq _ h
    cases x <;> cases y <;> simp_all
  exact ⟨separates,fun inv => Spheres.invariant_conflict.incompatible ⟨F,inv,separates⟩⟩
end

section
open PersonalIdentity

-- The officer pattern refutes an exact identity criterion even on forward pairs only.
-- argument: memory
example {S L : Type} (d : S → Nat) (C : Relation S) (x y z : S)
    (a : d x < d y) (b : d y < d z) (p : C x y) (q : C y z) (r : ¬ C x z) :
    ¬ ∃ label : S → L, ∀ i j, d i < d j → (C i j ↔ label i = label j) := by
  rintro ⟨_,e⟩
  exact r ((e _ _ (Nat.lt_trans a b)).mpr (((e _ _ a).mp p).trans ((e _ _ b).mp q)))

-- A shared predecessor suffices for a collision without a time order or direct links.
-- argument: fission
example {S L : Type} (d : S → Nat) (C : Relation S) (x y z : S) (co : d y = d z)
    (ne : y ≠ z) (p : Continuous C x y) (q : Continuous C x z)
    (label : S → L) (keep : Preserves C label) : ¬ Single d label := by
  have chain := (preserves_iff C label).mp keep
  exact fun s => ne (s y z co ((chain x y p).symm.trans (chain x z q)))
end

section
open Reliability

-- Any positive cutoff separates the two extreme samples and zero erases the difference.
-- argument: demon
example (r : Rate) :
    Reliable id r (environment true) ∧ (¬ Reliable id r (environment false) ↔ 0 < r.hits) := by
  change r.hits * 4 ≤ 4 * r.total ∧ (¬ r.hits * 4 ≤ 0 * r.total ↔ _)
  have := r.bounded
  omega
end

section
open Regress

-- A terminating defense requires some basic claim without an assumption of nonrepetition.
-- argument: regress
example (s : System) (t : Terminating s) : ∃ x, s.basic x := by
  apply Classical.byContradiction
  intro h
  have z := (termination_iff s).mp t
  exact agrippa.impossible s (fun x b => h ⟨x,b⟩) z.1 z.2
end

section
open Coherence

-- Any observation entailing one of the rival systems excludes every world of the other.
-- argument: rivals
example (obs : Intension State) (possible : ∃ w, obs w)
    (first : Entails obs (Accepts (triple true))) :
    (∃ w, obs w ∧ Accepts (triple true) w) ∧ ¬ ∃ w, obs w ∧ Accepts (triple false) w := by
  obtain ⟨w,h⟩ := possible
  exact ⟨⟨w,h,first w h⟩,fun ⟨v,hv,k⟩ => rival_systems.incompatible ⟨v,first v hv,k⟩⟩
end

section
open Skepticism Skepticism.Paddock Tracking.Zoo

-- No single attribution with local transmission along the zebra entailment reproduces both verdicts.
-- argument: paddock
example (a : Epistemology.Analysis World) (lift : a isZebra → a notPaintedMule)
    (low : a isZebra ↔ Attributed policy .zebra false isZebra)
    (high : a notPaintedMule ↔ Attributed policy .zebra true notPaintedMule) : False :=
  shift.2 (high.mp (lift (low.mpr shift.1)))
end

section
open Evidence

-- The twin obstruction needs evidence inclusion and factivity only at their respective endpoints.
-- argument: evidence-twins
example {X P M : Type} (s : Profile X P M) (x y : X) (p : P)
    (same : s.mental x = s.mental y) (k : s.knows x p) (n : ¬ s.trueAt y p)
    (inc : s.knows x p → s.evidence x p) (fac : s.evidence y p → s.trueAt y p) :
    ¬ InternalEvidence s := by
  intro internal
  have he := inc k
  rw [internal x y same] at he
  exact n (fac he)
end

section
open Essence

-- A singleton counterexample that keeps the modal analysis must have a world without the singleton.
-- argument: singleton
example {W D P : Type} (m : Model W D P) (a s : D) (p : P) (v : Inessential a p m)
    (k : ∀ w, m.present w a → m.present w s → m.holds p w a) (h : Analysis m) :
    ∃ w, m.present w a ∧ ¬ m.present w s := by
  apply Classical.byContradiction
  intro no
  apply singleton_objection (s := s) _ k v h
  exact fun w ha => Classical.byContradiction fun hs => no ⟨w,ha,hs⟩
end

section
open Constitution

-- One scenario and time of unequal profiles suffice under a criterion restricted to the pair.
-- argument: statue
example {W T D K : Type} (m : Case W T D K) (a : ActualAgreement m)
    (w : W) (t : T) (ne : m.stage w t m.clay ≠ m.stage w t m.statue) :
    ¬ (ActualAgreement m → Identical m) :=
  fun criterion => ne (identical_modal m (criterion a) w t)
end

section
open Qualities

-- Quotienting the replica tokens by exact resemblance destroys extensionality of the bundles.
-- argument: replicas
example : BundleIdentity replicas ∧ ¬ BundleIdentity (classes replicas) :=
  ⟨replica_failure.1, fun h => replica_failure.2 ((pii_iff replicas).mpr h)⟩
end

section
open Persistence

-- Failure of slicing in a fusion model forces a failure of local part availability.
-- argument: slices
example {T D : Type} (m : Model T D) (h : Background m) (f : SliceFusion m) (n : ¬ Sliced m) :
    ∃ t, m.present t m.subject ∧ ¬ ∃ x, m.part x m.subject ∧ Confined m t x := by
  apply Classical.byContradiction
  intro no
  have l : LocalParts m :=
    fun t ht => Classical.byContradiction fun hn => no ⟨t,ht,hn⟩
  exact n ((sliced_iff ⟨m,h,l⟩).mpr f)
end

section
open Armchair

-- Local detachment for this thought and condition suffices even without a global closure rule.
-- argument: mckinsey
example {W : Type} (m : Case W) (access : Self m) (empirical : Empirical m)
    (detach : Self m → Link m → m.available m.environment) : ¬ Link m :=
  fun h => empirical (detach access h)
end

section
open CausalKnowledge

-- A report can keep the same causal route while each separate defect defeats appropriateness.
-- argument: causal-chain
example (a w : Prop) : Bare (report a w) ∧
    (Appropriate (report a w) ↔ Appropriate (report True w) ∧ Appropriate (report a True)) := by
  refine ⟨report_bare _ _,?_⟩
  rw [show Appropriate (report a w) ↔ _ from report_iff (a,w),
      show Appropriate (report True w) ↔ _ from report_iff (True,w),
      show Appropriate (report a True) ↔ _ from report_iff (a,True)]
  simp [and_comm]
end

section
open Virtue

-- In the trial family aptness and safety agree exactly when fragility and rescue coincide.
-- argument: apt
example (f r : Bool) : (Apt (trial f r) ↔ SafeAt 1 (trial f r)) ↔ f = r := by
  rw [trial_apt, trial_safe]
  cases f <;> cases r <;> decide
end

section
open Testimony

-- With grounds and competence held fixed both transmission principles require matching verdicts.
-- argument: teacher
example (b r : Prop) :
    (Necessary (exchange b True True r) ∧ Sufficient (exchange b True True r)) ↔ (b ↔ r) := by
  have e := exchange_iff b True True r
  rw [e.1,e.2.1]
  simp [iff_iff_implies_and_implies,and_comm]
end

section
open Language.SpeechActs FalseLemmas.Cities

-- The assertion gap survives the richer city model exactly when an admitted rival falsifies both disjuncts.
-- argument: assertion
example (a : World → Prop) :
    TruthTest actual (claim .barcelona) ∧ BeliefTest (scene a) actual (claim .barcelona) ∧
    (¬ KnowledgeTest (scene a) actual (claim .barcelona) ↔
      ∃ v, a v ∧ ¬ v.owns ∧ v.location ≠ .barcelona) := by
  have luck := (three_inferences a .barcelona).2.mpr rfl
  refine ⟨luck.1,luck.2.1,?_⟩
  unfold KnowledgeTest
  rw [knowledge_iff]
  constructor
  · intro h
    apply Classical.byContradiction
    exact fun n => h fun v av o => Classical.byContradiction fun l => n ⟨v,av,o,l⟩
  · exact fun ⟨v,av,o,l⟩ k => l (k v av o)
end

section
open TemporalOntology Inventory

-- One lost occupant suffices to split the presentist and growing policies on any chronology.
-- argument: block
example {T D : Type} (r : Relation T) (m : Model T D) (u t : T) (x : D)
    (e : r u t) (yes : m.occurs u x) (no : ¬ m.occurs t x) :
    ¬ (Presentism m ∧ Growing r m) :=
  fun h => no (h.1 t x ((h.2 t x).mpr (.inr ⟨u,e,yes⟩)))

-- On a comprehensive inventory a single missing possible object separates the local universal tests.
-- argument: inventory
example {W D : Type} (m : Model W D) (a : W) (b : BroadAt a m) :
    Novel a m ↔ ¬ ActualistAt a m :=
  (broad_iff a ⟨m,b⟩).symm.trans (witness_iff a m)
end

section
open Worlds

-- A concrete world contains at most one individual if its tie is identity.
-- argument: worlds
example {W D : Type} (a : Atlas W D) (h : Concrete a) (w : W) (x y : D)
    (u : a.member w x) (v : a.member w y) (tie : a.tie = Eq) : x = y := by
  have t := ((concrete_iff a).mp h).2 x y
  rw [tie] at t
  exact t.mpr ⟨w,u,v⟩
end

section
open Counterpart

-- Twin witnesses give incompatible individual predicates at a single target.
-- argument: twin-counterparts
example : AtWorld twins matchTwin none true (· = some false) ∧
    AtWorld twins matchTwin none true (· = some true) ∧
    ¬ AtWorld twins matchTwin none true (fun y => y = some false ∧ y = some true) := by
  refine ⟨⟨some false,rfl,.inr Bool.false_ne_true,rfl⟩,
    ⟨some true,rfl,.inr Bool.false_ne_true,rfl⟩,?_⟩
  rintro ⟨_,_,_,a,b⟩
  exact Bool.false_ne_true (Option.some.inj (a.symm.trans b))
end

section
open Nominalism

-- With pairwise sharing in a nonempty community, failure of commonality
-- requires at least three objects and three predicates.
-- argument: resemblance-triangle
example {D P : Type} {m : Profile D P} {c : D → Prop} (occupied : ∃ x, c x)
    (share : ∀ x y, c x → c y → ∃ p, m.applies p x ∧ m.applies p y)
    (bad : ¬ Common m c) :
    (∃ x y z, c x ∧ c y ∧ c z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z) ∧
    (∃ p q r : P, p ≠ q ∧ p ≠ r ∧ q ≠ r) := by
  have misses (p : P) : ∃ y, c y ∧ ¬ m.applies p y := by
    apply Classical.byContradiction
    exact fun h => bad ⟨p,fun y cy => Classical.byContradiction fun k => h ⟨y,cy,k⟩⟩
  obtain ⟨x,cx⟩ := occupied
  obtain ⟨p,px,_⟩ := share x x cx cx
  obtain ⟨y,cy,py⟩ := misses p
  obtain ⟨q,qx,qy⟩ := share x y cx cy
  obtain ⟨z,cz,qz⟩ := misses q
  obtain ⟨r,ry,rz⟩ := share y z cy cz
  exact ⟨⟨x,y,z,cx,cy,cz,fun e => py (e ▸ px),fun e => qz (e ▸ qx),fun e => qz (e ▸ qy)⟩,
    ⟨p,q,r,fun e => py (e.symm ▸ qy),fun e => py (e.symm ▸ ry),fun e => qz (e.symm ▸ rz)⟩⟩

-- Every proper subcollection of the imperfect community has a common predicate.
-- argument: resemblance-triangle
example (c : Fin 3 → Prop) : Common triangle c ↔ ∃ x, ¬ c x := by
  constructor
  · exact fun ⟨p,h⟩ => ⟨p,fun pc => h p pc rfl⟩
  · exact fun ⟨p,n⟩ => ⟨p,fun _ cx e => n (e.symm ▸ cx)⟩
end

section
open Substance

-- With complete reidentification, failure of the all-sortals test requires loss of a kind.
-- argument: substances
example {S B T K Q : Type} (m : History S B T K Q) (complete : Complete m) :
    AllSortals m ↔ ¬ Phase m := by
  constructor
  · exact fun all ⟨s,t,k,e,h,n⟩ => n (m.sound _ _ _ (all s t e k h)).2.1
  · intro none s t e k h
    exact complete k s t h (Classical.byContradiction fun n => none ⟨s,t,k,e,h,n⟩) e
end

section
open Laws

-- Ties need not matter when all optima agree on the particular generalization.
-- argument: laws
example {P D I : Type} (s : Study P D I) (g : P × P)
    (agree : ∀ i j, Best s i → Best s j → TheoremOf s i g → TheoremOf s j g) :
    InSomeBest s g ↔ Law s g := by
  constructor
  · exact fun ⟨i,b,t⟩ j c => agree i j b c t
  · obtain ⟨i,b⟩ := s.attained
    exact fun h => ⟨i,b,h i b⟩
end

section
open Mereology

-- In every equality order a fusion exists exactly for a singleton collection.
-- argument: two-atoms
example {D : Type} (p : D → Prop) (x : D) : Fusion Eq p x ↔ ∀ y, p y ↔ y = x := by
  have overlap (u v : D) : Overlap Eq u v ↔ u = v :=
    ⟨fun ⟨_,a,b⟩ => a.symm.trans b,fun e => ⟨u,rfl,e⟩⟩
  constructor
  · intro f y
    constructor
    · exact fun py => (overlap _ _).mp ((f y).mpr ⟨y,py,(overlap _ _).mpr rfl⟩)
    · intro eq
      obtain ⟨z,pz,k⟩ := (f y).mp ((overlap _ _).mpr eq)
      exact ((overlap _ _).mp k).symm ▸ pz
  · intro h y
    exact ⟨fun o => ⟨x,(h x).mpr rfl,o⟩,fun ⟨z,pz,k⟩ => (h z).mp pz ▸ k⟩
end

section
open Evidence

-- Dependence on evidence survives a variable basing test if no belief is held.
-- argument: two-bases
example {X P M : Type} (s : Profile X P M) (j proper : X → P → Prop) :
    Evidentialist s (Based j (fun _ _ => False) proper) := by
  intro _ _ _
  funext p
  exact propext ⟨fun h => h.2.1.elim,fun h => h.2.1.elim⟩
end

section
open InferenceReliability

-- In the four-trial calibration class the tests agree precisely at matching output bits.
-- argument: true-input
example (x y : Bool) (j : Prop) :
    (Conditional Reliability.standard (batch x y j) ↔
      Unconditional Reliability.standard (batch x y j)) ↔ x = y := by
  rw [conditional_iff,unconditional_iff]
  cases x <;> cases y <;> decide
end

section
open MethodTracking

-- In the switching family excluding the nearest counterexample changes tracking exactly on a report mismatch.
-- argument: method-switch
example (n f : Bool) :
    (Through (switch n f) claim ↔ Tracking.Tracks (switch n f).scene claim) ↔ n = f := by
  rw [through_iff,ordinary_iff]
  cases n <;> cases f <;> decide
end

section
open Language.PartialDesignation

-- Even a universally satisfied predicate can fail the existence-demanding reading at one missing bearer.
-- argument: absent-bearer
example {W D : Type} (r : Relation W) (b : W → Option D) (w v : W) (h : r w v)
    (n : b v = none) :
    Guarded r b w (fun _ _ => True) ∧ ¬ Required r b w (fun _ _ => True) := by
  refine ⟨fun _ _ _ _ => trivial,fun req => ?_⟩
  obtain ⟨_,e,_⟩ := req v h
  cases n.symm.trans e
end

section
open Testimony

-- Without relays or cycles the immediate and prior source tests coincide.
-- argument: reporting-route
example {X : Type} (m : Network X) (h : NoRelay m) (a : AcyclicReports m) :
    Necessary m ↔ PriorSource m :=
  (single_iff ⟨m,h⟩).trans (acyclic_iff ⟨m,a⟩).symm
end

section
open RestrictedFitch

-- A learnable vocabulary admitting an unknown truth must exclude that particular Moore conjunction.
-- argument: factual-ignorance
example {W : Type} (P : Intension W → Prop) (M : Relation W) (K : Epistemology.Operator W)
    (h : Epistemology.FactiveConjunctive K) (learn : Possible P M K)
    (p : Intension W) (w : W) (yes : p w) (no : ¬ K p w) :
    ¬ P (fun v => p v ∧ ¬ K p v) := by
  intro admitMoore
  obtain ⟨v,_,k⟩ := learn _ admitMoore w ⟨yes,no⟩
  exact Epistemology.moore_unknowable h p v k
end

end PhilLibTest.CounterBeing

