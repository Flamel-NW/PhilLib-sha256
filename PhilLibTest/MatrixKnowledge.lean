import PhilLib.Epistemology.FalseLemmas
import PhilLib.Epistemology.FrameScope
import PhilLib.Epistemology.Standards

namespace PhilLibTest.MatrixKnowledge

open PhilLib PhilLib.Comparison

-- panel: premise-tests | Which conditions strengthen justified true belief?
-- scope: Episodes have supported premises and alternatives covering actuality and the normal worlds.
-- limit: A direct observation can pass the premise test vacuously. Which alternatives count remains a separate choice.
namespace PremiseTests
open FalseLemmas

-- position: Justified true belief
abbrev Basic : Episode → Prop := Tripartite
-- position: Justified true belief with no false premises
abbrev CleanBasis : Episode → Prop := Augmented
-- position: Belief true throughout the relevant alternatives
abbrev Robust : Episode → Prop := Relevant
-- position: Both the premise and the alternatives tests
abbrev Combined : Episode → Prop := fun e => Augmented e ∧ Relevant e

private theorem variations : Independent CleanBasis Robust := by
  obtain ⟨⟨⟨a,c,n⟩,⟨b,r,m⟩⟩,⟨d,u,v⟩,⟨z,h,k⟩⟩ := independent_checks
  exact ⟨⟨⟨a.val,⟨a.property,c⟩,n⟩,⟨b.val,r,fun t => m t.2⟩⟩,
    ⟨d.val,⟨d.property,u⟩,v⟩,⟨z.val,fun t => h t.2,k⟩⟩

private theorem bothClean : Strict Combined CleanBasis := by
  obtain ⟨a,c,n⟩ := variations.leftOnly
  exact ⟨fun _ => And.left,⟨a,c,fun t => n t.2⟩,variations.both⟩

example : Strict CleanBasis Basic := augmentation_strict
example : Strict Robust Basic := by
  obtain ⟨a,c,n⟩ := variations.leftOnly
  obtain ⟨b,_,r⟩ := variations.both
  exact ⟨fun e => Gettier.jtb_of_knows e.model,⟨a,c.1,n⟩,⟨b,r⟩⟩
example : Strict Combined Basic := bothClean.trans augmentation_strict
example : Independent CleanBasis Robust := variations
example : Strict Combined CleanBasis := bothClean
example : Strict Combined Robust := by
  obtain ⟨a,r,n⟩ := variations.rightOnly
  exact ⟨fun _ => And.right,⟨a,r,fun t => n t.1⟩,variations.both⟩
end PremiseTests

-- panel: process-cutoffs | When can process verdicts extend to an evidentialist rule?
-- scope: Two cases, one proposition and one process type. Recorded tokens track current truth. Each cutoff may use a different rule.
-- limit: A missing or repeated token is permitted. A disagreement within one case can defeat extension without giving a conflict.
namespace ProcessCutoffs
open Standards Reliability

def perfect : Rate := ⟨1,1,by decide,by decide⟩

-- position: Equal rates on evidence duplicates
abbrev StableRates : Bridge Bool Unit Unit Unit → Prop := Stable id
-- position: Common rule at three quarters
abbrev Moderate : Bridge Bool Unit Unit Unit → Prop := Joint id standard
-- position: Common rule at one
abbrev Perfect : Bridge Bool Unit Unit Unit → Prop := Joint id perfect
-- position: Evidentialist and process constraints conflict at three quarters
abbrev Opposed : Bridge Bool Unit Unit Unit → Prop := Clash id standard

-- The true case scores 1 or 3/4. The false case scores 3/4 or 0.
private def records (flawless high : Bool) : Bridge Bool Unit Unit Unit :=
  paired (fun _ => False) fun x =>
    if x then [⟨(),true⟩,⟨(),true⟩,⟨(),flawless⟩] else List.replicate 3 ⟨(),high⟩

private theorem cutoff (f h : Bool) (c : Rate) :
    Joint id c (records f h) ↔
      (Reliable id c ⟨⟨(),true⟩,[⟨(),true⟩,⟨(),true⟩,⟨(),f⟩]⟩ ↔
        Reliable id c ⟨⟨(),false⟩,List.replicate 3 ⟨(),h⟩⟩) := by
  constructor
  · rintro ⟨j,fixes,agrees⟩
    exact (agrees true () _ rfl).symm.trans
      ((Iff.of_eq (congrFun (fixes true false rfl) ())).trans (agrees false () _ rfl))
  · intro same
    refine ⟨fun _ _ => Reliable id c ⟨⟨(),false⟩,List.replicate 3 ⟨(),h⟩⟩,fun _ _ _ => rfl,?_⟩
    rintro x _ a rfl
    cases x
    · exact Iff.rfl
    · exact same.symm

private theorem moderate (f h : Bool) : Moderate (records f h) ↔ h = true := by
  rw [Moderate,cutoff]
  cases f <;> cases h <;> unfold Reliable Meets <;> decide

private theorem perfectTest (f h : Bool) : Perfect (records f h) ↔ f = false := by
  rw [Perfect,cutoff]
  cases f <;> cases h <;> unfold Reliable Meets <;> decide

private theorem opposed (f : Bool) : Opposed (records f false) := by
  apply (Standards.conflict_iff id standard _).mpr
  refine ⟨Classical.byContradiction fun n => Bool.false_ne_true
    ((moderate f false).mp ((compatibility_iff id standard _).mpr n)),?_⟩
  rintro ⟨x,y,p,a,d,e,rfl,rfl,k,n⟩
  change x = y at e
  subst y
  exact n k

private theorem exclusion : Conflict Moderate Opposed := by
  exact ⟨⟨_,(moderate true true).mpr rfl⟩,⟨_,opposed false⟩,
    fun ⟨_,joint,clash⟩ => clash.incompatible joint⟩

example : Strict StableRates Moderate := cutoff_strict
example : Strict StableRates Perfect := by
  refine ⟨fun b s => (Standards.all_cutoffs_iff id b).mpr s perfect,
    ⟨_,(perfectTest false false).mpr rfl,?_⟩,cutoff_strict.witness⟩
  exact fun s => (opposed false).incompatible (cutoff_strict.forward _ s)
example : Conflict StableRates Opposed :=
  exclusion.strengthen cutoff_strict.forward cutoff_strict.witness
example : Independent Moderate Perfect := by
  exact ⟨⟨⟨_,(moderate true true).mpr rfl,fun k => Ne.symm Bool.false_ne_true ((perfectTest _ _).mp k)⟩,
    ⟨_,(perfectTest false false).mpr rfl,(opposed false).incompatible⟩⟩,
    ⟨_,(moderate false true).mpr rfl,(perfectTest false true).mpr rfl⟩,
    ⟨_,(opposed true).incompatible,fun k => Ne.symm Bool.false_ne_true ((perfectTest _ _).mp k)⟩⟩
example : Conflict Moderate Opposed := exclusion
example : Independent Perfect Opposed := by
  exact ⟨⟨⟨_,(perfectTest false true).mpr rfl,fun k => k.incompatible ((moderate false true).mpr rfl)⟩,
    ⟨_,opposed true,fun k => Ne.symm Bool.false_ne_true ((perfectTest _ _).mp k)⟩⟩,
    ⟨_,(perfectTest false false).mpr rfl,opposed false⟩,
    ⟨records true true,fun k => Ne.symm Bool.false_ne_true ((perfectTest _ _).mp k),
      fun k => k.incompatible ((moderate true true).mpr rfl)⟩⟩
end ProcessCutoffs

-- panel: epistemic-frames | Which modal frame conditions distinguish knowledge and belief?
-- scope: All binary relations on two worlds with every proposition available for the modal schemas.
-- limit: These tests classify a single relation. S5 and KD45 agree on carriers with at most one world.
namespace EpistemicFrames
open Epistemology

-- position: S4 knowledge frames
abbrev Preorder : Relation Bool → Prop := Frame.S4
-- position: S5 knowledge frames
abbrev Equivalence : Relation Bool → Prop := Frame.S5
-- position: KD45 belief frames
abbrev Belief : Relation Bool → Prop := KD45
-- position: KD45 with factivity
abbrev FactiveBelief : Relation Bool → Prop := fun r => KD45 r ∧ Frame.T r

private theorem strengthens : Strict Equivalence Preorder := by
  obtain ⟨r,p,n⟩ := Frame.s4_not_s5
  exact ⟨fun _ h => h.toS4,⟨r,p,n⟩,(FrameScope.strict_of_distinct Bool.false_ne_true).witness⟩

private theorem same : Equivalent Equivalence FactiveBelief := s5_iff_factive_kd45

example : Strict Equivalence Preorder := strengthens
example : Independent Preorder Belief := s4_kd45_independent
example : Strict FactiveBelief Preorder := same.eq ▸ strengthens
example : Strict Equivalence Belief := FrameScope.strict_of_distinct Bool.false_ne_true
example : Equivalent Equivalence FactiveBelief := same
example : Strict FactiveBelief Belief := by
  rw [← same.eq]
  exact FrameScope.strict_of_distinct Bool.false_ne_true
end EpistemicFrames

-- panel: mental-bridges | When do the knowledge and belief relations coincide?
-- scope: Two worlds with S5 knowledge, serial belief and knowledge implying belief for every proposition.
-- limit: No introspection axioms are imposed on belief. The witness failing both weaker conditions switches worlds at each step.
namespace MentalBridges
open Epistemology

structure Scene where
  k : Relation Bool
  b : Relation Bool
  strong : Frame.S5 k
  serial : Frame.Serial b
  accepts : KnowledgeImpliesBelief k b

-- position: Equal knowledge and belief relations
abbrev Collapse : Scene → Prop := fun s => s.k = s.b
-- position: Believing each believed proposition to be known
abbrev Confidence : Scene → Prop := fun s => BelievesKnowledge s.k s.b
-- position: Knowing that each belief is held
abbrev Awareness : Scene → Prop := fun s => KnowsBeliefs s.k s.b
-- position: Factive belief
abbrev Factivity : Scene → Prop := fun s => Frame.T s.b

private def scene (r : Relation Bool) (h : Frame.Serial r) : Scene :=
  ⟨fun _ _ => True,r,⟨⟨fun _ => trivial,fun _ _ _ _ _ => trivial⟩,fun _ _ _ => trivial⟩,
   h,(knowledge_belief_iff _ _).mpr fun _ _ _ => trivial⟩

private theorem variations : Independent Awareness Factivity := by
  let fixed := scene biased biased_kd45.1.serial
  let ident := scene Eq (fun x => ⟨x,rfl⟩)
  let full := scene (fun _ _ => True) (fun _ => ⟨true,trivial⟩)
  let flip := scene (fun x y => y = !x) (fun x => ⟨!x,rfl⟩)
  refine ⟨⟨⟨fixed,(knows_beliefs_iff _ _).mpr (fun _ _ _ _ h => h),biased_kd45.2⟩,
    ⟨ident,(Frame.t_iff _).mpr (fun _ => rfl),?_⟩⟩,
    ⟨full,(knows_beliefs_iff _ _).mpr (fun _ _ _ _ _ => trivial),
      (Frame.t_iff _).mpr (fun _ => trivial)⟩,
    ⟨flip,?_,fun h => Bool.false_ne_true ((Frame.t_iff _).mp h false)⟩⟩
  · exact fun h => Bool.false_ne_true ((knows_beliefs_iff _ _).mp h false true true trivial rfl)
  · exact fun h => Bool.false_ne_true ((knows_beliefs_iff _ _).mp h false true false trivial rfl)

private theorem same : Equivalent Collapse Confidence :=
  fun s => ⟨fun e => ((collapse_iff s.strong s.serial).mpr e).2,
    fun h => (collapse_iff s.strong s.serial).mp ⟨s.accepts,h⟩⟩

private theorem recovers : Equivalent Collapse (fun s => Awareness s ∧ Factivity s) := by
  intro s
  constructor
  · intro e
    change s.k = s.b at e
    change KnowsBeliefs s.k s.b ∧ Frame.T s.b
    rw [← e]
    exact ⟨(knows_beliefs_iff _ _).mpr s.strong.trans,(Frame.t_iff _).mpr s.strong.refl⟩
  · rintro ⟨a,t⟩
    funext x y
    exact propext ⟨fun k => (knows_beliefs_iff _ _).mp a x y y k ((Frame.t_iff _).mp t y),
      (knowledge_belief_iff _ _).mp s.accepts x y⟩

private theorem strongLeft : Strict Collapse Awareness := by
  obtain ⟨s,a,n⟩ := variations.leftOnly
  obtain ⟨b,h⟩ := variations.both
  exact ⟨fun _ e => ((recovers _).mp e).1,⟨s,a,fun e => n ((recovers _).mp e).2⟩,
    ⟨b,(recovers b).mpr h⟩⟩

private theorem strongRight : Strict Collapse Factivity := by
  obtain ⟨s,a,n⟩ := variations.rightOnly
  exact ⟨fun _ e => ((recovers _).mp e).2,⟨s,a,fun e => n ((recovers _).mp e).1⟩,
    strongLeft.witness⟩

example : Equivalent Collapse Confidence := same
example : Strict Collapse Awareness := strongLeft
example : Strict Collapse Factivity := strongRight
example : Strict Confidence Awareness := same.eq ▸ strongLeft
example : Strict Confidence Factivity := same.eq ▸ strongRight
example : Independent Awareness Factivity := variations
end MentalBridges

end PhilLibTest.MatrixKnowledge
