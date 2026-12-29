import PhilLib

/-!
# Cross-domain regression tests

Use only the public umbrella. Check both the positive and negative information
stored in comparison proofs, including extra hypotheses and degenerate cases.
-/

open PhilLib PhilLib.Comparison

section
open Interactions Epistemology Frame

example : ¬ Implies (S4 (W := Bool)) S5 :=
  not_implies_iff.mpr s5_s4.converseFails

example : Compatible (S5 (W := Bool)) KD45 := s5_kd45.compatible

example : ∃ r : Relation Bool, ¬ S4 r ∧ ¬ KD45 r := s4_kd45_independent.neither

example : Strict (S5 ∘ (Prod.fst : Relation Bool × Nat → Relation Bool)) (S4 ∘ Prod.fst) :=
  s5_s4.pullback (fun r => ⟨(r, 0), rfl⟩)

example : Strict (fun r : Relation Bool => KD45 r ∧ T r) S4 := by
  rw [← s5_iff_factive_kd45.eq]
  exact s5_s4

example {W : Type} (r : Relation W) (h : S5 r) :
    KnowledgeImpliesBelief r r ∧ BelievesKnowledge r r :=
  (collapse_iff h ((s5_iff_factive_kd45 r).mp h).1.serial).mpr rfl

example : ¬ Compatible (Closed (W := Tracking.Zoo.World))
    (fun A => Equivalent A (Tracking.Tracks Tracking.Zoo.scene)) :=
  tracking_closure_conflict.incompatible

example : ¬ Implies (Justified Gettier.Ford.scene .barcelona)
    (Relevant Gettier.Ford.scene .barcelona) :=
  not_implies_iff.mpr ford_strict.converseFails

example {W : Type} (r : Relation W) (h : Reflexive r) (w v : W)
    (hv : r w v) (ne : v ≠ w) : ¬ Knowable r (Box r) :=
  fun k => ne ((collapse_iff_frame k) w v hv)
where
  collapse_iff_frame (k : Knowable r (Box r)) :=
    (Frame.collapse_iff r).mp ((fitch_collapse ⟨r, h⟩).mp k)

end

section
open Quantified

example : ∃ e : Populated, Barcan step e.val ∧ ¬ ConverseBarcan step e.val :=
  barcan_independent.leftOnly

example : ∃ e : Populated, ¬ Barcan step e.val ∧ ¬ ConverseBarcan step e.val :=
  barcan_independent.neither

example {W D : Type} {r : Relation W} (s : Frame.S5 r)
    (e : Domain W D) (b : Barcan r e) : ConstantAlong r e :=
  (both_iff r e).mp ⟨b, (symmetric_equivalence s.symm e).mp b⟩

end

section
open Counterfactual

example : ¬ Implies (Material (W := Option Bool)) Universal :=
  not_implies_iff.mpr (ThreeWorlds.strict_to_ranked.trans
    ThreeWorlds.ranked_to_material).converseFails

example : ¬ Compatible (fun r : Bool → Bool → Nat => Equivalent Universal (Ranked r))
    (fun r => ∀ p, CEM (closest r) false p) :=
  Interactions.strict_decisive_conflict.incompatible

example {W : Type} (r : W → W → Nat) (w : W)
    (h : ∀ u v, r w u = r w v → u = v) :
    BeliefRevision.Decisive (BeliefRevision.revise r w) :=
  (Interactions.revision_cem w r).mpr ((cem_all_iff_noTies r w).mpr h)

end

section
open Language

example : ¬ Unique (fun _ : Bool => True) := by
  rintro ⟨x, _, h⟩
  have bad := (h false trivial).trans (h true trivial).symm
  cases bad

example (g : Bool → Prop) :
    ¬ The (fun _ => False) g ∧ ¬ (presupposing (fun _ => False) g).Defined :=
  gap g (fun ⟨_, hf, _⟩ => hf)

example : ¬ Rigid Description.varies.bearer := by
  intro h
  obtain ⟨g, hg, hn⟩ := Description.scope_independent.leftOnly
  exact hn (((Description.scope_iff_rigid _).mpr h true g).mp hg)

end

section
open ManyValued Truth

example : ¬ ∃ v, Allows .classical v ∧ Liar v := by
  rintro ⟨v, hv, hl⟩
  exact classical_conflict.incompatible ⟨v, hl, hv⟩

example : ∃ v, Allows .k3 v ∧ Liar v := ⟨⟨False, False⟩, fun h => h.1, rfl⟩

example : ∃ v, Allows .lp v ∧ Liar v := ⟨⟨True, True⟩, .inl trivial, rfl⟩

example : ¬ Implies (Vagueness.SuperOr (W := Bool)) Vagueness.KleeneOr :=
  not_implies_iff.mpr Vagueness.disjunction_strict.converseFails

open SemanticSupport Vagueness

example : ¬ Determines (parts (W := Bool)) SuperOr :=
  fun h => Bool.false_ne_true ((truth_functional_iff.mp h).allEq false true)

example : Determines (parts (W := Unit)) SuperOr :=
  truth_functional_iff.mpr inferInstance

example : ¬ Equivalent (Borderline (W := Empty)) (fun p => Liar (support p)) := by
  intro h
  have fixed : Liar (support (fun _ : Empty => True)) :=
    (solutions _).mpr (.inr ⟨fun w => Empty.elim w, fun w => Empty.elim w⟩)
  obtain ⟨⟨w, _⟩, _⟩ := (h _).mpr fixed
  exact nomatch w

example {D : Type} (F G : D → Prop) (h : ¬ Language.Unique F) :
    Liar (encode (Language.presupposing F G)) :=
  (description_fixed G F).mpr h

end

section
open Deontic

example : Conflict (fun o : Code Bool => Can o ∧ Agglomerates o) Dilemma :=
  dilemma_trilemma.combine

example : Dilemma (fun p => Box (fun _ _ => False) p false) :=
  (box_dilemma_iff _ _).mpr ⟨fun ⟨_, h⟩ => h, false, true, Bool.false_ne_true⟩

example : ¬ Dilemma (fun p => Box (fun _ _ => False) p ()) := by
  intro d
  obtain ⟨_, a, b, ne⟩ := (box_dilemma_iff _ _).mp d
  exact ne (Subsingleton.elim a b)

example {W : Type} (r : Relation W) (t : Frame.T r) :
    OughtImpliesCan Eq r := (Interactions.ability_factivity r).mpr t

example : Incomparable Agency.PAP Agency.ActualSuffices :=
  Agency.pap_conflict.incomparable

end

section
open Confirmation

example : ∀ t, Predicts t → Favors t :=
  prediction_strict.forward.trans (equivalent_iff.mp bayes_likelihood).1

example : Conflict Predicts (fun t => Raises (complement t)) :=
  complement_conflict.strengthen prediction_strict.forward prediction_strict.witness

example : ∃ t, Raises t ∧ ¬ Probable t := probability_independent.leftOnly

end

open Abstraction in
example : ¬ Determines (number (D := Bool)) id := by
  intro h
  have eq := h _ _ (singleton false true)
  have bad : false = true := Eq.mp (congrFun eq false) rfl
  cases bad
