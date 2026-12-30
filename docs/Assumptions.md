# Which assumptions change the comparison?

[Relation graph](Graph.html) · [Semantic boundaries](SemanticAudit.md) · [Source attributions](Derivations.md) · [Download records](Relationships.json)

This review covers 246 of 1103 comparisons. Lean exposed a proof argument, a direct subtype carrier or both. The [complementary review](Implicit.md) examines assumptions in definitions, structure fields and model choices for the remaining comparisons. The numbers below count statements, not independent philosophical theses.

Each entry links the public proof to one or more of 252 distinct Lean examples. A test may illuminate several comparisons. The new tests are local deductions. An attribution link concerns the original theorem. The connection to a philosophical reading awaits independent review.

## Reading the tests

Check the quantifiers before removing a premise. For an equivalence, test the two directions separately. For a conflict, keep both individual realizations and ask whether a joint realization becomes possible. Losing an individual witness also defeats conflict. For a strict implication, check the positive witness and the counterexample to the converse.

A countermodel refutes the stated relaxation. A sufficient replacement need not be weakest. Only an explicit converse warrants necessity on the indicated class. A subtype can make an expression well-defined, so deleting it may first require a new interpretation.

## Reusable results

The library includes the following deductions as named theorems. Their original comparison statements remain available. For a [cross-module test](../PhilLibTest/Reach.lean), take a serial frame and an inhabited outer domain. Agreement of both Barcan schemata for all local domain assignments is equivalent to agreement of possibility with actuality on every stable proposition at every point. Each condition reduces to a directed return path for every edge. A dead end breaks the link.

- [`PhilLib.Counterfactual.cemFor_recovery_iff`](../PhilLib/Logic/Counterfactual.lean#L182) · [Attribution](Derivations.md#origin-phillibcounterfactualcemfor_iff)
- [`PhilLib.Counterfactual.cemFor_of_cem`](../PhilLib/Logic/Counterfactual.lean#L163) · [Attribution](Derivations.md#origin-phillibcounterfactualcemfor_iff)
- [`PhilLib.Counterfactual.cemFor_success_iff`](../PhilLib/Logic/Counterfactual.lean#L199) · [Attribution](Derivations.md#origin-phillibcounterfactualcemfor_iff)
- [`PhilLib.Counterfactual.cemFor_pair_iff`](../PhilLib/Logic/Counterfactual.lean#L168) · [Attribution](Derivations.md#origin-phillibcounterfactualcemfor_iff)
- [`PhilLib.Epistemology.BeliefScope.reversed_conflict_iff`](../PhilLib/Epistemology/BeliefScope.lean#L330) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopereversed_conflict_iff)
- [`PhilLib.Inventory.joint_range_iff`](../PhilLib/Metaphysics/Actualism.lean#L149) · [Attribution](Derivations.md#origin-phillibinventoryjoint_range_iff)
- [`PhilLib.Language.Designation.guarded_iff`](../PhilLib/Language/Designation.lean#L51) · [Attribution](Derivations.md#origin-philliblanguagedesignationgraph_iff)
- [`PhilLib.Language.Designation.required_iff`](../PhilLib/Language/Designation.lean#L76) · [Attribution](Derivations.md#origin-philliblanguagedesignationgraph_iff)
- [`PhilLib.Language.Designation.joint_iff`](../PhilLib/Language/Designation.lean#L120) · [Attribution](Derivations.md#origin-philliblanguagedesignationstable_iff)
- [`PhilLib.Language.Designation.stable_iff`](../PhilLib/Language/Designation.lean#L102) · [Attribution](Derivations.md#origin-philliblanguagedesignationstable_iff)
- [`PhilLib.Newcomb.recommendation_conflict_iff`](../PhilLib/Decision/Newcomb.lean#L211) · [Attribution](Derivations.md#origin-phillibnewcombrecommendation_conflict_iff)
- [`PhilLib.Ontological.possibility_necessity_iff`](../PhilLib/Religion/Ontological.lean#L204) · [Attribution](Derivations.md#origin-phillibontologicalstable_along)
- [`PhilLib.Ontological.premises_conflict_iff`](../PhilLib/Religion/Ontological.lean#L186) · [Attribution](Derivations.md#origin-phillibontologicalstable_along)
- [`PhilLib.Ontological.stable_along`](../PhilLib/Religion/Ontological.lean#L181) · [Attribution](Derivations.md#origin-phillibontologicalstable_along)
- [`PhilLib.Ontological.stable_forward_iff`](../PhilLib/Religion/Ontological.lean#L232) · [Attribution](Derivations.md#origin-phillibontologicalstable_along)
- [`PhilLib.Ontological.stable_reverse_iff`](../PhilLib/Religion/Ontological.lean#L244) · [Attribution](Derivations.md#origin-phillibontologicalstable_along)
- [`PhilLib.Population.critical_total_reversal_iff`](../PhilLib/Ethics/Population.lean#L166) · [Attribution](Derivations.md#origin-phillibpopulationcritical_total_reversal_iff)
- [`PhilLib.Population.larger_critical_total_iff`](../PhilLib/Ethics/Population.lean#L178) · [Attribution](Derivations.md#origin-phillibpopulationcritical_total_reversal_iff)
- [`PhilLib.Quantified.equivalence_iff_return`](../PhilLib/Logic/Quantified.lean#L142) · [Attribution](Derivations.md#origin-phillibquantifiedequivalence_iff_return)
- [`PhilLib.Nicod.white_shoe_conflict_iff`](../PhilLib/Science/NicodDirect.lean#L99) · [Attribution](Derivations.md#origin-phillibnicodwhite_shoe_conflict_iff)
- [`PhilLib.SuccessorTests.BooleanTests.exceptOn`](../PhilLib/Logic/SuccessorTests.lean#L130) · [Attribution](Derivations.md#origin-phillibsuccessortestsbooleantestsexcepton)

## Coverage

| Relation | Results | Proof arguments only | Subtype only | Both | Distinct tests |
| --- | ---: | ---: | ---: | ---: | ---: |
| Compatible | 1 | 0 | 1 | 0 | 1 |
| Conflict | 25 | 5 | 15 | 5 | 44 |
| Equivalent | 113 | 53 | 49 | 11 | 133 |
| Implies | 34 | 19 | 15 | 0 | 46 |
| Independent | 12 | 1 | 10 | 1 | 10 |
| MinimalConflict | 1 | 1 | 0 | 0 | 2 |
| Reversal | 1 | 1 | 0 | 0 | 1 |
| Separates | 5 | 1 | 4 | 0 | 6 |
| Strict | 41 | 15 | 25 | 1 | 50 |
| Trilemma | 13 | 5 | 8 | 0 | 14 |

## By field

[Action (5)](#area-action) · [Aesthetics (3)](#area-aesthetics) · [Decision (6)](#area-decision) · [Epistemology (58)](#area-epistemology) · [Ethics (17)](#area-ethics) · [Foundations (1)](#area-foundations) · [Language (26)](#area-language) · [Law (3)](#area-law) · [Logic (24)](#area-logic) · [Metaethics (1)](#area-metaethics) · [Metaphysics (66)](#area-metaphysics) · [Mind (8)](#area-mind) · [PhilosophyOfMathematics (6)](#area-philosophyofmathematics) · [Politics (2)](#area-politics) · [Religion (8)](#area-religion) · [Science (12)](#area-science)

## Conflicts

[`Abstraction.criterion_conflict`](#limit-phillibabstractioncriterion_conflict) · [`Constitution.temporal_conflict`](#limit-phillibconstitutiontemporal_conflict) · [`Credence.dogmatic_conflict`](#limit-phillibcredencedogmatic_conflict) · [`Decision.Urn.sure_conflict`](#limit-phillibdecisionurnsure_conflict) · [`Dependence.asymmetric_conflict`](#limit-phillibdependenceasymmetric_conflict) · [`Epistemology.BeliefScope.definition_conflict`](#limit-phillibepistemologybeliefscopedefinition_conflict) · [`Epistemology.BeliefScope.reversed_conflict`](#limit-phillibepistemologybeliefscopereversed_conflict) · [`Interactions.ties_conflict`](#limit-phillibinteractionsties_conflict) · [`Inventory.range_conflict`](#limit-phillibinventoryrange_conflict) · [`Language.Designation.stable_conflict`](#limit-philliblanguagedesignationstable_conflict) · [`Language.Externalism.twin_conflict`](#limit-philliblanguageexternalismtwin_conflict) · [`Language.Transmission.descriptive_conflict`](#limit-philliblanguagetransmissiondescriptive_conflict) · [`Laws.governance_conflict`](#limit-philliblawsgovernance_conflict) · [`Mereology.atomism_conflict`](#limit-phillibmereologyatomism_conflict) · [`Newcomb.recommendation_conflict`](#limit-phillibnewcombrecommendation_conflict) · [`Ontological.premises_conflict`](#limit-phillibontologicalpremises_conflict) · [`Persistence.persistence_conflict`](#limit-phillibpersistencepersistence_conflict) · [`Qualities.sharing_conflict`](#limit-phillibqualitiessharing_conflict) · [`Ravens.nonraising_conflict`](#limit-phillibravensnonraising_conflict) · [`Recognition.incorporation_conflict`](#limit-phillibrecognitionincorporation_conflict) · [`SleepingBeauty.positive_tuesday_conflict`](#limit-phillibsleepingbeautypositive_tuesday_conflict) · [`Taste.correctness_conflict`](#limit-phillibtastecorrectness_conflict) · [`TemporalOntology.growing_eternal`](#limit-phillibtemporalontologygrowing_eternal) · [`TemporalOntology.present_eternal`](#limit-phillibtemporalontologypresent_eternal) · [`TemporalOntology.present_growing`](#limit-phillibtemporalontologypresent_growing)

<a id="area-action"></a>

## Action

<a id="limit-phillibhistoriesfine_iff"></a>

### Equivalent · `Histories.fine_iff`

[Original proof](../PhilLib/Action/Histories.lean#L50) · [Diagram](Graph.html#PhilLib.Histories.fine_iff) · [Attribution](Derivations.md#origin-phillibhistoriessettled_iff)

**Carrier**  `{ m // ∀ (i j : H), PhilLib.Histories.access m i j → m.act (m.future i) = m.act (m.future j) → m.future i = m.future j }` (restricted)

Fixing the entire future fixes the act under any coding. The converse needs acts to distinguish futures only among histories with identical past and laws.

Two such histories can differ in the future while a constant action map hides the difference. The action is settled and the future remains undetermined.

[Lean · coarse acts](../PhilLibTest/PracticalLimits.lean#L400)

<a id="limit-phillibhistoriessource_strict"></a>

### Strict · `Histories.source_strict`

[Original proof](../PhilLib/Action/Histories.lean#L109) · [Diagram](Graph.html#PhilLib.Histories.source_strict) · [Attribution](Derivations.md#origin-phillibhistoriessource_strict)

**Carrier**  `PhilLib.Agency.Situation`

- Binder 2 · `owns PhilLib.Agency.standby`
- Binder 3 · `owns PhilLib.Agency.openChoice`

Adding alternatives entails the source condition by projection. Ownership in the standby case supplies failure of the converse. Ownership in open choice supplies a positive instance.

The exact witness requirements allow any owned unblocked decision with an alternative and any owned unblocked decision without one. The model does not infer ownership from the absence of intervention.

[Lean · ownership](../PhilLibTest/PracticalLimits.lean#L407)

<a id="limit-phillibinitiationorigin_iff"></a>

### Equivalent · `Initiation.origin_iff`

[Original proof](../PhilLib/Action/Initiation.lean#L46) · [Diagram](Graph.html#PhilLib.Initiation.origin_iff) · [Attribution](Derivations.md#origin-phillibinitiationevent_iff)

**Carrier**  `{ m // ¬PhilLib.Initiation.Event m }` (restricted)

An immediate agent cause always supplies a source. The no-event restriction eliminates a mediated source by excluding the final link to the target.

A relay provides an agent source and an event cause without direct production by an agent. This obstruction concerns mediation rather than multiple simultaneous direct causes.

[Lean · relay](../PhilLibTest/PracticalLimits.lean#L421)

<a id="limit-phillibintentionleast"></a>

### Implies · `Intention.least`

[Original proof](../PhilLib/Action/Intention.lean#L24) · [Diagram](Graph.html#PhilLib.Intention.least) · [Attribution](Derivations.md#origin-phillibintentionleast)

**Carrier**  `D`

- Binder 4 · `PhilLib.Comparison.Implies p.aim q`
- Binder 5 · `∀ (d e : D), p.meansTo d e → q e → q d`

Every goal must lie in the proposed upper bound. Full means closure also tests ends outside the intended plan, though induction never reaches them.

Restrict the closure step to intended ends. The resulting conditions are jointly necessary and sufficient. Foreseeing an effect supplies neither constructor.

[Lean · means closure](../PhilLibTest/PracticalLimits.lean#L427)

<a id="limit-phillibreasonsno_deviance"></a>

### Equivalent · `Reasons.no_deviance`

[Original proof](../PhilLib/Action/Reasons.lean#L98) · [Diagram](Graph.html#PhilLib.Reasons.no_deviance) · [Attribution](Derivations.md#origin-phillibreasonsplan_iff)

**Carrier**  `D`

- Binder 4 · `∀ (d : D) (r : R), (e d).taken r → (e d).causes r → (e d).guides r`

A guiding motive already causes the action. The converse in the theorem promotes every taken cause to a guiding reason, although the conclusion only asks for one guide.

In one episode a guided motive and a deviant taken cause coexist. Both existential descriptions hold without universal nondeviance. The reasons need not be identical.

[Lean · mixed motives](../PhilLibTest/PracticalLimits.lean#L440)

<a id="area-aesthetics"></a>

## Aesthetics

<a id="limit-phillibtasteanchor_iff"></a>

### Equivalent · `Taste.anchor_iff`

[Original proof](../PhilLib/Aesthetics/Standing.lean#L82) · [Diagram](Graph.html#PhilLib.Taste.anchor_iff) · [Attribution](Derivations.md#origin-phillibtasteanchor_iff)

**Carrier**  `J → V`

- Binder 5 · `q i`

A qualified anchor lets pairwise consensus identify the value reported by the designated judge. Agreement with one judge implies pairwise consensus without requiring that judge to qualify.

For proposition-valued reports the exact condition requires the anchor to qualify whenever any judge does. With a nonempty panel use qualification itself as the report. With an empty panel both tests pass vacuously.

[Lean · anchor exact](../PhilLibTest/LogicLimits.lean#L303)

<a id="limit-phillibtasteconsensus_iff"></a>

### Equivalent · `Taste.consensus_iff`

[Original proof](../PhilLib/Aesthetics/Judgment.lean#L69) · [Diagram](Graph.html#PhilLib.Taste.consensus_iff) · [Attribution](Derivations.md#origin-phillibtastestandard_iff)

**Carrier**  `J → V`

- Binder 5 · `PhilLib.Taste.Agrees d`

When all descriptions coincide, determination forces all verdicts to coincide. Agreed verdicts are determined by any descriptions. The reverse test for necessity depends on the expressive range available to verdicts.

When verdicts can use the description type, take the description itself as the verdict. This forces consensus of descriptions. For a singleton verdict type there is no such separating test for distinct descriptions.

[Lean · consensus exact](../PhilLibTest/LogicLimits.lean#L298)

<a id="limit-phillibtastecorrectness_conflict"></a>

### Conflict · `Taste.correctness_conflict`

[Original proof](../PhilLib/Aesthetics/Judgment.lean#L87) · [Diagram](Graph.html#PhilLib.Taste.correctness_conflict) · [Attribution](Derivations.md#origin-phillibtastedisagreement_independent)

**Carrier**  `J → V`

- Binder 4 · `¬PhilLib.Taste.Agrees r`

Disagreement prevents a panel from both repeating its responses and reporting a fixed verdict everywhere. The two individually realizable prescriptions need only differ at one judge. Fixing the target verdict matters.

For a given target, conflict is equivalent to at least one response differing from it. Unanimous responses can therefore suffice for conflict, and unanimous agreement with the target yields a common verdict function.

[Lean · verdict exact](../PhilLibTest/LogicLimits.lean#L288)

<a id="area-decision"></a>

## Decision

<a id="limit-phillibdecisionurnsure_conflict"></a>

### Conflict · `Decision.Urn.sure_conflict`

[Original proof](../PhilLib/Decision/Ambiguity.lean#L141) · [Diagram](Graph.html#PhilLib.Decision.Urn.sure_conflict) · [Attribution](Derivations.md#origin-phillibdecisionurnsure_conflict)

**Carrier**  `{ r // PhilLib.Decision.Urn.Asymmetric r }` (restricted)

Cancellation transports the first comparison to the yellow-prize pair. Only a ban on reversing that pair is used. Both original witnesses satisfy global asymmetry.

Replace asymmetry by irreflexivity. Inequality of payouts on red satisfies cancellation and the Ellsberg pattern. Such a relation fails to be a strict preference.

[Lean · urn pair](../PhilLibTest/PracticalLimits.lean#L73) · [Lean · urn joint](../PhilLibTest/PracticalLimits.lean#L80)

<a id="limit-phillibdecisionaffine_iff"></a>

### Equivalent · `Decision.affine_iff`

[Original proof](../PhilLib/Decision/Lottery.lean#L82) · [Diagram](Graph.html#PhilLib.Decision.affine_iff) · [Attribution](Derivations.md#origin-phillibdecisionaffine_total)

**Carrier**  `PhilLib.Decision.Lottery X × PhilLib.Decision.Lottery X`

- Binder 4 · `0 < a`

Positive slope permits reflection of inequalities after translation cancels by cross multiplication. Both lotteries have positive ticket counts. A zero slope still preserves weak comparisons in the forward direction from the old scale.

The sure outcomes zero and one are tied by a flat transformation. The transformed comparison no longer implies the original comparison.

[Lean · flat scale](../PhilLibTest/PracticalLimits.lean#L255)

<a id="limit-phillibdecisionindependence"></a>

### Equivalent · `Decision.independence`

[Original proof](../PhilLib/Decision/Lottery.lean#L54) · [Diagram](Graph.html#PhilLib.Decision.independence) · [Attribution](Derivations.md#origin-phillibdecisioncertain_iff)

**Carrier**  `PhilLib.Decision.Lottery X`

- Binder 5 · `p.tickets.length = q.tickets.length`

Equal list lengths ensure a common pooling proportion. Appending the same list then adds equal totals under a common denominator and permits cancellation.

One ticket paying one and two tickets paying one initially tie. Appending one losing ticket to each breaks the tie. The mixing weights changed, so this does not refute independence for fixed weights.

[Lean · uneven pool](../PhilLibTest/PracticalLimits.lean#L262)

<a id="limit-phillibdecisionranking_iff"></a>

### Equivalent · `Decision.ranking_iff`

[Original proof](../PhilLib/Decision/Subjective.lean#L120) · [Diagram](Graph.html#PhilLib.Decision.ranking_iff) · [Attribution](Derivations.md#origin-phillibdecisionrepresentation)

**Carrier**  `(W → X) × (W → X)`

- Binder 9 · `PhilLib.Decision.Represents u m b`

The proof rewrites both weighted totals by a common score multiplier and uses positivity of that multiplier. The positive mass field of Represents is not used for the comparison itself.

The proof works with any positive common multiplier and the score equations alone. This is an ordinal consequence, without a converse identifying the weights from the preorder.

[Lean · scale only](../PhilLibTest/PracticalLimits.lean#L268)

<a id="limit-phillibnewcombrecommendation_conflict"></a>

### Conflict · `Newcomb.recommendation_conflict`

[Original proof](../PhilLib/Decision/Newcomb.lean#L180) · [Diagram](Graph.html#PhilLib.Newcomb.recommendation_conflict) · [Attribution](Derivations.md#origin-phillibnewcombrecommendation_conflict)

**Carrier**  `{ r // ∀ (a b : PhilLib.Newcomb.Act), r a b → ¬r b a }` (restricted)

- Binder 2 · `PhilLib.Newcomb.AboveThreshold p`

[Library · `Newcomb.recommendation_conflict_iff`](../PhilLib/Decision/Newcomb.lean#L211)

Holding contents fixed makes two boxes causally preferable. A strict evidential advantage for one box forces opposite recommendations. Each rule separately defines an asymmetric relation.

On these two acts conflict holds exactly above the threshold. At a tie the causal order extends the strict evidential part. Allow both directions between distinct acts and even above threshold a joint recommendation exists.

[Lean · threshold exact](../PhilLibTest/PracticalLimits.lean#L57) · [Lean · opposite acts](../PhilLibTest/PracticalLimits.lean#L64)

<a id="limit-phillibsleepingbeautypositive_tuesday_conflict"></a>

### Conflict · `SleepingBeauty.positive_tuesday_conflict`

[Original proof](../PhilLib/Decision/SleepingBeauty.lean#L179) · [Diagram](Graph.html#PhilLib.SleepingBeauty.positive_tuesday_conflict) · [Attribution](Derivations.md#origin-phillibsleepingbeautyboth_halves_iff)

**Carrier**  `{ w // 0 < w.t2 }` (restricted)

A positive Tuesday weight rules out a shared half. Other restrictions can do so too, including exclusion of all assignments with equal Monday weights.

For an arbitrary background, characterize compatibility exactly by an admitted equal Monday split with zero Tuesday weight.

[Lean · cc monday](../PhilLibTest/CaseLimits.lean#L30)

<a id="area-epistemology"></a>

## Epistemology

<a id="limit-phillibarmchairreductio"></a>

### Implies · `Armchair.reductio`

[Original proof](../PhilLib/Epistemology/Armchair.lean#L45) · [Diagram](Graph.html#PhilLib.Armchair.reductio) · [Attribution](Derivations.md#origin-phillibarmchairreductio)

**Carrier**  `{ x // PhilLib.Armchair.Deduction x }` (restricted)

The carrier supplies modus ponens for all available contents. Only the application from the thought and its environmental conditional to the environmental conclusion occurs. General factivity does no work in that application.

Withhold this step. The premises-only case retains both truths, factivity and separate availability while the environmental conclusion remains unavailable.

[Lean · ep armchair open](../PhilLibTest/EpistemicLimits.lean#L609)

<a id="limit-phillibbeliefrevisionconditional_expansion"></a>

### Equivalent · `BeliefRevision.conditional_expansion`

[Original proof](../PhilLib/Epistemology/BeliefRevision.lean#L141) · [Diagram](Graph.html#PhilLib.BeliefRevision.conditional_expansion) · [Attribution](Derivations.md#origin-phillibbeliefrevisionranked_success)

**Carrier**  `W`

- Binder 6 · `∃ v, PhilLib.BeliefRevision.expand (PhilLib.BeliefRevision.revise r w p) q v`

Filtering selected p-worlds always yields joint minima. The reverse uses a best p-world satisfying q to bound the rank of any joint minimum.

Under natural-number rankings it suffices and is necessary to require a surviving best p-world whenever p and q are jointly possible. Both selections can be empty.

[Lean · ep revision filter](../PhilLibTest/EpistemicLimits.lean#L14)

<a id="limit-phillibbeliefrevisionvacuity"></a>

### Equivalent · `BeliefRevision.vacuity`

[Original proof](../PhilLib/Epistemology/BeliefRevision.lean#L155) · [Diagram](Graph.html#PhilLib.BeliefRevision.vacuity) · [Attribution](Derivations.md#origin-phillibbeliefrevisionranked_success)

**Carrier**  `W`

- Binder 5 · `∃ v, PhilLib.BeliefRevision.expand (PhilLib.BeliefRevision.prior r w) p v`

Every prior minimum satisfying the input survives revision. The reverse uses a surviving prior minimum to bound all revised worlds.

Agreement is equivalent to requiring a surviving prior world whenever the input is possible. An impossible input gives agreement without any survivor.

[Lean · ep revision prior](../PhilLibTest/EpistemicLimits.lean#L26)

<a id="limit-phillibcredencedogmatic_conflict"></a>

### Conflict · `Credence.dogmatic_conflict`

[Original proof](../PhilLib/Epistemology/Conditionalization.lean#L210) · [Diagram](Graph.html#PhilLib.Credence.dogmatic_conflict) · [Attribution](Derivations.md#origin-phillibcredenceupdate_strict)

**Carrier**  `{ x // PhilLib.Credence.Coherent x }` (restricted)

Coherence restricts the candidate posterior. A prior zero for the designated atom persists through exact conditioning on positive news by monotonicity of the coherent prior.

The conflict with positive posterior mass persists over unrestricted posteriors, including individual feasibility. Switching to the flat prior with news and atom fixed gives a coherent joint model.

[Lean · ep dogmatic unrestricted](../PhilLibTest/EpistemicLimits.lean#L43) · [Lean · ep dogmatic prior](../PhilLibTest/EpistemicLimits.lean#L51)

<a id="limit-phillibcredencemixture_iff"></a>

### Equivalent · `Credence.mixture_iff`

[Original proof](../PhilLib/Epistemology/Jeffrey.lean#L45) · [Diagram](Graph.html#PhilLib.Credence.mixture_iff) · [Attribution](Derivations.md#origin-phillibcredencemixture_iff)

**Carrier**  `{ x // PhilLib.Credence.Coherent x }` (restricted)

- Binder 4 · `PhilLib.Credence.Coherent b`
- Binder 5 · `0 < b.quote e`
- Binder 6 · `0 < b.quote (PhilLib.Credence.outside e)`

From rigidity the mixture requires only splitting posterior prices across the partition. In reverse a zero prior price for the empty event removes cross-terms. Each positive cell price cancels when recovering stability on the opposite cell.

Forward transfer survives without either positivity premise under the splitting equation. Keep both books coherent and set complementary prior mass to zero. The concentrated prior and flat posterior then satisfy the cleared equation while violating rigidity on news.

[Lean · ep mixture split](../PhilLibTest/EpistemicLimits.lean#L101) · [Lean · ep mixture cancel](../PhilLibTest/EpistemicLimits.lean#L109)

<a id="limit-phillibcredenceratios_iff"></a>

### Equivalent · `Credence.ratios_iff`

[Original proof](../PhilLib/Epistemology/Conditionalization.lean#L117) · [Diagram](Graph.html#PhilLib.Credence.ratios_iff) · [Attribution](Derivations.md#origin-phillibcredencecertain_meet)

**Carrier**  `{ x // PhilLib.Credence.Coherent x }` (restricted)

- Binder 4 · `0 < b.quote e`

Updating forces certainty and the ratio equations on any posterior. Conversely only stability against the whole evidence cell is needed once positivity permits conditioning. Posterior coherence ensures intersecting with certain evidence preserves prices.

Replace posterior coherence by the intersection property. For a null prior event even a coherent, certain, ratio-preserving posterior can fail to update.

[Lean · ep ratios support](../PhilLibTest/EpistemicLimits.lean#L85) · [Lean · ep null event](../PhilLibTest/EpistemicLimits.lean#L58)

<a id="limit-phillibcredencesharp_iff"></a>

### Equivalent · `Credence.sharp_iff`

[Original proof](../PhilLib/Epistemology/Jeffrey.lean#L80) · [Diagram](Graph.html#PhilLib.Credence.sharp_iff) · [Attribution](Derivations.md#origin-phillibcredencesharp_strict)

**Carrier**  `{ x // PhilLib.Credence.Coherent x }` (restricted)

- Binder 4 · `0 < b.quote e`

For coherent posteriors certainty eliminates all prices in the opposite cell. Reverse transfer uses only stability inside the certain cell, certainty and the fact that intersecting with it preserves prices.

One-cell stability with support suffices for reconstruction on positive evidence. Dropping prior positivity permits a certain posterior satisfying both cell equations while Update fails.

[Lean · ep ratios support](../PhilLibTest/EpistemicLimits.lean#L85) · [Lean · ep null event](../PhilLibTest/EpistemicLimits.lean#L58)

<a id="limit-phillibcredencesharp_strict"></a>

### Strict · `Credence.sharp_strict`

[Original proof](../PhilLib/Epistemology/Jeffrey.lean#L102) · [Diagram](Graph.html#PhilLib.Credence.sharp_strict) · [Attribution](Derivations.md#origin-phillibcredencesharp_strict)

**Carrier**  `{ x // PhilLib.Credence.Coherent x }` (restricted)

With the flat prior every exact update automatically has a coherent posterior. The rigidity-only witness redistributes mass across cells without reaching certainty.

Remove posterior coherence. The same witness and a positive update survive and every update remains rigid. Strictness here is for the selected prior and news.

[Lean · ep rigid unrestricted](../PhilLibTest/EpistemicLimits.lean#L95)

<a id="limit-phillibcredencestable_ratios"></a>

### Equivalent · `Credence.stable_ratios`

[Original proof](../PhilLib/Epistemology/Jeffrey.lean#L31) · [Diagram](Graph.html#PhilLib.Credence.stable_ratios) · [Attribution](Derivations.md#origin-phillibcredencemixture_iff)

**Carrier**  `PhilLib.Credence.Book W`

- Binder 4 · `0 < b.quote e`

Deriving ratio preservation from cell stability cancels the old price of the cell. The reverse compares with the whole event without cancellation.

The reverse holds at zero. With unconstrained books the whole cell can have price zero while different proper parts carry incompatible prices. Such books violate monotonicity.

[Lean · ep ratios reverse](../PhilLibTest/EpistemicLimits.lean#L79) · [Lean · ep ratio zero](../PhilLibTest/EpistemicLimits.lean#L657)

<a id="limit-phillibcredenceupdate_iff"></a>

### Equivalent · `Credence.update_iff`

[Original proof](../PhilLib/Epistemology/Conditionalization.lean#L40) · [Diagram](Graph.html#PhilLib.Credence.update_iff) · [Attribution](Derivations.md#origin-phillibcredenceupdate_iff)

**Carrier**  `PhilLib.Credence.Book W`

- Binder 4 · `0 < b.quote e`

The conditional book takes the old evidence price as its positive scale. Agreement then restates the update equation in those units. Positivity is part of the type of that book.

Without constructing the canonical book, existence of any updating book is equivalent to a positive prior price. A zero denominator prevents every exact update.

[Lean · ep update domain](../PhilLibTest/EpistemicLimits.lean#L671)

<a id="limit-phillibcredenceweak_iff"></a>

### Equivalent · `Credence.weak_iff`

[Original proof](../PhilLib/Epistemology/DutchBook.lean#L171) · [Diagram](Graph.html#PhilLib.Credence.weak_iff) · [Attribution](Derivations.md#origin-phillibcredenceweak_iff)

**Carrier**  `PhilLib.Credence.Book W`

- Binder 3 · `Nonempty W`

Nonemptiness turns a sure loss into a weak loss by furnishing a state of strict loss. The reverse receives that state from the alleged weak book. Regularity matters at that state.

On the empty space weak loss has no strict witness. A scale-one zero-quote book avoids weak books despite violating normalization.

[Lean · ep weak empty](../PhilLibTest/EpistemicLimits.lean#L124)

<a id="limit-phillibepistemologybeliefscopeawareness_iff"></a>

### Equivalent · `Epistemology.BeliefScope.awareness_iff`

[Original proof](../PhilLib/Epistemology/BeliefScope.lean#L52) · [Diagram](Graph.html#PhilLib.Epistemology.BeliefScope.awareness_iff) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopeawareness_iff)

**Carrier**  `PhilLib.Relation W`

- Binder 3 · `PhilLib.Epistemology.KD45 B`

Knowing one's beliefs requires inclusion of the destination belief row in the source row along each knowledge edge. Equality implies this without KD45. Seriality and equality of rows along belief edges yield equality in the forward direction.

Symmetry of knowledge suffices for all belief frames. With arbitrary knowledge, a live point admitting a dead point can preserve awareness while changing rows, even with transitive Euclidean belief.

[Lean · ep awareness symmetric](../PhilLibTest/EpistemicLimits.lean#L192) · [Lean · ep awareness dead](../PhilLibTest/EpistemicLimits.lean#L200)

<a id="limit-phillibepistemologybeliefscopebounds_iff"></a>

### Equivalent · `Epistemology.BeliefScope.bounds_iff`

[Original proof](../PhilLib/Epistemology/BeliefScope.lean#L80) · [Diagram](Graph.html#PhilLib.Epistemology.BeliefScope.bounds_iff) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopeawareness_iff)

**Carrier**  `PhilLib.Relation W`

- Binder 3 · `PhilLib.Epistemology.KD45 B`

The lower bound packages reflexivity and inclusion of belief alternatives without KD45. Only the upper bound uses the step from awareness to equality of rows. Neither bound requires transitive knowledge.

On a nonserial transitive Euclidean belief frame both bridges and epistemic reflexivity hold yet the upper bound fails. Symmetric knowledge restores row equality independently of the belief frame.

[Lean · ep awareness dead](../PhilLibTest/EpistemicLimits.lean#L200) · [Lean · ep awareness symmetric](../PhilLibTest/EpistemicLimits.lean#L192)

<a id="limit-phillibepistemologybeliefscopedefinition_conflict"></a>

### Conflict · `Epistemology.BeliefScope.definition_conflict`

[Original proof](../PhilLib/Epistemology/BeliefScope.lean#L318) · [Diagram](Graph.html#PhilLib.Epistemology.BeliefScope.definition_conflict) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopeexpresses_cell_iff)

**Carrier**  `{ x // PhilLib.Epistemology.BeliefScope.Bridges B x ∧ PhilLib.Frame.S4 x }` (restricted)

- Binder 5 · `PhilLib.Epistemology.KD45 B`
- Binder 6 · `¬PhilLib.Frame.T B`

With KD45 belief, a reflexive expansion containing belief edges and definable by a belief formula must be true belief. Negative introspection makes it S5. Separate witnesses are the cell relation and the reflexive closure of belief.

Drop epistemic transitivity and the awareness bridge together. Conflict is equivalent to nonfactivity of belief. Without epistemic reflexivity the belief box suffices. Dropping inclusion admits identity knowledge.

[Lean · ep definition exact](../PhilLibTest/EpistemicLimits.lean#L153) · [Lean · ep definition reflexive](../PhilLibTest/EpistemicLimits.lean#L172) · [Lean · ep definition inclusion](../PhilLibTest/EpistemicLimits.lean#L180)

<a id="limit-phillibepistemologybeliefscopeexpresses_iff_lower"></a>

### Equivalent · `Epistemology.BeliefScope.expresses_iff_lower`

[Original proof](../PhilLib/Epistemology/BeliefScope.lean#L281) · [Diagram](Graph.html#PhilLib.Epistemology.BeliefScope.expresses_iff_lower) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopelocality)

**Carrier**  `{ x // PhilLib.Frame.Reflexive x ∧ PhilLib.Epistemology.KnowledgeImpliesBelief x B }` (restricted)

- Binder 5 · `PhilLib.Frame.Transitive B`

For definable knowledge, locality bounds observation by the current point and direct belief alternatives. Transitivity licenses that bound at arbitrary depth. Reflexivity and inclusion give the opposite containment. The true-belief formula needs none of these premises.

On a reflexive successor frame on natural numbers two boxes define the squared relation, reaching beyond the reflexive closure. The biased frame also separates the two requirements on epistemic candidates.

[Lean · ep expression depth](../PhilLibTest/EpistemicLimits.lean#L636) · [Lean · ep definition reflexive](../PhilLibTest/EpistemicLimits.lean#L172) · [Lean · ep definition inclusion](../PhilLibTest/EpistemicLimits.lean#L180)

<a id="limit-phillibepistemologybeliefscopeinclusion_iff"></a>

### Equivalent · `Epistemology.BeliefScope.inclusion_iff`

[Original proof](../PhilLib/Epistemology/BeliefScope.lean#L66) · [Diagram](Graph.html#PhilLib.Epistemology.BeliefScope.inclusion_iff) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopeawareness_iff)

**Carrier**  `{ x // PhilLib.Frame.S5 x }` (restricted)

- Binder 3 · `PhilLib.Epistemology.KD45 B`

Two equal nonempty belief rows supply a common successor. Symmetry and transitivity of knowledge link their sources. In reverse every belief edge must lie within a cell, which follows from transitivity and Euclideanness of belief.

Two dead points share a row but can be distinguished by identity knowledge, which still entails belief. This deletes seriality while retaining transitivity, Euclideanness and S5 knowledge.

[Lean · ep cell dead](../PhilLibTest/EpistemicLimits.lean#L216)

<a id="limit-phillibepistemologybeliefscopeindependent_of_split"></a>

### Independent · `Epistemology.BeliefScope.independent_of_split`

[Original proof](../PhilLib/Epistemology/BeliefScope.lean#L180) · [Diagram](Graph.html#PhilLib.Epistemology.BeliefScope.independent_of_split) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopeindependent_of_split)

**Carrier**  `{ x // PhilLib.Frame.S5 x }` (restricted)

- Binder 3 · `PhilLib.Epistemology.KD45 B`
- Binder 7 · `PhilLib.Epistemology.BeliefScope.cell B x y`
- Binder 8 · `x ≠ y`
- Binder 9 · `¬PhilLib.Epistemology.BeliefScope.cell B x z`

A distinct same-cell pair lets identity knowledge violate inclusion. A different cell lets universal knowledge violate awareness. A crossing partition violates both, and the cell partition satisfies both.

An indiscrete partition rules out even incomparability. The library's split_of_incomparable recovers the entire existential split from two one-sided failures. The named worlds are dispensable.

[Lean · ep split necessary](../PhilLibTest/EpistemicLimits.lean#L626)

<a id="limit-phillibepistemologybeliefscopereversed_conflict"></a>

### Conflict · `Epistemology.BeliefScope.reversed_conflict`

[Original proof](../PhilLib/Epistemology/BeliefScope.lean#L166) · [Diagram](Graph.html#PhilLib.Epistemology.BeliefScope.reversed_conflict) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopereversed_conflict)

**Carrier**  `{ x // PhilLib.Frame.S5 x }` (restricted)

- Binder 3 · `PhilLib.Epistemology.KD45 B`
- Binder 4 · `¬PhilLib.Frame.T B`

[Library · `Epistemology.BeliefScope.reversed_conflict_iff`](../PhilLib/Epistemology/BeliefScope.lean#L330)

The reversed bridge uses a belief edge followed by a knowledge edge. With serial belief, S5 knowledge and inclusion, this forces equality. Individual feasibility follows from universal and identity knowledge respectively.

For any serial belief relation conflict is equivalent to failure of S5. For KD45 this reduces to nonfactivity. Dropping seriality admits empty belief and identity knowledge together.

[Lean · ep reversed exact](../PhilLibTest/EpistemicLimits.lean#L138) · [Lean · ep reversed dead](../PhilLibTest/EpistemicLimits.lean#L144)

<a id="limit-phillibepistemologybeliefscopes5_iff_cell"></a>

### Equivalent · `Epistemology.BeliefScope.s5_iff_cell`

[Original proof](../PhilLib/Epistemology/BeliefScope.lean#L109) · [Diagram](Graph.html#PhilLib.Epistemology.BeliefScope.s5_iff_cell) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopelower_admissible)

**Carrier**  `PhilLib.Relation W`

- Binder 3 · `PhilLib.Epistemology.KD45 B`

The forward identification combines awareness along symmetric knowledge edges with common-successor inclusion. It uses only seriality of belief. The converse needs every belief edge to preserve the row. Row equality supplies S5 and awareness.

Empty belief on two points leaves both bridges satisfied by identity knowledge while the cell relation is universal. This breaks uniqueness. Symmetric awareness still holds in that model.

[Lean · ep cell dead](../PhilLibTest/EpistemicLimits.lean#L216) · [Lean · ep awareness symmetric](../PhilLibTest/EpistemicLimits.lean#L192)

<a id="limit-phillibepistemologybeliefscopestrict_of_nonfactive"></a>

### Strict · `Epistemology.BeliefScope.strict_of_nonfactive`

[Original proof](../PhilLib/Epistemology/BeliefScope.lean#L156) · [Diagram](Graph.html#PhilLib.Epistemology.BeliefScope.strict_of_nonfactive) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopelower_admissible)

**Carrier**  `{ x // PhilLib.Epistemology.BeliefScope.Bridges B x }` (restricted)

- Binder 3 · `PhilLib.Epistemology.KD45 B`
- Binder 4 · `¬PhilLib.Frame.T B`

Every bridged S5 relation is S4. Nonfactive KD45 belief supplies distinct endpoints. The lower endpoint lacks S5 and the upper realizes it. Factivity forces coincidence.

On the same bridged carrier with KD45 fixed, strictness is equivalent to nonfactivity. Arbitrary S4 frames could fail symmetry independently of belief if the bridges were removed.

[Lean · ep scope strict](../PhilLibTest/EpistemicLimits.lean#L616)

<a id="limit-phillibepistemologyfitchscopestrongest_iff"></a>

### Equivalent · `Epistemology.FitchScope.strongest_iff`

[Original proof](../PhilLib/Epistemology/FitchScope.lean#L39) · [Diagram](Graph.html#PhilLib.Epistemology.FitchScope.strongest_iff) · [Attribution](Derivations.md#origin-phillibepistemologyfitchscopedistribute)

**Carrier**  `PhilLib.Epistemology.Record A T W`

- Binder 6 · `∃ p, P p ∧ p w ∧ ∀ (q : PhilLib.Intension W), P q → q w → PhilLib.Entails p q`

A common missed truth gives separate gaps by distribution. To reverse quantifiers the strongest admitted truth implies every missed truth. Weakening then prevents any observer from knowing it.

One observer at one date suffices for agreement on any vocabulary. With two observers the library's bits_strict gives separate gaps without a common gap.

[Lean · ep gap single](../PhilLibTest/EpistemicLimits.lean#L252) · [Lean · ep closure rule](../PhilLibTest/EpistemicLimits.lean#L240)

<a id="limit-phillibepistemologyfitchscopeweaken"></a>

### Implies · `Epistemology.FitchScope.weaken`

[Original proof](../PhilLib/Epistemology/FitchScope.lean#L31) · [Diagram](Graph.html#PhilLib.Epistemology.FitchScope.weaken) · [Attribution](Derivations.md#origin-phillibepistemologyfitchscopedistribute)

**Carrier**  `W`

- Binder 3 · `PhilLib.Epistemology.FactiveConjunctive K`
- Binder 6 · `PhilLib.Entails p q`

The known premise equals its conjunction with the weaker content extensionally. Eliminating the second conjunct supplies the conclusion. Factivity is unused.

For arbitrary operators preserving all entailments is equivalent to splitting known conjunctions. This isolates the closure condition without conjunction formation or factivity.

[Lean · ep closure rule](../PhilLibTest/EpistemicLimits.lean#L240)

<a id="limit-phillibepistemologyframescopefactive_agreement"></a>

### Equivalent · `Epistemology.FrameScope.factive_agreement`

[Original proof](../PhilLib/Epistemology/FrameScope.lean#L30) · [Diagram](Graph.html#PhilLib.Epistemology.FrameScope.factive_agreement) · [Attribution](Derivations.md#origin-phillibepistemologyframescopeinclusion)

**Carrier**  `{ x // PhilLib.Frame.T x }` (restricted)

The S5 to KD45 implication is unconditional. In reverse only KD45 frames need be factive. Requiring factivity of every candidate may exclude frames failing both positions.

On the two-point biased frame KD45 holds while S5 fails. The existing background_iff permits arbitrary candidate classes provided no nonfactive KD45 frame remains.

[Lean · ep t remove](../PhilLibTest/EpistemicLimits.lean#L676)

<a id="limit-phillibepistemologyframescopesmall_agreement"></a>

### Equivalent · `Epistemology.FrameScope.small_agreement`

[Original proof](../PhilLib/Epistemology/FrameScope.lean#L35) · [Diagram](Graph.html#PhilLib.Epistemology.FrameScope.small_agreement) · [Attribution](Derivations.md#origin-phillibepistemologyframescopesmall_agreement)

**Carrier**  `PhilLib.Relation W`

- Binder 2 · `Subsingleton W`

Seriality on a carrier with at most one point forces every successor to equal its source. This repairs the KD45 to S5 direction. Forward inclusion has no size bound.

Unrestricted agreement characterizes subsingleton carriers, including the empty one. With two distinct points the constant-target relation is a countermodel.

[Lean · ep frame size](../PhilLibTest/EpistemicLimits.lean#L230) · [Lean · ep t remove](../PhilLibTest/EpistemicLimits.lean#L676)

<a id="limit-phillibepistemologyframescopestrict_of_distinct"></a>

### Strict · `Epistemology.FrameScope.strict_of_distinct`

[Original proof](../PhilLib/Epistemology/FrameScope.lean#L42) · [Diagram](Graph.html#PhilLib.Epistemology.FrameScope.strict_of_distinct) · [Attribution](Derivations.md#origin-phillibepistemologyframescopesmall_agreement)

**Carrier**  `PhilLib.Relation W`

- Binder 4 · `a ≠ b`

The parameters only witness distinct points. One becomes the sole belief target, the other lacks self-access. A universal relation supplies an S5 witness on every carrier.

The library's strict_iff removes the choice of designated points. Equivalence on every subsingleton together with strictness on larger types gives the exact size boundary.

[Lean · ep frame size](../PhilLibTest/EpistemicLimits.lean#L230)

<a id="limit-phillibepistemologyignorance_implies_unknowable"></a>

### Implies · `Epistemology.ignorance_implies_unknowable`

[Original proof](../PhilLib/Epistemology/Learning.lean#L94) · [Diagram](Graph.html#PhilLib.Epistemology.ignorance_implies_unknowable) · [Attribution](Derivations.md#origin-phillibepistemologyignorance_implies_unknowable)

**Carrier**  `W`

- Binder 4 · `PhilLib.Epistemology.FactiveConjunctive K`

The unknown content is strengthened to its conjunction with ignorance of that content. Factivity and conjunction splitting exclude knowledge of the resulting proposition. Modal reflexivity is unused.

It suffices to exclude knowledge of Moore contents at points accessible from the evaluation world. Necessity of that stronger exclusion for every individual ignorance instance remains open.

[Lean · ep fitch local](../PhilLibTest/EpistemicLimits.lean#L261)

<a id="limit-phillibevidencebase_iff"></a>

### Equivalent · `Evidence.base_iff`

[Original proof](../PhilLib/Epistemology/EvidenceBase.lean#L28) · [Diagram](Graph.html#PhilLib.Evidence.base_iff) · [Attribution](Derivations.md#origin-phillibevidencebase_iff)

**Carrier**  `{ x // PhilLib.Evidence.EvidenceIsKnowledge x }` (restricted)

Extensional identity of knowledge and evidence turns both determination tests into the same equality of rows. It imposes no direction of explanation between the two sets.

Dropping one inclusion at a time permits either supervenience test to hold alone. Both countermodels retain factivity of evidence and knowledge.

[Lean · ep evidence decoupled](../PhilLibTest/EpistemicLimits.lean#L274)

<a id="limit-phillibevidenceenrichment_strict"></a>

### Strict · `Evidence.enrichment_strict`

[Original proof](../PhilLib/Epistemology/EvidenceBase.lean#L57) · [Diagram](Graph.html#PhilLib.Evidence.enrichment_strict) · [Attribution](Derivations.md#origin-phillibevidencebase_iff)

**Carrier**  `{ x // PhilLib.Evidence.EvidenceIsKnowledge x }` (restricted)

Enrichment adds the knowledge set to the base. Equality of enriched descriptions implies equality of the old ones regardless of the evidence rule. Under E = K the enriched test is automatic.

Forget the evidence identity restriction. Both the separating and the positive witness survive, and projection still proves forward transfer. Automatic satisfaction for every enriched profile was a stronger claim.

[Lean · ep enrichment unrestricted](../PhilLibTest/EpistemicLimits.lean#L288)

<a id="limit-phillibevidenceevidence_trilemma"></a>

### Trilemma · `Evidence.evidence_trilemma`

[Original proof](../PhilLib/Epistemology/Evidence.lean#L118) · [Diagram](Graph.html#PhilLib.Evidence.evidence_trilemma) · [Attribution](Derivations.md#origin-phillibevidencepair_twins)

**Carrier**  `{ x // PhilLib.Evidence.Twins x }` (restricted)

A narrow duplicate knows a proposition false in its counterpart. Inclusion puts that content in evidence, internal determination transfers it, and factivity yields the contradiction. The three pairwise witnesses vary only the evidence assignment.

With description, truth and factive knowledge fixed, existence of an internally determined factive assignment containing knowledge is equivalent to absence of twins. Union of knowledge sets within each description class supplies the assignment.

[Lean · ep twin obstruction](../PhilLibTest/EpistemicLimits.lean#L297)

<a id="limit-phillibevidenceindependent_bounds"></a>

### Independent · `Evidence.independent_bounds`

[Original proof](../PhilLib/Epistemology/Evidence.lean#L98) · [Diagram](Graph.html#PhilLib.Evidence.independent_bounds) · [Attribution](Derivations.md#origin-phillibevidencepair_twins)

**Carrier**  `{ x // PhilLib.Evidence.Twins x }` (restricted)

Identical narrow descriptions and variation in knowledge are held fixed while the evidence row varies. Universal, empty, matching and opposite evidence realize the four inclusion patterns. These assignments allow nonfactive evidence.

Forgetting twin status preserves all four witnesses by existential enlargement. Imposing factivity instead would exclude some displayed assignments, so independence on that smaller class needs a new argument.

[Lean · ep independent enlarge](../PhilLibTest/EpistemicLimits.lean#L315)

<a id="limit-phillibfalselemmasfactive_support"></a>

### Equivalent · `FalseLemmas.factive_support`

[Original proof](../PhilLib/Epistemology/FalseLemmas.lean#L43) · [Diagram](Graph.html#PhilLib.FalseLemmas.factive_support) · [Attribution](Derivations.md#origin-phillibfalselemmasclean_iff)

**Carrier**  `{ x // x.model.normal x.actual x.actual }` (restricted)

The augmented condition projects to JTB on every episode. In reverse the actual normal alternative forces every used premise to be true under the built-in support requirement.

Either actual normality or actual doxastic accessibility suffices because support requires both boxes. Gettier's hiring inference in augmentation_strict shows why support with neither check does not suffice.

[Lean · ep clean disjunction](../PhilLibTest/EpistemicLimits.lean#L322)

<a id="limit-phillibfalselemmasindependent_checks"></a>

### Independent · `FalseLemmas.independent_checks`

[Original proof](../PhilLib/Epistemology/FalseLemmas.lean#L162) · [Diagram](Graph.html#PhilLib.FalseLemmas.independent_checks) · [Attribution](Derivations.md#origin-phillibfalselemmasaugmentation_strict)

**Carrier**  `{ x // PhilLib.FalseLemmas.Tripartite x }` (restricted)

The JTB restriction holds the ordinary three conditions fixed while inferential premises and relevant alternatives vary. The direct barn examples pass the premise test through an empty set of used premises.

The four JTB witnesses also establish unrestricted independence. Requiring a nonempty inference in each episode would instead exclude both direct-perception witnesses and remains a separate test.

[Lean · ep independent enlarge](../PhilLibTest/EpistemicLimits.lean#L315)

<a id="limit-phillibinferencereliabilityall_true"></a>

### Equivalent · `InferenceReliability.all_true`

[Original proof](../PhilLib/Epistemology/InferentialReliability.lean#L43) · [Diagram](Graph.html#PhilLib.InferenceReliability.all_true) · [Attribution](Derivations.md#origin-phillibinferencereliabilityall_true)

**Carrier**  `PhilLib.Reliability.Rate`

- Binder 2 · `∀ (t : PhilLib.InferenceReliability.Trial), t ∈ m.sample → t.inputs = true`

Truth of every sampled input ensures the filtered list equals the full list. Both rates can also agree when the lists differ. The eligible-sample requirement gives positive denominators.

Agreement at every threshold is equivalent to equality of conditional and pooled rates by cross multiplication. Testing each observed rate as a cutoff recovers both inequalities.

[Lean · ep filter rates](../PhilLibTest/EpistemicLimits.lean#L329)

<a id="limit-phillibinferencereliabilityindependent"></a>

### Independent · `InferenceReliability.independent`

[Original proof](../PhilLib/Epistemology/InferentialReliability.lean#L80) · [Diagram](Graph.html#PhilLib.InferenceReliability.independent) · [Attribution](Derivations.md#origin-phillibinferencereliabilityall_true)

**Carrier**  `{ x // x.justified }` (restricted)

The justified-input restriction fixes the target token while the eligible row and three ineligible outputs vary independently at the three-quarters threshold. Actual justification enters neither frequency calculation.

Dropping actual justification preserves the four witnesses by enlargement. The existing supported_strict further separates actual justification from passing the conditional test.

[Lean · ep independent enlarge](../PhilLibTest/EpistemicLimits.lean#L315)

<a id="limit-phillibpublicannouncementannouncement_revision"></a>

### Equivalent · `PublicAnnouncement.announcement_revision`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L107) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.announcement_revision) · [Attribution](Derivations.md#origin-phillibpublicannouncementreduction)

**Carrier**  `W`

- Binder 3 · `PhilLib.Frame.Reflexive R`
- Binder 6 · `PhilLib.Comparison.Equivalent (R w) (PhilLib.BeliefRevision.prior rank w)`
- Binder 8 · `p w`

Truth keeps the evaluation point after announcement. Matching its alternatives to prior minima and reflexivity together give a surviving minimum. Ranked expansion then reproduces the restriction.

Agreement only at input worlds and one surviving alternative suffice together with actual truth. Neither global reflexivity nor agreement off the announced proposition is needed.

[Lean · ep announcement local](../PhilLibTest/EpistemicLimits.lean#L352)

<a id="limit-phillibpublicannouncementdynamic_static_iff"></a>

### Equivalent · `PublicAnnouncement.dynamic_static_iff`

[Original proof](../PhilLib/Epistemology/Learning.lean#L62) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.dynamic_static_iff) · [Attribution](Derivations.md#origin-phillibpublicannouncementdynamic_static_iff)

**Carrier**  `{ S // PhilLib.Frame.Reflexive S }` (restricted)

- Binder 3 · `PhilLib.Frame.Reflexive M`

Under reflexive epistemic access universal learning excludes edges to distinct worlds via Moore sentences. Reflexivity of possibility makes omniscience sufficient for static knowability. Without reflexive epistemic access a singleton announcement can empty a row.

Arbitrary-frame tests separately characterize both sides. A loopless two-cycle with identity possibility admits every dynamic learning claim yet fails static knowability. With identity knowledge but empty possibility even one point refutes the transfer.

[Lean · ep dynamic exact](../PhilLibTest/EpistemicLimits.lean#L384) · [Lean · ep static exact](../PhilLibTest/EpistemicLimits.lean#L406) · [Lean · ep dynamic empty](../PhilLibTest/EpistemicLimits.lean#L416) · [Lean · ep missing modality](../PhilLibTest/EpistemicLimits.lean#L436)

<a id="limit-phillibpublicannouncementknowability_iff_moore_success"></a>

### Equivalent · `PublicAnnouncement.knowability_iff_moore_success`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L162) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.knowability_iff_moore_success) · [Attribution](Derivations.md#origin-phillibpublicannouncementmoore_self_refuting)

**Carrier**  `{ S // PhilLib.Frame.Reflexive S }` (restricted)

- Binder 3 · `PhilLib.Frame.Reflexive M`

On reflexive epistemic frames, static knowability forces each truth already known. Success of all Moore announcements rules out every edge to a distinct point. Reflexivity of possibility makes knowledge at the original point reachable.

A singleton with empty possibility admits every Moore success but fails knowability. The arbitrary static test requires an accessible point whose entire epistemic row lies inside the original singleton. Dead rows can therefore change the result.

[Lean · ep static exact](../PhilLibTest/EpistemicLimits.lean#L406) · [Lean · ep missing modality](../PhilLibTest/EpistemicLimits.lean#L436)

<a id="limit-phillibpublicannouncementmoore_learn_iff"></a>

### Equivalent · `PublicAnnouncement.moore_learn_iff`

[Original proof](../PhilLib/Epistemology/Learning.lean#L42) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.moore_learn_iff) · [Attribution](Derivations.md#origin-phillibpublicannouncementsuccess_learns)

**Carrier**  `PhilLib.Intension W`

- Binder 3 · `PhilLib.Frame.Reflexive R`

Knowing a Moore sentence after a truthful restriction contradicts it at the surviving point when that point has a loop. The reverse uses success of self-announcement and needs no reflexivity.

Exact learning requires that any reflexive point satisfying the factual part already know it. In a loopless two-cycle the singleton restriction gives vacuous learning while self-announcement fails.

[Lean · ep moore exact](../PhilLibTest/EpistemicLimits.lean#L369) · [Lean · ep dynamic empty](../PhilLibTest/EpistemicLimits.lean#L416)

<a id="limit-phillibpublicannouncementsuccess_learns"></a>

### Implies · `PublicAnnouncement.success_learns`

[Original proof](../PhilLib/Epistemology/Learning.lean#L26) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.success_learns) · [Attribution](Derivations.md#origin-phillibpublicannouncementsuccess_learns)

**Carrier**  `PhilLib.PublicAnnouncement.Sentence W`

- Binder 3 · `PhilLib.Frame.Reflexive R`

The witnessing announcement is the entire initial truth set. Every surviving successor satisfied the original sentence, hence by success satisfies its reevaluation. The current point need not itself be a successor.

Delete reflexivity for all relations. The proof still supplies both learning-that and knowledge after self-announcement. Allowing fewer than all factual announcements could remove the witness.

[Lean · ep success unrestricted](../PhilLibTest/EpistemicLimits.lean#L364)

<a id="limit-phillibpublicannouncementsuccessful_iff_learned"></a>

### Equivalent · `PublicAnnouncement.successful_iff_learned`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L125) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.successful_iff_learned) · [Attribution](Derivations.md#origin-phillibpublicannouncementpersistent_implies_successful)

**Carrier**  `PhilLib.PublicAnnouncement.Sentence W`

- Binder 3 · `PhilLib.Frame.Reflexive R`

Success implies post-announcement knowledge at all surviving successors directly. In reverse reflexivity permits testing that knowledge at the point of evaluation.

The forward statement holds without any frame assumption. With a loopless two-cycle a Moore announcement removes all alternatives at its true point and the post-update box passes vacuously despite loss of truth.

[Lean · ep success unrestricted](../PhilLibTest/EpistemicLimits.lean#L364) · [Lean · ep dynamic empty](../PhilLibTest/EpistemicLimits.lean#L416)

<a id="limit-phillibreliabilityaccess_strict"></a>

### Strict · `Reliability.access_strict`

[Original proof](../PhilLib/Epistemology/Reliability.lean#L103) · [Diagram](Graph.html#PhilLib.Reliability.access_strict) · [Attribution](Derivations.md#origin-phillibreliabilitydivergence_iff)

**Carrier**  `X → Prop`

- Binder 6 · `PhilLib.Determines mental access`
- Binder 7 · `∃ x y, access x = access y ∧ mental x ≠ mental y`

If mental agreement fixes access, every access-determined verdict is mentally determined. A hidden mental difference gives a mentally determined verdict separating access duplicates. Constant verdicts furnish positive instances.

Both requirements are exact. Test equality to each particular access value to recover determination, then extract the hidden difference from any separating verdict. This uses all propositional verdicts.

[Lean · ep access exact](../PhilLibTest/EpistemicLimits.lean#L457)

<a id="limit-phillibreliabilitylower_cutoff"></a>

### Implies · `Reliability.lower_cutoff`

[Original proof](../PhilLib/Epistemology/Reliability.lean#L59) · [Diagram](Graph.html#PhilLib.Reliability.lower_cutoff) · [Attribution](Derivations.md#origin-phillibreliabilitylower_cutoff)

**Carrier**  `PhilLib.Reliability.Rate`

- Binder 3 · `PhilLib.Reliability.Meets low high`

Acceptance uses an inclusive rational threshold. A score meeting the higher threshold also meets the lower by transitivity of cross-multiplied comparisons on positive denominators.

The implication for every score forces the ordering of thresholds by testing the higher cutoff itself. Restriction to realized scores could hide a gap.

[Lean · ep cutoff exact](../PhilLibTest/EpistemicLimits.lean#L472)

<a id="limit-phillibskepticismpaddockclosure_trilemma"></a>

### Trilemma · `Skepticism.Paddock.closure_trilemma`

[Original proof](../PhilLib/Epistemology/Skepticism.lean#L152) · [Diagram](Graph.html#PhilLib.Skepticism.Paddock.closure_trilemma) · [Attribution](Derivations.md#origin-phillibskepticismpaddockskeptical_argument)

**Carrier**  `{ x // PhilLib.Skepticism.Paddock.Admissible x }` (restricted)

At the zebra the same admissible analysis must sustain all commitments. The contradiction uses only availability of the zebra-to-non-mule conditional and closure. Existing witnesses for each pair retain that conditional.

Replace full admissibility by availability of the one conditional. Conversely a factive analysis containing only the zebra proposition is closed and retains ordinary knowledge and doubt together. It omits that conditional.

[Lean · ep skeptic link](../PhilLibTest/EpistemicLimits.lean#L492) · [Lean · ep skeptic without link](../PhilLibTest/EpistemicLimits.lean#L498)

<a id="limit-phillibskepticismpaddockskeptical_argument"></a>

### Implies · `Skepticism.Paddock.skeptical_argument`

[Original proof](../PhilLib/Epistemology/Skepticism.lean#L122) · [Diagram](Graph.html#PhilLib.Skepticism.Paddock.skeptical_argument) · [Attribution](Derivations.md#origin-phillibskepticismpaddockskeptical_argument)

**Carrier**  `{ x // PhilLib.Skepticism.Paddock.Admissible x }` (restricted)

The skeptical inference needs the relevant conditional at one context. Factivity and availability of every other validity are unused in this application of modus ponens.

A single admitted link suffices. When the analysis admits only the ordinary claim, it remains factive and closed but no longer licenses skeptical denial of ordinary knowledge.

[Lean · ep skeptic link](../PhilLibTest/EpistemicLimits.lean#L492) · [Lean · ep skeptic without link](../PhilLibTest/EpistemicLimits.lean#L498)

<a id="limit-phillibskepticismexpansion_strict"></a>

### Strict · `Skepticism.expansion_strict`

[Original proof](../PhilLib/Epistemology/Skepticism.lean#L79) · [Diagram](Graph.html#PhilLib.Skepticism.expansion_strict) · [Attribution](Derivations.md#origin-phillibskepticismfixed_closed)

**Carrier**  `PhilLib.Intension W`

- Binder 7 · `PhilLib.Comparison.Implies (PhilLib.Skepticism.Effective s w c) (PhilLib.Skepticism.Effective s w d)`
- Binder 8 · `PhilLib.Comparison.Separates (PhilLib.Skepticism.Effective s w d) (PhilLib.Skepticism.Effective s w c)`

Inclusion of the old effective range in the new one transfers attribution in reverse. Freshness supplies a world refuting the old range as a claim under the new standard. A tautology witnesses joint feasibility.

Strictness characterizes both conditions together. Recover inclusion by preservation and freshness from failure of the converse. The test assumes the entire effective range is expressible.

[Lean · ep expansion exact](../PhilLibTest/EpistemicLimits.lean#L481)

<a id="limit-phillibtestimonyacyclic_iff"></a>

### Equivalent · `Testimony.acyclic_iff`

[Original proof](../PhilLib/Epistemology/Transmission.lean#L38) · [Diagram](Graph.html#PhilLib.Testimony.acyclic_iff) · [Attribution](Derivations.md#origin-phillibtestimonyupstream_strict)

**Carrier**  `{ x // PhilLib.Testimony.AcyclicReports x }` (restricted)

Ignoring priority always leaves an upstream source. In reverse a return route from the hearer to the chosen source would complete a positive-length cycle through that hearer.

Exclude cycles only through knowing recipients. The existing prior_strict exchange shows the risk of deleting every cycle check. In that case the hearer counts as their own upstream source.

[Lean · ep reporting cycles](../PhilLibTest/EpistemicLimits.lean#L517)

<a id="limit-phillibtestimonyclauses_independent"></a>

### Independent · `Testimony.clauses_independent`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L181) · [Diagram](Graph.html#PhilLib.Testimony.clauses_independent) · [Attribution](Derivations.md#origin-phillibtestimonyalong_exchange)

**Carrier**  `{ x // PhilLib.Testimony.Live x }` (restricted)

A live network has an actual report and no undefeated defeaters. This prevents empty-network witnesses and keeps the hearer-clearance check fixed. The interrupted relay violates necessity and sufficiency on distinct edges.

All four networks survive unrestricted comparison. Requiring one edge instead of a live network would lose the two separate failures exhibited by the interrupted relay.

[Lean · ep independent enlarge](../PhilLibTest/EpistemicLimits.lean#L315)

<a id="limit-phillibtestimonygenerated_iff"></a>

### Equivalent · `Testimony.generated_iff`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L227) · [Diagram](Graph.html#PhilLib.Testimony.generated_iff) · [Attribution](Derivations.md#origin-phillibtestimonygenerated_iff)

**Carrier**  `{ x // PhilLib.Testimony.Fresh x }` (restricted)

New acquisition from an unjustified source entails a static justification gap. To infer acquisition from the gap one needs the hearer's lack of prior justification only at a relevant gap.

Checking freshness only on gaps suffices. In a singleton exchange the already justified hearer yields a static gap but no generation when the source lacks justification.

[Lean · ep reporting gap](../PhilLibTest/EpistemicLimits.lean#L558) · [Lean · ep prior justification](../PhilLibTest/EpistemicLimits.lean#L548)

<a id="limit-phillibtestimonyinheritance_strict"></a>

### Strict · `Testimony.inheritance_strict`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L262) · [Diagram](Graph.html#PhilLib.Testimony.inheritance_strict) · [Attribution](Derivations.md#origin-phillibtestimonygenerated_iff)

**Carrier**  `{ x // PhilLib.Testimony.Fresh x }` (restricted)

Complete inheritance gives prior reasons on fresh reports. Distinct actual grounds at the source and hearer can satisfy the status requirement while blocking inheritance. Equal grounds provide a positive example.

Freshness on justification gaps suffices for the implication, so the original witnesses also work there. With a previously justified hearer, inheritance can hold vacuously while prior reasons fails.

[Lean · ep reporting gap](../PhilLibTest/EpistemicLimits.lean#L558) · [Lean · ep prior justification](../PhilLibTest/EpistemicLimits.lean#L548)

<a id="limit-phillibtestimonyinherits_prior"></a>

### Implies · `Testimony.inherits_prior`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L235) · [Diagram](Graph.html#PhilLib.Testimony.inherits_prior) · [Attribution](Derivations.md#origin-phillibtestimonygenerated_iff)

**Carrier**  `{ x // PhilLib.Testimony.Fresh x }` (restricted)

Inheritance supplies at least one source ground only when the hearer acquires justification. The account field turns this into source justification. Freshness connects the static hearer status to acquisition.

Restrict freshness to edges carrying a justification gap. Removing that check permits preexisting hearer justification and no acquisition, so inheritance allows an unjustified source.

[Lean · ep reporting gap](../PhilLibTest/EpistemicLimits.lean#L558) · [Lean · ep prior justification](../PhilLibTest/EpistemicLimits.lean#L548)

<a id="limit-phillibtestimonysingle_iff"></a>

### Equivalent · `Testimony.single_iff`

[Original proof](../PhilLib/Epistemology/Transmission.lean#L79) · [Diagram](Graph.html#PhilLib.Testimony.single_iff) · [Attribution](Derivations.md#origin-phillibtestimonyupstream_strict)

**Carrier**  `{ x // PhilLib.Testimony.NoRelay x }` (restricted)

A knowing immediate speaker is always an upstream source. In reverse the last edge of any earlier chain contradicts the no-relay restriction. Only reports to knowing recipients matter.

It suffices to exclude a previous incoming edge to speakers addressing knowing recipients. In upstream_strict an interrupted relay otherwise permits an earlier knower to substitute for a nonknowing speaker.

[Lean · ep reporting relay](../PhilLibTest/EpistemicLimits.lean#L527)

<a id="limit-phillibtestimonysole_iff"></a>

### Equivalent · `Testimony.sole_iff`

[Original proof](../PhilLib/Epistemology/Transmission.lean#L115) · [Diagram](Graph.html#PhilLib.Testimony.sole_iff) · [Attribution](Derivations.md#origin-phillibtestimonysharing_strict)

**Carrier**  `{ x // ∀ (x_1 y : X), x.network.based x_1 y → ∀ (r s : R), x.reason x_1 r → x.reason x_1 s → r = s }` (restricted)

Full inheritance supplies a shared ground without uniqueness. Conversely the one shared ground must exhaust the source's grounds on every acquisition. No uniqueness of the hearer's grounds is needed.

Require source uniqueness only on actual acquisitions. The library's sharing_strict supplies a partial copy of two grounds when uniqueness fails.

[Lean · ep reporting sole](../PhilLibTest/EpistemicLimits.lean#L539)

<a id="limit-phillibvirtueadroit_accurate"></a>

### Implies · `Virtue.adroit_accurate`

[Original proof](../PhilLib/Epistemology/Virtue.lean#L55) · [Diagram](Graph.html#PhilLib.Virtue.adroit_accurate) · [Attribution](Derivations.md#origin-phillibvirtueadroit_accurate)

**Carrier**  `{ x // x.normal x.scene.actual }` (restricted)

The normal-case reliability test in adroitness applies to the actual belief only when actuality is normal. The performance record itself supplies the belief. Exercising the ability alone cannot force accuracy.

The adverse case retains exercise, true outputs in normal conditions and even a credit path, yet the actual belief is false. The graph alone cannot certify accuracy.

[Lean · ep adverse credit](../PhilLibTest/EpistemicLimits.lean#L579)

<a id="limit-phillibvirtueantiluck_iff"></a>

### Equivalent · `Virtue.antiluck_iff`

[Original proof](../PhilLib/Epistemology/Virtue.lean#L74) · [Diagram](Graph.html#PhilLib.Virtue.antiluck_iff) · [Attribution](Derivations.md#origin-phillibvirtuenormal_nearby)

**Carrier**  `{ x // ∀ (w : W), x.scene.rank x.scene.actual w ≤ r → x.normal w }` (restricted)

Anti-luck projects to aptness on every performance. The converse uses only the adroitness component of aptness to control believed claims at nearby normal points. Uniform inclusion of the radius in normality suffices.

An apt fragile method at a normal actual point still fails safety at distance one. It suffices to check believed outputs at abnormal points in the radius once normal outputs are sound.

[Lean · ep abnormal radius](../PhilLibTest/EpistemicLimits.lean#L585) · [Lean · ep residual local](../PhilLibTest/EpistemicLimits.lean#L592)

<a id="limit-phillibvirtuecredit_iff"></a>

### Equivalent · `Virtue.credit_iff`

[Original proof](../PhilLib/Epistemology/Virtue.lean#L62) · [Diagram](Graph.html#PhilLib.Virtue.credit_iff) · [Attribution](Derivations.md#origin-phillibvirtueadroit_accurate)

**Carrier**  `{ x // x.normal x.scene.actual }` (restricted)

Aptness always yields adroitness and explanatory credit. For the reverse, actual normality combines with belief and reliable normal performance to supply the missing accuracy.

An abnormal actual world permits adroitness with a path from exercise to outcome even when the outcome is inaccurate. This exposes the limited content of graph-based credit.

[Lean · ep adverse credit](../PhilLibTest/EpistemicLimits.lean#L579)

<a id="limit-phillibvirtueindependent"></a>

### Independent · `Virtue.independent`

[Original proof](../PhilLib/Epistemology/Virtue.lean#L176) · [Diagram](Graph.html#PhilLib.Virtue.independent) · [Attribution](Derivations.md#origin-phillibvirtuetrial_safe)

**Carrier**  `{ x // PhilLib.Virtue.Adroit x }` (restricted)

Adroitness fixes exercise and normal reliability across the four trials. Fragility affects the nearby false case while rescue changes which explanation reaches success. Actual accuracy is fixed in these trials.

Independence survives dropping adroitness by enlargement. In contrast the nearby-normality assumption would eliminate the apt but unsafe trial.

[Lean · ep independent enlarge](../PhilLibTest/EpistemicLimits.lean#L315) · [Lean · ep abnormal radius](../PhilLibTest/EpistemicLimits.lean#L585)

<a id="limit-phillibvirtuenormal_nearby"></a>

### Implies · `Virtue.normal_nearby`

[Original proof](../PhilLib/Epistemology/Virtue.lean#L68) · [Diagram](Graph.html#PhilLib.Virtue.normal_nearby) · [Attribution](Derivations.md#origin-phillibvirtuenormal_nearby)

**Carrier**  `{ x // ∀ (w : W), x.scene.rank x.scene.actual w ≤ r → x.normal w }` (restricted)

The radius inclusion supplies normality for every nearby world. Adroitness rules out false belief there. Safety never examines nearby points at which the method withholds belief.

The fragile trial is adroit yet fails safety at a nearby abnormal point. The residual calculation isolates precisely the further test needed at those points.

[Lean · ep abnormal radius](../PhilLibTest/EpistemicLimits.lean#L585) · [Lean · ep residual local](../PhilLibTest/EpistemicLimits.lean#L592)

<a id="limit-phillibvirtueresidual_iff"></a>

### Equivalent · `Virtue.residual_iff`

[Original proof](../PhilLib/Epistemology/Virtue.lean#L80) · [Diagram](Graph.html#PhilLib.Virtue.residual_iff) · [Attribution](Derivations.md#origin-phillibvirtuenormal_nearby)

**Carrier**  `{ x // PhilLib.Virtue.Apt x }` (restricted)

Safety always rules out errors at nearby abnormal points. Reverse transfer uses only soundness of believed outputs at nearby normal points. Actual accuracy, exercise and explanatory credit are unused in this direction.

Replace aptness with soundness restricted to the nearby normal cases. A case split on normality recovers safety from the remaining abnormal-world test.

[Lean · ep residual local](../PhilLibTest/EpistemicLimits.lean#L592)

<a id="area-ethics"></a>

## Ethics

<a id="limit-phillibcomplaintsminimax"></a>

### Equivalent · `Complaints.minimax`

[Original proof](../PhilLib/Ethics/Complaints.lean#L26) · [Diagram](Graph.html#PhilLib.Complaints.minimax) · [Attribution](Derivations.md#origin-phillibcomplaintsmatched)

**Carrier**  `A`

- Binder 5 · `∀ (a : A) (i : I), c a i ≤ c a (top a)`

A largest complainant at the chosen act bounds any reason to reject it. At a rival act the largest complaint turns a strict improvement of peaks into improvement against every individual. Ties need no unique complainant.

If the selector misses the sole nonzero complaint, both selected burdens tie although the zero-burden alternative rejects the act. The selector is part of the numerical test.

[Lean · missed peak](../PhilLibTest/PracticalLimits.lean#L208)

<a id="limit-phillibcomplaintsutility_iff"></a>

### Equivalent · `Complaints.utility_iff`

[Original proof](../PhilLib/Ethics/Complaints.lean#L73) · [Diagram](Graph.html#PhilLib.Complaints.utility_iff) · [Attribution](Derivations.md#origin-phillibcomplaintsutility_iff)

**Carrier**  `A`

- Binder 4 · `∀ (a : A) (i : Bool), c a i ≤ bound`

Subtracting each complaint from a common ceiling converts comparison of welfare sums into reversed comparison of burdens. The ceiling keeps natural subtraction exact in both directions.

Clipping individual complaints at one gives equal welfare to two uniformly different burdens. The welfare maximizer can then fail to minimize total complaint.

[Lean · clipped](../PhilLibTest/PracticalLimits.lean#L215)

<a id="limit-phillibconsequencesconstant_cost"></a>

### Equivalent · `Consequences.constant_cost`

[Original proof](../PhilLib/Ethics/CodeCost.lean#L19) · [Diagram](Graph.html#PhilLib.Consequences.constant_cost) · [Attribution](Derivations.md#origin-phillibconsequencesconstant_cost)

**Carrier**  `PhilLib.Consequences.Code A`

- Binder 6 · `∀ (r s : PhilLib.Consequences.Code A), ok r → ok s → cost r = cost s`

Only approved codes are compared. Equal implementation costs cancel on those comparisons. Variation on infeasible codes is harmless, and an empty feasible set makes both tests false everywhere.

With equal gross scores and a fee for a mixed code, the mixed code is gross-optimal but loses to a cheaper uniform code. Cost variation can matter even on a full menu.

[Lean · unequal costs](../PhilLibTest/PracticalLimits.lean#L235)

<a id="limit-phillibconsequencesfixed"></a>

### Equivalent · `Consequences.fixed`

[Original proof](../PhilLib/Ethics/Consequences.lean#L108) · [Diagram](Graph.html#PhilLib.Consequences.fixed) · [Attribution](Derivations.md#origin-phillibconsequencestotal_iff)

**Carrier**  `A`

- Binder 3 · `∀ (a b : A), (out a).size = (out b).size`

On positive populations equal sizes allow cancellation in comparing mean welfare. Ranking changes can otherwise affect the whole set of unbeaten acts.

The two-act menu changes size from one to two and total welfare from ten to eleven. It separates the optima in both directions. This leaves open variable-size menus that happen to agree.

[Lean · different sizes](../PhilLibTest/PracticalLimits.lean#L241)

<a id="limit-phillibconsequencesnet_separable"></a>

### Equivalent · `Consequences.net_separable`

[Original proof](../PhilLib/Ethics/CodeCost.lean#L38) · [Diagram](Graph.html#PhilLib.Consequences.net_separable) · [Attribution](Derivations.md#origin-phillibconsequencesconstant_cost)

**Carrier**  `PhilLib.Consequences.Code A`

- Binder 7 · `∀ (r : PhilLib.Consequences.Code A), ok r → ∀ (a : A), ok (a, r.snd) ∧ ok (r.fst, a)`

Availability of each unilateral substitution allows cancellation of the unchanged score and cost in deriving each local optimum. Adding local inequalities gives the converse on any menu.

Even zero costs leave the implication to local optimality false when only uniform codes are available. The improvement in the first coordinate cannot be made alone.

[Lean · coupled](../PhilLibTest/PracticalLimits.lean#L226)

<a id="limit-phillibconsequencesrepresentation"></a>

### Equivalent · `Consequences.representation`

[Original proof](../PhilLib/Ethics/Consequences.lean#L28) · [Diagram](Graph.html#PhilLib.Consequences.representation) · [Attribution](Derivations.md#origin-phillibconsequencesinvariant)

**Carrier**  `{ p // ∃ a, p a }` (restricted)

A permitted act calibrates the indicator valuation at one for the construction from extensionality. A representation implies extensionality even when no act is selected.

On a singleton menu the empty permission set is extensional but every valuation has a maximizer. This illustrates the need for a witness in a uniform representation claim.

[Lean · no permission](../PhilLibTest/PracticalLimits.lean#L247)

<a id="limit-phillibconsequencesseparable"></a>

### Equivalent · `Consequences.separable`

[Original proof](../PhilLib/Ethics/Consequences.lean#L65) · [Diagram](Graph.html#PhilLib.Consequences.separable) · [Attribution](Derivations.md#origin-phillibconsequencesseparable)

**Carrier**  `PhilLib.Consequences.Code A`

- Binder 5 · `∀ (r : PhilLib.Consequences.Code A), available r → ∀ (a : A), available (a, r.snd) ∧ available (r.fst, a)`

Global optimality must be tested against unilateral changes to recover both unrestricted component maxima. The reverse sums the component bounds without requiring substitutions.

With only equal components feasible, the optimum can sacrifice the first component. Keeping the same menu and adding zero costs shows the same issue for net optimality.

[Lean · coupled](../PhilLibTest/PracticalLimits.lean#L226)

<a id="limit-phillibdistributionanonymous_transfer"></a>

### Equivalent · `Distribution.anonymous_transfer`

[Original proof](../PhilLib/Ethics/Transfers.lean#L34) · [Diagram](Graph.html#PhilLib.Distribution.anonymous_transfer) · [Attribution](Derivations.md#origin-phillibdistributionaligned_or_swap)

**Carrier**  `{ r // PhilLib.Distribution.AnonymousProposal r }` (restricted)

Pigou–Dalton implies the aligned restriction without anonymity. To remove a crossing in the other direction one can swap the proposed allocation, retaining its sum and minimum.

Only the implication from acceptance of the swapped proposal back to the original on relevant improvements is needed. The public crossing_strict witness shows that no transfer back at all can fail.

[Lean · directed swap](../PhilLibTest/PracticalLimits.lean#L285)

<a id="limit-phillibdistributionfixed_sum"></a>

### Equivalent · `Distribution.fixed_sum`

[Original proof](../PhilLib/Ethics/Distribution.lean#L74) · [Diagram](Graph.html#PhilLib.Distribution.fixed_sum) · [Attribution](Derivations.md#origin-phillibdistributionfixed_sum)

**Carrier**  `{ z // PhilLib.Distribution.sum z.fst = PhilLib.Distribution.sum z.snd }` (restricted)

The maximin comparison always implies the leximin comparison. At equal totals a tie for the worst position forces a tie for the other position, blocking the extra leximin clause.

For an ordered pair the exact condition is that a tie at the bottom preclude a strict gain at the top. It leaves pairs with distinct minima unrestricted.

[Lean · tied worst](../PhilLibTest/PracticalLimits.lean#L279)

<a id="limit-phillibdoubleeffectagency_independent"></a>

### Independent · `DoubleEffect.agency_independent`

[Original proof](../PhilLib/Ethics/Involvement.lean#L66) · [Diagram](Graph.html#PhilLib.DoubleEffect.agency_independent) · [Attribution](Derivations.md#origin-phillibdoubleeffectcommon)

**Carrier**  `{ m // PhilLib.DoubleEffect.Side m.toCase }` (restricted)

The side-effect restriction keeps the harmful outcome outside the plan while the causal route and strategic involvement are varied independently. It gives the witnesses a shared intentional background.

Forgetting the restriction lifts all four witnesses to unrestricted involvements. The result there alone would not establish independence with intention fixed.

[Lean · agency unrestricted](../PhilLibTest/PracticalLimits.lean#L329)

<a id="limit-phillibdoubleeffectmediation_iff"></a>

### Equivalent · `DoubleEffect.mediation_iff`

[Original proof](../PhilLib/Ethics/DoubleEffect.lean#L38) · [Diagram](Graph.html#PhilLib.DoubleEffect.mediation_iff) · [Attribution](Derivations.md#origin-phillibdoubleeffectmeans_block)

**Carrier**  `{ c // c.mediates c.harm c.good → c.plan.meansTo c.harm c.good }` (restricted)

Permission already contains eligibility, a side effect and proportionality. In the reverse direction mediation would make the harm an adopted means, contradicting its status as unintended.

An eligible proportionate route through foreseen harm that is never adopted as a means passes the three tests but fails directness. Causal mediation alone cannot license attribution of intent.

[Lean · injury](../PhilLibTest/PracticalLimits.lean#L316)

<a id="limit-phillibdoubleeffectunique_involvement"></a>

### Equivalent · `DoubleEffect.unique_involvement`

[Original proof](../PhilLib/Ethics/Involvement.lean#L38) · [Diagram](Graph.html#PhilLib.DoubleEffect.unique_involvement) · [Attribution](Derivations.md#origin-phillibdoubleeffectcommon)

**Carrier**  `{ m // ∀ (i j : E), m.victim i = m.victim j → i = j }` (restricted)

A strategic contributing episode supplies its own common victim. To infer direct agency from a common victim the contributing episode must be brought together with a strategic one.

Only pairs with the relevant roles require identification. Global injectivity is stronger. The library’s common_strict example assigns two episodes involving one victim different roles.

[Lean · local victim](../PhilLibTest/PracticalLimits.lean#L321)

<a id="limit-phillibpopulationcritical_total_reversal"></a>

### Reversal · `Population.critical_total_reversal`

[Original proof](../PhilLib/Ethics/Population.lean#L119) · [Diagram](Graph.html#PhilLib.Population.critical_total_reversal) · [Attribution](Derivations.md#origin-phillibpopulationlarger_critical_total)

**Carrier**  `PhilLib.Population.Population`

- Binder 2 · `1 < c`

[Library · `Population.critical_total_reversal_iff`](../PhilLib/Ethics/Population.lean#L166)

The original reversal adds one person with one unit of welfare. The strict bound above one ensures the gain falls short of the critical charge for that particular addition.

Across arbitrary pairs the threshold is positive c. Compare size three and welfare one against size one and welfare zero. At zero both orders coincide. The example uses aggregate populations only.

[Lean · critical exact](../PhilLibTest/PracticalLimits.lean#L339)

<a id="limit-phillibpopulationlarger_critical_total"></a>

### Strict · `Population.larger_critical_total`

[Original proof](../PhilLib/Ethics/Population.lean#L97) · [Diagram](Graph.html#PhilLib.Population.larger_critical_total) · [Attribution](Derivations.md#origin-phillibpopulationlarger_critical_total)

**Carrier**  `PhilLib.Population.Larger`

- Binder 2 · `0 < c`

[Library · `Population.larger_critical_total_iff`](../PhilLib/Ethics/Population.lean#L178)

On larger populations the critical charge cannot favor the larger side. Positive charge supplies a total improvement that need not clear the charge. Equal sizes would cancel the charge.

Strictness on the larger-population subtype is equivalent to positivity of the critical level. At zero the separating witness is impossible by zero_critical.

[Lean · larger exact](../PhilLibTest/PracticalLimits.lean#L343)

<a id="limit-phillibsocialchoicesenrightsscopesafe_trilemma"></a>

### Trilemma · `SocialChoice.Sen.RightsScope.safe_trilemma`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L440) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.safe_trilemma) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscopetrilemma_iff)

**Carrier**  `{ x // PhilLib.SocialChoice.Sen.RightsScope.RespectsPareto PhilLib.SocialChoice.Sen.RightsScope.Safe x }` (restricted)

The Pareto subtype constrains all three original pair witnesses. The contradiction follows from opposite protected chains, strict ranking and identical votes on the unprotected pair. Pareto never supplies a chain edge.

Forget Pareto and lift the pair witnesses. The same cross-profile contradiction remains. Relaxing strict ranking to viability instead admits a joint rule even with Pareto on the safe domain.

[Lean · remove pareto](../PhilLibTest/PracticalLimits.lean#L452) · [Lean · viable escape](../PhilLibTest/PracticalLimits.lean#L465)

<a id="limit-phillibuniversallawtrust_iff"></a>

### Equivalent · `UniversalLaw.trust_iff`

[Original proof](../PhilLib/Ethics/UniversalLaw.lean#L44) · [Diagram](Graph.html#PhilLib.UniversalLaw.trust_iff) · [Attribution](Derivations.md#origin-phillibuniversallawviable_iff)

**Carrier**  `{ n // ∃ i, n i }` (restricted)

An actual need lets viability instantiate the loan maxim and yields a nonadopter. A nonadopter suffices independently of whether anyone needs funds.

For arbitrary domains viability means that no one needs funds or someone does not adopt. The first disjunct handles vacuity, including an empty population.

[Lean · trust population](../PhilLibTest/PracticalLimits.lean#L472)

<a id="limit-phillibuniversallawviable_iff"></a>

### Equivalent · `UniversalLaw.viable_iff`

[Original proof](../PhilLib/Ethics/UniversalLaw.lean#L30) · [Diagram](Graph.html#PhilLib.UniversalLaw.viable_iff) · [Attribution](Derivations.md#origin-phillibuniversallawviable_iff)

**Carrier**  `{ m // PhilLib.UniversalLaw.Alone m }` (restricted)

Viability excludes self-defeat directly. The converse uses effectiveness in isolation to turn a failure under general adoption into a self-defeating instance.

A uniformly ineffective maxim with one triggered person has no contrast between private success and public failure. It avoids self-defeat yet fails viability.

[Lean · futile](../PhilLibTest/PracticalLimits.lean#L484)

<a id="area-foundations"></a>

## Foundations

<a id="limit-phillibsemanticstranslationexpansion_iff"></a>

### Equivalent · `Semantics.Translation.expansion_iff`

[Original proof](../PhilLib/Foundations/Reflection.lean#L38) · [Diagram](Graph.html#PhilLib.Semantics.Translation.expansion_iff) · [Attribution](Derivations.md#origin-phillibsemanticstranslationconservative_iff)

**Carrier**  `PhilLib.Semantics.Translation s t`

- Binder 8 · `PhilLib.Semantics.Translation.Isolates s Γ`

Expansions plus interpretation always imply conservativity. In the converse proof, conservativity transfers a countermodel for a single sentence. Isolation makes its reduct the specified premise model, which is stronger than pairwise distinction.

Deleting any one premise model changes some consequence exactly when each premise model is isolable. This tests why the fragment in expansion_strict may lose its all-true model without gaining a consequence. Isolation is sufficient for the uniform proof and may be unnecessary for a particular translation.

[Lean · isolation deletion](../PhilLibTest/LogicLimits.lean#L795)

<a id="area-language"></a>

## Language

<a id="limit-philliblanguagecharacterconstant_equivalence"></a>

### Equivalent · `Language.Character.constant_equivalence`

[Original proof](../PhilLib/Language/Character.lean#L146) · [Diagram](Graph.html#PhilLib.Language.Character.constant_equivalence) · [Attribution](Derivations.md#origin-philliblanguagecharactercoverage_iff)

**Carrier**  `{ x // PhilLib.Language.Character.Constant x }` (restricted)

- Binder 4 · `∀ (w : W), ∃ c, actual c = w`

Truth throughout entails truth at use unconditionally. The reverse uses coverage to visit a circumstance and constancy to carry its content between contexts. On inhabited contexts coverage_iff already probes coverage with an image predicate.

One context at true misses a false circumstance even for constant content. With actual circumstances given by identity, a diagonal sentence is true at every use and fails off the diagonal. Empty contexts make both universal tests vacuous.

[Lean · context coverage](../PhilLibTest/LogicLimits.lean#L152)

<a id="limit-philliblanguagedesignationrequired_strict"></a>

### Strict · `Language.Designation.required_strict`

[Original proof](../PhilLib/Language/Designation.lean#L147) · [Diagram](Graph.html#PhilLib.Language.Designation.required_strict) · [Attribution](Derivations.md#origin-philliblanguagedesignationstable_iff)

**Carrier**  `{ x // PhilLib.Counterpart.Lawful (PhilLib.Worlds.singles Eq) x }` (restricted)

[Library · `Language.Designation.guarded_iff`](../PhilLib/Language/Designation.lean#L51) · [Library · `Language.Designation.required_iff`](../PhilLib/Language/Designation.lean#L76)

The two singleton populations allow gaps without allowing multiple candidates at a world. Self-representation then permits a gap only away from home.

Collapse the world type to a singleton. Every self-representing subject with a guarded code then has a required code.

[Lean · des collapse](../PhilLibTest/DesignationLimits.lean#L11)

<a id="limit-philliblanguagedesignationstable_conflict"></a>

### Conflict · `Language.Designation.stable_conflict`

[Original proof](../PhilLib/Language/Designation.lean#L134) · [Diagram](Graph.html#PhilLib.Language.Designation.stable_conflict) · [Attribution](Derivations.md#origin-philliblanguagedesignationstable_iff)

**Carrier**  `{ x // PhilLib.Counterpart.Lawful (PhilLib.Worlds.singles Eq) x }` (restricted)

[Library · `Language.Designation.joint_iff`](../PhilLib/Language/Designation.lean#L120) · [Library · `Language.Designation.stable_iff`](../PhilLib/Language/Designation.lean#L102)

A lawful relation supplies self-representation. In the disjoint inventory the original bearer cannot occupy the other world. A stable bearer and an everywhere defined bearer therefore cannot both reproduce the same tests.

Allow overlapping populations to restore a shared bearer. Dropping self-representation separately allows a displaced stable partial bearer.

[Lean · des overlap](../PhilLibTest/DesignationLimits.lean#L25) · [Lean · des self](../PhilLibTest/DesignationLimits.lean#L43)

<a id="limit-philliblanguageexternalismacross_iff"></a>

### Equivalent · `Language.Externalism.across_iff`

[Original proof](../PhilLib/Language/Externalism.lean#L51) · [Diagram](Graph.html#PhilLib.Language.Externalism.across_iff) · [Attribution](Derivations.md#origin-philliblanguageexternalismvariation_iff)

**Carrier**  `{ x // PhilLib.Language.Externalism.Joint env x }` (restricted)

Across-environment variation immediately gives variation. Only the converse invokes joint determination to exclude a meaning difference when state and environment agree. The comparison concerns a stipulated environmental variable.

Fix a constant narrow state and environment while lexical meaning copies a Boolean input. Meaning varies and no environments differ. The controls alone do not establish environmental causation.

[Lean · content without reverse](../PhilLibTest/LogicLimits.lean#L125)

<a id="limit-philliblanguageexternalismdirect_variation"></a>

### Implies · `Language.Externalism.direct_variation`

[Original proof](../PhilLib/Language/Externalism.lean#L131) · [Diagram](Graph.html#PhilLib.Language.Externalism.direct_variation) · [Attribution](Derivations.md#origin-philliblanguageexternalismrigid_fixes)

**Carrier**  `{ x // PhilLib.Language.Character.Direct x }` (restricted)

Direct contribution gives fixed-use rigidity, which ensures that equal contributions have equal actual denotations even at different circumstances of use. The final transfer needs only the extension principle.

Replace direct contribution with rigidity. This admits rigid descriptions such as those from rigid_descriptive_copy. A nonrigid description with fixed content defeats unrestricted transfer in descriptive_twins.

[Lean · term rigidity](../PhilLibTest/LogicLimits.lean#L147)

<a id="limit-philliblanguageexternalismtests_equivalent"></a>

### Equivalent · `Language.Externalism.tests_equivalent`

[Original proof](../PhilLib/Language/Externalism.lean#L85) · [Diagram](Graph.html#PhilLib.Language.Externalism.tests_equivalent) · [Attribution](Derivations.md#origin-philliblanguageexternalismtwins_strict)

**Carrier**  `{ x // PhilLib.Language.Externalism.Fixes x ∧ PhilLib.Determines x.extension x.meaning }` (restricted)

A twin difference yields lexical variation by preservation of extension under equal meaning. The converse needs equal extensions to preserve meaning. The profile keeps narrow state, meaning and extension separate.

The two bridges suffice on narrow duplicates alone. Fixed meaning with changing extension defeats the first transfer and fixed extension with changing meaning defeats the other, each retaining the opposite bridge.

[Lean · content within state](../PhilLibTest/LogicLimits.lean#L137) · [Lean · content without fixes](../PhilLibTest/LogicLimits.lean#L116) · [Lean · content without reverse](../PhilLibTest/LogicLimits.lean#L125)

<a id="limit-philliblanguageexternalismtwin_conflict"></a>

### Conflict · `Language.Externalism.twin_conflict`

[Original proof](../PhilLib/Language/Externalism.lean#L107) · [Diagram](Graph.html#PhilLib.Language.Externalism.twin_conflict) · [Attribution](Derivations.md#origin-philliblanguageexternalismtwins_variation)

**Carrier**  `{ x // PhilLib.Language.Externalism.Fixes x }` (restricted)

The contradiction chains state-to-meaning determination with meaning-to-extension determination on the twin pair. Both sides have separate witnesses satisfying the extension principle in twin_trilemma.

Drop the extension principle and two narrow duplicates can share lexical meaning while differing in extension. The model retains determination of meaning by extension. A forward bridge on duplicates alone restores the obstruction.

[Lean · content without fixes](../PhilLibTest/LogicLimits.lean#L116)

<a id="limit-philliblanguageexternalismtwins_strict"></a>

### Strict · `Language.Externalism.twins_strict`

[Original proof](../PhilLib/Language/Externalism.lean#L75) · [Diagram](Graph.html#PhilLib.Language.Externalism.twins_strict) · [Attribution](Derivations.md#origin-philliblanguageexternalismtwins_strict)

**Carrier**  `{ x // PhilLib.Language.Externalism.Fixes x }` (restricted)

On the two-use carrier, meaning fixing extension gives the forward direction. Coextensive uses with distinct meanings witness failure of the reverse. Varying both codes supplies a positive instance.

Dropping the bridge admits internal twins without meaning variation. Imposing the converse determination excludes the original separation witness, while leaving the case where both codes vary admissible.

[Lean · content without fixes](../PhilLibTest/LogicLimits.lean#L116) · [Lean · content without reverse](../PhilLibTest/LogicLimits.lean#L125)

<a id="limit-philliblanguageexternalismtwins_variation"></a>

### Implies · `Language.Externalism.twins_variation`

[Original proof](../PhilLib/Language/Externalism.lean#L62) · [Diagram](Graph.html#PhilLib.Language.Externalism.twins_variation) · [Attribution](Derivations.md#origin-philliblanguageexternalismtwins_variation)

**Carrier**  `{ x // PhilLib.Language.Externalism.Fixes x }` (restricted)

Only equality of meanings at the two narrow duplicates has to carry over to equality of extension. No general principle about environmental causes enters this implication.

Allow a constant meaning to have distinct extensions. Twins then coexist with internalism and no meaning variation. The within-state test isolates the direction needed on duplicate pairs.

[Lean · content without fixes](../PhilLibTest/LogicLimits.lean#L116) · [Lean · content within state](../PhilLibTest/LogicLimits.lean#L137)

<a id="limit-philliblanguageimplicaturefewer_alternatives"></a>

### Implies · `Language.Implicature.fewer_alternatives`

[Original proof](../PhilLib/Language/Implicature.lean#L27) · [Diagram](Graph.html#PhilLib.Language.Implicature.fewer_alternatives) · [Attribution](Derivations.md#origin-philliblanguageimplicaturefewer_alternatives)

**Carrier**  `PhilLib.Intension W → Prop`

- Binder 5 · `PhilLib.Comparison.Implies small large`

An alternative affects choice only when strictly stronger than the utterance. Full inclusion of relevance sets guarantees the needed direction, but includes irrelevant comparisons.

For arbitrary permission tests, inclusion on strictly stronger alternatives alone is exact. Permit just the utterance and a missing stronger rival to distinguish the policies.

[Lean · quantity filter](../PhilLibTest/LogicLimits.lean#L319)

<a id="limit-philliblanguageimplicaturequantity_iff"></a>

### Equivalent · `Language.Implicature.quantity_iff`

[Original proof](../PhilLib/Language/Implicature.lean#L75) · [Diagram](Graph.html#PhilLib.Language.Implicature.quantity_iff) · [Attribution](Derivations.md#origin-philliblanguageimplicaturefewer_alternatives)

**Carrier**  `PhilLib.Language.Implicature.View W`

- Binder 4 · `PhilLib.Language.Implicature.Stronger p q`

Strict strength makes the single alternative a live defeater. Settled opinion turns absence of belief into belief in its negation. Consistency of the view rules out simultaneous belief in the alternative and its negation in the reverse proof.

For all nonempty views the equivalence holds exactly when the alternative is stronger or the two sentences cannot jointly hold. If they overlap without strict strength, take a single shared world as the entire information state. The utterance is permitted there alongside belief in the rival.

[Lean · quantity settled](../PhilLibTest/LogicLimits.lean#L349)

<a id="limit-philliblanguageimplicaturerelevance_strict"></a>

### Strict · `Language.Implicature.relevance_strict`

[Original proof](../PhilLib/Language/Implicature.lean#L101) · [Diagram](Graph.html#PhilLib.Language.Implicature.relevance_strict) · [Attribution](Derivations.md#origin-philliblanguageimplicaturerelevance_strict)

**Carrier**  `PhilLib.Language.Implicature.View W`

- Binder 4 · `PhilLib.Language.Implicature.Stronger p q`
- Binder 5 · `∃ w, q w`

Removing relevance always relaxes the choice rule. A stronger rival realized somewhere gives a witness blocked by relevance. Failure of converse entailment supplies a world where the weaker utterance remains admissible.

Strictness recovers both strength and possibility from the failed-converse witness. With no world satisfying the rival, no nonempty information state could believe it. The relevance policy would then have no effect.

[Lean · quantity strict](../PhilLibTest/LogicLimits.lean#L378)

<a id="limit-philliblanguageimplicaturesingleton_iff"></a>

### Equivalent · `Language.Implicature.singleton_iff`

[Original proof](../PhilLib/Language/Implicature.lean#L32) · [Diagram](Graph.html#PhilLib.Language.Implicature.singleton_iff) · [Attribution](Derivations.md#origin-philliblanguageimplicaturefewer_alternatives)

**Carrier**  `PhilLib.Intension W → Prop`

- Binder 4 · `PhilLib.Language.Implicature.Stronger p q`

A salient competitor excludes a choice only if strictly stronger. The reverse implication from permission of the utterance and exclusion of the rival is independent of that ordering.

Strict strength is necessary when permission tests range freely. A test permitting everything would pass choice for a rival failing the strength condition while violating explicit exclusion.

[Lean · quantity singleton](../PhilLibTest/LogicLimits.lean#L336)

<a id="limit-philliblanguageinferentialrolecomplete_transfer"></a>

### Implies · `Language.InferentialRole.complete_transfer`

[Original proof](../PhilLib/Language/InferentialRole.lean#L64) · [Diagram](Graph.html#PhilLib.Language.InferentialRole.complete_transfer) · [Attribution](Derivations.md#origin-philliblanguageinferentialrolerole_iff)

**Carrier**  `S × S`

- Binder 5 · `PhilLib.Language.InferentialRole.Complete r v`

The implication needs mutual licensing for truth-equivalent sentences. Completeness for all individual truth-preserving inferences supplies more licenses than those pairs require. The preorder converts mutual licensing into full single-premise role agreement.

Oppositely ordered two-sentence practices can agree on exactly which pairs are equivalent while missing a one-way semantic inference. The identity-only practice in sound_strict shows why even the restricted mutual condition cannot simply be omitted.

[Lean · role one way](../PhilLibTest/LogicLimits.lean#L424)

<a id="limit-philliblanguageinferentialrolesound_transfer"></a>

### Implies · `Language.InferentialRole.sound_transfer`

[Original proof](../PhilLib/Language/InferentialRole.lean#L57) · [Diagram](Graph.html#PhilLib.Language.InferentialRole.sound_transfer) · [Attribution](Derivations.md#origin-philliblanguageinferentialrolerole_iff)

**Carrier**  `S × S`

- Binder 5 · `PhilLib.Language.InferentialRole.Sound r v`

Both licenses in a mutual pair must preserve truth to transport role identity. Soundness on unrelated one-way steps is unnecessary. The preorder assumptions are still used in extracting mutual derivability.

Invert the truth ordering of a two-sentence practice. Agreement of roles still matches agreement of truth conditions while a one-way license fails soundness. In complete_strict the local practice instead identifies pairs that differ in truth elsewhere.

[Lean · role one way](../PhilLibTest/LogicLimits.lean#L424)

<a id="limit-philliblanguagematerialinferencemonotone"></a>

### Implies · `Language.MaterialInference.monotone`

[Original proof](../PhilLib/Language/MaterialInference.lean#L24) · [Diagram](Graph.html#PhilLib.Language.MaterialInference.monotone) · [Attribution](Derivations.md#origin-philliblanguagematerialinferencemonotone)

**Carrier**  `S`

- Binder 5 · `PhilLib.Comparison.Implies Γ Δ`

The inclusion proof uses generalized cut and the license to repeat any premise. Actual containment of the smaller stock in the larger is sufficient even if many additional commitments can be derived.

The exact condition is that the larger stock licenses every premise of the smaller one. The necessity direction uses premise inclusion and the converse uses composition alone. This concerns sets of premises in the structural practice.

[Lean · material exact](../PhilLibTest/LogicLimits.lean#L412)

<a id="limit-philliblanguagemonadicnarrow_strict"></a>

### Strict · `Language.Monadic.narrow_strict`

[Original proof](../PhilLib/Language/DescriptionSyntax.lean#L117) · [Diagram](Graph.html#PhilLib.Language.Monadic.narrow_strict) · [Attribution](Derivations.md#origin-philliblanguagemonadicscope_iff)

**Carrier**  `Bool → D → Prop`

- Binder 2 · `Nonempty D`

Narrow negation still asserts a unique bearer. Nonemptiness supplies a positive example with that bearer. The implication itself and its failed converse on an empty restriction require no domain member.

Strictness yields an individual by unpacking the narrow witness. On an empty domain wide negation always succeeds and narrow always fails, so the positive witness disappears even though the converse still fails.

[Lean · description domain](../PhilLibTest/LogicLimits.lean#L400)

<a id="limit-philliblanguagespeechactsbelief_felicity"></a>

### Equivalent · `Language.SpeechActs.belief_felicity`

[Original proof](../PhilLib/Language/SpeechActs.lean#L153) · [Diagram](Graph.html#PhilLib.Language.SpeechActs.belief_felicity) · [Attribution](Derivations.md#origin-philliblanguagespeechactsbelief_felicity)

**Carrier**  `PhilLib.Intension W`

- Binder 4 · `s.believes = PhilLib.Language.SpeechActs.BeliefTest m s.actual`

The assertion clauses make preparation and content automatic, leaving the stipulated belief predicate as the full felicity test. The alignment condition identifies that predicate with belief in a separate relational model.

Functional and propositional extensionality recover the stated equality from equivalence for all contents. This tests calibration of the two belief encodings and cannot independently justify a philosophical assertion norm.

[Lean · speaker alignment](../PhilLibTest/LogicLimits.lean#L439)

<a id="limit-philliblanguagetransmissiondescriptive_agreement"></a>

### Equivalent · `Language.Transmission.descriptive_agreement`

[Original proof](../PhilLib/Language/Transmission.lean#L97) · [Diagram](Graph.html#PhilLib.Language.Transmission.descriptive_agreement) · [Attribution](Derivations.md#origin-philliblanguagetransmissiondescriptive_agreement)

**Carrier**  `X → D`

- Binder 4 · `PhilLib.Language.Transmission.Rooted h`
- Binder 6 · `∀ (x : X) (d : D), PhilLib.Language.Transmission.Origin h x d → F x d ∧ ∀ (e : D), F x e → e = d`

A rooted use has an inherited object. Local preservation plus unique descriptive accuracy makes it the identified referent. Conversely an identifying assignment agrees with each inherited object by uniqueness, then with each link by rooting.

In the relay a universally true description applies to every origin but identifies nothing uniquely. The historical assignment survives. Replacing it with a description uniquely selecting the inherited object permits both assignments to coincide.

[Lean · transmission ambiguity](../PhilLibTest/LogicLimits.lean#L216) · [Lean · transmission matching](../PhilLibTest/LogicLimits.lean#L212)

<a id="limit-philliblanguagetransmissiondescriptive_conflict"></a>

### Conflict · `Language.Transmission.descriptive_conflict`

[Original proof](../PhilLib/Language/Transmission.lean#L111) · [Diagram](Graph.html#PhilLib.Language.Transmission.descriptive_conflict) · [Attribution](Derivations.md#origin-philliblanguagetransmissiondescriptive_agreement)

**Carrier**  `X → D`

- Binder 5 · `∃ r, PhilLib.Language.Transmission.Local h r`
- Binder 6 · `∃ r, PhilLib.Language.Transmission.Identifies F r`
- Binder 9 · `PhilLib.Language.Transmission.Origin h x d`
- Binder 10 · `¬F x d`

An origin excluded by the description rules out a common assignment through finite propagation. Local and descriptive realizability supply the separate witnesses required for conflict. The obstruction itself uses neither existence premise nor global rooting.

Under rootedness and separate realizability, conflict is equivalent to some excluded inherited object. Test each antecedent separately. Accurate descriptions in the relay allow a shared assignment. Unconnected dubbings permit an excluded non-origin. Conflicting dubbings or empty descriptions remove one witness each.

[Lean · transmission mismatch](../PhilLibTest/LogicLimits.lean#L193) · [Lean · transmission matching](../PhilLibTest/LogicLimits.lean#L212) · [Lean · transmission ambiguity](../PhilLibTest/LogicLimits.lean#L216) · [Lean · transmission no description](../PhilLibTest/LogicLimits.lean#L230) · [Lean · transmission no history](../PhilLibTest/LogicLimits.lean#L237) · [Lean · transmission no chain](../PhilLibTest/LogicLimits.lean#L245)

<a id="limit-philliblanguagetransmissionlocal_iff"></a>

### Equivalent · `Language.Transmission.local_iff`

[Original proof](../PhilLib/Language/Transmission.lean#L52) · [Diagram](Graph.html#PhilLib.Language.Transmission.local_iff) · [Attribution](Derivations.md#origin-philliblanguagetransmissionlocal_iff)

**Carrier**  `X → D`

- Binder 4 · `PhilLib.Language.Transmission.Rooted h`

Local preservation implies inheritance by induction on finite chains. The converse needs a known origin at the lending endpoint to force agreement across an edge. Dubbing constraints already follow by chains of length zero.

Requiring origins only for lenders suffices. This admits disconnected isolated uses. The rootless_strict example with an unanchored edge shows why leaving arbitrary disconnected borrowing links unchecked defeats the converse.

[Lean · transmission agents](../PhilLibTest/LogicLimits.lean#L166)

<a id="limit-philliblanguagetransmissionrealization_iff"></a>

### Equivalent · `Language.Transmission.realization_iff`

[Original proof](../PhilLib/Language/Transmission.lean#L77) · [Diagram](Graph.html#PhilLib.Language.Transmission.realization_iff) · [Attribution](Derivations.md#origin-philliblanguagetransmissionlocal_iff)

**Carrier**  `{ x // PhilLib.Language.Transmission.Rooted x }` (restricted)

A local assignment forces agreement of converging chains without any existence premise. The other direction chooses an origin at each use and uses rooting again to recover the individual links. Coherence checks directed chains only.

A lender with no origin lends to two recipients dubbed differently. Each recipient has one origin, so all convergent chains agree. The two outgoing links nonetheless demand distinct referents for the same lender. This failure persists with a nonempty referent domain.

[Lean · transmission rootless](../PhilLibTest/LogicLimits.lean#L179)

<a id="limit-phillibsemanticsupportborderline_fixed"></a>

### Equivalent · `SemanticSupport.borderline_fixed`

[Original proof](../PhilLib/Language/Support.lean#L48) · [Diagram](Graph.html#PhilLib.SemanticSupport.borderline_fixed) · [Attribution](Derivations.md#origin-phillibsemanticsupportgap_iff)

**Carrier**  `PhilLib.Intension W`

- Binder 2 · `Nonempty W`

The fixed-point equation allows gaps and gluts. A nonempty space of precisifications prevents universal truth and universal falsity from coinciding positively. Borderline status itself already supplies witnesses in both directions of evaluation.

The uniform equivalence forces a nonempty carrier. Otherwise the constantly true proposition also receives universal negative support, making its support fixed without any disagreeing precisifications.

[Lean · support empty](../PhilLibTest/LogicLimits.lean#L457)

<a id="limit-phillibsemanticsupportconsistent_fixed"></a>

### Equivalent · `SemanticSupport.consistent_fixed`

[Original proof](../PhilLib/Language/Support.lean#L35) · [Diagram](Graph.html#PhilLib.SemanticSupport.consistent_fixed) · [Attribution](Derivations.md#origin-phillibsemanticsupportgap_iff)

**Carrier**  `X`

- Binder 3 · `∀ (x : X), PhilLib.ManyValued.Allows PhilLib.ManyValued.Logic.k3 (s x)`

Consistency removes the glut solution from the fixed-point equation. A gap gives a fixed point independently of consistency. The equation classifies support pairs and assumes no account of how self-reference arises.

Uniform equivalence on the range of the support assignment forces consistency there. Any glut gives a negation-fixed value violating the gap criterion. Values outside the range remain unrestricted.

[Lean · support glut](../PhilLibTest/LogicLimits.lean#L452)

<a id="limit-phillibvaguenesssorites"></a>

### Trilemma · `Vagueness.sorites`

[Original proof](../PhilLib/Language/Boundaries.lean#L36) · [Diagram](Graph.html#PhilLib.Vagueness.sorites) · [Attribution](Derivations.md#origin-phillibvaguenesssorites)

**Carrier**  `Nat → Prop`

- Binder 2 · `0 < n`

Propagation through the finite series conflicts with opposing endpoint requirements. Positive length is needed only to realize the endpoints together when tolerance is dropped. The two other pairs have constant witnesses.

At length zero the endpoint pair alone is contradictory. Recover strict positivity from the endpoint witness in the trilemma converted from the minimal family. This is a constraint on series length rather than on local cut placement.

[Lean · sorites length](../PhilLibTest/LogicLimits.lean#L471)

<a id="limit-phillibvaguenesssorites_minimal"></a>

### MinimalConflict · `Vagueness.sorites_minimal`

[Original proof](../PhilLib/Language/Boundaries.lean#L46) · [Diagram](Graph.html#PhilLib.Vagueness.sorites_minimal) · [Attribution](Derivations.md#origin-phillibvaguenesssorites)

**Carrier**  `Nat → Prop`

- Binder 2 · `0 < n`

The deletion test concerns a family with three members. Tolerance through all steps is one member. Removing it must restore satisfiability of the two endpoints on the same series.

Positivity is equivalent to minimal conflict for that grouping. Separating tolerance into individual steps changes the test. A cut immediately after any omitted step realizes all the remaining individual steps together with both endpoints.

[Lean · sorites length](../PhilLibTest/LogicLimits.lean#L471) · [Lean · sorites step](../PhilLibTest/LogicLimits.lean#L481)

<a id="area-law"></a>

## Law

<a id="limit-phillibrecognitioncollateral_iff"></a>

### Equivalent · `Recognition.collateral_iff`

[Original proof](../PhilLib/Law/Validity.lean#L106) · [Diagram](Graph.html#PhilLib.Recognition.collateral_iff) · [Attribution](Derivations.md#origin-phillibrecognitioncollateral_iff)

**Carrier**  `PhilLib.Recognition.Circumstances N`

- Binder 4 · `s.grave n`

A grave defect is one way to block authority. It enters only the deduction of a collateral requirement from an unbarred required act. A collateral obligation without a bar suffices independently.

Across all circumstances absence of authority is exact. Test necessity by setting collateral demands and bars both empty. An unsourced act can meet the weaker condition even without a grave defect.

[Lean · authority exact](../PhilLibTest/LogicLimits.lean#L281)

<a id="limit-phillibrecognitionincorporation_conflict"></a>

### Conflict · `Recognition.incorporation_conflict`

[Original proof](../PhilLib/Law/Validity.lean#L49) · [Diagram](Graph.html#PhilLib.Recognition.incorporation_conflict) · [Attribution](Derivations.md#origin-phillibrecognitionincorporation_iff)

**Carrier**  `N → Prop`

- Binder 3 · `PhilLib.Comparison.Separates s.source s.qualifies`

The two rules compete for the same membership predicate. Each can be realized separately by its own extension. A sourced enactment failing the moral condition makes those extensions disagree.

The failing enactment is necessary as well as sufficient. Without it, source status itself realizes both criteria. An incorporated norm need not exist for the conflict between criteria to hold.

[Lean · membership exact](../PhilLibTest/LogicLimits.lean#L259)

<a id="limit-phillibrecognitionpedigree_strict"></a>

### Strict · `Recognition.pedigree_strict`

[Original proof](../PhilLib/Law/Validity.lean#L42) · [Diagram](Graph.html#PhilLib.Recognition.pedigree_strict) · [Attribution](Derivations.md#origin-phillibrecognitionincorporation_iff)

**Carrier**  `N`

- Binder 3 · `∃ n, PhilLib.Recognition.Incorporated s n`
- Binder 4 · `PhilLib.Comparison.Separates s.source s.qualifies`

Incorporated status implies source status by projection. The passing rule witnesses the stronger side and the failing rule witnesses breakdown of the converse. These demands are distinct from disagreement between two possible membership definitions.

Extract both witnesses from strictness. If every sourced rule fails, the criteria can still disagree but positive realization of incorporation fails. If none fails, the reverse implication also holds.

[Lean · pedigree exact](../PhilLibTest/LogicLimits.lean#L271)

<a id="area-logic"></a>

## Logic

<a id="limit-phillibcounterfactualcemfor_equivalent"></a>

### Equivalent · `Counterfactual.cemFor_equivalent`

[Original proof](../PhilLib/Logic/SelectionMaps.lean#L42) · [Diagram](Graph.html#PhilLib.Counterfactual.cemFor_equivalent) · [Attribution](Derivations.md#origin-phillibcounterfactualcemfor_equivalent)

**Carrier**  `PhilLib.Counterfactual.Selection W`

- Binder 6 · `PhilLib.Determines (fun x i => test i x) id`

[Library · `Counterfactual.cemFor_recovery_iff`](../PhilLib/Logic/Counterfactual.lean#L182) · [Library · `Counterfactual.cemFor_of_cem`](../PhilLib/Logic/Counterfactual.lean#L163)

The restricted-to-full direction uses separation of worlds by the entire test profile. Full-to-restricted uses only instantiation. A test for each singleton would be stronger than necessary.

A single positive Boolean test succeeds. Replace it by a constant test without changing the input or the selector class and the converse fails.

[Lean · cem separating](../PhilLibTest/LogicLimits.lean#L848) · [Lean · cem constant](../PhilLibTest/LogicLimits.lean#L859)

<a id="limit-phillibcounterfactualcemfor_strict"></a>

### Strict · `Counterfactual.cemFor_strict`

[Original proof](../PhilLib/Logic/SelectionMaps.lean#L49) · [Diagram](Graph.html#PhilLib.Counterfactual.cemFor_strict) · [Attribution](Derivations.md#origin-phillibcounterfactualcemfor_equivalent)

**Carrier**  `PhilLib.Counterfactual.Selection W`

- Binder 6 · `¬PhilLib.Determines (fun x i => test i x) id`

[Library · `Counterfactual.cemFor_success_iff`](../PhilLib/Logic/Counterfactual.lean#L199) · [Library · `Counterfactual.cemFor_pair_iff`](../PhilLib/Logic/Counterfactual.lean#L168)

Distinct worlds with identical test results can be selected together regardless of the antecedent. The positive witness selects a single world. Both steps depend on the choice of selector class.

Hold the constant test fixed and require success. A singleton antecedent restores the converse. For an impossible antecedent success still allows an empty selection and prevents a singleton witness.

[Lean · cem constant](../PhilLibTest/LogicLimits.lean#L859) · [Lean · cem success](../PhilLibTest/LogicLimits.lean#L868) · [Lean · cem success impossible](../PhilLibTest/LogicLimits.lean#L878)

<a id="limit-phillibdefeasiblecumulative_strict"></a>

### Strict · `Defeasible.cumulative_strict`

[Original proof](../PhilLib/Logic/Disjunctive.lean#L61) · [Diagram](Graph.html#PhilLib.Defeasible.cumulative_strict) · [Attribution](Derivations.md#origin-phillibdefeasiblerational_disjunctive)

**Carrier**  `{ x // PhilLib.Defeasible.Regular x ∧ PhilLib.Defeasible.Cumulative x }` (restricted)

Regularity guarantees success and a nonempty selection on live unions. Cumulativity restricts both witnesses but is unused in the existing forward proof. A three-state one-edge order remains cumulative while violating rational monotonicity.

Cumulativity makes every refinement of an empty choice empty. An unrestricted predicate language also lets one retain an outside world while restricting the union to a single disjunct. Thus cumulativity alone alongside rationality suffices for this implication, and the original strictness witnesses survive.

[Lean · cumulative void](../PhilLibTest/LogicLimits.lean#L573) · [Lean · disjunction survival](../PhilLibTest/LogicLimits.lean#L619)

<a id="limit-phillibdefeasibledisjunctive_strict"></a>

### Strict · `Defeasible.disjunctive_strict`

[Original proof](../PhilLib/Logic/Disjunctive.lean#L53) · [Diagram](Graph.html#PhilLib.Defeasible.disjunctive_strict) · [Attribution](Derivations.md#origin-phillibdefeasiblerational_disjunctive)

**Carrier**  `{ x // PhilLib.Defeasible.Regular x }` (restricted)

The proof selects a disjunct containing a chosen world. A regular one-edge selection witnesses failure of the reverse and a ranked operation realizes rationality. Success alone need not furnish a selected world in a live union.

The successful singleton-only selector chooses nothing on the full input, so falsity is accepted after union but fails on both singleton disjuncts. Conversely, upward preservation of nonempty choice suffices with rationality even when success fails.

[Lean · selection void](../PhilLibTest/LogicLimits.lean#L553) · [Lean · cumulative void](../PhilLibTest/LogicLimits.lean#L573) · [Lean · disjunction survival](../PhilLibTest/LogicLimits.lean#L619) · [Lean · selection outside](../PhilLibTest/LogicLimits.lean#L645)

<a id="limit-phillibdefeasiblemonotone_strict"></a>

### Strict · `Defeasible.monotone_strict`

[Original proof](../PhilLib/Logic/Defeasible.lean#L153) · [Diagram](Graph.html#PhilLib.Defeasible.monotone_strict) · [Attribution](Derivations.md#origin-phillibdefeasiblepartial_smooth)

**Carrier**  `{ x // PhilLib.Defeasible.Regular x }` (restricted)

Strengthening by conjunction entails the old input. Monotonicity therefore yields rational monotonicity without using success, existence or even the compatibility guard. Regularity constrains the separation witnesses.

Forget the regularity proofs on both the ranked counterexample and the positive witness. Strictness survives over unrestricted choice operations on the same three worlds.

[Lean · unrestricted monotonicity](../PhilLibTest/LogicLimits.lean#L594)

<a id="limit-phillibdefeasiblerational_cautious"></a>

### Implies · `Defeasible.rational_cautious`

[Original proof](../PhilLib/Logic/Defeasible.lean#L92) · [Diagram](Graph.html#PhilLib.Defeasible.rational_cautious) · [Attribution](Derivations.md#origin-phillibdefeasiblecompatible_iff)

**Carrier**  `{ x // PhilLib.Defeasible.Regular x }` (restricted)

To use rational monotonicity for an accepted addition, the proof requires a selected world surviving that addition. Success on the strengthened choice certifies possibility of the old input and regular existence then supplies a world.

The singleton-only selector accepts falsity on the full input and loses it on restriction to one point. Under rationality the exact condition for cautious monotonicity is that nonempty strengthened choice imply nonempty old choice. This can hold even when success fails.

[Lean · selection void](../PhilLibTest/LogicLimits.lean#L553) · [Lean · selection survival](../PhilLibTest/LogicLimits.lean#L600) · [Lean · survival necessary](../PhilLibTest/LogicLimits.lean#L608) · [Lean · selection outside](../PhilLibTest/LogicLimits.lean#L645)

<a id="limit-phillibdefeasiblerational_disjunctive"></a>

### Implies · `Defeasible.rational_disjunctive`

[Original proof](../PhilLib/Logic/Disjunctive.lean#L22) · [Diagram](Graph.html#PhilLib.Defeasible.rational_disjunctive) · [Attribution](Derivations.md#origin-phillibdefeasiblerational_disjunctive)

**Carrier**  `{ x // PhilLib.Defeasible.Regular x }` (restricted)

Success places a chosen member of the union in at least one disjunct. Compatibility with that disjunct activates rational monotonicity. Success also disposes of the impossible-union case. The rules concern every predicate on one selection row.

Singleton-only choice blocks transfer without regular existence. It suffices for nonempty choice to propagate from the strengthened input back to the union. A selected point outside the union can be kept by adjoining the complement of one disjunct to the other. This uses the full predicate language.

[Lean · selection void](../PhilLibTest/LogicLimits.lean#L553) · [Lean · cumulative void](../PhilLibTest/LogicLimits.lean#L573) · [Lean · disjunction survival](../PhilLibTest/LogicLimits.lean#L619)

<a id="limit-phillibdefeasiblerational_strict"></a>

### Strict · `Defeasible.rational_strict`

[Original proof](../PhilLib/Logic/Defeasible.lean#L165) · [Diagram](Graph.html#PhilLib.Defeasible.rational_strict) · [Attribution](Derivations.md#origin-phillibdefeasiblepartial_smooth)

**Carrier**  `{ x // PhilLib.Defeasible.Regular x }` (restricted)

A one-edge partial order supplies a regular cautious but nonrational choice. Ranked choice realizes rationality. The forward implication has to prevent a nonempty strengthened choice emerging from an empty old choice.

The survival condition is necessary for cautious monotonicity and is sufficient under rationality. Both original witnesses satisfy it. A singleton-only selector blocks unrestricted transfer even though widening the class preserves both witnesses.

[Lean · selection void](../PhilLibTest/LogicLimits.lean#L553) · [Lean · selection survival](../PhilLibTest/LogicLimits.lean#L600) · [Lean · survival necessary](../PhilLibTest/LogicLimits.lean#L608)

<a id="limit-phillibinteractionsfitch_collapse"></a>

### Equivalent · `Interactions.fitch_collapse`

[Original proof](../PhilLib/Logic/Interactions.lean#L66) · [Diagram](Graph.html#PhilLib.Interactions.fitch_collapse) · [Attribution](Derivations.md#origin-phillibinteractionsfitch_collapse)

**Carrier**  `{ R // PhilLib.Frame.Reflexive R }` (restricted)

A single relation interprets both knowledge by a box and possibility by a diamond. Reflexivity supplies factivity in the forward proof and an accessible actual point in the reverse. The vocabulary contains all world predicates.

On a two-cycle every truth can be known at the opposite world and collapse fails. On a dead end every truth is necessary and none is knowable. These failures concern unrestricted transfers. A fixed frame may satisfy the equivalence vacuously.

[Lean · collapse cycle](../PhilLibTest/LogicLimits.lean#L657) · [Lean · collapse dead](../PhilLibTest/LogicLimits.lean#L666)

<a id="limit-phillibinteractionsties_conflict"></a>

### Conflict · `Interactions.ties_conflict`

[Original proof](../PhilLib/Logic/RankingAgreement.lean#L74) · [Diagram](Graph.html#PhilLib.Interactions.ties_conflict) · [Attribution](Derivations.md#origin-phillibinteractionsties_flat)

**Carrier**  `{ x // PhilLib.Interactions.SameTies x }` (restricted)

- Binder 3 · `∃ x y, x ≠ y`
- Binder 4 · `∃ e, ∀ (x y : W), e x = e y → x = y`

Flat similarity forces plausibility ties under the common-ties background. Two distinct worlds then contradict decisiveness. An injection into natural ranks is required to realize the decisive side separately. The existing conflict_iff proves the two size conditions exact.

For incompatibility one distinct pair and preservation of its tie in one direction at the selected point suffice. Remove that bridge while keeping both size assumptions and flat similarity can coexist with decisive revision. Original witnesses also meet the weaker bridge.

[Lean · rank one tie](../PhilLibTest/LogicLimits.lean#L53) · [Lean · rank split](../PhilLibTest/LogicLimits.lean#L62)

<a id="limit-phillibinteractionsties_decisive"></a>

### Equivalent · `Interactions.ties_decisive`

[Original proof](../PhilLib/Logic/RankingAgreement.lean#L40) · [Diagram](Graph.html#PhilLib.Interactions.ties_decisive) · [Attribution](Derivations.md#origin-phillibinteractionsties_flat)

**Carrier**  `{ x // PhilLib.Interactions.SameTies x }` (restricted)

Only ties at the specified point matter. Decisiveness and unrestricted conditional excluded middle each test absence of ties in their own row. The two directions transport ties in opposite directions.

Agreement at the chosen row alone suffices. A plausibility rank distinguishing two worlds tied by similarity can give a decisive row where conditional excluded middle fails on some antecedent.

[Lean · rank local](../PhilLibTest/LogicLimits.lean#L80) · [Lean · rank split](../PhilLibTest/LogicLimits.lean#L62)

<a id="limit-phillibinteractionsties_flat"></a>

### Equivalent · `Interactions.ties_flat`

[Original proof](../PhilLib/Logic/RankingAgreement.lean#L30) · [Diagram](Graph.html#PhilLib.Interactions.ties_flat) · [Attribution](Derivations.md#origin-phillibinteractionsties_flat)

**Carrier**  `{ x // PhilLib.Interactions.SameTies x }` (restricted)

The global tests respectively ask whether every similarity row and every plausibility row is flat. Forward transfer uses similarity ties implying plausibility ties. The reverse needs the opposite direction.

A split ranking realizes flat similarity and nonmonotone revision. For an individual pair, agreement of the two global flatness verdicts is exact even without identification of all ties.

[Lean · rank split](../PhilLibTest/LogicLimits.lean#L62) · [Lean · rank flat](../PhilLibTest/LogicLimits.lean#L89)

<a id="limit-phillibinteractionsuntied_independent"></a>

### Independent · `Interactions.untied_independent`

[Original proof](../PhilLib/Logic/RankingAgreement.lean#L81) · [Diagram](Graph.html#PhilLib.Interactions.untied_independent) · [Attribution](Derivations.md#origin-phillibinteractionsties_flat)

**Carrier**  `PhilLib.Interactions.Rankings W`

- Binder 3 · `∃ x y, x ≠ y`
- Binder 4 · `∃ e, ∀ (x y : W), e x = e y → x = y`

Independence permits separate similarity and plausibility rankings. An injective row realizes decisiveness and distinct worlds permit failure of flatness. Mixing the rows supplies both remaining combinations.

Recover both size conditions from independence. Its joint witness has flat similarity and decisive revision, a combination excluded if the rankings must agree on ties.

[Lean · rank split](../PhilLibTest/LogicLimits.lean#L62) · [Lean · rank size](../PhilLibTest/LogicLimits.lean#L95)

<a id="limit-phillibmanyvaluedrestrict_values"></a>

### Implies · `ManyValued.restrict_values`

[Original proof](../PhilLib/Logic/ManyValued.lean#L103) · [Diagram](Graph.html#PhilLib.ManyValued.restrict_values) · [Attribution](Derivations.md#origin-phillibmanyvaluednoglut_eval)

**Carrier**  `PhilLib.ManyValued.Sequent A`

- Binder 4 · `PhilLib.Comparison.Implies (PhilLib.ManyValued.Allows M) (PhilLib.ManyValued.Allows L)`

A valuation admitted by the target logic must be admissible for the source validity proof. This reverses the direction of sequent inclusion. Necessity of that condition depends on expressiveness of the sequent language.

With two atoms and these four matrices, the converse follows by testing explosion and excluded middle. These recognize exclusion of gluts and gaps respectively. This exact result need not extend to other connectives or vocabularies.

[Lean · matrix exact](../PhilLibTest/LogicLimits.lean#L774)

<a id="limit-phillibmodalimage_iff"></a>

### Equivalent · `Modal.image_iff`

[Original proof](../PhilLib/Logic/SelectionMaps.lean#L80) · [Diagram](Graph.html#PhilLib.Modal.image_iff) · [Attribution](Derivations.md#origin-phillibmodalimage_iff)

**Carrier**  `PhilLib.Modal.Formula A`

- Binder 7 · `PhilLib.Modal.BoundedMap m n f`

A bounded map gives pointwise preservation and reflection. Forth and back handle the two directions of the box step and the atom condition stabilizes valuations. Only truth on the image is compared.

Use identity between a one-point dead frame and a one-point loop with the same valuation. One edge condition holds in each orientation and boxed falsity changes truth. The test also separates the reverse truth direction by negating boxed falsity.

[Lean · bounded direction](../PhilLibTest/LogicLimits.lean#L728)

<a id="limit-phillibmodalreplay"></a>

### Implies · `Modal.replay`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L144) · [Diagram](Graph.html#PhilLib.Modal.replay) · [Attribution](Derivations.md#origin-phillibmodalreplay)

**Carrier**  `PhilLib.Modal.Formula A`

- Binder 4 · `PhilLib.Comparison.Implies Γ (PhilLib.Modal.Provable Δ)`

Target derivability of each extra source axiom is the only nonstructural premise in replay. The base rules are shared and necessitation treats the axioms globally.

The converse holds for arbitrary axiom predicates because an axiom is already provable in the source. Equality of axiom sets is unnecessary. Requiring even one unreproducible source axiom would defeat inclusion.

[Lean · replay exact](../PhilLibTest/LogicLimits.lean#L708)

<a id="limit-phillibmodalseparate"></a>

### Separates · `Modal.separate`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L164) · [Diagram](Graph.html#PhilLib.Modal.separate) · [Attribution](Derivations.md#origin-phillibmodalreplay)

**Carrier**  `PhilLib.Modal.Formula A`

- Binder 6 · `PhilLib.Modal.Validates A T R`
- Binder 7 · `¬PhilLib.Modal.Validates A S R`

Target validity on the chosen frame transfers every target derivation to validity there. Failure of source validity then excludes theorem-set inclusion. This tests an existential difference of theorems and makes no completeness assumption.

Both frame facts are needed for this unrestricted argument. With the two systems identical to S4 a reflexive singleton satisfies the positive premise and a dead singleton satisfies the negative premise separately. The identical theorem sets cannot be separated.

[Lean · frame split](../PhilLibTest/LogicLimits.lean#L714)

<a id="limit-phillibmodalstrict_of_missed"></a>

### Strict · `Modal.strict_of_missed`

[Original proof](../PhilLib/Logic/SelectionMaps.lean#L90) · [Diagram](Graph.html#PhilLib.Modal.strict_of_missed) · [Attribution](Derivations.md#origin-phillibmodalimage_iff)

**Carrier**  `PhilLib.Modal.Formula A`

- Binder 7 · `PhilLib.Modal.BoundedMap m n f`
- Binder 9 · `PhilLib.Modal.global W m p`
- Binder 10 · `¬PhilLib.Modal.global V n p`

A bounded map transfers all target global truths. A source truth failing in the target supplies separation, while self-implication realizes the stronger side. A missed world alone provides no formula distinguishing it.

An inclusion missing a duplicate dead component is bounded and non-surjective, yet projection back proves equal global theories. The loop test keeps a distinguishing formula but loses forward inclusion when edge preservation fails.

[Lean · bounded duplicate](../PhilLibTest/LogicLimits.lean#L738) · [Lean · bounded direction](../PhilLibTest/LogicLimits.lean#L728)

<a id="limit-phillibquantifiedsymmetric_equivalence"></a>

### Equivalent · `Quantified.symmetric_equivalence`

[Original proof](../PhilLib/Logic/Quantified.lean#L81) · [Diagram](Graph.html#PhilLib.Quantified.symmetric_equivalence) · [Attribution](Derivations.md#origin-phillibquantifiedsymmetric_equivalence)

**Carrier**  `PhilLib.Quantified.Domain W D`

- Binder 4 · `PhilLib.Frame.Symmetric R`

[Library · `Quantified.equivalence_iff_return`](../PhilLib/Logic/Quantified.lean#L142)

Domain decrease and increase can each be transported along finite paths. The symmetric-frame proof reverses every edge in one step. Its universal quantification over domain assignments permits a reachability cone as a test domain.

For any inhabited outer domain the schema equivalence is exact when each edge has a finite return path. A directed three-cycle meets this weaker condition without symmetry. Necessity uses potentially empty local domains. The existing step examples with a permanent object also separate the two schemata on populated domains.

[Lean · barcan return](../PhilLibTest/LogicLimits.lean#L753) · [Lean · barcan cycle](../PhilLibTest/LogicLimits.lean#L759)

<a id="limit-phillibrestrictedfitchclosure"></a>

### Equivalent · `RestrictedFitch.closure`

[Original proof](../PhilLib/Logic/RestrictedFitch.lean#L35) · [Diagram](Graph.html#PhilLib.RestrictedFitch.closure) · [Attribution](Derivations.md#origin-phillibrestrictedfitchunrestricted)

**Carrier**  `PhilLib.Intension W → Prop`

- Binder 3 · `PhilLib.Frame.Reflexive M`
- Binder 5 · `PhilLib.Epistemology.FactiveConjunctive K`

Closure under the Moore construction is fixed on both sides. Factivity and conjunction elimination yield unknowledgeability of each Moore sentence in the forward argument. Reflexivity provides witnesses only in the reverse direction.

It suffices to block knowledge of admissible Moore constructions and require an accessible truth-preserving point for each admissible truth. This leaves knowledge on unrelated contents unconstrained. The dead-end example defeats reverse transfer for the full vocabulary with identity knowledge.

[Lean · closure local](../PhilLibTest/LogicLimits.lean#L673) · [Lean · closure dead](../PhilLibTest/LogicLimits.lean#L695)

<a id="limit-phillibrestrictedfitchrestricted_strict"></a>

### Strict · `RestrictedFitch.restricted_strict`

[Original proof](../PhilLib/Logic/RestrictedFitch.lean#L99) · [Diagram](Graph.html#PhilLib.RestrictedFitch.restricted_strict) · [Attribution](Derivations.md#origin-phillibrestrictedfitchlearnable)

**Carrier**  `{ R // PhilLib.Frame.S5 R }` (restricted)

Restriction to factual propositions weakens the knowability demand by inclusion. S5 makes the separation informative even for introspective factive knowledge. The separating model distinguishes the observed and unobserved copies of a fact.

Both S5 witnesses remain available after forgetting the frame proofs. The implication is independent of the frame restriction, so strictness persists over arbitrary epistemic relations on the same four states.

[Lean · restricted all](../PhilLibTest/LogicLimits.lean#L689)

<a id="limit-phillibsuccessortestsfinite_equivalent"></a>

### Equivalent · `SuccessorTests.finite_equivalent`

[Original proof](../PhilLib/Logic/SuccessorTests.lean#L167) · [Diagram](Graph.html#PhilLib.SuccessorTests.finite_equivalent) · [Attribution](Derivations.md#origin-phillibsuccessortestsbooleantestsexcepton)

**Carrier**  `{ t // PhilLib.SuccessorTests.BooleanTests t }` (restricted)

- Binder 4 · `∀ (w : W), w ∈ worlds`

[Library · `SuccessorTests.BooleanTests.exceptOn`](../PhilLib/Logic/SuccessorTests.lean#L130)

The covering list permits a finite disjunction of tests oriented by complements. The false test starts the induction. The converse uses no finite cover or closure.

Keep Boolean closure on the natural numbers with an extra limit point. Tests eventually agree with their value at the limit, so they can distinguish any pair but cannot omit only the limit. On a finite space remove closure by repeating a positive test. The other finite clients keep the remaining closure laws while dropping the false test, complementation or binary joins in turn. The constants alone test the role of point separation.

[Lean · sr limit](../PhilLibTest/Logic/SuccessorTests.lean#L66) · [Lean · sr two rows](../PhilLibTest/Logic/SuccessorTests.lean#L11) · [Lean · sr constants](../PhilLibTest/Logic/SuccessorTests.lean#L91) · [Lean · sr no bottom](../PhilLibTest/Logic/SuccessorTests.lean#L106) · [Lean · sr no neg](../PhilLibTest/Logic/SuccessorTests.lean#L121) · [Lean · sr no join](../PhilLibTest/Logic/SuccessorTests.lean#L139)

<a id="limit-phillibtenseeternal_iff"></a>

### Equivalent · `Tense.eternal_iff`

[Original proof](../PhilLib/Logic/TemporalApplications.lean#L39) · [Diagram](Graph.html#PhilLib.Tense.eternal_iff) · [Attribution](Derivations.md#origin-phillibtenseever_iff)

**Carrier**  `PhilLib.Inventory.Model T D`

- Binder 4 · `∀ (t u : T), PhilLib.Time.Comparable r t u`

Comparability gives every occurrence a past, present or future location relative to each date. To recover the tensed range from eternalism the model's support field also excludes counts of individuals occurring nowhere.

For the implication from tensed counting to eternalism, one possible individual already forces comparability uniformly over models. Place it at a single date and count it exactly at comparable dates. A fixed occurrence pattern may be less discriminating.

[Lean · tense exact](../PhilLibTest/LogicLimits.lean#L820)

<a id="limit-phillibtenselinearities"></a>

### Independent · `Tense.linearities`

[Original proof](../PhilLib/Logic/Tense.lean#L185) · [Diagram](Graph.html#PhilLib.Tense.linearities) · [Attribution](Derivations.md#origin-phillibtenselin_iff)

**Carrier**  `{ x // PhilLib.Tense.StrictFlow x }` (restricted)

The four witnesses satisfy both irreflexivity and transitivity, so the two local linearity tests can vary independently even in strict flows. The antichain meets both local tests vacuously without global comparability.

Erase the strict-flow certificates and all four witnesses remain on the same four dates. This preserves independence for unrestricted relations. Requiring global comparability instead would force both local tests.

[Lean · linearity free](../PhilLibTest/LogicLimits.lean#L837)

<a id="area-metaethics"></a>

## Metaethics

<a id="limit-phillibnormembeddingrectangular"></a>

### Equivalent · `NormEmbedding.rectangular`

[Original proof](../PhilLib/Metaethics/Embedding.lean#L133) · [Diagram](Graph.html#PhilLib.NormEmbedding.rectangular) · [Attribution](Derivations.md#origin-phillibnormembeddingfactual_iff)

**Carrier**  `F → Prop`

- Binder 6 · `∃ s, norms s ∧ s n`

Projection of a surviving joint point always yields a live factual assignment. Rebuilding a point from each fact uses a compatible standard and the product decomposition.

The standard witness is necessary exactly when some factual assignment is live. With no such assignment equality is vacuous. The public correlation case separately tests loss of the product assumption.

[Lean · standard witness](../PhilLibTest/PracticalLimits.lean#L490)

<a id="area-metaphysics"></a>

## Metaphysics

<a id="limit-phillibconstitutionhistory_trilemma"></a>

### Trilemma · `Constitution.history_trilemma`

[Original proof](../PhilLib/Metaphysics/Constitution.lean#L172) · [Diagram](Graph.html#PhilLib.Constitution.history_trilemma) · [Attribution](Derivations.md#origin-phillibconstitutionscenario_at_issue)

**Carrier**  `{ x // PhilLib.Constitution.AtIssue x }` (restricted)

The historical criterion identifies the designated pair from actual agreement. The crushing difference then refutes identity. Neither the constitution link nor present co-location enters that argument.

All three pairwise witnesses still qualify on the full case space. The lifted trilemma isolates the tension between actual-history individuation and unequal modal survival.

[Lean · clay hierarchy](../PhilLibTest/MetaphysicalLimits.lean#L48)

<a id="limit-phillibconstitutionidentity_at_issue"></a>

### Implies · `Constitution.identity_at_issue`

[Original proof](../PhilLib/Metaphysics/Constitution.lean#L78) · [Diagram](Graph.html#PhilLib.Constitution.identity_at_issue) · [Attribution](Derivations.md#origin-phillibconstitutionidentity_at_issue)

**Carrier**  `{ x // PhilLib.Constitution.AtIssue x }` (restricted)

Universal constitution identity yields the designated equality by instantiation. Having the same nonempty material profile at the actual time adds no step.

Any constitution link from the designated clay to the designated statue suffices, wherever it occurs. Retargeting the only link to the clay itself leaves present co-location intact while the names denote different objects.

[Lean · clay incidence](../PhilLibTest/MetaphysicalLimits.lean#L30) · [Lean · clay wrong pair](../PhilLibTest/MetaphysicalLimits.lean#L38)

<a id="limit-phillibconstitutionidentity_strict"></a>

### Strict · `Constitution.identity_strict`

[Original proof](../PhilLib/Metaphysics/Constitution.lean#L154) · [Diagram](Graph.html#PhilLib.Constitution.identity_strict) · [Attribution](Derivations.md#origin-phillibconstitutionscenario_at_issue)

**Carrier**  `{ x // PhilLib.Constitution.AtIssue x }` (restricted)

Rigidity of the two designators makes numerical identity sufficient for equality of every recorded stage. The profile map may assign the same values to distinct objects.

Remove both clauses of AtIssue. The implication and the original witnesses survive, including the coincident pair whose profiles never separate. This presupposes no extensionality law for profiles.

[Lean · clay hierarchy](../PhilLibTest/MetaphysicalLimits.lean#L48)

<a id="limit-phillibconstitutionmodal_strict"></a>

### Strict · `Constitution.modal_strict`

[Original proof](../PhilLib/Metaphysics/Constitution.lean#L164) · [Diagram](Graph.html#PhilLib.Constitution.modal_strict) · [Attribution](Derivations.md#origin-phillibconstitutionscenario_at_issue)

**Carrier**  `{ x // PhilLib.Constitution.AtIssue x }` (restricted)

The actual world is an index of the family of histories. Universal agreement therefore entails actual agreement independently of constitution. Strictness uses a different world to separate the histories.

On unrestricted two-world cases the crushing scenario still witnesses a failure of the converse. A single world would leave no alternative history for this argument.

[Lean · clay hierarchy](../PhilLibTest/MetaphysicalLimits.lean#L48)

<a id="limit-phillibconstitutiontemporal_conflict"></a>

### Conflict · `Constitution.temporal_conflict`

[Original proof](../PhilLib/Metaphysics/Constitution.lean#L143) · [Diagram](Graph.html#PhilLib.Constitution.temporal_conflict) · [Attribution](Derivations.md#origin-phillibconstitutionscenario_at_issue)

**Carrier**  `{ x // PhilLib.Constitution.AtIssue x }` (restricted)

One constitution link for this pair makes the universal identity principle incompatible with divergent lifetimes. The shared present profile motivates the puzzle but carries no inferential weight.

Without the designated link a reflexive constitution instance, present co-location and different later lifetimes coexist. Retaining any link between the two designated objects rules out that model.

[Lean · clay incidence](../PhilLibTest/MetaphysicalLimits.lean#L30) · [Lean · clay wrong pair](../PhilLibTest/MetaphysicalLimits.lean#L38)

<a id="limit-phillibcounterpartagreement_iff"></a>

### Equivalent · `Counterpart.agreement_iff`

[Original proof](../PhilLib/Metaphysics/Counterpart.lean#L67) · [Diagram](Graph.html#PhilLib.Counterpart.agreement_iff) · [Attribution](Derivations.md#origin-phillibcounterpartidentity_iff)

**Carrier**  `{ x // PhilLib.Counterpart.Lawful a x }` (restricted)

Agreement of all possibility tests forces the candidate set of this subject to be exactly its singleton. Absence of distinct counterparts alone allows the empty set. Only the reverse implication draws on self-counterparthood.

The unrestricted characterization separates the self-link from exclusion of other candidates. Worldbound membership and uniqueness at home are dispensable for this step. Coverage of candidates by worlds remains in the atlas.

[Lean · counterpart exact](../PhilLibTest/MetaphysicalLimits.lean#L62)

<a id="limit-phillibcounterpartnecessity_strict"></a>

### Strict · `Counterpart.necessity_strict`

[Original proof](../PhilLib/Metaphysics/Counterpart.lean#L93) · [Diagram](Graph.html#PhilLib.Counterpart.necessity_strict) · [Attribution](Derivations.md#origin-phillibcounterpartpossibility_strict)

**Carrier**  `PhilLib.Quantified.Domain W D`

- Binder 9 · `PhilLib.Counterpart.Lawful a C`
- Binder 10 · `a.member w x`
- Binder 11 · `a.member u y`
- Binder 12 · `w ≠ u`
- Binder 13 · `C x y`

Self-counterparthood yields the implication to identity necessity. A candidate at a different world must be distinct by worldbound membership. That extra candidate gives a stronger universal test.

For all property extensions the exact conditions are a self-link and a distinct candidate. The property of being the subject separates them without reference to world labels. A qualitatively restricted vocabulary requires separate investigation.

[Lean · counterpart extra](../PhilLibTest/MetaphysicalLimits.lean#L69) · [Lean · counterpart needed](../PhilLibTest/MetaphysicalLimits.lean#L84)

<a id="limit-phillibcounterpartpossibility_strict"></a>

### Strict · `Counterpart.possibility_strict`

[Original proof](../PhilLib/Metaphysics/Counterpart.lean#L81) · [Diagram](Graph.html#PhilLib.Counterpart.possibility_strict) · [Attribution](Derivations.md#origin-phillibcounterpartpossibility_strict)

**Carrier**  `PhilLib.Quantified.Domain W D`

- Binder 9 · `PhilLib.Counterpart.Lawful a C`
- Binder 10 · `a.member w x`
- Binder 11 · `a.member u y`
- Binder 12 · `w ≠ u`
- Binder 13 · `C x y`

The self-link preserves every identity possibility. Different home worlds and worldbound membership supply a distinct candidate whose presence makes the converse fail.

The singleton test for the extra candidate works on any covering atlas. Conversely strict expansion requires a self-link and at least one distinct candidate, even if their worlds overlap.

[Lean · counterpart extra](../PhilLibTest/MetaphysicalLimits.lean#L69) · [Lean · counterpart needed](../PhilLibTest/MetaphysicalLimits.lean#L84)

<a id="limit-phillibdependenceasymmetric_conflict"></a>

### Conflict · `Dependence.asymmetric_conflict`

[Original proof](../PhilLib/Metaphysics/Dependence.lean#L71) · [Diagram](Graph.html#PhilLib.Dependence.asymmetric_conflict) · [Attribution](Derivations.md#origin-phillibdependencerigid_self)

**Carrier**  `{ x // PhilLib.Dependence.Possible false x }` (restricted)

Possible existence excludes vacuous necessity for the dependent. Co-variation already entails the reverse rigid requirement explicitly denied by asymmetric dependence.

Dropping possibility preserves the full conflict and both witnesses. This incompatibility concerns existence patterns and says nothing about a direction of explanation.

[Lean · asymmetric unrestricted](../PhilLibTest/MetaphysicalLimits.lean#L105)

<a id="limit-phillibdependencefixed_iff"></a>

### Equivalent · `Dependence.fixed_iff`

[Original proof](../PhilLib/Metaphysics/Dependence.lean#L104) · [Diagram](Graph.html#PhilLib.Dependence.fixed_iff) · [Attribution](Derivations.md#origin-phillibdependencefixed_iff)

**Carrier**  `{ x_1 // PhilLib.Dependence.Possible x x_1 }` (restricted)

Fixed membership implies a uniform witness directly. Recovering class membership from a uniform conditional requires a world where the antecedent holds or an independently inhabited class.

The reverse implication holds exactly when the subject is possible or the class is inhabited. An impossible subject and an empty class let the subject witness the conditional vacuously.

[Lean · uniform exact](../PhilLibTest/MetaphysicalLimits.lean#L110)

<a id="limit-phillibdependencefixed_strict"></a>

### Strict · `Dependence.fixed_strict`

[Original proof](../PhilLib/Metaphysics/Dependence.lean#L132) · [Diagram](Graph.html#PhilLib.Dependence.fixed_strict) · [Attribution](Derivations.md#origin-phillibdependencefixed_iff)

**Carrier**  `{ x // PhilLib.Dependence.Possible none x }` (restricted)

A single eligible requisite supplies an eligible existent in every relevant world, regardless of whether the dependent is possible. Alternating bearers separate the two quantifier orders even with a possible subject.

The full strict comparison survives on unrestricted occurrence assignments. The fixed class still excludes the dependent itself in this example.

[Lean · fixed unrestricted](../PhilLibTest/MetaphysicalLimits.lean#L138)

<a id="limit-phillibdependencegeneric_of_rigid"></a>

### Implies · `Dependence.generic_of_rigid`

[Original proof](../PhilLib/Metaphysics/Dependence.lean#L93) · [Diagram](Graph.html#PhilLib.Dependence.generic_of_rigid) · [Attribution](Derivations.md#origin-phillibdependencesingleton_iff)

**Carrier**  `PhilLib.Quantified.Domain W D`

- Binder 6 · `∀ (w : W), F w y`

The proof uses the named requisite at every world, although the definition of the generic role also admits the dependent. The comparison ranges over all existence assignments.

The exact uniform condition is eligibility of the dependent or the requisite at each world. A domain containing just those two labels tests necessity. Barring self-fulfilment would change the test.

[Lean · rigid eligibility](../PhilLibTest/MetaphysicalLimits.lean#L124)

<a id="limit-phillibessenceanalysis_iff"></a>

### Equivalent · `Essence.analysis_iff`

[Original proof](../PhilLib/Metaphysics/Essence.lean#L84) · [Diagram](Graph.html#PhilLib.Essence.analysis_iff) · [Attribution](Derivations.md#origin-phillibessenceanalysis_invariant)

**Carrier**  `{ x // PhilLib.Essence.Sound x ∧ PhilLib.Essence.PopulatedEssence x }` (restricted)

Analysis always implies invariance. In reverse, soundness supplies necessity for essential predicates. Population supplies a comparison predicate for each subject, though only subjects with some conditionally necessary predicate require one.

Under invariance the restricted population condition together with soundness characterizes analysis. A populated singleton with a false essential predication refutes dropping soundness. An empty essential profile can defeat the reverse transfer even when sound.

[Lean · essence population](../PhilLibTest/MetaphysicalLimits.lean#L147) · [Lean · essence soundness](../PhilLibTest/MetaphysicalLimits.lean#L157) · [Lean · essence weakened](../PhilLibTest/MetaphysicalLimits.lean#L162)

<a id="limit-phillibessencecategorical_strict"></a>

### Strict · `Essence.categorical_strict`

[Original proof](../PhilLib/Metaphysics/Essence.lean#L63) · [Diagram](Graph.html#PhilLib.Essence.categorical_strict) · [Attribution](Derivations.md#origin-phillibessencecategorical_implies)

**Carrier**  `{ x // PhilLib.Essence.RequiresExistence () () x }` (restricted)

Unconditional truth implies truth wherever the subject exists. Requiring predication to entail existence permits a reading in terms of necessary existence, but the implication itself needs no such bridge.

Drop the bridge and retain the contingent subject as a counterexample to the converse. Both tests still have a positive instance on the two-world domain.

[Lean · essence weakened](../PhilLibTest/MetaphysicalLimits.lean#L162)

<a id="limit-phillibessenceempty_separates"></a>

### Separates · `Essence.empty_separates`

[Original proof](../PhilLib/Metaphysics/Essence.lean#L107) · [Diagram](Graph.html#PhilLib.Essence.empty_separates) · [Attribution](Derivations.md#origin-phillibessenceanalysis_invariant)

**Carrier**  `{ x // PhilLib.Essence.Sound x }` (restricted)

The empty essential profile satisfies soundness vacuously. It is invariant, yet fails the analysis because one predicate holds wherever the subject exists.

The separation survives removal of the soundness restriction. The exact population test locates the problem at a subject with a necessary predicate and no essential predicate.

[Lean · essence weakened](../PhilLibTest/MetaphysicalLimits.lean#L162) · [Lean · essence population](../PhilLibTest/MetaphysicalLimits.lean#L147)

<a id="limit-phillibessencesingleton_trilemma"></a>

### Trilemma · `Essence.singleton_trilemma`

[Original proof](../PhilLib/Metaphysics/Essence.lean#L180) · [Diagram](Graph.html#PhilLib.Essence.singleton_trilemma) · [Attribution](Derivations.md#origin-phillibessencepair_setting)

**Carrier**  `{ x // PhilLib.Essence.Setting false true false true x }` (restricted)

The contradiction uses the direction from co-presence to membership. Together with singleton availability it gives conditional necessity, which the analysis converts into an essential predication. The reverse reading of membership and the containment verdict play different roles.

A two-object model retains soundness, possible essential containment, both containment directions and the converse membership implication. Deleting the co-presence-to-membership direction lets all three claims coexist. This tests the bridge outside ordinary singleton semantics.

[Lean · singleton gap](../PhilLibTest/MetaphysicalLimits.lean#L172)

<a id="limit-phillibessencesound_separates"></a>

### Separates · `Essence.sound_separates`

[Original proof](../PhilLib/Metaphysics/Essence.lean#L98) · [Diagram](Graph.html#PhilLib.Essence.sound_separates) · [Attribution](Derivations.md#origin-phillibessenceanalysis_invariant)

**Carrier**  `{ x // PhilLib.Essence.PopulatedEssence x }` (restricted)

A populated subject can have two necessarily coextensive labels with different verdicts. Soundness constrains essential labels individually and supplies no substitution principle.

The same separation survives on the full model space. Its one essential label rules out explaining the failure by an empty profile.

[Lean · essence weakened](../PhilLibTest/MetaphysicalLimits.lean#L162)

<a id="limit-phillibgroundingdescent"></a>

### Implies · `Grounding.descent`

[Original proof](../PhilLib/Metaphysics/FoundationsAndParts.lean#L16) · [Diagram](Graph.html#PhilLib.Grounding.descent) · [Attribution](Derivations.md#origin-phillibgroundingdescent)

**Carrier**  `{ x // PhilLib.Frame.Transitive x }` (restricted)

Induction gives a fundamental predecessor along a chain. The definition of Founded asks for a direct link, so the final step requires a way to shorten that chain.

Composition is needed only for edges starting at a fundamental fact. On the successor graph of the naturals, descent terminates but the fact at two has no direct fundamental ground.

[Lean · root edges](../PhilLibTest/MetaphysicalLimits.lean#L212) · [Lean · direct descent gap](../PhilLibTest/MetaphysicalLimits.lean#L189)

<a id="limit-phillibgroundingfounded_strict"></a>

### Strict · `Grounding.founded_strict`

[Original proof](../PhilLib/Metaphysics/RootedDescent.lean#L45) · [Diagram](Graph.html#PhilLib.Grounding.founded_strict) · [Attribution](Derivations.md#origin-phillibgroundingfounded_strict)

**Carrier**  `{ x // PhilLib.Grounding.Strict x }` (restricted)

The forward proof uses transitivity alone in addition to well-foundedness. The infinite ladder has a fundamental ground at zero and also admits infinite descent along positive ranks.

Dropping irreflexivity from the background preserves strictness. Removing all composition conditions can break the implication even on an irreflexive well-founded graph.

[Lean · transitive descent](../PhilLibTest/MetaphysicalLimits.lean#L205) · [Lean · direct descent gap](../PhilLibTest/MetaphysicalLimits.lean#L189)

<a id="limit-phillibinventoryagreement_iff"></a>

### Equivalent · `Inventory.agreement_iff`

[Original proof](../PhilLib/Metaphysics/Actualism.lean#L110) · [Diagram](Graph.html#PhilLib.Inventory.agreement_iff) · [Attribution](Derivations.md#origin-phillibinventoryglobal_iff)

**Carrier**  `{ x // PhilLib.Inventory.Local x }` (restricted)

Comprehensive quantification excludes varying occurrences only if every counted object is local. The reverse uses the built-in inclusion of occupants in the range.

With no variation the two policies hold jointly. Counting everyone everywhere despite varying occurrences refutes the unrestricted forward implication.

[Lean · range variation](../PhilLibTest/MetaphysicalLimits.lean#L586) · [Lean · inventory variants](../PhilLibTest/MetaphysicalLimits.lean#L234)

<a id="limit-phillibinventorybroad_iff"></a>

### Equivalent · `Inventory.broad_iff`

[Original proof](../PhilLib/Metaphysics/Actualism.lean#L76) · [Diagram](Graph.html#PhilLib.Inventory.broad_iff) · [Attribution](Derivations.md#origin-phillibinventoryall_iff)

**Carrier**  `{ x // PhilLib.Inventory.BroadAt a x }` (restricted)

Any counted outsider occurs somewhere by the support field. The opposite direction needs a way to admit at least one nonlocal witness when one occurs elsewhere. Comprehensive admission is sufficient.

A purely local inventory with a different occupant at each of two indices has novelty and no counted outsider. The counterexample preserves both intrinsic range bounds.

[Lean · inventory variants](../PhilLibTest/MetaphysicalLimits.lean#L234)

<a id="limit-phillibinventorybroad_strict"></a>

### Strict · `Inventory.broad_strict`

[Original proof](../PhilLib/Metaphysics/Actualism.lean#L133) · [Diagram](Graph.html#PhilLib.Inventory.broad_strict) · [Attribution](Derivations.md#origin-phillibinventoryrange_conflict)

**Carrier**  `{ x // PhilLib.Inventory.Novel false x }` (restricted)

The possibility of a missing occupant supplies the witness for comprehensive admission to imply nonlocal admission. Strictness in reverse uses two absent occupants so that a range can admit only one.

An everywhere occupied constant profile has a comprehensive local range and no nonlocal witness. The forward inference therefore fails without some novelty on comprehensive models.

[Lean · inventory variants](../PhilLibTest/MetaphysicalLimits.lean#L234)

<a id="limit-phillibinventoryrange_conflict"></a>

### Conflict · `Inventory.range_conflict`

[Original proof](../PhilLib/Metaphysics/Actualism.lean#L121) · [Diagram](Graph.html#PhilLib.Inventory.range_conflict) · [Attribution](Derivations.md#origin-phillibinventoryrange_conflict)

**Carrier**  `{ x // PhilLib.Inventory.Novel false x }` (restricted)

[Library · `Inventory.joint_range_iff`](../PhilLib/Metaphysics/Actualism.lean#L149)

Novelty is the obstruction to simultaneous local and comprehensive admission at a chosen index. Local-only and total inventories provide separate witnesses with the same occurrences.

The two policies hold jointly exactly in the absence of novelty, for arbitrary domains. A constant nonempty assignment shows that deleting the background restores compatibility.

[Lean · novel exact](../PhilLibTest/MetaphysicalLimits.lean#L229) · [Lean · inventory variants](../PhilLibTest/MetaphysicalLimits.lean#L234)

<a id="limit-philliblawsgovernance_conflict"></a>

### Conflict · `Laws.governance_conflict`

[Original proof](../PhilLib/Metaphysics/Laws.lean#L202) · [Diagram](Graph.html#PhilLib.Laws.governance_conflict) · [Attribution](Derivations.md#origin-philliblawssupervenes)

**Carrier**  `{ x // PhilLib.Laws.FixedStandards x ∧ ∀ (x_1 : Bool), PhilLib.Laws.Inference (x x_1) }` (restricted)

Equal actual distributions fix the verdict for one generalization through the fixed axioms and ranking. The incompatibility only needs this single verdict to be determined. The inference bridge keeps governance faithful to instances.

Retain the bridge, the axioms and the instantiated facts but vary the ranking. The best-system verdict can now agree with governance as governance changes. Conversely determination of this verdict suffices for incompatibility without the bridge.

[Lean · standards vary](../PhilLibTest/MetaphysicalLimits.lean#L248) · [Lean · law target only](../PhilLibTest/MetaphysicalLimits.lean#L264)

<a id="limit-philliblawsindependent"></a>

### Independent · `Laws.independent`

[Original proof](../PhilLib/Metaphysics/Laws.lean#L157) · [Diagram](Graph.html#PhilLib.Laws.independent) · [Attribution](Derivations.md#origin-philliblawsstudy_theorem)

**Carrier**  `{ x // PhilLib.Laws.Inference x }` (restricted)

Each of the four witnesses has the target regularity instantiated. The inference bridge prevents a governing verdict against its instances but does not align the governing relation with the ranking.

All four combinations remain realizable after dropping the bridge. This is variation across studies with independent inputs, distinct from a study family constrained by fixed standards.

[Lean · laws free](../PhilLibTest/MetaphysicalLimits.lean#L272)

<a id="limit-phillibmereologyregionswellfounded_strict_atomic"></a>

### Strict · `Mereology.Regions.wellFounded_strict_atomic`

[Original proof](../PhilLib/Metaphysics/Atomism.lean#L170) · [Diagram](Graph.html#PhilLib.Mereology.Regions.wellFounded_strict_atomic) · [Attribution](Derivations.md#origin-phillibmereologyregionsdescending)

**Carrier**  `{ p // PhilLib.Mereology.Parthood p ∧ PhilLib.Mereology.StrongSupplementation p }` (restricted)

Well-founded descent to an atom needs an order on parts. The strong supplementation restriction also holds of the region model containing a point in every inhabited region and an infinite descending sequence of tails.

Remove strong supplementation from the background. The discrete relation and region inclusion still supply the two witnesses, and the forward proof uses only the parthood assumptions.

[Lean · regions without supplement](../PhilLibTest/MetaphysicalLimits.lean#L291)

<a id="limit-phillibmereologyatomism_conflict"></a>

### Conflict · `Mereology.atomism_conflict`

[Original proof](../PhilLib/Metaphysics/Atomism.lean#L90) · [Diagram](Graph.html#PhilLib.Mereology.atomism_conflict) · [Attribution](Derivations.md#origin-phillibmereologydiscrete)

**Carrier**  `{ p // PhilLib.Mereology.Parthood p }` (restricted)

An atomic part of one object cannot itself have a proper part. The contradiction uses an object in the carrier and the definitions of atom and proper part, independently of the order laws.

On the naturals the conflict survives dropping all order axioms. On an empty carrier the two universal commitments hold together, exposing the role of nonemptiness.

[Lean · atomism carrier](../PhilLibTest/MetaphysicalLimits.lean#L281)

<a id="limit-phillibmereologyrecover_iff"></a>

### Equivalent · `Mereology.recover_iff`

[Original proof](../PhilLib/Metaphysics/FoundationsAndParts.lean#L41) · [Diagram](Graph.html#PhilLib.Mereology.recover_iff) · [Attribution](Derivations.md#origin-phillibmereologyrecover_iff)

**Carrier**  `{ x // PhilLib.Mereology.Parthood x }` (restricted)

Transitivity moves shared parts up the relation. Reflexivity turns a supplement into an object overlapping its whole. Antisymmetry is relevant to identity of wholes, a stronger question than recovery of the relation.

Both directions of the characterization hold for every preorder, even when distinct objects are mutual parts. The reverse uses classical contradiction to obtain a disjoint supplement.

[Lean · overlap preorder](../PhilLibTest/MetaphysicalLimits.lean#L299)

<a id="limit-phillibnominalismcluster_iff"></a>

### Equivalent · `Nominalism.cluster_iff`

[Original proof](../PhilLib/Metaphysics/Nominalism.lean#L83) · [Diagram](Graph.html#PhilLib.Nominalism.cluster_iff) · [Attribution](Derivations.md#origin-phillibnominalismmaximal_iff)

**Carrier**  `{ x // PhilLib.Nominalism.Link x }` (restricted)

Exact representation gives a common predicate outright. In reverse, a predicate covering a maximal cluster may extend beyond it unless its extension is itself pairwise resembling.

Under equality resemblance on two individuals with one universal predicate every cluster has a common predicate. Neither singleton cluster has a matching extension. This refutes the unrestricted converse.

[Lean · unlinked clusters](../PhilLibTest/MetaphysicalLimits.lean#L325)

<a id="limit-phillibnominalismno_nesting"></a>

### Equivalent · `Nominalism.no_nesting`

[Original proof](../PhilLib/Metaphysics/Nominalism.lean#L115) · [Diagram](Graph.html#PhilLib.Nominalism.no_nesting) · [Attribution](Derivations.md#origin-phillibnominalismno_nesting)

**Carrier**  `D`

- Binder 4 · `PhilLib.Nominalism.Agreement m`
- Binder 7 · `PhilLib.Comparison.Implies (m.applies p) (m.applies q)`

Agreement supplies closure of the narrower extension and pairwise resemblance in the wider one. Given the stated inclusion, those two conditions force the opposite inclusion.

Replace global agreement by the two local conditions. Closure applies to any member of the wider extension through its resemblance to every member of the narrower one.

[Lean · nesting local](../PhilLibTest/MetaphysicalLimits.lean#L342)

<a id="limit-phillibnominalismpii_iff"></a>

### Equivalent · `Nominalism.pii_iff`

[Original proof](../PhilLib/Metaphysics/Nominalism.lean#L109) · [Diagram](Graph.html#PhilLib.Nominalism.pii_iff) · [Attribution](Derivations.md#origin-phillibnominalismmaximal_iff)

**Carrier**  `{ x // PhilLib.Nominalism.Agreement x }` (restricted)

Equality of the two predicate families lets both identity tests use the same distinctions. Equality of the induced indiscernibility relations already suffices.

Without a bridge, equality resemblance on two individuals distinguishes them by singleton clusters while a lone universal predicate fails to do so. The transfer proof uses only agreement on indiscernible pairs.

[Lean · indiscernibility transfer](../PhilLibTest/MetaphysicalLimits.lean#L348) · [Lean · unlinked clusters](../PhilLibTest/MetaphysicalLimits.lean#L325)

<a id="limit-phillibpersistenceall_parts_unsliced"></a>

### Implies · `Persistence.all_parts_unsliced`

[Original proof](../PhilLib/Metaphysics/Persistence.lean#L63) · [Diagram](Graph.html#PhilLib.Persistence.all_parts_unsliced) · [Attribution](Derivations.md#origin-phillibpersistenceall_parts_unsliced)

**Carrier**  `{ x // PhilLib.Persistence.Background x }` (restricted)

The contradiction involves one confined part present at two distinct dates. The order axioms, universal realization and inclusion of lifespans are unnecessary for that step.

Retain only two occupied dates. Conversely a one-date history of a single object satisfies the other background laws and whole presence, and the object is its own slice.

[Lean · two dates](../PhilLibTest/MetaphysicalLimits.lean#L380) · [Lean · one date](../PhilLibTest/MetaphysicalLimits.lean#L387)

<a id="limit-phillibpersistencepersistence_conflict"></a>

### Conflict · `Persistence.persistence_conflict`

[Original proof](../PhilLib/Metaphysics/Persistence.lean#L151) · [Diagram](Graph.html#PhilLib.Persistence.persistence_conflict) · [Attribution](Derivations.md#origin-phillibpersistenceall_parts_unsliced)

**Carrier**  `{ x // PhilLib.Persistence.Background x }` (restricted)

Complete slicing requires a slice at an occupied date. A single occurrence of the subject forces the contradiction with no slices. Two-date persistence and realization of every part each imply this weaker condition.

The contradiction holds at any occupied date without order assumptions. Removing both sources of subject occurrence allows an absent subject with both verdicts, even with a partial order and other individuals present at every date.

[Lean · occupied once](../PhilLibTest/MetaphysicalLimits.lean#L358) · [Lean · empty lifetime](../PhilLibTest/MetaphysicalLimits.lean#L366)

<a id="limit-phillibpersistencesliced_fusion"></a>

### Implies · `Persistence.sliced_fusion`

[Original proof](../PhilLib/Metaphysics/Persistence.lean#L71) · [Diagram](Graph.html#PhilLib.Persistence.sliced_fusion) · [Attribution](Derivations.md#origin-phillibpersistencesliced_fusion)

**Carrier**  `{ x // PhilLib.Persistence.Background x }` (restricted)

From a common part the forward direction needs one time at which that part and the subject coexist. Both directions compose part links to move overlaps to a larger object.

Transitivity and a single shared date for each part with its subject suffice. Neither realization of outsiders nor full containment of their lifespans nor two dates enters this weaker proof.

[Lean · weaker fusion](../PhilLibTest/MetaphysicalLimits.lean#L395)

<a id="limit-phillibpersistencesliced_iff"></a>

### Equivalent · `Persistence.sliced_iff`

[Original proof](../PhilLib/Metaphysics/Persistence.lean#L92) · [Diagram](Graph.html#PhilLib.Persistence.sliced_iff) · [Attribution](Derivations.md#origin-phillibpersistencesliced_iff)

**Carrier**  `{ x // PhilLib.Persistence.Background x ∧ PhilLib.Persistence.LocalParts x }` (restricted)

The forward fusion argument never selects an arbitrary local fragment. In reverse a confined fragment at each occupied date lets overlap locate a slice at that same date.

The one-attachment history satisfies the entire persistence background and fusion yet lacks local parts at one occupied date. It refutes the converse on the larger class.

[Lean · weaker fusion](../PhilLibTest/MetaphysicalLimits.lean#L395) · [Lean · slice gap](../PhilLibTest/MetaphysicalLimits.lean#L409)

<a id="limit-phillibpersistenceslicing_strict"></a>

### Strict · `Persistence.slicing_strict`

[Original proof](../PhilLib/Metaphysics/Persistence.lean#L184) · [Diagram](Graph.html#PhilLib.Persistence.slicing_strict) · [Attribution](Derivations.md#origin-phillibpersistencesliced_iff)

**Carrier**  `{ x // PhilLib.Persistence.Background x }` (restricted)

Strictness uses an occupied date missed by the slice family while all overlaps remain represented. This depends on the weak order permitted in the background.

The example explicitly fails local coverage. Restoring local coverage eliminates this counterexample and the indexed equivalence then blocks any such witness. The forward implication needs only co-presence and transitivity.

[Lean · slice gap](../PhilLibTest/MetaphysicalLimits.lean#L409) · [Lean · weaker fusion](../PhilLibTest/MetaphysicalLimits.lean#L395)

<a id="limit-phillibpersonalidentityfissionscopecrossedstrict"></a>

### Strict · `PersonalIdentity.FissionScope.Crossed.strict`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L276) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.Crossed.strict) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopecrossedforward)

**Carrier**  `{ x // PhilLib.PersonalIdentity.Forward PhilLib.PersonalIdentity.FissionScope.Crossed.time x }` (restricted)

Consistency of labels rules out fission and merger along chains by equality alone. The crossed links respect time and force coeval endpoints equal along a walk even though no continuous rivals exist.

Dropping the forward restriction preserves strictness. The crossed witness survives, so the problem persists even when all causal links respect the date order.

[Lean · forward free](../PhilLibTest/MetaphysicalLimits.lean#L421)

<a id="limit-phillibpersonalidentityfissionscopedelayedexact_strict"></a>

### Strict · `PersonalIdentity.FissionScope.Delayed.exact_strict`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L374) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.Delayed.exact_strict) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopedelayedfits_unique)

**Carrier**  `{ x // PhilLib.PersonalIdentity.Forward PhilLib.PersonalIdentity.DelayedSplit.date x }` (restricted)

Exact representation contains the sufficiency clauses outright. A local uniqueness rule can preserve labels along two successive links but reject the pair that equality then identifies.

The strict comparison survives admitting arbitrary links. Its negative witness still uses forward links and the failure concerns an earlier-later pair, independent of the symmetry of equality.

[Lean · forward free](../PhilLibTest/MetaphysicalLimits.lean#L421)

<a id="limit-phillibpersonalidentityfissionscopeskippedincomplete"></a>

### Separates · `PersonalIdentity.FissionScope.Skipped.incomplete`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L404) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.Skipped.incomplete) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopeskippedincomplete)

**Carrier**  `{ x // PhilLib.PersonalIdentity.Forward PhilLib.PersonalIdentity.FissionScope.Skipped.time x }` (restricted)

In three distinct dates, one label can satisfy sufficiency. The two outgoing links force equality of their targets without a directed path from the first target to the second.

This forward witness satisfies both local rivalry bans as well. Removing the forward restriction retains the witness to failure of exact representation.

[Lean · gap rivals](../PhilLibTest/MetaphysicalLimits.lean#L431) · [Lean · forward free](../PhilLibTest/MetaphysicalLimits.lean#L421)

<a id="limit-phillibpersonalidentityfissionscopeskippedstrict"></a>

### Strict · `PersonalIdentity.FissionScope.Skipped.strict`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L423) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.Skipped.strict) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopeskippedincomplete)

**Carrier**  `{ x // PhilLib.PersonalIdentity.Forward PhilLib.PersonalIdentity.FissionScope.Skipped.time x }` (restricted)

An exact account of continuity preserves each direct link. For the converse a fork can skip a date, leaving a forced identification without a forward continuity path.

The same strict comparison holds on arbitrary relations on the three stages. The full strict date order remains a positive instance.

[Lean · forward free](../PhilLibTest/MetaphysicalLimits.lean#L421) · [Lean · gap rivals](../PhilLibTest/MetaphysicalLimits.lean#L431)

<a id="limit-phillibpersonalidentityfissionscopetwodatesindependent"></a>

### Independent · `PersonalIdentity.FissionScope.TwoDates.independent`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L223) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.TwoDates.independent) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopefits_local)

**Carrier**  `{ x // PhilLib.PersonalIdentity.FissionScope.Adjacent PhilLib.PersonalIdentity.FissionScope.TwoDates.time x }` (restricted)

Two predecessors and two successors at consecutive dates suffice for the matching, fork, merger and complete diagram. Adjacency limits which arrows are allowed but requires no arrows to exist.

All four witnesses transfer to the unrestricted class with these dates. They establish independence of the two bans without deciding adequacy for global identity.

[Lean · two dates free](../PhilLibTest/MetaphysicalLimits.lean#L448)

<a id="limit-phillibpersonalidentityfissionscopeadjacent_exact"></a>

### Equivalent · `PersonalIdentity.FissionScope.adjacent_exact`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L183) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.adjacent_exact) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopeadjacent_forward)

**Carrier**  `{ x // PhilLib.PersonalIdentity.FissionScope.Adjacent date x }` (restricted)

Adjacency synchronizes rival targets and sources, making the local bans imply a partial injection. Reducing equality walks then only needs forward links to order surviving chains. Exactness implies both bans even without adjacency.

Forward partial injections suffice for exact representation. On the small crossed diagram, forward links pass both local bans yet force distinct simultaneous stages equal.

[Lean · injective links](../PhilLibTest/MetaphysicalLimits.lean#L481) · [Lean · local forward only](../PhilLibTest/MetaphysicalLimits.lean#L437)

<a id="limit-phillibpersonalidentityfissionscopeadjacent_fits"></a>

### Equivalent · `PersonalIdentity.FissionScope.adjacent_fits`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L207) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.adjacent_fits) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopeadjacent_forward)

**Carrier**  `{ x // PhilLib.PersonalIdentity.FissionScope.Adjacent date x }` (restricted)

Sufficient labels entail the rivalry bans. Under adjacency these give exact representation, potentially using new labels. In reverse any exact labeling of chains already respects the direct links.

On three distinct dates a forward fork admits sufficient labels while exact representation fails. Requiring a forward partial injection restores exactness without imposing consecutive dates.

[Lean · gap rivals](../PhilLibTest/MetaphysicalLimits.lean#L431) · [Lean · injective links](../PhilLibTest/MetaphysicalLimits.lean#L481)

<a id="limit-phillibpersonalidentityfissionscopeadjacent_local"></a>

### Equivalent · `PersonalIdentity.FissionScope.adjacent_local`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L131) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.adjacent_local) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopeadjacent_forward)

**Carrier**  `{ x // PhilLib.PersonalIdentity.FissionScope.Adjacent date x }` (restricted)

To infer uniqueness from the two bans, potential rivals must be coeval and on the correct side of a shared endpoint. The reverse uses only injectivity and functionality.

Forwardness and equality of dates for targets sharing a source and sources sharing a target suffice. The small crossed diagram has forward links and local nonbranching yet fails functionality.

[Lean · rival dates](../PhilLibTest/MetaphysicalLimits.lean#L467) · [Lean · local forward only](../PhilLibTest/MetaphysicalLimits.lean#L437)

<a id="limit-phillibpersonalidentityfusionno_split_insufficient"></a>

### Separates · `PersonalIdentity.Fusion.no_split_insufficient`

[Original proof](../PhilLib/Metaphysics/PersonalIdentity.lean#L211) · [Diagram](Graph.html#PhilLib.PersonalIdentity.Fusion.no_split_insufficient) · [Attribution](Derivations.md#origin-phillibpersonalidentityfusionno_split_insufficient)

**Carrier**  `{ r // PhilLib.PersonalIdentity.Forward PhilLib.PersonalIdentity.Fusion.time r }` (restricted)

Both earlier stages lead to the same successor. There is no fork, yet preserving the two links identifies different simultaneous predecessors.

The same obstruction works on the full relation space. The example keeps forwardness and a genuine pair of coeval predecessors, so no reversed causal link explains the obstruction.

[Lean · fusion unrestricted](../PhilLibTest/MetaphysicalLimits.lean#L453)

<a id="limit-phillibpersonalidentityuniqueness_iff_no_fission"></a>

### Equivalent · `PersonalIdentity.uniqueness_iff_no_fission`

[Original proof](../PhilLib/Metaphysics/PersonalIdentity.lean#L112) · [Diagram](Graph.html#PhilLib.PersonalIdentity.uniqueness_iff_no_fission) · [Attribution](Derivations.md#origin-phillibpersonalidentityexcludes_fission)

**Carrier**  `{ r // PhilLib.PersonalIdentity.Forward date r }` (restricted)

Agreement with the uniqueness test rules out a split without any timing condition. The converse uses forwardness because the definition of fission counts only strictly later rivals.

A universal relation on two simultaneous stages has no later split. Uniqueness at the target date nevertheless rejects its links, refuting the unrestricted converse.

[Lean · simultaneous fork](../PhilLibTest/MetaphysicalLimits.lean#L459)

<a id="limit-phillibqualitiesbundle_iff"></a>

### Equivalent · `Qualities.bundle_iff`

[Original proof](../PhilLib/Metaphysics/Qualities.lean#L121) · [Diagram](Graph.html#PhilLib.Qualities.bundle_iff) · [Attribution](Derivations.md#origin-phillibqualitiesparticular_implies)

**Carrier**  `{ x // PhilLib.Qualities.UniqueQuality x }` (restricted)

Identity by qualitative classes implies numerical bundle identity unconditionally. Recovering numerical possession from a class test uses uniqueness of each representative.

The two replicas have nonempty distinct numerical bundles but share a single exact kind. This preserves bundle identity and defeats qualitative individuation without unique representatives.

[Lean · resembling replicas](../PhilLibTest/MetaphysicalLimits.lean#L525)

<a id="limit-phillibqualitiesparticular_implies"></a>

### Implies · `Qualities.particular_implies`

[Original proof](../PhilLib/Metaphysics/Qualities.lean#L102) · [Diagram](Graph.html#PhilLib.Qualities.particular_implies) · [Attribution](Derivations.md#origin-phillibqualitiesparticular_implies)

**Carrier**  `{ x // PhilLib.Qualities.NoBare x }` (restricted)

Given exclusive ownership of each quality, equal nonempty bundles identify their bearers by any one member. The argument has no such member for an empty bundle.

Within particularized models the exact remaining requirement is at most one bare individual. This permits an empty bundle as long as it has no duplicate.

[Lean · bare limit](../PhilLibTest/MetaphysicalLimits.lean#L514)

<a id="limit-phillibqualitiespii_strict"></a>

### Strict · `Qualities.pii_strict`

[Original proof](../PhilLib/Metaphysics/Qualities.lean#L171) · [Diagram](Graph.html#PhilLib.Qualities.pii_strict) · [Attribution](Derivations.md#origin-phillibqualitiesreplica_failure)

**Carrier**  `{ x // PhilLib.Qualities.NoBare x }` (restricted)

The class description forgets representative identities. Numerical agreement therefore guarantees class agreement whether or not every bearer has some quality.

The strict comparison holds without excluding bare bearers. The replicated tropes still witness failure of the converse even when every bearer is endowed.

[Lean · pii free](../PhilLibTest/MetaphysicalLimits.lean#L532) · [Lean · resembling replicas](../PhilLibTest/MetaphysicalLimits.lean#L525)

<a id="limit-phillibqualitiesshared_iff"></a>

### Equivalent · `Qualities.shared_iff`

[Original proof](../PhilLib/Metaphysics/Qualities.lean#L92) · [Diagram](Graph.html#PhilLib.Qualities.shared_iff) · [Attribution](Derivations.md#origin-phillibqualitiesshared_implies)

**Carrier**  `{ x // PhilLib.Qualities.UniqueQuality x }` (restricted)

Sharing an individual quality supplies a common exact kind by reflexivity. The reverse identifies two representatives by the uniqueness requirement.

Replicas realize a common kind with no shared individual quality. Exclusive ownership and a nonempty bundle per bearer both survive removal of uniqueness.

[Lean · resembling replicas](../PhilLibTest/MetaphysicalLimits.lean#L525)

<a id="limit-phillibqualitiessharing_conflict"></a>

### Conflict · `Qualities.sharing_conflict`

[Original proof](../PhilLib/Metaphysics/Qualities.lean#L180) · [Diagram](Graph.html#PhilLib.Qualities.sharing_conflict) · [Attribution](Derivations.md#origin-phillibqualitiesshared_implies)

**Carrier**  `{ x // PhilLib.Qualities.NoBare x }` (restricted)

Exclusive ownership contradicts the witnessed sharing of one quality by distinct bearers. A quality on every other bearer is irrelevant to this direct contradiction.

Remove the prohibition on bare bearers. Both individual realizations and the incompatibility survive. Substituting qualitative resemblance for numerical sharing instead permits the replica model.

[Lean · numerical sharing](../PhilLibTest/MetaphysicalLimits.lean#L503) · [Lean · resembling replicas](../PhilLibTest/MetaphysicalLimits.lean#L525)

<a id="limit-phillibqualitiessharing_trilemma"></a>

### Trilemma · `Qualities.sharing_trilemma`

[Original proof](../PhilLib/Metaphysics/Qualities.lean#L189) · [Diagram](Graph.html#PhilLib.Qualities.sharing_trilemma) · [Attribution](Derivations.md#origin-phillibqualitiesreplica_failure)

**Carrier**  `{ x // PhilLib.Qualities.NoBare x }` (restricted)

A common kind becomes numerical sharing under unique representation. That numerical sharing contradicts particularity. The nonempty bundle restriction is unnecessary in the contradiction and holds in each pairwise witness.

Allow bare bearers and retain all three pairwise witnesses and the joint impossibility. With uniqueness removed, different owners of resembling tropes realize qualitative commonality.

[Lean · numerical sharing](../PhilLibTest/MetaphysicalLimits.lean#L503) · [Lean · resembling replicas](../PhilLibTest/MetaphysicalLimits.lean#L525)

<a id="limit-phillibsubstanceclassification_iff"></a>

### Equivalent · `Substance.classification_iff`

[Original proof](../PhilLib/Metaphysics/Substance.lean#L71) · [Diagram](Graph.html#PhilLib.Substance.classification_iff) · [Attribution](Derivations.md#origin-phillibsubstanceall_iff)

**Carrier**  `{ x // PhilLib.Substance.AllSortals x }` (restricted)

Some successful criterion at each self-pair already supplies classification through the soundness field. In reverse, a classification must also come with a criterion that succeeds across the relevant career.

A single classified stage with stable membership and no successful criterion refutes the unrestricted converse. The record type permits this because successful tests are required to be sound but need not be complete.

[Lean · missing reidentification](../PhilLibTest/MetaphysicalLimits.lean#L540)

<a id="limit-phillibsubstancequalities_independent"></a>

### Independent · `Substance.qualities_independent`

[Original proof](../PhilLib/Metaphysics/Substance.lean#L167) · [Diagram](Graph.html#PhilLib.Substance.qualities_independent) · [Attribution](Derivations.md#origin-phillibsubstanceprofile_iff)

**Carrier**  `{ x // PhilLib.Substance.AllSortals x ∧ PhilLib.Qualities.NoBare (PhilLib.Substance.bundles x) }` (restricted)

The four profile assignments vary the ability to separate bearers and the ability to stay constant through a career. Neither the universal sortal rule nor the nonempty inventory condition ties these abilities together.

Dropping both restrictions preserves all four combinations. The supplied career witnesses already satisfy both restrictions, so an absent quality or failed sortal never drives the result.

[Lean · careers free](../PhilLibTest/MetaphysicalLimits.lean#L555)

<a id="limit-phillibsubstancesortal_strict"></a>

### Strict · `Substance.sortal_strict`

[Original proof](../PhilLib/Metaphysics/Substance.lean#L118) · [Diagram](Graph.html#PhilLib.Substance.sortal_strict) · [Attribution](Derivations.md#origin-phillibsubstancecareers_some)

**Carrier**  `{ x // PhilLib.Substance.Classified x }` (restricted)

The universal requirement quantifies over applicable kinds and therefore needs classification to imply success of some criterion. A phase kind supplies the failure of the converse even in classified careers.

On the same stage and kind types, admitting unclassified records permits every kind to be absent. The universal rule holds vacuously while the existential criterion fails.

[Lean · classification gap](../PhilLibTest/MetaphysicalLimits.lean#L547)

<a id="limit-phillibtemporalontologyboth_iff"></a>

### Equivalent · `TemporalOntology.both_iff`

[Original proof](../PhilLib/Metaphysics/TemporalOntology.lean#L71) · [Diagram](Graph.html#PhilLib.TemporalOntology.both_iff) · [Attribution](Derivations.md#origin-phillibtemporalontologyscope_iff)

**Carrier**  `PhilLib.Inventory.Model T D`

- Binder 4 · `∀ (t u : T), t = u ∨ r t u ∨ r u t`

A comprehensive range permits both scope exchanges on any chronology. In reverse each ordered pair must be visible to one tense or be a single date unless the range already covers invisible occurrences.

Uniform recovery of eternalism over all one-individual inventories characterizes connectedness exactly. Locate the individual only at a chosen date and count it precisely at dates comparable with that date.

[Lean · chronology exact](../PhilLibTest/MetaphysicalLimits.lean#L603)

<a id="limit-phillibtemporalontologyconstant_iff"></a>

### Equivalent · `TemporalOntology.constant_iff`

[Original proof](../PhilLib/Metaphysics/TemporalOntology.lean#L103) · [Diagram](Graph.html#PhilLib.TemporalOntology.constant_iff) · [Attribution](Derivations.md#origin-phillibtemporalontologygrowth)

**Carrier**  `{ x // PhilLib.TemporalOntology.Presentism x }` (restricted)

Locality converts the comprehensive range into a constant occurrence pattern. Without variation the built-in inventory bounds already give both policies.

A total inventory on two changing occurrences is eternalist yet variable. The unrestricted characterization is the conjunction of both policies exactly when occurrence variation is absent.

[Lean · range variation](../PhilLibTest/MetaphysicalLimits.lean#L586) · [Lean · inventory variants](../PhilLibTest/MetaphysicalLimits.lean#L234)

<a id="limit-phillibtemporalontologygrowing_eternal"></a>

### Conflict · `TemporalOntology.growing_eternal`

[Original proof](../PhilLib/Metaphysics/TemporalOntology.lean#L125) · [Diagram](Graph.html#PhilLib.TemporalOntology.growing_eternal) · [Attribution](Derivations.md#origin-phillibtemporalontologypresent_growing)

**Carrier**  `{ x // PhilLib.TemporalOntology.Turnover x }` (restricted)

A future-only individual witnesses failure of eternalism at the earlier date, where the growing range can draw on neither that occupant nor an earlier occurrence of it. Full turnover is stronger than required.

On any growing assignment, eternalism holds exactly when each possible occupant occurs now or at some predecessor of every evaluation date. A constant inhabited assignment supports both policies after removing turnover.

[Lean · future entries](../PhilLibTest/MetaphysicalLimits.lean#L580) · [Lean · temporal meeting](../PhilLibTest/MetaphysicalLimits.lean#L564)

<a id="limit-phillibtemporalontologygrowth"></a>

### Implies · `TemporalOntology.growth`

[Original proof](../PhilLib/Metaphysics/TemporalOntology.lean#L87) · [Diagram](Graph.html#PhilLib.TemporalOntology.growth) · [Attribution](Derivations.md#origin-phillibtemporalontologygrowth)

**Carrier**  `PhilLib.Inventory.Model T D`

- Binder 4 · `PhilLib.Frame.Transitive r`

A counted item inherited from an earlier date stays counted if the composed edge exists or if the end date is its own original date. Transitivity enforces the first alternative uniformly.

For one-individual inventories, uniform preservation of the expanding range is equivalent to closing two-step paths except returns to the initial date. The proof tests the history locating its sole occupant at the source.

[Lean · growth exact](../PhilLibTest/MetaphysicalLimits.lean#L621)

<a id="limit-phillibtemporalontologypredecessor_iff"></a>

### Equivalent · `TemporalOntology.predecessor_iff`

[Original proof](../PhilLib/Metaphysics/StageGrowth.lean#L37) · [Diagram](Graph.html#PhilLib.TemporalOntology.predecessor_iff) · [Attribution](Derivations.md#origin-phillibtemporalontologyproper_of_fresh)

**Carrier**  `PhilLib.Inventory.Model T D`

- Binder 4 · `∀ (t : T), (∀ (u : T), ¬r u t) ∨ ∃ v, r v t ∧ ∀ (u : T), r u t → u = v ∨ r u v`

Freshness implies pairwise proper growth with persistence on any chronology. The converse must turn a separate witness for each earlier date into one outside every earlier range.

A greatest earlier range by inclusion suffices even when its date is not a greatest predecessor. At the natural-number limit all earlier inclusions are strict while the union already exhausts the final range.

[Lean · range predecessor](../PhilLibTest/MetaphysicalLimits.lean#L647) · [Lean · growth limit](../PhilLibTest/MetaphysicalLimits.lean#L639)

<a id="limit-phillibtemporalontologypresent_eternal"></a>

### Conflict · `TemporalOntology.present_eternal`

[Original proof](../PhilLib/Metaphysics/TemporalOntology.lean#L136) · [Diagram](Graph.html#PhilLib.TemporalOntology.present_eternal) · [Attribution](Derivations.md#origin-phillibtemporalontologypresent_growing)

**Carrier**  `{ x // PhilLib.TemporalOntology.Turnover x }` (restricted)

Locality and comprehensive admission conflict as soon as an occurrence varies across indices. The particular assignment with two dates and one exclusive occupant per date supplies more variation than needed.

The exact joint condition is absence of variation. A constant inhabited inventory realizes both views along the same ordered pair of dates.

[Lean · range variation](../PhilLibTest/MetaphysicalLimits.lean#L586) · [Lean · temporal meeting](../PhilLibTest/MetaphysicalLimits.lean#L564)

<a id="limit-phillibtemporalontologypresent_growing"></a>

### Conflict · `TemporalOntology.present_growing`

[Original proof](../PhilLib/Metaphysics/TemporalOntology.lean#L115) · [Diagram](Graph.html#PhilLib.TemporalOntology.present_growing) · [Attribution](Derivations.md#origin-phillibtemporalontologypresent_growing)

**Carrier**  `{ x // PhilLib.TemporalOntology.Turnover x }` (restricted)

One former occupant missing now suffices for the conflict. Growth still counts it and presentism requires it to be local. An arriving occupant plays no role.

Within growing inventories presentism is equivalent to persistence of all occurrences along time edges. A constant populated inventory restores compatibility after dropping turnover.

[Lean · past losses](../PhilLibTest/MetaphysicalLimits.lean#L572) · [Lean · temporal meeting](../PhilLibTest/MetaphysicalLimits.lean#L564)

<a id="limit-phillibtemporalontologypresent_past"></a>

### Equivalent · `TemporalOntology.present_past`

[Original proof](../PhilLib/Metaphysics/TemporalOntology.lean#L60) · [Diagram](Graph.html#PhilLib.TemporalOntology.present_past) · [Attribution](Derivations.md#origin-phillibtemporalontologyscope_iff)

**Carrier**  `{ x // PhilLib.TemporalOntology.Presentism x }` (restricted)

Scope exchange supplies a counted witness. Presentism turns that counted witness into a local occurrence. The reverse direction only needs inclusion of local occurrences among counted objects.

Accumulation on the two-date turnover profile licenses the past scope exchange while losing the earlier occupant from the later location. This refutes the inference to persistence without locality.

[Lean · past without locality](../PhilLibTest/MetaphysicalLimits.lean#L596)

<a id="limit-phillibtheseusreassembly_trilemma"></a>

### Trilemma · `Theseus.reassembly_trilemma`

[Original proof](../PhilLib/Metaphysics/Theseus.lean#L201) · [Diagram](Graph.html#PhilLib.Theseus.reassembly_trilemma) · [Attribution](Derivations.md#origin-phillibtheseusreassembly_trilemma)

**Carrier**  `PhilLib.Theseus.Stage n true → Nat`

- Binder 2 · `0 < n`

A positive number of slots ensures that the two final hulls are later than the original. The timber obligation relates stages across a strict increase in date.

Keep reassembly but take zero slots. All dates coincide, so the service labeling now satisfies all three claims.

[Lean · cc no planks](../PhilLibTest/CaseLimits.lean#L42)

<a id="limit-phillibworldsactual_iff"></a>

### Equivalent · `Worlds.actual_iff`

[Original proof](../PhilLib/Metaphysics/Worlds.lean#L107) · [Diagram](Graph.html#PhilLib.Worlds.actual_iff) · [Attribution](Derivations.md#origin-phillibworldsactual_iff)

**Carrier**  `D`

- Binder 4 · `PhilLib.Worlds.Concrete a`
- Binder 7 · `a.member w s`

To identify a speaker’s worldmates with the inhabitants of one designated world, the proof obtains uniqueness of that speaker’s world from the stronger concrete atlas conditions.

Exactly two local requirements suffice and are necessary. The speaker belongs to the designated world, and every world containing the speaker has its inhabitants included there. No conditions on ties are needed for this characterization.

[Lean · actual speaker](../PhilLibTest/MetaphysicalLimits.lean#L663)

<a id="limit-phillibworldsmaximal_iff"></a>

### Equivalent · `Worlds.maximal_iff`

[Original proof](../PhilLib/Metaphysics/Worlds.lean#L57) · [Diagram](Graph.html#PhilLib.Worlds.maximal_iff) · [Attribution](Derivations.md#origin-phillibworldsworldbound)

**Carrier**  `{ x // PhilLib.Worlds.Connected x }` (restricted)

Isolation implies maximality by finding a world for each tied individual through coverage. The converse uses connectedness with maximality to force unique world membership by extensionality.

With the equality tie, let one world contain only the first inhabitant and another contain both. Membership is maximal under the tie, yet the shared inhabitant is tied to itself across worlds and violates isolation.

[Lean · overlapping worlds](../PhilLibTest/MetaphysicalLimits.lean#L673)

<a id="area-mind"></a>

## Mind

<a id="limit-phillibexclusionpermission_strict"></a>

### Strict · `Exclusion.permission_strict`

[Original proof](../PhilLib/Mind/CoCauses.lean#L56) · [Diagram](Graph.html#PhilLib.Exclusion.permission_strict) · [Attribution](Derivations.md#origin-phillibexclusionexception_iff)

**Carrier**  `PhilLib.Exclusion.Episode K`

- Binder 5 · `x ≠ y`
- Binder 6 · `permit x y`
- Binder 7 · `permit y x`

Exclusive sufficiency vacuously satisfies every exception policy. Strictness needs a co-sufficient distinct pair. The rule quantifies over ordered pairs, so permission is required in both orders.

Recover a mutually permitted pair from failure of exclusivity. Its existence exactly characterizes strictness independently of which individuals were designated.

[Lean · exceptions](../PhilLibTest/PracticalLimits.lean#L352)

<a id="limit-phillibfolktheorysingle_iff"></a>

### Equivalent · `FolkTheory.single_iff`

[Original proof](../PhilLib/Mind/JointReference.lean#L63) · [Diagram](Graph.html#PhilLib.FolkTheory.single_iff) · [Attribution](Derivations.md#origin-phillibfolktheoryjoint_iff)

**Carrier**  `PhilLib.FolkTheory.Theory N D`

- Binder 3 · `Subsingleton N`

Joint uniqueness fixes each named component. The converse requires that agreement at the chosen component determine the entire realizing tuple. A singleton vocabulary ensures this for arbitrary theories.

Require injectivity of evaluation at that name only among realizers. The partialTuple model in the library fixes one component while leaving another free when this condition fails.

[Lean · anchored tuple](../PhilLibTest/PracticalLimits.lean#L371)

<a id="limit-phillibfolktheoryuniqueness"></a>

### Equivalent · `FolkTheory.uniqueness`

[Original proof](../PhilLib/Mind/Elimination.lean#L51) · [Diagram](Graph.html#PhilLib.FolkTheory.uniqueness) · [Attribution](Derivations.md#origin-phillibfolktheoryrefers_iff)

**Carrier**  `PhilLib.FolkTheory.Theory N D`

- Binder 3 · `Nonempty N`

Universal component reference gives pointwise agreement. Extracting a realization needs at least one name to instantiate the universal claim. Tuple uniqueness with existence implies component reference without that choice.

On the empty vocabulary let the theory reject even the empty assignment. All names refer vacuously but realization fails.

[Lean · empty names](../PhilLibTest/PracticalLimits.lean#L366)

<a id="limit-phillibmachinemany"></a>

### Implies · `Machine.many`

[Original proof](../PhilLib/Mind/Roles.lean#L72) · [Diagram](Graph.html#PhilLib.Machine.many) · [Attribution](Derivations.md#origin-phillibmachinetype_iff)

**Carrier**  `S → M`

- Binder 7 · `PhilLib.Machine.Multiple a.role`

A repeated role forces a repeated mental value whenever roles determine mentality. No transition or output condition is used in that transfer.

For mental values in the role type itself the converse follows by testing the role map. A smaller chosen codomain could force repetition on its own.

[Lean · role exact](../PhilLibTest/PracticalLimits.lean#L380)

<a id="limit-phillibmaryknowledge_trilemma"></a>

### Trilemma · `Mary.knowledge_trilemma`

[Original proof](../PhilLib/Mind/Mary.lean#L163) · [Diagram](Graph.html#PhilLib.Mary.knowledge_trilemma) · [Attribution](Derivations.md#origin-phillibmaryknowledge_trilemma)

**Carrier**  `{ x // PhilLib.Mary.Release x }` (restricted)

Release fixes first color experience, skill changes and retention for the pairwise witnesses. The negative argument only uses the common fact inventory, prior completeness, physicalism and gain of a fact already obtaining.

Drop the release condition altogether and derive the contradiction for an arbitrary episode.

[Lean · cc inventory](../PhilLibTest/CaseLimits.lean#L14)

<a id="limit-phillibmaryprior_strict"></a>

### Strict · `Mary.prior_strict`

[Original proof](../PhilLib/Mind/Mary.lean#L151) · [Diagram](Graph.html#PhilLib.Mary.prior_strict) · [Attribution](Derivations.md#origin-phillibmaryknowledge_trilemma)

**Carrier**  `{ x // PhilLib.Mary.Release x ∧ PhilLib.Mary.Complete x }` (restricted)

A gain of a newly obtaining fact can separate factual gain from learning a prior fact. The space of admissible episodes must leave room for that distinction.

Require every fact known afterward to have obtained before release. The two tests then coincide.

[Lean · cc prior](../PhilLibTest/CaseLimits.lean#L20)

<a id="limit-phillibmindbodydisjunctive_iff"></a>

### Equivalent · `MindBody.disjunctive_iff`

[Original proof](../PhilLib/Mind/RealizationLaws.lean#L44) · [Diagram](Graph.html#PhilLib.MindBody.disjunctive_iff) · [Attribution](Derivations.md#origin-phillibmindbodylaws_realize)

**Carrier**  `{ x // PhilLib.MindBody.Disjunctive x }` (restricted)

A local biconditional supplies a sufficient realizer at the instance. The converse pools realizers into one coextensive physical kind. Availability of that union is an inventory assumption.

Two separate physical kinds suffice locally for one mental type but fail to provide a single law on a common class. The counterexample keeps token realization.

[Lean · split kinds](../PhilLibTest/PracticalLimits.lean#L386)

<a id="limit-phillibmindbodyrefine_laws"></a>

### Implies · `MindBody.refine_laws`

[Original proof](../PhilLib/Mind/RealizationLaws.lean#L71) · [Diagram](Graph.html#PhilLib.MindBody.refine_laws) · [Attribution](Derivations.md#origin-phillibmindbodysingle_iff)

**Carrier**  `PhilLib.MindBody.Inventory D K`

- Binder 7 · `PhilLib.Determines fine coarse`

A fine class contained in the coarse class permits reuse of its law. Only agreement within the finer class is transferred. The direction of determination matters.

In splitKinds each singleton class has a law. Merging the two classes destroys coverage by a single physical kind. The constant classifier cannot determine identity.

[Lean · split kinds](../PhilLibTest/PracticalLimits.lean#L386)

<a id="area-philosophyofmathematics"></a>

## PhilosophyOfMathematics

<a id="limit-phillibabstractioncriterion_conflict"></a>

### Conflict · `Abstraction.criterion_conflict`

[Original proof](../PhilLib/PhilosophyOfMathematics/Principles.lean#L76) · [Diagram](Graph.html#PhilLib.Abstraction.criterion_conflict) · [Attribution](Derivations.md#origin-phillibabstractioncriterion_conflict)

**Carrier**  `PhilLib.Abstraction.Concept D → PhilLib.Abstraction.Concept D → Prop`

- Binder 4 · `a ≠ b`

The commitments give biconditionals for a single identity relation on concepts. Coextension and equinumerosity each realize their own criterion. Two individuals supply distinct singleton extensions of equal size.

Conflict is equivalent to having at least two individuals. Otherwise a bijection carries any instance to that same individual and coextension realizes both criteria. Encoding extensions as individuals is a separate issue.

[Lean · abstraction size](../PhilLibTest/LogicLimits.lean#L14)

<a id="limit-phillibabstractionstrict_criteria"></a>

### Strict · `Abstraction.strict_criteria`

[Original proof](../PhilLib/PhilosophyOfMathematics/Principles.lean#L66) · [Diagram](Graph.html#PhilLib.Abstraction.strict_criteria) · [Attribution](Derivations.md#origin-phillibabstractionextensional_model)

**Carrier**  `PhilLib.Abstraction.Concept D × PhilLib.Abstraction.Concept D`

- Binder 4 · `a ≠ b`

Forward refinement holds on every domain. Two empty concepts supply positive satisfiability even on an empty domain. Only failure of the converse requires two individuals.

Extract a distinct pair from the failed converse. With at most one individual every bijection of instances preserves underlying individuals. This makes the size condition exact.

[Lean · abstraction strict](../PhilLibTest/LogicLimits.lean#L31)

<a id="limit-phillibformalgamemodel_consistent"></a>

### Implies · `FormalGame.model_consistent`

[Original proof](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L40) · [Diagram](Graph.html#PhilLib.FormalGame.model_consistent) · [Attribution](Derivations.md#origin-phillibformalgameexplosion_iff)

**Carrier**  `PhilLib.Semantics.Theory S`

- Binder 6 · `PhilLib.Semantics.Sound sat d`
- Binder 7 · `∀ (m : M), ¬sat m bot`

Soundness is used only for derivations of the designated absurdity. Uniform falsity then excludes a model of any theory deriving it. Consistency here concerns one token and assumes no explosion rule.

Given uniform falsity, the implication is equivalent to soundness restricted to absurdity. Two unrestricted games defeat it independently. The always-derivable token can be true everywhere with a sound game or false everywhere with an unsound one.

[Lean · game local](../PhilLibTest/LogicLimits.lean#L496) · [Lean · game true bot](../PhilLibTest/LogicLimits.lean#L516) · [Lean · game unsound](../PhilLibTest/LogicLimits.lean#L522)

<a id="limit-phillibformalgamerefutation_iff"></a>

### Equivalent · `FormalGame.refutation_iff`

[Original proof](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L47) · [Diagram](Graph.html#PhilLib.FormalGame.refutation_iff) · [Attribution](Derivations.md#origin-phillibformalgameexplosion_iff)

**Carrier**  `PhilLib.Semantics.Calculus S`

- Binder 5 · `∀ (m : M), ¬sat m bot`

Given model existence for consistent theories, the existence of an unrefuted model contradicts consequence of absurdity only if absurdity is false there. In the converse direction absence of models suffices to entail every expression.

Uniform falsity is exact over all calculi. A game deriving every expression precisely on unsatisfiable inputs passes the model-existence test. If a model satisfies absurdity, the singleton theory containing it defeats completeness of that game.

[Lean · game refutation](../PhilLibTest/LogicLimits.lean#L504)

<a id="limit-phillibmathaccessexplanatory_trilemma"></a>

### Trilemma · `MathAccess.explanatory_trilemma`

[Original proof](../PhilLib/PhilosophyOfMathematics/Practice.lean#L59) · [Diagram](Graph.html#PhilLib.MathAccess.explanatory_trilemma) · [Attribution](Derivations.md#origin-phillibmathaccessreliable_iff)

**Carrier**  `{ x // PhilLib.MathAccess.Record x }` (restricted)

A reliable record with at least one unexcepted acceptance ensures the examples concern genuine successes. The contradiction uses only justified platonism, the demand and the barrier. Each pair has a realization on the stronger background.

Forget the record proofs in the three witnesses and rederive the contradiction directly. The trilemma survives on all practices, including ones with no successful acceptances. Retain the record when interpreting the result as a challenge about actual reliability.

[Lean · explanatory scope](../PhilLibTest/LogicLimits.lean#L533)

<a id="limit-phillibmathaccessundercut"></a>

### Implies · `MathAccess.undercut`

[Original proof](../PhilLib/PhilosophyOfMathematics/Practice.lean#L47) · [Diagram](Graph.html#PhilLib.MathAccess.undercut) · [Attribution](Derivations.md#origin-phillibmathaccessreliable_iff)

**Carrier**  `{ x // PhilLib.MathAccess.Record x }` (restricted)

Justification would trigger the explanatory demand and platonism would block its conclusion. The nonempty successful record keeps this objection substantive but enters neither of these two steps.

The final implication in the unrestricted trilemma works for an arbitrary practice of the given types, without reliability evidence. A direct polymorphic test removes the record even when there are no statements to accept.

[Lean · undercut free](../PhilLibTest/LogicLimits.lean#L539)

<a id="area-politics"></a>

## Politics

<a id="limit-phillibfairnesseligible_iff"></a>

### Equivalent · `Fairness.eligible_iff`

[Original proof](../PhilLib/Politics/Distribution.lean#L30) · [Diagram](Graph.html#PhilLib.Fairness.eligible_iff) · [Attribution](Derivations.md#origin-phillibfairnesseligible_iff)

**Carrier**  `PhilLib.Fairness.Scheme`

- Binder 2 · `PhilLib.Fairness.Eligible x`

An eligible proposal beats each ineligible rival by priority of liberty or opportunity. Only against another eligible scheme does the minimum decide. A proposal lacking a prerequisite cannot invoke that priority generally.

Compare a liberty-denying proposal with itself. The rival is ineligible but Beats is false. The minimum comparison cannot rescue the proposed equivalence.

[Lean · ineligible](../PhilLibTest/PracticalLimits.lean#L300)

<a id="limit-phillibfairnessfeasible_iff"></a>

### Equivalent · `Fairness.feasible_iff`

[Original proof](../PhilLib/Politics/Distribution.lean#L53) · [Diagram](Graph.html#PhilLib.Fairness.feasible_iff) · [Attribution](Derivations.md#origin-phillibfairnesseligible_iff)

**Carrier**  `PhilLib.Fairness.Scheme`

- Binder 2 · `∃ y, menu y ∧ PhilLib.Fairness.Eligible y`

An eligible menu item eliminates any ineligible candidate from the unbeaten set. Once the chosen candidate is itself eligible it provides all the feasibility needed for the reverse.

On a singleton ineligible menu the unique choice survives despite failing eligibility. The converse proof obtains its menu witness from the candidate and therefore needs no external feasibility assumption.

[Lean · ineligible](../PhilLibTest/PracticalLimits.lean#L300) · [Lean · choice reverse](../PhilLibTest/PracticalLimits.lean#L307)

<a id="area-religion"></a>

## Religion

<a id="limit-phillibcosmologicalexistence"></a>

### Implies · `Cosmological.existence`

[Original proof](../PhilLib/Religion/Cosmological.lean#L61) · [Diagram](Graph.html#PhilLib.Cosmological.existence) · [Attribution](Derivations.md#origin-phillibcosmologicalpsr_iff)

**Carrier**  `PhilLib.Cosmological.Account D`

- Binder 2 · `Nonempty D`

The inhabited type supplies a starting existent. Well-founded induction yields a root. PSR excludes contingency there. Neither an earlier date nor uniqueness follows.

In the empty domain PSR and well-foundedness hold vacuously while there is no root. Given a root instead, psr_iff already settles its noncontingency without induction.

[Lean · empty explanation](../PhilLibTest/PracticalLimits.lean#L200)

<a id="limit-phillibevilneutral_iff"></a>

### Equivalent · `Evil.neutral_iff`

[Original proof](../PhilLib/Religion/Indifference.lean#L56) · [Diagram](Graph.html#PhilLib.Evil.neutral_iff) · [Attribution](Derivations.md#origin-phillibevilpooled_iff)

**Carrier**  `{ x // PhilLib.Evil.Neutral x }` (restricted)

Pooling adds the residual block’s cross-product difference to the specific comparison. A zero difference preserves both signs. The block model retains positive mass.

The contest family has both kinds of disagreement and an agreement with a nonneutral residual. Neutrality gives uniform cancellation but an individual comparison can survive reinforcement.

[Lean · residual variation](../PhilLibTest/PracticalLimits.lean#L177)

<a id="limit-phillibontologicalforward_equivalent"></a>

### Equivalent · `Ontological.forward_equivalent`

[Original proof](../PhilLib/Religion/Ontological.lean#L131) · [Diagram](Graph.html#PhilLib.Ontological.forward_equivalent) · [Attribution](Derivations.md#origin-phillibontologicalstable_forward)

**Carrier**  `{ v // PhilLib.Ontological.StableAt R p v }` (restricted)

- Binder 3 · `PhilLib.Frame.Serial R`
- Binder 4 · `PhilLib.Frame.Euclidean R`

[Library · `Ontological.possibility_necessity_iff`](../PhilLib/Religion/Ontological.lean#L204)

Possibility to necessity uses local stability and Euclideanness. Necessity to possibility only needs a successor at the point under evaluation.

At a fixed point the exact condition is a nonempty row whose worlds agree on the content. A two-cycle works for every content without Euclideanness. A dead end invalidates the converse.

[Lean · row unanimity](../PhilLibTest/PracticalLimits.lean#L31) · [Lean · cycle](../PhilLibTest/PracticalLimits.lean#L20)

<a id="limit-phillibontologicalpremises_conflict"></a>

### Conflict · `Ontological.premises_conflict`

[Original proof](../PhilLib/Religion/Ontological.lean#L144) · [Diagram](Graph.html#PhilLib.Ontological.premises_conflict) · [Attribution](Derivations.md#origin-phillibontologicalpremises_conflict)

**Carrier**  `{ q // PhilLib.Ontological.Stable R q }` (restricted)

- Binder 3 · `PhilLib.Frame.Serial R`
- Binder 4 · `PhilLib.Frame.Euclidean R`

[Library · `Ontological.premises_conflict_iff`](../PhilLib/Religion/Ontological.lean#L186) · [Library · `Ontological.stable_along`](../PhilLib/Religion/Ontological.lean#L181)

Global stability propagates truth along finite paths. Seriality supplies the separate witnesses via constant propositions. Incompatibility uses propagation from one successor to another.

The exact condition is a nonempty successor set with every member reachable from every other. If a path is missing, the forward closure of its origin is a stable proposition realizing both possibilities. This criterion uses global stability.

[Lean · stable conflict](../PhilLibTest/PracticalLimits.lean#L13)

<a id="limit-phillibontologicalreverse_equivalent"></a>

### Equivalent · `Ontological.reverse_equivalent`

[Original proof](../PhilLib/Religion/Ontological.lean#L137) · [Diagram](Graph.html#PhilLib.Ontological.reverse_equivalent) · [Attribution](Derivations.md#origin-phillibontologicalstable_forward)

**Carrier**  `{ v // PhilLib.Ontological.StableAt R p v }` (restricted)

- Binder 3 · `PhilLib.Frame.Serial R`
- Binder 4 · `PhilLib.Frame.Euclidean R`

[Library · `Ontological.possibility_necessity_iff`](../PhilLib/Religion/Ontological.lean#L204)

A possible negation contradicts any positive successor once local stability and Euclideanness propagate that positive truth. Stability of negation is unnecessary. A successor supplies the converse.

Negating the content preserves row unanimity. The exact condition is the same as for the positive content, even without frame laws. A non-Euclidean cycle witnesses the weakening.

[Lean · row unanimity](../PhilLibTest/PracticalLimits.lean#L31) · [Lean · cycle](../PhilLibTest/PracticalLimits.lean#L20)

<a id="limit-phillibontologicalstable_forward"></a>

### Equivalent · `Ontological.stable_forward`

[Original proof](../PhilLib/Religion/Ontological.lean#L115) · [Diagram](Graph.html#PhilLib.Ontological.stable_forward) · [Attribution](Derivations.md#origin-phillibontologicalstable_forward)

**Carrier**  `W`

- Binder 4 · `PhilLib.Frame.Serial R`
- Binder 5 · `PhilLib.Frame.Symmetric R`
- Binder 6 · `PhilLib.Ontological.Stable R p`

[Library · `Ontological.stable_forward_iff`](../PhilLib/Religion/Ontological.lean#L232)

From actual stable truth a single edge yields possible truth. For the return direction symmetry gives a one-step path from the witnessing successor back to the evaluation point.

Uniformly over stable propositions, a successor must exist and every successor must have a finite return path. The reachable set of a successor with no return separates possibility from actuality.

[Lean · possible actual](../PhilLibTest/PracticalLimits.lean#L39)

<a id="limit-phillibontologicalstable_reverse"></a>

### Equivalent · `Ontological.stable_reverse`

[Original proof](../PhilLib/Religion/Ontological.lean#L121) · [Diagram](Graph.html#PhilLib.Ontological.stable_reverse) · [Attribution](Derivations.md#origin-phillibontologicalstable_forward)

**Carrier**  `W`

- Binder 4 · `PhilLib.Frame.Serial R`
- Binder 5 · `PhilLib.Frame.Symmetric R`
- Binder 6 · `PhilLib.Ontological.Stable R p`

[Library · `Ontological.stable_reverse_iff`](../PhilLib/Religion/Ontological.lean#L244)

Actual truth already propagates forward, excluding possible negation. Producing a negative successor from actual negation only needs one successor from which stable truth could return.

For all stable contents the precise condition is one returning successor. The converse tests the union of forward closures of successors. A return from every successor is unnecessary.

[Lean · negative actual](../PhilLibTest/PracticalLimits.lean#L45)

<a id="limit-phillibpreventionunique_iff"></a>

### Equivalent · `Prevention.unique_iff`

[Original proof](../PhilLib/Religion/Prevention.lean#L95) · [Diagram](Graph.html#PhilLib.Prevention.unique_iff) · [Attribution](Derivations.md#origin-phillibpreventionuniform_strict)

**Carrier**  `E`

- Binder 4 · `∀ (e : E) (a b : A), m.available e a → m.available e b → a = b`

A uniform reason always covers each plan. For the reverse, at most one available plan prevents the two costs from splitting. Both tests pass on an empty menu.

Uniformity amounts to excluding an available plan without harm together with an available plan without loss. This permits several plans. In the library’s crossed menu both plans are costly but the kinds of cost differ.

[Lean · no split](../PhilLibTest/PracticalLimits.lean#L185)

<a id="area-science"></a>

## Science

<a id="limit-phillibnicodstrict"></a>

### Strict · `Nicod.strict`

[Original proof](../PhilLib/Science/NicodDirect.lean#L64) · [Diagram](Graph.html#PhilLib.Nicod.strict) · [Attribution](Derivations.md#origin-phillibnicodstrict)

**Carrier**  `A`

- Binder 5 · `PhilLib.Nicod.Direct h x`
- Binder 6 · `¬h.antecedent y`

Transfer preserves every direct judgment. Strictness needs a positive witness and a failure of the converse. A counterexample to the conditional cannot supply the latter.

Recover both existential premises from strictness. Any transferred but indirect instance must be outside the antecedent since transfer here amounts to material satisfaction.

[Lean · strict direct](../PhilLibTest/PracticalLimits.lean#L96)

<a id="limit-phillibravensscoperaven_only_iff"></a>

### Equivalent · `Ravens.Scope.raven_only_iff`

[Original proof](../PhilLib/Science/RavenScope.lean#L245) · [Diagram](Graph.html#PhilLib.Ravens.Scope.raven_only_iff) · [Attribution](Derivations.md#origin-phillibravensscopebalance_iff)

**Carrier**  `{ x // PhilLib.Ravens.Scope.RavenNeutral x }` (restricted)

Fixed raven frequency balances the combined shoe columns. Positive white-raven mass then guarantees a favorable black raven. Failure of either shoe to confirm forces both shoe differences to vanish.

Drop frequency balance. Counts (5,3,4) against (1,1,1,1) leave a black shoe neutral while a white shoe confirms. The reverse implication fails.

[Lean · two shoes](../PhilLibTest/PracticalLimits.lean#L126)

<a id="limit-phillibravensscopeselection_reversal"></a>

### Compatible · `Ravens.Scope.selection_reversal`

[Original proof](../PhilLib/Science/RavenScope.lean#L325) · [Diagram](Graph.html#PhilLib.Ravens.Scope.selection_reversal) · [Attribution](Derivations.md#origin-phillibravensscopenonblack_predicts)

**Carrier**  `{ s // 0 < s.yesWhiteShoe }` (restricted)

The selected population contains only white objects. Its hypothesis row has precisely the original white-shoe count. Positivity permits conditioning even when the unrestricted update favors the complement.

With zero white shoes under the hypothesis, no admissible table can have the required selected first row. The restriction concerns definedness. The original reversal uses one population for both updates.

[Lean · lost row](../PhilLibTest/PracticalLimits.lean#L137)

<a id="limit-phillibravensscopeselection_strict"></a>

### Strict · `Ravens.Scope.selection_strict`

[Original proof](../PhilLib/Science/RavenScope.lean#L334) · [Diagram](Graph.html#PhilLib.Ravens.Scope.selection_strict) · [Attribution](Derivations.md#origin-phillibravensscopenonblack_predicts)

**Carrier**  `{ s // 0 < s.yesWhiteShoe }` (restricted)

Given selection and the row restriction, positive relevance follows from prediction and the live white-raven alternative alone. The premise about unrestricted support supplies no extra step in that direction.

A zero count makes the selected test undefined under this table interface. The existing selection_reversal supplies the converse countermodel within the defined domain.

[Lean · lost row](../PhilLibTest/PracticalLimits.lean#L137)

<a id="limit-phillibravensscopeshoe_reversal"></a>

### Equivalent · `Ravens.Scope.shoe_reversal`

[Original proof](../PhilLib/Science/RavenScope.lean#L230) · [Diagram](Graph.html#PhilLib.Ravens.Scope.shoe_reversal) · [Attribution](Derivations.md#origin-phillibravensscopebalance_iff)

**Carrier**  `{ x // PhilLib.Ravens.Scope.RavenNeutral x }` (restricted)

Raven neutrality makes the two normalized shoe differences sum to zero. Either strict sign can then be recovered from the other with its sign reversed.

In the off-balance sample a white shoe confirms and a black shoe is neutral. The complement is not raised. This defeats the forward implication while preserving all positive margins.

[Lean · two shoes](../PhilLibTest/PracticalLimits.lean#L126)

<a id="limit-phillibravenscontraposition_trilemma"></a>

### Trilemma · `Ravens.contraposition_trilemma`

[Original proof](../PhilLib/Science/Ravens.lean#L161) · [Diagram](Graph.html#PhilLib.Ravens.contraposition_trilemma) · [Attribution](Derivations.md#origin-phillibravenscontraposition_trilemma)

**Carrier**  `PhilLib.Ravens.Rule A`

- Binder 4 · `¬h.antecedent x`
- Binder 5 · `¬h.consequent x`

Contraposition moves an observation satisfying neither predicate into a positive instance. The existing contraposition_trilemma_iff recovers precisely the existence of such an observation from the trilemma.

A false antecedent and true consequent everywhere leave matching compatible with all three requirements. Full pointwise invariance changes that verdict.

[Lean · transfer scope](../PhilLibTest/PracticalLimits.lean#L107)

<a id="limit-phillibravenshempel_trilemma"></a>

### Trilemma · `Ravens.hempel_trilemma`

[Original proof](../PhilLib/Science/Ravens.lean#L203) · [Diagram](Graph.html#PhilLib.Ravens.hempel_trilemma) · [Attribution](Derivations.md#origin-phillibravenscontraposition_trilemma)

**Carrier**  `PhilLib.Ravens.Rule A`

- Binder 4 · `¬h.antecedent x`
- Binder 5 · `¬h.consequent x`

The inherited proof uses a double negative observation to invoke the weaker contraposition argument. Full invariance allows a true antecedent presentation of the same conditional, so the consequent restriction can be removed.

On a singleton with false antecedent and true consequent the full trilemma still holds. The weaker package has a joint model there.

[Lean · transfer scope](../PhilLibTest/PracticalLimits.lean#L107)

<a id="limit-phillibravensmatching_least"></a>

### Implies · `Ravens.matching_least`

[Original proof](../PhilLib/Science/Ravens.lean#L87) · [Diagram](Graph.html#PhilLib.Ravens.matching_least) · [Attribution](Derivations.md#origin-phillibravensmatching_properties)

**Carrier**  `A`

- Binder 3 · `PhilLib.Ravens.Positive r`
- Binder 4 · `PhilLib.Ravens.ContrapositiveInvariant r`

The positive clause covers the true-true half of matching. Transferring it from the contrapositive covers the false-false half. Only backward transfer on the designated law is needed for this inclusion.

On a law with two false predicates the direct rule preserves positivity alone and the empty rule preserves contraposition alone. Both omit the matching judgment.

[Lean · matching deletions](../PhilLibTest/PracticalLimits.lean#L114)

<a id="limit-phillibravensnonraising_conflict"></a>

### Conflict · `Ravens.nonraising_conflict`

[Original proof](../PhilLib/Science/Ravens.lean#L305) · [Diagram](Graph.html#PhilLib.Ravens.nonraising_conflict) · [Attribution](Derivations.md#origin-phillibravenscompatibility_iff_raises)

**Carrier**  `PhilLib.Ravens.Rule PhilLib.Ravens.Observation`

- Binder 2 · `¬PhilLib.Confirmation.Raises t`

[Library · `Nicod.white_shoe_conflict_iff`](../PhilLib/Science/NicodDirect.lean#L99)

A nonraising table rejects the exact judgment forced by positivity and invariance. Neutral evidence suffices. The statement does not require evidence for the rival.

Even with just contraposition invariance conflict is equivalent to failure to raise probability. Removing either qualitative requirement admits agreement. A raising table admits the stronger invariant rule as well.

[Lean · white shoe](../PhilLibTest/PracticalLimits.lean#L90)

<a id="limit-phillibravenspointwise_trilemma"></a>

### Trilemma · `Ravens.pointwise_trilemma`

[Original proof](../PhilLib/Science/Ravens.lean#L135) · [Diagram](Graph.html#PhilLib.Ravens.pointwise_trilemma) · [Attribution](Derivations.md#origin-phillibravenspointwise_trilemma)

**Carrier**  `PhilLib.Ravens.Rule A`

- Binder 4 · `¬h.antecedent x`

Full invariance forces support at every materially satisfying observation. A noninstance is enough, even when its consequent is true. Existence of a noninstance is necessary by pointwise_trilemma_iff.

The one-object test keeps the trilemma with a true consequent. If every object satisfies the antecedent then irrelevance imposes no restriction and material satisfaction meets all three clauses.

[Lean · transfer scope](../PhilLibTest/PracticalLimits.lean#L107)

<a id="limit-phillibscienceadequacydomain"></a>

### Implies · `Science.Adequacy.domain`

[Original proof](../PhilLib/Science/Adequacy.lean#L40) · [Diagram](Graph.html#PhilLib.Science.Adequacy.domain) · [Attribution](Derivations.md#origin-phillibscienceadequacydomain)

**Carrier**  `PhilLib.Science.Adequacy.Theory Q A`

- Binder 6 · `∀ (q : Q), e q → d q`

One model matching the larger domain also matches a subdomain. The proof never combines models for different questions. The observed and observable labels are unused.

For Boolean answers and arbitrary theories the inclusion is necessary. A singleton theory can flip exactly one omitted answer. A one-valued answer type would prevent this construction.

[Lean · fit exact](../PhilLibTest/PracticalLimits.lean#L159)

<a id="limit-phillibsciencemediationstable_iff"></a>

### Equivalent · `Science.Mediation.stable_iff`

[Original proof](../PhilLib/Science/Mediation.lean#L53) · [Diagram](Graph.html#PhilLib.Science.Mediation.stable_iff) · [Attribution](Derivations.md#origin-phillibsciencemediationreduced_iff)

**Carrier**  `{ x // ∀ (u : U) (x_1 y : X), x.mediator u x_1 = x.mediator u y }` (restricted)

Equal mediator settings identify the two contrasts at each unit and treatment pair. Neither an average effect nor empirical identification is represented.

It suffices that the outcome at the second treatment be insensitive to replacing its mediator by the baseline value. The library’s independent witnesses exhibit pure mediation and cancellation without this protection.

[Lean · mediator response](../PhilLibTest/PracticalLimits.lean#L148)
