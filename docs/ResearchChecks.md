# Checking translations to the literature

[Case register](CaseRegister.md) · [Worked examples](Pilots.md) · [Verification](../CONTRIBUTING.md#verify-your-changes)

Each Lean block is a standalone client. The proofs check the stated mathematical translations. Whether a translation captures the intended reading remains a separate question. After building the library, run `lake env node scripts/CheckExamples.mjs` to check the blocks and `node scripts/CheckRavenPrior.mjs` and `node scripts/CheckRightsPrior.mjs` for the finite examples.

## From sixteen profiles to seven relations

[MacCartney's dissertation, §5.5.2, p. 79](https://nlp.stanford.edu/~manning/dissertations/MacCartney-Bill-nli-diss.pdf#page=93) discusses the restriction on denotations. In the [region calculus](../PhilLib/Foundations/Regions.lean) each bit records occupancy in the order **both, first alone, second alone, neither**. This is a recoding in reverse bit order relative to Figure 5.2. For example, forward entailment uses 1011 here and R1101 in the source. The following table uses classical extensional interpretations. The first example checks the restriction at the level of four propositions. The second checks the translation of conflict on models, even on an empty carrier.

| Profile | Natural logic reading | PhilLib reading |
| --- | --- | --- |
| 1001 | Equivalence | Equivalent |
| 1011 | Forward entailment | Strict in the displayed order |
| 1101 | Reverse entailment | Strict in reverse |
| 0110 | Negation | Conflict with exhaustive alternatives |
| 0111 | Alternation | Conflict with an available third option |
| 1110 | Cover | Incomparable and compatible, no model rejects both |
| 1111 | Independence | Independent |

Several PhilLib labels can apply to the same row. Even outside these seven profiles, an implication or an equivalence can be true of empty positions. An unconstrained cell in a theorem leaves both possibilities open. It supplies no proof of absence.

```lean
import PhilLib.Foundations.Regions

open PhilLib.Comparison
namespace RelationCheck

-- Each predicate and its complement must have at least one witness.
def proper (s : VerdictPair → Prop) :=
  (s .both ∨ s .firstOnly) ∧ (s .secondOnly ∨ s .neither) ∧
  (s .both ∨ s .secondOnly) ∧ (s .firstOnly ∨ s .neither)

def seven (b l r n : Prop) :=
  (b ∧ ¬l ∧ ¬r ∧ n) ∨ (b ∧ ¬l ∧ r ∧ n) ∨ (b ∧ l ∧ ¬r ∧ n) ∨
  (¬b ∧ l ∧ r ∧ ¬n) ∨ (¬b ∧ l ∧ r ∧ n) ∨ (b ∧ l ∧ r ∧ ¬n) ∨
  (b ∧ l ∧ r ∧ n)

example (s : VerdictPair → Prop) :
    proper s ↔ seven (s .both) (s .firstOnly) (s .secondOnly) (s .neither) := by
  unfold proper seven
  grind

-- Negation and alternation differ on the last bit.
example {M : Type} (P Q : M → Prop) :
    Conflict P Q ↔
      let s := occupies P Q
      (¬s .both ∧ s .firstOnly ∧ s .secondOnly ∧ ¬s .neither) ∨
      (¬s .both ∧ s .firstOnly ∧ s .secondOnly ∧ s .neither) := by
  change denotesClaim P Q .Conflict ↔ _
  rw [matrix_iff]
  constructor
  · intro h
    have a : ¬occupies P Q .both := h .both
    have l : occupies P Q .firstOnly := h .firstOnly
    have r : occupies P Q .secondOnly := h .secondOnly
    by_cases n : occupies P Q .neither
    · exact .inr ⟨a,l,r,n⟩
    · exact .inl ⟨a,l,r,n⟩
  · rintro (⟨a,l,r,_⟩ | ⟨a,l,r,_⟩) k <;> cases k
    all_goals first | exact a | exact l | exact r | exact True.intro

end RelationCheck
```

## Three presentations of the S5 expansion

On a [fixed KD45 belief frame](BeliefScope.md), compare the common-successor construction in [Halpern, Samet and Segev, Proposition A.2](https://www.tau.ac.il/~samet/papers/definability2.pdf#page=13) with the least equivalence construction in [Kramer and Sack, Theorem 2](https://arxiv.org/pdf/1209.1885#page=6). The proof varies the candidate knowledge relation on the same worlds. It leaves equivalence between the two languages open.

```lean
import PhilLib.Epistemology.BeliefScope

open PhilLib PhilLib.Epistemology PhilLib.Epistemology.BeliefScope PhilLib.Frame

-- Compare the three accounts at a fixed KD45 relation.
example {W : Type} {B : Relation W} (hb : KD45 B) (K : Relation W) :
    ((Bridges B K ∧ S5 K) ↔ ∀ x y, K x y ↔ ∃ z, B x z ∧ B y z) ∧
    ((Bridges B K ∧ S5 K) ↔
      S5 K ∧ Subrel B K ∧ ∀ R, S5 R → Subrel B R → Subrel K R) := by
  have joint (x y : W) : cell B x y ↔ ∃ z, B x z ∧ B y z := by
    constructor
    · intro e
      obtain ⟨z,h⟩ := hb.serial x
      exact ⟨z,h,(congrFun e z).mp h⟩
    · rintro ⟨z,a,b⟩
      exact (successor_cell hb x z a).trans (successor_cell hb y z b).symm
  have base : (Bridges B K ∧ S5 K) ↔ K = cell B := s5_iff_cell hb K
  rw [base]
  constructor
  · exact ⟨fun e => e.symm ▸ joint, fun h => funext fun x => funext fun y =>
      propext ((h x y).trans (joint x y).symm)⟩
  · constructor
    · rintro rfl
      refine ⟨cell_s5 _,successor_cell hb,?_⟩
      intro R hr h
      exact (inclusion_iff hb ⟨R,hr⟩).mp ((knowledge_belief_iff _ _).mpr h)
    · rintro ⟨s,i,l⟩
      have lo := (inclusion_iff hb ⟨K,s⟩).mp ((knowledge_belief_iff _ _).mpr i)
      have hi := l _ (cell_s5 B) (successor_cell hb)
      exact funext fun x => funext fun y => propext ⟨hi x y,lo x y⟩
```

## What the nonbranching test removes

Compare [Gustafsson, (3)](https://eprints.whiterose.ac.uk/id/eprint/131934/8/Gustafsson2018_Article_Non_branchingPersonalPersisten.pdf#page=7) and [(11)](https://eprints.whiterose.ac.uk/id/eprint/131934/8/Gustafsson2018_Article_Non_branchingPersonalPersisten.pdf#page=17). Read stages as instantaneous, dates as natural numbers and R as identity or continuity in either temporal direction. Here C is the **input to the filter**, so use the directed transitive closure of the primitive links when continuity is mediated by chains. The proof needs only strict forwardness of this input. It separates the question of preserving every R-pair from the paper's equivalence-relation result for the filtered output.

For (3), every pair survives exactly under the two local bans. Strict forwardness ensures that two distinct coeval rivals in a neighborhood must both be successors or both be predecessors. This gives a test for the whole input even when individual pairs can survive a failed global test.

For (11), if every pair survives, taking the two endpoints as the compared stages forces their neighborhoods to agree. These neighborhoods are themselves admissible labels. Conversely, an exact labeling identifies R with equality of labels. Any two candidates linked to the endpoints of an R-pair then have identical neighborhoods. This proves an exact scope condition for this reading. The [four-stage example](FissionScope.md) separates the two tests.

```lean
import PhilLib.Metaphysics.FissionScope

open PhilLib PhilLib.PersonalIdentity PhilLib.PersonalIdentity.FissionScope
namespace GustafssonCheck

variable {S : Type}

-- C describes earlier-to-later continuity. R includes both directions and identity.
def R (C : Relation S) (x y : S) := x = y ∨ C x y ∨ C y x

def proposal3 (t : S → Nat) (C : Relation S) (x y : S) :=
  R C x y ∧ ¬ ∃ z, (R C x z ∧ y ≠ z ∧ t y = t z) ∨
                    (R C y z ∧ x ≠ z ∧ t x = t z)

def inside (t : S → Nat) (x y u : S) :=
  min (t x) (t y) ≤ t u ∧ t u ≤ max (t x) (t y)

-- Only u and v must lie in the closed interval. The witness z may occur at any date.
def proposal11 (t : S → Nat) (C : Relation S) (x y : S) :=
  R C x y ∧ ¬ ∃ u v, inside t x y u ∧ inside t x y v ∧ R C u x ∧ R C v y ∧
    ∃ z, (R C u z ∧ ¬ R C v z) ∨ (R C v z ∧ ¬ R C u z)

-- The earlier test preserves every pair exactly under the two local bans.
example {t : S → Nat} {C : Relation S} (f : Forward t C) :
    (∀ x y, R C x y → proposal3 t C x y) ↔ Local t C := by
  constructor
  · intro keep
    constructor
    · rintro ⟨x,y,z,_,eq,ne,a,b⟩
      exact (keep x y (.inr (.inl a))).2 ⟨z,.inl ⟨.inr (.inl b),ne,eq⟩⟩
    · rintro ⟨x,y,z,_,eq,ne,a,b⟩
      exact (keep x z (.inr (.inl a))).2 ⟨y,.inr ⟨.inr (.inr b),ne,eq⟩⟩
  · intro ok
    have one (x y z : S) (a : R C x y) (b : R C x z) (ne : y ≠ z) (eq : t y = t z) :
        False := by
      rcases a with rfl | a | a
      · rcases b with rfl | b | b
        · exact ne rfl
        · have := f _ _ b; omega
        · have := f _ _ b; omega
      · have lt := f _ _ a
        rcases b with rfl | b | b
        · omega
        · exact ok.1 ⟨x,y,z,lt,eq,ne,a,b⟩
        · have := f _ _ b; omega
      · have lt := f _ _ a
        rcases b with rfl | b | b
        · omega
        · have := f _ _ b; omega
        · exact ok.2 ⟨y,z,x,lt,eq,ne,a,b⟩
    intro x y h
    have flip : R C y x := h.elim (fun e => .inl e.symm) (fun k => .inr k.symm)
    refine ⟨h, ?_⟩
    rintro ⟨z, ⟨a,n,e⟩ | ⟨a,n,e⟩⟩
    · exact one x y z h a n e
    · exact one y x z flip a n e

-- The filter can never add an edge. When does it delete none?
example {t : S → Nat} {C : Relation S} (f : Forward t C) :
    (∀ x y, R C x y → proposal11 t C x y) ↔ Exact t C := by
  constructor
  · intro keep
    have same {x y : S} (h : R C x y) : R C x = R C y := by
      funext z
      apply propext
      have test := (keep x y h).2
      have aligned : ¬ ((R C x z ∧ ¬ R C y z) ∨ (R C y z ∧ ¬ R C x z)) :=
        fun bad => test ⟨x,y,by unfold inside; omega,by unfold inside; omega,
          .inl rfl,.inl rfl,z,bad⟩
      exact ⟨fun a => Classical.byContradiction fun n => aligned (.inl ⟨a,n⟩),
             fun b => Classical.byContradiction fun n => aligned (.inr ⟨b,n⟩)⟩
    have edge {x y : S} (e : R C x = R C y) : R C x y :=
      e.symm ▸ (show R C y y from .inl rfl)
    refine ⟨R C, ?_, fun _ _ h => same (.inr (.inl h)), ?_⟩
    · intro x y eq e
      rcases edge e with h | h | h
      · exact h
      · have := f x y h; omega
      · have := f y x h; omega
    · intro x y lt e
      rcases edge e with rfl | h | h
      · omega
      · exact h
      · have := f y x h; omega
  · rintro ⟨p,one,respects,complete⟩
    have labels (x y : S) : R C x y ↔ p x = p y := by
      constructor
      · rintro (rfl | a | b)
        · rfl
        · exact respects _ _ a
        · exact (respects _ _ b).symm
      · intro e
        rcases Nat.lt_trichotomy (t x) (t y) with a | a | a
        · exact .inr (.inl (complete x y a e))
        · exact .inl (one x y a e)
        · exact .inr (.inr (complete y x a e.symm))
    intro x y h
    refine ⟨h, ?_⟩
    rintro ⟨u,v,_,_,ux,vy,z,diff⟩
    have uv := ((labels u x).mp ux).trans (((labels x y).mp h).trans ((labels v y).mp vy).symm)
    rw [labels u z, labels v z, uv] at diff
    exact diff.elim (fun d => d.2 d.1) (fun d => d.2 d.1)

open SmallCrossed

example : Continuous links = links := by
  have tr : Frame.Transitive links := by unfold Frame.Transitive links; decide
  funext a b
  exact propext ((direct_iff_transitive links).mpr tr (a, b)).symm

local instance (a b : Fin 4) : Decidable (R links a b) := by
  unfold R links
  infer_instance

example : ∀ x y, (proposal3 time links x y ↔ R links x y) ∧
    (proposal11 time links x y ↔ x = y) := by
  unfold proposal3 proposal11 inside
  decide

end GustafssonCheck
```

## Exchangeable raven samples

The [six original samples](RavenScope.md#how-the-four-evidence-tables-fit-together) assign integer weights to ordered pairs of objects. Let A denote a black raven, B a black shoe, C a white shoe and D a white raven. The hypothesis H holds when neither position contains D. The counts in each row classify the **first** object. The row for H has the form (a, b, c, 0) and its rival has the form (d, e, f, g).

Exchangeability asks whether each pair and its reverse can have the same weight while preserving those rows. The exact condition is **d + e + f ≤ g**. In the rival row any first object of type A, B or C forces D in the second position. Their reversals use d + e + f units from the D column. Conversely, place the H counts on the diagonal, mirror the three forced pairs and put the remaining weight at (D,D). This construction addresses two positions only.

The original rival row (1,1,1,1) fails the condition. The table gives alternative witnesses with rival row (1,1,1,3). The H totals stay at 12, so the signs compare the A, B and C counts against 2. The last column concerns observing a raven of either color. This event is neutral exactly when a = 8. Each pair of samples preserves those signs and that neutrality verdict even though the prior changes.

| Original H | Symmetric realization, H | Signs A B C | Raven neutral |
| --- | --- | --- | --- |
| 4,4,4 | 4,4,4 | + + + | No |
| 6,2,4 | 8,1,3 | + − + | Yes |
| 6,3,3 | 8,2,2 | + 0 0 | Yes |
| 7,3,2 | 9,2,1 | + 0 − | No |
| 2,3,7 | 1,2,9 | − 0 + | No |
| 5,3,4 | 7,2,3 | + 0 + | No |

For example, the fourth alternative has prior 2/3. Learning that the first object is nonblack changes the probability to 1/5. Learning that it is a white shoe then raises the probability to 1/2, still below the original prior. The [finite check](../scripts/CheckRavenPrior.mjs) verifies all six pairs and compares the two update paths for the fourth pair.

Independence would change this comparison. If the positions are independent and identically distributed and every category has positive probability, write p for the probability of D. The prior is (1 − p)² and each of A, B and C yields posterior 1 − p. Each therefore confirms H. Exchangeability alone allows all six rows above.

```lean
import PhilLib.Science.RavenScope

namespace RavenReview
open PhilLib Ravens Ravens.Scope Observation

-- Each first object other than a white raven satisfies the law. In those rows a second
-- white raven is the only way for the two-object hypothesis to fail.
def SymmetricLift (s : Sample) :=
  ∃ w : Observation → Observation → Nat,
    (∀ x y, w x y = w y x) ∧
    (∀ x, x ≠ whiteRaven →
      w x blackRaven + w x blackShoe + w x whiteShoe = s.hit x ∧
      w x whiteRaven = s.miss x) ∧
    w whiteRaven blackRaven + w whiteRaven blackShoe +
      w whiteRaven whiteShoe + w whiteRaven whiteRaven = s.noWhiteRaven

example (x y : Observation) :
    Hypothesis (x,y) ↔ x ≠ whiteRaven ∧ y ≠ whiteRaven := by
  cases x <;> cases y <;> simp [Hypothesis, Law.holds, ravensBlack]

theorem lift_iff (s : Sample) :
    SymmetricLift s ↔ s.noRaven + s.noBlackShoe + s.noWhiteShoe ≤ s.noWhiteRaven := by
  constructor
  · rintro ⟨w,sym,h,e⟩
    rw [sym whiteRaven blackRaven, sym whiteRaven blackShoe, sym whiteRaven whiteShoe,
      (h blackRaven (by decide)).2, (h blackShoe (by decide)).2,
      (h whiteShoe (by decide)).2] at e
    simp only [Sample.miss] at e
    omega
  · intro le
    let rest := s.noWhiteRaven - (s.noRaven + s.noBlackShoe + s.noWhiteShoe)
    let w := fun x y : Observation =>
      if x = whiteRaven then (if y = whiteRaven then rest else s.miss y)
      else if y = whiteRaven then s.miss x
      else if x = y then s.hit x else 0
    refine ⟨w,?_,?_,?_⟩
    · intro x y
      cases x <;> cases y <;> rfl
    · intro x ne
      cases x <;> simp_all [w]
    · simp [w, Sample.miss, rest]
      omega

end RavenReview
```

## Two independent checks on finite data

- [Raven script](../scripts/CheckRavenPrior.mjs) reconstructs ordered pairs, including symmetric alternatives to the examples. The [Lean criterion](#exchangeable-raven-samples) concerns existence of a symmetric realization. The finite grid tests the arithmetic and examples.
- [Rights script](../scripts/CheckRightsPrior.mjs) enumerates six off-diagonal bits independently of the existing nine-bit implementation. It also drops unanimity and allows incomplete transitive outputs. Going from the finite obstruction graph to a result on **all** domains uses [the domain characterization](RightsScope.md#second-test--a-rule-across-profiles). Enumeration of pairs alone cannot justify that inference.
