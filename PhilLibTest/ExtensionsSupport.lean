import PhilLib.Logic.AtomScope
import PhilLib.Language.BeliefContent

namespace PhilLibTest.ExtensionsSupport
open PhilLib Comparison

namespace One
open ManyValued Logic

private theorem alone : ¬ TwoLetters Unit := by
  rintro ⟨a,b,h⟩
  exact h (Subsingleton.elim a b)

private abbrev Validity := Consequence (A := Unit)

-- Validity coincides despite different valuation spaces.
-- extension: designated-support
example : Equivalent (Validity fde) (Validity k3) ∧
    Equivalent (Validity lp) (Validity classical) :=
  ⟨fun s => (no_second_atom alone s).1,fun s => (no_second_atom alone s).2⟩

-- All four remaining pairs are strict, including K3 to LP.
-- extension: designated-support
example : Strict (Validity fde) (Validity lp) ∧ Strict (Validity fde) (Validity classical) ∧
    Strict (Validity k3) (Validity lp) ∧ Strict (Validity k3) (Validity classical) := by
  have a : Equivalent (Validity fde) (Validity k3) := fun s => (no_second_atom alone s).1
  have b : Equivalent (Validity lp) (Validity classical) := fun s => (no_second_atom alone s).2
  have c : Strict (Validity k3) (Validity lp) :=
    ⟨fun s h => restrict_values (L := fde) (M := lp) (fun _ _ => trivial) s ((a s).mpr h),
      ⟨_,one_letter_middle ()⟩,⟨_,identity k3 (.atom ())⟩⟩
  rw [a.eq,← b.eq]
  exact ⟨c,c,c,c⟩

-- Two letters suffice even when further atoms are available.
-- extension: designated-support
example {A : Type} {a b : A} (h : a ≠ b) :
    Independent (Consequence (A := A) k3) (Consequence lp) ∧
    Strict (Consequence (A := A) lp) (Consequence classical) ∧
    Strict (Consequence (A := A) fde) (Consequence k3) :=
  ⟨(independence_threshold A).mpr ⟨a,b,h⟩, ((consistency_threshold A).2.mpr ⟨a,b,h⟩),
    ((consistency_threshold A).1.mpr ⟨a,b,h⟩)⟩

end One

namespace Method
open Language.Implicature Language.BeliefContent Tracking

private def method (first : Fin 4) : Model (Fin 4) where
  actual := 0
  seen x := if x = 2 then 2 else 1
  rank x y := if x = y then 0 else if y = first then 1 else 2

private def claim (x : Fin 4) := x.val < 2

-- Even every belief at every world can be held fixed as the ranking changes.
-- extension: speaker-observation
example : (∀ w, Equivalent (Tracking.Believes (method 2) w) (Tracking.Believes (method 3) w)) ∧
    (∀ i, Equivalent (Language.Implicature.Believes (certain 1))
      (Tracking.Believes (method i) 0)) ∧
    Sensitive (method 2) claim ∧ ¬ Sensitive (method 3) claim := by
  refine ⟨fun _ _ => Iff.rfl,fun i => (tracking_iff id _ _ _).mpr (fun _ h => h),?_,?_⟩
  · intro w h
    have m := h.2 2 (by simp [claim])
    have n := h.1
    simp [method, claim, Tracking.Believes] at m n ⊢
    have hw : w = 2 := by split at m <;> first | omega | split at m <;> omega
    simp [hw]
  · intro h
    apply h 3 _ (by simp [Tracking.Believes,method,claim])
    exact ⟨by simp [claim]; decide,by
      intro w f
      simp [method,claim] at f ⊢
      split <;> first | omega | split <;> omega⟩

-- Agreement on closest false alternatives suffices without a full rank isomorphism.
-- extension: speaker-observation
example {W : Type} (m n : Model W) (p : Intension W)
    (h : ∀ u, Counterfactual.closest m.rank m.actual (fun w => ¬ p w) u ↔
      Counterfactual.closest n.rank n.actual (fun w => ¬ p w) u)
    (b : ∀ u, Tracking.Believes m u p ↔ Tracking.Believes n u p) :
    Sensitive m p ↔ Sensitive n p :=
  ⟨fun s u k t => s u ((h u).mpr k) ((b u).mpr t),
    fun s u k t => s u ((h u).mp k) ((b u).mp t)⟩

end Method
end PhilLibTest.ExtensionsSupport
