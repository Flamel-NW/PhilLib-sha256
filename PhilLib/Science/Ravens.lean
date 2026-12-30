import PhilLib.Science.Confirmation

/-!
# Hempel's paradox of the ravens

A presentation keeps the antecedent and consequent of a universal conditional
separate. Its content is their material implication at each possible observation.
A support rule records only positive confirmation. Lack of positive support need
not mean disconfirmation.
-/

namespace PhilLib.Ravens

open Comparison

/-- A presentation of a law by antecedent and consequent predicates. -/
structure Law (A : Type) where
  antecedent : A → Prop
  consequent : A → Prop

variable {A : Type}

/-- Evaluate the material conditional at a single object. -/
def Law.holds (h : Law A) (x : A) := h.antecedent x → h.consequent x

/-- Negate both predicates and reverse their order. -/
def Law.contrapose (h : Law A) : Law A :=
  ⟨fun x => ¬ h.consequent x, fun x => ¬ h.antecedent x⟩

/-- The two presentations agree at every observation, regardless of its predicates. -/
theorem contraposition (h : Law A) :
    Equivalent h.holds h.contrapose.holds := by
  intro x
  exact ⟨fun f nh a => nh (f a), fun g a => Classical.byContradiction (fun b => g b a)⟩

/-- A positive confirmation judgment for a presentation and an observed object. -/
abbrev Rule (A : Type) := Law A → A → Prop

/-- Positive clause of Nicod's criterion, with no assumption about other cases. -/
def Positive (r : Rule A) :=
  ∀ h x, h.antecedent x → h.consequent x → r h x

/-- The presentation and its contrapositive receive the same positive support. -/
def ContrapositiveInvariant (r : Rule A) :=
  ∀ h, Equivalent (r h) (r h.contrapose)

/-- Presentations agreeing pointwise on the observation type receive the same support. -/
def Invariant (r : Rule A) :=
  ∀ h k, Equivalent h.holds k.holds → Equivalent (r h) (r k)

/-- Observations falsifying the conditional cannot positively confirm it. -/
def ExcludesCounterexamples (r : Rule A) :=
  ∀ h x, h.antecedent x → ¬ h.consequent x → ¬ r h x

/-- For the designated law, a non-instance of its antecedent gives no positive support. -/
def Irrelevant (h : Law A) (r : Rule A) :=
  ∀ x, ¬ h.antecedent x → ¬ r h x

/-- Full pointwise invariance entails invariance under contraposition. -/
theorem invariant_implies_contrapositive :
    Implies (Invariant (A := A)) ContrapositiveInvariant :=
  fun _ inv h => inv h h.contrapose (contraposition h)

/-- Support a law exactly when its predicates have the same truth value on the object. -/
def matching : Rule A := fun h x => h.antecedent x ↔ h.consequent x

/-- Matching predicates confirm positive instances, respect contraposition and
exclude all counterexamples to the law. -/
theorem matching_properties :
    Positive (matching (A := A)) ∧ ContrapositiveInvariant (matching (A := A)) ∧
      ExcludesCounterexamples (matching (A := A)) := by
  refine ⟨fun _ _ a b => ⟨fun _ => b, fun _ => a⟩, ?_, fun _ _ a nb m => nb (m.mp a)⟩
  intro h x
  constructor
  · exact fun m => ⟨fun nb a => nb (m.mp a), fun na b => na (m.mpr b)⟩
  · exact fun m => ⟨fun a => Classical.byContradiction (fun nb => m.mp nb a),
      fun b => Classical.byContradiction (fun na => m.mpr na b)⟩

/-- The positive clause and contraposition alone force support if neither predicate holds. -/
theorem support_of_neither {r : Rule A} (pos : Positive r) (inv : ContrapositiveInvariant r)
    (h : Law A) (x : A) (ha : ¬ h.antecedent x) (hb : ¬ h.consequent x) :
    r h x :=
  (inv h x).mpr (pos h.contrapose x hb ha)

/-- Matching is the least support rule satisfying the positive clause and
contraposition invariance, with respect to inclusion of support judgments. -/
theorem matching_least {r : Rule A} (pos : Positive r) (inv : ContrapositiveInvariant r)
    (h : Law A) : Implies (matching h) (r h) := by
  intro x m
  by_cases a : h.antecedent x
  · exact pos h x a (m.mp a)
  · exact support_of_neither pos inv h x a (fun b => a (m.mpr b))

/-- Full invariance gives the same support for observations satisfying neither predicate. -/
theorem contrapositive_support {r : Rule A} (pos : Positive r) (inv : Invariant r)
    (h : Law A) (x : A) (ha : ¬ h.antecedent x) (hb : ¬ h.consequent x) :
    r h x :=
  support_of_neither pos (invariant_implies_contrapositive r inv) h x ha hb

/-- If arbitrary predicate presentations are admissible, the equivalent
presentation with a universally true antecedent forces support at every satisfying observation. -/
theorem support_of_satisfaction {r : Rule A} (pos : Positive r) (inv : Invariant r)
    (h : Law A) (x : A) (hx : h.holds x) : r h x := by
  let k : Law A := ⟨fun _ => True, h.holds⟩
  have e : Equivalent h.holds k.holds :=
    fun _ => ⟨fun hy _ => hy, fun hy => hy trivial⟩
  exact (inv h k e x).mpr (pos k x trivial hx)

/-- Full invariance is strictly stronger on any inhabited observation type.
Matching rejects a law with a false antecedent and a true consequent. -/
theorem invariance_strict (x : A) :
    Strict (Invariant (A := A)) ContrapositiveInvariant := by
  refine ⟨invariant_implies_contrapositive, ⟨matching, matching_properties.2.1, ?_⟩,
    ⟨fun h => h.holds, fun _ _ e => e⟩⟩
  intro inv
  let h : Law A := ⟨fun _ => False, fun _ => True⟩
  exact (support_of_satisfaction matching_properties.1 inv h x (fun _ => trivial)).mpr trivial

/-- With counterexamples excluded, positive instances and equivalence invariance
jointly characterize the rule that supports a law exactly where it is satisfied. -/
theorem material_characterization :
    Equivalent (fun r : Rule A => Positive r ∧ Invariant r ∧ ExcludesCounterexamples r)
      (fun r => ∀ h, Equivalent (r h) h.holds) := by
  intro r
  constructor
  · rintro ⟨pos, inv, ex⟩ h x
    exact ⟨fun support a => Classical.byContradiction (fun b => ex h x a b support),
      support_of_satisfaction pos inv h x⟩
  · intro e
    exact ⟨fun h x _ b => (e h x).mpr (fun _ => b),
      fun h k hk x => (e h x).trans ((hk x).trans (e k x).symm),
      fun h x a b s => b ((e h x).mp s a)⟩

/-- Under pointwise invariance any object outside the antecedent suffices for the trilemma. -/
theorem pointwise_trilemma (h : Law A) (x : A) (ha : ¬ h.antecedent x) :
    Trilemma Positive Invariant (Irrelevant h) := by
  constructor
  · exact ⟨fun k => k.holds, fun _ _ _ b _ => b, fun _ _ e => e⟩
  · exact ⟨fun k y => k.antecedent y ∧ k.consequent y,
      fun _ _ a b => ⟨a,b⟩, fun _ hn s => hn s.1⟩
  · exact ⟨fun k y => h.antecedent y ∧ k.holds y,
      fun _ _ e y => and_congr_right (fun _ => e y), fun _ hn s => hn s.1⟩
  · exact fun _ pos inv irr => irr x ha (support_of_satisfaction pos inv h x
      (fun a => False.elim (ha a)))

/-- The pointwise trilemma occurs exactly when some object falls outside the antecedent. -/
theorem pointwise_trilemma_iff :
    Equivalent (fun h : Law A => Trilemma Positive Invariant (Irrelevant h))
      (fun h => ∃ x, ¬ h.antecedent x) := by
  intro h
  constructor
  · intro t
    obtain ⟨r, p, i⟩ := t.pq
    exact Classical.byContradiction (fun hn => t.impossible r p i
      (fun x na _ => hn ⟨x, na⟩))
  · rintro ⟨x, ha⟩
    exact pointwise_trilemma h x ha

/-- An object satisfying neither predicate suffices even with only contraposition invariance.
Each pair of principles has a concrete support rule. -/
theorem contraposition_trilemma (h : Law A) (x : A)
    (ha : ¬ h.antecedent x) (hb : ¬ h.consequent x) :
    Trilemma Positive ContrapositiveInvariant (Irrelevant h) := by
  have full := pointwise_trilemma h x ha
  obtain ⟨r, inv, irr⟩ := full.qr
  exact ⟨⟨matching, matching_properties.1, matching_properties.2.1⟩, full.pr,
    ⟨r, invariant_implies_contrapositive r inv, irr⟩,
    fun _ p i n => n x ha (support_of_neither p i h x ha hb)⟩

/-- The weaker trilemma occurs exactly when some observation satisfies neither predicate.
Otherwise matching itself also respects irrelevance for the designated law. -/
theorem contraposition_trilemma_iff :
    Equivalent (fun h : Law A => Trilemma Positive ContrapositiveInvariant (Irrelevant h))
      (fun h => ∃ x, ¬ h.antecedent x ∧ ¬ h.consequent x) := by
  intro h
  constructor
  · intro t
    apply Classical.byContradiction
    intro hn
    exact t.impossible matching matching_properties.1 matching_properties.2.1
      (fun x na m => hn ⟨x, na, fun b => na (m.mpr b)⟩)
  · rintro ⟨x, ha, hb⟩
    exact contraposition_trilemma h x ha hb

/-- On an inhabited observation type, more laws give rise to the trilemma under
full invariance. A universally true consequent separates the two cases. -/
theorem trilemma_strict (x : A) :
    Strict (fun h : Law A => Trilemma Positive ContrapositiveInvariant (Irrelevant h))
      (fun h => Trilemma Positive Invariant (Irrelevant h)) := by
  constructor
  · intro h t
    obtain ⟨y, ha, _⟩ := (contraposition_trilemma_iff h).mp t
    exact pointwise_trilemma h y ha
  · let h : Law A := ⟨fun _ => False, fun _ => True⟩
    refine ⟨h, pointwise_trilemma h x id, ?_⟩
    intro t
    obtain ⟨_, _, nb⟩ := (contraposition_trilemma_iff h).mp t
    exact nb trivial
  · let h : Law A := ⟨fun _ => False, fun _ => False⟩
    exact ⟨h, contraposition_trilemma h x id id⟩

/-- Hempel's case also gives the trilemma under the stronger pointwise principle. -/
theorem hempel_trilemma (h : Law A) (x : A)
    (ha : ¬ h.antecedent x) (hb : ¬ h.consequent x) :
    Trilemma Positive Invariant (Irrelevant h) :=
  (trilemma_strict x).forward h (contraposition_trilemma h x ha hb)

/-- Two colors crossed with ravens and shoes. -/
inductive Observation where
  | blackRaven | whiteRaven | blackShoe | whiteShoe
  deriving DecidableEq

open Observation

/-- The law whose antecedent is being a raven and whose consequent is being black. -/
def ravensBlack : Law Observation :=
  ⟨fun x => x = blackRaven ∨ x = whiteRaven,
    fun x => x = blackRaven ∨ x = blackShoe⟩

/-- The white shoe makes the general three-way conflict concrete. -/
theorem white_shoe_conflict :
    Conflict (fun r => Positive r ∧ Invariant r) (Irrelevant ravensBlack) :=
  (hempel_trilemma ravensBlack whiteShoe
    (by simp [ravensBlack]) (by simp [ravensBlack])).combine

/-- A black shoe does not positively instantiate the contrapositive. The stronger
assumption allowing arbitrary equivalent reformulations still yields support. -/
theorem black_shoe_support {r : Rule Observation} (pos : Positive r) (inv : Invariant r) :
    r ravensBlack blackShoe :=
  support_of_satisfaction pos inv _ _ (fun _ => .inr rfl)

/-! ## Bayesian comparison in a two-object universe -/

open Confirmation

/-- A possible sample consisting of two ordered objects. -/
abbrev World := Observation × Observation

/-- Both objects satisfy the universal conditional about ravens. -/
def Hypothesis (w : World) := ravensBlack.holds w.1 ∧ ravensBlack.holds w.2
/-- The first of the two observed objects is a white shoe. -/
def Evidence (w : World) := w.1 = whiteShoe

/-- Each of the four hypothesis-evidence cells has a witness. The unobserved
second object can falsify the law in a world where the first object is a white shoe. -/
theorem cells_realized (h e : Bool) :
    ∃ w, (Hypothesis w ↔ h = true) ∧ (Evidence w ↔ e = true) := by
  refine ⟨(if e then whiteShoe else blackRaven, if h then blackRaven else whiteRaven), ?_⟩
  cases h <;> cases e <;> simp [Hypothesis, Evidence, ravensBlack, Law.holds]

/-- Counts in the four cells defined by the actual hypothesis and observation. -/
def cell (t : Table) : Bool → Bool → Nat
  | true, true => t.a
  | true, false => t.b
  | false, true => t.c
  | false, false => t.d

/-- A table can assign positive count only to realizable cells. Repeated samples are allowed. -/
def Admissible (t : Table) :=
  ∀ h e, 0 < cell t h e →
    ∃ w, (Hypothesis w ↔ h = true) ∧ (Evidence w ↔ e = true)

/-- Every admissible Bayesian table in the library can be realized here by
giving each cell's witness the specified multiplicity. -/
theorem all_admissible (t : Table) : Admissible t := fun h e _ => cells_realized h e

/-- Changing the background counts can make the same white-shoe evidence
favor either the hypothesis or its complement, but never both on the same table. -/
theorem opposed_updates :
    Conflict (fun t => Admissible t ∧ Raises t)
      (fun t => Admissible t ∧ Raises (complement t)) := by
  obtain ⟨⟨x, hx⟩, ⟨y, hy⟩, no⟩ := complement_conflict
  exact ⟨⟨x, all_admissible x, hx⟩, ⟨y, all_admissible y, hy⟩,
    fun ⟨t, ⟨_, h⟩, ⟨_, k⟩⟩ => no ⟨t, h, k⟩⟩

/-- A balanced table leaves the hypothesis and its complement unchanged, even
though observing a white shoe is contingent in the sample space. -/
theorem neutral_update :
    ∃ t, Admissible t ∧ 0 < t.b + t.d ∧ ¬ Raises t ∧ ¬ Raises (complement t) := by
  let t : Table := ⟨1, 1, 1, 1, by decide, by decide, by decide⟩
  exact ⟨t, all_admissible t, by simp [t], by simp [Raises, t], by simp [Raises, complement, t]⟩

/-- A local agreement constraint for one observation and one hypothesis.
Other evidential judgments of the rule remain unspecified. -/
def Agrees (t : Table) (r : Rule Observation) :=
  r ravensBlack whiteShoe ↔ Raises t

/-- An invariant rule satisfying Nicod's positive clause can match the Bayesian
verdict on this case exactly for those tables where the evidence raises probability. -/
theorem compatibility_iff_raises :
    Equivalent
      (fun t => Compatible (fun r => Positive r ∧ Invariant r) (Agrees t))
      Raises := by
  intro t
  constructor
  · rintro ⟨_, ⟨pos, inv⟩, agree⟩
    exact agree.mp (contrapositive_support pos inv ravensBlack whiteShoe
      (by simp [ravensBlack]) (by simp [ravensBlack]))
  · intro ht
    refine ⟨fun k => k.holds, ⟨fun _ _ _ b _ => b, fun _ _ e => e⟩, ?_⟩
    exact ⟨fun _ => ht, fun _ h => by simp [ravensBlack] at h⟩

/-- When the white shoe fails to raise probability the disagreement is genuine.
The rule giving no positive support realizes the local Bayesian judgment. -/
theorem nonraising_conflict (t : Table) (hn : ¬ Raises t) :
    Conflict (fun r => Positive r ∧ Invariant r) (Agrees t) :=
  ⟨⟨fun k => k.holds, fun _ _ _ b _ => b, fun _ _ e => e⟩,
    ⟨fun _ _ => False, fun h => h.elim, hn⟩,
    fun h => hn ((compatibility_iff_raises t).mp h)⟩

end PhilLib.Ravens
