import PhilLib.Epistemology.Armchair
import PhilLib.Epistemology.FalseLemmas
import PhilLib.Epistemology.Reliability
import PhilLib.Epistemology.Regress
import PhilLib.Epistemology.Coherence
import PhilLib.Epistemology.Skepticism
import PhilLib.Epistemology.Evidence

/-! Regression checks for belief episodes, defenses, attribution and evidence. -/

namespace PhilLibTest.EpistemologyP2

open PhilLib Comparison

section
open FalseLemmas

example : Tripartite (Job.inference (fun _ => True)) ∧
    ¬ Augmented (Job.inference (fun _ => True)) ∧
    ¬ Relevant (Job.inference (fun _ => True)) :=
  ⟨(Job.case_one _).1, fun h => (Job.case_one _).2 h.2, Job.open_alternatives⟩

example : Relevant (Job.inference (fun _ => False)) ∧
    ¬ Clean (Job.inference (fun _ => False)) :=
  ⟨(Job.relevant_iff _).mpr (fun _ => False.elim), (Job.case_one _).2⟩

example : Augmented (Barn.view True) ∧ ¬ Relevant (Barn.view True) :=
  ⟨Barn.direct True, fun h => (Barn.relevant_iff True).mp h trivial⟩

example : Relevant (Barn.view False) := (Barn.relevant_iff _).mpr id

end

section
open Reliability

-- A wrong current output can pass the three-quarter test but never the perfect test.
example : Reliable id standard ⟨⟨(), false⟩, List.replicate 3 ⟨(), true⟩⟩ := by
  unfold Reliable Meets
  decide

example (others : List (Token Unit)) :
    ¬ Reliable id ⟨1, 1, by decide, by decide⟩ ⟨⟨(), false⟩, others⟩ := by
  intro h
  exact Bool.false_ne_true ((perfect_iff _ _).mp h ⟨(), false⟩ (List.mem_cons_self ..))

-- One threshold can hide rate differences even with a single internal description.
example : ∃ rates : Bool → Rate,
    Internal (fun _ => ()) (fun x => Meets standard (rates x)) ∧
    ¬ (∀ c, Internal (fun _ => ()) (fun x => Meets c (rates x))) := by
  let r : Bool → Rate := fun b => if b then standard else ⟨1, 1, by decide, by decide⟩
  refine ⟨r, ?_, fun h => ?_⟩
  · intro x y _
    have all (z) : Meets standard (r z) := by
      cases z <;> unfold Meets <;> simp [r, standard]
    exact propext ⟨fun _ => all y, fun _ => all x⟩
  · have eq := (all_cutoffs_iff _ _).mp h true false rfl
    simp [SameRate, r, standard] at eq

example : Strict (Internal (fun _ : Bool => ())) (Internal id) :=
  access_strict _ _ (fun _ _ _ => rfl) ⟨false, true, rfl, Bool.false_ne_true⟩

end

section
open Regress

example : Foundations branching ∧ ¬ Terminating branching := by
  constructor
  · intro x
    by_cases hb : branching.basic x
    · exact .base x hb
    · exact Rooted.step (s := branching) x (0 : Nat) ⟨hb, .inl rfl⟩
        (Rooted.base (s := branching) (0 : Nat) rfl)
  · exact fun h => h (fun i => i + 1) (fun i => ⟨Nat.succ_ne_zero i, .inr rfl⟩)

example : ¬ InfiniteDefense circle := by
  intro h
  obtain ⟨f, _, hc, hf⟩ := h circle.start
  exact circle_repeats _ hc hf

example : ¬ Foundations ascending :=
  fun h => regress_conflict.incompatible ⟨_, h,
    infinite_of_nonrepetition ascending ⟨fun _ => id, ascending_fresh⟩⟩

end

section
open Coherence

example : Redundant (triple true) ∧ ¬ SingleSupport (triple true) :=
  ⟨((deletion_iff _).mp (triple_coherent true)).2, collective_only⟩

-- Vacuous support on the empty domain of worlds does not give consistency.
example : ¬ Deductive (fun _ : Unit => fun _ : Empty => True) :=
  fun h => h.1.elim (fun w _ => nomatch w)

example (w : State) : ¬ (Accepts (triple true) w ∧ Accepts (triple false) w) :=
  fun h => rival_systems.incompatible ⟨w, h⟩

end

section
open Skepticism Paddock Tracking.Zoo

example : ¬ Transfer (Attributed policy .zebra false) (Attributed policy .zebra true) :=
  fun h => shift.2 (h _ _ shift.1 ((admissible false).2 _ zebra_entails))

example : ¬ Ordinary (Attributed policy .zebra true) :=
  skeptical_argument ⟨_, admissible true⟩ ⟨fixed_closed _ _ _, shift.2⟩

example : Transfer (Attributed policy .zebra true) (Attributed policy .zebra false) :=
  fun p q hp hi => scrutiny_strict.forward _ (fixed_closed _ _ _ p q hp hi)

end

section
open Evidence

example : EvidenceIsKnowledge (pair (fun b => b = true)) ∧
    ¬ InternalEvidence (pair (fun b => b = true)) :=
  ⟨fun _ _ => Iff.rfl,
    twin_obstruction _ (pair_twins _) (fun _ _ => id) (fun _ _ => id)⟩

example : InternalEvidence (pair (fun _ => True)) ∧ ¬ FactiveEvidence (pair (fun _ => True)) :=
  ⟨fun _ _ _ => rfl, fun h => Bool.false_ne_true (h false () trivial)⟩

-- A constant evidentialist standard ignores the difference in total evidence.
example : Evidentialist (pair (fun b => b = true)) (fun _ _ => False) ∧
    Determines (pair (fun b => b = true)).mental (fun _ => fun _ : Unit => False) :=
  ⟨fun _ _ _ => rfl, fun _ _ _ => rfl⟩

end

section
open Armchair

example : Language.Externalism.Variation split :=
  Language.Externalism.twins_variation ⟨split, selective_case.1⟩ selective_case.2.1

example : ¬ Link (atUse split none selective) :=
  selective_case.2.2.2.2.2.2

example (R : Relation (Option Bool)) :
    Link (atUse split none (fun q => Box R q none)) :=
  box_link R split selective_case.1 none

example : RealizableUnder (Background (W := Option Bool)) (omitOne commitment .closure) :=
  four_way.remove .closure

example : ¬ ImpliesUnder (Background (W := Option Bool))
    (commitment .access) (commitment .bridge) :=
  four_way.not_implies (by intro h; cases h)

end
end PhilLibTest.EpistemologyP2
