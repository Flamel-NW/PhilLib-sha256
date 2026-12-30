import PhilLib.Logic.Counterfactual
import PhilLib.Logic.ModalTranslation
import PhilLib.Logic.Comparison

/-!
# Two uses of restrictions on worlds

An empty selection makes both sides of conditional excluded middle true.
A bounded map may leave whole components of its target unseen.
-/

namespace PhilLib.Counterfactual
open Comparison
universe u
variable {W : Type u}

/-- Exactly one selected world at the given input. -/
def Single (w : W) (p : Intension W) (s : Selection W) :=
  ∃ u, s w p u ∧ ∀ v, s w p v → v = u

/-- Existence is the missing conjunct in the conditional excluded middle test. -/
theorem single_iff (w : W) (p : Intension W) :
    Equivalent (Single w p) (fun s => CEM s w p ∧ ∃ u, s w p u) := by
  intro s
  constructor
  · rintro ⟨u, a, b⟩
    exact ⟨(cem_iff_unique s w p ⟨u, a⟩).mpr ⟨u, a, b⟩, u, a⟩
  · exact fun h => (cem_iff_unique s w p h.2).mp h.1

/-- An empty selection refutes the converse. The positive witness can select the evaluation world independently of the antecedent. -/
theorem single_strict (w : W) (p : Intension W) :
    Strict (Single w p) (fun s => CEM s w p) := by
  refine ⟨fun s h => ((single_iff w p s).mp h).1,
    ⟨fun _ _ _ => False, fun _ => .inl (fun _ h => h.elim), ?_⟩,
    ⟨fun _ _ v => v = w, w, rfl, fun _ h => h⟩⟩
  exact fun ⟨_, bad, _⟩ => bad

universe v

/-- On unrestricted selectors at this input, separating tests recover full
conditional excluded middle, without any assumption that a world is selected. -/
theorem cemFor_equivalent {I : Type v} (test : I → Intension W) (w : W) (p : Intension W)
    (separate : Determines (fun x i => test i x) id) :
    Equivalent (fun s => CEM s w p) (fun s => CEMFor test s w p) :=
  fun s => ⟨cemFor_of_cem test, (cemFor_recovery_iff test).mpr separate s w p⟩

/-- If distinct worlds satisfy exactly the same tests, selecting that pair refutes
the converse at any fixed input. The selectors need not respect success. -/
theorem cemFor_strict {I : Type v} (test : I → Intension W) (w : W) (p : Intension W)
    (miss : ¬ Determines (fun x i => test i x) id) :
    Strict (fun s => CEM s w p) (fun s => CEMFor test s w p) := by
  obtain ⟨x,y,agree,diff⟩ := (Determines.not_iff _ _).mp miss
  let pair : Selection W := fun _ _ z => z = x ∨ z = y
  obtain ⟨s,one⟩ := (single_strict w p).witness
  refine ⟨fun _ => cemFor_of_cem test, ⟨pair,?_,?_⟩, s, (single_strict w p).forward s one⟩
  · exact (cemFor_pair_iff test w p x y).mpr (fun i => Iff.of_eq (congrFun agree i))
  · exact fun h => diff ((cem_iff_atMostOne _ _ _).mp h x y (.inl rfl) (.inr rfl))

end PhilLib.Counterfactual

namespace PhilLib.Modal
open Semantics Comparison
variable {A W V : Type}

/-- A fresh propositional letter preserves and reflects all old-language global consequences. -/
theorem fresh_iff (W : Type) (Γ : Theory (Formula A)) :
    Equivalent (Consequence (global W) Γ) (fun p =>
      Consequence (global W) ((fresh A W).image Γ) ((fresh A W).sentence p)) :=
  fresh_conservative W Γ

/-- From an atomic premise, local consequence is strictly stronger on a two-world carrier. -/
theorem local_strict (a : A) :
    Strict (Consequence (localTruth Bool) (fun q => q = .atom a))
      (Consequence (global Bool) (fun q => q = .atom a)) := by
  obtain ⟨m, sat, bad⟩ := local_nec_fails a
  exact ⟨fun _ => local_to_global, ⟨_, global_nec Bool (.atom a), fun h => bad (h m sat)⟩,
    ⟨.atom a, fun _ h => h _ rfl⟩⟩

/-- Truth throughout the source corresponds precisely to truth on the image. -/
theorem image_iff {m : Model A W} {n : Model A V} {f : W → V} (h : BoundedMap m n f) :
    Equivalent (global W m)
      (fun p => ∀ v, (∃ w, f w = v) → localTruth V (n, v) p) := by
  intro p
  constructor
  · rintro a v ⟨w, rfl⟩
    exact (h.local_iff p w).mp (a w)
  · exact fun a w => (h.local_iff p w).mpr (a _ ⟨w, rfl⟩)

/-- A single formula failing outside the image certifies a strict difference. -/
theorem strict_of_missed {m : Model A W} {n : Model A V} {f : W → V}
    (h : BoundedMap m n f) (p : Formula A) (a : global W m p) (b : ¬ global V n p) :
    Strict (global V n) (global W m) :=
  ⟨fun q t w => (h.local_iff q w).mpr (t _), ⟨p, a, b⟩, ⟨.imp .bot .bot, fun _ => id⟩⟩

/-- All target truths transfer, but a missed component can block reflection. -/
theorem missing_strict :
    Strict (global Bool (⟨fun _ _ => False, fun _ v => v = true⟩ : Model Unit Bool))
      (global Unit (⟨fun _ _ => False, fun _ _ => True⟩ : Model Unit Unit)) := by
  have h : BoundedMap (⟨fun _ _ => False, fun _ _ => True⟩ : Model Unit Unit)
      (⟨fun _ _ => False, fun _ v => v = true⟩ : Model Unit Bool) (fun _ => true) :=
    ⟨fun _ _ => ⟨fun _ => rfl, fun _ => trivial⟩, fun _ _ a => a, fun _ _ a => a.elim⟩
  exact strict_of_missed h (.atom ()) (fun _ => trivial) (fun a => Bool.false_ne_true (a false))

end PhilLib.Modal
