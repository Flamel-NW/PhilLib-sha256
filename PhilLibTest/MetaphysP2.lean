import PhilLib.Metaphysics.Dependence
import PhilLib.Metaphysics.Essence
import PhilLib.Metaphysics.Constitution
import PhilLib.Metaphysics.Persistence
import PhilLib.Metaphysics.Qualities

/-!
# Regression checks for the P2 metaphysics modules

Exercise bridges, witness scope, and failed converses independently of the
generated comparison graph.
-/

namespace PhilLibTest.MetaphysP2

open PhilLib

section
open Dependence

example : Generic none (fun _ => bearer) alternating := switching.1

example : ¬ Uniform none (fun _ => bearer) alternating :=
  fun h => switching.2 ((fixed_iff none bearer ⟨alternating, false, .inl rfl⟩).mpr h)

example : Rigid false true (fun _ : Unit => fun _ => True) :=
  (singleton_iff false true _).mp (fun _ _ => ⟨true, trivial, rfl⟩)

-- If there are no possible occurrences, uniformity does not ensure an eligible bearer.
example : Uniform () (fun _ : Unit => fun _ => False) (fun _ _ => False) ∧
    ¬ FixedMember () (fun _ => False) (fun _ : Unit => fun _ => False) :=
  ⟨⟨(), fun _ h => h.elim⟩, fun ⟨_, h, _⟩ => h⟩

example : Asymmetric false true (fun w x : Bool => x = true ∨ w = false) :=
  (asymmetric_iff _ _ _).mpr ⟨fun _ _ => .inl rfl, true, .inl rfl, by simp⟩
end

section
open Essence

example : Dependence.Covary false true (pair true false).present :=
  (Dependence.covary_iff _ _ _).mpr
    ⟨fun _ _ => .inr (.inr rfl), singleton_requires_member (pair_setting true false (fun _ => rfl))⟩

example : ¬ Analysis (pair true false) := by
  have h := pair_setting true false (fun _ => rfl)
  exact singleton_objection (a := false) (s := true) (member := false)
    (fun _ _ => .inr (.inr rfl)) (fun w x y => (h.member_iff w).mpr ⟨x, y⟩)
    (by simp [Inessential, pair])

example : Invariant (pair false false) := analysis_invariant _ (pair_analysis false)

example : ¬ SingletonExists false true (pair false false) := by
  intro h
  have k := h true (.inl rfl)
  simp [pair] at k
end

section
open Constitution

example : ¬ Identical (scenario true Bool.not) := survival_distinct gibbard.2

example : ¬ HistoricalPII (scenario true Bool.not) :=
  fun h => survival_distinct gibbard.2 ((historical_iff _).mpr h _ _ gibbard.1)

example : ¬ ConstitutionIdentity (scenario true id) :=
  fun h => temporal_distinct (m := scenario true id) ⟨true, (), rfl, rfl⟩
    (identity_at_issue ⟨_, scenario_at_issue true id⟩ h)

example : ModalAgreement (scenario true (fun _ => true)) ∧
    ¬ Identical (scenario true (fun _ => true)) :=
  ⟨fun _ _ => by simp [scenario], by simp [Identical, scenario]⟩
end

section
open Persistence

example : Sliced (history (fun _ => True)) :=
  fun t _ => ⟨some t, (history_slice _ _ _).mpr ⟨rfl, trivial⟩⟩

example : ¬ LocalParts (history (fun t => t = false)) :=
  fun h => incomplete_fusion.2
    ((sliced_iff ⟨_, history_background _, h⟩).mpr incomplete_fusion.1)

example : ¬ Unsliced (history (fun t => t = false)) :=
  fun h => h false (some false) ((history_slice _ _ _).mpr ⟨rfl, rfl⟩)

example : Unsliced (history (fun _ => False)) := by
  apply all_parts_unsliced ⟨_, history_background _⟩
  rintro t ht x (rfl | ⟨_, _, _, hf⟩)
  · exact ht
  · exact hf.elim
end

section
open Qualities

example : Shared (classes replicas) :=
  (common_iff replicas).mp ⟨false, true, false, true, by decide, rfl, rfl, trivial⟩

example : ¬ Shared replicas := by
  rintro ⟨x, y, q, h, hk, hj⟩
  exact h (hk.trans hj.symm)

example : ¬ BundleIdentity (classes replicas) :=
  fun h => replica_failure.2 ((pii_iff replicas).mpr h)

example : ¬ BundleIdentity sharedQuality := by
  intro h
  cases h false true (fun _ => Iff.rfl)

-- Particularity alone does not distinguish two objects with empty bundles.
example : ∃ m : Model Bool Unit, Particular m ∧ ¬ BundleIdentity m := by
  refine ⟨⟨fun _ _ => False, ⟨Eq, Eq.refl, Eq.symm, Eq.trans⟩⟩,
    fun _ _ _ h _ => h.elim, ?_⟩
  intro h
  cases h false true (fun _ => Iff.rfl)
end

end PhilLibTest.MetaphysP2
