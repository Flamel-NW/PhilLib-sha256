# Assumptions inside definitions and models

[Relation graph](Graph.html) · [Explicit restrictions](Assumptions.md) · [Module audit](SemanticAudit.md) · [Export](Relationships.json)

This review covers 857 of 1103 comparisons. Their outer statements have neither a proof argument nor a direct subtype carrier. A named carrier may still hide a subtype. A structure may supply a witness, forbid a counterexample or require a law. A predicate may already include the disputed condition.

## How to read an entry

Each entry highlights one commitment. A definition can select a stronger reading. A field can enforce an axiom or allow independent variation. A model choice can fix the population, vocabulary or class of alternatives. More than one can matter in the same comparison.

The dependency path follows constants in Lean types and proof bodies. For inline conditions, inspect the original statement at the first link. An occurrence can come from a witness or an auxiliary proof. It does not establish logical necessity.

The 400 distinct Lean tests include weaker sufficient conditions, equivalences, boundary cases and countermodels. Several entries can share one test of a common condition. Read the test statement for its quantifiers and direction. A countermodel rules out the specified relaxation. Necessity requires a converse within the same class. When a model disappears, check whether a position has lost all individual witnesses.

The analyses are AI-assisted interpretations pending independent review. Attribution links refer to the original comparisons. The tests and refinements are library deductions and make no historical priority claim.

## Coverage

| Area | Comparisons | Definitions | Fields | Model choices | Distinct tests |
| --- | ---: | ---: | ---: | ---: | ---: |
| [Action](#area-action) | 30 | 11 | 7 | 12 | 14 |
| [Aesthetics](#area-aesthetics) | 14 | 9 | 2 | 3 | 6 |
| [Decision](#area-decision) | 19 | 8 | 4 | 7 | 8 |
| [Epistemology](#area-epistemology) | 104 | 58 | 19 | 27 | 58 |
| [Ethics](#area-ethics) | 79 | 46 | 6 | 27 | 40 |
| [Foundations](#area-foundations) | 2 | 0 | 1 | 1 | 2 |
| [Language](#area-language) | 129 | 70 | 12 | 47 | 54 |
| [Law](#area-law) | 15 | 8 | 3 | 4 | 6 |
| [Logic](#area-logic) | 130 | 98 | 11 | 21 | 51 |
| [Metaethics](#area-metaethics) | 23 | 14 | 3 | 6 | 10 |
| [Metaphysics](#area-metaphysics) | 79 | 55 | 12 | 12 | 41 |
| [Mind](#area-mind) | 52 | 25 | 4 | 23 | 25 |
| [PhilosophyOfMathematics](#area-philosophyofmathematics) | 24 | 13 | 3 | 8 | 13 |
| [Politics](#area-politics) | 21 | 9 | 4 | 8 | 11 |
| [Religion](#area-religion) | 28 | 15 | 1 | 12 | 16 |
| [Science](#area-science) | 84 | 56 | 8 | 20 | 32 |
| [Social](#area-social) | 24 | 12 | 7 | 5 | 15 |
| Total | 857 | 507 | 107 | 243 | 400 |

## Reusable results

- [`Agency.eligible_conflict_iff`](../PhilLib/Ethics/Alternatives.lean#L119) · [Interpretation](Derivations.md#origin-phillibagencyeligible_conflict_iff)
- [`Complaints.rescue_strict_iff`](../PhilLib/Ethics/Rescue.lean#L64) · [Interpretation](Derivations.md#origin-phillibcomplaintsrescue_strict_iff)
- [`Consequences.teaching_conflict_iff`](../PhilLib/Ethics/CodeCost.lean#L97) · [Interpretation](Derivations.md#origin-phillibconsequencesteaching_conflict_iff)
- [`Intention.preserves_iff`](../PhilLib/Action/Intention.lean#L127) · [Interpretation](Derivations.md#origin-phillibintentionpreserves_iff)
- [`LTL.finite_endpoint`](../PhilLib/Logic/LinearTime.lean#L231) · [Interpretation](Derivations.md#origin-phillibltlfinite_endpoint)
- [`Language.Description.single_test_iff_rigid`](../PhilLib/Language/Descriptions.lean#L118) · [Interpretation](Derivations.md#origin-philliblanguagedescriptionsingle_test_iff_rigid)
- [`Language.Designation.graph_iff`](../PhilLib/Language/Designation.lean#L37) · [Interpretation](Derivations.md#origin-philliblanguagedesignationgraph_iff)
- [`Language.RevisionTruth.agreed_without_uniform`](../PhilLib/Language/RevisionTruth.lean#L225) · [Interpretation](Derivations.md#origin-philliblanguagerevisiontruthagreed_without_uniform)
- [`MoralClaims.no_success_iff`](../PhilLib/Metaethics/Realism.lean#L139) · [Interpretation](Derivations.md#origin-phillibmoralclaimsno_success_iff)
- [`Preferences.ballot_order`](../PhilLib/Social/Preferences.lean#L51) · [Interpretation](Derivations.md#origin-phillibpreferencescomplete_iff)
- [`Preferences.ordinal_iff_two`](../PhilLib/Social/Preferences.lean#L158) · [Interpretation](Derivations.md#origin-phillibpreferencesrisk_strict)
- [`Preferences.sure_above`](../PhilLib/Social/Preferences.lean#L70) · [Interpretation](Derivations.md#origin-phillibpreferencessure_above)
- [`Recognition.authority_strict_iff`](../PhilLib/Law/Validity.lean#L152) · [Interpretation](Derivations.md#origin-phillibrecognitionauthority_strict_iff)
- [`Science.Mediation.effects_of_subsingleton`](../PhilLib/Science/Mediation.lean#L90) · [Interpretation](Derivations.md#origin-phillibsciencemediationeffects_of_subsingleton)
- [`SocialChoice.infinite_separation`](../PhilLib/Social/Range.lean#L169) · [Interpretation](Derivations.md#origin-phillibsocialchoiceinfinite_separation)
- [`SocialChoice.strategy_iff_finite_changes`](../PhilLib/Social/Strategy.lean#L245) · [Interpretation](Derivations.md#origin-phillibsocialchoicestrategy_iff_finite_changes)
- [`SocialChoice.strategy_iff_monotone`](../PhilLib/Social/Strategy.lean#L287) · [Interpretation](Derivations.md#origin-phillibsocialchoicestrategy_iff_finite_changes)
- [`SocialChoice.strategy_of_monotone`](../PhilLib/Social/Strategy.lean#L283) · [Interpretation](Derivations.md#origin-phillibsocialchoicestrategy_iff_finite_changes)
- [`Standards.all_cutoffs_iff`](../PhilLib/Epistemology/Standards.lean#L108) · [Interpretation](Derivations.md#origin-phillibstandardsall_cutoffs_iff)
- [`Standards.extension_iff`](../PhilLib/Epistemology/Standards.lean#L66) · [Interpretation](Derivations.md#origin-phillibstandardsextension_iff)
- [`Statute.narrowing_iff`](../PhilLib/Law/Interpretation.lean#L86) · [Interpretation](Derivations.md#origin-phillibstatutenarrowing_iff)
- [`SuccessorTests.recover_iff_omits`](../PhilLib/Logic/SuccessorTests.lean#L42) · [Interpretation](Derivations.md#origin-phillibsuccessortestsreport_box)
- [`SuccessorTests.recoversCEM_of_rows`](../PhilLib/Logic/SuccessorTests.lean#L85) · [Interpretation](Derivations.md#origin-phillibsuccessortestsrecoverscem_of_rows)
- [`UniversalLaw.borrowing_conflict_iff`](../PhilLib/Ethics/UniversalLaw.lean#L74) · [Interpretation](Derivations.md#origin-phillibuniversallawborrowing_conflict_iff)

<a id="area-action"></a>

## Action

<a id="implicit-phillibhistoriescontroller"></a>

### Equivalent · `Histories.controller`

[Original proof](../PhilLib/Action/Histories.lean#L73) · [Diagram](Graph.html#PhilLib.Histories.controller) · [Attribution](Derivations.md#origin-phillibhistoriescontroller)

**Model choice**  [`Histories.branches`](../PhilLib/Action/Histories.lean#L61) · **Carrier**  `PhilLib.Agency.Situation`

The two decision branches agree on past and law by construction. Distinct past labels can remove an alternative with the very same controller.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L67) · A change in past labels can block a different decision without changing the policy.

<a id="implicit-phillibhistoriesdeterministic_strict"></a>

### Strict · `Histories.deterministic_strict`

[Original proof](../PhilLib/Action/Histories.lean#L65) · [Diagram](Graph.html#PhilLib.Histories.deterministic_strict) · [Attribution](Derivations.md#origin-phillibhistoriessettled_iff)

**Model choice**  [`Histories.Binary`](../PhilLib/Action/Histories.lean#L58) · **Carrier**  `PhilLib.Histories.Model Bool Unit Unit Bool Bool`

A constant action readout can hide changes of future. Requiring settlement for every endomorphism of futures eliminates this gap.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L59) · Quantifying over readouts recovers determination by testing the identity readout.

**Dependency path**  `Histories.deterministic_strict` → `Histories.branches` → `Histories.Binary`

<a id="implicit-phillibhistoriesfixes"></a>

### Implies · `Histories.fixes`

[Original proof](../PhilLib/Action/Histories.lean#L44) · [Diagram](Graph.html#PhilLib.Histories.fixes) · [Attribution](Derivations.md#origin-phillibhistoriessettled_iff)

**Structure field**  [`Histories.Model`](../PhilLib/Action/Histories.lean#L14) · **Carrier**  `PhilLib.Histories.Model H P L F A`

A single function from futures to acts rules out outcome differences at identical futures. Its injectivity is unused.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L59) · Quantifying over readouts recovers determination by testing the identity readout.

<a id="implicit-phillibhistoriesresponsibility"></a>

### Trilemma · `Histories.responsibility`

[Original proof](../PhilLib/Action/Histories.lean#L90) · [Diagram](Graph.html#PhilLib.Histories.responsibility) · [Attribution](Derivations.md#origin-phillibhistoriescontroller)

**Definition**  [`Histories.Requires`](../PhilLib/Action/Histories.lean#L83) · **Carrier**  `PhilLib.Histories.Rule`

The contradiction needs settled actions only at positively attributed histories. Determination of entire futures is excessive.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L73) · Determinism is stronger than required for the impossibility step.

<a id="implicit-phillibhistoriessettled_iff"></a>

### Equivalent · `Histories.settled_iff`

[Original proof](../PhilLib/Action/Histories.lean#L37) · [Diagram](Graph.html#PhilLib.Histories.settled_iff) · [Attribution](Derivations.md#origin-phillibhistoriessettled_iff)

**Definition**  [`Histories.access`](../PhilLib/Action/Histories.lean#L24) · **Carrier**  `PhilLib.Histories.Model H P L F A`

Alternatives range over the whole equality class of past and laws. Restricting this class changes what a settled choice reveals.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L67) · A change in past labels can block a different decision without changing the policy.

<a id="implicit-phillibinitiationdirect_strict"></a>

### Strict · `Initiation.direct_strict`

[Original proof](../PhilLib/Action/Initiation.lean#L94) · [Diagram](Graph.html#PhilLib.Initiation.direct_strict) · [Attribution](Derivations.md#origin-phillibinitiationevent_iff)

**Definition**  [`Initiation.Source`](../PhilLib/Action/Initiation.lean#L27) · **Carrier**  `PhilLib.Initiation.Process Unit Bool`

The relay counts because a source may initiate an earlier event. Merely placing the target on a zero-length path would not supply initiating production.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L88) · Allowing zero edges would put the target in its own past even without production.

<a id="implicit-phillibinitiationevent_iff"></a>

### Equivalent · `Initiation.event_iff`

[Original proof](../PhilLib/Action/Initiation.lean#L35) · [Diagram](Graph.html#PhilLib.Initiation.event_iff) · [Attribution](Derivations.md#origin-phillibinitiationevent_iff)

**Definition**  [`Initiation.link`](../PhilLib/Action/Initiation.lean#L18) · **Carrier**  `PhilLib.Initiation.Process A E`

Every causal path has a final event edge. Reflexive reachability permits an empty path even without a producer.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L88) · Allowing zero edges would put the target in its own past even without production.

<a id="implicit-phillibinitiationexclusion"></a>

### Trilemma · `Initiation.exclusion`

[Original proof](../PhilLib/Action/Initiation.lean#L73) · [Diagram](Graph.html#PhilLib.Initiation.exclusion) · [Attribution](Derivations.md#origin-phillibinitiationindependent)

**Definition**  [`Initiation.Exclusive`](../PhilLib/Action/Initiation.lean#L31) · **Carrier**  `PhilLib.Initiation.Process Unit Bool`

Uniqueness blocks agent and event production through disjoint tags. A ban on mixed pairs at the target suffices without same-kind uniqueness.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L82) · Minimal exclusion only bars a mixed pair at the target.

<a id="implicit-phillibinitiationindependent"></a>

### Independent · `Initiation.independent`

[Original proof](../PhilLib/Action/Initiation.lean#L63) · [Diagram](Graph.html#PhilLib.Initiation.independent) · [Attribution](Derivations.md#origin-phillibinitiationindependent)

**Model choice**  [`Initiation.pair`](../PhilLib/Action/Initiation.lean#L57) · **Carrier**  `PhilLib.Initiation.Process Unit Bool`

Independent switches for the two producer tags permit the joint cell. Barring mixed production alone removes it.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L82) · Minimal exclusion only bars a mixed pair at the target.

<a id="implicit-phillibintentionaction_iff"></a>

### Equivalent · `Intention.action_iff`

[Original proof](../PhilLib/Action/Intention.lean#L40) · [Diagram](Graph.html#PhilLib.Intention.action_iff) · [Attribution](Derivations.md#origin-phillibintentionleast)

**Definition**  [`Intention.Intended`](../PhilLib/Action/Intention.lean#L19) · **Carrier**  `PhilLib.Intention.Plan D`

Induction starts at a goal. A cycle of candidate means cannot generate an intention without an end.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L25) · A goal-free means cycle is closed on the whole domain yet adopts nothing.

<a id="implicit-phillibintentionaim_strict"></a>

### Strict · `Intention.aim_strict`

[Original proof](../PhilLib/Action/Intention.lean#L58) · [Diagram](Graph.html#PhilLib.Intention.aim_strict) · [Attribution](Derivations.md#origin-phillibintentionaim_strict)

**Model choice**  [`Intention.lamp`](../PhilLib/Action/Intention.lean#L54) · **Carrier**  `PhilLib.Intention.Light`

The flip is adopted as a means but not an end. Even zero foresight leaves that strictness witness intact.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L14) · Removing all foresight preserves adoption of both ends and means.

<a id="implicit-phillibintentionalert_strict"></a>

### Strict · `Intention.alert_strict`

[Original proof](../PhilLib/Action/Descriptions.lean#L42) · [Diagram](Graph.html#PhilLib.Intention.alert_strict) · [Attribution](Derivations.md#origin-phillibintentionsame_plan)

**Model choice**  [`Intention.switchCase`](../PhilLib/Action/Descriptions.lean#L9) · **Carrier**  `PhilLib.Intention.Light`

Changing only the predicted alert adds a foreseen outcome because both other descriptions always pass this particular filter.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L14) · Removing all foresight preserves adoption of both ends and means.

**Dependency path**  `Intention.alert_strict` → `Intention.unnoticed` → `Intention.switchCase`

<a id="implicit-phillibintentionclosure"></a>

### Equivalent · `Intention.closure`

[Original proof](../PhilLib/Action/Intention.lean#L32) · [Diagram](Graph.html#PhilLib.Intention.closure) · [Attribution](Derivations.md#origin-phillibintentionleast)

**Definition**  [`Intention.Intended`](../PhilLib/Action/Intention.lean#L19) · **Carrier**  `D`

Minimal closure quantifies over every closed superset including the inductively generated one. Testing just the full set misses ungrounded cycles.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L25) · A goal-free means cycle is closed on the whole domain yet adopts nothing.

<a id="implicit-phillibintentioncommitment_iff"></a>

### Equivalent · `Intention.commitment_iff`

[Original proof](../PhilLib/Action/PartialPlans.lean#L36) · [Diagram](Graph.html#PhilLib.Intention.commitment_iff) · [Attribution](Derivations.md#origin-phillibintentionkeeps)

**Structure field**  [`Intention.Prospect`](../PhilLib/Action/PartialPlans.lean#L16) · **Carrier**  `PhilLib.Intention.Prospect D I`

Preservation of prior adoption supplies one direction before the omission test begins. An omission condition alone cannot prevent lost prior intentions.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L31) · Completion need only retain goals as intentions and close on adopted means.

[Library · `Intention.preserves_iff`](../PhilLib/Action/Intention.lean#L127)

<a id="implicit-phillibintentionforesight_iff"></a>

### Equivalent · `Intention.foresight_iff`

[Original proof](../PhilLib/Action/Descriptions.lean#L34) · [Diagram](Graph.html#PhilLib.Intention.foresight_iff) · [Attribution](Derivations.md#origin-phillibintentionsame_plan)

**Model choice**  [`Intention.switchCase`](../PhilLib/Action/Descriptions.lean#L9) · **Carrier**  `Prop`

The coincidence for an unanticipated alert relies on foresight already covering the switch and illumination. Arbitrary foresight can also omit a means.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L14) · Removing all foresight preserves adoption of both ends and means.

<a id="implicit-phillibintentionforesight_strict"></a>

### Strict · `Intention.foresight_strict`

[Original proof](../PhilLib/Action/Intention.lean#L63) · [Diagram](Graph.html#PhilLib.Intention.foresight_strict) · [Attribution](Derivations.md#origin-phillibintentionaim_strict)

**Model choice**  [`Intention.lamp`](../PhilLib/Action/Intention.lean#L54) · **Carrier**  `PhilLib.Intention.Light`

Universal foresight makes the forward implication automatic in this episode. The same means can be intended without being predicted on another plan.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L14) · Removing all foresight preserves adoption of both ends and means.

<a id="implicit-phillibintentionkeeps"></a>

### Implies · `Intention.keeps`

[Original proof](../PhilLib/Action/PartialPlans.lean#L31) · [Diagram](Graph.html#PhilLib.Intention.keeps) · [Attribution](Derivations.md#origin-phillibintentionkeeps)

**Structure field**  [`Intention.Prospect`](../PhilLib/Action/PartialPlans.lean#L16) · **Carrier**  `D`

Each completion must retain prior goals as intentions and carry over means to adopted ends. Literal preservation of all goals and links is stronger.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L31) · Completion need only retain goals as intentions and close on adopted means.

[Library · `Intention.preserves_iff`](../PhilLib/Action/Intention.lean#L127)

<a id="implicit-phillibintentionplan_iff"></a>

### Equivalent · `Intention.plan_iff`

[Original proof](../PhilLib/Action/Descriptions.lean#L21) · [Diagram](Graph.html#PhilLib.Intention.plan_iff) · [Attribution](Derivations.md#origin-phillibintentionsame_plan)

**Definition**  [`Intention.switchCase`](../PhilLib/Action/Descriptions.lean#L9) · **Carrier**  `PhilLib.Intention.Light`

The complement of alert exhausts this three-description plan. Additional irrelevant descriptions would invalidate that characterization.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L14) · Removing all foresight preserves adoption of both ends and means.

<a id="implicit-phillibintentionsame_plan"></a>

### Equivalent · `Intention.same_plan`

[Original proof](../PhilLib/Action/Descriptions.lean#L16) · [Diagram](Graph.html#PhilLib.Intention.same_plan) · [Attribution](Derivations.md#origin-phillibintentionsame_plan)

**Definition**  [`Intention.switchCase`](../PhilLib/Action/Descriptions.lean#L9) · **Carrier**  `PhilLib.Intention.Light`

Adoption depends on ends and means alone. Replacing all predictions preserves the plan extension.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L14) · Removing all foresight preserves adoption of both ends and means.

<a id="implicit-phillibintentionsettled_iff"></a>

### Equivalent · `Intention.settled_iff`

[Original proof](../PhilLib/Action/PartialPlans.lean#L50) · [Diagram](Graph.html#PhilLib.Intention.settled_iff) · [Attribution](Derivations.md#origin-phillibintentionkeeps)

**Structure field**  [`Intention.Prospect`](../PhilLib/Action/PartialPlans.lean#L16) · **Carrier**  `PhilLib.Intention.Prospect D I`

Agreement gives a possible instance of every required step through the live field. Empty completions break this direction.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L38) · Pairwise agreement over an empty family fails to identify universal and possible adoption.

<a id="implicit-phillibintentionticket_strict"></a>

### Strict · `Intention.ticket_strict`

[Original proof](../PhilLib/Action/PartialPlans.lean#L93) · [Diagram](Graph.html#PhilLib.Intention.ticket_strict) · [Attribution](Derivations.md#origin-phillibintentiontrain_iff)

**Model choice**  [`Intention.trip`](../PhilLib/Action/PartialPlans.lean#L71) · **Carrier**  `PhilLib.Intention.Journey`

The ticket is introduced in every completion but omitted from the prior plan. Keeping just one departure preserves this extra commitment.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L45) · With only one train completion its chosen service becomes required.

<a id="implicit-phillibintentiontrain_iff"></a>

### Equivalent · `Intention.train_iff`

[Original proof](../PhilLib/Action/PartialPlans.lean#L77) · [Diagram](Graph.html#PhilLib.Intention.train_iff) · [Attribution](Derivations.md#origin-phillibintentiontrain_iff)

**Model choice**  [`Intention.trip`](../PhilLib/Action/PartialPlans.lean#L71) · **Carrier**  `Bool`

The completion index is encoded in the sole train edge. Selecting one completion fixes that service independently of the other one.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L45) · With only one train completion its chosen service becomes required.

<a id="implicit-phillibintentiontrain_strict"></a>

### Strict · `Intention.train_strict`

[Original proof](../PhilLib/Action/PartialPlans.lean#L102) · [Diagram](Graph.html#PhilLib.Intention.train_strict) · [Attribution](Derivations.md#origin-phillibintentiontrain_iff)

**Model choice**  [`Intention.trip`](../PhilLib/Action/PartialPlans.lean#L71) · **Carrier**  `PhilLib.Intention.Journey`

Distinct admissible departures witness the difference between universally required and merely possible steps. A singleton family collapses it.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L45) · With only one train completion its chosen service becomes required.

<a id="implicit-phillibreasonscausal_strict"></a>

### Strict · `Reasons.causal_strict`

[Original proof](../PhilLib/Action/Reasons.lean#L75) · [Diagram](Graph.html#PhilLib.Reasons.causal_strict) · [Attribution](Derivations.md#origin-phillibreasonsoverlap_strict)

**Structure field**  [`Reasons.Episode`](../PhilLib/Action/Reasons.lean#L13) · **Carrier**  `Bool × Bool`

Guidance entails causation by a record field. The strict witness further needs a taken cause that fails to guide.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L99) · Unbundle guidedCause. Only guidance on taken reasons has to be causal.

**Dependency path**  `Reasons.causal_strict` → `Reasons.Motive` → `Reasons.Episode`

<a id="implicit-phillibreasonsexplanation_strict"></a>

### Strict · `Reasons.explanation_strict`

[Original proof](../PhilLib/Action/Reasons.lean#L110) · [Diagram](Graph.html#PhilLib.Reasons.explanation_strict) · [Attribution](Derivations.md#origin-phillibreasonsplan_iff)

**Structure field**  [`Reasons.Episode`](../PhilLib/Action/Reasons.lean#L13) · **Carrier**  `Bool`

Existential transfer reuses the guiding reason as cause. An implication on taken reasons suffices even without global causal guidance.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L99) · Unbundle guidedCause. Only guidance on taken reasons has to be causal.

**Dependency path**  `Reasons.explanation_strict` → `Reasons.Rationalized` → `Reasons.Episode`

<a id="implicit-phillibreasonsfactive_iff"></a>

### Equivalent · `Reasons.factive_iff`

[Original proof](../PhilLib/Action/Reasons.lean#L42) · [Diagram](Graph.html#PhilLib.Reasons.factive_iff) · [Attribution](Derivations.md#origin-phillibreasonsnondeviance)

**Definition**  [`Reasons.Factive`](../PhilLib/Action/Reasons.lean#L31) · **Carrier**  `PhilLib.Reasons.Episode R`

Obtaining is the only additional conjunct in factive motivation. Favoring the action remains independent of this comparison.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L106) · Even factive motivation does not supply favorable normative force.

<a id="implicit-phillibreasonsindependent"></a>

### Independent · `Reasons.independent`

[Original proof](../PhilLib/Action/Reasons.lean#L68) · [Diagram](Graph.html#PhilLib.Reasons.independent) · [Attribution](Derivations.md#origin-phillibreasonsoverlap_strict)

**Model choice**  [`Reasons.casesFour`](../PhilLib/Action/Reasons.lean#L63) · **Carrier**  `Bool × Bool`

Independent truth and guidance coordinates yield all four cells with favoring fixed. Removing favoring even allows an obtaining motive with no normative support.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L106) · Even factive motivation does not supply favorable normative force.

<a id="implicit-phillibreasonsnondeviance"></a>

### Equivalent · `Reasons.nondeviance`

[Original proof](../PhilLib/Action/Reasons.lean#L35) · [Diagram](Graph.html#PhilLib.Reasons.nondeviance) · [Attribution](Derivations.md#origin-phillibreasonsnondeviance)

**Structure field**  [`Reasons.Episode`](../PhilLib/Action/Reasons.lean#L13) · **Carrier**  `PhilLib.Reasons.Episode R`

The forward link from motive to causal reason is supplied by guidedCause, so the stated test only checks the converse on taken reasons.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L99) · Unbundle guidedCause. Only guidance on taken reasons has to be causal.

<a id="implicit-phillibreasonsoverlap_strict"></a>

### Strict · `Reasons.overlap_strict`

[Original proof](../PhilLib/Action/Reasons.lean#L49) · [Diagram](Graph.html#PhilLib.Reasons.overlap_strict) · [Attribution](Derivations.md#origin-phillibreasonsoverlap_strict)

**Model choice**  [`Reasons.Episode`](../PhilLib/Action/Reasons.lean#L13) · **Carrier**  `PhilLib.Reasons.Episode Bool`

Strictness exploits distinct candidates for the favorable reason and the motivating reason. A singleton reason domain forces overlap.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L112) · The two existential witnesses coincide on a subsingleton.

<a id="implicit-phillibreasonsplan_iff"></a>

### Equivalent · `Reasons.plan_iff`

[Original proof](../PhilLib/Action/Reasons.lean#L89) · [Diagram](Graph.html#PhilLib.Reasons.plan_iff) · [Attribution](Derivations.md#origin-phillibreasonsplan_iff)

**Definition**  [`Reasons.Rationalized`](../PhilLib/Action/Reasons.lean#L81) · **Carrier**  `D → PhilLib.Reasons.Episode R`

Goal coverage and means closure force one inclusion. The upper bound rules out guided descriptions beyond the plan.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L120) · Covering every goal and adopted means may still explain an unintended side effect.

<a id="area-aesthetics"></a>

## Aesthetics

<a id="implicit-phillibartagreement_iff"></a>

### Equivalent · `Art.agreement_iff`

[Original proof](../PhilLib/Aesthetics/Art.lean#L101) · [Diagram](Graph.html#PhilLib.Art.agreement_iff) · [Attribution](Derivations.md#origin-phillibartagreement_iff)

**Definition**  [`Art.Follows`](../PhilLib/Aesthetics/Art.lean#L32) · **Carrier**  `PhilLib.Art.Archive W P M`

Institutional status requires an artifact and conferral by an official. Strictly earlier predecessors make the recursive agreement test decisive.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L131) · Replace strict temporal priority by a self-link. Two recursive answers survive without a seed.

<a id="implicit-phillibartfirst_iff"></a>

### Equivalent · `Art.first_iff`

[Original proof](../PhilLib/Aesthetics/Art.lean#L88) · [Diagram](Graph.html#PhilLib.Art.first_iff) · [Attribution](Derivations.md#origin-phillibartleast_iff)

**Definition**  [`Art.Historical`](../PhilLib/Aesthetics/Art.lean#L36) · **Carrier**  `PhilLib.Art.Archive W P M`

Derivations must start from an admitted seed. Even a self-supporting practice cannot create that starting work.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L131) · Replace strict temporal priority by a self-link. Two recursive answers survive without a seed.

<a id="implicit-phillibartforget"></a>

### Implies · `Art.forget`

[Original proof](../PhilLib/Aesthetics/Standing.lean#L28) · [Diagram](Graph.html#PhilLib.Art.forget) · [Attribution](Derivations.md#origin-phillibartforget)

**Structure field**  [`Art.Provenance`](../PhilLib/Aesthetics/Standing.lean#L18) · **Carrier**  `W`

Forgetting title uses the records field to turn an authorized plan into a recorded intention. No completeness of authorized plans is needed.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L141) · Authorize every recorded intention. Filtering then preserves institutional and historical status.

<a id="implicit-phillibartindependent"></a>

### Independent · `Art.independent`

[Original proof](../PhilLib/Aesthetics/Art.lean#L136) · [Diagram](Graph.html#PhilLib.Art.independent) · [Attribution](Derivations.md#origin-phillibartagreement_iff)

**Model choice**  [`Art.sample`](../PhilLib/Aesthetics/Art.lean#L109) · **Carrier**  `Bool × Bool`

The archive permits conferral without a historical link and historical following without conferral. Requiring historical credentials for conferral removes the former.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L152) · Requiring conferral only on historical works removes a cell of independence.

<a id="implicit-phillibartleast_iff"></a>

### Equivalent · `Art.least_iff`

[Original proof](../PhilLib/Aesthetics/Art.lean#L45) · [Diagram](Graph.html#PhilLib.Art.least_iff) · [Attribution](Derivations.md#origin-phillibartleast_iff)

**Definition**  [`Art.Closed`](../PhilLib/Aesthetics/Art.lean#L41) · **Carrier**  `W`

Least closure excludes self-support even when a larger closed class exists. This aspect of induction survives cyclic links.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L131) · Replace strict temporal priority by a self-link. Two recursive answers survive without a seed.

<a id="implicit-phillibartpreservation_iff"></a>

### Equivalent · `Art.preservation_iff`

[Original proof](../PhilLib/Aesthetics/Standing.lean#L40) · [Diagram](Graph.html#PhilLib.Art.preservation_iff) · [Attribution](Derivations.md#origin-phillibartforget)

**Definition**  [`Art.screened`](../PhilLib/Aesthetics/Standing.lean#L24) · **Carrier**  `PhilLib.Art.Provenance a`

Closure is tested under the original links because authorized links are already sound. Authorizing every recorded intention makes filtering inert.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L141) · Authorize every recorded intention. Filtering then preserves institutional and historical status.

<a id="implicit-phillibartrecursion_iff"></a>

### Equivalent · `Art.recursion_iff`

[Original proof](../PhilLib/Aesthetics/Art.lean#L57) · [Diagram](Graph.html#PhilLib.Art.recursion_iff) · [Attribution](Derivations.md#origin-phillibartleast_iff)

**Definition**  [`Art.Follows`](../PhilLib/Aesthetics/Art.lean#L32) · **Carrier**  `W → Prop`

Uniqueness among recursive solutions uses well-founded dates. Allow a self-link without seeds and both empty and full extensions solve the relaxed equation.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L131) · Replace strict temporal priority by a self-link. Two recursive answers survive without a seed.

<a id="implicit-phillibartstanding_strict"></a>

### Strict · `Art.standing_strict`

[Original proof](../PhilLib/Aesthetics/Standing.lean#L60) · [Diagram](Graph.html#PhilLib.Art.standing_strict) · [Attribution](Derivations.md#origin-phillibartforget)

**Model choice**  [`Art.visitor`](../PhilLib/Aesthetics/Standing.lean#L55) · **Carrier**  `Bool`

The borrowed object loses its only plan when the visitor lacks title. Giving every intention a title holder precludes this strictness.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L141) · Authorize every recorded intention. Filtering then preserves institutional and historical status.

<a id="implicit-phillibtastecategory_iff"></a>

### Equivalent · `Taste.category_iff`

[Original proof](../PhilLib/Aesthetics/Judgment.lean#L30) · [Diagram](Graph.html#PhilLib.Taste.category_iff) · [Attribution](Derivations.md#origin-phillibtasteformal_context)

**Definition**  [`Taste.Contextual`](../PhilLib/Aesthetics/Judgment.lean#L20) · **Carrier**  `W → C`

Recovering the category partition uses the category itself as a possible verdict. A one-value response language cannot distinguish categories.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L164) · With one possible value no verdict can detect an extra category distinction.

<a id="implicit-phillibtastecontextual_strict"></a>

### Strict · `Taste.contextual_strict`

[Original proof](../PhilLib/Aesthetics/Judgment.lean#L42) · [Diagram](Graph.html#PhilLib.Taste.contextual_strict) · [Attribution](Derivations.md#origin-phillibtasteformal_context)

**Model choice**  [`Taste.Contextual`](../PhilLib/Aesthetics/Judgment.lean#L20) · **Carrier**  `Bool → Bool`

The example gives the category full identifying power and the response two values. Restricting responses to a singleton erases strictness.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L164) · With one possible value no verdict can detect an extra category distinction.

<a id="implicit-phillibtastedisagreement_independent"></a>

### Independent · `Taste.disagreement_independent`

[Original proof](../PhilLib/Aesthetics/Judgment.lean#L75) · [Diagram](Graph.html#PhilLib.Taste.disagreement_independent) · [Attribution](Derivations.md#origin-phillibtastedisagreement_independent)

**Structure field**  [`Taste.Panel`](../PhilLib/Aesthetics/Judgment.lean#L50) · **Carrier**  `PhilLib.Taste.Panel Bool Bool Bool`

The two conjunctive tests share a response-verdict identity condition. A common verdict does not force the judges to report it.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L172) · A shared verdict may be constant while both reports and descriptions differ.

<a id="implicit-phillibtasteformal_context"></a>

### Implies · `Taste.formal_context`

[Original proof](../PhilLib/Aesthetics/Judgment.lean#L24) · [Diagram](Graph.html#PhilLib.Taste.formal_context) · [Attribution](Derivations.md#origin-phillibtasteformal_context)

**Definition**  [`Taste.Formal`](../PhilLib/Aesthetics/Judgment.lean#L17) · **Carrier**  `W → V`

Agreement on the enriched input always includes agreement on form. The size of the value domain affects only the reverse transfer.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L164) · With one possible value no verdict can detect an extra category distinction.

<a id="implicit-phillibtastequalified_strict"></a>

### Strict · `Taste.qualified_strict`

[Original proof](../PhilLib/Aesthetics/Standing.lean#L87) · [Diagram](Graph.html#PhilLib.Taste.qualified_strict) · [Attribution](Derivations.md#origin-phillibtasteanchor_iff)

**Definition**  [`Taste.Among`](../PhilLib/Aesthetics/Standing.lean#L77) · **Carrier**  `Fin 3 → Bool`

A dissenting third response is left untested. With proposition-valued reports every omitted judge in a nonsingleton population permits such a separation.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L179) · A single omitted judge suffices to break the converse on a panel of at least two.

<a id="implicit-phillibtastestandard_iff"></a>

### Equivalent · `Taste.standard_iff`

[Original proof](../PhilLib/Aesthetics/Judgment.lean#L62) · [Diagram](Graph.html#PhilLib.Taste.standard_iff) · [Attribution](Derivations.md#origin-phillibtastestandard_iff)

**Definition**  [`Taste.Shared`](../PhilLib/Aesthetics/Judgment.lean#L59) · **Carrier**  `PhilLib.Taste.Panel J F V`

A standard is recovered only on descriptions realized by the panel. Neither its values elsewhere nor agreement with personal response follows.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L172) · A shared verdict may be constant while both reports and descriptions differ.

<a id="area-decision"></a>

## Decision

<a id="implicit-phillibconditionalchoicemechanism_reversal"></a>

### Reversal · `ConditionalChoice.mechanism_reversal`

[Original proof](../PhilLib/Decision/ConditionalChoice.lean#L145) · [Diagram](Graph.html#PhilLib.ConditionalChoice.mechanism_reversal) · [Attribution](Derivations.md#origin-phillibconditionalchoicemechanism_reversal)

**Model choice**  [`ConditionalChoice.responsive`](../PhilLib/Decision/ConditionalChoice.lean#L90) · **Carrier**  `PhilLib.Newcomb.Act`

Consistency with natural acts leaves departures unconstrained. The device changes precisely these entries while the observational comparison stays fixed.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L100) · A consistent response makes causal and evidential verdicts oppose each other below the sealed cutoff.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L107) · Replication preserves conditional means but can reverse a responsive device's causal ranking.

<a id="implicit-phillibconditionalchoicenormalization"></a>

### Equivalent · `ConditionalChoice.normalization`

[Original proof](../PhilLib/Decision/ConditionalChoice.lean#L50) · [Diagram](Graph.html#PhilLib.ConditionalChoice.normalization) · [Attribution](Derivations.md#origin-phillibconditionalchoicemass)

**Structure field**  [`ConditionalChoice.Data`](../PhilLib/Decision/ConditionalChoice.lean#L15) · **Carrier**  `PhilLib.ConditionalChoice.Data`

Replicating by the opposite positive row mass preserves each conditional mean. Comparing unscaled totals instead lets frequency alone reverse the order.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L91) · Undoing unequal replication leaves identical rows with the same ordering by totals and means.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L107) · Replication preserves conditional means but can reverse a responsive device's causal ranking.

<a id="implicit-phillibconditionalchoiceraw_reversal"></a>

### Reversal · `ConditionalChoice.raw_reversal`

[Original proof](../PhilLib/Decision/ConditionalChoice.lean#L138) · [Diagram](Graph.html#PhilLib.ConditionalChoice.raw_reversal) · [Attribution](Derivations.md#origin-phillibconditionalchoicemass)

**Model choice**  [`ConditionalChoice.unequal`](../PhilLib/Decision/ConditionalChoice.lean#L129) · **Carrier**  `PhilLib.Newcomb.Act`

The one-box row has twice the observations. Holding full-box frequencies fixed while equalizing counts removes the raw advantage.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L91) · Undoing unequal replication leaves identical rows with the same ordering by totals and means.

<a id="implicit-phillibconditionalchoicereversal"></a>

### Equivalent · `ConditionalChoice.reversal`

[Original proof](../PhilLib/Decision/ConditionalChoice.lean#L115) · [Diagram](Graph.html#PhilLib.ConditionalChoice.reversal) · [Attribution](Derivations.md#origin-phillibconditionalchoicenatural)

**Definition**  [`ConditionalChoice.sealed`](../PhilLib/Decision/ConditionalChoice.lean#L86) · **Carrier**  `PhilLib.ConditionalChoice.Data`

The calibrated cutoff tests opposition to a guaranteed causal gain. Allowing a response to the imposed act permits opposition even below that cutoff.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L100) · A consistent response makes causal and evidential verdicts oppose each other below the sealed cutoff.

<a id="implicit-phillibconditionalchoicesealed_iff"></a>

### Equivalent · `ConditionalChoice.sealed_iff`

[Original proof](../PhilLib/Decision/ConditionalChoice.lean#L103) · [Diagram](Graph.html#PhilLib.ConditionalChoice.sealed_iff) · [Attribution](Derivations.md#origin-phillibconditionalchoicenatural)

**Definition**  [`ConditionalChoice.sealed`](../PhilLib/Decision/ConditionalChoice.lean#L86) · **Carrier**  `PhilLib.ConditionalChoice.Data`

Balancing may alter the population mix. Fixed contents make the bonus a gain in every case, so this change cannot affect the causal ranking.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L100) · A consistent response makes causal and evidential verdicts oppose each other below the sealed cutoff.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L107) · Replication preserves conditional means but can reverse a responsive device's causal ranking.

<a id="implicit-phillibdecisionurnextension"></a>

### Strict · `Decision.Urn.extension`

[Original proof](../PhilLib/Decision/Ambiguity.lean#L151) · [Diagram](Graph.html#PhilLib.Decision.Urn.extension) · [Attribution](Derivations.md#origin-phillibdecisionurnsure_conflict)

**Model choice**  [`Decision.Urn.Ellsberg`](../PhilLib/Decision/Ambiguity.lean#L106) · **Carrier**  `PhilLib.Decision.Ranking PhilLib.Decision.Urn.Color`

A change of common consequence can switch which endpoint binds. This obstructs representation by any single additive prior on the full ticket menu.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L61) · An extra equal-size prior defeats a strict ranking certified by the original prior.

<a id="implicit-phillibdecisionurnlower_iff"></a>

### Equivalent · `Decision.Urn.lower_iff`

[Original proof](../PhilLib/Decision/Ambiguity.lean#L110) · [Diagram](Graph.html#PhilLib.Decision.Urn.lower_iff) · [Attribution](Derivations.md#origin-phillibdecisionurnambiguity)

**Model choice**  [`Decision.Urn.uncertain`](../PhilLib/Decision/Ambiguity.lean#L93) · **Carrier**  `Nat`

The conjunction exhausts the allowed priors. Even with the same denominator, checking just the black endpoint overstates the guarantee on a black ticket.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L61) · An extra equal-size prior defeats a strict ranking certified by the original prior.

<a id="implicit-phillibdecisioncertain_iff"></a>

### Equivalent · `Decision.certain_iff`

[Original proof](../PhilLib/Decision/Lottery.lean#L39) · [Diagram](Graph.html#PhilLib.Decision.certain_iff) · [Attribution](Derivations.md#origin-phillibdecisioncertain_iff)

**Definition**  [`Decision.sure`](../PhilLib/Decision/Lottery.lean#L28) · **Carrier**  `X × X`

Certainty reduces the comparison to one utility value per side. A common ticket count is dispensable for constant prizes because means cancel repetitions.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L69) · Repeating a certain prize inflates its raw score but neither its mean nor its squared mean.

<a id="implicit-phillibdecisioninduced_iff"></a>

### Equivalent · `Decision.induced_iff`

[Original proof](../PhilLib/Decision/Lottery.lean#L63) · [Diagram](Graph.html#PhilLib.Decision.induced_iff) · [Attribution](Derivations.md#origin-phillibdecisioninduced_iff)

**Definition**  [`Decision.Lottery.map`](../PhilLib/Decision/Lottery.lean#L35) · **Carrier**  `(X → Y) × (X → Y)`

Mapping retains every occurrence, so both induced lotteries share a denominator. Arbitrary replication on one side defeats comparison by totals alone.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L69) · Repeating a certain prize inflates its raw score but neither its mean nor its squared mean.

<a id="implicit-phillibdecisionrepresentation"></a>

### Equivalent · `Decision.representation`

[Original proof](../PhilLib/Decision/Subjective.lean#L105) · [Diagram](Graph.html#PhilLib.Decision.representation) · [Attribution](Derivations.md#origin-phillibdecisionrepresentation)

**Definition**  [`Decision.Represents`](../PhilLib/Decision/Subjective.lean#L49) · **Carrier**  `PhilLib.Decision.Scores Ω zero unit`

The converse isolates each state with a zero payoff elsewhere. Scores for constant acts alone cannot identify benchmark weights, even with the scale fixed.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L79) · Swapping all weight across two states is invisible to every constant act.

<a id="implicit-phillibdecisionrisk_iff"></a>

### Equivalent · `Decision.risk_iff`

[Original proof](../PhilLib/Decision/Ambiguity.lean#L41) · [Diagram](Graph.html#PhilLib.Decision.risk_iff) · [Attribution](Derivations.md#origin-phillibdecisionrisk_iff)

**Definition**  [`Decision.known`](../PhilLib/Decision/Ambiguity.lean#L37) · **Carrier**  `(W → Nat) × (W → Nat)`

Under one prior the first act's total witnesses the strict threshold. Adding another prior can destroy its guarantee even when both use the same denominator.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L61) · An extra equal-size prior defeats a strict ranking certified by the original prior.

<a id="implicit-phillibdecisionsquare_reversal"></a>

### Reversal · `Decision.square_reversal`

[Original proof](../PhilLib/Decision/Lottery.lean#L94) · [Diagram](Graph.html#PhilLib.Decision.square_reversal) · [Attribution](Derivations.md#origin-phillibdecisionaffine_total)

**Model choice**  [`Decision.EU`](../PhilLib/Decision/Lottery.lean#L24) · **Carrier**  `PhilLib.Decision.Lottery Nat`

The square transformation exploits dispersion between prizes. Repeating one prize creates no such opportunity, even with unequal ticket counts.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L69) · Repeating a certain prize inflates its raw score but neither its mean nor its squared mean.

<a id="implicit-phillibnewcombagreement_iff"></a>

### Equivalent · `Newcomb.agreement_iff`

[Original proof](../PhilLib/Decision/Newcomb.lean#L141) · [Diagram](Graph.html#PhilLib.Newcomb.agreement_iff) · [Attribution](Derivations.md#origin-phillibnewcombreversal_iff)

**Definition**  [`Newcomb.BelowThreshold`](../PhilLib/Decision/Newcomb.lean#L99) · **Carrier**  `PhilLib.Newcomb.Problem`

Coincidence of the entire strict order demands a positive evidential preference for both boxes. A tie already breaks coincidence without reversing anything.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L120) · With nine hits to one miss a prize of five against a bonus of four yields an evidential tie.

<a id="implicit-phillibnewcombevidential_one"></a>

### Equivalent · `Newcomb.evidential_one`

[Original proof](../PhilLib/Decision/Newcomb.lean#L110) · [Diagram](Graph.html#PhilLib.Newcomb.evidential_one) · [Attribution](Derivations.md#origin-phillibnewcombevidential_one)

**Structure field**  [`Newcomb.Problem`](../PhilLib/Decision/Newcomb.lean#L41) · **Carrier**  `PhilLib.Newcomb.Problem`

Balance substitutes the one-box mass for the two-box bonus multiplier. An unequal table requires conditional means before applying this threshold.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L120) · With nine hits to one miss a prize of five against a bonus of four yields an evidential tie.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L91) · Undoing unequal replication leaves identical rows with the same ordering by totals and means.

<a id="implicit-phillibnewcombevidential_two"></a>

### Equivalent · `Newcomb.evidential_two`

[Original proof](../PhilLib/Decision/Newcomb.lean#L115) · [Diagram](Graph.html#PhilLib.Newcomb.evidential_two) · [Attribution](Derivations.md#origin-phillibnewcombevidential_one)

**Definition**  [`Newcomb.BelowThreshold`](../PhilLib/Decision/Newcomb.lean#L99) · **Carrier**  `PhilLib.Newcomb.Problem`

The two-box inequality is strict. At equality even a positive guaranteed bonus supplies no strict evidential verdict.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L120) · With nine hits to one miss a prize of five against a bonus of four yields an evidential tie.

<a id="implicit-phillibnewcombreversal_iff"></a>

### Equivalent · `Newcomb.reversal_iff`

[Original proof](../PhilLib/Decision/Newcomb.lean#L127) · [Diagram](Graph.html#PhilLib.Newcomb.reversal_iff) · [Attribution](Derivations.md#origin-phillibnewcombreversal_iff)

**Model choice**  [`Newcomb.Act`](../PhilLib/Decision/Newcomb.lean#L19) · **Carrier**  `PhilLib.Newcomb.Problem`

Two available acts and a fixed-content bonus leave only one direction for disagreement by reversal. A responsive mechanism admits the other direction.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L120) · With nine hits to one miss a prize of five against a bonus of four yields an evidential tie.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L100) · A consistent response makes causal and evidential verdicts oppose each other below the sealed cutoff.

<a id="implicit-phillibnewcombstandard_reversal"></a>

### Reversal · `Newcomb.standard_reversal`

[Original proof](../PhilLib/Decision/Newcomb.lean#L194) · [Diagram](Graph.html#PhilLib.Newcomb.standard_reversal) · [Attribution](Derivations.md#origin-phillibnewcombrecommendation_conflict)

**Model choice**  [`Newcomb.standard`](../PhilLib/Decision/Newcomb.lean#L191) · **Carrier**  `PhilLib.Newcomb.Act`

The large prize makes the extra correct predictions worth more than the bonus. At the same success rate a smaller prize can put the acts exactly at the cutoff.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L120) · With nine hits to one miss a prize of five against a bonus of four yields an evidential tie.

<a id="implicit-phillibnewcombtwo_box_implication"></a>

### Strict · `Newcomb.two_box_implication`

[Original proof](../PhilLib/Decision/Newcomb.lean#L201) · [Diagram](Graph.html#PhilLib.Newcomb.two_box_implication) · [Attribution](Derivations.md#origin-phillibnewcombrecommendation_conflict)

**Structure field**  [`Newcomb.Stakes`](../PhilLib/Decision/Newcomb.lean#L26) · **Carrier**  `PhilLib.Newcomb.Problem`

Causal two-boxing follows from positive gain on a nonempty population independently of the evidential premise. A device that changes contents breaks that implication.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L120) · With nine hits to one miss a prize of five against a bonus of four yields an evidential tie.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L100) · A consistent response makes causal and evidential verdicts oppose each other below the sealed cutoff.

**Dependency path**  `Newcomb.two_box_implication` → `Newcomb.symmetric` → `Newcomb.Stakes`

<a id="implicit-phillibsleepingbeautywaking_trilemma"></a>

### Trilemma · `SleepingBeauty.waking_trilemma`

[Original proof](../PhilLib/Decision/SleepingBeauty.lean#L168) · [Diagram](Graph.html#PhilLib.SleepingBeauty.waking_trilemma) · [Attribution](Derivations.md#origin-phillibsleepingbeautyboth_halves_iff)

**Structure field**  [`SleepingBeauty.Weights`](../PhilLib/Decision/SleepingBeauty.lean#L45) · **Carrier**  `PhilLib.SleepingBeauty.Weights`

The support condition guarantees positive Monday mass only. Both half judgments force zero Tuesday weight and positive Tails-Monday weight. Even weak priority for Tuesday over Tails-Monday is then impossible.

- [Lean test](../PhilLibTest/CaseAssumptions.lean#L104) · Preserving half at both stages precludes even weak priority for Tuesday over Tails-Monday.

<a id="area-epistemology"></a>

## Epistemology

<a id="implicit-phillibagreementexamplecommon_stronger"></a>

### Strict · `Agreement.Example.common_stronger`

[Original proof](../PhilLib/Epistemology/Agreement.lean#L261) · [Diagram](Graph.html#PhilLib.Agreement.Example.common_stronger) · [Attribution](Derivations.md#origin-phillibagreementexamplemutual_disagreement)

**Model choice**  [`Agreement.Mutual`](../PhilLib/Epistemology/Agreement.lean#L153) · **Carrier**  `PhilLib.Intension PhilLib.Agreement.Example.State`

The middle state reaches further points by alternating partitions than in one step. Identical partitions erase that distinction independently of priors.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L138) · When agents share one cell partition, iterating mutual knowledge adds nothing.

<a id="implicit-phillibagreementcommon_iff_all_levels"></a>

### Equivalent · `Agreement.common_iff_all_levels`

[Original proof](../PhilLib/Epistemology/Agreement.lean#L168) · [Diagram](Graph.html#PhilLib.Agreement.common_iff_all_levels) · [Attribution](Derivations.md#origin-phillibagreementcommon_iff_all_levels)

**Definition**  [`Agreement.Common`](../PhilLib/Epistemology/Agreement.lean#L158) · **Carrier**  `W`

Level zero forces truth and classical decidability turns all levels together into a Boolean closed event. When both partitions coincide one step already suffices.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L138) · When agents share one cell partition, iterating mutual knowledge adds nothing.

<a id="implicit-phillibarmchairbox_link"></a>

### Implies · `Armchair.box_link`

[Original proof](../PhilLib/Epistemology/Armchair.lean#L64) · [Diagram](Graph.html#PhilLib.Armchair.box_link) · [Attribution](Derivations.md#origin-phillibarmchairfixes_iff)

**Definition**  [`Armchair.Link`](../PhilLib/Epistemology/Armchair.lean#L36) · **Carrier**  `PhilLib.Language.Externalism.Profile W I M E`

A box admits every valid conditional, even on a sparse relation. A link verified only at accessible uses cannot recover global determination.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L149) · Identity accessibility masks a failure of determination between distinct uses.

<a id="implicit-phillibarmchairfixes_iff"></a>

### Equivalent · `Armchair.fixes_iff`

[Original proof](../PhilLib/Epistemology/Armchair.lean#L57) · [Diagram](Graph.html#PhilLib.Armchair.fixes_iff) · [Attribution](Derivations.md#origin-phillibarmchairfixes_iff)

**Definition**  [`Armchair.atUse`](../PhilLib/Epistemology/Armchair.lean#L52) · **Carrier**  `PhilLib.Language.Externalism.Profile W I M E`

The translation identifies thought with equality of meanings and environment with equality of extensions at every use. Restricting the worlds tested can conceal semantic variation.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L149) · Identity accessibility masks a failure of determination between distinct uses.

<a id="implicit-phillibarmchairfour_way"></a>

### MinimalConflict · `Armchair.four_way`

[Original proof](../PhilLib/Epistemology/Armchair.lean#L139) · [Diagram](Graph.html#PhilLib.Armchair.four_way) · [Attribution](Derivations.md#origin-phillibarmchairtwo_closed)

**Definition**  [`Armchair.Deduction`](../PhilLib/Epistemology/Armchair.lean#L42) · **Carrier**  `PhilLib.Armchair.Case (Option Bool)`

The clash needs only one application of modus ponens to this thought and bridge. Factivity and the three-state domain serve the deletion witnesses.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L156) · Only the bridge instance of detachment is needed, with no truth assumptions.

<a id="implicit-phillibbeliefrevisionconsistent_iff"></a>

### Equivalent · `BeliefRevision.consistent_iff`

[Original proof](../PhilLib/Epistemology/BeliefRevision.lean#L125) · [Diagram](Graph.html#PhilLib.BeliefRevision.consistent_iff) · [Attribution](Derivations.md#origin-phillibbeliefrevisionranked_success)

**Definition**  [`BeliefRevision.revise`](../PhilLib/Epistemology/BeliefRevision.lean#L114) · **Carrier**  `PhilLib.Intension W`

Every inhabited input has a least realized natural rank. A selection rule allowed to return nothing loses this guarantee even when it satisfies success.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L201) · A nonempty refined input can select a new minimum when every earlier minimum was removed.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L190) · Empty outputs satisfy success and recovery but both round trips reconstruct a missing prior point.

<a id="implicit-phillibbeliefrevisiondecisive_iff_no_ties"></a>

### Equivalent · `BeliefRevision.decisive_iff_no_ties`

[Original proof](../PhilLib/Epistemology/BeliefRevision.lean#L308) · [Diagram](Graph.html#PhilLib.BeliefRevision.decisive_iff_no_ties) · [Attribution](Derivations.md#origin-phillibbeliefrevisionmonotone_iff_flat)

**Definition**  [`BeliefRevision.Decisive`](../PhilLib/Epistemology/BeliefRevision.lean#L185) · **Carrier**  `W → W → Nat`

Full propositional quantification separates tied alternatives. A singleton leaves no distinct alternatives even under a constant ranking.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L221) · A singleton permits a flat, decisive and monotone ranking at once.

<a id="implicit-phillibbeliefrevisionfactoring_iff_supplementary"></a>

### Equivalent · `BeliefRevision.factoring_iff_supplementary`

[Original proof](../PhilLib/Epistemology/BeliefRevision.lean#L220) · [Diagram](Graph.html#PhilLib.BeliefRevision.factoring_iff_supplementary) · [Attribution](Derivations.md#origin-phillibbeliefrevisionrestrict_selection)

**Definition**  [`BeliefRevision.RegularChange`](../PhilLib/Epistemology/BeliefRevision.lean#L202) · **Carrier**  `PhilLib.BeliefRevision.RegularChange W`

The carrier already enforces success and preservation of satisfiability. Constant universal output factors but violates the supplementary test when success is dropped.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L213) · Without success the constant universal selector factors but fails conditional expansion.

<a id="implicit-phillibbeliefrevisionharper_acceptance"></a>

### Equivalent · `BeliefRevision.harper_acceptance`

[Original proof](../PhilLib/Epistemology/BeliefRevision.lean#L44) · [Diagram](Graph.html#PhilLib.BeliefRevision.harper_acceptance) · [Attribution](Derivations.md#origin-phillibbeliefrevisionharper_acceptance)

**Definition**  [`BeliefRevision.harper`](../PhilLib/Epistemology/BeliefRevision.lean#L28) · **Carrier**  `PhilLib.Intension W`

Acceptance at a union demands entailment from both components, even if revision returns no worlds and its half of the test is vacuous.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L190) · Empty outputs satisfy success and recovery but both round trips reconstruct a missing prior point.

<a id="implicit-phillibbeliefrevisionharper_levi_iff"></a>

### Equivalent · `BeliefRevision.harper_levi_iff`

[Original proof](../PhilLib/Epistemology/BeliefRevision.lean#L85) · [Diagram](Graph.html#PhilLib.BeliefRevision.harper_levi_iff) · [Attribution](Derivations.md#origin-phillibbeliefrevisionharper_acceptance)

**Definition**  [`BeliefRevision.harper`](../PhilLib/Epistemology/BeliefRevision.lean#L28) · **Carrier**  `PhilLib.BeliefRevision.Change W`

Recovery alone permits discarding all worlds. The Harper step necessarily reinserts the prior, which explains the independent inclusion demand.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L190) · Empty outputs satisfy success and recovery but both round trips reconstruct a missing prior point.

<a id="implicit-phillibbeliefrevisionlevi_harper_iff"></a>

### Equivalent · `BeliefRevision.levi_harper_iff`

[Original proof](../PhilLib/Epistemology/BeliefRevision.lean#L56) · [Diagram](Graph.html#PhilLib.BeliefRevision.levi_harper_iff) · [Attribution](Derivations.md#origin-phillibbeliefrevisionharper_acceptance)

**Definition**  [`BeliefRevision.levi`](../PhilLib/Epistemology/BeliefRevision.lean#L32) · **Carrier**  `PhilLib.BeliefRevision.Change W`

Success alone allows empty output. Re-expanding the Harper union restores prior worlds satisfying the input, exposing missing revision inclusion.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L190) · Empty outputs satisfy success and recovery but both round trips reconstruct a missing prior point.

<a id="implicit-phillibbeliefrevisionmonotone_iff_flat"></a>

### Equivalent · `BeliefRevision.monotone_iff_flat`

[Original proof](../PhilLib/Epistemology/BeliefRevision.lean#L294) · [Diagram](Graph.html#PhilLib.BeliefRevision.monotone_iff_flat) · [Attribution](Derivations.md#origin-phillibbeliefrevisionmonotone_iff_flat)

**Definition**  [`BeliefRevision.MonotoneInputs`](../PhilLib/Epistemology/BeliefRevision.lean#L183) · **Carrier**  `W → W → Nat`

Singleton inputs force each world to survive weakening to the tautology. On one world this constrains no comparison between distinct ranks.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L221) · A singleton permits a flat, decisive and monotone ranking at once.

<a id="implicit-phillibbeliefrevisionmonotonicity_decisiveness_conflict"></a>

### Conflict · `BeliefRevision.monotonicity_decisiveness_conflict`

[Original proof](../PhilLib/Epistemology/BeliefRevision.lean#L315) · [Diagram](Graph.html#PhilLib.BeliefRevision.monotonicity_decisiveness_conflict) · [Attribution](Derivations.md#origin-phillibbeliefrevisionmonotone_iff_flat)

**Model choice**  [`BeliefRevision.revise`](../PhilLib/Epistemology/BeliefRevision.lean#L114) · **Carrier**  `Bool → Bool → Nat`

Flatness and injectivity clash because the Boolean domain supplies two worlds. Both revision policies coexist on a singleton.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L221) · A singleton permits a flat, decisive and monotone ranking at once.

<a id="implicit-phillibbeliefrevisionsuperexpansion"></a>

### Implies · `BeliefRevision.superexpansion`

[Original proof](../PhilLib/Epistemology/BeliefRevision.lean#L135) · [Diagram](Graph.html#PhilLib.BeliefRevision.superexpansion) · [Attribution](Derivations.md#origin-phillibbeliefrevisionranked_success)

**Definition**  [`BeliefRevision.expand`](../PhilLib/Epistemology/BeliefRevision.lean#L23) · **Carrier**  `W`

A selected world satisfying the added condition stays minimal in the smaller set. Reversing this step needs an old minimum satisfying that condition.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L201) · A nonempty refined input can select a new minimum when every earlier minimum was removed.

<a id="implicit-phillibcausalknowledgeappropriate_bare"></a>

### Implies · `CausalKnowledge.appropriate_bare`

[Original proof](../PhilLib/Epistemology/CausalKnowledge.lean#L95) · [Diagram](Graph.html#PhilLib.CausalKnowledge.appropriate_bare) · [Attribution](Derivations.md#origin-phillibcausalknowledgefrom_fact)

**Definition**  [`CausalKnowledge.Link`](../PhilLib/Epistemology/CausalKnowledge.lean#L74) · **Carrier**  `PhilLib.CausalKnowledge.History E`

Eligibility and inferential checks only filter genuine causal edges. Removing the inferential label preserves bare connectivity while changing appropriateness.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L245) · Removing the inferential classification lets a chain pass without reconstruction or warrant.

<a id="implicit-phillibcausalknowledgeappropriate_strict"></a>

### Strict · `CausalKnowledge.appropriate_strict`

[Original proof](../PhilLib/Epistemology/CausalKnowledge.lean#L174) · [Diagram](Graph.html#PhilLib.CausalKnowledge.appropriate_strict) · [Attribution](Derivations.md#origin-phillibcausalknowledgeprediction_fork)

**Model choice**  [`CausalKnowledge.report`](../PhilLib/Epistemology/CausalKnowledge.lean#L121) · **Carrier**  `PhilLib.CausalKnowledge.History PhilLib.CausalKnowledge.Event`

The gap uses an existing causal chain with defective inferential credentials. A noninferential reading of the same chain passes the local test.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L245) · Removing the inferential classification lets a chain pass without reconstruction or warrant.

<a id="implicit-phillibcausalknowledgedirected_strict"></a>

### Strict · `CausalKnowledge.directed_strict`

[Original proof](../PhilLib/Epistemology/CausalKnowledge.lean#L168) · [Diagram](Graph.html#PhilLib.CausalKnowledge.directed_strict) · [Attribution](Derivations.md#origin-phillibcausalknowledgeprediction_fork)

**Model choice**  [`CausalKnowledge.prediction`](../PhilLib/Epistemology/CausalKnowledge.lean#L153) · **Carrier**  `PhilLib.CausalKnowledge.History PhilLib.CausalKnowledge.Event`

A fork with no edge leaving the fact witnesses strictness. An added eligible shortcut restores a directed explanation without removing the fork.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L239) · Keeping the common cause while adding a direct eligible edge restores the stronger verdict.

<a id="implicit-phillibcausalknowledgefrom_fact"></a>

### Implies · `CausalKnowledge.from_fact`

[Original proof](../PhilLib/Epistemology/CausalKnowledge.lean#L91) · [Diagram](Graph.html#PhilLib.CausalKnowledge.from_fact) · [Attribution](Derivations.md#origin-phillibcausalknowledgefrom_fact)

**Definition**  [`CausalKnowledge.Connected`](../PhilLib/Epistemology/CausalKnowledge.lean#L44) · **Carrier**  `PhilLib.CausalKnowledge.History E`

A directed path supplies the first disjunct. A common cause can certify the second without any causal path out of the fact.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L239) · Keeping the common cause while adding a direct eligible edge restores the stronger verdict.

<a id="implicit-phillibcausalknowledgereport_iff"></a>

### Equivalent · `CausalKnowledge.report_iff`

[Original proof](../PhilLib/Epistemology/CausalKnowledge.lean#L137) · [Diagram](Graph.html#PhilLib.CausalKnowledge.report_iff) · [Attribution](Derivations.md#origin-phillibcausalknowledgereport_bare)

**Model choice**  [`CausalKnowledge.report`](../PhilLib/Epistemology/CausalKnowledge.lean#L121) · **Carrier**  `Prop × Prop`

Every route to formation in this report ends with an inferential step. Relabeling that step removes the need for both reconstruction and warrant.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L245) · Removing the inferential classification lets a chain pass without reconstruction or warrant.

<a id="implicit-phillibcoherencecoherence_strict"></a>

### Strict · `Coherence.coherence_strict`

[Original proof](../PhilLib/Epistemology/Coherence.lean#L110) · [Diagram](Graph.html#PhilLib.Coherence.coherence_strict) · [Attribution](Derivations.md#origin-phillibcoherencetriple_coherent)

**Definition**  [`Coherence.Deductive`](../PhilLib/Epistemology/Coherence.lean#L29) · **Carrier**  `PhilLib.Coherence.Claim → PhilLib.Intension PhilLib.Coherence.State`

The weakened triple admits a joint realization but loses reconstruction after deletion. Duplicating the missing content instead would restore local support.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L285) · Two occurrences of the same contingent content count as mutual support.

<a id="implicit-phillibcoherencedeletion_iff"></a>

### Equivalent · `Coherence.deletion_iff`

[Original proof](../PhilLib/Epistemology/Coherence.lean#L36) · [Diagram](Graph.html#PhilLib.Coherence.deletion_iff) · [Attribution](Derivations.md#origin-phillibcoherencedeletion_iff)

**Definition**  [`Coherence.Redundant`](../PhilLib/Epistemology/Coherence.lean#L33) · **Carrier**  `I → PhilLib.Intension W`

Deletion equality reinstates the removed claim, but redundant contradictions can have empty extensions throughout. The consistency conjunct excludes them.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L277) · Every deletion still leaves a contradiction, so redundancy alone admits inconsistency.

<a id="implicit-phillibcoherencerival_systems"></a>

### Conflict · `Coherence.rival_systems`

[Original proof](../PhilLib/Epistemology/Coherence.lean#L121) · [Diagram](Graph.html#PhilLib.Coherence.rival_systems) · [Attribution](Derivations.md#origin-phillibcoherencerival_systems)

**Model choice**  [`Coherence.triple`](../PhilLib/Epistemology/Coherence.lean#L69) · **Carrier**  `PhilLib.Coherence.State`

Acceptance requires one world satisfying both systems in full. Separate realizations coexist and dropping all but a shared logical consequence avoids the clash.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L290) · The rivals share a substantive consequence even though they cannot both be accepted.

<a id="implicit-phillibcoherencesingle_strict"></a>

### Strict · `Coherence.single_strict`

[Original proof](../PhilLib/Epistemology/Coherence.lean#L95) · [Diagram](Graph.html#PhilLib.Coherence.single_strict) · [Attribution](Derivations.md#origin-phillibcoherencetriple_coherent)

**Model choice**  [`Coherence.triple`](../PhilLib/Epistemology/Coherence.lean#L69) · **Carrier**  `PhilLib.Coherence.Claim → PhilLib.Intension PhilLib.Coherence.State`

The conjunction in the triple needs both other claims together. Repeated copies of one claim supply single support by index alone.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L285) · Two occurrences of the same contingent content count as mutual support.

<a id="implicit-phillibcoherencesingle_suffices"></a>

### Implies · `Coherence.single_suffices`

[Original proof](../PhilLib/Epistemology/Coherence.lean#L54) · [Diagram](Graph.html#PhilLib.Coherence.single_suffices) · [Attribution](Derivations.md#origin-phillibcoherencedeletion_iff)

**Definition**  [`Coherence.SingleSupport`](../PhilLib/Epistemology/Coherence.lean#L50) · **Carrier**  `I → PhilLib.Intension W`

The supporting index must survive deletion. A different index suffices even if it simply repeats the same content.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L285) · Two occurrences of the same contingent content count as mutual support.

<a id="implicit-phillibcredenceatomic_iff"></a>

### Equivalent · `Credence.atomic_iff`

[Original proof](../PhilLib/Epistemology/Credence.lean#L193) · [Diagram](Graph.html#PhilLib.Credence.atomic_iff) · [Attribution](Derivations.md#origin-phillibcredencedecomposition)

**Structure field**  [`Credence.Space`](../PhilLib/Epistemology/Credence.lean#L21) · **Carrier**  `PhilLib.Credence.Book W`

The forward decomposition counts each singleton exactly once. Enumerating a positive atom twice inflates the mass of a perfectly coherent event.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L309) · Double counting an atom breaks the sum formula for a coherent point mass.

<a id="implicit-phillibcredencedutch_iff"></a>

### Equivalent · `Credence.dutch_iff`

[Original proof](../PhilLib/Epistemology/DutchBook.lean#L159) · [Diagram](Graph.html#PhilLib.Credence.dutch_iff) · [Attribution](Derivations.md#origin-phillibcredencedutch_iff)

**Definition**  [`Credence.NoBook`](../PhilLib/Epistemology/DutchBook.lean#L34) · **Carrier**  `PhilLib.Credence.Book W`

Finite atomic averaging rules out uniform loss from coherent prices. Recovering coherence from the trading test still needs two-sided positions.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L315) · Every purchase at zero price is lossless, yet selling certainty for zero incurs sure loss.

<a id="implicit-phillibcredencenobook_coherent"></a>

### Implies · `Credence.noBook_coherent`

[Original proof](../PhilLib/Epistemology/DutchBook.lean#L56) · [Diagram](Graph.html#PhilLib.Credence.noBook_coherent) · [Attribution](Derivations.md#origin-phillibcredencesame_price)

**Definition**  [`Credence.NoBook`](../PhilLib/Epistemology/DutchBook.lean#L34) · **Carrier**  `PhilLib.Credence.Book W`

Sufficiently rich buy and sell lists permit exploiting an underpriced guaranteed payout by taking the opposite side. Buyers alone need not face any loss.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L315) · Every purchase at zero price is lossless, yet selling certainty for zero incurs sure loss.

<a id="implicit-phillibcredenceposterior_iff"></a>

### Equivalent · `Credence.posterior_iff`

[Original proof](../PhilLib/Epistemology/Conditionalization.lean#L169) · [Diagram](Graph.html#PhilLib.Credence.posterior_iff) · [Attribution](Derivations.md#origin-phillibcredencejoint_mass)

**Structure field**  [`Agreement.Prior`](../PhilLib/Epistemology/Agreement.lean#L19) · **Carrier**  `PhilLib.Agreement.Rate`

Full support and a reflexive cell secure a positive conditioning denominator. A coherent quote alone can assign zero to a nonempty observation.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L301) · News can be certain while a nonempty subevent cannot serve as the next observation.

<a id="implicit-phillibcredenceupdate_strict"></a>

### Strict · `Credence.update_strict`

[Original proof](../PhilLib/Epistemology/Conditionalization.lean#L198) · [Diagram](Graph.html#PhilLib.Credence.update_strict) · [Attribution](Derivations.md#origin-phillibcredenceupdate_strict)

**Model choice**  [`Credence.news`](../PhilLib/Epistemology/Conditionalization.lean#L191) · **Carrier**  `PhilLib.Credence.Book (Option Bool)`

The news retains two atoms whose prior ratio updating must preserve. Redistributing mass to one still gives coherent certainty but can make the other impossible to condition on.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L301) · News can be certain while a nonempty subevent cannot serve as the next observation.

<a id="implicit-phillibcredenceweak_strict"></a>

### Strict · `Credence.weak_strict`

[Original proof](../PhilLib/Epistemology/DutchBook.lean#L193) · [Diagram](Graph.html#PhilLib.Credence.weak_strict) · [Attribution](Derivations.md#origin-phillibcredenceweak_iff)

**Definition**  [`Credence.Regular`](../PhilLib/Epistemology/DutchBook.lean#L168) · **Carrier**  `PhilLib.Credence.Book (Option Bool)`

A null state permits selling a ticket for zero with a possible loss and no gain. Only the weak loss criterion detects the loss confined to that state.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L328) · Selling the null singleton ties off that state but loses strictly on it.

<a id="implicit-phillibepistemologybeliefscopelower_box"></a>

### Equivalent · `Epistemology.BeliefScope.lower_box`

[Original proof](../PhilLib/Epistemology/BeliefScope.lean#L33) · [Diagram](Graph.html#PhilLib.Epistemology.BeliefScope.lower_box) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopelower_box)

**Definition**  [`Epistemology.BeliefScope.lower`](../PhilLib/Epistemology/BeliefScope.lean#L24) · **Carrier**  `W`

Adding the actual point explicitly enforces truth even if belief accessibility is empty. Reflexivity makes that extra check redundant.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L230) · An empty belief relation validates even falsehood until the actual edge is added.

<a id="implicit-phillibepistemologyfitchscopebits_strict"></a>

### Strict · `Epistemology.FitchScope.bits_strict`

[Original proof](../PhilLib/Epistemology/FitchScope.lean#L78) · [Diagram](Graph.html#PhilLib.Epistemology.FitchScope.bits_strict) · [Attribution](Derivations.md#origin-phillibepistemologyfitchscopebits_strict)

**Model choice**  [`Epistemology.FitchScope.Bits`](../PhilLib/Epistemology/FitchScope.lean#L66) · **Carrier**  `PhilLib.Epistemology.Record Bool Unit (Bool × Bool)`

Enabled sensors jointly cover both atomic reports but miss their conjunction individually. Admitting the joint truth changes the verdict.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L364) · Two sensors cover the bits one by one but neither knows the joint truth.

<a id="implicit-phillibepistemologyfitchscopedistribute"></a>

### Implies · `Epistemology.FitchScope.distribute`

[Original proof](../PhilLib/Epistemology/FitchScope.lean#L25) · [Diagram](Graph.html#PhilLib.Epistemology.FitchScope.distribute) · [Attribution](Derivations.md#origin-phillibepistemologyfitchscopedistribute)

**Definition**  [`Epistemology.FitchScope.CommonGap`](../PhilLib/Epistemology/FitchScope.lean#L17) · **Carrier**  `PhilLib.Epistemology.Record A T W`

One missed proposition can be reused at every date with no closure rule. Separate misses need not furnish the same bit.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L364) · Two sensors cover the bits one by one but neither knows the joint truth.

<a id="implicit-phillibepistemologyfitchscopefull_iff"></a>

### Equivalent · `Epistemology.FitchScope.full_iff`

[Original proof](../PhilLib/Epistemology/FitchScope.lean#L50) · [Diagram](Graph.html#PhilLib.Epistemology.FitchScope.full_iff) · [Attribution](Derivations.md#origin-phillibepistemologyfitchscopedistribute)

**Structure field**  [`Epistemology.Record`](../PhilLib/Epistemology/Learning.lean#L127) · **Carrier**  `PhilLib.Epistemology.Record A T W`

The single-history truth entails every truth there. Conjunct elimination and extensionality let each separate gap rule out knowledge of that history.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L364) · Two sensors cover the bits one by one but neither knows the joint truth.

<a id="implicit-phillibepistemologyfitchscopeseparate_fitch"></a>

### Implies · `Epistemology.FitchScope.separate_fitch`

[Original proof](../PhilLib/Epistemology/FitchScope.lean#L60) · [Diagram](Graph.html#PhilLib.Epistemology.FitchScope.separate_fitch) · [Attribution](Derivations.md#origin-phillibepistemologyfitchscopedistribute)

**Structure field**  [`Epistemology.Record`](../PhilLib/Epistemology/Learning.lean#L127) · **Carrier**  `W`

The all-history vocabulary supplies one common gap and admits its conjunction with ignorance. Restricting tests to individual bits obstructs the first step.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L364) · Two sensors cover the bits one by one but neither knows the joint truth.

<a id="implicit-phillibepistemologyframescopeinclusion"></a>

### Implies · `Epistemology.FrameScope.inclusion`

[Original proof](../PhilLib/Epistemology/FrameScope.lean#L19) · [Diagram](Graph.html#PhilLib.Epistemology.FrameScope.inclusion) · [Attribution](Derivations.md#origin-phillibepistemologyframescopeinclusion)

**Definition**  [`Epistemology.KD45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L20) · **Carrier**  `PhilLib.Relation W`

Reflexive access supplies a successor and symmetry with transitivity supplies Euclideanness. On one point even seriality alone suffices for the converse.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L376) · On a singleton seriality already forces all the S5 conditions.

<a id="implicit-phillibepistemologydated_strict"></a>

### Strict · `Epistemology.dated_strict`

[Original proof](../PhilLib/Epistemology/Learning.lean#L169) · [Diagram](Graph.html#PhilLib.Epistemology.dated_strict) · [Attribution](Derivations.md#origin-phillibepistemologyever_sound)

**Model choice**  [`Epistemology.later`](../PhilLib/Epistemology/Learning.lean#L159) · **Carrier**  `PhilLib.Epistemology.Record Unit Bool Bool`

An earlier gap may disappear when the later operator becomes identity. That possibility relies on assessing ignorance at one date rather than across the record.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L439) · The same truth missed now enters the pooled record at the second date.

<a id="implicit-phillibepistemologyfitch_histories"></a>

### Implies · `Epistemology.fitch_histories`

[Original proof](../PhilLib/Epistemology/Learning.lean#L150) · [Diagram](Graph.html#PhilLib.Epistemology.fitch_histories) · [Attribution](Derivations.md#origin-phillibepistemologyever_sound)

**Structure field**  [`Epistemology.Record`](../PhilLib/Epistemology/Learning.lean#L127) · **Carrier**  `W`

The same truth must escape every observer at every date. Existential pooling still distributes knowledge of a conjunction to each conjunct without combining separate reports.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L439) · The same truth missed now enters the pooled record at the second date.

<a id="implicit-phillibepistemologyford_strict"></a>

### Strict · `Epistemology.ford_strict`

[Original proof](../PhilLib/Epistemology/Closure.lean#L51) · [Diagram](Graph.html#PhilLib.Epistemology.ford_strict) · [Attribution](Derivations.md#origin-phillibepistemologyrelevant_iff_covered)

**Model choice**  [`Epistemology.Relevant`](../PhilLib/Epistemology/Closure.lean#L27) · **Carrier**  `PhilLib.Intension PhilLib.Gettier.Ford.World`

Relevance tests a possibility outside truth, belief and normal support in the Ford case. Restricting relevance to covered worlds makes JTB sufficient.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L256) · Keep the entire belief and support structure but admit only actual and normal alternatives.

<a id="implicit-phillibepistemologyignorance_iff_reflexive"></a>

### Equivalent · `Epistemology.ignorance_iff_reflexive`

[Original proof](../PhilLib/Epistemology/Learning.lean#L104) · [Diagram](Graph.html#PhilLib.Epistemology.ignorance_iff_reflexive) · [Attribution](Derivations.md#origin-phillibepistemologyignorance_implies_unknowable)

**Definition**  [`Epistemology.UnknowableTruth`](../PhilLib/Epistemology/Learning.lean#L89) · **Carrier**  `PhilLib.Relation W`

Identity knowledge exposes the need for a possible return to actuality. With no accessible history even a known truth can be impossible to know elsewhere.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L434) · Empty modal access turns known truth into an unknowable truth in the possibility test.

<a id="implicit-phillibepistemologys4_kd45_independent"></a>

### Independent · `Epistemology.s4_kd45_independent`

[Original proof](../PhilLib/Epistemology/KnowledgeBelief.lean#L99) · [Diagram](Graph.html#PhilLib.Epistemology.s4_kd45_independent) · [Attribution](Derivations.md#origin-phillibepistemologybiased_kd45)

**Model choice**  [`Epistemology.biased`](../PhilLib/Epistemology/KnowledgeBelief.lean#L76) · **Carrier**  `PhilLib.Relation Bool`

The biased relation needs another world to supply successors without a self-edge. On a singleton this side of independence vanishes.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L376) · On a singleton seriality already forces all the S5 conditions.

<a id="implicit-phillibepistemologys5_iff_factive_kd45"></a>

### Equivalent · `Epistemology.s5_iff_factive_kd45`

[Original proof](../PhilLib/Epistemology/KnowledgeBelief.lean#L66) · [Diagram](Graph.html#PhilLib.Epistemology.s5_iff_factive_kd45) · [Attribution](Derivations.md#origin-phillibepistemologycollapse_iff)

**Definition**  [`Epistemology.KD45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L20) · **Carrier**  `PhilLib.Relation W`

Factivity rules out a missing self-edge. Euclideanness then supplies symmetry and the remaining seriality requirement is automatic.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L376) · On a singleton seriality already forces all the S5 conditions.

<a id="implicit-phillibepistemologytracking_closure_conflict"></a>

### Conflict · `Epistemology.tracking_closure_conflict`

[Original proof](../PhilLib/Epistemology/Closure.lean#L58) · [Diagram](Graph.html#PhilLib.Epistemology.tracking_closure_conflict) · [Attribution](Derivations.md#origin-phillibepistemologytracking_closure_conflict)

**Definition**  [`Epistemology.Closed`](../PhilLib/Epistemology/Closure.lean#L23) · **Carrier**  `PhilLib.Epistemology.Analysis PhilLib.Tracking.Zoo.World`

Equivalence on all propositions transfers closure to the zoo analysis. Correcting the observation map everywhere restores closure with the ranking unchanged.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L267) · A transparent observer tracks every actual truth, so modus ponens is preserved.

<a id="implicit-phillibevidencebase_conflict"></a>

### Conflict · `Evidence.base_conflict`

[Original proof](../PhilLib/Epistemology/EvidenceBase.lean#L48) · [Diagram](Graph.html#PhilLib.Evidence.base_conflict) · [Attribution](Derivations.md#origin-phillibevidencebase_iff)

**Model choice**  [`Evidence.Twins`](../PhilLib/Epistemology/Evidence.lean#L82) · **Carrier**  `PhilLib.Evidence.Profile Bool Unit Unit`

The constant description permits good and bad cases to count as duplicates. Recording knowledge itself splits the pair without changing either verdict.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L345) · Enriching the description separates the very pair supplying the original twin witness.

<a id="implicit-phillibevidencebased_iff"></a>

### Equivalent · `Evidence.based_iff`

[Original proof](../PhilLib/Epistemology/Basing.lean#L34) · [Diagram](Graph.html#PhilLib.Evidence.based_iff) · [Attribution](Derivations.md#origin-phillibevidencebased_iff)

**Definition**  [`Evidence.Based`](../PhilLib/Epistemology/Basing.lean#L29) · **Carrier**  `X → P → Prop`

The always-accept standard exposes the whole held-and-proper condition. An always-reject standard hides every difference of basis.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L176) · Holding the basing difference fixed, a rejecting standard masks it.

<a id="implicit-phillibevidencebasing_separates"></a>

### Separates · `Evidence.basing_separates`

[Original proof](../PhilLib/Epistemology/Basing.lean#L48) · [Diagram](Graph.html#PhilLib.Evidence.basing_separates) · [Attribution](Derivations.md#origin-phillibevidencebased_iff)

**Model choice**  [`Evidence.Based`](../PhilLib/Epistemology/Basing.lean#L29) · **Carrier**  `Bool → Unit → Prop`

Identical evidence and belief leave the proper basis unconstrained. Removing acceptance of the belief from the standard blocks this particular separation.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L176) · Holding the basing difference fixed, a rejecting standard masks it.

<a id="implicit-phillibevidenceidentity_iff"></a>

### Equivalent · `Evidence.identity_iff`

[Original proof](../PhilLib/Epistemology/Evidence.lean#L64) · [Diagram](Graph.html#PhilLib.Evidence.identity_iff) · [Attribution](Derivations.md#origin-phillibevidenceidentity_iff)

**Definition**  [`Evidence.EvidenceIsKnowledge`](../PhilLib/Epistemology/Evidence.lean#L36) · **Carrier**  `PhilLib.Evidence.Profile X P M`

Pointwise equality demands both bounds. An empty evidence set respects the upper bound even when it omits actual knowledge.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L339) · Empty evidence is factive and knowledge-bounded but omits a known truth.

<a id="implicit-phillibevidenceno_twins"></a>

### Implies · `Evidence.no_twins`

[Original proof](../PhilLib/Epistemology/EvidenceBase.lean#L41) · [Diagram](Graph.html#PhilLib.Evidence.no_twins) · [Attribution](Derivations.md#origin-phillibevidencebase_iff)

**Structure field**  [`Evidence.Profile`](../PhilLib/Epistemology/Evidence.lean#L20) · **Carrier**  `PhilLib.Evidence.Profile X P M`

Transferring knowledge across mental duplicates creates a contradiction only because the transferred knowledge must be true at the second case.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L345) · Enriching the description separates the very pair supplying the original twin witness.

<a id="implicit-phillibevidenceonly_factive"></a>

### Implies · `Evidence.only_factive`

[Original proof](../PhilLib/Epistemology/Evidence.lean#L70) · [Diagram](Graph.html#PhilLib.Evidence.only_factive) · [Attribution](Derivations.md#origin-phillibevidenceidentity_iff)

**Structure field**  [`Evidence.Profile`](../PhilLib/Epistemology/Evidence.lean#L20) · **Carrier**  `PhilLib.Evidence.Profile X P M`

Knowledge factivity carries the upper bound to evidence truth even for empty evidence. No inclusion of known truths follows.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L339) · Empty evidence is factive and knowledge-bounded but omits a known truth.

<a id="implicit-phillibevidencestandard_iff"></a>

### Equivalent · `Evidence.standard_iff`

[Original proof](../PhilLib/Epistemology/Basing.lean#L17) · [Diagram](Graph.html#PhilLib.Evidence.standard_iff) · [Attribution](Derivations.md#origin-phillibevidencestandard_iff)

**Definition**  [`Evidence.Evidentialist`](../PhilLib/Epistemology/Evidence.lean#L45) · **Carrier**  `X → P → Prop`

A common standard need only assign verdicts to realized evidence sets. Even a constant standard can respect evidence agreement while the underlying evidence varies between mental duplicates.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L166) · A constant fit rule transfers to mental duplicates even with varying evidence.

<a id="implicit-phillibevidencetransfer_iff"></a>

### Equivalent · `Evidence.transfer_iff`

[Original proof](../PhilLib/Epistemology/Basing.lean#L23) · [Diagram](Graph.html#PhilLib.Evidence.transfer_iff) · [Attribution](Derivations.md#origin-phillibevidencestandard_iff)

**Definition**  [`Evidence.InternalEvidence`](../PhilLib/Epistemology/Evidence.lean#L42) · **Carrier**  `PhilLib.Evidence.Profile X P M`

Recovering the mental dependence of evidence requires transfer for all standards including the evidence map itself. One constant standard hides variation.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L166) · A constant fit rule transfers to mental duplicates even with varying evidence.

<a id="implicit-phillibfalselemmasbarncue_reduction"></a>

### Equivalent · `FalseLemmas.Barn.cue_reduction`

[Original proof](../PhilLib/Epistemology/FalseLemmas.lean#L358) · [Diagram](Graph.html#PhilLib.FalseLemmas.Barn.cue_reduction) · [Attribution](Derivations.md#origin-phillibfalselemmasbarncue_reduction)

**Structure field**  [`FalseLemmas.Barn.Sight`](../PhilLib/Epistemology/FalseLemmas.lean#L340) · **Carrier**  `PhilLib.FalseLemmas.Barn.Sight P C`

The older episode fixes a successful affirmative response. Merely excluding a matching facade does not ensure it. A subject who never reports a barn passes the old test with risk switched off but fails discrimination.

- [Lean test](../PhilLibTest/CaseAssumptions.lean#L17) · A successful response at the barn is needed even if no facade is relevant.

<a id="implicit-phillibfalselemmascitiesselective_strict"></a>

### Strict · `FalseLemmas.Cities.selective_strict`

[Original proof](../PhilLib/Epistemology/FalseLemmas.lean#L274) · [Diagram](Graph.html#PhilLib.FalseLemmas.Cities.selective_strict) · [Attribution](Derivations.md#origin-phillibfalselemmasleast_basis)

**Definition**  [`FalseLemmas.SupportsSteps`](../PhilLib/Epistemology/FalseLemmas.lean#L182) · **Carrier**  `PhilLib.Epistemology.Analysis PhilLib.FalseLemmas.Cities.World`

The comparison fixes a justified ownership belief in both positions. A model can add the residual city disjunction and still omit a tautology. What matters is transfer along every entailment of that basis, a demand stronger even than taking all four city steps.

- [Lean test](../PhilLibTest/CaseAssumptions.lean#L26) · Even taking all four city steps need not imply closure under every consequence.

<a id="implicit-phillibfalselemmasaugmentation_strict"></a>

### Strict · `FalseLemmas.augmentation_strict`

[Original proof](../PhilLib/Epistemology/FalseLemmas.lean#L156) · [Diagram](Graph.html#PhilLib.FalseLemmas.augmentation_strict) · [Attribution](Derivations.md#origin-phillibfalselemmasaugmentation_strict)

**Structure field**  [`FalseLemmas.Episode`](../PhilLib/Epistemology/FalseLemmas.lean#L17) · **Carrier**  `PhilLib.FalseLemmas.Episode`

The target and its modal support do not determine which lemmas were used. Clearing the usage record makes cleanliness vacuous even in the job case.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L355) · Deleting the usage record changes the no-false-lemma verdict while leaving JTB intact.

<a id="implicit-phillibinferencereliabilityperfect_strict"></a>

### Strict · `InferenceReliability.perfect_strict`

[Original proof](../PhilLib/Epistemology/InferentialReliability.lean#L97) · [Diagram](Graph.html#PhilLib.InferenceReliability.perfect_strict) · [Attribution](Derivations.md#origin-phillibinferencereliabilitysupported_strict)

**Structure field**  [`InferenceReliability.Inference`](../PhilLib/Epistemology/InferentialReliability.lean#L23) · **Carrier**  `PhilLib.InferenceReliability.Inference`

A perfect pooled score leaves no erroneous eligible case. At the ordinary cutoff three successes outside the eligible subset can conceal its failure.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L386) · Three ineligible successes hide the only eligible error, while warrant can fail even at perfection.

<a id="implicit-phillibinferencereliabilitysupported_strict"></a>

### Strict · `InferenceReliability.supported_strict`

[Original proof](../PhilLib/Epistemology/InferentialReliability.lean#L91) · [Diagram](Graph.html#PhilLib.InferenceReliability.supported_strict) · [Attribution](Derivations.md#origin-phillibinferencereliabilitysupported_strict)

**Definition**  [`InferenceReliability.Supported`](../PhilLib/Epistemology/InferentialReliability.lean#L40) · **Carrier**  `PhilLib.InferenceReliability.Inference`

The actual premise warrant flag is independent of accuracy among good-input trials. Even a perfectly successful sample can lack it.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L386) · Three ineligible successes hide the only eligible error, while warrant can fail even at perfection.

<a id="implicit-phillibmethodtrackingconstant_iff"></a>

### Equivalent · `MethodTracking.constant_iff`

[Original proof](../PhilLib/Epistemology/MethodTracking.lean#L46) · [Diagram](Graph.html#PhilLib.MethodTracking.constant_iff) · [Attribution](Derivations.md#origin-phillibmethodtrackingconstant_iff)

**Definition**  [`MethodTracking.constant`](../PhilLib/Epistemology/MethodTracking.lean#L43) · **Carrier**  `PhilLib.Intension W`

Constant method use leaves both closest-world searches unchanged. Excluding a single nearer error can change which world tests sensitivity.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L449) · A nearby error is excluded by method use. The first same-method error lies beyond radius one.

<a id="implicit-phillibmethodtrackingindependent"></a>

### Independent · `MethodTracking.independent`

[Original proof](../PhilLib/Epistemology/MethodTracking.lean#L119) · [Diagram](Graph.html#PhilLib.MethodTracking.independent) · [Attribution](Derivations.md#origin-phillibmethodtrackingconstant_iff)

**Model choice**  [`MethodTracking.switch`](../PhilLib/Epistemology/MethodTracking.lean#L65) · **Carrier**  `PhilLib.MethodTracking.Episode (Option Bool)`

The nearest falsifier and nearest same-method falsifier can yield different beliefs. Independent response settings permit opposite verdicts in either direction.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L449) · A nearby error is excluded by method use. The first same-method error lies beyond radius one.

<a id="implicit-phillibmethodtrackingsafeguard"></a>

### Implies · `MethodTracking.safeguard`

[Original proof](../PhilLib/Epistemology/MethodTracking.lean#L57) · [Diagram](Graph.html#PhilLib.MethodTracking.safeguard) · [Attribution](Derivations.md#origin-phillibmethodtrackingsafety)

**Definition**  [`MethodTracking.Detects`](../PhilLib/Epistemology/MethodTracking.lean#L25) · **Carrier**  `PhilLib.Intension W`

A same-method falsifier in range bounds the rank of every selected falsifier. Radius-limited safety can hold while detection fails beyond that range.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L449) · A nearby error is excluded by method use. The first same-method error lies beyond radius one.

<a id="implicit-phillibmethodtrackingsafety"></a>

### Implies · `MethodTracking.safety`

[Original proof](../PhilLib/Epistemology/MethodTracking.lean#L51) · [Diagram](Graph.html#PhilLib.MethodTracking.safety) · [Attribution](Derivations.md#origin-phillibmethodtrackingsafety)

**Definition**  [`MethodTracking.SafeBy`](../PhilLib/Epistemology/MethodTracking.lean#L39) · **Carrier**  `PhilLib.Intension W`

Holding the radius fixed restricts the error search to uses of the method. Restoring the excluded nearby case defeats ordinary safety.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L449) · A nearby error is excluded by method use. The first same-method error lies beyond radius one.

<a id="implicit-phillibmethodtrackingsafety_strict"></a>

### Strict · `MethodTracking.safety_strict`

[Original proof](../PhilLib/Epistemology/MethodTracking.lean#L128) · [Diagram](Graph.html#PhilLib.MethodTracking.safety_strict) · [Attribution](Derivations.md#origin-phillibmethodtrackingsafety)

**Model choice**  [`MethodTracking.switch`](../PhilLib/Epistemology/MethodTracking.lean#L65) · **Carrier**  `PhilLib.Intension (Option Bool)`

The excluded error is inside radius two and a same-method falsifier remains in range. Reducing the radius may instead leave no method-relative error test.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L449) · A nearby error is excluded by method use. The first same-method error lies beyond radius one.

<a id="implicit-phillibpublicannouncementtwoworldspersistence_strict"></a>

### Strict · `PublicAnnouncement.TwoWorlds.persistence_strict`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L194) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.TwoWorlds.persistence_strict) · [Attribution](Derivations.md#origin-phillibpublicannouncementtwoworldsinitial_s5)

**Model choice**  [`PublicAnnouncement.TwoWorlds.ignorant`](../PhilLib/Epistemology/PublicAnnouncement.lean#L179) · **Carrier**  `PhilLib.PublicAnnouncement.Sentence Bool`

Announcing ignorance alone keeps both worlds. Announcing the true fact instead removes its counterexample, so self-success gives no general persistence.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L398) · After a factual revelation the previously true Moore sentence is false, yet ignorance survives its own announcement.

<a id="implicit-phillibpublicannouncementcomposition"></a>

### Equivalent · `PublicAnnouncement.composition`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L85) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.composition) · [Attribution](Derivations.md#origin-phillibpublicannouncementreduction)

**Definition**  [`PublicAnnouncement.restrict`](../PhilLib/Epistemology/PublicAnnouncement.lean#L22) · **Carrier**  `W`

The second announcement must be evaluated on the first restricted relation. A Moore claim can already be false there even when originally true.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L398) · After a factual revelation the previously true Moore sentence is false, yet ignorance survives its own announcement.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L408) · Evaluating the second guard before the first update gives a different composite announcement.

<a id="implicit-phillibpublicannouncementkd45_unstable"></a>

### Separates · `PublicAnnouncement.kd45_unstable`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L67) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.kd45_unstable) · [Attribution](Derivations.md#origin-phillibpublicannouncementseriality_iff_reflexive)

**Model choice**  [`Epistemology.biased`](../PhilLib/Epistemology/KnowledgeBelief.lean#L76) · **Carrier**  `PhilLib.Relation Bool`

The biased agent has a successor everywhere before revision. Announcing just the false-labeled world removes its only successor at that surviving world.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L420) · A biased relation survives trivial news and passes constant Moore tests, but singleton news leaves a dead end.

<a id="implicit-phillibpublicannouncementmoore_success_iff"></a>

### Equivalent · `PublicAnnouncement.moore_success_iff`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L140) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.moore_success_iff) · [Attribution](Derivations.md#origin-phillibpublicannouncementmoore_self_refuting)

**Definition**  [`PublicAnnouncement.moore`](../PhilLib/Epistemology/PublicAnnouncement.lean#L131) · **Carrier**  `PhilLib.Intension W`

Any surviving alternative satisfies the announced factual part, eliminating the ignorance conjunct. Success therefore requires the original Moore claim to have no instances.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L398) · After a factual revelation the previously true Moore sentence is false, yet ignorance survives its own announcement.

<a id="implicit-phillibpublicannouncementpersistent_implies_successful"></a>

### Implies · `PublicAnnouncement.persistent_implies_successful`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L119) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.persistent_implies_successful) · [Attribution](Derivations.md#origin-phillibpublicannouncementpersistent_implies_successful)

**Definition**  [`PublicAnnouncement.Persistent`](../PhilLib/Epistemology/PublicAnnouncement.lean#L38) · **Carrier**  `PhilLib.PublicAnnouncement.Sentence W`

Persistence ranges over every factual restriction including the sentence's original truth set. For a Moore claim even that one restriction can destroy truth.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L398) · After a factual revelation the previously true Moore sentence is false, yet ignorance survives its own announcement.

<a id="implicit-phillibpublicannouncementreduction"></a>

### Equivalent · `PublicAnnouncement.reduction`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L76) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.reduction) · [Attribution](Derivations.md#origin-phillibpublicannouncementreduction)

**Definition**  [`PublicAnnouncement.after`](../PhilLib/Epistemology/PublicAnnouncement.lean#L31) · **Carrier**  `W`

The guard on truthful announcements and the restriction of successors to surviving points are both needed to read the outer box in the original frame.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L398) · After a factual revelation the previously true Moore sentence is false, yet ignorance survives its own announcement.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L408) · Evaluating the second guard before the first update gives a different composite announcement.

<a id="implicit-phillibpublicannouncementseriality_iff_reflexive"></a>

### Equivalent · `PublicAnnouncement.seriality_iff_reflexive`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L47) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.seriality_iff_reflexive) · [Attribution](Derivations.md#origin-phillibpublicannouncementseriality_iff_reflexive)

**Definition**  [`PublicAnnouncement.PreservesSeriality`](../PhilLib/Epistemology/PublicAnnouncement.lean#L42) · **Carrier**  `PhilLib.Relation W`

Only true announcements are tested at the source. A singleton can remove every successor of a nonreflexive point, whereas tautological news cannot.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L420) · A biased relation survives trivial news and passes constant Moore tests, but singleton news leaves a dead end.

<a id="implicit-phillibpublicannouncementstable_kd45_iff_s5"></a>

### Equivalent · `PublicAnnouncement.stable_kd45_iff_s5`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L58) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.stable_kd45_iff_s5) · [Attribution](Derivations.md#origin-phillibpublicannouncementseriality_iff_reflexive)

**Definition**  [`PublicAnnouncement.PreservesSeriality`](../PhilLib/Epistemology/PublicAnnouncement.lean#L42) · **Carrier**  `PhilLib.Relation W`

Within KD45, surviving every truthful restriction supplies the missing reflexivity. Stability under tautologies alone would leave biased belief admissible.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L420) · A biased relation survives trivial news and passes constant Moore tests, but singleton news leaves a dead end.

<a id="implicit-phillibpublicannouncementuniversal_moore_iff_collapse"></a>

### Equivalent · `PublicAnnouncement.universal_moore_iff_collapse`

[Original proof](../PhilLib/Epistemology/PublicAnnouncement.lean#L152) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.universal_moore_iff_collapse) · [Attribution](Derivations.md#origin-phillibpublicannouncementmoore_self_refuting)

**Definition**  [`PublicAnnouncement.moore`](../PhilLib/Epistemology/PublicAnnouncement.lean#L131) · **Carrier**  `PhilLib.Relation W`

To force diagonal access the vocabulary must expose distinct successors by singleton tests. Constant propositions alone leave every cross-world edge undetected.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L420) · A biased relation survives trivial news and passes constant Moore tests, but singleton news leaves a dead end.

<a id="implicit-phillibpublicannouncementwhether_strict"></a>

### Strict · `PublicAnnouncement.whether_strict`

[Original proof](../PhilLib/Epistemology/Learning.lean#L51) · [Diagram](Graph.html#PhilLib.PublicAnnouncement.whether_strict) · [Attribution](Derivations.md#origin-phillibpublicannouncementsuccess_learns)

**Definition**  [`PublicAnnouncement.LearnWhether`](../PhilLib/Epistemology/Learning.lean#L21) · **Carrier**  `PhilLib.PublicAnnouncement.Sentence Bool`

A singleton update can settle the new value by destroying the old truth. The Moore case separates settlement from learning the original positive claim.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L398) · After a factual revelation the previously true Moore sentence is false, yet ignorance survives its own announcement.

<a id="implicit-phillibregressagrippa"></a>

### Trilemma · `Regress.agrippa`

[Original proof](../PhilLib/Epistemology/Regress.lean#L166) · [Diagram](Graph.html#PhilLib.Regress.agrippa) · [Attribution](Derivations.md#origin-phillibregresscircle_repeats)

**Structure field**  [`Regress.System`](../PhilLib/Epistemology/Regress.lean#L17) · **Carrier**  `PhilLib.Regress.System`

With no basics, continuation supplies a chain. The circle satisfies the ban on fresh regress by repeating, showing why nonrepetition matters.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L466) · A repeating chain survives when freshness is dropped from infinite defense.

<a id="implicit-phillibregressfoundations_of_termination"></a>

### Implies · `Regress.foundations_of_termination`

[Original proof](../PhilLib/Epistemology/Regress.lean#L82) · [Diagram](Graph.html#PhilLib.Regress.foundations_of_termination) · [Attribution](Derivations.md#origin-phillibregresstermination_iff)

**Structure field**  [`Regress.System`](../PhilLib/Epistemology/Regress.lean#L17) · **Carrier**  `PhilLib.Regress.System`

The continuation field prevents a nonbasic dead end, allowing an unrooted claim to generate an infinite chain. One rooted branch need not terminate every route.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L473) · Restrict defense to the starting claim and it can coexist with a direct path to a basic claim.

<a id="implicit-phillibregressinfinite_no_basics"></a>

### Implies · `Regress.infinite_no_basics`

[Original proof](../PhilLib/Epistemology/Regress.lean#L181) · [Diagram](Graph.html#PhilLib.Regress.infinite_no_basics) · [Attribution](Derivations.md#origin-phillibregressinfinite_of_nonrepetition)

**Structure field**  [`Regress.System`](../PhilLib/Epistemology/Regress.lean#L17) · **Carrier**  `PhilLib.Regress.System`

Every claim must start a chain, which basic claims cannot do by terminality. A chain only from the distinguished start permits other basics.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L473) · Restrict defense to the starting claim and it can coexist with a direct path to a basic claim.

<a id="implicit-phillibregressinfinite_of_nonrepetition"></a>

### Implies · `Regress.infinite_of_nonrepetition`

[Original proof](../PhilLib/Epistemology/Regress.lean#L174) · [Diagram](Graph.html#PhilLib.Regress.infinite_of_nonrepetition) · [Attribution](Derivations.md#origin-phillibregressinfinite_of_nonrepetition)

**Structure field**  [`Regress.System`](../PhilLib/Epistemology/Regress.lean#L17) · **Carrier**  `PhilLib.Regress.System`

Without basics every challenge admits continuation. Dropping the ban on repetition then allows a cycle instead of a fresh infinite defense.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L466) · A repeating chain survives when freshness is dropped from infinite defense.

<a id="implicit-phillibregressregress_conflict"></a>

### Conflict · `Regress.regress_conflict`

[Original proof](../PhilLib/Epistemology/Regress.lean#L187) · [Diagram](Graph.html#PhilLib.Regress.regress_conflict) · [Attribution](Derivations.md#origin-phillibregressinfinite_of_nonrepetition)

**Definition**  [`Regress.InfiniteDefense`](../PhilLib/Epistemology/Regress.lean#L52) · **Carrier**  `PhilLib.Regress.System`

Universal infinite defense excludes basic claims, while a rooted start needs one. A fresh chain only from the start can coexist with a rooted route there.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L473) · Restrict defense to the starting claim and it can coexist with a direct path to a basic claim.

<a id="implicit-phillibregresstermination_iff"></a>

### Equivalent · `Regress.termination_iff`

[Original proof](../PhilLib/Epistemology/Regress.lean#L76) · [Diagram](Graph.html#PhilLib.Regress.termination_iff) · [Attribution](Derivations.md#origin-phillibregresstermination_iff)

**Definition**  [`Regress.Chain`](../PhilLib/Epistemology/Regress.lean#L26) · **Carrier**  `PhilLib.Regress.System`

Freshness and its negation partition possible infinite chains. A cycle supplies an infinite defense sequence even when no fresh sequence is possible.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L466) · A repeating chain survives when freshness is dropped from infinite defense.

<a id="implicit-phillibregresstermination_strict"></a>

### Strict · `Regress.termination_strict`

[Original proof](../PhilLib/Epistemology/Regress.lean#L114) · [Diagram](Graph.html#PhilLib.Regress.termination_strict) · [Attribution](Derivations.md#origin-phillibregresstermination_iff)

**Model choice**  [`Regress.branching`](../PhilLib/Epistemology/Regress.lean#L105) · **Carrier**  `PhilLib.Regress.System`

An available basic reason for each positive claim coexists with a distinct route through ever larger claims. Existence of a foundation leaves route choice open.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L473) · Restrict defense to the starting claim and it can coexist with a direct path to a basic claim.

<a id="implicit-phillibreliabilitydemon_conflict"></a>

### Conflict · `Reliability.demon_conflict`

[Original proof](../PhilLib/Epistemology/Reliability.lean#L142) · [Diagram](Graph.html#PhilLib.Reliability.demon_conflict) · [Attribution](Derivations.md#origin-phillibreliabilitydemon_conflict)

**Model choice**  [`Reliability.environment`](../PhilLib/Epistemology/Reliability.lean#L138) · **Carrier**  `Bool → Prop`

A constant internal description identifies the accurate and deceptive environments. Including the environment in that description permits the reliability verdict to supervene.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L485) · Recording which environment obtains makes the reliability verdict internal to that enriched base.

<a id="implicit-phillibreliabilitydivergence_iff"></a>

### Equivalent · `Reliability.divergence_iff`

[Original proof](../PhilLib/Epistemology/Reliability.lean#L87) · [Diagram](Graph.html#PhilLib.Reliability.divergence_iff) · [Attribution](Derivations.md#origin-phillibreliabilitydivergence_iff)

**Definition**  [`Reliability.Diverges`](../PhilLib/Epistemology/Reliability.lean#L83) · **Carrier**  `X → Prop`

A failed supervenience law yields an oriented pair by classical case analysis on verdicts. A base distinguishing the two environments prevents that pair.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L485) · Recording which environment obtains makes the reliability verdict internal to that enriched base.

<a id="implicit-phillibreliabilitygenerality"></a>

### Incomparable · `Reliability.generality`

[Original proof](../PhilLib/Epistemology/Reliability.lean#L149) · [Diagram](Graph.html#PhilLib.Reliability.generality) · [Attribution](Derivations.md#origin-phillibreliabilitydemon_conflict)

**Definition**  [`Reliability.population`](../PhilLib/Epistemology/Reliability.lean#L44) · **Carrier**  `PhilLib.Reliability.Sample Bool`

Narrow and broad classifications matter only when additional tokens cross class boundaries. A sample containing just the current token fixes the same score for both.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L492) · With no other tokens even the coarsest and finest classifications agree.

**Dependency path**  `Reliability.generality` → `Reliability.score` → `Reliability.population`

<a id="implicit-phillibskepticismpaddockscrutiny_strict"></a>

### Strict · `Skepticism.Paddock.scrutiny_strict`

[Original proof](../PhilLib/Epistemology/Skepticism.lean#L141) · [Diagram](Graph.html#PhilLib.Skepticism.Paddock.scrutiny_strict) · [Attribution](Derivations.md#origin-phillibskepticismpaddockadmissible)

**Model choice**  [`Skepticism.Paddock.policy`](../PhilLib/Epistemology/Skepticism.lean#L94) · **Carrier**  `PhilLib.Intension PhilLib.Tracking.Zoo.World`

Adding a painted mule supplies a new way for the attribution to fail. Adding only a possibility already in the belief range leaves every verdict unchanged.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L500) · Adding only belief alternatives may change the relevance field but cannot sharpen the attribution.

<a id="implicit-phillibstandardsall_cutoffs_iff"></a>

### Equivalent · `Standards.all_cutoffs_iff`

[Original proof](../PhilLib/Epistemology/Standards.lean#L108) · [Diagram](Graph.html#PhilLib.Standards.all_cutoffs_iff) · [Attribution](Derivations.md#origin-phillibstandardsall_cutoffs_iff)

**Definition**  [`Standards.Stable`](../PhilLib/Epistemology/Standards.lean#L53) · **Carrier**  `PhilLib.Standards.Bridge X P M F`

For each cutoff a potentially different extension is allowed. Testing all rates detects differences that a single fixed threshold can hide.

- [Lean test](../PhilLibTest/Standards.lean#L60) · The rates one and three quarters agree at the lower cutoff and disagree at one.
- [Lean test](../PhilLibTest/Standards.lean#L25) · E = K separates the same two cases. Neither their samples nor their narrow descriptions change.

<a id="implicit-phillibstandardscompatibility_iff"></a>

### Equivalent · `Standards.compatibility_iff`

[Original proof](../PhilLib/Epistemology/Standards.lean#L85) · [Diagram](Graph.html#PhilLib.Standards.compatibility_iff) · [Attribution](Derivations.md#origin-phillibstandardsextension_iff)

**Structure field**  [`Standards.Bridge`](../PhilLib/Epistemology/Standards.lean#L26) · **Carrier**  `PhilLib.Standards.Bridge X P M F`

Only recorded samples constrain outcomes. Equal evidence must give one verdict per content across these records, while absent records impose no checks.

- [Lean test](../PhilLibTest/Standards.lean#L86) · Recording a positive token for one content leaves both choices open for the other.
- [Lean test](../PhilLibTest/Standards.lean#L25) · E = K separates the same two cases. Neither their samples nor their narrow descriptions change.
- [Lean test](../PhilLibTest/Standards.lean#L102) · Distinguishing process types splits the evidence duplicates. Pooling them restores agreement.

[Library · `Standards.extension_iff`](../PhilLib/Epistemology/Standards.lean#L66)

<a id="implicit-phillibstandardsconflict_iff"></a>

### Equivalent · `Standards.conflict_iff`

[Original proof](../PhilLib/Epistemology/Standards.lean#L92) · [Diagram](Graph.html#PhilLib.Standards.conflict_iff) · [Attribution](Derivations.md#origin-phillibstandardsextension_iff)

**Definition**  [`Standards.Clash`](../PhilLib/Epistemology/Standards.lean#L48) · **Carrier**  `PhilLib.Standards.Bridge X P M F`

A split on the evidence base is insufficient for conflict if the same case already requires incompatible verdicts. Identity is the finest test on cases.

- [Lean test](../PhilLibTest/Standards.lean#L47) · Two tokens of one proposition in one case can disagree even when E = K. This rules out an extension before evidentialism imposes any further constraint.
- [Lean test](../PhilLibTest/Standards.lean#L13) · The proposition is true in just one case. Keeping evidence empty in both gives a genuine conflict.

[Library · `Standards.extension_iff`](../PhilLib/Epistemology/Standards.lean#L66)

<a id="implicit-phillibstandardscutoff_strict"></a>

### Strict · `Standards.cutoff_strict`

[Original proof](../PhilLib/Epistemology/Standards.lean#L136) · [Diagram](Graph.html#PhilLib.Standards.cutoff_strict) · [Attribution](Derivations.md#origin-phillibstandardsall_cutoffs_iff)

**Model choice**  [`Standards.paired`](../PhilLib/Epistemology/Standards.lean#L127) · **Carrier**  `PhilLib.Standards.Bridge Bool Unit Unit Unit`

The witness distinguishes rates of one and three quarters using a shared current-token classifier. Both pass the weaker cutoff.

- [Lean test](../PhilLibTest/Standards.lean#L60) · The rates one and three quarters agree at the lower cutoff and disagree at one.
- [Lean test](../PhilLibTest/Standards.lean#L102) · Distinguishing process types splits the evidence duplicates. Pooling them restores agreement.

[Library · `Standards.all_cutoffs_iff`](../PhilLib/Epistemology/Standards.lean#L108)

<a id="implicit-phillibtestimonyhybrid_independent"></a>

### Independent · `Testimony.hybrid_independent`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L305) · [Diagram](Graph.html#PhilLib.Testimony.hybrid_independent) · [Attribution](Derivations.md#origin-phillibtestimonyhybrid_independent)

**Structure field**  [`Testimony.Reception`](../PhilLib/Epistemology/Testimony.lean#L281) · **Carrier**  `PhilLib.Testimony.Reception`

Strong reasons imply modest support but supply no reliability guarantee. The reverse fails because modest support can fall short of strong reasons.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L564) · Vary strong reasons and sample accuracy independently while holding modest reasons and clearance fixed.

<a id="implicit-phillibtestimonyhybrid_strict"></a>

### Strict · `Testimony.hybrid_strict`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L323) · [Diagram](Graph.html#PhilLib.Testimony.hybrid_strict) · [Attribution](Derivations.md#origin-phillibtestimonyhybrid_independent)

**Definition**  [`Testimony.Hybrid`](../PhilLib/Epistemology/Testimony.lean#L296) · **Carrier**  `PhilLib.Testimony.Reception`

Clearance remains when the reference sample fails. Even strong reasons cannot restore the hybrid test under this sample criterion.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L564) · Vary strong reasons and sample accuracy independently while holding modest reasons and clearance fixed.

<a id="implicit-phillibtestimonyinheritance_conflict"></a>

### Conflict · `Testimony.inheritance_conflict`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L272) · [Diagram](Graph.html#PhilLib.Testimony.inheritance_conflict) · [Attribution](Derivations.md#origin-phillibtestimonygenerated_iff)

**Structure field**  [`Testimony.Grounds`](../PhilLib/Epistemology/Testimony.lean#L201) · **Carrier**  `PhilLib.Testimony.Grounds Bool Bool`

The account field converts even a single inherited ground into source justification. Requiring only preservation of whatever is present admits an unjustified source with none.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L552) · Mere preservation without a nonempty source is compatible with generation and fails sharing.

<a id="implicit-phillibtestimonynecessity_iff"></a>

### Equivalent · `Testimony.necessity_iff`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L55) · [Diagram](Graph.html#PhilLib.Testimony.necessity_iff) · [Attribution](Derivations.md#origin-phillibtestimonynecessity_iff)

**Definition**  [`Testimony.Generates`](../PhilLib/Epistemology/Testimony.lean#L46) · **Carrier**  `PhilLib.Testimony.Network X`

Generation means one based recipient knows while the speaker does not. Removing all edges makes the universal necessity test trivially true.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L522) · Restoring the teacher's belief while keeping reasons and knowledge conditions reinstates necessity.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L515) · Remove every report and both backward principles hold, regardless of endpoint verdicts.

<a id="implicit-phillibtestimonyprior_strict"></a>

### Strict · `Testimony.prior_strict`

[Original proof](../PhilLib/Epistemology/Transmission.lean#L59) · [Diagram](Graph.html#PhilLib.Testimony.prior_strict) · [Attribution](Derivations.md#origin-phillibtestimonyupstream_strict)

**Model choice**  [`Testimony.circular`](../PhilLib/Epistemology/Transmission.lean#L48) · **Carrier**  `PhilLib.Testimony.Network Bool`

The knower can reach the immediate speaker and return along a positive cycle. That witness qualifies upstream but lacks priority.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L571) · Each knower can supply a source on a loop, yet cannot be prior to itself.

<a id="implicit-phillibtestimonyprior_upstream"></a>

### Implies · `Testimony.prior_upstream`

[Original proof](../PhilLib/Epistemology/Transmission.lean#L31) · [Diagram](Graph.html#PhilLib.Testimony.prior_upstream) · [Attribution](Derivations.md#origin-phillibtestimonyupstream_strict)

**Definition**  [`Testimony.PriorSource`](../PhilLib/Epistemology/Transmission.lean#L22) · **Carrier**  `PhilLib.Testimony.Network X`

Erasing the restrictions on return paths keeps the same source witness. The converse is vulnerable when a hearer can be its own upstream source.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L571) · Each knower can supply a source on a loop, yet cannot be prior to itself.

<a id="implicit-phillibtestimonyreasons_iff"></a>

### Equivalent · `Testimony.reasons_iff`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L62) · [Diagram](Graph.html#PhilLib.Testimony.reasons_iff) · [Attribution](Derivations.md#origin-phillibtestimonynecessity_iff)

**Definition**  [`Testimony.NewReasons`](../PhilLib/Epistemology/Testimony.lean#L51) · **Carrier**  `PhilLib.Testimony.Network X`

A reason gap compares endpoint justification on one edge, independently of either knowledge verdict. Without a report it cannot witness failure.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L529) · Giving the previously merely justified hearer knowledge turns the same gap into generation.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L515) · Remove every report and both backward principles hold, regardless of endpoint verdicts.

<a id="implicit-phillibtestimonyreasons_without_knowledge"></a>

### Compatible · `Testimony.reasons_without_knowledge`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L131) · [Diagram](Graph.html#PhilLib.Testimony.reasons_without_knowledge) · [Attribution](Derivations.md#origin-phillibtestimonyexchange_iff)

**Model choice**  [`Testimony.exchange`](../PhilLib/Epistemology/Testimony.lean#L94) · **Carrier**  `PhilLib.Testimony.Network Bool`

The knowledge clauses can hold because neither endpoint knows. Granting the hearer knowledge with the same reason gap makes necessity fail.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L529) · Giving the previously merely justified hearer knowledge turns the same gap into generation.

<a id="implicit-phillibtestimonyreduction_strict"></a>

### Strict · `Testimony.reduction_strict`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L318) · [Diagram](Graph.html#PhilLib.Testimony.reduction_strict) · [Attribution](Derivations.md#origin-phillibtestimonyhybrid_independent)

**Definition**  [`Testimony.Reduction`](../PhilLib/Epistemology/Testimony.lean#L292) · **Carrier**  `PhilLib.Testimony.Reception`

Clearance survives deleting positive reasons. A clear reliable reception with modest grounds alone is therefore beyond reduction.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L564) · Vary strong reasons and sample accuracy independently while holding modest reasons and clearance fixed.

<a id="implicit-phillibtestimonyretention"></a>

### Implies · `Testimony.retention`

[Original proof](../PhilLib/Epistemology/Transmission.lean#L108) · [Diagram](Graph.html#PhilLib.Testimony.retention) · [Attribution](Derivations.md#origin-phillibtestimonysharing_strict)

**Definition**  [`Testimony.Inherits`](../PhilLib/Epistemology/Testimony.lean#L218) · **Carrier**  `PhilLib.Testimony.Grounds X R`

The nonempty source clause supplies a ground to pass on. Preservation by itself can hold vacuously with no shared ground.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L552) · Mere preservation without a nonempty source is compatible with generation and fails sharing.

<a id="implicit-phillibtestimonysharing_strict"></a>

### Strict · `Testimony.sharing_strict`

[Original proof](../PhilLib/Epistemology/Transmission.lean#L126) · [Diagram](Graph.html#PhilLib.Testimony.sharing_strict) · [Attribution](Derivations.md#origin-phillibtestimonysharing_strict)

**Definition**  [`Testimony.Shared`](../PhilLib/Epistemology/Transmission.lean#L104) · **Carrier**  `PhilLib.Testimony.Grounds Bool Bool`

Sharing existentially selects one ground while inheritance demands them all. Distinct Boolean grounds allow selective retention and a singleton rules it out.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L591) · Counting only a single type of ground collapses the distinction between some and all.

<a id="implicit-phillibtestimonyteacher"></a>

### Separates · `Testimony.teacher`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L124) · [Diagram](Graph.html#PhilLib.Testimony.teacher) · [Attribution](Derivations.md#origin-phillibtestimonyexchange_iff)

**Model choice**  [`Testimony.exchange`](../PhilLib/Epistemology/Testimony.lean#L94) · **Carrier**  `PhilLib.Testimony.Network Bool`

The teacher has reasons but withholds belief while the pupil is granted knowledge. Restoring the teacher's belief in this exchange eliminates the failure of necessity.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L522) · Restoring the teacher's belief while keeping reasons and knowledge conditions reinstates necessity.

<a id="implicit-phillibtestimonytransmission_iff"></a>

### Equivalent · `Testimony.transmission_iff`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L69) · [Diagram](Graph.html#PhilLib.Testimony.transmission_iff) · [Attribution](Derivations.md#origin-phillibtestimonynecessity_iff)

**Structure field**  [`Testimony.Network`](../PhilLib/Epistemology/Testimony.lean#L20) · **Carrier**  `PhilLib.Testimony.Network X`

The status field supplies recipient clearance whenever the recipient knows. A defeated recipient can lack knowledge despite a knowledgeable source because sufficiency requires clearance.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L543) · Defeat permits a knowledgeable speaker and ignorant recipient under both transmission clauses.

<a id="implicit-phillibtestimonytrusting"></a>

### Separates · `Testimony.trusting`

[Original proof](../PhilLib/Epistemology/Testimony.lean#L138) · [Diagram](Graph.html#PhilLib.Testimony.trusting) · [Attribution](Derivations.md#origin-phillibtestimonyexchange_iff)

**Model choice**  [`Testimony.exchange`](../PhilLib/Epistemology/Testimony.lean#L94) · **Carrier**  `PhilLib.Testimony.Network Bool`

The hearer is assumed clear despite lacking knowledge. Adding a defeater leaves uptake intact and disables the sufficiency demand.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L543) · Defeat permits a knowledgeable speaker and ignorant recipient under both transmission clauses.

<a id="implicit-phillibtestimonyupstream_strict"></a>

### Strict · `Testimony.upstream_strict`

[Original proof](../PhilLib/Epistemology/Transmission.lean#L92) · [Diagram](Graph.html#PhilLib.Testimony.upstream_strict) · [Attribution](Derivations.md#origin-phillibtestimonyupstream_strict)

**Model choice**  [`Testimony.interrupted`](../PhilLib/Epistemology/Testimony.lean#L145) · **Carrier**  `PhilLib.Testimony.Network (Option Bool)`

The intervening speaker lacks knowledge while the earlier speaker knows. Removing the first report deprives the final hearer of this upstream witness.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L579) · Cut off the first report in the interrupted relay and no knowledgeable predecessor remains.

<a id="implicit-phillibvirtueaccuracy_independent"></a>

### Independent · `Virtue.accuracy_independent`

[Original proof](../PhilLib/Epistemology/Virtue.lean#L131) · [Diagram](Graph.html#PhilLib.Virtue.accuracy_independent) · [Attribution](Derivations.md#origin-phillibvirtuetrial_adroit)

**Structure field**  [`Virtue.Performance`](../PhilLib/Epistemology/Virtue.lean#L22) · **Carrier**  `PhilLib.Virtue.Performance Bool PhilLib.Virtue.LinkNode`

Competence controls only normal cases. Requiring the actual believed performance to be normal removes the possibility of adroitness without accuracy.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L602) · If actual conditions count as normal, exercise and normal reliability guarantee accuracy.

<a id="implicit-phillibvirtueapt_strict"></a>

### Strict · `Virtue.apt_strict`

[Original proof](../PhilLib/Epistemology/Virtue.lean#L169) · [Diagram](Graph.html#PhilLib.Virtue.apt_strict) · [Attribution](Derivations.md#origin-phillibvirtuetrial_adroit)

**Definition**  [`Virtue.Credit`](../PhilLib/Epistemology/Virtue.lean#L42) · **Carrier**  `PhilLib.Virtue.Performance Bool PhilLib.Virtue.LinkNode`

Accurate adroit performance can lack a path from skill to success after rescue. Adding one explanatory edge repairs the gap without changing observational facts.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L607) · Adding a direct explanatory link gives even the rescued success credit on the path reading.

<a id="implicit-phillibvirtuereflective_strict"></a>

### Strict · `Virtue.reflective_strict`

[Original proof](../PhilLib/Epistemology/Virtue.lean#L196) · [Diagram](Graph.html#PhilLib.Virtue.reflective_strict) · [Attribution](Derivations.md#origin-phillibvirtuereflective_strict)

**Definition**  [`Virtue.Reflective`](../PhilLib/Epistemology/Virtue.lean#L191) · **Carrier**  `PhilLib.Virtue.Performance Bool PhilLib.Virtue.LinkNode × PhilLib.Virtue.Performance Bool PhilLib.Virtue.LinkNode`

A second apt performance must represent the first performance's success across worlds. Even two apt performances may differ on the required content.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L613) · A second apt judgment of a tautology misses the first performance's content at the other world.

<a id="area-ethics"></a>

## Ethics

<a id="implicit-phillibagencyindependent"></a>

### Independent · `Agency.independent`

[Original proof](../PhilLib/Ethics/Alternatives.lean#L88) · [Diagram](Graph.html#PhilLib.Agency.independent) · [Attribution](Derivations.md#origin-phillibagencyfrankfurt)

**Structure field**  [`Agency.Situation`](../PhilLib/Ethics/Alternatives.lean#L59) · **Carrier**  `PhilLib.Agency.Situation`

The override policy may depend on the contemplated decision. A standby policy makes absence of actual interference compatible with a lack of alternatives.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L190) · The precise obstruction is a case the sufficiency rule includes but alternatives exclude.

[Library · `Agency.eligible_conflict_iff`](../PhilLib/Ethics/Alternatives.lean#L119)

<a id="implicit-phillibagencypap_conflict"></a>

### Conflict · `Agency.pap_conflict`

[Original proof](../PhilLib/Ethics/Alternatives.lean#L108) · [Diagram](Graph.html#PhilLib.Agency.pap_conflict) · [Attribution](Derivations.md#origin-phillibagencypap_conflict)

**Definition**  [`Agency.ActualSuffices`](../PhilLib/Ethics/Alternatives.lean#L103) · **Carrier**  `PhilLib.Agency.Attribution`

The conflict relies on positive attribution at an unblocked case lacking alternatives. Restricting eligibility avoids the conflict exactly when all such cases are excluded.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L190) · The precise obstruction is a case the sufficiency rule includes but alternatives exclude.

[Library · `Agency.eligible_conflict_iff`](../PhilLib/Ethics/Alternatives.lean#L119)

<a id="implicit-phillibagencystandby_trilemma"></a>

### Trilemma · `Agency.standby_trilemma`

[Original proof](../PhilLib/Ethics/Alternatives.lean#L144) · [Diagram](Graph.html#PhilLib.Agency.standby_trilemma) · [Attribution](Derivations.md#origin-phillibagencystandby_trilemma)

**Definition**  [`Agency.SameResponsibility`](../PhilLib/Ethics/Alternatives.lean#L139) · **Carrier**  `PhilLib.Agency.Attribution`

The comparison transfers the verdict between two selected histories. The clash needs only forward transfer from a responsible open choice and the instance of PAP at standby. Neither a universal invariance principle nor reverse transfer is essential.

- [Lean test](../PhilLibTest/CaseAssumptions.lean#L72) · Transfer in one direction and a single local PAP instance already cause the clash.

<a id="implicit-phillibcharactercoverage"></a>

### Equivalent · `Character.coverage`

[Original proof](../PhilLib/Ethics/Character.lean#L36) · [Diagram](Graph.html#PhilLib.Character.coverage) · [Attribution](Derivations.md#origin-phillibcharactercoverage)

**Model choice**  [`Character.Profile`](../PhilLib/Ethics/Character.lean#L12) · **Carrier**  `C → Prop`

Necessity of full coverage exploits arbitrary profiles that can fail at an omitted circumstance. When there is only one circumstance a single good episode already settles disposition.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L198) · A single type of circumstance removes the good-episode versus general conduct separation.

<a id="implicit-phillibcharacterepisode_independent"></a>

### Independent · `Character.episode_independent`

[Original proof](../PhilLib/Ethics/Character.lean#L45) · [Diagram](Graph.html#PhilLib.Character.episode_independent) · [Attribution](Derivations.md#origin-phillibcharactermotive_strict)

**Model choice**  [`Character.Profile`](../PhilLib/Ethics/Character.lean#L12) · **Carrier**  `PhilLib.Character.Profile Bool`

A good episode can coexist with misconduct elsewhere only if circumstances can differ. On one circumstance it already entails general conformity.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L198) · A single type of circumstance removes the good-episode versus general conduct separation.

<a id="implicit-phillibcharactermotive_strict"></a>

### Strict · `Character.motive_strict`

[Original proof](../PhilLib/Ethics/Character.lean#L28) · [Diagram](Graph.html#PhilLib.Character.motive_strict) · [Attribution](Derivations.md#origin-phillibcharactermotive_strict)

**Definition**  [`Character.ActsWell`](../PhilLib/Ethics/Character.lean#L21) · **Carrier**  `PhilLib.Character.Profile C`

Conformity can leave understanding or motive unsatisfied, but a counterexample needs at least one circumstance. Strictness disappears on the empty domain.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L205) · With no circumstances the strictness witness is impossible.

**Dependency path**  `Character.motive_strict` → `Character.Disposed` → `Character.ActsWell`

<a id="implicit-phillibcomplaintscount_iff"></a>

### Equivalent · `Complaints.count_iff`

[Original proof](../PhilLib/Ethics/Rescue.lean#L38) · [Diagram](Graph.html#PhilLib.Complaints.count_iff) · [Attribution](Derivations.md#origin-phillibcomplaintsequal_peak)

**Structure field**  [`Complaints.Rescue`](../PhilLib/Ethics/Rescue.lean#L16) · **Carrier**  `Bool`

Occupancy gives a maximal loss on the unsaved side whichever side is rescued. An empty side can make saving the other uniquely acceptable before counting.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L450) · If only one side has a member, abandoning that side is rejected by the peak test itself.

<a id="implicit-phillibcomplaintsdistributed_iff"></a>

### Equivalent · `Complaints.distributed_iff`

[Original proof](../PhilLib/Ethics/Complaints.lean#L91) · [Diagram](Graph.html#PhilLib.Complaints.distributed_iff) · [Attribution](Derivations.md#origin-phillibcomplaintsutility_iff)

**Model choice**  [`Complaints.burden`](../PhilLib/Ethics/Complaints.lean#L87) · **Carrier**  `Bool`

Distribution wins because each burden of three is below the concentrated peak. A peak of four also suffices.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L233) · Lowering the concentrated complaint to four keeps the disagreement at the same ceiling.

<a id="implicit-phillibcomplaintsmatched"></a>

### Equivalent · `Complaints.matched`

[Original proof](../PhilLib/Ethics/Complaints.lean#L19) · [Diagram](Graph.html#PhilLib.Complaints.matched) · [Attribution](Derivations.md#origin-phillibcomplaintsmatched)

**Definition**  [`Complaints.Reject`](../PhilLib/Ethics/Complaints.lean#L12) · **Carrier**  `A`

The challenger selects one objection that exceeds all rival complaints. With no claimants acceptance is universal even without a peak.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L228) · Empty claimant populations accept everything under this rejection test.

**Dependency path**  `Complaints.matched` → `Complaints.Accept` → `Complaints.Reject`

<a id="implicit-phillibcomplaintsnumbers_iff"></a>

### Equivalent · `Complaints.numbers_iff`

[Original proof](../PhilLib/Ethics/Rescue.lean#L43) · [Diagram](Graph.html#PhilLib.Complaints.numbers_iff) · [Attribution](Derivations.md#origin-phillibcomplaintsequal_peak)

**Definition**  [`Complaints.Count`](../PhilLib/Ethics/Rescue.lean#L27) · **Carrier**  `PhilLib.Complaints.Rescue`

Because both rescues tie on peak loss, equality of populations exactly prevents additional exclusions by counting.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L458) · The strict gap depends exactly on unequal group size in the occupied equal-loss model.

[Library · `Complaints.rescue_strict_iff`](../PhilLib/Ethics/Rescue.lean#L64)

<a id="implicit-phillibcomplaintsrescue_strict"></a>

### Strict · `Complaints.rescue_strict`

[Original proof](../PhilLib/Ethics/Rescue.lean#L59) · [Diagram](Graph.html#PhilLib.Complaints.rescue_strict) · [Attribution](Derivations.md#origin-phillibcomplaintsequal_peak)

**Model choice**  [`Complaints.crossing`](../PhilLib/Ethics/Rescue.lean#L56) · **Carrier**  `Bool`

Two versus one is merely the smallest positive size split. Every unequal occupied pair gives a strict refinement.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L458) · The strict gap depends exactly on unequal group size in the occupied equal-loss model.

[Library · `Complaints.rescue_strict_iff`](../PhilLib/Ethics/Rescue.lean#L64)

<a id="implicit-phillibcomplaintsreversal"></a>

### Reversal · `Complaints.reversal`

[Original proof](../PhilLib/Ethics/Complaints.lean#L47) · [Diagram](Graph.html#PhilLib.Complaints.reversal) · [Attribution](Derivations.md#origin-phillibcomplaintsreversal)

**Definition**  [`Complaints.MaxBetter`](../PhilLib/Ethics/Complaints.lean#L44) · **Carrier**  `PhilLib.Complaints.Pair`

Variation within the pair lets one high complaint dominate while total burden falls. Equal burdens rule this out.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L220) · Equal complaints within each proposal remove every reversal and tie discrepancy.

<a id="implicit-phillibcomplaintstie"></a>

### Separates · `Complaints.tie`

[Original proof](../PhilLib/Ethics/Complaints.lean#L61) · [Diagram](Graph.html#PhilLib.Complaints.tie) · [Attribution](Derivations.md#origin-phillibcomplaintsreversal)

**Model choice**  [`Complaints.Pair`](../PhilLib/Ethics/Complaints.lean#L38) · **Carrier**  `PhilLib.Complaints.Pair × PhilLib.Complaints.Pair`

One unchanged peak can hide a strict improvement elsewhere. The two entries must be able to move separately.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L220) · Equal complaints within each proposal remove every reversal and tie discrepancy.

<a id="implicit-phillibcomplaintsunanimity"></a>

### Strict · `Complaints.unanimity`

[Original proof](../PhilLib/Ethics/Complaints.lean#L51) · [Diagram](Graph.html#PhilLib.Complaints.unanimity) · [Attribution](Derivations.md#origin-phillibcomplaintsreversal)

**Definition**  [`Complaints.MaxBetter`](../PhilLib/Ethics/Complaints.lean#L44) · **Carrier**  `PhilLib.Complaints.Pair × PhilLib.Complaints.Pair`

Lowering both coordinates lowers the maximum. The converse gap requires unequal individual changes and vanishes on diagonal pairs.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L220) · Equal complaints within each proposal remove every reversal and tie discrepancy.

<a id="implicit-phillibcomplaintsutility_conflict"></a>

### Conflict · `Complaints.utility_conflict`

[Original proof](../PhilLib/Ethics/Complaints.lean#L105) · [Diagram](Graph.html#PhilLib.Complaints.utility_conflict) · [Attribution](Derivations.md#origin-phillibcomplaintsutility_iff)

**Model choice**  [`Complaints.welfare`](../PhilLib/Ethics/Complaints.lean#L68) · **Carrier**  `Bool`

The bounded subtraction rule rewards a lower total even when the peak rises. Lowering five to four retains the conflict without any truncation.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L233) · Lowering the concentrated complaint to four keeps the disagreement at the same ceiling.

<a id="implicit-phillibconsequencescost_frontier"></a>

### Equivalent · `Consequences.cost_frontier`

[Original proof](../PhilLib/Ethics/CodeCost.lean#L68) · [Diagram](Graph.html#PhilLib.Consequences.cost_frontier) · [Attribution](Derivations.md#origin-phillibconsequencescost_frontier)

**Model choice**  [`Consequences.Curriculum`](../PhilLib/Ethics/CodeCost.lean#L63) · **Carrier**  `PhilLib.Consequences.Code Bool`

The fee frontier reflects fixed benefits of two and three and charging only mixed codes. The smaller gain sets the indifference point.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L213) · The tie retains the zero-fee winner. Only a larger charge creates conflict.

[Library · `Consequences.teaching_conflict_iff`](../PhilLib/Ethics/CodeCost.lean#L97)

<a id="implicit-phillibconsequencesteaching_conflict"></a>

### Conflict · `Consequences.teaching_conflict`

[Original proof](../PhilLib/Ethics/CodeCost.lean#L91) · [Diagram](Graph.html#PhilLib.Consequences.teaching_conflict) · [Attribution](Derivations.md#origin-phillibconsequencescost_frontier)

**Definition**  [`Consequences.teach`](../PhilLib/Ethics/CodeCost.lean#L60) · **Carrier**  `PhilLib.Consequences.Code Bool`

The stated fee of three is sufficient. Conflict with the zero-fee curriculum holds for exactly the charges above two.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L213) · The tie retains the zero-fee winner. Only a larger charge creates conflict.

[Library · `Consequences.teaching_conflict_iff`](../PhilLib/Ethics/CodeCost.lean#L97)

**Dependency path**  `Consequences.teaching_conflict` → `Consequences.Curriculum` → `Consequences.teach`

<a id="implicit-phillibconsequencesteaching_tie"></a>

### Strict · `Consequences.teaching_tie`

[Original proof](../PhilLib/Ethics/CodeCost.lean#L84) · [Diagram](Graph.html#PhilLib.Consequences.teaching_tie) · [Attribution](Derivations.md#origin-phillibconsequencescost_frontier)

**Definition**  [`Consequences.Net`](../PhilLib/Ethics/CodeCost.lean#L15) · **Carrier**  `PhilLib.Consequences.Code Bool`

Weak optimality admits both codes at equality. Strict preference at the boundary would discard the shared winner.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L213) · The tie retains the zero-fee winner. Only a larger charge creates conflict.

[Library · `Consequences.teaching_conflict_iff`](../PhilLib/Ethics/CodeCost.lean#L97)

**Dependency path**  `Consequences.teaching_tie` → `Consequences.Curriculum` → `Consequences.Net`

<a id="implicit-phillibconsequencestotal_iff"></a>

### Equivalent · `Consequences.total_iff`

[Original proof](../PhilLib/Ethics/Consequences.lean#L101) · [Diagram](Graph.html#PhilLib.Consequences.total_iff) · [Attribution](Derivations.md#origin-phillibconsequencestotal_iff)

**Definition**  [`Consequences.Unbeaten`](../PhilLib/Ethics/Consequences.lean#L96) · **Carrier**  `A`

A strict welfare improvement is defined by the same natural score that Act maximizes. Complementation works even without fixed sizes.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L261) · A constant population size restores joint choice whenever a total optimum exists.

<a id="implicit-phillibconsequencesuniform_conflict"></a>

### Conflict · `Consequences.uniform_conflict`

[Original proof](../PhilLib/Ethics/Consequences.lean#L79) · [Diagram](Graph.html#PhilLib.Consequences.uniform_conflict) · [Attribution](Derivations.md#origin-phillibconsequencesseparable)

**Model choice**  [`Consequences.Code`](../PhilLib/Ethics/Consequences.lean#L54) · **Carrier**  `PhilLib.Consequences.Code Bool`

Equal components bind two decisions together. With independent choices the same gains permit a common optimum.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L250) · Freeing the two coordinates restores a common optimum for the same component scores.

<a id="implicit-phillibconsequenceswelfare_conflict"></a>

### Conflict · `Consequences.welfare_conflict`

[Original proof](../PhilLib/Ethics/Consequences.lean#L120) · [Diagram](Graph.html#PhilLib.Consequences.welfare_conflict) · [Attribution](Derivations.md#origin-phillibconsequenceswelfare_conflict)

**Model choice**  [`Consequences.menu`](../PhilLib/Ethics/Consequences.lean#L116) · **Carrier**  `Bool`

The menu increases total welfare by less than the proportional increase in size. Equal sizes would preserve the same maximizing acts.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L261) · A constant population size restores joint choice whenever a total optimum exists.

<a id="implicit-phillibdeonticability_iff"></a>

### Equivalent · `Deontic.ability_iff`

[Original proof](../PhilLib/Ethics/Dilemmas.lean#L27) · [Diagram](Graph.html#PhilLib.Deontic.ability_iff) · [Attribution](Derivations.md#origin-phillibdeonticability_iff)

**Definition**  [`Deontic.OughtImpliesCan`](../PhilLib/Ethics/Dilemmas.lean#L19) · **Carrier**  `PhilLib.Relation W`

Quantifying over all contents lets an ideal row separate disjoint alternatives. Valid contents alone miss this obstruction.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L289) · With only tautologies the ability transfer can miss disjoint ideal and feasible rows.

<a id="implicit-phillibdeonticability_strict"></a>

### Strict · `Deontic.ability_strict`

[Original proof](../PhilLib/Ethics/Dilemmas.lean#L53) · [Diagram](Graph.html#PhilLib.Deontic.ability_strict) · [Attribution](Derivations.md#origin-phillibdeonticability_iff)

**Model choice**  [`Deontic.SharedSuccessor`](../PhilLib/Ethics/Dilemmas.lean#L23) · **Carrier**  `PhilLib.Relation Bool`

With identity feasibility every obligation needs the actual point to be ideal. A serial ideal row can miss it entirely.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L289) · With only tautologies the ability transfer can miss disjoint ideal and feasible rows.

**Dependency path**  `Deontic.ability_strict` → `Deontic.actual_only` → `Deontic.SharedSuccessor`

<a id="implicit-phillibdeonticactual_only"></a>

### Equivalent · `Deontic.actual_only`

[Original proof](../PhilLib/Ethics/Dilemmas.lean#L42) · [Diagram](Graph.html#PhilLib.Deontic.actual_only) · [Attribution](Derivations.md#origin-phillibdeonticability_iff)

**Model choice**  [`Deontic.SharedSuccessor`](../PhilLib/Ethics/Dilemmas.lean#L23) · **Carrier**  `PhilLib.Relation W`

Equality feasibility reduces the shared witness to the current world, turning the general intersection condition into reflexivity.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L299) · Necessity of a common point at a single world requires just the ideal-row predicate.

<a id="implicit-phillibdeonticbox_dilemma_iff"></a>

### Equivalent · `Deontic.box_dilemma_iff`

[Original proof](../PhilLib/Ethics/Dilemmas.lean#L91) · [Diagram](Graph.html#PhilLib.Deontic.box_dilemma_iff) · [Attribution](Derivations.md#origin-phillibdeonticbox_agglomerates)

**Definition**  [`Deontic.Dilemma`](../PhilLib/Ethics/Dilemmas.lean#L81) · **Carrier**  `PhilLib.Relation W`

An empty ideal row boxes all predicates but a dilemma still needs two individually possible incompatible contents. A singleton carrier blocks these witnesses.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L312) · A single option cannot support incompatible individually possible requirements even at a dead end.

<a id="implicit-phillibdeonticcontrol_iff"></a>

### Equivalent · `Deontic.control_iff`

[Original proof](../PhilLib/Ethics/Control.lean#L30) · [Diagram](Graph.html#PhilLib.Deontic.control_iff) · [Attribution](Derivations.md#origin-phillibdeonticcontrol_iff)

**Definition**  [`Deontic.OughtControl`](../PhilLib/Ethics/Control.lean#L25) · **Carrier**  `PhilLib.Relation W`

Testing every content includes the ideal row itself. At each world one nonempty action cell contained in that row guarantees all obligatory contents.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L271) · An empty choice would vacuously guarantee even falsity without the existence clause.
- [Lean test](../PhilLibTest/HiddenPractice.lean#L278) · One dead point makes the two universal control tests coincide even with a live nonsingleton cell.

<a id="implicit-phillibdeonticcontrol_possible"></a>

### Implies · `Deontic.control_possible`

[Original proof](../PhilLib/Ethics/Control.lean#L40) · [Diagram](Graph.html#PhilLib.Deontic.control_possible) · [Attribution](Derivations.md#origin-phillibdeonticcontrol_iff)

**Definition**  [`Deontic.Ensure`](../PhilLib/Ethics/Control.lean#L21) · **Carrier**  `PhilLib.Relation W`

The existence clause supplies an actual feasible witness. A universal guarantee on an empty cell would prove even impossible contents.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L271) · An empty choice would vacuously guarantee even falsity without the existence clause.

<a id="implicit-phillibdeonticcontrol_recovery"></a>

### Equivalent · `Deontic.control_recovery`

[Original proof](../PhilLib/Ethics/Control.lean#L48) · [Diagram](Graph.html#PhilLib.Deontic.control_recovery) · [Attribution](Derivations.md#origin-phillibdeonticcontrol_recovery)

**Definition**  [`Deontic.possible`](../PhilLib/Ethics/Control.lean#L18) · **Carrier**  `PhilLib.Deontic.Options W A`

The proposed singleton control test is conditional on global liveness because a dead row defeats both universal principles regardless of other rows.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L278) · One dead point makes the two universal control tests coincide even with a live nonsingleton cell.

<a id="implicit-phillibdeonticcontrol_strict"></a>

### Strict · `Deontic.control_strict`

[Original proof](../PhilLib/Ethics/Control.lean#L77) · [Diagram](Graph.html#PhilLib.Deontic.control_strict) · [Attribution](Derivations.md#origin-phillibdeonticcontrol_iff)

**Model choice**  [`Deontic.Options`](../PhilLib/Ethics/Control.lean#L15) · **Carrier**  `PhilLib.Relation Bool`

The example permits uncontrolled branching at every point and no alternative action cell. A dead row elsewhere would hide the separation.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L278) · One dead point makes the two universal control tests coincide even with a live nonsingleton cell.

**Dependency path**  `Deontic.control_strict` → `Deontic.OughtControl` → `Deontic.Options`

<a id="implicit-phillibdeonticdetach_iff"></a>

### Equivalent · `Deontic.detach_iff`

[Original proof](../PhilLib/Ethics/Reparation.lean#L19) · [Diagram](Graph.html#PhilLib.Deontic.detach_iff) · [Attribution](Derivations.md#origin-phillibdeonticdetach_iff)

**Definition**  [`Deontic.DetachAt`](../PhilLib/Ethics/Reparation.lean#L14) · **Carrier**  `PhilLib.Intension W`

The universal consequent test includes the antecedent itself. Applying it to the actual singleton detects any different optimal point.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L325) · Singletons suffice for the unrestricted test. One live optimum need not be the actual point.

<a id="implicit-phillibdeonticdilemma_trilemma"></a>

### Trilemma · `Deontic.dilemma_trilemma`

[Original proof](../PhilLib/Ethics/Dilemmas.lean#L111) · [Diagram](Graph.html#PhilLib.Deontic.dilemma_trilemma) · [Attribution](Derivations.md#origin-phillibdeonticbox_agglomerates)

**Definition**  [`Deontic.Agglomerates`](../PhilLib/Ethics/Dilemmas.lean#L77) · **Carrier**  `PhilLib.Deontic.Code Bool`

Only agglomeration for the incompatible pair and ability for their conjunction generate the contradiction. Global closure is stronger than this step.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L305) · The contradiction uses feasibility only at the conjunction of this particular pair.

<a id="implicit-phillibdeonticreparation_conflict"></a>

### Conflict · `Deontic.reparation_conflict`

[Original proof](../PhilLib/Ethics/Reparation.lean#L58) · [Diagram](Graph.html#PhilLib.Deontic.reparation_conflict) · [Attribution](Derivations.md#origin-phillibdeonticdyadic_tell)

**Model choice**  [`Deontic.Best`](../PhilLib/Ethics/Reparation.lean#L10) · **Carrier**  `PhilLib.Deontic.Chisholm.World → PhilLib.Deontic.Chisholm.World → Nat`

Actual failure to go and a nonempty optimal set requiring going already defeat detachment for that failure. Neither telling clause enters this obstruction.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L318) · Actual violation and a duty to go alone exclude detachment for the violation.

<a id="implicit-phillibdeonticscope_separation"></a>

### Separates · `Deontic.scope_separation`

[Original proof](../PhilLib/Ethics/Reparation.lean#L49) · [Diagram](Graph.html#PhilLib.Deontic.scope_separation) · [Attribution](Derivations.md#origin-phillibdeonticdyadic_tell)

**Definition**  [`Deontic.Best`](../PhilLib/Ethics/Reparation.lean#L10) · **Carrier**  `PhilLib.Deontic.Chisholm.World → PhilLib.Deontic.Chisholm.World → Nat`

The dyadic reading selects different optima under violation while the monadic version uses one live optimum set. Detaching the violation would conflict even before comparing the two telling duties.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L318) · Actual violation and a duty to go alone exclude detachment for the violation.

<a id="implicit-phillibdeonticsingle_relation"></a>

### Equivalent · `Deontic.single_relation`

[Original proof](../PhilLib/Ethics/Dilemmas.lean#L37) · [Diagram](Graph.html#PhilLib.Deontic.single_relation) · [Attribution](Derivations.md#origin-phillibdeonticability_iff)

**Model choice**  [`Deontic.OughtImpliesCan`](../PhilLib/Ethics/Dilemmas.lean#L19) · **Carrier**  `PhilLib.Relation W`

Using the identical relation as both standards reduces nonempty intersection to seriality. Distinct relations require an actual overlap.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L299) · Necessity of a common point at a single world requires just the ideal-row predicate.

<a id="implicit-phillibdeonticunrestricted_iff"></a>

### Equivalent · `Deontic.unrestricted_iff`

[Original proof](../PhilLib/Ethics/Reparation.lean#L29) · [Diagram](Graph.html#PhilLib.Deontic.unrestricted_iff) · [Attribution](Derivations.md#origin-phillibdeonticdetach_iff)

**Definition**  [`Deontic.DetachAt`](../PhilLib/Ethics/Reparation.lean#L14) · **Carrier**  `W → W → Nat`

The whole vocabulary of true antecedents can be reduced to the actual singleton for this ranking semantics.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L325) · Singletons suffice for the unrestricted test. One live optimum need not be the actual point.

<a id="implicit-phillibdistributioncrossing_strict"></a>

### Strict · `Distribution.crossing_strict`

[Original proof](../PhilLib/Ethics/Transfers.lean#L50) · [Diagram](Graph.html#PhilLib.Distribution.crossing_strict) · [Attribution](Derivations.md#origin-phillibdistributionaligned_or_swap)

**Definition**  [`Distribution.Aligned`](../PhilLib/Ethics/Transfers.lean#L15) · **Carrier**  `PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation`

An aligned transfer need only respect one labeling of the proposal. Swap invariance closes the gap to arbitrary progressive transfers.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L374) · Proposal anonymity closes the comparison gap caused by crossings.

<a id="implicit-phillibdistributiondiminishing_iff_transfers"></a>

### Equivalent · `Distribution.diminishing_iff_transfers`

[Original proof](../PhilLib/Ethics/Distribution.lean#L133) · [Diagram](Graph.html#PhilLib.Distribution.diminishing_iff_transfers) · [Attribution](Derivations.md#origin-phillibdistributiondiminishing_iff_transfers)

**Model choice**  [`Distribution.Scale`](../PhilLib/Ethics/Distribution.lean#L116) · **Carrier**  `PhilLib.Distribution.Scale n`

The increasing scale prevents subtraction from clipping losses. Without it, two different losses can truncate to zero and a unit transfer can raise the additive score while the strict difference test fails.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L334) · Without an increasing scale, natural subtraction erases a larger loss to the better off.

<a id="implicit-phillibdistributionleximin_total_reversal"></a>

### Reversal · `Distribution.leximin_total_reversal`

[Original proof](../PhilLib/Ethics/Distribution.lean#L85) · [Diagram](Graph.html#PhilLib.Distribution.leximin_total_reversal) · [Attribution](Derivations.md#origin-phillibdistributionfixed_sum)

**Model choice**  [`Distribution.Allocation`](../PhilLib/Ethics/Distribution.lean#L17) · **Carrier**  `PhilLib.Distribution.Allocation`

The reversal trades a gain at the minimum against a fall in the total. Internally equal allocations cannot reverse.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L346) · At equal individual levels both distributive ranks and strict Pareto reduce to one comparison.

<a id="implicit-phillibdistributionmaximin_leximin"></a>

### Strict · `Distribution.maximin_leximin`

[Original proof](../PhilLib/Ethics/Distribution.lean#L62) · [Diagram](Graph.html#PhilLib.Distribution.maximin_leximin) · [Attribution](Derivations.md#origin-phillibdistributionpareto_total)

**Definition**  [`Distribution.Leximin`](../PhilLib/Ethics/Distribution.lean#L37) · **Carrier**  `PhilLib.Distribution.Pair`

The extra tie-break by the better-off recipient supplies strictness. Equal personal shares remove that degree of freedom.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L346) · At equal individual levels both distributive ranks and strict Pareto reduce to one comparison.

<a id="implicit-phillibdistributionpareto_leximin"></a>

### Strict · `Distribution.pareto_leximin`

[Original proof](../PhilLib/Ethics/Distribution.lean#L54) · [Diagram](Graph.html#PhilLib.Distribution.pareto_leximin) · [Attribution](Derivations.md#origin-phillibdistributionpareto_total)

**Model choice**  [`Distribution.Allocation`](../PhilLib/Ethics/Distribution.lean#L17) · **Carrier**  `PhilLib.Distribution.Pair`

The leximin comparison forgets personal labels. Equal-share alternatives reduce it to improvement for both recipients.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L346) · At equal individual levels both distributive ranks and strict Pareto reduce to one comparison.

<a id="implicit-phillibdistributionpareto_maximin_independent"></a>

### Independent · `Distribution.pareto_maximin_independent`

[Original proof](../PhilLib/Ethics/Distribution.lean#L68) · [Diagram](Graph.html#PhilLib.Distribution.pareto_maximin_independent) · [Attribution](Derivations.md#origin-phillibdistributionpareto_total)

**Definition**  [`Distribution.Pareto`](../PhilLib/Ethics/Distribution.lean#L29) · **Carrier**  `PhilLib.Distribution.Pair`

Independence needs freedom to improve just the higher share or to compensate one loss with a higher floor. Equal-share alternatives block both patterns.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L346) · At equal individual levels both distributive ranks and strict Pareto reduce to one comparison.

<a id="implicit-phillibdistributionpareto_total"></a>

### Strict · `Distribution.pareto_total`

[Original proof](../PhilLib/Ethics/Distribution.lean#L45) · [Diagram](Graph.html#PhilLib.Distribution.pareto_total) · [Attribution](Derivations.md#origin-phillibdistributionpareto_total)

**Definition**  [`Distribution.Total`](../PhilLib/Ethics/Distribution.lean#L33) · **Carrier**  `PhilLib.Distribution.Pair`

Strict Pareto raises a sum because neither coordinate can fall. Reversing that inference fails outside the equal-share subdomain.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L346) · At equal individual levels both distributive ranks and strict Pareto reduce to one comparison.

<a id="implicit-phillibdistributionpriority_leximin_reversal"></a>

### Reversal · `Distribution.priority_leximin_reversal`

[Original proof](../PhilLib/Ethics/Distribution.lean#L172) · [Diagram](Graph.html#PhilLib.Distribution.priority_leximin_reversal) · [Attribution](Derivations.md#origin-phillibdistributiondiminishing_iff_transfers)

**Model choice**  [`Distribution.Bounded`](../PhilLib/Ethics/Distribution.lean#L162) · **Carrier**  `PhilLib.Distribution.Bounded`

The reversal relies on unequal distributions and the chosen finite increasing transform. On equal allocations all admissible transforms rank by level.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L355) · Every increasing scale agrees with both rankings on equal allocations within its bound.

<a id="implicit-phillibdistributionpriority_total_reversal"></a>

### Reversal · `Distribution.priority_total_reversal`

[Original proof](../PhilLib/Ethics/Distribution.lean#L165) · [Diagram](Graph.html#PhilLib.Distribution.priority_total_reversal) · [Attribution](Derivations.md#origin-phillibdistributiondiminishing_iff_transfers)

**Model choice**  [`Distribution.priority`](../PhilLib/Ethics/Distribution.lean#L148) · **Carrier**  `PhilLib.Distribution.Bounded`

The selected diminishing increments can outweigh a total gain. Equal shares within the scale bound force agreement instead.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L355) · Every increasing scale agrees with both rankings on equal allocations within its bound.

<a id="implicit-phillibdistributiontransfer_conflict"></a>

### Conflict · `Distribution.transfer_conflict`

[Original proof](../PhilLib/Ethics/Distribution.lean#L108) · [Diagram](Graph.html#PhilLib.Distribution.transfer_conflict) · [Attribution](Derivations.md#origin-phillibdistributionleximin_transfer)

**Definition**  [`Distribution.PigouDalton`](../PhilLib/Ethics/Distribution.lean#L91) · **Carrier**  `PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation`

A single equal-sum improvement already forces what sum indifference bars. Richness beyond the pair (1,1) and (0,2) is unnecessary for incompatibility.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L368) · One aligned equal-sum improvement suffices for incompatibility, without a global transfer principle.

<a id="implicit-phillibdistributiontransfer_conflict_without_crossing"></a>

### Conflict · `Distribution.transfer_conflict_without_crossing`

[Original proof](../PhilLib/Ethics/Transfers.lean#L59) · [Diagram](Graph.html#PhilLib.Distribution.transfer_conflict_without_crossing) · [Attribution](Derivations.md#origin-phillibdistributionaligned_or_swap)

**Definition**  [`Distribution.NoCrossing`](../PhilLib/Ethics/Transfers.lean#L20) · **Carrier**  `PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation`

Even aligned transfers can force the improvement from (0,2) to (1,1). Role crossings are dispensable for conflict with sum indifference.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L368) · One aligned equal-sum improvement suffices for incompatibility, without a global transfer principle.

<a id="implicit-phillibdoubleeffectcommon"></a>

### Implies · `DoubleEffect.common`

[Original proof](../PhilLib/Ethics/Involvement.lean#L34) · [Diagram](Graph.html#PhilLib.DoubleEffect.common) · [Attribution](Derivations.md#origin-phillibdoubleeffectcommon)

**Definition**  [`DoubleEffect.CommonVictim`](../PhilLib/Ethics/Involvement.lean#L30) · **Carrier**  `PhilLib.DoubleEffect.Involvement D V E`

The same episode may supply both existential witnesses. Requiring different episodes would already fail on a singleton with both roles.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L402) · Allowing just one episode makes common victim sufficient without any assumptions on victims.

<a id="implicit-phillibdoubleeffectcommon_strict"></a>

### Strict · `DoubleEffect.common_strict`

[Original proof](../PhilLib/Ethics/Involvement.lean#L59) · [Diagram](Graph.html#PhilLib.DoubleEffect.common_strict) · [Attribution](Derivations.md#origin-phillibdoubleeffectcommon)

**Model choice**  [`DoubleEffect.Involvement`](../PhilLib/Ethics/Involvement.lean#L18) · **Carrier**  `PhilLib.DoubleEffect.Involvement Bool Unit Bool`

A single victim can appear in two different episodes with disjoint roles. Collapsing episodes restores equivalence.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L402) · Allowing just one episode makes common victim sufficient without any assumptions on victims.

<a id="implicit-phillibdoubleeffectindependent"></a>

### Independent · `DoubleEffect.independent`

[Original proof](../PhilLib/Ethics/DoubleEffect.lean#L57) · [Diagram](Graph.html#PhilLib.DoubleEffect.independent) · [Attribution](Derivations.md#origin-phillibdoubleeffectroutes_side)

**Structure field**  [`DoubleEffect.Case`](../PhilLib/Ethics/DoubleEffect.lean#L12) · **Carrier**  `PhilLib.DoubleEffect.Case Bool`

Causal mediation and intentional adoption can be set separately. A bridge from every mediator to a chosen means removes the unintended mediated case.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L387) · Equating all mediators with adopted means loses a cell even before proportionality is considered.
- [Lean test](../PhilLibTest/HiddenPractice.lean#L393) · All four permission conditions can vary independently on the same two descriptions.

<a id="implicit-phillibdoubleeffectmeans_block"></a>

### Implies · `DoubleEffect.means_block`

[Original proof](../PhilLib/Ethics/DoubleEffect.lean#L33) · [Diagram](Graph.html#PhilLib.DoubleEffect.means_block) · [Attribution](Derivations.md#origin-phillibdoubleeffectmeans_block)

**Structure field**  [`DoubleEffect.Case`](../PhilLib/Ethics/DoubleEffect.lean#L12) · **Carrier**  `PhilLib.DoubleEffect.Case D`

The good is an end by the aims field. Closure of intention then makes side-effect status alone sufficient to block harm as a means.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L382) · A side effect suffices to block intentional means even if the permission test fails.

<a id="implicit-phillibdoubleeffectpermitted_direct"></a>

### Compatible · `DoubleEffect.permitted_direct`

[Original proof](../PhilLib/Ethics/Involvement.lean#L80) · [Diagram](Graph.html#PhilLib.DoubleEffect.permitted_direct) · [Attribution](Derivations.md#origin-phillibdoubleeffectcommon)

**Structure field**  [`DoubleEffect.Involvement`](../PhilLib/Ethics/Involvement.lean#L18) · **Carrier**  `PhilLib.DoubleEffect.Involvement Bool Unit Bool`

Strategic involvement is not tied to the harm mediating the good. Adding that implication rules out the permitted joint witness.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L410) · If strategic injury always mediates the good, the original compatibility is lost.

<a id="implicit-phillibdoubleeffectproportion_strict"></a>

### Strict · `DoubleEffect.proportion_strict`

[Original proof](../PhilLib/Ethics/DoubleEffect.lean#L67) · [Diagram](Graph.html#PhilLib.DoubleEffect.proportion_strict) · [Attribution](Derivations.md#origin-phillibdoubleeffectproportion_strict)

**Definition**  [`DoubleEffect.Permitted`](../PhilLib/Ethics/DoubleEffect.lean#L30) · **Carrier**  `PhilLib.DoubleEffect.Case Bool`

Proportionality is a separate conjunct with no dependence on eligibility, intention or causal role. The means prohibition survives its deletion.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L382) · A side effect suffices to block intentional means even if the permission test fails.
- [Lean test](../PhilLibTest/HiddenPractice.lean#L393) · All four permission conditions can vary independently on the same two descriptions.

<a id="implicit-phillibpopulationcritical_average_reversal"></a>

### Reversal · `Population.critical_average_reversal`

[Original proof](../PhilLib/Ethics/Population.lean#L124) · [Diagram](Graph.html#PhilLib.Population.critical_average_reversal) · [Attribution](Derivations.md#origin-phillibpopulationlarger_critical_total)

**Model choice**  [`Population.Population`](../PhilLib/Ethics/Population.lean#L18) · **Carrier**  `PhilLib.Population.Population`

A suitably high initial mean leaves room for a gain above the charge but below the mean. The construction varies the initial population with the charge.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L419) · A single added life reverses the two rankings exactly in the interval above the charge and below the mean.

<a id="implicit-phillibpopulationcritical_leximin_reversal"></a>

### Reversal · `Population.critical_leximin_reversal`

[Original proof](../PhilLib/Ethics/Population.lean#L160) · [Diagram](Graph.html#PhilLib.Population.critical_leximin_reversal) · [Attribution](Derivations.md#origin-phillibpopulationtwo_average)

**Definition**  [`Population.ofTwo`](../PhilLib/Ethics/Population.lean#L151) · **Carrier**  `PhilLib.Distribution.Allocation`

Fixed size cancels the charge while the aggregate representation erases distribution. The inherited reversal concerns leximin versus total welfare.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L443) · Redistributing within a fixed aggregate can change leximin while leaving both population tests tied.

<a id="implicit-phillibpopulationfixed_average"></a>

### Equivalent · `Population.fixed_average`

[Original proof](../PhilLib/Ethics/Population.lean#L42) · [Diagram](Graph.html#PhilLib.Population.fixed_average) · [Attribution](Derivations.md#origin-phillibpopulationfixed_average)

**Structure field**  [`Population.Population`](../PhilLib/Ethics/Population.lean#L18) · **Carrier**  `PhilLib.Population.Fixed`

Positive size licenses strict cancellation after matching the sizes. A zero multiplier would erase every inequality.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L425) · Equal positive sizes exclude conflict with either total or average, for every charge.

<a id="implicit-phillibpopulationfixed_critical"></a>

### Equivalent · `Population.fixed_critical`

[Original proof](../PhilLib/Ethics/Population.lean#L50) · [Diagram](Graph.html#PhilLib.Population.fixed_critical) · [Attribution](Derivations.md#origin-phillibpopulationfixed_average)

**Model choice**  [`Population.Fixed`](../PhilLib/Ethics/Population.lean#L26) · **Carrier**  `PhilLib.Population.Fixed`

A common size makes the two critical charges equal. This cancellation needs no restriction on the coefficient.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L425) · Equal positive sizes exclude conflict with either total or average, for every charge.

<a id="implicit-phillibpopulationmere_addition_reversal"></a>

### Reversal · `Population.mere_addition_reversal`

[Original proof](../PhilLib/Ethics/Population.lean#L112) · [Diagram](Graph.html#PhilLib.Population.mere_addition_reversal) · [Attribution](Derivations.md#origin-phillibpopulationlarger_critical_total)

**Definition**  [`Population.extend`](../PhilLib/Ethics/Population.lean#L64) · **Carrier**  `PhilLib.Population.Population`

The model adds one person and a welfare increment to the aggregate. Total welfare rises while average welfare falls exactly when that increment is positive and below the prior mean.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L419) · A single added life reverses the two rankings exactly in the interval above the charge and below the mean.

<a id="implicit-phillibpopulationtwo_average"></a>

### Equivalent · `Population.two_average`

[Original proof](../PhilLib/Ethics/Population.lean#L154) · [Diagram](Graph.html#PhilLib.Population.two_average) · [Attribution](Derivations.md#origin-phillibpopulationtwo_average)

**Definition**  [`Population.ofTwo`](../PhilLib/Ethics/Population.lean#L151) · **Carrier**  `PhilLib.Distribution.Pair`

Both outcomes represent two-person totals. Equal sums tie on average even when the distribution changes.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L443) · Redistributing within a fixed aggregate can change leximin while leaving both population tests tied.

<a id="implicit-phillibpopulationzero_critical"></a>

### Equivalent · `Population.zero_critical`

[Original proof](../PhilLib/Ethics/Population.lean#L58) · [Diagram](Graph.html#PhilLib.Population.zero_critical) · [Attribution](Derivations.md#origin-phillibpopulationfixed_average)

**Definition**  [`Population.Critical`](../PhilLib/Ethics/Population.lean#L38) · **Carrier**  `PhilLib.Population.Pair`

Zero charge gives total welfare on every pair. Varying size is essential to detect any positive charge uniformly.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L430) · The charge cancels within each size. Uniform agreement across sizes forces a zero charge.

<a id="implicit-phillibsocialchoicesenrightsscopecoherence_necessary"></a>

### Implies · `SocialChoice.Sen.RightsScope.coherence_necessary`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L281) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.coherence_necessary) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscoperequired_iia)

**Definition**  [`SocialChoice.Sen.RightsScope.Coherent`](../PhilLib/Ethics/RightsScope.lean#L163) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop`

A pairwise comparison cannot change across profiles with unchanged votes. Opposite protected chains force such a change using transitivity and asymmetry alone.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L488) · The incompatible chains require the protected comparisons but no Pareto edges.

<a id="implicit-phillibsocialchoicesenrightsscopeindependent_conditions"></a>

### Independent · `SocialChoice.Sen.RightsScope.independent_conditions`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L390) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.independent_conditions) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscopedissent_safe)

**Model choice**  [`SocialChoice.Sen.RightsScope.Profile`](../PhilLib/Ethics/RightsScope.lean#L18) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop`

Coherence compares different ballots across the domain. On one safe profile coherence cannot separately fail.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L480) · Every single safe profile admits a strict independent rule on its singleton domain.

<a id="implicit-phillibsocialchoicesenrightsscopeleast_relation"></a>

### Equivalent · `SocialChoice.Sen.RightsScope.least_relation`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L63) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.least_relation) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscopeleast_relation)

**Definition**  [`SocialChoice.Sen.RightsScope.required`](../PhilLib/Ethics/RightsScope.lean#L60) · **Carrier**  `PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate`

The three-candidate table collects all mandatory edges but imposes no other comparison. Its viability therefore detects feasibility without choosing a completion.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L475) · Safety is exactly viability of the least required relation, with no completion choice.

<a id="implicit-phillibsocialchoicesenrightsscoperanking_viable"></a>

### Strict · `SocialChoice.Sen.RightsScope.ranking_viable`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L80) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.ranking_viable) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscoperanking_viable)

**Definition**  [`SocialChoice.Sen.RightsScope.Viable`](../PhilLib/Ethics/RightsScope.lean#L31) · **Carrier**  `PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate`

Existence of unbeaten options on each live menu leaves room for incomparability. The least acceptable rule can be viable without always ranking.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L498) · Weakening the output standard preserves all other requirements on this entire domain.

<a id="implicit-phillibsocialchoicesenrightsscoperequired_viable"></a>

### Implies · `SocialChoice.Sen.RightsScope.required_viable`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L302) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.required_viable) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscoperequired_viable)

**Definition**  [`SocialChoice.Sen.RightsScope.Safe`](../PhilLib/Ethics/RightsScope.lean#L44) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Profile`

Barring the two cycles suffices for viability of the required edges. Conversely viability of that specific relation already forces safety.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L475) · Safety is exactly viability of the least required relation, with no completion choice.

<a id="implicit-phillibsocialchoicesenrightsscopesafe_minimal"></a>

### MinimalConflict · `SocialChoice.Sen.RightsScope.safe_minimal`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L447) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.safe_minimal) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscopetrilemma_iff)

**Definition**  [`SocialChoice.Sen.RightsScope.RespectsPareto`](../PhilLib/Ethics/RightsScope.lean#L404) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Rule`

The deletion certificate fixes unanimity as background. Even without unanimity the two forced chains contradict ranking with rights and independence.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L488) · The incompatible chains require the protected comparisons but no Pareto edges.

<a id="implicit-phillibsocialchoicesenrightsscopestrict_domains"></a>

### Equivalent · `SocialChoice.Sen.RightsScope.strict_domains`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L289) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_domains) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscoperequired_iia)

**Definition**  [`SocialChoice.Sen.RightsScope.AdmitsIIA`](../PhilLib/Ethics/RightsScope.lean#L158) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop`

Local safety must be supplemented by consistency across equal pairwise ballots. On singleton domains no additional obstruction remains.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L480) · Every single safe profile admits a strict independent rule on its singleton domain.

<a id="implicit-phillibsocialchoicesenrightsscopestrict_feasibility"></a>

### Equivalent · `SocialChoice.Sen.RightsScope.strict_feasibility`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L232) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_feasibility) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscopeviable_safe)

**Definition**  [`SocialChoice.Sen.RightsScope.Feasible`](../PhilLib/Ethics/RightsScope.lean#L47) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Profile`

Strict ranking feasibility is tested one profile at a time. Viability of the least relation detects exactly the same safe profiles.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L475) · Safety is exactly viability of the least required relation, with no completion choice.

<a id="implicit-phillibsocialchoicesenrightsscopestrict_iia_conflict"></a>

### Conflict · `SocialChoice.Sen.RightsScope.strict_iia_conflict`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L353) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_iia_conflict) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscopedissent_safe)

**Model choice**  [`SocialChoice.Sen.RightsScope.Safe`](../PhilLib/Ethics/RightsScope.lean#L44) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Rule`

The safe domain still contains incompatible chains across profiles. The contradiction survives dropping the unanimity requirement on the social output.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L488) · The incompatible chains require the protected comparisons but no Pareto edges.

<a id="implicit-phillibsocialchoicesenrightsscopestrict_viable_domains"></a>

### Strict · `SocialChoice.Sen.RightsScope.strict_viable_domains`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L359) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_viable_domains) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscoperequired_viable)

**Definition**  [`SocialChoice.Sen.RightsScope.IIA`](../PhilLib/Ethics/RightsScope.lean#L154) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop`

Requiring one independent strict rule across profiles creates the gap. The incomplete required relation preserves independence on the whole safe domain.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L498) · Weakening the output standard preserves all other requirements on this entire domain.

<a id="implicit-phillibsocialchoicesenrightsscopeunrestricted_rules"></a>

### Equivalent · `SocialChoice.Sen.RightsScope.unrestricted_rules`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L322) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.unrestricted_rules) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscoperequired_viable)

**Definition**  [`SocialChoice.Sen.RightsScope.Acceptable`](../PhilLib/Ethics/RightsScope.lean#L150) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop`

The unrestricted ranking may vary its completion across profiles. The viable independent rule can leave extra comparisons undecided.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L498) · Weakening the output standard preserves all other requirements on this entire domain.

<a id="implicit-phillibsocialchoicesenrightsscopeviable_asymmetric"></a>

### Strict · `SocialChoice.Sen.RightsScope.viable_asymmetric`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L106) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.viable_asymmetric) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscoperanking_viable)

**Definition**  [`SocialChoice.Sen.RightsScope.Asymmetric`](../PhilLib/Ethics/RightsScope.lean#L35) · **Carrier**  `PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate`

A longer cycle is consistent with no two-way edge. In the book profile it destroys viability on the full menu.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L467) · Retaining only asymmetry permits the book votes, protected pairs and unanimity at once.

<a id="implicit-phillibsocialchoicesenrightsscopeviable_asymmetric_domains"></a>

### Strict · `SocialChoice.Sen.RightsScope.viable_asymmetric_domains`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L381) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.viable_asymmetric_domains) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscoperequired_viable)

**Definition**  [`SocialChoice.Sen.RightsScope.AdmitsIIA`](../PhilLib/Ethics/RightsScope.lean#L158) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop`

The book profile prevents viability even separately. The mandatory edges can still be kept asymmetrically, without a strict completion.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L467) · Retaining only asymmetry permits the book votes, protected pairs and unanimity at once.

<a id="implicit-phillibsocialchoicesenrightsscopeviable_domains"></a>

### Equivalent · `SocialChoice.Sen.RightsScope.viable_domains`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L311) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.viable_domains) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscoperequired_viable)

**Definition**  [`SocialChoice.Sen.RightsScope.required`](../PhilLib/Ethics/RightsScope.lean#L60) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop`

The required relation itself respects independence. Viability of its output at each admitted profile removes any need to coordinate completions.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L475) · Safety is exactly viability of the least required relation, with no completion choice.

<a id="implicit-phillibsocialchoicesenrightsscopeviable_feasibility"></a>

### Equivalent · `SocialChoice.Sen.RightsScope.viable_feasibility`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L241) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.viable_feasibility) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscopeviable_safe)

**Definition**  [`SocialChoice.Sen.RightsScope.Feasible`](../PhilLib/Ethics/RightsScope.lean#L47) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Profile`

Local completion is enough on a single safe profile. Requiring a common independent rule on a larger domain can distinguish these output standards.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L480) · Every single safe profile admits a strict independent rule on its singleton domain.

<a id="implicit-phillibsocialchoicesenrightsscopeviable_safe"></a>

### Implies · `SocialChoice.Sen.RightsScope.viable_safe`

[Original proof](../PhilLib/Ethics/RightsScope.lean#L130) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.viable_safe) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscopeviable_safe)

**Definition**  [`SocialChoice.Sen.RightsScope.Viable`](../PhilLib/Ethics/RightsScope.lean#L31) · **Carrier**  `PhilLib.SocialChoice.Sen.RightsScope.Profile`

Every required cycle persists under added comparisons and leaves the full menu without an unbeaten candidate. Asymmetry alone misses that obstruction.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L467) · Retaining only asymmetry permits the book votes, protected pairs and unanimity at once.

<a id="implicit-phillibsocialchoicesenliberal_paradox"></a>

### Trilemma · `SocialChoice.Sen.liberal_paradox`

[Original proof](../PhilLib/Ethics/LiberalParadox.lean#L59) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.liberal_paradox) · [Attribution](Derivations.md#origin-phillibsocialchoicesensame_constraints)

**Model choice**  [`SocialChoice.Sen.Order`](../PhilLib/Ethics/LiberalParadox.lean#L28) · **Carrier**  `PhilLib.SocialChoice.Sen.Order`

The carrier demands a strict ranking. An asymmetric relation can realize all three constraints by leaving the social cycle intact.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L467) · Retaining only asymmetry permits the book votes, protected pairs and unanimity at once.

<a id="implicit-phillibsocialchoicesenrights_conflict"></a>

### Conflict · `SocialChoice.Sen.rights_conflict`

[Original proof](../PhilLib/Ethics/LiberalParadox.lean#L71) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.rights_conflict) · [Attribution](Derivations.md#origin-phillibsocialchoicesensame_constraints)

**Model choice**  [`SocialChoice.Sen.Order`](../PhilLib/Ethics/LiberalParadox.lean#L28) · **Carrier**  `PhilLib.SocialChoice.Sen.Order`

Bundling both rights leaves the same cycle. Conflict needs an output condition that forbids it, even if weaker than full ranking.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L467) · Retaining only asymmetry permits the book votes, protected pairs and unanimity at once.

<a id="implicit-phillibsocialchoicesensame_constraints"></a>

### Equivalent · `SocialChoice.Sen.same_constraints`

[Original proof](../PhilLib/Ethics/LiberalParadox.lean#L39) · [Diagram](Graph.html#PhilLib.SocialChoice.Sen.same_constraints) · [Attribution](Derivations.md#origin-phillibsocialchoicesensame_constraints)

**Definition**  [`SocialChoice.Sen.Decisive`](../PhilLib/Ethics/LiberalParadox.lean#L24) · **Carrier**  `PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate`

For these ballots the rights and unanimity force precisely the cycle edges. The comparison imposes no transitivity on their extensions.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L467) · Retaining only asymmetry permits the book votes, protected pairs and unanimity at once.

<a id="implicit-phillibuniversallawwelfare_conflict"></a>

### Conflict · `UniversalLaw.welfare_conflict`

[Original proof](../PhilLib/Ethics/UniversalLaw.lean#L61) · [Diagram](Graph.html#PhilLib.UniversalLaw.welfare_conflict) · [Attribution](Derivations.md#origin-phillibuniversallawwelfare_conflict)

**Model choice**  [`UniversalLaw.borrowing`](../PhilLib/Ethics/UniversalLaw.lean#L57) · **Carrier**  `Bool`

The welfare table strictly rewards deception and universal borrowing destroys the trust condition. A welfare tie admits the viable truthful alternative.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L507) · In the same borrowing menu a tie suffices for a shared policy.

[Library · `UniversalLaw.borrowing_conflict_iff`](../PhilLib/Ethics/UniversalLaw.lean#L74)

<a id="area-foundations"></a>

## Foundations

<a id="implicit-phillibsemanticstranslationconservative_iff"></a>

### Equivalent · `Semantics.Translation.conservative_iff`

[Original proof](../PhilLib/Foundations/Reflection.lean#L23) · [Diagram](Graph.html#PhilLib.Semantics.Translation.conservative_iff) · [Attribution](Derivations.md#origin-phillibsemanticstranslationconservative_iff)

**Structure field**  [`Semantics.Translation`](../PhilLib/Foundations/Translation.lean#L18) · **Carrier**  `PhilLib.Semantics.Translation s t`

The truth law turns preservation of premises into interpretation. Reflection only needs some target refuter for each failed sentence, using classical countermodels.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L14) · Even a language that distinguishes all three points cannot refute anything at none.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L21) · Add one translated premise to a fresh extension. Interpretation survives, reflection fails.

<a id="implicit-phillibsemanticstranslationexpansion_strict"></a>

### Strict · `Semantics.Translation.expansion_strict`

[Original proof](../PhilLib/Foundations/Reflection.lean#L81) · [Diagram](Graph.html#PhilLib.Semantics.Translation.expansion_strict) · [Attribution](Derivations.md#origin-phillibsemanticstranslationconservative_iff)

**Model choice**  [`Semantics.Translation.embed`](../PhilLib/Foundations/Reflection.lean#L77) · **Carrier**  `PhilLib.Semantics.Theory (Option Bool)`

The extra sentence can exclude the all-true model without removing any refutation of an old letter. Distinguishing models by truth is weaker than isolating each by failure.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L14) · Even a language that distinguishes all three points cannot refute anything at none.

<a id="area-language"></a>

## Language

<a id="implicit-philliblanguagecharactercontingent_atuse"></a>

### Strict · `Language.Character.contingent_atUse`

[Original proof](../PhilLib/Language/Character.lean#L125) · [Diagram](Graph.html#PhilLib.Language.Character.contingent_atUse) · [Attribution](Derivations.md#origin-philliblanguagecharacteractuality_agreement)

**Model choice**  [`Language.Character.actually`](../PhilLib/Language/Character.lean#L112) · **Carrier**  `PhilLib.Language.Character.Sentence Bool Bool`

Actuality freezes the selected value within each context. Even bijective selection leaves off-diagonal pairs untested.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L92) · Context-independent sentences recover universal truth under full coverage.

<a id="implicit-philliblanguagecharacterdescriptive_scope"></a>

### Equivalent · `Language.Character.descriptive_scope`

[Original proof](../PhilLib/Language/Character.lean#L79) · [Diagram](Graph.html#PhilLib.Language.Character.descriptive_scope) · [Attribution](Derivations.md#origin-philliblanguagecharacterdescriptive_scope)

**Structure field**  [`Language.Description`](../PhilLib/Language/Descriptions.lean#L59) · **Carrier**  `C → PhilLib.Language.Description W D`

Each context supplies a unique bearer at every world. Testing predicates that track that bearer detects any change of reference.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L105) · One test predicate in one direction detects every change from a fixed bearer.

[Library · `Language.Description.single_test_iff_rigid`](../PhilLib/Language/Descriptions.lean#L118)

<a id="implicit-philliblanguagecharacterdirect_rigid"></a>

### Implies · `Language.Character.direct_rigid`

[Original proof](../PhilLib/Language/Character.lean#L57) · [Diagram](Graph.html#PhilLib.Language.Character.direct_rigid) · [Attribution](Derivations.md#origin-philliblanguagecharacterspeaker_constant)

**Definition**  [`Language.Character.denote`](../PhilLib/Language/Character.lean#L23) · **Carrier**  `PhilLib.Language.Character.Term C W D`

Each object contributes a world-independent individual. Directness places no constraint on how that individual varies with context.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L84) · Empty worlds cannot erase speaker distinctions, while empty contexts erase failure of directness.

<a id="implicit-philliblanguagecharacterdirect_strict"></a>

### Strict · `Language.Character.direct_strict`

[Original proof](../PhilLib/Language/Character.lean#L73) · [Diagram](Graph.html#PhilLib.Language.Character.direct_strict) · [Attribution](Derivations.md#origin-philliblanguagecharacterrigid_descriptive_copy)

**Model choice**  [`Language.Character.Contribution`](../PhilLib/Language/Character.lean#L18) · **Carrier**  `PhilLib.Language.Character.Term C W D`

A rigid description counts as a distinct kind of contribution, and a context is needed to witness that distinction.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L84) · Empty worlds cannot erase speaker distinctions, while empty contexts erase failure of directness.

<a id="implicit-philliblanguagecharactereverywhere_atuse"></a>

### Implies · `Language.Character.everywhere_atUse`

[Original proof](../PhilLib/Language/Character.lean#L121) · [Diagram](Graph.html#PhilLib.Language.Character.everywhere_atUse) · [Attribution](Derivations.md#origin-philliblanguagecharacteractuality_agreement)

**Definition**  [`Language.Character.Everywhere`](../PhilLib/Language/Character.lean#L109) · **Carrier**  `PhilLib.Language.Character.Sentence C W`

Universal evaluation includes every selected context-world pair, with no requirement that selection cover all worlds.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L92) · Context-independent sentences recover universal truth under full coverage.

<a id="implicit-philliblanguagecharacterrigidity_constant_independent"></a>

### Independent · `Language.Character.rigidity_constant_independent`

[Original proof](../PhilLib/Language/Character.lean#L87) · [Diagram](Graph.html#PhilLib.Language.Character.rigidity_constant_independent) · [Attribution](Derivations.md#origin-philliblanguagecharacterrigid_descriptive_copy)

**Model choice**  [`Language.Character.RigidAtUse`](../PhilLib/Language/Character.lean#L34) · **Carrier**  `PhilLib.Language.Character.Term Bool Bool Bool`

Contextual constancy compares contributions, whereas rigidity compares world values. Independent variation requires enough contexts and worlds.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L84) · Empty worlds cannot erase speaker distinctions, while empty contexts erase failure of directness.

<a id="implicit-philliblanguagecharacterspeaker_constant"></a>

### Equivalent · `Language.Character.speaker_constant`

[Original proof](../PhilLib/Language/Character.lean#L47) · [Diagram](Graph.html#PhilLib.Language.Character.speaker_constant) · [Attribution](Derivations.md#origin-philliblanguagecharacterspeaker_constant)

**Definition**  [`Language.Character.speaker`](../PhilLib/Language/Character.lean#L40) · **Carrier**  `C → D`

The object constructor preserves and reflects speaker identity even when no world exists to test denotation.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L84) · Empty worlds cannot erase speaker distinctions, while empty contexts erase failure of directness.

<a id="implicit-philliblanguagedescriptionscope_iff_rigid"></a>

### Equivalent · `Language.Description.scope_iff_rigid`

[Original proof](../PhilLib/Language/Descriptions.lean#L85) · [Diagram](Graph.html#PhilLib.Language.Description.scope_iff_rigid) · [Attribution](Derivations.md#origin-philliblanguagedescriptiondicto_iff)

**Structure field**  [`Language.Description`](../PhilLib/Language/Descriptions.lean#L59) · **Carrier**  `PhilLib.Language.Description W D`

Existence and uniqueness reduce both readings to predication. Even one direction for the bearer-tracking predicate forces rigidity.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L105) · One test predicate in one direction detects every change from a fixed bearer.

[Library · `Language.Description.single_test_iff_rigid`](../PhilLib/Language/Descriptions.lean#L118)

<a id="implicit-philliblanguagedescriptionscope_independent"></a>

### Independent · `Language.Description.scope_independent`

[Original proof](../PhilLib/Language/Descriptions.lean#L103) · [Diagram](Graph.html#PhilLib.Language.Description.scope_independent) · [Attribution](Derivations.md#origin-philliblanguagedescriptiondicto_iff)

**Model choice**  [`Language.Description.varies`](../PhilLib/Language/Descriptions.lean#L99) · **Carrier**  `Bool → Bool → Prop`

The varying bearer separates the readings only when predicates can distinguish individuals, including across worlds.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L105) · One test predicate in one direction detects every change from a fixed bearer.

[Library · `Language.Description.single_test_iff_rigid`](../PhilLib/Language/Descriptions.lean#L118)

<a id="implicit-philliblanguagedesignationguarded_iff"></a>

### Equivalent · `Language.Designation.guarded_iff`

[Original proof](../PhilLib/Language/Designation.lean#L51) · [Diagram](Graph.html#PhilLib.Language.Designation.guarded_iff) · [Attribution](Derivations.md#origin-philliblanguagedesignationgraph_iff)

**Definition**  [`Language.Designation.GuardedCode`](../PhilLib/Language/Designation.lean#L23) · **Carrier**  `PhilLib.Relation D`

All predications can inspect the candidate graph at every world. Without such tests a twin may be invisible and without access a world can drop out.

- [Lean test](../PhilLibTest/Designation.lean#L11) · Two alternatives in one world defeat every single term, even with home uniqueness.
- [Lean test](../PhilLibTest/Designation.lean#L20) · Restrict the tests to facts about worlds. One selected twin now suffices even for predication requiring a bearer at every world.
- [Lean test](../PhilLibTest/Designation.lean#L52) · Universal access lets the varying bearer match each singleton world. Home access alone loses the test of another world.

[Library · `Language.Designation.graph_iff`](../PhilLib/Language/Designation.lean#L37)

<a id="implicit-philliblanguagedesignationrequired_iff"></a>

### Equivalent · `Language.Designation.required_iff`

[Original proof](../PhilLib/Language/Designation.lean#L76) · [Diagram](Graph.html#PhilLib.Language.Designation.required_iff) · [Attribution](Derivations.md#origin-philliblanguagedesignationgraph_iff)

**Definition**  [`Language.Designation.RequiredCode`](../PhilLib/Language/Designation.lean#L27) · **Carrier**  `PhilLib.Relation D`

A tautological predication tests for an occupant in addition to the guard on the graph. Empty fibers break agreement.

- [Lean test](../PhilLibTest/Designation.lean#L38) · A term with only a home bearer represents identity by guarded predication. Requiring a bearer makes even the tautological property fail.
- [Lean test](../PhilLibTest/Designation.lean#L67) · A total representation tracks its nonconstant bearer. It accepts the diagonal property and rejects its complement on inhabited worlds.

[Library · `Language.Designation.graph_iff`](../PhilLib/Language/Designation.lean#L37)

<a id="implicit-philliblanguageexternalismwatertwin_iff"></a>

### Equivalent · `Language.Externalism.Water.twin_iff`

[Original proof](../PhilLib/Language/Externalism.lean#L189) · [Diagram](Graph.html#PhilLib.Language.Externalism.Water.twin_iff) · [Attribution](Derivations.md#origin-philliblanguageexternalismwaterextension_iff)

**Model choice**  [`Language.Externalism.Water.usage`](../PhilLib/Language/Externalism.lean#L170) · **Carrier**  `PhilLib.Language.Externalism.Water.Sample → K`

The two tokens have the same narrow state. Local samples determine extensions by a shared classifier. Distinct tokens or samples alone cannot force distinct classes, as rain and lake water illustrate.

- [Lean test](../PhilLibTest/CaseAssumptions.lean#L48) · Two distinct samples with the same constitution share the Earth extension.

<a id="implicit-philliblanguageexternalismdescriptive_twins"></a>

### Separates · `Language.Externalism.descriptive_twins`

[Original proof](../PhilLib/Language/Externalism.lean#L138) · [Diagram](Graph.html#PhilLib.Language.Externalism.descriptive_twins) · [Attribution](Derivations.md#origin-philliblanguageexternalismrigid_fixes)

**Model choice**  [`Language.Externalism.lexical`](../PhilLib/Language/Externalism.lean#L116) · **Carrier**  `PhilLib.Language.Character.Term Bool Bool Bool`

A fixed description can generate extension twins only by evaluating at different worlds where its bearer changes.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L146) · A common evaluation world blocks descriptive twins without requiring rigid meanings.

<a id="implicit-philliblanguageexternalismrigid_fixes"></a>

### Implies · `Language.Externalism.rigid_fixes`

[Original proof](../PhilLib/Language/Externalism.lean#L121) · [Diagram](Graph.html#PhilLib.Language.Externalism.rigid_fixes) · [Attribution](Derivations.md#origin-philliblanguageexternalismrigid_fixes)

**Definition**  [`Language.Externalism.lexical`](../PhilLib/Language/Externalism.lean#L116) · **Carrier**  `PhilLib.Language.Character.Term X W D`

Equal contributions are compared at the selected worlds alone. Agreement there suffices even for a globally nonrigid description.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L146) · A common evaluation world blocks descriptive twins without requiring rigid meanings.

<a id="implicit-philliblanguageexternalismtwin_trilemma"></a>

### Trilemma · `Language.Externalism.twin_trilemma`

[Original proof](../PhilLib/Language/Externalism.lean#L98) · [Diagram](Graph.html#PhilLib.Language.Externalism.twin_trilemma) · [Attribution](Derivations.md#origin-philliblanguageexternalismtwins_variation)

**Definition**  [`Language.Externalism.Fixes`](../PhilLib/Language/Externalism.lean#L26) · **Carrier**  `PhilLib.Language.Externalism.Profile Bool Unit Bool Bool`

The contradiction uses extension determination only on the actual twin pair. Equal internal states then transfer meaning and extension together.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L137) · Extension agreement just for state duplicates with equal meaning suffices to refute internalism.

<a id="implicit-philliblanguageexternalismvariation_iff"></a>

### Equivalent · `Language.Externalism.variation_iff`

[Original proof](../PhilLib/Language/Externalism.lean#L45) · [Diagram](Graph.html#PhilLib.Language.Externalism.variation_iff) · [Attribution](Derivations.md#origin-philliblanguageexternalismvariation_iff)

**Definition**  [`Language.Externalism.Variation`](../PhilLib/Language/Externalism.lean#L33) · **Carrier**  `PhilLib.Language.Externalism.Profile X I M E`

Failure of state determination yields a disagreeing pair classically, regardless of whether extensions differ.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L137) · Extension agreement just for state duplicates with equal meaning suffices to refute internalism.

<a id="implicit-philliblanguagefixedpointtruthconsistent_strict"></a>

### Strict · `Language.FixedPointTruth.consistent_strict`

[Original proof](../PhilLib/Language/TruthSupport.lean#L45) · [Diagram](Graph.html#PhilLib.Language.FixedPointTruth.consistent_strict) · [Attribution](Derivations.md#origin-philliblanguagefixedpointtruthfixed_on_grounded)

**Model choice**  [`Language.FixedPointTruth.ConsistentFix`](../PhilLib/Language/TruthSupport.lean#L10) · **Carrier**  `Unit → PhilLib.ManyValued.Value`

A glut solves self-denial transparently and is discarded only when consistency is imposed.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L465) · Both symmetric values are transparent for denial, but LP and K3 select opposite ones.

<a id="implicit-philliblanguagefixedpointtruthdenial_iff"></a>

### Equivalent · `Language.FixedPointTruth.denial_iff`

[Original proof](../PhilLib/Language/TruthSupport.lean#L37) · [Diagram](Graph.html#PhilLib.Language.FixedPointTruth.denial_iff) · [Attribution](Derivations.md#origin-philliblanguagefixedpointtruthfixed_on_grounded)

**Model choice**  [`Language.FixedPointTruth.denial`](../PhilLib/Language/TruthSupport.lean#L33) · **Carrier**  `Unit → PhilLib.ManyValued.Value`

The sole name reverses its own supports, leaving exactly the two symmetric assignments under unrestricted transparency.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L465) · Both symmetric values are transparent for denial, but LP and K3 select opposite ones.

<a id="implicit-philliblanguagefixedpointtruthgrounded_iff"></a>

### Equivalent · `Language.FixedPointTruth.grounded_iff`

[Original proof](../PhilLib/Language/FixedPointTruth.lean#L200) · [Diagram](Graph.html#PhilLib.Language.FixedPointTruth.grounded_iff) · [Attribution](Derivations.md#origin-philliblanguagefixedpointtruthgrounded_iff)

**Definition**  [`Language.FixedPointTruth.stage`](../PhilLib/Language/FixedPointTruth.lean#L123) · **Carrier**  `N`

Membership in the least support is existential over finite stages, so either polarity has its own finite witness without any global deadline.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L330) · No proposed stage settles every grounded report, even for a single fixed starting hypothesis.

<a id="implicit-philliblanguagefixedpointtruthgrounded_unique"></a>

### Implies · `Language.FixedPointTruth.grounded_unique`

[Original proof](../PhilLib/Language/TruthSupport.lean#L28) · [Diagram](Graph.html#PhilLib.Language.FixedPointTruth.grounded_unique) · [Attribution](Derivations.md#origin-philliblanguagefixedpointtruthfixed_on_grounded)

**Definition**  [`Language.FixedPointTruth.ConsistentFix`](../PhilLib/Language/TruthSupport.lean#L10) · **Carrier**  `PhilLib.Language.FixedPointTruth.Scheme A N`

Least support constrains every transparent assignment. At a grounded coordinate, consistency alone there prevents further support.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L475) · Only local consistency at a grounded coordinate is needed for agreement there.

<a id="implicit-philliblanguagefixedpointtruthgrounding_strict"></a>

### Strict · `Language.FixedPointTruth.grounding_strict`

[Original proof](../PhilLib/Language/TruthSupport.lean#L61) · [Diagram](Graph.html#PhilLib.Language.FixedPointTruth.grounding_strict) · [Attribution](Derivations.md#origin-philliblanguagefixedpointtruthfixed_on_grounded)

**Model choice**  [`Language.FixedPointTruth.UniqueConsistent`](../PhilLib/Language/TruthSupport.lean#L15) · **Carrier**  `PhilLib.Language.FixedPointTruth.Scheme Unit Unit`

The unique consistent solution to self-denial is a gap, so uniqueness can arise without support at any finite stage.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L465) · Both symmetric values are transparent for denial, but LP and K3 select opposite ones.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L475) · Only local consistency at a grounded coordinate is needed for agreement there.

<a id="implicit-philliblanguagegodelschmidtdiscovery_conflict"></a>

### Conflict · `Language.GodelSchmidt.discovery_conflict`

[Original proof](../PhilLib/Language/GodelSchmidt.lean#L139) · [Diagram](Graph.html#PhilLib.Language.GodelSchmidt.discovery_conflict) · [Attribution](Derivations.md#origin-philliblanguagegodelschmidtdescription_iff)

**Model choice**  [`Language.GodelSchmidt.relay`](../PhilLib/Language/GodelSchmidt.lean#L45) · **Carrier**  `PhilLib.Language.GodelSchmidt.Use → PhilLib.Language.GodelSchmidt.Person`

Preservation all the way to the learner matters. Deleting the final borrowing link permits the discovery assignment while also admitting a different referent. The earlier history alone does not settle the question.

- [Lean test](../PhilLibTest/CaseAssumptions.lean#L60) · Deleting only the learner's borrowing admits the discovery assignment and another referent.

<a id="implicit-philliblanguageimplicaturefactive_iff"></a>

### Equivalent · `Language.Implicature.factive_iff`

[Original proof](../PhilLib/Language/Implicature.lean#L87) · [Diagram](Graph.html#PhilLib.Language.Implicature.factive_iff) · [Attribution](Derivations.md#origin-philliblanguageimplicaturefewer_alternatives)

**Definition**  [`Language.Implicature.Strong`](../PhilLib/Language/Implicature.lean#L51) · **Carrier**  `PhilLib.Language.Implicature.View W`

Testing the proposition true just at the actual world detects its omission. Testing a fixed alternative alone need not detect it.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L174) · A particular strong denial may be correct despite excluding actuality.

<a id="implicit-philliblanguageimplicaturenorm_separation"></a>

### Separates · `Language.Implicature.norm_separation`

[Original proof](../PhilLib/Language/Implicature.lean#L196) · [Diagram](Graph.html#PhilLib.Language.Implicature.norm_separation) · [Attribution](Derivations.md#origin-philliblanguageimplicaturenorm_separation)

**Model choice**  [`Language.Implicature.Choice`](../PhilLib/Language/Implicature.lean#L23) · **Carrier**  `PhilLib.Intension PhilLib.Gettier.Ford.World`

The stronger alternative is believed but fails knowledge in the Ford scene. If the two permission tests coincide, the choices coincide.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L182) · If belief already covers relevant alternatives, knowledge and belief license the same choices.

<a id="implicit-philliblanguageimplicatureopinionated_iff"></a>

### Equivalent · `Language.Implicature.opinionated_iff`

[Original proof](../PhilLib/Language/Implicature.lean#L64) · [Diagram](Graph.html#PhilLib.Language.Implicature.opinionated_iff) · [Attribution](Derivations.md#origin-philliblanguageimplicaturefewer_alternatives)

**Definition**  [`Language.Implicature.Settled`](../PhilLib/Language/Implicature.lean#L54) · **Carrier**  `PhilLib.Language.Implicature.View W`

The weak-to-strong direction requires a settled opinion. Recovering settlement uses classical case analysis on belief.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L161) · Dropping the inhabited field permits both belief and denial, even for the competing scales.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L168) · A mixed view is unsettled even though it meets the weak condition.

<a id="implicit-philliblanguageimplicaturestrong_strict"></a>

### Strict · `Language.Implicature.strong_strict`

[Original proof](../PhilLib/Language/Implicature.lean#L156) · [Diagram](Graph.html#PhilLib.Language.Implicature.strong_strict) · [Attribution](Derivations.md#origin-philliblanguageimplicaturecompetitors)

**Model choice**  [`Language.Implicature.unsure`](../PhilLib/Language/Implicature.lean#L139) · **Carrier**  `PhilLib.Language.Implicature.View PhilLib.Language.Implicature.Outcome`

The two live outcomes disagree on universal performance, so failure to believe all falls short of believing its negation.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L168) · A mixed view is unsettled even though it meets the weak condition.

<a id="implicit-philliblanguageimplicaturestrong_weak"></a>

### Implies · `Language.Implicature.strong_weak`

[Original proof](../PhilLib/Language/Implicature.lean#L57) · [Diagram](Graph.html#PhilLib.Language.Implicature.strong_weak) · [Attribution](Derivations.md#origin-philliblanguageimplicaturefewer_alternatives)

**Structure field**  [`Language.Implicature.View`](../PhilLib/Language/Implicature.lean#L40) · **Carrier**  `PhilLib.Language.Implicature.View W`

Universal denial rules out belief only because the live alternatives contain a world.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L161) · Dropping the inhabited field permits both belief and denial, even for the competing scales.

<a id="implicit-philliblanguageimplicaturesymmetry_trilemma"></a>

### Trilemma · `Language.Implicature.symmetry_trilemma`

[Original proof](../PhilLib/Language/Implicature.lean#L164) · [Diagram](Graph.html#PhilLib.Language.Implicature.symmetry_trilemma) · [Attribution](Derivations.md#origin-philliblanguageimplicaturecompetitors)

**Structure field**  [`Language.Implicature.View`](../PhilLib/Language/Implicature.lean#L40) · **Carrier**  `PhilLib.Language.Implicature.View PhilLib.Language.Implicature.Outcome`

The alternatives cover every outcome satisfying some. Simultaneously denying them contradicts the common witness supplied by inhabitation.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L161) · Dropping the inhabited field permits both belief and denial, even for the competing scales.

<a id="implicit-philliblanguageinferentialrolecomplete_strict"></a>

### Strict · `Language.InferentialRole.complete_strict`

[Original proof](../PhilLib/Language/InferentialRole.lean#L112) · [Diagram](Graph.html#PhilLib.Language.InferentialRole.complete_strict) · [Attribution](Derivations.md#origin-philliblanguageinferentialrolesound_strict)

**Model choice**  [`Language.InferentialRole.localPractice`](../PhilLib/Language/InferentialRole.lean#L107) · **Carrier**  `PhilLib.ManyValued.Formula Bool × PhilLib.ManyValued.Formula Bool`

The role test samples one world. Equality throughout implies local agreement, while the unsampled world can distinguish formulas.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L207) · Restricting to one world still identifies distinct formulas under semantic rather than copying rules.

<a id="implicit-philliblanguageinferentialrolelocal_independence"></a>

### Independent · `Language.InferentialRole.local_independence`

[Original proof](../PhilLib/Language/InferentialRole.lean#L123) · [Diagram](Graph.html#PhilLib.Language.InferentialRole.local_independence) · [Attribution](Derivations.md#origin-philliblanguageinferentialrolesound_strict)

**Model choice**  [`Language.InferentialRole.readings`](../PhilLib/Language/InferentialRole.lean#L104) · **Carrier**  `PhilLib.ManyValued.Formula Bool × PhilLib.ManyValued.Formula Bool`

The two atoms distinguish worlds in opposite ways, allowing the two local comparisons to vary independently.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L207) · Restricting to one world still identifies distinct formulas under semantic rather than copying rules.

<a id="implicit-philliblanguageinferentialrolerepresentation"></a>

### Equivalent · `Language.InferentialRole.representation`

[Original proof](../PhilLib/Language/InferentialRole.lean#L79) · [Diagram](Graph.html#PhilLib.Language.InferentialRole.representation) · [Attribution](Derivations.md#origin-philliblanguageinferentialrolerepresentation)

**Structure field**  [`Language.InferentialRole.Practice`](../PhilLib/Language/InferentialRole.lean#L17) · **Carrier**  `S`

Taking each premise as a world recovers a rule by testing the premise itself. Without identity that test can be vacuous.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L199) · A transitive but nonreflexive practice has identical profiles without mutual permission.

<a id="implicit-philliblanguageinferentialrolerepresented_role"></a>

### Equivalent · `Language.InferentialRole.represented_role`

[Original proof](../PhilLib/Language/InferentialRole.lean#L84) · [Diagram](Graph.html#PhilLib.Language.InferentialRole.represented_role) · [Attribution](Derivations.md#origin-philliblanguageinferentialrolerepresentation)

**Definition**  [`Language.InferentialRole.fromPremise`](../PhilLib/Language/InferentialRole.lean#L76) · **Carrier**  `S × S`

Representing worlds by premises records all incoming permissions, and transitivity makes those sufficient for outgoing agreement.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L199) · A transitive but nonreflexive practice has identical profiles without mutual permission.

<a id="implicit-philliblanguageinferentialrolerole_iff"></a>

### Equivalent · `Language.InferentialRole.role_iff`

[Original proof](../PhilLib/Language/InferentialRole.lean#L40) · [Diagram](Graph.html#PhilLib.Language.InferentialRole.role_iff) · [Attribution](Derivations.md#origin-philliblanguageinferentialrolerole_iff)

**Structure field**  [`Language.InferentialRole.Practice`](../PhilLib/Language/InferentialRole.lean#L17) · **Carrier**  `S × S`

Identity lets matching incoming roles yield mutual permission. Chaining then transports both incoming and outgoing permissions.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L199) · A transitive but nonreflexive practice has identical profiles without mutual permission.

<a id="implicit-philliblanguageinferentialrolesemantic_iff"></a>

### Equivalent · `Language.InferentialRole.semantic_iff`

[Original proof](../PhilLib/Language/InferentialRole.lean#L70) · [Diagram](Graph.html#PhilLib.Language.InferentialRole.semantic_iff) · [Attribution](Derivations.md#origin-philliblanguageinferentialrolerole_iff)

**Definition**  [`Language.InferentialRole.semantic`](../PhilLib/Language/InferentialRole.lean#L25) · **Carrier**  `S × S`

Pointwise entailment already has identity and chaining, so mutual permission amounts to agreement at every tested world.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L199) · A transitive but nonreflexive practice has identical profiles without mutual permission.

<a id="implicit-philliblanguageinferentialrolesound_strict"></a>

### Strict · `Language.InferentialRole.sound_strict`

[Original proof](../PhilLib/Language/InferentialRole.lean#L91) · [Diagram](Graph.html#PhilLib.Language.InferentialRole.sound_strict) · [Attribution](Derivations.md#origin-philliblanguageinferentialrolesound_strict)

**Model choice**  [`Language.InferentialRole.SameRole`](../PhilLib/Language/InferentialRole.lean#L29) · **Carrier**  `PhilLib.ManyValued.Formula Unit × PhilLib.ManyValued.Formula Unit`

Syntactic identity respects content but distinguishes a formula from its conjunction with itself.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L207) · Restricting to one world still identifies distinct formulas under semantic rather than copying rules.

<a id="implicit-philliblanguagematerialinferencejointly_strict"></a>

### Strict · `Language.MaterialInference.jointly_strict`

[Original proof](../PhilLib/Language/MaterialInference.lean#L101) · [Diagram](Graph.html#PhilLib.Language.MaterialInference.jointly_strict) · [Attribution](Derivations.md#origin-philliblanguagematerialinferencerecovers)

**Model choice**  [`Language.MaterialInference.paired`](../PhilLib/Language/MaterialInference.lean#L81) · **Carrier**  `(PhilLib.Language.MaterialInference.Letter → Prop) × PhilLib.Language.MaterialInference.Letter`

Removing either trigger erases the joint consequence. Unary generation cannot recover a rule needing both at once.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L235) · Removing one trigger restores unary generation for all conclusions in this model.

<a id="implicit-philliblanguagematerialinferencelower"></a>

### Implies · `Language.MaterialInference.lower`

[Original proof](../PhilLib/Language/MaterialInference.lean#L68) · [Diagram](Graph.html#PhilLib.Language.MaterialInference.lower) · [Attribution](Derivations.md#origin-philliblanguagematerialinferencerecovers)

**Structure field**  [`Language.MaterialInference.Practice`](../PhilLib/Language/MaterialInference.lean#L18) · **Carrier**  `S`

Each unary conclusion lifts by monotonicity to any larger premise set. The reverse needs a single sufficient premise.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L235) · Removing one trigger restores unary generation for all conclusions in this model.

<a id="implicit-philliblanguagematerialinferencerecovers"></a>

### Equivalent · `Language.MaterialInference.recovers`

[Original proof](../PhilLib/Language/MaterialInference.lean#L59) · [Diagram](Graph.html#PhilLib.Language.MaterialInference.recovers) · [Attribution](Derivations.md#origin-philliblanguagematerialinferencerecovers)

**Definition**  [`Language.MaterialInference.generated`](../PhilLib/Language/MaterialInference.lean#L50) · **Carrier**  `S`

Extracting a singleton from existential generation forces the selected premise to be that singleton, without needing chaining.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L235) · Removing one trigger restores unary generation for all conclusions in this model.

<a id="implicit-philliblanguagematerialinferencerepresentation"></a>

### Equivalent · `Language.MaterialInference.representation`

[Original proof](../PhilLib/Language/MaterialInference.lean#L43) · [Diagram](Graph.html#PhilLib.Language.MaterialInference.representation) · [Attribution](Derivations.md#origin-philliblanguagematerialinferencemonotone)

**Structure field**  [`Language.MaterialInference.Practice`](../PhilLib/Language/MaterialInference.lean#L18) · **Carrier**  `S`

Closure under composition makes the consequences themselves a closed extension. Without it closed extensions can force extra conclusions.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L225) · With premises included but no composition, two one-step rules outrun direct consequence.

<a id="implicit-philliblanguagematerialinferencesingles"></a>

### Equivalent · `Language.MaterialInference.singles`

[Original proof](../PhilLib/Language/MaterialInference.lean#L91) · [Diagram](Graph.html#PhilLib.Language.MaterialInference.singles) · [Attribution](Derivations.md#origin-philliblanguagematerialinferencerecovers)

**Model choice**  [`Language.MaterialInference.paired`](../PhilLib/Language/MaterialInference.lean#L81) · **Carrier**  `PhilLib.Language.MaterialInference.Letter`

A singleton cannot contain both distinct trigger letters. Thus the extra rule adds no unary permission.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L235) · Removing one trigger restores unary generation for all conclusions in this model.

<a id="implicit-philliblanguagemonadicnarrow_iff"></a>

### Equivalent · `Language.Monadic.narrow_iff`

[Original proof](../PhilLib/Language/DescriptionSyntax.lean#L97) · [Diagram](Graph.html#PhilLib.Language.Monadic.narrow_iff) · [Attribution](Derivations.md#origin-philliblanguagemonadicno_rival_iff)

**Definition**  [`Language.Monadic.description`](../PhilLib/Language/DescriptionSyntax.lean#L77) · **Carrier**  `P → D → Prop`

Moving negation inside the final conjunct preserves the no-rival test, so multiple counterinstances do not suffice.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L113) · Multiple candidates defeat both embedded polarities and survive arbitrary binary expansions.

<a id="implicit-philliblanguagemonadicpositive_iff"></a>

### Equivalent · `Language.Monadic.positive_iff`

[Original proof](../PhilLib/Language/DescriptionSyntax.lean#L89) · [Diagram](Graph.html#PhilLib.Language.Monadic.positive_iff) · [Attribution](Derivations.md#origin-philliblanguagemonadicno_rival_iff)

**Definition**  [`Language.Monadic.description`](../PhilLib/Language/DescriptionSyntax.lean#L77) · **Carrier**  `P → D → Prop`

The inner quantifier compares its witness to the saved outer variable, ruling out rivals even when several objects satisfy both predicates.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L113) · Multiple candidates defeat both embedded polarities and survive arbitrary binary expansions.

<a id="implicit-philliblanguagemonadicquantifier_strict"></a>

### Strict · `Language.Monadic.quantifier_strict`

[Original proof](../PhilLib/Language/FirstOrderBridge.lean#L97) · [Diagram](Graph.html#PhilLib.Language.Monadic.quantifier_strict) · [Attribution](Derivations.md#origin-philliblanguagemonadicorders)

**Model choice**  [`Language.Monadic.dependent`](../PhilLib/Language/FirstOrderBridge.lean#L81) · **Carrier**  `Unit → Bool → Bool → Prop`

A separate witness for each input need not be uniform on two individuals. The distinction disappears on a singleton.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L127) · A single individual permits the dependent witness to be reused uniformly.

<a id="implicit-philliblanguagemonadicrelational_description"></a>

### Equivalent · `Language.Monadic.relational_description`

[Original proof](../PhilLib/Language/FirstOrderBridge.lean#L70) · [Diagram](Graph.html#PhilLib.Language.Monadic.relational_description) · [Attribution](Derivations.md#origin-philliblanguagemonadicintofo_truth)

**Definition**  [`Language.Monadic.intoFO`](../PhilLib/Language/FirstOrderBridge.lean#L27) · **Carrier**  `PhilLib.FO.Model (PhilLib.Language.Monadic.relational P B) D`

Translation preserves equality and the saved witness under binding. Binary facts cannot repair a failed unary uniqueness test.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L113) · Multiple candidates defeat both embedded polarities and survive arbitrary binary expansions.

<a id="implicit-philliblanguagemonadicscope_iff"></a>

### Equivalent · `Language.Monadic.scope_iff`

[Original proof](../PhilLib/Language/DescriptionSyntax.lean#L106) · [Diagram](Graph.html#PhilLib.Language.Monadic.scope_iff) · [Attribution](Derivations.md#origin-philliblanguagemonadicscope_iff)

**Definition**  [`Language.Monadic.description`](../PhilLib/Language/DescriptionSyntax.lean#L77) · **Carrier**  `P → D → Prop`

Sentential negation can exploit a failed no-rival test. To recover uniqueness from agreement one uses classical case analysis.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L113) · Multiple candidates defeat both embedded polarities and survive arbitrary binary expansions.

<a id="implicit-philliblanguagepartialdesignationdisappearance"></a>

### Strict · `Language.PartialDesignation.disappearance`

[Original proof](../PhilLib/Language/PartialDesignation.lean#L83) · [Diagram](Graph.html#PhilLib.Language.PartialDesignation.disappearance) · [Attribution](Derivations.md#origin-philliblanguagepartialdesignationrequired_iff)

**Model choice**  [`Language.PartialDesignation.Available`](../PhilLib/Language/PartialDesignation.lean#L22) · **Carrier**  `Bool → Option Unit`

A single possible individual ensures agreement wherever present while leaving disappearance unconstrained.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L247) · The same true predicate passes guarded evaluation but fails required evaluation.

<a id="implicit-philliblanguagepartialdesignationguarded_iff"></a>

### Equivalent · `Language.PartialDesignation.guarded_iff`

[Original proof](../PhilLib/Language/PartialDesignation.lean#L41) · [Diagram](Graph.html#PhilLib.Language.PartialDesignation.guarded_iff) · [Attribution](Derivations.md#origin-philliblanguagepartialdesignationguarded_iff)

**Definition**  [`Language.PartialDesignation.Guarded`](../PhilLib/Language/PartialDesignation.lean#L27) · **Carrier**  `W → Option D`

The fixed reading is guarded by existence too, so a disappearance creates no obligation on either side.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L247) · The same true predicate passes guarded evaluation but fails required evaluation.

<a id="implicit-philliblanguagepartialdesignationlocal_strict"></a>

### Strict · `Language.PartialDesignation.local_strict`

[Original proof](../PhilLib/Language/PartialDesignation.lean#L108) · [Diagram](Graph.html#PhilLib.Language.PartialDesignation.local_strict) · [Attribution](Derivations.md#origin-philliblanguagepartialdesignationtotal_iff)

**Model choice**  [`Language.PartialDesignation.Stable`](../PhilLib/Language/PartialDesignation.lean#L18) · **Carrier**  `Bool → Bool`

Identity accessibility makes every total designation stable because it compares each world only with itself.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L256) · For two worlds even one cross-world edge suffices to recover rigidity of total names.

<a id="implicit-philliblanguagepartialdesignationrequired_iff"></a>

### Equivalent · `Language.PartialDesignation.required_iff`

[Original proof](../PhilLib/Language/PartialDesignation.lean#L59) · [Diagram](Graph.html#PhilLib.Language.PartialDesignation.required_iff) · [Attribution](Derivations.md#origin-philliblanguagepartialdesignationrequired_iff)

**Definition**  [`Language.PartialDesignation.Required`](../PhilLib/Language/PartialDesignation.lean#L36) · **Carrier**  `W → Option D`

A constant true predicate tests persistence of reference, and identity with the source bearer tests stability.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L247) · The same true predicate passes guarded evaluation but fails required evaluation.

<a id="implicit-philliblanguagepartialdesignationtotal_iff"></a>

### Equivalent · `Language.PartialDesignation.total_iff`

[Original proof](../PhilLib/Language/PartialDesignation.lean#L97) · [Diagram](Graph.html#PhilLib.Language.PartialDesignation.total_iff) · [Attribution](Derivations.md#origin-philliblanguagepartialdesignationtotal_iff)

**Definition**  [`Language.PartialDesignation.Stable`](../PhilLib/Language/PartialDesignation.lean#L18) · **Carrier**  `PhilLib.Language.Description W D`

Total designation and unrestricted comparison recover rigidity. The identity frame cannot test changes between worlds.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L256) · For two worlds even one cross-world edge suffices to recover rigidity of total names.

<a id="implicit-philliblanguageprojectionagreement_iff"></a>

### Equivalent · `Language.Projection.agreement_iff`

[Original proof](../PhilLib/Language/Projection.lean#L139) · [Diagram](Graph.html#PhilLib.Language.Projection.agreement_iff) · [Attribution](Derivations.md#origin-philliblanguageprojectionboth_orders)

**Definition**  [`Language.Projection.Settled`](../PhilLib/Language/Projection.lean#L61) · **Carrier**  `PhilLib.Language.Projection.Inputs`

The strongest and weakest tests agree exactly when there is no successful order whose reverse fails.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L270) · A gap before a false conjunct forces exactly one order and exposes extra negated support.

<a id="implicit-philliblanguageprojectionboth_orders"></a>

### Equivalent · `Language.Projection.both_orders`

[Original proof](../PhilLib/Language/Projection.lean#L90) · [Diagram](Graph.html#PhilLib.Language.Projection.both_orders) · [Attribution](Derivations.md#origin-philliblanguageprojectionboth_orders)

**Definition**  [`Language.Projection.Both`](../PhilLib/Language/Projection.lean#L52) · **Carrier**  `PhilLib.Language.Projection.Inputs`

Each order tests its first input unconditionally. Requiring both orders therefore recovers definedness of both inputs.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L270) · A gap before a false conjunct forces exactly one order and exposes extra negated support.

<a id="implicit-philliblanguageprojectionboth_strict"></a>

### Strict · `Language.Projection.both_strict`

[Original proof](../PhilLib/Language/Projection.lean#L125) · [Diagram](Graph.html#PhilLib.Language.Projection.both_strict) · [Attribution](Derivations.md#origin-philliblanguageprojectionboth_orders)

**Model choice**  [`Language.Projection.Both`](../PhilLib/Language/Projection.lean#L52) · **Carrier**  `PhilLib.Language.Projection.Inputs`

Forward evaluation can stop after a false first input, leaving the second undefined.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L270) · A gap before a false conjunct forces exactly one order and exposes extra negated support.

<a id="implicit-philliblanguageprojectiondescription_after"></a>

### Equivalent · `Language.Projection.description_after`

[Original proof](../PhilLib/Language/Projection.lean#L151) · [Diagram](Graph.html#PhilLib.Language.Projection.description_after) · [Attribution](Derivations.md#origin-philliblanguageprojectiondescription_after)

**Definition**  [`Language.Projection.assertion`](../PhilLib/Language/Projection.lean#L22) · **Carrier**  `D → Prop`

A false initial assertion prevents the uniqueness demand from reaching the following description.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L281) · A vacuous restriction on a description can disappear after an initial denial.

<a id="implicit-philliblanguageprojectiondescription_before"></a>

### Equivalent · `Language.Projection.description_before`

[Original proof](../PhilLib/Language/Projection.lean#L159) · [Diagram](Graph.html#PhilLib.Language.Projection.description_before) · [Attribution](Derivations.md#origin-philliblanguageprojectiondescription_after)

**Definition**  [`Language.presupposing`](../PhilLib/Language/Descriptions.lean#L26) · **Carrier**  `D → Prop`

A leading description faces an unconditional uniqueness test even when the following assertion is false.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L281) · A vacuous restriction on a description can disappear after an initial denial.

<a id="implicit-philliblanguageprojectioneither_order"></a>

### Equivalent · `Language.Projection.either_order`

[Original proof](../PhilLib/Language/Projection.lean#L97) · [Diagram](Graph.html#PhilLib.Language.Projection.either_order) · [Attribution](Derivations.md#origin-philliblanguageprojectionboth_orders)

**Definition**  [`Language.Projection.Settled`](../PhilLib/Language/Projection.lean#L61) · **Carrier**  `PhilLib.Language.Projection.Inputs`

Strong denial accepts a false conjunct on either side. Choosing that side first realizes the sequential test.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L270) · A gap before a false conjunct forces exactly one order and exposes extra negated support.

<a id="implicit-philliblanguageprojectionforward_strict"></a>

### Strict · `Language.Projection.forward_strict`

[Original proof](../PhilLib/Language/Projection.lean#L132) · [Diagram](Graph.html#PhilLib.Language.Projection.forward_strict) · [Attribution](Derivations.md#origin-philliblanguageprojectionboth_orders)

**Model choice**  [`Language.Projection.Forward`](../PhilLib/Language/Projection.lean#L55) · **Carrier**  `PhilLib.Language.Projection.Inputs`

A false second input settles parallel conjunction even if a missing first input prevents sequential evaluation.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L270) · A gap before a false conjunct forces exactly one order and exposes extra negated support.

<a id="implicit-philliblanguageprojectionmiddle_iff"></a>

### Equivalent · `Language.Projection.middle_iff`

[Original proof](../PhilLib/Language/Projection.lean#L77) · [Diagram](Graph.html#PhilLib.Language.Projection.middle_iff) · [Attribution](Derivations.md#origin-philliblanguageprojectionweak_iff)

**Definition**  [`Language.Projection.middle`](../PhilLib/Language/Projection.lean#L32) · **Carrier**  `PhilLib.Language.Projection.Inputs`

A negative first input settles the result immediately, whereas a positive first input passes the burden to the second.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L270) · A gap before a false conjunct forces exactly one order and exposes extra negated support.

<a id="implicit-philliblanguageprojectionorder_independent"></a>

### Independent · `Language.Projection.order_independent`

[Original proof](../PhilLib/Language/Projection.lean#L114) · [Diagram](Graph.html#PhilLib.Language.Projection.order_independent) · [Attribution](Derivations.md#origin-philliblanguageprojectionweak_iff)

**Model choice**  [`Language.Projection.Backward`](../PhilLib/Language/Projection.lean#L58) · **Carrier**  `PhilLib.Language.Projection.Inputs`

Swapping a false input and a gap reverses which order succeeds. Both-success and both-failure also require admissible input pairs.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L270) · A gap before a false conjunct forces exactly one order and exposes extra negated support.

<a id="implicit-philliblanguageprojectionprojection_iff"></a>

### Equivalent · `Language.Projection.projection_iff`

[Original proof](../PhilLib/Language/ProjectionSyntax.lean#L105) · [Diagram](Graph.html#PhilLib.Language.Projection.projection_iff) · [Attribution](Derivations.md#origin-philliblanguageprojectionprojection_iff)

**Definition**  [`Language.Projection.Licensed`](../PhilLib/Language/ProjectionSyntax.lean#L95) · **Carrier**  `PhilLib.Intension W`

Licensing checks the second conjunct only after filtering by positive first support. A failed first test can still produce an empty update.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L309) · Opposite licensing verdicts can have identical empty updates.

<a id="implicit-philliblanguageprojectionsubstitution_iff"></a>

### Equivalent · `Language.Projection.substitution_iff`

[Original proof](../PhilLib/Language/ProjectionSyntax.lean#L55) · [Diagram](Graph.html#PhilLib.Language.Projection.substitution_iff) · [Attribution](Derivations.md#origin-philliblanguageprojectioneval_subst)

**Definition**  [`Language.Projection.Interchangeable`](../PhilLib/Language/ProjectionSyntax.lean#L50) · **Carrier**  `PhilLib.Language.Projection.Formula A × PhilLib.Language.Projection.Formula A`

The identity and negated hole already observe both polarities. Extensional evaluation then propagates equality to all frames.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L295) · Two probe frames suffice without quantifying over arbitrary substitutions.

<a id="implicit-philliblanguageprojectionupdate_conj"></a>

### Equivalent · `Language.Projection.update_conj`

[Original proof](../PhilLib/Language/ProjectionSyntax.lean#L123) · [Diagram](Graph.html#PhilLib.Language.Projection.update_conj) · [Attribution](Derivations.md#origin-philliblanguageprojectionupdate_conj)

**Definition**  [`Language.Projection.eval`](../PhilLib/Language/ProjectionSyntax.lean#L27) · **Carrier**  `W`

Positive conjunction is intersection, so sequential filtering agrees with joint filtering even when licensing fails.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L309) · Opposite licensing verdicts can have identical empty updates.

<a id="implicit-philliblanguageprojectionupdate_swap"></a>

### Equivalent · `Language.Projection.update_swap`

[Original proof](../PhilLib/Language/ProjectionSyntax.lean#L128) · [Diagram](Graph.html#PhilLib.Language.Projection.update_swap) · [Attribution](Derivations.md#origin-philliblanguageprojectionupdate_conj)

**Definition**  [`Language.Projection.eval`](../PhilLib/Language/ProjectionSyntax.lean#L27) · **Carrier**  `W`

Commuting positive intersection preserves the updated set while the separate definedness tests remain order-sensitive.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L309) · Opposite licensing verdicts can have identical empty updates.

<a id="implicit-philliblanguageprojectionweak_iff"></a>

### Equivalent · `Language.Projection.weak_iff`

[Original proof](../PhilLib/Language/Projection.lean#L64) · [Diagram](Graph.html#PhilLib.Language.Projection.weak_iff) · [Attribution](Derivations.md#origin-philliblanguageprojectionweak_iff)

**Definition**  [`Language.Projection.weak`](../PhilLib/Language/Projection.lean#L25) · **Carrier**  `PhilLib.Language.Projection.Inputs`

Weak denial checks definedness of both inputs, so even a false conjunct cannot absorb a gap.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L270) · A gap before a false conjunct forces exactly one order and exposes extra negated support.

<a id="implicit-philliblanguageprojectionordersadaptive"></a>

### Equivalent · `Language.ProjectionOrders.adaptive`

[Original proof](../PhilLib/Language/ProjectionOrders.lean#L56) · [Diagram](Graph.html#PhilLib.Language.ProjectionOrders.adaptive) · [Attribution](Derivations.md#origin-philliblanguageprojectionordersadaptive)

**Definition**  [`Language.ProjectionOrders.pair`](../PhilLib/Language/ProjectionOrders.lean#L53) · **Carrier**  `PhilLib.Intension W`

Parallel definedness for a pair allows the successful order to depend on the world.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L287) · Constant inputs suffice for uniformity on any inhabited context.

<a id="implicit-philliblanguageprojectionorderslicense"></a>

### Implies · `Language.ProjectionOrders.license`

[Original proof](../PhilLib/Language/ProjectionOrders.lean#L43) · [Diagram](Graph.html#PhilLib.Language.ProjectionOrders.license) · [Attribution](Derivations.md#origin-philliblanguageprojectionorderspreserves)

**Definition**  [`Language.ProjectionOrders.parallel`](../PhilLib/Language/ProjectionOrders.lean#L17) · **Carrier**  `PhilLib.Intension W`

Sequential success preserves both support polarities under parallel evaluation. The extra parallel falsity need not be sequentially licensed.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L270) · A gap before a false conjunct forces exactly one order and exposes extra negated support.

<a id="implicit-philliblanguageprojectionordersnegated_strict"></a>

### Strict · `Language.ProjectionOrders.negated_strict`

[Original proof](../PhilLib/Language/ProjectionOrders.lean#L124) · [Diagram](Graph.html#PhilLib.Language.ProjectionOrders.negated_strict) · [Attribution](Derivations.md#origin-philliblanguageprojectionordersuniform_strict)

**Model choice**  [`Language.ProjectionOrders.parallel`](../PhilLib/Language/ProjectionOrders.lean#L17) · **Carrier**  `PhilLib.Language.Projection.Inputs`

Negation exposes the additional negative support obtained by evaluating the second input despite a gap in the first.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L270) · A gap before a false conjunct forces exactly one order and exposes extra negated support.

<a id="implicit-philliblanguageprojectionorderssingleton"></a>

### Equivalent · `Language.ProjectionOrders.singleton`

[Original proof](../PhilLib/Language/ProjectionOrders.lean#L92) · [Diagram](Graph.html#PhilLib.Language.ProjectionOrders.singleton) · [Attribution](Derivations.md#origin-philliblanguageprojectionordersadaptive)

**Definition**  [`Language.ProjectionOrders.Uniform`](../PhilLib/Language/ProjectionOrders.lean#L73) · **Carrier**  `W → PhilLib.Language.Projection.Inputs`

In a singleton context one successful order suffices for the whole context. Agreement of inputs also permits larger contexts.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L287) · Constant inputs suffice for uniformity on any inhabited context.

<a id="implicit-philliblanguageprojectionordersuniform_iff"></a>

### Equivalent · `Language.ProjectionOrders.uniform_iff`

[Original proof](../PhilLib/Language/ProjectionOrders.lean#L78) · [Diagram](Graph.html#PhilLib.Language.ProjectionOrders.uniform_iff) · [Attribution](Derivations.md#origin-philliblanguageprojectionordersadaptive)

**Definition**  [`Language.ProjectionOrders.Uniform`](../PhilLib/Language/ProjectionOrders.lean#L73) · **Carrier**  `PhilLib.Intension W`

A single Boolean order is chosen before testing the context. No worldwise switch is available.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L287) · Constant inputs suffice for uniformity on any inhabited context.

<a id="implicit-philliblanguageprojectionordersuniform_strict"></a>

### Strict · `Language.ProjectionOrders.uniform_strict`

[Original proof](../PhilLib/Language/ProjectionOrders.lean#L105) · [Diagram](Graph.html#PhilLib.Language.ProjectionOrders.uniform_strict) · [Attribution](Derivations.md#origin-philliblanguageprojectionordersuniform_strict)

**Model choice**  [`Language.ProjectionOrders.Uniform`](../PhilLib/Language/ProjectionOrders.lean#L73) · **Carrier**  `Bool → PhilLib.Language.Projection.Inputs`

The separating context requires two worlds demanding opposite orders. Multiple worlds alone do not suffice.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L287) · Constant inputs suffice for uniformity on any inhabited context.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L270) · A gap before a false conjunct forces exactly one order and exposes extra negated support.

<a id="implicit-philliblanguagerevisiontruthagreed_runwise"></a>

### Implies · `Language.RevisionTruth.agreed_runwise`

[Original proof](../PhilLib/Language/RevisionTruth.lean#L85) · [Diagram](Graph.html#PhilLib.Language.RevisionTruth.agreed_runwise) · [Attribution](Derivations.md#origin-philliblanguagerevisiontruthgrounded_uniform)

**Definition**  [`Language.RevisionTruth.Agreed`](../PhilLib/Language/RevisionTruth.lean#L64) · **Carrier**  `N`

Agreement fixes the eventual value across starts. Stability alone permits each start to retain its own answer.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L339) · A truth teller admits opposite transparent crisp assignments at every stage.

<a id="implicit-philliblanguagerevisiontruthagreed_strict"></a>

### Strict · `Language.RevisionTruth.agreed_strict`

[Original proof](../PhilLib/Language/RevisionTruth.lean#L166) · [Diagram](Graph.html#PhilLib.Language.RevisionTruth.agreed_strict) · [Attribution](Derivations.md#origin-philliblanguagerevisiontruthreport_delay)

**Model choice**  [`Language.RevisionTruth.exampleScheme`](../PhilLib/Language/RevisionTruth.lean#L130) · **Carrier**  `PhilLib.Language.RevisionTruth.Name`

A self-affirming name preserves each initial guess forever, so runwise stability cannot identify a common limit.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L339) · A truth teller admits opposite transparent crisp assignments at every stage.

<a id="implicit-philliblanguagerevisiontruthconstant_iff"></a>

### Equivalent · `Language.RevisionTruth.constant_iff`

[Original proof](../PhilLib/Language/RevisionTruth.lean#L36) · [Diagram](Graph.html#PhilLib.Language.RevisionTruth.constant_iff) · [Attribution](Derivations.md#origin-philliblanguagerevisiontruthjump_crisp)

**Definition**  [`Language.TruthConditions.crisp`](../PhilLib/Language/TruthConditions.lean#L26) · **Carrier**  `N → Prop`

A bivalent hypothesis supplies complementary support. Transparency can then be read from the positive component alone.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L339) · A truth teller admits opposite transparent crisp assignments at every stage.

<a id="implicit-philliblanguagerevisiontruthgrounded_strict"></a>

### Strict · `Language.RevisionTruth.grounded_strict`

[Original proof](../PhilLib/Language/RevisionTruth.lean#L161) · [Diagram](Graph.html#PhilLib.Language.RevisionTruth.grounded_strict) · [Attribution](Derivations.md#origin-philliblanguagerevisiontruthreport_delay)

**Model choice**  [`Language.RevisionTruth.exampleScheme`](../PhilLib/Language/RevisionTruth.lean#L130) · **Carrier**  `PhilLib.Language.RevisionTruth.Name`

Classical revision settles excluded middle over the liar, whose partial supports never supply a designated disjunct.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L347) · Uniform revision need not settle at stage zero or add even negative support to the least value.

<a id="implicit-philliblanguagerevisiontruthgrounded_uniform"></a>

### Implies · `Language.RevisionTruth.grounded_uniform`

[Original proof](../PhilLib/Language/RevisionTruth.lean#L72) · [Diagram](Graph.html#PhilLib.Language.RevisionTruth.grounded_uniform) · [Attribution](Derivations.md#origin-philliblanguagerevisiontruthgrounded_uniform)

**Definition**  [`Language.FixedPointTruth.stage`](../PhilLib/Language/FixedPointTruth.lean#L123) · **Carrier**  `N`

Grounded support persists after its first finite witness and bounds every initial revision, without a common bound across names.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L330) · No proposed stage settles every grounded report, even for a single fixed starting hypothesis.

<a id="implicit-philliblanguagerevisiontruthtransparency_conflict"></a>

### Conflict · `Language.RevisionTruth.transparency_conflict`

[Original proof](../PhilLib/Language/RevisionTruth.lean#L172) · [Diagram](Graph.html#PhilLib.Language.RevisionTruth.transparency_conflict) · [Attribution](Derivations.md#origin-philliblanguagerevisiontruthreport_delay)

**Model choice**  [`Language.RevisionTruth.exampleScheme`](../PhilLib/Language/RevisionTruth.lean#L130) · **Carrier**  `PhilLib.Language.RevisionTruth.Name → PhilLib.ManyValued.Value`

Just the self-denying coordinate blocks classical transparency. No classical requirement on the remaining names is needed.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L354) · Classical support at the liar alone blocks even local transparency.

<a id="implicit-philliblanguagerevisiontruthuniform_agreed"></a>

### Implies · `Language.RevisionTruth.uniform_agreed`

[Original proof](../PhilLib/Language/RevisionTruth.lean#L81) · [Diagram](Graph.html#PhilLib.Language.RevisionTruth.uniform_agreed) · [Attribution](Derivations.md#origin-philliblanguagerevisiontruthgrounded_uniform)

**Definition**  [`Language.RevisionTruth.Uniform`](../PhilLib/Language/RevisionTruth.lean#L68) · **Carrier**  `N`

One deadline for the selected name supplies each start with a bound. For the converse, a countable reporting chain can delay a single signal arbitrarily across starts while the same name eventually stays false.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L325) · Hold the name fixed and vary only the initial hypothesis. Agreement can lack a common deadline.

[Library · `Language.RevisionTruth.agreed_without_uniform`](../PhilLib/Language/RevisionTruth.lean#L225)

<a id="implicit-philliblanguagesecondaryimplicatureblocked"></a>

### Equivalent · `Language.SecondaryImplicature.blocked`

[Original proof](../PhilLib/Language/SecondaryImplicature.lean#L68) · [Diagram](Graph.html#PhilLib.Language.SecondaryImplicature.blocked) · [Attribution](Derivations.md#origin-philliblanguagesecondaryimplicatureblocked)

**Model choice**  [`Language.SecondaryImplicature.Secondary`](../PhilLib/Language/SecondaryImplicature.lean#L31) · **Carrier**  `PhilLib.Intension PhilLib.Language.Implicature.Outcome`

The two rivals exhaust the asserted possibilities, leaving no world at which one can deny both.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L377) · Removing one rival permits strong denial while the same primary state faces both rivals.

<a id="implicit-philliblanguagesecondaryimplicaturecandidate_strict"></a>

### Strict · `Language.SecondaryImplicature.candidate_strict`

[Original proof](../PhilLib/Language/SecondaryImplicature.lean#L82) · [Diagram](Graph.html#PhilLib.Language.SecondaryImplicature.candidate_strict) · [Attribution](Derivations.md#origin-philliblanguagesecondaryimplicatureblocked)

**Model choice**  [`Language.SecondaryImplicature.Secondary`](../PhilLib/Language/SecondaryImplicature.lean#L31) · **Carrier**  `(PhilLib.Intension PhilLib.Language.Implicature.Outcome → Prop) × PhilLib.Intension PhilLib.Language.Implicature.Outcome`

Primary compliance allows separate failures of belief, while secondary denial must leave every other rival avoidable.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L377) · Removing one rival permits strong denial while the same primary state faces both rivals.

<a id="implicit-philliblanguagesecondaryimplicaturechoice"></a>

### Equivalent · `Language.SecondaryImplicature.choice`

[Original proof](../PhilLib/Language/SecondaryImplicature.lean#L23) · [Diagram](Graph.html#PhilLib.Language.SecondaryImplicature.choice) · [Attribution](Derivations.md#origin-philliblanguagesecondaryimplicaturechoice)

**Definition**  [`Language.SecondaryImplicature.Primary`](../PhilLib/Language/SecondaryImplicature.lean#L18) · **Carrier**  `PhilLib.Language.Implicature.View W`

The relevance filter must select only strictly stronger competitors. Treating the utterance itself as an alternative spoils the equivalence.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L367) · An unfiltered self-alternative precludes primary compliance but cannot defeat choice.

<a id="implicit-philliblanguagesecondaryimplicatureconsistency_iff"></a>

### Equivalent · `Language.SecondaryImplicature.consistency_iff`

[Original proof](../PhilLib/Language/SecondaryImplicature.lean#L41) · [Diagram](Graph.html#PhilLib.Language.SecondaryImplicature.consistency_iff) · [Attribution](Derivations.md#origin-philliblanguagesecondaryimplicaturechoice)

**Definition**  [`Language.SecondaryImplicature.Avoidable`](../PhilLib/Language/SecondaryImplicature.lean#L36) · **Carrier**  `PhilLib.Intension W`

The candidate must be among the alternatives. For each rival there must be a world satisfying the assertion and falsifying both the candidate and that rival. Witnesses may coincide.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L377) · Removing one rival permits strong denial while the same primary state faces both rivals.

<a id="implicit-philliblanguagesecondaryimplicaturejointly_impossible"></a>

### Equivalent · `Language.SecondaryImplicature.jointly_impossible`

[Original proof](../PhilLib/Language/SecondaryImplicature.lean#L112) · [Diagram](Graph.html#PhilLib.Language.SecondaryImplicature.jointly_impossible) · [Attribution](Derivations.md#origin-philliblanguagesecondaryimplicatureseparately)

**Structure field**  [`Language.Implicature.View`](../PhilLib/Language/Implicature.lean#L40) · **Carrier**  `PhilLib.Language.Implicature.View (Fin 3)`

Joint denial removes every world from the live set, violating inhabitation despite each candidate being separately avoidable.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L387) · Two singleton options on three worlds permit joint denial, while two worlds already block it.

<a id="implicit-philliblanguagesecondaryimplicatureseparately"></a>

### Equivalent · `Language.SecondaryImplicature.separately`

[Original proof](../PhilLib/Language/SecondaryImplicature.lean#L101) · [Diagram](Graph.html#PhilLib.Language.SecondaryImplicature.separately) · [Attribution](Derivations.md#origin-philliblanguagesecondaryimplicatureseparately)

**Model choice**  [`Language.SecondaryImplicature.options`](../PhilLib/Language/SecondaryImplicature.lean#L97) · **Carrier**  `PhilLib.Intension (Fin 3)`

In three worlds, a third point avoids any two singleton alternatives. This argument fails with only two worlds.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L387) · Two singleton options on three worlds permit joint denial, while two worlds already block it.

<a id="implicit-philliblanguagespeechactscommand_iff"></a>

### Equivalent · `Language.SpeechActs.command_iff`

[Original proof](../PhilLib/Language/SpeechActs.lean#L72) · [Diagram](Graph.html#PhilLib.Language.SpeechActs.command_iff) · [Attribution](Derivations.md#origin-philliblanguagespeechactscommand_iff)

**Definition**  [`Language.SpeechActs.Prepared`](../PhilLib/Language/SpeechActs.lean#L50) · **Carrier**  `PhilLib.Language.SpeechActs.Situation W`

Requests and commands share the hearer, ability and desire checks. Authority is the sole additional command condition.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L411) · Losing ability defeats both directives even with authority and actual performance.

<a id="implicit-philliblanguagespeechactscommand_strict"></a>

### Strict · `Language.SpeechActs.command_strict`

[Original proof](../PhilLib/Language/SpeechActs.lean#L95) · [Diagram](Graph.html#PhilLib.Language.SpeechActs.command_strict) · [Attribution](Derivations.md#origin-philliblanguagespeechactscommand_iff)

**Model choice**  [`Language.SpeechActs.directive`](../PhilLib/Language/SpeechActs.lean#L80) · **Carrier**  `PhilLib.Language.SpeechActs.Situation Bool`

An unauthorized speaker can meet every request condition. Assuming authority removes this separation.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L411) · Losing ability defeats both directives even with authority and actual performance.

<a id="implicit-philliblanguagespeechactsdirective_independent"></a>

### Independent · `Language.SpeechActs.directive_independent`

[Original proof](../PhilLib/Language/SpeechActs.lean#L110) · [Diagram](Graph.html#PhilLib.Language.SpeechActs.directive_independent) · [Attribution](Derivations.md#origin-philliblanguagespeechactscommand_iff)

**Model choice**  [`Language.SpeechActs.directive`](../PhilLib/Language/SpeechActs.lean#L80) · **Carrier**  `PhilLib.Language.SpeechActs.Situation Bool`

The model allows action and authority to vary separately. Fulfillment is checked only at the actual world.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L411) · Losing ability defeats both directives even with authority and actual performance.

<a id="implicit-philliblanguagespeechactsknowledge_implies"></a>

### Implies · `Language.SpeechActs.knowledge_implies`

[Original proof](../PhilLib/Language/SpeechActs.lean#L160) · [Diagram](Graph.html#PhilLib.Language.SpeechActs.knowledge_implies) · [Attribution](Derivations.md#origin-philliblanguagespeechactsbelief_felicity)

**Definition**  [`Language.SpeechActs.KnowledgeTest`](../PhilLib/Language/SpeechActs.lean#L150) · **Carrier**  `PhilLib.Intension W`

Belief is explicitly included, and truth follows from actual-world relevance. Serial belief alone cannot supply factivity.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L425) · Serial alternatives alone can support belief and relevant truth while missing actuality.

<a id="implicit-philliblanguagespeechactsknowledge_strict"></a>

### Strict · `Language.SpeechActs.knowledge_strict`

[Original proof](../PhilLib/Language/SpeechActs.lean#L184) · [Diagram](Graph.html#PhilLib.Language.SpeechActs.knowledge_strict) · [Attribution](Derivations.md#origin-philliblanguagespeechactsknowledge_strict)

**Model choice**  [`Language.SpeechActs.KnowledgeTest`](../PhilLib/Language/SpeechActs.lean#L150) · **Carrier**  `PhilLib.Intension PhilLib.Gettier.Ford.World`

An alternative outside both the belief set and actuality defeats knowledge without defeating true belief.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L182) · If belief already covers relevant alternatives, knowledge and belief license the same choices.

<a id="implicit-philliblanguagespeechactsnorms_iff"></a>

### Equivalent · `Language.SpeechActs.norms_iff`

[Original proof](../PhilLib/Language/SpeechActs.lean#L166) · [Diagram](Graph.html#PhilLib.Language.SpeechActs.norms_iff) · [Attribution](Derivations.md#origin-philliblanguagespeechactsbelief_felicity)

**Definition**  [`Language.SpeechActs.KnowledgeTest`](../PhilLib/Language/SpeechActs.lean#L150) · **Carrier**  `PhilLib.Gettier.Model W`

Truth plus belief covers exactly actuality and the belief alternatives. Unrestricted propositions can single out any uncovered relevant world.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L182) · If belief already covers relevant alternatives, knowledge and belief license the same choices.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L425) · Serial alternatives alone can support belief and relevant truth while missing actuality.

<a id="implicit-philliblanguagespeechactsnorms_independent"></a>

### Independent · `Language.SpeechActs.norms_independent`

[Original proof](../PhilLib/Language/SpeechActs.lean#L191) · [Diagram](Graph.html#PhilLib.Language.SpeechActs.norms_independent) · [Attribution](Derivations.md#origin-philliblanguagespeechactsknowledge_strict)

**Model choice**  [`Language.SpeechActs.TruthTest`](../PhilLib/Language/SpeechActs.lean#L144) · **Carrier**  `PhilLib.Intension PhilLib.Gettier.Ford.World`

Actuality outside the belief alternatives permits both false belief and unbelieved truth. Reflexive belief eliminates the former.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L425) · Serial alternatives alone can support belief and relevant truth while missing actuality.

<a id="implicit-philliblanguagespeechactspromise_iff"></a>

### Equivalent · `Language.SpeechActs.promise_iff`

[Original proof](../PhilLib/Language/SpeechActs.lean#L120) · [Diagram](Graph.html#PhilLib.Language.SpeechActs.promise_iff) · [Attribution](Derivations.md#origin-philliblanguagespeechactspromise_iff)

**Definition**  [`Language.SpeechActs.Sincere`](../PhilLib/Language/SpeechActs.lean#L58) · **Carrier**  `PhilLib.Language.SpeechActs.Situation W`

Assertion and promise sincerity inspect belief and intention respectively. Agreement on one content cannot identify the two attitudes globally.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L418) · Agreement on the performed action fails to identify the two attitude predicates.

<a id="implicit-philliblanguagespeechactspromise_independent"></a>

### Independent · `Language.SpeechActs.promise_independent`

[Original proof](../PhilLib/Language/SpeechActs.lean#L135) · [Diagram](Graph.html#PhilLib.Language.SpeechActs.promise_independent) · [Attribution](Derivations.md#origin-philliblanguagespeechactspromise_iff)

**Model choice**  [`Language.SpeechActs.undertaking`](../PhilLib/Language/SpeechActs.lean#L127) · **Carrier**  `Prop × Bool`

Performance varies independently of intention while speaker eligibility and ability are fixed as satisfied.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L418) · Agreement on the performed action fails to identify the two attitude predicates.

<a id="implicit-philliblanguagetarskiadequate_iff"></a>

### Equivalent · `Language.Tarski.adequate_iff`

[Original proof](../PhilLib/Language/Tarski.lean#L46) · [Diagram](Graph.html#PhilLib.Language.Tarski.adequate_iff) · [Attribution](Derivations.md#origin-philliblanguagetarskicopy_truth)

**Definition**  [`Language.Tarski.Adequate`](../PhilLib/Language/Tarski.lean#L42) · **Carrier**  `PhilLib.ManyValued.Formula A → Prop`

The copied object formula never consults the proposed truth predicate. Disquotation therefore fixes its value on every formula.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L483) · Omitting negation leaves conjunction, disjunction and all atomic tests intact.

<a id="implicit-philliblanguagetarskiatomic_strict"></a>

### Strict · `Language.Tarski.atomic_strict`

[Original proof](../PhilLib/Language/Tarski.lean#L74) · [Diagram](Graph.html#PhilLib.Language.Tarski.atomic_strict) · [Attribution](Derivations.md#origin-philliblanguagetarskicopy_truth)

**Model choice**  [`Language.Tarski.Adequate`](../PhilLib/Language/Tarski.lean#L42) · **Carrier**  `PhilLib.ManyValued.Formula A → Prop`

One atom makes a negated compound available whose value an atom-only test cannot constrain.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L483) · Omitting negation leaves conjunction, disjunction and all atomic tests intact.

<a id="implicit-philliblanguagetarskiclauses_iff"></a>

### Equivalent · `Language.Tarski.clauses_iff`

[Original proof](../PhilLib/Language/Tarski.lean#L62) · [Diagram](Graph.html#PhilLib.Language.Tarski.clauses_iff) · [Attribution](Derivations.md#origin-philliblanguagetarskicopy_truth)

**Definition**  [`Language.Tarski.Adequate`](../PhilLib/Language/Tarski.lean#L42) · **Carrier**  `PhilLib.ManyValued.Formula A → Prop`

Agreement on letters extends to adequate disquotation only through the recursive clauses for every connective.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L483) · Omitting negation leaves conjunction, disjunction and all atomic tests intact.

<a id="implicit-philliblanguagetarskiunique_fixed"></a>

### Equivalent · `Language.Tarski.unique_fixed`

[Original proof](../PhilLib/Language/Tarski.lean#L112) · [Diagram](Graph.html#PhilLib.Language.Tarski.unique_fixed) · [Attribution](Derivations.md#origin-philliblanguagetarskirevision_one)

**Definition**  [`Language.Tarski.typed`](../PhilLib/Language/Tarski.lean#L30) · **Carrier**  `PhilLib.ManyValued.Formula A → PhilLib.ManyValued.Value`

Typed copies contain no references to names. A single jump erases arbitrary initial support, even a glut.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L492) · Even glut and gap initializations become identical after one typed jump.

<a id="implicit-philliblanguagetransmissionmistaken_borrower"></a>

### Conflict · `Language.Transmission.mistaken_borrower`

[Original proof](../PhilLib/Language/Transmission.lean#L124) · [Diagram](Graph.html#PhilLib.Language.Transmission.mistaken_borrower) · [Attribution](Derivations.md#origin-philliblanguagetransmissiondescriptive_agreement)

**Model choice**  [`Language.Transmission.relay`](../PhilLib/Language/Transmission.lean#L120) · **Carrier**  `Bool → Bool`

The borrower description demands a different object from the inherited one. Removing the borrowing edge restores compatibility.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L519) · Removing just the transmission edge reconciles the direct assignment with local origins.

<a id="implicit-philliblanguagetransmissionpropagation"></a>

### Implies · `Language.Transmission.propagation`

[Original proof](../PhilLib/Language/Transmission.lean#L45) · [Diagram](Graph.html#PhilLib.Language.Transmission.propagation) · [Attribution](Derivations.md#origin-philliblanguagetransmissionpropagation)

**Definition**  [`Language.Transmission.Origin`](../PhilLib/Language/Transmission.lean#L23) · **Carrier**  `X → D`

Propagation uses finite derivations from a dubbing and preservation on each borrowing edge. It needs no global rootedness.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L519) · Removing just the transmission edge reconciles the direct assignment with local origins.

<a id="implicit-philliblanguagetransmissiontracking_independent"></a>

### Independent · `Language.Transmission.tracking_independent`

[Original proof](../PhilLib/Language/Transmission.lean#L135) · [Diagram](Graph.html#PhilLib.Language.Transmission.tracking_independent) · [Attribution](Derivations.md#origin-philliblanguagetransmissiontracking_independent)

**Model choice**  [`Language.Transmission.Tracks`](../PhilLib/Language/Transmission.lean#L130) · **Carrier**  `PhilLib.Language.Character.Term Bool Bool Bool`

Tracking examines actual denotations only. Even an object contribution can fail to preserve a borrowed reference.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L519) · Removing just the transmission edge reconciles the direct assignment with local origins.

<a id="implicit-philliblanguagetruthconditionsfit_iff"></a>

### Equivalent · `Language.TruthConditions.fit_iff`

[Original proof](../PhilLib/Language/TruthConditions.lean#L86) · [Diagram](Graph.html#PhilLib.Language.TruthConditions.fit_iff) · [Attribution](Derivations.md#origin-philliblanguagetruthconditionsfit_iff)

**Definition**  [`Language.TruthConditions.Fits`](../PhilLib/Language/TruthConditions.lean#L81) · **Carrier**  `A → PhilLib.Intension W`

The record supplies every formula at sampled worlds. Agreement on letters needs recursion there to govern compounds.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L500) · A nonrecursive record away from the sample does not obstruct interpretation.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L483) · Omitting negation leaves conjunction, disjunction and all atomic tests intact.

<a id="implicit-philliblanguagetruthconditionsinterpretable_iff"></a>

### Equivalent · `Language.TruthConditions.interpretable_iff`

[Original proof](../PhilLib/Language/TruthConditions.lean#L104) · [Diagram](Graph.html#PhilLib.Language.TruthConditions.interpretable_iff) · [Attribution](Derivations.md#origin-philliblanguagetruthconditionsfit_iff)

**Structure field**  [`Language.TruthConditions.Record`](../PhilLib/Language/TruthConditions.lean#L76) · **Carrier**  `PhilLib.Language.TruthConditions.Record A W`

Arbitrary world-indexed lexical values permit fitting each sampled world independently. No constraint links sampled to unsampled responses.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L500) · A nonrecursive record away from the sample does not obstruct interpretation.

<a id="implicit-philliblanguagetruthconditionsrecursive_iff"></a>

### Equivalent · `Language.TruthConditions.recursive_iff`

[Original proof](../PhilLib/Language/TruthConditions.lean#L58) · [Diagram](Graph.html#PhilLib.Language.TruthConditions.recursive_iff) · [Attribution](Derivations.md#origin-philliblanguagetruthconditionsclassical_eval)

**Definition**  [`Language.TruthConditions.Recursive`](../PhilLib/Language/TruthConditions.lean#L52) · **Carrier**  `PhilLib.ManyValued.Formula A → Prop`

The atom assignment determines compounds by structural induction only when every connective obeys its clause.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L483) · Omitting negation leaves conjunction, disjunction and all atomic tests intact.

<a id="implicit-philliblanguagetruthconditionssample_strict"></a>

### Strict · `Language.TruthConditions.sample_strict`

[Original proof](../PhilLib/Language/TruthConditions.lean#L136) · [Diagram](Graph.html#PhilLib.Language.TruthConditions.sample_strict) · [Attribution](Derivations.md#origin-philliblanguagetruthconditionsunique_iff)

**Model choice**  [`Language.TruthConditions.Fits`](../PhilLib/Language/TruthConditions.lean#L81) · **Carrier**  `Unit → PhilLib.Intension Bool`

Observing even every sentence in one world leaves an atom free to change elsewhere.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L500) · A nonrecursive record away from the sample does not obstruct interpretation.

<a id="implicit-philliblanguageuptakecertain_iff"></a>

### Equivalent · `Language.Uptake.certain_iff`

[Original proof](../PhilLib/Language/Uptake.lean#L46) · [Diagram](Graph.html#PhilLib.Language.Uptake.certain_iff) · [Attribution](Derivations.md#origin-philliblanguageuptakecoordinates)

**Structure field**  [`Language.Uptake.Hearing`](../PhilLib/Language/Uptake.lean#L13) · **Carrier**  `PhilLib.Language.Uptake.Hearing W`

Retention of the intended move follows from recognition only when some interpretation is live.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L435) · With no live interpretation, universal recognition fails to imply retention.

<a id="implicit-philliblanguageuptakecommand_iff"></a>

### Equivalent · `Language.Uptake.command_iff`

[Original proof](../PhilLib/Language/Uptake.lean#L59) · [Diagram](Graph.html#PhilLib.Language.Uptake.command_iff) · [Attribution](Derivations.md#origin-philliblanguageuptakecommand_iff)

**Model choice**  [`Language.Uptake.heard`](../PhilLib/Language/Uptake.lean#L54) · **Carrier**  `PhilLib.Language.SpeechActs.Force`

The sole interpretation already has the intended content, making equality of force sufficient in this family.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L440) · A hearer can instead get the force right and the content wrong despite full felicity.

<a id="implicit-philliblanguageuptakecoordinates"></a>

### Equivalent · `Language.Uptake.coordinates`

[Original proof](../PhilLib/Language/Uptake.lean#L35) · [Diagram](Graph.html#PhilLib.Language.Uptake.coordinates) · [Attribution](Derivations.md#origin-philliblanguageuptakecoordinates)

**Structure field**  [`Language.Uptake.Hearing`](../PhilLib/Language/Uptake.lean#L13) · **Carrier**  `PhilLib.Language.Uptake.Hearing W`

A move has just two coordinates. Sharing the intended force alone leaves room for a different content.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L440) · A hearer can instead get the force right and the content wrong despite full felicity.

<a id="implicit-philliblanguageuptakeindependence"></a>

### Independent · `Language.Uptake.independence`

[Original proof](../PhilLib/Language/Uptake.lean#L77) · [Diagram](Graph.html#PhilLib.Language.Uptake.independence) · [Attribution](Derivations.md#origin-philliblanguageuptakeindependence)

**Model choice**  [`Language.Uptake.Conditions`](../PhilLib/Language/Uptake.lean#L29) · **Carrier**  `PhilLib.Language.Uptake.Hearing Bool`

Authority governs speaker felicity independently of the live interpretation. Correct uptake is not a field of the situation.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L440) · A hearer can instead get the force right and the content wrong despite full felicity.

<a id="implicit-philliblanguageuptakemisunderstanding"></a>

### Separates · `Language.Uptake.misunderstanding`

[Original proof](../PhilLib/Language/Uptake.lean#L69) · [Diagram](Graph.html#PhilLib.Language.Uptake.misunderstanding) · [Attribution](Derivations.md#origin-philliblanguageuptakecommand_iff)

**Model choice**  [`Language.Uptake.heard`](../PhilLib/Language/Uptake.lean#L54) · **Carrier**  `PhilLib.Language.Uptake.Hearing Bool`

A unique live request may share the fulfilled content of a command while missing its force.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L440) · A hearer can instead get the force right and the content wrong despite full felicity.

<a id="implicit-philliblanguageuptakeuptake_strict"></a>

### Strict · `Language.Uptake.uptake_strict`

[Original proof](../PhilLib/Language/Uptake.lean#L88) · [Diagram](Graph.html#PhilLib.Language.Uptake.uptake_strict) · [Attribution](Derivations.md#origin-philliblanguageuptakeindependence)

**Model choice**  [`Language.Uptake.Conditions`](../PhilLib/Language/Uptake.lean#L29) · **Carrier**  `PhilLib.Language.Uptake.Hearing Bool`

The speaker can meet every condition even if the hearer misses a coordinate, so adding recognition excludes cases.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L440) · A hearer can instead get the force right and the content wrong despite full felicity.

<a id="implicit-philliblanguagedefined_iff"></a>

### Equivalent · `Language.defined_iff`

[Original proof](../PhilLib/Language/Descriptions.lean#L32) · [Diagram](Graph.html#PhilLib.Language.defined_iff) · [Attribution](Derivations.md#origin-philliblanguagedefined_iff)

**Definition**  [`Language.presupposing`](../PhilLib/Language/Descriptions.lean#L26) · **Carrier**  `D → Prop`

Both polarities require uniqueness, and classical decision of the predicate at the sole bearer supplies one of them.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L97) · Two bearers already give a gap for every predicate, including a constant one.

<a id="implicit-philliblanguageextensional_iff"></a>

### Equivalent · `Language.extensional_iff`

[Original proof](../PhilLib/Language/Boundaries.lean#L17) · [Diagram](Graph.html#PhilLib.Language.extensional_iff) · [Attribution](Derivations.md#origin-philliblanguageextensional_iff)

**Definition**  [`Determines`](../PhilLib/Logic/Determination.lean#L15) · **Carrier**  `S → Prop`

Equality of denotations partitions the signs. The representing predicate can be chosen arbitrarily outside the image.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L60) · Adding an unmentioned object makes the representing predicate nonunique, still excluding recognition.

<a id="implicit-philliblanguageguise_strict"></a>

### Strict · `Language.guise_strict`

[Original proof](../PhilLib/Language/Boundaries.lean#L22) · [Diagram](Graph.html#PhilLib.Language.guise_strict) · [Attribution](Derivations.md#origin-philliblanguageextensional_iff)

**Model choice**  [`Language.Venus.recognized`](../PhilLib/Language/Reference.lean#L46) · **Carrier**  `PhilLib.Language.Venus.Guise → Prop`

The same object has two distinguishable presentations, so recognition can separate signs that every object predicate identifies.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L60) · Adding an unmentioned object makes the representing predicate nonunique, still excluding recognition.

<a id="implicit-philliblanguagenegation_agreement"></a>

### Equivalent · `Language.negation_agreement`

[Original proof](../PhilLib/Language/Descriptions.lean#L43) · [Diagram](Graph.html#PhilLib.Language.negation_agreement) · [Attribution](Derivations.md#origin-philliblanguagedefined_iff)

**Definition**  [`Language.The`](../PhilLib/Language/Reference.lean#L55) · **Carrier**  `D → Prop`

Wide negation can succeed through nonuniqueness alone. Narrow negation still requires a bearer with no rivals.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L97) · Two bearers already give a gap for every predicate, including a constant one.

<a id="implicit-phillibsemanticsupportdescription_fixed"></a>

### Equivalent · `SemanticSupport.description_fixed`

[Original proof](../PhilLib/Language/Support.lean#L41) · [Diagram](Graph.html#PhilLib.SemanticSupport.description_fixed) · [Attribution](Derivations.md#origin-phillibsemanticsupportgap_iff)

**Definition**  [`SemanticSupport.encode`](../PhilLib/Language/Support.lean#L23) · **Carrier**  `D → Prop`

Disjointness excludes a glut, leaving failed uniqueness as the only route to a negation-fixed description value.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L465) · Both symmetric values are transparent for denial, but LP and K3 select opposite ones.

<a id="implicit-phillibsemanticsupportgap_iff"></a>

### Equivalent · `SemanticSupport.gap_iff`

[Original proof](../PhilLib/Language/Support.lean#L26) · [Diagram](Graph.html#PhilLib.SemanticSupport.gap_iff) · [Attribution](Derivations.md#origin-phillibsemanticsupportgap_iff)

**Definition**  [`Truth.Gap`](../PhilLib/Language/Truth.lean#L18) · **Carrier**  `PhilLib.ManyValued.Value`

The gap test denies each support separately, exactly denying their disjunction even when gluts are allowed.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L465) · Both symmetric values are transparent for denial, but LP and K3 select opposite ones.

<a id="implicit-phillibsemanticsupportnegated_support"></a>

### Equivalent · `SemanticSupport.negated_support`

[Original proof](../PhilLib/Language/Support.lean#L56) · [Diagram](Graph.html#PhilLib.SemanticSupport.negated_support) · [Attribution](Derivations.md#origin-phillibsemanticsupportnegated_support)

**Definition**  [`Vagueness.support`](../PhilLib/Language/Vagueness.lean#L20) · **Carrier**  `PhilLib.Intension W`

Universal negative support of a negated sentence uses double negation. On an empty domain the fixed value is a glut.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L535) · Empty precisifications yield a fixed glut with no actual disagreement.

<a id="implicit-phillibsemanticsupportpresupposition_gap"></a>

### Equivalent · `SemanticSupport.presupposition_gap`

[Original proof](../PhilLib/Language/Support.lean#L30) · [Diagram](Graph.html#PhilLib.SemanticSupport.presupposition_gap) · [Attribution](Derivations.md#origin-phillibsemanticsupportgap_iff)

**Definition**  [`SemanticSupport.encode`](../PhilLib/Language/Support.lean#L23) · **Carrier**  `D → Prop`

Encoding preserves both failures of predication. Uniqueness would supply either affirmation or denial by classical case analysis.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L97) · Two bearers already give a gap for every predicate, including a constant one.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L465) · Both symmetric values are transparent for denial, but LP and K3 select opposite ones.

<a id="implicit-phillibtruthclassical_conflict"></a>

### Conflict · `Truth.classical_conflict`

[Original proof](../PhilLib/Language/Truth.lean#L77) · [Diagram](Graph.html#PhilLib.Truth.classical_conflict) · [Attribution](Derivations.md#origin-phillibtruthk3_iff)

**Definition**  [`Truth.Liar`](../PhilLib/Language/Truth.lean#L16) · **Carrier**  `PhilLib.ManyValued.Value`

Bivalence rules out both symmetric support pairs. A one-sided transfer rule still admits an asymmetric classical value.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L459) · One direction of support transfer still permits a classical asymmetric value.

<a id="implicit-phillibtruthfixed_iff"></a>

### Equivalent · `Truth.fixed_iff`

[Original proof](../PhilLib/Language/Truth.lean#L23) · [Diagram](Graph.html#PhilLib.Truth.fixed_iff) · [Attribution](Derivations.md#origin-phillibtruthfixed_iff)

**Definition**  [`Truth.Liar`](../PhilLib/Language/Truth.lean#L16) · **Carrier**  `PhilLib.ManyValued.Value`

Negation exchanges the two supports. Extensional equality of their propositions needs agreement in both directions.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L459) · One direction of support transfer still permits a classical asymmetric value.

<a id="implicit-phillibtruthk3_iff"></a>

### Equivalent · `Truth.k3_iff`

[Original proof](../PhilLib/Language/Truth.lean#L61) · [Diagram](Graph.html#PhilLib.Truth.k3_iff) · [Attribution](Derivations.md#origin-phillibtruthk3_iff)

**Definition**  [`Truth.Gap`](../PhilLib/Language/Truth.lean#L18) · **Carrier**  `PhilLib.ManyValued.Value`

Consistency removes the jointly supported solution without demanding either polarity, leaving the gap.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L465) · Both symmetric values are transparent for denial, but LP and K3 select opposite ones.

<a id="implicit-phillibtruthliar_trilemma"></a>

### Trilemma · `Truth.liar_trilemma`

[Original proof](../PhilLib/Language/Truth.lean#L50) · [Diagram](Graph.html#PhilLib.Truth.liar_trilemma) · [Attribution](Derivations.md#origin-phillibtruthfixed_iff)

**Definition**  [`Truth.Liar`](../PhilLib/Language/Truth.lean#L16) · **Carrier**  `PhilLib.ManyValued.Value`

The conflict needs both directions of support transfer together with exhaustiveness and consistency. Each support restriction alone admits a fixed point.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L459) · One direction of support transfer still permits a classical asymmetric value.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L465) · Both symmetric values are transparent for denial, but LP and K3 select opposite ones.

<a id="implicit-phillibtruthlp_iff"></a>

### Equivalent · `Truth.lp_iff`

[Original proof](../PhilLib/Language/Truth.lean#L69) · [Diagram](Graph.html#PhilLib.Truth.lp_iff) · [Attribution](Derivations.md#origin-phillibtruthk3_iff)

**Definition**  [`Truth.Glut`](../PhilLib/Language/Truth.lean#L20) · **Carrier**  `PhilLib.ManyValued.Value`

Exhaustiveness removes the unsupported solution while permitting joint support, leaving the glut.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L465) · Both symmetric values are transparent for denial, but LP and K3 select opposite ones.

<a id="implicit-phillibtruthsolutions"></a>

### Equivalent · `Truth.solutions`

[Original proof](../PhilLib/Language/Truth.lean#L37) · [Diagram](Graph.html#PhilLib.Truth.solutions) · [Attribution](Derivations.md#origin-phillibtruthfixed_iff)

**Definition**  [`Truth.Gap`](../PhilLib/Language/Truth.lean#L18) · **Carrier**  `PhilLib.ManyValued.Value`

Classical decision of positive support separates the two fixed cases once both directions of support transfer hold.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L459) · One direction of support transfer still permits a classical asymmetric value.

<a id="implicit-phillibtruthsolvable_iff"></a>

### Equivalent · `Truth.solvable_iff`

[Original proof](../PhilLib/Language/Truth.lean#L83) · [Diagram](Graph.html#PhilLib.Truth.solvable_iff) · [Attribution](Derivations.md#origin-phillibtruthk3_iff)

**Definition**  [`Truth.Liar`](../PhilLib/Language/Truth.lean#L16) · **Carrier**  `PhilLib.ManyValued.Logic`

The classification uses the four specified support regimes. Admitting either symmetric value makes the equation solvable in that regime.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L465) · Both symmetric values are transparent for denial, but LP and K3 select opposite ones.

<a id="implicit-phillibvaguenessborderline_iff"></a>

### Equivalent · `Vagueness.borderline_iff`

[Original proof](../PhilLib/Language/Vagueness.lean#L31) · [Diagram](Graph.html#PhilLib.Vagueness.borderline_iff) · [Attribution](Derivations.md#origin-phillibvaguenessconsistent)

**Definition**  [`Vagueness.support`](../PhilLib/Language/Vagueness.lean#L20) · **Carrier**  `PhilLib.Intension W`

Failure of both universal supports gives opposite witnesses classically. On an empty domain both supports hold and no witnesses exist.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L535) · Empty precisifications yield a fixed glut with no actual disagreement.

<a id="implicit-phillibvaguenessdisagreement_iff"></a>

### Equivalent · `Vagueness.disagreement_iff`

[Original proof](../PhilLib/Language/Vagueness.lean#L57) · [Diagram](Graph.html#PhilLib.Vagueness.disagreement_iff) · [Attribution](Derivations.md#origin-phillibvaguenesskleene_implies_super)

**Definition**  [`Vagueness.SuperOr`](../PhilLib/Language/Vagueness.lean#L45) · **Carrier**  `PhilLib.Intension W`

Classical excluded middle holds at every point. The compositional test loses it only when neither side is uniform.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L542) · On one precisification the converse holds, with no restriction to excluded middle.

<a id="implicit-phillibvaguenessdisjunction_strict"></a>

### Strict · `Vagueness.disjunction_strict`

[Original proof](../PhilLib/Language/Vagueness.lean#L64) · [Diagram](Graph.html#PhilLib.Vagueness.disjunction_strict) · [Attribution](Derivations.md#origin-phillibvaguenesskleene_implies_super)

**Model choice**  [`Vagueness.SuperOr`](../PhilLib/Language/Vagueness.lean#L45) · **Carrier**  `PhilLib.Intension Bool × PhilLib.Intension Bool`

Two precisifications can support different disjuncts. A singleton cannot separate pointwise from compositional truth.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L542) · On one precisification the converse holds, with no restriction to excluded middle.

<a id="implicit-phillibvaguenesskleene_implies_super"></a>

### Implies · `Vagueness.kleene_implies_super`

[Original proof](../PhilLib/Language/Vagueness.lean#L49) · [Diagram](Graph.html#PhilLib.Vagueness.kleene_implies_super) · [Attribution](Derivations.md#origin-phillibvaguenesskleene_implies_super)

**Definition**  [`Vagueness.KleeneOr`](../PhilLib/Language/Vagueness.lean#L41) · **Carrier**  `PhilLib.Intension W × PhilLib.Intension W`

A uniformly supported disjunct supplies the same side at every precisification, without any inhabitation assumption.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L542) · On one precisification the converse holds, with no restriction to excluded middle.

<a id="implicit-phillibvaguenessuniform_strict"></a>

### Strict · `Vagueness.uniform_strict`

[Original proof](../PhilLib/Language/Boundaries.lean#L52) · [Diagram](Graph.html#PhilLib.Vagueness.uniform_strict) · [Attribution](Derivations.md#origin-phillibvaguenessuniform_strict)

**Model choice**  [`Comparison.Strict`](../PhilLib/Logic/Comparison.lean#L29) · **Carrier**  `Bool → Nat → Prop`

Two potential steps allow different precisifications to break tolerance at different indices. A single step forces a common cut.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L76) · A one-step series forces a common cut even when predicates vary elsewhere.

<a id="area-law"></a>

## Law

<a id="implicit-phillibrecognitionagreement_iff"></a>

### Equivalent · `Recognition.agreement_iff`

[Original proof](../PhilLib/Law/Validity.lean#L74) · [Diagram](Graph.html#PhilLib.Recognition.agreement_iff) · [Attribution](Derivations.md#origin-phillibrecognitionauthority_strict)

**Definition**  [`Recognition.Incorporated`](../PhilLib/Law/Validity.lean#L23) · **Carrier**  `PhilLib.Recognition.System N`

Both predicates require a recognized source. Coincidence places no constraint on the moral tests away from that extension.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L546) · Agreement on enactments leaves the two tests free to disagree elsewhere.

<a id="implicit-phillibrecognitionauthority_strict"></a>

### Strict · `Recognition.authority_strict`

[Original proof](../PhilLib/Law/Validity.lean#L62) · [Diagram](Graph.html#PhilLib.Recognition.authority_strict) · [Attribution](Derivations.md#origin-phillibrecognitionauthority_strict)

**Model choice**  [`Recognition.mixed`](../PhilLib/Law/Validity.lean#L59) · **Carrier**  `Bool`

One sourced rule survives and another is defeated. With only defective rules the nonempty stronger side required by strictness disappears.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L555) · Source authority strictly narrows the source test precisely with both a defeated and a surviving rule.

[Library · `Recognition.authority_strict_iff`](../PhilLib/Law/Validity.lean#L152)

<a id="implicit-phillibrecognitioncollateral_strict"></a>

### Strict · `Recognition.collateral_strict`

[Original proof](../PhilLib/Law/Validity.lean#L129) · [Diagram](Graph.html#PhilLib.Recognition.collateral_strict) · [Attribution](Derivations.md#origin-phillibrecognitioncollateral_iff)

**Structure field**  [`Recognition.Circumstances`](../PhilLib/Law/Validity.lean#L95) · **Carrier**  `PhilLib.Recognition.Circumstances Bool`

The defective directive has no authority and a decisive bar can override independent demands. Removing bars collapses strictness here.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L561) · Eliminating collateral demands restores one direction and eliminating prohibitions restores the other.

<a id="implicit-phillibrecognitionexclusion_iff"></a>

### Equivalent · `Recognition.exclusion_iff`

[Original proof](../PhilLib/Law/Validity.lean#L36) · [Diagram](Graph.html#PhilLib.Recognition.exclusion_iff) · [Attribution](Derivations.md#origin-phillibrecognitionincorporation_iff)

**Definition**  [`Recognition.Incorporated`](../PhilLib/Law/Validity.lean#L23) · **Carrier**  `N`

The source conjunct is retained on both sides. Rejection outside the recognized set does not identify a failed moral test.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L546) · Agreement on enactments leaves the two tests free to disagree elsewhere.

<a id="implicit-phillibrecognitionincorporation_iff"></a>

### Equivalent · `Recognition.incorporation_iff`

[Original proof](../PhilLib/Law/Validity.lean#L30) · [Diagram](Graph.html#PhilLib.Recognition.incorporation_iff) · [Attribution](Derivations.md#origin-phillibrecognitionincorporation_iff)

**Definition**  [`Recognition.Incorporated`](../PhilLib/Law/Validity.lean#L23) · **Carrier**  `PhilLib.Recognition.System N`

The strengthening adds qualification conjunctively. Only sourced directives need qualify for extensional equality.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L546) · Agreement on enactments leaves the two tests free to disagree elsewhere.

<a id="implicit-phillibrecognitionoverlap"></a>

### Compatible · `Recognition.overlap`

[Original proof](../PhilLib/Law/Validity.lean#L86) · [Diagram](Graph.html#PhilLib.Recognition.overlap) · [Attribution](Derivations.md#origin-phillibrecognitionauthority_strict)

**Model choice**  [`Recognition.mixed`](../PhilLib/Law/Validity.lean#L59) · **Carrier**  `PhilLib.Recognition.System Bool`

Combining the mixed source population with moral qualification tracking absence of grave defects permits agreement and a defeated rule together.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L555) · Source authority strictly narrows the source test precisely with both a defeated and a surviving rule.

[Library · `Recognition.authority_strict_iff`](../PhilLib/Law/Validity.lean#L152)

<a id="implicit-phillibrecognitionpractical_iff"></a>

### Equivalent · `Recognition.practical_iff`

[Original proof](../PhilLib/Law/Validity.lean#L116) · [Diagram](Graph.html#PhilLib.Recognition.practical_iff) · [Attribution](Derivations.md#origin-phillibrecognitioncollateral_iff)

**Definition**  [`Recognition.Required`](../PhilLib/Law/Validity.lean#L101) · **Carrier**  `PhilLib.Recognition.Circumstances N`

The two clauses protect opposite inclusions because an unbarred collateral route can add a requirement and a prohibition can remove one.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L561) · Eliminating collateral demands restores one direction and eliminating prohibitions restores the other.

<a id="implicit-phillibrecognitionpractical_independent"></a>

### Independent · `Recognition.practical_independent`

[Original proof](../PhilLib/Law/Validity.lean#L139) · [Diagram](Graph.html#PhilLib.Recognition.practical_independent) · [Attribution](Derivations.md#origin-phillibrecognitioncollateral_iff)

**Structure field**  [`Recognition.Circumstances`](../PhilLib/Law/Validity.lean#L95) · **Carrier**  `Bool × PhilLib.Recognition.Circumstances Bool`

Bars and collateral demands can vary independently of authority. Fixing either route to be absent restores an inclusion.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L561) · Eliminating collateral demands restores one direction and eliminating prohibitions restores the other.

<a id="implicit-phillibrecognitionunjust_iff"></a>

### Equivalent · `Recognition.unjust_iff`

[Original proof](../PhilLib/Law/Validity.lean#L66) · [Diagram](Graph.html#PhilLib.Recognition.unjust_iff) · [Attribution](Derivations.md#origin-phillibrecognitionauthority_strict)

**Definition**  [`Recognition.Authority`](../PhilLib/Law/Validity.lean#L26) · **Carrier**  `N`

Grave defect is encoded as a veto. Recovering positive defect from rejection on recognized directives uses classical double negation.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L555) · Source authority strictly narrows the source test precisely with both a defeated and a surviving rule.

[Library · `Recognition.authority_strict_iff`](../PhilLib/Law/Validity.lean#L152)

<a id="implicit-phillibstatutecomplete_iff"></a>

### Equivalent · `Statute.complete_iff`

[Original proof](../PhilLib/Law/Interpretation.lean#L29) · [Diagram](Graph.html#PhilLib.Statute.complete_iff) · [Attribution](Derivations.md#origin-phillibstatutescope_iff)

**Definition**  [`Statute.Secure`](../PhilLib/Law/Interpretation.lean#L19) · **Carrier**  `PhilLib.Statute.Method R`

Extensional recovery uses all questions, including membership in each method. Restricting the issue language can mask distinct reading sets.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L516) · If the available questions are insensitive to the reading, distinct methods agree on them.

<a id="implicit-phillibstatuteopposed_conflict"></a>

### Conflict · `Statute.opposed_conflict`

[Original proof](../PhilLib/Law/Interpretation.lean#L55) · [Diagram](Graph.html#PhilLib.Statute.opposed_conflict) · [Attribution](Derivations.md#origin-phillibstatuteopposed_conflict)

**Structure field**  [`Statute.Method`](../PhilLib/Law/Interpretation.lean#L16) · **Carrier**  `PhilLib.Statute.Method Bool`

Nonemptiness forces the two answers to concern at least one admissible reading. An inconsistent filter would secure both by vacuity.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L530) · An empty set of readings supports both verdicts under the same universal test.

<a id="implicit-phillibstatuteoverlap_iff"></a>

### Equivalent · `Statute.overlap_iff`

[Original proof](../PhilLib/Law/Interpretation.lean#L65) · [Diagram](Graph.html#PhilLib.Statute.overlap_iff) · [Attribution](Derivations.md#origin-phillibstatuteopposed_conflict)

**Definition**  [`Statute.Secure`](../PhilLib/Law/Interpretation.lean#L19) · **Carrier**  `PhilLib.Statute.Method R`

The disjointness argument can ask about membership in the first method itself. Invariant questions need not separate disjoint methods.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L516) · If the available questions are insensitive to the reading, distinct methods agree on them.

<a id="implicit-phillibstatutepurpose_intent"></a>

### Independent · `Statute.purpose_intent`

[Original proof](../PhilLib/Law/Interpretation.lean#L79) · [Diagram](Graph.html#PhilLib.Statute.purpose_intent) · [Attribution](Derivations.md#origin-phillibstatuteopposed_conflict)

**Model choice**  [`Statute.purpose`](../PhilLib/Law/Interpretation.lean#L42) · **Carrier**  `Bool → Prop`

Distinct singletons and the full issue space supply opposite verdicts plus shared truths and shared failures. Only insensitive questions erase those differences.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L516) · If the available questions are insensitive to the reading, distinct methods agree on them.

<a id="implicit-phillibstatutescope_iff"></a>

### Equivalent · `Statute.scope_iff`

[Original proof](../PhilLib/Law/Interpretation.lean#L23) · [Diagram](Graph.html#PhilLib.Statute.scope_iff) · [Attribution](Derivations.md#origin-phillibstatutescope_iff)

**Definition**  [`Statute.Secure`](../PhilLib/Law/Interpretation.lean#L19) · **Carrier**  `PhilLib.Statute.Method R`

Inclusion reverses under the universal test. Recovering inclusion of readings needs at least an issue that exposes any extra reading.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L516) · If the available questions are insensitive to the reading, distinct methods agree on them.

<a id="implicit-phillibstatutetext_strict"></a>

### Strict · `Statute.text_strict`

[Original proof](../PhilLib/Law/Interpretation.lean#L48) · [Diagram](Graph.html#PhilLib.Statute.text_strict) · [Attribution](Derivations.md#origin-phillibstatutescope_iff)

**Model choice**  [`Statute.text`](../PhilLib/Law/Interpretation.lean#L39) · **Carrier**  `Bool → Prop`

The broad text filter leaves a reading out of the purpose filter. Proper narrowing, rather than the labels of the methods, accounts for strictness.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L536) · For nested methods, strictness requires and is guaranteed by at least one excluded reading.

[Library · `Statute.narrowing_iff`](../PhilLib/Law/Interpretation.lean#L86)

<a id="area-logic"></a>

## Logic

<a id="implicit-phillibckextensions_independent"></a>

### Independent · `CK.extensions_independent`

[Original proof](../PhilLib/Logic/ConditionalCalculus.lean#L176) · [Diagram](Graph.html#PhilLib.CK.extensions_independent) · [Attribution](Derivations.md#origin-phillibckselection_independence)

**Definition**  [`CK.extra`](../PhilLib/Logic/ConditionalCalculus.lean#L119) · **Carrier**  `PhilLib.CK.Formula Bool`

The syntactic separation uses soundness on permissive selections. Pinning selection to the antecedent validates both schemes at once.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L49) · Requiring all and only antecedent worlds validates both extensions, including on tied rows.

<a id="implicit-phillibckid_iff"></a>

### Equivalent · `CK.id_iff`

[Original proof](../PhilLib/Logic/ConditionalCalculus.lean#L134) · [Diagram](Graph.html#PhilLib.CK.id_iff) · [Attribution](Derivations.md#origin-phillibckid_iff)

**Definition**  [`CK.Validates`](../PhilLib/Logic/ConditionalCalculus.lean#L124) · **Carrier**  `PhilLib.Counterfactual.Selection W`

An atom can name any antecedent, so ID detects selecting a nonmember. The soundness direction needs no atom witness.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L49) · Requiring all and only antecedent worlds validates both extensions, including on tied rows.

<a id="implicit-phillibckmp_iff"></a>

### Equivalent · `CK.mp_iff`

[Original proof](../PhilLib/Logic/ConditionalCalculus.lean#L145) · [Diagram](Graph.html#PhilLib.CK.mp_iff) · [Attribution](Derivations.md#origin-phillibckid_iff)

**Definition**  [`CK.Centered`](../PhilLib/Logic/ConditionalCalculus.lean#L131) · **Carrier**  `PhilLib.Counterfactual.Selection W`

Two independently valued letters can name the antecedent and its selection, forcing self-selection without uniqueness.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L56) · A uniform tie keeps conditional detachment but defeats the converse from actual truth.

<a id="implicit-phillibckranked_mp"></a>

### Equivalent · `CK.ranked_mp`

[Original proof](../PhilLib/Logic/ConditionalCalculus.lean#L158) · [Diagram](Graph.html#PhilLib.CK.ranked_mp) · [Attribution](Derivations.md#origin-phillibckid_iff)

**Definition**  [`Counterfactual.WeakCenter`](../PhilLib/Logic/Conditionals.lean#L33) · **Carrier**  `W → W → Nat`

Closest retains all minima, so selecting the actual point for every true antecedent requires only a weak minimum.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L56) · A uniform tie keeps conditional detachment but defeats the converse from actual truth.

<a id="implicit-phillibckselection_independence"></a>

### Independent · `CK.selection_independence`

[Original proof](../PhilLib/Logic/ConditionalCalculus.lean#L166) · [Diagram](Graph.html#PhilLib.CK.selection_independence) · [Attribution](Derivations.md#origin-phillibckselection_independence)

**Definition**  [`CK.Success`](../PhilLib/Logic/ConditionalCalculus.lean#L128) · **Carrier**  `PhilLib.Counterfactual.Selection Unit`

Success controls selected outsiders while centering controls omitted actual points. Requiring the exact antecedent extension settles both.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L49) · Requiring all and only antecedent worlds validates both extensions, including on tied rows.

<a id="implicit-phillibclosenessalternating"></a>

### Separates · `Closeness.alternating`

[Original proof](../PhilLib/Logic/Limit.lean#L144) · [Diagram](Graph.html#PhilLib.Closeness.alternating) · [Attribution](Derivations.md#origin-phillibclosenessno_ties)

**Model choice**  [`Closeness.change`](../PhilLib/Logic/Limit.lean#L106) · **Carrier**  `PhilLib.Intension (Option Nat)`

Missing minima explain both vacuous verdicts. Failure of both sphere alternatives also needs a consequent that never stabilizes on the changed worlds.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L141) · A single initial exception leaves a positive sphere even though both minima tests pass.

<a id="implicit-phillibclosenessdefeats"></a>

### Equivalent · `Closeness.defeats`

[Original proof](../PhilLib/Logic/Limit.lean#L43) · [Diagram](Graph.html#PhilLib.Closeness.defeats) · [Attribution](Derivations.md#origin-phillibclosenessdefeats)

**Structure field**  [`Closeness.Order`](../PhilLib/Logic/Limit.lean#L19) · **Carrier**  `PhilLib.Intension W`

Reflexivity makes the cutoff good. Totality turns exclusion of a bad rival from the cutoff into strict defeat.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L117) · Equality is reflexive and transitive. A good cutoff need not beat an incomparable bad point.

<a id="implicit-phillibclosenesseventual"></a>

### Equivalent · `Closeness.eventual`

[Original proof](../PhilLib/Logic/Limit.lean#L124) · [Diagram](Graph.html#PhilLib.Closeness.eventual) · [Attribution](Derivations.md#origin-phillibclosenessno_minimum)

**Model choice**  [`Closeness.approach`](../PhilLib/Logic/Limit.lean#L94) · **Carrier**  `PhilLib.Intension (Option Nat)`

Excluding none and reversing the natural order make the cutoff a whole tail of indices. An initial exception can be ignored.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L141) · A single initial exception leaves a positive sphere even though both minima tests pass.

<a id="implicit-phillibclosenesslimit_iff"></a>

### Equivalent · `Closeness.limit_iff`

[Original proof](../PhilLib/Logic/Limit.lean#L65) · [Diagram](Graph.html#PhilLib.Closeness.limit_iff) · [Attribution](Derivations.md#origin-phillibclosenesslimit_iff)

**Definition**  [`Closeness.Limit`](../PhilLib/Logic/Limit.lean#L38) · **Carrier**  `PhilLib.Intension W`

An attained minimum supplies a sphere via transitivity. With a live antecedent, testing falsity exposes vacuous minima by reflexivity.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L134) · Restrict change to a finite initial segment. Its last index is attained in the same order.

<a id="implicit-phillibclosenessranked"></a>

### Equivalent · `Closeness.ranked`

[Original proof](../PhilLib/Logic/Limit.lean#L88) · [Diagram](Graph.html#PhilLib.Closeness.ranked) · [Attribution](Derivations.md#origin-phillibclosenesslimit_iff)

**Definition**  [`Closeness.byRank`](../PhilLib/Logic/Limit.lean#L83) · **Carrier**  `PhilLib.Intension W`

Natural ranks guarantee attainment even with ties. The comparison only needs attainment for this antecedent, which can also hold in the approach order.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L134) · Restrict change to a finite initial segment. Its last index is attained in the same order.

<a id="implicit-phillibclosenessstricter"></a>

### Strict · `Closeness.stricter`

[Original proof](../PhilLib/Logic/Limit.lean#L116) · [Diagram](Graph.html#PhilLib.Closeness.stricter) · [Attribution](Derivations.md#origin-phillibclosenessno_minimum)

**Model choice**  [`Closeness.approach`](../PhilLib/Logic/Limit.lean#L94) · **Carrier**  `PhilLib.Intension (Option Nat)`

The live changed worlds approach the center without attaining it, making every minima test pass. Bounding their indices restores a minimum.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L134) · Restrict change to a finite initial segment. Its last index is attained in the same order.

<a id="implicit-phillibclosenessto_minima"></a>

### Implies · `Closeness.to_minima`

[Original proof](../PhilLib/Logic/Limit.lean#L57) · [Diagram](Graph.html#PhilLib.Closeness.to_minima) · [Attribution](Derivations.md#origin-phillibclosenessdefeats)

**Definition**  [`Closeness.Nearest`](../PhilLib/Logic/Limit.lean#L30) · **Carrier**  `PhilLib.Intension W`

A nearest point is below every antecedent cutoff by definition, so the forward direction survives without totality or transitivity.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L126) · Retain only the cutoff clause and the defining comparison for a least point.

<a id="implicit-phillibcounterfactualthreeworldsranked_to_material"></a>

### Strict · `Counterfactual.ThreeWorlds.ranked_to_material`

[Original proof](../PhilLib/Logic/Conditionals.lean#L113) · [Diagram](Graph.html#PhilLib.Counterfactual.ThreeWorlds.ranked_to_material) · [Attribution](Derivations.md#origin-phillibcounterfactualthreeworldscentered)

**Model choice**  [`Counterfactual.ThreeWorlds.distance`](../PhilLib/Logic/Counterfactual.lean#L102) · **Carrier**  `PhilLib.Counterfactual.Case (Option Bool)`

The actual antecedent can fail while a closest changed world falsifies the consequent. Tied alternatives are dispensable for this gap.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L81) · One nonactual antecedent suffices for both gaps with the material conditional.

<a id="implicit-phillibcounterfactualthreeworldsstrict_to_material"></a>

### Strict · `Counterfactual.ThreeWorlds.strict_to_material`

[Original proof](../PhilLib/Logic/Conditionals.lean#L120) · [Diagram](Graph.html#PhilLib.Counterfactual.ThreeWorlds.strict_to_material) · [Attribution](Derivations.md#origin-phillibcounterfactualthreeworldscentered)

**Definition**  [`Counterfactual.Material`](../PhilLib/Logic/Conditionals.lean#L30) · **Carrier**  `PhilLib.Counterfactual.Case (Option Bool)`

Material truth inspects just the point, so a second antecedent world suffices to break universal implication independently of any ranking.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L81) · One nonactual antecedent suffices for both gaps with the material conditional.

<a id="implicit-phillibcounterfactualthreeworldsstrict_to_ranked"></a>

### Strict · `Counterfactual.ThreeWorlds.strict_to_ranked`

[Original proof](../PhilLib/Logic/Conditionals.lean#L104) · [Diagram](Graph.html#PhilLib.Counterfactual.ThreeWorlds.strict_to_ranked) · [Attribution](Derivations.md#origin-phillibcounterfactualthreeworldscentered)

**Model choice**  [`Counterfactual.ThreeWorlds.distance`](../PhilLib/Logic/Counterfactual.lean#L102) · **Carrier**  `PhilLib.Counterfactual.Case (Option Bool)`

A more distant antecedent world can refute the consequent outside the closest set. A flat row removes this source of strictness.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L71) · A two-point nonconstant row hides a counterexample that reappears after flattening.

<a id="implicit-phillibcounterfactualmodus_ponens_iff"></a>

### Equivalent · `Counterfactual.modus_ponens_iff`

[Original proof](../PhilLib/Logic/Conditionals.lean#L43) · [Diagram](Graph.html#PhilLib.Counterfactual.modus_ponens_iff) · [Attribution](Derivations.md#origin-phillibcounterfactualuniversal_implies_ranked)

**Definition**  [`Counterfactual.WeakCenter`](../PhilLib/Logic/Conditionals.lean#L33) · **Carrier**  `W → W → Nat`

All rank-cut consequents are available to detect an actual world above the minimum. Ties preserve modus ponens.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L56) · A uniform tie keeps conditional detachment but defeats the converse from actual truth.

<a id="implicit-phillibcounterfactualsingle_iff"></a>

### Equivalent · `Counterfactual.single_iff`

[Original proof](../PhilLib/Logic/SelectionMaps.lean#L22) · [Diagram](Graph.html#PhilLib.Counterfactual.single_iff) · [Attribution](Derivations.md#origin-phillibcounterfactualsingle_iff)

**Definition**  [`Counterfactual.Single`](../PhilLib/Logic/SelectionMaps.lean#L18) · **Carrier**  `PhilLib.Counterfactual.Selection W`

Excluded middle with arbitrary consequents distinguishes two selections, but it supplies no selected world by itself.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L89) · Success and existence still permit two distinguishable selections.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L98) · Even for a true antecedent the empty row accepts falsity and satisfies excluded middle.

<a id="implicit-phillibcounterfactualsingle_strict"></a>

### Strict · `Counterfactual.single_strict`

[Original proof](../PhilLib/Logic/SelectionMaps.lean#L31) · [Diagram](Graph.html#PhilLib.Counterfactual.single_strict) · [Attribution](Derivations.md#origin-phillibcounterfactualsingle_iff)

**Definition**  [`Counterfactual.CEM`](../PhilLib/Logic/Counterfactual.lean#L25) · **Carrier**  `PhilLib.Counterfactual.Selection W`

The empty selection satisfies both conditional alternatives vacuously and defeats the existence part of being single.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L98) · Even for a true antecedent the empty row accepts falsity and satisfies excluded middle.

<a id="implicit-phillibcounterfactualtrue_antecedent_iff"></a>

### Equivalent · `Counterfactual.true_antecedent_iff`

[Original proof](../PhilLib/Logic/Conditionals.lean#L53) · [Diagram](Graph.html#PhilLib.Counterfactual.true_antecedent_iff) · [Attribution](Derivations.md#origin-phillibcounterfactualuniversal_implies_ranked)

**Definition**  [`Counterfactual.Center`](../PhilLib/Logic/Conditionals.lean#L36) · **Carrier**  `W → W → Nat`

The converse from actual truth can fail at a tied rival because the language can single out the actual point.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L56) · A uniform tie keeps conditional detachment but defeats the converse from actual truth.

<a id="implicit-phillibcounterfactualuniversal_iff_flat"></a>

### Equivalent · `Counterfactual.universal_iff_flat`

[Original proof](../PhilLib/Logic/Conditionals.lean#L83) · [Diagram](Graph.html#PhilLib.Counterfactual.universal_iff_flat) · [Attribution](Derivations.md#origin-phillibcounterfactualuniversal_implies_ranked)

**Definition**  [`Counterfactual.Ranked`](../PhilLib/Logic/Conditionals.lean#L26) · **Carrier**  `W → W → Nat`

A nonconstant rank row hides a higher-ranked antecedent member. Admitting all consequents lets the comparison detect every such omission.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L71) · A two-point nonconstant row hides a counterexample that reappears after flattening.

<a id="implicit-phillibcounterfactualuniversal_implies_ranked"></a>

### Implies · `Counterfactual.universal_implies_ranked`

[Original proof](../PhilLib/Logic/Conditionals.lean#L39) · [Diagram](Graph.html#PhilLib.Counterfactual.universal_implies_ranked) · [Attribution](Derivations.md#origin-phillibcounterfactualuniversal_implies_ranked)

**Definition**  [`Counterfactual.Universal`](../PhilLib/Logic/Conditionals.lean#L23) · **Carrier**  `PhilLib.Counterfactual.Case W`

Universal truth transfers through membership alone. Neither a ranking nor nonempty selection is required.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L65) · Drop ranking altogether. Local success on the chosen row suffices.

<a id="implicit-phillibdefeasiblecumulative_iff"></a>

### Equivalent · `Defeasible.cumulative_iff`

[Original proof](../PhilLib/Logic/Defeasible.lean#L54) · [Diagram](Graph.html#PhilLib.Defeasible.cumulative_iff) · [Attribution](Derivations.md#origin-phillibdefeasiblerow)

**Definition**  [`Defeasible.Cumulative`](../PhilLib/Logic/Defeasible.lean#L41) · **Carrier**  `PhilLib.BeliefRevision.Change W`

One inclusion comes from Cut and the other from Cautious by testing the selected sets themselves. Input success is dispensable.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L106) · Constant all-world output is cumulative and monotone while violating revision success.

<a id="implicit-phillibdefeasiblemonotone_iff"></a>

### Equivalent · `Defeasible.monotone_iff`

[Original proof](../PhilLib/Logic/Defeasible.lean#L48) · [Diagram](Graph.html#PhilLib.Defeasible.monotone_iff) · [Attribution](Derivations.md#origin-phillibdefeasiblerow)

**Definition**  [`Defeasible.Monotone`](../PhilLib/Logic/Defeasible.lean#L23) · **Carrier**  `PhilLib.BeliefRevision.Change W`

Recovering inclusion uses the earlier output as an admissible conclusion. Constant outputs meet both tests even when revision ignores the input.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L106) · Constant all-world output is cumulative and monotone while violating revision success.

<a id="implicit-phillibdefeasiblerow"></a>

### Equivalent · `Defeasible.row`

[Original proof](../PhilLib/Logic/Defeasible.lean#L44) · [Diagram](Graph.html#PhilLib.Defeasible.row) · [Attribution](Derivations.md#origin-phillibdefeasiblerow)

**Definition**  [`Defeasible.Accept`](../PhilLib/Logic/Defeasible.lean#L20) · **Carrier**  `PhilLib.Intension W`

Acceptance and the conditional use the same universal test over one selection row, including the vacuous empty case.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L98) · Even for a true antecedent the empty row accepts falsity and satisfies excluded middle.

<a id="implicit-phillibfofreeeg_iff"></a>

### Equivalent · `FO.Free.eg_iff`

[Original proof](../PhilLib/Logic/Free.lean#L136) · [Diagram](Graph.html#PhilLib.FO.Free.eg_iff) · [Attribution](Derivations.md#origin-phillibfofreeui_iff)

**Definition**  [`FO.Free.EG`](../PhilLib/Logic/Free.lean#L114) · **Carrier**  `PhilLib.FO.Term L V`

Equality to the weakened term forces any existential witness to be its very value. A nonempty inner domain alone cannot license generalization.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L154) · Keep an inhabited inner domain and place a variable outside it. All three policies diverge.

<a id="implicit-phillibfofreenegative_identity"></a>

### Equivalent · `FO.Free.negative_identity`

[Original proof](../PhilLib/Logic/Free.lean#L90) · [Diagram](Graph.html#PhilLib.FO.Free.negative_identity) · [Attribution](Derivations.md#origin-phillibfofreenegative_identity)

**Definition**  [`FO.Free.assess`](../PhilLib/Logic/Free.lean#L33) · **Carrier**  `PhilLib.FO.Term L V`

Negative equality checks existence even for identical terms. Positive equality compares the outer values directly.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L154) · Keep an inhabited inner domain and place a variable outside it. All three policies diverge.

<a id="implicit-phillibfofreeneutral_identity"></a>

### Equivalent · `FO.Free.neutral_identity`

[Original proof](../PhilLib/Logic/Free.lean#L96) · [Diagram](Graph.html#PhilLib.FO.Free.neutral_identity) · [Attribution](Derivations.md#origin-phillibfofreenegative_identity)

**Definition**  [`FO.Free.assess`](../PhilLib/Logic/Free.lean#L33) · **Carrier**  `PhilLib.FO.Term L V`

Neutral evaluation guards both signs with definedness, so absent self-identity is gappy where negative evaluation supplies a negative sign.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L154) · Keep an inhabited inner domain and place a variable outside it. All three policies diverge.

<a id="implicit-phillibfofreeui_eg"></a>

### Equivalent · `FO.Free.ui_eg`

[Original proof](../PhilLib/Logic/Free.lean#L148) · [Diagram](Graph.html#PhilLib.FO.Free.ui_eg) · [Attribution](Derivations.md#origin-phillibfofreeui_iff)

**Definition**  [`FO.Free.UI`](../PhilLib/Logic/Free.lean#L110) · **Carrier**  `PhilLib.FO.Term L V`

The shared existence criterion uses unrestricted equality and its negation as tests in evalOn. Both rules fail for the same outside value.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L154) · Keep an inhabited inner domain and place a variable outside it. All three policies diverge.

<a id="implicit-phillibfofreeui_iff"></a>

### Equivalent · `FO.Free.ui_iff`

[Original proof](../PhilLib/Logic/Free.lean#L118) · [Diagram](Graph.html#PhilLib.FO.Free.ui_iff) · [Attribution](Derivations.md#origin-phillibfofreeui_iff)

**Definition**  [`FO.Free.UI`](../PhilLib/Logic/Free.lean#L110) · **Carrier**  `PhilLib.FO.Term L V`

Universal quantification ranges only over E. Disequality to an outside term holds throughout that range and fails at the term itself.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L154) · Keep an inhabited inner domain and place a variable outside it. All three policies diverge.

<a id="implicit-phillibipcbranching_conflict"></a>

### Conflict · `IPC.branching_conflict`

[Original proof](../PhilLib/Logic/Intuitionistic.lean#L200) · [Diagram](Graph.html#PhilLib.IPC.branching_conflict) · [Attribution](Derivations.md#origin-phillibipcclassical_strict)

**Definition**  [`IPC.DirectedAbove`](../PhilLib/Logic/Intuitionistic.lean#L85) · **Carrier**  `PhilLib.IPC.Base (Fin 4)`

The conflict needs successors with no common future. A split that later rejoins can coexist with weak excluded middle.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L198) · Rejoining branches defeat ordered possibilities but allow weak excluded middle and convergence.

<a id="implicit-phillibipcclassical_strict"></a>

### Strict · `IPC.classical_strict`

[Original proof](../PhilLib/Logic/Intuitionistic.lean#L182) · [Diagram](Graph.html#PhilLib.IPC.classical_strict) · [Attribution](Derivations.md#origin-phillibipcclassical_strict)

**Model choice**  [`IPC.chain`](../PhilLib/Logic/Intuitionistic.lean#L171) · **Carrier**  `PhilLib.IPC.Base (Fin 4)`

A one-way future validates prelinearity without forcing truth back to the present. Two points already suffice.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L175) · A two-point chain separates classicality from comparability and local from future negation.

<a id="implicit-phillibipcem_dne"></a>

### Equivalent · `IPC.em_dne`

[Original proof](../PhilLib/Logic/Intuitionistic.lean#L99) · [Diagram](Graph.html#PhilLib.IPC.em_dne) · [Attribution](Derivations.md#origin-phillibipcem_dne)

**Definition**  [`IPC.forces`](../PhilLib/Logic/Intuitionistic.lean#L38) · **Carrier**  `PhilLib.IPC.Base W`

Reflexivity allows double-negation elimination to be applied here to double-negated excluded middle. Both principles can still fail on a growing chain.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L175) · A two-point chain separates classicality from comparability and local from future negation.

<a id="implicit-phillibipcem_iff"></a>

### Equivalent · `IPC.em_iff`

[Original proof](../PhilLib/Logic/Intuitionistic.lean#L107) · [Diagram](Graph.html#PhilLib.IPC.em_iff) · [Attribution](Derivations.md#origin-phillibipcem_dne)

**Structure field**  [`IPC.Valuation`](../PhilLib/Logic/Intuitionistic.lean#L20) · **Carrier**  `PhilLib.IPC.Base W`

Symmetry brings future truth back only for persistent forcing. Conversely, principal upsets can expose any missing return edge.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L189) · Drop atomic persistence on a symmetric frame. An atom can be absent here yet true later.

<a id="implicit-phillibipcem_linear"></a>

### Implies · `IPC.em_linear`

[Original proof](../PhilLib/Logic/Intuitionistic.lean#L158) · [Diagram](Graph.html#PhilLib.IPC.em_linear) · [Attribution](Derivations.md#origin-phillibipcprelinearity_iff)

**Definition**  [`IPC.Base`](../PhilLib/Logic/Intuitionistic.lean#L17) · **Carrier**  `PhilLib.IPC.Base W`

Transitivity combines the return edge supplied by excluded middle with the other forward edge. Comparable futures alone need no such return.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L175) · A two-point chain separates classicality from comparability and local from future negation.

<a id="implicit-phillibipcem_s5"></a>

### Equivalent · `IPC.em_s5`

[Original proof](../PhilLib/Logic/Goedel.lean#L138) · [Diagram](Graph.html#PhilLib.IPC.em_s5) · [Attribution](Derivations.md#origin-phillibipcweak_convergence)

**Definition**  [`IPC.Base`](../PhilLib/Logic/Intuitionistic.lean#L17) · **Carrier**  `PhilLib.IPC.Base W`

The carrier already supplies reflexivity and transitivity. Symmetry completes S5 and yields excluded middle only with the prescribed persistent valuations.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L189) · Drop atomic persistence on a symmetric frame. An atom can be absent here yet true later.

<a id="implicit-phillibipclinear_ordered"></a>

### Equivalent · `IPC.linear_ordered`

[Original proof](../PhilLib/Logic/Goedel.lean#L124) · [Diagram](Graph.html#PhilLib.IPC.linear_ordered) · [Attribution](Derivations.md#origin-phillibipcweak_convergence)

**Definition**  [`IPC.OrderedPossibilities`](../PhilLib/Logic/Goedel.lean#L106) · **Carrier**  `PhilLib.IPC.Base W`

Singleton possibilities test each pair of successors for comparability. A shared later state cannot order incomparable possibilities.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L198) · Rejoining branches defeat ordered possibilities but allow weak excluded middle and convergence.

<a id="implicit-phillibipclinear_strict"></a>

### Strict · `IPC.linear_strict`

[Original proof](../PhilLib/Logic/Intuitionistic.lean#L192) · [Diagram](Graph.html#PhilLib.IPC.linear_strict) · [Attribution](Derivations.md#origin-phillibipcclassical_strict)

**Model choice**  [`IPC.diamond`](../PhilLib/Logic/Intuitionistic.lean#L174) · **Carrier**  `PhilLib.IPC.Base (Fin 4)`

A common top witnesses directedness even when no order holds between the middle points, separating weak excluded middle from prelinearity.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L198) · Rejoining branches defeat ordered possibilities but allow weak excluded middle and convergence.

<a id="implicit-phillibipclinear_weak"></a>

### Implies · `IPC.linear_weak`

[Original proof](../PhilLib/Logic/Intuitionistic.lean#L163) · [Diagram](Graph.html#PhilLib.IPC.linear_weak) · [Attribution](Derivations.md#origin-phillibipcprelinearity_iff)

**Definition**  [`IPC.ConnectedAbove`](../PhilLib/Logic/Intuitionistic.lean#L82) · **Carrier**  `PhilLib.IPC.Base W`

A comparison supplies a common future by reflexivity at its upper endpoint. A common future need not be either endpoint.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L198) · Rejoining branches defeat ordered possibilities but allow weak excluded middle and convergence.

<a id="implicit-phillibipcmaterial_fails"></a>

### Separates · `IPC.material_fails`

[Original proof](../PhilLib/Logic/Goedel.lean#L94) · [Diagram](Graph.html#PhilLib.IPC.material_fails) · [Attribution](Derivations.md#origin-phillibipcgoedel_conservative)

**Definition**  [`IPC.goedel`](../PhilLib/Logic/Goedel.lean#L28) · **Carrier**  `Fin 4`

Material negation sees only the present failure of the boxed atom. Translated negation must also exclude its later onset.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L175) · A two-point chain separates classicality from comparability and local from future negation.

<a id="implicit-phillibipcprelinearity_iff"></a>

### Equivalent · `IPC.prelinearity_iff`

[Original proof](../PhilLib/Logic/Intuitionistic.lean#L120) · [Diagram](Graph.html#PhilLib.IPC.prelinearity_iff) · [Attribution](Derivations.md#origin-phillibipcprelinearity_iff)

**Definition**  [`IPC.principal`](../PhilLib/Logic/Intuitionistic.lean#L89) · **Carrier**  `PhilLib.IPC.Base W`

Two principal upsets probe comparability of successors, while persistence extends a comparison to arbitrary formulas. Rejoining leaves the test sensitive to the original split.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L198) · Rejoining branches defeat ordered possibilities but allow weak excluded middle and convergence.

<a id="implicit-phillibipcstable"></a>

### Equivalent · `IPC.stable`

[Original proof](../PhilLib/Logic/Goedel.lean#L67) · [Diagram](Graph.html#PhilLib.IPC.stable) · [Attribution](Derivations.md#origin-phillibipcinterior_atom)

**Definition**  [`IPC.goedel`](../PhilLib/Logic/Goedel.lean#L28) · **Carrier**  `W`

Persistence of the translation gives the forward box. Dropping reflexivity can make its box true at a dead end even for translated falsity.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L211) · A dead end boxes translated falsity. The D instance on falsity fails even without letters.

<a id="implicit-phillibipcweak_convergence"></a>

### Equivalent · `IPC.weak_convergence`

[Original proof](../PhilLib/Logic/Goedel.lean#L112) · [Diagram](Graph.html#PhilLib.IPC.weak_convergence) · [Attribution](Derivations.md#origin-phillibipcweak_convergence)

**Definition**  [`IPC.Convergence`](../PhilLib/Logic/Goedel.lean#L102) · **Carrier**  `PhilLib.IPC.Base W`

Testing convergence with the upset of one successor forces a joint extension. The argument needs no ordering of the competing successors.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L198) · Rejoining branches defeat ordered possibilities but allow weak excluded middle and convergence.

<a id="implicit-phillibipcweak_iff"></a>

### Equivalent · `IPC.weak_iff`

[Original proof](../PhilLib/Logic/Intuitionistic.lean#L139) · [Diagram](Graph.html#PhilLib.IPC.weak_iff) · [Attribution](Derivations.md#origin-phillibipcprelinearity_iff)

**Definition**  [`IPC.DirectedAbove`](../PhilLib/Logic/Intuitionistic.lean#L85) · **Carrier**  `PhilLib.IPC.Base W`

A joint extension makes a possible persistent truth dense. A principal valuation recovers such an extension from weak excluded middle.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L198) · Rejoining branches defeat ordered possibilities but allow weak excluded middle and convergence.

<a id="implicit-phillibinteractionsability_factivity"></a>

### Equivalent · `Interactions.ability_factivity`

[Original proof](../PhilLib/Logic/Interactions.lean#L49) · [Diagram](Graph.html#PhilLib.Interactions.ability_factivity) · [Attribution](Derivations.md#origin-phillibinteractionsability_factivity)

**Definition**  [`Frame.T`](../PhilLib/Logic/Frames.lean#L27) · **Carrier**  `PhilLib.Relation W`

With identity feasibility the only possible witness is the actual point. Broader ability can satisfy the requirement without factivity.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L226) · Allow the nonactual target to be feasible. D and both introspections survive without T.

<a id="implicit-phillibinteractionsrevision_cem"></a>

### Equivalent · `Interactions.revision_cem`

[Original proof](../PhilLib/Logic/Interactions.lean#L32) · [Diagram](Graph.html#PhilLib.Interactions.revision_cem) · [Attribution](Derivations.md#origin-phillibinteractionsrevision_conditional)

**Definition**  [`Counterfactual.CEM`](../PhilLib/Logic/Counterfactual.lean#L25) · **Carrier**  `W → W → Nat`

Decisiveness and conditional excluded middle both quantify over every conclusion on a fixed selected row. Empty selections count as decisive too.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L254) · On one world flat ranks are also tie-free, removing the two-world conflict.

<a id="implicit-phillibinteractionsrevision_conditional"></a>

### Equivalent · `Interactions.revision_conditional`

[Original proof](../PhilLib/Logic/Interactions.lean#L22) · [Diagram](Graph.html#PhilLib.Interactions.revision_conditional) · [Attribution](Derivations.md#origin-phillibinteractionsrevision_conditional)

**Definition**  [`Counterfactual.Ranked`](../PhilLib/Logic/Conditionals.lean#L26) · **Carrier**  `W → W → Nat`

Both directions use all input predicates to expose strict rank differences. A flat row makes revision return the input and tests every antecedent world.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L254) · On one world flat ranks are also tie-free, removing the two-world conflict.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L71) · A two-point nonconstant row hides a counterexample that reappears after flattening.

<a id="implicit-phillibinteractionss5_kd45"></a>

### Strict · `Interactions.s5_kd45`

[Original proof](../PhilLib/Logic/Interactions.lean#L59) · [Diagram](Graph.html#PhilLib.Interactions.s5_kd45) · [Attribution](Derivations.md#origin-phillibinteractionss5_s4)

**Structure field**  [`Frame.S5`](../PhilLib/Logic/Frames.lean#L71) · **Carrier**  `PhilLib.Relation Bool`

The reflexive, symmetric and transitive fields force seriality and both introspections. A common fixed target gives all three without a loop at every point.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L226) · Allow the nonactual target to be feasible. D and both introspections survive without T.

<a id="implicit-phillibinteractionss5_s4"></a>

### Strict · `Interactions.s5_s4`

[Original proof](../PhilLib/Logic/Interactions.lean#L54) · [Diagram](Graph.html#PhilLib.Interactions.s5_s4) · [Attribution](Derivations.md#origin-phillibinteractionss5_s4)

**Structure field**  [`Frame.S4`](../PhilLib/Logic/Frames.lean#L66) · **Carrier**  `PhilLib.Relation Bool`

Removing symmetry admits a genuine one-way preorder, so reflexivity and transitivity alone cannot force S5.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L175) · A two-point chain separates classicality from comparability and local from future negation.

<a id="implicit-phillibinteractionsstrict_decisive_conflict"></a>

### Conflict · `Interactions.strict_decisive_conflict`

[Original proof](../PhilLib/Logic/Interactions.lean#L39) · [Diagram](Graph.html#PhilLib.Interactions.strict_decisive_conflict) · [Attribution](Derivations.md#origin-phillibinteractionsrevision_conditional)

**Model choice**  [`Counterfactual.closest`](../PhilLib/Logic/Counterfactual.lean#L59) · **Carrier**  `Bool → Bool → Nat`

Full agreement with universal implication forces flatness, whereas deciding every conditional forbids ties between distinct worlds. On one world both hold.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L254) · On one world flat ranks are also tie-free, removing the two-world conflict.

<a id="implicit-phillibltlfinite_limit"></a>

### Equivalent · `LTL.finite_limit`

[Original proof](../PhilLib/Logic/LinearTime.lean#L204) · [Diagram](Graph.html#PhilLib.LTL.finite_limit) · [Attribution](Derivations.md#origin-phillibltlfinite_limit)

**Model choice**  [`LTL.through`](../PhilLib/Logic/LinearTime.lean#L22) · **Carrier**  `PhilLib.Intension Nat`

Recurrence and stabilization both reduce to truth at the last live instant, regardless of all earlier changes.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L399) · On any finite prefix both recurrence and failure of opposite recurrence read the endpoint.

[Library · `LTL.finite_endpoint`](../PhilLib/Logic/LinearTime.lean#L231)

<a id="implicit-phillibltlinfinite_limit"></a>

### Strict · `LTL.infinite_limit`

[Original proof](../PhilLib/Logic/LinearTime.lean#L218) · [Diagram](Graph.html#PhilLib.LTL.infinite_limit) · [Attribution](Derivations.md#origin-phillibltlfinite_limit)

**Model choice**  [`LTL.infinite`](../PhilLib/Logic/LinearTime.lean#L26) · **Carrier**  `PhilLib.Intension Nat`

An unbounded trace permits arbitrarily late positive and negative stages. Restricting the trace to a last point removes the separation.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L399) · On any finite prefix both recurrence and failure of opposite recurrence read the endpoint.

[Library · `LTL.finite_endpoint`](../PhilLib/Logic/LinearTime.lean#L231)

<a id="implicit-phillibltllimit_dual"></a>

### Equivalent · `LTL.limit_dual`

[Original proof](../PhilLib/Logic/TemporalApplications.lean#L104) · [Diagram](Graph.html#PhilLib.LTL.limit_dual) · [Attribution](Derivations.md#origin-phillibltllimit_dual)

**Definition**  [`LTL.Recurs`](../PhilLib/Logic/LinearTime.lean#L198) · **Carrier**  `PhilLib.Intension Nat`

Classical negation exchanges every live starting point with some counterexample tail. This duality survives a finite cutoff.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L399) · On any finite prefix both recurrence and failure of opposite recurrence read the endpoint.

[Library · `LTL.finite_endpoint`](../PhilLib/Logic/LinearTime.lean#L231)

<a id="implicit-phillibltlnext_dual"></a>

### Equivalent · `LTL.next_dual`

[Original proof](../PhilLib/Logic/LinearTime.lean#L83) · [Diagram](Graph.html#PhilLib.LTL.next_dual) · [Attribution](Derivations.md#origin-phillibltltrace_ext)

**Definition**  [`LTL.WeakNext`](../PhilLib/Logic/LinearTime.lean#L32) · **Carrier**  `Nat`

The weak clause is conditional on a live successor. At a dead end the negated strong counterexample vanishes even for falsity.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L406) · One live instant separates the two next operators but has no live strong-next example.

<a id="implicit-phillibltlnext_iff"></a>

### Equivalent · `LTL.next_iff`

[Original proof](../PhilLib/Logic/LinearTime.lean#L88) · [Diagram](Graph.html#PhilLib.LTL.next_iff) · [Attribution](Derivations.md#origin-phillibltltrace_ext)

**Definition**  [`LTL.Next`](../PhilLib/Logic/LinearTime.lean#L29) · **Carrier**  `Nat`

The constant true test forces a live successor from agreement. Without one even a guaranteed consequent cannot make strong next true.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L406) · One live instant separates the two next operators but has no live strong-next example.

<a id="implicit-phillibltlnext_strict"></a>

### Strict · `LTL.next_strict`

[Original proof](../PhilLib/Logic/LinearTime.lean#L109) · [Diagram](Graph.html#PhilLib.LTL.next_strict) · [Attribution](Derivations.md#origin-phillibltltrace_ext)

**Model choice**  [`LTL.through`](../PhilLib/Logic/LinearTime.lean#L22) · **Carrier**  `Fin (last + 2) × PhilLib.Intension Nat`

The final instant provides strictness and an earlier instant provides joint satisfaction. A one-instant horizon loses the latter.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L406) · One live instant separates the two next operators but has no live strong-next example.

<a id="implicit-phillibltlno_end_iff"></a>

### Equivalent · `LTL.no_end_iff`

[Original proof](../PhilLib/Logic/LinearTime.lean#L95) · [Diagram](Graph.html#PhilLib.LTL.no_end_iff) · [Attribution](Derivations.md#origin-phillibltltrace_ext)

**Structure field**  [`LTL.Horizon`](../PhilLib/Logic/LinearTime.lean#L16) · **Carrier**  `PhilLib.LTL.Horizon`

Induction from the required live origin propagates liveness by next agreement. Downward closure is unnecessary for that propagation.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L412) · Drop downward closure from the propagation argument, retaining a live origin.

<a id="implicit-phillibltloscillation_iff"></a>

### Equivalent · `LTL.oscillation_iff`

[Original proof](../PhilLib/Logic/TemporalApplications.lean#L139) · [Diagram](Graph.html#PhilLib.LTL.oscillation_iff) · [Attribution](Derivations.md#origin-phillibltllimit_dual)

**Definition**  [`LTL.stream`](../PhilLib/Logic/TemporalApplications.lean#L121) · **Carrier**  `N`

Oscillation requires both signs arbitrarily late in a single run. No finite prefix, however long, can witness that recurrence pair on its own horizon.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L399) · On any finite prefix both recurrence and failure of opposite recurrence read the endpoint.

[Library · `LTL.finite_endpoint`](../PhilLib/Logic/LinearTime.lean#L231)

<a id="implicit-phillibltlstable_iff"></a>

### Equivalent · `LTL.stable_iff`

[Original proof](../PhilLib/Logic/TemporalApplications.lean#L125) · [Diagram](Graph.html#PhilLib.LTL.stable_iff) · [Attribution](Derivations.md#origin-phillibltllimit_dual)

**Definition**  [`LTL.Stabilizes`](../PhilLib/Logic/LinearTime.lean#L201) · **Carrier**  `N`

A stable run fixes one classical proposition, hence one eventual sign. Finite truncation would automatically stabilize one sign of every stream.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L399) · On any finite prefix both recurrence and failure of opposite recurrence read the endpoint.

[Library · `LTL.finite_endpoint`](../PhilLib/Logic/LinearTime.lean#L231)

<a id="implicit-phillibltlstrict_future"></a>

### Equivalent · `LTL.strict_future`

[Original proof](../PhilLib/Logic/LinearTime.lean#L188) · [Diagram](Graph.html#PhilLib.LTL.strict_future) · [Attribution](Derivations.md#origin-phillibltlprior_eventually)

**Structure field**  [`LTL.Horizon`](../PhilLib/Logic/LinearTime.lean#L16) · **Carrier**  `Nat`

A later live witness guarantees a live immediate successor by downward closure. A gap after the present breaks this factorization.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L423) · Permit a hole at 1. The endpoint is live but strong next fails and a live-only guard cannot ensure all intervening indices satisfy the guard.

<a id="implicit-phillibltluntil_iff"></a>

### Equivalent · `LTL.until_iff`

[Original proof](../PhilLib/Logic/LinearTime.lean#L161) · [Diagram](Graph.html#PhilLib.LTL.until_iff) · [Attribution](Derivations.md#origin-phillibltluntil_step)

**Definition**  [`LTL.WeakUntil`](../PhilLib/Logic/LinearTime.lean#L45) · **Carrier**  `Nat`

The always alternative needs an eventual endpoint and downward closure makes every intervening time live. Dropping the endpoint requirement admits endless postponement.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L423) · Permit a hole at 1. The endpoint is live but strong next fails and a live-only guard cannot ensure all intervening indices satisfy the guard.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L435) · With a perpetually true guard, weak until can postpone the endpoint forever.

<a id="implicit-phillibmanyvalueddetaches_iff"></a>

### Equivalent · `ManyValued.detaches_iff`

[Original proof](../PhilLib/Logic/Paraconsistency.lean#L39) · [Diagram](Graph.html#PhilLib.ManyValued.detaches_iff) · [Attribution](Derivations.md#origin-phillibmanyvaluedlocal_detach)

**Definition**  [`ManyValued.material`](../PhilLib/Logic/Paraconsistency.lean#L21) · **Carrier**  `PhilLib.ManyValued.Logic`

Material implication can be supported by the negative sign of an antecedent that is also true. Such a glut turns unrestricted detachment into explosion.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L305) · A glut can supply two material premises and both disjunctive-syllogism premises without q.

<a id="implicit-phillibmanyvalueddetachment_conflict"></a>

### Conflict · `ManyValued.detachment_conflict`

[Original proof](../PhilLib/Logic/Paraconsistency.lean#L85) · [Diagram](Graph.html#PhilLib.ManyValued.detachment_conflict) · [Attribution](Derivations.md#origin-phillibmanyvaluedlocal_detach)

**Definition**  [`ManyValued.Detaches`](../PhilLib/Logic/Paraconsistency.lean#L24) · **Carrier**  `PhilLib.ManyValued.Logic`

The conflict concerns detachment for negation-disjunction. A conditional that tests positive support directly can detach even in LP.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L349) · With a glutted input the material conditional can be supported while the new arrow fails. The positive-support test needs no admissibility hypotheses on either value.

<a id="implicit-phillibmanyvaluedexcludedmiddle_iff"></a>

### Equivalent · `ManyValued.excludedMiddle_iff`

[Original proof](../PhilLib/Logic/ManyValued.lean#L167) · [Diagram](Graph.html#PhilLib.ManyValued.excludedMiddle_iff) · [Attribution](Derivations.md#origin-phillibmanyvaluedexplosion_iff)

**Definition**  [`ManyValued.NoGap`](../PhilLib/Logic/ManyValued.lean#L26) · **Carrier**  `PhilLib.ManyValued.Logic`

Excluded middle tests for at least one sign, because disjunction uses positive alternatives and negation swaps signs. A single gappy atom suffices to refute it.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L318) · A gappy excluded middle is tolerant but lacks strict support. Its dual is a glut.

<a id="implicit-phillibmanyvaluedexplosion_iff"></a>

### Equivalent · `ManyValued.explosion_iff`

[Original proof](../PhilLib/Logic/ManyValued.lean#L154) · [Diagram](Graph.html#PhilLib.ManyValued.explosion_iff) · [Attribution](Derivations.md#origin-phillibmanyvaluedexplosion_iff)

**Definition**  [`ManyValued.Explosive`](../PhilLib/Logic/ManyValued.lean#L149) · **Carrier**  `PhilLib.ManyValued.Logic`

Glut exclusion suffices by propagation through formulas. Detecting a glut by explosion also needs an independently falsifiable conclusion.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L313) · Restrict the conclusion to the very atom contradicted. Even FDE validates this instance.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L305) · A glut can supply two material premises and both disjunctive-syllogism premises without q.

<a id="implicit-phillibmanyvaluedfde_strict_intersection"></a>

### Strict · `ManyValued.fde_strict_intersection`

[Original proof](../PhilLib/Logic/ManyValued.lean#L236) · [Diagram](Graph.html#PhilLib.ManyValued.fde_strict_intersection) · [Attribution](Derivations.md#origin-phillibmanyvaluedfde_strict_intersection)

**Definition**  [`ManyValued.Consequence`](../PhilLib/Logic/ManyValued.lean#L98) · **Carrier**  `PhilLib.ManyValued.Sequent Bool`

A single FDE valuation can combine a glutted premise atom with a gappy conclusion atom, escaping the restrictions imposed separately by both rivals.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L328) · A single starred pair realizes a glut and a gap simultaneously on distinct letters.

<a id="implicit-phillibmanyvaluedfde_strict_k3"></a>

### Strict · `ManyValued.fde_strict_k3`

[Original proof](../PhilLib/Logic/ManyValued.lean#L211) · [Diagram](Graph.html#PhilLib.ManyValued.fde_strict_k3) · [Attribution](Derivations.md#origin-phillibmanyvaluedidentity)

**Definition**  [`ManyValued.Allows`](../PhilLib/Logic/ManyValued.lean#L35) · **Carrier**  `PhilLib.ManyValued.Sequent Bool`

Forbidding gluts shrinks the valuation space and removes the designated contradictory premise that refutes explosion in FDE.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L305) · A glut can supply two material premises and both disjunctive-syllogism premises without q.

<a id="implicit-phillibmanyvaluedfde_strict_lp"></a>

### Strict · `ManyValued.fde_strict_lp`

[Original proof](../PhilLib/Logic/ManyValued.lean#L217) · [Diagram](Graph.html#PhilLib.ManyValued.fde_strict_lp) · [Attribution](Derivations.md#origin-phillibmanyvaluedidentity)

**Definition**  [`ManyValued.Allows`](../PhilLib/Logic/ManyValued.lean#L35) · **Carrier**  `PhilLib.ManyValued.Sequent Bool`

LP excludes the gappy atomic valuation available in FDE, so even a premise-free excluded middle separates them.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L318) · A gappy excluded middle is tolerant but lacks strict support. Its dual is a glut.

<a id="implicit-phillibmanyvaluedk3_lp_independent"></a>

### Independent · `ManyValued.k3_lp_independent`

[Original proof](../PhilLib/Logic/ManyValued.lean#L196) · [Diagram](Graph.html#PhilLib.ManyValued.k3_lp_independent) · [Attribution](Derivations.md#origin-phillibmanyvaluedidentity)

**Definition**  [`ManyValued.Consequence`](../PhilLib/Logic/ManyValued.lean#L98) · **Carrier**  `PhilLib.ManyValued.Sequent Bool`

K3 can fail excluded middle while LP can fail explosion. Their opposite restrictions on atomic signs yield different separating sequents.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L318) · A gappy excluded middle is tolerant but lacks strict support. Its dual is a glut.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L305) · A glut can supply two material premises and both disjunctive-syllogism premises without q.

<a id="implicit-phillibmanyvaluedk3_strict_classical"></a>

### Strict · `ManyValued.k3_strict_classical`

[Original proof](../PhilLib/Logic/ManyValued.lean#L223) · [Diagram](Graph.html#PhilLib.ManyValued.k3_strict_classical) · [Attribution](Derivations.md#origin-phillibmanyvaluedidentity)

**Definition**  [`ManyValued.Allows`](../PhilLib/Logic/ManyValued.lean#L35) · **Carrier**  `PhilLib.ManyValued.Sequent Bool`

Classical values remove the gap that defeats excluded middle in K3. Both already exclude gluts.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L318) · A gappy excluded middle is tolerant but lacks strict support. Its dual is a glut.

<a id="implicit-phillibmanyvaluedlp_strict_classical"></a>

### Strict · `ManyValued.lp_strict_classical`

[Original proof](../PhilLib/Logic/ManyValued.lean#L229) · [Diagram](Graph.html#PhilLib.ManyValued.lp_strict_classical) · [Attribution](Derivations.md#origin-phillibmanyvaluedidentity)

**Definition**  [`ManyValued.Allows`](../PhilLib/Logic/ManyValued.lean#L35) · **Carrier**  `PhilLib.ManyValued.Sequent Bool`

Classical values exclude the inconsistent premise available in LP. No change to the positive designation rule is needed.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L305) · A glut can supply two material premises and both disjunctive-syllogism premises without q.

<a id="implicit-phillibmanyvaluedparaconsistent_iff"></a>

### Equivalent · `ManyValued.paraconsistent_iff`

[Original proof](../PhilLib/Logic/Paraconsistency.lean#L71) · [Diagram](Graph.html#PhilLib.ManyValued.paraconsistent_iff) · [Attribution](Derivations.md#origin-phillibmanyvaluedlocal_detach)

**Definition**  [`ManyValued.Logic`](../PhilLib/Logic/ManyValued.lean#L29) · **Carrier**  `PhilLib.ManyValued.Logic`

The classification exhausts this four-member datatype. Both glut-permitting options also allow a separately undesignated conclusion.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L305) · A glut can supply two material premises and both disjunctive-syllogism premises without q.

<a id="implicit-phillibmanyvaluedprinciples_independent"></a>

### Independent · `ManyValued.principles_independent`

[Original proof](../PhilLib/Logic/ManyValued.lean#L180) · [Diagram](Graph.html#PhilLib.ManyValued.principles_independent) · [Attribution](Derivations.md#origin-phillibmanyvaluedexplosion_iff)

**Definition**  [`ManyValued.Logic`](../PhilLib/Logic/ManyValued.lean#L29) · **Carrier**  `PhilLib.ManyValued.Logic`

Independence ranges over four choices that include both unrestricted and doubly restricted valuations. Gap and glut exclusion can vary separately.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L328) · A single starred pair realizes a glut and a gap simultaneously on distinct letters.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L318) · A gappy excluded middle is tolerant but lacks strict support. Its dual is a glut.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L305) · A glut can supply two material premises and both disjunctive-syllogism premises without q.

<a id="implicit-phillibmanyvaluedsyllogism_iff"></a>

### Equivalent · `ManyValued.syllogism_iff`

[Original proof](../PhilLib/Logic/Paraconsistency.lean#L55) · [Diagram](Graph.html#PhilLib.ManyValued.syllogism_iff) · [Attribution](Derivations.md#origin-phillibmanyvaluedlocal_detach)

**Definition**  [`ManyValued.DisjunctiveSyllogism`](../PhilLib/Logic/Paraconsistency.lean#L28) · **Carrier**  `PhilLib.ManyValued.Logic`

The negated disjunct excludes its positive sign only under consistency. A glut can supply both premises without the remaining disjunct.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L305) · A glut can supply two material premises and both disjunctive-syllogism premises without q.

<a id="implicit-phillibmanyvaluedunion_strict_classical"></a>

### Strict · `ManyValued.union_strict_classical`

[Original proof](../PhilLib/Logic/ManyValued.lean#L255) · [Diagram](Graph.html#PhilLib.ManyValued.union_strict_classical) · [Attribution](Derivations.md#origin-phillibmanyvaluedfde_strict_intersection)

**Definition**  [`ManyValued.Consequence`](../PhilLib/Logic/ManyValued.lean#L98) · **Carrier**  `PhilLib.ManyValued.Sequent Bool`

The union chooses a whole consequence relation per sequent. One composite inference can require both absence of gluts in the premise and absence of gaps in the conclusion.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L336) · Combining two failures in one sequent does not demand that either valuation exhibit both.

<a id="implicit-phillibmixedstandardsdeduction"></a>

### Equivalent · `MixedStandards.deduction`

[Original proof](../PhilLib/Logic/MixedStandards.lean#L133) · [Diagram](Graph.html#PhilLib.MixedStandards.deduction) · [Attribution](Derivations.md#origin-phillibmixedstandardsclosed)

**Definition**  [`MixedStandards.arrow`](../PhilLib/Logic/MixedStandards.lean#L116) · **Carrier**  `PhilLib.ManyValued.Formula A`

The arrow tests just positive support, returning a designated default otherwise. This internalizes single-premise consequence even on inconsistent inputs.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L349) · With a glutted input the material conditional can be supported while the new arrow fails. The positive-support test needs no admissibility hypotheses on either value.

<a id="implicit-phillibmixedstandardsdetachable_strict"></a>

### Strict · `MixedStandards.detachable_strict`

[Original proof](../PhilLib/Logic/MixedStandards.lean#L164) · [Diagram](Graph.html#PhilLib.MixedStandards.detachable_strict) · [Attribution](Derivations.md#origin-phillibmixedstandardsclosed)

**Definition**  [`MixedStandards.SupportsMP`](../PhilLib/Logic/MixedStandards.lean#L149) · **Carrier**  `PhilLib.ManyValued.Logic`

The alternative conditional returns the consequent on a supported antecedent, whereas the material connective can use the antecedent’s negative sign instead.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L349) · With a glutted input the material conditional can be supported while the new arrow fails. The positive-support test needs no admissibility hypotheses on either value.

<a id="implicit-phillibmixedstandardsnonexplosive"></a>

### Compatible · `MixedStandards.nonexplosive`

[Original proof](../PhilLib/Logic/MixedStandards.lean#L159) · [Diagram](Graph.html#PhilLib.MixedStandards.nonexplosive) · [Attribution](Derivations.md#origin-phillibmixedstandardsclosed)

**Definition**  [`ManyValued.Paraconsistent`](../PhilLib/Logic/Paraconsistency.lean#L18) · **Carrier**  `PhilLib.ManyValued.Logic`

LP supplies a counterexample to explosion while the new arrow still detaches on its glutted value.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L349) · With a glutted input the material conditional can be supported while the new arrow fails. The positive-support test needs no admissibility hypotheses on either value.

<a id="implicit-phillibmixedstandardsst_iff"></a>

### Equivalent · `MixedStandards.st_iff`

[Original proof](../PhilLib/Logic/MixedStandards.lean#L76) · [Diagram](Graph.html#PhilLib.MixedStandards.st_iff) · [Attribution](Derivations.md#origin-phillibmixedstandardsst_iff)

**Definition**  [`MixedStandards.Mixed`](../PhilLib/Logic/MixedStandards.lean#L19) · **Carrier**  `PhilLib.ManyValued.Sequent A`

Strict premises and tolerant conclusions let a countervaluation be completed classically because signs never clash. Gaps alone do not obstruct that completion.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L318) · A gappy excluded middle is tolerant but lacks strict support. Its dual is a glut.

<a id="implicit-phillibmixedstandardsstrict_iff"></a>

### Equivalent · `MixedStandards.strict_iff`

[Original proof](../PhilLib/Logic/MixedStandards.lean#L24) · [Diagram](Graph.html#PhilLib.MixedStandards.strict_iff) · [Attribution](Derivations.md#origin-phillibmixedstandardsstrict_iff)

**Definition**  [`MixedStandards.Mixed`](../PhilLib/Logic/MixedStandards.lean#L19) · **Carrier**  `PhilLib.ManyValued.Sequent A`

Both standards require positive support and the admissibility clause already excludes gluts, exactly the K3 test. Tolerating a gap changes it.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L318) · A gappy excluded middle is tolerant but lacks strict support. Its dual is a glut.

<a id="implicit-phillibmixedstandardstolerant_iff"></a>

### Equivalent · `MixedStandards.tolerant_iff`

[Original proof](../PhilLib/Logic/MixedStandards.lean#L55) · [Diagram](Graph.html#PhilLib.MixedStandards.tolerant_iff) · [Attribution](Derivations.md#origin-phillibmixedstandardsstrict_iff)

**Definition**  [`MixedStandards.dual`](../PhilLib/Logic/MixedStandards.lean#L29) · **Carrier**  `PhilLib.ManyValued.Sequent A`

Complementing and exchanging signs turns a tolerated gap into a designated glut, transferring both premise and conclusion tests to LP using classical duality.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L318) · A gappy excluded middle is tolerant but lacks strict support. Its dual is a glut.

<a id="implicit-phillibmixedstandardsts_empty"></a>

### Equivalent · `MixedStandards.ts_empty`

[Original proof](../PhilLib/Logic/MixedStandards.lean#L97) · [Diagram](Graph.html#PhilLib.MixedStandards.ts_empty) · [Attribution](Derivations.md#origin-phillibmixedstandardsst_iff)

**Definition**  [`MixedStandards.tolerant`](../PhilLib/Logic/MixedStandards.lean#L16) · **Carrier**  `PhilLib.ManyValued.Sequent A`

The all-gap assignment survives every connective in this language, making every premise tolerant while no conclusion is strictly supported.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L318) · A gappy excluded middle is tolerant but lacks strict support. Its dual is a glut.

<a id="implicit-phillibmixedstandardsunion_strict"></a>

### Strict · `MixedStandards.union_strict`

[Original proof](../PhilLib/Logic/MixedStandards.lean#L108) · [Diagram](Graph.html#PhilLib.MixedStandards.union_strict) · [Attribution](Derivations.md#origin-phillibmixedstandardsst_iff)

**Definition**  [`MixedStandards.Mixed`](../PhilLib/Logic/MixedStandards.lean#L19) · **Carrier**  `PhilLib.ManyValued.Sequent Bool`

Strict-to-tolerant consequence allows both advantages together. Choosing just one uniform standard per sequent loses inferences requiring both.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L336) · Combining two failures in one sequent does not demand that either valuation exhibit both.

<a id="implicit-phillibmodalatom_correspondence"></a>

### Equivalent · `Modal.atom_correspondence`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L60) · [Diagram](Graph.html#PhilLib.Modal.atom_correspondence) · [Attribution](Derivations.md#origin-phillibmodalpossible_iff)

**Definition**  [`Modal.instanceOf`](../PhilLib/Logic/ModalSystems.lean#L31) · **Carrier**  `PhilLib.Relation W`

Recovering the frame condition uses every valuation of a named atom. A single true valuation can mask failure of T.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L220) · A fixed true atom passes T even on a nonreflexive frame.

<a id="implicit-phillibmodalfresh_iff"></a>

### Equivalent · `Modal.fresh_iff`

[Original proof](../PhilLib/Logic/SelectionMaps.lean#L66) · [Diagram](Graph.html#PhilLib.Modal.fresh_iff) · [Attribution](Derivations.md#origin-phillibmodalfresh_iff)

**Definition**  [`Modal.fresh`](../PhilLib/Logic/ModalTranslation.lean#L82) · **Carrier**  `PhilLib.Modal.Formula A`

Freshness permits arbitrary extensions of valuations. Restricting the target to image premises matters because an added old-language axiom can force a new consequence.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L21) · Add one translated premise to a fresh extension. Interpretation survives, reflection fails.

<a id="implicit-phillibmodalk_kd"></a>

### Strict · `Modal.k_kd`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L174) · [Diagram](Graph.html#PhilLib.Modal.k_kd) · [Attribution](Derivations.md#origin-phillibmodalk_kd)

**Definition**  [`Modal.includes`](../PhilLib/Logic/ModalSystems.lean#L82) · **Carrier**  `PhilLib.Modal.Formula A`

K permits dead ends. D rules them out, and an instance on falsity already separates the calculi without any atom.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L211) · A dead end boxes translated falsity. The D instance on falsity fails even without letters.

<a id="implicit-phillibmodalkd45_frames"></a>

### Equivalent · `Modal.kd45_frames`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L123) · [Diagram](Graph.html#PhilLib.Modal.kd45_frames) · [Attribution](Derivations.md#origin-phillibmodalvalidates_iff)

**Definition**  [`Modal.includes`](../PhilLib/Logic/ModalSystems.lean#L82) · **Carrier**  `PhilLib.Relation W`

KD45 checks seriality and the two introspections through D, 4 and 5. The selected alternative can differ from the actual point.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L226) · Allow the nonactual target to be feasible. D and both introspections survive without T.

<a id="implicit-phillibmodalkd45_s5"></a>

### Strict · `Modal.kd45_s5`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L227) · [Diagram](Graph.html#PhilLib.Modal.kd45_s5) · [Attribution](Derivations.md#origin-phillibmodalk_kd)

**Definition**  [`Modal.derives`](../PhilLib/Logic/ModalSystems.lean#L94) · **Carrier**  `PhilLib.Modal.Formula A`

S5 can derive D from T and replay 4 and 5. The extra T excludes even a serial single-target KD45 frame.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L226) · Allow the nonactual target to be feasible. D and both introspections survive without T.

<a id="implicit-phillibmodalkd_kt"></a>

### Strict · `Modal.kd_kt`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L185) · [Diagram](Graph.html#PhilLib.Modal.kd_kt) · [Attribution](Derivations.md#origin-phillibmodalk_kd)

**Definition**  [`Modal.includes`](../PhilLib/Logic/ModalSystems.lean#L82) · **Carrier**  `PhilLib.Modal.Formula A`

The forward proof needs a derivation of D from T because D is absent from the KT list. Seriality alone permits nonactual successors.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L226) · Allow the nonactual target to be feasible. D and both introspections survive without T.

<a id="implicit-phillibmodalkt_s4"></a>

### Strict · `Modal.kt_s4`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L195) · [Diagram](Graph.html#PhilLib.Modal.kt_s4) · [Attribution](Derivations.md#origin-phillibmodalk_kd)

**Definition**  [`Modal.condition`](../PhilLib/Logic/ModalSystems.lean#L39) · **Carrier**  `PhilLib.Modal.Formula A`

The added 4 detects a missing shortcut along a two-step path. Reflexivity alone leaves that path open.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L234) · Reflexive adjacency can lose a boxed atom after just one step.

<a id="implicit-phillibmodallocal_strict"></a>

### Strict · `Modal.local_strict`

[Original proof](../PhilLib/Logic/SelectionMaps.lean#L72) · [Diagram](Graph.html#PhilLib.Modal.local_strict) · [Attribution](Derivations.md#origin-phillibmodallocal_strict)

**Definition**  [`Modal.localTruth`](../PhilLib/Logic/ModalTranslation.lean#L28) · **Carrier**  `PhilLib.Modal.Formula A`

A local premise need not hold at a successor. The strict gap via necessitation requires more than a single world.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L32) · With identical dead ends, missing a second copy changes no global formula. On a singleton any locally true premise is already global.

<a id="implicit-phillibmodalmissing_strict"></a>

### Strict · `Modal.missing_strict`

[Original proof](../PhilLib/Logic/SelectionMaps.lean#L96) · [Diagram](Graph.html#PhilLib.Modal.missing_strict) · [Attribution](Derivations.md#origin-phillibmodalimage_iff)

**Model choice**  [`Modal.Model`](../PhilLib/Logic/ModalTranslation.lean#L19) · **Carrier**  `PhilLib.Modal.Formula Unit`

The missed point falsifies the atom despite having no successors. Omitting a point with identical truth values need not give strictness.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L32) · With identical dead ends, missing a second copy changes no global formula. On a singleton any locally true premise is already global.

**Dependency path**  `Modal.missing_strict` → `Modal.global` → `Modal.Model`

<a id="implicit-phillibmodals4_frames"></a>

### Equivalent · `Modal.s4_frames`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L114) · [Diagram](Graph.html#PhilLib.Modal.s4_frames) · [Attribution](Derivations.md#origin-phillibmodalvalidates_iff)

**Definition**  [`Modal.Validates`](../PhilLib/Logic/ModalSystems.lean#L97) · **Carrier**  `PhilLib.Relation W`

Named atomic tests recover reflexivity and transitivity separately. A reflexive frame may still violate the boxed iteration axiom.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L234) · Reflexive adjacency can lose a boxed atom after just one step.

<a id="implicit-phillibmodals4_s5"></a>

### Strict · `Modal.s4_s5`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L219) · [Diagram](Graph.html#PhilLib.Modal.s4_s5) · [Attribution](Derivations.md#origin-phillibmodalk_kd)

**Definition**  [`Modal.includes`](../PhilLib/Logic/ModalSystems.lean#L82) · **Carrier**  `PhilLib.Modal.Formula A`

The extra 5 rules out a one-way edge on a reflexive preorder. Such an edge is available for an S4 countervaluation.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L175) · A two-point chain separates classicality from comparability and local from future negation.

<a id="implicit-phillibmodals5_frames"></a>

### Equivalent · `Modal.s5_frames`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L133) · [Diagram](Graph.html#PhilLib.Modal.s5_frames) · [Attribution](Derivations.md#origin-phillibmodalvalidates_iff)

**Definition**  [`Modal.includes`](../PhilLib/Logic/ModalSystems.lean#L82) · **Carrier**  `PhilLib.Relation W`

Although the S5 axiom list contains 4, its frame condition follows from T and 5 alone. Each included schema is still sound.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L243) · Recover S5 validity without separately imposing transitivity.

<a id="implicit-phillibmodalsystems_independent"></a>

### Independent · `Modal.systems_independent`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L208) · [Diagram](Graph.html#PhilLib.Modal.systems_independent) · [Attribution](Derivations.md#origin-phillibmodalk_kd)

**Definition**  [`Modal.derives`](../PhilLib/Logic/ModalSystems.lean#L94) · **Carrier**  `PhilLib.Modal.Formula A`

Soundness permits opposite separating frames, one lacking T and one lacking 5. A shared reflexive equivalence frame prevents derivability of falsity in either.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L226) · Allow the nonactual target to be feasible. D and both introspections survive without T.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L175) · A two-point chain separates classicality from comparability and local from future negation.

<a id="implicit-phillibmodalvalidates_iff"></a>

### Equivalent · `Modal.validates_iff`

[Original proof](../PhilLib/Logic/ModalSystems.lean#L101) · [Diagram](Graph.html#PhilLib.Modal.validates_iff) · [Attribution](Derivations.md#origin-phillibmodalvalidates_iff)

**Definition**  [`Modal.Validates`](../PhilLib/Logic/ModalSystems.lean#L97) · **Carrier**  `PhilLib.Relation W`

Soundness propagates the included schemas to all derivations. Recovering a frame condition requires the freedom to vary an atomic valuation.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L220) · A fixed true atom passes T even on a nonreflexive frame.

<a id="implicit-phillibquantifiedbarcan_iff"></a>

### Equivalent · `Quantified.barcan_iff`

[Original proof](../PhilLib/Logic/Quantified.lean#L49) · [Diagram](Graph.html#PhilLib.Quantified.barcan_iff) · [Attribution](Derivations.md#origin-phillibquantifiedbarcan_iff)

**Definition**  [`Quantified.Barcan`](../PhilLib/Logic/Quantified.lean#L27) · **Carrier**  `PhilLib.Quantified.Domain W D`

An arbitrary predicate can name the starting domain and expose any newcomer. Transporting universal instances only needs backward inclusion along each edge.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L268) · With two objects and one permanent resident, adding just one object distinguishes the rules.

<a id="implicit-phillibquantifiedbarcan_independent"></a>

### Independent · `Quantified.barcan_independent`

[Original proof](../PhilLib/Logic/Quantified.lean#L94) · [Diagram](Graph.html#PhilLib.Quantified.barcan_independent) · [Attribution](Derivations.md#origin-phillibquantifiedsymmetric_equivalence)

**Model choice**  [`Quantified.step`](../PhilLib/Logic/Quantified.lean#L88) · **Carrier**  `PhilLib.Quantified.Populated`

A one-way edge allows independent gains and losses despite a permanent inhabitant. A return edge makes the two inclusion tests coincide.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L268) · With two objects and one permanent resident, adding just one object distinguishes the rules.

<a id="implicit-phillibquantifiedboth_iff"></a>

### Equivalent · `Quantified.both_iff`

[Original proof](../PhilLib/Logic/Quantified.lean#L67) · [Diagram](Graph.html#PhilLib.Quantified.both_iff) · [Attribution](Derivations.md#origin-phillibquantifiedbarcan_iff)

**Definition**  [`Quantified.ConstantAlong`](../PhilLib/Logic/Quantified.lean#L45) · **Carrier**  `PhilLib.Quantified.Domain W D`

Both directions determine extensional equality on each edge. No constraint connects distinct components.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L279) · Both principles can hold on a reflexive frame whose two nonempty domains are disjoint.

<a id="implicit-phillibquantifiedconverse_iff"></a>

### Equivalent · `Quantified.converse_iff`

[Original proof](../PhilLib/Logic/Quantified.lean#L58) · [Diagram](Graph.html#PhilLib.Quantified.converse_iff) · [Attribution](Derivations.md#origin-phillibquantifiedbarcan_iff)

**Definition**  [`Quantified.ConverseBarcan`](../PhilLib/Logic/Quantified.lean#L32) · **Carrier**  `PhilLib.Quantified.Domain W D`

Testing with the domain predicate itself recovers forward inclusion. New objects pose no obstacle to carrying old instances forward.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L268) · With two objects and one permanent resident, adding just one object distinguishes the rules.

<a id="implicit-phillibrelevancecontraposition"></a>

### Equivalent · `Relevance.contraposition`

[Original proof](../PhilLib/Logic/Relevance.lean#L69) · [Diagram](Graph.html#PhilLib.Relevance.contraposition) · [Attribution](Derivations.md#origin-phillibrelevancenormal_iff)

**Structure field**  [`Relevance.Frame`](../PhilLib/Logic/Relevance.lean#L17) · **Carrier**  `PhilLib.Relevance.Formula A × PhilLib.Relevance.Formula A`

Normal diagonality gives pointwise implication, so forward contraposition can test any starred point. Reflection requires enough such points, supplied by involution.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L364) · Without surjectivity a constant star misses a failure of implication and breaks double negation.

<a id="implicit-phillibrelevancedouble_neg"></a>

### Equivalent · `Relevance.double_neg`

[Original proof](../PhilLib/Logic/Relevance.lean#L63) · [Diagram](Graph.html#PhilLib.Relevance.double_neg) · [Attribution](Derivations.md#origin-phillibrelevancenormal_iff)

**Structure field**  [`Relevance.Frame`](../PhilLib/Logic/Relevance.lean#L17) · **Carrier**  `W`

Two negations evaluate back at the original world by involution and classical double-negation elimination. A constant star need not return there.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L364) · Without surjectivity a constant star misses a failure of implication and breaks double negation.

<a id="implicit-phillibrelevancefirst_degree"></a>

### Equivalent · `Relevance.first_degree`

[Original proof](../PhilLib/Logic/Paraconsistency.lean#L187) · [Diagram](Graph.html#PhilLib.Relevance.first_degree) · [Attribution](Derivations.md#origin-phillibrelevancesigned_truth)

**Model choice**  [`Relevance.twins`](../PhilLib/Logic/Paraconsistency.lean#L174) · **Carrier**  `PhilLib.ManyValued.Formula A × PhilLib.ManyValued.Formula A`

The two starred worlds realize independent signs for each atom. The identification with FDE is limited to the embedded fragment without internal implications.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L328) · A single starred pair realizes a glut and a gap simultaneously on distinct letters.

<a id="implicit-phillibrelevancerelevant_strict_classical"></a>

### Strict · `Relevance.relevant_strict_classical`

[Original proof](../PhilLib/Logic/Relevance.lean#L170) · [Diagram](Graph.html#PhilLib.Relevance.relevant_strict_classical) · [Attribution](Derivations.md#origin-phillibrelevancematerial)

**Model choice**  [`Relevance.singleton`](../PhilLib/Logic/Relevance.lean#L151) · **Carrier**  `PhilLib.Relevance.Formula Bool`

The one-point reading admits an unrelated consequent that is true by identity. Normal links at other points need not preserve this classical inference.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L374) · Restriction to the classical singleton licenses a disjoint premise and identity consequent.

<a id="implicit-phillibrelevancesharing_strict"></a>

### Strict · `Relevance.sharing_strict`

[Original proof](../PhilLib/Logic/Relevance.lean#L163) · [Diagram](Graph.html#PhilLib.Relevance.sharing_strict) · [Attribution](Derivations.md#origin-phillibrelevancetwin_pattern)

**Definition**  [`Relevance.Shares`](../PhilLib/Logic/Relevance.lean#L89) · **Carrier**  `PhilLib.Relevance.Formula A × PhilLib.Relevance.Formula A`

A shared occurrence imposes no semantic agreement on polarity or on additional conjuncts. One extra false conjunct defeats the converse.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L384) · Even a positive shared occurrence need not entail the additional conjunct.

<a id="implicit-phillibrelevancevariable_sharing"></a>

### Implies · `Relevance.variable_sharing`

[Original proof](../PhilLib/Logic/Relevance.lean#L135) · [Diagram](Graph.html#PhilLib.Relevance.variable_sharing) · [Attribution](Derivations.md#origin-phillibrelevancetwin_pattern)

**Model choice**  [`Relevance.separating`](../PhilLib/Logic/Relevance.lean#L92) · **Carrier**  `PhilLib.Relevance.Formula A × PhilLib.Relevance.Formula A`

The quantifier over frames includes nonnormal links that separate disjoint vocabularies. Restricting to the singleton admits implications with no shared atom.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L374) · Restriction to the classical singleton licenses a disjoint premise and identity consequent.

<a id="implicit-phillibrestrictedfitchcomplement"></a>

### Equivalent · `RestrictedFitch.complement`

[Original proof](../PhilLib/Logic/RestrictedFitch.lean#L57) · [Diagram](Graph.html#PhilLib.RestrictedFitch.complement) · [Attribution](Derivations.md#origin-phillibrestrictedfitchcomplement)

**Definition**  [`RestrictedFitch.Factual`](../PhilLib/Logic/RestrictedFitch.lean#L54) · **Carrier**  `PhilLib.Intension PhilLib.RestrictedFitch.State`

Negation preserves independence from the second coordinate, with classical double negation for the reverse. This closure does not ensure admission of Moore sentences.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L293) · The complement-closed factual fragment can be learned while unrestricted knowability fails.

<a id="implicit-phillibrestrictedfitchunrestricted"></a>

### Equivalent · `RestrictedFitch.unrestricted`

[Original proof](../PhilLib/Logic/RestrictedFitch.lean#L29) · [Diagram](Graph.html#PhilLib.RestrictedFitch.unrestricted) · [Attribution](Derivations.md#origin-phillibrestrictedfitchunrestricted)

**Definition**  [`RestrictedFitch.Possible`](../PhilLib/Logic/RestrictedFitch.lean#L17) · **Carrier**  `PhilLib.Epistemology.Operator W`

The always-true admission condition tests every proposition. Limiting admission to first-coordinate facts can preserve learnability while unrestricted knowability fails.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L293) · The complement-closed factual fragment can be learned while unrestricted knowability fails.

<a id="implicit-phillibsuccessortestsrows_equivalent"></a>

### Equivalent · `SuccessorTests.rows_equivalent`

[Original proof](../PhilLib/Logic/SuccessorTests.lean#L102) · [Diagram](Graph.html#PhilLib.SuccessorTests.rows_equivalent) · [Attribution](Derivations.md#origin-phillibsuccessortestsreport_box)

**Definition**  [`SuccessorTests.OmitsEach`](../PhilLib/Logic/SuccessorTests.lean#L33) · **Carrier**  `I → PhilLib.Intension W`

The empty theory leaves every point in scope for the isolation test. On one world, even full agreement between point profiles cannot tell the empty row from the universal row without a false test.

- [Lean test](../PhilLibTest/Logic/SuccessorTests.lean#L38) · Without a false test an empty row and the only nonempty row can agree.
- [Lean test](../PhilLibTest/Logic/SuccessorTests.lean#L28) · Replacing one copy with its complement permits reconstruction of every set, even though the test list contains neither a tautology nor falsity.

[Library · `SuccessorTests.recover_iff_omits`](../PhilLib/Logic/SuccessorTests.lean#L42)

<a id="implicit-phillibsuccessortestsrows_strict"></a>

### Strict · `SuccessorTests.rows_strict`

[Original proof](../PhilLib/Logic/SuccessorTests.lean#L107) · [Diagram](Graph.html#PhilLib.SuccessorTests.rows_strict) · [Attribution](Derivations.md#origin-phillibsuccessortestsrecoverscem_of_rows)

**Model choice**  [`SuccessorTests.necessityReport`](../PhilLib/Logic/SuccessorTests.lean#L19) · **Carrier**  `Bool → PhilLib.Intension Bool`

Every set is a possible row and duplicate test slots are allowed. Two distinct nonempty rows already refute the converse. Filling one slot with the complementary test restores recovery.

- [Lean test](../PhilLibTest/Logic/SuccessorTests.lean#L11) · Removing the positive alternative leaves two different nonempty rows with exactly the same reports, even though a positive test separates the points.
- [Lean test](../PhilLibTest/Logic/SuccessorTests.lean#L28) · Replacing one copy with its complement permits reconstruction of every set, even though the test list contains neither a tautology nor falsity.

[Library · `SuccessorTests.recoversCEM_of_rows`](../PhilLib/Logic/SuccessorTests.lean#L85)

**Dependency path**  `SuccessorTests.rows_strict` → `SuccessorTests.RecoversRows` → `SuccessorTests.necessityReport`

<a id="implicit-phillibtensecollapse_iff"></a>

### Equivalent · `Tense.collapse_iff`

[Original proof](../PhilLib/Logic/Tense.lean#L130) · [Diagram](Graph.html#PhilLib.Tense.collapse_iff) · [Attribution](Derivations.md#origin-phillibtensecollapse_iff)

**Definition**  [`Tense.F`](../PhilLib/Logic/Tense.lean#L23) · **Carrier**  `PhilLib.Relation T`

Arbitrary singleton events detect a missing two-step shortcut. Transitive strict time can still have immediate successors.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L445) · A single strict step is transitive but not dense. Identity is dense by factoring each edge through its source.

<a id="implicit-phillibtenseconverse_iff"></a>

### Equivalent · `Tense.converse_iff`

[Original proof](../PhilLib/Logic/Tense.lean#L36) · [Diagram](Graph.html#PhilLib.Tense.converse_iff) · [Attribution](Derivations.md#origin-phillibtenseconverse_iff)

**Definition**  [`Tense.reverse`](../PhilLib/Logic/Tense.lean#L20) · **Carrier**  `PhilLib.Relation T × PhilLib.Relation T`

Each return schema yields only one inclusion by testing singletons. Both are needed to identify the past relation with the exact converse.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L455) · One return law allows a past relation containing spurious edges.

<a id="implicit-phillibtenseever_iff"></a>

### Equivalent · `Tense.ever_iff`

[Original proof](../PhilLib/Logic/TemporalApplications.lean#L28) · [Diagram](Graph.html#PhilLib.Tense.ever_iff) · [Attribution](Derivations.md#origin-phillibtenseever_iff)

**Definition**  [`Tense.Ever`](../PhilLib/Logic/TemporalApplications.lean#L20) · **Carrier**  `PhilLib.Relation T`

Past, present and future exhaust existence only when every date is comparable with the evaluation date. A singleton event exposes a disconnected date.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L463) · Two isolated but reflexive dates pass both local linearities and both scope exchanges.

<a id="implicit-phillibtenseexchange_iff"></a>

### Equivalent · `Tense.exchange_iff`

[Original proof](../PhilLib/Logic/TemporalApplications.lean#L74) · [Diagram](Graph.html#PhilLib.Tense.exchange_iff) · [Attribution](Derivations.md#origin-phillibtenseisolated_exchange)

**Model choice**  [`Tense.isolated`](../PhilLib/Logic/TemporalApplications.lean#L53) · **Carrier**  `PhilLib.Relation T`

Exchange checks accessible dates in both directions. An isolated occupant can be excluded at an incomparable date despite satisfying both exchanges.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L463) · Two isolated but reflexive dates pass both local linearities and both scope exchanges.

<a id="implicit-phillibtenseexpansion_iff"></a>

### Equivalent · `Tense.expansion_iff`

[Original proof](../PhilLib/Logic/Tense.lean#L139) · [Diagram](Graph.html#PhilLib.Tense.expansion_iff) · [Attribution](Derivations.md#origin-phillibtensecollapse_iff)

**Definition**  [`Tense.Dense`](../PhilLib/Logic/Tense.lean#L127) · **Carrier**  `PhilLib.Relation T`

The intermediate witness need only factor an edge. Reflexive loops can supply it, while a strict successor edge may have no intermediate point.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L445) · A single strict step is transitive but not dense. Identity is dense by factoring each edge through its source.

<a id="implicit-phillibtenselin_iff"></a>

### Equivalent · `Tense.lin_iff`

[Original proof](../PhilLib/Logic/Tense.lean#L159) · [Diagram](Graph.html#PhilLib.Tense.lin_iff) · [Attribution](Derivations.md#origin-phillibtenselin_iff)

**Definition**  [`Tense.ForwardLinear`](../PhilLib/Logic/Tense.lean#L150) · **Carrier**  `PhilLib.Relation T`

The schema compares two points reached from a common predecessor. It never compares points in distinct components.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L463) · Two isolated but reflexive dates pass both local linearities and both scope exchanges.

<a id="implicit-phillibtenselocal_strict"></a>

### Strict · `Tense.local_strict`

[Original proof](../PhilLib/Logic/TemporalApplications.lean#L82) · [Diagram](Graph.html#PhilLib.Tense.local_strict) · [Attribution](Derivations.md#origin-phillibtenseisolated_exchange)

**Definition**  [`Tense.LinF`](../PhilLib/Logic/Tense.lean#L155) · **Carrier**  `PhilLib.Relation Bool`

Linearities in both directions still miss disconnected pairs. Reflexive loops give every point a predecessor and a successor without connecting those pairs.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L463) · Two isolated but reflexive dates pass both local linearities and both scope exchanges.

<a id="implicit-phillibtensesometime_iff"></a>

### Equivalent · `Tense.sometime_iff`

[Original proof](../PhilLib/Logic/Tense.lean#L79) · [Diagram](Graph.html#PhilLib.Tense.sometime_iff) · [Attribution](Derivations.md#origin-phillibtenseconverse_iff)

**Definition**  [`Tense.sometime`](../PhilLib/Logic/Tense.lean#L68) · **Carrier**  `T`

Negated universal failure becomes a diamond by classical duality. A past or future endpoint still has no witness in the missing direction.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L445) · A single strict step is transitive but not dense. Identity is dense by factoring each edge through its source.

<a id="implicit-phillibtimeexamplesdelayed_open"></a>

### Separates · `Time.Examples.delayed_open`

[Original proof](../PhilLib/Logic/Time.lean#L350) · [Diagram](Graph.html#PhilLib.Time.Examples.delayed_open) · [Attribution](Derivations.md#origin-phillibtimeexamplesdelayed_open)

**Model choice**  [`Time.Examples.delayed`](../PhilLib/Logic/Time.lean#L328) · **Carrier**  `PhilLib.Time.Cone (Option Bool) Bool`

The common initial point guarantees intersecting histories while the later leaves disagree on a singleton event. The two notions of openness diverge there.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L480) · Overlapping histories disagree on a leaf, and reaching some leaf need not mean sharing one.

<a id="implicit-phillibtimeexamplesdeterminacy_strict_excludedmiddle"></a>

### Strict · `Time.Examples.determinacy_strict_excludedMiddle`

[Original proof](../PhilLib/Logic/Time.lean#L396) · [Diagram](Graph.html#PhilLib.Time.Examples.determinacy_strict_excludedMiddle) · [Attribution](Derivations.md#origin-phillibtimeexamplesdeterminacy_strict_excludedmiddle)

**Definition**  [`Time.ExcludedMiddle`](../PhilLib/Logic/Time.lean#L177) · **Carrier**  `PhilLib.Time.Cone Bool Bool`

Classical bivalence applies separately to each history. It gives no common verdict across histories even when they share a beginning.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L480) · Overlapping histories disagree on a leaf, and reaching some leaf need not mean sharing one.

<a id="implicit-phillibtimeexamplesfork_settled_equivalent_uniform"></a>

### Equivalent · `Time.Examples.fork_settled_equivalent_uniform`

[Original proof](../PhilLib/Logic/Time.lean#L359) · [Diagram](Graph.html#PhilLib.Time.Examples.fork_settled_equivalent_uniform) · [Attribution](Derivations.md#origin-phillibtimeexamplesdelayed_open)

**Model choice**  [`Time.Examples.fork`](../PhilLib/Logic/Time.lean#L300) · **Carrier**  `PhilLib.Intension Bool`

Uniform truth at the leaves characterizes settlement because each fork history is a singleton. A line can settle a nonuniform event.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L497) · The same leaf test changes status when histories extend across both points.

<a id="implicit-phillibtimeexamplesinevitable_strict_possible"></a>

### Strict · `Time.Examples.inevitable_strict_possible`

[Original proof](../PhilLib/Logic/Time.lean#L404) · [Diagram](Graph.html#PhilLib.Time.Examples.inevitable_strict_possible) · [Attribution](Derivations.md#origin-phillibtimeexamplesdeterminacy_strict_excludedmiddle)

**Model choice**  [`Time.Examples.fork`](../PhilLib/Logic/Time.lean#L300) · **Carrier**  `PhilLib.Intension Bool`

A leaf event occurs along only one fork history. Keeping the same two history labels while making both paths complete eliminates that gap.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L497) · The same leaf test changes status when histories extend across both points.

<a id="implicit-phillibtimeexamplesshared_strict_inevitable"></a>

### Strict · `Time.Examples.shared_strict_inevitable`

[Original proof](../PhilLib/Logic/Time.lean#L411) · [Diagram](Graph.html#PhilLib.Time.Examples.shared_strict_inevitable) · [Attribution](Derivations.md#origin-phillibtimeexamplesdeterminacy_strict_excludedmiddle)

**Definition**  [`Time.Shared`](../PhilLib/Logic/Time.lean#L167) · **Carrier**  `PhilLib.Time.Cone Bool Bool × PhilLib.Intension Bool`

Inevitability allows a different occurrence per history. Even intersecting histories may have no shared occurrence of the chosen event.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L480) · Overlapping histories disagree on a leaf, and reaching some leaf need not mean sharing one.

<a id="implicit-phillibtimedeterminacy_equivalent_agreement"></a>

### Equivalent · `Time.determinacy_equivalent_agreement`

[Original proof](../PhilLib/Logic/Time.lean#L254) · [Diagram](Graph.html#PhilLib.Time.determinacy_equivalent_agreement) · [Attribution](Derivations.md#origin-phillibtimedeterminacy_equivalent_collapse)

**Definition**  [`Time.Along`](../PhilLib/Logic/Time.lean#L158) · **Carrier**  `PhilLib.Time.Cone T H`

Agreement is tested for each history and each event. A single branch-specific occurrence defeats agreement even if the histories intersect.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L480) · Overlapping histories disagree on a leaf, and reaching some leaf need not mean sharing one.

<a id="implicit-phillibtimedeterminacy_equivalent_collapse"></a>

### Equivalent · `Time.determinacy_equivalent_collapse`

[Original proof](../PhilLib/Logic/Time.lean#L241) · [Diagram](Graph.html#PhilLib.Time.determinacy_equivalent_collapse) · [Attribution](Derivations.md#origin-phillibtimedeterminacy_equivalent_collapse)

**Definition**  [`Time.Settled`](../PhilLib/Logic/Time.lean#L170) · **Carrier**  `PhilLib.Time.Cone T H`

Once some history witnesses the event the uniform negative alternative is unavailable. Classical case analysis supplies settlement from the collapse.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L480) · Overlapping histories disagree on a leaf, and reaching some leaf need not mean sharing one.

<a id="implicit-phillibtimefuture_em_equivalent_intersection"></a>

### Equivalent · `Time.future_em_equivalent_intersection`

[Original proof](../PhilLib/Logic/Time.lean#L184) · [Diagram](Graph.html#PhilLib.Time.future_em_equivalent_intersection) · [Attribution](Derivations.md#origin-phillibtimefuture_em_equivalent_intersection)

**Definition**  [`Time.FutureExcludedMiddle`](../PhilLib/Logic/Time.lean#L180) · **Carrier**  `PhilLib.Time.Cone T H`

The complement is taken at points before quantifying over histories. A shared point can therefore secure the disjunction without securing agreement.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L480) · Overlapping histories disagree on a leaf, and reaching some leaf need not mean sharing one.

<a id="implicit-phillibtimeinevitable_implies_possible"></a>

### Implies · `Time.inevitable_implies_possible`

[Original proof](../PhilLib/Logic/Time.lean#L217) · [Diagram](Graph.html#PhilLib.Time.inevitable_implies_possible) · [Attribution](Derivations.md#origin-phillibtimepossible_iff)

**Structure field**  [`Time.Cone`](../PhilLib/Logic/Time.lean#L144) · **Carrier**  `PhilLib.Intension T`

The proof selects one history from the inhabitance field. Without any histories the universal claim can hold while the existential claim fails.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L504) · Empty histories invalidate the universal-to-existential inference even on empty time.

<a id="implicit-phillibtimelinear_equivalent_determinate"></a>

### Equivalent · `Time.linear_equivalent_determinate`

[Original proof](../PhilLib/Logic/Time.lean#L268) · [Diagram](Graph.html#PhilLib.Time.linear_equivalent_determinate) · [Attribution](Derivations.md#origin-phillibtimedeterminacy_equivalent_collapse)

**Structure field**  [`Time.Cone`](../PhilLib/Logic/Time.lean#L144) · **Carrier**  `PhilLib.Time.Cone T H`

Maximality fills each path on a linear order. In reverse, coverage and the chain condition turn singleton agreement into comparability.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L509) · Cover a line by singleton subchains. Without maximality the leaf remains path-dependent.

<a id="implicit-phillibtimelinear_equivalent_shared"></a>

### Equivalent · `Time.linear_equivalent_shared`

[Original proof](../PhilLib/Logic/Time.lean#L282) · [Diagram](Graph.html#PhilLib.Time.linear_equivalent_shared) · [Attribution](Derivations.md#origin-phillibtimedeterminacy_equivalent_collapse)

**Structure field**  [`Time.Cone`](../PhilLib/Logic/Time.lean#L144) · **Carrier**  `PhilLib.Time.Cone T H`

On a line maximality makes each possible witness common to all paths. Truncated chains can cover the line while defeating that step.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L509) · Cover a line by singleton subchains. Without maximality the leaf remains path-dependent.

<a id="implicit-phillibtimeshared_implies_inevitable"></a>

### Implies · `Time.shared_implies_inevitable`

[Original proof](../PhilLib/Logic/Time.lean#L213) · [Diagram](Graph.html#PhilLib.Time.shared_implies_inevitable) · [Attribution](Derivations.md#origin-phillibtimepossible_iff)

**Definition**  [`Time.Shared`](../PhilLib/Logic/Time.lean#L167) · **Carrier**  `PhilLib.Intension T`

A shared occasion can be reused on every path independently of order. When the occasion varies by path the implication need not reverse.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L480) · Overlapping histories disagree on a leaf, and reaching some leaf need not mean sharing one.

<a id="area-metaethics"></a>

## Metaethics

<a id="implicit-phillibmoralclaimsactual_error_iff"></a>

### Equivalent · `MoralClaims.actual_error_iff`

[Original proof](../PhilLib/Metaethics/Partial.lean#L48) · [Diagram](Graph.html#PhilLib.MoralClaims.actual_error_iff) · [Attribution](Derivations.md#origin-phillibmoralclaimsbivalence_iff)

**Definition**  [`MoralClaims.ActualTotal`](../PhilLib/Metaethics/Partial.lean#L28) · **Carrier**  `PhilLib.MoralClaims.Speech S A`

Local totality closes the gap between lack of success and universal actual falsity. No verdict at another state is needed.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L627) · At the actual state alone, failure and uniform falsity agree under totality.

[Library · `MoralClaims.no_success_iff`](../PhilLib/Metaethics/Realism.lean#L139)

<a id="implicit-phillibmoralclaimsbivalence_iff"></a>

### Equivalent · `MoralClaims.bivalence_iff`

[Original proof](../PhilLib/Metaethics/Partial.lean#L36) · [Diagram](Graph.html#PhilLib.MoralClaims.bivalence_iff) · [Attribution](Derivations.md#origin-phillibmoralclaimsbivalence_iff)

**Structure field**  [`MoralClaims.Speech`](../PhilLib/Metaethics/Partial.lean#L16) · **Carrier**  `PhilLib.MoralClaims.Speech S A`

A returned verdict guarantees aptitude by the sound field. The belief and totality data alone impose no such constraint on a freely assigned aptitude predicate.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L597) · Without soundness, total belief reports need not have any apt subject matter.

<a id="implicit-phillibmoralclaimscomponents"></a>

### Independent · `MoralClaims.components`

[Original proof](../PhilLib/Metaethics/Realism.lean#L119) · [Diagram](Graph.html#PhilLib.MoralClaims.components) · [Attribution](Derivations.md#origin-phillibmoralclaimscomponents)

**Structure field**  [`MoralClaims.Practice`](../PhilLib/Metaethics/Realism.lean#L14) · **Carrier**  `PhilLib.MoralClaims.Practice Bool Unit`

Belief and attitude are independent coordinates. Even stable successful cognitive reports can carry the practical attitude.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L638) · Believing and expressing an attitude are jointly realizable even with invariant verdicts.

<a id="implicit-phillibmoralclaimserror_conflict"></a>

### Conflict · `MoralClaims.error_conflict`

[Original proof](../PhilLib/Metaethics/Realism.lean#L109) · [Diagram](Graph.html#PhilLib.MoralClaims.error_conflict) · [Attribution](Derivations.md#origin-phillibmoralclaimserror_iff)

**Definition**  [`MoralClaims.Success`](../PhilLib/Metaethics/Realism.lean#L32) · **Carrier**  `PhilLib.MoralClaims.Practice Bool Unit`

A true actual verdict contradicts uniform actual falsity directly. A claim is needed for the successful side to be inhabited.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L627) · At the actual state alone, failure and uniform falsity agree under totality.
- [Lean test](../PhilLibTest/HiddenPractice.lean#L619) · Remove the last claim and purity, cognitive status and error coexist.

[Library · `MoralClaims.no_success_iff`](../PhilLib/Metaethics/Realism.lean#L139)

<a id="implicit-phillibmoralclaimserror_iff"></a>

### Equivalent · `MoralClaims.error_iff`

[Original proof](../PhilLib/Metaethics/Realism.lean#L57) · [Diagram](Graph.html#PhilLib.MoralClaims.error_iff) · [Attribution](Derivations.md#origin-phillibmoralclaimserror_iff)

**Definition**  [`MoralClaims.Cognitive`](../PhilLib/Metaethics/Realism.lean#L21) · **Carrier**  `PhilLib.MoralClaims.Practice S A`

Universal bivalence already supplies the needed actual totality. Neither belief nor remote verdicts enter the step from no success to uniform falsity.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L627) · At the actual state alone, failure and uniform falsity agree under totality.

[Library · `MoralClaims.no_success_iff`](../PhilLib/Metaethics/Realism.lean#L139)

<a id="implicit-phillibmoralclaimsgap_strict"></a>

### Strict · `MoralClaims.gap_strict`

[Original proof](../PhilLib/Metaethics/Partial.lean#L88) · [Diagram](Graph.html#PhilLib.MoralClaims.gap_strict) · [Attribution](Derivations.md#origin-phillibmoralclaimsgap_strict)

**Definition**  [`MoralClaims.Gap`](../PhilLib/Metaethics/Partial.lean#L25) · **Carrier**  `PhilLib.MoralClaims.Speech Bool Unit`

Actual falsity rules out every gap. The witness for strictness also needs no success, since a gap can coexist with a different true claim.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L613) · A gap alone does not rule out a successful claim about a different act.

<a id="implicit-phillibmoralclaimsglobal_strict"></a>

### Strict · `MoralClaims.global_strict`

[Original proof](../PhilLib/Metaethics/Partial.lean#L99) · [Diagram](Graph.html#PhilLib.MoralClaims.global_strict) · [Attribution](Derivations.md#origin-phillibmoralclaimsgap_strict)

**Model choice**  [`MoralClaims.assertion`](../PhilLib/Metaethics/Partial.lean#L84) · **Carrier**  `PhilLib.MoralClaims.Speech Bool Unit`

Varying a nonactual verdict creates the separation while all actual verdicts are false. One available state removes this freedom.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L604) · On a singleton state space actual errors already give global bivalence.

<a id="implicit-phillibmoralclaimsinvariant_iff"></a>

### Equivalent · `MoralClaims.invariant_iff`

[Original proof](../PhilLib/Metaethics/Realism.lean#L49) · [Diagram](Graph.html#PhilLib.MoralClaims.invariant_iff) · [Attribution](Derivations.md#origin-phillibmoralclaimsinvariant_iff)

**Structure field**  [`MoralClaims.Practice`](../PhilLib/Metaethics/Realism.lean#L14) · **Carrier**  `PhilLib.MoralClaims.Practice S A`

The actual state supplies a representative verdict function. Equality compares all reported verdicts, leaving belief and attitude untouched.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L633) · Invariance adds nothing on a singleton state space.

<a id="implicit-phillibmoralclaimsminimal_strict"></a>

### Strict · `MoralClaims.minimal_strict`

[Original proof](../PhilLib/Metaethics/Realism.lean#L114) · [Diagram](Graph.html#PhilLib.MoralClaims.minimal_strict) · [Attribution](Derivations.md#origin-phillibmoralclaimserror_iff)

**Model choice**  [`MoralClaims.constant`](../PhilLib/Metaethics/Realism.lean#L90) · **Carrier**  `PhilLib.MoralClaims.Practice Bool Unit`

A total but uniformly false report omits success. With no claims even the stronger position lacks a witness.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L619) · Remove the last claim and purity, cognitive status and error coexist.
- [Lean test](../PhilLibTest/HiddenPractice.lean#L627) · At the actual state alone, failure and uniform falsity agree under totality.

[Library · `MoralClaims.no_success_iff`](../PhilLib/Metaethics/Realism.lean#L139)

**Dependency path**  `MoralClaims.minimal_strict` → `MoralClaims.error_conflict` → `MoralClaims.constant`

<a id="implicit-phillibmoralclaimsmissing_verdict"></a>

### Equivalent · `MoralClaims.missing_verdict`

[Original proof](../PhilLib/Metaethics/Partial.lean#L64) · [Diagram](Graph.html#PhilLib.MoralClaims.missing_verdict) · [Attribution](Derivations.md#origin-phillibmoralclaimsbivalence_iff)

**Definition**  [`MoralClaims.Gap`](../PhilLib/Metaethics/Partial.lean#L25) · **Carrier**  `PhilLib.MoralClaims.Speech S A`

The split uses aptitude from propositional status and a failure of success across the vocabulary. A gap by itself would not establish that failure.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L613) · A gap alone does not rule out a successful claim about a different act.

<a id="implicit-phillibmoralclaimsno_verdict"></a>

### Separates · `MoralClaims.no_verdict`

[Original proof](../PhilLib/Metaethics/Realism.lean#L131) · [Diagram](Graph.html#PhilLib.MoralClaims.no_verdict) · [Attribution](Derivations.md#origin-phillibmoralclaimscomponents)

**Model choice**  [`MoralClaims.stance`](../PhilLib/Metaethics/Realism.lean#L93) · **Carrier**  `PhilLib.MoralClaims.Practice Bool Unit`

Purity withholds every verdict. Distinguishing this from cognitive error through missing verdicts requires an available claim.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L619) · Remove the last claim and purity, cognitive status and error coexist.

**Dependency path**  `MoralClaims.no_verdict` → `MoralClaims.pure_conflict` → `MoralClaims.stance`

<a id="implicit-phillibmoralclaimspartition"></a>

### Equivalent · `MoralClaims.partition`

[Original proof](../PhilLib/Metaethics/Realism.lean#L74) · [Diagram](Graph.html#PhilLib.MoralClaims.partition) · [Attribution](Derivations.md#origin-phillibmoralclaimserror_iff)

**Definition**  [`MoralClaims.Cognitive`](../PhilLib/Metaethics/Realism.lean#L21) · **Carrier**  `PhilLib.MoralClaims.Practice S A`

This dichotomy is relative to cognition. Actual totality accounts for the negative branch and excludes an unclassified actual gap.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L627) · At the actual state alone, failure and uniform falsity agree under totality.

[Library · `MoralClaims.no_success_iff`](../PhilLib/Metaethics/Realism.lean#L139)

<a id="implicit-phillibmoralclaimspure_conflict"></a>

### Conflict · `MoralClaims.pure_conflict`

[Original proof](../PhilLib/Metaethics/Realism.lean#L125) · [Diagram](Graph.html#PhilLib.MoralClaims.pure_conflict) · [Attribution](Derivations.md#origin-phillibmoralclaimscomponents)

**Definition**  [`MoralClaims.Pure`](../PhilLib/Metaethics/Realism.lean#L28) · **Carrier**  `PhilLib.MoralClaims.Practice Bool Unit`

Pure expression excludes both beliefs and verdicts, each independently sufficient for incompatibility with cognition on an inhabited vocabulary.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L619) · Remove the last claim and purity, cognitive status and error coexist.
- [Lean test](../PhilLibTest/HiddenPractice.lean#L638) · Believing and expressing an attitude are jointly realizable even with invariant verdicts.

<a id="implicit-phillibmoralclaimsrobust_strict"></a>

### Strict · `MoralClaims.robust_strict`

[Original proof](../PhilLib/Metaethics/Realism.lean#L101) · [Diagram](Graph.html#PhilLib.MoralClaims.robust_strict) · [Attribution](Derivations.md#origin-phillibmoralclaimsinvariant_iff)

**Definition**  [`MoralClaims.Robust`](../PhilLib/Metaethics/Realism.lean#L41) · **Carrier**  `PhilLib.MoralClaims.Practice Bool Unit`

Holding every verdict fixed under state changes strengthens a successful cognitive report only where variation across states is possible.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L633) · Invariance adds nothing on a singleton state space.

<a id="implicit-phillibnormembeddingconsequence_iff"></a>

### Equivalent · `NormEmbedding.consequence_iff`

[Original proof](../PhilLib/Metaethics/Embedding.lean#L55) · [Diagram](Graph.html#PhilLib.NormEmbedding.consequence_iff) · [Attribution](Derivations.md#origin-phillibnormembeddingstates_iff)

**Model choice**  [`NormEmbedding.Point`](../PhilLib/Metaethics/Embedding.lean#L13) · **Carrier**  `PhilLib.ManyValued.Sequent (F ⊕ N)`

Classical valuations split into independent factual and normative components and singleton states are available. Admitting empty states adds no countersequent.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L572) · Empty states accept every sentence, so adding them preserves consequence.

<a id="implicit-phillibnormembeddingcorrelation"></a>

### Separates · `NormEmbedding.correlation`

[Original proof](../PhilLib/Metaethics/Embedding.lean#L142) · [Diagram](Graph.html#PhilLib.NormEmbedding.correlation) · [Attribution](Derivations.md#origin-phillibnormembeddingfactual_iff)

**Definition**  [`NormEmbedding.update`](../PhilLib/Metaethics/Embedding.lean#L117) · **Carrier**  `PhilLib.NormEmbedding.Point F N → Prop`

Filtering can discard all standards at some factual world. Correlation alone need not have this effect when a matching standard remains at each world.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L578) · One matching standard per world suffices despite correlation between worlds and standards.

<a id="implicit-phillibnormembeddingdetach"></a>

### Implies · `NormEmbedding.detach`

[Original proof](../PhilLib/Metaethics/Embedding.lean#L86) · [Diagram](Graph.html#PhilLib.NormEmbedding.detach) · [Attribution](Derivations.md#origin-phillibnormembeddingstates_iff)

**Definition**  [`NormEmbedding.conditional`](../PhilLib/Metaethics/Embedding.lean#L82) · **Carrier**  `PhilLib.NormEmbedding.Point F N → Prop`

The antecedent keeps its interpretation under embedding. One-way preservation of acceptance at a point already permits detachment.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L587) · Detachment survives a strictly more permissive embedded reading.

<a id="implicit-phillibnormembeddingfactual_iff"></a>

### Equivalent · `NormEmbedding.factual_iff`

[Original proof](../PhilLib/Metaethics/Embedding.lean#L125) · [Diagram](Graph.html#PhilLib.NormEmbedding.factual_iff) · [Attribution](Derivations.md#origin-phillibnormembeddingfactual_iff)

**Definition**  [`NormEmbedding.factual`](../PhilLib/Metaethics/Embedding.lean#L121) · **Carrier**  `PhilLib.NormEmbedding.Point F N → Prop`

The projection forgets standards. One retained witness for each initial factual possibility suffices even without free recombination.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L578) · One matching standard per world suffices despite correlation between worlds and standards.

<a id="implicit-phillibnormembeddingforce_conflict"></a>

### Conflict · `NormEmbedding.force_conflict`

[Original proof](../PhilLib/Metaethics/Embedding.lean#L153) · [Diagram](Graph.html#PhilLib.NormEmbedding.force_conflict) · [Attribution](Derivations.md#origin-phillibnormembeddingshift_iff)

**Model choice**  [`MoralClaims.Pure`](../PhilLib/Metaethics/Realism.lean#L28) · **Carrier**  `PhilLib.MoralClaims.Practice Bool Unit`

The conflict compares pure absence of verdicts with actual totality on an inhabited vocabulary. Merely expressing attitudes can accompany total reporting.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L619) · Remove the last claim and purity, cognitive status and error coexist.
- [Lean test](../PhilLibTest/HiddenPractice.lean#L638) · Believing and expressing an attitude are jointly realizable even with invariant verdicts.

<a id="implicit-phillibnormembeddingforce_failure"></a>

### Separates · `NormEmbedding.force_failure`

[Original proof](../PhilLib/Metaethics/Embedding.lean#L111) · [Diagram](Graph.html#PhilLib.NormEmbedding.force_failure) · [Attribution](Derivations.md#origin-phillibnormembeddingshift_iff)

**Model choice**  [`NormEmbedding.Point`](../PhilLib/Metaethics/Embedding.lean#L13) · **Carrier**  `PhilLib.NormEmbedding.Point Unit Unit`

A false embedded antecedent makes the conditional harmless while the standalone claim can hold. This failure depends on the direction of the shift.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L587) · Detachment survives a strictly more permissive embedded reading.

<a id="implicit-phillibnormembeddingshift_iff"></a>

### Equivalent · `NormEmbedding.shift_iff`

[Original proof](../PhilLib/Metaethics/Embedding.lean#L103) · [Diagram](Graph.html#PhilLib.NormEmbedding.shift_iff) · [Attribution](Derivations.md#origin-phillibnormembeddingshift_iff)

**Definition**  [`Comparison.Implies`](../PhilLib/Logic/Comparison.lean#L17) · **Carrier**  `W → Prop`

Quantification over all conclusions permits testing the embedded reading itself. Preservation in the forward direction suffices even when equivalence fails.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L587) · Detachment survives a strictly more permissive embedded reading.

<a id="implicit-phillibnormembeddingstates_iff"></a>

### Equivalent · `NormEmbedding.states_iff`

[Original proof](../PhilLib/Metaethics/Embedding.lean#L37) · [Diagram](Graph.html#PhilLib.NormEmbedding.states_iff) · [Attribution](Derivations.md#origin-phillibnormembeddingstates_iff)

**Definition**  [`NormEmbedding.AtStates`](../PhilLib/Metaethics/Embedding.lean#L33) · **Carrier**  `PhilLib.ManyValued.Sequent (F ⊕ N)`

Universal acceptance lets singleton states detect every point failure. Excluding empty states changes the range but has no effect on this consequence test.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L572) · Empty states accept every sentence, so adding them preserves consequence.

<a id="implicit-phillibnormembeddingunasserted"></a>

### Separates · `NormEmbedding.unasserted`

[Original proof](../PhilLib/Metaethics/Embedding.lean#L92) · [Diagram](Graph.html#PhilLib.NormEmbedding.unasserted) · [Attribution](Derivations.md#origin-phillibnormembeddingstates_iff)

**Definition**  [`NormEmbedding.Accept`](../PhilLib/Metaethics/Embedding.lean#L25) · **Carrier**  `PhilLib.NormEmbedding.Point F N → Prop`

The conditional is true at a norm-rejecting point. Nonemptiness rules out vacuous endorsement, which in any event would also endorse the antecedent.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L572) · Empty states accept every sentence, so adding them preserves consequence.

<a id="area-metaphysics"></a>

## Metaphysics

<a id="implicit-phillibcausationexamplesbutfor_strict_contingent"></a>

### Strict · `Causation.Examples.butFor_strict_contingent`

[Original proof](../PhilLib/Metaphysics/Causation.lean#L164) · [Diagram](Graph.html#PhilLib.Causation.Examples.butFor_strict_contingent) · [Attribution](Derivations.md#origin-phillibcausationexamplesbutfor_strict_contingent)

**Model choice**  [`Causation.Examples.redundant`](../PhilLib/Metaphysics/Causation.lean#L137) · **Carrier**  `PhilLib.Causation.Situation`

The actual backup masks dependence, yet turning it off reveals the contrast. Requiring the actual background for both tests removes this gap.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L604) · Keeping the backup fixed and removing both inputs give opposite verdicts on the same table.

<a id="implicit-phillibcausationexamplesbutfor_sufficient_independent"></a>

### Independent · `Causation.Examples.butFor_sufficient_independent`

[Original proof](../PhilLib/Metaphysics/Causation.lean#L169) · [Diagram](Graph.html#PhilLib.Causation.Examples.butFor_sufficient_independent) · [Attribution](Derivations.md#origin-phillibcausationexamplesbutfor_strict_contingent)

**Definition**  [`Causation.Sufficient`](../PhilLib/Metaphysics/Causation.lean#L38) · **Carrier**  `PhilLib.Causation.Situation`

Varying the background separates necessity here from sufficiency throughout. Conjunction needs a partner, while disjunction allows backup.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L604) · Keeping the backup fixed and removing both inputs give opposite verdicts on the same table.

<a id="implicit-phillibcausationexamplescontingent_sufficient_independent"></a>

### Independent · `Causation.Examples.contingent_sufficient_independent`

[Original proof](../PhilLib/Metaphysics/Causation.lean#L177) · [Diagram](Graph.html#PhilLib.Causation.Examples.contingent_sufficient_independent) · [Attribution](Derivations.md#origin-phillibcausationexamplesbutfor_strict_contingent)

**Definition**  [`Causation.Sufficient`](../PhilLib/Metaphysics/Causation.lean#L38) · **Carrier**  `PhilLib.Causation.Situation`

Sufficiency can hold for a constant outcome that never changes under intervention. Requiring avoidability blocks this direction of separation.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L614) · The sufficient but contrast-free case forces every entry in the table to be true.

<a id="implicit-phillibcausationbutfor_equivalent_intervention"></a>

### Equivalent · `Causation.butFor_equivalent_intervention`

[Original proof](../PhilLib/Metaphysics/Causation.lean#L48) · [Diagram](Graph.html#PhilLib.Causation.butFor_equivalent_intervention) · [Attribution](Derivations.md#origin-phillibcausationbutfor_equivalent_intervention)

**Definition**  [`Causation.asModel`](../PhilLib/Metaphysics/Causation.lean#L24) · **Carrier**  `PhilLib.Causation.Situation`

The intervention fixes the original background and changes only x. Simultaneous removal of a backup could yield a different verdict.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L604) · Keeping the backup fixed and removing both inputs give opposite verdicts on the same table.

<a id="implicit-phillibcausationbutfor_implies_contingent"></a>

### Implies · `Causation.butFor_implies_contingent`

[Original proof](../PhilLib/Metaphysics/Causation.lean#L56) · [Diagram](Graph.html#PhilLib.Causation.butFor_implies_contingent) · [Attribution](Derivations.md#origin-phillibcausationbutfor_equivalent_intervention)

**Definition**  [`Causation.Actual`](../PhilLib/Metaphysics/Causation.lean#L28) · **Carrier**  `PhilLib.Causation.Situation`

Actuality sets x to true, so the observed background itself witnesses the required contrast. No monotonicity is used.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L604) · Keeping the backup fixed and removing both inputs give opposite verdicts on the same table.

<a id="implicit-phillibcausationprevention"></a>

### Separates · `Causation.prevention`

[Original proof](../PhilLib/Metaphysics/Causation.lean#L100) · [Diagram](Graph.html#PhilLib.Causation.prevention) · [Attribution](Derivations.md#origin-phillibcausationinterventions_differ)

**Definition**  [`Causation.Contingent`](../PhilLib/Metaphysics/Causation.lean#L34) · **Carrier**  `PhilLib.Causation.Situation`

Unequal intervention functions can differ solely through prevention. Monotonicity excludes that orientation and restores a positive contrast.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L623) · Once a nonmonotone table is allowed, intervention can be purely preventive.

<a id="implicit-phillibcausemembershipalone_strict"></a>

### Strict · `CauseMembership.alone_strict`

[Original proof](../PhilLib/Metaphysics/CauseMembership.lean#L58) · [Diagram](Graph.html#PhilLib.CauseMembership.alone_strict) · [Attribution](Derivations.md#origin-phillibcausemembershippart_iff)

**Definition**  [`CauseMembership.Joint`](../PhilLib/Metaphysics/CauseMembership.lean#L29) · **Carrier**  `PhilLib.CauseMembership.Case Bool`

The backup must work here yet fail in some other context. With a singleton background the joint alternative disappears.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L637) · A single background rules out a joint witness with an effective backup.

<a id="implicit-phillibcausemembershipbinary_iff"></a>

### Equivalent · `CauseMembership.binary_iff`

[Original proof](../PhilLib/Metaphysics/CauseMembership.lean#L70) · [Diagram](Graph.html#PhilLib.CauseMembership.binary_iff) · [Attribution](Derivations.md#origin-phillibcausemembershipbinary_iff)

**Definition**  [`CauseMembership.fromSituation`](../PhilLib/Metaphysics/CauseMembership.lean#L66) · **Carrier**  `PhilLib.Causation.Situation`

If an off-switch contrast lies away from actuality, two backgrounds exhaust the possibilities. This exhaustion, rather than Boolean labels, supplies uniform sufficiency.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L644) · Only the actual and contrasting contexts need cover the range of positive responses.

<a id="implicit-phillibcausemembershippart_iff"></a>

### Equivalent · `CauseMembership.part_iff`

[Original proof](../PhilLib/Metaphysics/CauseMembership.lean#L42) · [Diagram](Graph.html#PhilLib.CauseMembership.part_iff) · [Attribution](Derivations.md#origin-phillibcausemembershippart_iff)

**Definition**  [`CauseMembership.Part`](../PhilLib/Metaphysics/CauseMembership.lean#L34) · **Carrier**  `PhilLib.CauseMembership.Case Z`

The contrast alone leaves open whether a backup works at actuality and whether turning x on always suffices. The extra disjunction settles exactly those cases.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L644) · Only the actual and contrasting contexts need cover the range of positive responses.

<a id="implicit-phillibcausemembershipthree_strict"></a>

### Strict · `CauseMembership.three_strict`

[Original proof](../PhilLib/Metaphysics/CauseMembership.lean#L96) · [Diagram](Graph.html#PhilLib.CauseMembership.three_strict) · [Attribution](Derivations.md#origin-phillibcausemembershipbinary_iff)

**Model choice**  [`CauseMembership.three`](../PhilLib/Metaphysics/CauseMembership.lean#L92) · **Carrier**  `PhilLib.CauseMembership.Case (Fin 3)`

A third context can defeat uniform sufficiency while the first masks dependence and the second witnesses it. Exhaustion by two contexts forbids this configuration.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L644) · Only the actual and contrasting contexts need cover the range of positive responses.

<a id="implicit-phillibconstitutionhistorical_iff"></a>

### Equivalent · `Constitution.historical_iff`

[Original proof](../PhilLib/Metaphysics/Constitution.lean#L71) · [Diagram](Graph.html#PhilLib.Constitution.historical_iff) · [Attribution](Derivations.md#origin-phillibconstitutionhistorical_iff)

**Definition**  [`Constitution.tests`](../PhilLib/Metaphysics/Constitution.lean#L64) · **Carrier**  `PhilLib.Constitution.Case W T D K`

The admissible tests recover every actual stage value, including absence. Modal differences outside that history cannot rescue historical discernibility.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L659) · Even under actual constitution, modal agreement may fail to identify, and actual agreement can coexist with failure of both historical discernment and modal agreement.

<a id="implicit-phillibconstitutionidentical_modal"></a>

### Implies · `Constitution.identical_modal`

[Original proof](../PhilLib/Metaphysics/Constitution.lean#L84) · [Diagram](Graph.html#PhilLib.Constitution.identical_modal) · [Attribution](Derivations.md#origin-phillibconstitutionidentity_at_issue)

**Definition**  [`Constitution.Identical`](../PhilLib/Metaphysics/Constitution.lean#L40) · **Carrier**  `PhilLib.Constitution.Case W T D K`

Substitution of identical objects into a single stage function works across worlds. Modal stage agreement alone permits distinct objects with duplicate profiles.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L659) · Even under actual constitution, modal agreement may fail to identify, and actual agreement can coexist with failure of both historical discernment and modal agreement.

<a id="implicit-phillibconstitutionmodal_actual"></a>

### Implies · `Constitution.modal_actual`

[Original proof](../PhilLib/Metaphysics/Constitution.lean#L89) · [Diagram](Graph.html#PhilLib.Constitution.modal_actual) · [Attribution](Derivations.md#origin-phillibconstitutionidentity_at_issue)

**Definition**  [`Constitution.ModalAgreement`](../PhilLib/Metaphysics/Constitution.lean#L47) · **Carrier**  `PhilLib.Constitution.Case W T D K`

Specializing to the distinguished world loses information. Counterfactual survival may vary despite complete actual agreement.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L659) · Even under actual constitution, modal agreement may fail to identify, and actual agreement can coexist with failure of both historical discernment and modal agreement.

<a id="implicit-phillibcounterpartconjunction_iff"></a>

### Equivalent · `Counterpart.conjunction_iff`

[Original proof](../PhilLib/Metaphysics/Counterpart.lean#L110) · [Diagram](Graph.html#PhilLib.Counterpart.conjunction_iff) · [Attribution](Derivations.md#origin-phillibcounterpartconjunction_iff)

**Definition**  [`Counterpart.UniqueAt`](../PhilLib/Metaphysics/Counterpart.lean#L105) · **Carrier**  `PhilLib.Relation D`

Conjoining two existential reports at a world requires the same witness. Singleton predicates expose any two distinct matches there.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L675) · Two foreign matches permit separate singleton reports but neither their conjunction nor their verification by identity. The path through the source is not a direct match.

<a id="implicit-phillibcounterpartidentity_iff"></a>

### Equivalent · `Counterpart.identity_iff`

[Original proof](../PhilLib/Metaphysics/Counterpart.lean#L37) · [Diagram](Graph.html#PhilLib.Counterpart.identity_iff) · [Attribution](Derivations.md#origin-phillibcounterpartidentity_iff)

**Definition**  [`Counterpart.Could`](../PhilLib/Metaphysics/Counterpart.lean#L29) · **Carrier**  `PhilLib.Quantified.Domain W D`

Equality requires the same individual at the witnessing world. Allowing other matches can create possibilities that the individual never realizes.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L675) · Two foreign matches permit separate singleton reports but neither their conjunction nor their verification by identity. The path through the source is not a direct match.

<a id="implicit-phillibcounterpartmultiple"></a>

### Separates · `Counterpart.multiple`

[Original proof](../PhilLib/Metaphysics/Counterpart.lean#L163) · [Diagram](Graph.html#PhilLib.Counterpart.multiple) · [Attribution](Derivations.md#origin-phillibcounterpartconjunction_iff)

**Structure field**  [`Counterpart.Lawful`](../PhilLib/Metaphysics/Counterpart.lean#L19) · **Carrier**  `PhilLib.Relation (Option Bool)`

The home restriction applies to cohabitants of the source. It does not limit the number of matches in a foreign world.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L675) · Two foreign matches permit separate singleton reports but neither their conjunction nor their verification by identity. The path through the source is not a direct match.

<a id="implicit-phillibcounterpartmust_box"></a>

### Equivalent · `Counterpart.must_box`

[Original proof](../PhilLib/Metaphysics/Counterpart.lean#L126) · [Diagram](Graph.html#PhilLib.Counterpart.must_box) · [Attribution](Derivations.md#origin-phillibcounterpartpossibility_strict)

**Structure field**  [`Worlds.Atlas`](../PhilLib/Metaphysics/Worlds.lean#L19) · **Carrier**  `D`

The box ranges over every related object, so coverage supplies a world for each. The property must be independent of that world.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L693) · Without coverage a related outsider is invisible to world-indexed quantification.

<a id="implicit-phillibcounterpartnontransitive"></a>

### Separates · `Counterpart.nontransitive`

[Original proof](../PhilLib/Metaphysics/Counterpart.lean#L171) · [Diagram](Graph.html#PhilLib.Counterpart.nontransitive) · [Attribution](Derivations.md#origin-phillibcounterpartconjunction_iff)

**Model choice**  [`Counterpart.matchTwin`](../PhilLib/Metaphysics/Counterpart.lean#L153) · **Carrier**  `PhilLib.Relation (Option Bool)`

Symmetric cross-world matches can compose through a common counterpart into distinct cohabitants. The home rule then obstructs transitivity.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L675) · Two foreign matches permit separate singleton reports but neither their conjunction nor their verification by identity. The path through the source is not a direct match.

<a id="implicit-phillibdependencerole_loss"></a>

### Separates · `Dependence.role_loss`

[Original proof](../PhilLib/Metaphysics/Dependence.lean#L140) · [Diagram](Graph.html#PhilLib.Dependence.role_loss) · [Attribution](Derivations.md#origin-phillibdependencesingleton_iff)

**Definition**  [`Dependence.Generic`](../PhilLib/Metaphysics/Dependence.lean#L24) · **Carrier**  `PhilLib.Quantified.Domain Bool Bool`

Persistence of an individual does not ensure availability of a specified role. Existence and role satisfaction are independent predicates.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L739) · Hold existence constant. Switching singleton roles lose uniformity, empty roles lose genericity.

<a id="implicit-phillibdependencesingleton_iff"></a>

### Equivalent · `Dependence.singleton_iff`

[Original proof](../PhilLib/Metaphysics/Dependence.lean#L83) · [Diagram](Graph.html#PhilLib.Dependence.singleton_iff) · [Attribution](Derivations.md#origin-phillibdependencesingleton_iff)

**Definition**  [`Dependence.Rigid`](../PhilLib/Metaphysics/Dependence.lean#L20) · **Carrier**  `PhilLib.Quantified.Domain W D`

A fixed singleton role forces the same witness whenever the dependent exists. A world-indexed singleton can instead change its bearer.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L739) · Hold existence constant. Switching singleton roles lose uniformity, empty roles lose genericity.

<a id="implicit-phillibdependenceuniform_implies_generic"></a>

### Implies · `Dependence.uniform_implies_generic`

[Original proof](../PhilLib/Metaphysics/Dependence.lean#L98) · [Diagram](Graph.html#PhilLib.Dependence.uniform_implies_generic) · [Attribution](Derivations.md#origin-phillibdependencesingleton_iff)

**Definition**  [`Dependence.Uniform`](../PhilLib/Metaphysics/Dependence.lean#L28) · **Carrier**  `PhilLib.Quantified.Domain W D`

Reusing one bearer is sufficient even without possible existence of the dependent. Changing roles defeats the reverse despite constant domains.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L739) · Hold existence constant. Switching singleton roles lose uniformity, empty roles lose genericity.

<a id="implicit-phillibessenceanalysis_invariant"></a>

### Implies · `Essence.analysis_invariant`

[Original proof](../PhilLib/Metaphysics/Essence.lean#L75) · [Diagram](Graph.html#PhilLib.Essence.analysis_invariant) · [Attribution](Derivations.md#origin-phillibessenceanalysis_invariant)

**Definition**  [`Essence.Analysis`](../PhilLib/Metaphysics/Essence.lean#L42) · **Carrier**  `PhilLib.Essence.Model W D P`

Identifying essence with conditional necessity enforces invariance under agreement wherever the bearer exists. Invariance alone can leave all essences empty.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L756) · A contingent bearer with an empty essence separates both converses, despite soundness.

<a id="implicit-phillibessencecategorical_implies"></a>

### Implies · `Essence.categorical_implies`

[Original proof](../PhilLib/Metaphysics/Essence.lean#L51) · [Diagram](Graph.html#PhilLib.Essence.categorical_implies) · [Attribution](Derivations.md#origin-phillibessencecategorical_implies)

**Definition**  [`Essence.Conditional`](../PhilLib/Metaphysics/Essence.lean#L30) · **Carrier**  `PhilLib.Essence.Model W D P`

Categorical truth supplies every guarded instance. A single absence can defeat the converse even when the property holds throughout existence.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L756) · A contingent bearer with an empty essence separates both converses, despite soundness.

<a id="implicit-phillibgroundingno_base"></a>

### Separates · `Grounding.no_base`

[Original proof](../PhilLib/Metaphysics/FoundationsAndParts.lean#L28) · [Diagram](Graph.html#PhilLib.Grounding.no_base) · [Attribution](Derivations.md#origin-phillibgroundingdescent)

**Definition**  [`Grounding.Founded`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L12) · **Carrier**  `PhilLib.Relation Nat`

Asymmetry forbids a two-way dependency yet need not supply a fundamental term. Even a strict transitive regress can lack one.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L771) · The strict regress lacks any fundamental fact. If transitivity is dropped even a well-founded successor chain can lack a direct fundamental ground at distance two.

<a id="implicit-phillibgroundingorder_strict"></a>

### Strict · `Grounding.order_strict`

[Original proof](../PhilLib/Metaphysics/FoundationsAndParts.lean#L22) · [Diagram](Graph.html#PhilLib.Grounding.order_strict) · [Attribution](Derivations.md#origin-phillibgroundingdescent)

**Structure field**  [`Grounding.Strict`](../PhilLib/Metaphysics/Grounding.lean#L18) · **Carrier**  `PhilLib.Relation Nat`

Irreflexivity and transitivity control finite returns. The unbounded descending chain can defeat well-foundedness despite these two laws.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L771) · The strict regress lacks any fundamental fact. If transitivity is dropped even a well-founded successor chain can lack a direct fundamental ground at distance two.

<a id="implicit-phillibidentityspheresinvariant_conflict"></a>

### Conflict · `Identity.Spheres.invariant_conflict`

[Original proof](../PhilLib/Metaphysics/Identity.lean#L142) · [Diagram](Graph.html#PhilLib.Identity.Spheres.invariant_conflict) · [Attribution](Derivations.md#origin-phillibidentityspherespii_strict_leibniz)

**Model choice**  [`Identity.Spheres.apart`](../PhilLib/Metaphysics/Identity.lean#L109) · **Carrier**  `PhilLib.Identity.Family Bool`

The exchange automorphism makes every admissible invariant test agree on the two spheres. Adding one asymmetric test removes the obstruction.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L828) · One extra test suffices for the spheres, although the other thisness is still missing.

<a id="implicit-phillibidentityspherespii_strict_leibniz"></a>

### Strict · `Identity.Spheres.pii_strict_leibniz`

[Original proof](../PhilLib/Metaphysics/Identity.lean#L137) · [Diagram](Graph.html#PhilLib.Identity.Spheres.pii_strict_leibniz) · [Attribution](Derivations.md#origin-phillibidentityspherespii_strict_leibniz)

**Definition**  [`Identity.Leibniz`](../PhilLib/Metaphysics/Identity.lean#L28) · **Carrier**  `PhilLib.Identity.Family Bool`

Substitution holds for any family. Invariant tests on the two spheres can lose the converse even though a single asymmetric test can recover it.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L828) · One extra test suffices for the spheres, although the other thisness is still missing.

<a id="implicit-phillibidentityinvariant_pii_equivalent_rigidity"></a>

### Equivalent · `Identity.invariant_pii_equivalent_rigidity`

[Original proof](../PhilLib/Metaphysics/Identity.lean#L88) · [Diagram](Graph.html#PhilLib.Identity.invariant_pii_equivalent_rigidity) · [Attribution](Derivations.md#origin-phillibidentityinvariant_pii_equivalent_rigidity)

**Definition**  [`Identity.Invariant`](../PhilLib/Metaphysics/Identity.lean#L81) · **Carrier**  `PhilLib.Relation D`

Automorphisms preserve every allowed predicate. If all points are fixed then even singleton tests are invariant, supplying the converse.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L828) · One extra test suffices for the spheres, although the other thisness is still missing.

<a id="implicit-phillibidentitypii_equivalent_determination"></a>

### Equivalent · `Identity.pii_equivalent_determination`

[Original proof](../PhilLib/Metaphysics/Identity.lean#L48) · [Diagram](Graph.html#PhilLib.Identity.pii_equivalent_determination) · [Attribution](Derivations.md#origin-phillibidentityleibniz)

**Definition**  [`Identity.profile`](../PhilLib/Metaphysics/Identity.lean#L38) · **Carrier**  `PhilLib.Identity.Family D`

Extensional equality of profiles uses exactly the admitted tests. A separating family can be much smaller than the family of all predicates.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L828) · One extra test suffices for the spheres, although the other thisness is still missing.

<a id="implicit-phillibidentitypii_of_thisnesses"></a>

### Implies · `Identity.pii_of_thisnesses`

[Original proof](../PhilLib/Metaphysics/Identity.lean#L65) · [Diagram](Graph.html#PhilLib.Identity.pii_of_thisnesses) · [Attribution](Derivations.md#origin-phillibidentitypii_of_thisnesses)

**Definition**  [`Identity.Thisnesses`](../PhilLib/Metaphysics/Identity.lean#L58) · **Carrier**  `PhilLib.Identity.Family D`

Being identical to the second object is enough to distinguish a given pair. On a two-object domain one such test suffices without every thisness.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L828) · One extra test suffices for the spheres, although the other thisness is still missing.

<a id="implicit-phillibinventoryall_iff"></a>

### Equivalent · `Inventory.all_iff`

[Original proof](../PhilLib/Metaphysics/Actualism.lean#L59) · [Diagram](Graph.html#PhilLib.Inventory.all_iff) · [Attribution](Derivations.md#origin-phillibinventoryall_iff)

**Structure field**  [`Inventory.Model`](../PhilLib/Metaphysics/Actualism.lean#L20) · **Carrier**  `PhilLib.Inventory.Model W D`

The inclusion field supplies one direction of universal agreement. Testing occurrence itself recovers the other inclusion from agreement.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L523) · Without inclusion, a supported empty count can be constant yet miss a local occupant.

<a id="implicit-phillibinventoryglobal_barcan"></a>

### Equivalent · `Inventory.global_barcan`

[Original proof](../PhilLib/Metaphysics/Actualism.lean#L97) · [Diagram](Graph.html#PhilLib.Inventory.global_barcan) · [Attribution](Derivations.md#origin-phillibinventoryglobal_iff)

**Definition**  [`Inventory.Global`](../PhilLib/Metaphysics/Actualism.lean#L48) · **Carrier**  `PhilLib.Inventory.Model W D`

Universal accessibility tests every pair of inventories. Identity accessibility permits local Barcan validity alongside changing domains.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L279) · Both principles can hold on a reflexive frame whose two nonempty domains are disjoint.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L542) · A local range misses the future witness. A total range admits past exchange despite including future-only occupants at the first date.

<a id="implicit-phillibinventoryglobal_iff"></a>

### Equivalent · `Inventory.global_iff`

[Original proof](../PhilLib/Metaphysics/Actualism.lean#L85) · [Diagram](Graph.html#PhilLib.Inventory.global_iff) · [Attribution](Derivations.md#origin-phillibinventoryglobal_iff)

**Structure field**  [`Inventory.Model`](../PhilLib/Metaphysics/Actualism.lean#L20) · **Carrier**  `PhilLib.Inventory.Model W D`

Support moves counted objects to possible occurrence before globality moves them back. Local inclusion is needed to recover globality from constant counts.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L523) · Without inclusion, a supported empty count can be constant yet miss a local occupant.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L532) · Without support, every possible occupant can be counted yet an extra object varies.

<a id="implicit-phillibinventorywitness_iff"></a>

### Equivalent · `Inventory.witness_iff`

[Original proof](../PhilLib/Metaphysics/Actualism.lean#L68) · [Diagram](Graph.html#PhilLib.Inventory.witness_iff) · [Attribution](Derivations.md#origin-phillibinventoryall_iff)

**Definition**  [`Inventory.PossibilistAt`](../PhilLib/Metaphysics/Actualism.lean#L38) · **Carrier**  `PhilLib.Inventory.Model W D`

Possibilism here needs one counted outsider. Classical negation extracts such an object from failed actualism without requiring unrestricted counting.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L542) · A local range misses the future witness. A total range admits past exchange despite including future-only occupants at the first date.

<a id="implicit-philliblawsinference_needed"></a>

### Separates · `Laws.inference_needed`

[Original proof](../PhilLib/Metaphysics/Laws.lean#L94) · [Diagram](Graph.html#PhilLib.Laws.inference_needed) · [Attribution](Derivations.md#origin-philliblawsinference_needed)

**Definition**  [`Laws.Governs`](../PhilLib/Metaphysics/Laws.lean#L49) · **Carrier**  `PhilLib.Laws.Study Bool Unit Unit`

Necessitation is a separate field with no built-in constraint from the observations. A governing pair may consequently fail the actual regularity test.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L865) · A perfectly correct empty theory leaves the independent necessitation field unconstrained.

<a id="implicit-philliblawslaw_regular"></a>

### Implies · `Laws.law_regular`

[Original proof](../PhilLib/Metaphysics/Laws.lean#L65) · [Diagram](Graph.html#PhilLib.Laws.law_regular) · [Attribution](Derivations.md#origin-philliblawslaw_some)

**Structure field**  [`Laws.Study`](../PhilLib/Metaphysics/Laws.lean#L27) · **Carrier**  `P × P`

A best system must exist and its axioms must hold in actuality. Otherwise universal best-system consequence need not guarantee a regularity.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L847) · Rank a sequence of correct empty theories without a winner. A false generalization then satisfies the universal best-system clause but has no best-system witness.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L860) · A consequence need only have one correct supporting theory, independently of any ranking.

<a id="implicit-philliblawslaw_some"></a>

### Implies · `Laws.law_some`

[Original proof](../PhilLib/Metaphysics/Laws.lean#L55) · [Diagram](Graph.html#PhilLib.Laws.law_some) · [Attribution](Derivations.md#origin-philliblawslaw_some)

**Structure field**  [`Laws.Study`](../PhilLib/Metaphysics/Laws.lean#L27) · **Carrier**  `P × P`

An attained best index converts universal agreement to an existential report. A ranking with no winner would make the universal report vacuous.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L847) · Rank a sequence of correct empty theories without a winner. A false generalization then satisfies the universal best-system clause but has no best-system witness.

<a id="implicit-philliblawsregular_strict"></a>

### Strict · `Laws.regular_strict`

[Original proof](../PhilLib/Metaphysics/Laws.lean#L146) · [Diagram](Graph.html#PhilLib.Laws.regular_strict) · [Attribution](Derivations.md#origin-philliblawsstudy_theorem)

**Model choice**  [`Laws.study`](../PhilLib/Metaphysics/Laws.lean#L104) · **Carrier**  `Bool × Bool`

Regularity checks only actuality. An exclusively preferred sparse theory can leave an actual regularity unsupported in other models.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L876) · Distinct tied axiom sets can agree semantically. Adding only an identity regularity leaves all consequences unchanged, while a true contingent regularity still need not follow.

<a id="implicit-philliblawssome_regular"></a>

### Implies · `Laws.some_regular`

[Original proof](../PhilLib/Metaphysics/Laws.lean#L60) · [Diagram](Graph.html#PhilLib.Laws.some_regular) · [Attribution](Derivations.md#origin-philliblawslaw_some)

**Structure field**  [`Laws.Study`](../PhilLib/Metaphysics/Laws.lean#L27) · **Carrier**  `P × P`

Only correctness at the witnessing index is needed to apply its consequence to actuality. The quality ranking plays no role in that step.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L860) · A consequence need only have one correct supporting theory, independently of any ranking.

<a id="implicit-philliblawstie_strict"></a>

### Strict · `Laws.tie_strict`

[Original proof](../PhilLib/Metaphysics/Laws.lean#L138) · [Diagram](Graph.html#PhilLib.Laws.tie_strict) · [Attribution](Derivations.md#origin-philliblawsstudy_theorem)

**Model choice**  [`Laws.study`](../PhilLib/Metaphysics/Laws.lean#L104) · **Carrier**  `Bool × Bool`

The tied systems disagree on the indicated consequence despite sharing an actual model. A tie with equivalent theories would remove this gap.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L876) · Distinct tied axiom sets can agree semantically. Adding only an identity regularity leaves all consequences unchanged, while a true contingent regularity still need not follow.

<a id="implicit-philliblawsties_iff"></a>

### Equivalent · `Laws.ties_iff`

[Original proof](../PhilLib/Metaphysics/Laws.lean#L77) · [Diagram](Graph.html#PhilLib.Laws.ties_iff) · [Attribution](Derivations.md#origin-philliblawslaw_some)

**Definition**  [`Laws.TheoremOf`](../PhilLib/Metaphysics/Laws.lean#L39) · **Carrier**  `PhilLib.Laws.Study P D I`

All-versus-some agreement tests the axioms themselves, recovering equality of model classes. Distinct axiom lists with identical models can tie harmlessly.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L876) · Distinct tied axiom sets can agree semantically. Adding only an identity regularity leaves all consequences unchanged, while a true contingent regularity still need not follow.

<a id="implicit-phillibmereologybinarypartssupplemented_conflict"></a>

### Conflict · `Mereology.BinaryParts.supplemented_conflict`

[Original proof](../PhilLib/Metaphysics/BinaryParts.lean#L81) · [Diagram](Graph.html#PhilLib.Mereology.BinaryParts.supplemented_conflict) · [Attribution](Derivations.md#origin-phillibmereologybinarypartssupplemented_conflict)

**Definition**  [`Mereology.BinaryParts.Supplemented`](../PhilLib/Metaphysics/BinaryParts.lean#L77) · **Carrier**  `PhilLib.Mereology.BinaryParts.Supplemented`

The contradiction uses one object and a proper part of its atomic part. Supplementation constrains the separate examples but does no work in the incompatibility.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L798) · Remove supplementation and all order laws from the inconsistency, keeping one object.

<a id="implicit-phillibmereologyatom_iff_fundamental"></a>

### Equivalent · `Mereology.atom_iff_fundamental`

[Original proof](../PhilLib/Metaphysics/Atomism.lean#L40) · [Diagram](Graph.html#PhilLib.Mereology.atom_iff_fundamental) · [Attribution](Derivations.md#origin-phillibmereologyproper_strict)

**Definition**  [`Mereology.Proper`](../PhilLib/Metaphysics/Atomism.lean#L21) · **Carrier**  `A`

Proper means a distinct part. The absence of any such ground characterizes atoms even if an object is not its own part.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L806) · Without reflexivity, a partless item satisfies both the atom and gunk tests.

<a id="implicit-phillibmereologyfusion_strict"></a>

### Strict · `Mereology.fusion_strict`

[Original proof](../PhilLib/Metaphysics/FoundationsAndParts.lean#L48) · [Diagram](Graph.html#PhilLib.Mereology.fusion_strict) · [Attribution](Derivations.md#origin-phillibmereologyrecover_iff)

**Definition**  [`Mereology.Fusion`](../PhilLib/Metaphysics/Mereology.lean#L67) · **Carrier**  `Bool → Prop`

Equality parthood makes overlap distinguish each object. With less discriminating overlap, existence can coexist with two candidates for a fusion.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L813) · Keep a partial order but lose supplementation. A shared bottom makes both fusions possible.

<a id="implicit-phillibmereologygunk_iff_no_atom"></a>

### Equivalent · `Mereology.gunk_iff_no_atom`

[Original proof](../PhilLib/Metaphysics/Atomism.lean#L56) · [Diagram](Graph.html#PhilLib.Mereology.gunk_iff_no_atom) · [Attribution](Derivations.md#origin-phillibmereologygunk_iff_no_atom)

**Definition**  [`Mereology.Gunk`](../PhilLib/Metaphysics/Atomism.lean#L27) · **Carrier**  `A`

Classically each nonatom has a distinct part. Without reflexivity the gunk condition can hold vacuously even of an atom with no parts.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L806) · Without reflexivity, a partless item satisfies both the atom and gunk tests.

<a id="implicit-phillibnominalismagreement_iff"></a>

### Equivalent · `Nominalism.agreement_iff`

[Original proof](../PhilLib/Metaphysics/Nominalism.lean#L97) · [Diagram](Graph.html#PhilLib.Nominalism.agreement_iff) · [Attribution](Derivations.md#origin-phillibnominalismmaximal_iff)

**Definition**  [`Nominalism.Cluster`](../PhilLib/Metaphysics/Nominalism.lean#L43) · **Carrier**  `PhilLib.Nominalism.Profile D P`

Each predicate must give a closed clique. Conversely a common predicate on a cluster must itself form a clique before maximality makes its extension exact.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L899) · A proper subextension can be pairwise alike while failing just the closure requirement.

<a id="implicit-phillibnominalismcommon_strict"></a>

### Strict · `Nominalism.common_strict`

[Original proof](../PhilLib/Metaphysics/Nominalism.lean#L140) · [Diagram](Graph.html#PhilLib.Nominalism.common_strict) · [Attribution](Derivations.md#origin-phillibnominalismtriangle_sharing)

**Model choice**  [`Nominalism.triangle`](../PhilLib/Metaphysics/Nominalism.lean#L123) · **Carrier**  `Fin 3 → Prop`

The pairwise witnesses can vary with the pair. Supplying a single universal predicate closes the gap without changing universal resemblance.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L906) · Add one all-applying predicate to the triangle, retaining its entire resemblance relation.

<a id="implicit-phillibnominalismcompanions"></a>

### Separates · `Nominalism.companions`

[Original proof](../PhilLib/Metaphysics/Nominalism.lean#L151) · [Diagram](Graph.html#PhilLib.Nominalism.companions) · [Attribution](Derivations.md#origin-phillibnominalismno_nesting)

**Model choice**  [`Nominalism.nested`](../PhilLib/Metaphysics/Nominalism.lean#L147) · **Carrier**  `PhilLib.Nominalism.Profile Bool Bool`

A universal predicate can cover every cluster while a narrower predicate still omits a resembling companion. Link and perfect coverage permit such nesting.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L899) · A proper subextension can be pairwise alike while failing just the closure requirement.

<a id="implicit-phillibnominalismpredicate_iff"></a>

### Equivalent · `Nominalism.predicate_iff`

[Original proof](../PhilLib/Metaphysics/Nominalism.lean#L72) · [Diagram](Graph.html#PhilLib.Nominalism.predicate_iff) · [Attribution](Derivations.md#origin-phillibnominalismmaximal_iff)

**Definition**  [`Nominalism.Predicable`](../PhilLib/Metaphysics/Nominalism.lean#L28) · **Carrier**  `PhilLib.Nominalism.Profile D P`

Quantifying over exact predicate extensions makes pairwise resemblance and closure separately testable. Neither coverage of all clusters nor an extra maximality postulate is needed.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L899) · A proper subextension can be pairwise alike while failing just the closure requirement.

<a id="implicit-phillibpersonalidentitydelayedsplitunique_strict"></a>

### Strict · `PersonalIdentity.DelayedSplit.unique_strict`

[Original proof](../PhilLib/Metaphysics/PersonalIdentity.lean#L277) · [Diagram](Graph.html#PhilLib.PersonalIdentity.DelayedSplit.unique_strict) · [Attribution](Derivations.md#origin-phillibpersonalidentitydelayedsplitlocal_failure)

**Definition**  [`PersonalIdentity.DelayedSplit.unique`](../PhilLib/Metaphysics/PersonalIdentity.lean#L254) · **Carrier**  `PhilLib.PersonalIdentity.DelayedSplit.Stage × PhilLib.PersonalIdentity.DelayedSplit.Stage`

Uniqueness compares all reachable rivals at the target date. Two individually unique stretches can concatenate into a path whose final target has a rival.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L987) · Closing the locally unique links adds a missing pair. Fit survives but the original relation lacks the saturation required by exact representation.

<a id="implicit-phillibpersonalidentityfissionscopecrossedconflict"></a>

### Conflict · `PersonalIdentity.FissionScope.Crossed.conflict`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L265) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.Crossed.conflict) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopecrossedforward)

**Model choice**  [`PersonalIdentity.FissionScope.Crossed.links`](../PhilLib/Metaphysics/FissionScope.lean#L243) · **Carrier**  `Fin 5 → Fin 5 → Prop`

The undirected chain forces equal labels at 0 and 4 even though neither directed fission nor merger is present. Their shared date turns this into a clash.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L998) · Keep every crossed edge, assigning the two original endpoints different dates.

<a id="implicit-phillibpersonalidentityfissionscopecrossedjoint_iff"></a>

### Equivalent · `PersonalIdentity.FissionScope.Crossed.joint_iff`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L301) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.Crossed.joint_iff) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopecrossedjoint_iff)

**Definition**  [`PersonalIdentity.FissionScope.Crossed.demand`](../PhilLib/Metaphysics/FissionScope.lean#L298) · **Carrier**  `Fin 5 → Bool`

The four neighbor equations cover precisely the displayed links because equality can be reversed. Omitting a middle equation permits a label change on that link.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L1011) · Cut the second equation only. This preserves all other demands while breaking a reversed link.

<a id="implicit-phillibpersonalidentityfissionscopecrossedminimal"></a>

### MinimalConflict · `PersonalIdentity.FissionScope.Crossed.minimal`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L318) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.Crossed.minimal) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopecrossedjoint_iff)

**Model choice**  [`PersonalIdentity.FissionScope.Crossed.time`](../PhilLib/Metaphysics/FissionScope.lean#L239) · **Carrier**  `Fin 5 → Bool`

All four equations identify simultaneous endpoints. Each single cut separates them with two labels while all other dates are distinct. Minimality is relative to this demand family.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L1011) · Cut the second equation only. This preserves all other demands while breaking a reversed link.

<a id="implicit-phillibpersonalidentityfissionscopesmallcrossedconflict"></a>

### Conflict · `PersonalIdentity.FissionScope.SmallCrossed.conflict`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L497) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.SmallCrossed.conflict) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopefour_needed)

**Model choice**  [`PersonalIdentity.FissionScope.SmallCrossed.links`](../PhilLib/Metaphysics/FissionScope.lean#L475) · **Carrier**  `Fin 4 → Fin 4 → Prop`

The skipped edge from 0 to 3 joins the two paths whose middle stages share a date. Removing that edge permits single-stage labels.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L1020) · Deleting the sole nonadjacent link keeps both remaining paths and repairs the collision.

<a id="implicit-phillibpersonalidentityfissionscopeadjacent_forward"></a>

### Implies · `PersonalIdentity.FissionScope.adjacent_forward`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L124) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.adjacent_forward) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopeadjacent_forward)

**Definition**  [`PersonalIdentity.FissionScope.Adjacent`](../PhilLib/Metaphysics/FissionScope.lean#L120) · **Carrier**  `PhilLib.Relation S`

Immediate succession entails strict increase of natural dates. A skipped edge preserves increase while violating adjacency.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L1020) · Deleting the sole nonadjacent link keeps both remaining paths and repairs the collision.

<a id="implicit-phillibpersonalidentityfissionscopeexact_iff"></a>

### Equivalent · `PersonalIdentity.FissionScope.exact_iff`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L78) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.exact_iff) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopefits_iff)

**Definition**  [`PersonalIdentity.FissionScope.Saturated`](../PhilLib/Metaphysics/FissionScope.lean#L31) · **Carrier**  `PhilLib.Relation S`

Component labels encode exact representation only when every forward pair linked by a walk already has the required link. Mere fit can miss such a pair.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L987) · Closing the locally unique links adds a missing pair. Fit survives but the original relation lacks the saturation required by exact representation.

<a id="implicit-phillibpersonalidentityfissionscopefits_continuous"></a>

### Equivalent · `PersonalIdentity.FissionScope.fits_continuous`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L89) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.fits_continuous) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopefits_iff)

**Definition**  [`PersonalIdentity.FissionScope.Fits`](../PhilLib/Metaphysics/FissionScope.lean#L36) · **Carrier**  `PhilLib.Relation S`

Adding finite paths preserves the same feasible labelings by transitivity of equality. Exact recovery of the original edges is a separate demand.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L987) · Closing the locally unique links adds a missing pair. Fit survives but the original relation lacks the saturation required by exact representation.

<a id="implicit-phillibpersonalidentityfissionscopefits_iff"></a>

### Equivalent · `PersonalIdentity.FissionScope.fits_iff`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L69) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.fits_iff) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopefits_iff)

**Definition**  [`PersonalIdentity.FissionScope.component`](../PhilLib/Metaphysics/FissionScope.lean#L53) · **Carrier**  `PhilLib.Relation S`

Walk components supply sufficiently many predicate labels. Restricting the label type can prevent representation even for a coherent graph.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L977) · Component labels fit a graph with no edges, while a single available label is insufficient.

<a id="implicit-phillibpersonalidentityfissionscopefits_local"></a>

### Implies · `PersonalIdentity.FissionScope.fits_local`

[Original proof](../PhilLib/Metaphysics/FissionScope.lean#L113) · [Diagram](Graph.html#PhilLib.PersonalIdentity.FissionScope.fits_local) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopefits_local)

**Definition**  [`PersonalIdentity.FissionScope.Local`](../PhilLib/Metaphysics/FissionScope.lean#L110) · **Carrier**  `PhilLib.Relation S`

Both a split and a merger identify simultaneous rivals under any preserving label. Their absence misses longer zigzags that can force the same collision.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L1020) · Deleting the sole nonadjacent link keeps both remaining paths and repairs the collision.

<a id="implicit-phillibpersonalidentitysplitfission_trilemma"></a>

### Trilemma · `PersonalIdentity.Split.fission_trilemma`

[Original proof](../PhilLib/Metaphysics/PersonalIdentity.lean#L173) · [Diagram](Graph.html#PhilLib.PersonalIdentity.Split.fission_trilemma) · [Attribution](Derivations.md#origin-phillibpersonalidentitysplitbranches)

**Definition**  [`PersonalIdentity.Split.SingleStage`](../PhilLib/Metaphysics/PersonalIdentity.lean#L157) · **Carrier**  `PhilLib.PersonalIdentity.Split.Case`

The incompatibility turns on distinct successors occupying one date, together with preservation along both paths. Forward branching to different dates allows one label.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L965) · The original fork still branches after assigning different dates to the successors.

<a id="implicit-phillibpersonalidentitycontinuous_forward"></a>

### Implies · `PersonalIdentity.continuous_forward`

[Original proof](../PhilLib/Metaphysics/PersonalIdentity.lean#L61) · [Diagram](Graph.html#PhilLib.PersonalIdentity.continuous_forward) · [Attribution](Derivations.md#origin-phillibpersonalidentitydelayedsplitforward)

**Definition**  [`PersonalIdentity.Forward`](../PhilLib/Metaphysics/PersonalIdentity.lean#L24) · **Carrier**  `PhilLib.Relation S`

Strict increase composes along every nonempty finite path. Adding reflexive zero-step paths would violate forwardness at every stage.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L955) · Direct memory can omit a long forward path, while a zero-step convention would break time.

<a id="implicit-phillibpersonalidentitydirect_iff_transitive"></a>

### Equivalent · `PersonalIdentity.direct_iff_transitive`

[Original proof](../PhilLib/Metaphysics/PersonalIdentity.lean#L44) · [Diagram](Graph.html#PhilLib.PersonalIdentity.direct_iff_transitive) · [Attribution](Derivations.md#origin-phillibpersonalidentitycontinuous_transitive)

**Definition**  [`PersonalIdentity.Continuous`](../PhilLib/Metaphysics/PersonalIdentity.lean#L19) · **Carrier**  `PhilLib.Relation S`

A two-edge path tests transitivity directly. If every such shortcut is present, induction collapses any nonempty finite path to a single link.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L955) · Direct memory can omit a long forward path, while a zero-step convention would break time.

<a id="implicit-phillibpersonalidentitydirect_implies_continuous"></a>

### Implies · `PersonalIdentity.direct_implies_continuous`

[Original proof](../PhilLib/Metaphysics/PersonalIdentity.lean#L38) · [Diagram](Graph.html#PhilLib.PersonalIdentity.direct_implies_continuous) · [Attribution](Derivations.md#origin-phillibpersonalidentitycontinuous_transitive)

**Definition**  [`PersonalIdentity.Continuous`](../PhilLib/Metaphysics/PersonalIdentity.lean#L19) · **Carrier**  `S × S`

One link is already a nonempty path. A chain of successor links can reach beyond the direct relation even with strictly increasing dates.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L955) · Direct memory can omit a long forward path, while a zero-step convention would break time.

<a id="implicit-phillibpersonalidentitymemory_strict"></a>

### Strict · `PersonalIdentity.memory_strict`

[Original proof](../PhilLib/Metaphysics/PersonalIdentity.lean#L70) · [Diagram](Graph.html#PhilLib.PersonalIdentity.memory_strict) · [Attribution](Derivations.md#origin-phillibpersonalidentitymemory_strict)

**Definition**  [`PersonalIdentity.Pairs`](../PhilLib/Metaphysics/PersonalIdentity.lean#L28) · **Carrier**  `Nat × Nat`

Testing arbitrary ordered pairs exposes a skipped successor distance. There is no bound on the number of direct links allowed in a continuous path.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L955) · Direct memory can omit a long forward path, while a zero-step convention would break time.

<a id="implicit-phillibpersonalidentitypreserves_iff"></a>

### Equivalent · `PersonalIdentity.preserves_iff`

[Original proof](../PhilLib/Metaphysics/PersonalIdentity.lean#L86) · [Diagram](Graph.html#PhilLib.PersonalIdentity.preserves_iff) · [Attribution](Derivations.md#origin-phillibpersonalidentitymemory_strict)

**Definition**  [`PersonalIdentity.Preserves`](../PhilLib/Metaphysics/PersonalIdentity.lean#L81) · **Carrier**  `S → L`

Equality propagates over each concatenation. This equivalence of preservation requirements does not force the underlying relations to agree.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L987) · Closing the locally unique links adds a missing pair. Fit survives but the original relation lacks the saturation required by exact representation.

<a id="implicit-phillibqualitiespii_implies"></a>

### Implies · `Qualities.pii_implies`

[Original proof](../PhilLib/Metaphysics/Qualities.lean#L110) · [Diagram](Graph.html#PhilLib.Qualities.pii_implies) · [Attribution](Derivations.md#origin-phillibqualitiesparticular_implies)

**Definition**  [`Qualities.qualitative`](../PhilLib/Metaphysics/Qualities.lean#L56) · **Carrier**  `PhilLib.Qualities.Model D Q`

Equal quality bundles give equal resemblance-class profiles. The converse can collapse distinct tokens of one kind, defeating discernment by kinds.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L919) · Distinct exactly resembling tokens yield neither token sharing nor qualitative discernment.

**Dependency path**  `Qualities.pii_implies` → `Qualities.QualitativePII` → `Qualities.qualitative`

<a id="implicit-phillibqualitiesshared_implies"></a>

### Implies · `Qualities.shared_implies`

[Original proof](../PhilLib/Metaphysics/Qualities.lean#L87) · [Diagram](Graph.html#PhilLib.Qualities.shared_implies) · [Attribution](Derivations.md#origin-phillibqualitiesshared_implies)

**Structure field**  [`Qualities.Model`](../PhilLib/Metaphysics/Qualities.lean#L20) · **Carrier**  `PhilLib.Qualities.Model D Q`

A shared token resembles itself by reflexivity. Distinct tokens can also resemble each other, so common kind need not mean shared quality.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L919) · Distinct exactly resembling tokens yield neither token sharing nor qualitative discernment.

<a id="implicit-phillibsubstanceall_iff"></a>

### Equivalent · `Substance.all_iff`

[Original proof](../PhilLib/Metaphysics/Substance.lean#L55) · [Diagram](Graph.html#PhilLib.Substance.all_iff) · [Attribution](Derivations.md#origin-phillibsubstanceall_iff)

**Structure field**  [`Substance.History`](../PhilLib/Metaphysics/Substance.lean#L21) · **Carrier**  `PhilLib.Substance.History S B T K Q`

Soundness transports a source kind to the target when a sortal identity holds. Stability must still be supplemented by completeness for the reverse.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L930) · Keep stable kinds and sound sortal identity but omit all positive sortal identifications.

<a id="implicit-phillibsubstancebundle_iff"></a>

### Equivalent · `Substance.bundle_iff`

[Original proof](../PhilLib/Metaphysics/Substance.lean#L152) · [Diagram](Graph.html#PhilLib.Substance.bundle_iff) · [Attribution](Derivations.md#origin-phillibsubstanceprofile_iff)

**Structure field**  [`Substance.History`](../PhilLib/Metaphysics/Substance.lean#L21) · **Carrier**  `PhilLib.Substance.History S B T K Q`

Equal profiles must recover both bearer and date, since only that pair uniquely identifies a stage. Recovering the bearer alone leaves repeated profiles possible.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L940) · One fixed profile per bearer can identify the bearer without identifying the stage.

<a id="implicit-phillibsubstanceprofile_iff"></a>

### Equivalent · `Substance.profile_iff`

[Original proof](../PhilLib/Metaphysics/Substance.lean#L141) · [Diagram](Graph.html#PhilLib.Substance.profile_iff) · [Attribution](Derivations.md#origin-phillibsubstanceprofile_iff)

**Definition**  [`Substance.ProfileCriterion`](../PhilLib/Metaphysics/Substance.lean#L137) · **Carrier**  `PhilLib.Substance.History S B T K Q`

The criterion combines constancy along each career with separation between bearers. Even both together need not separate stages of one bearer.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L940) · One fixed profile per bearer can identify the bearer without identifying the stage.

<a id="implicit-phillibtemporalontologyfresh_conflict"></a>

### Conflict · `TemporalOntology.fresh_conflict`

[Original proof](../PhilLib/Metaphysics/StageGrowth.lean#L104) · [Diagram](Graph.html#PhilLib.TemporalOntology.fresh_conflict) · [Attribution](Derivations.md#origin-phillibtemporalontologyproper_of_fresh)

**Definition**  [`TemporalOntology.Fresh`](../PhilLib/Metaphysics/StageGrowth.lean#L17) · **Carrier**  `PhilLib.Inventory.Model Bool Bool`

A later novelty is supported by occurrence somewhere, so eternalism counts it earlier. With no earlier edge there is no exclusion to violate.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L563) · Eliminate interstage edges, keeping an inhabited eternal stock. Freshness is now vacuous only in its exclusion of earlier occupants.

<a id="implicit-phillibtemporalontologyfresh_strict"></a>

### Strict · `TemporalOntology.fresh_strict`

[Original proof](../PhilLib/Metaphysics/StageGrowth.lean#L87) · [Diagram](Graph.html#PhilLib.TemporalOntology.fresh_strict) · [Attribution](Derivations.md#origin-phillibtemporalontologyproper_of_fresh)

**Definition**  [`TemporalOntology.Growing`](../PhilLib/Metaphysics/TemporalOntology.lean#L25) · **Carrier**  `PhilLib.Inventory.Model Bool Bool`

Accumulation permits a constant stock. Adding freshness requires a new object even when there are no losses.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L571) · A fixed singleton stock persists without novelty. A changing local inventory has novelty on both dates yet loses its initial occupant.

<a id="implicit-phillibtemporalontologygrowing_past"></a>

### Implies · `TemporalOntology.growing_past`

[Original proof](../PhilLib/Metaphysics/TemporalOntology.lean#L52) · [Diagram](Graph.html#PhilLib.TemporalOntology.growing_past) · [Attribution](Derivations.md#origin-phillibtemporalontologyscope_iff)

**Definition**  [`TemporalOntology.Growing`](../PhilLib/Metaphysics/TemporalOntology.lean#L25) · **Carrier**  `PhilLib.Inventory.Model T D`

Counting every past occupant suffices for past exchange. An inventory may additionally count future occupants and still pass the exchange test.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L542) · A local range misses the future witness. A total range admits past exchange despite including future-only occupants at the first date.

<a id="implicit-phillibtemporalontologylimit_separates"></a>

### Separates · `TemporalOntology.limit_separates`

[Original proof](../PhilLib/Metaphysics/StageGrowth.lean#L65) · [Diagram](Graph.html#PhilLib.TemporalOntology.limit_separates) · [Attribution](Derivations.md#origin-phillibtemporalontologyproper_of_fresh)

**Model choice**  [`TemporalOntology.atLimit`](../PhilLib/Metaphysics/StageGrowth.lean#L58) · **Carrier**  `PhilLib.Inventory.Model (Option Nat) Nat`

Every finite stage misses some later object, yet their union exhausts the limit. A single missed witness uniform over predecessors is stronger.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L589) · Each finite stage introduces its own number, while every limit occupant occurred earlier.

<a id="implicit-phillibtemporalontologyproper_of_fresh"></a>

### Implies · `TemporalOntology.proper_of_fresh`

[Original proof](../PhilLib/Metaphysics/StageGrowth.lean#L26) · [Diagram](Graph.html#PhilLib.TemporalOntology.proper_of_fresh) · [Attribution](Derivations.md#origin-phillibtemporalontologyproper_of_fresh)

**Definition**  [`TemporalOntology.ProperGrowth`](../PhilLib/Metaphysics/StageGrowth.lean#L21) · **Carrier**  `PhilLib.Inventory.Model T D`

Freshness gives a single witness against every earlier stage and guarantees initial habitation. Persistence alone allows a stagnant stock.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L571) · A fixed singleton stock persists without novelty. A changing local inventory has novelty on both dates yet loses its initial occupant.

<a id="implicit-phillibtemporalontologyscope_iff"></a>

### Equivalent · `TemporalOntology.scope_iff`

[Original proof](../PhilLib/Metaphysics/TemporalOntology.lean#L46) · [Diagram](Graph.html#PhilLib.TemporalOntology.scope_iff) · [Attribution](Derivations.md#origin-phillibtemporalontologyscope_iff)

**Definition**  [`TemporalOntology.Witness`](../PhilLib/Metaphysics/TemporalOntology.lean#L41) · **Carrier**  `PhilLib.Inventory.Model T D`

Moving the existential outside needs the same individual to count now. A predicate naming that individual exposes any missing target occupant.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L542) · A local range misses the future witness. A total range admits past exchange despite including future-only occupants at the first date.

<a id="implicit-phillibworldsaccess_independent"></a>

### Independent · `Worlds.access_independent`

[Original proof](../PhilLib/Metaphysics/Worlds.lean#L142) · [Diagram](Graph.html#PhilLib.Worlds.access_independent) · [Attribution](Derivations.md#origin-phillibworldssingles_iff)

**Definition**  [`Worlds.Concrete`](../PhilLib/Metaphysics/Worlds.lean#L43) · **Carrier**  `PhilLib.Worlds.Atlas Bool Bool × PhilLib.Relation Bool`

Accessibility is a separate component of the tested pairs. Identifying it with the tie on singleton worlds forces every concrete example to satisfy S5.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L716) · Force accessibility to be the very tie on singleton worlds. Concreteness now entails S5.

<a id="implicit-phillibworldsconcrete_iff"></a>

### Equivalent · `Worlds.concrete_iff`

[Original proof](../PhilLib/Metaphysics/Worlds.lean#L70) · [Diagram](Graph.html#PhilLib.Worlds.concrete_iff) · [Attribution](Derivations.md#origin-phillibworldsworldbound)

**Definition**  [`Worlds.Mates`](../PhilLib/Metaphysics/Worlds.lean#L35) · **Carrier**  `PhilLib.Worlds.Atlas W D`

Coverage places the source of a tie in a world, where maximality supplies the target. An uncovered self-related individual defeats this inference despite connectedness and maximality. The reverse direction uses boundedness.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L704) · An uncovered self-related object can lack worldmates even with connected, maximal, extensional inhabited worlds.
- [Lean test](../PhilLibTest/HiddenFrames.lean#L722) · After dropping extensionality, two names can label identical inhabited maximal worlds.

<a id="implicit-phillibworldsworldbound"></a>

### Implies · `Worlds.worldbound`

[Original proof](../PhilLib/Metaphysics/Worlds.lean#L51) · [Diagram](Graph.html#PhilLib.Worlds.worldbound) · [Attribution](Derivations.md#origin-phillibworldsworldbound)

**Structure field**  [`Worlds.Atlas`](../PhilLib/Metaphysics/Worlds.lean#L19) · **Carrier**  `PhilLib.Worlds.Atlas W D`

Connection and maximality equate member profiles of overlapping worlds. Extensionality is what turns that profile agreement into world identity.

- [Lean test](../PhilLibTest/HiddenFrames.lean#L722) · After dropping extensionality, two names can label identical inhabited maximal worlds.

<a id="area-mind"></a>

## Mind

<a id="implicit-phillibchineseroomrules_strict"></a>

### Strict · `ChineseRoom.rules_strict`

[Original proof](../PhilLib/Mind/ChineseRoom.lean#L111) · [Diagram](Graph.html#PhilLib.ChineseRoom.rules_strict) · [Attribution](Derivations.md#origin-phillibchineseroomrules_strict)

**Definition**  [`ChineseRoom.Passes`](../PhilLib/Mind/ChineseRoom.lean#L92) · **Carrier**  `PhilLib.ChineseRoom.Program`

The test includes both story paths. A device that always gives the burned-story answer can pass that path alone. Agreement even on both paths leaves rules off those paths undetermined.

- [Lean test](../PhilLibTest/CaseAssumptions.lean#L82) · Ignoring one of the stories admits a program giving the same answer to both.

<a id="implicit-phillibchineseroomsystems_trilemma"></a>

### Trilemma · `ChineseRoom.systems_trilemma`

[Original proof](../PhilLib/Mind/ChineseRoom.lean#L171) · [Diagram](Graph.html#PhilLib.ChineseRoom.systems_trilemma) · [Attribution](Derivations.md#origin-phillibchineseroomsystems_trilemma)

**Definition**  [`ChineseRoom.Transfer`](../PhilLib/Mind/ChineseRoom.lean#L143) · **Carrier**  `PhilLib.ChineseRoom.Attribution`

Operator and system are separate bearers even inside a single head. One transfer from system understanding to the operator on the memorized run suffices for the local denial. Matching behavior cannot supply this premise.

- [Lean test](../PhilLibTest/CaseAssumptions.lean#L94) · A single internalized execution suffices once operator ignorance and transfer apply there.

<a id="implicit-phillibexclusionabsolute_iff"></a>

### Equivalent · `Exclusion.absolute_iff`

[Original proof](../PhilLib/Mind/CoCauses.lean#L20) · [Diagram](Graph.html#PhilLib.Exclusion.absolute_iff) · [Attribution](Derivations.md#origin-phillibexclusionabsolute_iff)

**Definition**  [`Exclusion.Defeasible`](../PhilLib/Mind/CoCauses.lean#L16) · **Carrier**  `PhilLib.Exclusion.Episode K`

Only distinct sufficient causes trigger the rule. Even unrestricted permission on the diagonal leaves absolute exclusion intact.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L553) · Allowing a cause to coexist with itself does not relax exclusion.

<a id="implicit-phillibexclusiondistinction_iff"></a>

### Equivalent · `Exclusion.distinction_iff`

[Original proof](../PhilLib/Mind/Exclusion.lean#L45) · [Diagram](Graph.html#PhilLib.Exclusion.distinction_iff) · [Attribution](Derivations.md#origin-phillibexclusionsufficient_physical)

**Definition**  [`Exclusion.Distinct`](../PhilLib/Mind/Exclusion.lean#L29) · **Carrier**  `PhilLib.Exclusion.Episode K`

The negated existential only constrains mental causes that are sufficient, and recovering positive physicality uses classical reasoning.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L561) · Reciprocal permission admits a nonphysical sufficient mental cause where one-way permission fails.

<a id="implicit-phillibexclusionefficacy_compatible"></a>

### Compatible · `Exclusion.efficacy_compatible`

[Original proof](../PhilLib/Mind/Exclusion.lean#L65) · [Diagram](Graph.html#PhilLib.Exclusion.efficacy_compatible) · [Attribution](Derivations.md#origin-phillibexclusionsufficient_physical)

**Model choice**  [`Exclusion.Efficacious`](../PhilLib/Mind/Exclusion.lean#L26) · **Carrier**  `PhilLib.Exclusion.Episode Bool`

A sufficient cause can be classified as both physical and mental. Requiring disjoint classifications would block this witness.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L571) · A single event with disjoint classifications cannot satisfy efficacy, closure and exclusion.

<a id="implicit-phillibexclusionexception_iff"></a>

### Equivalent · `Exclusion.exception_iff`

[Original proof](../PhilLib/Mind/CoCauses.lean#L37) · [Diagram](Graph.html#PhilLib.Exclusion.exception_iff) · [Attribution](Derivations.md#origin-phillibexclusionexception_iff)

**Definition**  [`Exclusion.Defeasible`](../PhilLib/Mind/CoCauses.lean#L16) · **Carrier**  `K → K → Prop`

Both permissions suffice because the episode may be constructed with precisely the chosen pair as sufficient. One direction alone cannot work.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L561) · Reciprocal permission admits a nonphysical sufficient mental cause where one-way permission fails.

<a id="implicit-phillibexclusionexclusion_trilemma"></a>

### Trilemma · `Exclusion.exclusion_trilemma`

[Original proof](../PhilLib/Mind/Exclusion.lean#L53) · [Diagram](Graph.html#PhilLib.Exclusion.exclusion_trilemma) · [Attribution](Derivations.md#origin-phillibexclusionsufficient_physical)

**Definition**  [`Exclusion.Exclusive`](../PhilLib/Mind/Exclusion.lean#L33) · **Carrier**  `PhilLib.Exclusion.Episode Bool`

Closure conflicts with nonphysical mental sufficiency only under the ban on distinct sufficient causes. Reciprocal exceptions restore compatibility.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L561) · Reciprocal permission admits a nonphysical sufficient mental cause where one-way permission fails.

<a id="implicit-phillibexclusionmixed_required"></a>

### Implies · `Exclusion.mixed_required`

[Original proof](../PhilLib/Mind/CoCauses.lean#L27) · [Diagram](Graph.html#PhilLib.Exclusion.mixed_required) · [Attribution](Derivations.md#origin-phillibexclusionabsolute_iff)

**Definition**  [`Exclusion.Defeasible`](../PhilLib/Mind/CoCauses.lean#L16) · **Carrier**  `PhilLib.Exclusion.Episode K`

Closure and a nonphysical sufficient mental cause force two distinct causes. Quantifying over ordered pairs demands reciprocal permission.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L561) · Reciprocal permission admits a nonphysical sufficient mental cause where one-way permission fails.

<a id="implicit-phillibexclusionsufficient_physical"></a>

### Implies · `Exclusion.sufficient_physical`

[Original proof](../PhilLib/Mind/Exclusion.lean#L37) · [Diagram](Graph.html#PhilLib.Exclusion.sufficient_physical) · [Attribution](Derivations.md#origin-phillibexclusionsufficient_physical)

**Definition**  [`Exclusion.Exclusive`](../PhilLib/Mind/Exclusion.lean#L33) · **Carrier**  `PhilLib.Exclusion.Episode K`

Closure supplies one physical cause. Uniqueness of sufficient causes transfers physicality to all of them.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L561) · Reciprocal permission admits a nonphysical sufficient mental cause where one-way permission fails.

<a id="implicit-phillibexclusionuniform_realizer"></a>

### Implies · `Exclusion.uniform_realizer`

[Original proof](../PhilLib/Mind/Exclusion.lean#L84) · [Diagram](Graph.html#PhilLib.Exclusion.uniform_realizer) · [Attribution](Derivations.md#origin-phillibexclusionuniform_realizer)

**Structure field**  [`Exclusion.Family`](../PhilLib/Mind/Exclusion.lean#L72) · **Carrier**  `PhilLib.Exclusion.Family S K`

Coincidence of the selected causes uses their sufficiency and eventwise uniqueness. The physical and mental labels play no role in the equality.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L578) · Without exclusion a common mental cause can coexist with varying selected substrates.

<a id="implicit-phillibexclusionuniform_strict"></a>

### Strict · `Exclusion.uniform_strict`

[Original proof](../PhilLib/Mind/Exclusion.lean#L99) · [Diagram](Graph.html#PhilLib.Exclusion.uniform_strict) · [Attribution](Derivations.md#origin-phillibexclusionuniform_realizer)

**Model choice**  [`Exclusion.substrates`](../PhilLib/Mind/Exclusion.lean#L92) · **Carrier**  `PhilLib.Exclusion.Family Bool (Bool × Bool)`

The latch family preserves a mental role across events but changes the unique sufficient substrate, precluding one shared witness.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L578) · Without exclusion a common mental cause can coexist with varying selected substrates.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L571) · A single event with disjoint classifications cannot satisfy efficacy, closure and exclusion.

<a id="implicit-phillibfolktheoryall_iff"></a>

### Equivalent · `FolkTheory.all_iff`

[Original proof](../PhilLib/Mind/JointReference.lean#L39) · [Diagram](Graph.html#PhilLib.FolkTheory.all_iff) · [Attribution](Derivations.md#origin-phillibfolktheoryjoint_iff)

**Definition**  [`FolkTheory.JointRefers`](../PhilLib/Mind/JointReference.lean#L24) · **Carrier**  `PhilLib.FolkTheory.Theory N D`

A supplied term ensures a nonempty vocabulary. Otherwise componentwise success can be vacuous with no realizing tuple.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L617) · With no name, componentwise reference no longer guarantees a unique realization.

<a id="implicit-phillibfolktheoryfailure_strict"></a>

### Strict · `FolkTheory.failure_strict`

[Original proof](../PhilLib/Mind/Elimination.lean#L82) · [Diagram](Graph.html#PhilLib.FolkTheory.failure_strict) · [Attribution](Derivations.md#origin-phillibfolktheoryfixed_denotes)

**Model choice**  [`FolkTheory.Failed`](../PhilLib/Mind/Elimination.lean#L36) · **Carrier**  `PhilLib.FolkTheory.Theory Unit Bool`

Even one term can vary across successful assignments. The two-term probe additionally shows that failure of reference at one coordinate can coexist with agreement at another.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L605) · Fixing the second coordinate repairs the joint failure while preserving the first referent.

<a id="implicit-phillibfolktheoryjoint_iff"></a>

### Equivalent · `FolkTheory.joint_iff`

[Original proof](../PhilLib/Mind/JointReference.lean#L28) · [Diagram](Graph.html#PhilLib.FolkTheory.joint_iff) · [Attribution](Derivations.md#origin-phillibfolktheoryjoint_iff)

**Definition**  [`FolkTheory.JointDenotes`](../PhilLib/Mind/JointReference.lean#L20) · **Carrier**  `PhilLib.FolkTheory.Theory N D`

Joint reference at just one coordinate demands uniqueness of the entire realizing assignment, including other coordinates.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L605) · Fixing the second coordinate repairs the joint failure while preserving the first referent.

<a id="implicit-phillibfolktheoryjoint_strict"></a>

### Strict · `FolkTheory.joint_strict`

[Original proof](../PhilLib/Mind/JointReference.lean#L55) · [Diagram](Graph.html#PhilLib.FolkTheory.joint_strict) · [Attribution](Derivations.md#origin-phillibfolktheorypartial_gap)

**Model choice**  [`FolkTheory.partialTuple`](../PhilLib/Mind/JointReference.lean#L45) · **Carrier**  `PhilLib.FolkTheory.Theory Bool Bool`

Multiple terms permit an unfixed coordinate to block joint reference despite agreement at the queried coordinate.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L605) · Fixing the second coordinate repairs the joint failure while preserving the first referent.

<a id="implicit-phillibfolktheoryreduction_conflict"></a>

### Conflict · `FolkTheory.reduction_conflict`

[Original proof](../PhilLib/Mind/Elimination.lean#L92) · [Diagram](Graph.html#PhilLib.FolkTheory.reduction_conflict) · [Attribution](Derivations.md#origin-phillibfolktheoryfixed_denotes)

**Definition**  [`FolkTheory.Reduced`](../PhilLib/Mind/Elimination.lean#L33) · **Carrier**  `PhilLib.FolkTheory.Theory Unit Bool`

Recognition cannot rescue a failed theory because reduction requires denotation, which contains a success witness.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L592) · A failed theory permits vacuous agreement on a recognized object but no actual reduction.

<a id="implicit-phillibfolktheoryreduction_strict"></a>

### Strict · `FolkTheory.reduction_strict`

[Original proof](../PhilLib/Mind/Elimination.lean#L75) · [Diagram](Graph.html#PhilLib.FolkTheory.reduction_strict) · [Attribution](Derivations.md#origin-phillibfolktheoryfixed_denotes)

**Model choice**  [`FolkTheory.Reduced`](../PhilLib/Mind/Elimination.lean#L33) · **Carrier**  `PhilLib.FolkTheory.Theory Unit Bool`

Reference fixes a denotation without requiring successor-kind recognition. Universal recognition collapses the distinction.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L598) · Recognizing only denoted kinds already makes every successful reference a reduction.

<a id="implicit-phillibfolktheoryrefers_iff"></a>

### Equivalent · `FolkTheory.refers_iff`

[Original proof](../PhilLib/Mind/Elimination.lean#L39) · [Diagram](Graph.html#PhilLib.FolkTheory.refers_iff) · [Attribution](Derivations.md#origin-phillibfolktheoryrefers_iff)

**Definition**  [`FolkTheory.Denotes`](../PhilLib/Mind/Elimination.lean#L26) · **Carrier**  `PhilLib.FolkTheory.Theory N D`

A successful assignment supplies a candidate referent. Pairwise agreement without success can hold vacuously.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L592) · A failed theory permits vacuous agreement on a recognized object but no actual reduction.

<a id="implicit-phillibmachinefunctional_strong"></a>

### Implies · `Machine.functional_strong`

[Original proof](../PhilLib/Mind/Roles.lean#L111) · [Diagram](Graph.html#PhilLib.Machine.functional_strong) · [Attribution](Derivations.md#origin-phillibmachinefunctional_strong)

**Definition**  [`Machine.Functional`](../PhilLib/Mind/Roles.lean#L46) · **Carrier**  `S → M`

The same labeling function is used at all worlds, so physical state equality suffices even when role determination fails.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L749) · A fixed substrate label strongly supervenes on states while failing the latch role test.

<a id="implicit-phillibmachinelabels_iff"></a>

### Equivalent · `Machine.labels_iff`

[Original proof](../PhilLib/Mind/Roles.lean#L65) · [Diagram](Graph.html#PhilLib.Machine.labels_iff) · [Attribution](Derivations.md#origin-phillibmachinetrace_role)

**Definition**  [`Machine.Implementation`](../PhilLib/Mind/Roles.lean#L18) · **Carrier**  `S → M`

Only occupied roles need labels. Requiring a total labeling would create an extra existence condition for an empty mental codomain.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L740) · Functional labeling does not imply a total map from unoccupied roles.

<a id="implicit-phillibmachinelatch_conflict"></a>

### Conflict · `Machine.latch_conflict`

[Original proof](../PhilLib/Mind/Roles.lean#L95) · [Diagram](Graph.html#PhilLib.Machine.latch_conflict) · [Attribution](Derivations.md#origin-phillibmachinetype_iff)

**Model choice**  [`Machine.latch`](../PhilLib/Mind/Roles.lean#L80) · **Carrier**  `Bool × Bool → Bool × Bool`

Distinct substrates occupy one role. Treating the substrate itself as part of the role removes the conflict with type matching.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L732) · A finer role that records the entire substrate permits an injective functional classification.

<a id="implicit-phillibmachinelatch_strict"></a>

### Strict · `Machine.latch_strict`

[Original proof](../PhilLib/Mind/Roles.lean#L103) · [Diagram](Graph.html#PhilLib.Machine.latch_strict) · [Attribution](Derivations.md#origin-phillibmachinetype_iff)

**Model choice**  [`Machine.latch`](../PhilLib/Mind/Roles.lean#L80) · **Carrier**  `Bool × Bool → Bool`

Multiple realization only requires some label collision. It need not occur along the role partition.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L732) · A finer role that records the entire substrate permits an injective functional classification.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L749) · A fixed substrate label strongly supervenes on states while failing the latch role test.

<a id="implicit-phillibmachinestrong_strict"></a>

### Strict · `Machine.strong_strict`

[Original proof](../PhilLib/Mind/Roles.lean#L118) · [Diagram](Graph.html#PhilLib.Machine.strong_strict) · [Attribution](Derivations.md#origin-phillibmachinefunctional_strong)

**Model choice**  [`Supervenience.Strong`](../PhilLib/Mind/Supervenience.lean#L18) · **Carrier**  `(Bool → Bool × Bool → Bool) × (Bool → Bool × Bool → Bool)`

Within-world comparison permits different labelings of the same physical state in different worlds. A fixed labeling rules this out.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L773) · Even constant functions within each world can violate cross-world agreement on the same state.

<a id="implicit-phillibmachinetype_iff"></a>

### Equivalent · `Machine.type_iff`

[Original proof](../PhilLib/Mind/Roles.lean#L59) · [Diagram](Graph.html#PhilLib.Machine.type_iff) · [Attribution](Derivations.md#origin-phillibmachinetype_iff)

**Definition**  [`Machine.TypeMatch`](../PhilLib/Mind/Roles.lean#L50) · **Carrier**  `S → M`

Excluding collisions yields injectivity classically. The reverse implication from identical states to identical labels is automatic.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L732) · A finer role that records the entire substrate permits an injective functional classification.

<a id="implicit-phillibmindbodydual_failure"></a>

### Implies · `MindBody.dual_failure`

[Original proof](../PhilLib/Mind/Identity.lean#L53) · [Diagram](Graph.html#PhilLib.MindBody.dual_failure) · [Attribution](Derivations.md#origin-phillibmindbodydual_failure)

**Structure field**  [`MindBody.Inventory`](../PhilLib/Mind/Identity.lean#L19) · **Carrier**  `PhilLib.MindBody.Inventory D K`

The physical-carrier field rules out identity already for one immaterial mental subject. The further material witness is unused.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L665) · Without the carrier field, identity and local realization no longer ensure materiality.

<a id="implicit-phillibmindbodydual_realization"></a>

### Compatible · `MindBody.dual_realization`

[Original proof](../PhilLib/Mind/Identity.lean#L168) · [Diagram](Graph.html#PhilLib.MindBody.dual_realization) · [Attribution](Derivations.md#origin-phillibmindbodydual_realization)

**Model choice**  [`MindBody.PropertyDual`](../PhilLib/Mind/Identity.lean#L47) · **Carrier**  `PhilLib.MindBody.Inventory Bool Bool`

Distinct classifications permit the mental and physical kinds to be coextensive, so dual kinds need not preclude realization.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L688) · A one-kind case rules out distinct realizers, while dual kinds admit even a uniform law.

<a id="implicit-phillibmindbodyidentity_realized"></a>

### Implies · `MindBody.identity_realized`

[Original proof](../PhilLib/Mind/Identity.lean#L73) · [Diagram](Graph.html#PhilLib.MindBody.identity_realized) · [Attribution](Derivations.md#origin-phillibmindbodyidentity_realized)

**Definition**  [`MindBody.Identity`](../PhilLib/Mind/Identity.lean#L33) · **Carrier**  `PhilLib.MindBody.Inventory D K`

Self-realization is permitted. An instantiated mental property classified as physical satisfies the sufficiency clause reflexively.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L688) · A one-kind case rules out distinct realizers, while dual kinds admit even a uniform law.

<a id="implicit-phillibmindbodyidentity_strict"></a>

### Strict · `MindBody.identity_strict`

[Original proof](../PhilLib/Mind/Identity.lean#L111) · [Diagram](Graph.html#PhilLib.MindBody.identity_strict) · [Attribution](Derivations.md#origin-phillibmindbodyidentity_realized)

**Model choice**  [`MindBody.coinstantiated`](../PhilLib/Mind/Identity.lean#L84) · **Carrier**  `PhilLib.MindBody.Inventory Bool Bool`

A distinct physical kind with the same instances can realize a mental kind without reclassifying the latter as physical.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L688) · A one-kind case rules out distinct realizers, while dual kinds admit even a uniform law.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L698) · Physical co-instantiation suffices for materiality even with no transfer law.

<a id="implicit-phillibmindbodylaw_strict"></a>

### Strict · `MindBody.law_strict`

[Original proof](../PhilLib/Mind/RealizationLaws.lean#L106) · [Diagram](Graph.html#PhilLib.MindBody.law_strict) · [Attribution](Derivations.md#origin-phillibmindbodysplit_realized)

**Model choice**  [`MindBody.splitKinds`](../PhilLib/Mind/RealizationLaws.lean#L87) · **Carrier**  `PhilLib.MindBody.Inventory Bool (Option Bool)`

Different realizers can suffice for different instances. One biconditional over the whole class demands a common extension.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L716) · Refining classes by subject restores biconditional laws in the split-kind inventory.

<a id="implicit-phillibmindbodylaws_realize"></a>

### Implies · `MindBody.laws_realize`

[Original proof](../PhilLib/Mind/RealizationLaws.lean#L29) · [Diagram](Graph.html#PhilLib.MindBody.laws_realize) · [Attribution](Derivations.md#origin-phillibmindbodylaws_realize)

**Definition**  [`MindBody.LocalLaws`](../PhilLib/Mind/RealizationLaws.lean#L18) · **Carrier**  `PhilLib.MindBody.Inventory D K`

The reverse law is needed at the actual instance to obtain a physical witness. Elsewhere its forward direction suffices.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L716) · Refining classes by subject restores biconditional laws in the split-kind inventory.

<a id="implicit-phillibmindbodylocal_strict"></a>

### Strict · `MindBody.local_strict`

[Original proof](../PhilLib/Mind/RealizationLaws.lean#L115) · [Diagram](Graph.html#PhilLib.MindBody.local_strict) · [Attribution](Derivations.md#origin-phillibmindbodylocal_strict)

**Model choice**  [`MindBody.duplicates`](../PhilLib/Mind/Identity.lean#L117) · **Carrier**  `PhilLib.MindBody.Inventory Bool Bool`

Singleton classes let each subject pass local sufficiency despite a physically identical counterinstance in another class.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L706) · Even biconditional laws in singleton classes need not preserve duplicate profiles globally.

<a id="implicit-phillibmindbodylocal_token"></a>

### Implies · `MindBody.local_token`

[Original proof](../PhilLib/Mind/RealizationLaws.lean#L79) · [Diagram](Graph.html#PhilLib.MindBody.local_token) · [Attribution](Derivations.md#origin-phillibmindbodysingle_iff)

**Structure field**  [`MindBody.Inventory`](../PhilLib/Mind/Identity.lean#L19) · **Carrier**  `PhilLib.MindBody.Inventory D K`

The carrier field derives materiality from the physical witness at the original bearer without comparing any other individual.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L698) · Physical co-instantiation suffices for materiality even with no transfer law.

<a id="implicit-phillibmindbodyproperty_iff"></a>

### Equivalent · `MindBody.property_iff`

[Original proof](../PhilLib/Mind/Identity.lean#L66) · [Diagram](Graph.html#PhilLib.MindBody.property_iff) · [Attribution](Derivations.md#origin-phillibmindbodydual_failure)

**Definition**  [`MindBody.Identity`](../PhilLib/Mind/Identity.lean#L33) · **Carrier**  `PhilLib.MindBody.Inventory D K`

Failure of identity yields an instantiated nonphysical mental kind classically, but supplies no instantiated physical kind.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L679) · A purely mental inventory refutes both theses without supplying either two-sided dualism.

<a id="implicit-phillibmindbodyrealization_determines"></a>

### Implies · `MindBody.realization_determines`

[Original proof](../PhilLib/Mind/Identity.lean#L140) · [Diagram](Graph.html#PhilLib.MindBody.realization_determines) · [Attribution](Derivations.md#origin-phillibmindbodytransfer)

**Definition**  [`MindBody.Realized`](../PhilLib/Mind/Identity.lean#L38) · **Carrier**  `PhilLib.MindBody.Inventory D K`

Each sufficient physical witness transfers mental instantiation across duplicates. Co-instantiation on the original subject alone cannot.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L706) · Even biconditional laws in singleton classes need not preserve duplicate profiles globally.

<a id="implicit-phillibmindbodyrealized_strict"></a>

### Strict · `MindBody.realized_strict`

[Original proof](../PhilLib/Mind/Identity.lean#L162) · [Diagram](Graph.html#PhilLib.MindBody.realized_strict) · [Attribution](Derivations.md#origin-phillibmindbodytransfer)

**Model choice**  [`MindBody.duplicates`](../PhilLib/Mind/Identity.lean#L117) · **Carrier**  `PhilLib.MindBody.Inventory Bool Bool`

Material status leaves open physical duplicates differing mentally, defeating the transfer demanded by realization.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L706) · Even biconditional laws in singleton classes need not preserve duplicate profiles globally.

<a id="implicit-phillibmindbodyrealized_token"></a>

### Implies · `MindBody.realized_token`

[Original proof](../PhilLib/Mind/Identity.lean#L77) · [Diagram](Graph.html#PhilLib.MindBody.realized_token) · [Attribution](Derivations.md#origin-phillibmindbodyidentity_realized)

**Structure field**  [`MindBody.Inventory`](../PhilLib/Mind/Identity.lean#L19) · **Carrier**  `PhilLib.MindBody.Inventory D K`

Mere physical co-instantiation on the same subject suffices via the carrier field. The realizer need not be sufficient elsewhere.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L698) · Physical co-instantiation suffices for materiality even with no transfer law.

<a id="implicit-phillibmindbodysingle_iff"></a>

### Equivalent · `MindBody.single_iff`

[Original proof](../PhilLib/Mind/RealizationLaws.lean#L61) · [Diagram](Graph.html#PhilLib.MindBody.single_iff) · [Attribution](Derivations.md#origin-phillibmindbodysingle_iff)

**Definition**  [`MindBody.LocalRealized`](../PhilLib/Mind/RealizationLaws.lean#L24) · **Carrier**  `PhilLib.MindBody.Inventory D K`

One common kind makes the local comparison unrestricted. Refining kinds can remove the test on a duplicate.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L716) · Refining classes by subject restores biconditional laws in the split-kind inventory.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L706) · Even biconditional laws in singleton classes need not preserve duplicate profiles globally.

<a id="implicit-phillibmindbodysubstance_iff"></a>

### Equivalent · `MindBody.substance_iff`

[Original proof](../PhilLib/Mind/Identity.lean#L59) · [Diagram](Graph.html#PhilLib.MindBody.substance_iff) · [Attribution](Derivations.md#origin-phillibmindbodydual_failure)

**Definition**  [`MindBody.Token`](../PhilLib/Mind/Identity.lean#L30) · **Carrier**  `PhilLib.MindBody.Inventory D K`

Failure of the token thesis leaves open that nothing is material. Dualism adds an actual material particular.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L679) · A purely mental inventory refutes both theses without supplying either two-sided dualism.

<a id="implicit-phillibmindbodytoken_conflict"></a>

### Conflict · `MindBody.token_conflict`

[Original proof](../PhilLib/Mind/Identity.lean#L173) · [Diagram](Graph.html#PhilLib.MindBody.token_conflict) · [Attribution](Derivations.md#origin-phillibmindbodydual_realization)

**Definition**  [`MindBody.SubstanceDual`](../PhilLib/Mind/Identity.lean#L43) · **Carrier**  `PhilLib.MindBody.Inventory Bool Bool`

The immaterial subject alone contradicts the universal token claim, independently of the positive material witness.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L679) · A purely mental inventory refutes both theses without supplying either two-sided dualism.

<a id="implicit-phillibmindbodytype_conflict"></a>

### Conflict · `MindBody.type_conflict`

[Original proof](../PhilLib/Mind/Identity.lean#L180) · [Diagram](Graph.html#PhilLib.MindBody.type_conflict) · [Attribution](Derivations.md#origin-phillibmindbodydual_realization)

**Definition**  [`MindBody.PropertyDual`](../PhilLib/Mind/Identity.lean#L47) · **Carrier**  `PhilLib.MindBody.Inventory Bool Bool`

An instantiated nonphysical mental property contradicts identity even without a second instantiated physical kind.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L679) · A purely mental inventory refutes both theses without supplying either two-sided dualism.

<a id="implicit-phillibsupervenienceprofileindividual_strict_invariant"></a>

### Strict · `Supervenience.Profile.individual_strict_invariant`

[Original proof](../PhilLib/Mind/Global.lean#L172) · [Diagram](Graph.html#PhilLib.Supervenience.Profile.individual_strict_invariant) · [Attribution](Derivations.md#origin-phillibsupervenienceprofileindividual_strict_invariant)

**Model choice**  [`Supervenience.Profile.individual`](../PhilLib/Mind/Global.lean#L100) · **Carrier**  `PhilLib.Supervenience.Profile`

Individual comparisons cover any matched pair, but invariance alone misses cross-world pairs that cannot be extended to a permutation.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L642) · Individual comparisons follow if each matched pair extends to a physical permutation.

<a id="implicit-phillibsupervenienceprofileindividual_strict_joint"></a>

### Strict · `Supervenience.Profile.individual_strict_joint`

[Original proof](../PhilLib/Mind/Global.lean#L182) · [Diagram](Graph.html#PhilLib.Supervenience.Profile.individual_strict_joint) · [Attribution](Derivations.md#origin-phillibsupervenienceprofileindividual_strict_invariant)

**Model choice**  [`Supervenience.Profile.joint`](../PhilLib/Mind/Global.lean#L108) · **Carrier**  `PhilLib.Supervenience.Profile`

The combined tests can still leave shared physical values between distinct world profiles unchecked.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L629) · Constant physical value makes separate matches sufficient for shared matches.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L642) · Individual comparisons follow if each matched pair extends to a physical permutation.

<a id="implicit-phillibsupervenienceprofileinvariant_strict_joint"></a>

### Strict · `Supervenience.Profile.invariant_strict_joint`

[Original proof](../PhilLib/Mind/Global.lean#L177) · [Diagram](Graph.html#PhilLib.Supervenience.Profile.invariant_strict_joint) · [Attribution](Derivations.md#origin-phillibsupervenienceprofileindividual_strict_invariant)

**Model choice**  [`Supervenience.Profile.invariant`](../PhilLib/Mind/Global.lean#L102) · **Carrier**  `PhilLib.Supervenience.Profile`

Identity and within-world swaps account for the two weaker tests. A cross-world swap adds a further constraint.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L651) · Within-world determination makes every physical match as good as a shared one.

<a id="implicit-phillibsupervenienceprofileinvariant_strict_shared"></a>

### Strict · `Supervenience.Profile.invariant_strict_shared`

[Original proof](../PhilLib/Mind/Global.lean#L186) · [Diagram](Graph.html#PhilLib.Supervenience.Profile.invariant_strict_shared) · [Attribution](Derivations.md#origin-phillibsupervenienceprofileinvariant_strict_shared)

**Model choice**  [`Supervenience.Profile.shared`](../PhilLib/Mind/Global.lean#L110) · **Carrier**  `PhilLib.Supervenience.Profile`

Existence of a joint matching allows other physical matchings to fail. Within-world physical duplicates permit such ambiguity.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L651) · Within-world determination makes every physical match as good as a shared one.

<a id="implicit-phillibsupervenienceprofileshared_strict_separate"></a>

### Strict · `Supervenience.Profile.shared_strict_separate`

[Original proof](../PhilLib/Mind/Global.lean#L195) · [Diagram](Graph.html#PhilLib.Supervenience.Profile.shared_strict_separate) · [Attribution](Derivations.md#origin-phillibsupervenienceprofileinvariant_strict_shared)

**Model choice**  [`Supervenience.Profile.separate`](../PhilLib/Mind/Global.lean#L112) · **Carrier**  `PhilLib.Supervenience.Profile`

Distinct physical and mental permutations need not align. Constant physical profiles would let any mental match serve both.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L629) · Constant physical value makes separate matches sufficient for shared matches.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L651) · Within-world determination makes every physical match as good as a shared one.

<a id="implicit-phillibsupervenienceprofileshifted"></a>

### Separates · `Supervenience.Profile.shifted`

[Original proof](../PhilLib/Mind/Global.lean#L154) · [Diagram](Graph.html#PhilLib.Supervenience.Profile.shifted) · [Attribution](Derivations.md#origin-phillibsupervenienceprofileweak_global_independent)

**Model choice**  [`Supervenience.Profile.joint`](../PhilLib/Mind/Global.lean#L108) · **Carrier**  `PhilLib.Supervenience.Profile`

Equal labeled profiles and within-world duplicates miss a swap of physical values between worlds.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L651) · Within-world determination makes every physical match as good as a shared one.

<a id="implicit-phillibsupervenienceprofileunmatched"></a>

### Separates · `Supervenience.Profile.unmatched`

[Original proof](../PhilLib/Mind/Global.lean#L136) · [Diagram](Graph.html#PhilLib.Supervenience.Profile.unmatched) · [Attribution](Derivations.md#origin-phillibsupervenienceprofileweak_global_independent)

**Model choice**  [`Supervenience.Profile.invariant`](../PhilLib/Mind/Global.lean#L102) · **Carrier**  `PhilLib.Supervenience.Profile`

A matching is required only for isomorphic physical distributions. A shared individual value need not extend to a whole-world match.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L642) · Individual comparisons follow if each matched pair extends to a physical permutation.

<a id="implicit-phillibsupervenienceprofileweak_global_independent"></a>

### Independent · `Supervenience.Profile.weak_global_independent`

[Original proof](../PhilLib/Mind/Global.lean#L115) · [Diagram](Graph.html#PhilLib.Supervenience.Profile.weak_global_independent) · [Attribution](Derivations.md#origin-phillibsupervenienceprofileweak_global_independent)

**Model choice**  [`Supervenience.Profile.fixed`](../PhilLib/Mind/Global.lean#L106) · **Carrier**  `PhilLib.Supervenience.Profile`

Within-world comparisons fix the world, and global comparisons fix individual labels. Neither alone controls both coordinates.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L629) · Constant physical value makes separate matches sufficient for shared matches.

<a id="implicit-phillibsuperveniencecollapse_iff"></a>

### Equivalent · `Supervenience.collapse_iff`

[Original proof](../PhilLib/Mind/WorldLabels.lean#L45) · [Diagram](Graph.html#PhilLib.Supervenience.collapse_iff) · [Attribution](Derivations.md#origin-phillibsuperveniencecollapse_iff)

**Definition**  [`Supervenience.Strong`](../PhilLib/Mind/Supervenience.lean#L18) · **Carrier**  `W → I → P`

Boolean verdicts separate distinct worlds with a shared physical profile. A one-valued verdict space cannot detect this overlap.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L767) · A singleton mental range cannot witness overlap between distinct worlds.

<a id="implicit-phillibsuperveniencematch_iff"></a>

### Equivalent · `Supervenience.match_iff`

[Original proof](../PhilLib/Mind/WorldLabels.lean#L32) · [Diagram](Graph.html#PhilLib.Supervenience.match_iff) · [Attribution](Derivations.md#origin-phillibsupervenienceclassify_weak)

**Definition**  [`Supervenience.AgreeWhereShared`](../PhilLib/Mind/WorldLabels.lean#L27) · **Carrier**  `W → P → M`

Only labels of profiles realized at both worlds can be tested by cross-world duplicates.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L756) · Varying labels on unoccupied profiles is harmless.

<a id="implicit-phillibsuperveniencestrong_strict"></a>

### Strict · `Supervenience.strong_strict`

[Original proof](../PhilLib/Mind/WorldLabels.lean#L71) · [Diagram](Graph.html#PhilLib.Supervenience.strong_strict) · [Attribution](Derivations.md#origin-phillibsuperveniencecollapse_iff)

**Model choice**  [`Supervenience.Strong`](../PhilLib/Mind/Supervenience.lean#L18) · **Carrier**  `Bool → Bool × Bool → Bool`

A common first bit across worlds tests more than within-world equality when mental labels may vary by world.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L773) · Even constant functions within each world can violate cross-world agreement on the same state.

<a id="implicit-phillibsuperveniencevariable_labels"></a>

### Strict · `Supervenience.variable_labels`

[Original proof](../PhilLib/Mind/WorldLabels.lean#L59) · [Diagram](Graph.html#PhilLib.Supervenience.variable_labels) · [Attribution](Derivations.md#origin-phillibsuperveniencevariable_labels)

**Model choice**  [`Supervenience.classify`](../PhilLib/Mind/WorldLabels.lean#L20) · **Carrier**  `Bool → Bool → Bool`

The same latch permits different label maps at each world, each respecting its role but disagreeing on a shared role.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L773) · Even constant functions within each world can violate cross-world agreement on the same state.

<a id="area-philosophyofmathematics"></a>

## PhilosophyOfMathematics

<a id="implicit-phillibformalgameexplosion_iff"></a>

### Equivalent · `FormalGame.explosion_iff`

[Original proof](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L28) · [Diagram](Graph.html#PhilLib.FormalGame.explosion_iff) · [Attribution](Derivations.md#origin-phillibformalgameexplosion_iff)

**Definition**  [`FormalGame.Explosive`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L24) · **Carrier**  `PhilLib.Semantics.Calculus S`

Underivability of bottom itself witnesses nontriviality. The converse for all premise sets forces explosion by classical reasoning.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L822) · In a copying calculus the bottom premise leaves an unrelated sentence underivable.

<a id="implicit-phillibformalgameintended_strict"></a>

### Strict · `FormalGame.intended_strict`

[Original proof](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L103) · [Diagram](Graph.html#PhilLib.FormalGame.intended_strict) · [Attribution](Derivations.md#origin-phillibformalgameplay_sound)

**Model choice**  [`FormalGame.reads`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L67) · **Carrier**  `PhilLib.Semantics.Theory (PhilLib.FormalGame.Token A)`

A fixed all-false assignment excludes positive signs that other Boolean assignments satisfy. Without letters the gap vanishes.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L841) · With no letters the intended model is forced by consistency.

<a id="implicit-phillibformalgameplay_iff"></a>

### Equivalent · `FormalGame.play_iff`

[Original proof](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L87) · [Diagram](Graph.html#PhilLib.FormalGame.play_iff) · [Attribution](Derivations.md#origin-phillibformalgameplay_sound)

**Definition**  [`FormalGame.Play`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L72) · **Carrier**  `PhilLib.Semantics.Theory (PhilLib.FormalGame.Token A)`

Deriving bottom from a contradictory sign pair permits consistent signs to be extended to a Boolean assignment. Copying alone misses this obstruction.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L829) · Dropping clash leaves the contradictory signs copy-consistent but unsatisfiable.

<a id="implicit-phillibformalgamerules_strict"></a>

### Strict · `FormalGame.rules_strict`

[Original proof](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L115) · [Diagram](Graph.html#PhilLib.FormalGame.rules_strict) · [Attribution](Derivations.md#origin-phillibformalgameplay_sound)

**Model choice**  [`FormalGame.Play`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L72) · **Carrier**  `PhilLib.Semantics.Theory (PhilLib.FormalGame.Token A)`

The clash rule already refutes the separating pair. Explosion is unnecessary for that refutation.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L829) · Dropping clash leaves the contradictory signs copy-consistent but unsatisfiable.

<a id="implicit-phillibfregestepnonzero_iff"></a>

### Equivalent · `FregeStep.nonzero_iff`

[Original proof](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L32) · [Diagram](Graph.html#PhilLib.FregeStep.nonzero_iff) · [Attribution](Derivations.md#origin-phillibfregestepremove)

**Definition**  [`FregeStep.Before`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L23) · **Carrier**  `PhilLib.Abstraction.Number D`

A predecessor requires a member to remove. A nonzero number has a nonempty representative by the equinumerosity quotient and classical reasoning.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L876) · In a one-object universe a nonzero number has a predecessor but lacks a successor.

<a id="implicit-phillibfregestepone_iff"></a>

### Equivalent · `FregeStep.one_iff`

[Original proof](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L90) · [Diagram](Graph.html#PhilLib.FregeStep.one_iff) · [Attribution](Derivations.md#origin-phillibfregestepextend_inverse)

**Definition**  [`FregeStep.Before`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L23) · **Carrier**  `PhilLib.Abstraction.Number D`

A supplied object yields a singleton representative. Functionality identifies all such steps independently of the chosen object.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L889) · Different singleton concepts yield the same first successor.

<a id="implicit-phillibfregesteproom_iff"></a>

### Equivalent · `FregeStep.room_iff`

[Original proof](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L96) · [Diagram](Graph.html#PhilLib.FregeStep.room_iff) · [Attribution](Derivations.md#origin-phillibfregesteproom_iff)

**Definition**  [`FregeStep.Before`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L23) · **Carrier**  `PhilLib.Abstraction.Number D`

Successorship requires space outside some representative, which a saturated singleton domain cannot always provide.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L876) · In a one-object universe a nonzero number has a predecessor but lacks a successor.

<a id="implicit-phillibmathaccessaccess_independent"></a>

### Independent · `MathAccess.access_independent`

[Original proof](../PhilLib/PhilosophyOfMathematics/Practice.lean#L72) · [Diagram](Graph.html#PhilLib.MathAccess.access_independent) · [Attribution](Derivations.md#origin-phillibmathaccessaccess_independent)

**Model choice**  [`MathAccess.trial`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L53) · **Carrier**  `Prop × Prop`

The recorded answers constrain reliability but leave object knowledge and explainability as independent parameters.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L808) · Holding all responses and access fixed leaves explanation unconstrained.

<a id="implicit-phillibmathaccessaccess_trilemma"></a>

### Trilemma · `MathAccess.access_trilemma`

[Original proof](../PhilLib/PhilosophyOfMathematics/Access.lean#L79) · [Diagram](Graph.html#PhilLib.MathAccess.access_trilemma) · [Attribution](Derivations.md#origin-phillibmathaccessobstruction)

**Structure field**  [`MathAccess.Model`](../PhilLib/PhilosophyOfMathematics/Access.lean#L17) · **Carrier**  `PhilLib.MathAccess.Model Unit`

A single known abstract object and the isolation field already contradict the causal premise. Mind independence is unused.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L793) · It suffices to demand contact only for known abstract mathematical objects.

<a id="implicit-phillibmathaccesscontact_conflict"></a>

### Conflict · `MathAccess.contact_conflict`

[Original proof](../PhilLib/PhilosophyOfMathematics/Access.lean#L86) · [Diagram](Graph.html#PhilLib.MathAccess.contact_conflict) · [Attribution](Derivations.md#origin-phillibmathaccessobstruction)

**Structure field**  [`MathAccess.Model`](../PhilLib/PhilosophyOfMathematics/Access.lean#L17) · **Carrier**  `PhilLib.MathAccess.Model Unit`

The conflict is local to an abstract known object. Even its mathematical status is unnecessary once isolation is assumed.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L793) · It suffices to demand contact only for known abstract mathematical objects.

<a id="implicit-phillibmathaccessindependent"></a>

### Independent · `MathAccess.independent`

[Original proof](../PhilLib/PhilosophyOfMathematics/Access.lean#L65) · [Diagram](Graph.html#PhilLib.MathAccess.independent) · [Attribution](Derivations.md#origin-phillibmathaccesssample_iff)

**Model choice**  [`MathAccess.sample`](../PhilLib/PhilosophyOfMathematics/Access.lean#L45) · **Carrier**  `PhilLib.MathAccess.Model Unit`

Knowledge can be freely assigned to an abstract object until a contact requirement links knowledge to the ontology.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L786) · Independence plus causal access is compatible with realism once abstractness is dropped.

<a id="implicit-phillibmathaccessrealism_strict"></a>

### Strict · `MathAccess.realism_strict`

[Original proof](../PhilLib/PhilosophyOfMathematics/Access.lean#L58) · [Diagram](Graph.html#PhilLib.MathAccess.realism_strict) · [Attribution](Derivations.md#origin-phillibmathaccesssample_iff)

**Model choice**  [`MathAccess.Platonism`](../PhilLib/PhilosophyOfMathematics/Access.lean#L35) · **Carrier**  `PhilLib.MathAccess.Model Unit`

Existence does not force either abstractness or independence. Even independent mathematical objects could remain concrete.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L786) · Independence plus causal access is compatible with realism once abstractness is dropped.

<a id="implicit-phillibmathaccessreliable_iff"></a>

### Equivalent · `MathAccess.reliable_iff`

[Original proof](../PhilLib/PhilosophyOfMathematics/Practice.lean#L34) · [Diagram](Graph.html#PhilLib.MathAccess.reliable_iff) · [Attribution](Derivations.md#origin-phillibmathaccessreliable_iff)

**Definition**  [`MathAccess.Reliable`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L27) · **Carrier**  `PhilLib.MathAccess.Practice D S`

Covering errors by exceptions recovers correctness outside them classically. Neither formulation requires even one unexcepted acceptance.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L800) · Making every acceptance exceptional hides a wholly inaccurate practice.

<a id="implicit-phillibpositionscategorical"></a>

### Equivalent · `Positions.categorical`

[Original proof](../PhilLib/PhilosophyOfMathematics/Positions.lean#L92) · [Diagram](Graph.html#PhilLib.Positions.categorical) · [Attribution](Derivations.md#origin-phillibpositionsterms)

**Structure field**  [`Positions.System`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L16) · **Carrier**  `A → B`

Preservation fixes each finite iterate, but extending this to every individual needs generation of the source system.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L856) · A second chain admits a map fixing every numeral but moving other codes.

<a id="implicit-phillibpositionscodes_strict"></a>

### Strict · `Positions.codes_strict`

[Original proof](../PhilLib/PhilosophyOfMathematics/Positions.lean#L132) · [Diagram](Graph.html#PhilLib.Positions.codes_strict) · [Attribution](Derivations.md#origin-phillibpositionsinvariant_iff)

**Model choice**  [`Positions.Code`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L128) · **Carrier**  `PhilLib.Positions.Code × PhilLib.Positions.Code`

Projection forgets the first coordinate, so equal numbers can label different codes. Within one fixed chain the coordinate is redundant.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L856) · A second chain admits a map fixing every numeral but moving other codes.

<a id="implicit-phillibpositionsinduction_iff"></a>

### Equivalent · `Positions.induction_iff`

[Original proof](../PhilLib/PhilosophyOfMathematics/Positions.lean#L35) · [Diagram](Graph.html#PhilLib.Positions.induction_iff) · [Attribution](Derivations.md#origin-phillibpositionsinduction_iff)

**Definition**  [`Positions.Induction`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L31) · **Carrier**  `PhilLib.Positions.System A`

The quantified predicates include reachability from the base. Restricting to predicates blind to a second chain can miss failure of generation.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L856) · A second chain admits a map fixing every numeral but moving other codes.

<a id="implicit-phillibpositionsinvariant_iff"></a>

### Equivalent · `Positions.invariant_iff`

[Original proof](../PhilLib/PhilosophyOfMathematics/Positions.lean#L112) · [Diagram](Graph.html#PhilLib.Positions.invariant_iff) · [Attribution](Derivations.md#origin-phillibpositionsinvariant_iff)

**Definition**  [`Positions.Preserves`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L77) · **Carrier**  `(A → V) × (B → V)`

Numerical comparison reaches all positions only when every individual is an iterate. An extra chain could go undetected.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L856) · A second chain admits a map fixing every numeral but moving other codes.

<a id="implicit-phillibwitnessesbranch_strict"></a>

### Strict · `Witnesses.branch_strict`

[Original proof](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L103) · [Diagram](Graph.html#PhilLib.Witnesses.branch_strict) · [Attribution](Derivations.md#origin-phillibwitnessesextract_iff)

**Model choice**  [`Witnesses.split`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L100) · **Carrier**  `Fin 4`

Incompatible terminal branches verify different candidates. With only one candidate irrefutability already names it.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L909) · A single candidate reverses the named-to-irrefutable implication even on a fork.

<a id="implicit-phillibwitnessesdelay_strict"></a>

### Strict · `Witnesses.delay_strict`

[Original proof](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L89) · [Diagram](Graph.html#PhilLib.Witnesses.delay_strict) · [Attribution](Derivations.md#origin-phillibwitnessesextract_iff)

**Model choice**  [`Witnesses.delayed`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L86) · **Carrier**  `Fin 4`

A later persistent verification need not be available at the start. The delay disappears when no new stage is reachable.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L915) · Local terminality makes present and irrefutable existence equivalent without a global schema.

<a id="implicit-phillibwitnessesdense"></a>

### Equivalent · `Witnesses.dense`

[Original proof](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L43) · [Diagram](Graph.html#PhilLib.Witnesses.dense) · [Attribution](Derivations.md#origin-phillibwitnessesnone_iff)

**Definition**  [`Witnesses.Irrefutable`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L28) · **Carrier**  `W`

Turning failure of universal refutation into a later witness uses classical reasoning in the metalanguage, without making that witness present.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L902) · With no candidates universal refutation is automatic, and irrefutability fails.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L915) · Local terminality makes present and irrefutable existence equivalent without a global schema.

<a id="implicit-phillibwitnessesextract_iff"></a>

### Equivalent · `Witnesses.extract_iff`

[Original proof](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L74) · [Diagram](Graph.html#PhilLib.Witnesses.extract_iff) · [Attribution](Derivations.md#origin-phillibwitnessesextract_iff)

**Definition**  [`Witnesses.Extract`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L68) · **Carrier**  `PhilLib.IPC.Base W`

Unrestricted extraction tests even singleton families of excluded middles. Restriction to a terminal stage permits extraction locally.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L915) · Local terminality makes present and irrefutable existence equivalent without a global schema.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L909) · A single candidate reverses the named-to-irrefutable implication even on a fork.

<a id="implicit-phillibwitnessesnamed_irrefutable"></a>

### Implies · `Witnesses.named_irrefutable`

[Original proof](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L62) · [Diagram](Graph.html#PhilLib.Witnesses.named_irrefutable) · [Attribution](Derivations.md#origin-phillibwitnessesnone_iff)

**Definition**  [`Witnesses.Named`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L32) · **Carrier**  `W`

The same named candidate can oppose universal refutation on every branch. No common verification stage is needed.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L909) · A single candidate reverses the named-to-irrefutable implication even on a fork.

<a id="implicit-phillibwitnessesnone_iff"></a>

### Equivalent · `Witnesses.none_iff`

[Original proof](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L36) · [Diagram](Graph.html#PhilLib.Witnesses.none_iff) · [Attribution](Derivations.md#origin-phillibwitnessesnone_iff)

**Definition**  [`Witnesses.NonePossible`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L24) · **Carrier**  `W`

Negation ranges over all extensions and the candidate domain is held fixed. Exchanging the two universals survives an empty domain.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L902) · With no candidates universal refutation is automatic, and irrefutability fails.

<a id="implicit-phillibwitnessespresent_named"></a>

### Implies · `Witnesses.present_named`

[Original proof](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L56) · [Diagram](Graph.html#PhilLib.Witnesses.present_named) · [Attribution](Derivations.md#origin-phillibwitnessesnone_iff)

**Definition**  [`Witnesses.Present`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L20) · **Carrier**  `W`

Persistence keeps the same witness at each extension, where reflexivity prevents its refutation.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L915) · Local terminality makes present and irrefutable existence equivalent without a global schema.

<a id="area-politics"></a>

## Politics

<a id="implicit-phillibcivicacceptance_iff"></a>

### Equivalent · `Civic.acceptance_iff`

[Original proof](../PhilLib/Politics/Liberties.lean#L52) · [Diagram](Graph.html#PhilLib.Civic.acceptance_iff) · [Attribution](Derivations.md#origin-phillibciviccommon_strict)

**Definition**  [`Civic.Overlap`](../PhilLib/Politics/Liberties.lean#L39) · **Carrier**  `C → R → Prop`

Selecting reasons separately uses classical choice over supporters. In a one-reason domain the assignment can be constant whenever individual support exists.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L720) · With only one available reason, individual witnesses guarantee a common one.

<a id="implicit-phillibcivicboth_rights_conflict"></a>

### Conflict · `Civic.both_rights_conflict`

[Original proof](../PhilLib/Politics/Liberties.lean#L85) · [Diagram](Graph.html#PhilLib.Civic.both_rights_conflict) · [Attribution](Derivations.md#origin-phillibcivicdecisive_independent)

**Model choice**  [`Civic.Polity`](../PhilLib/Politics/Liberties.lean#L69) · **Carrier**  `PhilLib.Civic.Polity`

The rights and unanimity already conflict on the stipulated rankings. The basic guarantee is compatible with each side separately and redundant in the contradiction.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L725) · The impossibility on rankings survives any constitutional component, including a failed guarantee.

<a id="implicit-phillibciviccommon_strict"></a>

### Strict · `Civic.common_strict`

[Original proof](../PhilLib/Politics/Liberties.lean#L45) · [Diagram](Graph.html#PhilLib.Civic.common_strict) · [Attribution](Derivations.md#origin-phillibciviccommon_strict)

**Model choice**  [`Civic.Common`](../PhilLib/Politics/Liberties.lean#L42) · **Carrier**  `Bool → Bool → Prop`

A shared reason always gives each citizen one. Strictness uses at least two possible reasons so that the individual witnesses may diverge.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L720) · With only one available reason, individual witnesses guarantee a common one.

<a id="implicit-phillibcivicdecisive_independent"></a>

### Independent · `Civic.decisive_independent`

[Original proof](../PhilLib/Politics/Liberties.lean#L75) · [Diagram](Graph.html#PhilLib.Civic.decisive_independent) · [Attribution](Derivations.md#origin-phillibcivicdecisive_independent)

**Model choice**  [`Civic.Polity`](../PhilLib/Politics/Liberties.lean#L69) · **Carrier**  `PhilLib.Civic.Polity`

Ranking and constitutional assignment are independent coordinates. Coupling the basic guarantee to a particular decisiveness rule would restrict the four combinations.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L725) · The impossibility on rankings survives any constitutional component, including a failed guarantee.

<a id="implicit-phillibcivicequal_strict"></a>

### Strict · `Civic.equal_strict`

[Original proof](../PhilLib/Politics/Liberties.lean#L33) · [Diagram](Graph.html#PhilLib.Civic.equal_strict) · [Attribution](Derivations.md#origin-phillibcivicscheme_iff)

**Definition**  [`Civic.Scheme`](../PhilLib/Politics/Liberties.lean#L19) · **Carrier**  `C → L → Prop`

Equal assignment permits universal denial. A witness citizen and required liberty are needed to turn that denial into a breach.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L706) · Empty citizenship makes all schemes satisfy even nonempty basic lists.

<a id="implicit-phillibcivicpairwise_strict"></a>

### Strict · `Civic.pairwise_strict`

[Original proof](../PhilLib/Politics/Liberties.lean#L60) · [Diagram](Graph.html#PhilLib.Civic.pairwise_strict) · [Attribution](Derivations.md#origin-phillibciviccommon_strict)

**Model choice**  [`Civic.Common`](../PhilLib/Politics/Liberties.lean#L42) · **Carrier**  `Fin 3 → Fin 3 → Prop`

The separating family omits a different reason for each of three people. For two citizens their mutual intersection is already a common ground.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L712) · With two citizens one pair already tests common support.

<a id="implicit-phillibcivicscheme_iff"></a>

### Equivalent · `Civic.scheme_iff`

[Original proof](../PhilLib/Politics/Liberties.lean#L23) · [Diagram](Graph.html#PhilLib.Civic.scheme_iff) · [Attribution](Derivations.md#origin-phillibcivicscheme_iff)

**Definition**  [`Civic.Equal`](../PhilLib/Politics/Liberties.lean#L16) · **Carrier**  `C → L → Prop`

One citizen supplies a representative package for the proof. Even without citizens a common package can be chosen by taking the basic list itself.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L706) · Empty citizenship makes all schemes satisfy even nonempty basic lists.

<a id="implicit-phillibfairnessblocked_strict"></a>

### Strict · `Fairness.blocked_strict`

[Original proof](../PhilLib/Politics/Distribution.lean#L37) · [Diagram](Graph.html#PhilLib.Fairness.blocked_strict) · [Attribution](Derivations.md#origin-phillibfairnesseligible_iff)

**Definition**  [`Fairness.Beats`](../PhilLib/Politics/Distribution.lean#L23) · **Carrier**  `PhilLib.Fairness.Scheme × PhilLib.Fairness.Scheme`

The first clause already rewards liberty against its loss. The winning scheme need not pass the opportunity test in this branch.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L648) · Liberty alone suffices against its loss even if opportunity also fails on the winning side.

<a id="implicit-phillibfairnessconversion_strict"></a>

### Strict · `Fairness.conversion_strict`

[Original proof](../PhilLib/Politics/Distribution.lean#L126) · [Diagram](Graph.html#PhilLib.Fairness.conversion_strict) · [Attribution](Derivations.md#origin-phillibfairnesscurrency_iff)

**Model choice**  [`Fairness.Conversion`](../PhilLib/Politics/Distribution.lean#L99) · **Carrier**  `PhilLib.Fairness.Conversion`

Identical conversion rules can collapse distinct incomes. Testing all allocations matters for inferring global schedule agreement, even before injectivity.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L661) · Restricting feasible allocations to a small range leaves schedules unidentified outside it.

<a id="implicit-phillibfairnesscurrencies_independent"></a>

### Independent · `Fairness.currencies_independent`

[Original proof](../PhilLib/Politics/Distribution.lean#L120) · [Diagram](Graph.html#PhilLib.Fairness.currencies_independent) · [Attribution](Derivations.md#origin-phillibfairnesscurrency_iff)

**Definition**  [`Fairness.Same`](../PhilLib/Politics/Distribution.lean#L102) · **Carrier**  `PhilLib.Distribution.Allocation`

Different slopes shift the equality locus. All four patterns rely on the available allocations, including zero where the two equalities coincide.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L661) · Restricting feasible allocations to a small range leaves schedules unidentified outside it.

<a id="implicit-phillibfairnesscurrency_iff"></a>

### Equivalent · `Fairness.currency_iff`

[Original proof](../PhilLib/Politics/Distribution.lean#L106) · [Diagram](Graph.html#PhilLib.Fairness.currency_iff) · [Attribution](Derivations.md#origin-phillibfairnesscurrency_iff)

**Model choice**  [`Fairness.Conversion`](../PhilLib/Politics/Distribution.lean#L99) · **Carrier**  `PhilLib.Fairness.Conversion`

Diagonal pairs test cross-person agreement and other pairs test injectivity. If feasible incomes are bounded, equality on feasible pairs identifies less.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L661) · Restricting feasible allocations to a small range leaves schedules unidentified outside it.

<a id="implicit-phillibfairnessequality_conflict"></a>

### Conflict · `Fairness.equality_conflict`

[Original proof](../PhilLib/Politics/Distribution.lean#L87) · [Diagram](Graph.html#PhilLib.Fairness.equality_conflict) · [Attribution](Derivations.md#origin-phillibfairnesstotal_reversal)

**Model choice**  [`Fairness.improved`](../PhilLib/Politics/Distribution.lean#L83) · **Carrier**  `PhilLib.Fairness.Scheme`

The unequal alternative strictly lifts the floor in this menu. A higher total with an unchanged floor can leave an equal allocation unbeaten.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L653) · At a tied minimum the equal option remains selectable beside an unequal one.

<a id="implicit-phillibfairnesstotal_reversal"></a>

### Reversal · `Fairness.total_reversal`

[Original proof](../PhilLib/Politics/Distribution.lean#L74) · [Diagram](Graph.html#PhilLib.Fairness.total_reversal) · [Attribution](Derivations.md#origin-phillibfairnesstotal_reversal)

**Definition**  [`Fairness.Beats`](../PhilLib/Politics/Distribution.lean#L23) · **Carrier**  `PhilLib.Fairness.Scheme`

The supplied reversal operates inside eligibility through the minimum. A priority violation gives another route to reversal, while a floor tie alone yields no strict comparison.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L648) · Liberty alone suffices against its loss even if opportunity also fails on the winning side.
- [Lean test](../PhilLibTest/HiddenPractice.lean#L653) · At a tied minimum the equal option remains selectable beside an unequal one.

<a id="implicit-phillibtitleagreement_iff_unique"></a>

### Equivalent · `Title.agreement_iff_unique`

[Original proof](../PhilLib/Politics/Rectification.lean#L45) · [Diagram](Graph.html#PhilLib.Title.agreement_iff_unique) · [Attribution](Derivations.md#origin-phillibtitlesecure_implies_possible)

**Structure field**  [`Title.Inquiry`](../PhilLib/Politics/Rectification.lean#L20) · **Carrier**  `PhilLib.Title.Inquiry P`

The field ensuring a viable history prevents vacuous agreement about holders from coexisting with empty existential support. The actual defect plays no role here.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L688) · Without a viable alternative the universal title test and agreement on holders hold vacuously.

<a id="implicit-phillibtitleconsent_strict"></a>

### Strict · `Title.consent_strict`

[Original proof](../PhilLib/Politics/Entitlement.lean#L91) · [Diagram](Graph.html#PhilLib.Title.consent_strict) · [Attribution](Derivations.md#origin-phillibtitleconsent_strict)

**Structure field**  [`Title.Transfer`](../PhilLib/Politics/Entitlement.lean#L18) · **Carrier**  `PhilLib.Title.History Bool`

Local licensing is only one component of a valid path. Holding both endpoints and the origin fixed while revoking permission also defeats validity.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L675) · Even with a sound origin and a fixed final holder, changing only the license defeats title.

<a id="implicit-phillibtitleendpoint_conflict"></a>

### Conflict · `Title.endpoint_conflict`

[Original proof](../PhilLib/Politics/Entitlement.lean#L120) · [Diagram](Graph.html#PhilLib.Title.endpoint_conflict) · [Attribution](Derivations.md#origin-phillibtitleconsent_strict)

**Structure field**  [`Title.History`](../PhilLib/Politics/Entitlement.lean#L24) · **Carrier**  `PhilLib.Title.History P → Prop`

The population allows the same final holder under different origins. Even fixing a valid origin leaves the license coordinate free to change validity.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L675) · Even with a sound origin and a fixed final holder, changing only the license defeats title.

<a id="implicit-phillibtitleno_cure"></a>

### Implies · `Title.no_cure`

[Original proof](../PhilLib/Politics/Entitlement.lean#L112) · [Diagram](Graph.html#PhilLib.Title.no_cure) · [Attribution](Derivations.md#origin-phillibtitleconsent_strict)

**Definition**  [`Title.Entitled`](../PhilLib/Politics/Entitlement.lean#L40) · **Carrier**  `PhilLib.Title.History P`

An appended transfer can only continue an existing title. Fresh acquisition creates a different record and can reach the same endpoint.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L683) · Resetting title by fresh acquisition at the same endpoint escapes the restriction to appends.

<a id="implicit-phillibtitlepath_iff"></a>

### Equivalent · `Title.path_iff`

[Original proof](../PhilLib/Politics/Entitlement.lean#L55) · [Diagram](Graph.html#PhilLib.Title.path_iff) · [Attribution](Derivations.md#origin-phillibtitleinitial)

**Definition**  [`Title.Chain`](../PhilLib/Politics/Entitlement.lean#L35) · **Carrier**  `P`

The path test requires a linked sequence with every step licensed as well as a good start. Dropping a license leaves the endpoint calculation unchanged.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L675) · Even with a sound origin and a fixed final holder, changing only the license defeats title.

<a id="implicit-phillibtitleresale_no_cure"></a>

### Implies · `Title.resale_no_cure`

[Original proof](../PhilLib/Politics/Rectification.lean#L83) · [Diagram](Graph.html#PhilLib.Title.resale_no_cure) · [Attribution](Derivations.md#origin-phillibtitlesecure_implies_possible)

**Definition**  [`Title.Entitled`](../PhilLib/Politics/Entitlement.lean#L40) · **Carrier**  `PhilLib.Title.History P`

Ordinary sales preserve every earlier step. Replacing the record through an independent acquisition would change the persistence question.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L683) · Resetting title by fresh acquisition at the same endpoint escapes the restriction to appends.

**Dependency path**  `Title.resale_no_cure` → `Title.Valid` → `Title.Entitled`

<a id="implicit-phillibtitlesecure_implies_possible"></a>

### Implies · `Title.secure_implies_possible`

[Original proof](../PhilLib/Politics/Rectification.lean#L39) · [Diagram](Graph.html#PhilLib.Title.secure_implies_possible) · [Attribution](Derivations.md#origin-phillibtitlesecure_implies_possible)

**Structure field**  [`Title.Inquiry`](../PhilLib/Politics/Rectification.lean#L20) · **Carrier**  `P`

Viability supplies a valid witness for the existential conclusion. Without it the universal premise may be true of everyone while nobody has possible title.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L688) · Without a viable alternative the universal title test and agreement on holders hold vacuously.

<a id="implicit-phillibtitlesecure_strict"></a>

### Strict · `Title.secure_strict`

[Original proof](../PhilLib/Politics/Rectification.lean#L61) · [Diagram](Graph.html#PhilLib.Title.secure_strict) · [Attribution](Derivations.md#origin-phillibtitlesecure_implies_possible)

**Model choice**  [`Title.Possible`](../PhilLib/Politics/Rectification.lean#L27) · **Carrier**  `PhilLib.Title.Inquiry Bool`

The Bool carrier allows two different owners to remain possible. With only one potential owner broadening the set of histories preserves agreement.

- [Lean test](../PhilLibTest/HiddenPractice.lean#L696) · With only one possible holder, broadening an inquiry cannot separate the two tests.

<a id="area-religion"></a>

## Religion

<a id="implicit-phillibcosmologicalearlier_founded"></a>

### Implies · `Cosmological.earlier_founded`

[Original proof](../PhilLib/Religion/Cosmological.lean#L74) · [Diagram](Graph.html#PhilLib.Cosmological.earlier_founded) · [Attribution](Derivations.md#origin-phillibcosmologicalearlier_founded)

**Structure field**  [`Cosmological.Account`](../PhilLib/Religion/Cosmological.lean#L19) · **Carrier**  `PhilLib.Cosmological.Account D`

Strictly earlier natural dates suffice for well-founded explanation. Allowing equal dates permits an infinite regress, although a particular tied relation can still be well-founded.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L946) · Allowing simultaneous explanations admits an infinite descending explanatory sequence.

<a id="implicit-phillibcosmologicalpsr_iff"></a>

### Equivalent · `Cosmological.psr_iff`

[Original proof](../PhilLib/Religion/Cosmological.lean#L40) · [Diagram](Graph.html#PhilLib.Cosmological.psr_iff) · [Attribution](Derivations.md#origin-phillibcosmologicalpsr_iff)

**Definition**  [`Cosmological.Root`](../PhilLib/Religion/Cosmological.lean#L30) · **Carrier**  `PhilLib.Cosmological.Account D`

A root simply lacks any explainer. Classically, excluding contingent roots recovers an explainer for each contingent item without guaranteeing any roots.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L934) · Allowing self-explanation gives PSR with universal contingency but no root.

<a id="implicit-phillibcosmologicalregress_trilemma"></a>

### Trilemma · `Cosmological.regress_trilemma`

[Original proof](../PhilLib/Religion/Cosmological.lean#L97) · [Diagram](Graph.html#PhilLib.Cosmological.regress_trilemma) · [Attribution](Derivations.md#origin-phillibcosmologicalearlier_founded)

**Model choice**  [`Cosmological.regress`](../PhilLib/Religion/Cosmological.lean#L93) · **Carrier**  `PhilLib.Cosmological.Account Nat`

Well-foundedness supplies a root on a nonempty domain, while universal contingency and PSR jointly forbid one.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L934) · Allowing self-explanation gives PSR with universal contingency but no root.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L940) · Without any items even the full regress package holds vacuously.

<a id="implicit-phillibcosmologicaltemporal_strict"></a>

### Strict · `Cosmological.temporal_strict`

[Original proof](../PhilLib/Religion/Cosmological.lean#L85) · [Diagram](Graph.html#PhilLib.Cosmological.temporal_strict) · [Attribution](Derivations.md#origin-phillibcosmologicalearlier_founded)

**Model choice**  [`Cosmological.chain`](../PhilLib/Religion/Cosmological.lean#L80) · **Carrier**  `PhilLib.Cosmological.Account Nat`

Well-foundedness concerns explanatory order alone. Independent dates may tie even on strict explanatory edges.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L946) · Allowing simultaneous explanations admits an infinite descending explanatory sequence.

<a id="implicit-phillibdesignevidence_iff"></a>

### Equivalent · `Design.evidence_iff`

[Original proof](../PhilLib/Religion/Design.lean#L73) · [Diagram](Graph.html#PhilLib.Design.evidence_iff) · [Attribution](Derivations.md#origin-phillibdesignevidence_iff)

**Definition**  [`Design.table`](../PhilLib/Religion/Design.lean#L67) · **Carrier**  `PhilLib.Design.Contest`

The pooled rival must constitute the entire complement in the count table. Its likelihood comparison then tracks a change from the prior.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L961) · Replicating the first rival reverses pooled confirmation without changing either ranking.

<a id="implicit-phillibdesignprior_matters"></a>

### Separates · `Design.prior_matters`

[Original proof](../PhilLib/Religion/Design.lean#L87) · [Diagram](Graph.html#PhilLib.Design.prior_matters) · [Attribution](Derivations.md#origin-phillibdesignevidence_iff)

**Model choice**  [`Design.Each`](../PhilLib/Religion/Design.lean#L60) · **Carrier**  `PhilLib.Design.Contest`

A likelihood advantage over each rival guarantees an increase but can leave the posterior below half when design has a small prior.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L969) · With equal prior mass on design and its complement, beating both rivals suffices for a majority.

<a id="implicit-phillibdesignrivals_strict"></a>

### Strict · `Design.rivals_strict`

[Original proof](../PhilLib/Religion/Design.lean#L78) · [Diagram](Graph.html#PhilLib.Design.rivals_strict) · [Attribution](Derivations.md#origin-phillibdesignevidence_iff)

**Model choice**  [`Design.pool`](../PhilLib/Religion/Design.lean#L21) · **Carrier**  `PhilLib.Design.Contest`

Pooling weights each rival by its case count. Changing those counts can reverse the aggregate verdict without altering either likelihood.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L961) · Replicating the first rival reverses pooled confirmation without changing either ranking.

<a id="implicit-phillibevilagainst_iff"></a>

### Equivalent · `Evil.against_iff`

[Original proof](../PhilLib/Religion/Evil.lean#L126) · [Diagram](Graph.html#PhilLib.Evil.against_iff) · [Attribution](Derivations.md#origin-phillibevilagainst_iff)

**Definition**  [`Evil.Against`](../PhilLib/Religion/Evil.lean#L123) · **Carrier**  `PhilLib.Confirmation.Table`

Comparing likelihoods against the entire complement encodes a posterior decrease on a count table with positive marginals.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L977) · Two adverse tables with positive joint support differ on posterior majority.

<a id="implicit-phillibevilattributes_iff"></a>

### Equivalent · `Evil.attributes_iff`

[Original proof](../PhilLib/Religion/Evil.lean#L54) · [Diagram](Graph.html#PhilLib.Evil.attributes_iff) · [Attribution](Derivations.md#origin-phillibevilobstacle)

**Definition**  [`Evil.Attributes`](../PhilLib/Religion/Evil.lean#L36) · **Carrier**  `PhilLib.Evil.Situation E`

Full power is retained on both sides, though the exclusion of gratuitous evil only uses power over actual occurrences.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L999) · Power restricted to actual occurrences still suffices for the contradiction.

<a id="implicit-phillibevilboth_against"></a>

### Implies · `Evil.both_against`

[Original proof](../PhilLib/Religion/Indifference.lean#L41) · [Diagram](Graph.html#PhilLib.Evil.both_against) · [Attribution](Derivations.md#origin-phillibevilpooled_iff)

**Definition**  [`Evil.BothRivals`](../PhilLib/Religion/Indifference.lean#L32) · **Carrier**  `PhilLib.Evil.Alternatives`

Two strict advantages add, but a neutral residual and one strict advantage already suffice.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L985) · A tied residual rival leaves a specific advantage intact without two strict advantages.

<a id="implicit-phillibevilcompatible"></a>

### Compatible · `Evil.compatible`

[Original proof](../PhilLib/Religion/Evil.lean#L70) · [Diagram](Graph.html#PhilLib.Evil.compatible) · [Attribution](Derivations.md#origin-phillibevilobstacle)

**Model choice**  [`Evil.single`](../PhilLib/Religion/Evil.lean#L65) · **Carrier**  `PhilLib.Evil.Situation Unit`

The compatibility witness stipulates a sufficient reason for an occurring evil. Occurrence alone does not deny such a reason.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1005) · Changing only the reason preserves knowledge, ability and occurrence but defeats goodness.

<a id="implicit-phillibevilexclusion_strict"></a>

### Strict · `Evil.exclusion_strict`

[Original proof](../PhilLib/Religion/Evil.lean#L138) · [Diagram](Graph.html#PhilLib.Evil.exclusion_strict) · [Attribution](Derivations.md#origin-phillibevilagainst_iff)

**Model choice**  [`Evil.Excluded`](../PhilLib/Religion/Evil.lean#L120) · **Carrier**  `PhilLib.Confirmation.Table`

Zero joint count forces an adverse comparison because hypothesis and evidence remain possible. A positive count can also lower the posterior.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L977) · Two adverse tables with positive joint support differ on posterior majority.

<a id="implicit-phillibevilgratuitous_conflict"></a>

### Conflict · `Evil.gratuitous_conflict`

[Original proof](../PhilLib/Religion/Evil.lean#L76) · [Diagram](Graph.html#PhilLib.Evil.gratuitous_conflict) · [Attribution](Derivations.md#origin-phillibevilobstacle)

**Definition**  [`Evil.Gratuitous`](../PhilLib/Religion/Evil.lean#L39) · **Carrier**  `PhilLib.Evil.Situation Unit`

One occurrence without a reason contradicts the policy once knowledge and preventability hold there, regardless of other events.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L999) · Power restricted to actual occurrences still suffices for the contradiction.

<a id="implicit-phillibevilmajority_compatible"></a>

### Compatible · `Evil.majority_compatible`

[Original proof](../PhilLib/Religion/Evil.lean#L153) · [Diagram](Graph.html#PhilLib.Evil.majority_compatible) · [Attribution](Derivations.md#origin-phillibevilagainst_iff)

**Model choice**  [`Evil.Against`](../PhilLib/Religion/Evil.lean#L123) · **Carrier**  `PhilLib.Confirmation.Table`

A sufficiently favorable prior leaves a posterior majority after a decrease. Equal prior masses would preclude this combination.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L977) · Two adverse tables with positive joint support differ on posterior majority.

<a id="implicit-phillibevilminimal"></a>

### MinimalConflict · `Evil.minimal`

[Original proof](../PhilLib/Religion/Evil.lean#L107) · [Diagram](Graph.html#PhilLib.Evil.minimal) · [Attribution](Derivations.md#origin-phillibevilremoval)

**Model choice**  [`Evil.clause`](../PhilLib/Religion/Evil.lean#L86) · **Carrier**  `PhilLib.Evil.Situation Unit`

The four deletion witnesses keep an occurrence fixed. On this one-event domain power over occurrences already amounts to full power. The weaker local condition matters on larger domains.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1005) · Changing only the reason preserves knowledge, ability and occurrence but defeats goodness.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L999) · Power restricted to actual occurrences still suffices for the contradiction.

<a id="implicit-phillibevilobstacle"></a>

### Implies · `Evil.obstacle`

[Original proof](../PhilLib/Religion/Evil.lean#L43) · [Diagram](Graph.html#PhilLib.Evil.obstacle) · [Attribution](Derivations.md#origin-phillibevilobstacle)

**Definition**  [`Evil.Good`](../PhilLib/Religion/Evil.lean#L32) · **Carrier**  `PhilLib.Evil.Situation E`

The local policy constrains only known and preventable occurrences. A reasonless occurrence must escape at least one of these checks.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L999) · Power restricted to actual occurrences still suffices for the contradiction.

<a id="implicit-phillibevilpooled_iff"></a>

### Equivalent · `Evil.pooled_iff`

[Original proof](../PhilLib/Religion/Indifference.lean#L35) · [Diagram](Graph.html#PhilLib.Evil.pooled_iff) · [Attribution](Derivations.md#origin-phillibevilpooled_iff)

**Definition**  [`Evil.pooled`](../PhilLib/Religion/Indifference.lean#L25) · **Carrier**  `PhilLib.Evil.Alternatives`

Combining the indifferent and residual blocks defines the complement. The adverse comparison weights them by their counts.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L985) · A tied residual rival leaves a specific advantage intact without two strict advantages.

<a id="implicit-phillibevilrival_independent"></a>

### Independent · `Evil.rival_independent`

[Original proof](../PhilLib/Religion/Indifference.lean#L82) · [Diagram](Graph.html#PhilLib.Evil.rival_independent) · [Attribution](Derivations.md#origin-phillibevilcontest_iff)

**Model choice**  [`Evil.contest`](../PhilLib/Religion/Indifference.lean#L68) · **Carrier**  `PhilLib.Evil.Alternatives`

A sufficiently influential residual block can reverse the specific comparison. Fixing it at neutrality removes this independence.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L985) · A tied residual rival leaves a specific advantage intact without two strict advantages.

<a id="implicit-phillibontologicalactual_iff_b"></a>

### Equivalent · `Ontological.actual_iff_B`

[Original proof](../PhilLib/Religion/Ontological.lean#L41) · [Diagram](Graph.html#PhilLib.Ontological.actual_iff_B) · [Attribution](Derivations.md#origin-phillibontologicalactual_iff_symmetric)

**Definition**  [`Ontological.ToActual`](../PhilLib/Religion/Ontological.lean#L21) · **Carrier**  `PhilLib.Relation W`

The equivalence compares validity for all propositions. Successor tests already force symmetry, which yields B even for singleton propositions.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1045) · Testing just successor predicates forces B for arbitrary propositions.

<a id="implicit-phillibontologicalactual_iff_symmetric"></a>

### Equivalent · `Ontological.actual_iff_symmetric`

[Original proof](../PhilLib/Religion/Ontological.lean#L28) · [Diagram](Graph.html#PhilLib.Ontological.actual_iff_symmetric) · [Attribution](Derivations.md#origin-phillibontologicalactual_iff_symmetric)

**Definition**  [`Ontological.ToActual`](../PhilLib/Religion/Ontological.lean#L21) · **Carrier**  `PhilLib.Relation W`

The full schema can test the successor set of each possible witness, forcing an edge back to actuality.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1045) · Testing just successor predicates forces B for arbitrary propositions.

<a id="implicit-phillibontologicalnecessary_iff_euclidean"></a>

### Equivalent · `Ontological.necessary_iff_euclidean`

[Original proof](../PhilLib/Religion/Ontological.lean#L35) · [Diagram](Graph.html#PhilLib.Ontological.necessary_iff_euclidean) · [Attribution](Derivations.md#origin-phillibontologicalactual_iff_symmetric)

**Definition**  [`Ontological.ToNecessary`](../PhilLib/Religion/Ontological.lean#L24) · **Carrier**  `PhilLib.Relation W`

Applying the schema to successor sets forces edges between co-successors. A single favored proposition need not detect a missing edge.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1051) · Testing just successor predicates forces axiom 5 without assuming seriality.

<a id="implicit-phillibontologicalnecessary_iff_five"></a>

### Equivalent · `Ontological.necessary_iff_five`

[Original proof](../PhilLib/Religion/Ontological.lean#L45) · [Diagram](Graph.html#PhilLib.Ontological.necessary_iff_five) · [Attribution](Derivations.md#origin-phillibontologicalactual_iff_symmetric)

**Definition**  [`Ontological.ToNecessary`](../PhilLib/Religion/Ontological.lean#L24) · **Carrier**  `PhilLib.Relation W`

The two schemas recover the same co-successor relation using different test predicates. Seriality is unnecessary.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1051) · Testing just successor predicates forces axiom 5 without assuming seriality.

<a id="implicit-phillibontologicalschemas_independent"></a>

### Independent · `Ontological.schemas_independent`

[Original proof](../PhilLib/Religion/Ontological.lean#L50) · [Diagram](Graph.html#PhilLib.Ontological.schemas_independent) · [Attribution](Derivations.md#origin-phillibontologicalactual_iff_symmetric)

**Model choice**  [`Ontological.ToNecessary`](../PhilLib/Religion/Ontological.lean#L24) · **Carrier**  `PhilLib.Relation Bool`

Serial frames allow both asymmetric sinks and irreflexive cycles. Reflexivity would make the necessity schema imply the actuality schema.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1057) · Requiring reflexivity eliminates one of the two separating possibilities.

<a id="implicit-phillibontologicaltwo_world_trilemma"></a>

### Trilemma · `Ontological.two_world_trilemma`

[Original proof](../PhilLib/Religion/Ontological.lean#L168) · [Diagram](Graph.html#PhilLib.Ontological.two_world_trilemma) · [Attribution](Derivations.md#origin-phillibontologicalpremises_conflict)

**Model choice**  [`Ontological.universal`](../PhilLib/Religion/Ontological.lean#L154) · **Carrier**  `PhilLib.Intension Bool`

Local stability propagates a positive witness to every accessible rival on the universal frame. Directed accessibility alone can leave a negative rival.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1062) · Even reflexivity and transitivity allow both possibilities under local stability.

<a id="implicit-phillibpreventioncost_iff"></a>

### Equivalent · `Prevention.cost_iff`

[Original proof](../PhilLib/Religion/Prevention.lean#L44) · [Diagram](Graph.html#PhilLib.Prevention.cost_iff) · [Attribution](Derivations.md#origin-phillibpreventioncost_iff)

**Definition**  [`Prevention.Costly`](../PhilLib/Religion/Prevention.lean#L28) · **Carrier**  `E`

Every available intervention must incur at least one cost. With no intervention the universal is vacuous and no free option exists.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1015) · An empty menu counts as costly and supplies a reason despite lack of power.

<a id="implicit-phillibpreventiongratuitous_iff"></a>

### Equivalent · `Prevention.gratuitous_iff`

[Original proof](../PhilLib/Religion/Prevention.lean#L55) · [Diagram](Graph.html#PhilLib.Prevention.gratuitous_iff) · [Attribution](Derivations.md#origin-phillibpreventioncost_iff)

**Definition**  [`Prevention.situation`](../PhilLib/Religion/Prevention.lean#L40) · **Carrier**  `PhilLib.Prevention.Menu E A`

The interpretation counts universal cost as a reason, so a gratuitous occurrence entails an available intervention escaping both costs.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1015) · An empty menu counts as costly and supplies a reason despite lack of power.

<a id="implicit-phillibpreventionknowledge_good"></a>

### Implies · `Prevention.knowledge_good`

[Original proof](../PhilLib/Religion/Prevention.lean#L67) · [Diagram](Graph.html#PhilLib.Prevention.knowledge_good) · [Attribution](Derivations.md#origin-phillibpreventioncost_iff)

**Definition**  [`Prevention.situation`](../PhilLib/Religion/Prevention.lean#L40) · **Carrier**  `PhilLib.Prevention.Menu E A`

The witness to freedom already supplies preventability. Knowledge and the local policy suffice without universal power.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1015) · An empty menu counts as costly and supplies a reason despite lack of power.
- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1023) · Unknown occurrence and a free remedy are compatible with the conditional goodness rule.

<a id="implicit-phillibpreventionuniform_strict"></a>

### Strict · `Prevention.uniform_strict`

[Original proof](../PhilLib/Religion/Prevention.lean#L80) · [Diagram](Graph.html#PhilLib.Prevention.uniform_strict) · [Attribution](Derivations.md#origin-phillibpreventionuniform_strict)

**Model choice**  [`Prevention.crossed`](../PhilLib/Religion/Prevention.lean#L76) · **Carrier**  `PhilLib.Prevention.Menu Unit Bool`

A menu may trade one kind of cost for another across actions. With a sole available option the cost type can be chosen uniformly.

- [Lean test](../PhilLibTest/HiddenMeaning.lean#L1031) · Removing one available intervention from the crossed menu restores a uniform loss.

<a id="area-science"></a>

## Science

<a id="implicit-phillibabductionbad_winner"></a>

### Separates · `Abduction.bad_winner`

[Original proof](../PhilLib/Science/Abduction.lean#L108) · [Diagram](Graph.html#PhilLib.Abduction.bad_winner) · [Attribution](Derivations.md#origin-phillibabductionboth_fit)

**Model choice**  [`Abduction.contest`](../PhilLib/Science/Abduction.lean#L75) · **Carrier**  `PhilLib.Abduction.Pool Bool (Option Bool) Bool`

Unconstrained merit can reward a claim about the hidden coordinate at any finite threshold. Both rival theories already fit every observable answer.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L635) · Raising the cutoff cannot guarantee truth if merit is unrestricted, while zero never screens a winner.

<a id="implicit-phillibabductionthreshold_strict"></a>

### Strict · `Abduction.threshold_strict`

[Original proof](../PhilLib/Science/Abduction.lean#L100) · [Diagram](Graph.html#PhilLib.Abduction.threshold_strict) · [Attribution](Derivations.md#origin-phillibabductionboth_fit)

**Definition**  [`Abduction.Accept`](../PhilLib/Science/Abduction.lean#L36) · **Carrier**  `Bool → Nat`

A fixed absolute cutoff distinguishes equal relative rankings at different score levels. At zero it imposes no extra demand on a winner.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L635) · Raising the cutoff cannot guarantee truth if merit is unrestricted, while zero never screens a winner.

<a id="implicit-phillibabductionunique_iff"></a>

### Equivalent · `Abduction.unique_iff`

[Original proof](../PhilLib/Science/Abduction.lean#L48) · [Diagram](Graph.html#PhilLib.Abduction.unique_iff) · [Attribution](Derivations.md#origin-phillibabductionwins_best)

**Definition**  [`Abduction.Best`](../PhilLib/Science/Abduction.lean#L28) · **Carrier**  `H`

Natural merits are totally ordered. Any live rival that prevents strict victory over a best candidate must tie and hence count as another best candidate.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L627) · Equal merit leaves both rivals best and neither a winner.

<a id="implicit-phillibabductionwins_best"></a>

### Implies · `Abduction.wins_best`

[Original proof](../PhilLib/Science/Abduction.lean#L40) · [Diagram](Graph.html#PhilLib.Abduction.wins_best) · [Attribution](Derivations.md#origin-phillibabductionwins_best)

**Definition**  [`Abduction.Wins`](../PhilLib/Science/Abduction.lean#L32) · **Carrier**  `H`

The winner must be live and strictly outrank every distinct live competitor. Weak bestness allows a live competitor with exactly the same score.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L627) · Equal merit leaves both rivals best and neither a winner.

<a id="implicit-phillibconfirmationbayes_likelihood"></a>

### Equivalent · `Confirmation.bayes_likelihood`

[Original proof](../PhilLib/Science/Confirmation.lean#L56) · [Diagram](Graph.html#PhilLib.Confirmation.bayes_likelihood) · [Attribution](Derivations.md#origin-phillibconfirmationraises_iff)

**Structure field**  [`Confirmation.Table`](../PhilLib/Science/Confirmation.lean#L16) · **Carrier**  `PhilLib.Confirmation.Table`

Both rules use one exhaustive two-row table and compare the same evidence. Unequal prior masses with equal conditional frequencies leave both tests neutral.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L677) · The evidence has equal likelihood under unequal priors. Weak comparisons would favor both rows.

<a id="implicit-phillibconfirmationcomplement_conflict"></a>

### Conflict · `Confirmation.complement_conflict`

[Original proof](../PhilLib/Science/Confirmation.lean#L89) · [Diagram](Graph.html#PhilLib.Confirmation.complement_conflict) · [Attribution](Derivations.md#origin-phillibconfirmationcomplement_conflict)

**Definition**  [`Confirmation.complement`](../PhilLib/Science/Confirmation.lean#L85) · **Carrier**  `PhilLib.Confirmation.Table`

Swapping the exhaustive rows reverses the sign of strict association. If equality counted as support, a neutral table could support both sides.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L677) · The evidence has equal likelihood under unequal priors. Weak comparisons would favor both rows.

<a id="implicit-phillibconfirmationfavors_iff"></a>

### Equivalent · `Confirmation.favors_iff`

[Original proof](../PhilLib/Science/Confirmation.lean#L49) · [Diagram](Graph.html#PhilLib.Confirmation.favors_iff) · [Attribution](Derivations.md#origin-phillibconfirmationraises_iff)

**Definition**  [`Confirmation.Favors`](../PhilLib/Science/Confirmation.lean#L30) · **Carrier**  `PhilLib.Confirmation.Table`

The rival likelihood uses the entire complementary row. Equal likelihoods leave neither row favored, independently of the larger hypothesis count.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L677) · The evidence has equal likelihood under unequal priors. Weak comparisons would favor both rows.

<a id="implicit-phillibconfirmationprediction_strict"></a>

### Strict · `Confirmation.prediction_strict`

[Original proof](../PhilLib/Science/Confirmation.lean#L60) · [Diagram](Graph.html#PhilLib.Confirmation.prediction_strict) · [Attribution](Derivations.md#origin-phillibconfirmationprediction_strict)

**Definition**  [`Confirmation.Predicts`](../PhilLib/Science/Confirmation.lean#L39) · **Carrier**  `PhilLib.Confirmation.Table`

Entailment requires a live chance of evidence failure elsewhere to guarantee confirmation. Evidence certain under both rows is neutral.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L686) · An entailed but certain observation has no confirmatory force.

<a id="implicit-phillibconfirmationprobability_independent"></a>

### Independent · `Confirmation.probability_independent`

[Original proof](../PhilLib/Science/Confirmation.lean#L77) · [Diagram](Graph.html#PhilLib.Confirmation.probability_independent) · [Attribution](Derivations.md#origin-phillibconfirmationprediction_strict)

**Definition**  [`Confirmation.Probable`](../PhilLib/Science/Confirmation.lean#L36) · **Carrier**  `PhilLib.Confirmation.Table`

The majority test depends on prior mass as well as association. A large hypothesis row can remain probable with no increase at all.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L677) · The evidence has equal likelihood under unequal priors. Weak comparisons would favor both rows.

<a id="implicit-phillibconfirmationraises_iff"></a>

### Equivalent · `Confirmation.raises_iff`

[Original proof](../PhilLib/Science/Confirmation.lean#L42) · [Diagram](Graph.html#PhilLib.Confirmation.raises_iff) · [Attribution](Derivations.md#origin-phillibconfirmationraises_iff)

**Definition**  [`Confirmation.Raises`](../PhilLib/Science/Confirmation.lean#L26) · **Carrier**  `PhilLib.Confirmation.Table`

Strict posterior increase cancels to a positive cross-product difference. Equality of the products gives neutrality even when the posterior exceeds one half.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L677) · The evidence has equal likelihood under unequal priors. Weak comparisons would favor both rows.

<a id="implicit-phillibexplanationdirection_iff"></a>

### Equivalent · `Explanation.direction_iff`

[Original proof](../PhilLib/Science/Explanation.lean#L123) · [Diagram](Graph.html#PhilLib.Explanation.direction_iff) · [Attribution](Derivations.md#origin-phillibexplanationrecords)

**Model choice**  [`Explanation.manipulation`](../PhilLib/Science/Explanation.lean#L113) · **Carrier**  `Bool`

The two orientations are assigned different response functions by construction. Their coincident observations cannot select which causal direction to use.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L712) · Keep the same natural record and vary whether an imposed value changes the response.

<a id="implicit-phillibexplanationdirection_strict"></a>

### Strict · `Explanation.direction_strict`

[Original proof](../PhilLib/Science/Explanation.lean#L98) · [Diagram](Graph.html#PhilLib.Explanation.direction_strict) · [Attribution](Derivations.md#origin-phillibexplanationpole_iff)

**Model choice**  [`Explanation.pole`](../PhilLib/Science/Explanation.lean#L80) · **Carrier**  `PhilLib.Explanation.Argument (Bool × Bool)`

The symmetric equation supports derivation both ways. Only the independent direction flag blocks the reverse reading from directed explanation.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L712) · Keep the same natural record and vary whether an imposed value changes the response.

<a id="implicit-phillibexplanationdn_iff"></a>

### Equivalent · `Explanation.dn_iff`

[Original proof](../PhilLib/Science/Explanation.lean#L56) · [Diagram](Graph.html#PhilLib.Explanation.dn_iff) · [Attribution](Derivations.md#origin-phillibexplanationtestability)

**Definition**  [`Explanation.DN`](../PhilLib/Science/Explanation.lean#L42) · **Carrier**  `PhilLib.Explanation.Argument W`

The specified derivation and necessity clauses already supply the test witness. Keeping derivability and actual truth alone allows a trivial untestable result.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L698) · Even sound, lawlike derivations of a constant truth can lack any contrasting test.

<a id="implicit-phillibexplanationfactive"></a>

### Implies · `Explanation.factive`

[Original proof](../PhilLib/Science/Explanation.lean#L63) · [Diagram](Graph.html#PhilLib.Explanation.factive) · [Attribution](Derivations.md#origin-phillibexplanationtestability)

**Definition**  [`Explanation.SoundPremises`](../PhilLib/Science/Explanation.lean#L39) · **Carrier**  `PhilLib.Explanation.Argument W`

Only derivation and actual premise truth produce factivity. Moving the designated world can falsify the result with all nonactual conditions intact.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L705) · Moving actuality off the law preserves derivability, necessity and testability but defeats factivity.

<a id="implicit-phillibexplanationintervention_iff"></a>

### Equivalent · `Explanation.intervention_iff`

[Original proof](../PhilLib/Science/Explanation.lean#L132) · [Diagram](Graph.html#PhilLib.Explanation.intervention_iff) · [Attribution](Derivations.md#origin-phillibexplanationrecords)

**Model choice**  [`Explanation.pole`](../PhilLib/Science/Explanation.lean#L80) · **Carrier**  `Bool`

The identification with intervention sensitivity fixes lawhood to true. With the same responding mechanism and lawhood denied the directed explanation fails.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L719) · A direct effect survives withdrawal of lawhood while directed explanation does not.

<a id="implicit-phillibexplanationlaw_strict"></a>

### Strict · `Explanation.law_strict`

[Original proof](../PhilLib/Science/Explanation.lean#L104) · [Diagram](Graph.html#PhilLib.Explanation.law_strict) · [Attribution](Derivations.md#origin-phillibexplanationpole_iff)

**Structure field**  [`Explanation.Argument`](../PhilLib/Science/Explanation.lean#L18) · **Carrier**  `PhilLib.Explanation.Argument (Bool × Bool)`

Derivation from true premises need not mark a premise as lawlike. Even granting lawhood can leave the distinct necessity condition unsatisfied.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L698) · Even sound, lawlike derivations of a constant truth can lack any contrasting test.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L719) · A direct effect survives withdrawal of lawhood while directed explanation does not.

<a id="implicit-phillibexplanationtestability"></a>

### Implies · `Explanation.testability`

[Original proof](../PhilLib/Science/Explanation.lean#L50) · [Diagram](Graph.html#PhilLib.Explanation.testability) · [Attribution](Derivations.md#origin-phillibexplanationtestability)

**Definition**  [`Explanation.Needed`](../PhilLib/Science/Explanation.lean#L31) · **Carrier**  `PhilLib.Explanation.Argument W`

The required initial-condition counterexample supplies a contrasting outcome against every deriving world. A constant result need not admit any such contrast.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L698) · Even sound, lawlike derivations of a constant truth can lack any contrasting test.

<a id="implicit-phillibfalsificationcounterinstance"></a>

### Equivalent · `Falsification.counterinstance`

[Original proof](../PhilLib/Science/Falsification.lean#L75) · [Diagram](Graph.html#PhilLib.Falsification.counterinstance) · [Attribution](Derivations.md#origin-phillibfalsificationcounterinstance)

**Definition**  [`Comparison.Equivalent`](../PhilLib/Logic/Comparison.lean#L20) · **Carrier**  `W → Prop`

The classical existential counterinstance may be outside the sample. Negating universality imposes no observational accessibility requirement.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L740) · A proper sample checks every constant predicate while missing an actual counterinstance to a varying one.

<a id="implicit-phillibfalsificationdisjunction"></a>

### Implies · `Falsification.disjunction`

[Original proof](../PhilLib/Science/Falsification.lean#L35) · [Diagram](Graph.html#PhilLib.Falsification.disjunction) · [Attribution](Derivations.md#origin-phillibfalsificationdisjunction)

**Structure field**  [`Falsification.Test`](../PhilLib/Science/Falsification.lean#L14) · **Carrier**  `PhilLib.Falsification.Test W I`

A failed consequence rules out the conjunction only because the test carries a derivation. An auxiliary alone can be responsible with the theory intact.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L728) · Exactly one broken auxiliary suffices for failure while the tested theory remains true.

<a id="implicit-phillibfalsificationexhaustiveness"></a>

### Equivalent · `Falsification.exhaustiveness`

[Original proof](../PhilLib/Science/Falsification.lean#L81) · [Diagram](Graph.html#PhilLib.Falsification.exhaustiveness) · [Attribution](Derivations.md#origin-phillibfalsificationcounterinstance)

**Definition**  [`Comparison.Equivalent`](../PhilLib/Logic/Comparison.lean#L20) · **Carrier**  `W → Prop`

Necessity uses the sampling predicate itself as a test. If only constant predicates are considered a proper nonempty sample suffices.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L740) · A proper sample checks every constant predicate while missing an actual counterinstance to a varying one.

<a id="implicit-phillibfalsificationisolate"></a>

### Implies · `Falsification.isolate`

[Original proof](../PhilLib/Science/Falsification.lean#L46) · [Diagram](Graph.html#PhilLib.Falsification.isolate) · [Attribution](Derivations.md#origin-phillibfalsificationdisjunction)

**Structure field**  [`Falsification.Test`](../PhilLib/Science/Falsification.lean#L14) · **Carrier**  `PhilLib.Falsification.Test W I`

The failure isolates the theory only after all actual auxiliaries are secured. A single faulty auxiliary defeats the inference.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L728) · Exactly one broken auxiliary suffices for failure while the tested theory remains true.

<a id="implicit-phillibfalsificationrisk_strict"></a>

### Strict · `Falsification.risk_strict`

[Original proof](../PhilLib/Science/Falsification.lean#L57) · [Diagram](Graph.html#PhilLib.Falsification.risk_strict) · [Attribution](Derivations.md#origin-phillibfalsificationdisjunction)

**Definition**  [`Falsification.Risk`](../PhilLib/Science/Falsification.lean#L22) · **Carrier**  `PhilLib.Falsification.Test (Bool × Bool) Unit`

An actual failure provides one falsifying world. A possible failure alone survives moving the actual case to a successful test.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L734) · Keep the same prediction and move actuality from failure to success.

<a id="implicit-phillibfalsificationtest_trilemma"></a>

### Trilemma · `Falsification.test_trilemma`

[Original proof](../PhilLib/Science/Falsification.lean#L65) · [Diagram](Graph.html#PhilLib.Falsification.test_trilemma) · [Attribution](Derivations.md#origin-phillibfalsificationdisjunction)

**Structure field**  [`Falsification.Test`](../PhilLib/Science/Falsification.lean#L14) · **Carrier**  `PhilLib.Falsification.Test (Bool × Bool) Unit`

The stored derivation excludes simultaneous failure and all true premises. Independent truth coordinates in the conjunction model let each pair survive.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L728) · Exactly one broken auxiliary suffices for failure while the tested theory remains true.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L734) · Keep the same prediction and move actuality from failure to success.

<a id="implicit-phillibidentificationdetermination_equivalent_known"></a>

### Equivalent · `Identification.determination_equivalent_known`

[Original proof](../PhilLib/Science/Identification.lean#L37) · [Diagram](Graph.html#PhilLib.Identification.determination_equivalent_known) · [Attribution](Derivations.md#origin-phillibidentificationobservation_s5)

**Definition**  [`Identification.Indistinguishable`](../PhilLib/Science/Identification.lean#L21) · **Carrier**  `X → C`

A box ranges over exactly the states with identical records. Forgetting the world label enlarges those cells and can defeat both determination and knowledge.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L776) · Adding the world label resolves an individual ambiguity that also defeats global identification.

<a id="implicit-phillibidentificationexperiment_strict"></a>

### Strict · `Identification.experiment_strict`

[Original proof](../PhilLib/Science/Identification.lean#L93) · [Diagram](Graph.html#PhilLib.Identification.experiment_strict) · [Attribution](Derivations.md#origin-phillibidentificationdirect_ignorance)

**Model choice**  [`Identification.Known`](../PhilLib/Science/Identification.lean#L28) · **Carrier**  `PhilLib.Science.Model Bool Bool Bool → Bool → Bool`

The enlarged record contains the entire response to imposing true. The opposed observationally identical models separate that target but other interventions can still be unknown.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L793) · One imposed value can leave the opposite response unknown even with the entire observational record.

<a id="implicit-phillibidentificationglobal_equivalent_known"></a>

### Equivalent · `Identification.global_equivalent_known`

[Original proof](../PhilLib/Science/Identification.lean#L118) · [Diagram](Graph.html#PhilLib.Identification.global_equivalent_known) · [Attribution](Derivations.md#origin-phillibidentificationstrong_equivalent_known)

**Definition**  [`Identification.Known`](../PhilLib/Science/Identification.lean#L28) · **Carrier**  `W → I → M`

Whole physical functions are the records and whole mental functions are the targets. Identical physical profiles across worlds rule out even a one-person mental difference.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L776) · Adding the world label resolves an individual ambiguity that also defeats global identification.

<a id="implicit-phillibidentificationknown_equivalent_reconstruction"></a>

### Equivalent · `Identification.known_equivalent_reconstruction`

[Original proof](../PhilLib/Science/Identification.lean#L52) · [Diagram](Graph.html#PhilLib.Identification.known_equivalent_reconstruction) · [Attribution](Derivations.md#origin-phillibidentificationobservation_s5)

**Definition**  [`Identification.Known`](../PhilLib/Science/Identification.lean#L28) · **Carrier**  `X → C`

Reconstruction is required only on realized records. A total decoder on the observation type would fail when targets and cases are empty but the record type is inhabited.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L788) · Extending reconstruction to unrealized records would demand an element of the empty type.

<a id="implicit-phillibidentificationknown_equivalent_tests"></a>

### Equivalent · `Identification.known_equivalent_tests`

[Original proof](../PhilLib/Science/Identification.lean#L42) · [Diagram](Graph.html#PhilLib.Identification.known_equivalent_tests) · [Attribution](Derivations.md#origin-phillibidentificationobservation_s5)

**Definition**  [`Identification.Tests`](../PhilLib/Science/Identification.lean#L32) · **Carrier**  `X → C`

The converse is allowed to test equality to the actual target. Constant tests would all pass even on a cell with two distinct values.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L776) · Adding the world label resolves an individual ambiguity that also defeats global identification.

<a id="implicit-phillibidentificationknown_with_extra"></a>

### Implies · `Identification.known_with_extra`

[Original proof](../PhilLib/Science/Identification.lean#L67) · [Diagram](Graph.html#PhilLib.Identification.known_with_extra) · [Attribution](Derivations.md#origin-phillibidentificationrefinement_equivalent_knowledge)

**Definition**  [`Identification.Known`](../PhilLib/Science/Identification.lean#L28) · **Carrier**  `X → C`

The richer record retains the original as its first projection. Losing that projection in favor of a constant signal can destroy prior knowledge.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L776) · Adding the world label resolves an individual ambiguity that also defeats global identification.

<a id="implicit-phillibidentificationrefinement_equivalent_knowledge"></a>

### Equivalent · `Identification.refinement_equivalent_knowledge`

[Original proof](../PhilLib/Science/Identification.lean#L59) · [Diagram](Graph.html#PhilLib.Identification.refinement_equivalent_knowledge) · [Attribution](Derivations.md#origin-phillibidentificationrefinement_equivalent_knowledge)

**Definition**  [`Identification.Indistinguishable`](../PhilLib/Science/Identification.lean#L21) · **Carrier**  `X → C`

To recover refinement one tests the whole coarse observation cell as a proposition. A language of constants would hide the difference between coarse and fine records.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L776) · Adding the world label resolves an individual ambiguity that also defeats global identification.

<a id="implicit-phillibidentificationstrong_equivalent_known"></a>

### Equivalent · `Identification.strong_equivalent_known`

[Original proof](../PhilLib/Science/Identification.lean#L104) · [Diagram](Graph.html#PhilLib.Identification.strong_equivalent_known) · [Attribution](Derivations.md#origin-phillibidentificationstrong_equivalent_known)

**Definition**  [`Identification.Known`](../PhilLib/Science/Identification.lean#L28) · **Carrier**  `W → I → M`

Omitting world labels forces agreement across worlds at identical individual physical values. Revealing the world would conceal a cross-world mental difference.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L776) · Adding the world label resolves an individual ambiguity that also defeats global identification.

<a id="implicit-phillibidentificationweak_equivalent_known"></a>

### Equivalent · `Identification.weak_equivalent_known`

[Original proof](../PhilLib/Science/Identification.lean#L110) · [Diagram](Graph.html#PhilLib.Identification.weak_equivalent_known) · [Attribution](Derivations.md#origin-phillibidentificationstrong_equivalent_known)

**Definition**  [`Identification.Known`](../PhilLib/Science/Identification.lean#L28) · **Carrier**  `W → I → M`

The world coordinate in the record limits comparison to one world. A world-dependent mental value can be recoverable even when physical values are constant.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L776) · Adding the world label resolves an individual ambiguity that also defeats global identification.

<a id="implicit-phillibnicodextensive"></a>

### Implies · `Nicod.extensive`

[Original proof](../PhilLib/Science/NicodDirect.lean#L27) · [Diagram](Graph.html#PhilLib.Nicod.extensive) · [Attribution](Derivations.md#origin-phillibnicodextensive)

**Definition**  [`Nicod.Transfer`](../PhilLib/Science/NicodDirect.lean#L20) · **Carrier**  `A`

The original presentation witnesses its own equivalence. Restricting transfer to direct instances in the contrapositive alone can lose original support.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L816) · Contraposition exchanges which instance is direct, so unrestricted transfer cannot feed back into Direct.

<a id="implicit-phillibnicodfeedback_conflict"></a>

### Conflict · `Nicod.feedback_conflict`

[Original proof](../PhilLib/Science/NicodDirect.lean#L85) · [Diagram](Graph.html#PhilLib.Nicod.feedback_conflict) · [Attribution](Derivations.md#origin-phillibnicodstrict)

**Definition**  [`Nicod.Extends`](../PhilLib/Science/NicodDirect.lean#L24) · **Carrier**  `PhilLib.Ravens.Rule PhilLib.Ravens.Observation × PhilLib.Ravens.Rule PhilLib.Ravens.Observation`

Requiring the reverse extension pushes invariant support for a nonraven back into direct judgments. Without feedback the two rules can coexist.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L816) · Contraposition exchanges which instance is direct, so unrestricted transfer cannot feed back into Direct.

<a id="implicit-phillibnicodfixed_iff"></a>

### Equivalent · `Nicod.fixed_iff`

[Original proof](../PhilLib/Science/NicodDirect.lean#L43) · [Diagram](Graph.html#PhilLib.Nicod.fixed_iff) · [Attribution](Derivations.md#origin-phillibnicodextensive)

**Definition**  [`Nicod.Transfer`](../PhilLib/Science/NicodDirect.lean#L20) · **Carrier**  `PhilLib.Ravens.Rule A`

Symmetry of equivalence lets feedback on all transferred judgments enforce invariance in both directions. A direct rule rejecting transferred shoe support fails that test.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L816) · Contraposition exchanges which instance is direct, so unrestricted transfer cannot feed back into Direct.

<a id="implicit-phillibnicodleast"></a>

### Implies · `Nicod.least`

[Original proof](../PhilLib/Science/NicodDirect.lean#L37) · [Diagram](Graph.html#PhilLib.Nicod.least) · [Attribution](Derivations.md#origin-phillibnicodextensive)

**Definition**  [`Nicod.Extends`](../PhilLib/Science/NicodDirect.lean#L24) · **Carrier**  `PhilLib.Ravens.Rule A`

Extending direct judgments alone does not cover their reformulations. Invariance is what transports a judgment back from an equivalent presentation.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L816) · Contraposition exchanges which instance is direct, so unrestricted transfer cannot feed back into Direct.

<a id="implicit-phillibnicodshoe_strict"></a>

### Strict · `Nicod.shoe_strict`

[Original proof](../PhilLib/Science/NicodDirect.lean#L71) · [Diagram](Graph.html#PhilLib.Nicod.shoe_strict) · [Attribution](Derivations.md#origin-phillibnicodstrict)

**Model choice**  [`Nicod.Direct`](../PhilLib/Science/NicodDirect.lean#L17) · **Carrier**  `PhilLib.Ravens.Observation`

The white shoe supplies a positive contrapositive instance without instantiating the original antecedent. A black raven ensures direct support is inhabited.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L816) · Contraposition exchanges which instance is direct, so unrestricted transfer cannot feed back into Direct.

<a id="implicit-phillibnicodtransfer_iff"></a>

### Equivalent · `Nicod.transfer_iff`

[Original proof](../PhilLib/Science/NicodDirect.lean#L53) · [Diagram](Graph.html#PhilLib.Nicod.transfer_iff) · [Attribution](Derivations.md#origin-phillibnicodextensive)

**Definition**  [`Nicod.Transfer`](../PhilLib/Science/NicodDirect.lean#L20) · **Carrier**  `A`

Full transfer permits recasting a satisfied conditional as a direct positive instance. Mere contraposition would still miss the black shoe.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L828) · Two weak rules can disagree on the black shoe, whereas full transfer accepts it.

<a id="implicit-phillibnicodtwo_rules"></a>

### Compatible · `Nicod.two_rules`

[Original proof](../PhilLib/Science/NicodDirect.lean#L76) · [Diagram](Graph.html#PhilLib.Nicod.two_rules) · [Attribution](Derivations.md#origin-phillibnicodstrict)

**Model choice**  [`Nicod.Transfer`](../PhilLib/Science/NicodDirect.lean#L20) · **Carrier**  `PhilLib.Ravens.Rule PhilLib.Ravens.Observation × PhilLib.Ravens.Rule PhilLib.Ravens.Observation`

Distinct direct and total rules let the shoe count only after transfer. One-way extension preserves this difference.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L816) · Contraposition exchanges which instance is direct, so unrestricted transfer cannot feed back into Direct.

<a id="implicit-phillibravensscopebalance_iff"></a>

### Equivalent · `Ravens.Scope.balance_iff`

[Original proof](../PhilLib/Science/RavenScope.lean#L208) · [Diagram](Graph.html#PhilLib.Ravens.Scope.balance_iff) · [Attribution](Derivations.md#origin-phillibravensscopebalance_iff)

**Structure field**  [`Ravens.Scope.Sample`](../PhilLib/Science/RavenScope.lean#L66) · **Carrier**  `PhilLib.Ravens.Scope.Sample`

Four exhaustive columns with common row totals conserve the combined shoe frequency exactly when raven frequency is conserved. Individual shoe frequencies can move oppositely.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L862) · Redistribute two shoe counts while holding the whole raven margin and both row totals fixed.

<a id="implicit-phillibravensscopefull_conflict"></a>

### Conflict · `Ravens.Scope.full_conflict`

[Original proof](../PhilLib/Science/RavenScope.lean#L274) · [Diagram](Graph.html#PhilLib.Ravens.Scope.full_conflict) · [Attribution](Derivations.md#origin-phillibravensscopeweak_independent)

**Definition**  [`Ravens.Scope.FullFit`](../PhilLib/Science/RavenScope.lean#L142) · **Carrier**  `PhilLib.Ravens.Scope.Sample`

Full fit requires both shoes to raise probability in the same population. Conserving their combined frequency blocks that pair of strict increases.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L862) · Redistribute two shoe counts while holding the whole raven margin and both row totals fixed.

<a id="implicit-phillibravensscopefull_fit_iff"></a>

### Equivalent · `Ravens.Scope.full_fit_iff`

[Original proof](../PhilLib/Science/RavenScope.lean#L161) · [Diagram](Graph.html#PhilLib.Ravens.Scope.full_fit_iff) · [Attribution](Derivations.md#origin-phillibravensscopeweak_fit_iff)

**Definition**  [`Ravens.Scope.FullFit`](../PhilLib/Science/RavenScope.lean#L142) · **Carrier**  `PhilLib.Ravens.Scope.Sample`

Full invariance adds the black shoe among required increases. At fixed row totals its support can be traded against the white shoe.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L862) · Redistribute two shoe counts while holding the whole raven margin and both row totals fixed.

<a id="implicit-phillibravensscopefull_fit_strict"></a>

### Strict · `Ravens.Scope.full_fit_strict`

[Original proof](../PhilLib/Science/RavenScope.lean#L176) · [Diagram](Graph.html#PhilLib.Ravens.Scope.full_fit_strict) · [Attribution](Derivations.md#origin-phillibravensscopeweak_fit_iff)

**Model choice**  [`Ravens.Scope.WeakFit`](../PhilLib/Science/RavenScope.lean#L139) · **Carrier**  `PhilLib.Ravens.Scope.Sample`

Raven neutrality can coexist with positive white-shoe evidence if black shoes lose support. This gives weak fit while ruling out full fit.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L862) · Redistribute two shoe counts while holding the whole raven margin and both row totals fixed.

<a id="implicit-phillibravensscopefull_profiles"></a>

### Equivalent · `Ravens.Scope.full_profiles`

[Original proof](../PhilLib/Science/RavenScope.lean#L51) · [Diagram](Graph.html#PhilLib.Ravens.Scope.full_profiles) · [Attribution](Derivations.md#origin-phillibravensscopeextend_weak)

**Definition**  [`Ravens.Scope.Full`](../PhilLib/Science/RavenScope.lean#L23) · **Carrier**  `A → Prop`

Full equivalence fixes even the black shoe by material satisfaction. The latitude available to matching disappears.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L828) · Two weak rules can disagree on the black shoe, whereas full transfer accepts it.

<a id="implicit-phillibravensscopejoint_neutrality"></a>

### Equivalent · `Ravens.Scope.joint_neutrality`

[Original proof](../PhilLib/Science/RavenScope.lean#L256) · [Diagram](Graph.html#PhilLib.Ravens.Scope.joint_neutrality) · [Attribution](Derivations.md#origin-phillibravensscopebalance_iff)

**Definition**  [`Ravens.Scope.Neutral`](../PhilLib/Science/RavenScope.lean#L200) · **Carrier**  `PhilLib.Ravens.Scope.Sample`

After fixing black-shoe frequency, the remaining balance equates raven neutrality with white-shoe neutrality. Fixing raven frequency alone still permits a shoe shift.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L862) · Redistribute two shoe counts while holding the whole raven margin and both row totals fixed.

<a id="implicit-phillibravensscopeneutrality_minimal"></a>

### MinimalSufficient · `Ravens.Scope.neutrality_minimal`

[Original proof](../PhilLib/Science/RavenScope.lean#L292) · [Diagram](Graph.html#PhilLib.Ravens.Scope.neutrality_minimal) · [Attribution](Derivations.md#origin-phillibravensscopeneutrality_strict)

**Definition**  [`Ravens.Scope.Neutral`](../PhilLib/Science/RavenScope.lean#L200) · **Carrier**  `PhilLib.Ravens.Scope.Sample`

The two deletion tests are relative to the stated pair of frequency constraints. Retaining either alone can allow the white shoe to raise probability.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L891) · Retain black-shoe neutrality alone. Moving two ravens to white shoes changes the positive profile.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L862) · Redistribute two shoe counts while holding the whole raven margin and both row totals fixed.

<a id="implicit-phillibravensscopeneutrality_strict"></a>

### Strict · `Ravens.Scope.neutrality_strict`

[Original proof](../PhilLib/Science/RavenScope.lean#L283) · [Diagram](Graph.html#PhilLib.Ravens.Scope.neutrality_strict) · [Attribution](Derivations.md#origin-phillibravensscopeneutrality_strict)

**Definition**  [`Ravens.Scope.RavenOnly`](../PhilLib/Science/RavenScope.lean#L203) · **Carrier**  `PhilLib.Ravens.Scope.Sample`

The positive profile identifies neither exact neutrality nor the sign of nonpositive changes. A disconfirming shoe can give the same set of positive observations.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L891) · Retain black-shoe neutrality alone. Moving two ravens to white shoes changes the positive profile.

<a id="implicit-phillibravensscoperaven_positive"></a>

### Implies · `Ravens.Scope.raven_positive`

[Original proof](../PhilLib/Science/RavenScope.lean#L221) · [Diagram](Graph.html#PhilLib.Ravens.Scope.raven_positive) · [Attribution](Derivations.md#origin-phillibravensscopebalance_iff)

**Structure field**  [`Ravens.Scope.Sample`](../PhilLib/Science/RavenScope.lean#L66) · **Carrier**  `PhilLib.Ravens.Scope.Sample`

The rival row gives white ravens strictly positive mass while the hypothesis excludes them. With zero mass the strict black-raven increase could collapse to equality.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L883) · Allowing zero white-raven mass leaves the black-raven column neutral at identical raven margins.

<a id="implicit-phillibravensscopeweak_fit_iff"></a>

### Equivalent · `Ravens.Scope.weak_fit_iff`

[Original proof](../PhilLib/Science/RavenScope.lean#L146) · [Diagram](Graph.html#PhilLib.Ravens.Scope.weak_fit_iff) · [Attribution](Derivations.md#origin-phillibravensscopeweak_fit_iff)

**Definition**  [`Ravens.Scope.WeakFit`](../PhilLib/Science/RavenScope.lean#L139) · **Carrier**  `PhilLib.Ravens.Scope.Sample`

All four observations share one population. A white raven is impossible under the hypothesis, leaving just the black raven and white shoe as compulsory increases.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L862) · Redistribute two shoe counts while holding the whole raven margin and both row totals fixed.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L873) · The white shoe alone can raise probability even as the black raven lowers it.

<a id="implicit-phillibravensscopeweak_fit_strict"></a>

### Strict · `Ravens.Scope.weak_fit_strict`

[Original proof](../PhilLib/Science/RavenScope.lean#L183) · [Diagram](Graph.html#PhilLib.Ravens.Scope.weak_fit_strict) · [Attribution](Derivations.md#origin-phillibravensscopeweak_fit_iff)

**Model choice**  [`Ravens.Scope.WeakFit`](../PhilLib/Science/RavenScope.lean#L139) · **Carrier**  `PhilLib.Ravens.Scope.Sample`

Fitting the white shoe alone leaves black-raven support unconstrained. A population skewed toward white shoes can therefore defeat the weak package.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L873) · The white shoe alone can raise probability even as the black raven lowers it.

<a id="implicit-phillibravensscopeweak_independent"></a>

### Independent · `Ravens.Scope.weak_independent`

[Original proof](../PhilLib/Science/RavenScope.lean#L264) · [Diagram](Graph.html#PhilLib.Ravens.Scope.weak_independent) · [Attribution](Derivations.md#origin-phillibravensscopeweak_independent)

**Model choice**  [`Ravens.Scope.RavenNeutral`](../PhilLib/Science/RavenScope.lean#L196) · **Carrier**  `PhilLib.Ravens.Scope.Sample`

A fixed raven proportion leaves two shoe categories free to exchange mass. Weak agreement can change while that proportion stays fixed.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L862) · Redistribute two shoe counts while holding the whole raven margin and both row totals fixed.

<a id="implicit-phillibravensscopeweak_profiles"></a>

### Equivalent · `Ravens.Scope.weak_profiles`

[Original proof](../PhilLib/Science/RavenScope.lean#L38) · [Diagram](Graph.html#PhilLib.Ravens.Scope.weak_profiles) · [Attribution](Derivations.md#origin-phillibravensscopeextend_weak)

**Definition**  [`Ravens.Scope.extend`](../PhilLib/Science/RavenScope.lean#L27) · **Carrier**  `A → Prop`

Contraposition forces matched attributes, and exclusion rejects violations. The extension construction permits either choice on a noninstance with a true consequent.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L828) · Two weak rules can disagree on the black shoe, whereas full transfer accepts it.

<a id="implicit-phillibravenscompatibility_iff_raises"></a>

### Equivalent · `Ravens.compatibility_iff_raises`

[Original proof](../PhilLib/Science/Ravens.lean#L290) · [Diagram](Graph.html#PhilLib.Ravens.compatibility_iff_raises) · [Attribution](Derivations.md#origin-phillibravenscompatibility_iff_raises)

**Definition**  [`Ravens.Agrees`](../PhilLib/Science/Ravens.lean#L285) · **Carrier**  `PhilLib.Confirmation.Table`

This compatibility test compares just the white shoe, already forced positive by invariance and positivity. At neutrality a direct rule can agree by dropping invariance.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L848) · Neutral evidence fits the direct rule and raises neither side despite every cell having positive mass.

<a id="implicit-phillibravenscontraposition"></a>

### Equivalent · `Ravens.contraposition`

[Original proof](../PhilLib/Science/Ravens.lean#L31) · [Diagram](Graph.html#PhilLib.Ravens.contraposition) · [Attribution](Derivations.md#origin-phillibravenscontraposition)

**Definition**  [`Ravens.Law.holds`](../PhilLib/Science/Ravens.lean#L24) · **Carrier**  `A`

The reverse step from the contrapositive uses classical double-negation elimination for the consequent. Equivalent material truth still allows different direct instances.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L816) · Contraposition exchanges which instance is direct, so unrestricted transfer cannot feed back into Direct.

<a id="implicit-phillibravenscontraposition_trilemma_iff"></a>

### Equivalent · `Ravens.contraposition_trilemma_iff`

[Original proof](../PhilLib/Science/Ravens.lean#L172) · [Diagram](Graph.html#PhilLib.Ravens.contraposition_trilemma_iff) · [Attribution](Derivations.md#origin-phillibravenscontraposition_trilemma)

**Definition**  [`Ravens.ContrapositiveInvariant`](../PhilLib/Science/Ravens.lean#L44) · **Carrier**  `PhilLib.Ravens.Law A`

The weaker rule forces noninstance support only when the consequent also fails. A true consequent on every noninstance permits irrelevance under matching.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L842) · A law with a positive instance but only black objects admits weak irrelevance but still has a supported noninstance under transfer.

<a id="implicit-phillibravensinvariance_strict"></a>

### Strict · `Ravens.invariance_strict`

[Original proof](../PhilLib/Science/Ravens.lean#L111) · [Diagram](Graph.html#PhilLib.Ravens.invariance_strict) · [Attribution](Derivations.md#origin-phillibravenssupport_of_satisfaction)

**Definition**  [`Ravens.matching`](../PhilLib/Science/Ravens.lean#L65) · **Carrier**  `PhilLib.Ravens.Rule A`

Matching survives simultaneous negation and reversal of the two attributes. It withholds black-shoe support that full equivalence forces.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L828) · Two weak rules can disagree on the black shoe, whereas full transfer accepts it.

<a id="implicit-phillibravensinvariant_implies_contrapositive"></a>

### Implies · `Ravens.invariant_implies_contrapositive`

[Original proof](../PhilLib/Science/Ravens.lean#L60) · [Diagram](Graph.html#PhilLib.Ravens.invariant_implies_contrapositive) · [Attribution](Derivations.md#origin-phillibravenscontraposition)

**Definition**  [`Ravens.Invariant`](../PhilLib/Science/Ravens.lean#L48) · **Carrier**  `PhilLib.Ravens.Rule A`

Invariance applies to pointwise truth equivalents including the contrapositive. A rule tracking the presented attributes instead can fail the transfer.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L816) · Contraposition exchanges which instance is direct, so unrestricted transfer cannot feed back into Direct.

<a id="implicit-phillibravensmaterial_characterization"></a>

### Equivalent · `Ravens.material_characterization`

[Original proof](../PhilLib/Science/Ravens.lean#L121) · [Diagram](Graph.html#PhilLib.Ravens.material_characterization) · [Attribution](Derivations.md#origin-phillibravenssupport_of_satisfaction)

**Definition**  [`Ravens.ExcludesCounterexamples`](../PhilLib/Science/Ravens.lean#L52) · **Carrier**  `PhilLib.Ravens.Rule A`

Positive support and invariance give a lower bound. Excluding counterexamples provides the upper bound by disallowing confirmation of an actual violation.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L836) · Without exclusion an invariant positive rule can even accept a white raven.

<a id="implicit-phillibravensopposed_updates"></a>

### Conflict · `Ravens.opposed_updates`

[Original proof](../PhilLib/Science/Ravens.lean#L269) · [Diagram](Graph.html#PhilLib.Ravens.opposed_updates) · [Attribution](Derivations.md#origin-phillibravenscells_realized)

**Model choice**  [`Ravens.Admissible`](../PhilLib/Science/Ravens.lean#L259) · **Carrier**  `PhilLib.Confirmation.Table`

Admissibility establishes realizable cells in a two-object world. It imposes no association sign, while complementary increases on the same table still exclude one another.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L848) · Neutral evidence fits the direct rule and raises neither side despite every cell having positive mass.

<a id="implicit-phillibravenspointwise_trilemma_iff"></a>

### Equivalent · `Ravens.pointwise_trilemma_iff`

[Original proof](../PhilLib/Science/Ravens.lean#L147) · [Diagram](Graph.html#PhilLib.Ravens.pointwise_trilemma_iff) · [Attribution](Derivations.md#origin-phillibravenspointwise_trilemma)

**Definition**  [`Ravens.Irrelevant`](../PhilLib/Science/Ravens.lean#L56) · **Carrier**  `PhilLib.Ravens.Law A`

A noninstance alone triggers the full clash because its conditional holds vacuously. The consequent can even hold on the entire domain.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L842) · A law with a positive instance but only black objects admits weak irrelevance but still has a supported noninstance under transfer.

<a id="implicit-phillibravenstrilemma_strict"></a>

### Strict · `Ravens.trilemma_strict`

[Original proof](../PhilLib/Science/Ravens.lean#L187) · [Diagram](Graph.html#PhilLib.Ravens.trilemma_strict) · [Attribution](Derivations.md#origin-phillibravenscontraposition_trilemma)

**Model choice**  [`Ravens.matching`](../PhilLib/Science/Ravens.lean#L65) · **Carrier**  `PhilLib.Ravens.Law A`

A domain containing only black objects can have a nonraven but no positive instance of the contrapositive. The stronger invariance requirement still causes conflict.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L842) · A law with a positive instance but only black objects admits weak irrelevance but still has a supported noninstance under transfer.

**Dependency path**  `Ravens.trilemma_strict` → `Ravens.contraposition_trilemma_iff` → `Ravens.matching`

<a id="implicit-phillibravenswhite_shoe_conflict"></a>

### Conflict · `Ravens.white_shoe_conflict`

[Original proof](../PhilLib/Science/Ravens.lean#L221) · [Diagram](Graph.html#PhilLib.Ravens.white_shoe_conflict) · [Attribution](Derivations.md#origin-phillibravenswhite_shoe_conflict)

**Model choice**  [`Ravens.ravensBlack`](../PhilLib/Science/Ravens.lean#L216) · **Carrier**  `PhilLib.Ravens.Rule PhilLib.Ravens.Observation`

The white shoe is a noninstance positive for the contrapositive. Irrelevance can coexist with direct positivity once the invariance requirement is withdrawn.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L816) · Contraposition exchanges which instance is direct, so unrestricted transfer cannot feed back into Direct.

<a id="implicit-phillibscienceadequacyadequate_data"></a>

### Implies · `Science.Adequacy.adequate_data`

[Original proof](../PhilLib/Science/Adequacy.lean#L58) · [Diagram](Graph.html#PhilLib.Science.Adequacy.adequate_data) · [Attribution](Derivations.md#origin-phillibscienceadequacydomain)

**Structure field**  [`Science.Adequacy.Inquiry`](../PhilLib/Science/Adequacy.lean#L17) · **Carrier**  `PhilLib.Science.Adequacy.Theory Q A`

The same witness fits the data because access places every observed question inside the observable set. Testing an excluded question breaks this reuse.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L649) · An extra datum outside the observable domain can contradict an empirically adequate theory.

<a id="implicit-phillibscienceadequacybelief_implication"></a>

### Implies · `Science.Adequacy.belief_implication`

[Original proof](../PhilLib/Science/Adequacy.lean#L113) · [Diagram](Graph.html#PhilLib.Science.Adequacy.belief_implication) · [Attribution](Derivations.md#origin-phillibscienceadequacybelief_implication)

**Definition**  [`Science.Adequacy.Believes`](../PhilLib/Science/Adequacy.lean#L108) · **Carrier**  `(Q → A) → Prop`

Universal quantification over alternatives permits a separate fitting witness at each alternative, and makes both attitudes vacuous when no alternative survives.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L667) · An empty doxastic range permits belief even in an impossible theory.

<a id="implicit-phillibscienceadequacydata_strict"></a>

### Strict · `Science.Adequacy.data_strict`

[Original proof](../PhilLib/Science/Adequacy.lean#L96) · [Diagram](Graph.html#PhilLib.Science.Adequacy.data_strict) · [Attribution](Derivations.md#origin-phillibscienceadequacyrecovery_iff)

**Model choice**  [`Science.Adequacy.lab`](../PhilLib/Science/Adequacy.lean#L84) · **Carrier**  `PhilLib.Science.Adequacy.Theory (Option Bool) Bool`

The observed sample omits an observable coordinate. A theory can therefore fit every observation while failing on a question still within empirical scope.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L657) · The other observable question is untested by the recorded sample.

<a id="implicit-phillibscienceadequacyrecovery_iff"></a>

### Equivalent · `Science.Adequacy.recovery_iff`

[Original proof](../PhilLib/Science/Adequacy.lean#L63) · [Diagram](Graph.html#PhilLib.Science.Adequacy.recovery_iff) · [Attribution](Derivations.md#origin-phillibscienceadequacyrecovery_iff)

**Definition**  [`Science.Adequacy.Adequate`](../PhilLib/Science/Adequacy.lean#L34) · **Carrier**  `PhilLib.Science.Adequacy.Inquiry Q Bool`

The necessity direction uses a Boolean rival that flips an unobservable answer. With a singleton answer space adequacy recovers truth regardless of coverage.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L642) · With only one possible answer, even no questions determine the whole answer function.

<a id="implicit-phillibscienceadequacytruth_adequate"></a>

### Implies · `Science.Adequacy.truth_adequate`

[Original proof](../PhilLib/Science/Adequacy.lean#L54) · [Diagram](Graph.html#PhilLib.Science.Adequacy.truth_adequate) · [Attribution](Derivations.md#origin-phillibscienceadequacydomain)

**Definition**  [`Science.Adequacy.TrueTheory`](../PhilLib/Science/Adequacy.lean#L31) · **Carrier**  `PhilLib.Science.Adequacy.Theory Q A`

The actual answer function witnesses every restriction of fit. The converse can survive a smaller domain when no alternative answer exists.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L642) · With only one possible answer, even no questions determine the whole answer function.

<a id="implicit-phillibscienceadequacytruth_iff"></a>

### Equivalent · `Science.Adequacy.truth_iff`

[Original proof](../PhilLib/Science/Adequacy.lean#L45) · [Diagram](Graph.html#PhilLib.Science.Adequacy.truth_iff) · [Attribution](Derivations.md#origin-phillibscienceadequacydomain)

**Definition**  [`Science.Adequacy.Fits`](../PhilLib/Science/Adequacy.lean#L27) · **Carrier**  `PhilLib.Science.Adequacy.Theory Q A`

Full-domain agreement makes the fitted answer function equal to actuality by extensionality. With only one possible answer even an empty test domain suffices.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L642) · With only one possible answer, even no questions determine the whole answer function.

<a id="implicit-phillibscienceadequacytruth_strict"></a>

### Strict · `Science.Adequacy.truth_strict`

[Original proof](../PhilLib/Science/Adequacy.lean#L88) · [Diagram](Graph.html#PhilLib.Science.Adequacy.truth_strict) · [Attribution](Derivations.md#origin-phillibscienceadequacyrecovery_iff)

**Model choice**  [`Science.Adequacy.lab`](../PhilLib/Science/Adequacy.lean#L84) · **Carrier**  `PhilLib.Science.Adequacy.Theory (Option Bool) Bool`

The hidden coordinate admits a false theory with correct answers on every observable. Adding that coordinate to the test exposes its error.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L649) · An extra datum outside the observable domain can contradict an empirically adequate theory.

<a id="implicit-phillibsciencegraphdirect_iff"></a>

### Equivalent · `Science.Graph.direct_iff`

[Original proof](../PhilLib/Science/Graphs.lean#L31) · [Diagram](Graph.html#PhilLib.Science.Graph.direct_iff) · [Attribution](Derivations.md#origin-phillibsciencegraphdirect_iff)

**Definition**  [`Science.Graph.Direct`](../PhilLib/Science/Graphs.lean#L18) · **Carrier**  `PhilLib.Science.Model U X Y`

Inequality of intervention functions is extensional and needs a difference at only one background. An unchanged observed background cannot rule it out.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L751) · A direct effect visible at just one background survives cutting the assignment edge.

<a id="implicit-phillibsciencegraphedges_independent"></a>

### Independent · `Science.Graph.edges_independent`

[Original proof](../PhilLib/Science/Graphs.lean#L57) · [Diagram](Graph.html#PhilLib.Science.Graph.edges_independent) · [Attribution](Derivations.md#origin-phillibsciencegraphedges_independent)

**Definition**  [`Science.Graph.Fork`](../PhilLib/Science/Graphs.lean#L26) · **Carrier**  `PhilLib.Science.Model Bool Bool Bool`

Varying treatment assignment and background response can coexist with a direct response. A constant assignment can eliminate the fork while retaining the response.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L751) · A direct effect visible at just one background survives cutting the assignment edge.

<a id="implicit-phillibsciencegraphoverlap_iff"></a>

### Equivalent · `Science.Graph.overlap_iff`

[Original proof](../PhilLib/Science/Graphs.lean#L101) · [Diagram](Graph.html#PhilLib.Science.Graph.overlap_iff) · [Attribution](Derivations.md#origin-phillibsciencegraphoverlap_sufficient)

**Definition**  [`Science.Graph.Identifies`](../PhilLib/Science/Graphs.lean#L83) · **Carrier**  `U → X`

Necessity tests two Boolean response functions differing only at a missing pair. A singleton outcome prevents such a separation.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L759) · Coarsening strata restores overlap. A singleton outcome restores identification even without overlap.

<a id="implicit-phillibsciencegraphoverlap_strict"></a>

### Strict · `Science.Graph.overlap_strict`

[Original proof](../PhilLib/Science/Graphs.lean#L119) · [Diagram](Graph.html#PhilLib.Science.Graph.overlap_strict) · [Attribution](Derivations.md#origin-phillibsciencegraphoverlap_sufficient)

**Model choice**  [`Science.Graph.Overlap`](../PhilLib/Science/Graphs.lean#L78) · **Carrier**  `Bool → Bool`

With identity covariates a target treatment seen somewhere can still be missing at another background. Coarsening to a single stratum removes the gap.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L759) · Coarsening strata restores overlap. A singleton outcome restores identification even without overlap.

<a id="implicit-phillibsciencegraphoverlap_sufficient"></a>

### Implies · `Science.Graph.overlap_sufficient`

[Original proof](../PhilLib/Science/Graphs.lean#L89) · [Diagram](Graph.html#PhilLib.Science.Graph.overlap_sufficient) · [Attribution](Derivations.md#origin-phillibsciencegraphoverlap_sufficient)

**Definition**  [`Science.Graph.Overlap`](../PhilLib/Science/Graphs.lean#L78) · **Carrier**  `U → X`

Coverage is required within each observed covariate stratum so one matched case can supply its target response. A single treatment instance elsewhere does not suffice.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L759) · Coarsening strata restores overlap. A singleton outcome restores identification even without overlap.

<a id="implicit-phillibsciencemediationcontrolled_strict"></a>

### Strict · `Science.Mediation.controlled_strict`

[Original proof](../PhilLib/Science/Mediation.lean#L64) · [Diagram](Graph.html#PhilLib.Science.Mediation.controlled_strict) · [Attribution](Derivations.md#origin-phillibsciencemediationindependent)

**Definition**  [`Science.Mediation.Controlled`](../PhilLib/Science/Mediation.lean#L35) · **Carrier**  `PhilLib.Science.Mediation.System Unit Bool Bool Bool`

The controlled witness may use an unattained setting. When there is only one mediator value every controlled contrast becomes natural.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L806) · With one mediator setting, every controlled effect is natural and every total effect uses that setting.

[Library · `Science.Mediation.effects_of_subsingleton`](../PhilLib/Science/Mediation.lean#L90)

<a id="implicit-phillibsciencemediationindependent"></a>

### Independent · `Science.Mediation.independent`

[Original proof](../PhilLib/Science/Mediation.lean#L74) · [Diagram](Graph.html#PhilLib.Science.Mediation.independent) · [Attribution](Derivations.md#origin-phillibsciencemediationindependent)

**Model choice**  [`Science.Mediation.Natural`](../PhilLib/Science/Mediation.lean#L38) · **Carrier**  `PhilLib.Science.Mediation.System Unit Bool Bool Bool`

Allowing the mediator to move can transmit or cancel a treatment difference. A singleton mediator precludes either source of divergence.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L806) · With one mediator setting, every controlled effect is natural and every total effect uses that setting.

[Library · `Science.Mediation.effects_of_subsingleton`](../PhilLib/Science/Mediation.lean#L90)

<a id="implicit-phillibsciencemediationnatural_controlled"></a>

### Implies · `Science.Mediation.natural_controlled`

[Original proof](../PhilLib/Science/Mediation.lean#L47) · [Diagram](Graph.html#PhilLib.Science.Mediation.natural_controlled) · [Attribution](Derivations.md#origin-phillibsciencemediationreduced_iff)

**Definition**  [`Science.Mediation.Natural`](../PhilLib/Science/Mediation.lean#L38) · **Carrier**  `PhilLib.Science.Mediation.System U X Z Y`

The baseline mediator supplies one admissible fixed value for the same unit. The controlled test can also choose settings the baseline never realizes.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L806) · With one mediator setting, every controlled effect is natural and every total effect uses that setting.

[Library · `Science.Mediation.effects_of_subsingleton`](../PhilLib/Science/Mediation.lean#L90)

<a id="implicit-phillibsciencemediationreduced_iff"></a>

### Equivalent · `Science.Mediation.reduced_iff`

[Original proof](../PhilLib/Science/Mediation.lean#L42) · [Diagram](Graph.html#PhilLib.Science.Mediation.reduced_iff) · [Attribution](Derivations.md#origin-phillibsciencemediationreduced_iff)

**Definition**  [`Science.Mediation.reduced`](../PhilLib/Science/Mediation.lean#L24) · **Carrier**  `PhilLib.Science.Mediation.System U X Z Y`

The reduced response lets the mediator follow each treatment separately. With a varying mediator even a pure mediated effect counts as a direct edge of that reduced model.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L806) · With one mediator setting, every controlled effect is natural and every total effect uses that setting.

[Library · `Science.Mediation.effects_of_subsingleton`](../PhilLib/Science/Mediation.lean#L90)

<a id="implicit-phillibsciencestructurefitclosed_iff"></a>

### Equivalent · `Science.StructureFit.closed_iff`

[Original proof](../PhilLib/Science/StructuralAdequacy.lean#L54) · [Diagram](Graph.html#PhilLib.Science.StructureFit.closed_iff) · [Attribution](Derivations.md#origin-phillibsciencestructurefitfixed)

**Definition**  [`Science.StructureFit.Closed`](../PhilLib/Science/StructuralAdequacy.lean#L44) · **Carrier**  `PhilLib.Science.Adequacy.Theory (D × D) Bool`

Closure transports theory membership to the relabeled witness. The reversed theory fits after a swap yet cannot absorb that swap as a model of itself.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L906) · The sole reversed model fits after swapping labels but its renamed version leaves the theory.

<a id="implicit-phillibsciencestructurefitempirical_strict"></a>

### Strict · `Science.StructureFit.empirical_strict`

[Original proof](../PhilLib/Science/StructuralAdequacy.lean#L96) · [Diagram](Graph.html#PhilLib.Science.StructureFit.empirical_strict) · [Attribution](Derivations.md#origin-phillibsciencestructurefitreversed_fit)

**Model choice**  [`Science.StructureFit.swap`](../PhilLib/Science/StructuralAdequacy.lean#L74) · **Carrier**  `PhilLib.Science.Adequacy.Theory (Bool × Bool) Bool`

The off-diagonal observation domain is invariant under swapping nodes. A label-sensitive theory can exploit that symmetry to fit only after renaming.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L906) · The sole reversed model fits after swapping labels but its renamed version leaves the theory.

**Dependency path**  `Science.StructureFit.empirical_strict` → `Science.StructureFit.reversed_fit` → `Science.StructureFit.swap`

<a id="implicit-phillibsciencestructurefitfixed"></a>

### Implies · `Science.StructureFit.fixed`

[Original proof](../PhilLib/Science/StructuralAdequacy.lean#L48) · [Diagram](Graph.html#PhilLib.Science.StructureFit.fixed) · [Attribution](Derivations.md#origin-phillibsciencestructurefitfixed)

**Definition**  [`Science.StructureFit.unchanged`](../PhilLib/Science/StructuralAdequacy.lean#L25) · **Carrier**  `PhilLib.Science.Adequacy.Theory (D × D) Bool`

Identity is an allowed renaming and preserves the same witness on any question set. Excluding it could prevent this immediate embedding.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L906) · The sole reversed model fits after swapping labels but its renamed version leaves the theory.

<a id="implicit-phillibsciencestructurefitincomparable"></a>

### Incomparable · `Science.StructureFit.incomparable`

[Original proof](../PhilLib/Science/StructuralAdequacy.lean#L118) · [Diagram](Graph.html#PhilLib.Science.StructureFit.incomparable) · [Attribution](Derivations.md#origin-phillibsciencestructurefitloopless_fit)

**Model choice**  [`Science.StructureFit.network`](../PhilLib/Science/StructuralAdequacy.lean#L70) · **Carrier**  `PhilLib.Science.Adequacy.Theory (Bool × Bool) Bool`

A swap can repair observable labels while fixed-label agreement can ignore diagonal errors. These are independent ways the two demands can diverge.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L906) · The sole reversed model fits after swapping labels but its renamed version leaves the theory.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L913) · Irrespective of relabeling, the hidden true loop cannot be matched by a loopless model.

<a id="implicit-phillibsciencestructurefitobservable"></a>

### Implies · `Science.StructureFit.observable`

[Original proof](../PhilLib/Science/StructuralAdequacy.lean#L64) · [Diagram](Graph.html#PhilLib.Science.StructureFit.observable) · [Attribution](Derivations.md#origin-phillibsciencestructurefitfixed)

**Definition**  [`Science.StructureFit.Structural`](../PhilLib/Science/StructuralAdequacy.lean#L38) · **Carrier**  `PhilLib.Science.Adequacy.Theory (D × D) Bool`

A single successful renaming and model cover all observable questions by restriction. Extending the same agreement to hidden loops can fail.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L913) · Irrespective of relabeling, the hidden true loop cannot be matched by a loopless model.

<a id="implicit-phillibsciencestructurefitstructural_strict"></a>

### Strict · `Science.StructureFit.structural_strict`

[Original proof](../PhilLib/Science/StructuralAdequacy.lean#L122) · [Diagram](Graph.html#PhilLib.Science.StructureFit.structural_strict) · [Attribution](Derivations.md#origin-phillibsciencestructurefitloopless_fit)

**Model choice**  [`Science.StructureFit.loopless`](../PhilLib/Science/StructuralAdequacy.lean#L101) · **Carrier**  `PhilLib.Science.Adequacy.Theory (Bool × Bool) Bool`

The omitted diagonal hides a true loop. Relabeling cannot turn a loopless model into one that agrees there, although all observable edges can match.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L913) · Irrespective of relabeling, the hidden true loop cannot be matched by a loopless model.

<a id="area-social"></a>

## Social

<a id="implicit-phillibpreferencesbest_iff"></a>

### Equivalent · `Preferences.best_iff`

[Original proof](../PhilLib/Social/Preferences.lean#L83) · [Diagram](Graph.html#PhilLib.Preferences.best_iff) · [Attribution](Derivations.md#origin-phillibpreferencessure_above)

**Definition**  [`Preferences.Undefeated`](../PhilLib/Social/Preferences.lean#L79) · **Carrier**  `A`

The sure prospects use the same score as the outcome ranking and higher scores are preferred. A tie leaves both options undefeated and an infinite menu may have none.

- [Lean test](../PhilLibTest/Preferences.lean#L32) · Reading a utility as a numerical rank would reverse the strict verdict.
- [Lean test](../PhilLibTest/Preferences.lean#L38) · Tied best acts pass maximization under certainty but neither defeats its rival.
- [Lean test](../PhilLibTest/Preferences.lean#L48) · On an unbounded menu neither side of the maximizing equivalence has a witness.

[Library · `Preferences.sure_above`](../PhilLib/Social/Preferences.lean#L70)

<a id="implicit-phillibpreferencescomplete_iff"></a>

### Equivalent · `Preferences.complete_iff`

[Original proof](../PhilLib/Social/Preferences.lean#L33) · [Diagram](Graph.html#PhilLib.Preferences.complete_iff) · [Attribution](Derivations.md#origin-phillibpreferencescomplete_iff)

**Definition**  [`Preferences.strictPart`](../PhilLib/Social/Preferences.lean#L21) · **Carrier**  `PhilLib.SocialChoice.Preference A`

Weak incomparability and ties both erase strict distinctions. Reconstruction needs completeness including self-comparison, independently of transitivity.

- [Lean test](../PhilLibTest/Preferences.lean#L10) · A gap and a tie have the same strict observations but different weak comparisons.
- [Lean test](../PhilLibTest/Preferences.lean#L22) · Recovery still works for the cyclic majority even though transitivity fails.

[Library · `Preferences.ballot_order`](../PhilLib/Social/Preferences.lean#L51)

<a id="implicit-phillibpreferencesordinal_conflict"></a>

### Conflict · `Preferences.ordinal_conflict`

[Original proof](../PhilLib/Social/Preferences.lean#L214) · [Diagram](Graph.html#PhilLib.Preferences.ordinal_conflict) · [Attribution](Derivations.md#origin-phillibpreferencesrisk_strict)

**Structure field**  [`Preferences.Rule`](../PhilLib/Social/Preferences.lean#L111) · **Carrier**  `PhilLib.Preferences.Rule Nat`

Even if rankings are complete, transitive and correct on certainties, they may respect ordinal invariance or use the input scale for expectations. The three-prize reversal blocks their conjunction.

- [Lean test](../PhilLibTest/Preferences.lean#L62) · Even agreement just on strict EU improvements conflicts with ordinal invariance.
- [Lean test](../PhilLibTest/Preferences.lean#L73) · With only two possible prizes a single rule meets both demands on all lotteries.

[Library · `Preferences.ordinal_iff_two`](../PhilLib/Social/Preferences.lean#L158)

<a id="implicit-phillibpreferencesrisk_strict"></a>

### Strict · `Preferences.risk_strict`

[Original proof](../PhilLib/Social/Preferences.lean#L97) · [Diagram](Graph.html#PhilLib.Preferences.risk_strict) · [Attribution](Derivations.md#origin-phillibpreferencesrisk_strict)

**Model choice**  [`Preferences.RiskAgreement`](../PhilLib/Social/Preferences.lean#L94) · **Carrier**  `(Nat → Nat) × (Nat → Nat)`

The scales can differ by nonlinear transformations of the three distinct prizes. Restricting to positive affine transformations preserves all expected comparisons.

- [Lean test](../PhilLibTest/Preferences.lean#L55) · A positive affine change preserves the entire weak ranking beyond certainty.
- [Lean test](../PhilLibTest/Preferences.lean#L73) · With only two possible prizes a single rule meets both demands on all lotteries.

[Library · `Preferences.ordinal_iff_two`](../PhilLib/Social/Preferences.lean#L158)

<a id="implicit-phillibsocialchoicecondorcetcycle_excluded"></a>

### Separates · `SocialChoice.Condorcet.cycle_excluded`

[Original proof](../PhilLib/Social/Domain.lean#L106) · [Diagram](Graph.html#PhilLib.SocialChoice.Condorcet.cycle_excluded) · [Attribution](Derivations.md#origin-phillibsocialchoicecondorcetorder_strict)

**Model choice**  [`SocialChoice.Condorcet.cyclic`](../PhilLib/Social/Domain.lean#L90) · **Carrier**  `PhilLib.SocialChoice.Trio PhilLib.SocialChoice.Condorcet.Candidate`

The original cycle excludes every common axis. Even after the cycle disappears a shared axis can still be impossible because every candidate comes last somewhere.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L955) · Change just the third ballot from c-a-b to a-c-b. Every candidate is still last somewhere.

<a id="implicit-phillibsocialchoicecondorcetorder_strict"></a>

### Strict · `SocialChoice.Condorcet.order_strict`

[Original proof](../PhilLib/Social/Domain.lean#L94) · [Diagram](Graph.html#PhilLib.SocialChoice.Condorcet.order_strict) · [Attribution](Derivations.md#origin-phillibsocialchoicecondorcetorder_strict)

**Structure field**  [`SocialChoice.Ballot`](../PhilLib/Social/Arrow.lean#L20) · **Carrier**  `PhilLib.SocialChoice.Trio PhilLib.SocialChoice.Condorcet.Candidate`

Individual order is already certified in each ballot. Switching one ballot in the cyclic profile can restore social order while leaving all individual certificates intact.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L955) · Change just the third ballot from c-a-b to a-c-b. Every candidate is still last somewhere.

<a id="implicit-phillibsocialchoiceweakconflict"></a>

### Conflict · `SocialChoice.Weak.conflict`

[Original proof](../PhilLib/Social/WeakArrow.lean#L170) · [Diagram](Graph.html#PhilLib.SocialChoice.Weak.conflict) · [Attribution](Derivations.md#origin-phillibsocialchoiceweakprojection)

**Structure field**  [`SocialChoice.Weak.Admissible`](../PhilLib/Social/WeakArrow.lean#L24) · **Carrier**  `PhilLib.SocialChoice.Weak.Rule V A`

The impossibility concerns binding strict comparisons, even allowing social tie breaking. Binary unanimity remains admissible with no voter binding.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L939) · On two alternatives unanimity can leave disagreement tied and satisfy both Arrow packages without a dictator.

<a id="implicit-phillibsocialchoiceweakdictatorship"></a>

### Implies · `SocialChoice.Weak.dictatorship`

[Original proof](../PhilLib/Social/WeakArrow.lean#L100) · [Diagram](Graph.html#PhilLib.SocialChoice.Weak.dictatorship) · [Attribution](Derivations.md#origin-phillibsocialchoiceweakrestrict_rule)

**Structure field**  [`SocialChoice.Agenda`](../PhilLib/Social/Arrow.lean#L31) · **Carrier**  `PhilLib.SocialChoice.Weak.Rule V A`

A spare alternative transfers strict-profile decisiveness to tied reports while preserving both comparison bits. Binary unanimity leaves every voter nonbinding.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L939) · On two alternatives unanimity can leave disagreement tied and satisfy both Arrow packages without a dictator.

<a id="implicit-phillibsocialchoiceweakprojection"></a>

### Implies · `SocialChoice.Weak.projection`

[Original proof](../PhilLib/Social/WeakArrow.lean#L122) · [Diagram](Graph.html#PhilLib.SocialChoice.Weak.projection) · [Attribution](Derivations.md#origin-phillibsocialchoiceweakprojection)

**Definition**  [`SocialChoice.Weak.Copies`](../PhilLib/Social/WeakArrow.lean#L34) · **Carrier**  `PhilLib.SocialChoice.Weak.Rule V A`

Copying a weak report transfers order and unanimity and uses only the forward bit for independence. Resolving ties by priority can require both bits.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L975) · A priority rule can distinguish a tie from a defeat with the same forward bit.

<a id="implicit-phillibsocialchoiceweakprojection_strict"></a>

### Strict · `SocialChoice.Weak.projection_strict`

[Original proof](../PhilLib/Social/WeakArrow.lean#L154) · [Diagram](Graph.html#PhilLib.SocialChoice.Weak.projection_strict) · [Attribution](Derivations.md#origin-phillibsocialchoiceweakprojection)

**Model choice**  [`SocialChoice.Weak.priority`](../PhilLib/Social/WeakArrow.lean#L134) · **Carrier**  `PhilLib.SocialChoice.Weak.Rule V A`

The priority rule respects strict victories but can decide an indifferent pair. The all-tied profile then rules out copying any voter.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L975) · A priority rule can distinguish a tie from a defeat with the same forward bit.

<a id="implicit-phillibsocialchoicearrow"></a>

### Equivalent · `SocialChoice.arrow`

[Original proof](../PhilLib/Social/Arrow.lean#L261) · [Diagram](Graph.html#PhilLib.SocialChoice.arrow) · [Attribution](Derivations.md#origin-phillibsocialchoicearrow)

**Structure field**  [`SocialChoice.Agenda`](../PhilLib/Social/Arrow.lean#L31) · **Carrier**  `PhilLib.SocialChoice.Welfare V A`

The third distinct option lets decisiveness spread between pairs on unrestricted ballots. Binary unanimity with social ties satisfies the Arrow conditions without projection.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L939) · On two alternatives unanimity can leave disagreement tied and satisfy both Arrow packages without a dictator.

<a id="implicit-phillibsocialchoicearrow_conflict"></a>

### Conflict · `SocialChoice.arrow_conflict`

[Original proof](../PhilLib/Social/Arrow.lean#L281) · [Diagram](Graph.html#PhilLib.SocialChoice.arrow_conflict) · [Attribution](Derivations.md#origin-phillibsocialchoicearrow)

**Structure field**  [`SocialChoice.Agenda`](../PhilLib/Social/Arrow.lean#L31) · **Carrier**  `PhilLib.SocialChoice.Welfare V A`

A designated voter realizes a projection, but the incompatibility needs the larger agenda. With two alternatives unanimity and nondictatorship coexist.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L939) · On two alternatives unanimity can leave disagreement tied and satisfy both Arrow packages without a dictator.

<a id="implicit-phillibsocialchoicebinary_exception"></a>

### Separates · `SocialChoice.binary_exception`

[Original proof](../PhilLib/Social/Range.lean#L152) · [Diagram](Graph.html#PhilLib.SocialChoice.binary_exception) · [Attribution](Derivations.md#origin-phillibsocialchoicebinary_exception)

**Model choice**  [`SocialChoice.veto`](../PhilLib/Social/Range.lean#L128) · **Carrier**  `PhilLib.SocialChoice.Choice Bool Bool`

Either voter alone can secure true against the other by ranking it first. Thus neither voter controls the top throughout the attainable range.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L988) · Even restricting the top-choice demand to the exact binary range cannot rescue the veto rule.

<a id="implicit-phillibsocialchoicegibbard"></a>

### Equivalent · `SocialChoice.gibbard`

[Original proof](../PhilLib/Social/Strategy.lean#L212) · [Diagram](Graph.html#PhilLib.SocialChoice.gibbard) · [Attribution](Derivations.md#origin-phillibsocialchoicegibbard)

**Definition**  [`SocialChoice.Onto`](../PhilLib/Social/Strategy.lean#L21) · **Carrier**  `PhilLib.SocialChoice.Choice V A`

Onto choice and the agenda jointly guarantee at least three attainable outcomes. A constant choice defeats necessity without surjectivity and binary veto defeats it without the agenda.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L1009) · On any three-option agenda a constant choice is immune to manipulation without selecting a voter's top.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L988) · Even restricting the top-choice demand to the exact binary range cannot rescue the veto rule.

<a id="implicit-phillibsocialchoicemanipulation"></a>

### Implies · `SocialChoice.manipulation`

[Original proof](../PhilLib/Social/Strategy.lean#L237) · [Diagram](Graph.html#PhilLib.SocialChoice.manipulation) · [Attribution](Derivations.md#origin-phillibsocialchoicegibbard)

**Definition**  [`SocialChoice.Manipulable`](../PhilLib/Social/Strategy.lean#L233) · **Carrier**  `PhilLib.SocialChoice.Choice V A`

The existential profitable deviation follows classically from failure of strategy-proofness. A non-onto constant rule evades top choice yet never admits a gain.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L1009) · On any three-option agenda a constant choice is immune to manipulation without selecting a voter's top.

<a id="implicit-phillibsocialchoicepeaks_order"></a>

### Implies · `SocialChoice.peaks_order`

[Original proof](../PhilLib/Social/Domain.lean#L84) · [Diagram](Graph.html#PhilLib.SocialChoice.peaks_order) · [Attribution](Derivations.md#origin-phillibsocialchoicepeaks_protect)

**Definition**  [`SocialChoice.tally`](../PhilLib/Social/Domain.lean#L18) · **Carrier**  `PhilLib.SocialChoice.Trio A`

A common axis suffices for a transitive majority of three strict ballots. The converse fails even for three candidates ranked last by different voters.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L955) · Change just the third ballot from c-a-b to a-c-b. Every candidate is still last somewhere.

<a id="implicit-phillibsocialchoicepeaks_protect"></a>

### Implies · `SocialChoice.peaks_protect`

[Original proof](../PhilLib/Social/Domain.lean#L33) · [Diagram](Graph.html#PhilLib.SocialChoice.peaks_protect) · [Attribution](Derivations.md#origin-phillibsocialchoicepeaks_protect)

**Definition**  [`SocialChoice.Peaks`](../PhilLib/Social/Domain.lean#L29) · **Carrier**  `PhilLib.SocialChoice.Trio A`

The common strict axis supplies a middle candidate on every triple. Without that shared axis even an ordered majority need not have any never-last candidate.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L955) · Change just the third ballot from c-a-b to a-c-b. Every candidate is still last somewhere.

<a id="implicit-phillibsocialchoiceprotected_order"></a>

### Implies · `SocialChoice.protected_order`

[Original proof](../PhilLib/Social/Domain.lean#L63) · [Diagram](Graph.html#PhilLib.SocialChoice.protected_order) · [Attribution](Derivations.md#origin-phillibsocialchoicepeaks_protect)

**Definition**  [`SocialChoice.Protected`](../PhilLib/Social/Domain.lean#L25) · **Carrier**  `PhilLib.SocialChoice.Trio A`

Intersecting majorities in a trio make protection sufficient against triangles. All candidates can occur last on separate ballots without producing a cycle.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L955) · Change just the third ballot from c-a-b to a-c-b. Every candidate is still last somewhere.

<a id="implicit-phillibsocialchoicerange_iff"></a>

### Equivalent · `SocialChoice.range_iff`

[Original proof](../PhilLib/Social/Range.lean#L91) · [Diagram](Graph.html#PhilLib.SocialChoice.range_iff) · [Attribution](Derivations.md#origin-phillibsocialchoicerange_iff)

**Definition**  [`SocialChoice.RangeIs`](../PhilLib/Social/Range.lean#L52) · **Carrier**  `PhilLib.SocialChoice.Choice V A`

The agenda of three is imposed on attainable outcomes themselves. With just the two veto outcomes even choosing the top within the exact range can fail.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L988) · Even restricting the top-choice demand to the exact binary range cannot rescue the veto rule.

<a id="implicit-phillibsocialchoicestrategy_iff"></a>

### Equivalent · `SocialChoice.strategy_iff`

[Original proof](../PhilLib/Social/Strategy.lean#L226) · [Diagram](Graph.html#PhilLib.SocialChoice.strategy_iff) · [Attribution](Derivations.md#origin-phillibsocialchoicegibbard)

**Definition**  [`SocialChoice.MonotoneChoice`](../PhilLib/Social/Strategy.lean#L34) · **Carrier**  `PhilLib.SocialChoice.Choice V A`

The finite roll supports the forward direction. For the reverse implication a single intermediate ballot suffices even without surjectivity or a third candidate.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L1023) · The reverse monotonicity implication needs neither surjectivity, three alternatives nor a finite roll.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L1004) · On an infinite roll unilateral reports cannot alter a tail condition, yet a simultaneous rise can undo the winner.

[Library · `SocialChoice.strategy_iff_finite_changes`](../PhilLib/Social/Strategy.lean#L245) · [Library · `SocialChoice.strategy_of_monotone`](../PhilLib/Social/Strategy.lean#L283) · [Library · `SocialChoice.strategy_iff_monotone`](../PhilLib/Social/Strategy.lean#L287) · [Library · `SocialChoice.infinite_separation`](../PhilLib/Social/Range.lean#L169)

<a id="implicit-phillibsocialchoicestrategy_monotone"></a>

### Implies · `SocialChoice.strategy_monotone`

[Original proof](../PhilLib/Social/Strategy.lean#L67) · [Diagram](Graph.html#PhilLib.SocialChoice.strategy_monotone) · [Attribution](Derivations.md#origin-phillibsocialchoiceswitch_list)

**Structure field**  [`SocialChoice.Roll`](../PhilLib/Social/Arrow.lean#L52) · **Carrier**  `PhilLib.SocialChoice.Choice V A`

The proof switches reports one at a time over a covering list. A tail-dependent rule can ignore every unilateral change but switch after infinitely many improvements.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L1004) · On an infinite roll unilateral reports cannot alter a tail condition, yet a simultaneous rise can undo the winner.

[Library · `SocialChoice.infinite_separation`](../PhilLib/Social/Range.lean#L169)

<a id="implicit-phillibsocialchoicestrict_iia_iff"></a>

### Equivalent · `SocialChoice.strict_iia_iff`

[Original proof](../PhilLib/Social/Domain.lean#L121) · [Diagram](Graph.html#PhilLib.SocialChoice.strict_iia_iff) · [Attribution](Derivations.md#origin-phillibsocialchoicestrict_iia_iff)

**Definition**  [`SocialChoice.PairIndependence`](../PhilLib/Social/Domain.lean#L115) · **Carrier**  `PhilLib.SocialChoice.Welfare V A`

Strict total ballots determine the reverse comparison from the forward bit on distinct candidates. A tie and a strict defeat have the same forward bit on weak ballots.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L975) · A priority rule can distinguish a tie from a defeat with the same forward bit.

<a id="implicit-phillibsocialchoicetop_strategy"></a>

### Implies · `SocialChoice.top_strategy`

[Original proof](../PhilLib/Social/Strategy.lean#L196) · [Diagram](Graph.html#PhilLib.SocialChoice.top_strategy) · [Attribution](Derivations.md#origin-phillibsocialchoicegibbard)

**Definition**  [`SocialChoice.ChoosesTop`](../PhilLib/Social/Strategy.lean#L28) · **Carrier**  `PhilLib.SocialChoice.Choice V A`

The chosen voter's strict best outcome blocks a profitable change. A constant rule also blocks such changes without selecting any fixed person's global best.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L1009) · On any three-option agenda a constant choice is immune to manipulation without selecting a voter's top.
- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L1023) · The reverse monotonicity implication needs neither surjectivity, three alternatives nor a finite roll.

[Library · `SocialChoice.strategy_iff_finite_changes`](../PhilLib/Social/Strategy.lean#L245) · [Library · `SocialChoice.strategy_of_monotone`](../PhilLib/Social/Strategy.lean#L283) · [Library · `SocialChoice.strategy_iff_monotone`](../PhilLib/Social/Strategy.lean#L287)

<a id="implicit-phillibsocialchoiceweak_iia"></a>

### Strict · `SocialChoice.weak_iia`

[Original proof](../PhilLib/Social/Domain.lean#L149) · [Diagram](Graph.html#PhilLib.SocialChoice.weak_iia) · [Attribution](Derivations.md#origin-phillibsocialchoicestrict_iia_iff)

**Model choice**  [`SocialChoice.WeakBallot`](../PhilLib/Social/Domain.lean#L133) · **Carrier**  `PhilLib.SocialChoice.WeakBallot Bool → Prop`

Tied reports make the reverse bit informative. A priority comparison can depend on that bit even while ignoring all other alternatives.

- [Lean test](../PhilLibTest/HiddenKnowledge.lean#L975) · A priority rule can distinguish a tie from a defeat with the same forward bit.
