# Reassessment of groups formerly supported by secondary literature

[Method](Fidelity.md) · [Original cohort](../catalog/secondary-baseline.json) · [Current group register](Audit.md) · [Entry reviews](SourceReview.md)

The cohort fixes the original members of every affected group. Each reading below assesses the listed results together. Follow the proof names to inspect the quantifiers. A comparison link opens its formal relation. A related result may test a rival interpretation or show what survives after changing the assumptions. The link itself asserts no implication.

Primary means a passage in a work advancing the cited formulation. This may be a later formalization, an excerpt or a translation. It does not establish priority or attribute the Lean proof to the author. Secondary means that direct support for this reading is still incomplete. Retain keeps the interpretation, qualify restricts it and correct changes the reading or adds a missing distinction. These notes are AI-assisted and carry no independent approval.

| Area | Groups | Theorems | Primary | Secondary | Retain | Qualify | Correct | With comparison |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [Action](#groups-action) | 7 | 17 | 7 | 0 | 1 | 5 | 1 | 2 |
| [Aesthetics](#groups-aesthetics) | 4 | 12 | 4 | 0 | 0 | 4 | 0 | 2 |
| [Decision](#groups-decision) | 3 | 7 | 3 | 0 | 1 | 2 | 0 | 0 |
| [Epistemology](#groups-epistemology) | 31 | 87 | 31 | 0 | 6 | 21 | 4 | 7 |
| [Ethics](#groups-ethics) | 13 | 47 | 13 | 0 | 1 | 8 | 4 | 8 |
| [Language](#groups-language) | 21 | 63 | 21 | 0 | 0 | 17 | 4 | 4 |
| [Law](#groups-law) | 3 | 11 | 3 | 0 | 0 | 3 | 0 | 0 |
| [Logic](#groups-logic) | 36 | 117 | 36 | 0 | 15 | 20 | 1 | 1 |
| [Metaethics](#groups-metaethics) | 4 | 16 | 4 | 0 | 0 | 4 | 0 | 1 |
| [Metaphysics](#groups-metaphysics) | 26 | 85 | 26 | 0 | 10 | 15 | 1 | 2 |
| [Mind](#groups-mind) | 7 | 22 | 7 | 0 | 0 | 5 | 2 | 2 |
| [PhilosophyOfMathematics](#groups-philosophyofmathematics) | 8 | 24 | 8 | 0 | 0 | 8 | 0 | 0 |
| [Politics](#groups-politics) | 2 | 6 | 2 | 0 | 0 | 2 | 0 | 0 |
| [Religion](#groups-religion) | 4 | 13 | 4 | 0 | 0 | 3 | 1 | 1 |
| [Science](#groups-science) | 15 | 43 | 15 | 0 | 4 | 10 | 1 | 1 |
| [Social](#groups-social) | 2 | 6 | 2 | 0 | 0 | 1 | 1 | 1 |
| Total | 186 | 576 | 186 | 0 | 38 | 128 | 20 | 32 |

## Comparisons testing another reading

These links lead from the original group to a separate formal result. The classification in the last column belongs to that result. Its hypotheses and carrier can differ from the original group.

| Original group | Action | Related result | Relation |
| --- | --- | --- | --- |
| [Cutting incoming edges](GroupReview.md#group-phillibsciencegraphdirect_iff) | correct | [`Science.Mediation.independent`](Graph.html#PhilLib.Science.Mediation.independent) | Independent |
| [Updating a book](GroupReview.md#group-phillibcredenceupdate_iff) | correct | [`Credence.sharp_strict`](Graph.html#PhilLib.Credence.sharp_strict) | Strict |
| [Ratio characterization](GroupReview.md#group-phillibcredencecertain_meet) | correct | [`Credence.mixture_iff`](Graph.html#PhilLib.Credence.mixture_iff) | Equivalent |
| [Knowledge and justification across a report](GroupReview.md#group-phillibtestimonynecessity_iff) | correct | [`Testimony.upstream_strict`](Graph.html#PhilLib.Testimony.upstream_strict) | Strict |
| [Inheritance and generation of justification](GroupReview.md#group-phillibtestimonygenerated_iff) | correct | [`Testimony.sharing_strict`](Graph.html#PhilLib.Testimony.sharing_strict) | Strict |
| [Knowability on a shared frame](GroupReview.md#group-phillibinteractionsfitch_collapse) | correct | [`RestrictedFitch.restricted_strict`](Graph.html#PhilLib.RestrictedFitch.restricted_strict) | Strict |
| [Omission and an opinionated speaker](GroupReview.md#group-philliblanguageimplicaturefewer_alternatives) | correct | [`Language.SecondaryImplicature.consistency_iff`](Graph.html#PhilLib.Language.SecondaryImplicature.consistency_iff) | Equivalent |
| [Symmetric stronger alternatives](GroupReview.md#group-philliblanguageimplicaturecompetitors) | correct | [`Language.SecondaryImplicature.blocked`](Graph.html#PhilLib.Language.SecondaryImplicature.blocked) | Equivalent |
| [Three projection rules for conjunction](GroupReview.md#group-philliblanguageprojectionweak_iff) | correct | [`Language.ProjectionOrders.uniform_strict`](Graph.html#PhilLib.Language.ProjectionOrders.uniform_strict) | Strict |
| [Local satisfaction and pointwise evaluation](GroupReview.md#group-philliblanguageprojectionprojection_iff) | correct | [`Language.ProjectionOrders.negated_strict`](Graph.html#PhilLib.Language.ProjectionOrders.negated_strict) | Strict |
| [Physical kinds as their own realizers](GroupReview.md#group-phillibmindbodyidentity_realized) | correct | [`MindBody.law_strict`](Graph.html#PhilLib.MindBody.law_strict) | Strict |
| [Reference by descriptive agreement](GroupReview.md#group-phillibfolktheoryrefers_iff) | correct | [`FolkTheory.joint_strict`](Graph.html#PhilLib.FolkTheory.joint_strict) | Strict |
| [Adverse evidence without exclusion](GroupReview.md#group-phillibevilagainst_iff) | correct | [`Evil.rival_independent`](Graph.html#PhilLib.Evil.rival_independent) | Independent |
| [Orders with and without atoms](GroupReview.md#group-phillibmereologydiscrete) | correct | [`Mereology.BinaryParts.supplemented_conflict`](Graph.html#PhilLib.Mereology.BinaryParts.supplemented_conflict) | Conflict |
| [Arrow on strict ballots](GroupReview.md#group-phillibsocialchoicearrow) | correct | [`SocialChoice.Weak.projection_strict`](Graph.html#PhilLib.SocialChoice.Weak.projection_strict) | Strict |
| [When optimal rules track local optima](GroupReview.md#group-phillibconsequencesseparable) | correct | [`Consequences.teaching_conflict`](Graph.html#PhilLib.Consequences.teaching_conflict) | Conflict |
| [Harm in the plan or causal route](GroupReview.md#group-phillibdoubleeffectmeans_block) | correct | [`DoubleEffect.agency_independent`](Graph.html#PhilLib.DoubleEffect.agency_independent) | Independent |
| [Intention through means and ends](GroupReview.md#group-phillibintentionleast) | correct | [`Intention.ticket_strict`](Graph.html#PhilLib.Intention.ticket_strict) | Strict |
| [Feasibility and ideality](GroupReview.md#group-phillibdeonticability_iff) | correct | [`Deontic.control_strict`](Graph.html#PhilLib.Deontic.control_strict) | Strict |
| [Progressive transfers](GroupReview.md#group-phillibdistributionleximin_transfer) | correct | [`Distribution.anonymous_transfer`](Graph.html#PhilLib.Distribution.anonymous_transfer) | Equivalent |
| [The Moore conjunction](GroupReview.md#group-phillibepistemologymoore_unknowable) | qualify | [`RestrictedFitch.restricted_strict`](Graph.html#PhilLib.RestrictedFitch.restricted_strict) | Strict |
| [Existence of ignorance and of an unknowable truth](GroupReview.md#group-phillibepistemologyignorance_implies_unknowable) | qualify | [`Epistemology.FitchScope.full_iff`](Graph.html#PhilLib.Epistemology.FitchScope.full_iff) | Equivalent |
| [Ignorance now and ignorance throughout a history](GroupReview.md#group-phillibepistemologyever_sound) | qualify | [`Epistemology.FitchScope.bits_strict`](Graph.html#PhilLib.Epistemology.FitchScope.bits_strict) | Strict |
| [The least growing inventory](GroupReview.md#group-phillibtemporalontologygrowth) | qualify | [`TemporalOntology.fresh_strict`](Graph.html#PhilLib.TemporalOntology.fresh_strict) | Strict |
| [Individual objections and strongest claims](GroupReview.md#group-phillibcomplaintsmatched) | qualify | [`Complaints.rescue_strict`](Graph.html#PhilLib.Complaints.rescue_strict) | Strict |
| [Flipping the switch](GroupReview.md#group-phillibintentionaim_strict) | qualify | [`Intention.foresight_iff`](Graph.html#PhilLib.Intention.foresight_iff) | Equivalent |
| [Success or systematic error](GroupReview.md#group-phillibmoralclaimserror_iff) | qualify | [`MoralClaims.gap_strict`](Graph.html#PhilLib.MoralClaims.gap_strict) | Strict |
| [Historical continuation](GroupReview.md#group-phillibartleast_iff) | qualify | [`Art.preservation_iff`](Graph.html#PhilLib.Art.preservation_iff) | Equivalent |
| [Variation across judges](GroupReview.md#group-phillibtastedisagreement_independent) | qualify | [`Taste.qualified_strict`](Graph.html#PhilLib.Taste.qualified_strict) | Strict |
| [Two translations of violated duty](GroupReview.md#group-phillibdeonticno_ideal) | qualify | [`Deontic.reparation_conflict`](Graph.html#PhilLib.Deontic.reparation_conflict) | Conflict |
| [A common strict rule across profiles](GroupReview.md#group-phillibsocialchoicesenrightsscoperequired_iia) | qualify | [`SocialChoice.weak_iia`](Graph.html#PhilLib.SocialChoice.weak_iia) | Strict |
| [Condorcet witness](GroupReview.md#group-phillibsocialchoicecondorcetindividual_orders) | retain | [`SocialChoice.peaks_order`](Graph.html#PhilLib.SocialChoice.peaks_order) | Implies |

<a id="groups-action"></a>

## Action

<a id="group-phillibintentionleast"></a>

### Intention through means and ends

[PhilLib.Action.Intention](Audit.md#phillibintentionleast) · **correct** · **primary**

[What Is Intention?](https://courses.media.mit.edu/2004spring/mas966/Bratman%201990%20Intention.pdf) · Michael E. Bratman · Chapter 2, pp. 18–19, Monterey example and hierarchical planning, indexed text.

A future intention may leave the means unsettled. The original least closure describes a fixed set of adopted steps. The existence of an end there supplies an intended description but cannot by itself establish execution.

**Competing reading**  Quantify over plan completions that preserve prior choices. A step common to every completion may still be unadopted. A step available in one completion may be absent in another.

**Original evidence**  [sep-intention](Bibliography.md#sep-intention) · Sections 2 and 4 on intention in action and intentions as plans.

**Results checked**  [`Intention.least`](../PhilLib/Action/Intention.lean#L24) [Implies](Graph.html#PhilLib.Intention.least) · [`Intention.closure`](../PhilLib/Action/Intention.lean#L32) [Equivalent](Graph.html#PhilLib.Intention.closure) · [`Intention.action_iff`](../PhilLib/Action/Intention.lean#L40) [Equivalent](Graph.html#PhilLib.Intention.action_iff)

**Related comparison**  [`Intention.ticket_strict`](../PhilLib/Action/PartialPlans.lean#L93) [Strict](Graph.html#PhilLib.Intention.ticket_strict) · [Guide](PracticeDepth.md)

<a id="group-phillibintentionaim_strict"></a>

### Flipping the switch

[PhilLib.Action.Intention](Audit.md#phillibintentionaim_strict) · **qualify** · **primary**

[Essays on Actions and Events](https://math-wiki.com/images/f/f6/Donald_davidson.pdf) · Donald Davidson · Actions, Reasons, and Causes, section I, pp. 4–5.

In Davidson’s case the warning to the prowler escapes the agent’s notice. The proof of a strict surplus of anticipated effects holds for a changed story with advance awareness. The flip remains an adopted means in both cases.

**Competing reading**  Keeping exactly three descriptions and suppressing awareness of the warning makes foresight coextensive with intention. This agreement is vocabulary-dependent.

**Original evidence**  [sep-action](Bibliography.md#sep-action) · Section 2.2 on Davidson and descriptions of the light-switch episode.

**Results checked**  [`Intention.aim_strict`](../PhilLib/Action/Intention.lean#L58) [Strict](Graph.html#PhilLib.Intention.aim_strict) · [`Intention.foresight_strict`](../PhilLib/Action/Intention.lean#L63) [Strict](Graph.html#PhilLib.Intention.foresight_strict)

**Related comparison**  [`Intention.foresight_iff`](../PhilLib/Action/Descriptions.lean#L34) [Equivalent](Graph.html#PhilLib.Intention.foresight_iff) · [Guide](PracticeReview.md)

<a id="group-phillibreasonsnondeviance"></a>

### Factual motivation and causal deviance

[PhilLib.Action.Reasons](Audit.md#phillibreasonsnondeviance) · **qualify** · **primary**

[Essays on Actions and Events](https://math-wiki.com/images/f/f6/Donald_davidson.pdf) · Donald Davidson · Freedom to Act, climber and rope example, linked PDF p. 43.

The belief and desire can unnerve the climber into loosening his grip. Mere causal operation need not be guidance. The equivalence uses an explicit predicate for the missing route and tests factuality separately.

**Competing reading**  If only facts can be motivating reasons, a misguided agent acts in light of an apparent reason. This changes the subject of the factuality test without ruling out deviant causation.

**Original evidence**  [sep-reasons-just-vs-expl](Bibliography.md#sep-reasons-just-vs-expl) · Sections 2, 3.1 and 4.2 on objective reasons, error and acting for a normative reason.

**Results checked**  [`Reasons.nondeviance`](../PhilLib/Action/Reasons.lean#L35) [Equivalent](Graph.html#PhilLib.Reasons.nondeviance) · [`Reasons.factive_iff`](../PhilLib/Action/Reasons.lean#L42) [Equivalent](Graph.html#PhilLib.Reasons.factive_iff)

<a id="group-phillibreasonsplan_iff"></a>

### Rationalization under a description

[PhilLib.Action.Reasons](Audit.md#phillibreasonsplan_iff) · **qualify** · **primary**

[Essays on Actions and Events](https://math-wiki.com/images/f/f6/Donald_davidson.pdf) · Donald Davidson · Actions, Reasons, and Causes, section I on primary reasons, with Freedom to Act, PDF p. 43.

Davidson links a reason to the description under which the act is intentional. The matching theorem adds coverage of goals, closure under means and exclusion of off-plan explanations. The no-deviance premise does distinct work.

**Competing reading**  A causing attitude can prompt an unchosen movement. If that path counts as explanatory, an extra description may be explained without being in the plan.

**Original evidence**  [sep-action](Bibliography.md#sep-action) · Sections 2.2 and 2.4 on rationalizing descriptions and deviant causal chains.

**Results checked**  [`Reasons.plan_iff`](../PhilLib/Action/Reasons.lean#L89) [Equivalent](Graph.html#PhilLib.Reasons.plan_iff) · [`Reasons.no_deviance`](../PhilLib/Action/Reasons.lean#L98) [Equivalent](Graph.html#PhilLib.Reasons.no_deviance) · [`Reasons.explanation_strict`](../PhilLib/Action/Reasons.lean#L110) [Strict](Graph.html#PhilLib.Reasons.explanation_strict)

<a id="group-phillibinitiationindependent"></a>

### Exclusion of co-causes

[PhilLib.Action.Initiation](Audit.md#phillibinitiationindependent) · **qualify** · **primary**

[Human Freedom and the Self](https://iweb.langara.ca/rjohns/files/2016/10/chisholm_free_will.pdf) · Roderick M. Chisholm · Indexed reprint, distinction between immanent and transeunt causation.

Chisholm locates the agent as cause of some event involved in the act. Labeling the target’s immediate producers by sort permits all four patterns. The trilemma also demands uniqueness across the two sorts.

**Competing reading**  If only competing sufficient causes are barred, a contributing event may coexist with a direct agent contribution. The old uniqueness premise then lacks support.

**Original evidence**  [sep-incompatibilism-theories](Bibliography.md#sep-incompatibilism-theories) · Sections 2 and 3.1–3.3 on event causation, agent causation and substances.

**Results checked**  [`Initiation.independent`](../PhilLib/Action/Initiation.lean#L63) [Independent](Graph.html#PhilLib.Initiation.independent) · [`Initiation.exclusion`](../PhilLib/Action/Initiation.lean#L73) [Trilemma](Graph.html#PhilLib.Initiation.exclusion)

<a id="group-phillibhistoriessettled_iff"></a>

### Determinism and the resolution of actions

[PhilLib.Action.Histories](Audit.md#phillibhistoriessettled_iff) · **retain** · **primary**

[The Incompatibility of Free Will and Determinism](https://eclass.uoa.gr/modules/document/file.php/PHS688/Inwagen-IncompatibilityFreeDeterminism-1975.pdf) · Peter van Inwagen · Section I, definition by complete states and laws.

Fixing the past and laws constrains the continuation. The readout proof projects this condition onto actions and recovers it under the stated discrimination condition. A binary witness loses a future distinction.

**Competing reading**  If the histories differ in the post-action environment but always display one act, the coarser observation is settled even though the full future remains open.

**Original evidence**  [sep-determinism-causal](Bibliography.md#sep-determinism-causal) · Sections 2.2–2.5 on state, continuation, laws and fixity.

**Results checked**  [`Histories.settled_iff`](../PhilLib/Action/Histories.lean#L37) [Equivalent](Graph.html#PhilLib.Histories.settled_iff) · [`Histories.fixes`](../PhilLib/Action/Histories.lean#L44) [Implies](Graph.html#PhilLib.Histories.fixes) · [`Histories.fine_iff`](../PhilLib/Action/Histories.lean#L50) [Equivalent](Graph.html#PhilLib.Histories.fine_iff) · [`Histories.deterministic_strict`](../PhilLib/Action/Histories.lean#L65) [Strict](Graph.html#PhilLib.Histories.deterministic_strict)

<a id="group-phillibhistoriessource_strict"></a>

### Ownership and the standby controller

[PhilLib.Action.Histories](Audit.md#phillibhistoriessource_strict) · **qualify** · **primary**

[Alternate Possibilities and Moral Responsibility (abridged)](https://iweb.langara.ca/rjohns/files/2016/10/frankfurt_pap_edited.pdf) · Harry G. Frankfurt · Black’s contingency plan and the actual decision by Jones in the abridged text.

Nonintervention and an unavailable alternative are compatible. The strictness theorem needs ownership in both the standby and open scenarios. The story does not entail a general criterion of ownership.

**Competing reading**  Allow an earlier difference in the decision process to count as an alternative. An act-level output map may then conceal the very difference a defender of alternatives needs.

**Original evidence**  [sep-freewill](Bibliography.md#sep-freewill) · Sections 2.2–2.4 on alternative possibilities and sourcehood in Frankfurt-style cases.

**Results checked**  [`Histories.source_strict`](../PhilLib/Action/Histories.lean#L109) [Strict](Graph.html#PhilLib.Histories.source_strict)

<a id="groups-aesthetics"></a>

## Aesthetics

<a id="group-phillibartleast_iff"></a>

### Historical continuation

[PhilLib.Aesthetics.Art](Audit.md#phillibartleast_iff) · **qualify** · **primary**

[Defining Art Historically](https://is.muni.cz/el/phil/podzim2020/DU2345/um/week_1_introduction_what_is_art/Levinson_Defining_Art_Historically.pdf) · Jerrold Levinson · Historical formulation (R), indexed text on proprietary right and earlier modes of regard.

The inductive account fixes initial works, admissible modes and dates. These make leastness and chronological uniqueness available. An unqualified intention predicate can also register the plan of someone with no right to present the object.

**Competing reading**  Impose a standing requirement. The screened history agrees with the original precisely when it is already closed under the earlier continuation rule.

**Original evidence**  [sep-art-definition](Bibliography.md#sep-art-definition) · Sections 4.1–4.3, especially Levinson on prior modes of regard.

**Results checked**  [`Art.least_iff`](../PhilLib/Aesthetics/Art.lean#L45) [Equivalent](Graph.html#PhilLib.Art.least_iff) · [`Art.recursion_iff`](../PhilLib/Aesthetics/Art.lean#L57) [Equivalent](Graph.html#PhilLib.Art.recursion_iff) · [`Art.first_iff`](../PhilLib/Aesthetics/Art.lean#L88) [Equivalent](Graph.html#PhilLib.Art.first_iff)

**Related comparison**  [`Art.preservation_iff`](../PhilLib/Aesthetics/Standing.lean#L40) [Equivalent](Graph.html#PhilLib.Art.preservation_iff) · [Guide](PracticeReview.md)

<a id="group-phillibartagreement_iff"></a>

### Institution and tradition

[PhilLib.Aesthetics.Art](Audit.md#phillibartagreement_iff) · **qualify** · **primary**

[What Is Art? An Institutional Analysis](https://www.filosoficas.unam.mx/docs/556/files/Dickie-%20What%20is%20Art.pdf) · George Dickie · Reprint p. 433, candidacy for appreciation, indexed passage.

An artworld representative confers candidate status even if nobody actually appreciates the object. The archive separates conferral from historical continuity by varying both predicates on artifacts. The witnesses are constructed possibilities.

**Competing reading**  If authority to confer itself depends on historically established practices, some combinations may no longer be coherent. Actual appreciation would add a different condition.

**Original evidence**  [sep-art-definition](Bibliography.md#sep-art-definition) · Section 4.2, early Dickie, and section 4.3 on historical definitions.

**Results checked**  [`Art.agreement_iff`](../PhilLib/Aesthetics/Art.lean#L101) [Equivalent](Graph.html#PhilLib.Art.agreement_iff) · [`Art.conferred`](../PhilLib/Aesthetics/Art.lean#L119) · [`Art.precedent`](../PhilLib/Aesthetics/Art.lean#L123) · [`Art.independent`](../PhilLib/Aesthetics/Art.lean#L136) [Independent](Graph.html#PhilLib.Art.independent)

<a id="group-phillibtasteformal_context"></a>

### The base of aesthetic dependence

[PhilLib.Aesthetics.Judgment](Audit.md#phillibtasteformal_context) · **qualify** · **primary**

[Categories of Art](https://kevinjpatton.com/teaching/phil_3230/readings/Kendall%20Walton%20-%20Categories%20of%20art.pdf) · Kendall L. Walton · Sections II–III, standard features and the imagined guernicas.

Perceived features can count differently under different categories. The model tests dependence on the additional coordinate by letting a verdict report the category itself. This relies on the available output vocabulary.

**Competing reading**  A theory limiting aesthetic predicates to a fixed sparse set can fail to distinguish categories even when form leaves them open. The converse needs sufficiently discriminating tests.

**Original evidence**  [sep-aesthetic-concept](Bibliography.md#sep-aesthetic-concept) · Section 2.1, formalism and category-sensitive judgment.

**Results checked**  [`Taste.formal_context`](../PhilLib/Aesthetics/Judgment.lean#L24) [Implies](Graph.html#PhilLib.Taste.formal_context) · [`Taste.category_iff`](../PhilLib/Aesthetics/Judgment.lean#L30) [Equivalent](Graph.html#PhilLib.Taste.category_iff) · [`Taste.contextual_strict`](../PhilLib/Aesthetics/Judgment.lean#L42) [Strict](Graph.html#PhilLib.Taste.contextual_strict)

<a id="group-phillibtastedisagreement_independent"></a>

### Variation across judges

[PhilLib.Aesthetics.Judgment](Audit.md#phillibtastedisagreement_independent) · **qualify** · **primary**

[Of the Standard of Taste](https://davidhume.org/texts/empl1/st) · David Hume · Discussion of the joint verdict of true judges and the conditions on critics.

The response model allows accidental agreement or disagreement among arbitrary observers. A fixed correct verdict conflicts with reproducing each divergent response. The selection of true judges is an additional premise for applying this to Hume.

**Competing reading**  Outsider dissent can leave consensus among qualified judges intact. A nonempty qualification class is needed to extract a panel verdict.

**Original evidence**  [sep-aesthetic-judgment](Bibliography.md#sep-aesthetic-judgment) · Sections 1.1–1.2, subjectivity and normativity.

**Results checked**  [`Taste.disagreement_independent`](../PhilLib/Aesthetics/Judgment.lean#L75) [Independent](Graph.html#PhilLib.Taste.disagreement_independent) · [`Taste.correctness_conflict`](../PhilLib/Aesthetics/Judgment.lean#L87) [Conflict](Graph.html#PhilLib.Taste.correctness_conflict)

**Related comparison**  [`Taste.qualified_strict`](../PhilLib/Aesthetics/Standing.lean#L87) [Strict](Graph.html#PhilLib.Taste.qualified_strict) · [Guide](PracticeReview.md)

<a id="groups-decision"></a>

## Decision

<a id="group-phillibdecisioncertain_iff"></a>

### Common consequences under risk

[PhilLib.Decision.Lottery](Audit.md#phillibdecisioncertain_iff) · **retain** · **primary**

[A Definition of Subjective Probability](https://pages.stern.nyu.edu/~dbackus/Exotic/1Ambiguity/AnscombeAumann%20AMS%2063.pdf) · F. J. Anscombe and Robert J. Aumann · Section 3, p. 201, properties (i)–(iii) of the roulette utility scale.

[Consulted text](https://faculty.econ.ucsb.edu/~tedb/Courses/GraduateTheoryUCSB/anscombeaumann.pdf)

The additive representation ranks a simple roulette lottery by its weighted prizes. The Lean pooling proof fixes natural utilities and equal initial ticket counts so the two mixtures have the same weight.

**Competing reading**  With unequal initial counts, appending one common list dilutes one option more. A comparison of lotteries would need explicit common mixing probabilities.

**Original evidence**  [sep-rationality-normative-utility](Bibliography.md#sep-rationality-normative-utility) · Sections 1 and 2.2.2, probability-weighted utilities and objective lotteries.

**Results checked**  [`Decision.certain_iff`](../PhilLib/Decision/Lottery.lean#L39) [Equivalent](Graph.html#PhilLib.Decision.certain_iff) · [`Decision.equal_size`](../PhilLib/Decision/Lottery.lean#L46) · [`Decision.independence`](../PhilLib/Decision/Lottery.lean#L54) [Equivalent](Graph.html#PhilLib.Decision.independence)

<a id="group-phillibdecisioninduced_iff"></a>

### Induced lotteries

[PhilLib.Decision.Lottery](Audit.md#phillibdecisioninduced_iff) · **qualify** · **primary**

[A Definition of Subjective Probability](https://pages.stern.nyu.edu/~dbackus/Exotic/1Ambiguity/AnscombeAumann%20AMS%2063.pdf) · F. J. Anscombe and Robert J. Aumann · Sections 3–4, pp. 201–203, roulette utilities and horse lotteries.

[Consulted text](https://faculty.econ.ucsb.edu/~tedb/Courses/GraduateTheoryUCSB/anscombeaumann.pdf)

A prize can depend on the winning horse. Once probabilities are supplied, mapping a ticket list through an act yields the same mean utility. The source also derives subjective chances under preference axioms. Lean takes them as inputs.

**Competing reading**  If taking an act changes the distribution over states, a single state list no longer computes both act-conditional expectations.

**Original evidence**  [sep-rationality-normative-utility](Bibliography.md#sep-rationality-normative-utility) · Sections 1 and 1.1 on acts, states, outcomes and subjective versus objective probabilities.

**Results checked**  [`Decision.induced_iff`](../PhilLib/Decision/Lottery.lean#L63) [Equivalent](Graph.html#PhilLib.Decision.induced_iff)

<a id="group-phillibdecisionurnambiguity"></a>

### Two possible compositions of an urn

[PhilLib.Decision.Ambiguity](Audit.md#phillibdecisionurnambiguity) · **qualify** · **primary**

[Risk, Ambiguity, and the Savage Axioms](https://sites.socsci.uci.edu/~bskyrms/bio/readings/ellsberg.pdf) · Daniel Ellsberg · Pages 653–655, actions I–IV on red, black and yellow.

Ellsberg describes the two strict preferences and the sure-thing difficulty. The extremal compositions, maximin rule, lower-bound characterization and proof of asymmetry together supply one explanation of the choices.

**Competing reading**  Fix a single probabilistic composition throughout. The common yellow payoff cancels, so both strict preferences cannot hold.

**Original evidence**  [sep-rivals-utility](Bibliography.md#sep-rivals-utility) · Sections 4.1 and 4.3.1, Ellsberg bets and Γ-maximin.

**Results checked**  [`Decision.Urn.ambiguity`](../PhilLib/Decision/Ambiguity.lean#L121) · [`Decision.Urn.lower_iff`](../PhilLib/Decision/Ambiguity.lean#L110) [Equivalent](Graph.html#PhilLib.Decision.Urn.lower_iff) · [`Decision.Urn.lower_asymm`](../PhilLib/Decision/Ambiguity.lean#L134)

<a id="groups-epistemology"></a>

## Epistemology

<a id="group-phillibepistemologyrelevant_closed"></a>

### Closure of fixed analyses

[PhilLib.Epistemology.Closure](Audit.md#phillibepistemologyrelevant_closed) · **qualify** · **primary**

[The Relationship Between Knowledge, Belief, and Certainty](https://www.cs.cornell.edu/info/people/halpern/papers/knowledge_belief_certainty.pdf) · Joseph Y. Halpern · Section 3, axiom K and normal reasoning before Theorem 3.1.

Distribution supports detachment for each fixed accessibility relation. The library applies it to conjunctions of truth and box tests, including an extra normal-world test of justification. The text supplies the modal step alone.

**Competing reading**  A conclusion may introduce fresh relevant alternatives. Separate relations for the implication and conclusion would invalidate the shared-successor proof.

**Original evidence**  [sep-closure-epistemic](Bibliography.md#sep-closure-epistemic) · §1.1, formulations of closure.

**Results checked**  [`Epistemology.relevant_closed`](../PhilLib/Epistemology/Closure.lean#L32) · [`Epistemology.justified_closed`](../PhilLib/Epistemology/Closure.lean#L36) · [`Epistemology.closed_congr`](../PhilLib/Epistemology/Closure.lean#L40)

<a id="group-phillibepistemologyof_reflexive"></a>

### Frame conditions for knowledge

[PhilLib.Epistemology.Knowledge](Audit.md#phillibepistemologyof_reflexive) · **retain** · **primary**

[The Relationship Between Knowledge, Belief, and Certainty](https://www.cs.cornell.edu/info/people/halpern/papers/knowledge_belief_certainty.pdf) · Joseph Y. Halpern · Section 3, frame conditions immediately before Theorem 3.1.

The text explicitly connects T, 4 and 5 to reflexivity, transitivity and Euclideanness. Each Lean direction uses its own condition. The conjunction projection also follows on arbitrary relational frames.

**Competing reading**  A reflexive relation need not be transitive. A two-step path reaching a counterexample unseen from its start can defeat positive introspection.

**Original evidence**  [sep-logic-epistemic](Bibliography.md#sep-logic-epistemic) · §2.5, principles T, 4 and 5 and their frame correspondences.

**Results checked**  [`Epistemology.of_reflexive`](../PhilLib/Epistemology/Knowledge.lean#L40) · [`Epistemology.positive_introspection`](../PhilLib/Epistemology/Knowledge.lean#L45) · [`Epistemology.negative_introspection`](../PhilLib/Epistemology/Knowledge.lean#L50)

<a id="group-phillibepistemologymoore_unknowable"></a>

### The Moore conjunction

[PhilLib.Epistemology.Knowledge](Audit.md#phillibepistemologymoore_unknowable) · **qualify** · **primary**

[A Logical Analysis of Some Value Concepts](https://doi.org/10.2307/2271594) · Frederic B. Fitch · Pp. 137–138, conjunction elimination, truth classes and Theorems 1–2. Linked scan transcription, checked against the numbered prose.

[Consulted text](https://www.scribd.com/document/391698279/Fitch-1963)

Additional text · [Intuitionistic Epistemic Logic](Bibliography.md#artemov-protopopescu-2016)

Fitch applies conjunction elimination to membership in a truth class and uses truth of the negative conjunct. His construction does not require conjunction introduction. Lean specializes it to knowledge. The double negation conclusion and the classical step are distinguished here as in Artemov and Protopopescu (§5.2, p. 25).

**Competing reading**  Restrict the domain of knowability to a class excluding the ignorance conjunction. Knowing each permitted truth somewhere need no longer rule out ignorance.

**Original evidence**  [sep-fitch-paradox](Bibliography.md#sep-fitch-paradox) · §§1–2 on Fitch's Theorem 5 and the usual contrapositive, §3.2 on intuitionistic revision.

**Results checked**  [`Epistemology.moore_unknowable`](../PhilLib/Epistemology/Knowledge.lean#L63) · [`Epistemology.fitch_constructive`](../PhilLib/Epistemology/Knowledge.lean#L70) · [`Epistemology.fitch`](../PhilLib/Epistemology/Knowledge.lean#L78)

**Related comparison**  [`RestrictedFitch.restricted_strict`](../PhilLib/Logic/RestrictedFitch.lean#L99) [Strict](Graph.html#PhilLib.RestrictedFitch.restricted_strict) · [Guide](MeaningDepth.md)

<a id="group-phillibpublicannouncementseriality_iff_reflexive"></a>

### Consistency under disclosure

[PhilLib.Epistemology.PublicAnnouncement](Audit.md#phillibpublicannouncementseriality_iff_reflexive) · **qualify** · **primary**

[Playing Cards with Hintikka](https://staff.fnwi.uva.nl/d.j.n.vaneijck2/courses/esslli08/playingCards2005_8.pdf) · Hans P. van Ditmarsch, Wiebe van der Hoek and Barteld P. Kooi · Pages 119–120, public announcement semantics via model restriction.

Truthful announcement restricts the model to the truth set. Here the old carrier remains and only surviving worlds must keep a successor. The KD45 characterization extends the update beyond the epistemic setting of the text.

**Competing reading**  If admissible announcements cannot isolate a world, a serial nonreflexive relation can survive every permitted test.

**Original evidence**  [sep-dynamic-epistemic](Bibliography.md#sep-dynamic-epistemic) · §2.1, restriction of a model by a public announcement.

**Results checked**  [`PublicAnnouncement.seriality_iff_reflexive`](../PhilLib/Epistemology/PublicAnnouncement.lean#L47) [Equivalent](Graph.html#PhilLib.PublicAnnouncement.seriality_iff_reflexive) · [`PublicAnnouncement.stable_kd45_iff_s5`](../PhilLib/Epistemology/PublicAnnouncement.lean#L58) [Equivalent](Graph.html#PhilLib.PublicAnnouncement.stable_kd45_iff_s5) · [`PublicAnnouncement.kd45_unstable`](../PhilLib/Epistemology/PublicAnnouncement.lean#L67) [Separates](Graph.html#PhilLib.PublicAnnouncement.kd45_unstable)

<a id="group-phillibpublicannouncementreduction"></a>

### Truthful restriction and revision

[PhilLib.Epistemology.PublicAnnouncement](Audit.md#phillibpublicannouncementreduction) · **retain** · **primary**

[Playing Cards with Hintikka](https://staff.fnwi.uva.nl/d.j.n.vaneijck2/courses/esslli08/playingCards2005_8.pdf) · Hans P. van Ditmarsch, Wiebe van der Hoek and Barteld P. Kooi · Pages 119–122, restriction semantics and the displayed reduction for knowledge.

The reduction for knowledge matches the source. Lean rechecks the second precondition after the first restriction. Agreement with ranked revision additionally assumes reflexivity, true input and exact agreement of successors with prior minima.

**Competing reading**  An input inconsistent with the prior minima can select previously disfavored states under ranked revision. Mere deletion introduces no new successors.

**Original evidence**  [sep-dynamic-epistemic](Bibliography.md#sep-dynamic-epistemic) · §2.1, public announcement semantics and reduction axiom 4 for knowledge.

**Results checked**  [`PublicAnnouncement.reduction`](../PhilLib/Epistemology/PublicAnnouncement.lean#L76) [Equivalent](Graph.html#PhilLib.PublicAnnouncement.reduction) · [`PublicAnnouncement.composition`](../PhilLib/Epistemology/PublicAnnouncement.lean#L85) [Equivalent](Graph.html#PhilLib.PublicAnnouncement.composition) · [`PublicAnnouncement.learn_fact`](../PhilLib/Epistemology/PublicAnnouncement.lean#L101) · [`PublicAnnouncement.announcement_revision`](../PhilLib/Epistemology/PublicAnnouncement.lean#L107) [Equivalent](Graph.html#PhilLib.PublicAnnouncement.announcement_revision)

<a id="group-phillibpublicannouncementmoore_self_refuting"></a>

### Self-defeat of Moore announcements

[PhilLib.Epistemology.PublicAnnouncement](Audit.md#phillibpublicannouncementmoore_self_refuting) · **qualify** · **primary**

[Playing Cards with Hintikka](https://staff.fnwi.uva.nl/d.j.n.vaneijck2/courses/esslli08/playingCards2005_8.pdf) · Hans P. van Ditmarsch, Wiebe van der Hoek and Barteld P. Kooi · Pages 124–125, unsuccessful updates and Definition 4 on success.

The text tests whether announcing a formula preserves it. Lean specializes to single-agent Moore content and derives a frame property by quantifying over every factual predicate. Its link to static knowability assumes two reflexivities.

**Competing reading**  Read success as learning whether the earlier claim held. Learning the underlying fact can settle the question even while falsifying the announced ignorance.

**Original evidence**  [sep-dynamic-epistemic](Bibliography.md#sep-dynamic-epistemic) · §2.3, Moore sentences.

**Results checked**  [`PublicAnnouncement.moore_self_refuting`](../PhilLib/Epistemology/PublicAnnouncement.lean#L135) · [`PublicAnnouncement.moore_success_iff`](../PhilLib/Epistemology/PublicAnnouncement.lean#L140) [Equivalent](Graph.html#PhilLib.PublicAnnouncement.moore_success_iff) · [`PublicAnnouncement.universal_moore_iff_collapse`](../PhilLib/Epistemology/PublicAnnouncement.lean#L152) [Equivalent](Graph.html#PhilLib.PublicAnnouncement.universal_moore_iff_collapse) · [`PublicAnnouncement.knowability_iff_moore_success`](../PhilLib/Epistemology/PublicAnnouncement.lean#L162) [Equivalent](Graph.html#PhilLib.PublicAnnouncement.knowability_iff_moore_success)

<a id="group-phillibtrackingzoozebra_not_safe_two"></a>

### Safety and sensitivity diverge

[PhilLib.Epistemology.Tracking](Audit.md#phillibtrackingzoozebra_not_safe_two) · **qualify** · **primary**

[A Virtue Epistemology](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf) · Ernest Sosa · Oxford handout, PDF p. 1, point 6(a)–(d), sensitivity and basis-relative safety.

Sosa contrasts the direction of sensitivity and safety and attends to the belief basis. A single observation map stands in for this basis. The striped horse, ranks and radius two are chosen to separate the tests.

**Competing reading**  Use a smaller neighborhood or exclude a changed method from the safety test. The horse can then cease to threaten the zebra belief.

**Original evidence**  [sep-closure-epistemic](Bibliography.md#sep-closure-epistemic) · §§2.1 and 2.6, sensitivity and safety.

**Results checked**  [`Tracking.Zoo.zebra_not_safe_two`](../PhilLib/Epistemology/Tracking.lean#L141) · [`Tracking.Zoo.conclusion_safe_two`](../PhilLib/Epistemology/Tracking.lean#L147) · [`Tracking.Zoo.sensitivity_safety_separation`](../PhilLib/Epistemology/Tracking.lean#L152)

<a id="group-phillibcredencedecomposition"></a>

### Atomic representation of probabilism

[PhilLib.Epistemology.Credence](Audit.md#phillibcredencedecomposition) · **retain** · **primary**

[Fair Bets and Inductive Probabilities](https://fitelson.org/probability/kemeny.pdf) · John G. Kemeny · Page 270, discussion of weights of state descriptions and prior probabilities.

Kemeny sums weights of satisfying worlds and distinguishes ordinary from strict fairness. Lean proves a finite converse using a complete duplicate-free list, a common positive unit and nonnegative integral prices. Zero weights are allowed.

**Competing reading**  Make strict fairness part of the representation. A named possible world with zero price then violates regularity despite additive prices.

**Original evidence**  [sep-epistemology-bayesian](Bibliography.md#sep-epistemology-bayesian) · Section 1.2 on finite probabilism.

**Results checked**  [`Credence.decomposition`](../PhilLib/Epistemology/Credence.lean#L136) · [`Credence.atomic_iff`](../PhilLib/Epistemology/Credence.lean#L193) [Equivalent](Graph.html#PhilLib.Credence.atomic_iff)

<a id="group-phillibcredenceupdate_iff"></a>

### Updating a book

[PhilLib.Epistemology.Conditionalization](Audit.md#phillibcredenceupdate_iff) · **correct** · **primary**

[Subjective Probability: The Real Thing](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf) · Richard Jeffrey · Chapter 3, §§3.1–3.2, pp. 51–54, conditioning and uncertain data.

The old conditional becomes the new unconditional probability for a certain datum under the specified rigidity assumption. Scale uniqueness, preservation of coherence and persistent zeros are consequences. This model cannot express a change leaving both answers live.

**Competing reading**  Permit uncertain evidence with stable within-answer distributions. A posterior of four fifths instead of certainty can respect both distributions while violating ordinary conditioning.

**Original evidence**  [sep-epistemology-bayesian](Bibliography.md#sep-epistemology-bayesian) · Section 1.2 on zeroing, rescaling and resetting.

**Results checked**  [`Credence.update_iff`](../PhilLib/Epistemology/Conditionalization.lean#L40) [Equivalent](Graph.html#PhilLib.Credence.update_iff) · [`Credence.condition_update`](../PhilLib/Epistemology/Conditionalization.lean#L45) · [`Credence.unique`](../PhilLib/Epistemology/Conditionalization.lean#L49) · [`Credence.coherent_update`](../PhilLib/Epistemology/Conditionalization.lean#L58) · [`Credence.update_certain`](../PhilLib/Epistemology/Conditionalization.lean#L74) · [`Credence.preserve_zero`](../PhilLib/Epistemology/Conditionalization.lean#L80)

**Related comparison**  [`Credence.sharp_strict`](../PhilLib/Epistemology/Jeffrey.lean#L102) [Strict](Graph.html#PhilLib.Credence.sharp_strict) · [Guide](KnowledgeDepth.md)

<a id="group-phillibcredencecertain_meet"></a>

### Ratio characterization

[PhilLib.Epistemology.Conditionalization](Audit.md#phillibcredencecertain_meet) · **correct** · **primary**

[Subjective Probability: The Real Thing](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf) · Richard Jeffrey · Chapter 3, pp. 52–54, the invariance condition and the two-answer updating scheme.

Jeffrey requires preservation of conditional probabilities for the contemplated answer. The earlier result expresses it with cross products for all subevents. Certainty matters independently. A binary partition requires a separate constraint for each surviving cell.

**Competing reading**  Impose within-cell invariance on both cells while eliciting their new weights. The resulting mixture is equivalent to the two constraints for coherent posteriors and positive prior cell prices.

**Original evidence**  [sep-epistemology-bayesian](Bibliography.md#sep-epistemology-bayesian) · Section 1.2 on rescaling surviving possibilities.

**Results checked**  [`Credence.certain_meet`](../PhilLib/Epistemology/Conditionalization.lean#L88) · [`Credence.update_ratios`](../PhilLib/Epistemology/Conditionalization.lean#L106) · [`Credence.ratios_iff`](../PhilLib/Epistemology/Conditionalization.lean#L117) [Equivalent](Graph.html#PhilLib.Credence.ratios_iff)

**Related comparison**  [`Credence.mixture_iff`](../PhilLib/Epistemology/Jeffrey.lean#L45) [Equivalent](Graph.html#PhilLib.Credence.mixture_iff) · [Guide](KnowledgeDepth.md)

<a id="group-phillibcredencesame_price"></a>

### Portfolios and probability laws

[PhilLib.Epistemology.DutchBook](Audit.md#phillibcredencesame_price) · **retain** · **primary**

[Subjective Probability: The Real Thing](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf) · Richard Jeffrey · Pages 8–9, prices of an event ticket and of disjoint component tickets.

Equal payouts command the same price if both sides of each trade can be combined. Lean uses finite buy and sell lists, then derives normalization and finite additivity. This checks only the finite part of Jeffrey’s argument.

**Competing reading**  Separate bid and ask prices can block either direction of the arbitrage. The proof of a single price then lacks a guaranteed trade.

**Original evidence**  [sep-dutch-book](Bibliography.md#sep-dutch-book) · Sections 1.1–1.2 on the Dutch book theorem.

**Results checked**  [`Credence.same_price`](../PhilLib/Epistemology/DutchBook.lean#L43) · [`Credence.noBook_coherent`](../PhilLib/Epistemology/DutchBook.lean#L56) [Implies](Graph.html#PhilLib.Credence.noBook_coherent)

<a id="group-phillibcredencedutch_iff"></a>

### Finite Dutch book equivalence

[PhilLib.Epistemology.DutchBook](Audit.md#phillibcredencedutch_iff) · **retain** · **primary**

[Fair Bets and Inductive Probabilities](https://fitelson.org/probability/kemeny.pdf) · John G. Kemeny · Pages 264–269, fairness, necessity of the probability laws and Theorems 1–2.

Theorem 1 gives fairness from the probability conditions. Lean pairs necessity with sufficiency for unconditional tickets on a finite space. Strict loss everywhere is the prohibited outcome, distinct from Kemeny’s stronger fairness test.

**Competing reading**  A package losing in just one null state and breaking even elsewhere defeats strict fairness without contradicting coherent pricing.

**Original evidence**  [sep-dutch-book](Bibliography.md#sep-dutch-book) · Section 1.3 on the converse Dutch book theorem.

**Results checked**  [`Credence.dutch_iff`](../PhilLib/Epistemology/DutchBook.lean#L159) [Equivalent](Graph.html#PhilLib.Credence.dutch_iff)

<a id="group-phillibtestimonynecessity_iff"></a>

### Knowledge and justification across a report

[PhilLib.Epistemology.Testimony](Audit.md#phillibtestimonynecessity_iff) · **correct** · **primary**

[The Epistemology of Testimony and Religious Belief](https://philor.org/wp-content/uploads/2022/08/Lackey-Jennifer.-The-Epistemology-of-Testimony-and-Religious-Belief.pdf) · Jennifer Lackey · Chapter 13, pp. 205–206, TV-N and TV-S.

Lackey presents two theses about an immediate speaker and criticizes their generality. The edge equivalence assumes that knowledge already entails no undefeated defeater. It does not guarantee that every earlier speaker is indispensable.

**Competing reading**  Let some earlier knower on the same chain supply the required knowledge. The interrupted relay then satisfies the weaker source condition even though the last speaker does not know.

**Original evidence**  [sep-testimony-episprob](Bibliography.md#sep-testimony-episprob) · Sections 2 and 2.1, TV-N and TV-S.

**Results checked**  [`Testimony.necessity_iff`](../PhilLib/Epistemology/Testimony.lean#L55) [Equivalent](Graph.html#PhilLib.Testimony.necessity_iff) · [`Testimony.reasons_iff`](../PhilLib/Epistemology/Testimony.lean#L62) [Equivalent](Graph.html#PhilLib.Testimony.reasons_iff) · [`Testimony.transmission_iff`](../PhilLib/Epistemology/Testimony.lean#L69) [Equivalent](Graph.html#PhilLib.Testimony.transmission_iff)

**Related comparison**  [`Testimony.upstream_strict`](../PhilLib/Epistemology/Transmission.lean#L92) [Strict](Graph.html#PhilLib.Testimony.upstream_strict) · [Guide](KnowledgeDepth.md)

<a id="group-phillibtestimonyexchange_iff"></a>

### The teacher and the trusting listener

[PhilLib.Epistemology.Testimony](Audit.md#phillibtestimonyexchange_iff) · **qualify** · **primary**

[The Epistemology of Testimony and Religious Belief](https://philor.org/wp-content/uploads/2022/08/Lackey-Jennifer.-The-Epistemology-of-Testimony-and-Religious-Belief.pdf) · Jennifer Lackey · Chapter 13, pp. 206–207, the creationist teacher and the unreliable eagle report.

The teacher example permits a speaker lacking belief to convey knowledge. The chapter also questions sufficiency through an unreliable statement. Lean’s compulsively trusting listener is a separate stipulated verdict, and propositional grounds can be present without belief.

**Competing reading**  Require the report to be reliable independently of the speaker’s knowledge. This screens out the eagle report but does not yet settle a listener’s indiscriminate trust.

**Original evidence**  [sep-testimony-episprob](Bibliography.md#sep-testimony-episprob) · Section 2.2 on the creationist teacher, persistent believer and compulsive trust.

**Results checked**  [`Testimony.exchange_iff`](../PhilLib/Epistemology/Testimony.lean#L108) · [`Testimony.teacher`](../PhilLib/Epistemology/Testimony.lean#L124) [Separates](Graph.html#PhilLib.Testimony.teacher) · [`Testimony.reasons_without_knowledge`](../PhilLib/Epistemology/Testimony.lean#L131) [Compatible](Graph.html#PhilLib.Testimony.reasons_without_knowledge) · [`Testimony.trusting`](../PhilLib/Epistemology/Testimony.lean#L138) [Separates](Graph.html#PhilLib.Testimony.trusting)

<a id="group-phillibtestimonygenerated_iff"></a>

### Inheritance and generation of justification

[PhilLib.Epistemology.Testimony](Audit.md#phillibtestimonygenerated_iff) · **correct** · **primary**

[Human Testimony](https://davidowensphilosophy.com/wp-content/uploads/2017/04/12-david-owens-chap10-v1.pdf) · David Owens · Normativity and Control, chapter 10, author’s uncorrected proof p. 228, theorem T and note 20.

Owens distinguishes the proof grounding the transmitted belief from the experience through which the hearer acquires it. He preserves justificatory force. Lean strengthens this to inclusion of every identified speaker ground. Equating a static gap with new acquisition also requires an initially unjustified hearer.

**Competing reading**  Track one shared proof while allowing other grounds to remain with the speaker. This permits sharing without total retention in the two-ground example. The tests agree for a sole speaker ground.

**Original evidence**  [sep-testimony-episprob](Bibliography.md#sep-testimony-episprob) · Sections 2 and 3.1.2 on generation and the inheritance view.

**Results checked**  [`Testimony.generated_iff`](../PhilLib/Epistemology/Testimony.lean#L227) [Equivalent](Graph.html#PhilLib.Testimony.generated_iff) · [`Testimony.inherits_prior`](../PhilLib/Epistemology/Testimony.lean#L235) [Implies](Graph.html#PhilLib.Testimony.inherits_prior) · [`Testimony.bases_iff`](../PhilLib/Epistemology/Testimony.lean#L252) · [`Testimony.inheritance_strict`](../PhilLib/Epistemology/Testimony.lean#L262) [Strict](Graph.html#PhilLib.Testimony.inheritance_strict) · [`Testimony.inheritance_conflict`](../PhilLib/Epistemology/Testimony.lean#L272) [Conflict](Graph.html#PhilLib.Testimony.inheritance_conflict)

**Related comparison**  [`Testimony.sharing_strict`](../PhilLib/Epistemology/Transmission.lean#L126) [Strict](Graph.html#PhilLib.Testimony.sharing_strict) · [Guide](KnowledgeDepth.md)

<a id="group-phillibtestimonyhybrid_independent"></a>

### Three tests for acceptance

[PhilLib.Epistemology.Testimony](Audit.md#phillibtestimonyhybrid_independent) · **qualify** · **primary**

[The Epistemology of Testimony and Religious Belief](https://philor.org/wp-content/uploads/2022/08/Lackey-Jennifer.-The-Epistemology-of-Testimony-and-Religious-Belief.pdf) · Jennifer Lackey · Chapter 13, pp. 208–210, local reduction and the proposal for weakened reasons plus reliable statements.

Lackey allows modest independent reasons and a further reliability condition. Lean’s two-thirds cutoff, miniature samples and implication from strong to modest reasons implement a particular permission test. The independence witnesses concern this test alone.

**Competing reading**  Treat positive reasons as grounds for believing this very statement reliable and assume those grounds guarantee reliability. The strong-reasons but unreliable witness is then excluded.

**Original evidence**  [sep-testimony-episprob](Bibliography.md#sep-testimony-episprob) · Sections 1.1.2, 1.2 and 1.3 on local reduction, presumptive entitlement and hybrid views.

**Results checked**  [`Testimony.hybrid_independent`](../PhilLib/Epistemology/Testimony.lean#L305) [Independent](Graph.html#PhilLib.Testimony.hybrid_independent) · [`Testimony.reduction_strict`](../PhilLib/Epistemology/Testimony.lean#L318) [Strict](Graph.html#PhilLib.Testimony.reduction_strict) · [`Testimony.hybrid_strict`](../PhilLib/Epistemology/Testimony.lean#L323) [Strict](Graph.html#PhilLib.Testimony.hybrid_strict)

<a id="group-phillibfalselemmasbarndirect"></a>

### Direct observation in Barn County

[PhilLib.Epistemology.FalseLemmas](Audit.md#phillibfalselemmasbarndirect) · **qualify** · **primary**

[Discrimination and Perceptual Knowledge](https://joelvelasco.net/teaching/4330/goldman76-discrimination.pdf) · Alvin I. Goldman · Page 773, Henry’s actual barn and the surrounding façades.

Goldman keeps ordinary justification fixed while withdrawing knowledge when indistinguishable façades abound. Lean adds an empty list of used premises, making the no-false-lemma test vacuous. Relevance is a binary model parameter.

**Competing reading**  Take the belief to rest on the false assumption that all nearby barn appearances are genuine. The augmented test now rejects it before the relevance question arises.

**Original evidence**  [sep-knowledge-analysis](Bibliography.md#sep-knowledge-analysis) · §4, No False Lemmas, Barn County example.

**Results checked**  [`FalseLemmas.Barn.direct`](../PhilLib/Epistemology/FalseLemmas.lean#L143) · [`FalseLemmas.Barn.relevant_iff`](../PhilLib/Epistemology/FalseLemmas.lean#L147)

<a id="group-phillibreliabilitylower_cutoff"></a>

### Frequency thresholds

[PhilLib.Epistemology.Reliability](Audit.md#phillibreliabilitylower_cutoff) · **qualify** · **primary**

[What Is Justified Belief?](https://www.andrew.cmu.edu/user/kk3n/epistclass/goldmanjust.pdf) · Alvin Goldman · Reprint PDF p. 7, reliability and the discussion of observed frequency versus tendency.

[Consulted text](https://home.csulb.edu/~cwallis/382/readings/382/what_is_justified_belief.pdf)

Goldman describes a tendency to truth and raises the degree question. Lean counts correct outputs of the current process type, includes the current token, and proves cutoff monotonicity and a perfect-score endpoint for that sample.

**Competing reading**  A propensity measured across realistic counterfactual trials can fall below one even if every observed output was correct.

**Original evidence**  [sep-reliabilism](Bibliography.md#sep-reliabilism) · §1.1, frequency and propensity readings of the truth ratio.

**Results checked**  [`Reliability.lower_cutoff`](../PhilLib/Epistemology/Reliability.lean#L59) [Implies](Graph.html#PhilLib.Reliability.lower_cutoff) · [`Reliability.perfect_iff`](../PhilLib/Epistemology/Reliability.lean#L71)

<a id="group-phillibreliabilitydivergence_iff"></a>

### Two internal bases

[PhilLib.Epistemology.Reliability](Audit.md#phillibreliabilitydivergence_iff) · **qualify** · **primary**

[Internalism Defended](https://joelvelasco.net/teaching/4330/FeldmanConee_InternalismDefended.pdf) · Earl Conee and Richard Feldman · Opening distinction between accessibilism and mentalism and the supervenience thesis M.

The authors distinguish an access requirement from determination by mental life. Lean models both as invariance of verdict under an observation map. Strictness needs mental states to determine access with some difference hidden from access.

**Competing reading**  If every mental difference is accessible, the induced partitions agree. If reflective availability itself is required, map invariance need not supply it.

**Original evidence**  [sep-justep-intext](Bibliography.md#sep-justep-intext) · §1, Terms of the Debates, mentalist and accessibilist interpretations.

**Results checked**  [`Reliability.divergence_iff`](../PhilLib/Epistemology/Reliability.lean#L87) [Equivalent](Graph.html#PhilLib.Reliability.divergence_iff) · [`Reliability.access_strict`](../PhilLib/Epistemology/Reliability.lean#L103) [Strict](Graph.html#PhilLib.Reliability.access_strict)

<a id="group-phillibreliabilitydemon_conflict"></a>

### Demon and reference class

[PhilLib.Epistemology.Reliability](Audit.md#phillibreliabilitydemon_conflict) · **qualify** · **primary**

[Reliabilists Should Still Fear the Demon](https://logos-and-episteme.acadiasi.ro/wp-content/uploads/2021/06/madison.XII_.2.2021.pdf) · B. J. C. Madison · Pp. 193–194 on process individuation and same-world reliability, pp. 200–201 on intrinsic duplicates and environments.

Madison argues that the same process in intrinsic duplicates can differ in reliability across environments. Lean makes their observed internal profiles equal and assesses each sample locally. The three-quarter cutoff and the reversals from pooling two process types are modeling choices.

**Competing reading**  Score both counterparts in one privileged class of ordinary worlds. Their equal process types can receive the same verdict, dissolving the specific conflict with internal determination.

**Original evidence**  [sep-reliabilism](Bibliography.md#sep-reliabilism) · §§2.2–2.3, the new evil demon and generality problems.

**Results checked**  [`Reliability.demon_conflict`](../PhilLib/Epistemology/Reliability.lean#L142) [Conflict](Graph.html#PhilLib.Reliability.demon_conflict) · [`Reliability.generality`](../PhilLib/Epistemology/Reliability.lean#L149) [Incomparable](Graph.html#PhilLib.Reliability.generality)

<a id="group-phillibregresstermination_iff"></a>

### Routes to a foundation

[PhilLib.Epistemology.Regress](Audit.md#phillibregresstermination_iff) · **qualify** · **primary**

[Can Empirical Knowledge Have a Foundation?](https://joelvelasco.net/teaching/4330/bonjour78-canempiricalknowledge.pdf) · Laurence BonJour · Pages 3–5, the regress problem and basic empirical beliefs.

BonJour discusses ending inferential dependence in independently justified beliefs. Lean assumes basic nodes have no outgoing reasons and every other node has a continuation. Termination yields finite access, whereas one good route per node can coexist with an endless branch.

**Competing reading**  Allow a basic belief to receive further optional corroboration. An infinite corroboration route may then coexist with a genuinely foundational ground.

**Original evidence**  [sep-justep-foundational](Bibliography.md#sep-justep-foundational) · Introduction and §1, Regress Arguments for Foundationalism, first clause of PIJ.

**Results checked**  [`Regress.termination_iff`](../PhilLib/Epistemology/Regress.lean#L76) [Equivalent](Graph.html#PhilLib.Regress.termination_iff) · [`Regress.foundations_of_termination`](../PhilLib/Epistemology/Regress.lean#L82) [Implies](Graph.html#PhilLib.Regress.foundations_of_termination) · [`Regress.base_terminates`](../PhilLib/Epistemology/Regress.lean#L102) · [`Regress.termination_strict`](../PhilLib/Epistemology/Regress.lean#L114) [Strict](Graph.html#PhilLib.Regress.termination_strict)

<a id="group-phillibregresscircle_repeats"></a>

### A structural Agrippan trilemma

[PhilLib.Epistemology.Regress](Audit.md#phillibregresscircle_repeats) · **qualify** · **primary**

[Human Knowledge and the Infinite Regress of Reasons](https://bigfatgenius.com/4340/Klein-Human_Knowledge_and_the_Infinite_Regress_of_Reasons.pdf) · Peter D. Klein · Pages 298–299, PAC, PAA and the conclusion about nonrepeating ancestry.

Klein combines the rejection of arbitrary stopping with a ban on circular reasoning for justified claims. Lean quantifies over all offered chains in a nonempty network and adds the denial of a fresh infinite sequence to form its trilemma.

**Competing reading**  An infinitist can allow a fresh infinite sequence of available reasons without demanding that anyone completes an infinite performance. The numerical successor model realizes this option.

**Original evidence**  [sep-skepticism](Bibliography.md#sep-skepticism) · §6, Pyrrhonian Skepticism, three modes of Agrippa and premises 2, 4–6.

**Results checked**  [`Regress.circle_repeats`](../PhilLib/Epistemology/Regress.lean#L134) · [`Regress.ascending_fresh`](../PhilLib/Epistemology/Regress.lean#L152) · [`Regress.agrippa`](../PhilLib/Epistemology/Regress.lean#L166) [Trilemma](Graph.html#PhilLib.Regress.agrippa)

<a id="group-phillibcoherencetriple_coherent"></a>

### Collective deductive support

[PhilLib.Epistemology.Coherence](Audit.md#phillibcoherencetriple_coherent) · **qualify** · **primary**

[Fundamental Aspects of the Coherence Theory of Truth](https://www.contrib.andrew.cmu.edu/~kk3n/epistclass/russell-rescher.pdf) · Nicholas Rescher · Linked reprint pp. 181–182, conditions (i)–(iii), redundancy and deductive interlinkage.

Rescher formalizes derivability from the remaining propositions and independently adds consistency. Lean tests those two conditions semantically, omitting interlinkage from his reconstruction of Ewing. The two conjuncts and their conjunction separate collective support from support by a single premise. Replacing the conjunction by a tautology separates mere consistency.

**Competing reading**  Require that no nonempty proper subfamily already have the redundancy property. Two disjoint internally redundant triples can pass the Lean test while failing this additional condition.

**Original evidence**  [sep-justep-coherence](Bibliography.md#sep-justep-coherence) · §3, Traditional Accounts of Coherence, Ewing and the conjunction example.

**Results checked**  [`Coherence.triple_coherent`](../PhilLib/Epistemology/Coherence.lean#L75) · [`Coherence.collective_only`](../PhilLib/Epistemology/Coherence.lean#L86) · [`Coherence.single_strict`](../PhilLib/Epistemology/Coherence.lean#L95) [Strict](Graph.html#PhilLib.Coherence.single_strict) · [`Coherence.coherence_strict`](../PhilLib/Epistemology/Coherence.lean#L110) [Strict](Graph.html#PhilLib.Coherence.coherence_strict)

<a id="group-phillibcoherencerival_systems"></a>

### Incompatible coherent systems

[PhilLib.Epistemology.Coherence](Audit.md#phillibcoherencerival_systems) · **qualify** · **primary**

[The Coherence Theory of Empirical Knowledge](https://bigfatgenius.com/3340/Bonjour%20-%20Coherence%20Theory%20of%20Empirical%20Knowledge.pdf) · Laurence BonJour · Pages 288–289, explanatory connections and objection (I) about equally coherent alternatives.

BonJour presents incompatible coherent alternatives as an objection to address. Lean gives two satisfiable but mutually incompatible triples under a deductive test. Their equality under that test leaves explanatory merit and comparative justification unsettled.

**Competing reading**  Rank systems by explanatory relationships or empirical input. Two deductively coherent systems need not then be tied.

**Original evidence**  [sep-justep-coherence](Bibliography.md#sep-justep-coherence) · §1, Coherentism Versus Foundationalism, alternative systems objection.

**Results checked**  [`Coherence.rival_systems`](../PhilLib/Epistemology/Coherence.lean#L121) [Conflict](Graph.html#PhilLib.Coherence.rival_systems)

<a id="group-phillibskepticismpaddockadmissible"></a>

### Shifting the painted-mule standard

[PhilLib.Epistemology.Skepticism](Audit.md#phillibskepticismpaddockadmissible) · **qualify** · **primary**

[Contextualism Defended](https://fitelson.org/epistemology/text_ch3.pdf) · Stewart Cohen · Contextualism Defended, §1, second edition (2014), printed pp. 69–71.

Cohen allows standards for knowledge attributions to vary with context. Lean holds belief fixed and raises the standard by adding exactly one relevant mule alternative. Strict inclusion concerns the resulting predicates at one actual state.

**Competing reading**  An invariantist might keep the semantic standard fixed and vary only the appropriateness of assertion. The strict semantic inclusion would no longer represent that account.

**Original evidence**  [sep-skepticism](Bibliography.md#sep-skepticism) · §5, Contextualism, everyday and heightened scrutiny contexts.

**Results checked**  [`Skepticism.Paddock.admissible`](../PhilLib/Epistemology/Skepticism.lean#L117) · [`Skepticism.Paddock.shift`](../PhilLib/Epistemology/Skepticism.lean#L128) · [`Skepticism.Paddock.scrutiny_strict`](../PhilLib/Epistemology/Skepticism.lean#L141) [Strict](Graph.html#PhilLib.Skepticism.Paddock.scrutiny_strict)

<a id="group-phillibskepticismpaddockskeptical_argument"></a>

### A closure challenge at the zoo

[PhilLib.Epistemology.Skepticism](Audit.md#phillibskepticismpaddockskeptical_argument) · **qualify** · **primary**

[Epistemic Operators](https://doi.org/10.2307/2024710) · Fred I. Dretske · Pages 1016–1017, zebra and disguised mule.

[Consulted text](https://joelvelasco.net/teaching/4330/dretske70-epistemicoperators.pdf)

Dretske challenges transmission of knowledge to a consequence in the zoo. Lean obtains a trilemma by requiring knowledge of validities and representing closure as unrestricted modus ponens at a fixed point. The pairwise witnesses come from additional models.

**Competing reading**  Require competent deduction and continued belief before closure applies. Knowledge of a valid implication alone would not certify that these conditions were met.

**Original evidence**  [sep-closure-epistemic](Bibliography.md#sep-closure-epistemic) · §2.2, Dretske, zebra and disguised mule.

**Results checked**  [`Skepticism.Paddock.skeptical_argument`](../PhilLib/Epistemology/Skepticism.lean#L122) [Implies](Graph.html#PhilLib.Skepticism.Paddock.skeptical_argument) · [`Skepticism.Paddock.closure_trilemma`](../PhilLib/Epistemology/Skepticism.lean#L152) [Trilemma](Graph.html#PhilLib.Skepticism.Paddock.closure_trilemma)

<a id="group-phillibevidencefit_evidentialist"></a>

### Justification by total evidence

[PhilLib.Epistemology.Evidence](Audit.md#phillibevidencefit_evidentialist) · **qualify** · **primary**

[Evidentialism](https://joelvelasco.net/teaching/5311/feldmanconee85-evidentialism.pdf) · Richard Feldman and Earl Conee · Page 15, EJ and the application to attitudes toward a proposition.

Feldman and Conee use fit to total evidence for a doxastic attitude. Lean treats one justification predicate at a time. Factorization through realized evidence profiles gives an extensional rule without establishing that it is a correct standard of fit.

**Competing reading**  Justified belief in the doxastic sense may also require proper basing. Two agents with the same evidence can differ in how they formed their beliefs.

**Original evidence**  [sep-evidence](Bibliography.md#sep-evidence) · §1, Evidence as That Which Justifies Belief, evidentialism and total evidence.

**Results checked**  [`Evidence.fit_evidentialist`](../PhilLib/Epistemology/Evidence.lean#L53) · [`Evidence.fit_iff`](../PhilLib/Epistemology/Evidence.lean#L57)

<a id="group-phillibevidenceidentity_iff"></a>

### Evidence as knowledge

[PhilLib.Epistemology.Evidence](Audit.md#phillibevidenceidentity_iff) · **retain** · **primary**

[Knowledge as Evidence](https://fitelson.org/epistemology/williamson.pdf) · Timothy Williamson · Opening account of E = K and the clarification that the equation concerns extensions.

Williamson identifies the possessed evidence and known propositions. Lean decomposes extensional equality and uses factivity of knowledge to derive true evidence already from the evidence-to-knowledge half.

**Competing reading**  Allow true evidence that is never known. Factivity of the evidence can then persist while the inclusion needed in this proof fails.

**Original evidence**  [sep-evidence](Bibliography.md#sep-evidence) · Introduction, Williamson on the totality of known propositions.

**Results checked**  [`Evidence.identity_iff`](../PhilLib/Epistemology/Evidence.lean#L64) [Equivalent](Graph.html#PhilLib.Evidence.identity_iff) · [`Evidence.only_factive`](../PhilLib/Epistemology/Evidence.lean#L70) [Implies](Graph.html#PhilLib.Evidence.only_factive)

<a id="group-phillibarmchairreductio"></a>

### The armchair reductio

[PhilLib.Epistemology.Armchair](Audit.md#phillibarmchairreductio) · **qualify** · **primary**

[Anti-Individualism and Privileged Access](https://philarchive.org/archive/MCKAAP) · Michael McKinsey · Page 15, conceptual implication (2b) and the inconsistent triad (1), (2b), (3).

[Consulted text](https://philarchive.org/archive/MCKAAT-5)

McKinsey relies on conceptual implication and an a priori deduction of E. Lean explicitly grants the availability of the conditional and closure of availability. Its material implication alone cannot establish conceptual accessibility.

**Competing reading**  A merely metaphysical dependence between a thought and its environment may remain unknown from the armchair. Without the available link, deduction does not deliver empirical information.

**Original evidence**  [sep-self-knowledge-externalism](Bibliography.md#sep-self-knowledge-externalism) · Section 2, the three steps of the reductio, and section 2.1 on the status of the first premise.

**Results checked**  [`Armchair.reductio`](../PhilLib/Epistemology/Armchair.lean#L45) [Implies](Graph.html#PhilLib.Armchair.reductio)

<a id="group-phillibepistemologyignorance_implies_unknowable"></a>

### Existence of ignorance and of an unknowable truth

[PhilLib.Epistemology.Learning](Audit.md#phillibepistemologyignorance_implies_unknowable) · **qualify** · **primary**

[A Logical Analysis of Some Value Concepts](https://doi.org/10.2307/2271594) · Frederic B. Fitch · Pp. 138–139, Theorems 2 and 4 and the proof of Theorem 4. Linked scan transcription, checked against the numbered prose.

[Consulted text](https://www.scribd.com/document/391698279/Fitch-1963)

Fitch starts with a truth unknown to one agent and applies Theorem 2 to obtain a possibly different truth that this agent cannot know. The Lean direction from ignorance requires no frame condition. The converse and its exact uniform dependence on reflexivity are additional results using all predicates and operators including identity.

**Competing reading**  For one fixed epistemic operator the reverse implication may hold on particular nonreflexive frames. The necessity argument uses freedom to choose the operator.

**Original evidence**  [sep-fitch-paradox](Bibliography.md#sep-fitch-paradox) · Opening reconstruction of Theorem 5, before its contrapositive formulation.

**Results checked**  [`Epistemology.ignorance_implies_unknowable`](../PhilLib/Epistemology/Learning.lean#L94) [Implies](Graph.html#PhilLib.Epistemology.ignorance_implies_unknowable) · [`Epistemology.ignorance_iff_reflexive`](../PhilLib/Epistemology/Learning.lean#L104) [Equivalent](Graph.html#PhilLib.Epistemology.ignorance_iff_reflexive)

**Related comparison**  [`Epistemology.FitchScope.full_iff`](../PhilLib/Epistemology/FitchScope.lean#L50) [Equivalent](Graph.html#PhilLib.Epistemology.FitchScope.full_iff) · [Guide](KnowledgeDepth.md)

<a id="group-phillibepistemologyever_sound"></a>

### Ignorance now and ignorance throughout a history

[PhilLib.Epistemology.Learning](Audit.md#phillibepistemologyever_sound) · **qualify** · **primary**

[A Logical Analysis of Some Value Concepts](https://doi.org/10.2307/2271594) · Frederic B. Fitch · P. 139, Theorem 5 and its reference to the proof of Theorem 4. Linked scan transcription, checked against the numbered prose.

[Consulted text](https://www.scribd.com/document/391698279/Fitch-1963)

Fitch requires a single truth unknown to everyone across past, present and future. He refers back to the individual argument. Lean supplies the aggregation step by using a fixed content at each history, preserving the agent and date in conjunction elimination. The countermodel to the one-date reading is a further test.

**Competing reading**  Allow each observer a different missed truth. One common gap suffices for these separate gaps. Conversely the singleton history works with all predicates. With only the two coordinate reports, the observers can cover all admitted truths between them.

**Original evidence**  [ditmarsch-hoek-iliev](Bibliography.md#ditmarsch-hoek-iliev) · Section 1, PDF p. 4, quotation of Fitch (1963), p. 139.

**Results checked**  [`Epistemology.ever_sound`](../PhilLib/Epistemology/Learning.lean#L139) · [`Epistemology.fitch_histories`](../PhilLib/Epistemology/Learning.lean#L150) [Implies](Graph.html#PhilLib.Epistemology.fitch_histories) · [`Epistemology.dated_strict`](../PhilLib/Epistemology/Learning.lean#L169) [Strict](Graph.html#PhilLib.Epistemology.dated_strict)

**Related comparison**  [`Epistemology.FitchScope.bits_strict`](../PhilLib/Epistemology/FitchScope.lean#L78) [Strict](Graph.html#PhilLib.Epistemology.FitchScope.bits_strict) · [Guide](KnowledgeDepth.md)

<a id="groups-ethics"></a>

## Ethics

<a id="group-phillibconsequencesseparable"></a>

### When optimal rules track local optima

[PhilLib.Ethics.Consequences](Audit.md#phillibconsequencesseparable) · **correct** · **primary**

[Variable Versus Fixed-Rate Rule-Utilitarianism](https://philpapers.org/archive/HOOVVF.pdf) · Brad Hooker and Guy Fletcher · Indexed text, p. 345, internalization costs and the rate of acceptance.

The authors count the burdens of transmitting a code. Equal weights, full compliance and a zero charge explain why independent replacement suffices in the old additive proof. Uniformity is only one route to a conflict.

**Competing reading**  Even if each recommendation can be replaced, a joint teaching charge breaks separability. In the four-code example a charge of two adds an optimum and three displaces the old one.

**Original evidence**  [sep-consequentialism-rule](Bibliography.md#sep-consequentialism-rule) · Sections 6.2–6.3 and 8 on compliance, acceptance and collapse.

**Results checked**  [`Consequences.separable`](../PhilLib/Ethics/Consequences.lean#L65) [Equivalent](Graph.html#PhilLib.Consequences.separable) · [`Consequences.uniform_conflict`](../PhilLib/Ethics/Consequences.lean#L79) [Conflict](Graph.html#PhilLib.Consequences.uniform_conflict)

**Related comparison**  [`Consequences.teaching_conflict`](../PhilLib/Ethics/CodeCost.lean#L91) [Conflict](Graph.html#PhilLib.Consequences.teaching_conflict) · [Guide](PracticeDepth.md)

<a id="group-phillibcomplaintsmatched"></a>

### Individual objections and strongest claims

[PhilLib.Ethics.Complaints](Audit.md#phillibcomplaintsmatched) · **qualify** · **primary**

[What We Owe to Each Other](https://doi.org/10.4159/9780674248953) · T. M. Scanlon · Chapter 5, discussion of the Complaint Model and equal-stakes rescues.

Individual objections motivate the matching criterion. Its conversion to numerical minimax needs a maximum for each proposal. Scanlon explicitly departs from this simple rule in the discussion of rescue.

**Competing reading**  Allow equal claims to count on each side when maximum complaints tie. The two-against-one example then separates the permissible sets without comparing differently severe injuries.

**Original evidence**  [sep-contractualism](Bibliography.md#sep-contractualism) · Sections 3.1–3.2 on individual reasons, aggregation and grounds beyond welfare.

**Results checked**  [`Complaints.matched`](../PhilLib/Ethics/Complaints.lean#L19) [Equivalent](Graph.html#PhilLib.Complaints.matched) · [`Complaints.minimax`](../PhilLib/Ethics/Complaints.lean#L26) [Equivalent](Graph.html#PhilLib.Complaints.minimax)

**Related comparison**  [`Complaints.rescue_strict`](../PhilLib/Ethics/Rescue.lean#L59) [Strict](Graph.html#PhilLib.Complaints.rescue_strict) · [Guide](PracticeReview.md)

<a id="group-phillibdoubleeffectmeans_block"></a>

### Harm in the plan or causal route

[PhilLib.Ethics.DoubleEffect](Audit.md#phillibdoubleeffectmeans_block) · **correct** · **primary**

[Actions, Intentions, and Consequences: The Doctrine of Double Effect](https://pdf.stafforini.com/quinn-1989-actions-intentions-consequencesa.pdf) · Warren S. Quinn · pp. 343–344, direct and indirect harmful agency.

The program excludes adopted harm by closure and separately excludes causal mediation. Quinn compares reasons for harmful agency in terms of how the victim is involved. The library predicate called Direct means that the harm does not mediate the good. It cannot translate Quinn’s direct agency.

**Competing reading**  An agent may deliberately involve someone to further a purpose while only foreseeing the resulting injury. A test of intended involvement can classify this as direct even when the injury is neither a selected step nor a useful link.

**Original evidence**  [sep-double-effect](Bibliography.md#sep-double-effect) · Section 1 on formulations distinguishing will, causal means and proportionality.

**Results checked**  [`DoubleEffect.means_block`](../PhilLib/Ethics/DoubleEffect.lean#L33) [Implies](Graph.html#PhilLib.DoubleEffect.means_block) · [`DoubleEffect.mediation_iff`](../PhilLib/Ethics/DoubleEffect.lean#L38) [Equivalent](Graph.html#PhilLib.DoubleEffect.mediation_iff)

**Related comparison**  [`DoubleEffect.agency_independent`](../PhilLib/Ethics/Involvement.lean#L66) [Independent](Graph.html#PhilLib.DoubleEffect.agency_independent) · [Guide](PracticeDepth.md)

<a id="group-phillibdeonticability_iff"></a>

### Feasibility and ideality

[PhilLib.Ethics.Dilemmas](Audit.md#phillibdeonticability_iff) · **correct** · **primary**

[The Varieties of Ought-implies-Can and Deontic STIT Logic](https://iccl.inf.tu-dresden.de/w/images/8/85/The_Varieties_of_Ought-implies-Can_and_Deontic_STIT_Logic_-_Kees_van_Berkel%2C_Tim_Lyon.pdf) · Kees van Berkel and Tim Lyon · Section 2, p. 4, principles 1–3 (OiLP, OiAP and OiA).

A feasible ideal successor suffices for actualizability. Necessity uses a predicate naming the ideal set. Agentive ability instead requires a choice that guarantees fulfillment. Identifying the two relations or allowing only the current world imposes separate frame restrictions.

**Competing reading**  One available action with two possible outcomes makes success possible but beyond the agent’s control. A whole nonempty option inside the ideal set restores the guarantee. Both versions exclude the given monadic package.

**Original evidence**  [sep-moral-dilemmas](Bibliography.md#sep-moral-dilemmas) · §4, second inconsistency argument, principle (4) on obligation and ability.

**Results checked**  [`Deontic.ability_iff`](../PhilLib/Ethics/Dilemmas.lean#L27) [Equivalent](Graph.html#PhilLib.Deontic.ability_iff) · [`Deontic.single_relation`](../PhilLib/Ethics/Dilemmas.lean#L37) [Equivalent](Graph.html#PhilLib.Deontic.single_relation) · [`Deontic.actual_only`](../PhilLib/Ethics/Dilemmas.lean#L42) [Equivalent](Graph.html#PhilLib.Deontic.actual_only) · [`Deontic.ability_strict`](../PhilLib/Ethics/Dilemmas.lean#L53) [Strict](Graph.html#PhilLib.Deontic.ability_strict) · [`Deontic.chisholm_impossible`](../PhilLib/Ethics/Dilemmas.lean#L63)

**Related comparison**  [`Deontic.control_strict`](../PhilLib/Ethics/Control.lean#L77) [Strict](Graph.html#PhilLib.Deontic.control_strict) · [Guide](PracticeDepth.md)

<a id="group-phillibdeonticbox_agglomerates"></a>

### Dilemmas and conjunction

[PhilLib.Ethics.Dilemmas](Audit.md#phillibdeonticbox_agglomerates) · **qualify** · **primary**

[Moral Luck](https://bibliotecamathom.wordpress.com/wp-content/uploads/2012/10/williams_-_moral_luck.pdf) · Bernard Williams · Ought and moral obligation, note 4 on agglomeration and exclusivity, indexed PDF p. 65.

[Consulted text](https://kevinjpatton.com/teaching/phil_3050/readings/Bernard%20Williams%20-%20Moral%20Luck.pdf)

Williams separates the contribution of agglomeration from the ability premise. Normal box obligations conjoin even at a dead end. A genuine pair of individually realizable yet incompatible requirements then needs a vacuous box and two distinct outcomes in this encoding.

**Competing reading**  Read the conflicting demands as reasons from different sources. Closing each source under conjunction need not license agglomeration of the combined stock. The unrestricted code accepting everything is a limiting witness.

**Original evidence**  [sep-moral-dilemmas](Bibliography.md#sep-moral-dilemmas) · §4, second inconsistency argument, principles (4)–(5) and steps (7)–(9).

**Results checked**  [`Deontic.box_agglomerates`](../PhilLib/Ethics/Dilemmas.lean#L85) · [`Deontic.box_dilemma_iff`](../PhilLib/Ethics/Dilemmas.lean#L91) [Equivalent](Graph.html#PhilLib.Deontic.box_dilemma_iff) · [`Deontic.dilemma_trilemma`](../PhilLib/Ethics/Dilemmas.lean#L111) [Trilemma](Graph.html#PhilLib.Deontic.dilemma_trilemma)

<a id="group-phillibdistributionpareto_total"></a>

### Individual gains and the worst off

[PhilLib.Ethics.Distribution](Audit.md#phillibdistributionpareto_total) · **qualify** · **primary**

[Interpersonally Comparable Utility (draft)](https://web.stanford.edu/~hammond/icu.pdf) · Peter J. Hammond · Chapter 22, discussion of Pareto and the lexicographic extension of maximin, PDF p. 13.

The formal results compare strict improvements of two welfare levels. Improving the minimum yields a leximin improvement. An improvement for just the better off can preserve the minimum, while improving the minimum can hurt the other person.

**Competing reading**  With weak preferences a maximin tie yields comparisons in both directions. Leximin can drop one direction when breaking that tie. Strict inclusion therefore cannot simply be reused for the weak relations.

**Original evidence**  [sep-prioritarianism](Bibliography.md#sep-prioritarianism) · §1.1, Strong Pareto and leximin rankings.

**Results checked**  [`Distribution.pareto_total`](../PhilLib/Ethics/Distribution.lean#L45) [Strict](Graph.html#PhilLib.Distribution.pareto_total) · [`Distribution.pareto_leximin`](../PhilLib/Ethics/Distribution.lean#L54) [Strict](Graph.html#PhilLib.Distribution.pareto_leximin) · [`Distribution.maximin_leximin`](../PhilLib/Ethics/Distribution.lean#L62) [Strict](Graph.html#PhilLib.Distribution.maximin_leximin) · [`Distribution.pareto_maximin_independent`](../PhilLib/Ethics/Distribution.lean#L68) [Independent](Graph.html#PhilLib.Distribution.pareto_maximin_independent)

<a id="group-phillibdistributionleximin_transfer"></a>

### Progressive transfers

[PhilLib.Ethics.Distribution](Audit.md#phillibdistributionleximin_transfer) · **correct** · **primary**

[On the Measurement of Inequality](https://cpi.stanford.edu/_media/pdf/Reference%20Media/Atkinson_1970_Measurement%20and%20Methodology.pdf) · Anthony B. Atkinson · p. 247 and Figure 1, principle of transfers and fixed-mean comparisons.

The text treats distributions anonymously. The earlier two-person predicate also covers a named recipient overtaking the donor whenever the minimum rises at fixed total. Its transfer conflict already uses a move to equality.

**Competing reading**  Require the ranks of the two named people to remain aligned. This weakens the restriction on arbitrary rankings. Independent anonymity of the proposal recovers equivalence and the conflict with sum indifference survives.

**Original evidence**  [sep-prioritarianism](Bibliography.md#sep-prioritarianism) · §1.1, Pigou–Dalton and Table 1.

**Results checked**  [`Distribution.leximin_transfer`](../PhilLib/Ethics/Distribution.lean#L99) · [`Distribution.total_indifference`](../PhilLib/Ethics/Distribution.lean#L103) · [`Distribution.transfer_conflict`](../PhilLib/Ethics/Distribution.lean#L108) [Conflict](Graph.html#PhilLib.Distribution.transfer_conflict)

**Related comparison**  [`Distribution.anonymous_transfer`](../PhilLib/Ethics/Transfers.lean#L34) [Equivalent](Graph.html#PhilLib.Distribution.anonymous_transfer) · [Guide](PracticeDepth.md)

<a id="group-phillibdeonticno_ideal"></a>

### Two translations of violated duty

[PhilLib.Ethics.Obligation](Audit.md#phillibdeonticno_ideal) · **qualify** · **primary**

[A Dyadic Deontic Logic in HOL](https://www.mi.fu-berlin.de/inf/groups/ag-ki/publications/dyadic-deontic-logic/C71.pdf) · Christoph Benzmüller, Ali Farjami and Xavier Parent · Section on applications, PDF p. 13 and Figure 2 on p. 17.

The paper encodes the four duties and facts using dyadic obligation. The Lean monadic contradiction needs seriality. The positive witness instead takes natural-ranked optima within conditions. This comparison concerns two translations of the scenario.

**Competing reading**  Exporting every duty triggered by an actual violation to global optima destroys the ranked witness. Indexing duties to the violation avoids that inference.

**Original evidence**  [sep-logic-deontic](Bibliography.md#sep-logic-deontic) · §4.1, four SDL premises, and §4.2, detachment and conditional obligations.

**Results checked**  [`Deontic.no_ideal`](../PhilLib/Ethics/Obligation.lean#L24) · [`Deontic.monadic_inconsistent`](../PhilLib/Ethics/Obligation.lean#L30) · [`Deontic.Chisholm.dyadic_consistent`](../PhilLib/Ethics/Obligation.lean#L58)

**Related comparison**  [`Deontic.reparation_conflict`](../PhilLib/Ethics/Reparation.lean#L58) [Conflict](Graph.html#PhilLib.Deontic.reparation_conflict) · [Guide](PracticeReview.md)

<a id="group-phillibpopulationfixed_average"></a>

### Fixed population size

[PhilLib.Ethics.Population](Audit.md#phillibpopulationfixed_average) · **qualify** · **primary**

[Quality, Quantity and Duration of Lives](https://www.cirano.qc.ca/files/publications/2015s-12.pdf) · Jean-Yves Duclos and Bouba Housseini · Section 2.2, critical-level generalized utilitarianism, linked PDF p. 18.

The common critical contribution cancels at equal sizes, and at zero the linear correction disappears. Agreement with the mean also needs a positive common headcount. The Lean welfare coordinate is a sum in natural units.

**Competing reading**  A nonlinear transformation of individual welfare must be applied before summing. Equal untransformed totals can then differ even at equal size.

**Original evidence**  [sep-repugnant-conclusion](Bibliography.md#sep-repugnant-conclusion) · §§2.1.1 and 2.1.3, average and critical-level principles.

**Results checked**  [`Population.fixed_average`](../PhilLib/Ethics/Population.lean#L42) [Equivalent](Graph.html#PhilLib.Population.fixed_average) · [`Population.fixed_critical`](../PhilLib/Ethics/Population.lean#L50) [Equivalent](Graph.html#PhilLib.Population.fixed_critical) · [`Population.zero_critical`](../PhilLib/Ethics/Population.lean#L58) [Equivalent](Graph.html#PhilLib.Population.zero_critical)

<a id="group-phillibpopulationlarger_critical_total"></a>

### Reversals under growth

[PhilLib.Ethics.Population](Audit.md#phillibpopulationlarger_critical_total) · **qualify** · **primary**

[Reasons and Persons](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Derek Parfit · Part IV, chapter 17, §§130–131 on total and average principles.

The total and average tests can reverse when adding a life of positive welfare below the existing mean. The group also compares an extra critical-level rule, whose linear penalty is specified by the library and treated separately in the preceding source check.

**Competing reading**  If the margin for one added life is below a positive critical level, adding it may raise total value but lower critical value. Population changes involving several lives need a comparison of total gain and total penalty.

**Original evidence**  [sep-repugnant-conclusion](Bibliography.md#sep-repugnant-conclusion) · §2.1.3, the effect of a life below the critical level.

**Results checked**  [`Population.larger_critical_total`](../PhilLib/Ethics/Population.lean#L97) [Strict](Graph.html#PhilLib.Population.larger_critical_total) · [`Population.mere_addition_reversal`](../PhilLib/Ethics/Population.lean#L112) [Reversal](Graph.html#PhilLib.Population.mere_addition_reversal) · [`Population.critical_total_reversal`](../PhilLib/Ethics/Population.lean#L119) [Reversal](Graph.html#PhilLib.Population.critical_total_reversal) · [`Population.critical_average_reversal`](../PhilLib/Ethics/Population.lean#L124) [Reversal](Graph.html#PhilLib.Population.critical_average_reversal)

<a id="group-phillibsocialchoicesenrightsscoperequired_iia"></a>

### A common strict rule across profiles

[PhilLib.Ethics.RightsScope](Audit.md#phillibsocialchoicesenrightsscoperequired_iia) · **qualify** · **primary**

[A Difficulty in the Concept of Social Welfare](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Kenneth J. Arrow · Condition 3 and the explanation of independence for a pair, linked PDF p. 11.

The completion proof keeps the vote on each pair fixed across profiles in the chosen domain. Both the safety predicate and the two decisive rights are extra constraints. Strict reports permit one directional bit to encode the restriction to a pair.

**Competing reading**  Allow indifference and equality of one directional report becomes too coarse. Full pair information can permit a rule that fails that stronger test. The strict-domain characterization then needs a new completion argument.

**Original evidence**  [sep-social-choice](Bibliography.md#sep-social-choice) · §3.2, independence of irrelevant alternatives as a restriction on preference aggregation.

**Results checked**  [`SocialChoice.Sen.RightsScope.required_iia`](../PhilLib/Ethics/RightsScope.lean#L249) · [`SocialChoice.Sen.RightsScope.same_votes_flip`](../PhilLib/Ethics/RightsScope.lean#L256) · [`SocialChoice.Sen.RightsScope.complete_iia`](../PhilLib/Ethics/RightsScope.lean#L265) · [`SocialChoice.Sen.RightsScope.complete_acceptable`](../PhilLib/Ethics/RightsScope.lean#L194) · [`SocialChoice.Sen.RightsScope.coherence_necessary`](../PhilLib/Ethics/RightsScope.lean#L281) [Implies](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.coherence_necessary) · [`SocialChoice.Sen.RightsScope.strict_domains`](../PhilLib/Ethics/RightsScope.lean#L289) [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_domains)

**Related comparison**  [`SocialChoice.weak_iia`](../PhilLib/Social/Domain.lean#L149) [Strict](Graph.html#PhilLib.SocialChoice.weak_iia) · [Guide](PracticeReview.md)

<a id="group-phillibsocialchoicestrictrankingasym"></a>

### Three-person majority

[PhilLib.Ethics.SocialChoice](Audit.md#phillibsocialchoicestrictrankingasym) · **qualify** · **primary**

[A Difficulty in the Concept of Social Welfare](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Kenneth J. Arrow · Opening example of the voting paradox, pp. 328–329.

Individual strict rankings can be represented by injective ranks. When voters one and three disagree in a three-voter comparison, voter two is pivotal. Pairwise asymmetry and unanimity require no permanent dictator.

**Competing reading**  Under weak reports the missing reverse vote may be an abstention or a tie. The pivotal-voter calculation would require a tie policy and a specification of the majority denominator.

**Original evidence**  [sep-social-choice](Bibliography.md#sep-social-choice) · §1.1, pairwise majority, and §3.2, weak Pareto.

**Results checked**  [`SocialChoice.StrictRanking.asym`](../PhilLib/Ethics/SocialChoice.lean#L48) · [`SocialChoice.strictRanking_byRank`](../PhilLib/Ethics/SocialChoice.lean#L70) · [`SocialChoice.majority_of_unanimous`](../PhilLib/Ethics/SocialChoice.lean#L82) · [`SocialChoice.majority_iff_second`](../PhilLib/Ethics/SocialChoice.lean#L87) · [`SocialChoice.majority_asym`](../PhilLib/Ethics/SocialChoice.lean#L92)

<a id="group-phillibsocialchoicecondorcetindividual_orders"></a>

### Condorcet witness

[PhilLib.Ethics.SocialChoice](Audit.md#phillibsocialchoicecondorcetindividual_orders) · **retain** · **primary**

[A Difficulty in the Concept of Social Welfare](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Kenneth J. Arrow · Opening profile of three people and three alternatives, pp. 328–329.

The constructed ballots realize the majority triangle. Each option has a defeating opponent and no transitive strict extension can preserve all three edges. This refutes an unrestricted guarantee.

**Competing reading**  Requiring all three reports to avoid valleys on one axis removes the displayed cycle and yields transitivity. The impossibility cannot be generalized to that restricted domain.

**Original evidence**  [sep-social-choice](Bibliography.md#sep-social-choice) · §1.1, Condorcet’s three-voter cycle.

**Results checked**  [`SocialChoice.Condorcet.individual_orders`](../PhilLib/Ethics/SocialChoice.lean#L134) · [`SocialChoice.Condorcet.cycle`](../PhilLib/Ethics/SocialChoice.lean#L145) · [`SocialChoice.Condorcet.not_transitive`](../PhilLib/Ethics/SocialChoice.lean#L150) · [`SocialChoice.Condorcet.no_winner`](../PhilLib/Ethics/SocialChoice.lean#L158) · [`SocialChoice.Condorcet.no_strict_extension`](../PhilLib/Ethics/SocialChoice.lean#L168)

**Related comparison**  [`SocialChoice.peaks_order`](../PhilLib/Social/Domain.lean#L84) [Implies](Graph.html#PhilLib.SocialChoice.peaks_order) · [Guide](PracticeReview.md)

<a id="groups-language"></a>

## Language

<a id="group-phillibtruthfixed_iff"></a>

### Fixed points and bivalence

[PhilLib.Language.Truth](Audit.md#phillibtruthfixed_iff) · **qualify** · **primary**

[The Semantic Conception of Truth and the Foundations of Semantics](https://inters.org/files/tarski1944.pdf) · Alfred Tarski · Sections 7–8, the antinomy of the liar and semantic closure.

Tarski derives a contradiction in a classical setting. Lean starts from the equation obtained by swapping support coordinates. Its pairwise witnesses use gaps and gluts outside that classical setting.

**Competing reading**  A hierarchy of typed truth predicates prevents the self-application. The equation then has no licensed sentence to which it applies.

**Original evidence**  [sep-liar-paradox](Bibliography.md#sep-liar-paradox) · §§2.2–2.3, truth principles and the construction of a Liar.

**Results checked**  [`Truth.fixed_iff`](../PhilLib/Language/Truth.lean#L23) [Equivalent](Graph.html#PhilLib.Truth.fixed_iff) · [`Truth.solutions`](../PhilLib/Language/Truth.lean#L37) [Equivalent](Graph.html#PhilLib.Truth.solutions) · [`Truth.liar_trilemma`](../PhilLib/Language/Truth.lean#L50) [Trilemma](Graph.html#PhilLib.Truth.liar_trilemma)

<a id="group-phillibtruthk3_iff"></a>

### Solutions under four semantics

[PhilLib.Language.Truth](Audit.md#phillibtruthk3_iff) · **qualify** · **primary**

[K3, Ł3, LP, RM3, A3, FDE, M: How to Make Many-Valued Logics Work for You](https://www.uni-log.org/prize/Canada.pdf) · Allen P. Hazen and Francis Jeffry Pelletier · PDF pp. 4–6 in the linked version, the liar and its strengthened form, Section 3 on K3 and LP, and Section 4 on FDE.

Hazen and Pelletier discuss gap and glut readings of the liar and give negation matrices fixing the respective middle values. Lean models simple self-denial solely by a value equaling its negation. Classification by failure of explosion or excluded middle is a further result for four chosen semantics.

**Competing reading**  A strengthened liar can explicitly mention lack of truth value. Such a sentence need not have the same fixed-point equation, so solving the gap equation does not discharge the strengthened paradox.

**Original evidence**  [sep-liar-paradox](Bibliography.md#sep-liar-paradox) · §§4.1.1–4.1.2, paracomplete and paraconsistent responses.

**Results checked**  [`Truth.k3_iff`](../PhilLib/Language/Truth.lean#L61) [Equivalent](Graph.html#PhilLib.Truth.k3_iff) · [`Truth.lp_iff`](../PhilLib/Language/Truth.lean#L69) [Equivalent](Graph.html#PhilLib.Truth.lp_iff) · [`Truth.classical_conflict`](../PhilLib/Language/Truth.lean#L77) [Conflict](Graph.html#PhilLib.Truth.classical_conflict) · [`Truth.solvable_iff`](../PhilLib/Language/Truth.lean#L83) [Equivalent](Graph.html#PhilLib.Truth.solvable_iff)

<a id="group-phillibvaguenesskleene_implies_super"></a>

### Disjunction under two evaluations

[PhilLib.Language.Vagueness](Audit.md#phillibvaguenesskleene_implies_super) · **qualify** · **primary**

[Singular Terms, Truth-Value Gaps, and Free Logic](https://homepages.uc.edu/~martinj/History_of_Logic/Aristotle/De_interpretatione/van-fraassen-gaps-and-singular-terms.pdf) · Bas C. van Fraassen · Definition 10, PDF p. 8, the supervaluation over a model.

The definition quantifies over classical valuations. The theorem transfers that construction to precisifications and compares it with taking support of each disjunct separately. The paper concerns gaps in reference.

**Competing reading**  Enforce agreement on the relevant atoms across precisifications and the two rules coincide. The strict example needs genuinely divergent assignments.

**Original evidence**  [sep-sorites-paradox](Bibliography.md#sep-sorites-paradox) · §3.3.1, supervaluationism and classical tautologies.

**Results checked**  [`Vagueness.kleene_implies_super`](../PhilLib/Language/Vagueness.lean#L49) [Implies](Graph.html#PhilLib.Vagueness.kleene_implies_super) · [`Vagueness.super_em`](../PhilLib/Language/Vagueness.lean#L53) · [`Vagueness.disagreement_iff`](../PhilLib/Language/Vagueness.lean#L57) [Equivalent](Graph.html#PhilLib.Vagueness.disagreement_iff) · [`Vagueness.disjunction_strict`](../PhilLib/Language/Vagueness.lean#L64) [Strict](Graph.html#PhilLib.Vagueness.disjunction_strict)

<a id="group-phillibvaguenessboundary"></a>

### Moving sorites boundaries

[PhilLib.Language.Vagueness](Audit.md#phillibvaguenessboundary) · **qualify** · **primary**

[On the Coherence of Vague Predicates](https://crispinjwright.com/wp-content/uploads/2019/04/wright-1975-on-the-coherence-of-vague-predicates.pdf) · Crispin Wright · Page 332 on a heap boundary and PDF pp. 10–14 on tolerance of small changes.

Wright motivates the local tolerance premise. Lean proves the finite endpoint obstruction and exhibits different cut points in two assignments. The example adds a particular account of precisification.

**Competing reading**  Monotone assignments guarantee a unique first loss in each run. Synchronizing that loss across runs requires an additional common standard.

**Original evidence**  [sep-sorites-paradox](Bibliography.md#sep-sorites-paradox) · §3.3.1, the distinction between some boundary and a determinate cut-off.

**Results checked**  [`Vagueness.boundary`](../PhilLib/Language/Vagueness.lean#L72) · [`Vagueness.no_uniform_boundary`](../PhilLib/Language/Vagueness.lean#L83)

<a id="group-philliblanguagetruthconditionsfit_iff"></a>

### Empirical constraints on a lexicon

[PhilLib.Language.TruthConditions](Audit.md#philliblanguagetruthconditionsfit_iff) · **qualify** · **primary**

[Truth and Meaning](https://doi.org/10.1007/BF00485035) · Donald Davidson · PDF pp. 9–11, empirical testing of a truth theory and radical translation.

[Consulted text](https://www.uh.edu/~garson/Truth%20and%20Meaning.pdf)

Davidson describes checking selected consequences against evidence. Lean idealizes the evidence as a complete truth table on each sampled world and identifies exactly when a recursive interpretation fits it.

**Competing reading**  With only a sample of sentences at a world, several assignments to unobserved atoms may survive. Treating assent as fallible also changes exact fit.

**Original evidence**  [sep-davidson](Bibliography.md#sep-davidson) · Sections 3.3–3.4 on evidence in radical interpretation and indeterminacy.

**Results checked**  [`Language.TruthConditions.fit_iff`](../PhilLib/Language/TruthConditions.lean#L86) [Equivalent](Graph.html#PhilLib.Language.TruthConditions.fit_iff) · [`Language.TruthConditions.interpretable_iff`](../PhilLib/Language/TruthConditions.lean#L104) [Equivalent](Graph.html#PhilLib.Language.TruthConditions.interpretable_iff)

<a id="group-philliblanguageinferentialrolerole_iff"></a>

### Identity by inferential links

[PhilLib.Language.InferentialRole](Audit.md#philliblanguageinferentialrolerole_iff) · **qualify** · **primary**

[Articulating Reasons](https://pages.jh.edu/rrynasi1/HealeySeminar/literature/Brandom2000ArticulatingReasons.pdf) · Robert B. Brandom · Chapter 1, Section V, PDF p. 63, material inferences.

Brandom ties mastery of content to participation in material inferences. The equivalence with mutual licensing is a property of the library’s reflexive and transitive unary practice. Transfer to truth conditions requires separate adequacy hypotheses.

**Competing reading**  Two expressions can exchange all unary licenses and diverge in the presence of a second premise. A role defined over premise sets would detect the difference.

**Original evidence**  [sep-meaning](Bibliography.md#sep-meaning) · Section 2.2.3 on inferentialist semantics and the direction of explanation.

**Results checked**  [`Language.InferentialRole.role_iff`](../PhilLib/Language/InferentialRole.lean#L40) [Equivalent](Graph.html#PhilLib.Language.InferentialRole.role_iff) · [`Language.InferentialRole.sound_transfer`](../PhilLib/Language/InferentialRole.lean#L57) [Implies](Graph.html#PhilLib.Language.InferentialRole.sound_transfer) · [`Language.InferentialRole.complete_transfer`](../PhilLib/Language/InferentialRole.lean#L64) [Implies](Graph.html#PhilLib.Language.InferentialRole.complete_transfer) · [`Language.InferentialRole.semantic_iff`](../PhilLib/Language/InferentialRole.lean#L70) [Equivalent](Graph.html#PhilLib.Language.InferentialRole.semantic_iff)

<a id="group-philliblanguagefixedpointtruthgrounded_iff"></a>

### Grounding and the named liar

[PhilLib.Language.FixedPointTruth](Audit.md#philliblanguagefixedpointtruthgrounded_iff) · **qualify** · **primary**

[Outline of a Theory of Truth](https://www.impan.pl/~kz/truthseminar/Kripke_Outline.pdf) · Saul A. Kripke · Pages 704–706, minimal fixed point and definition of groundedness.

Kripke characterizes grounding through the minimal fixed point. Lean reduces acquisition of support to a finite stage for finitary formulas and the specified naming scheme. It derives a gap for a name reporting its own untruth.

**Competing reading**  Allow a quantifier over all stages of a progressing chain and a sentence may first settle beyond every finite stage. A larger fixed point can also settle otherwise ungrounded tellers.

**Original evidence**  [sep-liar-paradox](Bibliography.md#sep-liar-paradox) · Section 4.1.1, Kripke’s theory and the partial interpretation of truth.

**Results checked**  [`Language.FixedPointTruth.grounded_iff`](../PhilLib/Language/FixedPointTruth.lean#L200) [Equivalent](Graph.html#PhilLib.Language.FixedPointTruth.grounded_iff) · [`Language.FixedPointTruth.liar_gap`](../PhilLib/Language/FixedPointTruth.lean#L205)

<a id="group-philliblanguagerevisiontruthalternates"></a>

### Oscillation and dependence on the initial hypothesis

[PhilLib.Language.RevisionTruth](Audit.md#philliblanguagerevisiontruthalternates) · **qualify** · **primary**

[Gupta’s Rule of Revision Theory of Truth](https://citeseerx.ist.psu.edu/document?doi=da3ebe1112ecd5f77bae79e453937dc663d06763&repid=rep1&type=pdf) · Nuel D. Belnap, Jr. · Indexed article scan, pp. 104–105 on the arbitrary initial extension and successor rule, p. 110 under Truth-tellers and Liars.

Belnap distinguishes constancy within a construction from agreement across starting choices and traces the liar’s instability to the Tarskian step. Lean verifies both patterns for bivalent hypotheses indexed by natural numbers. It does not compare his policies at limit ordinals.

**Competing reading**  A limit policy may reset an unstable liar. The successor equation continues to reverse its value without fixing the value at a limit from the initial hypothesis.

**Original evidence**  [sep-truth-revision](Bibliography.md#sep-truth-revision) · Sections 3.1–3.2 on revision rules and the initial stages in Example 3.3.

**Results checked**  [`Language.RevisionTruth.alternates`](../PhilLib/Language/RevisionTruth.lean#L92) · [`Language.RevisionTruth.unstable`](../PhilLib/Language/RevisionTruth.lean#L98) · [`Language.RevisionTruth.retains`](../PhilLib/Language/RevisionTruth.lean#L107) · [`Language.RevisionTruth.teller`](../PhilLib/Language/RevisionTruth.lean#L116)

<a id="group-philliblanguagerevisiontruthreport_stage"></a>

### Unbounded delays along a chain of reports

[PhilLib.Language.RevisionTruth](Audit.md#philliblanguagerevisiontruthreport_stage) · **qualify** · **primary**

[Probability for the Revision Theory of Truth](https://research-information.bris.ac.uk/ws/portalfiles/portal/173852653/Campbell_Moore2018_Article_ProbabilityForTheRevisionTheor.pdf) · Catrin Campbell-Moore, Leon Horsten and Hannes Leitgeb · Section 4.1, repository PDF p. 6, Tarski jump and the example of iterating truth over 0 = 0.

The authors explain how every finite stage can recognize only finitely many iterates of truth over a true equation. Lean represents each iterate by a name above a true atom. It derives first support at stage i + 1 in the partial construction and first truth at that stage in the all-false revision run. No quantified sentence or transfinite stage is included.

**Competing reading**  An initially all-true hypothesis makes this entire chain true immediately. The all-false start witnesses failure of a common finite bound without making that failure necessary for every run.

**Original evidence**  [sep-truth-revision](Bibliography.md#sep-truth-revision) · Section 3.2, Example 3.4, the initial name and successive truth reports.

**Results checked**  [`Language.RevisionTruth.report_stage`](../PhilLib/Language/RevisionTruth.lean#L188) · [`Language.RevisionTruth.report_revision`](../PhilLib/Language/RevisionTruth.lean#L198) · [`Language.RevisionTruth.pointwise_only`](../PhilLib/Language/RevisionTruth.lean#L209)

<a id="group-philliblanguagespeechactscommand_iff"></a>

### Authority, force and outcome

[PhilLib.Language.SpeechActs](Audit.md#philliblanguagespeechactscommand_iff) · **qualify** · **primary**

[A Classification of Illocutionary Acts, online transcription](https://doi.org/10.1017/S0047404500006837) · John R. Searle · Dimension (5), the example of a general and a private and the discussion of preparatory conditions.

[Consulted text](https://pdfcoffee.com/searle-j-a-classification-of-illocutionary-acts-pdf-free.html)

Searle treats relative status as affecting the likely force of an utterance. Lean instead makes authority a binary extra test and keeps eligibility and sincerity fixed. These checks concern proposed acts, independent of subsequent compliance.

**Competing reading**  Requiring uptake can disqualify a directive even when the addressee carries out its content. A hearer may take a command to be a request.

**Original evidence**  [sep-speech-acts](Bibliography.md#sep-speech-acts) · Sections 2.1 and 3.1–3.3 on content, satisfaction and components of force.

**Results checked**  [`Language.SpeechActs.command_iff`](../PhilLib/Language/SpeechActs.lean#L72) [Equivalent](Graph.html#PhilLib.Language.SpeechActs.command_iff) · [`Language.SpeechActs.command_strict`](../PhilLib/Language/SpeechActs.lean#L95) [Strict](Graph.html#PhilLib.Language.SpeechActs.command_strict) · [`Language.SpeechActs.content_insufficient`](../PhilLib/Language/SpeechActs.lean#L104) · [`Language.SpeechActs.directive_independent`](../PhilLib/Language/SpeechActs.lean#L110) [Independent](Graph.html#PhilLib.Language.SpeechActs.directive_independent)

<a id="group-philliblanguagespeechactspromise_iff"></a>

### Promises and sincerity

[PhilLib.Language.SpeechActs](Audit.md#philliblanguagespeechactspromise_iff) · **qualify** · **primary**

[A Classification of Illocutionary Acts, online transcription](https://doi.org/10.1017/S0047404500006837) · John R. Searle · Dimension (3), expressed psychological state, and the discussion of commissives.

[Consulted text](https://pdfcoffee.com/searle-j-a-classification-of-illocutionary-acts-pdf-free.html)

Searle associates assertion with belief and promising with intention. The equation between sincerity tests and the independence of fulfillment are consequences of separating the two attitudes from actual outcomes in Lean.

**Competing reading**  A promise may create an obligation whatever the speaker intends. Testing the undertaking of an obligation instead of sincerity would remove the simple reduction to intention.

**Original evidence**  [sep-speech-acts](Bibliography.md#sep-speech-acts) · Section 3.3, content, preparatory and sincerity conditions.

**Results checked**  [`Language.SpeechActs.promise_iff`](../PhilLib/Language/SpeechActs.lean#L120) [Equivalent](Graph.html#PhilLib.Language.SpeechActs.promise_iff) · [`Language.SpeechActs.promise_independent`](../PhilLib/Language/SpeechActs.lean#L135) [Independent](Graph.html#PhilLib.Language.SpeechActs.promise_independent)

<a id="group-philliblanguagespeechactsbelief_felicity"></a>

### Candidate norms of assertion

[PhilLib.Language.SpeechActs](Audit.md#philliblanguagespeechactsbelief_felicity) · **qualify** · **primary**

[Truth and assertion: rules versus aims](https://semanticsarchive.net/Archive/mI0Zjc2Y/Assertion.pdf) · Neri Marsili · Author manuscript, §1, PDF pp. 1–2, KR, TR, BR and the entailments stated directly below the four candidate rules.

Marsili explicitly compares the candidate rules and assumes knowledge entails belief and truth. This verifies the forward comparison. Lean identifies assertion felicity with belief under a stipulated sincerity test and derives an exact converse criterion from its relevant-alternatives semantics. These additions do not follow from Marsili’s argument.

**Competing reading**  Marsili distinguishes aiming at truth from requiring it as a constitutive rule. A false assertion could miss that aim while satisfying a nonfactive rule. A truth test alone would then fail to settle permissibility.

**Original evidence**  [sep-assertion](Bibliography.md#sep-assertion) · Sections 5.1.2 and 5.1.4 on knowledge, truth and belief norms.

**Results checked**  [`Language.SpeechActs.belief_felicity`](../PhilLib/Language/SpeechActs.lean#L153) [Equivalent](Graph.html#PhilLib.Language.SpeechActs.belief_felicity) · [`Language.SpeechActs.knowledge_implies`](../PhilLib/Language/SpeechActs.lean#L160) [Implies](Graph.html#PhilLib.Language.SpeechActs.knowledge_implies) · [`Language.SpeechActs.norms_iff`](../PhilLib/Language/SpeechActs.lean#L166) [Equivalent](Graph.html#PhilLib.Language.SpeechActs.norms_iff)

<a id="group-philliblanguageimplicaturefewer_alternatives"></a>

### Omission and an opinionated speaker

[PhilLib.Language.Implicature](Audit.md#philliblanguageimplicaturefewer_alternatives) · **correct** · **primary**

[Scalar Implicatures in Complex Sentences](https://semantics.uchicago.edu/kennedy/classes/w14/implicature/readings/sauerland04.pdf) · Uli Sauerland · Page 383, formulas (42)–(43), primary and secondary implicatures.

Sauerland requires consistency of the stronger inference with the assertion and all primary implicatures. Lean’s earlier settled-opinion test concerns one actual state. The alternative model asks whether some admissible state licenses the strengthening. The state semantics demands the assertion at every world in a nonempty state.

**Competing reading**  A speaker can remain uncertain while belief in the negation is consistent with every primary inference. Individual consistency therefore does not establish actual belief.

**Original evidence**  [sep-implicature](Bibliography.md#sep-implicature) · Sections 6 and 8 on quantity, overgeneration and ignorance inferences.

**Results checked**  [`Language.Implicature.fewer_alternatives`](../PhilLib/Language/Implicature.lean#L27) [Implies](Graph.html#PhilLib.Language.Implicature.fewer_alternatives) · [`Language.Implicature.singleton_iff`](../PhilLib/Language/Implicature.lean#L32) [Equivalent](Graph.html#PhilLib.Language.Implicature.singleton_iff) · [`Language.Implicature.strong_weak`](../PhilLib/Language/Implicature.lean#L57) [Implies](Graph.html#PhilLib.Language.Implicature.strong_weak) · [`Language.Implicature.opinionated_iff`](../PhilLib/Language/Implicature.lean#L64) [Equivalent](Graph.html#PhilLib.Language.Implicature.opinionated_iff) · [`Language.Implicature.quantity_iff`](../PhilLib/Language/Implicature.lean#L75) [Equivalent](Graph.html#PhilLib.Language.Implicature.quantity_iff) · [`Language.Implicature.factive_iff`](../PhilLib/Language/Implicature.lean#L87) [Equivalent](Graph.html#PhilLib.Language.Implicature.factive_iff)

**Related comparison**  [`Language.SecondaryImplicature.consistency_iff`](../PhilLib/Language/SecondaryImplicature.lean#L41) [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.consistency_iff) · [Guide](MeaningDepth.md)

<a id="group-philliblanguageimplicaturecompetitors"></a>

### Symmetric stronger alternatives

[PhilLib.Language.Implicature](Audit.md#philliblanguageimplicaturecompetitors) · **correct** · **primary**

[Scalar Implicatures in Complex Sentences](https://semantics.uchicago.edu/kennedy/classes/w14/implicature/readings/sauerland04.pdf) · Uli Sauerland · Pages 383–384, condition (43) and the ordering of primary and secondary inferences.

The hierarchy tests one candidate against the assertion and the entire first layer. A trilemma about simultaneously excluding a symmetric pair does not yet settle which individual enrichments pass. Lean now checks both against the full layer. The state semantics demands the assertion at every world in a nonempty state.

**Competing reading**  With symmetric competitors neither enrichment passes. With three exclusive alternatives each can pass individually although the three negations cannot be believed together.

**Original evidence**  [sep-implicature](Bibliography.md#sep-implicature) · Section 8 on overgeneration and the symmetry problem.

**Results checked**  [`Language.Implicature.competitors`](../PhilLib/Language/Implicature.lean#L134) · [`Language.Implicature.uncertainty`](../PhilLib/Language/Implicature.lean#L143) · [`Language.Implicature.strong_strict`](../PhilLib/Language/Implicature.lean#L156) [Strict](Graph.html#PhilLib.Language.Implicature.strong_strict) · [`Language.Implicature.symmetry_trilemma`](../PhilLib/Language/Implicature.lean#L164) [Trilemma](Graph.html#PhilLib.Language.Implicature.symmetry_trilemma)

**Related comparison**  [`Language.SecondaryImplicature.blocked`](../PhilLib/Language/SecondaryImplicature.lean#L68) [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.blocked) · [Guide](MeaningDepth.md)

<a id="group-philliblanguagecharacterspeaker_constant"></a>

### Object contribution at a context

[PhilLib.Language.Character](Audit.md#philliblanguagecharacterspeaker_constant) · **qualify** · **primary**

[Demonstratives](https://andrewmbailey.com/kap/Kaplan1989D.pdf) · David Kaplan · Principles 1 and 2, PDF p. 12, and Section IV on rigid designation.

Kaplan distinguishes dependence on context from the role of an object in content. Lean treats the speaker as a total function of contexts and fixes the object across circumstances.

**Competing reading**  Contexts without an agent would require existence guards. A rigid descriptive content can preserve denotation without being an object contribution.

**Original evidence**  [sep-indexicals](Bibliography.md#sep-indexicals) · Sections 3.4 and 3.5 on character, direct reference and rigidity.

**Results checked**  [`Language.Character.speaker_constant`](../PhilLib/Language/Character.lean#L47) [Equivalent](Graph.html#PhilLib.Language.Character.speaker_constant) · [`Language.Character.direct_rigid`](../PhilLib/Language/Character.lean#L57) [Implies](Graph.html#PhilLib.Language.Character.direct_rigid)

<a id="group-philliblanguagecharacteractuality_agreement"></a>

### Contingent truth at every use

[PhilLib.Language.Character](Audit.md#philliblanguagecharacteractuality_agreement) · **qualify** · **primary**

[Demonstratives](https://andrewmbailey.com/kap/Kaplan1989D.pdf) · David Kaplan · PDF pp. 19 and 23, context of use and the example involving actually writing now.

Kaplan fixes actuality by context. Lean projects a sentence onto the designated world of each context and compares use-site truth with unrestricted truth in one structure. The strict witness concerns this model.

**Competing reading**  An operator that shifts context as well as circumstance can change which world counts as actual. Agreement at the original use need not survive that shift.

**Original evidence**  [sep-indexicals](Bibliography.md#sep-indexicals) · Sections 3.7 and 3.8 on context truth and contingent validities, especially the actuality biconditional.

**Results checked**  [`Language.Character.actuality_agreement`](../PhilLib/Language/Character.lean#L116) · [`Language.Character.everywhere_atUse`](../PhilLib/Language/Character.lean#L121) [Implies](Graph.html#PhilLib.Language.Character.everywhere_atUse) · [`Language.Character.contingent_atUse`](../PhilLib/Language/Character.lean#L125) [Strict](Graph.html#PhilLib.Language.Character.contingent_atUse)

<a id="group-philliblanguagetransmissionpropagation"></a>

### Borrowing through a finite chain

[PhilLib.Language.Transmission](Audit.md#philliblanguagetransmissionpropagation) · **qualify** · **primary**

[Naming and Necessity, Lectures I–II](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Saul A. Kripke · Lecture II, pp. 96–97, initial baptism and the intention to preserve reference.

Kripke sketches transmission and discusses a borrower’s intention. Lean takes accepted links as assignment-preserving and propagates that equation over finite paths. The graph is supplied in advance.

**Competing reading**  Deliberately adopting a familiar name for a new bearer creates a fresh source. Counting that move as a preserving link yields incorrect propagation.

**Original evidence**  [sep-reference](Bibliography.md#sep-reference) · Section 2.2, Millian Heirs, on dubbing, borrowing and deliberate reuse.

**Results checked**  [`Language.Transmission.propagation`](../PhilLib/Language/Transmission.lean#L45) [Implies](Graph.html#PhilLib.Language.Transmission.propagation)

<a id="group-philliblanguagetransmissiondescriptive_agreement"></a>

### Identification by an associated description

[PhilLib.Language.Transmission](Audit.md#philliblanguagetransmissiondescriptive_agreement) · **qualify** · **primary**

[Naming and Necessity, Lectures I–II](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Saul A. Kripke · Lecture II, pp. 81–84 on limited information and misidentification, pp. 96–97 on transmission.

The relay combines borrowing with a mistaken identifying description. Its positive error is closer to the Gödel–Schmidt case than to the limited information in the Feynman case. The model fixes successful transmission and omits how the error arose.

**Competing reading**  A deferential description may identify whoever the earlier speaker called by this name and agree with transmission even for a badly informed borrower.

**Original evidence**  [sep-reference](Bibliography.md#sep-reference) · Sections 2.1 and 2.2, Descriptivist Theories and Millian Heirs, on identifying information and borrowing.

**Results checked**  [`Language.Transmission.descriptive_agreement`](../PhilLib/Language/Transmission.lean#L97) [Equivalent](Graph.html#PhilLib.Language.Transmission.descriptive_agreement) · [`Language.Transmission.descriptive_conflict`](../PhilLib/Language/Transmission.lean#L111) [Conflict](Graph.html#PhilLib.Language.Transmission.descriptive_conflict) · [`Language.Transmission.mistaken_borrower`](../PhilLib/Language/Transmission.lean#L124) [Conflict](Graph.html#PhilLib.Language.Transmission.mistaken_borrower)

<a id="group-philliblanguageprojectionweak_iff"></a>

### Three projection rules for conjunction

[PhilLib.Language.Projection](Audit.md#philliblanguageprojectionweak_iff) · **correct** · **primary**

[Presupposition and Anaphora](https://pure.uvt.nl/ws/files/759751/presupposition-and-anaphora-book.pdf) · Emiel Krahmer · Chapter 4, §§4.2.2–4.2.3, Definitions 6 and 8, and the conjunction clauses of Facts 9 and 10 on PDF p. 109.

Krahmer gives both the tables and the separate positive and negative translations. The middle rule requires a defined left input and lets a false left input settle the compound. Weak conjunction propagates either gap. Lean treats both third values as missing support and tests both orders on a single pair.

**Competing reading**  An order selected for an entire information state cannot change with the world. Two worlds requiring opposite orders pass the pointwise symmetric test while defeating either uniform choice.

**Original evidence**  [sep-presupposition](Bibliography.md#sep-presupposition) · Sections 2 and 4.2, definitions 3, 4, 9 and 10 on Weak, Strong and Middle Kleene connectives.

**Results checked**  [`Language.Projection.weak_iff`](../PhilLib/Language/Projection.lean#L64) [Equivalent](Graph.html#PhilLib.Language.Projection.weak_iff) · [`Language.Projection.middle_iff`](../PhilLib/Language/Projection.lean#L77) [Equivalent](Graph.html#PhilLib.Language.Projection.middle_iff) · [`Language.Projection.order_independent`](../PhilLib/Language/Projection.lean#L114) [Independent](Graph.html#PhilLib.Language.Projection.order_independent)

**Related comparison**  [`Language.ProjectionOrders.uniform_strict`](../PhilLib/Language/ProjectionOrders.lean#L105) [Strict](Graph.html#PhilLib.Language.ProjectionOrders.uniform_strict) · [Guide](MeaningDepth.md)

<a id="group-philliblanguageprojectioneval_subst"></a>

### Substitution in an ordered fragment

[PhilLib.Language.ProjectionSyntax](Audit.md#philliblanguageprojectioneval_subst) · **qualify** · **primary**

[A Context Principle](https://citeseerx.ist.psu.edu/document?doi=daff6a2c8b5c2ce41b3c5dd69dde565ac8409301&repid=rep1&type=pdf) · Wilfrid Hodges · Indexed manuscript, §1, pp. 3–5, clause (3), Remark 1 and Proposition 2. Page numbers refer to the manuscript.

Hodges defines a Fregean cover by interchangeability in target expressions and proves its compositionality. Lean fixes one valuation, takes positive support as the observed value and allows explicitly marked occurrences in one syntactic category. Identity and negated contexts recover both coordinates. The support calculation is specific to this fragment.

**Competing reading**  Restrict the observable contexts to the unnegated hole. A false atom and a gappy atom then agree on positive support although their negative support differs. Without enough distinguishing contexts the cover can be coarser than semantic equality.

**Original evidence**  [sep-compositionality](Bibliography.md#sep-compositionality) · Section 1.3.1, Substitutional Compositionality, especially the distinction between single and multiple replacements.

**Results checked**  [`Language.Projection.eval_subst`](../PhilLib/Language/ProjectionSyntax.lean#L39) · [`Language.Projection.substitution_iff`](../PhilLib/Language/ProjectionSyntax.lean#L55) [Equivalent](Graph.html#PhilLib.Language.Projection.substitution_iff) · [`Language.Projection.positive_insufficient`](../PhilLib/Language/ProjectionSyntax.lean#L80)

<a id="group-philliblanguageprojectionprojection_iff"></a>

### Local satisfaction and pointwise evaluation

[PhilLib.Language.ProjectionSyntax](Audit.md#philliblanguageprojectionprojection_iff) · **correct** · **primary**

[Presuppositions and Local Contexts](https://www.pgrim.org/panominations/schlenkerpre.pdf) · Philippe Schlenker · PDF pp. 6–7, left-to-right processing and computation of the second conjunct’s local context.

Schlenker motivates restricting the second conjunct to worlds satisfying the first. Lean recursively applies this update without accommodation. The coincidence of licensing and definedness depends on ordered evaluation.

**Competing reading**  A false second input settles symmetric strong conjunction when the first is undefined. Negating this conjunction can turn a previously missing positive answer into truth.

**Original evidence**  [sep-presupposition](Bibliography.md#sep-presupposition) · Section 4.2, definitions 8–10 and discussion of local satisfaction and Peters connectives.

**Results checked**  [`Language.Projection.projection_iff`](../PhilLib/Language/ProjectionSyntax.lean#L105) [Equivalent](Graph.html#PhilLib.Language.Projection.projection_iff)

**Related comparison**  [`Language.ProjectionOrders.negated_strict`](../PhilLib/Language/ProjectionOrders.lean#L124) [Strict](Graph.html#PhilLib.Language.ProjectionOrders.negated_strict) · [Guide](MeaningDepth.md)

<a id="groups-law"></a>

## Law

<a id="group-phillibrecognitionincorporation_iff"></a>

### Validity and incorporation

[PhilLib.Law.Validity](Audit.md#phillibrecognitionincorporation_iff) · **qualify** · **primary**

[Positivism and the Separation of Law and Morals](https://legal-wires.com/content/files/2024/11/Hart.pdf) · H. L. A. Hart · Part I, constitutional moral restrictions and explicit legal provisions, PDF p. 8.

Hart allows contingent incorporation. In the model the qualification test operates only after pedigree, so equality of extensions requires every sourced norm to pass. Conflict with exclusion also requires an actual point of divergence.

**Competing reading**  A convention authorizing an additional source of moral reasons can generate further law. It need not be representable as a filter on a fixed stock of rules.

**Original evidence**  [sep-legal-positivism](Bibliography.md#sep-legal-positivism) · Sections 2–3 on recognition, systemic validity and moral incorporation.

**Results checked**  [`Recognition.incorporation_iff`](../PhilLib/Law/Validity.lean#L30) [Equivalent](Graph.html#PhilLib.Recognition.incorporation_iff) · [`Recognition.exclusion_iff`](../PhilLib/Law/Validity.lean#L36) [Equivalent](Graph.html#PhilLib.Recognition.exclusion_iff) · [`Recognition.pedigree_strict`](../PhilLib/Law/Validity.lean#L42) [Strict](Graph.html#PhilLib.Recognition.pedigree_strict) · [`Recognition.incorporation_conflict`](../PhilLib/Law/Validity.lean#L49) [Conflict](Graph.html#PhilLib.Recognition.incorporation_conflict)

<a id="group-phillibrecognitionauthority_strict"></a>

### Authority under serious injustice

[PhilLib.Law.Validity](Audit.md#phillibrecognitionauthority_strict) · **qualify** · **primary**

[Summa Theologiae, I–II, question 96, article 4](https://www.newadvent.org/summa/2096.htm#article4) · Thomas Aquinas · Response to question 96, article 4, two kinds of unjust laws.

The text separates possible obedience for the avoidance of scandal or disturbance from a bar on compliance. The formal overlap compares the extensions of authority and validity predicates. It supplies no identification of their grounds.

**Competing reading**  Separate systemic membership from binding in conscience. An unjust rule may still be recognized, and a collateral reason to comply need not be a reason supplied by the enactment.

**Original evidence**  [sep-natural-law-theories](Bibliography.md#sep-natural-law-theories) · Sections 1.5.1 and 4 on defeasible obligation and seriously unjust law.

**Results checked**  [`Recognition.authority_strict`](../PhilLib/Law/Validity.lean#L62) [Strict](Graph.html#PhilLib.Recognition.authority_strict) · [`Recognition.unjust_iff`](../PhilLib/Law/Validity.lean#L66) [Equivalent](Graph.html#PhilLib.Recognition.unjust_iff) · [`Recognition.agreement_iff`](../PhilLib/Law/Validity.lean#L74) [Equivalent](Graph.html#PhilLib.Recognition.agreement_iff) · [`Recognition.overlap`](../PhilLib/Law/Validity.lean#L86) [Compatible](Graph.html#PhilLib.Recognition.overlap)

<a id="group-phillibstatutescope_iff"></a>

### Restrictions on plausible readings

[PhilLib.Law.Interpretation](Audit.md#phillibstatutescope_iff) · **qualify** · **primary**

[Riggs v. Palmer, 115 N.Y. 506](https://www.nycourts.gov/reporter/archives/riggs_palmer.htm) · New York Court of Appeals · Earl on purpose, literal language and common-law maxims, compared with Gray’s dissent.

A universal security test over a nonempty pool reverses inclusion. Its converse uses all issues, including membership in the pool. Allowing purpose only to eliminate textual candidates idealizes the interpretive dispute.

**Competing reading**  If a court can introduce an equitable exception absent from every initial candidate, a formerly secure textual answer can fail. If only one outcome matters, different pools can also agree.

**Original evidence**  [sep-legal-interpretation](Bibliography.md#sep-legal-interpretation) · Sections 2.3 and 3, text, intentionalism and purposivism.

**Results checked**  [`Statute.scope_iff`](../PhilLib/Law/Interpretation.lean#L23) [Equivalent](Graph.html#PhilLib.Statute.scope_iff) · [`Statute.complete_iff`](../PhilLib/Law/Interpretation.lean#L29) [Equivalent](Graph.html#PhilLib.Statute.complete_iff) · [`Statute.text_strict`](../PhilLib/Law/Interpretation.lean#L48) [Strict](Graph.html#PhilLib.Statute.text_strict)

<a id="groups-logic"></a>

## Logic

<a id="group-phillibmodallocal_to_global"></a>

### Global premises and necessitation

[PhilLib.Logic.ModalTranslation](Audit.md#phillibmodallocal_to_global) · **retain** · **primary**

[Canonical Rules, January manuscript](https://users.math.cas.cz/~jerabek/papers/canrules.pdf) · Emil Jeřábek · January 2009 manuscript, p. 5, MP and Nec and the distinction between local and global consequence.

Jeřábek admits necessitation in global derivations and excludes it as a local rule. PhilLib also separates semantic consequence at a point from consequence throughout a model with a two-world valuation.

**Competing reading**  If a premise is assumed only at the designated world, a successor may falsify it. Requiring its truth on the entire generated submodel removes this counterexample.

**Original evidence**  [sep-logic-modal](Bibliography.md#sep-logic-modal) · Section 2, the necessitation rule in normal modal logic.

**Results checked**  [`Modal.local_to_global`](../PhilLib/Logic/ModalTranslation.lean#L32) · [`Modal.sound_global`](../PhilLib/Logic/ModalTranslation.lean#L37) · [`Modal.global_nec`](../PhilLib/Logic/ModalTranslation.lean#L42) · [`Modal.local_nec_fails`](../PhilLib/Logic/ModalTranslation.lean#L47)

<a id="group-phillibmodalboundedmaplocal_iff"></a>

### Bounded maps

[PhilLib.Logic.ModalTranslation](Audit.md#phillibmodalboundedmaplocal_iff) · **retain** · **primary**

[The Logic of Logical Necessity, manuscript](https://andrew-bacon.github.io/papers/The%20Logic%20of%20Logical%20Necessity.pdf) · Andrew Bacon and Kit Fine · Manuscript p. 9, Definition 5 and the paragraph immediately following it.

Bacon and Fine impose both edge clauses and explain preservation for formulas built from letters whose truth agrees. Lean treats agreement as a model-map hypothesis and adds global equivalence for maps onto the target.

**Competing reading**  A forward simulation alone can omit an accessible counterexample to necessity. Without coverage even a two-sided map gives no guarantee outside its image.

**Original evidence**  [blackburn-2001](Bibliography.md#blackburn-2001) · Proposition 2.14, invariance at corresponding worlds under bounded morphisms. The whole-model corollary adds surjectivity.

**Results checked**  [`Modal.BoundedMap.local_iff`](../PhilLib/Logic/ModalTranslation.lean#L110) · [`Modal.BoundedMap.global_iff`](../PhilLib/Logic/ModalTranslation.lean#L125)

<a id="group-phillibnecessitate"></a>

### Normal modal semantics

[PhilLib.Logic.Basic](Audit.md#phillibnecessitate) · **retain** · **primary**

[Systematic Verification of the Modal Logic Cube in Isabelle/HOL](https://arxiv.org/pdf/1507.08717) · Christoph Benzmüller, Maximilian Claus and Nik Sultana · Section 2, lifted connectives and validity on PDF pp. 2–3.

The embedding interprets box over a relation and validity at all worlds. Lean derives necessitation, distribution, conjunction preservation and duality from these clauses. No seriality enters.

**Competing reading**  An interpretation by arbitrary sets of neighborhoods can reject intersection closure, invalidating the converse direction of box over conjunction.

**Original evidence**  [sep-logic-modal](Bibliography.md#sep-logic-modal) · §§2 and 6, normal modal logic and possible-world semantics.

**Results checked**  [`necessitate`](../PhilLib/Logic/Basic.lean#L37) · [`box_mp`](../PhilLib/Logic/Basic.lean#L41) · [`box_mono`](../PhilLib/Logic/Basic.lean#L46) · [`box_and`](../PhilLib/Logic/Basic.lean#L51) · [`diamond_dual`](../PhilLib/Logic/Basic.lean#L57)

<a id="group-phillibcounterfactualclosest_nonempty"></a>

### Limits and ties

[PhilLib.Logic.Counterfactual](Audit.md#phillibcounterfactualclosest_nonempty) · **qualify** · **primary**

[Counterfactuals and Comparative Possibility, online transcription](https://doi.org/10.1007/BF00262950) · David Lewis · Pages 420–424, Analyses 1 and 2, ties and the limit assumption.

[Consulted text](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility)

Lewis distinguishes a unique selected world from several equally close ones. Lean uses natural ranks to obtain attainment, then recovers absence of ties by allowing all antecedents and consequents.

**Competing reading**  Restrict statements to propositions that cannot distinguish a tied pair and the conditional disjunction can still hold. Without minima even an untied order need not decide it.

**Original evidence**  [sep-counterfactuals-debates](Bibliography.md#sep-counterfactuals-debates) · §§A.2–A.3, uniqueness, conditional excluded middle and the limit assumption.

**Results checked**  [`Counterfactual.closest_nonempty`](../PhilLib/Logic/Counterfactual.lean#L63) · [`Counterfactual.cem_all_iff_noTies`](../PhilLib/Logic/Counterfactual.lean#L83)

<a id="group-phillibcounterfactualthreeworldsselected"></a>

### Changing the closest alternatives

[PhilLib.Logic.Counterfactual](Audit.md#phillibcounterfactualthreeworldsselected) · **retain** · **primary**

[Counterfactuals and Comparative Possibility, online transcription](https://doi.org/10.1007/BF00262950) · David Lewis · Pages 421–423, the Verdi and Bizet tie, and Section 3, Fallacies, strengthening.

[Consulted text](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility)

The text challenges a single selected world and lists strengthening as invalid. Lean witnesses both failures on one stipulated three-world distance table.

**Competing reading**  Breaking the tie restores decision for every antecedent on that finite order but can still leave a new closest world after strengthening.

**Original evidence**  [sep-counterfactuals](Bibliography.md#sep-counterfactuals) · §3.2, the effect of strengthening the antecedent in Sobel sequences.

**Results checked**  [`Counterfactual.ThreeWorlds.selected`](../PhilLib/Logic/Counterfactual.lean#L108) · [`Counterfactual.ThreeWorlds.not_cem`](../PhilLib/Logic/Counterfactual.lean#L115) · [`Counterfactual.ThreeWorlds.strengthening_fails`](../PhilLib/Logic/Counterfactual.lean#L122)

<a id="group-phillibdeterminesrefl"></a>

### Composing observations

[PhilLib.Logic.Determination](Audit.md#phillibdeterminesrefl) · **qualify** · **primary**

[Concepts of Supervenience, reprinted in Supervenience and Mind](https://www.karenbennett.org/_files/ugd/4d77f7_003603ebd11f421e90c4095c65278c90.pdf) · Jaegwon Kim · Section II, Weak Supervenience, PDF pp. 5–6 in the book reprint.

Kim uses agreement in base properties to constrain agreement in the target properties. Lean puts both profiles on one fixed carrier and proves composition of equality preservation. It does not quantify over possible worlds by default.

**Competing reading**  Within-world agreement allows the dependence function to vary from one world to the next. One joint profile over world-object pairs requires cross-world agreement too.

**Original evidence**  [sep-supervenience](Bibliography.md#sep-supervenience) · §§1 and 3.1, preservation of sameness and the choice of modal scope.

**Results checked**  [`Determines.refl`](../PhilLib/Logic/Determination.lean#L21) · [`Determines.trans`](../PhilLib/Logic/Determination.lean#L24) · [`Determines.post`](../PhilLib/Logic/Determination.lean#L29)

<a id="group-phillibframet_iff"></a>

### Single modal schemata

[PhilLib.Logic.Frames](Audit.md#phillibframet_iff) · **retain** · **primary**

[Systematic Verification of the Modal Logic Cube in Isabelle/HOL](https://arxiv.org/pdf/1507.08717) · Christoph Benzmüller, Maximilian Claus and Nik Sultana · Sections 3.1.1–3.1.5, M, B, D, 4 and 5.

The five Isabelle correspondences use quantification over propositions at every world. Lean takes all predicates on worlds, calls M by the name T and proves the same frame conditions.

**Competing reading**  Testing only a fixed valuation can miss a missing loop. For instance, a universally true letter satisfies its T instance everywhere.

**Original evidence**  [sep-logic-modal](Bibliography.md#sep-logic-modal) · §8, correspondence table for the modal axioms and frame conditions.

**Results checked**  [`Frame.t_iff`](../PhilLib/Logic/Frames.lean#L38) · [`Frame.d_iff`](../PhilLib/Logic/Frames.lean#L43) · [`Frame.b_iff`](../PhilLib/Logic/Frames.lean#L53) · [`Frame.four_iff`](../PhilLib/Logic/Frames.lean#L57) · [`Frame.five_iff`](../PhilLib/Logic/Frames.lean#L61)

<a id="group-phillibinteractionss5_s4"></a>

### Strength of S5 on two points

[PhilLib.Logic.Interactions](Audit.md#phillibinteractionss5_s4) · **retain** · **primary**

[Systematic Verification of the Modal Logic Cube in Isabelle/HOL](https://arxiv.org/pdf/1507.08717) · Christoph Benzmüller, Maximilian Claus and Nik Sultana · Sections 3.3.21 and 3.3.24, S5 over D45 and S4.

The paper verifies both strict comparisons at the level of relations. The Lean statements use a Boolean world type and supply actual frames witnessing each non-converse.

**Competing reading**  Restrict to one world and seriality forces the sole loop. KD45 and S4 then coincide with S5.

**Original evidence**  [sep-logic-modal](Bibliography.md#sep-logic-modal) · §8, modal system relationships and the table of semantic frame conditions.

**Results checked**  [`Interactions.s5_s4`](../PhilLib/Logic/Interactions.lean#L54) [Strict](Graph.html#PhilLib.Interactions.s5_s4) · [`Interactions.s5_kd45`](../PhilLib/Logic/Interactions.lean#L59) [Strict](Graph.html#PhilLib.Interactions.s5_kd45)

<a id="group-phillibinteractionsfitch_collapse"></a>

### Knowability on a shared frame

[PhilLib.Logic.Interactions](Audit.md#phillibinteractionsfitch_collapse) · **correct** · **primary**

[Is Every Truth Knowable? Reply to Williamson](https://bpb-us-w2.wpmucdn.com/u.osu.edu/dist/a/4597/files/2014/07/tennant_ratio2001-1w66fnw.pdf) · Neil Tennant · PDF p. 2, unrestricted knowability and its Cartesian restriction.

Tennant distinguishes two quantifier domains. The original comparison takes every proposition and identifies epistemic with modal access. The new theorem separates those choices and states the closure assumption.

**Competing reading**  A vocabulary that tracks facts but omits observation status can be closed under propositional operations without admitting a Moore conjunction. This illustrates a restriction distinct from Tennant’s consistency test.

**Original evidence**  [sep-fitch-paradox](Bibliography.md#sep-fitch-paradox) · §2, knowability principle (KP) and non-omniscience.

**Results checked**  [`Interactions.fitch_collapse`](../PhilLib/Logic/Interactions.lean#L66) [Equivalent](Graph.html#PhilLib.Interactions.fitch_collapse)

**Related comparison**  [`RestrictedFitch.restricted_strict`](../PhilLib/Logic/RestrictedFitch.lean#L99) [Strict](Graph.html#PhilLib.RestrictedFitch.restricted_strict) · [Guide](MeaningDepth.md)

<a id="group-phillibmanyvaluednoglut_eval"></a>

### Value restrictions and formulas

[PhilLib.Logic.ManyValued](Audit.md#phillibmanyvaluednoglut_eval) · **retain** · **primary**

[K3, Ł3, LP, RM3, A3, FDE, M: How to Make Many-Valued Logics Work for You](https://www.uni-log.org/prize/Canada.pdf) · Allen P. Hazen and Francis Jeffry Pelletier · Sections 3–4, especially the four values and designated set on PDF p. 6.

The matrix includes K3 and LP by restricting admissible values. The Lean induction establishes preservation of the restrictions for the shared negation, conjunction and disjunction syntax.

**Competing reading**  A primitive glut constant would invalidate propagation of consistency from the letters. The same submatrix argument then needs a new closure check.

**Original evidence**  [sep-logic-paraconsistent](Bibliography.md#sep-logic-paraconsistent) · §3.6, relational evaluation and truth preservation for first-degree entailment.

**Results checked**  [`ManyValued.noGlut_eval`](../PhilLib/Logic/ManyValued.lean#L59) · [`ManyValued.noGap_eval`](../PhilLib/Logic/ManyValued.lean#L74) · [`ManyValued.restrict_values`](../PhilLib/Logic/ManyValued.lean#L103) [Implies](Graph.html#PhilLib.ManyValued.restrict_values)

<a id="group-phillibmanyvaluedexplosion_of_noglut"></a>

### Valuation tests for two principles

[PhilLib.Logic.ManyValued](Audit.md#phillibmanyvaluedexplosion_of_noglut) · **retain** · **primary**

[K3, Ł3, LP, RM3, A3, FDE, M: How to Make Many-Valued Logics Work for You](https://www.uni-log.org/prize/Canada.pdf) · Allen P. Hazen and Francis Jeffry Pelletier · Sections 3–4 and PDF p. 15, the separating inference for FDE and M.

The paper identifies the designated glut and undesignated gap and combines them to separate FDE. Lean gives sufficient conditions on all formulas plus concrete two-letter refutations.

**Competing reading**  If contradictions can occur only when every letter is designated, a glut alone no longer provides a false conclusion for an explosion counterexample.

**Original evidence**  [sep-logic-paraconsistent](Bibliography.md#sep-logic-paraconsistent) · §3.6, designation, LP and first-degree entailment.

**Results checked**  [`ManyValued.explosion_of_noGlut`](../PhilLib/Logic/ManyValued.lean#L113) · [`ManyValued.excludedMiddle_of_noGap`](../PhilLib/Logic/ManyValued.lean#L119) · [`ManyValued.glut_refutes_explosion`](../PhilLib/Logic/ManyValued.lean#L130) · [`ManyValued.gap_refutes_excludedMiddle`](../PhilLib/Logic/ManyValued.lean#L141)

<a id="group-phillibmodaleval_propositional"></a>

### Soundness of the Hilbert rules

[PhilLib.Logic.ProofSystem](Audit.md#phillibmodaleval_propositional) · **qualify** · **primary**

[Canonical Rules, January manuscript](https://users.math.cas.cz/~jerabek/papers/canrules.pdf) · Emil Jeřábek · January manuscript, p. 5, language and normal modal rule systems.

Jeřábek specifies implication, bottom, box, tautologies, distribution and two inference rules. Lean proves soundness under global satisfaction of any extra axioms and derives regularity within this calculus.

**Competing reading**  If added assumptions are true only at the current point, unrestricted necessitation breaks the soundness induction. Restricting necessitation to assumption-free proofs changes the calculus.

**Original evidence**  [sep-logic-modal](Bibliography.md#sep-logic-modal) · §2, necessitation and distribution for K, and §6, semantic validity.

**Results checked**  [`Modal.eval_propositional`](../PhilLib/Logic/ProofSystem.lean#L39) · [`Modal.sound`](../PhilLib/Logic/ProofSystem.lean#L55) · [`Modal.regularity`](../PhilLib/Logic/ProofSystem.lean#L67)

<a id="group-phillibmodalvalid_t_iff"></a>

### Refuting derivability of T

[PhilLib.Logic.ProofSystem](Audit.md#phillibmodalvalid_t_iff) · **retain** · **primary**

[Systematic Verification of the Modal Logic Cube in Isabelle/HOL](https://arxiv.org/pdf/1507.08717) · Christoph Benzmüller, Maximilian Claus and Nik Sultana · Sections 3.1.1 and 3.3.8, M and seriality over unrestricted K.

The paper verifies reflexivity for M and strictness of D over K. The Lean argument specializes to one letter on a dead end and excludes the T instance from K by soundness.

**Competing reading**  Imposing reflexivity from the outset validates every T instance. Imposing seriality alone still permits a loopless two-point cycle.

**Original evidence**  [sep-logic-modal](Bibliography.md#sep-logic-modal) · §2, failure of M in K, and §8, the reflexivity correspondence.

**Results checked**  [`Modal.valid_T_iff`](../PhilLib/Logic/ProofSystem.lean#L72) · [`Modal.not_provable_T`](../PhilLib/Logic/ProofSystem.lean#L79)

<a id="group-phillibquantifiedsymmetric_equivalence"></a>

### Symmetric and directed frames

[PhilLib.Logic.Quantified](Audit.md#phillibquantifiedsymmetric_equivalence) · **qualify** · **primary**

[Nested Sequents for Quantified Modal Logics](https://arxiv.org/pdf/2307.08032v3) · Tim S. Lyon and Eugenio Orlandelli · Version 3, PDF pp. 3–4, frame semantics and Table 1, rows B, CBF and BF.

Lyon and Orlandelli match CBF with increasing domains, BF with decreasing domains and B with symmetry. Lean quantifies over all world-indexed predicates on an outer type. Reversal of symmetric edges then equates the two conditions. The separate independence proof uses changing nonempty domains on a directed edge.

**Competing reading**  A constant domain makes both directions valid even on asymmetric frames. The separation needs a genuine change in local quantifier ranges and cannot be inferred from asymmetry alone.

**Original evidence**  [schwarz-modal](Bibliography.md#schwarz-modal) · §10.3, Observation 10.2, the increasing and decreasing domain correspondences.

**Results checked**  [`Quantified.symmetric_equivalence`](../PhilLib/Logic/Quantified.lean#L81) [Equivalent](Graph.html#PhilLib.Quantified.symmetric_equivalence) · [`Quantified.barcan_independent`](../PhilLib/Logic/Quantified.lean#L94) [Independent](Graph.html#PhilLib.Quantified.barcan_independent)

<a id="group-phillibtimefuture_em_equivalent_intersection"></a>

### Historical excluded middle

[PhilLib.Logic.Time](Audit.md#phillibtimefuture_em_equivalent_intersection) · **qualify** · **primary**

[What If, and When? Conditionals, Tense, and Branching Time](https://pure.au.dk/ws/portalfiles/portal/304657717/Rumberg_Lauer_2023_What_If_and_When_Conditionals_Tense_and_Branching_Time.pdf) · Antje Rumberg and Sven Lauer · Section 3.2.1, Peirceanism, Future clause, PDF p. 9 in the Aarhus copy.

Rumberg and Lauer quantify over histories first and allow a different later moment in each. Lean fixes the present and derives a pairwise-intersection criterion for Fp or F(¬p). Its converse test uses the full range of predicates, including membership in a selected future path.

**Competing reading**  Evaluating Fp or ¬Fp along a given history, as in the history-relative setting of Section 3.2.2, requires no shared future node. F(¬p) and ¬Fp differ even on one path with changing truth.

**Original evidence**  [sep-logic-temporal](Bibliography.md#sep-logic-temporal) · §5.2, Peircean F and the schema Fp or F(¬p).

**Results checked**  [`Time.future_em_equivalent_intersection`](../PhilLib/Logic/Time.lean#L184) [Equivalent](Graph.html#PhilLib.Time.future_em_equivalent_intersection)

<a id="group-phillibtimepossible_iff"></a>

### Events on represented histories

[PhilLib.Logic.Time](Audit.md#phillibtimepossible_iff) · **qualify** · **primary**

[Truth After the Fact in Indeterminist Tense Logic](https://web.eecs.umich.edu/~rthomaso/documents/indeterminism/indettns.pdf) · Richmond H. Thomason · March 2007 manuscript, Definition 2.2, clauses 4–5, PDF p. 3.

Thomason evaluates future possibility along a history and historical necessity across histories. Lean fixes the present, assumes a nonempty family and distinguishes an eventual event on each path from a shared occurrence.

**Competing reading**  A branching tree may have a later occurrence on every branch with distinct witnesses. Substituting a common event token for the path-relative eventuality loses that case.

**Original evidence**  [sep-logic-temporal](Bibliography.md#sep-logic-temporal) · §§5.2–5.3, Peircean and Ockhamist interpretations of future assertions.

**Results checked**  [`Time.possible_iff`](../PhilLib/Logic/Time.lean#L204) · [`Time.shared_implies_inevitable`](../PhilLib/Logic/Time.lean#L213) [Implies](Graph.html#PhilLib.Time.shared_implies_inevitable) · [`Time.inevitable_implies_possible`](../PhilLib/Logic/Time.lean#L217) [Implies](Graph.html#PhilLib.Time.inevitable_implies_possible) · [`Time.unsettled_iff`](../PhilLib/Logic/Time.lean#L222) · [`Time.history_excluded_middle`](../PhilLib/Logic/Time.lean#L237)

<a id="group-phillibtimedeterminacy_equivalent_collapse"></a>

### Linearity and agreement

[PhilLib.Logic.Time](Audit.md#phillibtimedeterminacy_equivalent_collapse) · **qualify** · **primary**

[Truth After the Fact in Indeterminist Tense Logic](https://web.eecs.umich.edu/~rthomaso/documents/indeterminism/indettns.pdf) · Richmond H. Thomason · Definition 2.1 and Definition 2.2, clause 1, PDF pp. 2–3.

Thomason uses maximal histories and moment-relative atomic truth. Lean abstracts the future cone as a covering family of maximal chains and proves collapse with every node predicate available. It need not include all mathematically possible chains.

**Competing reading**  Admit only events invariant under an exchange of branches and distinct histories may agree on every available test. Determinacy would no longer force linearity.

**Original evidence**  [sep-branching-time](Bibliography.md#sep-branching-time) · §2.1, maximal histories and bundles covering the moments of a tree.

**Results checked**  [`Time.determinacy_equivalent_collapse`](../PhilLib/Logic/Time.lean#L241) [Equivalent](Graph.html#PhilLib.Time.determinacy_equivalent_collapse) · [`Time.determinacy_equivalent_agreement`](../PhilLib/Logic/Time.lean#L254) [Equivalent](Graph.html#PhilLib.Time.determinacy_equivalent_agreement) · [`Time.all_nodes_of_linear`](../PhilLib/Logic/Time.lean#L264) · [`Time.linear_equivalent_determinate`](../PhilLib/Logic/Time.lean#L268) [Equivalent](Graph.html#PhilLib.Time.linear_equivalent_determinate) · [`Time.linear_equivalent_shared`](../PhilLib/Logic/Time.lean#L282) [Equivalent](Graph.html#PhilLib.Time.linear_equivalent_shared)

<a id="group-phillibrelevancenormal_iff"></a>

### The normal site and the Routley star

[PhilLib.Logic.Relevance](Audit.md#phillibrelevancenormal_iff) · **retain** · **primary**

[Simplified Semantics for Relevant Logics (and Some of Their Rivals)](https://consequently.org/papers/simpsem.pdf) · Greg Restall · Page 484, base-world diagonal, and Section 6.1, involution for B.

Restall uses diagonal access at one point and complementary truth at the starred site for negation. Those clauses yield the Lean identity, detachment, double negation and contraposition results at the specified level.

**Competing reading**  A non-involutive star, as permitted before the extra B constraint, can break double negation. An arbitrary site need not validate base-point detachment.

**Original evidence**  [berto-jago-2019](Bibliography.md#berto-jago-2019) · Chapter 6, pp. 127–128, normality and the semantic clauses.

**Results checked**  [`Relevance.normal_iff`](../PhilLib/Logic/Relevance.lean#L47) · [`Relevance.identity`](../PhilLib/Logic/Relevance.lean#L54) · [`Relevance.detach`](../PhilLib/Logic/Relevance.lean#L58) · [`Relevance.double_neg`](../PhilLib/Logic/Relevance.lean#L63) [Equivalent](Graph.html#PhilLib.Relevance.double_neg) · [`Relevance.contraposition`](../PhilLib/Logic/Relevance.lean#L69) [Equivalent](Graph.html#PhilLib.Relevance.contraposition)

<a id="group-phillibrelevancetwin_pattern"></a>

### When variables must be shared

[PhilLib.Logic.Relevance](Audit.md#phillibrelevancetwin_pattern) · **qualify** · **primary**

[Relevant Deontic Logic Reconsidered](https://doi.org/10.1007/s10849-026-09477-9) · Shawn Standefer · Section 3, Definition 3.1 and the paragraph before Definition 3.2, PDF pp. 3–4.

[Consulted text](https://link.springer.com/content/pdf/10.1007/s10849-026-09477-9.pdf)

Additional text · [Simplified Semantics for Relevant Logics (and Some of Their Rivals)](Bibliography.md#restall-1993)

The cited discussion explicitly applies variable sharing to B. The Lean proof uses Restall’s simplified semantics (p. 484 and §6.1), two non-normal sites and a constant-free language. It also separates sharing from validity.

**Competing reading**  Admit an everywhere true constant as consequent and a valid implication may lack any shared propositional letter. Shared vocabulary would then need a qualified formulation.

**Original evidence**  [sep-logic-relevance](Bibliography.md#sep-logic-relevance) · Introduction on variable sharing and sections 1–2 on the ternary relation and negation.

**Results checked**  [`Relevance.twin_pattern`](../PhilLib/Logic/Relevance.lean#L105) · [`Relevance.variable_sharing`](../PhilLib/Logic/Relevance.lean#L135) [Implies](Graph.html#PhilLib.Relevance.variable_sharing) · [`Relevance.sharing_strict`](../PhilLib/Logic/Relevance.lean#L163) [Strict](Graph.html#PhilLib.Relevance.sharing_strict)

<a id="group-phillibmanyvaluedlocal_detach"></a>

### When material detachment reintroduces explosion

[PhilLib.Logic.Paraconsistency](Audit.md#phillibmanyvaluedlocal_detach) · **qualify** · **primary**

[In Contradiction: A Study of the Transconsistent, second edition](https://eclass.uoa.gr/modules/document/file.php/PHILOSOPHY1048/Graham%20Priest%20-%20In%20Contradiction_%20A%20Study%20of%20the%20Transconsistent%20.pdf) · Graham Priest · Second edition, Section 6.1, PDF p. 106, with the reference to Section 5.2, Fact 3.

Priest diagnoses failure of detachment for negation-disjunction implication. The equivalence with explosion and disjunctive syllogism is a Lean classification over four value policies. It does not follow from the definition of paraconsistency.

**Competing reading**  A conditional that returns the consequent on a designated antecedent and truth otherwise detaches even in LP. Local consistency is then unnecessary.

**Original evidence**  [sep-logic-paraconsistent](Bibliography.md#sep-logic-paraconsistent) · Sections 1, 3.6 and 3.7 on explosion, LP and relevant conditionals.

**Results checked**  [`ManyValued.local_detach`](../PhilLib/Logic/Paraconsistency.lean#L33) · [`ManyValued.detaches_iff`](../PhilLib/Logic/Paraconsistency.lean#L39) [Equivalent](Graph.html#PhilLib.ManyValued.detaches_iff) · [`ManyValued.syllogism_iff`](../PhilLib/Logic/Paraconsistency.lean#L55) [Equivalent](Graph.html#PhilLib.ManyValued.syllogism_iff) · [`ManyValued.paraconsistent_iff`](../PhilLib/Logic/Paraconsistency.lean#L71) [Equivalent](Graph.html#PhilLib.ManyValued.paraconsistent_iff) · [`ManyValued.detachment_conflict`](../PhilLib/Logic/Paraconsistency.lean#L85) [Conflict](Graph.html#PhilLib.ManyValued.detachment_conflict)

<a id="group-phillibrelevancesigned_truth"></a>

### First-degree correspondence

[PhilLib.Logic.Paraconsistency](Audit.md#phillibrelevancesigned_truth) · **qualify** · **primary**

[Universal Necessity and Deep Classicality](https://shawn-standefer.github.io/pdfs/classicality.pdf) · Shawn Standefer and Rohan French · Author PDF pp. 5–6, Definitions 9–10, star frames, verification and first-degree validity.

The authors use involutive star, evaluate negation by failure at the starred point and test an outer implication by truth preservation at all sites. Lean omits the universal modality, identifies negative support with failure at the twin, and derives the two-site realization and the one-premise FDE equivalence.

**Competing reading**  With nested relevant implications, evaluation away from the designated point depends on a ternary relation. The two signs of each atom at a paired site no longer determine all formula values.

**Original evidence**  [berto-jago-2019](Bibliography.md#berto-jago-2019) · Chapter 6, pp. 128–129, comparison of star and four-valued readings.

**Results checked**  [`Relevance.signed_truth`](../PhilLib/Logic/Paraconsistency.lean#L157) · [`Relevance.realizes`](../PhilLib/Logic/Paraconsistency.lean#L178) · [`Relevance.first_degree`](../PhilLib/Logic/Paraconsistency.lean#L187) [Equivalent](Graph.html#PhilLib.Relevance.first_degree)

<a id="group-phillibckprop_eval"></a>

### Rules for both argument positions

[PhilLib.Logic.ConditionalCalculus](Audit.md#phillibckprop_eval) · **retain** · **primary**

[A Sequent Calculus and a Theorem Prover for Standard Conditional Logics](https://arxiv.org/pdf/cs/0407064) · Nicola Olivetti, Gian Luca Pozzato and Camilla B. Schwind · Section 2, pp. 4–5, selection-function semantics and rules RCEA and RCK.

The authors state RCK using a conjunction and RCEA using antecedent equivalence. The indexed Lean calculus curries the finite premise list, including the empty case. The proof gives soundness for extra axioms valid throughout the interpretation, without transferring the completeness result for the separate sequent calculus.

**Competing reading**  A syntax-sensitive selector might distinguish equivalent antecedents, preventing replacement by RCEA. Requiring pointwise replacement alone would not recover the same theorem.

**Original evidence**  [herzig-1996](Bibliography.md#herzig-1996) · Sections 3.1 and 3.2.1, RCEA, RCK and the relation indexed by the antecedent extension.

**Results checked**  [`CK.prop_eval`](../PhilLib/Logic/ConditionalCalculus.lean#L55) · [`CK.chain_iff`](../PhilLib/Logic/ConditionalCalculus.lean#L62) · [`CK.sound`](../PhilLib/Logic/ConditionalCalculus.lean#L81) · [`CK.necessitate`](../PhilLib/Logic/ConditionalCalculus.lean#L101) · [`CK.consequent`](../PhilLib/Logic/ConditionalCalculus.lean#L105) · [`CK.distribution`](../PhilLib/Logic/ConditionalCalculus.lean#L110)

<a id="group-phillibtenseconverse_iff"></a>

### Two directions of tense

[PhilLib.Logic.Tense](Audit.md#phillibtenseconverse_iff) · **qualify** · **primary**

[On Logics with Coimplication](https://cgi.csc.liv.ac.uk/~frank/publ/paper8.pdf) · Frank Wolter · Section 6, page 15, S4.t and the definition of a tense frame.

Wolter uses both tense interactions and a preorder with its converse. Lean separates the interaction requirements from transitivity and reflexivity and proves the converse relation condition on arbitrary frames. The terminal countermodel is an additional result.

**Competing reading**  A future seriality axiom excludes the final point. Conversely, dropping one interaction permits extra edges in one direction.

**Original evidence**  [sep-logic-temporal](Bibliography.md#sep-logic-temporal) · Sections 3.1, 3.2 and 3.5, tense operators and the Kt axioms.

**Results checked**  [`Tense.converse_iff`](../PhilLib/Logic/Tense.lean#L36) [Equivalent](Graph.html#PhilLib.Tense.converse_iff) · [`Tense.sometime_iff`](../PhilLib/Logic/Tense.lean#L79) [Equivalent](Graph.html#PhilLib.Tense.sometime_iff) · [`Tense.skeleton`](../PhilLib/Logic/Tense.lean#L99) · [`Tense.sound`](../PhilLib/Logic/Tense.lean#L106) · [`Tense.end_counterexample`](../PhilLib/Logic/Tense.lean#L117)

<a id="group-phillibtensecollapse_iff"></a>

### Iterating future possibility

[PhilLib.Logic.Tense](Audit.md#phillibtensecollapse_iff) · **qualify** · **primary**

[Completeness by Construction for Tense Logics of Linear Time](https://festschriften.illc.uva.nl/D65/verbrugge.pdf) · Dick de Jongh, Frank Veltman and Rineke Verbrugge · ILLC Festschrift version, Section 2, p. 2, Lin axiom 4, the Q density axiom and the definition of F by duality.

The paper gives the two box directions for transitivity and density in systems for linear time. Lean uses their classical diamond duals and shows that each direction characterizes its frame condition over all predicates, even without global linearity or seriality.

**Competing reading**  An irreflexive order requires a genuinely intermediate instant for density. Allowing loops can make expansion hold by taking an endpoint itself, even when there is no distinct point between the endpoints.

**Original evidence**  [sep-logic-temporal](Bibliography.md#sep-logic-temporal) · Sections 2.1 and 3.6 on frame conditions and tense schemata.

**Results checked**  [`Tense.collapse_iff`](../PhilLib/Logic/Tense.lean#L130) [Equivalent](Graph.html#PhilLib.Tense.collapse_iff) · [`Tense.expansion_iff`](../PhilLib/Logic/Tense.lean#L139) [Equivalent](Graph.html#PhilLib.Tense.expansion_iff)

<a id="group-phillibtenselin_iff"></a>

### Forward and backward linearity

[PhilLib.Logic.Tense](Audit.md#phillibtenselin_iff) · **qualify** · **primary**

[Completeness by Construction for Tense Logics of Linear Time](https://festschriften.illc.uva.nl/D65/verbrugge.pdf) · Dick de Jongh, Frank Veltman and Rineke Verbrugge · ILLC Festschrift version, Section 2, p. 2, Lin schemata 5(a) and 5(b).

The authors propagate a possible future to every successor as a past, present or future occurrence, with a dual past schema. Using converse time relations, Lean restates 5(a) as a condition on points sharing a predecessor. It then separates the two requirements on finite orders outside the paper’s linear class.

**Competing reading**  A tree can fork into incomparable futures while each past remains linearly ordered. Allowing distinct branches to merge also permits the reversed separation. The past condition is already assumed in the library’s history cones.

**Original evidence**  [sep-logic-temporal](Bibliography.md#sep-logic-temporal) · Section 3.6, LIN-F and LIN-P.

**Results checked**  [`Tense.lin_iff`](../PhilLib/Logic/Tense.lean#L159) [Equivalent](Graph.html#PhilLib.Tense.lin_iff) · [`Tense.cone_past`](../PhilLib/Logic/Tense.lean#L172) · [`Tense.linearities`](../PhilLib/Logic/Tense.lean#L185) [Independent](Graph.html#PhilLib.Tense.linearities)

<a id="group-phillibltlprior_eventually"></a>

### Strict and inclusive futures

[PhilLib.Logic.LinearTime](Audit.md#phillibltlprior_eventually) · **retain** · **primary**

[Linear Temporal Logic and Linear Dynamic Logic on Finite Traces](https://www.cs.rice.edu/~vardi/papers/ijcai13.pdf) · Giuseppe De Giacomo and Moshe Y. Vardi · Section 2, PDF p. 2, finite-trace semantics of next and until.

The finite-trace clauses make eventuality inclusive and next dependent on a live successor. Lean derives the bridge to strict tense possibility on discrete horizons, also treating infinite traces.

**Competing reading**  Weak next is true at a terminal instant even when strict futurity is false. On dense orders there need not be a next step.

**Original evidence**  [sep-logic-temporal](Bibliography.md#sep-logic-temporal) · Sections 3.2 and 4.3, Prior tense semantics and LTL over natural time.

**Results checked**  [`LTL.prior_eventually`](../PhilLib/Logic/LinearTime.lean#L176) · [`LTL.strict_future`](../PhilLib/Logic/LinearTime.lean#L188) [Equivalent](Graph.html#PhilLib.LTL.strict_future)

<a id="group-phillibfoall_iff"></a>

### Quantifier ranges and open assignments

[PhilLib.Logic.FirstOrder](Audit.md#phillibfoall_iff) · **qualify** · **primary**

[The Semantics of Modal Predicate Logic I. Counterpart-Frames](https://www.inf.unibz.it/~okutz/resources/counterparts_2000.pdf) · Marcus Kracht and Oliver Kutz · Section 2, discussion immediately after Definition 2.2, linked PDF p. 6.

Kracht and Kutz restrict the classical quantifiers by an existence predicate. The Lean range E plays this role on a single structure. The pointwise universal follows from excluding a counterexample by classical double-negation elimination. No modal transport is required.

**Competing reading**  An empty range makes every universal vacuously true. A constructive reading of negated existence also need not yield the pointwise universal.

**Original evidence**  [sep-logic-classical](Bibliography.md#sep-logic-classical) · Sections 2 and 4 on expressions, interpretations and assignments.

**Results checked**  [`FO.all_iff`](../PhilLib/Logic/FirstOrder.lean#L70)

<a id="group-phillibfofreeconsistent_atom"></a>

### Three policies on one syntax

[PhilLib.Logic.Free](Audit.md#phillibfofreeconsistent_atom) · **qualify** · **primary**

[A More Unified Approach to Free Logics](https://link.springer.com/content/pdf/10.1007/s10992-020-09564-7.pdf) · Edi Pavlović and Norbert Gratzl · PDF pp. 1–2, treatments of nondenoting names and the caveat concerning neutral logic.

The article distinguishes positive and negative treatments and sets the neutral case aside. Lean additionally gives every term a total outer value, chooses strong three-valued operations for gaps and proves agreement on full ranges.

**Competing reading**  With partial term evaluation a function application may be undefined even when every outer object exists. Full range alone would then be insufficient.

**Original evidence**  [sep-logic-free](Bibliography.md#sep-logic-free) · Sections 2.1, 2.3 and 2.5, especially Definition 19.

**Results checked**  [`FO.Free.consistent_atom`](../PhilLib/Logic/Free.lean#L44) · [`FO.Free.consistent`](../PhilLib/Logic/Free.lean#L50) · [`FO.Free.positive_iff`](../PhilLib/Logic/Free.lean#L62) · [`FO.Free.total_agreement`](../PhilLib/Logic/Free.lean#L79)

<a id="group-phillibfofreenegative_identity"></a>

### Testing a name by self-identity

[PhilLib.Logic.Free](Audit.md#phillibfofreenegative_identity) · **qualify** · **primary**

[Abstraction, Truth, and Free Logic, advance online edition](https://eprints.whiterose.ac.uk/id/eprint/217947/1/pq.%20Abstraction%2C%20truth%2C%20and%20free%20logic%20.pdf) · Bahram Assadian · Section II, PDF pp. 5–7, the taxonomy of empty terms and self-identity.

Assadian contrasts affirmative empty self-identities in a positive semantics with falsity and lack of value in negative and neutral semantics. Lean realizes these choices by outer identity and strict inner membership.

**Competing reading**  A different positive semantics may allow some empty atoms to be true without giving every term a denotation outside the range. The taxonomy alone does not fix an identity policy.

**Original evidence**  [sep-logic-free](Bibliography.md#sep-logic-free) · Sections 2.1, 2.3 and 2.5 on the interpretation of empty terms.

**Results checked**  [`FO.Free.negative_identity`](../PhilLib/Logic/Free.lean#L90) [Equivalent](Graph.html#PhilLib.FO.Free.negative_identity) · [`FO.Free.neutral_identity`](../PhilLib/Logic/Free.lean#L96) [Equivalent](Graph.html#PhilLib.FO.Free.neutral_identity) · [`FO.Free.empty_name`](../PhilLib/Logic/Free.lean#L102)

<a id="group-phillibipcpersistence"></a>

### Persistence and double negation

[PhilLib.Logic.Intuitionistic](Audit.md#phillibipcpersistence) · **qualify** · **primary**

[Generalizations of the Weak Law of the Excluded Middle](https://www.math.ru.nl/~terwijn/publications/wlem.pdf) · Andrea Sorbi and Sebastiaan A. Terwijn · Section 2, PDF p. 2, persistent valuations and the clauses for implication and negation.

Sorbi and Terwijn use hereditary valuations and test negation throughout an upper cone. Lean allows preorders and uses classical reasoning to convert failure of persistent refutation into a later witness.

**Competing reading**  Arbitrary point assignments break persistence at letters. A constructive metalogic would complicate the extraction of a later witness to justify density.

**Original evidence**  [sep-logic-intuitionistic](Bibliography.md#sep-logic-intuitionistic) · Section 5.1 on forcing and monotonicity.

**Results checked**  [`IPC.persistence`](../PhilLib/Logic/Intuitionistic.lean#L46) · [`IPC.dense_iff`](../PhilLib/Logic/Intuitionistic.lean#L57) · [`IPC.double_em`](../PhilLib/Logic/Intuitionistic.lean#L93)

<a id="group-phillibipcprelinearity_iff"></a>

### Intermediate frame conditions

[PhilLib.Logic.Intuitionistic](Audit.md#phillibipcprelinearity_iff) · **qualify** · **primary**

[A Note on Gödel-Dummet Logic LC](https://czasopisma.uni.lodz.pl/bulletin/article/download/10010/9719) · Gemma Robles and José M. Méndez · pp. 325 and 333–334, the two-formula case of the cyclic schema. For the KC axiom see Jankov (1968), §1, p. 997, indexed excerpt.

Additional text · [The Calculus of the Weak Law of Excluded Middle](Bibliography.md#jankov-1968)

The two-formula schema is prelinearity. Jankov adds weak excluded middle to intuitionistic logic. The proofs here derive local comparability and directedness for those schemata on arbitrary preorders. They also show that excluded middle implies prelinearity and that prelinearity implies weak excluded middle.

**Competing reading**  On finite rooted partial orders directedness yields a largest point. An infinite ascending chain remains directed without such a point.

**Original evidence**  [sep-logic-intuitionistic](Bibliography.md#sep-logic-intuitionistic) · Section 6.1 on Gödel–Dummett and Jankov schemata.

**Results checked**  [`IPC.prelinearity_iff`](../PhilLib/Logic/Intuitionistic.lean#L120) [Equivalent](Graph.html#PhilLib.IPC.prelinearity_iff) · [`IPC.weak_iff`](../PhilLib/Logic/Intuitionistic.lean#L139) [Equivalent](Graph.html#PhilLib.IPC.weak_iff) · [`IPC.em_linear`](../PhilLib/Logic/Intuitionistic.lean#L158) [Implies](Graph.html#PhilLib.IPC.em_linear) · [`IPC.linear_weak`](../PhilLib/Logic/Intuitionistic.lean#L163) [Implies](Graph.html#PhilLib.IPC.linear_weak)

<a id="group-phillibipcinterior_atom"></a>

### Modal interpretation of implication

[PhilLib.Logic.Goedel](Audit.md#phillibipcinterior_atom) · **qualify** · **primary**

[Polyatomic Logics and Generalized Blok–Esakia Theory](https://pure.uva.nl/ws/files/310368946/exad043.pdf) · Rodrigo Nicolau Almeida · Definition 4.10 and Example 4.11, PDF p. 25, the GMT selector.

Almeida uses box as the idempotent selector for the translation into S4. Lean supplies a relational truth lemma using the induced persistent valuation and derives box stability of translated formulas.

**Competing reading**  Leaving letters unboxed allows truth to disappear at accessible extensions. Stability then fails already for an atom unless persistence is imposed separately.

**Original evidence**  [schurz-2021](Bibliography.md#schurz-2021) · Section 3.2, translation (12).

**Results checked**  [`IPC.interior_atom`](../PhilLib/Logic/Goedel.lean#L40) · [`IPC.goedel_truth`](../PhilLib/Logic/Goedel.lean#L51) · [`IPC.stable`](../PhilLib/Logic/Goedel.lean#L67) [Equivalent](Graph.html#PhilLib.IPC.stable)

<a id="group-phillibmodalpossible_iff"></a>

### Testing a schema with one letter

[PhilLib.Logic.ModalSystems](Audit.md#phillibmodalpossible_iff) · **retain** · **primary**

[Systematic Verification of the Modal Logic Cube in Isabelle/HOL](https://arxiv.org/pdf/1507.08717) · Christoph Benzmüller, Maximilian Claus and Nik Sultana · Sections 3.1.1–3.1.5, axioms M, B, D, 4 and 5.

The paper quantifies over propositions directly. Arbitrary assignments to one letter realize each such test in the object language. The direction from frame conditions to arbitrary instances uses their interpreted truth sets.

**Competing reading**  A vocabulary without letters may fail to express the separating sets used in the converse. The theorem requests an actual letter.

**Original evidence**  [sep-logic-modal](Bibliography.md#sep-logic-modal) · Sections 7–8, chart of modal axioms and frame conditions.

**Results checked**  [`Modal.possible_iff`](../PhilLib/Logic/ModalSystems.lean#L22) · [`Modal.instance_sound`](../PhilLib/Logic/ModalSystems.lean#L47) · [`Modal.atom_correspondence`](../PhilLib/Logic/ModalSystems.lean#L60) [Equivalent](Graph.html#PhilLib.Modal.atom_correspondence)

<a id="group-phillibmodalk_kd"></a>

### Strict extensions and independent theorem sets

[PhilLib.Logic.ModalSystems](Audit.md#phillibmodalk_kd) · **qualify** · **primary**

[Systematic Verification of the Modal Logic Cube in Isabelle/HOL](https://arxiv.org/pdf/1507.08717) · Christoph Benzmüller, Maximilian Claus and Nik Sultana · Section 3.3, especially 3.3.8, 3.3.21 and 3.3.24 on D, S5, D45 and S4.

The authors verify proper inclusions by frame arguments. Lean compares derivability by embedding proofs and separating with invalid instances. The four S4 and KD45 witnesses concern formula membership.

**Competing reading**  Comparing frame classes reverses theorem inclusion. Jointly satisfying the frame constraints remains possible even though neither theorem set includes the other.

**Original evidence**  [sep-logic-modal](Bibliography.md#sep-logic-modal) · Sections 7–8 on extensions of K and the inclusion map.

**Results checked**  [`Modal.k_kd`](../PhilLib/Logic/ModalSystems.lean#L174) [Strict](Graph.html#PhilLib.Modal.k_kd) · [`Modal.kd_kt`](../PhilLib/Logic/ModalSystems.lean#L185) [Strict](Graph.html#PhilLib.Modal.kd_kt) · [`Modal.kt_s4`](../PhilLib/Logic/ModalSystems.lean#L195) [Strict](Graph.html#PhilLib.Modal.kt_s4) · [`Modal.systems_independent`](../PhilLib/Logic/ModalSystems.lean#L208) [Independent](Graph.html#PhilLib.Modal.systems_independent) · [`Modal.s4_s5`](../PhilLib/Logic/ModalSystems.lean#L219) [Strict](Graph.html#PhilLib.Modal.s4_s5) · [`Modal.kd45_s5`](../PhilLib/Logic/ModalSystems.lean#L227) [Strict](Graph.html#PhilLib.Modal.kd45_s5)

<a id="group-phillibclosenesslimit_iff"></a>

### Attainment and rank semantics

[PhilLib.Logic.Limit](Audit.md#phillibclosenesslimit_iff) · **retain** · **primary**

[Counterfactuals and Comparative Possibility, online transcription](https://doi.org/10.1007/BF00262950) · David Lewis · Pages 424–425, the seven-foot example and Analysis 3, and p. 428 on the smallest antecedent-permitting sphere.

[Consulted text](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility)

Lewis permits antecedent worlds to approach without a closest instance. Lean isolates attainment for one antecedent and proves it governs agreement on every consequent. Natural rankings instantiate an attained special case.

**Competing reading**  Testing only universally true consequents conceals unattained minima. Falsity supplies the decisive test for the converse.

**Original evidence**  [sep-counterfactuals-debates](Bibliography.md#sep-counterfactuals-debates) · Section A.3 on the limit assumption.

**Results checked**  [`Closeness.limit_iff`](../PhilLib/Logic/Limit.lean#L65) [Equivalent](Graph.html#PhilLib.Closeness.limit_iff) · [`Closeness.ranked`](../PhilLib/Logic/Limit.lean#L88) [Equivalent](Graph.html#PhilLib.Closeness.ranked)

<a id="group-phillibclosenessno_ties"></a>

### No ties without conditional excluded middle

[PhilLib.Logic.Limit](Audit.md#phillibclosenessno_ties) · **retain** · **primary**

[Counterfactuals and Comparative Possibility, online transcription](https://doi.org/10.1007/BF00262950) · David Lewis · Pages 421–425, ties in the musical example and rejection of the limit assumption.

[Consulted text](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility)

Lewis separates uniqueness from attainment. The alternating even and odd changes are a Lean example witnessing failure of conditional excluded middle without distance ties. That example is internal.

**Competing reading**  Requiring a minimum whenever the antecedent is realized restores decision on tie-free orders. A selector choosing an arbitrary nonminimum would change the truth clause instead.

**Original evidence**  [sep-counterfactuals-debates](Bibliography.md#sep-counterfactuals-debates) · Sections A.2 and A.3, uniqueness and attainment.

**Results checked**  [`Closeness.no_ties`](../PhilLib/Logic/Limit.lean#L139) · [`Closeness.alternating`](../PhilLib/Logic/Limit.lean#L144) [Separates](Graph.html#PhilLib.Closeness.alternating)

<a id="groups-metaethics"></a>

## Metaethics

<a id="group-phillibmoralclaimserror_iff"></a>

### Success or systematic error

[PhilLib.Metaethics.Realism](Audit.md#phillibmoralclaimserror_iff) · **qualify** · **primary**

[Ethics: Inventing Right and Wrong](https://spot.colorado.edu/~heathwoo/readings/mackie.pdf) · J. L. Mackie · Chapter 1, error theory and the claim to objectivity, linked PDF p. 11.

Mackie links ordinary value judgments to a mistaken claim to objectivity. The partition concerns only belief-expressive, bivalent positive predications. Minimal success and systematic falsity are mutually exclusive in that domain.

**Competing reading**  A failed presupposition can remove all successful positive verdicts without making every item false. Restrict totality to actuality to recover just the actual-error equivalence.

**Original evidence**  [sep-moral-anti-realism](Bibliography.md#sep-moral-anti-realism) · Sections 1 and 3.2 on the challenge to moral success.

**Results checked**  [`MoralClaims.error_iff`](../PhilLib/Metaethics/Realism.lean#L57) [Equivalent](Graph.html#PhilLib.MoralClaims.error_iff) · [`MoralClaims.partition`](../PhilLib/Metaethics/Realism.lean#L74) [Equivalent](Graph.html#PhilLib.MoralClaims.partition) · [`MoralClaims.error_conflict`](../PhilLib/Metaethics/Realism.lean#L109) [Conflict](Graph.html#PhilLib.MoralClaims.error_conflict) · [`MoralClaims.minimal_strict`](../PhilLib/Metaethics/Realism.lean#L114) [Strict](Graph.html#PhilLib.MoralClaims.minimal_strict)

**Related comparison**  [`MoralClaims.gap_strict`](../PhilLib/Metaethics/Partial.lean#L88) [Strict](Graph.html#PhilLib.MoralClaims.gap_strict) · [Guide](PracticeReview.md)

<a id="group-phillibmoralclaimsinvariant_iff"></a>

### Stance invariance and realist success

[PhilLib.Metaethics.Realism](Audit.md#phillibmoralclaimsinvariant_iff) · **qualify** · **primary**

[Moral Realism](https://r.jordan.im/download/philosophy/railton1986.pdf) · Peter Railton · Discussion of objective interests, Lonnie and the informed standpoint, linked PDF pp. 13–14.

An interest may depend on what an informed version of a person would want. The indexed results factor assessments through a stance-independent verdict function. That test of constraints alone cannot identify the facts that explain the verdict.

**Competing reading**  Treat the preferences of an idealized agent as constitutive of the assessment. Ordinary observers can then vary freely while the verdict remains fixed. Invariance does not exclude response dependence.

**Original evidence**  [sep-moral-realism](Bibliography.md#sep-moral-realism) · Opening discussion of common commitments and section 3 on thought independence.

**Results checked**  [`MoralClaims.invariant_iff`](../PhilLib/Metaethics/Realism.lean#L49) [Equivalent](Graph.html#PhilLib.MoralClaims.invariant_iff) · [`MoralClaims.cognitive_report`](../PhilLib/Metaethics/Realism.lean#L86) · [`MoralClaims.stable`](../PhilLib/Metaethics/Realism.lean#L97) · [`MoralClaims.robust_strict`](../PhilLib/Metaethics/Realism.lean#L101) [Strict](Graph.html#PhilLib.MoralClaims.robust_strict)

<a id="group-phillibmoralclaimscomponents"></a>

### Practical expression and hybrid speech acts

[PhilLib.Metaethics.Realism](Audit.md#phillibmoralclaimscomponents) · **qualify** · **primary**

[Language, Truth and Logic](https://www.daimon.org/lib/ebooks/LTL-Ayer.pdf) · A. J. Ayer · Chapter VI, descriptive and normative uses of ethical terms, linked PDF pp. 66–67.

Ayer contrasts the factual reporting of disapproval with the normative use of an ethical symbol. The pure reading excludes reporting and beliefs throughout the positive stock. Neither the hybrid cells nor the general independence theorem are commitments of Ayer.

**Competing reading**  A hybrid speaker can both convey a belief and express a practical attitude. The conflict with cognition then applies only after adding the exclusivity clause.

**Original evidence**  [sep-moral-cognitivism](Bibliography.md#sep-moral-cognitivism) · Sections 1.1–1.2 and 2.4–2.6 on semantic, psychological and hybrid positions.

**Results checked**  [`MoralClaims.components`](../PhilLib/Metaethics/Realism.lean#L119) [Independent](Graph.html#PhilLib.MoralClaims.components) · [`MoralClaims.pure_conflict`](../PhilLib/Metaethics/Realism.lean#L125) [Conflict](Graph.html#PhilLib.MoralClaims.pure_conflict) · [`MoralClaims.no_verdict`](../PhilLib/Metaethics/Realism.lean#L131) [Separates](Graph.html#PhilLib.MoralClaims.no_verdict)

<a id="group-phillibnormembeddingstates_iff"></a>

### Valid arguments without changing the antecedent

[PhilLib.Metaethics.Embedding](Audit.md#phillibnormembeddingstates_iff) · **qualify** · **primary**

[Assertion](https://phil302ethicaltheory.weebly.com/uploads/1/2/8/7/12874574/geach_-_assertion.pdf) · P. T. Geach · Concluding discussion of the conditional about a bad action and a younger brother.

Detachment must work with an occurrence that has no independent assertoric force. The Lean reduction to classical consequence uses unrestricted factual and normative assignments and singleton states. Geach motivates the test without proposing that product representation.

**Competing reading**  Restrict the admissible combinations of facts and standards. Pointwise detachment survives in the restricted space, while sequents with counterexamples only outside it may become valid.

**Original evidence**  [sep-moral-cognitivism](Bibliography.md#sep-moral-cognitivism) · Sections 2.5 and 4.1 on world-norm pairs and the embedding problem.

**Results checked**  [`NormEmbedding.states_iff`](../PhilLib/Metaethics/Embedding.lean#L37) [Equivalent](Graph.html#PhilLib.NormEmbedding.states_iff) · [`NormEmbedding.realize`](../PhilLib/Metaethics/Embedding.lean#L48) · [`NormEmbedding.consequence_iff`](../PhilLib/Metaethics/Embedding.lean#L55) [Equivalent](Graph.html#PhilLib.NormEmbedding.consequence_iff) · [`NormEmbedding.detach`](../PhilLib/Metaethics/Embedding.lean#L86) [Implies](Graph.html#PhilLib.NormEmbedding.detach) · [`NormEmbedding.unasserted`](../PhilLib/Metaethics/Embedding.lean#L92) [Separates](Graph.html#PhilLib.NormEmbedding.unasserted)

<a id="groups-metaphysics"></a>

## Metaphysics

<a id="group-phillibmereologyproper_strict"></a>

### Atoms as minimal parts

[PhilLib.Metaphysics.Atomism](Audit.md#phillibmereologyproper_strict) · **qualify** · **primary**

[Van Inwagen and the Possibility of Gunk](https://www.tedsider.org/papers/gunk.pdf) · Theodore Sider · Author manuscript pp. 1–2, atom as an object with no proper part.

The definition licenses minimality under proper parthood. Lean adds a partial order and uses well-founded induction to locate an atom below each object. It applies a general descent argument without identifying parthood and grounding.

**Competing reading**  An object may have an atomic part while an infinite sequence of other parts descends within it. Atomicity alone does not justify induction.

**Original evidence**  [sep-mereology](Bibliography.md#sep-mereology) · §§2.1 and 3.4, partial order, simple objects and Atomicity (P.7).

**Results checked**  [`Mereology.proper_strict`](../PhilLib/Metaphysics/Atomism.lean#L32) · [`Mereology.atom_iff_fundamental`](../PhilLib/Metaphysics/Atomism.lean#L40) [Equivalent](Graph.html#PhilLib.Mereology.atom_iff_fundamental) · [`Mereology.atomic_of_wellFounded`](../PhilLib/Metaphysics/Atomism.lean#L47)

<a id="group-phillibmereologygunk_iff_no_atom"></a>

### Local failure of atomism

[PhilLib.Metaphysics.Atomism](Audit.md#phillibmereologygunk_iff_no_atom) · **retain** · **primary**

[Van Inwagen and the Possibility of Gunk](https://www.tedsider.org/papers/gunk.pdf) · Theodore Sider · Manuscript p. 2, definition of atomless gunk and the example of points.

The absence of atomic parts exactly captures Sider’s local test. Lean quantifies over every part, including the whole under reflexivity. One such object negates universal atomism.

**Competing reading**  A single infinite descent may coexist with indivisible parts elsewhere in the object. That weaker notion of divisibility fails to exclude atomic parts.

**Original evidence**  [sep-mereology](Bibliography.md#sep-mereology) · §3.4, distinction between Atomicity (P.7) and Atomlessness (P.8).

**Results checked**  [`Mereology.gunk_iff_no_atom`](../PhilLib/Metaphysics/Atomism.lean#L56) [Equivalent](Graph.html#PhilLib.Mereology.gunk_iff_no_atom) · [`Mereology.not_atomic_iff_gunk`](../PhilLib/Metaphysics/Atomism.lean#L68)

<a id="group-phillibmereologydiscrete"></a>

### Orders with and without atoms

[PhilLib.Metaphysics.Atomism](Audit.md#phillibmereologydiscrete) · **correct** · **primary**

[Van Inwagen and the Possibility of Gunk](https://www.tedsider.org/papers/gunk.pdf) · Theodore Sider · Author manuscript p. 2, the possibility of a world consisting only of gunk.

Sider imagines a world without atoms. The original reverse natural order witnesses atomlessness but has no disjoint proper remainders, so cannot witness the comparison under supplementation.

**Competing reading**  Demand strong supplementation. Binary subdivisions replace the linear chain and permit disjoint parts while preserving atomlessness.

**Original evidence**  [sep-mereology](Bibliography.md#sep-mereology) · §3.4, incompatibility of (P.7) and (P.8).

**Results checked**  [`Mereology.discrete`](../PhilLib/Metaphysics/Atomism.lean#L73) · [`Mereology.atomless_order`](../PhilLib/Metaphysics/Atomism.lean#L83) · [`Mereology.atomism_conflict`](../PhilLib/Metaphysics/Atomism.lean#L90) [Conflict](Graph.html#PhilLib.Mereology.atomism_conflict)

**Related comparison**  [`Mereology.BinaryParts.supplemented_conflict`](../PhilLib/Metaphysics/BinaryParts.lean#L81) [Conflict](Graph.html#PhilLib.Mereology.BinaryParts.supplemented_conflict) · [Guide](OntologyDepth.md)

<a id="group-phillibgroundingasymmetry"></a>

### Foundations under well-foundedness

[PhilLib.Metaphysics.Grounding](Audit.md#phillibgroundingasymmetry) · **retain** · **primary**

[On What Grounds What](https://philosophersannual.org/29articles/schafferonwhat.pdf) · Jonathan Schaffer · P. 376, partial relative grounding and the path condition.

Schaffer explicitly treats relative partial grounding as irreflexive and transitive and adds foundations. Lean derives asymmetry and, with well-foundedness, a fundamental predecessor for each derivative fact.

**Competing reading**  For immediate grounds alone, transitivity can fail. A foundation might lie several steps below the fact without being an immediate ground.

**Original evidence**  [sep-grounding](Bibliography.md#sep-grounding) · §§1.3, 2.3 and 2.4, full versus partial grounds, strict order and well-foundedness.

**Results checked**  [`Grounding.asymmetry`](../PhilLib/Metaphysics/Grounding.lean#L23) · [`Grounding.has_foundation`](../PhilLib/Metaphysics/Grounding.lean#L27)

<a id="group-phillibgroundingregress_strict"></a>

### A regress without a cycle

[PhilLib.Metaphysics.Grounding](Audit.md#phillibgroundingregress_strict) · **retain** · **primary**

[On What Grounds What](https://philosophersannual.org/29articles/schafferonwhat.pdf) · Jonathan Schaffer · P. 376, requirement of a starting point on every grounding path.

The reverse numerical order keeps Schaffer’s strict ordering while deliberately dropping his path condition. It has no fundamental item, and the successor of each number provides another predecessor.

**Competing reading**  An infinitist may accept that precise pattern. A theorist demanding even one fundamental predecessor for each derivative fact must reject it.

**Original evidence**  [sep-grounding](Bibliography.md#sep-grounding) · §2.4, alternative senses of well-foundedness, as context for the regress model.

**Results checked**  [`Grounding.regress_strict`](../PhilLib/Metaphysics/Grounding.lean#L41) · [`Grounding.regress_no_base`](../PhilLib/Metaphysics/Grounding.lean#L45) · [`Grounding.regress_not_wellFounded`](../PhilLib/Metaphysics/Grounding.lean#L49)

<a id="group-phillibidentityleibniz"></a>

### Which profiles determine identity

[PhilLib.Metaphysics.Identity](Audit.md#phillibidentityleibniz) · **retain** · **primary**

[The Identity of Indiscernibles](https://doi.org/10.1093/mind/LXI.242.153) · Max Black · Linked reprint pp. 1–2, opening exchange about identity predicates and which properties count.

[Consulted text](https://rintintin.colorado.edu/~vancecd/phil375/Black.pdf)

Black’s speakers dispute the admissible tests for distinguishing individuals. For a selected family of unary tests, agreement is equality of profiles. The implication from identity is automatic, while its converse requires the profiles to separate objects.

**Competing reading**  Restrict the predicates to invariants under a symmetry. Formerly distinct profiles can become equal, so separation need not survive deleting tests.

**Original evidence**  [sep-identity-indiscernible](Bibliography.md#sep-identity-indiscernible) · §2, formulation and choice of a property restriction.

**Results checked**  [`Identity.leibniz`](../PhilLib/Metaphysics/Identity.lean#L34) · [`Identity.profile_iff`](../PhilLib/Metaphysics/Identity.lean#L42) · [`Identity.pii_equivalent_determination`](../PhilLib/Metaphysics/Identity.lean#L48) [Equivalent](Graph.html#PhilLib.Identity.pii_equivalent_determination) · [`Identity.pii_mono`](../PhilLib/Metaphysics/Identity.lean#L54)

<a id="group-phillibidentitypii_of_thisnesses"></a>

### Separation by thisness

[PhilLib.Metaphysics.Identity](Audit.md#phillibidentitypii_of_thisnesses) · **retain** · **primary**

[The Identity of Indiscernibles](https://doi.org/10.1093/mind/LXI.242.153) · Max Black · Linked reprint p. 1, the first argument using the property of being identical with a.

[Consulted text](https://rintintin.colorado.edu/~vancecd/phil375/Black.pdf)

Speaker A uses a property selecting a single individual, and B objects to its explanatory value. The Lean proof generalizes A’s move to any family containing all selectors and to enrichment by those selectors.

**Competing reading**  Disallow predicates whose application presupposes reference to an individual. The enriched family may then be inadmissible, and qualitative identity remains open.

**Original evidence**  [sep-identity-indiscernible](Bibliography.md#sep-identity-indiscernible) · §2, identity-involving restrictions and the distinction between qualitative and impure properties.

**Results checked**  [`Identity.pii_of_thisnesses`](../PhilLib/Metaphysics/Identity.lean#L65) [Implies](Graph.html#PhilLib.Identity.pii_of_thisnesses) · [`Identity.pii_all`](../PhilLib/Metaphysics/Identity.lean#L69) · [`Identity.pii_enriched`](../PhilLib/Metaphysics/Identity.lean#L73)

<a id="group-phillibmereologyweak_of_strong"></a>

### Recovering parthood from overlap

[PhilLib.Metaphysics.Mereology](Audit.md#phillibmereologyweak_of_strong) · **retain** · **primary**

[Extensionality for Fusions and Pluralities](https://pure.uva.nl/ws/files/65727416/Smid2021_Article_ExtensionalityForFusionsAndPlu.pdf) · Jeroen Smid · P. S4358, MD1–MD3 and MA1–MA4.

Smid’s formal setup combines overlap by common part, a partial order and strong supplementation. Lean derives weak supplementation and characterizes the strong axiom by inclusion of all overlap profiles. No fusion postulate is used.

**Competing reading**  Testing only selected overlaps can lose the disjoint supplement that witnesses noninclusion. The recovery argument needs the full stock of probes.

**Original evidence**  [sep-mereology](Bibliography.md#sep-mereology) · §§3.1–3.2, Supplementation (P.4), Strong Supplementation (P.5) and overlap-based recovery.

**Results checked**  [`Mereology.weak_of_strong`](../PhilLib/Metaphysics/Mereology.lean#L32) · [`Mereology.strong_iff`](../PhilLib/Metaphysics/Mereology.lean#L37)

<a id="group-phillibmereologyextensionality"></a>

### Uniqueness of wholes

[PhilLib.Metaphysics.Mereology](Audit.md#phillibmereologyextensionality) · **retain** · **primary**

[Extensionality for Fusions and Pluralities](https://pure.uva.nl/ws/files/65727416/Smid2021_Article_ExtensionalityForFusionsAndPlu.pdf) · Jeroen Smid · Pp. S4358–S4359, MD4, MA4 and the discussion of extensionality.

MD4 gives the overlap test for fusion. With a partial order and strong supplementation, a fusion is unique if it exists. Lean withholds the existence axiom and supplies a chain violating even weak supplementation.

**Competing reading**  A definition by least upper bound would require an additional argument that the bound has precisely the expected overlaps. Antisymmetry alone already gives uniqueness for that other definition.

**Original evidence**  [sep-mereology](Bibliography.md#sep-mereology) · §§3.2, 4.2 and 4.3, overlap extensionality and definitions of sum.

**Results checked**  [`Mereology.extensionality`](../PhilLib/Metaphysics/Mereology.lean#L61) · [`Mereology.fusion_unique`](../PhilLib/Metaphysics/Mereology.lean#L71) · [`Mereology.order_alone_insufficient`](../PhilLib/Metaphysics/Mereology.lean#L76)

<a id="group-phillibinventoryall_iff"></a>

### Local quantification and nonactual witnesses

[PhilLib.Metaphysics.Actualism](Audit.md#phillibinventoryall_iff) · **qualify** · **primary**

[In Defense of the Simplest Quantified Modal Logic](https://mally.stanford.edu/papers/simple-qml.pdf) · Bernard Linsky and Edward N. Zalta · Linked text pp. 8–9, discussion of two kinds of possibilism and the thesis of actualism.

Linsky and Zalta distinguish the extent of quantification from its ontological reading. Lean assumes local inclusion and support by some world. Testing all predicates detects exact local range, and a broad range exposes every nonlocal possibility.

**Competing reading**  If a nonlocal label denotes a contingently nonconcrete actual individual, novelty of occurrence alone no longer establishes the existence of a merely possible object.

**Original evidence**  [sep-possibilism-actualism](Bibliography.md#sep-possibilism-actualism) · Sections 2.1–2.2 and 4.1.1 on modes of being and the quantified clauses of Kripke interpretations.

**Results checked**  [`Inventory.all_iff`](../PhilLib/Metaphysics/Actualism.lean#L59) [Equivalent](Graph.html#PhilLib.Inventory.all_iff) · [`Inventory.witness_iff`](../PhilLib/Metaphysics/Actualism.lean#L68) [Equivalent](Graph.html#PhilLib.Inventory.witness_iff) · [`Inventory.broad_iff`](../PhilLib/Metaphysics/Actualism.lean#L76) [Equivalent](Graph.html#PhilLib.Inventory.broad_iff)

<a id="group-phillibtemporalontologygrowth"></a>

### The least growing inventory

[PhilLib.Metaphysics.TemporalOntology](Audit.md#phillibtemporalontologygrowth) · **qualify** · **primary**

[Open Future, Supervaluationism and the Growing-Block Theory: A Stage-Theoretical Account](https://pmc.ncbi.nlm.nih.gov/articles/PMC8581605/pdf/) · Roberto Loss · Stage setting, The growing-block theory, GB1 and GB2.

[Consulted text](https://philarchive.org/archive/LOSOFSv1)

For Loss, GB1 requires something new at every stage and GB2 requires persistence. Accumulating the represented occupants along a transitive chronology ensures GB2. This permits a constant stock and leaves GB1 open. The least-inventory result is relative to the given local occupants.

**Competing reading**  Strict growth of reality can consist in acquiring new times even if every time has exactly the same individuals. Monotone individual counts can miss such growth.

**Original evidence**  [sep-time](Bibliography.md#sep-time) · Section 6 on temporal location, unrestricted existence and the growing block.

**Results checked**  [`TemporalOntology.growth`](../PhilLib/Metaphysics/TemporalOntology.lean#L87) [Implies](Graph.html#PhilLib.TemporalOntology.growth) · [`TemporalOntology.least`](../PhilLib/Metaphysics/TemporalOntology.lean#L96) · [`TemporalOntology.constant_iff`](../PhilLib/Metaphysics/TemporalOntology.lean#L103) [Equivalent](Graph.html#PhilLib.TemporalOntology.constant_iff)

**Related comparison**  [`TemporalOntology.fresh_strict`](../PhilLib/Metaphysics/StageGrowth.lean#L87) [Strict](Graph.html#PhilLib.TemporalOntology.fresh_strict) · [Guide](OntologyDepth.md)

<a id="group-phillibworldsworldbound"></a>

### Concrete worlds and worldbound individuals

[PhilLib.Metaphysics.Worlds](Audit.md#phillibworldsworldbound) · **qualify** · **primary**

[On the Plurality of Worlds](https://djvu.online/file/C0vjtRz2f7g2w) · David Lewis · Digitized text, §1.6, Isolation, opening discussion of maximal sums and worldmates.

Lewis treats individual worlds as maximal sums of worldmates and excludes overlap. Lean reverses part of the explanatory direction by deriving unique membership from connectedness, closure and extensionality. Coverage yields the equivalence relation on inhabitants.

**Competing reading**  Include arbitrary sums spanning distinct worlds. Such objects need not occur inside any single world, so the coverage argument for the tie can fail.

**Original evidence**  [sep-possible-worlds](Bibliography.md#sep-possible-worlds) · Section 2.1.1, conditions AW1 and AE1 and the discussion of overlap.

**Results checked**  [`Worlds.worldbound`](../PhilLib/Metaphysics/Worlds.lean#L51) [Implies](Graph.html#PhilLib.Worlds.worldbound) · [`Worlds.maximal_iff`](../PhilLib/Metaphysics/Worlds.lean#L57) [Equivalent](Graph.html#PhilLib.Worlds.maximal_iff) · [`Worlds.concrete_iff`](../PhilLib/Metaphysics/Worlds.lean#L70) [Equivalent](Graph.html#PhilLib.Worlds.concrete_iff) · [`Worlds.tie_equivalence`](../PhilLib/Metaphysics/Worlds.lean#L89)

<a id="group-phillibworldsactual_iff"></a>

### The contextual meaning of actual

[PhilLib.Metaphysics.Worlds](Audit.md#phillibworldsactual_iff) · **retain** · **primary**

[On the Plurality of Worlds](https://djvu.online/file/C0vjtRz2f7g2w) · David Lewis · Digitized text, §1.9, Actuality, opening formulation of the indexical analysis.

Lewis ties actuality to the world of utterance. Lean applies this to individuals via co-membership with a located speaker. A second inhabited world supplies a nonlocal object under the additional comprehensive quantifier policy.

**Competing reading**  A context can restrict quantification to worldmates even if other worlds exist. The speaker-relative test then still works but the broad-range witness ceases to count.

**Original evidence**  [sep-possible-worlds](Bibliography.md#sep-possible-worlds) · Section 2.1.2 on context-relative actuality and the status of other worlds.

**Results checked**  [`Worlds.actual_iff`](../PhilLib/Metaphysics/Worlds.lean#L107) [Equivalent](Graph.html#PhilLib.Worlds.actual_iff) · [`Worlds.other_world`](../PhilLib/Metaphysics/Worlds.lean#L117)

<a id="group-phillibnominalismmaximal_iff"></a>

### Recovery of predicate and resemblance classes

[PhilLib.Metaphysics.Nominalism](Audit.md#phillibnominalismmaximal_iff) · **qualify** · **primary**

[Resemblance Nominalism and the Imperfect Community](https://doi.org/10.2307/2653564) · Gonzalo Rodriguez-Pereyra · Sections 1.1–1.2, property classes, maximality and imperfect communities.

[Consulted text](https://philpapers.org/archive/RODRNA-10.pdf)

Rodriguez-Pereyra distinguishes pairwise communities from classes sharing a property. Lean tests a simple reconstruction by maximal pairwise classes, deriving agreement from pairwise linkage, closure and perfection. Agreement then transfers the identity test.

**Competing reading**  Require higher-order resemblance as well. This can screen out some maximal pairwise classes, changing the condition required of predicates.

**Original evidence**  [sep-nominalism-metaphysics](Bibliography.md#sep-nominalism-metaphysics) · Section 4.2 on predicate nominalism and primitive resemblance facts.

**Results checked**  [`Nominalism.maximal_iff`](../PhilLib/Metaphysics/Nominalism.lean#L58) · [`Nominalism.predicate_iff`](../PhilLib/Metaphysics/Nominalism.lean#L72) [Equivalent](Graph.html#PhilLib.Nominalism.predicate_iff) · [`Nominalism.cluster_iff`](../PhilLib/Metaphysics/Nominalism.lean#L83) [Equivalent](Graph.html#PhilLib.Nominalism.cluster_iff) · [`Nominalism.agreement_iff`](../PhilLib/Metaphysics/Nominalism.lean#L97) [Equivalent](Graph.html#PhilLib.Nominalism.agreement_iff) · [`Nominalism.pii_iff`](../PhilLib/Metaphysics/Nominalism.lean#L109) [Equivalent](Graph.html#PhilLib.Nominalism.pii_iff)

<a id="group-phillibsubstanceall_iff"></a>

### Some or every sortal

[PhilLib.Metaphysics.Substance](Audit.md#phillibsubstanceall_iff) · **qualify** · **primary**

[Identity and Spatio-Temporal Continuity](https://www.informationphilosopher.com/solutions/philosophers/wiggins/identity.pdf) · David Wiggins · Opening discussion, pp. 1–2, sortal predicates and covering concepts.

Wiggins introduces covering concepts for identity claims. Lean assumes that each successful sortal test tracks a prior bearer identity. Exhaustive success requires stable classification and completeness, and changing phase labels defeat it.

**Competing reading**  Admit only diachronically governing substance sortals. A phase change no longer gives a failure of that restricted universal test.

**Original evidence**  [sep-substance](Bibliography.md#sep-substance) · Section 3.3, Wiggins's two requirements for reidentification and the phase distinction.

**Results checked**  [`Substance.all_iff`](../PhilLib/Metaphysics/Substance.lean#L55) [Equivalent](Graph.html#PhilLib.Substance.all_iff) · [`Substance.classification_iff`](../PhilLib/Metaphysics/Substance.lean#L71) [Equivalent](Graph.html#PhilLib.Substance.classification_iff) · [`Substance.some_iff`](../PhilLib/Metaphysics/Substance.lean#L84) · [`Substance.phase_excludes`](../PhilLib/Metaphysics/Substance.lean#L89)

<a id="group-philliblawslaw_some"></a>

### Best deductive systems

[PhilLib.Metaphysics.Laws](Audit.md#philliblawslaw_some) · **qualify** · **primary**

[New Work for a Theory of Universals](https://pages.jh.edu/rrynasi1/PhysicalPrinciples/literature/Lewis1983NewWorkForATheoryOfUniversals.pdf) · David Lewis · P. 367, Laws and Causation, ideal deductive systems and the tie clause.

Lewis counts regularities shared by every tied ideal system. Lean assumes a true stock with an attained optimum and considers only predicate inclusions. The rival union agrees with intersection exactly when optimal systems have the same models over the fixed domain.

**Competing reading**  An unachieved supremum leaves no best system. Intersection and union then become vacuous in opposite ways, and the implication to actual regularity can fail.

**Original evidence**  [sep-laws-of-nature](Bibliography.md#sep-laws-of-nature) · Section 2, the deterministic best-system account and membership in all optimal systems.

**Results checked**  [`Laws.law_some`](../PhilLib/Metaphysics/Laws.lean#L55) [Implies](Graph.html#PhilLib.Laws.law_some) · [`Laws.some_regular`](../PhilLib/Metaphysics/Laws.lean#L60) [Implies](Graph.html#PhilLib.Laws.some_regular) · [`Laws.law_regular`](../PhilLib/Metaphysics/Laws.lean#L65) [Implies](Graph.html#PhilLib.Laws.law_regular) · [`Laws.law_chain`](../PhilLib/Metaphysics/Laws.lean#L71) · [`Laws.ties_iff`](../PhilLib/Metaphysics/Laws.lean#L77) [Equivalent](Graph.html#PhilLib.Laws.ties_iff)

<a id="group-philliblawsinference_needed"></a>

### Inference from a governing relation

[PhilLib.Metaphysics.Laws](Audit.md#philliblawsinference_needed) · **retain** · **primary**

[New Work for a Theory of Universals](https://pages.jh.edu/rrynasi1/PhysicalPrinciples/literature/Lewis1983NewWorkForATheoryOfUniversals.pdf) · David Lewis · Pp. 365–366, Laws and Causation, discussion of N(F,G) and the inference to instances.

Lewis challenges the link between the second-order relation and individual instances. The Lean witness leaves the relation entirely free, permitting a governing pair with a counterinstance. This shows a missing axiom in that sparse representation.

**Competing reading**  Require the necessitation relation itself to entail the corresponding regularity. The witness becomes inadmissible even if the metaphysical explanation of the entailment remains disputed.

**Original evidence**  [sep-laws-of-nature](Bibliography.md#sep-laws-of-nature) · Section 3 on necessitation and the inference problem.

**Results checked**  [`Laws.inference_needed`](../PhilLib/Metaphysics/Laws.lean#L94) [Separates](Graph.html#PhilLib.Laws.inference_needed)

<a id="group-philliblawssupervenes"></a>

### Variation at fixed facts

[PhilLib.Metaphysics.Laws](Audit.md#philliblawssupervenes) · **qualify** · **primary**

[Humean Supervenience Debugged](https://joelvelasco.net/teaching/3865/lewis%2094%20-%20humean%20supervenience%20debugged.pdf) · David Lewis · Opening account of Humean supervenience and pp. 478–479 on best systems.

Lewis’s base concerns the distribution of local qualities. Lean assumes that a selected distribution determines the entire candidate stock and its ranking. Varying governance at that fixed base then rules out systematic agreement even with the inference principle.

**Competing reading**  Permit a scoring standard to vary independently of the distribution. The same regularities might then support different winning systems, removing the contradiction.

**Original evidence**  [sep-laws-of-nature](Bibliography.md#sep-laws-of-nature) · Sections 3 and 4 on governing universals and Humean supervenience.

**Results checked**  [`Laws.supervenes`](../PhilLib/Metaphysics/Laws.lean#L176) · [`Laws.incompatible`](../PhilLib/Metaphysics/Laws.lean#L192) · [`Laws.governance_conflict`](../PhilLib/Metaphysics/Laws.lean#L202) [Conflict](Graph.html#PhilLib.Laws.governance_conflict)

<a id="group-phillibdependencerigid_self"></a>

### Rigid and one-sided requirements

[PhilLib.Metaphysics.Dependence](Audit.md#phillibdependencerigid_self) · **qualify** · **primary**

[Form, Matter, Substance](https://libra.unine.ch/bitstreams/1180d32a-065d-4745-bcf9-1fd936292685/download) · Kathrin Koslicki · Chapter 5, §5.2.2.1, ND1 and the discussion of necessary coexistence.

Koslicki criticizes existential necessitation for admitting too many dependencies. The Lean relation is reflexive and transitive and allows covariance. Taking its asymmetric part restores strict direction but precludes covariance for the same pair.

**Competing reading**  Essence may privilege one member of a necessarily coexisting pair. An explanatory asymmetry can then coexist with modal covariance.

**Original evidence**  [sep-dependence-ontological](Bibliography.md#sep-dependence-ontological) · Sections 2.1 and 3, definitions EDR and EDA.

**Results checked**  [`Dependence.rigid_self`](../PhilLib/Metaphysics/Dependence.lean#L45) · [`Dependence.rigid_trans`](../PhilLib/Metaphysics/Dependence.lean#L49) · [`Dependence.covary_iff`](../PhilLib/Metaphysics/Dependence.lean#L54) · [`Dependence.asymmetric_iff`](../PhilLib/Metaphysics/Dependence.lean#L60) · [`Dependence.asymmetric_trans`](../PhilLib/Metaphysics/Dependence.lean#L66) · [`Dependence.asymmetric_conflict`](../PhilLib/Metaphysics/Dependence.lean#L71) [Conflict](Graph.html#PhilLib.Dependence.asymmetric_conflict)

<a id="group-phillibdependencesingleton_iff"></a>

### Roles and individual requisites

[PhilLib.Metaphysics.Dependence](Audit.md#phillibdependencesingleton_iff) · **qualify** · **primary**

[Form, Matter, Substance](https://libra.unine.ch/bitstreams/1180d32a-065d-4745-bcf9-1fd936292685/download) · Kathrin Koslicki · Chapter 5, §§5.2.2.1–5.2.2.2, ND1 and ND2.

The distinction between a particular requisite and some occupant of a role licenses the quantifier contrast. Lean allows world-sensitive eligibility, so a rigidly required individual can cease to qualify. A singleton role fixed across worlds removes that possibility.

**Competing reading**  Insist on persistent eligibility for the requisite wherever the subject exists. Its presence now suffices for generic dependence even when other individuals can occupy the role.

**Original evidence**  [sep-dependence-ontological](Bibliography.md#sep-dependence-ontological) · Section 2.1, definitions EDR and EDG and the example of replaceable proper parts.

**Results checked**  [`Dependence.singleton_iff`](../PhilLib/Metaphysics/Dependence.lean#L83) [Equivalent](Graph.html#PhilLib.Dependence.singleton_iff) · [`Dependence.generic_of_rigid`](../PhilLib/Metaphysics/Dependence.lean#L93) [Implies](Graph.html#PhilLib.Dependence.generic_of_rigid) · [`Dependence.uniform_implies_generic`](../PhilLib/Metaphysics/Dependence.lean#L98) [Implies](Graph.html#PhilLib.Dependence.uniform_implies_generic) · [`Dependence.role_loss`](../PhilLib/Metaphysics/Dependence.lean#L140) [Separates](Graph.html#PhilLib.Dependence.role_loss)

<a id="group-phillibessencecategorical_implies"></a>

### Two modal tests of essentiality

[PhilLib.Metaphysics.Essence](Audit.md#phillibessencecategorical_implies) · **retain** · **primary**

[Necessary and Essential Existence](https://andrewmbailey.com/ap/Necessary_Essential_Existence.pdf) · Alvin Plantinga · Pp. 105–106, point 1, essential existence versus necessary existence.

Plantinga distinguishes existence wherever an object exists from existing in every world. Lean generalizes the example. For a property entailing existence, categorical possession amounts to conditional possession together with necessary existence.

**Competing reading**  Allow properties that can hold of absent subjects. Categorical possession then supplies no general guarantee of existence throughout the worlds.

**Original evidence**  [sep-essential-accidental](Bibliography.md#sep-essential-accidental) · Section 1.1, Core and Existence-Conditioned Characterizations.

**Results checked**  [`Essence.categorical_implies`](../PhilLib/Metaphysics/Essence.lean#L51) [Implies](Graph.html#PhilLib.Essence.categorical_implies) · [`Essence.categorical_iff`](../PhilLib/Metaphysics/Essence.lean#L56) · [`Essence.categorical_strict`](../PhilLib/Metaphysics/Essence.lean#L63) [Strict](Graph.html#PhilLib.Essence.categorical_strict)

<a id="group-phillibconstitutionidentity_at_issue"></a>

### The statue and its material

[PhilLib.Metaphysics.Constitution](Audit.md#phillibconstitutionidentity_at_issue) · **qualify** · **primary**

[Contingent Identity](https://metaphysicist.com/problems/constitution/Gibbard_Identity.pdf) · Allan Gibbard · Linked PDF p. 6, Goliath and Lumpl, formula (3).

Gibbard proposes contingent identity despite possible divergence. Lean uses rigid individual arguments to a single stage function. A difference in either actual history or survival under crushing then refutes literal identity, blocking his intended result.

**Competing reading**  Evaluate descriptions via different counterpart relations. One actual object can then have different counterparts in the crushing situation, invalidating the substitution step.

**Original evidence**  [sep-material-constitution](Bibliography.md#sep-material-constitution) · Section 1, The Puzzle of the Statue and the Clay, and section 3, discussion of Lumpl and Goliath.

**Results checked**  [`Constitution.identity_at_issue`](../PhilLib/Metaphysics/Constitution.lean#L78) [Implies](Graph.html#PhilLib.Constitution.identity_at_issue) · [`Constitution.identical_modal`](../PhilLib/Metaphysics/Constitution.lean#L84) [Implies](Graph.html#PhilLib.Constitution.identical_modal) · [`Constitution.modal_actual`](../PhilLib/Metaphysics/Constitution.lean#L89) [Implies](Graph.html#PhilLib.Constitution.modal_actual) · [`Constitution.temporal_distinct`](../PhilLib/Metaphysics/Constitution.lean#L94) · [`Constitution.survival_diverges`](../PhilLib/Metaphysics/Constitution.lean#L100) · [`Constitution.survival_distinct`](../PhilLib/Metaphysics/Constitution.lean#L107)

<a id="group-phillibqualitiesinstantiates_iff"></a>

### Exact resemblance classes

[PhilLib.Metaphysics.Qualities](Audit.md#phillibqualitiesinstantiates_iff) · **qualify** · **primary**

[On the Elements of Being I](https://warwick.ac.uk/fac/soc/philosophy/intranets/undergraduate/modules/ph251/2014-15/williams_elements_of_being.pdf) · Donald C. Williams · Linked PDF p. 8, grouping precisely similar tropes.

Williams describes grouping exactly similar tropes while leaving a distinction between sets and sums open. Lean takes equivalence classes, recognizes instantiation through a representative and reduces qualitative identity to extensionality of the class inventories.

**Competing reading**  Similarity up to a tolerance can fail transitivity. Then a quotient by that relation is unavailable and shared classes no longer represent the intended comparison.

**Original evidence**  [sep-tropes](Bibliography.md#sep-tropes) · Section 3.1, Tropes and Universals, discussion of partitions by exact resemblance.

**Results checked**  [`Qualities.instantiates_iff`](../PhilLib/Metaphysics/Qualities.lean#L63) · [`Qualities.common_iff`](../PhilLib/Metaphysics/Qualities.lean#L73) · [`Qualities.pii_iff`](../PhilLib/Metaphysics/Qualities.lean#L81)

<a id="group-phillibqualitiesshared_implies"></a>

### Common qualities and particular instances

[PhilLib.Metaphysics.Qualities](Audit.md#phillibqualitiesshared_implies) · **qualify** · **primary**

[On the Elements of Being I](https://warwick.ac.uk/fac/soc/philosophy/intranets/undergraduate/modules/ph251/2014-15/williams_elements_of_being.pdf) · Donald C. Williams · Linked PDF pp. 4–6 and 8, distinct color instances and exact resemblance.

Williams permits numerically different tropes of the same kind. Lean separates a shared quality from two representatives of one exact kind. Their coincidence uses uniqueness per kind, and actual sharing contradicts exclusive ownership on the same inventory.

**Competing reading**  A universal can be repeatable without having two actual bearers. Replacing actual sharing by possible repeatability removes the direct conflict with here-and-now exclusivity.

**Original evidence**  [sep-properties](Bibliography.md#sep-properties) · Section 1.6, Universals versus Tropes, two redness instances.

**Results checked**  [`Qualities.shared_implies`](../PhilLib/Metaphysics/Qualities.lean#L87) [Implies](Graph.html#PhilLib.Qualities.shared_implies) · [`Qualities.shared_iff`](../PhilLib/Metaphysics/Qualities.lean#L92) [Equivalent](Graph.html#PhilLib.Qualities.shared_iff) · [`Qualities.sharing_conflict`](../PhilLib/Metaphysics/Qualities.lean#L180) [Conflict](Graph.html#PhilLib.Qualities.sharing_conflict)

<a id="group-phillibqualitiesparticular_implies"></a>

### Individuating bundles

[PhilLib.Metaphysics.Qualities](Audit.md#phillibqualitiesparticular_implies) · **qualify** · **primary**

[On the Elements of Being I](https://warwick.ac.uk/fac/soc/philosophy/intranets/undergraduate/modules/ph251/2014-15/williams_elements_of_being.pdf) · Donald C. Williams · Linked PDF p. 8, concurrency and precise similarity.

Williams distinguishes concurrent components from classes of similars. Lean assumes an incidence relation and proves that exclusive ownership identifies nonempty bundles. Equality by qualitative kind becomes equally strong when every kind has a unique representative.

**Competing reading**  Allow two bare bearers. They have identical empty inventories without sharing any token, so ownership alone no longer entails numerical bundle identity.

**Original evidence**  [sep-tropes](Bibliography.md#sep-tropes) · Section 3.2, Tropes and Concrete Particulars, comparison of bundles of universals with bundles of tropes.

**Results checked**  [`Qualities.particular_implies`](../PhilLib/Metaphysics/Qualities.lean#L102) [Implies](Graph.html#PhilLib.Qualities.particular_implies) · [`Qualities.pii_implies`](../PhilLib/Metaphysics/Qualities.lean#L110) [Implies](Graph.html#PhilLib.Qualities.pii_implies) · [`Qualities.bundle_iff`](../PhilLib/Metaphysics/Qualities.lean#L121) [Equivalent](Graph.html#PhilLib.Qualities.bundle_iff)

<a id="group-phillibpersistenceall_parts_unsliced"></a>

### Whole presence and absence of slices

[PhilLib.Metaphysics.Persistence](Audit.md#phillibpersistenceall_parts_unsliced) · **qualify** · **primary**

[Four-Dimensionalism](https://tedsider.org/papers/4d.pdf) · Theodore Sider · Author PDF pp. 9–10, atemporal definition of an instantaneous temporal part.

Sider gives an atemporal version of instantaneous temporal parthood using confinement and overlap. Lean assumes a subject at two distinct times. Requiring every fixed part throughout its career excludes each confined slice and thus excludes full slicing.

**Competing reading**  If parthood is time-relative the relevant inventory can change. Presence of all current parts is compatible with different parts being confined to different times.

**Original evidence**  [sep-temporal-parts](Bibliography.md#sep-temporal-parts) · Section 2, temporal parts, wholly present objects and mixed views.

**Results checked**  [`Persistence.all_parts_unsliced`](../PhilLib/Metaphysics/Persistence.lean#L63) [Implies](Graph.html#PhilLib.Persistence.all_parts_unsliced) · [`Persistence.persistence_conflict`](../PhilLib/Metaphysics/Persistence.lean#L151) [Conflict](Graph.html#PhilLib.Persistence.persistence_conflict)

<a id="groups-mind"></a>

## Mind

<a id="group-phillibmindbodydual_failure"></a>

### Two ways to reject identity

[PhilLib.Mind.Identity](Audit.md#phillibmindbodydual_failure) · **qualify** · **primary**

[Meditations on First Philosophy](https://www.earlymoderntexts.com/assets/pdfs/descartes1641.pdf) · René Descartes · Sixth Meditation, paragraph on clear conceptions of thinking self and extended body, Bennett version PDF p. 30.

The Sixth Meditation argues for a thinking subject distinct from its extended body. Here nonmateriality and materiality are primitive classifications. Inferring a nonphysical mental property also requires the rule that physical properties have only material bearers.

**Competing reading**  Dualism of properties allows every thinking bearer to be material. The argument from a nonmaterial subject then has no starting witness.

**Original evidence**  [sep-dualism](Bibliography.md#sep-dualism) · Sections 3.1, 3.2 and 4.6 on substance dualism, property dualism and the proposed inference between them.

**Results checked**  [`MindBody.dual_failure`](../PhilLib/Mind/Identity.lean#L53) [Implies](Graph.html#PhilLib.MindBody.dual_failure) · [`MindBody.substance_iff`](../PhilLib/Mind/Identity.lean#L59) [Equivalent](Graph.html#PhilLib.MindBody.substance_iff) · [`MindBody.property_iff`](../PhilLib/Mind/Identity.lean#L66) [Equivalent](Graph.html#PhilLib.MindBody.property_iff)

<a id="group-phillibmindbodyidentity_realized"></a>

### Physical kinds as their own realizers

[PhilLib.Mind.Identity](Audit.md#phillibmindbodyidentity_realized) · **correct** · **primary**

[The Myth of Nonreductive Materialism](https://www.sfu.ca/~jillmc/Kim1989.pdf) · Jaegwon Kim · Pp. 38–39, nomological sufficiency and realization relative to a species.

Kim distinguishes per-instance sufficient states from biconditionals relative to a physical structure. Lean originally quantified over one inventory. Its self-realizer supports inclusion and the same-bearer rule supports the materiality conclusion. Neither gives the structure-relative biconditional.

**Competing reading**  Split the occurrences between two sufficient substrates. If the physical vocabulary contains no kind covering both, there may be no single law for the joint class.

**Original evidence**  [sep-physicalism](Bibliography.md#sep-physicalism) · Sections 2.2.1–2.3.1 on token, type and realization physicalism.

**Results checked**  [`MindBody.identity_realized`](../PhilLib/Mind/Identity.lean#L73) [Implies](Graph.html#PhilLib.MindBody.identity_realized) · [`MindBody.realized_token`](../PhilLib/Mind/Identity.lean#L77) [Implies](Graph.html#PhilLib.MindBody.realized_token) · [`MindBody.common_identity`](../PhilLib/Mind/Identity.lean#L100) · [`MindBody.coincident`](../PhilLib/Mind/Identity.lean#L105) · [`MindBody.identity_strict`](../PhilLib/Mind/Identity.lean#L111) [Strict](Graph.html#PhilLib.MindBody.identity_strict)

**Related comparison**  [`MindBody.law_strict`](../PhilLib/Mind/RealizationLaws.lean#L106) [Strict](Graph.html#PhilLib.MindBody.law_strict) · [Guide](OntologyDepth.md)

<a id="group-phillibmindbodydual_realization"></a>

### Which forms of dualism conflict with physicalist theses?

[PhilLib.Mind.Identity](Audit.md#phillibmindbodydual_realization) · **qualify** · **primary**

[Facing Up to the Problem of Consciousness](https://web.ics.purdue.edu/~drkelly/ChalmersHardProblem1995.pdf) · David J. Chalmers · Linked PDF p. 11, naturalistic dualism and bridging principles.

Chalmers adds basic properties and bridges to physical processes. Co-instantiation of distinct kinds in Lean witnesses compatibility with extensional sufficiency. The type conflict uses literal kind inclusion, while the substance conflict adds a nonmaterial subject.

**Competing reading**  A bridge must hold for admissible cases beyond the observed inventory on a nomological reading. Adding a physical duplicate lacking experience can destroy sufficiency.

**Original evidence**  [sep-physicalism](Bibliography.md#sep-physicalism) · Section 2.2.1 on the different implications of token physicalism for the two dualisms.

**Results checked**  [`MindBody.dual_realization`](../PhilLib/Mind/Identity.lean#L168) [Compatible](Graph.html#PhilLib.MindBody.dual_realization) · [`MindBody.token_conflict`](../PhilLib/Mind/Identity.lean#L173) [Conflict](Graph.html#PhilLib.MindBody.token_conflict) · [`MindBody.type_conflict`](../PhilLib/Mind/Identity.lean#L180) [Conflict](Graph.html#PhilLib.MindBody.type_conflict)

<a id="group-phillibfolktheoryrefers_iff"></a>

### Reference by descriptive agreement

[PhilLib.Mind.Elimination](Audit.md#phillibfolktheoryrefers_iff) · **correct** · **primary**

[How to Define Theoretical Terms](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/lewis-theoretical-terms.pdf) · David Lewis · Pp. 432–433, the verdict on a multiply realized theory.

Lewis withholds denotation from the theoretical vocabulary under multiple realization. The Lean equivalence with uniqueness captures that policy globally for a nonempty vocabulary. A single term can pass the older local test even then.

**Competing reading**  Require uniqueness of the whole tuple before assigning any component. Two realizations agreeing only on the first component separate the policies.

**Original evidence**  [sep-materialism-eliminative](Bibliography.md#sep-materialism-eliminative) · Sections 2.1–2.3 on theoretical posits, eliminative change and kind dissolution.

**Results checked**  [`FolkTheory.refers_iff`](../PhilLib/Mind/Elimination.lean#L39) [Equivalent](Graph.html#PhilLib.FolkTheory.refers_iff) · [`FolkTheory.uniqueness`](../PhilLib/Mind/Elimination.lean#L51) [Equivalent](Graph.html#PhilLib.FolkTheory.uniqueness)

**Related comparison**  [`FolkTheory.joint_strict`](../PhilLib/Mind/JointReference.lean#L55) [Strict](Graph.html#PhilLib.FolkTheory.joint_strict) · [Guide](OntologyDepth.md)

<a id="group-phillibexclusionsufficient_physical"></a>

### Closure and exclusion

[PhilLib.Mind.Exclusion](Audit.md#phillibexclusionsufficient_physical) · **qualify** · **primary**

[The Myth of Nonreductive Materialism](https://www.sfu.ca/~jillmc/Kim1989.pdf) · Jaegwon Kim · Pp. 43–45, causal closure and the suggestion of two independently sufficient causes.

Kim distinguishes independent sufficient causes from contributors composing a cause. The Lean trilemma fixes one effect and requires uniqueness among all sufficient causes. A mental description can remain efficacious by applying to the physical cause itself.

**Competing reading**  If the mental factor contributes only partially, efficacy need not provide the second sufficient cause used in the conflict.

**Original evidence**  [sep-mental-causation](Bibliography.md#sep-mental-causation) · Sections 2.4 and 6.1–6.5 on physical completeness, exclusion and identity responses.

**Results checked**  [`Exclusion.sufficient_physical`](../PhilLib/Mind/Exclusion.lean#L37) [Implies](Graph.html#PhilLib.Exclusion.sufficient_physical) · [`Exclusion.distinction_iff`](../PhilLib/Mind/Exclusion.lean#L45) [Equivalent](Graph.html#PhilLib.Exclusion.distinction_iff) · [`Exclusion.exclusion_trilemma`](../PhilLib/Mind/Exclusion.lean#L53) [Trilemma](Graph.html#PhilLib.Exclusion.exclusion_trilemma) · [`Exclusion.efficacy_compatible`](../PhilLib/Mind/Exclusion.lean#L65) [Compatible](Graph.html#PhilLib.Exclusion.efficacy_compatible)

<a id="group-phillibsupervenienceweak_of_strong"></a>

### Weak and strong supervenience

[PhilLib.Mind.Supervenience](Audit.md#phillibsupervenienceweak_of_strong) · **qualify** · **primary**

[Weak and Global Supervenience Are Strong](https://www.uvm.edu/~mmmoyer/papers/WSG.pdf) · Mark Moyer · Manuscript p. 3, weak and strong definitions and the contrast between local and common functions.

Moyer contrasts one function per world with a common function. Lean compares arbitrary classifications. A base profile that determines the world suffices to pass from the former to the latter, and independent labels on shared profiles defeat the general converse.

**Competing reading**  Closure under recombination or restrictions on permissible world labels may prohibit flipped assignments. The finite witness cannot decide Moyer’s broader modal argument.

**Original evidence**  [sep-supervenience](Bibliography.md#sep-supervenience) · §4.1, weak and strong individual supervenience.

**Results checked**  [`Supervenience.weak_of_strong`](../PhilLib/Mind/Supervenience.lean#L22) · [`Supervenience.strong_of_weak`](../PhilLib/Mind/Supervenience.lean#L27) · [`Supervenience.weak_not_strong`](../PhilLib/Mind/Supervenience.lean#L38)

<a id="group-phillibexclusionabsolute_iff"></a>

### Limits of exceptionless exclusion

[PhilLib.Mind.CoCauses](Audit.md#phillibexclusionabsolute_iff) · **qualify** · **primary**

[The Myth of Nonreductive Materialism](https://www.sfu.ca/~jillmc/Kim1989.pdf) · Jaegwon Kim · Pp. 43–45, partial causes and the proposed independent sufficient causes.

Kim considers and criticizes overdetermination. Lean makes permitted exceptions a separate relation. The empty policy recovers absolute exclusion, and a physical cause alongside a sufficient nonphysical mental cause requires reciprocal permission.

**Competing reading**  Permit exceptions only for independently established causal routes. A relation on bare cause labels alone then cannot certify that a given episode qualifies.

**Original evidence**  [sep-mental-causation](Bibliography.md#sep-mental-causation) · Sections 6.2–6.3 on the exclusion problem and competing responses to overdetermination.

**Results checked**  [`Exclusion.absolute_iff`](../PhilLib/Mind/CoCauses.lean#L20) [Equivalent](Graph.html#PhilLib.Exclusion.absolute_iff) · [`Exclusion.mixed_required`](../PhilLib/Mind/CoCauses.lean#L27) [Implies](Graph.html#PhilLib.Exclusion.mixed_required)

<a id="groups-philosophyofmathematics"></a>

## PhilosophyOfMathematics

<a id="group-phillibfregestepremove"></a>

### Predecessors and nonzero number

[PhilLib.PhilosophyOfMathematics.Predecessor](Audit.md#phillibfregestepremove) · **qualify** · **primary**

[Die Grundlagen der Arithmetik](https://www.gutenberg.org/files/48312/48312-h/48312-h.htm) · Gottlob Frege · Sections 76–77, immediate succession by deletion and the successor of zero.

Frege uses deletion of one instance to define immediate succession. Lean takes a representative of a nonzero equinumerosity class and deletes an instance, producing a predecessor. The number type is external to the individuals.

**Competing reading**  An infinite class may retain its cardinal after one removal. Reading predecessor as strictly smaller requires a restriction to finite classes.

**Original evidence**  [sep-frege-theorem](Bibliography.md#sep-frege-theorem) · Section 4.1 on predecessor, with the earlier definition of number by equinumerosity.

**Results checked**  [`FregeStep.remove`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L27) · [`FregeStep.nonzero_iff`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L32) [Equivalent](Graph.html#PhilLib.FregeStep.nonzero_iff)

<a id="group-phillibpositionsinvariant_iff"></a>

### Presentation versus position

[PhilLib.PhilosophyOfMathematics.Positions](Audit.md#phillibpositionsinvariant_iff) · **qualify** · **primary**

[The Nature and Meaning of Numbers](https://sgslogic.net/t20/courses/math140/dedekind-book.pdf) · Richard Dedekind · English translation §§73 and 132, abstraction and similarity of simply infinite systems.

Dedekind abstracts from the nature of the elements and proves similarity. Lean tests arbitrary values for agreement at corresponding iterates in generated systems. The two tagged codes illustrate a difference between implementation and position.

**Competing reading**  A first-order presentation may contain elements outside the externally finite iterates. Matching at every standard numeral would leave their values unconstrained.

**Original evidence**  [sep-structuralism-mathematics](Bibliography.md#sep-structuralism-mathematics) · Sections 1.1–1.2 on implementations and positions in isomorphic systems.

**Results checked**  [`Positions.invariant_iff`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L112) [Equivalent](Graph.html#PhilLib.Positions.invariant_iff) · [`Positions.codes_strict`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L132) [Strict](Graph.html#PhilLib.Positions.codes_strict)

<a id="group-phillibwitnessesnone_iff"></a>

### Evidence for existence

[PhilLib.PhilosophyOfMathematics.Witnesses](Audit.md#phillibwitnessesnone_iff) · **qualify** · **primary**

[Semantical Analysis of Intuitionistic Logic I](https://www.princeton.edu/~hhalvors/restricted/kripke_intuitionism.pdf) · Saul A. Kripke · Pp. 95–96, local existence, persistence of domains and clauses (e)–(f).

Kripke allows domains to grow. Lean fixes candidates throughout and distinguishes a witness now from one candidate with irrefutable satisfaction. The density characterization uses classical reasoning about possible extensions.

**Competing reading**  An instance available only later can make existence irrefutable without a candidate in the current domain. One must then track availability along with forcing.

**Original evidence**  [sep-logic-intuitionistic](Bibliography.md#sep-logic-intuitionistic) · Section 5.1 on Kripke semantics and failure of extraction from the negation of universal negation.

**Results checked**  [`Witnesses.none_iff`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L36) [Equivalent](Graph.html#PhilLib.Witnesses.none_iff) · [`Witnesses.dense`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L43) [Equivalent](Graph.html#PhilLib.Witnesses.dense) · [`Witnesses.present_named`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L56) [Implies](Graph.html#PhilLib.Witnesses.present_named) · [`Witnesses.named_irrefutable`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L62) [Implies](Graph.html#PhilLib.Witnesses.named_irrefutable)

<a id="group-phillibformalgameplay_sound"></a>

### A signed formal game

[PhilLib.PhilosophyOfMathematics.Calculus](Audit.md#phillibformalgameplay_sound) · **qualify** · **primary**

[On the Infinite](https://lawrencecpaulson.github.io/papers/on-the-infinite.pdf) · David Hilbert · English translation p. 199, consistency test after group V of the axioms.

Hilbert checks whether a proof can terminate in a specified contradiction. The signed-token game uses that test but adds particular clash and explosion rules. Its satisfiability equivalence and separation from truth at the all-false valuation belong to this game.

**Competing reading**  Copying alone can leave the contradiction token absent despite opposite signs. The equivalence needs enough rules to detect clashes.

**Original evidence**  [sep-formalism-mathematics](Bibliography.md#sep-formalism-mathematics) · Section 2 on game and term formalism.

**Results checked**  [`FormalGame.play_sound`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L78) · [`FormalGame.play_iff`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L87) [Equivalent](Graph.html#PhilLib.FormalGame.play_iff) · [`FormalGame.intended_strict`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L103) [Strict](Graph.html#PhilLib.FormalGame.intended_strict) · [`FormalGame.rules_strict`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L115) [Strict](Graph.html#PhilLib.FormalGame.rules_strict)

<a id="group-phillibmathaccesssample_iff"></a>

### Objects and access

[PhilLib.PhilosophyOfMathematics.Access](Audit.md#phillibmathaccesssample_iff) · **qualify** · **primary**

[Platonism, and Mind-Independent Existence](https://www.academia.edu/37831436/Platonism_and_mind_independent_existence) · Tommaso Piazza · Section on mind-independent existence, opening characterization of mathematical Platonism.

Piazza treats numbers as abstract, causally ineffective and mind-independent on the reading he analyzes. Lean gives independence its own primitive classification. The four combinations with object knowledge exploit the absence of epistemic constraints.

**Competing reading**  If a knower must help constitute the object known, access to a mathematical object undermines independence and one combination vanishes.

**Original evidence**  [sep-platonism-mathematics](Bibliography.md#sep-platonism-mathematics) · Sections 1 and 1.3 on mathematical platonism and object realism.

**Results checked**  [`MathAccess.sample_iff`](../PhilLib/PhilosophyOfMathematics/Access.lean#L54) · [`MathAccess.realism_strict`](../PhilLib/PhilosophyOfMathematics/Access.lean#L58) [Strict](Graph.html#PhilLib.MathAccess.realism_strict) · [`MathAccess.independent`](../PhilLib/PhilosophyOfMathematics/Access.lean#L65) [Independent](Graph.html#PhilLib.MathAccess.independent)

<a id="group-phillibmathaccessobstruction"></a>

### A causal objection

[PhilLib.PhilosophyOfMathematics.Access](Audit.md#phillibmathaccessobstruction) · **qualify** · **primary**

[Mathematical Truth](https://www.thatmarcusfamily.org/philosophy/Course_Websites/Math_S08/Readings/Benacerraf.pdf) · Paul Benacerraf · P. 671, causal connection to the referents of a mathematical statement.

Benacerraf asks how knowing a sentence connects the knower to its referents. Lean imposes contact on knowing an object directly and stipulates isolation of abstracta. The contradiction needs abstractness alone once mathematical access is granted.

**Competing reading**  A requirement about the formation of true sentence beliefs could be met through proof or testimony without object-specific contact. The modeled causal premise would then need a further argument.

**Original evidence**  [sep-platonism-mathematics](Bibliography.md#sep-platonism-mathematics) · Section 3.1 on epistemological access.

**Results checked**  [`MathAccess.obstruction`](../PhilLib/PhilosophyOfMathematics/Access.lean#L73) · [`MathAccess.access_trilemma`](../PhilLib/PhilosophyOfMathematics/Access.lean#L79) [Trilemma](Graph.html#PhilLib.MathAccess.access_trilemma) · [`MathAccess.contact_conflict`](../PhilLib/PhilosophyOfMathematics/Access.lean#L86) [Conflict](Graph.html#PhilLib.MathAccess.contact_conflict)

<a id="group-phillibabstractionextensional_model"></a>

### Coextension and number

[PhilLib.PhilosophyOfMathematics.Principles](Audit.md#phillibabstractionextensional_model) · **qualify** · **primary**

[Grundgesetze der Arithmetik, Band I](https://www.korpora.org/Frege/PDF/gga1_o_corr.pdf) · Gottlob Frege · Sections 9–10, especially p. 16, identification of value-ranges in the modernized transcription.

Frege identifies value-ranges by pointwise agreement. Lean specializes to predicates and uses the predicates themselves as a typed extensional codomain. Its comparison with equinumerosity separates the converse using two singleton predicates.

**Competing reading**  Requiring extensions to be individuals of the very domain being classified blocks the identity operator used as the model. Unrestricted impredicative abstraction raises a further consistency problem.

**Original evidence**  [sep-frege-theorem](Bibliography.md#sep-frege-theorem) · §§3.1–3.2, equinumerosity and Hume’s Principle as an identity criterion.

**Results checked**  [`Abstraction.extensional_model`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L58) · [`Abstraction.coextension_refines`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L62) · [`Abstraction.strict_criteria`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L66) [Strict](Graph.html#PhilLib.Abstraction.strict_criteria)

<a id="group-phillibmathaccessreliable_iff"></a>

### The explanatory objection

[PhilLib.PhilosophyOfMathematics.Practice](Audit.md#phillibmathaccessreliable_iff) · **qualify** · **primary**

[Our Reliability Is in Principle Explainable](https://danbaras.com/wp-content/uploads/2020/07/Reliability-Explainable-published-version.pdf) · Dan Baras · Online edition, abstract and §1, pp. 1–2, the epistemic principle and the proposed response.

Baras argues that the correlation can be explained in principle. The objection discussed there treats unexplained correlation as a reason against realism. Lean strengthens this into an implication from justification to explainability and a rival premise denying any explanation. Its accepted-error class is stipulated.

**Competing reading**  Accept the possibility of an explanation as Baras proposes. Justification can coexist with platonism since the barrier premise fails. A merely defeasible demand also weakens the trilemma.

**Original evidence**  [sep-platonism-mathematics](Bibliography.md#sep-platonism-mathematics) · Section 3.1, the three premises in the reconstruction of Field’s objection.

**Results checked**  [`MathAccess.reliable_iff`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L34) [Equivalent](Graph.html#PhilLib.MathAccess.reliable_iff) · [`MathAccess.undercut`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L47) [Implies](Graph.html#PhilLib.MathAccess.undercut) · [`MathAccess.explanatory_trilemma`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L59) [Trilemma](Graph.html#PhilLib.MathAccess.explanatory_trilemma)

<a id="groups-politics"></a>

## Politics

<a id="group-phillibciviccommon_strict"></a>

### Agreement on political terms

[PhilLib.Politics.Liberties](Audit.md#phillibciviccommon_strict) · **qualify** · **primary**

[Justice as Fairness: Political not Metaphysical](https://johnjthrasher.com/wp-content/uploads/2013/11/Rawls_1985_Justice_as_fairness_political_not_metaphysical.pdf) · John Rawls · pp. 225–226, description of overlapping consensus.

Agreement on a political conception can have different doctrinal grounds. Common support, support for each citizen and pairwise sharing separate under the modeled quantifiers. These tests all keep the political object fixed.

**Competing reading**  Require citizens to support the conception as a stable moral commitment. Bare assent or pairwise overlap backed by transient bargaining interests may cease to suffice.

**Original evidence**  [sep-rawls](Bibliography.md#sep-rawls) · Section 3.5 on overlapping consensus.

**Results checked**  [`Civic.common_strict`](../PhilLib/Politics/Liberties.lean#L45) [Strict](Graph.html#PhilLib.Civic.common_strict) · [`Civic.acceptance_iff`](../PhilLib/Politics/Liberties.lean#L52) [Equivalent](Graph.html#PhilLib.Civic.acceptance_iff) · [`Civic.pairwise_strict`](../PhilLib/Politics/Liberties.lean#L60) [Strict](Graph.html#PhilLib.Civic.pairwise_strict)

<a id="group-phillibfairnesscurrency_iff"></a>

### Equality of what

[PhilLib.Politics.Distribution](Audit.md#phillibfairnesscurrency_iff) · **qualify** · **primary**

[Equality of What?](https://tannerlectures.org/documents/sen80/) · Amartya Sen · Tanner lecture, section 4, Basic Capability Equality.

Sen uses differences in what people can do with their resources to question a primary-goods metric. The equality characterization assumes two scalar conversion functions on the same scale. It isolates a conversion problem while leaving capability sets unmodeled.

**Competing reading**  Distinct resources may attain identical opportunities after saturation. Then even a shared conversion no longer makes equality of achievement imply equality of goods.

**Original evidence**  [sep-equality](Bibliography.md#sep-equality) · Section 3, especially 3.4 on welfare and 3.5 on resources.

**Results checked**  [`Fairness.currency_iff`](../PhilLib/Politics/Distribution.lean#L106) [Equivalent](Graph.html#PhilLib.Fairness.currency_iff) · [`Fairness.currencies_independent`](../PhilLib/Politics/Distribution.lean#L120) [Independent](Graph.html#PhilLib.Fairness.currencies_independent) · [`Fairness.conversion_strict`](../PhilLib/Politics/Distribution.lean#L126) [Strict](Graph.html#PhilLib.Fairness.conversion_strict)

<a id="groups-religion"></a>

## Religion

<a id="group-phillibcosmologicalpsr_iff"></a>

### Existence and the explanatory relation

[PhilLib.Religion.Cosmological](Audit.md#phillibcosmologicalpsr_iff) · **qualify** · **primary**

[Monadology](https://philosophyfaculty.ucsd.edu/faculty/rutherford/Leibniz/translations/Monadology.pdf) · Gottfried Wilhelm Leibniz · Translated text §§32 and 36–38, sufficient reason and an infinite series of contingencies.

Leibniz seeks a reason outside the contingent series even if its details continue indefinitely. Lean demands a well-founded relation to obtain a root in a nonempty domain. A root explains a specified contingent item directly only with the extra transitivity assumption.

**Competing reading**  One external source can explain every member of an infinite series while other chains descend forever. This allows the source yet defeats well-foundedness.

**Original evidence**  [sep-cosmological-argument](Bibliography.md#sep-cosmological-argument) · Sections 4 and 5.1 on grounding, contingency and the need to support an explanatory terminus.

**Results checked**  [`Cosmological.psr_iff`](../PhilLib/Religion/Cosmological.lean#L40) [Equivalent](Graph.html#PhilLib.Cosmological.psr_iff) · [`Cosmological.root_explains`](../PhilLib/Religion/Cosmological.lean#L52) · [`Cosmological.existence`](../PhilLib/Religion/Cosmological.lean#L61) [Implies](Graph.html#PhilLib.Cosmological.existence)

<a id="group-phillibdesignodds"></a>

### Likelihood over rival hypotheses

[PhilLib.Religion.Design](Audit.md#phillibdesignodds) · **qualify** · **primary**

[The Design Argument](https://www.ifac.univ-nantes.fr/IMG/pdf/Sober_The_Design_Argument.pdf) · Elliott Sober · Chapter 6, pp. 118–120, likelihood principle (LP) and vertebrate eye comparison (E).

Sober compares the probability of the data under competing explanations. PhilLib derives the odds identity and extends strict advantage to finite mixtures through disjoint case counts. The component likelihoods are inputs.

**Competing reading**  Overlapping hypotheses would double-count shared cases under addition. A likelihood for their disjunction then requires the overlap distribution.

**Original evidence**  [sep-teleological-arguments](Bibliography.md#sep-teleological-arguments) · Section 2.3 on explanatory design inferences and comparative likelihoods.

**Results checked**  [`Design.odds`](../PhilLib/Religion/Design.lean#L29) · [`Design.mix`](../PhilLib/Religion/Design.lean#L36) · [`Design.mixtures`](../PhilLib/Religion/Design.lean#L44)

<a id="group-phillibevilobstacle"></a>

### A sufficient reason for permission

[PhilLib.Religion.Evil](Audit.md#phillibevilobstacle) · **qualify** · **primary**

[The Problem of Evil and Some Varieties of Atheism](https://rintintin.colorado.edu/~vancecd/phil201/Rowe.pdf) · William L. Rowe · Pp. 335–336, note 1 and argument premises 1–2.

Rowe qualifies prevention by the costs of losing a greater good or permitting comparable harm. Lean abstracts these into one sufficient-reason predicate. Knowledge and power reduce the policy to absence of gratuitous instances, without supplying any reason in fact.

**Competing reading**  Treat preventability as existence of one cost-free feasible plan. The existence of a gratuitous evil already supplies the power needed for that instance.

**Original evidence**  [sep-evil](Bibliography.md#sep-evil) · Sections 1.1–1.4 and 2 on attributes, formulations and the distinction between incompatibility and evidence.

**Results checked**  [`Evil.obstacle`](../PhilLib/Religion/Evil.lean#L43) [Implies](Graph.html#PhilLib.Evil.obstacle) · [`Evil.attributes_iff`](../PhilLib/Religion/Evil.lean#L54) [Equivalent](Graph.html#PhilLib.Evil.attributes_iff) · [`Evil.compatible`](../PhilLib/Religion/Evil.lean#L70) [Compatible](Graph.html#PhilLib.Evil.compatible) · [`Evil.gratuitous_conflict`](../PhilLib/Religion/Evil.lean#L76) [Conflict](Graph.html#PhilLib.Evil.gratuitous_conflict)

<a id="group-phillibevilagainst_iff"></a>

### Adverse evidence without exclusion

[PhilLib.Religion.Evil](Audit.md#phillibevilagainst_iff) · **correct** · **primary**

[Pain and Pleasure: An Evidential Problem for Theists](https://secularfrontier.infidels.org/wp-content/uploads/2022/02/draper-pain-and-pleasure-an-evidential-problem-for-theists.pdf) · Paul Draper · Section I, pp. 333–334, claim C and its prima facie significance.

Draper compares theism with the hypothesis of indifference. The earlier table compares theism against its entire complement. Its posterior decrease, separation from exclusion and possible posterior majority apply to that broader comparison.

**Competing reading**  Separate indifference from the remaining alternatives. The particular likelihood comparison and posterior decrease are independent unless the residual contribution is restricted.

**Original evidence**  [sep-evil](Bibliography.md#sep-evil) · Section 3.4 on Bayesian-style probabilistic versions of the argument.

**Results checked**  [`Evil.against_iff`](../PhilLib/Religion/Evil.lean#L126) [Equivalent](Graph.html#PhilLib.Evil.against_iff) · [`Evil.exclusion_strict`](../PhilLib/Religion/Evil.lean#L138) [Strict](Graph.html#PhilLib.Evil.exclusion_strict) · [`Evil.majority_compatible`](../PhilLib/Religion/Evil.lean#L153) [Compatible](Graph.html#PhilLib.Evil.majority_compatible)

**Related comparison**  [`Evil.rival_independent`](../PhilLib/Religion/Indifference.lean#L82) [Independent](Graph.html#PhilLib.Evil.rival_independent) · [Guide](OntologyDepth.md)

<a id="groups-science"></a>

## Science

<a id="group-phillibscienceadequacydomain"></a>

### Three domains for model fit

[PhilLib.Science.Adequacy](Audit.md#phillibscienceadequacydomain) · **qualify** · **primary**

[The Scientific Image, chapter 3, To Save the Phenomena](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/vanfraassen-chap3.pdf) · Bas C. van Fraassen · Chapter 3, PDF p. 24, the paragraph introducing empirical substructures and appearances.

One model must accommodate all appearances. Lean preserves this quantifier order but compares answers by label equality. The inclusion of observed in observable questions is explicit.

**Competing reading**  Permit isomorphic representation of appearances. The same empirical structure can fit after a permutation even when a fixed-label question fails.

**Original evidence**  [sep-constructive-empiricism](Bibliography.md#sep-constructive-empiricism) · Sections 1.4–1.7 and 3.4 on aims, empirical adequacy, observability and acceptance.

**Results checked**  [`Science.Adequacy.domain`](../PhilLib/Science/Adequacy.lean#L40) [Implies](Graph.html#PhilLib.Science.Adequacy.domain) · [`Science.Adequacy.truth_iff`](../PhilLib/Science/Adequacy.lean#L45) [Equivalent](Graph.html#PhilLib.Science.Adequacy.truth_iff) · [`Science.Adequacy.truth_adequate`](../PhilLib/Science/Adequacy.lean#L54) [Implies](Graph.html#PhilLib.Science.Adequacy.truth_adequate) · [`Science.Adequacy.adequate_data`](../PhilLib/Science/Adequacy.lean#L58) [Implies](Graph.html#PhilLib.Science.Adequacy.adequate_data)

<a id="group-phillibscienceadequacybelief_implication"></a>

### Belief requirements for acceptance

[PhilLib.Science.Adequacy](Audit.md#phillibscienceadequacybelief_implication) · **qualify** · **primary**

[The Scientific Image, preface to the Greek edition](https://www.princeton.edu/~fraassen/books/pdfs/Sci_ImagePrefaceGreek.pdf) · Bas C. van Fraassen · Preface, PDF pp. 5–6, acceptance and scientific agnosticism.

Van Fraassen explicitly separates believing adequacy from disbelieving truth and recognizes pragmatic commitments in acceptance. Lean shows one pattern of agnosticism in a space of alternatives closed under implication.

**Competing reading**  A realist can also believe full truth. Requiring suspension about every unobservable would add a commitment and rule out some profiles compatible with belief in adequacy.

**Original evidence**  [sep-scientific-realism](Bibliography.md#sep-scientific-realism) · Sections 1.1–1.3 and 4.1 on aims, epistemic commitments and empiricism.

**Results checked**  [`Science.Adequacy.belief_implication`](../PhilLib/Science/Adequacy.lean#L113) [Implies](Graph.html#PhilLib.Science.Adequacy.belief_implication) · [`Science.Adequacy.withholding`](../PhilLib/Science/Adequacy.lean#L120)

<a id="group-phillibfalsificationdisjunction"></a>

### The target of a failed prediction

[PhilLib.Science.Falsification](Audit.md#phillibfalsificationdisjunction) · **qualify** · **primary**

[The Logic of Scientific Discovery](https://philomatica.org/wp-content/uploads/2023/03/Popper1934.pdf) · Karl Popper · English edition, chapter I, §6, pp. 19–20, asymmetry and auxiliary hypotheses.

Popper discusses deductive falsification and the possibility of ad hoc changes. Lean takes prediction failure as given and infers the failure of some conjunct. The minimal conflict and strict risk example are reconstructed tests.

**Competing reading**  Treat the observation report itself as revisable. Rejecting its reliability permits retention of the theory and the auxiliary set.

**Original evidence**  [sep-popper](Bibliography.md#sep-popper) · Sections 3–4 and 12 on falsifiability, accepted basic statements and the role of auxiliary hypotheses.

**Results checked**  [`Falsification.disjunction`](../PhilLib/Science/Falsification.lean#L35) [Implies](Graph.html#PhilLib.Falsification.disjunction) · [`Falsification.isolate`](../PhilLib/Science/Falsification.lean#L46) [Implies](Graph.html#PhilLib.Falsification.isolate) · [`Falsification.risk_strict`](../PhilLib/Science/Falsification.lean#L57) [Strict](Graph.html#PhilLib.Falsification.risk_strict) · [`Falsification.test_trilemma`](../PhilLib/Science/Falsification.lean#L65) [Trilemma](Graph.html#PhilLib.Falsification.test_trilemma)

<a id="group-phillibabductionwins_best"></a>

### Best among available explanations

[PhilLib.Science.Abduction](Audit.md#phillibabductionwins_best) · **qualify** · **primary**

[The Inference to the Best Explanation](https://fitelson.org/epistemology/harman_ibe.pdf) · Gilbert Harman · Pages 88–89, opening characterization of inference and comparison of alternative hypotheses.

[Consulted text](https://www.fitelson.org/125/Harman_IBE.pdf)

Harman requires comparative explanatory superiority before drawing the inference. A fixed natural score substitutes for his several considerations. Uniqueness and stability on enlargement use that substitution.

**Competing reading**  If explanatory virtues are only partially ordered, one undefeated hypothesis need not beat every rival. New candidates might also change the scores of old ones.

**Original evidence**  [sep-abduction](Bibliography.md#sep-abduction) · Sections 2 and 3.1 on explications of abduction and criticism of the available candidate set.

**Results checked**  [`Abduction.wins_best`](../PhilLib/Science/Abduction.lean#L40) [Implies](Graph.html#PhilLib.Abduction.wins_best) · [`Abduction.unique_iff`](../PhilLib/Science/Abduction.lean#L48) [Equivalent](Graph.html#PhilLib.Abduction.unique_iff) · [`Abduction.enlarge`](../PhilLib/Science/Abduction.lean#L61)

<a id="group-phillibsciencegraphdirect_iff"></a>

### Cutting incoming edges

[PhilLib.Science.Graphs](Audit.md#phillibsciencegraphdirect_iff) · **correct** · **primary**

[Causal inference in statistics: An overview](https://doi.org/10.1214/09-SS057) · Judea Pearl · Section 3, intervention equation (6) and surgery diagram. Compare pp. 133–134 on mediation.

[Consulted text](https://www.cs.columbia.edu/~blei/fogm/2020F/readings/Pearl2009a.pdf)

Pearl replaces the treatment equation and preserves other mechanisms. The original direct-edge equivalence is exact in the specified two-variable model. Eliminating a mediator can turn an indirect path into apparent direct dependence.

**Competing reading**  Hold an intermediate variable fixed by intervention or fix it at its baseline value. Either can expose a direct response that disappears from total contrasts.

**Original evidence**  [sep-causal-models](Bibliography.md#sep-causal-models) · Sections 2.3 and 3.1–3.2 on directed edges, structural equations and interventions.

**Results checked**  [`Science.Graph.direct_iff`](../PhilLib/Science/Graphs.lean#L31) [Equivalent](Graph.html#PhilLib.Science.Graph.direct_iff) · [`Science.Graph.record`](../PhilLib/Science/Graphs.lean#L47) · [`Science.Graph.cut`](../PhilLib/Science/Graphs.lean#L51)

**Related comparison**  [`Science.Mediation.independent`](../PhilLib/Science/Mediation.lean#L74) [Independent](Graph.html#PhilLib.Science.Mediation.independent) · [Guide](KnowledgeDepth.md)

<a id="group-phillibconfirmationraises_iff"></a>

### Two readings of positive evidence

[PhilLib.Science.Confirmation](Audit.md#phillibconfirmationraises_iff) · **retain** · **primary**

[Likelihoodism, Bayesianism, and Relational Confirmation](https://fitelson.org/synthese/Fitelson_final.pdf) · Branden Fitelson · PDF p. 7, the difference, ratio and likelihood-ratio measures.

For positive row and evidence totals, positive change and a likelihood advantage over the complement reduce to one determinant. The comparison uses an inequality even at a zero rival likelihood where the displayed quotient needs care.

**Competing reading**  A specific rival smaller than the complement can have a higher likelihood despite a rise in the focal hypothesis.

**Original evidence**  [sep-confirmation](Bibliography.md#sep-confirmation) · §3.3 on relevance and §3.4, condition P5 on likelihood comparisons.

**Results checked**  [`Confirmation.raises_iff`](../PhilLib/Science/Confirmation.lean#L42) [Equivalent](Graph.html#PhilLib.Confirmation.raises_iff) · [`Confirmation.favors_iff`](../PhilLib/Science/Confirmation.lean#L49) [Equivalent](Graph.html#PhilLib.Confirmation.favors_iff) · [`Confirmation.bayes_likelihood`](../PhilLib/Science/Confirmation.lean#L56) [Equivalent](Graph.html#PhilLib.Confirmation.bayes_likelihood)

<a id="group-phillibconfirmationprediction_strict"></a>

### Prediction and probability thresholds

[PhilLib.Science.Confirmation](Audit.md#phillibconfirmationprediction_strict) · **qualify** · **primary**

[Likelihoodism, Bayesianism, and Relational Confirmation](https://fitelson.org/synthese/Fitelson_final.pdf) · Branden Fitelson · PDF p. 7, probability increase and the difference measure.

The difference measure tests an increase. Lean adds a distinct majority criterion, a nontrivial probability-one prediction test and four joint witnesses. No cutoff at one half follows from the relevance measure.

**Competing reading**  Require logical entailment of the evidence. A cell of zero mass can contain a countermodel, so the table alone could no longer certify prediction.

**Original evidence**  [sep-confirmation](Bibliography.md#sep-confirmation) · §§3.1–3.3, probabilistic firmness versus positive relevance.

**Results checked**  [`Confirmation.prediction_strict`](../PhilLib/Science/Confirmation.lean#L60) [Strict](Graph.html#PhilLib.Confirmation.prediction_strict) · [`Confirmation.probability_independent`](../PhilLib/Science/Confirmation.lean#L77) [Independent](Graph.html#PhilLib.Confirmation.probability_independent)

<a id="group-phillibconfirmationcomplement_conflict"></a>

### Complement and certain evidence

[PhilLib.Science.Confirmation](Audit.md#phillibconfirmationcomplement_conflict) · **retain** · **primary**

[Likelihoodism, Bayesianism, and Relational Confirmation](https://fitelson.org/synthese/Fitelson_final.pdf) · Branden Fitelson · PDF p. 7, difference measure and complementary likelihoods.

Probability change is relative to a prior. Swapping the two rows reverses its sign. The second theorem uses evidence of probability one in this table, which can fall short of logical validity.

**Competing reading**  An absolute posterior threshold below one half permits both a hypothesis and its complement to clear it. This is a different sense of support.

**Original evidence**  [sep-confirmation](Bibliography.md#sep-confirmation) · §3.3, tautological evidence and the definition of relevance.

**Results checked**  [`Confirmation.complement_conflict`](../PhilLib/Science/Confirmation.lean#L89) [Conflict](Graph.html#PhilLib.Confirmation.complement_conflict) · [`Confirmation.tautology_neutral`](../PhilLib/Science/Confirmation.lean#L100)

<a id="group-phillibidentificationobservation_s5"></a>

### Knowledge from exact records

[PhilLib.Science.Identification](Audit.md#phillibidentificationobservation_s5) · **qualify** · **primary**

[Agreeing to Disagree](https://doi.org/10.1214/aos/1176343654) · Robert J. Aumann · Pp. 1236–1237, especially the individual knowledge condition following the proposition on p. 1237.

[Consulted text](https://www.haverford.edu/sites/default/files/Aumann1976.pdf)

Aumann identifies knowledge with containment of the information cell in the event. Here equal observations induce those cells. Recovery of a value and tests for every predicate are extra characterizations on the realized range.

**Competing reading**  If an agent cannot perform all logical tests or compute an arbitrary reconstruction, constancy on a cell need not yield usable knowledge.

**Original evidence**  [sep-logic-epistemic](Bibliography.md#sep-logic-epistemic) · §§2.3–2.4, the partition principle and indistinguishability semantics.

**Results checked**  [`Identification.observation_s5`](../PhilLib/Science/Identification.lean#L24) · [`Identification.determination_equivalent_known`](../PhilLib/Science/Identification.lean#L37) [Equivalent](Graph.html#PhilLib.Identification.determination_equivalent_known) · [`Identification.known_equivalent_tests`](../PhilLib/Science/Identification.lean#L42) [Equivalent](Graph.html#PhilLib.Identification.known_equivalent_tests) · [`Identification.known_equivalent_reconstruction`](../PhilLib/Science/Identification.lean#L52) [Equivalent](Graph.html#PhilLib.Identification.known_equivalent_reconstruction)

<a id="group-phillibidentificationstrong_equivalent_known"></a>

### Supervenience as information

[PhilLib.Science.Identification](Audit.md#phillibidentificationstrong_equivalent_known) · **qualify** · **primary**

[Weak and Global Supervenience Are Strong, manuscript](https://www.uvm.edu/~mmmoyer/papers/WSG.pdf) · Mark Moyer · Manuscript PDF pp. 3 and 13, functional formulations of individual and global supervenience.

Moyer distinguishes world-relative functions from a single function across worlds and discusses global distributions. Lean codes weak determination by adding the world label and compares whole assignments on fixed individuals. Its epistemic reading adds an ideal observer.

**Competing reading**  Use a global test invariant under bijections of individuals. Equal assignments at fixed labels examine fewer pairs and need not ensure invariance under a relabeling.

**Original evidence**  [sep-supervenience](Bibliography.md#sep-supervenience) · §§4.1 and 4.3, individual and global variants.

**Results checked**  [`Identification.strong_equivalent_known`](../PhilLib/Science/Identification.lean#L104) [Equivalent](Graph.html#PhilLib.Identification.strong_equivalent_known) · [`Identification.weak_equivalent_known`](../PhilLib/Science/Identification.lean#L110) [Equivalent](Graph.html#PhilLib.Identification.weak_equivalent_known) · [`Identification.global_equivalent_known`](../PhilLib/Science/Identification.lean#L118) [Equivalent](Graph.html#PhilLib.Identification.global_equivalent_known)

<a id="group-phillibravensscopebalance_iff"></a>

### How fixed raven prevalence constrains the shoes

[PhilLib.Science.RavenScope](Audit.md#phillibravensscopebalance_iff) · **qualify** · **primary**

[An Even Better Solution to the Paradox of the Ravens](https://fitelson.org/wason_addendum.pdf) · James Hawthorne and Branden Fitelson · July 23 manuscript, opening likelihood decomposition for a black raven and the paragraph before comparison (1).

The authors explicitly treat neutrality of observing a raven as a special case in their likelihood decomposition. Lean adds an exhaustive two-row table and positive white-raven mass. Cross multiplication permits zero black ravens in the rival row, where the full likelihood ratio can be undefined. The balance and shoe reversal are further consequences.

**Competing reading**  Let the hypothesis change the probability of drawing a raven. The extra likelihood factor may offset the color evidence and the two shoe probabilities need no longer balance.

**Original evidence**  [sep-confirmation](Bibliography.md#sep-confirmation) · §3.6, condition (i) in the raven discussion.

**Results checked**  [`Ravens.Scope.balance_iff`](../PhilLib/Science/RavenScope.lean#L208) [Equivalent](Graph.html#PhilLib.Ravens.Scope.balance_iff) · [`Ravens.Scope.raven_positive`](../PhilLib/Science/RavenScope.lean#L221) [Implies](Graph.html#PhilLib.Ravens.Scope.raven_positive) · [`Ravens.Scope.shoe_reversal`](../PhilLib/Science/RavenScope.lean#L230) [Equivalent](Graph.html#PhilLib.Ravens.Scope.shoe_reversal) · [`Ravens.Scope.raven_only_iff`](../PhilLib/Science/RavenScope.lean#L245) [Equivalent](Graph.html#PhilLib.Ravens.Scope.raven_only_iff) · [`Ravens.Scope.joint_neutrality`](../PhilLib/Science/RavenScope.lean#L256) [Equivalent](Graph.html#PhilLib.Ravens.Scope.joint_neutrality)

<a id="group-phillibravensscopeneutrality_strict"></a>

### Testing the two neutrality assumptions

[PhilLib.Science.RavenScope](Audit.md#phillibravensscopeneutrality_strict) · **qualify** · **primary**

[Ravens, Shoes and the Structure of Confirmation](https://philsci-archive.pitt.edu/27411/1/Ravens.pdf) · John Quiggin · December preprint, p. 2, §§2.1–2.2, one raven and one shoe, then sampling without replacement.

Quiggin makes the colors of one raven and one shoe independent. Learning the shoe color is then neutral about the raven. With fair colors and uniform observation order, the corresponding Lean rows are (2,1,1) and (0,1,1,2). This checks one instance of joint neutrality. The general sufficient pair, deletion witnesses and failure of necessity for positive support alone are library comparisons.

**Competing reading**  With colors assigned by drawing cards without replacement, one red card increases the chance of black on the other. Raven prevalence can stay fixed while the white shoe becomes favorable evidence.

**Original evidence**  [sep-confirmation](Bibliography.md#sep-confirmation) · §3.6, conditions (i) and (ii) and the observation attributed there to Mat Coakley.

**Results checked**  [`Ravens.Scope.neutrality_strict`](../PhilLib/Science/RavenScope.lean#L283) [Strict](Graph.html#PhilLib.Ravens.Scope.neutrality_strict) · [`Ravens.Scope.neutrality_minimal`](../PhilLib/Science/RavenScope.lean#L292) [MinimalSufficient](Graph.html#PhilLib.Ravens.Scope.neutrality_minimal)

<a id="group-phillibravenscontraposition"></a>

### Invariance under contraposition

[PhilLib.Science.Ravens](Audit.md#phillibravenscontraposition) · **retain** · **primary**

[Studies in the Logic of Confirmation (I)](https://doi.org/10.1093/mind/LIV.213.1) · Carl G. Hempel · Sections 3(b) and 4, S₁ and S₂ and the equivalence condition.

[Consulted text](https://fitelson.org/confirmation/hempel_studies_1.pdf)

The universal law and its contrapositive are logically equivalent. Lean establishes agreement at every object and transfers support via a rule respecting all such agreement on the given carrier.

**Competing reading**  Demand invariance only under logically valid rewrites. Contraposition survives, but agreement accidental to this domain need not transfer support.

**Original evidence**  [sep-hempel](Bibliography.md#sep-hempel) · §§3.1–3.2, the equivalence condition and the contrapositive presentation.

**Results checked**  [`Ravens.contraposition`](../PhilLib/Science/Ravens.lean#L31) [Equivalent](Graph.html#PhilLib.Ravens.contraposition) · [`Ravens.invariant_implies_contrapositive`](../PhilLib/Science/Ravens.lean#L60) [Implies](Graph.html#PhilLib.Ravens.invariant_implies_contrapositive)

<a id="group-phillibravenspointwise_trilemma"></a>

### Full invariance and irrelevance

[PhilLib.Science.Ravens](Audit.md#phillibravenspointwise_trilemma) · **qualify** · **primary**

[Studies in the Logic of Confirmation (I)](https://doi.org/10.1093/mind/LIV.213.1) · Carl G. Hempel · Sections 3(b)–4, noninstances and the equivalence condition.

[Consulted text](https://fitelson.org/confirmation/hempel_studies_1.pdf)

The clash involves positive instances and irrelevance of noninstances. Lean formalizes the latter as withholding positive support on one law and proves a pairwise satisfiability criterion with pointwise invariance.

**Competing reading**  Separate direct confirmation from evidence transferred along equivalent formulations. A noninstance can lack direct support and still contribute to mediated confirmation.

**Original evidence**  [sep-hempel](Bibliography.md#sep-hempel) · §3.1, the neutrality clause of Nicod's criterion and Hempel's equivalence requirement.

**Results checked**  [`Ravens.pointwise_trilemma`](../PhilLib/Science/Ravens.lean#L135) [Trilemma](Graph.html#PhilLib.Ravens.pointwise_trilemma) · [`Ravens.pointwise_trilemma_iff`](../PhilLib/Science/Ravens.lean#L147) [Equivalent](Graph.html#PhilLib.Ravens.pointwise_trilemma_iff)

<a id="group-phillibravenswhite_shoe_conflict"></a>

### White and black shoes

[PhilLib.Science.Ravens](Audit.md#phillibravenswhite_shoe_conflict) · **retain** · **primary**

[Studies in the Logic of Confirmation (I)](https://doi.org/10.1093/mind/LIV.213.1) · Carl G. Hempel · Sections 4–5, pp. 12–14, especially S₃ and confirmation by any nonraven on p. 14.

[Consulted text](https://fitelson.org/confirmation/hempel_studies_1.pdf)

The disjunctive formulation lets even a black nonraven count as a positive instance. The Lean shoe witnesses distinguish this route from contraposition. Full pointwise invariance suffices but is stronger than the particular rewrites.

**Competing reading**  With only contraposition transfer, a white shoe still confirms while a black one can be left unsupported.

**Original evidence**  [sep-hempel](Bibliography.md#sep-hempel) · §3.1, white shoes and the reformulation using a disjunctive consequent.

**Results checked**  [`Ravens.white_shoe_conflict`](../PhilLib/Science/Ravens.lean#L221) [Conflict](Graph.html#PhilLib.Ravens.white_shoe_conflict) · [`Ravens.black_shoe_support`](../PhilLib/Science/Ravens.lean#L228)

<a id="groups-social"></a>

## Social

<a id="group-phillibsocialchoicearrow"></a>

### Arrow on strict ballots

[PhilLib.Social.Arrow](Audit.md#phillibsocialchoicearrow) · **correct** · **primary**

[A Difficulty in the Concept of Social Welfare](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Kenneth J. Arrow · Opening ordering assumptions and the discussion of Condition 3, PDF p. 11.

Arrow explicitly distinguishes preference in either direction and indifference. Projection follows in the strict subdomain. With weak reports, the proof by restriction and a spare alternative still yields decisiveness on every strict comparison. The variant uses strict unanimity.

**Competing reading**  A fixed priority order can break a dictator’s ties. It satisfies both-direction independence and unanimity but copies no voter, even when everybody is indifferent.

**Original evidence**  [sep-social-choice](Bibliography.md#sep-social-choice) · Sections 3.1–3.2, the Arrow framework and impossibility conditions.

**Results checked**  [`SocialChoice.arrow`](../PhilLib/Social/Arrow.lean#L261) [Equivalent](Graph.html#PhilLib.SocialChoice.arrow) · [`SocialChoice.arrow_conflict`](../PhilLib/Social/Arrow.lean#L281) [Conflict](Graph.html#PhilLib.SocialChoice.arrow_conflict)

**Related comparison**  [`SocialChoice.Weak.projection_strict`](../PhilLib/Social/WeakArrow.lean#L154) [Strict](Graph.html#PhilLib.SocialChoice.Weak.projection_strict) · [Guide](PracticeDepth.md)

<a id="group-phillibsocialchoicegibbard"></a>

### Strategy-proofness with full range

[PhilLib.Social.Strategy](Audit.md#phillibsocialchoicegibbard) · **qualify** · **primary**

[Manipulation of Voting Schemes: A General Result](https://kylewoodward.com/blog-data/pdfs/references/gibbard-econometrica-1973A.pdf) · Allan Gibbard · Voting schemes and the corollary, p. 595.

Manipulability competes with dictatorship once there are at least three attainable results. The proof derives the top-choice characterization and the deviating report using strict, freely chosen orders and an onto rule.

**Competing reading**  When only two alternatives are attainable, a majority threshold can be truthful without following a single voter. Ties also make the output of a best-choice correspondence ambiguous.

**Original evidence**  [sep-social-choice](Bibliography.md#sep-social-choice) · Section 3.5, resoluteness, range and individual manipulation.

**Results checked**  [`SocialChoice.gibbard`](../PhilLib/Social/Strategy.lean#L212) [Equivalent](Graph.html#PhilLib.SocialChoice.gibbard) · [`SocialChoice.top_strategy`](../PhilLib/Social/Strategy.lean#L196) [Implies](Graph.html#PhilLib.SocialChoice.top_strategy) · [`SocialChoice.strategy_iff`](../PhilLib/Social/Strategy.lean#L226) [Equivalent](Graph.html#PhilLib.SocialChoice.strategy_iff) · [`SocialChoice.manipulation`](../PhilLib/Social/Strategy.lean#L237) [Implies](Graph.html#PhilLib.SocialChoice.manipulation)
