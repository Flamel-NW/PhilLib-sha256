import PhilLib

/-!
# Shared names from Fixed through Scale

These tests state what survives each change of representation. Countermodels
exercise the scope restrictions in the vocabulary catalogue.
-/

namespace PhilLibTest.NamesMiddle

open PhilLib

-- Transitivity turns a finite path from a fundamental fact into a direct edge.
-- vocabulary: Founded
example {D : Type} (a : Cosmological.Account D) (t : Frame.Transitive a.explains)
    (wf : Cosmological.Founded a) : Grounding.Founded a.explains :=
  Grounding.has_foundation a.explains t wf

-- The successor relation has a time ranking, but zero need not directly explain two.
-- vocabulary: Founded
example : ∃ a : Cosmological.Account Nat,
    Cosmological.Founded a ∧ ¬ Grounding.Founded a.explains := by
  let a : Cosmological.Account Nat := ⟨fun x y => x + 1 = y, fun _ => False, id⟩
  refine ⟨a, Cosmological.earlier_founded a ?_, ?_⟩
  · intro x y h
    change x + 1 = y at h
    change x < y
    omega
  · intro h
    obtain ⟨y, base, e⟩ := h 2
    change y = 2 ∨ y + 1 = 2 at e
    exact base (y - 1) (show y - 1 + 1 = y by omega)

-- Zero directly grounds every positive number alongside an endless descending path.
-- vocabulary: Founded
example : ∃ a : Cosmological.Account Nat,
    Grounding.Strict a.explains ∧ Grounding.Founded a.explains ∧ ¬ Cosmological.Founded a := by
  let r : Relation Nat := fun x y => 0 < y ∧ (x = 0 ∨ y < x)
  refine ⟨⟨r, fun _ => False, id⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · change ∀ x, ¬ r x x
    intro x h
    unfold r at h
    omega
  · change ∀ x y z, r x y → r y z → r x z
    intro x y z xy yz
    unfold r at *
    omega
  · intro x
    refine ⟨0, fun _ h => Nat.lt_irrefl 0 h.1, ?_⟩
    cases x with
    | zero => exact .inl rfl
    | succ n => exact .inr ⟨Nat.succ_pos n, .inl rfl⟩
  · intro wf
    change WellFounded r at wf
    have impossible : ∀ n, 0 < n → False := by
      intro n
      induction n using wf.induction with
      | h n ih =>
        intro pos
        exact ih (n + 1) ⟨pos, .inr (Nat.lt_succ_self n)⟩ (Nat.succ_pos n)
    exact impossible 1 (by decide)

-- Truth aptitude survives as a separate guard on the two support flags.
-- vocabulary: Gap
example {S A : Type} (m : MoralClaims.Speech S A) :
    MoralClaims.Gap m ↔ ∃ a, m.apt a ∧ Truth.Gap
      ⟨m.data.verdict m.data.actual a = some true, m.data.verdict m.data.actual a = some false⟩ := by
  unfold MoralClaims.Gap Truth.Gap
  refine exists_congr fun a => and_congr_right fun _ => ?_
  cases m.data.verdict m.data.actual a with
  | none => simp
  | some b => cases b <;> simp

section Voting

open SocialChoice Condorcet Sen.RightsScope

-- Preserve the order of the two people when repackaging their strict ballots.
-- vocabulary: Profile
example (p : Sen.RightsScope.Profile) :
    ∃ q : SocialChoice.Profile Bool Candidate,
      (q false).above = p.1.val ∧ (q true).above = p.2.val :=
  ⟨fun b => if b then ⟨p.2.val, p.2.property⟩ else ⟨p.1.val, p.1.property⟩, rfl, rfl⟩

-- Independence across all profiles survives restriction even if no output ranking is imposed.
-- vocabulary: IIA
example (D : Sen.RightsScope.Profile → Prop) (F : Welfare Bool Candidate)
    (h : SocialChoice.IIA F) :
    Sen.RightsScope.IIA D (fun p => F (fun b =>
      if b then ⟨p.2.val, p.2.property⟩ else ⟨p.1.val, p.1.property⟩)) := by
  intro p _ q _ x y same
  apply h
  intro b
  cases b
  · exact same.1
  · exact same.2

-- A strict part can serve as Sen's order exactly when the preorder has no distinct ties.
-- vocabulary: Order
example (r : Closeness.Order Candidate) :
    (∃ s : Sen.Order, ∀ x y, s.val x y ↔ r.le x y ∧ ¬ r.le y x) ↔
    ∀ x y, r.le x y → r.le y x → x = y := by
  constructor
  · rintro ⟨s, exactPart⟩ x y xy yx
    apply Classical.byContradiction
    intro ne
    rcases s.property.total ne with h | h
    · exact ((exactPart x y).mp h).2 yx
    · exact ((exactPart y x).mp h).2 xy
  · intro ties
    refine ⟨⟨fun x y => r.le x y ∧ ¬ r.le y x, ?_⟩, fun _ _ => Iff.rfl⟩
    refine ⟨fun x h => h.2 (r.refl x), ?_, ?_⟩
    · intro x y z xy yz
      exact ⟨r.trans x y z xy.1 yz.1, fun zx => xy.2 (r.trans y z x yz.1 zx)⟩
    · intro x y ne
      rcases r.total x y with xy | yx
      · exact .inl ⟨xy, fun yx => ne (ties x y xy yx)⟩
      · exact .inr ⟨yx, fun xy => ne (ties x y xy yx)⟩

-- One strict gain is enough for a distributive improvement even when the second person ties.
-- vocabulary: Pareto
example :
    let first : Preference Distribution.Allocation := fun a b => b.1 < a.1
    let second : Preference Distribution.Allocation := fun a b => b.2 < a.2
    ∃ r, Sen.Unanimous first second r ∧
      ∃ x y, Distribution.Pareto x y ∧ ¬ r x y := by
  intro first second
  refine ⟨fun x y => first x y ∧ second x y, fun _ _ a b => ⟨a, b⟩, (1, 0), (0, 0), ?_⟩
  unfold Distribution.Pareto first second
  decide

end Voting

-- The verdict projection must distinguish all meanings that occur at the chosen uses.
-- vocabulary: Internal
example {X I M E : Type} (p : Language.Externalism.Profile X I M E) (code : M → Prop)
    (faithful : ∀ x y, code (p.meaning x) = code (p.meaning y) → p.meaning x = p.meaning y) :
    Language.Externalism.Internal p ↔ Reliability.Internal p.state (code ∘ p.meaning) :=
  ⟨fun h x y e => congrArg code (h x y e), fun h x y e => faithful x y (h x y e)⟩

-- A theorem of all best systems yields a true presentation and a true contrapositive.
-- vocabulary: Law
example {P D I : Type} (s : Laws.Study P D I) (g : P × P) (h : Laws.Law s g) :
    let l : Ravens.Law D := ⟨s.actual g.1, s.actual g.2⟩
    ∀ x, l.holds x ∧ l.contrapose.holds x := by
  intro l x
  have k : l.holds x := Laws.law_regular s g h x
  exact ⟨k, (Ravens.contraposition l x).mp k⟩

-- Cross products of successes and failures agree with the row-total comparison.
-- vocabulary: Neutral
example (m : Evil.Alternatives) (s : Ravens.Scope.Sample) (x : Ravens.Observation)
    (a : m.residual.yes = s.hit x) (b : m.theism.yes = s.miss x)
    (c : m.residual.yes + m.residual.no = s.yes)
    (d : m.theism.yes + m.theism.no = s.no) :
    Evil.Neutral m ↔ Ravens.Scope.Neutral x s := by
  unfold Evil.Neutral Ravens.Scope.Neutral
  rw [← a, ← b, ← c, ← d, Nat.mul_add, Nat.mul_add,
    Nat.mul_comm m.theism.yes m.residual.yes]
  omega

section Licenses

open Language.MaterialInference

-- Unary extraction preserves singleton judgments and can still lose a joint inference.
-- vocabulary: Practice
example :
    ∃ p q : Practice Letter,
      (∀ x y, (unary p).allows x y ↔ (unary q).allows x y) ∧
      ∃ Γ conclusion, p.gives Γ conclusion ∧ ¬ q.gives Γ conclusion := by
  obtain ⟨⟨Γ, conclusion⟩, pos, neg⟩ := jointly_strict.converseFails
  exact ⟨paired, generated (unary paired), fun x y =>
    (recovers (unary paired) x y).symm, Γ, conclusion, pos, neg⟩

end Licenses

-- A numerical report equality corresponds to passing each other's cutoffs.
-- vocabulary: Rate
example (a b : Agreement.Rate) :
    Agreement.Same a b ↔
      Reliability.Meets (Standards.asCutoff a) (Standards.asCutoff b) ∧
      Reliability.Meets (Standards.asCutoff b) (Standards.asCutoff a) := by
  obtain ⟨f, g⟩ := Standards.rate_iff (Standards.asCutoff a) (Standards.asCutoff b)
  exact f.trans g

-- Numerical equality and exact round trips can hold for distinct unreduced records.
-- vocabulary: Rate
example : ∃ r s : Reliability.Rate, r ≠ s ∧
    Agreement.Same (Standards.asReport r) (Standards.asReport s) ∧
    Standards.asCutoff (Standards.asReport r) = r ∧
    Standards.asCutoff (Standards.asReport s) = s :=
  ⟨⟨1, 2, by decide, by decide⟩, ⟨2, 4, by decide, by decide⟩,
    fun h => (show 1 ≠ 2 by decide) (congrArg Reliability.Rate.hits h), rfl, rfl, rfl⟩

-- Apply closure at the actual point of the episode to its own target.
-- vocabulary: Relevant
example (e : FalseLemmas.Episode) (p : Intension e.W)
    (hp : Epistemology.Relevant e.model e.actual p)
    (imp : Epistemology.Relevant e.model e.actual (fun w => p w → e.target w)) :
    FalseLemmas.Relevant e ∧ Epistemology.Relevant e.model e.actual e.target := by
  have result := Epistemology.relevant_closed e.model e.actual p e.target hp imp
  exact ⟨result, result⟩

-- Coverage and sound coding transfer exception-sensitive reliability at a perfect cutoff.
-- vocabulary: Reliable
example {D S F T : Type} [DecidableEq T] (p : MathAccess.Practice D S)
    (kind : F → T) (s : Reliability.Sample F) (claim : Reliability.Token F → S)
    (coverage : ∀ a, (p.accepts a ∧ ¬ p.excepted a) ↔
      ∃ t ∈ Reliability.population kind s, claim t = a)
    (coding : ∀ t ∈ Reliability.population kind s, t.correct = true ↔ p.correct (claim t)) :
    MathAccess.Reliable p ↔ Reliability.Reliable kind ⟨1, 1, by decide, by decide⟩ s := by
  rw [Reliability.perfect_iff]
  constructor
  · intro h t mem
    obtain ⟨acc, valid⟩ := (coverage (claim t)).mpr ⟨t, mem, rfl⟩
    exact (coding t mem).mpr (h _ acc valid)
  · intro h a acc valid
    obtain ⟨t, mem, rfl⟩ := (coverage a).mp ⟨acc, valid⟩
    exact (coding t mem).mp (h t mem)

-- Reason edges run toward support and borrowing edges run from lender to recipient.
-- vocabulary: Rooted
example (s : Regress.System) {D : Type} (h : Language.Transmission.History s.Claim D)
    (base : ∀ x, s.basic x ↔ ∃ d, h.dub x d)
    (edge : ∀ x y, s.reason x y ↔ h.borrows y x) :
    Regress.Foundations s ↔ Language.Transmission.Rooted h := by
  constructor
  · intro roots x
    induction roots x with
    | base a b =>
      obtain ⟨d, dub⟩ := (base a).mp b
      exact ⟨d, .start dub⟩
    | step a b r _ ih =>
      obtain ⟨d, path⟩ := ih
      exact ⟨d, .pass path ((edge a b).mp r)⟩
  · intro roots x
    obtain ⟨d, path⟩ := roots x
    induction path with
    | start dub => exact .base _ ((base _).mpr ⟨_, dub⟩)
    | pass _ link ih => exact .step _ _ ((edge _ _).mpr link) ih

-- Subtracting the initial value preserves strict comparison throughout the bounded interval.
-- vocabulary: Scale
example (n k : Nat) (hk : 0 < k) (kn : k ≤ n) (f : Distribution.Scale n) :
    ∃ u : Decision.Scale 0 k, (∀ i, u.u i = f.val i - f.val 0) ∧
      ∀ i j, i < j → j ≤ n → u.u i < u.u j := by
  refine ⟨⟨fun i => f.val i - f.val 0, Nat.sub_self _, ?_⟩, fun _ => rfl, ?_⟩
  · have h := f.property 0 k hk kn
    omega
  · intro i j ij jn
    change f.val i - f.val 0 < f.val j - f.val 0
    have h := f.property i j ij jn
    have low : f.val 0 ≤ f.val i := by
      cases i with
      | zero => exact Nat.le_refl _
      | succ i => exact Nat.le_of_lt (f.property _ _ (Nat.succ_pos i) (by omega))
    omega

-- Two benchmark conditions do not force monotonicity at a third level.
-- vocabulary: Scale
example : ∃ u : Decision.Scale (0 : Nat) 1, ¬ ∃ f : Distribution.Scale 2, f.val = u.u := by
  refine ⟨⟨fun i => if i = 1 then 1 else 0, rfl, by decide⟩, ?_⟩
  rintro ⟨f, eq⟩
  have lt := f.property 1 2 (by decide) (by decide)
  rw [eq] at lt
  exact (show ¬ (1 : Nat) < 0 by decide) lt

end PhilLibTest.NamesMiddle

namespace PhilLibTest.MoreMiddle

open PhilLib

section UnaryPredicates

open Language.Monadic

variable {P V D : Type} {L : FO.Signature}

-- Map each unary symbol to a first-order predicate of arity one.
private def embedMonadic (symbols : P → L.rel 1) {V : Type} : Formula P V → FO.Formula L V
  | .pred p x => .pred (symbols p) (fun _ => .var x)
  | .eq x y => .eq (.var x) (.var y)
  | .neg p => .neg (embedMonadic symbols p)
  | .conj p q => .conj (embedMonadic symbols p) (embedMonadic symbols q)
  | .ex p => .ex (embedMonadic symbols p)

-- Interpreting unary symbols by their first-order counterparts preserves truth through arbitrary binders.
-- vocabulary: Formula
example (symbols : P → L.rel 1) (m : FO.Model L D) (p : Formula P V) (ρ : V → D) :
    FO.eval m ρ (embedMonadic symbols p) ↔
      eval (fun a d => m.rel (symbols a) (fun _ => d)) ρ p := by
  induction p with
  | pred | eq => exact Iff.rfl
  | neg _ ih => exact not_congr (ih ρ)
  | conj _ _ left right => exact and_congr (left ρ) (right ρ)
  | ex _ ih =>
    refine exists_congr fun d => ?_
    have env : FO.extend ρ d = extend ρ d := by funext x; cases x <;> rfl
    exact (and_iff_right trivial).trans (by rw [← env]; exact ih _)

end UnaryPredicates

-- Choosing one newcomer at each natural stage produces a sequence with no repeated response.
-- vocabulary: Fresh
example {D : Type} (m : Inventory.Model Nat D) (h : TemporalOntology.Fresh Nat.lt m) :
    ∃ f : Nat → D, (∀ i, m.counts i (f i)) ∧ Regress.Fresh f := by
  let f := fun i => Classical.choose (h i)
  have spec (i) := Classical.choose_spec (h i)
  have present (i) : m.counts i (f i) := (spec i).1
  refine ⟨f, present, ?_⟩
  intro i j ij e
  have earlier : m.counts i (f j) := e ▸ present i
  exact (spec j).2 i ij earlier

-- Borrowing only over eligible causal links recovers reachability from a single initial dubbing.
-- vocabulary: History
example {E : Type} (m : CausalKnowledge.History E) :
    let h : Language.Transmission.History E Unit :=
      ⟨fun x _ => x = m.fact, CausalKnowledge.Link m⟩
    ∀ y d, Language.Transmission.Origin h y d ↔ Frame.Reach (CausalKnowledge.Link m) m.fact y := by
  intro h y d
  constructor
  · intro origin
    induction origin with
    | start eq =>
      change _ = m.fact at eq
      exact eq.symm ▸ Frame.Reach.start
    | pass _ link ih => exact .step ih link
  · intro path
    induction path with
    | start => exact .start rfl
    | step _ edge ih => exact .pass ih edge

-- Pointwise invariance of support transfers to essence if the law's antecedent guards existence.
-- vocabulary: Invariant
example {W D P : Type} (m : Essence.Model W D P) (r : Ravens.Rule W) (atWorld : W)
    (inv : Ravens.Invariant r)
    (read : ∀ x p, m.essential x p ↔
      r ⟨fun w => m.present w x, fun w => m.holds p w x⟩ atWorld) : Essence.Invariant m := by
  intro x p q eq
  rw [read x p, read x q]
  apply inv
  intro w
  exact ⟨fun h ex => (eq w ex).mp (h ex), fun h ex => (eq w ex).mpr (h ex)⟩

-- A response table is determined by its paired inputs even when changing just one defeats the outcome.
-- vocabulary: Joint
example :
    let s : CauseMembership.Case Bool := ⟨true, true, Bool.and⟩
    let p : Language.Externalism.Profile (Bool × Bool) Bool Bool Bool :=
      ⟨Prod.fst, fun z => s.result z.1 z.2, Prod.snd⟩
    Language.Externalism.Joint Prod.snd p ∧ CauseMembership.Alone s ∧ ¬ CauseMembership.Joint s := by
  intro s p
  refine ⟨fun _ _ eq => congrArg p.meaning eq, ⟨⟨rfl, rfl⟩, rfl⟩, ?_⟩
  exact fun joint => Bool.false_ne_true joint.2.2.1

-- Preservation along borrowing edges excludes simultaneous rivals given a unique use per bearer and date.
-- vocabulary: Local
example {S D : Type} (h : Language.Transmission.History S D) (r : S → D) (date : S → Nat)
    (fit : Language.Transmission.Local h r) (single : PersonalIdentity.Single date r) :
    PersonalIdentity.FissionScope.Local date h.borrows := by
  apply PersonalIdentity.FissionScope.fits_local date h.borrows
  refine ⟨fun x y => r x = r y, ?_, ?_⟩
  · exact fun x y d e => single x y d ((congrFun e y).mpr rfl)
  · exact fun _ _ edge => congrArg (fun d y => d = r y) (fit.2 _ _ edge).symm

-- A box over the union of belief and relevance represents knowledge with the same atomic valuation.
-- vocabulary: Model
example {W A : Type} (m : Gettier.Model W) (v : A → Intension W) (a : A) (w : W) :
    let modal : Modal.Model A W := ⟨fun x y => m.belief x y ∨ m.relevant x y, v⟩
    Modal.localTruth W (modal, w) (.box (.atom a)) ↔ Gettier.Knows m (v a) w := by
  intro modal
  exact ⟨fun h => ⟨fun y b => h y (.inl b), fun y r => h y (.inr r)⟩,
    fun h y edge => edge.elim (h.1 y) (h.2 y)⟩

-- For two citizens a shared reason corresponds to a common lower witness, while separate support may diverge.
-- vocabulary: Overlap
example :
    (∀ r : Relation Bool, Civic.Common (fun i z => r z i) ↔ Mereology.Overlap r false true) ∧
    (∃ r : Relation Bool, Mereology.Parthood r ∧ Civic.Overlap (fun i z => r z i) ∧
      ¬ Mereology.Overlap r false true) := by
  constructor
  · intro r
    constructor
    · rintro ⟨z, supports⟩
      exact ⟨z, supports false, supports true⟩
    · rintro ⟨z, one, two⟩
      exact ⟨z, fun i => by cases i <;> assumption⟩
  · refine ⟨Eq, ⟨fun _ => rfl, fun _ _ _ => Eq.trans, fun _ _ h _ => h⟩,
      fun i => ⟨i, rfl⟩, ?_⟩
    rintro ⟨_, a, b⟩
    exact Bool.false_ne_true (a.symm.trans b)

-- Identical summaries of two-person comparisons can mask disagreement on an individual's loss.
-- vocabulary: Pair
example :
    let summary : Distribution.Pair → Population.Pair :=
      fun p => (Population.ofTwo p.1, Population.ofTwo p.2)
    ∃ p q, summary p = summary q ∧ Distribution.Pareto p.1 p.2 ∧ ¬ Distribution.Pareto q.1 q.2 := by
  intro summary
  refine ⟨((2, 1), (1, 1)), ((3, 0), (1, 1)), rfl, ?_⟩
  unfold Distribution.Pareto
  decide

-- Coverage by admissible histories lets an occurrence somewhere witness temporal possibility.
-- vocabulary: Possible
example {T H D : Type} (c : Time.Cone T H) (e : Quantified.Domain T D) (x : D) :
    Time.Possible c (fun t => e t x) ↔ Dependence.Possible x e := by
  constructor
  · rintro ⟨_, t, _, hx⟩
    exact ⟨t, hx⟩
  · rintro ⟨t, hx⟩
    obtain ⟨path, onPath⟩ := c.cover t
    exact ⟨path, t, onPath, hx⟩

section Responses

open Language.TruthConditions

-- If positive responses report knowledge, fitting the data requires knowledge of every sampled truth.
-- vocabulary: Record
example {A T W P : Type} (k : Epistemology.Record A T W) (a : A) (t : T)
    (r : Language.TruthConditions.Record P W) (v : P → Intension W)
    (reports : ∀ w, r.sample w → ∀ p, r.answer w p ↔ k.atDate a t (content v p) w) :
    Fits r v ↔ ∀ w, r.sample w → ∀ p, content v p w → k.atDate a t (content v p) w := by
  constructor
  · exact fun fit w seen p h => (reports w seen p).mp ((fit w seen p).mpr h)
  · intro complete w seen p
    exact (reports w seen p).trans ⟨(k.sound a t).factive _ w, complete w seen p⟩

end Responses

-- A partial name for a fixed step must designate in every completion in addition to the plan requirement.
-- vocabulary: Required
example {D I : Type} (p : Intention.Prospect D I) (d : D) (b : I → Option D) (start : I)
    (stable : ∀ i y, b i = some y → y = d) :
    Language.PartialDesignation.Required (fun _ _ => True) b start
      (fun i y => Intention.Intended (p.finish i) y) ↔
      Intention.Required p d ∧ ∀ i, b i = some d := by
  constructor
  · intro req
    have pair (i) : b i = some d ∧ Intention.Intended (p.finish i) d := by
      obtain ⟨y, e, h⟩ := req i trivial
      obtain rfl := stable i y e
      exact ⟨e, h⟩
    exact ⟨fun i => (pair i).2, fun i => (pair i).1⟩
  · exact fun h i _ => ⟨d, h.2 i, h.1 i⟩

-- Rigid names for two actual objects leave open whether one can exist without the other.
-- vocabulary: Rigid
example :
    ∃ a b : Bool → Bool, Language.Rigid a ∧ Language.Rigid b ∧ a true ≠ b true ∧
      ∃ e f : Quantified.Domain Bool Bool,
        e true = f true ∧ e true (a true) ∧ e true (b true) ∧
        Dependence.Rigid (a true) (b true) e ∧ ¬ Dependence.Rigid (a true) (b true) f := by
  refine ⟨fun _ => false, fun _ => true, fun _ _ => rfl, fun _ _ => rfl, Bool.false_ne_true,
    fun _ _ => True, fun w x => w = true ∨ x = false, ?_, trivial, trivial,
    fun _ _ => trivial, ?_⟩
  · funext x
    exact propext ⟨fun _ => .inl rfl, fun _ => trivial⟩
  · exact fun h => (h false (.inr rfl)).elim Bool.false_ne_true (Ne.symm Bool.false_ne_true)

section Aggregation

open SocialChoice Condorcet

-- The tie-free restriction of an admissible weak rule satisfies independence on every rights domain.
-- vocabulary: Rule
example (F : Weak.Rule Bool Candidate) (h : Weak.Admissible F)
    (D : Sen.RightsScope.Profile → Prop) :
    let rule : Sen.RightsScope.Rule := fun p => F fun voter => Weak.embed
      (if voter then ⟨p.2.val, p.2.property⟩ else ⟨p.1.val, p.1.property⟩)
    Sen.RightsScope.IIA D rule := by
  intro rule p _ q _ x y same
  apply (Weak.restrict_rule h).independent
  intro voter
  cases voter
  · exact same.1
  · exact same.2

end Aggregation

section WaterReports

open Language.Externalism.Water

-- With correctness flags fixed, chemical classification excludes the erroneous XYZ token from the lake comparison.
-- vocabulary: Sample
example :
    let s : Reliability.Sample Sample := ⟨⟨.lake, true⟩, [⟨.rain, true⟩, ⟨.xyz, false⟩]⟩
    let perfect : Reliability.Rate := ⟨1, 1, by decide, by decide⟩
    Reliability.Reliable chemistry perfect s ∧
      ¬ Reliability.Reliable (fun _ => ()) perfect s := by
  intro s perfect
  constructor
  · exact Nat.le_refl 2
  · exact (show ¬ (3 : Nat) ≤ 2 by decide)

end WaterReports

end PhilLibTest.MoreMiddle
