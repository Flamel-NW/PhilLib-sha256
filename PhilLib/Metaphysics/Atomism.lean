import PhilLib.Metaphysics.Mereology
import PhilLib.Metaphysics.Grounding
import PhilLib.Logic.Comparison

/-!
# Mereological atoms and descent

We compare two theses about a partial order of parts. Each object may have
an atom below it even though some chains of proper parts descend forever.
The descent argument uses the mathematics of foundationalism without
identifying parthood with metaphysical grounding.
-/

namespace PhilLib.Mereology

open Comparison

variable {A : Type} (P : Relation A)

/-- The first object is a distinct part of the second. -/
def Proper (x y : A) := P x y ∧ x ≠ y
/-- Every part of the object equals the object itself. -/
def Atom (x : A) := ∀ y, P y x → y = x
/-- Each object has at least one atomic part. -/
def Atomic := ∀ x, ∃ a, P a x ∧ Atom P a
/-- Every part of the designated object has a proper part. -/
def Gunk (x : A) := ∀ y, P y x → ∃ z, Proper P z y
/-- Every object has a proper part. -/
def Atomless := ∀ x, ∃ y, Proper P y x

/-- Proper parthood is a strict order under the ordinary parthood assumptions. -/
theorem proper_strict (h : Parthood P) : Grounding.Strict (Proper P) := by
  refine ⟨fun _ he => he.2 rfl, ?_⟩
  rintro x y z ⟨hxy, hn⟩ ⟨hyz, _⟩
  refine ⟨h.trans x y z hxy hyz, ?_⟩
  rintro rfl
  exact hn (h.antisymm x y hxy hyz)

/-- An atom is a minimal element of the proper-part relation. -/
theorem atom_iff_fundamental :
    Equivalent (Atom P) (Grounding.Fundamental (Proper P)) := by
  intro x
  exact ⟨fun h y hy => hy.2 (h y hy.1),
    fun h y hy => Classical.byContradiction fun hn => h y ⟨hy, hn⟩⟩

/-- Applying well-founded induction to proper parts yields an atom below any object. -/
theorem atomic_of_wellFounded (h : Parthood P) (wf : WellFounded (Proper P)) :
    Atomic P := by
  intro x
  obtain ⟨a, ha, eq | hp⟩ :=
    Grounding.has_foundation _ (proper_strict P h).trans wf x
  · exact ⟨a, eq ▸ h.refl a, (atom_iff_fundamental P a).mpr ha⟩
  · exact ⟨a, hp.1, (atom_iff_fundamental P a).mpr ha⟩

/-- An object is gunky exactly when no atom is part of it. -/
theorem gunk_iff_no_atom :
    Equivalent (Gunk P) (fun x => ¬ ∃ a, P a x ∧ Atom P a) := by
  intro x
  constructor
  · rintro h ⟨a, ha, hat⟩
    obtain ⟨b, hb, hn⟩ := h a ha
    exact hn (hat b hb)
  · intro h y hy
    apply Classical.byContradiction
    exact fun hn => h ⟨y, hy, (atom_iff_fundamental P y).mpr (fun z hz => hn ⟨z, hz⟩)⟩

/-- A failure of atomism requires some gunk, though other objects may still be atomic. -/
theorem not_atomic_iff_gunk : ¬ Atomic P ↔ ∃ x, Gunk P x := by
  rw [Atomic, Classical.not_forall]
  exact exists_congr fun x => (gunk_iff_no_atom P x).symm

/-- The equality order makes every object an atom and forbids any descent. -/
theorem discrete (A : Type) :
    Parthood (@Eq A) ∧ StrongSupplementation (@Eq A) ∧ WellFounded (Proper (@Eq A)) := by
  refine ⟨⟨fun _ => rfl, fun _ _ _ h k => h.trans k, fun _ _ h _ => h⟩, ?_, ?_⟩
  · intro x y hn
    refine ⟨x, rfl, ?_⟩
    rintro ⟨z, hx, hy⟩
    exact hn (hx.symm.trans hy)
  · exact ⟨fun x => .intro x (fun _ h => (h.2 h.1).elim)⟩

/-- A reverse natural order gives an atomless partial order. It need not satisfy supplementation. -/
theorem atomless_order :
    Parthood (fun x y : Nat => y ≤ x) ∧ Atomless (fun x y : Nat => y ≤ x) := by
  refine ⟨⟨Nat.le_refl, fun _ _ _ h k => Nat.le_trans k h,
    fun _ _ h k => Nat.le_antisymm k h⟩, ?_⟩
  exact fun n => ⟨n + 1, Nat.le_succ n, Nat.succ_ne_self n⟩

/-- Atomism and universal atomlessness are individually satisfiable and incompatible. -/
theorem atomism_conflict :
    Conflict (fun r : {p : Relation Nat // Parthood p} => Atomic r.val)
      (fun r => Atomless r.val) := by
  obtain ⟨hd, _, hw⟩ := discrete Nat
  refine ⟨⟨⟨Eq, hd⟩, atomic_of_wellFounded _ hd hw⟩,
    ⟨⟨_, atomless_order.1⟩, atomless_order.2⟩, ?_⟩
  rintro ⟨r, ha, hg⟩
  obtain ⟨a, _, hat⟩ := ha 0
  obtain ⟨b, hb, hn⟩ := hg a
  exact hn (hat b hb)

namespace Regions

/-- Nonempty regions avoid introducing an empty common part. -/
abbrev Region := {s : Nat → Prop // ∃ n, s n}

/-- Parthood by inclusion of inhabited regions of natural numbers. -/
def part (x y : Region) := ∀ n, x.val n → y.val n
/-- The region containing exactly one natural number. -/
def point (n : Nat) : Region := ⟨fun k => k = n, n, rfl⟩
/-- The region consisting of all numbers at or above the cutoff. -/
def tail (n : Nat) : Region := ⟨fun k => n ≤ k, n, Nat.le_refl n⟩

/-- Region inclusion is a partial order. -/
theorem order : Parthood part :=
  ⟨fun _ _ h => h, fun _ _ _ h k n hn => k n (h n hn),
    fun _ _ h k => Subtype.ext (funext fun n => propext ⟨h n, k n⟩)⟩

/-- The singleton at any point of a region is an atomic part. -/
theorem point_part {x : Region} {n : Nat} (hx : x.val n) :
    part (point n) x ∧ Atom part (point n) := by
  refine ⟨?_, ?_⟩
  · intro k hk
    exact (show k = n from hk).symm ▸ hx
  · intro y hy
    obtain ⟨k, hk⟩ := y.property
    have e : k = n := hy k hk
    apply order.antisymm _ _ hy
    intro j hj
    have he : j = n := hj
    exact e.trans he.symm ▸ hk

/-- Every nonempty region has an atomic part. -/
theorem atomic : Atomic part := by
  intro x
  obtain ⟨n, hn⟩ := x.property
  exact ⟨point n, point_part hn⟩

/-- A point in the difference of two regions supplies a disjoint supplement. -/
theorem supplementation : StrongSupplementation part := by
  intro x y h
  have diff : ∃ n, x.val n ∧ ¬ y.val n := by
    classical
    simpa [part] using h
  obtain ⟨n, hx, hy⟩ := diff
  refine ⟨point n, (point_part hx).1, ?_⟩
  rintro ⟨z, hz, hzy⟩
  obtain ⟨k, hk⟩ := z.property
  have e : k = n := hz k hk
  exact hy (e ▸ hzy k hk)

/-- Removing each least point in turn gives a never-ending proper-part chain. -/
theorem descending (n : Nat) : Proper part (tail (n + 1)) (tail n) := by
  refine ⟨fun _ h => Nat.le_trans (Nat.le_succ n) h, ?_⟩
  intro e
  have bad : (tail (n + 1)).val n := e.symm ▸ (show (tail n).val n from Nat.le_refl _)
  exact Nat.lt_irrefl n bad

/-- Atomism does not guarantee termination of all descent paths. -/
theorem not_wellFounded : ¬ WellFounded (Proper part) := by
  intro hw
  have noTail : ∀ x, ∀ n, x ≠ tail n := by
    intro x
    induction x using hw.induction with
    | h x ih =>
      rintro n rfl
      exact ih _ (descending n) (n + 1) rfl
  exact noTail _ 0 rfl

/-- Even under strong supplementation, well-foundedness is strictly stronger than atomism. -/
theorem wellFounded_strict_atomic :
    Strict (fun r : {p : Relation Region // Parthood p ∧ StrongSupplementation p} =>
      WellFounded (Proper r.val)) (fun r => Atomic r.val) := by
  obtain ⟨hd, hs, hw⟩ := discrete Region
  exact ⟨fun r => atomic_of_wellFounded _ r.property.1,
    ⟨⟨part, order, supplementation⟩, atomic, not_wellFounded⟩, ⟨⟨Eq, hd, hs⟩, hw⟩⟩

end Regions
end PhilLib.Mereology
