import PhilLib.Logic.Frames
import PhilLib.Logic.Comparison

/-!
# Psychological continuity, personal identity, and fission

Stages have dates. A directed edge represents a sufficiently strong, appropriately
caused psychological connection. The nature of that connection is a parameter.
Continuity is a nonempty finite chain of such links. Equality of person labels
is symmetric and transitive even though the psychological relation is directed.
-/

namespace PhilLib.PersonalIdentity

open Comparison
variable {S L : Type}

/-- Every later stage on the chain has a direct link from its predecessor. -/
inductive Continuous (C : Relation S) : Relation S where
  | direct {x y} : C x y → Continuous C x y
  | extend {x y z} : Continuous C x y → C y z → Continuous C x z

/-- Every psychological link goes forward in time. -/
def Forward (date : S → Nat) (C : Relation S) :=
  ∀ x y, C x y → date x < date y

/-- Evaluate a relation on the two components of an ordered pair. -/
def Pairs (R : Relation S) (xy : S × S) := R xy.1 xy.2

/-- Concatenating finite chains establishes transitivity of psychological continuity. -/
theorem continuous_transitive (C : Relation S) : Frame.Transitive (Continuous C) := by
  intro x y z hxy hyz
  induction hyz with
  | direct h => exact .extend hxy h
  | extend _ h ih => exact .extend (ih hxy) h

/-- Direct connectedness always entails continuity. -/
theorem direct_implies_continuous (C : Relation S) :
    Implies (Pairs C) (Pairs (Continuous C)) :=
  fun _ h => .direct h

/-- The chain analysis coincides with direct connectedness exactly when
the direct relation itself is transitive. -/
theorem direct_iff_transitive :
    Equivalent (fun C : Relation S => Equivalent (Pairs C) (Pairs (Continuous C)))
      Frame.Transitive := by
  intro C
  constructor
  · intro h x y z a b
    exact (h (x, z)).mpr (.extend (.direct a) b)
  · intro ht xy
    refine ⟨direct_implies_continuous C xy, ?_⟩
    obtain ⟨x,y⟩ := xy
    change Continuous C x y → C x y
    intro h
    induction h with
    | direct e => exact e
    | extend _ e ih => exact ht _ _ _ ih e

/-- Positive temporal direction propagates from connections to continuity chains. -/
theorem continuous_forward (date : S → Nat) :
    Implies (Forward date) (fun C => Forward date (Continuous C)) := by
  intro C hf x y h
  induction h with
  | direct e => exact hf _ _ e
  | extend _ e ih => exact Nat.lt_trans ih (hf _ _ e)

/-- In a three-stage memory example, the adult remembers the intermediate
stage and the intermediate stage remembers childhood. The adult need not remember childhood. -/
theorem memory_strict :
    Strict (Pairs (fun i j : Nat => j = i + 1))
      (Pairs (Continuous (fun i j : Nat => j = i + 1))) := by
  refine ⟨direct_implies_continuous _, ?_, ⟨(0, 1), rfl⟩⟩
  exact ⟨(0, 2), .extend (.direct (y := 1) rfl) rfl, by simp [Pairs]⟩

/-- Each person has at most one stage at each date. -/
def Single (date : S → Nat) (person : S → L) :=
  ∀ x y, date x = date y → person x = person y → x = y

/-- Each related pair of stages belongs to the same person. -/
def Preserves (R : Relation S) (person : S → L) :=
  ∀ x y, R x y → person x = person y

/-- Direct sufficiency and chain sufficiency impose identical constraints on
identity assignments, even where the two psychological relations differ. -/
theorem preserves_iff (C : Relation S) :
    Equivalent (Preserves (L := L) C) (Preserves (Continuous C)) := by
  intro person
  constructor
  · intro h x y path
    induction path with
    | direct e => exact h _ _ e
    | extend _ e ih => exact ih.trans (h _ _ e)
  · exact fun h x y e => h x y (.direct e)

/-- Two distinct continuers occupy the same later date. -/
def Fission (date : S → Nat) (R : Relation S) :=
  ∃ x y z, date x < date y ∧ date y = date z ∧ y ≠ z ∧ R x y ∧ R x z

/-- A single person at each date cannot survive as both branches of fission. -/
theorem excludes_fission {date : S → Nat} {R : Relation S} {person : S → L}
    (hs : Single date person) (hp : Preserves R person) : ¬ Fission date R := by
  rintro ⟨x, y, z, _, same, diff, hy, hz⟩
  exact diff (hs y z same ((hp x y hy).symm.trans (hp x z hz)))

/-- Local uniqueness compares only other continuers of x at the date of y. -/
def UniqueAt (date : S → Nat) (R : Relation S) (x y : S) :=
  R x y ∧ ∀ z, date y = date z → R x z → y = z

/-- A uniqueness condition at the target date changes a forward relation
exactly when that relation admits fission. -/
theorem uniqueness_iff_no_fission (date : S → Nat) :
    Equivalent (fun R : {r : Relation S // Forward date r} =>
        Equivalent (Pairs R.val) (Pairs (UniqueAt date R.val)))
      (fun R => ¬ Fission date R.val) := by
  intro R
  constructor
  · rintro agree ⟨x, y, z, _, e, hn, hy, hz⟩
    exact hn (((agree (x,y)).mp hy).2 z e hz)
  · intro no xy
    refine ⟨fun hy => ⟨hy, ?_⟩, And.left⟩
    intro z e hz
    exact Classical.byContradiction fun ne =>
      no ⟨xy.1, xy.2, z, R.property _ _ hy, e, ne, hy, hz⟩

/-- Even without a transitivity assumption, the local test blocks same-date splitting. -/
theorem unique_excludes_fission (date : S → Nat) (R : Relation S) :
    ¬ Fission date (UniqueAt date R) := by
  rintro ⟨_, _, z, _, e, ne, hy, hz⟩
  exact ne (hy.2 z e hz.1)

namespace Split

/-- One earlier stage and two simultaneous later stages. -/
abbrev Stage := Option Bool

/-- The initial stage precedes both continuers by one time step. -/
def date : Stage → Nat
  | none => 0
  | some _ => 1

/-- The initial stage connects to both continuers. -/
def fork : Relation Stage := fun x y => x = none ∧ y ≠ none

/-- Both later stages are directly connected to the original. -/
theorem branches : Fission date (Continuous fork) :=
  ⟨none, some true, some false, by decide, rfl, by decide,
    .direct ⟨rfl, by decide⟩, .direct ⟨rfl, by decide⟩⟩

/-- The relation and person labels are free to vary, with dates fixed. -/
structure Case where
  connection : Relation Stage
  forward : Forward date connection
  person : Stage → Stage

/-- One person has at most one stage at any given date. -/
def SingleStage (c : Case) := Single date c.person
/-- Psychological continuity suffices for equality of person labels. -/
def Sufficient (c : Case) := Preserves (Continuous c.connection) c.person
/-- Some stage has distinct continuous successors at one date. -/
def Branches (c : Case) := Fission date (Continuous c.connection)

/-- The fork consists entirely of strictly forward edges. -/
theorem forward : Forward date fork := by
  rintro _ y ⟨rfl, h⟩
  cases y with
  | none => exact (h rfl).elim
  | some _ => exact Nat.zero_lt_one

/-- Single-stage identity, continuity sufficiency, and actual branching are
pairwise satisfiable and jointly impossible. The nonbranching witness includes
a genuine link so the sufficiency condition has an instance. -/
theorem fission_trilemma : Trilemma SingleStage Sufficient Branches := by
  let path : Relation Stage := fun x y => x = none ∧ y = some true
  let tag : Stage → Stage := fun x => if x = some false then some false else none
  have path_forward : Forward date path := by
    rintro _ _ ⟨rfl, rfl⟩
    decide
  refine ⟨⟨⟨path, path_forward, tag⟩, ?_, ?_⟩,
    ⟨⟨fork, forward, id⟩, fun _ _ _ h => h, branches⟩,
    ⟨⟨fork, forward, fun _ => none⟩, fun _ _ _ => rfl, branches⟩,
    fun _ hs hp => excludes_fission hs hp⟩
  · change Single date tag
    intro x y
    cases x with
    | none => cases y <;> simp [date]
    | some b =>
      cases y with
      | none => simp [date]
      | some c => cases b <;> cases c <;> simp [tag]
  · apply (preserves_iff path tag).mp
    rintro _ _ ⟨rfl, rfl⟩
    rfl

end Split

namespace Fusion

open Split

/-- Reverse the fork and its dates. Both earlier stages now lead to the same later stage. -/
def time : Stage → Nat
  | none => 1
  | some _ => 0

/-- Two distinct predecessors have the same single successor. -/
def merge : Relation Stage := fun x y => x ≠ none ∧ y = none

/-- Two simultaneous predecessors with a single successor witness the failure
of forward uniqueness to guarantee a consistent assignment of person labels. -/
theorem no_split_insufficient :
    Separates (fun R : {r : Relation Stage // Forward time r} => ¬ Fission time R.val)
      (fun R => ∃ person : Stage → Stage, Single time person ∧ Preserves R.val person) := by
  have hf : Forward time merge := by
    rintro x _ ⟨hx, rfl⟩
    cases x with
    | none => exact (hx rfl).elim
    | some _ => exact Nat.zero_lt_one
  refine ⟨⟨merge, hf⟩, ?_, ?_⟩
  · rintro ⟨_, _, _, _, _, ne, a, b⟩
    exact ne (a.2.trans b.2.symm)
  · rintro ⟨person, hs, hp⟩
    have ha := hp (some true) none ⟨by decide, rfl⟩
    have hb := hp (some false) none ⟨by decide, rfl⟩
    have e := hs (some true) (some false) rfl (ha.trans hb.symm)
    cases e

end Fusion

namespace DelayedSplit

/-- Four stages in the delayed branching example. -/
inductive Stage where
  | original | middle | left | right
  deriving DecidableEq

open Stage

/-- The two rival continuers share the final date. -/
def date : Stage → Nat
  | original => 0
  | middle => 1
  | left | right => 2

/-- The original connects directly to a later rival as well as the middle stage. -/
def link : Relation Stage := fun x y =>
  (x = original ∧ (y = middle ∨ y = right)) ∨ (x = middle ∧ y = left)

/-- Each link respects the temporal ordering, including the link that skips a date. -/
theorem forward : Forward date link := by
  rintro _ _ (⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl⟩) <;> decide

/-- Continuity with uniqueness among continuers at the endpoint date. -/
abbrev unique := UniqueAt date (Continuous link)

/-- The original is uniquely continuous with the middle stage at date one.
The middle stage is uniquely continuous with the left stage at date two.
The original has two continuers at date two, so local uniqueness fails transitivity. -/
theorem local_failure : unique original middle ∧ unique middle left ∧ ¬ unique original left := by
  have first : Continuous link original middle := .direct (.inl ⟨rfl, .inl rfl⟩)
  have next : Continuous link middle left := .direct (.inr ⟨rfl, rfl⟩)
  refine ⟨⟨first, ?_⟩, ⟨next, ?_⟩, ?_⟩
  · intro z e _
    cases z <;> simp [date] at e ⊢
  · intro z _ path
    cases path with
    | direct h => exact (h.resolve_left (fun e => by cases e.1)).2.symm
    | extend earlier h =>
      have lt := continuous_forward date link forward _ _ earlier
      rcases h with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> simp [date] at lt
  · intro h
    have bad := h.2 right rfl (.direct (.inl ⟨rfl, .inr rfl⟩))
    cases bad

/-- In this case local uniqueness is a satisfiable strengthening of continuity
that rejects a two-link path while accepting both links separately. -/
theorem unique_strict : Strict (Pairs unique) (Pairs (Continuous link)) := by
  obtain ⟨a,b,c⟩ := local_failure
  exact ⟨fun _ h => h.1,
    ⟨(original, left), continuous_transitive link _ _ _ a.1 b.1, c⟩,
    ⟨(original, middle), a⟩⟩

/-- No labeling can reproduce this local criterion even when comparisons are
restricted to earlier and later stages, where symmetry alone cannot refute it. -/
theorem no_identity_representation (person : Stage → L) :
    ¬ ∀ x y, date x < date y → (unique x y ↔ person x = person y) := by
  intro h
  obtain ⟨a,b,c⟩ := local_failure
  exact c ((h original left (by decide)).mpr
    (((h original middle (by decide)).mp a).trans ((h middle left (by decide)).mp b)))

end DelayedSplit
end PhilLib.PersonalIdentity
