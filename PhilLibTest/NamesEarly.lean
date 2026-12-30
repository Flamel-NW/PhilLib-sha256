import PhilLib

/-! # Reading shared names in context

Each example isolates the particular verdict transported across interfaces.
No identification of the underlying philosophical models is required.
-/

namespace PhilLibTest.NamesEarly
open PhilLib

-- Only the chosen revision row needs to agree with the live fact–standard pairs.
-- vocabulary: Accept
example {F N : Type} (s : BeliefRevision.Change (NormEmbedding.Point F N))
    (p live : Intension (NormEmbedding.Point F N)) (q : NormEmbedding.Sentence F N)
    (h : Comparison.Equivalent (s p) live) :
    Defeasible.Accept s p (NormEmbedding.admits q) ↔ NormEmbedding.Accept live q :=
  ⟨fun k w hw => k w ((h w).mpr hw), fun k w hw => k w ((h w).mp hw)⟩

-- The Boolean response table preserves actual occurrence and the two dependence tests.
-- vocabulary: Actual
example (s : Causation.Situation) :
    let t := CauseMembership.fromSituation s
    (Causation.Actual s ↔ CauseMembership.Actual t) ∧
    (Causation.ButFor s ↔ CauseMembership.Alone t) ∧
    (Causation.Contingent s ↔ CauseMembership.Part t) :=
  ⟨Iff.rfl, Iff.rfl, CauseMembership.binary_iff s⟩

-- Matching the actual action and the reachable outcomes suffices, even if many histories realize one action.
-- vocabulary: Alternative
example {H P L F : Type} (s : Agency.Situation) (m : Histories.Model H P L F Bool) (i : H)
    (actual : m.act (m.future i) = Agency.result s s.decision)
    (reachable : ∀ a, (∃ d, Agency.result s d = a) ↔
      ∃ j, Histories.access m i j ∧ m.act (m.future j) = a) :
    Agency.Alternative s ↔ Histories.Alternative m i := by
  constructor
  · rintro ⟨d, h⟩
    obtain ⟨j, hj, e⟩ := (reachable _).mp ⟨d, rfl⟩
    exact ⟨j, hj, fun k => h (e.symm.trans (k.symm.trans actual))⟩
  · rintro ⟨j, hj, h⟩
    obtain ⟨d, e⟩ := (reachable _).mpr ⟨j, hj, rfl⟩
    exact ⟨d, fun k => h (actual.trans (k.symm.trans e))⟩

-- Joint agreement needs a live assignment and agreement of every projected description with the observation.
-- vocabulary: Believes
example {Q A D : Type} (u : Intension (Q → A)) (f : (Q → A) → D)
    (m : Tracking.Model D) (w : D) :
    (∃ s : Language.Implicature.View (Q → A),
      Comparison.Equivalent (Language.Implicature.Believes s) (Science.Adequacy.Believes u) ∧
      Comparison.Equivalent (fun p => Language.Implicature.Believes s (p ∘ f))
        (Tracking.Believes m w)) ↔
      (∃ x, u x) ∧ ∀ x, u x → f x = m.seen w := by
  constructor
  · rintro ⟨s, h, g⟩
    have e := (Language.BeliefContent.profile_iff s u).mp h
    rw [← e]
    exact ⟨s.inhabited, (Language.BeliefContent.tracking_iff f s m w).mp g⟩
  · rintro ⟨h, g⟩
    exact ⟨⟨u, h⟩, fun _ => Iff.rfl, (Language.BeliefContent.tracking_iff f _ m w).mpr g⟩

-- A high score of an unconsidered explanation must not enter the comparison.
-- vocabulary: Best
example {H Q A : Type} (p : Abduction.Pool H Q A) (x : {x // Abduction.Live p x}) :
    Abduction.Best p x.val ↔
      Consequences.Best (fun y : {y // Abduction.Live p y} => p.merit y.val) x :=
  ⟨fun h y => h.2 y.val y.property, fun h => ⟨x.property, fun y hy => h ⟨y, hy⟩⟩⟩

-- Feasibility allows different preventive actions for different evils.
-- vocabulary: Can
example {E A : Type} (m : Prevention.Menu E A) (required : E → Prop) :
    Deontic.Can (fun p => ∃ e, required e ∧ m.available e = p) ↔
      ∀ e, required e → Prevention.Can m e := by
  constructor
  · exact fun h e he => h _ ⟨e, he, rfl⟩
  · rintro h _ ⟨e, he, rfl⟩
    exact h e he

-- Closure under a practice yields detachment if that practice licenses the step on the two premises.
-- vocabulary: Closed
example {W : Type} (m : Language.MaterialInference.Practice (Intension W))
    (mp : ∀ p q, m.gives (fun r => r = p ∨ r = (fun w => p w → q w)) q)
    (Γ : Epistemology.Analysis W) (h : Language.MaterialInference.Closed m Γ) :
    Epistemology.Closed Γ := by
  intro p q a b
  apply h q
  refine Language.MaterialInference.monotone m ?_ _ (mp p q)
  rintro r (rfl | rfl)
  · exact a
  · exact b

-- A shared predicate serves as a common ground on the subtype even if it applies to outsiders.
-- vocabulary: Common
example {D P : Type} (m : Nominalism.Profile D P) (c : D → Prop) :
    Nominalism.Common m c ↔ Civic.Common (fun x : {x // c x} => fun p => m.applies p x.val) :=
  ⟨fun ⟨p, h⟩ => ⟨p, fun x => h x.val x.property⟩,
   fun ⟨p, h⟩ => ⟨p, fun x hx => h ⟨x, hx⟩⟩⟩

-- Completeness on arbitrary premise sets transfers to the singleton fragment.
-- vocabulary: Complete
example {S W : Type} (m : Language.MaterialInference.Practice S) (v : S → Intension W)
    (h : Semantics.Complete (fun w p => v p w) m.gives) :
    Language.InferentialRole.Complete (Language.MaterialInference.unary m) v :=
  fun p q e => h (fun r => r = p) q (fun w g => e w (g p rfl))

-- Preserving premise membership transports validity through reordering or duplication.
-- vocabulary: Consequence
example {A : Type} (L : ManyValued.Logic) (s : ManyValued.Sequent A)
    (Γ : Semantics.Theory (ManyValued.Formula A)) (h : ∀ p, Γ p ↔ p ∈ s.premises) :
    ManyValued.Consequence L s ↔ Semantics.Consequence (ManyValued.supports L) Γ s.conclusion := by
  have eq : Γ = s.context := funext fun p => propext (h p)
  rw [eq]
  exact (ManyValued.supports_iff L s).symm

-- Soundness and completeness at absurdity suffice even for empty or repetitious belief families.
-- vocabulary: Consistent
example {I W : Type} (b : I → Intension W) (d : Semantics.Calculus (Intension W))
    (h : ∀ Γ, d Γ (fun _ => False) ↔
      Semantics.Consequence (fun w (p : Intension W) => p w) Γ (fun _ => False)) :
    Coherence.Consistent b ↔
      FormalGame.Consistent d (fun _ => False) (fun p => ∃ i, b i = p) := by
  constructor
  · rintro ⟨w, hw⟩ bad
    apply (h _).mp bad w
    rintro _ ⟨i, rfl⟩
    exact hw i
  · intro ok
    apply Classical.byContradiction
    intro no
    exact ok ((h _).mpr fun w hw => no ⟨w, fun i => hw _ ⟨i, rfl⟩⟩)

-- Excluded middle holds per history on a fork with an open future, while an object-language gap defeats it in K3.
-- vocabulary: ExcludedMiddle
example : Time.ExcludedMiddle Time.Examples.fork ∧ ¬ Time.Determinate Time.Examples.fork ∧
    ¬ ManyValued.ExcludedMiddle .k3 :=
  ⟨Time.history_excluded_middle _, fun h => Time.Examples.fork_unsettled (h _),
    fun h => ManyValued.gap_refutes_excludedMiddle (L := .k3) (fun e => e.1) (h _)⟩

-- Matching sufficient causes to direct producers requires an explicit premise on the joint carrier.
-- vocabulary: Exclusive
example {A E : Type} (m : Initiation.Process A E) (e : Exclusion.Episode (A ⊕ E))
    (h : ∀ x, e.sufficient x ↔ m.produces x m.target) :
    Exclusion.Exclusive e ↔ Initiation.Exclusive m :=
  ⟨fun k x y a b => k x y ((h x).mpr a) ((h y).mpr b),
   fun k x y a b => k x y ((h x).mp a) ((h y).mp b)⟩

-- Quantifying over contradiction tokens recovers the general schema via semantic consequence.
-- vocabulary: Explosive
example (L : ManyValued.Logic) :
    ManyValued.Explosive L ↔ ∀ a : ManyValued.Formula Bool,
      FormalGame.Explosive (Semantics.Consequence (ManyValued.supports L)) (.conj a (.neg a)) := by
  constructor
  · intro h a Γ g b v hv
    apply (ManyValued.supports_iff L (ManyValued.explosion a b)).mpr (h a b) v
    intro p hp
    have e : p = .conj a (.neg a) := List.mem_singleton.mp hp
    rw [e]
    exact g v hv
  · intro h a b
    apply (ManyValued.supports_iff L (ManyValued.explosion a b)).mp
    exact h a _ (Semantics.premise (List.mem_singleton.mpr rfl)) b

-- A fixed lexicon selects a single assignment of answer functions, constrained only at sampled circumstances.
-- vocabulary: Fits
example {W A : Type} (r : Language.TruthConditions.Record A W) (v : A → Intension W) :
    Language.TruthConditions.Fits r v ↔
      Science.Adequacy.Fits ⟨r.answer, r.sample, r.sample, fun _ h => h⟩ r.sample
        (fun m => m = (fun w p => Language.TruthConditions.content v p w)) := by
  constructor
  · intro h
    exact ⟨_, rfl, fun w hw => funext fun p => propext (h w hw p).symm⟩
  · rintro ⟨_, rfl, e⟩ w hw p
    exact Iff.of_eq (congrFun (e w hw).symm p)

end PhilLibTest.NamesEarly

namespace PhilLibTest.MoreEarly
open PhilLib

section
open Decision SocialChoice Condorcet

-- Every ordered pair of acts can be tested by assigning them to two candidates, so all pullbacks reflect asymmetry.
-- vocabulary: Asymmetric
example (r : Ranking Urn.Color) :
    Urn.Asymmetric r ↔ ∀ f : Candidate → Urn.Color → Nat,
      Sen.RightsScope.Asymmetric (fun x y => r (f x) (f y)) := by
  constructor
  · exact fun h f x y => h (f x) (f y)
  · intro h a b
    exact h (fun x => if x = .a then a else b) .a .b

-- With exactly two voters, unanimity covers the cases omitted by Arrow's test of a singleton against opposition.
-- vocabulary: Decisive
example {A : Type} (F : Welfare Bool A) (pareto : SocialChoice.Pareto F) :
    SocialChoice.Decisive F (fun i => i = true) ↔
    ∀ p x y, x ≠ y → Sen.Decisive (p true).above x y (F p) := by
  constructor
  · intro h p
    have transfer (x y : A) (ne : x ≠ y) (v : (p true).above x y) : F p x y := by
      by_cases u : (p false).above x y
      · apply pareto p x y ne
        rintro (_ | _)
        · exact u
        · exact v
      · apply h x y ne p
        rintro (_ | _)
        · exact iff_of_false u Bool.false_ne_true
        · exact iff_of_true v rfl
    exact fun x y ne => ⟨transfer x y ne, transfer y x (Ne.symm ne)⟩
  · exact fun h x y ne p votes => (h p x y ne).1 ((votes true).mpr rfl)

end

section

-- Either calculus can certify the semantic explanatory step under matching interpretations and globally valid extra CK axioms.
-- vocabulary: Derives
example {A W : Type} (w : W) (s : Counterfactual.Selection W) (r : Relation W)
    (v : A → Intension W) (extra : CK.Formula A → Prop)
    (valid : ∀ q, extra q → Valid (CK.eval s v q)) (l i c : A)
    (proof : CK.Derives extra (.imp (.atom l) (.imp (.atom i) (.atom c))) ∨
      Tense.Derives (.imp (.atom l) (.imp (.atom i) (.atom c)))) :
    Explanation.Derives ⟨w, v l, v i, v c, False, False⟩ := by
  rcases proof with ck | tense
  · exact CK.sound ck s v valid
  · exact Tense.sound tense r v

-- A valid argument on one interpretation can fail as a schematic inference in both calculi, even with true premises.
-- vocabulary: Derives
example :
    let v : Fin 3 → Intension Bool := fun a w => a = 0 ∨ w = true
    Explanation.Derives ⟨true, v 0, v 1, v 2, True, True⟩ ∧
    ¬ CK.Derives (fun _ : CK.Formula (Fin 3) => False)
      (.imp (.atom 0) (.imp (.atom 1) (.atom 2))) ∧
    ¬ Tense.Derives (A := Fin 3) (.imp (.atom 0) (.imp (.atom 1) (.atom 2))) := by
  intro v
  let other : Fin 3 → Intension Bool := fun a _ => a ≠ 2
  refine ⟨fun _ _ h => .inr (h.resolve_left (by decide)), ?_, ?_⟩
  · intro h
    have bad : other 0 true → other 1 true → other 2 true :=
      CK.sound h (fun _ _ _ => False) other (fun _ e => e.elim) true
    exact bad (by decide) (by decide) rfl
  · intro h
    have bad : other 0 true → other 1 true → other 2 true :=
      Tense.sound h Eq other true
    exact bad (by decide) (by decide) rfl

end

-- This calculus records a positive support judgment, without claiming
-- that an observation entails a universal generalization.
private def support {A : Type} (r : Ravens.Rule A) : Semantics.Calculus (A ⊕ Ravens.Law A) :=
  fun Γ s => Γ s ∨ match s with
    | .inl _ => False
    | .inr h => ∃ x, Γ (.inl x) ∧ r h x

-- Inclusion of support judgments is exactly extension of the tagged calculus, recovered from singleton observations.
-- vocabulary: Extends
example {A : Type} (r s : Ravens.Rule A) :
    Nicod.Extends r s ↔ Semantics.Extends (support r) (support s) := by
  constructor
  · intro inc Γ t h
    rcases h with given | step
    · exact .inl given
    right
    cases t with
    | inl _ => exact step
    | inr law =>
      obtain ⟨x, seen, good⟩ := step
      exact ⟨x, seen, inc law x good⟩
  · intro inc law x good
    have out := inc (fun t => t = .inl x) (.inr law) (.inr ⟨x, rfl, good⟩)
    rcases out with impossible | step
    · cases impossible
    obtain ⟨y, same, yes⟩ := step
    cases same
    exact yes

end PhilLibTest.MoreEarly
