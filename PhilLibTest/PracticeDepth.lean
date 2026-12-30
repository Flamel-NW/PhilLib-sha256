import PhilLib.Action.PartialPlans
import PhilLib.Ethics.CodeCost
import PhilLib.Ethics.Control
import PhilLib.Ethics.Transfers
import PhilLib.Ethics.Involvement
import PhilLib.Social.WeakArrow

/-! Domain, information and feasibility changes in existing comparisons. -/
namespace PhilLibTest.PracticeDepth
open PhilLib Comparison
section
open DoubleEffect

example : CommonVictim (episodes False False) ∧ ¬ DirectAgency (episodes False False) :=
  ⟨⟨true,false,rfl,rfl,by simp [episodes]⟩,(episodes_iff ..).mp⟩

example : Permitted (episodes True False).toCase ∧ DirectAgency (episodes True False) :=
  ⟨⟨trivial,(routes_side ..).mpr id,fun h => h.2.2,trivial⟩,(episodes_iff ..).mpr trivial⟩

example {m : Involvement Bool Bool Bool} (h : ∀ e, m.victim e = e) :
    CommonVictim m → DirectAgency m :=
  (unique_involvement ⟨m,fun i j same => (h i).symm.trans (same.trans (h j))⟩).mpr

example : DirectAgency (episodes True True) ∧ ¬ Direct (episodes True True).toCase :=
  ⟨(episodes_iff ..).mpr trivial,fun n => n ⟨rfl,rfl,trivial⟩⟩
end

section
open SocialChoice Weak

example {A V : Type} (d : Agenda A) (r : Roll V) (i : V) :
    ∃ f : Rule V A, Admissible f ∧ Binds f ∧ ¬ Copies f := by
  obtain ⟨f,h,n⟩ := (projection_strict d i).converseFails
  exact ⟨f,h,dictatorship d r f h,n⟩

example {A V : Type} (d : Agenda A) (r : Roll V) (i : V) :
    ¬ Compatible (Admissible (A := A) (V := V)) (fun f => ¬ Binds f) :=
  (conflict d r i).incompatible

example {A : Type} (a : Ballot A) (x y : A) (h : a.above x y) :
    (priority a (byScore (fun _ => 0))).above x y :=
  .inr ⟨Nat.lt_irrefl _,h⟩

example {A V : Type} (i : V) :
    Admissible (fun p : Reports V A => (p i).above) :=
  projection _ ⟨i,fun _ => rfl⟩
end

section
open Consequences

example : Curriculum 1 (true,false) := (cost_frontier _ _).mpr (.inl ⟨rfl,by decide⟩)
example : Curriculum 2 (true,false) ∧ Curriculum 2 (false,false) :=
  ⟨(cost_frontier _ _).mpr (.inl ⟨rfl,by decide⟩),(cost_frontier _ _).mpr (.inr ⟨rfl,by decide⟩)⟩
example : ¬ Curriculum 3 (true,false) := by rw [cost_frontier]; simp
example : ¬ Curriculum 0 (false,false) := by rw [cost_frontier]; simp
example (n : Nat) : ¬ Curriculum n (true,true) := by rw [cost_frontier]; simp
example (u v : Bool → Nat) :
    Equivalent (Net (fun _ => True) u v (fun _ => 100)) (Optimal (fun _ => True) u v) :=
  constant_cost _ _ _ _ (fun _ _ _ _ => rfl)
end

section
open Distribution

example : ¬ Aligned (3,1) (0,4) := by simp [Aligned]
example : Aligned (1,1) (0,2) := .inl ⟨by decide,by decide⟩
example : NoCrossing Leximin := crossing_strict.forward _ leximin_transfer
example : ¬ NoCrossing Total :=
  fun h => transfer_conflict_without_crossing.incompatible ⟨_,h,total_indifference⟩
example (r : SocialChoice.Preference Allocation) (a : AnonymousProposal r) (h : NoCrossing r) :
    r (3,1) (0,4) :=
  (anonymous_transfer ⟨r,a⟩).mp h _ _ rfl (by decide)
end

section
open Deontic

example : ¬ Ensure (fun _ _ _ => False : Options Bool Unit) true (fun _ => True) :=
  fun ⟨_,⟨_,h⟩,_⟩ => h
example : ¬ Ensure (fun _ _ _ => True : Options Bool Unit) false (· = true) :=
  fun ⟨_,_,a⟩ => Bool.false_ne_true (a false trivial)
example : possible (fun _ _ _ => True : Options Bool Unit) false true := ⟨(),trivial⟩
example {W : Type} :
    Equivalent (OughtControl (fun _ a v => v = a : Options W W))
      (OughtImpliesCan (possible (fun _ a v => v = a))) :=
  (control_recovery _).mpr fun _ _ v _ => ⟨v,⟨v,rfl⟩,fun _ h => h⟩
example : Equivalent (OughtControl (fun _ _ _ => False : Options Bool Unit))
    (OughtImpliesCan (possible (fun _ _ _ => False : Options Bool Unit))) :=
  (control_recovery _).mpr fun h => by obtain ⟨_,_,k⟩ := h true; exact k.elim
end

section
open Intention Journey

example : Required trip ticket :=
  fun _ => .means (e := arrive) ⟨.inl rfl,rfl⟩ (.goal _ rfl)
example : OpenStep trip (train false) :=
  ⟨false,(train_iff _ _).mpr rfl⟩
example : ¬ Required trip (train false) :=
  fun h => Bool.false_ne_true ((train_iff _ _).mp (h true))
example : ¬ Equivalent (Required trip) (OpenStep trip) :=
  fun h => Bool.false_ne_true ((train_iff _ _).mp
    (((settled_iff trip).mp h false true _).mp ((train_iff _ false).mpr rfl)))
end

end PhilLibTest.PracticeDepth
