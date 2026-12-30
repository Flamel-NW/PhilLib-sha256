import PhilLib.Metaphysics

/-!
# Background sensitivity of metaphysical comparisons

These tests keep the compared predicates fixed when the carrier changes.
A theorem for an arbitrary relation need not provide a plausible philosophical
interpretation of it. Smaller backgrounds help identify the inferential step.
-/

namespace PhilLibTest.MetaphysicalLimits
open PhilLib Comparison

-- Lifting witnesses is sound for existential conclusions. For strictness
-- the implication on the larger carrier must be supplied independently.
private theorem expandStrict {M : Type} {B P Q : M → Prop}
    (h : Strict (restrict B P) (restrict B Q)) (f : Implies P Q) : Strict P Q := by
  obtain ⟨_,⟨m,a,b⟩,⟨n,c⟩⟩ := h
  exact ⟨f,⟨m.val,a,b⟩,⟨n.val,c⟩⟩

private theorem expandIndependent {M : Type} {B P Q : M → Prop}
    (h : Independent (restrict B P) (restrict B Q)) : Independent P Q := by
  obtain ⟨⟨⟨m,a,b⟩,⟨n,c,d⟩⟩,⟨u,e,f⟩,⟨v,g,i⟩⟩ := h
  exact ⟨⟨⟨m.val,a,b⟩,⟨n.val,c,d⟩⟩,⟨u.val,e,f⟩,⟨v.val,g,i⟩⟩

section Clay
open Constitution

-- probe: clay_incidence
example {W T D K : Type} (m : Case W T D K)
    (link : ∃ w t, m.constitutes w t m.clay m.statue) (h : ConstitutionIdentity m) :
    Identical m ∧ ¬ TemporalDifference m := by
  obtain ⟨w,t,e⟩ := link
  exact ⟨h w t _ _ e,fun d => temporal_distinct d (h w t _ _ e)⟩

-- Keep a true constitution instance and current co-location, but change its target.
-- probe: clay_wrong_pair
example : ∃ m : ExampleCase,
    (∃ x y, m.constitutes m.actual m.now x y) ∧
    m.stage m.actual m.now m.clay = some () ∧ m.stage m.actual m.now m.statue = some () ∧
    ConstitutionIdentity m ∧ TemporalDifference m ∧ ¬ Identical m := by
  let m := { scenario true id with constitutes := (scenario false id).constitutes }
  refine ⟨m,⟨false,false,rfl,rfl,rfl,rfl⟩,rfl,rfl,?_,⟨true,(),rfl,rfl⟩,Bool.false_ne_true⟩
  rintro _ _ _ _ ⟨_,_,rfl,rfl⟩
  rfl

-- probe: clay_hierarchy
example : Strict (Identical (W := Bool) (T := Bool) (D := Bool) (K := Unit)) ModalAgreement ∧
    Strict (ModalAgreement (W := Bool) (T := Bool) (D := Bool) (K := Unit)) ActualAgreement ∧
    Trilemma (HistoricalCriterion (W := Bool) (T := Bool) (D := Bool) (K := Unit))
      ActualAgreement SurvivalDifference := by
  obtain ⟨⟨x,a,b⟩,⟨y,c,d⟩,⟨z,e,f⟩,_⟩ := history_trilemma
  exact ⟨expandStrict identity_strict identical_modal,expandStrict modal_strict modal_actual,
    ⟨x.val,a,b⟩,⟨y.val,c,d⟩,⟨z.val,e,f⟩,fun _ h k v => survival_distinct v (h _ _ k)⟩
end Clay

section Candidates
open Worlds Counterpart
variable {W D : Type} (a : Atlas W D) (C : Relation D) (x : D)

-- probe: counterpart_exact
example : Equivalent (Could a C x) (Could a Eq x) ↔ C x x ∧ ∀ y, C x y → y = x := by
  rw [equivalent_iff, could_iff, could_iff]
  constructor
  · exact fun h => ⟨h.2 _ rfl,fun y k => (h.1 y k).symm⟩
  · exact fun h => ⟨fun y k => (h.2 y k).symm,by rintro _ rfl; exact h.1⟩

-- probe: counterpart_extra
example (self : C x x) (extra : ∃ y, C x y ∧ y ≠ x) :
    Strict (Could a Eq x) (Could a C x) ∧ Strict (Must a C x) (Must a Eq x) := by
  obtain ⟨y,cy,ne⟩ := extra
  obtain ⟨w,p⟩ := a.covered x
  obtain ⟨u,q⟩ := a.covered y
  have sub : Implies (Eq x) (C x) := by rintro _ rfl; exact self
  refine ⟨⟨(could_iff _ _ _ _).mpr sub,?_,⟨fun _ _ => True,w,x,p,rfl,trivial⟩⟩,
    ⟨(must_iff _ _ _ _).mpr sub,?_,⟨fun _ _ => True,fun _ _ _ _ => trivial⟩⟩⟩
  · refine ⟨fun _ z => y = z,⟨u,y,q,cy,rfl⟩,?_⟩
    rintro ⟨_,_,_,rfl,e⟩
    exact ne e
  · exact ⟨fun _ z => z = x, fun _ _ _ e => e.symm, fun h => ne (h u y q cy)⟩

-- A genuine strict comparison forces both a self-link and a further candidate.
-- probe: counterpart_needed
example (h : Strict (Could a Eq x) (Could a C x) ∨ Strict (Must a C x) (Must a Eq x)) :
    C x x ∧ ∃ y, C x y ∧ y ≠ x := by
  have n : ¬ Implies (C x) (Eq x) := by
    intro sub
    rcases h with poss | nec
    · obtain ⟨p,k,bad⟩ := poss.converseFails
      exact bad ((could_iff a C Eq x).mpr sub p k)
    · obtain ⟨p,k,bad⟩ := nec.converseFails
      exact bad ((must_iff a Eq C x).mpr sub p k)
  constructor
  · rcases h with poss | nec
    · exact (could_iff a Eq C x).mp poss.forward _ rfl
    · exact (must_iff a C Eq x).mp nec.forward _ rfl
  · obtain ⟨y,c,ne⟩ := not_implies_iff.mp n
    exact ⟨y,c,Ne.symm ne⟩
end Candidates

section Dependents
open Dependence Quantified

-- probe: asymmetric_unrestricted
example : Conflict (Asymmetric (W := Bool) false true) (Covary false true) := by
  obtain ⟨⟨m,a⟩,⟨n,b⟩,_⟩ := asymmetric_conflict
  exact ⟨⟨m.val,a⟩,⟨n.val,b⟩,fun ⟨_,h,k⟩ => h.2 ((covary_iff _ _ _).mp k).2⟩

-- probe: uniform_exact
example {W D : Type} (x : D) (K : D → Prop) (E : Domain W D) :
    (Uniform x (fun _ => K) E → FixedMember x K E) ↔ Possible x E ∨ ∃ y, K y := by
  by_cases p : Possible x E
  · exact ⟨fun _ => .inl p,fun _ => (fixed_iff x K ⟨E,p⟩).mpr⟩
  have n : ∀ w, ¬ E w x := fun w a => p ⟨w,a⟩
  constructor
  · intro h
    obtain ⟨y,k,_⟩ := h ⟨x,fun w e => (n w e).elim⟩
    exact .inr ⟨y,k⟩
  · rintro (e|⟨y,k⟩) _
    · exact (p e).elim
    · exact ⟨y,k,fun w e => (n w e).elim⟩

-- probe: rigid_eligibility
example {W D : Type} (x y : D) (F : Domain W D) :
    Implies (Rigid x y) (Generic x F) ↔ ∀ w, F w x ∨ F w y := by
  constructor
  · intro h w
    obtain ⟨z,e,k⟩ := h (fun _ z => z = x ∨ z = y) (fun _ _ => .inr rfl) w (.inl rfl)
    rcases e with rfl | rfl
    · exact .inl k
    · exact .inr k
  · rintro h E r w p
    rcases h w with e | e
    · exact ⟨x,p,e⟩
    · exact ⟨y,r w p,e⟩

-- probe: fixed_unrestricted
example : Strict (FixedMember (W := Bool) none bearer) (Generic none (fun _ => bearer)) :=
  expandStrict fixed_strict (fun _ ⟨y,k,r⟩ w a => ⟨y,r w a,k⟩)
end Dependents

section Essential
open Essence

-- Only subjects having a necessary predication need an essential comparison point.
-- probe: essence_population
example {W D P : Type} (m : Model W D P) (h : Invariant m) :
    Analysis m ↔ Sound m ∧ ∀ x, (∃ p, Conditional x p m) → ∃ q, m.essential x q := by
  constructor
  · exact fun a => ⟨fun x p => (a x p).mp,fun x ⟨p,k⟩ => ⟨p,(a x p).mpr k⟩⟩
  · rintro ⟨s,pop⟩ x p
    refine ⟨s x p,fun k => ?_⟩
    obtain ⟨q,e⟩ := pop x ⟨p,k⟩
    exact (h x q p (fun w a => ⟨fun _ => k w a,fun _ => s x q e w a⟩)).mp e

-- probe: essence_soundness
example : ∃ m : Model Unit Unit Unit, PopulatedEssence m ∧ Invariant m ∧ ¬ Analysis m :=
  ⟨⟨fun _ _ => True,fun _ _ _ => False,fun _ _ => True⟩,
    fun _ => ⟨(),trivial⟩,fun _ _ _ _ => Iff.rfl,fun h => (h () ()).mp trivial () trivial⟩

-- probe: essence_weakened
example : Strict (Categorical (W := Bool) () ()) (Conditional () ()) ∧
    Separates (Sound (W := Bool) (D := Unit) (P := Bool)) Invariant ∧
    Separates (Invariant (W := Unit) (D := Unit) (P := Unit)) Analysis := by
  obtain ⟨m,a,b⟩ := sound_separates
  obtain ⟨n,c,d⟩ := empty_separates
  exact ⟨expandStrict categorical_strict (categorical_implies _ _),⟨m.val,a,b⟩,⟨n.val,c,d⟩⟩

-- Preserve containment, availability and the modal analysis, but drop the
-- direction from co-presence to the individual's membership predication.
-- probe: singleton_gap
example : ∃ m : Model Bool Bool Bool, Analysis m ∧ SingletonExists false true m ∧
    Inessential false false m ∧ Sound m ∧ m.essential true true ∧
    (∀ w, m.holds true w true ↔ m.present w false ∧ m.present w true) ∧
    (∀ w, m.holds false w false → m.present w false ∧ m.present w true) ∧
    Dependence.Possible true m.present := by
  let m : Model Bool Bool Bool := ⟨fun _ _ => True,
    fun p _ x => x = true ∧ p = true,fun x p => x = true ∧ p = true⟩
  exact ⟨m,fun _ _ => ⟨fun a _ _ => a,fun h => h false trivial⟩,
    fun _ _ => trivial,fun h => Bool.false_ne_true h.1,fun _ _ a _ _ => a,
    ⟨rfl,rfl⟩,fun _ => ⟨fun _ => ⟨trivial,trivial⟩,fun _ => ⟨rfl,rfl⟩⟩,
    fun _ _ => ⟨trivial,trivial⟩,false,trivial⟩
end Essential

section Grounds
open Grounding

-- probe: direct_descent_gap
example : ∃ g : Relation Nat, (∀ x, ¬ g x x) ∧ WellFounded g ∧ ¬ Founded g := by
  let g := fun x y : Nat => y = x + 1
  have wf : WellFounded g := by
    constructor
    intro n
    induction n with
    | zero => exact .intro 0 (by intro y e; cases e)
    | succ n ih =>
      exact .intro _ (fun y e => Nat.succ.inj (show n+1 = y+1 from e) ▸ ih)
  refine ⟨g,fun x e => Nat.succ_ne_self x e.symm,wf,?_⟩
  intro h
  obtain ⟨y,f,e | e⟩ := h 2
  · exact f 1 e
  · exact f 0 (by unfold g at *; omega)

-- probe: transitive_descent
example : Comparison.Strict (restrict (Frame.Transitive (W := Nat)) WellFounded)
    (restrict Frame.Transitive Founded) :=
  ⟨descent,⟨⟨ladder,ladder_strict.trans⟩,ladder_founded,ladder_regress⟩,
    ⟨⟨Nat.lt,fun _ _ _ => Nat.lt_trans⟩,Nat.lt_wfRel.wf⟩⟩

-- Only edges from fundamental facts need to compose with another edge.
-- probe: root_edges
example {F : Type} (g : Relation F) (wf : WellFounded g)
    (compose : ∀ x y z, Fundamental g x → g x y → g y z → g x z) : Founded g := by
  intro z
  induction z using wf.induction with
  | h z ih =>
    by_cases step : ∃ y, g y z
    · obtain ⟨y,e⟩ := step
      obtain ⟨x,f,rfl|k⟩ := ih y e
      · exact ⟨_,f,.inr e⟩
      · exact ⟨x,f,.inr (compose x y z f k e)⟩
    · exact ⟨z,fun _ h => step ⟨_,h⟩,.inl rfl⟩
end Grounds

section Ranges
open Inventory

-- probe: novel_exact
example {W D : Type} (a : W) (m : Model W D) :
    ActualistAt a m ∧ BroadAt a m ↔ ¬ Novel a m :=
  joint_range_iff a m

-- probe: inventory_variants
example :
    (∃ m : Model Bool Bool, Novel false m ∧ ¬ PossibilistAt false m) ∧
    (∃ m : Model Bool Bool, Global m ∧ Variation m) ∧
    (∃ m : Model Bool (Option Bool), ActualistAt false m ∧ BroadAt false m ∧
      ¬ PossibilistAt false m) :=
  ⟨⟨localOnly Eq,⟨true,⟨true,rfl⟩,Bool.false_ne_true⟩,fun ⟨_,c,n⟩ => n c⟩,
    ⟨total Eq,fun _ _ h => h,false,true,⟨true,rfl⟩,Bool.false_ne_true⟩,
    ⟨localOnly (fun _ _ => True),fun _ h => h,fun _ _ => trivial,fun ⟨_,c,n⟩ => n c⟩⟩
end Ranges

section Governance
open Laws

-- probe: standards_vary
example : ∃ f : Bool → Study Bool Unit Bool,
    (∀ x, Inference (f x)) ∧ (∀ x y, (f x).axioms = (f y).axioms) ∧
    (∀ x, Law (f x) (false,true) ↔ Governs (f x) (false,true)) ∧
    (f true).actual = (f false).actual ∧ Governs (f true) (false,true) ∧
    ¬ Governs (f false) (false,true) ∧ ¬ FixedStandards f := by
  let f := fun x => study x false x
  have law (x) : Law (f x) (false,true) ↔ x = true :=
    (study_law x false x).trans (and_iff_left rfl)
  refine ⟨f,fun _ _ _ _ _ => trivial,fun _ _ => rfl,
    fun x => (law x).trans ⟨fun h => ⟨rfl,rfl,h⟩,fun h => h.2.2⟩,rfl,
    ⟨rfl,rfl,rfl⟩,fun h => Bool.false_ne_true h.2.2,?_⟩
  intro fixed
  have e := congrFun (supervenes f fixed true false rfl) (false,true)
  exact Bool.false_ne_true ((law false).mp (e.mp ((law true).mpr rfl)))

-- probe: law_target_only
example {X : Type} (f : X → Study Bool Unit Bool)
    (h : Determines (fun x => (f x).actual) (fun x => Law (f x) (false,true)))
    (a : ∀ x, Law (f x) (false,true) ↔ Governs (f x) (false,true)) :
    ¬ ∃ x y, (f x).actual = (f y).actual ∧ Governs (f x) (false,true) ∧
      ¬ Governs (f y) (false,true) :=
  fun ⟨x,y,e,k,n⟩ => n ((a y).mp ((h x y e).mp ((a x).mpr k)))

-- probe: laws_free
example : Independent (fun s : Study Bool Unit Bool => Law s (false,true))
    (fun s => Governs s (false,true)) :=
  expandIndependent Laws.independent
end Governance

section Parts
open Mereology

-- probe: atomism_carrier
example : Conflict (Atomic (A := Nat)) Atomless ∧
    Compatible (Atomic (A := Empty)) Atomless := by
  obtain ⟨⟨p,a⟩,⟨q,b⟩,_⟩ := atomism_conflict
  refine ⟨⟨⟨p.val,a⟩,⟨q.val,b⟩,?_⟩,⟨Eq,fun x => Empty.elim x,fun x => Empty.elim x⟩⟩
  rintro ⟨_,h,k⟩
  obtain ⟨x,_,e⟩ := h 0
  obtain ⟨y,g,n⟩ := k x
  exact n (e y g)

-- probe: regions_without_supplement
example :
    Strict (fun p : {r : Relation Regions.Region // Parthood r} => WellFounded (Proper p.val))
      (fun p => Atomic p.val) := by
  obtain ⟨d,_,wf⟩ := discrete Regions.Region
  exact ⟨fun p => atomic_of_wellFounded _ p.property,
    ⟨⟨Regions.part,Regions.order⟩,Regions.atomic,Regions.not_wellFounded⟩,⟨⟨Eq,d⟩,wf⟩⟩

-- probe: overlap_preorder
example {A : Type} (r : Relation A) (refl : Frame.Reflexive r) (tr : Frame.Transitive r) :
    StrongSupplementation r ↔ ∀ x y, r x y ↔ ∀ z, Overlap r z x → Overlap r z y := by
  constructor
  · intro s x y
    constructor
    · exact fun p _ ⟨u,a,b⟩ => ⟨u,a,tr _ _ _ b p⟩
    · intro h
      apply Classical.byContradiction
      intro n
      obtain ⟨z,hz,no⟩ := s x y n
      exact no (h z ⟨z,refl z,hz⟩)
  · intro h x y n
    apply Classical.byContradiction
    intro no
    apply n
    apply (h x y).mpr
    rintro z ⟨u,a,b⟩
    have k : Overlap r u y := Classical.byContradiction fun d => no ⟨u,b,d⟩
    obtain ⟨v,e,f⟩ := k
    exact ⟨v,tr _ _ _ e a,f⟩
end Parts

section Resemblance
open Nominalism Identity

-- probe: unlinked_clusters
example : ∃ m : Profile Bool Unit, Perfect m ∧ ¬ Implies (Cluster m) (Predicable m) ∧
    PII (Cluster m) ∧ ¬ PII (Predicable m) := by
  let m : Profile Bool Unit := ⟨fun _ _ => True,Eq,Eq.refl,fun _ _ e => e.symm⟩
  have singleton (x : Bool) : Cluster m (Eq x) :=
    ⟨fun _ _ a b => a.symm.trans b, fun _ h => (h x rfl).symm⟩
  refine ⟨m,fun _ _ => ⟨(),fun _ _ => trivial⟩,?_,
    fun x y h => (h (Eq x) (singleton x)).mp rfl,?_⟩
  · intro all
    obtain ⟨p,e⟩ := all _ (singleton false)
    exact Bool.false_ne_true ((congrFun e true).mpr trivial)
  · intro pii
    apply Bool.false_ne_true
    apply pii
    rintro _ ⟨_,rfl⟩
    exact Iff.rfl

-- probe: nesting_local
example {D P : Type} (m : Profile D P) (p q : P)
    (closed : Closed m (m.applies p)) (pair : Pairwise m (m.applies q))
    (sub : Implies (m.applies p) (m.applies q)) : Equivalent (m.applies p) (m.applies q) :=
  fun x => ⟨sub x,fun hx => closed x (fun y hy => pair x y hx (sub y hy))⟩

-- probe: indiscernibility_transfer
example {D P : Type} (m : Profile D P)
    (bridge : ∀ x y, Indiscernible (Predicable m) x y ↔ Indiscernible (Cluster m) x y) :
    PII (Predicable m) ↔ PII (Cluster m) :=
  ⟨fun h x y k => h x y ((bridge x y).mpr k),fun h x y k => h x y ((bridge x y).mp k)⟩
end Resemblance

section Slices
open Persistence Mereology

-- probe: occupied_once
example {T D : Type} (m : Model T D) (occupied : ∃ t, m.present t m.subject) :
    ¬ (Unsliced m ∧ Sliced m) := by
  obtain ⟨t,p⟩ := occupied
  rintro ⟨u,s⟩
  obtain ⟨x,e⟩ := s t p
  exact u t x e

-- probe: empty_lifetime
example : ∃ m : Model Bool (Option Bool), Parthood m.part ∧
    (∀ x y, m.part x y → ∀ t, m.present t x → m.present t y) ∧
    (∀ t, ∃ x, m.present t x) ∧ Unsliced m ∧ Sliced m := by
  let m : Model Bool (Option Bool) := ⟨none,Eq,fun t x => x = some t⟩
  refine ⟨m,(discrete _).1,?_,fun t => ⟨some t,rfl⟩,?_,?_⟩
  · exact fun x y e _ p => (show x = y from e) ▸ p
  · rintro t x h
    have e : x = none := h.1
    have a : x = some t := h.2.1.1
    cases e.symm.trans a
  · intro t h
    cases h

-- probe: two_dates
example {T D : Type} (m : Model T D) (all : AllPartsPresent m)
    (two : ∃ t u, t ≠ u ∧ m.present t m.subject ∧ m.present u m.subject) :
    Unsliced m := by
  obtain ⟨t,u,n,a,b⟩ := two
  exact fun _ x s => n ((s.2.1.2 t (all t a x s.1)).trans (s.2.1.2 u (all u b x s.1)).symm)

-- probe: one_date
example : ∃ m : Model Unit Unit, Parthood m.part ∧ (∀ x, ∃ t, m.present t x) ∧
    (∀ x y, m.part x y → ∀ t, m.present t x → m.present t y) ∧
    AllPartsPresent m ∧ ¬ Unsliced m :=
  ⟨⟨(),Eq,fun _ _ => True⟩,(discrete _).1,fun _ => ⟨(),trivial⟩,
    fun _ _ _ _ _ => trivial,fun _ _ _ _ => trivial,
    fun no => no () () ⟨rfl,⟨trivial,fun _ _ => rfl⟩,fun _ _ _ => ⟨(),rfl,rfl⟩⟩⟩

-- probe: weaker_fusion
example {T D : Type} (m : Model T D) (tr : Frame.Transitive m.part)
    (real : ∀ x, m.part x m.subject → ∃ t, m.present t x ∧ m.present t m.subject)
    (h : Sliced m) : SliceFusion m := by
  intro z
  constructor
  · rintro ⟨y,a,b⟩
    obtain ⟨t,py,ps⟩ := real y b
    obtain ⟨x,hx⟩ := h t ps
    obtain ⟨u,h1,h2⟩ := hx.2.2 y b py
    exact ⟨t,x,hx,u,tr _ _ _ h2 a,h1⟩
  · rintro ⟨t,x,hx,u,hu,k⟩
    exact ⟨u,hu,tr _ _ _ k hx.1⟩

-- probe: slice_gap
example : ∃ m : Model Bool (Option Bool), Background m ∧ SliceFusion m ∧ ¬ LocalParts m ∧
    ¬ Sliced m := by
  let m := history (fun t => t = false)
  exact ⟨m,history_background _,incomplete_fusion.1,fun h =>
    incomplete_fusion.2 ((sliced_iff ⟨m,history_background _,h⟩).mpr incomplete_fusion.1),
    incomplete_fusion.2⟩
end Slices

section Stages
open PersonalIdentity PersonalIdentity.FissionScope

-- probe: forward_free
example :
    Strict (Fits Crossed.time) (fun R => Local Crossed.time (Continuous R)) ∧
    Strict (Exact DelayedSplit.date) (Fits DelayedSplit.date) ∧
    Strict (fun R => Exact Skipped.time (Continuous R)) (Fits Skipped.time) :=
  ⟨expandStrict Crossed.strict
    (fun R h => fits_local _ _ ((fits_continuous _ R).mp h)),
    expandStrict Delayed.exact_strict (fun _ ⟨p,s,h,_⟩ => ⟨p,s,h⟩),
    expandStrict Skipped.strict (fun R ⟨p,s,h,_⟩ => (fits_continuous _ R).mpr ⟨p,s,h⟩)⟩

-- probe: gap_rivals
example : ∃ r : Relation (Fin 3), Forward Skipped.time r ∧ Local Skipped.time r ∧
    Fits Skipped.time r ∧ ¬ Exact Skipped.time (Continuous r) := by
  obtain ⟨⟨r,f⟩,ok,no⟩ := Skipped.incomplete
  exact ⟨r,f,fits_local _ _ ok,ok,no⟩

-- probe: local_forward_only
example : Forward SmallCrossed.time SmallCrossed.links ∧
    Local SmallCrossed.time SmallCrossed.links ∧
    ¬ Exact SmallCrossed.time (Continuous SmallCrossed.links) ∧
    ¬ (∀ a b c, SmallCrossed.links a b → SmallCrossed.links a c → b = c) := by
  refine ⟨SmallCrossed.forward,SmallCrossed.no_rivals.1,?_,?_⟩
  · rintro ⟨p,s,h,_⟩
    exact SmallCrossed.conflict.incompatible ⟨p,s,(preserves_iff _ _).mpr h⟩
  · exact fun h => (by decide : (1 : Fin 4) ≠ 3)
      (h 0 1 3 (.inl ⟨rfl,.inl rfl⟩) (.inl ⟨rfl,.inr rfl⟩))

-- probe: two_dates_free
example : Independent (fun R => ¬ Fission TwoDates.time R)
    (fun R => ¬ Merger TwoDates.time R) :=
  expandIndependent TwoDates.independent

-- probe: fusion_unrestricted
example : Separates (fun r => ¬ Fission Fusion.time r)
    (fun r => ∃ person : Split.Stage → Split.Stage, Single Fusion.time person ∧ Preserves r person) := by
  obtain ⟨r,h,k⟩ := Fusion.no_split_insufficient
  exact ⟨r.val,h,k⟩

-- probe: simultaneous_fork
example : ∃ r : Relation Bool, ¬ Fission (fun _ => 0) r ∧
    ¬ Equivalent (Pairs r) (Pairs (PersonalIdentity.UniqueAt (fun _ => 0) r)) :=
  ⟨fun _ _ => True,fun ⟨_,_,_,lt,_⟩ => Nat.lt_irrefl 0 lt,
    fun h => Bool.false_ne_true (((h (false,false)).mp trivial).2 true rfl trivial)⟩

-- Adjacency can be replaced by synchronization of rivals. Unrelated links
-- can have different durations. Only links with a shared endpoint are compared.
-- probe: rival_dates
example {S : Type} (date : S → Nat) (r : Relation S) (fwd : Forward date r)
    (outDates : ∀ a b c, r a b → r a c → date b = date c)
    (inDates : ∀ a b c, r a c → r b c → date a = date b) :
    Local date r ↔ (∀ a b c, r a b → r a c → b = c) ∧ (∀ a b c, r a c → r b c → a = b) := by
  constructor
  · rintro ⟨noFork,noJoin⟩
    exact ⟨fun a b c x y => Classical.byContradiction fun ne =>
        noFork ⟨a,b,c,fwd _ _ x,outDates _ _ _ x y,ne,x,y⟩,
      fun a b c x y => Classical.byContradiction fun ne =>
        noJoin ⟨a,b,c,fwd _ _ x,inDates _ _ _ x y,ne,x,y⟩⟩
  · exact fun h => ⟨fun ⟨_,_,_,_,_,ne,x,y⟩ => ne (h.1 _ _ _ x y),
      fun ⟨_,_,_,_,_,ne,x,y⟩ => ne (h.2 _ _ _ x y)⟩

-- probe: injective_links
example {S : Type} (date : S → Nat) (r : Relation S) (fwd : Forward date r)
    (outgoing : ∀ a b c, r a b → r a c → b = c)
    (incoming : ∀ a b c, r a c → r b c → a = b) :
    Exact date (Continuous r) := by
  have f := continuous_forward date r fwd
  refine ⟨component r,?_,(preserves_iff r _).mp (component_preserves r),?_⟩
  · intro a b e same
    rcases reduce_walk outgoing incoming (walk_iff.mpr same) with eq | ab | ba
    · exact eq
    · exact (Nat.ne_of_lt (f _ _ ab) e).elim
    · exact (Nat.ne_of_lt (f _ _ ba) e.symm).elim
  · intro a b lt same
    rcases reduce_walk outgoing incoming (walk_iff.mpr same) with rfl | ab | ba
    · exact (Nat.lt_irrefl _ lt).elim
    · exact ab
    · exact (Nat.lt_asymm lt (f _ _ ba)).elim
end Stages

section Bundles
open Qualities

-- probe: numerical_sharing
example : Conflict (Particular (D := Bool) (Q := Bool)) Shared ∧
    Trilemma (Particular (D := Bool) (Q := Bool)) UniqueQuality CommonKind := by
  obtain ⟨⟨m,a⟩,⟨n,b⟩,_⟩ := sharing_conflict
  obtain ⟨⟨x,c,d⟩,⟨y,e,f⟩,⟨z,g,h⟩,_⟩ := sharing_trilemma
  have no : ∀ v : Model Bool Bool, Particular v → ¬ Shared v :=
    fun _ p ⟨_,_,_,ne,u,w⟩ => ne (p _ _ _ u w)
  exact ⟨⟨⟨m.val,a⟩,⟨n.val,b⟩,fun ⟨v,k,l⟩ => no v k l⟩,
    ⟨x.val,c,d⟩,⟨y.val,e,f⟩,⟨z.val,g,h⟩,
    fun v p u k => no v p ((shared_iff ⟨v,u⟩).mpr k)⟩

-- probe: bare_limit
example {D Q : Type} (m : Model D Q) (p : Particular m) :
    BundleIdentity m ↔ ∀ x y, (∀ q, ¬ m.has x q) → (∀ q, ¬ m.has y q) → x = y := by
  constructor
  · exact fun h x y a b => h x y fun q => iff_of_false (a q) (b q)
  · intro h x y e
    by_cases a : ∃ q, m.has x q
    · obtain ⟨q,k⟩ := a
      exact p x y q k ((e q).mp k)
    · exact h x y (fun q u => a ⟨q,u⟩) (fun q u => a ⟨q,(e q).mpr u⟩)

-- probe: resembling_replicas
example : NoBare replicas ∧ Particular replicas ∧ CommonKind replicas ∧
    ¬ Shared replicas ∧ BundleIdentity replicas ∧ ¬ QualitativePII replicas :=
  ⟨fun x => ⟨x,rfl⟩,fun _ _ _ h k => h.trans k.symm,
    ⟨false,true,false,true,Bool.false_ne_true,rfl,rfl,trivial⟩,
    fun ⟨_,_,_,ne,h,k⟩ => ne (h.trans k.symm),replica_failure⟩

-- probe: pii_free
example : Strict (QualitativePII (D := Bool) (Q := Bool)) BundleIdentity :=
  expandStrict pii_strict pii_implies
end Bundles

section Sortals
open Substance

-- probe: missing_reidentification
example : ∃ m : History Unit Unit Unit Unit Unit,
    Classified m ∧ Stable m ∧ ¬ SomeSortal m :=
  ⟨⟨id,id,fun _ _ h _ => h,fun _ _ => True,fun _ _ _ => False,
    fun _ _ _ h => h.elim, fun _ _ => True⟩,
    fun _ => ⟨(),trivial⟩,fun _ _ _ => rfl,fun h => (h () () rfl).elim fun _ e => e⟩

-- probe: classification_gap
example : ∃ m : History (Bool × Bool) Bool Bool Bool Bool,
    AllSortals m ∧ ¬ SomeSortal m :=
  ⟨⟨Prod.snd,Prod.fst,fun _ _ h e => Prod.ext e h, fun _ _ => False,
    fun _ _ _ => False,fun _ _ _ h => h.elim,fun _ _ => True⟩,
    fun _ _ _ _ h => h.elim,
    fun h => (h (false,false) _ rfl).elim fun _ e => e⟩

-- probe: careers_free
example : Independent (Unchanging (S := Bool × Bool) (B := Bool) (T := Bool)
    (K := Bool) (Q := Bool × Bool)) ByProfile :=
  expandIndependent qualities_independent
end Sortals

section Dates
open Inventory TemporalOntology Quantified

-- probe: temporal_meeting
example : ∃ m : Model Bool Bool, Presentism m ∧ Growing earlier m ∧ Eternalism m ∧
    ¬ Turnover m ∧ (∀ t, ∃ x, m.occurs t x) := by
  refine ⟨localOnly (fun _ _ => True),fun _ _ e => e,
    fun _ _ => ⟨Or.inl,fun _ => trivial⟩,fun _ _ _ => trivial,?_,fun _ => ⟨true,trivial⟩⟩
  intro eq
  exact Bool.false_ne_true ((congrFun (congrFun eq false) true).mp trivial)

-- probe: past_losses
example {T D : Type} (m : Model T D) (r : Relation T) (h : Growing r m) :
    Presentism m ↔ Increasing r m.occurs := by
  constructor
  · exact fun p u t e x a => p t x ((h t x).mpr (.inr ⟨u,e,a⟩))
  · intro inc t x a
    exact ((h t x).mp a).elim id fun ⟨u,e,k⟩ => inc u t e x k

-- probe: future_entries
example {T D : Type} (m : Model T D) (r : Relation T) (h : Growing r m) :
    Eternalism m ↔ ∀ t x, Dependence.Possible x m.occurs →
      m.occurs t x ∨ ∃ u, r u t ∧ m.occurs u x :=
  ⟨fun g t x e => (h t x).mp (g t x e),fun g t x e => (h t x).mpr (g t x e)⟩

-- probe: range_variation
example {T D : Type} (m : Model T D) : Presentism m ∧ Eternalism m ↔ ¬ Variation m := by
  constructor
  · exact fun h ⟨t,x,e,n⟩ => n (h.1 t x (h.2 t x e))
  · intro v
    have localize (t x) (p : Dependence.Possible x m.occurs) : m.occurs t x :=
      Classical.byContradiction fun n => v ⟨t,x,p,n⟩
    exact ⟨fun t x c => localize t x (m.supported t x c),fun t x e => m.includes t x (localize t x e)⟩

-- Equivalence under past scope exchange is compatible with losses.
-- probe: past_without_locality
example : ∃ m : Model Bool Bool, (∀ t, Equivalent (Tensed (fun t u => earlier u t) m t)
    (Witness (fun t u => earlier u t) m t)) ∧ ¬ Increasing earlier m.occurs :=
  ⟨accumulate earlier Eq,growing_past earlier _ (fun _ _ => Iff.rfl),
    fun h => Bool.false_ne_true (h false true ⟨rfl,rfl⟩ false rfl).symm⟩

-- One individual whose sole occurrence is u detects disconnected dates.
-- probe: chronology_exact
example {T : Type} (r : Relation T) :
    (∀ m : Model T Unit,
      (∀ t, Equivalent (Tensed r m t) (Witness r m t) ∧
        Equivalent (Tensed (fun t u => r u t) m t) (Witness (fun t u => r u t) m t)) →
      Eternalism m) ↔ ∀ t u, t = u ∨ r t u ∨ r u t := by
  constructor
  · intro h t u
    let m : Model T Unit :=
      ⟨fun v _ => v = u,fun v _ => v = u ∨ r v u ∨ r u v,
        fun _ _ e => .inl e,fun _ _ _ => ⟨u,rfl⟩⟩
    apply h m _ t () ⟨u,rfl⟩
    intro v
    refine ⟨(scope_iff _ _ _).mpr ?_,(scope_iff _ _ _).mpr ?_⟩
    · exact fun w e _ a => .inr (.inl ((show w = u from a) ▸ e))
    · exact fun w e _ a => .inr (.inr ((show w = u from a) ▸ e))
  · exact fun c m => (both_iff c m).mpr

-- probe: growth_exact
example {T : Type} (r : Relation T) :
    Implies (Growing (D := Unit) r) (fun m => Increasing r m.counts) ↔
      ∀ u v w, r u v → r v w → w = u ∨ r u w := by
  constructor
  · intro h u v w a b
    let m := accumulate r (fun t (_ : Unit) => t = u)
    rcases h m (fun _ _ => Iff.rfl) v w b () (.inr ⟨u,a,rfl⟩) with e | ⟨_,p,rfl⟩
    · exact .inl e
    · exact .inr p
  · intro close m g v w e x a
    apply (g w x).mpr
    rcases (g v x).mp a with p | ⟨u,f,p⟩
    · exact .inr ⟨v,e,p⟩
    · rcases close u v w f e with eq | rel
      · exact .inl (eq.symm ▸ p)
      · exact .inr ⟨u,rel,p⟩

-- probe: growth_limit
example : ∃ m : Model (Option Nat) Nat, ProperGrowth beforeLimit m ∧
    ¬ (Increasing beforeLimit m.counts ∧ Fresh beforeLimit m) := by
  obtain ⟨m,g,n⟩ := limit_separates
  exact ⟨m,g,fun h => n h.2⟩

-- The greatest past range by inclusion suffices. Its date need not follow
-- every other predecessor of t.
-- probe: range_predecessor
example {T D : Type} (r : Relation T) (m : Model T D) (p : ProperGrowth r m)
    (step : ∀ t, (∀ u, ¬ r u t) ∨
      ∃ v, r v t ∧ ∀ u, r u t → Implies (m.counts u) (m.counts v)) :
    Fresh r m := by
  intro t
  rcases step t with initial | ⟨v,e,large⟩
  · obtain ⟨x,h⟩ := p.2.1 t
    exact ⟨x,h,fun u f => (initial u f).elim⟩
  · obtain ⟨x,h,n⟩ := p.2.2 v t e
    exact ⟨x,h,fun u f k => n (large u f x k)⟩
end Dates

section Worldmates
open Worlds

-- probe: actual_speaker
example {W D : Type} (a : Atlas W D) (s : D) (w : W) :
    Equivalent (actualFor a s) (a.member w) ↔ a.member w s ∧
      ∀ u, a.member u s → Implies (a.member u) (a.member w) := by
  constructor
  · intro h
    obtain ⟨u,q⟩ := a.covered s
    exact ⟨(h s).mp ⟨u,q,q⟩,fun v p x e => (h x).mp ⟨v,p,e⟩⟩
  · exact fun h x => ⟨fun ⟨u,p,q⟩ => h.2 u p x q,fun e => ⟨w,h.1,e⟩⟩

-- probe: overlapping_worlds
example : ∃ a : Atlas Bool Bool, Maximal a ∧ ¬ Isolated a ∧ ¬ Connected a := by
  let a : Atlas Bool Bool :=
    ⟨fun w x => x = false ∨ w = true, Eq,fun _ => ⟨false,.inl rfl⟩,
      fun _ => ⟨true,.inr rfl⟩,by
        intro w u h
        have e := h true
        cases w <;> cases u <;> simp_all⟩
  refine ⟨a,fun _ _ _ p e => (show _ = _ from e) ▸ p,?_,?_⟩
  · exact fun h => Bool.false_ne_true (h false true false false (.inl rfl) (.inl rfl) rfl)
  · exact fun h => Bool.false_ne_true (h true false true (.inl rfl) (.inr rfl))
end Worldmates

end PhilLibTest.MetaphysicalLimits
