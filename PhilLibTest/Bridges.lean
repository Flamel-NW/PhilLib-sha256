import PhilLib.Metaphysics.Atomism
import PhilLib.Metaphysics.Causation
import PhilLib.Metaphysics.Identity
import PhilLib.Science.Identification

/-! Cross-module regression tests for information, supervenience and atomicity. -/

open PhilLib
open PhilLib.Identification

section
variable {X B C : Type}

example (obs : X → B) (f : X → C) :
    Determines obs f ↔ Tests obs f :=
  (determination_equivalent_known obs f).trans (known_equivalent_tests obs f)

example (obs : X → B) (f : B → C) (p : Intension X) :
    Entails (Box (Indistinguishable (fun x => f (obs x))) p)
      (Box (Indistinguishable obs) p) :=
  (refinement_equivalent_knowledge obs _).mp (Determines.post obs f) p

example (obs : X → B) (p : Intension X) (x : X) (h : Box (Indistinguishable obs) p x) :
    p x := h x ((observation_s5 obs).refl x)

end

open PhilLib.Science in
example :
    ¬ Known (observe (U := Bool) (X := Bool) (Y := Bool)) (intervene true) ∧
    Known (fun m => (observe m, intervene true m))
      (intervene (U := Bool) (Y := Bool) true) :=
  ⟨intervention_unknown, fun _ _ e => (congrArg Prod.snd e).symm⟩

open PhilLib.Supervenience

example {W I P M : Type} (p : W → I → P) (m : W → I → M) (h : Strong p m) :
    Known p m :=
  (global_equivalent_known p m).mp (global_of_isomorphic (isomorphic_of_strong h))

example {W I P M : Type} (p : W → I → P) (m : W → I → M)
    (h : Known (fun z : W × I => (z.1, p z.1 z.2)) (fun z => m z.1 z.2)) :
    Weak p m :=
  (weak_equivalent_known p m).mpr h

example : ∃ s, Profile.joint s ∧ ¬ Profile.individual s :=
  Profile.individual_strict_joint.converseFails

example : ∃ s, ¬ Profile.within s ∧ ¬ Profile.fixed s :=
  Profile.weak_global_independent.neither

example : Comparison.Strict Profile.invariant Profile.separate :=
  Profile.invariant_strict_shared.trans Profile.shared_strict_separate

open PhilLib.Mereology

example {A : Type} (P : Relation A) (h : Parthood P) (wf : WellFounded (Proper P))
    (x : A) : ¬ Gunk P x :=
  fun hg => (gunk_iff_no_atom P x).mp hg (atomic_of_wellFounded P h wf x)

example : Atomic Regions.part ∧ StrongSupplementation Regions.part ∧
    ¬ WellFounded (Proper Regions.part) :=
  ⟨Regions.atomic, Regions.supplementation, Regions.not_wellFounded⟩

example : Gunk (fun x y : Nat => y ≤ x) 0 :=
  fun y _ => atomless_order.2 y

open PhilLib.Identity

example : ¬ RigidStructure Spheres.apart :=
  fun h => Spheres.invariant_failure ((invariant_pii_equivalent_rigidity _).mpr h)

example : ¬ Indiscernible (Enriched (Invariant Spheres.apart)) false true :=
  fun h => Bool.false_ne_true (pii_enriched _ _ _ h)

example : Determines (profile (fun p => ∃ z, p = Overlap Regions.part z)) id :=
  (pii_equivalent_determination _).mp (pii_overlap Regions.order Regions.supplementation)

open PhilLib.Causation PhilLib.Causation.Examples

example : Contingent redundant ∧ ¬ ButFor redundant ∧
    Contingent (swap redundant) ∧ ¬ ButFor (swap redundant) :=
  overdetermination_verdict redundant_overdetermined

example : Science.intervene false (asModel joint) joint.z = false :=
  ((butFor_equivalent_intervention joint).mp joint_verdict.1).2

example (s : Situation) (hs : Sufficient s) (ha : Avoidable s) :
    Science.intervene true (asModel s) ≠ Science.intervene false (asModel s) :=
  interventions_differ ((sufficient_contingent_iff hs).mpr ha)

example : ¬ ButFor irrelevant :=
  fun h => irrelevant_verdict.2.1 (butFor_strict_contingent.forward _ h)
