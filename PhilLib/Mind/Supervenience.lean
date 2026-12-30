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
  fun w => Determines.pullback h (Prod.mk w)

/-- Within-world comparisons suffice when a physical profile determines the world. -/
theorem strong_of_weak {physical : W → I → P} {mental : W → I → M}
    (h : Weak physical mental)
    (world : ∀ w v i j, physical w i = physical v j → w = v) :
    Strong physical mental := by
  let record := fun z : W × I => physical z.1 z.2
  have recover : Determines record Prod.fst :=
    fun x y => world x.1 y.1 x.2 y.2
  exact ((Determines.pair_iff record Prod.fst record).mpr
    ⟨recover, Determines.refl _⟩).trans ((Determines.context_iff physical mental).mpr h)

/-- Both worlds contain distinct physical duplicates. Mental values flip between worlds. -/
theorem weak_not_strong :
    ∃ physical mental : Bool → Bool × Bool → Bool,
      Weak physical mental ∧ ¬ Strong physical mental := by
  refine ⟨fun _ i => i.1, fun w i => w ^^ i.1, ?_, ?_⟩
  · exact fun w => Determines.post Prod.fst (fun b => w ^^ b)
  · exact Determines.refute (x := (false, false, false)) (y := (true, false, true))
      rfl Bool.false_ne_true

end PhilLib.Supervenience
