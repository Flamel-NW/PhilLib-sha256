import Std

/-!
# Possible-world semantics

Propositions are predicates on worlds. Coextensive predicates cannot distinguish modes of presentation.
Independent relations let epistemic, deontic, and metaphysical modalities share the same worlds.
-/

namespace PhilLib

universe u

/-- A proposition with a truth value at each world. -/
abbrev Intension (W : Type u) := W → Prop

/-- A binary relation between worlds. -/
abbrev Relation (W : Type u) := W → W → Prop

variable {W : Type u}

/-- Truth at every world. -/
def Valid (p : Intension W) : Prop := ∀ w, p w

/-- Pointwise entailment. -/
def Entails (p q : Intension W) : Prop := ∀ w, p w → q w

/-- Truth at all accessible worlds. -/
def Box (R : Relation W) (p : Intension W) : Intension W :=
  fun w => ∀ v, R w v → p v

/-- Truth at some accessible world. -/
def Diamond (R : Relation W) (p : Intension W) : Intension W :=
  fun w => ∃ v, R w v ∧ p v

/-- Necessitation applies to globally valid propositions. -/
theorem necessitate (R : Relation W) {p : Intension W} (hp : Valid p) :
    Valid (Box R p) := fun _ v _ => hp v

/-- The normal modal axiom K needs no restrictions on accessibility. -/
theorem box_mp {R : Relation W} {p q : Intension W} {w : W}
    (h : Box R (fun v => p v → q v) w) (hp : Box R p w) :
    Box R q w := fun v hv => h v hv (hp v hv)

/-- Necessity preserves pointwise entailment. -/
theorem box_mono (R : Relation W) {p q : Intension W} (h : Entails p q) :
    Entails (Box R p) (Box R q) :=
  fun _ hp v hv => h v (hp v hv)

/-- A conjunction is necessary exactly when both conjuncts are necessary. -/
@[simp] theorem box_and (R : Relation W) (p q : Intension W) (w : W) :
    Box R (fun v => p v ∧ q v) w ↔ Box R p w ∧ Box R q w :=
  ⟨fun h => ⟨fun v hv => (h v hv).1, fun v hv => (h v hv).2⟩,
   fun h v hv => ⟨h.1 v hv, h.2 v hv⟩⟩

/-- Classically, possibility is dual to necessity under negation. -/
theorem diamond_dual (R : Relation W) (p : Intension W) (w : W) :
    Diamond R p w ↔ ¬ Box R (fun v => ¬ p v) w := by
  constructor
  · rintro ⟨v, hv, hp⟩ h
    exact h v hv hp
  · intro h
    exact Classical.byContradiction fun hn => h fun v hv hp => hn ⟨v, hv, hp⟩

/-- A boxed implication applies at the very successor witnessing the possibility.
No new successor or global implication is required. -/
theorem diamond_mp {R : Relation W} {p q : Intension W} {w : W}
    (h : Box R (fun v => p v → q v) w) (hp : Diamond R p w) :
    Diamond R q w := by
  obtain ⟨v, e, a⟩ := hp
  exact ⟨v, e, h v e a⟩

/- The converses below test all predicates on a shared space. They do not assume
that a restricted language can express a successor set or a singleton. -/

/-- A point satisfies every necessity at w exactly when it is accessible from w.
The test proposition in the forward direction is the successor set itself. -/
theorem box_elim_iff_edge (R : Relation W) (w v : W) :
    (∀ p, Box R p w → p v) ↔ R w v :=
  ⟨fun h => h (R w) (fun _ e => e), fun e _ h => h v e⟩

/-- Every truth at v is possible at w exactly when w accesses v.
The singleton of v detects the missing edge. -/
theorem diamond_intro_iff_edge (R : Relation W) (w v : W) :
    (∀ p : Intension W, p v → Diamond R p w) ↔ R w v := by
  constructor
  · intro h
    obtain ⟨_, e, rfl⟩ := h (fun u => u = v) rfl
    exact e
  · exact fun e _ a => ⟨v, e, a⟩

/-- Universal claims transfer from the R-alternatives of w to the S-alternatives
of v exactly under reverse inclusion of these two rows. -/
theorem box_transfer_iff (R S : Relation W) (w v : W) :
    (∀ p, Box R p w → Box S p v) ↔ ∀ u, S v u → R w u :=
  ⟨fun h u e => (box_elim_iff_edge R w u).mp (fun p a => h p a u e),
   fun sub _ a u e => a u (sub u e)⟩

/-- Existential claims transfer between the same two rows exactly under
forward inclusion. Neither row needs to be inhabited. -/
theorem diamond_transfer_iff (R S : Relation W) (w v : W) :
    (∀ p, Diamond R p w → Diamond S p v) ↔ ∀ u, R w u → S v u := by
  constructor
  · exact fun h u e => (diamond_intro_iff_edge S v u).mp (fun p a => h p ⟨u, e, a⟩)
  · rintro sub _ ⟨u, e, a⟩
    exact ⟨u, sub u e, a⟩

/-- Necessity along R implies nested necessity along S then T exactly when
every S-then-T path ends at an R-alternative of its starting point. -/
theorem box_chain_iff (R S T : Relation W) :
    (∀ p, Entails (Box R p) (Box S (Box T p))) ↔
      ∀ w v u, S w v → T v u → R w u :=
  ⟨fun h w v u e => (box_transfer_iff R T w v).mp (fun p a => h p w a v e) u,
   fun step _ w a v e u f => a u (step w v u e f)⟩

/-- The return schema requires a backward S-edge for each R-edge. Additional
S-edges are allowed until the converse schema is imposed separately. -/
theorem box_diamond_return_iff (R S : Relation W) :
    (∀ p, Entails p (Box R (Diamond S p))) ↔ ∀ w v, R w v → S v w :=
  ⟨fun h w v e => (diamond_intro_iff_edge S v w).mp (fun p a => h p w a v e),
   fun back _ w a v e => ⟨w, back w v e, a⟩⟩

end PhilLib
