# Fidelity review of the existing library

[Scope register](Audit.md) · [Literature by author](Bibliography.md#author-index) · [Review procedure](../FORMALIZATION_GUIDELINES.md) · [Theory register](Theories.md)

## Attribution by theorem

The [complete data](Attributions.json) cover the full [current theorem inventory](Derivations.md). The [349 groups previously supported by primary formulations](../catalog/primary-baseline.json) contain 1083 results. The cited works directly attest 32, another 312 reconstruct published arguments, and 739 are local deductions. In 127 groups a work supplies context for the reading and every inference is local. Another 184 groups mix attributed and local results. Among the 648 indexed comparisons in this round, the corresponding counts are 8 attested, 175 adapted and 465 local.

For example, [the conditional in Table 3](Derivations.md#origin-phillibmixedstandardsclosed) already detaches in Hazen and Pelletier. Comparing that operation to material detachment across four regimes is a separate claim. [Variable sharing for B](Derivations.md#origin-phillibrelevancetwin_pattern) is explicitly discussed by Standefer. The library proves it by constructing a pointed frame in the simplified semantics. For [the zero criterion](Derivations.md#origin-phillibabstractionequinumerous_equivalence), use §75 of the complete German text. The English reader summarizes that part. The historical bibliography key `cohen-2005` is retained for link stability. Its linked chapter and page references follow the 2014 second edition.

Existing passage checks, including translations and indexed excerpts, informed this assessment. The review does not imply a fresh reading of every complete work. When a text supports the question alone, the theorem has no attributed source. An unresolved flag would withhold attribution pending a specific historical check. The absence of such flags cannot establish originality or exhaustiveness.

## Countermodel review

The [further records](Countermodels.md) cover all 126 argument entries outside the eleven classic records. They distinguish 8 published witnesses, 44 reconstructions, 62 local constructions and 12 checks on scope. Their 130 client examples include changes to domains, observational granularity and allowed interpretations. Nine [additional tests](../PhilLibTest/WitnessTransfer.lean) examine transfer itself.

Read the access labels with the locators. A reference can supply the question or an alternative reading even when the witness is local. Searchable transcripts preserve surrounding text but may contain recognition errors. Check formulas and tables against the page images before quoting them. Chisholm’s original four statements were checked through a quotation alongside a later formal treatment. Historical priority and independent validation are open.

## Earlier derivation review

The [derivation index](Derivations.md) follows the [244 groups formerly classified as internal](../catalog/internal-baseline.json). Of their 707 theorems, 14 have direct support for the statement or witness, 125 adapt a published argument and 568 are local deductions. In 82 of the 93 groups with a credited result, some other results are local. Of the 151 entirely local groups, 105 cite a work for context and 46 use definitions or earlier proofs alone. No classification establishes priority.

The [five follow-up groups](DerivationCases.md) add 24 theorems outside the fixed cohort. Another seven groups cover [12 results on weaker assumptions](Assumptions.md#reusable-results). The [implicit assumptions review](Implicit.md#reusable-results) adds 16 results in 14 groups. The [classic cases](CaseFidelity.md) add 71 results in 31 groups. Ten reconstruct arguments in the primary texts. The remaining 61 deductions include converse implications, finite models and tests of alternative assumptions. The [witness review](Countermodels.md) adds five groups with twelve results. One reproduces Aumann’s printed four-state example. Eleven are library deductions concerning agreement, admissible urn compositions or [transfer](WitnessTransfer.md). The [alignment pass](Alignment.md) adds 37 local deductions in fifteen groups. The [matrix cells](Matrix.md) are separate client proofs. The [current checks](Audit.md) include later work on shared proof rules and semantic interfaces. Group counts cannot measure how many individual statements appear in the literature. For instance, Ellsberg’s [preference pattern](Derivations.md#origin-phillibdecisionurnsure_conflict) gives an incompatibility. The stronger conflict in Lean also needs two realizability proofs.

## Scope and assumptions

The [semantic audit](SemanticAudit.md) examines one commitment and a concrete probe per module, with a structural inventory of all comparison types. [Ten classic cases](CaseFidelity.md) have dedicated reconstructions. The two Gettier arguments are separate, giving 11 [case records](CaseStudies.json) with 56 compiled tests. The records link 24 comparisons. They cover this selection from the wider [argument index](Concepts.md#arguments-and-examples). [Compiled tests](../PhilLibTest/SemanticsAudit.lean) check selected changes to premises. The [assumption review](Assumptions.md) gives specific tests for every comparison with a proof binder or a direct subtype carrier. Necessity is claimed only where a converse is proved for the indicated class. The [remaining comparisons](Implicit.md) each have an interpretation, a traced dependency and at least one linked test. The records flag a focal commitment. Further restrictions can occur in the same definition or elsewhere in the model.

For example, [the finite roll argument](Implicit.md#implicit-phillibsocialchoicestrategy_monotone) can be recast using a finite list of changed reports. On an arbitrary electorate, preserving the winner under every such rise is equivalent to immunity to unilateral manipulation. An infinite electorate can violate global monotonicity even when every unilateral change leaves the outcome fixed. The ballot type still requires strict rankings on an unrestricted domain.

In [revision semantics](Implicit.md#implicit-philliblanguagerevisiontruthuniform_agreed), distinguish a deadline shared by all sentences from a deadline shared by all initial assignments for one sentence. A countable chain can transmit the first positive signal after arbitrarily many steps. A second name remembers that it has arrived. The chosen sentence then remains false. Agreement across starts therefore does not guarantee a common deadline even for one sentence.

## Group review

The [group review](GroupReview.md) follows all 186 groups that relied on secondary literature at the start of this pass. The [baseline](../catalog/secondary-baseline.json) preserves their 576 named theorems, earlier sources and original scope notes. The earlier figure of 185 predates the group on [knowledge across agents and dates](GroupReview.md#group-phillibepistemologyever_sound).

Each reassessment identifies a particular formulation, the proof assumptions and an alternative reading. A primary classification applies to that formulation alone. It can rely on a translation, an indexed passage or a later author's own formalization. The goal is to locate the premise being tested. An excerpt warrants only the claim it supports. A citation alone cannot certify a model. All 186 groups now identify a primary formulation. In [Fitch's argument](KnowledgeDepth.md#can-every-observer-miss-something-without-missing-the-same-thing), the numbered prose in a scan transcription supports the quantifier distinction. The reconstruction of the converse and the effects of restricting the domain of propositions require additional arguments.

The [new tests of the interpretations](../catalog/checks/depth.json) add 38 groups. At that stage, 349 groups identified a primary passage and 244 recorded internal deductions. Each of the 20 corrections in the baseline cohort links to a formal comparison. A correction may concern an attribution, an omitted distinction or a model restriction. All independent approvals remain pending.

| Guide | Question |
| --- | --- |
| [Logic and language](MeaningDepth.md) | Which restrictions on admissible truths block the knowability argument? |
| [Knowledge and science](KnowledgeDepth.md) | Can a reporting cycle turn a hearer into its own source? |
| [Metaphysics and related fields](OntologyDepth.md) | Can every pair of stages exhibit strict growth even though no new entity appears at a limit? |
| [Practical philosophy](PracticeDepth.md) | Is a victim harmed by the very involvement an agent uses to attain a goal? |

## Entry-level review

The [entry-by-entry review](SourceReview.md) follows one focal comparison in each of the 179 scoped entries. Follow a proof for the Lean assumptions, the diagram for the relation and the guide for the intended reading. The source notes distinguish an author’s formulation from extra assumptions of the reconstruction. Where a source was available only through an excerpt, translation, abstract or subsequent formalization, its scope is correspondingly narrower. A primary entry need not establish historical priority. The label describes the cited formulation. For instance, the [LC note](SourceReview.md#review-lc) checks a later study of cyclic axioms and leaves the original matrix proof open. The [Fitch note](SourceReview.md#review-knowability) distinguishes the original existential claims from a later equivalence involving two modalities. The [comparison calculus](SourceReview.md#review-comparisons) is an internal definition.

The [entry-review group records](../catalog/checks/review.json) cover 154 theorems in 56 groups. These results include 122 comparisons. A revision can affect more than one entry. Entries, comparisons and interpretive groups count different things. The entry reviews are separate from the older group-level checks below.

| Guide | Example of a boundary to test |
| --- | --- |
| [Logic and language](MeaningReview.md) | When there are no closest antecedent worlds, a minimum test and a threshold test can disagree. |
| [Knowledge, science and decision](KnowledgeReview.md) | An announcement can resolve whether a claim holds by making it false. |
| [Metaphysics, mind, mathematics and religion](OntologyReview.md) | A fundamental ground can coexist with an infinite chain of further grounds. |
| [Action, ethics, social choice, politics and aesthetics](PracticeReview.md) | Numbers can change rescue permissions even when neither plan has a larger maximum complaint. |

## Earlier snapshots and method

The counts below describe the evidence at the time of each pass. The linked files carry the current assessments. Consult the [original cohort](../catalog/secondary-baseline.json) for superseded secondary checks.

The first pass covers the 594 named theorems present before the four new semantic modules. Each theorem was considered with its definitions and the other theorems in the same interpretive group. The unit of assessment is the group. An action concerns the prose surrounding the result. It does not count false theorems or independently verified source attributions.

| Files in scope | Groups | Named theorems | Primary | Secondary | Internal | Retain | Qualify | Correct |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [Logic and language](../catalog/checks/logic.json) | 51 | 164 | 13 | 19 | 19 | 35 | 15 | 1 |
| [Epistemology, decision and science](../catalog/checks/knowledge.json) | 65 | 200 | 31 | 17 | 17 | 47 | 15 | 3 |
| [Metaphysics, mind, ethics, mathematics and religion](../catalog/checks/other.json) | 72 | 230 | 24 | 21 | 27 | 50 | 20 | 2 |
| Original inventory | 188 | 594 | 68 | 57 | 63 | 132 | 50 | 6 |

The [new semantic interfaces](Semantics.md) contribute another 40 theorems in [12 groups](../catalog/checks/foundations.json). The running totals in [Audit.md](Audit.md) include those additions. The 0.2.0 API compatibility baseline has a different purpose and covers the earlier 464 theorems plus 398 other declarations.

The [first P2 scope records](../catalog/checks/p2.json) add 232 theorems in 83 groups across four subjects. Four groups identify primary passages, 36 use secondary expositions and 43 document internal deductions.

The [P2 completion records](../catalog/checks/p2-completion.json) add 317 theorems in 97 groups. Of these, 17 identify primary passages, 37 use secondary expositions and 43 document internal deductions. The [P2 guide](P2.md) links each of the 25 newly covered entries to a representative theorem. Both rounds record an initial qualification with each new group. The six corrections below belong to the original inventory. A retained reading remains open to independent review.

The [core relation records](../catalog/checks/core-relations.json) group 21 internal deductions for [seven existing entries](CoreRelations.md). The [expansion records](../catalog/checks/expansion.json) cover 322 theorems in 108 groups. Fourteen groups cite primary passages, 48 cite secondary expositions and 46 describe internal deductions. Each of the [52 additional entries](Expansion.md) has a comparison with its own assumptions. That snapshot had 499 groups. A source locator supports interpretation and a Lean proof establishes the formal statement. Independent assessment of their fit remains open.

| Subject | What the examples test | Boundary of the reading |
| --- | --- | --- |
| [Logic](LogicP2.md) | [Inclusion of theorem sets, binding and counterframes](../PhilLibTest/LogicP2.lean) | A correspondence for validating frames leaves completeness open. Quantifier rules depend on the policy for empty names. |
| [Epistemology](EpistemologyP2.md) | [False lemmas, mental duplicates, evidence and context shifts](../PhilLibTest/EpistemologyP2.lean) | A chosen reliability sample and threshold can affect agreement. A structural regress alone gives no criterion of warrant. |
| [Metaphysics](MetaphysP2.md) | [Singletons, coincident matter, temporal slices and replicas](../PhilLibTest/MetaphysP2.lean) | The judgment of inessentiality is supplied. The slice model fixes atemporal parthood. |
| [Language](LangRelations.md) | [Indexicals, naming, Twin Earth and conjunct order](../PhilLibTest/LangRelations.lean) | The models separate contribution from rigidity and context update from licensing. |

A primary locator identifies the passage relevant to the indicated interpretation or motivation. A secondary locator identifies an exposition, survey or textbook. Internal groups document a dependency, generalization, witness or application within the library. Some extensions of an author's examples are local reconstructions even when the example has a primary locator. The index records one principal basis per group. Other sources on the module page are contextual.

## Six corrected readings

| Result | Revised scope | Regression evidence |
| --- | --- | --- |
| [Fitch substitution](Audit.md#phillibepistemologymoore_unknowable) | Blocking a syntactic expression may still leave the Moore proposition among the valuations of an atom. Check the quantifier over interpretations. | [Knowability tests](../PhilLibTest/KnowledgeFidelity.lean) |
| [Observation refinement](Audit.md#phillibidentificationrefinement_equivalent_knowledge) | Preservation of every boxed predicate at a point is a different judgment from identification of one target throughout a model. | [Measurement tests](../PhilLibTest/KnowledgeFidelity.lean) |
| [Irrelevance in the raven case](Audit.md#phillibravenspointwise_trilemma) | A lack of positive support allows a negative update. Probabilistic neutrality requires a separate equality. | [A negative update](../PhilLibTest/KnowledgeFidelity.lean) |
| [Failure of explosion](Audit.md#phillibmanyvaluedexplosion_of_noglut) | A glut in a premise and an unsupported conclusion suffice in the example. FDE permits a gap at the conclusion as well as a false-only value. | [Valuation tests](../PhilLibTest/LogicFidelity.lean) |
| [Critical-level reversal](Audit.md#phillibpopulationlarger_critical_total) | The lower bound on c for adding one positive integer life cannot be generalized to arbitrary pairs of populations. The latter can reverse at c = 1. | [Population tests](../PhilLibTest/OtherFidelity.lean) |
| [Rival modal possibilities](Audit.md#phillibontologicalpremises_conflict) | The binary conflict quantifies over globally stable propositions. The separate three-way result tests stability at a point. | [Frame tests](../PhilLibTest/OtherFidelity.lean) |

The remaining qualifications appear beside each group with the assumptions that motivated them. Inspect the [client tests](../PhilLibTest/Semantics.lean) for additional cases involving empty domains, global hypotheses, non-surjective maps and language changes.

## Limits of this evidence

The process was AI-assisted. It gives no independent human approval. A library proof checks the stated formal consequence under its hypotheses. Fidelity to a text additionally requires checking the edition, quantifiers, rival interpretations and scope of the formal vocabulary. For follow-up, check the credited results against the cited editions and independently assess the reconstruction choices. Record dissent and approval through the [review form](reviews/README.md).
