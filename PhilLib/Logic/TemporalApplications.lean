import PhilLib.Logic.LinearTime
import PhilLib.Language.RevisionTruth
import PhilLib.Metaphysics.TemporalOntology

/-!
# Two applications of the temporal operators

Physical dates and revision stages have separate index types. The former
application tests an ontology using both directions of tense. The latter
compares recurrence on an infinite sequence with stability of a named sentence.
-/

namespace PhilLib.Tense

open Comparison Inventory TemporalOntology

variable {T D : Type}

/-- The past, present or future relative to a particular date. -/
def Ever (r : Relation T) (p : Intension T) (t : T) :=
  P r p t ∨ p t ∨ F r p t

/-- A temporal quantifier counting exactly the individuals found by the three tenses. -/
def WithinTense (r : Relation T) (m : Model T D) :=
  ∀ t x, m.counts t x ↔ Ever r (fun u => m.occurs u x) t

/-- All three tenses together find every occurrence exactly when every two dates are comparable. -/
theorem ever_iff :
    Equivalent (fun r : Relation T => ∀ p t, Ever r p t ↔ ∃ u, p u)
      (fun r => ∀ t u, Time.Comparable r t u) := by
  intro r
  constructor
  · exact fun h t => (Time.during_total_iff (Time.Comparable r) t).mp fun p =>
      (Time.during_comparable r p t).trans (h p t)
  · exact fun h p t => (Time.during_comparable r p t).symm.trans
      ((Time.during_total_iff (Time.Comparable r) t).mpr (h t) p)

/-- On comparable dates counting the tensed range is equivalent to eternalism. -/
theorem eternal_iff {r : Relation T} (lin : ∀ t u, Time.Comparable r t u) :
    Equivalent (WithinTense (D := D) r) Eternalism := by
  intro m
  have e := (ever_iff r).mpr lin
  exact ⟨fun h t x a => (h t x).mpr ((e _ _).mpr a),
    fun h t x => ⟨fun a => (e _ _).mpr (m.supported t x a),
      fun b => h t x ((e _ _).mp b)⟩⟩

/-- Test the transfer of each quantified tense to a witness counted now. -/
def Exchange (r : Relation T) (m : Model T D) :=
  ∀ t, Equivalent (Tensed r m t) (Witness r m t) ∧
    Equivalent (Tensed (reverse r) m t) (Witness (reverse r) m t)

/-- One individual is located only at u. Exactly dates comparable with u count it. -/
def isolated (r : Relation T) (u : T) : Model T Unit where
  occurs t _ := t = u
  counts t _ := Time.Comparable r t u
  includes _ _ e := .inl e
  supported _ _ _ := ⟨u, rfl⟩

/-- The isolated individual satisfies both local scope tests for any relation. -/
theorem isolated_exchange (r : Relation T) (u : T) : Exchange r (isolated r u) := by
  intro t
  constructor
  · apply (scope_iff _ _ _).mpr
    intro z e x a
    change z = u at a
    exact .inr (.inl (a ▸ e))
  · apply (scope_iff _ _ _).mpr
    intro z e x a
    change z = u at a
    exact .inr (.inr (a ▸ e : r u t))

/-- Comparability is necessary for the scope tests to force eternalism
uniformly, even when the outer inventory has only one possible individual. -/
theorem exchange_iff :
    Equivalent (fun r : Relation T => Implies (Exchange (D := Unit) r) Eternalism)
      (fun r => ∀ t u, Time.Comparable r t u) := by
  intro r
  exact ⟨fun h t u => h _ (isolated_exchange r u) t () ⟨u, rfl⟩,
    fun h m e => (both_iff h m).mpr e⟩

/-- Even two locally linear directions together can miss a disconnected component. -/
theorem local_strict :
    Strict (fun r : Relation Bool => ∀ t u, Time.Comparable r t u)
      (fun r => LinF r ∧ LinF (reverse r)) := by
  constructor
  · intro r h
    refine ⟨(lin_iff _).mpr fun _ u z _ _ => h u z, (lin_iff _).mpr ?_⟩
    intro _ u z _ _
    exact (h u z).imp_right Or.symm
  · refine ⟨fun _ _ => False, ⟨(lin_iff _).mpr (fun _ _ _ e => False.elim e),
      (lin_iff _).mpr (fun _ _ _ e => False.elim e)⟩, ?_⟩
    exact fun h => (h false true).elim Bool.false_ne_true (fun a => a.elim id id)
  · exact ⟨fun _ _ => True, fun _ _ => .inr (.inl trivial)⟩

end PhilLib.Tense

namespace PhilLib.LTL

open Comparison Language.FixedPointTruth Language.RevisionTruth

variable {A N : Type}

/-- Eventual permanent truth is exactly the absence of recurring falsity. -/
theorem limit_dual :
    Equivalent (Stabilizes infinite) (fun p => ¬ Recurs infinite (fun i => ¬ p i)) := by
  intro p
  constructor
  · rintro ⟨k, _, _, a⟩ h
    obtain ⟨n, e, _, b⟩ := h k (Nat.zero_le _) trivial
    exact b (a n e trivial)
  · intro h
    apply Classical.byContradiction
    intro n
    apply h
    intro k e ok
    apply Classical.byContradiction
    intro b
    exact n ⟨k, e, ok, fun i f l => Classical.byContradiction fun a => b ⟨i, f, l, a⟩⟩

/-- Observe one sentence in a classical revision run. -/
def stream (s : Scheme A N) (h : N → Prop) (i : N) : Intension Nat :=
  fun k => run s h k i

/-- Stability permits either polarity as the final verdict. -/
theorem stable_iff (s : Scheme A N) (h : N → Prop) :
    Equivalent (Stable s h) (fun i => Stabilizes infinite (stream s h i) ∨
      Stabilizes infinite (fun k => ¬ stream s h i k)) := by
  intro i
  constructor
  · rintro ⟨k, p, a⟩
    rcases Classical.em p with b | b
    · exact .inl ⟨k, Nat.zero_le _, trivial, fun n e _ => (a n e).mpr b⟩
    · exact .inr ⟨k, Nat.zero_le _, trivial, fun n e _ u => b ((a n e).mp u)⟩
  · rintro (⟨k, _, _, a⟩ | ⟨k, _, _, a⟩)
    · exact ⟨k, True, fun n e => ⟨fun _ => trivial, fun _ => a n e trivial⟩⟩
    · exact ⟨k, False, fun n e => ⟨a n e trivial, False.elim⟩⟩

/-- A run fails to settle precisely when both verdicts recur arbitrarily late. -/
theorem oscillation_iff (s : Scheme A N) (h : N → Prop) :
    Equivalent (fun i => ¬ Stable s h i)
      (fun i => Recurs infinite (stream s h i) ∧ Recurs infinite (fun k => ¬ stream s h i k)) := by
  intro i
  have eq : (fun k => ¬ ¬ stream s h i k) = stream s h i :=
    funext fun _ => propext Classical.not_not
  simp only [stable_iff s h i, limit_dual _, eq]
  exact ⟨fun n => ⟨Classical.byContradiction fun b => n (.inr b),
    Classical.byContradiction fun b => n (.inl b)⟩,
    fun a b => b.elim (fun f => f a.2) (fun f => f a.1)⟩

/-- Every initial hypothesis gives both recurring truth and recurring falsity to a liar. -/
theorem liar_recurs (s : Scheme A N) {i : N} (e : s.text i = .neg (says i)) (h : N → Prop) :
    Recurs infinite (stream s h i) ∧ Recurs infinite (fun k => ¬ stream s h i k) :=
  (oscillation_iff s h i).mp (unstable s e h)

end PhilLib.LTL
