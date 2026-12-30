import PhilLib.Metaphysics.Dependence

/-!
# Modal tests for essence

Property labels may differ even if their extensions agree at all worlds.
Essence is a primitive judgment, subject to a modal bridge only where stated.
The singleton case uses Fine's premises on pp. 4–5 of *Essence and Modality*.
The finite models test combinations of those premises without assuming a
background set theory.
-/

namespace PhilLib.Essence

open Comparison Quantified Dependence

variable {W D P : Type}

/-- Existence, predication and a primitive verdict about a subject's nature. -/
structure Model (W D P : Type) where
  present : Domain W D
  holds : P → Domain W D
  essential : D → P → Prop

/-- The subject has the property at every world, including worlds where it is absent. -/
def Categorical (x : D) (p : P) (m : Model W D P) :=
  ∀ w, m.holds p w x

/-- The property is necessary conditional on the subject's existence. -/
def Conditional (x : D) (p : P) (m : Model W D P) :=
  ∀ w, m.present w x → m.holds p w x

/-- This predication requires the subject's existence. -/
def RequiresExistence (x : D) (p : P) (m : Model W D P) :=
  ∀ w, m.holds p w x → m.present w x

/-- Every essential predication passes the existence-conditioned test. -/
def Sound (m : Model W D P) :=
  ∀ x p, m.essential x p → Conditional x p m

/-- The existence-conditioned test gives a necessary and sufficient analysis of essence. -/
def Analysis (m : Model W D P) :=
  ∀ x p, m.essential x p ↔ Conditional x p m

/-- At a subject, judgments of essence respect agreement wherever that subject exists. -/
def Invariant (m : Model W D P) :=
  ∀ x p q, (∀ w, m.present w x → (m.holds p w x ↔ m.holds q w x)) →
    (m.essential x p ↔ m.essential x q)

/-- Unconditional necessity suffices for conditional necessity. -/
theorem categorical_implies (x : D) (p : P) :
    Implies (Categorical (W := W) x p) (Conditional x p) :=
  fun _ h w _ => h w

/-- For an existence-entailing predication, the extra demand is precisely necessary existence. -/
theorem categorical_iff {x : D} {p : P} {m : Model W D P}
    (h : RequiresExistence x p m) :
    Categorical x p m ↔ Conditional x p m ∧ ∀ w, m.present w x :=
  ⟨fun k => ⟨categorical_implies _ _ m k, fun w => h w (k w)⟩,
   fun k w => k.1 w (k.2 w)⟩

/-- Both tests have positive instances. A contingent subject separates them. -/
theorem categorical_strict :
    Strict (restrict (RequiresExistence (W := Bool) () ()) (Categorical () ()))
      (restrict (RequiresExistence () ()) (Conditional () ())) := by
  let m : Model Bool Unit Unit :=
    ⟨fun w _ => w = true, fun _ w _ => w = true, fun _ _ => True⟩
  refine ⟨fun a => categorical_implies _ _ a.val, ⟨⟨m, fun _ h => h⟩, fun _ h => h, ?_⟩, ?_⟩
  · intro h
    cases h false
  · exact ⟨⟨⟨fun _ _ => True, fun _ _ _ => True, fun _ _ => True⟩,
      fun _ _ => trivial⟩, fun _ => trivial⟩

/-- The modal analysis forces indifference between coextensive labels for a given subject. -/
theorem analysis_invariant : Implies (Analysis (W := W) (D := D) (P := P)) Invariant := by
  intro m h x p q he
  rw [h x p, h x q]
  exact ⟨fun k w hw => (he w hw).mp (k w hw), fun k w hw => (he w hw).mpr (k w hw)⟩

/-- A property essential to each subject supplies a comparison point for coextension. -/
def PopulatedEssence (m : Model W D P) := ∀ x, ∃ p, m.essential x p

/-- With soundness and at least one essential property per subject, invariance recovers the analysis. -/
theorem analysis_iff :
    Equivalent (restrict (fun m : Model W D P => Sound m ∧ PopulatedEssence m) Analysis)
      (restrict (fun m => Sound m ∧ PopulatedEssence m) Invariant) := by
  intro m
  constructor
  · exact analysis_invariant m.val
  · intro h x p
    refine ⟨m.property.1 x p, ?_⟩
    intro k
    obtain ⟨q, hq⟩ := m.property.2 x
    exact (h x q p (fun w hw => ⟨fun _ => k w hw,
      fun _ => m.property.1 x q hq w hw⟩)).mp hq

/-- A sound, populated essence can still distinguish necessarily coextensive properties. -/
theorem sound_separates :
    Separates (restrict (PopulatedEssence (W := Bool) (D := Unit) (P := Bool)) Sound)
      (restrict PopulatedEssence Invariant) := by
  let m : Model Bool Unit Bool := ⟨fun _ _ => True, fun _ _ _ => True, fun _ p => p = true⟩
  refine ⟨⟨m, fun _ => ⟨true, rfl⟩⟩, fun _ _ _ _ _ => trivial, ?_⟩
  intro h
  cases (h () true false (fun _ _ => Iff.rfl)).mp rfl

/-- An empty essential profile can respect every coextension without accepting the analysis. -/
theorem empty_separates :
    Separates (restrict (Sound (W := Unit) (D := Unit) (P := Unit)) Invariant)
      (restrict Sound Analysis) := by
  let m : Model Unit Unit Unit := ⟨fun _ _ => True, fun _ _ _ => True, fun _ _ => False⟩
  exact ⟨⟨m, fun _ _ _ _ _ => trivial⟩, fun _ _ _ _ => Iff.rfl,
    fun h => (h () ()).mpr (fun _ _ => trivial)⟩

/-- The existence of the individual necessitates the existence of its singleton. -/
def SingletonExists (a s : D) (m : Model W D P) :=
  Rigid a s m.present

/-- The individual's belonging to its specified singleton is inessential to the individual. -/
def Inessential (a : D) (member : P) (m : Model W D P) :=
  ¬ m.essential a member

/-- If co-presence guarantees membership, the two modal premises give conditional necessity. -/
theorem membership_necessary {a s : D} {member : P} {m : Model W D P}
    (h : SingletonExists a s m)
    (k : ∀ w, m.present w a → m.present w s → m.holds member w a) :
    Conditional a member m :=
  fun w hw => k w hw (h w hw)

/-- Fine's objection to the sufficiency direction uses only a local membership assumption. -/
theorem singleton_objection {a s : D} {member : P} {m : Model W D P}
    (h : SingletonExists a s m)
    (k : ∀ w, m.present w a → m.present w s → m.holds member w a)
    (v : Inessential a member m) : ¬ Analysis m :=
  fun r => v ((r a member).mpr (membership_necessary h k))

/-- Distinct possible subjects, a sound essential containment verdict, and two readings of one fact. -/
structure Setting (a s : D) (member contains : P) (m : Model W D P) : Prop where
  distinct : a ≠ s
  possible : Possible s m.present
  sound : Sound m
  containment : m.essential s contains
  contains_iff : ∀ w, m.holds contains w s ↔ m.present w a ∧ m.present w s
  member_iff : ∀ w, m.holds member w a ↔ m.present w a ∧ m.present w s

/-- Essential containment and its existence conditions force the reverse rigid dependence. -/
theorem singleton_requires_member {a s : D} {p q : P} {m : Model W D P}
    (h : Setting a s p q m) : Rigid s a m.present :=
  fun w hw => ((h.contains_iff w).mp (h.sound s q h.containment w hw)).1

/-- The two switches vary singleton availability and the verdict on membership independently.
False denotes the individual or membership. True denotes the set or containment. -/
def pair (always essential : Bool) : Model Bool Bool Bool where
  present w x := x = false ∨ w = false ∨ always = true
  holds p w x := p = x ∧ (w = false ∨ always = true)
  essential x p := p = x ∧ (x = true ∨ essential = true)

/-- Every pair has a possible singleton with essential containment, provided verdicts are sound. -/
theorem pair_setting (u v : Bool) (h : v = true → u = true) :
    Setting false true false true (pair u v) := by
  refine ⟨by decide, ⟨false, .inr (.inl rfl)⟩, ?_, ⟨rfl, .inl rfl⟩,
    fun w => by simp [pair], fun w => by simp [pair]⟩
  rintro x p ⟨hp, hx⟩ w hw
  refine ⟨hp, ?_⟩
  rcases hx with rfl | hv
  · exact hw.resolve_left (by decide)
  · exact .inr (h hv)

/-- Matching the two switches satisfies the analysis for all four subject-property pairs. -/
theorem pair_analysis (u : Bool) : Analysis (pair u u) := by
  intro x p
  refine ⟨(pair_setting u u id).sound x p, ?_⟩
  intro h
  refine ⟨(h false (.inr (.inl rfl))).1, ?_⟩
  cases x
  · exact .inr ((h true (.inl rfl)).2.resolve_left (by decide))
  · exact .inl rfl

/-- The analysis, singleton availability and inessential membership are pairwise consistent
but jointly impossible, even with soundness and essential containment held fixed. -/
theorem singleton_trilemma :
    Trilemma (restrict (Setting (W := Bool) false true false true) Analysis)
      (restrict (Setting false true false true) (SingletonExists false true))
      (restrict (Setting false true false true) (Inessential false false)) := by
  refine ⟨⟨⟨_, pair_setting true true id⟩, pair_analysis true, fun _ _ => .inr (.inr rfl)⟩,
    ⟨⟨_, pair_setting false false id⟩, pair_analysis false, by simp [restrict, Inessential, pair]⟩,
    ⟨⟨_, pair_setting true false (fun _ => rfl)⟩, fun _ _ => .inr (.inr rfl),
      by simp [restrict, Inessential, pair]⟩, ?_⟩
  intro m h k v
  exact singleton_objection k (fun w ha hs => (m.property.member_iff w).mpr ⟨ha, hs⟩) v h

end PhilLib.Essence
