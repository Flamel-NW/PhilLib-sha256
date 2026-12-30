import PhilLib.Metaphysics.TemporalOntology

/-! # Persistence, fresh occupants and limit stages

Read an index as a stage along one history. The range represents the things
that exist at that stage. The tests separate Loss's GB1 and GB2 and compare
their conjunction with strict inclusion between any two successive or
non-successive comparable stages.
-/

namespace PhilLib.TemporalOntology
open Comparison Quantified Inventory

variable {T D : Type}

/-- GB1. At each stage some entity has never existed before. -/
def Fresh (r : Relation T) (m : Model T D) :=
  ∀ t, ∃ x, m.counts t x ∧ ∀ u, r u t → ¬ m.counts u x

/-- Pairwise proper inclusion plus nonemptiness, including at the first stage. -/
def ProperGrowth (r : Relation T) (m : Model T D) :=
  Increasing r m.counts ∧ (∀ t, ∃ x, m.counts t x) ∧
    ∀ u t, r u t → ∃ x, m.counts t x ∧ ¬ m.counts u x

/-- GB1 and persistence (GB2) give proper inclusion for each earlier stage. -/
theorem proper_of_fresh (r : Relation T) :
    Implies (fun m : Model T D => Increasing r m.counts ∧ Fresh r m)
      (ProperGrowth r) := by
  intro m h
  refine ⟨h.1,fun t => ?_,fun u t e => ?_⟩
  · obtain ⟨x,a,_⟩ := h.2 t
    exact ⟨x,a⟩
  · obtain ⟨x,a,b⟩ := h.2 t
    exact ⟨x,a,b u e⟩

/-- The reverse holds when every noninitial stage has a greatest predecessor. -/
theorem predecessor_iff (r : Relation T)
    (step : ∀ t, (∀ u, ¬ r u t) ∨ ∃ v, r v t ∧ ∀ u, r u t → u = v ∨ r u v) :
    Equivalent (fun m : Model T D => Increasing r m.counts ∧ Fresh r m)
      (ProperGrowth r) := by
  refine fun m => ⟨proper_of_fresh r m,fun h => ⟨h.1,fun t => ?_⟩⟩
  rcases step t with first | ⟨v,e,greatest⟩
  · obtain ⟨x,a⟩ := h.2.1 t
    exact ⟨x,a,fun u p => (first u p).elim⟩
  · obtain ⟨x,a,b⟩ := h.2.2 v t e
    refine ⟨x,a,fun u p k => b ?_⟩
    rcases greatest u p with eq | lt
    · exact eq ▸ k
    · exact h.1 u v lt x k

/-- Every natural stage precedes the limit, represented by none. -/
def beforeLimit : Relation (Option Nat)
  | some i, some j => i < j
  | some _, none => True
  | none, _ => False

/-- At finite stage n the occupants are 0 through n. All exist at the limit. -/
def atLimit : Model (Option Nat) Nat :=
  localOnly fun t x => match t with
    | some n => x ≤ n
    | none => True

/-- Each pair of stages is strictly nested but the limit adds nothing to
the union of all previous stages. -/
theorem limit_separates :
    Separates (ProperGrowth (D := Nat) beforeLimit) (Fresh beforeLimit) := by
  refine ⟨atLimit,⟨?_,?_,?_⟩,?_⟩
  · rintro (_ | i) (_ | j) e x a
    · exact False.elim e
    · exact False.elim e
    · trivial
    · exact Nat.le_trans a (Nat.le_of_lt e)
  · rintro (_ | i)
    · exact ⟨0,trivial⟩
    · exact ⟨i,Nat.le_refl _⟩
  · rintro (_ | i) (_ | j) e
    · exact False.elim e
    · exact False.elim e
    · exact ⟨i+1,trivial,Nat.not_succ_le_self i⟩
    · exact ⟨j,Nat.le_refl _,Nat.not_le_of_lt e⟩
  · intro h
    obtain ⟨x,_,n⟩ := h none
    exact n (some x) trivial (Nat.le_refl x)

/-- Accumulating all past occupants is consistent with an unchanged stock.
Requiring a new entity at each stage strictly strengthens accumulation. -/
theorem fresh_strict :
    Strict (fun m : Model Bool Bool => Growing earlier m ∧ Fresh earlier m)
      (Growing earlier) := by
  refine ⟨fun _ h => h.1,⟨accumulate earlier (fun _ _ => True),fun _ _ => Iff.rfl,?_⟩,
    accumulate earlier Eq,fun _ _ => Iff.rfl,?_⟩
  · intro h
    obtain ⟨x,_,n⟩ := h.2 true
    exact n false ⟨rfl,rfl⟩ (.inl trivial)
  · rintro (_ | _)
    · exact ⟨false,.inl rfl,fun _ e => (Bool.false_ne_true e.2).elim⟩
    · refine ⟨true,.inl rfl,?_⟩
      rintro _ ⟨rfl,_⟩ (e | ⟨_,e,_⟩)
      · exact Bool.false_ne_true e
      · exact Bool.false_ne_true e.2

/-- An unchanging global range is incompatible with novelty on two dates.
No assumption about a different local occupant at each date is needed. -/
theorem fresh_conflict : Conflict (Fresh (D := Bool) earlier) Eternalism := by
  obtain ⟨m,_,f⟩ := fresh_strict.witness
  refine ⟨⟨m,f⟩,⟨total Eq,fun _ _ h => h⟩,?_⟩
  rintro ⟨a,g,h⟩
  obtain ⟨x,e,n⟩ := g true
  exact n false ⟨rfl,rfl⟩ (h false x (a.supported true x e))

end PhilLib.TemporalOntology
