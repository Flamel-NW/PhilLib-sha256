import PhilLib.Logic.Counterfactual

/-! Teaching example. Change the existence premise while keeping CEM fixed. -/

namespace Workshop.Selection
open PhilLib PhilLib.Counterfactual

variable {W : Type}

/-- A satisfiable antecedent suffices for existence under natural-number ranks. -/
theorem uniqueClosest (rank : W → W → Nat) (w : W) (p : Intension W)
    (possible : ∃ v, p v) (middle : CEM (closest rank) w p) :
    ∃ u, closest rank w p u ∧ ∀ v, closest rank w p v → v = u :=
  (cem_iff_unique _ _ _ (closest_nonempty rank w p possible)).mp middle

-- Satisfiability alone gives no existence guarantee for an arbitrary selector.
example :
    ∃ s : Selection Bool, CEM s false (fun _ => True) ∧
      ¬ ∃ v, s false (fun _ => True) v := by
  refine ⟨fun _ _ _ => False, (cem_iff_atMostOne _ _ _).mpr ?_, ?_⟩
  · exact fun _ _ impossible _ => impossible.elim
  · rintro ⟨_, impossible⟩
    exact impossible

-- Conversely, an attained tie defeats the inference from existence to CEM.
open ThreeWorlds in
example : (∃ v, closest distance none changed v) ∧ ¬ CEM (closest distance) none changed :=
  ⟨⟨some true, selected true⟩, not_cem⟩

end Workshop.Selection
