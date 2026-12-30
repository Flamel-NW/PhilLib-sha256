import PhilLib.Logic.Counterfactual
import PhilLib.Logic.Comparison

/-!
# Strict, variably strict, and material implication

Strict implication ranges over all worlds. A variably strict conditional uses
the closest antecedent worlds. Material implication uses only the point of evaluation.
-/

namespace PhilLib.Counterfactual

open Comparison
variable {W : Type}

/-- An evaluation point and the two clauses of a conditional. -/
structure Case (W : Type) where
  point : W
  antecedent : Intension W
  consequent : Intension W

/-- The antecedent entails the consequent throughout the whole domain. -/
def Universal (c : Case W) := Entails c.antecedent c.consequent

/-- The consequent holds at every closest antecedent world. -/
def Ranked (r : W → W → Nat) (c : Case W) :=
  Would (closest r) c.antecedent c.consequent c.point

/-- The antecedent implies the consequent at the evaluation point. -/
def Material (c : Case W) := c.antecedent c.point → c.consequent c.point

/-- Each world is among the closest worlds to itself, allowing ties. -/
def WeakCenter (r : W → W → Nat) := ∀ w v, r w w ≤ r w v

/-- Each world is uniquely closest to itself. -/
def Center (r : W → W → Nat) := ∀ w v, v ≠ w → r w w < r w v

/-- Universal entailment implies the ranked conditional with no assumptions on the ranking. -/
theorem universal_implies_ranked (r : W → W → Nat) : Implies Universal (Ranked r) :=
  fun _ h v hv => h v hv.1

/-- Modus ponens for ranked conditionals holds exactly under weak centering. -/
theorem modus_ponens_iff :
    Equivalent (fun r : W → W → Nat => Implies (Ranked r) Material) WeakCenter := by
  intro r
  constructor
  · intro h w v
    let c : Case W := ⟨w, fun _ => True, fun x => r w x ≤ r w v⟩
    exact h c (fun _ hx => hx.2 v trivial) trivial
  · exact fun h c hc hp => hc c.point ⟨hp, fun v _ => h c.point v⟩

/-- With a true antecedent, collapse to the actual consequent characterizes strict centering. -/
theorem true_antecedent_iff :
    Equivalent (fun r : W → W → Nat =>
      ∀ c, c.antecedent c.point → (Ranked r c ↔ c.consequent c.point)) Center := by
  intro r
  constructor
  · intro h w v hn
    apply Nat.lt_of_not_ge
    intro le
    let c : Case W := ⟨w, fun x => x = w ∨ x = v, fun x => x = w⟩
    apply hn
    apply (h c (.inl rfl)).mpr rfl v
    refine ⟨.inr rfl, ?_⟩
    rintro x (rfl | rfl)
    · exact le
    · exact Nat.le_refl _
  · intro h c hp
    constructor
    · intro hc
      apply hc c.point
      refine ⟨hp, ?_⟩
      intro v _
      by_cases eq : v = c.point
      · exact Nat.le_of_eq (congrArg (r c.point) eq.symm)
      · exact Nat.le_of_lt (h _ _ eq)
    · intro hq v hv
      have e : v = c.point := Classical.byContradiction fun ne =>
        Nat.not_le_of_gt (h _ _ ne) (hv.2 c.point hp)
      exact e.symm ▸ hq

/-- The ranked reading agrees with strict implication for all cases exactly for flat rankings. -/
theorem universal_iff_flat :
    Equivalent (fun r : W → W → Nat => Equivalent Universal (Ranked r))
      (fun r => ∀ w v u, r w v = r w u) := by
  intro r
  constructor
  · intro h w v u
    have le (a b : W) : r w a ≤ r w b :=
      (h ⟨w, fun _ => True, fun x => r w x ≤ r w b⟩).mpr
        (fun _ hx => hx.2 b trivial) a trivial
    exact Nat.le_antisymm (le v u) (le u v)
  · exact fun h c => ⟨universal_implies_ranked r c, fun hc v hp =>
      hc v ⟨hp, fun u _ => Nat.le_of_eq (h _ _ _)⟩⟩

namespace ThreeWorlds

/-- Only the actual world is at distance zero. -/
theorem centered : Center distance := by
  intro w v hn
  simp [distance, hn]

/-- A true antecedent and a contingent actual truth separate ranked from strict implication. -/
theorem strict_to_ranked : Strict Universal (Ranked distance) := by
  refine ⟨universal_implies_ranked distance, ?_,
    ⟨⟨none, fun _ => True, fun _ => True⟩, fun _ _ => trivial⟩⟩
  refine ⟨⟨none, fun _ => True, fun v => v = none⟩, strengthening_fails.1, ?_⟩
  intro h
  have bad : some true = (none : Option Bool) := h (some true) trivial
  cases bad

/-- A false but possible antecedent separates material from ranked implication. -/
theorem ranked_to_material : Strict (Ranked distance) Material := by
  refine ⟨(modus_ponens_iff _).mpr ?_, ⟨⟨none, changed, fun v => v = none⟩,
    fun _ => rfl, strengthening_fails.2⟩, strict_to_ranked.weaker⟩
  intro w v
  simp [distance]

/-- The two strict comparisons compose across the same domain of cases. -/
theorem strict_to_material : Strict (Universal (W := Option Bool)) Material :=
  strict_to_ranked.trans ranked_to_material

end ThreeWorlds
end PhilLib.Counterfactual
