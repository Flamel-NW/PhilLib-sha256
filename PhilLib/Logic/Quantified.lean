import PhilLib.Logic.Frames
import PhilLib.Logic.Comparison

/-!
# Quantification and modal scope

An outer domain supplies transworld identities. Local quantifiers range only over
existing objects. Predicates remain defined on the outer domain, including when
an object is absent. Both Barcan schemata quantify over all such predicates.
-/

namespace PhilLib.Quantified

open Comparison

universe u v
variable {W : Type u} {D : Type v}

/-- Select the locally quantified individuals from a fixed outer domain at each world. -/
abbrev Domain (W : Type u) (D : Type v) := W → D → Prop

/-- All individuals in the local domain satisfy the predicate. -/
def All (E : Domain W D) (P : W → D → Prop) : Intension W :=
  fun w => ∀ x, E w x → P w x

/-- Universal necessity for current individuals entails necessity of local universal truth. -/
def Barcan (R : Relation W) (E : Domain W D) :=
  ∀ P : W → D → Prop,
    Entails (All E (fun w x => Box R (fun v => P v x) w)) (Box R (All E P))

/-- Necessary local universal truth entails necessity for every current individual. -/
def ConverseBarcan (R : Relation W) (E : Domain W D) :=
  ∀ P : W → D → Prop,
    Entails (Box R (All E P)) (All E (fun w x => Box R (fun v => P v x) w))

/-- Accessible worlds introduce no additional individuals. -/
def Decreasing (R : Relation W) (E : Domain W D) :=
  ∀ w v, R w v → ∀ x, E v x → E w x

/-- Each current individual persists at every accessible world. -/
def Increasing (R : Relation W) (E : Domain W D) :=
  ∀ w v, R w v → ∀ x, E w x → E v x

/-- The local domains agree across each accessibility edge. -/
def ConstantAlong (R : Relation W) (E : Domain W D) :=
  ∀ w v, R w v → E w = E v

/-- Moving the universal inside necessity is valid exactly when accessible domains never grow. -/
theorem barcan_iff (R : Relation W) :
    Equivalent (Barcan (D := D) R) (Decreasing R) := by
  intro E
  constructor
  · intro h w v hv x hx
    exact h (fun _ => E w) w (fun _ he _ _ => he) v hv x hx
  · exact fun h _ w hall v hv x hx => hall x (h w v hv x hx) v hv

/-- Moving the universal outside necessity is valid exactly when existing objects persist. -/
theorem converse_iff (R : Relation W) :
    Equivalent (ConverseBarcan (D := D) R) (Increasing R) := by
  intro E
  constructor
  · intro h w v hv x hx
    exact h E w (fun _ _ _ he => he) x hx v hv
  · exact fun h _ w hb x hx v hv => hb v hv x (h w v hv x hx)

/-- The joint schemata force constancy along edges, allowing disconnected components to differ. -/
theorem both_iff (R : Relation W) :
    Equivalent (fun E : Domain W D => Barcan R E ∧ ConverseBarcan R E) (ConstantAlong R) := by
  intro E
  change (Barcan R E ∧ ConverseBarcan R E) ↔ ConstantAlong R E
  rw [barcan_iff R E, converse_iff R E]
  constructor
  · rintro ⟨hd, hi⟩ w v hv
    funext x
    exact propext ⟨hi w v hv x, hd w v hv x⟩
  · intro h
    exact ⟨fun w v hv x => (congrFun (h w v hv) x).mpr,
      fun w v hv x => (congrFun (h w v hv) x).mp⟩

/-- A symmetric frame makes the two directions of modal quantification equivalent. -/
theorem symmetric_equivalence {R : Relation W} (hs : Frame.Symmetric R) :
    Equivalent (Barcan (D := D) R) (ConverseBarcan R) := by
  intro E
  rw [barcan_iff R E, converse_iff R E]
  exact ⟨fun h w v hv => h v w (hs w v hv), fun h w v hv => h v w (hs w v hv)⟩

/-- One transition between two worlds, with a permanent object shared by every domain. -/
def step : Relation Bool := fun w v => w = false ∧ v = true

/-- Two local domains sharing at least the distinguished permanent individual. -/
abbrev Populated := {E : Domain Bool (Option Bool) // ∀ w, E w none}

/-- Without symmetry either schema can fail on its own, even with nonempty domains. -/
theorem barcan_independent :
    Independent (fun e : Populated => Barcan step e.val)
      (fun e => ConverseBarcan step e.val) := by
  let grow : Populated := ⟨fun w x => x = none ∨ w = true, fun _ => .inl rfl⟩
  let shrink : Populated := ⟨fun w x => x = none ∨ w = false, fun _ => .inl rfl⟩
  let swap : Populated := ⟨fun w x => x = none ∨ x = some w, fun _ => .inl rfl⟩
  refine ⟨⟨⟨shrink, (barcan_iff _ _).mpr ?_, ?_⟩,
    ⟨grow, (converse_iff _ _).mpr ?_, ?_⟩⟩,
    ⟨⟨fun _ _ => True, fun _ => trivial⟩, (both_iff _ _).mpr (fun _ _ _ => rfl)⟩,
    ⟨swap, ?_, ?_⟩⟩
  · exact fun _ _ h _ _ => .inr h.1
  · intro h
    have bad := (converse_iff _ _).mp h false true ⟨rfl,rfl⟩ (some true) (.inr rfl)
    simp [shrink] at bad
  · exact fun _ _ h _ _ => .inr h.2
  · intro h
    have bad := (barcan_iff _ _).mp h false true ⟨rfl,rfl⟩ (some true) (.inr rfl)
    simp [grow] at bad
  · intro h
    have bad := (barcan_iff _ _).mp h false true ⟨rfl,rfl⟩ (some true) (.inr rfl)
    simp [swap] at bad
  · intro h
    have bad := (converse_iff _ _).mp h false true ⟨rfl,rfl⟩ (some false) (.inr rfl)
    simp [swap] at bad

open Frame (Reach)

/-- Across all local-domain assignments, the two schemata agree precisely when
every edge admits a return path whenever an outer individual is available.
An empty outer domain makes both schemata true on every frame. -/
theorem equivalence_iff_return_if_inhabited (R : Relation W) :
    Equivalent (Barcan (D := D) R) (ConverseBarcan R) ↔
      (Nonempty D → ∀ x y, R x y → Reach R y x) := by
  constructor
  · rintro h ⟨d⟩ x y e
    let E : Domain W D := fun z _ => Reach R y z
    have hi : Increasing R E := fun _ _ a _ k => .step k a
    have hb := (h E).mpr ((converse_iff R E).mpr hi)
    exact (barcan_iff R E).mp hb x y e d .start
  · intro ret E
    rw [barcan_iff R E, converse_iff R E]
    constructor
    · intro h x y e d a
      exact (ret ⟨d⟩ x y e).reflect (p := fun z => E z d) (fun _ _ edge => h _ _ edge d) a
    · intro h x y e d a
      exact (ret ⟨d⟩ x y e).propagate (p := fun z => E z d) (fun _ b _ edge => h _ _ edge d b) a

/-- With an inhabited outer domain, the two Barcan tests agree for all assignments of local domains exactly when every edge has a finite return path. -/
theorem equivalence_iff_return {W : Type u} {D : Type v} [Nonempty D] (R : Relation W) :
    Equivalent (Barcan (D := D) R) (ConverseBarcan R) ↔
      ∀ x y, R x y → Reach R y x := by
  rw [equivalence_iff_return_if_inhabited]
  exact ⟨fun h => h inferInstance, fun h _ => h⟩

end PhilLib.Quantified
