import PhilLib.Language.Boundaries
import PhilLib.Logic.SelectionMaps
import PhilLib.Epistemology.Basing
import PhilLib.Metaphysics.FoundationsAndParts

/-! Regression tests for the seven original entries and their comparison carriers. -/

open PhilLib PhilLib.Comparison

example : ¬ ∃ p : Unit → Prop, ∀ s,
    Language.Venus.recognized s ↔ p (Language.Venus.denote s) :=
  fun h => Language.Venus.recognition_not_extensional
    ((Language.extensional_iff _ _).mpr h)

example : ¬ Compatible (fun p : Nat → Prop => p 0 ∧ ¬ p 3) (Vagueness.Tolerant 3) :=
  fun ⟨p, h, a⟩ => (Vagueness.sorites 3 (by decide)).impossible p h.1 h.2 a

example : Separates (fun p : Bool → Nat → Prop => ∀ w, ∃ i, i < 2 ∧ p w i ∧ ¬ p w (i+1))
    (fun p => ∃ i, i < 2 ∧ ∀ w, p w i ∧ ¬ p w (i+1)) := Vagueness.uniform_strict.converseFails

example : Counterfactual.CEM (fun _ _ _ => False) () (fun _ => True) ∧
    ¬ Counterfactual.Single () (fun _ => True) (fun _ _ _ => False) :=
  ⟨fun _ => .inl (fun _ h => h.elim), fun ⟨_, a, _⟩ => a⟩

example : Separates (fun s => Counterfactual.CEM s () (fun _ => True))
    (Counterfactual.Single () (fun _ => True)) := (Counterfactual.single_strict _ _).converseFails

example {A : Type} (a : A) :
    Separates (Semantics.Consequence (Modal.global Bool) (fun q => q = .atom a))
      (Semantics.Consequence (Modal.localTruth Bool) (fun q => q = .atom a)) :=
  (Modal.local_strict a).converseFails

example {A W V : Type} {m : Modal.Model A W} {n : Modal.Model A V} {f : W → V}
    (h : Modal.BoundedMap m n f) (p : Modal.Formula A) (a : Modal.global W m p) (w : W) :
    Modal.localTruth V (n, f w) p := (Modal.image_iff h p).mp a _ ⟨w, rfl⟩

example : ¬ Grounding.Founded Grounding.regress := by
  intro a
  obtain ⟨w, h, _⟩ := a 0
  exact Grounding.regress_no_base w h

example : ∃ f : Bool → Prop, (∀ x y, Mereology.Fusion Eq f x → Mereology.Fusion Eq f y → x = y) ∧
    ¬ ∃ x, Mereology.Fusion Eq f x := Mereology.fusion_strict.converseFails

example {X P M : Type} (s : Evidence.Profile X P M) (h : Evidence.InternalEvidence s)
    (j : X → P → Prop) (e : Evidence.Evidentialist s j) :
    Determines s.mental j := (Evidence.transfer_iff s).mp h _ e

example {X P M : Type} (s : Evidence.Profile X P M) (j held b : X → P → Prop)
    (h : Evidence.Evidentialist s j)
    (a : Evidence.Evidentialist s (fun x p => held x p ∧ b x p)) :
    Evidence.Evidentialist s (Evidence.Based j held b) :=
  (Evidence.based_iff s held b).mpr a j h
