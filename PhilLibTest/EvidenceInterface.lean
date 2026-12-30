import PhilLib.Epistemology.Basing

/-! Examples and limits of the interface between relational and propositional tests. -/

namespace PhilLibTest.EvidenceInterface

open PhilLib PhilLib.Epistemology PhilLib.Evidence

-- All worlds are relevant. Belief tests the actual world, while normal
-- support tests a chosen world that can vary independently of actuality.
private def scene (normal : Bool → Bool) : Gettier.Model Bool where
  belief := Eq
  normal w v := v = normal w
  relevant _ _ := True
  consistent w := ⟨w,rfl⟩
  supported w := ⟨normal w,rfl⟩
  actual _ := trivial
  normal_possible _ _ _ := trivial

private def validEvidence (_ : Bool) (p : Intension Bool) := Valid p

private theorem identity (n : Bool → Bool) :
    EvidenceIsKnowledge (ofGettier (scene n) id validEvidence) :=
  fun _ _ => ⟨fun h => ⟨fun v _ => h v,fun v _ => h v⟩, fun k v => k.2 v trivial⟩

-- The adapter itself permits evidence to omit even a known tautology.
example : ¬ IncludesKnowledge (ofGettier (scene id) id (fun _ _ => False)) :=
  fun h => h true (fun _ => True) ⟨fun _ _ => trivial,fun _ _ => trivial⟩

-- With E = K, factivity and even reflexive normality, support can vary
-- between cases with identical evidence.
example : FactiveEvidence (ofGettier (scene id) id validEvidence) ∧
    Frame.Reflexive (scene id).normal ∧
    ¬ Evidentialist (ofGettier (scene id) id validEvidence) (boxAt (scene id).normal) := by
  refine ⟨only_factive _ ((identity_iff _).mp (identity id)).2,fun _ => rfl,?_⟩
  intro h
  have d := (support_evidentialist_iff (identity id)).mp h
  have e := d false true ((ofGettier_evidence_eq_iff (identity id) false true).mp rfl)
  exact Bool.false_ne_true ((congrFun e false).mp rfl)

-- Constant normal alternatives restore evidentialism. The rule still
-- supports propositions outside the evidence set and outside belief.
example :
    let m := scene (fun _ => true)
    let p : Intension Bool := fun v => v = true
    Evidentialist (ofGettier m id validEvidence) (boxAt m.normal) ∧
      boxAt m.normal false p ∧ ¬ validEvidence false p ∧ ¬ boxAt m.belief false p :=
  ⟨(support_evidentialist_iff (identity (fun _ => true))).mpr (fun _ _ _ => rfl),
    fun _ => id, fun h => Bool.false_ne_true (h false), fun h => Bool.false_ne_true (h false rfl)⟩

-- Even a permissive basing policy leaves the holding condition visible.
example :
    let m := scene (fun _ => true)
    ¬ Evidentialist (ofGettier m id validEvidence)
      (Based (boxAt m.normal) (boxAt m.belief) (fun _ _ => True)) := by
  intro m h
  have e := congrFun (h true false rfl) (fun v => v = true)
  have bad := e.mp ⟨fun _ => id,fun _ x => x.symm,trivial⟩
  exact Bool.false_ne_true (bad.2.1 false rfl)

-- Knowledge itself supplies no verdict about the adequacy of the basis.
example :
    let m := scene id
    let p : Intension Bool := fun _ => True
    Gettier.Knows m p true ∧
      ¬ Based (boxAt m.normal) (boxAt m.belief) (fun _ _ => False) true p := by
  intro m p
  have k : Gettier.Knows m p true := ⟨fun _ _ => trivial,fun _ _ => trivial⟩
  exact ⟨k,(based_of_known_iff k (fun _ _ => False)).mp⟩

-- A doxastic alternative outside the relevance range is permitted.
private def widerBelief : Gettier.Model Bool where
  belief _ _ := True
  normal := Eq
  relevant := Eq
  consistent w := ⟨w,trivial⟩
  supported w := ⟨w,rfl⟩
  actual _ := rfl
  normal_possible _ _ := id

example : ¬ ∀ p w, Gettier.Knows widerBelief p w ↔ Box widerBelief.relevant p w := by
  intro h
  have sub := (knowledge_belief_iff _ _).mp ((Gettier.relevance_alone_iff widerBelief).mp h)
  exact Bool.false_ne_true (sub false true trivial)

-- A vocabulary containing only the tautology cannot recover belief rows.
example :
    (∀ p : Intension Bool, Valid p →
      (boxAt (scene id).belief true p ↔ boxAt (scene id).belief false p)) ∧
      boxAt (scene id).belief true ≠ boxAt (scene id).belief false := by
  refine ⟨fun _ a => ⟨fun _ v _ => a v,fun _ v _ => a v⟩,?_⟩
  intro h
  have rows := (boxAt_eq_iff _ _ _ _).mp h
  exact Bool.false_ne_true ((congrFun rows true).mp rfl)

-- The Ford case still separates the two ranges at the true disjunction.
open PhilLib.Gettier.Ford in
example : boxAt Gettier.Ford.scene.jtbRange .barcelona conclusion ∧
    ¬ boxAt Gettier.Ford.scene.knowledgeRange .barcelona conclusion :=
  ⟨(Gettier.jtb_iff_box _ _ _).mp lucky_truth,
    fun h => not_known ((Gettier.knows_iff_box _ _ _).mpr h)⟩

end PhilLibTest.EvidenceInterface
