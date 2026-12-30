import PhilLib.Decision.Newcomb
import PhilLib.Epistemology.Agreement
import PhilLib.Epistemology.BeliefScope
import PhilLib.Epistemology.Closure
import PhilLib.Epistemology.PublicAnnouncement
import PhilLib.Science.Identification
import PhilLib.Science.RavenScope

/-! Boundary cases for the interpretations in catalog/checks/knowledge.json. -/

namespace PhilLibTest.KnowledgeFidelity

open PhilLib Comparison

section
open Newcomb

-- With three hits out of four, a prize twice the bonus makes EDT indifferent.
-- No strict reversal occurs, but CDT still supplies a strict ranking.
example :
    let p := symmetric ⟨1, 2, by decide, by decide⟩ 3 1 (by decide)
    ¬ Reversal (EDT p) (CDT p) ∧ ¬ (∀ x y, EDT p x y ↔ CDT p x y) := by
  intro p
  have notAbove : ¬ AboveThreshold p := by unfold AboveThreshold; decide
  have notBelow : ¬ BelowThreshold p := by unfold BelowThreshold; decide
  exact ⟨fun h => notAbove ((reversal_iff p).mp h), fun h => notBelow ((agreement_iff p).mp h)⟩
end

-- Equal posteriors can have distinct representations.
example :
    let a : Agreement.Rate := ⟨1, 2, by decide, by decide⟩
    let b : Agreement.Rate := ⟨2, 4, by decide, by decide⟩
    Agreement.Same a b ∧ a ≠ b := by
  intro a b
  exact ⟨rfl, fun h => (by decide : (1 : Nat) ≠ 2) (congrArg Agreement.Rate.num h)⟩

-- Success on an impossible input gives no live witnesses even for a flat rank.
example (q : Intension Bool) :
    let B := BeliefRevision.revise (fun _ _ => 0) false (fun _ => False)
    Entails B q ∧ Entails B (BeliefRevision.complement q) :=
  ⟨fun _ h => h.1.elim, fun _ h => h.1.elim⟩

section
open Epistemology

-- Restriction to a single atom can still quantify over every proposition.
-- Under all valuations the atom realizes the Moore conjunction as well.
example {W : Type} {M : Relation W} {K : Operator W} (h : FactiveConjunctive K)
    (onlyAtom : ∀ v : Unit → Intension W,
      Entails (Modal.eval M v (.atom ())) (Diamond M (K (Modal.eval M v (.atom ()))))) :
    Omniscient K :=
  fitch h (fun p => onlyAtom (fun _ => p))

-- Testing one fixed valuation is strictly weaker.
example :
    let K := Box (fun _ _ : Bool => True)
    let p : Intension Bool := fun _ => True
    Entails p (Diamond Eq (K p)) ∧ ¬ Omniscient K :=
  ⟨fun x _ => ⟨x, rfl, fun _ _ => trivial⟩,
    fun h => (by decide : false ≠ true) (h (fun x => x = true) true rfl false trivial)⟩

-- Bp → KBp can hold while Bp → BKp fails for the same pair of relations.
example :
    ∃ K B : Relation Bool, KnowledgeImpliesBelief K B ∧ KnowsBeliefs K B ∧
      ¬ BelievesKnowledge K B := by
  obtain ⟨k, b, _, _, _, h⟩ := knows_beliefs_without_converse
  exact ⟨k, b, h⟩

-- The shared-successor construction in Halpern, Samet and Segev (2009),
-- Proposition A.2, and the cell construction give the same K under KD45.
example {W : Type} {B : Relation W} (hb : KD45 B) (x y : W) :
    BeliefScope.cell B x y ↔ ∃ z, B x z ∧ B y z := by
  constructor
  · intro e
    obtain ⟨z, hz⟩ := hb.serial x
    exact ⟨z, hz, (congrFun e z).mp hz⟩
  · rintro ⟨z, xz, yz⟩
    exact Eq.trans (BeliefScope.successor_cell hb x z xz)
      (Eq.symm (BeliefScope.successor_cell hb y z yz))
end

-- Seriality after an announcement is only required at surviving worlds.
example :
    PublicAnnouncement.PreservesSeriality (Eq : Relation Bool) ∧
    ¬ Frame.Serial (PublicAnnouncement.restrict Eq (fun b : Bool => b = true)) := by
  refine ⟨(PublicAnnouncement.seriality_iff_reflexive _).mpr (fun _ => rfl), ?_⟩
  intro h
  obtain ⟨_, _, e, _⟩ := h false
  cases e

-- A successful Moore announcement may have no possible execution.
example :
    let p : Intension Bool := fun _ => True
    PublicAnnouncement.Successful Eq (PublicAnnouncement.moore p) ∧
      ¬ ∃ w, PublicAnnouncement.moore p Eq w :=
  ⟨(PublicAnnouncement.moore_success_iff _ _).mpr (fun _ _ _ _ => trivial),
    fun ⟨_, _, no⟩ => no (fun _ _ => trivial)⟩

-- A radius that misses the actual point need not exclude an actual error.
example :
    let m : Tracking.Model Bool := ⟨false, fun _ _ => 1, fun _ => true⟩
    let p : Intension Bool := fun w => w = true
    Tracking.Safe m 0 p ∧ Tracking.Believes m m.actual p ∧ ¬ p m.actual :=
  ⟨fun _ h => (Nat.not_succ_le_zero 0 h).elim, rfl, by decide⟩

-- Both treatment values occur in the natural records. Without homogeneity,
-- this coverage does not determine the outcome under forced treatment.
example :
    (∀ x, ∃ u, Science.direct.treatment u = x) ∧
    Science.observe Science.direct = Science.observe Science.commonCause ∧
    Science.intervene true Science.direct ≠ Science.intervene true Science.commonCause :=
  ⟨fun x => ⟨x, rfl⟩, Science.same_observations, Science.different_interventions⟩

section
open Ravens Confirmation

-- Withholding positive support can agree with a strictly negative update.
example :
    let t : Table := ⟨1, 2, 2, 1, by decide, by decide, by decide⟩
    let r : Rule Observation := fun h x => h.antecedent x ∧ h.consequent x
    Positive r ∧ Irrelevant ravensBlack r ∧ Agrees t r ∧ Raises (complement t) := by
  intro t r
  refine ⟨fun _ _ a b => ⟨a, b⟩, fun _ h p => h p.1, ?_, ?_⟩
  · unfold Agrees Raises
    simp [r, ravensBlack, t]
  · unfold Raises complement
    decide
end

end PhilLibTest.KnowledgeFidelity
