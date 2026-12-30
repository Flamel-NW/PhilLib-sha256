import PhilLib.Epistemology.BeliefRevision
import PhilLib.Logic.Background

/-!
# Defeasible consequence and conditional strengthening

A fixed row of a selection function is a choice operation. Consequents
are tested at every selected world. We compare rules for a single row
and reuse the ranked revision model. The language here contains every
predicate, including the selected set itself.
-/

namespace PhilLib.Defeasible

open Comparison Counterfactual BeliefRevision

variable {W : Type}

/-- A conclusion follows defeasibly from the input on the chosen row. -/
def Accept (s : Change W) (p q : Intension W) := Entails (s p) q

/-- Ordinary monotonicity permits unrestricted strengthening. -/
def Monotone (s : Change W) := ∀ p q c, Entails q p → Accept s p c → Accept s q c

/-- A conclusion survives adding an already accepted proposition. -/
def Cautious (s : Change W) :=
  ∀ p q c, Accept s p q → Accept s p c → Accept s (expand p q) c

/-- An accepted intermediate proposition may be removed. -/
def Cut (s : Change W) :=
  ∀ p q c, Accept s p q → Accept s (expand p q) c → Accept s p c

/-- Rational monotonicity allows additions whose negations are not accepted. -/
def Rational (s : Change W) :=
  ∀ p q c, ¬ Accept s p (complement q) → Accept s p c → Accept s (expand p q) c

/-- Selection respects the input and selects something whenever the input is possible. -/
def Regular (s : Change W) := Success s ∧ ∀ p : Intension W, (∃ w, p w) → ∃ w, s p w

/-- An accepted intermediate proposition leaves the selection unchanged. -/
def Cumulative (s : Change W) := ∀ p q, Accept s p q → s (expand p q) = s p

/-- Acceptance for a fixed row gives exactly the existing would-conditional. -/
theorem row (s : Selection W) (w : W) (p : Intension W) :
    Equivalent (Accept (s w) p) (fun c => Would s p c w) := fun _ => Iff.rfl

/-- Antecedent monotonicity is equivalent to inclusion of chosen sets on stronger inputs. -/
theorem monotone_iff :
    Equivalent (Monotone (W := W)) MonotoneInputs :=
  fun s => ⟨fun h p q e => h q p (s q) e (fun _ a => a),
    fun h p q _ e a x b => a x (h q p e x b)⟩

/-- Cut and cautious monotonicity give exactly the two sides of cumulative choice. -/
theorem cumulative_iff :
    Equivalent (Cumulative (W := W)) (fun s => Cut s ∧ Cautious s) := by
  intro s
  constructor
  · intro h
    constructor
    · intro p q c e a
      unfold Accept at a
      rwa [h p q e] at a
    · intro p q c e a
      unfold Accept
      rwa [h p q e]
  · rintro ⟨cut, cm⟩ p q e
    funext x
    exact propext ⟨cm p q (s p) e (fun _ a => a) x,
      cut p q (s (expand p q)) e (fun _ a => a) x⟩

/-- The consistency side condition amounts to a surviving selected world. -/
theorem compatible_iff (s : Change W) (p q : Intension W) :
    ¬ Accept s p (complement q) ↔ ∃ x, expand (s p) q x :=
  ⟨fun n => Classical.byContradiction fun no => n fun x e a => no ⟨x, e, a⟩,
    fun ⟨x, e, a⟩ h => h x e a⟩

/-- Assuming success, rational monotonicity is the conditional inclusion
of the strengthened choice in the filtered old choice. -/
theorem rational_iff (s : Change W) (ok : Success s) :
    Rational s ↔ ∀ p q, (∃ x, expand (s p) q x) → Entails (s (expand p q)) (expand (s p) q) := by
  constructor
  · intro r p q live x e
    exact ⟨r p q (s p) ((compatible_iff s p q).mpr live) (fun _ a => a) x e,
      (ok _ x e).2⟩
  · exact fun r p q _ n a x e => a x (r p q ((compatible_iff s p q).mp n) x e).1

/-- Ranked revision supplies the inclusion even for arbitrary natural-number ties. -/
theorem ranked_rational (r : W → W → Nat) (w : W) : Rational (revise r w) :=
  (rational_iff _ (ranked_success r w)).mpr fun p q h x => (conditional_expansion r w p q h x).mpr

/-- An accepted addition is consistent with selection when the input is possible. -/
theorem rational_cautious :
    Implies (restrict (Regular (W := W)) Rational) (restrict Regular Cautious) := by
  intro s r p q c h a x e
  have hp := (s.property.1 _ x e).1
  obtain ⟨u, hu⟩ := s.property.2 p ⟨x, hp⟩
  exact r p q c (fun n => n u hu (h u hu)) a x e

/-- Select all undominated alternatives, with no totality assumption. -/
def minimal (better : Relation W) : Change W :=
  fun p x => p x ∧ ∀ y, p y → ¬ better y x

/-- Every nonminimal option is beaten by an available minimal option. -/
def Smooth (better : Relation W) := ∀ (p : Intension W) x, p x →
  minimal better p x ∨ ∃ y, minimal better p y ∧ better y x

/-- Smoothness guarantees a choice from every nonempty input. -/
theorem smooth_regular {r : Relation W} (h : Smooth r) : Regular (minimal r) := by
  refine ⟨fun _ _ a => a.1, ?_⟩
  rintro p ⟨x, e⟩
  rcases h p x e with a | ⟨y, a, _⟩
  · exact ⟨x, a⟩
  · exact ⟨y, a⟩

/-- Minimal alternatives survive every already accepted addition. -/
theorem minimal_cut (r : Relation W) : Cut (minimal r) :=
  fun _ _ _ e a x b => a x ⟨⟨b.1, e x b⟩, fun y g => b.2 y g.1⟩

/-- Under smoothness no newly minimal option can arise after such an addition. -/
theorem smooth_cumulative {r : Relation W} (h : Smooth r) : Cumulative (minimal r) := by
  apply (cumulative_iff _).mpr
  refine ⟨minimal_cut r, ?_⟩
  intro p q c e a x b
  rcases h p x b.1.1 with best | ⟨y, best, edge⟩
  · exact a x best
  · exact (b.2 y ⟨best.1, e y best⟩ edge).elim

/-- One comparison, from none to some false, leaves some true incomparable with both. -/
def partialOrder (x y : Option Bool) := x = none ∧ y = some false

/-- Every defeated alternative in this order is defeated by the undominated none. -/
theorem partial_smooth : Smooth partialOrder := by
  intro p x e
  by_cases h : ∃ y, p y ∧ partialOrder y x
  · obtain ⟨y, a, edge⟩ := h
    refine .inr ⟨y, ⟨a, fun z _ bad => ?_⟩, edge⟩
    exact nomatch edge.1.symm.trans bad.2
  · exact .inl ⟨e, fun y a g => h ⟨y, a, g⟩⟩

/-- Removing the dominating option promotes some false even though some true survives. -/
theorem partial_not_rational : ¬ Rational (minimal partialOrder) := by
  intro r
  let p : Intension (Option Bool) := fun _ => True
  let q : Intension (Option Bool) := fun x => x ≠ none
  have live : ∃ x, expand (minimal partialOrder p) q x :=
    ⟨some true, ⟨trivial, fun _ _ h => by cases h.2⟩, by decide⟩
  have e : minimal partialOrder (expand p q) (some false) :=
    ⟨⟨trivial, by decide⟩, fun _ a edge => a.2 edge.1⟩
  exact ((rational_iff _ (smooth_regular partial_smooth).1).mp r p q live _ e).1.2
    none trivial ⟨rfl, rfl⟩

/-- Unrestricted monotonicity is strictly stronger than rational monotonicity. -/
theorem monotone_strict :
    Strict (restrict (Regular (W := Option Bool)) Monotone) (restrict Regular Rational) := by
  let r := ThreeWorlds.distance
  have reg : Regular (revise r none) := ⟨ranked_success r none, closest_nonempty r none⟩
  refine ⟨fun _ h p q c _ => h p (expand p q) c (fun _ e => e.1),
    ⟨⟨_, reg⟩, ranked_rational r none, ?_⟩,
    ⟨⟨id, fun _ _ e => e, fun _ e => e⟩, fun _ _ _ inc a x b => a x (inc x b)⟩⟩
  intro h
  exact ThreeWorlds.strengthening_fails.2 (h (fun _ => True) ThreeWorlds.changed
    (fun x => x = none) (fun _ _ => trivial) ThreeWorlds.strengthening_fails.1)

/-- A smooth but unranked choice separates cautious from rational monotonicity. -/
theorem rational_strict :
    Strict (restrict (Regular (W := Option Bool)) Rational) (restrict Regular Cautious) := by
  obtain ⟨s, ok, _⟩ := monotone_strict.converseFails
  exact ⟨rational_cautious,
    ⟨⟨_, smooth_regular partial_smooth⟩, ((cumulative_iff _).mp
      (smooth_cumulative partial_smooth)).2, partial_not_rational⟩, s, ok⟩

end PhilLib.Defeasible
