import PhilLib.Language.Transmission

/-!
# Gödel, Schmidt and the discovery of incompleteness

In the fiction in Kripke's *Naming and Necessity*, Lecture II, pp. 83–84,
Schmidt does the work. Gödel obtains the manuscript and receives the credit.
We vary the discoverer and public credit separately. The speaker associates
a single description with the name. The earlier speakers need no such belief.

Both readings accept the initial dubbing and the teacher's borrowing. The
historical reading also accepts the learner's borrowing as successful. This
last step is a hypothesis. Kripke qualifies his picture on pp. 96–97. The
alternative of fixing a name afresh by description occurs on p. 91.
-/

namespace PhilLib.Language.GodelSchmidt

open Comparison Transmission

/-- The two people in the fictional dispute over authorship. -/
inductive Person where
  | godel
  | schmidt
  deriving DecidableEq

/-- Three occasions of using the name, ordered from the initial naming to the learner. -/
inductive Use where
  | baptism
  | teacher
  | learner
  deriving DecidableEq

/-- Discovery and public credit for the same result. Either predicate may have
no instances or multiple instances. Neither predicate determines the name history. -/
structure Report where
  discovered : Person → Prop
  credited : Person → Prop

/-- Kripke's imagined misattribution, with Schmidt as the sole discoverer. -/
def fiction : Report := ⟨(· = .schmidt), (· = .godel)⟩

/-- Both readings keep the first borrowing. The flag admits the last link
only when the learner's use counts as a successful borrowing. -/
def relay (lastLink : Bool) : History Use Person where
  dub x d := x = .baptism ∧ d = .godel
  borrows x y := (x = .baptism ∧ y = .teacher) ∨
    (lastLink = true ∧ x = .teacher ∧ y = .learner)

/-- The first two uses keep their source. The learner's referent is the sole
satisfier of the associated description, if one exists. -/
def ByDescription (F : Person → Prop) (r : Use → Person) :=
  Local (relay false) r ∧ The F (fun d => r .learner = d)

/-- A candidate interpretation with a specified referent at the disputed use. -/
def reading (d : Person) : Use → Person
  | .baptism | .teacher => .godel
  | .learner => d

/-- Every candidate interpretation respects the shared part of the name history. -/
theorem common_history (d : Person) : Local (relay false) (reading d) := by
  refine ⟨?_, ?_⟩
  · rintro _ _ ⟨rfl, rfl⟩
    rfl
  · rintro _ _ (⟨rfl, rfl⟩ | ⟨bad, _⟩)
    · rfl
    · cases bad

/-- With both borrowings admitted, the learner has a two-link chain to Gödel. -/
theorem learner_origin : Origin (relay true) .learner .godel :=
  .pass (.pass (.start (x := .baptism) ⟨rfl, rfl⟩)
    (y := .teacher) (.inl ⟨rfl, rfl⟩)) (.inr ⟨rfl, rfl, rfl⟩)

/-- The complete relay permits exactly one assignment, regardless of attribution. -/
theorem relay_iff (r : Use → Person) : Local (relay true) r ↔ r = reading .godel := by
  have ok : Local (relay true) (reading .godel) := by
    refine ⟨(common_history .godel).1, ?_⟩
    rintro _ _ (⟨rfl, rfl⟩ | ⟨_, rfl, rfl⟩) <;> rfl
  have roots : Rooted (relay true) := by
    intro x
    refine ⟨.godel, ?_⟩
    cases x with
    | baptism => exact .start ⟨rfl, rfl⟩
    | teacher => exact .pass (.start (x := .baptism) ⟨rfl, rfl⟩) (.inl ⟨rfl, rfl⟩)
    | learner => exact learner_origin
  exact ⟨fun h => assignment_unique _ roots h ok, fun e => e.symm ▸ ok⟩

/-- A unique satisfier determines the entire descriptive assignment because
the earlier uses are fixed independently. -/
theorem description_iff {F : Person → Prop} {d : Person}
    (holds : F d) (only : ∀ y, F y → y = d) (r : Use → Person) :
    ByDescription F r ↔ r = reading d := by
  unfold ByDescription
  rw [the_iff holds only]
  constructor
  · rintro ⟨localUse, learner⟩
    have initial := localUse.1 .baptism .godel ⟨rfl, rfl⟩
    funext x
    cases x with
    | baptism => exact initial
    | teacher => exact (localUse.2 .baptism .teacher (.inl ⟨rfl, rfl⟩)).trans initial
    | learner => exact learner
  · rintro rfl
    exact ⟨common_history d, rfl⟩

/-- The two assignment tests agree exactly when the description uniquely
identifies the person at the source of the relay. -/
theorem agreement_iff (F : Person → Prop) :
    Equivalent (Local (relay true)) (ByDescription F) ↔
      F .godel ∧ ∀ d, F d → d = .godel := by
  constructor
  · intro same
    obtain ⟨_, d, hd, unique, eq⟩ := (same _).mp ((relay_iff (reading .godel)).mpr rfl)
    change Person.godel = d at eq
    subst d
    exact ⟨hd, unique⟩
  · rintro ⟨hd, unique⟩ r
    exact (relay_iff r).trans (description_iff hd unique r).symm

/-- A disagreement with two realizable readings requires a unique satisfier
other than Gödel. Absent or ambiguous descriptions fail the realizability test. -/
theorem conflict_iff (F : Person → Prop) :
    Conflict (Local (relay true)) (ByDescription F) ↔ Unique F ∧ ¬ F .godel := by
  constructor
  · intro conflict
    obtain ⟨r, _, d, hd, unique, _⟩ := conflict.right
    refine ⟨⟨d, hd, unique⟩, fun g => ?_⟩
    have same := (agreement_iff F).mpr ⟨g, fun y hy => (unique y hy).trans (unique _ g).symm⟩
    obtain ⟨a, ha⟩ := conflict.left
    exact conflict.incompatible ⟨a, ha, (same a).mp ha⟩
  · rintro ⟨⟨d, hd, only⟩, miss⟩
    refine ⟨⟨_, (relay_iff _).mpr rfl⟩, ⟨_, (description_iff hd only _).mpr rfl⟩, ?_⟩
    rintro ⟨r, historic, _, e, he, _, eq⟩
    have inherited := propagation _ _ historic _ _ learner_origin
    exact miss ((eq.symm.trans inherited) ▸ he)

/-- In the fictional case the discovery rule and the successful relay have
separate assignments but cannot assign the learner the same referent. -/
theorem discovery_conflict :
    Conflict (Local (relay true)) (ByDescription fiction.discovered) :=
  (conflict_iff _).mpr ⟨⟨.schmidt, rfl, fun _ e => e⟩,
    (by decide : Person.godel ≠ .schmidt)⟩

/-- The claim that Gödel discovered the result is false under the inherited
reading and true under the discovery rule. The underlying report is fixed. -/
theorem opposite_verdicts {r s : Use → Person} (historical : Local (relay true) r)
    (description : ByDescription fiction.discovered s) :
    r .learner = .godel ∧ s .learner = .schmidt ∧
    ¬ fiction.discovered (r .learner) ∧ fiction.discovered (s .learner) := by
  have g := propagation _ _ historical _ _ learner_origin
  obtain ⟨_, d, hd, _, eq⟩ := description
  have schmidt : s .learner = .schmidt := eq.trans hd
  exact ⟨g, schmidt, fun h => (by decide : Person.godel ≠ .schmidt) (g.symm.trans h), schmidt⟩

/-- Using public credit in the original fiction restores agreement. If the
public learns the truth while the borrowing stays fixed, the conflict returns. -/
theorem public_credit :
    Equivalent (Local (relay true)) (ByDescription fiction.credited) ∧
    Conflict (Local (relay true)) (ByDescription
      ({ fiction with credited := fiction.discovered } : Report).credited) :=
  ⟨(agreement_iff _).mpr ⟨rfl, fun _ e => e⟩, discovery_conflict⟩

/-- A deliberate new naming uses the unique satisfier to fix the learner's
reference. The teacher's borrowing remains in place and the last link is absent. -/
def freshNaming (F : Person → Prop) : History Use Person where
  dub x d := (relay false).dub x d ∨ (x = .learner ∧ The F (fun y => d = y))
  borrows := (relay false).borrows

/-- A rooted history with a fresh descriptive naming implements exactly the
descriptive rule. Requiring an origin excludes an empty or ambiguous dubbing. -/
theorem fresh_naming_iff (F : Person → Prop) (r : Use → Person) :
    (Rooted (freshNaming F) ∧ Local (freshNaming F) r) ↔ ByDescription F r := by
  constructor
  · rintro ⟨rooted, localUse⟩
    refine ⟨⟨fun x d h => localUse.1 x d (.inl h), localUse.2⟩, ?_⟩
    obtain ⟨d, origin⟩ := rooted .learner
    rw [propagation _ _ localUse _ _ origin]
    cases origin with
    | start h =>
      rcases h with ⟨bad, _⟩ | ⟨_, picked⟩
      · cases bad
      · exact picked
    | pass _ h =>
      rcases h with ⟨_, bad⟩ | ⟨bad, _⟩ <;> cases bad
  · rintro ⟨prior, picked⟩
    have initial : Origin (freshNaming F) .baptism .godel := .start (.inl ⟨rfl, rfl⟩)
    refine ⟨?_, ?_, prior.2⟩
    · intro x
      cases x with
      | baptism => exact ⟨_, initial⟩
      | teacher => exact ⟨_, .pass initial (.inl ⟨rfl, rfl⟩)⟩
      | learner => exact ⟨_, .start (.inr ⟨rfl, picked⟩)⟩
    · rintro x d (orig | ⟨rfl, alt⟩)
      · exact prior.1 x d orig
      · obtain ⟨y, hy, unique, eq⟩ := picked
        exact eq.trans ((the_iff hy unique).mp alt).symm

/-- When nobody discovers the result the description supplies no assignment.
The name still has a reading along the original transmission chain. -/
theorem no_discoverer :
    (∃ r, Local (relay true) r) ∧ ¬ ∃ r, ByDescription (fun _ => False) r :=
  ⟨⟨_, (relay_iff _).mpr rfl⟩, fun ⟨_, _, _, bad, _⟩ => bad⟩

end PhilLib.Language.GodelSchmidt
