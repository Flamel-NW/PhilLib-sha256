import PhilLib.Logic.Frames

/-!
# Parts and wholes

Every object is part of itself. Overlap requires a common part. We assume no universal null part.
Strong supplementation lets us recover parthood from the objects that overlap each item.
-/

namespace PhilLib.Mereology

variable {A : Type} (P : Relation A)

/-- Parthood is a reflexive, transitive and antisymmetric relation. -/
structure Parthood : Prop where
  refl : Frame.Reflexive P
  trans : Frame.Transitive P
  antisymm : ∀ x y, P x y → P y x → x = y

/-- The two objects share a part. -/
def Overlap (x y : A) := ∃ z, P z x ∧ P z y

/-- Failure of parthood has a witness disjoint from the second object. -/
def StrongSupplementation :=
  ∀ x y, ¬ P x y → ∃ z, P z x ∧ ¬ Overlap P z y

/-- A proper part leaves another part of the whole disjoint from it. -/
def WeakSupplementation :=
  ∀ x y, P x y → x ≠ y → ∃ z, P z y ∧ ¬ Overlap P z x

/-- In a partial order, strong supplementation implies weak supplementation. -/
theorem weak_of_strong (h : Parthood P) (s : StrongSupplementation P) :
    WeakSupplementation P :=
  fun x y hp hn => s y x (fun hy => hn (h.antisymm x y hp hy))

/-- Strong supplementation characterizes parthood by inclusion of overlap profiles. -/
theorem strong_iff (h : Parthood P) :
    StrongSupplementation P ↔
      ∀ x y, P x y ↔ ∀ z, Overlap P z x → Overlap P z y := by
  constructor
  · intro s x y
    constructor
    · rintro hp z ⟨u, huz, hux⟩
      exact ⟨u, huz, h.trans u x y hux hp⟩
    · intro cover
      apply Classical.byContradiction
      intro hn
      obtain ⟨z, hz, hd⟩ := s x y hn
      exact hd (cover z ⟨z, h.refl z, hz⟩)
  · intro cover x y hn
    apply Classical.byContradiction
    intro no
    apply hn
    apply (cover x y).mpr
    rintro z ⟨u, huz, hux⟩
    have hu : Overlap P u y := Classical.byContradiction fun hd => no ⟨u, hux, hd⟩
    obtain ⟨v, hvu, hvy⟩ := hu
    exact ⟨v, h.trans v u z hvu huz, hvy⟩

/-- Under strong supplementation, wholes that overlap exactly the same things are identical. -/
theorem extensionality (h : Parthood P) (s : StrongSupplementation P)
    {x y : A} (e : ∀ z, Overlap P z x ↔ Overlap P z y) : x = y :=
  h.antisymm x y (((strong_iff P h).mp s x y).mpr fun z => (e z).mp)
    (((strong_iff P h).mp s y x).mpr fun z => (e z).mpr)

/-- The overlap characterization of fusion leaves existence open. -/
def Fusion (F : A → Prop) (x : A) :=
  ∀ z, Overlap P z x ↔ ∃ y, F y ∧ Overlap P z y

/-- Under strong supplementation, a collection has at most one fusion. -/
theorem fusion_unique (h : Parthood P) (s : StrongSupplementation P)
    {F : A → Prop} {x y : A} (hx : Fusion P F x) (hy : Fusion P F y) : x = y :=
  extensionality P h s fun z => (hx z).trans (hy z).symm

/-- A two-element chain violates weak supplementation because its least element overlaps everything. -/
theorem order_alone_insufficient :
    ∃ r : Relation Bool, Parthood r ∧ ¬ WeakSupplementation r := by
  let r : Relation Bool := fun x y => x = true → y = true
  have h : Parthood r := by
    refine ⟨fun _ hx => hx, fun _ _ _ f g hx => g (f hx), ?_⟩
    intro x y
    cases x <;> cases y <;> simp [r]
  refine ⟨r, h, ?_⟩
  intro s
  obtain ⟨z, _, hd⟩ := s false true (fun _ => rfl) (by decide)
  exact hd ⟨false, (fun e => by cases e), h.refl false⟩

end PhilLib.Mereology
