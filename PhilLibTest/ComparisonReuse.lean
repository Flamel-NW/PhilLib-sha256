import PhilLib.Foundations
import PhilLib.Science.RavenScope
import PhilLib.Ethics.RightsScope

/-! Transport tests with partial model coverage and changes to admissible cases. -/

namespace PhilLibTest.ComparisonReuse

open PhilLib PhilLib.Comparison PhilLib.Semantics

private def withTag : Satisfaction Bool (Bool × Bool) := fun m p => m.1 = p
private def plain : Satisfaction Bool Bool := fun m p => m = p
private def stripTag : Translation withTag plain :=
  ⟨id, fun m => (m,false), fun _ _ => Iff.rfl⟩

-- A tag is invisible to both theories, even when their sentences differ.
example (Γ Δ : Theory Bool) (k : BinaryClaim) :
    denotesClaim (Models withTag Γ) (Models withTag Δ) k ↔
      denotesClaim (Models plain (stripTag.image Γ)) (Models plain (stripTag.image Δ)) k := by
  apply Alignment.translated_claim stripTag Γ Δ
  intro r m h
  exact ⟨m.1, by cases r <;> exact h⟩

-- No expansion of the omitted tagged models is needed.
example : ¬ ∀ m, ∃ n, stripTag.reduct n = m := by
  intro onto
  obtain ⟨n, h⟩ := onto (true,true)
  exact Bool.false_ne_true (congrArg Prod.snd h)

private def onlyTrue : Translation plain (fun (_ : Unit) (p : Bool) => true = p) :=
  ⟨id, fun _ => true, fun _ _ => Iff.rfl⟩

-- Preserving sentence truth alone allows one side of a conflict to disappear.
example :
    Conflict (plain · true) (plain · false) ∧
    ¬ Conflict ((plain · true) ∘ onlyTrue.reduct) ((plain · false) ∘ onlyTrue.reduct) := by
  refine ⟨⟨⟨true,rfl⟩, ⟨false,rfl⟩, ?_⟩, ?_⟩
  · rintro ⟨m, t, f⟩
    exact (Ne.symm Bool.false_ne_true) (t.symm.trans f)
  · intro h
    obtain ⟨m, f⟩ := h.right
    exact (Ne.symm Bool.false_ne_true) f

-- One omitted side is already enough to refute coverage.
example : ¬ CoversRegions onlyTrue.reduct (plain · true) (plain · false) := by
  intro cover
  obtain ⟨_,f,_⟩ := cover .secondOnly false ⟨rfl, Bool.false_ne_true⟩
  exact (Ne.symm Bool.false_ne_true) f

-- Dropping the outside model is invisible to all eight comparisons of two
-- conflicting positions. The complete occupancy profile still changes.
example :
    let P := fun x : Option Bool => x = some true
    let Q := fun x : Option Bool => x = some false
    (∀ k, denotesClaim P Q k ↔ denotesClaim (P ∘ some) (Q ∘ some) k) ∧
      ¬ CoversRegions some P Q := by
  intro P Q
  have no : ¬ Compatible P Q := by
    rintro ⟨x,rfl,h⟩
    cases h
  have lost : ¬ Compatible (P ∘ some) (Q ∘ some) :=
    fun ⟨x,p,q⟩ => no ⟨some x,p,q⟩
  constructor
  · apply matrix_agreement_iff.mpr
    exact ⟨iff_of_false no lost,
      iff_of_true ⟨some true,rfl,by decide⟩ ⟨true,rfl,by decide⟩,
      iff_of_true ⟨some false,rfl,by decide⟩ ⟨false,rfl,by decide⟩,
      iff_of_false (fun h => no h.both) (fun h => lost h.both)⟩
  · intro cover
    obtain ⟨x,p,q⟩ := cover .neither none ⟨by decide,by decide⟩
    cases x
    · exact q rfl
    · exact p rfl

-- A redescription of the stronger reading cannot create a new witness.
example {M : Type} {P Q R : M → Prop} (e : Equivalent R (fun m => P m ∧ Q m)) :
    Strict R P ↔ Strict (fun m => P m ∧ Q m) P :=
  Strict.congr e (fun _ => Iff.rfl)

open PhilLib.Ravens PhilLib.Ravens.Scope PhilLib.Ravens.Observation

-- Use the numerical restriction from the two-position exchangeability diagnostic.
private abbrev Balanced := {s : Sample //
    s.noRaven + s.noBlackShoe + s.noWhiteShoe ≤ s.noWhiteRaven}

-- All three indispensable tables can meet the restriction. The argument does
-- not assume that an arbitrary sampling process is exchangeable.
example :
    MinimalSufficient (fun _ : Balanced => True)
      (fun i s => pairFamily RavenNeutral (Neutral blackShoe) i s.val)
      (fun s => RavenOnly s.val) := by
  apply (neutrality_minimal.pullback_iff (fun s : Balanced => s.val)).mpr
  let both : Balanced := ⟨⟨8,2,2,1,1,1,3,by decide,by decide⟩,by decide⟩
  let raven : Balanced := ⟨⟨8,1,3,1,1,1,3,by decide,by decide⟩,by decide⟩
  let shoe : Balanced := ⟨⟨7,2,3,1,1,1,3,by decide,by decide⟩,by decide⟩
  refine ⟨⟨both,trivial,?_⟩, ?_⟩
  · rintro (_ | _)
    · unfold pairFamily Neutral
      decide
    · unfold pairFamily RavenNeutral
      decide
  · rintro (_ | _)
    · refine ⟨raven,trivial,?_,fun h => h.2.2 ((supports_iff _ _).mpr (by decide))⟩
      rintro (_ | _) ne
      · exact (ne rfl).elim
      · unfold pairFamily RavenNeutral
        decide
    · refine ⟨shoe,trivial,?_,fun h => h.2.2 ((supports_iff _ _).mpr (by decide))⟩
      rintro (_ | _) ne
      · unfold pairFamily Neutral
        decide
      · exact (ne rfl).elim

-- Restricting to joint cases keeps the implication but destroys deletion tests.
example :
    let Both := {s : Sample // RavenNeutral s ∧ Neutral blackShoe s}
    ¬ MinimalSufficient (fun _ : Both => True)
      (fun i s => pairFamily RavenNeutral (Neutral blackShoe) i s.val)
      (fun s => RavenOnly s.val) := by
  intro Both h
  obtain ⟨s,_,_,no⟩ := ((neutrality_minimal.pullback_iff
    (fun s : Both => s.val)).mp h).2 true
  exact no (neutrality_strict.forward _ s.property)

open PhilLib.SocialChoice.Sen.RightsScope in
-- Attaching a tag to a social rule preserves each deletion, with Pareto fixed.
example :
    MinimalConflict (fun x : Rule × Bool => RespectsPareto Safe x.1)
      (fun i x => tripleFamily (Ranks Safe) (RespectsRights Safe) (IIA Safe) i x.1) := by
  apply (safe_minimal.pullback_iff (fun x : Rule × Bool => x.1)).mpr
  intro i
  obtain ⟨f,h⟩ := safe_minimal.remove i
  exact ⟨(f,false),h⟩

end PhilLibTest.ComparisonReuse
