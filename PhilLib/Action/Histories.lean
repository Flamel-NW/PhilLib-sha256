import PhilLib.Logic.Basic
import PhilLib.Logic.Determination
import PhilLib.Ethics.Alternatives

/-! # Historical alternatives and responsibility principles -/

namespace PhilLib.Histories

open Comparison

variable {H P L F A : Type}

/-- Histories have pasts, laws, continuations and an action read from each continuation. -/
structure Model (H P L F A : Type) where
  past : H → P
  law : H → L
  future : H → F
  act : F → A

/-- The facts and laws held fixed in a counterfactual search. -/
def base (m : Model H P L F A) (h : H) := (m.past h,m.law h)

/-- Alternative histories agree on both fixed components. -/
def access (m : Model H P L F A) : Relation H := fun i j => base m i = base m j

/-- Same past and laws determine the entire continuation. -/
def Deterministic (m : Model H P L F A) := Determines (base m) m.future

/-- A different final action somewhere with the same past and laws. -/
def Alternative (m : Model H P L F A) (i : H) :=
  Diamond (access m) (fun j => m.act (m.future i) ≠ m.act (m.future j)) i

/-- All final actions are settled by their pasts and laws. -/
def Settled (m : Model H P L F A) := ∀ i, ¬ Alternative m i

/-- Modal inability to act otherwise is determination of the action projection. -/
theorem settled_iff :
    Equivalent (Settled (H := H) (P := P) (L := L) (F := F) (A := A))
      (fun m => Determines (base m) (m.act ∘ m.future)) :=
  fun _ => ⟨fun h i j e => Classical.byContradiction fun n => h i ⟨j,e,n⟩,
    fun h i ⟨j,e,n⟩ => n (h i j e)⟩

/-- Determination of continuations entails determination of every action readout. -/
theorem fixes :
    Implies (Deterministic (H := H) (P := P) (L := L) (F := F) (A := A)) Settled :=
  fun m h => (settled_iff m).mpr (Determines.trans h (Determines.post m.future m.act))

/-- With a sufficiently fine action vocabulary, failure of alternatives
recovers determinism. Only separation within fixed backgrounds matters. -/
theorem fine_iff :
    Equivalent (fun m : {m : Model H P L F A //
      ∀ i j, access m i j → m.act (m.future i) = m.act (m.future j) →
        m.future i = m.future j} => Deterministic m.val)
      (fun m => Settled m.val) :=
  fun m => ⟨fixes m.val, fun h i j e => m.property i j e ((settled_iff _).mp h i j e)⟩

/-- Two possible continuations under a common past and laws. -/
abbrev Binary := Model Bool Unit Unit Bool Bool

/-- The future may depend on the branch while the action remains fixed. -/
def branches (future act : Bool → Bool) : Binary :=
  ⟨fun _ => (),fun _ => (),future,act⟩

/-- Indeterminism alone need not secure alternatives at the level of action. -/
theorem deterministic_strict : Strict (Deterministic (H := Bool) (P := Unit) (L := Unit)
    (F := Bool) (A := Bool)) Settled :=
  ⟨fixes,⟨branches id (fun _ => true), (settled_iff _).mpr (fun _ _ _ => rfl),
    fun h => Bool.noConfusion (h false true rfl)⟩,
    ⟨branches (fun _ => true) id,fun _ _ _ => rfl⟩⟩

/-- In a controller case the branches encode decisions and the readout
applies the controller's policy. -/
theorem controller :
    Equivalent Agency.Alternative (fun s =>
      Alternative (branches id (Agency.result s)) s.decision) := by
  intro s
  exact ⟨fun ⟨d,h⟩ => ⟨d,rfl,Ne.symm h⟩,fun ⟨d,_,h⟩ => ⟨d,Ne.symm h⟩⟩

/-- An attribution policy on one branching model. -/
abbrev Rule := Binary × (Bool → Prop)

/-- Every positive attribution requires a historical alternative. -/
def Requires (r : Rule) := Implies r.2 (Alternative r.1)

/-- There is at least one positive attribution. -/
def Positive (r : Rule) := ∃ i, r.2 i

/-- The conflict needs positive attribution as well as the alternative
requirement. The bare requirement can hold vacuously under determinism. -/
theorem responsibility :
    Trilemma (fun r : Rule => Deterministic r.1) Requires Positive := by
  let fixed := branches (fun _ => true) id
  have det : Deterministic fixed := fun _ _ _ => rfl
  refine ⟨⟨(fixed,fun _ => False),det,fun _ h => h.elim⟩,
    ⟨(fixed,fun _ => True),det,true,trivial⟩,
    ⟨(branches id id,fun _ => True),?_,true,trivial⟩,?_⟩
  · intro i _
    exact ⟨!i,rfl,by cases i <;> decide⟩
  · rintro r h k ⟨i,p⟩
    exact fixes r.1 h i (k i p)

/-- A source condition local to the actual decision. No actual
intervention and ownership of the process are assessed separately. -/
def OwnSource (owns : Agency.Attribution) (s : Agency.Situation) :=
  owns s ∧ Agency.Unblocked s

/-- Adding an alternative requirement removes the standby case if the
process is owned there. Ownership is an explicit premise in both cases. -/
theorem source_strict (owns : Agency.Attribution) (standby : owns Agency.standby)
    (openCase : owns Agency.openChoice) :
    Strict (fun s => OwnSource owns s ∧ Alternative (branches id (Agency.result s)) s.decision)
      (OwnSource owns) :=
  ⟨fun _ => And.left, ⟨Agency.standby,⟨standby,Agency.frankfurt.1⟩,
    fun h => Agency.frankfurt.2 ((controller _).mpr h.2)⟩,
    ⟨Agency.openChoice,⟨openCase,rfl⟩,(controller _).mp
      ⟨false,by simp [Agency.result,Agency.openChoice]⟩⟩⟩

end PhilLib.Histories
