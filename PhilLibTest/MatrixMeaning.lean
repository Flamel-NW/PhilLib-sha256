import PhilLib.Language.Designation
import PhilLib.Mind.Identity
import PhilLib.Mind.JointReference

/-! Pairwise comparisons on specified carriers. Each question has its own vocabulary. -/

namespace PhilLibTest.MatrixMeaning
open PhilLib Comparison

-- panel: counterpart-designation | Can one term represent counterpart necessity?
-- scope: Lawful relations on a home subject and two twins in another world, using all world-indexed predicates and universal access.
-- limit: Stability concerns a partial bearer map. Identity agreement compares possibilities with the same existence guard. A selected twin cannot represent both twins for every test.
namespace CounterpartDesignation
open Worlds Counterpart Language.Designation

def Space := {C : Relation (Option Bool) // Lawful twins C}

-- position: Guarded designation
abbrev Guarded : Space → Prop := restrict (Lawful twins) (GuardedCode twins none false)
-- position: Stable guarded designation
abbrev Stable : Space → Prop := restrict (Lawful twins) (StableCode twins none false)
-- position: Designation required everywhere
abbrev Required : Space → Prop := restrict (Lawful twins) (RequiredCode twins none false)
-- position: Same possibilities as identity
abbrev Identity : Space → Prop := restrict (Lawful twins) (fun c => Equivalent (Could twins c none) (Could twins Eq none))

def home : Space :=
  ⟨Eq,lawful_twins.2.bound,fun _ => rfl,fun _ _ _ _ _ e => e⟩

def single : Space := by
  refine ⟨fun y z => y = z ∨ y = none ∧ z = some true,
    lawful_twins.2.bound,fun _ => .inl rfl,?_⟩
  rintro v y z hy hz (e|⟨rfl,rfl⟩)
  · exact e
  · exact (Bool.false_ne_true (Eq.trans hy (Eq.symm hz))).elim

theorem stableHome : Stable home :=
  (stable_iff twins none false (Eq.refl none)).mpr fun _ e => e.symm

theorem requiredSingle : Required single := by
  apply (required_iff twins none false single.val).mpr
  intro v
  cases v
  · exact ⟨none,⟨rfl,.inl rfl⟩,fun z p => (single.property.home false none z rfl p.1 p.2).symm⟩
  · refine ⟨some true,⟨rfl,.inr ⟨rfl,rfl⟩⟩,?_⟩
    rintro z ⟨m,rfl|⟨_,e⟩⟩
    · exact (Bool.false_ne_true m).elim
    · exact e

theorem disagreement : Conflict Stable Required := by
  refine ⟨⟨home,stableHome⟩,⟨single,requiredSingle⟩,?_⟩
  rintro ⟨c,s,r⟩
  exact Bool.false_ne_true (((joint_iff twins none false (c.property.self none)).mp ⟨s,r⟩).1 true)

theorem same : Equivalent Stable Identity := fun c =>
  (stable_iff twins none false (c.property.self none)).trans (agreement_iff twins none c).symm

theorem weaken (c : Space) (r : Required c) : Guarded c := by
  refine (guarded_iff twins none false c.val).mpr fun v y z m n p q => ?_
  obtain ⟨_,_,u⟩ := (required_iff twins none false c.val).mp r v
  exact (u y ⟨m,p⟩).trans (u z ⟨n,q⟩).symm

theorem stableStrict : Strict Stable Guarded :=
  ⟨fun _ ⟨b,_,k⟩ => ⟨b,k⟩,⟨single,weaken _ requiredSingle,
    fun h => disagreement.incompatible ⟨single,h,requiredSingle⟩⟩,disagreement.left⟩

example : Strict Stable Guarded := stableStrict
example : Strict Required Guarded := by
  obtain ⟨b,_,k⟩ := stableHome
  exact ⟨weaken,⟨home,⟨b,k⟩,fun r => disagreement.incompatible ⟨home,stableHome,r⟩⟩,disagreement.right⟩
example : Strict Identity Guarded := same.eq ▸ stableStrict
example : Conflict Stable Required := disagreement
example : Equivalent Stable Identity := same
example : Conflict Identity Required := same.eq ▸ disagreement
end CounterpartDesignation

-- panel: quantified-inventories | When do local and comprehensive quantification coincide?
-- scope: Two indices and two object labels. Each local occupant counts and every counted object occurs somewhere. Barcan uses universal accessibility.
-- limit: The fixed occurrence criterion concerns the occupants themselves. A constant quantifier range can still include absent individuals.
namespace QuantifiedInventories
open Inventory

-- position: Quantify only over local occupants
abbrev Here : Model Bool Bool → Prop := Local
-- position: Count every possible occupant
abbrev Broad : Model Bool Bool → Prop := Global
-- position: Barcan schema on the counted range
abbrev Barcan : Model Bool Bool → Prop := fun m => Quantified.Barcan (fun _ _ => True) m.counts
-- position: Invariant occurrence across indices
abbrev Fixed : Model Bool Bool → Prop := fun m => ¬ Variation m

def mixed : Model Bool Bool :=
  ⟨Eq,fun w x => w = x ∨ w = true,fun _ _ e => .inl e,fun _ x _ => ⟨x,rfl⟩⟩

theorem independent : Independent Here Broad := by
  let uniform : Model Bool Bool := localOnly (fun _ _ => True)
  refine ⟨⟨⟨localOnly Eq,fun _ _ e => e,?_⟩,⟨total Eq,fun _ _ h => h,?_⟩⟩,
    ⟨uniform,fun _ _ e => e,fun _ _ _ => trivial⟩,⟨mixed,?_,?_⟩⟩
  · exact fun h => Bool.false_ne_true (h false true ⟨true,rfl⟩)
  · exact fun h => Bool.false_ne_true (h false true ⟨true,rfl⟩)
  · exact fun h => Bool.false_ne_true (h true false (.inr rfl)).symm
  · exact fun h => (h false true ⟨true,rfl⟩).elim Bool.false_ne_true Bool.false_ne_true

theorem fixedBoth (m : Model Bool Bool) : Fixed m ↔ Here m ∧ Broad m := by
  constructor
  · intro h
    have pair (w) := (joint_range_iff w m).mpr (fun n => h ⟨w,n⟩)
    exact ⟨fun w => (pair w).1,fun w => (pair w).2⟩
  · exact fun h => (agreement_iff ⟨m,h.1⟩).mp h.2

theorem fixedBroad : Strict Fixed Broad := by
  obtain ⟨m,b,n⟩ := independent.rightOnly
  obtain ⟨u,h,k⟩ := independent.both
  exact ⟨fun t f => ((fixedBoth t).mp f).2,⟨m,b,fun f => n ((fixedBoth m).mp f).1⟩,
    u,(fixedBoth u).mpr ⟨h,k⟩⟩

example : Independent Here Broad := independent
example : Independent Here Barcan := (show Equivalent Broad Barcan from global_barcan).eq ▸ independent
example : Strict Fixed Here := by
  obtain ⟨m,h,n⟩ := independent.leftOnly
  exact ⟨fun t f => ((fixedBoth t).mp f).1,⟨m,h,fun f => n ((fixedBoth m).mp f).2⟩,fixedBroad.witness⟩
example : Equivalent Broad Barcan := global_barcan
example : Strict Fixed Broad := fixedBroad
example : Strict Fixed Barcan := (show Equivalent Broad Barcan from global_barcan).eq ▸ fixedBroad
end QuantifiedInventories

-- panel: mental-inventory | What follows from physical realization of a mental property?
-- scope: Two subjects and two property labels with a material bearer for every physical instance. Materiality can be stipulated without an instantiated physical property.
-- limit: Sufficiency and profile determination range only over this inventory. Substance duality needs a material companion and property duality an instantiated physical kind.
namespace MentalInventory
open MindBody

-- position: Type identity
abbrev Types : Inventory Bool Bool → Prop := Identity
-- position: Local physical realization
abbrev Realizers : Inventory Bool Bool → Prop := Realized
-- position: Material mental subjects
abbrev Tokens : Inventory Bool Bool → Prop := Token
-- position: Physical profiles determine mental profiles
abbrev Profiles : Inventory Bool Bool → Prop := fun m => Determines (physicalProfile m) (mentalProfile m)
-- position: Property duality
abbrev Properties : Inventory Bool Bool → Prop := PropertyDual
-- position: Substance duality
abbrev Substances : Inventory Bool Bool → Prop := SubstanceDual

-- One mental subject and no physical properties. A second, material
-- particular is available exactly when the switch is on.
def bare (other : Prop) : Inventory Bool Bool :=
  ⟨fun x _ => x = true,fun p => p = false,fun _ => False,
    fun x => x = false ∧ other,fun _ _ _ f => f.elim⟩

theorem bareGap (other : Prop) :
    ¬ Tokens (bare other) ∧ ¬ Profiles (bare other) ∧ ¬ Properties (bare other) := by
  refine ⟨fun h => Bool.false_ne_true (h true ⟨false,rfl,rfl⟩).1.symm,?_,
    fun ⟨_,_,f,_⟩ => f⟩
  intro h
  have e : physicalProfile (bare other) true = physicalProfile (bare other) false := by
    funext p
    exact propext ⟨fun k => k.1.elim,fun k => k.1.elim⟩
  have bad : mentalProfile (bare other) false false :=
    Eq.mp (congrFun (h true false e) false) ⟨rfl,rfl⟩
  exact Bool.false_ne_true bad.2

theorem dividedFacts :
    Substances (divided False) ∧ Properties (divided False) ∧ Profiles (divided False) := by
  refine ⟨⟨⟨false,⟨false,rfl,rfl⟩,fun h => h.elim Bool.false_ne_true id⟩,true,.inl rfl⟩,
    ⟨⟨false,rfl,⟨false,rfl⟩,Bool.false_ne_true⟩,true,rfl,true,rfl⟩,?_⟩
  intro x y e
  have k := congrFun e true
  cases x <;> cases y <;> simp_all [physicalProfile,divided]

theorem alone : Substances (bare True) :=
  ⟨⟨true,⟨false,rfl,rfl⟩,fun h => Bool.false_ne_true h.1.symm⟩,false,rfl,trivial⟩

theorem noCompanion : ¬ Substances (bare False) := fun ⟨_,_,_,f⟩ => f

theorem distributed : Properties duplicates :=
  ⟨⟨false,rfl,⟨true,.inr rfl⟩,Bool.false_ne_true⟩,true,rfl,true,.inl rfl⟩

theorem notMaterial : ¬ Tokens (divided False) :=
  ((substance_iff _).mp dividedFacts.1).1

theorem shared : Realizers common ∧ Tokens common ∧ Profiles common ∧ ¬ Properties common := by
  have r := identity_realized common common_identity.1
  exact ⟨r,realized_token _ r,realization_determines _ r,
    fun h => ((property_iff common).mp h).1 common_identity.1⟩

theorem sufficient : Strict Realizers Profiles :=
  ⟨realization_determines,
    ⟨divided False,dividedFacts.2.2,fun r => notMaterial (realized_token _ r)⟩,common,shared.1⟩

theorem noNonphysical {m : Inventory Bool Bool} (t : Tokens m) : ¬ Substances m :=
  fun h => ((substance_iff m).mp h).1 t

example : Strict Types Realizers := identity_strict
example : Strict Types Tokens := identity_strict.trans realized_strict
example : Strict Types Profiles := identity_strict.trans sufficient
example : Conflict Properties Types := type_conflict
example : Conflict Substances Types := by
  exact ⟨token_conflict.left,identity_strict.witness,
    fun ⟨m,d,h⟩ => noNonphysical (realized_token m (identity_realized m h)) d⟩
example : Strict Realizers Tokens := realized_strict
example : Strict Realizers Profiles := sufficient
example : Independent Properties Realizers := by
  exact ⟨⟨⟨divided False,dividedFacts.2.1,fun r => notMaterial (realized_token _ r)⟩,
    ⟨common,shared.1,shared.2.2.2⟩⟩,dual_realization,
    bare False,(bareGap False).2.2,fun r => (bareGap False).1 (realized_token _ r)⟩
example : Conflict Substances Realizers := by
  exact ⟨token_conflict.left,realized_strict.witness,fun ⟨m,d,h⟩ => noNonphysical (realized_token m h) d⟩
example : Independent Tokens Profiles := by
  exact ⟨⟨⟨duplicates,duplicate_gap⟩,⟨divided False,dividedFacts.2.2,notMaterial⟩⟩,
    ⟨common,shared.2.1,shared.2.2.1⟩,bare False,(bareGap False).1,(bareGap False).2.1⟩
example : Independent Properties Tokens := by
  exact ⟨⟨⟨divided False,dividedFacts.2.1,notMaterial⟩,⟨common,shared.2.1,shared.2.2.2⟩⟩,
    ⟨coinstantiated,coincident.2,realized_token _ coincident.1⟩,bare False,(bareGap False).2.2,(bareGap False).1⟩
example : Conflict Substances Tokens := token_conflict
example : Independent Properties Profiles := by
  exact ⟨⟨⟨duplicates,distributed,duplicate_gap.2⟩,⟨common,shared.2.2.1,shared.2.2.2⟩⟩,
    ⟨divided False,dividedFacts.2⟩,bare False,(bareGap False).2.2,(bareGap False).2.1⟩
example : Independent Substances Profiles := by
  exact ⟨⟨⟨bare True,alone,(bareGap True).2.1⟩,⟨common,shared.2.2.1,noNonphysical shared.2.1⟩⟩,
    ⟨divided False,dividedFacts.1,dividedFacts.2.2⟩,bare False,noCompanion,(bareGap False).2.1⟩
example : Independent Substances Properties := by
  exact ⟨⟨⟨bare True,alone,(bareGap True).2.2⟩,
    ⟨coinstantiated,coincident.2,noNonphysical (realized_token _ coincident.1)⟩⟩,
    ⟨divided False,dividedFacts.1,dividedFacts.2.1⟩,common,noNonphysical shared.2.1,shared.2.2.2⟩
end MentalInventory

-- panel: theoretical-reference | Does reference of one theoretical term require a unique theory realization?
-- scope: Two terms and two possible referents. The theory constrains whole assignments and the successor vocabulary recognizes a separately specified class of referents.
-- limit: The description ranges over possible values of the first component. Uniqueness of a value can coexist with several assignments and recognition can fail even with a unique assignment.
namespace TheoreticalReference
open FolkTheory

def candidate (t : Theory Bool Bool) (d : Bool) := ∃ f, t.realizes f ∧ f false = d

-- position: Unique joint assignment
abbrev Joint : Theory Bool Bool → Prop := JointRefers false
-- position: Determinate first component
abbrev Component : Theory Bool Bool → Prop := Refers false
-- position: Reduction to a recognized kind
abbrev Reduction : Theory Bool Bool → Prop := Reduced false
-- position: The unique candidate is recognized
abbrev Description : Theory Bool Bool → Prop := fun t => Language.The (candidate t) t.recognized

def settled (recognition : Prop) : Theory Bool Bool := ⟨fun f => f = id,fun _ => recognition⟩

theorem settles (r : Prop) : Joint (settled r) :=
  ⟨false,id,rfl,rfl,fun _ e => e⟩

theorem recognized : Reduction (settled True) :=
  ⟨false,⟨⟨id,rfl⟩,fun _ e => congrFun e false⟩,trivial⟩

theorem unrecognized : ¬ Reduction (settled False) := fun ⟨_,_,r⟩ => r

theorem description : Equivalent Reduction Description := by
  intro t
  constructor
  · rintro ⟨d,⟨⟨f,h⟩,k⟩,r⟩
    exact ⟨d,⟨f,h,k f h⟩,fun _ ⟨g,q,e⟩ => e.symm.trans (k g q),r⟩
  · rintro ⟨d,⟨f,h,_⟩,k,r⟩
    exact ⟨d,⟨⟨f,h⟩,fun g q => k _ ⟨g,q,rfl⟩⟩,r⟩

theorem distinctTests : Independent Joint Reduction := by
  let empty : Theory Bool Bool := ⟨fun _ => False,fun _ => False⟩
  refine ⟨⟨⟨settled False,settles False,unrecognized⟩,⟨partialTuple,?_,?_⟩⟩,
    ⟨settled True,settles True,recognized⟩,empty,fun ⟨_,_,f,_⟩ => f,fun ⟨_,_,f⟩ => f⟩
  · exact ⟨false,⟨⟨id,rfl⟩,fun _ h => h⟩,trivial⟩
  · exact fun h => partial_gap.2 ((all_iff false _).mp h true)

theorem strengthened : Strict Reduction Component :=
  ⟨fun _ ⟨d,h,_⟩ => ⟨d,h⟩,⟨settled False,joint_strict.forward _ (settles False),unrecognized⟩,
    settled True,recognized⟩

example : Strict Joint Component := joint_strict
example : Independent Joint Reduction := distinctTests
example : Independent Joint Description := description.eq ▸ distinctTests
example : Strict Reduction Component := strengthened
example : Strict Description Component := description.eq ▸ strengthened
example : Equivalent Reduction Description := description
end TheoreticalReference

end PhilLibTest.MatrixMeaning
