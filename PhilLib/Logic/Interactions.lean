import PhilLib.Logic.Conditionals
import PhilLib.Epistemology.BeliefRevision
import PhilLib.Epistemology.PublicAnnouncement
import PhilLib.Ethics.Dilemmas

/-!
# The same frame conditions across different interpretations

These transfer results explicitly require one common relation or ranking.
They make no claim that a person's epistemic alternatives must in fact be
their feasible options, or that plausibility is metaphysical similarity.
-/

namespace PhilLib.Interactions

open Comparison Frame Counterfactual BeliefRevision Epistemology Deontic

variable {W : Type}

/-- On one ranking, monotone revision is equivalent to agreement between strict
and ranked conditionals for all antecedents, consequents, and evaluation worlds. -/
theorem revision_conditional :
    Equivalent (fun r : W → W → Nat => ∀ w, MonotoneInputs (revise r w))
      (fun r => Equivalent Universal (Ranked r)) := by
  intro r
  exact Iff.trans
    ⟨fun h w => (monotone_iff_flat w r).mp (h w),
      fun h w => (monotone_iff_flat w r).mpr (h w)⟩
    (universal_iff_flat r).symm

/-- Always deciding each proposition after revision is equivalent to conditional excluded middle. -/
theorem revision_cem (w : W) :
    Equivalent (fun r => Decisive (revise r w))
      (fun r => ∀ p, CEM (closest r) w p) :=
  fun r => (decisive_iff_no_ties w r).trans (cem_all_iff_noTies r w).symm

/-- On two worlds, agreement with strict implication at every point precludes
conditional excluded middle for every antecedent at the point false. -/
theorem strict_decisive_conflict :
    Conflict (fun r : Bool → Bool → Nat => Equivalent Universal (Ranked r))
      (fun r => ∀ p, CEM (closest r) false p) := by
  obtain ⟨r,h⟩ := monotonicity_decisiveness_conflict.right
  exact monotonicity_decisiveness_conflict.transfer id
    (fun t ht hd => ⟨(revision_conditional t).mpr ht false, (revision_cem _ t).mpr hd⟩)
    ⟨fun _ _ => 0, (universal_iff_flat _).mpr fun _ _ _ => rfl⟩
    ⟨r, (revision_cem _ r).mp h⟩

/-- If only actuality is feasible, ought-implies-can has exactly the force of factivity. -/
theorem ability_factivity :
    Equivalent (OughtImpliesCan (Eq (α := W))) T :=
  fun r => (actual_only r).trans (t_iff r).symm

/-- S5 is strictly stronger than S4 at the level of two-world frames. -/
theorem s5_s4 : Strict (S5 (W := Bool)) S4 :=
  ⟨fun _ h => h.toS4, s4_not_s5,
    ⟨fun _ _ => True, ⟨fun _ => trivial, fun _ _ _ _ _ => trivial⟩, fun _ _ _ => trivial⟩⟩

/-- Consistent introspective belief does not require all of the S5 knowledge conditions. -/
theorem s5_kd45 : Strict (S5 (W := Bool)) KD45 := by
  obtain ⟨r,h⟩ := s5_s4.witness
  exact (Equivalent.strict_conj_iff (Q := T) s5_iff_factive_kd45).mpr
    ⟨⟨biased,biased_kd45⟩,r,(s5_iff_factive_kd45 r).mp h⟩

/-- On a reflexive frame, unrestricted knowability coincides with modal collapse when
both knowledge and possibility are interpreted by that frame. -/
theorem fitch_collapse :
    Equivalent (fun r : {R : Relation W // Reflexive R} => Knowable r.val (Box r.val))
      (fun r => ∀ p, Entails p (Box r.val p)) :=
  fun r => knowable_iff_omniscient (of_reflexive r.property) r.property

end PhilLib.Interactions
