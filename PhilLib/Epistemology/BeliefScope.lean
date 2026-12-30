import PhilLib.Epistemology.FrameScope
import PhilLib.Logic.MinimalConflict
import PhilLib.Logic.ProofSystem

/-!
# Recovering knowledge from a fixed belief relation

The two interaction principles are Kp → Bp and Bp → KBp. The second
differs from Bp → BKp. We compare S4 and S5 expansions of the same KD45
frame and test what a formula of the belief language can express there.
See docs/BeliefScope.md for the connection to Halpern, Samet and Segev.
-/

namespace PhilLib.Epistemology.BeliefScope

open PhilLib.Comparison PhilLib.Frame

variable {W : Type} {B K : Relation W}

/-- Knowledge entails belief, and a subject knows each of their beliefs. -/
def Bridges (B K : Relation W) := KnowledgeImpliesBelief K B ∧ KnowsBeliefs K B

/-- A candidate epistemic relation whose box asks for truth and belief. -/
def lower (B : Relation W) : Relation W := fun w v => w = v ∨ B w v

/-- Worlds sharing the same set of doxastic alternatives. -/
def cell (B : Relation W) : Relation W := fun w v => B w = B v

/-- Inclusion of accessibility relations, ordered by the alternatives admitted. -/
def Subrel (R S : Relation W) := ∀ w v, R w v → S w v

/-- The box for the reflexive closure of belief is precisely true belief. -/
theorem lower_box (B : Relation W) (p : Intension W) :
    Equivalent (Box (lower B) p) (fun w => p w ∧ Box B p w) := by
  intro w
  constructor
  · exact fun h => ⟨h w (.inl rfl), fun v hv => h v (.inr hv)⟩
  · rintro ⟨hp, hb⟩ v (rfl | hv)
    · exact hp
    · exact hb v hv

/-- Equality of sets of alternatives always induces an S5 relation. -/
theorem cell_s5 (B : Relation W) : S5 (cell B) :=
  ⟨⟨fun _ => rfl, fun _ _ _ h k => Eq.trans h k⟩, fun _ _ h => Eq.symm h⟩

/-- A KD45 successor has exactly the same doxastic alternatives as its source. -/
theorem successor_cell (hb : KD45 B) : Subrel B (cell B) :=
  fun w v e => funext fun u => propext ⟨hb.euclidean w v u e, hb.trans w v u e⟩

/-- Knowing one's beliefs amounts to staying inside a cell. Seriality supplies
a common successor, so the epistemic relation need not be symmetric. -/
theorem awareness_iff (hb : KD45 B) :
    Equivalent (fun K => KnowsBeliefs K B) (fun K => Subrel K (cell B)) := by
  intro K
  change KnowsBeliefs K B ↔ Subrel K (cell B)
  rw [knows_beliefs_iff]
  constructor
  · intro h w v e
    obtain ⟨u, hu⟩ := hb.serial v
    exact Eq.trans (successor_cell hb w u (h w v u e hu)) (Eq.symm (successor_cell hb v u hu))
  · intro h w v u e hu
    exact Eq.mpr (congrFun (h w v e) u) hu

/-- For S5 knowledge, Kp → Bp holds exactly when knowledge admits every pair
of worlds sharing their doxastic alternatives. -/
theorem inclusion_iff (hb : KD45 B) :
    Equivalent (restrict S5 (fun K => KnowledgeImpliesBelief K B))
      (restrict S5 (fun K => Subrel (cell B) K)) := by
  rintro ⟨K, hk⟩
  change KnowledgeImpliesBelief K B ↔ Subrel (cell B) K
  rw [knowledge_belief_iff]
  constructor
  · intro h w v e
    obtain ⟨u, hu⟩ := hb.serial w
    exact hk.trans w u v (h w u hu) (hk.symm v u (h v u (Eq.mp (congrFun e u) hu)))
  · exact fun h w v e => h w v (successor_cell hb w v e)

/-- Exactly the reflexive relations between the two bounds satisfy both
bridges and factivity of knowledge. Transitivity is a separate S4 requirement. -/
theorem bounds_iff (hb : KD45 B) :
    Equivalent (fun K => Reflexive K ∧ Bridges B K)
      (fun K => Subrel (lower B) K ∧ Subrel K (cell B)) := by
  intro K
  change Reflexive K ∧ Bridges B K ↔ Subrel (lower B) K ∧ Subrel K (cell B)
  unfold Bridges
  rw [knowledge_belief_iff, show KnowsBeliefs K B ↔ _ from awareness_iff hb K]
  constructor
  · rintro ⟨hr, inc, sub⟩
    refine ⟨?_, sub⟩
    rintro w v (rfl | e)
    · exact hr w
    · exact inc w v e
  · exact fun ⟨h, sub⟩ => ⟨fun w => h w w (.inl rfl), fun w v e => h w v (.inr e), sub⟩

/-- True belief supplies the least reflexive expansion and is already S4. -/
theorem lower_admissible (hb : KD45 B) : Bridges B (lower B) ∧ S4 (lower B) := by
  have hr : Reflexive (lower B) := fun _ => .inl rfl
  refine ⟨((bounds_iff hb _).mpr ⟨fun _ _ e => e, ?_⟩).2, hr, ?_⟩
  · rintro w v (rfl | e)
    · exact rfl
    · exact successor_cell hb w v e
  · rintro w v u (rfl | e) f
    · exact f
    · rcases f with rfl | f
      · exact .inr e
      · exact .inr (hb.trans w v u e f)

/-- Among all S5 expansions the bridges uniquely select the cell relation. -/
theorem s5_iff_cell (hb : KD45 B) :
    Equivalent (fun K => Bridges B K ∧ S5 K) (fun K => K = cell B) := by
  intro K
  constructor
  · rintro ⟨⟨inc, know⟩, s⟩
    have lo : Subrel (cell B) K := (inclusion_iff hb ⟨K, s⟩).mp inc
    exact funext fun w => funext fun v => propext ⟨(awareness_iff hb K).mp know w v, lo w v⟩
  · rintro rfl
    exact ⟨⟨(knowledge_belief_iff _ _).mpr (successor_cell hb),
      (awareness_iff hb _).mpr (fun _ _ e => e)⟩, cell_s5 B⟩

/-- The two extremal epistemic relations coincide exactly for factive belief. -/
theorem endpoints_iff (hb : KD45 B) : lower B = cell B ↔ T B := by
  rw [t_iff]
  constructor
  · intro e w
    obtain ⟨v, hv⟩ := hb.serial w
    have back : lower B v w := e.symm ▸ (cell_s5 B).symm w v (successor_cell hb w v hv)
    rcases back with rfl | back
    · exact hv
    · exact hb.trans w v w hv back
  · intro r
    funext w v
    apply propext
    constructor
    · rintro (rfl | h)
      · exact rfl
      · exact successor_cell hb w v h
    · exact fun h => .inr (Eq.mpr (congrFun h v) (r v))

/-- On the bridged class S4 and S5 coincide precisely for factive belief. -/
theorem agreement_iff (hb : KD45 B) :
    Equivalent (restrict (Bridges B) S5) (restrict (Bridges B) S4) ↔ T B := by
  constructor
  · intro h
    obtain ⟨b, s⟩ := lower_admissible hb
    exact (endpoints_iff hb).mp ((s5_iff_cell hb _).mp ⟨b, (h ⟨_, b⟩).mpr s⟩)
  · intro t
    rintro ⟨K, b⟩
    change S5 K ↔ S4 K
    refine ⟨fun h => h.toS4, fun h => ?_⟩
    obtain ⟨lo, hi⟩ := (bounds_iff hb K).mp ⟨h.refl, b⟩
    rw [(endpoints_iff hb).mpr t] at lo
    exact ((s5_iff_cell hb K).mpr
      (funext fun w => funext fun v => propext ⟨hi w v, lo w v⟩)).2

/-- Nonfactive belief separates the S5 and S4 readings on the same bridged class. -/
theorem strict_of_nonfactive (hb : KD45 B) (nt : ¬ T B) :
    Strict (restrict (Bridges B) S5) (restrict (Bridges B) S4) := by
  obtain ⟨b, s⟩ := lower_admissible hb
  obtain ⟨c, t⟩ := (s5_iff_cell hb _).mpr rfl
  exact ⟨fun _ h => S5.toS4 h,
    ⟨⟨_, b⟩, s, fun h => nt ((endpoints_iff hb).mp ((s5_iff_cell hb _).mp ⟨b, h⟩))⟩,
    ⟨⟨_, c⟩, t⟩⟩

/-- Believing that one knows what one believes conflicts with Kp → Bp on
nonfactive KD45 frames under S5 knowledge. Each principle is feasible alone. -/
theorem reversed_conflict (hb : KD45 B) (nt : ¬ T B) :
    Conflict (restrict S5 (fun K => KnowledgeImpliesBelief K B))
      (restrict S5 (fun K => BelievesKnowledge K B)) := by
  refine ⟨⟨⟨_, cell_s5 B⟩, (knowledge_belief_iff _ _).mpr (successor_cell hb)⟩,
    ⟨⟨Eq, ⟨⟨fun _ => rfl, fun _ _ _ => Eq.trans⟩, fun _ _ => Eq.symm⟩⟩, ?_⟩, ?_⟩
  · apply (believes_knowledge_iff Eq B).mpr
    rintro w v _ e rfl
    exact e
  · rintro ⟨⟨K, s⟩, inc, bk⟩
    have e := (Epistemology.collapse_iff s hb.serial).mp ⟨inc, bk⟩
    exact nt ((t_iff B).mpr (e ▸ s.refl))

/-- With a nontrivial cell and a second cell, the two bridges are independent
even while belief is held fixed and knowledge must be S5. -/
theorem independent_of_split (hb : KD45 B) {x y z : W}
    (same : cell B x y) (ne : x ≠ y) (diff : ¬ cell B x z) :
    Independent (restrict S5 (fun K => KnowledgeImpliesBelief K B))
      (restrict S5 (fun K => KnowsBeliefs K B)) := by
  let all : Relation W := fun _ _ => True
  let cross : Relation W := fun a b => (a = y ↔ b = y)
  have a : S5 all := ⟨⟨fun _ => trivial, fun _ _ _ _ _ => trivial⟩, fun _ _ _ => trivial⟩
  have i : S5 (Eq : Relation W) := ⟨⟨fun _ => rfl, fun _ _ _ => Eq.trans⟩, fun _ _ => Eq.symm⟩
  have c : S5 cross :=
    ⟨⟨fun _ => Iff.rfl, fun _ _ _ p q => Iff.trans p q⟩, fun _ _ p => Iff.symm p⟩
  have zy : z ≠ y := fun e => diff (e.symm ▸ same)
  obtain ⟨⟨p, q⟩, s⟩ := (s5_iff_cell hb _).mpr rfl
  refine ⟨⟨⟨⟨all, a⟩, (knowledge_belief_iff _ _).mpr (fun _ _ _ => trivial),
    fun h => diff ((awareness_iff hb all).mp h x z trivial)⟩,
    ⟨⟨Eq, i⟩, (awareness_iff hb Eq).mpr ?_,
      fun h => ne ((inclusion_iff hb ⟨_, i⟩).mp h x y same)⟩⟩,
    ⟨⟨_, s⟩, p, q⟩, ⟨cross, c⟩, ?_, ?_⟩
  · rintro _ _ rfl
    exact rfl
  · intro h
    have hxy : cross x y := (inclusion_iff hb ⟨_, c⟩).mp h x y same
    exact ne (hxy.mpr rfl)
  · exact fun h => diff ((awareness_iff hb cross).mp h x z
      ⟨fun e => (ne e).elim, fun e => (zy e).elim⟩)

/-- Failure of both implications requires a pair of distinct worlds in
one cell and a world outside it. -/
theorem split_of_incomparable (hb : KD45 B) :
    Incomparable (restrict S5 (fun K => KnowledgeImpliesBelief K B))
      (restrict S5 (fun K => KnowsBeliefs K B)) →
      ∃ x y z, cell B x y ∧ x ≠ y ∧ ¬ cell B x z := by
  intro h
  obtain ⟨⟨K, s⟩, _, n⟩ := h.rightOnly
  obtain ⟨⟨J, _⟩, _, m⟩ := h.leftOnly
  apply Classical.byContradiction
  intro no
  apply n
  apply (inclusion_iff hb ⟨K, s⟩).mpr
  intro x y e
  by_cases ne : x = y
  · exact ne ▸ s.refl x
  · exfalso
    apply m
    apply (awareness_iff hb J).mpr
    have every : ∀ z, cell B x z :=
      fun z => Classical.byContradiction fun d => no ⟨x, y, z, e, ne, d⟩
    exact fun u v _ => Eq.trans (Eq.symm (every u)) (every v)

/-- The bridges are independent on the fixed KD45 frame precisely when
its partition is neither discrete nor indiscrete. -/
theorem independence_iff (hb : KD45 B) :
    Independent (restrict S5 (fun K => KnowledgeImpliesBelief K B))
      (restrict S5 (fun K => KnowsBeliefs K B)) ↔
      ∃ x y z, cell B x y ∧ x ≠ y ∧ ¬ cell B x z := by
  constructor
  · exact fun h => split_of_incomparable hb h.toIncomparable
  · rintro ⟨_, _, _, s, n, d⟩
    exact independent_of_split hb s n d

/-- Each bridge is indispensable for selecting the S5 expansion exactly
on the frames where the two bridges are independent. -/
theorem minimal_iff (hb : KD45 B) :
    MinimalSufficient S5
      (pairFamily (fun K => KnowledgeImpliesBelief K B) (fun K => KnowsBeliefs K B))
      (fun K => K = cell B) ↔
    Independent (restrict S5 (fun K => KnowledgeImpliesBelief K B))
      (restrict S5 (fun K => KnowsBeliefs K B)) := by
  have exactGoal : EquivalentUnder S5
      (fun K => KnowledgeImpliesBelief K B ∧ KnowsBeliefs K B) (fun K => K = cell B) :=
    fun K => ⟨fun b => (s5_iff_cell hb _).mp ⟨b,K.property⟩,
      fun eq => ((s5_iff_cell hb _).mpr eq).1⟩
  rw [minimalSufficient_pair_iff_of_exact exactGoal]
  -- A model of neither bridge is special to this partition argument.
  exact ⟨fun h => (independence_iff hb).mpr (split_of_incomparable hb h.2),
    fun h => ⟨h.both,h.toIncomparable⟩⟩

/-- On this single frame a formula using belief as its only modality
expresses knowledge of atom a for all valuations and all worlds. -/
def Expresses {A : Type} (a : A) (B K : Relation W) :=
  ∃ f : Modal.Formula A, ∀ (v : A → Intension W) w, Modal.eval B v f w ↔ Box K (v a) w

/-- A belief formula at w depends only on atom values at w and its
successors when the belief relation is transitive. -/
theorem locality {A : Type} (ht : Transitive B) (f : Modal.Formula A)
    (v v' : A → Intension W) (w : W)
    (same : ∀ a u, lower B w u → (v a u ↔ v' a u)) :
    Modal.eval B v f w ↔ Modal.eval B v' f w := by
  induction f generalizing w with
  | atom a => exact same a w (.inl rfl)
  | bot => exact Iff.rfl
  | imp _ _ ih ik => exact imp_congr (ih w same) (ik w same)
  | box f ih =>
    have step (u : W) (e : B w u) : Modal.eval B v f u ↔ Modal.eval B v' f u := by
      apply ih u
      rintro a z (rfl | h)
      · exact same a u (.inr e)
      · exact same a z (.inr (ht w u z e h))
    exact ⟨fun h u e => (step u e).mp (h u e), fun h u e => (step u e).mpr (h u e)⟩

/-- On reflexive expansions with Kp → Bp, only true belief is expressible
by a belief formula. The converse gives the formula p ∧ Bp explicitly. -/
theorem expresses_iff_lower {A : Type} (a : A) (ht : Transitive B) :
    Equivalent (restrict (fun K => Reflexive K ∧ KnowledgeImpliesBelief K B) (Expresses a B))
      (restrict (fun K => Reflexive K ∧ KnowledgeImpliesBelief K B) (fun K => K = lower B)) := by
  rintro ⟨K, r, inc⟩
  change Expresses a B K ↔ K = lower B
  constructor
  · rintro ⟨f, df⟩
    funext w u
    apply propext
    constructor
    · intro e
      let v : A → Intension W := fun _ _ => True
      let v' : A → Intension W := fun _ => lower B w
      have loc := locality ht f v v' w (fun _ _ h => ⟨fun _ => h, fun _ => trivial⟩)
      exact (df v' w).mp (loc.mp ((df v w).mpr (fun _ _ => trivial))) u e
    · rintro (rfl | h)
      · exact r w
      · exact (knowledge_belief_iff K B).mp inc w u h
  · rintro rfl
    refine ⟨.imp (.imp (.atom a) (.imp (.box (.atom a)) .bot)) .bot, ?_⟩
    intro v w
    change (¬ (v a w → ¬ Box B (v a) w)) ↔ Box (lower B) (v a) w
    exact Iff.trans (by classical exact
      ⟨fun h => ⟨Classical.byContradiction fun n => h fun p _ => n p,
        Classical.byContradiction fun n => h fun _ => n⟩, fun h n => n h.1 h.2⟩)
      (lower_box B (v a) w).symm

/-- The uniquely determined S5 expansion of KD45 belief is explicitly
expressible in the belief language exactly when belief is factive. -/
theorem expresses_cell_iff {A : Type} (a : A) (hb : KD45 B) :
    Expresses a B (cell B) ↔ T B := by
  have h := (s5_iff_cell hb _).mpr rfl
  exact (expresses_iff_lower a hb.trans ⟨cell B, h.2.refl, h.1.1⟩).trans
    (eq_comm.trans (endpoints_iff hb))

/-- With nonfactive belief, negative introspection and explicit definition
of knowledge cannot coexist in a bridged S4 expansion. -/
theorem definition_conflict {A : Type} (a : A) (hb : KD45 B) (nt : ¬ T B) :
    Conflict (restrict (fun K => Bridges B K ∧ S4 K) Five)
      (restrict (fun K => Bridges B K ∧ S4 K) (Expresses a B)) := by
  obtain ⟨c, s⟩ := (s5_iff_cell hb _).mpr rfl
  obtain ⟨l, r⟩ := lower_admissible hb
  refine ⟨⟨⟨_, c, s.toS4⟩, ((s5_iff _).mp s).2⟩,
    ⟨⟨_, l, r⟩, (expresses_iff_lower a hb.trans ⟨_, r.refl, l.1⟩).mpr rfl⟩, ?_⟩
  rintro ⟨⟨K, b, t⟩, five, defn⟩
  have eq := (s5_iff_cell hb K).mp ⟨b, (s5_iff _).mpr ⟨(t_iff _).mpr t.refl, five⟩⟩
  exact nt ((expresses_cell_iff a hb).mp (eq ▸ (show Expresses a B K from defn)))

/-- For serial belief the two bridge requirements on S5 knowledge conflict exactly when the belief relation fails S5. -/
theorem reversed_conflict_iff (s : Serial B) :
    Conflict (restrict S5 (fun K => KnowledgeImpliesBelief K B))
      (restrict S5 (fun K => BelievesKnowledge K B)) ↔ ¬ S5 B := by
  constructor
  · intro h b
    have p := (collapse_iff b s).mpr rfl
    exact h.incompatible ⟨⟨B,b⟩,p⟩
  · intro h
    refine ⟨⟨⟨fun _ _ => True,⟨⟨fun _ => trivial,fun _ _ _ _ _ => trivial⟩,fun _ _ _ => trivial⟩⟩,
      (knowledge_belief_iff _ _).mpr (fun _ _ _ => trivial)⟩,
      ⟨⟨Eq,⟨⟨fun _ => rfl,fun _ _ _ => Eq.trans⟩,fun _ _ => Eq.symm⟩⟩,?_⟩,?_⟩
    · apply (believes_knowledge_iff _ _).mpr
      rintro _ _ _ e rfl
      exact e
    · rintro ⟨⟨K,k⟩,p,q⟩
      exact h ((collapse_iff k s).mp ⟨p,q⟩ ▸ k)

end PhilLib.Epistemology.BeliefScope
