import PhilLib.Logic.Comparison
import PhilLib.Logic.Frames

/-!
# Intuitionistic propositional forcing and intermediate principles

A stage can gain information. Its successors include itself. Every quantified
schema below ranges over persistent valuations and arbitrary formulas, even
when an atomic instance suffices to recover a property of the order.
-/

namespace PhilLib.IPC

open Comparison

/-- An information preorder. Equivalent stages need not be identical. -/
abbrev Base (W : Type) := {r : Relation W // Frame.S4 r}

/-- Atomic information persists at every later stage. -/
structure Valuation {W : Type} (r : Base W) (A : Type) where
  atom : A → Intension W
  persists : ∀ a w u, r.val w u → atom a w → atom a u

/-- The propositional language with primitive disjunction and falsity. -/
inductive Formula (A : Type) where
  | atom (a : A)
  | bot
  | conj (p q : Formula A)
  | disj (p q : Formula A)
  | imp (p q : Formula A)

variable {W A : Type} {r : Base W}

/-- Negation is implication to absurdity. -/
def neg (p : Formula A) : Formula A := .imp p .bot

/-- Implication tests all extensions, including the stage under evaluation. -/
def forces (v : Valuation r A) : Formula A → Intension W
  | .atom a => v.atom a
  | .bot => fun _ => False
  | .conj p q => fun w => forces v p w ∧ forces v q w
  | .disj p q => fun w => forces v p w ∨ forces v q w
  | .imp p q => fun w => ∀ u, r.val w u → forces v p u → forces v q u

/-- Heredity lifts from atoms to the entire language. -/
theorem persistence (v : Valuation r A) (p : Formula A) {w u : W} (e : r.val w u) :
    forces v p w → forces v p u := by
  induction p generalizing w u with
  | atom a => exact v.persists a w u e
  | bot => exact id
  | conj _ _ ih ik => exact fun h => ⟨ih e h.1, ik e h.2⟩
  | disj _ _ ih ik => exact Or.imp (ih e) (ik e)
  | imp => exact fun h z f => h z (r.property.trans _ _ _ e f)

/-- Classical reasoning in the metalanguage expresses double negation as
the possibility of eventually forcing the formula above every extension. -/
theorem dense_iff (v : Valuation r A) (p : Formula A) (w : W) :
    forces v (neg (neg p)) w ↔ ∀ u, r.val w u → ∃ z, r.val u z ∧ forces v p z := by
  constructor
  · exact fun h u e => Classical.byContradiction fun n => h u e fun z f a => n ⟨z, f, a⟩
  · intro h u e n
    obtain ⟨z, f, a⟩ := h u e
    exact n z f a

/-- Frame validity of excluded middle. -/
def EM (s : Base W) := ∀ (A : Type) (v : Valuation s A) (p : Formula A),
  Valid (forces v (.disj p (neg p)))

/-- Frame validity of double-negation elimination. -/
def DNE (s : Base W) := ∀ (A : Type) (v : Valuation s A) (p : Formula A),
  Valid (forces v (.imp (neg (neg p)) p))

/-- Gödel–Dummett prelinearity. -/
def Prelinearity (s : Base W) := ∀ (A : Type) (v : Valuation s A) (p q : Formula A),
  Valid (forces v (.disj (.imp p q) (.imp q p)))

/-- The weak excluded middle schema of KC. -/
def WeakEM (s : Base W) := ∀ (A : Type) (v : Valuation s A) (p : Formula A),
  Valid (forces v (.disj (neg p) (neg (neg p))))

/-- Every two stages above a common stage are comparable. -/
def ConnectedAbove (s : Base W) := ∀ w u z, s.val w u → s.val w z → s.val u z ∨ s.val z u

/-- Every two stages above a common stage have a common extension. -/
def DirectedAbove (s : Base W) := ∀ w u z, s.val w u → s.val w z →
  ∃ t, s.val u t ∧ s.val z t

/-- Principal upsets provide persistent valuations for converse arguments. -/
def principal (s : Base W) (f : A → W) : Valuation s A :=
  ⟨fun a => s.val (f a), fun _ _ _ e h => s.property.trans _ _ _ h e⟩

/-- Every stage forces the double negation of excluded middle. -/
theorem double_em (v : Valuation r A) (p : Formula A) :
    Valid (forces v (neg (neg (.disj p (neg p))))) := by
  intro _ u _ n
  exact n u (r.property.refl u) (.inr fun z e h => n z e (.inl h))

/-- Excluded middle and double-negation elimination pick out the same preorders. -/
theorem em_dne : Equivalent (EM (W := W)) DNE := by
  intro s
  constructor
  · intro h A v p _ w _ nn
    exact (h A v p w).elim id fun n => (nn w (s.property.refl w) n).elim
  · exact fun h A v p w => h A v _ w w (s.property.refl w) (double_em v p w)

/-- The exact classical boundary is reversibility of all information increases. -/
theorem em_iff : Equivalent (EM (W := W)) (fun s => Frame.Symmetric s.val) := by
  intro s
  constructor
  · intro h w u e
    rcases h Unit (principal s (fun _ => u)) (.atom ()) w with a | b
    · exact a
    · exact (b u e (s.property.refl u)).elim
  · intro h A v p w
    by_cases a : forces v p w
    · exact .inl a
    · exact .inr fun u e b => a (persistence v p (h w u e) b)

/-- Local comparability is both necessary and sufficient for prelinearity. -/
theorem prelinearity_iff : Equivalent (Prelinearity (W := W)) ConnectedAbove := by
  intro s
  constructor
  · intro h w u z e f
    let v := principal s (fun b : Bool => if b then u else z)
    rcases h Bool v (.atom true) (.atom false) w with a | b
    · exact .inr (a u e (s.property.refl u))
    · exact .inl (b z f (s.property.refl z))
  · intro h A v p q w
    by_cases a : ∃ u, s.val w u ∧ forces v p u ∧ ¬ forces v q u
    · obtain ⟨u, e, hp, hn⟩ := a
      right
      intro z f hq
      rcases h w u z e f with g | g
      · exact persistence v p g hp
      · exact (hn (persistence v q g hq)).elim
    · exact .inl fun u e hp => Classical.byContradiction fun n => a ⟨u, e, hp, n⟩

/-- Local directedness is both necessary and sufficient for weak excluded middle. -/
theorem weak_iff : Equivalent (WeakEM (W := W)) DirectedAbove := by
  intro s
  constructor
  · intro h w u z e f
    let v := principal s (fun _ : Unit => z)
    rcases h Unit v (.atom ()) w with a | b
    · exact (a z f (s.property.refl z)).elim
    · exact (dense_iff v (.atom ()) w).mp b u e
  · intro h A v p w
    by_cases a : ∃ z, s.val w z ∧ forces v p z
    · obtain ⟨z, f, hp⟩ := a
      right
      apply (dense_iff v p w).mpr
      intro u e
      obtain ⟨t, g, k⟩ := h w u z e f
      exact ⟨t, g, persistence v p k hp⟩
    · exact .inl fun u e hp => a ⟨u, e, hp⟩

/-- Classical validity implies prelinearity on any carrier. -/
theorem em_linear : Implies (EM (W := W)) Prelinearity := fun s h =>
  (prelinearity_iff s).mpr fun w u z e f =>
    .inl (s.property.trans u w z ((em_iff s).mp h w u e) f)

/-- Prelinearity entails weak excluded middle on any carrier. -/
theorem linear_weak : Implies (Prelinearity (W := W)) WeakEM := by
  intro s h
  apply (weak_iff s).mpr
  intro w u z e f
  exact ((prelinearity_iff s).mp h w u z e f).elim
    (fun g => ⟨z, g, s.property.refl z⟩) (fun g => ⟨u, s.property.refl u, g⟩)

/-- The four-stage chain has proper information growth. -/
def chain : Base (Fin 4) := ⟨fun x y => x ≤ y, ⟨by unfold Frame.Reflexive; decide, by unfold Frame.Transitive; decide⟩⟩

/-- Two incomparable middle stages share a bottom and a top. -/
def diamond : Base (Fin 4) :=
  ⟨fun x y => x = 0 ∨ x = y ∨ y = 3, ⟨by unfold Frame.Reflexive; decide, by unfold Frame.Transitive; decide⟩⟩

/-- Three incompatible continuations above the initial stage. -/
def fork : Base (Fin 4) :=
  ⟨fun x y => x = 0 ∨ x = y, ⟨by unfold Frame.Reflexive; decide, by unfold Frame.Transitive; decide⟩⟩

/-- A chain validates prelinearity without validating excluded middle. -/
theorem classical_strict : Strict (EM (W := Fin 4)) Prelinearity := by
  refine ⟨em_linear, ⟨chain, (prelinearity_iff _).mpr ?_, ?_⟩, ⟨⟨Eq, ?_⟩, ?_⟩⟩
  · unfold ConnectedAbove chain
    decide
  · exact fun h => absurd ((em_iff _).mp h 0 1 (by unfold chain; decide))
      (by unfold chain; decide)
  · exact ⟨fun _ => rfl, fun _ _ _ a b => a.trans b⟩
  · exact (em_iff _).mpr fun _ _ e => Eq.symm e

/-- The diamond validates weak excluded middle without prelinearity. -/
theorem linear_strict : Strict (Prelinearity (W := Fin 4)) WeakEM := by
  obtain ⟨s, hs, _⟩ := classical_strict.converseFails
  refine ⟨linear_weak, ⟨diamond, (weak_iff _).mpr ?_, ?_⟩, s, hs⟩
  · exact fun _ _ _ _ _ => ⟨3, .inr (.inr rfl), .inr (.inr rfl)⟩
  · exact fun h => absurd ((prelinearity_iff _).mp h 0 1 2 (.inl rfl) (.inl rfl))
      (by unfold diamond; decide)

/-- Irreconcilable extensions are incompatible with KC, with witnesses on both sides. -/
theorem branching_conflict :
    Conflict (WeakEM (W := Fin 4))
      (fun s => ∃ w u z, s.val w u ∧ s.val w z ∧ ∀ t, s.val u t → ¬ s.val z t) := by
  obtain ⟨s, hs, _⟩ := linear_strict.converseFails
  refine ⟨⟨s, hs⟩, ⟨fork, 0, 1, 2, .inl rfl, .inl rfl, ?_⟩, ?_⟩
  · change ∀ t : Fin 4, (1 = (0 : Fin 4) ∨ 1 = t) → ¬ (2 = (0 : Fin 4) ∨ 2 = t)
    decide
  · rintro ⟨s, h, w, u, z, e, f, n⟩
    obtain ⟨t, a, b⟩ := (weak_iff s).mp h w u z e f
    exact n t a b

end PhilLib.IPC
