import PhilLib.Metaphysics.Worlds

/-!
# De re modality with counterparts

C x y means y is a counterpart of x. This argument order is reversed from
Lewis (1968). A comparison with identity uses the same inhabitants at each
world and makes the same existence restriction on both sides.
-/

namespace PhilLib.Counterpart

open Comparison Worlds Quantified

variable {W D : Type}

/-- The represented individuals are worldbound and each is its sole
counterpart in its own world. Coverage supplies the existence clauses. -/
structure Lawful (a : Atlas W D) (C : Relation D) : Prop where
  bound : Bound a
  self : ∀ x, C x x
  home : ∀ w x y, a.member w x → a.member w y → C x y → x = y

/-- Some counterpart in the target world passes the test. -/
def AtWorld (a : Atlas W D) (C : Relation D) (x : D) (w : W) (p : D → Prop) :=
  ∃ y, a.member w y ∧ C x y ∧ p y

/-- A de re possibility, using every world and the relevant counterparts there. -/
def Could (a : Atlas W D) (C : Relation D) (x : D) (p : Domain W D) :=
  ∃ w, AtWorld a C x w (p w)

/-- An existence-conditioned necessity. A world lacking counterparts contributes no test. -/
def Must (a : Atlas W D) (C : Relation D) (x : D) (p : Domain W D) :=
  ∀ w y, a.member w y → C x y → p w y

/-- On the identity reading a possibility needs a world containing x itself. -/
theorem identity_iff (a : Atlas W D) (x : D) :
    Equivalent (Could a Eq x) (fun p => ∃ w, a.member w x ∧ p w x) := by
  intro p
  constructor
  · rintro ⟨w, _, e, rfl, h⟩
    exact ⟨w, e, h⟩
  · exact fun ⟨w, e, h⟩ => ⟨w, x, e, rfl, h⟩

/-- Inclusion of candidate relations is exactly preservation of every de re possibility.
The converse uses the test of being a particular candidate. -/
theorem could_iff (a : Atlas W D) (C R : Relation D) (x : D) :
    Implies (Could a C x) (Could a R x) ↔ Implies (C x) (R x) := by
  constructor
  · intro h y e
    obtain ⟨w, p⟩ := a.covered y
    obtain ⟨_, z, _, k, rfl⟩ := h (fun _ z => z = y) ⟨w, y, p, e, rfl⟩
    exact k
  · exact fun h _ ⟨w, y, p, e, q⟩ => ⟨w, y, p, h y e, q⟩

/-- Necessity reverses the candidate inclusion test. -/
theorem must_iff (a : Atlas W D) (C R : Relation D) (x : D) :
    Implies (Must a C x) (Must a R x) ↔ Implies (R x) (C x) := by
  constructor
  · intro h y e
    obtain ⟨w, p⟩ := a.covered y
    exact h (fun _ => C x) (fun _ _ _ k => k) w y p e
  · exact fun h _ k w y p e => k w y p (h y e)

/-- With self-counterparthood, recovery of the identity reading for all tests
is equivalent to absence of any distinct counterpart. -/
theorem agreement_iff (a : Atlas W D) (x : D) :
    Equivalent (restrict (Lawful a)
      (fun C => Equivalent (Could a C x) (Could a Eq x)))
      (restrict (Lawful a) (fun C => ∀ y, C x y → y = x)) := by
  intro c
  constructor
  · intro h y e
    exact ((could_iff a c.val Eq x).mp (fun p => (h p).mp) y e).symm
  · intro h
    apply equivalent_iff.mpr
    exact ⟨(could_iff _ _ _ _).mpr fun y e => (h y e).symm,
      (could_iff _ _ _ _).mpr (by rintro _ rfl; exact c.property.self x)⟩

/-- A counterpart in another world strictly expands possibility for a worldbound subject. -/
theorem possibility_strict {a : Atlas W D} {C : Relation D} {w u : W} {x y : D}
    (h : Lawful a C) (p : a.member w x) (q : a.member u y) (ne : w ≠ u) (e : C x y) :
    Strict (Could a Eq x) (Could a C x) := by
  refine ⟨(could_iff _ _ _ _).mpr ?_,
    ⟨fun v _ => v = u, ⟨u, y, q, e, rfl⟩, ?_⟩,
    ⟨fun _ _ => True, w, x, p, rfl, trivial⟩⟩
  · rintro _ rfl
    exact h.self x
  · rintro ⟨v, _, m, rfl, eq⟩
    exact ne ((h.bound w v x p m).trans eq)

/-- The same witness strictly weakens necessity. -/
theorem necessity_strict {a : Atlas W D} {C : Relation D} {w u : W} {x y : D}
    (h : Lawful a C) (p : a.member w x) (q : a.member u y) (ne : w ≠ u) (e : C x y) :
    Strict (Must a C x) (Must a Eq x) := by
  refine ⟨(must_iff _ _ _ _).mpr ?_,
    ⟨fun v _ => v = w, ?_, fun k => ne (k u y q e).symm⟩,
    ⟨fun _ _ => True, fun _ _ _ _ => trivial⟩⟩
  · rintro _ rfl
    exact h.self x
  · rintro v _ m rfl
    exact h.bound v w x m p

/-- A fixed target world has at most one candidate for this subject. -/
def UniqueAt (a : Atlas W D) (x : D) (w : W) (C : Relation D) :=
  ∀ y z, a.member w y → a.member w z → C x y → C x z → y = z

/-- Separate possibility claims at one target can always be conjoined there
exactly when the subject has at most one counterpart there. -/
theorem conjunction_iff (a : Atlas W D) (x : D) (w : W) :
    Equivalent (UniqueAt a x w)
      (fun C => ∀ p q, AtWorld a C x w p → AtWorld a C x w q →
        AtWorld a C x w (fun y => p y ∧ q y)) := by
  intro C
  constructor
  · rintro h _ _ ⟨y, a₁, c, p⟩ ⟨z, a₂, d, q⟩
    obtain rfl := h y z a₁ a₂ c d
    exact ⟨y, a₁, c, p, q⟩
  · intro h y z a₁ a₂ c d
    obtain ⟨_, _, _, p, q⟩ := h (fun t => y = t) (fun t => t = z)
      ⟨y, a₁, c, rfl⟩ ⟨z, a₂, d, rfl⟩
    exact p.trans q

/-- With a global property extension, counterpart necessity is ordinary
necessity on the relation between individuals, by coverage. -/
theorem must_box (a : Atlas W D) (C : Relation D) (p : D → Prop) :
    Equivalent (fun x => Must a C x (fun _ => p)) (Box C p) := by
  intro x
  constructor
  · intro h y e
    obtain ⟨w, q⟩ := a.covered y
    exact h w y q e
  · exact fun h _ y _ e => h y e

/-- Two worlds. The source has a single occupant and the target has twins. -/
def twins : Atlas Bool (Option Bool) where
  member w x := x.isSome = w
  tie x y := x.isSome = y.isSome
  inhabited := by
    intro w
    cases w
    · exact ⟨none, rfl⟩
    · exact ⟨some true, rfl⟩
  covered x := ⟨x.isSome, rfl⟩
  ext := by
    intro w u h
    cases w
    · exact (h none).mp rfl
    · exact (h (some true)).mp rfl

/-- Both twins represent the source and conversely. Distinct twins do not
represent one another in their own world. -/
def matchTwin (x y : Option Bool) := x = y ∨ x.isSome ≠ y.isSome

/-- The twins inhabit maximal connected worlds and respect home-world uniqueness. -/
theorem lawful_twins : Concrete twins ∧ Lawful twins matchTwin := by
  refine ⟨⟨fun _ _ _ p q => Eq.trans p (Eq.symm q),
    fun _ _ _ p q => Eq.trans (Eq.symm q) p⟩, ?_, fun _ => .inl rfl, ?_⟩
  · exact fun _ _ _ p q => Eq.trans (Eq.symm p) q
  · exact fun _ _ _ p q h => h.resolve_right (fun n => n (Eq.trans p (Eq.symm q)))

/-- Two target counterparts refute uniqueness without violating home restrictions. -/
theorem multiple :
    Separates (Lawful twins) (UniqueAt twins none true) := by
  refine ⟨matchTwin, lawful_twins.2, fun h => ?_⟩
  exact Bool.false_ne_true (Option.some.inj (h (some false) (some true) rfl rfl
    (.inr Bool.false_ne_true) (.inr Bool.false_ne_true)))

/-- Even a symmetric choice with home uniqueness can fail axiom 4 on
individuals. The path from one twin through the source misses its shortcut. -/
theorem nontransitive :
    Separates (fun C => Lawful twins C ∧ Frame.Symmetric C) Frame.Four := by
  refine ⟨matchTwin, ⟨lawful_twins.2, ?_⟩, ?_⟩
  · exact fun _ _ h => h.imp Eq.symm Ne.symm
  · intro h
    have e := (Frame.four_iff _).mp h (some false) none (some true)
      (.inr (Ne.symm Bool.false_ne_true)) (.inr Bool.false_ne_true)
    exact Bool.false_ne_true (Option.some.inj (e.resolve_right (fun n => n rfl)))

end PhilLib.Counterpart
