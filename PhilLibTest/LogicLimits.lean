import PhilLib

/-! Tests for the assumption audit. The results concern the specified models.
A counterexample to an unrestricted direction need not show that the existing
restriction is weakest. The iff tests state their exact quantifier scope. -/

namespace PhilLibTest.LogicLimits
open PhilLib Comparison

section Criteria
open Abstraction

-- probe: abstraction_size
example (D : Type) :
    Conflict (fun R : Concept D → Concept D → Prop => ∀ F G, R F G ↔ Coextensive F G)
      (fun R => ∀ F G, R F G ↔ Equinumerous F G) ↔ ∃ x y : D, x ≠ y := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro small
    have eq : ∀ x y : D, x = y := fun x y =>
      Classical.byContradiction fun ne => small ⟨x,y,ne⟩
    refine h.incompatible ⟨Coextensive,fun _ _ => Iff.rfl,fun F G => ⟨coextension_refines F G,?_⟩⟩
    rintro ⟨f,g,_,_⟩ x
    exact ⟨fun a => (eq (f ⟨x,a⟩).val x) ▸ (f ⟨x,a⟩).property,
      fun b => (eq (g ⟨x,b⟩).val x) ▸ (g ⟨x,b⟩).property⟩
  · rintro ⟨x,y,h⟩
    exact criterion_conflict h

-- probe: abstraction_strict
example (D : Type) :
    Strict (fun fg : Concept D × Concept D => Coextensive fg.1 fg.2)
      (fun fg => Equinumerous fg.1 fg.2) ↔ ∃ x y : D, x ≠ y := by
  constructor
  · intro h
    obtain ⟨⟨F,G⟩,⟨f,g,_,_⟩,n⟩ := h.converseFails
    apply Classical.byContradiction
    intro small
    have eq : ∀ x y : D, x = y := fun x y =>
      Classical.byContradiction fun ne => small ⟨x,y,ne⟩
    exact n fun x => ⟨fun a => (eq (f ⟨x,a⟩).val x) ▸ (f ⟨x,a⟩).property,
      fun b => (eq (g ⟨x,b⟩).val x) ▸ (g ⟨x,b⟩).property⟩
  · rintro ⟨x,y,h⟩
    exact strict_criteria h

end Criteria

section Rankings
open Interactions BeliefRevision Counterfactual

-- Conflict needs only one tie preserved at the chosen world.
-- probe: rank_one_tie
example {W : Type} (r : Rankings W) (w x y : W) (ne : x ≠ y)
    (bridge : r.1 w x = r.1 w y → r.2 w x = r.2 w y) (flat : FlatReading r) :
    ¬ DecidesAt w r :=
  fun d => ne ((decisive_iff_no_ties w _).mp d x y
    (bridge ((universal_iff_flat r.1).mp flat w x y)))

-- The independence theorem supplies a specific pairing of a flat and
-- an injective row when the tie bridge is removed.
-- probe: rank_split
example : ∃ r : Rankings Bool, FlatReading r ∧ DecidesAt false r ∧ ¬ SameTies r ∧
    ¬ (∀ p, CEM (closest r.1) false p) ∧ ¬ MonotoneInputs (revise r.2 false) := by
  have ne : ∃ x y : Bool, x ≠ y := ⟨false,true,Bool.false_ne_true⟩
  have row : ∃ e : Bool → Nat, ∀ x y, e x = e y → x = y := by
    refine ⟨fun b => if b then 1 else 0,?_⟩
    intro x y
    cases x <;> cases y <;> decide
  obtain ⟨r,f,d⟩ := (untied_independent false ne row).both
  have tied := (universal_iff_flat r.1).mp f false false true
  have split := (decisive_iff_no_ties false r.2).mp d false true
  refine ⟨r,f,d,fun s => Bool.false_ne_true (split ((s false false true).mp tied)),?_,?_⟩
  · intro cem
    exact Bool.false_ne_true ((decisive_iff_no_ties false r.1).mp
      ((revision_cem false r.1).mpr cem) false true tied)
  · intro h
    exact Bool.false_ne_true (split ((monotone_iff_flat false r.2).mp h false true))

-- probe: rank_local
example {W : Type} (w : W) (r : Rankings W)
    (same : ∀ x y, r.1 w x = r.1 w y ↔ r.2 w x = r.2 w y) :
    DecidesAt w r ↔ ∀ p, CEM (closest r.1) w p := by
  refine Iff.trans ?_ (revision_cem w r.1)
  exact (decisive_iff_no_ties w r.2).trans ((Iff.intro
    (fun h x y e => h x y ((same x y).mp e))
    (fun h x y e => h x y ((same x y).mpr e))).trans (decisive_iff_no_ties w r.1).symm)

-- probe: rank_flat
example {W : Type} (r : Rankings W) :
    (FlatReading r ↔ ∀ w, MonotoneInputs (revise r.2 w)) ↔
    ((∀ w x y, r.1 w x = r.1 w y) ↔ (∀ w x y, r.2 w x = r.2 w y)) :=
  iff_congr (universal_iff_flat r.1) (forall_congr' fun w => monotone_iff_flat w r.2)

-- probe: rank_size
example {W : Type} (w : W) :
    Independent FlatReading (DecidesAt w) ↔
      (∃ x y : W, x ≠ y) ∧ ∃ e : W → Nat, ∀ x y, e x = e y → x = y := by
  constructor
  · intro i
    obtain ⟨r,k,n⟩ := i.rightOnly
    refine ⟨?_,⟨r.2 w,(decisive_iff_no_ties w _).mp k⟩⟩
    apply Classical.byContradiction
    intro small
    apply n
    apply (universal_iff_flat r.1).mpr
    intro v x y
    exact congrArg (r.1 v) (Classical.byContradiction fun ne => small ⟨x,y,ne⟩)
  · exact fun h => untied_independent w h.1 h.2

end Rankings

section Content
open Language.Externalism Language.Character

-- probe: content_without_fixes
example : ∃ p : Pair, Internal p ∧ Twins p ∧ Determines p.extension p.meaning ∧
    ¬ Variation p ∧ ¬ Fixes p := by
  let p := pair (fun _ => false) id
  have i : Internal p := fun _ _ _ => rfl
  have t : Twins p := ⟨false,true,rfl,Bool.false_ne_true⟩
  exact ⟨p,i,t,fun _ _ _ => rfl,fun h => (variation_iff _).mp h i,
    fun f => twin_trilemma.impossible p i f t⟩

-- probe: content_without_reverse
example : ∃ p : Pair, Fixes p ∧ Variation p ∧ ¬ Twins p ∧
    ¬ Across (fun _ => ()) p ∧ ¬ Joint (fun _ => ()) p := by
  let p := pair id (fun _ => false)
  refine ⟨p, fun _ _ _ => rfl, ⟨false,true,rfl,Bool.false_ne_true⟩,?_,?_,?_⟩
  · rintro ⟨_,_,_,ne⟩
    exact ne rfl
  · rintro ⟨_,_,_,ne,_⟩
    exact ne rfl
  · exact fun h => Bool.false_ne_true (h false true rfl)

-- Restriction to duplicates suffices even when meanings differ at uses with different states.
-- probe: content_within_state
example {X I M E : Type} (p : Profile X I M E)
    (h : ∀ x y, p.state x = p.state y → (p.meaning x = p.meaning y ↔ p.extension x = p.extension y)) :
    Twins p ↔ Variation p := by
  constructor
  · rintro ⟨x,y,e,n⟩
    exact ⟨x,y,e,fun a => n ((h x y e).mp a)⟩
  · rintro ⟨x,y,e,n⟩
    exact ⟨x,y,e,fun a => n ((h x y e).mpr a)⟩

-- probe: term_rigidity
example {X I W D : Type} (state : X → I) (actual : X → W) (t : Term X W D)
    (rigid : RigidAtUse t) : Twins (lexical state actual t) → Variation (lexical state actual t) :=
  twins_variation ⟨_,rigid_fixes state actual t rigid⟩

-- probe: context_coverage
example : (∃ s : Sentence Unit Bool, Constant s ∧ AtUse (fun _ => true) s ∧ ¬ Everywhere s) ∧
    (∃ s : Sentence Bool Bool, AtUse id s ∧ ¬ Constant s ∧ ¬ Everywhere s) :=
  ⟨⟨fun _ w => w = true, fun _ _ => rfl,fun _ => rfl,fun h => Bool.false_ne_true (h () false)⟩,
    ⟨fun c w => w = c,fun _ => rfl,
      fun h => Bool.false_ne_true (Eq.mp (congrFun (h false true) false) rfl),
      fun h => Bool.false_ne_true (h true false)⟩⟩

end Content

section Borrowing
open Language.Transmission
variable {X D : Type}

-- probe: transmission_agents
example (h : History X D) (lenders : ∀ x y, h.borrows x y → ∃ d, Origin h x d) :
    Equivalent (Local h) (Inherits h) := by
  intro r
  refine ⟨propagation h r,fun k => ⟨fun x d a => k x d (.start a),?_⟩⟩
  intro x y e
  obtain ⟨d,a⟩ := lenders x y e
  exact (k y d (.pass a e)).trans (k x d a).symm

-- A lender with no origin must still agree with both recipients.
private def fork : History (Fin 3) Bool :=
  ⟨fun x d => x ≠ 0 ∧ d = decide (x = 1),fun x y => x = 0 ∧ y ≠ 0⟩

-- probe: transmission_rootless
example : Coherent fork ∧ ¬ (∃ r, Local fork r) := by
  have orig : ∀ x d, Origin fork x d → x ≠ 0 ∧ d = decide (x = 1) := by
    intro x d a
    induction a with
    | start b => exact b
    | pass _ e ih => exact (ih.1 e.1).elim
  refine ⟨fun x d e a b => (orig x d a).2.trans (orig x e b).2.symm,?_⟩
  rintro ⟨r,h⟩
  have one : r 1 = true := h.1 1 true ⟨by decide,rfl⟩
  have two : r 2 = false := h.1 2 false ⟨by decide,rfl⟩
  exact Bool.false_ne_true (two.symm.trans ((h.2 0 2 ⟨rfl,by decide⟩).trans
    ((h.2 0 1 ⟨rfl,by decide⟩).symm.trans one)))

-- probe: transmission_mismatch
example (h : History X D) (F : X → D → Prop) (root : Rooted h)
    (history : ∃ r, Local h r) (description : ∃ r, Identifies F r) :
    Conflict (Local h) (Identifies F) ↔ ∃ x d, Origin h x d ∧ ¬ F x d := by
  constructor
  · intro c
    obtain ⟨r,k⟩ := history
    obtain ⟨s,t⟩ := description
    apply Classical.byContradiction
    intro matchAll
    refine c.incompatible ⟨r,k,?_⟩
    intro x
    obtain ⟨d,hd⟩ := root x
    have f : F x d := Classical.byContradiction fun n => matchAll ⟨x,d,hd,n⟩
    rw [propagation _ _ k x d hd,(t x).2 d f]
    exact t x
  · rintro ⟨x,d,a,b⟩
    exact descriptive_conflict h F history description a b

-- probe: transmission_matching
example : Compatible (Local relay) (Identifies (fun _ d => d = false)) :=
  ⟨fun _ => false, ⟨fun _ _ h => h.2.symm,fun _ _ _ => rfl⟩,fun _ => ⟨rfl,fun _ e => e⟩⟩

-- probe: transmission_ambiguity
example : Rooted relay ∧ (∃ r, Local relay r) ∧
    (∀ x d, Origin relay x d → (fun (_ _ : Bool) => True) x d) ∧
    ¬ (∃ r, Identifies (fun (_ _ : Bool) => True) r) := by
  refine ⟨?_, ⟨fun _ => false,fun _ _ h => h.2.symm,fun _ _ _ => rfl⟩,fun _ _ _ => trivial,?_⟩
  · intro x
    cases x with
    | false => exact ⟨false,.start ⟨rfl,rfl⟩⟩
    | true => exact ⟨false,.pass (.start ⟨rfl,rfl⟩) ⟨rfl,rfl⟩⟩
  · rintro ⟨r,h⟩
    exact Bool.false_ne_true (((h false).2 false trivial).trans ((h false).2 true trivial).symm)

-- Delete one premise of descriptive_conflict at a time. At the same
-- use, a false description may also be a description of nothing.
-- probe: transmission_no_description
example : (∃ r, Local relay r) ∧ Origin relay true false ∧
    ¬ (fun (_ _ : Bool) => False) true false ∧
    ¬ (∃ r, Identifies (fun (_ _ : Bool) => False) r) :=
  ⟨⟨fun _ => false,fun _ _ h => h.2.symm,fun _ _ _ => rfl⟩,
    .pass (.start ⟨rfl,rfl⟩) ⟨rfl,rfl⟩,id,fun ⟨_,h⟩ => (h true).1⟩

-- probe: transmission_no_history
example : ∃ h : History Bool Bool, (∃ r, Identifies (fun x d : Bool => d = x) r) ∧
    Origin h true false ∧ ¬ (fun x d : Bool => d = x) true false ∧ ¬ (∃ r, Local h r) := by
  let h : History Bool Bool := ⟨fun _ _ => True,fun _ _ => False⟩
  refine ⟨h,⟨id,fun _ => ⟨rfl,fun _ e => e⟩⟩,.start trivial,Bool.false_ne_true,?_⟩
  rintro ⟨r,k⟩
  exact Bool.false_ne_true ((k.1 true false trivial).symm.trans (k.1 true true trivial))

-- probe: transmission_no_chain
example : ∃ h : History Bool Bool,
    Compatible (Local h) (Identifies (fun x d : Bool => d = x)) ∧
    ¬ (fun x d : Bool => d = x) true false ∧ ¬ Origin h true false := by
  let h : History Bool Bool := ⟨fun x d => d = x,fun _ _ => False⟩
  have a : Local h id := ⟨fun _ _ e => e.symm,fun _ _ e => e.elim⟩
  exact ⟨h,⟨id,a,fun _ => ⟨rfl,fun _ e => e⟩⟩,Bool.false_ne_true,
    fun e => Bool.false_ne_true (propagation _ _ a true false e).symm⟩

end Borrowing

section Standards
open Recognition Taste

-- probe: membership_exact
example {N : Type} (s : Recognition.System N) :
    Conflict (fun v => Equivalent v s.source) (fun v => Equivalent v (Incorporated s)) ↔
      Separates s.source s.qualifies := by
  constructor
  · intro c
    apply Classical.byContradiction
    intro none
    exact c.incompatible ⟨s.source,fun _ => Iff.rfl,
      (incorporation_iff s).mpr (fun n a => Classical.byContradiction fun h => none ⟨n,a,h⟩)⟩
  · exact incorporation_conflict

-- probe: pedigree_exact
example {N : Type} (s : Recognition.System N) :
    Strict (Incorporated s) s.source ↔
      (∃ n, Incorporated s n) ∧ Separates s.source s.qualifies := by
  constructor
  · intro h
    obtain ⟨n,a⟩ := h.converseFails
    exact ⟨h.witness,n,(exclusion_iff s n).mp a⟩
  · exact fun h => pedigree_strict h.1 h.2

-- probe: authority_exact
example {N : Type} (s : Recognition.System N) (n : N) :
    Equivalent (fun c => Required s c n) (fun c => c.collateral n ∧ ¬ c.barred n) ↔
      ¬ Authority s n :=
  ⟨fun h a => ((h ⟨fun _ => False,fun _ => False⟩).mp ⟨.inl a,id⟩).1,
    fun no _ => ⟨fun h => ⟨h.1.resolve_left no,h.2⟩,fun h => ⟨.inr h.1,h.2⟩⟩⟩

-- probe: verdict_exact
example {J V : Type} (r : J → V) (v : V) :
    Conflict (fun j => j = r) (fun j => ∀ i, j i = v) ↔ ∃ i, r i ≠ v := by
  constructor
  · intro h
    exact Classical.byContradiction fun n =>
      h.incompatible ⟨r,rfl,fun i => Classical.byContradiction fun ne => n ⟨i,ne⟩⟩
  · rintro ⟨i,ne⟩
    exact ⟨⟨r,rfl⟩, ⟨fun _ => v,fun _ => rfl⟩,fun ⟨_,e,h⟩ => ne (e ▸ h i)⟩

-- probe: consensus_exact
example {J F : Type} (d : J → F) :
    Equivalent (fun v : J → F => Determines d v) Agrees ↔ Agrees d :=
  ⟨fun h => (h d).mp (Determines.refl d),consensus_iff d⟩

-- probe: anchor_exact
example {J : Type} (q : J → Prop) (i : J) :
    Equivalent (Among (V := Prop) q) (fun v => ∀ j, q j → v j = v i) ↔
      ((∃ j, q j) → q i) := by
  constructor
  · rintro h ⟨j,a⟩
    exact Eq.mp ((h q).mp (fun _ _ x y => propext ⟨fun _ => y, fun _ => x⟩) j a) a
  · intro anchor v
    exact ⟨fun h j a => h _ _ a (anchor ⟨j,a⟩),fun h j k b c => (h j b).trans (h k c).symm⟩

end Standards

section Alternatives
open Language.Implicature
variable {W : Type}

-- probe: quantity_filter
example (p : Intension W) (small large : Intension W → Prop) :
    Implies (Choice p large) (Choice p small) ↔
    ∀ q, small q → Stronger p q → large q := by
  constructor
  · intro h q a strong
    apply Classical.byContradiction
    intro missing
    let allow := fun u => u = p ∨ u = q
    have ok : Choice p large allow := by
      refine ⟨.inl rfl,?_⟩
      rintro u b k (rfl|rfl)
      · exact k.2 k.1
      · exact missing b
    exact (h allow ok).2 q a strong (.inr rfl)
  · exact fun inc _ ok => ⟨ok.1,fun q a k => ok.2 q (inc q a k) k⟩

-- probe: quantity_singleton
example (p q : Intension W) :
    Equivalent (Choice p (fun u => u = q)) (fun a => a p ∧ ¬ a q) ↔ Stronger p q := by
  refine ⟨?_,singleton_iff⟩
  intro h
  apply Classical.byContradiction
  intro no
  have ok : Choice p (fun u => u = q) (fun _ => True) := by
    refine ⟨trivial,?_⟩
    rintro _ rfl k _
    exact no k
  exact ((h _).mp ok).2 trivial

-- probe: quantity_settled
example (p q : Intension W) :
    Equivalent (fun s => Choice p (fun u => u = q) (Believes s) ∧ Settled q s)
      (fun s => Believes s p ∧ Strong q s) ↔
      Stronger p q ∨ ¬ (∃ w, p w ∧ q w) := by
  constructor
  · intro h
    rcases Classical.em (Stronger p q) with a|a
    · exact .inl a
    right
    rintro ⟨w,b,c⟩
    have ok : Choice p (fun u => u = q) (Believes (certain w)) := by
      refine ⟨?_,?_⟩
      · rintro _ rfl
        exact b
      · rintro _ rfl k _
        exact a k
    have yes : Believes (certain w) q := by rintro _ rfl; exact c
    exact ((h _).mp ⟨ok,.inl yes⟩).2 w rfl c
  · rintro (k|dis)
    · exact quantity_iff k
    intro s
    constructor
    · exact fun h => ⟨h.1.1,fun w a b => dis ⟨w,h.1.1 w a,b⟩⟩
    · rintro ⟨a,b⟩
      refine ⟨⟨a,?_⟩,.inr b⟩
      rintro _ rfl _
      exact strong_weak _ s b

-- probe: quantity_strict
example (p q : Intension W) :
    Strict (fun s => Choice p (fun u => u = q) (Believes s))
      (fun s => Choice p (fun _ => False) (Believes s)) ↔
      Stronger p q ∧ ∃ w, q w := by
  constructor
  · intro h
    obtain ⟨s,ok,no⟩ := h.converseFails
    apply Classical.byContradiction
    intro failure
    apply no
    refine ⟨ok.1,?_⟩
    rintro _ rfl k yes
    obtain ⟨w,a⟩ := s.inhabited
    exact failure ⟨k,w,yes w a⟩
  · exact fun h => relevance_strict h.1 h.2

end Alternatives

section Languages
open Language

-- probe: description_domain
example (D : Type) :
    Strict (fun I => Monadic.holds D I (Monadic.description true false true))
      (fun I => Monadic.holds D I (.neg (Monadic.description true false false))) ↔ Nonempty D := by
  constructor
  · intro h
    obtain ⟨I,k⟩ := h.witness
    obtain ⟨d,_⟩ := (Monadic.narrow_iff _ _ I).mp k
    exact ⟨d⟩
  · intro h
    exact Monadic.narrow_strict D

-- probe: material_exact
example {S : Type} (m : MaterialInference.Practice S) (Γ Δ : S → Prop) :
    Implies (m.gives Γ) (m.gives Δ) ↔ Implies Γ (m.gives Δ) :=
  ⟨fun h p a => h p (m.includePremise Γ p a),m.compose Δ Γ⟩

-- A preorder has opposing one-way material licenses to those of its semantics.
-- The classes of mutually licensed sentences still coincide with truth classes.
private def upward : InferentialRole.Practice Bool :=
  InferentialRole.semantic (fun b (_ : Unit) => b = true)

private def inverted (b : Bool) (_ : Unit) := b = false

-- probe: role_one_way
example : Equivalent (InferentialRole.SameRole upward) (InferentialRole.SameTruth inverted) ∧
    ¬ InferentialRole.Sound upward inverted ∧ ¬ InferentialRole.Complete upward inverted := by
  refine ⟨?_,?_,?_⟩
  · rintro ⟨x,y⟩
    rw [InferentialRole.role_iff]
    cases x <;> cases y <;>
      simp [InferentialRole.Mutual,upward,InferentialRole.semantic,Entails,
        InferentialRole.SameTruth,Equivalent,inverted]
  · intro h
    exact Bool.false_ne_true (h false true (fun _ a => (Bool.false_ne_true a).elim) () rfl).symm
  · intro h
    exact Bool.false_ne_true (h true false (fun _ a => (Bool.false_ne_true a.symm).elim) () rfl)

open SpeechActs in
-- probe: speaker_alignment
example {W : Type} (m : Gettier.Model W) (s : Situation W) :
    Equivalent (fun p => Felicitous s ⟨.assertion,p⟩) (BeliefTest m s.actual) ↔
    s.believes = BeliefTest m s.actual :=
  ⟨fun h => funext fun p => propext
    ⟨fun b => (h p).mp ⟨trivial,trivial,b⟩,fun b => ((h p).mpr b).2.2⟩,
    belief_felicity m s⟩

end Languages

section Gaps
open Truth ManyValued SemanticSupport Vagueness

-- probe: support_glut
example {X : Type} (s : X → Value) :
    Equivalent (fun x => Liar (s x)) (fun x => Gap (s x)) ↔ ∀ x, Allows .k3 (s x) :=
  ⟨fun h x g => ((h x).mp ((solutions _).mpr (.inr g))).1 g.1,consistent_fixed s⟩

-- probe: support_empty
example (W : Type) :
    Equivalent (Borderline (W := W)) (fun p => Liar (support p)) ↔ Nonempty W := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro empty
    let p : Intension W := fun _ => True
    have g : Glut (support p) := ⟨fun _ => trivial,fun w _ => empty ⟨w⟩⟩
    obtain ⟨⟨w,_⟩,_⟩ := (h p).mpr ((solutions _).mpr (.inr g))
    exact empty ⟨w⟩
  · intro h
    exact borderline_fixed

-- probe: sorites_length
example (n : Nat) :
    MinimalConflict (fun _ => True) (tripleFamily (fun p : Nat → Prop => p 0)
      (fun p => ¬ p n) (Tolerant n)) ↔ 0 < n := by
  constructor
  · intro h
    obtain ⟨p,a,b⟩ := (trilemma_iff_minimalConflict.mpr h).pq
    exact Nat.pos_of_ne_zero fun e => b (e ▸ a)
  · exact sorites_minimal n

-- probe: sorites_step
example (n k : Nat) (hk : k < n) :
    ∃ p : Nat → Prop, p 0 ∧ ¬ p n ∧ ¬ p (k+1) ∧ p k ∧
      ∀ i, i < n → i ≠ k → p i → p (i+1) := by
  refine ⟨fun i => i ≤ k,Nat.zero_le _,Nat.not_le_of_lt hk,Nat.not_succ_le_self _,
    Nat.le_refl _,?_⟩
  intro i _ ne h
  exact Nat.lt_of_le_of_ne h ne

end Gaps

section Games
open FormalGame Semantics
variable {S M : Type}

-- probe: game_local
example (sat : Satisfaction S M) (d : Calculus S) (bot : S)
    (falseAt : ∀ m, ¬ sat m bot) :
    Implies (Satisfiable sat) (Consistent d bot) ↔
      ∀ Γ, d Γ bot → Consequence sat Γ bot :=
  ⟨fun h Γ a m b => (h Γ ⟨m,b⟩ a).elim,fun k _ ⟨m,b⟩ a => falseAt m (k _ a _ b)⟩

-- To test necessity use the game that refutes just the unsatisfiable theories.
-- probe: game_refutation
example (sat : Satisfaction S M) (bot : S) :
    Equivalent (fun d => Implies (Consistent d bot) (Satisfiable sat))
      (fun d => ∀ Γ, Consequence sat Γ bot → d Γ bot) ↔ ∀ m, ¬ sat m bot := by
  refine ⟨?_,refutation_iff sat bot⟩
  intro h m yes
  let d : Calculus S := fun Γ _ => ¬ Satisfiable sat Γ
  have ok : Implies (Consistent d bot) (Satisfiable sat) :=
    fun _ c => Classical.byContradiction c
  exact (h d).mp ok (fun p => p = bot) (fun _ a => a bot rfl)
    ⟨m,fun _ e => e.symm ▸ yes⟩

-- probe: game_true_bot
example : ∃ (sat : Satisfaction Unit Unit) (d : Calculus Unit),
    Sound sat d ∧ Separates (Satisfiable sat) (Consistent d ()) :=
  ⟨fun _ _ => True,fun _ _ => True,fun _ _ _ _ _ => trivial,
    fun _ => False,⟨(),fun _ _ => trivial⟩,fun k => k trivial⟩

-- probe: game_unsound
example : ∃ (sat : Satisfaction Unit Unit) (d : Calculus Unit),
    (∀ m, ¬ sat m ()) ∧ Separates (Satisfiable sat) (Consistent d ()) :=
  ⟨fun _ _ => False,fun _ _ => True,fun _ => id,
    fun _ => False,⟨(),fun _ a => a⟩,fun k => k trivial⟩

end Games

section Reliability
open MathAccess

-- probe: explanatory_scope
example :
    Trilemma (fun p : Practice Unit Bool => Platonism p.objects ∧ p.justified) Demand Barrier := by
  obtain ⟨⟨a,x,y⟩,⟨b,z,u⟩,⟨c,v,w⟩,_⟩ := explanatory_trilemma
  exact ⟨⟨a.val,x,y⟩,⟨b.val,z,u⟩,⟨c.val,v,w⟩,fun _ h d e => e h.1 (d h.2)⟩

-- probe: undercut_free
example {D S : Type} (p : Practice D S) (d : Demand p) (b : Barrier p) :
    Platonism p.objects → ¬ p.justified :=
  fun a j => b a (d j)

end Reliability

section Defaults
open Defeasible BeliefRevision

-- Choosing only when the input determines one world preserves success
-- and rational monotonicity but can leave a nonempty union unrepresented.
private def alone : Change Bool := fun p x => p x ∧ ∀ y, p y → y = x

-- probe: selection_void
example : Success alone ∧ Rational alone ∧ ¬ Cautious alone ∧ ¬ Disjunctive alone := by
  let p : Intension Bool := fun x => x = false
  let q : Intension Bool := fun x => x = true
  let u : Intension Bool := fun x => p x ∨ q x
  have no : Accept alone u (fun _ => False) := by
    intro x h
    exact Bool.false_ne_true ((h.2 false (.inl rfl)).trans (h.2 true (.inr rfl)).symm)
  refine ⟨fun _ _ h => h.1,?_,?_,?_⟩
  · intro a b c live ok x e
    obtain ⟨y,h,_⟩ := (compatible_iff _ _ _).mp live
    exact ok x ((h.2 _ e.1.1).symm ▸ h)
  · intro h
    exact h u p (fun _ => False) (fun x a => (no x a).elim) no false
      ⟨⟨.inl rfl,rfl⟩,fun _ e => e.2⟩
  · intro h
    exact (h p q _ no).elim (fun a => a false ⟨rfl,fun _ e => e⟩)
      (fun a => a true ⟨rfl,fun _ e => e⟩)

-- Cumulativity can stand in for nonempty choice in the union argument.
-- probe: cumulative_void
example {W : Type} (s : Change W) (ok : Success s) (cum : Cumulative s)
    (rat : Rational s) : Disjunctive s := by
  intro p q c a
  let u : Intension W := fun x => p x ∨ q x
  have choose (v : Intension W) (e : Entails v u)
      (live : ∃ x, expand (s u) v x) : Accept s v c := by
    have same : expand u v = v :=
      funext fun x => propext ⟨And.right,fun b => ⟨e x b,b⟩⟩
    exact same ▸ rat u v c ((compatible_iff ..).mpr live) a
  rcases Classical.em (∃ x, s u x) with ⟨x,b⟩|empty
  · rcases ok u x b with d|d
    · exact .inl (choose p (fun _ => Or.inl) ⟨x,b,d⟩)
    · exact .inr (choose q (fun _ => Or.inr) ⟨x,b,d⟩)
  · left
    have same : expand u p = p :=
      funext fun x => propext ⟨And.right,fun b => ⟨.inl b,b⟩⟩
    have h := cum u p (fun x e => (empty ⟨x,e⟩).elim)
    rw [same] at h
    exact fun x b => a x (h ▸ b)

-- probe: unrestricted_monotonicity
example : Strict (Monotone (W := Option Bool)) Rational := by
  obtain ⟨_,⟨s,h,n⟩,⟨t,m⟩⟩ := monotone_strict
  exact ⟨fun _ k p q c _ => k p (expand p q) c (fun _ e => e.1),
    ⟨s.val,h,n⟩,⟨t.val,m⟩⟩

-- probe: selection_survival
example {W : Type} (s : Change W)
    (survive : ∀ p q, (∃ x, s (expand p q) x) → ∃ x, s p x)
    (rat : Rational s) : Cautious s := by
  intro p q c accepts ok x e
  obtain ⟨u,b⟩ := survive p q ⟨x,e⟩
  exact rat p q c (fun n => n u b (accepts _ b)) ok x e

-- probe: survival_necessary
example {W : Type} (s : Change W) (h : Cautious s) (p q : Intension W)
    (e : ∃ x, s (expand p q) x) : ∃ x, s p x := by
  apply Classical.byContradiction
  intro n
  obtain ⟨x,k⟩ := e
  exact h p q (fun _ => False) (fun y a => (n ⟨y,a⟩).elim)
    (fun y a => n ⟨y,a⟩) x k

-- Without success the selected point might lie outside the union. The
-- language allows a restriction that retains it and cuts the union down to q.
-- probe: disjunction_survival
example {W : Type} (s : Change W)
    (survive : ∀ p q, (∃ x, s (expand p q) x) → ∃ x, s p x)
    (rat : Rational s) : Disjunctive s := by
  intro p q c a
  let u : Intension W := fun x => p x ∨ q x
  have choose (v f : Intension W) (same : expand u f = v) (live : ∃ x, expand (s u) f x) :
      Accept s v c := by
    have k := rat u f c ((compatible_iff ..).mpr live) a
    rwa [same] at k
  have first : expand u p = p :=
    funext fun x => propext ⟨And.right,fun h => ⟨.inl h,h⟩⟩
  rcases Classical.em (∃ x, s u x) with ⟨x,b⟩|empty
  · rcases Classical.em (p x) with d|d
    · exact .inl (choose p p first ⟨x,b,d⟩)
    · have other : expand u (fun y => ¬ p y ∨ q y) = q := by
        funext y
        apply propext
        exact ⟨fun h => h.2.elim (fun no => h.1.resolve_left no) id,
          fun e => ⟨.inr e,.inr e⟩⟩
      exact .inr (choose q _ other ⟨x,b,.inl d⟩)
  · left
    intro x b
    exact (empty (survive u p ⟨x,first.symm ▸ b⟩)).elim

-- The example violating success still satisfies survival and rationality.
-- probe: selection_outside
example : ∃ s : Change Bool, ¬ Success s ∧ Rational s ∧
    ∀ p q, (∃ x, s (expand p q) x) → ∃ x, s p x :=
  ⟨fun _ x => x = false,fun h => h (fun _ => False) false rfl,
    fun _ _ _ _ a => a, fun _ _ _ => ⟨false,rfl⟩⟩

end Defaults

section Collapse
open Epistemology RestrictedFitch

-- The interchange frame lets every truth be known at the other world.
-- probe: collapse_cycle
example : ∃ R : Relation Bool, Knowable R (Box R) ∧ ¬ Omniscient (Box R) := by
  refine ⟨fun x y => y = !x,?_,?_⟩
  · intro p x a
    refine ⟨!x,rfl,?_⟩
    rintro _ rfl
    exact (Bool.not_not x).symm ▸ a
  · exact fun h => Bool.false_ne_true (h (fun x => x = true) true rfl false rfl)

-- probe: collapse_dead
example : ∃ R : Relation Unit, Omniscient (Box R) ∧ ¬ Knowable R (Box R) := by
  refine ⟨fun _ _ => False,fun _ _ _ _ e => e.elim,?_⟩
  intro h
  obtain ⟨_,e,_⟩ := h (fun _ => True) () trivial
  exact e

-- probe: closure_local
example {W : Type} (M : Relation W) (K : Operator W) (P : Intension W → Prop)
    (closed : Closed P K)
    (moore : ∀ p, P p → ∀ v, ¬ K (fun u => p u ∧ ¬ K p u) v)
    (stay : ∀ p, P p → ∀ v, p v → ∃ u, M v u ∧ p u) :
    Possible P M K ↔ Actual P K := by
  constructor
  · intro h p a v b
    apply Classical.byContradiction
    intro n
    obtain ⟨u,_,k⟩ := h _ (closed _ a) v ⟨b,n⟩
    exact moore p a u k
  · intro h p a v b
    obtain ⟨u,e,c⟩ := stay p a v b
    exact ⟨u,e,h p a u c⟩

-- probe: restricted_all
example : Strict (fun r : Relation State => Knowable (fun _ _ => True) (Box r))
    (fun r => Possible Factual (fun _ _ => True) (Box r)) := by
  obtain ⟨_,⟨r,h,n⟩,⟨s,k⟩⟩ := restricted_strict
  exact ⟨fun _ yes p _ => yes p,⟨r.val,h,n⟩,⟨s.val,k⟩⟩

-- probe: closure_dead
example : ∃ P : Intension Unit → Prop, Closed P id ∧ Actual P id ∧
    ¬ Possible P (fun _ _ => False) id := by
  refine ⟨fun _ => True,fun _ _ => trivial,fun _ _ _ => id,?_⟩
  intro h
  obtain ⟨_,e,_⟩ := h (fun _ => True) trivial () trivial
  exact e

end Collapse

section Modalities
open Modal

-- probe: replay_exact
example {A : Type} (Γ Δ : Formula A → Prop) :
    Implies (Provable Γ) (Provable Δ) ↔ Implies Γ (Provable Δ) :=
  ⟨fun h p a => h p (.ax a),replay⟩

-- Either half of the frame separation test alone can hold with identical systems.
-- probe: frame_split
example : (∃ R : Relation Unit, Validates Unit .s4 R) ∧
    (∃ R : Relation Unit, ¬ Validates Unit .s4 R) ∧
    ¬ Separates (derives (A := Unit) .s4) (derives .s4) := by
  refine ⟨⟨Eq,(s4_frames () _).mpr ⟨fun _ => rfl,fun _ _ _ => Eq.trans⟩⟩,
    ⟨fun _ _ => False,fun h => ((s4_frames () _).mp h).refl ()⟩,?_⟩
  rintro ⟨_,h,n⟩
  exact n h

private def dead : Modal.Model Unit Unit := ⟨fun _ _ => False,fun _ _ => True⟩
private def loop : Modal.Model Unit Unit := ⟨fun _ _ => True,fun _ _ => True⟩

-- Valuations agree under identity. In one direction only forth holds,
-- in the other only back. Box falsity detects the change in both directions.
-- probe: bounded_direction
example : (∀ a x, dead.valuation a x ↔ loop.valuation a x) ∧
    (∀ x y, dead.access x y → loop.access x y) ∧
    (∀ x y, dead.access x y → ∃ u, loop.access x u ∧ u = y) ∧
    global Unit dead (.box .bot) ∧ ¬ global Unit loop (.box .bot) ∧
    global Unit loop (.imp (.box .bot) .bot) ∧ ¬ global Unit dead (.imp (.box .bot) .bot) :=
  ⟨fun _ _ => Iff.rfl,fun _ _ _ => trivial,fun _ _ e => e.elim,fun _ _ e => e,
    fun h => h () () trivial, fun _ h => h () trivial,fun h => h () (fun _ e => e)⟩

-- A bounded inclusion can miss a duplicate component without separating truths.
-- probe: bounded_duplicate
example : ∃ (m : Modal.Model Unit Unit) (n : Modal.Model Unit Bool) (f : Unit → Bool),
    BoundedMap m n f ∧ (∃ v, ∀ w, f w ≠ v) ∧ Equivalent (global Unit m) (global Bool n) := by
  let n : Modal.Model Unit Bool := ⟨fun _ _ => False,fun _ _ => True⟩
  have h : BoundedMap n dead (fun _ => ()) :=
    ⟨fun _ _ => Iff.rfl,fun _ _ e => e,fun _ _ e => e.elim⟩
  exact ⟨dead,n,fun _ => false,⟨fun _ _ => Iff.rfl,fun _ _ e => e,fun _ _ e => e.elim⟩,
    ⟨true,fun _ => Bool.false_ne_true⟩,fun p => (h.global_iff (fun _ => ⟨false,rfl⟩) p).symm⟩

end Modalities

section Quantification
open Quantified Frame

-- A return path for each edge is exact, even with only one possible object.
-- probe: barcan_return
example {W D : Type} [Nonempty D] (R : Relation W) :
    Equivalent (Barcan (D := D) R) (ConverseBarcan R) ↔
      ∀ x y, R x y → Reach R y x :=
  equivalence_iff_return R

-- probe: barcan_cycle
example : ∃ R : Relation (Fin 3), ¬ Frame.Symmetric R ∧ ∀ x y, R x y → Reach R y x := by
  let r : Relation (Fin 3) := fun x y =>
    (x = 0 ∧ y = 1) ∨ (x = 1 ∧ y = 2) ∨ (x = 2 ∧ y = 0)
  refine ⟨r,fun h => (show ¬ r 1 0 by decide) (h 0 1 (by decide)),?_⟩
  rintro x y (⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩)
  · exact .step (.step .start (show r 1 2 by decide)) (by decide)
  · exact .step (.step .start (show r 2 0 by decide)) (by decide)
  · exact .step (.step .start (show r 0 1 by decide)) (by decide)

end Quantification

section Values
open ManyValued

-- probe: matrix_exact
example (L M : Logic) :
    Implies (Consequence (A := Bool) L) (Consequence M) ↔ Implies (Allows M) (Allows L) := by
  refine ⟨?_,restrict_values⟩
  intro inc
  have noGlut (h : Implies (Allows L) NoGlut) : Implies (Allows M) NoGlut :=
    (explosion_iff M).mp fun p q => inc _ ((explosion_iff L).mpr h p q)
  have noGap (h : Implies (Allows L) NoGap) : Implies (Allows M) NoGap :=
    (excludedMiddle_iff M).mp fun p => inc _ ((excludedMiddle_iff L).mpr h p)
  cases L with
  | classical => exact fun v a => ⟨noGlut (fun _ h => h.1) v a,noGap (fun _ h => h.2) v a⟩
  | k3 => exact noGlut (fun _ h => h)
  | lp => exact noGap (fun _ h => h)
  | fde => exact fun _ _ => trivial

end Values

section TranslationTests
open Semantics Semantics.Translation

-- The deletion removes a single source model, leaving the language fixed.
-- probe: isolation_deletion
example {S M : Type} (s : Satisfaction S M) (Γ : Theory S) :
    Isolates s Γ ↔ ∀ m, Models s Γ m →
      ∃ p, Consequence (fun a : {x : M // x ≠ m} => s a.val) Γ p ∧ ¬ Consequence s Γ p := by
  constructor
  · intro h m a
    obtain ⟨p,n,only⟩ := h m a
    exact ⟨p,fun x b => Classical.byContradiction fun bad => x.property (only _ b bad),
      fun k => n (k m a)⟩
  · intro h m a
    obtain ⟨p,c,k⟩ := h m a
    have only : ∀ x, Models s Γ x → ¬ s x p → x = m :=
      fun x b n => Classical.byContradiction fun ne => n (c ⟨x,ne⟩ b)
    refine ⟨p,?_,only⟩
    intro g
    apply k
    intro x b
    exact Classical.byContradiction fun n => n ((only x b n).symm ▸ g)

end TranslationTests

section Temporal
open Tense TemporalOntology

-- One possible individual, placed at a specified date, tests the converse.
-- probe: tense_exact
example {T : Type} (r : Relation T) :
    Implies (WithinTense (D := Unit) r) Eternalism ↔ ∀ t u, Time.Comparable r t u := by
  refine ⟨?_,fun h m => (eternal_iff h m).mp⟩
  intro h t u
  apply h (isolated r u) _ t () ⟨u,rfl⟩
  intro x _
  constructor
  · rintro (eq|f|p)
    · exact .inr (.inl eq)
    · exact .inr (.inr ⟨u,f,rfl⟩)
    · exact .inl ⟨u,p,rfl⟩
  · rintro (⟨v,p,a⟩|a|⟨v,f,a⟩)
    · exact .inr (.inr ((show v = u from a) ▸ p))
    · exact .inl a
    · exact .inr (.inl ((show v = u from a) ▸ f))

-- probe: linearity_free
example : Independent (LinF (T := Fin 4)) (fun r => LinF (reverse r)) := by
  obtain ⟨⟨⟨a,p,q⟩,⟨b,i,j⟩⟩,⟨c,f,g⟩,⟨d,u,v⟩⟩ := linearities
  exact ⟨⟨⟨a.val,p,q⟩,⟨b.val,i,j⟩⟩,⟨c.val,f,g⟩,⟨d.val,u,v⟩⟩

end Temporal

section Consequents
open Counterfactual

-- One positive test can be enough. No admitted test must name the negative singleton.
-- probe: cem_separating
example (w : Bool) (p : Intension Bool) :
    let test : Unit → Intension Bool := fun _ z => z = true
    Equivalent (fun s => CEM s w p) (fun s => CEMFor test s w p) := by
  intro test
  apply cemFor_equivalent
  intro x y same
  have h : (x = true) ↔ (y = true) := Iff.of_eq (congrFun same ())
  cases x <;> cases y <;> simp_all

-- The same fixed input allows a tie once the test is constant.
-- probe: cem_constant
example (w : Bool) (p : Intension Bool) :
    let test : Unit → Intension Bool := fun _ _ => True
    Strict (fun s => CEM s w p) (fun s => CEMFor test s w p) := by
  intro test
  exact cemFor_strict test w p (Determines.refute (x := false) (y := true) rfl Bool.false_ne_true)

-- With a singleton antecedent, requiring success restores the lost converse
-- even though the constant test still cannot distinguish the two worlds.
-- probe: cem_success
example (w : Bool) :
    let test : Unit → Intension Bool := fun _ _ => True
    let p : Intension Bool := fun z => z = true
    ∀ s : Selection Bool, (∀ u q z, s u q z → q z) → CEMFor test s w p → CEM s w p := by
  intro test p
  exact (cemFor_success_iff test w p).mpr (fun _ _ hx hy _ => hx.trans hy.symm)

-- Success does not entail existence. With an impossible antecedent it
-- precludes the witness required by Single.
-- probe: cem_success_impossible
example (s : Selection Bool) (success : ∀ u q z, s u q z → q z) :
    CEM s false (fun _ => False) ∧ ¬ Single false (fun _ => False) s := by
  refine ⟨(cem_iff_atMostOne _ _ _).mpr ?_, ?_⟩
  · exact fun _ _ hx _ => (success _ _ _ hx).elim
  · exact fun ⟨_,h,_⟩ => success _ _ _ h

end Consequents

end PhilLibTest.LogicLimits
