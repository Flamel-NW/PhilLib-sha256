import PhilLib.Epistemology.Standards

/-! Boundary checks for lifting token assessments to propositional verdicts. -/

namespace PhilLibTest.Standards

open PhilLib PhilLib.Comparison PhilLib.Evidence PhilLib.Reliability PhilLib.Standards

private def rest (x : Bool) := List.replicate 3 (Token.mk () x)

-- The proposition is true in just one case. Keeping evidence empty in both gives a genuine conflict.
-- probe: std_pair_conflict
example : Clash id standard (paired (fun _ => False) rest) := by
  apply (Standards.conflict_iff id standard _).mpr
  constructor
  · exact ⟨true,false,(),environment true,environment false,rfl,rfl,rfl,
      by unfold Reliable Meets; decide,by unfold Reliable Meets; decide⟩
  · rintro ⟨x,y,p,a,d,e,rfl,rfl,h,n⟩
    change x = y at e
    subst y
    exact n h

-- E = K separates the same two cases. Neither their samples nor their narrow descriptions change.
-- probe: std_pair_identity
example :
    let b := paired (fun x => x = true) rest
    EvidenceIsKnowledge b.profile ∧ ¬ InternalEvidence b.profile ∧ ∀ c, Joint id c b := by
  intro b
  refine ⟨fun _ _ => Iff.rfl,?_,(Standards.all_cutoffs_iff id b).mpr ?_⟩
  · intro internal
    exact Bool.false_ne_true (Eq.mp (congrFun (internal true false rfl) ()) rfl)
  · rintro x y p a d e rfl rfl
    have v : x = true ↔ y = true := Iff.of_eq (congrFun e ())
    have eq : x = y := by cases x <;> cases y <;> simp_all
    subst y
    exact rfl

private def twoTokens : Bridge Unit Unit Unit Unit where
  profile := ⟨fun _ => (),fun _ _ => True,fun _ _ => True,fun _ _ => True,fun _ _ => id⟩
  token _ _ a := a = environment true ∨ a = ⟨⟨(),true⟩,[⟨(),false⟩]⟩
  aligned := by
    rintro _ _ a (rfl | rfl) <;> exact ⟨fun _ => trivial,fun _ => rfl⟩

-- Two tokens of one proposition in one case can disagree even when E = K.
-- This rules out an extension before evidentialism imposes any further constraint.
-- probe: std_local_split
example : EvidenceIsKnowledge twoTokens.profile ∧ ¬ Joint id standard twoTokens ∧
    ¬ Clash id standard twoTokens := by
  have split : SplitOn twoTokens id standard id :=
    ⟨(),(),(),environment true,⟨⟨(),true⟩,[⟨(),false⟩]⟩,rfl,.inl rfl,.inr rfl,
      by unfold Reliable Meets; decide,by unfold Reliable Meets; decide⟩
  have impossible : ¬ ∃ j, Matches twoTokens id standard j := by
    rintro ⟨j,h⟩
    exact (extension_iff twoTokens id standard id).mp
      ⟨j,fun _ _ e => congrArg j e,h⟩ split
  exact ⟨fun _ _ => Iff.rfl,fun ⟨j,_,h⟩ => impossible ⟨j,h⟩,fun h => impossible h.right⟩

-- The rates one and three quarters agree at the lower cutoff and disagree at one.
-- probe: std_cutoff
example :
    let b := paired (fun _ => False) (fun _ => rest true)
    Joint id standard b ∧ Clash id ⟨1,1,by decide,by decide⟩ b := by
  intro b
  constructor
  · refine ⟨fun _ _ => True,fun _ _ _ => rfl,?_⟩
    rintro x ⟨⟩ a rfl
    cases x <;> unfold Reliable Meets <;> decide
  · apply (Standards.conflict_iff id _ _).mpr
    constructor
    · exact ⟨true,false,(),environment true,⟨⟨(),false⟩,List.replicate 3 ⟨(),true⟩⟩,
        rfl,rfl,rfl,by unfold Reliable Meets; decide,by unfold Reliable Meets; decide⟩
    · rintro ⟨x,y,p,a,d,e,rfl,rfl,h,n⟩
      change x = y at e
      subst y
      exact n h

private def partialSurvey : Bridge Unit Bool Unit Unit where
  profile := ⟨fun _ => (),fun _ _ => True,fun _ _ => True,fun _ _ => True,fun _ _ => id⟩
  token _ p a := p = true ∧ a = environment true
  aligned := by
    rintro _ _ a ⟨_,rfl⟩
    exact ⟨fun _ => trivial,fun _ => rfl⟩

-- Recording a positive token for one content leaves both choices open for the other.
-- probe: std_missing
example : ∃ j k, Evidentialist partialSurvey.profile j ∧ Evidentialist partialSurvey.profile k ∧
    Matches partialSurvey id standard j ∧ Matches partialSurvey id standard k ∧
    j () false ∧ ¬ k () false := by
  refine ⟨fun _ _ => True,fun _ p => p = true,fun _ _ _ => rfl,fun _ _ _ => rfl,
    ?_,?_,trivial,Bool.false_ne_true⟩ <;>
    rintro ⟨⟩ p a ⟨rfl,rfl⟩ <;> unfold Reliable Meets <;> decide

private def classified : Bridge Bool Unit Unit Bool where
  profile := Evidence.pair (fun _ => False)
  token x _ a := a = ⟨⟨x,x⟩,List.replicate 3 ⟨true,true⟩⟩
  aligned := by
    rintro _ _ a rfl
    exact Iff.rfl

-- Distinguishing process types splits the evidence duplicates. Pooling them restores agreement.
-- probe: std_classifier
example : Clash id standard classified ∧ Joint (fun _ => ()) standard classified := by
  constructor
  · apply (Standards.conflict_iff id standard _).mpr
    constructor
    · refine ⟨true,false,(),_,_,rfl,rfl,rfl,?_,?_⟩ <;> unfold Reliable Meets <;> decide
    · rintro ⟨x,y,p,a,d,e,rfl,rfl,h,n⟩
      change x = y at e
      subst y
      exact n h
  · refine ⟨fun _ _ => True,fun _ _ _ => rfl,?_⟩
    rintro x ⟨⟩ a rfl
    cases x <;> unfold Reliable Meets <;> decide

end PhilLibTest.Standards
