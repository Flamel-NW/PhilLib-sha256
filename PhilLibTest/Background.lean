import PhilLib.Logic.MinimalConflict
import PhilLib.Logic.Interactions
import PhilLib.Ethics.LiberalParadox
import PhilLib.Metaphysics.PersonalIdentity
import PhilLib.Science.Ravens

/-!
# Regressions for fixed backgrounds and removable commitments

The direct imports exercise the package without the umbrella import.
-/

open PhilLib PhilLib.Comparison

section
open Frame Epistemology Interactions

-- Factivity removes every KD45 countermodel to S5 while preserving a joint witness.
example : Strict (S5 (W := Bool)) KD45 ∧ EquivalentUnder T (S5 (W := Bool)) KD45 ∧
    CompatibleUnder T (S5 (W := Bool)) KD45 ∧ ¬ StrictUnder T (S5 (W := Bool)) KD45 := by
  have agree : EquivalentUnder T (S5 (W := Bool)) KD45 :=
    fun r => ⟨s5_kd45.forward r.val,
      fun k => (s5_iff_factive_kd45 r.val).mpr ⟨k, r.property⟩⟩
  obtain ⟨r, s⟩ := s5_kd45.witness
  have realized : RealizableUnder T (S5 (W := Bool)) :=
    ⟨r, ((s5_iff_factive_kd45 r).mp s).2, s⟩
  have fwd := s5_kd45.forward.under T
  exact ⟨s5_kd45, agree, fwd.compatible realized, fun h => (fwd.strict_iff realized).mp h agree⟩

-- Composition explicitly retains both background requirements.
example : ImpliesUnder (fun r : Relation Bool => T r ∧ Serial r) KD45 S4 := by
  have step : ImpliesUnder T (KD45 (W := Bool)) S5 :=
    fun r k => (s5_iff_factive_kd45 r.val).mpr ⟨k, r.property⟩
  exact step.compose (s5_s4.forward.under Serial)

-- Independence on all frames gives no guarantee of independence on reflexive frames.
example : Independent (S4 (W := Bool)) KD45 ∧ ¬ IndependentUnder T (S4 (W := Bool)) KD45 := by
  refine ⟨s4_kd45_independent, ?_⟩
  rintro ⟨⟨_, ⟨r, k, ns⟩⟩, _, _⟩
  exact ns ((s5_iff_factive_kd45 r.val).mpr ⟨k, r.property⟩).toS4

end

section
open Deontic

-- A dilemma as background makes individual feasibility and agglomeration conflict.
example : ConflictUnder (Dilemma (A := Bool)) Can Agglomerates :=
  dilemma_trilemma.conflictUnder

example : MinimalConflict (Dilemma (A := Bool)) (pairFamily Can Agglomerates) :=
  conflictUnder_iff_minimalConflict.mp dilemma_trilemma.conflictUnder

-- With no permanent constraint, both premises are needed to exclude dilemmas.
example : MinimalSufficient (fun _ => True) (pairFamily (Can (A := Bool)) Agglomerates)
    (fun o => ¬ Dilemma o) :=
  trilemma_iff_minimalSufficient.mp dilemma_trilemma

example (keep : Bool → Prop) :
    ImpliesUnder (fun _ => True) (jointOn (pairFamily (Can (A := Bool)) Agglomerates) keep)
      (fun o => ¬ Dilemma o) ↔ ∀ i, keep i :=
  (trilemma_iff_minimalSufficient.mp dilemma_trilemma).sufficient_iff keep

end

section
open SocialChoice.Sen

example : MinimalConflict (fun _ => True) (tripleFamily Pareto LewdRight PrudeRight) :=
  trilemma_iff_minimalConflict.mp liberal_paradox

-- The countermodel after dropping Pareto still respects both rights.
example : ∃ r, LewdRight r ∧ PrudeRight r ∧ ¬ Pareto r := by
  have h := trilemma_iff_minimalConflict.mp liberal_paradox
  obtain ⟨r, rest, neg⟩ := h.removalWitness (some true)
  exact ⟨r.val, rest (some false) (by decide), rest none (by decide), neg⟩

-- If only Pareto-respecting orders are admitted, the two-rights position has no witness.
example : ¬ ConflictUnder Pareto (fun r => LewdRight r ∧ PrudeRight r) Pareto := by
  intro h
  obtain ⟨⟨r, p, rights⟩, _⟩ := (rights_conflict.restrict_iff Pareto).mp h
  exact liberal_paradox.impossible r p rights.1 rights.2

end

open PersonalIdentity.Split in
example (keep : Option Bool → Prop) :
    RealizableUnder (fun _ => True) (jointOn (tripleFamily SingleStage Sufficient Branches) keep)
      ↔ ∃ i, ¬ keep i :=
  (trilemma_iff_minimalConflict.mp fission_trilemma).realizable_iff keep

open Ravens in
example {A : Type} (h : Law A) :
    MinimalConflict (fun _ => True) (tripleFamily Positive Invariant (Irrelevant h))
      ↔ ∃ x, ¬ h.antecedent x :=
  trilemma_iff_minimalConflict.symm.trans (pointwise_trilemma_iff h)

section
variable {M : Type} (P Q : M → Prop)

-- Universal validity is vacuous on an empty model class. Witnessed claims fail.
example : EquivalentUnder (fun _ => False) P Q := fun m => m.property.elim

example : ¬ StrictUnder (fun _ => False) P Q := by
  rintro ⟨_, _, ⟨m, _⟩⟩
  exact m.property

example : ¬ MinimalConflict (fun _ : M => False) (fun _ : Empty => P) := by
  rintro ⟨⟨_, b⟩, _, _⟩
  exact b

-- Repeating an assumption is incompatible with deletion minimality.
example (B : M → Prop) : ¬ MinimalConflict B (fun _ : Bool => P) :=
  fun h => h.not_implies Bool.false_ne_true (fun _ p => p)

-- Empty premises can already suffice if the background realizes and implies the goal.
example (m : M) (p : P m) : MinimalSufficient P (fun _ : Empty => Q) P :=
  ⟨⟨m, p, fun i => nomatch i⟩, fun x _ => x.property, fun i => nomatch i⟩

end

-- No compactness assumption is involved. Every single deletion has a witness.
example : MinimalConflict (fun _ => True) (fun i m : Nat => m ≠ i) :=
  ⟨⟨0, trivial⟩, fun m _ h => h m rfl, fun i => ⟨i, trivial, fun _ ne => Ne.symm ne⟩⟩
