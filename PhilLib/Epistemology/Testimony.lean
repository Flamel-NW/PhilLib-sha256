import PhilLib.Epistemology.CausalKnowledge
import PhilLib.Epistemology.Reliability
import PhilLib.Logic.Background

/-!
# Testimonial transmission and the grounds for accepting a report

One network concerns a single proposition. Each edge records the recipient's
belief as based on that particular report. A separate assessment compares
positive reasons and presumptive entitlement. It does not settle whether
an accepted belief is knowledge.
-/

namespace PhilLib.Testimony

open Comparison CausalKnowledge Reliability

/-- Nodes are speaker or hearer episodes. Justification here is propositional,
so a speaker may possess reasons without believing the content. -/
structure Network (X : Type) where
  trueClaim : Prop
  based : Relation X
  believes : X → Prop
  justified : X → Prop
  knows : X → Prop
  clear : X → Prop
  uptake : ∀ x y, based x y → believes y
  status : ∀ x, knows x → trueClaim ∧ believes x ∧ justified x ∧ clear x

variable {X : Type}

/-- No recipient acquires knowledge based on the report of a nonknower. -/
def Necessary (m : Network X) :=
  ∀ x y, m.based x y → m.knows y → m.knows x

/-- A knowledgeable source, belief on this basis and no undefeated defeater
for the hearer suffice for testimonial knowledge. -/
def Sufficient (m : Network X) :=
  ∀ x y, m.based x y → m.knows x → m.clear y → m.knows y

/-- The source must already possess justification whenever the hearer does. -/
def PriorReasons (m : Network X) :=
  ∀ x y, m.based x y → m.justified y → m.justified x

/-- A hearer gains knowledge on the basis of a report by a nonknower. -/
def Generates (m : Network X) :=
  ∃ x y, m.based x y ∧ m.knows y ∧ ¬ m.knows x

/-- One report carries a justified belief to a hearer whose source lacks
propositional justification. The model does not record earlier hearer states. -/
def NewReasons (m : Network X) :=
  ∃ x y, m.based x y ∧ m.justified y ∧ ¬ m.justified x

/-- The absence of counterinstances is exactly the necessity thesis on this network. -/
theorem necessity_iff :
    Equivalent (Necessary (X := X)) (fun m => ¬ Generates m) := by
  intro m
  exact ⟨fun h ⟨x,y,e,k,n⟩ => n (h x y e k),
    fun h x y e k => Classical.byContradiction fun n => h ⟨x,y,e,k,n⟩⟩

/-- The corresponding equivalence for propositional justification. -/
theorem reasons_iff :
    Equivalent (PriorReasons (X := X)) (fun m => ¬ NewReasons m) := by
  intro m
  exact ⟨fun h ⟨x,y,e,k,n⟩ => n (h x y e k),
    fun h x y e k => Classical.byContradiction fun n => h ⟨x,y,e,k,n⟩⟩

/-- Both transmission clauses together characterize the hearer's verdict at every edge. -/
theorem transmission_iff :
    Equivalent (fun m : Network X => Necessary m ∧ Sufficient m)
      (fun m => ∀ x y, m.based x y → (m.knows y ↔ m.knows x ∧ m.clear y)) :=
  fun m => ⟨fun h x y e => ⟨fun k => ⟨h.1 x y e k, (m.status y k).2.2.2⟩,
      fun k => h.2 x y e k.1 k.2⟩,
    fun h => ⟨fun x y e k => ((h x y e).mp k).1, fun x y e k c => (h x y e).mpr ⟨k,c⟩⟩⟩

/-- Necessity propagates backwards through any finite chain of testimonial basing. -/
theorem upstream {m : Network X} (h : Necessary m) {x y : X} (p : Path m.based x y) :
    m.knows y → m.knows x := by
  induction p with
  | edge e => exact h _ _ e
  | more _ e ih => exact fun k => ih (h _ _ e k)

/-- The restricted edge relation includes the no-defeater check on each new recipient. -/
def ClearEdge (m : Network X) : Relation X := fun x y => m.based x y ∧ m.clear y

/-- Transmission in both directions across a chain requires checking each intermediate hearer. -/
theorem chain_iff {m : Network X} (h : Necessary m ∧ Sufficient m) {x y : X}
    (p : Path (ClearEdge m) x y) : m.knows x ↔ m.knows y :=
  ⟨p.invariant m.knows (fun _ _ a k => h.2 _ _ a.1 k a.2),
    upstream h.1 (p.map (fun _ _ a => a.1))⟩

/-- A single report. The source may have available reasons but withhold belief.
Independent inputs determine the source's and hearer's credit for knowing. -/
def exchange (belief reasons source recipient : Prop) : Network Bool where
  trueClaim := True
  based x y := x = false ∧ y = true
  believes x := if x then True else belief
  justified x := if x then True else reasons
  knows x := if x then recipient else belief ∧ reasons ∧ source
  clear _ := True
  uptake := by rintro _ _ ⟨rfl,rfl⟩; trivial
  status x := by
    cases x with
    | false => exact fun k => ⟨trivial,k.1,k.2.1,trivial⟩
    | true => exact fun _ => ⟨trivial,trivial,trivial,trivial⟩

/-- In one undefeated exchange each universal thesis reduces to a single implication. -/
theorem exchange_iff (b j k r : Prop) :
    let m := exchange b j k r
    (Necessary m ↔ (r → b ∧ j ∧ k)) ∧ (Sufficient m ↔ (b ∧ j ∧ k → r)) ∧
    (PriorReasons m ↔ j) := by
  refine ⟨⟨fun h => h false true ⟨rfl,rfl⟩, ?_⟩,
    ⟨fun h a => h false true ⟨rfl,rfl⟩ a trivial, ?_⟩,
    ⟨fun h => h false true ⟨rfl,rfl⟩ trivial, ?_⟩⟩
  · rintro h _ _ ⟨rfl,rfl⟩
    exact h
  · rintro h _ _ ⟨rfl,rfl⟩ a _
    exact h a
  · rintro h _ _ ⟨rfl,rfl⟩ _
    exact h

/-- A teacher who withholds belief can be the source of a pupil's knowledge
if the pupil's positive verdict is granted. Prior reasons can remain intact. -/
theorem teacher :
    Separates (PriorReasons (X := Bool)) Necessary :=
  ⟨exchange False True True True, (exchange_iff ..).2.2.mpr trivial,
    fun h => ((exchange_iff ..).1.mp h trivial).1⟩

/-- Justification can arise where testimonial knowledge is absent at both ends.
Neither transmission clause about knowledge excludes this. -/
theorem reasons_without_knowledge :
    Compatible (fun m : Network Bool => Necessary m ∧ Sufficient m) NewReasons :=
  ⟨exchange True False True False, ⟨(exchange_iff ..).1.mpr (fun h => h.elim),
    (exchange_iff ..).2.1.mpr (fun h => h.2.1)⟩, false,true,⟨rfl,rfl⟩,trivial,id⟩

/-- A compulsively trusting hearer can be denied knowledge despite accepting
an undefeated report from a knower. The verdict is a case premise. -/
theorem trusting :
    Separates (Necessary (X := Bool)) Sufficient :=
  ⟨exchange True True True False, (exchange_iff ..).1.mpr (fun h => h.elim),
    fun h => (exchange_iff ..).2.1.mp h ⟨trivial,trivial,trivial⟩⟩

/-- Two consecutive reports, with a knowledgeable first and third node.
The middle episode lacks knowledge and passes on what it heard. -/
def interrupted : Network (Option Bool) where
  trueClaim := True
  based x y := (x = none ∧ y = some false) ∨ (x = some false ∧ y = some true)
  believes _ := True
  justified _ := True
  knows x := x ≠ some false
  clear _ := True
  uptake _ _ _ := trivial
  status _ _ := ⟨trivial,trivial,trivial,trivial⟩

/-- Pull back a network along an episode map without changing verdicts at mapped episodes. -/
def along {Y : Type} (m : Network X) (f : Y → X) : Network Y where
  trueClaim := m.trueClaim
  based x y := m.based (f x) (f y)
  believes := m.believes ∘ f
  justified := m.justified ∘ f
  knows := m.knows ∘ f
  clear := m.clear ∘ f
  uptake _ _ := m.uptake _ _
  status _ := m.status _

/-- There is a report and all episodes lack undefeated defeaters. -/
def Live (m : Network X) := (∃ x y, m.based x y) ∧ ∀ x, m.clear x

/-- An undefeated one-report network lifts to a three-node carrier. -/
theorem along_exchange (b j k r : Prop) :
    let m := along (exchange b j k r) (fun x : Option Bool => x.getD false)
    Live m ∧ (Necessary m ↔ (r → b ∧ j ∧ k)) ∧ (Sufficient m ↔ (b ∧ j ∧ k → r)) := by
  refine ⟨⟨⟨none,some true,rfl,rfl⟩, fun _ => trivial⟩,
    ⟨fun h => h none (some true) ⟨rfl,rfl⟩, ?_⟩,
    ⟨fun h a => h none (some true) ⟨rfl,rfl⟩ a trivial, ?_⟩⟩
  · exact fun h x y => (exchange_iff ..).1.mpr h _ _
  · exact fun h x y => (exchange_iff ..).2.1.mpr h _ _

/-- Transmission necessity and sufficiency have all four combinations.
The interrupted relay refutes both theses on different edges. -/
theorem clauses_independent :
    Independent (restrict (Live (X := Option Bool)) Necessary)
      (restrict Live Sufficient) := by
  have p := along_exchange True True True False
  have q := along_exchange False True True True
  have t := along_exchange True True True True
  have bad : Live interrupted :=
    ⟨⟨none,some false,.inl ⟨rfl,rfl⟩⟩, fun _ => trivial⟩
  refine ⟨⟨⟨⟨_,p.1⟩,p.2.1.mpr (fun h => h.elim), fun h =>
    p.2.2.mp h ⟨trivial,trivial,trivial⟩⟩,
    ⟨⟨_,q.1⟩,q.2.2.mpr (fun _ => trivial), fun h => (q.2.1.mp h trivial).1⟩⟩,
    ⟨⟨_,t.1⟩,t.2.1.mpr (fun _ => ⟨trivial,trivial,trivial⟩),t.2.2.mpr (fun _ => trivial)⟩,
    ⟨⟨_,bad⟩,?_,?_⟩⟩
  · exact fun h => h (some false) (some true) (.inr ⟨rfl,rfl⟩)
      (show some true ≠ some false by decide) rfl
  · exact fun h => h none (some false) (.inl ⟨rfl,rfl⟩)
      (show none ≠ some false by decide) trivial rfl

/-- Record whether each episode had prior justification, and the particular
grounds now doing the justifying. Justification requires at least one ground. -/
structure Grounds (X R : Type) where
  network : Network X
  before : X → Prop
  reason : X → R → Prop
  account : ∀ x, network.justified x ↔ ∃ r, reason x r

variable {R : Type}

/-- A recipient without earlier justification gains it on this report. -/
def Acquires (m : Grounds X R) (x y : X) :=
  m.network.based x y ∧ ¬ m.before y ∧ m.network.justified y

/-- Every recipient who takes up a report starts without justification. -/
def Fresh (m : Grounds X R) := ∀ x y, m.network.based x y → ¬ m.before y

/-- Each new testimonial justification requires a justified source and includes
all of the actual source grounds, while allowing additional hearer grounds. -/
def Inherits (m : Grounds X R) := ∀ x y, Acquires m x y →
  (∃ r, m.reason x r) ∧ ∀ r, m.reason x r → m.reason y r

/-- A recipient gains justification from a source lacking justification. -/
def Generated (m : Grounds X R) :=
  ∃ x y, Acquires m x y ∧ ¬ m.network.justified x

/-- When recipients lack independent prior justification, the static gap
between source and recipient is precisely a new acquisition. -/
theorem generated_iff :
    Equivalent (restrict (Fresh (X := X) (R := R)) Generated)
      (restrict Fresh (fun m => NewReasons m.network)) := by
  intro m
  exact ⟨fun ⟨x,y,⟨e,_,j⟩,n⟩ => ⟨x,y,e,j,n⟩,
    fun ⟨x,y,e,j,n⟩ => ⟨x,y,⟨e,m.property x y e,j⟩,n⟩⟩

/-- Inheritance requires a justified source for each newly justified hearer. -/
theorem inherits_prior :
    Implies (restrict (Fresh (X := X) (R := R)) Inherits)
      (restrict Fresh (fun m => PriorReasons m.network)) :=
  fun m h x y e j => (m.val.account x).mpr (h x y ⟨e,m.property x y e,j⟩).1

/-- A speaker has one ground if justified. The hearer has either this
ground or a distinct ground, as specified by the second parameter. -/
def bases (source : Prop) (heard : Bool) : Grounds Bool Bool where
  network := exchange True source False False
  before _ := False
  reason x r := if x then r = heard else source ∧ r = false
  account x := by
    cases x with
    | true => exact ⟨fun _ => ⟨heard,rfl⟩, fun _ => trivial⟩
    | false => exact ⟨fun h => ⟨false,h,rfl⟩, fun ⟨_,h⟩ => h.1⟩

/-- Equal justification statuses leave open which reasons the hearer gained. -/
theorem bases_iff (s : Prop) (r : Bool) :
    Inherits (bases s r) ↔ s ∧ r = false := by
  constructor
  · intro h
    obtain ⟨⟨_, j⟩, keep⟩ := h false true ⟨⟨rfl,rfl⟩,id,trivial⟩
    exact ⟨j.1, Eq.symm (keep false ⟨j.1,rfl⟩)⟩
  · rintro ⟨hs,rfl⟩ _ _ ⟨⟨rfl,rfl⟩,_,_⟩
    exact ⟨⟨false,hs,rfl⟩,fun _ h => h.2⟩

/-- A justified speaker is strictly weaker than transmission of the actual reasons. -/
theorem inheritance_strict :
    Strict (restrict (Fresh (X := Bool) (R := Bool)) Inherits)
      (restrict Fresh (fun m => PriorReasons m.network)) :=
  ⟨inherits_prior, ⟨⟨bases True true, fun _ _ _ => id⟩,
    (exchange_iff ..).2.2.mpr trivial,
    fun h => Bool.false_ne_true ((bases_iff ..).mp h).2.symm⟩,
    ⟨bases True false, fun _ _ _ => id⟩, (bases_iff ..).mpr ⟨trivial,rfl⟩⟩

/-- The inheritance thesis conflicts with generation from a source lacking
justification, even without a uniform freshness premise. -/
theorem inheritance_conflict :
    Conflict (Inherits (X := Bool) (R := Bool)) Generated := by
  refine ⟨⟨bases True false, (bases_iff ..).mpr ⟨trivial,rfl⟩⟩,
    ⟨bases False true,false,true,⟨⟨rfl,rfl⟩,id,trivial⟩,id⟩,?_⟩
  rintro ⟨m,i,x,y,g,n⟩
  exact n ((m.account x).mpr (i x y g).1)

/-- A fixed occasion of accepting testimony, the hearer's grounds and a finite
reference sample for assessing the source's reporting reliability. -/
structure Reception where
  clear : Prop
  reasons : Prop
  modest : Prop
  weakening : reasons → modest
  sample : Sample Unit

/-- Presumptive entitlement in the absence of undefeated defeaters. -/
def Presumption (u : Reception) := u.clear

/-- A local positive-reasons test requires strong independent grounds. -/
def Reduction (u : Reception) := u.clear ∧ u.reasons

/-- The hybrid combines modest independent support with a performance cutoff.
Two thirds is a test parameter of this reconstruction. -/
def Hybrid (u : Reception) :=
  u.clear ∧ u.modest ∧ Reliable id ⟨2,3,by decide,by decide⟩ u.sample

/-- Vary the strength of grounds separately from a one-token sample and defeaters. -/
def occasion (clear strong modest : Prop) (h : strong → modest) (reliable : Bool) :
    Reception := ⟨clear, strong, modest, h, ⟨⟨(),reliable⟩,[]⟩⟩

/-- A hearer with only modest support and a reliable source passes the hybrid test.
Strong reasons for a poorly performing source produce the converse gap. -/
theorem hybrid_independent : Independent Reduction Hybrid := by
  refine ⟨⟨⟨occasion True True True id false, ⟨trivial,trivial⟩, ?_⟩,
    ⟨occasion True False True (fun _ => trivial) true, ⟨trivial,trivial,?_⟩, fun h => h.2⟩⟩,
    ⟨occasion True True True id true, ⟨trivial,trivial⟩, trivial,trivial,?_⟩,
    ⟨occasion False False False id true, fun h => h.1, fun h => h.1⟩⟩
  · intro k
    have t := k.2.2
    change 2 * 1 ≤ 0 * 3 at t
    contradiction
  · exact Nat.le_of_succ_le (Nat.le_refl 3)
  · exact Nat.le_of_succ_le (Nat.le_refl 3)

/-- The positive-reasons test strictly implies the presumptive one. -/
theorem reduction_strict : Strict Reduction Presumption :=
  ⟨fun _ h => h.1, ⟨occasion True False False id true, trivial, fun h => h.2⟩,
    occasion True True True id true, trivial,trivial⟩

/-- The hybrid test also strictly implies presumptive entitlement. -/
theorem hybrid_strict : Strict Hybrid Presumption :=
  ⟨fun _ h => h.1, ⟨occasion True False False id true, trivial, fun h => h.2.1⟩,
    hybrid_independent.both.imp fun _ h => h.2⟩

end PhilLib.Testimony
