import PhilLib.Ethics.LiberalParadox

/-!
# Basic liberties, overlapping support and social decisiveness

The schedule lists compossible guarantees. Whether a particular social
ranking gives someone decisive authority over a pair is a separate question.
-/

namespace PhilLib.Civic
open Comparison SocialChoice.Sen

variable {C L R : Type}

/-- All citizens enjoy the same set of liberties. -/
def Equal (s : C → L → Prop) := ∀ i j, s i = s j

/-- An equal schedule that covers the specified minimum. -/
def Scheme (basic : L → Prop) (s : C → L → Prop) :=
  Equal s ∧ ∀ i l, basic l → s i l

/-- Given a citizen, an adequate equal scheme can be presented as a single charter. -/
theorem scheme_iff (i : C) (b : L → Prop) :
    Equivalent (Scheme (C := C) b)
      (fun s => ∃ p, (∀ j, s j = p) ∧ ∀ l, b l → p l) := by
  intro s
  constructor
  · exact fun h => ⟨s i, fun j => h.1 j i, h.2 i⟩
  · rintro ⟨p, h, g⟩
    exact ⟨fun x y => (h x).trans (h y).symm, fun j => (h j).symm ▸ g⟩

/-- A population can be equally deprived of a required liberty. -/
theorem equal_strict (i : C) (l : L) :
    Strict (Scheme (C := C) (fun k => k = l)) Equal :=
  ⟨fun _ h => h.1, ⟨fun _ _ => False, fun _ _ => rfl, fun h => h.2 i l rfl⟩,
   fun _ _ => True, fun _ _ => rfl, fun _ _ _ => trivial⟩

/-- Each citizen can endorse this conception on some ground. -/
def Overlap (support : C → R → Prop) := ∀ i, ∃ r, support i r

/-- The same ground supports endorsement by all citizens. -/
def Common (support : C → R → Prop) := ∃ r, ∀ i, support i r

/-- A common ground suffices. Citizens can instead rely on their own distinct grounds. -/
theorem common_strict : Strict (Common (C := Bool) (R := Bool)) Overlap := by
  refine ⟨fun _ ⟨r, h⟩ i => ⟨r, h i⟩, ⟨Eq, fun i => ⟨i, rfl⟩, ?_⟩,
    fun _ _ => True, false, fun _ => trivial⟩
  rintro ⟨r,h⟩
  exact Bool.false_ne_true ((h false).trans (h true).symm)

/-- A profile of citizen-specific grounds represents overlapping support. -/
theorem acceptance_iff :
    Equivalent (Overlap (C := C) (R := R))
      (fun s => ∃ f : C → R, ∀ i, s i (f i)) :=
  fun _ => ⟨fun h => ⟨fun i => Classical.choose (h i),
    fun i => Classical.choose_spec (h i)⟩,fun ⟨f,h⟩ i => ⟨f i,h i⟩⟩

/-- Even pairwise agreement on some ground need not yield a single
ground everyone endorses. Each of three citizens rejects just one ground. -/
theorem pairwise_strict :
    Strict (Common (C := Fin 3) (R := Fin 3))
      (fun s => ∀ i j, ∃ r, s i r ∧ s j r) := by
  refine ⟨fun _ ⟨r,h⟩ i j => ⟨r,h i,h j⟩, ⟨Ne,?_,?_⟩,
    fun _ _ => True,0,fun _ => trivial⟩
  · decide
  · exact fun ⟨r,h⟩ => h r rfl

/-- A two-person constitution coupled with a social ranking from Sen's example. -/
abbrev Polity := (Bool → Unit → Prop) × Order

/-- A single required liberty for both citizens. -/
def Basic (p : Polity) := Scheme (fun _ => True) p.1

/-- The basic guarantee and Lewd's decisiveness admit all four combinations. -/
theorem decisive_independent : Independent Basic (fun p => LewdRight p.2) := by
  obtain ⟨r, u, h⟩ := liberal_paradox.pr
  obtain ⟨s, _, l⟩ := liberal_paradox.pq
  have n : ¬ LewdRight r := fun a => liberal_paradox.impossible r u a h
  have yes (t : Order) : Basic (fun _ _ => True, t) :=
    ⟨fun _ _ => rfl, fun _ _ _ => trivial⟩
  have no (t : Order) : ¬ Basic (fun _ _ => False, t) := fun a => a.2 false () trivial
  exact ⟨⟨⟨_, yes r, n⟩, ⟨_, l, no s⟩⟩, ⟨_, yes s, l⟩, _, no r, n⟩

/-- Even with the guarantee fixed, imposing both pairwise rights conflicts with unanimity. -/
theorem both_rights_conflict :
    Conflict (fun p : Polity => Basic p ∧ LewdRight p.2 ∧ PrudeRight p.2)
      (fun p => Basic p ∧ Pareto p.2) := by
  obtain ⟨r,a⟩ := rights_conflict.left
  obtain ⟨s,b⟩ := rights_conflict.right
  have h (t : Order) : Basic (fun _ _ => True, t) :=
    ⟨fun _ _ => rfl, fun _ _ _ => trivial⟩
  exact ⟨⟨_, h r, a⟩, ⟨_, h s, b⟩,
    fun ⟨p, x, y⟩ => rights_conflict.incompatible ⟨p.2, x.2, y.2⟩⟩

end PhilLib.Civic
