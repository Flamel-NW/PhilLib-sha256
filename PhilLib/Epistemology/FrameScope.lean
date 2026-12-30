import PhilLib.Epistemology.KnowledgeBelief
import PhilLib.Logic.Background

/-!
# When does the S5 versus KD45 separation survive a change of scope?

The two-world example in Interactions can be transported to every carrier
with two distinct points. The reverse direction also identifies exactly
when the distinction disappears, including empty and one-world types.
-/

namespace PhilLib.Epistemology.FrameScope

open PhilLib.Comparison PhilLib.Frame

variable {W : Type}

/-- Every S5 frame satisfies the KD45 conditions, even on an empty carrier. -/
theorem inclusion : Implies (S5 (W := W)) KD45 :=
  fun r h => ((s5_iff_factive_kd45 r).mp h).1

/-- The positions agree on a chosen class just when every KD45 frame in it is factive. -/
theorem background_iff (B : Relation W → Prop) :
    EquivalentUnder B S5 KD45 ↔ ImpliesUnder B KD45 T := by
  constructor
  · exact fun h r k => ((s5_iff_factive_kd45 r.val).mp ((h r).mpr k)).2
  · exact fun h r => ⟨inclusion r.val, fun k => (s5_iff_factive_kd45 r.val).mpr ⟨k, h r k⟩⟩

/-- Restricting to factive frames removes precisely the offending countermodels. -/
theorem factive_agreement :
    Equivalent (restrict (T (W := W)) S5) (restrict T KD45) :=
  (background_iff T).mpr (fun r _ => r.property)

/-- On a carrier of size at most one, seriality alone suffices for reflexivity. -/
theorem small_agreement [Subsingleton W] : Equivalent (S5 (W := W)) KD45 := by
  refine fun r => ⟨inclusion r, fun h => (s5_iff_factive_kd45 r).mpr ⟨h, (t_iff r).mpr ?_⟩⟩
  intro u
  obtain ⟨v, hv⟩ := h.serial u
  exact (Subsingleton.elim v u) ▸ hv

/-- On any carrier with distinct points, targeting one fixed point separates KD45 from S5. -/
theorem strict_of_distinct {a b : W} (ne : a ≠ b) : Strict (S5 (W := W)) KD45 := by
  let r : Relation W := fun _ v => v = b
  have k : KD45 r :=
    ⟨fun _ => ⟨b, rfl⟩, fun _ _ _ _ h => h, fun _ _ _ _ h => h⟩
  exact ⟨inclusion, ⟨r, k, fun s => ne (s.refl a)⟩,
    ⟨fun _ _ => True, ⟨fun _ => trivial, fun _ _ _ _ _ => trivial⟩, fun _ _ _ => trivial⟩⟩

/-- Strictness holds exactly on carriers with at least two distinct worlds. -/
theorem strict_iff : Strict (S5 (W := W)) KD45 ↔ ∃ a b : W, a ≠ b := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro small
    haveI : Subsingleton W := ⟨fun a b => Classical.byContradiction fun ne => small ⟨a, b, ne⟩⟩
    obtain ⟨r, k, no⟩ := h.converseFails
    exact no ((small_agreement r).mpr k)
  · rintro ⟨a, b, ne⟩
    exact strict_of_distinct ne

end PhilLib.Epistemology.FrameScope
