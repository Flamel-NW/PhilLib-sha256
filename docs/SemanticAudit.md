# Semantic boundaries and comparison hypotheses

[Fidelity review](Fidelity.md) · [Attribution by theorem](Derivations.md) · [Explicit restrictions](Assumptions.md) · [Implicit assumptions](Implicit.md) · [Classic cases](CaseFidelity.md) · [Tests](../PhilLibTest/SemanticsAudit.lean) · [All comparison records](Relationships.json)

Each of the 216 modules has one focused check linking a definition to a result. A probe asks how to test the boundary. Only linked Lean statements and compiled examples carry machine verification. These notes do not certify every possible reading or establish minimality of every hypothesis.

## What the extractor checks

Of 1103 indexed comparisons, 119 bind at least one proof argument before the comparison. 145 use a subtype directly as the comparison carrier. These counts overlap. The [graph](Graph.html) shows the carrier and each proof argument. The position counts every outer binder, including implicit ones.

The extractor finds 170 proposition-valued premises. 0 have no occurrence after the proof is applied to its binders and reduced at the head. An occurrence can reflect a dependent type, an auxiliary lemma or a redundant proof step. Absence of a separate binder leaves assumptions in structures, subtypes, definitions and the choice of carrier. Inspect the full signature before changing a premise.

## Removing assumptions in the knowability argument

[Forward and reverse tests](../PhilLibTest/SemanticsAudit.lean#L13) separate two uses of the frame. Factivity and conjunction elimination suffice to get omniscience from unrestricted knowability. Reflexivity alone supplies the converse for any knowledge operator. Requiring the converse uniformly in that operator forces reflexivity by testing identity knowledge on a singleton proposition.

With universal possibility on two worlds, [dropping factivity](../PhilLibTest/SemanticsAudit.lean#L43) allows one point to accept every proposition. [Dropping conjunction elimination](../PhilLibTest/SemanticsAudit.lean#L51) allows acceptance at just one preferred point of each nonempty truth set. Both models make every truth knowable while leaving some truths unknown. [Changing vocabulary or separating the relations](../PhilLibTest/SemanticsAudit.lean#L66) tests different steps.

## Module checks

| Area | Modules | Comparisons | With proof arguments | Direct subtype |
| --- | ---: | ---: | ---: | ---: |
| [Action](#field-action) | 6 | 35 | 3 | 2 |
| [Aesthetics](#field-aesthetics) | 3 | 17 | 3 | 0 |
| [Decision](#field-decision) | 7 | 25 | 4 | 3 |
| [Epistemology](#field-epistemology) | 32 | 162 | 32 | 37 |
| [Ethics](#field-ethics) | 19 | 96 | 8 | 9 |
| [Foundations](#field-foundations) | 6 | 3 | 1 | 0 |
| [Language](#field-language) | 29 | 155 | 17 | 10 |
| [Law](#field-law) | 2 | 18 | 3 | 0 |
| [Logic](#field-logic) | 35 | 154 | 13 | 13 |
| [Metaethics](#field-metaethics) | 3 | 24 | 1 | 0 |
| [Metaphysics](#field-metaphysics) | 25 | 145 | 9 | 57 |
| [Mind](#field-mind) | 12 | 60 | 5 | 3 |
| [PhilosophyOfMathematics](#field-philosophyofmathematics) | 8 | 30 | 4 | 2 |
| [Politics](#field-politics) | 4 | 23 | 2 | 0 |
| [Religion](#field-religion) | 6 | 36 | 7 | 4 |
| [Science](#field-science) | 13 | 96 | 7 | 5 |
| [Social](#field-social) | 6 | 24 | 0 | 0 |

<a id="field-action"></a>

## Action

[Descriptions](SemanticAudit.md#scope-phillibactiondescriptions) · [Histories](SemanticAudit.md#scope-phillibactionhistories) · [Initiation](SemanticAudit.md#scope-phillibactioninitiation) · [Intention](SemanticAudit.md#scope-phillibactionintention) · [PartialPlans](SemanticAudit.md#scope-phillibactionpartialplans) · [Reasons](SemanticAudit.md#scope-phillibactionreasons)

<a id="scope-phillibactiondescriptions"></a>

### PhilLib.Action.Descriptions

[`Intention.switchCase`](../PhilLib/Action/Descriptions.lean#L9) · [`Intention.foresight_iff`](../PhilLib/Action/Descriptions.lean#L34) · [Attribution](Derivations.md#origin-phillibintentionsame_plan) · [Equivalent](Graph.html#PhilLib.Intention.foresight_iff)

**Definition**  The expectation flag changes foresight of the alert alone. The goal and means fields are copied from the lamp plan.

**Probe**  Vary the flag and then let the agent adopt the alert as a goal. The first change preserves intention by construction, while the second changes what the closure contains.

<a id="scope-phillibactionhistories"></a>

### PhilLib.Action.Histories

[`Histories.Deterministic`](../PhilLib/Action/Histories.lean#L27) · [`Histories.deterministic_strict`](../PhilLib/Action/Histories.lean#L65) · [Attribution](Derivations.md#origin-phillibhistoriessettled_iff) · [Strict](Graph.html#PhilLib.Histories.deterministic_strict)

**Direction of inference**  Settledness tests only the action read out from the future. Equal past and law labels define the entire space of alternatives.

**Probe**  Use two histories with identical labels, different futures and a constant action. Recovering determinism from settled action requires a readout that can distinguish the relevant futures.

<a id="scope-phillibactioninitiation"></a>

### PhilLib.Action.Initiation

[`Initiation.Exclusive`](../PhilLib/Action/Initiation.lean#L31) · [`Initiation.exclusion`](../PhilLib/Action/Initiation.lean#L73) · [Attribution](Derivations.md#origin-phillibinitiationindependent) · [Trilemma](Graph.html#PhilLib.Initiation.exclusion)

**Strength of assumptions**  Uniqueness covers every immediate producer of the target. Agent and event producers inhabit disjoint summands even if both merely contribute.

**Probe**  Allow one producer of each sort in the two-event model. The exclusion argument cannot be transferred to a ban on two independently sufficient causes without adding a criterion of sufficiency.

<a id="scope-phillibactionintention"></a>

### PhilLib.Action.Intention

[`Intention.Intended`](../PhilLib/Action/Intention.lean#L19) · [`Intention.closure`](../PhilLib/Action/Intention.lean#L32) · [Attribution](Derivations.md#origin-phillibintentionleast) · [Equivalent](Graph.html#PhilLib.Intention.closure)

**Definition**  Intention is generated by goals and finite backward steps along adopted means. A causal prerequisite enters only when recorded as a means.

**Probe**  Add a disconnected cycle of mutual means with no goal on it. Both nodes can belong to a closed superset while remaining absent from the least closure.

<a id="scope-phillibactionpartialplans"></a>

### PhilLib.Action.PartialPlans

[`Intention.Prospect`](../PhilLib/Action/PartialPlans.lean#L16) · [`Intention.ticket_strict`](../PhilLib/Action/PartialPlans.lean#L93) · [Attribution](Derivations.md#origin-phillibintentiontrain_iff) · [Strict](Graph.html#PhilLib.Intention.ticket_strict)

**Strength of assumptions**  Every admissible completion retains the initial aims and means, and there must be a completion. This excludes reconsideration that drops a commitment.

**Probe**  In the trip example every completion buys a ticket, yet the prior plan names only arrival. Include a walking option to test whether the ticket remains required.

<a id="scope-phillibactionreasons"></a>

### PhilLib.Action.Reasons

[`Reasons.Episode`](../PhilLib/Action/Reasons.lean#L13) · [`Reasons.nondeviance`](../PhilLib/Action/Reasons.lean#L35) · [Attribution](Derivations.md#origin-phillibreasonsnondeviance) · [Equivalent](Graph.html#PhilLib.Reasons.nondeviance)

**Definition**  Guidance implies causal influence by a field of Episode. What counts as guidance remains primitive.

**Probe**  Keep acceptance and causal influence fixed while toggling guidance in the disturbance case. The agreement test isolates the missing direction without telling us which causal routes guide.

<a id="field-aesthetics"></a>

## Aesthetics

[Art](SemanticAudit.md#scope-phillibaestheticsart) · [Judgment](SemanticAudit.md#scope-phillibaestheticsjudgment) · [Standing](SemanticAudit.md#scope-phillibaestheticsstanding)

<a id="scope-phillibaestheticsart"></a>

### PhilLib.Aesthetics.Art

[`Art.Historical`](../PhilLib/Aesthetics/Art.lean#L36) · [`Art.recursion_iff`](../PhilLib/Aesthetics/Art.lean#L57) · [Attribution](Derivations.md#origin-phillibartleast_iff) · [Equivalent](Graph.html#PhilLib.Art.recursion_iff)

**Model class**  Historical status has seed works and inherited cases. Strict descent through natural dates ensures that every inherited case reaches a seed.

**Probe**  Allow an undated cycle of mutual precedents with no seed. Its members could satisfy a recursive equation even though no finite construction starts there.

<a id="scope-phillibaestheticsjudgment"></a>

### PhilLib.Aesthetics.Judgment

[`Taste.Contextual`](../PhilLib/Aesthetics/Judgment.lean#L20) · [`Taste.category_iff`](../PhilLib/Aesthetics/Judgment.lean#L30) · [Attribution](Derivations.md#origin-phillibtasteformal_context) · [Equivalent](Graph.html#PhilLib.Taste.category_iff)

**Strength of assumptions**  Contextual evaluation permits every judgment determined by form and category. The reverse direction tests a judgment whose answer is the category itself.

**Probe**  Hold form fixed and vary the category. If the permitted critical vocabulary cannot report this variation, equality of the two judgment spaces may cease to detect it.

<a id="scope-phillibaestheticsstanding"></a>

### PhilLib.Aesthetics.Standing

[`Art.screened`](../PhilLib/Aesthetics/Standing.lean#L24) · [`Art.standing_strict`](../PhilLib/Aesthetics/Standing.lean#L60) · [Attribution](Derivations.md#origin-phillibartforget) · [Strict](Graph.html#PhilLib.Art.standing_strict)

**Competing reading**  Screening demands that the same agent both hold title and plan a mode of regard. The archive’s initial works are unaffected.

**Probe**  Give a visitor the only relevant plan for a later work. Screening blocks this route, but adding a second eligible path can restore the classification.

<a id="field-decision"></a>

## Decision

[Ambiguity](SemanticAudit.md#scope-phillibdecisionambiguity) · [ConditionalChoice](SemanticAudit.md#scope-phillibdecisionconditionalchoice) · [DaySignal](SemanticAudit.md#scope-phillibdecisiondaysignal) · [Lottery](SemanticAudit.md#scope-phillibdecisionlottery) · [Newcomb](SemanticAudit.md#scope-phillibdecisionnewcomb) · [SleepingBeauty](SemanticAudit.md#scope-phillibdecisionsleepingbeauty) · [Subjective](SemanticAudit.md#scope-phillibdecisionsubjective)

<a id="scope-phillibdecisionambiguity"></a>

### PhilLib.Decision.Ambiguity

[`Decision.Urn.uncertain`](../PhilLib/Decision/Ambiguity.lean#L93) · [`Decision.Urn.lower_iff`](../PhilLib/Decision/Ambiguity.lean#L110) · [Attribution](Derivations.md#origin-phillibdecisionurnambiguity) · [Equivalent](Graph.html#PhilLib.Decision.Urn.lower_iff)

**Model class**  The ambiguity set contains precisely two three-ticket urns. The endpoint test quantifies over this supplied pair.

**Probe**  Admit a mixed urn with one ticket of each color. Its total is the average of the two endpoint totals, but a proof for arbitrary compositions would need a specification of their weights.

<a id="scope-phillibdecisionconditionalchoice"></a>

### PhilLib.Decision.ConditionalChoice

[`ConditionalChoice.Mechanism`](../PhilLib/Decision/ConditionalChoice.lean#L59) · [`ConditionalChoice.mechanism_reversal`](../PhilLib/Decision/ConditionalChoice.lean#L145) · [Attribution](Derivations.md#origin-phillibconditionalchoicemechanism_reversal) · [Reversal](Graph.html#PhilLib.ConditionalChoice.mechanism_reversal)

**Competing reading**  Consistency fixes contents when the chosen act matches the observed act. Responses to the other act remain free.

**Probe**  Compare the sealed and responsive mechanisms on the same unequal rows. Their opposite causal rankings show why matching the observations alone cannot determine the intervention result.

<a id="scope-phillibdecisiondaysignal"></a>

### PhilLib.Decision.DaySignal

[`SleepingBeauty.DaySignal`](../PhilLib/Decision/DaySignal.lean#L17) · [`SleepingBeauty.signal_boundary`](../PhilLib/Decision/DaySignal.lean#L36) · [Attribution](Derivations.md#origin-phillibsleepingbeautyannouncement_specializes)

**Strength of assumptions**  The likelihood of the report is common to both Mondays. The trials use a fair coin and tickets add linearly for the accounting test.

**Probe**  Vary the Tuesday likelihood while holding the waking weights fixed. Change the purchase schedule independently of the book.

<a id="scope-phillibdecisionlottery"></a>

### PhilLib.Decision.Lottery

[`Decision.pool`](../PhilLib/Decision/Lottery.lean#L31) · [`Decision.independence`](../PhilLib/Decision/Lottery.lean#L54) · [Attribution](Derivations.md#origin-phillibdecisioncertain_iff) · [Equivalent](Graph.html#PhilLib.Decision.independence)

**Strength of assumptions**  Pooling appends tickets, so a common extra lottery has the same mixing weight only if the original ticket counts agree.

**Probe**  With identity utility compare [3] to [2,2,2,2], then append [0] to both. The means change from 3 versus 2 to 1.5 versus 1.6, reversing the ranking.

<a id="scope-phillibdecisionnewcomb"></a>

### PhilLib.Decision.Newcomb

[`Newcomb.Problem`](../PhilLib/Decision/Newcomb.lean#L41) · [`Newcomb.reversal_iff`](../PhilLib/Decision/Newcomb.lean#L127) · [Attribution](Derivations.md#origin-phillibnewcombreversal_iff) · [Equivalent](Graph.html#PhilLib.Newcomb.reversal_iff)

**Model class**  The two evidence rows have the same positive mass. The intervention fixes prior contents and adds a positive bonus for taking both boxes.

**Probe**  Set the full counts equal to remove the evidential advantage of taking one box. For unequal masses, normalize each row before applying the cutoff to avoid comparing raw totals.

<a id="scope-phillibdecisionsleepingbeauty"></a>

### PhilLib.Decision.SleepingBeauty

[`SleepingBeauty.Weights`](../PhilLib/Decision/SleepingBeauty.lean#L45) · [`SleepingBeauty.waking_trilemma`](../PhilLib/Decision/SleepingBeauty.lean#L168) · [Attribution](Derivations.md#origin-phillibsleepingbeautyboth_halves_iff) · [Trilemma](Graph.html#PhilLib.SleepingBeauty.waking_trilemma)

**Model class**  Sunday assigns equal mass to the toss outcomes. Waking weights h, t and u on H₁, T₁ and T₂ are nonnegative integers with h + t positive. Learning Monday conditions on H₁ or T₁, so the Heads fraction changes from h/(h + t + u) to h/(h + t). Both authors accept t = u.

**Probe**  With unequal Tails weights, (1, 1, 2) gives a waking quarter and a Monday half. Both stages can give one half together exactly when h = t and u = 0. Positive Tuesday weight rules out that combination even without Tails symmetry.

<a id="scope-phillibdecisionsubjective"></a>

### PhilLib.Decision.Subjective

[`Decision.Represents`](../PhilLib/Decision/Subjective.lean#L49) · [`Decision.representation`](../PhilLib/Decision/Subjective.lean#L105) · [Attribution](Derivations.md#origin-phillibdecisionrepresentation) · [Equivalent](Graph.html#PhilLib.Decision.representation)

**Strength of assumptions**  Representation requires equality of rescaled scores for every act with one fixed utility scale. Matching rankings alone is a weaker target.

**Probe**  Multiply all scoring weights by two without changing the fixed scores. Strict rankings survive, but equality on the constant positive prize no longer holds.

<a id="field-epistemology"></a>

## Epistemology

[Agreement](SemanticAudit.md#scope-phillibepistemologyagreement) · [Armchair](SemanticAudit.md#scope-phillibepistemologyarmchair) · [Basing](SemanticAudit.md#scope-phillibepistemologybasing) · [BeliefRevision](SemanticAudit.md#scope-phillibepistemologybeliefrevision) · [BeliefScope](SemanticAudit.md#scope-phillibepistemologybeliefscope) · [CausalKnowledge](SemanticAudit.md#scope-phillibepistemologycausalknowledge) · [Closure](SemanticAudit.md#scope-phillibepistemologyclosure) · [Coherence](SemanticAudit.md#scope-phillibepistemologycoherence) · [Conditionalization](SemanticAudit.md#scope-phillibepistemologyconditionalization) · [Credence](SemanticAudit.md#scope-phillibepistemologycredence) · [DutchBook](SemanticAudit.md#scope-phillibepistemologydutchbook) · [Evidence](SemanticAudit.md#scope-phillibepistemologyevidence) · [EvidenceBase](SemanticAudit.md#scope-phillibepistemologyevidencebase) · [FalseLemmas](SemanticAudit.md#scope-phillibepistemologyfalselemmas) · [FitchScope](SemanticAudit.md#scope-phillibepistemologyfitchscope) · [FrameScope](SemanticAudit.md#scope-phillibepistemologyframescope) · [Gettier](SemanticAudit.md#scope-phillibepistemologygettier) · [InferentialReliability](SemanticAudit.md#scope-phillibepistemologyinferentialreliability) · [Jeffrey](SemanticAudit.md#scope-phillibepistemologyjeffrey) · [Knowledge](SemanticAudit.md#scope-phillibepistemologyknowledge) · [KnowledgeBelief](SemanticAudit.md#scope-phillibepistemologyknowledgebelief) · [Learning](SemanticAudit.md#scope-phillibepistemologylearning) · [MethodTracking](SemanticAudit.md#scope-phillibepistemologymethodtracking) · [PublicAnnouncement](SemanticAudit.md#scope-phillibepistemologypublicannouncement) · [Regress](SemanticAudit.md#scope-phillibepistemologyregress) · [Reliability](SemanticAudit.md#scope-phillibepistemologyreliability) · [Skepticism](SemanticAudit.md#scope-phillibepistemologyskepticism) · [Standards](SemanticAudit.md#scope-phillibepistemologystandards) · [Testimony](SemanticAudit.md#scope-phillibepistemologytestimony) · [Tracking](SemanticAudit.md#scope-phillibepistemologytracking) · [Transmission](SemanticAudit.md#scope-phillibepistemologytransmission) · [Virtue](SemanticAudit.md#scope-phillibepistemologyvirtue)

<a id="scope-phillibepistemologyagreement"></a>

### PhilLib.Epistemology.Agreement

[`Agreement.Common`](../PhilLib/Epistemology/Agreement.lean#L158) · [`Agreement.Example.common_stronger`](../PhilLib/Epistemology/Agreement.lean#L261) · [Attribution](Derivations.md#origin-phillibagreementexamplemutual_disagreement) · [Strict](Graph.html#PhilLib.Agreement.Example.common_stronger)

**Strength of assumptions**  A single closed event must support both reports throughout each partition cell it reaches. One round of mutual knowledge need not supply this event.

**Probe**  Use the mutual-disagreement model before dropping positivity. Changing the prior as well would no longer isolate the depth of knowledge.

<a id="scope-phillibepistemologyarmchair"></a>

### PhilLib.Epistemology.Armchair

[`Armchair.Deduction`](../PhilLib/Epistemology/Armchair.lean#L42) · [`Armchair.four_way`](../PhilLib/Epistemology/Armchair.lean#L139) · [Attribution](Derivations.md#origin-phillibarmchairtwo_closed) · [MinimalConflict](Graph.html#PhilLib.Armchair.four_way)

**Strength of assumptions**  Factivity of available contents does not ensure closure under modus ponens. The reconstruction lists deduction as a separate commitment.

**Probe**  Keep the premises available and withhold their conclusion. Test this deletion separately from withholding the conditional itself.

<a id="scope-phillibepistemologybasing"></a>

### PhilLib.Epistemology.Basing

[`Evidence.Based`](../PhilLib/Epistemology/Basing.lean#L29) · [`Evidence.basing_separates`](../PhilLib/Epistemology/Basing.lean#L48) · [Attribution](Derivations.md#origin-phillibevidencebased_iff) · [Separates](Graph.html#PhilLib.Evidence.basing_separates)

**Definition**  Suitable basing is an independent input to the doxastic verdict. Equal evidence and acceptance do not fix how a belief was formed.

**Probe**  Hold evidence and the belief fixed and change only the basing link. A stronger theory would have to supply a dependence law for that link.

<a id="scope-phillibepistemologybeliefrevision"></a>

### PhilLib.Epistemology.BeliefRevision

[`BeliefRevision.Decisive`](../PhilLib/Epistemology/BeliefRevision.lean#L185) · [`BeliefRevision.monotonicity_decisiveness_conflict`](../PhilLib/Epistemology/BeliefRevision.lean#L315) · [Attribution](Derivations.md#origin-phillibbeliefrevisionmonotone_iff_flat) · [Conflict](Graph.html#PhilLib.BeliefRevision.monotonicity_decisiveness_conflict)

**Model class**  Decisiveness quantifies over every proposition as a test of revised worlds. An empty selection can decide both ways.

**Probe**  Use two equally ranked possibilities and a singleton test. Restricting the vocabulary to constant propositions hides this tie.

<a id="scope-phillibepistemologybeliefscope"></a>

### PhilLib.Epistemology.BeliefScope

[`Epistemology.BeliefScope.Expresses`](../PhilLib/Epistemology/BeliefScope.lean#L258) · [`Epistemology.BeliefScope.expresses_iff_lower`](../PhilLib/Epistemology/BeliefScope.lean#L281) · [Attribution](Derivations.md#origin-phillibepistemologybeliefscopelocality) · [Equivalent](Graph.html#PhilLib.Epistemology.BeliefScope.expresses_iff_lower)

**Language and metalanguage**  Explicit definition requires one finite belief formula working at all worlds and valuations on the frame. Uniqueness of an expansion is a different quantifier pattern.

**Probe**  Compare a nonfactive belief cell with the reflexive lower bound. The latter admits the conjunction of belief and truth as a definition.

<a id="scope-phillibepistemologycausalknowledge"></a>

### PhilLib.Epistemology.CausalKnowledge

[`CausalKnowledge.Appropriate`](../PhilLib/Epistemology/CausalKnowledge.lean#L85) · [`CausalKnowledge.appropriate_strict`](../PhilLib/Epistemology/CausalKnowledge.lean#L174) · [Attribution](Derivations.md#origin-phillibcausalknowledgeprediction_fork) · [Strict](Graph.html#PhilLib.CausalKnowledge.appropriate_strict)

**Strength of assumptions**  The appropriate-route test demands admissibility throughout a route. Having some causal connection need not provide inferential reconstruction.

**Probe**  Run the double-error relay with the same causal edges. Relaxing eligibility to every link removes the obstruction.

<a id="scope-phillibepistemologyclosure"></a>

### PhilLib.Epistemology.Closure

[`Epistemology.Closed`](../PhilLib/Epistemology/Closure.lean#L23) · [`Epistemology.tracking_closure_conflict`](../PhilLib/Epistemology/Closure.lean#L58) · [Attribution](Derivations.md#origin-phillibepistemologytracking_closure_conflict) · [Conflict](Graph.html#PhilLib.Epistemology.tracking_closure_conflict)

**Direction of inference**  The conflict tests exact agreement with the tracking extension at a point together with closure. It does not exclude every closed weakening of tracking.

**Probe**  Keep the zoo input and compare a tracked proposition with its recognized consequence. A rule requiring additional normality might reject the premise.

<a id="scope-phillibepistemologycoherence"></a>

### PhilLib.Epistemology.Coherence

[`Coherence.SingleSupport`](../PhilLib/Epistemology/Coherence.lean#L50) · [`Coherence.single_strict`](../PhilLib/Epistemology/Coherence.lean#L95) · [Attribution](Derivations.md#origin-phillibcoherencetriple_coherent) · [Strict](Graph.html#PhilLib.Coherence.single_strict)

**Strength of assumptions**  One other member must support a claim under the stronger criterion. The remaining family can jointly entail it without a single sufficient member.

**Probe**  Remove each member in turn from the coherent triple. Compare collective entailment with entailment from each remaining member individually.

<a id="scope-phillibepistemologyconditionalization"></a>

### PhilLib.Epistemology.Conditionalization

[`Credence.Update`](../PhilLib/Epistemology/Conditionalization.lean#L26) · [`Credence.dogmatic_conflict`](../PhilLib/Epistemology/Conditionalization.lean#L210) · [Attribution](Derivations.md#origin-phillibcredenceupdate_strict) · [Conflict](Graph.html#PhilLib.Credence.dogmatic_conflict)

**Model class**  Updating requires positive evidence mass. Clearing denominators without that guard would lose the ordinary meaning of conditioning.

**Probe**  Use a prior concentrated away from a possibility that the new book prices positively. Conditioning on a null event is outside this test.

<a id="scope-phillibepistemologycredence"></a>

### PhilLib.Epistemology.Credence

[`Credence.Coherent`](../PhilLib/Epistemology/Credence.lean#L50) · [`Credence.atomic_iff`](../PhilLib/Epistemology/Credence.lean#L193) · [Attribution](Derivations.md#origin-phillibcredencedecomposition) · [Equivalent](Graph.html#PhilLib.Credence.atomic_iff)

**Model class**  The representation enumerates all atoms of a finite space. Disjoint additivity alone does not give an infinite series decomposition.

**Probe**  Test a zero-weight atom before asking for positive prices. For an infinite analogue specify the event algebra and the required additivity.

<a id="scope-phillibepistemologydutchbook"></a>

### PhilLib.Epistemology.DutchBook

[`Credence.NoWeakBook`](../PhilLib/Epistemology/DutchBook.lean#L38) · [`Credence.weak_strict`](../PhilLib/Epistemology/DutchBook.lean#L193) · [Attribution](Derivations.md#origin-phillibcredenceweak_iff) · [Strict](Graph.html#PhilLib.Credence.weak_strict)

**Direction of inference**  A package losing somewhere and gaining nowhere violates the stronger book condition even if there is a state where it breaks even.

**Probe**  Compare a point mass with equal weights. A ticket on a null but possible outcome exposes the difference.

<a id="scope-phillibepistemologyevidence"></a>

### PhilLib.Epistemology.Evidence

[`Evidence.Twins`](../PhilLib/Epistemology/Evidence.lean#L82) · [`Evidence.evidence_trilemma`](../PhilLib/Epistemology/Evidence.lean#L118) · [Attribution](Derivations.md#origin-phillibevidencepair_twins) · [Trilemma](Graph.html#PhilLib.Evidence.evidence_trilemma)

**Definition**  The twins agree on a description that may omit knowledge. The trilemma needs a known proposition false in the matching case.

**Probe**  Append knowledge to the description while preserving the two cases. Factivity now prevents them from counting as twins.

<a id="scope-phillibepistemologyevidencebase"></a>

### PhilLib.Epistemology.EvidenceBase

[`Evidence.enrich`](../PhilLib/Epistemology/EvidenceBase.lean#L20) · [`Evidence.enrichment_strict`](../PhilLib/Epistemology/EvidenceBase.lean#L57) · [Attribution](Derivations.md#origin-phillibevidencebase_iff) · [Strict](Graph.html#PhilLib.Evidence.enrichment_strict)

**Competing reading**  The enriched profile records the full knowledge set. Determination by that base is a weaker demand because fewer pairs must agree.

**Probe**  Compare constant and identifying descriptions before enrichment. Whether the added coordinate counts as mental remains a separate question.

<a id="scope-phillibepistemologyfalselemmas"></a>

### PhilLib.Epistemology.FalseLemmas

[`FalseLemmas.Clean`](../PhilLib/Epistemology/FalseLemmas.lean#L29) · [`FalseLemmas.independent_checks`](../PhilLib/Epistemology/FalseLemmas.lean#L162) · [Attribution](Derivations.md#origin-phillibfalselemmasaugmentation_strict) · [Independent](Graph.html#PhilLib.FalseLemmas.independent_checks)

**Definition**  The no-false-lemmas condition ranges over recorded premises. Direct perception can pass without any listed premises while a relevant error remains open.

**Probe**  Use the barn episode and vary which alternatives matter. Add an explicit false premise separately to test the two failure modes.

<a id="scope-phillibepistemologyfitchscope"></a>

### PhilLib.Epistemology.FitchScope

[`Epistemology.FitchScope.CommonGap`](../PhilLib/Epistemology/FitchScope.lean#L17) · [`Epistemology.FitchScope.bits_strict`](../PhilLib/Epistemology/FitchScope.lean#L78) · [Attribution](Derivations.md#origin-phillibepistemologyfitchscopebits_strict) · [Strict](Graph.html#PhilLib.Epistemology.FitchScope.bits_strict)

**Strength of assumptions**  A common gap requires one admitted truth missed by all observers at all dates. Separate gaps let the truth depend on the observer and date.

**Probe**  Switch on complementary sensors admitting only their two bits. Each observer misses something, but the pair covers both.

<a id="scope-phillibepistemologyframescope"></a>

### PhilLib.Epistemology.FrameScope

[`Epistemology.KD45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L20) · [`Epistemology.FrameScope.strict_of_distinct`](../PhilLib/Epistemology/FrameScope.lean#L42) · [Attribution](Derivations.md#origin-phillibepistemologyframescopesmall_agreement) · [Strict](Graph.html#PhilLib.Epistemology.FrameScope.strict_of_distinct)

**Model class**  Strictness requires two distinguishable points. Frame predicates alone impose no such size condition on the carrier.

**Probe**  Compare a fixed target on two points with a singleton. The small-carrier agreement blocks unconditional strictness.

<a id="scope-phillibepistemologygettier"></a>

### PhilLib.Epistemology.Gettier

[`Gettier.Knows`](../PhilLib/Epistemology/Gettier.lean#L32) · [`Gettier.Ford.jtb_insufficient`](../PhilLib/Epistemology/Gettier.lean#L137) · [Attribution](Derivations.md#origin-phillibgettierfordfalse_lemma)

**Competing reading**  Relevant alternatives and evidential normality are separate inputs. Failure of the analysis depends on the missed counterexample being relevant.

**Probe**  Keep the Ford disjunction true by luck and vary relevance alone. The model does not settle which worlds an epistemic standard must admit.

<a id="scope-phillibepistemologyinferentialreliability"></a>

### PhilLib.Epistemology.InferentialReliability

[`InferenceReliability.Conditional`](../PhilLib/Epistemology/InferentialReliability.lean#L36) · [`InferenceReliability.independent`](../PhilLib/Epistemology/InferentialReliability.lean#L80) · [Attribution](Derivations.md#origin-phillibinferencereliabilityall_true) · [Independent](Graph.html#PhilLib.InferenceReliability.independent)

**Strength of assumptions**  Conditional reliability selects true-input trials. Actual justification of the premises need not identify that subsample with the entire batch.

**Probe**  Hold actual support fixed and vary performance in the false-input rows. Compare the pooled and restricted proportions at the same cutoff.

<a id="scope-phillibepistemologyjeffrey"></a>

### PhilLib.Epistemology.Jeffrey

[`Credence.Rigid`](../PhilLib/Epistemology/Jeffrey.lean#L21) · [`Credence.sharp_strict`](../PhilLib/Epistemology/Jeffrey.lean#L102) · [Attribution](Derivations.md#origin-phillibcredencesharp_strict) · [Strict](Graph.html#PhilLib.Credence.sharp_strict)

**Direction of inference**  Keeping the two within-cell distributions fixed leaves their relative weights free. Learning one cell with certainty imposes a further restriction.

**Probe**  Increase the news weight from two thirds to four fifths. Check rigidity within each cell before testing whether the other cell has vanished.

<a id="scope-phillibepistemologyknowledge"></a>

### PhilLib.Epistemology.Knowledge

[`Epistemology.Knowable`](../PhilLib/Epistemology/Knowledge.lean#L56) · [`Epistemology.fitch_constructive`](../PhilLib/Epistemology/Knowledge.lean#L70) · [Attribution](Derivations.md#origin-phillibepistemologymoore_unknowable)

**Language and metalanguage**  The unrestricted predicate domain contains a truth asserting its own subject matter is unknown. The constructive argument rules out ignorance before eliminating double negation.

**Probe**  Restrict admissible contents and check closure under the Moore construction. Missing closure blocks that step without guaranteeing a nonomniscient model.

<a id="scope-phillibepistemologyknowledgebelief"></a>

### PhilLib.Epistemology.KnowledgeBelief

[`Epistemology.KD45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L20) · [`Epistemology.s4_kd45_independent`](../PhilLib/Epistemology/KnowledgeBelief.lean#L99) · [Attribution](Derivations.md#origin-phillibepistemologybiased_kd45) · [Independent](Graph.html#PhilLib.Epistemology.s4_kd45_independent)

**Definition**  The independence proof compares two conditions on a single relation. A model with distinct epistemic and doxastic relations poses a different question.

**Probe**  Check the four two-world frames first. Adding a bridge between separate relations requires fresh joint witnesses.

<a id="scope-phillibepistemologylearning"></a>

### PhilLib.Epistemology.Learning

[`PublicAnnouncement.LearnWhether`](../PhilLib/Epistemology/Learning.lean#L21) · [`PublicAnnouncement.whether_strict`](../PhilLib/Epistemology/Learning.lean#L51) · [Attribution](Derivations.md#origin-phillibpublicannouncementsuccess_learns) · [Strict](Graph.html#PhilLib.PublicAnnouncement.whether_strict)

**Language and metalanguage**  Learning whether a sentence holds after restriction allows its truth value to change. Learning the original truth demands more.

**Probe**  Use the Moore sentence. Settling it by removing ignorance can falsify it, so compare the two temporal evaluations explicitly.

<a id="scope-phillibepistemologymethodtracking"></a>

### PhilLib.Epistemology.MethodTracking

[`MethodTracking.Through`](../PhilLib/Epistemology/MethodTracking.lean#L35) · [`MethodTracking.independent`](../PhilLib/Epistemology/MethodTracking.lean#L119) · [Attribution](Derivations.md#origin-phillibmethodtrackingconstant_iff) · [Independent](Graph.html#PhilLib.MethodTracking.independent)

**Definition**  Continuing the same observation method changes the comparison class before choosing nearest worlds. Restricting a previously selected set could leave it empty.

**Probe**  Use the switching examples and compare both directions of disagreement with ordinary tracking. A constant method blocks this distinction.

<a id="scope-phillibepistemologypublicannouncement"></a>

### PhilLib.Epistemology.PublicAnnouncement

[`PublicAnnouncement.PreservesSeriality`](../PhilLib/Epistemology/PublicAnnouncement.lean#L42) · [`PublicAnnouncement.seriality_iff_reflexive`](../PhilLib/Epistemology/PublicAnnouncement.lean#L47) · [Attribution](Derivations.md#origin-phillibpublicannouncementseriality_iff_reflexive) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.seriality_iff_reflexive)

**Model class**  Seriality is tested only at surviving points after each announcement. The announcement language admits every singleton.

**Probe**  Announce just the actual world at a nonreflexive point. A coarser language might never isolate it and would require a new converse.

<a id="scope-phillibepistemologyregress"></a>

### PhilLib.Epistemology.Regress

[`Regress.Rooted`](../PhilLib/Epistemology/Regress.lean#L44) · [`Regress.termination_strict`](../PhilLib/Epistemology/Regress.lean#L114) · [Attribution](Derivations.md#origin-phillibregresstermination_iff) · [Strict](Graph.html#PhilLib.Regress.termination_strict)

**Strength of assumptions**  One finite path to basic support need not exhaust the possible defenses of a claim. Termination controls every route.

**Probe**  In the branching example follow the basic branch and then the unending branch from the same start. Forcing unique continuation would remove that particular witness.

<a id="scope-phillibepistemologyreliability"></a>

### PhilLib.Epistemology.Reliability

[`Reliability.Reliable`](../PhilLib/Epistemology/Reliability.lean#L55) · [`Reliability.generality`](../PhilLib/Epistemology/Reliability.lean#L149) · [Attribution](Derivations.md#origin-phillibreliabilitydemon_conflict) · [Incomparable](Graph.html#PhilLib.Reliability.generality)

**Competing reading**  A fixed cutoff is applied to observed tokens grouped by a process classifier. The population counted for a token changes with the classifier.

**Probe**  Keep tokens and threshold fixed and pool both subclasses. The two possible disagreements prevent inferring a uniform direction of bias.

<a id="scope-phillibepistemologyskepticism"></a>

### PhilLib.Epistemology.Skepticism

[`Skepticism.Effective`](../PhilLib/Epistemology/Skepticism.lean#L38) · [`Skepticism.Paddock.scrutiny_strict`](../PhilLib/Epistemology/Skepticism.lean#L141) · [Attribution](Derivations.md#origin-phillibskepticismpaddockadmissible) · [Strict](Graph.html#PhilLib.Skepticism.Paddock.scrutiny_strict)

**Direction of inference**  The effective range combines belief and relevance. Adding an already believed-possible alternative can leave that range unchanged.

**Probe**  In the paddock keep belief fixed and add the previously excluded mule. For strict loss identify a proposition that separates the new point from the old range.

<a id="scope-phillibepistemologystandards"></a>

### PhilLib.Epistemology.Standards

[`Standards.Matches`](../PhilLib/Epistemology/Standards.lean#L34) · [`Standards.conflict_iff`](../PhilLib/Epistemology/Standards.lean#L92) · [Attribution](Derivations.md#origin-phillibstandardsextension_iff) · [Equivalent](Graph.html#PhilLib.Standards.conflict_iff)

**Direction of inference**  Several recorded tokens of one content can disagree at a single case. That precludes a process extension even before evidential constraints enter.

**Probe**  Compare evidence duplicates, incompatible tokens of one case and contents with no recorded tokens.

<a id="scope-phillibepistemologytestimony"></a>

### PhilLib.Epistemology.Testimony

[`Testimony.Grounds`](../PhilLib/Epistemology/Testimony.lean#L201) · [`Testimony.inheritance_strict`](../PhilLib/Epistemology/Testimony.lean#L262) · [Attribution](Derivations.md#origin-phillibtestimonygenerated_iff) · [Strict](Graph.html#PhilLib.Testimony.inheritance_strict)

**Definition**  Prior justification labels an episode. It need not identify the particular grounds used by a later recipient.

**Probe**  Let a justified speaker and a newly justified hearer rely on different grounds. Compare the existence of a reason with transmission of the same reason.

<a id="scope-phillibepistemologytracking"></a>

### PhilLib.Epistemology.Tracking

[`Tracking.Safe`](../PhilLib/Epistemology/Tracking.lean#L38) · [`Tracking.Zoo.sensitivity_safety_separation`](../PhilLib/Epistemology/Tracking.lean#L152) · [Attribution](Derivations.md#origin-phillibtrackingzoozebra_not_safe_two)

**Model class**  Safety ranges over a fixed radius. Sensitivity selects nearest falsifying worlds even if none falls inside that radius.

**Probe**  Use the zebra and disguised-mule propositions at the same radius. Varying the radius separately shows why the selected error set matters.

<a id="scope-phillibepistemologytransmission"></a>

### PhilLib.Epistemology.Transmission

[`Testimony.PriorSource`](../PhilLib/Epistemology/Transmission.lean#L22) · [`Testimony.prior_strict`](../PhilLib/Epistemology/Transmission.lean#L59) · [Attribution](Derivations.md#origin-phillibtestimonyupstream_strict) · [Strict](Graph.html#PhilLib.Testimony.prior_strict)

**Competing reading**  Strict priority requires that information cannot flow back from the recipient to the source. Reachability alone accepts a circular source.

**Probe**  Inspect the two-way exchange before imposing acyclicity. Even a strict predecessor need not be the first speaker or know without testimony.

<a id="scope-phillibepistemologyvirtue"></a>

### PhilLib.Epistemology.Virtue

[`Virtue.Credit`](../PhilLib/Epistemology/Virtue.lean#L42) · [`Virtue.independent`](../PhilLib/Epistemology/Virtue.lean#L176) · [Attribution](Derivations.md#origin-phillibvirtuetrial_safe) · [Independent](Graph.html#PhilLib.Virtue.independent)

**Strength of assumptions**  Explanatory credit uses a designated route through an ability. Safety instead compares nearby outcomes at radius one.

**Probe**  Hold adroitness fixed in all four cases. Changing credit with the outcomes fixed tests whether explanatory success was implicitly identified with safety.

<a id="field-ethics"></a>

## Ethics

[Alternatives](SemanticAudit.md#scope-phillibethicsalternatives) · [Character](SemanticAudit.md#scope-phillibethicscharacter) · [CodeCost](SemanticAudit.md#scope-phillibethicscodecost) · [Complaints](SemanticAudit.md#scope-phillibethicscomplaints) · [Consequences](SemanticAudit.md#scope-phillibethicsconsequences) · [Control](SemanticAudit.md#scope-phillibethicscontrol) · [Dilemmas](SemanticAudit.md#scope-phillibethicsdilemmas) · [Distribution](SemanticAudit.md#scope-phillibethicsdistribution) · [DoubleEffect](SemanticAudit.md#scope-phillibethicsdoubleeffect) · [Involvement](SemanticAudit.md#scope-phillibethicsinvolvement) · [LiberalParadox](SemanticAudit.md#scope-phillibethicsliberalparadox) · [Obligation](SemanticAudit.md#scope-phillibethicsobligation) · [Population](SemanticAudit.md#scope-phillibethicspopulation) · [Reparation](SemanticAudit.md#scope-phillibethicsreparation) · [Rescue](SemanticAudit.md#scope-phillibethicsrescue) · [RightsScope](SemanticAudit.md#scope-phillibethicsrightsscope) · [SocialChoice](SemanticAudit.md#scope-phillibethicssocialchoice) · [Transfers](SemanticAudit.md#scope-phillibethicstransfers) · [UniversalLaw](SemanticAudit.md#scope-phillibethicsuniversallaw)

<a id="scope-phillibethicsalternatives"></a>

### PhilLib.Ethics.Alternatives

[`Agency.ActualSuffices`](../PhilLib/Ethics/Alternatives.lean#L103) · [`Agency.pap_conflict`](../PhilLib/Ethics/Alternatives.lean#L108) · [Attribution](Derivations.md#origin-phillibagencypap_conflict) · [Conflict](Graph.html#PhilLib.Agency.pap_conflict)

**Strength of assumptions**  The sufficiency premise grants responsibility in every unblocked case. PAP itself only requires an alternative when responsibility is attributed.

**Probe**  Restrict responsibility to unblocked cases with a genuine alternative. The open case can still qualify while the standby case drops out and PAP survives.

<a id="scope-phillibethicscharacter"></a>

### PhilLib.Ethics.Character

[`Character.Disposed`](../PhilLib/Ethics/Character.lean#L24) · [`Character.coverage`](../PhilLib/Ethics/Character.lean#L36) · [Attribution](Derivations.md#origin-phillibcharactercoverage) · [Equivalent](Graph.html#PhilLib.Character.coverage)

**Definition**  Disposition means performing well in every circumstance, and represented profiles need obey no stability law across similar circumstances.

**Probe**  Leave out one circumstance and set only its motivational condition to false. Agreement on all observed episodes still leaves disposition undecided.

<a id="scope-phillibethicscodecost"></a>

### PhilLib.Ethics.CodeCost

[`Consequences.Net`](../PhilLib/Ethics/CodeCost.lean#L15) · [`Consequences.net_separable`](../PhilLib/Ethics/CodeCost.lean#L38) · [Attribution](Derivations.md#origin-phillibconsequencesconstant_cost) · [Equivalent](Graph.html#PhilLib.Consequences.net_separable)

**Strength of assumptions**  The separation proof assumes additive teaching costs and admissibility of every single-coordinate replacement of an available code.

**Probe**  Allow only uniform pairs and let opposite actions maximize each coordinate. A uniform code can be optimal within the restricted menu while one component falls short of its separate maximum.

<a id="scope-phillibethicscomplaints"></a>

### PhilLib.Ethics.Complaints

[`Complaints.Reject`](../PhilLib/Ethics/Complaints.lean#L12) · [`Complaints.minimax`](../PhilLib/Ethics/Complaints.lean#L26) · [Attribution](Derivations.md#origin-phillibcomplaintsmatched) · [Equivalent](Graph.html#PhilLib.Complaints.minimax)

**Strength of assumptions**  One objection must strictly exceed every objection to an alternative for rejection. Converting this to minimax requires an attained maximum for each proposal.

**Probe**  Index objections by natural numbers and give objection i strength i at every proposal. Matching can hold without any strongest objection to use in minimax.

<a id="scope-phillibethicsconsequences"></a>

### PhilLib.Ethics.Consequences

[`Consequences.Optimal`](../PhilLib/Ethics/Consequences.lean#L60) · [`Consequences.uniform_conflict`](../PhilLib/Ethics/Consequences.lean#L79) · [Attribution](Derivations.md#origin-phillibconsequencesseparable) · [Conflict](Graph.html#PhilLib.Consequences.uniform_conflict)

**Competing reading**  A uniform code must prescribe the same action in both situations. The example weights the advantage in the second situation more heavily.

**Probe**  Drop uniformity and use the first local optimum paired with the second local optimum. The conflict in the restricted menu does not establish general incompatibility between codes and local choice.

<a id="scope-phillibethicscontrol"></a>

### PhilLib.Ethics.Control

[`Deontic.Ensure`](../PhilLib/Ethics/Control.lean#L21) · [`Deontic.control_strict`](../PhilLib/Ethics/Control.lean#L77) · [Attribution](Derivations.md#origin-phillibdeonticcontrol_iff) · [Strict](Graph.html#PhilLib.Deontic.control_strict)

**Direction of inference**  Ensuring a proposition requires a nonempty option whose every outcome satisfies it. The possibility test needs only one favorable outcome.

**Probe**  Make every option reach both Boolean worlds and designate just one as ideal. The ideal world remains possible, yet no option guarantees arrival there.

<a id="scope-phillibethicsdilemmas"></a>

### PhilLib.Ethics.Dilemmas

[`Deontic.Dilemma`](../PhilLib/Ethics/Dilemmas.lean#L81) · [`Deontic.box_dilemma_iff`](../PhilLib/Ethics/Dilemmas.lean#L91) · [Attribution](Derivations.md#origin-phillibdeonticbox_agglomerates) · [Equivalent](Graph.html#PhilLib.Deontic.box_dilemma_iff)

**Model class**  Incompatible duties must each be realizable somewhere. A normal box forces all its obligations to hold together at any successor.

**Probe**  Check a dead end over two points, then over a singleton. Both make boxes vacuous, but only the former admits two disjoint nonempty alternatives.

<a id="scope-phillibethicsdistribution"></a>

### PhilLib.Ethics.Distribution

[`Distribution.Diminishing`](../PhilLib/Ethics/Distribution.lean#L124) · [`Distribution.diminishing_iff_transfers`](../PhilLib/Ethics/Distribution.lean#L133) · [Attribution](Derivations.md#origin-phillibdistributiondiminishing_iff_transfers) · [Equivalent](Graph.html#PhilLib.Distribution.diminishing_iff_transfers)

**Model class**  The increment comparison uses natural subtraction on a bounded strictly increasing schedule. Only unit transfers between ordered levels are tested.

**Probe**  With an upper bound of one there is no eligible pair of indices. At bound two the transfer from (0,2) to (1,1) already distinguishes a linear scale from one with smaller second increment.

<a id="scope-phillibethicsdoubleeffect"></a>

### PhilLib.Ethics.DoubleEffect

[`DoubleEffect.Direct`](../PhilLib/Ethics/DoubleEffect.lean#L27) · [`DoubleEffect.mediation_iff`](../PhilLib/Ethics/DoubleEffect.lean#L38) · [Attribution](Derivations.md#origin-phillibdoubleeffectmeans_block) · [Equivalent](Graph.html#PhilLib.DoubleEffect.mediation_iff)

**Strength of assumptions**  Direct excludes causal mediation of the good by the harm. Eliminating this check assumes that mediation would register the harm among adopted means.

**Probe**  Let harm mediate success without appearing in the plan. A merely foreseen byproduct can then pass the intention check while failing Direct.

<a id="scope-phillibethicsinvolvement"></a>

### PhilLib.Ethics.Involvement

[`DoubleEffect.DirectAgency`](../PhilLib/Ethics/Involvement.lean#L26) · [`DoubleEffect.common_strict`](../PhilLib/Ethics/Involvement.lean#L59) · [Attribution](Derivations.md#origin-phillibdoubleeffectcommon) · [Strict](Graph.html#PhilLib.DoubleEffect.common_strict)

**Direction of inference**  Strategic involvement and contribution to injury must coincide in one episode. Having the same victim does not impose that identity.

**Probe**  Use two episodes with one victim, only the first strategic and only the second contributing. Requiring one involvement per person blocks this witness.

<a id="scope-phillibethicsliberalparadox"></a>

### PhilLib.Ethics.LiberalParadox

[`SocialChoice.Sen.LewdRight`](../PhilLib/Ethics/LiberalParadox.lean#L33) · [`SocialChoice.Sen.liberal_paradox`](../PhilLib/Ethics/LiberalParadox.lean#L59) · [Attribution](Derivations.md#origin-phillibsocialchoicesensame_constraints) · [Trilemma](Graph.html#PhilLib.SocialChoice.Sen.liberal_paradox)

**Model class**  Rights protect two fixed pairs on one book profile. The compared social outputs are already restricted to strict rankings.

**Probe**  Take just the three forced victories as the social relation. This meets the edge demands but cycles, so loosening strict ranking to asymmetry changes the obstruction.

<a id="scope-phillibethicsobligation"></a>

### PhilLib.Ethics.Obligation

[`Deontic.Monadic`](../PhilLib/Ethics/Obligation.lean#L19) · [`Deontic.monadic_inconsistent`](../PhilLib/Ethics/Obligation.lean#L30) · [Attribution](Derivations.md#origin-phillibdeonticno_ideal)

**Strength of assumptions**  Both the primary duty and the conditional within the obligation use one ideal relation. The inconsistency conclusion additionally assumes seriality.

**Probe**  Set the ideal relation empty and the actual act to noncompliance. Every box then holds vacuously, exposing why the derivation first rules out successors.

<a id="scope-phillibethicspopulation"></a>

### PhilLib.Ethics.Population

[`Population.extend`](../PhilLib/Ethics/Population.lean#L64) · [`Population.mere_addition_reversal`](../PhilLib/Ethics/Population.lean#L112) · [Attribution](Derivations.md#origin-phillibpopulationlarger_critical_total) · [Reversal](Graph.html#PhilLib.Population.mere_addition_reversal)

**Definition**  An addition increases headcount and the old total by the stated amounts. The record cannot say whether any earlier person has lost welfare.

**Probe**  Start with two lives at five and add one at one. Totals and means cannot distinguish this from changing the earlier lives to four and six while keeping the added life at one.

<a id="scope-phillibethicsreparation"></a>

### PhilLib.Ethics.Reparation

[`Deontic.DetachAt`](../PhilLib/Ethics/Reparation.lean#L14) · [`Deontic.unrestricted_iff`](../PhilLib/Ethics/Reparation.lean#L29) · [Attribution](Derivations.md#origin-phillibdeonticdetach_iff) · [Equivalent](Graph.html#PhilLib.Deontic.unrestricted_iff)

**Model class**  Unrestricted detachment tests every condition and consequent with the same ranking for unconditional and restricted optima.

**Probe**  Try the singleton containing the actual world as both condition and consequent. If the language cannot isolate this world, the argument forcing each optimum to coincide with it requires another test.

<a id="scope-phillibethicsrescue"></a>

### PhilLib.Ethics.Rescue

[`Complaints.Count`](../PhilLib/Ethics/Rescue.lean#L27) · [`Complaints.numbers_iff`](../PhilLib/Ethics/Rescue.lean#L43) · [Attribution](Derivations.md#origin-phillibcomplaintsequal_peak) · [Equivalent](Graph.html#PhilLib.Complaints.numbers_iff)

**Competing reading**  Each unrescued person receives a loss of one and both groups are occupied. The numerical rule breaks ties within the acceptable options.

**Probe**  At sizes one and two the worst individual loss is unchanged by the decision. Giving the smaller group a higher loss changes the complaint comparison before tie breaking.

<a id="scope-phillibethicsrightsscope"></a>

### PhilLib.Ethics.RightsScope

[`SocialChoice.Sen.RightsScope.Coherent`](../PhilLib/Ethics/RightsScope.lean#L163) · [`SocialChoice.Sen.RightsScope.strict_domains`](../PhilLib/Ethics/RightsScope.lean#L289) · [Attribution](Derivations.md#origin-phillibsocialchoicesenrightsscoperequired_iia) · [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_domains)

**Language and metalanguage**  Safety concerns one profile, whereas coherence compares endpoint votes across profiles on a domain. A strict rule with pairwise independence must pass both tests.

**Probe**  Choose two safe profiles with equal endpoint votes and opposite forced chains. Separate completions work locally, but assigning different endpoint orders would violate independence.

<a id="scope-phillibethicssocialchoice"></a>

### PhilLib.Ethics.SocialChoice

[`SocialChoice.Condorcet.social`](../PhilLib/Ethics/SocialChoice.lean#L141) · [`SocialChoice.Condorcet.cycle`](../PhilLib/Ethics/SocialChoice.lean#L145) · [Attribution](Derivations.md#origin-phillibsocialchoicecondorcetindividual_orders)

**Model class**  The social relation uses three specific strict orders and the two-out-of-three rule. The theorem exhibits a cycle at that profile.

**Probe**  Replace all ballots by the first order. The majority then coincides with that order, so the example refutes a universal transitivity guarantee without forcing cycles at all profiles.

<a id="scope-phillibethicstransfers"></a>

### PhilLib.Ethics.Transfers

[`Distribution.Aligned`](../PhilLib/Ethics/Transfers.lean#L15) · [`Distribution.crossing_strict`](../PhilLib/Ethics/Transfers.lean#L50) · [Attribution](Derivations.md#origin-phillibdistributionaligned_or_swap) · [Strict](Graph.html#PhilLib.Distribution.crossing_strict)

**Competing reading**  Alignment preserves the relative ranking of the two named persons. A rise in the minimum at fixed sum can otherwise reverse their positions.

**Probe**  Compare (3,1) with (0,4). The minimum rises, but the named recipient overtakes the donor. Swapping the proposed allocation tests whether anonymity removes this distinction.

<a id="scope-phillibethicsuniversallaw"></a>

### PhilLib.Ethics.UniversalLaw

[`UniversalLaw.SelfDefeat`](../PhilLib/Ethics/UniversalLaw.lean#L25) · [`UniversalLaw.viable_iff`](../PhilLib/Ethics/UniversalLaw.lean#L30) · [Attribution](Derivations.md#origin-phillibuniversallawviable_iff) · [Equivalent](Graph.html#PhilLib.UniversalLaw.viable_iff)

**Strength of assumptions**  Self-defeat needs a successful lone adopter. The equivalence restricts the domain to maxims effective for every individual acting alone.

**Probe**  Let everyone be triggered and success always fail on a nonempty domain. No private exception succeeds, yet universal adoption also fails.

<a id="field-foundations"></a>

## Foundations

[Alignment](SemanticAudit.md#scope-phillibfoundationsalignment) · [Reflection](SemanticAudit.md#scope-phillibfoundationsreflection) · [Regions](SemanticAudit.md#scope-phillibfoundationsregions) · [Semantics](SemanticAudit.md#scope-phillibfoundationssemantics) · [Translation](SemanticAudit.md#scope-phillibfoundationstranslation) · [WitnessTransfer](SemanticAudit.md#scope-phillibfoundationswitnesstransfer)

<a id="scope-phillibfoundationsalignment"></a>

### PhilLib.Foundations.Alignment

[`Semantics.Alignment`](../PhilLib/Foundations/Alignment.lean#L17) · [`Semantics.Alignment.representable_iff`](../PhilLib/Foundations/Alignment.lean#L51) · [Attribution](Derivations.md#origin-phillibsemanticsalignmentrepresentable_iff)

**Model class**  A common presentation can omit models on either side. An extensional reconstruction on observed cases need not fix an extension elsewhere.

**Probe**  Test a missing right point, a joined class with no points and a pair of scales with the same ordinal ranking.

<a id="scope-phillibfoundationsreflection"></a>

### PhilLib.Foundations.Reflection

[`Semantics.Translation.Isolates`](../PhilLib/Foundations/Reflection.lean#L18) · [`Semantics.Translation.expansion_iff`](../PhilLib/Foundations/Reflection.lean#L38) · [Attribution](Derivations.md#origin-phillibsemanticstranslationconservative_iff) · [Equivalent](Graph.html#PhilLib.Semantics.Translation.expansion_iff)

**Strength of assumptions**  Every premise model must uniquely falsify some single sentence among the premise models. Different models merely disagreeing somewhere gives less control.

**Probe**  Remove the model making both old letters true. Each letter still has a countermodel among the two remaining valuations, so reflection alone cannot recover that specific model.

<a id="scope-phillibfoundationsregions"></a>

### PhilLib.Foundations.Regions

[`Comparison.constraintAt`](../PhilLib/Foundations/Regions.lean#L51) · [`Comparison.matrix_iff`](../PhilLib/Foundations/Regions.lean#L83) · [Attribution](Derivations.md#origin-phillibcomparisonmatrix_iff)

**Language and metalanguage**  Truth of each modeled position is a proposition in the metalanguage. A region records existence of a model with two verdicts.

**Probe**  Permit an empty class and jointly false positions. Then keep a strict comparison fixed and vary whether its two positions exhaust the cases.

<a id="scope-phillibfoundationssemantics"></a>

### PhilLib.Foundations.Semantics

[`Semantics.Consequence`](../PhilLib/Foundations/Semantics.lean#L33) · [`Semantics.vacuous`](../PhilLib/Foundations/Semantics.lean#L96) · [Attribution](Derivations.md#origin-phillibsemanticsweaken)

**Language and metalanguage**  Semantic consequence universally quantifies over premise models. The metalanguage allows the class of those models to be empty independently of any object calculus.

**Probe**  Use a premise with no satisfying interpretation. All sentences follow semantically, but derivability in a given calculus still needs a connection such as completeness.

<a id="scope-phillibfoundationstranslation"></a>

### PhilLib.Foundations.Translation

[`Semantics.Translation.ProofConservative`](../PhilLib/Foundations/Translation.lean#L52) · [`Semantics.Translation.proof_conservative`](../PhilLib/Foundations/Translation.lean#L121) · [Attribution](Derivations.md#origin-phillibsemanticstranslationconservative_of_expansions)

**Language and metalanguage**  The statement moves between semantic preservation and derivability using soundness and completeness of both calculi.

**Probe**  Use the identity translation and keep the source calculus equal to semantic consequence while the target derives nothing. Any premise gives a missing derivation despite semantic agreement.

<a id="scope-phillibfoundationswitnesstransfer"></a>

### PhilLib.Foundations.WitnessTransfer

[`Comparison.Hits`](../PhilLib/Foundations/WitnessTransfer.lean#L20) · [`Comparison.trilemma_iff_hits`](../PhilLib/Foundations/WitnessTransfer.lean#L40) · [Attribution](Derivations.md#origin-phillibcomparisonseparation_iff_hits)

**Model class**  Pullback evaluates each old commitment at the represented model. A jointly impossible triple remains impossible even on the empty domain.

**Probe**  Omit one pair witness and check whether the remaining incompatibility still qualifies as a trilemma.

<a id="field-language"></a>

## Language

[BeliefContent](SemanticAudit.md#scope-philliblanguagebeliefcontent) · [Boundaries](SemanticAudit.md#scope-philliblanguageboundaries) · [Character](SemanticAudit.md#scope-philliblanguagecharacter) · [DescriptionSyntax](SemanticAudit.md#scope-philliblanguagedescriptionsyntax) · [Descriptions](SemanticAudit.md#scope-philliblanguagedescriptions) · [Designation](SemanticAudit.md#scope-philliblanguagedesignation) · [Externalism](SemanticAudit.md#scope-philliblanguageexternalism) · [FirstOrderBridge](SemanticAudit.md#scope-philliblanguagefirstorderbridge) · [FixedPointTruth](SemanticAudit.md#scope-philliblanguagefixedpointtruth) · [GodelSchmidt](SemanticAudit.md#scope-philliblanguagegodelschmidt) · [Implicature](SemanticAudit.md#scope-philliblanguageimplicature) · [InferentialRole](SemanticAudit.md#scope-philliblanguageinferentialrole) · [MaterialInference](SemanticAudit.md#scope-philliblanguagematerialinference) · [PartialDesignation](SemanticAudit.md#scope-philliblanguagepartialdesignation) · [Projection](SemanticAudit.md#scope-philliblanguageprojection) · [ProjectionOrders](SemanticAudit.md#scope-philliblanguageprojectionorders) · [ProjectionSyntax](SemanticAudit.md#scope-philliblanguageprojectionsyntax) · [Reference](SemanticAudit.md#scope-philliblanguagereference) · [RevisionTruth](SemanticAudit.md#scope-philliblanguagerevisiontruth) · [SecondaryImplicature](SemanticAudit.md#scope-philliblanguagesecondaryimplicature) · [SpeechActs](SemanticAudit.md#scope-philliblanguagespeechacts) · [Support](SemanticAudit.md#scope-philliblanguagesupport) · [Tarski](SemanticAudit.md#scope-philliblanguagetarski) · [Transmission](SemanticAudit.md#scope-philliblanguagetransmission) · [Truth](SemanticAudit.md#scope-philliblanguagetruth) · [TruthConditions](SemanticAudit.md#scope-philliblanguagetruthconditions) · [TruthSupport](SemanticAudit.md#scope-philliblanguagetruthsupport) · [Uptake](SemanticAudit.md#scope-philliblanguageuptake) · [Vagueness](SemanticAudit.md#scope-philliblanguagevagueness)

<a id="scope-philliblanguagebeliefcontent"></a>

### PhilLib.Language.BeliefContent

[`Language.BeliefContent.projected`](../PhilLib/Language/BeliefContent.lean#L18) · [`Language.BeliefContent.tracking_iff`](../PhilLib/Language/BeliefContent.lean#L55) · [Attribution](Derivations.md#origin-philliblanguagebeliefcontentprojected_iff)

**Model class**  A speaker has a live possibility. Only predicates of the selected description are tested against observation.

**Probe**  Collapse two live worlds to one description and compare the result with unrestricted predication.

<a id="scope-philliblanguageboundaries"></a>

### PhilLib.Language.Boundaries

[`Vagueness.Tolerant`](../PhilLib/Language/Boundaries.lean#L33) · [`Vagueness.sorites_minimal`](../PhilLib/Language/Boundaries.lean#L46) · [Attribution](Derivations.md#origin-phillibvaguenesssorites) · [MinimalConflict](Graph.html#PhilLib.Vagueness.sorites_minimal)

**Strength of assumptions**  Tolerance transfers a positive verdict in one direction at every step below a strictly positive bound. It allows no exception even at borderline cases.

**Probe**  Choose one transition where the predicate stops holding. This keeps the two endpoint claims and shows why the universal step premise matters.

<a id="scope-philliblanguagecharacter"></a>

### PhilLib.Language.Character

[`Language.Character.Direct`](../PhilLib/Language/Character.lean#L31) · [`Language.Character.direct_strict`](../PhilLib/Language/Character.lean#L73) · [Attribution](Derivations.md#origin-philliblanguagecharacterrigid_descriptive_copy) · [Strict](Graph.html#PhilLib.Language.Character.direct_strict)

**Language and metalanguage**  Directness inspects a content constructor. Rigidity inspects the denotation across circumstances while holding the context fixed.

**Probe**  Replace an object contribution by a singleton description of that same object. Denotational tests agree, but the constructor test separates them in any available context.

<a id="scope-philliblanguagedescriptionsyntax"></a>

### PhilLib.Language.DescriptionSyntax

[`Language.Monadic.description`](../PhilLib/Language/DescriptionSyntax.lean#L77) · [`Language.Monadic.narrow_strict`](../PhilLib/Language/DescriptionSyntax.lean#L117) · [Attribution](Derivations.md#origin-philliblanguagemonadicscope_iff) · [Strict](Graph.html#PhilLib.Language.Monadic.narrow_strict)

**Language and metalanguage**  The negative description embeds negation on the final predication inside an existence and uniqueness claim. Negating the entire sentence places it outside both constraints.

**Probe**  Give the descriptive predicate an empty extension. Wide negation holds, while the internal negative predication still needs a unique witness.

<a id="scope-philliblanguagedescriptions"></a>

### PhilLib.Language.Descriptions

[`Language.Description.Re`](../PhilLib/Language/Descriptions.lean#L73) · [`Language.Description.scope_iff_rigid`](../PhilLib/Language/Descriptions.lean#L85) · [Attribution](Derivations.md#origin-philliblanguagedescriptiondicto_iff) · [Equivalent](Graph.html#PhilLib.Language.Description.scope_iff_rigid)

**Model class**  The description structure supplies a unique bearer in each world. The de re reading fixes one bearer and tests it in every circumstance.

**Probe**  Admit a world without a satisfier. This falls outside the structure, and a partial account must decide whether absence blocks the test or merely restricts it.

<a id="scope-philliblanguagedesignation"></a>

### PhilLib.Language.Designation

[`Language.Designation.GuardedCode`](../PhilLib/Language/Designation.lean#L23) · [`Language.Designation.guarded_iff`](../PhilLib/Language/Designation.lean#L51) · [Attribution](Derivations.md#origin-philliblanguagedesignationgraph_iff) · [Equivalent](Graph.html#PhilLib.Language.Designation.guarded_iff)

**Model class**  The test quantifies over all world-indexed predications with access to every world. A poorer language can fail to detect multiplicity.

**Probe**  Give the subject two counterparts at one world, hide their difference by restricting predicates and vary access.

<a id="scope-philliblanguageexternalism"></a>

### PhilLib.Language.Externalism

[`Language.Externalism.Twins`](../PhilLib/Language/Externalism.lean#L29) · [`Language.Externalism.twin_trilemma`](../PhilLib/Language/Externalism.lean#L98) · [Attribution](Derivations.md#origin-philliblanguageexternalismtwins_variation) · [Trilemma](Graph.html#PhilLib.Language.Externalism.twin_trilemma)

**Competing reading**  Twin cases agree on the designated state while differing in extension. The choice of what goes into that state controls whether the twin premise is realizable.

**Probe**  Enlarge the state with the extension itself. This prevents twins and therefore removes one of the three individually realizable commitments from consideration.

<a id="scope-philliblanguagefirstorderbridge"></a>

### PhilLib.Language.FirstOrderBridge

[`Language.Monadic.dependent`](../PhilLib/Language/FirstOrderBridge.lean#L81) · [`Language.Monadic.quantifier_strict`](../PhilLib/Language/FirstOrderBridge.lean#L97) · [Attribution](Derivations.md#origin-philliblanguagemonadicorders) · [Strict](Graph.html#PhilLib.Language.Monadic.quantifier_strict)

**Direction of inference**  The bound variable of the inner existential can depend on the outer universal. Moving it to the front imposes one common choice.

**Probe**  Use equality as the binary relation on two objects. Each object supplies itself, yet no single object works for both.

<a id="scope-philliblanguagefixedpointtruth"></a>

### PhilLib.Language.FixedPointTruth

[`Language.FixedPointTruth.Grounded`](../PhilLib/Language/FixedPointTruth.lean#L197) · [`Language.FixedPointTruth.grounded_iff`](../PhilLib/Language/FixedPointTruth.lean#L200) · [Attribution](Derivations.md#origin-philliblanguagefixedpointtruthgrounded_iff) · [Equivalent](Graph.html#PhilLib.Language.FixedPointTruth.grounded_iff)

**Model class**  Groundedness asks for a settled value at the least support assignment. Finite syntax allows the supporting stages for immediate constituents to be bounded together.

**Probe**  Consider adding a universal report over names whose first supporting stages are unbounded. Its support would require a new argument at the limit.

<a id="scope-philliblanguagegodelschmidt"></a>

### PhilLib.Language.GodelSchmidt

[`Language.GodelSchmidt.relay`](../PhilLib/Language/GodelSchmidt.lean#L45) · [`Language.GodelSchmidt.discovery_conflict`](../PhilLib/Language/GodelSchmidt.lean#L139) · [Attribution](Derivations.md#origin-philliblanguagegodelschmidtdescription_iff) · [Conflict](Graph.html#PhilLib.Language.GodelSchmidt.discovery_conflict)

**Definition**  The initial naming picks out Gödel. Both readings accept a teacher’s borrowing. One also treats the learner’s borrowing as successful. The other requires a unique satisfier of one description at the learner’s use. Discovery and public credit are separate facts.

**Probe**  Describing the person who receives public credit restores agreement until credit shifts to Schmidt. If nobody discovers the result, the descriptive test lacks an assignment while the relay continues to name Gödel.

<a id="scope-philliblanguageimplicature"></a>

### PhilLib.Language.Implicature

[`Language.Implicature.Settled`](../PhilLib/Language/Implicature.lean#L54) · [`Language.Implicature.opinionated_iff`](../PhilLib/Language/Implicature.lean#L64) · [Attribution](Derivations.md#origin-philliblanguageimplicaturefewer_alternatives) · [Equivalent](Graph.html#PhilLib.Language.Implicature.opinionated_iff)

**Direction of inference**  Lacking belief in an alternative is weaker than believing its negation. A settled opinion closes the gap on a nonempty information state.

**Probe**  Retain a world satisfying the alternative and another falsifying it. Weak exclusion holds while the stronger inference fails.

<a id="scope-philliblanguageinferentialrole"></a>

### PhilLib.Language.InferentialRole

[`Language.InferentialRole.Practice`](../PhilLib/Language/InferentialRole.lean#L17) · [`Language.InferentialRole.role_iff`](../PhilLib/Language/InferentialRole.lean#L40) · [Attribution](Derivations.md#origin-philliblanguageinferentialrolerole_iff) · [Equivalent](Graph.html#PhilLib.Language.InferentialRole.role_iff)

**Definition**  The practice already requires identity and chaining of licenses. These make mutual derivability sufficient for agreement in all incoming and outgoing unary roles.

**Probe**  Drop chaining and allow two mutually licensed expressions with only one licensed to a third. The role test then sees an asymmetry that mutual licensing misses.

<a id="scope-philliblanguagematerialinference"></a>

### PhilLib.Language.MaterialInference

[`Language.MaterialInference.generated`](../PhilLib/Language/MaterialInference.lean#L50) · [`Language.MaterialInference.jointly_strict`](../PhilLib/Language/MaterialInference.lean#L101) · [Attribution](Derivations.md#origin-philliblanguagematerialinferencerecovers) · [Strict](Graph.html#PhilLib.Language.MaterialInference.jointly_strict)

**Strength of assumptions**  Every generated inference must originate in one premise. This restricts the use of multiple premises even when the practice is monotone.

**Probe**  Let two letters jointly license a third while neither does so alone. The singleton fragment cannot recover the joint license.

<a id="scope-philliblanguagepartialdesignation"></a>

### PhilLib.Language.PartialDesignation

[`Language.PartialDesignation.Stable`](../PhilLib/Language/PartialDesignation.lean#L18) · [`Language.PartialDesignation.disappearance`](../PhilLib/Language/PartialDesignation.lean#L83) · [Attribution](Derivations.md#origin-philliblanguagepartialdesignationrequired_iff) · [Strict](Graph.html#PhilLib.Language.PartialDesignation.disappearance)

**Direction of inference**  Stability compares only pairs of successful designations. It leaves the availability of a bearer at another accessible world unspecified.

**Probe**  Give one world a bearer and the other no bearer, with universal access. Stability survives while the availability requirement fails.

<a id="scope-philliblanguageprojection"></a>

### PhilLib.Language.Projection

[`Language.Projection.middle`](../PhilLib/Language/Projection.lean#L32) · [`Language.Projection.order_independent`](../PhilLib/Language/Projection.lean#L114) · [Attribution](Derivations.md#origin-philliblanguageprojectionweak_iff) · [Independent](Graph.html#PhilLib.Language.Projection.order_independent)

**Competing reading**  The sequential conjunction can receive negative support from the first input alone. A negative second input needs a positive first input to do the same work.

**Probe**  Put a false value before a gap and then exchange the operands. Definedness changes, even with the same two inputs.

<a id="scope-philliblanguageprojectionorders"></a>

### PhilLib.Language.ProjectionOrders

[`Language.ProjectionOrders.Uniform`](../PhilLib/Language/ProjectionOrders.lean#L73) · [`Language.ProjectionOrders.uniform_strict`](../PhilLib/Language/ProjectionOrders.lean#L105) · [Attribution](Derivations.md#origin-philliblanguageprojectionordersuniform_strict) · [Strict](Graph.html#PhilLib.Language.ProjectionOrders.uniform_strict)

**Strength of assumptions**  A uniform license chooses an order for the entire context. A pointwise strong evaluation can rely on a different order in each world.

**Probe**  Use two worlds with false and missing inputs in opposite positions. Each world permits an order, but neither order works everywhere.

<a id="scope-philliblanguageprojectionsyntax"></a>

### PhilLib.Language.ProjectionSyntax

[`Language.Projection.Interchangeable`](../PhilLib/Language/ProjectionSyntax.lean#L50) · [`Language.Projection.substitution_iff`](../PhilLib/Language/ProjectionSyntax.lean#L55) · [Attribution](Derivations.md#origin-philliblanguageprojectioneval_subst) · [Equivalent](Graph.html#PhilLib.Language.Projection.substitution_iff)

**Language and metalanguage**  Interchangeability quantifies over formula contexts and observes only positive support. Negation inside the context makes negative support observable as well.

**Probe**  Compare a gap with a false value. They agree on the positive observation at the bare hole and diverge when the hole is negated.

<a id="scope-philliblanguagereference"></a>

### PhilLib.Language.Reference

[`Language.Venus.recognized`](../PhilLib/Language/Reference.lean#L46) · [`Language.Venus.recognition_not_extensional`](../PhilLib/Language/Reference.lean#L49) · [Attribution](Derivations.md#origin-philliblanguagesubstitutable)

**Definition**  Recognition takes a guise as its argument. The designated observer recognizes the morning presentation alone, so sensitivity to presentation is put into the example.

**Probe**  Give both guises the same recognition verdict. Co-reference alone leaves both policies open and cannot force a distinction for every observer.

<a id="scope-philliblanguagerevisiontruth"></a>

### PhilLib.Language.RevisionTruth

[`Language.RevisionTruth.Agreed`](../PhilLib/Language/RevisionTruth.lean#L64) · [`Language.RevisionTruth.agreed_strict`](../PhilLib/Language/RevisionTruth.lean#L166) · [Attribution](Derivations.md#origin-philliblanguagerevisiontruthreport_delay) · [Strict](Graph.html#PhilLib.Language.RevisionTruth.agreed_strict)

**Strength of assumptions**  Eventual agreement chooses one answer before varying initial hypotheses. Each run may have its own stabilization time.

**Probe**  Initialize a self-affirming name once as true and once as false. Each trajectory stays constant but they disagree permanently.

<a id="scope-philliblanguagesecondaryimplicature"></a>

### PhilLib.Language.SecondaryImplicature

[`Language.SecondaryImplicature.Secondary`](../PhilLib/Language/SecondaryImplicature.lean#L31) · [`Language.SecondaryImplicature.jointly_impossible`](../PhilLib/Language/SecondaryImplicature.lean#L112) · [Attribution](Derivations.md#origin-philliblanguagesecondaryimplicatureseparately) · [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.jointly_impossible)

**Direction of inference**  Secondary exclusion checks compatibility separately for each alternative. The supporting information state can change with the proposed exclusion.

**Probe**  Let three alternatives name three exhaustive singletons. Each can be excluded on its own, yet excluding them jointly leaves no live world.

<a id="scope-philliblanguagespeechacts"></a>

### PhilLib.Language.SpeechActs

[`Language.SpeechActs.Felicitous`](../PhilLib/Language/SpeechActs.lean#L65) · [`Language.SpeechActs.promise_independent`](../PhilLib/Language/SpeechActs.lean#L135) · [Attribution](Derivations.md#origin-philliblanguagespeechactspromise_iff) · [Independent](Graph.html#PhilLib.Language.SpeechActs.promise_independent)

**Competing reading**  Felicity combines eligibility, preparation and sincerity. Actual satisfaction of the promised outcome is evaluated separately.

**Probe**  Hold ability and content fixed and vary sincere intention independently of later performance. A further premise linking intention to success would exclude some of the four cases.

<a id="scope-philliblanguagesupport"></a>

### PhilLib.Language.Support

[`SemanticSupport.parts`](../PhilLib/Language/Support.lean#L53) · [`SemanticSupport.loses_disjunction`](../PhilLib/Language/Support.lean#L67) · [Attribution](Derivations.md#origin-phillibsemanticsupportnegated_support)

**Language and metalanguage**  The two support summaries forget which precisifications satisfy the corresponding disjuncts. Supertruth still evaluates their disjunction at each common precisification.

**Probe**  Compare a borderline predicate disjoined with itself and with its negation. The marginal supports agree while only the latter must hold everywhere.

<a id="scope-philliblanguagetarski"></a>

### PhilLib.Language.Tarski

[`Language.Tarski.Adequate`](../PhilLib/Language/Tarski.lean#L42) · [`Language.Tarski.atomic_strict`](../PhilLib/Language/Tarski.lean#L74) · [Attribution](Derivations.md#origin-philliblanguagetarskicopy_truth) · [Strict](Graph.html#PhilLib.Language.Tarski.atomic_strict)

**Language and metalanguage**  The truth predicate ranges over names of formulas from a lower language. Adequacy compares the truth attribution with the copied formula for every such name.

**Probe**  Fix the correct verdict on atomic names while assigning an incorrect value to a negation. Atomic agreement does not enforce the full typed schema.

<a id="scope-philliblanguagetransmission"></a>

### PhilLib.Language.Transmission

[`Language.Transmission.Rooted`](../PhilLib/Language/Transmission.lean#L28) · [`Language.Transmission.local_iff`](../PhilLib/Language/Transmission.lean#L52) · [Attribution](Derivations.md#origin-philliblanguagetransmissionlocal_iff) · [Equivalent](Graph.html#PhilLib.Language.Transmission.local_iff)

**Strength of assumptions**  The reverse inference from agreement with origins to local borrowing uses a source for every use. A disconnected borrowing chain may have no origin at all.

**Probe**  Introduce an ungrounded cycle with incompatible local assignments. The absence of origin constraints leaves room for disagreement along its edges.

<a id="scope-philliblanguagetruth"></a>

### PhilLib.Language.Truth

[`Truth.Liar`](../PhilLib/Language/Truth.lean#L16) · [`Truth.solvable_iff`](../PhilLib/Language/Truth.lean#L83) · [Attribution](Derivations.md#origin-phillibtruthk3_iff) · [Equivalent](Graph.html#PhilLib.Truth.solvable_iff)

**Model class**  The liar is a fixed point of support negation. Solvability is compared with explosion and excluded middle over four specified admissibility regimes.

**Probe**  Try a consequence relation with a different designation rule. The fixed-point equation still has the same support pairs, but the relation between solvability and the logical laws must be checked anew.

<a id="scope-philliblanguagetruthconditions"></a>

### PhilLib.Language.TruthConditions

[`Language.TruthConditions.Fits`](../PhilLib/Language/TruthConditions.lean#L81) · [`Language.TruthConditions.sample_strict`](../PhilLib/Language/TruthConditions.lean#L136) · [Attribution](Derivations.md#origin-philliblanguagetruthconditionsunique_iff) · [Strict](Graph.html#PhilLib.Language.TruthConditions.sample_strict)

**Model class**  Fitting covers every formula only at the sampled circumstances. No condition links the interpretation of a letter at a sampled world to an unsampled one.

**Probe**  Sample just one of two worlds and flip the atom at the other. The record still fits while the full truth conditions change.

<a id="scope-philliblanguagetruthsupport"></a>

### PhilLib.Language.TruthSupport

[`Language.FixedPointTruth.ConsistentFix`](../PhilLib/Language/TruthSupport.lean#L10) · [`Language.FixedPointTruth.grounding_strict`](../PhilLib/Language/TruthSupport.lean#L61) · [Attribution](Derivations.md#origin-philliblanguagefixedpointtruthfixed_on_grounded) · [Strict](Graph.html#PhilLib.Language.FixedPointTruth.grounding_strict)

**Definition**  A consistent fixed point must be transparent and exclude joint positive and negative support. A value lacking both supports remains admissible.

**Probe**  Use a single self-denying name. Consistency leaves exactly one transparent assignment, a gap, so uniqueness does not ensure grounding.

<a id="scope-philliblanguageuptake"></a>

### PhilLib.Language.Uptake

[`Language.Uptake.Recognized`](../PhilLib/Language/Uptake.lean#L26) · [`Language.Uptake.uptake_strict`](../PhilLib/Language/Uptake.lean#L88) · [Attribution](Derivations.md#origin-philliblanguageuptakeindependence) · [Strict](Graph.html#PhilLib.Language.Uptake.uptake_strict)

**Strength of assumptions**  Recognition requires every live interpretation to equal the intended act. The nonempty set of hearer alternatives can omit the intended act entirely.

**Probe**  Let the hearer confidently assign the wrong force to the right content. Speaker-side felicity can remain intact while the recognition condition fails.

<a id="scope-philliblanguagevagueness"></a>

### PhilLib.Language.Vagueness

[`Vagueness.KleeneOr`](../PhilLib/Language/Vagueness.lean#L41) · [`Vagueness.disjunction_strict`](../PhilLib/Language/Vagueness.lean#L64) · [Attribution](Derivations.md#origin-phillibvaguenesskleene_implies_super) · [Strict](Graph.html#PhilLib.Vagueness.disjunction_strict)

**Direction of inference**  Positive compositional support for disjunction requires a positively supported disjunct. Supertruth allows the successful disjunct to vary across precisifications.

**Probe**  Use a borderline predicate and its complement on two precisifications. Their disjunction is everywhere true while neither disjunct is everywhere true.

<a id="field-law"></a>

## Law

[Interpretation](SemanticAudit.md#scope-philliblawinterpretation) · [Validity](SemanticAudit.md#scope-philliblawvalidity)

<a id="scope-philliblawinterpretation"></a>

### PhilLib.Law.Interpretation

[`Statute.Secure`](../PhilLib/Law/Interpretation.lean#L19) · [`Statute.scope_iff`](../PhilLib/Law/Interpretation.lean#L23) · [Attribution](Derivations.md#origin-phillibstatutescope_iff) · [Equivalent](Graph.html#PhilLib.Statute.scope_iff)

**Language and metalanguage**  A legal issue ranges over every predicate on readings, including the predicate selecting a method’s own candidate pool. Security is universal over admitted readings.

**Probe**  Limit issues to constant predicates. Two disjoint nonempty pools then secure exactly the same issues, so recovering inclusion needs a richer vocabulary.

<a id="scope-philliblawvalidity"></a>

### PhilLib.Law.Validity

[`Recognition.Required`](../PhilLib/Law/Validity.lean#L101) · [`Recognition.practical_independent`](../PhilLib/Law/Validity.lean#L139) · [Attribution](Derivations.md#origin-phillibrecognitioncollateral_iff) · [Independent](Graph.html#PhilLib.Recognition.practical_independent)

**Definition**  The practical test lets an independent reason require compliance and a bar veto it even when the directive has authority. Both inputs vary freely.

**Probe**  Suppress collateral reasons and bars everywhere. The practical test now coincides with authority, removing the two off-diagonal cases used for independence.

<a id="field-logic"></a>

## Logic

[AtomScope](SemanticAudit.md#scope-philliblogicatomscope) · [Background](SemanticAudit.md#scope-philliblogicbackground) · [Basic](SemanticAudit.md#scope-philliblogicbasic) · [Comparison](SemanticAudit.md#scope-philliblogiccomparison) · [ConditionalCalculus](SemanticAudit.md#scope-philliblogicconditionalcalculus) · [Conditionals](SemanticAudit.md#scope-philliblogicconditionals) · [Counterfactual](SemanticAudit.md#scope-philliblogiccounterfactual) · [Defeasible](SemanticAudit.md#scope-philliblogicdefeasible) · [Determination](SemanticAudit.md#scope-philliblogicdetermination) · [Disjunctive](SemanticAudit.md#scope-philliblogicdisjunctive) · [FirstOrder](SemanticAudit.md#scope-philliblogicfirstorder) · [Frames](SemanticAudit.md#scope-philliblogicframes) · [Free](SemanticAudit.md#scope-philliblogicfree) · [Goedel](SemanticAudit.md#scope-philliblogicgoedel) · [Interactions](SemanticAudit.md#scope-philliblogicinteractions) · [Intuitionistic](SemanticAudit.md#scope-philliblogicintuitionistic) · [Limit](SemanticAudit.md#scope-philliblogiclimit) · [LinearTime](SemanticAudit.md#scope-philliblogiclineartime) · [ManyValued](SemanticAudit.md#scope-philliblogicmanyvalued) · [MinimalConflict](SemanticAudit.md#scope-philliblogicminimalconflict) · [MixedStandards](SemanticAudit.md#scope-philliblogicmixedstandards) · [ModalSystems](SemanticAudit.md#scope-philliblogicmodalsystems) · [ModalTranslation](SemanticAudit.md#scope-philliblogicmodaltranslation) · [Paraconsistency](SemanticAudit.md#scope-philliblogicparaconsistency) · [ProofSystem](SemanticAudit.md#scope-philliblogicproofsystem) · [Quantified](SemanticAudit.md#scope-philliblogicquantified) · [RankingAgreement](SemanticAudit.md#scope-philliblogicrankingagreement) · [Relevance](SemanticAudit.md#scope-philliblogicrelevance) · [RestrictedFitch](SemanticAudit.md#scope-philliblogicrestrictedfitch) · [SelectionMaps](SemanticAudit.md#scope-philliblogicselectionmaps) · [SuccessorTests](SemanticAudit.md#scope-philliblogicsuccessortests) · [SupportSemantics](SemanticAudit.md#scope-philliblogicsupportsemantics) · [TemporalApplications](SemanticAudit.md#scope-philliblogictemporalapplications) · [Tense](SemanticAudit.md#scope-philliblogictense) · [Time](SemanticAudit.md#scope-philliblogictime)

<a id="scope-philliblogicatomscope"></a>

### PhilLib.Logic.AtomScope

[`ManyValued.TwoLetters`](../PhilLib/Logic/AtomScope.lean#L17) · [`ManyValued.independence_threshold`](../PhilLib/Logic/AtomScope.lean#L96) · [Attribution](Derivations.md#origin-phillibmanyvaluedtwo_letter_explosion)

**Model class**  There are no truth constants, only negation, conjunction and disjunction. Each sequent has exactly one conclusion.

**Probe**  Give the only letter both supports. A conclusion with neither support would invalidate the induction if added as a constant.

<a id="scope-philliblogicbackground"></a>

### PhilLib.Logic.Background

[`Comparison.ConflictUnder`](../PhilLib/Logic/Background.lean#L39) · [`Comparison.trilemma_iff_conflictUnder`](../PhilLib/Logic/Background.lean#L134) · [Attribution](Derivations.md#origin-phillibcomparisonconflictunder_iff)

**Direction of inference**  Conflict under a background demands a witness for each side within that background. Recovering a trilemma additionally needs a joint witness after dropping the background.

**Probe**  Choose two globally incompatible positions. Restriction can preserve their conflict without ever allowing the missing pair.

<a id="scope-philliblogicbasic"></a>

### PhilLib.Logic.Basic

[`Box`](../PhilLib/Logic/Basic.lean#L29) · [`box_mp`](../PhilLib/Logic/Basic.lean#L41) · [Attribution](Derivations.md#origin-phillibnecessitate)

**Model class**  A box quantifies universally over accessible points. This allows empty rows and does not imply seriality.

**Probe**  At a dead end all boxes hold, so distribution survives even when the boxed contents disagree. Test seriality separately before using a successor.

<a id="scope-philliblogiccomparison"></a>

### PhilLib.Logic.Comparison

[`Comparison.Conflict`](../PhilLib/Logic/Comparison.lean#L45) · [`Comparison.Conflict.incomparable`](../PhilLib/Logic/Comparison.lean#L131) · [Attribution](Derivations.md#origin-phillibcomparisonstrictcompatible)

**Definition**  Conflict includes separate realizations. Those witnesses refute both implications when no joint model exists.

**Probe**  Replace one side with an impossible predicate. Joint impossibility persists but the missing witness defeats the inference to incomparability.

<a id="scope-philliblogicconditionalcalculus"></a>

### PhilLib.Logic.ConditionalCalculus

[`CK.Validates`](../PhilLib/Logic/ConditionalCalculus.lean#L124) · [`CK.mp_iff`](../PhilLib/Logic/ConditionalCalculus.lean#L145) · [Attribution](Derivations.md#origin-phillibckid_iff) · [Equivalent](Graph.html#PhilLib.CK.mp_iff)

**Language and metalanguage**  A condition on all derivable instances is compared with a condition on the selection itself. The converse needs independently assignable letters.

**Probe**  Assign one atom the antecedent and another its selected set. A singleton alphabet cannot support this assignment in general.

<a id="scope-philliblogicconditionals"></a>

### PhilLib.Logic.Conditionals

[`Counterfactual.WeakCenter`](../PhilLib/Logic/Conditionals.lean#L33) · [`Counterfactual.modus_ponens_iff`](../PhilLib/Logic/Conditionals.lean#L43) · [Attribution](Derivations.md#origin-phillibcounterfactualuniversal_implies_ranked) · [Equivalent](Graph.html#PhilLib.Counterfactual.modus_ponens_iff)

**Strength of assumptions**  Weak centering places the point among the minima. It need not make it the only minimum.

**Probe**  Tie the actual world with another antecedent world and let the consequent fail only there. Detachment still holds but actual truth no longer guarantees the conditional.

<a id="scope-philliblogiccounterfactual"></a>

### PhilLib.Logic.Counterfactual

[`Counterfactual.CEM`](../PhilLib/Logic/Counterfactual.lean#L25) · [`Counterfactual.cem_iff_atMostOne`](../PhilLib/Logic/Counterfactual.lean#L29) · [Attribution](Derivations.md#origin-phillibcounterfactualcem_iff_atmostone)

**Direction of inference**  Universal testing of consequents detects two selected worlds. An empty selection passes every such test by vacuity.

**Probe**  Choose no worlds and then two worlds separated by a singleton. Existence is essential to conclude exact uniqueness.

<a id="scope-philliblogicdefeasible"></a>

### PhilLib.Logic.Defeasible

[`Defeasible.Cumulative`](../PhilLib/Logic/Defeasible.lean#L41) · [`Defeasible.cumulative_iff`](../PhilLib/Logic/Defeasible.lean#L54) · [Attribution](Derivations.md#origin-phillibdefeasiblerow) · [Equivalent](Graph.html#PhilLib.Defeasible.cumulative_iff)

**Language and metalanguage**  Equating rules on accepted conclusions with equality of selected sets uses the ability to name those sets as propositions.

**Probe**  Restrict expressibility to constant predicates. Differing nonempty choices can then agree on every expressible conclusion.

<a id="scope-philliblogicdetermination"></a>

### PhilLib.Logic.Determination

[`Determines`](../PhilLib/Logic/Determination.lean#L15) · [`Determines.iff_factor`](../PhilLib/Logic/Determination.lean#L34) · [Attribution](Derivations.md#origin-phillibdeterminesiff_factor)

**Model class**  The factor map is defined on the image of the base observation. No value is demanded outside that image.

**Probe**  Use empty input and target types with an inhabited base codomain. An unrestricted total factor would require an element of the empty target.

<a id="scope-philliblogicdisjunctive"></a>

### PhilLib.Logic.Disjunctive

[`Defeasible.Disjunctive`](../PhilLib/Logic/Disjunctive.lean#L17) · [`Defeasible.cumulative_strict`](../PhilLib/Logic/Disjunctive.lean#L61) · [Attribution](Derivations.md#origin-phillibdefeasiblerational_disjunctive) · [Strict](Graph.html#PhilLib.Defeasible.cumulative_strict)

**Direction of inference**  The disjunction test goes from acceptance on a union to acceptance on at least one disjunct. Cumulativity alone does not reverse its relation to rational monotonicity.

**Probe**  Recheck the three-state one-edge model after imposing cut and cautious monotonicity. Removing its sole preferred state still changes the minimal set.

<a id="scope-philliblogicfirstorder"></a>

### PhilLib.Logic.FirstOrder

[`FO.lift`](../PhilLib/Logic/FirstOrder.lean#L96) · [`FO.substitution`](../PhilLib/Logic/FirstOrder.lean#L109) · [Attribution](Derivations.md#origin-phillibfovalue_replace)

**Language and metalanguage**  Crossing a binder lifts a simultaneous substitution while preserving the fresh variable. This differs from textual replacement of a name.

**Probe**  Try a formula mentioning both an outer variable and the new bound variable. Compare valuations after shifting the outer assignment, including the empty quantifier range.

<a id="scope-philliblogicframes"></a>

### PhilLib.Logic.Frames

[`Frame.T`](../PhilLib/Logic/Frames.lean#L27) · [`Frame.t_iff`](../PhilLib/Logic/Frames.lean#L38) · [Attribution](Derivations.md#origin-phillibframet_iff)

**Model class**  Correspondence quantifies over all valuations. A specially chosen valuation can distinguish the current world from its successors.

**Probe**  If the point is not accessible to itself, make precisely the successors true. Testing only the always-true proposition would miss the failure.

<a id="scope-philliblogicfree"></a>

### PhilLib.Logic.Free

[`FO.Free.Policy`](../PhilLib/Logic/Free.lean#L20) · [`FO.Free.empty_name`](../PhilLib/Logic/Free.lean#L102) · [Attribution](Derivations.md#origin-phillibfofreenegative_identity)

**Definition**  Every term takes an outer value. Being empty means that value fails the inner existence test. The three self-identity verdicts depend on the atomic policy.

**Probe**  Make the range total to restore agreement. A semantics with truly partial term evaluation would require a different model.

<a id="scope-philliblogicgoedel"></a>

### PhilLib.Logic.Goedel

[`IPC.goedel`](../PhilLib/Logic/Goedel.lean#L28) · [`IPC.material_fails`](../PhilLib/Logic/Goedel.lean#L94) · [Attribution](Derivations.md#origin-phillibipcgoedel_conservative) · [Separates](Graph.html#PhilLib.IPC.material_fails)

**Language and metalanguage**  The modal translation boxes implication as well as letters. Atomic persistence cannot by itself turn a local truth table into a test of all extensions.

**Probe**  Delay a letter until a later stage. At the first point its material implication to absurdity can hold even though its intuitionistic negation fails.

<a id="scope-philliblogicinteractions"></a>

### PhilLib.Logic.Interactions

[`Epistemology.Knowable`](../PhilLib/Epistemology/Knowledge.lean#L56) · [`Interactions.fitch_collapse`](../PhilLib/Logic/Interactions.lean#L66) · [Attribution](Derivations.md#origin-phillibinteractionsfitch_collapse) · [Equivalent](Graph.html#PhilLib.Interactions.fitch_collapse)

**Strength of assumptions**  One reflexive relation simultaneously interprets epistemic necessity and the possibility of knowing. This identifies two roles before testing collapse.

**Probe**  Give knowledge the identity relation and possibility universal access on two points. Every truth is knowable there even though actual truth need not be necessary.

<a id="scope-philliblogicintuitionistic"></a>

### PhilLib.Logic.Intuitionistic

[`IPC.DirectedAbove`](../PhilLib/Logic/Intuitionistic.lean#L85) · [`IPC.weak_iff`](../PhilLib/Logic/Intuitionistic.lean#L139) · [Attribution](Derivations.md#origin-phillibipcprelinearity_iff) · [Equivalent](Graph.html#PhilLib.IPC.weak_iff)

**Model class**  Directedness asks for joint extensions of pairs above one stage. It is weaker than requiring those two stages to be comparable.

**Probe**  Use a branching diamond with a common top. Contrast it with a fork without a join rather than treating all branching alike.

<a id="scope-philliblogiclimit"></a>

### PhilLib.Logic.Limit

[`Closeness.Limit`](../PhilLib/Logic/Limit.lean#L38) · [`Closeness.alternating`](../PhilLib/Logic/Limit.lean#L144) · [Attribution](Derivations.md#origin-phillibclosenessno_ties) · [Separates](Graph.html#PhilLib.Closeness.alternating)

**Direction of inference**  Attainment is conditional on there being accessible antecedent worlds. Distinct comparative distances do not supply a minimum.

**Probe**  Let the alternatives approach without a last improvement and alternate the consequent. Every qualifying sphere contains both answers.

<a id="scope-philliblogiclineartime"></a>

### PhilLib.Logic.LinearTime

[`LTL.Next`](../PhilLib/Logic/LinearTime.lean#L29) · [`LTL.next_strict`](../PhilLib/Logic/LinearTime.lean#L109) · [Attribution](Derivations.md#origin-phillibltltrace_ext) · [Strict](Graph.html#PhilLib.LTL.next_strict)

**Model class**  Weak next treats the last live point vacuously. Strict implication also requires an earlier point where strong next can hold.

**Probe**  Shorten the trace to a single instant. The terminal separation remains, but the witness realizing the stronger requirement disappears.

<a id="scope-philliblogicmanyvalued"></a>

### PhilLib.Logic.ManyValued

[`ManyValued.Allows`](../PhilLib/Logic/ManyValued.lean#L35) · [`ManyValued.fde_strict_intersection`](../PhilLib/Logic/ManyValued.lean#L236) · [Attribution](Derivations.md#origin-phillibmanyvaluedfde_strict_intersection) · [Strict](Graph.html#PhilLib.ManyValued.fde_strict_intersection)

**Strength of assumptions**  K3 and LP constrain all atoms together in opposite ways. FDE allows a single assignment to mix the two exceptional values.

**Probe**  Give one letter both signs and another neither. Testing only uniform restrictions misses this countervaluation to the intersection converse.

<a id="scope-philliblogicminimalconflict"></a>

### PhilLib.Logic.MinimalConflict

[`Comparison.MinimalConflict`](../PhilLib/Logic/MinimalConflict.lean#L28) · [`Comparison.MinimalConflict.not_implies`](../PhilLib/Logic/MinimalConflict.lean#L79) · [Attribution](Derivations.md#origin-phillibcomparisonminimalconflictnot_implies)

**Definition**  Every single deletion must restore a model under the same background. Satisfying the background alone cannot certify minimality.

**Probe**  Repeat a commitment under another index. Deleting one copy leaves the other and defeats the deletion test for an inconsistent family.

<a id="scope-philliblogicmixedstandards"></a>

### PhilLib.Logic.MixedStandards

[`MixedStandards.arrow`](../PhilLib/Logic/MixedStandards.lean#L116) · [`MixedStandards.detachable_strict`](../PhilLib/Logic/MixedStandards.lean#L164) · [Attribution](Derivations.md#origin-phillibmixedstandardsclosed) · [Strict](Graph.html#PhilLib.MixedStandards.detachable_strict)

**Language and metalanguage**  The designated-antecedent arrow acts on semantic values outside the formula datatype. Its detachment comparison ranges over four fixed regimes.

**Probe**  Test a glut antecedent and a false-only consequent under both arrows. A claim about unrestricted nesting would require syntax and a new induction.

<a id="scope-philliblogicmodalsystems"></a>

### PhilLib.Logic.ModalSystems

[`Modal.derives`](../PhilLib/Logic/ModalSystems.lean#L94) · [`Modal.systems_independent`](../PhilLib/Logic/ModalSystems.lean#L208) · [Attribution](Derivations.md#origin-phillibmodalk_kd) · [Independent](Graph.html#PhilLib.Modal.systems_independent)

**Language and metalanguage**  The four regions concern membership in two sets of derivable formulas. One frame validating or refuting both frame conditions would not settle that comparison.

**Probe**  Check the common theorem and common non-theorem as well as the separating instances. Each negative derivability claim needs a soundness argument.

<a id="scope-philliblogicmodaltranslation"></a>

### PhilLib.Logic.ModalTranslation

[`Modal.BoundedMap`](../PhilLib/Logic/ModalTranslation.lean#L104) · [`Modal.BoundedMap.global_iff`](../PhilLib/Logic/ModalTranslation.lean#L125) · [Attribution](Derivations.md#origin-phillibmodalboundedmaplocal_iff)

**Model class**  The two edge requirements operate only at image points. An uncovered component can falsify a global claim without affecting any mapped local test.

**Probe**  Append an isolated target world falsifying a letter true throughout the source. Local agreement can persist while global reflection in one direction fails.

<a id="scope-philliblogicparaconsistency"></a>

### PhilLib.Logic.Paraconsistency

[`ManyValued.material`](../PhilLib/Logic/Paraconsistency.lean#L21) · [`ManyValued.detachment_conflict`](../PhilLib/Logic/Paraconsistency.lean#L85) · [Attribution](Derivations.md#origin-phillibmanyvaluedlocal_detach) · [Conflict](Graph.html#PhilLib.ManyValued.detachment_conflict)

**Definition**  Detachment is tested for a material connective defined by negation and disjunction. The conflict with paraconsistency depends on that operation.

**Probe**  Switch to the positive-support arrow while retaining LP. Detachment and a counterexample to explosion can then coexist.

<a id="scope-philliblogicproofsystem"></a>

### PhilLib.Logic.ProofSystem

[`Modal.Provable`](../PhilLib/Logic/ProofSystem.lean#L47) · [`Modal.sound`](../PhilLib/Logic/ProofSystem.lean#L55) · [Attribution](Derivations.md#origin-phillibmodaleval_propositional)

**Language and metalanguage**  Extra Hilbert axioms are valid throughout the model. The necessitation case uses that global scope and cannot treat an assumption at a single point the same way.

**Probe**  Let an atom hold only at the evaluation point with an accessible counterexample. Local truth cannot warrant its box.

<a id="scope-philliblogicquantified"></a>

### PhilLib.Logic.Quantified

[`Quantified.ConstantAlong`](../PhilLib/Logic/Quantified.lean#L45) · [`Quantified.both_iff`](../PhilLib/Logic/Quantified.lean#L67) · [Attribution](Derivations.md#origin-phillibquantifiedbarcan_iff) · [Equivalent](Graph.html#PhilLib.Quantified.both_iff)

**Model class**  The two schemata force agreement across each edge, using unrestricted predicates on one outer domain. Edgewise constancy need not identify all local domains.

**Probe**  Use two disconnected reflexive components with different nonempty ranges. Both schemata can hold while global constancy fails.

<a id="scope-philliblogicrankingagreement"></a>

### PhilLib.Logic.RankingAgreement

[`Interactions.SameTies`](../PhilLib/Logic/RankingAgreement.lean#L20) · [`Interactions.ties_conflict`](../PhilLib/Logic/RankingAgreement.lean#L74) · [Attribution](Derivations.md#origin-phillibinteractionsties_flat) · [Conflict](Graph.html#PhilLib.Interactions.ties_conflict)

**Strength of assumptions**  The shared-ties restriction does not require identical ordering. A conflict also requires distinct worlds and enough natural ranks for decisiveness to be realizable.

**Probe**  Remove just the ties constraint and cross a flat row with an injective one. Check all four cases on the same carrier.

<a id="scope-philliblogicrelevance"></a>

### PhilLib.Logic.Relevance

[`Relevance.Shares`](../PhilLib/Logic/Relevance.lean#L89) · [`Relevance.variable_sharing`](../PhilLib/Logic/Relevance.lean#L135) · [Attribution](Derivations.md#origin-phillibrelevancetwin_pattern) · [Implies](Graph.html#PhilLib.Relevance.variable_sharing)

**Direction of inference**  The variable-sharing test imposes a necessary syntactic restriction on implications in a constant-free language. Sharing alone gives no inference rule.

**Probe**  Use a letter and its negation for the failed converse. Adding a truth constant could also invalidate the forward test with no shared letter.

<a id="scope-philliblogicrestrictedfitch"></a>

### PhilLib.Logic.RestrictedFitch

[`RestrictedFitch.Closed`](../PhilLib/Logic/RestrictedFitch.lean#L25) · [`RestrictedFitch.closure`](../PhilLib/Logic/RestrictedFitch.lean#L35) · [Attribution](Derivations.md#origin-phillibrestrictedfitchunrestricted) · [Equivalent](Graph.html#PhilLib.RestrictedFitch.closure)

**Direction of inference**  Moore closure appears on both sides of this equivalence. It suffices for collapse with factivity and conjunction elimination. It is not shown necessary for every collapse.

**Probe**  Restrict the admitted language to factual events. Check closure separately before reusing the proof with a knowledge-containing content.

<a id="scope-philliblogicselectionmaps"></a>

### PhilLib.Logic.SelectionMaps

[`Counterfactual.Single`](../PhilLib/Logic/SelectionMaps.lean#L18) · [`Counterfactual.single_strict`](../PhilLib/Logic/SelectionMaps.lean#L31) · [Attribution](Derivations.md#origin-phillibcounterfactualsingle_iff) · [Strict](Graph.html#PhilLib.Counterfactual.single_strict)

**Strength of assumptions**  Exactly one selection includes existence. Excluded middle alone bounds the size from above even on impossible inputs.

**Probe**  Compare the empty selection and a singleton for one fixed antecedent. Neither selection must satisfy the antecedent under the raw interface.

<a id="scope-philliblogicsuccessortests"></a>

### PhilLib.Logic.SuccessorTests

[`SuccessorTests.necessityReport`](../PhilLib/Logic/SuccessorTests.lean#L19) · [`SuccessorTests.recover_iff_omits`](../PhilLib/Logic/SuccessorTests.lean#L42) · [Attribution](Derivations.md#origin-phillibsuccessortestsreport_box)

**Model class**  Reports concern arbitrary sets, including the empty set. Point separation is weaker than detection of all deletions, even among nonempty sets.

**Probe**  Give two different nonempty rows the same report on the positive Boolean test. Then add the missing complement, and separately test the sole empty versus populated rows in a one-world model.

<a id="scope-philliblogicsupportsemantics"></a>

### PhilLib.Logic.SupportSemantics

[`ManyValued.supports`](../PhilLib/Logic/SupportSemantics.lean#L18) · [`ManyValued.exclusion_iff`](../PhilLib/Logic/SupportSemantics.lean#L37) · [Attribution](Derivations.md#origin-phillibmanyvaluedexclusion_iff)

**Language and metalanguage**  Positive support alone counts as satisfaction even on a glut. Object negation exchanges the support components.

**Probe**  Compare a gap in K3 and a glut in LP, then recover the countermodel to explosion under semantic consequence.

<a id="scope-philliblogictemporalapplications"></a>

### PhilLib.Logic.TemporalApplications

[`LTL.stream`](../PhilLib/Logic/TemporalApplications.lean#L121) · [`LTL.stable_iff`](../PhilLib/Logic/TemporalApplications.lean#L125) · [Attribution](Derivations.md#origin-phillibltllimit_dual) · [Equivalent](Graph.html#PhilLib.LTL.stable_iff)

**Language and metalanguage**  The temporal stream follows one name from one starting hypothesis. Stability permits eventual falsehood and need not yield a common value across hypotheses.

**Probe**  Initialize a truth-teller oppositely in two runs. Both stabilize while their final answers differ.

<a id="scope-philliblogictense"></a>

### PhilLib.Logic.Tense

[`Tense.Dense`](../PhilLib/Logic/Tense.lean#L127) · [`Tense.expansion_iff`](../PhilLib/Logic/Tense.lean#L139) · [Attribution](Derivations.md#origin-phillibtensecollapse_iff) · [Equivalent](Graph.html#PhilLib.Tense.expansion_iff)

**Definition**  On an arbitrary relation an intermediate instant can coincide with an endpoint. Strict temporal density would additionally require irreflexivity.

**Probe**  Test the expansion law on a reflexive singleton. Its self-loop witnesses relational density without a distinct intervening moment.

<a id="scope-philliblogictime"></a>

### PhilLib.Logic.Time

[`Time.FutureExcludedMiddle`](../PhilLib/Logic/Time.lean#L180) · [`Time.future_em_equivalent_intersection`](../PhilLib/Logic/Time.lean#L184) · [Attribution](Derivations.md#origin-phillibtimefuture_em_equivalent_intersection) · [Equivalent](Graph.html#PhilLib.Time.future_em_equivalent_intersection)

**Strength of assumptions**  The Peircean disjunction quantifies over histories inside each disjunct. With arbitrary predicates it requires pairwise shared future nodes, not a single uniform choice of event.

**Probe**  Use the delayed fork and compare it with immediate branching. A common initial stretch can preserve the disjunction without settling every later event.

<a id="field-metaethics"></a>

## Metaethics

[Embedding](SemanticAudit.md#scope-phillibmetaethicsembedding) · [Partial](SemanticAudit.md#scope-phillibmetaethicspartial) · [Realism](SemanticAudit.md#scope-phillibmetaethicsrealism)

<a id="scope-phillibmetaethicsembedding"></a>

### PhilLib.Metaethics.Embedding

[`NormEmbedding.AtStates`](../PhilLib/Metaethics/Embedding.lean#L33) · [`NormEmbedding.consequence_iff`](../PhilLib/Metaethics/Embedding.lean#L55) · [Attribution](Derivations.md#origin-phillibnormembeddingstates_iff) · [Equivalent](Graph.html#PhilLib.NormEmbedding.consequence_iff)

**Language and metalanguage**  Acceptance is tested on every nonempty set of complete fact and norm valuations. This includes each singleton in a full product.

**Probe**  Permit only valuations where one fact tracks one norm. A sequent from that norm to that fact now holds on the restricted states despite its classical countervaluation.

<a id="scope-phillibmetaethicspartial"></a>

### PhilLib.Metaethics.Partial

[`MoralClaims.ActualError`](../PhilLib/Metaethics/Partial.lean#L31) · [`MoralClaims.actual_error_iff`](../PhilLib/Metaethics/Partial.lean#L48) · [Attribution](Derivations.md#origin-phillibmoralclaimsbivalence_iff) · [Equivalent](Graph.html#PhilLib.MoralClaims.actual_error_iff)

**Direction of inference**  Falsity at the actual stance requires an explicit negative verdict. Lack of a true verdict leaves room for gaps.

**Probe**  Give a belief-expressing, truth-apt positive claim no actual verdict. Lack of success persists, but actual totality fails and the error conclusion cannot follow.

<a id="scope-phillibmetaethicsrealism"></a>

### PhilLib.Metaethics.Realism

[`MoralClaims.Invariant`](../PhilLib/Metaethics/Realism.lean#L38) · [`MoralClaims.robust_strict`](../PhilLib/Metaethics/Realism.lean#L101) · [Attribution](Derivations.md#origin-phillibmoralclaimsinvariant_iff) · [Strict](Graph.html#PhilLib.MoralClaims.robust_strict)

**Definition**  Robustness adds agreement of the verdict functions across stances to cognitive success. This tests stability, leaving the ground of the agreement unspecified.

**Probe**  Use a true verdict at the actual stance and a false verdict elsewhere. Minimal success survives the switch, while a constant verdict restores the added requirement.

<a id="field-metaphysics"></a>

## Metaphysics

[Actualism](SemanticAudit.md#scope-phillibmetaphysicsactualism) · [Atomism](SemanticAudit.md#scope-phillibmetaphysicsatomism) · [BinaryParts](SemanticAudit.md#scope-phillibmetaphysicsbinaryparts) · [Causation](SemanticAudit.md#scope-phillibmetaphysicscausation) · [CauseMembership](SemanticAudit.md#scope-phillibmetaphysicscausemembership) · [Constitution](SemanticAudit.md#scope-phillibmetaphysicsconstitution) · [Counterpart](SemanticAudit.md#scope-phillibmetaphysicscounterpart) · [Dependence](SemanticAudit.md#scope-phillibmetaphysicsdependence) · [Essence](SemanticAudit.md#scope-phillibmetaphysicsessence) · [FissionScope](SemanticAudit.md#scope-phillibmetaphysicsfissionscope) · [FoundationsAndParts](SemanticAudit.md#scope-phillibmetaphysicsfoundationsandparts) · [Grounding](SemanticAudit.md#scope-phillibmetaphysicsgrounding) · [Identity](SemanticAudit.md#scope-phillibmetaphysicsidentity) · [Laws](SemanticAudit.md#scope-phillibmetaphysicslaws) · [Mereology](SemanticAudit.md#scope-phillibmetaphysicsmereology) · [Nominalism](SemanticAudit.md#scope-phillibmetaphysicsnominalism) · [Persistence](SemanticAudit.md#scope-phillibmetaphysicspersistence) · [PersonalIdentity](SemanticAudit.md#scope-phillibmetaphysicspersonalidentity) · [Qualities](SemanticAudit.md#scope-phillibmetaphysicsqualities) · [RootedDescent](SemanticAudit.md#scope-phillibmetaphysicsrooteddescent) · [StageGrowth](SemanticAudit.md#scope-phillibmetaphysicsstagegrowth) · [Substance](SemanticAudit.md#scope-phillibmetaphysicssubstance) · [TemporalOntology](SemanticAudit.md#scope-phillibmetaphysicstemporalontology) · [Theseus](SemanticAudit.md#scope-phillibmetaphysicstheseus) · [Worlds](SemanticAudit.md#scope-phillibmetaphysicsworlds)

<a id="scope-phillibmetaphysicsactualism"></a>

### PhilLib.Metaphysics.Actualism

[`Inventory.BroadAt`](../PhilLib/Metaphysics/Actualism.lean#L41) · [`Inventory.broad_strict`](../PhilLib/Metaphysics/Actualism.lean#L133) · [Attribution](Derivations.md#origin-phillibinventoryrange_conflict) · [Strict](Graph.html#PhilLib.Inventory.broad_strict)

**Direction of inference**  Comprehensive quantification includes every possible occupant. A nonlocal witness requires only one occupant outside the present range of occurrences.

**Probe**  Give a model two additional possible individuals and count only one of them here. The witness test succeeds and comprehensive quantification fails.

<a id="scope-phillibmetaphysicsatomism"></a>

### PhilLib.Metaphysics.Atomism

[`Mereology.Atomic`](../PhilLib/Metaphysics/Atomism.lean#L25) · [`Mereology.Regions.wellFounded_strict_atomic`](../PhilLib/Metaphysics/Atomism.lean#L170) · [Attribution](Derivations.md#origin-phillibmereologyregionsdescending) · [Strict](Graph.html#PhilLib.Mereology.Regions.wellFounded_strict_atomic)

**Direction of inference**  Atomism asks for at least one atomic part of each object. It does not require every chain of proper parts to terminate.

**Probe**  Use nonempty subsets of natural numbers as regions. Singletons witness atomism while the successive tails continue descending even under strong supplementation.

<a id="scope-phillibmetaphysicsbinaryparts"></a>

### PhilLib.Metaphysics.BinaryParts

[`Mereology.BinaryParts.part`](../PhilLib/Metaphysics/BinaryParts.lean#L18) · [`Mereology.BinaryParts.supplemented_conflict`](../PhilLib/Metaphysics/BinaryParts.lean#L81) · [Attribution](Derivations.md#origin-phillibmereologybinarypartssupplemented_conflict) · [Conflict](Graph.html#PhilLib.Mereology.BinaryParts.supplemented_conflict)

**Model class**  The parthood order reverses prefix on finite binary addresses. Each address has two longer disjoint subaddresses, and the empty address represents the whole.

**Probe**  Compare equality on the same carrier. Both orders satisfy strong supplementation, yet only the prefix construction gives every object proper parts. Arbitrary infinite fusions remain outside the test.

<a id="scope-phillibmetaphysicscausation"></a>

### PhilLib.Metaphysics.Causation

[`Causation.Contingent`](../PhilLib/Metaphysics/Causation.lean#L34) · [`Causation.Examples.butFor_strict_contingent`](../PhilLib/Metaphysics/Causation.lean#L164) · [Attribution](Derivations.md#origin-phillibcausationexamplesbutfor_strict_contingent) · [Strict](Graph.html#PhilLib.Causation.Examples.butFor_strict_contingent)

**Competing reading**  Contingent difference making may vary the second Boolean input away from actuality. The test requires a change from false to true in the outcome as the first input is switched on.

**Probe**  With both inputs true and the output their disjunction, removing the first input alone changes nothing. Turning off the second exposes the first input’s contribution.

<a id="scope-phillibmetaphysicscausemembership"></a>

### PhilLib.Metaphysics.CauseMembership

[`CauseMembership.Joint`](../PhilLib/Metaphysics/CauseMembership.lean#L29) · [`CauseMembership.three_strict`](../PhilLib/Metaphysics/CauseMembership.lean#L96) · [Attribution](Derivations.md#origin-phillibcausemembershipbinary_iff) · [Strict](Graph.html#PhilLib.CauseMembership.three_strict)

**Model class**  The minimal joint-cause test requires that keeping the first input on protect the result under every setting of the second. A single favorable contrast cannot ensure this.

**Probe**  Use three background values. One leaves the actual result unchanged without the first input, one exposes its effect, and a third defeats the outcome even with it present.

<a id="scope-phillibmetaphysicsconstitution"></a>

### PhilLib.Metaphysics.Constitution

[`Constitution.ModalAgreement`](../PhilLib/Metaphysics/Constitution.lean#L47) · [`Constitution.identity_strict`](../PhilLib/Metaphysics/Constitution.lean#L154) · [Attribution](Derivations.md#origin-phillibconstitutionscenario_at_issue) · [Strict](Graph.html#PhilLib.Constitution.identity_strict)

**Language and metalanguage**  Modal agreement compares stage values across all worlds and times. Literal equality of the two fixed arguments forces agreement under every function.

**Probe**  Assign two distinct individuals the same stage everywhere while allowing constitution. This refutes recovery of identity from profiles unless an additional separation principle is imposed.

<a id="scope-phillibmetaphysicscounterpart"></a>

### PhilLib.Metaphysics.Counterpart

[`Counterpart.AtWorld`](../PhilLib/Metaphysics/Counterpart.lean#L25) · [`Counterpart.conjunction_iff`](../PhilLib/Metaphysics/Counterpart.lean#L110) · [Attribution](Derivations.md#origin-phillibcounterpartconjunction_iff) · [Equivalent](Graph.html#PhilLib.Counterpart.conjunction_iff)

**Strength of assumptions**  Separate possibilities at a target world can have different counterpart witnesses. The converse from conjunction closure to uniqueness quantifies over arbitrary predicates on those witnesses.

**Probe**  If two candidates are available, select each by its own singleton predicate. Both claims hold separately and no candidate supports their conjunction. Restricted qualitative tests could lose this distinction.

<a id="scope-phillibmetaphysicsdependence"></a>

### PhilLib.Metaphysics.Dependence

[`Dependence.Generic`](../PhilLib/Metaphysics/Dependence.lean#L24) · [`Dependence.role_loss`](../PhilLib/Metaphysics/Dependence.lean#L140) · [Attribution](Derivations.md#origin-phillibdependencesingleton_iff) · [Separates](Graph.html#PhilLib.Dependence.role_loss)

**Direction of inference**  Generic dependence requires someone to satisfy the role at every relevant world. Necessary co-presence of a particular individual guarantees only its existence.

**Probe**  Retain the bearer but let it lose the role at one world where the dependent exists. Rigid dependence then supplies no eligible witness there.

<a id="scope-phillibmetaphysicsessence"></a>

### PhilLib.Metaphysics.Essence

[`Essence.Analysis`](../PhilLib/Metaphysics/Essence.lean#L42) · [`Essence.singleton_trilemma`](../PhilLib/Metaphysics/Essence.lean#L180) · [Attribution](Derivations.md#origin-phillibessencepair_setting) · [Trilemma](Graph.html#PhilLib.Essence.singleton_trilemma)

**Direction of inference**  Analysis equates essence with necessity conditional on the subject’s existence. The singleton argument challenges the direction from such necessity to essence.

**Probe**  Require the singleton whenever its member exists and keep membership inessential to that member. Dropping either judgment restores a model, so the negative essence judgment needs its own defense.

<a id="scope-phillibmetaphysicsfissionscope"></a>

### PhilLib.Metaphysics.FissionScope

[`PersonalIdentity.FissionScope.Fits`](../PhilLib/Metaphysics/FissionScope.lean#L36) · [`PersonalIdentity.FissionScope.fits_iff`](../PhilLib/Metaphysics/FissionScope.lean#L69) · [Attribution](Derivations.md#origin-phillibpersonalidentityfissionscopefits_iff) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.FissionScope.fits_iff)

**Strength of assumptions**  Representability permits labels drawn from the full set of stage predicates. Equality of labels travels both ways along every accepted link, even when the psychological relation is directed.

**Probe**  Let two stages at the same date point to a shared successor. The walk through that successor identifies the stages and violates single-stage identity without any forward split.

<a id="scope-phillibmetaphysicsfoundationsandparts"></a>

### PhilLib.Metaphysics.FoundationsAndParts

[`Grounding.Founded`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L12) · [`Grounding.descent`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L16) · [Attribution](Derivations.md#origin-phillibgroundingdescent) · [Implies](Graph.html#PhilLib.Grounding.descent)

**Strength of assumptions**  Foundedness asks for a fundamental ground related directly to each nonfundamental item. Well-founded induction uses transitivity to compress a chain into that direct relation.

**Probe**  Consider a chain of three points with only adjacent arrows. Descent terminates, yet the bottom point has no arrow directly to the top.

<a id="scope-phillibmetaphysicsgrounding"></a>

### PhilLib.Metaphysics.Grounding

[`Grounding.Fundamental`](../PhilLib/Metaphysics/Grounding.lean#L15) · [`Grounding.has_foundation`](../PhilLib/Metaphysics/Grounding.lean#L27) · [Attribution](Derivations.md#origin-phillibgroundingasymmetry)

**Definition**  A fundamental fact is one with no predecessor under the chosen relation. Reaching such a fact by transitivity need only supply one ground.

**Probe**  Give one fact two unrelated minimal predecessors. Each can witness the conclusion, which leaves uniqueness and full explanation unsettled.

<a id="scope-phillibmetaphysicsidentity"></a>

### PhilLib.Metaphysics.Identity

[`Identity.Invariant`](../PhilLib/Metaphysics/Identity.lean#L81) · [`Identity.invariant_pii_equivalent_rigidity`](../PhilLib/Metaphysics/Identity.lean#L88) · [Attribution](Derivations.md#origin-phillibidentityinvariant_pii_equivalent_rigidity) · [Equivalent](Graph.html#PhilLib.Identity.invariant_pii_equivalent_rigidity)

**Strength of assumptions**  The admissible family contains every unary predicate invariant under automorphisms. In a rigid structure this includes all singleton tests.

**Probe**  Restrict the family to a vocabulary containing only the universal predicate. Even a rigid two-point order then has no available unary test separating its points.

<a id="scope-phillibmetaphysicslaws"></a>

### PhilLib.Metaphysics.Laws

[`Laws.FixedStandards`](../PhilLib/Metaphysics/Laws.lean#L172) · [`Laws.governance_conflict`](../PhilLib/Metaphysics/Laws.lean#L202) · [Attribution](Derivations.md#origin-philliblawssupervenes) · [Conflict](Graph.html#PhilLib.Laws.governance_conflict)

**Strength of assumptions**  Fixed standards require the actual distribution to determine both the candidate axioms and their ranking. This already rules out a change of standards at the same distribution.

**Probe**  Vary governance alone while keeping the relevant regularity true in both situations. The inference to instances survives, but agreement with the fixed best-system verdict cannot hold in both.

<a id="scope-phillibmetaphysicsmereology"></a>

### PhilLib.Metaphysics.Mereology

[`Mereology.Fusion`](../PhilLib/Metaphysics/Mereology.lean#L67) · [`Mereology.fusion_unique`](../PhilLib/Metaphysics/Mereology.lean#L71) · [Attribution](Derivations.md#origin-phillibmereologyextensionality)

**Direction of inference**  Fusion is characterized by an overlap profile. Strong supplementation permits recovery of identity from that profile, without requiring an object realizing every profile.

**Probe**  Take equality on two points and request their fusion. No point overlaps both, so uniqueness can hold even where this fusion is absent.

<a id="scope-phillibmetaphysicsnominalism"></a>

### PhilLib.Metaphysics.Nominalism

[`Nominalism.Perfect`](../PhilLib/Metaphysics/Nominalism.lean#L55) · [`Nominalism.agreement_iff`](../PhilLib/Metaphysics/Nominalism.lean#L97) · [Attribution](Derivations.md#origin-phillibnominalismmaximal_iff) · [Equivalent](Graph.html#PhilLib.Nominalism.agreement_iff)

**Competing reading**  Perfection demands that a maximal pairwise resemblance class have a common predicate in the admitted vocabulary. It adds a global constraint to pairwise linkage.

**Probe**  Arrange three members so each pair shares its own predicate while no predicate covers all three. Pairwise community persists and perfection fails.

<a id="scope-phillibmetaphysicspersistence"></a>

### PhilLib.Metaphysics.Persistence

[`Persistence.Slice`](../PhilLib/Metaphysics/Persistence.lean#L39) · [`Persistence.slicing_strict`](../PhilLib/Metaphysics/Persistence.lean#L184) · [Attribution](Derivations.md#origin-phillibpersistencesliced_iff) · [Strict](Graph.html#PhilLib.Persistence.slicing_strict)

**Strength of assumptions**  A slice must be confined to one date and overlap every part of the subject present then. The fusion test only compares overlap with the collection of available slices.

**Probe**  In the two-date history give just the first date a slice. The collection can still match the whole’s overlap profile while failing to furnish a slice at the second date.

<a id="scope-phillibmetaphysicspersonalidentity"></a>

### PhilLib.Metaphysics.PersonalIdentity

[`PersonalIdentity.UniqueAt`](../PhilLib/Metaphysics/PersonalIdentity.lean#L107) · [`PersonalIdentity.DelayedSplit.unique_strict`](../PhilLib/Metaphysics/PersonalIdentity.lean#L277) · [Attribution](Derivations.md#origin-phillibpersonalidentitydelayedsplitlocal_failure) · [Strict](Graph.html#PhilLib.PersonalIdentity.DelayedSplit.unique_strict)

**Direction of inference**  Uniqueness compares endpoints from one source at one specified date. A different target date changes the competitor set, so composing two accepted links requires care.

**Probe**  Follow two successive links whose final date also offers a rival to the original stage. Each short link can pass while the composite fails the uniqueness test.

<a id="scope-phillibmetaphysicsqualities"></a>

### PhilLib.Metaphysics.Qualities

[`Qualities.Particular`](../PhilLib/Metaphysics/Qualities.lean#L28) · [`Qualities.sharing_trilemma`](../PhilLib/Metaphysics/Qualities.lean#L189) · [Attribution](Derivations.md#origin-phillibqualitiesreplica_failure) · [Trilemma](Graph.html#PhilLib.Qualities.sharing_trilemma)

**Definition**  Particularity restricts ownership of each individual quality. It permits several qualities in a single exact-resemblance class.

**Probe**  Give distinct bearers separate representatives of the same kind. Sharing a kind is then compatible with particularity until uniqueness of representatives is imposed.

<a id="scope-phillibmetaphysicsrooteddescent"></a>

### PhilLib.Metaphysics.RootedDescent

[`Grounding.ladder`](../PhilLib/Metaphysics/RootedDescent.lean#L14) · [`Grounding.founded_strict`](../PhilLib/Metaphysics/RootedDescent.lean#L45) · [Attribution](Derivations.md#origin-phillibgroundingfounded_strict) · [Strict](Graph.html#PhilLib.Grounding.founded_strict)

**Direction of inference**  The ladder puts zero below each positive integer while giving every positive integer a larger numerical predecessor. Each point therefore has a route to a base.

**Probe**  Keep taking the larger predecessor instead of zero. This infinite descent separates having some fundamental ground from well-foundedness.

<a id="scope-phillibmetaphysicsstagegrowth"></a>

### PhilLib.Metaphysics.StageGrowth

[`TemporalOntology.Fresh`](../PhilLib/Metaphysics/StageGrowth.lean#L17) · [`TemporalOntology.limit_separates`](../PhilLib/Metaphysics/StageGrowth.lean#L65) · [Attribution](Derivations.md#origin-phillibtemporalontologyproper_of_fresh) · [Separates](Graph.html#PhilLib.TemporalOntology.limit_separates)

**Strength of assumptions**  Novelty requires one entity absent from every earlier stage. Pairwise proper growth permits a different new entity for each comparison.

**Probe**  At finite stage n admit all numbers up to n, then take their union at a limit. The limit strictly exceeds every finite stage while adding no fresh entity.

<a id="scope-phillibmetaphysicssubstance"></a>

### PhilLib.Metaphysics.Substance

[`Substance.History`](../PhilLib/Metaphysics/Substance.lean#L21) · [`Substance.sortal_strict`](../PhilLib/Metaphysics/Substance.lean#L118) · [Attribution](Derivations.md#origin-phillibsubstancecareers_some) · [Strict](Graph.html#PhilLib.Substance.sortal_strict)

**Definition**  A successful sortal test already entails equality of bearers. The history supplies those bearers independently and permits only one stage per bearer per date.

**Probe**  Introduce a temporary phase alongside a stable kind. The stable kind can reidentify a continuing bearer while a test requiring every applicable sortal to continue fails.

<a id="scope-phillibmetaphysicstemporalontology"></a>

### PhilLib.Metaphysics.TemporalOntology

[`TemporalOntology.Growing`](../PhilLib/Metaphysics/TemporalOntology.lean#L25) · [`TemporalOntology.present_growing`](../PhilLib/Metaphysics/TemporalOntology.lean#L115) · [Attribution](Derivations.md#origin-phillibtemporalontologypresent_growing) · [Conflict](Graph.html#PhilLib.TemporalOntology.present_growing)

**Strength of assumptions**  The growing inventory counts individuals present locally or at any earlier date. Its conflict with presentism uses turnover in the occupants.

**Probe**  Keep the same individuals present throughout. Their accumulation agrees with the local range, leaving the two tests unable to distinguish views about the reality of times.

<a id="scope-phillibmetaphysicstheseus"></a>

### PhilLib.Metaphysics.Theseus

[`Theseus.Repair`](../PhilLib/Metaphysics/Theseus.lean#L79) · [`Theseus.reassembly_trilemma`](../PhilLib/Metaphysics/Theseus.lean#L201) · [Attribution](Derivations.md#origin-phillibtheseusreassembly_trilemma) · [Trilemma](Graph.html#PhilLib.Theseus.reassembly_trilemma)

**Model class**  Each visit replaces one original plank in a fixed sequence. The model observes the completed repair and the reconstruction together. Ship labels can recur across dates. A separate constraint forbids sharing a label between distinct simultaneous stages.

**Probe**  With repairs alone, two labelings disagree about survival and both respect the date constraint. Adding the reconstruction leaves every repair intact. Each pair of identity demands still has a model, but all three together force a collision.

<a id="scope-phillibmetaphysicsworlds"></a>

### PhilLib.Metaphysics.Worlds

[`Worlds.Isolated`](../PhilLib/Metaphysics/Worlds.lean#L46) · [`Worlds.maximal_iff`](../PhilLib/Metaphysics/Worlds.lean#L57) · [Attribution](Derivations.md#origin-phillibworldsworldbound) · [Equivalent](Graph.html#PhilLib.Worlds.maximal_iff)

**Model class**  Isolation restricts ties across world boundaries. Deriving maximality uses the atlas assumption that every individual occurs somewhere, while identification of coincident worlds uses extensionality.

**Probe**  Permit a tied individual outside all worlds. Isolation would impose no constraint on that tie but closure of the inhabited world would demand membership.

<a id="field-mind"></a>

## Mind

[ChineseRoom](SemanticAudit.md#scope-phillibmindchineseroom) · [CoCauses](SemanticAudit.md#scope-phillibmindcocauses) · [Elimination](SemanticAudit.md#scope-phillibmindelimination) · [Exclusion](SemanticAudit.md#scope-phillibmindexclusion) · [Global](SemanticAudit.md#scope-phillibmindglobal) · [Identity](SemanticAudit.md#scope-phillibmindidentity) · [JointReference](SemanticAudit.md#scope-phillibmindjointreference) · [Mary](SemanticAudit.md#scope-phillibmindmary) · [RealizationLaws](SemanticAudit.md#scope-phillibmindrealizationlaws) · [Roles](SemanticAudit.md#scope-phillibmindroles) · [Supervenience](SemanticAudit.md#scope-phillibmindsupervenience) · [WorldLabels](SemanticAudit.md#scope-phillibmindworldlabels)

<a id="scope-phillibmindchineseroom"></a>

### PhilLib.Mind.ChineseRoom

[`ChineseRoom.Transfer`](../PhilLib/Mind/ChineseRoom.lean#L143) · [`ChineseRoom.systems_trilemma`](../PhilLib/Mind/ChineseRoom.lean#L171) · [Attribution](Derivations.md#origin-phillibchineseroomsystems_trilemma) · [Trilemma](Graph.html#PhilLib.ChineseRoom.systems_trilemma)

**Competing reading**  The same formal rules apply with a ledger or with memorized records. The operator’s ignorance at both locations is a premise. The disputed transfer principle says that understanding by the internalized system would entail understanding by the person.

**Probe**  Memorizing the records preserves outputs on every finite input list. If transfer holds, ignorance after memorization refutes sufficiency for the system. Allowing the operator to understand after memorization removes that conflict.

<a id="scope-phillibmindcocauses"></a>

### PhilLib.Mind.CoCauses

[`Exclusion.Defeasible`](../PhilLib/Mind/CoCauses.lean#L16) · [`Exclusion.permission_strict`](../PhilLib/Mind/CoCauses.lean#L56) · [Attribution](Derivations.md#origin-phillibexclusionexception_iff) · [Strict](Graph.html#PhilLib.Exclusion.permission_strict)

**Strength of assumptions**  An exception is tested on ordered pairs of sufficient causes. Universal quantification checks the reverse order as well.

**Probe**  Permit the mental cause alongside the physical one in only one order. A joint episode still violates the rule, so strict weakening needs reciprocal permission for some distinct pair.

<a id="scope-phillibmindelimination"></a>

### PhilLib.Mind.Elimination

[`FolkTheory.Failed`](../PhilLib/Mind/Elimination.lean#L36) · [`FolkTheory.failure_strict`](../PhilLib/Mind/Elimination.lean#L82) · [Attribution](Derivations.md#origin-phillibfolktheoryfixed_denotes) · [Strict](Graph.html#PhilLib.FolkTheory.failure_strict)

**Direction of inference**  Failure means there is no assignment satisfying the theory. A term can also lack reference when assignments exist but disagree on its value.

**Probe**  Admit two realizations assigning different values to a single term. Uniqueness fails while the theory remains satisfiable.

<a id="scope-phillibmindexclusion"></a>

### PhilLib.Mind.Exclusion

[`Exclusion.Distinct`](../PhilLib/Mind/Exclusion.lean#L29) · [`Exclusion.exclusion_trilemma`](../PhilLib/Mind/Exclusion.lean#L53) · [Attribution](Derivations.md#origin-phillibexclusionsufficient_physical) · [Trilemma](Graph.html#PhilLib.Exclusion.exclusion_trilemma)

**Definition**  Distinctness requires a sufficient mental cause outside the physical class. Two descriptions of a single physical cause do not meet that condition.

**Probe**  Let the only sufficient cause be both mental and physical. Efficacy survives closure and exclusion, so the trilemma depends on the stronger demand for distinctness.

<a id="scope-phillibmindglobal"></a>

### PhilLib.Mind.Global

[`Supervenience.Intermediate`](../PhilLib/Mind/Global.lean#L36) · [`Supervenience.Profile.shared_strict_separate`](../PhilLib/Mind/Global.lean#L195) · [Attribution](Derivations.md#origin-phillibsupervenienceprofileinvariant_strict_shared) · [Strict](Graph.html#PhilLib.Supervenience.Profile.shared_strict_separate)

**Strength of assumptions**  Intermediate global supervenience requires a single bijection preserving both profiles. Separate physical and mental matches may use different bijections.

**Probe**  Let physical matching require exchanging two individuals and mental matching require the identity. The two existential claims survive without a common witness.

<a id="scope-phillibmindidentity"></a>

### PhilLib.Mind.Identity

[`MindBody.Realized`](../PhilLib/Mind/Identity.lean#L38) · [`MindBody.identity_strict`](../PhilLib/Mind/Identity.lean#L111) · [Attribution](Derivations.md#origin-phillibmindbodyidentity_realized) · [Strict](Graph.html#PhilLib.MindBody.identity_strict)

**Definition**  Realization requires a physical property sufficient across the listed bearers and instantiated by the same subject. The inventory can distinguish coextensive properties.

**Probe**  Give a subject two coextensive properties and mark only one as physical. The latter realizes the mental property without turning that property into a physical inventory entry.

<a id="scope-phillibmindjointreference"></a>

### PhilLib.Mind.JointReference

[`FolkTheory.JointRefers`](../PhilLib/Mind/JointReference.lean#L24) · [`FolkTheory.joint_strict`](../PhilLib/Mind/JointReference.lean#L55) · [Attribution](Derivations.md#origin-phillibfolktheorypartial_gap) · [Strict](Graph.html#PhilLib.FolkTheory.joint_strict)

**Competing reading**  The joint policy requires uniqueness of the whole realizing tuple before a single term receives a value. Pointwise reference only compares one coordinate.

**Probe**  Let all assignments fix the first term while differing on the second. Only the pointwise policy supplies reference for the first term.

<a id="scope-phillibmindmary"></a>

### PhilLib.Mind.Mary

[`Mary.PriorGain`](../PhilLib/Mind/Mary.lean#L58) · [`Mary.knowledge_trilemma`](../PhilLib/Mind/Mary.lean#L163) · [Attribution](Derivations.md#origin-phillibmaryknowledge_trilemma) · [Trilemma](Graph.html#PhilLib.Mary.knowledge_trilemma)

**Strength of assumptions**  The comparisons preserve what Mary already knows and give her all three skills. Completeness covers prior physical facts. Informational physicalism classifies every represented fact as physical. A gain about others requires a fact already true before release.

**Probe**  Recording Mary’s own first sight of red adds a fact without exposing any earlier gap. If she instead learns how red looked to others, either her physical education was incomplete or that fact falls outside the physical inventory.

<a id="scope-phillibmindrealizationlaws"></a>

### PhilLib.Mind.RealizationLaws

[`MindBody.Disjunctive`](../PhilLib/Mind/RealizationLaws.lean#L37) · [`MindBody.disjunctive_iff`](../PhilLib/Mind/RealizationLaws.lean#L44) · [Attribution](Derivations.md#origin-phillibmindbodylaws_realize) · [Equivalent](Graph.html#PhilLib.MindBody.disjunctive_iff)

**Strength of assumptions**  The equivalence assumes the physical vocabulary is closed under the extension of each nonempty family of physical kinds taken in disjunction. This includes arbitrarily large families.

**Probe**  Remove the physical kind covering the union of two disjoint realizers. Separate sufficient kinds can remain without a common biconditional in one structure class.

<a id="scope-phillibmindroles"></a>

### PhilLib.Mind.Roles

[`Machine.Functional`](../PhilLib/Mind/Roles.lean#L46) · [`Machine.latch_conflict`](../PhilLib/Mind/Roles.lean#L95) · [Attribution](Derivations.md#origin-phillibmachinetype_iff) · [Conflict](Graph.html#PhilLib.Machine.latch_conflict)

**Direction of inference**  The functional test requires mental labels to be determined by role. It does not require distinct roles to have different mental labels.

**Probe**  Hold the transition role fixed while changing the substrate bit of the latch. A role-based label repeats, whereas exact substrate matching would have to distinguish these states.

<a id="scope-phillibmindsupervenience"></a>

### PhilLib.Mind.Supervenience

[`Supervenience.Strong`](../PhilLib/Mind/Supervenience.lean#L18) · [`Supervenience.weak_not_strong`](../PhilLib/Mind/Supervenience.lean#L38) · [Attribution](Derivations.md#origin-phillibsupervenienceweak_of_strong)

**Model class**  The strong test compares individuals even in different worlds. The model imposes no closure of the world set under recombination of their features.

**Probe**  Use two worlds whose physical duplicates agree mentally within each world but switch mental values across worlds. This separates the tests on the supplied range and leaves stronger modal closure principles open.

<a id="scope-phillibmindworldlabels"></a>

### PhilLib.Mind.WorldLabels

[`Supervenience.AgreeWhereShared`](../PhilLib/Mind/WorldLabels.lean#L27) · [`Supervenience.match_iff`](../PhilLib/Mind/WorldLabels.lean#L32) · [Attribution](Derivations.md#origin-phillibsupervenienceclassify_weak) · [Equivalent](Graph.html#PhilLib.Supervenience.match_iff)

**Direction of inference**  Agreement between world-specific label functions is tested only at physical profiles realized in both worlds. Full function equality would add constraints on unobserved inputs.

**Probe**  Alter a function at a profile absent from its own world. Its recorded mental labels cannot change, so cross-world supervenience cannot recover the alteration.

<a id="field-philosophyofmathematics"></a>

## PhilosophyOfMathematics

[Abstraction](SemanticAudit.md#scope-phillibphilosophyofmathematicsabstraction) · [Access](SemanticAudit.md#scope-phillibphilosophyofmathematicsaccess) · [Calculus](SemanticAudit.md#scope-phillibphilosophyofmathematicscalculus) · [Positions](SemanticAudit.md#scope-phillibphilosophyofmathematicspositions) · [Practice](SemanticAudit.md#scope-phillibphilosophyofmathematicspractice) · [Predecessor](SemanticAudit.md#scope-phillibphilosophyofmathematicspredecessor) · [Principles](SemanticAudit.md#scope-phillibphilosophyofmathematicsprinciples) · [Witnesses](SemanticAudit.md#scope-phillibphilosophyofmathematicswitnesses)

<a id="scope-phillibphilosophyofmathematicsabstraction"></a>

### PhilLib.PhilosophyOfMathematics.Abstraction

[`Abstraction.BasicLawV`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L67) · [`Abstraction.no_basicLawV`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L71) · [Attribution](Derivations.md#origin-phillibabstractionno_basiclawv)

**Language and metalanguage**  The extension operator returns an individual from the domain on which unrestricted predicates are formed. This lets a diagonal predicate test membership of an extension in its own concept.

**Probe**  Move the output to a separate type of predicates. The identity map can then encode coextension, and the original diagonal application loses its type.

<a id="scope-phillibphilosophyofmathematicsaccess"></a>

### PhilLib.PhilosophyOfMathematics.Access

[`MathAccess.Causal`](../PhilLib/PhilosophyOfMathematics/Access.lean#L41) · [`MathAccess.access_trilemma`](../PhilLib/PhilosophyOfMathematics/Access.lean#L79) · [Attribution](Derivations.md#origin-phillibmathaccessobstruction) · [Trilemma](Graph.html#PhilLib.MathAccess.access_trilemma)

**Competing reading**  The causal requirement targets knowledge of an individual directly. The model already stipulates that an abstract individual cannot stand in causal contact with the knower.

**Probe**  Replace direct access with knowledge of a sentence supported by a proof. To apply the obstruction one would need an additional bridge from proof-based warrant to contact with each object.

<a id="scope-phillibphilosophyofmathematicscalculus"></a>

### PhilLib.PhilosophyOfMathematics.Calculus

[`FormalGame.Play`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L72) · [`FormalGame.rules_strict`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L115) · [Attribution](Derivations.md#origin-phillibformalgameplay_sound) · [Strict](Graph.html#PhilLib.FormalGame.rules_strict)

**Definition**  Consistency excludes a derivation of the designated absurdity token. The play rules explicitly convert opposite signs to absurdity and permit arbitrary conclusions afterward.

**Probe**  Place opposite signs in the initial position but omit the absurdity token. Copying retains consistency by this test, whereas the clash rule destroys it before explosion is needed.

<a id="scope-phillibphilosophyofmathematicspositions"></a>

### PhilLib.PhilosophyOfMathematics.Positions

[`Positions.Generated`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L28) · [`Positions.categorical`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L92) · [Attribution](Derivations.md#origin-phillibpositionsterms) · [Equivalent](Graph.html#PhilLib.Positions.categorical)

**Strength of assumptions**  Full generation places every element at an externally indexed finite iterate of the chosen base. Base and successor preservation can then determine the entire map.

**Probe**  Add a disjoint successor chain with its own starting point. Preserving the original base no longer fixes the image of that extra chain.

<a id="scope-phillibphilosophyofmathematicspractice"></a>

### PhilLib.PhilosophyOfMathematics.Practice

[`MathAccess.Demand`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L41) · [`MathAccess.explanatory_trilemma`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L59) · [Attribution](Derivations.md#origin-phillibmathaccessreliable_iff) · [Trilemma](Graph.html#PhilLib.MathAccess.explanatory_trilemma)

**Strength of assumptions**  The demand makes possible explanation a necessary condition of justification. The additional barrier denies such explanation conditional on platonism, independently of the observed reliability record.

**Probe**  Keep a nonempty reliable record and permit an explanation under platonism. This removes the barrier and allows justification to meet the demand.

<a id="scope-phillibphilosophyofmathematicspredecessor"></a>

### PhilLib.PhilosophyOfMathematics.Predecessor

[`FregeStep.Before`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L23) · [`FregeStep.room_iff`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L96) · [Attribution](Derivations.md#origin-phillibfregesteproom_iff) · [Equivalent](Graph.html#PhilLib.FregeStep.room_iff)

**Model class**  Successor is defined by deleting an instance from a representative in one fixed domain. A predecessor class must therefore admit a representative with a spare individual.

**Probe**  Take the full concept on a finite domain. Its number exhausts the carrier and fails the spare-individual test, so unrestricted succession requires more than abstraction.

<a id="scope-phillibphilosophyofmathematicsprinciples"></a>

### PhilLib.PhilosophyOfMathematics.Principles

[`Abstraction.Abstracts`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L24) · [`Abstraction.criterion_conflict`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L76) · [Attribution](Derivations.md#origin-phillibabstractioncriterion_conflict) · [Conflict](Graph.html#PhilLib.Abstraction.criterion_conflict)

**Competing reading**  The conflict compares two exact criteria for a single identity relation on concepts. It does not require two separately typed abstraction operators to agree.

**Probe**  Take distinct singleton concepts. They have equal cardinality and different extensions, forcing opposite answers only when both criteria govern the same relation.

<a id="scope-phillibphilosophyofmathematicswitnesses"></a>

### PhilLib.PhilosophyOfMathematics.Witnesses

[`Witnesses.Named`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L32) · [`Witnesses.branch_strict`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L103) · [Attribution](Derivations.md#origin-phillibwitnessesextract_iff) · [Strict](Graph.html#PhilLib.Witnesses.branch_strict)

**Direction of inference**  A named witness fixes the candidate outside the double negation. Irrefutable existence permits different candidates to become verifiable at incompatible extensions.

**Probe**  Give each of three terminal extensions its own verified candidate. Existence cannot be refuted at the root, yet each particular candidate fails on another branch.

<a id="field-politics"></a>

## Politics

[Distribution](SemanticAudit.md#scope-phillibpoliticsdistribution) · [Entitlement](SemanticAudit.md#scope-phillibpoliticsentitlement) · [Liberties](SemanticAudit.md#scope-phillibpoliticsliberties) · [Rectification](SemanticAudit.md#scope-phillibpoliticsrectification)

<a id="scope-phillibpoliticsdistribution"></a>

### PhilLib.Politics.Distribution

[`Fairness.Eligible`](../PhilLib/Politics/Distribution.lean#L20) · [`Fairness.feasible_iff`](../PhilLib/Politics/Distribution.lean#L53) · [Attribution](Derivations.md#origin-phillibfairnesseligible_iff) · [Equivalent](Graph.html#PhilLib.Fairness.feasible_iff)

**Strength of assumptions**  Priority of liberty and opportunity constrains the chosen scheme via a menu containing some eligible option. Only the worst of two goods levels enters the final comparison.

**Probe**  Take a singleton menu failing the liberty condition. The sole option is unbeaten, so the eligibility conclusion would fail without the feasibility witness.

<a id="scope-phillibpoliticsentitlement"></a>

### PhilLib.Politics.Entitlement

[`Title.Entitled`](../PhilLib/Politics/Entitlement.lean#L40) · [`Title.consent_strict`](../PhilLib/Politics/Entitlement.lean#L91) · [Attribution](Derivations.md#origin-phillibtitleconsent_strict) · [Strict](Graph.html#PhilLib.Title.consent_strict)

**Definition**  Title is generated by an admissible acquisition and transfers from the current holder. Licensing each transaction alone omits the chain of holders.

**Probe**  Start with a valid acquisition by one person and let someone else initiate a licensed sale. The transaction passes its license test but lacks title at the grantor.

<a id="scope-phillibpoliticsliberties"></a>

### PhilLib.Politics.Liberties

[`Civic.Common`](../PhilLib/Politics/Liberties.lean#L42) · [`Civic.pairwise_strict`](../PhilLib/Politics/Liberties.lean#L60) · [Attribution](Derivations.md#origin-phillibciviccommon_strict) · [Strict](Graph.html#PhilLib.Civic.pairwise_strict)

**Language and metalanguage**  One reason shared by all citizens has a different quantifier order from a reason supplied separately for each pair of citizens.

**Probe**  Give three citizens the reason sets {a,b}, {b,c} and {a,c}. Pairwise overlap survives, while no reason works across all three citizens.

<a id="scope-phillibpoliticsrectification"></a>

### PhilLib.Politics.Rectification

[`Title.Inquiry`](../PhilLib/Politics/Rectification.lean#L20) · [`Title.secure_implies_possible`](../PhilLib/Politics/Rectification.lean#L39) · [Attribution](Derivations.md#origin-phillibtitlesecure_implies_possible) · [Implies](Graph.html#PhilLib.Title.secure_implies_possible)

**Strength of assumptions**  An inquiry must contain an eligible valid history, even though the actual history is defective. This existence field supports the move from universal to existential title.

**Probe**  Allow only the defective actual history. Every candidate passes the universal conditional vacuously, and none has an eligible valid history as a witness.

<a id="field-religion"></a>

## Religion

[Cosmological](SemanticAudit.md#scope-phillibreligioncosmological) · [Design](SemanticAudit.md#scope-phillibreligiondesign) · [Evil](SemanticAudit.md#scope-phillibreligionevil) · [Indifference](SemanticAudit.md#scope-phillibreligionindifference) · [Ontological](SemanticAudit.md#scope-phillibreligionontological) · [Prevention](SemanticAudit.md#scope-phillibreligionprevention)

<a id="scope-phillibreligioncosmological"></a>

### PhilLib.Religion.Cosmological

[`Cosmological.Founded`](../PhilLib/Religion/Cosmological.lean#L33) · [`Cosmological.existence`](../PhilLib/Religion/Cosmological.lean#L61) · [Attribution](Derivations.md#origin-phillibcosmologicalpsr_iff) · [Implies](Graph.html#PhilLib.Cosmological.existence)

**Strength of assumptions**  Well-founded explanation already requires a minimal item on a nonempty carrier. The sufficient-reason principle rules out contingency at such a root.

**Probe**  Allow every natural number to be explained by its successor and mark them all contingent. The sufficient-reason demand survives while the base disappears.

<a id="scope-phillibreligiondesign"></a>

### PhilLib.Religion.Design

[`Design.Aggregate`](../PhilLib/Religion/Design.lean#L64) · [`Design.rivals_strict`](../PhilLib/Religion/Design.lean#L78) · [Attribution](Derivations.md#origin-phillibdesignevidence_iff) · [Strict](Graph.html#PhilLib.Design.rivals_strict)

**Direction of inference**  The pooled comparison weights the two alternative likelihoods by their case counts. A positive margin against the pool need not be positive against each rival.

**Probe**  Give design one hit and one miss, the first rival one hit alone and the second three misses. Design beats the pooled quarter but loses to the first rival.

<a id="scope-phillibreligionevil"></a>

### PhilLib.Religion.Evil

[`Evil.Good`](../PhilLib/Religion/Evil.lean#L32) · [`Evil.minimal`](../PhilLib/Religion/Evil.lean#L107) · [Attribution](Derivations.md#origin-phillibevilremoval) · [MinimalConflict](Graph.html#PhilLib.Evil.minimal)

**Definition**  Goodness is a conditional requirement for an occurring evil that is known and preventable. The reason predicate is supplied separately and is not derived from a theory of value.

**Probe**  Retain one occurrence while deleting awareness, power, the policy or gratuitousness in turn. Each deletion allows a witness, isolating the four premises without defending their truth.

<a id="scope-phillibreligionindifference"></a>

### PhilLib.Religion.Indifference

[`Evil.Specific`](../PhilLib/Religion/Indifference.lean#L29) · [`Evil.rival_independent`](../PhilLib/Religion/Indifference.lean#L82) · [Attribution](Derivations.md#origin-phillibevilcontest_iff) · [Independent](Graph.html#PhilLib.Evil.rival_independent)

**Competing reading**  Indifference is only one non-theistic competitor. Incremental disconfirmation compares theism against a mixture that also contains a residual class.

**Probe**  Keep the likelihoods under theism and indifference fixed and vary the residual block. A sufficiently large block on the opposite side can reverse the pooled comparison.

<a id="scope-phillibreligionontological"></a>

### PhilLib.Religion.Ontological

[`Ontological.StableAt`](../PhilLib/Religion/Ontological.lean#L80) · [`Ontological.two_world_trilemma`](../PhilLib/Religion/Ontological.lean#L168) · [Attribution](Derivations.md#origin-phillibontologicalpremises_conflict) · [Trilemma](Graph.html#PhilLib.Ontological.two_world_trilemma)

**Language and metalanguage**  Local stability requires the conditional from truth to necessity at each accessible point. It is weaker in scope than asserting that condition at every world of an arbitrary frame.

**Probe**  On the universal two-world frame, let truth vary across worlds. The rival possibility claims then coexist when stability is dropped. The trilemma compares propositional conditions, leaving the interpretation of greatness open.

<a id="scope-phillibreligionprevention"></a>

### PhilLib.Religion.Prevention

[`Prevention.Uniform`](../PhilLib/Religion/Prevention.lean#L32) · [`Prevention.uniform_strict`](../PhilLib/Religion/Prevention.lean#L80) · [Attribution](Derivations.md#origin-phillibpreventionuniform_strict) · [Strict](Graph.html#PhilLib.Prevention.uniform_strict)

**Strength of assumptions**  Uniform cost chooses a single type of cost for all available prevention plans. The weaker policy allows each plan to incur a different cost.

**Probe**  Give one plan a lost good alone and another comparable harm alone. Every plan has a cost even though no one cost applies to all plans.

<a id="field-science"></a>

## Science

[Abduction](SemanticAudit.md#scope-phillibscienceabduction) · [Adequacy](SemanticAudit.md#scope-phillibscienceadequacy) · [Confirmation](SemanticAudit.md#scope-phillibscienceconfirmation) · [Explanation](SemanticAudit.md#scope-phillibscienceexplanation) · [Falsification](SemanticAudit.md#scope-phillibsciencefalsification) · [Graphs](SemanticAudit.md#scope-phillibsciencegraphs) · [Identification](SemanticAudit.md#scope-phillibscienceidentification) · [Intervention](SemanticAudit.md#scope-phillibscienceintervention) · [Mediation](SemanticAudit.md#scope-phillibsciencemediation) · [NicodDirect](SemanticAudit.md#scope-phillibsciencenicoddirect) · [RavenScope](SemanticAudit.md#scope-phillibscienceravenscope) · [Ravens](SemanticAudit.md#scope-phillibscienceravens) · [StructuralAdequacy](SemanticAudit.md#scope-phillibsciencestructuraladequacy)

<a id="scope-phillibscienceabduction"></a>

### PhilLib.Science.Abduction

[`Abduction.Wins`](../PhilLib/Science/Abduction.lean#L32) · [`Abduction.unique_iff`](../PhilLib/Science/Abduction.lean#L48) · [Attribution](Derivations.md#origin-phillibabductionwins_best) · [Equivalent](Graph.html#PhilLib.Abduction.unique_iff)

**Competing reading**  A natural-number score orders every pair of merits, and Best requires a candidate to weakly dominate all live alternatives. An undefeated-candidate reading can diverge on partial orders.

**Probe**  Compare an isolated candidate with an incomparable ascending chain having no maximum. Only the isolated candidate is undefeated, yet it fails the model’s stronger test of dominating every rival.

<a id="scope-phillibscienceadequacy"></a>

### PhilLib.Science.Adequacy

[`Science.Adequacy.Adequate`](../PhilLib/Science/Adequacy.lean#L34) · [`Science.Adequacy.recovery_iff`](../PhilLib/Science/Adequacy.lean#L63) · [Attribution](Derivations.md#origin-phillibscienceadequacyrecovery_iff) · [Equivalent](Graph.html#PhilLib.Science.Adequacy.recovery_iff)

**Model class**  Adequacy demands a common model matching all observables. The recovery criterion tests every theory over Boolean answer assignments.

**Probe**  With one hidden question, choose a theory forcing the opposite hidden answer and leave all observables unchanged. A singleton answer type would block this counterexample.

<a id="scope-phillibscienceconfirmation"></a>

### PhilLib.Science.Confirmation

[`Confirmation.Table`](../PhilLib/Science/Confirmation.lean#L16) · [`Confirmation.bayes_likelihood`](../PhilLib/Science/Confirmation.lean#L56) · [Attribution](Derivations.md#origin-phillibconfirmationraises_iff) · [Equivalent](Graph.html#PhilLib.Confirmation.bayes_likelihood)

**Model class**  Both hypothesis rows and the evidence column have positive mass. The likelihood comparison uses the complementary row as its rival.

**Probe**  Set both evidence counts to zero. Cross multiplication still gives equal sides, but conditioning on that evidence would be undefined, so the algebra alone cannot justify the probabilistic reading.

<a id="scope-phillibscienceexplanation"></a>

### PhilLib.Science.Explanation

[`Explanation.Argument`](../PhilLib/Science/Explanation.lean#L18) · [`Explanation.direction_strict`](../PhilLib/Science/Explanation.lean#L98) · [Attribution](Derivations.md#origin-phillibexplanationpole_iff) · [Strict](Graph.html#PhilLib.Explanation.direction_strict)

**Competing reading**  Lawhood and direction are separate fields. Derivability from a law and initial conditions cannot by itself establish explanatory direction.

**Probe**  Reverse the two variables in the pole example while keeping their equality law. Both deductions remain available, whereas the chosen manipulation distinguishes the directions.

<a id="scope-phillibsciencefalsification"></a>

### PhilLib.Science.Falsification

[`Falsification.Test`](../PhilLib/Science/Falsification.lean#L14) · [`Falsification.isolate`](../PhilLib/Science/Falsification.lean#L46) · [Attribution](Derivations.md#origin-phillibfalsificationdisjunction) · [Implies](Graph.html#PhilLib.Falsification.isolate)

**Strength of assumptions**  Only the conjunction of theory and all auxiliary conditions guarantees the prediction. Isolated refutation requires each auxiliary at the actual world.

**Probe**  Take a true theory, one false auxiliary and a false prediction on a singleton world. The conditional derivation holds, yet failure cannot single out the theory.

<a id="scope-phillibsciencegraphs"></a>

### PhilLib.Science.Graphs

[`Science.Graph.Identifies`](../PhilLib/Science/Graphs.lean#L83) · [`Science.Graph.overlap_iff`](../PhilLib/Science/Graphs.lean#L101) · [Attribution](Derivations.md#origin-phillibsciencegraphoverlap_sufficient) · [Equivalent](Graph.html#PhilLib.Science.Graph.overlap_iff)

**Model class**  Potential responses are functions only of the recorded stratum and treatment. Necessity of overlap uses Boolean outcomes and unrestricted response functions.

**Probe**  Change one unobserved treatment cell in a represented stratum. Two Boolean tables can disagree there while producing the same observations. A constant outcome space removes that contrast.

<a id="scope-phillibscienceidentification"></a>

### PhilLib.Science.Identification

[`Identification.Known`](../PhilLib/Science/Identification.lean#L28) · [`Identification.known_equivalent_tests`](../PhilLib/Science/Identification.lean#L42) · [Attribution](Derivations.md#origin-phillibidentificationobservation_s5) · [Equivalent](Graph.html#PhilLib.Identification.known_equivalent_tests)

**Language and metalanguage**  Knowledge means constancy of a target across all observationally indistinguishable cases. The converse from tests quantifies over arbitrary predicates on target values.

**Probe**  Keep the observation constant on two cases with different target values. Tests restricted to tautologies cannot distinguish them, but the predicate naming the first value can.

<a id="scope-phillibscienceintervention"></a>

### PhilLib.Science.Intervention

[`Science.Covered`](../PhilLib/Science/Intervention.lean#L59) · [`Science.identified`](../PhilLib/Science/Intervention.lean#L62) · [Attribution](Derivations.md#origin-phillibscienceidentified)

**Strength of assumptions**  Coverage is required for the chosen treatment and responses must be homogeneous across backgrounds. The observation is the entire function indexed by background.

**Probe**  Keep coverage but permit the outcome to track the background. The direct and common-cause Boolean models agree observationally and separate after fixing treatment.

<a id="scope-phillibsciencemediation"></a>

### PhilLib.Science.Mediation

[`Science.Mediation.Controlled`](../PhilLib/Science/Mediation.lean#L35) · [`Science.Mediation.controlled_strict`](../PhilLib/Science/Mediation.lean#L64) · [Attribution](Derivations.md#origin-phillibsciencemediationindependent) · [Strict](Graph.html#PhilLib.Science.Mediation.controlled_strict)

**Direction of inference**  A controlled contrast may fix any mediator value. The natural contrast must hold the mediator at a value actually generated for the reference treatment in that background.

**Probe**  Let the mediator always be false and make treatment matter only when it is fixed to true. The controlled contrast is available, but no natural contrast reaches that setting.

<a id="scope-phillibsciencenicoddirect"></a>

### PhilLib.Science.NicodDirect

[`Nicod.Transfer`](../PhilLib/Science/NicodDirect.lean#L20) · [`Nicod.transfer_iff`](../PhilLib/Science/NicodDirect.lean#L53) · [Attribution](Derivations.md#origin-phillibnicodextensive) · [Equivalent](Graph.html#PhilLib.Nicod.transfer_iff)

**Language and metalanguage**  Evidence transfers from any law with the same pointwise material satisfaction predicate. The quantifier allows reformulating both the antecedent and consequent.

**Probe**  A white shoe fails the direct raven test. Use a law with an always-true antecedent and the old satisfaction predicate as consequent to see why transfer still accepts it.

<a id="scope-phillibscienceravenscope"></a>

### PhilLib.Science.RavenScope

[`Ravens.Scope.nonblackTable`](../PhilLib/Science/RavenScope.lean#L308) · [`Ravens.Scope.selection_reversal`](../PhilLib/Science/RavenScope.lean#L325) · [Attribution](Derivations.md#origin-phillibravensscopenonblack_predicts) · [Compatible](Graph.html#PhilLib.Ravens.Scope.selection_reversal)

**Model class**  Selecting nonblack observations removes black ravens and black shoes. Positive white-shoe mass under the hypothesis and a possible white raven against it are built into the comparison.

**Probe**  Compare white-shoe support before and after this restriction. The same sample can disfavor the hypothesis for the unrestricted observation yet favor it after selection.

<a id="scope-phillibscienceravens"></a>

### PhilLib.Science.Ravens

[`Ravens.Invariant`](../PhilLib/Science/Ravens.lean#L48) · [`Ravens.invariance_strict`](../PhilLib/Science/Ravens.lean#L111) · [Attribution](Derivations.md#origin-phillibravenssupport_of_satisfaction) · [Strict](Graph.html#PhilLib.Ravens.invariance_strict)

**Strength of assumptions**  Full invariance identifies laws agreeing on every individual’s material satisfaction. Invariance under contraposition tests only the specified transformation.

**Probe**  Compare two laws that both hold throughout, one with both predicates always true and another with false antecedent and true consequent. Matching antecedent and consequent is preserved by contraposition but distinguishes these laws.

<a id="scope-phillibsciencestructuraladequacy"></a>

### PhilLib.Science.StructuralAdequacy

[`Science.StructureFit.Renaming`](../PhilLib/Science/StructuralAdequacy.lean#L17) · [`Science.StructureFit.empirical_strict`](../PhilLib/Science/StructuralAdequacy.lean#L96) · [Attribution](Derivations.md#origin-phillibsciencestructurefitreversed_fit) · [Strict](Graph.html#PhilLib.Science.StructureFit.empirical_strict)

**Definition**  One bijection relabels both endpoints of every query. It preserves the observable domain as a set, allowing individual observable pairs to move.

**Probe**  Swap the Boolean entities in the reversed network. The fit recovers after the swap, but requiring each observable pair to remain fixed prevents that rescue.

<a id="field-social"></a>

## Social

[Arrow](SemanticAudit.md#scope-phillibsocialarrow) · [Domain](SemanticAudit.md#scope-phillibsocialdomain) · [Preferences](SemanticAudit.md#scope-phillibsocialpreferences) · [Range](SemanticAudit.md#scope-phillibsocialrange) · [Strategy](SemanticAudit.md#scope-phillibsocialstrategy) · [WeakArrow](SemanticAudit.md#scope-phillibsocialweakarrow)

<a id="scope-phillibsocialarrow"></a>

### PhilLib.Social.Arrow

[`SocialChoice.ArrowRule`](../PhilLib/Social/Arrow.lean#L110) · [`SocialChoice.arrow`](../PhilLib/Social/Arrow.lean#L261) · [Attribution](Derivations.md#origin-phillibsocialchoicearrow) · [Equivalent](Graph.html#PhilLib.SocialChoice.arrow)

**Model class**  The rule ranges over all strict individual ballots on an agenda with at least three alternatives and a finite voter cover. Strictness is needed to recover exact copying from a decisive voter.

**Probe**  Allow indifference and break the decisive voter’s ties by a background order. Binding on strict pairs can persist while copying fails, as in the weak-ballot model.

<a id="scope-phillibsocialdomain"></a>

### PhilLib.Social.Domain

[`SocialChoice.Peaks`](../PhilLib/Social/Domain.lean#L29) · [`SocialChoice.peaks_order`](../PhilLib/Social/Domain.lean#L84) · [Attribution](Derivations.md#origin-phillibsocialchoicepeaks_protect) · [Implies](Graph.html#PhilLib.SocialChoice.peaks_order)

**Direction of inference**  The axis condition prevents a middle alternative from being ranked last on any ordered triple. Transitivity of majority for three voters does not supply a best alternative on an infinite agenda.

**Probe**  Take three identical strict ballots preferring larger natural numbers with that order as axis. Majority is transitive but each option loses to its successor.

<a id="scope-phillibsocialpreferences"></a>

### PhilLib.Social.Preferences

[`Preferences.Ordinal`](../PhilLib/Social/Preferences.lean#L118) · [`Preferences.ordinal_conflict`](../PhilLib/Social/Preferences.lean#L214) · [Attribution](Derivations.md#origin-phillibpreferencesrisk_strict) · [Conflict](Graph.html#PhilLib.Preferences.ordinal_conflict)

**Strength of assumptions**  Ordinal invariance quantifies over changes of an input score that preserve strict prize order. Expected utility evaluates that very input scale.

**Probe**  Keep only two possible prizes and test compatibility. Reintroduce three prizes with a nonlinear regrading.

<a id="scope-phillibsocialrange"></a>

### PhilLib.Social.Range

[`SocialChoice.RangeIs`](../PhilLib/Social/Range.lean#L52) · [`SocialChoice.range_iff`](../PhilLib/Social/Range.lean#L91) · [Attribution](Derivations.md#origin-phillibsocialchoicerange_iff) · [Equivalent](Graph.html#PhilLib.SocialChoice.range_iff)

**Model class**  The three alternatives must be attainable. A background ballot extends orders on the attainable subtype to full reports.

**Probe**  Use the two-outcome veto rule where any vote for true suffices. Onto choice and strategy-proofness then coexist without a fixed voter always receiving the top choice.

<a id="scope-phillibsocialstrategy"></a>

### PhilLib.Social.Strategy

[`SocialChoice.StrategyProof`](../PhilLib/Social/Strategy.lean#L24) · [`SocialChoice.gibbard`](../PhilLib/Social/Strategy.lean#L212) · [Attribution](Derivations.md#origin-phillibsocialchoicegibbard) · [Equivalent](Graph.html#PhilLib.SocialChoice.gibbard)

**Strength of assumptions**  A deviation changes just one report while all other reports remain fixed. Onto choice adds a separate restriction to the equivalence with a fixed voter’s top choice.

**Probe**  Remove the onto requirement and always choose one designated alternative. No unilateral report can improve the outcome, yet every voter can rank another alternative first.

<a id="scope-phillibsocialweakarrow"></a>

### PhilLib.Social.WeakArrow

[`SocialChoice.Weak.Copies`](../PhilLib/Social/WeakArrow.lean#L34) · [`SocialChoice.Weak.projection_strict`](../PhilLib/Social/WeakArrow.lean#L154) · [Attribution](Derivations.md#origin-phillibsocialchoiceweakprojection) · [Strict](Graph.html#PhilLib.SocialChoice.Weak.projection_strict)

**Direction of inference**  Binding preserves a voter’s strict comparisons. Copying the whole strict relation also preserves every indifference in that report.

**Probe**  Take a profile where everyone ties all options, and refine a selected voter’s report by a fixed strict order. The refinement leaves strict votes binding while producing an order no voter submitted.
