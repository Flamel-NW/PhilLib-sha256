import PhilLib.Ethics.Consequences
import PhilLib.Ethics.Complaints
import PhilLib.Ethics.Character
import PhilLib.Ethics.UniversalLaw
import PhilLib.Ethics.DoubleEffect
import PhilLib.Action.Intention
import PhilLib.Action.Reasons
import PhilLib.Action.Initiation
import PhilLib.Action.Histories
import PhilLib.Metaethics.Realism
import PhilLib.Metaethics.Embedding

/-! Tests for outcome assessments, accounts of action and moral commitments. -/

namespace PhilLibTest.Agency

open PhilLib PhilLib.Comparison

section Outcomes

open Consequences

-- The nonemptiness condition in representation cannot be dropped.
example : ¬ ∃ v : Unit → Nat, Equivalent (fun _ => False) (Act id v) := by
  rintro ⟨v,e⟩
  exact (e ()).mpr (fun _ => Nat.le_refl _)

example (x : Bool → Nat) :
    Equivalent (Optimal (fun _ => True) x x) (fun r => True ∧ Best x r.1 ∧ Best x r.2) :=
  separable x x _ (fun _ _ _ => ⟨trivial,trivial⟩)

example (out : Bool → Population.Population)
    (s : ∀ a b, (out a).size = (out b).size) :
    Equivalent (Unbeaten out Population.Average) (Unbeaten out Population.Total) :=
  (fixed out s).trans (total_iff out).symm

example : ¬ Compatible (Act menu Population.Population.welfare)
    (Unbeaten menu Population.Average) := welfare_conflict.incompatible

example : ¬ Implies (Unbeaten menu Population.Total) (Unbeaten menu Population.Average) := by
  intro h
  obtain ⟨a,k⟩ := welfare_conflict.left
  exact welfare_conflict.incompatible ⟨a,k,h a ((total_iff _ _).mpr k)⟩

end Outcomes

section Complaints

open Complaints

example : Accept burden false := (distributed_iff _).mpr rfl

example : Reject burden true :=
  ⟨false,true,fun i => by cases i <;> decide⟩

example : Consequences.Best (welfare burden 5) true :=
  (utility_iff burden 5 (by intro a i; cases a <;> cases i <;> decide) _).mpr
    (fun b => by cases b <;> decide)

example : ¬ Compatible (Accept burden) (Consequences.Best (welfare burden 5)) :=
  utility_conflict.incompatible

-- If both options tie at peak complaint, both pass.
example : Accept (fun a i : Bool => if i then 4 else if a then 1 else 2) true :=
  (matched _ _).mpr (fun b i => ⟨true,by cases b <;> cases i <;> decide⟩)

end Complaints

section Maxims

open UniversalLaw

example : Alone (loan (fun _ : Bool => True)) :=
  fun i _ => ⟨!i,by cases i <;> decide⟩

example : ¬ Viable (loan (fun _ : Bool => True)) := by
  intro h
  obtain ⟨j,n⟩ := h false trivial
  exact n trivial

-- The presence of a nonadopter changes the trust verdict.
example : Viable (loan (fun i : Bool => i = true)) :=
  (trust_iff ⟨fun i => i = true, true,rfl⟩).mpr ⟨false,by decide⟩

example : ¬ SelfDefeat (borrowing false) :=
  fun ⟨_,_,_,n⟩ => n trivial

end Maxims

section Conduct

open Character

example (s : Bool → Prop) (e : ¬ s false) :
    ¬ ∀ p : Profile Bool, (∀ i, s i → ActsWell p i) → Disposed p :=
  fun h => e ((coverage s).mp h false)

example : ∃ p : Profile Unit, Conforms (fun _ => True) p ∧ ¬ Disposed p :=
  (motive_strict ()).converseFails

example : ∃ p : Profile Bool, ActsWell p true ∧ ¬ Conforms (fun _ => True) p :=
  episode_independent.leftOnly

end Conduct

section Plans

open Intention DoubleEffect

example : Strict lamp.aim lamp.foreseen :=
  aim_strict.trans foresight_strict

-- A means cycle with no end adopts nothing.
example : ¬ ∃ d, Intended (⟨fun _ => False,Eq,fun _ => True⟩ : Plan Unit) d :=
  fun h => ((action_iff _).mp h).elim fun _ h => h

example : ¬ Permitted (routes True False True) :=
  fun h => means_block _ h ⟨rfl,rfl,trivial⟩

example : ¬ Permitted (routes False True True) :=
  fun h => h.2.2.1 ⟨rfl,rfl,trivial⟩

example : ¬ Permitted (routes False False False) :=
  fun h => h.2.2.2

example : Permitted (routes False False True) :=
  ⟨trivial,(routes_side ..).mpr id,fun h => h.2.2,trivial⟩

end Plans

section Motivation

open Reasons

example : ∃ r, Motive casesFour r ∧ ¬ Norm casesFour r :=
  independent.rightOnly

example : ¬ Equivalent (Factive casesFour) (Motive casesFour) :=
  fun h => Bool.noConfusion (((factive_iff _).mp h) (false,true) ⟨trivial,rfl⟩)

example : ¬ Equivalent (Motive casesFour) (Causal casesFour) :=
  fun h => Bool.noConfusion ((nondeviance _).mp h (false,false) trivial trivial)

example : ∃ d, Explained disturbance d ∧ ¬ Rationalized disturbance d :=
  explanation_strict.converseFails

end Motivation

section Initiators

open Initiation

example : Agent (pair True True) ∧ Event (pair True True) :=
  ⟨⟨(),rfl,trivial⟩,false,rfl,rfl,trivial⟩

example : ¬ Exclusive (pair True True) :=
  exclusion.impossible _ ⟨(),rfl,trivial⟩ ⟨false,rfl,rfl,trivial⟩

example : Source relayCase ∧ Event relayCase ∧ ¬ Agent relayCase :=
  ⟨.inr ⟨(),false,rfl,.edge ⟨rfl,rfl⟩⟩,⟨false,rfl,rfl⟩,
    fun ⟨_,h⟩ => Bool.noConfusion h⟩

end Initiators

section Futures

open Histories

example : ¬ Deterministic (branches id id) :=
  fun h => Bool.noConfusion (h true false rfl)

example : Settled (branches id (fun _ => false)) :=
  (settled_iff _).mpr (fun _ _ _ => rfl)

example : ¬ Alternative (branches id (PhilLib.Agency.result PhilLib.Agency.standby)) true :=
  fun h => PhilLib.Agency.frankfurt.2 ((controller _).mpr h)

example (r : Rule) (h : Deterministic r.1) (k : Requires r) : ∀ i, ¬ r.2 i :=
  fun i p => responsibility.impossible _ h k ⟨i,p⟩

end Futures

section Reports

open MoralClaims

example : Strict (Robust (S := Bool) (A := Unit)) Cognitive :=
  robust_strict.trans minimal_strict

example : Error (report (fun _ => false) True) :=
  ⟨cognitive_report _ _,fun _ => rfl⟩

example : ¬ Error stance :=
  fun h => h.1.1 ()

example : Cognitive (report id True) ∧ Expressive (report id True) :=
  ⟨cognitive_report _ _,fun _ => trivial⟩

example : ¬ Invariant (report id True) := by
  intro h
  have e : some false = some true := congrFun (h false true) ()
  contradiction

end Reports

section Inference

open NormEmbedding ManyValued

example (s : Sequent (Unit ⊕ Bool)) :
    AtStates s ↔ Consequence .classical s := consequence_iff s

example (p q : Sentence Unit Unit) :
    AtStates ⟨[p,conditional p q],q⟩ :=
  fun _ _ h => detach p q _ ⟨h _ (.head _),h _ (.tail _ (.head _))⟩

-- An uncertain standard can validate an implication without endorsing its antecedent.
example : ∃ live : Point Bool Unit → Prop,
    (∃ w, live w) ∧ Accept live (conditional (.atom (.inr ())) (.atom (.inr ()))) ∧
      ¬ Accept live (.atom (.inr ())) := by
  obtain ⟨live,⟨h,k⟩,e⟩ := unasserted (F := Bool) ()
  exact ⟨live,h,k,e⟩

-- A stronger embedded reading loses detachment.
example : ¬ ∀ q : Unit → Prop, ∀ w : Unit, True → (False → q w) → q w :=
  fun h => (shift_iff (fun _ : Unit => True) (fun _ => False)).mp h () trivial

example : Equivalent
    (factual (update (fun w : Point Bool Unit => w.1 true ∧ True) (.atom (.inr ()))))
    (fun v => v true) :=
  rectangular () (fun v => v true) (fun _ => True) ⟨fun _ => True,trivial,trivial⟩

end Inference

end PhilLibTest.Agency
