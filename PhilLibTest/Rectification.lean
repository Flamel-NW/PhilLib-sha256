import PhilLib.Politics.Rectification

/-! Regression tests for counterfactual titles and ordinary resale. -/

namespace PhilLibTest.Rectification
open PhilLib.Title PhilLib.Comparison

private def defective : History Bool := ⟨true, False, []⟩
private def direct : History Bool := ⟨false, True, []⟩
private def indirect : History Bool := ⟨true, True, [⟨true, false, True⟩]⟩

-- Even the actual record is eligible here. Its invalid origin excludes it.
private def inquiry : Inquiry Bool where
  actual := defective
  defective := fun h => ((initial true true False).mp h).1
  eligible h := h = direct ∨ h = indirect ∨ h = defective
  viable := ⟨direct, .inl rfl, .acquire trivial⟩

example : inquiry.eligible indirect ∧ Valid indirect ∧ indirect ≠ direct := by
  refine ⟨.inr (.inl rfl), ?_, ?_⟩
  · exact (path_iff _ _ _ _).mpr ⟨trivial, ⟨rfl, trivial, trivial⟩, rfl⟩
  · intro e
    exact Bool.false_ne_true (congrArg History.claimant e.symm)

private theorem title : UniqueTitle inquiry := by
  have owner (h : History Bool) (e : inquiry.eligible h) (v : Valid h) : holder h = false := by
    rcases e with rfl | rfl | rfl
    · rfl
    · rfl
    · exact (inquiry.defective v).elim
  intro h k eh vh ek vk
  exact (owner h eh vh).trans (owner k ek vk).symm

example : Equivalent (Secure inquiry) (Possible inquiry) :=
  (agreement_iff_unique inquiry).mpr title

example : Secure inquiry false :=
  ((agreement_iff_unique inquiry).mpr title false).mpr
    ⟨direct, .inl rfl, .acquire trivial, .acquire trivial⟩

example (p : Bool) : ∃ i : Inquiry Bool, Possible i p ∧ ¬ Secure i p :=
  (secure_strict p).converseFails

example (i : Inquiry Bool) (p : Bool) (s : Secure i p) : Possible i p :=
  secure_implies_possible i p s

example : ¬ Valid { inquiry.actual with log := inquiry.actual.log ++
    [⟨true, false, True⟩, ⟨false, true, True⟩] } :=
  resale_no_cure [⟨true, false, True⟩, ⟨false, true, True⟩] inquiry.actual inquiry.defective

end PhilLibTest.Rectification
