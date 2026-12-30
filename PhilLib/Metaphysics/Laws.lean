import PhilLib.Foundations.Semantics
import PhilLib.Logic.Background
import PhilLib.Logic.Determination

/-!
# Regularities, best systems and governing relations

The sentences in this fragment are universal inclusions between predicates.
A comparison of deductive systems supplies its own ordering of simplicity
and strength. The governing relation is a separate input. Its implication
for actual instances is an explicit premise, the inference problem.
-/

namespace PhilLib.Laws

open Comparison Semantics

variable {P D I X : Type}

/-- A generalization F → G holds when each F-instance is a G-instance.
Uninstantiated antecedents are permitted. -/
def Regular : Satisfaction (P × P) (P → D → Prop) :=
  fun actual g => ∀ x, actual g.1 x → actual g.2 x

/-- A stock of true candidate systems. The supplied ranking compares their
overall balance. At least one optimum must be attained. -/
structure Study (P D I : Type) where
  actual : P → D → Prop
  axioms : I → Theory (P × P)
  correct : ∀ i, Models Regular (axioms i) actual
  asGood : I → I → Prop
  attained : ∃ i, ∀ j, asGood i j
  necessitates : P → P → Prop

/-- This system ranks at least as high as every competitor. -/
def Best (s : Study P D I) (i : I) := ∀ j, s.asGood i j

/-- Universal inclusions following in every interpretation on the same domain. -/
def TheoremOf (s : Study P D I) (i : I) :=
  Consequence (Regular (D := D)) (s.axioms i)

/-- The deterministic intersection reading of the best-system account. -/
def Law (s : Study P D I) (g : P × P) := ∀ i, Best s i → TheoremOf s i g

/-- A weaker reading for testing the effect of tied systems. -/
def InSomeBest (s : Study P D I) (g : P × P) := ∃ i, Best s i ∧ TheoremOf s i g

/-- The universal pair is related by the stipulated governing relation. -/
def Governs (s : Study P D I) (g : P × P) := s.necessitates g.1 g.2

/-- An explicit bridge from necessitation to actual instances. -/
def Inference (s : Study P D I) := Implies (Governs s) (Regular s.actual)

/-- The intersection of the best theories lies in their union because an optimum exists. -/
theorem law_some (s : Study P D I) : Implies (Law s) (InSomeBest s) := by
  obtain ⟨i, h⟩ := s.attained
  exact fun _ a => ⟨i, h, a i h⟩

/-- A theorem of even one best system is a regularity of the actual distribution. -/
theorem some_regular (s : Study P D I) :
    Implies (InSomeBest s) (Regular s.actual) :=
  fun _ ⟨i, _, h⟩ => h s.actual (s.correct i)

/-- The best-system verdict entails regularity without appeal to governing universals. -/
theorem law_regular (s : Study P D I) :
    Implies (Law s) (Regular s.actual) :=
  (law_some s).trans (some_regular s)

/-- The common laws are closed under chaining, including when each
candidate system presents the laws by different axioms. -/
theorem law_chain {s : Study P D I} {p q r : P}
    (h : Law s (p, q)) (k : Law s (q, r)) : Law s (p, r) :=
  fun i b m a x hp => k i b m a x (h i b m a x hp)

/-- The two tie policies agree on all generalizations exactly when the
best systems have identical model classes. -/
theorem ties_iff :
    Equivalent (fun s : Study P D I => Equivalent (Law s) (InSomeBest s))
      (fun s => ∀ i j, Best s i → Best s j →
        Equivalent (Models (Regular (D := D)) (s.axioms i)) (Models Regular (s.axioms j))) := by
  intro s
  constructor
  · intro h i j a b
    exact mutual_iff.mpr
      ⟨fun g k => (h g).mpr ⟨j, b, premise k⟩ i a,
        fun g k => (h g).mpr ⟨i, a, premise k⟩ j b⟩
  · intro h g
    refine ⟨law_some s g, ?_⟩
    rintro ⟨i, a, p⟩ j b m e
    exact p m ((h i j a b m).mpr e)

/-- Comparing governed generalizations with all regularities as candidate
laws needs an additional inference principle. -/
theorem inference_needed :
    Separates (fun s : Study Bool Unit Unit => Governs s (false, true))
      (fun s => Regular s.actual (false, true)) := by
  let s : Study Bool Unit Unit :=
    ⟨fun b _ => b = false, fun _ _ => False, fun _ _ h => h.elim,
      fun _ _ => True, ⟨(), fun _ => trivial⟩, fun _ _ => True⟩
  exact ⟨s, trivial, fun h => Bool.false_ne_true (h () rfl).symm⟩

/-- Two systems, one with F → G and one empty. Both actual predicates
are instantiated everywhere. The ranking and governance can vary. -/
def study (rich sparse governs : Bool) : Study Bool Unit Bool where
  actual _ _ := True
  axioms i g := i = true ∧ g = (false, true)
  correct _ _ _ _ _ := trivial
  asGood i j := i = j ∨ (i = true ∧ rich = true) ∨ (i = false ∧ sparse = true) ∨
    (rich = false ∧ sparse = false)
  attained := by
    cases rich <;> cases sparse <;> decide
  necessitates p q := p = false ∧ q = true ∧ governs = true

/-- The richer theory proves the target. A one-individual model with F
and without G prevents derivation from the empty theory. -/
theorem study_theorem (r t n i : Bool) :
    TheoremOf (study r t n) i (false, true) ↔ i = true := by
  constructor
  · intro h
    cases i with
    | true => rfl
    | false =>
      have k := h (fun b _ => b = false) (fun _ a => (Bool.false_ne_true a.1).elim)
      exact (Bool.false_ne_true (k () rfl).symm).elim
  · exact fun e => premise ⟨e, rfl⟩

/-- The target survives the intersection precisely when the richer system
is the sole optimum. -/
theorem study_law (r t n : Bool) :
    Law (study r t n) (false, true) ↔ r = true ∧ t = false := by
  unfold Law
  simp only [study_theorem]
  unfold Best study
  cases r <;> cases t <;> cases n <;> decide

/-- A tie makes membership in one optimum strictly weaker than membership
in all. A reflexive inclusion witnesses the common core. -/
theorem tie_strict :
    Strict (Law (study true true false)) (InSomeBest (study true true false)) := by
  refine ⟨law_some _, ⟨(false, true), ⟨true, ?_, (study_theorem _ _ _ _).mpr rfl⟩,
    fun h => Bool.false_ne_true ((study_law _ _ _).mp h).2.symm⟩,
    ⟨(true, true), fun _ _ _ _ _ a => a⟩⟩
  exact fun _ => .inr (.inl ⟨rfl, rfl⟩)

/-- A true, instantiated regularity may occur in no best system. -/
theorem regular_strict :
    Strict (InSomeBest (study false true false)) (Regular (study false true false).actual) := by
  refine ⟨some_regular _, ⟨(false, true), fun _ _ => trivial, ?_⟩,
    ⟨(true, true), law_some _ _ (fun _ _ _ _ _ a => a)⟩⟩
  rintro ⟨i, b, h⟩
  obtain rfl := (study_theorem _ _ _ _).mp h
  have k := b false
  simp [study] at k

/-- On systems satisfying the inference bridge, the governing and best-system
verdicts can still vary independently for one regularity. -/
theorem independent :
    Independent (restrict (Inference (P := Bool) (D := Unit) (I := Bool))
      (fun s => Law s (false, true)))
      (restrict Inference (fun s => Governs s (false, true))) := by
  have h (r t n) : Inference (study r t n) := fun _ _ _ _ => trivial
  have law (n) := (study_law true false n).mpr ⟨rfl, rfl⟩
  have no (n) : ¬ Law (study false true n) (false, true) :=
    fun a => Bool.false_ne_true ((study_law _ _ _).mp a).1
  exact ⟨⟨⟨⟨_, h true false false⟩, law _, fun e => Bool.false_ne_true e.2.2⟩,
    ⟨⟨_, h false true true⟩, ⟨rfl, rfl, rfl⟩, no _⟩⟩,
    ⟨⟨_, h true false true⟩, law _, ⟨rfl, rfl, rfl⟩⟩,
    ⟨⟨_, h false true false⟩, no _, fun e => Bool.false_ne_true e.2.2⟩⟩

/-- Across scenarios the whole candidate base and ranking are fixed by
the local distribution of instances. -/
def FixedStandards (f : X → Study P D I) :=
  Determines (fun x => (f x).actual) (fun x => ((f x).axioms, (f x).asGood))

/-- With fixed standards, the best-system verdict supervenes on the distribution. -/
theorem supervenes (f : X → Study P D I) (h : FixedStandards f) :
    Determines (fun x => (f x).actual) (fun x => Law (f x)) := by
  obtain ⟨base, ranking⟩ := (Determines.pair_iff _ _ _).mp h
  apply (Determines.pointwise_iff _ _).mpr
  intro g x y e
  simp only [Law, Best, TheoremOf, base x y e, ranking x y e]

/-- Two scenarios have the same distribution but differ in some governing verdict. -/
def GoverningDifference (f : X → Study P D I) :=
  ∃ x y g, (f x).actual = (f y).actual ∧ Governs (f x) g ∧ ¬ Governs (f y) g

/-- The two tests of lawhood coincide across the scenarios. -/
def Agreement (f : X → Study P D I) := ∀ x, Equivalent (Law (f x)) (Governs (f x))

/-- A governing difference at fixed facts precludes agreement with an
account that fixes all candidate and ranking choices by those facts. -/
theorem incompatible {f : X → Study P D I} (h : FixedStandards f)
    (d : GoverningDifference f) : ¬ Agreement f := by
  obtain ⟨x, y, g, eq, a, n⟩ := d
  intro k
  have e := supervenes f h x y eq
  exact n ((k y g).mp ((congrFun e g).mp ((k x g).mpr a)))

/-- A single instantiated generalization already yields a nonvacuous conflict
when candidate choice and ranking are fixed by local fact. Governance obeys
the inference principle in every admissible scenario. -/
theorem governance_conflict :
    Conflict
      (restrict (fun f : Bool → Study Bool Unit Bool =>
        FixedStandards f ∧ ∀ x, Inference (f x))
        (fun f => ∀ x, Law (f x) (false, true) ↔ Governs (f x) (false, true)))
      (restrict (fun f => FixedStandards f ∧ ∀ x, Inference (f x))
        (fun f => ∃ x y, (f x).actual = (f y).actual ∧
          Governs (f x) (false, true) ∧ ¬ Governs (f y) (false, true))) := by
  let family (n : Bool → Bool) := fun x => study true false (n x)
  have h (n) : FixedStandards (family n) ∧ ∀ x, Inference (family n x) :=
    ⟨fun _ _ _ => rfl, fun _ _ _ _ _ => trivial⟩
  refine ⟨⟨⟨_, h (fun _ => true)⟩, fun _ =>
    ⟨fun _ => ⟨rfl, rfl, rfl⟩, fun _ => (study_law _ _ _).mpr ⟨rfl, rfl⟩⟩⟩,
    ⟨⟨_, h id⟩, true, false, rfl, ⟨rfl, rfl, rfl⟩, fun e => Bool.false_ne_true e.2.2⟩, ?_⟩
  rintro ⟨f, k, x, y, e, a, n⟩
  have eq := supervenes f.val f.property.1 x y e
  exact n ((k y).mp ((congrFun eq (false, true)).mp ((k x).mpr a)))

end PhilLib.Laws
