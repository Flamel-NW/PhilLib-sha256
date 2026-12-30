import PhilLib.Epistemology.BeliefScope

/-! The truth of a bridge can vary even when the belief frame is held fixed. -/

namespace PhilLibTest.BeliefScope

open PhilLib PhilLib.Epistemology PhilLib.Epistemology.BeliefScope
open PhilLib.Frame PhilLib.Comparison

example : Strict (restrict (Bridges biased) S5) (restrict (Bridges biased) S4) :=
  strict_of_nonfactive biased_kd45.1 biased_kd45.2

example : ¬ Expresses () biased (cell biased) :=
  fun h => biased_kd45.2 ((expresses_cell_iff () biased_kd45.1).mp h)

example : Expresses () biased (lower biased) := by
  obtain ⟨l, r⟩ := lower_admissible biased_kd45.1
  exact (expresses_iff_lower () biased_kd45.1.trans ⟨_, r.refl, l.1⟩).mpr rfl

example : ¬ Independent (restrict S5 (fun K => KnowledgeImpliesBelief K biased))
    (restrict S5 (fun K => KnowsBeliefs K biased)) := by
  intro h
  obtain ⟨_, _, _, _, _, diff⟩ := (independence_iff biased_kd45.1).mp h
  exact diff rfl

example : Conflict (restrict S5 (fun K => KnowledgeImpliesBelief K biased))
    (restrict S5 (fun K => BelievesKnowledge K biased)) :=
  reversed_conflict biased_kd45.1 biased_kd45.2

-- Three worlds. Worlds 0 and 1 both see only 1, and world 2 sees only 2.
private def three (w v : Fin 3) := v = if w = 2 then 2 else 1

private theorem frame : KD45 three := by
  constructor <;> simp only [Serial, Transitive, Euclidean, three] <;> decide

example : MinimalSufficient S5
    (pairFamily (fun K => KnowledgeImpliesBelief K three) (fun K => KnowsBeliefs K three))
    (fun K => K = cell three) := by
  apply (minimal_iff frame).mpr
  apply (independence_iff frame).mpr
  exact ⟨0, 1, 2, rfl, by decide, fun h => (by unfold three; decide : ¬ three 2 1)
    ((congrFun h 1).mp rfl)⟩

example : Conflict (restrict (fun K => Bridges three K ∧ S4 K) Five)
    (restrict (fun K => Bridges three K ∧ S4 K) (Expresses false three)) :=
  definition_conflict false frame (fun h => (by unfold three; decide : ¬ three 0 0) ((t_iff _).mp h 0))

example : Expresses () (Eq : Relation Bool) (cell Eq) := by
  have s : S5 (Eq : Relation Bool) :=
    ⟨⟨fun _ => rfl, fun _ _ _ => Eq.trans⟩, fun _ _ => Eq.symm⟩
  obtain ⟨k, t⟩ := (s5_iff_factive_kd45 _).mp s
  exact (expresses_cell_iff () k).mpr t

end PhilLibTest.BeliefScope
