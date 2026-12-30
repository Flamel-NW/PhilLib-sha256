import PhilLib.Epistemology.Gettier
import PhilLib.Epistemology.Tracking
import PhilLib.Logic.Comparison

/-!
# Comparing analyses of knowledge on the same proposition space

The relevant-alternatives analysis and JTB are evaluated at a fixed world.
The tracking model fixes its own actual world. Disagreement is proved for
every choice of the three relations on the zoo domain.
-/

namespace PhilLib.Epistemology

open Comparison Gettier Tracking

variable {W : Type}

/-- An analysis selects a set of propositions at a fixed point. -/
abbrev Analysis (W : Type) := Intension W → Prop

/-- The propositions admitted by the analysis are closed under modus ponens. -/
def Closed (A : Analysis W) :=
  ∀ p q : Intension W, A p → A (fun w => p w → q w) → A q

/-- The propositions passing the relevant-alternatives analysis at the given world. -/
def Relevant (m : Gettier.Model W) (w : W) : Analysis W := fun p => Knows m p w
/-- The propositions satisfying the justified true belief analysis at the given world. -/
def Justified (m : Gettier.Model W) (w : W) : Analysis W := fun p => JTB m p w

/-- Conjunctive belief and truth at relevant alternatives both preserve modus ponens. -/
theorem relevant_closed (m : Gettier.Model W) (w : W) : Closed (Relevant m w) :=
  fun _ _ p pq => ⟨box_mp pq.1 p.1, box_mp pq.2 p.2⟩

/-- Truth, belief, and normal support each preserve modus ponens. -/
theorem justified_closed (m : Gettier.Model W) (w : W) : Closed (Justified m w) :=
  fun _ _ p pq => ⟨pq.1 p.1, box_mp pq.2.1 p.2.1, box_mp pq.2.2 p.2.2⟩

/-- Closure transfers between extensionally equivalent analyses. -/
theorem closed_congr {A B : Analysis W} (h : Equivalent A B) (ha : Closed A) : Closed B :=
  fun p q hp hpq => (h q).mp (ha p q ((h p).mpr hp) ((h _).mpr hpq))

/-- The two box-based analyses agree exactly when no relevant alternative is left uncovered. -/
theorem relevant_iff_covered (m : Gettier.Model W) (w : W) :
    Equivalent (Relevant m w) (Justified m w) ↔
      ∀ v, m.relevant w v → v = w ∨ m.belief w v ∨ m.normal w v := by
  rw [← sufficiency_iff]
  exact ⟨fun h p => (h p).mpr, fun h p => ⟨jtb_of_knows m, h p⟩⟩

/-- The Ford model makes the relevant-alternatives analysis strictly stronger than JTB. -/
theorem ford_strict :
    Strict (Relevant Ford.scene .barcelona) (Justified Ford.scene .barcelona) :=
  ⟨fun _ => jtb_of_knows _, ⟨Ford.conclusion, Ford.lucky_truth, Ford.not_known⟩,
    ⟨fun _ => True, fun _ _ => trivial, fun _ _ => trivial⟩⟩

/-- The tracking extension and closure cannot both characterize a single analysis.
The two witnesses are the relevant-alternatives analysis and tracking itself. -/
theorem tracking_closure_conflict :
    Conflict (Closed (W := Zoo.World)) (fun A => Equivalent A (Tracks Zoo.scene)) := by
  let m : Gettier.Model Zoo.World :=
    ⟨Eq, Eq, Eq, fun w => ⟨w, rfl⟩, fun w => ⟨w, rfl⟩, fun _ => rfl, fun _ _ h => h⟩
  exact ⟨⟨_, relevant_closed m .zebra⟩, ⟨Tracks Zoo.scene, fun _ => Iff.rfl⟩,
    fun ⟨_, hc, he⟩ => Zoo.closure_fails (closed_congr he hc)⟩

/-- No choice of belief, support, or relevance relations recovers tracking on all zoo propositions. -/
theorem no_gettier_model_representation (m : Gettier.Model Zoo.World) (w : Zoo.World) :
    ¬ Equivalent (Relevant m w) (Tracks Zoo.scene) ∧
    ¬ Equivalent (Justified m w) (Tracks Zoo.scene) :=
  ⟨fun h => tracking_closure_conflict.incompatible ⟨_, relevant_closed m w, h⟩,
    fun h => tracking_closure_conflict.incompatible ⟨_, justified_closed m w, h⟩⟩

/-- Any closed analysis accepting both tracked premises disagrees with tracking on the conclusion. -/
theorem locate_disagreement (A : Analysis Zoo.World) (hc : Closed A)
    (hz : A Zoo.isZebra) (hi : A (fun w => Zoo.isZebra w → Zoo.notPaintedMule w)) :
    A Zoo.notPaintedMule ∧ ¬ Tracks Zoo.scene Zoo.notPaintedMule :=
  ⟨hc _ _ hz hi, Zoo.conclusion_not_tracked⟩

end PhilLib.Epistemology
