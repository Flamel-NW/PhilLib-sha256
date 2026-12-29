# Theory comparisons

204 checked results. [Open the offline explorer](Explorer.html) after downloading the repository. [See all theorems](Theorems.md).

These entries have a comparison predicate as their conclusion. Open each proof to check the carrier, extra hypotheses, and direction. A ranking reversal is weaker than inconsistency.

- [Strict](#strict) (39)
- [Equivalent](#equivalent) (101)
- [Conflict](#conflict) (16)
- [Trilemma](#trilemma) (8)
- [Independent](#independent) (12)
- [Separates](#separates) (6)
- [Implies](#implies) (14)
- [Reversal](#reversal) (8)

## Strict

P implies Q, P is realizable, and some Q fails P.

### [`PhilLib.Abstraction.strict_criteria`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L62)

With two distinct individuals, coextension is strictly finer than equinumerosity.

```lean
PhilLib.Abstraction.strict_criteria {D : Type} {a b : D} (hab : a ≠ b) :
  PhilLib.Comparison.Strict (fun fg => PhilLib.Abstraction.Coextensive fg.fst fg.snd) fun fg =>
    PhilLib.Abstraction.Equinumerous fg.fst fg.snd
```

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

### [`PhilLib.Causation.Examples.butFor_strict_contingent`](../PhilLib/Metaphysics/Causation.lean#L160)

Simple dependence strictly implies contingency-based difference making.

```lean
PhilLib.Causation.Examples.butFor_strict_contingent :
  PhilLib.Comparison.Strict PhilLib.Causation.ButFor PhilLib.Causation.Contingent
```

### [`PhilLib.Confirmation.prediction_strict`](../PhilLib/Science/Confirmation.lean#L57)

Nontrivial deductive prediction is strictly stronger than positive Bayesian relevance.

```lean
PhilLib.Confirmation.prediction_strict :
  PhilLib.Comparison.Strict PhilLib.Confirmation.Predicts PhilLib.Confirmation.Raises
```

### [`PhilLib.Counterfactual.ThreeWorlds.ranked_to_material`](../PhilLib/Logic/Conditionals.lean#L107)

A false but possible antecedent separates material from ranked implication.

```lean
PhilLib.Counterfactual.ThreeWorlds.ranked_to_material :
  PhilLib.Comparison.Strict
    (PhilLib.Counterfactual.Ranked PhilLib.Counterfactual.ThreeWorlds.distance)
    PhilLib.Counterfactual.Material
```

### [`PhilLib.Counterfactual.ThreeWorlds.strict_to_material`](../PhilLib/Logic/Conditionals.lean#L114)

The two strict comparisons compose across the same domain of cases.

```lean
PhilLib.Counterfactual.ThreeWorlds.strict_to_material :
  PhilLib.Comparison.Strict PhilLib.Counterfactual.Universal PhilLib.Counterfactual.Material
```

### [`PhilLib.Counterfactual.ThreeWorlds.strict_to_ranked`](../PhilLib/Logic/Conditionals.lean#L98)

A true antecedent and a contingent actual truth separate ranked from strict implication.

```lean
PhilLib.Counterfactual.ThreeWorlds.strict_to_ranked :
  PhilLib.Comparison.Strict PhilLib.Counterfactual.Universal
    (PhilLib.Counterfactual.Ranked PhilLib.Counterfactual.ThreeWorlds.distance)
```

### [`PhilLib.Deontic.ability_strict`](../PhilLib/Ethics/Dilemmas.lean#L51)

On two worlds a serial ideal relation can fail the ability principle.

```lean
PhilLib.Deontic.ability_strict :
  PhilLib.Comparison.Strict (PhilLib.Deontic.OughtImpliesCan Eq) PhilLib.Frame.Serial
```

### [`PhilLib.Distribution.maximin_leximin`](../PhilLib/Ethics/Distribution.lean#L54)

Leximin preserves all strict maximin comparisons and breaks some ties.

```lean
PhilLib.Distribution.maximin_leximin :
  PhilLib.Comparison.Strict (PhilLib.Distribution.prefers PhilLib.Distribution.Maximin)
    (PhilLib.Distribution.prefers PhilLib.Distribution.Leximin)
```

### [`PhilLib.Distribution.pareto_leximin`](../PhilLib/Ethics/Distribution.lean#L46)

A Pareto improvement increases the minimum or, with the minimum fixed, the
maximum. The converse fails because leximin permits a cost to the better-off.

```lean
PhilLib.Distribution.pareto_leximin :
  PhilLib.Comparison.Strict (PhilLib.Distribution.prefers PhilLib.Distribution.Pareto)
    (PhilLib.Distribution.prefers PhilLib.Distribution.Leximin)
```

### [`PhilLib.Distribution.pareto_total`](../PhilLib/Ethics/Distribution.lean#L37)

Every Pareto improvement raises total welfare. A higher total can leave
one person worse off.

```lean
PhilLib.Distribution.pareto_total :
  PhilLib.Comparison.Strict (PhilLib.Distribution.prefers PhilLib.Distribution.Pareto)
    (PhilLib.Distribution.prefers PhilLib.Distribution.Total)
```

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

### [`PhilLib.Identification.experiment_strict`](../PhilLib/Science/Identification.lean#L90)

Observing the response under intervention can strictly improve information over natural records.

```lean
PhilLib.Identification.experiment_strict :
  PhilLib.Comparison.Strict (PhilLib.Identification.Known PhilLib.Science.observe)
    (PhilLib.Identification.Known fun m =>
      (PhilLib.Science.observe m, PhilLib.Science.intervene true m))
```

### [`PhilLib.Identity.Spheres.pii_strict_leibniz`](../PhilLib/Metaphysics/Identity.lean#L133)

The converse of Leibniz's Law imposes a strictly stronger condition on property families.

```lean
PhilLib.Identity.Spheres.pii_strict_leibniz :
  PhilLib.Comparison.Strict PhilLib.Identity.PII PhilLib.Identity.Leibniz
```

### [`PhilLib.Interactions.s5_kd45`](../PhilLib/Logic/Interactions.lean#L59)

Consistent introspective belief does not require all of the S5 knowledge conditions.

```lean
PhilLib.Interactions.s5_kd45 :
  PhilLib.Comparison.Strict PhilLib.Frame.S5 PhilLib.Epistemology.KD45
```

### [`PhilLib.Interactions.s5_s4`](../PhilLib/Logic/Interactions.lean#L54)

S5 is strictly stronger than S4 at the level of two-world frames.

```lean
PhilLib.Interactions.s5_s4 : PhilLib.Comparison.Strict PhilLib.Frame.S5 PhilLib.Frame.S4
```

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

### [`PhilLib.ManyValued.fde_strict_k3`](../PhilLib/Logic/ManyValued.lean#L197)

Every FDE inference survives in K3, which additionally validates explosion.

```lean
PhilLib.ManyValued.fde_strict_k3 :
  PhilLib.Comparison.Strict (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.fde)
    (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.k3)
```

### [`PhilLib.ManyValued.fde_strict_lp`](../PhilLib/Logic/ManyValued.lean#L203)

Every FDE inference survives in LP, which additionally validates excluded middle.

```lean
PhilLib.ManyValued.fde_strict_lp :
  PhilLib.Comparison.Strict (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.fde)
    (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.lp)
```

### [`PhilLib.ManyValued.k3_strict_classical`](../PhilLib/Logic/ManyValued.lean#L209)

Classical consequence extends K3 strictly by validating excluded middle.

```lean
PhilLib.ManyValued.k3_strict_classical :
  PhilLib.Comparison.Strict (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.k3)
    (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.classical)
```

### [`PhilLib.ManyValued.lp_strict_classical`](../PhilLib/Logic/ManyValued.lean#L215)

Classical consequence extends LP strictly by validating explosion.

```lean
PhilLib.ManyValued.lp_strict_classical :
  PhilLib.Comparison.Strict (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.lp)
    (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.classical)
```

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

### [`PhilLib.Mereology.Regions.wellFounded_strict_atomic`](../PhilLib/Metaphysics/Atomism.lean#L162)

Even under strong supplementation, well-foundedness is strictly stronger than atomism.

```lean
PhilLib.Mereology.Regions.wellFounded_strict_atomic :
  PhilLib.Comparison.Strict (fun r => WellFounded (PhilLib.Mereology.Proper r.val)) fun r =>
    PhilLib.Mereology.Atomic r.val
```

### [`PhilLib.Newcomb.two_box_implication`](../PhilLib/Decision/Newcomb.lean#L192)

On admissible problems, an evidential preference for both boxes entails
the causal preference. Predictors at chance and at 90 percent witness strictness.

```lean
PhilLib.Newcomb.two_box_implication :
  PhilLib.Comparison.Strict
    (fun p => PhilLib.Newcomb.EDT p PhilLib.Newcomb.Act.two PhilLib.Newcomb.Act.one) fun p =>
    PhilLib.Newcomb.CDT p PhilLib.Newcomb.Act.two PhilLib.Newcomb.Act.one
```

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

### [`PhilLib.PersonalIdentity.memory_strict`](../PhilLib/Metaphysics/PersonalIdentity.lean#L69)

In a three-stage memory example, the adult remembers the intermediate
stage and the intermediate stage remembers childhood. The adult need not remember childhood.

```lean
PhilLib.PersonalIdentity.memory_strict :
  PhilLib.Comparison.Strict (PhilLib.PersonalIdentity.Pairs fun i j => j = i + 1)
    (PhilLib.PersonalIdentity.Pairs (PhilLib.PersonalIdentity.Continuous fun i j => j = i + 1))
```

### [`PhilLib.Population.larger_critical_total`](../PhilLib/Ethics/Population.lean#L90)

A positive critical level strictly strengthens the total-welfare test
when the proposed population is larger. An addition at the threshold separates them.

```lean
PhilLib.Population.larger_critical_total (c : Nat) (hc : 0 < c) :
  PhilLib.Comparison.Strict (fun p => PhilLib.Population.Critical c p.val.fst p.val.snd)
    fun p => PhilLib.Population.Total p.val.fst p.val.snd
```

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

### [`PhilLib.Ravens.invariance_strict`](../PhilLib/Science/Ravens.lean#L107)

Full invariance is strictly stronger on any inhabited observation type.
Matching rejects a law with a false antecedent and a true consequent.

```lean
PhilLib.Ravens.invariance_strict {A : Type} (x : A) :
  PhilLib.Comparison.Strict PhilLib.Ravens.Invariant PhilLib.Ravens.ContrapositiveInvariant
```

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

### [`PhilLib.Supervenience.Profile.individual_strict_invariant`](../PhilLib/Mind/Global.lean#L165)

Strong individual supervenience strictly implies preservation under all physical isomorphisms.

```lean
PhilLib.Supervenience.Profile.individual_strict_invariant :
  PhilLib.Comparison.Strict PhilLib.Supervenience.Profile.individual
    PhilLib.Supervenience.Profile.invariant
```

### [`PhilLib.Supervenience.Profile.individual_strict_joint`](../PhilLib/Mind/Global.lean#L175)

Even the conjunction of weak and fixed-label global supervenience falls short of strong.

```lean
PhilLib.Supervenience.Profile.individual_strict_joint :
  PhilLib.Comparison.Strict PhilLib.Supervenience.Profile.individual
    PhilLib.Supervenience.Profile.joint
```

### [`PhilLib.Supervenience.Profile.invariant_strict_joint`](../PhilLib/Mind/Global.lean#L170)

Isomorphism preservation strictly implies weak and fixed-label global supervenience together.

```lean
PhilLib.Supervenience.Profile.invariant_strict_joint :
  PhilLib.Comparison.Strict PhilLib.Supervenience.Profile.invariant
    PhilLib.Supervenience.Profile.joint
```

### [`PhilLib.Supervenience.Profile.invariant_strict_shared`](../PhilLib/Mind/Global.lean#L179)

Identity witnesses a joint matching, while exchanging physical duplicates can change mental labels.

```lean
PhilLib.Supervenience.Profile.invariant_strict_shared :
  PhilLib.Comparison.Strict PhilLib.Supervenience.Profile.invariant
    PhilLib.Supervenience.Profile.shared
```

### [`PhilLib.Supervenience.Profile.shared_strict_separate`](../PhilLib/Mind/Global.lean#L188)

A physical swap and a mental identity match separately but cannot work as a single matching.

```lean
PhilLib.Supervenience.Profile.shared_strict_separate :
  PhilLib.Comparison.Strict PhilLib.Supervenience.Profile.shared
    PhilLib.Supervenience.Profile.separate
```

### [`PhilLib.Time.Examples.determinacy_strict_excludedMiddle`](../PhilLib/Logic/Time.lean#L273)

Excluded middle on each history is strictly weaker than determinacy across histories.

```lean
PhilLib.Time.Examples.determinacy_strict_excludedMiddle :
  PhilLib.Comparison.Strict PhilLib.Time.Determinate PhilLib.Time.ExcludedMiddle
```

### [`PhilLib.Time.Examples.inevitable_strict_possible`](../PhilLib/Logic/Time.lean#L281)

On the fork, a possible event may fail to occur on another history.

```lean
PhilLib.Time.Examples.inevitable_strict_possible :
  PhilLib.Comparison.Strict (PhilLib.Time.Inevitable PhilLib.Time.Examples.fork)
    (PhilLib.Time.Possible PhilLib.Time.Examples.fork)
```

### [`PhilLib.Time.Examples.shared_strict_inevitable`](../PhilLib/Logic/Time.lean#L288)

Every history can contain an occurrence while no single node is common to all.
The linear cone supplies a positive witness for the stronger condition.

```lean
PhilLib.Time.Examples.shared_strict_inevitable :
  PhilLib.Comparison.Strict (fun z => PhilLib.Time.Shared z.fst z.snd) fun z =>
    PhilLib.Time.Inevitable z.fst z.snd
```

### [`PhilLib.Vagueness.disjunction_strict`](../PhilLib/Language/Vagueness.lean#L59)

Combining support compositionally is strictly stronger than supertruth for disjunctions.

```lean
PhilLib.Vagueness.disjunction_strict :
  PhilLib.Comparison.Strict PhilLib.Vagueness.KleeneOr PhilLib.Vagueness.SuperOr
```

## Equivalent

P and Q agree on every admissible model.

### [`PhilLib.Agreement.common_iff_all_levels`](../PhilLib/Epistemology/Agreement.lean#L167)

The closed-event characterization is equivalent to truth at every finite
depth of mutual knowledge, including depth zero.

```lean
PhilLib.Agreement.common_iff_all_levels {W : Type} (A B : PhilLib.Agreement.Partition W)
  (p : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent (PhilLib.Agreement.Common A B p) fun x =>
    ∀ (n : Nat), PhilLib.Agreement.level A B p n x
```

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

### [`PhilLib.BeliefRevision.consistent_iff`](../PhilLib/Epistemology/BeliefRevision.lean#L119)

Ranked revision preserves consistency exactly for satisfiable inputs.

```lean
PhilLib.BeliefRevision.consistent_iff {W : Type} (r : W → W → Nat) (w : W) :
  PhilLib.Comparison.Equivalent (fun p => ∃ v, PhilLib.BeliefRevision.revise r w p v) fun p =>
    ∃ v, p v
```

### [`PhilLib.BeliefRevision.decisive_iff_no_ties`](../PhilLib/Epistemology/BeliefRevision.lean#L299)

Every revised state decides each proposition precisely when distinct worlds
never tie. This is conditional excluded middle under the ranked interpretation.

```lean
PhilLib.BeliefRevision.decisive_iff_no_ties {W : Type} (w : W) :
  PhilLib.Comparison.Equivalent
    (fun rank => PhilLib.BeliefRevision.Decisive (PhilLib.BeliefRevision.revise rank w))
    fun rank => ∀ (u v : W), rank w u = rank w v → u = v
```

### [`PhilLib.BeliefRevision.factoring_iff_supplementary`](../PhilLib/Epistemology/BeliefRevision.lean#L211)

In the full predicate semantics, disjunctive factoring is equivalent to
superexpansion and subexpansion together, given success and consistency preservation.

```lean
PhilLib.BeliefRevision.factoring_iff_supplementary {W : Type} :
  PhilLib.Comparison.Equivalent (fun R => PhilLib.BeliefRevision.DisjunctiveFactoring R.val)
    fun R => PhilLib.BeliefRevision.Supplementary R.val
```

### [`PhilLib.BeliefRevision.harper_acceptance`](../PhilLib/Epistemology/BeliefRevision.lean#L38)

Acceptance after Harper contraction is the intersection of the two sets of commitments.

```lean
PhilLib.BeliefRevision.harper_acceptance {W : Type} (B : PhilLib.Intension W)
  (R : PhilLib.BeliefRevision.Change W) (p : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent (PhilLib.Entails (PhilLib.BeliefRevision.harper B R p)) fun q =>
    PhilLib.Entails B q ∧ PhilLib.Entails (R (PhilLib.BeliefRevision.complement p)) q
```

### [`PhilLib.BeliefRevision.harper_levi_iff`](../PhilLib/Epistemology/BeliefRevision.lean#L79)

Converting contraction to revision and back preserves precisely the operators
that lose commitments only and recover the old commitments upon re-expansion.

```lean
PhilLib.BeliefRevision.harper_levi_iff {W : Type} (B : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent
    (fun C => PhilLib.BeliefRevision.harper B (PhilLib.BeliefRevision.levi C) = C) fun C =>
    PhilLib.BeliefRevision.ContractionInclusion B C ∧ PhilLib.BeliefRevision.Recovery B C
```

### [`PhilLib.BeliefRevision.levi_harper_iff`](../PhilLib/Epistemology/BeliefRevision.lean#L50)

Converting revision to contraction and back preserves precisely successful,
inclusion-respecting revision operators. No rank assumptions are needed.

```lean
PhilLib.BeliefRevision.levi_harper_iff {W : Type} (B : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent
    (fun R => PhilLib.BeliefRevision.levi (PhilLib.BeliefRevision.harper B R) = R) fun R =>
    PhilLib.BeliefRevision.Success R ∧ PhilLib.BeliefRevision.RevisionInclusion B R
```

### [`PhilLib.BeliefRevision.monotone_iff_flat`](../PhilLib/Epistemology/BeliefRevision.lean#L285)

Monotonicity in the input holds precisely when all alternatives tie.
Singleton inputs expose every world that a nonconstant ranking would discard.

```lean
PhilLib.BeliefRevision.monotone_iff_flat {W : Type} (w : W) :
  PhilLib.Comparison.Equivalent
    (fun rank => PhilLib.BeliefRevision.MonotoneInputs (PhilLib.BeliefRevision.revise rank w))
    fun rank => ∀ (u v : W), rank w u = rank w v
```

### [`PhilLib.BeliefRevision.vacuity`](../PhilLib/Epistemology/BeliefRevision.lean#L149)

Revision by an input compatible with the prior agrees with simple expansion.

```lean
PhilLib.BeliefRevision.vacuity {W : Type} (r : W → W → Nat) (w : W) (p : PhilLib.Intension W)
  (live : ∃ v, PhilLib.BeliefRevision.expand (PhilLib.BeliefRevision.prior r w) p v) :
  PhilLib.Comparison.Equivalent
    (PhilLib.BeliefRevision.expand (PhilLib.BeliefRevision.prior r w) p)
    (PhilLib.BeliefRevision.revise r w p)
```

### [`PhilLib.Causation.butFor_equivalent_intervention`](../PhilLib/Metaphysics/Causation.lean#L48)

The observational record and one intervention at the actual background test dependence.

```lean
PhilLib.Causation.butFor_equivalent_intervention :
  PhilLib.Comparison.Equivalent PhilLib.Causation.ButFor fun s =>
    PhilLib.Science.observe (PhilLib.Causation.asModel s) s.z = (true, true) ∧
      PhilLib.Science.intervene false (PhilLib.Causation.asModel s) s.z = false
```

### [`PhilLib.Confirmation.bayes_likelihood`](../PhilLib/Science/Confirmation.lean#L53)

Incremental Bayesian confirmation exactly matches a likelihood advantage over the complement.

```lean
PhilLib.Confirmation.bayes_likelihood :
  PhilLib.Comparison.Equivalent PhilLib.Confirmation.Raises PhilLib.Confirmation.Favors
```

### [`PhilLib.Confirmation.favors_iff`](../PhilLib/Science/Confirmation.lean#L46)

The likelihood comparison reduces to the very same inequality.

```lean
PhilLib.Confirmation.favors_iff :
  PhilLib.Comparison.Equivalent PhilLib.Confirmation.Favors
    PhilLib.Confirmation.PositiveAssociation
```

### [`PhilLib.Confirmation.raises_iff`](../PhilLib/Science/Confirmation.lean#L39)

Comparing the posterior with the prior reduces to a cross-product inequality.

```lean
PhilLib.Confirmation.raises_iff :
  PhilLib.Comparison.Equivalent PhilLib.Confirmation.Raises
    PhilLib.Confirmation.PositiveAssociation
```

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

### [`PhilLib.Deontic.ability_iff`](../PhilLib/Ethics/Dilemmas.lean#L25)

The obligation-to-ability principle holds exactly when each world has a feasible ideal successor.

```lean
PhilLib.Deontic.ability_iff {W : Type} (feasible : PhilLib.Relation W) :
  PhilLib.Comparison.Equivalent (PhilLib.Deontic.OughtImpliesCan feasible)
    (PhilLib.Deontic.SharedSuccessor feasible)
```

### [`PhilLib.Deontic.actual_only`](../PhilLib/Ethics/Dilemmas.lean#L40)

With only the present world feasible, the ability principle strengthens seriality to reflexivity.

```lean
PhilLib.Deontic.actual_only {W : Type} :
  PhilLib.Comparison.Equivalent (PhilLib.Deontic.OughtImpliesCan Eq) PhilLib.Frame.Reflexive
```

### [`PhilLib.Deontic.box_dilemma_iff`](../PhilLib/Ethics/Dilemmas.lean#L86)

A normal box can generate a dilemma only by vacuity. Two distinct worlds
are also needed for the obligations to be individually realizable.

```lean
PhilLib.Deontic.box_dilemma_iff {W : Type} (w : W) :
  PhilLib.Comparison.Equivalent (fun r => PhilLib.Deontic.Dilemma fun p => PhilLib.Box r p w)
    fun r => (¬∃ v, r w v) ∧ ∃ a b, a ≠ b
```

### [`PhilLib.Deontic.single_relation`](../PhilLib/Ethics/Dilemmas.lean#L35)

When ideality and feasibility coincide, ought-implies-can is exactly seriality.

```lean
PhilLib.Deontic.single_relation {W : Type} :
  PhilLib.Comparison.Equivalent (fun r => PhilLib.Deontic.OughtImpliesCan r r)
    PhilLib.Frame.Serial
```

### [`PhilLib.Distribution.diminishing_iff_transfers`](../PhilLib/Ethics/Distribution.lean#L123)

For increasing scores, strictly decreasing increments characterize the
additive rules that favor every rank-preserving one-unit transfer.

```lean
PhilLib.Distribution.diminishing_iff_transfers (n : Nat) :
  PhilLib.Comparison.Equivalent (fun f => PhilLib.Distribution.Diminishing n f.val) fun f =>
    PhilLib.Distribution.UnitTransfers n (PhilLib.Distribution.Additive f.val)
```

### [`PhilLib.Distribution.fixed_sum`](../PhilLib/Ethics/Distribution.lean#L66)

With fixed total welfare, the minimum fixes the maximum, so the two rules agree.

```lean
PhilLib.Distribution.fixed_sum :
  PhilLib.Comparison.Equivalent
    (fun p => PhilLib.Distribution.prefers PhilLib.Distribution.Maximin p.val) fun p =>
    PhilLib.Distribution.prefers PhilLib.Distribution.Leximin p.val
```

### [`PhilLib.Epistemology.s5_iff_factive_kd45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L63)

Factivity is exactly the missing condition for KD45 to give S5.

```lean
PhilLib.Epistemology.s5_iff_factive_kd45 {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Frame.S5 fun r =>
    PhilLib.Epistemology.KD45 r ∧ PhilLib.Frame.T r
```

### [`PhilLib.Identification.determination_equivalent_known`](../PhilLib/Science/Identification.lean#L37)

Determination by the record coincides with knowledge of the value throughout the model.

```lean
PhilLib.Identification.determination_equivalent_known {X B C : Type} (obs : X → B) :
  PhilLib.Comparison.Equivalent (PhilLib.Determines obs) (PhilLib.Identification.Known obs)
```

### [`PhilLib.Identification.global_equivalent_known`](../PhilLib/Science/Identification.lean#L122)

Fixed-label global supervenience concerns knowing the whole mental distribution.

```lean
PhilLib.Identification.global_equivalent_known {W I P M : Type} (physical : W → I → P) :
  PhilLib.Comparison.Equivalent (PhilLib.Supervenience.Global physical)
    (PhilLib.Identification.Known physical)
```

### [`PhilLib.Identification.known_equivalent_reconstruction`](../PhilLib/Science/Identification.lean#L52)

An observer can recover a known target using only realized observations.

```lean
PhilLib.Identification.known_equivalent_reconstruction {X B C : Type} (obs : X → B) :
  PhilLib.Comparison.Equivalent (PhilLib.Identification.Known obs) fun t =>
    ∃ f, ∀ (x : X), f ⟨obs x, ⋯⟩ = t x
```

### [`PhilLib.Identification.known_equivalent_tests`](../PhilLib/Science/Identification.lean#L42)

A single-value equality predicate at each state suffices to recover knowledge from all tests.

```lean
PhilLib.Identification.known_equivalent_tests {X B C : Type} (obs : X → B) :
  PhilLib.Comparison.Equivalent (PhilLib.Identification.Known obs)
    (PhilLib.Identification.Tests obs)
```

### [`PhilLib.Identification.refinement_equivalent_knowledge`](../PhilLib/Science/Identification.lean#L58)

One measurement determines another exactly when it preserves everything the latter reveals.

```lean
PhilLib.Identification.refinement_equivalent_knowledge {X B C : Type} (fine : X → B) :
  PhilLib.Comparison.Equivalent (PhilLib.Determines fine) fun coarse =>
    ∀ (p : PhilLib.Intension X),
      PhilLib.Entails (PhilLib.Box (PhilLib.Identification.Indistinguishable coarse) p)
        (PhilLib.Box (PhilLib.Identification.Indistinguishable fine) p)
```

### [`PhilLib.Identification.strong_equivalent_known`](../PhilLib/Science/Identification.lean#L101)

Strong supervenience lets an ideal observer recover mental values from individual physical profiles.

```lean
PhilLib.Identification.strong_equivalent_known {W I P M : Type} (physical : W → I → P) :
  PhilLib.Comparison.Equivalent (PhilLib.Supervenience.Strong physical) fun mental =>
    PhilLib.Identification.Known (fun z => physical z.fst z.snd) fun z => mental z.fst z.snd
```

### [`PhilLib.Identification.weak_equivalent_known`](../PhilLib/Science/Identification.lean#L107)

Weak supervenience grants the same recovery when the world label is also observed.

```lean
PhilLib.Identification.weak_equivalent_known {W I P M : Type} (physical : W → I → P) :
  PhilLib.Comparison.Equivalent (PhilLib.Supervenience.Weak physical) fun mental =>
    PhilLib.Identification.Known (fun z => (z.fst, physical z.fst z.snd)) fun z =>
      mental z.fst z.snd
```

### [`PhilLib.Identity.invariant_pii_equivalent_rigidity`](../PhilLib/Metaphysics/Identity.lean#L84)

The full invariant family separates objects exactly on structures without moving automorphisms.

```lean
PhilLib.Identity.invariant_pii_equivalent_rigidity {D : Type} :
  PhilLib.Comparison.Equivalent (fun R => PhilLib.Identity.PII (PhilLib.Identity.Invariant R))
    PhilLib.Identity.RigidStructure
```

### [`PhilLib.Identity.pii_equivalent_determination`](../PhilLib/Metaphysics/Identity.lean#L47)

Identity of indiscernibles holds exactly when profiles recover individual identity.

```lean
PhilLib.Identity.pii_equivalent_determination {D : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Identity.PII fun F =>
    PhilLib.Determines (PhilLib.Identity.profile F) id
```

### [`PhilLib.Interactions.ability_factivity`](../PhilLib/Logic/Interactions.lean#L49)

If only actuality is feasible, ought-implies-can has exactly the force of factivity.

```lean
PhilLib.Interactions.ability_factivity {W : Type} :
  PhilLib.Comparison.Equivalent (PhilLib.Deontic.OughtImpliesCan Eq) PhilLib.Frame.T
```

### [`PhilLib.Interactions.fitch_collapse`](../PhilLib/Logic/Interactions.lean#L66)

On a reflexive frame, unrestricted knowability coincides with modal collapse when
both knowledge and possibility are interpreted by that frame.

```lean
PhilLib.Interactions.fitch_collapse {W : Type} :
  PhilLib.Comparison.Equivalent
    (fun r => PhilLib.Epistemology.Knowable r.val (PhilLib.Box r.val)) fun r =>
    ∀ (p : PhilLib.Intension W), PhilLib.Entails p (PhilLib.Box r.val p)
```

### [`PhilLib.Interactions.revision_cem`](../PhilLib/Logic/Interactions.lean#L32)

Always deciding each proposition after revision is equivalent to conditional excluded middle.

```lean
PhilLib.Interactions.revision_cem {W : Type} (w : W) :
  PhilLib.Comparison.Equivalent
    (fun r => PhilLib.BeliefRevision.Decisive (PhilLib.BeliefRevision.revise r w)) fun r =>
    ∀ (p : PhilLib.Intension W),
      PhilLib.Counterfactual.CEM (PhilLib.Counterfactual.closest r) w p
```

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

### [`PhilLib.Language.Description.scope_iff_rigid`](../PhilLib/Language/Descriptions.lean#L84)

Agreement of both scopes for every predicate at every world characterizes rigidity.

```lean
PhilLib.Language.Description.scope_iff_rigid {D W : Type} :
  PhilLib.Comparison.Equivalent
    (fun a => ∀ (w : W), PhilLib.Comparison.Equivalent a.Dicto (a.Re w)) fun a =>
    PhilLib.Language.Rigid a.bearer
```

### [`PhilLib.Language.defined_iff`](../PhilLib/Language/Descriptions.lean#L31)

The partial reading has a truth value exactly when the description has a unique bearer.

```lean
PhilLib.Language.defined_iff {D : Type} (G : D → Prop) :
  PhilLib.Comparison.Equivalent (fun F => (PhilLib.Language.presupposing F G).Defined)
    PhilLib.Language.Unique
```

### [`PhilLib.Language.negation_agreement`](../PhilLib/Language/Descriptions.lean#L42)

Wide Russellian negation and presupposition-preserving falsity agree exactly where defined.

```lean
PhilLib.Language.negation_agreement {D : Type} (G : D → Prop) :
  PhilLib.Comparison.Equivalent
    (fun F => ¬PhilLib.Language.The F G ↔ (PhilLib.Language.presupposing F G).negative)
    PhilLib.Language.Unique
```

### [`PhilLib.ManyValued.excludedMiddle_iff`](../PhilLib/Logic/ManyValued.lean#L153)

Over these four logics excluded middle is equivalent to excluding gaps.

```lean
PhilLib.ManyValued.excludedMiddle_iff :
  PhilLib.Comparison.Equivalent PhilLib.ManyValued.ExcludedMiddle fun L =>
    PhilLib.Comparison.Implies (PhilLib.ManyValued.Allows L) PhilLib.ManyValued.NoGap
```

### [`PhilLib.ManyValued.explosion_iff`](../PhilLib/Logic/ManyValued.lean#L140)

Over these four logics explosion is equivalent to excluding gluts.

```lean
PhilLib.ManyValued.explosion_iff :
  PhilLib.Comparison.Equivalent PhilLib.ManyValued.Explosive fun L =>
    PhilLib.Comparison.Implies (PhilLib.ManyValued.Allows L) PhilLib.ManyValued.NoGlut
```

### [`PhilLib.Mereology.atom_iff_fundamental`](../PhilLib/Metaphysics/Atomism.lean#L35)

An atom is a minimal element of the proper-part relation.

```lean
PhilLib.Mereology.atom_iff_fundamental {A : Type} (P : PhilLib.Relation A) :
  PhilLib.Comparison.Equivalent (PhilLib.Mereology.Atom P)
    (PhilLib.Grounding.Fundamental (PhilLib.Mereology.Proper P))
```

### [`PhilLib.Mereology.gunk_iff_no_atom`](../PhilLib/Metaphysics/Atomism.lean#L51)

An object is gunky exactly when no atom is part of it.

```lean
PhilLib.Mereology.gunk_iff_no_atom {A : Type} (P : PhilLib.Relation A) :
  PhilLib.Comparison.Equivalent (PhilLib.Mereology.Gunk P) fun x =>
    ¬∃ a, P a x ∧ PhilLib.Mereology.Atom P a
```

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

### [`PhilLib.Newcomb.evidential_one`](../PhilLib/Decision/Newcomb.lean#L102)

Evidence favors one box exactly above the threshold. Equal row masses
are needed to compare the unnormalized expected payoffs.

```lean
PhilLib.Newcomb.evidential_one :
  PhilLib.Comparison.Equivalent
    (fun p => PhilLib.Newcomb.EDT p PhilLib.Newcomb.Act.one PhilLib.Newcomb.Act.two)
    PhilLib.Newcomb.AboveThreshold
```

### [`PhilLib.Newcomb.evidential_two`](../PhilLib/Decision/Newcomb.lean#L107)

Evidence favors both boxes exactly below the threshold.

```lean
PhilLib.Newcomb.evidential_two :
  PhilLib.Comparison.Equivalent
    (fun p => PhilLib.Newcomb.EDT p PhilLib.Newcomb.Act.two PhilLib.Newcomb.Act.one)
    PhilLib.Newcomb.BelowThreshold
```

### [`PhilLib.Newcomb.reversal_iff`](../PhilLib/Decision/Newcomb.lean#L119)

With only two acts, a strict reversal occurs exactly above the cutoff.

```lean
PhilLib.Newcomb.reversal_iff :
  PhilLib.Comparison.Equivalent
    (fun p => PhilLib.Comparison.Reversal (PhilLib.Newcomb.EDT p) (PhilLib.Newcomb.CDT p))
    PhilLib.Newcomb.AboveThreshold
```

### [`PhilLib.Ontological.actual_iff_B`](../PhilLib/Religion/Ontological.lean#L45)

The actuality schema has the same frame validity as axiom B.

```lean
PhilLib.Ontological.actual_iff_B {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Ontological.ToActual PhilLib.Frame.B
```

### [`PhilLib.Ontological.actual_iff_symmetric`](../PhilLib/Religion/Ontological.lean#L26)

Possible necessity implies actuality for every proposition exactly on symmetric frames.
Taking p to be the successors of v recovers the edge from v back to w.

```lean
PhilLib.Ontological.actual_iff_symmetric {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Ontological.ToActual PhilLib.Frame.Symmetric
```

### [`PhilLib.Ontological.forward_equivalent`](../PhilLib/Religion/Ontological.lean#L136)

On serial Euclidean frames, the local premise makes the forward possibility
equivalent to necessity at each world where the premise holds.

```lean
PhilLib.Ontological.forward_equivalent {W : Type} {R : PhilLib.Relation W}
  (s : PhilLib.Frame.Serial R) (eu : PhilLib.Frame.Euclidean R) (p : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent (fun x => PhilLib.Diamond R p x.val) fun x =>
    PhilLib.Box R p x.val
```

### [`PhilLib.Ontological.necessary_iff_euclidean`](../PhilLib/Religion/Ontological.lean#L36)

Possible necessity implies necessity for every proposition exactly when
any two successors of the same world are accessible from one another.

```lean
PhilLib.Ontological.necessary_iff_euclidean {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Ontological.ToNecessary PhilLib.Frame.Euclidean
```

### [`PhilLib.Ontological.necessary_iff_five`](../PhilLib/Religion/Ontological.lean#L49)

The necessity schema has the same frame validity as axiom 5.

```lean
PhilLib.Ontological.necessary_iff_five {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Ontological.ToNecessary PhilLib.Frame.Five
```

### [`PhilLib.Ontological.reverse_equivalent`](../PhilLib/Religion/Ontological.lean#L142)

On the same domain the reverse possibility is equivalent to necessary negation.

```lean
PhilLib.Ontological.reverse_equivalent {W : Type} {R : PhilLib.Relation W}
  (s : PhilLib.Frame.Serial R) (eu : PhilLib.Frame.Euclidean R) (p : PhilLib.Intension W) :
  PhilLib.Comparison.Equivalent (fun x => PhilLib.Diamond R (fun v => ¬p v) x.val) fun x =>
    PhilLib.Box R (fun v => ¬p v) x.val
```

### [`PhilLib.Ontological.stable_forward`](../PhilLib/Religion/Ontological.lean#L120)

With global stability, seriality and symmetry already make forward possibility
equivalent to actuality, without requiring transitivity or axiom 5.

```lean
PhilLib.Ontological.stable_forward {W : Type} {R : PhilLib.Relation W} {p : PhilLib.Intension W}
  (s : PhilLib.Frame.Serial R) (sym : PhilLib.Frame.Symmetric R)
  (h : PhilLib.Ontological.Stable R p) : PhilLib.Comparison.Equivalent (PhilLib.Diamond R p) p
```

### [`PhilLib.Ontological.stable_reverse`](../PhilLib/Religion/Ontological.lean#L126)

On the same frames, the reverse possibility is equivalent to actual negation.

```lean
PhilLib.Ontological.stable_reverse {W : Type} {R : PhilLib.Relation W} {p : PhilLib.Intension W}
  (s : PhilLib.Frame.Serial R) (sym : PhilLib.Frame.Symmetric R)
  (h : PhilLib.Ontological.Stable R p) :
  PhilLib.Comparison.Equivalent (PhilLib.Diamond R fun v => ¬p v) fun v => ¬p v
```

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

### [`PhilLib.PersonalIdentity.preserves_iff`](../PhilLib/Metaphysics/PersonalIdentity.lean#L85)

Direct sufficiency and chain sufficiency impose identical constraints on
identity assignments, even where the two psychological relations differ.

```lean
PhilLib.PersonalIdentity.preserves_iff {S L : Type} (C : PhilLib.Relation S) :
  PhilLib.Comparison.Equivalent (PhilLib.PersonalIdentity.Preserves C)
    (PhilLib.PersonalIdentity.Preserves (PhilLib.PersonalIdentity.Continuous C))
```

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

### [`PhilLib.Population.fixed_average`](../PhilLib/Ethics/Population.lean#L35)

With equal population sizes, comparing means and comparing sums agree.

```lean
PhilLib.Population.fixed_average :
  PhilLib.Comparison.Equivalent (fun p => PhilLib.Population.Average p.val.fst p.val.snd)
    fun p => PhilLib.Population.Total p.val.fst p.val.snd
```

### [`PhilLib.Population.fixed_critical`](../PhilLib/Ethics/Population.lean#L43)

For fixed size, the choice of a common critical level has no effect on rankings.

```lean
PhilLib.Population.fixed_critical (c : Nat) :
  PhilLib.Comparison.Equivalent (fun p => PhilLib.Population.Critical c p.val.fst p.val.snd)
    fun p => PhilLib.Population.Total p.val.fst p.val.snd
```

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

### [`PhilLib.Population.zero_critical`](../PhilLib/Ethics/Population.lean#L51)

A zero critical level recovers total utilitarianism even when population sizes differ.

```lean
PhilLib.Population.zero_critical :
  PhilLib.Comparison.Equivalent (fun p => PhilLib.Population.Critical 0 p.fst p.snd) fun p =>
    PhilLib.Population.Total p.fst p.snd
```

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

### [`PhilLib.PublicAnnouncement.moore_success_iff`](../PhilLib/Epistemology/PublicAnnouncement.lean#L137)

A Moore sentence is successful exactly when no world initially satisfies it.

```lean
PhilLib.PublicAnnouncement.moore_success_iff {W : Type} (R : PhilLib.Relation W) :
  PhilLib.Comparison.Equivalent
    (fun p => PhilLib.PublicAnnouncement.Successful R (PhilLib.PublicAnnouncement.moore p))
    fun p => PhilLib.Entails p (PhilLib.Box R p)
```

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

### [`PhilLib.PublicAnnouncement.seriality_iff_reflexive`](../PhilLib/Epistemology/PublicAnnouncement.lean#L44)

Requiring consistency after every truthful announcement forces reflexivity.
An announcement that singles out the actual world suffices for the converse test.

```lean
PhilLib.PublicAnnouncement.seriality_iff_reflexive {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.PublicAnnouncement.PreservesSeriality
    PhilLib.Frame.Reflexive
```

### [`PhilLib.PublicAnnouncement.stable_kd45_iff_s5`](../PhilLib/Epistemology/PublicAnnouncement.lean#L55)

A KD45 belief frame retains consistency after every truthful announcement
exactly when it is already an S5 frame.

```lean
PhilLib.PublicAnnouncement.stable_kd45_iff_s5 {W : Type} :
  PhilLib.Comparison.Equivalent
    (fun R => PhilLib.Epistemology.KD45 R ∧ PhilLib.PublicAnnouncement.PreservesSeriality R)
    PhilLib.Frame.S5
```

### [`PhilLib.PublicAnnouncement.successful_iff_learned`](../PhilLib/Epistemology/PublicAnnouncement.lean#L122)

On reflexive frames self-announcement preserves a sentence exactly when
its announcement makes its reevaluated content known.

```lean
PhilLib.PublicAnnouncement.successful_iff_learned {W : Type} {R : PhilLib.Relation W}
  (hr : PhilLib.Frame.Reflexive R) :
  PhilLib.Comparison.Equivalent (PhilLib.PublicAnnouncement.Successful R) fun P =>
    PhilLib.Valid (PhilLib.PublicAnnouncement.after P (PhilLib.PublicAnnouncement.knows P) R)
```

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

### [`PhilLib.Quantified.barcan_iff`](../PhilLib/Logic/Quantified.lean#L41)

Moving the universal inside necessity is valid exactly when accessible domains never grow.

```lean
PhilLib.Quantified.barcan_iff {W D : Type} (R : PhilLib.Relation W) :
  PhilLib.Comparison.Equivalent (PhilLib.Quantified.Barcan R) (PhilLib.Quantified.Decreasing R)
```

### [`PhilLib.Quantified.both_iff`](../PhilLib/Logic/Quantified.lean#L59)

The joint schemata force constancy along edges, allowing disconnected components to differ.

```lean
PhilLib.Quantified.both_iff {W D : Type} (R : PhilLib.Relation W) :
  PhilLib.Comparison.Equivalent
    (fun E => PhilLib.Quantified.Barcan R E ∧ PhilLib.Quantified.ConverseBarcan R E)
    (PhilLib.Quantified.ConstantAlong R)
```

### [`PhilLib.Quantified.converse_iff`](../PhilLib/Logic/Quantified.lean#L50)

Moving the universal outside necessity is valid exactly when existing objects persist.

```lean
PhilLib.Quantified.converse_iff {W D : Type} (R : PhilLib.Relation W) :
  PhilLib.Comparison.Equivalent (PhilLib.Quantified.ConverseBarcan R)
    (PhilLib.Quantified.Increasing R)
```

### [`PhilLib.Quantified.symmetric_equivalence`](../PhilLib/Logic/Quantified.lean#L73)

A symmetric frame makes the two directions of modal quantification equivalent.

```lean
PhilLib.Quantified.symmetric_equivalence {W D : Type} {R : PhilLib.Relation W}
  (hs : PhilLib.Frame.Symmetric R) :
  PhilLib.Comparison.Equivalent (PhilLib.Quantified.Barcan R)
    (PhilLib.Quantified.ConverseBarcan R)
```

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

### [`PhilLib.Ravens.contraposition`](../PhilLib/Science/Ravens.lean#L28)

The two presentations agree at every observation, regardless of its predicates.

```lean
PhilLib.Ravens.contraposition {A : Type} (h : PhilLib.Ravens.Law A) :
  PhilLib.Comparison.Equivalent h.holds h.contrapose.holds
```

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

### [`PhilLib.SemanticSupport.borderline_fixed`](../PhilLib/Language/Support.lean#L48)

With a nonempty space of precisifications, borderline cases give exactly
the negation-fixed supports. On the empty space even a glut would pass the test.

```lean
PhilLib.SemanticSupport.borderline_fixed {W : Type} [Nonempty W] :
  PhilLib.Comparison.Equivalent PhilLib.Vagueness.Borderline fun p =>
    PhilLib.Truth.Liar (PhilLib.Vagueness.support p)
```

### [`PhilLib.SemanticSupport.consistent_fixed`](../PhilLib/Language/Support.lean#L35)

In a consistent support semantics, being fixed by negation amounts to a gap.

```lean
PhilLib.SemanticSupport.consistent_fixed {X : Type} (s : X → PhilLib.ManyValued.Value)
  (h : ∀ (x : X), PhilLib.ManyValued.Allows PhilLib.ManyValued.Logic.k3 (s x)) :
  PhilLib.Comparison.Equivalent (fun x => PhilLib.Truth.Liar (s x)) fun x =>
    PhilLib.Truth.Gap (s x)
```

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

### [`PhilLib.SemanticSupport.gap_iff`](../PhilLib/Language/Support.lean#L26)

The gap test is exactly the failure of exhaustiveness.

```lean
PhilLib.SemanticSupport.gap_iff :
  PhilLib.Comparison.Equivalent PhilLib.Truth.Gap fun v => ¬PhilLib.ManyValued.NoGap v
```

### [`PhilLib.SemanticSupport.negated_support`](../PhilLib/Language/Support.lean#L56)

A proposition and its negation have equal support exactly in the fixed-point case.

```lean
PhilLib.SemanticSupport.negated_support {W : Type} :
  PhilLib.Comparison.Equivalent
    (fun p => (PhilLib.Vagueness.support fun w => ¬p w) = PhilLib.Vagueness.support p) fun p =>
    PhilLib.Truth.Liar (PhilLib.Vagueness.support p)
```

### [`PhilLib.SemanticSupport.presupposition_gap`](../PhilLib/Language/Support.lean#L30)

A failed uniqueness presupposition produces exactly the gap value.

```lean
PhilLib.SemanticSupport.presupposition_gap {D : Type} (G : D → Prop) :
  PhilLib.Comparison.Equivalent
    (fun F =>
      PhilLib.Truth.Gap (PhilLib.SemanticSupport.encode (PhilLib.Language.presupposing F G)))
    fun F => ¬PhilLib.Language.Unique F
```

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

### [`PhilLib.Time.Examples.fork_settled_equivalent_uniform`](../PhilLib/Logic/Time.lean#L236)

A predicate is settled at the fork exactly when it fails to distinguish the two leaves.

```lean
PhilLib.Time.Examples.fork_settled_equivalent_uniform :
  PhilLib.Comparison.Equivalent (PhilLib.Time.Settled PhilLib.Time.Examples.fork) fun p =>
    p false ↔ p true
```

### [`PhilLib.Time.determinacy_equivalent_agreement`](../PhilLib/Logic/Time.lean#L131)

Agreement between every local future judgment and inevitability characterizes determinacy.

```lean
PhilLib.Time.determinacy_equivalent_agreement {T H : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Time.Determinate fun m =>
    ∀ (h : H),
      PhilLib.Comparison.Equivalent (fun p => PhilLib.Time.Along m p h)
        (PhilLib.Time.Inevitable m)
```

### [`PhilLib.Time.determinacy_equivalent_collapse`](../PhilLib/Logic/Time.lean#L118)

All future assertions are settled exactly when a possible occurrence is already inevitable.

```lean
PhilLib.Time.determinacy_equivalent_collapse {T H : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Time.Determinate fun m =>
    PhilLib.Comparison.Implies (PhilLib.Time.Possible m) (PhilLib.Time.Inevitable m)
```

### [`PhilLib.Time.future_em_equivalent_intersection`](../PhilLib/Logic/Time.lean#L61)

With all node predicates available, Peircean future excluded middle requires that every
pair of histories share a strict future node. The common node may depend on the pair.

```lean
PhilLib.Time.future_em_equivalent_intersection {T H : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Time.FutureExcludedMiddle fun m =>
    ∀ (h k : H), ∃ t, m.onPath h t ∧ m.onPath k t
```

### [`PhilLib.Time.linear_equivalent_determinate`](../PhilLib/Logic/Time.lean#L145)

Singleton event predicates detect branching. Maximality supplies the converse.

```lean
PhilLib.Time.linear_equivalent_determinate {T H : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Time.Linear PhilLib.Time.Determinate
```

### [`PhilLib.Time.linear_equivalent_shared`](../PhilLib/Logic/Time.lean#L159)

In a linear cone every possible event has a common witness across histories.

```lean
PhilLib.Time.linear_equivalent_shared {T H : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Time.Linear fun m =>
    PhilLib.Comparison.Equivalent (PhilLib.Time.Possible m) (PhilLib.Time.Shared m)
```

### [`PhilLib.Truth.fixed_iff`](../PhilLib/Language/Truth.lean#L20)

Negation fixes a value precisely when the two support conditions agree.

```lean
PhilLib.Truth.fixed_iff :
  PhilLib.Comparison.Equivalent PhilLib.Truth.Liar fun v => v.pos ↔ v.neg
```

### [`PhilLib.Truth.k3_iff`](../PhilLib/Language/Truth.lean#L58)

Among K3 values exactly the gap solves the liar equation.

```lean
PhilLib.Truth.k3_iff :
  PhilLib.Comparison.Equivalent
    (fun v => PhilLib.Truth.Liar v ∧ PhilLib.ManyValued.Allows PhilLib.ManyValued.Logic.k3 v)
    PhilLib.Truth.Gap
```

### [`PhilLib.Truth.lp_iff`](../PhilLib/Language/Truth.lean#L66)

Among LP values exactly the glut solves the liar equation.

```lean
PhilLib.Truth.lp_iff :
  PhilLib.Comparison.Equivalent
    (fun v => PhilLib.Truth.Liar v ∧ PhilLib.ManyValued.Allows PhilLib.ManyValued.Logic.lp v)
    PhilLib.Truth.Glut
```

### [`PhilLib.Truth.solutions`](../PhilLib/Language/Truth.lean#L34)

Exactly gaps and gluts solve the transparency equation.

```lean
PhilLib.Truth.solutions :
  PhilLib.Comparison.Equivalent PhilLib.Truth.Liar fun v =>
    PhilLib.Truth.Gap v ∨ PhilLib.Truth.Glut v
```

### [`PhilLib.Truth.solvable_iff`](../PhilLib/Language/Truth.lean#L80)

Across the four logics a solution exists precisely when explosion or excluded middle fails.

```lean
PhilLib.Truth.solvable_iff :
  PhilLib.Comparison.Equivalent
    (fun L => ∃ v, PhilLib.ManyValued.Allows L v ∧ PhilLib.Truth.Liar v) fun L =>
    ¬PhilLib.ManyValued.Explosive L ∨ ¬PhilLib.ManyValued.ExcludedMiddle L
```

### [`PhilLib.Vagueness.borderline_iff`](../PhilLib/Language/Vagueness.lean#L29)

A gap at the level of a sentence amounts to disagreement between precisifications.

```lean
PhilLib.Vagueness.borderline_iff {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Vagueness.Borderline fun p =>
    ¬PhilLib.ManyValued.NoGap (PhilLib.Vagueness.support p)
```

### [`PhilLib.Vagueness.disagreement_iff`](../PhilLib/Language/Vagueness.lean#L52)

The two disjunction tests disagree on excluded middle exactly in borderline cases.

```lean
PhilLib.Vagueness.disagreement_iff {W : Type} :
  PhilLib.Comparison.Equivalent PhilLib.Vagueness.Borderline fun p =>
    PhilLib.Vagueness.SuperOr (p, fun w => ¬p w) ∧
      ¬PhilLib.Vagueness.KleeneOr (p, fun w => ¬p w)
```

## Conflict

P and Q are separately realizable but have no joint model.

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

### [`PhilLib.Agency.pap_conflict`](../PhilLib/Ethics/Alternatives.lean#L60)

PAP conflicts with treating the absence of actual intervention as sufficient.
Both witnesses used below hold the agent responsible in the open-choice case.
PAP alone also allows withholding responsibility in every case.

```lean
PhilLib.Agency.pap_conflict :
  PhilLib.Comparison.Conflict PhilLib.Agency.PAP PhilLib.Agency.ActualSuffices
```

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

### [`PhilLib.Confirmation.complement_conflict`](../PhilLib/Science/Confirmation.lean#L86)

The same evidence cannot raise the probabilities of both H and its complement.

```lean
PhilLib.Confirmation.complement_conflict :
  PhilLib.Comparison.Conflict PhilLib.Confirmation.Raises fun t =>
    PhilLib.Confirmation.Raises (PhilLib.Confirmation.complement t)
```

### [`PhilLib.Distribution.transfer_conflict`](../PhilLib/Ethics/Distribution.lean#L99)

The rules have incompatible requirements even if the only transfer considered
is from (0,2) to (1,1). Each principle has a concrete model.

```lean
PhilLib.Distribution.transfer_conflict :
  PhilLib.Comparison.Conflict PhilLib.Distribution.PigouDalton
    PhilLib.Distribution.SumIndifference
```

### [`PhilLib.Epistemology.tracking_closure_conflict`](../PhilLib/Epistemology/Closure.lean#L54)

The tracking extension and closure cannot both characterize a single analysis.
The two witnesses are the relevant-alternatives analysis and tracking itself.

```lean
PhilLib.Epistemology.tracking_closure_conflict :
  PhilLib.Comparison.Conflict PhilLib.Epistemology.Closed fun A =>
    PhilLib.Comparison.Equivalent A (PhilLib.Tracking.Tracks PhilLib.Tracking.Zoo.scene)
```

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

### [`PhilLib.Mereology.atomism_conflict`](../PhilLib/Metaphysics/Atomism.lean#L85)

Atomism and universal atomlessness are individually satisfiable and incompatible.

```lean
PhilLib.Mereology.atomism_conflict :
  PhilLib.Comparison.Conflict (fun r => PhilLib.Mereology.Atomic r.val) fun r =>
    PhilLib.Mereology.Atomless r.val
```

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

### [`PhilLib.Ontological.premises_conflict`](../PhilLib/Religion/Ontological.lean#L149)

On any serial Euclidean frame the two possibility premises are separately
satisfiable but jointly impossible among stable propositions at a fixed world.

```lean
PhilLib.Ontological.premises_conflict {W : Type} {R : PhilLib.Relation W}
  (s : PhilLib.Frame.Serial R) (eu : PhilLib.Frame.Euclidean R) (w : W) :
  PhilLib.Comparison.Conflict (fun p => PhilLib.Diamond R p.val w) fun p =>
    PhilLib.Diamond R (fun v => ¬p.val v) w
```

### [`PhilLib.Ravens.nonraising_conflict`](../PhilLib/Science/Ravens.lean#L296)

When the white shoe fails to raise probability the disagreement is genuine.
The rule giving no positive support realizes the local Bayesian judgment.

```lean
PhilLib.Ravens.nonraising_conflict (t : PhilLib.Confirmation.Table)
  (hn : ¬PhilLib.Confirmation.Raises t) :
  PhilLib.Comparison.Conflict (fun r => PhilLib.Ravens.Positive r ∧ PhilLib.Ravens.Invariant r)
    (PhilLib.Ravens.Agrees t)
```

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

### [`PhilLib.Ravens.white_shoe_conflict`](../PhilLib/Science/Ravens.lean#L215)

The white shoe makes the general three-way conflict concrete.

```lean
PhilLib.Ravens.white_shoe_conflict :
  PhilLib.Comparison.Conflict (fun r => PhilLib.Ravens.Positive r ∧ PhilLib.Ravens.Invariant r)
    (PhilLib.Ravens.Irrelevant PhilLib.Ravens.ravensBlack)
```

### [`PhilLib.SocialChoice.Sen.rights_conflict`](../PhilLib/Ethics/LiberalParadox.lean#L67)

Respecting both personal rights is feasible, as is unanimity, yet the two
demands conflict on the domain of strict rankings of these alternatives.

```lean
PhilLib.SocialChoice.Sen.rights_conflict :
  PhilLib.Comparison.Conflict
    (fun r => PhilLib.SocialChoice.Sen.LewdRight r ∧ PhilLib.SocialChoice.Sen.PrudeRight r)
    PhilLib.SocialChoice.Sen.Pareto
```

### [`PhilLib.Truth.classical_conflict`](../PhilLib/Language/Truth.lean#L74)

Bivalence is individually satisfiable but incompatible with the liar equation.

```lean
PhilLib.Truth.classical_conflict :
  PhilLib.Comparison.Conflict PhilLib.Truth.Liar
    (PhilLib.ManyValued.Allows PhilLib.ManyValued.Logic.classical)
```

## Trilemma

Every pair has a model, but all three positions together have none.

### [`PhilLib.Deontic.dilemma_trilemma`](../PhilLib/Ethics/Dilemmas.lean#L106)

The three positions are pairwise compatible but jointly inconsistent.
The code accepting every proposition witnesses the cost of giving up ability.

```lean
PhilLib.Deontic.dilemma_trilemma :
  PhilLib.Comparison.Trilemma PhilLib.Deontic.Can PhilLib.Deontic.Agglomerates
    PhilLib.Deontic.Dilemma
```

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

### [`PhilLib.PersonalIdentity.Split.fission_trilemma`](../PhilLib/Metaphysics/PersonalIdentity.lean#L167)

Single-stage identity, continuity sufficiency, and actual branching are
pairwise satisfiable and jointly impossible. The nonbranching witness includes
a genuine link so the sufficiency condition has an instance.

```lean
PhilLib.PersonalIdentity.Split.fission_trilemma :
  PhilLib.Comparison.Trilemma PhilLib.PersonalIdentity.Split.SingleStage
    PhilLib.PersonalIdentity.Split.Sufficient PhilLib.PersonalIdentity.Split.Branches
```

### [`PhilLib.Ravens.contraposition_trilemma`](../PhilLib/Science/Ravens.lean#L157)

An object satisfying neither predicate suffices even with only contraposition invariance.
Each pair of principles has a concrete support rule.

```lean
PhilLib.Ravens.contraposition_trilemma {A : Type} (h : PhilLib.Ravens.Law A) (x : A)
  (ha : ¬h.antecedent x) (hb : ¬h.consequent x) :
  PhilLib.Comparison.Trilemma PhilLib.Ravens.Positive PhilLib.Ravens.ContrapositiveInvariant
    (PhilLib.Ravens.Irrelevant h)
```

### [`PhilLib.Ravens.hempel_trilemma`](../PhilLib/Science/Ravens.lean#L199)

Hempel's case also gives the trilemma under the stronger pointwise principle.

```lean
PhilLib.Ravens.hempel_trilemma {A : Type} (h : PhilLib.Ravens.Law A) (x : A)
  (ha : ¬h.antecedent x) (hb : ¬h.consequent x) :
  PhilLib.Comparison.Trilemma PhilLib.Ravens.Positive PhilLib.Ravens.Invariant
    (PhilLib.Ravens.Irrelevant h)
```

### [`PhilLib.Ravens.pointwise_trilemma`](../PhilLib/Science/Ravens.lean#L131)

Under pointwise invariance any object outside the antecedent suffices for the trilemma.

```lean
PhilLib.Ravens.pointwise_trilemma {A : Type} (h : PhilLib.Ravens.Law A) (x : A)
  (ha : ¬h.antecedent x) :
  PhilLib.Comparison.Trilemma PhilLib.Ravens.Positive PhilLib.Ravens.Invariant
    (PhilLib.Ravens.Irrelevant h)
```

### [`PhilLib.SocialChoice.Sen.liberal_paradox`](../PhilLib/Ethics/LiberalParadox.lean#L55)

Every pair of commitments admits a strict social order. Their conjunction
requires a cycle and therefore has no strict social order as a model.

```lean
PhilLib.SocialChoice.Sen.liberal_paradox :
  PhilLib.Comparison.Trilemma PhilLib.SocialChoice.Sen.Pareto PhilLib.SocialChoice.Sen.LewdRight
    PhilLib.SocialChoice.Sen.PrudeRight
```

### [`PhilLib.Truth.liar_trilemma`](../PhilLib/Language/Truth.lean#L47)

Fixed-point transparency, exhaustiveness, and consistency are pairwise compatible only.

```lean
PhilLib.Truth.liar_trilemma :
  PhilLib.Comparison.Trilemma PhilLib.Truth.Liar PhilLib.ManyValued.NoGap
    PhilLib.ManyValued.NoGlut
```

## Independent

All four truth-value combinations occur.

### [`PhilLib.Agency.independent`](../PhilLib/Ethics/Alternatives.lean#L41)

Having alternatives and acting without actual intervention vary independently.
A controller may intervene and still allow both outcomes under different decisions.

```lean
PhilLib.Agency.independent :
  PhilLib.Comparison.Independent PhilLib.Agency.Unblocked PhilLib.Agency.Alternative
```

### [`PhilLib.Causation.Examples.butFor_sufficient_independent`](../PhilLib/Metaphysics/Causation.lean#L165)

Simple dependence and sufficiency vary independently even with both inputs on and outcome true.

```lean
PhilLib.Causation.Examples.butFor_sufficient_independent :
  PhilLib.Comparison.Independent PhilLib.Causation.ButFor PhilLib.Causation.Sufficient
```

### [`PhilLib.Causation.Examples.contingent_sufficient_independent`](../PhilLib/Metaphysics/Causation.lean#L173)

A constant positive outcome witnesses sufficiency without any possible difference.

```lean
PhilLib.Causation.Examples.contingent_sufficient_independent :
  PhilLib.Comparison.Independent PhilLib.Causation.Contingent PhilLib.Causation.Sufficient
```

### [`PhilLib.Confirmation.probability_independent`](../PhilLib/Science/Confirmation.lean#L74)

Raising a probability and making it exceed one half are logically independent.

```lean
PhilLib.Confirmation.probability_independent :
  PhilLib.Comparison.Independent PhilLib.Confirmation.Raises PhilLib.Confirmation.Probable
```

### [`PhilLib.Distribution.pareto_maximin_independent`](../PhilLib/Ethics/Distribution.lean#L60)

An increase for the worst-off need not help both people. Conversely, raising
only the better-off person's welfare makes a Pareto improvement without raising the minimum.

```lean
PhilLib.Distribution.pareto_maximin_independent :
  PhilLib.Comparison.Independent (PhilLib.Distribution.prefers PhilLib.Distribution.Pareto)
    (PhilLib.Distribution.prefers PhilLib.Distribution.Maximin)
```

### [`PhilLib.Epistemology.s4_kd45_independent`](../PhilLib/Epistemology/KnowledgeBelief.lean#L96)

S4 and KD45 realize all four combinations on two-world frames.

```lean
PhilLib.Epistemology.s4_kd45_independent :
  PhilLib.Comparison.Independent PhilLib.Frame.S4 PhilLib.Epistemology.KD45
```

### [`PhilLib.Language.Description.scope_independent`](../PhilLib/Language/Descriptions.lean#L101)

With a varying bearer, all four combinations of de dicto and de re predication occur.

```lean
PhilLib.Language.Description.scope_independent :
  PhilLib.Comparison.Independent PhilLib.Language.Description.varies.Dicto
    (PhilLib.Language.Description.varies.Re true)
```

### [`PhilLib.ManyValued.k3_lp_independent`](../PhilLib/Logic/ManyValued.lean#L182)

Neither K3 nor LP includes the other's consequence relation. Identity and an
unsupported atom additionally witness the two agreement cases.

```lean
PhilLib.ManyValued.k3_lp_independent :
  PhilLib.Comparison.Independent (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.k3)
    (PhilLib.ManyValued.Consequence PhilLib.ManyValued.Logic.lp)
```

### [`PhilLib.ManyValued.principles_independent`](../PhilLib/Logic/ManyValued.lean#L166)

K3, LP, classical logic, and FDE respectively witness explosion alone,
excluded middle alone, both principles, and neither.

```lean
PhilLib.ManyValued.principles_independent :
  PhilLib.Comparison.Independent PhilLib.ManyValued.Explosive PhilLib.ManyValued.ExcludedMiddle
```

### [`PhilLib.Ontological.schemas_independent`](../PhilLib/Religion/Ontological.lean#L54)

A two-cycle, a common sink, identity, and an ordered two-point chain
witness all four combinations. All four frames have successors at every world.

```lean
PhilLib.Ontological.schemas_independent :
  PhilLib.Comparison.Independent PhilLib.Ontological.ToActual PhilLib.Ontological.ToNecessary
```

### [`PhilLib.Quantified.barcan_independent`](../PhilLib/Logic/Quantified.lean#L85)

Without symmetry either schema can fail on its own, even with nonempty domains.

```lean
PhilLib.Quantified.barcan_independent :
  PhilLib.Comparison.Independent
    (fun e => PhilLib.Quantified.Barcan PhilLib.Quantified.step e.val) fun e =>
    PhilLib.Quantified.ConverseBarcan PhilLib.Quantified.step e.val
```

### [`PhilLib.Supervenience.Profile.weak_global_independent`](../PhilLib/Mind/Global.lean#L108)

With constant physical profiles, mental values can vary with either label, both, or neither.

```lean
PhilLib.Supervenience.Profile.weak_global_independent :
  PhilLib.Comparison.Independent PhilLib.Supervenience.Profile.within
    PhilLib.Supervenience.Profile.fixed
```

## Separates

Some model satisfies P and fails Q.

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

### [`PhilLib.PublicAnnouncement.kd45_unstable`](../PhilLib/Epistemology/PublicAnnouncement.lean#L64)

Initial consistency and introspection alone cannot ensure consistency after
all announcements. Revealing the false-labeled world eliminates the agent's only option.

```lean
PhilLib.PublicAnnouncement.kd45_unstable :
  PhilLib.Comparison.Separates PhilLib.Epistemology.KD45
    PhilLib.PublicAnnouncement.PreservesSeriality
```

### [`PhilLib.Supervenience.Profile.shifted`](../PhilLib/Mind/Global.lean#L147)

The physical distribution flips under label exchange, but the mental labels stay put.

```lean
PhilLib.Supervenience.Profile.shifted :
  PhilLib.Comparison.Separates PhilLib.Supervenience.Profile.joint
    PhilLib.Supervenience.Profile.invariant
```

### [`PhilLib.Supervenience.Profile.unmatched`](../PhilLib/Mind/Global.lean#L129)

Two worlds have different physical multisets but share one physical value.
Their mental profiles are constant within worlds and differ between worlds.

```lean
PhilLib.Supervenience.Profile.unmatched :
  PhilLib.Comparison.Separates PhilLib.Supervenience.Profile.invariant
    PhilLib.Supervenience.Profile.individual
```

### [`PhilLib.Time.Examples.delayed_open`](../PhilLib/Logic/Time.lean#L227)

A shared future stem validates Peircean future excluded middle while later events remain open.

```lean
PhilLib.Time.Examples.delayed_open :
  PhilLib.Comparison.Separates PhilLib.Time.FutureExcludedMiddle PhilLib.Time.Determinate
```

## Implies

P implies Q. This alone leaves the converse open.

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

### [`PhilLib.Causation.butFor_implies_contingent`](../PhilLib/Metaphysics/Causation.lean#L56)

Ordinary dependence is the special case using the actual background as contingency.

```lean
PhilLib.Causation.butFor_implies_contingent :
  PhilLib.Comparison.Implies PhilLib.Causation.ButFor PhilLib.Causation.Contingent
```

### [`PhilLib.Counterfactual.universal_implies_ranked`](../PhilLib/Logic/Conditionals.lean#L33)

Universal entailment implies the ranked conditional with no assumptions on the ranking.

```lean
PhilLib.Counterfactual.universal_implies_ranked {W : Type} (r : W → W → Nat) :
  PhilLib.Comparison.Implies PhilLib.Counterfactual.Universal (PhilLib.Counterfactual.Ranked r)
```

### [`PhilLib.Identification.known_with_extra`](../PhilLib/Science/Identification.lean#L66)

Collecting extra observations preserves identification, regardless of their content.

```lean
PhilLib.Identification.known_with_extra {X B C : Type} (obs : X → B) {D : Type}
  (extra : X → D) :
  PhilLib.Comparison.Implies (PhilLib.Identification.Known obs)
    (PhilLib.Identification.Known fun x => (obs x, extra x))
```

### [`PhilLib.Identity.pii_of_thisnesses`](../PhilLib/Metaphysics/Identity.lean#L62)

If the test of being identical with each object is available, separation follows.

```lean
PhilLib.Identity.pii_of_thisnesses {D : Type} :
  PhilLib.Comparison.Implies PhilLib.Identity.Thisnesses PhilLib.Identity.PII
```

### [`PhilLib.ManyValued.restrict_values`](../PhilLib/Logic/ManyValued.lean#L95)

Restricting admissible valuations preserves every valid sequent.

```lean
PhilLib.ManyValued.restrict_values {A : Type} {L M : PhilLib.ManyValued.Logic}
  (h : PhilLib.Comparison.Implies (PhilLib.ManyValued.Allows M) (PhilLib.ManyValued.Allows L)) :
  PhilLib.Comparison.Implies (PhilLib.ManyValued.Consequence L)
    (PhilLib.ManyValued.Consequence M)
```

### [`PhilLib.PersonalIdentity.continuous_forward`](../PhilLib/Metaphysics/PersonalIdentity.lean#L60)

Positive temporal direction propagates from connections to continuity chains.

```lean
PhilLib.PersonalIdentity.continuous_forward {S : Type} (date : S → Nat) :
  PhilLib.Comparison.Implies (PhilLib.PersonalIdentity.Forward date) fun C =>
    PhilLib.PersonalIdentity.Forward date (PhilLib.PersonalIdentity.Continuous C)
```

### [`PhilLib.PersonalIdentity.direct_implies_continuous`](../PhilLib/Metaphysics/PersonalIdentity.lean#L37)

Direct connectedness always entails continuity.

```lean
PhilLib.PersonalIdentity.direct_implies_continuous {S : Type} (C : PhilLib.Relation S) :
  PhilLib.Comparison.Implies (PhilLib.PersonalIdentity.Pairs C)
    (PhilLib.PersonalIdentity.Pairs (PhilLib.PersonalIdentity.Continuous C))
```

### [`PhilLib.PublicAnnouncement.persistent_implies_successful`](../PhilLib/Epistemology/PublicAnnouncement.lean#L116)

Persistence under arbitrary truthful restrictions implies success under
the special restriction to the current truth set of the sentence itself.

```lean
PhilLib.PublicAnnouncement.persistent_implies_successful {W : Type} (R : PhilLib.Relation W) :
  PhilLib.Comparison.Implies (PhilLib.PublicAnnouncement.Persistent R)
    (PhilLib.PublicAnnouncement.Successful R)
```

### [`PhilLib.Ravens.invariant_implies_contrapositive`](../PhilLib/Science/Ravens.lean#L56)

Full pointwise invariance entails invariance under contraposition.

```lean
PhilLib.Ravens.invariant_implies_contrapositive {A : Type} :
  PhilLib.Comparison.Implies PhilLib.Ravens.Invariant PhilLib.Ravens.ContrapositiveInvariant
```

### [`PhilLib.Ravens.matching_least`](../PhilLib/Science/Ravens.lean#L83)

Matching is the least support rule satisfying the positive clause and
contraposition invariance, with respect to inclusion of support judgments.

```lean
PhilLib.Ravens.matching_least {A : Type} {r : PhilLib.Ravens.Rule A}
  (pos : PhilLib.Ravens.Positive r) (inv : PhilLib.Ravens.ContrapositiveInvariant r)
  (h : PhilLib.Ravens.Law A) : PhilLib.Comparison.Implies (PhilLib.Ravens.matching h) (r h)
```

### [`PhilLib.Time.inevitable_implies_possible`](../PhilLib/Logic/Time.lean#L94)

A nonempty history index prevents vacuous inevitability from implying spurious possibility.

```lean
PhilLib.Time.inevitable_implies_possible {T H : Type} (c : PhilLib.Time.Cone T H) :
  PhilLib.Comparison.Implies (PhilLib.Time.Inevitable c) (PhilLib.Time.Possible c)
```

### [`PhilLib.Time.shared_implies_inevitable`](../PhilLib/Logic/Time.lean#L90)

A common witness suffices for occurrence on each history.

```lean
PhilLib.Time.shared_implies_inevitable {T H : Type} (c : PhilLib.Time.Cone T H) :
  PhilLib.Comparison.Implies (PhilLib.Time.Shared c) (PhilLib.Time.Inevitable c)
```

### [`PhilLib.Vagueness.kleene_implies_super`](../PhilLib/Language/Vagueness.lean#L44)

A designated disjunct suffices for supertruth of a disjunction.

```lean
PhilLib.Vagueness.kleene_implies_super {W : Type} :
  PhilLib.Comparison.Implies PhilLib.Vagueness.KleeneOr PhilLib.Vagueness.SuperOr
```

## Reversal

Two preference relations give opposite verdicts on one pair.

### [`PhilLib.Distribution.leximin_total_reversal`](../PhilLib/Ethics/Distribution.lean#L77)

Leximin and total welfare give opposite strict verdicts on equality at four
versus an allocation with levels one and ten.

```lean
PhilLib.Distribution.leximin_total_reversal :
  PhilLib.Comparison.Reversal PhilLib.Distribution.Leximin PhilLib.Distribution.Total
```

### [`PhilLib.Distribution.priority_leximin_reversal`](../PhilLib/Ethics/Distribution.lean#L161)

Priority favors (1,5) over (2,2), reversing leximin on the same scale.

```lean
PhilLib.Distribution.priority_leximin_reversal :
  PhilLib.Comparison.Reversal
    (fun x y => PhilLib.Distribution.Additive PhilLib.Distribution.priority.val x.val y.val)
    fun x y => PhilLib.Distribution.Leximin x.val y.val
```

### [`PhilLib.Distribution.priority_total_reversal`](../PhilLib/Ethics/Distribution.lean#L154)

On the bounded domain, priority favors (2,2) over (0,5), reversing the total.

```lean
PhilLib.Distribution.priority_total_reversal :
  PhilLib.Comparison.Reversal
    (fun x y => PhilLib.Distribution.Additive PhilLib.Distribution.priority.val x.val y.val)
    fun x y => PhilLib.Distribution.Total x.val y.val
```

### [`PhilLib.Newcomb.standard_reversal`](../PhilLib/Decision/Newcomb.lean#L185)

A 90 percent predictor reverses the two strict judgments at the standard stakes.

```lean
PhilLib.Newcomb.standard_reversal :
  PhilLib.Comparison.Reversal
    (PhilLib.Newcomb.EDT (PhilLib.Newcomb.symmetric PhilLib.Newcomb.standard 9 1 ⋯))
    (PhilLib.Newcomb.CDT (PhilLib.Newcomb.symmetric PhilLib.Newcomb.standard 9 1 ⋯))
```

### [`PhilLib.Population.critical_average_reversal`](../PhilLib/Ethics/Population.lean#L117)

An addition above the critical level can still fall below an existing mean.

```lean
PhilLib.Population.critical_average_reversal (c : Nat) :
  PhilLib.Comparison.Reversal (PhilLib.Population.Critical c) PhilLib.Population.Average
```

### [`PhilLib.Population.critical_leximin_reversal`](../PhilLib/Ethics/Population.lean#L152)

At any constant critical level, the same two-person conflict with leximin persists.

```lean
PhilLib.Population.critical_leximin_reversal (c : Nat) :
  PhilLib.Comparison.Reversal PhilLib.Distribution.Leximin fun x y =>
    PhilLib.Population.Critical c (PhilLib.Population.ofTwo x) (PhilLib.Population.ofTwo y)
```

### [`PhilLib.Population.critical_total_reversal`](../PhilLib/Ethics/Population.lean#L112)

If at least one positive level lies below the critical level, adding such a
life reverses the comparison between total and critical-level value.

```lean
PhilLib.Population.critical_total_reversal {c : Nat} (hc : 1 < c) :
  PhilLib.Comparison.Reversal PhilLib.Population.Total (PhilLib.Population.Critical c)
```

### [`PhilLib.Population.mere_addition_reversal`](../PhilLib/Ethics/Population.lean#L105)

Mere addition at a positive welfare level below the existing mean
gives opposite strict verdicts under total and average utilitarianism.

```lean
PhilLib.Population.mere_addition_reversal :
  PhilLib.Comparison.Reversal PhilLib.Population.Total PhilLib.Population.Average
```
