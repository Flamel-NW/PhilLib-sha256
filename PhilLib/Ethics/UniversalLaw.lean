import PhilLib.Ethics.Consequences

/-! # The practical self-defeat test for a maxim -/

namespace PhilLib.UniversalLaw

open Comparison

variable {I : Type}

/-- A class of agents under the triggering circumstances. The end of the
proposed action may depend on which agents adopt it as their policy. -/
structure Maxim (I : Type) where
  trigger : I → Prop
  achieves : (I → Prop) → I → Prop

/-- The means to the end remains effective for those who adopt universally. -/
def Viable (m : Maxim I) := ∀ i, m.trigger i → m.achieves m.trigger i

/-- Acting as the sole adopter is effective in each triggering case. -/
def Alone (m : Maxim I) :=
  ∀ i, m.trigger i → m.achieves (fun j => j = i) i

/-- The practical problem of an effective private exception. -/
def SelfDefeat (m : Maxim I) :=
  ∃ i, m.trigger i ∧ m.achieves (fun j => j = i) i ∧ ¬ m.achieves m.trigger i

/-- Restricting attention to individually effective maxims, universal
viability is equivalent to the absence of such private exceptions. -/
theorem viable_iff :
    Equivalent (fun m : {m : Maxim I // Alone m} => Viable m.val)
      (fun m => ¬ SelfDefeat m.val) := by
  intro m
  exact ⟨fun h ⟨i,hi,_,n⟩ => n (h i hi),
    fun h i hi => Classical.byContradiction fun n => h ⟨i,hi,m.property i hi,n⟩⟩

/-- Promising falsely in need succeeds only while at least one member
of the relevant class keeps promises and thereby sustains trust. -/
def loan (need : I → Prop) : Maxim I :=
  ⟨need, fun adopt _ => ∃ j, ¬ adopt j⟩

/-- If some borrower is in need, universal adoption works exactly when
the trusted practice has a nonadopter outside that class. -/
theorem trust_iff :
    Equivalent (fun n : {n : I → Prop // ∃ i, n i} => Viable (loan n.val))
      (fun n => ∃ j, ¬ n.val j) := by
  intro n
  obtain ⟨i,h⟩ := n.property
  exact ⟨fun k => k i h, fun k _ _ => k⟩

/-- The loan maxim fails when all need funds, despite private effectiveness. -/
theorem deception : SelfDefeat (loan (fun _ : Bool => True)) :=
  ⟨true, trivial, ⟨false, by decide⟩, fun ⟨_,h⟩ => h trivial⟩

/-- In a two-act menu the privately profitable deception is the unique
maximizer and a transparent alternative is the unique viable policy. -/
def borrowing (deceive : Bool) : Maxim Bool :=
  if deceive then loan (fun _ => True) else ⟨fun _ => True, fun _ _ => True⟩

/-- The conflict requires the supplied welfare ranking as well as trust loss. -/
theorem welfare_conflict :
    Conflict (fun a => Viable (borrowing a))
      (Consequences.Best (fun a : Bool => if a then 2 else 1)) := by
  refine ⟨⟨false,fun _ _ => trivial⟩,⟨true,?_⟩,?_⟩
  · intro a
    cases a <;> decide
  · rintro ⟨a,h,k⟩
    cases a
    · exact absurd (k true) (by decide)
    · obtain ⟨_,n⟩ := h true trivial
      exact n trivial

/-- Within the borrowing menu, viability conflicts with maximization exactly when deception scores strictly higher. -/
theorem borrowing_conflict_iff (u : Bool → Nat) :
    Conflict (fun a => Viable (borrowing a)) (Consequences.Best u) ↔ u false < u true := by
  constructor
  · intro h
    apply Nat.lt_of_not_ge
    intro le
    exact h.incompatible ⟨false,fun _ _ => trivial,by intro x; cases x; exact Nat.le_refl _; exact le⟩
  · intro h
    refine ⟨welfare_conflict.left,⟨true,?_⟩,?_⟩
    · intro x
      cases x
      · exact Nat.le_of_lt h
      · exact Nat.le_refl _
    · rintro ⟨_|_,v,k⟩
      · exact Nat.not_le_of_lt h (k true)
      · obtain ⟨_,n⟩ := v true trivial
        exact n trivial

end PhilLib.UniversalLaw
