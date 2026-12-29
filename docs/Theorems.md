# PhilLib theorem index

104 named theorems. Signatures and transitive axiom dependencies come from Lean. Select a theorem name to view its proof.

- [PhilLib.Epistemology.Gettier](#phillibepistemologygettier)
- [PhilLib.Epistemology.Knowledge](#phillibepistemologyknowledge)
- [PhilLib.Epistemology.Tracking](#phillibepistemologytracking)
- [PhilLib.Ethics.Obligation](#phillibethicsobligation)
- [PhilLib.Ethics.SocialChoice](#phillibethicssocialchoice)
- [PhilLib.Language.Reference](#philliblanguagereference)
- [PhilLib.Logic.Basic](#philliblogicbasic)
- [PhilLib.Logic.Counterfactual](#philliblogiccounterfactual)
- [PhilLib.Logic.Determination](#philliblogicdetermination)
- [PhilLib.Logic.Frames](#philliblogicframes)
- [PhilLib.Logic.ProofSystem](#philliblogicproofsystem)
- [PhilLib.Metaphysics.Grounding](#phillibmetaphysicsgrounding)
- [PhilLib.Metaphysics.Mereology](#phillibmetaphysicsmereology)
- [PhilLib.Mind.Supervenience](#phillibmindsupervenience)
- [PhilLib.PhilosophyOfMathematics.Abstraction](#phillibphilosophyofmathematicsabstraction)
- [PhilLib.Science.Intervention](#phillibscienceintervention)

## PhilLib.Epistemology.Gettier

[Module source](../PhilLib/Epistemology/Gettier.lean) · 6 theorems

### [`PhilLib.Gettier.jtb_of_knows`](../PhilLib/Epistemology/Gettier.lean#L35)

This model's knowledge criterion entails justified true belief.

```lean
PhilLib.Gettier.jtb_of_knows {W : Type} (m : PhilLib.Gettier.Model W) {p : PhilLib.Intension W}
  {w : W} (h : PhilLib.Gettier.Knows m p w) : PhilLib.Gettier.JTB m p w
```

**Axiom dependencies**  none

### [`PhilLib.Gettier.sufficiency_iff`](../PhilLib/Epistemology/Gettier.lean#L39)

JTB suffices for every proposition exactly when actuality, belief, and normality cover all relevant alternatives.

```lean
PhilLib.Gettier.sufficiency_iff {W : Type} (m : PhilLib.Gettier.Model W) (w : W) :
  (∀ (p : PhilLib.Intension W), PhilLib.Gettier.JTB m p w → PhilLib.Gettier.Knows m p w) ↔
    ∀ (v : W), m.relevant w v → v = w ∨ m.belief w v ∨ m.normal w v
```

**Axiom dependencies**  none

### [`PhilLib.Gettier.Ford.false_lemma`](../PhilLib/Epistemology/Gettier.lean#L79)

The initial belief is supported but false.

```lean
PhilLib.Gettier.Ford.false_lemma :
  PhilLib.Box PhilLib.Gettier.Ford.scene.belief PhilLib.Gettier.Ford.owns
      PhilLib.Gettier.Ford.World.barcelona ∧
    PhilLib.Box PhilLib.Gettier.Ford.scene.normal PhilLib.Gettier.Ford.owns
        PhilLib.Gettier.Ford.World.barcelona ∧
      ¬PhilLib.Gettier.Ford.owns PhilLib.Gettier.Ford.World.barcelona
```

**Axiom dependencies**  propext

### [`PhilLib.Gettier.Ford.lucky_truth`](../PhilLib/Epistemology/Gettier.lean#L84)

Disjunction introduction preserves belief and justification. The other disjunct happens to be true.

```lean
PhilLib.Gettier.Ford.lucky_truth :
  PhilLib.Gettier.JTB PhilLib.Gettier.Ford.scene PhilLib.Gettier.Ford.conclusion
    PhilLib.Gettier.Ford.World.barcelona
```

**Axiom dependencies**  propext

### [`PhilLib.Gettier.Ford.not_known`](../PhilLib/Epistemology/Gettier.lean#L89)

The evidence leaves open a world in which both disjuncts are false.

```lean
PhilLib.Gettier.Ford.not_known :
  ¬PhilLib.Gettier.Knows PhilLib.Gettier.Ford.scene PhilLib.Gettier.Ford.conclusion
      PhilLib.Gettier.Ford.World.barcelona
```

**Axiom dependencies**  propext

### [`PhilLib.Gettier.Ford.jtb_insufficient`](../PhilLib/Epistemology/Gettier.lean#L95)

Justified true belief can leave a relevant counterexample open.

```lean
PhilLib.Gettier.Ford.jtb_insufficient :
  ¬∀ (p : PhilLib.Intension PhilLib.Gettier.Ford.World) (w : PhilLib.Gettier.Ford.World),
      PhilLib.Gettier.JTB PhilLib.Gettier.Ford.scene p w →
        PhilLib.Gettier.Knows PhilLib.Gettier.Ford.scene p w
```

**Axiom dependencies**  propext

## PhilLib.Epistemology.Knowledge

[Module source](../PhilLib/Epistemology/Knowledge.lean) · 8 theorems

### [`PhilLib.Epistemology.of_reflexive`](../PhilLib/Epistemology/Knowledge.lean#L22)

Necessity on a reflexive frame is factive and supports conjunction elimination.

```lean
PhilLib.Epistemology.of_reflexive {W : Type} {R : PhilLib.Relation W}
  (h : PhilLib.Frame.Reflexive R) : PhilLib.Epistemology.FactiveConjunctive (PhilLib.Box R)
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.positive_introspection`](../PhilLib/Epistemology/Knowledge.lean#L27)

Transitivity ensures that knowing a proposition entails knowing that one knows it.

```lean
PhilLib.Epistemology.positive_introspection {W : Type} {R : PhilLib.Relation W}
  (h : PhilLib.Frame.Transitive R) (p : PhilLib.Intension W) :
  PhilLib.Entails (PhilLib.Box R p) (PhilLib.Box R (PhilLib.Box R p))
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.negative_introspection`](../PhilLib/Epistemology/Knowledge.lean#L32)

Euclideanness ensures that ignorance of a proposition entails knowing that one is ignorant of it.

```lean
PhilLib.Epistemology.negative_introspection {W : Type} {R : PhilLib.Relation W}
  (h : PhilLib.Frame.Euclidean R) (p : PhilLib.Intension W) :
  PhilLib.Entails (fun w => ¬PhilLib.Box R p w) (PhilLib.Box R fun w => ¬PhilLib.Box R p w)
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.moore_unknowable`](../PhilLib/Epistemology/Knowledge.lean#L44)

The conjunction of p and ignorance of p cannot itself be known.

```lean
PhilLib.Epistemology.moore_unknowable {W : Type} {K : PhilLib.Epistemology.Operator W}
  (h : PhilLib.Epistemology.FactiveConjunctive K) (p : PhilLib.Intension W) (w : W) :
  ¬K (fun v => p v ∧ ¬K p v) w
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.fitch_constructive`](../PhilLib/Epistemology/Knowledge.lean#L51)

Unknown truths can be ruled out without double negation elimination.

```lean
PhilLib.Epistemology.fitch_constructive {W : Type} {M : PhilLib.Relation W}
  {K : PhilLib.Epistemology.Operator W} (h : PhilLib.Epistemology.FactiveConjunctive K)
  (possible : PhilLib.Epistemology.Knowable M K) (p : PhilLib.Intension W) (w : W) (hp : p w) :
  ¬¬K p w
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.fitch`](../PhilLib/Epistemology/Knowledge.lean#L59)

With factivity and conjunction elimination, universal knowability classically entails omniscience.

```lean
PhilLib.Epistemology.fitch {W : Type} {M : PhilLib.Relation W}
  {K : PhilLib.Epistemology.Operator W} (h : PhilLib.Epistemology.FactiveConjunctive K)
  (possible : PhilLib.Epistemology.Knowable M K) : PhilLib.Epistemology.Omniscient K
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Epistemology.knowable_iff_omniscient`](../PhilLib/Epistemology/Knowledge.lean#L64)

Reflexive possibility lets omniscience imply knowability in the other direction.

```lean
PhilLib.Epistemology.knowable_iff_omniscient {W : Type} {M : PhilLib.Relation W}
  {K : PhilLib.Epistemology.Operator W} (h : PhilLib.Epistemology.FactiveConjunctive K)
  (hm : PhilLib.Frame.Reflexive M) :
  PhilLib.Epistemology.Knowable M K ↔ PhilLib.Epistemology.Omniscient K
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Epistemology.knowable_iff_identity`](../PhilLib/Epistemology/Knowledge.lean#L70)

Under full predicate semantics, universal knowability forces epistemic accessibility to be identity.

```lean
PhilLib.Epistemology.knowable_iff_identity {W : Type} {M R : PhilLib.Relation W}
  (hm : PhilLib.Frame.Reflexive M) (hr : PhilLib.Frame.Reflexive R) :
  PhilLib.Epistemology.Knowable M (PhilLib.Box R) ↔ ∀ (w v : W), R w v ↔ v = w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Epistemology.Tracking

[Module source](../PhilLib/Epistemology/Tracking.lean) · 15 theorems

### [`PhilLib.Tracking.belief_mp`](../PhilLib/Epistemology/Tracking.lean#L43)

Belief under a fixed method of observation is closed under modus ponens.

```lean
PhilLib.Tracking.belief_mp {W : Type} {m : PhilLib.Tracking.Model W} {w : W}
  {p q : PhilLib.Intension W} (hp : PhilLib.Tracking.Believes m w p)
  (hpq : PhilLib.Tracking.Believes m w fun v => p v → q v) : PhilLib.Tracking.Believes m w q
```

**Axiom dependencies**  none

### [`PhilLib.Tracking.tracks_of_valid`](../PhilLib/Epistemology/Tracking.lean#L48)

Valid propositions have no counterexample worlds, making sensitivity vacuously true.

```lean
PhilLib.Tracking.tracks_of_valid {W : Type} (m : PhilLib.Tracking.Model W)
  {p : PhilLib.Intension W} (h : PhilLib.Valid p) : PhilLib.Tracking.Tracks m p
```

**Axiom dependencies**  none

### [`PhilLib.Tracking.safe_antitone`](../PhilLib/Epistemology/Tracking.lean#L53)

Increasing the radius strengthens the safety requirement.

```lean
PhilLib.Tracking.safe_antitone {W : Type} {m : PhilLib.Tracking.Model W}
  {p : PhilLib.Intension W} {r s : Nat} (hrs : r ≤ s) (hs : PhilLib.Tracking.Safe m s p) :
  PhilLib.Tracking.Safe m r p
```

**Axiom dependencies**  none

### [`PhilLib.Tracking.sensitive_of_safe`](../PhilLib/Epistemology/Tracking.lean#L58)

A safe neighborhood containing one counterexample contains every closest counterexample.

```lean
PhilLib.Tracking.sensitive_of_safe {W : Type} (m : PhilLib.Tracking.Model W)
  (p : PhilLib.Intension W) (u : W) (hu : ¬p u)
  (hs : PhilLib.Tracking.Safe m (m.rank m.actual u) p) : PhilLib.Tracking.Sensitive m p
```

**Axiom dependencies**  none

### [`PhilLib.Tracking.Zoo.zebra_entails`](../PhilLib/Epistemology/Tracking.lean#L84)

Being a zebra entails being something other than a painted mule.

```lean
PhilLib.Tracking.Zoo.zebra_entails :
  PhilLib.Entails PhilLib.Tracking.Zoo.isZebra PhilLib.Tracking.Zoo.notPaintedMule
```

**Axiom dependencies**  propext

### [`PhilLib.Tracking.Zoo.zebra_safe_one`](../PhilLib/Epistemology/Tracking.lean#L91)

The observer distinguishes zebras from ordinary mules within radius one.

```lean
PhilLib.Tracking.Zoo.zebra_safe_one :
  PhilLib.Tracking.Safe PhilLib.Tracking.Zoo.scene 1 PhilLib.Tracking.Zoo.isZebra
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Tracking.Zoo.zebra_tracks`](../PhilLib/Epistemology/Tracking.lean#L96)

The zebra proposition satisfies all four tracking conditions.

```lean
PhilLib.Tracking.Zoo.zebra_tracks :
  PhilLib.Tracking.Tracks PhilLib.Tracking.Zoo.scene PhilLib.Tracking.Zoo.isZebra
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Tracking.Zoo.implication_tracks`](../PhilLib/Epistemology/Tracking.lean#L105)

Being a zebra rules out being a painted mule in every world. This implication passes the tracking test.

```lean
PhilLib.Tracking.Zoo.implication_tracks :
  PhilLib.Tracking.Tracks PhilLib.Tracking.Zoo.scene fun w =>
    PhilLib.Tracking.Zoo.isZebra w → PhilLib.Tracking.Zoo.notPaintedMule w
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Tracking.Zoo.conclusion_believed`](../PhilLib/Epistemology/Tracking.lean#L109)

The observer believes the conclusion even though tracking fails.

```lean
PhilLib.Tracking.Zoo.conclusion_believed :
  PhilLib.Tracking.Believes PhilLib.Tracking.Zoo.scene PhilLib.Tracking.Zoo.scene.actual
    PhilLib.Tracking.Zoo.notPaintedMule
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Tracking.Zoo.conclusion_not_sensitive`](../PhilLib/Epistemology/Tracking.lean#L114)

In the closest painted-mule world, the observer still thinks the animal is a zebra.

```lean
PhilLib.Tracking.Zoo.conclusion_not_sensitive :
  ¬PhilLib.Tracking.Sensitive PhilLib.Tracking.Zoo.scene PhilLib.Tracking.Zoo.notPaintedMule
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Tracking.Zoo.conclusion_not_tracked`](../PhilLib/Epistemology/Tracking.lean#L125)

The conclusion fails the sensitivity condition for tracking.

```lean
PhilLib.Tracking.Zoo.conclusion_not_tracked :
  ¬PhilLib.Tracking.Tracks PhilLib.Tracking.Zoo.scene PhilLib.Tracking.Zoo.notPaintedMule
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Tracking.Zoo.closure_fails`](../PhilLib/Epistemology/Tracking.lean#L130)

Belief preserves modus ponens while tracking fails closure. Only the actual world has rank zero,
so actual true beliefs automatically satisfy adherence here. The implication is valid throughout.

```lean
PhilLib.Tracking.Zoo.closure_fails : ¬PhilLib.Tracking.MPClosed PhilLib.Tracking.Zoo.scene
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Tracking.Zoo.zebra_not_safe_two`](../PhilLib/Epistemology/Tracking.lean#L135)

At radius two, a striped horse can be mistaken for a zebra.

```lean
PhilLib.Tracking.Zoo.zebra_not_safe_two :
  ¬PhilLib.Tracking.Safe PhilLib.Tracking.Zoo.scene 2 PhilLib.Tracking.Zoo.isZebra
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Tracking.Zoo.conclusion_safe_two`](../PhilLib/Epistemology/Tracking.lean#L141)

Radius two excludes the painted mule, so the weaker conclusion remains safe.

```lean
PhilLib.Tracking.Zoo.conclusion_safe_two :
  PhilLib.Tracking.Safe PhilLib.Tracking.Zoo.scene 2 PhilLib.Tracking.Zoo.notPaintedMule
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Tracking.Zoo.sensitivity_safety_separation`](../PhilLib/Epistemology/Tracking.lean#L146)

Neither condition entails the other, even with the same observation method, ranking, and radius.

```lean
PhilLib.Tracking.Zoo.sensitivity_safety_separation :
  (PhilLib.Tracking.Sensitive PhilLib.Tracking.Zoo.scene PhilLib.Tracking.Zoo.isZebra ∧
      ¬PhilLib.Tracking.Safe PhilLib.Tracking.Zoo.scene 2 PhilLib.Tracking.Zoo.isZebra) ∧
    PhilLib.Tracking.Safe PhilLib.Tracking.Zoo.scene 2 PhilLib.Tracking.Zoo.notPaintedMule ∧
      ¬PhilLib.Tracking.Sensitive PhilLib.Tracking.Zoo.scene PhilLib.Tracking.Zoo.notPaintedMule
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Ethics.Obligation

[Module source](../PhilLib/Ethics/Obligation.lean) · 3 theorems

### [`PhilLib.Deontic.no_ideal`](../PhilLib/Ethics/Obligation.lean#L24)

The four monadic statements leave no ideal successor.

```lean
PhilLib.Deontic.no_ideal {W : Type} {R : PhilLib.Relation W} {go tell : PhilLib.Intension W}
  {w : W} (h : PhilLib.Deontic.Monadic R go tell w) : ¬∃ v, R w v
```

**Axiom dependencies**  none

### [`PhilLib.Deontic.monadic_inconsistent`](../PhilLib/Ethics/Obligation.lean#L30)

Seriality rules out a joint model of the four monadic statements.

```lean
PhilLib.Deontic.monadic_inconsistent {W : Type} {R : PhilLib.Relation W}
  (serial : PhilLib.Frame.Serial R) (go tell : PhilLib.Intension W) (w : W) :
  ¬PhilLib.Deontic.Monadic R go tell w
```

**Axiom dependencies**  none

### [`PhilLib.Deontic.Chisholm.dyadic_consistent`](../PhilLib/Ethics/Obligation.lean#L54)

All antecedents have instances. Going and telling is best overall. Staying silent is best among failures to go.

```lean
PhilLib.Deontic.Chisholm.dyadic_consistent :
  PhilLib.Deontic.Dyadic PhilLib.Deontic.Chisholm.rank PhilLib.Deontic.Chisholm.go
    PhilLib.Deontic.Chisholm.tell (false, false)
```

**Axiom dependencies**  propext, Classical.choice

## PhilLib.Ethics.SocialChoice

[Module source](../PhilLib/Ethics/SocialChoice.lean) · 10 theorems

### [`PhilLib.SocialChoice.StrictRanking.asym`](../PhilLib/Ethics/SocialChoice.lean#L23)

Strict preferences cannot run in both directions.

```lean
PhilLib.SocialChoice.StrictRanking.asym.{u} {A : Type u} {r : PhilLib.SocialChoice.Preference A}
  (hr : PhilLib.SocialChoice.StrictRanking r) {x y : A} (hxy : r x y) : ¬r y x
```

**Axiom dependencies**  none

### [`PhilLib.SocialChoice.strictRanking_byRank`](../PhilLib/Ethics/SocialChoice.lean#L30)

Distinct numerical ranks induce a strict total order.

```lean
PhilLib.SocialChoice.strictRanking_byRank.{u} {A : Type u} (rank : A → Nat)
  (hinj : ∀ (x y : A), rank x = rank y → x = y) :
  PhilLib.SocialChoice.StrictRanking (PhilLib.SocialChoice.byRank rank)
```

**Axiom dependencies**  none

### [`PhilLib.SocialChoice.majority_of_unanimous`](../PhilLib/Ethics/SocialChoice.lean#L47)

Three-person pairwise majority respects unanimity.

```lean
PhilLib.SocialChoice.majority_of_unanimous.{u} {A : Type u}
  {p q r : PhilLib.SocialChoice.Preference A} {x y : A} (hp : p x y) (hq : q x y)
  (_hr : r x y) : PhilLib.SocialChoice.majority p q r x y
```

**Axiom dependencies**  none

### [`PhilLib.SocialChoice.majority_iff_second`](../PhilLib/Ethics/SocialChoice.lean#L52)

If the first voter supports a comparison and the third opposes it, the second voter decides it.

```lean
PhilLib.SocialChoice.majority_iff_second.{u} {A : Type u}
  {p q r : PhilLib.SocialChoice.Preference A} {x y : A} (hp : p x y) (hr : ¬r x y) :
  PhilLib.SocialChoice.majority p q r x y ↔ q x y
```

**Axiom dependencies**  propext

### [`PhilLib.SocialChoice.majority_asym`](../PhilLib/Ethics/SocialChoice.lean#L57)

Two majorities must intersect, ruling out simultaneous victories in opposite directions.

```lean
PhilLib.SocialChoice.majority_asym.{u} {A : Type u} {p q r : PhilLib.SocialChoice.Preference A}
  (hp : PhilLib.SocialChoice.StrictRanking p) (hq : PhilLib.SocialChoice.StrictRanking q)
  (hr : PhilLib.SocialChoice.StrictRanking r) {x y : A}
  (hxy : PhilLib.SocialChoice.majority p q r x y) : ¬PhilLib.SocialChoice.majority p q r y x
```

**Axiom dependencies**  propext

### [`PhilLib.SocialChoice.Condorcet.individual_orders`](../PhilLib/Ethics/SocialChoice.lean#L94)

Each of the three voters has a strict total order.

```lean
PhilLib.SocialChoice.Condorcet.individual_orders :
  PhilLib.SocialChoice.StrictRanking
      (PhilLib.SocialChoice.byRank PhilLib.SocialChoice.Condorcet.rank₁) ∧
    PhilLib.SocialChoice.StrictRanking
        (PhilLib.SocialChoice.byRank PhilLib.SocialChoice.Condorcet.rank₂) ∧
      PhilLib.SocialChoice.StrictRanking
        (PhilLib.SocialChoice.byRank PhilLib.SocialChoice.Condorcet.rank₃)
```

**Axiom dependencies**  none

### [`PhilLib.SocialChoice.Condorcet.cycle`](../PhilLib/Ethics/SocialChoice.lean#L104)

Three strict total orders produce a majority cycle.

```lean
PhilLib.SocialChoice.Condorcet.cycle :
  PhilLib.SocialChoice.Condorcet.social PhilLib.SocialChoice.Condorcet.Candidate.a
      PhilLib.SocialChoice.Condorcet.Candidate.b ∧
    PhilLib.SocialChoice.Condorcet.social PhilLib.SocialChoice.Condorcet.Candidate.b
        PhilLib.SocialChoice.Condorcet.Candidate.c ∧
      PhilLib.SocialChoice.Condorcet.social PhilLib.SocialChoice.Condorcet.Candidate.c
        PhilLib.SocialChoice.Condorcet.Candidate.a
```

**Axiom dependencies**  none

### [`PhilLib.SocialChoice.Condorcet.not_transitive`](../PhilLib/Ethics/SocialChoice.lean#L109)

The majority relation fails transitivity.

```lean
PhilLib.SocialChoice.Condorcet.not_transitive :
  ¬∀ (x y z : PhilLib.SocialChoice.Condorcet.Candidate),
      PhilLib.SocialChoice.Condorcet.social x y →
        PhilLib.SocialChoice.Condorcet.social y z → PhilLib.SocialChoice.Condorcet.social x z
```

**Axiom dependencies**  propext

### [`PhilLib.SocialChoice.Condorcet.no_winner`](../PhilLib/Ethics/SocialChoice.lean#L117)

No option defeats every rival in pairwise voting.

```lean
PhilLib.SocialChoice.Condorcet.no_winner :
  ¬∃ x, PhilLib.SocialChoice.CondorcetWinner PhilLib.SocialChoice.Condorcet.social x
```

**Axiom dependencies**  propext

### [`PhilLib.SocialChoice.Condorcet.no_strict_extension`](../PhilLib/Ethics/SocialChoice.lean#L127)

No strict social ranking can preserve every majority victory.

```lean
PhilLib.SocialChoice.Condorcet.no_strict_extension :
  ¬∃ r,
      PhilLib.SocialChoice.StrictRanking r ∧
        ∀ (x y : PhilLib.SocialChoice.Condorcet.Candidate),
          PhilLib.SocialChoice.Condorcet.social x y → r x y
```

**Axiom dependencies**  none

## PhilLib.Language.Reference

[Module source](../PhilLib/Language/Reference.lean) · 7 theorems

### [`PhilLib.Language.necessary_identity`](../PhilLib/Language/Reference.lean#L19)

Two rigid designators that co-refer in any one world co-refer throughout.

```lean
PhilLib.Language.necessary_identity {W D : Type} {a b : W → D} (ha : PhilLib.Language.Rigid a)
  (hb : PhilLib.Language.Rigid b) {w : W} (e : a w = b w) : PhilLib.Valid fun v => a v = b v
```

**Axiom dependencies**  none

### [`PhilLib.Language.contingent_coreference`](../PhilLib/Language/Reference.lean#L24)

Actual co-reference need not be necessary when one designator can vary.

```lean
PhilLib.Language.contingent_coreference :
  ∃ a b, PhilLib.Language.Rigid a ∧ a true = b true ∧ ¬PhilLib.Valid fun w => a w = b w
```

**Axiom dependencies**  none

### [`PhilLib.Language.substitutable`](../PhilLib/Language/Reference.lean#L32)

Every extensional property of objects permits substitution of co-referring terms.

```lean
PhilLib.Language.substitutable {D S : Type} (denote : S → D) (pred : D → Prop) :
  PhilLib.Determines denote fun s => pred (denote s)
```

**Axiom dependencies**  none

### [`PhilLib.Language.Venus.recognition_not_extensional`](../PhilLib/Language/Reference.lean#L47)

The subject recognizes only the morning star. Reference alone cannot recover recognition.

```lean
PhilLib.Language.Venus.recognition_not_extensional :
  ¬PhilLib.Determines PhilLib.Language.Venus.denote PhilLib.Language.Venus.recognized
```

**Axiom dependencies**  propext

### [`PhilLib.Language.the_iff`](../PhilLib/Language/Reference.lean#L61)

Given a unique instance, the quantificational analysis reduces to predication about it.

```lean
PhilLib.Language.the_iff {D : Type} {F G : D → Prop} {x : D} (hx : F x)
  (hu : ∀ (y : D), F y → y = x) : PhilLib.Language.The F G ↔ G x
```

**Axiom dependencies**  none

### [`PhilLib.Language.scope_negation`](../PhilLib/Language/Reference.lean#L69)

Wide-scope negation covers both failure of uniqueness or existence and failure of predication.

```lean
PhilLib.Language.scope_negation {D : Type} (F G : D → Prop) :
  ¬PhilLib.Language.The F G ↔ ¬PhilLib.Language.Unique F ∨ PhilLib.Language.The F fun x => ¬G x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Language.empty_description`](../PhilLib/Language/Reference.lean#L82)

With an empty description, sentential negation is true and predicate negation yields a false sentence.

```lean
PhilLib.Language.empty_description {D : Type} (F G : D → Prop) (empty : ∀ (x : D), ¬F x) :
  ¬PhilLib.Language.The F G ∧ ¬PhilLib.Language.The F fun x => ¬G x
```

**Axiom dependencies**  none

## PhilLib.Logic.Basic

[Module source](../PhilLib/Logic/Basic.lean) · 5 theorems

### [`PhilLib.necessitate`](../PhilLib/Logic/Basic.lean#L35)

Necessitation applies to globally valid propositions.

```lean
PhilLib.necessitate {W : Type} (R : PhilLib.Relation W) {p : PhilLib.Intension W}
  (hp : PhilLib.Valid p) : PhilLib.Valid (PhilLib.Box R p)
```

**Axiom dependencies**  none

### [`PhilLib.box_mp`](../PhilLib/Logic/Basic.lean#L39)

The normal modal axiom K needs no restrictions on accessibility.

```lean
PhilLib.box_mp {W : Type} {R : PhilLib.Relation W} {p q : PhilLib.Intension W} {w : W}
  (h : PhilLib.Box R (fun v => p v → q v) w) (hp : PhilLib.Box R p w) : PhilLib.Box R q w
```

**Axiom dependencies**  none

### [`PhilLib.box_mono`](../PhilLib/Logic/Basic.lean#L44)

Necessity preserves pointwise entailment.

```lean
PhilLib.box_mono {W : Type} (R : PhilLib.Relation W) {p q : PhilLib.Intension W}
  (h : PhilLib.Entails p q) : PhilLib.Entails (PhilLib.Box R p) (PhilLib.Box R q)
```

**Axiom dependencies**  none

### [`PhilLib.box_and`](../PhilLib/Logic/Basic.lean#L49)

A conjunction is necessary exactly when both conjuncts are necessary.

```lean
PhilLib.box_and {W : Type} (R : PhilLib.Relation W) (p q : PhilLib.Intension W) (w : W) :
  PhilLib.Box R (fun v => p v ∧ q v) w ↔ PhilLib.Box R p w ∧ PhilLib.Box R q w
```

**Axiom dependencies**  none

### [`PhilLib.diamond_dual`](../PhilLib/Logic/Basic.lean#L55)

Classically, possibility is dual to necessity under negation.

```lean
PhilLib.diamond_dual {W : Type} (R : PhilLib.Relation W) (p : PhilLib.Intension W) (w : W) :
  PhilLib.Diamond R p w ↔ ¬PhilLib.Box R (fun v => ¬p v) w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Logic.Counterfactual

[Module source](../PhilLib/Logic/Counterfactual.lean) · 7 theorems

### [`PhilLib.Counterfactual.cem_iff_atMostOne`](../PhilLib/Logic/Counterfactual.lean#L26)

Singleton predicates distinguish worlds. Conditional excluded middle allows an empty selection.

```lean
PhilLib.Counterfactual.cem_iff_atMostOne {W : Type} (s : PhilLib.Counterfactual.Selection W)
  (w : W) (p : PhilLib.Intension W) :
  PhilLib.Counterfactual.CEM s w p ↔ ∀ (u v : W), s w p u → s w p v → u = v
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Counterfactual.cem_iff_unique`](../PhilLib/Logic/Counterfactual.lean#L44)

Given existence, conditional excluded middle is equivalent to uniqueness.

```lean
PhilLib.Counterfactual.cem_iff_unique {W : Type} (s : PhilLib.Counterfactual.Selection W)
  (w : W) (p : PhilLib.Intension W) (hex : ∃ v, s w p v) :
  PhilLib.Counterfactual.CEM s w p ↔ ∃ u, s w p u ∧ ∀ (v : W), s w p v → v = u
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Counterfactual.closest_nonempty`](../PhilLib/Logic/Counterfactual.lean#L60)

Every satisfiable antecedent has a closest world under a natural-number ranking.

```lean
PhilLib.Counterfactual.closest_nonempty {W : Type} (rank : W → W → Nat) (w : W)
  (p : PhilLib.Intension W) (hp : ∃ u, p u) : ∃ v, PhilLib.Counterfactual.closest rank w p v
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Counterfactual.cem_all_iff_noTies`](../PhilLib/Logic/Counterfactual.lean#L80)

Conditional excluded middle for all antecedents holds exactly when distinct worlds never tie.

```lean
PhilLib.Counterfactual.cem_all_iff_noTies {W : Type} (rank : W → W → Nat) (w : W) :
  (∀ (p : PhilLib.Intension W),
      PhilLib.Counterfactual.CEM (PhilLib.Counterfactual.closest rank) w p) ↔
    ∀ (u v : W), rank w u = rank w v → u = v
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Counterfactual.ThreeWorlds.selected`](../PhilLib/Logic/Counterfactual.lean#L103)

Both alternative worlds are closest antecedent worlds.

```lean
PhilLib.Counterfactual.ThreeWorlds.selected (b : Bool) :
  PhilLib.Counterfactual.closest PhilLib.Counterfactual.ThreeWorlds.distance none
    PhilLib.Counterfactual.ThreeWorlds.changed (some b)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Counterfactual.ThreeWorlds.not_cem`](../PhilLib/Logic/Counterfactual.lean#L110)

Two alternatives tied for first place defeat conditional excluded middle.

```lean
PhilLib.Counterfactual.ThreeWorlds.not_cem :
  ¬PhilLib.Counterfactual.CEM
      (PhilLib.Counterfactual.closest PhilLib.Counterfactual.ThreeWorlds.distance) none
      PhilLib.Counterfactual.ThreeWorlds.changed
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Counterfactual.ThreeWorlds.strengthening_fails`](../PhilLib/Logic/Counterfactual.lean#L117)

Strengthening the antecedent can change which worlds are closest.

```lean
PhilLib.Counterfactual.ThreeWorlds.strengthening_fails :
  PhilLib.Counterfactual.Would
      (PhilLib.Counterfactual.closest PhilLib.Counterfactual.ThreeWorlds.distance)
      (fun x => True) (fun v => v = none) none ∧
    ¬PhilLib.Counterfactual.Would
        (PhilLib.Counterfactual.closest PhilLib.Counterfactual.ThreeWorlds.distance)
        PhilLib.Counterfactual.ThreeWorlds.changed (fun v => v = none) none
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Logic.Determination

[Module source](../PhilLib/Logic/Determination.lean) · 5 theorems

### [`PhilLib.Determines.refl`](../PhilLib/Logic/Determination.lean#L21)

Every observation determines itself.

```lean
PhilLib.Determines.refl.{u, v} {X : Type u} {B : Type v} (b : X → B) : PhilLib.Determines b b
```

**Axiom dependencies**  none

### [`PhilLib.Determines.trans`](../PhilLib/Logic/Determination.lean#L24)

Determination is transitive.

```lean
PhilLib.Determines.trans.{u, v, w, z} {X : Type u} {B : Type v} {C : Type w} {D : Type z}
  {b : X → B} {c : X → C} {d : X → D} (h : PhilLib.Determines b c)
  (k : PhilLib.Determines c d) : PhilLib.Determines b d
```

**Axiom dependencies**  none

### [`PhilLib.Determines.post`](../PhilLib/Logic/Determination.lean#L29)

A function of an observation cannot separate inputs that the observation identifies.

```lean
PhilLib.Determines.post.{u, v, w} {X : Type u} {B : Type v} {C : Type w} (b : X → B)
  (f : B → C) : PhilLib.Determines b fun x => f (b x)
```

**Axiom dependencies**  none

### [`PhilLib.Determines.iff_factor`](../PhilLib/Logic/Determination.lean#L34)

A determining observation lets us reconstruct the target on its image.
Restricting to the image avoids assumptions about empty types, unseen values, or defaults.

```lean
PhilLib.Determines.iff_factor.{u, v, w} {X : Type u} {B : Type v} {C : Type w} (b : X → B)
  (c : X → C) : PhilLib.Determines b c ↔ ∃ f, ∀ (x : X), f ⟨b x, ⋯⟩ = c x
```

**Axiom dependencies**  Classical.choice

### [`PhilLib.Determines.refute`](../PhilLib/Logic/Determination.lean#L46)

Two inputs with the same base value but different targets refute determination.

```lean
PhilLib.Determines.refute.{u, v, w} {X : Type u} {B : Type v} {C : Type w} {b : X → B}
  {c : X → C} {x y : X} (same : b x = b y) (diff : c x ≠ c y) : ¬PhilLib.Determines b c
```

**Axiom dependencies**  none

## PhilLib.Logic.Frames

[Module source](../PhilLib/Logic/Frames.lean) · 9 theorems

### [`PhilLib.Frame.t_iff`](../PhilLib/Logic/Frames.lean#L26)

T is valid exactly on reflexive frames.

```lean
PhilLib.Frame.t_iff {W : Type} (R : PhilLib.Relation W) :
  PhilLib.Frame.T R ↔ PhilLib.Frame.Reflexive R
```

**Axiom dependencies**  none

### [`PhilLib.Frame.d_iff`](../PhilLib/Logic/Frames.lean#L30)

D is valid exactly when each world has a successor.

```lean
PhilLib.Frame.d_iff {W : Type} (R : PhilLib.Relation W) :
  PhilLib.Frame.D R ↔ PhilLib.Frame.Serial R
```

**Axiom dependencies**  none

### [`PhilLib.Frame.b_iff`](../PhilLib/Logic/Frames.lean#L40)

B characterizes symmetric accessibility.

```lean
PhilLib.Frame.b_iff {W : Type} (R : PhilLib.Relation W) :
  PhilLib.Frame.B R ↔ PhilLib.Frame.Symmetric R
```

**Axiom dependencies**  none

### [`PhilLib.Frame.four_iff`](../PhilLib/Logic/Frames.lean#L48)

Axiom 4 characterizes transitivity.

```lean
PhilLib.Frame.four_iff {W : Type} (R : PhilLib.Relation W) :
  PhilLib.Frame.Four R ↔ PhilLib.Frame.Transitive R
```

**Axiom dependencies**  none

### [`PhilLib.Frame.five_iff`](../PhilLib/Logic/Frames.lean#L53)

Axiom 5 characterizes right Euclideanness.

```lean
PhilLib.Frame.five_iff {W : Type} (R : PhilLib.Relation W) :
  PhilLib.Frame.Five R ↔ PhilLib.Frame.Euclidean R
```

**Axiom dependencies**  none

### [`PhilLib.Frame.s4_iff`](../PhilLib/Logic/Frames.lean#L71)

T and 4 jointly characterize S4 frames.

```lean
PhilLib.Frame.s4_iff {W : Type} (R : PhilLib.Relation W) :
  PhilLib.Frame.S4 R ↔ PhilLib.Frame.T R ∧ PhilLib.Frame.Four R
```

**Axiom dependencies**  propext

### [`PhilLib.Frame.s5_iff`](../PhilLib/Logic/Frames.lean#L76)

T and 5 suffice to characterize S5 frames.

```lean
PhilLib.Frame.s5_iff {W : Type} (R : PhilLib.Relation W) :
  PhilLib.Frame.S5 R ↔ PhilLib.Frame.T R ∧ PhilLib.Frame.Five R
```

**Axiom dependencies**  propext

### [`PhilLib.Frame.collapse_iff`](../PhilLib/Logic/Frames.lean#L86)

Modal collapse rules out edges between distinct worlds. It permits worlds without successors.

```lean
PhilLib.Frame.collapse_iff {W : Type} (R : PhilLib.Relation W) :
  (∀ (p : PhilLib.Intension W), PhilLib.Entails p (PhilLib.Box R p)) ↔
    ∀ (w v : W), R w v → v = w
```

**Axiom dependencies**  none

### [`PhilLib.Frame.s4_not_s5`](../PhilLib/Logic/Frames.lean#L91)

A two-world frame is reflexive and transitive but fails symmetry.

```lean
PhilLib.Frame.s4_not_s5 : ∃ r, PhilLib.Frame.S4 r ∧ ¬PhilLib.Frame.S5 r
```

**Axiom dependencies**  none

## PhilLib.Logic.ProofSystem

[Module source](../PhilLib/Logic/ProofSystem.lean) · 5 theorems

### [`PhilLib.Modal.eval_propositional`](../PhilLib/Logic/ProofSystem.lean#L37)

Assigning atoms and boxed subformulas their current truth values preserves the formula's truth value.

```lean
PhilLib.Modal.eval_propositional {A W : Type} (R : PhilLib.Relation W)
  (v : A → PhilLib.Intension W) (w : W) (p : PhilLib.Modal.Formula A) :
  PhilLib.Modal.propositional (fun f => PhilLib.Modal.eval R v f w) p ↔
    PhilLib.Modal.eval R v p w
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Modal.sound`](../PhilLib/Logic/ProofSystem.lean#L53)

Induction on derivations establishes global validity from globally valid additional axioms.

```lean
PhilLib.Modal.sound {A W : Type} {extra : PhilLib.Modal.Formula A → Prop}
  {p : PhilLib.Modal.Formula A} (h : PhilLib.Modal.Provable extra p) (R : PhilLib.Relation W)
  (v : A → PhilLib.Intension W)
  (valid :
    ∀ (f : PhilLib.Modal.Formula A), extra f → PhilLib.Valid (PhilLib.Modal.eval R v f)) :
  PhilLib.Valid (PhilLib.Modal.eval R v p)
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Modal.regularity`](../PhilLib/Logic/ProofSystem.lean#L65)

Derive monotonicity of necessity inside the calculus.

```lean
PhilLib.Modal.regularity {A : Type} {extra : PhilLib.Modal.Formula A → Prop}
  {p q : PhilLib.Modal.Formula A} (h : PhilLib.Modal.Provable extra (p.imp q)) :
  PhilLib.Modal.Provable extra (p.box.imp q.box)
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Modal.valid_T_iff`](../PhilLib/Logic/ProofSystem.lean#L70)

One atom under all valuations suffices to test reflexivity.

```lean
PhilLib.Modal.valid_T_iff {A W : Type} (R : PhilLib.Relation W) (a : A) :
  (∀ (v : A → PhilLib.Intension W),
      PhilLib.Valid
        (PhilLib.Modal.eval R v
          ((PhilLib.Modal.Formula.atom a).box.imp (PhilLib.Modal.Formula.atom a)))) ↔
    PhilLib.Frame.Reflexive R
```

**Axiom dependencies**  propext

### [`PhilLib.Modal.not_provable_T`](../PhilLib/Logic/ProofSystem.lean#L77)

Soundness and a one-world frame without edges show that K cannot derive T.

```lean
PhilLib.Modal.not_provable_T {A : Type} (a : A) :
  ¬PhilLib.Modal.Provable (fun x => False)
      ((PhilLib.Modal.Formula.atom a).box.imp (PhilLib.Modal.Formula.atom a))
```

**Axiom dependencies**  propext, Classical.choice

## PhilLib.Metaphysics.Grounding

[Module source](../PhilLib/Metaphysics/Grounding.lean) · 5 theorems

### [`PhilLib.Grounding.asymmetry`](../PhilLib/Metaphysics/Grounding.lean#L21)

Irreflexivity and transitivity rule out mutual grounding.

```lean
PhilLib.Grounding.asymmetry {F : Type} (G : PhilLib.Relation F) (h : PhilLib.Grounding.Strict G)
  {x y : F} (hxy : G x y) : ¬G y x
```

**Axiom dependencies**  none

### [`PhilLib.Grounding.has_foundation`](../PhilLib/Metaphysics/Grounding.lean#L25)

With transitivity and well-foundedness, every derivative fact has a fundamental ground.

```lean
PhilLib.Grounding.has_foundation {F : Type} (G : PhilLib.Relation F)
  (ht : PhilLib.Frame.Transitive G) (wf : WellFounded G) (x : F) :
  ∃ y, PhilLib.Grounding.Fundamental G y ∧ (y = x ∨ G y x)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Grounding.regress_strict`](../PhilLib/Metaphysics/Grounding.lean#L39)

The regress satisfies both requirements for a strict order.

```lean
PhilLib.Grounding.regress_strict : PhilLib.Grounding.Strict PhilLib.Grounding.regress
```

**Axiom dependencies**  none

### [`PhilLib.Grounding.regress_no_base`](../PhilLib/Metaphysics/Grounding.lean#L43)

Every natural number is grounded in its successor, so no fact is fundamental.

```lean
PhilLib.Grounding.regress_no_base (x : Nat) :
  ¬PhilLib.Grounding.Fundamental PhilLib.Grounding.regress x
```

**Axiom dependencies**  none

### [`PhilLib.Grounding.regress_not_wellFounded`](../PhilLib/Metaphysics/Grounding.lean#L47)

A strict order can fail to be well-founded.

```lean
PhilLib.Grounding.regress_not_wellFounded : ¬WellFounded PhilLib.Grounding.regress
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Metaphysics.Mereology

[Module source](../PhilLib/Metaphysics/Mereology.lean) · 5 theorems

### [`PhilLib.Mereology.weak_of_strong`](../PhilLib/Metaphysics/Mereology.lean#L28)

In a partial order, strong supplementation implies weak supplementation.

```lean
PhilLib.Mereology.weak_of_strong {A : Type} (P : PhilLib.Relation A)
  (h : PhilLib.Mereology.Parthood P) (s : PhilLib.Mereology.StrongSupplementation P) :
  PhilLib.Mereology.WeakSupplementation P
```

**Axiom dependencies**  none

### [`PhilLib.Mereology.strong_iff`](../PhilLib/Metaphysics/Mereology.lean#L33)

Strong supplementation characterizes parthood by inclusion of overlap profiles.

```lean
PhilLib.Mereology.strong_iff {A : Type} (P : PhilLib.Relation A)
  (h : PhilLib.Mereology.Parthood P) :
  PhilLib.Mereology.StrongSupplementation P ↔
    ∀ (x y : A),
      P x y ↔ ∀ (z : A), PhilLib.Mereology.Overlap P z x → PhilLib.Mereology.Overlap P z y
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Mereology.extensionality`](../PhilLib/Metaphysics/Mereology.lean#L57)

Under strong supplementation, wholes that overlap exactly the same things are identical.

```lean
PhilLib.Mereology.extensionality {A : Type} (P : PhilLib.Relation A)
  (h : PhilLib.Mereology.Parthood P) (s : PhilLib.Mereology.StrongSupplementation P) {x y : A}
  (e : ∀ (z : A), PhilLib.Mereology.Overlap P z x ↔ PhilLib.Mereology.Overlap P z y) : x = y
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Mereology.fusion_unique`](../PhilLib/Metaphysics/Mereology.lean#L67)

Under strong supplementation, a collection has at most one fusion.

```lean
PhilLib.Mereology.fusion_unique {A : Type} (P : PhilLib.Relation A)
  (h : PhilLib.Mereology.Parthood P) (s : PhilLib.Mereology.StrongSupplementation P)
  {F : A → Prop} {x y : A} (hx : PhilLib.Mereology.Fusion P F x)
  (hy : PhilLib.Mereology.Fusion P F y) : x = y
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Mereology.order_alone_insufficient`](../PhilLib/Metaphysics/Mereology.lean#L72)

A two-element chain violates weak supplementation because its least element overlaps everything.

```lean
PhilLib.Mereology.order_alone_insufficient :
  ∃ r, PhilLib.Mereology.Parthood r ∧ ¬PhilLib.Mereology.WeakSupplementation r
```

**Axiom dependencies**  propext

## PhilLib.Mind.Supervenience

[Module source](../PhilLib/Mind/Supervenience.lean) · 3 theorems

### [`PhilLib.Supervenience.weak_of_strong`](../PhilLib/Mind/Supervenience.lean#L22)

Restricting cross-world comparisons to a single world yields weak supervenience.

```lean
PhilLib.Supervenience.weak_of_strong {W I P M : Type} {physical : W → I → P}
  {mental : W → I → M} (h : PhilLib.Supervenience.Strong physical mental) :
  PhilLib.Supervenience.Weak physical mental
```

**Axiom dependencies**  none

### [`PhilLib.Supervenience.strong_of_weak`](../PhilLib/Mind/Supervenience.lean#L27)

Within-world comparisons suffice when a physical profile determines the world.

```lean
PhilLib.Supervenience.strong_of_weak {W I P M : Type} {physical : W → I → P}
  {mental : W → I → M} (h : PhilLib.Supervenience.Weak physical mental)
  (world : ∀ (w v : W) (i j : I), physical w i = physical v j → w = v) :
  PhilLib.Supervenience.Strong physical mental
```

**Axiom dependencies**  none

### [`PhilLib.Supervenience.weak_not_strong`](../PhilLib/Mind/Supervenience.lean#L37)

Both worlds contain distinct physical duplicates. Mental values flip between worlds.

```lean
PhilLib.Supervenience.weak_not_strong :
  ∃ physical mental,
    PhilLib.Supervenience.Weak physical mental ∧ ¬PhilLib.Supervenience.Strong physical mental
```

**Axiom dependencies**  none

## PhilLib.PhilosophyOfMathematics.Abstraction

[Module source](../PhilLib/PhilosophyOfMathematics/Abstraction.lean) · 5 theorems

### [`PhilLib.Abstraction.equinumerous_equivalence`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L21)

Equinumerosity is reflexive, symmetric, and transitive, so it supports a quotient.

```lean
PhilLib.Abstraction.equinumerous_equivalence {D : Type} :
  Equivalence PhilLib.Abstraction.Equinumerous
```

**Axiom dependencies**  none

### [`PhilLib.Abstraction.hume`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L43)

Two number objects coincide exactly when their concepts are equinumerous.

```lean
PhilLib.Abstraction.hume {D : Type} (F G : D → Prop) :
  PhilLib.Abstraction.number F = PhilLib.Abstraction.number G ↔
    PhilLib.Abstraction.Equinumerous F G
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Abstraction.singleton`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L47)

Any two singleton concepts have the same number.

```lean
PhilLib.Abstraction.singleton {D : Type} (a b : D) :
  (PhilLib.Abstraction.number fun x => x = a) = PhilLib.Abstraction.number fun x => x = b
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Abstraction.zero_iff`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L54)

A concept has number zero exactly when it has no instances.

```lean
PhilLib.Abstraction.zero_iff {D : Type} (F : D → Prop) :
  (PhilLib.Abstraction.number F = PhilLib.Abstraction.number fun x => False) ↔ ∀ (x : D), ¬F x
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Abstraction.no_basicLawV`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L69)

The diagonal argument uses only the implication from equal extensions to coextensive concepts.

```lean
PhilLib.Abstraction.no_basicLawV {D : Type} (extension : (D → Prop) → D) :
  ¬PhilLib.Abstraction.BasicLawV extension
```

**Axiom dependencies**  none

## PhilLib.Science.Intervention

[Module source](../PhilLib/Science/Intervention.lean) · 6 theorems

### [`PhilLib.Science.consistency`](../PhilLib/Science/Intervention.lean#L27)

Setting treatment to its natural value leaves the outcome unchanged.

```lean
PhilLib.Science.consistency {U X Y : Type} (m : PhilLib.Science.Model U X Y) (u : U) :
  PhilLib.Science.intervene (m.treatment u) m u = (PhilLib.Science.observe m u).snd
```

**Axiom dependencies**  none

### [`PhilLib.Science.same_observations`](../PhilLib/Science/Intervention.lean#L35)

Direct causation and a common cause agree observationally in every background state.

```lean
PhilLib.Science.same_observations :
  PhilLib.Science.observe PhilLib.Science.direct =
    PhilLib.Science.observe PhilLib.Science.commonCause
```

**Axiom dependencies**  none

### [`PhilLib.Science.different_interventions`](../PhilLib/Science/Intervention.lean#L38)

Setting treatment to true gives opposite outcomes when the background is false.

```lean
PhilLib.Science.different_interventions :
  PhilLib.Science.intervene true PhilLib.Science.direct ≠
    PhilLib.Science.intervene true PhilLib.Science.commonCause
```

**Axiom dependencies**  none

### [`PhilLib.Science.not_identified`](../PhilLib/Science/Intervention.lean#L44)

Even complete observations across background states need not identify an intervention.

```lean
PhilLib.Science.not_identified :
  ¬PhilLib.Determines PhilLib.Science.observe (PhilLib.Science.intervene true)
```

**Axiom dependencies**  none

### [`PhilLib.Science.identified`](../PhilLib/Science/Intervention.lean#L60)

Homogeneous responses and coverage of the target treatment identify the intervention.

```lean
PhilLib.Science.identified {U X Y : Type} (x : X) :
  PhilLib.Determines (fun m => PhilLib.Science.observe m.val.toModel) fun m =>
    PhilLib.Science.intervene x m.val.toModel
```

**Axiom dependencies**  Quot.sound

### [`PhilLib.Science.missing_coverage`](../PhilLib/Science/Intervention.lean#L73)

Even homogeneous responses leave an unobserved treatment value unidentified.

```lean
PhilLib.Science.missing_coverage :
  ¬PhilLib.Determines (fun m => PhilLib.Science.observe m.toModel) fun m =>
      PhilLib.Science.intervene true m.toModel
```

**Axiom dependencies**  none
