# PhilLib theorem index

464 named theorems. Signatures and transitive axiom dependencies come from Lean. Select a theorem name to view its proof.

- [PhilLib.Decision.Newcomb](#phillibdecisionnewcomb)
- [PhilLib.Epistemology.Agreement](#phillibepistemologyagreement)
- [PhilLib.Epistemology.BeliefRevision](#phillibepistemologybeliefrevision)
- [PhilLib.Epistemology.Closure](#phillibepistemologyclosure)
- [PhilLib.Epistemology.Gettier](#phillibepistemologygettier)
- [PhilLib.Epistemology.Knowledge](#phillibepistemologyknowledge)
- [PhilLib.Epistemology.KnowledgeBelief](#phillibepistemologyknowledgebelief)
- [PhilLib.Epistemology.PublicAnnouncement](#phillibepistemologypublicannouncement)
- [PhilLib.Epistemology.Tracking](#phillibepistemologytracking)
- [PhilLib.Ethics.Alternatives](#phillibethicsalternatives)
- [PhilLib.Ethics.Dilemmas](#phillibethicsdilemmas)
- [PhilLib.Ethics.Distribution](#phillibethicsdistribution)
- [PhilLib.Ethics.LiberalParadox](#phillibethicsliberalparadox)
- [PhilLib.Ethics.Obligation](#phillibethicsobligation)
- [PhilLib.Ethics.Population](#phillibethicspopulation)
- [PhilLib.Ethics.SocialChoice](#phillibethicssocialchoice)
- [PhilLib.Language.Descriptions](#philliblanguagedescriptions)
- [PhilLib.Language.Reference](#philliblanguagereference)
- [PhilLib.Language.Support](#philliblanguagesupport)
- [PhilLib.Language.Truth](#philliblanguagetruth)
- [PhilLib.Language.Vagueness](#philliblanguagevagueness)
- [PhilLib.Logic.Basic](#philliblogicbasic)
- [PhilLib.Logic.Comparison](#philliblogiccomparison)
- [PhilLib.Logic.Conditionals](#philliblogicconditionals)
- [PhilLib.Logic.Counterfactual](#philliblogiccounterfactual)
- [PhilLib.Logic.Determination](#philliblogicdetermination)
- [PhilLib.Logic.Frames](#philliblogicframes)
- [PhilLib.Logic.Interactions](#philliblogicinteractions)
- [PhilLib.Logic.ManyValued](#philliblogicmanyvalued)
- [PhilLib.Logic.ProofSystem](#philliblogicproofsystem)
- [PhilLib.Logic.Quantified](#philliblogicquantified)
- [PhilLib.Logic.Time](#philliblogictime)
- [PhilLib.Metaphysics.Atomism](#phillibmetaphysicsatomism)
- [PhilLib.Metaphysics.Causation](#phillibmetaphysicscausation)
- [PhilLib.Metaphysics.Grounding](#phillibmetaphysicsgrounding)
- [PhilLib.Metaphysics.Identity](#phillibmetaphysicsidentity)
- [PhilLib.Metaphysics.Mereology](#phillibmetaphysicsmereology)
- [PhilLib.Metaphysics.PersonalIdentity](#phillibmetaphysicspersonalidentity)
- [PhilLib.Mind.Global](#phillibmindglobal)
- [PhilLib.Mind.Supervenience](#phillibmindsupervenience)
- [PhilLib.PhilosophyOfMathematics.Abstraction](#phillibphilosophyofmathematicsabstraction)
- [PhilLib.PhilosophyOfMathematics.Principles](#phillibphilosophyofmathematicsprinciples)
- [PhilLib.Religion.Ontological](#phillibreligionontological)
- [PhilLib.Science.Confirmation](#phillibscienceconfirmation)
- [PhilLib.Science.Identification](#phillibscienceidentification)
- [PhilLib.Science.Intervention](#phillibscienceintervention)
- [PhilLib.Science.Ravens](#phillibscienceravens)

## PhilLib.Decision.Newcomb

[Module source](../PhilLib/Decision/Newcomb.lean) · 14 theorems

### [`PhilLib.Newcomb.statewise_gain`](../PhilLib/Decision/Newcomb.lean#L51)

For either state of the opaque box, taking both collects exactly the extra bonus.

```lean
PhilLib.Newcomb.statewise_gain (s : PhilLib.Newcomb.Stakes) (u : PhilLib.Newcomb.Act × Bool) :
  PhilLib.Science.intervene PhilLib.Newcomb.Act.two (PhilLib.Newcomb.mechanism s) u =
    PhilLib.Science.intervene PhilLib.Newcomb.Act.one (PhilLib.Newcomb.mechanism s) u + s.bonus
```

**Axiom dependencies**  propext

### [`PhilLib.Newcomb.row_gain`](../PhilLib/Decision/Newcomb.lean#L72)

The weighted gain from intervention is the mass of the row times the bonus.

```lean
PhilLib.Newcomb.row_gain (s : PhilLib.Newcomb.Stakes) (r : PhilLib.Newcomb.Row)
  (a : PhilLib.Newcomb.Act) :
  PhilLib.Newcomb.evaluate s r a PhilLib.Newcomb.Act.two =
    PhilLib.Newcomb.evaluate s r a PhilLib.Newcomb.Act.one + r.mass * s.bonus
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Newcomb.causal_two`](../PhilLib/Decision/Newcomb.lean#L79)

Statewise dominance survives averaging over the full background population.

```lean
PhilLib.Newcomb.causal_two (p : PhilLib.Newcomb.Problem) :
  PhilLib.Newcomb.CDT p PhilLib.Newcomb.Act.two PhilLib.Newcomb.Act.one
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Newcomb.one_value`](../PhilLib/Decision/Newcomb.lean#L96)

One-boxing pays only in the full state.

```lean
PhilLib.Newcomb.one_value (s : PhilLib.Newcomb.Stakes) (r : PhilLib.Newcomb.Row)
  (a : PhilLib.Newcomb.Act) :
  PhilLib.Newcomb.evaluate s r a PhilLib.Newcomb.Act.one = r.full * s.prize
```

**Axiom dependencies**  propext

### [`PhilLib.Newcomb.evidential_one`](../PhilLib/Decision/Newcomb.lean#L102)

Evidence favors one box exactly above the threshold. Equal row masses
are needed to compare the unnormalized expected payoffs.

```lean
PhilLib.Newcomb.evidential_one :
  PhilLib.Comparison.Equivalent
    (fun p => PhilLib.Newcomb.EDT p PhilLib.Newcomb.Act.one PhilLib.Newcomb.Act.two)
    PhilLib.Newcomb.AboveThreshold
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Newcomb.evidential_two`](../PhilLib/Decision/Newcomb.lean#L107)

Evidence favors both boxes exactly below the threshold.

```lean
PhilLib.Newcomb.evidential_two :
  PhilLib.Comparison.Equivalent
    (fun p => PhilLib.Newcomb.EDT p PhilLib.Newcomb.Act.two PhilLib.Newcomb.Act.one)
    PhilLib.Newcomb.BelowThreshold
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Newcomb.evidential_tie`](../PhilLib/Decision/Newcomb.lean#L112)

At the exact cutoff the two acts tie by evidential expected utility.

```lean
PhilLib.Newcomb.evidential_tie (p : PhilLib.Newcomb.Problem) :
  PhilLib.Newcomb.evidentialValue p PhilLib.Newcomb.Act.one =
      PhilLib.Newcomb.evidentialValue p PhilLib.Newcomb.Act.two ↔
    p.givenOne.full * p.stakes.prize =
      p.givenTwo.full * p.stakes.prize + p.givenOne.mass * p.stakes.bonus
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Newcomb.reversal_iff`](../PhilLib/Decision/Newcomb.lean#L119)

With only two acts, a strict reversal occurs exactly above the cutoff.

```lean
PhilLib.Newcomb.reversal_iff :
  PhilLib.Comparison.Equivalent
    (fun p => PhilLib.Comparison.Reversal (PhilLib.Newcomb.EDT p) (PhilLib.Newcomb.CDT p))
    PhilLib.Newcomb.AboveThreshold
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Newcomb.agreement_iff`](../PhilLib/Decision/Newcomb.lean#L133)

Agreement on the full strict ranking requires being below the cutoff.
At the cutoff, lack of a reversal does not imply agreement.

```lean
PhilLib.Newcomb.agreement_iff :
  PhilLib.Comparison.Equivalent
    (fun p =>
      ∀ (x y : PhilLib.Newcomb.Act), PhilLib.Newcomb.EDT p x y ↔ PhilLib.Newcomb.CDT p x y)
    PhilLib.Newcomb.BelowThreshold
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Newcomb.symmetric_cutoff`](../PhilLib/Decision/Newcomb.lean#L156)

For symmetric prediction, the cutoff compares the weighted extra hits
with the bonus weighted by the whole row.

```lean
PhilLib.Newcomb.symmetric_cutoff (s : PhilLib.Newcomb.Stakes) (hits misses : Nat)
  (h : 0 < hits + misses) :
  PhilLib.Newcomb.EDT (PhilLib.Newcomb.symmetric s hits misses h) PhilLib.Newcomb.Act.one
      PhilLib.Newcomb.Act.two ↔
    misses * s.prize + (hits + misses) * s.bonus < hits * s.prize
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Newcomb.agreement_without_signal`](../PhilLib/Decision/Newcomb.lean#L163)

If the acts provide identical evidence about the contents, the two rules
agree on every comparison, regardless of the prior probability of a full box.

```lean
PhilLib.Newcomb.agreement_without_signal (p : PhilLib.Newcomb.Problem)
  (h : p.givenOne.full = p.givenTwo.full) (x y : PhilLib.Newcomb.Act) :
  PhilLib.Newcomb.EDT p x y ↔ PhilLib.Newcomb.CDT p x y
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Newcomb.recommendation_conflict`](../PhilLib/Decision/Newcomb.lean#L172)

If causal and evidential values give opposite strict verdicts, no
asymmetric recommendation can honor both. Either rule alone is feasible.

```lean
PhilLib.Newcomb.recommendation_conflict (p : PhilLib.Newcomb.Problem)
  (h : PhilLib.Newcomb.AboveThreshold p) :
  PhilLib.Comparison.Conflict
    (fun r => ∀ (x y : PhilLib.Newcomb.Act), PhilLib.Newcomb.CDT p x y → r.val x y) fun r =>
    ∀ (x y : PhilLib.Newcomb.Act), PhilLib.Newcomb.EDT p x y → r.val x y
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Newcomb.standard_reversal`](../PhilLib/Decision/Newcomb.lean#L185)

A 90 percent predictor reverses the two strict judgments at the standard stakes.

```lean
PhilLib.Newcomb.standard_reversal :
  PhilLib.Comparison.Reversal
    (PhilLib.Newcomb.EDT (PhilLib.Newcomb.symmetric PhilLib.Newcomb.standard 9 1 ⋯))
    (PhilLib.Newcomb.CDT (PhilLib.Newcomb.symmetric PhilLib.Newcomb.standard 9 1 ⋯))
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Newcomb.two_box_implication`](../PhilLib/Decision/Newcomb.lean#L192)

On admissible problems, an evidential preference for both boxes entails
the causal preference. Predictors at chance and at 90 percent witness strictness.

```lean
PhilLib.Newcomb.two_box_implication :
  PhilLib.Comparison.Strict
    (fun p => PhilLib.Newcomb.EDT p PhilLib.Newcomb.Act.two PhilLib.Newcomb.Act.one) fun p =>
    PhilLib.Newcomb.CDT p PhilLib.Newcomb.Act.two PhilLib.Newcomb.Act.one
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Epistemology.Agreement

[Module source](../PhilLib/Epistemology/Agreement.lean) · 9 theorems

### [`PhilLib.Agreement.mass_positive`](../PhilLib/Epistemology/Agreement.lean#L56)

Every event containing a state has strictly positive prior mass.

```lean
PhilLib.Agreement.mass_positive {W : Type} (μ : PhilLib.Agreement.Prior W) (C : W → Bool)
  {x : W} (hx : C x = true) : 0 < PhilLib.Agreement.mass μ.weight C μ.states
```

**Axiom dependencies**  propext

### [`PhilLib.Agreement.cell_positive`](../PhilLib/Epistemology/Agreement.lean#L71)

In particular, no agent ever conditions on a null information cell.

```lean
PhilLib.Agreement.cell_positive {W : Type} (μ : PhilLib.Agreement.Prior W)
  (A : PhilLib.Agreement.Partition W) (x : W) :
  0 < PhilLib.Agreement.mass μ.weight (A.cell x) μ.states
```

**Axiom dependencies**  propext

### [`PhilLib.Agreement.mass_split`](../PhilLib/Epistemology/Agreement.lean#L76)

Split the sum on C into the sum on its subset D and the remainder.

```lean
PhilLib.Agreement.mass_split {W : Type} (f : W → Nat) (C D : W → Bool)
  (sub : ∀ (x : W), D x = true → C x = true) (xs : List W) :
  PhilLib.Agreement.mass f C xs =
    PhilLib.Agreement.mass f D xs + PhilLib.Agreement.mass f (fun x => C x && !D x) xs
```

**Axiom dependencies**  propext

### [`PhilLib.Agreement.aggregate`](../PhilLib/Epistemology/Agreement.lean#L102)

A constant cell posterior is preserved on a union of those cells.
The induction removes an entire cell at a time from the event under consideration.

```lean
PhilLib.Agreement.aggregate {W : Type} (μ : PhilLib.Agreement.Prior W)
  (A : PhilLib.Agreement.Partition W) (E : W → Bool) (q : PhilLib.Agreement.Rate) (C : W → Bool)
  (closed : PhilLib.Agreement.Closed A C)
  (constant : ∀ (x : W), C x = true → PhilLib.Agreement.Posterior μ A E q x) :
  PhilLib.Agreement.Balanced μ E q C
```

**Axiom dependencies**  propext

### [`PhilLib.Agreement.common_iff_all_levels`](../PhilLib/Epistemology/Agreement.lean#L167)

The closed-event characterization is equivalent to truth at every finite
depth of mutual knowledge, including depth zero.

```lean
PhilLib.Agreement.common_iff_all_levels {W : Type} (A B : PhilLib.Agreement.Partition W)
  (p : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent (PhilLib.Agreement.Common A B p) fun x =>
    ∀ (n : Nat), PhilLib.Agreement.level A B p n x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Agreement.agreement`](../PhilLib/Epistemology/Agreement.lean#L186)

Aumann agreement for two finite information partitions and a common prior.
The fractions may differ in representation, so the conclusion is a cross-product.

```lean
PhilLib.Agreement.agreement {W : Type} (μ : PhilLib.Agreement.Prior W)
  (A B : PhilLib.Agreement.Partition W) (E : W → Bool) (a b : PhilLib.Agreement.Rate) {x : W}
  (h :
    PhilLib.Agreement.Common A B
      (fun y => PhilLib.Agreement.Posterior μ A E a y ∧ PhilLib.Agreement.Posterior μ B E b y)
      x) :
  PhilLib.Agreement.Same a b
```

**Axiom dependencies**  propext

### [`PhilLib.Agreement.Example.mutual_disagreement`](../PhilLib/Epistemology/Agreement.lean#L239)

With the same prior, both agents know both reports at the middle state,
yet Alice assigns two thirds and Bob assigns one third.

```lean
PhilLib.Agreement.Example.mutual_disagreement :
  PhilLib.Agreement.Mutual PhilLib.Agreement.Example.alice PhilLib.Agreement.Example.bob
      PhilLib.Agreement.Example.reports PhilLib.Agreement.Example.State.middle ∧
    ¬PhilLib.Agreement.Same PhilLib.Agreement.Example.high PhilLib.Agreement.Example.low
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Agreement.Example.common_stronger`](../PhilLib/Epistemology/Agreement.lean#L253)

Common knowledge strictly strengthens one round of mutual knowledge
even for fully supported finite partitions.

```lean
PhilLib.Agreement.Example.common_stronger :
  PhilLib.Comparison.Strict
    (fun p =>
      PhilLib.Agreement.Common PhilLib.Agreement.Example.alice PhilLib.Agreement.Example.bob p
        PhilLib.Agreement.Example.State.middle)
    fun p =>
    PhilLib.Agreement.Mutual PhilLib.Agreement.Example.alice PhilLib.Agreement.Example.bob p
      PhilLib.Agreement.Example.State.middle
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Agreement.Example.different_priors`](../PhilLib/Epistemology/Agreement.lean#L273)

With different priors the reports can be common knowledge and unequal
even when the agents have exactly the same information partition.

```lean
PhilLib.Agreement.Example.different_priors :
  PhilLib.Agreement.Common PhilLib.Agreement.Example.uninformative
      PhilLib.Agreement.Example.uninformative
      (fun y =>
        PhilLib.Agreement.Posterior (PhilLib.Agreement.Example.biased true)
            PhilLib.Agreement.Example.uninformative id PhilLib.Agreement.Example.high y ∧
          PhilLib.Agreement.Posterior (PhilLib.Agreement.Example.biased false)
            PhilLib.Agreement.Example.uninformative id PhilLib.Agreement.Example.low y)
      true ∧
    ¬PhilLib.Agreement.Same PhilLib.Agreement.Example.high PhilLib.Agreement.Example.low
```

**Axiom dependencies**  propext, Classical.choice

## PhilLib.Epistemology.BeliefRevision

[Module source](../PhilLib/Epistemology/BeliefRevision.lean) · 18 theorems

### [`PhilLib.BeliefRevision.harper_acceptance`](../PhilLib/Epistemology/BeliefRevision.lean#L38)

Acceptance after Harper contraction is the intersection of the two sets of commitments.

```lean
PhilLib.BeliefRevision.harper_acceptance {W : Type} (B : PhilLib.Intension W)
  (R : PhilLib.BeliefRevision.Change W) (p : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent (PhilLib.Entails (PhilLib.BeliefRevision.harper B R p)) fun q =>
    PhilLib.Entails B q ∧ PhilLib.Entails (R (PhilLib.BeliefRevision.complement p)) q
```

**Axiom dependencies**  none

### [`PhilLib.BeliefRevision.levi_harper_iff`](../PhilLib/Epistemology/BeliefRevision.lean#L50)

Converting revision to contraction and back preserves precisely successful,
inclusion-respecting revision operators. No rank assumptions are needed.

```lean
PhilLib.BeliefRevision.levi_harper_iff {W : Type} (B : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent
    (fun R => PhilLib.BeliefRevision.levi (PhilLib.BeliefRevision.harper B R) = R) fun R =>
    PhilLib.BeliefRevision.Success R ∧ PhilLib.BeliefRevision.RevisionInclusion B R
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.BeliefRevision.harper_levi_iff`](../PhilLib/Epistemology/BeliefRevision.lean#L79)

Converting contraction to revision and back preserves precisely the operators
that lose commitments only and recover the old commitments upon re-expansion.

```lean
PhilLib.BeliefRevision.harper_levi_iff {W : Type} (B : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent
    (fun C => PhilLib.BeliefRevision.harper B (PhilLib.BeliefRevision.levi C) = C) fun C =>
    PhilLib.BeliefRevision.ContractionInclusion B C ∧ PhilLib.BeliefRevision.Recovery B C
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.BeliefRevision.ranked_success`](../PhilLib/Epistemology/BeliefRevision.lean#L116)

The input is accepted after revision, including vacuous acceptance for impossible inputs.

```lean
PhilLib.BeliefRevision.ranked_success {W : Type} (r : W → W → Nat) (w : W) :
  PhilLib.BeliefRevision.Success (PhilLib.BeliefRevision.revise r w)
```

**Axiom dependencies**  none

### [`PhilLib.BeliefRevision.consistent_iff`](../PhilLib/Epistemology/BeliefRevision.lean#L119)

Ranked revision preserves consistency exactly for satisfiable inputs.

```lean
PhilLib.BeliefRevision.consistent_iff {W : Type} (r : W → W → Nat) (w : W) :
  PhilLib.Comparison.Equivalent (fun p => ∃ v, PhilLib.BeliefRevision.revise r w p v) fun p =>
    ∃ v, p v
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.BeliefRevision.superexpansion`](../PhilLib/Epistemology/BeliefRevision.lean#L129)

Superexpansion in possible-world semantics. A minimal p-world satisfying q
is also minimal among the worlds satisfying both.

```lean
PhilLib.BeliefRevision.superexpansion {W : Type} (r : W → W → Nat) (w : W)
  (p q : PhilLib.Intension W) :
  PhilLib.Comparison.Implies
    (PhilLib.BeliefRevision.expand (PhilLib.BeliefRevision.revise r w p) q)
    (PhilLib.BeliefRevision.revise r w (PhilLib.BeliefRevision.expand p q))
```

**Axiom dependencies**  none

### [`PhilLib.BeliefRevision.conditional_expansion`](../PhilLib/Epistemology/BeliefRevision.lean#L135)

If a best p-world satisfies q, adding q just filters the old selection.
The reverse direction of the equivalence is subexpansion under consistency.

```lean
PhilLib.BeliefRevision.conditional_expansion {W : Type} (r : W → W → Nat) (w : W)
  (p q : PhilLib.Intension W)
  (live : ∃ v, PhilLib.BeliefRevision.expand (PhilLib.BeliefRevision.revise r w p) q v) :
  PhilLib.Comparison.Equivalent
    (PhilLib.BeliefRevision.expand (PhilLib.BeliefRevision.revise r w p) q)
    (PhilLib.BeliefRevision.revise r w (PhilLib.BeliefRevision.expand p q))
```

**Axiom dependencies**  none

### [`PhilLib.BeliefRevision.ranked_inclusion`](../PhilLib/Epistemology/BeliefRevision.lean#L145)

Every prior world consistent with the input survives revision.

```lean
PhilLib.BeliefRevision.ranked_inclusion {W : Type} (r : W → W → Nat) (w : W) :
  PhilLib.BeliefRevision.RevisionInclusion (PhilLib.BeliefRevision.prior r w)
    (PhilLib.BeliefRevision.revise r w)
```

**Axiom dependencies**  none

### [`PhilLib.BeliefRevision.vacuity`](../PhilLib/Epistemology/BeliefRevision.lean#L149)

Revision by an input compatible with the prior agrees with simple expansion.

```lean
PhilLib.BeliefRevision.vacuity {W : Type} (r : W → W → Nat) (w : W) (p : PhilLib.Intension W)
  (live : ∃ v, PhilLib.BeliefRevision.expand (PhilLib.BeliefRevision.prior r w) p v) :
  PhilLib.Comparison.Equivalent
    (PhilLib.BeliefRevision.expand (PhilLib.BeliefRevision.prior r w) p)
    (PhilLib.BeliefRevision.revise r w p)
```

**Axiom dependencies**  none

### [`PhilLib.BeliefRevision.ranked_levi_harper`](../PhilLib/Epistemology/BeliefRevision.lean#L157)

Ranked revision can be reconstructed from its Harper contraction.

```lean
PhilLib.BeliefRevision.ranked_levi_harper {W : Type} (r : W → W → Nat) (w : W) :
  PhilLib.BeliefRevision.levi
      (PhilLib.BeliefRevision.harper (PhilLib.BeliefRevision.prior r w)
        (PhilLib.BeliefRevision.revise r w)) =
    PhilLib.BeliefRevision.revise r w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.BeliefRevision.ranked_contraction`](../PhilLib/Epistemology/BeliefRevision.lean#L161)

The contraction induced by ranked revision satisfies inclusion and recovery.

```lean
PhilLib.BeliefRevision.ranked_contraction {W : Type} (r : W → W → Nat) (w : W) :
  PhilLib.BeliefRevision.ContractionInclusion (PhilLib.BeliefRevision.prior r w)
      (PhilLib.BeliefRevision.harper (PhilLib.BeliefRevision.prior r w)
        (PhilLib.BeliefRevision.revise r w)) ∧
    PhilLib.BeliefRevision.Recovery (PhilLib.BeliefRevision.prior r w)
      (PhilLib.BeliefRevision.harper (PhilLib.BeliefRevision.prior r w)
        (PhilLib.BeliefRevision.revise r w))
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.BeliefRevision.contraction_success`](../PhilLib/Epistemology/BeliefRevision.lean#L168)

Contracting a nonvalid sentence leaves at least one counterexample open.

```lean
PhilLib.BeliefRevision.contraction_success {W : Type} (r : W → W → Nat) (w : W)
  (p : PhilLib.Intension W) (hn : ¬PhilLib.Valid p) :
  ¬PhilLib.Entails
      (PhilLib.BeliefRevision.harper (PhilLib.BeliefRevision.prior r w)
        (PhilLib.BeliefRevision.revise r w) p)
      p
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.BeliefRevision.restrict_selection`](../PhilLib/Epistemology/BeliefRevision.lean#L198)

If an input is strengthened to a proposition compatible with the old
selection, the supplementary postulates identify the result with that restriction.

```lean
PhilLib.BeliefRevision.restrict_selection {W : Type} {R : PhilLib.BeliefRevision.Change W}
  (supp : PhilLib.BeliefRevision.Supplementary R) {p q : PhilLib.Intension W}
  (sub : PhilLib.Entails q p) (live : ∃ v, PhilLib.BeliefRevision.expand (R p) q v) :
  R q = PhilLib.BeliefRevision.expand (R p) q
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.BeliefRevision.factoring_iff_supplementary`](../PhilLib/Epistemology/BeliefRevision.lean#L211)

In the full predicate semantics, disjunctive factoring is equivalent to
superexpansion and subexpansion together, given success and consistency preservation.

```lean
PhilLib.BeliefRevision.factoring_iff_supplementary {W : Type} :
  PhilLib.Comparison.Equivalent (fun R => PhilLib.BeliefRevision.DisjunctiveFactoring R.val)
    fun R => PhilLib.BeliefRevision.Supplementary R.val
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.BeliefRevision.ranked_factoring`](../PhilLib/Epistemology/BeliefRevision.lean#L275)

Ranked revision factors over disjunctions, including ties and impossible inputs.

```lean
PhilLib.BeliefRevision.ranked_factoring {W : Type} (r : W → W → Nat) (w : W) :
  PhilLib.BeliefRevision.DisjunctiveFactoring (PhilLib.BeliefRevision.revise r w)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.BeliefRevision.monotone_iff_flat`](../PhilLib/Epistemology/BeliefRevision.lean#L285)

Monotonicity in the input holds precisely when all alternatives tie.
Singleton inputs expose every world that a nonconstant ranking would discard.

```lean
PhilLib.BeliefRevision.monotone_iff_flat {W : Type} (w : W) :
  PhilLib.Comparison.Equivalent
    (fun rank => PhilLib.BeliefRevision.MonotoneInputs (PhilLib.BeliefRevision.revise rank w))
    fun rank => ∀ (u v : W), rank w u = rank w v
```

**Axiom dependencies**  none

### [`PhilLib.BeliefRevision.decisive_iff_no_ties`](../PhilLib/Epistemology/BeliefRevision.lean#L299)

Every revised state decides each proposition precisely when distinct worlds
never tie. This is conditional excluded middle under the ranked interpretation.

```lean
PhilLib.BeliefRevision.decisive_iff_no_ties {W : Type} (w : W) :
  PhilLib.Comparison.Equivalent
    (fun rank => PhilLib.BeliefRevision.Decisive (PhilLib.BeliefRevision.revise rank w))
    fun rank => ∀ (u v : W), rank w u = rank w v → u = v
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.BeliefRevision.monotonicity_decisiveness_conflict`](../PhilLib/Epistemology/BeliefRevision.lean#L306)

On two worlds the flat and the injective rankings witness opposing commitments.
Input monotonicity and universal decisiveness cannot hold together.

```lean
PhilLib.BeliefRevision.monotonicity_decisiveness_conflict :
  PhilLib.Comparison.Conflict
    (fun rank =>
      PhilLib.BeliefRevision.MonotoneInputs (PhilLib.BeliefRevision.revise rank false))
    fun rank => PhilLib.BeliefRevision.Decisive (PhilLib.BeliefRevision.revise rank false)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Epistemology.Closure

[Module source](../PhilLib/Epistemology/Closure.lean) · 8 theorems

### [`PhilLib.Epistemology.relevant_closed`](../PhilLib/Epistemology/Closure.lean#L28)

Conjunctive belief and truth at relevant alternatives both preserve modus ponens.

```lean
PhilLib.Epistemology.relevant_closed {W : Type} (m : PhilLib.Gettier.Model W) (w : W) :
  PhilLib.Epistemology.Closed (PhilLib.Epistemology.Relevant m w)
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.justified_closed`](../PhilLib/Epistemology/Closure.lean#L32)

Truth, belief, and normal support each preserve modus ponens.

```lean
PhilLib.Epistemology.justified_closed {W : Type} (m : PhilLib.Gettier.Model W) (w : W) :
  PhilLib.Epistemology.Closed (PhilLib.Epistemology.Justified m w)
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.closed_congr`](../PhilLib/Epistemology/Closure.lean#L36)

Closure transfers between extensionally equivalent analyses.

```lean
PhilLib.Epistemology.closed_congr {W : Type} {A B : PhilLib.Epistemology.Analysis W}
  (h : PhilLib.Comparison.Equivalent A B) (ha : PhilLib.Epistemology.Closed A) :
  PhilLib.Epistemology.Closed B
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.relevant_iff_covered`](../PhilLib/Epistemology/Closure.lean#L40)

The two box-based analyses agree exactly when no relevant alternative is left uncovered.

```lean
PhilLib.Epistemology.relevant_iff_covered {W : Type} (m : PhilLib.Gettier.Model W) (w : W) :
  PhilLib.Comparison.Equivalent (PhilLib.Epistemology.Relevant m w)
      (PhilLib.Epistemology.Justified m w) ↔
    ∀ (v : W), m.relevant w v → v = w ∨ m.belief w v ∨ m.normal w v
```

**Axiom dependencies**  propext

### [`PhilLib.Epistemology.ford_strict`](../PhilLib/Epistemology/Closure.lean#L47)

The Ford model makes the relevant-alternatives analysis strictly stronger than JTB.

```lean
PhilLib.Epistemology.ford_strict :
  PhilLib.Comparison.Strict
    (PhilLib.Epistemology.Relevant PhilLib.Gettier.Ford.scene
      PhilLib.Gettier.Ford.World.barcelona)
    (PhilLib.Epistemology.Justified PhilLib.Gettier.Ford.scene
      PhilLib.Gettier.Ford.World.barcelona)
```

**Axiom dependencies**  propext

### [`PhilLib.Epistemology.tracking_closure_conflict`](../PhilLib/Epistemology/Closure.lean#L54)

The tracking extension and closure cannot both characterize a single analysis.
The two witnesses are the relevant-alternatives analysis and tracking itself.

```lean
PhilLib.Epistemology.tracking_closure_conflict :
  PhilLib.Comparison.Conflict PhilLib.Epistemology.Closed fun A =>
    PhilLib.Comparison.Equivalent A (PhilLib.Tracking.Tracks PhilLib.Tracking.Zoo.scene)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Epistemology.no_gettier_model_representation`](../PhilLib/Epistemology/Closure.lean#L62)

No choice of belief, support, or relevance relations recovers tracking on all zoo propositions.

```lean
PhilLib.Epistemology.no_gettier_model_representation
  (m : PhilLib.Gettier.Model PhilLib.Tracking.Zoo.World) (w : PhilLib.Tracking.Zoo.World) :
  ¬PhilLib.Comparison.Equivalent (PhilLib.Epistemology.Relevant m w)
        (PhilLib.Tracking.Tracks PhilLib.Tracking.Zoo.scene) ∧
    ¬PhilLib.Comparison.Equivalent (PhilLib.Epistemology.Justified m w)
        (PhilLib.Tracking.Tracks PhilLib.Tracking.Zoo.scene)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Epistemology.locate_disagreement`](../PhilLib/Epistemology/Closure.lean#L69)

Any closed analysis accepting both tracked premises disagrees with tracking on the conclusion.

```lean
PhilLib.Epistemology.locate_disagreement
  (A : PhilLib.Epistemology.Analysis PhilLib.Tracking.Zoo.World)
  (hc : PhilLib.Epistemology.Closed A) (hz : A PhilLib.Tracking.Zoo.isZebra)
  (hi : A fun w => PhilLib.Tracking.Zoo.isZebra w → PhilLib.Tracking.Zoo.notPaintedMule w) :
  A PhilLib.Tracking.Zoo.notPaintedMule ∧
    ¬PhilLib.Tracking.Tracks PhilLib.Tracking.Zoo.scene PhilLib.Tracking.Zoo.notPaintedMule
```

**Axiom dependencies**  propext, Classical.choice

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

## PhilLib.Epistemology.KnowledgeBelief

[Module source](../PhilLib/Epistemology/KnowledgeBelief.lean) · 8 theorems

### [`PhilLib.Epistemology.knowledge_belief_iff`](../PhilLib/Epistemology/KnowledgeBelief.lean#L28)

Knowledge entails belief exactly when every doxastic alternative is epistemically possible.

```lean
PhilLib.Epistemology.knowledge_belief_iff {W : Type} (K B : PhilLib.Relation W) :
  PhilLib.Epistemology.KnowledgeImpliesBelief K B ↔ ∀ (w v : W), B w v → K w v
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.believes_knowledge_iff`](../PhilLib/Epistemology/KnowledgeBelief.lean#L34)

Believing that one knows every belief is equivalent to closure along B-then-K paths.

```lean
PhilLib.Epistemology.believes_knowledge_iff {W : Type} (K B : PhilLib.Relation W) :
  PhilLib.Epistemology.BelievesKnowledge K B ↔ ∀ (w v u : W), B w v → K v u → B w u
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.knows_beliefs_iff`](../PhilLib/Epistemology/KnowledgeBelief.lean#L40)

Knowing one's beliefs reverses the order of the two relations in the frame condition.

```lean
PhilLib.Epistemology.knows_beliefs_iff {W : Type} (K B : PhilLib.Relation W) :
  PhilLib.Epistemology.KnowsBeliefs K B ↔ ∀ (w v u : W), K w v → B v u → B w u
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.collapse_iff`](../PhilLib/Epistemology/KnowledgeBelief.lean#L47)

Negative introspection for knowledge, consistency of belief, and two bridges force
knowledge and belief to coincide. The reverse direction uses positive introspection.

```lean
PhilLib.Epistemology.collapse_iff {W : Type} {K B : PhilLib.Relation W}
  (hk : PhilLib.Frame.S5 K) (hb : PhilLib.Frame.Serial B) :
  PhilLib.Epistemology.KnowledgeImpliesBelief K B ∧ PhilLib.Epistemology.BelievesKnowledge K B ↔
    K = B
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Epistemology.s5_iff_factive_kd45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L63)

Factivity is exactly the missing condition for KD45 to give S5.

```lean
PhilLib.Epistemology.s5_iff_factive_kd45 {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Frame.S5 fun r =>
    PhilLib.Epistemology.KD45 r ∧ PhilLib.Frame.T r
```

**Axiom dependencies**  propext

### [`PhilLib.Epistemology.biased_kd45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L76)

Both introspections and seriality can hold in the presence of false belief.

```lean
PhilLib.Epistemology.biased_kd45 :
  PhilLib.Epistemology.KD45 PhilLib.Epistemology.biased ∧
    ¬PhilLib.Frame.T PhilLib.Epistemology.biased
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.knows_beliefs_without_converse`](../PhilLib/Epistemology/KnowledgeBelief.lean#L83)

Knowing one's beliefs is compatible with false beliefs, even under S5 knowledge.

```lean
PhilLib.Epistemology.knows_beliefs_without_converse :
  ∃ K B,
    PhilLib.Frame.S5 K ∧
      PhilLib.Epistemology.KD45 B ∧
        ¬PhilLib.Frame.T B ∧
          PhilLib.Epistemology.KnowledgeImpliesBelief K B ∧
            PhilLib.Epistemology.KnowsBeliefs K B ∧ ¬PhilLib.Epistemology.BelievesKnowledge K B
```

**Axiom dependencies**  none

### [`PhilLib.Epistemology.s4_kd45_independent`](../PhilLib/Epistemology/KnowledgeBelief.lean#L96)

S4 and KD45 realize all four combinations on two-world frames.

```lean
PhilLib.Epistemology.s4_kd45_independent :
  PhilLib.Comparison.Independent PhilLib.Frame.S4 PhilLib.Epistemology.KD45
```

**Axiom dependencies**  propext

## PhilLib.Epistemology.PublicAnnouncement

[Module source](../PhilLib/Epistemology/PublicAnnouncement.lean) · 16 theorems

### [`PhilLib.PublicAnnouncement.seriality_iff_reflexive`](../PhilLib/Epistemology/PublicAnnouncement.lean#L44)

Requiring consistency after every truthful announcement forces reflexivity.
An announcement that singles out the actual world suffices for the converse test.

```lean
PhilLib.PublicAnnouncement.seriality_iff_reflexive {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.PublicAnnouncement.PreservesSeriality
    PhilLib.Frame.Reflexive
```

**Axiom dependencies**  none

### [`PhilLib.PublicAnnouncement.stable_kd45_iff_s5`](../PhilLib/Epistemology/PublicAnnouncement.lean#L55)

A KD45 belief frame retains consistency after every truthful announcement
exactly when it is already an S5 frame.

```lean
PhilLib.PublicAnnouncement.stable_kd45_iff_s5 {W : Type} :
  PhilLib.Comparison.Equivalent
    (fun R => PhilLib.Epistemology.KD45 R ∧ PhilLib.PublicAnnouncement.PreservesSeriality R)
    PhilLib.Frame.S5
```

**Axiom dependencies**  propext

### [`PhilLib.PublicAnnouncement.kd45_unstable`](../PhilLib/Epistemology/PublicAnnouncement.lean#L64)

Initial consistency and introspection alone cannot ensure consistency after
all announcements. Revealing the false-labeled world eliminates the agent's only option.

```lean
PhilLib.PublicAnnouncement.kd45_unstable :
  PhilLib.Comparison.Separates PhilLib.Epistemology.KD45
    PhilLib.PublicAnnouncement.PreservesSeriality
```

**Axiom dependencies**  none

### [`PhilLib.PublicAnnouncement.reduction`](../PhilLib/Epistemology/PublicAnnouncement.lean#L73)

The public announcement reduction law for knowledge. The right-hand side
tests the postcondition only at alternatives where the announcement is executable.

```lean
PhilLib.PublicAnnouncement.reduction {W : Type} (R : PhilLib.Relation W)
  (P Q : PhilLib.PublicAnnouncement.Sentence W) :
  PhilLib.Comparison.Equivalent
    (PhilLib.PublicAnnouncement.after P (PhilLib.PublicAnnouncement.knows Q) R) fun w =>
    P R w → PhilLib.Box R (PhilLib.PublicAnnouncement.after P Q R) w
```

**Axiom dependencies**  none

### [`PhilLib.PublicAnnouncement.composition`](../PhilLib/Epistemology/PublicAnnouncement.lean#L82)

Two successive announcements reduce to one. The second precondition must
be evaluated in the relation produced by the first announcement.

```lean
PhilLib.PublicAnnouncement.composition {W : Type} (R : PhilLib.Relation W)
  (P Q F : PhilLib.PublicAnnouncement.Sentence W) :
  PhilLib.Comparison.Equivalent
    (PhilLib.PublicAnnouncement.after P (PhilLib.PublicAnnouncement.after Q F) R)
    (PhilLib.PublicAnnouncement.after
      (fun S w => P S w ∧ Q (PhilLib.PublicAnnouncement.restrict S (P S)) w) F R)
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.PublicAnnouncement.learn_fact`](../PhilLib/Epistemology/PublicAnnouncement.lean#L98)

Announcing a true fact makes the fact known.

```lean
PhilLib.PublicAnnouncement.learn_fact {W : Type} (R : PhilLib.Relation W)
  (p : PhilLib.Intension W) :
  PhilLib.Valid
    (PhilLib.PublicAnnouncement.after (PhilLib.PublicAnnouncement.fact p)
      (PhilLib.PublicAnnouncement.knows (PhilLib.PublicAnnouncement.fact p)) R)
```

**Axiom dependencies**  none

### [`PhilLib.PublicAnnouncement.announcement_revision`](../PhilLib/Epistemology/PublicAnnouncement.lean#L104)

When the current alternatives are the prior minima, a truthful announcement
on a reflexive frame gives exactly the states selected by ranked revision.

```lean
PhilLib.PublicAnnouncement.announcement_revision {W : Type} {R : PhilLib.Relation W}
  (hr : PhilLib.Frame.Reflexive R) (rank : W → W → Nat) (w : W)
  (prior : PhilLib.Comparison.Equivalent (R w) (PhilLib.BeliefRevision.prior rank w))
  (p : PhilLib.Intension W) (hp : p w) :
  PhilLib.Comparison.Equivalent (PhilLib.PublicAnnouncement.restrict R p w)
    (PhilLib.BeliefRevision.revise rank w p)
```

**Axiom dependencies**  none

### [`PhilLib.PublicAnnouncement.persistent_implies_successful`](../PhilLib/Epistemology/PublicAnnouncement.lean#L116)

Persistence under arbitrary truthful restrictions implies success under
the special restriction to the current truth set of the sentence itself.

```lean
PhilLib.PublicAnnouncement.persistent_implies_successful {W : Type} (R : PhilLib.Relation W) :
  PhilLib.Comparison.Implies (PhilLib.PublicAnnouncement.Persistent R)
    (PhilLib.PublicAnnouncement.Successful R)
```

**Axiom dependencies**  none

### [`PhilLib.PublicAnnouncement.successful_iff_learned`](../PhilLib/Epistemology/PublicAnnouncement.lean#L122)

On reflexive frames self-announcement preserves a sentence exactly when
its announcement makes its reevaluated content known.

```lean
PhilLib.PublicAnnouncement.successful_iff_learned {W : Type} {R : PhilLib.Relation W}
  (hr : PhilLib.Frame.Reflexive R) :
  PhilLib.Comparison.Equivalent (PhilLib.PublicAnnouncement.Successful R) fun P =>
    PhilLib.Valid (PhilLib.PublicAnnouncement.after P (PhilLib.PublicAnnouncement.knows P) R)
```

**Axiom dependencies**  none

### [`PhilLib.PublicAnnouncement.moore_self_refuting`](../PhilLib/Epistemology/PublicAnnouncement.lean#L132)

Announcing a Moore sentence makes its factual component known, destroying
the ignorance it asserted. This does not require reflexivity.

```lean
PhilLib.PublicAnnouncement.moore_self_refuting {W : Type} (R : PhilLib.Relation W)
  (p : PhilLib.Intension W) :
  PhilLib.Valid
    (PhilLib.PublicAnnouncement.after (PhilLib.PublicAnnouncement.moore p)
      (fun S v => ¬PhilLib.PublicAnnouncement.moore p S v) R)
```

**Axiom dependencies**  none

### [`PhilLib.PublicAnnouncement.moore_success_iff`](../PhilLib/Epistemology/PublicAnnouncement.lean#L137)

A Moore sentence is successful exactly when no world initially satisfies it.

```lean
PhilLib.PublicAnnouncement.moore_success_iff {W : Type} (R : PhilLib.Relation W) :
  PhilLib.Comparison.Equivalent
    (fun p => PhilLib.PublicAnnouncement.Successful R (PhilLib.PublicAnnouncement.moore p))
    fun p => PhilLib.Entails p (PhilLib.Box R p)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.PublicAnnouncement.universal_moore_iff_collapse`](../PhilLib/Epistemology/PublicAnnouncement.lean#L149)

Requiring every Moore sentence to be successful is equivalent to excluding
all edges between distinct worlds, with dead ends allowed.

```lean
PhilLib.PublicAnnouncement.universal_moore_iff_collapse {W : Type} :
  PhilLib.Comparison.Equivalent
    (fun R =>
      ∀ (p : PhilLib.Intension W),
        PhilLib.PublicAnnouncement.Successful R (PhilLib.PublicAnnouncement.moore p))
    fun R => ∀ (w v : W), R w v → v = w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.PublicAnnouncement.knowability_iff_moore_success`](../PhilLib/Epistemology/PublicAnnouncement.lean#L159)

On reflexive frames, static universal knowability and success for all Moore
announcements impose the same condition on epistemic alternatives.

```lean
PhilLib.PublicAnnouncement.knowability_iff_moore_success {W : Type} {M : PhilLib.Relation W}
  (hm : PhilLib.Frame.Reflexive M) :
  PhilLib.Comparison.Equivalent (fun R => PhilLib.Epistemology.Knowable M (PhilLib.Box R.val))
    fun R =>
    ∀ (p : PhilLib.Intension W),
      PhilLib.PublicAnnouncement.Successful R.val (PhilLib.PublicAnnouncement.moore p)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.PublicAnnouncement.TwoWorlds.initial_s5`](../PhilLib/Epistemology/PublicAnnouncement.lean#L176)

The observer cannot initially distinguish the two outcomes even on an S5 frame.

```lean
PhilLib.PublicAnnouncement.TwoWorlds.initial_s5 :
  PhilLib.Frame.S5 PhilLib.PublicAnnouncement.TwoWorlds.indistinguishable
```

**Axiom dependencies**  none

### [`PhilLib.PublicAnnouncement.TwoWorlds.moore_countermodel`](../PhilLib/Epistemology/PublicAnnouncement.lean#L180)

At heads the Moore announcement is executable and becomes false on execution.

```lean
PhilLib.PublicAnnouncement.TwoWorlds.moore_countermodel :
  PhilLib.PublicAnnouncement.moore PhilLib.PublicAnnouncement.TwoWorlds.heads
      PhilLib.PublicAnnouncement.TwoWorlds.indistinguishable true ∧
    ¬PhilLib.PublicAnnouncement.Successful
        PhilLib.PublicAnnouncement.TwoWorlds.indistinguishable
        (PhilLib.PublicAnnouncement.moore PhilLib.PublicAnnouncement.TwoWorlds.heads)
```

**Axiom dependencies**  none

### [`PhilLib.PublicAnnouncement.TwoWorlds.persistence_strict`](../PhilLib/Epistemology/PublicAnnouncement.lean#L188)

Announcing ignorance preserves it here, but announcing heads removes it.
Thus arbitrary persistence strictly implies self-announcement success.

```lean
PhilLib.PublicAnnouncement.TwoWorlds.persistence_strict :
  PhilLib.Comparison.Strict
    (PhilLib.PublicAnnouncement.Persistent
      PhilLib.PublicAnnouncement.TwoWorlds.indistinguishable)
    (PhilLib.PublicAnnouncement.Successful
      PhilLib.PublicAnnouncement.TwoWorlds.indistinguishable)
```

**Axiom dependencies**  none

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

## PhilLib.Ethics.Alternatives

[Module source](../PhilLib/Ethics/Alternatives.lean) · 4 theorems

### [`PhilLib.Agency.frankfurt`](../PhilLib/Ethics/Alternatives.lean#L34)

Varying the decision changes no final action even though the actual decision goes through.

```lean
PhilLib.Agency.frankfurt :
  PhilLib.Agency.Unblocked PhilLib.Agency.standby ∧
    ¬PhilLib.Agency.Alternative PhilLib.Agency.standby
```

**Axiom dependencies**  none

### [`PhilLib.Agency.independent`](../PhilLib/Ethics/Alternatives.lean#L41)

Having alternatives and acting without actual intervention vary independently.
A controller may intervene and still allow both outcomes under different decisions.

```lean
PhilLib.Agency.independent :
  PhilLib.Comparison.Independent PhilLib.Agency.Unblocked PhilLib.Agency.Alternative
```

**Axiom dependencies**  propext

### [`PhilLib.Agency.pap_conflict`](../PhilLib/Ethics/Alternatives.lean#L60)

PAP conflicts with treating the absence of actual intervention as sufficient.
Both witnesses used below hold the agent responsible in the open-choice case.
PAP alone also allows withholding responsibility in every case.

```lean
PhilLib.Agency.pap_conflict :
  PhilLib.Comparison.Conflict PhilLib.Agency.PAP PhilLib.Agency.ActualSuffices
```

**Axiom dependencies**  none

### [`PhilLib.Agency.joint_rule`](../PhilLib/Ethics/Alternatives.lean#L66)

Requiring both conditions allows positive responsibility judgments without violating PAP.

```lean
PhilLib.Agency.joint_rule :
  ∃ r,
    PhilLib.Agency.PAP r ∧
      PhilLib.Comparison.Implies r PhilLib.Agency.Unblocked ∧
        r PhilLib.Agency.openChoice ∧ ¬r PhilLib.Agency.standby
```

**Axiom dependencies**  propext

## PhilLib.Ethics.Dilemmas

[Module source](../PhilLib/Ethics/Dilemmas.lean) · 8 theorems

### [`PhilLib.Deontic.ability_iff`](../PhilLib/Ethics/Dilemmas.lean#L25)

The obligation-to-ability principle holds exactly when each world has a feasible ideal successor.

```lean
PhilLib.Deontic.ability_iff {W : Type} (feasible : PhilLib.Relation W) :
  PhilLib.Comparison.Equivalent (PhilLib.Deontic.OughtImpliesCan feasible)
    (PhilLib.Deontic.SharedSuccessor feasible)
```

**Axiom dependencies**  none

### [`PhilLib.Deontic.single_relation`](../PhilLib/Ethics/Dilemmas.lean#L35)

When ideality and feasibility coincide, ought-implies-can is exactly seriality.

```lean
PhilLib.Deontic.single_relation {W : Type} :
  PhilLib.Comparison.Equivalent (fun r => PhilLib.Deontic.OughtImpliesCan r r)
    PhilLib.Frame.Serial
```

**Axiom dependencies**  none

### [`PhilLib.Deontic.actual_only`](../PhilLib/Ethics/Dilemmas.lean#L40)

With only the present world feasible, the ability principle strengthens seriality to reflexivity.

```lean
PhilLib.Deontic.actual_only {W : Type} :
  PhilLib.Comparison.Equivalent (PhilLib.Deontic.OughtImpliesCan Eq) PhilLib.Frame.Reflexive
```

**Axiom dependencies**  propext

### [`PhilLib.Deontic.ability_strict`](../PhilLib/Ethics/Dilemmas.lean#L51)

On two worlds a serial ideal relation can fail the ability principle.

```lean
PhilLib.Deontic.ability_strict :
  PhilLib.Comparison.Strict (PhilLib.Deontic.OughtImpliesCan Eq) PhilLib.Frame.Serial
```

**Axiom dependencies**  propext

### [`PhilLib.Deontic.chisholm_impossible`](../PhilLib/Ethics/Dilemmas.lean#L61)

Different feasible and ideal relations still rule out the monadic Chisholm package.

```lean
PhilLib.Deontic.chisholm_impossible {W : Type} {feasible ideal : PhilLib.Relation W}
  (h : PhilLib.Deontic.OughtImpliesCan feasible ideal) (go tell : PhilLib.Intension W) (w : W) :
  ¬PhilLib.Deontic.Monadic ideal go tell w
```

**Axiom dependencies**  none

### [`PhilLib.Deontic.box_agglomerates`](../PhilLib/Ethics/Dilemmas.lean#L80)

Every standard box obligation at a fixed world agglomerates, even without seriality.

```lean
PhilLib.Deontic.box_agglomerates {W : Type} (r : PhilLib.Relation W) (w : W) :
  PhilLib.Deontic.Agglomerates fun p => PhilLib.Box r p w
```

**Axiom dependencies**  none

### [`PhilLib.Deontic.box_dilemma_iff`](../PhilLib/Ethics/Dilemmas.lean#L86)

A normal box can generate a dilemma only by vacuity. Two distinct worlds
are also needed for the obligations to be individually realizable.

```lean
PhilLib.Deontic.box_dilemma_iff {W : Type} (w : W) :
  PhilLib.Comparison.Equivalent (fun r => PhilLib.Deontic.Dilemma fun p => PhilLib.Box r p w)
    fun r => (¬∃ v, r w v) ∧ ∃ a b, a ≠ b
```

**Axiom dependencies**  none

### [`PhilLib.Deontic.dilemma_trilemma`](../PhilLib/Ethics/Dilemmas.lean#L106)

The three positions are pairwise compatible but jointly inconsistent.
The code accepting every proposition witnesses the cost of giving up ability.

```lean
PhilLib.Deontic.dilemma_trilemma :
  PhilLib.Comparison.Trilemma PhilLib.Deontic.Can PhilLib.Deontic.Agglomerates
    PhilLib.Deontic.Dilemma
```

**Axiom dependencies**  none

## PhilLib.Ethics.Distribution

[Module source](../PhilLib/Ethics/Distribution.lean) · 13 theorems

### [`PhilLib.Distribution.pareto_total`](../PhilLib/Ethics/Distribution.lean#L37)

Every Pareto improvement raises total welfare. A higher total can leave
one person worse off.

```lean
PhilLib.Distribution.pareto_total :
  PhilLib.Comparison.Strict (PhilLib.Distribution.prefers PhilLib.Distribution.Pareto)
    (PhilLib.Distribution.prefers PhilLib.Distribution.Total)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Distribution.pareto_leximin`](../PhilLib/Ethics/Distribution.lean#L46)

A Pareto improvement increases the minimum or, with the minimum fixed, the
maximum. The converse fails because leximin permits a cost to the better-off.

```lean
PhilLib.Distribution.pareto_leximin :
  PhilLib.Comparison.Strict (PhilLib.Distribution.prefers PhilLib.Distribution.Pareto)
    (PhilLib.Distribution.prefers PhilLib.Distribution.Leximin)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Distribution.maximin_leximin`](../PhilLib/Ethics/Distribution.lean#L54)

Leximin preserves all strict maximin comparisons and breaks some ties.

```lean
PhilLib.Distribution.maximin_leximin :
  PhilLib.Comparison.Strict (PhilLib.Distribution.prefers PhilLib.Distribution.Maximin)
    (PhilLib.Distribution.prefers PhilLib.Distribution.Leximin)
```

**Axiom dependencies**  none

### [`PhilLib.Distribution.pareto_maximin_independent`](../PhilLib/Ethics/Distribution.lean#L60)

An increase for the worst-off need not help both people. Conversely, raising
only the better-off person's welfare makes a Pareto improvement without raising the minimum.

```lean
PhilLib.Distribution.pareto_maximin_independent :
  PhilLib.Comparison.Independent (PhilLib.Distribution.prefers PhilLib.Distribution.Pareto)
    (PhilLib.Distribution.prefers PhilLib.Distribution.Maximin)
```

**Axiom dependencies**  none

### [`PhilLib.Distribution.fixed_sum`](../PhilLib/Ethics/Distribution.lean#L66)

With fixed total welfare, the minimum fixes the maximum, so the two rules agree.

```lean
PhilLib.Distribution.fixed_sum :
  PhilLib.Comparison.Equivalent
    (fun p => PhilLib.Distribution.prefers PhilLib.Distribution.Maximin p.val) fun p =>
    PhilLib.Distribution.prefers PhilLib.Distribution.Leximin p.val
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Distribution.leximin_total_reversal`](../PhilLib/Ethics/Distribution.lean#L77)

Leximin and total welfare give opposite strict verdicts on equality at four
versus an allocation with levels one and ten.

```lean
PhilLib.Distribution.leximin_total_reversal :
  PhilLib.Comparison.Reversal PhilLib.Distribution.Leximin PhilLib.Distribution.Total
```

**Axiom dependencies**  none

### [`PhilLib.Distribution.leximin_transfer`](../PhilLib/Ethics/Distribution.lean#L90)

Leximin respects progressive transfers for two people.

```lean
PhilLib.Distribution.leximin_transfer :
  PhilLib.Distribution.PigouDalton PhilLib.Distribution.Leximin
```

**Axiom dependencies**  none

### [`PhilLib.Distribution.total_indifference`](../PhilLib/Ethics/Distribution.lean#L94)

Total utilitarianism is indifferent about the distribution of a fixed sum.

```lean
PhilLib.Distribution.total_indifference :
  PhilLib.Distribution.SumIndifference PhilLib.Distribution.Total
```

**Axiom dependencies**  none

### [`PhilLib.Distribution.transfer_conflict`](../PhilLib/Ethics/Distribution.lean#L99)

The rules have incompatible requirements even if the only transfer considered
is from (0,2) to (1,1). Each principle has a concrete model.

```lean
PhilLib.Distribution.transfer_conflict :
  PhilLib.Comparison.Conflict PhilLib.Distribution.PigouDalton
    PhilLib.Distribution.SumIndifference
```

**Axiom dependencies**  none

### [`PhilLib.Distribution.diminishing_iff_transfers`](../PhilLib/Ethics/Distribution.lean#L123)

For increasing scores, strictly decreasing increments characterize the
additive rules that favor every rank-preserving one-unit transfer.

```lean
PhilLib.Distribution.diminishing_iff_transfers (n : Nat) :
  PhilLib.Comparison.Equivalent (fun f => PhilLib.Distribution.Diminishing n f.val) fun f =>
    PhilLib.Distribution.UnitTransfers n (PhilLib.Distribution.Additive f.val)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Distribution.priority_transfers`](../PhilLib/Ethics/Distribution.lean#L145)

A concrete increasing transformation satisfies every transfer test on this scale.

```lean
PhilLib.Distribution.priority_transfers :
  PhilLib.Distribution.UnitTransfers 5
    (PhilLib.Distribution.Additive PhilLib.Distribution.priority.val)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Distribution.priority_total_reversal`](../PhilLib/Ethics/Distribution.lean#L154)

On the bounded domain, priority favors (2,2) over (0,5), reversing the total.

```lean
PhilLib.Distribution.priority_total_reversal :
  PhilLib.Comparison.Reversal
    (fun x y => PhilLib.Distribution.Additive PhilLib.Distribution.priority.val x.val y.val)
    fun x y => PhilLib.Distribution.Total x.val y.val
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Distribution.priority_leximin_reversal`](../PhilLib/Ethics/Distribution.lean#L161)

Priority favors (1,5) over (2,2), reversing leximin on the same scale.

```lean
PhilLib.Distribution.priority_leximin_reversal :
  PhilLib.Comparison.Reversal
    (fun x y => PhilLib.Distribution.Additive PhilLib.Distribution.priority.val x.val y.val)
    fun x y => PhilLib.Distribution.Leximin x.val y.val
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Ethics.LiberalParadox

[Module source](../PhilLib/Ethics/LiberalParadox.lean) · 3 theorems

### [`PhilLib.SocialChoice.Sen.same_constraints`](../PhilLib/Ethics/LiberalParadox.lean#L35)

For this profile, the requirements on an arbitrary social relation coincide
with preserving all victories in the *three*-voter Condorcet cycle.

```lean
PhilLib.SocialChoice.Sen.same_constraints :
  PhilLib.Comparison.Equivalent
    (fun r =>
      PhilLib.SocialChoice.Sen.Unanimous
          (PhilLib.SocialChoice.byRank PhilLib.SocialChoice.Condorcet.rank₁)
          (PhilLib.SocialChoice.byRank PhilLib.SocialChoice.Condorcet.rank₃) r ∧
        PhilLib.SocialChoice.Sen.Decisive
            (PhilLib.SocialChoice.byRank PhilLib.SocialChoice.Condorcet.rank₁)
            PhilLib.SocialChoice.Condorcet.Candidate.b
            PhilLib.SocialChoice.Condorcet.Candidate.c r ∧
          PhilLib.SocialChoice.Sen.Decisive
            (PhilLib.SocialChoice.byRank PhilLib.SocialChoice.Condorcet.rank₃)
            PhilLib.SocialChoice.Condorcet.Candidate.a
            PhilLib.SocialChoice.Condorcet.Candidate.c r)
    fun r =>
    ∀ (x y : PhilLib.SocialChoice.Condorcet.Candidate),
      PhilLib.SocialChoice.Condorcet.social x y → r x y
```

**Axiom dependencies**  propext

### [`PhilLib.SocialChoice.Sen.liberal_paradox`](../PhilLib/Ethics/LiberalParadox.lean#L55)

Every pair of commitments admits a strict social order. Their conjunction
requires a cycle and therefore has no strict social order as a model.

```lean
PhilLib.SocialChoice.Sen.liberal_paradox :
  PhilLib.Comparison.Trilemma PhilLib.SocialChoice.Sen.Pareto PhilLib.SocialChoice.Sen.LewdRight
    PhilLib.SocialChoice.Sen.PrudeRight
```

**Axiom dependencies**  propext

### [`PhilLib.SocialChoice.Sen.rights_conflict`](../PhilLib/Ethics/LiberalParadox.lean#L67)

Respecting both personal rights is feasible, as is unanimity, yet the two
demands conflict on the domain of strict rankings of these alternatives.

```lean
PhilLib.SocialChoice.Sen.rights_conflict :
  PhilLib.Comparison.Conflict
    (fun r => PhilLib.SocialChoice.Sen.LewdRight r ∧ PhilLib.SocialChoice.Sen.PrudeRight r)
    PhilLib.SocialChoice.Sen.Pareto
```

**Axiom dependencies**  propext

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

## PhilLib.Ethics.Population

[Module source](../PhilLib/Ethics/Population.lean) · 16 theorems

### [`PhilLib.Population.fixed_average`](../PhilLib/Ethics/Population.lean#L35)

With equal population sizes, comparing means and comparing sums agree.

```lean
PhilLib.Population.fixed_average :
  PhilLib.Comparison.Equivalent (fun p => PhilLib.Population.Average p.val.fst p.val.snd)
    fun p => PhilLib.Population.Total p.val.fst p.val.snd
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.fixed_critical`](../PhilLib/Ethics/Population.lean#L43)

For fixed size, the choice of a common critical level has no effect on rankings.

```lean
PhilLib.Population.fixed_critical (c : Nat) :
  PhilLib.Comparison.Equivalent (fun p => PhilLib.Population.Critical c p.val.fst p.val.snd)
    fun p => PhilLib.Population.Total p.val.fst p.val.snd
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.zero_critical`](../PhilLib/Ethics/Population.lean#L51)

A zero critical level recovers total utilitarianism even when population sizes differ.

```lean
PhilLib.Population.zero_critical :
  PhilLib.Comparison.Equivalent (fun p => PhilLib.Population.Critical 0 p.fst p.snd) fun p =>
    PhilLib.Population.Total p.fst p.snd
```

**Axiom dependencies**  propext

### [`PhilLib.Population.total_addition`](../PhilLib/Ethics/Population.lean#L61)

Total welfare rises exactly for additions above zero.

```lean
PhilLib.Population.total_addition (p : PhilLib.Population.Population) (w : Nat) :
  PhilLib.Population.Total (PhilLib.Population.extend p w) p ↔ 0 < w
```

**Axiom dependencies**  propext

### [`PhilLib.Population.average_addition`](../PhilLib/Ethics/Population.lean#L65)

An addition raises average welfare exactly when it exceeds the prior mean.

```lean
PhilLib.Population.average_addition (p : PhilLib.Population.Population) (w : Nat) :
  PhilLib.Population.Average (PhilLib.Population.extend p w) p ↔ p.welfare < w * p.size
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.average_decline`](../PhilLib/Ethics/Population.lean#L71)

Adding a life below the prior mean strictly lowers the average.

```lean
PhilLib.Population.average_decline (p : PhilLib.Population.Population) (w : Nat) :
  PhilLib.Population.Average p (PhilLib.Population.extend p w) ↔ w * p.size < p.welfare
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.critical_addition`](../PhilLib/Ethics/Population.lean#L77)

Under the critical-level rule the threshold is constant across populations.

```lean
PhilLib.Population.critical_addition (p : PhilLib.Population.Population) (w c : Nat) :
  PhilLib.Population.Critical c (PhilLib.Population.extend p w) p ↔ c < w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.critical_decline`](../PhilLib/Ethics/Population.lean#L83)

A positive life can lower critical-level value if its welfare falls below the threshold.

```lean
PhilLib.Population.critical_decline (p : PhilLib.Population.Population) (w c : Nat) :
  PhilLib.Population.Critical c p (PhilLib.Population.extend p w) ↔ w < c
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.larger_critical_total`](../PhilLib/Ethics/Population.lean#L90)

A positive critical level strictly strengthens the total-welfare test
when the proposed population is larger. An addition at the threshold separates them.

```lean
PhilLib.Population.larger_critical_total (c : Nat) (hc : 0 < c) :
  PhilLib.Comparison.Strict (fun p => PhilLib.Population.Critical c p.val.fst p.val.snd)
    fun p => PhilLib.Population.Total p.val.fst p.val.snd
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.mere_addition_reversal`](../PhilLib/Ethics/Population.lean#L105)

Mere addition at a positive welfare level below the existing mean
gives opposite strict verdicts under total and average utilitarianism.

```lean
PhilLib.Population.mere_addition_reversal :
  PhilLib.Comparison.Reversal PhilLib.Population.Total PhilLib.Population.Average
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.critical_total_reversal`](../PhilLib/Ethics/Population.lean#L112)

If at least one positive level lies below the critical level, adding such a
life reverses the comparison between total and critical-level value.

```lean
PhilLib.Population.critical_total_reversal {c : Nat} (hc : 1 < c) :
  PhilLib.Comparison.Reversal PhilLib.Population.Total (PhilLib.Population.Critical c)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.critical_average_reversal`](../PhilLib/Ethics/Population.lean#L117)

An addition above the critical level can still fall below an existing mean.

```lean
PhilLib.Population.critical_average_reversal (c : Nat) :
  PhilLib.Comparison.Reversal (PhilLib.Population.Critical c) PhilLib.Population.Average
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.average_uniform`](../PhilLib/Ethics/Population.lean#L126)

On uniform populations, average welfare ignores the number of lives.

```lean
PhilLib.Population.average_uniform (n m w v : Nat) (hn : 0 < n) (hm : 0 < m) :
  PhilLib.Population.Average (PhilLib.Population.uniform n w hn)
      (PhilLib.Population.uniform m v hm) ↔
    v < w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.uniform_reversal`](../PhilLib/Ethics/Population.lean#L134)

A discrete uniform version of the Repugnant Conclusion. However large the initial
population, enough lives at the lowest positive level win by total and lose by average.

```lean
PhilLib.Population.uniform_reversal (n high : Nat) (hn : 0 < n) (hh : 1 < high) :
  ∃ m hm,
    PhilLib.Population.Total (PhilLib.Population.uniform m 1 ⋯)
        (PhilLib.Population.uniform n high hn) ∧
      PhilLib.Population.Average (PhilLib.Population.uniform n high hn)
        (PhilLib.Population.uniform m 1 ⋯)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.two_average`](../PhilLib/Ethics/Population.lean#L146)

A two-person average and the distribution module's total ranking coincide.

```lean
PhilLib.Population.two_average :
  PhilLib.Comparison.Equivalent
    (fun p =>
      PhilLib.Population.Average (PhilLib.Population.ofTwo p.fst)
        (PhilLib.Population.ofTwo p.snd))
    (PhilLib.Distribution.prefers PhilLib.Distribution.Total)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Population.critical_leximin_reversal`](../PhilLib/Ethics/Population.lean#L152)

At any constant critical level, the same two-person conflict with leximin persists.

```lean
PhilLib.Population.critical_leximin_reversal (c : Nat) :
  PhilLib.Comparison.Reversal PhilLib.Distribution.Leximin fun x y =>
    PhilLib.Population.Critical c (PhilLib.Population.ofTwo x) (PhilLib.Population.ofTwo y)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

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

## PhilLib.Language.Descriptions

[Module source](../PhilLib/Language/Descriptions.lean) · 7 theorems

### [`PhilLib.Language.defined_iff`](../PhilLib/Language/Descriptions.lean#L31)

The partial reading has a truth value exactly when the description has a unique bearer.

```lean
PhilLib.Language.defined_iff {D : Type} (G : D → Prop) :
  PhilLib.Comparison.Equivalent (fun F => (PhilLib.Language.presupposing F G).Defined)
    PhilLib.Language.Unique
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Language.negation_agreement`](../PhilLib/Language/Descriptions.lean#L42)

Wide Russellian negation and presupposition-preserving falsity agree exactly where defined.

```lean
PhilLib.Language.negation_agreement {D : Type} (G : D → Prop) :
  PhilLib.Comparison.Equivalent
    (fun F => ¬PhilLib.Language.The F G ↔ (PhilLib.Language.presupposing F G).negative)
    PhilLib.Language.Unique
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Language.gap`](../PhilLib/Language/Descriptions.lean#L53)

With no unique bearer, wide negation is true and the partial proposition has a gap.

```lean
PhilLib.Language.gap {D : Type} {F : D → Prop} (G : D → Prop)
  (fail : ¬PhilLib.Language.Unique F) :
  ¬PhilLib.Language.The F G ∧ ¬(PhilLib.Language.presupposing F G).Defined
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Language.Description.dicto_iff`](../PhilLib/Language/Descriptions.lean#L75)

Evaluating a uniquely satisfied description inside the modal operator.

```lean
PhilLib.Language.Description.dicto_iff {D W : Type} (a : PhilLib.Language.Description W D)
  (G : W → D → Prop) : a.Dicto G ↔ ∀ (w : W), G w (a.bearer w)
```

**Axiom dependencies**  none

### [`PhilLib.Language.Description.re_iff`](../PhilLib/Language/Descriptions.lean#L80)

Evaluating the description before varying the world of predication.

```lean
PhilLib.Language.Description.re_iff {D W : Type} (a : PhilLib.Language.Description W D) (w : W)
  (G : W → D → Prop) : a.Re w G ↔ ∀ (v : W), G v (a.bearer w)
```

**Axiom dependencies**  none

### [`PhilLib.Language.Description.scope_iff_rigid`](../PhilLib/Language/Descriptions.lean#L84)

Agreement of both scopes for every predicate at every world characterizes rigidity.

```lean
PhilLib.Language.Description.scope_iff_rigid {D W : Type} :
  PhilLib.Comparison.Equivalent
    (fun a => ∀ (w : W), PhilLib.Comparison.Equivalent a.Dicto (a.Re w)) fun a =>
    PhilLib.Language.Rigid a.bearer
```

**Axiom dependencies**  propext

### [`PhilLib.Language.Description.scope_independent`](../PhilLib/Language/Descriptions.lean#L101)

With a varying bearer, all four combinations of de dicto and de re predication occur.

```lean
PhilLib.Language.Description.scope_independent :
  PhilLib.Comparison.Independent PhilLib.Language.Description.varies.Dicto
    (PhilLib.Language.Description.varies.Re true)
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

## PhilLib.Language.Support

[Module source](../PhilLib/Language/Support.lean) · 8 theorems

### [`PhilLib.SemanticSupport.gap_iff`](../PhilLib/Language/Support.lean#L26)

The gap test is exactly the failure of exhaustiveness.

```lean
PhilLib.SemanticSupport.gap_iff :
  PhilLib.Comparison.Equivalent PhilLib.Truth.Gap fun v => ¬PhilLib.ManyValued.NoGap v
```

**Axiom dependencies**  none

### [`PhilLib.SemanticSupport.presupposition_gap`](../PhilLib/Language/Support.lean#L30)

A failed uniqueness presupposition produces exactly the gap value.

```lean
PhilLib.SemanticSupport.presupposition_gap {D : Type} (G : D → Prop) :
  PhilLib.Comparison.Equivalent
    (fun F =>
      PhilLib.Truth.Gap (PhilLib.SemanticSupport.encode (PhilLib.Language.presupposing F G)))
    fun F => ¬PhilLib.Language.Unique F
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.SemanticSupport.consistent_fixed`](../PhilLib/Language/Support.lean#L35)

In a consistent support semantics, being fixed by negation amounts to a gap.

```lean
PhilLib.SemanticSupport.consistent_fixed {X : Type} (s : X → PhilLib.ManyValued.Value)
  (h : ∀ (x : X), PhilLib.ManyValued.Allows PhilLib.ManyValued.Logic.k3 (s x)) :
  PhilLib.Comparison.Equivalent (fun x => PhilLib.Truth.Liar (s x)) fun x =>
    PhilLib.Truth.Gap (s x)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.SemanticSupport.description_fixed`](../PhilLib/Language/Support.lean#L41)

Under the partial interpretation, failure of unique existence characterizes
support values fixed by negation.

```lean
PhilLib.SemanticSupport.description_fixed {D : Type} (G : D → Prop) :
  PhilLib.Comparison.Equivalent
    (fun F =>
      PhilLib.Truth.Liar (PhilLib.SemanticSupport.encode (PhilLib.Language.presupposing F G)))
    fun F => ¬PhilLib.Language.Unique F
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.SemanticSupport.borderline_fixed`](../PhilLib/Language/Support.lean#L48)

With a nonempty space of precisifications, borderline cases give exactly
the negation-fixed supports. On the empty space even a glut would pass the test.

```lean
PhilLib.SemanticSupport.borderline_fixed {W : Type} [Nonempty W] :
  PhilLib.Comparison.Equivalent PhilLib.Vagueness.Borderline fun p =>
    PhilLib.Truth.Liar (PhilLib.Vagueness.support p)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.SemanticSupport.negated_support`](../PhilLib/Language/Support.lean#L56)

A proposition and its negation have equal support exactly in the fixed-point case.

```lean
PhilLib.SemanticSupport.negated_support {W : Type} :
  PhilLib.Comparison.Equivalent
    (fun p => (PhilLib.Vagueness.support fun w => ¬p w) = PhilLib.Vagueness.support p) fun p =>
    PhilLib.Truth.Liar (PhilLib.Vagueness.support p)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.SemanticSupport.loses_disjunction`](../PhilLib/Language/Support.lean#L67)

Replacing a borderline second disjunct with its negation leaves the support
inputs unchanged but can turn a non-supertrue disjunction into a supertrue one.

```lean
PhilLib.SemanticSupport.loses_disjunction {W : Type} {p : PhilLib.Intension W}
  (h : PhilLib.Vagueness.Borderline p) :
  ¬PhilLib.Determines PhilLib.SemanticSupport.parts PhilLib.Vagueness.SuperOr
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.SemanticSupport.truth_functional_iff`](../PhilLib/Language/Support.lean#L79)

A support-based truth function for supertruth of arbitrary disjunctions
exists exactly when there is at most one precisification.

```lean
PhilLib.SemanticSupport.truth_functional_iff {W : Type} :
  PhilLib.Determines PhilLib.SemanticSupport.parts PhilLib.Vagueness.SuperOr ↔ Subsingleton W
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Language.Truth

[Module source](../PhilLib/Language/Truth.lean) · 7 theorems

### [`PhilLib.Truth.fixed_iff`](../PhilLib/Language/Truth.lean#L20)

Negation fixes a value precisely when the two support conditions agree.

```lean
PhilLib.Truth.fixed_iff :
  PhilLib.Comparison.Equivalent PhilLib.Truth.Liar fun v => v.pos ↔ v.neg
```

**Axiom dependencies**  propext

### [`PhilLib.Truth.solutions`](../PhilLib/Language/Truth.lean#L34)

Exactly gaps and gluts solve the transparency equation.

```lean
PhilLib.Truth.solutions :
  PhilLib.Comparison.Equivalent PhilLib.Truth.Liar fun v =>
    PhilLib.Truth.Gap v ∨ PhilLib.Truth.Glut v
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Truth.liar_trilemma`](../PhilLib/Language/Truth.lean#L47)

Fixed-point transparency, exhaustiveness, and consistency are pairwise compatible only.

```lean
PhilLib.Truth.liar_trilemma :
  PhilLib.Comparison.Trilemma PhilLib.Truth.Liar PhilLib.ManyValued.NoGap
    PhilLib.ManyValued.NoGlut
```

**Axiom dependencies**  propext

### [`PhilLib.Truth.k3_iff`](../PhilLib/Language/Truth.lean#L58)

Among K3 values exactly the gap solves the liar equation.

```lean
PhilLib.Truth.k3_iff :
  PhilLib.Comparison.Equivalent
    (fun v => PhilLib.Truth.Liar v ∧ PhilLib.ManyValued.Allows PhilLib.ManyValued.Logic.k3 v)
    PhilLib.Truth.Gap
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Truth.lp_iff`](../PhilLib/Language/Truth.lean#L66)

Among LP values exactly the glut solves the liar equation.

```lean
PhilLib.Truth.lp_iff :
  PhilLib.Comparison.Equivalent
    (fun v => PhilLib.Truth.Liar v ∧ PhilLib.ManyValued.Allows PhilLib.ManyValued.Logic.lp v)
    PhilLib.Truth.Glut
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Truth.classical_conflict`](../PhilLib/Language/Truth.lean#L74)

Bivalence is individually satisfiable but incompatible with the liar equation.

```lean
PhilLib.Truth.classical_conflict :
  PhilLib.Comparison.Conflict PhilLib.Truth.Liar
    (PhilLib.ManyValued.Allows PhilLib.ManyValued.Logic.classical)
```

**Axiom dependencies**  propext

### [`PhilLib.Truth.solvable_iff`](../PhilLib/Language/Truth.lean#L80)

Across the four logics a solution exists precisely when explosion or excluded middle fails.

```lean
PhilLib.Truth.solvable_iff :
  PhilLib.Comparison.Equivalent
    (fun L => ∃ v, PhilLib.ManyValued.Allows L v ∧ PhilLib.Truth.Liar v) fun L =>
    ¬PhilLib.ManyValued.Explosive L ∨ ¬PhilLib.ManyValued.ExcludedMiddle L
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Language.Vagueness

[Module source](../PhilLib/Language/Vagueness.lean) · 8 theorems

### [`PhilLib.Vagueness.consistent`](../PhilLib/Language/Vagueness.lean#L24)

Supervaluation forbids gluts provided at least one precisification exists.

```lean
PhilLib.Vagueness.consistent {W : Type} [Nonempty W] (p : PhilLib.Intension W) :
  PhilLib.ManyValued.Allows PhilLib.ManyValued.Logic.k3 (PhilLib.Vagueness.support p)
```

**Axiom dependencies**  none

### [`PhilLib.Vagueness.borderline_iff`](../PhilLib/Language/Vagueness.lean#L29)

A gap at the level of a sentence amounts to disagreement between precisifications.

```lean
PhilLib.Vagueness.borderline_iff {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Vagueness.Borderline fun p =>
    ¬PhilLib.ManyValued.NoGap (PhilLib.Vagueness.support p)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Vagueness.kleene_implies_super`](../PhilLib/Language/Vagueness.lean#L44)

A designated disjunct suffices for supertruth of a disjunction.

```lean
PhilLib.Vagueness.kleene_implies_super {W : Type} :
  PhilLib.Comparison.Implies PhilLib.Vagueness.KleeneOr PhilLib.Vagueness.SuperOr
```

**Axiom dependencies**  none

### [`PhilLib.Vagueness.super_em`](../PhilLib/Language/Vagueness.lean#L48)

Excluded middle is supertrue even for a borderline sentence.

```lean
PhilLib.Vagueness.super_em {W : Type} (p : PhilLib.Intension W) :
  PhilLib.Vagueness.SuperOr (p, fun w => ¬p w)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Vagueness.disagreement_iff`](../PhilLib/Language/Vagueness.lean#L52)

The two disjunction tests disagree on excluded middle exactly in borderline cases.

```lean
PhilLib.Vagueness.disagreement_iff {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Vagueness.Borderline fun p =>
    PhilLib.Vagueness.SuperOr (p, fun w => ¬p w) ∧
      ¬PhilLib.Vagueness.KleeneOr (p, fun w => ¬p w)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Vagueness.disjunction_strict`](../PhilLib/Language/Vagueness.lean#L59)

Combining support compositionally is strictly stronger than supertruth for disjunctions.

```lean
PhilLib.Vagueness.disjunction_strict :
  PhilLib.Comparison.Strict PhilLib.Vagueness.KleeneOr PhilLib.Vagueness.SuperOr
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Vagueness.boundary`](../PhilLib/Language/Vagueness.lean#L67)

A positive start and a negative endpoint force a failed tolerance step
somewhere along a finite sequence, without assuming monotonicity.

```lean
PhilLib.Vagueness.boundary (p : Nat → Prop) (n : Nat) (first : p 0) (last : ¬p n) :
  ∃ i, i < n ∧ p i ∧ ¬p (i + 1)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Vagueness.no_uniform_boundary`](../PhilLib/Language/Vagueness.lean#L78)

Each precisification has a sharp boundary, but no particular boundary need be supertrue.

```lean
PhilLib.Vagueness.no_uniform_boundary :
  ∃ p,
    (∀ (w : Bool), p w 0 ∧ ¬p w 2) ∧
      (∀ (w : Bool), ∃ i, i < 2 ∧ p w i ∧ ¬p w (i + 1)) ∧
        ¬∃ i, ∀ (w : Bool), p w i ∧ ¬p w (i + 1)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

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

## PhilLib.Logic.Comparison

[Module source](../PhilLib/Logic/Comparison.lean) · 15 theorems

### [`PhilLib.Comparison.Equivalent.eq`](../PhilLib/Logic/Comparison.lean#L63)

Extensionally equivalent positions may be substituted in any comparison.

```lean
PhilLib.Comparison.Equivalent.eq.{u} {M : Type u} {P Q : M → Prop}
  (h : PhilLib.Comparison.Equivalent P Q) : P = Q
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Comparison.Equivalent.symm`](../PhilLib/Logic/Comparison.lean#L67)

Agreement can be read in the reverse direction.

```lean
PhilLib.Comparison.Equivalent.symm.{u} {M : Type u} {P Q : M → Prop}
  (h : PhilLib.Comparison.Equivalent P Q) : PhilLib.Comparison.Equivalent Q P
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.Equivalent.trans`](../PhilLib/Logic/Comparison.lean#L71)

Chain two characterizations on a common model class.

```lean
PhilLib.Comparison.Equivalent.trans.{u} {M : Type u} {P Q R : M → Prop}
  (h : PhilLib.Comparison.Equivalent P Q) (k : PhilLib.Comparison.Equivalent Q R) :
  PhilLib.Comparison.Equivalent P R
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.Implies.pullback`](../PhilLib/Logic/Comparison.lean#L76)

A change of model representation preserves validity in the forward direction,
even when some original models have no representative.

```lean
PhilLib.Comparison.Implies.pullback.{u, v} {M : Type u} {P Q : M → Prop} {N : Type v}
  (h : PhilLib.Comparison.Implies P Q) (f : N → M) : PhilLib.Comparison.Implies (P ∘ f) (Q ∘ f)
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.Equivalent.pullback`](../PhilLib/Logic/Comparison.lean#L81)

Both directions of an equivalence survive restriction to a subclass of models.

```lean
PhilLib.Comparison.Equivalent.pullback.{u, v} {M : Type u} {P Q : M → Prop} {N : Type v}
  (h : PhilLib.Comparison.Equivalent P Q) (f : N → M) :
  PhilLib.Comparison.Equivalent (P ∘ f) (Q ∘ f)
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.Separates.pullback`](../PhilLib/Logic/Comparison.lean#L86)

A countermodel can be transported if every old model has a representative.

```lean
PhilLib.Comparison.Separates.pullback.{u, v} {M : Type u} {P Q : M → Prop} {N : Type v}
  (h : PhilLib.Comparison.Separates P Q) {f : N → M} (onto : ∀ (m : M), ∃ n, f n = m) :
  PhilLib.Comparison.Separates (P ∘ f) (Q ∘ f)
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.Strict.pullback`](../PhilLib/Logic/Comparison.lean#L93)

A surjective change of representation preserves both witnesses of strictness.

```lean
PhilLib.Comparison.Strict.pullback.{u, v} {M : Type u} {P Q : M → Prop} {N : Type v}
  (h : PhilLib.Comparison.Strict P Q) {f : N → M} (onto : ∀ (m : M), ∃ n, f n = m) :
  PhilLib.Comparison.Strict (P ∘ f) (Q ∘ f)
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.not_implies_iff`](../PhilLib/Logic/Comparison.lean#L100)

A semantic implication fails exactly when it has a countermodel.

```lean
PhilLib.Comparison.not_implies_iff.{u} {M : Type u} {P Q : M → Prop} :
  ¬PhilLib.Comparison.Implies P Q ↔ PhilLib.Comparison.Separates P Q
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Comparison.equivalent_iff`](../PhilLib/Logic/Comparison.lean#L105)

Equivalence amounts to implication in both directions.

```lean
PhilLib.Comparison.equivalent_iff.{u} {M : Type u} {P Q : M → Prop} :
  PhilLib.Comparison.Equivalent P Q ↔
    PhilLib.Comparison.Implies P Q ∧ PhilLib.Comparison.Implies Q P
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.Implies.trans`](../PhilLib/Logic/Comparison.lean#L110)

Entailments compose without choices of witnesses.

```lean
PhilLib.Comparison.Implies.trans.{u} {M : Type u} {P Q R : M → Prop}
  (h : PhilLib.Comparison.Implies P Q) (k : PhilLib.Comparison.Implies Q R) :
  PhilLib.Comparison.Implies P R
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.Strict.trans`](../PhilLib/Logic/Comparison.lean#L114)

The intermediate countermodel also separates the endpoints.

```lean
PhilLib.Comparison.Strict.trans.{u} {M : Type u} {P Q R : M → Prop}
  (h : PhilLib.Comparison.Strict P Q) (k : PhilLib.Comparison.Strict Q R) :
  PhilLib.Comparison.Strict P R
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.Strict.compatible`](../PhilLib/Logic/Comparison.lean#L119)

The stronger theory supplies a joint model.

```lean
PhilLib.Comparison.Strict.compatible.{u} {M : Type u} {P Q : M → Prop}
  (h : PhilLib.Comparison.Strict P Q) : PhilLib.Comparison.Compatible P Q
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.Conflict.strengthen`](../PhilLib/Logic/Comparison.lean#L124)

Strengthening one side preserves incompatibility if the stronger side is realizable.

```lean
PhilLib.Comparison.Conflict.strengthen.{u} {M : Type u} {P Q R : M → Prop}
  (h : PhilLib.Comparison.Conflict Q R) (k : PhilLib.Comparison.Implies P Q) (hp : ∃ m, P m) :
  PhilLib.Comparison.Conflict P R
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.Conflict.incomparable`](../PhilLib/Logic/Comparison.lean#L131)

Separate satisfiability turns incompatibility into two countermodels.

```lean
PhilLib.Comparison.Conflict.incomparable.{u} {M : Type u} {P Q : M → Prop}
  (h : PhilLib.Comparison.Conflict P Q) : PhilLib.Comparison.Incomparable P Q
```

**Axiom dependencies**  none

### [`PhilLib.Comparison.Trilemma.combine`](../PhilLib/Logic/Comparison.lean#L138)

A minimal three-way conflict becomes a binary conflict after combining two positions.

```lean
PhilLib.Comparison.Trilemma.combine.{u} {M : Type u} {P Q R : M → Prop}
  (h : PhilLib.Comparison.Trilemma P Q R) : PhilLib.Comparison.Conflict (fun m => P m ∧ Q m) R
```

**Axiom dependencies**  none

## PhilLib.Logic.Conditionals

[Module source](../PhilLib/Logic/Conditionals.lean) · 8 theorems

### [`PhilLib.Counterfactual.universal_implies_ranked`](../PhilLib/Logic/Conditionals.lean#L33)

Universal entailment implies the ranked conditional with no assumptions on the ranking.

```lean
PhilLib.Counterfactual.universal_implies_ranked {W : Type} (r : W → W → Nat) :
  PhilLib.Comparison.Implies PhilLib.Counterfactual.Universal (PhilLib.Counterfactual.Ranked r)
```

**Axiom dependencies**  none

### [`PhilLib.Counterfactual.modus_ponens_iff`](../PhilLib/Logic/Conditionals.lean#L37)

Modus ponens for ranked conditionals holds exactly under weak centering.

```lean
PhilLib.Counterfactual.modus_ponens_iff {W : Type} :
  PhilLib.Comparison.Equivalent
    (fun r =>
      PhilLib.Comparison.Implies (PhilLib.Counterfactual.Ranked r)
        PhilLib.Counterfactual.Material)
    PhilLib.Counterfactual.WeakCenter
```

**Axiom dependencies**  none

### [`PhilLib.Counterfactual.true_antecedent_iff`](../PhilLib/Logic/Conditionals.lean#L47)

With a true antecedent, collapse to the actual consequent characterizes strict centering.

```lean
PhilLib.Counterfactual.true_antecedent_iff {W : Type} :
  PhilLib.Comparison.Equivalent
    (fun r =>
      ∀ (c : PhilLib.Counterfactual.Case W),
        c.antecedent c.point → (PhilLib.Counterfactual.Ranked r c ↔ c.consequent c.point))
    PhilLib.Counterfactual.Center
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Counterfactual.universal_iff_flat`](../PhilLib/Logic/Conditionals.lean#L77)

The ranked reading agrees with strict implication for all cases exactly for flat rankings.

```lean
PhilLib.Counterfactual.universal_iff_flat {W : Type} :
  PhilLib.Comparison.Equivalent
    (fun r =>
      PhilLib.Comparison.Equivalent PhilLib.Counterfactual.Universal
        (PhilLib.Counterfactual.Ranked r))
    fun r => ∀ (w v u : W), r w v = r w u
```

**Axiom dependencies**  none

### [`PhilLib.Counterfactual.ThreeWorlds.centered`](../PhilLib/Logic/Conditionals.lean#L93)

Only the actual world is at distance zero.

```lean
PhilLib.Counterfactual.ThreeWorlds.centered :
  PhilLib.Counterfactual.Center PhilLib.Counterfactual.ThreeWorlds.distance
```

**Axiom dependencies**  propext

### [`PhilLib.Counterfactual.ThreeWorlds.strict_to_ranked`](../PhilLib/Logic/Conditionals.lean#L98)

A true antecedent and a contingent actual truth separate ranked from strict implication.

```lean
PhilLib.Counterfactual.ThreeWorlds.strict_to_ranked :
  PhilLib.Comparison.Strict PhilLib.Counterfactual.Universal
    (PhilLib.Counterfactual.Ranked PhilLib.Counterfactual.ThreeWorlds.distance)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Counterfactual.ThreeWorlds.ranked_to_material`](../PhilLib/Logic/Conditionals.lean#L107)

A false but possible antecedent separates material from ranked implication.

```lean
PhilLib.Counterfactual.ThreeWorlds.ranked_to_material :
  PhilLib.Comparison.Strict
    (PhilLib.Counterfactual.Ranked PhilLib.Counterfactual.ThreeWorlds.distance)
    PhilLib.Counterfactual.Material
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Counterfactual.ThreeWorlds.strict_to_material`](../PhilLib/Logic/Conditionals.lean#L114)

The two strict comparisons compose across the same domain of cases.

```lean
PhilLib.Counterfactual.ThreeWorlds.strict_to_material :
  PhilLib.Comparison.Strict PhilLib.Counterfactual.Universal PhilLib.Counterfactual.Material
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

## PhilLib.Logic.Interactions

[Module source](../PhilLib/Logic/Interactions.lean) · 7 theorems

### [`PhilLib.Interactions.revision_conditional`](../PhilLib/Logic/Interactions.lean#L22)

On one ranking, monotone revision is equivalent to agreement between strict
and ranked conditionals for all antecedents, consequents, and evaluation worlds.

```lean
PhilLib.Interactions.revision_conditional {W : Type} :
  PhilLib.Comparison.Equivalent
    (fun r =>
      ∀ (w : W), PhilLib.BeliefRevision.MonotoneInputs (PhilLib.BeliefRevision.revise r w))
    fun r =>
    PhilLib.Comparison.Equivalent PhilLib.Counterfactual.Universal
      (PhilLib.Counterfactual.Ranked r)
```

**Axiom dependencies**  none

### [`PhilLib.Interactions.revision_cem`](../PhilLib/Logic/Interactions.lean#L32)

Always deciding each proposition after revision is equivalent to conditional excluded middle.

```lean
PhilLib.Interactions.revision_cem {W : Type} (w : W) :
  PhilLib.Comparison.Equivalent
    (fun r => PhilLib.BeliefRevision.Decisive (PhilLib.BeliefRevision.revise r w)) fun r =>
    ∀ (p : PhilLib.Intension W),
      PhilLib.Counterfactual.CEM (PhilLib.Counterfactual.closest r) w p
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Interactions.strict_decisive_conflict`](../PhilLib/Logic/Interactions.lean#L39)

On two worlds, agreement with strict implication at every point precludes
conditional excluded middle for every antecedent at the point false.

```lean
PhilLib.Interactions.strict_decisive_conflict :
  PhilLib.Comparison.Conflict
    (fun r =>
      PhilLib.Comparison.Equivalent PhilLib.Counterfactual.Universal
        (PhilLib.Counterfactual.Ranked r))
    fun r =>
    ∀ (p : PhilLib.Intension Bool),
      PhilLib.Counterfactual.CEM (PhilLib.Counterfactual.closest r) false p
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Interactions.ability_factivity`](../PhilLib/Logic/Interactions.lean#L49)

If only actuality is feasible, ought-implies-can has exactly the force of factivity.

```lean
PhilLib.Interactions.ability_factivity {W : Type} :
  PhilLib.Comparison.Equivalent (PhilLib.Deontic.OughtImpliesCan Eq) PhilLib.Frame.T
```

**Axiom dependencies**  propext

### [`PhilLib.Interactions.s5_s4`](../PhilLib/Logic/Interactions.lean#L54)

S5 is strictly stronger than S4 at the level of two-world frames.

```lean
PhilLib.Interactions.s5_s4 : PhilLib.Comparison.Strict PhilLib.Frame.S5 PhilLib.Frame.S4
```

**Axiom dependencies**  none

### [`PhilLib.Interactions.s5_kd45`](../PhilLib/Logic/Interactions.lean#L59)

Consistent introspective belief does not require all of the S5 knowledge conditions.

```lean
PhilLib.Interactions.s5_kd45 :
  PhilLib.Comparison.Strict PhilLib.Frame.S5 PhilLib.Epistemology.KD45
```

**Axiom dependencies**  propext

### [`PhilLib.Interactions.fitch_collapse`](../PhilLib/Logic/Interactions.lean#L66)

On a reflexive frame, unrestricted knowability coincides with modal collapse when
both knowledge and possibility are interpreted by that frame.

```lean
PhilLib.Interactions.fitch_collapse {W : Type} :
  PhilLib.Comparison.Equivalent
    (fun r => PhilLib.Epistemology.Knowable r.val (PhilLib.Box r.val)) fun r =>
    ∀ (p : PhilLib.Intension W), PhilLib.Entails p (PhilLib.Box r.val p)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Logic.ManyValued

[Module source](../PhilLib/Logic/ManyValued.lean) · 18 theorems

### [`PhilLib.ManyValued.noGlut_eval`](../PhilLib/Logic/ManyValued.lean#L53)

A valuation free of atomic gluts has no gluts even in compound formulas.

```lean
PhilLib.ManyValued.noGlut_eval {A : Type} {v : A → PhilLib.ManyValued.Value}
  (hv : ∀ (a : A), PhilLib.ManyValued.NoGlut (v a)) (p : PhilLib.ManyValued.Formula A) :
  PhilLib.ManyValued.NoGlut (PhilLib.ManyValued.eval v p)
```

**Axiom dependencies**  none

### [`PhilLib.ManyValued.noGap_eval`](../PhilLib/Logic/ManyValued.lean#L68)

The absence of atomic gaps likewise propagates to all formulas.

```lean
PhilLib.ManyValued.noGap_eval {A : Type} {v : A → PhilLib.ManyValued.Value}
  (hv : ∀ (a : A), PhilLib.ManyValued.NoGap (v a)) (p : PhilLib.ManyValued.Formula A) :
  PhilLib.ManyValued.NoGap (PhilLib.ManyValued.eval v p)
```

**Axiom dependencies**  none

### [`PhilLib.ManyValued.restrict_values`](../PhilLib/Logic/ManyValued.lean#L95)

Restricting admissible valuations preserves every valid sequent.

```lean
PhilLib.ManyValued.restrict_values {A : Type} {L M : PhilLib.ManyValued.Logic}
  (h : PhilLib.Comparison.Implies (PhilLib.ManyValued.Allows M) (PhilLib.ManyValued.Allows L)) :
  PhilLib.Comparison.Implies (PhilLib.ManyValued.Consequence L)
    (PhilLib.ManyValued.Consequence M)
```

**Axiom dependencies**  none

### [`PhilLib.ManyValued.explosion_of_noGlut`](../PhilLib/Logic/ManyValued.lean#L103)

Atomic consistency suffices for explosion at every formula.

```lean
PhilLib.ManyValued.explosion_of_noGlut {A : Type} {L : PhilLib.ManyValued.Logic}
  (h : PhilLib.Comparison.Implies (PhilLib.ManyValued.Allows L) PhilLib.ManyValued.NoGlut)
  (p q : PhilLib.ManyValued.Formula A) :
  PhilLib.ManyValued.Consequence L (PhilLib.ManyValued.explosion p q)
```

**Axiom dependencies**  none

### [`PhilLib.ManyValued.excludedMiddle_of_noGap`](../PhilLib/Logic/ManyValued.lean#L109)

Atomic exhaustiveness suffices for excluded middle at every formula.

```lean
PhilLib.ManyValued.excludedMiddle_of_noGap {A : Type} {L : PhilLib.ManyValued.Logic}
  (h : PhilLib.Comparison.Implies (PhilLib.ManyValued.Allows L) PhilLib.ManyValued.NoGap)
  (p : PhilLib.ManyValued.Formula A) :
  PhilLib.ManyValued.Consequence L (PhilLib.ManyValued.excludedMiddle p)
```

**Axiom dependencies**  none

### [`PhilLib.ManyValued.glut_refutes_explosion`](../PhilLib/Logic/ManyValued.lean#L118)

A permitted glut on p and a false-only value on q refute explosion.

```lean
PhilLib.ManyValued.glut_refutes_explosion {L : PhilLib.ManyValued.Logic}
  (glut : PhilLib.ManyValued.Allows L { pos := True, neg := True })
  (f : PhilLib.ManyValued.Allows L { pos := False, neg := True }) :
  ¬PhilLib.ManyValued.Consequence L
      (PhilLib.ManyValued.explosion PhilLib.ManyValued.p PhilLib.ManyValued.q)
```

**Axiom dependencies**  propext

### [`PhilLib.ManyValued.gap_refutes_excludedMiddle`](../PhilLib/Logic/ManyValued.lean#L129)

A permitted gap on p refutes excluded middle.

```lean
PhilLib.ManyValued.gap_refutes_excludedMiddle {L : PhilLib.ManyValued.Logic}
  (gap : PhilLib.ManyValued.Allows L { pos := False, neg := False }) :
  ¬PhilLib.ManyValued.Consequence L (PhilLib.ManyValued.excludedMiddle PhilLib.ManyValued.p)
```

**Axiom dependencies**  none

### [`PhilLib.ManyValued.explosion_iff`](../PhilLib/Logic/ManyValued.lean#L140)

Over these four logics explosion is equivalent to excluding gluts.

```lean
PhilLib.ManyValued.explosion_iff :
  PhilLib.Comparison.Equivalent PhilLib.ManyValued.Explosive fun L =>
    PhilLib.Comparison.Implies (PhilLib.ManyValued.Allows L) PhilLib.ManyValued.NoGlut
```

**Axiom dependencies**  propext

### [`PhilLib.ManyValued.excludedMiddle_iff`](../PhilLib/Logic/ManyValued.lean#L153)

Over these four logics excluded middle is equivalent to excluding gaps.

```lean
PhilLib.ManyValued.excludedMiddle_iff :
  PhilLib.Comparison.Equivalent PhilLib.ManyValued.ExcludedMiddle fun L =>
    PhilLib.Comparison.Implies (PhilLib.ManyValued.Allows L) PhilLib.ManyValued.NoGap
```

**Axiom dependencies**  none

### [`PhilLib.ManyValued.principles_independent`](../PhilLib/Logic/ManyValued.lean#L166)

K3, LP, classical logic, and FDE respectively witness explosion alone,
excluded middle alone, both principles, and neither.

```lean
PhilLib.ManyValued.principles_independent :
  PhilLib.Comparison.Independent PhilLib.ManyValued.Explosive PhilLib.ManyValued.ExcludedMiddle
```

**Axiom dependencies**  propext

### [`PhilLib.ManyValued.identity`](../PhilLib/Logic/ManyValued.lean#L177)

Identity yields a nonempty positive witness for every logic.

```lean
PhilLib.ManyValued.identity {A : Type} (L : PhilLib.ManyValued.Logic)
  (a : PhilLib.ManyValued.Formula A) :
  PhilLib.ManyValued.Consequence L { premises := [a], conclusion := a }
```

**Axiom dependencies**  none

### [`PhilLib.ManyValued.k3_lp_independent`](../PhilLib/Logic/ManyValued.lean#L182)

Neither K3 nor LP includes the other's consequence relation. Identity and an
unsupported atom additionally witness the two agreement cases.

```lean
PhilLib.ManyValued.k3_lp_independent :
  PhilLib.Comparison.Independent (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.k3)
    (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.lp)
```

**Axiom dependencies**  propext

### [`PhilLib.ManyValued.fde_strict_k3`](../PhilLib/Logic/ManyValued.lean#L197)

Every FDE inference survives in K3, which additionally validates explosion.

```lean
PhilLib.ManyValued.fde_strict_k3 :
  PhilLib.Comparison.Strict (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.fde)
    (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.k3)
```

**Axiom dependencies**  propext

### [`PhilLib.ManyValued.fde_strict_lp`](../PhilLib/Logic/ManyValued.lean#L203)

Every FDE inference survives in LP, which additionally validates excluded middle.

```lean
PhilLib.ManyValued.fde_strict_lp :
  PhilLib.Comparison.Strict (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.fde)
    (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.lp)
```

**Axiom dependencies**  none

### [`PhilLib.ManyValued.k3_strict_classical`](../PhilLib/Logic/ManyValued.lean#L209)

Classical consequence extends K3 strictly by validating excluded middle.

```lean
PhilLib.ManyValued.k3_strict_classical :
  PhilLib.Comparison.Strict (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.k3)
    (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.classical)
```

**Axiom dependencies**  none

### [`PhilLib.ManyValued.lp_strict_classical`](../PhilLib/Logic/ManyValued.lean#L215)

Classical consequence extends LP strictly by validating explosion.

```lean
PhilLib.ManyValued.lp_strict_classical :
  PhilLib.Comparison.Strict (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.lp)
    (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.classical)
```

**Axiom dependencies**  propext

### [`PhilLib.ManyValued.fde_strict_intersection`](../PhilLib/Logic/ManyValued.lean#L222)

The intersection of K3 and LP consequence strictly contains FDE.
Only FDE admits a glut at one atom and a gap at another in a single valuation.

```lean
PhilLib.ManyValued.fde_strict_intersection :
  PhilLib.Comparison.Strict (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.fde)
    fun s =>
    PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.k3 s ∧
      PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.lp s
```

**Axiom dependencies**  propext

### [`PhilLib.ManyValued.union_strict_classical`](../PhilLib/Logic/ManyValued.lean#L241)

The union of K3 and LP consequence falls strictly below classical consequence.
Classically, disjoining a contradiction and conjoining a tautology both leave q
unchanged. A gap destroys the tautology, while a glut activates the contradiction.

```lean
PhilLib.ManyValued.union_strict_classical :
  PhilLib.Comparison.Strict
    (fun s =>
      PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.k3 s ∨
        PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.lp s)
    (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.classical)
```

**Axiom dependencies**  propext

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

## PhilLib.Logic.Quantified

[Module source](../PhilLib/Logic/Quantified.lean) · 5 theorems

### [`PhilLib.Quantified.barcan_iff`](../PhilLib/Logic/Quantified.lean#L41)

Moving the universal inside necessity is valid exactly when accessible domains never grow.

```lean
PhilLib.Quantified.barcan_iff {W D : Type} (R : PhilLib.Relation W) :
  PhilLib.Comparison.Equivalent (PhilLib.Quantified.Barcan R) (PhilLib.Quantified.Decreasing R)
```

**Axiom dependencies**  none

### [`PhilLib.Quantified.converse_iff`](../PhilLib/Logic/Quantified.lean#L50)

Moving the universal outside necessity is valid exactly when existing objects persist.

```lean
PhilLib.Quantified.converse_iff {W D : Type} (R : PhilLib.Relation W) :
  PhilLib.Comparison.Equivalent (PhilLib.Quantified.ConverseBarcan R)
    (PhilLib.Quantified.Increasing R)
```

**Axiom dependencies**  none

### [`PhilLib.Quantified.both_iff`](../PhilLib/Logic/Quantified.lean#L59)

The joint schemata force constancy along edges, allowing disconnected components to differ.

```lean
PhilLib.Quantified.both_iff {W D : Type} (R : PhilLib.Relation W) :
  PhilLib.Comparison.Equivalent
    (fun E => PhilLib.Quantified.Barcan R E ∧ PhilLib.Quantified.ConverseBarcan R E)
    (PhilLib.Quantified.ConstantAlong R)
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Quantified.symmetric_equivalence`](../PhilLib/Logic/Quantified.lean#L73)

A symmetric frame makes the two directions of modal quantification equivalent.

```lean
PhilLib.Quantified.symmetric_equivalence {W D : Type} {R : PhilLib.Relation W}
  (hs : PhilLib.Frame.Symmetric R) :
  PhilLib.Comparison.Equivalent (PhilLib.Quantified.Barcan R)
    (PhilLib.Quantified.ConverseBarcan R)
```

**Axiom dependencies**  propext

### [`PhilLib.Quantified.barcan_independent`](../PhilLib/Logic/Quantified.lean#L85)

Without symmetry either schema can fail on its own, even with nonempty domains.

```lean
PhilLib.Quantified.barcan_independent :
  PhilLib.Comparison.Independent
    (fun e => PhilLib.Quantified.Barcan PhilLib.Quantified.step e.val) fun e =>
    PhilLib.Quantified.ConverseBarcan PhilLib.Quantified.step e.val
```

**Axiom dependencies**  propext, Quot.sound

## PhilLib.Logic.Time

[Module source](../PhilLib/Logic/Time.lean) · 18 theorems

### [`PhilLib.Time.future_em_equivalent_intersection`](../PhilLib/Logic/Time.lean#L61)

With all node predicates available, Peircean future excluded middle requires that every
pair of histories share a strict future node. The common node may depend on the pair.

```lean
PhilLib.Time.future_em_equivalent_intersection {T H : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Time.FutureExcludedMiddle fun m =>
    ∀ (h k : H), ∃ t, m.onPath h t ∧ m.onPath k t
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.possible_iff`](../PhilLib/Logic/Time.lean#L81)

The event occurs on some history exactly when it holds somewhere in the cone.

```lean
PhilLib.Time.possible_iff {T H : Type} (c : PhilLib.Time.Cone T H) (p : PhilLib.Intension T) :
  PhilLib.Time.Possible c p ↔ ∃ t, p t
```

**Axiom dependencies**  none

### [`PhilLib.Time.shared_implies_inevitable`](../PhilLib/Logic/Time.lean#L90)

A common witness suffices for occurrence on each history.

```lean
PhilLib.Time.shared_implies_inevitable {T H : Type} (c : PhilLib.Time.Cone T H) :
  PhilLib.Comparison.Implies (PhilLib.Time.Shared c) (PhilLib.Time.Inevitable c)
```

**Axiom dependencies**  none

### [`PhilLib.Time.inevitable_implies_possible`](../PhilLib/Logic/Time.lean#L94)

A nonempty history index prevents vacuous inevitability from implying spurious possibility.

```lean
PhilLib.Time.inevitable_implies_possible {T H : Type} (c : PhilLib.Time.Cone T H) :
  PhilLib.Comparison.Implies (PhilLib.Time.Inevitable c) (PhilLib.Time.Possible c)
```

**Axiom dependencies**  none

### [`PhilLib.Time.unsettled_iff`](../PhilLib/Logic/Time.lean#L99)

An unsettled future assertion has two histories giving opposite answers.

```lean
PhilLib.Time.unsettled_iff {T H : Type} (c : PhilLib.Time.Cone T H) (p : PhilLib.Intension T) :
  ¬PhilLib.Time.Settled c p ↔ ∃ h k, PhilLib.Time.Along c p h ∧ ¬PhilLib.Time.Along c p k
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.history_excluded_middle`](../PhilLib/Logic/Time.lean#L114)

Every history validates excluded middle for each event, even on a branching cone.

```lean
PhilLib.Time.history_excluded_middle {T H : Type} (c : PhilLib.Time.Cone T H) :
  PhilLib.Time.ExcludedMiddle c
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.determinacy_equivalent_collapse`](../PhilLib/Logic/Time.lean#L118)

All future assertions are settled exactly when a possible occurrence is already inevitable.

```lean
PhilLib.Time.determinacy_equivalent_collapse {T H : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Time.Determinate fun m =>
    PhilLib.Comparison.Implies (PhilLib.Time.Possible m) (PhilLib.Time.Inevitable m)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.determinacy_equivalent_agreement`](../PhilLib/Logic/Time.lean#L131)

Agreement between every local future judgment and inevitability characterizes determinacy.

```lean
PhilLib.Time.determinacy_equivalent_agreement {T H : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Time.Determinate fun m =>
    ∀ (h : H),
      PhilLib.Comparison.Equivalent (fun p => PhilLib.Time.Along m p h)
        (PhilLib.Time.Inevitable m)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.all_nodes_of_linear`](../PhilLib/Logic/Time.lean#L141)

A maximal chain in a linear cone includes every node.

```lean
PhilLib.Time.all_nodes_of_linear {T H : Type} (c : PhilLib.Time.Cone T H)
  (hl : PhilLib.Time.Linear c) (h : H) (t : T) : c.onPath h t
```

**Axiom dependencies**  none

### [`PhilLib.Time.linear_equivalent_determinate`](../PhilLib/Logic/Time.lean#L145)

Singleton event predicates detect branching. Maximality supplies the converse.

```lean
PhilLib.Time.linear_equivalent_determinate {T H : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Time.Linear PhilLib.Time.Determinate
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.linear_equivalent_shared`](../PhilLib/Logic/Time.lean#L159)

In a linear cone every possible event has a common witness across histories.

```lean
PhilLib.Time.linear_equivalent_shared {T H : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Time.Linear fun m =>
    PhilLib.Comparison.Equivalent (PhilLib.Time.Possible m) (PhilLib.Time.Shared m)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.Examples.delayed_open`](../PhilLib/Logic/Time.lean#L227)

A shared future stem validates Peircean future excluded middle while later events remain open.

```lean
PhilLib.Time.Examples.delayed_open :
  PhilLib.Comparison.Separates PhilLib.Time.FutureExcludedMiddle PhilLib.Time.Determinate
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.Examples.fork_settled_equivalent_uniform`](../PhilLib/Logic/Time.lean#L236)

A predicate is settled at the fork exactly when it fails to distinguish the two leaves.

```lean
PhilLib.Time.Examples.fork_settled_equivalent_uniform :
  PhilLib.Comparison.Equivalent (PhilLib.Time.Settled PhilLib.Time.Examples.fork) fun p =>
    p false ↔ p true
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.Examples.fork_unsettled`](../PhilLib/Logic/Time.lean#L260)

Occurrence on one branch settles neither occurrence nor nonoccurrence.

```lean
PhilLib.Time.Examples.fork_unsettled :
  ¬PhilLib.Time.Settled PhilLib.Time.Examples.fork fun t => t = true
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.Examples.fork_refutes_future_em`](../PhilLib/Logic/Time.lean#L267)

The fork refutes Peircean future excluded middle despite classical logic at each history.

```lean
PhilLib.Time.Examples.fork_refutes_future_em :
  ¬PhilLib.Time.FutureExcludedMiddle PhilLib.Time.Examples.fork
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.Examples.determinacy_strict_excludedMiddle`](../PhilLib/Logic/Time.lean#L273)

Excluded middle on each history is strictly weaker than determinacy across histories.

```lean
PhilLib.Time.Examples.determinacy_strict_excludedMiddle :
  PhilLib.Comparison.Strict PhilLib.Time.Determinate PhilLib.Time.ExcludedMiddle
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.Examples.inevitable_strict_possible`](../PhilLib/Logic/Time.lean#L281)

On the fork, a possible event may fail to occur on another history.

```lean
PhilLib.Time.Examples.inevitable_strict_possible :
  PhilLib.Comparison.Strict (PhilLib.Time.Inevitable PhilLib.Time.Examples.fork)
    (PhilLib.Time.Possible PhilLib.Time.Examples.fork)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Time.Examples.shared_strict_inevitable`](../PhilLib/Logic/Time.lean#L288)

Every history can contain an occurrence while no single node is common to all.
The linear cone supplies a positive witness for the stronger condition.

```lean
PhilLib.Time.Examples.shared_strict_inevitable :
  PhilLib.Comparison.Strict (fun z => PhilLib.Time.Shared z.fst z.snd) fun z =>
    PhilLib.Time.Inevitable z.fst z.snd
```

**Axiom dependencies**  propext

## PhilLib.Metaphysics.Atomism

[Module source](../PhilLib/Metaphysics/Atomism.lean) · 15 theorems

### [`PhilLib.Mereology.proper_strict`](../PhilLib/Metaphysics/Atomism.lean#L27)

Proper parthood is a strict order under the ordinary parthood assumptions.

```lean
PhilLib.Mereology.proper_strict {A : Type} (P : PhilLib.Relation A)
  (h : PhilLib.Mereology.Parthood P) : PhilLib.Grounding.Strict (PhilLib.Mereology.Proper P)
```

**Axiom dependencies**  none

### [`PhilLib.Mereology.atom_iff_fundamental`](../PhilLib/Metaphysics/Atomism.lean#L35)

An atom is a minimal element of the proper-part relation.

```lean
PhilLib.Mereology.atom_iff_fundamental {A : Type} (P : PhilLib.Relation A) :
  PhilLib.Comparison.Equivalent (PhilLib.Mereology.Atom P)
    (PhilLib.Grounding.Fundamental (PhilLib.Mereology.Proper P))
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Mereology.atomic_of_wellFounded`](../PhilLib/Metaphysics/Atomism.lean#L42)

Applying well-founded induction to proper parts yields an atom below any object.

```lean
PhilLib.Mereology.atomic_of_wellFounded {A : Type} (P : PhilLib.Relation A)
  (h : PhilLib.Mereology.Parthood P) (wf : WellFounded (PhilLib.Mereology.Proper P)) :
  PhilLib.Mereology.Atomic P
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Mereology.gunk_iff_no_atom`](../PhilLib/Metaphysics/Atomism.lean#L51)

An object is gunky exactly when no atom is part of it.

```lean
PhilLib.Mereology.gunk_iff_no_atom {A : Type} (P : PhilLib.Relation A) :
  PhilLib.Comparison.Equivalent (PhilLib.Mereology.Gunk P) fun x =>
    ¬∃ a, P a x ∧ PhilLib.Mereology.Atom P a
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Mereology.not_atomic_iff_gunk`](../PhilLib/Metaphysics/Atomism.lean#L63)

A failure of atomism requires some gunk, though other objects may still be atomic.

```lean
PhilLib.Mereology.not_atomic_iff_gunk {A : Type} (P : PhilLib.Relation A) :
  ¬PhilLib.Mereology.Atomic P ↔ ∃ x, PhilLib.Mereology.Gunk P x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Mereology.discrete`](../PhilLib/Metaphysics/Atomism.lean#L68)

The equality order makes every object an atom and forbids any descent.

```lean
PhilLib.Mereology.discrete (A : Type) :
  PhilLib.Mereology.Parthood Eq ∧
    PhilLib.Mereology.StrongSupplementation Eq ∧ WellFounded (PhilLib.Mereology.Proper Eq)
```

**Axiom dependencies**  none

### [`PhilLib.Mereology.atomless_order`](../PhilLib/Metaphysics/Atomism.lean#L78)

A reverse natural order gives an atomless partial order. It need not satisfy supplementation.

```lean
PhilLib.Mereology.atomless_order :
  (PhilLib.Mereology.Parthood fun x y => y ≤ x) ∧ PhilLib.Mereology.Atomless fun x y => y ≤ x
```

**Axiom dependencies**  none

### [`PhilLib.Mereology.atomism_conflict`](../PhilLib/Metaphysics/Atomism.lean#L85)

Atomism and universal atomlessness are individually satisfiable and incompatible.

```lean
PhilLib.Mereology.atomism_conflict :
  PhilLib.Comparison.Conflict (fun r => PhilLib.Mereology.Atomic r.val) fun r =>
    PhilLib.Mereology.Atomless r.val
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Mereology.Regions.order`](../PhilLib/Metaphysics/Atomism.lean#L106)

Region inclusion is a partial order.

```lean
PhilLib.Mereology.Regions.order : PhilLib.Mereology.Parthood PhilLib.Mereology.Regions.part
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Mereology.Regions.point_part`](../PhilLib/Metaphysics/Atomism.lean#L111)

The singleton at any point of a region is an atomic part.

```lean
PhilLib.Mereology.Regions.point_part {x : PhilLib.Mereology.Regions.Region} {n : Nat}
  (hx : x.val n) :
  PhilLib.Mereology.Regions.part (PhilLib.Mereology.Regions.point n) x ∧
    PhilLib.Mereology.Atom PhilLib.Mereology.Regions.part (PhilLib.Mereology.Regions.point n)
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Mereology.Regions.atomic`](../PhilLib/Metaphysics/Atomism.lean#L125)

Every nonempty region has an atomic part.

```lean
PhilLib.Mereology.Regions.atomic : PhilLib.Mereology.Atomic PhilLib.Mereology.Regions.part
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Mereology.Regions.supplementation`](../PhilLib/Metaphysics/Atomism.lean#L131)

A point in the difference of two regions supplies a disjoint supplement.

```lean
PhilLib.Mereology.Regions.supplementation :
  PhilLib.Mereology.StrongSupplementation PhilLib.Mereology.Regions.part
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Mereology.Regions.descending`](../PhilLib/Metaphysics/Atomism.lean#L144)

Removing each least point in turn gives a never-ending proper-part chain.

```lean
PhilLib.Mereology.Regions.descending (n : Nat) :
  PhilLib.Mereology.Proper PhilLib.Mereology.Regions.part
    (PhilLib.Mereology.Regions.tail (n + 1)) (PhilLib.Mereology.Regions.tail n)
```

**Axiom dependencies**  none

### [`PhilLib.Mereology.Regions.not_wellFounded`](../PhilLib/Metaphysics/Atomism.lean#L151)

Atomism does not guarantee termination of all descent paths.

```lean
PhilLib.Mereology.Regions.not_wellFounded :
  ¬WellFounded (PhilLib.Mereology.Proper PhilLib.Mereology.Regions.part)
```

**Axiom dependencies**  Classical.choice

### [`PhilLib.Mereology.Regions.wellFounded_strict_atomic`](../PhilLib/Metaphysics/Atomism.lean#L162)

Even under strong supplementation, well-foundedness is strictly stronger than atomism.

```lean
PhilLib.Mereology.Regions.wellFounded_strict_atomic :
  PhilLib.Comparison.Strict (fun r => WellFounded (PhilLib.Mereology.Proper r.val)) fun r =>
    PhilLib.Mereology.Atomic r.val
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Metaphysics.Causation

[Module source](../PhilLib/Metaphysics/Causation.lean) · 14 theorems

### [`PhilLib.Causation.butFor_equivalent_intervention`](../PhilLib/Metaphysics/Causation.lean#L48)

The observational record and one intervention at the actual background test dependence.

```lean
PhilLib.Causation.butFor_equivalent_intervention :
  PhilLib.Comparison.Equivalent PhilLib.Causation.ButFor fun s =>
    PhilLib.Science.observe (PhilLib.Causation.asModel s) s.z = (true, true) ∧
      PhilLib.Science.intervene false (PhilLib.Causation.asModel s) s.z = false
```

**Axiom dependencies**  propext

### [`PhilLib.Causation.butFor_implies_contingent`](../PhilLib/Metaphysics/Causation.lean#L56)

Ordinary dependence is the special case using the actual background as contingency.

```lean
PhilLib.Causation.butFor_implies_contingent :
  PhilLib.Comparison.Implies PhilLib.Causation.ButFor PhilLib.Causation.Contingent
```

**Axiom dependencies**  none

### [`PhilLib.Causation.sufficient_contingent_iff`](../PhilLib/Metaphysics/Causation.lean#L62)

Sufficiency guarantees positive difference making exactly when the outcome is avoidable.

```lean
PhilLib.Causation.sufficient_contingent_iff {s : PhilLib.Causation.Situation}
  (hs : PhilLib.Causation.Sufficient s) :
  PhilLib.Causation.Contingent s ↔ PhilLib.Causation.Avoidable s
```

**Axiom dependencies**  none

### [`PhilLib.Causation.interventions_differ`](../PhilLib/Metaphysics/Causation.lean#L73)

A positive witness separates the two interventional response functions.

```lean
PhilLib.Causation.interventions_differ {s : PhilLib.Causation.Situation}
  (h : PhilLib.Causation.Contingent s) :
  PhilLib.Science.intervene true (PhilLib.Causation.asModel s) ≠
    PhilLib.Science.intervene false (PhilLib.Causation.asModel s)
```

**Axiom dependencies**  none

### [`PhilLib.Causation.monotone_contingent_iff`](../PhilLib/Metaphysics/Causation.lean#L80)

Without prevention, an interventional difference must have the positive direction.

```lean
PhilLib.Causation.monotone_contingent_iff {s : PhilLib.Causation.Situation}
  (hm : PhilLib.Causation.MonotoneX s) :
  PhilLib.Causation.Contingent s ↔
    PhilLib.Causation.Actual s ∧
      PhilLib.Science.intervene true (PhilLib.Causation.asModel s) ≠
        PhilLib.Science.intervene false (PhilLib.Causation.asModel s)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Causation.prevention`](../PhilLib/Metaphysics/Causation.lean#L100)

When X can prevent the outcome, a difference in response need not be a positive contribution.

```lean
PhilLib.Causation.prevention :
  PhilLib.Comparison.Separates
    (fun s =>
      PhilLib.Causation.Actual s ∧
        PhilLib.Science.intervene true (PhilLib.Causation.asModel s) ≠
          PhilLib.Science.intervene false (PhilLib.Causation.asModel s))
    PhilLib.Causation.Contingent
```

**Axiom dependencies**  none

### [`PhilLib.Causation.overdetermination_verdict`](../PhilLib/Metaphysics/Causation.lean#L120)

The alternate sufficient input defeats simple dependence, but switching it off exposes a difference.

```lean
PhilLib.Causation.overdetermination_verdict {s : PhilLib.Causation.Situation}
  (h : PhilLib.Causation.Overdetermined s) :
  PhilLib.Causation.Contingent s ∧
    ¬PhilLib.Causation.ButFor s ∧
      PhilLib.Causation.Contingent (PhilLib.Causation.swap s) ∧
        ¬PhilLib.Causation.ButFor (PhilLib.Causation.swap s)
```

**Axiom dependencies**  none

### [`PhilLib.Causation.Examples.redundant_overdetermined`](../PhilLib/Metaphysics/Causation.lean#L142)

Two independently sufficient inputs realize symmetric overdetermination.

```lean
PhilLib.Causation.Examples.redundant_overdetermined :
  PhilLib.Causation.Overdetermined PhilLib.Causation.Examples.redundant
```

**Axiom dependencies**  none

### [`PhilLib.Causation.Examples.joint_verdict`](../PhilLib/Metaphysics/Causation.lean#L146)

Where both inputs are needed, X is necessary in context but insufficient on its own.

```lean
PhilLib.Causation.Examples.joint_verdict :
  PhilLib.Causation.ButFor PhilLib.Causation.Examples.joint ∧
    ¬PhilLib.Causation.Sufficient PhilLib.Causation.Examples.joint
```

**Axiom dependencies**  none

### [`PhilLib.Causation.Examples.direct_verdict`](../PhilLib/Metaphysics/Causation.lean#L150)

A direct copy of X satisfies both dependence and sufficiency.

```lean
PhilLib.Causation.Examples.direct_verdict :
  PhilLib.Causation.ButFor PhilLib.Causation.Examples.direct ∧
    PhilLib.Causation.Sufficient PhilLib.Causation.Examples.direct
```

**Axiom dependencies**  none

### [`PhilLib.Causation.Examples.irrelevant_verdict`](../PhilLib/Metaphysics/Causation.lean#L154)

The input X is present but irrelevant when the outcome copies Z.

```lean
PhilLib.Causation.Examples.irrelevant_verdict :
  PhilLib.Causation.Actual PhilLib.Causation.Examples.irrelevant ∧
    ¬PhilLib.Causation.Contingent PhilLib.Causation.Examples.irrelevant ∧
      ¬PhilLib.Causation.Sufficient PhilLib.Causation.Examples.irrelevant
```

**Axiom dependencies**  none

### [`PhilLib.Causation.Examples.butFor_strict_contingent`](../PhilLib/Metaphysics/Causation.lean#L160)

Simple dependence strictly implies contingency-based difference making.

```lean
PhilLib.Causation.Examples.butFor_strict_contingent :
  PhilLib.Comparison.Strict PhilLib.Causation.ButFor PhilLib.Causation.Contingent
```

**Axiom dependencies**  none

### [`PhilLib.Causation.Examples.butFor_sufficient_independent`](../PhilLib/Metaphysics/Causation.lean#L165)

Simple dependence and sufficiency vary independently even with both inputs on and outcome true.

```lean
PhilLib.Causation.Examples.butFor_sufficient_independent :
  PhilLib.Comparison.Independent PhilLib.Causation.ButFor PhilLib.Causation.Sufficient
```

**Axiom dependencies**  none

### [`PhilLib.Causation.Examples.contingent_sufficient_independent`](../PhilLib/Metaphysics/Causation.lean#L173)

A constant positive outcome witnesses sufficiency without any possible difference.

```lean
PhilLib.Causation.Examples.contingent_sufficient_independent :
  PhilLib.Comparison.Independent PhilLib.Causation.Contingent PhilLib.Causation.Sufficient
```

**Axiom dependencies**  none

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

## PhilLib.Metaphysics.Identity

[Module source](../PhilLib/Metaphysics/Identity.lean) · 14 theorems

### [`PhilLib.Identity.leibniz`](../PhilLib/Metaphysics/Identity.lean#L33)

Equal objects agree on every admitted predicate, regardless of the family.

```lean
PhilLib.Identity.leibniz {D : Type} (F : PhilLib.Identity.Family D) : PhilLib.Identity.Leibniz F
```

**Axiom dependencies**  none

### [`PhilLib.Identity.profile_iff`](../PhilLib/Metaphysics/Identity.lean#L41)

Agreement in every admissible property is equality of property profiles.

```lean
PhilLib.Identity.profile_iff {D : Type} (F : PhilLib.Identity.Family D) (x y : D) :
  PhilLib.Identity.profile F x = PhilLib.Identity.profile F y ↔
    PhilLib.Identity.Indiscernible F x y
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Identity.pii_equivalent_determination`](../PhilLib/Metaphysics/Identity.lean#L47)

Identity of indiscernibles holds exactly when profiles recover individual identity.

```lean
PhilLib.Identity.pii_equivalent_determination {D : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Identity.PII fun F =>
    PhilLib.Determines (PhilLib.Identity.profile F) id
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Identity.pii_mono`](../PhilLib/Metaphysics/Identity.lean#L53)

Adding predicates preserves any separation already achieved.

```lean
PhilLib.Identity.pii_mono {D : Type} {F G : PhilLib.Identity.Family D}
  (incl : ∀ (p : D → Prop), F p → G p) (h : PhilLib.Identity.PII F) : PhilLib.Identity.PII G
```

**Axiom dependencies**  none

### [`PhilLib.Identity.pii_of_thisnesses`](../PhilLib/Metaphysics/Identity.lean#L62)

If the test of being identical with each object is available, separation follows.

```lean
PhilLib.Identity.pii_of_thisnesses {D : Type} :
  PhilLib.Comparison.Implies PhilLib.Identity.Thisnesses PhilLib.Identity.PII
```

**Axiom dependencies**  none

### [`PhilLib.Identity.pii_all`](../PhilLib/Metaphysics/Identity.lean#L66)

The unrestricted second-order reading permits singleton predicates.

```lean
PhilLib.Identity.pii_all (D : Type) : PhilLib.Identity.PII fun x => True
```

**Axiom dependencies**  none

### [`PhilLib.Identity.pii_enriched`](../PhilLib/Metaphysics/Identity.lean#L70)

Explicitly adjoining thisnesses restores separation for any initial family.

```lean
PhilLib.Identity.pii_enriched {D : Type} (F : PhilLib.Identity.Family D) :
  PhilLib.Identity.PII (PhilLib.Identity.Enriched F)
```

**Axiom dependencies**  none

### [`PhilLib.Identity.invariant_pii_equivalent_rigidity`](../PhilLib/Metaphysics/Identity.lean#L84)

The full invariant family separates objects exactly on structures without moving automorphisms.

```lean
PhilLib.Identity.invariant_pii_equivalent_rigidity {D : Type} :
  PhilLib.Comparison.Equivalent (fun R => PhilLib.Identity.PII (PhilLib.Identity.Invariant R))
    PhilLib.Identity.RigidStructure
```

**Axiom dependencies**  none

### [`PhilLib.Identity.pii_overlap`](../PhilLib/Metaphysics/Identity.lean#L97)

The family of all overlap tests separates wholes under strong supplementation.
These tests allow the probing object as a parameter.

```lean
PhilLib.Identity.pii_overlap {D : Type} {P : PhilLib.Relation D}
  (h : PhilLib.Mereology.Parthood P) (s : PhilLib.Mereology.StrongSupplementation P) :
  PhilLib.Identity.PII fun p => ∃ z, p = PhilLib.Mereology.Overlap P z
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Identity.Spheres.exchange`](../PhilLib/Metaphysics/Identity.lean#L110)

Swapping the two objects leaves the distance primitive unchanged.

```lean
PhilLib.Identity.Spheres.exchange :
  PhilLib.Identity.Automorphism PhilLib.Identity.Spheres.apart not
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Identity.Spheres.weakly_discernible`](../PhilLib/Metaphysics/Identity.lean#L119)

The spheres agree on every invariant unary property, even though a symmetric
irreflexive primitive relates them and can witness weak discernibility.

```lean
PhilLib.Identity.Spheres.weakly_discernible :
  PhilLib.Identity.Indiscernible (PhilLib.Identity.Invariant PhilLib.Identity.Spheres.apart)
      false true ∧
    PhilLib.Frame.Symmetric PhilLib.Identity.Spheres.apart ∧
      (∀ (x : Bool), ¬PhilLib.Identity.Spheres.apart x x) ∧
        PhilLib.Identity.Spheres.apart false true
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Identity.Spheres.invariant_failure`](../PhilLib/Metaphysics/Identity.lean#L129)

The invariant unary reading of the identity of indiscernibles fails.

```lean
PhilLib.Identity.Spheres.invariant_failure :
  ¬PhilLib.Identity.PII (PhilLib.Identity.Invariant PhilLib.Identity.Spheres.apart)
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Identity.Spheres.pii_strict_leibniz`](../PhilLib/Metaphysics/Identity.lean#L133)

The converse of Leibniz's Law imposes a strictly stronger condition on property families.

```lean
PhilLib.Identity.Spheres.pii_strict_leibniz :
  PhilLib.Comparison.Strict PhilLib.Identity.PII PhilLib.Identity.Leibniz
```

**Axiom dependencies**  propext, Classical.choice

### [`PhilLib.Identity.Spheres.invariant_conflict`](../PhilLib/Metaphysics/Identity.lean#L138)

For the two-sphere model, restricting every test to an invariant property conflicts
with the demand that unary tests distinguish every pair of distinct objects.

```lean
PhilLib.Identity.Spheres.invariant_conflict :
  PhilLib.Comparison.Conflict
    (fun F =>
      ∀ (p : Bool → Prop), F p → PhilLib.Identity.Invariant PhilLib.Identity.Spheres.apart p)
    PhilLib.Identity.PII
```

**Axiom dependencies**  propext, Classical.choice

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

## PhilLib.Metaphysics.PersonalIdentity

[Module source](../PhilLib/Metaphysics/PersonalIdentity.lean) · 17 theorems

### [`PhilLib.PersonalIdentity.continuous_transitive`](../PhilLib/Metaphysics/PersonalIdentity.lean#L30)

Concatenating finite chains establishes transitivity of psychological continuity.

```lean
PhilLib.PersonalIdentity.continuous_transitive {S : Type} (C : PhilLib.Relation S) :
  PhilLib.Frame.Transitive (PhilLib.PersonalIdentity.Continuous C)
```

**Axiom dependencies**  none

### [`PhilLib.PersonalIdentity.direct_implies_continuous`](../PhilLib/Metaphysics/PersonalIdentity.lean#L37)

Direct connectedness always entails continuity.

```lean
PhilLib.PersonalIdentity.direct_implies_continuous {S : Type} (C : PhilLib.Relation S) :
  PhilLib.Comparison.Implies (PhilLib.PersonalIdentity.Pairs C)
    (PhilLib.PersonalIdentity.Pairs (PhilLib.PersonalIdentity.Continuous C))
```

**Axiom dependencies**  none

### [`PhilLib.PersonalIdentity.direct_iff_transitive`](../PhilLib/Metaphysics/PersonalIdentity.lean#L43)

The chain analysis coincides with direct connectedness exactly when
the direct relation itself is transitive.

```lean
PhilLib.PersonalIdentity.direct_iff_transitive {S : Type} :
  PhilLib.Comparison.Equivalent
    (fun C =>
      PhilLib.Comparison.Equivalent (PhilLib.PersonalIdentity.Pairs C)
        (PhilLib.PersonalIdentity.Pairs (PhilLib.PersonalIdentity.Continuous C)))
    PhilLib.Frame.Transitive
```

**Axiom dependencies**  none

### [`PhilLib.PersonalIdentity.continuous_forward`](../PhilLib/Metaphysics/PersonalIdentity.lean#L60)

Positive temporal direction propagates from connections to continuity chains.

```lean
PhilLib.PersonalIdentity.continuous_forward {S : Type} (date : S → Nat) :
  PhilLib.Comparison.Implies (PhilLib.PersonalIdentity.Forward date) fun C =>
    PhilLib.PersonalIdentity.Forward date (PhilLib.PersonalIdentity.Continuous C)
```

**Axiom dependencies**  none

### [`PhilLib.PersonalIdentity.memory_strict`](../PhilLib/Metaphysics/PersonalIdentity.lean#L69)

In a three-stage memory example, the adult remembers the intermediate
stage and the intermediate stage remembers childhood. The adult need not remember childhood.

```lean
PhilLib.PersonalIdentity.memory_strict :
  PhilLib.Comparison.Strict (PhilLib.PersonalIdentity.Pairs fun i j => j = i + 1)
    (PhilLib.PersonalIdentity.Pairs (PhilLib.PersonalIdentity.Continuous fun i j => j = i + 1))
```

**Axiom dependencies**  propext

### [`PhilLib.PersonalIdentity.preserves_iff`](../PhilLib/Metaphysics/PersonalIdentity.lean#L85)

Direct sufficiency and chain sufficiency impose identical constraints on
identity assignments, even where the two psychological relations differ.

```lean
PhilLib.PersonalIdentity.preserves_iff {S L : Type} (C : PhilLib.Relation S) :
  PhilLib.Comparison.Equivalent (PhilLib.PersonalIdentity.Preserves C)
    (PhilLib.PersonalIdentity.Preserves (PhilLib.PersonalIdentity.Continuous C))
```

**Axiom dependencies**  none

### [`PhilLib.PersonalIdentity.excludes_fission`](../PhilLib/Metaphysics/PersonalIdentity.lean#L100)

A single person at each date cannot survive as both branches of fission.

```lean
PhilLib.PersonalIdentity.excludes_fission {S L : Type} {date : S → Nat} {R : PhilLib.Relation S}
  {person : S → L} (hs : PhilLib.PersonalIdentity.Single date person)
  (hp : PhilLib.PersonalIdentity.Preserves R person) : ¬PhilLib.PersonalIdentity.Fission date R
```

**Axiom dependencies**  none

### [`PhilLib.PersonalIdentity.uniqueness_iff_no_fission`](../PhilLib/Metaphysics/PersonalIdentity.lean#L111)

A uniqueness condition at the target date changes a forward relation
exactly when that relation admits fission.

```lean
PhilLib.PersonalIdentity.uniqueness_iff_no_fission {S : Type} (date : S → Nat) :
  PhilLib.Comparison.Equivalent
    (fun R =>
      PhilLib.Comparison.Equivalent (PhilLib.PersonalIdentity.Pairs R.val)
        (PhilLib.PersonalIdentity.Pairs (PhilLib.PersonalIdentity.UniqueAt date R.val)))
    fun R => ¬PhilLib.PersonalIdentity.Fission date R.val
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.PersonalIdentity.unique_excludes_fission`](../PhilLib/Metaphysics/PersonalIdentity.lean#L126)

Even without a transitivity assumption, the local test blocks same-date splitting.

```lean
PhilLib.PersonalIdentity.unique_excludes_fission {S : Type} (date : S → Nat)
  (R : PhilLib.Relation S) :
  ¬PhilLib.PersonalIdentity.Fission date (PhilLib.PersonalIdentity.UniqueAt date R)
```

**Axiom dependencies**  none

### [`PhilLib.PersonalIdentity.Split.branches`](../PhilLib/Metaphysics/PersonalIdentity.lean#L143)

Both later stages are directly connected to the original.

```lean
PhilLib.PersonalIdentity.Split.branches :
  PhilLib.PersonalIdentity.Fission PhilLib.PersonalIdentity.Split.date
    (PhilLib.PersonalIdentity.Continuous PhilLib.PersonalIdentity.Split.fork)
```

**Axiom dependencies**  none

### [`PhilLib.PersonalIdentity.Split.forward`](../PhilLib/Metaphysics/PersonalIdentity.lean#L158)

The fork consists entirely of strictly forward edges.

```lean
PhilLib.PersonalIdentity.Split.forward :
  PhilLib.PersonalIdentity.Forward PhilLib.PersonalIdentity.Split.date
    PhilLib.PersonalIdentity.Split.fork
```

**Axiom dependencies**  none

### [`PhilLib.PersonalIdentity.Split.fission_trilemma`](../PhilLib/Metaphysics/PersonalIdentity.lean#L167)

Single-stage identity, continuity sufficiency, and actual branching are
pairwise satisfiable and jointly impossible. The nonbranching witness includes
a genuine link so the sufficiency condition has an instance.

```lean
PhilLib.PersonalIdentity.Split.fission_trilemma :
  PhilLib.Comparison.Trilemma PhilLib.PersonalIdentity.Split.SingleStage
    PhilLib.PersonalIdentity.Split.Sufficient PhilLib.PersonalIdentity.Split.Branches
```

**Axiom dependencies**  propext

### [`PhilLib.PersonalIdentity.Fusion.no_split_insufficient`](../PhilLib/Metaphysics/PersonalIdentity.lean#L204)

Two simultaneous predecessors with a single successor witness the failure
of forward uniqueness to guarantee a consistent assignment of person labels.

```lean
PhilLib.PersonalIdentity.Fusion.no_split_insufficient :
  PhilLib.Comparison.Separates
    (fun R => ¬PhilLib.PersonalIdentity.Fission PhilLib.PersonalIdentity.Fusion.time R.val)
    fun R =>
    ∃ person,
      PhilLib.PersonalIdentity.Single PhilLib.PersonalIdentity.Fusion.time person ∧
        PhilLib.PersonalIdentity.Preserves R.val person
```

**Axiom dependencies**  none

### [`PhilLib.PersonalIdentity.DelayedSplit.forward`](../PhilLib/Metaphysics/PersonalIdentity.lean#L241)

Each link respects the temporal ordering, including the link that skips a date.

```lean
PhilLib.PersonalIdentity.DelayedSplit.forward :
  PhilLib.PersonalIdentity.Forward PhilLib.PersonalIdentity.DelayedSplit.date
    PhilLib.PersonalIdentity.DelayedSplit.link
```

**Axiom dependencies**  none

### [`PhilLib.PersonalIdentity.DelayedSplit.local_failure`](../PhilLib/Metaphysics/PersonalIdentity.lean#L249)

The original is uniquely continuous with the middle stage at date one.
The middle stage is uniquely continuous with the left stage at date two.
The original has two continuers at date two, so local uniqueness fails transitivity.

```lean
PhilLib.PersonalIdentity.DelayedSplit.local_failure :
  PhilLib.PersonalIdentity.DelayedSplit.unique
      PhilLib.PersonalIdentity.DelayedSplit.Stage.original
      PhilLib.PersonalIdentity.DelayedSplit.Stage.middle ∧
    PhilLib.PersonalIdentity.DelayedSplit.unique
        PhilLib.PersonalIdentity.DelayedSplit.Stage.middle
        PhilLib.PersonalIdentity.DelayedSplit.Stage.left ∧
      ¬PhilLib.PersonalIdentity.DelayedSplit.unique
          PhilLib.PersonalIdentity.DelayedSplit.Stage.original
          PhilLib.PersonalIdentity.DelayedSplit.Stage.left
```

**Axiom dependencies**  propext

### [`PhilLib.PersonalIdentity.DelayedSplit.unique_strict`](../PhilLib/Metaphysics/PersonalIdentity.lean#L267)

In this case local uniqueness is a satisfiable strengthening of continuity
that rejects a two-link path while accepting both links separately.

```lean
PhilLib.PersonalIdentity.DelayedSplit.unique_strict :
  PhilLib.Comparison.Strict
    (PhilLib.PersonalIdentity.Pairs PhilLib.PersonalIdentity.DelayedSplit.unique)
    (PhilLib.PersonalIdentity.Pairs
      (PhilLib.PersonalIdentity.Continuous PhilLib.PersonalIdentity.DelayedSplit.link))
```

**Axiom dependencies**  propext

### [`PhilLib.PersonalIdentity.DelayedSplit.no_identity_representation`](../PhilLib/Metaphysics/PersonalIdentity.lean#L275)

No labeling can reproduce this local criterion even when comparisons are
restricted to earlier and later stages, where symmetry alone cannot refute it.

```lean
PhilLib.PersonalIdentity.DelayedSplit.no_identity_representation {L : Type}
  (person : PhilLib.PersonalIdentity.DelayedSplit.Stage → L) :
  ¬∀ (x y : PhilLib.PersonalIdentity.DelayedSplit.Stage),
      PhilLib.PersonalIdentity.DelayedSplit.date x <
          PhilLib.PersonalIdentity.DelayedSplit.date y →
        (PhilLib.PersonalIdentity.DelayedSplit.unique x y ↔ person x = person y)
```

**Axiom dependencies**  propext

## PhilLib.Mind.Global

[Module source](../PhilLib/Mind/Global.lean) · 13 theorems

### [`PhilLib.Supervenience.intermediate_of_isomorphic`](../PhilLib/Mind/Global.lean#L44)

Preserving every physical isomorphism supplies a joint matching whenever one is needed.

```lean
PhilLib.Supervenience.intermediate_of_isomorphic {W I P M : Type} {p : W → I → P}
  {m : W → I → M} (h : PhilLib.Supervenience.Isomorphic p m) :
  PhilLib.Supervenience.Intermediate p m
```

**Axiom dependencies**  none

### [`PhilLib.Supervenience.weakGlobal_of_intermediate`](../PhilLib/Mind/Global.lean#L50)

The mental projection of a joint matching gives weak global supervenience.

```lean
PhilLib.Supervenience.weakGlobal_of_intermediate {W I P M : Type} {p : W → I → P}
  {m : W → I → M} (h : PhilLib.Supervenience.Intermediate p m) :
  PhilLib.Supervenience.WeakGlobal p m
```

**Axiom dependencies**  none

### [`PhilLib.Supervenience.isomorphic_of_strong`](../PhilLib/Mind/Global.lean#L57)

Strong individual supervenience applies to each pair in any matching.

```lean
PhilLib.Supervenience.isomorphic_of_strong {W I P M : Type} {p : W → I → P} {m : W → I → M}
  (h : PhilLib.Supervenience.Strong p m) : PhilLib.Supervenience.Isomorphic p m
```

**Axiom dependencies**  none

### [`PhilLib.Supervenience.global_of_isomorphic`](../PhilLib/Mind/Global.lean#L62)

Fixing all labels is one admissible physical isomorphism.

```lean
PhilLib.Supervenience.global_of_isomorphic {W I P M : Type} {p : W → I → P} {m : W → I → M}
  (h : PhilLib.Supervenience.Isomorphic p m) : PhilLib.Supervenience.Global p m
```

**Axiom dependencies**  Quot.sound

### [`PhilLib.Supervenience.weak_of_isomorphic`](../PhilLib/Mind/Global.lean#L67)

Swapping physical duplicates inside one world forces their mental profiles to agree.

```lean
PhilLib.Supervenience.weak_of_isomorphic {W I P M : Type} {p : W → I → P} {m : W → I → M}
  (h : PhilLib.Supervenience.Isomorphic p m) : PhilLib.Supervenience.Weak p m
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Supervenience.Profile.weak_global_independent`](../PhilLib/Mind/Global.lean#L108)

With constant physical profiles, mental values can vary with either label, both, or neither.

```lean
PhilLib.Supervenience.Profile.weak_global_independent :
  PhilLib.Comparison.Independent PhilLib.Supervenience.Profile.within
    PhilLib.Supervenience.Profile.fixed
```

**Axiom dependencies**  none

### [`PhilLib.Supervenience.Profile.unmatched`](../PhilLib/Mind/Global.lean#L129)

Two worlds have different physical multisets but share one physical value.
Their mental profiles are constant within worlds and differ between worlds.

```lean
PhilLib.Supervenience.Profile.unmatched :
  PhilLib.Comparison.Separates PhilLib.Supervenience.Profile.invariant
    PhilLib.Supervenience.Profile.individual
```

**Axiom dependencies**  propext

### [`PhilLib.Supervenience.Profile.shifted`](../PhilLib/Mind/Global.lean#L147)

The physical distribution flips under label exchange, but the mental labels stay put.

```lean
PhilLib.Supervenience.Profile.shifted :
  PhilLib.Comparison.Separates PhilLib.Supervenience.Profile.joint
    PhilLib.Supervenience.Profile.invariant
```

**Axiom dependencies**  propext

### [`PhilLib.Supervenience.Profile.individual_strict_invariant`](../PhilLib/Mind/Global.lean#L165)

Strong individual supervenience strictly implies preservation under all physical isomorphisms.

```lean
PhilLib.Supervenience.Profile.individual_strict_invariant :
  PhilLib.Comparison.Strict PhilLib.Supervenience.Profile.individual
    PhilLib.Supervenience.Profile.invariant
```

**Axiom dependencies**  propext

### [`PhilLib.Supervenience.Profile.invariant_strict_joint`](../PhilLib/Mind/Global.lean#L170)

Isomorphism preservation strictly implies weak and fixed-label global supervenience together.

```lean
PhilLib.Supervenience.Profile.invariant_strict_joint :
  PhilLib.Comparison.Strict PhilLib.Supervenience.Profile.invariant
    PhilLib.Supervenience.Profile.joint
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Supervenience.Profile.individual_strict_joint`](../PhilLib/Mind/Global.lean#L175)

Even the conjunction of weak and fixed-label global supervenience falls short of strong.

```lean
PhilLib.Supervenience.Profile.individual_strict_joint :
  PhilLib.Comparison.Strict PhilLib.Supervenience.Profile.individual
    PhilLib.Supervenience.Profile.joint
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Supervenience.Profile.invariant_strict_shared`](../PhilLib/Mind/Global.lean#L179)

Identity witnesses a joint matching, while exchanging physical duplicates can change mental labels.

```lean
PhilLib.Supervenience.Profile.invariant_strict_shared :
  PhilLib.Comparison.Strict PhilLib.Supervenience.Profile.invariant
    PhilLib.Supervenience.Profile.shared
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Supervenience.Profile.shared_strict_separate`](../PhilLib/Mind/Global.lean#L188)

A physical swap and a mental identity match separately but cannot work as a single matching.

```lean
PhilLib.Supervenience.Profile.shared_strict_separate :
  PhilLib.Comparison.Strict PhilLib.Supervenience.Profile.shared
    PhilLib.Supervenience.Profile.separate
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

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

## PhilLib.PhilosophyOfMathematics.Principles

[Module source](../PhilLib/PhilosophyOfMathematics/Principles.lean) · 8 theorems

### [`PhilLib.Abstraction.determines_iff`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L30)

Comparing identity criteria is equivalent to comparing what their operators determine.

```lean
PhilLib.Abstraction.determines_iff {D A B : Type}
  {R S : PhilLib.Abstraction.Concept D → PhilLib.Abstraction.Concept D → Prop}
  {f : PhilLib.Abstraction.Concept D → A} {g : PhilLib.Abstraction.Concept D → B}
  (hf : PhilLib.Abstraction.Abstracts R f) (hg : PhilLib.Abstraction.Abstracts S g) :
  PhilLib.Determines f g ↔ PhilLib.Abstraction.Refines R S
```

**Axiom dependencies**  none

### [`PhilLib.Abstraction.same_criterion`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L37)

Realizations of a common criterion recover each other on their images.

```lean
PhilLib.Abstraction.same_criterion {D A B : Type}
  {R : PhilLib.Abstraction.Concept D → PhilLib.Abstraction.Concept D → Prop}
  {f : PhilLib.Abstraction.Concept D → A} {g : PhilLib.Abstraction.Concept D → B}
  (hf : PhilLib.Abstraction.Abstracts R f) (hg : PhilLib.Abstraction.Abstracts R g) :
  PhilLib.Determines f g ∧ PhilLib.Determines g f
```

**Axiom dependencies**  none

### [`PhilLib.Abstraction.translate_numbers`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L43)

Every realization of Hume's Principle admits a canonical translation from quotient numbers.

```lean
PhilLib.Abstraction.translate_numbers {D A : Type} {f : PhilLib.Abstraction.Concept D → A}
  (hf : PhilLib.Abstraction.Abstracts PhilLib.Abstraction.Equinumerous f) :
  ∃ g,
    (∀ (F : D → Prop), g (PhilLib.Abstraction.number F) = f F) ∧
      ∀ (x y : PhilLib.Abstraction.Number D), g x = g y → x = y
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Abstraction.extensional_model`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L54)

The extensional criterion has a model when the codomain may be the type of concepts.

```lean
PhilLib.Abstraction.extensional_model {D : Type} :
  PhilLib.Abstraction.Abstracts PhilLib.Abstraction.Coextensive id
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Abstraction.coextension_refines`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L58)

Coextensive concepts have the same number of instances.

```lean
PhilLib.Abstraction.coextension_refines {D : Type} :
  PhilLib.Abstraction.Refines PhilLib.Abstraction.Coextensive PhilLib.Abstraction.Equinumerous
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Abstraction.strict_criteria`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L62)

With two distinct individuals, coextension is strictly finer than equinumerosity.

```lean
PhilLib.Abstraction.strict_criteria {D : Type} {a b : D} (hab : a ≠ b) :
  PhilLib.Comparison.Strict (fun fg => PhilLib.Abstraction.Coextensive fg.fst fg.snd) fun fg =>
    PhilLib.Abstraction.Equinumerous fg.fst fg.snd
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Abstraction.criterion_conflict`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L72)

As competing criteria for one identity relation, the two principles conflict
even when each can be realized in its own type.

```lean
PhilLib.Abstraction.criterion_conflict {D : Type} {a b : D} (hab : a ≠ b) :
  PhilLib.Comparison.Conflict
    (fun R =>
      ∀ (F G : PhilLib.Abstraction.Concept D), R F G ↔ PhilLib.Abstraction.Coextensive F G)
    fun R =>
    ∀ (F G : PhilLib.Abstraction.Concept D), R F G ↔ PhilLib.Abstraction.Equinumerous F G
```

**Axiom dependencies**  propext, Quot.sound

### [`PhilLib.Abstraction.same_domain_impossible`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L81)

Extensional abstraction becomes impossible when outputs must be individuals of the original domain.

```lean
PhilLib.Abstraction.same_domain_impossible {D : Type} :
  ¬∃ f, PhilLib.Abstraction.Abstracts PhilLib.Abstraction.Coextensive f
```

**Axiom dependencies**  none

## PhilLib.Religion.Ontological

[Module source](../PhilLib/Religion/Ontological.lean) · 18 theorems

### [`PhilLib.Ontological.actual_iff_symmetric`](../PhilLib/Religion/Ontological.lean#L26)

Possible necessity implies actuality for every proposition exactly on symmetric frames.
Taking p to be the successors of v recovers the edge from v back to w.

```lean
PhilLib.Ontological.actual_iff_symmetric {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Ontological.ToActual PhilLib.Frame.Symmetric
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.necessary_iff_euclidean`](../PhilLib/Religion/Ontological.lean#L36)

Possible necessity implies necessity for every proposition exactly when
any two successors of the same world are accessible from one another.

```lean
PhilLib.Ontological.necessary_iff_euclidean {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Ontological.ToNecessary PhilLib.Frame.Euclidean
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.actual_iff_B`](../PhilLib/Religion/Ontological.lean#L45)

The actuality schema has the same frame validity as axiom B.

```lean
PhilLib.Ontological.actual_iff_B {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Ontological.ToActual PhilLib.Frame.B
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.necessary_iff_five`](../PhilLib/Religion/Ontological.lean#L49)

The necessity schema has the same frame validity as axiom 5.

```lean
PhilLib.Ontological.necessary_iff_five {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Ontological.ToNecessary PhilLib.Frame.Five
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.schemas_independent`](../PhilLib/Religion/Ontological.lean#L54)

A two-cycle, a common sink, identity, and an ordered two-point chain
witness all four combinations. All four frames have successors at every world.

```lean
PhilLib.Ontological.schemas_independent :
  PhilLib.Comparison.Independent PhilLib.Ontological.ToActual PhilLib.Ontological.ToNecessary
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.local_of_stable`](../PhilLib/Religion/Ontological.lean#L87)

Stability at every world supplies the boxed premise at any chosen world.

```lean
PhilLib.Ontological.local_of_stable {W : Type} {R : PhilLib.Relation W}
  {p : PhilLib.Intension W} (h : PhilLib.Ontological.Stable R p) :
  PhilLib.Valid (PhilLib.Ontological.StableAt R p)
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.possible_necessity`](../PhilLib/Religion/Ontological.lean#L91)

Possibility and the shared premise give possible necessity on any frame.

```lean
PhilLib.Ontological.possible_necessity {W : Type} {R : PhilLib.Relation W}
  {p : PhilLib.Intension W} {w : W} (h : PhilLib.Ontological.StableAt R p w)
  (hp : PhilLib.Diamond R p w) : PhilLib.Diamond R (PhilLib.Box R p) w
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.forward_actual`](../PhilLib/Religion/Ontological.lean#L97)

Symmetry suffices to conclude actuality from the forward possibility premise.

```lean
PhilLib.Ontological.forward_actual {W : Type} {R : PhilLib.Relation W} {p : PhilLib.Intension W}
  {w : W} (sym : PhilLib.Frame.Symmetric R) (h : PhilLib.Ontological.StableAt R p w)
  (hp : PhilLib.Diamond R p w) : p w
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.forward_necessary`](../PhilLib/Religion/Ontological.lean#L102)

Euclideanness suffices for the forward argument's necessity conclusion.

```lean
PhilLib.Ontological.forward_necessary {W : Type} {R : PhilLib.Relation W}
  {p : PhilLib.Intension W} {w : W} (eu : PhilLib.Frame.Euclidean R)
  (h : PhilLib.Ontological.StableAt R p w) (hp : PhilLib.Diamond R p w) : PhilLib.Box R p w
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.reverse_necessary`](../PhilLib/Religion/Ontological.lean#L108)

The reverse premise is the possibility of the negation. The same stability
assumption now yields necessary negation, with no separate stability assumption for negation.

```lean
PhilLib.Ontological.reverse_necessary {W : Type} {R : PhilLib.Relation W}
  {p : PhilLib.Intension W} {w : W} (eu : PhilLib.Frame.Euclidean R)
  (h : PhilLib.Ontological.StableAt R p w) (hn : PhilLib.Diamond R (fun v => ¬p v) w) :
  PhilLib.Box R (fun v => ¬p v) w
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.reverse_actual`](../PhilLib/Religion/Ontological.lean#L114)

Global stability already rules out actual truth in the presence of a possible negation.

```lean
PhilLib.Ontological.reverse_actual {W : Type} {R : PhilLib.Relation W} {p : PhilLib.Intension W}
  {w : W} (h : PhilLib.Ontological.Stable R p) (hn : PhilLib.Diamond R (fun v => ¬p v) w) : ¬p w
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.stable_forward`](../PhilLib/Religion/Ontological.lean#L120)

With global stability, seriality and symmetry already make forward possibility
equivalent to actuality, without requiring transitivity or axiom 5.

```lean
PhilLib.Ontological.stable_forward {W : Type} {R : PhilLib.Relation W} {p : PhilLib.Intension W}
  (s : PhilLib.Frame.Serial R) (sym : PhilLib.Frame.Symmetric R)
  (h : PhilLib.Ontological.Stable R p) : PhilLib.Comparison.Equivalent (PhilLib.Diamond R p) p
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.stable_reverse`](../PhilLib/Religion/Ontological.lean#L126)

On the same frames, the reverse possibility is equivalent to actual negation.

```lean
PhilLib.Ontological.stable_reverse {W : Type} {R : PhilLib.Relation W} {p : PhilLib.Intension W}
  (s : PhilLib.Frame.Serial R) (sym : PhilLib.Frame.Symmetric R)
  (h : PhilLib.Ontological.Stable R p) :
  PhilLib.Comparison.Equivalent (PhilLib.Diamond R fun v => ¬p v) fun v => ¬p v
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.forward_equivalent`](../PhilLib/Religion/Ontological.lean#L136)

On serial Euclidean frames, the local premise makes the forward possibility
equivalent to necessity at each world where the premise holds.

```lean
PhilLib.Ontological.forward_equivalent {W : Type} {R : PhilLib.Relation W}
  (s : PhilLib.Frame.Serial R) (eu : PhilLib.Frame.Euclidean R) (p : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent (fun x => PhilLib.Diamond R p x.val) fun x =>
    PhilLib.Box R p x.val
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.reverse_equivalent`](../PhilLib/Religion/Ontological.lean#L142)

On the same domain the reverse possibility is equivalent to necessary negation.

```lean
PhilLib.Ontological.reverse_equivalent {W : Type} {R : PhilLib.Relation W}
  (s : PhilLib.Frame.Serial R) (eu : PhilLib.Frame.Euclidean R) (p : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent (fun x => PhilLib.Diamond R (fun v => ¬p v) x.val) fun x =>
    PhilLib.Box R (fun v => ¬p v) x.val
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.premises_conflict`](../PhilLib/Religion/Ontological.lean#L149)

On any serial Euclidean frame the two possibility premises are separately
satisfiable but jointly impossible among stable propositions at a fixed world.

```lean
PhilLib.Ontological.premises_conflict {W : Type} {R : PhilLib.Relation W}
  (s : PhilLib.Frame.Serial R) (eu : PhilLib.Frame.Euclidean R) (w : W) :
  PhilLib.Comparison.Conflict (fun p => PhilLib.Diamond R p.val w) fun p =>
    PhilLib.Diamond R (fun v => ¬p.val v) w
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.s4_both_premises`](../PhilLib/Religion/Ontological.lean#L162)

A reflexive transitive frame can admit both possibility premises even for
a globally stable proposition. Neither direction yields its necessity verdict here.

```lean
PhilLib.Ontological.s4_both_premises :
  ∃ r,
    PhilLib.Frame.S4 r ∧
      ∃ q,
        PhilLib.Ontological.Stable r q ∧
          PhilLib.Diamond r q false ∧ PhilLib.Diamond r (fun v => ¬q v) false
```

**Axiom dependencies**  none

### [`PhilLib.Ontological.two_world_trilemma`](../PhilLib/Religion/Ontological.lean#L172)

With universal accessibility on two worlds, dropping any one of the shared
premise and the two opposed possibility premises restores consistency.

```lean
PhilLib.Ontological.two_world_trilemma :
  PhilLib.Comparison.Trilemma
    (fun p => PhilLib.Ontological.StableAt PhilLib.Ontological.universal p false)
    (fun p => PhilLib.Diamond PhilLib.Ontological.universal p false) fun p =>
    PhilLib.Diamond PhilLib.Ontological.universal (fun v => ¬p v) false
```

**Axiom dependencies**  none

## PhilLib.Science.Confirmation

[Module source](../PhilLib/Science/Confirmation.lean) · 7 theorems

### [`PhilLib.Confirmation.raises_iff`](../PhilLib/Science/Confirmation.lean#L39)

Comparing the posterior with the prior reduces to a cross-product inequality.

```lean
PhilLib.Confirmation.raises_iff :
  PhilLib.Comparison.Equivalent PhilLib.Confirmation.Raises
    PhilLib.Confirmation.PositiveAssociation
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Confirmation.favors_iff`](../PhilLib/Science/Confirmation.lean#L46)

The likelihood comparison reduces to the very same inequality.

```lean
PhilLib.Confirmation.favors_iff :
  PhilLib.Comparison.Equivalent PhilLib.Confirmation.Favors
    PhilLib.Confirmation.PositiveAssociation
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Confirmation.bayes_likelihood`](../PhilLib/Science/Confirmation.lean#L53)

Incremental Bayesian confirmation exactly matches a likelihood advantage over the complement.

```lean
PhilLib.Confirmation.bayes_likelihood :
  PhilLib.Comparison.Equivalent PhilLib.Confirmation.Raises PhilLib.Confirmation.Favors
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Confirmation.prediction_strict`](../PhilLib/Science/Confirmation.lean#L57)

Nontrivial deductive prediction is strictly stronger than positive Bayesian relevance.

```lean
PhilLib.Confirmation.prediction_strict :
  PhilLib.Comparison.Strict PhilLib.Confirmation.Predicts PhilLib.Confirmation.Raises
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Confirmation.probability_independent`](../PhilLib/Science/Confirmation.lean#L74)

Raising a probability and making it exceed one half are logically independent.

```lean
PhilLib.Confirmation.probability_independent :
  PhilLib.Comparison.Independent PhilLib.Confirmation.Raises PhilLib.Confirmation.Probable
```

**Axiom dependencies**  propext

### [`PhilLib.Confirmation.complement_conflict`](../PhilLib/Science/Confirmation.lean#L86)

The same evidence cannot raise the probabilities of both H and its complement.

```lean
PhilLib.Confirmation.complement_conflict :
  PhilLib.Comparison.Conflict PhilLib.Confirmation.Raises fun t =>
    PhilLib.Confirmation.Raises (PhilLib.Confirmation.complement t)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Confirmation.tautology_neutral`](../PhilLib/Science/Confirmation.lean#L97)

Holding the evidence fixed, a prediction with no possibility of failure need not confirm H.

```lean
PhilLib.Confirmation.tautology_neutral (t : PhilLib.Confirmation.Table) (hb : t.b = 0)
  (hd : t.d = 0) :
  ¬PhilLib.Confirmation.Raises t ∧
    ¬PhilLib.Confirmation.Raises (PhilLib.Confirmation.complement t)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

## PhilLib.Science.Identification

[Module source](../PhilLib/Science/Identification.lean) · 13 theorems

### [`PhilLib.Identification.observation_s5`](../PhilLib/Science/Identification.lean#L24)

Exact records partition the possible states into S5 information cells.

```lean
PhilLib.Identification.observation_s5 {X B : Type} (obs : X → B) :
  PhilLib.Frame.S5 (PhilLib.Identification.Indistinguishable obs)
```

**Axiom dependencies**  none

### [`PhilLib.Identification.determination_equivalent_known`](../PhilLib/Science/Identification.lean#L37)

Determination by the record coincides with knowledge of the value throughout the model.

```lean
PhilLib.Identification.determination_equivalent_known {X B C : Type} (obs : X → B) :
  PhilLib.Comparison.Equivalent (PhilLib.Determines obs) (PhilLib.Identification.Known obs)
```

**Axiom dependencies**  none

### [`PhilLib.Identification.known_equivalent_tests`](../PhilLib/Science/Identification.lean#L42)

A single-value equality predicate at each state suffices to recover knowledge from all tests.

```lean
PhilLib.Identification.known_equivalent_tests {X B C : Type} (obs : X → B) :
  PhilLib.Comparison.Equivalent (PhilLib.Identification.Known obs)
    (PhilLib.Identification.Tests obs)
```

**Axiom dependencies**  none

### [`PhilLib.Identification.known_equivalent_reconstruction`](../PhilLib/Science/Identification.lean#L52)

An observer can recover a known target using only realized observations.

```lean
PhilLib.Identification.known_equivalent_reconstruction {X B C : Type} (obs : X → B) :
  PhilLib.Comparison.Equivalent (PhilLib.Identification.Known obs) fun t =>
    ∃ f, ∀ (x : X), f ⟨obs x, ⋯⟩ = t x
```

**Axiom dependencies**  Classical.choice

### [`PhilLib.Identification.refinement_equivalent_knowledge`](../PhilLib/Science/Identification.lean#L58)

One measurement determines another exactly when it preserves everything the latter reveals.

```lean
PhilLib.Identification.refinement_equivalent_knowledge {X B C : Type} (fine : X → B) :
  PhilLib.Comparison.Equivalent (PhilLib.Determines fine) fun coarse =>
    ∀ (p : PhilLib.Intension X),
      PhilLib.Entails (PhilLib.Box (PhilLib.Identification.Indistinguishable coarse) p)
        (PhilLib.Box (PhilLib.Identification.Indistinguishable fine) p)
```

**Axiom dependencies**  none

### [`PhilLib.Identification.known_with_extra`](../PhilLib/Science/Identification.lean#L66)

Collecting extra observations preserves identification, regardless of their content.

```lean
PhilLib.Identification.known_with_extra {X B C : Type} (obs : X → B) {D : Type}
  (extra : X → D) :
  PhilLib.Comparison.Implies (PhilLib.Identification.Known obs)
    (PhilLib.Identification.Known fun x => (obs x, extra x))
```

**Axiom dependencies**  none

### [`PhilLib.Identification.direct_ignorance`](../PhilLib/Science/Identification.lean#L71)

In the direct-cause model, observations leave the forced-true outcome at false background open.

```lean
PhilLib.Identification.direct_ignorance :
  ¬PhilLib.Box (PhilLib.Identification.Indistinguishable PhilLib.Science.observe)
      (fun m => PhilLib.Science.intervene true m false = true) PhilLib.Science.direct
```

**Axiom dependencies**  none

### [`PhilLib.Identification.intervention_unknown`](../PhilLib/Science/Identification.lean#L79)

Knowing every natural observation fails to identify the intervention response in general.

```lean
PhilLib.Identification.intervention_unknown :
  ¬PhilLib.Identification.Known PhilLib.Science.observe (PhilLib.Science.intervene true)
```

**Axiom dependencies**  none

### [`PhilLib.Identification.covered_intervention_known`](../PhilLib/Science/Identification.lean#L84)

In the homogeneous class, coverage of the treatment value suffices for knowledge of the response.

```lean
PhilLib.Identification.covered_intervention_known {X U Y : Type} (x : X) :
  PhilLib.Identification.Known (fun m => PhilLib.Science.observe m.val.toModel) fun m =>
    PhilLib.Science.intervene x m.val.toModel
```

**Axiom dependencies**  Quot.sound

### [`PhilLib.Identification.experiment_strict`](../PhilLib/Science/Identification.lean#L90)

Observing the response under intervention can strictly improve information over natural records.

```lean
PhilLib.Identification.experiment_strict :
  PhilLib.Comparison.Strict (PhilLib.Identification.Known PhilLib.Science.observe)
    (PhilLib.Identification.Known fun m =>
      (PhilLib.Science.observe m, PhilLib.Science.intervene true m))
```

**Axiom dependencies**  none

### [`PhilLib.Identification.strong_equivalent_known`](../PhilLib/Science/Identification.lean#L101)

Strong supervenience lets an ideal observer recover mental values from individual physical profiles.

```lean
PhilLib.Identification.strong_equivalent_known {W I P M : Type} (physical : W → I → P) :
  PhilLib.Comparison.Equivalent (PhilLib.Supervenience.Strong physical) fun mental =>
    PhilLib.Identification.Known (fun z => physical z.fst z.snd) fun z => mental z.fst z.snd
```

**Axiom dependencies**  none

### [`PhilLib.Identification.weak_equivalent_known`](../PhilLib/Science/Identification.lean#L107)

Weak supervenience grants the same recovery when the world label is also observed.

```lean
PhilLib.Identification.weak_equivalent_known {W I P M : Type} (physical : W → I → P) :
  PhilLib.Comparison.Equivalent (PhilLib.Supervenience.Weak physical) fun mental =>
    PhilLib.Identification.Known (fun z => (z.fst, physical z.fst z.snd)) fun z =>
      mental z.fst z.snd
```

**Axiom dependencies**  none

### [`PhilLib.Identification.global_equivalent_known`](../PhilLib/Science/Identification.lean#L122)

Fixed-label global supervenience concerns knowing the whole mental distribution.

```lean
PhilLib.Identification.global_equivalent_known {W I P M : Type} (physical : W → I → P) :
  PhilLib.Comparison.Equivalent (PhilLib.Supervenience.Global physical)
    (PhilLib.Identification.Known physical)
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

## PhilLib.Science.Ravens

[Module source](../PhilLib/Science/Ravens.lean) · 23 theorems

### [`PhilLib.Ravens.contraposition`](../PhilLib/Science/Ravens.lean#L28)

The two presentations agree at every observation, regardless of its predicates.

```lean
PhilLib.Ravens.contraposition {A : Type} (h : PhilLib.Ravens.Law A) :
  PhilLib.Comparison.Equivalent h.holds h.contrapose.holds
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.invariant_implies_contrapositive`](../PhilLib/Science/Ravens.lean#L56)

Full pointwise invariance entails invariance under contraposition.

```lean
PhilLib.Ravens.invariant_implies_contrapositive {A : Type} :
  PhilLib.Comparison.Implies PhilLib.Ravens.Invariant PhilLib.Ravens.ContrapositiveInvariant
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.matching_properties`](../PhilLib/Science/Ravens.lean#L65)

Matching predicates confirm positive instances, respect contraposition and
exclude all counterexamples to the law.

```lean
PhilLib.Ravens.matching_properties {A : Type} :
  PhilLib.Ravens.Positive PhilLib.Ravens.matching ∧
    PhilLib.Ravens.ContrapositiveInvariant PhilLib.Ravens.matching ∧
      PhilLib.Ravens.ExcludesCounterexamples PhilLib.Ravens.matching
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.support_of_neither`](../PhilLib/Science/Ravens.lean#L76)

The positive clause and contraposition alone force support if neither predicate holds.

```lean
PhilLib.Ravens.support_of_neither {A : Type} {r : PhilLib.Ravens.Rule A}
  (pos : PhilLib.Ravens.Positive r) (inv : PhilLib.Ravens.ContrapositiveInvariant r)
  (h : PhilLib.Ravens.Law A) (x : A) (ha : ¬h.antecedent x) (hb : ¬h.consequent x) : r h x
```

**Axiom dependencies**  none

### [`PhilLib.Ravens.matching_least`](../PhilLib/Science/Ravens.lean#L83)

Matching is the least support rule satisfying the positive clause and
contraposition invariance, with respect to inclusion of support judgments.

```lean
PhilLib.Ravens.matching_least {A : Type} {r : PhilLib.Ravens.Rule A}
  (pos : PhilLib.Ravens.Positive r) (inv : PhilLib.Ravens.ContrapositiveInvariant r)
  (h : PhilLib.Ravens.Law A) : PhilLib.Comparison.Implies (PhilLib.Ravens.matching h) (r h)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.contrapositive_support`](../PhilLib/Science/Ravens.lean#L91)

Full invariance gives the same support for observations satisfying neither predicate.

```lean
PhilLib.Ravens.contrapositive_support {A : Type} {r : PhilLib.Ravens.Rule A}
  (pos : PhilLib.Ravens.Positive r) (inv : PhilLib.Ravens.Invariant r)
  (h : PhilLib.Ravens.Law A) (x : A) (ha : ¬h.antecedent x) (hb : ¬h.consequent x) : r h x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.support_of_satisfaction`](../PhilLib/Science/Ravens.lean#L98)

If arbitrary predicate presentations are admissible, the equivalent
presentation with a universally true antecedent forces support at every satisfying observation.

```lean
PhilLib.Ravens.support_of_satisfaction {A : Type} {r : PhilLib.Ravens.Rule A}
  (pos : PhilLib.Ravens.Positive r) (inv : PhilLib.Ravens.Invariant r)
  (h : PhilLib.Ravens.Law A) (x : A) (hx : h.holds x) : r h x
```

**Axiom dependencies**  none

### [`PhilLib.Ravens.invariance_strict`](../PhilLib/Science/Ravens.lean#L107)

Full invariance is strictly stronger on any inhabited observation type.
Matching rejects a law with a false antecedent and a true consequent.

```lean
PhilLib.Ravens.invariance_strict {A : Type} (x : A) :
  PhilLib.Comparison.Strict PhilLib.Ravens.Invariant PhilLib.Ravens.ContrapositiveInvariant
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.material_characterization`](../PhilLib/Science/Ravens.lean#L117)

With counterexamples excluded, positive instances and equivalence invariance
jointly characterize the rule that supports a law exactly where it is satisfied.

```lean
PhilLib.Ravens.material_characterization {A : Type} :
  PhilLib.Comparison.Equivalent
    (fun r =>
      PhilLib.Ravens.Positive r ∧
        PhilLib.Ravens.Invariant r ∧ PhilLib.Ravens.ExcludesCounterexamples r)
    fun r => ∀ (h : PhilLib.Ravens.Law A), PhilLib.Comparison.Equivalent (r h) h.holds
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.pointwise_trilemma`](../PhilLib/Science/Ravens.lean#L131)

Under pointwise invariance any object outside the antecedent suffices for the trilemma.

```lean
PhilLib.Ravens.pointwise_trilemma {A : Type} (h : PhilLib.Ravens.Law A) (x : A)
  (ha : ¬h.antecedent x) :
  PhilLib.Comparison.Trilemma PhilLib.Ravens.Positive PhilLib.Ravens.Invariant
    (PhilLib.Ravens.Irrelevant h)
```

**Axiom dependencies**  none

### [`PhilLib.Ravens.pointwise_trilemma_iff`](../PhilLib/Science/Ravens.lean#L143)

The pointwise trilemma occurs exactly when some object falls outside the antecedent.

```lean
PhilLib.Ravens.pointwise_trilemma_iff {A : Type} :
  PhilLib.Comparison.Equivalent
    (fun h =>
      PhilLib.Comparison.Trilemma PhilLib.Ravens.Positive PhilLib.Ravens.Invariant
        (PhilLib.Ravens.Irrelevant h))
    fun h => ∃ x, ¬h.antecedent x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.contraposition_trilemma`](../PhilLib/Science/Ravens.lean#L157)

An object satisfying neither predicate suffices even with only contraposition invariance.
Each pair of principles has a concrete support rule.

```lean
PhilLib.Ravens.contraposition_trilemma {A : Type} (h : PhilLib.Ravens.Law A) (x : A)
  (ha : ¬h.antecedent x) (hb : ¬h.consequent x) :
  PhilLib.Comparison.Trilemma PhilLib.Ravens.Positive PhilLib.Ravens.ContrapositiveInvariant
    (PhilLib.Ravens.Irrelevant h)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.contraposition_trilemma_iff`](../PhilLib/Science/Ravens.lean#L168)

The weaker trilemma occurs exactly when some observation satisfies neither predicate.
Otherwise matching itself also respects irrelevance for the designated law.

```lean
PhilLib.Ravens.contraposition_trilemma_iff {A : Type} :
  PhilLib.Comparison.Equivalent
    (fun h =>
      PhilLib.Comparison.Trilemma PhilLib.Ravens.Positive PhilLib.Ravens.ContrapositiveInvariant
        (PhilLib.Ravens.Irrelevant h))
    fun h => ∃ x, ¬h.antecedent x ∧ ¬h.consequent x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.trilemma_strict`](../PhilLib/Science/Ravens.lean#L183)

On an inhabited observation type, more laws give rise to the trilemma under
full invariance. A universally true consequent separates the two cases.

```lean
PhilLib.Ravens.trilemma_strict {A : Type} (x : A) :
  PhilLib.Comparison.Strict
    (fun h =>
      PhilLib.Comparison.Trilemma PhilLib.Ravens.Positive PhilLib.Ravens.ContrapositiveInvariant
        (PhilLib.Ravens.Irrelevant h))
    fun h =>
    PhilLib.Comparison.Trilemma PhilLib.Ravens.Positive PhilLib.Ravens.Invariant
      (PhilLib.Ravens.Irrelevant h)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.hempel_trilemma`](../PhilLib/Science/Ravens.lean#L199)

Hempel's case also gives the trilemma under the stronger pointwise principle.

```lean
PhilLib.Ravens.hempel_trilemma {A : Type} (h : PhilLib.Ravens.Law A) (x : A)
  (ha : ¬h.antecedent x) (hb : ¬h.consequent x) :
  PhilLib.Comparison.Trilemma PhilLib.Ravens.Positive PhilLib.Ravens.Invariant
    (PhilLib.Ravens.Irrelevant h)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.white_shoe_conflict`](../PhilLib/Science/Ravens.lean#L215)

The white shoe makes the general three-way conflict concrete.

```lean
PhilLib.Ravens.white_shoe_conflict :
  PhilLib.Comparison.Conflict (fun r => PhilLib.Ravens.Positive r ∧ PhilLib.Ravens.Invariant r)
    (PhilLib.Ravens.Irrelevant PhilLib.Ravens.ravensBlack)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.black_shoe_support`](../PhilLib/Science/Ravens.lean#L222)

A black shoe does not positively instantiate the contrapositive. The stronger
assumption allowing arbitrary equivalent reformulations still yields support.

```lean
PhilLib.Ravens.black_shoe_support {r : PhilLib.Ravens.Rule PhilLib.Ravens.Observation}
  (pos : PhilLib.Ravens.Positive r) (inv : PhilLib.Ravens.Invariant r) :
  r PhilLib.Ravens.ravensBlack PhilLib.Ravens.Observation.blackShoe
```

**Axiom dependencies**  none

### [`PhilLib.Ravens.cells_realized`](../PhilLib/Science/Ravens.lean#L237)

Each of the four hypothesis-evidence cells has a witness. The unobserved
second object can falsify the law in a world where the first object is a white shoe.

```lean
PhilLib.Ravens.cells_realized (h e : Bool) :
  ∃ w, (PhilLib.Ravens.Hypothesis w ↔ h = true) ∧ (PhilLib.Ravens.Evidence w ↔ e = true)
```

**Axiom dependencies**  propext

### [`PhilLib.Ravens.all_admissible`](../PhilLib/Science/Ravens.lean#L256)

Every admissible Bayesian table in the library can be realized here by
giving each cell's witness the specified multiplicity.

```lean
PhilLib.Ravens.all_admissible (t : PhilLib.Confirmation.Table) : PhilLib.Ravens.Admissible t
```

**Axiom dependencies**  propext

### [`PhilLib.Ravens.opposed_updates`](../PhilLib/Science/Ravens.lean#L260)

Changing the background counts can make the same white-shoe evidence
favor either the hypothesis or its complement, but never both on the same table.

```lean
PhilLib.Ravens.opposed_updates :
  PhilLib.Comparison.Conflict
    (fun t => PhilLib.Ravens.Admissible t ∧ PhilLib.Confirmation.Raises t) fun t =>
    PhilLib.Ravens.Admissible t ∧
      PhilLib.Confirmation.Raises (PhilLib.Confirmation.complement t)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.neutral_update`](../PhilLib/Science/Ravens.lean#L269)

A balanced table leaves the hypothesis and its complement unchanged, even
though observing a white shoe is contingent in the sample space.

```lean
PhilLib.Ravens.neutral_update :
  ∃ t,
    PhilLib.Ravens.Admissible t ∧
      0 < t.b + t.d ∧
        ¬PhilLib.Confirmation.Raises t ∧
          ¬PhilLib.Confirmation.Raises (PhilLib.Confirmation.complement t)
```

**Axiom dependencies**  propext

### [`PhilLib.Ravens.compatibility_iff_raises`](../PhilLib/Science/Ravens.lean#L281)

An invariant rule satisfying Nicod's positive clause can match the Bayesian
verdict on this case exactly for those tables where the evidence raises probability.

```lean
PhilLib.Ravens.compatibility_iff_raises :
  PhilLib.Comparison.Equivalent
    (fun t =>
      PhilLib.Comparison.Compatible
        (fun r => PhilLib.Ravens.Positive r ∧ PhilLib.Ravens.Invariant r)
        (PhilLib.Ravens.Agrees t))
    PhilLib.Confirmation.Raises
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### [`PhilLib.Ravens.nonraising_conflict`](../PhilLib/Science/Ravens.lean#L296)

When the white shoe fails to raise probability the disagreement is genuine.
The rule giving no positive support realizes the local Bayesian judgment.

```lean
PhilLib.Ravens.nonraising_conflict (t : PhilLib.Confirmation.Table)
  (hn : ¬PhilLib.Confirmation.Raises t) :
  PhilLib.Comparison.Conflict (fun r => PhilLib.Ravens.Positive r ∧ PhilLib.Ravens.Invariant r)
    (PhilLib.Ravens.Agrees t)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound
