import PhilLib.Foundations.Reflection
import PhilLib.Epistemology.EvidenceBase
import PhilLib.Language.TruthSupport
import PhilLib.Logic.Disjunctive
import PhilLib.Logic.RankingAgreement

/-! Regression examples for the reviewed proof boundaries. -/

namespace PhilLibTest.Origins
open PhilLib Comparison

section
open Defeasible
-- Lemma 13 uses s₀, s₁, s₂. Here they are some true, none, some false.
-- The antecedent covers all three. The extra assumption excludes s₁.
example :
    let s := minimal partialOrder
    let p : Intension (Option Bool) := fun _ => True
    let q : Intension (Option Bool) := fun x => x ≠ none
    let c : Intension (Option Bool) := fun x => x ≠ some false
    Accept s p c ∧ ¬ Accept s p (fun x => x = none) ∧
      ¬ Accept s (BeliefRevision.expand p q) c := by
  refine ⟨?_,?_,?_⟩
  · rintro x h rfl
    exact h.2 none trivial ⟨rfl,rfl⟩
  · intro h
    have e := h (some true) ⟨trivial,fun _ _ a => by cases a.2⟩
    cases e
  · intro h
    exact h (some false) ⟨⟨trivial,by decide⟩,fun _ a edge => a.2 edge.1⟩ rfl

example : Disjunctive (minimal partialOrder) ∧ ¬ Rational (minimal partialOrder) :=
  ⟨one_edge,partial_not_rational⟩

example : ∃ s : BeliefRevision.Change (Option Bool),
    Regular s ∧ Cumulative s ∧ Disjunctive s ∧ ¬ Rational s := by
  obtain ⟨m,d,n⟩ := cumulative_strict.converseFails
  exact ⟨m.val,m.property.1,m.property.2,d,n⟩

example {W : Type} (s : BeliefRevision.Change W) (r : Regular s) (h : Rational s) :
    Disjunctive s := rational_disjunctive ⟨s,r⟩ h
end

section
open Evidence
example : Twins (pair (fun b => b = true)) := pair_twins _
example : ¬ Twins (enrich (pair (fun b => b = true))) := no_twins _ (enriched _)
example {X P M : Type} (s : Profile X P M) (e : EvidenceIsKnowledge s) :
    InternalEvidence (enrich s) :=
  (base_iff ⟨enrich s,e⟩).mpr (enriched _)

example : ∃ s : Profile Bool Unit Bool, EvidenceIsKnowledge s ∧
    InternalEvidence (enrich s) ∧ ¬ InternalEvidence s := by
  obtain ⟨m,h,n⟩ := enrichment_strict.converseFails
  exact ⟨m.val,m.property,h,n⟩
end

section
open Semantics Translation
example : ∃ Δ, embed.Conservative (fun _ => False) Δ ∧ ¬ embed.Expands (fun _ => False) Δ :=
  expansion_strict.converseFails

example : ¬ Isolates twoLetters (fun _ => False) := by
  intro h
  obtain ⟨p,c,_⟩ := h none (fun _ a => a.elim)
  exact c trivial

example : Isolates (fun b p : Bool => b ≠ p) (fun _ => False) :=
  fun m _ => ⟨m, fun h => h rfl, fun _ _ h => Classical.byContradiction h⟩
end

section
open Language.FixedPointTruth
example : ¬ Grounded denial () := by
  have g := liar_gap denial (i := ()) rfl
  exact fun h => h.elim g.1 g.2

example : Transparent denial (fun _ => ⟨True,True⟩) :=
  (denial_iff _).mpr (.inr ⟨trivial,trivial⟩)

example : ¬ ConsistentFix denial (fun _ => ⟨True,True⟩) :=
  fun h => h.2 () ⟨trivial,trivial⟩

example : UniqueConsistent denial := denial_unique
end

section
open Interactions
private theorem bothRanks : ∃ e : Bool → Nat, ∀ x y, e x = e y → x = y := by
  refine ⟨fun b => if b then 1 else 0,?_⟩
  decide

example : Independent FlatReading (DecidesAt false) :=
  untied_independent _ ⟨false,true,Bool.false_ne_true⟩ bothRanks

example : Conflict (restrict SameTies FlatReading) (restrict SameTies (DecidesAt false)) :=
  ties_conflict _ ⟨false,true,Bool.false_ne_true⟩ bothRanks

example : ¬ Conflict (restrict SameTies FlatReading) (restrict SameTies (DecidesAt ())) := by
  intro h
  obtain ⟨x,y,n⟩ := ((conflict_iff _).mp h).1
  exact n (Subsingleton.elim x y)

example : SameTies ((fun (_ b : Bool) => if b then 1 else 0),
    (fun (_ b : Bool) => if b then 0 else 1)) := by
  unfold SameTies
  decide
end
end PhilLibTest.Origins
