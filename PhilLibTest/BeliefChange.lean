import PhilLib.Epistemology.BeliefRevision
import PhilLib.Epistemology.PublicAnnouncement
import PhilLib.Logic.ManyValued

open PhilLib PhilLib.Comparison PhilLib.BeliefRevision

section
variable {W : Type} (B : Intension W) (r : W → W → Nat) (w : W)

example (R : Change W) (hs : Success R) (hi : RevisionInclusion B R) :
    levi (harper B R) = R :=
  (levi_harper_iff B R).mpr ⟨hs, hi⟩

example (C : Change W) (h : harper B (levi C) = C) : Recovery B C :=
  ((harper_levi_iff B C).mp h).2

example : ¬ ∃ u, revise r w (fun _ => False) u :=
  fun ⟨_, h⟩ => h.1

example (p : Intension W) (h : ¬ Valid p) :
    ¬ Entails (harper (prior r w) (revise r w) p) p :=
  contraction_success r w p h

example (p q : Intension W) :
    revise r w (either p q) = revise r w p ∨
    revise r w (either p q) = revise r w q ∨
    revise r w (either p q) = either (revise r w p) (revise r w q) :=
  ranked_factoring r w p q

example : ¬ MonotoneInputs (revise Counterfactual.ThreeWorlds.distance none) := by
  intro h
  have e : 0 = 1 :=
    (monotone_iff_flat none _).mp h none (some true)
  cases e

end

open PhilLib.PublicAnnouncement

example : ¬ PreservesSeriality Epistemology.biased := by
  intro h
  have impossible : false = true := (seriality_iff_reflexive _).mp h false
  cases impossible

example : ¬ Persistent TwoWorlds.indistinguishable TwoWorlds.ignorant := by
  intro h
  have unknown : TwoWorlds.ignorant TwoWorlds.indistinguishable true :=
    fun hk => Bool.false_ne_true (hk false trivial)
  exact h TwoWorlds.heads true unknown rfl (learn_fact _ _ true rfl)

example (p : Intension Bool) (h : p true) :
    Equivalent (restrict TwoWorlds.indistinguishable p true)
      (revise (fun _ _ => 0) true p) := by
  apply announcement_revision TwoWorlds.initial_s5.refl _ _ _ _ h
  exact fun _ => ⟨fun _ => ⟨trivial, fun _ _ => Nat.le_refl _⟩, fun _ => trivial⟩

example : ¬ Epistemology.Knowable TwoWorlds.indistinguishable
    (Box TwoWorlds.indistinguishable) := by
  intro h
  have allMoore := (knowability_iff_moore_success TwoWorlds.initial_s5.refl
    ⟨_, TwoWorlds.initial_s5.refl⟩).mp h
  exact TwoWorlds.moore_countermodel.2 (allMoore TwoWorlds.heads)

namespace PhilLibTest.FourLogics

open PhilLib.ManyValued

example : Strict (Consequence (A := Bool) .fde) (Consequence .classical) :=
  fde_strict_lp.trans lp_strict_classical

example : Consequence .k3 (explosion p q) ∧ ¬ Consequence .lp (explosion p q) :=
  ⟨explosion_of_noGlut (L := .k3) (fun _ h => h) p q,
    glut_refutes_explosion (.inl trivial) (.inr trivial)⟩

example : Consequence .lp (excludedMiddle p) ∧ ¬ Consequence .k3 (excludedMiddle p) :=
  ⟨excludedMiddle_of_noGap (L := .lp) (fun _ h => h) p,
    gap_refutes_excludedMiddle (fun h => h.1)⟩

example : ∃ s : Sequent Bool, Consequence .k3 s ∧ Consequence .lp s ∧ ¬ Consequence .fde s := by
  obtain ⟨s, ⟨hk, hl⟩, hn⟩ := fde_strict_intersection.converseFails
  exact ⟨s, hk, hl, hn⟩

example : ∃ s : Sequent Bool, Consequence .classical s ∧
    ¬ Consequence .k3 s ∧ ¬ Consequence .lp s := by
  obtain ⟨s, h, hn⟩ := union_strict_classical.converseFails
  exact ⟨s, h, fun hk => hn (.inl hk), fun hl => hn (.inr hl)⟩

end PhilLibTest.FourLogics
