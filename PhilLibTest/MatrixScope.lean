import PhilLib.Metaphysics.TemporalOntology
import PhilLib.Science.Confirmation
import PhilLib.Science.Explanation
import PhilLib.Decision.SleepingBeauty

namespace PhilLibTest.MatrixScope
open PhilLib PhilLib.Comparison

-- panel: confirmation | Does raising the probability suffice for high probability?
-- scope: Four counts with positive evidence, hypothesis and complement. The rival in the likelihood ratio is exactly the complement.
-- limit: Failure to raise either side is possible. The absolute test compares the posterior with one half. A zero cell is allowed.
namespace Evidence
open Confirmation
-- position: Positive incremental confirmation
abbrev Increase : Table → Prop := Raises
-- position: Likelihood advantage
abbrev Advantage : Table → Prop := Favors
-- position: Posterior above one half
abbrev High : Table → Prop := Probable
-- position: Nontrivial deductive prediction
abbrev Prediction : Table → Prop := Predicts
-- position: Positive confirmation of the complement
abbrev Opposite : Table → Prop := fun t => Raises (complement t)

example : Equivalent Increase Advantage := bayes_likelihood
example : Strict Prediction Increase := prediction_strict
example : Strict Prediction Advantage := (show Equivalent Increase Advantage from bayes_likelihood).eq ▸ prediction_strict
example : Independent Increase High := probability_independent
example : Independent Advantage High := (show Equivalent Increase Advantage from bayes_likelihood).eq ▸ probability_independent
example : Conflict Increase Opposite := complement_conflict
example : Conflict Advantage Opposite := (show Equivalent Increase Advantage from bayes_likelihood).eq ▸ complement_conflict
example : Conflict Prediction Opposite :=
  complement_conflict.strengthen prediction_strict.forward prediction_strict.witness
example : Independent Prediction High := by
  refine ⟨⟨⟨⟨1,0,1,1,by decide,by decide,by decide⟩,?_,?_⟩,
    ⟨⟨2,1,1,1,by decide,by decide,by decide⟩,?_,?_⟩⟩,
    ⟨⟨2,0,1,1,by decide,by decide,by decide⟩,?_,?_⟩,
    ⟨⟨1,1,1,1,by decide,by decide,by decide⟩,?_,?_⟩⟩ <;>
    simp [High,Prediction,Probable,Predicts]
example : Independent Opposite High := by
  refine ⟨⟨⟨⟨1,2,1,1,by decide,by decide,by decide⟩,?_,?_⟩,
    ⟨⟨2,1,1,1,by decide,by decide,by decide⟩,?_,?_⟩⟩,
    ⟨⟨2,3,1,1,by decide,by decide,by decide⟩,?_,?_⟩,
    ⟨⟨1,1,1,1,by decide,by decide,by decide⟩,?_,?_⟩⟩ <;>
    simp [High,Opposite,Probable,complement,Raises]
end Evidence

-- panel: explanation | What does direction add to deductive explanation?
-- scope: Arguments evaluated on two Boolean coordinates. Direction, lawhood, truth and derivability are separately testable.
-- limit: The flagpole interpretation supplies the orientation. Derivability alone does not choose it.
namespace ExplanationTest
open Explanation
-- position: Deduction from true premises
abbrev Sound : Argument (Bool × Bool) → Prop := fun a => Derives a ∧ SoundPremises a
-- position: Deductive nomological test
abbrev Law : Argument (Bool × Bool) → Prop := DN
-- position: Directed explanation
abbrev Cause : Argument (Bool × Bool) → Prop := DirectedDN

example : Strict Cause Law := direction_strict
example : Strict Law Sound := law_strict
example : Strict Cause Sound := direction_strict.trans law_strict
end ExplanationTest

open TemporalOntology Inventory

-- panel: temporal-freedom | Which temporal inventories can coexist?
-- scope: Two dates with two object labels. Every local occupant counts and every counted object occurs somewhere. The occurrence profile is free.
-- limit: The shared witness has the same occupants on both dates. A third inventory witnesses failure of both compared readings under turnover.
namespace Free
-- position: Present occupants alone
abbrev Now : Model Bool Bool → Prop := Presentism
-- position: Past and present occupants
abbrev Block : Model Bool Bool → Prop := Growing earlier
-- position: All temporal occupants
abbrev AllDates : Model Bool Bool → Prop := Eternalism

private def fixed : Model Bool Bool := localOnly (fun _ _ => True)
private theorem common : Now fixed ∧ Block fixed ∧ AllDates fixed :=
  ⟨fun _ _ _ => trivial,fun _ _ => ⟨fun _ => Or.inl trivial,fun _ => trivial⟩,fun _ _ _ => trivial⟩

private theorem vary {P Q R : Model Bool Bool → Prop}
    (pq : Conflict (restrict Turnover P) (restrict Turnover Q))
    (pr : Conflict (restrict Turnover P) (restrict Turnover R))
    (qr : Conflict (restrict Turnover Q) (restrict Turnover R))
    (p : P fixed) (q : Q fixed) : Independent P Q := by
  obtain ⟨x,xp,xn⟩ := pq.incomparable.leftOnly
  obtain ⟨y,yq,yn⟩ := pq.incomparable.rightOnly
  obtain ⟨z,zr⟩ := pr.right
  exact ⟨⟨⟨x.val,xp,xn⟩,⟨y.val,yq,yn⟩⟩,⟨fixed,p,q⟩,
    ⟨z.val,fun h => pr.incompatible ⟨z,h,zr⟩,fun h => qr.incompatible ⟨z,h,zr⟩⟩⟩

private theorem flip {M : Type} {P Q : M → Prop} (h : Conflict P Q) : Conflict Q P :=
  ⟨h.right,h.left,fun ⟨x,q,p⟩ => h.incompatible ⟨x,p,q⟩⟩

example : Independent Now Block :=
  vary present_growing present_eternal growing_eternal common.1 common.2.1
example : Independent Now AllDates :=
  vary present_eternal present_growing (flip growing_eternal) common.1 common.2.2
example : Independent Block AllDates :=
  vary growing_eternal (flip present_growing) (flip present_eternal) common.2.1 common.2.2
end Free

-- panel: temporal-turnover | What changes when temporal occupants turn over?
-- scope: Keep the same two dates and readings. Require one object to occur only at the first date and another only at the second.
-- limit: Turnover removes the common witness used with free occurrence. It still admits each inventory separately.
namespace TurnoverTest
-- position: Present occupants alone
abbrev Now := restrict Turnover Free.Now
-- position: Past and present occupants
abbrev Block := restrict Turnover Free.Block
-- position: All temporal occupants
abbrev AllDates := restrict Turnover Free.AllDates
example : Conflict Now Block := present_growing
example : Conflict Now AllDates := present_eternal
example : Conflict Block AllDates := growing_eternal
end TurnoverTest

open SleepingBeauty

-- panel: waking | Can each pair of awakening constraints coexist?
-- scope: Natural weights with positive total Monday mass. Tuesday can have zero mass.
-- limit: Pairwise independence coexists with the proved three-way conflict. The two fairness readings jointly require zero Tuesday mass.
namespace Waking
-- position: Symmetry between the Tails centers
abbrev Symmetry := TailsSymmetry
-- position: Heads has probability one half after learning Monday
abbrev Monday := FairOnMonday
-- position: Heads has probability one half on awakening
abbrev Prior := PreservesPrior
example : Independent Symmetry Monday := by
  refine ⟨⟨⟨⟨5,1,1,by decide⟩,rfl,?_⟩,⟨⟨1,1,2,by decide⟩,rfl,?_⟩⟩,
    waking_trilemma.pq,⟨⟨4,2,1,by decide⟩,?_,?_⟩⟩ <;>
    simp [Monday,(fair_weights _).1,Symmetry,TailsSymmetry]
example : Independent Symmetry Prior := by
  refine ⟨⟨⟨⟨5,1,1,by decide⟩,rfl,?_⟩,⟨⟨3,2,1,by decide⟩,rfl,?_⟩⟩,
    waking_trilemma.pr,⟨⟨4,2,1,by decide⟩,?_,?_⟩⟩ <;>
    simp [Prior,(fair_weights _).2,Symmetry,TailsSymmetry]
example : Independent Monday Prior := by
  refine ⟨⟨⟨⟨1,1,2,by decide⟩,rfl,?_⟩,⟨⟨3,2,1,by decide⟩,rfl,?_⟩⟩,
    waking_trilemma.qr,⟨⟨4,2,1,by decide⟩,?_,?_⟩⟩ <;>
    simp [Monday,Prior,(fair_weights _).1,(fair_weights _).2]
end Waking

-- panel: positive-tuesday | What survives when Tuesday must have positive weight?
-- scope: Change only the lower bound for the Tuesday center to strictly positive.
-- limit: The two fairness requirements already conflict without symmetry. Positivity here does not force all three weights to be positive.
namespace Positive
abbrev Space := {w : Weights // 0 < w.t2}
-- position: Symmetry between the Tails centers
abbrev Symmetry : Space → Prop := fun w => TailsSymmetry w.val
-- position: Heads has probability one half after learning Monday
abbrev Monday : Space → Prop := fun w => FairOnMonday w.val
-- position: Heads has probability one half on awakening
abbrev Prior : Space → Prop := fun w => PreservesPrior w.val

example : Conflict Monday Prior := positive_tuesday_conflict
example : Independent Symmetry Monday := by
  refine ⟨⟨⟨⟨⟨5,1,1,by decide⟩,by decide⟩,rfl,?_⟩,⟨⟨⟨1,1,2,by decide⟩,by decide⟩,rfl,?_⟩⟩,
    ⟨⟨⟨1,1,1,by decide⟩,by decide⟩,rfl,rfl⟩,⟨⟨⟨4,2,1,by decide⟩,by decide⟩,?_,?_⟩⟩ <;>
    simp [Monday,(fair_weights _).1,Symmetry,TailsSymmetry]
example : Independent Symmetry Prior := by
  refine ⟨⟨⟨⟨⟨5,1,1,by decide⟩,by decide⟩,rfl,?_⟩,⟨⟨⟨3,2,1,by decide⟩,by decide⟩,rfl,?_⟩⟩,
    ⟨⟨⟨2,1,1,by decide⟩,by decide⟩,rfl,rfl⟩,⟨⟨⟨4,2,1,by decide⟩,by decide⟩,?_,?_⟩⟩ <;>
    simp [Prior,(fair_weights _).2,Symmetry,TailsSymmetry]
end Positive
end PhilLibTest.MatrixScope
