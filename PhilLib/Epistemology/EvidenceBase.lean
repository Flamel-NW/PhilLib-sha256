import PhilLib.Epistemology.Evidence

/-!
# What is included in a description of the subject?

Williamson (1997), p. 722 and note 11, separates an internal physical
description from a mental one that includes knowledge. Keep the epistemic
verdicts fixed while changing which agreements are tested.
-/

namespace PhilLib.Evidence

open Comparison
variable {X P M : Type}

/-- The chosen description determines the subject's knowledge set. -/
def FixesKnowledge (s : Profile X P M) := Determines s.mental s.knows

/-- Record knowledge as well as the earlier description. -/
def enrich (s : Profile X P M) : Profile X P (M × (P → Prop)) where
  mental x := (s.mental x,s.knows x)
  trueAt := s.trueAt
  knows := s.knows
  evidence := s.evidence
  factive := s.factive

/-- Under E = K the two supervenience questions have identical answers. -/
theorem base_iff :
    Equivalent (restrict (EvidenceIsKnowledge (X := X) (P := P) (M := M)) InternalEvidence)
      (restrict EvidenceIsKnowledge FixesKnowledge) := by
  intro s
  have e : s.val.evidence = s.val.knows := funext fun x => (s.property x).eq
  change Determines s.val.mental s.val.evidence ↔ Determines s.val.mental s.val.knows
  rw [e]

/-- This enrichment always fixes knowledge, regardless of the evidence rule. -/
theorem enriched (s : Profile X P M) : FixesKnowledge (enrich s) :=
  Determines.post (enrich s).mental Prod.snd

/-- The known truth in a twin scenario would also be known in the bad case. -/
theorem no_twins :
    Implies (FixesKnowledge (X := X) (P := P) (M := M)) (fun s => ¬ Twins s) := by
  rintro s h ⟨x,y,p,e,a,b⟩
  exact Determines.refute_verdict e a (fun k => b (s.factive y p k))
    (h.trans (Determines.post s.knows (fun v => v p)))

/-- The original obstruction is genuine but cannot occur on the enriched base. -/
theorem base_conflict :
    Conflict (Twins (X := Bool) (P := Unit) (M := Unit)) FixesKnowledge := by
  let s : Profile Bool Unit Unit := { pair (fun _ => False) with
    knows := fun _ _ => False, factive := fun _ _ h => h.elim }
  exact ⟨⟨_, pair_twins (fun x => x = true)⟩, ⟨s,fun _ _ _ => rfl⟩,
    fun ⟨m,t,k⟩ => no_twins m k t⟩

/-- Holding the evidence rule fixed, the enriched base can support E = K
and evidence supervenience even when the original base could not. -/
theorem enrichment_strict :
    Strict (restrict (EvidenceIsKnowledge (X := Bool) (P := Unit) (M := Bool)) InternalEvidence)
      (restrict EvidenceIsKnowledge (fun s => InternalEvidence (enrich s))) := by
  let p : Profile Bool Unit Bool := { pair (fun x => x = true) with mental := id }
  let q : Profile Bool Unit Bool := { p with mental := fun _ => false }
  have ep : EvidenceIsKnowledge p := fun _ _ => Iff.rfl
  have eq : EvidenceIsKnowledge q := fun _ _ => Iff.rfl
  have eq' : EvidenceIsKnowledge (enrich q) := eq
  refine ⟨fun m h x y e => h x y (congrArg Prod.fst e), ⟨⟨q,eq⟩,?_,?_⟩,
    ⟨⟨p,ep⟩,fun x y e => congrArg p.evidence e⟩⟩
  · exact (base_iff ⟨_,eq'⟩).mpr (enriched q)
  · intro h
    exact no_twins q ((base_iff ⟨_,eq⟩).mp h) ⟨true,false,(),rfl,rfl,Bool.false_ne_true⟩

end PhilLib.Evidence
