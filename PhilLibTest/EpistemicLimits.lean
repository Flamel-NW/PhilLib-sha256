import PhilLib.Epistemology

/-! Scope tests for the epistemic comparisons. All models reuse the public vocabulary.
When a hypothesis is dropped, the resulting claim concerns the enlarged class. -/

namespace PhilLibTest.EpistemicLimits
open PhilLib Comparison Epistemology
variable {W : Type}

section Revision
open BeliefRevision

-- probe: ep_revision_filter
example (r : W → W → Nat) (w : W) (p q : Intension W) :
    Equivalent (expand (revise r w p) q) (revise r w (expand p q)) ↔
    ((∃ v, p v ∧ q v) → ∃ v, expand (revise r w p) q v) := by
  constructor
  · intro h live
    obtain ⟨v, hv⟩ := Counterfactual.closest_nonempty r w (expand p q) live
    exact ⟨v, (h v).mpr hv⟩
  · intro h v
    exact ⟨superexpansion r w p q v, fun a =>
      (conditional_expansion r w p q (h ⟨v, a.1⟩) v).mpr a⟩

-- probe: ep_revision_prior
example (r : W → W → Nat) (w : W) (p : Intension W) :
    Equivalent (expand (prior r w) p) (revise r w p) ↔
    ((∃ v, p v) → ∃ v, expand (prior r w) p v) := by
  constructor
  · intro h live
    obtain ⟨v,hv⟩ := Counterfactual.closest_nonempty r w p live
    exact ⟨v, (h v).mpr hv⟩
  · intro h v
    exact ⟨ranked_inclusion r w p v, fun a => (vacuity r w p (h ⟨v,a.1⟩) v).mpr a⟩

end Revision

section Books
open Credence

-- A coherent posterior follows from an update of this coherent prior.
-- probe: ep_dogmatic_unrestricted
example : Conflict (Update concentrated news) (fun q => 0 < q.quote (atom (some false))) := by
  refine ⟨⟨_, condition_update concentrated news (by change 0 < 1; decide)⟩,
    ⟨flat, by change 0 < 1; decide⟩, ?_⟩
  rintro ⟨q,u,h⟩
  exact Nat.ne_of_gt h (preserve_zero (coherent_weighted _ _ _) u rfl)

-- The news is the same. Give positive prior mass to the atom.
-- probe: ep_dogmatic_prior
example : Compatible (restrict Coherent (Update flat news))
    (restrict Coherent (fun q => 0 < q.quote (atom (some false)))) := by
  have u := condition_update flat news (by change 0 < 2; decide)
  exact ⟨⟨_,coherent_update (coherent_weighted _ _ _) u⟩,u,by change 0 < 1; decide⟩

-- An equation for all quotes on a null event cannot replace positivity.
-- probe: ep_null_event
example : ∃ (b c : Book (Option Bool)) (e : Event (Option Bool)),
    Coherent b ∧ Coherent c ∧ b.quote e = 0 ∧ Certain e c ∧ Ratios b e c ∧
    Rigid b e c ∧ ¬ Update b e c := by
  let e := atom (some false)
  let c := weighted three (fun x => if x = some false then 1 else 0) (by change 0 < 1; decide)
  have z (a) : concentrated.quote (meet a e) = 0 := by
    have sub := monotone (b := concentrated) (coherent_weighted _ _ _) (e := meet a e) (f := e)
      (fun _ h => (Bool.and_eq_true_iff.mp h).2)
    exact Nat.eq_zero_of_le_zero sub
  refine ⟨concentrated,c,e,coherent_weighted _ _ _,coherent_weighted _ _ _,rfl,rfl,
    fun a f => by rw [z a,z f,Nat.mul_zero,Nat.mul_zero], ⟨?_,?_⟩,fun u => Nat.lt_irrefl 0 u.1⟩
  · intro a
    rw [z, show concentrated.quote e = 0 from rfl,Nat.zero_mul,Nat.mul_zero]
  · intro a
    have sub := monotone (b := c) (coherent_weighted _ _ _) (e := meet a (outside e))
      (f := outside e) (fun _ h => (Bool.and_eq_true_iff.mp h).2)
    rw [show c.quote (outside e) = 0 from rfl] at sub
    rw [Nat.eq_zero_of_le_zero sub, show c.quote (outside e) = 0 from rfl, Nat.zero_mul, Nat.mul_zero]

-- The full-event instance gives stability even when all old prices vanish.
-- probe: ep_ratios_reverse
example (b c : Book W) (e : Event W) (h : Ratios b e c) : StableCell b e c := by
  intro a
  have m : meet full e = e := by funext x; simp [meet, full]
  simpa only [m, Nat.mul_comm (c.quote e)] using h a full

-- probe: ep_ratios_support
example (b c : Book W) (e : Event W) (live : 0 < b.quote e)
    (supported : ∀ a, c.quote (meet a e) = c.quote a) :
    Update b e c ↔ Certain e c ∧ StableCell b e c := by
  constructor
  · exact fun u => ⟨update_certain u, (stable_ratios b e live c).mpr (update_ratios u)⟩
  · rintro ⟨s,h⟩
    exact ⟨live, fun a => by rw [← supported a,h a,show c.quote e = c.scale from s]⟩

-- Conditionalizing a coherent prior makes the posterior restriction redundant.
-- probe: ep_rigid_unrestricted
example : Strict (Update flat news) (Rigid flat news) := by
  obtain ⟨⟨c,_⟩,hr,hn⟩ := sharp_strict.converseFails
  refine ⟨fun q u => sharp_strict.forward ⟨q,coherent_update (coherent_weighted _ _ _) u⟩ u,
    ⟨c,hr,hn⟩,⟨_,condition_update flat news (by change 0 < 2; decide)⟩⟩

-- probe: ep_mixture_split
example (b c : Book W) (e : Event W)
    (split : ∀ a, c.quote a = c.quote (meet a e) + c.quote (meet a (outside e)))
    (rigid : Rigid b e c) : Mixture b e c := by
  intro a
  rw [split a, Nat.add_mul, Nat.add_mul, rigid.1 a, Nat.mul_right_comm (c.quote _), rigid.2 a]

-- A null cell zeroes out the equation while allowing redistribution in the live cell.
-- probe: ep_mixture_cancel
example : Coherent concentrated ∧ Coherent flat ∧ 0 < concentrated.quote news ∧
    concentrated.quote (outside news) = 0 ∧ Mixture concentrated news flat ∧
    ¬ Rigid concentrated news flat := by
  refine ⟨coherent_weighted _ _ _,coherent_weighted _ _ _,by change 0 < 1; decide,rfl,?_,?_⟩
  · intro a
    have z := monotone (b := concentrated) (coherent_weighted _ _ _)
      (e := meet a (outside news)) (f := outside news) (fun _ h => (Bool.and_eq_true_iff.mp h).2)
    rw [Nat.eq_zero_of_le_zero z,show concentrated.quote (outside news) = 0 from rfl]
    simp
  · intro r
    have h := r.1 (atom (some false))
    change 1 * 1 = 0 * 2 at h
    contradiction

-- probe: ep_weak_empty
example : ∃ b : Book Empty, NoWeakBook b ∧ ¬ Coherent b := by
  refine ⟨⟨1,by decide,fun _ => 0⟩,?_,?_⟩
  · rintro _ _ _ ⟨x,_⟩
    exact nomatch x
  · exact fun h => Nat.zero_ne_one h.norm

end Books

section Belief
open Frame BeliefScope
variable {B : Relation W}

-- With serial belief the two principles can be met together exactly for S5 belief.
-- probe: ep_reversed_exact
example (s : Serial B) :
    Conflict (restrict S5 (fun K => KnowledgeImpliesBelief K B))
      (restrict S5 (fun K => BelievesKnowledge K B)) ↔ ¬ S5 B :=
  reversed_conflict_iff s

-- probe: ep_reversed_dead
example : ∃ B : Relation Bool, Transitive B ∧ Euclidean B ∧ ¬ T B ∧
    Compatible (restrict S5 (fun K => KnowledgeImpliesBelief K B))
      (restrict S5 (fun K => BelievesKnowledge K B)) := by
  refine ⟨fun _ _ => False,fun _ _ _ h => h.elim,fun _ _ _ h => h.elim,
    fun t => (t_iff _).mp t false,⟨Eq,⟨⟨fun _ => rfl,fun _ _ _ => Eq.trans⟩,fun _ _ => Eq.symm⟩⟩,
    fun _ _ _ _ h => h.elim, fun _ _ _ _ h => h.elim⟩

-- Retain only reflexivity and the inclusion bridge as background.
-- probe: ep_definition_exact
example {A : Type} (a : A) (h : KD45 B) :
    Conflict (restrict (fun K => Reflexive K ∧ KnowledgeImpliesBelief K B) Five)
      (restrict (fun K => Reflexive K ∧ KnowledgeImpliesBelief K B) (Expresses a B)) ↔ ¬ T B := by
  obtain ⟨b,k⟩ := (s5_iff_cell h _).mpr rfl
  constructor
  · intro c t
    exact c.incompatible ⟨⟨_,k.refl,b.1⟩,((s5_iff _).mp k).2,(expresses_cell_iff a h).mpr t⟩
  · intro nt
    obtain ⟨l,r⟩ := lower_admissible h
    refine ⟨⟨⟨_,k.refl,b.1⟩,((s5_iff _).mp k).2⟩,
      ⟨⟨_,r.refl,l.1⟩,(expresses_iff_lower a h.trans ⟨_,r.refl,l.1⟩).mpr rfl⟩,?_⟩
    rintro ⟨⟨K,re,inc⟩,f,e⟩
    have eq := (expresses_iff_lower a h.trans ⟨K,re,inc⟩).mp e
    have s : S5 K := (s5_iff K).mpr ⟨(t_iff _).mpr re, f⟩
    have sl : S5 (lower B) := eq ▸ s
    exact nt ((endpoints_iff h).mp ((s5_iff_cell h _).mp ⟨l,sl⟩))

-- If truth is no longer required of knowledge, the belief box itself suffices.
-- probe: ep_definition_reflexive
example {A : Type} (a : A) : KD45 biased ∧ ¬ T biased ∧
    Bridges biased biased ∧ Transitive biased ∧ Five biased ∧ Expresses a biased biased := by
  have h := biased_kd45.1
  exact ⟨h,biased_kd45.2,⟨fun _ _ p => p,(knows_beliefs_iff _ _).mpr h.trans⟩,
    h.trans,(five_iff _).mpr h.euclidean,⟨.box (.atom a),fun _ _ => Iff.rfl⟩⟩

-- If the inclusion bridge is removed, identity knowledge retains awareness.
-- probe: ep_definition_inclusion
example {A : Type} (a : A) : KD45 biased ∧ ¬ T biased ∧ S5 (@Eq Bool) ∧
    KnowsBeliefs Eq biased ∧ Expresses a biased Eq ∧ ¬ KnowledgeImpliesBelief Eq biased := by
  refine ⟨biased_kd45.1,biased_kd45.2,
    ⟨⟨fun _ => rfl,fun _ _ _ => Eq.trans⟩,fun _ _ => Eq.symm⟩,
    (knows_beliefs_iff _ _).mpr ?_,⟨.atom a,?_⟩,?_⟩
  · rintro _ _ _ rfl h
    exact h
  · exact fun _ _ => ⟨fun p _ e => e ▸ p, fun h => h _ rfl⟩
  · exact fun h => Bool.false_ne_true ((knowledge_belief_iff _ _).mp h false true rfl)

-- Awareness only needs row inclusion. Symmetry of K gives the opposite inclusion.
-- probe: ep_awareness_symmetric
example (K : Relation W) (s : Symmetric K) :
    KnowsBeliefs K B ↔ Subrel K (cell B) := by
  rw [knows_beliefs_iff]
  exact ⟨fun h w v e => funext fun u => propext ⟨h v w u (s w v e), h w v u e⟩,
    fun h w v u e a => Eq.mpr (congrFun (h w v e) u) a⟩

-- A live reflexive point may admit a dead point without sharing its row.
-- probe: ep_awareness_dead
example : ∃ B K : Relation Bool, Transitive B ∧ Euclidean B ∧ Reflexive K ∧
    Bridges B K ∧ ¬ Subrel K (cell B) := by
  let b : Relation Bool := fun x y => x = true ∧ y = true
  let k : Relation Bool := fun x y => x = y ∨ x = true
  refine ⟨b,k,fun _ _ _ h g => ⟨h.1,g.2⟩,fun _ _ _ h g => ⟨h.2,g.2⟩,
    fun _ => .inl rfl,⟨(knowledge_belief_iff _ _).mpr (fun _ _ h => .inr h.1),
    (knows_beliefs_iff _ _).mpr ?_⟩,?_⟩
  · rintro _ _ _ (rfl|h) g
    · exact g
    · exact ⟨h,g.2⟩
  · intro h
    have e : b true = b false := h true false (.inr rfl)
    exact Bool.false_ne_true (Eq.mp (congrFun e true) (show b true true from ⟨rfl,rfl⟩)).1

-- Two dead points can be kept separate by S5 while their belief rows coincide.
-- probe: ep_cell_dead
example : ∃ B K : Relation Bool, Transitive B ∧ Euclidean B ∧ Bridges B K ∧ S5 K ∧
    ¬ Subrel (cell B) K ∧ K ≠ cell B := by
  refine ⟨fun _ _ => False,Eq,fun _ _ _ h => h.elim,fun _ _ _ h => h.elim,
    ⟨fun _ _ _ _ h => h.elim, fun _ _ _ _ _ _ h => h.elim⟩,
    ⟨⟨fun _ => rfl,fun _ _ _ => Eq.trans⟩,fun _ _ => Eq.symm⟩,
    fun h => Bool.false_ne_true (h false true rfl),?_⟩
  intro e
  exact Bool.false_ne_true (Eq.mpr (congrFun (congrFun e false) true) rfl)

end Belief

section Knowledge

-- probe: ep_frame_size
example : Equivalent (Frame.S5 (W := W)) KD45 ↔ Subsingleton W := by
  constructor
  · intro e
    refine ⟨fun x y => Classical.byContradiction fun ne => ?_⟩
    obtain ⟨r,h,n⟩ := (FrameScope.strict_of_distinct (a := x) (b := y) ne).converseFails
    exact n ((e r).mpr h)
  · intro s
    exact FrameScope.small_agreement

-- probe: ep_closure_rule
example (K : Operator W) :
    (∀ p q, Entails p q → Implies (K p) (K q)) ↔
    ∀ p q w, K (fun v => p v ∧ q v) w → K p w ∧ K q w := by
  constructor
  · exact fun h p q w k => ⟨h _ p (fun _ => And.left) w k, h _ q (fun _ => And.right) w k⟩
  · intro h p q e w k
    have same : p = (fun v => p v ∧ q v) :=
      funext fun v => propext ⟨fun a => ⟨a,e v a⟩,And.left⟩
    exact (h p q w (congrArg (fun r => K r w) same ▸ k)).2

-- A single observer at a single time permits a common witness for any vocabulary.
-- probe: ep_gap_single
example (P : Intension W → Prop) (w : W) :
    Equivalent (FitchScope.CommonGap (A := Unit) (T := Unit) P w) (FitchScope.SeparateGaps P w) := by
  refine fun k => ⟨FitchScope.distribute P w k,?_⟩
  intro g
  obtain ⟨p,a,t,n⟩ := g () ()
  exact ⟨p,a,t,fun ⟨_,_,h⟩ => n h⟩

-- Only the contents of the form p and not-Kp need to be ruled out.
-- probe: ep_fitch_local
example (M : Relation W) (K : Operator W) (w : W)
    (block : ∀ p v, M w v → ¬ K (fun u => p u ∧ ¬ K p u) v) :
    Ignorance K w → UnknowableTruth M K w := by
  rintro ⟨p,a,b⟩
  exact ⟨fun u => p u ∧ ¬ K p u,⟨a,b⟩,fun ⟨v,h,k⟩ => block p v h k⟩

end Knowledge

section EvidenceTests
open Evidence

-- Either supervenience may fail by itself, even for factive evidence.
-- probe: ep_evidence_decoupled
example : (∃ s : Profile Bool Unit Unit, FactiveEvidence s ∧ OnlyKnowledge s ∧
      InternalEvidence s ∧ ¬ FixesKnowledge s) ∧
    (∃ s : Profile Bool Unit Unit, FactiveEvidence s ∧ IncludesKnowledge s ∧
      FixesKnowledge s ∧ ¬ InternalEvidence s) := by
  constructor
  · exact ⟨pair (fun _ => False),fun _ _ h => h.elim,fun _ _ h => h.elim,
      fun _ _ _ => rfl,fun h => no_twins _ h (pair_twins _)⟩
  · let s : Profile Bool Unit Unit := { pair (fun x => x = true) with
      knows := fun _ _ => False, factive := fun _ _ h => h.elim }
    refine ⟨s,fun _ _ => id, fun _ _ h => h.elim,fun _ _ _ => rfl,?_⟩
    intro h
    exact Bool.false_ne_true (Eq.mp (congrFun (h true false rfl) ()) rfl)

-- probe: ep_enrichment_unrestricted
example : Strict (InternalEvidence (X := Bool) (P := Unit) (M := Bool))
    (fun s => InternalEvidence (enrich s)) := by
  obtain ⟨⟨q,_⟩,e,n⟩ := enrichment_strict.converseFails
  obtain ⟨⟨p,_⟩,h⟩ := enrichment_strict.witness
  exact ⟨fun _ t x y a => t x y (congrArg Prod.fst a),⟨q,e,n⟩,p,h⟩

-- The least internally determined evidence extending knowledge takes the union
-- of knowledge sets within each class. Factivity is possible iff twins are absent.
-- probe: ep_twin_obstruction
example {X P M : Type} (s : Profile X P M) :
    (∃ e : X → P → Prop, Determines s.mental e ∧
      (∀ x p, s.knows x p → e x p) ∧ (∀ x p, e x p → s.trueAt x p)) ↔ ¬ Twins s := by
  constructor
  · rintro ⟨e,f,k,t⟩ ⟨x,y,p,m,a,b⟩
    exact b (t y p (Eq.mp (congrFun (f x y m) p) (k x p a)))
  · intro h
    refine ⟨fun x p => ∃ z, s.mental z = s.mental x ∧ s.knows z p,
      fun x y m => by dsimp only; rw [m],fun x _ k => ⟨x,rfl,k⟩,?_⟩
    rintro x p ⟨z,m,k⟩
    exact Classical.byContradiction fun b => h ⟨z,x,p,m,k,b⟩

end EvidenceTests

section Independence

-- Independent is entirely existential. All four witnesses survive enlargement.
-- probe: ep_independent_enlarge
example {X : Type} (B P Q : X → Prop)
    (h : Independent (restrict B P) (restrict B Q)) : Independent P Q := by
  obtain ⟨⟨⟨⟨x,_⟩,p,n⟩,⟨⟨y,_⟩,q,m⟩⟩,⟨⟨z,_⟩,a,b⟩,⟨⟨u,_⟩,c,d⟩⟩ := h
  exact ⟨⟨⟨x,p,n⟩,⟨y,q,m⟩⟩,⟨z,a,b⟩,u,c,d⟩

open FalseLemmas in
-- probe: ep_clean_disjunction
example (e : Episode) (h : e.model.normal e.actual e.actual ∨ e.model.belief e.actual e.actual) :
    Augmented e ↔ Tripartite e := by
  refine ⟨And.left,fun a => ⟨a,fun p u => ?_⟩⟩
  exact h.elim ((e.supported p u).2 _) ((e.supported p u).1 _)

open InferenceReliability Reliability in
-- probe: ep_filter_rates
example (m : Inference) :
    let e := m.sample.filter Trial.inputs
    let f := m.sample
    Equivalent (fun k => Conditional k m) (fun k => Unconditional k m) ↔
    (e.filter Trial.output).length * f.length = (f.filter Trial.output).length * e.length := by
  intro e f
  let a : Rate := ⟨(e.filter Trial.output).length,e.length,m.eligible,List.length_filter_le _ _⟩
  let b : Rate := ⟨(f.filter Trial.output).length,f.length,
    Nat.lt_of_lt_of_le m.eligible (List.length_filter_le _ _),List.length_filter_le _ _⟩
  change (∀ k, Meets k a ↔ Meets k b) ↔ SameRate a b
  constructor
  · intro h
    exact Nat.le_antisymm ((h a).mp (Nat.le_refl _)) ((h b).mpr (Nat.le_refl _))
  · intro h k
    exact ⟨fun t => lower_cutoff (high := a) (low := k) t b (Nat.le_of_eq h),
      fun t => lower_cutoff (high := b) (low := k) t a (Nat.le_of_eq (Eq.symm h))⟩

end Independence

section Announcement
open PublicAnnouncement

-- probe: ep_announcement_local
example (R : Relation W) (r : W → W → Nat) (w : W) (p : Intension W)
    (truth : p w) (agree : ∀ v, p v → (R w v ↔ BeliefRevision.prior r w v))
    (survives : ∃ v, R w v ∧ p v) :
    Equivalent (PublicAnnouncement.restrict R p w) (BeliefRevision.revise r w p) := by
  obtain ⟨v,h,b⟩ := survives
  have vac := BeliefRevision.vacuity r w p ⟨v,(agree v b).mp h,b⟩
  exact fun u => Iff.trans
    ⟨fun a => ⟨(agree u a.2.2).mp a.1,a.2.2⟩,
     fun a => ⟨(agree u a.2).mpr a.1,truth,a.2⟩⟩ (vac u)

-- Self-announcement suffices for learning on any frame.
-- probe: ep_success_unrestricted
example (R : Relation W) (P : Sentence W) (s : Successful R P) :
    Valid (after P (knows P) R) ∧ LearnThat R P :=
  ⟨fun _ _ v edge => s v edge.2.2, fun _ a => ⟨P R,a,fun v edge => s v edge.2.2⟩⟩

-- probe: ep_moore_exact
example (R : Relation W) (p : Intension W) :
    LearnThat R (moore p) ↔ ∀ w, R w w → p w → Box R p w := by
  constructor
  · intro h w loop a
    apply Classical.byContradiction
    intro n
    obtain ⟨q,b,k⟩ := h w ⟨a,n⟩
    exact (k w ⟨loop,b,b⟩).2 fun v e => (k v e).1
  · intro h w a
    refine ⟨fun v => v = w,rfl,?_⟩
    rintro v ⟨e,_,rfl⟩
    exact (a.2 (h _ e a.1)).elim

-- All sentences learnable exactly when no looped point has another successor.
-- probe: ep_dynamic_exact
example (R : Relation W) :
    (∀ P, LearnThat R P) ↔ ∀ w, R w w → ∀ v, R w v → v = w := by
  constructor
  · intro h w loop v e
    apply Classical.byContradiction
    intro ne
    obtain ⟨q,b,k⟩ := h (moore (fun u => u = w)) w ⟨rfl,fun box => ne (box v e)⟩
    exact (k w ⟨loop,b,b⟩).2 fun u d => (k u d).1
  · intro h P w a
    by_cases loop : R w w
    · refine ⟨fun _ => True,trivial,?_⟩
      have eq : PublicAnnouncement.restrict R (fun _ => True) = R := by
        funext x y
        simp [PublicAnnouncement.restrict]
      unfold knows
      rw [eq]
      exact fun v e => (h w loop v e).symm ▸ a
    · refine ⟨fun v => v = w,rfl,?_⟩
      rintro _ ⟨e,_,rfl⟩
      exact (loop e).elim

-- probe: ep_static_exact
example (M R : Relation W) :
    Knowable M (Box R) ↔ ∀ w, ∃ v, M w v ∧ ∀ u, R v u → u = w := by
  constructor
  · exact fun h w => h (fun u => u = w) w rfl
  · intro h p w a
    obtain ⟨v,m,s⟩ := h w
    exact ⟨v,m,fun u e => (s u e).symm ▸ a⟩

-- Without epistemic reflexivity, a singleton announcement can empty a row.
-- probe: ep_dynamic_empty
example : ∃ R : Relation Bool, (∀ P, LearnThat R P) ∧ ¬ Knowable Eq (Box R) ∧
    ∃ P, LearnThat R (moore P) ∧ Valid (after (moore P) (knows (moore P)) R) ∧
      ¬ Successful R (moore P) := by
  let R : Relation Bool := fun x y => x ≠ y
  have all : ∀ P, LearnThat R P := by
    intro P w _
    refine ⟨fun v => v = w,rfl,?_⟩
    rintro _ ⟨e,_,rfl⟩
    exact (e rfl).elim
  let P : Intension Bool := fun v => v = false
  refine ⟨R,all,?_,P,all _,?_,?_⟩
  · intro k
    obtain ⟨v,rfl,h⟩ := k P false rfl
    exact Bool.false_ne_true (h true Bool.false_ne_true).symm
  · rintro _ ⟨rfl,_⟩ _ ⟨n,_,rfl,_⟩
    exact (n rfl).elim
  · exact fun s => Bool.false_ne_true
      ((moore_success_iff R P).mp s false rfl true Bool.false_ne_true).symm

-- probe: ep_missing_modality
example : (∀ P, LearnThat (@Eq Unit) P) ∧ (∀ p, Successful (@Eq Unit) (moore p)) ∧
    ¬ Knowable (fun _ _ => False) (Box (@Eq Unit)) := by
  refine ⟨?_,(universal_moore_iff_collapse Eq).mpr (fun _ _ e => e.symm),?_⟩
  · intro P w h
    refine ⟨fun _ => True,trivial,?_⟩
    have eq : PublicAnnouncement.restrict (@Eq Unit) (fun _ => True) = Eq := by
      funext x y
      simp [PublicAnnouncement.restrict]
    unfold knows
    rw [eq]
    exact fun _ e => e ▸ h
  · intro h
    obtain ⟨_,e,_⟩ := h (fun _ => True) () trivial
    exact e

end Announcement

section Standards
open Reliability

-- probe: ep_access_exact
example {X M A : Type} (m : X → M) (a : X → A) :
    Strict (Internal a) (Internal m) ↔
      Determines m a ∧ ∃ x y, a x = a y ∧ m x ≠ m y := by
  constructor
  · intro s
    constructor
    · intro x y e
      have h := s.forward (fun z => a x = a z) (Determines.post a (fun v => a x = v))
      exact Eq.mp (h x y e) rfl
    · obtain ⟨v,t,n⟩ := s.converseFails
      obtain ⟨x,y,e,p,q⟩ := (divergence_iff a v).mpr n
      exact ⟨x,y,e,fun k => q (Eq.mp (t x y k) p)⟩
  · exact fun h => access_strict m a h.1 h.2

-- probe: ep_cutoff_exact
example (low high : Rate) : Implies (Meets high) (Meets low) ↔ Meets low high :=
  ⟨fun h => h high (Nat.le_refl _), lower_cutoff⟩

end Standards

section Context
open Skepticism Paddock Tracking.Zoo

-- probe: ep_expansion_exact
example {C : Type} (s : Policy W C) (w : W) (c d : C) :
    Strict (Attributed s w d) (Attributed s w c) ↔
      Implies (Effective s w c) (Effective s w d) ∧
        Separates (Effective s w d) (Effective s w c) := by
  refine ⟨fun h => ⟨(preservation_iff s w d c).mp h.forward,?_⟩,
    fun h => expansion_strict s w c d h.1 h.2⟩
  obtain ⟨p,a,n⟩ := h.converseFails
  exact not_implies_iff.mp fun j => n ((preservation_iff s w c d).mpr j p a)

-- The one relevant conditional suffices for the contradiction.
-- probe: ep_skeptic_link
example (a : Analysis World) (link : a (fun w => isZebra w → notPaintedMule w)) :
    Closed a → Doubt a → ¬ Ordinary a :=
  fun closed doubt zebra => doubt (closed _ _ zebra link)

-- Keep factivity and closure, but admit only the ordinary claim.
-- probe: ep_skeptic_without_link
example : ∃ a : Analysis World, (∀ p, a p → p .zebra) ∧ Ordinary a ∧ Doubt a ∧ Closed a := by
  refine ⟨fun p => p = isZebra,?_,rfl,?_,?_⟩
  · rintro _ rfl
    rfl
  · intro e
    have h : isZebra .stripedHorse := Eq.mp (congrFun e .stripedHorse)
      (show notPaintedMule .stripedHorse from by unfold notPaintedMule; decide)
    cases h
  · rintro _ q rfl e
    have h : isZebra .paintedMule := Eq.mp (congrFun e .paintedMule)
      (fun a => by cases a)
    cases h

end Context

section Reporting
open Testimony CausalKnowledge

-- probe: ep_reporting_cycles
example {X : Type} (m : Network X)
    (atRecipient : ∀ y, m.knows y → ¬ Path m.based y y) :
    PriorSource m ↔ UpstreamSource m := by
  refine ⟨prior_upstream m,?_⟩
  intro h x y edge k
  rcases h x y edge k with a | ⟨z,p,a⟩
  · exact .inl ⟨a,fun q => atRecipient y k (q.more edge)⟩
  · exact .inr ⟨z,p,a,fun q => atRecipient y k (q.append (p.more edge))⟩

-- probe: ep_reporting_relay
example {X : Type} (m : Network X)
    (last : ∀ x y, m.based x y → m.knows y → ∀ z, ¬ m.based z x) :
    Necessary m ↔ UpstreamSource m := by
  refine ⟨fun h x y e k => .inl (h x y e k),?_⟩
  intro h x y edge k
  rcases h x y edge k with a | ⟨z,p,_⟩
  · exact a
  · cases p with
    | edge e => exact (last x y edge k _ e).elim
    | more _ e => exact (last x y edge k _ e).elim

-- probe: ep_reporting_sole
example {X R : Type} (m : Grounds X R)
    (unique : ∀ x y, Acquires m x y → ∀ r s, m.reason x r → m.reason x s → r = s) :
    Inherits m ↔ Shared m := by
  refine ⟨retention m,?_⟩
  intro h x y a
  obtain ⟨r,g,j⟩ := h x y a
  exact ⟨⟨r,g⟩,fun s k => (unique x y a r s g k) ▸ j⟩

-- probe: ep_prior_justification
example : ∃ m : Grounds Bool Bool, Inherits m ∧ NewReasons m.network ∧
    ¬ Generated m ∧ ¬ PriorReasons m.network := by
  let m := { bases False true with before := fun _ => True }
  have gap : NewReasons m.network := ⟨false,true,⟨rfl,rfl⟩,trivial,id⟩
  refine ⟨m,fun _ _ a => (a.2.1 trivial).elim,gap,?_,fun h => (reasons_iff _).mp h gap⟩
  rintro ⟨_,_,a,_⟩
  exact a.2.1 trivial

-- It is enough to check freshness on reports exhibiting a justification gap.
-- probe: ep_reporting_gap
example {X R : Type} (m : Grounds X R)
    (fresh : ∀ x y, m.network.based x y → m.network.justified y →
      ¬ m.network.justified x → ¬ m.before y) :
    (Generated m ↔ NewReasons m.network) ∧ (Inherits m → PriorReasons m.network) := by
  have rev : NewReasons m.network → Generated m := by
    rintro ⟨x,y,e,j,n⟩
    exact ⟨x,y,⟨e,fresh x y e j n,j⟩,n⟩
  refine ⟨⟨?_,rev⟩,fun i => (reasons_iff _).mpr ?_⟩
  · rintro ⟨x,y,⟨e,_,j⟩,n⟩
    exact ⟨x,y,e,j,n⟩
  · intro gap
    obtain ⟨x,y,a,n⟩ := rev gap
    exact n ((m.account x).mpr (i x y a).1)

end Reporting

section Ability
open Virtue

-- Keep a path to the outcome even though the method errs at actuality.
-- probe: ep_adverse_credit
example : ∃ a : Performance Bool LinkNode, Adroit a ∧ Credit a ∧ ¬ Accurate a := by
  let a := { adverse True with explains := creditGraph false }
  exact ⟨a,⟨trivial,fun _ h _ => h⟩,
    ((trial_apt true false).mpr rfl).2.2,Bool.false_ne_true⟩

-- probe: ep_abnormal_radius
example : ∃ a : Performance Bool LinkNode, a.normal a.scene.actual ∧
    Apt a ∧ Adroit a ∧ ¬ SafeAt 1 a ∧ ¬ AntiLuck 1 a := by
  have n : ¬ SafeAt 1 (trial true false) :=
    fun h => Bool.false_ne_true ((trial_safe ..).mp h).symm
  exact ⟨_,rfl,(trial_apt true false).mpr rfl,trial_adroit _ _,n,fun h => n h.2⟩

-- probe: ep_residual_local
example {E : Type} (a : Performance W E) (r : Nat)
    (localSound : ∀ w, a.scene.rank a.scene.actual w ≤ r → a.normal w →
      Tracking.Believes a.scene w a.claim → a.claim w) :
    SafeAt r a ↔ ∀ w, a.scene.rank a.scene.actual w ≤ r → ¬ a.normal w →
      Tracking.Believes a.scene w a.claim → a.claim w := by
  refine ⟨fun h w hw _ => h w hw,?_⟩
  intro h w hw
  by_cases n : a.normal w
  · exact localSound w hw n
  · exact h w hw n

end Ability

section OtherBoundaries

open Armchair in
-- probe: ep_armchair_open
example : ∃ m : Armchair.Case (Option Bool), Background m ∧ Self m ∧ Link m ∧
    Empirical m ∧ ¬ Deduction m :=
  ⟨test premisesOnly,withheld.1,withheld.2.1,withheld.2.2.1,withheld.2.2.2,
    fun d => reductio ⟨_,d⟩ ⟨withheld.2.1,withheld.2.2.1⟩ withheld.2.2.2⟩

open Frame BeliefScope in
-- probe: ep_scope_strict
example (B : Relation W) (h : KD45 B) :
    Strict (restrict (Bridges B) S5) (restrict (Bridges B) S4) ↔ ¬ T B := by
  constructor
  · intro s t
    obtain ⟨k,a,n⟩ := s.converseFails
    exact n (((agreement_iff h).mpr t k).mpr a)
  · exact strict_of_nonfactive h

open Frame BeliefScope in
-- probe: ep_split_necessary
example (B : Relation W) (h : KD45 B) (x : W) (one : ∀ y, cell B x y) :
    ¬ Incomparable (restrict S5 (fun K => KnowledgeImpliesBelief K B))
      (restrict S5 (fun K => KnowsBeliefs K B)) := by
  intro i
  obtain ⟨u,_,v,_,_,n⟩ := split_of_incomparable h i
  exact n ((Eq.symm (one u)).trans (one v))

open Frame BeliefScope in
-- A reflexive successor step and its square. Two boxes reach beyond one step.
-- probe: ep_expression_depth
example : ∃ B K : Relation Nat, Reflexive K ∧ KnowledgeImpliesBelief K B ∧
    ¬ Transitive B ∧ Expresses () B K ∧ K ≠ lower B := by
  let B : Relation Nat := fun x y => y = x ∨ y = x + 1
  let K : Relation Nat := fun x z => ∃ y, B x y ∧ B y z
  refine ⟨B,K,fun x => ⟨x,.inl rfl,.inl rfl⟩,
    (knowledge_belief_iff K B).mpr (fun _ v a => ⟨v,a,.inl rfl⟩),
    fun t => ?_,⟨.box (.box (.atom ())),?_⟩,?_⟩
  · have e := t 0 1 2 (.inr rfl) (.inr rfl)
    cases e with
    | inl a => cases a
    | inr a => cases a
  · intro v w
    exact ⟨fun h _ ⟨_,a,b⟩ => h _ a _ b,fun h y a z b => h z ⟨y,a,b⟩⟩
  · intro eq
    have k : K 0 2 := ⟨1,.inr rfl,.inr rfl⟩
    have e : lower B 0 2 := eq ▸ k
    rcases e with a | a | a <;> cases a

open Credence in
-- The two proper parts have incompatible prices. The whole has zero price in both books.
-- probe: ep_ratio_zero
example : ∃ (b c : Book Bool) (e : Event Bool),
    b.quote e = 0 ∧ StableCell b e c ∧ ¬ Ratios b e c := by
  let b : Book Bool := ⟨1,by decide,fun p => if p false && !(p true) then 1 else 0⟩
  let c : Book Bool := ⟨1,by decide,fun p => if p true && !(p false) then 1 else 0⟩
  refine ⟨b,c,full,rfl,?_,?_⟩
  · intro p
    rw [show b.quote full = 0 from rfl,show c.quote full = 0 from rfl,Nat.mul_zero,Nat.mul_zero]
  · intro h
    have e := h id Bool.not
    change 1 * 1 = 0 * 0 at e
    contradiction

open Credence in
-- probe: ep_update_domain
example (b : Book W) (e : Event W) : (∃ c, Update b e c) ↔ 0 < b.quote e :=
  ⟨fun ⟨_,u⟩ => u.1,fun h => ⟨_,condition_update b e h⟩⟩

open Frame in
-- probe: ep_t_remove
example : KD45 biased ∧ ¬ S5 biased :=
  ⟨biased_kd45.1,fun s => biased_kd45.2 ((t_iff _).mpr s.refl)⟩

end OtherBoundaries

end PhilLibTest.EpistemicLimits
