import PhilLib.Logic.Frames
import PhilLib.Logic.Comparison

/-!
# Future contingents at a branching moment

Fix a present moment. T contains just its strict future nodes. Histories through
the present are indexed by H, each standing for a maximal chain of these nodes.
An event is a predicate of nodes. Historical necessity quantifies over the
represented histories through this moment, without metaphysical modalities.
-/

namespace PhilLib.Time

open Comparison

variable {T H : Type}

/-- Two nodes can lie along one line of time. -/
def Comparable (r : Relation T) (x y : T) := x = y ∨ r x y ∨ r y x

/-- A rooted future cone with a covering family of maximal chains.
The present itself is omitted. Histories may share a label-independent extension. -/
structure Cone (T H : Type) where
  before : Relation T
  irreflexive : ∀ t, ¬ before t t
  transitive : Frame.Transitive before
  pastLinear : ∀ x y t, before x t → before y t → Comparable before x y
  onPath : H → T → Prop
  inhabited : Nonempty H
  cover : ∀ t, ∃ h, onPath h t
  chain : ∀ h x y, onPath h x → onPath h y → Comparable before x y
  maximal : ∀ h x, (∀ y, onPath h y → Comparable before x y) → onPath h x

variable (c : Cone T H)

/-- Ockhamist eventuality for an event along the supplied history. -/
def Along (p : Intension T) (h : H) := ∃ t, c.onPath h t ∧ p t

/-- Some admissible history contains an occurrence. -/
def Possible (p : Intension T) := ∃ h, Along c p h

/-- Every history contains an occurrence, as in the Peircean future operator for events. -/
def Inevitable (p : Intension T) := ∀ h, Along c p h

/-- One and the same future node witnesses the event on every history. -/
def Shared (p : Intension T) := ∃ t, (∀ h, c.onPath h t) ∧ p t

/-- Historical necessity of Fp or historical necessity of its negation. -/
def Settled (p : Intension T) := Inevitable c p ∨ ∀ h, ¬ Along c p h

def Linear := ∀ x y, Comparable c.before x y
def Determinate := ∀ p, Settled c p
def ExcludedMiddle := ∀ p h, Along c p h ∨ ¬ Along c p h

/-- The Peircean schema Fp or F(¬p). Both occurrences of F quantify over histories. -/
def FutureExcludedMiddle := ∀ p, Inevitable c p ∨ Inevitable c (fun t => ¬ p t)

/-- With all node predicates available, Peircean future excluded middle requires that every
pair of histories share a strict future node. The common node may depend on the pair. -/
theorem future_em_equivalent_intersection :
    Equivalent (FutureExcludedMiddle (T := T) (H := H))
      (fun m => ∀ h k, ∃ t, m.onPath h t ∧ m.onPath k t) := by
  intro m
  constructor
  · intro em h k
    rcases em (m.onPath k) with yes | no
    · exact yes h
    · obtain ⟨_, ht, hn⟩ := no k
      exact False.elim (hn ht)
  · intro overlap p
    rcases Classical.em (Inevitable m p) with yes | no
    · exact .inl yes
    · obtain ⟨k, hk⟩ := Classical.not_forall.mp no
      right
      intro h
      obtain ⟨t, ht, kt⟩ := overlap h k
      exact ⟨t, ht, fun hp => hk ⟨t, kt, hp⟩⟩

/-- The event occurs on some history exactly when it holds somewhere in the cone. -/
theorem possible_iff (p : Intension T) : Possible c p ↔ ∃ t, p t := by
  constructor
  · rintro ⟨_, t, _, ht⟩
    exact ⟨t, ht⟩
  · rintro ⟨t, ht⟩
    obtain ⟨h, hh⟩ := c.cover t
    exact ⟨h, t, hh, ht⟩

/-- A common witness suffices for occurrence on each history. -/
theorem shared_implies_inevitable : Implies (Shared c) (Inevitable c) :=
  fun _ ⟨t, all, hp⟩ h => ⟨t, all h, hp⟩

/-- A nonempty history index prevents vacuous inevitability from implying spurious possibility. -/
theorem inevitable_implies_possible : Implies (Inevitable c) (Possible c) := by
  obtain ⟨h⟩ := c.inhabited
  exact fun _ hp => ⟨h, hp h⟩

/-- An unsettled future assertion has two histories giving opposite answers. -/
theorem unsettled_iff (p : Intension T) :
    ¬ Settled c p ↔ ∃ h k, Along c p h ∧ ¬ Along c p k := by
  constructor
  · intro hn
    obtain ⟨k, hk⟩ := Classical.not_forall.mp
      (show ¬ ∀ k, Along c p k from fun all => hn (.inl all))
    have hp : Possible c p := Classical.byContradiction fun no =>
      hn (.inr fun h hh => no ⟨h, hh⟩)
    obtain ⟨h, hh⟩ := hp
    exact ⟨h, k, hh, hk⟩
  · rintro ⟨h, k, hh, hk⟩ (all | none)
    · exact hk (all k)
    · exact none h hh

/-- Every history validates excluded middle for each event, even on a branching cone. -/
theorem history_excluded_middle : ExcludedMiddle c :=
  fun p h => Classical.em (Along c p h)

/-- All future assertions are settled exactly when a possible occurrence is already inevitable. -/
theorem determinacy_equivalent_collapse :
    Equivalent (Determinate (T := T) (H := H))
      (fun m => Implies (Possible m) (Inevitable m)) := by
  intro m
  constructor
  · rintro det p ⟨h, hp⟩
    exact (det p).resolve_right fun none => none h hp
  · intro collapse p
    rcases Classical.em (Possible m p) with yes | no
    · exact .inl (collapse p yes)
    · exact .inr fun h hp => no ⟨h, hp⟩

/-- Agreement between every local future judgment and inevitability characterizes determinacy. -/
theorem determinacy_equivalent_agreement :
    Equivalent (Determinate (T := T) (H := H))
      (fun m => ∀ h, Equivalent (fun p => Along m p h) (Inevitable m)) := by
  intro m
  rw [determinacy_equivalent_collapse m]
  constructor
  · exact fun collapse h p => ⟨fun hp => collapse p ⟨h, hp⟩, fun hp => hp h⟩
  · exact fun agree p ⟨h, hp⟩ => (agree h p).mp hp

/-- A maximal chain in a linear cone includes every node. -/
theorem all_nodes_of_linear (hl : Linear c) (h : H) (t : T) : c.onPath h t :=
  c.maximal h t (fun y _ => hl t y)

/-- Singleton event predicates detect branching. Maximality supplies the converse. -/
theorem linear_equivalent_determinate :
    Equivalent (Linear (T := T) (H := H)) Determinate := by
  intro m
  rw [determinacy_equivalent_collapse m]
  constructor
  · rintro hl p ⟨_, t, _, hp⟩ h
    exact ⟨t, all_nodes_of_linear m hl h t, hp⟩
  · intro collapse x y
    obtain ⟨h, hx⟩ := m.cover x
    have possible := (possible_iff m (fun t => t = y)).mpr ⟨y, rfl⟩
    obtain ⟨t, ht, rfl⟩ := collapse _ possible h
    exact m.chain h x t hx ht

/-- In a linear cone every possible event has a common witness across histories. -/
theorem linear_equivalent_shared :
    Equivalent (Linear (T := T) (H := H))
      (fun m => Equivalent (Possible m) (Shared m)) := by
  intro m
  constructor
  · intro hl p
    constructor
    · rintro ⟨_, t, _, hp⟩
      exact ⟨t, fun h => all_nodes_of_linear m hl h t, hp⟩
    · exact fun hp => inevitable_implies_possible m p (shared_implies_inevitable m p hp)
  · intro he
    apply (linear_equivalent_determinate m).mpr
    apply (determinacy_equivalent_collapse m).mpr
    exact fun p hp => shared_implies_inevitable m p ((he p).mp hp)

namespace Examples

/-- Two mutually incomparable future leaves, one per history. -/
def fork : Cone Bool Bool where
  before := fun _ _ => False
  irreflexive := fun _ h => h
  transitive := fun _ _ _ h _ => h
  pastLinear := fun _ _ _ h _ => h.elim
  onPath := fun h t => t = h
  inhabited := ⟨false⟩
  cover := fun t => ⟨t, rfl⟩
  chain := fun _ _ _ hx hy => .inl (hx.trans hy.symm)
  maximal := by
    intro h x all
    exact (all h rfl).resolve_right fun e => e.elim id id

/-- Both labels designate the same maximal chain, with false preceding true. -/
def line : Cone Bool Bool where
  before := fun x y => x = false ∧ y = true
  irreflexive := by rintro _ ⟨rfl, h⟩; cases h
  transitive := fun _ _ _ h k => ⟨h.1, k.2⟩
  pastLinear := fun _ _ _ h k => .inl (h.1.trans k.1.symm)
  onPath := fun _ _ => True
  inhabited := ⟨false⟩
  cover := fun _ => ⟨false, trivial⟩
  chain := by
    intro _ x y _ _
    cases x <;> cases y <;> simp [Comparable]
  maximal := fun _ _ _ => trivial

/-- Both histories visit the same next node before diverging. -/
def delayed : Cone (Option Bool) Bool where
  before x y := x = none ∧ y ≠ none
  irreflexive := fun _ e => e.2 e.1
  transitive := fun _ _ _ h k => ⟨h.1, k.2⟩
  pastLinear := fun _ _ _ h k => .inl (h.1.trans k.1.symm)
  onPath h t := t = none ∨ t = some h
  inhabited := ⟨false⟩
  cover := by
    rintro (_ | t)
    · exact ⟨false, .inl rfl⟩
    · exact ⟨t, .inr rfl⟩
  chain := by
    rintro h x y (rfl | rfl) (rfl | rfl) <;> simp [Comparable]
  maximal := by
    intro h x all
    cases x with
    | none => exact .inl rfl
    | some x =>
      have e := all (some h) (.inr rfl)
      simpa [Comparable] using e

/-- A shared future stem validates Peircean future excluded middle while later events remain open. -/
theorem delayed_open : Separates (FutureExcludedMiddle (T := Option Bool) (H := Bool))
    Determinate := by
  refine ⟨delayed, (future_em_equivalent_intersection delayed).mpr
    (fun _ _ => ⟨none, .inl rfl, .inl rfl⟩), ?_⟩
  intro det
  have bad := (linear_equivalent_determinate delayed).mpr det (some false) (some true)
  simp [Comparable, delayed] at bad

/-- A predicate is settled at the fork exactly when it fails to distinguish the two leaves. -/
theorem fork_settled_equivalent_uniform :
    Equivalent (Settled fork) (fun p => p false ↔ p true) := by
  have leaf (p : Intension Bool) (h : Bool) : Along fork p h ↔ p h := by
    constructor
    · rintro ⟨t, ht, hp⟩
      exact (show t = h from ht) ▸ hp
    · exact fun hp => ⟨h, rfl, hp⟩
  intro p
  constructor
  · rintro (yes | no)
    · exact ⟨fun _ => (leaf p true).mp (yes true), fun _ => (leaf p false).mp (yes false)⟩
    · exact ⟨fun hp => (no false ((leaf p false).mpr hp)).elim,
        fun hp => (no true ((leaf p true).mpr hp)).elim⟩
  · intro e
    rcases Classical.em (p false) with hp | hn
    · left
      intro h
      exact (leaf p h).mpr (by cases h; exact hp; exact e.mp hp)
    · right
      intro h hh
      have ph := (leaf p h).mp hh
      exact hn (by cases h; exact ph; exact e.mpr ph)

/-- Occurrence on one branch settles neither occurrence nor nonoccurrence. -/
theorem fork_unsettled : ¬ Settled fork (fun t => t = true) := by
  apply (unsettled_iff _ _).mpr
  refine ⟨true, false, ⟨true, rfl, rfl⟩, ?_⟩
  rintro ⟨t, ht, rfl⟩
  exact Bool.false_ne_true (Eq.symm ht)

/-- The fork refutes Peircean future excluded middle despite classical logic at each history. -/
theorem fork_refutes_future_em : ¬ FutureExcludedMiddle fork := by
  intro em
  obtain ⟨t, hf, ht⟩ := (future_em_equivalent_intersection fork).mp em false true
  exact Bool.false_ne_true ((show t = false from hf).symm.trans ht)

/-- Excluded middle on each history is strictly weaker than determinacy across histories. -/
theorem determinacy_strict_excludedMiddle :
    Strict (Determinate (T := Bool) (H := Bool)) ExcludedMiddle := by
  refine ⟨fun m _ => history_excluded_middle m,
    ⟨fork, history_excluded_middle fork, fun det => fork_unsettled (det _)⟩, ⟨line, ?_⟩⟩
  exact (linear_equivalent_determinate line).mp (fun x y =>
    line.chain false x y trivial trivial)

/-- On the fork, a possible event may fail to occur on another history. -/
theorem inevitable_strict_possible : Strict (Inevitable fork) (Possible fork) := by
  refine ⟨inevitable_implies_possible fork,
    ⟨fun t => t = true, ⟨true, true, rfl, rfl⟩, fun h => fork_unsettled (.inl h)⟩,
    ⟨fun _ => True, fun h => ⟨h, rfl, trivial⟩⟩⟩

/-- Every history can contain an occurrence while no single node is common to all.
The linear cone supplies a positive witness for the stronger condition. -/
theorem shared_strict_inevitable :
    Strict (fun z : Cone Bool Bool × Intension Bool => Shared z.1 z.2)
      (fun z => Inevitable z.1 z.2) := by
  refine ⟨fun z => shared_implies_inevitable z.1 z.2,
    ⟨(fork, fun _ => True), fun h => ⟨h, rfl, trivial⟩, ?_⟩,
    ⟨(line, fun _ => True), false, fun _ => trivial, trivial⟩⟩
  rintro ⟨t, all, _⟩
  have bad : false = true := (show t = false from all false).symm.trans (all true)
  cases bad

end Examples
end PhilLib.Time
