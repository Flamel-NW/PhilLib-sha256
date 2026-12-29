import PhilLib.Logic.Determination

/-!
# Weak and strong individual supervenience

Individuals share a fixed domain. Complete property profiles can be compared across worlds.
-/

namespace PhilLib.Supervenience

variable {W I P M : Type}

/-- Physical duplicates within a world must be mental duplicates. -/
def Weak (physical : W → I → P) (mental : W → I → M) :=
  ∀ w, Determines (physical w) (mental w)

/-- Physical duplicates must be mental duplicates even across worlds. -/
def Strong (physical : W → I → P) (mental : W → I → M) :=
  Determines (fun z : W × I => physical z.1 z.2) (fun z => mental z.1 z.2)

/-- Restricting cross-world comparisons to a single world yields weak supervenience. -/
theorem weak_of_strong {physical : W → I → P} {mental : W → I → M}
    (h : Strong physical mental) : Weak physical mental :=
  fun w i j he => h (w, i) (w, j) he

/-- Within-world comparisons suffice when a physical profile determines the world. -/
theorem strong_of_weak {physical : W → I → P} {mental : W → I → M}
    (h : Weak physical mental)
    (world : ∀ w v i j, physical w i = physical v j → w = v) :
    Strong physical mental := by
  rintro ⟨w, i⟩ ⟨v, j⟩ he
  have e := world w v i j he
  subst v
  exact h w i j he

/-- Both worlds contain distinct physical duplicates. Mental values flip between worlds. -/
theorem weak_not_strong :
    ∃ physical mental : Bool → Bool × Bool → Bool,
      Weak physical mental ∧ ¬ Strong physical mental := by
  refine ⟨fun _ i => i.1, fun w i => w ^^ i.1, ?_, ?_⟩
  · exact fun w _ _ he => congrArg (fun b => w ^^ b) he
  · intro h
    have e : false = true := h (false, false, false) (true, false, true) rfl
    cases e

end PhilLib.Supervenience
