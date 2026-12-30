import PhilLib

/-! Local sensitivity tests for assumptions carried by definitions, fields and model choices.
The variants test particular directions or witnesses. They do not assert global minimality. -/

namespace PhilLibTest.HiddenFrames
open PhilLib

section
open Semantics Semantics.Translation

-- Even a language that distinguishes all three points cannot refute anything at none.
-- probe: hf_isolation
example : ¬ Isolates twoLetters (fun _ => False) := by
  intro h
  obtain ⟨_, n, _⟩ := h none (fun _ a => a.elim)
  exact n trivial

-- Add one translated premise to a fresh extension. Interpretation survives, reflection fails.
-- probe: hf_extra_axiom
example :
    let f := Modal.fresh Unit Unit
    let Δ := fun p => p = f.sentence (.atom ())
    f.Interprets (fun _ => False) Δ ∧ ¬ f.Conservative (fun _ => False) Δ := by
  exact ⟨fun _ _ _ e => e.elim, fun h =>
    (h (.atom ())).mpr (fun _ m => m _ rfl) ⟨fun _ _ => False, fun _ _ => False⟩
      (fun _ a => a.elim) ()⟩

-- With identical dead ends, missing a second copy changes no global formula.
-- On a singleton any locally true premise is already global.
-- probe: hf_one_world
example (p : Modal.Formula Unit) :
    (Modal.global Bool ⟨fun _ _ => False, fun _ _ => True⟩ p ↔
     Modal.global Unit ⟨fun _ _ => False, fun _ _ => True⟩ p) ∧
    (∀ m : Modal.Model Unit Unit, Modal.localTruth Unit (m, ()) p → Modal.global Unit m p) := by
  let m : Modal.Model Unit Bool := ⟨fun _ _ => False, fun _ _ => True⟩
  let n : Modal.Model Unit Unit := ⟨fun _ _ => False, fun _ _ => True⟩
  have b : Modal.BoundedMap m n (fun _ => ()) :=
    ⟨fun _ _ => Iff.rfl, fun _ _ a => a, fun _ _ a => a.elim⟩
  exact ⟨⟨fun h _ => (b.local_iff p true).mp (h true),
    fun h w => (b.local_iff p w).mpr (h ())⟩, fun _ h _ => h⟩
end

section
open Counterfactual

-- Requiring all and only antecedent worlds validates both extensions, including on tied rows.
-- probe: hf_selection
example (W : Type) :
    let s : Selection W := fun _ p => p
    CK.Validates Bool .id s ∧ CK.Validates Bool .mp s :=
  ⟨(CK.id_iff true _).mpr (fun _ _ _ h => h), (CK.mp_iff _).mpr (fun _ _ h => h)⟩

-- A uniform tie keeps conditional detachment but defeats the converse from actual truth.
-- probe: hf_ties
example :
    let r := fun _ _ : Bool => 0
    let c : Case Bool := ⟨true, fun _ => True, fun v => v = true⟩
    CK.Validates Bool .mp (closest r) ∧ Material c ∧ ¬ Ranked r c :=
  ⟨(CK.ranked_mp _).mpr (fun _ _ => Nat.le_refl _), fun _ => rfl,
    fun h => Bool.false_ne_true (h false ⟨trivial, fun _ _ => Nat.le_refl _⟩)⟩

-- Drop ranking altogether. Local success on the chosen row suffices.
-- probe: hf_unranked
example {W : Type} (s : Selection W) (c : Case W)
    (h : ∀ u, s c.point c.antecedent u → c.antecedent u) (a : Universal c) :
    Would s c.antecedent c.consequent c.point := fun u e => a u (h u e)

-- A two-point nonconstant row hides a counterexample that reappears after flattening.
-- probe: hf_flat
example :
    let c : Case Bool := ⟨false, fun _ => True, fun x => x = false⟩
    Ranked (fun _ x => if x then 1 else 0) c ∧ ¬ Ranked (fun _ _ => 0) c := by
  refine ⟨fun v h => ?_, fun h => Bool.false_ne_true
    (h true ⟨trivial, fun _ _ => Nat.le_refl _⟩).symm⟩
  have := h.2 false trivial
  cases v <;> simp_all

-- One nonactual antecedent suffices for both gaps with the material conditional.
-- probe: hf_vacuous
example :
    let c : Case Bool := ⟨false, fun x => x = true, fun _ => False⟩
    Material c ∧ ¬ Universal c ∧ ¬ Ranked (fun _ _ => 0) c :=
  ⟨Bool.false_ne_true, fun h => h true rfl,
    fun h => h true ⟨rfl, fun _ _ => Nat.le_refl _⟩⟩

-- Success and existence still permit two distinguishable selections.
-- probe: hf_double
example :
    let s : Selection Bool := fun _ p => p
    CK.Success s ∧ (∃ u, s false (fun _ => True) u) ∧ ¬ CEM s false (fun _ => True) :=
  ⟨fun _ _ _ a => a, ⟨true, trivial⟩, fun h =>
    (h (fun v => v = true)).elim (fun a => Bool.false_ne_true (a false trivial))
      (fun a => a true trivial rfl)⟩

-- Even for a true antecedent the empty row accepts falsity and satisfies excluded middle.
-- probe: hf_empty_row
example :
    let s : Selection Unit := fun _ _ _ => False
    Defeasible.Accept (s ()) (fun _ => True) (fun _ => False) ∧
    CEM s () (fun _ => True) ∧ ¬ Single () (fun _ => True) s :=
  ⟨fun _ a => a, fun _ => .inl (fun _ a => a.elim), fun ⟨_, a, _⟩ => a⟩

-- Constant all-world output is cumulative and monotone while violating revision success.
-- probe: hf_unresponsive
example :
    let s : BeliefRevision.Change Unit := fun _ _ => True
    Defeasible.Cumulative s ∧ Defeasible.Monotone s ∧ ¬ BeliefRevision.Success s :=
  ⟨fun _ _ _ => rfl, fun _ _ _ _ h => h, fun h => h (fun _ => False) () trivial⟩
end

section
open Closeness

-- Equality is reflexive and transitive. A good cutoff need not beat an incomparable bad point.
-- probe: hf_incomparable
example :
    let q := fun x : Bool => x = true
    (∃ u, ∀ v, v = u → q v) ∧ ¬ ∃ u, q u ∧ ∀ v, ¬ q v → u = v := by
  refine ⟨⟨true, fun _ h => h⟩, ?_⟩
  rintro ⟨_, rfl, h⟩
  exact Bool.false_ne_true (h false Bool.false_ne_true).symm

-- Retain only the cutoff clause and the defining comparison for a least point.
-- probe: hf_loose_minimum
example {W : Type} (r : Relation W) (p q : Intension W)
    (s : ∃ u, p u ∧ ∀ v, p v → r v u → q v) :
    ∀ v, p v → (∀ u, p u → r v u) → q v := by
  obtain ⟨u, a, b⟩ := s
  exact fun v h k => b v h (k u a)

-- Restrict change to a finite initial segment. Its last index is attained in the same order.
-- probe: hf_bounded_change
example (k : Nat) : Limit approach (fun x => ∃ n, n ≤ k ∧ x = some n) := by
  refine fun _ => ⟨some k, ⟨k, Nat.le_refl _, rfl⟩, ?_⟩
  rintro _ ⟨n, e, rfl⟩
  exact e

-- A single initial exception leaves a positive sphere even though both minima tests pass.
-- probe: hf_tail
example :
    let q : Intension (Option Nat) := fun x => x ≠ some 0
    Sphere approach change q ∧ Minima approach change (fun x => ¬ q x) ∧ ¬ q (some 0) := by
  refine ⟨.inr ⟨some 1, by simp [change], ?_⟩, fun v a => (no_minimum v a).elim, fun h => h rfl⟩
  rintro _ _ a rfl
  exact Nat.not_succ_le_self 0 a
end

section
open FO FO.Free

-- Keep an inhabited inner domain and place a variable outside it. All three policies diverge.
-- probe: hf_free_domain
example {L : Signature} (m : FO.Model L Bool) :
    let e := fun x => x = true
    let ρ := fun _ : Unit => false
    let t : Term L Unit := .var ()
    (∃ x, e x) ∧ ¬ UI e m ρ t ∧ ¬ EG e m ρ t ∧
    (assess .positive e m ρ (.eq t t)).pos ∧
    (assess .negative e m ρ (.eq t t)).neg ∧
    ¬ ManyValued.NoGap (assess .neutral e m ρ (.eq t t)) :=
  ⟨⟨true, rfl⟩, fun h => Bool.false_ne_true ((ui_iff _ _ _ _).mp h),
    fun h => Bool.false_ne_true ((eg_iff _ _ _ _).mp h), empty_name _ _ _ _ Bool.false_ne_true⟩
end


section
open IPC

private def rise : Base (Fin 2) :=
  ⟨fun i j => i ≤ j, ⟨by unfold Frame.Reflexive; decide, by unfold Frame.Transitive; decide⟩⟩

-- A two-point chain separates classicality from comparability and local from future negation.
-- probe: hf_two_chain
example :
    let v := fun _ : Unit => rise.val 1
    Prelinearity rise ∧ ¬ DNE rise ∧ ¬ Modal.Validates Unit .s5 rise.val ∧
    (¬ Modal.eval rise.val v (goedel (.atom ())) 0) ∧
    ¬ Modal.eval rise.val v (goedel (neg (.atom ()))) 0 := by
  have bad : ¬ Frame.Symmetric rise.val := by unfold Frame.Symmetric rise; decide
  exact ⟨(prelinearity_iff _).mpr (by unfold ConnectedAbove rise; decide),
    fun h => bad ((em_iff _).mp ((em_dne _).mpr h)),
    fun h => bad ((Modal.s5_frames () _).mp h).symm,
    fun h => absurd (h 0 (rise.property.refl _)) (by change ¬ (1 : Fin 2) ≤ 0; decide),
    fun h => h 1 (by unfold rise; decide) (fun _ a => a)⟩

-- Drop atomic persistence on a symmetric frame. An atom can be absent here yet true later.
-- probe: hf_persistence
example :
    let r : Relation Bool := fun _ _ => True
    let p : Intension Bool := fun x => x = true
    Frame.S5 r ∧ ¬ (p false ∨ Box r (fun x => ¬ p x) false) :=
  ⟨⟨⟨fun _ => trivial, fun _ _ _ _ _ => trivial⟩, fun _ _ _ => trivial⟩,
    fun h => h.elim Bool.false_ne_true (fun a => a true trivial rfl)⟩

-- Rejoining branches defeat ordered possibilities but allow weak excluded middle and convergence.
-- probe: hf_reunion
example : WeakEM diamond ∧ Convergence diamond ∧ ¬ OrderedPossibilities diamond ∧
    diamond.val 0 1 ∧ diamond.val 0 2 ∧ ¬ diamond.val 1 2 ∧ ¬ diamond.val 2 1 := by
  have h : WeakEM diamond := (weak_iff _).mpr (by unfold DirectedAbove diamond; decide)
  exact ⟨h, (weak_convergence _).mp h,
    fun k => absurd ((prelinearity_iff _).mp ((linear_ordered _).mpr k))
      (by unfold ConnectedAbove diamond; decide), by unfold diamond; decide⟩
end

section
open Modal

-- A dead end boxes translated falsity. The D instance on falsity fails even without letters.
-- probe: hf_dead_end
example :
    let r : Relation Unit := fun _ _ => False
    let v : Empty → Intension Unit := Empty.elim
    Box r (eval r v (IPC.goedel .bot)) () ∧ ¬ eval r v (IPC.goedel .bot) () ∧
    ¬ eval r v (instanceOf .bot .d) () :=
  ⟨fun _ a => a, id, fun h => h (fun _ a => a) (fun _ _ a => a)⟩

-- A fixed true atom passes T even on a nonreflexive frame.
-- probe: hf_fixed_value
example : Valid (eval Epistemology.biased (fun _ : Unit => fun _ => True)
    (instanceOf (.atom ()) .t)) ∧ ¬ condition Epistemology.biased .t :=
  ⟨fun _ _ => trivial, fun h => Bool.false_ne_true (h false)⟩

-- Allow the nonactual target to be feasible. D and both introspections survive without T.
-- probe: hf_ability
example : Deontic.OughtImpliesCan (fun _ _ => True) Epistemology.biased ∧
    Validates Unit .kd45 Epistemology.biased ∧ ¬ Validates Unit .kt Epistemology.biased :=
  ⟨fun _ _ h => ⟨true, trivial, h true rfl⟩,
    (kd45_frames () _).mpr Epistemology.biased_kd45.1,
    fun h => Bool.false_ne_true ((validates_iff () _ _).mp h .t rfl false)⟩

-- Reflexive adjacency can lose a boxed atom after just one step.
-- probe: hf_two_steps
example :
    let r : Relation (Fin 3) := fun x y => x = y ∨ x.val + 1 = y.val
    Frame.Reflexive r ∧ ¬ eval r (fun _ : Unit => r 0) (instanceOf (.atom ()) .four) 0 := by
  refine ⟨fun _ => .inl rfl, fun h => ?_⟩
  have e := h (fun _ a => a) 1 (.inr rfl) 2 (.inr rfl)
  exact absurd e (by change ¬ ((0 : Fin 3) = 2 ∨ (0 : Nat) + 1 = 2); decide)

-- Recover S5 validity without separately imposing transitivity.
-- probe: hf_redundant_four
example {W : Type} (r : Relation W) (t : condition r .t) (e : condition r .five) :
    Validates Unit .s5 r :=
  (s5_frames () _).mpr ((Frame.s5_iff _).mpr
    ⟨(Frame.t_iff _).mpr t, (Frame.five_iff _).mpr e⟩)
end

section
open Counterfactual BeliefRevision

-- On one world flat ranks are also tie-free, removing the two-world conflict.
-- probe: hf_singleton_rank
example (r : Unit → Unit → Nat) :
    Comparison.Equivalent Universal (Ranked r) ∧ MonotoneInputs (revise r ()) ∧
    Decisive (revise r ()) ∧ ∀ p, CEM (closest r) () p :=
  ⟨(universal_iff_flat _).mpr (fun _ _ _ => rfl),
    (monotone_iff_flat () _).mpr (fun _ _ => rfl),
    (decisive_iff_no_ties () _).mpr (fun _ _ _ => rfl),
    (cem_all_iff_noTies _ _).mpr (fun _ _ _ => rfl)⟩
end

section
open Quantified

-- With two objects and one permanent resident, adding just one object distinguishes the rules.
-- probe: hf_growth
example :
    let e : Domain Bool Bool := fun w x => x = false ∨ w = true
    ConverseBarcan step e ∧ ¬ Barcan step e ∧ ¬ ConverseBarcan (fun _ _ => True) e := by
  refine ⟨(converse_iff _ _).mpr (fun _ _ h _ _ => .inr h.2), ?_, ?_⟩
  · exact fun h => ((barcan_iff _ _).mp h false true ⟨rfl,rfl⟩ true (.inr rfl)).elim
      (fun a => Bool.false_ne_true a.symm) Bool.false_ne_true
  · exact fun h => ((converse_iff _ _).mp h true false trivial true (.inr rfl)).elim
      (fun a => Bool.false_ne_true a.symm) Bool.false_ne_true

-- Both principles can hold on a reflexive frame whose two nonempty domains are disjoint.
-- probe: hf_disconnected
example : (Barcan (Eq (α := Bool)) Eq ∧ ConverseBarcan (Eq (α := Bool)) Eq) ∧
    (¬ ∃ x : Bool, x = true ∧ x = false) := by
  refine ⟨(both_iff _ _).mpr ?_, ?_⟩
  · rintro _ _ rfl
    rfl
  · rintro ⟨_, rfl, e⟩
    exact Bool.false_ne_true e.symm
end

section
open RestrictedFitch

-- The complement-closed factual fragment can be learned while unrestricted knowability fails.
-- probe: hf_restricted
example : Possible Factual (fun _ _ => True) (Box sees) ∧
    ¬ Epistemology.Knowable (fun _ _ => True) (Box sees) ∧ ¬ Closed Factual (Box sees) :=
  ⟨learnable, fun h => unknown (fun p _ =>
    Epistemology.fitch (Epistemology.of_reflexive equivalence.toS4.refl) h p), not_closed⟩
end


section
open ManyValued MixedStandards

-- A glut can supply two material premises and both disjunctive-syllogism premises without q.
-- probe: hf_glut
example :
    let v : Bool → Value := fun b => ⟨b = true, True⟩
    (∀ a, Allows .lp (v a)) ∧ (eval v (.conj p (.neg p))).pos ∧
    (eval v (material p q)).pos ∧ (eval v (.disj p q)).pos ∧ ¬ (eval v q).pos :=
  ⟨fun _ => .inr trivial, ⟨rfl, trivial⟩, .inl trivial, .inl rfl, Bool.false_ne_true⟩

-- Restrict the conclusion to the very atom contradicted. Even FDE validates this instance.
-- probe: hf_shared_atom
example {A : Type} (a : Formula A) : Consequence .fde (explosion a a) :=
  fun _ _ h => (h _ (.head _)).1

-- A gappy excluded middle is tolerant but lacks strict support. Its dual is a glut.
-- probe: hf_gap
example :
    let v : Bool → Value := fun _ => ⟨False, False⟩
    let x := eval v (excludedMiddle p).conclusion
    (∀ a, Allows .k3 (v a)) ∧ tolerant x ∧ ¬ strictTruth x ∧
    (dual x).pos ∧ (dual x).neg ∧ ¬ Allows .lp x :=
  ⟨fun _ h => h.1, fun h => h.1, fun h => h.elim id id,
    fun h => h.1, fun h => h.elim id id, fun h => h.elim (fun a => a.elim id id) And.left⟩

-- A single starred pair realizes a glut and a gap simultaneously on distinct letters.
-- probe: hf_mixed_signs
example :
    let v := Relevance.signs Relevance.twins (fun a x : Bool => a ≠ x) false
    ¬ NoGlut (v true) ∧ ¬ NoGap (v false) ∧ (eval v (.conj p (.neg p))).pos ∧
    ¬ (eval v (.disj q (.neg q))).pos := by
  simp [Relevance.signs, Relevance.twins, NoGlut, NoGap, eval, p, q, Value.negate]

-- Combining two failures in one sequent does not demand that either valuation exhibit both.
-- probe: hf_union
example :
    let a := Formula.disj (.conj p (.neg p)) q
    let b := Formula.conj (.disj p (.neg p)) q
    let g : Bool → Value := fun i => ⟨i = false, False⟩
    let t : Bool → Value := fun i => ⟨i = true, True⟩
    (∀ i, Allows .k3 (g i)) ∧ (eval g a).pos ∧ ¬ (eval g b).pos ∧
    (∀ i, Allows .lp (t i)) ∧ (eval t a).pos ∧ ¬ (eval t b).pos :=
  ⟨fun _ h => h.2, .inr rfl, fun h => h.1.elim (fun e => Bool.false_ne_true e.symm) id,
    fun _ => .inr trivial, .inl ⟨rfl, trivial⟩, fun h => Bool.false_ne_true h.2⟩

-- With a glutted input the material conditional can be supported while the new arrow fails.
-- The positive-support test needs no admissibility hypotheses on either value.
-- probe: hf_arrow
example : (∀ x y : Value, (arrow x y).pos ↔ (x.pos → y.pos)) ∧
    (let v : Bool → Value := fun b => ⟨b = true, True⟩
     (eval v (material p q)).pos ∧ ¬ (arrow (eval v p) (eval v q)).pos) := by
  constructor
  · intro x y
    by_cases h : x.pos <;> simp [arrow, h]
  · refine ⟨.inl trivial, ?_⟩
    simp [arrow, eval, p, q]
end

section
open Relevance

-- Without surjectivity a constant star misses a failure of implication and breaks double negation.
-- probe: hf_star
example :
    let n := fun p : Intension Bool => fun _ : Bool => ¬ p true
    let p := fun x : Bool => x = false
    let q := fun _ : Bool => False
    Entails (n q) (n p) ∧ ¬ Entails p q ∧ p false ∧ ¬ n (n p) false :=
  ⟨fun _ _ e => Bool.false_ne_true e.symm, fun h => h false rfl, rfl,
    fun h => h (fun e => Bool.false_ne_true e.symm)⟩

-- Restriction to the classical singleton licenses a disjoint premise and identity consequent.
-- probe: hf_irrelevance
example :
    let a : Formula Bool := .atom false
    let b : Formula Bool := .imp (.atom true) (.atom true)
    ClassicalReading (.imp a b) ∧ ¬ Shares (a,b) := by
  refine ⟨fun v => (material v _ _).mpr (fun _ => identity _ _ singleton v), ?_⟩
  rintro ⟨x, e, h⟩
  exact Bool.false_ne_true ((show x = false from e).symm.trans (h.elim id id))

-- Even a positive shared occurrence need not entail the additional conjunct.
-- probe: hf_sharing
example :
    let a : Formula Bool := .atom false
    let b : Formula Bool := .conj a (.atom true)
    Shares (a,b) ∧ ¬ Theorem (.imp a b) :=
  ⟨⟨false, rfl, .inl rfl⟩, fun h =>
    Bool.false_ne_true ((material (fun x _ => x = false) _ _).mp
      (h _ singleton (fun x _ => x = false)) rfl).2.symm⟩
end


section
open LTL

-- On any finite prefix both recurrence and failure of opposite recurrence read the endpoint.
-- probe: hf_last
example (n : Nat) (p : Intension Nat) :
    (Recurs (through n) p ↔ p n) ∧
    (Stabilizes (through n) p ↔ ¬ Recurs (through n) (fun i => ¬ p i)) :=
  finite_endpoint n p

-- One live instant separates the two next operators but has no live strong-next example.
-- probe: hf_endpoint
example : WeakNext (through 0) (fun _ => False) 0 ∧
    ¬ ∃ i p, (through 0).live i ∧ Next (through 0) p i :=
  ⟨fun a => Nat.not_succ_le_zero _ a, fun ⟨_, _, _, e, _⟩ => Nat.not_succ_le_zero _ e⟩

-- Drop downward closure from the propagation argument, retaining a live origin.
-- probe: hf_start
example (live : Nat → Prop) (a : live 0)
    (h : ∀ i, live i → ∀ p : Intension Nat,
      (live (i+1) → p (i+1)) → live (i+1) ∧ p (i+1)) : ∀ i, live i := by
  intro i
  induction i with
  | zero => exact a
  | succ i ih => exact (h i ih (fun _ => True) (fun _ => trivial)).1

-- Permit a hole at 1. The endpoint is live but strong next fails and a live-only
-- guard cannot ensure all intervening indices satisfy the guard.
-- probe: hf_hole
example :
    let live := fun i : Nat => i ≠ 1
    let q := fun i : Nat => i = 2
    let p := live
    (∃ j, 0 < j ∧ live j ∧ q j) ∧ ¬ live 1 ∧
    (∀ i, live i → p i) ∧ ¬ ∃ j, live j ∧ q j ∧ ∀ i, i < j → p i := by
  refine ⟨⟨2, by decide, by decide, rfl⟩, fun n => n rfl, fun _ a => a, ?_⟩
  rintro ⟨_,_,rfl,h⟩
  exact h 1 (by decide) rfl

-- With a perpetually true guard, weak until can postpone the endpoint forever.
-- probe: hf_until
example : WeakUntil infinite (fun _ => True) (fun _ => False) 0 ∧
    ¬ Until infinite (fun _ => True) (fun _ => False) 0 :=
  ⟨.inr (fun _ _ _ => trivial), fun ⟨_, _, _, a, _⟩ => a⟩
end

section
open Tense TemporalOntology

-- A single strict step is transitive but not dense. Identity is dense by factoring each edge through its source.
-- probe: hf_density
example : Frame.Transitive earlier ∧ ¬ Dense earlier ∧ Dense (Eq (α := Bool)) ∧
    ¬ eval earlier (fun _ : Unit => fun _ => True) (sometime .future (.atom ())) true := by
  refine ⟨fun _ _ _ h k => ⟨h.1,k.2⟩, ?_, fun x _ e => ⟨x,rfl,e⟩, ?_⟩
  · rintro h
    obtain ⟨_, a, b⟩ := h false true ⟨rfl, rfl⟩
    exact Bool.false_ne_true (b.1.symm.trans a.2)
  · exact fun h => h (fun _ a => (Bool.false_ne_true a.1.symm).elim)

-- One return law allows a past relation containing spurious edges.
-- probe: hf_converse
example :
    let s : Relation Bool := fun _ _ => True
    (∀ p, Entails p (Box earlier (Diamond s p))) ∧ s ≠ reverse earlier :=
  ⟨fun _ t a _ _ => ⟨t, trivial, a⟩, fun e =>
    Bool.false_ne_true ((congrFun (congrFun e false) false).mp trivial).2⟩

-- Two isolated but reflexive dates pass both local linearities and both scope exchanges.
-- probe: hf_isolated
example :
    let r : Relation Bool := Eq
    LinF r ∧ LinF (reverse r) ∧ Exchange r (isolated r true) ∧
    ¬ Eternalism (isolated r true) ∧ ¬ Ever r (fun x => x = true) false := by
  refine ⟨(lin_iff _).mpr (fun _ _ _ a b => .inl (a.symm.trans b)),
    (lin_iff _).mpr (fun _ _ _ a b => .inl (a.trans b.symm)), isolated_exchange _ _, ?_, ?_⟩
  · intro h
    have a := h false () ⟨true, rfl⟩
    simp [isolated, Time.Comparable] at a
  · simp [Ever, F, P, Diamond, reverse]
end

section
open Time Time.Examples

-- Overlapping histories disagree on a leaf, and reaching some leaf need not mean sharing one.
-- probe: hf_split
example :
    let p := fun x => x = some true
    FutureExcludedMiddle delayed ∧ ExcludedMiddle delayed ∧
    Possible delayed p ∧ ¬ Inevitable delayed p ∧
    Inevitable delayed (fun x => x ≠ none) ∧ ¬ Shared delayed (fun x => x ≠ none) := by
  refine ⟨(future_em_equivalent_intersection _).mpr (fun _ _ => ⟨none,.inl rfl,.inl rfl⟩),
    history_excluded_middle _, ⟨true, some true, .inr rfl, rfl⟩, ?_,
    fun h => ⟨some h, .inr rfl, by simp⟩, ?_⟩
  · intro h
    obtain ⟨_, a, rfl⟩ := h false
    simp [delayed] at a
  · rintro ⟨x,h,n⟩
    have a := (h false).resolve_left n
    exact nomatch a.symm.trans ((h true).resolve_left n)

-- The same leaf test changes status when histories extend across both points.
-- probe: hf_fork_line
example :
    let p := fun x => x = true
    ¬ Settled fork p ∧ Inevitable line p ∧ Shared line p :=
  ⟨fork_unsettled, fun _ => ⟨true,trivial,rfl⟩, true, fun _ => trivial, rfl⟩

-- Empty histories invalidate the universal-to-existential inference even on empty time.
-- probe: hf_no_histories
example (along : Empty → Prop) : (∀ h, along h) ∧ ¬ ∃ h, along h :=
  ⟨(fun h => nomatch h), fun ⟨h,_⟩ => nomatch h⟩

-- Cover a line by singleton subchains. Without maximality the leaf remains path-dependent.
-- probe: hf_partial_paths
example :
    Linear line ∧ (∀ t, ∃ h, fork.onPath h t) ∧
    (∀ h x y, fork.onPath h x → fork.onPath h y → Comparable line.before x y) ∧
    Possible fork (fun t => t = true) ∧ ¬ Inevitable fork (fun t => t = true) :=
  ⟨fun x y => line.chain false x y trivial trivial, fork.cover,
    fun _ x y _ _ => line.chain false x y trivial trivial,
    ⟨true,true,rfl,rfl⟩, fun h => fork_unsettled (.inl h)⟩
end

section
open Inventory TemporalOntology Quantified

-- Without inclusion, a supported empty count can be constant yet miss a local occupant.
-- probe: hf_omitted
example :
    let occurs : Domain Bool Unit := fun _ _ => True
    let counts : Domain Bool Unit := fun _ _ => False
    (∀ w u, counts w = counts u) ∧ (∀ w x, counts w x → occurs w x) ∧
    All counts (fun _ _ => False) true ∧ ¬ All occurs (fun _ _ => False) true :=
  ⟨fun _ _ => rfl, fun _ _ e => e.elim, fun _ e => e, fun h => h () trivial⟩

-- Without support, every possible occupant can be counted yet an extra object varies.
-- probe: hf_unsupported
example :
    let occurs : Domain Bool Bool := fun _ x => x = true
    let counts : Domain Bool Bool := fun w x => x = true ∨ w = true
    (∀ w x, Dependence.Possible x occurs → counts w x) ∧ counts true false ∧
      ¬ counts false false :=
  ⟨fun _ _ ⟨_,h⟩ => .inl h, .inr rfl, fun h => h.elim Bool.false_ne_true Bool.false_ne_true⟩

-- A local range misses the future witness. A total range admits past exchange despite
-- including future-only occupants at the first date.
-- probe: hf_inventory
example :
    let l := localOnly (Eq (α := Bool))
    let g := total (Eq (α := Bool))
    Barcan Eq l.counts ∧ ¬ Global l ∧ PossibilistAt false g ∧
    Tensed earlier l false (fun _ _ => True) ∧ ¬ Witness earlier l false (fun _ _ => True) ∧
    (∀ t, Comparison.Equivalent (Tensed (Tense.reverse earlier) g t)
      (Witness (Tense.reverse earlier) g t)) ∧ ¬ Growing earlier g := by
  refine ⟨(barcan_iff _ _).mpr ?_, fun h => Bool.false_ne_true (h false true ⟨true,rfl⟩),
    ⟨true,⟨true,rfl⟩,Bool.false_ne_true⟩, ⟨true,⟨rfl,rfl⟩,true,rfl,trivial⟩, ?_,
    fun t => (scope_iff _ t _).mpr (fun u _ _ a => ⟨u,a⟩), ?_⟩
  · rintro _ _ rfl _ a
    exact a
  · simp [Witness, earlier, localOnly]
  · intro h
    rcases (h false true).mp ⟨true,rfl⟩ with a|⟨_,e,_⟩
    · exact Bool.false_ne_true a
    · exact Bool.false_ne_true e.2

-- Eliminate interstage edges, keeping an inhabited eternal stock. Freshness is now vacuous
-- only in its exclusion of earlier occupants.
-- probe: hf_edge_free
example :
    let m := total (fun _ : Bool => fun _ : Unit => True)
    Eternalism m ∧ Fresh (fun _ _ => False) m :=
  ⟨fun _ _ a => a, fun t => ⟨(),⟨t,trivial⟩,fun _ e => e.elim⟩⟩

-- A fixed singleton stock persists without novelty. A changing local inventory has
-- novelty on both dates yet loses its initial occupant.
-- probe: hf_stagnant
example :
    let m := localOnly (fun _ : Bool => fun _ : Unit => True)
    let n := localOnly (Eq (α := Bool))
    Growing earlier m ∧ Increasing earlier m.counts ∧ ¬ ProperGrowth earlier m ∧
    ¬ Fresh earlier m ∧ Fresh earlier n ∧ ¬ ProperGrowth earlier n := by
  refine ⟨fun _ _ => ⟨Or.inl, fun _ => trivial⟩, fun _ _ _ _ a => a, ?_, ?_, ?_, ?_⟩
  · intro h
    obtain ⟨_, _, n⟩ := h.2.2 false true ⟨rfl,rfl⟩
    exact n trivial
  · intro h
    obtain ⟨_, _, n⟩ := h true
    exact n false ⟨rfl,rfl⟩ trivial
  · exact fun t => ⟨t, rfl, fun u e a => Bool.false_ne_true
      (e.1.symm.trans ((show u = t from a).trans e.2))⟩
  · exact fun h => Bool.false_ne_true (h.1 false true ⟨rfl,rfl⟩ false rfl).symm

-- Each finite stage introduces its own number, while every limit occupant occurred earlier.
-- probe: hf_limit_union
example : (∀ n, atLimit.counts (some n) n ∧
    ∀ i, beforeLimit i (some n) → ¬ atLimit.counts i n) ∧
    (∀ x, atLimit.counts none x → ∃ i, beforeLimit i none ∧ atLimit.counts i x) := by
  refine ⟨fun n => ⟨Nat.le_refl _, ?_⟩, fun x _ => ⟨some x, trivial, Nat.le_refl _⟩⟩
  rintro (_|i) h
  · exact h.elim
  · exact Nat.not_le_of_lt h
end


section
open Causation

-- Keeping the backup fixed and removing both inputs give opposite verdicts on the same table.
-- probe: hf_background
example :
    let s := Examples.redundant
    Science.intervene false (asModel s) s.z = true ∧
    Science.intervene false (asModel s) false = false ∧
    Contingent s ∧ ¬ ButFor s ∧ Sufficient s :=
  ⟨rfl, rfl, ⟨⟨rfl,rfl⟩, false, rfl, rfl⟩, fun h => Bool.false_ne_true h.2.symm,
    Examples.redundant_overdetermined.1⟩

-- The sufficient but contrast-free case forces every entry in the table to be true.
-- probe: hf_unavoidable
example (s : Situation) (a : Sufficient s) (n : ¬ Contingent s) :
    ∀ x z, s.response x z = true := by
  intro x z
  cases h : s.response x z
  · exact (n ((sufficient_contingent_iff a).mpr ⟨x,z,h⟩)).elim
  · rfl

-- Once a nonmonotone table is allowed, intervention can be purely preventive.
-- probe: hf_prevention
example :
    let s : Situation := ⟨true, false, fun x z => !(x && z)⟩
    Actual s ∧ ¬ MonotoneX s ∧ ¬ Contingent s ∧
    Science.intervene false (asModel s) true = true ∧
    Science.intervene true (asModel s) true = false :=
  ⟨⟨rfl,rfl⟩, fun h => Bool.false_ne_true (h true rfl),
    fun ⟨_,_,_,a⟩ => Bool.false_ne_true a.symm, rfl, rfl⟩
end

section
open CauseMembership

-- A single background rules out a joint witness with an effective backup.
-- probe: hf_fixed_context
example (s : Case Unit) : Part s ↔ Alone s :=
  ⟨fun h => h.elim id (fun a => by
    obtain ⟨_, e⟩ := a.2.1
    exact (Bool.false_ne_true (e.symm.trans a.2.2.1)).elim), Or.inl⟩

-- Only the actual and contrasting contexts need cover the range of positive responses.
-- probe: hf_binary
example {Z : Type} (s : Case Z) (a : Actual s) (z : Z)
    (off : s.result false z = false) (on : s.result true z = true)
    (cover : ∀ u, s.result true u = s.result true s.z ∨
      s.result true u = s.result true z) : Part s := by
  have here : s.result true s.z = true := a.1 ▸ a.2
  exact (part_iff s).mpr ⟨⟨a,z,on,off⟩, .inr fun u =>
    (cover u).elim (fun e => e.trans here) (fun e => e.trans on)⟩
end

section
open Constitution

-- Even under actual constitution, modal agreement may fail to identify, and actual agreement
-- can coexist with failure of both historical discernment and modal agreement.
-- probe: hf_history
example :
    let m := scenario true (fun _ => true)
    let n := scenario true Bool.not
    AtIssue m ∧ ModalAgreement m ∧ ¬ Identical m ∧
    ActualAgreement n ∧ ¬ HistoricalPII n ∧ ¬ ModalAgreement n :=
  ⟨scenario_at_issue _ _, fun _ _ => by simp [scenario], Bool.false_ne_true,
    gibbard.1, fun h => Bool.false_ne_true
      ((historical_iff _).mpr h false true gibbard.1), survival_diverges gibbard.2⟩
end

section
open Counterpart Worlds

-- Two foreign matches permit separate singleton reports but neither their conjunction
-- nor their verification by identity. The path through the source is not a direct match.
-- probe: hf_counterparts
example :
    let p := fun y => y = some false
    let q := fun y => y = some true
    Lawful twins matchTwin ∧ AtWorld twins matchTwin none true p ∧
    AtWorld twins matchTwin none true q ∧
    ¬ AtWorld twins matchTwin none true (fun y => p y ∧ q y) ∧
    ¬ Could twins Eq none (fun _ => p) ∧
    matchTwin (some false) none ∧ ¬ matchTwin (some false) (some true) := by
  refine ⟨lawful_twins.2, ⟨some false, rfl, .inr Bool.false_ne_true, rfl⟩,
    ⟨some true,rfl,.inr Bool.false_ne_true,rfl⟩, ?_, ?_, .inr (Ne.symm Bool.false_ne_true), ?_⟩
  · rintro ⟨_,_,_,rfl,e⟩
    cases e
  · rintro ⟨_,_,_,rfl,e⟩
    cases e
  · simp [matchTwin]

-- Without coverage a related outsider is invisible to world-indexed quantification.
-- probe: hf_uncovered
example :
    let member := fun _ : Unit => fun x : Bool => x = true
    let r : Relation Bool := fun _ _ => True
    let p := fun x => x = true
    (∀ w y, member w y → r true y → p y) ∧ ¬ Box r p true ∧
    r false false ∧ ¬ ∃ w, member w false :=
  ⟨fun _ _ h _ => h, fun h => Bool.false_ne_true (h false trivial), trivial,
    fun ⟨_,e⟩ => Bool.false_ne_true e⟩

-- An uncovered self-related object can lack worldmates even with connected, maximal, extensional inhabited worlds.
-- probe: hf_tie_source
example :
    let m := fun _ : Unit => fun x : Bool => x = true
    let r : Relation Bool := Eq
    (∀ w x y, m w x → m w y → r x y) ∧
    (∀ w x y, m w x → r x y → m w y) ∧
    (∀ w u, (∀ x, m w x ↔ m u x) → w = u) ∧ (∀ w, ∃ x, m w x) ∧
    r false false ∧ ¬ ∃ w, m w false ∧ m w false :=
  ⟨fun _ _ _ a b => a.trans b.symm,fun _ _ _ a e => e.symm.trans a,
    fun _ _ _ => rfl,fun _ => ⟨true,rfl⟩,rfl,fun ⟨_,a,_⟩ => Bool.false_ne_true a⟩

-- Force accessibility to be the very tie on singleton worlds. Concreteness now entails S5.
-- probe: hf_access
example (r : Relation Bool) (h : Concrete (singles r)) : Frame.S5 r := by
  rw [(singles_iff _).mp h]
  exact ⟨⟨fun _ => rfl, fun _ _ _ => Eq.trans⟩, fun _ _ => Eq.symm⟩

-- After dropping extensionality, two names can label identical inhabited maximal worlds.
-- probe: hf_duplicate_worlds
example :
    let member := fun _ : Bool => fun _ : Unit => True
    let tie : Relation Unit := Eq
    (∀ w x y, member w x → member w y → tie x y) ∧
    (∀ w x y, member w x → tie x y → member w y) ∧
    (∀ x, ∃ w, member w x) ∧ (∀ w, ∃ x, member w x) ∧
    ∃ w u x, member w x ∧ member u x ∧ w ≠ u :=
  ⟨fun _ _ _ _ _ => rfl, fun _ _ _ _ _ => trivial,
    fun _ => ⟨true,trivial⟩, fun _ => ⟨(),trivial⟩,
    false,true,(),trivial,trivial,Bool.false_ne_true⟩
end

section
open Dependence

-- Hold existence constant. Switching singleton roles lose uniformity, empty roles lose genericity.
-- probe: hf_roles
example :
    let e : Quantified.Domain Bool Bool := fun _ _ => True
    Rigid false true e ∧ Generic false Eq e ∧ ¬ Uniform false Eq e ∧
    ¬ Generic false (fun w _ => w = true) e := by
  refine ⟨fun _ _ => trivial, fun w _ => ⟨w,trivial,rfl⟩, ?_, ?_⟩
  · rintro ⟨x,h⟩
    exact Bool.false_ne_true ((h false trivial).2.trans (h true trivial).2.symm)
  · intro h
    obtain ⟨_,_,a⟩ := h false trivial
    exact Bool.false_ne_true a
end

section
open Essence

-- A contingent bearer with an empty essence separates both converses, despite soundness.
-- probe: hf_essence
example :
    let m : Essence.Model Bool Unit Unit :=
      ⟨fun w _ => w = true, fun _ w _ => w = true, fun _ _ => False⟩
    Sound m ∧ Invariant m ∧ ¬ Analysis m ∧ Conditional () () m ∧ ¬ Categorical () () m :=
  ⟨fun _ _ a => a.elim, fun _ _ _ _ => Iff.rfl,
    fun h => (h () ()).mpr (fun _ a => a), fun _ a => a, fun h => Bool.false_ne_true (h false)⟩
end


section
open Grounding

-- The strict regress lacks any fundamental fact. If transitivity is dropped even a
-- well-founded successor chain can lack a direct fundamental ground at distance two.
-- probe: hf_regress
example :
    let step := fun x y : Nat => y = x + 1
    (Strict regress ∧ ¬ ∃ x, Fundamental regress x) ∧
    WellFounded step ∧ (∀ x y, step x y → ¬ step y x) ∧ ¬ Founded step := by
  refine ⟨⟨regress_strict, fun ⟨_,h⟩ => regress_no_base _ h⟩, ⟨?_⟩, ?_, ?_⟩
  · intro n
    induction n with
    | zero => exact .intro 0 (fun _ h => (Nat.succ_ne_zero _ h.symm).elim)
    | succ n ih =>
      refine .intro _ (fun y h => ?_)
      exact (Nat.succ.inj h) ▸ ih
  · change ∀ x y : Nat, y = x + 1 → x ≠ y + 1
    omega
  · intro h
    obtain ⟨x,a,e|e⟩ := h 2
    · subst x
      exact a 1 rfl
    · have : x = 1 := Nat.succ.inj e.symm
      subst x
      exact a 0 rfl
end

section
open Mereology

-- Remove supplementation and all order laws from the inconsistency, keeping one object.
-- probe: hf_atomless
example {A : Type} (x : A) (p : Relation A) : ¬ (Atomic p ∧ Atomless p) := by
  rintro ⟨a,b⟩
  obtain ⟨u,_,h⟩ := a x
  obtain ⟨v,e,n⟩ := b u
  exact n (h v e)

-- Without reflexivity, a partless item satisfies both the atom and gunk tests.
-- probe: hf_empty_part
example :
    let p : Relation Unit := fun _ _ => False
    Atom p () ∧ Grounding.Fundamental (Proper p) () ∧ Gunk p () :=
  ⟨fun _ a => a.elim, fun _ a => a.1, fun _ a => a.elim⟩

-- Keep a partial order but lose supplementation. A shared bottom makes both fusions possible.
-- probe: hf_fusion
example :
    let p : Relation Bool := fun x y => x = false ∨ x = y
    Parthood p ∧ Fusion p (fun _ => True) false ∧ Fusion p (fun _ => True) true := by
  let p : Relation Bool := fun x y => x = false ∨ x = y
  have all (x y : Bool) : Overlap p x y := ⟨false, .inl rfl, .inl rfl⟩
  have both (x) : Fusion p (fun _ => True) x :=
    fun z => ⟨fun _ => ⟨x,trivial,all z x⟩, fun _ => all z x⟩
  exact ⟨⟨fun _ => .inr rfl, by unfold Frame.Transitive; decide, by decide⟩, both _, both _⟩
end

section
open Identity

-- One extra test suffices for the spheres, although the other thisness is still missing.
-- probe: hf_thisness
example :
    let f : Family Bool := fun p => p = (fun x => x = true)
    PII f ∧ ¬ Thisnesses f ∧ ¬ Invariant Spheres.apart (fun x => x = true) ∧
    profile (Invariant Spheres.apart) false = profile (Invariant Spheres.apart) true := by
  refine ⟨?_, ?_, fun h => Bool.false_ne_true ((h _ Spheres.exchange false).mpr rfl),
    (profile_iff _ _ _).mpr Spheres.weakly_discernible.1⟩
  · intro x y h
    have := h (fun z => z = true) rfl
    cases x <;> cases y <;> simp_all
  · intro h
    exact Bool.false_ne_true ((congrFun (h false) false).mp rfl)
end

section
open Laws Semantics

-- Rank a sequence of correct empty theories without a winner. A false generalization
-- then satisfies the universal best-system clause but has no best-system witness.
-- probe: hf_unattained
example :
    let best := fun i : Nat => ∀ j : Nat, j ≤ i
    let actual := fun b : Bool => fun _ : Unit => b = false
    let axioms : Nat → Theory (Bool × Bool) := fun _ _ => False
    let proved := fun i => Consequence (Regular (D := Unit)) (axioms i) (false,true)
    (∀ i, Models Regular (axioms i) actual) ∧
    (∀ i, best i → proved i) ∧ ¬ (∃ i, best i ∧ proved i) ∧
    ¬ Regular actual (false,true) :=
  ⟨fun _ _ a => a.elim, fun i h => (Nat.not_succ_le_self i (h (i+1))).elim,
    fun ⟨i,h,_⟩ => Nat.not_succ_le_self i (h (i+1)), fun h => Bool.false_ne_true (h () rfl).symm⟩

-- A consequence need only have one correct supporting theory, independently of any ranking.
-- probe: hf_correctness
example {P D I : Type} (s : Study P D I) (i : I) (g : P × P) (h : TheoremOf s i g) :
    Regular s.actual g := h _ (s.correct i)

-- A perfectly correct empty theory leaves the independent necessitation field unconstrained.
-- probe: hf_governance
example :
    let s : Study Bool Unit Unit :=
      ⟨fun x _ => x = true, fun _ _ => False, fun _ _ h => h.elim,
        fun _ _ => True, ⟨(),fun _ => trivial⟩, fun x y => x ≠ y⟩
    Governs s (true,false) ∧ ¬ Inference s :=
  ⟨Ne.symm Bool.false_ne_true, fun h =>
    Bool.false_ne_true (h (true,false) (Ne.symm Bool.false_ne_true) () rfl)⟩

-- Distinct tied axiom sets can agree semantically. Adding only an identity regularity
-- leaves all consequences unchanged, while a true contingent regularity still need not follow.
-- probe: hf_tied
example :
    let s : Study Bool Unit Bool :=
      ⟨fun _ _ => True, fun i g => i = true ∧ g = (true,true), fun _ _ _ _ _ => trivial,
        fun _ _ => True, ⟨true,fun _ => trivial⟩, fun _ _ => False⟩
    s.axioms false ≠ s.axioms true ∧ Comparison.Equivalent (Law s) (InSomeBest s) ∧
    Regular s.actual (false,true) ∧ ¬ InSomeBest s (false,true) := by
  intro s
  have ok (i) (m : Bool → Unit → Prop) : Models Regular (s.axioms i) m := by
    rintro _ ⟨_,rfl⟩ _ a
    exact a
  refine ⟨fun e => Bool.false_ne_true
      (((congrFun e (true,true)).mpr ⟨rfl,rfl⟩).1),
    (ties_iff s).mpr (fun i j _ _ m => ⟨fun _ => ok j m, fun _ => ok i m⟩),
    fun _ _ => trivial, ?_⟩
  rintro ⟨i,_,h⟩
  exact Bool.false_ne_true (h (fun x _ => x = false) (ok i _) () rfl).symm
end

section
open Nominalism

-- A proper subextension can be pairwise alike while failing just the closure requirement.
-- probe: hf_cluster
example : Pairwise nested (nested.applies false) ∧ ¬ Closed nested (nested.applies false) ∧
    Perfect nested :=
  ⟨fun _ _ _ _ => trivial, fun h => (h false (fun _ _ => trivial)).elim
    Bool.false_ne_true Bool.false_ne_true, fun _ _ => ⟨true,fun _ _ => .inl rfl⟩⟩

-- Add one all-applying predicate to the triangle, retaining its entire resemblance relation.
-- probe: hf_uniform
example :
    let m : Profile (Fin 3) (Option (Fin 3)) :=
      ⟨fun i => i.elim (fun _ => True) triangle.applies, triangle.alike,
        triangle.refl, triangle.symm⟩
    ∀ c, Pairwise m c → Common m c :=
  fun _ _ => ⟨none,fun _ _ => trivial⟩
end

section
open Qualities

-- Distinct exactly resembling tokens yield neither token sharing nor qualitative discernment.
-- probe: hf_replicas
example : CommonKind replicas ∧ ¬ Shared replicas ∧ BundleIdentity replicas ∧
    ¬ QualitativePII replicas :=
  ⟨⟨false,true,false,true,Bool.false_ne_true,rfl,rfl,trivial⟩,
    fun ⟨_,_,_,n,h,k⟩ => n (Eq.trans h (Eq.symm k)), replica_failure⟩
end

section
open Substance

-- Keep stable kinds and sound sortal identity but omit all positive sortal identifications.
-- probe: hf_sortals
example :
    let m : History Unit Unit Unit Unit Unit :=
      ⟨id,id,fun _ _ h _ => h,fun _ _ => True,fun _ _ _ => False,
        fun _ _ _ h => h.elim,fun _ _ => True⟩
    Classified m ∧ Stable m ∧ ¬ Complete m ∧ ¬ AllSortals m :=
  ⟨fun _ => ⟨(),trivial⟩, fun _ _ _ => rfl,
    fun h => h () () () trivial trivial rfl, fun h => h () () rfl () trivial⟩

-- One fixed profile per bearer can identify the bearer without identifying the stage.
-- probe: hf_dates
example :
    let m := careers false (fun s q => s.2 = q)
    ProfileCriterion m ∧ ¬ Qualities.BundleIdentity (bundles m) := by
  refine ⟨fun s t => ⟨fun e => congrArg (fun x q => x = q) e,
    fun e => (congrFun e t.2).mpr rfl⟩, ?_⟩
  exact fun h => Bool.false_ne_true (congrArg Prod.fst
    (h (false,false) (true,false) (fun _ => Iff.rfl)))
end


section
open PersonalIdentity FissionScope

-- Direct memory can omit a long forward path, while a zero-step convention would break time.
-- probe: hf_memory
example :
    let r := fun i j : Nat => j = i + 1
    Continuous r 0 3 ∧ ¬ r 0 3 ∧ Forward id (Continuous r) ∧
    ¬ Forward id (fun x y => x = y ∨ Continuous r x y) :=
  ⟨.extend (.extend (.direct (y := 1) rfl) (z := 2) rfl) rfl, by decide,
    continuous_forward id _ (by rintro a _ rfl; exact Nat.lt_succ_self a),
    fun h => Nat.lt_irrefl 0 (h 0 0 (.inl rfl))⟩

-- The original fork still branches after assigning different dates to the successors.
-- probe: hf_split_dates
example :
    let d : Split.Stage → Nat := fun x => x.elim 0 (fun b => if b then 1 else 2)
    Forward d Split.fork ∧ Single d (fun _ => ()) ∧
    Preserves (Continuous Split.fork) (fun _ => ()) := by
  refine ⟨?_, ?_, fun _ _ _ => rfl⟩
  · rintro _ (_|b) ⟨rfl,h⟩
    · exact (h rfl).elim
    · cases b <;> decide
  · rintro (_|(_|_)) (_|(_|_)) e _ <;> first | rfl | cases e

-- Component labels fit a graph with no edges, while a single available label is insufficient.
-- probe: hf_capacity
example :
    let d := fun _ : Bool => 0
    let r : Relation Bool := fun _ _ => False
    Fits d r ∧ ¬ ∃ p : Bool → Unit, Single d p ∧ Preserves r p :=
  ⟨⟨fun x y => x = y, fun _ y _ h => (congrFun h y).mpr rfl, fun _ _ e => e.elim⟩,
    fun ⟨_,s,_⟩ => Bool.false_ne_true (s false true rfl rfl)⟩

-- Closing the locally unique links adds a missing pair. Fit survives but the original relation
-- lacks the saturation required by exact representation.
-- probe: hf_delayed
example : Fits DelayedSplit.date (Continuous DelayedSplit.unique) ∧
    ¬ Saturated DelayedSplit.date DelayedSplit.unique ∧
    ¬ Frame.Transitive DelayedSplit.unique := by
  open DelayedSplit.Stage in
    have a := DelayedSplit.local_failure
    exact ⟨(fits_continuous _ _).mp Delayed.fits_unique,
      fun h => a.2.2 (h original left (by decide) (.forth (.forth .start a.1) a.2.1)),
      fun h => a.2.2 (h _ _ _ a.1 a.2.1)⟩

-- Keep every crossed edge, assigning the two original endpoints different dates.
-- probe: hf_retime
example :
    let d := fun i : Fin 5 => if i = 4 then 3 else Crossed.time i
    Forward d Crossed.links ∧ Fits d Crossed.links := by
  refine ⟨?_, fun _ _ => True, ?_, fun _ _ _ => rfl⟩
  · unfold Forward Crossed.links Crossed.time
    decide
  · intro i j e _
    have test : ∀ a b : Fin 5, (if a = 4 then 3 else Crossed.time a) =
        (if b = 4 then 3 else Crossed.time b) → a = b := by unfold Crossed.time; decide
    exact test i j e

-- Cut the second equation only. This preserves all other demands while breaking a reversed link.
-- probe: hf_cut
example :
    let p := fun i : Fin 5 => decide (i.val < 2)
    Single Crossed.time p ∧ (∀ i, i ≠ 1 → Crossed.demand i p) ∧
    ¬ Preserves Crossed.links p := by
  unfold Single Crossed.time Crossed.demand Preserves Crossed.links
  decide

-- Deleting the sole nonadjacent link keeps both remaining paths and repairs the collision.
-- probe: hf_shortcut
example :
    let r := fun i j => SmallCrossed.links i j ∧ j.val = i.val + 1
    ¬ Adjacent SmallCrossed.time SmallCrossed.links ∧
    Adjacent SmallCrossed.time r ∧ Fits SmallCrossed.time r := by
  refine ⟨?_, ?_, fun i _ => i.val < 2, ?_, ?_⟩
  · unfold Adjacent SmallCrossed.time SmallCrossed.links
    decide
  · unfold Adjacent SmallCrossed.time SmallCrossed.links
    decide
  · intro i j e k
    have test : ∀ a b, SmallCrossed.time a = SmallCrossed.time b →
        (a.val < 2 ↔ b.val < 2) → a = b := by unfold SmallCrossed.time; decide
    exact test i j e (iff_of_eq (congrFun k 0))
  · intro i j h
    funext _
    apply propext
    revert i j
    unfold SmallCrossed.links
    decide +revert
end

end PhilLibTest.HiddenFrames
