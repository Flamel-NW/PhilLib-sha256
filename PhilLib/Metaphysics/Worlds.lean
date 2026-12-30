import PhilLib.Metaphysics.Actualism

/-!
# Worldmates and the concretist conception of worlds

We represent a concrete world by its inhabitants, treating membership as
parthood in that world. The tie between inhabitants is primitive. Modal
accessibility is a separate relation, with no definition in terms of ties.
-/

namespace PhilLib.Worlds

open Comparison Quantified Inventory

variable {W D : Type}

/-- Extensional, inhabited worlds covering the selected stock of individuals.
The stock can omit fusions that cross worlds. -/
structure Atlas (W D : Type) where
  member : Domain W D
  tie : Relation D
  inhabited : ∀ w, ∃ x, member w x
  covered : ∀ x, ∃ w, member w x
  ext : ∀ w u, (∀ x, member w x ↔ member u x) → w = u

/-- Inhabitants sharing a world are spatiotemporally related. -/
def Connected (a : Atlas W D) :=
  ∀ w x y, a.member w x → a.member w y → a.tie x y

/-- No inhabitant bears the tie to an outsider. -/
def Maximal (a : Atlas W D) :=
  ∀ w x y, a.member w x → a.tie x y → a.member w y

/-- Two inhabitants share some world. -/
def Mates (a : Atlas W D) : Relation D :=
  fun x y => ∃ w, a.member w x ∧ a.member w y

/-- Any individual in the modeled stock belongs to at most one world. -/
def Bound (a : Atlas W D) :=
  ∀ w u x, a.member w x → a.member u x → w = u

/-- The connectedness and maximality conditions on concrete worlds. -/
def Concrete (a : Atlas W D) := Connected a ∧ Maximal a

/-- Distinct worlds have no tie between their inhabitants. -/
def Isolated (a : Atlas W D) :=
  ∀ w u x y, a.member w x → a.member u y → a.tie x y → w = u

/-- If two maximal connected worlds overlap, their inhabitants coincide.
Extensionality then identifies the worlds. -/
theorem worldbound : Implies (Concrete (W := W) (D := D)) Bound := by
  rintro a ⟨c, m⟩ w u x p q
  exact a.ext w u fun y => ⟨fun h => m u x y q (c w x y p h),
    fun h => m w x y p (c u x y q h)⟩

/-- On connected worlds covering the stock, maximality amounts to isolation. -/
theorem maximal_iff :
    Equivalent (restrict (Connected (W := W) (D := D)) Maximal)
      (restrict Connected Isolated) := by
  intro a
  constructor
  · intro h w u x y p q t
    exact worldbound _ ⟨a.property, h⟩ w u y (h w x y p t) q
  · intro h w x y p t
    obtain ⟨u, q⟩ := a.val.covered y
    exact (h w u x y p q t).symm ▸ q

/-- Worldbound membership and a tie exactly tracking co-membership recover
the two structural requirements of the concrete-world reading. -/
theorem concrete_iff :
    Equivalent (Concrete (W := W) (D := D))
      (fun a => Bound a ∧ ∀ x y, a.tie x y ↔ Mates a x y) := by
  intro a
  constructor
  · intro h
    refine ⟨worldbound _ h, fun x y => ⟨?_, ?_⟩⟩
    · intro t
      obtain ⟨w, p⟩ := a.covered x
      exact ⟨w, p, h.2 w x y p t⟩
    · exact fun ⟨w, p, q⟩ => h.1 w x y p q
  · rintro ⟨b, e⟩
    refine ⟨fun w x y p q => (e x y).mpr ⟨w, p, q⟩, ?_⟩
    intro w x y p t
    obtain ⟨u, f, g⟩ := (e x y).mp t
    exact (b u w x f p) ▸ g

/-- The worldmate tie is an equivalence on the represented inhabitants.
Its transitivity is derived from the two world conditions. -/
theorem tie_equivalence {a : Atlas W D} (h : Concrete a) : Equivalence a.tie := by
  have law := ((concrete_iff a).mp h).2
  constructor
  · intro x
    obtain ⟨w, p⟩ := a.covered x
    exact h.1 _ _ _ p p
  · intro x y t
    obtain ⟨w, p, q⟩ := (law x y).mp t
    exact h.1 _ _ _ q p
  · intro x y z t s
    obtain ⟨w, p, q⟩ := (law x y).mp t
    exact h.1 _ _ _ p (h.2 _ _ _ q s)

/-- Actuality of an individual relative to a context is membership
at the world containing the speaker. -/
def actualFor (a : Atlas W D) (speaker x : D) := Mates a speaker x

/-- At a concrete world the indexical test coincides with local membership. -/
theorem actual_iff {a : Atlas W D} (h : Concrete a) {w : W} {s : D}
    (p : a.member w s) : Equivalent (actualFor a s) (a.member w) := by
  intro x
  constructor
  · rintro ⟨u, q, g⟩
    exact (worldbound a h u w s q p) ▸ g
  · exact fun g => ⟨w, p, g⟩

/-- With a second inhabited world, comprehensive quantification always reaches
beyond the occupants of the chosen one. -/
theorem other_world {a : Atlas W D} (h : Bound a) {w u : W} (ne : w ≠ u) :
    PossibilistAt w (total a.member) := by
  obtain ⟨x, e⟩ := a.inhabited u
  exact ⟨x, ⟨u, e⟩, fun p => ne (h w u x p e)⟩

/-- A two-world atlas with singleton worlds and an independently chosen tie. -/
def singles (r : Relation Bool) : Atlas Bool Bool where
  member := Eq
  tie := r
  inhabited w := ⟨w, rfl⟩
  covered x := ⟨x, rfl⟩
  ext _ u h := (h u).mpr rfl

/-- When individual membership is fixed by equality, concrete worlds require
exactly the identity tie. -/
theorem singles_iff (r : Relation Bool) : Concrete (singles r) ↔ r = Eq := by
  constructor
  · intro h
    funext x y
    exact propext ⟨fun t => h.2 x x y rfl t, fun e => h.1 x x y rfl e⟩
  · rintro rfl
    exact ⟨fun _ _ _ p q => Eq.trans (Eq.symm p) q, fun _ _ _ p q => Eq.trans p q⟩

/-- S5 and the concrete world conditions are independent if modal access
has no prescribed link to ties between individuals. -/
theorem access_independent :
    Independent (fun a : Atlas Bool Bool × Relation Bool => Concrete a.1)
      (fun a => Frame.S5 a.2) := by
  let all : Relation Bool := fun _ _ => True
  let none : Relation Bool := fun _ _ => False
  have yes := (singles_iff Eq).mpr rfl
  have no : ¬ Concrete (singles all) := by
    intro h
    exact Bool.false_ne_true (Eq.mp (congrFun (congrFun ((singles_iff _).mp h) false) true) trivial)
  have good : Frame.S5 all :=
    ⟨⟨fun _ => trivial, fun _ _ _ _ _ => trivial⟩, fun _ _ _ => trivial⟩
  have bad : ¬ Frame.S5 none := fun h => h.refl false
  exact ⟨⟨⟨(singles Eq, none), yes, bad⟩, ⟨(singles all, all), good, no⟩⟩,
    ⟨(singles Eq, all), yes, good⟩, ⟨(singles all, none), no, bad⟩⟩

end PhilLib.Worlds
