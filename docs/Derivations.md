# Where the results come from

[Source data](Attributions.json) · [Five worked cases](DerivationCases.md) · [Method](Fidelity.md) · [Scope checks](Audit.md) · [Bibliography](Bibliography.md)

Every theorem has a classification. A reference may motivate the vocabulary without supplying the comparison. Read each theorem on its own line. Statements depend on the hypotheses in the linked Lean source. This AI-assisted review awaits independent assessment.

- **Attested** means the work gives the result or the specific witness used here, allowing changes of notation. It need not be the first source or use the Lean proof.
- **Adapted** means a published result or argument has been reconstructed with a change of language, assumptions or scope.
- **Local** assigns responsibility for the inference to PhilLib. This includes auxiliary steps, comparisons and witnesses for which the reference supplies at most context. There is no claim of novelty or priority.
- **Unresolved** flags a specific historical attribution for further investigation. The cited work is background pending confirmation. The proof remains checkable.

The two baselines preserve the checks before each review. Additions are tracked separately. Mixed counts groups with at least one attested or adapted result and at least one local inference. Each area below includes all rounds.

| Groups by round or area | Groups | Results | Attested | Adapted | Local | Unresolved | Mixed |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [Previously internal](../catalog/internal-baseline.json) | 244 | 707 | 14 | 125 | 568 | 0 | 82 |
| [Previously primary](../catalog/primary-baseline.json) | 349 | 1083 | 32 | 312 | 739 | 0 | 184 |
| [Follow-up](#origins-follow-up) | 113 | 282 | 2 | 13 | 267 | 0 | 10 |
| Total | 706 | 2072 | 48 | 450 | 1574 | 0 | 276 |

| Groups by round or area | Groups | Results | Attested | Adapted | Local | Unresolved | Mixed |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [Action](#origins-action) | 15 | 40 | 0 | 5 | 35 | 0 | 4 |
| [Aesthetics](#origins-aesthetics) | 7 | 19 | 0 | 3 | 16 | 0 | 3 |
| [Decision](#origins-decision) | 26 | 69 | 0 | 13 | 56 | 0 | 10 |
| [Epistemology](#origins-epistemology) | 122 | 342 | 10 | 84 | 248 | 0 | 56 |
| [Ethics](#origins-ethics) | 57 | 158 | 4 | 20 | 134 | 0 | 16 |
| [Foundations](#origins-foundations) | 18 | 55 | 2 | 7 | 46 | 0 | 4 |
| [Language](#origins-language) | 92 | 251 | 7 | 67 | 177 | 0 | 40 |
| [Law](#origins-law) | 7 | 20 | 0 | 1 | 19 | 0 | 1 |
| [Logic](#origins-logic) | 123 | 392 | 13 | 82 | 297 | 0 | 41 |
| [Metaethics](#origins-metaethics) | 9 | 28 | 0 | 5 | 23 | 0 | 3 |
| [Metaphysics](#origins-metaphysics) | 88 | 271 | 7 | 49 | 215 | 0 | 35 |
| [Mind](#origins-mind) | 33 | 91 | 1 | 22 | 68 | 0 | 13 |
| [PhilosophyOfMathematics](#origins-philosophyofmathematics) | 19 | 55 | 3 | 18 | 34 | 0 | 9 |
| [Politics](#origins-politics) | 9 | 25 | 0 | 8 | 17 | 0 | 4 |
| [Religion](#origins-religion) | 16 | 56 | 0 | 13 | 43 | 0 | 6 |
| [Science](#origins-science) | 46 | 139 | 1 | 28 | 110 | 0 | 22 |
| [Social](#origins-social) | 19 | 61 | 0 | 25 | 36 | 0 | 9 |

## Attribution of comparisons

Only declarations with an indexed comparison as their conclusion enter this table. Combine the relation and attribution filters in the [graph](Graph.html). A follow-up link indicates a shared question and carries no entailment.

| Relation | Results | Attested | Adapted | Local | Unresolved |
| --- | ---: | ---: | ---: | ---: | ---: |
| Compatible | 10 | 0 | 2 | 8 | 0 |
| Conflict | 76 | 0 | 17 | 59 | 0 |
| Equivalent | 491 | 3 | 107 | 381 | 0 |
| Implies | 148 | 3 | 43 | 102 | 0 |
| Incomparable | 2 | 0 | 0 | 2 | 0 |
| Independent | 57 | 0 | 2 | 55 | 0 |
| MinimalConflict | 5 | 0 | 1 | 4 | 0 |
| MinimalSufficient | 1 | 0 | 0 | 1 | 0 |
| Reversal | 13 | 0 | 2 | 11 | 0 |
| Separates | 35 | 0 | 12 | 23 | 0 |
| Strict | 235 | 3 | 50 | 182 | 0 |
| Trilemma | 30 | 0 | 16 | 14 | 0 |
| Total | 1103 | 9 | 252 | 842 | 0 |

## Open attribution questions

No result currently carries this flag. Priority and the provenance of local proofs remain open.

<a id="origins-follow-up"></a>

## Follow-up groups

[When the description includes knowledge](Derivations.md#origin-phillibevidencebase_iff) · [Conservativity without expansion of each model](Derivations.md#origin-phillibsemanticstranslationconservative_iff) · [Rational monotonicity and disjunctive rationality](Derivations.md#origin-phillibdefeasiblerational_disjunctive) · [Consistency, uniqueness and grounded names](Derivations.md#origin-philliblanguagefixedpointtruthfixed_on_grounded) · [Shared ties and independent rankings](Derivations.md#origin-phillibinteractionsties_flat) · [Local tests of the two possibility arguments](Derivations.md#origin-phillibontologicalstable_along) · [A common recommendation in the two-box table](Derivations.md#origin-phillibnewcombrecommendation_conflict_iff) · [The boundary of a positive critical charge](Derivations.md#origin-phillibpopulationcritical_total_reversal_iff) · [A weaker transfer requirement for the white shoe](Derivations.md#origin-phillibnicodwhite_shoe_conflict_iff) · [Return paths and the two Barcan schemata](Derivations.md#origin-phillibquantifiedequivalence_iff_return) · [Reversed bridges with only serial belief](Derivations.md#origin-phillibepistemologybeliefscopereversed_conflict_iff) · [When the two inventory policies can coincide](Derivations.md#origin-phillibinventoryjoint_range_iff) · [Preserving adopted descriptions](Derivations.md#origin-phillibintentionpreserves_iff) · [Eligibility and alternative possibilities](Derivations.md#origin-phillibagencyeligible_conflict_iff) · [Incompatible code recommendations](Derivations.md#origin-phillibconsequencesteaching_conflict_iff) · [When counting changes permission](Derivations.md#origin-phillibcomplaintsrescue_strict_iff) · [A variable ranking for borrowing](Derivations.md#origin-phillibuniversallawborrowing_conflict_iff) · [Proper narrowing of readings](Derivations.md#origin-phillibstatutenarrowing_iff) · [Defeated and surviving directives](Derivations.md#origin-phillibrecognitionauthority_strict_iff) · [Actual totality and error](Derivations.md#origin-phillibmoralclaimsno_success_iff) · [Testing scope with the description itself](Derivations.md#origin-philliblanguagedescriptionsingle_test_iff_rigid) · [The last instant in finite time](Derivations.md#origin-phillibltlfinite_endpoint) · [One possible mediator setting](Derivations.md#origin-phillibsciencemediationeffects_of_subsingleton) · [Finite changes in an unrestricted electorate](Derivations.md#origin-phillibsocialchoicestrategy_iff_finite_changes) · [Unilateral immunity without global monotonicity](Derivations.md#origin-phillibsocialchoiceinfinite_separation) · [Eventual agreement without a common bound](Derivations.md#origin-philliblanguagerevisiontruthagreed_without_uniform) · [Acceptance and deductive support](Derivations.md#origin-phillibfalselemmasstep_jtb) · [Changing the winner’s pocket](Derivations.md#origin-phillibfalselemmasjobvary_count) · [Three accepted disjunctions](Derivations.md#origin-phillibfalselemmascitiesthree_inferences) · [Which alternatives survive reduction](Derivations.md#origin-phillibfalselemmascitiesknowledge_iff) · [From perceptual cues to a relevant rival](Derivations.md#origin-phillibfalselemmasbarncue_reduction) · [Exemplars and extension](Derivations.md#origin-philliblanguageexternalismwaterextension_iff) · [From different classes to meaning](Derivations.md#origin-philliblanguageexternalismwaterchemical_variation) · [Forecast and delayed settlement](Derivations.md#origin-phillibnewcombforecast_payoff) · [Holding prediction accuracy fixed](Derivations.md#origin-phillibnewcombrecover_forecast) · [Hit rates and full-box rates](Derivations.md#origin-phillibnewcombcorrectness_value) · [Fallible warning and intervention](Derivations.md#origin-phillibagencymissed_alarm_iff) · [Responsibility in the comparison case](Derivations.md#origin-phillibagencystandby_trilemma) · [Transmission through a teacher](Derivations.md#origin-philliblanguagegodelschmidtcommon_history) · [Unique discovery and mistaken attribution](Derivations.md#origin-philliblanguagegodelschmidtdescription_iff) · [Changes in public credit and discovery](Derivations.md#origin-philliblanguagegodelschmidtpublic_credit) · [Deliberate reference fixing](Derivations.md#origin-philliblanguagegodelschmidtfresh_naming_iff) · [Trial outcomes and centered conditioning](Derivations.md#origin-phillibsleepingbeautywaking_coherent) · [When the Monday announcement raises credence](Derivations.md#origin-phillibsleepingbeautymonday_increase_iff) · [Two applications of the fair toss prior](Derivations.md#origin-phillibsleepingbeautyfair_weights) · [A half at both stages](Derivations.md#origin-phillibsleepingbeautyboth_halves_iff) · [The time at which a fact obtains](Derivations.md#origin-phillibmarymissing_fact) · [Skills and factual knowledge on first seeing red](Derivations.md#origin-phillibmarytomato_release) · [The disputed premise of the knowledge argument](Derivations.md#origin-phillibmaryknowledge_trilemma) · [Following the program and answering the stories](Derivations.md#origin-phillibchineseroomrules_strict) · [The ledger and memorized records](Derivations.md#origin-phillibchineseroominternalization) · [Who understands after internalization?](Derivations.md#origin-phillibchineseroomsystems_trilemma) · [One plank per repair](Derivations.md#origin-phillibtheseusone_at_a_time) · [The builder’s inventory](Derivations.md#origin-phillibtheseusdisjoint_hulls) · [Opposing judgments about survival](Derivations.md#origin-phillibtheseusservice_model) · [Two ships at the final date](Derivations.md#origin-phillibtheseusreassembly_trilemma) · [Transfer along actual deductions](Derivations.md#origin-phillibfalselemmasleast_basis) · [A representative for each required region](Derivations.md#origin-phillibcomparisonseparation_iff_hits) · [A fixed failure and the uniform demand](Derivations.md#origin-phillibcomparisonall_separations_iff) · [Transporting indistinguishable pairs](Derivations.md#origin-phillibcomparisontransfer_pair) · [The original four equiprobable states](Derivations.md#origin-phillibagreementoriginalfour_state) · [Full urn compositions and the two strict preferences](Derivations.md#origin-phillibdecisionurnbag_score) · [Two projections of a comparison](Derivations.md#origin-phillibsemanticsalignmentforward_iff) · [Recoverability and uniqueness](Derivations.md#origin-phillibsemanticsalignmentrepresentable_iff) · [Shared intermediate descriptions](Derivations.md#origin-phillibsemanticsalignmentjoin_forward) · [Extending process assessments](Derivations.md#origin-phillibstandardsextension_iff) · [One cutoff or every cutoff](Derivations.md#origin-phillibstandardsall_cutoffs_iff) · [One term for counterpart predication](Derivations.md#origin-philliblanguagedesignationgraph_iff) · [Displacement versus designation](Derivations.md#origin-philliblanguagedesignationstable_iff) · [Recovering ties from strict comparisons](Derivations.md#origin-phillibpreferencescomplete_iff) · [Maximizing at certainty](Derivations.md#origin-phillibpreferencessure_above) · [Ordinal information under risk](Derivations.md#origin-phillibpreferencesrisk_strict) · [Live alternatives and scientific belief](Derivations.md#origin-philliblanguagebeliefcontentprofile_iff) · [From information states to point belief](Derivations.md#origin-philliblanguagebeliefcontentprojected_iff) · [Positive support and consequence](Derivations.md#origin-phillibmanyvaluedsupports_iff) · [Two tests of object-language negation](Derivations.md#origin-phillibmanyvaluedexclusion_iff) · [Numerical reports and sampled rates](Derivations.md#origin-phillibstandardsrate_roundtrip) · [Gluts and a subsingleton vocabulary](Derivations.md#origin-phillibmanyvaluedall_glut) · [Vocabulary thresholds for strictness and independence](Derivations.md#origin-phillibmanyvaluedtwo_letter_explosion) · [Updating on a day signal](Derivations.md#origin-phillibsleepingbeautyannouncement_specializes) · [Ticket frequency and fair prices](Derivations.md#origin-phillibsleepingbeautyschedule_ratio) · [The exact information in a comparison](Derivations.md#origin-phillibcomparisonmatrix_iff) · [Representation of a pair of verdicts](Derivations.md#origin-phillibcomparisonmatrix_transfer) · [Modal tests at two evaluation points](Derivations.md#origin-phillibbox_elim_iff_edge) · [Ordered paths and modal return](Derivations.md#origin-phillibdiamond_mp) · [Recovery from a fixed observation](Derivations.md#origin-phillibdeterminespullback) · [Disagreement within a fiber](Derivations.md#origin-phillibdeterminesnot_iff) · [Partial comparisons and restrictions of a ranking](Derivations.md#origin-phillibsocialchoicepreferenceasym_of_irrefl_trans) · [Local scores and undefeated alternatives](Derivations.md#origin-phillibsocialchoicepreferenceundefeated_on_iff) · [Adding a clause to a reading](Derivations.md#origin-phillibcomparisoncompatiblecongr) · [Conflict under reinterpretation](Derivations.md#origin-phillibcomparisonconflict_iff_of_instances) · [Inclusion and universal tests](Derivations.md#origin-phillibcomparisonuniversal_iff_subset) · [Two indispensable premises](Derivations.md#origin-phillibcomparisonminimalsufficient_pair_iff) · [Restricting deletion witnesses](Derivations.md#origin-phillibcomparisonminimalconflictpullback_iff) · [Coverage and exact agreement on comparisons](Derivations.md#origin-phillibcomparisoncoversregionsof_surjective) · [Comparisons across aligned interpretations](Derivations.md#origin-phillibsemanticsalignmentcompare) · [Profiles of unary tests](Derivations.md#origin-phillibpredicationpredicate_eq_iff) · [Representing both arguments of a relation](Derivations.md#origin-phillibpredicationrelation_iff) · [Binary relations on unary profiles](Derivations.md#origin-phillibidentityspheresno_invariant_representation) · [Observation windows and temporal succession](Derivations.md#origin-phillibtimeduring_followedby) · [Recoding dated occurrences](Derivations.md#origin-phillibtimeduring_map_iff) · [Equality of modal information](Derivations.md#origin-phillibepistemologyboxat_eq_iff) · [Effective ranges of knowledge and justified true belief](Derivations.md#origin-phillibgettierknows_iff_box) · [Evidence, support and proper basing](Derivations.md#origin-phillibevidenceevidentialist_box_iff) · [Intentions across action descriptions](Derivations.md#origin-phillibintentionintendedmap_iff) · [Responsibility from a limited description](Derivations.md#origin-phillibagencyattribution_iff) · [Finite paths and invariant propositions](Derivations.md#origin-phillibframereachpropagate) · [Return paths with an optional outer witness](Derivations.md#origin-phillibquantifiedequivalence_iff_return_if_inhabited) · [Restricted consequents and observational agreement](Derivations.md#origin-phillibcounterfactualcemfor_iff) · [When reducing the tests strictly weakens CEM](Derivations.md#origin-phillibcounterfactualcemfor_equivalent) · [Recovering the full row](Derivations.md#origin-phillibsuccessortestsreport_box) · [Recovering a selection verdict](Derivations.md#origin-phillibsuccessortestsrecoverscem_of_rows) · [Finite coverage and Boolean operations](Derivations.md#origin-phillibsuccessortestsbooleantestsexcepton)

<a id="origins-action"></a>

## Action

[When historical alternatives are required](Derivations.md#origin-phillibhistoriescontroller) · [Determinism and the resolution of actions](Derivations.md#origin-phillibhistoriessettled_iff) · [Ownership and the standby controller](Derivations.md#origin-phillibhistoriessource_strict) · [Initial exercise and downstream consequence](Derivations.md#origin-phillibinitiationevent_iff) · [Exclusion of co-causes](Derivations.md#origin-phillibinitiationindependent) · [Intentions across action descriptions](Derivations.md#origin-phillibintentionintendedmap_iff) · [Flipping the switch](Derivations.md#origin-phillibintentionaim_strict) · [Possible elaborations of a plan](Derivations.md#origin-phillibintentionkeeps) · [Intention through means and ends](Derivations.md#origin-phillibintentionleast) · [Preserving adopted descriptions](Derivations.md#origin-phillibintentionpreserves_iff) · [A result unknown to the agent](Derivations.md#origin-phillibintentionsame_plan) · [Unsettled means on a journey](Derivations.md#origin-phillibintentiontrain_iff) · [Factual motivation and causal deviance](Derivations.md#origin-phillibreasonsnondeviance) · [Reasons available and reasons followed](Derivations.md#origin-phillibreasonsoverlap_strict) · [Rationalization under a description](Derivations.md#origin-phillibreasonsplan_iff)

<a id="origin-phillibhistoriescontroller"></a>

### When historical alternatives are required

[Scope and interpretation](Audit.md#phillibhistoriescontroller)

**Earlier basis**  Apply determination to the action readout and realize each pair of commitments in binary histories.

**Context only**  [frankfurt-1969-2](Bibliography.md#frankfurt-1969-2) · [Work](https://iweb.langara.ca/rjohns/files/2016/10/frankfurt_pap_edited.pdf) · Abridged reprint, pp. 1–2, principle of alternate possibilities and the Black and Jones case, indexed text.

Frankfurt describes a controller prepared to intervene who can secure the action without intervening on the actual path.

**Assessment**  The controller equivalence is a translation between two Boolean encodings. The separate historical trilemma requires fixed past and laws to determine the future, alternatives for responsibility, and some actual attribution. Dropping the last permits empty attribution. This is a test of an alternative requirement Frankfurt challenges.

- **local** · [`Histories.controller`](../PhilLib/Action/Histories.lean#L73) · [Equivalent](Graph.html#PhilLib.Histories.controller)
- **local** · [`Histories.responsibility`](../PhilLib/Action/Histories.lean#L90) · [Trilemma](Graph.html#PhilLib.Histories.responsibility)

<a id="origin-phillibhistoriessettled_iff"></a>

### Determinism and the resolution of actions

[Scope and interpretation](Audit.md#phillibhistoriessettled_iff)

**Earlier basis**  Section I, definition by complete states and laws.

**Passage**  [inwagen-1975](Bibliography.md#inwagen-1975) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHS688/Inwagen-IncompatibilityFreeDeterminism-1975.pdf) · Part I, clauses (a) and (b) of the definition of determinism, PDF p. 3.

**Assessment**  Van Inwagen uses a complete state together with laws to determine states at other times. The forward argument projects determination through an action function. The converse needs a discriminating readout, as shown by a constant action on different futures.

- **local** · [`Histories.settled_iff`](../PhilLib/Action/Histories.lean#L37) · [Equivalent](Graph.html#PhilLib.Histories.settled_iff)
- **adapted** · [`Histories.fixes`](../PhilLib/Action/Histories.lean#L44) · [Implies](Graph.html#PhilLib.Histories.fixes)
- **local** · [`Histories.fine_iff`](../PhilLib/Action/Histories.lean#L50) · [Equivalent](Graph.html#PhilLib.Histories.fine_iff)
- **local** · [`Histories.deterministic_strict`](../PhilLib/Action/Histories.lean#L65) · [Strict](Graph.html#PhilLib.Histories.deterministic_strict)

<a id="origin-phillibhistoriessource_strict"></a>

### Ownership and the standby controller

[Scope and interpretation](Audit.md#phillibhistoriessource_strict)

**Earlier basis**  Black’s contingency plan and the actual decision by Jones in the abridged text.

**Passage**  [frankfurt-1969-2](Bibliography.md#frankfurt-1969-2) · [Work](https://iweb.langara.ca/rjohns/files/2016/10/frankfurt_pap_edited.pdf) · Abridged reprint, pp. 1–2, Black’s conditional intervention and Jones’s actual decision, indexed text.

**Assessment**  The standby case adapts Black’s nonintervention despite the absence of another outcome. The comparison requires an ownership judgment for both the standby and the open case. The strict inclusion is conditional on these two judgments.

- **adapted** · [`Histories.source_strict`](../PhilLib/Action/Histories.lean#L109) · [Strict](Graph.html#PhilLib.Histories.source_strict)

<a id="origin-phillibinitiationevent_iff"></a>

### Initial exercise and downstream consequence

[Scope and interpretation](Audit.md#phillibinitiationevent_iff)

**Earlier basis**  Apply the last-step decomposition of a nonempty event path and compare an agent-to-event relay.

**Context only**  [chisholm-1964](Bibliography.md#chisholm-1964) · [Work](https://iweb.langara.ca/rjohns/files/2016/10/chisholm_free_will.pdf) · Human Freedom and the Self, staff and stone example and discussion of immanent and transeunt causes, indexed reprint.

Chisholm distinguishes an agent's causal contribution from the succession of events through which an effect occurs.

**Assessment**  A nonempty event path ends in a direct event parent. Without such a parent a source must be a direct agent input. Allowing one intermediate event separates agent origin from direct production. These are consequences of the graph encoding of routes.

- **local** · [`Initiation.event_iff`](../PhilLib/Action/Initiation.lean#L35) · [Equivalent](Graph.html#PhilLib.Initiation.event_iff)
- **local** · [`Initiation.origin_iff`](../PhilLib/Action/Initiation.lean#L46) · [Equivalent](Graph.html#PhilLib.Initiation.origin_iff)
- **local** · [`Initiation.direct_strict`](../PhilLib/Action/Initiation.lean#L94) · [Strict](Graph.html#PhilLib.Initiation.direct_strict)

<a id="origin-phillibinitiationindependent"></a>

### Exclusion of co-causes

[Scope and interpretation](Audit.md#phillibinitiationindependent)

**Earlier basis**  Indexed reprint, distinction between immanent and transeunt causation.

**Context only**  [chisholm-1964](Bibliography.md#chisholm-1964) · [Work](https://iweb.langara.ca/rjohns/files/2016/10/chisholm_free_will.pdf) · Human Freedom and the Self, discussion introducing immanent and transeunt causation, indexed reprint.

**Assessment**  Chisholm distinguishes production of an event by an agent from causation by another event. Here the two predicates concern immediate causes of one target, and four models vary the sorts of producer. The trilemma adds exclusivity across sorts, a stronger restriction than one sufficient cause.

- **local** · [`Initiation.independent`](../PhilLib/Action/Initiation.lean#L63) · [Independent](Graph.html#PhilLib.Initiation.independent)
- **local** · [`Initiation.exclusion`](../PhilLib/Action/Initiation.lean#L73) · [Trilemma](Graph.html#PhilLib.Initiation.exclusion)

<a id="origin-phillibintentionintendedmap_iff"></a>

### Intentions across action descriptions

[Scope and interpretation](Audit.md#phillibintentionintendedmap_iff)

**Local basis**  PhilLib.Action.Intention definitions and proofs, beginning with PhilLib.Intention.Intended.map_iff.

**Assessment**  Induct on the derivation of an intention in each direction. Use leastness to characterize a separate test for the same closure.

- **local** · [`Intention.Intended.map_iff`](../PhilLib/Action/Intention.lean#L79)
- **local** · [`Intention.Intended.map`](../PhilLib/Action/Intention.lean#L92)
- **local** · [`Intention.Intended.reflect`](../PhilLib/Action/Intention.lean#L102)
- **local** · [`Intention.realizes_iff`](../PhilLib/Action/Intention.lean#L119)

<a id="origin-phillibintentionaim_strict"></a>

### Flipping the switch

[Scope and interpretation](Audit.md#phillibintentionaim_strict)

**Earlier basis**  Actions, Reasons, and Causes, section I, pp. 4–5.

**Context only**  [davidson-1963](Bibliography.md#davidson-1963) · [Work](https://math-wiki.com/images/f/f6/Donald_davidson.pdf) · Actions, Reasons, and Causes, §I, reprint pp. 4–5, switch and prowler (PDF pp. 7–8).

**Assessment**  Davidson’s switch case distinguishes descriptions under which an action is rationalized. Treating the switch as an adopted means enlarges the goal set in this plan. The second strict inclusion needs foreknowledge of the alert, reversing an explicit feature of the original case.

- **local** · [`Intention.aim_strict`](../PhilLib/Action/Intention.lean#L58) · [Strict](Graph.html#PhilLib.Intention.aim_strict)
- **local** · [`Intention.foresight_strict`](../PhilLib/Action/Intention.lean#L63) · [Strict](Graph.html#PhilLib.Intention.foresight_strict)

<a id="origin-phillibintentionkeeps"></a>

### Possible elaborations of a plan

[Scope and interpretation](Audit.md#phillibintentionkeeps)

**Context only**  [bratman-1990](Bibliography.md#bratman-1990) · [Work](https://courses.media.mit.edu/2004spring/mas966/Bratman%201990%20Intention.pdf) · Chapter 2, pp. 18–19, Monterey example and hierarchical planning, indexed text.

**Assessment**  The Monterey example illustrates how an intention can constrain later planning while leaving means open. PhilLib requires every completion to retain the fixed commitments. Omission by some completion and agreement across all completions give two different criteria for collapse of the resulting sets.

- **local** · [`Intention.keeps`](../PhilLib/Action/PartialPlans.lean#L31) · [Implies](Graph.html#PhilLib.Intention.keeps)
- **local** · [`Intention.commitment_iff`](../PhilLib/Action/PartialPlans.lean#L36) · [Equivalent](Graph.html#PhilLib.Intention.commitment_iff)
- **local** · [`Intention.settled_iff`](../PhilLib/Action/PartialPlans.lean#L50) · [Equivalent](Graph.html#PhilLib.Intention.settled_iff)

<a id="origin-phillibintentionleast"></a>

### Intention through means and ends

[Scope and interpretation](Audit.md#phillibintentionleast)

**Context only**  [bratman-1990](Bibliography.md#bratman-1990) · [Work](https://courses.media.mit.edu/2004spring/mas966/Bratman%201990%20Intention.pdf) · Chapter 2, pp. 18–19, Monterey example and hierarchical planning, indexed text.

**Assessment**  Bratman’s hierarchical planning provides the background for distinguishing ends and means. Inductive closure, its leastness and the test for any intended description concern a fixed relation of adopted means. A prior intention does not by itself determine a completed plan or guarantee execution.

- **local** · [`Intention.least`](../PhilLib/Action/Intention.lean#L24) · [Implies](Graph.html#PhilLib.Intention.least)
- **local** · [`Intention.closure`](../PhilLib/Action/Intention.lean#L32) · [Equivalent](Graph.html#PhilLib.Intention.closure)
- **local** · [`Intention.action_iff`](../PhilLib/Action/Intention.lean#L40) · [Equivalent](Graph.html#PhilLib.Intention.action_iff)

<a id="origin-phillibintentionpreserves_iff"></a>

### Preserving adopted descriptions

[Scope and interpretation](Audit.md#phillibintentionpreserves_iff)

**Local basis**  Intended.goal and Intended.means.

**Assessment**  Induction needs the step only at adopted ends. Conversely, apply preservation to each introduction rule.

- **local** · [`Intention.preserves_iff`](../PhilLib/Action/Intention.lean#L127)

<a id="origin-phillibintentionsame_plan"></a>

### A result unknown to the agent

[Scope and interpretation](Audit.md#phillibintentionsame_plan)

**Earlier basis**  Section I, switch, light and prowler example, reprint pp. 4–5

**Passage**  [davidson-1963](Bibliography.md#davidson-1963) · [Work](https://math-wiki.com/images/f/f6/Donald_davidson.pdf) · Actions, Reasons, and Causes, §I, reprint pp. 4–5, switch and prowler (PDF pp. 7–8).

**Assessment**  The original unsuspected alert case motivates excluding the warning while retaining the flip and the light. The formal characterization extends this pattern to the anticipated-alert variant. Invariance of the plan and the two foresight comparisons depend on varying awareness alone.

- **local** · [`Intention.same_plan`](../PhilLib/Action/Descriptions.lean#L16) · [Equivalent](Graph.html#PhilLib.Intention.same_plan)
- **adapted** · [`Intention.plan_iff`](../PhilLib/Action/Descriptions.lean#L21) · [Equivalent](Graph.html#PhilLib.Intention.plan_iff)
- **local** · [`Intention.foresight_iff`](../PhilLib/Action/Descriptions.lean#L34) · [Equivalent](Graph.html#PhilLib.Intention.foresight_iff)
- **local** · [`Intention.alert_strict`](../PhilLib/Action/Descriptions.lean#L42) · [Strict](Graph.html#PhilLib.Intention.alert_strict)

<a id="origin-phillibintentiontrain_iff"></a>

### Unsettled means on a journey

[Scope and interpretation](Audit.md#phillibintentiontrain_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [bratman-1990](Bibliography.md#bratman-1990) · [Work](https://courses.media.mit.edu/2004spring/mas966/Bratman%201990%20Intention.pdf) · What Is Intention?, pp. 18–19, partial plans and the Monterey journey, indexed text.

Bratman explains how settling on a destination can leave decisions about means to later deliberation.

**Assessment**  Each completion specifies its own train. A ticket is common to every completion without being an adopted step, while a given train is available in only one. These two strict comparisons rely on the stipulated set of completions and on preserving the earlier commitments.

- **local** · [`Intention.train_iff`](../PhilLib/Action/PartialPlans.lean#L77) · [Equivalent](Graph.html#PhilLib.Intention.train_iff)
- **local** · [`Intention.ticket_strict`](../PhilLib/Action/PartialPlans.lean#L93) · [Strict](Graph.html#PhilLib.Intention.ticket_strict)
- **local** · [`Intention.train_strict`](../PhilLib/Action/PartialPlans.lean#L102) · [Strict](Graph.html#PhilLib.Intention.train_strict)

<a id="origin-phillibreasonsnondeviance"></a>

### Factual motivation and causal deviance

[Scope and interpretation](Audit.md#phillibreasonsnondeviance)

**Earlier basis**  Freedom to Act, climber and rope example, linked PDF p. 43.

**Context only**  [davidson-1963](Bibliography.md#davidson-1963) · [Work](https://math-wiki.com/images/f/f6/Donald_davidson.pdf) · Freedom to Act, reprint p. 79, climber and rope (PDF p. 43).

**Assessment**  Davidson’s climber shows how a reason can cause a movement through nervousness. PhilLib builds guidance into one motive test, then characterizes agreement with bare causation by universal guidance of relevant causes. Agreement with the factive test uses an independent requirement on truth.

- **local** · [`Reasons.nondeviance`](../PhilLib/Action/Reasons.lean#L35) · [Equivalent](Graph.html#PhilLib.Reasons.nondeviance)
- **local** · [`Reasons.factive_iff`](../PhilLib/Action/Reasons.lean#L42) · [Equivalent](Graph.html#PhilLib.Reasons.factive_iff)

<a id="origin-phillibreasonsoverlap_strict"></a>

### Reasons available and reasons followed

[Scope and interpretation](Audit.md#phillibreasonsoverlap_strict)

**Earlier basis**  Use disjoint reasons and then a four-consideration episode with truth and guidance varied separately.

**Passage**  [davidson-1963](Bibliography.md#davidson-1963) · [Work](https://math-wiki.com/images/f/f6/Donald_davidson.pdf) · Freedom to Act (1973), pp. 78–79, especially the climber on p. 79.

Davidson describes a climber whose attitudes lead him to loosen his grip through nervousness, without an intentional decision to do so.

**Assessment**  The causal separation models the wayward route by allowing a taken consideration to cause without guiding, while guidance implies causation by assumption. Separately, one favorable fact and a distinct apparent motive defeat the inference to a shared reason. Varying truth and guidance independently yields all four combinations in one constructed episode.

- **local** · [`Reasons.overlap_strict`](../PhilLib/Action/Reasons.lean#L49) · [Strict](Graph.html#PhilLib.Reasons.overlap_strict)
- **local** · [`Reasons.independent`](../PhilLib/Action/Reasons.lean#L68) · [Independent](Graph.html#PhilLib.Reasons.independent)
- **adapted** · [`Reasons.causal_strict`](../PhilLib/Action/Reasons.lean#L75) · [Strict](Graph.html#PhilLib.Reasons.causal_strict)

<a id="origin-phillibreasonsplan_iff"></a>

### Rationalization under a description

[Scope and interpretation](Audit.md#phillibreasonsplan_iff)

**Earlier basis**  Actions, Reasons, and Causes, section I on primary reasons, with Freedom to Act, PDF p. 43.

**Passage**  [davidson-1963](Bibliography.md#davidson-1963) · [Work](https://math-wiki.com/images/f/f6/Donald_davidson.pdf) · Actions, Reasons, and Causes, §I, reprint pp. 4–5, and Freedom to Act, reprint p. 79 (PDF p. 43).

**Assessment**  The climber motivates the strict gap between rationalizing and merely causing a movement. The positive witness and the explicit guidance test supplement that example. Agreement with a plan requires its own conditions on goals, means and exclusion of extraneous explanations.

- **local** · [`Reasons.plan_iff`](../PhilLib/Action/Reasons.lean#L89) · [Equivalent](Graph.html#PhilLib.Reasons.plan_iff)
- **local** · [`Reasons.no_deviance`](../PhilLib/Action/Reasons.lean#L98) · [Equivalent](Graph.html#PhilLib.Reasons.no_deviance)
- **adapted** · [`Reasons.explanation_strict`](../PhilLib/Action/Reasons.lean#L110) · [Strict](Graph.html#PhilLib.Reasons.explanation_strict)

<a id="origins-aesthetics"></a>

## Aesthetics

[Institution and tradition](Derivations.md#origin-phillibartagreement_iff) · [Authority to extend a history](Derivations.md#origin-phillibartforget) · [Historical continuation](Derivations.md#origin-phillibartleast_iff) · [Agreement within a panel](Derivations.md#origin-phillibtasteanchor_iff) · [Variation across judges](Derivations.md#origin-phillibtastedisagreement_independent) · [The base of aesthetic dependence](Derivations.md#origin-phillibtasteformal_context) · [Shared standards](Derivations.md#origin-phillibtastestandard_iff)

<a id="origin-phillibartagreement_iff"></a>

### Institution and tradition

[Scope and interpretation](Audit.md#phillibartagreement_iff)

**Context only**  [dickie-what-is-art](Bibliography.md#dickie-what-is-art) · [Work](https://www.filosoficas.unam.mx/docs/556/files/Dickie-%20What%20is%20Art.pdf) · Reprint p. 433, candidacy for appreciation, indexed passage.

**Assessment**  Dickie supplies the public act of conferring candidacy. Recursion for earlier intentions is a second test imported into the comparison. The archive fixes an authorized agent and allows conferral to vary independently of precedent, which explains why the four witnesses do not settle the historical conditions on institutional authority.

- **local** · [`Art.agreement_iff`](../PhilLib/Aesthetics/Art.lean#L101) · [Equivalent](Graph.html#PhilLib.Art.agreement_iff)
- **local** · [`Art.conferred`](../PhilLib/Aesthetics/Art.lean#L119)
- **local** · [`Art.precedent`](../PhilLib/Aesthetics/Art.lean#L123)
- **local** · [`Art.independent`](../PhilLib/Aesthetics/Art.lean#L136) · [Independent](Graph.html#PhilLib.Art.independent)

<a id="origin-phillibartforget"></a>

### Authority to extend a history

[Scope and interpretation](Audit.md#phillibartforget)

**Earlier basis**  Formulation (R), indexed passage on proprietary right and intended regard

**Passage**  [levinson-1979](Bibliography.md#levinson-1979) · [Work](https://is.muni.cz/el/phil/podzim2020/DU2345/um/week_1_introduction_what_is_art/Levinson_Defining_Art_Historically.pdf) · Defining Art Historically, p. 236 (indexed PDF p. 5), revised definition with the proprietary-right proviso.

**Assessment**  The stranger case tests Levinson’s restriction on whose intention can count. The direction obtained by erasing the standing test and the exact condition for preservation are library results. Even an excluded presentation can have an independent eligible predecessor.

- **local** · [`Art.forget`](../PhilLib/Aesthetics/Standing.lean#L28) · [Implies](Graph.html#PhilLib.Art.forget)
- **local** · [`Art.preservation_iff`](../PhilLib/Aesthetics/Standing.lean#L40) · [Equivalent](Graph.html#PhilLib.Art.preservation_iff)
- **adapted** · [`Art.standing_strict`](../PhilLib/Aesthetics/Standing.lean#L60) · [Strict](Graph.html#PhilLib.Art.standing_strict)

<a id="origin-phillibartleast_iff"></a>

### Historical continuation

[Scope and interpretation](Audit.md#phillibartleast_iff)

**Earlier basis**  Historical formulation (R), indexed text on proprietary right and earlier modes of regard.

**Passage**  [levinson-1979](Bibliography.md#levinson-1979) · [Work](https://is.muni.cz/el/phil/podzim2020/DU2345/um/week_1_introduction_what_is_art/Levinson_Defining_Art_Historically.pdf) · Defining Art Historically, indexed text at p. 236 on intended regard and the later historical formulation (R).

**Assessment**  The lack of a first work under a purely backward-looking test formalizes the initiation problem. Seeds are an explicit parameter. Leastness and uniqueness depend on the inductive clauses and the requirement that each precedent have a strictly smaller natural date.

- **local** · [`Art.least_iff`](../PhilLib/Aesthetics/Art.lean#L45) · [Equivalent](Graph.html#PhilLib.Art.least_iff)
- **local** · [`Art.recursion_iff`](../PhilLib/Aesthetics/Art.lean#L57) · [Equivalent](Graph.html#PhilLib.Art.recursion_iff)
- **adapted** · [`Art.first_iff`](../PhilLib/Aesthetics/Art.lean#L88) · [Equivalent](Graph.html#PhilLib.Art.first_iff)

<a id="origin-phillibtasteanchor_iff"></a>

### Agreement within a panel

[Scope and interpretation](Audit.md#phillibtasteanchor_iff)

**Earlier basis**  Paragraph identifying true judges and their joint verdict

**Context only**  [hume-1757](Bibliography.md#hume-1757) · [Work](https://davidhume.org/texts/empl1/st) · Of the Standard of Taste, ST 23, Mil 241, the joint verdict of true judges.

**Assessment**  Hume lists qualifications for a true judge. Treating qualification as an external predicate permits a chosen judge to serve as the reference point. A third dissenting observer then separates restricted from general agreement without deriving the qualifications.

- **local** · [`Taste.anchor_iff`](../PhilLib/Aesthetics/Standing.lean#L82) · [Equivalent](Graph.html#PhilLib.Taste.anchor_iff)
- **local** · [`Taste.qualified_strict`](../PhilLib/Aesthetics/Standing.lean#L87) · [Strict](Graph.html#PhilLib.Taste.qualified_strict)

<a id="origin-phillibtastedisagreement_independent"></a>

### Variation across judges

[Scope and interpretation](Audit.md#phillibtastedisagreement_independent)

**Earlier basis**  Discussion of the joint verdict of true judges and the conditions on critics.

**Context only**  [hume-1757](Bibliography.md#hume-1757) · [Work](https://davidhume.org/texts/empl1/st) · Of the Standard of Taste, ST 23–24, Mil 241, joint verdict and the identification of qualified critics.

**Assessment**  The independent description and response assignments and the constant standard of correctness are supplied by PhilLib. Once actual responses diverge, copying them cannot coincide with a fixed verdict for all observers. This constraint does not establish disagreement among Hume’s true judges.

- **local** · [`Taste.disagreement_independent`](../PhilLib/Aesthetics/Judgment.lean#L75) · [Independent](Graph.html#PhilLib.Taste.disagreement_independent)
- **local** · [`Taste.correctness_conflict`](../PhilLib/Aesthetics/Judgment.lean#L87) · [Conflict](Graph.html#PhilLib.Taste.correctness_conflict)

<a id="origin-phillibtasteformal_context"></a>

### The base of aesthetic dependence

[Scope and interpretation](Audit.md#phillibtasteformal_context)

**Earlier basis**  Sections II–III, standard features and the imagined guernicas.

**Passage**  [walton-1970](Bibliography.md#walton-1970) · [Work](https://kevinjpatton.com/teaching/phil_3230/readings/Kendall%20Walton%20-%20Categories%20of%20art.pdf) · Categories of Art, §§II–III, especially the imagined guernicas, linked PDF p. 15.

**Assessment**  Walton’s example motivates holding visible form fixed while varying the category of assessment. The strict test implements that contrast by letting a verdict copy its category. Projection and the exact criterion for redundancy of the category follow from quantification over all such verdicts.

- **local** · [`Taste.formal_context`](../PhilLib/Aesthetics/Judgment.lean#L24) · [Implies](Graph.html#PhilLib.Taste.formal_context)
- **local** · [`Taste.category_iff`](../PhilLib/Aesthetics/Judgment.lean#L30) · [Equivalent](Graph.html#PhilLib.Taste.category_iff)
- **adapted** · [`Taste.contextual_strict`](../PhilLib/Aesthetics/Judgment.lean#L42) · [Strict](Graph.html#PhilLib.Taste.contextual_strict)

<a id="origin-phillibtastestandard_iff"></a>

### Shared standards

[Scope and interpretation](Audit.md#phillibtastestandard_iff)

**Earlier basis**  Use factorization on the image of descriptions and restrict to constant descriptions.

**Context only**  [hume-1757](Bibliography.md#hume-1757) · [Work](https://davidhume.org/texts/empl1/st) · Of the Standard of Taste, paragraph 23 (Mil. 241).

Hume locates the standard in the collective verdict of critics qualified by their sensitivity, judgment, practice, comparisons and freedom from prejudice.

**Assessment**  A shared standard here means a function fitting the reported descriptions, defined only on their image. It exists exactly when equal descriptions yield equal verdicts. With constant descriptions this reduces to consensus. The proof imposes no qualifications on judges and says nothing about the correctness of the fitted verdicts.

- **local** · [`Taste.standard_iff`](../PhilLib/Aesthetics/Judgment.lean#L62) · [Equivalent](Graph.html#PhilLib.Taste.standard_iff)
- **local** · [`Taste.consensus_iff`](../PhilLib/Aesthetics/Judgment.lean#L69) · [Equivalent](Graph.html#PhilLib.Taste.consensus_iff)

<a id="origins-decision"></a>

## Decision

[Unequal act probabilities](Derivations.md#origin-phillibconditionalchoicemass) · [Changing the mechanism while preserving natural observations](Derivations.md#origin-phillibconditionalchoicemechanism_reversal) · [Dominance with a sealed box](Derivations.md#origin-phillibconditionalchoicenatural) · [Two possible compositions of an urn](Derivations.md#origin-phillibdecisionurnambiguity) · [Full urn compositions and the two strict preferences](Derivations.md#origin-phillibdecisionurnbag_score) · [The conflict with cancellation](Derivations.md#origin-phillibdecisionurnsure_conflict) · [Utility scales and risk](Derivations.md#origin-phillibdecisionaffine_total) · [Common consequences under risk](Derivations.md#origin-phillibdecisioncertain_iff) · [Induced lotteries](Derivations.md#origin-phillibdecisioninduced_iff) · [Recovering belief weights](Derivations.md#origin-phillibdecisionisolate) · [When state contributions factor](Derivations.md#origin-phillibdecisionrepresentation) · [Known risk and common consequences](Derivations.md#origin-phillibdecisionrisk_iff) · [Hit rates and full-box rates](Derivations.md#origin-phillibnewcombcorrectness_value) · [Evidential cutoff](Derivations.md#origin-phillibnewcombevidential_one) · [Forecast and delayed settlement](Derivations.md#origin-phillibnewcombforecast_payoff) · [Limits of joint recommendation](Derivations.md#origin-phillibnewcombrecommendation_conflict) · [A common recommendation in the two-box table](Derivations.md#origin-phillibnewcombrecommendation_conflict_iff) · [Holding prediction accuracy fixed](Derivations.md#origin-phillibnewcombrecover_forecast) · [Disagreement and ties](Derivations.md#origin-phillibnewcombreversal_iff) · [Intervening on the act](Derivations.md#origin-phillibnewcombstatewise_gain) · [Updating on a day signal](Derivations.md#origin-phillibsleepingbeautyannouncement_specializes) · [A half at both stages](Derivations.md#origin-phillibsleepingbeautyboth_halves_iff) · [Two applications of the fair toss prior](Derivations.md#origin-phillibsleepingbeautyfair_weights) · [When the Monday announcement raises credence](Derivations.md#origin-phillibsleepingbeautymonday_increase_iff) · [Ticket frequency and fair prices](Derivations.md#origin-phillibsleepingbeautyschedule_ratio) · [Trial outcomes and centered conditioning](Derivations.md#origin-phillibsleepingbeautywaking_coherent)

<a id="origin-phillibconditionalchoicemass"></a>

### Unequal act probabilities

[Scope and interpretation](Audit.md#phillibconditionalchoicemass)

**Earlier basis**  The conditional expected-utility calculation after the Dominance Principle.

**Context only**  [nozick-1969](Bibliography.md#nozick-1969) · [Work](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf) · P. 124, roulette example and conditional weights in the proposed response to dominance.

**Assessment**  Nozick considers weighting states by their probabilities conditional on the act. Replicating observations multiplies both totals and counts. PhilLib uses this to balance rows without changing the conditional comparison and gives a table where raw counts reverse it.

- **local** · [`ConditionalChoice.mass`](../PhilLib/Decision/ConditionalChoice.lean#L31)
- **local** · [`ConditionalChoice.scaled`](../PhilLib/Decision/ConditionalChoice.lean#L35)
- **local** · [`ConditionalChoice.normalization`](../PhilLib/Decision/ConditionalChoice.lean#L50) · [Equivalent](Graph.html#PhilLib.ConditionalChoice.normalization)
- **local** · [`ConditionalChoice.raw_reversal`](../PhilLib/Decision/ConditionalChoice.lean#L138) · [Reversal](Graph.html#PhilLib.ConditionalChoice.raw_reversal)

<a id="origin-phillibconditionalchoicemechanism_reversal"></a>

### Changing the mechanism while preserving natural observations

[Scope and interpretation](Audit.md#phillibconditionalchoicemechanism_reversal)

**Earlier basis**  Compare sealed and responsive at unequal using the natural observation identity.

**Context only**  [nozick-1969](Bibliography.md#nozick-1969) · [Work](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf) · Pp. 134–135, causal alternatives in the return to the predictor example.

Nozick distinguishes a choice that causes the outcome from prediction using a prior state independently of the eventual decision.

**Assessment**  The responsive device changes the contents after intervention while agreeing with the sealed device on the observed rows. The preference reversal follows from the two supplied mechanisms and unequal row counts. The responsive case changes the causal question.

- **local** · [`ConditionalChoice.mechanism_reversal`](../PhilLib/Decision/ConditionalChoice.lean#L145) · [Reversal](Graph.html#PhilLib.ConditionalChoice.mechanism_reversal)

<a id="origin-phillibconditionalchoicenatural"></a>

### Dominance with a sealed box

[Scope and interpretation](Audit.md#phillibconditionalchoicenatural)

**Earlier basis**  Discussion of the partition of dependency hypotheses.

**Passage**  [lewis-1981](Bibliography.md#lewis-1981) · [Work](https://doi.org/10.1080/00048408112340011) · [Reading copy](https://paperzz.com/doc/7263386/causal-decision-theory) · §5, Utility and Dependency Hypotheses, discussion of unconditional credences.

**Assessment**  Lewis weights dependency hypotheses without conditioning their probabilities on the act. A sealed contents policy gives the two-box advantage in this intervention model. Agreement on natural actions, invariance of the ranking after balancing and the exact cutoff for reversal depend on the library’s data structure.

- **local** · [`ConditionalChoice.natural`](../PhilLib/Decision/ConditionalChoice.lean#L68)
- **adapted** · [`ConditionalChoice.dominance`](../PhilLib/Decision/ConditionalChoice.lean#L94)
- **local** · [`ConditionalChoice.sealed_iff`](../PhilLib/Decision/ConditionalChoice.lean#L103) · [Equivalent](Graph.html#PhilLib.ConditionalChoice.sealed_iff)
- **local** · [`ConditionalChoice.reversal`](../PhilLib/Decision/ConditionalChoice.lean#L115) · [Equivalent](Graph.html#PhilLib.ConditionalChoice.reversal)

<a id="origin-phillibdecisionurnambiguity"></a>

### Two possible compositions of an urn

[Scope and interpretation](Audit.md#phillibdecisionurnambiguity)

**Earlier basis**  Pages 653–655, actions I–IV on red, black and yellow.

**Passage**  [ellsberg-1961](Bibliography.md#ellsberg-1961) · [Work](https://sites.socsci.uci.edu/~bskyrms/bio/readings/ellsberg.pdf) · Pp. 653–655, urn with 30 red balls, acts I–IV and the Sure-thing Principle.

**Assessment**  The two strict choices reproduce the pattern in the three-color urn by minimizing over uncertain compositions in a scaled model. Ellsberg’s observation alone does not select this explanation. The endpoint test for guarantees and asymmetry of the resulting preference are separate properties of the model.

- **adapted** · [`Decision.Urn.ambiguity`](../PhilLib/Decision/Ambiguity.lean#L121)
- **local** · [`Decision.Urn.lower_iff`](../PhilLib/Decision/Ambiguity.lean#L110) · [Equivalent](Graph.html#PhilLib.Decision.Urn.lower_iff)
- **local** · [`Decision.Urn.lower_asymm`](../PhilLib/Decision/Ambiguity.lean#L134)

<a id="origin-phillibdecisionurnbag_score"></a>

### Full urn compositions and the two strict preferences

[Scope and interpretation](Audit.md#phillibdecisionurnbag_score)

**Context only**  [ellsberg-1961](Bibliography.md#ellsberg-1961) · [Work](https://sites.socsci.uci.edu/~bskyrms/bio/readings/ellsberg.pdf) · Ellsberg (1961), pp. 653–654, the three-color urn and actions I–IV.

Thirty balls are red. The remaining sixty have an unknown black and yellow split. The two pairs of bets change their common payoff on yellow.

**Local basis**  Ellsberg (1961), pp. 653–654, the three-color urn and actions I–IV.

**Assessment**  The original fractions are represented by ninety tickets. The score proof and the exact condition on an arbitrary nonempty family of compositions are library deductions.

- **local** · [`Decision.Urn.bag_score`](../PhilLib/Decision/Ambiguity.lean#L184)
- **local** · [`Decision.Urn.pattern_iff`](../PhilLib/Decision/Ambiguity.lean#L196)

<a id="origin-phillibdecisionurnsure_conflict"></a>

### The conflict with cancellation

[Scope and interpretation](Audit.md#phillibdecisionurnsure_conflict)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [ellsberg-1961](Bibliography.md#ellsberg-1961) · [Work](https://sites.socsci.uci.edu/~bskyrms/bio/readings/ellsberg.pdf) · Pp. 653–654, the 30 red and 60 black-or-yellow urn, acts I–IV.

The preferences for I over II and IV over III violate the Sure-thing Principle because the bets change together only in the yellow column.

**Assessment**  Beyond incompatibility, Conflict requires separate realizations on asymmetric rankings. PhilLib supplies these with a precise prior and a two-endpoint maximin rule. The proper extension result uses two endpoint priors, their lower expectations and the singleton embedding. This extra representation is one way to generate the violation.

- **adapted** · [`Decision.Urn.sure_conflict`](../PhilLib/Decision/Ambiguity.lean#L141) · [Conflict](Graph.html#PhilLib.Decision.Urn.sure_conflict)
- **local** · [`Decision.Urn.extension`](../PhilLib/Decision/Ambiguity.lean#L151) · [Strict](Graph.html#PhilLib.Decision.Urn.extension)

<a id="origin-phillibdecisionaffine_total"></a>

### Utility scales and risk

[Scope and interpretation](Audit.md#phillibdecisionaffine_total)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [anscombe-1963](Bibliography.md#anscombe-1963) · [Work](https://pages.stern.nyu.edu/~dbackus/Exotic/1Ambiguity/AnscombeAumann%20AMS%2063.pdf) · [Reading copy](https://faculty.econ.ucsb.edu/~tedb/Courses/GraduateTheoryUCSB/anscombeaumann.pdf) · §3, p. 201, properties (ii)–(iii) of roulette lotteries and normalization.

Utility of a simple roulette lottery averages prize utilities by the given chances. The resulting numerical order represents preference.

**Assessment**  The list sum and normalization algebra verify sufficiency of an integral positive affine change for this representation. The square reversal needs a separate pair of lotteries. The comparison supplies no converse characterization of the transformations.

- **local** · [`Decision.affine_total`](../PhilLib/Decision/Lottery.lean#L72)
- **local** · [`Decision.affine_iff`](../PhilLib/Decision/Lottery.lean#L82) · [Equivalent](Graph.html#PhilLib.Decision.affine_iff)
- **local** · [`Decision.square_reversal`](../PhilLib/Decision/Lottery.lean#L94) · [Reversal](Graph.html#PhilLib.Decision.square_reversal)

<a id="origin-phillibdecisioncertain_iff"></a>

### Common consequences under risk

[Scope and interpretation](Audit.md#phillibdecisioncertain_iff)

**Earlier basis**  Section 3, p. 201, properties (i)–(iii) of the roulette utility scale.

**Passage**  [anscombe-1963](Bibliography.md#anscombe-1963) · [Work](https://pages.stern.nyu.edu/~dbackus/Exotic/1Ambiguity/AnscombeAumann%20AMS%2063.pdf) · [Reading copy](https://faculty.econ.ucsb.edu/~tedb/Courses/GraduateTheoryUCSB/anscombeaumann.pdf) · §3, p. 201, properties (i)–(iii) of the roulette utility scale.

**Assessment**  Ordering certain prizes and canceling a common mixture specialize the roulette representation to finite ticket lists. The initial lists need equal size to keep the mixing proportion fixed. Removing the common denominator is an arithmetic step internal to the encoding.

- **adapted** · [`Decision.certain_iff`](../PhilLib/Decision/Lottery.lean#L39) · [Equivalent](Graph.html#PhilLib.Decision.certain_iff)
- **local** · [`Decision.equal_size`](../PhilLib/Decision/Lottery.lean#L46)
- **adapted** · [`Decision.independence`](../PhilLib/Decision/Lottery.lean#L54) · [Equivalent](Graph.html#PhilLib.Decision.independence)

<a id="origin-phillibdecisioninduced_iff"></a>

### Induced lotteries

[Scope and interpretation](Audit.md#phillibdecisioninduced_iff)

**Earlier basis**  Sections 3–4, pp. 201–203, roulette utilities and horse lotteries.

**Passage**  [anscombe-1963](Bibliography.md#anscombe-1963) · [Work](https://pages.stern.nyu.edu/~dbackus/Exotic/1Ambiguity/AnscombeAumann%20AMS%2063.pdf) · [Reading copy](https://faculty.econ.ucsb.edu/~tedb/Courses/GraduateTheoryUCSB/anscombeaumann.pdf) · §§3–4, pp. 201–203, horse lotteries and the subjective probability representation.

**Assessment**  The expectation formula is evaluated here by mapping tickets for states to prizes and adding over the same tickets. An input list supplies all weights, so the result covers evaluation after a probability assignment. The derivation of subjective probabilities from preferences remains outside its scope.

- **adapted** · [`Decision.induced_iff`](../PhilLib/Decision/Lottery.lean#L63) · [Equivalent](Graph.html#PhilLib.Decision.induced_iff)

<a id="origin-phillibdecisionisolate"></a>

### Recovering belief weights

[Scope and interpretation](Audit.md#phillibdecisionisolate)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [anscombe-1963](Bibliography.md#anscombe-1963) · [Work](https://pages.stern.nyu.edu/~dbackus/Exotic/1Ambiguity/AnscombeAumann%20AMS%2063.pdf) · [Reading copy](https://faculty.econ.ucsb.edu/~tedb/Courses/GraduateTheoryUCSB/anscombeaumann.pdf) · Pp. 202–203, representation theorem and decomposition into unit vectors.

Anscombe and Aumann use bets paying the high benchmark at just one outcome to recover a unique normalized vector of subjective probabilities.

**Assessment**  A complete list without duplicates isolates a state contribution. Equality of scores for all acts forces the pointwise equation and identifies each integral weight, including zero. The input consists of cardinal scores on a fixed scale, which bypasses the preference axioms.

- **local** · [`Decision.isolate`](../PhilLib/Decision/Subjective.lean#L59)
- **local** · [`Decision.pointwise`](../PhilLib/Decision/Subjective.lean#L84)
- **adapted** · [`Decision.unique_weights`](../PhilLib/Decision/Subjective.lean#L96)

<a id="origin-phillibdecisionrepresentation"></a>

### When state contributions factor

[Scope and interpretation](Audit.md#phillibdecisionrepresentation)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [anscombe-1963](Bibliography.md#anscombe-1963) · [Work](https://pages.stern.nyu.edu/~dbackus/Exotic/1Ambiguity/AnscombeAumann%20AMS%2063.pdf) · [Reading copy](https://faculty.econ.ucsb.edu/~tedb/Courses/GraduateTheoryUCSB/anscombeaumann.pdf) · Pp. 201–203, Assumptions 1–2 and theorem for horse lotteries.

The theorem represents the utility of a horse lottery by a probability-weighted sum of its roulette utilities.

**Assessment**  The Lean equivalence tests row proportionality of a supplied additive table. It rescales a finite sum, proves exact factorization and transfers score rankings. This tests an algebraic condition absent from the preference-based derivation.

- **local** · [`Decision.representation`](../PhilLib/Decision/Subjective.lean#L105) · [Equivalent](Graph.html#PhilLib.Decision.representation)
- **local** · [`Decision.scale_sum`](../PhilLib/Decision/Subjective.lean#L53)
- **local** · [`Decision.ranking_iff`](../PhilLib/Decision/Subjective.lean#L120) · [Equivalent](Graph.html#PhilLib.Decision.ranking_iff)

<a id="origin-phillibdecisionrisk_iff"></a>

### Known risk and common consequences

[Scope and interpretation](Audit.md#phillibdecisionrisk_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [ellsberg-1961](Bibliography.md#ellsberg-1961) · [Work](https://sites.socsci.uci.edu/~bskyrms/bio/readings/ellsberg.pdf) · Pp. 648–649, common third-column consequences and the Sure-thing Principle.

Ellsberg formulates preservation of a preference when the same consequence is changed in the common column of two alternatives.

**Assessment**  At a fixed prior the common payoff cancels, as witnessed by a cross-sum equality. The implication holds for the strict numerical ranking. Separately, a singleton prior set collapses the guarantee comparison to ordinary expectation. Neither claim requires the three-color urn.

- **local** · [`Decision.risk_iff`](../PhilLib/Decision/Ambiguity.lean#L41) · [Equivalent](Graph.html#PhilLib.Decision.risk_iff)
- **local** · [`Decision.exchange_sum`](../PhilLib/Decision/Ambiguity.lean#L61)
- **local** · [`Decision.precise_sure`](../PhilLib/Decision/Ambiguity.lean#L74)

<a id="origin-phillibnewcombcorrectness_value"></a>

### Hit rates and full-box rates

[Scope and interpretation](Audit.md#phillibnewcombcorrectness_value)

**Context only**  [nozick-1969](Bibliography.md#nozick-1969) · [Work](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf) · Nozick (1969), pp. 143–144 nn. 6–8 on the partitions and probabilistic independence

Nozick presents both arguments, returns to influence in two delayed versions and favors dominance in cell III. His notes distinguish partitions by box contents and by prediction accuracy.

**Local basis**  Nozick (1969), pp. 143–144 nn. 6–8 on the partitions and probabilistic independence

**Assessment**  The numerator identity uses symmetric prediction. The chance characterization ranges over all balanced problems, including asymmetric forecasts.

- **local** · [`Newcomb.correctness_value`](../PhilLib/Decision/Newcomb.lean#L288)
- **local** · [`Newcomb.both_partitions_iff`](../PhilLib/Decision/Newcomb.lean#L299)

<a id="origin-phillibnewcombevidential_one"></a>

### Evidential cutoff

[Scope and interpretation](Audit.md#phillibnewcombevidential_one)

**Passage**  [nozick-1969](Bibliography.md#nozick-1969) · [Work](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf) · p. 115, first argument for taking the opaque box. The cutoff is a reconstruction.

**Assessment**  The first argument motivates one-boxing under favorable predictive evidence. PhilLib expresses that comparison as a payoff inequality. Reversing the inequality and isolating the tie use the common denominator for conditional frequencies.

- **adapted** · [`Newcomb.evidential_one`](../PhilLib/Decision/Newcomb.lean#L110) · [Equivalent](Graph.html#PhilLib.Newcomb.evidential_one)
- **local** · [`Newcomb.evidential_two`](../PhilLib/Decision/Newcomb.lean#L115) · [Equivalent](Graph.html#PhilLib.Newcomb.evidential_two)
- **local** · [`Newcomb.evidential_tie`](../PhilLib/Decision/Newcomb.lean#L120)

<a id="origin-phillibnewcombforecast_payoff"></a>

### Forecast and delayed settlement

[Scope and interpretation](Audit.md#phillibnewcombforecast_payoff)

**Passage**  [nozick-1969](Bibliography.md#nozick-1969) · [Work](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf) · Nozick (1969), pp. 114–116, filling rules I–II and Second Argument, p. 132 variants 1–2

Nozick presents both arguments, returns to influence in two delayed versions and favors dominance in cell III. His notes distinguish partitions by box contents and by prediction accuracy.

**Assessment**  Binary forecasts, positive bonus and larger prize, with an arbitrary deterministic prediction function on fixed data for the delayed variant. The delayed version reconstructs the fixed-data argument. The converse criterion for the bonus and conversion to an intervention model are separate library deductions.

- **local** · [`Newcomb.forecast_payoff`](../PhilLib/Decision/Newcomb.lean#L244)
- **local** · [`Newcomb.bonus_iff_fixed_forecast`](../PhilLib/Decision/Newcomb.lean#L251)
- **adapted** · [`Newcomb.delayed_gain`](../PhilLib/Decision/Newcomb.lean#L259)

<a id="origin-phillibnewcombrecommendation_conflict"></a>

### Limits of joint recommendation

[Scope and interpretation](Audit.md#phillibnewcombrecommendation_conflict)

**Earlier basis**  PhilLib.Newcomb.reversal_iff, recommendation_conflict and symmetric standard 9 1.

**Passage**  [nozick-1969](Bibliography.md#nozick-1969) · [Work](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf) · Pp. 114–116, two opening arguments about the sealed boxes.

Nozick contrasts the favorable prediction associated with taking one box with the guaranteed bonus from taking both after the prediction.

**Assessment**  The ninety-percent table realizes the reversal using monetary utility. An asymmetric recommendation above the cutoff cannot honor both rules, though each rule works separately. Over the whole class, causal preference for two boxes also covers cases in which evidential preference goes the other way.

- **local** · [`Newcomb.recommendation_conflict`](../PhilLib/Decision/Newcomb.lean#L180) · [Conflict](Graph.html#PhilLib.Newcomb.recommendation_conflict)
- **adapted** · [`Newcomb.standard_reversal`](../PhilLib/Decision/Newcomb.lean#L194) · [Reversal](Graph.html#PhilLib.Newcomb.standard_reversal)
- **local** · [`Newcomb.two_box_implication`](../PhilLib/Decision/Newcomb.lean#L201) · [Strict](Graph.html#PhilLib.Newcomb.two_box_implication)

<a id="origin-phillibnewcombrecommendation_conflict_iff"></a>

### A common recommendation in the two-box table

[Scope and interpretation](Audit.md#phillibnewcombrecommendation_conflict_iff)

**Local basis**  Newcomb.recommendation_conflict, evidential_one and causal_two.

**Assessment**  Case analysis on the two actions leaves a single possible obstruction. With no strict one-box preference the causal ranking itself is a joint witness.

- **local** · [`Newcomb.recommendation_conflict_iff`](../PhilLib/Decision/Newcomb.lean#L211)

<a id="origin-phillibnewcombrecover_forecast"></a>

### Holding prediction accuracy fixed

[Scope and interpretation](Audit.md#phillibnewcombrecover_forecast)

**Passage**  [nozick-1969](Bibliography.md#nozick-1969) · [Work](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf) · Nozick (1969), p. 143 n. 6, the two partitions for Newcomb’s example

Nozick presents both arguments, returns to influence in two delayed versions and favors dominance in cell III. His notes distinguish partitions by box contents and by prediction accuracy.

**Assessment**  One forecast for each of two deterministic acts, with the stated prize and bonus ordering and no randomization forecast. The crossing follows the second partition in note 6. The operation recovering the forecast from correctness and the act is the library’s encoding.

- **local** · [`Newcomb.recover_forecast`](../PhilLib/Decision/Newcomb.lean#L273)
- **adapted** · [`Newcomb.correctness_crossing`](../PhilLib/Decision/Newcomb.lean#L279)

<a id="origin-phillibnewcombreversal_iff"></a>

### Disagreement and ties

[Scope and interpretation](Audit.md#phillibnewcombreversal_iff)

**Earlier basis**  PhilLib.Newcomb.causal_two, evidential_one, evidential_two and the two constructors of Act.

**Context only**  [nozick-1969](Bibliography.md#nozick-1969) · [Work](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf) · P. 140, conditional expected utilities at prediction accuracy 0.6.

Nozick considers lowering accuracy while comparing expected utilities of the monetary outcomes conditional on each act.

**Assessment**  With equal row totals and linear payoffs, the difference in full counts times the prize must exceed the total weighted bonus for reversal. Below that cutoff the rankings coincide. At equality the evidential rule ties. Symmetric prediction yields a hit-minus-miss comparison, and equal full counts remove the signal.

- **local** · [`Newcomb.reversal_iff`](../PhilLib/Decision/Newcomb.lean#L127) · [Equivalent](Graph.html#PhilLib.Newcomb.reversal_iff)
- **local** · [`Newcomb.agreement_iff`](../PhilLib/Decision/Newcomb.lean#L141) · [Equivalent](Graph.html#PhilLib.Newcomb.agreement_iff)
- **local** · [`Newcomb.symmetric_cutoff`](../PhilLib/Decision/Newcomb.lean#L164)
- **local** · [`Newcomb.agreement_without_signal`](../PhilLib/Decision/Newcomb.lean#L171)

<a id="origin-phillibnewcombstatewise_gain"></a>

### Intervening on the act

[Scope and interpretation](Audit.md#phillibnewcombstatewise_gain)

**Passage**  [nozick-1969](Bibliography.md#nozick-1969) · [Work](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf) · pp. 114–116, setup and second argument for taking both boxes.

**Assessment**  Nozick holds the box contents fixed and compares the gains for each choice. PhilLib generalizes the gain to an arbitrary positive bonus and lifts the dominance reasoning to its causal choice rule. Summing the gain and evaluating the opaque box by counts are bookkeeping lemmas.

- **adapted** · [`Newcomb.statewise_gain`](../PhilLib/Decision/Newcomb.lean#L55)
- **local** · [`Newcomb.row_gain`](../PhilLib/Decision/Newcomb.lean#L80)
- **adapted** · [`Newcomb.causal_two`](../PhilLib/Decision/Newcomb.lean#L87)
- **local** · [`Newcomb.one_value`](../PhilLib/Decision/Newcomb.lean#L104)

<a id="origin-phillibsleepingbeautyannouncement_specializes"></a>

### Updating on a day signal

[Scope and interpretation](Audit.md#phillibsleepingbeautyannouncement_specializes)

**Local basis**  PhilLib.Decision.DaySignal definitions and proofs, beginning with PhilLib.SleepingBeauty.announcement_specializes.

**Assessment**  Substitute the waking equality and cancel a common summand. Check a noisy report restoring one half without either baseline equality.

- **local** · [`SleepingBeauty.announcement_specializes`](../PhilLib/Decision/DaySignal.lean#L30)
- **local** · [`SleepingBeauty.signal_boundary`](../PhilLib/Decision/DaySignal.lean#L36)
- **local** · [`SleepingBeauty.imperfect_half`](../PhilLib/Decision/DaySignal.lean#L50)

<a id="origin-phillibsleepingbeautyboth_halves_iff"></a>

### A half at both stages

[Scope and interpretation](Audit.md#phillibsleepingbeautyboth_halves_iff)

**Context only**  [lewis-2001](Bibliography.md#lewis-2001) · [Work](https://andrewmbailey.com/dkl/Sleeping_Beauty.pdf) · Lewis (2001), p. 174, §5 opening paragraph on the incompatible premises, following §§2–4

Lewis shares the Tails symmetry and Monday update. He takes the centered evidence on awakening to be irrelevant to the toss, retains the Sunday half and derives two thirds after the announcement.

**Local basis**  Lewis (2001), p. 174, §5 opening paragraph on the incompatible premises, following §§2–4

**Assessment**  The trilemma ranges over nonnegative weights with Monday supported. The binary conflict restricts the same carrier to positive T₂ mass.

- **local** · [`SleepingBeauty.both_halves_iff`](../PhilLib/Decision/SleepingBeauty.lean#L161)
- **local** · [`SleepingBeauty.waking_trilemma`](../PhilLib/Decision/SleepingBeauty.lean#L168) · [Trilemma](Graph.html#PhilLib.SleepingBeauty.waking_trilemma)
- **local** · [`SleepingBeauty.positive_tuesday_conflict`](../PhilLib/Decision/SleepingBeauty.lean#L179) · [Conflict](Graph.html#PhilLib.SleepingBeauty.positive_tuesday_conflict)

<a id="origin-phillibsleepingbeautyfair_weights"></a>

### Two applications of the fair toss prior

[Scope and interpretation](Audit.md#phillibsleepingbeautyfair_weights)

**Context only**  [elga-2000](Bibliography.md#elga-2000) · [Work](https://www.princeton.edu/~adame/papers/sleeping/sleeping.html) · Elga (2000), §2, methods 1–2. Lewis (2001), pp. 173–174, (1), (E1)–(E5) and (L1)–(L6)

[Further context · lewis-2001](Bibliography.md#lewis-2001)

Elga distinguishes three awakenings, gives equal weight to the Tails locations and considers a fair toss after the first awakening to motivate one half upon learning Monday. Lewis shares the Tails symmetry and Monday update. He takes the centered evidence on awakening to be irrelevant to the toss, retains the Sunday half and derives two thirds after the announcement.

**Local basis**  Elga (2000), §2, methods 1–2. Lewis (2001), pp. 173–174, (1), (E1)–(E5) and (L1)–(L6)

**Assessment**  Equal prior probabilities on Sunday and exact conditional fractions on Monday. The two equivalences use indifference within the Tails trial. The forward calculations reconstruct Elga and Lewis respectively. The full biconditionals include reverse implications and are classified as local.

- **local** · [`SleepingBeauty.fair_weights`](../PhilLib/Decision/SleepingBeauty.lean#L128)
- **local** · [`SleepingBeauty.elga_iff`](../PhilLib/Decision/SleepingBeauty.lean#L137)
- **local** · [`SleepingBeauty.lewis_iff`](../PhilLib/Decision/SleepingBeauty.lean#L149)

<a id="origin-phillibsleepingbeautymonday_increase_iff"></a>

### When the Monday announcement raises credence

[Scope and interpretation](Audit.md#phillibsleepingbeautymonday_increase_iff)

**Context only**  [lewis-2001](Bibliography.md#lewis-2001) · [Work](https://andrewmbailey.com/dkl/Sleeping_Beauty.pdf) · Lewis (2001), p. 174, (E6) and (L7), with the conditional fraction from p. 173 (3)

Lewis shares the Tails symmetry and Monday update. He takes the centered evidence on awakening to be irrelevant to the toss, retains the Sunday half and derives two thirds after the announcement.

**Local basis**  Lewis (2001), p. 174, (E6) and (L7), with the conditional fraction from p. 173 (3)

**Assessment**  All three-center books with Monday of positive mass. The two positive-weight conditions extend the calculation beyond the two authors’ examples.

- **local** · [`SleepingBeauty.monday_increase_iff`](../PhilLib/Decision/SleepingBeauty.lean#L109)

<a id="origin-phillibsleepingbeautyschedule_ratio"></a>

### Ticket frequency and fair prices

[Scope and interpretation](Audit.md#phillibsleepingbeautyschedule_ratio)

**Local basis**  PhilLib.Decision.DaySignal definitions and proofs, beginning with PhilLib.SleepingBeauty.schedule_ratio.

**Assessment**  Scale by the first positive Heads count and cancel the positive common price. Compare one opportunity per trial with one at each awakening.

- **local** · [`SleepingBeauty.schedule_ratio`](../PhilLib/Decision/DaySignal.lean#L73)
- **local** · [`SleepingBeauty.offer_frequency`](../PhilLib/Decision/DaySignal.lean#L88)

<a id="origin-phillibsleepingbeautywaking_coherent"></a>

### Trial outcomes and centered conditioning

[Scope and interpretation](Audit.md#phillibsleepingbeautywaking_coherent)

**Context only**  [elga-2000](Bibliography.md#elga-2000) · [Work](https://www.princeton.edu/~adame/papers/sleeping/sleeping.html) · Elga (2000), §2 on H₁, T₁ and T₂. Lewis (2001), pp. 171–173, §§1–2, equations (2)–(5)

[Further context · lewis-2001](Bibliography.md#lewis-2001)

Elga distinguishes three awakenings, gives equal weight to the Tails locations and considers a fair toss after the first awakening to motivate one half upon learning Monday. Lewis shares the Tails symmetry and Monday update. He takes the centered evidence on awakening to be irrelevant to the toss, retains the Sunday half and derives two thirds after the announcement.

**Local basis**  Elga (2000), §2 on H₁, T₁ and T₂. Lewis (2001), pp. 171–173, §§1–2, equations (2)–(5)

**Assessment**  Three experimental centers, two toss outcomes, one shared waking distribution and positive mass on the Monday event.

- **local** · [`SleepingBeauty.waking_coherent`](../PhilLib/Decision/SleepingBeauty.lean#L69)
- **local** · [`SleepingBeauty.monday_update`](../PhilLib/Decision/SleepingBeauty.lean#L77)
- **local** · [`SleepingBeauty.heads_rates`](../PhilLib/Decision/SleepingBeauty.lean#L98)

<a id="origins-epistemology"></a>

## Epistemology

[Dropping shared assumptions](Derivations.md#origin-phillibagreementexamplemutual_disagreement) · [The original four equiprobable states](Derivations.md#origin-phillibagreementoriginalfour_state) · [Common knowledge and agreement](Derivations.md#origin-phillibagreementcommon_iff_all_levels) · [Aggregating cell posteriors](Derivations.md#origin-phillibagreementmass_positive) · [From lexical extension to epistemic availability](Derivations.md#origin-phillibarmchairfixes_iff) · [The armchair reductio](Derivations.md#origin-phillibarmchairreductio) · [Removing each premise of the externalist challenge](Derivations.md#origin-phillibarmchairtwo_closed) · [Levi and Harper round trips](Derivations.md#origin-phillibbeliefrevisionharper_acceptance) · [Flatness versus decisiveness](Derivations.md#origin-phillibbeliefrevisionmonotone_iff_flat) · [Induced contraction](Derivations.md#origin-phillibbeliefrevisionranked_levi_harper) · [Choosing minimal worlds](Derivations.md#origin-phillibbeliefrevisionranked_success) · [Revision by a disjunction](Derivations.md#origin-phillibbeliefrevisionrestrict_selection) · [From single links to explanatory routes](Derivations.md#origin-phillibcausalknowledgepathappend) · [Appropriateness and the direction of causation](Derivations.md#origin-phillibcausalknowledgefrom_fact) · [Prediction through a common cause](Derivations.md#origin-phillibcausalknowledgeprediction_fork) · [The misprinted report](Derivations.md#origin-phillibcausalknowledgereport_bare) · [Deletion and single support](Derivations.md#origin-phillibcoherencedeletion_iff) · [Incompatible coherent systems](Derivations.md#origin-phillibcoherencerival_systems) · [Collective deductive support](Derivations.md#origin-phillibcoherencetriple_coherent) · [Ratio characterization](Derivations.md#origin-phillibcredencecertain_meet) · [Consequences of coherence](Derivations.md#origin-phillibcredencecomplement) · [Atomic representation of probabilism](Derivations.md#origin-phillibcredencedecomposition) · [Finite Dutch book equivalence](Derivations.md#origin-phillibcredencedutch_iff) · [Signal-cell reports](Derivations.md#origin-phillibcredencejoint_mass) · [From a finite prior to a coherent book](Derivations.md#origin-phillibcredencemass_union) · [Two-answer probability kinematics](Derivations.md#origin-phillibcredencemixture_iff) · [Portfolios and probability laws](Derivations.md#origin-phillibcredencesame_price) · [Conditioning as a boundary case](Derivations.md#origin-phillibcredencesharp_strict) · [Successive sharp observations](Derivations.md#origin-phillibcredencesuccessive) · [Weighted receipts and obligations](Derivations.md#origin-phillibcredencetotal_add) · [Updating a book](Derivations.md#origin-phillibcredenceupdate_iff) · [Certainty without rescaling](Derivations.md#origin-phillibcredenceupdate_strict) · [Weak losses and regularity](Derivations.md#origin-phillibcredenceweak_iff) · [What the bridges require](Derivations.md#origin-phillibepistemologybeliefscopeawareness_iff) · [Implicit determination and explicit expression](Derivations.md#origin-phillibepistemologybeliefscopeexpresses_cell_iff) · [Irredundancy of the two bridges](Derivations.md#origin-phillibepistemologybeliefscopeindependent_of_split) · [The expressive boundary](Derivations.md#origin-phillibepistemologybeliefscopelocality) · [Uniqueness of the epistemic expansion](Derivations.md#origin-phillibepistemologybeliefscopelower_admissible) · [The two candidate epistemic relations](Derivations.md#origin-phillibepistemologybeliefscopelower_box) · [Switching the nested operators](Derivations.md#origin-phillibepistemologybeliefscopereversed_conflict) · [Reversed bridges with only serial belief](Derivations.md#origin-phillibepistemologybeliefscopereversed_conflict_iff) · [Observers with complementary information](Derivations.md#origin-phillibepistemologyfitchscopebits_strict) · [One common unknown or different unknowns](Derivations.md#origin-phillibepistemologyfitchscopedistribute) · [Strength of the background](Derivations.md#origin-phillibepistemologyframescopeinclusion) · [Size of the world type](Derivations.md#origin-phillibepistemologyframescopesmall_agreement) · [Biased belief and frame separation](Derivations.md#origin-phillibepistemologybiased_kd45) · [Equality of modal information](Derivations.md#origin-phillibepistemologyboxat_eq_iff) · [Conditions for identifying relations](Derivations.md#origin-phillibepistemologycollapse_iff) · [Ignorance now and ignorance throughout a history](Derivations.md#origin-phillibepistemologyever_sound) · [Existence of ignorance and of an unknowable truth](Derivations.md#origin-phillibepistemologyignorance_implies_unknowable) · [When knowability collapses](Derivations.md#origin-phillibepistemologyknowable_iff_omniscient) · [Two orders of accessibility](Derivations.md#origin-phillibepistemologyknowledge_belief_iff) · [The Moore conjunction](Derivations.md#origin-phillibepistemologymoore_unknowable) · [Frame conditions for knowledge](Derivations.md#origin-phillibepistemologyof_reflexive) · [Closure of fixed analyses](Derivations.md#origin-phillibepistemologyrelevant_closed) · [Coverage of relevant possibilities](Derivations.md#origin-phillibepistemologyrelevant_iff_covered) · [Tracking and relational representation](Derivations.md#origin-phillibepistemologytracking_closure_conflict) · [When the description includes knowledge](Derivations.md#origin-phillibevidencebase_iff) · [The effect of basing](Derivations.md#origin-phillibevidencebased_iff) · [Evidence, support and proper basing](Derivations.md#origin-phillibevidenceevidentialist_box_iff) · [An evidentialist rule can separate twins](Derivations.md#origin-phillibevidenceexternal_verdict) · [Justification by total evidence](Derivations.md#origin-phillibevidencefit_evidentialist) · [Evidence as knowledge](Derivations.md#origin-phillibevidenceidentity_iff) · [Mental determination and evidence](Derivations.md#origin-phillibevidencementalism_iff) · [Known truths under a shared narrow description](Derivations.md#origin-phillibevidencepair_twins) · [From fit to mentalism](Derivations.md#origin-phillibevidencestandard_iff) · [From perceptual cues to a relevant rival](Derivations.md#origin-phillibfalselemmasbarncue_reduction) · [Direct observation in Barn County](Derivations.md#origin-phillibfalselemmasbarndirect) · [Which alternatives survive reduction](Derivations.md#origin-phillibfalselemmascitiesknowledge_iff) · [Three accepted disjunctions](Derivations.md#origin-phillibfalselemmascitiesthree_inferences) · [The successful applicant](Derivations.md#origin-phillibfalselemmasjobentailment) · [The added hiring alternatives](Derivations.md#origin-phillibfalselemmasjobrelevant_iff) · [Changing the winner’s pocket](Derivations.md#origin-phillibfalselemmasjobvary_count) · [Two checks on lucky conclusions](Derivations.md#origin-phillibfalselemmasaugmentation_strict) · [Truth of supported premises](Derivations.md#origin-phillibfalselemmasclean_iff) · [Transfer along actual deductions](Derivations.md#origin-phillibfalselemmasleast_basis) · [Acceptance and deductive support](Derivations.md#origin-phillibfalselemmasstep_jtb) · [The Ford disjunction](Derivations.md#origin-phillibgettierfordfalse_lemma) · [From relevant truth to justified belief](Derivations.md#origin-phillibgettierjtb_of_knows) · [Effective ranges of knowledge and justified true belief](Derivations.md#origin-phillibgettierknows_iff_box) · [Conditional and unconditional calibration](Derivations.md#origin-phillibinferencereliabilityall_true) · [Current premises and the threshold](Derivations.md#origin-phillibinferencereliabilitysupported_strict) · [Reselecting worlds by continued use of a method](Derivations.md#origin-phillibmethodtrackingconstant_iff) · [A nearby error through the actual basis](Derivations.md#origin-phillibmethodtrackingsafety) · [A disclosure that removes ignorance](Derivations.md#origin-phillibpublicannouncementtwoworldsinitial_s5) · [Static and dynamic universal knowability](Derivations.md#origin-phillibpublicannouncementdynamic_static_iff) · [Self-defeat of Moore announcements](Derivations.md#origin-phillibpublicannouncementmoore_self_refuting) · [Success and persistence](Derivations.md#origin-phillibpublicannouncementpersistent_implies_successful) · [Truthful restriction and revision](Derivations.md#origin-phillibpublicannouncementreduction) · [Consistency under disclosure](Derivations.md#origin-phillibpublicannouncementseriality_iff_reflexive) · [Knowledge that and knowledge whether](Derivations.md#origin-phillibpublicannouncementsuccess_learns) · [Extending a defense](Derivations.md#origin-phillibregresschain_of_extension) · [A structural Agrippan trilemma](Derivations.md#origin-phillibregresscircle_repeats) · [Infinite defenses and terminal bases](Derivations.md#origin-phillibregressinfinite_of_nonrepetition) · [Routes to a foundation](Derivations.md#origin-phillibregresstermination_iff) · [Thresholds and disagreement](Derivations.md#origin-phillibreliabilityall_cutoffs_iff) · [Demon and reference class](Derivations.md#origin-phillibreliabilitydemon_conflict) · [Two internal bases](Derivations.md#origin-phillibreliabilitydivergence_iff) · [Frequency thresholds](Derivations.md#origin-phillibreliabilitylower_cutoff) · [Shifting the painted-mule standard](Derivations.md#origin-phillibskepticismpaddockadmissible) · [A closure challenge at the zoo](Derivations.md#origin-phillibskepticismpaddockskeptical_argument) · [Attribution under scrutiny](Derivations.md#origin-phillibskepticismfixed_closed) · [One cutoff or every cutoff](Derivations.md#origin-phillibstandardsall_cutoffs_iff) · [Extending process assessments](Derivations.md#origin-phillibstandardsextension_iff) · [Numerical reports and sampled rates](Derivations.md#origin-phillibstandardsrate_roundtrip) · [Independence of the transmission clauses](Derivations.md#origin-phillibtestimonyalong_exchange) · [The teacher and the trusting listener](Derivations.md#origin-phillibtestimonyexchange_iff) · [Inheritance and generation of justification](Derivations.md#origin-phillibtestimonygenerated_iff) · [Three tests for acceptance](Derivations.md#origin-phillibtestimonyhybrid_independent) · [Knowledge and justification across a report](Derivations.md#origin-phillibtestimonynecessity_iff) · [Retaining part of the speaker’s grounds](Derivations.md#origin-phillibtestimonysharing_strict) · [From individual reports to chains](Derivations.md#origin-phillibtestimonyupstream) · [Knowledge along a route and strict priority](Derivations.md#origin-phillibtestimonyupstream_strict) · [A believed but untracked conclusion](Derivations.md#origin-phillibtrackingzooconclusion_believed) · [Tracking the zoo premises](Derivations.md#origin-phillibtrackingzoozebra_entails) · [Safety and sensitivity diverge](Derivations.md#origin-phillibtrackingzoozebra_not_safe_two) · [Observation and nearby error](Derivations.md#origin-phillibtrackingbelief_mp) · [Actual normality and accuracy](Derivations.md#origin-phillibvirtueadroit_accurate) · [Two ranges for error exclusion](Derivations.md#origin-phillibvirtuenormal_nearby) · [Higher-order assessment](Derivations.md#origin-phillibvirtuereflective_strict) · [Accuracy, skill and rescue](Derivations.md#origin-phillibvirtuetrial_adroit) · [Aptness and safety](Derivations.md#origin-phillibvirtuetrial_safe)

<a id="origin-phillibagreementexamplemutual_disagreement"></a>

### Dropping shared assumptions

[Scope and interpretation](Audit.md#phillibagreementexamplemutual_disagreement)

**Earlier basis**  PhilLib.Agreement.Example.prior, reports, biased and uninformative.

**Passage**  [aumann-1976](Bibliography.md#aumann-1976) · [Work](https://doi.org/10.1214/aos/1176343654) · [Reading copy](https://www.haverford.edu/sites/default/files/Aumann1976.pdf) · Pp. 1236–1238, proposition and the four-state counterexample on p. 1237.

Aumann shows that common knowledge of the posteriors and a common prior force agreement, and gives a failure with only mutual knowledge.

**Assessment**  The six-state variant realizes the same failure at two thirds versus one third. The strict comparison adds a satisfiable common-knowledge case. The unequal-prior example holds the uninformative partition fixed and changes the masses instead.

- **adapted** · [`Agreement.Example.mutual_disagreement`](../PhilLib/Epistemology/Agreement.lean#L247)
- **adapted** · [`Agreement.Example.common_stronger`](../PhilLib/Epistemology/Agreement.lean#L261) · [Strict](Graph.html#PhilLib.Agreement.Example.common_stronger)
- **local** · [`Agreement.Example.different_priors`](../PhilLib/Epistemology/Agreement.lean#L282)

<a id="origin-phillibagreementoriginalfour_state"></a>

### The original four equiprobable states

[Scope and interpretation](Audit.md#phillibagreementoriginalfour_state)

**Passage**  [aumann-1976](Bibliography.md#aumann-1976) · [Work](https://doi.org/10.1214/aos/1176343654) · [Reading copy](https://www.haverford.edu/sites/default/files/Aumann1976.pdf) · Aumann (1976), p. 1237, paragraph following the reachability characterization.

Aumann partitions four equiprobable states first into two pairs and then into a triple and singleton. The event includes the first and last states. Each agent knows the other report at the first state.

**Assessment**  The four-state partition and its two fractions reproduce the printed example. The second lemma applies the library agreement theorem to exclude common knowledge.

- **attested** · [`Agreement.Original.four_state`](../PhilLib/Epistemology/Agreement.lean#L326)
- **local** · [`Agreement.Original.not_common`](../PhilLib/Epistemology/Agreement.lean#L342)

<a id="origin-phillibagreementcommon_iff_all_levels"></a>

### Common knowledge and agreement

[Scope and interpretation](Audit.md#phillibagreementcommon_iff_all_levels)

**Earlier basis**  pp. 1236–1238, Theorem, Proposition and the common-knowledge characterization.

**Passage**  [aumann-1976](Bibliography.md#aumann-1976) · [Work](https://doi.org/10.1214/aos/1176343654) · [Reading copy](https://www.haverford.edu/sites/default/files/Aumann1976.pdf) · Pages 1236–1237, partition assumptions, Proposition and reachability argument following the proof.

**Assessment**  Aumann characterizes common knowledge through the meet of partitions and derives agreement on one event. Lean uses an existential closed set for the first construction and positive natural weights for the second. Requiring positive weight at every point strengthens nonnullity of joint cells.

- **adapted** · [`Agreement.common_iff_all_levels`](../PhilLib/Epistemology/Agreement.lean#L168) · [Equivalent](Graph.html#PhilLib.Agreement.common_iff_all_levels)
- **adapted** · [`Agreement.agreement`](../PhilLib/Epistemology/Agreement.lean#L187)

<a id="origin-phillibagreementmass_positive"></a>

### Aggregating cell posteriors

[Scope and interpretation](Audit.md#phillibagreementmass_positive)

**Earlier basis**  p. 1237, proof of the Proposition by decomposition of a common information event.

**Passage**  [aumann-1976](Bibliography.md#aumann-1976) · [Work](https://doi.org/10.1214/aos/1176343654) · [Reading copy](https://www.haverford.edu/sites/default/files/Aumann1976.pdf) · Page 1237, Proposition, proof by partitioning the meet cell.

**Assessment**  The proof of the Proposition sums across whole cells carrying a constant conditional probability. PhilLib recovers this step by deleting cells in a finite recursion. The two positivity lemmas rely on its full-support prior, while splitting a sum requires no cancellation.

- **local** · [`Agreement.mass_positive`](../PhilLib/Epistemology/Agreement.lean#L57)
- **local** · [`Agreement.cell_positive`](../PhilLib/Epistemology/Agreement.lean#L72)
- **local** · [`Agreement.mass_split`](../PhilLib/Epistemology/Agreement.lean#L77)
- **adapted** · [`Agreement.aggregate`](../PhilLib/Epistemology/Agreement.lean#L103)

<a id="origin-phillibarmchairfixes_iff"></a>

### From lexical extension to epistemic availability

[Scope and interpretation](Audit.md#phillibarmchairfixes_iff)

**Earlier basis**  Armchair.atUse, split and selective with Language.Externalism.Fixes.

**Context only**  [mckinsey-1991](Bibliography.md#mckinsey-1991) · [Work](https://philarchive.org/archive/MCKAAP) · [Reading copy](https://philarchive.org/archive/MCKAAT-5) · Pp. 13 and 15, contrast between (2a) and (2b).

McKinsey distinguishes metaphysical entailment from a conceptual route to an environmental conclusion available by reflection.

**Assessment**  Fixing an extension is pointwise entailment in the lexical model. A relational box admits that conditional, whereas a closed selective analysis can omit it. This choice of analyses illustrates the gap without identifying conceptual implication with a box.

- **local** · [`Armchair.fixes_iff`](../PhilLib/Epistemology/Armchair.lean#L57) · [Equivalent](Graph.html#PhilLib.Armchair.fixes_iff)
- **local** · [`Armchair.box_link`](../PhilLib/Epistemology/Armchair.lean#L64) · [Implies](Graph.html#PhilLib.Armchair.box_link)
- **local** · [`Armchair.selective_case`](../PhilLib/Epistemology/Armchair.lean#L81)

<a id="origin-phillibarmchairreductio"></a>

### The armchair reductio

[Scope and interpretation](Audit.md#phillibarmchairreductio)

**Passage**  [mckinsey-1991](Bibliography.md#mckinsey-1991) · [Work](https://philarchive.org/archive/MCKAAP) · [Reading copy](https://philarchive.org/archive/MCKAAT-5) · Page 15, conceptual implication (2b) and the inconsistent triad (1), (2b), (3).

**Assessment**  The two available propositions and closure reproduce the deductive step of the reductio. The conceptual link enters as an available conditional. Its availability cannot be inferred from truth-functional implication alone.

- **adapted** · [`Armchair.reductio`](../PhilLib/Epistemology/Armchair.lean#L45) · [Implies](Graph.html#PhilLib.Armchair.reductio)

<a id="origin-phillibarmchairtwo_closed"></a>

### Removing each premise of the externalist challenge

[Scope and interpretation](Audit.md#phillibarmchairtwo_closed)

**Earlier basis**  Armchair.test, two, premisesOnly and commitment on three possibilities.

**Passage**  [mckinsey-1991](Bibliography.md#mckinsey-1991) · [Work](https://philarchive.org/archive/MCKAAP) · [Reading copy](https://philarchive.org/archive/MCKAAT-5) · P. 15, triad (1), (2b), (3) and the deduction of E.

The proposed contradiction relies on deducing an environmental fact from premises knowable a priori.

**Assessment**  PhilLib separates availability of the conditional from closure under modus ponens. The two-point tests and the withheld conclusion witness premise deletion. Minimality for the resulting four demands depends on retaining factivity and truth without fixing a global entailment.

- **local** · [`Armchair.two_closed`](../PhilLib/Epistemology/Armchair.lean#L118)
- **local** · [`Armchair.withheld`](../PhilLib/Epistemology/Armchair.lean#L126)
- **adapted** · [`Armchair.four_way`](../PhilLib/Epistemology/Armchair.lean#L139) · [MinimalConflict](Graph.html#PhilLib.Armchair.four_way)

<a id="origin-phillibbeliefrevisionharper_acceptance"></a>

### Levi and Harper round trips

[Scope and interpretation](Audit.md#phillibbeliefrevisionharper_acceptance)

**Earlier basis**  §§1–2, Levi construction and revision postulate (+6) linking revision to contraction.

**Passage**  [agm-1985](Bibliography.md#agm-1985) · [Work](https://doi.org/10.2307/2274239) · [Reading copy](https://fitelson.org/piksi/piksi_22/agm.pdf) · Sections 1–2, Levi identity and (+6), PDF pp. 2–4, especially Observation 2.3.

**Assessment**  Harper acceptance interprets the intersection in (+6) through a union of live possibilities. Classical complements and extensional equality of world-set functions support the two exact round-trip criteria. These latter characterizations concern the encoding.

- **adapted** · [`BeliefRevision.harper_acceptance`](../PhilLib/Epistemology/BeliefRevision.lean#L44) · [Equivalent](Graph.html#PhilLib.BeliefRevision.harper_acceptance)
- **local** · [`BeliefRevision.levi_harper_iff`](../PhilLib/Epistemology/BeliefRevision.lean#L56) · [Equivalent](Graph.html#PhilLib.BeliefRevision.levi_harper_iff)
- **local** · [`BeliefRevision.harper_levi_iff`](../PhilLib/Epistemology/BeliefRevision.lean#L85) · [Equivalent](Graph.html#PhilLib.BeliefRevision.harper_levi_iff)

<a id="origin-phillibbeliefrevisionmonotone_iff_flat"></a>

### Flatness versus decisiveness

[Scope and interpretation](Audit.md#phillibbeliefrevisionmonotone_iff_flat)

**Earlier basis**  PhilLib.BeliefRevision.MonotoneInputs, Decisive and PhilLib.Counterfactual.cem_all_iff_noTies.

**Local basis**  BeliefRevision.revise and Counterfactual.cem_all_iff_noTies.

**Assessment**  Singleton inputs force a constant row if selection is monotone under enlarging the input. Pair inputs expose every tie when all propositions must be decided. The conflict uses two worlds, and either condition can hold alone. Here monotonicity concerns inclusion of selected worlds. The beliefs true throughout those worlds vary contravariantly.

- **local** · [`BeliefRevision.monotone_iff_flat`](../PhilLib/Epistemology/BeliefRevision.lean#L294) · [Equivalent](Graph.html#PhilLib.BeliefRevision.monotone_iff_flat)
- **local** · [`BeliefRevision.decisive_iff_no_ties`](../PhilLib/Epistemology/BeliefRevision.lean#L308) · [Equivalent](Graph.html#PhilLib.BeliefRevision.decisive_iff_no_ties)
- **local** · [`BeliefRevision.monotonicity_decisiveness_conflict`](../PhilLib/Epistemology/BeliefRevision.lean#L315) · [Conflict](Graph.html#PhilLib.BeliefRevision.monotonicity_decisiveness_conflict)

<a id="origin-phillibbeliefrevisionranked_levi_harper"></a>

### Induced contraction

[Scope and interpretation](Audit.md#phillibbeliefrevisionranked_levi_harper)

**Earlier basis**  §2, contraction postulates for inclusion, success and recovery and revision postulate (+6).

**Passage**  [agm-1985](Bibliography.md#agm-1985) · [Work](https://doi.org/10.2307/2274239) · [Reading copy](https://fitelson.org/piksi/piksi_22/agm.pdf) · Section 2, contraction conditions 2, 4 and 6 and Observation 2.3, PDF p. 4.

**Assessment**  The contraction postulates motivate inclusion, recovery and success. Minimal counterexample worlds implement the last test only for a nonvalid target. Reconstructing the ranked operator through both identities is a consequence of the library’s round-trip result.

- **local** · [`BeliefRevision.ranked_levi_harper`](../PhilLib/Epistemology/BeliefRevision.lean#L163)
- **adapted** · [`BeliefRevision.ranked_contraction`](../PhilLib/Epistemology/BeliefRevision.lean#L167)
- **adapted** · [`BeliefRevision.contraction_success`](../PhilLib/Epistemology/BeliefRevision.lean#L174)

<a id="origin-phillibbeliefrevisionranked_success"></a>

### Choosing minimal worlds

[Scope and interpretation](Audit.md#phillibbeliefrevisionranked_success)

**Earlier basis**  §2, revision postulates (+2)–(+4), and §3, supplementary postulates (+7) and (+8).

**Passage**  [agm-1985](Bibliography.md#agm-1985) · [Work](https://doi.org/10.2307/2274239) · [Reading copy](https://fitelson.org/piksi/piksi_22/agm.pdf) · Section 2, (+2)–(+4) and Observation 2.3, PDF p. 4. Section 3, (+7)–(+8), PDF p. 6.

**Assessment**  PhilLib realizes the basic and supplementary requirements by minimizing natural ranks. Nonempty choice for satisfiable inputs supplies one consistency direction and success gives the other. The prior inclusion lemma is a fact about retaining tied minima. The conditional equality combines two inclusions under live overlap.

- **adapted** · [`BeliefRevision.ranked_success`](../PhilLib/Epistemology/BeliefRevision.lean#L122)
- **adapted** · [`BeliefRevision.consistent_iff`](../PhilLib/Epistemology/BeliefRevision.lean#L125) · [Equivalent](Graph.html#PhilLib.BeliefRevision.consistent_iff)
- **adapted** · [`BeliefRevision.superexpansion`](../PhilLib/Epistemology/BeliefRevision.lean#L135) · [Implies](Graph.html#PhilLib.BeliefRevision.superexpansion)
- **adapted** · [`BeliefRevision.conditional_expansion`](../PhilLib/Epistemology/BeliefRevision.lean#L141) · [Equivalent](Graph.html#PhilLib.BeliefRevision.conditional_expansion)
- **local** · [`BeliefRevision.ranked_inclusion`](../PhilLib/Epistemology/BeliefRevision.lean#L151)
- **adapted** · [`BeliefRevision.vacuity`](../PhilLib/Epistemology/BeliefRevision.lean#L155) · [Equivalent](Graph.html#PhilLib.BeliefRevision.vacuity)

<a id="origin-phillibbeliefrevisionrestrict_selection"></a>

### Revision by a disjunction

[Scope and interpretation](Audit.md#phillibbeliefrevisionrestrict_selection)

**Earlier basis**  §3, the two supplementary revision postulates. The factoring equivalence concerns semantic changes.

**Passage**  [agm-1985](Bibliography.md#agm-1985) · [Work](https://doi.org/10.2307/2274239) · [Reading copy](https://fitelson.org/piksi/piksi_22/agm.pdf) · Section 3, supplementary revision postulates (+7) and (+8), PDF p. 6.

**Assessment**  The paired postulates translate to restricting a prior selection when some selected point survives. The proof by unions also uses success and selection on inhabited inputs. Neither the exact factoring equivalence in predicate semantics nor its ranked corollary is credited to this passage.

- **adapted** · [`BeliefRevision.restrict_selection`](../PhilLib/Epistemology/BeliefRevision.lean#L207)
- **local** · [`BeliefRevision.factoring_iff_supplementary`](../PhilLib/Epistemology/BeliefRevision.lean#L220) · [Equivalent](Graph.html#PhilLib.BeliefRevision.factoring_iff_supplementary)
- **local** · [`BeliefRevision.ranked_factoring`](../PhilLib/Epistemology/BeliefRevision.lean#L284)

<a id="origin-phillibcausalknowledgepathappend"></a>

### From single links to explanatory routes

[Scope and interpretation](Audit.md#phillibcausalknowledgepathappend)

**Earlier basis**  Path and Connected, inductive route constructors.

**Local basis**  CausalKnowledge.Path.edge, Path.more and Connected.

**Assessment**  Path induction proves concatenation, enlargement and preservation of invariant properties. Applying these operations to the forward arm or the belief arm of a fork yields connection monotonicity and relay. This does not establish reliable transmission of knowledge.

- **local** · [`CausalKnowledge.Path.append`](../PhilLib/Epistemology/CausalKnowledge.lean#L25)
- **local** · [`CausalKnowledge.Path.map`](../PhilLib/Epistemology/CausalKnowledge.lean#L31)
- **local** · [`CausalKnowledge.Path.invariant`](../PhilLib/Epistemology/CausalKnowledge.lean#L37)
- **local** · [`CausalKnowledge.connected_mono`](../PhilLib/Epistemology/CausalKnowledge.lean#L48)
- **local** · [`CausalKnowledge.relay`](../PhilLib/Epistemology/CausalKnowledge.lean#L55)

<a id="origin-phillibcausalknowledgefrom_fact"></a>

### Appropriateness and the direction of causation

[Scope and interpretation](Audit.md#phillibcausalknowledgefrom_fact)

**Earlier basis**  Link, FromFact, Appropriate and Bare.

**Passage**  [goldman-1967](Bibliography.md#goldman-1967) · [Work](https://www.joelvelasco.net/teaching/4330/goldman67-causaltheory.pdf) · Pp. 364–365 on the future-event example and p. 369 on appropriate connection.

Goldman allows a common cause of fact and belief as well as the fact producing belief. He separately requires an appropriate connection.

**Assessment**  The directed route therefore suffices for the connection clause. Filtering edges gives the bare-route implication and accepting each edge gives a converse. Forbidding incoming edges to the fact blocks forks. Those recovery conditions concern the graph, leaving warrant unspecified.

- **adapted** · [`CausalKnowledge.from_fact`](../PhilLib/Epistemology/CausalKnowledge.lean#L91) · [Implies](Graph.html#PhilLib.CausalKnowledge.from_fact)
- **local** · [`CausalKnowledge.appropriate_bare`](../PhilLib/Epistemology/CausalKnowledge.lean#L95) · [Implies](Graph.html#PhilLib.CausalKnowledge.appropriate_bare)
- **local** · [`CausalKnowledge.all_eligible`](../PhilLib/Epistemology/CausalKnowledge.lean#L99)
- **local** · [`CausalKnowledge.root_iff`](../PhilLib/Epistemology/CausalKnowledge.lean#L104)

<a id="origin-phillibcausalknowledgeprediction_fork"></a>

### Prediction through a common cause

[Scope and interpretation](Audit.md#phillibcausalknowledgeprediction_fork)

**Earlier basis**  Pages 363–365, report and common-cause prediction examples.

**Passage**  [goldman-1967](Bibliography.md#goldman-1967) · [Work](https://www.joelvelasco.net/teaching/4330/goldman67-causaltheory.pdf) · Pages 363–365, report error and the prediction about going downtown, especially pp. 364–365 on common causation.

**Assessment**  Goldman’s prediction uses an intention with distinct routes to the belief and the future event. PhilLib compresses this structure to a fork. The two proper-inclusion claims compare specified graph tests, with a report example supplying an additional failure of reconstruction.

- **adapted** · [`CausalKnowledge.prediction_fork`](../PhilLib/Epistemology/CausalKnowledge.lean#L157)
- **local** · [`CausalKnowledge.directed_strict`](../PhilLib/Epistemology/CausalKnowledge.lean#L168) · [Strict](Graph.html#PhilLib.CausalKnowledge.directed_strict)
- **local** · [`CausalKnowledge.appropriate_strict`](../PhilLib/Epistemology/CausalKnowledge.lean#L174) · [Strict](Graph.html#PhilLib.CausalKnowledge.appropriate_strict)

<a id="origin-phillibcausalknowledgereport_bare"></a>

### The misprinted report

[Scope and interpretation](Audit.md#phillibcausalknowledgereport_bare)

**Earlier basis**  Page 363, Figure 2 and the typographical error example.

**Passage**  [goldman-1967](Bibliography.md#goldman-1967) · [Work](https://www.joelvelasco.net/teaching/4330/goldman67-causaltheory.pdf) · Page 363, Figure 2 and the printing and reading errors.

**Assessment**  The printing error and missed negation motivate a route that transmits the right verdict by accident. Making both inferential safeguards free parameters on a fixed route yields the exact conjunction criterion in Lean.

- **adapted** · [`CausalKnowledge.report_bare`](../PhilLib/Epistemology/CausalKnowledge.lean#L133)
- **local** · [`CausalKnowledge.report_iff`](../PhilLib/Epistemology/CausalKnowledge.lean#L137) · [Equivalent](Graph.html#PhilLib.CausalKnowledge.report_iff)

<a id="origin-phillibcoherencedeletion_iff"></a>

### Deletion and single support

[Scope and interpretation](Audit.md#phillibcoherencedeletion_iff)

**Earlier basis**  Deductive, Without, Redundant and SingleSupport.

**Passage**  [rescher-1973](Bibliography.md#rescher-1973) · [Work](https://www.contrib.andrew.cmu.edu/~kk3n/epistclass/russell-rescher.pdf) · Reprint pp. 181–182, condition (i), its redundancy gloss and conditions (ii)–(iii).

Rescher explains derivability from the remainder as preservation of inferential content upon deleting any claim. Consistency and interlinkage are further requirements.

**Assessment**  Lean compares sets of satisfying worlds before and after deletion and includes consistency. Support by one distinct member is sufficient by weakening. Neither test enforces the extra interlinkage condition. Distinct indices can carry equivalent contents.

- **adapted** · [`Coherence.deletion_iff`](../PhilLib/Epistemology/Coherence.lean#L36) · [Equivalent](Graph.html#PhilLib.Coherence.deletion_iff)
- **local** · [`Coherence.single_suffices`](../PhilLib/Epistemology/Coherence.lean#L54) · [Implies](Graph.html#PhilLib.Coherence.single_suffices)

<a id="origin-phillibcoherencerival_systems"></a>

### Incompatible coherent systems

[Scope and interpretation](Audit.md#phillibcoherencerival_systems)

**Passage**  [bonjour-1976](Bibliography.md#bonjour-1976) · [Work](https://bigfatgenius.com/3340/Bonjour%20-%20Coherence%20Theory%20of%20Empirical%20Knowledge.pdf) · Pages 288–289, explanatory connections and objection (I) about equally coherent alternatives.

**Assessment**  BonJour raises a challenge about incompatible alternatives. PhilLib realizes it with two separately satisfiable triples under deductive coherence. The example cannot establish parity of the wider explanatory virtues that could select a system.

- **adapted** · [`Coherence.rival_systems`](../PhilLib/Epistemology/Coherence.lean#L121) · [Conflict](Graph.html#PhilLib.Coherence.rival_systems)

<a id="origin-phillibcoherencetriple_coherent"></a>

### Collective deductive support

[Scope and interpretation](Audit.md#phillibcoherencetriple_coherent)

**Context only**  [rescher-1973](Bibliography.md#rescher-1973) · [Work](https://www.contrib.andrew.cmu.edu/~kk3n/epistclass/russell-rescher.pdf) · Linked reprint pp. 181–182, conditions (i)–(iii), redundancy and deductive interlinkage.

**Assessment**  The reprint supplies the redundancy and consistency requirements. Testing a conjunction against its two conjuncts isolates collective support. The example and the two proper inclusions omit the additional interlinkage requirement, so their force is limited to this reduced theory.

- **local** · [`Coherence.triple_coherent`](../PhilLib/Epistemology/Coherence.lean#L75)
- **local** · [`Coherence.collective_only`](../PhilLib/Epistemology/Coherence.lean#L86)
- **local** · [`Coherence.single_strict`](../PhilLib/Epistemology/Coherence.lean#L95) · [Strict](Graph.html#PhilLib.Coherence.single_strict)
- **local** · [`Coherence.coherence_strict`](../PhilLib/Epistemology/Coherence.lean#L110) · [Strict](Graph.html#PhilLib.Coherence.coherence_strict)

<a id="origin-phillibcredencecertain_meet"></a>

### Ratio characterization

[Scope and interpretation](Audit.md#phillibcredencecertain_meet)

**Earlier basis**  Chapter 3, pp. 52–54, the invariance condition and the two-answer updating scheme.

**Passage**  [jeffrey-2004](Bibliography.md#jeffrey-2004) · [Work](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf) · Chapter 3, §3.1, pp. 52–53, invariant conditional probabilities, odds and probability factors (1)–(3).

**Assessment**  Jeffrey states both directions connecting conditioning to certainty and invariance. Lean uses integer quotes and cross multiplication for relative prices, so no division by a zero subevent is needed. The initial meet calculation supplies a separate coherent-price lemma.

- **local** · [`Credence.certain_meet`](../PhilLib/Epistemology/Conditionalization.lean#L88)
- **adapted** · [`Credence.update_ratios`](../PhilLib/Epistemology/Conditionalization.lean#L106)
- **adapted** · [`Credence.ratios_iff`](../PhilLib/Epistemology/Conditionalization.lean#L117) · [Equivalent](Graph.html#PhilLib.Credence.ratios_iff)

<a id="origin-phillibcredencecomplement"></a>

### Consequences of coherence

[Scope and interpretation](Audit.md#phillibcredencecomplement)

**Earlier basis**  Coherent.norm and Coherent.add.

**Passage**  [jeffrey-2004](Bibliography.md#jeffrey-2004) · [Work](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf) · §1.3, pp. 9–12, Not and Implication.

Jeffrey obtains the complement identity and order preservation under logical implication from finite additivity with normalized probabilities in the unit interval.

**Assessment**  The complement and implication laws are the same after dividing quotes by the positive scale. The library derives the upper bound using nonnegative complementary prices and obtains the null quote by splitting certainty. Jeffrey builds the unit interval into his presentation.

- **attested** · [`Credence.complement`](../PhilLib/Epistemology/Credence.lean#L55)
- **local** · [`Credence.bounded`](../PhilLib/Epistemology/Credence.lean#L66)
- **local** · [`Credence.zero`](../PhilLib/Epistemology/Credence.lean#L71)
- **attested** · [`Credence.monotone`](../PhilLib/Epistemology/Credence.lean#L78)

<a id="origin-phillibcredencedecomposition"></a>

### Atomic representation of probabilism

[Scope and interpretation](Audit.md#phillibcredencedecomposition)

**Earlier basis**  Page 270, discussion of weights of state descriptions and prior probabilities.

**Passage**  [kemeny-1955](Bibliography.md#kemeny-1955) · [Work](https://fitelson.org/probability/kemeny.pdf) · Page 270, weights for state descriptions and their use for prior probabilities.

**Assessment**  The finite representation reworks the assignment of weights to state descriptions. Summation along a duplicate-free covering list proves the reverse implication in the integer-price setting. Decomposition for partial lists covering a single event is a separate tool.

- **local** · [`Credence.decomposition`](../PhilLib/Epistemology/Credence.lean#L136)
- **adapted** · [`Credence.atomic_iff`](../PhilLib/Epistemology/Credence.lean#L193) · [Equivalent](Graph.html#PhilLib.Credence.atomic_iff)

<a id="origin-phillibcredencedutch_iff"></a>

### Finite Dutch book equivalence

[Scope and interpretation](Audit.md#phillibcredencedutch_iff)

**Passage**  [kemeny-1955](Bibliography.md#kemeny-1955) · [Work](https://fitelson.org/probability/kemeny.pdf) · Pages 264–269, fairness, necessity of the probability laws and Theorems 1–2.

**Assessment**  Kemeny’s ordinary fairness theorem and the necessity argument are combined for finite spaces with prices in a common unit. The no-book predicate bars loss at every state, so weights of zero remain possible. Strict fairness would require a further condition.

- **adapted** · [`Credence.dutch_iff`](../PhilLib/Epistemology/DutchBook.lean#L159) · [Equivalent](Graph.html#PhilLib.Credence.dutch_iff)

<a id="origin-phillibcredencejoint_mass"></a>

### Signal-cell reports

[Scope and interpretation](Audit.md#phillibcredencejoint_mass)

**Earlier basis**  Agreement.Balanced and Agreement.Posterior.

**Passage**  [aumann-1976](Bibliography.md#aumann-1976) · [Work](https://doi.org/10.1214/aos/1176343654) · [Reading copy](https://www.haverford.edu/sites/default/files/Aumann1976.pdf) · Pp. 1236–1237, information partitions and the definition of the posterior qi.

Each agent conditions the common prior on the information cell containing the actual state.

**Assessment**  Joint mass is a finite-sum identity connecting two weight conventions. Cross multiplication then identifies the report with conditioning on that cell. Full support ensures a positive denominator. This comparison needs no hypothesis of common knowledge.

- **local** · [`Credence.joint_mass`](../PhilLib/Epistemology/Conditionalization.lean#L159)
- **adapted** · [`Credence.posterior_iff`](../PhilLib/Epistemology/Conditionalization.lean#L169) · [Equivalent](Graph.html#PhilLib.Credence.posterior_iff)

<a id="origin-phillibcredencemass_union"></a>

### From a finite prior to a coherent book

[Scope and interpretation](Audit.md#phillibcredencemass_union)

**Earlier basis**  Agreement.mass and Agreement.Prior.

**Context only**  [kemeny-1955](Bibliography.md#kemeny-1955) · [Work](https://fitelson.org/probability/kemeny.pdf) · §6, p. 270, equation (16) and the discussion of weights.

A disjunction of state descriptions receives the sum of their masses. The masses are nonnegative and sum to one, with strict fairness imposing positivity.

**Assessment**  Lean starts from a finite enumeration with integral masses and a positive total. Splitting a disjoint union verifies the constructed book. Applying that proof to a full-support prior also requires a witness to inhabit the space. These are construction lemmas in the reverse direction from recovery of masses.

- **local** · [`Credence.mass_union`](../PhilLib/Epistemology/Credence.lean#L93)
- **local** · [`Credence.coherent_weighted`](../PhilLib/Epistemology/Credence.lean#L110)
- **local** · [`Credence.coherent_prior`](../PhilLib/Epistemology/Credence.lean#L123)

<a id="origin-phillibcredencemixture_iff"></a>

### Two-answer probability kinematics

[Scope and interpretation](Audit.md#phillibcredencemixture_iff)

**Earlier basis**  Chapter 3, §3.2, p. 54, the two-answer formula and invariance.

**Passage**  [jeffrey-2004](Bibliography.md#jeffrey-2004) · [Work](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf) · Chapter 3, §§3.1–3.2, pp. 52–54, invariant odds and the two-answer probability kinematics formula.

**Assessment**  Jeffrey obtains the mixture from invariance. The finite biconditional also reconstructs stability from the mixture by testing intersections. The second equivalence translates invariant odds to one-cell rigidity with positive prior cell mass.

- **adapted** · [`Credence.mixture_iff`](../PhilLib/Epistemology/Jeffrey.lean#L45) · [Equivalent](Graph.html#PhilLib.Credence.mixture_iff)
- **adapted** · [`Credence.stable_ratios`](../PhilLib/Epistemology/Jeffrey.lean#L31) · [Equivalent](Graph.html#PhilLib.Credence.stable_ratios)

<a id="origin-phillibcredencesame_price"></a>

### Portfolios and probability laws

[Scope and interpretation](Audit.md#phillibcredencesame_price)

**Earlier basis**  Pages 8–9, prices of an event ticket and of disjoint component tickets.

**Passage**  [jeffrey-2004](Bibliography.md#jeffrey-2004) · [Work](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf) · Pages 8–9, pricing a ticket against disjoint component tickets.

**Assessment**  Jeffrey compares trades with identical payoffs to justify additivity. Finite buy and sell lists extend the payoff argument to portfolios and yield the finite normalization and additivity tests. No countable betting claim is inferred.

- **adapted** · [`Credence.same_price`](../PhilLib/Epistemology/DutchBook.lean#L43)
- **adapted** · [`Credence.noBook_coherent`](../PhilLib/Epistemology/DutchBook.lean#L56) · [Implies](Graph.html#PhilLib.Credence.noBook_coherent)

<a id="origin-phillibcredencesharp_strict"></a>

### Conditioning as a boundary case

[Scope and interpretation](Audit.md#phillibcredencesharp_strict)

**Earlier basis**  Chapter 3, §§3.1–3.2, pp. 51–54, certainty and invariance.

**Passage**  [jeffrey-2004](Bibliography.md#jeffrey-2004) · [Work](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf) · Chapter 3, §§3.1–3.2, pp. 51–54, certainty, invariance and generalized conditioning.

**Assessment**  The sharp rule follows the certainty and invariance argument with rigidity phrased on both cells. The three-state instance with a posterior news probability of four fifths tests failure of the converse if certainty is dropped.

- **local** · [`Credence.sharp_strict`](../PhilLib/Epistemology/Jeffrey.lean#L102) · [Strict](Graph.html#PhilLib.Credence.sharp_strict)
- **adapted** · [`Credence.sharp_iff`](../PhilLib/Epistemology/Jeffrey.lean#L80) · [Equivalent](Graph.html#PhilLib.Credence.sharp_iff)

<a id="origin-phillibcredencesuccessive"></a>

### Successive sharp observations

[Scope and interpretation](Audit.md#phillibcredencesuccessive)

**Earlier basis**  Update equations and commutation of meet.

**Context only**  [jeffrey-2004](Bibliography.md#jeffrey-2004) · [Work](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf) · §1.4, pp. 12–13, quotient rule, and §3.4, pp. 57–58, updating twice.

Jeffrey distinguishes modes of updating when asking whether order matters. Replacing probabilities on a partition can make the second assignment decisive.

**Assessment**  The library composes two sharp quotient updates. Positivity at both steps makes the intersection positive in the original book. Cancellation gives conditioning on that intersection, hence agreement of the two orders when both are defined. No corresponding general commutation rule for uncertain reports follows.

- **local** · [`Credence.successive`](../PhilLib/Epistemology/Conditionalization.lean#L132)
- **local** · [`Credence.order_independent`](../PhilLib/Epistemology/Conditionalization.lean#L149)

<a id="origin-phillibcredencetotal_add"></a>

### Weighted receipts and obligations

[Scope and interpretation](Audit.md#phillibcredencetotal_add)

**Earlier basis**  Credence.total, atomic_iff and receipts.

**Passage**  [kemeny-1955](Bibliography.md#kemeny-1955) · [Work](https://fitelson.org/probability/kemeny.pdf) · Pp. 267–269, expected-profit lemma, equations (8)–(11) and Theorems 1–2.

The expected profit vanishes under the probability conditions. Normalization ensures a positive-weight outcome, and strict fairness draws on positivity at each possible outcome.

**Assessment**  PhilLib separates the two sides of a bet to avoid subtraction. Linearity, the ticket identity and the two order lemmas support the balance proof. Equal expected receipts and obligations encode the zero-profit argument for unconditional lists of tickets. The positive-weight witness needs only a normalized nonnegative sum.

- **local** · [`Credence.total_add`](../PhilLib/Epistemology/DutchBook.lean#L81)
- **local** · [`Credence.total_const`](../PhilLib/Epistemology/DutchBook.lean#L90)
- **local** · [`Credence.total_ticket`](../PhilLib/Epistemology/DutchBook.lean#L97)
- **local** · [`Credence.total_mono`](../PhilLib/Epistemology/DutchBook.lean#L105)
- **local** · [`Credence.total_strict`](../PhilLib/Epistemology/DutchBook.lean#L112)
- **local** · [`Credence.fair_tickets`](../PhilLib/Epistemology/DutchBook.lean#L127)
- **adapted** · [`Credence.balanced`](../PhilLib/Epistemology/DutchBook.lean#L136)
- **attested** · [`Credence.some_positive`](../PhilLib/Epistemology/DutchBook.lean#L145)

<a id="origin-phillibcredenceupdate_iff"></a>

### Updating a book

[Scope and interpretation](Audit.md#phillibcredenceupdate_iff)

**Earlier basis**  Chapter 3, §§3.1–3.2, pp. 51–54, conditioning and uncertain data.

**Passage**  [jeffrey-2004](Bibliography.md#jeffrey-2004) · [Work](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf) · Chapter 3, §3.1, pp. 51–53, conditioning and certainty, especially p. 52 n. 1.

**Assessment**  The implication from conditioning to certainty is part of Jeffrey’s argument. The implementation makes a canonical book, compares it up to scale, cancels the evidence price and checks coherence and preservation of zeros. These consequences use the particular representation of sharp updating.

- **local** · [`Credence.update_iff`](../PhilLib/Epistemology/Conditionalization.lean#L40) · [Equivalent](Graph.html#PhilLib.Credence.update_iff)
- **local** · [`Credence.condition_update`](../PhilLib/Epistemology/Conditionalization.lean#L45)
- **local** · [`Credence.unique`](../PhilLib/Epistemology/Conditionalization.lean#L49)
- **local** · [`Credence.coherent_update`](../PhilLib/Epistemology/Conditionalization.lean#L58)
- **adapted** · [`Credence.update_certain`](../PhilLib/Epistemology/Conditionalization.lean#L74)
- **local** · [`Credence.preserve_zero`](../PhilLib/Epistemology/Conditionalization.lean#L80)

<a id="origin-phillibcredenceupdate_strict"></a>

### Certainty without rescaling

[Scope and interpretation](Audit.md#phillibcredenceupdate_strict)

**Earlier basis**  flat, news, concentrated and preserve_zero.

**Passage**  [jeffrey-2004](Bibliography.md#jeffrey-2004) · [Work](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf) · §3.1, pp. 51–52, conditioning and Examples 1–2.

Jeffrey uses the card examples to show why acquiring certainty about a datum leaves open how probabilities within that datum change.

**Assessment**  The three-state flat book permits a coherent concentrated posterior certain of the evidence even though simple conditioning retains equal weights. The other witness fixes a concentrated prior. Its conflict uses preservation of a zero price, a separate constraint on creating support.

- **adapted** · [`Credence.update_strict`](../PhilLib/Epistemology/Conditionalization.lean#L198) · [Strict](Graph.html#PhilLib.Credence.update_strict)
- **local** · [`Credence.dogmatic_conflict`](../PhilLib/Epistemology/Conditionalization.lean#L210) · [Conflict](Graph.html#PhilLib.Credence.dogmatic_conflict)

<a id="origin-phillibcredenceweak_iff"></a>

### Weak losses and regularity

[Scope and interpretation](Audit.md#phillibcredenceweak_iff)

**Earlier basis**  NoWeakBook, Regular and the zero-priced singleton sale.

**Passage**  [kemeny-1955](Bibliography.md#kemeny-1955) · [Work](https://fitelson.org/probability/kemeny.pdf) · Pp. 264–265 and 269–270, strict fairness, Theorem 2 and condition (3′).

Kemeny distinguishes guaranteed gain from possible gain without risk of loss. Strict fairness requires positive weights on all possible state descriptions.

**Assessment**  With all singleton events, even one free ticket on a possible state violates the stronger criterion. Lean reconstructs strict fairness for unconditional integral tickets on an inhabited finite space. The concentrated and uniform three-state books witness proper inclusion.

- **adapted** · [`Credence.weak_iff`](../PhilLib/Epistemology/DutchBook.lean#L171) · [Equivalent](Graph.html#PhilLib.Credence.weak_iff)
- **local** · [`Credence.weak_strict`](../PhilLib/Epistemology/DutchBook.lean#L193) · [Strict](Graph.html#PhilLib.Credence.weak_strict)

<a id="origin-phillibepistemologybeliefscopeawareness_iff"></a>

### What the bridges require

[Scope and interpretation](Audit.md#phillibepistemologybeliefscopeawareness_iff)

**Earlier basis**  §2, formulas L1 and L2 and their relation conditions on pp. 472–473.

**Passage**  [halpern-samet-segev-2009](Bibliography.md#halpern-samet-segev-2009) · [Work](https://doi.org/10.1017/S1755020309990141) · [Reading copy](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Authors’ manuscript §2, pp. 6–7, L1 and L2 and their frame conditions, and Proposition A.2, pp. 19–20.

**Assessment**  L2 constrains a knowledge step followed by belief. With KD45, seriality and equal successor cells strengthen this to an upper bound. L1 yields the matching lower cell bound only under S5. The interval criterion for factive relations combines the bounds without requiring transitivity.

- **adapted** · [`Epistemology.BeliefScope.awareness_iff`](../PhilLib/Epistemology/BeliefScope.lean#L52) · [Equivalent](Graph.html#PhilLib.Epistemology.BeliefScope.awareness_iff)
- **adapted** · [`Epistemology.BeliefScope.inclusion_iff`](../PhilLib/Epistemology/BeliefScope.lean#L66) · [Equivalent](Graph.html#PhilLib.Epistemology.BeliefScope.inclusion_iff)
- **local** · [`Epistemology.BeliefScope.bounds_iff`](../PhilLib/Epistemology/BeliefScope.lean#L80) · [Equivalent](Graph.html#PhilLib.Epistemology.BeliefScope.bounds_iff)

<a id="origin-phillibepistemologybeliefscopeexpresses_cell_iff"></a>

### Implicit determination and explicit expression

[Scope and interpretation](Audit.md#phillibepistemologybeliefscopeexpresses_cell_iff)

**Earlier basis**  §4.1, Theorems 4.1 and 4.4 on explicit and implicit definability.

**Context only**  [halpern-samet-segev-2009](Bibliography.md#halpern-samet-segev-2009) · [Work](https://doi.org/10.1017/S1755020309990141) · [Reading copy](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Authors’ manuscript §§3–4.1, Theorems 4.1 and 4.4 on explicit and implicit definition.

**Assessment**  The source asks for a uniform formula across a logic. Here an expression may depend on the individual belief frame and is tested for one letter over every valuation. The exact factivity threshold and the conflict in a fixed class of S4 expansions apply at this different level.

- **local** · [`Epistemology.BeliefScope.expresses_cell_iff`](../PhilLib/Epistemology/BeliefScope.lean#L310)
- **local** · [`Epistemology.BeliefScope.definition_conflict`](../PhilLib/Epistemology/BeliefScope.lean#L318) · [Conflict](Graph.html#PhilLib.Epistemology.BeliefScope.definition_conflict)

<a id="origin-phillibepistemologybeliefscopeindependent_of_split"></a>

### Irredundancy of the two bridges

[Scope and interpretation](Audit.md#phillibepistemologybeliefscopeindependent_of_split)

**Earlier basis**  PhilLib.Epistemology.BeliefScope.inclusion_iff, awareness_iff and pairFamily in PhilLib.Logic.MinimalConflict.

**Context only**  [halpern-samet-segev-2009](Bibliography.md#halpern-samet-segev-2009) · [Work](https://doi.org/10.1017/S1755020309990141) · [Reading copy](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Authors’ manuscript pp. 6, 10–11 and 19, L1–L2, Theorem 4.4 and Proposition A.2.

Halpern, Samet and Segev link knowledge and belief by Kp → Bp and Bp → KBp, and obtain a unique S5 expansion of a KD45 model with these links.

**Assessment**  Holding belief fixed, PhilLib constructs four knowledge relations when one cell has two points and another cell exists. Incomparability forces exactly this split. The minimality result uses the same witnesses to test the deletion of each bridge. A unique expansion alone does not imply either deletion matters.

- **local** · [`Epistemology.BeliefScope.independent_of_split`](../PhilLib/Epistemology/BeliefScope.lean#L180) · [Independent](Graph.html#PhilLib.Epistemology.BeliefScope.independent_of_split)
- **local** · [`Epistemology.BeliefScope.split_of_incomparable`](../PhilLib/Epistemology/BeliefScope.lean#L207)
- **local** · [`Epistemology.BeliefScope.independence_iff`](../PhilLib/Epistemology/BeliefScope.lean#L230)
- **local** · [`Epistemology.BeliefScope.minimal_iff`](../PhilLib/Epistemology/BeliefScope.lean#L241)

<a id="origin-phillibepistemologybeliefscopelocality"></a>

### The expressive boundary

[Scope and interpretation](Audit.md#phillibepistemologybeliefscopelocality)

**Earlier basis**  §3, explicit definability, and Appendix Proposition A.5, the true-belief formula.

**Passage**  [halpern-samet-segev-2009](Bibliography.md#halpern-samet-segev-2009) · [Work](https://doi.org/10.1017/S1755020309990141) · [Reading copy](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Authors’ manuscript §3 and Appendix, Proposition A.5, p. 20, formula for the reflexive closure.

**Assessment**  A fixed-frame locality induction bounds the reach of any belief formula. The positive construction reuses the true-belief formula for the reflexive closure. The reverse implication, under transitivity of belief, reflexivity of knowledge and L1, is an additional restriction on that one frame.

- **local** · [`Epistemology.BeliefScope.locality`](../PhilLib/Epistemology/BeliefScope.lean#L263)
- **adapted** · [`Epistemology.BeliefScope.expresses_iff_lower`](../PhilLib/Epistemology/BeliefScope.lean#L281) · [Equivalent](Graph.html#PhilLib.Epistemology.BeliefScope.expresses_iff_lower)

<a id="origin-phillibepistemologybeliefscopelower_admissible"></a>

### Uniqueness of the epistemic expansion

[Scope and interpretation](Audit.md#phillibepistemologybeliefscopelower_admissible)

**Earlier basis**  Appendix, Proposition A.2 on unique S5 extension and Proposition A.5 on reflexive closure.

**Passage**  [halpern-samet-segev-2009](Bibliography.md#halpern-samet-segev-2009) · [Work](https://doi.org/10.1017/S1755020309990141) · [Reading copy](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Authors’ manuscript Appendix, Propositions A.2 and A.5, pp. 19–20.

**Assessment**  Proposition A.2 gives the unique S5 relation via a shared successor, equivalent on KD45 frames to equal successor sets. The reflexive closure from A.5 supplies an S4 candidate. Comparing these endpoints, isolating factivity and constructing strictness witnesses are separate fixed-frame deductions.

- **adapted** · [`Epistemology.BeliefScope.lower_admissible`](../PhilLib/Epistemology/BeliefScope.lean#L96)
- **attested** · [`Epistemology.BeliefScope.s5_iff_cell`](../PhilLib/Epistemology/BeliefScope.lean#L109) · [Equivalent](Graph.html#PhilLib.Epistemology.BeliefScope.s5_iff_cell)
- **local** · [`Epistemology.BeliefScope.endpoints_iff`](../PhilLib/Epistemology/BeliefScope.lean#L121)
- **local** · [`Epistemology.BeliefScope.agreement_iff`](../PhilLib/Epistemology/BeliefScope.lean#L140)
- **local** · [`Epistemology.BeliefScope.strict_of_nonfactive`](../PhilLib/Epistemology/BeliefScope.lean#L156) · [Strict](Graph.html#PhilLib.Epistemology.BeliefScope.strict_of_nonfactive)

<a id="origin-phillibepistemologybeliefscopelower_box"></a>

### The two candidate epistemic relations

[Scope and interpretation](Audit.md#phillibepistemologybeliefscopelower_box)

**Earlier basis**  Appendix, Propositions A.2 and A.5, constructions from a belief frame.

**Passage**  [halpern-samet-segev-2009](Bibliography.md#halpern-samet-segev-2009) · [Work](https://doi.org/10.1017/S1755020309990141) · [Reading copy](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Authors’ manuscript Appendix, proofs of Propositions A.2 and A.5, pp. 19–20.

**Assessment**  The true-belief calculation in A.5 works even without the paper’s KD45 background. Equality of successor sets forms an equivalence for any relation. The KD45 successor lemma reworks the inclusion in A.2 using equal rows instead of a common successor.

- **adapted** · [`Epistemology.BeliefScope.lower_box`](../PhilLib/Epistemology/BeliefScope.lean#L33) · [Equivalent](Graph.html#PhilLib.Epistemology.BeliefScope.lower_box)
- **local** · [`Epistemology.BeliefScope.cell_s5`](../PhilLib/Epistemology/BeliefScope.lean#L43)
- **adapted** · [`Epistemology.BeliefScope.successor_cell`](../PhilLib/Epistemology/BeliefScope.lean#L47)

<a id="origin-phillibepistemologybeliefscopereversed_conflict"></a>

### Switching the nested operators

[Scope and interpretation](Audit.md#phillibepistemologybeliefscopereversed_conflict)

**Earlier basis**  PhilLib.Epistemology.collapse_iff and PhilLib.Epistemology.BeliefScope.reversed_conflict.

**Passage**  [wisniewski-2025](Bibliography.md#wisniewski-2025) · [Work](https://awisniew.web.amu.edu.pl/publikacje/2520.pdf) · §1.1, KB1–KB3, and §2.4, pp. 10–11, note 10 and the derivations of (1) and IKB.

Wiśniewski distinguishes Bp → KBp from Bp → BKp. The latter, together with the perfect believer principle, yields collapse. His derivation in note 10 uses KB1, consistency of belief and negative introspection of knowledge.

**Assessment**  The Lean proof transfers this collapse to a fixed nonfactive KD45 relation under S5 knowledge. It adds separate feasibility witnesses, using the belief-cell partition for Kp → Bp and identity for Bp → BKp. The conflict does not apply after substituting KBp for BKp.

- **adapted** · [`Epistemology.BeliefScope.reversed_conflict`](../PhilLib/Epistemology/BeliefScope.lean#L166) · [Conflict](Graph.html#PhilLib.Epistemology.BeliefScope.reversed_conflict)

<a id="origin-phillibepistemologybeliefscopereversed_conflict_iff"></a>

### Reversed bridges with only serial belief

[Scope and interpretation](Audit.md#phillibepistemologybeliefscopereversed_conflict_iff)

**Local basis**  BeliefScope.collapse_iff, knowledge_belief_iff and believes_knowledge_iff.

**Assessment**  Universal and identity knowledge witness the individual principles. Joint satisfaction would identify the two relations. An S5 belief relation itself realizes both.

- **local** · [`Epistemology.BeliefScope.reversed_conflict_iff`](../PhilLib/Epistemology/BeliefScope.lean#L330)

<a id="origin-phillibepistemologyfitchscopebits_strict"></a>

### Observers with complementary information

[Scope and interpretation](Audit.md#phillibepistemologyfitchscopebits_strict)

**Earlier basis**  Two sensors and the two admissible coordinate reports in FitchScope.Bits.

**Local basis**  FitchScope.Bits, sensors and distribute.

**Assessment**  A private gap for each observer need not yield one common gap. Each enabled observer sees a different coordinate, whereas disabling both leaves a common unknown. Restricting the witnesses to the two coordinate reports excludes their conjunction. This does not challenge the full-predicate equivalence.

- **local** · [`Epistemology.FitchScope.bits_strict`](../PhilLib/Epistemology/FitchScope.lean#L78) · [Strict](Graph.html#PhilLib.Epistemology.FitchScope.bits_strict)

<a id="origin-phillibepistemologyfitchscopedistribute"></a>

### One common unknown or different unknowns

[Scope and interpretation](Audit.md#phillibepistemologyfitchscopedistribute)

**Earlier basis**  Pp. 138–139, Theorems 4–5, linked scan transcription.

**Context only**  [fitch-1963](Bibliography.md#fitch-1963) · [Work](https://doi.org/10.2307/2271594) · [Reading copy](https://www.scribd.com/document/391698279/Fitch-1963) · Pages 138–139, Theorems 4 and 5, linked scan transcription.

**Assessment**  Fitch’s single truth missed by everyone motivates the quantifier test. The reverse exchange requires a strongest available truth, supplied by the singleton history for unrestricted predicates. Extensional weakening and this vocabulary choice explain why separate failures then suffice.

- **local** · [`Epistemology.FitchScope.distribute`](../PhilLib/Epistemology/FitchScope.lean#L25) · [Implies](Graph.html#PhilLib.Epistemology.FitchScope.distribute)
- **local** · [`Epistemology.FitchScope.weaken`](../PhilLib/Epistemology/FitchScope.lean#L31) · [Implies](Graph.html#PhilLib.Epistemology.FitchScope.weaken)
- **local** · [`Epistemology.FitchScope.strongest_iff`](../PhilLib/Epistemology/FitchScope.lean#L39) · [Equivalent](Graph.html#PhilLib.Epistemology.FitchScope.strongest_iff)
- **local** · [`Epistemology.FitchScope.full_iff`](../PhilLib/Epistemology/FitchScope.lean#L50) · [Equivalent](Graph.html#PhilLib.Epistemology.FitchScope.full_iff)
- **local** · [`Epistemology.FitchScope.separate_fitch`](../PhilLib/Epistemology/FitchScope.lean#L60) · [Implies](Graph.html#PhilLib.Epistemology.FitchScope.separate_fitch)

<a id="origin-phillibepistemologyframescopeinclusion"></a>

### Strength of the background

[Scope and interpretation](Audit.md#phillibepistemologyframescopeinclusion)

**Earlier basis**  §2, p. 473, characterizations of the KD45 belief and S5 knowledge frames.

**Context only**  [halpern-samet-segev-2009](Bibliography.md#halpern-samet-segev-2009) · [Work](https://doi.org/10.1017/S1755020309990141) · [Reading copy](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Authors’ manuscript §2, pp. 6–7, KD45 and S5 frame characterizations.

**Assessment**  The authors supply two frame characterizations. PhilLib compares them on one carrier, tests arbitrary background classes and isolates factivity of each admissible KD45 frame. Absence of any such frame can make agreement vacuous.

- **local** · [`Epistemology.FrameScope.inclusion`](../PhilLib/Epistemology/FrameScope.lean#L19) · [Implies](Graph.html#PhilLib.Epistemology.FrameScope.inclusion)
- **local** · [`Epistemology.FrameScope.background_iff`](../PhilLib/Epistemology/FrameScope.lean#L23)
- **local** · [`Epistemology.FrameScope.factive_agreement`](../PhilLib/Epistemology/FrameScope.lean#L30) · [Equivalent](Graph.html#PhilLib.Epistemology.FrameScope.factive_agreement)

<a id="origin-phillibepistemologyframescopesmall_agreement"></a>

### Size of the world type

[Scope and interpretation](Audit.md#phillibepistemologyframescopesmall_agreement)

**Earlier basis**  §2, pp. 472–473, nonempty frames and the two frame classes.

**Context only**  [halpern-samet-segev-2009](Bibliography.md#halpern-samet-segev-2009) · [Work](https://doi.org/10.1017/S1755020309990141) · [Reading copy](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Authors’ manuscript §2, pp. 6–7, nonempty frames and the KD45 and S5 conditions.

**Assessment**  The source assumes a nonempty domain. Varying its size, including the empty type, isolates the exact threshold for proper inclusion. On larger types a constant target keeps seriality and introspection while defeating reflexivity.

- **local** · [`Epistemology.FrameScope.small_agreement`](../PhilLib/Epistemology/FrameScope.lean#L35) · [Equivalent](Graph.html#PhilLib.Epistemology.FrameScope.small_agreement)
- **local** · [`Epistemology.FrameScope.strict_of_distinct`](../PhilLib/Epistemology/FrameScope.lean#L42) · [Strict](Graph.html#PhilLib.Epistemology.FrameScope.strict_of_distinct)
- **local** · [`Epistemology.FrameScope.strict_iff`](../PhilLib/Epistemology/FrameScope.lean#L50)

<a id="origin-phillibepistemologybiased_kd45"></a>

### Biased belief and frame separation

[Scope and interpretation](Audit.md#phillibepistemologybiased_kd45)

**Earlier basis**  PhilLib.Epistemology.biased, PhilLib.Frame.s4_not_s5 and the universal and empty relations on Bool.

**Context only**  [halpern-samet-segev-2009](Bibliography.md#halpern-samet-segev-2009) · [Work](https://doi.org/10.1017/S1755020309990141) · [Reading copy](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Authors’ manuscript pp. 6, 10–11 and 19, L1–L2, Theorem 4.4 and Proposition A.2.

The expansion result permits combining KD45 belief with S5 knowledge, knowledge implying belief and knowledge of one’s beliefs.

**Assessment**  A constant target supplies a nonfactive KD45 frame. Universal knowledge accessibility realizes both links on it, while belief in one’s own knowledge fails. The four-way S4 and KD45 test concerns a different problem, varying a single relation on two worlds.

- **local** · [`Epistemology.biased_kd45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L79)
- **local** · [`Epistemology.knows_beliefs_without_converse`](../PhilLib/Epistemology/KnowledgeBelief.lean#L86)
- **local** · [`Epistemology.s4_kd45_independent`](../PhilLib/Epistemology/KnowledgeBelief.lean#L99) · [Independent](Graph.html#PhilLib.Epistemology.s4_kd45_independent)

<a id="origin-phillibepistemologyboxat_eq_iff"></a>

### Equality of modal information

[Scope and interpretation](Audit.md#phillibepistemologyboxat_eq_iff)

**Local basis**  PhilLib.Epistemology.Knowledge definitions and proofs, beginning with PhilLib.Epistemology.boxAt_eq_iff.

**Assessment**  Apply the transfer criterion for all predicates in each direction and use function extensionality.

- **local** · [`Epistemology.boxAt_eq_iff`](../PhilLib/Epistemology/Knowledge.lean#L25)

<a id="origin-phillibepistemologycollapse_iff"></a>

### Conditions for identifying relations

[Scope and interpretation](Audit.md#phillibepistemologycollapse_iff)

**Earlier basis**  §2, pp. 472–473, for the KD45 and S5 frame conditions and the contrasting bridge L2.

**Context only**  [halpern-samet-segev-2009](Bibliography.md#halpern-samet-segev-2009) · [Work](https://doi.org/10.1017/S1755020309990141) · [Reading copy](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Authors’ manuscript §2, pp. 6–7, L1 and L2 and the relevant modal axioms.

**Assessment**  Replacing L2 with belief in one’s knowledge reverses the composite relation and drives the collapse under the further modal assumptions. Adding factivity to KD45 on a single relation is a separate comparison. Neither result licenses collapse from the authors’ two bridges.

- **local** · [`Epistemology.collapse_iff`](../PhilLib/Epistemology/KnowledgeBelief.lean#L50)
- **local** · [`Epistemology.s5_iff_factive_kd45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L66) · [Equivalent](Graph.html#PhilLib.Epistemology.s5_iff_factive_kd45)

<a id="origin-phillibepistemologyever_sound"></a>

### Ignorance now and ignorance throughout a history

[Scope and interpretation](Audit.md#phillibepistemologyever_sound)

**Earlier basis**  P. 139, Theorem 5 and its reference to the proof of Theorem 4. Linked scan transcription, checked against the numbered prose.

**Passage**  [fitch-1963](Bibliography.md#fitch-1963) · [Work](https://doi.org/10.2307/2271594) · [Reading copy](https://www.scribd.com/document/391698279/Fitch-1963) · Page 139, Theorem 5 and its reference to the preceding proof, linked scan transcription.

**Assessment**  Fitch’s Theorem 5 starts with one proposition unknown across all agents and dates. Lean supplies a history semantics and a lemma preserving factivity and elimination for the existential aggregate. Learning later separates current from persistent ignorance in a second model.

- **local** · [`Epistemology.ever_sound`](../PhilLib/Epistemology/Learning.lean#L139)
- **adapted** · [`Epistemology.fitch_histories`](../PhilLib/Epistemology/Learning.lean#L150) · [Implies](Graph.html#PhilLib.Epistemology.fitch_histories)
- **local** · [`Epistemology.dated_strict`](../PhilLib/Epistemology/Learning.lean#L169) · [Strict](Graph.html#PhilLib.Epistemology.dated_strict)

<a id="origin-phillibepistemologyignorance_implies_unknowable"></a>

### Existence of ignorance and of an unknowable truth

[Scope and interpretation](Audit.md#phillibepistemologyignorance_implies_unknowable)

**Earlier basis**  Pp. 138–139, Theorems 2 and 4 and the proof of Theorem 4. Linked scan transcription, checked against the numbered prose.

**Passage**  [fitch-1963](Bibliography.md#fitch-1963) · [Work](https://doi.org/10.2307/2271594) · [Reading copy](https://www.scribd.com/document/391698279/Fitch-1963) · Pages 138–139, Theorems 2 and 4, n. 5 and the proof on p. 139, linked scan transcription.

**Assessment**  Theorem 4 gives the forward existential conclusion from one agent’s ignorance, using Theorem 2 to change the proposition. Fitch explicitly credits an earlier referee. Uniform reversibility is a further claim tested here with identity knowledge and singleton propositions.

- **attested** · [`Epistemology.ignorance_implies_unknowable`](../PhilLib/Epistemology/Learning.lean#L94) · [Implies](Graph.html#PhilLib.Epistemology.ignorance_implies_unknowable)
- **local** · [`Epistemology.ignorance_iff_reflexive`](../PhilLib/Epistemology/Learning.lean#L104) · [Equivalent](Graph.html#PhilLib.Epistemology.ignorance_iff_reflexive)

<a id="origin-phillibepistemologyknowable_iff_omniscient"></a>

### When knowability collapses

[Scope and interpretation](Audit.md#phillibepistemologyknowable_iff_omniscient)

**Earlier basis**  PhilLib.Epistemology.fitch and PhilLib.Frame.collapse_iff.

**Passage**  [fitch-1963](Bibliography.md#fitch-1963) · [Work](https://doi.org/10.2307/2271594) · [Reading copy](https://www.scribd.com/document/391698279/Fitch-1963) · Pp. 138–139, Theorems 1, 2 and 4.

An agent missing a truth thereby faces some truth that the agent cannot know. The argument substitutes the conjunction of the original truth and its being unknown.

**Assessment**  The classical forward direction uses the individual argument. Reflexive possibility gives the reverse by taking the actual world. Full predicates and reflexive epistemic accessibility then identify the knowledge relation with identity, without equating the two relations in advance.

- **adapted** · [`Epistemology.knowable_iff_omniscient`](../PhilLib/Epistemology/Knowledge.lean#L83)
- **local** · [`Epistemology.knowable_iff_identity`](../PhilLib/Epistemology/Knowledge.lean#L89)

<a id="origin-phillibepistemologyknowledge_belief_iff"></a>

### Two orders of accessibility

[Scope and interpretation](Audit.md#phillibepistemologyknowledge_belief_iff)

**Earlier basis**  §2, pp. 472–473, axioms L1 and L2 and the frame clauses.

**Passage**  [halpern-samet-segev-2009](Bibliography.md#halpern-samet-segev-2009) · [Work](https://doi.org/10.1017/S1755020309990141) · [Reading copy](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Authors’ manuscript §2, pp. 6–7, L1 and L2 and the final two frame characterizations.

**Assessment**  Section 2 gives the L1 inclusion and the L2 knowledge-then-belief composition. Lean quantifies over all predicates, also allowing the vacuous empty carrier. The intervening result swaps the nesting to belief then knowledge and needs its own frame test.

- **attested** · [`Epistemology.knowledge_belief_iff`](../PhilLib/Epistemology/KnowledgeBelief.lean#L33)
- **local** · [`Epistemology.believes_knowledge_iff`](../PhilLib/Epistemology/KnowledgeBelief.lean#L39)
- **attested** · [`Epistemology.knows_beliefs_iff`](../PhilLib/Epistemology/KnowledgeBelief.lean#L44)

<a id="origin-phillibepistemologymoore_unknowable"></a>

### The Moore conjunction

[Scope and interpretation](Audit.md#phillibepistemologymoore_unknowable)

**Earlier basis**  Pp. 137–138, conjunction elimination, truth classes and Theorems 1–2. Linked scan transcription, checked against the numbered prose.

**Passage**  [fitch-1963](Bibliography.md#fitch-1963) · [Work](https://doi.org/10.2307/2271594) · [Reading copy](https://www.scribd.com/document/391698279/Fitch-1963) · Pages 137–139, truth classes and Theorems 1, 2 and 4, linked scan transcription.

**Assessment**  Fitch excludes membership of the self-undermining conjunction in a truth class closed under conjunction elimination. The knowledge specialization supports a classical omniscience reformulation. Lean isolates a double-negation stage separately, which the cited proof does not distinguish.

- **adapted** · [`Epistemology.moore_unknowable`](../PhilLib/Epistemology/Knowledge.lean#L63)
- **local** · [`Epistemology.fitch_constructive`](../PhilLib/Epistemology/Knowledge.lean#L70)
- **adapted** · [`Epistemology.fitch`](../PhilLib/Epistemology/Knowledge.lean#L78)

<a id="origin-phillibepistemologyof_reflexive"></a>

### Frame conditions for knowledge

[Scope and interpretation](Audit.md#phillibepistemologyof_reflexive)

**Earlier basis**  Section 3, frame conditions immediately before Theorem 3.1.

**Passage**  [halpern-1991](Bibliography.md#halpern-1991) · [Work](https://www.cs.cornell.edu/info/people/halpern/papers/knowledge_belief_certainty.pdf) · Section 3, axioms T, 4 and 5 and frame conditions before Theorem 3.1, indexed PDF text.

**Assessment**  The frame correspondences motivate the three sufficient conditions. Lean takes only the forward implications for arbitrary predicates. The reflexive case bundles factivity with a separate conjunction lemma that already holds on unrestricted frames.

- **adapted** · [`Epistemology.of_reflexive`](../PhilLib/Epistemology/Knowledge.lean#L40)
- **adapted** · [`Epistemology.positive_introspection`](../PhilLib/Epistemology/Knowledge.lean#L45)
- **adapted** · [`Epistemology.negative_introspection`](../PhilLib/Epistemology/Knowledge.lean#L50)

<a id="origin-phillibepistemologyrelevant_closed"></a>

### Closure of fixed analyses

[Scope and interpretation](Audit.md#phillibepistemologyrelevant_closed)

**Earlier basis**  Section 3, axiom K and normal reasoning before Theorem 3.1.

**Context only**  [halpern-1991](Bibliography.md#halpern-1991) · [Work](https://www.cs.cornell.edu/info/people/halpern/papers/knowledge_belief_certainty.pdf) · Section 3, normality and axiom K before Theorem 3.1, indexed PDF text.

**Assessment**  Axiom K supplies distribution for an individual box. Applying it in parallel to relevant alternatives, support and belief and transferring closure along equivalences are additional proofs for PhilLib’s compound analyses.

- **local** · [`Epistemology.relevant_closed`](../PhilLib/Epistemology/Closure.lean#L32)
- **local** · [`Epistemology.justified_closed`](../PhilLib/Epistemology/Closure.lean#L36)
- **local** · [`Epistemology.closed_congr`](../PhilLib/Epistemology/Closure.lean#L40)

<a id="origin-phillibepistemologyrelevant_iff_covered"></a>

### Coverage of relevant possibilities

[Scope and interpretation](Audit.md#phillibepistemologyrelevant_iff_covered)

**Earlier basis**  PhilLib.Gettier.sufficiency_iff and PhilLib.Gettier.Ford.scene.

**Passage**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Pp. 122–123, Case II, Jones, Brown and the disjunction about Barcelona.

Gettier gives a disjunction supported by a false belief in Ford ownership and true through the other disjunct, denying that Smith knows it.

**Assessment**  The Lean test adds a relevant world with neither disjunct, whereas belief and normality point to the Ford world. This realizes a strict separation from JTB. The exact coverage condition uses all predicates to test whether each relevant world is actual, believed possible or normal.

- **local** · [`Epistemology.relevant_iff_covered`](../PhilLib/Epistemology/Closure.lean#L44)
- **adapted** · [`Epistemology.ford_strict`](../PhilLib/Epistemology/Closure.lean#L51) · [Strict](Graph.html#PhilLib.Epistemology.ford_strict)

<a id="origin-phillibepistemologytracking_closure_conflict"></a>

### Tracking and relational representation

[Scope and interpretation](Audit.md#phillibepistemologytracking_closure_conflict)

**Context only**  [dretske-1970](Bibliography.md#dretske-1970) · [Work](https://doi.org/10.2307/2024710) · [Reading copy](https://joelvelasco.net/teaching/4330/dretske70-epistemicoperators.pdf) · pp. 1015–1016, zoo case and the epistemic implication at issue.

**Assessment**  The zoo story challenges transmission to the denial of a disguised alternative. The ranked tracking interpretation adds a distinct semantics. Its conflict with closure, impossibility of representation and conditional location of the mismatch are consequences of the four-world formalization.

- **local** · [`Epistemology.tracking_closure_conflict`](../PhilLib/Epistemology/Closure.lean#L58) · [Conflict](Graph.html#PhilLib.Epistemology.tracking_closure_conflict)
- **local** · [`Epistemology.no_gettier_model_representation`](../PhilLib/Epistemology/Closure.lean#L66)
- **local** · [`Epistemology.locate_disagreement`](../PhilLib/Epistemology/Closure.lean#L73)

<a id="origin-phillibevidencebase_iff"></a>

### When the description includes knowledge

[Scope and interpretation](Audit.md#phillibevidencebase_iff)

**Context only**  [williamson-1997](Bibliography.md#williamson-1997) · [Work](https://fitelson.org/epistemology/williamson.pdf) · P. 722, note 11 on mental states and knowledge.

Williamson allows evidence to supervene on mental states if knowledge itself is a mental state.

**Local basis**  Evidence.FixesKnowledge, enrich and Twins.

**Assessment**  The evidence identity transports equality both ways. The twin hypothesis includes falsity at the second point, so knowledge factivity excludes that pair when its descriptions determine knowledge. The old pair and an enriched assignment witness the strict weakening of the determination requirement.

- **local** · [`Evidence.base_iff`](../PhilLib/Epistemology/EvidenceBase.lean#L28) · [Equivalent](Graph.html#PhilLib.Evidence.base_iff)
- **local** · [`Evidence.enriched`](../PhilLib/Epistemology/EvidenceBase.lean#L37)
- **local** · [`Evidence.no_twins`](../PhilLib/Epistemology/EvidenceBase.lean#L41) · [Implies](Graph.html#PhilLib.Evidence.no_twins)
- **local** · [`Evidence.base_conflict`](../PhilLib/Epistemology/EvidenceBase.lean#L48) · [Conflict](Graph.html#PhilLib.Evidence.base_conflict)
- **local** · [`Evidence.enrichment_strict`](../PhilLib/Epistemology/EvidenceBase.lean#L57) · [Strict](Graph.html#PhilLib.Evidence.enrichment_strict)

<a id="origin-phillibevidencebased_iff"></a>

### The effect of basing

[Scope and interpretation](Audit.md#phillibevidencebased_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [feldman-1985](Bibliography.md#feldman-1985) · [Work](https://joelvelasco.net/teaching/5311/feldmanconee85-evidentialism.pdf) · P. 24, Alfred and the clauses of WF.

Feldman and Conee distinguish having adequate evidence from holding a belief on such a basis. WF also checks the effect of more inclusive evidence.

**Assessment**  The basing predicate compresses those checks into a free input. Varying that input while holding evidence and belief fixed models the failure of well-foundedness. The equivalence tests all fit standards, including a constant permissive one, to isolate supervenience of the joint holding and basing condition.

- **local** · [`Evidence.based_iff`](../PhilLib/Epistemology/Basing.lean#L34) · [Equivalent](Graph.html#PhilLib.Evidence.based_iff)
- **adapted** · [`Evidence.basing_separates`](../PhilLib/Epistemology/Basing.lean#L48) · [Separates](Graph.html#PhilLib.Evidence.basing_separates)

<a id="origin-phillibevidenceevidentialist_box_iff"></a>

### Evidence, support and proper basing

[Scope and interpretation](Audit.md#phillibevidenceevidentialist_box_iff)

**Local basis**  PhilLib.Epistemology.Basing definitions and proofs, beginning with PhilLib.Evidence.evidentialist_box_iff.

**Assessment**  Read evidence equality as equality of all modal verdicts, recover the rows and use the separate proper-basing clause at a known proposition.

- **local** · [`Evidence.evidentialist_box_iff`](../PhilLib/Epistemology/Basing.lean#L69)
- **local** · [`Evidence.ofGettier_evidence_eq_iff`](../PhilLib/Epistemology/Basing.lean#L88)
- **local** · [`Evidence.support_evidentialist_iff`](../PhilLib/Epistemology/Basing.lean#L96)
- **local** · [`Evidence.based_of_known_iff`](../PhilLib/Epistemology/Basing.lean#L105)

<a id="origin-phillibevidenceexternal_verdict"></a>

### An evidentialist rule can separate twins

[Scope and interpretation](Audit.md#phillibevidenceexternal_verdict)

**Earlier basis**  EvidenceIsKnowledge, Profile.factive, Fit with the identity rule, Twins and Reliability.Diverges.

**Context only**  [williamson-1997](Bibliography.md#williamson-1997) · [Work](https://fitelson.org/epistemology/williamson.pdf) · P. 722, Henry V and note 11.

Williamson argues that E = K allows evidence to vary without internal physical variation. Note 11 expressly allows supervenience on mental states when knowledge itself is mental.

**Assessment**  Given equal narrow labels and a difference in knowledge, accepting exactly the evidence yields different verdicts under E = K. This is one possible rule. If the mental profile includes what is known, the stipulated twins cannot arise.

- **local** · [`Evidence.external_verdict`](../PhilLib/Epistemology/Evidence.lean#L128)

**Follow-up**  [`Evidence.enrichment_strict`](../PhilLib/Epistemology/EvidenceBase.lean#L57) · [Strict](Graph.html#PhilLib.Evidence.enrichment_strict)

<a id="origin-phillibevidencefit_evidentialist"></a>

### Justification by total evidence

[Scope and interpretation](Audit.md#phillibevidencefit_evidentialist)

**Earlier basis**  Page 15, EJ and the application to attitudes toward a proposition.

**Passage**  [feldman-1985](Bibliography.md#feldman-1985) · [Work](https://joelvelasco.net/teaching/5311/feldmanconee85-evidentialism.pdf) · Page 15, EJ and the dependence of justification on evidence.

**Assessment**  EJ makes justification depend on fit to the whole evidence. Using one fixed standard recovers invariance for a single attitude. In the reverse direction choosing an extensional rule on realized evidence sets leaves the normative quality of that rule unspecified.

- **adapted** · [`Evidence.fit_evidentialist`](../PhilLib/Epistemology/Evidence.lean#L53)
- **local** · [`Evidence.fit_iff`](../PhilLib/Epistemology/Evidence.lean#L57)

<a id="origin-phillibevidenceidentity_iff"></a>

### Evidence as knowledge

[Scope and interpretation](Audit.md#phillibevidenceidentity_iff)

**Earlier basis**  Opening account of E = K and the clarification that the equation concerns extensions.

**Passage**  [williamson-1997](Bibliography.md#williamson-1997) · [Work](https://fitelson.org/epistemology/williamson.pdf) · Pages 717–718 on the extension of E = K and p. 732 on truth of evidence.

**Assessment**  Williamson’s identity is extensional. Splitting it into two inclusions is a set-theoretic operation. Lean isolates the weaker inclusion sufficient to recover truth of evidence through the factivity of knowledge.

- **local** · [`Evidence.identity_iff`](../PhilLib/Epistemology/Evidence.lean#L64) · [Equivalent](Graph.html#PhilLib.Evidence.identity_iff)
- **adapted** · [`Evidence.only_factive`](../PhilLib/Epistemology/Evidence.lean#L70) · [Implies](Graph.html#PhilLib.Evidence.only_factive)

<a id="origin-phillibevidencementalism_iff"></a>

### Mental determination and evidence

[Scope and interpretation](Audit.md#phillibevidencementalism_iff)

**Earlier basis**  Evidentialist, InternalEvidence and Determines.trans, tested on the evidence assignment itself.

**Context only**  [conee-2001](Bibliography.md#conee-2001) · [Work](https://joelvelasco.net/teaching/4330/FeldmanConee_InternalismDefended.pdf) · P. 2, formulation (M) and its consequence for mental duplicates.

Conee and Feldman require sameness of mental states to fix which attitudes are justified.

**Assessment**  The equivalence uses a stronger quantifier over every verdict determined by evidence. Internal evidence makes the forward transfer compositional. In the converse direction the identity verdict tests total evidence itself. A restricted set of normative standards need not contain that test.

- **local** · [`Evidence.mentalism_iff`](../PhilLib/Epistemology/Evidence.lean#L76)

**Follow-up**  [`Evidence.base_iff`](../PhilLib/Epistemology/EvidenceBase.lean#L28) · [Equivalent](Graph.html#PhilLib.Evidence.base_iff)

<a id="origin-phillibevidencepair_twins"></a>

### Known truths under a shared narrow description

[Scope and interpretation](Audit.md#phillibevidencepair_twins)

**Earlier basis**  Twins, pair, the known good-case proposition and four assignments to the evidence set.

**Context only**  [williamson-1997](Bibliography.md#williamson-1997) · [Work](https://fitelson.org/epistemology/williamson.pdf) · P. 722 and note 11 on internal physical duplicates, and p. 732 on the truth of propositional evidence.

Knowledge as evidence has a factivity consequence. The externalist argument distinguishes physical internality from supervenience on mental states understood to include knowledge.

**Assessment**  The pair fixes a narrower label while one known proposition is false in the other case. Arbitrary assignments separate both inclusion directions. Transferring the known proposition rules out the triple of inclusion, factivity and label determination. Separate evidence assignments realize each pair. These witnesses require the narrow reading.

- **local** · [`Evidence.pair_twins`](../PhilLib/Epistemology/Evidence.lean#L94)
- **local** · [`Evidence.independent_bounds`](../PhilLib/Epistemology/Evidence.lean#L98) · [Independent](Graph.html#PhilLib.Evidence.independent_bounds)
- **local** · [`Evidence.twin_obstruction`](../PhilLib/Epistemology/Evidence.lean#L109)
- **local** · [`Evidence.evidence_trilemma`](../PhilLib/Epistemology/Evidence.lean#L118) · [Trilemma](Graph.html#PhilLib.Evidence.evidence_trilemma)

**Follow-up**  [`Evidence.base_conflict`](../PhilLib/Epistemology/EvidenceBase.lean#L48) · [Conflict](Graph.html#PhilLib.Evidence.base_conflict)

<a id="origin-phillibevidencestandard_iff"></a>

### From fit to mentalism

[Scope and interpretation](Audit.md#phillibevidencestandard_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [feldman-1985](Bibliography.md#feldman-1985) · [Work](https://joelvelasco.net/teaching/5311/feldmanconee85-evidentialism.pdf) · P. 15, EJ and the qualification immediately following it.

Feldman and Conee formulate epistemic justification by fit to the evidence a subject has at a time.

**Assessment**  A function on encountered evidence sets exists precisely when the verdict is constant on equal evidence sets. Universal transfer to mentalism restates the determination criterion from Evidence.mentalism_iff. Neither equivalence supplies a substantive standard of fit.

- **local** · [`Evidence.standard_iff`](../PhilLib/Epistemology/Basing.lean#L17) · [Equivalent](Graph.html#PhilLib.Evidence.standard_iff)
- **local** · [`Evidence.transfer_iff`](../PhilLib/Epistemology/Basing.lean#L23) · [Equivalent](Graph.html#PhilLib.Evidence.transfer_iff)

<a id="origin-phillibfalselemmasbarncue_reduction"></a>

### From perceptual cues to a relevant rival

[Scope and interpretation](Audit.md#phillibfalselemmasbarncue_reduction)

**Context only**  [goldman-1976](Bibliography.md#goldman-1976) · [Work](https://joelvelasco.net/teaching/4330/goldman76-discrimination.pdf) · Goldman (1976), pp. 772–773, 783 and 785–786, Henry and (3C).

Henry is looking at a genuine barn and has not yet seen a replica. Goldman distinguishes causally operative features from other aspects of a percept and leaves the selection of relevant alternatives open.

**Local basis**  Goldman (1976), pp. 772–773, 783 and 785–786, Henry and (3C).

**Assessment**  A single façade stands for a potentially defeating alternative. The older model’s positive response must be restored explicitly when moving to unrestricted observers.

- **local** · [`FalseLemmas.Barn.cue_reduction`](../PhilLib/Epistemology/FalseLemmas.lean#L358) · [Equivalent](Graph.html#PhilLib.FalseLemmas.Barn.cue_reduction)

<a id="origin-phillibfalselemmasbarndirect"></a>

### Direct observation in Barn County

[Scope and interpretation](Audit.md#phillibfalselemmasbarndirect)

**Earlier basis**  Page 773, Henry’s actual barn and the surrounding façades.

**Passage**  [goldman-1976](Bibliography.md#goldman-1976) · [Work](https://joelvelasco.net/teaching/4330/goldman76-discrimination.pdf) · Pages 772–773, Henry’s ordinary roadside identification and the surrounding façades.

**Assessment**  A direct perception has no cited premise to fail, so the no-false-lemma test succeeds trivially. The competing façade verdict recasts Goldman’s change of environment as a switch in the set of relevant alternatives.

- **local** · [`FalseLemmas.Barn.direct`](../PhilLib/Epistemology/FalseLemmas.lean#L143)
- **adapted** · [`FalseLemmas.Barn.relevant_iff`](../PhilLib/Epistemology/FalseLemmas.lean#L147)

<a id="origin-phillibfalselemmascitiesknowledge_iff"></a>

### Which alternatives survive reduction

[Scope and interpretation](Audit.md#phillibfalselemmascitiesknowledge_iff)

**Context only**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Gettier (1963), p. 123, accidental truth of (h).

Jones’s earlier Fords and his present offer of a ride support ownership. Smith has no idea where Brown is. He deduces and accepts three disjunctions. The car is rented and Brown is in Barcelona by coincidence.

**Local basis**  Gettier (1963), p. 123, accidental truth of (h).

**Assessment**  The selection of additional relevant worlds and comparison with a smaller semantics belong to PhilLib.

- **local** · [`FalseLemmas.Cities.knowledge_iff`](../PhilLib/Epistemology/FalseLemmas.lean#L309)
- **local** · [`FalseLemmas.Cities.collapse_preserves`](../PhilLib/Epistemology/FalseLemmas.lean#L328)

<a id="origin-phillibfalselemmascitiesthree_inferences"></a>

### Three accepted disjunctions

[Scope and interpretation](Audit.md#phillibfalselemmascitiesthree_inferences)

**Passage**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Gettier (1963), pp. 122–123, (f)–(i).

Jones’s earlier Fords and his present offer of a ride support ownership. Smith has no idea where Brown is. He deduces and accepts three disjunctions. The car is rented and Brown is in Barcelona by coincidence.

**Assessment**  Alternative city names are constants in one scene. The result concerns JTB under the stated support relations. This reconstructs the three accepted inferences and the lucky truth of (h). PhilLib supplies a residual location and a modal interpretation of support.

- **adapted** · [`FalseLemmas.Cities.three_inferences`](../PhilLib/Epistemology/FalseLemmas.lean#L299)

<a id="origin-phillibfalselemmasjobentailment"></a>

### The successful applicant

[Scope and interpretation](Audit.md#phillibfalselemmasjobentailment)

**Earlier basis**  Case I, the inference from proposition (d) to proposition (e).

**Passage**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Page 122, Case I, propositions (d) and (e) and the subsequent change of successful applicant.

**Assessment**  The text explicitly states the entailment from (d) to (e). The formal case also tests a separate clean-inference condition, recording the false Jones premise in a support structure with a variable world predicate.

- **attested** · [`FalseLemmas.Job.entailment`](../PhilLib/Epistemology/FalseLemmas.lean#L66)
- **adapted** · [`FalseLemmas.Job.case_one`](../PhilLib/Epistemology/FalseLemmas.lean#L97)

<a id="origin-phillibfalselemmasjobrelevant_iff"></a>

### The added hiring alternatives

[Scope and interpretation](Audit.md#phillibfalselemmasjobrelevant_iff)

**Earlier basis**  Job.scene, Job.inference and Gettier.Knows.

**Context only**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Pp. 121–122, Case I, ten coins and the person who gets the job.

Gettier fixes the actual winner as Smith and the coin count at ten while Smith takes the evidence to favor Jones.

**Assessment**  The Lean variation admits an extra set of possible hiring outcomes. The conclusion holds throughout the relevant set exactly when it survives these additions. A Smith outcome with nine coins defeats the unrestricted policy. The original episode leaves this policy unspecified.

- **local** · [`FalseLemmas.Job.relevant_iff`](../PhilLib/Epistemology/FalseLemmas.lean#L106)
- **local** · [`FalseLemmas.Job.open_alternatives`](../PhilLib/Epistemology/FalseLemmas.lean#L117)

<a id="origin-phillibfalselemmasjobvary_count"></a>

### Changing the winner’s pocket

[Scope and interpretation](Audit.md#phillibfalselemmasjobvary_count)

**Context only**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Gettier (1963), p. 122, final paragraph of Case I.

Gettier suggests that the company president assured Smith of Jones’s appointment and that Smith counted Jones’s coins ten minutes earlier. Smith draws the conclusion about whoever gets the job. Gettier requires acceptance on the basis of the deduction and allows justification for a false premise.

**Local basis**  Gettier (1963), p. 122, final paragraph of Case I.

**Assessment**  The original outcome fixes ten coins. The family of other counts checks which component of JTB changes.

- **local** · [`FalseLemmas.Job.vary_count`](../PhilLib/Epistemology/FalseLemmas.lean#L227)

<a id="origin-phillibfalselemmasaugmentation_strict"></a>

### Two checks on lucky conclusions

[Scope and interpretation](Audit.md#phillibfalselemmasaugmentation_strict)

**Earlier basis**  Job.case_one, Job.relevant_iff, Job.open_alternatives, Barn.direct and Barn.relevant_iff.

**Passage**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Pp. 121–122, Case I, Smith’s inference about the successful candidate.

The hiring example turns a justified but false premise into a justified conclusion that happens to be true, without providing knowledge.

**Assessment**  This inference separates JTB from JTB with true used premises. The positive witness comes from a separate direct-perception model. Varying both that scenario and the hiring alternatives gives independence within JTB, without attributing a no-false-premises analysis to Gettier.

- **adapted** · [`FalseLemmas.augmentation_strict`](../PhilLib/Epistemology/FalseLemmas.lean#L156) · [Strict](Graph.html#PhilLib.FalseLemmas.augmentation_strict)
- **local** · [`FalseLemmas.independent_checks`](../PhilLib/Epistemology/FalseLemmas.lean#L162) · [Independent](Graph.html#PhilLib.FalseLemmas.independent_checks)

<a id="origin-phillibfalselemmasclean_iff"></a>

### Truth of supported premises

[Scope and interpretation](Audit.md#phillibfalselemmasclean_iff)

**Earlier basis**  Episode.supported, Clean, Augmented and the actual world in the normal range.

**Local basis**  FalseLemmas.Episode.supported, Clean, Augmented and Gettier.JTB.

**Assessment**  Every used premise already satisfies belief and normal support. Thus adding truth for each premise gives the same check as requiring its JTB status. If actuality is normal, support already gives truth and the augmentation adds nothing. This assumption excludes the intended false-premise case.

- **local** · [`FalseLemmas.clean_iff`](../PhilLib/Epistemology/FalseLemmas.lean#L38)
- **local** · [`FalseLemmas.factive_support`](../PhilLib/Epistemology/FalseLemmas.lean#L43) · [Equivalent](Graph.html#PhilLib.FalseLemmas.factive_support)

<a id="origin-phillibfalselemmasleast_basis"></a>

### Transfer along actual deductions

[Scope and interpretation](Audit.md#phillibfalselemmasleast_basis)

**Passage**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Gettier (1963), p. 121, second preliminary, and pp. 122–123, (f)–(i).

Gettier allows a justified belief to be false and transfers justification to an entailed conclusion when the subject deduces and accepts it on that basis. His second case explicitly lists the three steps.

**Assessment**  The selective case reconstructs the JTB part of the Ford argument. PhilLib adds a least extension and separates acceptance of the three listed deductions from closure under all consequences of the same premise.

- **local** · [`FalseLemmas.least_basis`](../PhilLib/Epistemology/FalseLemmas.lean#L192)
- **adapted** · [`FalseLemmas.Cities.selective_case`](../PhilLib/Epistemology/FalseLemmas.lean#L266)
- **local** · [`FalseLemmas.Cities.selective_strict`](../PhilLib/Epistemology/FalseLemmas.lean#L274) · [Strict](Graph.html#PhilLib.FalseLemmas.Cities.selective_strict)

<a id="origin-phillibfalselemmasstep_jtb"></a>

### Acceptance and deductive support

[Scope and interpretation](Audit.md#phillibfalselemmasstep_jtb)

**Context only**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Gettier (1963), pp. 121–122, second preliminary and inference from (d) to (e).

Gettier suggests that the company president assured Smith of Jones’s appointment and that Smith counted Jones’s coins ten minutes earlier. Smith draws the conclusion about whoever gets the job. Gettier requires acceptance on the basis of the deduction and allows justification for a false premise.

**Local basis**  Gettier (1963), pp. 121–122, second preliminary and inference from (d) to (e).

**Assessment**  The generic inference is applied to the candidate description. The model of pocket counts witnesses failure of substitution under the evidence modalities.

- **local** · [`FalseLemmas.step_jtb`](../PhilLib/Epistemology/FalseLemmas.lean#L207)
- **local** · [`FalseLemmas.Job.description_only`](../PhilLib/Epistemology/FalseLemmas.lean#L215)

<a id="origin-phillibgettierfordfalse_lemma"></a>

### The Ford disjunction

[Scope and interpretation](Audit.md#phillibgettierfordfalse_lemma)

**Passage**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Case II, pp. 122–123, propositions (f) and (h).

**Assessment**  The disjunction in Case II is justified by the false ownership claim and made true by Brown’s unexpected location. Lean represents support by truth on normal alternatives. It realizes the negative knowledge verdict through a further relevant alternative, so insufficiency here concerns this particular knowledge condition.

- **adapted** · [`Gettier.Ford.false_lemma`](../PhilLib/Epistemology/Gettier.lean#L121)
- **adapted** · [`Gettier.Ford.lucky_truth`](../PhilLib/Epistemology/Gettier.lean#L126)
- **adapted** · [`Gettier.Ford.not_known`](../PhilLib/Epistemology/Gettier.lean#L131)
- **adapted** · [`Gettier.Ford.jtb_insufficient`](../PhilLib/Epistemology/Gettier.lean#L137)

<a id="origin-phillibgettierjtb_of_knows"></a>

### From relevant truth to justified belief

[Scope and interpretation](Audit.md#phillibgettierjtb_of_knows)

**Earlier basis**  p. 121, analysis (a) of knowledge and assumptions concerning justification.

**Context only**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Page 121, analysis (a) and assumptions about justification.

**Assessment**  Gettier’s analysis (a) supplies the candidate analysis. The inclusion from knowledge uses the model’s relevance conditions. The exact converse criterion also quantifies over all predicates and can recover extra relevant worlds with a hand-picked test.

- **local** · [`Gettier.jtb_of_knows`](../PhilLib/Epistemology/Gettier.lean#L83)
- **local** · [`Gettier.sufficiency_iff`](../PhilLib/Epistemology/Gettier.lean#L88)

<a id="origin-phillibgettierknows_iff_box"></a>

### Effective ranges of knowledge and justified true belief

[Scope and interpretation](Audit.md#phillibgettierknows_iff_box)

**Local basis**  PhilLib.Epistemology.Gettier definitions and proofs, beginning with PhilLib.Gettier.knows_iff_box.

**Assessment**  Unpack each union of alternatives, apply row inclusion for transfer, and preserve belief and support under entailment with the target truth supplied separately.

- **local** · [`Gettier.knows_iff_box`](../PhilLib/Epistemology/Gettier.lean#L43)
- **local** · [`Gettier.relevance_alone_iff`](../PhilLib/Epistemology/Gettier.lean#L50)
- **local** · [`Gettier.knows_transfer_iff`](../PhilLib/Epistemology/Gettier.lean#L57)
- **local** · [`Gettier.jtb_iff_box`](../PhilLib/Epistemology/Gettier.lean#L66)
- **local** · [`Gettier.jtb_of_supported_entailment`](../PhilLib/Epistemology/Gettier.lean#L78)

<a id="origin-phillibinferencereliabilityall_true"></a>

### Conditional and unconditional calibration

[Scope and interpretation](Audit.md#phillibinferencereliabilityall_true)

**Earlier basis**  Discussion of conditional reliability and clauses (6A)–(6B).

**Context only**  [goldman-1979](Bibliography.md#goldman-1979) · [Work](https://www.andrew.cmu.edu/user/kk3n/epistclass/goldmanjust.pdf) · [Reading copy](https://home.csulb.edu/~cwallis/382/readings/382/what_is_justified_belief.pdf) · Reprint PDF pp. 8–9, conditional reliability and clauses (6A)–(6B).

**Assessment**  Goldman distinguishes belief-dependent processes assessed on true inputs from processes assessed without this restriction. The two sample calculations, collapse under all-true inputs and independence at a fixed cutoff use a supplied calibration batch. Justified inputs at the actual trial do not fix that batch.

- **local** · [`InferenceReliability.all_true`](../PhilLib/Epistemology/InferentialReliability.lean#L43) · [Equivalent](Graph.html#PhilLib.InferenceReliability.all_true)
- **local** · [`InferenceReliability.pooled`](../PhilLib/Epistemology/InferentialReliability.lean#L60)
- **local** · [`InferenceReliability.conditional_iff`](../PhilLib/Epistemology/InferentialReliability.lean#L69)
- **local** · [`InferenceReliability.unconditional_iff`](../PhilLib/Epistemology/InferentialReliability.lean#L74)
- **local** · [`InferenceReliability.independent`](../PhilLib/Epistemology/InferentialReliability.lean#L80) · [Independent](Graph.html#PhilLib.InferenceReliability.independent)

<a id="origin-phillibinferencereliabilitysupported_strict"></a>

### Current premises and the threshold

[Scope and interpretation](Audit.md#phillibinferencereliabilitysupported_strict)

**Earlier basis**  Use the batch models, conditional_iff and filtering at unit threshold.

**Context only**  [goldman-1979](Bibliography.md#goldman-1979) · [Work](https://www.andrew.cmu.edu/user/kk3n/epistclass/goldmanjust.pdf) · [Reading copy](https://home.csulb.edu/~cwallis/382/readings/382/what_is_justified_belief.pdf) · Linked scan, PDF pp. 8–9, conditional reliability and clauses (6A)–(6B).

For belief-dependent processing Goldman combines reliability conditional on true inputs with justification of the actual input beliefs.

**Assessment**  The finite batch can pass both rate tests with unjustified actual inputs. This gives strictness for the modeled sufficient condition. At a perfect threshold, success on every trial transfers to the nonempty eligible sublist, but failure on false inputs can prevent the reverse.

- **local** · [`InferenceReliability.supported_strict`](../PhilLib/Epistemology/InferentialReliability.lean#L91) · [Strict](Graph.html#PhilLib.InferenceReliability.supported_strict)
- **local** · [`InferenceReliability.perfect_strict`](../PhilLib/Epistemology/InferentialReliability.lean#L97) · [Strict](Graph.html#PhilLib.InferenceReliability.perfect_strict)

<a id="origin-phillibmethodtrackingconstant_iff"></a>

### Reselecting worlds by continued use of a method

[Scope and interpretation](Audit.md#phillibmethodtrackingconstant_iff)

**Earlier basis**  Ways and Methods, method-indexed clauses (1)–(4).

**Context only**  [nozick-1981](Bibliography.md#nozick-1981) · [Work](https://www.andrew.cmu.edu/user/kk3n/epistclass/nozick.pdf) · The Analysis of Knowledge excerpt, Ways and Methods, printed p. 30 onward, method-indexed clauses (1)–(4), indexed scan.

**Assessment**  Nozick restricts the counterfactuals by the method used. The coincidence result holds when the method never changes. In the switch example, restricting candidates before minimization exchanges which world controls the verdict. The independent switches are an extra feature of this model.

- **local** · [`MethodTracking.constant_iff`](../PhilLib/Epistemology/MethodTracking.lean#L46) · [Equivalent](Graph.html#PhilLib.MethodTracking.constant_iff)
- **local** · [`MethodTracking.ordinary_iff`](../PhilLib/Epistemology/MethodTracking.lean#L83)
- **local** · [`MethodTracking.through_iff`](../PhilLib/Epistemology/MethodTracking.lean#L102)
- **local** · [`MethodTracking.independent`](../PhilLib/Epistemology/MethodTracking.lean#L119) · [Independent](Graph.html#PhilLib.MethodTracking.independent)

<a id="origin-phillibmethodtrackingsafety"></a>

### A nearby error through the actual basis

[Scope and interpretation](Audit.md#phillibmethodtrackingsafety)

**Earlier basis**  Section 5 on basis-relative safety and sensitivity.

**Context only**  [sosa-apt](Bibliography.md#sosa-apt) · [Work](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf) · Oxford handout, PDF p. 1, points 5–6 on basis-relative safety and sensitivity.

**Assessment**  Sosa motivates attention to the basis of belief. Monotonicity of safety under restriction, the link to closest counterexamples and strictness all require a particular way of combining a radius with the same-method condition. The source specifies no such metric.

- **local** · [`MethodTracking.safety`](../PhilLib/Epistemology/MethodTracking.lean#L51) · [Implies](Graph.html#PhilLib.MethodTracking.safety)
- **local** · [`MethodTracking.safeguard`](../PhilLib/Epistemology/MethodTracking.lean#L57) · [Implies](Graph.html#PhilLib.MethodTracking.safeguard)
- **local** · [`MethodTracking.safety_strict`](../PhilLib/Epistemology/MethodTracking.lean#L128) · [Strict](Graph.html#PhilLib.MethodTracking.safety_strict)

<a id="origin-phillibpublicannouncementtwoworldsinitial_s5"></a>

### A disclosure that removes ignorance

[Scope and interpretation](Audit.md#phillibpublicannouncementtwoworldsinitial_s5)

**Earlier basis**  pp. 125–126, Figure 9 and the contrast between ¬Kp and p ∧ ¬Kp.

**Passage**  [van-ditmarsch-hoek-kooi-2005](Bibliography.md#van-ditmarsch-hoek-kooi-2005) · [Work](https://doi.org/10.26686/ajl.v3i0.1776) · Pages 124–126, Figure 9 on a failed update and the discussion of the successful conjuncts on p. 126.

**Assessment**  The letter example illustrates an unsuccessful announcement. Lean drops the outer operator for the informed speaker and tests the addressee’s Moore sentence directly. The initial frame check and the proper inclusion for arbitrary persistence are further tests.

- **local** · [`PublicAnnouncement.TwoWorlds.initial_s5`](../PhilLib/Epistemology/PublicAnnouncement.lean#L182)
- **adapted** · [`PublicAnnouncement.TwoWorlds.moore_countermodel`](../PhilLib/Epistemology/PublicAnnouncement.lean#L186)
- **local** · [`PublicAnnouncement.TwoWorlds.persistence_strict`](../PhilLib/Epistemology/PublicAnnouncement.lean#L194) · [Strict](Graph.html#PhilLib.PublicAnnouncement.TwoWorlds.persistence_strict)

<a id="origin-phillibpublicannouncementdynamic_static_iff"></a>

### Static and dynamic universal knowability

[Scope and interpretation](Audit.md#phillibpublicannouncementdynamic_static_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [ditmarsch-hoek-iliev](Bibliography.md#ditmarsch-hoek-iliev) · [Work](https://personal.us.es/hvd/newpubs/Theoria_final.pdf) · §6.2, Definition 6 and following examples, p. 14.

Learning that a truth holds requires an announcement after which it is known true. Learning whether it holds also permits coming to know its negation, as in the Moore example.

**Assessment**  PhilLib quantifies over all relation-dependent sentences on reflexive epistemic frames and takes a reflexive static possibility relation. Moore sentences force the static collapse in one direction. Omniscience and the always-true announcement yield the other. This does not establish equivalence formula by formula.

- **local** · [`PublicAnnouncement.dynamic_static_iff`](../PhilLib/Epistemology/Learning.lean#L62) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.dynamic_static_iff)

<a id="origin-phillibpublicannouncementmoore_self_refuting"></a>

### Self-defeat of Moore announcements

[Scope and interpretation](Audit.md#phillibpublicannouncementmoore_self_refuting)

**Earlier basis**  Pages 124–125, unsuccessful updates and Definition 4 on success.

**Passage**  [ditmarsch-2005](Bibliography.md#ditmarsch-2005) · [Work](https://staff.fnwi.uva.nl/d.j.n.vaneijck2/courses/esslli08/playingCards2005_8.pdf) · Pages 124–126, Figure 9, Definition 4 and discussion of the conjunction of p and ignorance of p.

**Assessment**  The first proof generalizes the destruction of Moore content to arbitrary accessibility relations. The precise success criterion, frame collapse and comparison to static knowability use all factual predicates. That last comparison needs reflexivity for both relations.

- **adapted** · [`PublicAnnouncement.moore_self_refuting`](../PhilLib/Epistemology/PublicAnnouncement.lean#L135)
- **local** · [`PublicAnnouncement.moore_success_iff`](../PhilLib/Epistemology/PublicAnnouncement.lean#L140) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.moore_success_iff)
- **local** · [`PublicAnnouncement.universal_moore_iff_collapse`](../PhilLib/Epistemology/PublicAnnouncement.lean#L152) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.universal_moore_iff_collapse)
- **local** · [`PublicAnnouncement.knowability_iff_moore_success`](../PhilLib/Epistemology/PublicAnnouncement.lean#L162) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.knowability_iff_moore_success)

<a id="origin-phillibpublicannouncementpersistent_implies_successful"></a>

### Success and persistence

[Scope and interpretation](Audit.md#phillibpublicannouncementpersistent_implies_successful)

**Earlier basis**  Definition 4 on p. 125 and the success and knowledge discussion on p. 126.

**Passage**  [van-ditmarsch-hoek-kooi-2005](Bibliography.md#van-ditmarsch-hoek-kooi-2005) · [Work](https://doi.org/10.26686/ajl.v3i0.1776) · Pages 125–126, Definition 4 and the discussion of successful formulas and common knowledge.

**Assessment**  The paper connects valid success with ensuing common knowledge. PhilLib restricts the comparison to one reflexive agent on a fixed relation and reevaluates the sentence after restriction. The implication from arbitrary persistence is a separate specialization.

- **local** · [`PublicAnnouncement.persistent_implies_successful`](../PhilLib/Epistemology/PublicAnnouncement.lean#L119) · [Implies](Graph.html#PhilLib.PublicAnnouncement.persistent_implies_successful)
- **adapted** · [`PublicAnnouncement.successful_iff_learned`](../PhilLib/Epistemology/PublicAnnouncement.lean#L125) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.successful_iff_learned)

<a id="origin-phillibpublicannouncementreduction"></a>

### Truthful restriction and revision

[Scope and interpretation](Audit.md#phillibpublicannouncementreduction)

**Earlier basis**  Pages 119–122, restriction semantics and the displayed reduction for knowledge.

**Passage**  [ditmarsch-2005](Bibliography.md#ditmarsch-2005) · [Work](https://staff.fnwi.uva.nl/d.j.n.vaneijck2/courses/esslli08/playingCards2005_8.pdf) · Pages 118–122, restriction semantics on p. 118, announcement composition on p. 120 and knowledge reduction on pp. 121–122.

**Assessment**  The paper gives composition with a reevaluated second condition and the conditional reduction for knowledge. Lean lifts these laws to functions on arbitrary relations while retaining the carrier. Learning a fact and matching ranked revision are further consequences, the latter requiring agreement with the prior minima.

- **adapted** · [`PublicAnnouncement.reduction`](../PhilLib/Epistemology/PublicAnnouncement.lean#L76) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.reduction)
- **adapted** · [`PublicAnnouncement.composition`](../PhilLib/Epistemology/PublicAnnouncement.lean#L85) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.composition)
- **local** · [`PublicAnnouncement.learn_fact`](../PhilLib/Epistemology/PublicAnnouncement.lean#L101)
- **local** · [`PublicAnnouncement.announcement_revision`](../PhilLib/Epistemology/PublicAnnouncement.lean#L107) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.announcement_revision)

<a id="origin-phillibpublicannouncementseriality_iff_reflexive"></a>

### Consistency under disclosure

[Scope and interpretation](Audit.md#phillibpublicannouncementseriality_iff_reflexive)

**Earlier basis**  Pages 119–120, public announcement semantics via model restriction.

**Context only**  [ditmarsch-2005](Bibliography.md#ditmarsch-2005) · [Work](https://staff.fnwi.uva.nl/d.j.n.vaneijck2/courses/esslli08/playingCards2005_8.pdf) · Pages 118–119, public announcements by restriction to the truth set.

**Assessment**  The public update motivates restriction of the relation. A singleton announcement tests whether each surviving point can still reach itself. This yields the frame criterion, its specialization to KD45 and the constant-target countermodel outside the original knowledge setting.

- **local** · [`PublicAnnouncement.seriality_iff_reflexive`](../PhilLib/Epistemology/PublicAnnouncement.lean#L47) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.seriality_iff_reflexive)
- **local** · [`PublicAnnouncement.stable_kd45_iff_s5`](../PhilLib/Epistemology/PublicAnnouncement.lean#L58) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.stable_kd45_iff_s5)
- **local** · [`PublicAnnouncement.kd45_unstable`](../PhilLib/Epistemology/PublicAnnouncement.lean#L67) · [Separates](Graph.html#PhilLib.PublicAnnouncement.kd45_unstable)

<a id="origin-phillibpublicannouncementsuccess_learns"></a>

### Knowledge that and knowledge whether

[Scope and interpretation](Audit.md#phillibpublicannouncementsuccess_learns)

**Earlier basis**  Definition 6 and Theorem 1, PDF pp. 14 and 16.

**Passage**  [ditmarsch-hoek-iliev](Bibliography.md#ditmarsch-hoek-iliev) · [Work](https://personal.us.es/hvd/newpubs/Theoria_final.pdf) · Manuscript PDF pp. 14 and 16, Definition 6 and Theorem 1 on wh-knowability.

**Assessment**  Theorem 1 motivates the whether result. Here a singleton predicate is always available, even when the original language could not name that singleton. The success implication, the Moore-fragment converse and the strict separation rely on the library’s separate learning predicates.

- **local** · [`PublicAnnouncement.success_learns`](../PhilLib/Epistemology/Learning.lean#L26) · [Implies](Graph.html#PhilLib.PublicAnnouncement.success_learns)
- **adapted** · [`PublicAnnouncement.settles`](../PhilLib/Epistemology/Learning.lean#L32)
- **local** · [`PublicAnnouncement.moore_learn_iff`](../PhilLib/Epistemology/Learning.lean#L42) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.moore_learn_iff)
- **local** · [`PublicAnnouncement.whether_strict`](../PhilLib/Epistemology/Learning.lean#L51) · [Strict](Graph.html#PhilLib.PublicAnnouncement.whether_strict)

<a id="origin-phillibregresschain_of_extension"></a>

### Extending a defense

[Scope and interpretation](Audit.md#phillibregresschain_of_extension)

**Earlier basis**  System.continueAt, Chain and a recursively iterated choice of successor in a subtype.

**Local basis**  Regress.System.continueAt, Chain and NoBasics.

**Assessment**  Classical choice selects successive reasons within a class closed under some response at each node. Taking the class of all claims and excluding basics gives a chain from any starting point. Neither construction ensures freshness or actual belief.

- **local** · [`Regress.chain_of_extension`](../PhilLib/Epistemology/Regress.lean#L56)
- **local** · [`Regress.chain_of_no_basics`](../PhilLib/Epistemology/Regress.lean#L67)

<a id="origin-phillibregresscircle_repeats"></a>

### A structural Agrippan trilemma

[Scope and interpretation](Audit.md#phillibregresscircle_repeats)

**Passage**  [klein-1999](Bibliography.md#klein-1999) · [Work](https://bigfatgenius.com/4340/Klein-Human_Knowledge_and_the_Infinite_Regress_of_Reasons.pdf) · Pages 298–299, PAC, PAA and the conclusion about nonrepeating ancestry.

**Assessment**  Klein uses anti-circularity and anti-arbitrariness to motivate unending support. Lean recasts both as conditions on all challenges and adds a third prohibition on fresh infinite chains. The two-cycle and ascending examples help establish the extra pairwise consistency requirements.

- **local** · [`Regress.circle_repeats`](../PhilLib/Epistemology/Regress.lean#L134)
- **local** · [`Regress.ascending_fresh`](../PhilLib/Epistemology/Regress.lean#L152)
- **adapted** · [`Regress.agrippa`](../PhilLib/Epistemology/Regress.lean#L166) · [Trilemma](Graph.html#PhilLib.Regress.agrippa)

<a id="origin-phillibregressinfinite_of_nonrepetition"></a>

### Infinite defenses and terminal bases

[Scope and interpretation](Audit.md#phillibregressinfinite_of_nonrepetition)

**Earlier basis**  InfiniteDefense, System.terminal, Rooted induction and chain_of_no_basics.

**Passage**  [klein-1999](Bibliography.md#klein-1999) · [Work](https://bigfatgenius.com/4340/Klein-Human_Knowledge_and_the_Infinite_Regress_of_Reasons.pdf) · P. 299, principles of avoiding circularity and arbitrariness (PAC and PAA).

Together the two principles require an available, unending and nonrepeating ancestry of reasons for a justified belief.

**Assessment**  PhilLib replaces the principles by continuation at every nonbasic claim, absence of basics and freshness of every endless chain. Conversely a defense at every claim rules out terminal basics. This makes even one finite route per claim to such a base incompatible with universal defense, with singleton and ascending systems as separate witnesses.

- **adapted** · [`Regress.infinite_of_nonrepetition`](../PhilLib/Epistemology/Regress.lean#L174) · [Implies](Graph.html#PhilLib.Regress.infinite_of_nonrepetition)
- **local** · [`Regress.infinite_no_basics`](../PhilLib/Epistemology/Regress.lean#L181) · [Implies](Graph.html#PhilLib.Regress.infinite_no_basics)
- **local** · [`Regress.regress_conflict`](../PhilLib/Epistemology/Regress.lean#L187) · [Conflict](Graph.html#PhilLib.Regress.regress_conflict)

<a id="origin-phillibregresstermination_iff"></a>

### Routes to a foundation

[Scope and interpretation](Audit.md#phillibregresstermination_iff)

**Passage**  [bonjour-1978](Bibliography.md#bonjour-1978) · [Work](https://joelvelasco.net/teaching/4330/bonjour78-canempiricalknowledge.pdf) · Pages 3–5, the regress problem and basic empirical beliefs.

**Assessment**  The route to a basic belief is the structural analogue of foundational termination. A sink represents a base without modeling independent warrant. The equivalence about repetition and infinite regress, the singleton witness and the example with a competing endless branch test the chosen network conditions.

- **local** · [`Regress.termination_iff`](../PhilLib/Epistemology/Regress.lean#L76) · [Equivalent](Graph.html#PhilLib.Regress.termination_iff)
- **adapted** · [`Regress.foundations_of_termination`](../PhilLib/Epistemology/Regress.lean#L82) · [Implies](Graph.html#PhilLib.Regress.foundations_of_termination)
- **local** · [`Regress.base_terminates`](../PhilLib/Epistemology/Regress.lean#L102)
- **local** · [`Regress.termination_strict`](../PhilLib/Epistemology/Regress.lean#L114) · [Strict](Graph.html#PhilLib.Regress.termination_strict)

<a id="origin-phillibreliabilityall_cutoffs_iff"></a>

### Thresholds and disagreement

[Scope and interpretation](Audit.md#phillibreliabilityall_cutoffs_iff)

**Earlier basis**  SameRate, Meets, lower_cutoff and divergence_iff.

**Context only**  [madison-2021](Bibliography.md#madison-2021) · [Work](https://logos-and-episteme.acadiasi.ro/wp-content/uploads/2021/06/madison.XII_.2.2021.pdf) · Pp. 200–201, discussion of intrinsic duplicates and process reliability.

The same belief-forming process can differ in reliability across the environments of intrinsically alike subjects.

**Assessment**  PhilLib compares every rational cutoff, including the two rates themselves, to recover rate equality from identical verdicts. One cutoff can hide a difference. A specified process verdict conflicts with internalist invariance precisely when duplicates receive different verdicts, since the prescribed verdict realizes the process analysis alone.

- **local** · [`Reliability.all_cutoffs_iff`](../PhilLib/Epistemology/Reliability.lean#L114)
- **local** · [`Reliability.conflict_iff`](../PhilLib/Epistemology/Reliability.lean#L129)

<a id="origin-phillibreliabilitydemon_conflict"></a>

### Demon and reference class

[Scope and interpretation](Audit.md#phillibreliabilitydemon_conflict)

**Passage**  [madison-2021](Bibliography.md#madison-2021) · [Work](https://logos-and-episteme.acadiasi.ro/wp-content/uploads/2021/06/madison.XII_.2.2021.pdf) · Pp. 193–194 on process individuation and same-world reliability, pp. 200–201 on intrinsic duplicates and environments.

**Assessment**  The environmental contrast follows the argument about intrinsic duplicates. The binary conflict adds separate realizability of an invariant policy and a locally reliable one. Pooling sample types to obtain incomparability is a further construction using a three-quarter threshold.

- **adapted** · [`Reliability.demon_conflict`](../PhilLib/Epistemology/Reliability.lean#L142) · [Conflict](Graph.html#PhilLib.Reliability.demon_conflict)
- **local** · [`Reliability.generality`](../PhilLib/Epistemology/Reliability.lean#L149) · [Incomparable](Graph.html#PhilLib.Reliability.generality)

<a id="origin-phillibreliabilitydivergence_iff"></a>

### Two internal bases

[Scope and interpretation](Audit.md#phillibreliabilitydivergence_iff)

**Earlier basis**  Opening distinction between accessibilism and mentalism and the supervenience thesis M.

**Context only**  [conee-2001](Bibliography.md#conee-2001) · [Work](https://joelvelasco.net/teaching/4330/FeldmanConee_InternalismDefended.pdf) · Opening discussion of accessibilism and mentalism, especially (M) and the discussion on pp. 2–3 of the reprint.

**Assessment**  The text distinguishes justification fixed by mental life from access-based internalism. The formal decomposition of failure uses ordered witnesses. Proper inclusion depends on the chosen maps preserving access while hiding a mental difference. That assumption is additional to either definition.

- **local** · [`Reliability.divergence_iff`](../PhilLib/Epistemology/Reliability.lean#L87) · [Equivalent](Graph.html#PhilLib.Reliability.divergence_iff)
- **local** · [`Reliability.access_strict`](../PhilLib/Epistemology/Reliability.lean#L103) · [Strict](Graph.html#PhilLib.Reliability.access_strict)

<a id="origin-phillibreliabilitylower_cutoff"></a>

### Frequency thresholds

[Scope and interpretation](Audit.md#phillibreliabilitylower_cutoff)

**Context only**  [goldman-1979](Bibliography.md#goldman-1979) · [Work](https://www.andrew.cmu.edu/user/kk3n/epistclass/goldmanjust.pdf) · [Reading copy](https://home.csulb.edu/~cwallis/382/readings/382/what_is_justified_belief.pdf) · Reprint PDF p. 7, reliability and the discussion of observed frequency versus tendency.

**Assessment**  A tendency toward truth motivates the process score. Counting a finite sample including the token under assessment yields threshold monotonicity and an error-free endpoint. The text leaves the type, sample and acceptable degree open.

- **local** · [`Reliability.lower_cutoff`](../PhilLib/Epistemology/Reliability.lean#L59) · [Implies](Graph.html#PhilLib.Reliability.lower_cutoff)
- **local** · [`Reliability.perfect_iff`](../PhilLib/Epistemology/Reliability.lean#L71)

<a id="origin-phillibskepticismpaddockadmissible"></a>

### Shifting the painted-mule standard

[Scope and interpretation](Audit.md#phillibskepticismpaddockadmissible)

**Earlier basis**  Section 1, PDF pp. 10–12, skeptical hypotheses and conversational standards.

**Passage**  [cohen-2005](Bibliography.md#cohen-2005) · [Work](https://fitelson.org/epistemology/text_ch3.pdf) · Contextualism Defended, §1, in Contemporary Debates in Epistemology, 2nd ed. (2014), chapter 3, PDF pp. 10–12.

**Assessment**  Cohen’s contextualist resolution motivates combining ordinary knowledge with skeptical doubt under changed standards. The model encodes that shift by one extra relevant world. Admissibility of both contexts and strict narrowing of the extension rely on the stipulated policy.

- **local** · [`Skepticism.Paddock.admissible`](../PhilLib/Epistemology/Skepticism.lean#L117)
- **adapted** · [`Skepticism.Paddock.shift`](../PhilLib/Epistemology/Skepticism.lean#L128)
- **local** · [`Skepticism.Paddock.scrutiny_strict`](../PhilLib/Epistemology/Skepticism.lean#L141) · [Strict](Graph.html#PhilLib.Skepticism.Paddock.scrutiny_strict)

<a id="origin-phillibskepticismpaddockskeptical_argument"></a>

### A closure challenge at the zoo

[Scope and interpretation](Audit.md#phillibskepticismpaddockskeptical_argument)

**Earlier basis**  Pages 1016–1017, zebra and disguised mule.

**Passage**  [dretske-1970](Bibliography.md#dretske-1970) · [Work](https://doi.org/10.2307/2024710) · [Reading copy](https://joelvelasco.net/teaching/4330/dretske70-epistemicoperators.pdf) · Pages 1015–1017, zoo case and rejected transmission principle, especially p. 1016.

**Assessment**  Dretske identifies and rejects the skeptical transmission principle. The formal argument takes closure with knowledge of validities and uses the contrapositive at one context. Realizing all pairs of the trilemma additionally uses changed contexts and tracking verdicts.

- **adapted** · [`Skepticism.Paddock.skeptical_argument`](../PhilLib/Epistemology/Skepticism.lean#L122) · [Implies](Graph.html#PhilLib.Skepticism.Paddock.skeptical_argument)
- **adapted** · [`Skepticism.Paddock.closure_trilemma`](../PhilLib/Epistemology/Skepticism.lean#L152) · [Trilemma](Graph.html#PhilLib.Skepticism.Paddock.closure_trilemma)

<a id="origin-phillibskepticismfixed_closed"></a>

### Attribution under scrutiny

[Scope and interpretation](Audit.md#phillibskepticismfixed_closed)

**Earlier basis**  Policy, context, Effective, Epistemology.relevant_closed and the identity conditional.

**Passage**  [cohen-2005](Bibliography.md#cohen-2005) · [Work](https://fitelson.org/epistemology/text_ch3.pdf) · §1, pp. 69–70, skeptical paradox (1)–(3).

Cohen varies the standard for a knowledge ascription across ordinary and skeptical contexts while retaining the conditional from knowing the ordinary claim to knowing the skeptical alternative is false in each context.

**Assessment**  PhilLib generalizes the fixed-context pattern to modus ponens using boxes over belief and relevant alternatives. Their union gives the effective range. Quantification over every intension makes preservation and mixed transfer equivalent to reverse inclusion, tested by the source range and the identity conditional. Equality yields invariance and a genuinely new alternative yields strict loss.

- **adapted** · [`Skepticism.fixed_closed`](../PhilLib/Epistemology/Skepticism.lean#L46)
- **local** · [`Skepticism.attributed_iff`](../PhilLib/Epistemology/Skepticism.lean#L50)
- **local** · [`Skepticism.preservation_iff`](../PhilLib/Epistemology/Skepticism.lean#L56)
- **local** · [`Skepticism.invariance_iff`](../PhilLib/Epistemology/Skepticism.lean#L62)
- **local** · [`Skepticism.transfer_iff`](../PhilLib/Epistemology/Skepticism.lean#L69)
- **local** · [`Skepticism.expansion_strict`](../PhilLib/Epistemology/Skepticism.lean#L79) · [Strict](Graph.html#PhilLib.Skepticism.expansion_strict)

<a id="origin-phillibstandardsall_cutoffs_iff"></a>

### One cutoff or every cutoff

[Scope and interpretation](Audit.md#phillibstandardsall_cutoffs_iff)

**Context only**  [goldman-1979](Bibliography.md#goldman-1979) · [Work](https://www.andrew.cmu.edu/user/kk3n/epistclass/goldmanjust.pdf) · [Reading copy](https://home.csulb.edu/~cwallis/382/readings/382/what_is_justified_belief.pdf) · Reprint PDF p. 7, reliability, frequencies and tendencies.

[Further context · feldman-1985](Bibliography.md#feldman-1985)

The proof uses finite success frequencies. It quantifies over thresholds without attributing a threshold or sampling method to Goldman.

**Local basis**  PhilLib.Epistemology.Standards definitions and proofs, beginning with PhilLib.Standards.all_cutoffs_iff.

**Assessment**  Testing each of two scores as the cutoff recovers both inequalities. Three quarters accepts two different scores on the displayed samples.

- **local** · [`Standards.all_cutoffs_iff`](../PhilLib/Epistemology/Standards.lean#L108) · [Equivalent](Graph.html#PhilLib.Standards.all_cutoffs_iff)
- **local** · [`Standards.cutoff_strict`](../PhilLib/Epistemology/Standards.lean#L136) · [Strict](Graph.html#PhilLib.Standards.cutoff_strict)

<a id="origin-phillibstandardsextension_iff"></a>

### Extending process assessments

[Scope and interpretation](Audit.md#phillibstandardsextension_iff)

**Context only**  [feldman-1985](Bibliography.md#feldman-1985) · [Work](https://joelvelasco.net/teaching/5311/feldmanconee85-evidentialism.pdf) · p. 15, EJ and attitudes toward a proposition.

[Further context · goldman-1979](Bibliography.md#goldman-1979)

An evidence-based test motivates the duplicate constraint. Matching sampled process verdicts on one content is a separate condition.

**Local basis**  PhilLib.Epistemology.Standards definitions and proofs, beginning with PhilLib.Standards.extension_iff.

**Assessment**  The projections from listed samples to process tokens and description-content pairs permit multiple matches. Missing tokens impose no decision.

- **local** · [`Standards.extension_iff`](../PhilLib/Epistemology/Standards.lean#L66)
- **local** · [`Standards.compatibility_iff`](../PhilLib/Epistemology/Standards.lean#L85) · [Equivalent](Graph.html#PhilLib.Standards.compatibility_iff)
- **local** · [`Standards.conflict_iff`](../PhilLib/Epistemology/Standards.lean#L92) · [Equivalent](Graph.html#PhilLib.Standards.conflict_iff)

<a id="origin-phillibstandardsrate_roundtrip"></a>

### Numerical reports and sampled rates

[Scope and interpretation](Audit.md#phillibstandardsrate_roundtrip)

**Local basis**  PhilLib.Epistemology.Standards definitions and proofs, beginning with PhilLib.Standards.rate_roundtrip.

**Assessment**  The conversions preserve the raw data. Mutual numerical cutoff satisfaction characterizes equality of fractions rather than structural equality.

- **local** · [`Standards.rate_roundtrip`](../PhilLib/Epistemology/Standards.lean#L166)
- **local** · [`Standards.rate_iff`](../PhilLib/Epistemology/Standards.lean#L171)

<a id="origin-phillibtestimonyalong_exchange"></a>

### Independence of the transmission clauses

[Scope and interpretation](Audit.md#phillibtestimonyalong_exchange)

**Earlier basis**  exchange, along and interrupted.

**Context only**  [lackey-2006-words](Bibliography.md#lackey-2006-words) · [Work](https://aristotle.rutgers.edu/joomlatools-files/docman-files/Lackey.pdf) · §1, manuscript pp. 2–3, TEP-N and TEP-S.

Lackey separates the requirement that a knowledgeable recipient have a knowledgeable source from the proposed sufficiency of source knowledge, testimonial uptake and lack of undefeated defeaters. She challenges both requirements.

**Assessment**  Pulling a single exchange back to three nodes preserves both implication tests. Live networks with all hearers clear realize three combinations this way. The interrupted relay has a nonknowing middle node, violating sufficiency on the first report and necessity on the second. This independence uses stipulated epistemic verdicts.

- **local** · [`Testimony.along_exchange`](../PhilLib/Epistemology/Testimony.lean#L170)
- **local** · [`Testimony.clauses_independent`](../PhilLib/Epistemology/Testimony.lean#L181) · [Independent](Graph.html#PhilLib.Testimony.clauses_independent)

<a id="origin-phillibtestimonyexchange_iff"></a>

### The teacher and the trusting listener

[Scope and interpretation](Audit.md#phillibtestimonyexchange_iff)

**Earlier basis**  Chapter 13, pp. 206–207, the creationist teacher and the unreliable eagle report.

**Passage**  [lackey-2017](Bibliography.md#lackey-2017) · [Work](https://philor.org/wp-content/uploads/2022/08/Lackey-Jennifer.-The-Epistemology-of-Testimony-and-Religious-Belief.pdf) · Chapter 13, pp. 206–207, creationist teacher and eagle report, indexed chapter text.

**Assessment**  Lackey’s creationist teacher motivates a hearer knowing while the immediate source lacks belief. The formal separation assumes the pupil’s verdict and preserves the speaker’s propositional reasons. The one-edge reductions, justification without knowledge and the compulsively trusting listener are separate tests.

- **local** · [`Testimony.exchange_iff`](../PhilLib/Epistemology/Testimony.lean#L108)
- **adapted** · [`Testimony.teacher`](../PhilLib/Epistemology/Testimony.lean#L124) · [Separates](Graph.html#PhilLib.Testimony.teacher)
- **local** · [`Testimony.reasons_without_knowledge`](../PhilLib/Epistemology/Testimony.lean#L131) · [Compatible](Graph.html#PhilLib.Testimony.reasons_without_knowledge)
- **local** · [`Testimony.trusting`](../PhilLib/Epistemology/Testimony.lean#L138) · [Separates](Graph.html#PhilLib.Testimony.trusting)

<a id="origin-phillibtestimonygenerated_iff"></a>

### Inheritance and generation of justification

[Scope and interpretation](Audit.md#phillibtestimonygenerated_iff)

**Context only**  [owens-2017](Bibliography.md#owens-2017) · [Work](https://davidowensphilosophy.com/wp-content/uploads/2017/04/12-david-owens-chap10-v1.pdf) · Normativity and Control, chapter 10, author’s uncorrected proof p. 228, theorem T and note 20.

**Assessment**  Owens discusses which justification travels with testimony in the proof example. Requiring every named ground to travel, and treating its receipt as new only in the absence of prior justification, adds stronger premises. The gap, source, basis, strictness and incompatibility results test those premises alone.

- **local** · [`Testimony.generated_iff`](../PhilLib/Epistemology/Testimony.lean#L227) · [Equivalent](Graph.html#PhilLib.Testimony.generated_iff)
- **local** · [`Testimony.inherits_prior`](../PhilLib/Epistemology/Testimony.lean#L235) · [Implies](Graph.html#PhilLib.Testimony.inherits_prior)
- **local** · [`Testimony.bases_iff`](../PhilLib/Epistemology/Testimony.lean#L252)
- **local** · [`Testimony.inheritance_strict`](../PhilLib/Epistemology/Testimony.lean#L262) · [Strict](Graph.html#PhilLib.Testimony.inheritance_strict)
- **local** · [`Testimony.inheritance_conflict`](../PhilLib/Epistemology/Testimony.lean#L272) · [Conflict](Graph.html#PhilLib.Testimony.inheritance_conflict)

<a id="origin-phillibtestimonyhybrid_independent"></a>

### Three tests for acceptance

[Scope and interpretation](Audit.md#phillibtestimonyhybrid_independent)

**Earlier basis**  Chapter 13, pp. 208–210, local reduction and the proposal for weakened reasons plus reliable statements.

**Context only**  [lackey-2017](Bibliography.md#lackey-2017) · [Work](https://philor.org/wp-content/uploads/2022/08/Lackey-Jennifer.-The-Epistemology-of-Testimony-and-Religious-Belief.pdf) · Chapter 13, pp. 208–210, local reductionism and a weaker reasons requirement with reliable statements, indexed chapter text.

**Assessment**  The source motivates allowing modest positive reasons together with reliable testimony. The four combinations and proper inclusions depend on a threshold, chosen samples and the stipulation that strong reasons suffice for modest ones. They classify permissions in these examples.

- **local** · [`Testimony.hybrid_independent`](../PhilLib/Epistemology/Testimony.lean#L305) · [Independent](Graph.html#PhilLib.Testimony.hybrid_independent)
- **local** · [`Testimony.reduction_strict`](../PhilLib/Epistemology/Testimony.lean#L318) · [Strict](Graph.html#PhilLib.Testimony.reduction_strict)
- **local** · [`Testimony.hybrid_strict`](../PhilLib/Epistemology/Testimony.lean#L323) · [Strict](Graph.html#PhilLib.Testimony.hybrid_strict)

<a id="origin-phillibtestimonynecessity_iff"></a>

### Knowledge and justification across a report

[Scope and interpretation](Audit.md#phillibtestimonynecessity_iff)

**Earlier basis**  Chapter 13, pp. 205–206, TV-N and TV-S.

**Passage**  [lackey-2017](Bibliography.md#lackey-2017) · [Work](https://philor.org/wp-content/uploads/2022/08/Lackey-Jennifer.-The-Epistemology-of-Testimony-and-Religious-Belief.pdf) · Chapter 13, pp. 205–206, TV-N and TV-S, indexed chapter text.

**Assessment**  TV-N and TV-S motivate the two directions of the edge criterion. Lean assumes an undefeated recipient whenever knowledge holds and combines the clauses on each based edge. The two negated counterinstance equivalences are local restatements.

- **local** · [`Testimony.necessity_iff`](../PhilLib/Epistemology/Testimony.lean#L55) · [Equivalent](Graph.html#PhilLib.Testimony.necessity_iff)
- **local** · [`Testimony.reasons_iff`](../PhilLib/Epistemology/Testimony.lean#L62) · [Equivalent](Graph.html#PhilLib.Testimony.reasons_iff)
- **adapted** · [`Testimony.transmission_iff`](../PhilLib/Epistemology/Testimony.lean#L69) · [Equivalent](Graph.html#PhilLib.Testimony.transmission_iff)

<a id="origin-phillibtestimonysharing_strict"></a>

### Retaining part of the speaker’s grounds

[Scope and interpretation](Audit.md#phillibtestimonysharing_strict)

**Context only**  [owens-2017](Bibliography.md#owens-2017) · [Work](https://davidowensphilosophy.com/wp-content/uploads/2017/04/12-david-owens-chap10-v1.pdf) · Normativity and Control, chapter 10, author’s uncorrected proof p. 228, theorem T and note 20.

**Assessment**  Theorem T illustrates the distinction between justificatory force and the experience of acquiring a belief. Sharing one labeled reason and retaining all reasons test two stronger notions of identity. The implications and the single-ground converse concern those sets alone.

- **local** · [`Testimony.sharing_strict`](../PhilLib/Epistemology/Transmission.lean#L126) · [Strict](Graph.html#PhilLib.Testimony.sharing_strict)
- **local** · [`Testimony.retention`](../PhilLib/Epistemology/Transmission.lean#L108) · [Implies](Graph.html#PhilLib.Testimony.retention)
- **local** · [`Testimony.sole_iff`](../PhilLib/Epistemology/Transmission.lean#L115) · [Equivalent](Graph.html#PhilLib.Testimony.sole_iff)

<a id="origin-phillibtestimonyupstream"></a>

### From individual reports to chains

[Scope and interpretation](Audit.md#phillibtestimonyupstream)

**Earlier basis**  CausalKnowledge.Path, Necessary, Sufficient and ClearEdge.

**Context only**  [lackey-2006-words](Bibliography.md#lackey-2006-words) · [Work](https://aristotle.rutgers.edu/joomlatools-files/docman-files/Lackey.pdf) · §1, manuscript pp. 2–3, TEP-N, TEP-S and chain analogy.

The two transmission proposals concern the epistemic status of a speaker and a recipient who believes on the basis of the report. The sufficiency proposal adds a condition about defeaters.

**Assessment**  Assuming necessity, finite path induction carries knowledge back to the first speaker. With sufficiency as well, checking every recipient for undefeated defeaters gives endpoint equivalence along a clear path. Neither result locates an ultimate independent source or endorses the transmission proposals.

- **local** · [`Testimony.upstream`](../PhilLib/Epistemology/Testimony.lean#L77)
- **local** · [`Testimony.chain_iff`](../PhilLib/Epistemology/Testimony.lean#L87)

<a id="origin-phillibtestimonyupstream_strict"></a>

### Knowledge along a route and strict priority

[Scope and interpretation](Audit.md#phillibtestimonyupstream_strict)

**Earlier basis**  Section 2, manuscript p. 4, the response attributed to Faulkner and condition TEP-N*.

**Passage**  [carter-nickel-2014](Bibliography.md#carter-nickel-2014) · [Work](https://www.research.ed.ac.uk/files/17362040/testtransmission.pdf) · [Reading copy](https://pure.tue.nl/ws/portalfiles/portal/45864091/CarterTestimony2014.pdf) · Section 2, author manuscript PDF p. 4, Faulkner’s proposal and the stronger formulation TEP-N*.

**Assessment**  The interrupted relay adapts the proposal that someone on the chain can know. TEP-N* specifically requires the first speaker to know non-testimonially. Neither mere reachability nor exclusion of a return route enforces this. The no-relay and acyclicity tests, forgetting priority and the cycle witness concern the graph alone.

- **adapted** · [`Testimony.upstream_strict`](../PhilLib/Epistemology/Transmission.lean#L92) · [Strict](Graph.html#PhilLib.Testimony.upstream_strict)
- **local** · [`Testimony.single_iff`](../PhilLib/Epistemology/Transmission.lean#L79) · [Equivalent](Graph.html#PhilLib.Testimony.single_iff)
- **local** · [`Testimony.prior_upstream`](../PhilLib/Epistemology/Transmission.lean#L31) · [Implies](Graph.html#PhilLib.Testimony.prior_upstream)
- **local** · [`Testimony.acyclic_iff`](../PhilLib/Epistemology/Transmission.lean#L38) · [Equivalent](Graph.html#PhilLib.Testimony.acyclic_iff)
- **local** · [`Testimony.prior_strict`](../PhilLib/Epistemology/Transmission.lean#L59) · [Strict](Graph.html#PhilLib.Testimony.prior_strict)

<a id="origin-phillibtrackingzooconclusion_believed"></a>

### A believed but untracked conclusion

[Scope and interpretation](Audit.md#phillibtrackingzooconclusion_believed)

**Earlier basis**  p. 1016, the claimed contrast between the zebra judgment and denial of a disguised mule.

**Passage**  [dretske-1970](Bibliography.md#dretske-1970) · [Work](https://doi.org/10.2307/2024710) · [Reading copy](https://joelvelasco.net/teaching/4330/dretske70-epistemicoperators.pdf) · Page 1016, knowledge of zebras and failure to know the denial of a disguised mule.

**Assessment**  The zoo argument challenges closure under known implication. Lean reproduces that contrast using a ranked tracking test. Belief in the conclusion and the two failures at the nearest disguised mule follow from the supplied perception and ranks. The article does not prescribe these mechanisms.

- **local** · [`Tracking.Zoo.conclusion_believed`](../PhilLib/Epistemology/Tracking.lean#L115)
- **local** · [`Tracking.Zoo.conclusion_not_sensitive`](../PhilLib/Epistemology/Tracking.lean#L120)
- **local** · [`Tracking.Zoo.conclusion_not_tracked`](../PhilLib/Epistemology/Tracking.lean#L131)
- **adapted** · [`Tracking.Zoo.closure_fails`](../PhilLib/Epistemology/Tracking.lean#L136)

<a id="origin-phillibtrackingzoozebra_entails"></a>

### Tracking the zoo premises

[Scope and interpretation](Audit.md#phillibtrackingzoozebra_entails)

**Earlier basis**  pp. 1015–1016, zoo example.

**Passage**  [dretske-1970](Bibliography.md#dretske-1970) · [Work](https://doi.org/10.2307/2024710) · [Reading copy](https://joelvelasco.net/teaching/4330/dretske70-epistemicoperators.pdf) · Pages 1015–1016, especially the entailment in the opening zoo discussion on p. 1016.

**Assessment**  Dretske explicitly identifies the implication from zebra to absence of a disguised mule. The direct safety test and the two tracking results add a radius, a particular observation function and ranks putting the ordinary mule closer. These do not follow from the implication alone.

- **attested** · [`Tracking.Zoo.zebra_entails`](../PhilLib/Epistemology/Tracking.lean#L90)
- **local** · [`Tracking.Zoo.zebra_safe_one`](../PhilLib/Epistemology/Tracking.lean#L97)
- **local** · [`Tracking.Zoo.zebra_tracks`](../PhilLib/Epistemology/Tracking.lean#L102)
- **local** · [`Tracking.Zoo.implication_tracks`](../PhilLib/Epistemology/Tracking.lean#L111)

<a id="origin-phillibtrackingzoozebra_not_safe_two"></a>

### Safety and sensitivity diverge

[Scope and interpretation](Audit.md#phillibtrackingzoozebra_not_safe_two)

**Earlier basis**  Oxford handout, PDF p. 1, point 6(a)–(d), sensitivity and basis-relative safety.

**Passage**  [sosa-apt](Bibliography.md#sosa-apt) · [Work](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf) · Oxford handout, PDF p. 1, points 4–6, skepticism, sensitivity and basis-relative safety.

**Assessment**  Sosa gives a direction of separation through safety without sensitivity. PhilLib tests both directions together with a common method and radius. The horse and painted-mule cases and their distances supply the two calculations, extending the original contrast.

- **local** · [`Tracking.Zoo.zebra_not_safe_two`](../PhilLib/Epistemology/Tracking.lean#L141)
- **local** · [`Tracking.Zoo.conclusion_safe_two`](../PhilLib/Epistemology/Tracking.lean#L147)
- **adapted** · [`Tracking.Zoo.sensitivity_safety_separation`](../PhilLib/Epistemology/Tracking.lean#L152)

<a id="origin-phillibtrackingbelief_mp"></a>

### Observation and nearby error

[Scope and interpretation](Audit.md#phillibtrackingbelief_mp)

**Earlier basis**  Chapter 3, Knowledge and Skepticism, initial tracking conditions (3) and (4). Safety by radius is a separate test.

**Context only**  [nozick-1981](Bibliography.md#nozick-1981) · [Work](https://www.andrew.cmu.edu/user/kk3n/epistclass/nozick.pdf) · Chapter 3, Knowledge and Skepticism, initial conditions (3) and (4), linked excerpt The Analysis of Knowledge.

**Assessment**  The initial counterfactual clauses motivate tracking. Representing belief by a single perceived world supplies detachment and acceptance of validities. The two results about a radius and closest alternatives compare an additional safety test absent from those clauses.

- **local** · [`Tracking.belief_mp`](../PhilLib/Epistemology/Tracking.lean#L46)
- **local** · [`Tracking.tracks_of_valid`](../PhilLib/Epistemology/Tracking.lean#L51)
- **local** · [`Tracking.safe_antitone`](../PhilLib/Epistemology/Tracking.lean#L56)
- **local** · [`Tracking.sensitive_of_safe`](../PhilLib/Epistemology/Tracking.lean#L61)

<a id="origin-phillibvirtueadroit_accurate"></a>

### Actual normality and accuracy

[Scope and interpretation](Audit.md#phillibvirtueadroit_accurate)

**Earlier basis**  Performance.believes, Adroit and Apt.

**Context only**  [sosa-apt](Bibliography.md#sosa-apt) · [Work](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf) · P. 1, items 1–2, the AAA distinctions.

Sosa distinguishes truth, manifestation of epistemic competence and truth attributable to that competence.

**Assessment**  PhilLib strengthens adroitness by requiring correct belief in every normal case on the same basis. Given actual normality and actual belief, accuracy follows, so aptness reduces to adroitness plus the stipulated explanatory path. The implication relies on this infallibility condition.

- **local** · [`Virtue.adroit_accurate`](../PhilLib/Epistemology/Virtue.lean#L55) · [Implies](Graph.html#PhilLib.Virtue.adroit_accurate)
- **local** · [`Virtue.credit_iff`](../PhilLib/Epistemology/Virtue.lean#L62) · [Equivalent](Graph.html#PhilLib.Virtue.credit_iff)

<a id="origin-phillibvirtuenormal_nearby"></a>

### Two ranges for error exclusion

[Scope and interpretation](Audit.md#phillibvirtuenormal_nearby)

**Earlier basis**  Tracking.Safe and Virtue.Adroit on the same performance.

**Context only**  [sosa-apt](Bibliography.md#sosa-apt) · [Work](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf) · P. 1, items 4–5, basis-relative safety.

Sosa considers how easily a belief could have been false and refines the safety requirement by holding its basis fixed.

**Assessment**  PhilLib tests every same-method belief within a rank bound. Inclusion of nearby cases in the normal range turns strong adroitness into safety and makes the safety conjunct redundant for apt belief. Without inclusion, aptness settles the normal cases and precisely the nearby abnormal cases remain to check.

- **local** · [`Virtue.normal_nearby`](../PhilLib/Epistemology/Virtue.lean#L68) · [Implies](Graph.html#PhilLib.Virtue.normal_nearby)
- **local** · [`Virtue.antiluck_iff`](../PhilLib/Epistemology/Virtue.lean#L74) · [Equivalent](Graph.html#PhilLib.Virtue.antiluck_iff)
- **local** · [`Virtue.residual_iff`](../PhilLib/Epistemology/Virtue.lean#L80) · [Equivalent](Graph.html#PhilLib.Virtue.residual_iff)

<a id="origin-phillibvirtuereflective_strict"></a>

### Higher-order assessment

[Scope and interpretation](Audit.md#phillibvirtuereflective_strict)

**Earlier basis**  Handout §3 on apt belief about aptness.

**Passage**  [sosa-apt](Bibliography.md#sosa-apt) · [Work](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf) · Oxford handout, PDF p. 1, point 3, animal knowledge and defensibly apt belief.

**Assessment**  Sosa adds an apt assessment of aptness to the first-order requirement and also discusses defense against doubts. The strict comparison retains the former by adding a second performance with a specified target. It leaves out the defense condition.

- **adapted** · [`Virtue.reflective_strict`](../PhilLib/Epistemology/Virtue.lean#L196) · [Strict](Graph.html#PhilLib.Virtue.reflective_strict)

<a id="origin-phillibvirtuetrial_adroit"></a>

### Accuracy, skill and rescue

[Scope and interpretation](Audit.md#phillibvirtuetrial_adroit)

**Earlier basis**  Handout §§1–3 on the three performance dimensions.

**Passage**  [sosa-apt](Bibliography.md#sosa-apt) · [Work](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf) · Oxford handout, PDF p. 1, points 1–3, the archer analogy and dimensions of belief.

**Assessment**  The proper inclusion tests Sosa’s requirement that success be attributable to competence. The graph marks explanatory links and imposes successful exercise under all normal conditions. The trial calculation, independence and exact rescue criterion rely on those choices.

- **local** · [`Virtue.trial_adroit`](../PhilLib/Epistemology/Virtue.lean#L118)
- **local** · [`Virtue.accuracy_independent`](../PhilLib/Epistemology/Virtue.lean#L131) · [Independent](Graph.html#PhilLib.Virtue.accuracy_independent)
- **local** · [`Virtue.trial_apt`](../PhilLib/Epistemology/Virtue.lean#L140)
- **adapted** · [`Virtue.apt_strict`](../PhilLib/Epistemology/Virtue.lean#L169) · [Strict](Graph.html#PhilLib.Virtue.apt_strict)

<a id="origin-phillibvirtuetrial_safe"></a>

### Aptness and safety

[Scope and interpretation](Audit.md#phillibvirtuetrial_safe)

**Earlier basis**  Handout §§5 and 8 on basis-relative safety and the possible separation.

**Passage**  [sosa-apt](Bibliography.md#sosa-apt) · [Work](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf) · Oxford handout, PDF pp. 1–2, points 5 and 8, basis-relative safety and its separation from aptness.

**Assessment**  Sosa explicitly rejects entailment in either direction. PhilLib tests a stronger four-way independence claim among adroit performances. The radius-one calculation and paired variations of fragility and explanatory rescue supply the additional models.

- **local** · [`Virtue.trial_safe`](../PhilLib/Epistemology/Virtue.lean#L159)
- **adapted** · [`Virtue.independent`](../PhilLib/Epistemology/Virtue.lean#L176) · [Independent](Graph.html#PhilLib.Virtue.independent)

<a id="origins-ethics"></a>

## Ethics

[Responsibility from a limited description](Derivations.md#origin-phillibagencyattribution_iff) · [Eligibility and alternative possibilities](Derivations.md#origin-phillibagencyeligible_conflict_iff) · [Outcome alternatives and intervention](Derivations.md#origin-phillibagencyfrankfurt) · [Fallible warning and intervention](Derivations.md#origin-phillibagencymissed_alarm_iff) · [The disputed sufficiency premise](Derivations.md#origin-phillibagencypap_conflict) · [Responsibility in the comparison case](Derivations.md#origin-phillibagencystandby_trilemma) · [From observed episodes to disposition](Derivations.md#origin-phillibcharactercoverage) · [Character and individual performance](Derivations.md#origin-phillibcharactermotive_strict) · [Equal claims in two rescue groups](Derivations.md#origin-phillibcomplaintsequal_peak) · [Individual objections and strongest claims](Derivations.md#origin-phillibcomplaintsmatched) · [When counting changes permission](Derivations.md#origin-phillibcomplaintsrescue_strict_iff) · [The cost of counting only the largest complaint](Derivations.md#origin-phillibcomplaintsreversal) · [Welfare losses and contractual rejection](Derivations.md#origin-phillibcomplaintsutility_iff) · [Costs compatible with local choice](Derivations.md#origin-phillibconsequencesconstant_cost) · [A fee for contingent rules](Derivations.md#origin-phillibconsequencescost_frontier) · [Outcome dependence and maximization](Derivations.md#origin-phillibconsequencesinvariant) · [When optimal rules track local optima](Derivations.md#origin-phillibconsequencesseparable) · [Incompatible code recommendations](Derivations.md#origin-phillibconsequencesteaching_conflict_iff) · [From aggregate rankings to permissions](Derivations.md#origin-phillibconsequencestotal_iff) · [Opposite permissions on an addition menu](Derivations.md#origin-phillibconsequenceswelfare_conflict) · [Feasibility and ideality](Derivations.md#origin-phillibdeonticability_iff) · [Dilemmas and conjunction](Derivations.md#origin-phillibdeonticbox_agglomerates) · [Actualizable and controllable duties](Derivations.md#origin-phillibdeonticcontrol_iff) · [Singleton choices and a monadic impossibility](Derivations.md#origin-phillibdeonticcontrol_recovery) · [Detachment for arbitrary consequents](Derivations.md#origin-phillibdeonticdetach_iff) · [Repair after failure to go](Derivations.md#origin-phillibdeonticdyadic_tell) · [Two translations of violated duty](Derivations.md#origin-phillibdeonticno_ideal) · [The identity of the recipient](Derivations.md#origin-phillibdistributionaligned_or_swap) · [Diminishing increments](Derivations.md#origin-phillibdistributiondiminishing_iff_transfers) · [What a fixed sum removes](Derivations.md#origin-phillibdistributionfixed_sum) · [Progressive transfers](Derivations.md#origin-phillibdistributionleximin_transfer) · [Individual gains and the worst off](Derivations.md#origin-phillibdistributionpareto_total) · [Direct agency, causal mediation and a common victim](Derivations.md#origin-phillibdoubleeffectcommon) · [Harm in the plan or causal route](Derivations.md#origin-phillibdoubleeffectmeans_block) · [Disproportionate side effects](Derivations.md#origin-phillibdoubleeffectproportion_strict) · [Intended means and actual mediation](Derivations.md#origin-phillibdoubleeffectroutes_side) · [Uniform low-welfare populations](Derivations.md#origin-phillibpopulationaverage_uniform) · [The boundary of a positive critical charge](Derivations.md#origin-phillibpopulationcritical_total_reversal_iff) · [Fixed population size](Derivations.md#origin-phillibpopulationfixed_average) · [Reversals under growth](Derivations.md#origin-phillibpopulationlarger_critical_total) · [The value of an added life](Derivations.md#origin-phillibpopulationtotal_addition) · [The two-person restriction](Derivations.md#origin-phillibpopulationtwo_average) · [Condorcet witness](Derivations.md#origin-phillibsocialchoicecondorcetindividual_orders) · [Partial comparisons and restrictions of a ranking](Derivations.md#origin-phillibsocialchoicepreferenceasym_of_irrefl_trans) · [Local scores and undefeated alternatives](Derivations.md#origin-phillibsocialchoicepreferenceundefeated_on_iff) · [Local safety and global coherence](Derivations.md#origin-phillibsocialchoicesenrightsscopedissent_safe) · [What the demands fix](Derivations.md#origin-phillibsocialchoicesenrightsscopeleast_relation) · [Three output criteria](Derivations.md#origin-phillibsocialchoicesenrightsscoperanking_viable) · [A common strict rule across profiles](Derivations.md#origin-phillibsocialchoicesenrightsscoperequired_iia) · [Domain expansion through weaker output tests](Derivations.md#origin-phillibsocialchoicesenrightsscoperequired_viable) · [A trilemma after excluding unsafe profiles](Derivations.md#origin-phillibsocialchoicesenrightsscopetrilemma_iff) · [A profile at a time](Derivations.md#origin-phillibsocialchoicesenrightsscopeviable_safe) · [Rights and a majority cycle](Derivations.md#origin-phillibsocialchoicesensame_constraints) · [Three-person majority](Derivations.md#origin-phillibsocialchoicestrictrankingasym) · [A variable ranking for borrowing](Derivations.md#origin-phillibuniversallawborrowing_conflict_iff) · [A practice presupposed by a deceptive maxim](Derivations.md#origin-phillibuniversallawviable_iff) · [Private success and welfare maximization](Derivations.md#origin-phillibuniversallawwelfare_conflict)

<a id="origin-phillibagencyattribution_iff"></a>

### Responsibility from a limited description

[Scope and interpretation](Audit.md#phillibagencyattribution_iff)

**Local basis**  PhilLib.Ethics.Alternatives definitions and proofs, beginning with PhilLib.Agency.attribution_iff.

**Assessment**  Construct the verdict from the image of sufficient cases. Use constant verdicts for separate feasibility and test the weaker two-case constraint directly.

- **local** · [`Agency.attribution_iff`](../PhilLib/Ethics/Alternatives.lean#L27)
- **local** · [`Agency.attribution_conflict_iff`](../PhilLib/Ethics/Alternatives.lean#L40)
- **local** · [`Agency.pair_iff`](../PhilLib/Ethics/Alternatives.lean#L50)

<a id="origin-phillibagencyeligible_conflict_iff"></a>

### Eligibility and alternative possibilities

[Scope and interpretation](Audit.md#phillibagencyeligible_conflict_iff)

**Local basis**  PAP, Unblocked, Alternative and pap_conflict.

**Assessment**  If there is no eligible counterexample, using alternatives as the attribution rule meets both tests. Otherwise PAP forbids what sufficiency requires.

- **local** · [`Agency.eligible_conflict_iff`](../PhilLib/Ethics/Alternatives.lean#L119)

<a id="origin-phillibagencyfrankfurt"></a>

### Outcome alternatives and intervention

[Scope and interpretation](Audit.md#phillibagencyfrankfurt)

**Earlier basis**  pp. 835–836, Black and Jones 4, as motivation for the standby case.

**Passage**  [frankfurt-1969](Bibliography.md#frankfurt-1969) · [Work](https://doi.org/10.2307/2023833) · [Reading copy](https://personal.lse.ac.uk/ROBERT49/teaching/ph103/pdf/Frankfurt1969.pdf) · Pp. 835–836, Black and Jones 4, standby intervention.

**Assessment**  Black need never intervene on the actual path. A Boolean veto on the proposed decision captures the absence of a contrary outcome while leaving timing and responsibility open. Varying the veto to realize all four combinations is a further test.

- **adapted** · [`Agency.frankfurt`](../PhilLib/Ethics/Alternatives.lean#L81)
- **local** · [`Agency.independent`](../PhilLib/Ethics/Alternatives.lean#L88) · [Independent](Graph.html#PhilLib.Agency.independent)

<a id="origin-phillibagencymissed_alarm_iff"></a>

### Fallible warning and intervention

[Scope and interpretation](Audit.md#phillibagencymissed_alarm_iff)

**Context only**  [frankfurt-1969](Bibliography.md#frankfurt-1969) · [Work](https://doi.org/10.2307/2023833) · [Reading copy](https://personal.lse.ac.uk/ROBERT49/teaching/ph103/pdf/Frankfurt1969.pdf) · Frankfurt (1969), pp. 835–836, Jones₄ and n. 3.

Black is ready to intervene before a contrary decision. Jones acts for his own reasons. Frankfurt asks why the presence of this idle mechanism should change an otherwise favorable responsibility judgment.

**Local basis**  Frankfurt (1969), pp. 835–836, Jones₄ and n. 3.

**Assessment**  The model varies detection while fixing the effectiveness of intervention and the actual sequence.

- **local** · [`Agency.missed_alarm_iff`](../PhilLib/Ethics/Alternatives.lean#L132)

<a id="origin-phillibagencypap_conflict"></a>

### The disputed sufficiency premise

[Scope and interpretation](Audit.md#phillibagencypap_conflict)

**Context only**  [frankfurt-1969](Bibliography.md#frankfurt-1969) · [Work](https://doi.org/10.2307/2023833) · [Reading copy](https://personal.lse.ac.uk/ROBERT49/teaching/ph103/pdf/Frankfurt1969.pdf) · p. 829, statement of the principle of alternate possibilities, and pp. 835–836, test case.

**Assessment**  The passage poses a challenge to PAP through an individual case. Universal attribution to every unblocked case adds a sufficient condition. Making nonintervention only necessary permits the selective attribution in the second proof.

- **local** · [`Agency.pap_conflict`](../PhilLib/Ethics/Alternatives.lean#L108) · [Conflict](Graph.html#PhilLib.Agency.pap_conflict)
- **local** · [`Agency.joint_rule`](../PhilLib/Ethics/Alternatives.lean#L114)

<a id="origin-phillibagencystandby_trilemma"></a>

### Responsibility in the comparison case

[Scope and interpretation](Audit.md#phillibagencystandby_trilemma)

**Context only**  [frankfurt-1969](Bibliography.md#frankfurt-1969) · [Work](https://doi.org/10.2307/2023833) · [Reading copy](https://personal.lse.ac.uk/ROBERT49/teaching/ph103/pdf/Frankfurt1969.pdf) · Frankfurt (1969), pp. 835–836, comparison with Black absent.

[Further context · capes-swenson-2017](Bibliography.md#capes-swenson-2017)

Black is ready to intervene before a contrary decision. Jones acts for his own reasons. Frankfurt asks why the presence of this idle mechanism should change an otherwise favorable responsibility judgment. The objection considers a finer description of what the agent is responsible for. Distinguishing acting on one’s own from acting through interference need not posit two action tokens.

**Local basis**  Frankfurt (1969), pp. 835–836, comparison with Black absent.

**Assessment**  The paired cases isolate the transfer premise. The route variant explores a finer grain of action description. The case challenges PAP conditional on responsibility in the comparison case. It provides no general sufficiency rule for nonintervention.

- **local** · [`Agency.standby_trilemma`](../PhilLib/Ethics/Alternatives.lean#L144) · [Trilemma](Graph.html#PhilLib.Agency.standby_trilemma)
- **local** · [`Agency.routes_compatible`](../PhilLib/Ethics/Alternatives.lean#L156)

<a id="origin-phillibcharactercoverage"></a>

### From observed episodes to disposition

[Scope and interpretation](Audit.md#phillibcharactercoverage)

**Earlier basis**  Assign good motives only to observed cases, then apply the purported completeness of observations.

**Context only**  [aristotle-en](Bibliography.md#aristotle-en) · [Work](https://classics.mit.edu/Aristotle/nicomachaen.2.ii.html) · Book II, chapter 4, the three conditions on the agent.

Aristotle distinguishes performing the right sort of act from acting knowingly, choosing it for its own sake and acting from a settled condition.

**Assessment**  ActsWell records the local features. The library treats disposition as universal performance across circumstances. With arbitrary profiles a single unobserved case can fail, so completeness of even rich episode evidence is equivalent to covering every case. Aristotle supplies no such sampling criterion.

- **local** · [`Character.coverage`](../PhilLib/Ethics/Character.lean#L36) · [Equivalent](Graph.html#PhilLib.Character.coverage)

<a id="origin-phillibcharactermotive_strict"></a>

### Character and individual performance

[Scope and interpretation](Audit.md#phillibcharactermotive_strict)

**Earlier basis**  Book II, chapter 4 on knowledge, choice for its own sake and stable character.

**Passage**  [aristotle-en](Bibliography.md#aristotle-en) · [Work](https://classics.mit.edu/Aristotle/nicomachaen.2.ii.html) · Nicomachean Ethics II.4, 1105a, conditions on the agent (Ross translation).

**Assessment**  Aristotle distinguishes doing the right thing from acting knowingly, from choice and from a firm character. The strict comparison idealizes stable disposition by quantifying over circumstances. Independent verdicts for one episode and a complete behavioral profile use freely varied circumstances.

- **adapted** · [`Character.motive_strict`](../PhilLib/Ethics/Character.lean#L28) · [Strict](Graph.html#PhilLib.Character.motive_strict)
- **local** · [`Character.episode_independent`](../PhilLib/Ethics/Character.lean#L45) · [Independent](Graph.html#PhilLib.Character.episode_independent)

<a id="origin-phillibcomplaintsequal_peak"></a>

### Equal claims in two rescue groups

[Scope and interpretation](Audit.md#phillibcomplaintsequal_peak)

**Earlier basis**  Chapter 5, rescue cases and the explicit departure from the Complaint Model

**Passage**  [scanlon-1998](Bibliography.md#scanlon-1998) · [Work](https://doi.org/10.4159/9780674248953) · Chapter 5, §9, pp. 229–234, Complaint Model and equal-stakes rescue, indexed text.

**Assessment**  Equal losses make both rescue decisions acceptable to the simple complaint test. Choosing the larger group reconstructs Scanlon’s response for equal stakes. The exact tie criterion and the strict inclusion for a particular crossing compare these two formal rules.

- **adapted** · [`Complaints.equal_peak`](../PhilLib/Ethics/Rescue.lean#L31)
- **adapted** · [`Complaints.count_iff`](../PhilLib/Ethics/Rescue.lean#L38) · [Equivalent](Graph.html#PhilLib.Complaints.count_iff)
- **local** · [`Complaints.numbers_iff`](../PhilLib/Ethics/Rescue.lean#L43) · [Equivalent](Graph.html#PhilLib.Complaints.numbers_iff)
- **local** · [`Complaints.rescue_strict`](../PhilLib/Ethics/Rescue.lean#L59) · [Strict](Graph.html#PhilLib.Complaints.rescue_strict)

<a id="origin-phillibcomplaintsmatched"></a>

### Individual objections and strongest claims

[Scope and interpretation](Audit.md#phillibcomplaintsmatched)

**Earlier basis**  Chapter 5, discussion of the Complaint Model and equal-stakes rescues.

**Passage**  [scanlon-1998](Bibliography.md#scanlon-1998) · [Work](https://doi.org/10.4159/9780674248953) · Chapter 5, §9, pp. 229–230 and 234, Complaint Model and qualifications, indexed text.

**Assessment**  The matching condition recasts the individual complaint comparison on a common natural scale. Passing to minimax requires an attained peak for each proposal. Scanlon also allows reasons concerning fairness and entitlement outside this numerical test.

- **adapted** · [`Complaints.matched`](../PhilLib/Ethics/Complaints.lean#L19) · [Equivalent](Graph.html#PhilLib.Complaints.matched)
- **local** · [`Complaints.minimax`](../PhilLib/Ethics/Complaints.lean#L26) · [Equivalent](Graph.html#PhilLib.Complaints.minimax)

<a id="origin-phillibcomplaintsrescue_strict_iff"></a>

### When counting changes permission

[Scope and interpretation](Audit.md#phillibcomplaintsrescue_strict_iff)

**Local basis**  Rescue.occupied, equal_peak, count_iff and numbers_iff.

**Assessment**  Rescuing the smaller group witnesses failure of the converse. Equal sizes give identical permission sets.

- **local** · [`Complaints.rescue_strict_iff`](../PhilLib/Ethics/Rescue.lean#L64)

<a id="origin-phillibcomplaintsreversal"></a>

### The cost of counting only the largest complaint

[Scope and interpretation](Audit.md#phillibcomplaintsreversal)

**Earlier basis**  Compare sums and maxima of two natural burdens directly.

**Context only**  [scanlon-1998](Bibliography.md#scanlon-1998) · [Work](https://doi.org/10.4159/9780674248953) · Chapter 5, §9, p. 229, Complaint Model and the two departures from it, indexed text.

Scanlon describes comparing an individual complaint with the strongest objection to an alternative. He explicitly allows objections beyond a person's welfare loss.

**Assessment**  Using two cardinal burdens makes the maximum available. The pairs (5,0) and (3,3) reverse the orders by sum and maximum. Lowering both burdens lowers the maximum, while lowering only the smaller can leave it fixed. These arithmetic comparisons test the restricted rule.

- **local** · [`Complaints.reversal`](../PhilLib/Ethics/Complaints.lean#L47) · [Reversal](Graph.html#PhilLib.Complaints.reversal)
- **local** · [`Complaints.unanimity`](../PhilLib/Ethics/Complaints.lean#L51) · [Strict](Graph.html#PhilLib.Complaints.unanimity)
- **local** · [`Complaints.tie`](../PhilLib/Ethics/Complaints.lean#L61) · [Separates](Graph.html#PhilLib.Complaints.tie)

<a id="origin-phillibcomplaintsutility_iff"></a>

### Welfare losses and contractual rejection

[Scope and interpretation](Audit.md#phillibcomplaintsutility_iff)

**Earlier basis**  Two bounded burdens give welfare by exact subtraction. Evaluate the proposals with burdens (5,0) and (3,3).

**Context only**  [scanlon-1998](Bibliography.md#scanlon-1998) · [Work](https://doi.org/10.4159/9780674248953) · Chapter 5, §9, p. 229, discussion following the statement of the Complaint Model, indexed text.

Scanlon allows rejection on grounds of unfair treatment even without a loss of well-being.

**Assessment**  Here the competing welfare score is defined by subtracting each burden from a common bound. That exact subtraction explains the sum equivalence. Only the spread-out burden passes the numerical rejection test, while the lower total selects its rival. The conflict is confined to those formulas and menu.

- **local** · [`Complaints.utility_iff`](../PhilLib/Ethics/Complaints.lean#L73) · [Equivalent](Graph.html#PhilLib.Complaints.utility_iff)
- **local** · [`Complaints.distributed_iff`](../PhilLib/Ethics/Complaints.lean#L91) · [Equivalent](Graph.html#PhilLib.Complaints.distributed_iff)
- **local** · [`Complaints.utility_conflict`](../PhilLib/Ethics/Complaints.lean#L105) · [Conflict](Graph.html#PhilLib.Complaints.utility_conflict)

<a id="origin-phillibconsequencesconstant_cost"></a>

### Costs compatible with local choice

[Scope and interpretation](Audit.md#phillibconsequencesconstant_cost)

**Context only**  [hooker-fletcher-2008](Bibliography.md#hooker-fletcher-2008) · [Work](https://philpapers.org/archive/HOOVVF.pdf) · Indexed text, p. 345, internalization costs and the rate of acceptance.

**Assessment**  The source motivates counting the cost of teaching a code. Constant charges cancel in each comparison. When charges add by coordinate, free replacement within admissible codes permits separate maximization even for unequal costs.

- **local** · [`Consequences.constant_cost`](../PhilLib/Ethics/CodeCost.lean#L19) · [Equivalent](Graph.html#PhilLib.Consequences.constant_cost)
- **local** · [`Consequences.net_separable`](../PhilLib/Ethics/CodeCost.lean#L38) · [Equivalent](Graph.html#PhilLib.Consequences.net_separable)

<a id="origin-phillibconsequencescost_frontier"></a>

### A fee for contingent rules

[Scope and interpretation](Audit.md#phillibconsequencescost_frontier)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [hooker-fletcher-2008](Bibliography.md#hooker-fletcher-2008) · [Work](https://philpapers.org/archive/HOOVVF.pdf) · P. 345, costs of internalization and their recurrence, indexed article.

Hooker and Fletcher count the effort of bringing successive generations to accept a rule among the costs of the rule.

**Assessment**  Only contingent answers incur the flat charge here. A benefit of two sets the frontier. The old optimum survives in an expanded choice set at two, whereas three makes the optimal sets disjoint. No fee or compliance estimate comes from the article.

- **local** · [`Consequences.cost_frontier`](../PhilLib/Ethics/CodeCost.lean#L68) · [Equivalent](Graph.html#PhilLib.Consequences.cost_frontier)
- **local** · [`Consequences.teaching_tie`](../PhilLib/Ethics/CodeCost.lean#L84) · [Strict](Graph.html#PhilLib.Consequences.teaching_tie)
- **local** · [`Consequences.teaching_conflict`](../PhilLib/Ethics/CodeCost.lean#L91) · [Conflict](Graph.html#PhilLib.Consequences.teaching_conflict)

<a id="origin-phillibconsequencesinvariant"></a>

### Outcome dependence and maximization

[Scope and interpretation](Audit.md#phillibconsequencesinvariant)

**Earlier basis**  Maximize over the entire menu, then assign value one to outcomes of permitted acts.

**Context only**  [portmore-2007](Bibliography.md#portmore-2007) · [Work](https://www.public.asu.edu/~dportmor/Consequentializing_Moral_Theories.pdf) · Author manuscript, PDF p. 7, conditions (1) and (2), indexed text.

Portmore's determination condition evaluates the available acts by a ranking of their outcomes. His preferability condition requires reasons for that ranking.

**Assessment**  Any maximizing rule here treats identical outcomes alike. The converse assigns score one to outcomes of permissible acts on a fixed menu with at least one permission. It does not recover reasons for preference or a single ranking across different menus.

- **local** · [`Consequences.invariant`](../PhilLib/Ethics/Consequences.lean#L22)
- **local** · [`Consequences.representation`](../PhilLib/Ethics/Consequences.lean#L28) · [Equivalent](Graph.html#PhilLib.Consequences.representation)

<a id="origin-phillibconsequencesseparable"></a>

### When optimal rules track local optima

[Scope and interpretation](Audit.md#phillibconsequencesseparable)

**Context only**  [hooker-fletcher-2008](Bibliography.md#hooker-fletcher-2008) · [Work](https://philpapers.org/archive/HOOVVF.pdf) · Indexed text, p. 345, internalization costs and the rate of acceptance.

**Assessment**  The model suppresses teaching costs and fixes compliance. Independent replacement of both actions allows a global optimum to be tested locally. Requiring the same action in both positions prevents replacement and yields a conflict for the specified utilities.

- **local** · [`Consequences.separable`](../PhilLib/Ethics/Consequences.lean#L65) · [Equivalent](Graph.html#PhilLib.Consequences.separable)
- **local** · [`Consequences.uniform_conflict`](../PhilLib/Ethics/Consequences.lean#L79) · [Conflict](Graph.html#PhilLib.Consequences.uniform_conflict)

<a id="origin-phillibconsequencesteaching_conflict_iff"></a>

### Incompatible code recommendations

[Scope and interpretation](Audit.md#phillibconsequencesteaching_conflict_iff)

**Local basis**  Curriculum and cost_frontier.

**Assessment**  At the threshold the original code remains optimal. Above it the only survivor is uniform and both menus still have an optimum.

- **local** · [`Consequences.teaching_conflict_iff`](../PhilLib/Ethics/CodeCost.lean#L97)

<a id="origin-phillibconsequencestotal_iff"></a>

### From aggregate rankings to permissions

[Scope and interpretation](Audit.md#phillibconsequencestotal_iff)

**Context only**  [bentham-1789](Bibliography.md#bentham-1789) · [Work](https://laits.utexas.edu/poltheory/bentham/ipml/ipml.c04.html) · Chapter IV, paragraph V, steps 5–6 on the balance of benefits and harms across persons.

**Assessment**  The welfare sum reflects Bentham’s aggregation procedure. Comparing an unbeaten outcome with an act maximum simply changes the mode of presentation. The further cancellation for averages requires equal population sizes throughout the menu.

- **local** · [`Consequences.total_iff`](../PhilLib/Ethics/Consequences.lean#L101) · [Equivalent](Graph.html#PhilLib.Consequences.total_iff)
- **local** · [`Consequences.fixed`](../PhilLib/Ethics/Consequences.lean#L108) · [Equivalent](Graph.html#PhilLib.Consequences.fixed)

<a id="origin-phillibconsequenceswelfare_conflict"></a>

### Opposite permissions on an addition menu

[Scope and interpretation](Audit.md#phillibconsequenceswelfare_conflict)

**Earlier basis**  Evaluate both candidate acts with total and average welfare on the same two populations.

**Passage**  [parfit-1984](Bibliography.md#parfit-1984) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Part IV, chapter 17, §§130–131, pp. 385–387, the comparison of A and B.

Parfit uses a larger population with lower welfare per person but higher total welfare to contrast the impersonal average and total principles.

**Assessment**  Lean turns that opposition into disjoint optimal-act sets by exhausting the menu with one life at ten and a two-person total of eleven. It preserves the reversal of rankings. The interpretation as adding one person and the exclusion of other acts are extra choices.

- **adapted** · [`Consequences.welfare_conflict`](../PhilLib/Ethics/Consequences.lean#L120) · [Conflict](Graph.html#PhilLib.Consequences.welfare_conflict)

<a id="origin-phillibdeonticability_iff"></a>

### Feasibility and ideality

[Scope and interpretation](Audit.md#phillibdeonticability_iff)

**Earlier basis**  Section 2, p. 4, principles 1–3 (OiLP, OiAP and OiA).

**Context only**  [berkel-lyon-oic](Bibliography.md#berkel-lyon-oic) · [Work](https://iccl.inf.tu-dresden.de/w/images/8/85/The_Varieties_of_Ought-implies-Can_and_Deontic_STIT_Logic_-_Kees_van_Berkel%2C_Tim_Lyon.pdf) · §2, PDF p. 4, principles 1–3 and the distinctions between OiLP, OiAP and OiA.

**Assessment**  The source separates logical possibility, actual possibility and control. With all predicates allowed, the ideal set itself tests for a common successor. Identifying relations, limiting feasibility to identity, separating the two resulting conditions and excluding a monadic dilemma all depend on these relational encodings.

- **local** · [`Deontic.ability_iff`](../PhilLib/Ethics/Dilemmas.lean#L27) · [Equivalent](Graph.html#PhilLib.Deontic.ability_iff)
- **local** · [`Deontic.single_relation`](../PhilLib/Ethics/Dilemmas.lean#L37) · [Equivalent](Graph.html#PhilLib.Deontic.single_relation)
- **local** · [`Deontic.actual_only`](../PhilLib/Ethics/Dilemmas.lean#L42) · [Equivalent](Graph.html#PhilLib.Deontic.actual_only)
- **local** · [`Deontic.ability_strict`](../PhilLib/Ethics/Dilemmas.lean#L53) · [Strict](Graph.html#PhilLib.Deontic.ability_strict)
- **local** · [`Deontic.chisholm_impossible`](../PhilLib/Ethics/Dilemmas.lean#L63)

<a id="origin-phillibdeonticbox_agglomerates"></a>

### Dilemmas and conjunction

[Scope and interpretation](Audit.md#phillibdeonticbox_agglomerates)

**Earlier basis**  Ought and moral obligation, note 4 on agglomeration and exclusivity, indexed PDF p. 65.

**Passage**  [williams-1981](Bibliography.md#williams-1981) · [Work](https://bibliotecamathom.wordpress.com/wp-content/uploads/2012/10/williams_-_moral_luck.pdf) · [Reading copy](https://kevinjpatton.com/teaching/phil_3050/readings/Bernard%20Williams%20-%20Moral%20Luck.pdf) · Ought and Moral Obligation, p. 119, note 4, agglomeration and exclusivity (indexed reprint).

**Assessment**  Williams explains why ability and agglomeration together matter for excluding conflicting requirements. The trilemma supplies separate witnesses for all pairs, including a code requiring impossible actions. Closure of boxes under conjunction and the exact dead-end characterization are semantic calculations.

- **local** · [`Deontic.box_agglomerates`](../PhilLib/Ethics/Dilemmas.lean#L85)
- **local** · [`Deontic.box_dilemma_iff`](../PhilLib/Ethics/Dilemmas.lean#L91) · [Equivalent](Graph.html#PhilLib.Deontic.box_dilemma_iff)
- **adapted** · [`Deontic.dilemma_trilemma`](../PhilLib/Ethics/Dilemmas.lean#L111) · [Trilemma](Graph.html#PhilLib.Deontic.dilemma_trilemma)

<a id="origin-phillibdeonticcontrol_iff"></a>

### Actualizable and controllable duties

[Scope and interpretation](Audit.md#phillibdeonticcontrol_iff)

**Earlier basis**  Section 2, p. 4, principles 1–3 (OiLP, OiAP and OiA).

**Passage**  [berkel-lyon-oic](Bibliography.md#berkel-lyon-oic) · [Work](https://iccl.inf.tu-dresden.de/w/images/8/85/The_Varieties_of_Ought-implies-Can_and_Deontic_STIT_Logic_-_Kees_van_Berkel%2C_Tim_Lyon.pdf) · §2, PDF p. 4, OiA and OiAP, and §5, PDF p. 16, entailments in the minimal calculus for OiA.

**Assessment**  The implication from ability to actual possibility recovers a direction of the source in a one-step choice model. Testing control on the ideal set and exhibiting a choice that leaves every outcome open depend on the local semantics. No temporal or full STIT correspondence follows.

- **local** · [`Deontic.control_iff`](../PhilLib/Ethics/Control.lean#L30) · [Equivalent](Graph.html#PhilLib.Deontic.control_iff)
- **adapted** · [`Deontic.control_possible`](../PhilLib/Ethics/Control.lean#L40) · [Implies](Graph.html#PhilLib.Deontic.control_possible)
- **local** · [`Deontic.control_strict`](../PhilLib/Ethics/Control.lean#L77) · [Strict](Graph.html#PhilLib.Deontic.control_strict)

<a id="origin-phillibdeonticcontrol_recovery"></a>

### Singleton choices and a monadic impossibility

[Scope and interpretation](Audit.md#phillibdeonticcontrol_recovery)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [berkel-lyon-oic](Bibliography.md#berkel-lyon-oic) · [Work](https://iccl.inf.tu-dresden.de/w/images/8/85/The_Varieties_of_Ought-implies-Can_and_Deontic_STIT_Logic_-_Kees_van_Berkel%2C_Tim_Lyon.pdf) · Section 2, p. 4, principles 2 and 3 and the criticism of actual possibility.

The authors distinguish the possibility of a required outcome from an agent having a way of ensuring it.

**Assessment**  In the one-step reconstruction the global tests agree for every ideal assignment exactly if global seriality entails singleton control of every reachable point. Without seriality both tests fail somewhere. Control also entails the weaker ability premise used in the monadic impossibility argument.

- **local** · [`Deontic.control_recovery`](../PhilLib/Ethics/Control.lean#L48) · [Equivalent](Graph.html#PhilLib.Deontic.control_recovery)
- **local** · [`Deontic.control_chisholm`](../PhilLib/Ethics/Control.lean#L88)

<a id="origin-phillibdeonticdetach_iff"></a>

### Detachment for arbitrary consequents

[Scope and interpretation](Audit.md#phillibdeonticdetach_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Local basis**  Deontic.DetachAt and Best, using Counterfactual.closest.

**Assessment**  The rank is shared between unconditional and restricted optima. Taking the consequent to be the condition itself forces every optimum to satisfy a true condition. This also suffices by restriction. Admitting the singleton of the actual point as a condition forces every global optimum to equal it. The result need not transfer to arbitrary dyadic obligations.

- **local** · [`Deontic.detach_iff`](../PhilLib/Ethics/Reparation.lean#L19) · [Equivalent](Graph.html#PhilLib.Deontic.detach_iff)
- **local** · [`Deontic.unrestricted_iff`](../PhilLib/Ethics/Reparation.lean#L29) · [Equivalent](Graph.html#PhilLib.Deontic.unrestricted_iff)

<a id="origin-phillibdeonticdyadic_tell"></a>

### Repair after failure to go

[Scope and interpretation](Audit.md#phillibdeonticdyadic_tell)

**Earlier basis**  Section 2 and the Chisholm formalization in Figure 2

**Context only**  [ddl-hol](Bibliography.md#ddl-hol) · [Work](https://www.mi.fu-berlin.de/inf/groups/ag-ki/publications/dyadic-deontic-logic/C71.pdf) · §2 and application on PDF p. 13, Chisholm encoding in Figure 2, PDF p. 17.

**Assessment**  The dyadic encoding in the source motivates keeping violation cases separate from ideal cases. Ranked optima supply a different semantics here. Failure of detachment, separation from the monadic package and the two realizability witnesses for the conflict are features of this reconstruction.

- **local** · [`Deontic.dyadic_tell`](../PhilLib/Ethics/Reparation.lean#L39)
- **local** · [`Deontic.scope_separation`](../PhilLib/Ethics/Reparation.lean#L49) · [Separates](Graph.html#PhilLib.Deontic.scope_separation)
- **local** · [`Deontic.reparation_conflict`](../PhilLib/Ethics/Reparation.lean#L58) · [Conflict](Graph.html#PhilLib.Deontic.reparation_conflict)

<a id="origin-phillibdeonticno_ideal"></a>

### Two translations of violated duty

[Scope and interpretation](Audit.md#phillibdeonticno_ideal)

**Earlier basis**  Section on applications, PDF p. 13 and Figure 2 on p. 17.

**Passage**  [ddl-hol](Bibliography.md#ddl-hol) · [Work](https://www.mi.fu-berlin.de/inf/groups/ag-ki/publications/dyadic-deontic-logic/C71.pdf) · Application on PDF p. 13 and Figure 2 on PDF p. 17, Chisholm scenario and dyadic solution.

**Assessment**  The consistency contrast is reconstructed using a serial accessibility relation on one side and minima of natural ranks on the other. The proof locates the missing successor before imposing seriality. The positive witness interprets conditional duties over four worlds, without transferring the paper’s whole dyadic logic.

- **local** · [`Deontic.no_ideal`](../PhilLib/Ethics/Obligation.lean#L24)
- **adapted** · [`Deontic.monadic_inconsistent`](../PhilLib/Ethics/Obligation.lean#L30)
- **adapted** · [`Deontic.Chisholm.dyadic_consistent`](../PhilLib/Ethics/Obligation.lean#L58)

<a id="origin-phillibdistributionaligned_or_swap"></a>

### The identity of the recipient

[Scope and interpretation](Audit.md#phillibdistributionaligned_or_swap)

**Context only**  [atkinson-1970](Bibliography.md#atkinson-1970) · [Work](https://cpi.stanford.edu/_media/pdf/Reference%20Media/Atkinson_1970_Measurement%20and%20Methodology.pdf) · p. 247 and Figure 1, principle of transfers and fixed-mean comparisons.

**Assessment**  Atkinson formulates the transfer principle for distributions. For two named positions the comparison can depend on who ends up ahead. A swap aligns the ranks and anonymity permits it, while the separating preference retains names. Even an uncrossed move to equality contradicts sum indifference.

- **local** · [`Distribution.aligned_or_swap`](../PhilLib/Ethics/Transfers.lean#L28)
- **local** · [`Distribution.anonymous_transfer`](../PhilLib/Ethics/Transfers.lean#L34) · [Equivalent](Graph.html#PhilLib.Distribution.anonymous_transfer)
- **local** · [`Distribution.crossing_strict`](../PhilLib/Ethics/Transfers.lean#L50) · [Strict](Graph.html#PhilLib.Distribution.crossing_strict)
- **local** · [`Distribution.transfer_conflict_without_crossing`](../PhilLib/Ethics/Transfers.lean#L59) · [Conflict](Graph.html#PhilLib.Distribution.transfer_conflict_without_crossing)

<a id="origin-phillibdistributiondiminishing_iff_transfers"></a>

### Diminishing increments

[Scope and interpretation](Audit.md#phillibdistributiondiminishing_iff_transfers)

**Context only**  [parfit-priority-2000](Bibliography.md#parfit-priority-2000) · [Work](https://www.philosophy.rutgers.edu/joomlatools-files/docman-files/3ParfitEqualityorPriority2000.pdf) · p. 101, Priority View as motivation for giving extra weight to gains at lower welfare.

**Assessment**  Parfit motivates giving greater weight to benefits for worse-off people. The integer theorem assumes additive scores, strict growth and bounded unit transfers. Its equivalence and the explicit score schedule with opposite rankings are calculations for this version, with no nontrivial transfer test below two.

- **local** · [`Distribution.diminishing_iff_transfers`](../PhilLib/Ethics/Distribution.lean#L133) · [Equivalent](Graph.html#PhilLib.Distribution.diminishing_iff_transfers)
- **local** · [`Distribution.priority_transfers`](../PhilLib/Ethics/Distribution.lean#L155)
- **local** · [`Distribution.priority_total_reversal`](../PhilLib/Ethics/Distribution.lean#L165) · [Reversal](Graph.html#PhilLib.Distribution.priority_total_reversal)
- **local** · [`Distribution.priority_leximin_reversal`](../PhilLib/Ethics/Distribution.lean#L172) · [Reversal](Graph.html#PhilLib.Distribution.priority_leximin_reversal)

<a id="origin-phillibdistributionfixed_sum"></a>

### What a fixed sum removes

[Scope and interpretation](Audit.md#phillibdistributionfixed_sum)

**Earlier basis**  PhilLib.Distribution.fixed_sum and leximin_total_reversal.

**Context only**  [hammond-1998](Bibliography.md#hammond-1998) · [Work](https://web.stanford.edu/~hammond/icu.pdf) · Interpersonally Comparable Utility, draft PDF p. 13, lexicographic extension of maximin.

Hammond compares the worst-off positions first and uses further positions to break ties under leximin.

**Assessment**  For two people a fixed sum determines the remaining component once the minimum is fixed, removing any tie-breaking power. With variable totals, (4,4) beats (1,10) under leximin and loses by sum. The argument needs these domain restrictions.

- **local** · [`Distribution.fixed_sum`](../PhilLib/Ethics/Distribution.lean#L74) · [Equivalent](Graph.html#PhilLib.Distribution.fixed_sum)
- **local** · [`Distribution.leximin_total_reversal`](../PhilLib/Ethics/Distribution.lean#L85) · [Reversal](Graph.html#PhilLib.Distribution.leximin_total_reversal)

<a id="origin-phillibdistributionleximin_transfer"></a>

### Progressive transfers

[Scope and interpretation](Audit.md#phillibdistributionleximin_transfer)

**Context only**  [atkinson-1970](Bibliography.md#atkinson-1970) · [Work](https://cpi.stanford.edu/_media/pdf/Reference%20Media/Atkinson_1970_Measurement%20and%20Methodology.pdf) · p. 247 and Figure 1, principle of transfers and fixed-mean comparisons.

**Assessment**  At fixed total the minimum improves in the specified transfers. This favors leximin and leaves total welfare unchanged. The strict two-person conflict additionally needs witnesses for both rules and permits rank crossings beyond the usual fixed-rank comparison.

- **local** · [`Distribution.leximin_transfer`](../PhilLib/Ethics/Distribution.lean#L99)
- **local** · [`Distribution.total_indifference`](../PhilLib/Ethics/Distribution.lean#L103)
- **local** · [`Distribution.transfer_conflict`](../PhilLib/Ethics/Distribution.lean#L108) · [Conflict](Graph.html#PhilLib.Distribution.transfer_conflict)

<a id="origin-phillibdistributionpareto_total"></a>

### Individual gains and the worst off

[Scope and interpretation](Audit.md#phillibdistributionpareto_total)

**Earlier basis**  Chapter 22, discussion of Pareto and the lexicographic extension of maximin, PDF p. 13.

**Passage**  [hammond-1998](Bibliography.md#hammond-1998) · [Work](https://web.stanford.edu/~hammond/icu.pdf) · Chapter 22, PDF p. 13, criterion (P*) and the leximin extension of maximin.

**Assessment**  Hammond’s leximin extends maximin to respect Pareto improvement. PhilLib tests the two inclusions on pairs of natural welfare levels and supplies strictness witnesses. The comparison with total welfare and all four combinations for Pareto and maximin are additional results.

- **local** · [`Distribution.pareto_total`](../PhilLib/Ethics/Distribution.lean#L45) · [Strict](Graph.html#PhilLib.Distribution.pareto_total)
- **adapted** · [`Distribution.pareto_leximin`](../PhilLib/Ethics/Distribution.lean#L54) · [Strict](Graph.html#PhilLib.Distribution.pareto_leximin)
- **adapted** · [`Distribution.maximin_leximin`](../PhilLib/Ethics/Distribution.lean#L62) · [Strict](Graph.html#PhilLib.Distribution.maximin_leximin)
- **local** · [`Distribution.pareto_maximin_independent`](../PhilLib/Ethics/Distribution.lean#L68) · [Independent](Graph.html#PhilLib.Distribution.pareto_maximin_independent)

<a id="origin-phillibdoubleeffectcommon"></a>

### Direct agency, causal mediation and a common victim

[Scope and interpretation](Audit.md#phillibdoubleeffectcommon)

**Context only**  [quinn-1989](Bibliography.md#quinn-1989) · [Work](https://pdf.stafforini.com/quinn-1989-actions-intentions-consequencesa.pdf) · pp. 343–344, direct and indirect harmful agency, especially note 16.

**Assessment**  Quinn requires the victim’s involvement to figure in the agent’s purpose. The model indexes both intended use and injury by episode. Projection to victims loses that information unless involvements are unique. The duplicate episode, independence from nonmediation and permission witness test this indexing and a separate four-clause rule.

- **local** · [`DoubleEffect.common`](../PhilLib/Ethics/Involvement.lean#L34) · [Implies](Graph.html#PhilLib.DoubleEffect.common)
- **local** · [`DoubleEffect.unique_involvement`](../PhilLib/Ethics/Involvement.lean#L38) · [Equivalent](Graph.html#PhilLib.DoubleEffect.unique_involvement)
- **local** · [`DoubleEffect.episodes_iff`](../PhilLib/Ethics/Involvement.lean#L55)
- **local** · [`DoubleEffect.common_strict`](../PhilLib/Ethics/Involvement.lean#L59) · [Strict](Graph.html#PhilLib.DoubleEffect.common_strict)
- **local** · [`DoubleEffect.agency_independent`](../PhilLib/Ethics/Involvement.lean#L66) · [Independent](Graph.html#PhilLib.DoubleEffect.agency_independent)
- **local** · [`DoubleEffect.permitted_direct`](../PhilLib/Ethics/Involvement.lean#L80) · [Compatible](Graph.html#PhilLib.DoubleEffect.permitted_direct)

<a id="origin-phillibdoubleeffectmeans_block"></a>

### Harm in the plan or causal route

[Scope and interpretation](Audit.md#phillibdoubleeffectmeans_block)

**Context only**  [quinn-1989](Bibliography.md#quinn-1989) · [Work](https://pdf.stafforini.com/quinn-1989-actions-intentions-consequencesa.pdf) · pp. 343–344, direct and indirect harmful agency.

**Assessment**  The two implications use closure of a plan under adopted means and an extra assumption connecting mediation to adoption. Quinn’s direct agency concerns the purpose served by a person’s involvement. The causal test named Direct in this model checks a distinct feature.

- **local** · [`DoubleEffect.means_block`](../PhilLib/Ethics/DoubleEffect.lean#L33) · [Implies](Graph.html#PhilLib.DoubleEffect.means_block)
- **local** · [`DoubleEffect.mediation_iff`](../PhilLib/Ethics/DoubleEffect.lean#L38) · [Equivalent](Graph.html#PhilLib.DoubleEffect.mediation_iff)

<a id="origin-phillibdoubleeffectproportion_strict"></a>

### Disproportionate side effects

[Scope and interpretation](Audit.md#phillibdoubleeffectproportion_strict)

**Context only**  [aquinas-defense](Bibliography.md#aquinas-defense) · [Work](https://www.newadvent.org/summa/3064.htm) · II–II, question 64, article 7, response on two effects of self-defense and due proportion.

**Assessment**  The self-defense argument places a limit on the force used. The proof adds a separate proportionality input to a four-part test and exhibits a case satisfying its other clauses alone. The entire conjunction is a modeling choice.

- **local** · [`DoubleEffect.proportion_strict`](../PhilLib/Ethics/DoubleEffect.lean#L67) · [Strict](Graph.html#PhilLib.DoubleEffect.proportion_strict)

<a id="origin-phillibdoubleeffectroutes_side"></a>

### Intended means and actual mediation

[Scope and interpretation](Audit.md#phillibdoubleeffectroutes_side)

**Earlier basis**  Expand the two descriptions and apply closure under intended means.

**Context only**  [quinn-1989](Bibliography.md#quinn-1989) · [Work](https://pdf.stafforini.com/quinn-1989-actions-intentions-consequencesa.pdf) · Pp. 343–344, intended involvement and its contribution to harm.

Quinn distinguishes using a victim's involvement for a purpose from requiring the injury itself to serve that purpose.

**Assessment**  The Boolean routes test adoption of the harm in the means closure and its actual causal mediation of a benefit. Their four combinations permit errors in planning. Neither predicate represents the further link from strategic involvement to injury.

- **local** · [`DoubleEffect.routes_side`](../PhilLib/Ethics/DoubleEffect.lean#L51)
- **local** · [`DoubleEffect.independent`](../PhilLib/Ethics/DoubleEffect.lean#L57) · [Independent](Graph.html#PhilLib.DoubleEffect.independent)

<a id="origin-phillibpopulationaverage_uniform"></a>

### Uniform low-welfare populations

[Scope and interpretation](Audit.md#phillibpopulationaverage_uniform)

**Passage**  [parfit-1984](Bibliography.md#parfit-1984) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Chapter 17, §131, p. 388, the Repugnant Conclusion.

**Assessment**  Parfit’s large low-welfare alternative becomes an explicit population of size Hn + 1 at level one, for any positive n and high level H above one. The proof derives opposite total and average rankings. Cancellation for the mean is an auxiliary calculation.

- **local** · [`Population.average_uniform`](../PhilLib/Ethics/Population.lean#L134)
- **adapted** · [`Population.uniform_reversal`](../PhilLib/Ethics/Population.lean#L142)

<a id="origin-phillibpopulationcritical_total_reversal_iff"></a>

### The boundary of a positive critical charge

[Scope and interpretation](Audit.md#phillibpopulationcritical_total_reversal_iff)

**Local basis**  Population.zero_critical, larger_critical_total and aggregate pairs of sizes one and three.

**Assessment**  The zero coefficient removes both gaps by identity of the comparisons. The two-unit size difference makes a single unit of aggregate improvement fall below the charge even at the smallest positive level.

- **local** · [`Population.critical_total_reversal_iff`](../PhilLib/Ethics/Population.lean#L166)
- **local** · [`Population.larger_critical_total_iff`](../PhilLib/Ethics/Population.lean#L178)

<a id="origin-phillibpopulationfixed_average"></a>

### Fixed population size

[Scope and interpretation](Audit.md#phillibpopulationfixed_average)

**Earlier basis**  Section 2.2, critical-level generalized utilitarianism, linked PDF p. 18.

**Passage**  [duclos-2015](Bibliography.md#duclos-2015) · [Work](https://www.cirano.qc.ca/files/publications/2015s-12.pdf) · §2.2, equation (3) and discussion of the identity transformation and zero transformed level, PDF pp. 18–19.

**Assessment**  The text explicitly recovers the total rule when the transformed critical level is zero. The linear scale in Lean gives that very zero-penalty case. The fixed-size comparisons separately cancel either a common positive divisor or the common penalty.

- **local** · [`Population.fixed_average`](../PhilLib/Ethics/Population.lean#L42) · [Equivalent](Graph.html#PhilLib.Population.fixed_average)
- **local** · [`Population.fixed_critical`](../PhilLib/Ethics/Population.lean#L50) · [Equivalent](Graph.html#PhilLib.Population.fixed_critical)
- **attested** · [`Population.zero_critical`](../PhilLib/Ethics/Population.lean#L58) · [Equivalent](Graph.html#PhilLib.Population.zero_critical)

<a id="origin-phillibpopulationlarger_critical_total"></a>

### Reversals under growth

[Scope and interpretation](Audit.md#phillibpopulationlarger_critical_total)

**Earlier basis**  Part IV, chapter 17, §§130–131 on total and average principles.

**Passage**  [parfit-1984](Bibliography.md#parfit-1984) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Part IV, chapter 17, §§130–131 on the two principles, and chapter 19, §142, pp. 419–420, Mere Addition. For the additional critical-level background see Duclos and Housseini, §2.2, equation (3).

[Further context · duclos-2015](Bibliography.md#duclos-2015)

**Assessment**  Parfit’s mere addition lowering the average while raising the total is instantiated by a discrete pair. The other three comparisons involve the separate linear critical-level model. They distinguish a one-life change with a welfare amount below the critical level from an arbitrary change in size and total.

- **local** · [`Population.larger_critical_total`](../PhilLib/Ethics/Population.lean#L97) · [Strict](Graph.html#PhilLib.Population.larger_critical_total)
- **adapted** · [`Population.mere_addition_reversal`](../PhilLib/Ethics/Population.lean#L112) · [Reversal](Graph.html#PhilLib.Population.mere_addition_reversal)
- **local** · [`Population.critical_total_reversal`](../PhilLib/Ethics/Population.lean#L119) · [Reversal](Graph.html#PhilLib.Population.critical_total_reversal)
- **local** · [`Population.critical_average_reversal`](../PhilLib/Ethics/Population.lean#L124) · [Reversal](Graph.html#PhilLib.Population.critical_average_reversal)

<a id="origin-phillibpopulationtotal_addition"></a>

### The value of an added life

[Scope and interpretation](Audit.md#phillibpopulationtotal_addition)

**Earlier basis**  Chapter 17, §130, impersonal average and total principles as motivation.

**Passage**  [parfit-1984](Bibliography.md#parfit-1984) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Part IV, chapter 17, §130, p. 386, Impersonal Average and Total Principles, and chapter 19, §142, pp. 419–420. For the additional critical-level background see Duclos and Housseini, §2.2, equation (3).

[Further context · duclos-2015](Bibliography.md#duclos-2015)

**Assessment**  Gains in total and mean welfare specialize the two principles to a single increase in population. The converse-direction decline test and both critical-level cutoffs use the library’s arithmetic update. Tracking the old sum leaves distributions among existing people unspecified.

- **adapted** · [`Population.total_addition`](../PhilLib/Ethics/Population.lean#L68)
- **adapted** · [`Population.average_addition`](../PhilLib/Ethics/Population.lean#L72)
- **local** · [`Population.average_decline`](../PhilLib/Ethics/Population.lean#L78)
- **local** · [`Population.critical_addition`](../PhilLib/Ethics/Population.lean#L84)
- **local** · [`Population.critical_decline`](../PhilLib/Ethics/Population.lean#L90)

<a id="origin-phillibpopulationtwo_average"></a>

### The two-person restriction

[Scope and interpretation](Audit.md#phillibpopulationtwo_average)

**Earlier basis**  PhilLib.Population.ofTwo, two_average and critical_leximin_reversal.

**Context only**  [duclos-2015](Bibliography.md#duclos-2015) · [Work](https://www.cirano.qc.ca/files/publications/2015s-12.pdf) · §2.2, pp. 14–15, equation (3) and its identity transformation.

Duclos and Housseini evaluate a population by summing transformed welfare net of a common transformed critical level. The identity transformation gives ordinary critical-level aggregation.

**Assessment**  Mapping allocations to their sum and size two makes average and total comparisons coincide. Subtracting the same two critical allowances on either side preserves the total preference for (1, 10) over (4, 4), opposite to leximin. The reversal reuses a distribution witness and concerns equal sizes only.

- **local** · [`Population.two_average`](../PhilLib/Ethics/Population.lean#L154) · [Equivalent](Graph.html#PhilLib.Population.two_average)
- **local** · [`Population.critical_leximin_reversal`](../PhilLib/Ethics/Population.lean#L160) · [Reversal](Graph.html#PhilLib.Population.critical_leximin_reversal)

<a id="origin-phillibsocialchoicecondorcetindividual_orders"></a>

### Condorcet witness

[Scope and interpretation](Audit.md#phillibsocialchoicecondorcetindividual_orders)

**Earlier basis**  Opening profile of three people and three alternatives, pp. 328–329.

**Passage**  [arrow-1950](Bibliography.md#arrow-1950) · [Work](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Pp. 328–329, opening voting paradox, especially the three rankings and majority comparisons on p. 329.

**Assessment**  Arrow lists the three strict ballots, the three majority comparisons and the resulting transitivity failure. Lean verifies the numerical encodings separately. Testing every candidate for victory and excluding every strict extension of the cycle are further consequences.

- **local** · [`SocialChoice.Condorcet.individual_orders`](../PhilLib/Ethics/SocialChoice.lean#L134)
- **attested** · [`SocialChoice.Condorcet.cycle`](../PhilLib/Ethics/SocialChoice.lean#L145)
- **attested** · [`SocialChoice.Condorcet.not_transitive`](../PhilLib/Ethics/SocialChoice.lean#L150)
- **local** · [`SocialChoice.Condorcet.no_winner`](../PhilLib/Ethics/SocialChoice.lean#L158)
- **local** · [`SocialChoice.Condorcet.no_strict_extension`](../PhilLib/Ethics/SocialChoice.lean#L168)

<a id="origin-phillibsocialchoicepreferenceasym_of_irrefl_trans"></a>

### Partial comparisons and restrictions of a ranking

[Scope and interpretation](Audit.md#phillibsocialchoicepreferenceasym_of_irrefl_trans)

**Local basis**  PhilLib.Ethics.SocialChoice definitions and proofs, beginning with PhilLib.SocialChoice.Preference.asym_of_irrefl_trans.

**Assessment**  Apply transitivity to opposed comparisons and then transport the three ranking laws, using injectivity only to distinguish images.

- **local** · [`SocialChoice.Preference.asym_of_irrefl_trans`](../PhilLib/Ethics/SocialChoice.lean#L20)
- **local** · [`SocialChoice.StrictRanking.reverse_iff`](../PhilLib/Ethics/SocialChoice.lean#L54)
- **local** · [`SocialChoice.StrictRanking.pullback`](../PhilLib/Ethics/SocialChoice.lean#L60)

<a id="origin-phillibsocialchoicepreferenceundefeated_on_iff"></a>

### Local scores and undefeated alternatives

[Scope and interpretation](Audit.md#phillibsocialchoicepreferenceundefeated_on_iff)

**Local basis**  PhilLib.Ethics.SocialChoice definitions and proofs, beginning with PhilLib.SocialChoice.Preference.undefeated_on_iff.

**Assessment**  Convert each possible challenge into a strict inequality and use the natural number order to characterize its negation.

- **local** · [`SocialChoice.Preference.undefeated_on_iff`](../PhilLib/Ethics/SocialChoice.lean#L27)
- **local** · [`SocialChoice.Preference.undefeated_iff`](../PhilLib/Ethics/SocialChoice.lean#L34)

<a id="origin-phillibsocialchoicesenrightsscopedissent_safe"></a>

### Local safety and global coherence

[Scope and interpretation](Audit.md#phillibsocialchoicesenrightsscopedissent_safe)

**Earlier basis**  PhilLib.SocialChoice.Sen.RightsScope.dissent, safety_not_coherent and independent_conditions.

**Context only**  [sen-1970](Bibliography.md#sen-1970) · [Work](https://doi.org/10.1086/259614) · [Reading copy](https://www.csc2.ncsu.edu/faculty/mpsingh/local/Social/f24/wrap/readings/Amartya-Sen-Paretian-liberal-1970.pdf) · §§II–III, pp. 154–155, Theorem II and the book example.

Sen shows how personal decisiveness on two pairs and unanimous preference on a third can create a cycle on the unrestricted domain.

**Assessment**  PhilLib adds a cross-profile independence test. Opposite ballots block unanimity and hence give safe profiles. Two such profiles agree on the remaining pair but force opposite strict rankings through the third option, defeating a single independent rule. An unsafe singleton, the safe domain, a compatible subdomain and the full domain separate safety from coherence in all four directions.

- **local** · [`SocialChoice.Sen.RightsScope.dissent_safe`](../PhilLib/Ethics/RightsScope.lean#L337)
- **local** · [`SocialChoice.Sen.RightsScope.safety_not_coherent`](../PhilLib/Ethics/RightsScope.lean#L342)
- **local** · [`SocialChoice.Sen.RightsScope.strict_iia_conflict`](../PhilLib/Ethics/RightsScope.lean#L353) · [Conflict](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_iia_conflict)
- **local** · [`SocialChoice.Sen.RightsScope.independent_conditions`](../PhilLib/Ethics/RightsScope.lean#L390) · [Independent](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.independent_conditions)

<a id="origin-phillibsocialchoicesenrightsscopeleast_relation"></a>

### What the demands fix

[Scope and interpretation](Audit.md#phillibsocialchoicesenrightsscopeleast_relation)

**Context only**  [sen-1970](Bibliography.md#sen-1970) · [Work](https://doi.org/10.1086/259614) · [Reading copy](https://www.csc2.ncsu.edu/faculty/mpsingh/local/Social/f24/wrap/readings/Amartya-Sen-Paretian-liberal-1970.pdf) · §II, pp. 153–154, conditions P and L*, and §III, p. 155, allocation of the protected pairs.

**Assessment**  With Sen’s two protected pairs fixed, the demanded victories are precisely those supplied by unanimity or the relevant individual. Collecting them defines the least admissible edge set. Asymmetry of this minimum imposes no restriction on additions by arbitrary larger relations.

- **local** · [`SocialChoice.Sen.RightsScope.least_relation`](../PhilLib/Ethics/RightsScope.lean#L63) · [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.least_relation)
- **local** · [`SocialChoice.Sen.RightsScope.required_asymmetric`](../PhilLib/Ethics/RightsScope.lean#L123)

<a id="origin-phillibsocialchoicesenrightsscoperanking_viable"></a>

### Three output criteria

[Scope and interpretation](Audit.md#phillibsocialchoicesenrightsscoperanking_viable)

**Context only**  [sen-1970](Bibliography.md#sen-1970) · [Work](https://doi.org/10.1086/259614) · [Reading copy](https://www.csc2.ncsu.edu/faculty/mpsingh/local/Social/f24/wrap/readings/Amartya-Sen-Paretian-liberal-1970.pdf) · §II, pp. 152–153, Definitions 1–3 and the choice requirement.

**Assessment**  Sen’s menu condition motivates asking for an undominated option under a strict relation. The library uses the absence of reverse strict edges to interpret weak preference. Both strict inclusions and the witnesses distinguishing ranking, viability and asymmetry depend on this output convention.

- **local** · [`SocialChoice.Sen.RightsScope.ranking_viable`](../PhilLib/Ethics/RightsScope.lean#L80) · [Strict](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.ranking_viable)
- **local** · [`SocialChoice.Sen.RightsScope.viable_asymmetric`](../PhilLib/Ethics/RightsScope.lean#L106) · [Strict](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.viable_asymmetric)

<a id="origin-phillibsocialchoicesenrightsscoperequired_iia"></a>

### A common strict rule across profiles

[Scope and interpretation](Audit.md#phillibsocialchoicesenrightsscoperequired_iia)

**Earlier basis**  Condition 3 and the explanation of independence for a pair, linked PDF p. 11.

**Context only**  [arrow-1950](Bibliography.md#arrow-1950) · [Work](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Condition 3 and its pairwise interpretation, pp. 337–338 (PDF pp. 10–11).

**Assessment**  Arrow fixes the individual comparisons on a pair. The library groups strict profiles by one directional report and derives the reverse reports from strictness. A uniform completion and a necessary coherence constraint yield an exact domain test in the added two-rights model.

- **local** · [`SocialChoice.Sen.RightsScope.required_iia`](../PhilLib/Ethics/RightsScope.lean#L249)
- **local** · [`SocialChoice.Sen.RightsScope.same_votes_flip`](../PhilLib/Ethics/RightsScope.lean#L256)
- **local** · [`SocialChoice.Sen.RightsScope.complete_iia`](../PhilLib/Ethics/RightsScope.lean#L265)
- **local** · [`SocialChoice.Sen.RightsScope.complete_acceptable`](../PhilLib/Ethics/RightsScope.lean#L194)
- **local** · [`SocialChoice.Sen.RightsScope.coherence_necessary`](../PhilLib/Ethics/RightsScope.lean#L281) · [Implies](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.coherence_necessary)
- **local** · [`SocialChoice.Sen.RightsScope.strict_domains`](../PhilLib/Ethics/RightsScope.lean#L289) · [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_domains)

<a id="origin-phillibsocialchoicesenrightsscoperequired_viable"></a>

### Domain expansion through weaker output tests

[Scope and interpretation](Audit.md#phillibsocialchoicesenrightsscoperequired_viable)

**Context only**  [sen-1970](Bibliography.md#sen-1970) · [Work](https://doi.org/10.1086/259614) · [Reading copy](https://www.csc2.ncsu.edu/faculty/mpsingh/local/Social/f24/wrap/readings/Amartya-Sen-Paretian-liberal-1970.pdf) · §IV, p. 156, discussion of weakening transitivity and omitting independence.

**Assessment**  Sen questions stronger ordering requirements and explicitly dispenses with independence in his impossibility result. PhilLib reinstates pairwise independence for a different existence question. Returning demanded edges on safe domains and varying completeness gives the two domain equivalences and their strict separations.

- **local** · [`SocialChoice.Sen.RightsScope.required_viable`](../PhilLib/Ethics/RightsScope.lean#L302) · [Implies](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.required_viable)
- **local** · [`SocialChoice.Sen.RightsScope.viable_domains`](../PhilLib/Ethics/RightsScope.lean#L311) · [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.viable_domains)
- **local** · [`SocialChoice.Sen.RightsScope.unrestricted_rules`](../PhilLib/Ethics/RightsScope.lean#L322) · [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.unrestricted_rules)
- **local** · [`SocialChoice.Sen.RightsScope.strict_viable_domains`](../PhilLib/Ethics/RightsScope.lean#L359) · [Strict](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_viable_domains)
- **local** · [`SocialChoice.Sen.RightsScope.viable_asymmetric_domains`](../PhilLib/Ethics/RightsScope.lean#L381) · [Strict](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.viable_asymmetric_domains)

<a id="origin-phillibsocialchoicesenrightsscopetrilemma_iff"></a>

### A trilemma after excluding unsafe profiles

[Scope and interpretation](Audit.md#phillibsocialchoicesenrightsscopetrilemma_iff)

**Context only**  [sen-1970](Bibliography.md#sen-1970) · [Work](https://doi.org/10.1086/259614) · [Reading copy](https://www.csc2.ncsu.edu/faculty/mpsingh/local/Social/f24/wrap/readings/Amartya-Sen-Paretian-liberal-1970.pdf) · §II, p. 154, Theorem II, and §IV, p. 156, explicit omission of independence from that result.

**Assessment**  The original impossibility can arise at one profile. Here safety removes that obstacle, unanimity stays fixed and independence links several profiles. Failure of coherence characterizes the new trilemma, whose deletion tests treat the two personal rights as a single commitment.

- **local** · [`SocialChoice.Sen.RightsScope.trilemma_iff`](../PhilLib/Ethics/RightsScope.lean#L416)
- **local** · [`SocialChoice.Sen.RightsScope.safe_trilemma`](../PhilLib/Ethics/RightsScope.lean#L440) · [Trilemma](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.safe_trilemma)
- **local** · [`SocialChoice.Sen.RightsScope.safe_minimal`](../PhilLib/Ethics/RightsScope.lean#L447) · [MinimalConflict](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.safe_minimal)

<a id="origin-phillibsocialchoicesenrightsscopeviable_safe"></a>

### A profile at a time

[Scope and interpretation](Audit.md#phillibsocialchoicesenrightsscopeviable_safe)

**Earlier basis**  §III, p. 155, impossibility at the stated book profile.

**Passage**  [sen-1970](Bibliography.md#sen-1970) · [Work](https://doi.org/10.1086/259614) · [Reading copy](https://www.csc2.ncsu.edu/faculty/mpsingh/local/Social/f24/wrap/readings/Amartya-Sen-Paretian-liberal-1970.pdf) · §III, p. 155, Prude and Lewd rankings and the three forced social choices, indexed text.

**Assessment**  Sen’s book rankings give the exact opposing chain encoded by the final witness, with the two people listed in reverse order. The initial necessity argument generalizes the cycle obstruction to either chain. Completing the unrestricted pair on every safe profile supplies the converse and equivalence of the two existence tests.

- **adapted** · [`SocialChoice.Sen.RightsScope.viable_safe`](../PhilLib/Ethics/RightsScope.lean#L130) · [Implies](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.viable_safe)
- **local** · [`SocialChoice.Sen.RightsScope.table_ranking`](../PhilLib/Ethics/RightsScope.lean#L176)
- **local** · [`SocialChoice.Sen.RightsScope.local_completion`](../PhilLib/Ethics/RightsScope.lean#L220)
- **local** · [`SocialChoice.Sen.RightsScope.strict_feasibility`](../PhilLib/Ethics/RightsScope.lean#L232) · [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_feasibility)
- **local** · [`SocialChoice.Sen.RightsScope.viable_feasibility`](../PhilLib/Ethics/RightsScope.lean#L241) · [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.viable_feasibility)
- **attested** · [`SocialChoice.Sen.RightsScope.book_unsafe`](../PhilLib/Ethics/RightsScope.lean#L374)

<a id="origin-phillibsocialchoicesensame_constraints"></a>

### Rights and a majority cycle

[Scope and interpretation](Audit.md#phillibsocialchoicesensame_constraints)

**Earlier basis**  §III, p. 155, the book example.

**Passage**  [sen-1970](Bibliography.md#sen-1970) · [Work](https://doi.org/10.1086/259614) · [Reading copy](https://www.csc2.ncsu.edu/faculty/mpsingh/local/Social/f24/wrap/readings/Amartya-Sen-Paretian-liberal-1970.pdf) · §III, p. 155, book example, especially the decisions between x and z, y and z, and x and y.

**Assessment**  The three forced victories in Sen’s two-person example are compared with an independent three-person majority construction. The trilemma adds witnesses after deleting each demand. The binary conflict instead combines the rights and tests joint exclusion and separate realizability against unanimity.

- **local** · [`SocialChoice.Sen.same_constraints`](../PhilLib/Ethics/LiberalParadox.lean#L39) · [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.same_constraints)
- **adapted** · [`SocialChoice.Sen.liberal_paradox`](../PhilLib/Ethics/LiberalParadox.lean#L59) · [Trilemma](Graph.html#PhilLib.SocialChoice.Sen.liberal_paradox)
- **adapted** · [`SocialChoice.Sen.rights_conflict`](../PhilLib/Ethics/LiberalParadox.lean#L71) · [Conflict](Graph.html#PhilLib.SocialChoice.Sen.rights_conflict)

<a id="origin-phillibsocialchoicestrictrankingasym"></a>

### Three-person majority

[Scope and interpretation](Audit.md#phillibsocialchoicestrictrankingasym)

**Context only**  [arrow-1950](Bibliography.md#arrow-1950) · [Work](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Opening example of the voting paradox, pp. 328–329.

**Assessment**  Arrow’s profile motivates the calculations. The library verifies asymmetry of strict rankings and construction from injective numerical ranks. Its majority operator then yields unanimity, a conditional pivotal vote and asymmetry for any three strict ballots, without a fixed dictator.

- **local** · [`SocialChoice.StrictRanking.asym`](../PhilLib/Ethics/SocialChoice.lean#L48)
- **local** · [`SocialChoice.strictRanking_byRank`](../PhilLib/Ethics/SocialChoice.lean#L70)
- **local** · [`SocialChoice.majority_of_unanimous`](../PhilLib/Ethics/SocialChoice.lean#L82)
- **local** · [`SocialChoice.majority_iff_second`](../PhilLib/Ethics/SocialChoice.lean#L87)
- **local** · [`SocialChoice.majority_asym`](../PhilLib/Ethics/SocialChoice.lean#L92)

<a id="origin-phillibuniversallawborrowing_conflict_iff"></a>

### A variable ranking for borrowing

[Scope and interpretation](Audit.md#phillibuniversallawborrowing_conflict_iff)

**Local basis**  borrowing, Viable and Consequences.Best.

**Assessment**  A tie or a lower score for deception leaves the honest policy in both sets. Strict advantage selects only the self-defeating policy.

- **local** · [`UniversalLaw.borrowing_conflict_iff`](../PhilLib/Ethics/UniversalLaw.lean#L74)

<a id="origin-phillibuniversallawviable_iff"></a>

### A practice presupposed by a deceptive maxim

[Scope and interpretation](Audit.md#phillibuniversallawviable_iff)

**Earlier basis**  Groundwork II, second universalization example, pp. 24–25 of the Bennett adaptation.

**Passage**  [kant-1785](Bibliography.md#kant-1785) · [Work](https://www.earlymoderntexts.com/assets/pdfs/kant1785_chapter2.pdf) · Groundwork II, second universalization example, Bennett adaptation pp. 24–25 (PDF pp. 12–13).

**Assessment**  Kant’s false promise loses its efficacy under universal adoption. In the two-person example everyone needs funds, leaving no trusted nonadopter. The exact threshold assumes at least one borrower and sufficiency of a single nonadopter. The general equivalence restricts the test to maxims that work in isolation.

- **local** · [`UniversalLaw.viable_iff`](../PhilLib/Ethics/UniversalLaw.lean#L30) · [Equivalent](Graph.html#PhilLib.UniversalLaw.viable_iff)
- **local** · [`UniversalLaw.trust_iff`](../PhilLib/Ethics/UniversalLaw.lean#L44) · [Equivalent](Graph.html#PhilLib.UniversalLaw.trust_iff)
- **adapted** · [`UniversalLaw.deception`](../PhilLib/Ethics/UniversalLaw.lean#L52)

<a id="origin-phillibuniversallawwelfare_conflict"></a>

### Private success and welfare maximization

[Scope and interpretation](Audit.md#phillibuniversallawwelfare_conflict)

**Earlier basis**  Compare the two policies in the borrowing menu with private act scores two and one.

**Context only**  [kant-1785](Bibliography.md#kant-1785) · [Work](https://www.earlymoderntexts.com/assets/pdfs/kant1785_chapter2.pdf) · Groundwork II, second example after the universal law formula, Ak. 4:422, Bennett chapter PDF p. 13.

Kant considers a false promise to obtain a loan. Universal adoption in the circumstances of need would destroy credibility and frustrate the purpose of the promise.

**Assessment**  PhilLib assumes all borrowers need funds, trust requires a nonadopter and the alternative always succeeds. Giving deception score two and the alternative score one then makes maximization conflict with viability. Kant supplies the self-defeat argument. The numerical ordering and the resulting two-act conflict are local.

- **local** · [`UniversalLaw.welfare_conflict`](../PhilLib/Ethics/UniversalLaw.lean#L61) · [Conflict](Graph.html#PhilLib.UniversalLaw.welfare_conflict)

<a id="origins-foundations"></a>

## Foundations

[Coverage and exact agreement on comparisons](Derivations.md#origin-phillibcomparisoncoversregionsof_surjective) · [Restricting deletion witnesses](Derivations.md#origin-phillibcomparisonminimalconflictpullback_iff) · [A fixed failure and the uniform demand](Derivations.md#origin-phillibcomparisonall_separations_iff) · [The exact information in a comparison](Derivations.md#origin-phillibcomparisonmatrix_iff) · [Representation of a pair of verdicts](Derivations.md#origin-phillibcomparisonmatrix_transfer) · [A representative for each required region](Derivations.md#origin-phillibcomparisonseparation_iff_hits) · [Transporting indistinguishable pairs](Derivations.md#origin-phillibcomparisontransfer_pair) · [Comparisons across aligned interpretations](Derivations.md#origin-phillibsemanticsalignmentcompare) · [Two projections of a comparison](Derivations.md#origin-phillibsemanticsalignmentforward_iff) · [Shared intermediate descriptions](Derivations.md#origin-phillibsemanticsalignmentjoin_forward) · [Recoverability and uniqueness](Derivations.md#origin-phillibsemanticsalignmentrepresentable_iff) · [Proof versus consequence](Derivations.md#origin-phillibsemanticssoundrefute) · [Conservativity without expansion of each model](Derivations.md#origin-phillibsemanticstranslationconservative_iff) · [Conservative translations](Derivations.md#origin-phillibsemanticstranslationconservative_of_expansions) · [Translations and reducts](Derivations.md#origin-phillibsemanticstranslationmodels_image) · [Witnesses and consequences](Derivations.md#origin-phillibsemanticstranslationrelative_satisfiability) · [Semantic consequence](Derivations.md#origin-phillibsemanticspremise) · [Structural rules and vacuity](Derivations.md#origin-phillibsemanticsweaken)

<a id="origin-phillibcomparisoncoversregionsof_surjective"></a>

### Coverage and exact agreement on comparisons

[Scope and interpretation](Audit.md#phillibcomparisoncoversregionsof_surjective)

**Local basis**  PhilLib.Foundations.Regions definitions and proofs, beginning with PhilLib.Comparison.CoversRegions.of_surjective.

**Assessment**  Use the cell constraints for each label. Recover reverse separation from incomparability if forward separation holds, and otherwise from failure of equivalence.

- **local** · [`Comparison.CoversRegions.of_surjective`](../PhilLib/Foundations/Regions.lean#L163)
- **local** · [`Comparison.CoversRegions.compare`](../PhilLib/Foundations/Regions.lean#L201)
- **local** · [`Comparison.matrix_agreement_iff`](../PhilLib/Foundations/Regions.lean#L172)

<a id="origin-phillibcomparisonminimalconflictpullback_iff"></a>

### Restricting deletion witnesses

[Scope and interpretation](Audit.md#phillibcomparisonminimalconflictpullback_iff)

**Local basis**  PhilLib.Foundations.WitnessTransfer definitions and proofs, beginning with PhilLib.Comparison.MinimalConflict.pullback_iff.

**Assessment**  Reindex impossibility or sufficiency, and read the remaining obligations as hits. In a minimal conflict the background and impossibility rule out an empty index.

- **local** · [`Comparison.MinimalConflict.pullback_iff`](../PhilLib/Foundations/WitnessTransfer.lean#L92)
- **local** · [`Comparison.MinimalSufficient.pullback_iff`](../PhilLib/Foundations/WitnessTransfer.lean#L105)

<a id="origin-phillibcomparisonall_separations_iff"></a>

### A fixed failure and the uniform demand

[Scope and interpretation](Audit.md#phillibcomparisonall_separations_iff)

**Local basis**  Comparison.all_separations_iff and transfer_at.

**Assessment**  The uniform criterion uses arbitrary semantic predicates. The pointwise translation is a sufficient rule for two specified models.

- **local** · [`Comparison.all_separations_iff`](../PhilLib/Foundations/WitnessTransfer.lean#L48)
- **local** · [`Comparison.transfer_at`](../PhilLib/Foundations/WitnessTransfer.lean#L60)

<a id="origin-phillibcomparisonmatrix_iff"></a>

### The exact information in a comparison

[Scope and interpretation](Audit.md#phillibcomparisonmatrix_iff)

**Local basis**  PhilLib.Foundations.Regions definitions and proofs, beginning with PhilLib.Comparison.matrix_iff.

**Assessment**  Unfold the eight comparisons. Use the subtype of requested regions as the witnessing model class.

- **local** · [`Comparison.matrix_iff`](../PhilLib/Foundations/Regions.lean#L83)
- **local** · [`Comparison.realize_regions`](../PhilLib/Foundations/Regions.lean#L101)
- **local** · [`Comparison.matrix_sharp`](../PhilLib/Foundations/Regions.lean#L114)

<a id="origin-phillibcomparisonmatrix_transfer"></a>

### Representation of a pair of verdicts

[Scope and interpretation](Audit.md#phillibcomparisonmatrix_transfer)

**Local basis**  PhilLib.Foundations.Regions definitions and proofs, beginning with PhilLib.Comparison.matrix_transfer.

**Assessment**  Reindex the two tests, locate one representative per occupied region and use the matrix characterization in both directions.

- **local** · [`Comparison.matrix_transfer`](../PhilLib/Foundations/Regions.lean#L131)
- **local** · [`Comparison.region_coverage`](../PhilLib/Foundations/Regions.lean#L140)

<a id="origin-phillibcomparisonseparation_iff_hits"></a>

### A representative for each required region

[Scope and interpretation](Audit.md#phillibcomparisonseparation_iff_hits)

**Local basis**  Comparison.Hits and pullback along a map of carriers.

**Assessment**  The negative part of each comparison descends by restriction. The separation statement unfolds the definition. The other criteria specify the exact existential obligations under the stated global assumptions.

- **local** · [`Comparison.separation_iff_hits`](../PhilLib/Foundations/WitnessTransfer.lean#L23)
- **local** · [`Comparison.strict_iff_hits`](../PhilLib/Foundations/WitnessTransfer.lean#L28)
- **local** · [`Comparison.conflict_iff_hits`](../PhilLib/Foundations/WitnessTransfer.lean#L33)
- **local** · [`Comparison.trilemma_iff_hits`](../PhilLib/Foundations/WitnessTransfer.lean#L40)

<a id="origin-phillibcomparisontransfer_pair"></a>

### Transporting indistinguishable pairs

[Scope and interpretation](Audit.md#phillibcomparisontransfer_pair)

**Local basis**  Determines.refute and composition of observation and target maps.

**Assessment**  The pointwise result transports one failure. The global proof factors a hypothetical recovery back to the source.

- **local** · [`Comparison.transfer_pair`](../PhilLib/Foundations/WitnessTransfer.lean#L66)
- **local** · [`Comparison.transfer_failure`](../PhilLib/Foundations/WitnessTransfer.lean#L77)

<a id="origin-phillibsemanticsalignmentcompare"></a>

### Comparisons across aligned interpretations

[Scope and interpretation](Audit.md#phillibsemanticsalignmentcompare)

**Local basis**  PhilLib.Foundations.Alignment definitions and proofs, beginning with PhilLib.Semantics.Alignment.compare.

**Assessment**  Reindex the two predicates along each projection and identify the resulting tests pointwise. For translations the target projection is the identity.

- **local** · [`Semantics.Alignment.compare`](../PhilLib/Foundations/Alignment.lean#L117)
- **local** · [`Semantics.Alignment.translated_claim`](../PhilLib/Foundations/Alignment.lean#L128)

<a id="origin-phillibsemanticsalignmentforward_iff"></a>

### Two projections of a comparison

[Scope and interpretation](Audit.md#phillibsemanticsalignmentforward_iff)

**Local basis**  PhilLib.Foundations.Alignment definitions and proofs, beginning with PhilLib.Semantics.Alignment.forward_iff.

**Assessment**  Project a matching point in each direction. A right point outside the image satisfies the universal bound vacuously and fails the existential one.

- **local** · [`Semantics.Alignment.forward_iff`](../PhilLib/Foundations/Alignment.lean#L32)
- **local** · [`Semantics.Alignment.agreement_iff`](../PhilLib/Foundations/Alignment.lean#L40)
- **local** · [`Semantics.Alignment.conflict_iff`](../PhilLib/Foundations/Alignment.lean#L80)

<a id="origin-phillibsemanticsalignmentjoin_forward"></a>

### Shared intermediate descriptions

[Scope and interpretation](Audit.md#phillibsemanticsalignmentjoin_forward)

**Local basis**  PhilLib.Foundations.Alignment definitions and proofs, beginning with PhilLib.Semantics.Alignment.join_forward.

**Assessment**  Use equality at the shared description to chain implications. For the direct image theory the satisfaction law supplies pointwise agreement.

- **local** · [`Semantics.Alignment.join_forward`](../PhilLib/Foundations/Alignment.lean#L97)
- **local** · [`Semantics.Alignment.translated_iff`](../PhilLib/Foundations/Alignment.lean#L108)

<a id="origin-phillibsemanticsalignmentrepresentable_iff"></a>

### Recoverability and uniqueness

[Scope and interpretation](Audit.md#phillibsemanticsalignmentrepresentable_iff)

**Local basis**  PhilLib.Foundations.Alignment definitions and proofs, beginning with PhilLib.Semantics.Alignment.representable_iff.

**Assessment**  Given representability, uniqueness of the extension on the whole right type also requires coverage. Changing the verdict at a missing point establishes necessity.

- **local** · [`Semantics.Alignment.representable_iff`](../PhilLib/Foundations/Alignment.lean#L51)
- **local** · [`Semantics.Alignment.unique_iff`](../PhilLib/Foundations/Alignment.lean#L58)

<a id="origin-phillibsemanticssoundrefute"></a>

### Proof versus consequence

[Scope and interpretation](Audit.md#phillibsemanticssoundrefute)

**Earlier basis**  Foundations.Semantics — Sound.refute, Extends.of_correct.

**Local basis**  Semantics.Sound, Complete and Countermodel.

**Assessment**  A concrete countermodel contradicts derivability by soundness. Soundness followed by completeness gives inclusion between two calculi for the same semantics. Neither calculus receives a completeness proof here.

- **local** · [`Semantics.Sound.refute`](../PhilLib/Foundations/Semantics.lean#L110)
- **local** · [`Semantics.Extends.of_correct`](../PhilLib/Foundations/Semantics.lean#L114)

<a id="origin-phillibsemanticstranslationconservative_iff"></a>

### Conservativity without expansion of each model

[Scope and interpretation](Audit.md#phillibsemanticstranslationconservative_iff)

**Context only**  [mossakowski-kutz-2011](Bibliography.md#mossakowski-kutz-2011) · [Work](https://www.dfki.de/fileadmin/user_upload/import/5836_ontotrans.pdf) · Proposition 16 (Borrowing), PDF p. 11.

Surjective model translation suffices to reflect consequence in the stated institution setting.

**Local basis**  Semantics.Translation.Isolates, twoLetters and embed.

**Assessment**  The proofs test a converse at one signature. A single sentence isolating a failed model forces its lift. With two letters and three valuations the all-true point falsifies no letter. Removing it still leaves a countermodel to each old letter. Interpreting the empty theory witnesses joint satisfaction.

- **local** · [`Semantics.Translation.conservative_iff`](../PhilLib/Foundations/Reflection.lean#L23) · [Equivalent](Graph.html#PhilLib.Semantics.Translation.conservative_iff)
- **local** · [`Semantics.Translation.expansion_iff`](../PhilLib/Foundations/Reflection.lean#L38) · [Equivalent](Graph.html#PhilLib.Semantics.Translation.expansion_iff)
- **local** · [`Semantics.Translation.distinguish`](../PhilLib/Foundations/Reflection.lean#L55)
- **local** · [`Semantics.Translation.expansion_strict`](../PhilLib/Foundations/Reflection.lean#L81) · [Strict](Graph.html#PhilLib.Semantics.Translation.expansion_strict)

<a id="origin-phillibsemanticstranslationconservative_of_expansions"></a>

### Conservative translations

[Scope and interpretation](Audit.md#phillibsemanticstranslationconservative_of_expansions)

**Earlier basis**  Foundations.Translation — conservative_of_expansions, conservative_image, compose_conservative, proof_conservative.

**Passage**  [mossakowski-kutz-2011](Bibliography.md#mossakowski-kutz-2011) · [Work](https://www.dfki.de/fileadmin/user_upload/import/5836_ontotrans.pdf) · Definition 15 and Proposition 16 (Borrowing), PDF pp. 10–11.

Surjectivity on model objects allows consequence to be reflected as well as preserved for the translated sentences.

**Assessment**  The image-theory case is exactly the consequence component at one signature. Theory-relative expansion only needs lifts of premise models. Composition and transfer to two sound and complete calculi are additional deductions. The library does not implement the full institution structure.

- **adapted** · [`Semantics.Translation.conservative_of_expansions`](../PhilLib/Foundations/Translation.lean#L104)
- **attested** · [`Semantics.Translation.conservative_image`](../PhilLib/Foundations/Translation.lean#L108)
- **local** · [`Semantics.Translation.compose_conservative`](../PhilLib/Foundations/Translation.lean#L116)
- **local** · [`Semantics.Translation.proof_conservative`](../PhilLib/Foundations/Translation.lean#L121)

**Follow-up**  [`Semantics.Translation.expansion_iff`](../PhilLib/Foundations/Reflection.lean#L38) · [Equivalent](Graph.html#PhilLib.Semantics.Translation.expansion_iff) · [`Semantics.Translation.expansion_strict`](../PhilLib/Foundations/Reflection.lean#L81) · [Strict](Graph.html#PhilLib.Semantics.Translation.expansion_strict)

<a id="origin-phillibsemanticstranslationmodels_image"></a>

### Translations and reducts

[Scope and interpretation](Audit.md#phillibsemanticstranslationmodels_image)

**Earlier basis**  Definition 1, pp. 101–102, the satisfaction condition for change of signature.

**Passage**  [goguen-burstall-1992](Bibliography.md#goguen-burstall-1992) · [Work](https://doi.org/10.1145/147508.147524) · [Reading copy](https://courses.grainger.illinois.edu/cs522/sp2016/InstitutionsAbstractModelTheory.pdf) · Definition 1, pp. 101–102, Definitions 5–6 and §2.3, pp. 104–106, equation before Lemma 7 and Presentation Lemma 8.

**Assessment**  The equation before Lemma 7 directly identifies satisfaction of an image theory with reduct satisfaction. Image interpretation follows by one direction. The consequence criterion and composition adapt the presentation and theory-morphism arguments to satisfaction squares with no signature category or model arrows.

- **attested** · [`Semantics.Translation.models_image`](../PhilLib/Foundations/Translation.lean#L56)
- **local** · [`Semantics.Translation.image_interprets`](../PhilLib/Foundations/Translation.lean#L64)
- **adapted** · [`Semantics.Translation.interprets_iff`](../PhilLib/Foundations/Translation.lean#L69)
- **adapted** · [`Semantics.Translation.compose_interprets`](../PhilLib/Foundations/Translation.lean#L75)

<a id="origin-phillibsemanticstranslationrelative_satisfiability"></a>

### Witnesses and consequences

[Scope and interpretation](Audit.md#phillibsemanticstranslationrelative_satisfiability)

**Earlier basis**  Foundations.Translation — relative_satisfiability, preserve, expand_countermodel, reflect.

**Passage**  [mossakowski-kutz-2011](Bibliography.md#mossakowski-kutz-2011) · [Work](https://www.dfki.de/fileadmin/user_upload/import/5836_ontotrans.pdf) · Proposition 16 (Borrowing), PDF p. 11.

A comorphism preserves consequence and takes satisfiability backwards. Model expansion gives the converse implication for consequence.

**Assessment**  The Lean formulation separates interpretation from expansion and permits a target theory beyond the translated axioms. This adapts both preservation directions and reflection. The explicit countermodel transport uses an expansion of the source witness.

- **adapted** · [`Semantics.Translation.relative_satisfiability`](../PhilLib/Foundations/Translation.lean#L80)
- **adapted** · [`Semantics.Translation.preserve`](../PhilLib/Foundations/Translation.lean#L85)
- **local** · [`Semantics.Translation.expand_countermodel`](../PhilLib/Foundations/Translation.lean#L90)
- **adapted** · [`Semantics.Translation.reflect`](../PhilLib/Foundations/Translation.lean#L97)

**Follow-up**  [`Semantics.Translation.conservative_iff`](../PhilLib/Foundations/Reflection.lean#L23) · [Equivalent](Graph.html#PhilLib.Semantics.Translation.conservative_iff)

<a id="origin-phillibsemanticspremise"></a>

### Semantic consequence

[Scope and interpretation](Audit.md#phillibsemanticspremise)

**Earlier basis**  Foundations.Semantics — premise, consequence_iff, not_consequence_iff, entails_theory_iff, mutual_iff.

**Passage**  [tarski-1936](Bibliography.md#tarski-1936) · [Work](https://homepages.uc.edu/~martinj/History_of_Logic/Definition_of_Truth_and_Logical_Consequence/Tarski%20-%20The%20Concept%20of%20Logical%20Consequence.pdf) · On the Concept of Logical Consequence, English reprint p. 417, model clause.

Tarski defines consequence by truth of the conclusion in every model of the premises.

**Assessment**  The inclusion of premise models in the truth region is this clause stated for a parameterized satisfaction relation. Premise reflexivity, classical extraction of countermodels, reversal of theory inclusion and mutual entailment are deductions in the library interface.

- **local** · [`Semantics.premise`](../PhilLib/Foundations/Semantics.lean#L57)
- **adapted** · [`Semantics.consequence_iff`](../PhilLib/Foundations/Semantics.lean#L60)
- **local** · [`Semantics.not_consequence_iff`](../PhilLib/Foundations/Semantics.lean#L64)
- **local** · [`Semantics.entails_theory_iff`](../PhilLib/Foundations/Semantics.lean#L68)
- **local** · [`Semantics.mutual_iff`](../PhilLib/Foundations/Semantics.lean#L73)

<a id="origin-phillibsemanticsweaken"></a>

### Structural rules and vacuity

[Scope and interpretation](Audit.md#phillibsemanticsweaken)

**Earlier basis**  Foundations.Semantics — weaken, models_assume, cut, vacuous, strict_iff.

**Context only**  [tarski-1936](Bibliography.md#tarski-1936) · [Work](https://homepages.uc.edu/~martinj/History_of_Logic/Definition_of_Truth_and_Logical_Consequence/Tarski%20-%20The%20Concept%20of%20Logical%20Consequence.pdf) · English reprint pp. 417–418, consequence and absence of models.

The defining clause ranges over all premise models. Contradictory classes have no models.

**Assessment**  For arbitrary satisfaction, weakening restricts the models and adding a sentence intersects their truth conditions. These facts give cut and vacuity. Proper theoretical strength in the library also needs a positive instance, beyond failure of a converse.

- **local** · [`Semantics.weaken`](../PhilLib/Foundations/Semantics.lean#L79)
- **local** · [`Semantics.models_assume`](../PhilLib/Foundations/Semantics.lean#L83)
- **local** · [`Semantics.cut`](../PhilLib/Foundations/Semantics.lean#L92)
- **local** · [`Semantics.vacuous`](../PhilLib/Foundations/Semantics.lean#L96)
- **local** · [`Semantics.strict_iff`](../PhilLib/Foundations/Semantics.lean#L101)

<a id="origins-language"></a>

## Language

[Live alternatives and scientific belief](Derivations.md#origin-philliblanguagebeliefcontentprofile_iff) · [From information states to point belief](Derivations.md#origin-philliblanguagebeliefcontentprojected_iff) · [Contingent truth at every use](Derivations.md#origin-philliblanguagecharacteractuality_agreement) · [Coverage of circumstances](Derivations.md#origin-philliblanguagecharactercoverage_iff) · [Descriptive scope and contextual rigidity](Derivations.md#origin-philliblanguagecharacterdescriptive_scope) · [What rigidity leaves open](Derivations.md#origin-philliblanguagecharacterrigid_descriptive_copy) · [Object contribution at a context](Derivations.md#origin-philliblanguagecharacterspeaker_constant) · [Rigidity and scope agreement](Derivations.md#origin-philliblanguagedescriptiondicto_iff) · [Testing scope with the description itself](Derivations.md#origin-philliblanguagedescriptionsingle_test_iff_rigid) · [One term for counterpart predication](Derivations.md#origin-philliblanguagedesignationgraph_iff) · [Displacement versus designation](Derivations.md#origin-philliblanguagedesignationstable_iff) · [From different classes to meaning](Derivations.md#origin-philliblanguageexternalismwaterchemical_variation) · [Exemplars and extension](Derivations.md#origin-philliblanguageexternalismwaterextension_iff) · [From designation to content](Derivations.md#origin-philliblanguageexternalismrigid_fixes) · [How much the twin test detects](Derivations.md#origin-philliblanguageexternalismtwins_strict) · [Twin Earth and the two determination principles](Derivations.md#origin-philliblanguageexternalismtwins_variation) · [The environmental variable](Derivations.md#origin-philliblanguageexternalismvariation_iff) · [Information order and finite witnesses](Derivations.md#origin-philliblanguagefixedpointtruthrefinesrefl) · [Consistency, uniqueness and grounded names](Derivations.md#origin-philliblanguagefixedpointtruthfixed_on_grounded) · [Grounding and the named liar](Derivations.md#origin-philliblanguagefixedpointtruthgrounded_iff) · [Constructing a least transparent valuation](Derivations.md#origin-philliblanguagefixedpointtruthjump_mono) · [Transmission through a teacher](Derivations.md#origin-philliblanguagegodelschmidtcommon_history) · [Unique discovery and mistaken attribution](Derivations.md#origin-philliblanguagegodelschmidtdescription_iff) · [Deliberate reference fixing](Derivations.md#origin-philliblanguagegodelschmidtfresh_naming_iff) · [Changes in public credit and discovery](Derivations.md#origin-philliblanguagegodelschmidtpublic_credit) · [Symmetric stronger alternatives](Derivations.md#origin-philliblanguageimplicaturecompetitors) · [Omission and an opinionated speaker](Derivations.md#origin-philliblanguageimplicaturefewer_alternatives) · [A change of assertion norm](Derivations.md#origin-philliblanguageimplicaturenorm_separation) · [Removing a competitor and explicitly adding it](Derivations.md#origin-philliblanguageimplicaturerelevance_strict) · [Representing a practice by principal theories](Derivations.md#origin-philliblanguageinferentialrolerepresentation) · [Identity by inferential links](Derivations.md#origin-philliblanguageinferentialrolerole_iff) · [When role and truth diverge](Derivations.md#origin-philliblanguageinferentialrolesound_strict) · [Representing joint licenses](Derivations.md#origin-philliblanguagematerialinferencemonotone) · [Loss under single-premise extraction](Derivations.md#origin-philliblanguagematerialinferencerecovers) · [From unary descriptions to binary predicates](Derivations.md#origin-philliblanguagemonadicintofo_truth) · [Unique description as quantification](Derivations.md#origin-philliblanguagemonadicno_rival_iff) · [A shared witness or one per individual](Derivations.md#origin-philliblanguagemonadicorders) · [Renaming under binders](Derivations.md#origin-philliblanguagemonadicrename_eval) · [Two scopes of negation](Derivations.md#origin-philliblanguagemonadicscope_iff) · [Guarding both scopes](Derivations.md#origin-philliblanguagepartialdesignationguarded_iff) · [Requiring a local bearer](Derivations.md#origin-philliblanguagepartialdesignationrequired_iff) · [Total designators and local access](Derivations.md#origin-philliblanguagepartialdesignationtotal_iff) · [Strength and agreement of projection rules](Derivations.md#origin-philliblanguageprojectionboth_orders) · [Partial descriptions in conjunction](Derivations.md#origin-philliblanguageprojectiondescription_after) · [Substitution in an ordered fragment](Derivations.md#origin-philliblanguageprojectioneval_subst) · [Local satisfaction and pointwise evaluation](Derivations.md#origin-philliblanguageprojectionprojection_iff) · [Strong conjunction on support pairs](Derivations.md#origin-philliblanguageprojectionstrong_encode) · [Positive updates and order-sensitive licensing](Derivations.md#origin-philliblanguageprojectionupdate_conj) · [Three projection rules for conjunction](Derivations.md#origin-philliblanguageprojectionweak_iff) · [One order or a different order per world](Derivations.md#origin-philliblanguageprojectionordersadaptive) · [Preservation under strong conjunction](Derivations.md#origin-philliblanguageprojectionorderspreserves) · [Incompatible orders and negated conjunctions](Derivations.md#origin-philliblanguageprojectionordersuniform_strict) · [Eventual agreement without a common bound](Derivations.md#origin-philliblanguagerevisiontruthagreed_without_uniform) · [Oscillation and dependence on the initial hypothesis](Derivations.md#origin-philliblanguagerevisiontruthalternates) · [Quantifier order in stabilization](Derivations.md#origin-philliblanguagerevisiontruthgrounded_uniform) · [The classical jump and its partial lower bound](Derivations.md#origin-philliblanguagerevisiontruthjump_crisp) · [Stability without grounding](Derivations.md#origin-philliblanguagerevisiontruthreport_delay) · [Unbounded delays along a chain of reports](Derivations.md#origin-philliblanguagerevisiontruthreport_stage) · [Symmetric alternatives block strengthening](Derivations.md#origin-philliblanguagesecondaryimplicatureblocked) · [Consistency with primary inferences](Derivations.md#origin-philliblanguagesecondaryimplicaturechoice) · [Individual and joint enrichment](Derivations.md#origin-philliblanguagesecondaryimplicatureseparately) · [Candidate norms of assertion](Derivations.md#origin-philliblanguagespeechactsbelief_felicity) · [Authority, force and outcome](Derivations.md#origin-philliblanguagespeechactscommand_iff) · [Disagreement of assertion tests in the Ford case](Derivations.md#origin-philliblanguagespeechactsknowledge_strict) · [Promises and sincerity](Derivations.md#origin-philliblanguagespeechactspromise_iff) · [Consequence after adding a typed truth predicate](Derivations.md#origin-philliblanguagetarskiconservative) · [Checking every T-instance](Derivations.md#origin-philliblanguagetarskicopy_truth) · [Classical agreement in a typed fragment](Derivations.md#origin-philliblanguagetarskirevision_one) · [Identification by an associated description](Derivations.md#origin-philliblanguagetransmissiondescriptive_agreement) · [Rooted transmission and converging origins](Derivations.md#origin-philliblanguagetransmissionlocal_iff) · [Borrowing through a finite chain](Derivations.md#origin-philliblanguagetransmissionpropagation) · [Transmission and direct contribution](Derivations.md#origin-philliblanguagetransmissiontracking_independent) · [Recursion on an interpreted vocabulary](Derivations.md#origin-philliblanguagetruthconditionsclassical_eval) · [Empirical constraints on a lexicon](Derivations.md#origin-philliblanguagetruthconditionsfit_iff) · [Underdetermination by a sample](Derivations.md#origin-philliblanguagetruthconditionsunique_iff) · [An obeyed but misunderstood command](Derivations.md#origin-philliblanguageuptakecommand_iff) · [Uptake as recognition](Derivations.md#origin-philliblanguageuptakecoordinates) · [Uptake and authority](Derivations.md#origin-philliblanguageuptakeindependence) · [Negation and presupposition](Derivations.md#origin-philliblanguagedefined_iff) · [Tests of a guise](Derivations.md#origin-philliblanguageextensional_iff) · [Identity across worlds](Derivations.md#origin-philliblanguagenecessary_identity) · [Co-reference and recognition](Derivations.md#origin-philliblanguagesubstitutable) · [Russellian scope](Derivations.md#origin-philliblanguagethe_iff) · [Shared patterns of support](Derivations.md#origin-phillibsemanticsupportgap_iff) · [Information lost by the support pair](Derivations.md#origin-phillibsemanticsupportnegated_support) · [Fixed points and bivalence](Derivations.md#origin-phillibtruthfixed_iff) · [Solutions under four semantics](Derivations.md#origin-phillibtruthk3_iff) · [Moving sorites boundaries](Derivations.md#origin-phillibvaguenessboundary) · [Disagreement and gaps](Derivations.md#origin-phillibvaguenessconsistent) · [Disjunction under two evaluations](Derivations.md#origin-phillibvaguenesskleene_implies_super) · [Three requirements of the sorites](Derivations.md#origin-phillibvaguenesssorites) · [Variation of the cut](Derivations.md#origin-phillibvaguenessuniform_strict)

<a id="origin-philliblanguagebeliefcontentprofile_iff"></a>

### Live alternatives and scientific belief

[Scope and interpretation](Audit.md#philliblanguagebeliefcontentprofile_iff)

**Local basis**  PhilLib.Language.BeliefContent definitions and proofs, beginning with PhilLib.Language.BeliefContent.profile_iff.

**Assessment**  Testing each set as a proposition recovers both inclusions. Speaker consistency supplies the existence condition.

- **local** · [`Language.BeliefContent.profile_iff`](../PhilLib/Language/BeliefContent.lean#L34)
- **local** · [`Language.BeliefContent.speaker_iff`](../PhilLib/Language/BeliefContent.lean#L45)

<a id="origin-philliblanguagebeliefcontentprojected_iff"></a>

### From information states to point belief

[Scope and interpretation](Audit.md#philliblanguagebeliefcontentprojected_iff)

**Local basis**  PhilLib.Language.BeliefContent definitions and proofs, beginning with PhilLib.Language.BeliefContent.projected_iff.

**Assessment**  Use the singleton predicate of the presented description to test necessity. Decisiveness uses all original predicates and a nonempty view.

- **local** · [`Language.BeliefContent.projected_iff`](../PhilLib/Language/BeliefContent.lean#L25)
- **local** · [`Language.BeliefContent.tracking_iff`](../PhilLib/Language/BeliefContent.lean#L55)
- **local** · [`Language.BeliefContent.decisive_iff`](../PhilLib/Language/BeliefContent.lean#L67)

<a id="origin-philliblanguagecharacteractuality_agreement"></a>

### Contingent truth at every use

[Scope and interpretation](Audit.md#philliblanguagecharacteractuality_agreement)

**Passage**  [kaplan-1989](Bibliography.md#kaplan-1989) · [Work](https://andrewmbailey.com/kap/Kaplan1989D.pdf) · PDF pp. 19 and 23, context of use and the example involving actually writing now.

**Assessment**  Fixing actuality at use yields the first agreement and motivates the contingent example. The implication from every circumstance to the designated one follows by specialization. Contingency in the witness does not settle necessity in every interpretation.

- **adapted** · [`Language.Character.actuality_agreement`](../PhilLib/Language/Character.lean#L116)
- **local** · [`Language.Character.everywhere_atUse`](../PhilLib/Language/Character.lean#L121) · [Implies](Graph.html#PhilLib.Language.Character.everywhere_atUse)
- **adapted** · [`Language.Character.contingent_atUse`](../PhilLib/Language/Character.lean#L125) · [Strict](Graph.html#PhilLib.Language.Character.contingent_atUse)

<a id="origin-philliblanguagecharactercoverage_iff"></a>

### Coverage of circumstances

[Scope and interpretation](Audit.md#philliblanguagecharactercoverage_iff)

**Earlier basis**  Character.AtUse, Everywhere and Constant, using the image of actual as a test proposition.

**Context only**  [kaplan-1989](Bibliography.md#kaplan-1989) · [Work](https://andrewmbailey.com/kap/Kaplan1989D.pdf) · Pp. 549–550, stable character and the two notions of validity, results (i)–(iii).

Kaplan observes that a circumstance need not be supplied by a context. He distinguishes validity over contexts from truth throughout the circumstances.

**Assessment**  PhilLib fixes a structure, imposes constant content and tests coverage by the image of the actuality map itself. The necessity argument uses a context and every intension. Surjectivity supplies the reverse implication and hence equivalence. Kaplan's result (iii) instead introduces modal and temporal operators.

- **local** · [`Language.Character.coverage_iff`](../PhilLib/Language/Character.lean#L134)
- **local** · [`Language.Character.constant_equivalence`](../PhilLib/Language/Character.lean#L146) · [Equivalent](Graph.html#PhilLib.Language.Character.constant_equivalence)

<a id="origin-philliblanguagecharacterdescriptive_scope"></a>

### Descriptive scope and contextual rigidity

[Scope and interpretation](Audit.md#philliblanguagecharacterdescriptive_scope)

**Earlier basis**  Description.scope_iff_rigid applied separately in each context.

**Local basis**  Character.RigidAtUse and Description.scope_iff_rigid.

**Assessment**  At a fixed context the descriptive constructor denotes the supplied bearer function. Applying the earlier scope equivalence separately to each context gives the exact test, because all world-indexed properties are available. It does not identify the contents of descriptions in different contexts.

- **local** · [`Language.Character.descriptive_scope`](../PhilLib/Language/Character.lean#L79) · [Equivalent](Graph.html#PhilLib.Language.Character.descriptive_scope)

<a id="origin-philliblanguagecharacterrigid_descriptive_copy"></a>

### What rigidity leaves open

[Scope and interpretation](Audit.md#philliblanguagecharacterrigid_descriptive_copy)

**Earlier basis**  Character.Contribution, denote, singleton and Description.varies.

**Passage**  [kaplan-1989](Bibliography.md#kaplan-1989) · [Work](https://andrewmbailey.com/kap/Kaplan1989D.pdf) · §IV, pp. 494–497, especially the modified sense of rigidity on p. 497.

Kaplan affirms that directly referential terms are rigid in the sense of fixed designation even across worlds without the object. He rejects the converse and discusses rigid descriptive terms.

**Assessment**  The strict implication records this distinction for an inhabited set of contexts and a supplied agent function. The descriptive copy uses a typed constructor to preserve the content difference despite identical denotation. Four Boolean terms independently vary stability across contexts and rigidity at a use. There is no separate object-existence predicate.

- **local** · [`Language.Character.rigid_descriptive_copy`](../PhilLib/Language/Character.lean#L64)
- **attested** · [`Language.Character.direct_strict`](../PhilLib/Language/Character.lean#L73) · [Strict](Graph.html#PhilLib.Language.Character.direct_strict)
- **local** · [`Language.Character.rigidity_constant_independent`](../PhilLib/Language/Character.lean#L87) · [Independent](Graph.html#PhilLib.Language.Character.rigidity_constant_independent)

<a id="origin-philliblanguagecharacterspeaker_constant"></a>

### Object contribution at a context

[Scope and interpretation](Audit.md#philliblanguagecharacterspeaker_constant)

**Earlier basis**  Principles 1 and 2, PDF p. 12, and Section IV on rigid designation.

**Passage**  [kaplan-1989](Bibliography.md#kaplan-1989) · [Work](https://andrewmbailey.com/kap/Kaplan1989D.pdf) · Principles 1–2, p. 492 and §IV, pp. 494–497, especially the modified sense of rigidity.

**Assessment**  Dependence on the speaker motivates the constant-function test. Direct reference implying rigidity in the fixed-designation sense is explicit. Every context supplies a bearer here, without a separate existence test.

- **local** · [`Language.Character.speaker_constant`](../PhilLib/Language/Character.lean#L47) · [Equivalent](Graph.html#PhilLib.Language.Character.speaker_constant)
- **attested** · [`Language.Character.direct_rigid`](../PhilLib/Language/Character.lean#L57) · [Implies](Graph.html#PhilLib.Language.Character.direct_rigid)

<a id="origin-philliblanguagedescriptiondicto_iff"></a>

### Rigidity and scope agreement

[Scope and interpretation](Audit.md#philliblanguagedescriptiondicto_iff)

**Context only**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Preface, p. 11, distinction between rigidity and a convention assigning wide scope to names.

**Assessment**  The preface distinguishes wide scope from rigidity. PhilLib unpacks two evaluations, then quantifies over every predicate including the local-bearer test. Its independence result varies those predicates while keeping one changing bearer. This does not establish a convention governing ordinary names.

- **local** · [`Language.Description.dicto_iff`](../PhilLib/Language/Descriptions.lean#L76)
- **local** · [`Language.Description.re_iff`](../PhilLib/Language/Descriptions.lean#L81)
- **local** · [`Language.Description.scope_iff_rigid`](../PhilLib/Language/Descriptions.lean#L85) · [Equivalent](Graph.html#PhilLib.Language.Description.scope_iff_rigid)
- **local** · [`Language.Description.scope_independent`](../PhilLib/Language/Descriptions.lean#L103) · [Independent](Graph.html#PhilLib.Language.Description.scope_independent)

<a id="origin-philliblanguagedescriptionsingle_test_iff_rigid"></a>

### Testing scope with the description itself

[Scope and interpretation](Audit.md#philliblanguagedescriptionsingle_test_iff_rigid)

**Local basis**  Description.satisfies, Description.unique, dicto_iff and re_iff.

**Assessment**  The selected bearer satisfies the condition throughout if the implication holds. Uniqueness identifies every other bearer with it.

- **local** · [`Language.Description.single_test_iff_rigid`](../PhilLib/Language/Descriptions.lean#L118)

<a id="origin-philliblanguagedesignationgraph_iff"></a>

### One term for counterpart predication

[Scope and interpretation](Audit.md#philliblanguagedesignationgraph_iff)

**Context only**  [lewis-1968](Bibliography.md#lewis-1968) · [Work](https://andrewmbailey.com/dkl/Counterpart_Quantified.pdf) · pp. 114–115, P2 and P5–P6, and p. 118, T2i–T2j.

Candidate quantification supplies one side of the test. A partial function that reproduces every guarded or required verdict is a library construction.

**Local basis**  PhilLib.Language.Designation definitions and proofs, beginning with PhilLib.Language.Designation.graph_iff.

**Assessment**  Graph and tautology tests detect extra bearers and missing ones. World-only predicates cannot distinguish all distinct candidates.

- **local** · [`Language.Designation.graph_iff`](../PhilLib/Language/Designation.lean#L37)
- **local** · [`Language.Designation.guarded_iff`](../PhilLib/Language/Designation.lean#L51) · [Equivalent](Graph.html#PhilLib.Language.Designation.guarded_iff)
- **local** · [`Language.Designation.required_iff`](../PhilLib/Language/Designation.lean#L76) · [Equivalent](Graph.html#PhilLib.Language.Designation.required_iff)

<a id="origin-philliblanguagedesignationstable_iff"></a>

### Displacement versus designation

[Scope and interpretation](Audit.md#philliblanguagedesignationstable_iff)

**Context only**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Lecture I, pp. 48–49 and p. 62 n. 25 on rigidity.

[Further context · lewis-1968](Bibliography.md#lewis-1968)

Constancy of a bearer where defined is the restricted stability requirement. The disjoint inventory and the representation conflict are further choices.

**Local basis**  PhilLib.Language.Designation definitions and proofs, beginning with PhilLib.Language.Designation.stable_iff.

**Assessment**  The singleton inventory makes guarded coding automatic. Identity realizes the gappy case and the full relation realizes total coding. Neither establishes a conflict on arbitrary atlases.

- **local** · [`Language.Designation.stable_iff`](../PhilLib/Language/Designation.lean#L102)
- **local** · [`Language.Designation.joint_iff`](../PhilLib/Language/Designation.lean#L120)
- **local** · [`Language.Designation.stable_conflict`](../PhilLib/Language/Designation.lean#L134) · [Conflict](Graph.html#PhilLib.Language.Designation.stable_conflict)
- **local** · [`Language.Designation.required_strict`](../PhilLib/Language/Designation.lean#L147) · [Strict](Graph.html#PhilLib.Language.Designation.required_strict)

<a id="origin-philliblanguageexternalismwaterchemical_variation"></a>

### From different classes to meaning

[Scope and interpretation](Audit.md#philliblanguageexternalismwaterchemical_variation)

**Passage**  [putnam-1973](Bibliography.md#putnam-1973) · [Work](https://home.sandiego.edu/~baber/analytic/Putnam1973.pdf) · [Reading copy](https://www.thatmarcusfamily.org/philosophy/Course_Websites/Intuitions_F09/Readings/Putnam_Meaning_Reference.pdf) · Putnam (1973), pp. 700–702, the conjunction of (1) and (2).

Speakers can match psychologically in the narrow sense and defer to their local samples despite ignorance of the underlying chemistry. The classification of samples as the same liquid depends on the kind of substance involved.

**Assessment**  The classifier idealizes the examples. The inference is conditional on the cross-use semantic bridge. This reconstructs the pressure on internal meaning conditional on the extension principle. PhilLib supplies the finite classifier.

- **adapted** · [`Language.Externalism.Water.chemical_variation`](../PhilLib/Language/Externalism.lean#L206)

<a id="origin-philliblanguageexternalismwaterextension_iff"></a>

### Exemplars and extension

[Scope and interpretation](Audit.md#philliblanguageexternalismwaterextension_iff)

**Context only**  [putnam-1973](Bibliography.md#putnam-1973) · [Work](https://home.sandiego.edu/~baber/analytic/Putnam1973.pdf) · [Reading copy](https://www.thatmarcusfamily.org/philosophy/Course_Websites/Intuitions_F09/Readings/Putnam_Meaning_Reference.pdf) · Putnam (1973), pp. 701–703, the two local liquids.

Speakers can match psychologically in the narrow sense and defer to their local samples despite ignorance of the underlying chemistry. The classification of samples as the same liquid depends on the kind of substance involved.

**Local basis**  Putnam (1973), pp. 701–703, the two local liquids.

**Assessment**  The comparison isolates the step from local samples to extension using an equivalence induced by a function.

- **local** · [`Language.Externalism.Water.extension_iff`](../PhilLib/Language/Externalism.lean#L176)
- **local** · [`Language.Externalism.Water.twin_iff`](../PhilLib/Language/Externalism.lean#L189) · [Equivalent](Graph.html#PhilLib.Language.Externalism.Water.twin_iff)

<a id="origin-philliblanguageexternalismrigid_fixes"></a>

### From designation to content

[Scope and interpretation](Audit.md#philliblanguageexternalismrigid_fixes)

**Earlier basis**  Externalism.lexical with Character.direct_rigid and Description.varies.

**Passage**  [putnam-1973](Bibliography.md#putnam-1973) · [Work](https://home.sandiego.edu/~baber/analytic/Putnam1973.pdf) · [Reading copy](https://www.thatmarcusfamily.org/philosophy/Course_Websites/Intuitions_F09/Readings/Putnam_Meaning_Reference.pdf) · Pp. 709–711, discussion of the indexical account and the choice between two uses of meaning, indexed text.

Putnam compares natural-kind terms with indexicals and distinguishes keeping meaning fixed across extensions from inferring a meaning difference.

**Assessment**  Lean instantiates the twin argument with singular terms. Fixed-use rigidity forces a common contribution to give a common designation, so the direct-reference version transfers the difference. A fixed description with a varying bearer breaks that inference. These are extra semantic bridges.

- **local** · [`Language.Externalism.rigid_fixes`](../PhilLib/Language/Externalism.lean#L121) · [Implies](Graph.html#PhilLib.Language.Externalism.rigid_fixes)
- **adapted** · [`Language.Externalism.direct_variation`](../PhilLib/Language/Externalism.lean#L131) · [Implies](Graph.html#PhilLib.Language.Externalism.direct_variation)
- **local** · [`Language.Externalism.descriptive_twins`](../PhilLib/Language/Externalism.lean#L138) · [Separates](Graph.html#PhilLib.Language.Externalism.descriptive_twins)

<a id="origin-philliblanguageexternalismtwins_strict"></a>

### How much the twin test detects

[Scope and interpretation](Audit.md#philliblanguageexternalismtwins_strict)

**Earlier basis**  Externalism.twins_variation and the reverse Determines condition from extension to meaning.

**Context only**  [putnam-1973](Bibliography.md#putnam-1973) · [Work](https://home.sandiego.edu/~baber/analytic/Putnam1973.pdf) · [Reading copy](https://www.thatmarcusfamily.org/philosophy/Course_Websites/Intuitions_F09/Readings/Putnam_Meaning_Reference.pdf) · P. 700, the two assumptions and the traditional distinction between extension and intension, indexed text.

Putnam allows different intensions with a common extension when spelling out the traditional view. The determination assumption under examination goes from meaning to extension.

**Assessment**  The two-use profile exploits coextension to separate the tests under forward determination. Adding the reverse dependence suffices for equivalence. That premise would rule out the coextensive meanings in the countermodel, and necessity of that premise is not proved.

- **local** · [`Language.Externalism.twins_strict`](../PhilLib/Language/Externalism.lean#L75) · [Strict](Graph.html#PhilLib.Language.Externalism.twins_strict)
- **local** · [`Language.Externalism.tests_equivalent`](../PhilLib/Language/Externalism.lean#L85) · [Equivalent](Graph.html#PhilLib.Language.Externalism.tests_equivalent)

<a id="origin-philliblanguageexternalismtwins_variation"></a>

### Twin Earth and the two determination principles

[Scope and interpretation](Audit.md#philliblanguageexternalismtwins_variation)

**Passage**  [putnam-1973](Bibliography.md#putnam-1973) · [Work](https://home.sandiego.edu/~baber/analytic/Putnam1973.pdf) · [Reading copy](https://www.thatmarcusfamily.org/philosophy/Course_Websites/Intuitions_F09/Readings/Putnam_Meaning_Reference.pdf) · Meaning and Reference, pp. 700–702, assumptions (1) and (2) and the 1750 pair in Are Meanings in the Head?

**Assessment**  Putnam challenges the combination of determination by narrow state and extension fixed by meaning. Lean splits the inference into a bridge, three pairwise witnesses and a binary conflict under a common background. It fixes one criterion for comparing extensions across uses.

- **adapted** · [`Language.Externalism.twins_variation`](../PhilLib/Language/Externalism.lean#L62) · [Implies](Graph.html#PhilLib.Language.Externalism.twins_variation)
- **adapted** · [`Language.Externalism.twin_trilemma`](../PhilLib/Language/Externalism.lean#L98) · [Trilemma](Graph.html#PhilLib.Language.Externalism.twin_trilemma)
- **adapted** · [`Language.Externalism.twin_conflict`](../PhilLib/Language/Externalism.lean#L107) · [Conflict](Graph.html#PhilLib.Language.Externalism.twin_conflict)

<a id="origin-philliblanguageexternalismvariation_iff"></a>

### The environmental variable

[Scope and interpretation](Audit.md#philliblanguageexternalismvariation_iff)

**Earlier basis**  Externalism.Variation, Joint and Across with Determines.refute.

**Context only**  [putnam-1973](Bibliography.md#putnam-1973) · [Work](https://home.sandiego.edu/~baber/analytic/Putnam1973.pdf) · [Reading copy](https://www.thatmarcusfamily.org/philosophy/Course_Websites/Intuitions_F09/Readings/Putnam_Meaning_Reference.pdf) · P. 700, assumptions (1) and (2), and the discussion of Twin Earth and the division of linguistic labor, indexed text.

Putnam questions whether individual psychology suffices for lexical meaning and considers speakers' dependence on their communities.

**Assessment**  The classical negation of determination supplies duplicate uses differing in meaning. A proposed environmental variable distinguishes such uses only under the added joint determination hypothesis. The equivalence under this hypothesis tests sufficiency of data, without identifying a cause.

- **local** · [`Language.Externalism.variation_iff`](../PhilLib/Language/Externalism.lean#L45) · [Equivalent](Graph.html#PhilLib.Language.Externalism.variation_iff)
- **local** · [`Language.Externalism.across_iff`](../PhilLib/Language/Externalism.lean#L51) · [Equivalent](Graph.html#PhilLib.Language.Externalism.across_iff)

<a id="origin-philliblanguagefixedpointtruthrefinesrefl"></a>

### Information order and finite witnesses

[Scope and interpretation](Audit.md#philliblanguagefixedpointtruthrefinesrefl)

**Earlier basis**  Refines, unionValue and ManyValued.eval on the three connectives.

**Passage**  [kripke-1975](Bibliography.md#kripke-1975) · [Work](https://www.impan.pl/~kz/truthseminar/Kripke_Outline.pdf) · Pp. 703–704, extension of a partial interpretation and monotonicity of the valuation operator.

Kripke orders interpretations by growth of their positive and negative extensions and explains persistence of established truth and falsity.

**Assessment**  The monotonicity proof adapts this to finite propositional formulas and even permits simultaneous positive and negative support. Reflexivity, transitivity and pair equality support the encoding. The joint and disjunctive witness lemmas give countable-chain continuity here. This does not bound the closure ordinal of the quantified language.

- **local** · [`Language.FixedPointTruth.Refines.refl`](../PhilLib/Language/FixedPointTruth.lean#L35)
- **local** · [`Language.FixedPointTruth.Refines.trans`](../PhilLib/Language/FixedPointTruth.lean#L38)
- **local** · [`Language.FixedPointTruth.equal_value`](../PhilLib/Language/FixedPointTruth.lean#L42)
- **adapted** · [`Language.FixedPointTruth.monotone_eval`](../PhilLib/Language/FixedPointTruth.lean#L48)
- **local** · [`Language.FixedPointTruth.joint_stage`](../PhilLib/Language/FixedPointTruth.lean#L61)
- **local** · [`Language.FixedPointTruth.either_stage`](../PhilLib/Language/FixedPointTruth.lean#L70)
- **local** · [`Language.FixedPointTruth.eval_union`](../PhilLib/Language/FixedPointTruth.lean#L82)

**Follow-up**  [`Language.FixedPointTruth.consistent_strict`](../PhilLib/Language/TruthSupport.lean#L45) · [Strict](Graph.html#PhilLib.Language.FixedPointTruth.consistent_strict) · [`Language.FixedPointTruth.grounding_strict`](../PhilLib/Language/TruthSupport.lean#L61) · [Strict](Graph.html#PhilLib.Language.FixedPointTruth.grounding_strict)

<a id="origin-philliblanguagefixedpointtruthfixed_on_grounded"></a>

### Consistency, uniqueness and grounded names

[Scope and interpretation](Audit.md#philliblanguagefixedpointtruthfixed_on_grounded)

**Passage**  [kripke-1975](Bibliography.md#kripke-1975) · [Work](https://www.impan.pl/~kz/truthseminar/Kripke_Outline.pdf) · Outline of a Theory of Truth, discussion of the smallest fixed point and groundedness, PDF pp. 17–18.

The minimal fixed point determines the grounded sentences. Its truth and falsity assignments persist in extensions.

**Assessment**  Agreement on grounded names follows by leastness and exclusion of double support. The self-denying name admits a gap or a glut under transparency alone. Consistency removes the glut, leaving a unique gap. A true atomic definition supplies the fully grounded witness.

- **adapted** · [`Language.FixedPointTruth.fixed_on_grounded`](../PhilLib/Language/TruthSupport.lean#L18)
- **local** · [`Language.FixedPointTruth.grounded_unique`](../PhilLib/Language/TruthSupport.lean#L28) · [Implies](Graph.html#PhilLib.Language.FixedPointTruth.grounded_unique)
- **local** · [`Language.FixedPointTruth.denial_iff`](../PhilLib/Language/TruthSupport.lean#L37) · [Equivalent](Graph.html#PhilLib.Language.FixedPointTruth.denial_iff)
- **local** · [`Language.FixedPointTruth.consistent_strict`](../PhilLib/Language/TruthSupport.lean#L45) · [Strict](Graph.html#PhilLib.Language.FixedPointTruth.consistent_strict)
- **local** · [`Language.FixedPointTruth.denial_unique`](../PhilLib/Language/TruthSupport.lean#L51)
- **local** · [`Language.FixedPointTruth.grounding_strict`](../PhilLib/Language/TruthSupport.lean#L61) · [Strict](Graph.html#PhilLib.Language.FixedPointTruth.grounding_strict)

<a id="origin-philliblanguagefixedpointtruthgrounded_iff"></a>

### Grounding and the named liar

[Scope and interpretation](Audit.md#philliblanguagefixedpointtruthgrounded_iff)

**Passage**  [kripke-1975](Bibliography.md#kripke-1975) · [Work](https://www.impan.pl/~kz/truthseminar/Kripke_Outline.pdf) · Pages 704–706, minimal fixed point and definition of groundedness.

**Assessment**  The least-point account explains the gap of a self-denying name. Equivalence with finite discovery needs a separate continuity proof for the finitary fragment. It does not follow from groundedness in a language admitting quantified truth.

- **local** · [`Language.FixedPointTruth.grounded_iff`](../PhilLib/Language/FixedPointTruth.lean#L200) · [Equivalent](Graph.html#PhilLib.Language.FixedPointTruth.grounded_iff)
- **adapted** · [`Language.FixedPointTruth.liar_gap`](../PhilLib/Language/FixedPointTruth.lean#L205)

<a id="origin-philliblanguagefixedpointtruthjump_mono"></a>

### Constructing a least transparent valuation

[Scope and interpretation](Audit.md#philliblanguagefixedpointtruthjump_mono)

**Earlier basis**  Outline of a Theory of Truth, p. 705, minimality and initial interpretation of the truth predicate.

**Passage**  [kripke-1975](Bibliography.md#kripke-1975) · [Work](https://www.impan.pl/~kz/truthseminar/Kripke_Outline.pdf) · Pp. 703–706, extension, fixed points, minimality and groundedness.

**Assessment**  Growth under the jump and the least fixed point construction are reconstructed on support pairs with a countable chain. Consistency along the stages and at the union is proved separately because the ambient order also admits gluts. The minimality test ranges over transparent assignments.

- **adapted** · [`Language.FixedPointTruth.jump_mono`](../PhilLib/Language/FixedPointTruth.lean#L115)
- **adapted** · [`Language.FixedPointTruth.grows`](../PhilLib/Language/FixedPointTruth.lean#L128)
- **local** · [`Language.FixedPointTruth.consistent_stage`](../PhilLib/Language/FixedPointTruth.lean#L139)
- **local** · [`Language.FixedPointTruth.consistent_least`](../PhilLib/Language/FixedPointTruth.lean#L152)
- **adapted** · [`Language.FixedPointTruth.transparent_least`](../PhilLib/Language/FixedPointTruth.lean#L159)
- **adapted** · [`Language.FixedPointTruth.least_refines`](../PhilLib/Language/FixedPointTruth.lean#L186)

<a id="origin-philliblanguagegodelschmidtcommon_history"></a>

### Transmission through a teacher

[Scope and interpretation](Audit.md#philliblanguagegodelschmidtcommon_history)

**Context only**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Kripke (1980), Lecture II, p. 91 on chains of communication and pp. 96–97 on the qualifications

Kripke asks whether a mistaken description transfers reference to the actual discoverer. He distinguishes deliberate private naming from ordinary transmission and cautions that a causal connection alone may fail.

**Local basis**  Kripke (1980), Lecture II, p. 91 on chains of communication and pp. 96–97 on the qualifications

**Assessment**  Three uses of a name and two possible referents. The teacher is a local intermediate use in a finite chain with one initial naming.

- **local** · [`Language.GodelSchmidt.common_history`](../PhilLib/Language/GodelSchmidt.lean#L61)
- **local** · [`Language.GodelSchmidt.learner_origin`](../PhilLib/Language/GodelSchmidt.lean#L70)
- **local** · [`Language.GodelSchmidt.relay_iff`](../PhilLib/Language/GodelSchmidt.lean#L75)

<a id="origin-philliblanguagegodelschmidtdescription_iff"></a>

### Unique discovery and mistaken attribution

[Scope and interpretation](Audit.md#philliblanguagegodelschmidtdescription_iff)

**Passage**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Kripke (1980), Lecture II, pp. 83–84 on thesis (3), pp. 85–86 n. 36 on the discovery claim

Kripke asks whether a mistaken description transfers reference to the actual discoverer. He distinguishes deliberate private naming from ordinary transmission and cautions that a causal connection alone may fail.

**Assessment**  One predicate on two people and a common initial segment of the history. The discovery example stipulates that Schmidt alone did the work. The discovery verdicts reconstruct the example. The exact criteria for agreement and conflict and their separate realizability witnesses are library results.

- **local** · [`Language.GodelSchmidt.description_iff`](../PhilLib/Language/GodelSchmidt.lean#L90)
- **local** · [`Language.GodelSchmidt.agreement_iff`](../PhilLib/Language/GodelSchmidt.lean#L108)
- **local** · [`Language.GodelSchmidt.conflict_iff`](../PhilLib/Language/GodelSchmidt.lean#L122)
- **local** · [`Language.GodelSchmidt.discovery_conflict`](../PhilLib/Language/GodelSchmidt.lean#L139) · [Conflict](Graph.html#PhilLib.Language.GodelSchmidt.discovery_conflict)
- **adapted** · [`Language.GodelSchmidt.opposite_verdicts`](../PhilLib/Language/GodelSchmidt.lean#L146)

<a id="origin-philliblanguagegodelschmidtfresh_naming_iff"></a>

### Deliberate reference fixing

[Scope and interpretation](Audit.md#philliblanguagegodelschmidtfresh_naming_iff)

**Context only**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Kripke (1980), Lecture II, p. 91 on private reference fixing and p. 96 n. 42 on descriptive baptism

Kripke asks whether a mistaken description transfers reference to the actual discoverer. He distinguishes deliberate private naming from ordinary transmission and cautions that a causal connection alone may fail.

**Local basis**  Kripke (1980), Lecture II, p. 91 on private reference fixing and p. 96 n. 42 on descriptive baptism

**Assessment**  Any predicate on the two people may be proposed. An absent or nonunique satisfier leaves the learner without a source in the new history.

- **local** · [`Language.GodelSchmidt.fresh_naming_iff`](../PhilLib/Language/GodelSchmidt.lean#L171)

<a id="origin-philliblanguagegodelschmidtpublic_credit"></a>

### Changes in public credit and discovery

[Scope and interpretation](Audit.md#philliblanguagegodelschmidtpublic_credit)

**Passage**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Kripke (1980), Lecture II, pp. 86–87 on no discoverer and pp. 88–89 on public attribution

Kripke asks whether a mistaken description transfers reference to the actual discoverer. He distinguishes deliberate private naming from ordinary transmission and cautions that a causal connection alone may fail.

**Assessment**  The two successful borrowings stay fixed. The variations change either the description and its extension or the existence of a discoverer. The empty discovery description reconstructs the no-discoverer variation. Reassigning public credit while preserving the relay is a further model test.

- **local** · [`Language.GodelSchmidt.public_credit`](../PhilLib/Language/GodelSchmidt.lean#L157)
- **adapted** · [`Language.GodelSchmidt.no_discoverer`](../PhilLib/Language/GodelSchmidt.lean#L200)

<a id="origin-philliblanguageimplicaturecompetitors"></a>

### Symmetric stronger alternatives

[Scope and interpretation](Audit.md#philliblanguageimplicaturecompetitors)

**Passage**  [sauerland-2004](Bibliography.md#sauerland-2004) · [Work](https://semantics.uchicago.edu/kennedy/classes/w14/implicature/readings/sauerland04.pdf) · Pages 383–384, condition (43) and the ordering of primary and secondary inferences.

**Assessment**  Primary and secondary inferences motivate the unresolved state and the inconsistent attempt to exclude both symmetric alternatives. Stronger competitors, the strictness witness and the separate models for all three pairs rely on the chosen state space.

- **local** · [`Language.Implicature.competitors`](../PhilLib/Language/Implicature.lean#L134)
- **adapted** · [`Language.Implicature.uncertainty`](../PhilLib/Language/Implicature.lean#L143)
- **local** · [`Language.Implicature.strong_strict`](../PhilLib/Language/Implicature.lean#L156) · [Strict](Graph.html#PhilLib.Language.Implicature.strong_strict)
- **adapted** · [`Language.Implicature.symmetry_trilemma`](../PhilLib/Language/Implicature.lean#L164) · [Trilemma](Graph.html#PhilLib.Language.Implicature.symmetry_trilemma)

<a id="origin-philliblanguageimplicaturefewer_alternatives"></a>

### Omission and an opinionated speaker

[Scope and interpretation](Audit.md#philliblanguageimplicaturefewer_alternatives)

**Passage**  [sauerland-2004](Bibliography.md#sauerland-2004) · [Work](https://semantics.uchicago.edu/kennedy/classes/w14/implicature/readings/sauerland04.pdf) · Page 383, formulas (42)–(43), primary and secondary implicatures.

**Assessment**  The singleton reading instantiates primary exclusion. Adding alternatives, the implication between strong and weak belief tests, the settled-opinion equivalences and the actuality criterion concern a fixed state. The published secondary test asks about consistency with the whole primary layer.

- **local** · [`Language.Implicature.fewer_alternatives`](../PhilLib/Language/Implicature.lean#L27) · [Implies](Graph.html#PhilLib.Language.Implicature.fewer_alternatives)
- **adapted** · [`Language.Implicature.singleton_iff`](../PhilLib/Language/Implicature.lean#L32) · [Equivalent](Graph.html#PhilLib.Language.Implicature.singleton_iff)
- **local** · [`Language.Implicature.strong_weak`](../PhilLib/Language/Implicature.lean#L57) · [Implies](Graph.html#PhilLib.Language.Implicature.strong_weak)
- **local** · [`Language.Implicature.opinionated_iff`](../PhilLib/Language/Implicature.lean#L64) · [Equivalent](Graph.html#PhilLib.Language.Implicature.opinionated_iff)
- **local** · [`Language.Implicature.quantity_iff`](../PhilLib/Language/Implicature.lean#L75) · [Equivalent](Graph.html#PhilLib.Language.Implicature.quantity_iff)
- **local** · [`Language.Implicature.factive_iff`](../PhilLib/Language/Implicature.lean#L87) · [Equivalent](Graph.html#PhilLib.Language.Implicature.factive_iff)

<a id="origin-philliblanguageimplicaturenorm_separation"></a>

### A change of assertion norm

[Scope and interpretation](Audit.md#philliblanguageimplicaturenorm_separation)

**Earlier basis**  SpeechActs.KnowledgeTest and BeliefTest with Gettier.Ford.lucky_truth and not_known.

**Context only**  [marsili-2018](Bibliography.md#marsili-2018) · [Work](https://semanticsarchive.net/Archive/mI0Zjc2Y/Assertion.pdf) · Section 1, PDF p. 1, knowledge and belief rules for assertion.

Marsili contrasts the epistemic requirements on asserting a proposition and notes the strength of the knowledge rule.

**Assessment**  PhilLib uses these as filters on a stronger alternative left unsaid. A tautology passes both assertion tests. The single Ford competitor is believed but unknown, so the omission passes only the knowledge-based quantity test. This change of polarity concerns the constructed choice rule.

- **local** · [`Language.Implicature.norm_separation`](../PhilLib/Language/Implicature.lean#L196) · [Separates](Graph.html#PhilLib.Language.Implicature.norm_separation)

<a id="origin-philliblanguageimplicaturerelevance_strict"></a>

### Removing a competitor and explicitly adding it

[Scope and interpretation](Audit.md#philliblanguageimplicaturerelevance_strict)

**Passage**  [grice-1975](Bibliography.md#grice-1975) · [Work](https://terpconnect.umd.edu/~israel/Grice75.pdf) · Logic and Conversation, p. 57, explicit and contextual cancellation.

**Assessment**  Explicitly continuing with the universal adapts cancellation to a quantified example. The strict comparison uses an alternative set that may contain no stronger live competitor. No general account of relevance is assumed.

- **local** · [`Language.Implicature.relevance_strict`](../PhilLib/Language/Implicature.lean#L101) · [Strict](Graph.html#PhilLib.Language.Implicature.relevance_strict)
- **adapted** · [`Language.Implicature.explicit_cancellation`](../PhilLib/Language/Implicature.lean#L186)

<a id="origin-philliblanguageinferentialrolerepresentation"></a>

### Representing a practice by principal theories

[Scope and interpretation](Audit.md#philliblanguageinferentialrolerepresentation)

**Earlier basis**  Practice.identity and Practice.chain applied to fromPremise.

**Passage**  [awodey-bauer-2024](Bibliography.md#awodey-bauer-2024) · [Work](https://awodey.github.io/typetheory/notes/catlog2024.pdf) · §2.6, equation (2.19) and the principal downset construction, and Lemma 2.8.5.

Awodey and Bauer describe the order embedding into downsets ordered by inclusion and the limitations of this construction as propositional semantics.

**Assessment**  The preorder adaptation sends a sentence to the suppositions licensing it. Inclusion recovers the original license by reflexivity and transitivity, even without antisymmetry. The further coincidence of role identity and agreement on these constructed tests uses the library's two-sided definition of role.

- **adapted** · [`Language.InferentialRole.representation`](../PhilLib/Language/InferentialRole.lean#L79) · [Equivalent](Graph.html#PhilLib.Language.InferentialRole.representation)
- **local** · [`Language.InferentialRole.represented_role`](../PhilLib/Language/InferentialRole.lean#L84) · [Equivalent](Graph.html#PhilLib.Language.InferentialRole.represented_role)

<a id="origin-philliblanguageinferentialrolerole_iff"></a>

### Identity by inferential links

[Scope and interpretation](Audit.md#philliblanguageinferentialrolerole_iff)

**Context only**  [brandom-2000](Bibliography.md#brandom-2000) · [Work](https://pages.jh.edu/rrynasi1/HealeySeminar/literature/Brandom2000ArticulatingReasons.pdf) · Chapter 1, Section V, PDF p. 63, material inferences.

**Assessment**  Material inference motivates the role comparison. Mutual licensing suffices because the unary practice is reflexive and transitive. Transfers between roles and truth conditions require soundness or completeness.

- **local** · [`Language.InferentialRole.role_iff`](../PhilLib/Language/InferentialRole.lean#L40) · [Equivalent](Graph.html#PhilLib.Language.InferentialRole.role_iff)
- **local** · [`Language.InferentialRole.sound_transfer`](../PhilLib/Language/InferentialRole.lean#L57) · [Implies](Graph.html#PhilLib.Language.InferentialRole.sound_transfer)
- **local** · [`Language.InferentialRole.complete_transfer`](../PhilLib/Language/InferentialRole.lean#L64) · [Implies](Graph.html#PhilLib.Language.InferentialRole.complete_transfer)
- **local** · [`Language.InferentialRole.semantic_iff`](../PhilLib/Language/InferentialRole.lean#L70) · [Equivalent](Graph.html#PhilLib.Language.InferentialRole.semantic_iff)

<a id="origin-philliblanguageinferentialrolesound_strict"></a>

### When role and truth diverge

[Scope and interpretation](Audit.md#philliblanguageinferentialrolesound_strict)

**Earlier basis**  Double negation, the opposite readings of two letters and localPractice.

**Local basis**  InferentialRole.sound_transfer, complete_transfer and localPractice.

**Assessment**  The identity-only practice is sound but misses the role of double negation. Testing one circumstance gives completeness without soundness across the whole model. Comparing practices and valuations at independent circumstances realizes all four verdicts. These countermodels exploit the freedom to choose the practice.

- **local** · [`Language.InferentialRole.sound_strict`](../PhilLib/Language/InferentialRole.lean#L91) · [Strict](Graph.html#PhilLib.Language.InferentialRole.sound_strict)
- **local** · [`Language.InferentialRole.complete_strict`](../PhilLib/Language/InferentialRole.lean#L112) · [Strict](Graph.html#PhilLib.Language.InferentialRole.complete_strict)
- **local** · [`Language.InferentialRole.local_independence`](../PhilLib/Language/InferentialRole.lean#L123) · [Independent](Graph.html#PhilLib.Language.InferentialRole.local_independence)

<a id="origin-philliblanguagematerialinferencemonotone"></a>

### Representing joint licenses

[Scope and interpretation](Audit.md#philliblanguagematerialinferencemonotone)

**Context only**  [brandom-2000](Bibliography.md#brandom-2000) · [Work](https://pages.jh.edu/rrynasi1/HealeySeminar/literature/Brandom2000ArticulatingReasons.pdf) · Chapter 1, Section V, PDF p. 63, and pp. 86–87 (PDF pp. 98–99) on nonmonotonicity.

**Assessment**  Representation by closed sets uses premise inclusion and cut to force monotonicity. This restriction rules out the defeated material inferences discussed by Brandom. Neither closure nor completeness is attributed to him.

- **local** · [`Language.MaterialInference.monotone`](../PhilLib/Language/MaterialInference.lean#L24) · [Implies](Graph.html#PhilLib.Language.MaterialInference.monotone)
- **local** · [`Language.MaterialInference.close`](../PhilLib/Language/MaterialInference.lean#L39)
- **local** · [`Language.MaterialInference.representation`](../PhilLib/Language/MaterialInference.lean#L43) · [Equivalent](Graph.html#PhilLib.Language.MaterialInference.representation)

<a id="origin-philliblanguagematerialinferencerecovers"></a>

### Loss under single-premise extraction

[Scope and interpretation](Audit.md#philliblanguagematerialinferencerecovers)

**Earlier basis**  Compare the rule taking a and b together to c with the practice generated from its unary restriction.

**Context only**  [brandom-2000](Bibliography.md#brandom-2000) · [Work](https://pages.jh.edu/rrynasi1/HealeySeminar/literature/Brandom2000ArticulatingReasons.pdf) · Pp. 86–87, discussion of the failure of monotonicity for material inference.

Brandom gives examples where adding information defeats a material inference.

**Assessment**  The extraction here presupposes a monotone practice. Generating from unary licenses recovers them and gives a lower bound. The rule from a and b jointly to c has only identity licenses on singletons, so this bound is strict. The derivation does not cover defeasible practices.

- **local** · [`Language.MaterialInference.recovers`](../PhilLib/Language/MaterialInference.lean#L59) · [Equivalent](Graph.html#PhilLib.Language.MaterialInference.recovers)
- **local** · [`Language.MaterialInference.lower`](../PhilLib/Language/MaterialInference.lean#L68) · [Implies](Graph.html#PhilLib.Language.MaterialInference.lower)
- **local** · [`Language.MaterialInference.singles`](../PhilLib/Language/MaterialInference.lean#L91) · [Equivalent](Graph.html#PhilLib.Language.MaterialInference.singles)
- **local** · [`Language.MaterialInference.jointly_strict`](../PhilLib/Language/MaterialInference.lean#L101) · [Strict](Graph.html#PhilLib.Language.MaterialInference.jointly_strict)

<a id="origin-philliblanguagemonadicintofo_truth"></a>

### From unary descriptions to binary predicates

[Scope and interpretation](Audit.md#philliblanguagemonadicintofo_truth)

**Earlier basis**  Language.Monadic.intoFO, firstOrder and positive_iff.

**Passage**  [goguen-burstall-1992](Bibliography.md#goguen-burstall-1992) · [Work](https://doi.org/10.1145/147508.147524) · [Reading copy](https://courses.grainger.illinois.edu/cs522/sp2016/InstitutionsAbstractModelTheory.pdf) · Definition 1, pp. 101–102, and Appendix A, Examples 66–67 on first-order logic.

The satisfaction condition compares a sentence translated along a signature map with evaluation in the reduct of a target model.

**Assessment**  The monadic translation proves this pattern with explicit environments under binders. Empty binary relations expand every old model, supplying reflection of consequence. Transport of the quantified description uses the previous uniqueness analysis and is specific to this encoding.

- **adapted** · [`Language.Monadic.intoFO_truth`](../PhilLib/Language/FirstOrderBridge.lean#L47)
- **local** · [`Language.Monadic.relational_conservative`](../PhilLib/Language/FirstOrderBridge.lean#L64)
- **local** · [`Language.Monadic.relational_description`](../PhilLib/Language/FirstOrderBridge.lean#L70) · [Equivalent](Graph.html#PhilLib.Language.Monadic.relational_description)

<a id="origin-philliblanguagemonadicno_rival_iff"></a>

### Unique description as quantification

[Scope and interpretation](Audit.md#philliblanguagemonadicno_rival_iff)

**Passage**  [russell-1905](Bibliography.md#russell-1905) · [Work](https://doi.org/10.1093/mind/XIV.4.479) · [Reading copy](https://www.informationphilosopher.com/solutions/philosophers/russell/Mind-1905-On_Denoting.pdf) · pp. 481–482, the uniqueness clause of the quantified analysis. The binder encoding is local.

**Assessment**  The uniqueness rewrite is a binder lemma. The positive and narrow-negative readings implement the quantified analysis by keeping the outer candidate accessible inside the no-rival test.

- **local** · [`Language.Monadic.no_rival_iff`](../PhilLib/Language/DescriptionSyntax.lean#L83)
- **adapted** · [`Language.Monadic.positive_iff`](../PhilLib/Language/DescriptionSyntax.lean#L89) · [Equivalent](Graph.html#PhilLib.Language.Monadic.positive_iff)
- **adapted** · [`Language.Monadic.narrow_iff`](../PhilLib/Language/DescriptionSyntax.lean#L97) · [Equivalent](Graph.html#PhilLib.Language.Monadic.narrow_iff)

<a id="origin-philliblanguagemonadicorders"></a>

### A shared witness or one per individual

[Scope and interpretation](Audit.md#philliblanguagemonadicorders)

**Earlier basis**  Language.Monadic.uniform and dependent under expandRelations.

**Context only**  [feferman-if](Bibliography.md#feferman-if) · [Work](https://math.stanford.edu/~feferman/papers/hintikka_iia.pdf) · Author manuscript, p. 2, dependence of existential choices in a prenex formula.

Feferman describes how an existential response may depend on earlier universal moves in ordinary first-order semantics.

**Assessment**  PhilLib evaluates two first-order binding orders on one binary predicate. One common witness supplies every individual witness. Equality on two elements refutes the converse. This elementary instance uses neither slashed quantifiers nor general strategies.

- **local** · [`Language.Monadic.orders`](../PhilLib/Language/FirstOrderBridge.lean#L89)
- **local** · [`Language.Monadic.quantifier_strict`](../PhilLib/Language/FirstOrderBridge.lean#L97) · [Strict](Graph.html#PhilLib.Language.Monadic.quantifier_strict)

<a id="origin-philliblanguagemonadicrename_eval"></a>

### Renaming under binders

[Scope and interpretation](Audit.md#philliblanguagemonadicrename_eval)

**Earlier basis**  Language.DescriptionSyntax — rename_eval, fresh_conservative.

**Passage**  [goguen-burstall-1992](Bibliography.md#goguen-burstall-1992) · [Work](https://doi.org/10.1145/147508.147524) · [Reading copy](https://courses.grainger.illinois.edu/cs522/sp2016/InstitutionsAbstractModelTheory.pdf) · Definition 1, pp. 101–102, and Appendix A, Examples 66–67.

Goguen and Burstall formulate invariance of satisfaction under changing the signature and taking the corresponding model reduct.

**Assessment**  Here only predicate letters change. Structural induction also handles open formulas by extending the assignment under the existential binder. Interpreting the added letter as empty supplies an expansion of every interpretation and gives conservativity for the unaxiomatized addition.

- **adapted** · [`Language.Monadic.rename_eval`](../PhilLib/Language/DescriptionSyntax.lean#L55)
- **local** · [`Language.Monadic.fresh_conservative`](../PhilLib/Language/DescriptionSyntax.lean#L69)

<a id="origin-philliblanguagemonadicscope_iff"></a>

### Two scopes of negation

[Scope and interpretation](Audit.md#philliblanguagemonadicscope_iff)

**Passage**  [russell-1905](Bibliography.md#russell-1905) · [Work](https://doi.org/10.1093/mind/XIV.4.479) · [Reading copy](https://www.informationphilosopher.com/solutions/philosophers/russell/Mind-1905-On_Denoting.pdf) · p. 490, primary and secondary occurrences in the present king example.

**Assessment**  The example motivates strictness, with Lean adding a common realization and a precise signature for the separating model. Exact agreement under unique satisfaction is a further criterion obtained by varying descriptions.

- **local** · [`Language.Monadic.scope_iff`](../PhilLib/Language/DescriptionSyntax.lean#L106) · [Equivalent](Graph.html#PhilLib.Language.Monadic.scope_iff)
- **adapted** · [`Language.Monadic.narrow_strict`](../PhilLib/Language/DescriptionSyntax.lean#L117) · [Strict](Graph.html#PhilLib.Language.Monadic.narrow_strict)

<a id="origin-philliblanguagepartialdesignationguarded_iff"></a>

### Guarding both scopes

[Scope and interpretation](Audit.md#philliblanguagepartialdesignationguarded_iff)

**Context only**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Lecture I, pp. 48–49 and note 25 on p. 62.

**Assessment**  Once both scopes exempt undefined worlds in the same way, only jointly defined pairs matter. The biconditional depends on matching guards and unrestricted test predicates. Rigidity alone does not select this guard policy.

- **local** · [`Language.PartialDesignation.guarded_iff`](../PhilLib/Language/PartialDesignation.lean#L41) · [Equivalent](Graph.html#PhilLib.Language.PartialDesignation.guarded_iff)

<a id="origin-philliblanguagepartialdesignationrequired_iff"></a>

### Requiring a local bearer

[Scope and interpretation](Audit.md#philliblanguagepartialdesignationrequired_iff)

**Passage**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Lecture I, pp. 48–49, possible nonexistence of Nixon.

**Assessment**  The possible absence of a bearer motivates the disappearing-object witness. The exact extra persistence condition arises from a particular asymmetry between the scope tests, where a narrow evaluation requires designation.

- **local** · [`Language.PartialDesignation.required_iff`](../PhilLib/Language/PartialDesignation.lean#L59) · [Equivalent](Graph.html#PhilLib.Language.PartialDesignation.required_iff)
- **adapted** · [`Language.PartialDesignation.disappearance`](../PhilLib/Language/PartialDesignation.lean#L83) · [Strict](Graph.html#PhilLib.Language.PartialDesignation.disappearance)

<a id="origin-philliblanguagepartialdesignationtotal_iff"></a>

### Total designators and local access

[Scope and interpretation](Audit.md#philliblanguagepartialdesignationtotal_iff)

**Earlier basis**  Embed each bearer with some and compare the universal and identity relations.

**Context only**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Lecture I, pp. 48–49, discussion of the same designatum across worlds and contingent existence.

Kripke distinguishes constancy of designation from necessary existence of the bearer.

**Assessment**  Lean first takes total designation and universal access, making stability the earlier scope comparison. With identity access every total function is stable, even the varying identity function on two worlds. This strictness test depends on changing the access relation.

- **local** · [`Language.PartialDesignation.total_iff`](../PhilLib/Language/PartialDesignation.lean#L97) · [Equivalent](Graph.html#PhilLib.Language.PartialDesignation.total_iff)
- **local** · [`Language.PartialDesignation.local_strict`](../PhilLib/Language/PartialDesignation.lean#L108) · [Strict](Graph.html#PhilLib.Language.PartialDesignation.local_strict)

<a id="origin-philliblanguageprojectionboth_orders"></a>

### Strength and agreement of projection rules

[Scope and interpretation](Audit.md#philliblanguageprojectionboth_orders)

**Earlier basis**  Projection.middle_iff, Both, Forward, Backward and Settled on ordered pairs.

**Passage**  [krahmer-1998](Bibliography.md#krahmer-1998) · [Work](https://pure.uvt.nl/ws/files/759751/presupposition-and-anaphora-book.pdf) · Chapter 4, §§4.2.1–4.2.3, pp. 97–100, strong, middle and weak conjunction.

Krahmer compares the asymmetric table to both symmetric ones. The middle table consults the second argument only after a true first value.

**Assessment**  PhilLib makes the intermediate position precise as strictness for definedness in each direction. The conjunction and disjunction of the two order tests characterize weak and strong definedness. Agreement of the extremes then reduces to agreement between the orders. The claims concern passing a test, without identifying all three functions.

- **local** · [`Language.Projection.both_orders`](../PhilLib/Language/Projection.lean#L90) · [Equivalent](Graph.html#PhilLib.Language.Projection.both_orders)
- **local** · [`Language.Projection.either_order`](../PhilLib/Language/Projection.lean#L97) · [Equivalent](Graph.html#PhilLib.Language.Projection.either_order)
- **adapted** · [`Language.Projection.both_strict`](../PhilLib/Language/Projection.lean#L125) · [Strict](Graph.html#PhilLib.Language.Projection.both_strict)
- **adapted** · [`Language.Projection.forward_strict`](../PhilLib/Language/Projection.lean#L132) · [Strict](Graph.html#PhilLib.Language.Projection.forward_strict)
- **local** · [`Language.Projection.agreement_iff`](../PhilLib/Language/Projection.lean#L139) · [Equivalent](Graph.html#PhilLib.Language.Projection.agreement_iff)

<a id="origin-philliblanguageprojectiondescription_after"></a>

### Partial descriptions in conjunction

[Scope and interpretation](Audit.md#philliblanguageprojectiondescription_after)

**Earlier basis**  Projection.middle_iff and Language.defined_iff applied to assertion and presupposing.

**Passage**  [schlenker-2010](Bibliography.md#schlenker-2010) · [Work](https://www.pgrim.org/panominations/schlenkerpre.pdf) · §3.3, pp. 385–386, conditions (8) and (9a–b).

In the incremental analysis a presupposition must follow from its local context. On the right of a conjunction that context incorporates the first conjunct.

**Assessment**  Lean instantiates the presupposition with unique existence and the other conjunct with a total assertion. In right position the test becomes conditional on assertion truth. In left position it remains unconditional. Both equivalences use middle conjunction and the specified partial description.

- **adapted** · [`Language.Projection.description_after`](../PhilLib/Language/Projection.lean#L151) · [Equivalent](Graph.html#PhilLib.Language.Projection.description_after)
- **adapted** · [`Language.Projection.description_before`](../PhilLib/Language/Projection.lean#L159) · [Equivalent](Graph.html#PhilLib.Language.Projection.description_before)

<a id="origin-philliblanguageprojectioneval_subst"></a>

### Substitution in an ordered fragment

[Scope and interpretation](Audit.md#philliblanguageprojectioneval_subst)

**Passage**  [hodges-2005](Bibliography.md#hodges-2005) · [Work](https://citeseerx.ist.psu.edu/document?doi=daff6a2c8b5c2ce41b3c5dd69dde565ac8409301&repid=rep1&type=pdf) · Indexed manuscript, §1, pp. 3–5, clause (3), Remark 1 and Proposition 2. Page numbers refer to the manuscript.

**Assessment**  The interchangeability test adapts the Fregean cover to one sort of marked occurrence. The valuation lemma is structural. With only positive support observed, negation recovers the other coordinate and distinguishes a false atom from a gappy one.

- **local** · [`Language.Projection.eval_subst`](../PhilLib/Language/ProjectionSyntax.lean#L39)
- **adapted** · [`Language.Projection.substitution_iff`](../PhilLib/Language/ProjectionSyntax.lean#L55) · [Equivalent](Graph.html#PhilLib.Language.Projection.substitution_iff)
- **local** · [`Language.Projection.positive_insufficient`](../PhilLib/Language/ProjectionSyntax.lean#L80)

<a id="origin-philliblanguageprojectionprojection_iff"></a>

### Local satisfaction and pointwise evaluation

[Scope and interpretation](Audit.md#philliblanguageprojectionprojection_iff)

**Passage**  [schlenker-2010](Bibliography.md#schlenker-2010) · [Work](https://www.pgrim.org/panominations/schlenkerpre.pdf) · PDF pp. 6–7, left-to-right processing and computation of the second conjunct’s local context.

**Assessment**  Restricting the second conjunct by the first is iterated through an ordered syntax. The equivalence with definedness at every live world depends on using the corresponding partial evaluator throughout and permitting no accommodation.

- **adapted** · [`Language.Projection.projection_iff`](../PhilLib/Language/ProjectionSyntax.lean#L105) · [Equivalent](Graph.html#PhilLib.Language.Projection.projection_iff)

<a id="origin-philliblanguageprojectionstrong_encode"></a>

### Strong conjunction on support pairs

[Scope and interpretation](Audit.md#philliblanguageprojectionstrong_encode)

**Earlier basis**  SemanticSupport.encode and ManyValued.eval on two atoms.

**Passage**  [krahmer-1998](Bibliography.md#krahmer-1998) · [Work](https://pure.uvt.nl/ws/files/759751/presupposition-and-anaphora-book.pdf) · §4.2.1, p. 97, Definition 4, clause 4.

Krahmer gives separate support conditions for strong conjunction. Both conjuncts must support truth and either can support falsity.

**Assessment**  The two clauses are exactly those checked at each input. The equality to the library's two-atom evaluation is definitional for the chosen encoding. The inputs have disjoint supports and no translation result for other connectives follows.

- **adapted** · [`Language.Projection.strong_encode`](../PhilLib/Language/Projection.lean#L46)

<a id="origin-philliblanguageprojectionupdate_conj"></a>

### Positive updates and order-sensitive licensing

[Scope and interpretation](Audit.md#philliblanguageprojectionupdate_conj)

**Earlier basis**  Projection.update and projection_iff with description_before and description_after.

**Context only**  [schlenker-2010](Bibliography.md#schlenker-2010) · [Work](https://www.pgrim.org/panominations/schlenkerpre.pdf) · §3.3, p. 386, (9b), and §4.1, pp. 388–389.

Schlenker calculates the context of the second conjunct after the first and also discusses how later information can affect judgments of acceptability.

**Assessment**  Positive update here is intersection, so the sequential and commuted updates coincide. Licensing checks presuppositions even when positive support fails. A uniqueness assertion licenses a following description but can come too late in the other order. This witness uses the incremental policy alone.

- **local** · [`Language.Projection.update_conj`](../PhilLib/Language/ProjectionSyntax.lean#L123) · [Equivalent](Graph.html#PhilLib.Language.Projection.update_conj)
- **local** · [`Language.Projection.update_swap`](../PhilLib/Language/ProjectionSyntax.lean#L128) · [Equivalent](Graph.html#PhilLib.Language.Projection.update_swap)
- **local** · [`Language.Projection.license_asymmetry`](../PhilLib/Language/ProjectionSyntax.lean#L134)

<a id="origin-philliblanguageprojectionweak_iff"></a>

### Three projection rules for conjunction

[Scope and interpretation](Audit.md#philliblanguageprojectionweak_iff)

**Passage**  [krahmer-1998](Bibliography.md#krahmer-1998) · [Work](https://pure.uvt.nl/ws/files/759751/presupposition-and-anaphora-book.pdf) · Chapter 4, §§4.2.2–4.2.3, Definitions 6 and 8, and the conjunction clauses of Facts 9 and 10 on PDF p. 109.

**Assessment**  The tables are translated to tests for being defined, eliminating the separate truth and falsity clauses. Reversing the order of a gap and a false conjunct supplies two failures, while two truths and two gaps complete the independence claim.

- **adapted** · [`Language.Projection.weak_iff`](../PhilLib/Language/Projection.lean#L64) · [Equivalent](Graph.html#PhilLib.Language.Projection.weak_iff)
- **adapted** · [`Language.Projection.middle_iff`](../PhilLib/Language/Projection.lean#L77) · [Equivalent](Graph.html#PhilLib.Language.Projection.middle_iff)
- **local** · [`Language.Projection.order_independent`](../PhilLib/Language/Projection.lean#L114) · [Independent](Graph.html#PhilLib.Language.Projection.order_independent)

<a id="origin-philliblanguageprojectionordersadaptive"></a>

### One order or a different order per world

[Scope and interpretation](Audit.md#philliblanguageprojectionordersadaptive)

**Earlier basis**  Compare the quantifiers over worlds and orders and restrict to a singleton context.

**Context only**  [schlenker-2010](Bibliography.md#schlenker-2010) · [Work](https://www.pgrim.org/panominations/schlenkerpre.pdf) · §4.1, pp. 388–389, symmetric readings and the caveat about mutual satisfaction.

Schlenker considers using information on both sides of an expression to compute its local context and discusses a difficulty with mutual support.

**Assessment**  The library quantifies over two presentation orders for a pair of atoms. Strong definedness permits an order per world. A common order requires one of the two directional tests throughout the context. A singleton eliminates that quantifier difference. These are distinct formal alternatives to a full local-context calculation.

- **local** · [`Language.ProjectionOrders.adaptive`](../PhilLib/Language/ProjectionOrders.lean#L56) · [Equivalent](Graph.html#PhilLib.Language.ProjectionOrders.adaptive)
- **local** · [`Language.ProjectionOrders.uniform_iff`](../PhilLib/Language/ProjectionOrders.lean#L78) · [Equivalent](Graph.html#PhilLib.Language.ProjectionOrders.uniform_iff)
- **local** · [`Language.ProjectionOrders.singleton`](../PhilLib/Language/ProjectionOrders.lean#L92) · [Equivalent](Graph.html#PhilLib.Language.ProjectionOrders.singleton)

<a id="origin-philliblanguageprojectionorderspreserves"></a>

### Preservation under strong conjunction

[Scope and interpretation](Audit.md#philliblanguageprojectionorderspreserves)

**Context only**  [schlenker-2010](Bibliography.md#schlenker-2010) · [Work](https://www.pgrim.org/panominations/schlenkerpre.pdf) · PDF pp. 6–7, local context of the second conjunct.

**Assessment**  Left-to-right update motivates one side of the comparison. Preservation of determinate answers under symmetric evaluation and sufficiency of the original licensing test follow from a separate induction that tracks negative as well as positive support.

- **local** · [`Language.ProjectionOrders.preserves`](../PhilLib/Language/ProjectionOrders.lean#L27)
- **local** · [`Language.ProjectionOrders.license`](../PhilLib/Language/ProjectionOrders.lean#L43) · [Implies](Graph.html#PhilLib.Language.ProjectionOrders.license)

<a id="origin-philliblanguageprojectionordersuniform_strict"></a>

### Incompatible orders and negated conjunctions

[Scope and interpretation](Audit.md#philliblanguageprojectionordersuniform_strict)

**Earlier basis**  Pair a world requiring the forward order with a world requiring its reverse, then test the negation of a gap followed by falsity.

**Local basis**  ProjectionOrders.adaptive, uniform_iff and preserves, with Projection.order_independent.

**Assessment**  Combining the two one-sided witnesses in a single two-world context defeats any common order despite success at each world. Separately, gap followed by falsity gains negative support under strong evaluation. Negation transfers this gain to positive support. Neither test concerns a general reordering of nested formulas.

- **local** · [`Language.ProjectionOrders.uniform_strict`](../PhilLib/Language/ProjectionOrders.lean#L105) · [Strict](Graph.html#PhilLib.Language.ProjectionOrders.uniform_strict)
- **local** · [`Language.ProjectionOrders.negated_strict`](../PhilLib/Language/ProjectionOrders.lean#L124) · [Strict](Graph.html#PhilLib.Language.ProjectionOrders.negated_strict)

<a id="origin-philliblanguagerevisiontruthagreed_without_uniform"></a>

### Eventual agreement without a common bound

[Scope and interpretation](Audit.md#philliblanguagerevisiontruthagreed_without_uniform)

**Local basis**  RevisionTruth.run, Uniform and Agreed on a countable Scheme.

**Assessment**  A memory bit permits a signal only on its first arrival. Starting with just one true distant report produces the signal at an arbitrarily late stage, followed by silence.

- **local** · [`Language.RevisionTruth.agreed_without_uniform`](../PhilLib/Language/RevisionTruth.lean#L225)

<a id="origin-philliblanguagerevisiontruthalternates"></a>

### Oscillation and dependence on the initial hypothesis

[Scope and interpretation](Audit.md#philliblanguagerevisiontruthalternates)

**Passage**  [belnap-1982](Bibliography.md#belnap-1982) · [Work](https://citeseerx.ist.psu.edu/document?doi=da3ebe1112ecd5f77bae79e453937dc663d06763&repid=rep1&type=pdf) · Indexed article scan, pp. 104–105 on the arbitrary initial extension and successor rule, p. 110 under Truth-tellers and Liars.

**Assessment**  Belnap explicitly describes retention of the starting value under constant bootstrapping. The alternation, nonsettling and two stability tests use finite successor stages, avoiding any commitment about later limit policies.

- **adapted** · [`Language.RevisionTruth.alternates`](../PhilLib/Language/RevisionTruth.lean#L92)
- **adapted** · [`Language.RevisionTruth.unstable`](../PhilLib/Language/RevisionTruth.lean#L98)
- **attested** · [`Language.RevisionTruth.retains`](../PhilLib/Language/RevisionTruth.lean#L107)
- **adapted** · [`Language.RevisionTruth.teller`](../PhilLib/Language/RevisionTruth.lean#L116)

<a id="origin-philliblanguagerevisiontruthgrounded_uniform"></a>

### Quantifier order in stabilization

[Scope and interpretation](Audit.md#philliblanguagerevisiontruthgrounded_uniform)

**Earlier basis**  RevisionTruth.Uniform, Agreed and Runwise with stage_bound.

**Local basis**  FixedPointTruth.grounded_iff and grows with RevisionTruth.stage_bound.

**Assessment**  A finite stage witnessing either support persists and bounds every corresponding classical run, giving one settling time and verdict for the name. Letting the time depend on the run and then also letting the verdict vary gives the two weaker implications. Only natural-number tails are compared.

- **local** · [`Language.RevisionTruth.grounded_uniform`](../PhilLib/Language/RevisionTruth.lean#L72) · [Implies](Graph.html#PhilLib.Language.RevisionTruth.grounded_uniform)
- **local** · [`Language.RevisionTruth.uniform_agreed`](../PhilLib/Language/RevisionTruth.lean#L81) · [Implies](Graph.html#PhilLib.Language.RevisionTruth.uniform_agreed)
- **local** · [`Language.RevisionTruth.agreed_runwise`](../PhilLib/Language/RevisionTruth.lean#L85) · [Implies](Graph.html#PhilLib.Language.RevisionTruth.agreed_runwise)

<a id="origin-philliblanguagerevisiontruthjump_crisp"></a>

### The classical jump and its partial lower bound

[Scope and interpretation](Audit.md#philliblanguagerevisiontruthjump_crisp)

**Earlier basis**  RevisionTruth.revise, FixedPointTruth.jump_mono and TruthConditions.classical_eval.

**Context only**  [kripke-1975](Bibliography.md#kripke-1975) · [Work](https://www.impan.pl/~kz/truthseminar/Kripke_Outline.pdf) · Pp. 703–704, extension order and monotonicity of the partial valuation operator.

Kripke uses preservation of earlier determinate values to iterate a partial interpretation from below.

**Assessment**  On complementary supports the Lean jump agrees with one classical revision. Equality of the revised hypothesis to the original therefore characterizes bivalent transparency. Induction compares each partial approximation with the same stage of every classical run. Monotonicity of the classical runs is unnecessary.

- **local** · [`Language.RevisionTruth.jump_crisp`](../PhilLib/Language/RevisionTruth.lean#L26)
- **local** · [`Language.RevisionTruth.constant_iff`](../PhilLib/Language/RevisionTruth.lean#L36) · [Equivalent](Graph.html#PhilLib.Language.RevisionTruth.constant_iff)
- **local** · [`Language.RevisionTruth.stage_bound`](../PhilLib/Language/RevisionTruth.lean#L48)

<a id="origin-philliblanguagerevisiontruthreport_delay"></a>

### Stability without grounding

[Scope and interpretation](Audit.md#philliblanguagerevisiontruthreport_delay)

**Earlier basis**  RevisionTruth.exampleScheme and Truth.classical_conflict.

**Passage**  [belnap-1982](Bibliography.md#belnap-1982) · [Work](https://citeseerx.ist.psu.edu/document?doi=da3ebe1112ecd5f77bae79e453937dc663d06763&repid=rep1&type=pdf) · P. 110, Truth-tellers and Liars, indexed text.

Belnap explains why a truth-teller can keep a constant verdict within a construction while the initial choice controls which verdict it keeps.

**Assessment**  The truth-teller gives the counterexample to agreement despite runwise stability. The five-name scheme supplies a common-verdict witness and a report delayed one step. Excluded middle about a liar settles classically without grounding. The liar also blocks joint transparency and bivalence, although each requirement is satisfiable separately.

- **local** · [`Language.RevisionTruth.report_delay`](../PhilLib/Language/RevisionTruth.lean#L140)
- **local** · [`Language.RevisionTruth.excluded_case`](../PhilLib/Language/RevisionTruth.lean#L146)
- **local** · [`Language.RevisionTruth.grounded_strict`](../PhilLib/Language/RevisionTruth.lean#L161) · [Strict](Graph.html#PhilLib.Language.RevisionTruth.grounded_strict)
- **adapted** · [`Language.RevisionTruth.agreed_strict`](../PhilLib/Language/RevisionTruth.lean#L166) · [Strict](Graph.html#PhilLib.Language.RevisionTruth.agreed_strict)
- **local** · [`Language.RevisionTruth.transparency_conflict`](../PhilLib/Language/RevisionTruth.lean#L172) · [Conflict](Graph.html#PhilLib.Language.RevisionTruth.transparency_conflict)

<a id="origin-philliblanguagerevisiontruthreport_stage"></a>

### Unbounded delays along a chain of reports

[Scope and interpretation](Audit.md#philliblanguagerevisiontruthreport_stage)

**Passage**  [campbell-moore-2019](Bibliography.md#campbell-moore-2019) · [Work](https://research-information.bris.ac.uk/ws/portalfiles/portal/173852653/Campbell_Moore2018_Article_ProbabilityForTheRevisionTheor.pdf) · Section 4.1, repository PDF p. 6, Tarski jump and the example of iterating truth over 0 = 0.

**Assessment**  The tower above a true equation inspires the names indexed by natural numbers. The support construction starts with gaps, the revision calculation starts with falsity, and the lack of a uniform finite stage uses an unbounded tower. No transfinite conclusion follows.

- **adapted** · [`Language.RevisionTruth.report_stage`](../PhilLib/Language/RevisionTruth.lean#L188)
- **adapted** · [`Language.RevisionTruth.report_revision`](../PhilLib/Language/RevisionTruth.lean#L198)
- **adapted** · [`Language.RevisionTruth.pointwise_only`](../PhilLib/Language/RevisionTruth.lean#L209)

<a id="origin-philliblanguagesecondaryimplicatureblocked"></a>

### Symmetric alternatives block strengthening

[Scope and interpretation](Audit.md#philliblanguagesecondaryimplicatureblocked)

**Passage**  [sauerland-2004](Bibliography.md#sauerland-2004) · [Work](https://semantics.uchicago.edu/kennedy/classes/w14/implicature/readings/sauerland04.pdf) · Pages 383–384, condition (43) and the ordering of implicatures.

**Assessment**  The consistency check is applied separately to each symmetric candidate. Requiring every world of a nonempty state to satisfy the assertion yields blocking and the witness that some primary exclusions cannot be strengthened.

- **adapted** · [`Language.SecondaryImplicature.blocked`](../PhilLib/Language/SecondaryImplicature.lean#L68) · [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.blocked)
- **adapted** · [`Language.SecondaryImplicature.candidate_strict`](../PhilLib/Language/SecondaryImplicature.lean#L82) · [Strict](Graph.html#PhilLib.Language.SecondaryImplicature.candidate_strict)

<a id="origin-philliblanguagesecondaryimplicaturechoice"></a>

### Consistency with primary inferences

[Scope and interpretation](Audit.md#philliblanguagesecondaryimplicaturechoice)

**Passage**  [sauerland-2004](Bibliography.md#sauerland-2004) · [Work](https://semantics.uchicago.edu/kennedy/classes/w14/implicature/readings/sauerland04.pdf) · Page 383, conditions (42) and (43).

**Assessment**  Testing an individual candidate against all primary inferences reconstructs condition (43) as a world-existence criterion. The bridge to the earlier choice predicate and the loss of an enrichment when rivals are added are separate deductions.

- **local** · [`Language.SecondaryImplicature.choice`](../PhilLib/Language/SecondaryImplicature.lean#L23) · [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.choice)
- **adapted** · [`Language.SecondaryImplicature.consistency_iff`](../PhilLib/Language/SecondaryImplicature.lean#L41) · [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.consistency_iff)
- **local** · [`Language.SecondaryImplicature.singleton`](../PhilLib/Language/SecondaryImplicature.lean#L57)

<a id="origin-philliblanguagesecondaryimplicatureseparately"></a>

### Individual and joint enrichment

[Scope and interpretation](Audit.md#philliblanguagesecondaryimplicatureseparately)

**Earlier basis**  Exclude each of three points separately, then demand a nonempty state outside all three.

**Context only**  [sauerland-2004](Bibliography.md#sauerland-2004) · [Work](https://semantics.uchicago.edu/kennedy/classes/w14/implicature/readings/sauerland04.pdf) · P. 383, clauses (42) and (43).

Sauerland tests each proposed stronger implicature for consistency with the assertion and the complete set of primary implicatures.

**Assessment**  With three singleton alternatives and a tautological assertion, excluding any one leaves two worlds that preserve the primary layer. Excluding all three leaves no world and hence no admissible state. The example tests simultaneous adoption, which the individual consistency condition does not guarantee.

- **local** · [`Language.SecondaryImplicature.separately`](../PhilLib/Language/SecondaryImplicature.lean#L101) · [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.separately)
- **local** · [`Language.SecondaryImplicature.jointly_impossible`](../PhilLib/Language/SecondaryImplicature.lean#L112) · [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.jointly_impossible)

<a id="origin-philliblanguagespeechactsbelief_felicity"></a>

### Candidate norms of assertion

[Scope and interpretation](Audit.md#philliblanguagespeechactsbelief_felicity)

**Passage**  [marsili-2018](Bibliography.md#marsili-2018) · [Work](https://semanticsarchive.net/Archive/mI0Zjc2Y/Assertion.pdf) · Author manuscript, §1, PDF pp. 1–2, KR, TR, BR and the entailments stated directly below the four candidate rules.

**Assessment**  The author explicitly draws both consequences of the knowledge requirement. Identifying assertion felicity with one sincerity condition and deriving the exact relevant-world coverage criterion for the converse depend on PhilLib’s speaker model.

- **local** · [`Language.SpeechActs.belief_felicity`](../PhilLib/Language/SpeechActs.lean#L153) · [Equivalent](Graph.html#PhilLib.Language.SpeechActs.belief_felicity)
- **attested** · [`Language.SpeechActs.knowledge_implies`](../PhilLib/Language/SpeechActs.lean#L160) · [Implies](Graph.html#PhilLib.Language.SpeechActs.knowledge_implies)
- **local** · [`Language.SpeechActs.norms_iff`](../PhilLib/Language/SpeechActs.lean#L166) · [Equivalent](Graph.html#PhilLib.Language.SpeechActs.norms_iff)

<a id="origin-philliblanguagespeechactscommand_iff"></a>

### Authority, force and outcome

[Scope and interpretation](Audit.md#philliblanguagespeechactscommand_iff)

**Passage**  [searle-1976](Bibliography.md#searle-1976) · [Work](https://doi.org/10.1017/S0047404500006837) · [Reading copy](https://pdfcoffee.com/searle-j-a-classification-of-illocutionary-acts-pdf-free.html) · Dimension (5), the example of a general and a private and the discussion of preparatory conditions.

**Assessment**  The role of status motivates adding a Boolean authority test to requests. Strictness, failure of content to settle force and independence from compliance follow from freely combining these fields, without a sociological law about authority.

- **adapted** · [`Language.SpeechActs.command_iff`](../PhilLib/Language/SpeechActs.lean#L72) · [Equivalent](Graph.html#PhilLib.Language.SpeechActs.command_iff)
- **local** · [`Language.SpeechActs.command_strict`](../PhilLib/Language/SpeechActs.lean#L95) · [Strict](Graph.html#PhilLib.Language.SpeechActs.command_strict)
- **local** · [`Language.SpeechActs.content_insufficient`](../PhilLib/Language/SpeechActs.lean#L104)
- **local** · [`Language.SpeechActs.directive_independent`](../PhilLib/Language/SpeechActs.lean#L110) · [Independent](Graph.html#PhilLib.Language.SpeechActs.directive_independent)

<a id="origin-philliblanguagespeechactsknowledge_strict"></a>

### Disagreement of assertion tests in the Ford case

[Scope and interpretation](Audit.md#philliblanguagespeechactsknowledge_strict)

**Earlier basis**  Gettier.Ford.false_lemma, lucky_truth and not_known.

**Passage**  [gettier-1963](Bibliography.md#gettier-1963) · [Work](https://doi.org/10.1093/analys/23.6.121) · [Reading copy](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf) · Pp. 122–123, Case II, especially disjunction (h), indexed text.

Gettier's Smith accepts the Ford disjunction on misleading evidence. Brown's actual location makes it true without Smith knowing it.

**Assessment**  The counterexample to the converse from true belief adapts Case II to relational tests of assertion. The implication and common witness use the defined knowledge test. The four cases for truth and belief also use other propositions in this same model. No claim of a speech act by Smith is required.

- **adapted** · [`Language.SpeechActs.knowledge_strict`](../PhilLib/Language/SpeechActs.lean#L184) · [Strict](Graph.html#PhilLib.Language.SpeechActs.knowledge_strict)
- **local** · [`Language.SpeechActs.norms_independent`](../PhilLib/Language/SpeechActs.lean#L191) · [Independent](Graph.html#PhilLib.Language.SpeechActs.norms_independent)

<a id="origin-philliblanguagespeechactspromise_iff"></a>

### Promises and sincerity

[Scope and interpretation](Audit.md#philliblanguagespeechactspromise_iff)

**Context only**  [searle-1976](Bibliography.md#searle-1976) · [Work](https://doi.org/10.1017/S0047404500006837) · [Reading copy](https://pdfcoffee.com/searle-j-a-classification-of-illocutionary-acts-pdf-free.html) · Dimension (3), expressed psychological state, and the discussion of commissives.

**Assessment**  Distinct sincerity attitudes motivate the vocabulary. Agreement on every content is a test for equality of two selected sets. The four promise cases vary intentions separately from outcomes while retaining the capacity to act.

- **local** · [`Language.SpeechActs.promise_iff`](../PhilLib/Language/SpeechActs.lean#L120) · [Equivalent](Graph.html#PhilLib.Language.SpeechActs.promise_iff)
- **local** · [`Language.SpeechActs.promise_independent`](../PhilLib/Language/SpeechActs.lean#L135) · [Independent](Graph.html#PhilLib.Language.SpeechActs.promise_independent)

<a id="origin-philliblanguagetarskiconservative"></a>

### Consequence after adding a typed truth predicate

[Scope and interpretation](Audit.md#philliblanguagetarskiconservative)

**Earlier basis**  Tarski.hierarchy and Translation.conservative_image.

**Context only**  [tarski-1944](Bibliography.md#tarski-1944) · [Work](https://inters.org/files/tarski1944.pdf) · §9, pp. 349–350, the distinction between object language and metalanguage.

Tarski describes a level at which truth for the lower language is defined, with the latter's sentences available or translatable there.

**Assessment**  The canonical expansion keeps the original valuation and fixes the new predicates by satisfaction. Every original valuation is recovered by reduct. This proves conservativity for translated premises in that class. Adding arbitrary truth axioms or an induction scheme could change the question.

- **local** · [`Language.Tarski.conservative`](../PhilLib/Language/Tarski.lean#L93)

<a id="origin-philliblanguagetarskicopy_truth"></a>

### Checking every T-instance

[Scope and interpretation](Audit.md#philliblanguagetarskicopy_truth)

**Earlier basis**  Section 9 on object language, metalanguage and equivalences of form (T).

**Passage**  [tarski-1944](Bibliography.md#tarski-1944) · [Work](https://inters.org/files/tarski1944.pdf) · §§4 and 9–11, form (T), two languages and recursive satisfaction.

**Assessment**  The canonical disquotation instance realizes the stated T condition. Invariance of lower sentences and the test of equality with a chosen recursive extension use typed copying. Clause adequacy reconstructs the recursive method. Atomic-only failure needs an extra witness.

- **local** · [`Language.Tarski.copy_truth`](../PhilLib/Language/Tarski.lean#L33)
- **local** · [`Language.Tarski.adequate_iff`](../PhilLib/Language/Tarski.lean#L46) · [Equivalent](Graph.html#PhilLib.Language.Tarski.adequate_iff)
- **attested** · [`Language.Tarski.disquote`](../PhilLib/Language/Tarski.lean#L55)
- **adapted** · [`Language.Tarski.clauses_iff`](../PhilLib/Language/Tarski.lean#L62) · [Equivalent](Graph.html#PhilLib.Language.Tarski.clauses_iff)
- **local** · [`Language.Tarski.atomic_strict`](../PhilLib/Language/Tarski.lean#L74) · [Strict](Graph.html#PhilLib.Language.Tarski.atomic_strict)

<a id="origin-philliblanguagetarskirevision_one"></a>

### Classical agreement in a typed fragment

[Scope and interpretation](Audit.md#philliblanguagetarskirevision_one)

**Earlier basis**  Tarski.typed, TruthConditions.classical_eval and FixedPointTruth.transparent_least.

**Context only**  [tarski-1944](Bibliography.md#tarski-1944) · [Work](https://inters.org/files/tarski1944.pdf) · §9, p. 350, iterating the distinction between object language and metalanguage.

A language whose resources define truth for a lower level can itself become the object language at the next level.

**Assessment**  Here the named texts contain only lower-level atoms. Their evaluation ignores every hypothesis about the new predicate, even one with simultaneous positive and negative support. One classical revision therefore settles them. Transparency forces a unique valuation and the least fixed point realizes it. The comparison joins separate semantic constructions.

- **local** · [`Language.Tarski.revision_one`](../PhilLib/Language/Tarski.lean#L99)
- **local** · [`Language.Tarski.partial_copy`](../PhilLib/Language/Tarski.lean#L104)
- **local** · [`Language.Tarski.unique_fixed`](../PhilLib/Language/Tarski.lean#L112) · [Equivalent](Graph.html#PhilLib.Language.Tarski.unique_fixed)
- **local** · [`Language.Tarski.least_typed`](../PhilLib/Language/Tarski.lean#L120)

<a id="origin-philliblanguagetransmissiondescriptive_agreement"></a>

### Identification by an associated description

[Scope and interpretation](Audit.md#philliblanguagetransmissiondescriptive_agreement)

**Earlier basis**  Lecture II, pp. 81–82 on Feynman and pp. 96–97 on transmission.

**Passage**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Lecture II, pp. 81–82 on Feynman, pp. 83–84 on Gödel and Schmidt and pp. 96–97 on transmission.

**Assessment**  The mistaken relay adapts the Gödel–Schmidt pattern of positive misidentification, which is stronger than merely lacking a unique description. The general agreement and conflict tests use rooted chains or separate satisfiability premises. PhilLib stipulates accepted links and a single identifying condition.

- **local** · [`Language.Transmission.descriptive_agreement`](../PhilLib/Language/Transmission.lean#L97) · [Equivalent](Graph.html#PhilLib.Language.Transmission.descriptive_agreement)
- **local** · [`Language.Transmission.descriptive_conflict`](../PhilLib/Language/Transmission.lean#L111) · [Conflict](Graph.html#PhilLib.Language.Transmission.descriptive_conflict)
- **adapted** · [`Language.Transmission.mistaken_borrower`](../PhilLib/Language/Transmission.lean#L124) · [Conflict](Graph.html#PhilLib.Language.Transmission.mistaken_borrower)

<a id="origin-philliblanguagetransmissionlocal_iff"></a>

### Rooted transmission and converging origins

[Scope and interpretation](Audit.md#philliblanguagetransmissionlocal_iff)

**Earlier basis**  Transmission.Origin, Rooted and Coherent, using propagation and choice of originating objects.

**Context only**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Lecture II, pp. 93 and 96–97, the causal connection caveat and the baptism passage.

Kripke requires an intention to preserve the earlier use's reference in transmission and warns that a causal connection by itself need not suffice.

**Assessment**  The graph preselects links expected to preserve reference. With a source at every use, origin agreement recovers each local constraint, coherence of converging origins gives existence, and the source fixes the assignment uniquely. A disconnected edge defeats the first converse. These results presuppose successful links.

- **local** · [`Language.Transmission.local_iff`](../PhilLib/Language/Transmission.lean#L52) · [Equivalent](Graph.html#PhilLib.Language.Transmission.local_iff)
- **local** · [`Language.Transmission.rootless_strict`](../PhilLib/Language/Transmission.lean#L61)
- **local** · [`Language.Transmission.realization_iff`](../PhilLib/Language/Transmission.lean#L77) · [Equivalent](Graph.html#PhilLib.Language.Transmission.realization_iff)
- **local** · [`Language.Transmission.assignment_unique`](../PhilLib/Language/Transmission.lean#L89)

<a id="origin-philliblanguagetransmissionpropagation"></a>

### Borrowing through a finite chain

[Scope and interpretation](Audit.md#philliblanguagetransmissionpropagation)

**Passage**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Lecture II, pp. 96–97, initial baptism and the intention to preserve reference.

**Assessment**  The transmission sketch becomes induction from baptisms through finite chains. The step assumes that every accepted link preserves its object. It does not infer that preservation from a speaker’s intention alone.

- **adapted** · [`Language.Transmission.propagation`](../PhilLib/Language/Transmission.lean#L45) · [Implies](Graph.html#PhilLib.Language.Transmission.propagation)

<a id="origin-philliblanguagetransmissiontracking_independent"></a>

### Transmission and direct contribution

[Scope and interpretation](Audit.md#philliblanguagetransmissiontracking_independent)

**Earlier basis**  Transmission.relay and Tracks applied to Character.speaker and rigid singleton descriptions.

**Local basis**  Transmission.relay and Tracks, Character.speaker and singleton descriptions.

**Assessment**  The history test observes actual bearers at two uses. Object and description constructors can each realize the same constant bearer or a change at the second use. All four combinations follow because the contribution type is invisible to this tracking test.

- **local** · [`Language.Transmission.tracking_independent`](../PhilLib/Language/Transmission.lean#L135) · [Independent](Graph.html#PhilLib.Language.Transmission.tracking_independent)

<a id="origin-philliblanguagetruthconditionsclassical_eval"></a>

### Recursion on an interpreted vocabulary

[Scope and interpretation](Audit.md#philliblanguagetruthconditionsclassical_eval)

**Context only**  [davidson-1967](Bibliography.md#davidson-1967) · [Work](https://doi.org/10.1007/BF00485035) · [Reading copy](https://www.uh.edu/~garson/Truth%20and%20Meaning.pdf) · Truth and Meaning, pp. 308–309, recursive truth definition and the meaning of compounds.

**Assessment**  Recursive truth theory motivates compositional clauses. Classical agreement on total consistent inputs and uniqueness of the evaluator follow by induction on the chosen syntax. They leave empirical adequacy open.

- **local** · [`Language.TruthConditions.classical_eval`](../PhilLib/Language/TruthConditions.lean#L29)
- **local** · [`Language.TruthConditions.recursive_iff`](../PhilLib/Language/TruthConditions.lean#L58) · [Equivalent](Graph.html#PhilLib.Language.TruthConditions.recursive_iff)

<a id="origin-philliblanguagetruthconditionsfit_iff"></a>

### Empirical constraints on a lexicon

[Scope and interpretation](Audit.md#philliblanguagetruthconditionsfit_iff)

**Context only**  [davidson-1967](Bibliography.md#davidson-1967) · [Work](https://doi.org/10.1007/BF00485035) · [Reading copy](https://www.uh.edu/~garson/Truth%20and%20Meaning.pdf) · PDF pp. 9–11, empirical testing of a truth theory and radical translation.

**Assessment**  Testing an interpretation against evidence motivates the corpus. The equivalences require complete responses at sampled worlds and the ability to fill in unobserved valuations. They do not establish unique radical translation.

- **local** · [`Language.TruthConditions.fit_iff`](../PhilLib/Language/TruthConditions.lean#L86) · [Equivalent](Graph.html#PhilLib.Language.TruthConditions.fit_iff)
- **local** · [`Language.TruthConditions.interpretable_iff`](../PhilLib/Language/TruthConditions.lean#L104) · [Equivalent](Graph.html#PhilLib.Language.TruthConditions.interpretable_iff)

<a id="origin-philliblanguagetruthconditionsunique_iff"></a>

### Underdetermination by a sample

[Scope and interpretation](Audit.md#philliblanguagetruthconditionsunique_iff)

**Earlier basis**  Record.sample, Fits and the lexicon modified at a single unobserved circumstance.

**Context only**  [davidson-1967](Bibliography.md#davidson-1967) · [Work](https://doi.org/10.1007/BF00485035) · [Reading copy](https://www.uh.edu/~garson/Truth%20and%20Meaning.pdf) · Truth and Meaning, linked PDF pp. 9–10, empirical testing of selected truth conditions.

Davidson treats a theory of meaning as empirically testable through consequences concerning particular sentences.

**Assessment**  In PhilLib every sentence is tested at each sampled point. Assuming a fitting lexicon and at least one atom, flipping unsampled lexical values prevents uniqueness exactly when coverage fails. The two-point strict comparison exhibits the gap between fit and global agreement. The result relies on unrestricted lexica.

- **local** · [`Language.TruthConditions.unique_iff`](../PhilLib/Language/TruthConditions.lean#L114)
- **local** · [`Language.TruthConditions.sample_strict`](../PhilLib/Language/TruthConditions.lean#L136) · [Strict](Graph.html#PhilLib.Language.TruthConditions.sample_strict)

<a id="origin-philliblanguageuptakecommand_iff"></a>

### An obeyed but misunderstood command

[Scope and interpretation](Audit.md#philliblanguageuptakecommand_iff)

**Earlier basis**  Lecture IX, p. 116, securing uptake.

**Passage**  [austin-uptake](Bibliography.md#austin-uptake) · [Work](https://www.danielwharris.com/teaching/364/readings/Austin-HowTo8-9%2B11-12.pdf) · Lecture IX, p. 116, PDF p. 26, uptake and effects.

**Assessment**  Hearing the words and even obtaining the intended outcome can leave the force misunderstood. The example reconstructs the uptake distinction with a finite list of hearings. Its command criterion and invariant content follow from that list.

- **local** · [`Language.Uptake.command_iff`](../PhilLib/Language/Uptake.lean#L59) · [Equivalent](Graph.html#PhilLib.Language.Uptake.command_iff)
- **local** · [`Language.Uptake.content`](../PhilLib/Language/Uptake.lean#L64)
- **adapted** · [`Language.Uptake.misunderstanding`](../PhilLib/Language/Uptake.lean#L69) · [Separates](Graph.html#PhilLib.Language.Uptake.misunderstanding)

<a id="origin-philliblanguageuptakecoordinates"></a>

### Uptake as recognition

[Scope and interpretation](Audit.md#philliblanguageuptakecoordinates)

**Context only**  [austin-uptake](Bibliography.md#austin-uptake) · [Work](https://www.danielwharris.com/teaching/364/readings/Austin-HowTo8-9%2B11-12.pdf) · Lecture IX, p. 116, understanding meaning and force.

**Assessment**  Understanding both content and force motivates the coordinate split. The product test and the characterization of universal recognition by certainty plus a live correct option use PhilLib’s representation of uncertainty. A singleton of incorrect hearings would fail.

- **local** · [`Language.Uptake.coordinates`](../PhilLib/Language/Uptake.lean#L35) · [Equivalent](Graph.html#PhilLib.Language.Uptake.coordinates)
- **local** · [`Language.Uptake.certain_iff`](../PhilLib/Language/Uptake.lean#L46) · [Equivalent](Graph.html#PhilLib.Language.Uptake.certain_iff)

<a id="origin-philliblanguageuptakeindependence"></a>

### Uptake and authority

[Scope and interpretation](Audit.md#philliblanguageuptakeindependence)

**Earlier basis**  Vary authority and recognized force independently in the directive family.

**Context only**  [austin-uptake](Bibliography.md#austin-uptake) · [Work](https://www.danielwharris.com/teaching/364/readings/Austin-HowTo8-9%2B11-12.pdf) · Lecture IX, pp. 115–116, the first effect of an illocutionary act.

Austin links uptake to the hearer's understanding of meaning and force.

**Assessment**  The constructed directive keeps content recognition fixed while varying authority and whether the hearer hears a command or a request. This gives all four verdict combinations and makes the combined test strictly stronger. The model tests intended performances and leaves the status of failed attempts open.

- **local** · [`Language.Uptake.independence`](../PhilLib/Language/Uptake.lean#L77) · [Independent](Graph.html#PhilLib.Language.Uptake.independence)
- **local** · [`Language.Uptake.uptake_strict`](../PhilLib/Language/Uptake.lean#L88) · [Strict](Graph.html#PhilLib.Language.Uptake.uptake_strict)

<a id="origin-philliblanguagedefined_iff"></a>

### Negation and presupposition

[Scope and interpretation](Audit.md#philliblanguagedefined_iff)

**Passage**  [strawson-1950](Bibliography.md#strawson-1950) · [Work](https://doi.org/10.1093/mind/LIX.235.320) · [Reading copy](https://fitelson.org/proseminar/strawson.pdf) · p. 330, the assessment of an utterance about the king of France.

**Assessment**  A failed reference motivates the gap rather than predicate falsity. The implementation extends that response to multiple bearers and compares it with wide negation. Exact definedness and agreement rely on context-free uniqueness in a fixed domain.

- **local** · [`Language.defined_iff`](../PhilLib/Language/Descriptions.lean#L32) · [Equivalent](Graph.html#PhilLib.Language.defined_iff)
- **local** · [`Language.negation_agreement`](../PhilLib/Language/Descriptions.lean#L43) · [Equivalent](Graph.html#PhilLib.Language.negation_agreement)
- **adapted** · [`Language.gap`](../PhilLib/Language/Descriptions.lean#L54)

<a id="origin-philliblanguageextensional_iff"></a>

### Tests of a guise

[Scope and interpretation](Audit.md#philliblanguageextensional_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [frege-1892](Bibliography.md#frege-1892) · [Work](https://www.ub.edu/grc_logos/wp-content/uploads/files_publication/1263459298-Sense%26Reference.pdf) · Kölbel translation, PDF pp. 3 and 7, the two stars and identity of thought.

Frege distinguishes the modes of presentation of the same astronomical object and describes possible disagreement in judgments made under those presentations.

**Assessment**  The Venus test adapts this to a recognition verdict on guises, without implementing a semantics of thought. Factorization through an object predicate is a general construction on any denotation map. On objects outside the image it can assign false.

- **local** · [`Language.extensional_iff`](../PhilLib/Language/Boundaries.lean#L17) · [Equivalent](Graph.html#PhilLib.Language.extensional_iff)
- **adapted** · [`Language.guise_strict`](../PhilLib/Language/Boundaries.lean#L22) · [Strict](Graph.html#PhilLib.Language.guise_strict)

<a id="origin-philliblanguagenecessary_identity"></a>

### Identity across worlds

[Scope and interpretation](Audit.md#philliblanguagenecessary_identity)

**Passage**  [kripke-1980](Bibliography.md#kripke-1980) · [Work](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Preface, pp. 3–4, necessary identity for co-referring rigid designators.

**Assessment**  The conditional necessity thesis for co-referring rigid terms is explicit. Total functions into a fixed domain implement the test. The Boolean countermodel illustrates what can happen without rigidity, independently of whether ordinary names are rigid.

- **attested** · [`Language.necessary_identity`](../PhilLib/Language/Reference.lean#L19)
- **adapted** · [`Language.contingent_coreference`](../PhilLib/Language/Reference.lean#L24)

<a id="origin-philliblanguagesubstitutable"></a>

### Co-reference and recognition

[Scope and interpretation](Audit.md#philliblanguagesubstitutable)

**Passage**  [frege-1892](Bibliography.md#frege-1892) · [Work](https://www.ub.edu/grc_logos/wp-content/uploads/files_publication/1263459298-Sense%26Reference.pdf) · Original p. 27, evening and morning star example, in the Kölbel translation.

**Assessment**  Substitution for predicates already defined on objects follows by equality. The recognition example borrows Frege’s co-referring names and adds an asymmetric response. Failure to factor through reference concerns that test.

- **local** · [`Language.substitutable`](../PhilLib/Language/Reference.lean#L32)
- **adapted** · [`Language.Venus.recognition_not_extensional`](../PhilLib/Language/Reference.lean#L49)

<a id="origin-philliblanguagethe_iff"></a>

### Russellian scope

[Scope and interpretation](Audit.md#philliblanguagethe_iff)

**Passage**  [russell-1905](Bibliography.md#russell-1905) · [Work](https://doi.org/10.1093/mind/XIV.4.479) · [Reading copy](https://www.informationphilosopher.com/solutions/philosophers/russell/Mind-1905-On_Denoting.pdf) · pp. 481–482, the father of Charles II, and p. 490, the negated king of France example.

**Assessment**  The text states the empty king verdict with its two occurrences. Reduction at a unique bearer and the disjunction splitting wide negation reconstruct the general argument with predicates over an arbitrary type.

- **adapted** · [`Language.the_iff`](../PhilLib/Language/Reference.lean#L62)
- **adapted** · [`Language.scope_negation`](../PhilLib/Language/Reference.lean#L70)
- **attested** · [`Language.empty_description`](../PhilLib/Language/Reference.lean#L83)

<a id="origin-phillibsemanticsupportgap_iff"></a>

### Shared patterns of support

[Scope and interpretation](Audit.md#phillibsemanticsupportgap_iff)

**Earlier basis**  SemanticSupport.encode and consistent_fixed, using Language.defined_iff, Truth.k3_iff and Vagueness.consistent.

**Context only**  [fraassen-1966](Bibliography.md#fraassen-1966) · [Work](https://homepages.uc.edu/~martinj/History_of_Logic/Aristotle/De_interpretatione/van-fraassen-gaps-and-singular-terms.pdf) · p. 487, definition 10 and the two classical valuations of the sentence containing the empty name.

Van Fraassen assigns truth or falsity on unanimity among classical valuations. Disagreement in the table leaves an atomic sentence without either value.

**Assessment**  The support encoding makes a gap equivalent to failure of exhaustiveness. Disjointness excludes the other negation fixed point, a glut. Thus failed unique existence in the separate presuppositional semantics and disagreement across a nonempty space of precisifications each characterize fixed points. Unique existence and consistency are supplied by the respective PhilLib models.

- **local** · [`SemanticSupport.gap_iff`](../PhilLib/Language/Support.lean#L26) · [Equivalent](Graph.html#PhilLib.SemanticSupport.gap_iff)
- **local** · [`SemanticSupport.presupposition_gap`](../PhilLib/Language/Support.lean#L30) · [Equivalent](Graph.html#PhilLib.SemanticSupport.presupposition_gap)
- **local** · [`SemanticSupport.consistent_fixed`](../PhilLib/Language/Support.lean#L35) · [Equivalent](Graph.html#PhilLib.SemanticSupport.consistent_fixed)
- **local** · [`SemanticSupport.description_fixed`](../PhilLib/Language/Support.lean#L41) · [Equivalent](Graph.html#PhilLib.SemanticSupport.description_fixed)
- **local** · [`SemanticSupport.borderline_fixed`](../PhilLib/Language/Support.lean#L48) · [Equivalent](Graph.html#PhilLib.SemanticSupport.borderline_fixed)

<a id="origin-phillibsemanticsupportnegated_support"></a>

### Information lost by the support pair

[Scope and interpretation](Audit.md#phillibsemanticsupportnegated_support)

**Earlier basis**  SemanticSupport.parts, Vagueness.super_em and Determines.

**Passage**  [fraassen-1966](Bibliography.md#fraassen-1966) · [Work](https://homepages.uc.edu/~martinj/History_of_Logic/Aristotle/De_interpretatione/van-fraassen-gaps-and-singular-terms.pdf) · p. 487, definition 10 and the table for the undefined name b.

In the table neither the atom concerning b nor its negation has a supervalue, yet their disjunction is true on both valuations.

**Assessment**  PhilLib expresses agreement of a proposition and its negation by invariance under swapping supports. It adapts the table by contrasting excluded middle with repetition of the borderline atom. Allowing every intension then isolates the exact case where the two input supports determine disjunctive supertruth, a space with at most one point.

- **local** · [`SemanticSupport.negated_support`](../PhilLib/Language/Support.lean#L56) · [Equivalent](Graph.html#PhilLib.SemanticSupport.negated_support)
- **adapted** · [`SemanticSupport.loses_disjunction`](../PhilLib/Language/Support.lean#L67)
- **local** · [`SemanticSupport.truth_functional_iff`](../PhilLib/Language/Support.lean#L78)

<a id="origin-phillibtruthfixed_iff"></a>

### Fixed points and bivalence

[Scope and interpretation](Audit.md#phillibtruthfixed_iff)

**Passage**  [tarski-1944](Bibliography.md#tarski-1944) · [Work](https://inters.org/files/tarski1944.pdf) · Sections 7–8, the antinomy of the liar and semantic closure.

**Assessment**  The classical liar motivates the incompatible triple. The two-coordinate equation and its two possible solutions are library calculations. The trilemma also requires pairwise models, including nonclassical gaps and gluts.

- **local** · [`Truth.fixed_iff`](../PhilLib/Language/Truth.lean#L23) · [Equivalent](Graph.html#PhilLib.Truth.fixed_iff)
- **local** · [`Truth.solutions`](../PhilLib/Language/Truth.lean#L37) · [Equivalent](Graph.html#PhilLib.Truth.solutions)
- **adapted** · [`Truth.liar_trilemma`](../PhilLib/Language/Truth.lean#L50) · [Trilemma](Graph.html#PhilLib.Truth.liar_trilemma)

<a id="origin-phillibtruthk3_iff"></a>

### Solutions under four semantics

[Scope and interpretation](Audit.md#phillibtruthk3_iff)

**Passage**  [hazen-pelletier-2019](Bibliography.md#hazen-pelletier-2019) · [Work](https://www.uni-log.org/prize/Canada.pdf) · PDF pp. 4–6 in the linked version, the liar and its strengthened form, Section 3 on K3 and LP, and Section 4 on FDE.

**Assessment**  The middle values fixed by negation reconstruct the gap and glut responses to the simple liar. PhilLib separately supplies both witnesses of realizability for the classical conflict and classifies solvability over just four logics. A strengthened liar needs another operator.

- **adapted** · [`Truth.k3_iff`](../PhilLib/Language/Truth.lean#L61) · [Equivalent](Graph.html#PhilLib.Truth.k3_iff)
- **adapted** · [`Truth.lp_iff`](../PhilLib/Language/Truth.lean#L69) · [Equivalent](Graph.html#PhilLib.Truth.lp_iff)
- **local** · [`Truth.classical_conflict`](../PhilLib/Language/Truth.lean#L77) · [Conflict](Graph.html#PhilLib.Truth.classical_conflict)
- **local** · [`Truth.solvable_iff`](../PhilLib/Language/Truth.lean#L83) · [Equivalent](Graph.html#PhilLib.Truth.solvable_iff)

<a id="origin-phillibvaguenessboundary"></a>

### Moving sorites boundaries

[Scope and interpretation](Audit.md#phillibvaguenessboundary)

**Passage**  [wright-1975](Bibliography.md#wright-1975) · [Work](https://crispinjwright.com/wp-content/uploads/2019/04/wright-1975-on-the-coherence-of-vague-predicates.pdf) · Page 332 on a heap boundary and PDF pp. 10–14 on tolerance of small changes.

**Assessment**  The heap argument becomes failure of a local step somewhere between two fixed endpoints, without monotonicity or a unique boundary. Varying the cut between precisifications then shows why existence at each index need not supply a uniform witness.

- **adapted** · [`Vagueness.boundary`](../PhilLib/Language/Vagueness.lean#L72)
- **local** · [`Vagueness.no_uniform_boundary`](../PhilLib/Language/Vagueness.lean#L83)

<a id="origin-phillibvaguenessconsistent"></a>

### Disagreement and gaps

[Scope and interpretation](Audit.md#phillibvaguenessconsistent)

**Earlier basis**  Opening discussion of truth over complete precisifications, p. 265.

**Passage**  [fine-1975](Bibliography.md#fine-1975) · [Work](https://doi.org/10.1007/BF00485047) · [Reading copy](https://semantics.uchicago.edu/kennedy/classes/s06/readings/fine75.pdf) · P. 265, introduction and §3 on truth over complete precisifications.

**Assessment**  Unanimity over complete precisifications supplies the borderline test, rendered as opposing witnesses. No gluts requires an inhabited family. With no indices both universal claims hold, so neither a gap nor disagreement occurs.

- **local** · [`Vagueness.consistent`](../PhilLib/Language/Vagueness.lean#L26)
- **adapted** · [`Vagueness.borderline_iff`](../PhilLib/Language/Vagueness.lean#L31) · [Equivalent](Graph.html#PhilLib.Vagueness.borderline_iff)

<a id="origin-phillibvaguenesskleene_implies_super"></a>

### Disjunction under two evaluations

[Scope and interpretation](Audit.md#phillibvaguenesskleene_implies_super)

**Earlier basis**  Definition 10, PDF p. 8, the supervaluation over a model.

**Passage**  [fraassen-1966](Bibliography.md#fraassen-1966) · [Work](https://homepages.uc.edu/~martinj/History_of_Logic/Aristotle/De_interpretatione/van-fraassen-gaps-and-singular-terms.pdf) · Definition 10 and discussion of tautologies, PDF pp. 8–9, also the discussion of bivalence and excluded middle on p. 14 of the PDF.

**Assessment**  Truth by unanimity preserves classical excluded middle even for an unsettled sentence. The support comparison, its exact disagreement test and strictness depend on the separate compositional interpretation of disjunction.

- **local** · [`Vagueness.kleene_implies_super`](../PhilLib/Language/Vagueness.lean#L49) · [Implies](Graph.html#PhilLib.Vagueness.kleene_implies_super)
- **adapted** · [`Vagueness.super_em`](../PhilLib/Language/Vagueness.lean#L53)
- **local** · [`Vagueness.disagreement_iff`](../PhilLib/Language/Vagueness.lean#L57) · [Equivalent](Graph.html#PhilLib.Vagueness.disagreement_iff)
- **local** · [`Vagueness.disjunction_strict`](../PhilLib/Language/Vagueness.lean#L64) · [Strict](Graph.html#PhilLib.Vagueness.disjunction_strict)

<a id="origin-phillibvaguenesssorites"></a>

### Three requirements of the sorites

[Scope and interpretation](Audit.md#phillibvaguenesssorites)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [fine-1975](Bibliography.md#fine-1975) · [Work](https://doi.org/10.1007/BF00485047) · [Reading copy](https://semantics.uchicago.edu/kennedy/classes/s06/readings/fine75.pdf) · §4, p. 285, the second objection and the million-hair inference.

Fine presents the inference from baldness with no hairs and preservation when one hair is added to baldness with a million hairs. He distinguishes its classical validity from the status of its premises.

**Assessment**  The trilemma adapts the inference to every positive finite length and adds witnesses satisfying each pair of demands. Minimality follows in PhilLib by treating the entire forward tolerance condition as one commitment alongside the two endpoint claims.

- **adapted** · [`Vagueness.sorites`](../PhilLib/Language/Boundaries.lean#L36) · [Trilemma](Graph.html#PhilLib.Vagueness.sorites)
- **local** · [`Vagueness.sorites_minimal`](../PhilLib/Language/Boundaries.lean#L46) · [MinimalConflict](Graph.html#PhilLib.Vagueness.sorites_minimal)

<a id="origin-phillibvaguenessuniform_strict"></a>

### Variation of the cut

[Scope and interpretation](Audit.md#phillibvaguenessuniform_strict)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [fine-1975](Bibliography.md#fine-1975) · [Work](https://doi.org/10.1007/BF00485047) · [Reading copy](https://semantics.uchicago.edu/kennedy/classes/s06/readings/fine75.pdf) · §4, pp. 285–286, reply to the sorites objection and the shifting witness.

Fine explains how the existence of a transition can be true even though the hair count witnessing it varies between complete specifications.

**Assessment**  The distinction becomes a strict implication between two orders of quantification. A common cut works in each reading. Two readings with transitions at zero and one separate the converse, and identical readings witness compatibility. The construction represents variation in specifications without modeling ignorance.

- **adapted** · [`Vagueness.uniform_strict`](../PhilLib/Language/Boundaries.lean#L52) · [Strict](Graph.html#PhilLib.Vagueness.uniform_strict)

<a id="origins-law"></a>

## Law

[Authority under serious injustice](Derivations.md#origin-phillibrecognitionauthority_strict) · [Defeated and surviving directives](Derivations.md#origin-phillibrecognitionauthority_strict_iff) · [Authority and collateral reasons for performing the act](Derivations.md#origin-phillibrecognitioncollateral_iff) · [Validity and incorporation](Derivations.md#origin-phillibrecognitionincorporation_iff) · [Proper narrowing of readings](Derivations.md#origin-phillibstatutenarrowing_iff) · [Opposed holdings](Derivations.md#origin-phillibstatuteopposed_conflict) · [Restrictions on plausible readings](Derivations.md#origin-phillibstatutescope_iff)

<a id="origin-phillibrecognitionauthority_strict"></a>

### Authority under serious injustice

[Scope and interpretation](Audit.md#phillibrecognitionauthority_strict)

**Earlier basis**  Response to question 96, article 4, two kinds of unjust laws.

**Context only**  [aquinas-law](Bibliography.md#aquinas-law) · [Work](https://www.newadvent.org/summa/2096.htm#article4) · Summa Theologiae I–II, q. 96, a. 4, response on the two forms of injustice.

**Assessment**  Aquinas distinguishes defects of human justice from violations of divine law. The model separates pedigree, moral qualification and authority through stipulated filters. Their strictness, pointwise failure test, coincidence criterion and compatible extensions compare these filters while leaving their normative grounds open.

- **local** · [`Recognition.authority_strict`](../PhilLib/Law/Validity.lean#L62) · [Strict](Graph.html#PhilLib.Recognition.authority_strict)
- **local** · [`Recognition.unjust_iff`](../PhilLib/Law/Validity.lean#L66) · [Equivalent](Graph.html#PhilLib.Recognition.unjust_iff)
- **local** · [`Recognition.agreement_iff`](../PhilLib/Law/Validity.lean#L74) · [Equivalent](Graph.html#PhilLib.Recognition.agreement_iff)
- **local** · [`Recognition.overlap`](../PhilLib/Law/Validity.lean#L86) · [Compatible](Graph.html#PhilLib.Recognition.overlap)

<a id="origin-phillibrecognitionauthority_strict_iff"></a>

### Defeated and surviving directives

[Scope and interpretation](Audit.md#phillibrecognitionauthority_strict_iff)

**Local basis**  System, Authority and Comparison.Strict.

**Assessment**  The converse witness identifies a defeated directive and realizability supplies a surviving one.

- **local** · [`Recognition.authority_strict_iff`](../PhilLib/Law/Validity.lean#L152)

<a id="origin-phillibrecognitioncollateral_iff"></a>

### Authority and collateral reasons for performing the act

[Scope and interpretation](Audit.md#phillibrecognitioncollateral_iff)

**Passage**  [aquinas-law](Bibliography.md#aquinas-law) · [Work](https://www.newadvent.org/summa/2096.htm#article4) · I–II, q. 96, a. 4, response and reply to objection 3 concerning injustice, avoiding disturbance and prohibited acts.

**Assessment**  Aquinas allows reasons to comply to avert disturbance but excludes acts prohibited by divine law. The grave-defect case encodes that distinction by letting a bar defeat a collateral reason. Exact agreement with authority, the stronger requirement and the four independent cases use added priority and variation assumptions.

- **adapted** · [`Recognition.collateral_iff`](../PhilLib/Law/Validity.lean#L106) · [Equivalent](Graph.html#PhilLib.Recognition.collateral_iff)
- **local** · [`Recognition.practical_iff`](../PhilLib/Law/Validity.lean#L116) · [Equivalent](Graph.html#PhilLib.Recognition.practical_iff)
- **local** · [`Recognition.collateral_strict`](../PhilLib/Law/Validity.lean#L129) · [Strict](Graph.html#PhilLib.Recognition.collateral_strict)
- **local** · [`Recognition.practical_independent`](../PhilLib/Law/Validity.lean#L139) · [Independent](Graph.html#PhilLib.Recognition.practical_independent)

<a id="origin-phillibrecognitionincorporation_iff"></a>

### Validity and incorporation

[Scope and interpretation](Audit.md#phillibrecognitionincorporation_iff)

**Context only**  [hart-1958](Bibliography.md#hart-1958) · [Work](https://legal-wires.com/content/files/2024/11/Hart.pdf) · Part I, constitutional moral restrictions and explicit legal provisions, PDF p. 8.

**Assessment**  Hart allows moral qualifications to enter through legal provisions. Here every qualification acts conjunctively on antecedent pedigree. Equality and exclusion follow by unpacking that choice, strictness needs a retained and a rejected rule, and incompatible exact extensions require an actual rejection.

- **local** · [`Recognition.incorporation_iff`](../PhilLib/Law/Validity.lean#L30) · [Equivalent](Graph.html#PhilLib.Recognition.incorporation_iff)
- **local** · [`Recognition.exclusion_iff`](../PhilLib/Law/Validity.lean#L36) · [Equivalent](Graph.html#PhilLib.Recognition.exclusion_iff)
- **local** · [`Recognition.pedigree_strict`](../PhilLib/Law/Validity.lean#L42) · [Strict](Graph.html#PhilLib.Recognition.pedigree_strict)
- **local** · [`Recognition.incorporation_conflict`](../PhilLib/Law/Validity.lean#L49) · [Conflict](Graph.html#PhilLib.Recognition.incorporation_conflict)

<a id="origin-phillibstatutenarrowing_iff"></a>

### Proper narrowing of readings

[Scope and interpretation](Audit.md#phillibstatutenarrowing_iff)

**Local basis**  Method, Secure and scope_iff.

**Assessment**  The narrower set itself separates the tests. Conversely a lost answer exposes a reading outside that set.

- **local** · [`Statute.narrowing_iff`](../PhilLib/Law/Interpretation.lean#L86)

<a id="origin-phillibstatuteopposed_conflict"></a>

### Opposed holdings

[Scope and interpretation](Audit.md#phillibstatuteopposed_conflict)

**Earlier basis**  Select the extension of one method itself as the test issue.

**Context only**  [appeals-1889](Bibliography.md#appeals-1889) · [Work](https://www.nycourts.gov/reporter/archives/riggs_palmer.htm) · Riggs v. Palmer, 115 N.Y. 506, Earl at 509–511 and Gray dissenting at 516–520.

Earl appeals to the purpose of succession law. Gray disputes judicial power to change the statutory disposition.

**Assessment**  The Boolean purpose and intent filters are hypothetical and do not assign actual-intent reasoning to Gray. Opposite secure outcomes conflict for a single nonempty method. With all questions expressible, overlap exactly precludes opposed verdicts across methods. The two filters are independent as predicates on questions.

- **local** · [`Statute.opposed_conflict`](../PhilLib/Law/Interpretation.lean#L55) · [Conflict](Graph.html#PhilLib.Statute.opposed_conflict)
- **local** · [`Statute.overlap_iff`](../PhilLib/Law/Interpretation.lean#L65) · [Equivalent](Graph.html#PhilLib.Statute.overlap_iff)
- **local** · [`Statute.purpose_intent`](../PhilLib/Law/Interpretation.lean#L79) · [Independent](Graph.html#PhilLib.Statute.purpose_intent)

<a id="origin-phillibstatutescope_iff"></a>

### Restrictions on plausible readings

[Scope and interpretation](Audit.md#phillibstatutescope_iff)

**Earlier basis**  Earl on purpose, literal language and common-law maxims, compared with Gray’s dissent.

**Context only**  [appeals-1889](Bibliography.md#appeals-1889) · [Work](https://www.nycourts.gov/reporter/archives/riggs_palmer.htm) · Riggs v Palmer, 115 N.Y. 506 (1889), Earl’s opening discussion of legislative intent and Gray’s dissent.

**Assessment**  Earl invokes statutory purpose against the result of literal application, while Gray resists judicial modification. Here purpose can only narrow a nonempty pool. Reversing inclusion under universal testing, recovering the pool by arbitrary issues and the strict example are consequences of this additional restriction.

- **local** · [`Statute.scope_iff`](../PhilLib/Law/Interpretation.lean#L23) · [Equivalent](Graph.html#PhilLib.Statute.scope_iff)
- **local** · [`Statute.complete_iff`](../PhilLib/Law/Interpretation.lean#L29) · [Equivalent](Graph.html#PhilLib.Statute.complete_iff)
- **local** · [`Statute.text_strict`](../PhilLib/Law/Interpretation.lean#L48) · [Strict](Graph.html#PhilLib.Statute.text_strict)

<a id="origins-logic"></a>

## Logic

[Frame conditions for ID and MP](Derivations.md#origin-phillibckid_iff) · [Rules for both argument positions](Derivations.md#origin-phillibckprop_eval) · [Independence of the two conditional extensions](Derivations.md#origin-phillibckselection_independence) · [Thresholds and defeating counterexamples](Derivations.md#origin-phillibclosenessdefeats) · [Attainment and rank semantics](Derivations.md#origin-phillibclosenesslimit_iff) · [A convergent sequence of changes](Derivations.md#origin-phillibclosenessno_minimum) · [No ties without conditional excluded middle](Derivations.md#origin-phillibclosenessno_ties) · [Adding a clause to a reading](Derivations.md#origin-phillibcomparisoncompatiblecongr) · [Substitution and chaining](Derivations.md#origin-phillibcomparisonequivalenteq) · [Changing model representation](Derivations.md#origin-phillibcomparisonequivalentpullback) · [Transport and composition](Derivations.md#origin-phillibcomparisonimpliesunder) · [Deletion witnesses](Derivations.md#origin-phillibcomparisonminimalconflictnot_implies) · [Minimal sufficient families](Derivations.md#origin-phillibcomparisonminimalsufficientsufficient_iff) · [Nonvacuous comparisons](Derivations.md#origin-phillibcomparisonstrictcompatible) · [Conflicts with fixed assumptions](Derivations.md#origin-phillibcomparisonconflictunder_iff) · [Recovering binary and ternary comparisons](Derivations.md#origin-phillibcomparisonconflictunder_iff_minimalconflict) · [Conflict under reinterpretation](Derivations.md#origin-phillibcomparisonconflict_iff_of_instances) · [Two indispensable premises](Derivations.md#origin-phillibcomparisonminimalsufficient_pair_iff) · [Strictness and surviving witnesses](Derivations.md#origin-phillibcomparisonnot_impliesunder_iff) · [Reading validity semantically](Derivations.md#origin-phillibcomparisonnot_implies_iff) · [Inclusion and universal tests](Derivations.md#origin-phillibcomparisonuniversal_iff_subset) · [Three levels of implication](Derivations.md#origin-phillibcounterfactualthreeworldscentered) · [Changing the closest alternatives](Derivations.md#origin-phillibcounterfactualthreeworldsselected) · [When reducing the tests strictly weakens CEM](Derivations.md#origin-phillibcounterfactualcemfor_equivalent) · [Restricted consequents and observational agreement](Derivations.md#origin-phillibcounterfactualcemfor_iff) · [Excluded middle and selection size](Derivations.md#origin-phillibcounterfactualcem_iff_atmostone) · [Limits and ties](Derivations.md#origin-phillibcounterfactualclosest_nonempty) · [Existence at a selected input](Derivations.md#origin-phillibcounterfactualsingle_iff) · [Testing centering and flatness](Derivations.md#origin-phillibcounterfactualuniversal_implies_ranked) · [Rational monotonicity and ranked revision](Derivations.md#origin-phillibdefeasiblecompatible_iff) · [Strict hierarchy of strengthening rules](Derivations.md#origin-phillibdefeasiblepartial_smooth) · [Rational monotonicity and disjunctive rationality](Derivations.md#origin-phillibdefeasiblerational_disjunctive) · [Conditional choice and cumulativity](Derivations.md#origin-phillibdefeasiblerow) · [Minimal alternatives and smoothness](Derivations.md#origin-phillibdefeasiblesmooth_regular) · [Reconstruction and obstruction](Derivations.md#origin-phillibdeterminesiff_factor) · [Disagreement within a fiber](Derivations.md#origin-phillibdeterminesnot_iff) · [Recovery from a fixed observation](Derivations.md#origin-phillibdeterminespullback) · [Composing observations](Derivations.md#origin-phillibdeterminesrefl) · [Three policies on one syntax](Derivations.md#origin-phillibfofreeconsistent_atom) · [Testing a name by self-identity](Derivations.md#origin-phillibfofreenegative_identity) · [Exact side condition on two rules](Derivations.md#origin-phillibfofreeui_iff) · [Quantifier ranges and open assignments](Derivations.md#origin-phillibfoall_iff) · [Identity in an extensional language](Derivations.md#origin-phillibfosubstitutivity) · [Substitution under binders](Derivations.md#origin-phillibfovalue_replace) · [Finite paths and invariant propositions](Derivations.md#origin-phillibframereachpropagate) · [Separating frame demands](Derivations.md#origin-phillibframecollapse_iff) · [Bundled frame conditions](Derivations.md#origin-phillibframes4_iff) · [Single modal schemata](Derivations.md#origin-phillibframet_iff) · [Chain, diamond and fork](Derivations.md#origin-phillibipcclassical_strict) · [The classical boundary](Derivations.md#origin-phillibipcem_dne) · [Reflection of pointed consequence](Derivations.md#origin-phillibipcgoedel_conservative) · [Modal interpretation of implication](Derivations.md#origin-phillibipcinterior_atom) · [Persistence and double negation](Derivations.md#origin-phillibipcpersistence) · [Intermediate frame conditions](Derivations.md#origin-phillibipcprelinearity_iff) · [Intermediate principles as modal frame tests](Derivations.md#origin-phillibipcweak_convergence) · [Actuality as the only feasible option](Derivations.md#origin-phillibinteractionsability_factivity) · [Knowability on a shared frame](Derivations.md#origin-phillibinteractionsfitch_collapse) · [Rankings shared across disciplines](Derivations.md#origin-phillibinteractionsrevision_conditional) · [Strength of S5 on two points](Derivations.md#origin-phillibinteractionss5_s4) · [Shared ties and independent rankings](Derivations.md#origin-phillibinteractionsties_flat) · [The last instant in finite time](Derivations.md#origin-phillibltlfinite_endpoint) · [Repeated truth and stabilization](Derivations.md#origin-phillibltlfinite_limit) · [Oscillation of a truth revision sequence](Derivations.md#origin-phillibltllimit_dual) · [Strict and inclusive futures](Derivations.md#origin-phillibltlprior_eventually) · [Where next can fail](Derivations.md#origin-phillibltltrace_ext) · [Fulfillment and the least solution](Derivations.md#origin-phillibltluntil_step) · [Gluts and a subsingleton vocabulary](Derivations.md#origin-phillibmanyvaluedall_glut) · [Two tests of object-language negation](Derivations.md#origin-phillibmanyvaluedexclusion_iff) · [The four combinations of validity](Derivations.md#origin-phillibmanyvaluedexplosion_iff) · [Valuation tests for two principles](Derivations.md#origin-phillibmanyvaluedexplosion_of_noglut) · [Intersection and union](Derivations.md#origin-phillibmanyvaluedfde_strict_intersection) · [Inclusion of sequent sets](Derivations.md#origin-phillibmanyvaluedidentity) · [When material detachment reintroduces explosion](Derivations.md#origin-phillibmanyvaluedlocal_detach) · [Value restrictions and formulas](Derivations.md#origin-phillibmanyvaluednoglut_eval) · [Structural closure with inconsistent premises](Derivations.md#origin-phillibmanyvaluedpremise_inclusion) · [Positive support and consequence](Derivations.md#origin-phillibmanyvaluedsupports_iff) · [Vocabulary thresholds for strictness and independence](Derivations.md#origin-phillibmanyvaluedtwo_letter_explosion) · [Detachment depends on the conditional](Derivations.md#origin-phillibmixedstandardsclosed) · [Mixed standards on object sequents](Derivations.md#origin-phillibmixedstandardsst_iff) · [Uniform strict and tolerant consequence](Derivations.md#origin-phillibmixedstandardsstrict_iff) · [Bounded maps](Derivations.md#origin-phillibmodalboundedmaplocal_iff) · [Soundness of the Hilbert rules](Derivations.md#origin-phillibmodaleval_propositional) · [Vocabulary extension](Derivations.md#origin-phillibmodalfresh_iff) · [Truth outside the image](Derivations.md#origin-phillibmodalimage_iff) · [Strict extensions and independent theorem sets](Derivations.md#origin-phillibmodalk_kd) · [Two readings of premises](Derivations.md#origin-phillibmodallocal_strict) · [Global premises and necessitation](Derivations.md#origin-phillibmodallocal_to_global) · [Testing a schema with one letter](Derivations.md#origin-phillibmodalpossible_iff) · [Transporting derivations and excluding inclusions](Derivations.md#origin-phillibmodalreplay) · [Uniform substitution](Derivations.md#origin-phillibmodalsubstitution) · [Refuting derivability of T](Derivations.md#origin-phillibmodalvalid_t_iff) · [When a frame validates a calculus](Derivations.md#origin-phillibmodalvalidates_iff) · [Profiles of unary tests](Derivations.md#origin-phillibpredicationpredicate_eq_iff) · [Representing both arguments of a relation](Derivations.md#origin-phillibpredicationrelation_iff) · [Quantification across one edge](Derivations.md#origin-phillibquantifiedbarcan_iff) · [Return paths and the two Barcan schemata](Derivations.md#origin-phillibquantifiedequivalence_iff_return) · [Return paths with an optional outer witness](Derivations.md#origin-phillibquantifiedequivalence_iff_return_if_inhabited) · [Symmetric and directed frames](Derivations.md#origin-phillibquantifiedsymmetric_equivalence) · [A tautological consequent](Derivations.md#origin-phillibrelevancematerial) · [The normal site and the Routley star](Derivations.md#origin-phillibrelevancenormal_iff) · [First-degree correspondence](Derivations.md#origin-phillibrelevancesigned_truth) · [When variables must be shared](Derivations.md#origin-phillibrelevancetwin_pattern) · [Ordinary Boolean operations on factual claims](Derivations.md#origin-phillibrestrictedfitchcomplement) · [Factual learnability without omniscience](Derivations.md#origin-phillibrestrictedfitchlearnable) · [Closure under Moore conjunctions](Derivations.md#origin-phillibrestrictedfitchunrestricted) · [Finite coverage and Boolean operations](Derivations.md#origin-phillibsuccessortestsbooleantestsexcepton) · [Recovering a selection verdict](Derivations.md#origin-phillibsuccessortestsrecoverscem_of_rows) · [Recovering the full row](Derivations.md#origin-phillibsuccessortestsreport_box) · [Iterating future possibility](Derivations.md#origin-phillibtensecollapse_iff) · [Two directions of tense](Derivations.md#origin-phillibtenseconverse_iff) · [What the three tenses cover](Derivations.md#origin-phillibtenseever_iff) · [The exact scope of both tense tests](Derivations.md#origin-phillibtenseisolated_exchange) · [Forward and backward linearity](Derivations.md#origin-phillibtenselin_iff) · [Early and delayed branching](Derivations.md#origin-phillibtimeexamplesdelayed_open) · [Strict temporal comparisons](Derivations.md#origin-phillibtimeexamplesdeterminacy_strict_excludedmiddle) · [Linearity and agreement](Derivations.md#origin-phillibtimedeterminacy_equivalent_collapse) · [Observation windows and temporal succession](Derivations.md#origin-phillibtimeduring_followedby) · [Recoding dated occurrences](Derivations.md#origin-phillibtimeduring_map_iff) · [Historical excluded middle](Derivations.md#origin-phillibtimefuture_em_equivalent_intersection) · [Events on represented histories](Derivations.md#origin-phillibtimepossible_iff) · [Modal tests at two evaluation points](Derivations.md#origin-phillibbox_elim_iff_edge) · [Ordered paths and modal return](Derivations.md#origin-phillibdiamond_mp) · [Normal modal semantics](Derivations.md#origin-phillibnecessitate)

<a id="origin-phillibckid_iff"></a>

### Frame conditions for ID and MP

[Scope and interpretation](Audit.md#phillibckid_iff)

**Earlier basis**  CK.Validates, CK.sound and Counterfactual.closest.

**Passage**  [olivetti-2004](Bibliography.md#olivetti-2004) · [Work](https://arxiv.org/pdf/cs/0407064) · Section 2, table of ID and MP axioms and selection constraints, p. 5.

ID selects only antecedent worlds. MP requires the current world among the selections whenever the antecedent holds there.

**Assessment**  The two correspondences concern validation of an entire extension. Lean derives the reverse directions by assigning one letter to the antecedent and, for MP, another to the chosen set. The rank inequality is an additional consequence for natural-valued distance.

- **adapted** · [`CK.id_iff`](../PhilLib/Logic/ConditionalCalculus.lean#L134) · [Equivalent](Graph.html#PhilLib.CK.id_iff)
- **adapted** · [`CK.mp_iff`](../PhilLib/Logic/ConditionalCalculus.lean#L145) · [Equivalent](Graph.html#PhilLib.CK.mp_iff)
- **local** · [`CK.ranked_mp`](../PhilLib/Logic/ConditionalCalculus.lean#L158) · [Equivalent](Graph.html#PhilLib.CK.ranked_mp)

<a id="origin-phillibckprop_eval"></a>

### Rules for both argument positions

[Scope and interpretation](Audit.md#phillibckprop_eval)

**Passage**  [olivetti-2004](Bibliography.md#olivetti-2004) · [Work](https://arxiv.org/pdf/cs/0407064) · Section 2, pp. 4–5, selection-function semantics and rules RCEA and RCK.

**Assessment**  The soundness argument adapts RCEA and RCK to a curried list of premises. Classical evaluation and the chain lemma are implementation steps. The three short derivations use zero, one and two arguments of this particular rule.

- **local** · [`CK.prop_eval`](../PhilLib/Logic/ConditionalCalculus.lean#L55)
- **local** · [`CK.chain_iff`](../PhilLib/Logic/ConditionalCalculus.lean#L62)
- **adapted** · [`CK.sound`](../PhilLib/Logic/ConditionalCalculus.lean#L81)
- **local** · [`CK.necessitate`](../PhilLib/Logic/ConditionalCalculus.lean#L101)
- **local** · [`CK.consequent`](../PhilLib/Logic/ConditionalCalculus.lean#L105)
- **local** · [`CK.distribution`](../PhilLib/Logic/ConditionalCalculus.lean#L110)

<a id="origin-phillibckselection_independence"></a>

### Independence of the two conditional extensions

[Scope and interpretation](Audit.md#phillibckselection_independence)

**Earlier basis**  CK.id_iff, mp_iff and Counterfactual.ThreeWorlds.distance.

**Context only**  [olivetti-2004](Bibliography.md#olivetti-2004) · [Work](https://arxiv.org/pdf/cs/0407064) · Section 2, p. 5, four combinations of selection constraints.

The authors distinguish CK, each single extension and the joint extension by restrictions on selections.

**Assessment**  Listing four systems leaves independence open. Four policies on a singleton realize the four semantic cases. Soundness transfers the missing axioms to separators of theorem sets, with a tautology and falsity for the other cells. A separate ranked model refutes a specific strengthening instance.

- **local** · [`CK.selection_independence`](../PhilLib/Logic/ConditionalCalculus.lean#L166) · [Independent](Graph.html#PhilLib.CK.selection_independence)
- **local** · [`CK.extensions_independent`](../PhilLib/Logic/ConditionalCalculus.lean#L176) · [Independent](Graph.html#PhilLib.CK.extensions_independent)
- **local** · [`CK.no_strengthening`](../PhilLib/Logic/ConditionalCalculus.lean#L188)

<a id="origin-phillibclosenessdefeats"></a>

### Thresholds and defeating counterexamples

[Scope and interpretation](Audit.md#phillibclosenessdefeats)

**Passage**  [lewis-comparative-1973](Bibliography.md#lewis-comparative-1973) · [Work](https://doi.org/10.1007/BF00262950) · [Reading copy](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility) · Pages 424–425, the seven-foot example and Analysis 3.

**Assessment**  The threshold characterization reconstructs the comparative analysis on a total preorder. The minima consequence follows locally by excluding minimal counterexamples and can hold vacuously without any minimum.

- **adapted** · [`Closeness.defeats`](../PhilLib/Logic/Limit.lean#L43) · [Equivalent](Graph.html#PhilLib.Closeness.defeats)
- **local** · [`Closeness.to_minima`](../PhilLib/Logic/Limit.lean#L57) · [Implies](Graph.html#PhilLib.Closeness.to_minima)

<a id="origin-phillibclosenesslimit_iff"></a>

### Attainment and rank semantics

[Scope and interpretation](Audit.md#phillibclosenesslimit_iff)

**Passage**  [lewis-comparative-1973](Bibliography.md#lewis-comparative-1973) · [Work](https://doi.org/10.1007/BF00262950) · [Reading copy](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility) · Pages 424–425, the seven-foot example and Analysis 3, and p. 428 on the smallest antecedent-permitting sphere.

**Assessment**  The source compares the analyses under attainment. Lean adds a converse test using the false consequent for one antecedent, including the impossible case. Its corollary uses well-ordering of natural ranks.

- **adapted** · [`Closeness.limit_iff`](../PhilLib/Logic/Limit.lean#L65) · [Equivalent](Graph.html#PhilLib.Closeness.limit_iff)
- **local** · [`Closeness.ranked`](../PhilLib/Logic/Limit.lean#L88) · [Equivalent](Graph.html#PhilLib.Closeness.ranked)

<a id="origin-phillibclosenessno_minimum"></a>

### A convergent sequence of changes

[Scope and interpretation](Audit.md#phillibclosenessno_minimum)

**Earlier basis**  Order the alternatives by decreasing natural index and exclude the center from the antecedent.

**Passage**  [lewis-comparative-1973](Bibliography.md#lewis-comparative-1973) · [Work](https://doi.org/10.1007/BF00262950) · [Reading copy](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility) · Pp. 424–425, the height example and Analysis 3.

A feasible antecedent can lack closest worlds. Universal quantification over minima then becomes vacuous while a sufficiently close region must eventually exclude all bad cases.

**Assessment**  Changing the height example to a sequence indexed by natural numbers gives no minimum and a strict comparison with a false consequent as separator. Eventual truth here means truth on a whole tail of that sequence, a discrete version of the threshold condition.

- **adapted** · [`Closeness.no_minimum`](../PhilLib/Logic/Limit.lean#L109)
- **adapted** · [`Closeness.stricter`](../PhilLib/Logic/Limit.lean#L116) · [Strict](Graph.html#PhilLib.Closeness.stricter)
- **adapted** · [`Closeness.eventual`](../PhilLib/Logic/Limit.lean#L124) · [Equivalent](Graph.html#PhilLib.Closeness.eventual)

<a id="origin-phillibclosenessno_ties"></a>

### No ties without conditional excluded middle

[Scope and interpretation](Audit.md#phillibclosenessno_ties)

**Context only**  [lewis-comparative-1973](Bibliography.md#lewis-comparative-1973) · [Work](https://doi.org/10.1007/BF00262950) · [Reading copy](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility) · Pages 421–425, ties in the musical example and rejection of the limit assumption.

**Assessment**  The limit discussion allows strictly improving alternatives. The tie-free sequence and the alternating test inside every qualifying sphere are the library’s own construction. Absence of ties alone leaves attainment open.

- **local** · [`Closeness.no_ties`](../PhilLib/Logic/Limit.lean#L139)
- **local** · [`Closeness.alternating`](../PhilLib/Logic/Limit.lean#L144) · [Separates](Graph.html#PhilLib.Closeness.alternating)

<a id="origin-phillibcomparisoncompatiblecongr"></a>

### Adding a clause to a reading

[Scope and interpretation](Audit.md#phillibcomparisoncompatiblecongr)

**Local basis**  PhilLib.Logic.Comparison definitions and proofs, beginning with PhilLib.Comparison.Compatible.congr.

**Assessment**  Move witnesses and counterexamples through the pointwise implications and split the clause by conjunction elimination.

- **local** · [`Comparison.Compatible.congr`](../PhilLib/Logic/Comparison.lean#L146)
- **local** · [`Comparison.Equivalent.strict_conj_iff`](../PhilLib/Logic/Comparison.lean#L152)
- **local** · [`Comparison.equivalent_and_iff`](../PhilLib/Logic/Comparison.lean#L163)
- **local** · [`Comparison.Strict.congr`](../PhilLib/Logic/Comparison.lean#L169)
- **local** · [`Comparison.Strict.weaker`](../PhilLib/Logic/Comparison.lean#L180)
- **local** · [`Comparison.Separates.weaken`](../PhilLib/Logic/Comparison.lean#L185)

<a id="origin-phillibcomparisonequivalenteq"></a>

### Substitution and chaining

[Scope and interpretation](Audit.md#phillibcomparisonequivalenteq)

**Earlier basis**  Comparison.Equivalent.eq, Implies.trans and Strict.trans.

**Local basis**  Comparison.Equivalent, Implies, Strict and function extensionality.

**Assessment**  Pointwise biconditionals give predicate equality by propositional and function extensionality. Symmetry and composition use the same carrier. Strict composition additionally transports a counterexample and a positive witness.

- **local** · [`Comparison.Equivalent.eq`](../PhilLib/Logic/Comparison.lean#L63)
- **local** · [`Comparison.Equivalent.symm`](../PhilLib/Logic/Comparison.lean#L67)
- **local** · [`Comparison.Equivalent.trans`](../PhilLib/Logic/Comparison.lean#L71)
- **local** · [`Comparison.Implies.trans`](../PhilLib/Logic/Comparison.lean#L110)
- **local** · [`Comparison.Strict.trans`](../PhilLib/Logic/Comparison.lean#L114)

<a id="origin-phillibcomparisonequivalentpullback"></a>

### Changing model representation

[Scope and interpretation](Audit.md#phillibcomparisonequivalentpullback)

**Earlier basis**  Comparison.Implies.pullback, Equivalent.pullback and Separates.pullback.

**Local basis**  Comparison pullbacks along a model map.

**Assessment**  Precomposition carries universal implications and equivalences into a new model class. Lifting a countermodel or both witnesses for strictness uses surjectivity. A map missing a witness can erase strictness.

- **local** · [`Comparison.Equivalent.pullback`](../PhilLib/Logic/Comparison.lean#L81)
- **local** · [`Comparison.Implies.pullback`](../PhilLib/Logic/Comparison.lean#L76)
- **local** · [`Comparison.Separates.pullback`](../PhilLib/Logic/Comparison.lean#L86)
- **local** · [`Comparison.Strict.pullback`](../PhilLib/Logic/Comparison.lean#L93)

<a id="origin-phillibcomparisonimpliesunder"></a>

### Transport and composition

[Scope and interpretation](Audit.md#phillibcomparisonimpliesunder)

**Earlier basis**  Comparison.restrict, ImpliesUnder and EquivalentUnder in Logic.Background.

**Local basis**  Comparison.restrict, ImpliesUnder and EquivalentUnder.

**Assessment**  Unwrapping subtypes gives conditional implication and pointwise equivalence. A stronger background supplies the earlier assumption. Chaining two different restricted implications uses their intersection, which may be empty.

- **local** · [`Comparison.Implies.under`](../PhilLib/Logic/Background.lean#L47)
- **local** · [`Comparison.impliesUnder_iff`](../PhilLib/Logic/Background.lean#L51)
- **local** · [`Comparison.equivalentUnder_iff`](../PhilLib/Logic/Background.lean#L59)
- **local** · [`Comparison.ImpliesUnder.strengthen`](../PhilLib/Logic/Background.lean#L64)
- **local** · [`Comparison.EquivalentUnder.strengthen`](../PhilLib/Logic/Background.lean#L69)
- **local** · [`Comparison.ImpliesUnder.compose`](../PhilLib/Logic/Background.lean#L74)

<a id="origin-phillibcomparisonminimalconflictnot_implies"></a>

### Deletion witnesses

[Scope and interpretation](Audit.md#phillibcomparisonminimalconflictnot_implies)

**Earlier basis**  Definition 1 (MUS) and the monotonicity observation after Definition 2.

**Passage**  [bendik-meel-2021](Bibliography.md#bendik-meel-2021) · [Work](https://doi.org/10.1007/978-3-030-81688-9_15) · [Reading copy](https://www.cs.toronto.edu/~meel/Papers/cav21-bm.pdf) · PDF p. 4, Definitions 1–2 and the monotonicity observation immediately following.

**Assessment**  The proper-subfamily criterion extends the single-deletion argument to indexed constraints under a fixed background. Non-entailment and forced failure at the deleted index follow from a deletion witness and joint impossibility.

- **local** · [`Comparison.MinimalConflict.not_implies`](../PhilLib/Logic/MinimalConflict.lean#L79)
- **adapted** · [`Comparison.MinimalConflict.realizable_iff`](../PhilLib/Logic/MinimalConflict.lean#L67)
- **local** · [`Comparison.MinimalConflict.removalWitness`](../PhilLib/Logic/MinimalConflict.lean#L57)

<a id="origin-phillibcomparisonminimalsufficientsufficient_iff"></a>

### Minimal sufficient families

[Scope and interpretation](Audit.md#phillibcomparisonminimalsufficientsufficient_iff)

**Earlier basis**  Comparison.MinimalSufficient, Comparison.adjoin and Comparison.minimalSufficient_iff_minimalConflict.

**Passage**  [gamba-2021](Bibliography.md#gamba-2021) · [Work](https://ijcai.org/proceedings/2021/0191.pdf) · PDF p. 2, explanation sequence algorithm and correspondence for a literal and its negation.

For the constraint problem the authors relate irredundant explanations of a literal to minimal unsatisfiable subsets obtained by adding its negation, citing Bogaerts and colleagues.

**Assessment**  The reduction is recast for an indexed family and a fixed background. Deleting the new index requires joint realizability of all original premises. The arbitrary retention test and the equivalence for a trilemma use PhilLib’s particular deletion witnesses.

- **local** · [`Comparison.MinimalSufficient.sufficient_iff`](../PhilLib/Logic/MinimalConflict.lean#L86)
- **adapted** · [`Comparison.minimalSufficient_iff_minimalConflict`](../PhilLib/Logic/MinimalConflict.lean#L98)
- **local** · [`Comparison.trilemma_iff_minimalSufficient`](../PhilLib/Logic/MinimalConflict.lean#L202)

<a id="origin-phillibcomparisonstrictcompatible"></a>

### Nonvacuous comparisons

[Scope and interpretation](Audit.md#phillibcomparisonstrictcompatible)

**Earlier basis**  Comparison.Strict, Conflict and Trilemma structures.

**Local basis**  Comparison.Strict, Conflict, Incomparable and Trilemma.

**Assessment**  The antecedent witness gives compatibility in a strict inclusion. Strengthening a conflicting side needs a new witness. Separate models of a conflict refute both directions of implication. Pairwise witnesses justify grouping two commitments against the third.

- **local** · [`Comparison.Strict.compatible`](../PhilLib/Logic/Comparison.lean#L119)
- **local** · [`Comparison.Conflict.strengthen`](../PhilLib/Logic/Comparison.lean#L124)
- **local** · [`Comparison.Conflict.incomparable`](../PhilLib/Logic/Comparison.lean#L131)
- **local** · [`Comparison.Trilemma.combine`](../PhilLib/Logic/Comparison.lean#L138)

<a id="origin-phillibcomparisonconflictunder_iff"></a>

### Conflicts with fixed assumptions

[Scope and interpretation](Audit.md#phillibcomparisonconflictunder_iff)

**Earlier basis**  Comparison.Conflict.restrict_iff and trilemma_iff_conflictUnder.

**Local basis**  Comparison.ConflictUnder, restrict and Trilemma.

**Assessment**  The background restricts both sides. Separate realizability must be checked again after restriction. Fixing the third commitment and conversely dropping it expose the three pairwise witnesses needed for a trilemma.

- **local** · [`Comparison.conflictUnder_iff`](../PhilLib/Logic/Background.lean#L107)
- **local** · [`Comparison.Conflict.restrict_iff`](../PhilLib/Logic/Background.lean#L117)
- **local** · [`Comparison.Trilemma.conflictUnder`](../PhilLib/Logic/Background.lean#L125)
- **local** · [`Comparison.trilemma_iff_conflictUnder`](../PhilLib/Logic/Background.lean#L134)

<a id="origin-phillibcomparisonconflictunder_iff_minimalconflict"></a>

### Recovering binary and ternary comparisons

[Scope and interpretation](Audit.md#phillibcomparisonconflictunder_iff_minimalconflict)

**Earlier basis**  Comparison.pairFamily, tripleFamily and restricted_trilemma_iff_minimalConflict.

**Context only**  [bendik-meel-2021](Bibliography.md#bendik-meel-2021) · [Work](https://doi.org/10.1007/978-3-030-81688-9_15) · [Reading copy](https://www.cs.toronto.edu/~meel/Papers/cav21-bm.pdf) · Section 2, Definition 1 and paragraph after Definition 3, PDF p. 4.

An unsatisfiable subset is minimal under inclusion if deleting any one member restores satisfiability.

**Assessment**  PhilLib encodes two and three commitments by finite index types. Unfolding the omitted positions gives exactly the witnesses in its conflict predicates. The background is held fixed and is never a candidate for deletion. The unrestricted corollary uses the true background.

- **local** · [`Comparison.conflictUnder_iff_minimalConflict`](../PhilLib/Logic/MinimalConflict.lean#L130)
- **local** · [`Comparison.restricted_trilemma_iff_minimalConflict`](../PhilLib/Logic/MinimalConflict.lean#L148)
- **local** · [`Comparison.trilemma_iff_minimalConflict`](../PhilLib/Logic/MinimalConflict.lean#L190)

<a id="origin-phillibcomparisonconflict_iff_of_instances"></a>

### Conflict under reinterpretation

[Scope and interpretation](Audit.md#phillibcomparisonconflict_iff_of_instances)

**Local basis**  PhilLib.Logic.Comparison definitions and proofs, beginning with PhilLib.Comparison.conflict_iff_of_instances.

**Assessment**  Reuse the separate instances, pull any joint witness back to a contradiction and use extensionality for a prescribed verdict.

- **local** · [`Comparison.conflict_iff_of_instances`](../PhilLib/Logic/Comparison.lean#L193)
- **local** · [`Comparison.Conflict.symm`](../PhilLib/Logic/Comparison.lean#L198)
- **local** · [`Comparison.Conflict.transfer`](../PhilLib/Logic/Comparison.lean#L205)
- **local** · [`Comparison.Conflict.strict_of_common`](../PhilLib/Logic/Comparison.lean#L212)
- **local** · [`Comparison.conflict_criterion_iff`](../PhilLib/Logic/Comparison.lean#L218)

<a id="origin-phillibcomparisonminimalsufficient_pair_iff"></a>

### Two indispensable premises

[Scope and interpretation](Audit.md#phillibcomparisonminimalsufficient_pair_iff)

**Local basis**  PhilLib.Logic.MinimalConflict definitions and proofs, beginning with PhilLib.Comparison.minimalSufficient_pair_iff.

**Assessment**  Unpack the Boolean index one deletion at a time and apply the two directions of the restricted equivalence at the retained witnesses.

- **local** · [`Comparison.minimalSufficient_pair_iff`](../PhilLib/Logic/MinimalConflict.lean#L213)
- **local** · [`Comparison.minimalSufficient_pair_iff_of_exact`](../PhilLib/Logic/MinimalConflict.lean#L247)

<a id="origin-phillibcomparisonnot_impliesunder_iff"></a>

### Strictness and surviving witnesses

[Scope and interpretation](Audit.md#phillibcomparisonnot_impliesunder_iff)

**Earlier basis**  Comparison.strictUnder_iff, ImpliesUnder.equivalent_iff and IndependentUnder.forget.

**Local basis**  Comparison relative comparisons on a subtype.

**Assessment**  The counterexample must satisfy the background. Realization supplies compatibility and the positive half of strictness. Excluding all converse counterexamples gives equivalence. A surviving converse counterexample gives strictness only with realization. Forgetting a restriction preserves each of the four independence witnesses.

- **local** · [`Comparison.not_impliesUnder_iff`](../PhilLib/Logic/Background.lean#L55)
- **local** · [`Comparison.ImpliesUnder.compatible`](../PhilLib/Logic/Background.lean#L79)
- **local** · [`Comparison.strictUnder_iff`](../PhilLib/Logic/Background.lean#L85)
- **local** · [`Comparison.ImpliesUnder.equivalent_iff`](../PhilLib/Logic/Background.lean#L95)
- **local** · [`Comparison.ImpliesUnder.strict_iff`](../PhilLib/Logic/Background.lean#L101)
- **local** · [`Comparison.IndependentUnder.forget`](../PhilLib/Logic/Background.lean#L142)

<a id="origin-phillibcomparisonnot_implies_iff"></a>

### Reading validity semantically

[Scope and interpretation](Audit.md#phillibcomparisonnot_implies_iff)

**Local basis**  Comparison.Implies, Separates and Equivalent.

**Assessment**  Classical negation of the universal implication produces an existential counterexample. Mutual implication is simply the two projections of a pointwise biconditional. This gives no decision procedure.

- **local** · [`Comparison.not_implies_iff`](../PhilLib/Logic/Comparison.lean#L100)
- **local** · [`Comparison.equivalent_iff`](../PhilLib/Logic/Comparison.lean#L105)

<a id="origin-phillibcomparisonuniversal_iff_subset"></a>

### Inclusion and universal tests

[Scope and interpretation](Audit.md#phillibcomparisonuniversal_iff_subset)

**Local basis**  PhilLib.Logic.Comparison definitions and proofs, beginning with PhilLib.Comparison.universal_iff_subset.

**Assessment**  Test the implication with the domain itself. Use the constant true test as the joint instance for strictness.

- **local** · [`Comparison.universal_iff_subset`](../PhilLib/Logic/Comparison.lean#L228)
- **local** · [`Comparison.strict_universal_iff`](../PhilLib/Logic/Comparison.lean#L233)

<a id="origin-phillibcounterfactualthreeworldscentered"></a>

### Three levels of implication

[Scope and interpretation](Audit.md#phillibcounterfactualthreeworldscentered)

**Earlier basis**  Counterfactual.ThreeWorlds.distance, strengthening_fails and Comparison.Strict.trans.

**Context only**  [lewis-comparative-1973](Bibliography.md#lewis-comparative-1973) · [Work](https://doi.org/10.1007/BF00262950) · [Reading copy](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility) · Pp. 419–422 on fixed and variable strictness, p. 425 on centering.

Lewis contrasts a fixed strict conditional with a varying range of relevant alternatives and makes each world closest to itself.

**Assessment**  PhilLib fixes all worlds as the strict range and checks centering on its own three-world distance. A contingent actual truth separates ranked from strict implication. A false but possible antecedent separates material from ranked implication. Composition yields the third strict inclusion on that same carrier.

- **local** · [`Counterfactual.ThreeWorlds.centered`](../PhilLib/Logic/Conditionals.lean#L99)
- **local** · [`Counterfactual.ThreeWorlds.strict_to_ranked`](../PhilLib/Logic/Conditionals.lean#L104) · [Strict](Graph.html#PhilLib.Counterfactual.ThreeWorlds.strict_to_ranked)
- **local** · [`Counterfactual.ThreeWorlds.ranked_to_material`](../PhilLib/Logic/Conditionals.lean#L113) · [Strict](Graph.html#PhilLib.Counterfactual.ThreeWorlds.ranked_to_material)
- **local** · [`Counterfactual.ThreeWorlds.strict_to_material`](../PhilLib/Logic/Conditionals.lean#L120) · [Strict](Graph.html#PhilLib.Counterfactual.ThreeWorlds.strict_to_material)

<a id="origin-phillibcounterfactualthreeworldsselected"></a>

### Changing the closest alternatives

[Scope and interpretation](Audit.md#phillibcounterfactualthreeworldsselected)

**Passage**  [lewis-comparative-1973](Bibliography.md#lewis-comparative-1973) · [Work](https://doi.org/10.1007/BF00262950) · [Reading copy](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility) · Pages 421–423, the Verdi and Bizet tie, and Section 3, Fallacies, strengthening.

**Assessment**  One distance table supplies a pair of minima. Their use to defeat excluded middle and the change of selection under strengthening reconstruct two failures discussed separately in the source.

- **local** · [`Counterfactual.ThreeWorlds.selected`](../PhilLib/Logic/Counterfactual.lean#L108)
- **adapted** · [`Counterfactual.ThreeWorlds.not_cem`](../PhilLib/Logic/Counterfactual.lean#L115)
- **adapted** · [`Counterfactual.ThreeWorlds.strengthening_fails`](../PhilLib/Logic/Counterfactual.lean#L122)

<a id="origin-phillibcounterfactualcemfor_equivalent"></a>

### When reducing the tests strictly weakens CEM

[Scope and interpretation](Audit.md#phillibcounterfactualcemfor_equivalent)

**Local basis**  PhilLib.Logic.SelectionMaps and PhilLib.Logic.Counterfactual, proofs of the test-profile criteria.

**Assessment**  Use the profile recovery theorem for equivalence. Failure of determination supplies a distinct pair for the converse countermodel. A singleton selector provides the positive witness even when no antecedent world exists.

- **local** · [`Counterfactual.cemFor_equivalent`](../PhilLib/Logic/SelectionMaps.lean#L42) · [Equivalent](Graph.html#PhilLib.Counterfactual.cemFor_equivalent)
- **local** · [`Counterfactual.cemFor_strict`](../PhilLib/Logic/SelectionMaps.lean#L49) · [Strict](Graph.html#PhilLib.Counterfactual.cemFor_strict)

<a id="origin-phillibcounterfactualcemfor_iff"></a>

### Restricted consequents and observational agreement

[Scope and interpretation](Audit.md#phillibcounterfactualcemfor_iff)

**Local basis**  PhilLib.Logic.Counterfactual definitions and proofs, beginning with PhilLib.Counterfactual.cemFor_iff.

**Assessment**  Keep the selection, antecedent and truth clause fixed. Test a proposed separation using a selector returning the given pair, then reuse the characterization of full conditional excluded middle by at most one alternative. No syntactic completeness claim is made.

- **local** · [`Counterfactual.cemFor_iff`](../PhilLib/Logic/Counterfactual.lean#L149)
- **local** · [`Counterfactual.cemFor_of_cem`](../PhilLib/Logic/Counterfactual.lean#L163)
- **local** · [`Counterfactual.cemFor_pair_iff`](../PhilLib/Logic/Counterfactual.lean#L168)
- **local** · [`Counterfactual.cemFor_recovery_iff`](../PhilLib/Logic/Counterfactual.lean#L182)
- **local** · [`Counterfactual.cemFor_success_iff`](../PhilLib/Logic/Counterfactual.lean#L199)

<a id="origin-phillibcounterfactualcem_iff_atmostone"></a>

### Excluded middle and selection size

[Scope and interpretation](Audit.md#phillibcounterfactualcem_iff_atmostone)

**Context only**  [lewis-1973](Bibliography.md#lewis-1973) · [Work](https://books.google.com/books/about/Counterfactuals.html?id=58uCQgAACAAJ) · p. 58, set-selection semantics and its dependence on the limit assumption.

**Assessment**  Set selection motivates testing excluded middle. Arbitrary singleton tests distinguish two selected points, while an empty selection validates both disjuncts. The equivalence with exact uniqueness uses a separate existence assumption.

- **local** · [`Counterfactual.cem_iff_atMostOne`](../PhilLib/Logic/Counterfactual.lean#L29)
- **local** · [`Counterfactual.cem_iff_unique`](../PhilLib/Logic/Counterfactual.lean#L47)

<a id="origin-phillibcounterfactualclosest_nonempty"></a>

### Limits and ties

[Scope and interpretation](Audit.md#phillibcounterfactualclosest_nonempty)

**Context only**  [lewis-comparative-1973](Bibliography.md#lewis-comparative-1973) · [Work](https://doi.org/10.1007/BF00262950) · [Reading copy](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility) · Pages 420–424, Analyses 1 and 2, ties and the limit assumption.

**Assessment**  Natural ranks guarantee attainment for nonempty inputs. Arbitrary antecedents isolate a tied pair and a singleton consequent distinguishes its members. The resulting equivalence needs both language richness and attainment.

- **local** · [`Counterfactual.closest_nonempty`](../PhilLib/Logic/Counterfactual.lean#L63)
- **local** · [`Counterfactual.cem_all_iff_noTies`](../PhilLib/Logic/Counterfactual.lean#L83)

<a id="origin-phillibcounterfactualsingle_iff"></a>

### Existence at a selected input

[Scope and interpretation](Audit.md#phillibcounterfactualsingle_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [lewis-comparative-1973](Bibliography.md#lewis-comparative-1973) · [Work](https://doi.org/10.1007/BF00262950) · [Reading copy](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility) · Pp. 421–422, Analyses 1 and 2 and the exception for an impossible antecedent.

With a unique closest world the consequent or its negation holds there. Ties can defeat both conditionals.

**Assessment**  The extra existence conjunct is indispensable for arbitrary selections. Universal testing of consequents detects any two different selected points, yet admits an empty selection. The strict comparison uses this empty case and a singleton at the evaluation point. Neither comparison assumes success.

- **local** · [`Counterfactual.single_iff`](../PhilLib/Logic/SelectionMaps.lean#L22) · [Equivalent](Graph.html#PhilLib.Counterfactual.single_iff)
- **local** · [`Counterfactual.single_strict`](../PhilLib/Logic/SelectionMaps.lean#L31) · [Strict](Graph.html#PhilLib.Counterfactual.single_strict)

<a id="origin-phillibcounterfactualuniversal_implies_ranked"></a>

### Testing centering and flatness

[Scope and interpretation](Audit.md#phillibcounterfactualuniversal_implies_ranked)

**Passage**  [stalnaker-1968](Bibliography.md#stalnaker-1968) · [Work](https://philpapers.org/rec/STAATO-10) · p. 104, discussion of selection condition (3) for true antecedents.

**Assessment**  The true-antecedent condition motivates locating the evaluation world among selected worlds for detachment. Separating membership from sole selection, comparing with universal implication and recovering flat ranks use unrestricted predicates and allow ties.

- **local** · [`Counterfactual.universal_implies_ranked`](../PhilLib/Logic/Conditionals.lean#L39) · [Implies](Graph.html#PhilLib.Counterfactual.universal_implies_ranked)
- **adapted** · [`Counterfactual.modus_ponens_iff`](../PhilLib/Logic/Conditionals.lean#L43) · [Equivalent](Graph.html#PhilLib.Counterfactual.modus_ponens_iff)
- **local** · [`Counterfactual.true_antecedent_iff`](../PhilLib/Logic/Conditionals.lean#L53) · [Equivalent](Graph.html#PhilLib.Counterfactual.true_antecedent_iff)
- **local** · [`Counterfactual.universal_iff_flat`](../PhilLib/Logic/Conditionals.lean#L83) · [Equivalent](Graph.html#PhilLib.Counterfactual.universal_iff_flat)

<a id="origin-phillibdefeasiblecompatible_iff"></a>

### Rational monotonicity and ranked revision

[Scope and interpretation](Audit.md#phillibdefeasiblecompatible_iff)

**Earlier basis**  Section 3.4, rule (12), Definition 14 and Lemma 15.

**Passage**  [lehmann-magidor-1992](Bibliography.md#lehmann-magidor-1992) · [Work](https://arxiv.org/pdf/cs/0202022) · §3.4, rule (12), and Definition 14 and Lemma 15, PDF pp. 17 and 19–20.

**Assessment**  Lemma 15 motivates the ranked case, here a single natural-valued row with sets as inputs. The surviving-world test, the characterization under success and the cautious consequence isolate individual selection properties without assuming a full preferential system.

- **local** · [`Defeasible.compatible_iff`](../PhilLib/Logic/Defeasible.lean#L72)
- **local** · [`Defeasible.rational_iff`](../PhilLib/Logic/Defeasible.lean#L79)
- **adapted** · [`Defeasible.ranked_rational`](../PhilLib/Logic/Defeasible.lean#L88)
- **local** · [`Defeasible.rational_cautious`](../PhilLib/Logic/Defeasible.lean#L92) · [Implies](Graph.html#PhilLib.Defeasible.rational_cautious)

<a id="origin-phillibdefeasiblepartial_smooth"></a>

### Strict hierarchy of strengthening rules

[Scope and interpretation](Audit.md#phillibdefeasiblepartial_smooth)

**Earlier basis**  Defeasible.partialOrder and Counterfactual.ThreeWorlds.strengthening_fails.

**Passage**  [lehmann-magidor-1992](Bibliography.md#lehmann-magidor-1992) · [Work](https://arxiv.org/pdf/cs/0202022) · Section 3.4, Definition 13 and Lemma 13 (Makinson), PDF p. 18.

Makinson’s three-state example has a single strict preference. Removing the preferred state makes its defeated rival minimal and defeats rational monotonicity.

**Assessment**  The published states s₀, s₁ and s₂ correspond to some true, none and some false. Each is named by one atom, so every subset of these three states is definable. Excluding s₁ makes s₂ minimal while s₀ survives. Lean reproduces the published failure via a selection criterion. The smoothness lemma and the two strict comparisons on regular choices are separate deductions.

- **local** · [`Defeasible.partial_smooth`](../PhilLib/Logic/Defeasible.lean#L132)
- **attested** · [`Defeasible.partial_not_rational`](../PhilLib/Logic/Defeasible.lean#L141)
- **local** · [`Defeasible.monotone_strict`](../PhilLib/Logic/Defeasible.lean#L153) · [Strict](Graph.html#PhilLib.Defeasible.monotone_strict)
- **local** · [`Defeasible.rational_strict`](../PhilLib/Logic/Defeasible.lean#L165) · [Strict](Graph.html#PhilLib.Defeasible.rational_strict)

**Follow-up**  [`Defeasible.disjunctive_strict`](../PhilLib/Logic/Disjunctive.lean#L53) · [Strict](Graph.html#PhilLib.Defeasible.disjunctive_strict) · [`Defeasible.cumulative_strict`](../PhilLib/Logic/Disjunctive.lean#L61) · [Strict](Graph.html#PhilLib.Defeasible.cumulative_strict)

<a id="origin-phillibdefeasiblerational_disjunctive"></a>

### Rational monotonicity and disjunctive rationality

[Scope and interpretation](Audit.md#phillibdefeasiblerational_disjunctive)

**Passage**  [lehmann-magidor-1992](Bibliography.md#lehmann-magidor-1992) · [Work](https://arxiv.org/pdf/cs/0202022) · Section 3.4, Lemmas 12 and 13, PDF p. 18.

Lehmann and Magidor derive disjunctive rationality for rational relations. Lemma 13 credits Makinson with the converse counterexample on three states with a single preference.

**Assessment**  The minimal choice on the published one-edge model satisfies the disjunction rule. The forward proof uses success and nonempty choice on inhabited inputs. The regular-choice comparison combines this argument with the negative witness. Restricting both sides to cumulative choices adds an explicit background test and a joint witness.

- **adapted** · [`Defeasible.rational_disjunctive`](../PhilLib/Logic/Disjunctive.lean#L22) · [Implies](Graph.html#PhilLib.Defeasible.rational_disjunctive)
- **attested** · [`Defeasible.one_edge`](../PhilLib/Logic/Disjunctive.lean#L42)
- **adapted** · [`Defeasible.disjunctive_strict`](../PhilLib/Logic/Disjunctive.lean#L53) · [Strict](Graph.html#PhilLib.Defeasible.disjunctive_strict)
- **local** · [`Defeasible.cumulative_strict`](../PhilLib/Logic/Disjunctive.lean#L61) · [Strict](Graph.html#PhilLib.Defeasible.cumulative_strict)

<a id="origin-phillibdefeasiblerow"></a>

### Conditional choice and cumulativity

[Scope and interpretation](Audit.md#phillibdefeasiblerow)

**Passage**  [klm-1990](Bibliography.md#klm-1990) · [Work](https://arxiv.org/pdf/cs/0202021) · Rules (4) and (5), Cut and Cautious Monotonicity.

**Assessment**  Cut and cautious monotonicity become opposite inclusions of selected sets because every set is expressible. Equating row acceptance with a conditional and characterizing unrestricted input monotonicity are independent comparisons in this representation.

- **local** · [`Defeasible.row`](../PhilLib/Logic/Defeasible.lean#L44) · [Equivalent](Graph.html#PhilLib.Defeasible.row)
- **local** · [`Defeasible.monotone_iff`](../PhilLib/Logic/Defeasible.lean#L48) · [Equivalent](Graph.html#PhilLib.Defeasible.monotone_iff)
- **adapted** · [`Defeasible.cumulative_iff`](../PhilLib/Logic/Defeasible.lean#L54) · [Equivalent](Graph.html#PhilLib.Defeasible.cumulative_iff)

<a id="origin-phillibdefeasiblesmooth_regular"></a>

### Minimal alternatives and smoothness

[Scope and interpretation](Audit.md#phillibdefeasiblesmooth_regular)

**Earlier basis**  Definitions 7 and 16 and the smoothness argument for cautious monotonicity.

**Passage**  [klm-1990](Bibliography.md#klm-1990) · [Work](https://arxiv.org/pdf/cs/0202021) · Definitions 7 and 16 and Lemma 7, PDF p. 18, soundness for cumulative models.

**Assessment**  The smoothness argument finds minimal competitors, which suffices for nonempty choices and prevents new minima after accepted restrictions. The proof isolates the cut inclusion before recombining the two directions as equality of choices.

- **adapted** · [`Defeasible.smooth_regular`](../PhilLib/Logic/Defeasible.lean#L108)
- **adapted** · [`Defeasible.minimal_cut`](../PhilLib/Logic/Defeasible.lean#L116)
- **adapted** · [`Defeasible.smooth_cumulative`](../PhilLib/Logic/Defeasible.lean#L120)

<a id="origin-phillibdeterminesiff_factor"></a>

### Reconstruction and obstruction

[Scope and interpretation](Audit.md#phillibdeterminesiff_factor)

**Earlier basis**  Determines.iff_factor and Determines.refute in Logic.Determination.

**Local basis**  Determines and the image subtype in Determines.iff_factor.

**Assessment**  Pick a representative for each realized base value. Constancy on fibers makes its target value independent of the choice. Conversely a factorization forces equality, so two different outputs on one fiber refute determination. No extension off the image or priority claim is intended.

- **local** · [`Determines.iff_factor`](../PhilLib/Logic/Determination.lean#L34)
- **local** · [`Determines.refute`](../PhilLib/Logic/Determination.lean#L46)

<a id="origin-phillibdeterminesnot_iff"></a>

### Disagreement within a fiber

[Scope and interpretation](Audit.md#phillibdeterminesnot_iff)

**Local basis**  PhilLib.Logic.Determination definitions and proofs, beginning with PhilLib.Determines.not_iff.

**Assessment**  Negate the universal invariance condition to extract a pair. A supplied discrepancy refutes it directly by transport of truth.

- **local** · [`Determines.not_iff`](../PhilLib/Logic/Determination.lean#L95)
- **local** · [`Determines.refute_verdict`](../PhilLib/Logic/Determination.lean#L105)

<a id="origin-phillibdeterminespullback"></a>

### Recovery from a fixed observation

[Scope and interpretation](Audit.md#phillibdeterminespullback)

**Local basis**  PhilLib.Logic.Determination definitions and proofs, beginning with PhilLib.Determines.pullback.

**Assessment**  Restrict the input maps, split product or function equalities, and construct a predicate by existential quantification over the observation fiber.

- **local** · [`Determines.pullback`](../PhilLib/Logic/Determination.lean#L51)
- **local** · [`Determines.pair_iff`](../PhilLib/Logic/Determination.lean#L56)
- **local** · [`Determines.pointwise_iff`](../PhilLib/Logic/Determination.lean#L64)
- **local** · [`Determines.context_iff`](../PhilLib/Logic/Determination.lean#L71)
- **local** · [`Determines.predicate_iff`](../PhilLib/Logic/Determination.lean#L83)

<a id="origin-phillibdeterminesrefl"></a>

### Composing observations

[Scope and interpretation](Audit.md#phillibdeterminesrefl)

**Context only**  [kim-1993](Bibliography.md#kim-1993) · [Work](https://www.karenbennett.org/_files/ugd/4d77f7_003603ebd11f421e90c4095c65278c90.pdf) · Section II, Weak Supervenience, PDF pp. 5–6 in the book reprint.

**Assessment**  The base agreement requirement motivates a kernel-inclusion relation on functions. Identity, transitivity and preservation by postcomposition follow from equality on a shared domain and leave cross-world comparisons unspecified.

- **local** · [`Determines.refl`](../PhilLib/Logic/Determination.lean#L21)
- **local** · [`Determines.trans`](../PhilLib/Logic/Determination.lean#L24)
- **local** · [`Determines.post`](../PhilLib/Logic/Determination.lean#L29)

<a id="origin-phillibfofreeconsistent_atom"></a>

### Three policies on one syntax

[Scope and interpretation](Audit.md#phillibfofreeconsistent_atom)

**Context only**  [pavlovic-2021](Bibliography.md#pavlovic-2021) · [Work](https://link.springer.com/content/pdf/10.1007/s10992-020-09564-7.pdf) · PDF pp. 1–2, treatments of nondenoting names and the caveat concerning neutral logic.

**Assessment**  The distinction between positive and negative atoms motivates the policies. Consistency, restricted classical evaluation and agreement on full ranges are proved for the chosen total outer interpretation and support operations. The cited treatment brackets the neutral system.

- **local** · [`FO.Free.consistent_atom`](../PhilLib/Logic/Free.lean#L44)
- **local** · [`FO.Free.consistent`](../PhilLib/Logic/Free.lean#L50)
- **local** · [`FO.Free.positive_iff`](../PhilLib/Logic/Free.lean#L62)
- **local** · [`FO.Free.total_agreement`](../PhilLib/Logic/Free.lean#L79)

<a id="origin-phillibfofreenegative_identity"></a>

### Testing a name by self-identity

[Scope and interpretation](Audit.md#phillibfofreenegative_identity)

**Passage**  [assadian-2024](Bibliography.md#assadian-2024) · [Work](https://eprints.whiterose.ac.uk/id/eprint/217947/1/pq.%20Abstraction%2C%20truth%2C%20and%20free%20logic%20.pdf) · Section II, PDF pp. 5–7, the taxonomy of empty terms and self-identity.

**Assessment**  Empty self-identity has the three verdicts of the taxonomy. The biconditionals generalize the test to any term with an outer value, using a separate existence predicate and representing determinacy by absence of a gap.

- **adapted** · [`FO.Free.negative_identity`](../PhilLib/Logic/Free.lean#L90) · [Equivalent](Graph.html#PhilLib.FO.Free.negative_identity)
- **adapted** · [`FO.Free.neutral_identity`](../PhilLib/Logic/Free.lean#L96) · [Equivalent](Graph.html#PhilLib.FO.Free.neutral_identity)
- **attested** · [`FO.Free.empty_name`](../PhilLib/Logic/Free.lean#L102)

<a id="origin-phillibfofreeui_iff"></a>

### Exact side condition on two rules

[Scope and interpretation](Audit.md#phillibfofreeui_iff)

**Earlier basis**  FO.all_iff, FO.instance_iff and the equality and inequality matrices.

**Passage**  [pavlovic-2021](Bibliography.md#pavlovic-2021) · [Work](https://link.springer.com/content/pdf/10.1007/s10992-020-09564-7.pdf) · Section 2, G3pf, Figures 1–2 and the discussion on PDF pp. 4–5.

Existence of the instantiating term is an additional condition on the quantifier rules of positive free logic.

**Assessment**  Lean interprets existence by membership in a chosen inner range. The guarded directions reproduce that restriction. Necessity uses all matrices and outer identity, via inequality for instantiation and equality for generalization. The equivalence of the two safe-term domains follows by composition.

- **adapted** · [`FO.Free.ui_iff`](../PhilLib/Logic/Free.lean#L118) · [Equivalent](Graph.html#PhilLib.FO.Free.ui_iff)
- **adapted** · [`FO.Free.eg_iff`](../PhilLib/Logic/Free.lean#L136) · [Equivalent](Graph.html#PhilLib.FO.Free.eg_iff)
- **local** · [`FO.Free.ui_eg`](../PhilLib/Logic/Free.lean#L148) · [Equivalent](Graph.html#PhilLib.FO.Free.ui_eg)

<a id="origin-phillibfoall_iff"></a>

### Quantifier ranges and open assignments

[Scope and interpretation](Audit.md#phillibfoall_iff)

**Passage**  [kracht-2001](Bibliography.md#kracht-2001) · [Work](https://www.inf.unibz.it/~okutz/resources/counterparts_2000.pdf) · Section 2, discussion immediately after Definition 2.2, linked PDF p. 6.

**Assessment**  Restricting quantification by existence becomes an explicit range predicate in a single model. Reading the universal via absence of a counterexample uses classical logic. No counterpart map or modal step enters.

- **adapted** · [`FO.all_iff`](../PhilLib/Logic/FirstOrder.lean#L70)

<a id="origin-phillibfosubstitutivity"></a>

### Identity in an extensional language

[Scope and interpretation](Audit.md#phillibfosubstitutivity)

**Earlier basis**  FO.instance_iff and the matrix equating the distinguished variable with the weakened second term.

**Local basis**  FO.instance_iff, value_weaken and the equality matrix.

**Assessment**  Agreement under all substitutions implies co-denotation by comparing the bound variable to the shifted second term. Conversely equality of denotations makes the extended assignments coincide. Attitude or opaque contexts are absent.

- **local** · [`FO.substitutivity`](../PhilLib/Logic/FirstOrder.lean#L141)

<a id="origin-phillibfovalue_replace"></a>

### Substitution under binders

[Scope and interpretation](Audit.md#phillibfovalue_replace)

**Earlier basis**  FO.replace, lift, substitute and instantiate.

**Passage**  [from-2017](Bibliography.md#from-2017) · [Work](https://people.compute.dtu.dk/ahfrom/Formalized%20First-Order%20Logic.pdf) · Formalizing Soundness, substitution lemma for terms and formulas, PDF pp. 54–56.

From proves agreement of syntactic substitution with evaluation in an environment updated at the substituted variable.

**Assessment**  The evaluation arguments transfer to typed binders and simultaneous term replacement. Shifting past a fresh variable is a local helper. Arbitrary quantifier ranges, even the empty range, remain fixed in the formula proof. Single instantiation is its specialized instance.

- **adapted** · [`FO.value_replace`](../PhilLib/Logic/FirstOrder.lean#L81)
- **local** · [`FO.value_weaken`](../PhilLib/Logic/FirstOrder.lean#L91)
- **adapted** · [`FO.substitution`](../PhilLib/Logic/FirstOrder.lean#L109)
- **adapted** · [`FO.instance_iff`](../PhilLib/Logic/FirstOrder.lean#L131)

<a id="origin-phillibframereachpropagate"></a>

### Finite paths and invariant propositions

[Scope and interpretation](Audit.md#phillibframereachpropagate)

**Local basis**  PhilLib.Logic.Frames definitions and proofs, beginning with PhilLib.Frame.Reach.propagate.

**Assessment**  Use induction on the given path. Apply propagation to an implication for the backwards rule and to a fixed reachability set for composition and the converse. No symmetry, seriality or finiteness of the frame is assumed.

- **local** · [`Frame.Reach.propagate`](../PhilLib/Logic/Frames.lean#L114)
- **local** · [`Frame.Reach.reflect`](../PhilLib/Logic/Frames.lean#L121)
- **local** · [`Frame.Reach.trans`](../PhilLib/Logic/Frames.lean#L125)
- **local** · [`Frame.Reach.iff_invariants`](../PhilLib/Logic/Frames.lean#L130)

<a id="origin-phillibframecollapse_iff"></a>

### Separating frame demands

[Scope and interpretation](Audit.md#phillibframecollapse_iff)

**Earlier basis**  Frame.collapse_iff and Frame.s4_not_s5.

**Passage**  [benzmuller-2015](Bibliography.md#benzmuller-2015) · [Work](https://arxiv.org/pdf/1507.08717) · Sections 3.2.4 and 3.3.24, Theorems B4 and C24-C, PDF pp. 5 and 12.

A two-point reflexive order with exactly one proper forward edge separates S4 from S5. The equivalence in B4 connects reflexivity plus Euclideanness with the equivalence-relation test.

**Assessment**  The same frame on Bool violates symmetry. The other member independently tests modal collapse against all predicates, excluding proper edges but allowing dead ends. Reflexivity would additionally force identity.

- **local** · [`Frame.collapse_iff`](../PhilLib/Logic/Frames.lean#L90)
- **attested** · [`Frame.s4_not_s5`](../PhilLib/Logic/Frames.lean#L95)

<a id="origin-phillibframes4_iff"></a>

### Bundled frame conditions

[Scope and interpretation](Audit.md#phillibframes4_iff)

**Passage**  [kripke-1963](Bibliography.md#kripke-1963) · [Work](https://doi.org/10.1002/malq.19630090502) · §2, p. 68, normal model structures for S4 and S5.

**Assessment**  The frame classes motivate collecting the two correspondence tests for each system. The S5 converse uses symmetry derived from reflexivity and Euclideanness. Lean does not require a designated point, and validity can be vacuous on an empty type.

- **adapted** · [`Frame.s4_iff`](../PhilLib/Logic/Frames.lean#L75)
- **adapted** · [`Frame.s5_iff`](../PhilLib/Logic/Frames.lean#L80)

<a id="origin-phillibframet_iff"></a>

### Single modal schemata

[Scope and interpretation](Audit.md#phillibframet_iff)

**Earlier basis**  Sections 3.1.1–3.1.5, M, B, D, 4 and 5.

**Passage**  [benzmuller-2015](Bibliography.md#benzmuller-2015) · [Work](https://arxiv.org/pdf/1507.08717) · Section 3.1, Theorems A1–A5, PDF p. 4.

**Assessment**  A1, A3, A2, A4 and A5 match the five Lean results in order. T is called M there. Both presentations vary propositions over all predicates on worlds and test validity everywhere.

- **attested** · [`Frame.t_iff`](../PhilLib/Logic/Frames.lean#L38)
- **attested** · [`Frame.d_iff`](../PhilLib/Logic/Frames.lean#L43)
- **attested** · [`Frame.b_iff`](../PhilLib/Logic/Frames.lean#L53)
- **attested** · [`Frame.four_iff`](../PhilLib/Logic/Frames.lean#L57)
- **attested** · [`Frame.five_iff`](../PhilLib/Logic/Frames.lean#L61)

<a id="origin-phillibipcclassical_strict"></a>

### Chain, diamond and fork

[Scope and interpretation](Audit.md#phillibipcclassical_strict)

**Earlier basis**  IPC.chain, diamond, fork and the two correspondence theorems.

**Context only**  [lavicka-2022](Bibliography.md#lavicka-2022) · [Work](https://moraschini.github.io/files/submitted/weak%20excluded%20middle.pdf) · Section on normal modal logics, PDF p. 17, KC and principal up-directedness.

The paper relates KC to orders in which any two extensions of a point have a common extension.

**Assessment**  The library applies directedness to a four-point diamond and an incompatible fork. It separately uses a proper chain to separate classical validity from prelinearity. The strict comparisons and the conflict include explicit satisfiability witnesses on that fixed carrier.

- **local** · [`IPC.classical_strict`](../PhilLib/Logic/Intuitionistic.lean#L182) · [Strict](Graph.html#PhilLib.IPC.classical_strict)
- **local** · [`IPC.linear_strict`](../PhilLib/Logic/Intuitionistic.lean#L192) · [Strict](Graph.html#PhilLib.IPC.linear_strict)
- **local** · [`IPC.branching_conflict`](../PhilLib/Logic/Intuitionistic.lean#L200) · [Conflict](Graph.html#PhilLib.IPC.branching_conflict)

<a id="origin-phillibipcem_dne"></a>

### The classical boundary

[Scope and interpretation](Audit.md#phillibipcem_dne)

**Earlier basis**  IPC.principal, double_em and persistence.

**Local basis**  IPC persistence, double_em and principal valuations.

**Assessment**  The double negation of excluded middle is forced. Applying elimination gives excluded middle, which conversely decides any given formula. A principal upset detects a nonreversible step. Reversibility allows distinct mutually accessible stages, so identity is stronger than the boundary obtained here.

- **local** · [`IPC.em_dne`](../PhilLib/Logic/Intuitionistic.lean#L99) · [Equivalent](Graph.html#PhilLib.IPC.em_dne)
- **local** · [`IPC.em_iff`](../PhilLib/Logic/Intuitionistic.lean#L107) · [Equivalent](Graph.html#PhilLib.IPC.em_iff)

<a id="origin-phillibipcgoedel_conservative"></a>

### Reflection of pointed consequence

[Scope and interpretation](Audit.md#phillibipcgoedel_conservative)

**Earlier basis**  IPC.embedding and Semantics.Translation.conservative_image.

**Passage**  [almeida-2024](Bibliography.md#almeida-2024) · [Work](https://pure.uva.nl/ws/files/310368946/exad043.pdf) · Gödel–McKinsey–Tarski translation, clauses 1–4 and the algebra of open elements, PDF p. 9.

The translation boxes atoms and implications and treats conjunction and disjunction homomorphically.

**Assessment**  The semantic reconstruction expands each persistent valuation on a fixed preorder to recover pointed consequence in both directions. A valuation rising along a four-stage chain separately shows what goes wrong when the box on implication is omitted.

- **adapted** · [`IPC.goedel_conservative`](../PhilLib/Logic/Goedel.lean#L86)
- **local** · [`IPC.material_fails`](../PhilLib/Logic/Goedel.lean#L94) · [Separates](Graph.html#PhilLib.IPC.material_fails)

<a id="origin-phillibipcinterior_atom"></a>

### Modal interpretation of implication

[Scope and interpretation](Audit.md#phillibipcinterior_atom)

**Passage**  [almeida-2024](Bibliography.md#almeida-2024) · [Work](https://pure.uva.nl/ws/files/310368946/exad043.pdf) · Definition 4.10 and Example 4.11, PDF p. 25, the GMT selector.

**Assessment**  The selector identifies the open elements of the modal algebra. The forcing lemma reconstructs the translation relationally and stability extends the box calculation to translated formulas. Recovering an already persistent atomic assignment is a separate round trip.

- **local** · [`IPC.interior_atom`](../PhilLib/Logic/Goedel.lean#L40)
- **adapted** · [`IPC.goedel_truth`](../PhilLib/Logic/Goedel.lean#L51)
- **adapted** · [`IPC.stable`](../PhilLib/Logic/Goedel.lean#L67) · [Equivalent](Graph.html#PhilLib.IPC.stable)

<a id="origin-phillibipcpersistence"></a>

### Persistence and double negation

[Scope and interpretation](Audit.md#phillibipcpersistence)

**Passage**  [sorbi-2015](Bibliography.md#sorbi-2015) · [Work](https://www.math.ru.nl/~terwijn/publications/wlem.pdf) · Section 2, PDF p. 2, persistent valuations and the clauses for implication and negation.

**Assessment**  Hereditary forcing and the implication clause yield persistence and the extension test for double negation on preorders. Turning absence of persistent refutation into a witness uses classical metalogic. The double negation of excluded middle is a further application.

- **adapted** · [`IPC.persistence`](../PhilLib/Logic/Intuitionistic.lean#L46)
- **adapted** · [`IPC.dense_iff`](../PhilLib/Logic/Intuitionistic.lean#L57)
- **local** · [`IPC.double_em`](../PhilLib/Logic/Intuitionistic.lean#L93)

<a id="origin-phillibipcprelinearity_iff"></a>

### Intermediate frame conditions

[Scope and interpretation](Audit.md#phillibipcprelinearity_iff)

**Context only**  [robles-2021](Bibliography.md#robles-2021) · [Work](https://czasopisma.uni.lodz.pl/bulletin/article/download/10010/9719) · pp. 325 and 333–334, the two-formula case of the cyclic schema. For the KC axiom see Jankov (1968), §1, p. 997, indexed excerpt.

[Further context · jankov-1968](Bibliography.md#jankov-1968)

**Assessment**  Robles and Méndez supply the cyclic schema, and Jankov supplies the separate weak law. The equivalences with comparability and directedness and the two implications are semantic derivations over arbitrary preorders in this library.

- **local** · [`IPC.prelinearity_iff`](../PhilLib/Logic/Intuitionistic.lean#L120) · [Equivalent](Graph.html#PhilLib.IPC.prelinearity_iff)
- **local** · [`IPC.weak_iff`](../PhilLib/Logic/Intuitionistic.lean#L139) · [Equivalent](Graph.html#PhilLib.IPC.weak_iff)
- **local** · [`IPC.em_linear`](../PhilLib/Logic/Intuitionistic.lean#L158) · [Implies](Graph.html#PhilLib.IPC.em_linear)
- **local** · [`IPC.linear_weak`](../PhilLib/Logic/Intuitionistic.lean#L163) · [Implies](Graph.html#PhilLib.IPC.linear_weak)

<a id="origin-phillibipcweak_convergence"></a>

### Intermediate principles as modal frame tests

[Scope and interpretation](Audit.md#phillibipcweak_convergence)

**Earlier basis**  IPC.weak_iff, prelinearity_iff and em_iff with the shared relation.

**Passage**  [lavicka-2022](Bibliography.md#lavicka-2022) · [Work](https://moraschini.github.io/files/submitted/weak%20excluded%20middle.pdf) · PDF p. 17, convergence axiom and principally up-directed frames, discussion of KC and S4.2.

The paper states the correspondence of convergence with principal up-directedness and the associated semantics for KC on partial orders.

**Assessment**  The first equivalence tests the two principles on the same preorder with different valuation ranges. The ordering test uses singletons and the S5 test reversibility of every information increase. Neither of the latter comparisons is attributed to the KC discussion.

- **adapted** · [`IPC.weak_convergence`](../PhilLib/Logic/Goedel.lean#L112) · [Equivalent](Graph.html#PhilLib.IPC.weak_convergence)
- **local** · [`IPC.linear_ordered`](../PhilLib/Logic/Goedel.lean#L124) · [Equivalent](Graph.html#PhilLib.IPC.linear_ordered)
- **local** · [`IPC.em_s5`](../PhilLib/Logic/Goedel.lean#L138) · [Equivalent](Graph.html#PhilLib.IPC.em_s5)

<a id="origin-phillibinteractionsability_factivity"></a>

### Actuality as the only feasible option

[Scope and interpretation](Audit.md#phillibinteractionsability_factivity)

**Earlier basis**  Deontic.actual_only and Frame.t_iff, used in Interactions.ability_factivity.

**Local basis**  Deontic.actual_only and Frame.t_iff.

**Assessment**  Making feasibility identity turns possibility into actual truth. Both the ability principle and factivity then characterize reflexivity of the ideality relation. The equivalence would need a new argument with other feasible outcomes.

- **local** · [`Interactions.ability_factivity`](../PhilLib/Logic/Interactions.lean#L49) · [Equivalent](Graph.html#PhilLib.Interactions.ability_factivity)

<a id="origin-phillibinteractionsfitch_collapse"></a>

### Knowability on a shared frame

[Scope and interpretation](Audit.md#phillibinteractionsfitch_collapse)

**Context only**  [tennant-2001](Bibliography.md#tennant-2001) · [Work](https://bpb-us-w2.wpmucdn.com/u.osu.edu/dist/a/4597/files/2014/07/tennant_ratio2001-1w66fnw.pdf) · PDF p. 2, unrestricted knowability and its Cartesian restriction.

**Assessment**  Using one reflexive relation for both operators turns a question about the admissibility of knowable truths into a special frame comparison. The resulting equivalence with modal collapse does not follow from the Cartesian restriction alone.

- **local** · [`Interactions.fitch_collapse`](../PhilLib/Logic/Interactions.lean#L66) · [Equivalent](Graph.html#PhilLib.Interactions.fitch_collapse)

<a id="origin-phillibinteractionsrevision_conditional"></a>

### Rankings shared across disciplines

[Scope and interpretation](Audit.md#phillibinteractionsrevision_conditional)

**Earlier basis**  BeliefRevision.monotone_iff_flat and decisive_iff_no_ties with Counterfactual.universal_iff_flat and cem_all_iff_noTies.

**Local basis**  BeliefRevision.monotone_iff_flat and decisive_iff_no_ties, Counterfactual.universal_iff_flat and cem_all_iff_noTies.

**Assessment**  With a common ranking, monotonicity and strict-conditional agreement both require flat rows. Decisiveness and conditional excluded middle both require no ties at the selected point. A two-world row cannot be flat and tie-free, though separate rankings witness each demand. No general equivalence between belief revision and counterfactual theories follows.

- **local** · [`Interactions.revision_conditional`](../PhilLib/Logic/Interactions.lean#L22) · [Equivalent](Graph.html#PhilLib.Interactions.revision_conditional)
- **local** · [`Interactions.revision_cem`](../PhilLib/Logic/Interactions.lean#L32) · [Equivalent](Graph.html#PhilLib.Interactions.revision_cem)
- **local** · [`Interactions.strict_decisive_conflict`](../PhilLib/Logic/Interactions.lean#L39) · [Conflict](Graph.html#PhilLib.Interactions.strict_decisive_conflict)

**Follow-up**  [`Interactions.ties_flat`](../PhilLib/Logic/RankingAgreement.lean#L30) · [Equivalent](Graph.html#PhilLib.Interactions.ties_flat) · [`Interactions.ties_decisive`](../PhilLib/Logic/RankingAgreement.lean#L40) · [Equivalent](Graph.html#PhilLib.Interactions.ties_decisive) · [`Interactions.ties_conflict`](../PhilLib/Logic/RankingAgreement.lean#L74) · [Conflict](Graph.html#PhilLib.Interactions.ties_conflict) · [`Interactions.untied_independent`](../PhilLib/Logic/RankingAgreement.lean#L81) · [Independent](Graph.html#PhilLib.Interactions.untied_independent)

<a id="origin-phillibinteractionss5_s4"></a>

### Strength of S5 on two points

[Scope and interpretation](Audit.md#phillibinteractionss5_s4)

**Earlier basis**  Sections 3.3.21 and 3.3.24, S5 over D45 and S4.

**Passage**  [benzmuller-2015](Bibliography.md#benzmuller-2015) · [Work](https://arxiv.org/pdf/1507.08717) · Sections 3.2.4, 3.3.21 and 3.3.24, B4, C21-C and C24-C, PDF pp. 5 and 11–12.

**Assessment**  Both strict frame comparisons and the two-point counterframes occur in the verification. The translation uses the equivalence of the S5 conditions and reads D45 as KD45.

- **attested** · [`Interactions.s5_s4`](../PhilLib/Logic/Interactions.lean#L54) · [Strict](Graph.html#PhilLib.Interactions.s5_s4)
- **attested** · [`Interactions.s5_kd45`](../PhilLib/Logic/Interactions.lean#L59) · [Strict](Graph.html#PhilLib.Interactions.s5_kd45)

<a id="origin-phillibinteractionsties_flat"></a>

### Shared ties and independent rankings

[Scope and interpretation](Audit.md#phillibinteractionsties_flat)

**Local basis**  Interactions.SameTies, FlatReading, DecidesAt and the revision and conditional characterizations.

**Assessment**  The transferred properties test only flatness or absence of ties. On a pointed domain a conflict needs two distinct worlds to exclude joint realization and an injective row to realize decisiveness. Crossing the two witness rankings gives the two missing combinations when the matching constraint is removed.

- **local** · [`Interactions.ties_flat`](../PhilLib/Logic/RankingAgreement.lean#L30) · [Equivalent](Graph.html#PhilLib.Interactions.ties_flat)
- **local** · [`Interactions.ties_decisive`](../PhilLib/Logic/RankingAgreement.lean#L40) · [Equivalent](Graph.html#PhilLib.Interactions.ties_decisive)
- **local** · [`Interactions.conflict_iff`](../PhilLib/Logic/RankingAgreement.lean#L51)
- **local** · [`Interactions.ties_conflict`](../PhilLib/Logic/RankingAgreement.lean#L74) · [Conflict](Graph.html#PhilLib.Interactions.ties_conflict)
- **local** · [`Interactions.untied_independent`](../PhilLib/Logic/RankingAgreement.lean#L81) · [Independent](Graph.html#PhilLib.Interactions.untied_independent)

<a id="origin-phillibltlfinite_endpoint"></a>

### The last instant in finite time

[Scope and interpretation](Audit.md#phillibltlfinite_endpoint)

**Local basis**  through, Recurs and finite_limit.

**Assessment**  Testing recurrence at the last instant forces a witness there. The same instant serves every earlier suffix.

- **local** · [`LTL.finite_endpoint`](../PhilLib/Logic/LinearTime.lean#L231)

<a id="origin-phillibltlfinite_limit"></a>

### Repeated truth and stabilization

[Scope and interpretation](Audit.md#phillibltlfinite_limit)

**Earlier basis**  LTL.Recurs and Stabilizes on through and infinite.

**Context only**  [degiacomo-vardi-2013](Bibliography.md#degiacomo-vardi-2013) · [Work](https://www.cs.rice.edu/~vardi/papers/ijcai13.pdf) · Section 2, PDF pp. 1–2, finite-trace temporal operators and Last.

The finite semantics admits a final instant. Its strong next operator cannot advance beyond that instant.

**Assessment**  Over the nonempty finite interval in Lean, both recurring truth and eventual persistence reduce to the truth value at the endpoint. On the natural numbers there is no endpoint and parity separates the two. These comparisons are derived here from the trace semantics.

- **local** · [`LTL.finite_limit`](../PhilLib/Logic/LinearTime.lean#L204) · [Equivalent](Graph.html#PhilLib.LTL.finite_limit)
- **local** · [`LTL.infinite_limit`](../PhilLib/Logic/LinearTime.lean#L218) · [Strict](Graph.html#PhilLib.LTL.infinite_limit)

<a id="origin-phillibltllimit_dual"></a>

### Oscillation of a truth revision sequence

[Scope and interpretation](Audit.md#phillibltllimit_dual)

**Earlier basis**  Language.RevisionTruth.run, Stable and unstable, interpreted by LTL.stream.

**Passage**  [belnap-1982](Bibliography.md#belnap-1982) · [Work](https://citeseerx.ist.psu.edu/document?doi=da3ebe1112ecd5f77bae79e453937dc663d06763&repid=rep1&type=pdf) · Indexed article scan, p. 110, discussion of truth-tellers and liars.

A liar cannot settle under the revision policies considered, unlike an ordinary truth-teller that can retain its initial verdict.

**Assessment**  For finite revision stages observe a single sentence as a Boolean stream. Duality, stabilization of either sign and recurrence of both signs in an unsettled stream are temporal calculations. Applying them to the alternating liar recasts the instability example without transfinite limits.

- **local** · [`LTL.limit_dual`](../PhilLib/Logic/TemporalApplications.lean#L104) · [Equivalent](Graph.html#PhilLib.LTL.limit_dual)
- **local** · [`LTL.stable_iff`](../PhilLib/Logic/TemporalApplications.lean#L125) · [Equivalent](Graph.html#PhilLib.LTL.stable_iff)
- **local** · [`LTL.oscillation_iff`](../PhilLib/Logic/TemporalApplications.lean#L139) · [Equivalent](Graph.html#PhilLib.LTL.oscillation_iff)
- **adapted** · [`LTL.liar_recurs`](../PhilLib/Logic/TemporalApplications.lean#L151)

<a id="origin-phillibltlprior_eventually"></a>

### Strict and inclusive futures

[Scope and interpretation](Audit.md#phillibltlprior_eventually)

**Context only**  [degiacomo-vardi-2013](Bibliography.md#degiacomo-vardi-2013) · [Work](https://www.cs.rice.edu/~vardi/papers/ijcai13.pdf) · Section 2, PDF p. 2, finite-trace semantics of next and until.

**Assessment**  Inclusive eventuality follows the finite-trace convention. Splitting off the present and factoring strict futurity through next depend on the discrete horizon. The comparison to Prior is local.

- **local** · [`LTL.prior_eventually`](../PhilLib/Logic/LinearTime.lean#L176)
- **local** · [`LTL.strict_future`](../PhilLib/Logic/LinearTime.lean#L188) · [Equivalent](Graph.html#PhilLib.LTL.strict_future)

<a id="origin-phillibltltrace_ext"></a>

### Where next can fail

[Scope and interpretation](Audit.md#phillibltltrace_ext)

**Earlier basis**  Section 2, inductive truth conditions for LTL on finite traces.

**Passage**  [degiacomo-vardi-2013](Bibliography.md#degiacomo-vardi-2013) · [Work](https://www.cs.rice.edu/~vardi/papers/ijcai13.pdf) · Section 2, PDF p. 2, finite next, its dual and the last position.

**Assessment**  Next duality reconstructs the end convention under classical negation. Insensitivity to the unused stream, agreement away from endpoints, the shape of an endless natural horizon and strictness with a transition depend on the library interface.

- **local** · [`LTL.trace_ext`](../PhilLib/Logic/LinearTime.lean#L67)
- **adapted** · [`LTL.next_dual`](../PhilLib/Logic/LinearTime.lean#L83) · [Equivalent](Graph.html#PhilLib.LTL.next_dual)
- **local** · [`LTL.next_iff`](../PhilLib/Logic/LinearTime.lean#L88) · [Equivalent](Graph.html#PhilLib.LTL.next_iff)
- **local** · [`LTL.no_end_iff`](../PhilLib/Logic/LinearTime.lean#L95) · [Equivalent](Graph.html#PhilLib.LTL.no_end_iff)
- **local** · [`LTL.next_strict`](../PhilLib/Logic/LinearTime.lean#L109) · [Strict](Graph.html#PhilLib.LTL.next_strict)

<a id="origin-phillibltluntil_step"></a>

### Fulfillment and the least solution

[Scope and interpretation](Audit.md#phillibltluntil_step)

**Earlier basis**  Section 2, indexed witness clause for until.

**Passage**  [degiacomo-vardi-2013](Bibliography.md#degiacomo-vardi-2013) · [Work](https://www.cs.rice.edu/~vardi/papers/ijcai13.pdf) · Section 2, PDF p. 2, finite witness clause for until.

**Assessment**  Splitting the indexed witness into present and later cases derives recursion from the published clause. Leastness by distance, the last-point verdict and the weak-until comparison are further deductions on shared horizons.

- **adapted** · [`LTL.until_step`](../PhilLib/Logic/LinearTime.lean#L118)
- **local** · [`LTL.until_least`](../PhilLib/Logic/LinearTime.lean#L136)
- **local** · [`LTL.last_until`](../PhilLib/Logic/LinearTime.lean#L155)
- **local** · [`LTL.until_iff`](../PhilLib/Logic/LinearTime.lean#L161) · [Equivalent](Graph.html#PhilLib.LTL.until_iff)

<a id="origin-phillibmanyvaluedall_glut"></a>

### Gluts and a subsingleton vocabulary

[Scope and interpretation](Audit.md#phillibmanyvaluedall_glut)

**Local basis**  PhilLib.Logic.AtomScope definitions and proofs, beginning with PhilLib.ManyValued.all_glut.

**Assessment**  Use induction on syntax, then transfer a countervaluation to the smaller class without changing the premise test.

- **local** · [`ManyValued.all_glut`](../PhilLib/Logic/AtomScope.lean#L20)
- **local** · [`ManyValued.failure_consistent`](../PhilLib/Logic/AtomScope.lean#L29)
- **local** · [`ManyValued.no_second_atom`](../PhilLib/Logic/AtomScope.lean#L39)

<a id="origin-phillibmanyvaluedexclusion_iff"></a>

### Two tests of object-language negation

[Scope and interpretation](Audit.md#phillibmanyvaluedexclusion_iff)

**Local basis**  PhilLib.Logic.SupportSemantics definitions and proofs, beginning with PhilLib.ManyValued.exclusion_iff.

**Assessment**  Use atoms for necessity and the closure lemmas for compound formulas for sufficiency.

- **local** · [`ManyValued.exclusion_iff`](../PhilLib/Logic/SupportSemantics.lean#L37)
- **local** · [`ManyValued.exhaustiveness_iff`](../PhilLib/Logic/SupportSemantics.lean#L43)

<a id="origin-phillibmanyvaluedexplosion_iff"></a>

### The four combinations of validity

[Scope and interpretation](Audit.md#phillibmanyvaluedexplosion_iff)

**Earlier basis**  ManyValued.Explosive and ExcludedMiddle, with the four cases of ManyValued.Allows.

**Passage**  [moore-2021](Bibliography.md#moore-2021) · [Work](https://ojs.wgtn.ac.nz/ajl/article/download/7080/6233/9955) · PDF pp. 5–6, FDE and the three restrictions of its truth tables.

Moore describes removing neither for LP, both for K3, or both exceptional values for classical logic, and the corresponding additions of excluded middle and explosion.

**Assessment**  The first two equivalences range over this four-member family with positive support as designation. They recast the matrix restrictions as semantic tests. The single four-witness independence certificate is packaged by PhilLib. No claim extends to arbitrary matrices.

- **adapted** · [`ManyValued.explosion_iff`](../PhilLib/Logic/ManyValued.lean#L154) · [Equivalent](Graph.html#PhilLib.ManyValued.explosion_iff)
- **adapted** · [`ManyValued.excludedMiddle_iff`](../PhilLib/Logic/ManyValued.lean#L167) · [Equivalent](Graph.html#PhilLib.ManyValued.excludedMiddle_iff)
- **local** · [`ManyValued.principles_independent`](../PhilLib/Logic/ManyValued.lean#L180) · [Independent](Graph.html#PhilLib.ManyValued.principles_independent)

<a id="origin-phillibmanyvaluedexplosion_of_noglut"></a>

### Valuation tests for two principles

[Scope and interpretation](Audit.md#phillibmanyvaluedexplosion_of_noglut)

**Passage**  [hazen-pelletier-2019](Bibliography.md#hazen-pelletier-2019) · [Work](https://www.uni-log.org/prize/Canada.pdf) · Sections 3–4 and PDF p. 15, the separating inference for FDE and M.

**Assessment**  The designated and undesignated middle values explain the opposing failures. Lean separates sufficient restrictions on atomic valuations from countervaluations on specified letters, holding the other values admitted as required by each regime.

- **adapted** · [`ManyValued.explosion_of_noGlut`](../PhilLib/Logic/ManyValued.lean#L113)
- **adapted** · [`ManyValued.excludedMiddle_of_noGap`](../PhilLib/Logic/ManyValued.lean#L119)
- **adapted** · [`ManyValued.glut_refutes_explosion`](../PhilLib/Logic/ManyValued.lean#L130)
- **adapted** · [`ManyValued.gap_refutes_excludedMiddle`](../PhilLib/Logic/ManyValued.lean#L141)

<a id="origin-phillibmanyvaluedfde_strict_intersection"></a>

### Intersection and union

[Scope and interpretation](Audit.md#phillibmanyvaluedfde_strict_intersection)

**Context only**  [blomet-egre-2024](Bibliography.md#blomet-egre-2024) · [Work](https://doi.org/10.1007/s10992-024-09778-z) · [Reading copy](https://link.springer.com/article/10.1007/s10992-024-09778-z) · §3, p. 1678, failures of set-theoretic union and intersection as comparisons with ST.

**Assessment**  The work compares mixed standards to unions and intersections. These strict bounds change the endpoints to FDE and classical validity. One valuation admits both a gap and a glut, while separating the upper bound requires failure in each uniform logic.

- **local** · [`ManyValued.fde_strict_intersection`](../PhilLib/Logic/ManyValued.lean#L236) · [Strict](Graph.html#PhilLib.ManyValued.fde_strict_intersection)
- **local** · [`ManyValued.union_strict_classical`](../PhilLib/Logic/ManyValued.lean#L255) · [Strict](Graph.html#PhilLib.ManyValued.union_strict_classical)

<a id="origin-phillibmanyvaluedidentity"></a>

### Inclusion of sequent sets

[Scope and interpretation](Audit.md#phillibmanyvaluedidentity)

**Passage**  [blomet-egre-2024](Bibliography.md#blomet-egre-2024) · [Work](https://doi.org/10.1007/s10992-024-09778-z) · [Reading copy](https://link.springer.com/article/10.1007/s10992-024-09778-z) · §2, Definitions 2.3–2.5, Strong Kleene valuations and LP and K3 validity.

**Assessment**  K3 and LP motivate the opposite failures and the comparisons to classical validity, here restricted to one conclusion. The four-region claim also checks identity and common failure. The FDE extensions use the additional four-valued support space.

- **local** · [`ManyValued.identity`](../PhilLib/Logic/ManyValued.lean#L191)
- **adapted** · [`ManyValued.k3_lp_independent`](../PhilLib/Logic/ManyValued.lean#L196) · [Independent](Graph.html#PhilLib.ManyValued.k3_lp_independent)
- **local** · [`ManyValued.fde_strict_k3`](../PhilLib/Logic/ManyValued.lean#L211) · [Strict](Graph.html#PhilLib.ManyValued.fde_strict_k3)
- **local** · [`ManyValued.fde_strict_lp`](../PhilLib/Logic/ManyValued.lean#L217) · [Strict](Graph.html#PhilLib.ManyValued.fde_strict_lp)
- **adapted** · [`ManyValued.k3_strict_classical`](../PhilLib/Logic/ManyValued.lean#L223) · [Strict](Graph.html#PhilLib.ManyValued.k3_strict_classical)
- **adapted** · [`ManyValued.lp_strict_classical`](../PhilLib/Logic/ManyValued.lean#L229) · [Strict](Graph.html#PhilLib.ManyValued.lp_strict_classical)

<a id="origin-phillibmanyvaluedlocal_detach"></a>

### When material detachment reintroduces explosion

[Scope and interpretation](Audit.md#phillibmanyvaluedlocal_detach)

**Passage**  [priest-2006](Bibliography.md#priest-2006) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHILOSOPHY1048/Graham%20Priest%20-%20In%20Contradiction_%20A%20Study%20of%20the%20Transconsistent%20.pdf) · Second edition, Section 6.1, PDF p. 106, with the reference to Section 5.2, Fact 3.

**Assessment**  Priest’s material-implication counterexample motivates checking whether excluding just a glut at the antecedent restores the local step. The equivalences, classification of nonexplosive regimes and two realizability witnesses use the library’s four policies. They need not extend to other implications.

- **adapted** · [`ManyValued.local_detach`](../PhilLib/Logic/Paraconsistency.lean#L33)
- **local** · [`ManyValued.detaches_iff`](../PhilLib/Logic/Paraconsistency.lean#L39) · [Equivalent](Graph.html#PhilLib.ManyValued.detaches_iff)
- **local** · [`ManyValued.syllogism_iff`](../PhilLib/Logic/Paraconsistency.lean#L55) · [Equivalent](Graph.html#PhilLib.ManyValued.syllogism_iff)
- **local** · [`ManyValued.paraconsistent_iff`](../PhilLib/Logic/Paraconsistency.lean#L71) · [Equivalent](Graph.html#PhilLib.ManyValued.paraconsistent_iff)
- **local** · [`ManyValued.detachment_conflict`](../PhilLib/Logic/Paraconsistency.lean#L85) · [Conflict](Graph.html#PhilLib.ManyValued.detachment_conflict)

<a id="origin-phillibmanyvaluednoglut_eval"></a>

### Value restrictions and formulas

[Scope and interpretation](Audit.md#phillibmanyvaluednoglut_eval)

**Passage**  [hazen-pelletier-2019](Bibliography.md#hazen-pelletier-2019) · [Work](https://www.uni-log.org/prize/Canada.pdf) · Sections 3–4, especially the four values and designated set on PDF p. 6.

**Assessment**  Closure of the K3 and LP fragments is reconstructed as preservation of coordinate restrictions under the connectives. Passage from more to fewer admissible valuations is independent of the particular matrix.

- **adapted** · [`ManyValued.noGlut_eval`](../PhilLib/Logic/ManyValued.lean#L59)
- **adapted** · [`ManyValued.noGap_eval`](../PhilLib/Logic/ManyValued.lean#L74)
- **local** · [`ManyValued.restrict_values`](../PhilLib/Logic/ManyValued.lean#L103) · [Implies](Graph.html#PhilLib.ManyValued.restrict_values)

<a id="origin-phillibmanyvaluedpremise_inclusion"></a>

### Structural closure with inconsistent premises

[Scope and interpretation](Audit.md#phillibmanyvaluedpremise_inclusion)

**Earlier basis**  ManyValued.Consequence, noGlut_eval and noGap_eval.

**Context only**  [moore-2021](Bibliography.md#moore-2021) · [Work](https://ojs.wgtn.ac.nz/ajl/article/download/7080/6233/9955) · PDF pp. 5–6, truth tables and designated values.

The logics differ in admissible truth values while retaining the operations of the underlying four-valued tables.

**Assessment**  List membership gives structural weakening, permutation and contraction. Positive support through a cut formula yields cut. Formula induction computes substitutions and separately verifies closure in each restricted table before transferring consequence. The hybrid refutation calculi are not used.

- **local** · [`ManyValued.premise_inclusion`](../PhilLib/Logic/Paraconsistency.lean#L91)
- **local** · [`ManyValued.cut`](../PhilLib/Logic/Paraconsistency.lean#L96)
- **local** · [`ManyValued.eval_replace`](../PhilLib/Logic/Paraconsistency.lean#L114)
- **local** · [`ManyValued.allows_eval`](../PhilLib/Logic/Paraconsistency.lean#L119)
- **local** · [`ManyValued.substitution`](../PhilLib/Logic/Paraconsistency.lean#L128)

<a id="origin-phillibmanyvaluedsupports_iff"></a>

### Positive support and consequence

[Scope and interpretation](Audit.md#phillibmanyvaluedsupports_iff)

**Local basis**  PhilLib.Logic.SupportSemantics definitions and proofs, beginning with PhilLib.ManyValued.supports_iff.

**Assessment**  Move the admissibility proof into the model and recover a sequent countermodel by failure of semantic consequence.

- **local** · [`ManyValued.supports_iff`](../PhilLib/Logic/SupportSemantics.lean#L26)
- **local** · [`ManyValued.countermodel_iff`](../PhilLib/Logic/SupportSemantics.lean#L31)

<a id="origin-phillibmanyvaluedtwo_letter_explosion"></a>

### Vocabulary thresholds for strictness and independence

[Scope and interpretation](Audit.md#phillibmanyvaluedtwo_letter_explosion)

**Local basis**  PhilLib.Logic.AtomScope definitions and proofs, beginning with PhilLib.ManyValued.two_letter_explosion.

**Assessment**  Construct separating sequents from distinct letters. Use the subsingleton collapse for necessity and identity to witness positive satisfiability.

- **local** · [`ManyValued.two_letter_explosion`](../PhilLib/Logic/AtomScope.lean#L51)
- **local** · [`ManyValued.one_letter_middle`](../PhilLib/Logic/AtomScope.lean#L65)
- **local** · [`ManyValued.consistency_threshold`](../PhilLib/Logic/AtomScope.lean#L75)
- **local** · [`ManyValued.independence_threshold`](../PhilLib/Logic/AtomScope.lean#L96)

<a id="origin-phillibmixedstandardsclosed"></a>

### Detachment depends on the conditional

[Scope and interpretation](Audit.md#phillibmixedstandardsclosed)

**Earlier basis**  Table 3, PDF p. 11, the additional conditional.

**Passage**  [hazen-pelletier-2019](Bibliography.md#hazen-pelletier-2019) · [Work](https://www.uni-log.org/prize/Canada.pdf) · PDF pp. 10–11, designation argument above Table 3 and the conditional table.

**Assessment**  Table 3 returns the consequent on designated inputs and true-only otherwise. The text explicitly verifies detachment. The compatibility witness uses the paraconsistent restriction, while closure with unrestricted first input, the outer deduction equivalence and the strict comparison are library tests.

- **local** · [`MixedStandards.closed`](../PhilLib/Logic/MixedStandards.lean#L121)
- **local** · [`MixedStandards.deduction`](../PhilLib/Logic/MixedStandards.lean#L133) · [Equivalent](Graph.html#PhilLib.MixedStandards.deduction)
- **attested** · [`MixedStandards.detaches`](../PhilLib/Logic/MixedStandards.lean#L153)
- **adapted** · [`MixedStandards.nonexplosive`](../PhilLib/Logic/MixedStandards.lean#L159) · [Compatible](Graph.html#PhilLib.MixedStandards.nonexplosive)
- **local** · [`MixedStandards.detachable_strict`](../PhilLib/Logic/MixedStandards.lean#L164) · [Strict](Graph.html#PhilLib.MixedStandards.detachable_strict)

<a id="origin-phillibmixedstandardsst_iff"></a>

### Mixed standards on object sequents

[Scope and interpretation](Audit.md#phillibmixedstandardsst_iff)

**Earlier basis**  Definitions 2.6–2.8, mixed satisfaction and validity.

**Passage**  [blomet-egre-2024](Bibliography.md#blomet-egre-2024) · [Work](https://doi.org/10.1007/s10992-024-09778-z) · [Reading copy](https://link.springer.com/article/10.1007/s10992-024-09778-z) · Definitions 2.6–2.8 and §3, p. 1678, mixed validity and the union comparison.

**Assessment**  The ST and TS tests transfer to a fragment with a single conclusion and no constants. Classical extension supplies the ST direction, uniform-gap induction supplies a local tool for TS, and a sequent witnesses failure of the union.

- **adapted** · [`MixedStandards.st_iff`](../PhilLib/Logic/MixedStandards.lean#L76) · [Equivalent](Graph.html#PhilLib.MixedStandards.st_iff)
- **local** · [`MixedStandards.all_gap`](../PhilLib/Logic/MixedStandards.lean#L92)
- **adapted** · [`MixedStandards.ts_empty`](../PhilLib/Logic/MixedStandards.lean#L97) · [Equivalent](Graph.html#PhilLib.MixedStandards.ts_empty)
- **adapted** · [`MixedStandards.union_strict`](../PhilLib/Logic/MixedStandards.lean#L108) · [Strict](Graph.html#PhilLib.MixedStandards.union_strict)

<a id="origin-phillibmixedstandardsstrict_iff"></a>

### Uniform strict and tolerant consequence

[Scope and interpretation](Audit.md#phillibmixedstandardsstrict_iff)

**Passage**  [blomet-egre-2024](Bibliography.md#blomet-egre-2024) · [Work](https://doi.org/10.1007/s10992-024-09778-z) · [Reading copy](https://link.springer.com/article/10.1007/s10992-024-09778-z) · Definitions 2.3–2.5 on matrix satisfaction.

**Assessment**  The uniform standards recover K3 and LP in distinct encodings. Connecting the tolerant test to LP requires an involution and structural induction commuting it with the operations. The encoding lemmas are local.

- **adapted** · [`MixedStandards.strict_iff`](../PhilLib/Logic/MixedStandards.lean#L24) · [Equivalent](Graph.html#PhilLib.MixedStandards.strict_iff)
- **local** · [`MixedStandards.twice`](../PhilLib/Logic/MixedStandards.lean#L32)
- **local** · [`MixedStandards.dual_eval`](../PhilLib/Logic/MixedStandards.lean#L36)
- **adapted** · [`MixedStandards.tolerant_iff`](../PhilLib/Logic/MixedStandards.lean#L55) · [Equivalent](Graph.html#PhilLib.MixedStandards.tolerant_iff)

<a id="origin-phillibmodalboundedmaplocal_iff"></a>

### Bounded maps

[Scope and interpretation](Audit.md#phillibmodalboundedmaplocal_iff)

**Passage**  [bacon-2022](Bibliography.md#bacon-2022) · [Work](https://andrew-bacon.github.io/papers/The%20Logic%20of%20Logical%20Necessity.pdf) · Manuscript p. 9, Definition 5 and the paragraph immediately following it.

**Assessment**  Definition 5 is followed by preservation in both directions for modal combinations of agreeing sentences. The local induction uses the atomic instance of this statement. The global biconditional adds coverage of the target.

- **attested** · [`Modal.BoundedMap.local_iff`](../PhilLib/Logic/ModalTranslation.lean#L110)
- **local** · [`Modal.BoundedMap.global_iff`](../PhilLib/Logic/ModalTranslation.lean#L125)

<a id="origin-phillibmodaleval_propositional"></a>

### Soundness of the Hilbert rules

[Scope and interpretation](Audit.md#phillibmodaleval_propositional)

**Context only**  [jerabek-2009](Bibliography.md#jerabek-2009) · [Work](https://users.math.cas.cz/~jerabek/papers/canrules.pdf) · January manuscript, p. 5, language and normal modal rule systems.

**Assessment**  The language and rules motivate the calculus. Truth preservation of its propositional skeleton, soundness under extra globally valid axioms and internal regularity are consequences of the embedding. There is no transfer of admissibility or completeness here.

- **local** · [`Modal.eval_propositional`](../PhilLib/Logic/ProofSystem.lean#L39)
- **local** · [`Modal.sound`](../PhilLib/Logic/ProofSystem.lean#L55)
- **local** · [`Modal.regularity`](../PhilLib/Logic/ProofSystem.lean#L67)

<a id="origin-phillibmodalfresh_iff"></a>

### Vocabulary extension

[Scope and interpretation](Audit.md#phillibmodalfresh_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [mossakowski-kutz-2011](Bibliography.md#mossakowski-kutz-2011) · [Work](https://www.dfki.de/fileadmin/user_upload/import/5836_ontotrans.pdf) · Definitions 14–15 and Proposition 16, PDF pp. 10–11.

Model expansion supplies the reverse consequence direction for sentences translated along an institution comorphism.

**Assessment**  The fresh atom has an arbitrary value. Assigning it the empty truth set witnesses expansion. The equivalence is a fixed-carrier application with exactly the translated premises, restating fresh_conservative in the comparison index.

- **adapted** · [`Modal.fresh_iff`](../PhilLib/Logic/SelectionMaps.lean#L66) · [Equivalent](Graph.html#PhilLib.Modal.fresh_iff)

<a id="origin-phillibmodalimage_iff"></a>

### Truth outside the image

[Scope and interpretation](Audit.md#phillibmodalimage_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [goranko-otto-2007](Bibliography.md#goranko-otto-2007) · [Work](https://www2.mathematik.tu-darmstadt.de/~otto/papers/Chapter5_21_04_06.pdf) · Chapter 5, Bounded morphisms, manuscript PDF p. 11.

A bounded morphism pairs each state with a bisimilar image. A bounded morphic image requires the map to be onto.

**Assessment**  Quantifying pointwise preservation over the domain identifies validity on the image. To get a strict loss one needs a formula that actually fails elsewhere. A second isolated point with a different atom supplies it. Failure of surjectivity alone would not suffice.

- **local** · [`Modal.image_iff`](../PhilLib/Logic/SelectionMaps.lean#L80) · [Equivalent](Graph.html#PhilLib.Modal.image_iff)
- **local** · [`Modal.strict_of_missed`](../PhilLib/Logic/SelectionMaps.lean#L90) · [Strict](Graph.html#PhilLib.Modal.strict_of_missed)
- **local** · [`Modal.missing_strict`](../PhilLib/Logic/SelectionMaps.lean#L96) · [Strict](Graph.html#PhilLib.Modal.missing_strict)

<a id="origin-phillibmodalk_kd"></a>

### Strict extensions and independent theorem sets

[Scope and interpretation](Audit.md#phillibmodalk_kd)

**Passage**  [benzmuller-2015](Bibliography.md#benzmuller-2015) · [Work](https://arxiv.org/pdf/1507.08717) · Section 3.3, especially 3.3.8, 3.3.21 and 3.3.24 on D, S5, D45 and S4.

**Assessment**  Proper frame inclusions guide the five extensions of derivability. Lean embeds proofs and uses invalid instances for nonderivability. The four-region S4 and KD45 comparison needs additional formulas accepted by both and rejected by both.

- **adapted** · [`Modal.k_kd`](../PhilLib/Logic/ModalSystems.lean#L174) · [Strict](Graph.html#PhilLib.Modal.k_kd)
- **adapted** · [`Modal.kd_kt`](../PhilLib/Logic/ModalSystems.lean#L185) · [Strict](Graph.html#PhilLib.Modal.kd_kt)
- **adapted** · [`Modal.kt_s4`](../PhilLib/Logic/ModalSystems.lean#L195) · [Strict](Graph.html#PhilLib.Modal.kt_s4)
- **local** · [`Modal.systems_independent`](../PhilLib/Logic/ModalSystems.lean#L208) · [Independent](Graph.html#PhilLib.Modal.systems_independent)
- **adapted** · [`Modal.s4_s5`](../PhilLib/Logic/ModalSystems.lean#L219) · [Strict](Graph.html#PhilLib.Modal.s4_s5)
- **adapted** · [`Modal.kd45_s5`](../PhilLib/Logic/ModalSystems.lean#L227) · [Strict](Graph.html#PhilLib.Modal.kd45_s5)

<a id="origin-phillibmodallocal_strict"></a>

### Two readings of premises

[Scope and interpretation](Audit.md#phillibmodallocal_strict)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [lavicka-2022](Bibliography.md#lavicka-2022) · [Work](https://moraschini.github.io/files/submitted/weak%20excluded%20middle.pdf) · Section 9, manuscript p. 15 on global consequence and necessitation.

Their global modal consequence relation closes assumptions under necessitation.

**Assessment**  Lean uses semantic consequence on a two-point world type. The local consequence set of the atom is a proper subset of the global one. A successor falsifying the atom refutes the locally inferred box, while the premise itself witnesses a common consequence.

- **local** · [`Modal.local_strict`](../PhilLib/Logic/SelectionMaps.lean#L72) · [Strict](Graph.html#PhilLib.Modal.local_strict)

<a id="origin-phillibmodallocal_to_global"></a>

### Global premises and necessitation

[Scope and interpretation](Audit.md#phillibmodallocal_to_global)

**Passage**  [jerabek-2009](Bibliography.md#jerabek-2009) · [Work](https://users.math.cas.cz/~jerabek/papers/canrules.pdf) · January 2009 manuscript, p. 5, MP and Nec and the distinction between local and global consequence.

**Assessment**  Necessitating an assumption adapts the global use of the rule. The consequence inclusion and soundness proof relate semantic and derivation levels. Failure at a point comes from a separate valuation with an accessible counterexample.

- **local** · [`Modal.local_to_global`](../PhilLib/Logic/ModalTranslation.lean#L32)
- **local** · [`Modal.sound_global`](../PhilLib/Logic/ModalTranslation.lean#L37)
- **adapted** · [`Modal.global_nec`](../PhilLib/Logic/ModalTranslation.lean#L42)
- **local** · [`Modal.local_nec_fails`](../PhilLib/Logic/ModalTranslation.lean#L47)

<a id="origin-phillibmodalpossible_iff"></a>

### Testing a schema with one letter

[Scope and interpretation](Audit.md#phillibmodalpossible_iff)

**Passage**  [benzmuller-2015](Bibliography.md#benzmuller-2015) · [Work](https://arxiv.org/pdf/1507.08717) · Sections 3.1.1–3.1.5, axioms M, B, D, 4 and 5.

**Assessment**  The existential reading of possibility unfolds an abbreviation. The schema and letter arguments transfer the relational correspondences to syntax by interpreting formulas as truth sets and letting one atom range over arbitrary sets.

- **local** · [`Modal.possible_iff`](../PhilLib/Logic/ModalSystems.lean#L22)
- **adapted** · [`Modal.instance_sound`](../PhilLib/Logic/ModalSystems.lean#L47)
- **adapted** · [`Modal.atom_correspondence`](../PhilLib/Logic/ModalSystems.lean#L60) · [Equivalent](Graph.html#PhilLib.Modal.atom_correspondence)

<a id="origin-phillibmodalreplay"></a>

### Transporting derivations and excluding inclusions

[Scope and interpretation](Audit.md#phillibmodalreplay)

**Earlier basis**  Modal.Provable induction and Comparison.not_implies_iff.

**Local basis**  Modal.Provable induction, instanceOf and frame validity.

**Assessment**  Replay replaces added axioms with derivations. Two uses of T yield D by propositional reasoning. A frame validating the second calculus and missing a theorem of the first blocks inclusion of the first theorem set in the second. Reflexive implication gives a common theorem even when inclusion fails.

- **local** · [`Modal.replay`](../PhilLib/Logic/ModalSystems.lean#L144) · [Implies](Graph.html#PhilLib.Modal.replay)
- **local** · [`Modal.d_of_t`](../PhilLib/Logic/ModalSystems.lean#L155)
- **local** · [`Modal.separate`](../PhilLib/Logic/ModalSystems.lean#L164) · [Separates](Graph.html#PhilLib.Modal.separate)
- **local** · [`Modal.reflexive_imp`](../PhilLib/Logic/ModalSystems.lean#L170)

<a id="origin-phillibmodalsubstitution"></a>

### Uniform substitution

[Scope and interpretation](Audit.md#phillibmodalsubstitution)

**Earlier basis**  Logic.ModalTranslation — substitution, fresh_conservative, merging_not_conservative.

**Context only**  [jerabek-2009](Bibliography.md#jerabek-2009) · [Work](https://users.math.cas.cz/~jerabek/papers/canrules.pdf) · Preliminaries on substitutions and rules, PDF p. 4.

A substitution commutes with the propositional and modal operations.

**Assessment**  The semantic substitution lemma follows by induction with the accessibility relation fixed. A fresh letter can be assigned arbitrarily, but identifying two letters creates a new implication even with no assumptions, provided the world type is inhabited. The preservation and reflection tests go beyond closure under substitutions.

- **local** · [`Modal.substitution`](../PhilLib/Logic/ModalTranslation.lean#L66)
- **local** · [`Modal.fresh_conservative`](../PhilLib/Logic/ModalTranslation.lean#L86)
- **local** · [`Modal.merging_not_conservative`](../PhilLib/Logic/ModalTranslation.lean#L94)

<a id="origin-phillibmodalvalid_t_iff"></a>

### Refuting derivability of T

[Scope and interpretation](Audit.md#phillibmodalvalid_t_iff)

**Passage**  [benzmuller-2015](Bibliography.md#benzmuller-2015) · [Work](https://arxiv.org/pdf/1507.08717) · Sections 3.1.1 and 3.3.8, M and seriality over unrestricted K.

**Assessment**  The letter version of M tests arbitrary valuations at a reflexivity failure. Excluding derivability in this particular calculus uses soundness at the isolated point.

- **adapted** · [`Modal.valid_T_iff`](../PhilLib/Logic/ProofSystem.lean#L72)
- **local** · [`Modal.not_provable_T`](../PhilLib/Logic/ProofSystem.lean#L79)

<a id="origin-phillibmodalvalidates_iff"></a>

### When a frame validates a calculus

[Scope and interpretation](Audit.md#phillibmodalvalidates_iff)

**Earlier basis**  Modal.sound, atom_correspondence and Epistemology.KD45.

**Passage**  [benzmuller-2015](Bibliography.md#benzmuller-2015) · [Work](https://arxiv.org/pdf/1507.08717) · Sections 3.1.1–3.1.5 and 3.2 on correspondence and axiomatizations.

The authors verify relational conditions corresponding to individual modal principles and compare combinations on the modal cube.

**Assessment**  For a given frame the induction from valid axioms to valid derivations and the reverse letter test produce a general calculus criterion. Specializing it recovers the S4, KD45 and S5 frame tests in the syntax of this library. This is not completeness for classes of frames.

- **local** · [`Modal.validates_iff`](../PhilLib/Logic/ModalSystems.lean#L101) · [Equivalent](Graph.html#PhilLib.Modal.validates_iff)
- **adapted** · [`Modal.s4_frames`](../PhilLib/Logic/ModalSystems.lean#L114) · [Equivalent](Graph.html#PhilLib.Modal.s4_frames)
- **adapted** · [`Modal.kd45_frames`](../PhilLib/Logic/ModalSystems.lean#L123) · [Equivalent](Graph.html#PhilLib.Modal.kd45_frames)
- **adapted** · [`Modal.s5_frames`](../PhilLib/Logic/ModalSystems.lean#L133) · [Equivalent](Graph.html#PhilLib.Modal.s5_frames)

<a id="origin-phillibpredicationpredicate_eq_iff"></a>

### Profiles of unary tests

[Scope and interpretation](Audit.md#phillibpredicationpredicate_eq_iff)

**Local basis**  PhilLib.Logic.Determination definitions and proofs, beginning with PhilLib.Predication.predicate_eq_iff.

**Assessment**  Use predicate extensionality for the function-valued observation. Unpack the indices and test equality with the actual reading at each coordinate.

- **local** · [`Predication.predicate_eq_iff`](../PhilLib/Logic/Determination.lean#L115)
- **local** · [`Predication.profile_determines_iff`](../PhilLib/Logic/Determination.lean#L121)
- **local** · [`Predication.indexed_iff`](../PhilLib/Logic/Determination.lean#L129)
- **local** · [`Predication.readings_iff`](../PhilLib/Logic/Determination.lean#L139)

<a id="origin-phillibpredicationrelation_iff"></a>

### Representing both arguments of a relation

[Scope and interpretation](Audit.md#phillibpredicationrelation_iff)

**Local basis**  PhilLib.Logic.Determination definitions and proofs, beginning with PhilLib.Predication.relation_iff.

**Assessment**  Apply predicate recovery to a product of observations. Collapse a related pair onto a failed diagonal to refute recovery.

- **local** · [`Predication.relation_iff`](../PhilLib/Logic/Determination.lean#L149)
- **local** · [`Predication.blocks_relation`](../PhilLib/Logic/Determination.lean#L169)

<a id="origin-phillibquantifiedbarcan_iff"></a>

### Quantification across one edge

[Scope and interpretation](Audit.md#phillibquantifiedbarcan_iff)

**Context only**  [barcan-1946](Bibliography.md#barcan-1946) · [Work](https://doi.org/10.2307/2269159) · [Reading copy](https://www.informationphilosopher.com/solutions/philosophers/marcus/Barcan_Calculus.pdf) · p. 2, axiom schema 11, the existential possibility version with strict implication.

**Assessment**  Schema 11 motivates the direction of the Barcan formula after classical dualization. All three domain characterizations depend on variable domains and unrestricted predicate tests, including application to absent objects. Constancy across edges imposes no agreement across disconnected components.

- **local** · [`Quantified.barcan_iff`](../PhilLib/Logic/Quantified.lean#L49) · [Equivalent](Graph.html#PhilLib.Quantified.barcan_iff)
- **local** · [`Quantified.converse_iff`](../PhilLib/Logic/Quantified.lean#L58) · [Equivalent](Graph.html#PhilLib.Quantified.converse_iff)
- **local** · [`Quantified.both_iff`](../PhilLib/Logic/Quantified.lean#L67) · [Equivalent](Graph.html#PhilLib.Quantified.both_iff)

<a id="origin-phillibquantifiedequivalence_iff_return"></a>

### Return paths and the two Barcan schemata

[Scope and interpretation](Audit.md#phillibquantifiedequivalence_iff_return)

**Local basis**  Quantified.barcan_iff, converse_iff and Frame.Reach.

**Assessment**  Assign the full domain to worlds reachable from the target of an edge and the empty domain elsewhere. Domain growth holds, so agreement forces a return to the source. Any return path lets membership propagate the other way.

- **local** · [`Quantified.equivalence_iff_return`](../PhilLib/Logic/Quantified.lean#L142)

<a id="origin-phillibquantifiedequivalence_iff_return_if_inhabited"></a>

### Return paths with an optional outer witness

[Scope and interpretation](Audit.md#phillibquantifiedequivalence_iff_return_if_inhabited)

**Local basis**  PhilLib.Logic.Quantified definitions and proofs, beginning with PhilLib.Quantified.equivalence_iff_return_if_inhabited.

**Assessment**  Test the domain of points reachable from the later world using one outer individual. Conversely each object quantified over already witnesses inhabitation, so its existence predicate can travel along the return path in the appropriate direction.

- **local** · [`Quantified.equivalence_iff_return_if_inhabited`](../PhilLib/Logic/Quantified.lean#L124)

<a id="origin-phillibquantifiedsymmetric_equivalence"></a>

### Symmetric and directed frames

[Scope and interpretation](Audit.md#phillibquantifiedsymmetric_equivalence)

**Context only**  [lyon-2023](Bibliography.md#lyon-2023) · [Work](https://arxiv.org/pdf/2307.08032v3) · Version 3, PDF pp. 3–4, frame semantics and Table 1, rows B, CBF and BF.

**Assessment**  The table supplies the mapping from schemata to domain conditions. Reversing edges under symmetry and realizing all four cases on directed frames with inhabited domains are further comparisons in PhilLib.

- **local** · [`Quantified.symmetric_equivalence`](../PhilLib/Logic/Quantified.lean#L81) · [Equivalent](Graph.html#PhilLib.Quantified.symmetric_equivalence)
- **local** · [`Quantified.barcan_independent`](../PhilLib/Logic/Quantified.lean#L94) · [Independent](Graph.html#PhilLib.Quantified.barcan_independent)

<a id="origin-phillibrelevancematerial"></a>

### A tautological consequent

[Scope and interpretation](Audit.md#phillibrelevancematerial)

**Earlier basis**  Relevance.singleton and variable_sharing.

**Context only**  [restall-1993](Bibliography.md#restall-1993) · [Work](https://consequently.org/papers/simpsem.pdf) · Opening semantics, PDF pp. 3–4, ternary relation at the base point.

At the distinguished point the related pair consists of a point and itself, allowing implication to test the antecedent and consequent across the model.

**Assessment**  A single point with fixed star gives material implication. Specializing the universal frame test to that frame yields classical validity, while variable sharing rules out a conditional with an unrelated tautological consequent. These comparisons concern the library’s chosen fragment.

- **local** · [`Relevance.material`](../PhilLib/Logic/Relevance.lean#L158)
- **local** · [`Relevance.relevant_strict_classical`](../PhilLib/Logic/Relevance.lean#L170) · [Strict](Graph.html#PhilLib.Relevance.relevant_strict_classical)

<a id="origin-phillibrelevancenormal_iff"></a>

### The normal site and the Routley star

[Scope and interpretation](Audit.md#phillibrelevancenormal_iff)

**Earlier basis**  Page 484, base-world diagonal, and Section 6.1, involution for B.

**Passage**  [restall-1993](Bibliography.md#restall-1993) · [Work](https://consequently.org/papers/simpsem.pdf) · P. 484 on diagonal access and §6.1, PDF pp. 25–26, system B and A9.

**Assessment**  The diagonal and involution reconstruct the normal-point implication test and double negation. Identity and detachment follow by specialization. The contraposition equivalence also transports the failure test through the star map.

- **adapted** · [`Relevance.normal_iff`](../PhilLib/Logic/Relevance.lean#L47)
- **local** · [`Relevance.identity`](../PhilLib/Logic/Relevance.lean#L54)
- **local** · [`Relevance.detach`](../PhilLib/Logic/Relevance.lean#L58)
- **adapted** · [`Relevance.double_neg`](../PhilLib/Logic/Relevance.lean#L63) · [Equivalent](Graph.html#PhilLib.Relevance.double_neg)
- **local** · [`Relevance.contraposition`](../PhilLib/Logic/Relevance.lean#L69) · [Equivalent](Graph.html#PhilLib.Relevance.contraposition)

<a id="origin-phillibrelevancesigned_truth"></a>

### First-degree correspondence

[Scope and interpretation](Audit.md#phillibrelevancesigned_truth)

**Earlier basis**  Author PDF pp. 5–6, Definitions 9–10, star frames, verification and first-degree validity.

**Passage**  [standefer-2025](Bibliography.md#standefer-2025) · [Work](https://shawn-standefer.github.io/pdfs/classicality.pdf) · Author PDF pp. 5–6, first-degree fragment discussion and Definitions 9–10.

**Assessment**  Star verification motivates the comparison between first-degree validity and FDE. Simultaneous recovery of both support signs and construction of a two-site valuation supply the bridge to the library encoding. This treats only an implication at the outside.

- **local** · [`Relevance.signed_truth`](../PhilLib/Logic/Paraconsistency.lean#L157)
- **local** · [`Relevance.realizes`](../PhilLib/Logic/Paraconsistency.lean#L178)
- **adapted** · [`Relevance.first_degree`](../PhilLib/Logic/Paraconsistency.lean#L187) · [Equivalent](Graph.html#PhilLib.Relevance.first_degree)

<a id="origin-phillibrelevancetwin_pattern"></a>

### When variables must be shared

[Scope and interpretation](Audit.md#phillibrelevancetwin_pattern)

**Earlier basis**  Page 484 and Section 6.1, PDF pp. 4 and 26.

**Passage**  [standefer-2026](Bibliography.md#standefer-2026) · [Work](https://doi.org/10.1007/s10849-026-09477-9) · [Reading copy](https://link.springer.com/content/pdf/10.1007/s10849-026-09477-9.pdf) · Section 3, Definition 3.1 and the paragraph before Definition 3.2, PDF pp. 3–4.

[Further context · restall-1993](Bibliography.md#restall-1993)

**Assessment**  Standefer derives variable sharing for B from inheritance by sublogics of R. PhilLib reconstructs it directly on pointed simplified frames with nested implications, using Restall’s diagonal and involution. The two-site induction and the strictness witness are separate steps. A language with truth constants could defeat the unqualified test.

- **local** · [`Relevance.twin_pattern`](../PhilLib/Logic/Relevance.lean#L105)
- **adapted** · [`Relevance.variable_sharing`](../PhilLib/Logic/Relevance.lean#L135) · [Implies](Graph.html#PhilLib.Relevance.variable_sharing)
- **local** · [`Relevance.sharing_strict`](../PhilLib/Logic/Relevance.lean#L163) · [Strict](Graph.html#PhilLib.Relevance.sharing_strict)

<a id="origin-phillibrestrictedfitchcomplement"></a>

### Ordinary Boolean operations on factual claims

[Scope and interpretation](Audit.md#phillibrestrictedfitchcomplement)

**Earlier basis**  Compare states with equal first coordinates, then inspect access at both observation levels.

**Context only**  [tennant-2001](Bibliography.md#tennant-2001) · [Work](https://bpb-us-w2.wpmucdn.com/u.osu.edu/dist/a/4597/files/2014/07/tennant_ratio2001-1w66fnw.pdf) · PDF p. 2, consistency criterion for Cartesian propositions.

Tennant restricts the scope of knowability using consistency of the corresponding knowledge claim.

**Assessment**  PhilLib instead holds the fact fixed while varying observation status. Negation in both directions and conjunction preserve this invariance. The S5 relation concerns indistinguishability of the resulting observations. None of these tests defines Cartesianity.

- **local** · [`RestrictedFitch.complement`](../PhilLib/Logic/RestrictedFitch.lean#L57) · [Equivalent](Graph.html#PhilLib.RestrictedFitch.complement)
- **local** · [`RestrictedFitch.conjunction`](../PhilLib/Logic/RestrictedFitch.lean#L64)
- **local** · [`RestrictedFitch.equivalence`](../PhilLib/Logic/RestrictedFitch.lean#L72)

<a id="origin-phillibrestrictedfitchlearnable"></a>

### Factual learnability without omniscience

[Scope and interpretation](Audit.md#phillibrestrictedfitchlearnable)

**Earlier basis**  Compare the unobserved positive state with its observed counterpart.

**Context only**  [tennant-2001](Bibliography.md#tennant-2001) · [Work](https://bpb-us-w2.wpmucdn.com/u.osu.edu/dist/a/4597/files/2014/07/tennant_ratio2001-1w66fnw.pdf) · PDF p. 2, restriction of the knowability thesis.

Restricting which truths the principle covers can block a substitution involving knowledge itself.

**Assessment**  PhilLib supplies observed copies of factual states under universal possibility. Ignorance at the unobserved state coexists with factual learnability. A Moore conjunction distinguishes observation status, defeating closure and witnessing strictness with S5 knowledge. This four-state model is a separate construction.

- **local** · [`RestrictedFitch.learnable`](../PhilLib/Logic/RestrictedFitch.lean#L78)
- **local** · [`RestrictedFitch.unknown`](../PhilLib/Logic/RestrictedFitch.lean#L86)
- **local** · [`RestrictedFitch.not_closed`](../PhilLib/Logic/RestrictedFitch.lean#L92)
- **local** · [`RestrictedFitch.restricted_strict`](../PhilLib/Logic/RestrictedFitch.lean#L99) · [Strict](Graph.html#PhilLib.RestrictedFitch.restricted_strict)

<a id="origin-phillibrestrictedfitchunrestricted"></a>

### Closure under Moore conjunctions

[Scope and interpretation](Audit.md#phillibrestrictedfitchunrestricted)

**Context only**  [tennant-2001](Bibliography.md#tennant-2001) · [Work](https://bpb-us-w2.wpmucdn.com/u.osu.edu/dist/a/4597/files/2014/07/tennant_ratio2001-1w66fnw.pdf) · PDF p. 2, the unrestricted and Cartesian principles.

**Assessment**  Substituting the full vocabulary and testing closure under forming a Moore proposition are deductions about sets of admissible predicates. The closure condition suffices for collapse under the stated epistemic laws. It does not define Tennant’s syntactic consistency test.

- **local** · [`RestrictedFitch.unrestricted`](../PhilLib/Logic/RestrictedFitch.lean#L29) · [Equivalent](Graph.html#PhilLib.RestrictedFitch.unrestricted)
- **local** · [`RestrictedFitch.closure`](../PhilLib/Logic/RestrictedFitch.lean#L35) · [Equivalent](Graph.html#PhilLib.RestrictedFitch.closure)

<a id="origin-phillibsuccessortestsbooleantestsexcepton"></a>

### Finite coverage and Boolean operations

[Scope and interpretation](Audit.md#phillibsuccessortestsbooleantestsexcepton)

**Local basis**  PhilLib.Logic.SuccessorTests, BooleanTests and the induction in BooleanTests.exceptOn.

**Assessment**  For each point use pairwise distinction and complements to orient the tests, then join them along a covering list. Repetition and the empty list are allowed. Row recovery implies the other direction without using coverage.

- **local** · [`SuccessorTests.BooleanTests.exceptOn`](../PhilLib/Logic/SuccessorTests.lean#L130)
- **local** · [`SuccessorTests.finite_equivalent`](../PhilLib/Logic/SuccessorTests.lean#L167) · [Equivalent](Graph.html#PhilLib.SuccessorTests.finite_equivalent)

<a id="origin-phillibsuccessortestsrecoverscem_of_rows"></a>

### Recovering a selection verdict

[Scope and interpretation](Audit.md#phillibsuccessortestsrecoverscem_of_rows)

**Context only**  [lewis-1973](Bibliography.md#lewis-1973) · [Work](https://books.google.com/books/about/Counterfactuals.html?id=58uCQgAACAAJ) · p. 58, set-selection background as discussed in the conditional excluded middle reading.

The selected alternatives motivate the semantics used here. The report, expressive criteria and Boolean witnesses are local constructions.

**Local basis**  PhilLib.Logic.Counterfactual, cemFor_recovery_iff and PhilLib.Logic.SuccessorTests, rows_strict.

**Assessment**  Apply the row criterion to singleton alternatives. One positive test on two worlds separates the points but can miss deletion from a larger row. Assigning the two complementary tests witnesses recovery.

- **local** · [`SuccessorTests.recoversCEM_of_rows`](../PhilLib/Logic/SuccessorTests.lean#L85)
- **local** · [`SuccessorTests.rows_strict`](../PhilLib/Logic/SuccessorTests.lean#L107) · [Strict](Graph.html#PhilLib.SuccessorTests.rows_strict)

<a id="origin-phillibsuccessortestsreport_box"></a>

### Recovering the full row

[Scope and interpretation](Audit.md#phillibsuccessortestsreport_box)

**Local basis**  PhilLib.Logic.Basic, Box and Entails. PhilLib.Foundations.Reflection, Translation.Isolates with no premises.

**Assessment**  Compare all the alternatives with all but one. In the other direction, the test omitting a given point detects its membership. Constant relations realize any two rows at a specified evaluation point.

- **local** · [`SuccessorTests.report_box`](../PhilLib/Logic/SuccessorTests.lean#L37)
- **local** · [`SuccessorTests.recover_iff_omits`](../PhilLib/Logic/SuccessorTests.lean#L42)
- **local** · [`SuccessorTests.recover_iff_box`](../PhilLib/Logic/SuccessorTests.lean#L77)
- **local** · [`SuccessorTests.rows_equivalent`](../PhilLib/Logic/SuccessorTests.lean#L102) · [Equivalent](Graph.html#PhilLib.SuccessorTests.rows_equivalent)

<a id="origin-phillibtensecollapse_iff"></a>

### Iterating future possibility

[Scope and interpretation](Audit.md#phillibtensecollapse_iff)

**Passage**  [jongh-2004](Bibliography.md#jongh-2004) · [Work](https://festschriften.illc.uva.nl/D65/verbrugge.pdf) · ILLC Festschrift version, Section 2, p. 2, Lin axiom 4, the Q density axiom and the definition of F by duality.

**Assessment**  Dualizing the two box laws gives future collapse and expansion. Necessity of each structural condition uses arbitrary predicate tests. These equivalences drop global linearity and apply even at points with no future.

- **adapted** · [`Tense.collapse_iff`](../PhilLib/Logic/Tense.lean#L130) · [Equivalent](Graph.html#PhilLib.Tense.collapse_iff)
- **adapted** · [`Tense.expansion_iff`](../PhilLib/Logic/Tense.lean#L139) · [Equivalent](Graph.html#PhilLib.Tense.expansion_iff)

<a id="origin-phillibtenseconverse_iff"></a>

### Two directions of tense

[Scope and interpretation](Audit.md#phillibtenseconverse_iff)

**Passage**  [wolter-1998](Bibliography.md#wolter-1998) · [Work](https://cgi.csc.liv.ac.uk/~frank/publ/paper8.pdf) · Section 6, page 15, S4.t and the definition of a tense frame.

**Assessment**  The two interaction principles motivate recovering converse access. Soundness reconstructs a weaker tense fragment on arbitrary relations. Duality, the truth assignment at an instant and the last-point failure are separate calculations without seriality.

- **adapted** · [`Tense.converse_iff`](../PhilLib/Logic/Tense.lean#L36) · [Equivalent](Graph.html#PhilLib.Tense.converse_iff)
- **local** · [`Tense.sometime_iff`](../PhilLib/Logic/Tense.lean#L79) · [Equivalent](Graph.html#PhilLib.Tense.sometime_iff)
- **local** · [`Tense.skeleton`](../PhilLib/Logic/Tense.lean#L99)
- **adapted** · [`Tense.sound`](../PhilLib/Logic/Tense.lean#L106)
- **local** · [`Tense.end_counterexample`](../PhilLib/Logic/Tense.lean#L117)

<a id="origin-phillibtenseever_iff"></a>

### What the three tenses cover

[Scope and interpretation](Audit.md#phillibtenseever_iff)

**Earlier basis**  Tense.Ever and Inventory.Model.

**Local basis**  Tense.Ever, WithinTense and TemporalOntology.Eternalism.

**Assessment**  A singleton occurrence tests whether any date is outside past, present and future. Comparability makes the disjunction exhaustive. Applying it to each occurrence predicate then identifies the tensed inventory with the unrestricted one under that background.

- **local** · [`Tense.ever_iff`](../PhilLib/Logic/TemporalApplications.lean#L28) · [Equivalent](Graph.html#PhilLib.Tense.ever_iff)
- **local** · [`Tense.eternal_iff`](../PhilLib/Logic/TemporalApplications.lean#L39) · [Equivalent](Graph.html#PhilLib.Tense.eternal_iff)

<a id="origin-phillibtenseisolated_exchange"></a>

### The exact scope of both tense tests

[Scope and interpretation](Audit.md#phillibtenseisolated_exchange)

**Earlier basis**  TemporalOntology.both_iff and Tense.isolated.

**Local basis**  Tense.isolated, TemporalOntology.scope_iff and the disconnected calendar.

**Assessment**  One individual at an isolated date satisfies the local exchange tests. Varying that date detects each incomparable pair when the conclusion must hold in every inventory. Local linearity in each direction still permits two disconnected components, separating it from full comparability.

- **local** · [`Tense.isolated_exchange`](../PhilLib/Logic/TemporalApplications.lean#L60)
- **local** · [`Tense.exchange_iff`](../PhilLib/Logic/TemporalApplications.lean#L74) · [Equivalent](Graph.html#PhilLib.Tense.exchange_iff)
- **local** · [`Tense.local_strict`](../PhilLib/Logic/TemporalApplications.lean#L82) · [Strict](Graph.html#PhilLib.Tense.local_strict)

<a id="origin-phillibtenselin_iff"></a>

### Forward and backward linearity

[Scope and interpretation](Audit.md#phillibtenselin_iff)

**Passage**  [jongh-2004](Bibliography.md#jongh-2004) · [Work](https://festschriften.illc.uva.nl/D65/verbrugge.pdf) · ILLC Festschrift version, Section 2, p. 2, Lin schemata 5(a) and 5(b).

**Assessment**  The two linearity schemata transfer to converse-directed relations on cones. The independence theorem then ranges over strict partial orders, allowing splits and merges excluded in linear time.

- **adapted** · [`Tense.lin_iff`](../PhilLib/Logic/Tense.lean#L159) · [Equivalent](Graph.html#PhilLib.Tense.lin_iff)
- **adapted** · [`Tense.cone_past`](../PhilLib/Logic/Tense.lean#L172)
- **local** · [`Tense.linearities`](../PhilLib/Logic/Tense.lean#L185) · [Independent](Graph.html#PhilLib.Tense.linearities)

<a id="origin-phillibtimeexamplesdelayed_open"></a>

### Early and delayed branching

[Scope and interpretation](Audit.md#phillibtimeexamplesdelayed_open)

**Earlier basis**  Time.Examples.fork and delayed with future_em_equivalent_intersection and linear_equivalent_determinate.

**Context only**  [rumberg-2023](Bibliography.md#rumberg-2023) · [Work](https://pure.au.dk/ws/portalfiles/portal/304657717/Rumberg_Lauer_2023_What_If_and_When_Conditionals_Tense_and_Branching_Time.pdf) · Sections 3.2.1–3.2.2, PDF pp. 9–10, future truth and settledness.

Peircean future truth requires a later witness on every history. Ockhamist evaluation fixes a history.

**Assessment**  A fork with one eventful leaf defeats the universal future alternatives. Settledness there is agreement of the two leaves. A stem shared before the split suffices for the future disjunction for every predicate, though later occurrences can still differ. The branch shapes are constructed here.

- **local** · [`Time.Examples.delayed_open`](../PhilLib/Logic/Time.lean#L350) · [Separates](Graph.html#PhilLib.Time.Examples.delayed_open)
- **local** · [`Time.Examples.fork_settled_equivalent_uniform`](../PhilLib/Logic/Time.lean#L359) · [Equivalent](Graph.html#PhilLib.Time.Examples.fork_settled_equivalent_uniform)
- **local** · [`Time.Examples.fork_unsettled`](../PhilLib/Logic/Time.lean#L383)
- **local** · [`Time.Examples.fork_refutes_future_em`](../PhilLib/Logic/Time.lean#L390)

<a id="origin-phillibtimeexamplesdeterminacy_strict_excludedmiddle"></a>

### Strict temporal comparisons

[Scope and interpretation](Audit.md#phillibtimeexamplesdeterminacy_strict_excludedmiddle)

**Earlier basis**  Time.history_excluded_middle and Time.Examples.line, fork and shared_strict_inevitable.

**Context only**  [rumberg-2023](Bibliography.md#rumberg-2023) · [Work](https://pure.au.dk/ws/portalfiles/portal/304657717/Rumberg_Lauer_2023_What_If_and_When_Conditionals_Tense_and_Branching_Time.pdf) · Sections 3.2.1–3.2.2, the two clauses for the future.

Changing whether truth is assessed relative to one history or all histories changes the placement of the event witness.

**Assessment**  Excluded middle within each history can coexist with lack of determinacy. On the fork, inevitability implies possibility with strict inclusion. A common witness implies inevitability but branch-specific witnesses may differ. These comparisons range over different carriers and cannot be chained directly.

- **local** · [`Time.Examples.determinacy_strict_excludedMiddle`](../PhilLib/Logic/Time.lean#L396) · [Strict](Graph.html#PhilLib.Time.Examples.determinacy_strict_excludedMiddle)
- **local** · [`Time.Examples.inevitable_strict_possible`](../PhilLib/Logic/Time.lean#L404) · [Strict](Graph.html#PhilLib.Time.Examples.inevitable_strict_possible)
- **local** · [`Time.Examples.shared_strict_inevitable`](../PhilLib/Logic/Time.lean#L411) · [Strict](Graph.html#PhilLib.Time.Examples.shared_strict_inevitable)

<a id="origin-phillibtimedeterminacy_equivalent_collapse"></a>

### Linearity and agreement

[Scope and interpretation](Audit.md#phillibtimedeterminacy_equivalent_collapse)

**Context only**  [thomason-2007](Bibliography.md#thomason-2007) · [Work](https://web.eecs.umich.edu/~rthomaso/documents/indeterminism/indettns.pdf) · Definition 2.1 and Definition 2.2, clause 1, PDF pp. 2–3.

**Assessment**  The calculation assumes a covering family of maximal future chains. The two determinacy tests compare path quantifiers, maximality supplies coverage in a linear cone and singleton predicates expose branching. These characterizations depend on the chosen predicate language.

- **local** · [`Time.determinacy_equivalent_collapse`](../PhilLib/Logic/Time.lean#L241) · [Equivalent](Graph.html#PhilLib.Time.determinacy_equivalent_collapse)
- **local** · [`Time.determinacy_equivalent_agreement`](../PhilLib/Logic/Time.lean#L254) · [Equivalent](Graph.html#PhilLib.Time.determinacy_equivalent_agreement)
- **local** · [`Time.all_nodes_of_linear`](../PhilLib/Logic/Time.lean#L264)
- **local** · [`Time.linear_equivalent_determinate`](../PhilLib/Logic/Time.lean#L268) · [Equivalent](Graph.html#PhilLib.Time.linear_equivalent_determinate)
- **local** · [`Time.linear_equivalent_shared`](../PhilLib/Logic/Time.lean#L282) · [Equivalent](Graph.html#PhilLib.Time.linear_equivalent_shared)

<a id="origin-phillibtimeduring_followedby"></a>

### Observation windows and temporal succession

[Scope and interpretation](Audit.md#phillibtimeduring_followedby)

**Local basis**  PhilLib.Logic.Time definitions and proofs, beginning with PhilLib.Time.during_followedBy.

**Assessment**  Reassociate the witnesses to composition, then probe the rows with individual dates and use the local comparability condition.

- **local** · [`Time.during_followedBy`](../PhilLib/Logic/Time.lean#L46)
- **local** · [`Time.during_total_iff`](../PhilLib/Logic/Time.lean#L71)
- **local** · [`Time.during_next_iff`](../PhilLib/Logic/Time.lean#L82)
- **local** · [`Time.during_comparable`](../PhilLib/Logic/Time.lean#L128)

<a id="origin-phillibtimeduring_map_iff"></a>

### Recoding dated occurrences

[Scope and interpretation](Audit.md#phillibtimeduring_map_iff)

**Local basis**  PhilLib.Logic.Time definitions and proofs, beginning with PhilLib.Time.during_map_iff.

**Assessment**  Test the image with singleton predicates, expand the occurrence pair and inspect the admissibility of each visible label.

- **local** · [`Time.during_map_iff`](../PhilLib/Logic/Time.lean#L53)
- **local** · [`Time.during_occurrences`](../PhilLib/Logic/Time.lean#L106)
- **local** · [`Time.during_exchange_iff`](../PhilLib/Logic/Time.lean#L113)

<a id="origin-phillibtimefuture_em_equivalent_intersection"></a>

### Historical excluded middle

[Scope and interpretation](Audit.md#phillibtimefuture_em_equivalent_intersection)

**Context only**  [rumberg-2023](Bibliography.md#rumberg-2023) · [Work](https://pure.au.dk/ws/portalfiles/portal/304657717/Rumberg_Lauer_2023_What_If_and_When_Conditionals_Tense_and_Branching_Time.pdf) · Section 3.2.1, Peirceanism, Future clause, PDF p. 9 in the Aarhus copy.

**Assessment**  The published future clause determines the order of path and moment quantifiers. Characterizing the disjunction by pairwise intersection requires a language rich enough to test membership of a chosen path. It does not require a node shared by every path.

- **local** · [`Time.future_em_equivalent_intersection`](../PhilLib/Logic/Time.lean#L184) · [Equivalent](Graph.html#PhilLib.Time.future_em_equivalent_intersection)

<a id="origin-phillibtimepossible_iff"></a>

### Events on represented histories

[Scope and interpretation](Audit.md#phillibtimepossible_iff)

**Passage**  [thomason-2007](Bibliography.md#thomason-2007) · [Work](https://web.eecs.umich.edu/~rthomaso/documents/indeterminism/indettns.pdf) · March 2007 manuscript, Definition 2.2, clauses 4–5, PDF p. 3.

**Assessment**  The future and historical clauses motivate the two-history test for unsettledness and classical disjunction along one path. The remaining implications use coverage, a shared witness or a nonempty index. A path-dependent future event need have no common witness.

- **local** · [`Time.possible_iff`](../PhilLib/Logic/Time.lean#L204)
- **local** · [`Time.shared_implies_inevitable`](../PhilLib/Logic/Time.lean#L213) · [Implies](Graph.html#PhilLib.Time.shared_implies_inevitable)
- **local** · [`Time.inevitable_implies_possible`](../PhilLib/Logic/Time.lean#L217) · [Implies](Graph.html#PhilLib.Time.inevitable_implies_possible)
- **adapted** · [`Time.unsettled_iff`](../PhilLib/Logic/Time.lean#L222)
- **adapted** · [`Time.history_excluded_middle`](../PhilLib/Logic/Time.lean#L237)

<a id="origin-phillibbox_elim_iff_edge"></a>

### Modal tests at two evaluation points

[Scope and interpretation](Audit.md#phillibbox_elim_iff_edge)

**Local basis**  PhilLib.Logic.Basic definitions and proofs, beginning with PhilLib.box_elim_iff_edge.

**Assessment**  Use a successor predicate or a singleton to recover an edge, then apply row inclusion to the universal or existential test.

- **local** · [`box_elim_iff_edge`](../PhilLib/Logic/Basic.lean#L78)
- **local** · [`diamond_intro_iff_edge`](../PhilLib/Logic/Basic.lean#L84)
- **local** · [`box_transfer_iff`](../PhilLib/Logic/Basic.lean#L94)
- **local** · [`diamond_transfer_iff`](../PhilLib/Logic/Basic.lean#L101)

<a id="origin-phillibdiamond_mp"></a>

### Ordered paths and modal return

[Scope and interpretation](Audit.md#phillibdiamond_mp)

**Local basis**  PhilLib.Logic.Basic definitions and proofs, beginning with PhilLib.diamond_mp.

**Assessment**  Keep the same witness for the conditional, then test nested modalities with a row predicate and a singleton at the starting point.

- **local** · [`diamond_mp`](../PhilLib/Logic/Basic.lean#L67)
- **local** · [`box_chain_iff`](../PhilLib/Logic/Basic.lean#L110)
- **local** · [`box_diamond_return_iff`](../PhilLib/Logic/Basic.lean#L118)

<a id="origin-phillibnecessitate"></a>

### Normal modal semantics

[Scope and interpretation](Audit.md#phillibnecessitate)

**Context only**  [benzmuller-2015](Bibliography.md#benzmuller-2015) · [Work](https://arxiv.org/pdf/1507.08717) · Section 2, lifted connectives and validity on PDF pp. 2–3.

**Assessment**  Lifted modalities and validity supply the truth clauses. The five results are elementary deductions in PhilLib from universal and existential access, including vacuous boxes at dead ends. The citation does not assign priority for these laws.

- **local** · [`necessitate`](../PhilLib/Logic/Basic.lean#L37)
- **local** · [`box_mp`](../PhilLib/Logic/Basic.lean#L41)
- **local** · [`box_mono`](../PhilLib/Logic/Basic.lean#L46)
- **local** · [`box_and`](../PhilLib/Logic/Basic.lean#L51)
- **local** · [`diamond_dual`](../PhilLib/Logic/Basic.lean#L57)

<a id="origins-metaethics"></a>

## Metaethics

[Separating aptitude and verdict](Derivations.md#origin-phillibmoralclaimsbivalence_iff) · [Practical expression and hybrid speech acts](Derivations.md#origin-phillibmoralclaimscomponents) · [Success or systematic error](Derivations.md#origin-phillibmoralclaimserror_iff) · [Which claims are in error?](Derivations.md#origin-phillibmoralclaimsgap_strict) · [Stance invariance and realist success](Derivations.md#origin-phillibmoralclaimsinvariant_iff) · [Actual totality and error](Derivations.md#origin-phillibmoralclaimsno_success_iff) · [Normative updating and factual information](Derivations.md#origin-phillibnormembeddingfactual_iff) · [Changing meaning under embedding](Derivations.md#origin-phillibnormembeddingshift_iff) · [Valid arguments without changing the antecedent](Derivations.md#origin-phillibnormembeddingstates_iff)

<a id="origin-phillibmoralclaimsbivalence_iff"></a>

### Separating aptitude and verdict

[Scope and interpretation](Audit.md#phillibmoralclaimsbivalence_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [mackie-1977](Bibliography.md#mackie-1977) · [Work](https://spot.colorado.edu/~heathwoo/readings/mackie.pdf) · Chapter 1, p. 35, discussion of the claim to objectivity.

Mackie takes ordinary moral judgments to involve a claim to objective prescriptivity and says that such claims are false.

**Assessment**  PhilLib separates belief expression and truth aptitude from totality. Total verdicts at all stances recover its bivalent test. Given propositional content, total verdicts at actuality alone turn absence of success into systematic actual falsity. Without this last premise a missing verdict is the other possibility. The gap alternative belongs to this semantics.

- **local** · [`MoralClaims.bivalence_iff`](../PhilLib/Metaethics/Partial.lean#L36) · [Equivalent](Graph.html#PhilLib.MoralClaims.bivalence_iff)
- **local** · [`MoralClaims.actual_error_iff`](../PhilLib/Metaethics/Partial.lean#L48) · [Equivalent](Graph.html#PhilLib.MoralClaims.actual_error_iff)
- **local** · [`MoralClaims.missing_verdict`](../PhilLib/Metaethics/Partial.lean#L64) · [Equivalent](Graph.html#PhilLib.MoralClaims.missing_verdict)

<a id="origin-phillibmoralclaimscomponents"></a>

### Practical expression and hybrid speech acts

[Scope and interpretation](Audit.md#phillibmoralclaimscomponents)

**Earlier basis**  Chapter VI, descriptive and normative uses of ethical terms, linked PDF pp. 66–67.

**Passage**  [ayer-language-truth-and](Bibliography.md#ayer-language-truth-and) · [Work](https://www.daimon.org/lib/ebooks/LTL-Ayer.pdf) · Chapter VI, PDF pp. 66–68, especially the theft example and expression of disapproval on PDF p. 68.

**Assessment**  Ayer’s contrast between expressing disapproval and making an assertion motivates the pure case and the distinction between absence of a verdict and falsehood. Universal exclusions and separate realizations make the conflict stronger than the textual example. The four combinations allow hybrid positions.

- **local** · [`MoralClaims.components`](../PhilLib/Metaethics/Realism.lean#L119) · [Independent](Graph.html#PhilLib.MoralClaims.components)
- **adapted** · [`MoralClaims.pure_conflict`](../PhilLib/Metaethics/Realism.lean#L125) · [Conflict](Graph.html#PhilLib.MoralClaims.pure_conflict)
- **adapted** · [`MoralClaims.no_verdict`](../PhilLib/Metaethics/Realism.lean#L131) · [Separates](Graph.html#PhilLib.MoralClaims.no_verdict)

<a id="origin-phillibmoralclaimserror_iff"></a>

### Success or systematic error

[Scope and interpretation](Audit.md#phillibmoralclaimserror_iff)

**Earlier basis**  Chapter 1, error theory and the claim to objectivity, linked PDF p. 11.

**Passage**  [mackie-1977](Bibliography.md#mackie-1977) · [Work](https://spot.colorado.edu/~heathwoo/readings/mackie.pdf) · Chapter 1, discussion of the claim to objectivity and the error theory, PDF p. 11.

**Assessment**  The error reading reconstructs the mistaken objective purport of ordinary positive claims by requiring belief expression and bivalent failure throughout. Once this domain is fixed, the partition, realizability of both sides of the conflict and the strict inclusion follow inside the model.

- **adapted** · [`MoralClaims.error_iff`](../PhilLib/Metaethics/Realism.lean#L57) · [Equivalent](Graph.html#PhilLib.MoralClaims.error_iff)
- **local** · [`MoralClaims.partition`](../PhilLib/Metaethics/Realism.lean#L74) · [Equivalent](Graph.html#PhilLib.MoralClaims.partition)
- **local** · [`MoralClaims.error_conflict`](../PhilLib/Metaethics/Realism.lean#L109) · [Conflict](Graph.html#PhilLib.MoralClaims.error_conflict)
- **local** · [`MoralClaims.minimal_strict`](../PhilLib/Metaethics/Realism.lean#L114) · [Strict](Graph.html#PhilLib.MoralClaims.minimal_strict)

<a id="origin-phillibmoralclaimsgap_strict"></a>

### Which claims are in error?

[Scope and interpretation](Audit.md#phillibmoralclaimsgap_strict)

**Earlier basis**  Chapter 1, discussion of the claim to objectivity and error theory

**Context only**  [mackie-1977](Bibliography.md#mackie-1977) · [Work](https://spot.colorado.edu/~heathwoo/readings/mackie.pdf) · Chapter 1, discussion of the claim to objectivity and error theory, PDF p. 11.

**Assessment**  Mackie motivates distinguishing propositional error from mere failure to be true. The two strict tests successively require actual falsity and a global condition on verdicts. The gap and partial treatments are rival semantics supplied by the library.

- **local** · [`MoralClaims.gap_strict`](../PhilLib/Metaethics/Partial.lean#L88) · [Strict](Graph.html#PhilLib.MoralClaims.gap_strict)
- **local** · [`MoralClaims.global_strict`](../PhilLib/Metaethics/Partial.lean#L99) · [Strict](Graph.html#PhilLib.MoralClaims.global_strict)

<a id="origin-phillibmoralclaimsinvariant_iff"></a>

### Stance invariance and realist success

[Scope and interpretation](Audit.md#phillibmoralclaimsinvariant_iff)

**Context only**  [railton-1986](Bibliography.md#railton-1986) · [Work](https://r.jordan.im/download/philosophy/railton1986.pdf) · Discussion of objective interests, Lonnie and the informed standpoint, linked PDF pp. 13–14.

**Assessment**  Lonnie’s better-informed counterpart can want something different for him. PhilLib instead tests the factorization of verdicts through a single stance-independent function. Boolean reports and a constant assignment separate robust from minimal success without reconstructing the explanatory role of informed interests.

- **local** · [`MoralClaims.invariant_iff`](../PhilLib/Metaethics/Realism.lean#L49) · [Equivalent](Graph.html#PhilLib.MoralClaims.invariant_iff)
- **local** · [`MoralClaims.cognitive_report`](../PhilLib/Metaethics/Realism.lean#L86)
- **local** · [`MoralClaims.stable`](../PhilLib/Metaethics/Realism.lean#L97)
- **local** · [`MoralClaims.robust_strict`](../PhilLib/Metaethics/Realism.lean#L101) · [Strict](Graph.html#PhilLib.MoralClaims.robust_strict)

<a id="origin-phillibmoralclaimsno_success_iff"></a>

### Actual totality and error

[Scope and interpretation](Audit.md#phillibmoralclaimsno_success_iff)

**Local basis**  Practice.verdict and Success.

**Assessment**  Case analysis on each actual Boolean verdict excludes truth under failure of success. A gap would block this inference.

- **local** · [`MoralClaims.no_success_iff`](../PhilLib/Metaethics/Realism.lean#L139)

<a id="origin-phillibnormembeddingfactual_iff"></a>

### Normative updating and factual information

[Scope and interpretation](Audit.md#phillibnormembeddingfactual_iff)

**Earlier basis**  Project a set of pairs onto the factual coordinate before and after intersection with a norm.

**Local basis**  NormEmbedding.update, factual and Accept.

**Assessment**  Intersecting the state with a normative atom preserves its factual projection precisely when each live world still has some compatible standard. A product state with a possible satisfying standard suffices. Correlating one norm with one fact instead makes that fact accepted after a nonempty update. This is a result about the chosen update and projection.

- **local** · [`NormEmbedding.factual_iff`](../PhilLib/Metaethics/Embedding.lean#L125) · [Equivalent](Graph.html#PhilLib.NormEmbedding.factual_iff)
- **local** · [`NormEmbedding.rectangular`](../PhilLib/Metaethics/Embedding.lean#L133) · [Equivalent](Graph.html#PhilLib.NormEmbedding.rectangular)
- **local** · [`NormEmbedding.correlation`](../PhilLib/Metaethics/Embedding.lean#L142) · [Separates](Graph.html#PhilLib.NormEmbedding.correlation)

<a id="origin-phillibnormembeddingshift_iff"></a>

### Changing meaning under embedding

[Scope and interpretation](Audit.md#phillibnormembeddingshift_iff)

**Earlier basis**  For necessity take the conclusion to be the embedded interpretation. Contrast a false reading and a mandatory bivalent report.

**Context only**  [geach-1965](Bibliography.md#geach-1965) · [Work](https://phil302ethicaltheory.weebly.com/uploads/1/2/8/7/12874574/geach_-_assertion.pdf) · pp. 463–464, modus ponens and the example of tormenting a cat.

Geach requires a stable meaning for the evaluative predicate across the argument even though uttering the conditional involves no corresponding act of condemnation.

**Assessment**  For detachment alone, quantification over every conclusion yields a weaker exact condition, pointwise implication from the standalone to the embedded reading. Treating the antecedent as always false is a constructed failure case. The separate conflict depends on requiring an actual verdict in a practice that rules out all verdicts. Neither test characterizes expressivism generally.

- **local** · [`NormEmbedding.shift_iff`](../PhilLib/Metaethics/Embedding.lean#L103) · [Equivalent](Graph.html#PhilLib.NormEmbedding.shift_iff)
- **local** · [`NormEmbedding.force_failure`](../PhilLib/Metaethics/Embedding.lean#L111) · [Separates](Graph.html#PhilLib.NormEmbedding.force_failure)
- **local** · [`NormEmbedding.force_conflict`](../PhilLib/Metaethics/Embedding.lean#L153) · [Conflict](Graph.html#PhilLib.NormEmbedding.force_conflict)

<a id="origin-phillibnormembeddingstates_iff"></a>

### Valid arguments without changing the antecedent

[Scope and interpretation](Audit.md#phillibnormembeddingstates_iff)

**Earlier basis**  Concluding discussion of the conditional about a bad action and a younger brother.

**Passage**  [geach-1965](Bibliography.md#geach-1965) · [Work](https://phil302ethicaltheory.weebly.com/uploads/1/2/8/7/12874574/geach_-_assertion.pdf) · Pp. 463–464, the conditional about the younger brother, the cat and the repeated use of “bad” (PDF pp. 16–17).

**Assessment**  Geach requires the same content in an asserted premise and a conditional antecedent for detachment to work. Detachment and the unasserted antecedent test transfer this demand to acceptance in states. Singleton states, splitting a valuation and recovering classical consequence rely on the full product of arbitrary assignments.

- **local** · [`NormEmbedding.states_iff`](../PhilLib/Metaethics/Embedding.lean#L37) · [Equivalent](Graph.html#PhilLib.NormEmbedding.states_iff)
- **local** · [`NormEmbedding.realize`](../PhilLib/Metaethics/Embedding.lean#L48)
- **local** · [`NormEmbedding.consequence_iff`](../PhilLib/Metaethics/Embedding.lean#L55) · [Equivalent](Graph.html#PhilLib.NormEmbedding.consequence_iff)
- **adapted** · [`NormEmbedding.detach`](../PhilLib/Metaethics/Embedding.lean#L86) · [Implies](Graph.html#PhilLib.NormEmbedding.detach)
- **adapted** · [`NormEmbedding.unasserted`](../PhilLib/Metaethics/Embedding.lean#L92) · [Separates](Graph.html#PhilLib.NormEmbedding.unasserted)

<a id="origins-metaphysics"></a>

## Metaphysics

[Independence of causal tests](Derivations.md#origin-phillibcausationexamplesbutfor_strict_contingent) · [Dependence and contingency](Derivations.md#origin-phillibcausationbutfor_equivalent_intervention) · [Direction of a response difference](Derivations.md#origin-phillibcausationinterventions_differ) · [Two-input response patterns](Derivations.md#origin-phillibcausationoverdetermination_verdict) · [A boundary for exposing contingencies](Derivations.md#origin-phillibcausemembershipbinary_iff) · [Minimal intervention sets](Derivations.md#origin-phillibcausemembershippart_iff) · [Historical profiles as identity tests](Derivations.md#origin-phillibconstitutionhistorical_iff) · [The statue and its material](Derivations.md#origin-phillibconstitutionidentity_at_issue) · [Actual coincidence and modal divergence](Derivations.md#origin-phillibconstitutionscenario_at_issue) · [Twins and multiple representation](Derivations.md#origin-phillibcounterpartconjunction_iff) · [Inclusion of candidate sets](Derivations.md#origin-phillibcounterpartidentity_iff) · [A representative in another world](Derivations.md#origin-phillibcounterpartpossibility_strict) · [Uniform versus replaceable witnesses](Derivations.md#origin-phillibdependencefixed_iff) · [Rigid and one-sided requirements](Derivations.md#origin-phillibdependencerigid_self) · [Roles and individual requisites](Derivations.md#origin-phillibdependencesingleton_iff) · [Indifference to coextensive labels](Derivations.md#origin-phillibessenceanalysis_invariant) · [Two modal tests of essentiality](Derivations.md#origin-phillibessencecategorical_implies) · [Fine’s singleton objection](Derivations.md#origin-phillibessencemembership_necessary) · [Which singleton assumptions can coexist?](Derivations.md#origin-phillibessencepair_setting) · [Foundations under well-foundedness](Derivations.md#origin-phillibgroundingasymmetry) · [Strict orders and foundations](Derivations.md#origin-phillibgroundingdescent) · [Some foundation versus all paths](Derivations.md#origin-phillibgroundingfounded_strict) · [Two routes to a ground](Derivations.md#origin-phillibgroundingladder_strict) · [A regress without a cycle](Derivations.md#origin-phillibgroundingregress_strict) · [Two symmetric spheres](Derivations.md#origin-phillibidentityspheresexchange) · [Binary relations on unary profiles](Derivations.md#origin-phillibidentityspheresno_invariant_representation) · [The cost of invariant vocabulary](Derivations.md#origin-phillibidentityspherespii_strict_leibniz) · [Invariant tests and overlap tests](Derivations.md#origin-phillibidentityinvariant_pii_equivalent_rigidity) · [Which profiles determine identity](Derivations.md#origin-phillibidentityleibniz) · [Separation by thisness](Derivations.md#origin-phillibidentitypii_of_thisnesses) · [Local quantification and nonactual witnesses](Derivations.md#origin-phillibinventoryall_iff) · [Constancy and the Barcan test](Derivations.md#origin-phillibinventoryglobal_iff) · [When the two inventory policies can coincide](Derivations.md#origin-phillibinventoryjoint_range_iff) · [How many nonactual witnesses?](Derivations.md#origin-phillibinventoryrange_conflict) · [Inference from a governing relation](Derivations.md#origin-philliblawsinference_needed) · [Best deductive systems](Derivations.md#origin-philliblawslaw_some) · [Tied systems and accidental regularities](Derivations.md#origin-philliblawsstudy_theorem) · [Variation at fixed facts](Derivations.md#origin-philliblawssupervenes) · [Splitting a region](Derivations.md#origin-phillibmereologybinarypartsorder) · [Atoms and gunk under strong supplementation](Derivations.md#origin-phillibmereologybinarypartssupplemented_conflict) · [Infinite descent despite atoms](Derivations.md#origin-phillibmereologyregionsdescending) · [Atomic regions with supplementation](Derivations.md#origin-phillibmereologyregionsorder) · [Orders with and without atoms](Derivations.md#origin-phillibmereologydiscrete) · [Uniqueness of wholes](Derivations.md#origin-phillibmereologyextensionality) · [Local failure of atomism](Derivations.md#origin-phillibmereologygunk_iff_no_atom) · [Atoms as minimal parts](Derivations.md#origin-phillibmereologyproper_strict) · [Existence and uniqueness of fusions](Derivations.md#origin-phillibmereologyrecover_iff) · [Recovering parthood from overlap](Derivations.md#origin-phillibmereologyweak_of_strong) · [Recovery of predicate and resemblance classes](Derivations.md#origin-phillibnominalismmaximal_iff) · [Companionship and exact reconstruction](Derivations.md#origin-phillibnominalismno_nesting) · [Goodman's imperfect community](Derivations.md#origin-phillibnominalismtriangle_sharing) · [Whole presence and absence of slices](Derivations.md#origin-phillibpersistenceall_parts_unsliced) · [Instantaneous parts and overlap fusion](Derivations.md#origin-phillibpersistencesliced_fusion) · [When fusion recovers slicing](Derivations.md#origin-phillibpersistencesliced_iff) · [Temporal direction](Derivations.md#origin-phillibpersonalidentitydelayedsplitforward) · [Delayed competition](Derivations.md#origin-phillibpersonalidentitydelayedsplitlocal_failure) · [A crossed chain of equalities](Derivations.md#origin-phillibpersonalidentityfissionscopecrossedforward) · [An irredundant set of links](Derivations.md#origin-phillibpersonalidentityfissionscopecrossedjoint_iff) · [Delayed branching](Derivations.md#origin-phillibpersonalidentityfissionscopedelayedfits_unique) · [An incomplete forward fork](Derivations.md#origin-phillibpersonalidentityfissionscopeskippedincomplete) · [Identifications forced by a walk](Derivations.md#origin-phillibpersonalidentityfissionscopewalkequal) · [Consecutive dates](Derivations.md#origin-phillibpersonalidentityfissionscopeadjacent_forward) · [Consistency versus exact representation](Derivations.md#origin-phillibpersonalidentityfissionscopefits_iff) · [Two independent local bans](Derivations.md#origin-phillibpersonalidentityfissionscopefits_local) · [A sharp lower bound on stages](Derivations.md#origin-phillibpersonalidentityfissionscopefour_needed) · [Fusion despite forward uniqueness](Derivations.md#origin-phillibpersonalidentityfusionno_split_insufficient) · [Fission as a three-way conflict](Derivations.md#origin-phillibpersonalidentitysplitbranches) · [Direct connections and chains](Derivations.md#origin-phillibpersonalidentitycontinuous_transitive) · [Blocking branches at the endpoint](Derivations.md#origin-phillibpersonalidentityexcludes_fission) · [Memory and label preservation](Derivations.md#origin-phillibpersonalidentitymemory_strict) · [Exact resemblance classes](Derivations.md#origin-phillibqualitiesinstantiates_iff) · [Individuating bundles](Derivations.md#origin-phillibqualitiesparticular_implies) · [Duplicate bundles and identity](Derivations.md#origin-phillibqualitiesreplica_failure) · [Common qualities and particular instances](Derivations.md#origin-phillibqualitiesshared_implies) · [Some or every sortal](Derivations.md#origin-phillibsubstanceall_iff) · [Phase predicates in a career](Derivations.md#origin-phillibsubstancecareers_some) · [Reidentifying a bearer and identifying a dated record](Derivations.md#origin-phillibsubstanceprofile_iff) · [The least growing inventory](Derivations.md#origin-phillibtemporalontologygrowth) · [Pairwise separation under turnover](Derivations.md#origin-phillibtemporalontologypresent_growing) · [Novelty at a stage and proper inclusion](Derivations.md#origin-phillibtemporalontologyproper_of_fresh) · [Taking a witness outside a tense operator](Derivations.md#origin-phillibtemporalontologyscope_iff) · [The builder’s inventory](Derivations.md#origin-phillibtheseusdisjoint_hulls) · [One plank per repair](Derivations.md#origin-phillibtheseusone_at_a_time) · [Two ships at the final date](Derivations.md#origin-phillibtheseusreassembly_trilemma) · [Opposing judgments about survival](Derivations.md#origin-phillibtheseusservice_model) · [The contextual meaning of actual](Derivations.md#origin-phillibworldsactual_iff) · [Accessibility and concrete ties](Derivations.md#origin-phillibworldssingles_iff) · [Concrete worlds and worldbound individuals](Derivations.md#origin-phillibworldsworldbound)

<a id="origin-phillibcausationexamplesbutfor_strict_contingent"></a>

### Independence of causal tests

[Scope and interpretation](Audit.md#phillibcausationexamplesbutfor_strict_contingent)

**Earlier basis**  PhilLib.Causation.Examples.direct, joint, redundant, irrelevant and contingent_sufficient_independent.

**Passage**  [halpern-2015](Bibliography.md#halpern-2015) · [Work](https://arxiv.org/abs/1505.00162) · [Reading copy](https://arxiv.org/pdf/1505.00162) · Proposition 2.2 and Example 3.1, arXiv PDF pp. 4–5.

A singleton but-for cause satisfies all three HP definitions. With the disjunctive fire the original and updated tests allow a nonactual contingency and the modified test requires a joint cause.

**Assessment**  The strict implication uses the actual background for the forward direction and disjunction for separation. The two independence results add response tables and quantify sufficiency over all backgrounds. A constantly positive outcome is needed for sufficiency without any positive difference.

- **adapted** · [`Causation.Examples.butFor_strict_contingent`](../PhilLib/Metaphysics/Causation.lean#L164) · [Strict](Graph.html#PhilLib.Causation.Examples.butFor_strict_contingent)
- **local** · [`Causation.Examples.butFor_sufficient_independent`](../PhilLib/Metaphysics/Causation.lean#L169) · [Independent](Graph.html#PhilLib.Causation.Examples.butFor_sufficient_independent)
- **local** · [`Causation.Examples.contingent_sufficient_independent`](../PhilLib/Metaphysics/Causation.lean#L177) · [Independent](Graph.html#PhilLib.Causation.Examples.contingent_sufficient_independent)

<a id="origin-phillibcausationbutfor_equivalent_intervention"></a>

### Dependence and contingency

[Scope and interpretation](Audit.md#phillibcausationbutfor_equivalent_intervention)

**Earlier basis**  §2, Definition 2.1 and the distinction between AC2(a) and AC2(am).

**Passage**  [halpern-2015](Bibliography.md#halpern-2015) · [Work](https://arxiv.org/abs/1505.00162) · [Reading copy](https://arxiv.org/pdf/1505.00162) · Section 2, Definition 2.1, AC2(a), AC2(am) and Proposition 2.2, arXiv manuscript.

**Assessment**  Halpern’s result on but-for causes motivates choosing the actual background as one allowed contingency. The observational encoding and the avoidability criterion follow from the library’s two-input table. Allowing a nonactual value for the second input goes beyond AC2(am).

- **local** · [`Causation.butFor_equivalent_intervention`](../PhilLib/Metaphysics/Causation.lean#L48) · [Equivalent](Graph.html#PhilLib.Causation.butFor_equivalent_intervention)
- **adapted** · [`Causation.butFor_implies_contingent`](../PhilLib/Metaphysics/Causation.lean#L56) · [Implies](Graph.html#PhilLib.Causation.butFor_implies_contingent)
- **local** · [`Causation.sufficient_contingent_iff`](../PhilLib/Metaphysics/Causation.lean#L62)

<a id="origin-phillibcausationinterventions_differ"></a>

### Direction of a response difference

[Scope and interpretation](Audit.md#phillibcausationinterventions_differ)

**Earlier basis**  PhilLib.Causation.asModel, MonotoneX and prevention.

**Local basis**  Causation.asModel, MonotoneX, interventions_differ and prevention.

**Assessment**  Function inequality detects either orientation at some background. The proof uses actuality and monotonicity in X to recover a positive difference. The preventive table reverses that difference at one background and blocks the converse. No arbitrary structural causal model is covered.

- **local** · [`Causation.interventions_differ`](../PhilLib/Metaphysics/Causation.lean#L73)
- **local** · [`Causation.monotone_contingent_iff`](../PhilLib/Metaphysics/Causation.lean#L80)
- **local** · [`Causation.prevention`](../PhilLib/Metaphysics/Causation.lean#L100) · [Separates](Graph.html#PhilLib.Causation.prevention)

<a id="origin-phillibcausationoverdetermination_verdict"></a>

### Two-input response patterns

[Scope and interpretation](Audit.md#phillibcausationoverdetermination_verdict)

**Earlier basis**  §3, Example 3.1, lightning, a match and a forest fire, as context for the response functions.

**Passage**  [halpern-2015](Bibliography.md#halpern-2015) · [Work](https://arxiv.org/abs/1505.00162) · [Reading copy](https://arxiv.org/pdf/1505.00162) · Section 3, Example 3.1, arXiv PDF pp. 4–5, both fire equations at the context (1,1).

**Assessment**  The disjunctive fire table is the cited witness. The symmetric verdict on all overdetermining tables and the conjunctive verdict recast the example in terms of contingency, dependence and background-independent sufficiency. The copy and ignored-input cases are additional controls.

- **adapted** · [`Causation.overdetermination_verdict`](../PhilLib/Metaphysics/Causation.lean#L120)
- **attested** · [`Causation.Examples.redundant_overdetermined`](../PhilLib/Metaphysics/Causation.lean#L146)
- **adapted** · [`Causation.Examples.joint_verdict`](../PhilLib/Metaphysics/Causation.lean#L150)
- **local** · [`Causation.Examples.direct_verdict`](../PhilLib/Metaphysics/Causation.lean#L154)
- **local** · [`Causation.Examples.irrelevant_verdict`](../PhilLib/Metaphysics/Causation.lean#L158)

<a id="origin-phillibcausemembershipbinary_iff"></a>

### A boundary for exposing contingencies

[Scope and interpretation](Audit.md#phillibcausemembershipbinary_iff)

**Earlier basis**  Exhaust the two possible settings of Z and then introduce a further disabling setting.

**Context only**  [halpern-2015](Bibliography.md#halpern-2015) · [Work](https://arxiv.org/abs/1505.00162) · [Reading copy](https://arxiv.org/pdf/1505.00162) · Definition 2.1, AC3 and the modified AC2, then Example 3.1.

Minimality removes inessential members of a candidate cause. The modified test in the disjunctive fire retains the pair while each input is a part of it.

**Assessment**  The library compares positive contrast with membership among two independently manipulable inputs. Exhaustion of Boolean backgrounds establishes the equivalence. With a third value, one setting exposes X while another lets Z defeat the outcome alone. This strictness depends on the extra intervention.

- **local** · [`CauseMembership.binary_iff`](../PhilLib/Metaphysics/CauseMembership.lean#L70) · [Equivalent](Graph.html#PhilLib.CauseMembership.binary_iff)
- **local** · [`CauseMembership.three_strict`](../PhilLib/Metaphysics/CauseMembership.lean#L96) · [Strict](Graph.html#PhilLib.CauseMembership.three_strict)

<a id="origin-phillibcausemembershippart_iff"></a>

### Minimal intervention sets

[Scope and interpretation](Audit.md#phillibcausemembershippart_iff)

**Earlier basis**  Section 2, AC1, AC2(am) and AC3, with the distinction between cause and part of a cause.

**Passage**  [halpern-2015](Bibliography.md#halpern-2015) · [Work](https://arxiv.org/abs/1505.00162) · [Reading copy](https://arxiv.org/pdf/1505.00162) · Section 2, AC1, AC2(am), AC3 and Section 3, Example 3.1, arXiv PDF pp. 4–5.

**Assessment**  Halpern’s disjunctive fire shows how an input belongs to a minimal joint cause without qualifying alone. Lean adds the implication and a joint witness to make this strict. Eliminating the joint clause to obtain an equivalence is specific to the available interventions on two inputs.

- **local** · [`CauseMembership.part_iff`](../PhilLib/Metaphysics/CauseMembership.lean#L42) · [Equivalent](Graph.html#PhilLib.CauseMembership.part_iff)
- **adapted** · [`CauseMembership.alone_strict`](../PhilLib/Metaphysics/CauseMembership.lean#L58) · [Strict](Graph.html#PhilLib.CauseMembership.alone_strict)

<a id="origin-phillibconstitutionhistorical_iff"></a>

### Historical profiles as identity tests

[Scope and interpretation](Audit.md#phillibconstitutionhistorical_iff)

**Local basis**  Constitution.tests, HistoricalCriterion and Identity.PII.

**Assessment**  For every time and optional profile, the unary test records equality to that profile, including absence. Taking the actual value as a test recovers pointwise equality in the reverse direction. The equivalence concerns this designed vocabulary only.

- **local** · [`Constitution.historical_iff`](../PhilLib/Metaphysics/Constitution.lean#L71) · [Equivalent](Graph.html#PhilLib.Constitution.historical_iff)

<a id="origin-phillibconstitutionidentity_at_issue"></a>

### The statue and its material

[Scope and interpretation](Audit.md#phillibconstitutionidentity_at_issue)

**Earlier basis**  Linked PDF p. 6, Goliath and Lumpl, formula (3).

**Context only**  [gibbard-1975](Bibliography.md#gibbard-1975) · [Work](https://metaphysicist.com/problems/constitution/Gibbard_Identity.pdf) · Goliath and Lumpl, formula (3), linked PDF p. 6, and the surrounding distinction between contingent and necessary identity.

**Assessment**  Gibbard’s intended possibility requires room for identity here and divergence elsewhere. A single stage function on rigid arguments enforces substitution across scenarios. The two nonidentity arguments and the intermediate profile implications diagnose what follows from that restriction, without deriving Gibbard’s own conclusion.

- **local** · [`Constitution.identity_at_issue`](../PhilLib/Metaphysics/Constitution.lean#L78) · [Implies](Graph.html#PhilLib.Constitution.identity_at_issue)
- **local** · [`Constitution.identical_modal`](../PhilLib/Metaphysics/Constitution.lean#L84) · [Implies](Graph.html#PhilLib.Constitution.identical_modal)
- **local** · [`Constitution.modal_actual`](../PhilLib/Metaphysics/Constitution.lean#L89) · [Implies](Graph.html#PhilLib.Constitution.modal_actual)
- **local** · [`Constitution.temporal_distinct`](../PhilLib/Metaphysics/Constitution.lean#L94)
- **local** · [`Constitution.survival_diverges`](../PhilLib/Metaphysics/Constitution.lean#L100)
- **local** · [`Constitution.survival_distinct`](../PhilLib/Metaphysics/Constitution.lean#L107)

<a id="origin-phillibconstitutionscenario_at_issue"></a>

### Actual coincidence and modal divergence

[Scope and interpretation](Audit.md#phillibconstitutionscenario_at_issue)

**Earlier basis**  Constitution.scenario, AtIssue, HistoricalCriterion, ActualAgreement and SurvivalDifference.

**Passage**  [gibbard-1975](Bibliography.md#gibbard-1975) · [Work](https://metaphysicist.com/problems/constitution/Gibbard_Identity.pdf) · Linked PDF p. 6, Goliath and Lumpl, formula (3) and the change to a ball.

Gibbard proposes contingent identity and describes a change that would leave the clay intact while destroying the statue.

**Assessment**  The gibbard witness reconstructs the survival contrast with fixed labels. Lean equality cannot change worlds. The scenario and criterion lemmas supply the temporal conflict and the three pairwise witnesses for the trilemma. Permitting distinct labels with matching profiles makes identity strictly stronger than modal agreement, itself stronger than actual agreement.

- **local** · [`Constitution.scenario_at_issue`](../PhilLib/Metaphysics/Constitution.lean#L125)
- **local** · [`Constitution.scenario_criterion`](../PhilLib/Metaphysics/Constitution.lean#L129)
- **adapted** · [`Constitution.gibbard`](../PhilLib/Metaphysics/Constitution.lean#L136)
- **local** · [`Constitution.temporal_conflict`](../PhilLib/Metaphysics/Constitution.lean#L143) · [Conflict](Graph.html#PhilLib.Constitution.temporal_conflict)
- **local** · [`Constitution.identity_strict`](../PhilLib/Metaphysics/Constitution.lean#L154) · [Strict](Graph.html#PhilLib.Constitution.identity_strict)
- **local** · [`Constitution.modal_strict`](../PhilLib/Metaphysics/Constitution.lean#L164) · [Strict](Graph.html#PhilLib.Constitution.modal_strict)
- **local** · [`Constitution.history_trilemma`](../PhilLib/Metaphysics/Constitution.lean#L172) · [Trilemma](Graph.html#PhilLib.Constitution.history_trilemma)

<a id="origin-phillibcounterpartconjunction_iff"></a>

### Twins and multiple representation

[Scope and interpretation](Audit.md#phillibcounterpartconjunction_iff)

**Earlier basis**  Pages 115–116, failures of transitivity and the twin cases concerning uniqueness and shared counterparts.

**Passage**  [lewis-1968](Bibliography.md#lewis-1968) · [Work](https://andrewmbailey.com/dkl/Counterpart_Quantified.pdf) · Counterpart Theory and Quantified Modal Logic, pp. 115–116, discussion of transitivity and the paired twin examples.

**Assessment**  Lewis allows multiple counterparts of one subject and a counterpart shared by twins. Lean combines these possibilities on one symmetric atlas to exhibit nonuniqueness and a failure of transitivity. Lawfulness of that atlas and the all-predicate conjunction criterion depend on the local encoding.

- **local** · [`Counterpart.conjunction_iff`](../PhilLib/Metaphysics/Counterpart.lean#L110) · [Equivalent](Graph.html#PhilLib.Counterpart.conjunction_iff)
- **local** · [`Counterpart.lawful_twins`](../PhilLib/Metaphysics/Counterpart.lean#L156)
- **adapted** · [`Counterpart.multiple`](../PhilLib/Metaphysics/Counterpart.lean#L163) · [Separates](Graph.html#PhilLib.Counterpart.multiple)
- **adapted** · [`Counterpart.nontransitive`](../PhilLib/Metaphysics/Counterpart.lean#L171) · [Separates](Graph.html#PhilLib.Counterpart.nontransitive)

<a id="origin-phillibcounterpartidentity_iff"></a>

### Inclusion of candidate sets

[Scope and interpretation](Audit.md#phillibcounterpartidentity_iff)

**Context only**  [lewis-1968](Bibliography.md#lewis-1968) · [Work](https://andrewmbailey.com/dkl/Counterpart_Quantified.pdf) · Pages 114–115 on P2 and P5–P6 and p. 118 on the one-variable cases of T2i–T2j.

**Assessment**  Lewis supplies the translation clauses. Replacing counterpart matching by literal equality simplifies the existential directly. Quantifying over arbitrary world-sensitive tests, including single-candidate tests, recovers inclusion and yields the reverse order on necessities and the criterion for agreement with identity.

- **local** · [`Counterpart.identity_iff`](../PhilLib/Metaphysics/Counterpart.lean#L37) · [Equivalent](Graph.html#PhilLib.Counterpart.identity_iff)
- **local** · [`Counterpart.could_iff`](../PhilLib/Metaphysics/Counterpart.lean#L47)
- **local** · [`Counterpart.must_iff`](../PhilLib/Metaphysics/Counterpart.lean#L57)
- **local** · [`Counterpart.agreement_iff`](../PhilLib/Metaphysics/Counterpart.lean#L67) · [Equivalent](Graph.html#PhilLib.Counterpart.agreement_iff)

<a id="origin-phillibcounterpartpossibility_strict"></a>

### A representative in another world

[Scope and interpretation](Audit.md#phillibcounterpartpossibility_strict)

**Earlier basis**  Counterpart.Lawful and Worlds.Atlas.covered with the target-world test.

**Passage**  [lewis-1968](Bibliography.md#lewis-1968) · [Work](https://andrewmbailey.com/dkl/Counterpart_Quantified.pdf) · Postulates P2–P6 and translation rules T2i–T2j, PDF pp. 2 and 6.

Lewis restricts each inhabitant to a single world and interprets de re modalities by counterparts in the relevant worlds.

**Assessment**  The strict comparisons assume a displaced representative and allow tests of the target world. These assumptions supply the extra possibilities and lost necessities relative to an existence-conditioned identity policy. For a world-independent predicate the coverage axiom reduces the universal counterpart condition to a box on individuals.

- **local** · [`Counterpart.possibility_strict`](../PhilLib/Metaphysics/Counterpart.lean#L81) · [Strict](Graph.html#PhilLib.Counterpart.possibility_strict)
- **local** · [`Counterpart.necessity_strict`](../PhilLib/Metaphysics/Counterpart.lean#L93) · [Strict](Graph.html#PhilLib.Counterpart.necessity_strict)
- **adapted** · [`Counterpart.must_box`](../PhilLib/Metaphysics/Counterpart.lean#L126) · [Equivalent](Graph.html#PhilLib.Counterpart.must_box)

<a id="origin-phillibdependencefixed_iff"></a>

### Uniform versus replaceable witnesses

[Scope and interpretation](Audit.md#phillibdependencefixed_iff)

**Earlier basis**  Dependence.FixedMember, Uniform, Possible and alternating.

**Passage**  [koslicki-2018](Bibliography.md#koslicki-2018) · [Work](https://libra.unine.ch/bitstreams/1180d32a-065d-4745-bcf9-1fd936292685/download) · Chapter 5, §§5.2.2.1–2, ND1 and ND2, PDF pp. 7–9.

Koslicki contrasts requiring one particular entity with needing some instance of a kind whenever the dependent exists.

**Assessment**  The two-world switching model realizes the replacement of one bearer by another. To identify a uniform witness with a rigid class member the proof assumes a possible subject and fixes eligibility across worlds. The strict comparison quantifies over this restricted class.

- **local** · [`Dependence.fixed_iff`](../PhilLib/Metaphysics/Dependence.lean#L104) · [Equivalent](Graph.html#PhilLib.Dependence.fixed_iff)
- **adapted** · [`Dependence.switching`](../PhilLib/Metaphysics/Dependence.lean#L123)
- **local** · [`Dependence.fixed_strict`](../PhilLib/Metaphysics/Dependence.lean#L132) · [Strict](Graph.html#PhilLib.Dependence.fixed_strict)

<a id="origin-phillibdependencerigid_self"></a>

### Rigid and one-sided requirements

[Scope and interpretation](Audit.md#phillibdependencerigid_self)

**Earlier basis**  Chapter 5, §5.2.2.1, ND1 and the discussion of necessary coexistence.

**Context only**  [koslicki-2018](Bibliography.md#koslicki-2018) · [Work](https://libra.unine.ch/bitstreams/1180d32a-065d-4745-bcf9-1fd936292685/download) · Chapter 5, §5.2.2.1, ND1 and its counterexamples, linked PDF pp. 7–8.

**Assessment**  Koslicki discusses the excessive reach of existential necessitation. Treating it as inclusion between existence profiles yields the preorder laws and mutual dependence by covariance. Passing to its asymmetric part yields a strict relation and the library’s conflict witnesses, including a pair of distinct co-varying individuals.

- **local** · [`Dependence.rigid_self`](../PhilLib/Metaphysics/Dependence.lean#L45)
- **local** · [`Dependence.rigid_trans`](../PhilLib/Metaphysics/Dependence.lean#L49)
- **local** · [`Dependence.covary_iff`](../PhilLib/Metaphysics/Dependence.lean#L54)
- **local** · [`Dependence.asymmetric_iff`](../PhilLib/Metaphysics/Dependence.lean#L60)
- **local** · [`Dependence.asymmetric_trans`](../PhilLib/Metaphysics/Dependence.lean#L66)
- **local** · [`Dependence.asymmetric_conflict`](../PhilLib/Metaphysics/Dependence.lean#L71) · [Conflict](Graph.html#PhilLib.Dependence.asymmetric_conflict)

<a id="origin-phillibdependencesingleton_iff"></a>

### Roles and individual requisites

[Scope and interpretation](Audit.md#phillibdependencesingleton_iff)

**Earlier basis**  Chapter 5, §§5.2.2.1–5.2.2.2, ND1 and ND2.

**Context only**  [koslicki-2018](Bibliography.md#koslicki-2018) · [Work](https://libra.unine.ch/bitstreams/1180d32a-065d-4745-bcf9-1fd936292685/download) · Chapter 5, §§5.2.2.1–5.2.2.2, ND1 and ND2, linked PDF pp. 7–9.

**Assessment**  Koslicki distinguishes a particular requisite from some occupant of a role. A singleton role or an always eligible bearer supplies the extra premises of the transfer proofs. The case of permanent existence with a lost role exploits the library’s world-sensitive eligibility.

- **local** · [`Dependence.singleton_iff`](../PhilLib/Metaphysics/Dependence.lean#L83) · [Equivalent](Graph.html#PhilLib.Dependence.singleton_iff)
- **local** · [`Dependence.generic_of_rigid`](../PhilLib/Metaphysics/Dependence.lean#L93) · [Implies](Graph.html#PhilLib.Dependence.generic_of_rigid)
- **local** · [`Dependence.uniform_implies_generic`](../PhilLib/Metaphysics/Dependence.lean#L98) · [Implies](Graph.html#PhilLib.Dependence.uniform_implies_generic)
- **local** · [`Dependence.role_loss`](../PhilLib/Metaphysics/Dependence.lean#L140) · [Separates](Graph.html#PhilLib.Dependence.role_loss)

<a id="origin-phillibessenceanalysis_invariant"></a>

### Indifference to coextensive labels

[Scope and interpretation](Audit.md#phillibessenceanalysis_invariant)

**Earlier basis**  Essence.Analysis, Invariant, PopulatedEssence and Sound.

**Context only**  [zalta-2006](Bibliography.md#zalta-2006) · [Work](https://mally.stanford.edu/Papers/essence.pdf) · Author’s preprint, introduction p. 1, definition (E).

Zalta formulates the traditional test for essentiality as necessary exemplification conditional on existence.

**Assessment**  Invariance follows by substitution of labels agreeing on worlds of existence. For the converse soundness and a populated essential profile supply a comparison label. An empty profile and two necessarily matching labels with different verdicts isolate the two failures. Neither extra premise is part of (E).

- **local** · [`Essence.analysis_invariant`](../PhilLib/Metaphysics/Essence.lean#L75) · [Implies](Graph.html#PhilLib.Essence.analysis_invariant)
- **local** · [`Essence.analysis_iff`](../PhilLib/Metaphysics/Essence.lean#L84) · [Equivalent](Graph.html#PhilLib.Essence.analysis_iff)
- **local** · [`Essence.sound_separates`](../PhilLib/Metaphysics/Essence.lean#L98) · [Separates](Graph.html#PhilLib.Essence.sound_separates)
- **local** · [`Essence.empty_separates`](../PhilLib/Metaphysics/Essence.lean#L107) · [Separates](Graph.html#PhilLib.Essence.empty_separates)

<a id="origin-phillibessencecategorical_implies"></a>

### Two modal tests of essentiality

[Scope and interpretation](Audit.md#phillibessencecategorical_implies)

**Passage**  [plantinga-1976](Bibliography.md#plantinga-1976) · [Work](https://andrewmbailey.com/ap/Necessary_Essential_Existence.pdf) · Pp. 105–106, point 1, essential existence versus necessary existence.

**Assessment**  Plantinga distinguishes having existence essentially from existing necessarily. The strict comparison implements his contingent-subject contrast for a designated predication. Weakening an unconditional claim and isolating necessary existence as the exact extra condition follow in Lean, the latter requiring an existence-entailing property.

- **local** · [`Essence.categorical_implies`](../PhilLib/Metaphysics/Essence.lean#L51) · [Implies](Graph.html#PhilLib.Essence.categorical_implies)
- **local** · [`Essence.categorical_iff`](../PhilLib/Metaphysics/Essence.lean#L56)
- **adapted** · [`Essence.categorical_strict`](../PhilLib/Metaphysics/Essence.lean#L63) · [Strict](Graph.html#PhilLib.Essence.categorical_strict)

<a id="origin-phillibessencemembership_necessary"></a>

### Fine’s singleton objection

[Scope and interpretation](Audit.md#phillibessencemembership_necessary)

**Earlier basis**  Pages 4–5, Socrates and singleton Socrates, including the direction of essential containment.

**Passage**  [fine-1994](Bibliography.md#fine-1994) · [Work](https://doi.org/10.2307/2214160) · Essence and Modality, pp. 4–5, Socrates and his singleton. Passage also discussed by Zalta (2006), linked manuscript p. 16.

**Assessment**  The conditional necessity and objection reconstruct Fine’s asymmetry using co-presence and a stipulated negative essence judgment. Inessentiality has to be supplied. The reverse dependence follows separately from the stronger containment and existence clauses in Setting.

- **adapted** · [`Essence.membership_necessary`](../PhilLib/Metaphysics/Essence.lean#L123)
- **adapted** · [`Essence.singleton_objection`](../PhilLib/Metaphysics/Essence.lean#L130)
- **local** · [`Essence.singleton_requires_member`](../PhilLib/Metaphysics/Essence.lean#L146)

<a id="origin-phillibessencepair_setting"></a>

### Which singleton assumptions can coexist?

[Scope and interpretation](Audit.md#phillibessencepair_setting)

**Earlier basis**  Essence.Setting, pair, pair_setting and singleton_objection.

**Passage**  [zalta-2006](Bibliography.md#zalta-2006) · [Work](https://mally.stanford.edu/Papers/essence.pdf) · Author’s preprint, introduction pp. 1–2, derivation from (E) using singleton existence.

Zalta derives the reverse essential membership claim from essential containment, the modal criterion and modal set-theoretic assumptions, in discussing Fine’s objection.

**Assessment**  The inconsistency behind the trilemma reconstructs that derivation. Pairwise compatibility is a further model check. The setting and analysis lemmas vary availability of the singleton and the essentiality judgment, so they do not maintain unrestricted singleton formation throughout.

- **local** · [`Essence.pair_setting`](../PhilLib/Metaphysics/Essence.lean#L158)
- **local** · [`Essence.pair_analysis`](../PhilLib/Metaphysics/Essence.lean#L169)
- **adapted** · [`Essence.singleton_trilemma`](../PhilLib/Metaphysics/Essence.lean#L180) · [Trilemma](Graph.html#PhilLib.Essence.singleton_trilemma)

<a id="origin-phillibgroundingasymmetry"></a>

### Foundations under well-foundedness

[Scope and interpretation](Audit.md#phillibgroundingasymmetry)

**Earlier basis**  P. 376, partial relative grounding and the path condition.

**Passage**  [schaffer-2009](Bibliography.md#schaffer-2009) · [Work](https://philosophersannual.org/29articles/schafferonwhat.pdf) · On What Grounds What, p. 376, indexed PDF p. 30, partial relative grounding and starting points.

**Assessment**  Schaffer describes an asymmetric, transitive ordering with starting points. The library proves asymmetry from just the strict-order assumptions. The foundation proof interprets the path condition as well-foundedness and uses transitivity to reach a fundamental partial ground or the item itself.

- **local** · [`Grounding.asymmetry`](../PhilLib/Metaphysics/Grounding.lean#L23)
- **adapted** · [`Grounding.has_foundation`](../PhilLib/Metaphysics/Grounding.lean#L27)

<a id="origin-phillibgroundingdescent"></a>

### Strict orders and foundations

[Scope and interpretation](Audit.md#phillibgroundingdescent)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [rabin-rabern-2016](Bibliography.md#rabin-rabern-2016) · [Work](https://www.pure.ed.ac.uk/ws/portalfiles/portal/21548574/RabinRabern_Well_Founding_Grounding_Grounding_preprint_JPL_2015.pdf) · Definitions 7–8 and 12–13, Theorems 4–5, April 2015 draft, pp. 6–10.

Rabin and Rabern connect the absence of infinite descent to lower bounds and then to a foundation of ungrounded facts.

**Assessment**  Descent models the resulting implication on a transitive relation by well-founded induction. PhilLib does not construct a lower bound for every chain. Its reverse natural order separates strict order from well-foundedness and refutes the sufficiency of asymmetry for the existence of a base.

- **adapted** · [`Grounding.descent`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L16) · [Implies](Graph.html#PhilLib.Grounding.descent)
- **local** · [`Grounding.order_strict`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L22) · [Strict](Graph.html#PhilLib.Grounding.order_strict)
- **local** · [`Grounding.no_base`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L28) · [Separates](Graph.html#PhilLib.Grounding.no_base)

<a id="origin-phillibgroundingfounded_strict"></a>

### Some foundation versus all paths

[Scope and interpretation](Audit.md#phillibgroundingfounded_strict)

**Earlier basis**  Page 376, partial and relative grounding, and the starting point condition on paths.

**Context only**  [schaffer-2009](Bibliography.md#schaffer-2009) · [Work](https://philosophersannual.org/29articles/schafferonwhat.pdf) · On What Grounds What, p. 376, indexed PDF p. 30, the requirement on every path.

**Assessment**  One fundamental predecessor per derivative item leaves open a different descending path without a base. The strict comparison uses that distinction to separate two formal readings and does not ascribe the weaker one to Schaffer.

- **local** · [`Grounding.founded_strict`](../PhilLib/Metaphysics/RootedDescent.lean#L45) · [Strict](Graph.html#PhilLib.Grounding.founded_strict)

<a id="origin-phillibgroundingladder_strict"></a>

### Two routes to a ground

[Scope and interpretation](Audit.md#phillibgroundingladder_strict)

**Earlier basis**  Inspect zero and each successor chain in the relation on natural numbers.

**Passage**  [rabin-rabern-2016](Bibliography.md#rabin-rabern-2016) · [Work](https://www.pure.ed.ac.uk/ws/portalfiles/portal/21548574/RabinRabern_Well_Founding_Grounding_Grounding_preprint_JPL_2015.pdf) · Draft pp. 9–10, the point plurality P and the descending sequence of segments before Definition 10, then Theorem 3.

The authors give a fundamental ground shared by every member of an infinite descending chain. A lower bound can coexist with unending descent.

**Assessment**  Zero and the positive ranks encode the two routes in a single binary order. The proof of strictness checks the transitive closure chosen here. The foundation and infinite regress proofs reconstruct the source’s contrasting verdicts without its geometry.

- **local** · [`Grounding.ladder_strict`](../PhilLib/Metaphysics/RootedDescent.lean#L17)
- **adapted** · [`Grounding.ladder_founded`](../PhilLib/Metaphysics/RootedDescent.lean#L27)
- **adapted** · [`Grounding.ladder_regress`](../PhilLib/Metaphysics/RootedDescent.lean#L35)

<a id="origin-phillibgroundingregress_strict"></a>

### A regress without a cycle

[Scope and interpretation](Audit.md#phillibgroundingregress_strict)

**Earlier basis**  P. 376, requirement of a starting point on every grounding path.

**Context only**  [schaffer-2009](Bibliography.md#schaffer-2009) · [Work](https://philosophersannual.org/29articles/schafferonwhat.pdf) · On What Grounds What, p. 376, indexed PDF p. 30, strict ordering and foundations.

**Assessment**  Reversing natural-number order retains strictness but gives every point another predecessor. The three lemmas isolate how a regress can satisfy the order clauses once the separate path condition is dropped.

- **local** · [`Grounding.regress_strict`](../PhilLib/Metaphysics/Grounding.lean#L41)
- **local** · [`Grounding.regress_no_base`](../PhilLib/Metaphysics/Grounding.lean#L45)
- **local** · [`Grounding.regress_not_wellFounded`](../PhilLib/Metaphysics/Grounding.lean#L49)

<a id="origin-phillibidentityspheresexchange"></a>

### Two symmetric spheres

[Scope and interpretation](Audit.md#phillibidentityspheresexchange)

**Earlier basis**  p. 156, speaker B’s symmetric two-sphere scenario.

**Passage**  [black-1952](Bibliography.md#black-1952) · [Work](https://doi.org/10.1093/mind/LXI.242.153) · [Reading copy](https://rintintin.colorado.edu/~vancecd/phil375/Black.pdf) · The Identity of Indiscernibles, p. 156, B’s example of a symmetric universe of two spheres.

**Assessment**  Black’s challenge is reconstructed by restricting unary tests to automorphism invariants. Swapping the Boolean points supplies the automorphism. The simultaneous demonstration of weak relational discernibility uses the added criterion of an irreflexive relation.

- **local** · [`Identity.Spheres.exchange`](../PhilLib/Metaphysics/Identity.lean#L114)
- **local** · [`Identity.Spheres.weakly_discernible`](../PhilLib/Metaphysics/Identity.lean#L123)
- **adapted** · [`Identity.Spheres.invariant_failure`](../PhilLib/Metaphysics/Identity.lean#L133)

<a id="origin-phillibidentityspheresno_invariant_representation"></a>

### Binary relations on unary profiles

[Scope and interpretation](Audit.md#phillibidentityspheresno_invariant_representation)

**Local basis**  PhilLib.Metaphysics.Identity definitions and proofs, beginning with PhilLib.Identity.Spheres.no_invariant_representation.

**Assessment**  Use profile determination to substitute equal individuals. In the sphere model exchange identifies the profiles but the diagonal fails.

- **local** · [`Identity.Spheres.no_invariant_representation`](../PhilLib/Metaphysics/Identity.lean#L150)
- **local** · [`Identity.relation_of_pii`](../PhilLib/Metaphysics/Identity.lean#L161)

<a id="origin-phillibidentityspherespii_strict_leibniz"></a>

### The cost of invariant vocabulary

[Scope and interpretation](Audit.md#phillibidentityspherespii_strict_leibniz)

**Earlier basis**  PhilLib.Identity.Spheres.apart, pii_strict_leibniz and invariant_conflict.

**Passage**  [black-1952](Bibliography.md#black-1952) · [Work](https://doi.org/10.1093/mind/LXI.242.153) · [Reading copy](https://rintintin.colorado.edu/~vancecd/phil375/Black.pdf) · Linked reprint, PDF p. 2, speaker B’s proposed two-sphere universe.

Black’s dialogue tests the identity of indiscernibles with two exactly similar spheres in an otherwise empty universe.

**Assessment**  Exchange invariance on Bool reconstructs the qualitative symmetry and conflicts with joint separation. PhilLib separately varies all predicate families to compare separation strictly with substitution of identicals. That comparison also allows an empty family, independently of the physical scenario.

- **local** · [`Identity.Spheres.pii_strict_leibniz`](../PhilLib/Metaphysics/Identity.lean#L137) · [Strict](Graph.html#PhilLib.Identity.Spheres.pii_strict_leibniz)
- **adapted** · [`Identity.Spheres.invariant_conflict`](../PhilLib/Metaphysics/Identity.lean#L142) · [Conflict](Graph.html#PhilLib.Identity.Spheres.invariant_conflict)

<a id="origin-phillibidentityinvariant_pii_equivalent_rigidity"></a>

### Invariant tests and overlap tests

[Scope and interpretation](Audit.md#phillibidentityinvariant_pii_equivalent_rigidity)

**Earlier basis**  PhilLib.Identity.Invariant, RigidStructure and pii_overlap.

**Passage**  [blumson-2021](Bibliography.md#blumson-2021) · [Work](https://isa-afp.org/browser_info/current/AFP/Mereology/outline.pdf) · Archive of Formal Proofs, §5, overlap-extensionality, outline pp. 8–9.

Blumson proves that the equality of all overlap profiles is equivalent to identity in extensional mereology.

**Assessment**  The overlap test specializes the identity-of-indiscernibles schema to the established overlap criterion, allowing the probing object as a parameter. The separate rigidity equivalence instead quantifies over all invariant predicates. Under rigidity every singleton test is admissible. Parameterized overlap probes need not be invariant.

- **local** · [`Identity.invariant_pii_equivalent_rigidity`](../PhilLib/Metaphysics/Identity.lean#L88) · [Equivalent](Graph.html#PhilLib.Identity.invariant_pii_equivalent_rigidity)
- **adapted** · [`Identity.pii_overlap`](../PhilLib/Metaphysics/Identity.lean#L101)

<a id="origin-phillibidentityleibniz"></a>

### Which profiles determine identity

[Scope and interpretation](Audit.md#phillibidentityleibniz)

**Earlier basis**  Linked reprint pp. 1–2, opening exchange about identity predicates and which properties count.

**Context only**  [black-1952](Bibliography.md#black-1952) · [Work](https://doi.org/10.1093/mind/LXI.242.153) · [Reading copy](https://rintintin.colorado.edu/~vancecd/phil375/Black.pdf) · Linked reprint pp. 1–2, opening dispute over identity predicates and qualitative criteria.

**Assessment**  The speakers dispute which predicates count. For any supplied family, substitution and equality of profiles yield the direction from identity and recast its converse as determination. Monotonicity under adding tests does not justify admitting any particular test.

- **local** · [`Identity.leibniz`](../PhilLib/Metaphysics/Identity.lean#L34)
- **local** · [`Identity.profile_iff`](../PhilLib/Metaphysics/Identity.lean#L42)
- **local** · [`Identity.pii_equivalent_determination`](../PhilLib/Metaphysics/Identity.lean#L48) · [Equivalent](Graph.html#PhilLib.Identity.pii_equivalent_determination)
- **local** · [`Identity.pii_mono`](../PhilLib/Metaphysics/Identity.lean#L54)

<a id="origin-phillibidentitypii_of_thisnesses"></a>

### Separation by thisness

[Scope and interpretation](Audit.md#phillibidentitypii_of_thisnesses)

**Earlier basis**  Linked reprint p. 1, the first argument using the property of being identical with a.

**Passage**  [black-1952](Bibliography.md#black-1952) · [Work](https://doi.org/10.1093/mind/LXI.242.153) · [Reading copy](https://rintintin.colorado.edu/~vancecd/phil375/Black.pdf) · Linked reprint p. 1, speaker A’s opening proof using identity with a and B’s reply.

**Assessment**  A’s maneuver gives separation when all individual selectors are available, in particular under unrestricted predication. Adjoining those tests to an arbitrary prior family is the library’s construction. B’s circularity objection survives that construction.

- **adapted** · [`Identity.pii_of_thisnesses`](../PhilLib/Metaphysics/Identity.lean#L65) · [Implies](Graph.html#PhilLib.Identity.pii_of_thisnesses)
- **adapted** · [`Identity.pii_all`](../PhilLib/Metaphysics/Identity.lean#L69)
- **local** · [`Identity.pii_enriched`](../PhilLib/Metaphysics/Identity.lean#L73)

<a id="origin-phillibinventoryall_iff"></a>

### Local quantification and nonactual witnesses

[Scope and interpretation](Audit.md#phillibinventoryall_iff)

**Earlier basis**  Linked text pp. 8–9, discussion of two kinds of possibilism and the thesis of actualism.

**Context only**  [linsky-1994](Bibliography.md#linsky-1994) · [Work](https://mally.stanford.edu/papers/simple-qml.pdf) · In Defense of the Simplest Quantified Modal Logic, pp. 8–9, the two kinds of possibilism and actualism.

**Assessment**  The cited distinction motivates separate quantifier and occurrence ranges. Testing every predicate recovers range equality, classical negation gives a witness to failure, and broad quantification exposes all novel occupants. These are range tests with a shared stock of labels.

- **local** · [`Inventory.all_iff`](../PhilLib/Metaphysics/Actualism.lean#L59) · [Equivalent](Graph.html#PhilLib.Inventory.all_iff)
- **local** · [`Inventory.witness_iff`](../PhilLib/Metaphysics/Actualism.lean#L68) · [Equivalent](Graph.html#PhilLib.Inventory.witness_iff)
- **local** · [`Inventory.broad_iff`](../PhilLib/Metaphysics/Actualism.lean#L76) · [Equivalent](Graph.html#PhilLib.Inventory.broad_iff)

<a id="origin-phillibinventoryglobal_iff"></a>

### Constancy and the Barcan test

[Scope and interpretation](Audit.md#phillibinventoryglobal_iff)

**Earlier basis**  Inventory.Model.includes and supported with Quantified.barcan_iff.

**Passage**  [linsky-1994](Bibliography.md#linsky-1994) · [Work](https://mally.stanford.edu/papers/simple-qml.pdf) · PDF p. 3, model M and the validation of the Barcan formula.

Linsky and Zalta validate Barcan under a single quantifier domain across worlds.

**Assessment**  PhilLib adds bounds on the inventory by current and possible occupants. They link constancy with comprehensiveness and, for local inventories, with no turnover. The Barcan equivalence includes the published direction but adds universal accessibility and all predicate assignments to recover the converse.

- **local** · [`Inventory.global_iff`](../PhilLib/Metaphysics/Actualism.lean#L85) · [Equivalent](Graph.html#PhilLib.Inventory.global_iff)
- **adapted** · [`Inventory.global_barcan`](../PhilLib/Metaphysics/Actualism.lean#L97) · [Equivalent](Graph.html#PhilLib.Inventory.global_barcan)
- **local** · [`Inventory.agreement_iff`](../PhilLib/Metaphysics/Actualism.lean#L110) · [Equivalent](Graph.html#PhilLib.Inventory.agreement_iff)

<a id="origin-phillibinventoryjoint_range_iff"></a>

### When the two inventory policies can coincide

[Scope and interpretation](Audit.md#phillibinventoryjoint_range_iff)

**Local basis**  Inventory.Model.supported, Model.includes, ActualistAt, BroadAt and Novel.

**Assessment**  Under both policies a novel item is simultaneously in the range and barred from it. Without novelty, support localizes range members and inclusion admits all possible occupants.

- **local** · [`Inventory.joint_range_iff`](../PhilLib/Metaphysics/Actualism.lean#L149)

<a id="origin-phillibinventoryrange_conflict"></a>

### How many nonactual witnesses?

[Scope and interpretation](Audit.md#phillibinventoryrange_conflict)

**Earlier basis**  Inventory.localOnly and total with a two-world variation in admission.

**Context only**  [linsky-1994](Bibliography.md#linsky-1994) · [Work](https://mally.stanford.edu/papers/simple-qml.pdf) · PDF pp. 1–2 and 5, the actualist thesis and contingently nonconcrete objects.

Linsky and Zalta defend an actualist interpretation of a constant quantifier domain by distinguishing existence from concreteness.

**Assessment**  Lean compares two range policies only. With a nonlocal possible occupant, local and comprehensive ranges conflict. A range containing just one of two such occupants separates nonlocal admission from comprehensive admission. This does not refute actualism in the authors’ sense.

- **local** · [`Inventory.range_conflict`](../PhilLib/Metaphysics/Actualism.lean#L121) · [Conflict](Graph.html#PhilLib.Inventory.range_conflict)
- **local** · [`Inventory.broad_strict`](../PhilLib/Metaphysics/Actualism.lean#L133) · [Strict](Graph.html#PhilLib.Inventory.broad_strict)

<a id="origin-philliblawsinference_needed"></a>

### Inference from a governing relation

[Scope and interpretation](Audit.md#philliblawsinference_needed)

**Earlier basis**  Pp. 365–366, Laws and Causation, discussion of N(F,G) and the inference to instances.

**Passage**  [lewis-1983](Bibliography.md#lewis-1983) · [Work](https://pages.jh.edu/rrynasi1/PhysicalPrinciples/literature/Lewis1983NewWorkForATheoryOfUniversals.pdf) · New Work for a Theory of Universals, pp. 365–366, Laws and Causation, PDF pp. 24–25, the inference from N(F,G).

**Assessment**  Lewis asks how the second-order tie guarantees the regularity. A freely interpreted governing pair with a failed instance formalizes that missing inference. It would be inadmissible if the proposed necessitation were already imposed.

- **adapted** · [`Laws.inference_needed`](../PhilLib/Metaphysics/Laws.lean#L94) · [Separates](Graph.html#PhilLib.Laws.inference_needed)

<a id="origin-philliblawslaw_some"></a>

### Best deductive systems

[Scope and interpretation](Audit.md#philliblawslaw_some)

**Passage**  [lewis-1983](Bibliography.md#lewis-1983) · [Work](https://pages.jh.edu/rrynasi1/PhysicalPrinciples/literature/Lewis1983NewWorkForATheoryOfUniversals.pdf) · P. 367, Laws and Causation, ideal deductive systems and the tie clause.

**Assessment**  Lewis counts what all equally best systems entail. Restricting his rule to true candidates and predicate inclusions recovers actual regularity. Existence of an optimum, the rival union, chaining and the exact test for equal model classes support the library’s additional comparisons.

- **local** · [`Laws.law_some`](../PhilLib/Metaphysics/Laws.lean#L55) · [Implies](Graph.html#PhilLib.Laws.law_some)
- **local** · [`Laws.some_regular`](../PhilLib/Metaphysics/Laws.lean#L60) · [Implies](Graph.html#PhilLib.Laws.some_regular)
- **adapted** · [`Laws.law_regular`](../PhilLib/Metaphysics/Laws.lean#L65) · [Implies](Graph.html#PhilLib.Laws.law_regular)
- **local** · [`Laws.law_chain`](../PhilLib/Metaphysics/Laws.lean#L71)
- **local** · [`Laws.ties_iff`](../PhilLib/Metaphysics/Laws.lean#L77) · [Equivalent](Graph.html#PhilLib.Laws.ties_iff)

<a id="origin-philliblawsstudy_theorem"></a>

### Tied systems and accidental regularities

[Scope and interpretation](Audit.md#philliblawsstudy_theorem)

**Earlier basis**  Laws.study compares the empty theory and a single nonlogical inclusion.

**Context only**  [lewis-1994](Bibliography.md#lewis-1994) · [Work](https://joelvelasco.net/teaching/3865/lewis%2094%20-%20humean%20supervenience%20debugged.pdf) · Page 478, the balance of simplicity and strength and theoremhood in the best system.

Lewis identifies lawlike regularities through derivability in the best true system.

**Assessment**  Two stipulated rankings allow a tie or a unique optimum. Only the richer system proves the target, so some-best membership and regularity are each strictly weaker than common theoremhood. Varying governance separately at fixed facts yields independence under the inference bridge. These rankings do not measure actual simplicity or strength.

- **local** · [`Laws.study_theorem`](../PhilLib/Metaphysics/Laws.lean#L116)
- **local** · [`Laws.study_law`](../PhilLib/Metaphysics/Laws.lean#L129)
- **local** · [`Laws.tie_strict`](../PhilLib/Metaphysics/Laws.lean#L138) · [Strict](Graph.html#PhilLib.Laws.tie_strict)
- **local** · [`Laws.regular_strict`](../PhilLib/Metaphysics/Laws.lean#L146) · [Strict](Graph.html#PhilLib.Laws.regular_strict)
- **local** · [`Laws.independent`](../PhilLib/Metaphysics/Laws.lean#L157) · [Independent](Graph.html#PhilLib.Laws.independent)

<a id="origin-philliblawssupervenes"></a>

### Variation at fixed facts

[Scope and interpretation](Audit.md#philliblawssupervenes)

**Passage**  [lewis-1994](Bibliography.md#lewis-1994) · [Work](https://joelvelasco.net/teaching/3865/lewis%2094%20-%20humean%20supervenience%20debugged.pdf) · Opening account of Humean supervenience and pp. 478–479 on best systems.

**Assessment**  The dependence claim recasts Lewis’s mosaic argument by assuming that the observed distribution already fixes the competing systems and their scores. Varying the governing relation alone then produces the incompatibility and its separate Boolean realizations even with the inference principle.

- **adapted** · [`Laws.supervenes`](../PhilLib/Metaphysics/Laws.lean#L176)
- **local** · [`Laws.incompatible`](../PhilLib/Metaphysics/Laws.lean#L192)
- **local** · [`Laws.governance_conflict`](../PhilLib/Metaphysics/Laws.lean#L202) · [Conflict](Graph.html#PhilLib.Laws.governance_conflict)

<a id="origin-phillibmereologybinarypartsorder"></a>

### Splitting a region

[Scope and interpretation](Audit.md#phillibmereologybinarypartsorder)

**Earlier basis**  Use the first bit after the common address to separate siblings.

**Context only**  [sider-gunk-1993](Bibliography.md#sider-gunk-1993) · [Work](https://www.tedsider.org/papers/gunk.pdf) · Linked PDF p. 2, distinction between infinite divisibility and atomless gunk.

Sider requires every part of a gunky object to have a proper part. A divisible segment with points as atomic parts illustrates why infinite divisibility alone is weaker.

**Assessment**  PhilLib constructs a reverse prefix order. Comparable addresses have a shared descendant, each node has two disjoint refinements, and taking an opposite branch provides supplementation. The children fuse to the parent by the overlap test. This particular model and its restricted fusion result are local.

- **local** · [`Mereology.BinaryParts.order`](../PhilLib/Metaphysics/BinaryParts.lean#L21)
- **local** · [`Mereology.BinaryParts.overlap_iff`](../PhilLib/Metaphysics/BinaryParts.lean#L26)
- **local** · [`Mereology.BinaryParts.child`](../PhilLib/Metaphysics/BinaryParts.lean#L36)
- **local** · [`Mereology.BinaryParts.atomless`](../PhilLib/Metaphysics/BinaryParts.lean#L41)
- **local** · [`Mereology.BinaryParts.separated`](../PhilLib/Metaphysics/BinaryParts.lean#L44)
- **local** · [`Mereology.BinaryParts.supplemented`](../PhilLib/Metaphysics/BinaryParts.lean#L51)
- **local** · [`Mereology.BinaryParts.split`](../PhilLib/Metaphysics/BinaryParts.lean#L61)

<a id="origin-phillibmereologybinarypartssupplemented_conflict"></a>

### Atoms and gunk under strong supplementation

[Scope and interpretation](Audit.md#phillibmereologybinarypartssupplemented_conflict)

**Earlier basis**  Author manuscript p. 2, the gunk world and the absence of atomic parts.

**Context only**  [sider-gunk-1993](Bibliography.md#sider-gunk-1993) · [Work](https://www.tedsider.org/papers/gunk.pdf) · Author manuscript p. 2, definition of atomless gunk and proposal of lifeless gunk worlds.

**Assessment**  Sider motivates the possibility of an atomless world. Finite binary addresses provide a supplemented atomless order and equality supplies an atomic order on that same carrier. The conflict tests the extra supplementation constraint without settling metaphysical possibility.

- **local** · [`Mereology.BinaryParts.supplemented_conflict`](../PhilLib/Metaphysics/BinaryParts.lean#L81) · [Conflict](Graph.html#PhilLib.Mereology.BinaryParts.supplemented_conflict)

<a id="origin-phillibmereologyregionsdescending"></a>

### Infinite descent despite atoms

[Scope and interpretation](Audit.md#phillibmereologyregionsdescending)

**Earlier basis**  PhilLib.Mereology.Regions.tail, descending and wellFounded_strict_atomic.

**Passage**  [dixon-2020](Bibliography.md#dixon-2020) · [Work](https://link.springer.com/content/pdf/10.1007/s10992-020-09555-8.pdf) · Pages 1227–1228, model M3, Figure 4 and the sequence of successive tails.

Dixon gives the nonterminating chain obtained by deleting the least natural number successively in an atomic inclusion model. He shows that the chain is even maximal.

**Assessment**  The descending and non-well-founded conclusions occur for that very model in the paper. Lean uses the tails without proving maximality. Its strict comparison varies supplemented orders over one fixed region carrier, with equality as the well-founded witness.

- **attested** · [`Mereology.Regions.descending`](../PhilLib/Metaphysics/Atomism.lean#L152)
- **attested** · [`Mereology.Regions.not_wellFounded`](../PhilLib/Metaphysics/Atomism.lean#L159)
- **adapted** · [`Mereology.Regions.wellFounded_strict_atomic`](../PhilLib/Metaphysics/Atomism.lean#L170) · [Strict](Graph.html#PhilLib.Mereology.Regions.wellFounded_strict_atomic)

<a id="origin-phillibmereologyregionsorder"></a>

### Atomic regions with supplementation

[Scope and interpretation](Audit.md#phillibmereologyregionsorder)

**Earlier basis**  PhilLib.Mereology.Regions.Region, point, part and supplementation.

**Passage**  [dixon-2020](Bibliography.md#dixon-2020) · [Work](https://link.springer.com/content/pdf/10.1007/s10992-020-09555-8.pdf) · Pages 1227–1228, definition and verification of M3, especially the singleton sets indexed by n.

Dixon takes the nonempty subsets of the naturals under inclusion. The model is atomic, partially ordered and strongly supplemented.

**Assessment**  The order, atomicity and supplementation statements belong to the published model. Lean makes explicit the singleton witness below each region and uses one such point outside a second region to prove disjointness. It does not need Dixon’s further verification of arbitrary fusion.

- **attested** · [`Mereology.Regions.order`](../PhilLib/Metaphysics/Atomism.lean#L114)
- **adapted** · [`Mereology.Regions.point_part`](../PhilLib/Metaphysics/Atomism.lean#L119)
- **attested** · [`Mereology.Regions.atomic`](../PhilLib/Metaphysics/Atomism.lean#L133)
- **attested** · [`Mereology.Regions.supplementation`](../PhilLib/Metaphysics/Atomism.lean#L139)

<a id="origin-phillibmereologydiscrete"></a>

### Orders with and without atoms

[Scope and interpretation](Audit.md#phillibmereologydiscrete)

**Context only**  [sider-gunk-1993](Bibliography.md#sider-gunk-1993) · [Work](https://www.tedsider.org/papers/gunk.pdf) · Author manuscript p. 2, the possibility of a world consisting only of gunk.

**Assessment**  The cited world motivates the atomlessness test. Equality and reversed numerical order witness both policies on a nonempty carrier. Their conflict relies on nonemptiness, and the numerical model gives no witness under strong supplementation.

- **local** · [`Mereology.discrete`](../PhilLib/Metaphysics/Atomism.lean#L73)
- **local** · [`Mereology.atomless_order`](../PhilLib/Metaphysics/Atomism.lean#L83)
- **local** · [`Mereology.atomism_conflict`](../PhilLib/Metaphysics/Atomism.lean#L90) · [Conflict](Graph.html#PhilLib.Mereology.atomism_conflict)

<a id="origin-phillibmereologyextensionality"></a>

### Uniqueness of wholes

[Scope and interpretation](Audit.md#phillibmereologyextensionality)

**Earlier basis**  Pp. S4358–S4359, MD4, MA4 and the discussion of extensionality.

**Passage**  [smid-2021](Bibliography.md#smid-2021) · [Work](https://pure.uva.nl/ws/files/65727416/Smid2021_Article_ExtensionalityForFusionsAndPlu.pdf) · Pp. S4358–S4359, MD4, MA1–MA5, MT1 and the argument by contrapositive of MA4.

**Assessment**  Smid’s extensionality discussion uses sameness of proper parts for composites. The proof here adapts the supplementation argument to sameness of overlap profiles, then applies the MD4 test to obtain uniqueness without assuming MA5. The chain showing the weakness of order alone is a library example.

- **adapted** · [`Mereology.extensionality`](../PhilLib/Metaphysics/Mereology.lean#L61)
- **adapted** · [`Mereology.fusion_unique`](../PhilLib/Metaphysics/Mereology.lean#L71)
- **local** · [`Mereology.order_alone_insufficient`](../PhilLib/Metaphysics/Mereology.lean#L76)

<a id="origin-phillibmereologygunk_iff_no_atom"></a>

### Local failure of atomism

[Scope and interpretation](Audit.md#phillibmereologygunk_iff_no_atom)

**Earlier basis**  Manuscript p. 2, definition of atomless gunk and the example of points.

**Passage**  [sider-gunk-1993](Bibliography.md#sider-gunk-1993) · [Work](https://www.tedsider.org/papers/gunk.pdf) · Author manuscript p. 2, two formulations of atomless gunk immediately before the gunk-world proposal.

**Assessment**  Sider explicitly describes a gunky object both by absence of atomic parts and by every part having proper parts. The Lean equivalence formalizes these two tests. Negating atomism across the domain gives the further existential consequence, which permits atoms elsewhere.

- **attested** · [`Mereology.gunk_iff_no_atom`](../PhilLib/Metaphysics/Atomism.lean#L56) · [Equivalent](Graph.html#PhilLib.Mereology.gunk_iff_no_atom)
- **local** · [`Mereology.not_atomic_iff_gunk`](../PhilLib/Metaphysics/Atomism.lean#L68)

<a id="origin-phillibmereologyproper_strict"></a>

### Atoms as minimal parts

[Scope and interpretation](Audit.md#phillibmereologyproper_strict)

**Context only**  [sider-gunk-1993](Bibliography.md#sider-gunk-1993) · [Work](https://www.tedsider.org/papers/gunk.pdf) · Author manuscript pp. 1–2, atom as an object with no proper part.

**Assessment**  Being without proper parts supplies the meaning of an atom. The strict order calculation, identification with a minimal element and induction to an atomic part are library deductions. The last requires well-founded descent and therefore does not apply to every mereological order.

- **local** · [`Mereology.proper_strict`](../PhilLib/Metaphysics/Atomism.lean#L32)
- **local** · [`Mereology.atom_iff_fundamental`](../PhilLib/Metaphysics/Atomism.lean#L40) · [Equivalent](Graph.html#PhilLib.Mereology.atom_iff_fundamental)
- **local** · [`Mereology.atomic_of_wellFounded`](../PhilLib/Metaphysics/Atomism.lean#L47)

<a id="origin-phillibmereologyrecover_iff"></a>

### Existence and uniqueness of fusions

[Scope and interpretation](Audit.md#phillibmereologyrecover_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [blumson-2021](Bibliography.md#blumson-2021) · [Work](https://isa-afp.org/browser_info/current/AFP/Mereology/outline.pdf) · Archive of Formal Proofs, §5, strong-supplementation and part-overlap-eq, outline p. 8, and §6 on closure.

Blumson derives the overlap test for parthood from strong supplementation and treats the existence of sums as an extra closure condition.

**Assessment**  The forward direction of recover_iff reproduces the part-overlap test. Lean also recovers supplementation in the reverse direction. On two isolated atoms every collection has at most one fusion while the pair has none. The strict comparison uses the equality order only.

- **adapted** · [`Mereology.recover_iff`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L41) · [Equivalent](Graph.html#PhilLib.Mereology.recover_iff)
- **local** · [`Mereology.fusion_strict`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L48) · [Strict](Graph.html#PhilLib.Mereology.fusion_strict)

<a id="origin-phillibmereologyweak_of_strong"></a>

### Recovering parthood from overlap

[Scope and interpretation](Audit.md#phillibmereologyweak_of_strong)

**Earlier basis**  P. S4358, MD1–MD3 and MA1–MA4.

**Context only**  [smid-2021](Bibliography.md#smid-2021) · [Work](https://pure.uva.nl/ws/files/65727416/Smid2021_Article_ExtensionalityForFusionsAndPlu.pdf) · Pp. S4358–S4359, MD1–MD3 and MA1–MA4, especially the contrapositive of MA4.

**Assessment**  The definitions of overlap and strong supplementation supply the premises. The weaker remainder condition follows using antisymmetry. Recovering the order from inclusion of whole overlap profiles depends on allowing all objects as tests and uses no claim of unrestricted composition.

- **local** · [`Mereology.weak_of_strong`](../PhilLib/Metaphysics/Mereology.lean#L32)
- **local** · [`Mereology.strong_iff`](../PhilLib/Metaphysics/Mereology.lean#L37)

<a id="origin-phillibnominalismmaximal_iff"></a>

### Recovery of predicate and resemblance classes

[Scope and interpretation](Audit.md#phillibnominalismmaximal_iff)

**Earlier basis**  Sections 1.1–1.2, property classes, maximality and imperfect communities.

**Context only**  [rodriguez-pereyra-1999](Bibliography.md#rodriguez-pereyra-1999) · [Work](https://doi.org/10.2307/2653564) · [Reading copy](https://philpapers.org/archive/RODRNA-10.pdf) · Sections 1.1–1.2, property classes, maximality and the imperfect community difficulty, indexed passages.

**Assessment**  The library compares two reconstructions of property extensions. Maximality rewrites closure, and the link, exhaustiveness and perfection clauses divide the two inclusions. Their conjunction allows the identity test to transfer without establishing the adequacy of maximal communities as a theory of properties.

- **local** · [`Nominalism.maximal_iff`](../PhilLib/Metaphysics/Nominalism.lean#L58)
- **local** · [`Nominalism.predicate_iff`](../PhilLib/Metaphysics/Nominalism.lean#L72) · [Equivalent](Graph.html#PhilLib.Nominalism.predicate_iff)
- **local** · [`Nominalism.cluster_iff`](../PhilLib/Metaphysics/Nominalism.lean#L83) · [Equivalent](Graph.html#PhilLib.Nominalism.cluster_iff)
- **local** · [`Nominalism.agreement_iff`](../PhilLib/Metaphysics/Nominalism.lean#L97) · [Equivalent](Graph.html#PhilLib.Nominalism.agreement_iff)
- **local** · [`Nominalism.pii_iff`](../PhilLib/Metaphysics/Nominalism.lean#L109) · [Equivalent](Graph.html#PhilLib.Nominalism.pii_iff)

<a id="origin-phillibnominalismno_nesting"></a>

### Companionship and exact reconstruction

[Scope and interpretation](Audit.md#phillibnominalismno_nesting)

**Earlier basis**  Nominalism.maximal_iff with nested and the singleton inventory.

**Passage**  [rodriguez-pereyra-2002](Bibliography.md#rodriguez-pereyra-2002) · [Work](https://media.philosophy.ox.ac.uk/assets/pdf_file/0012/20208/Resemblance_Nominalism.pdf) · Chapter 8, §8.4 on companionship and coextension, indexed PDF p. 83.

Rodriguez-Pereyra distinguishes the failure of maximality for a property class properly contained in another from the issue of coextensive properties.

**Assessment**  Lean reconstructs the obstruction by ruling out proper nesting among maximal classes and exhibiting a two-object model where every community is perfect but a narrower predicate is lost. Singleton predicates with identity resemblance give a separate positive model. The test does not implement the author’s degree-based solution.

- **adapted** · [`Nominalism.no_nesting`](../PhilLib/Metaphysics/Nominalism.lean#L115) · [Equivalent](Graph.html#PhilLib.Nominalism.no_nesting)
- **adapted** · [`Nominalism.companions`](../PhilLib/Metaphysics/Nominalism.lean#L151) · [Separates](Graph.html#PhilLib.Nominalism.companions)
- **local** · [`Nominalism.singleton_agreement`](../PhilLib/Metaphysics/Nominalism.lean#L160)

<a id="origin-phillibnominalismtriangle_sharing"></a>

### Goodman's imperfect community

[Scope and interpretation](Audit.md#phillibnominalismtriangle_sharing)

**Earlier basis**  Page 965, abstract and opening formulation of the imperfect community difficulty.

**Passage**  [rodriguez-pereyra-1999](Bibliography.md#rodriguez-pereyra-1999) · [Work](https://doi.org/10.2307/2653564) · [Reading copy](https://philpapers.org/archive/RODRNA-10.pdf) · Resemblance Nominalism and the Imperfect Community, §1.2, Table 2 and the discussion of the pairwise criterion.

**Assessment**  The imperfect community objection survives the stronger condition that each resemblance be explained by a shared predicate. Table 2 supplies the three-element incidence matrix. The formal result adds the link and cluster conditions on this fixed domain. The strict comparison adds a common positive instance and depends on keeping the predicate inventory fixed.

- **local** · [`Nominalism.triangle_sharing`](../PhilLib/Metaphysics/Nominalism.lean#L127)
- **adapted** · [`Nominalism.imperfect`](../PhilLib/Metaphysics/Nominalism.lean#L134)
- **local** · [`Nominalism.common_strict`](../PhilLib/Metaphysics/Nominalism.lean#L140) · [Strict](Graph.html#PhilLib.Nominalism.common_strict)

<a id="origin-phillibpersistenceall_parts_unsliced"></a>

### Whole presence and absence of slices

[Scope and interpretation](Audit.md#phillibpersistenceall_parts_unsliced)

**Earlier basis**  Author PDF pp. 9–10, atemporal definition of an instantaneous temporal part.

**Context only**  [sider-1997](Bibliography.md#sider-1997) · [Work](https://tedsider.org/papers/4d.pdf) · Author manuscript pp. 9–10, atemporal formulation of instantaneous temporal parts, especially clauses (ii)–(iii).

**Assessment**  Sider provides the confinement and overlap requirements. A persisting bearer with all its fixed parts present at each date cannot supply a confined part. The conflict also needs examples of both slice policies in that particular atemporal background.

- **local** · [`Persistence.all_parts_unsliced`](../PhilLib/Metaphysics/Persistence.lean#L63) · [Implies](Graph.html#PhilLib.Persistence.all_parts_unsliced)
- **local** · [`Persistence.persistence_conflict`](../PhilLib/Metaphysics/Persistence.lean#L151) · [Conflict](Graph.html#PhilLib.Persistence.persistence_conflict)

<a id="origin-phillibpersistencesliced_fusion"></a>

### Instantaneous parts and overlap fusion

[Scope and interpretation](Audit.md#phillibpersistencesliced_fusion)

**Earlier basis**  Author PDF pp. 9–10, atemporal variant of the definition of an instantaneous temporal part and its fusion consequence.

**Passage**  [sider-1997](Bibliography.md#sider-1997) · [Work](https://tedsider.org/papers/4d.pdf) · Author manuscript pp. 9–10, atemporal formulation and the consequence on p. 10 with note 20.

**Assessment**  Sider discusses fusion under atemporal temporal locality. Lean starts instead with slices already supplied at each occupied instant and uses overlap to recover the whole. Overlap of confined objects forces agreement of dates because their common part has a nonempty lifespan inherited by both.

- **adapted** · [`Persistence.sliced_fusion`](../PhilLib/Metaphysics/Persistence.lean#L71) · [Implies](Graph.html#PhilLib.Persistence.sliced_fusion)
- **local** · [`Persistence.same_time`](../PhilLib/Metaphysics/Persistence.lean#L85)

<a id="origin-phillibpersistencesliced_iff"></a>

### When fusion recovers slicing

[Scope and interpretation](Audit.md#phillibpersistencesliced_iff)

**Earlier basis**  Persistence.LocalParts, SliceFusion, history and same_time.

**Context only**  [sider-1997](Bibliography.md#sider-1997) · [Work](https://tedsider.org/papers/4d.pdf) · Author PDF pp. 9–10, atemporal temporal locality and notes 18–20.

Sider distinguishes an instantaneous part from a merely confined part and obtains temporal parts and fusion using temporal locality and background mereology.

**Assessment**  The library starts from overlap fusion and adds some confined part per occupied instant to recover complete slicing. The history lemmas fix the order and identify its slices. Partial attachment yields incomplete fusion and the strict comparison because the weaker background permits failure of supplementation.

- **local** · [`Persistence.sliced_iff`](../PhilLib/Metaphysics/Persistence.lean#L92) · [Equivalent](Graph.html#PhilLib.Persistence.sliced_iff)
- **local** · [`Persistence.history_background`](../PhilLib/Metaphysics/Persistence.lean#L111)
- **local** · [`Persistence.history_slice`](../PhilLib/Metaphysics/Persistence.lean#L131)
- **local** · [`Persistence.incomplete_fusion`](../PhilLib/Metaphysics/Persistence.lean#L164)
- **local** · [`Persistence.slicing_strict`](../PhilLib/Metaphysics/Persistence.lean#L184) · [Strict](Graph.html#PhilLib.Persistence.slicing_strict)

<a id="origin-phillibpersonalidentitydelayedsplitforward"></a>

### Temporal direction

[Scope and interpretation](Audit.md#phillibpersonalidentitydelayedsplitforward)

**Earlier basis**  Split.forward, DelayedSplit.forward and induction on Continuous.extend in continuous_forward.

**Local basis**  PersonalIdentity.Forward, Split.date, DelayedSplit.date and Continuous.extend.

**Assessment**  The two date assignments independently orient the ordinary and delayed forks. Induction on a directed chain then propagates strict increase by transitivity of the natural order. Forwardness alone does not imply that a link goes to the very next date.

- **local** · [`PersonalIdentity.DelayedSplit.forward`](../PhilLib/Metaphysics/PersonalIdentity.lean#L250)
- **local** · [`PersonalIdentity.Split.forward`](../PhilLib/Metaphysics/PersonalIdentity.lean#L164)
- **local** · [`PersonalIdentity.continuous_forward`](../PhilLib/Metaphysics/PersonalIdentity.lean#L61) · [Implies](Graph.html#PhilLib.PersonalIdentity.continuous_forward)

<a id="origin-phillibpersonalidentitydelayedsplitlocal_failure"></a>

### Delayed competition

[Scope and interpretation](Audit.md#phillibpersonalidentitydelayedsplitlocal_failure)

**Earlier basis**  DelayedSplit.link, DelayedSplit.local_failure and transitivity of label equality in no_identity_representation.

**Context only**  [francescotti-2008](Bibliography.md#francescotti-2008) · [Work](https://doi.org/10.1111/j.1468-0114.2008.00308.x) · Pages 21–22, §1 on fission and the uniqueness response, indexed article text.

Francescotti examines whether a nonbranching clause can make psychological continuity sufficient for personal identity while respecting transitivity.

**Assessment**  PhilLib checks uniqueness only among endpoints at a specified later date. A skipped link lets two accepted consecutive steps compose to a rejected pair. This proves strictness relative to continuity and defeats exact representation by transitive equality even for forward comparisons. The particular delayed graph is local.

- **local** · [`PersonalIdentity.DelayedSplit.local_failure`](../PhilLib/Metaphysics/PersonalIdentity.lean#L259)
- **local** · [`PersonalIdentity.DelayedSplit.unique_strict`](../PhilLib/Metaphysics/PersonalIdentity.lean#L277) · [Strict](Graph.html#PhilLib.PersonalIdentity.DelayedSplit.unique_strict)
- **local** · [`PersonalIdentity.DelayedSplit.no_identity_representation`](../PhilLib/Metaphysics/PersonalIdentity.lean#L285)

<a id="origin-phillibpersonalidentityfissionscopecrossedforward"></a>

### A crossed chain of equalities

[Scope and interpretation](Audit.md#phillibpersonalidentityfissionscopecrossedforward)

**Earlier basis**  PhilLib.PersonalIdentity.FissionScope.Crossed.time and Crossed.links.

**Local basis**  FissionScope.Crossed.time, links, no_rivals and conflict.

**Assessment**  In the five-stage graph, every edge increases time and there is no two-edge directed path. Consequently both local bans hold even for continuity. Traversing four equalities in either direction identifies the coeval endpoints. This produces a conflict and separates local bans from global fit. Skipped dates matter.

- **local** · [`PersonalIdentity.FissionScope.Crossed.forward`](../PhilLib/Metaphysics/FissionScope.lean#L247)
- **local** · [`PersonalIdentity.FissionScope.Crossed.no_rivals`](../PhilLib/Metaphysics/FissionScope.lean#L253)
- **local** · [`PersonalIdentity.FissionScope.Crossed.conflict`](../PhilLib/Metaphysics/FissionScope.lean#L265) · [Conflict](Graph.html#PhilLib.PersonalIdentity.FissionScope.Crossed.conflict)
- **local** · [`PersonalIdentity.FissionScope.Crossed.strict`](../PhilLib/Metaphysics/FissionScope.lean#L276) · [Strict](Graph.html#PhilLib.PersonalIdentity.FissionScope.Crossed.strict)

<a id="origin-phillibpersonalidentityfissionscopecrossedjoint_iff"></a>

### An irredundant set of links

[Scope and interpretation](Audit.md#phillibpersonalidentityfissionscopecrossedjoint_iff)

**Earlier basis**  PhilLib.PersonalIdentity.FissionScope.Crossed.demand, joint_iff and minimal.

**Local basis**  FissionScope.Crossed.demand, joint_iff, minimal and Single.

**Assessment**  The four adjacent equalities in walk order encode exactly preservation of the directed diagram, using symmetry of equality on reversed links. Cutting at the deleted edge gives a Boolean labeling that keeps distinct contemporaries apart. Minimality concerns this family under Single, not all inconsistent diagrams.

- **local** · [`PersonalIdentity.FissionScope.Crossed.joint_iff`](../PhilLib/Metaphysics/FissionScope.lean#L301) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.FissionScope.Crossed.joint_iff)
- **local** · [`PersonalIdentity.FissionScope.Crossed.minimal`](../PhilLib/Metaphysics/FissionScope.lean#L318) · [MinimalConflict](Graph.html#PhilLib.PersonalIdentity.FissionScope.Crossed.minimal)

<a id="origin-phillibpersonalidentityfissionscopedelayedfits_unique"></a>

### Delayed branching

[Scope and interpretation](Audit.md#phillibpersonalidentityfissionscopedelayedfits_unique)

**Earlier basis**  PhilLib.PersonalIdentity.FissionScope.Delayed.fits_unique and Delayed.exact_strict.

**Local basis**  FissionScope.Delayed.fits_unique and exact_strict with DelayedSplit.unique.

**Assessment**  One label singles out the right rival and a second covers all retained links. The original and left stage must nevertheless agree by transitivity. This supplies a forward relation that fits but lacks exact representation, separating the two demands without any same-date collision.

- **local** · [`PersonalIdentity.FissionScope.Delayed.fits_unique`](../PhilLib/Metaphysics/FissionScope.lean#L342)
- **local** · [`PersonalIdentity.FissionScope.Delayed.exact_strict`](../PhilLib/Metaphysics/FissionScope.lean#L374) · [Strict](Graph.html#PhilLib.PersonalIdentity.FissionScope.Delayed.exact_strict)

<a id="origin-phillibpersonalidentityfissionscopeskippedincomplete"></a>

### An incomplete forward fork

[Scope and interpretation](Audit.md#phillibpersonalidentityfissionscopeskippedincomplete)

**Earlier basis**  PhilLib.PersonalIdentity.FissionScope.Skipped.fork, incomplete and strict.

**Local basis**  FissionScope.Skipped.fork, incomplete and strict.

**Assessment**  All three stages have different dates, so a common label is consistent. The two arrows from the first stage force agreement of the other two without a directed path between them. Exactness for continuity therefore exceeds fit on forward links. The full order realizes the stronger demand.

- **local** · [`PersonalIdentity.FissionScope.Skipped.incomplete`](../PhilLib/Metaphysics/FissionScope.lean#L404) · [Separates](Graph.html#PhilLib.PersonalIdentity.FissionScope.Skipped.incomplete)
- **local** · [`PersonalIdentity.FissionScope.Skipped.strict`](../PhilLib/Metaphysics/FissionScope.lean#L423) · [Strict](Graph.html#PhilLib.PersonalIdentity.FissionScope.Skipped.strict)

<a id="origin-phillibpersonalidentityfissionscopewalkequal"></a>

### Identifications forced by a walk

[Scope and interpretation](Audit.md#phillibpersonalidentityfissionscopewalkequal)

**Earlier basis**  PhilLib.PersonalIdentity.FissionScope.Walk and component.

**Local basis**  FissionScope.Walk.start, forth, back and component.

**Assessment**  Every preserving labeling transports equality along each traversal, using symmetry on a reversed step. Taking all starting points of walks as a label itself preserves edges, and the zero-step walk recovers reachability from label equality. This construction does not turn the underlying psychological relation into a symmetric one.

- **local** · [`PersonalIdentity.FissionScope.Walk.equal`](../PhilLib/Metaphysics/FissionScope.lean#L45)
- **local** · [`PersonalIdentity.FissionScope.component_preserves`](../PhilLib/Metaphysics/FissionScope.lean#L56)
- **local** · [`PersonalIdentity.FissionScope.walk_iff`](../PhilLib/Metaphysics/FissionScope.lean#L62)

<a id="origin-phillibpersonalidentityfissionscopeadjacent_forward"></a>

### Consecutive dates

[Scope and interpretation](Audit.md#phillibpersonalidentityfissionscopeadjacent_forward)

**Earlier basis**  PhilLib.PersonalIdentity.FissionScope.Adjacent, adjacent_local, reduce_walk and adjacent_exact.

**Local basis**  FissionScope.Adjacent, Local, reduce_walk and adjacent_exact.

**Assessment**  An advance of one date forces forwardness and puts direct rivals on the same date. Both bans then characterize a partial injection. Direction changes cancel in walks, so every forced forward pair has a directed chain. This proves exact representability of continuity from local consistency or mere fit, without requiring any stage to have a successor.

- **local** · [`PersonalIdentity.FissionScope.adjacent_forward`](../PhilLib/Metaphysics/FissionScope.lean#L124) · [Implies](Graph.html#PhilLib.PersonalIdentity.FissionScope.adjacent_forward)
- **local** · [`PersonalIdentity.FissionScope.adjacent_local`](../PhilLib/Metaphysics/FissionScope.lean#L131) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.FissionScope.adjacent_local)
- **local** · [`PersonalIdentity.FissionScope.reduce_walk`](../PhilLib/Metaphysics/FissionScope.lean#L152)
- **local** · [`PersonalIdentity.FissionScope.adjacent_exact`](../PhilLib/Metaphysics/FissionScope.lean#L183) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.FissionScope.adjacent_exact)
- **local** · [`PersonalIdentity.FissionScope.adjacent_fits`](../PhilLib/Metaphysics/FissionScope.lean#L207) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.FissionScope.adjacent_fits)

<a id="origin-phillibpersonalidentityfissionscopefits_iff"></a>

### Consistency versus exact representation

[Scope and interpretation](Audit.md#phillibpersonalidentityfissionscopefits_iff)

**Earlier basis**  PhilLib.PersonalIdentity.FissionScope.Coherent, Saturated, Fits and Exact.

**Context only**  [parfit-1984](Bibliography.md#parfit-1984) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Pages 206–207, the Psychological Criterion and the relation between connectedness and continuity.

Parfit describes continuity by chains of strong connections and distinguishes further requirements concerning the cause and absence of branching in an identity criterion.

**Assessment**  PhilLib starts with admitted links and tests representation. Fit excludes distinct simultaneous stages in an undirected component. Exactness additionally requires saturation on strictly ordered dates. Directed chain closure preserves fit, and a walk joining distinct contemporaries exactly characterizes conflict. No psychological account of permissible causes follows.

- **local** · [`PersonalIdentity.FissionScope.fits_iff`](../PhilLib/Metaphysics/FissionScope.lean#L69) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.FissionScope.fits_iff)
- **local** · [`PersonalIdentity.FissionScope.exact_iff`](../PhilLib/Metaphysics/FissionScope.lean#L78) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.FissionScope.exact_iff)
- **local** · [`PersonalIdentity.FissionScope.fits_continuous`](../PhilLib/Metaphysics/FissionScope.lean#L89) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.FissionScope.fits_continuous)
- **local** · [`PersonalIdentity.FissionScope.conflict_iff`](../PhilLib/Metaphysics/FissionScope.lean#L97)

<a id="origin-phillibpersonalidentityfissionscopefits_local"></a>

### Two independent local bans

[Scope and interpretation](Audit.md#phillibpersonalidentityfissionscopefits_local)

**Earlier basis**  PhilLib.PersonalIdentity.FissionScope.Local, fits_local and TwoDates.independent.

**Passage**  [parfit-1984](Bibliography.md#parfit-1984) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Page 262 on division and §100, pp. 298–299, on fusion.

Parfit contrasts one-to-many division and many-to-one fusion with the one-to-one character of numerical identity.

**Assessment**  Preservation plus uniqueness within a date reproduces the obstruction in each direction. The additional independence proof realizes all combinations using a matching, a fork, a merger and the complete graph between two pairs of stages. Its date pattern is fixed.

- **adapted** · [`PersonalIdentity.FissionScope.fits_local`](../PhilLib/Metaphysics/FissionScope.lean#L113) · [Implies](Graph.html#PhilLib.PersonalIdentity.FissionScope.fits_local)
- **local** · [`PersonalIdentity.FissionScope.TwoDates.independent`](../PhilLib/Metaphysics/FissionScope.lean#L223) · [Independent](Graph.html#PhilLib.PersonalIdentity.FissionScope.TwoDates.independent)

<a id="origin-phillibpersonalidentityfissionscopefour_needed"></a>

### A sharp lower bound on stages

[Scope and interpretation](Audit.md#phillibpersonalidentityfissionscopefour_needed)

**Earlier basis**  PhilLib.PersonalIdentity.FissionScope.four_needed and SmallCrossed.conflict.

**Local basis**  FissionScope.four_needed, SmallCrossed.time, links and conflict.

**Assessment**  If two distinct coevals are connected, each needs a neighbor. A shared neighbor would violate a local ban, so four stages are required. The three forward arrows on the four-stage witness satisfy the bans even on chains yet force coeval equality. The bound concerns failure of fit rather than missing converse pairs.

- **local** · [`PersonalIdentity.FissionScope.four_needed`](../PhilLib/Metaphysics/FissionScope.lean#L438)
- **local** · [`PersonalIdentity.FissionScope.SmallCrossed.forward`](../PhilLib/Metaphysics/FissionScope.lean#L479)
- **local** · [`PersonalIdentity.FissionScope.SmallCrossed.no_rivals`](../PhilLib/Metaphysics/FissionScope.lean#L484)
- **local** · [`PersonalIdentity.FissionScope.SmallCrossed.conflict`](../PhilLib/Metaphysics/FissionScope.lean#L497) · [Conflict](Graph.html#PhilLib.PersonalIdentity.FissionScope.SmallCrossed.conflict)

<a id="origin-phillibpersonalidentityfusionno_split_insufficient"></a>

### Fusion despite forward uniqueness

[Scope and interpretation](Audit.md#phillibpersonalidentityfusionno_split_insufficient)

**Earlier basis**  Fusion.merge and Fusion.no_split_insufficient with Split.Stage and the reversed date function Fusion.time.

**Passage**  [parfit-1984](Bibliography.md#parfit-1984) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Section 100, Partial Survival, pp. 298–299, fusion of two people.

Parfit argues that the one resulting person cannot be identical to both of the distinct people who fuse.

**Assessment**  The three-stage merger models the identity obstruction with one successor per predecessor. It explicitly falsifies sufficiency of a forward-only ban for a labeling injective within each date. No degree of psychological connectedness is modeled.

- **adapted** · [`PersonalIdentity.Fusion.no_split_insufficient`](../PhilLib/Metaphysics/PersonalIdentity.lean#L211) · [Separates](Graph.html#PhilLib.PersonalIdentity.Fusion.no_split_insufficient)

<a id="origin-phillibpersonalidentitysplitbranches"></a>

### Fission as a three-way conflict

[Scope and interpretation](Audit.md#phillibpersonalidentitysplitbranches)

**Earlier basis**  Chapter 12, §89, pp. 254–256, the division case.

**Passage**  [parfit-1984](Bibliography.md#parfit-1984) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Reasons and Persons, ch. 12, §89, pp. 254–256, My Division.

**Assessment**  Parfit’s branching case becomes one source and two later stages linked by continuity. The trilemma adds separate models for each deletion. Requiring one label per stage and one stage per label at a date excludes readings with different people sharing the earlier stage.

- **adapted** · [`PersonalIdentity.Split.branches`](../PhilLib/Metaphysics/PersonalIdentity.lean#L146)
- **adapted** · [`PersonalIdentity.Split.fission_trilemma`](../PhilLib/Metaphysics/PersonalIdentity.lean#L173) · [Trilemma](Graph.html#PhilLib.PersonalIdentity.Split.fission_trilemma)

<a id="origin-phillibpersonalidentitycontinuous_transitive"></a>

### Direct connections and chains

[Scope and interpretation](Audit.md#phillibpersonalidentitycontinuous_transitive)

**Earlier basis**  Chapter 10, §78, pp. 205–207, connectedness and continuity in the Psychological Criterion.

**Passage**  [parfit-1984](Bibliography.md#parfit-1984) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Reasons and Persons, ch. 10, §78, pp. 205–207, transitivity and the Psychological Criterion, PDF pp. 223–224.

**Assessment**  Parfit appeals to chains of strong connectedness to secure transitivity. Lean admits an arbitrary direct edge as a one-step chain and concatenates positive-length paths. Exact recovery of the edge relation under transitivity follows without any threshold, causal test or identity verdict.

- **adapted** · [`PersonalIdentity.continuous_transitive`](../PhilLib/Metaphysics/PersonalIdentity.lean#L31)
- **adapted** · [`PersonalIdentity.direct_implies_continuous`](../PhilLib/Metaphysics/PersonalIdentity.lean#L38) · [Implies](Graph.html#PhilLib.PersonalIdentity.direct_implies_continuous)
- **local** · [`PersonalIdentity.direct_iff_transitive`](../PhilLib/Metaphysics/PersonalIdentity.lean#L44) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.direct_iff_transitive)

<a id="origin-phillibpersonalidentityexcludes_fission"></a>

### Blocking branches at the endpoint

[Scope and interpretation](Audit.md#phillibpersonalidentityexcludes_fission)

**Passage**  [parfit-1984](Bibliography.md#parfit-1984) · [Work](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Chapter 12, p. 266, the nonbranching reply to Williams.

**Assessment**  The nonbranching reply is reconstructed as a constraint on competing successors at one date. Single-stage identity with preservation and the explicit uniqueness filter each rule out such a split. Only the exact test for a change in the relation needs the forward-time assumption.

- **adapted** · [`PersonalIdentity.excludes_fission`](../PhilLib/Metaphysics/PersonalIdentity.lean#L101)
- **local** · [`PersonalIdentity.uniqueness_iff_no_fission`](../PhilLib/Metaphysics/PersonalIdentity.lean#L112) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.uniqueness_iff_no_fission)
- **adapted** · [`PersonalIdentity.unique_excludes_fission`](../PhilLib/Metaphysics/PersonalIdentity.lean#L127)

<a id="origin-phillibpersonalidentitymemory_strict"></a>

### Memory and label preservation

[Scope and interpretation](Audit.md#phillibpersonalidentitymemory_strict)

**Earlier basis**  Chapter 6, the brave officer example, as the pattern of a nontransitive direct link.

**Passage**  [reid-1785](Bibliography.md#reid-1785) · [Work](https://courses.edx.org/asset-v1%3AMITx%2B24.00x%2B2T2019%2Btype%40asset%2Bblock/ReidIntellectualPowers.pdf) · Essays on the Intellectual Powers of Man, Essay III, ch. 6, brave officer paragraph, linked excerpt p. 2.

**Assessment**  Reid’s three episodes give the failure of transitivity recreated at the first three numerical stages. The comparison extends the pattern to the entire successor relation. The label result generalizes separately by composing equalities along any finite chain.

- **adapted** · [`PersonalIdentity.memory_strict`](../PhilLib/Metaphysics/PersonalIdentity.lean#L70) · [Strict](Graph.html#PhilLib.PersonalIdentity.memory_strict)
- **local** · [`PersonalIdentity.preserves_iff`](../PhilLib/Metaphysics/PersonalIdentity.lean#L86) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.preserves_iff)

<a id="origin-phillibqualitiesinstantiates_iff"></a>

### Exact resemblance classes

[Scope and interpretation](Audit.md#phillibqualitiesinstantiates_iff)

**Earlier basis**  Linked PDF p. 8, grouping precisely similar tropes.

**Passage**  [williams-1953](Bibliography.md#williams-1953) · [Work](https://warwick.ac.uk/fac/soc/philosophy/intranets/undergraduate/modules/ph251/2014-15/williams_elements_of_being.pdf) · On the Elements of Being I, p. 9 (PDF p. 8), grouping by precise similarity.

**Assessment**  Williams’s grouping of similars is implemented by a quotient whose instances have exactly resembling representatives. This assumes an equivalence relation and chooses a class construction. The two further results identify shared classes and bundle extensionality in that representation.

- **adapted** · [`Qualities.instantiates_iff`](../PhilLib/Metaphysics/Qualities.lean#L63)
- **local** · [`Qualities.common_iff`](../PhilLib/Metaphysics/Qualities.lean#L73)
- **local** · [`Qualities.pii_iff`](../PhilLib/Metaphysics/Qualities.lean#L81)

<a id="origin-phillibqualitiesparticular_implies"></a>

### Individuating bundles

[Scope and interpretation](Audit.md#phillibqualitiesparticular_implies)

**Earlier basis**  Linked PDF p. 8, concurrency and precise similarity.

**Context only**  [williams-1953](Bibliography.md#williams-1953) · [Work](https://warwick.ac.uk/fac/soc/philosophy/intranets/undergraduate/modules/ph251/2014-15/williams_elements_of_being.pdf) · On the Elements of Being I, p. 9 (PDF p. 8), groups (1) and (2), concurrence and precise similarity.

**Assessment**  The distinction between concurrent qualities and exact similarity leaves several possible criteria of bundle identity. Exclusive ownership works when there are no empty bundles. Recovering numerical quality agreement from qualitative agreement requires the extra uniqueness assumption.

- **local** · [`Qualities.particular_implies`](../PhilLib/Metaphysics/Qualities.lean#L102) · [Implies](Graph.html#PhilLib.Qualities.particular_implies)
- **local** · [`Qualities.pii_implies`](../PhilLib/Metaphysics/Qualities.lean#L110) · [Implies](Graph.html#PhilLib.Qualities.pii_implies)
- **local** · [`Qualities.bundle_iff`](../PhilLib/Metaphysics/Qualities.lean#L121) · [Equivalent](Graph.html#PhilLib.Qualities.bundle_iff)

<a id="origin-phillibqualitiesreplica_failure"></a>

### Duplicate bundles and identity

[Scope and interpretation](Audit.md#phillibqualitiesreplica_failure)

**Earlier basis**  Qualities.replicas, contrasted, sharedQuality and sharing_conflict.

**Context only**  [williams-1953](Bibliography.md#williams-1953) · [Work](https://warwick.ac.uk/fac/soc/philosophy/intranets/undergraduate/modules/ph251/2014-15/williams_elements_of_being.pdf) · Linked PDF p. 3, the lollipop comparison and partial similarity.

Williams analyzes partial similarity of concrete things through complete similarity of certain parts.

**Assessment**  The two-bearer replica construction varies trope identity while holding every represented kind fixed. This separates bundle identity from qualitative separation. The trilemma further permits different resemblance structures across its witnesses. Its pairwise consistency claims concern incidence in the model, without a modal theory of repeatability.

- **local** · [`Qualities.replica_failure`](../PhilLib/Metaphysics/Qualities.lean#L157)
- **local** · [`Qualities.pii_strict`](../PhilLib/Metaphysics/Qualities.lean#L171) · [Strict](Graph.html#PhilLib.Qualities.pii_strict)
- **local** · [`Qualities.sharing_trilemma`](../PhilLib/Metaphysics/Qualities.lean#L189) · [Trilemma](Graph.html#PhilLib.Qualities.sharing_trilemma)

<a id="origin-phillibqualitiesshared_implies"></a>

### Common qualities and particular instances

[Scope and interpretation](Audit.md#phillibqualitiesshared_implies)

**Earlier basis**  Linked PDF pp. 4–6 and 8, distinct color instances and exact resemblance.

**Context only**  [williams-1953](Bibliography.md#williams-1953) · [Work](https://warwick.ac.uk/fac/soc/philosophy/intranets/undergraduate/modules/ph251/2014-15/williams_elements_of_being.pdf) · On the Elements of Being I, linked PDF pp. 4–8, lollipop colors, concurrence and precise similarity.

**Assessment**  Williams’s distinct yet matching color instances motivate separating sharing one quality from sharing a kind. Reflexivity supplies the forward direction and unique representation adds its converse. The conflict is with actual common ownership in one inventory, which is stronger than the possibility that a universal have multiple instances.

- **local** · [`Qualities.shared_implies`](../PhilLib/Metaphysics/Qualities.lean#L87) · [Implies](Graph.html#PhilLib.Qualities.shared_implies)
- **local** · [`Qualities.shared_iff`](../PhilLib/Metaphysics/Qualities.lean#L92) · [Equivalent](Graph.html#PhilLib.Qualities.shared_iff)
- **local** · [`Qualities.sharing_conflict`](../PhilLib/Metaphysics/Qualities.lean#L180) · [Conflict](Graph.html#PhilLib.Qualities.sharing_conflict)

<a id="origin-phillibsubstanceall_iff"></a>

### Some or every sortal

[Scope and interpretation](Audit.md#phillibsubstanceall_iff)

**Earlier basis**  Opening discussion, pp. 1–2, sortal predicates and covering concepts.

**Context only**  [wiggins-1967](Bibliography.md#wiggins-1967) · [Work](https://www.informationphilosopher.com/solutions/philosophers/wiggins/identity.pdf) · Identity and Spatio-Temporal Continuity, pp. 1–2, linked PDF pp. 7–8, introduction of a covering concept.

**Assessment**  Wiggins asks which sortal can cover an identity judgment. Here the model independently fixes the bearer, so the equivalences measure whether the supplied criteria recover that assignment. A changing phase excludes the universal test given this prior soundness constraint.

- **local** · [`Substance.all_iff`](../PhilLib/Metaphysics/Substance.lean#L55) · [Equivalent](Graph.html#PhilLib.Substance.all_iff)
- **local** · [`Substance.classification_iff`](../PhilLib/Metaphysics/Substance.lean#L71) · [Equivalent](Graph.html#PhilLib.Substance.classification_iff)
- **local** · [`Substance.some_iff`](../PhilLib/Metaphysics/Substance.lean#L84)
- **local** · [`Substance.phase_excludes`](../PhilLib/Metaphysics/Substance.lean#L89)

<a id="origin-phillibsubstancecareers_some"></a>

### Phase predicates in a career

[Scope and interpretation](Audit.md#phillibsubstancecareers_some)

**Earlier basis**  Substance.careers on two dates and two bearers.

**Passage**  [wiggins-1967](Bibliography.md#wiggins-1967) · [Work](https://www.informationphilosopher.com/solutions/philosophers/wiggins/identity.pdf) · Linked PDF p. 13, the distinction between substance concepts and phase sortals.

Wiggins distinguishes concepts applying for the individual’s whole existence from those applying only during a phase.

**Assessment**  The career example keeps one lasting criterion and optionally adds an initial-only kind. The first still reidentifies, and without the phase both demands hold. With each record classified, requiring every supplied sortal to work throughout strictly exceeds the pairwise existential test. The latter can choose a different sortal for different pairs.

- **adapted** · [`Substance.careers_some`](../PhilLib/Metaphysics/Substance.lean#L107)
- **local** · [`Substance.careers_all`](../PhilLib/Metaphysics/Substance.lean#L112)
- **local** · [`Substance.sortal_strict`](../PhilLib/Metaphysics/Substance.lean#L118) · [Strict](Graph.html#PhilLib.Substance.sortal_strict)

<a id="origin-phillibsubstanceprofile_iff"></a>

### Reidentifying a bearer and identifying a dated record

[Scope and interpretation](Audit.md#phillibsubstanceprofile_iff)

**Earlier basis**  Substance.bundles and Qualities.BundleIdentity with four assignments to the same careers.

**Local basis**  Substance.History.unique, bundles, profile_iff and Qualities.BundleIdentity.

**Assessment**  Comparing bearer identity with profile equality requires constancy along a career and separation across bearers. Recovering a stage additionally requires identification of its date. Four independent quality assignments retain the same sortal verdicts and nonempty bundles, separating the two bearer-level conditions.

- **local** · [`Substance.profile_iff`](../PhilLib/Metaphysics/Substance.lean#L141) · [Equivalent](Graph.html#PhilLib.Substance.profile_iff)
- **local** · [`Substance.bundle_iff`](../PhilLib/Metaphysics/Substance.lean#L152) · [Equivalent](Graph.html#PhilLib.Substance.bundle_iff)
- **local** · [`Substance.qualities_independent`](../PhilLib/Metaphysics/Substance.lean#L167) · [Independent](Graph.html#PhilLib.Substance.qualities_independent)

<a id="origin-phillibtemporalontologygrowth"></a>

### The least growing inventory

[Scope and interpretation](Audit.md#phillibtemporalontologygrowth)

**Earlier basis**  Stage setting, The growing-block theory, GB1 and GB2.

**Context only**  [loss-2021](Bibliography.md#loss-2021) · [Work](https://pmc.ncbi.nlm.nih.gov/articles/PMC8581605/pdf/) · [Reading copy](https://philarchive.org/archive/LOSOFSv1) · Stage setting, §2.1, The growing-block theory, GB1 and GB2, indexed author manuscript p. 2 and following.

**Assessment**  Loss separates fresh existence from persistence. The accumulated inventory ensures persistence by transitivity and is least among expanding inventories containing the local occupants. The further agreement test concerns constant populations and permits a stock with no new labels.

- **local** · [`TemporalOntology.growth`](../PhilLib/Metaphysics/TemporalOntology.lean#L87) · [Implies](Graph.html#PhilLib.TemporalOntology.growth)
- **local** · [`TemporalOntology.least`](../PhilLib/Metaphysics/TemporalOntology.lean#L96)
- **local** · [`TemporalOntology.constant_iff`](../PhilLib/Metaphysics/TemporalOntology.lean#L103) · [Equivalent](Graph.html#PhilLib.TemporalOntology.constant_iff)

<a id="origin-phillibtemporalontologypresent_growing"></a>

### Pairwise separation under turnover

[Scope and interpretation](Audit.md#phillibtemporalontologypresent_growing)

**Earlier basis**  TemporalOntology.Turnover and earlier with Inventory.localOnly, accumulate and Inventory.total.

**Context only**  [loss-2021](Bibliography.md#loss-2021) · [Work](https://pmc.ncbi.nlm.nih.gov/articles/PMC8581605/pdf/) · [Reading copy](https://philarchive.org/archive/LOSOFSv1) · Figure 2 and the preceding account of pictures of temporal passage.

Loss compares stages showing only present entities, the entire block with a privileged present, or present and past entities in a growing block.

**Assessment**  PhilLib retains the range of the whole block without a spotlight. With different occupants at the two dates, retaining the earlier occupant excludes presentism and admitting the later one in advance excludes growth. The local and total inventories conflict as well. The witnesses vary only the range, and all three can agree without turnover.

- **local** · [`TemporalOntology.present_growing`](../PhilLib/Metaphysics/TemporalOntology.lean#L115) · [Conflict](Graph.html#PhilLib.TemporalOntology.present_growing)
- **local** · [`TemporalOntology.growing_eternal`](../PhilLib/Metaphysics/TemporalOntology.lean#L125) · [Conflict](Graph.html#PhilLib.TemporalOntology.growing_eternal)
- **local** · [`TemporalOntology.present_eternal`](../PhilLib/Metaphysics/TemporalOntology.lean#L136) · [Conflict](Graph.html#PhilLib.TemporalOntology.present_eternal)

<a id="origin-phillibtemporalontologyproper_of_fresh"></a>

### Novelty at a stage and proper inclusion

[Scope and interpretation](Audit.md#phillibtemporalontologyproper_of_fresh)

**Earlier basis**  Stage setting, The growing-block theory, GB1 and GB2.

**Passage**  [loss-2021](Bibliography.md#loss-2021) · [Work](https://pmc.ncbi.nlm.nih.gov/articles/PMC8581605/pdf/) · [Reading copy](https://philarchive.org/archive/LOSOFSv1) · Stage setting, §2.1, The growing-block theory, GB1 and GB2, indexed manuscript following the two Broad quotations.

**Assessment**  The two clauses yield strict inclusion when represented along a single chronology. The predecessor condition, failure at a limit, separation from mere accumulation and conflict with an eternal stock are library tests. The limit fails novelty even though every particular earlier stock is smaller.

- **adapted** · [`TemporalOntology.proper_of_fresh`](../PhilLib/Metaphysics/StageGrowth.lean#L26) · [Implies](Graph.html#PhilLib.TemporalOntology.proper_of_fresh)
- **local** · [`TemporalOntology.predecessor_iff`](../PhilLib/Metaphysics/StageGrowth.lean#L37) · [Equivalent](Graph.html#PhilLib.TemporalOntology.predecessor_iff)
- **local** · [`TemporalOntology.limit_separates`](../PhilLib/Metaphysics/StageGrowth.lean#L65) · [Separates](Graph.html#PhilLib.TemporalOntology.limit_separates)
- **local** · [`TemporalOntology.fresh_strict`](../PhilLib/Metaphysics/StageGrowth.lean#L87) · [Strict](Graph.html#PhilLib.TemporalOntology.fresh_strict)
- **local** · [`TemporalOntology.fresh_conflict`](../PhilLib/Metaphysics/StageGrowth.lean#L104) · [Conflict](Graph.html#PhilLib.TemporalOntology.fresh_conflict)

<a id="origin-phillibtemporalontologyscope_iff"></a>

### Taking a witness outside a tense operator

[Scope and interpretation](Audit.md#phillibtemporalontologyscope_iff)

**Earlier basis**  TemporalOntology.Tensed and Witness, with an identity test on the occupant.

**Local basis**  TemporalOntology.Tensed, Witness and the inclusion and support fields of Inventory.Model.

**Assessment**  The outer witness must still occur at the target date. Testing identity with each occupant makes scope exchange equivalent to including all such occupants in the current range. Past exchange follows under growth and amounts to forward persistence under presentism. Both directions characterize the total range given comparability and local inclusion. Incomparable dates escape the test.

- **local** · [`TemporalOntology.scope_iff`](../PhilLib/Metaphysics/TemporalOntology.lean#L46) · [Equivalent](Graph.html#PhilLib.TemporalOntology.scope_iff)
- **local** · [`TemporalOntology.growing_past`](../PhilLib/Metaphysics/TemporalOntology.lean#L52) · [Implies](Graph.html#PhilLib.TemporalOntology.growing_past)
- **local** · [`TemporalOntology.present_past`](../PhilLib/Metaphysics/TemporalOntology.lean#L60) · [Equivalent](Graph.html#PhilLib.TemporalOntology.present_past)
- **local** · [`TemporalOntology.both_iff`](../PhilLib/Metaphysics/TemporalOntology.lean#L71) · [Equivalent](Graph.html#PhilLib.TemporalOntology.both_iff)

<a id="origin-phillibtheseusdisjoint_hulls"></a>

### The builder’s inventory

[Scope and interpretation](Audit.md#phillibtheseusdisjoint_hulls)

**Context only**  [hobbes-1655](Bibliography.md#hobbes-1655) · [Work](https://rintintin.colorado.edu/~vancecd/phil1020/Hobbes.pdf) · Hobbes (1655), De Corpore II.11, PDF p. 1, saving and reassembling planks in the original order

Hobbes imagines complete replacement and a second ship assembled from the saved planks in their original order. Accepting both claims to numerical identity would identify the two ships.

**Local basis**  Hobbes (1655), De Corpore II.11, PDF p. 1, saving and reassembling planks in the original order

**Assessment**  Each plank retains its token identity. Equality of inventories compares corresponding slots. The later-stage selection theorem requires a nonempty hull.

- **local** · [`Theseus.disjoint_hulls`](../PhilLib/Metaphysics/Theseus.lean#L73)
- **local** · [`Theseus.hull_inventory`](../PhilLib/Metaphysics/Theseus.lean#L124)
- **local** · [`Theseus.timber_exact`](../PhilLib/Metaphysics/Theseus.lean#L134)
- **local** · [`Theseus.timber_successor`](../PhilLib/Metaphysics/Theseus.lean#L154)

<a id="origin-phillibtheseusone_at_a_time"></a>

### One plank per repair

[Scope and interpretation](Audit.md#phillibtheseusone_at_a_time)

**Context only**  [plutarch-theseus](Bibliography.md#plutarch-theseus) · [Work](https://lexundria.com/plut_thes/1.23.1/prr) · Plutarch, Life of Theseus 23.1, Perrin translation, removal and replacement of timbers

The Athenians periodically replace old timbers. Plutarch records disagreement over whether the vessel remains the same. The account leaves the number and order of replacements open.

**Local basis**  Plutarch, Life of Theseus 23.1, Perrin translation, removal and replacement of timbers

**Assessment**  Finite ordered slots, a distinct fresh plank for each slot and a nonempty chain for every positive number of completed visits.

- **local** · [`Theseus.one_at_a_time`](../PhilLib/Metaphysics/Theseus.lean#L65)
- **local** · [`Theseus.repair_path`](../PhilLib/Metaphysics/Theseus.lean#L86)
- **local** · [`Theseus.repair_successor`](../PhilLib/Metaphysics/Theseus.lean#L102)

<a id="origin-phillibtheseusreassembly_trilemma"></a>

### Two ships at the final date

[Scope and interpretation](Audit.md#phillibtheseusreassembly_trilemma)

**Context only**  [hobbes-1655](Bibliography.md#hobbes-1655) · [Work](https://rintintin.colorado.edu/~vancecd/phil1020/Hobbes.pdf) · Hobbes (1655), De Corpore II.11, PDF p. 1, the inference from two claims of numerical identity

Hobbes imagines complete replacement and a second ship assembled from the saved planks in their original order. Accepting both claims to numerical identity would identify the two ships.

**Local basis**  Hobbes (1655), De Corpore II.11, PDF p. 1, the inference from two claims of numerical identity

**Assessment**  Both final ships coexist after complete replacement of a positive finite number of planks. The three separate pairwise witnesses are local additions to the argument.

- **local** · [`Theseus.reassembly_trilemma`](../PhilLib/Metaphysics/Theseus.lean#L201) · [Trilemma](Graph.html#PhilLib.Theseus.reassembly_trilemma)

<a id="origin-phillibtheseusservice_model"></a>

### Opposing judgments about survival

[Scope and interpretation](Audit.md#phillibtheseusservice_model)

**Context only**  [plutarch-theseus](Bibliography.md#plutarch-theseus) · [Work](https://lexundria.com/plut_thes/1.23.1/prr) · Plutarch, Life of Theseus 23.1, Perrin translation, opposing judgments about the vessel

The Athenians periodically replace old timbers. Plutarch records disagreement over whether the vessel remains the same. The account leaves the number and order of replacements open.

**Local basis**  Plutarch, Life of Theseus 23.1, Perrin translation, opposing judgments about the vessel

**Assessment**  Natural numbers serve as ship labels. A positive number of planks separates the initial and final inventories under complete replacement.

- **local** · [`Theseus.service_model`](../PhilLib/Metaphysics/Theseus.lean#L170)
- **local** · [`Theseus.timber_model`](../PhilLib/Metaphysics/Theseus.lean#L181)
- **local** · [`Theseus.repair_only`](../PhilLib/Metaphysics/Theseus.lean#L191)

<a id="origin-phillibworldsactual_iff"></a>

### The contextual meaning of actual

[Scope and interpretation](Audit.md#phillibworldsactual_iff)

**Earlier basis**  Digitized text, §1.9, Actuality, opening formulation of the indexical analysis.

**Passage**  [lewis-1986](Bibliography.md#lewis-1986) · [Work](https://djvu.online/file/C0vjtRz2f7g2w) · On the Plurality of Worlds, §1.9, pp. 92–93 in the digitized text, the indexical analysis.

**Assessment**  Lewis locates actuality at the world of utterance. The library implements this by worldmates of a speaker already placed in that world. Reaching an outsider also needs another inhabited world and a comprehensive quantifier range.

- **adapted** · [`Worlds.actual_iff`](../PhilLib/Metaphysics/Worlds.lean#L107) · [Equivalent](Graph.html#PhilLib.Worlds.actual_iff)
- **local** · [`Worlds.other_world`](../PhilLib/Metaphysics/Worlds.lean#L117)

<a id="origin-phillibworldssingles_iff"></a>

### Accessibility and concrete ties

[Scope and interpretation](Audit.md#phillibworldssingles_iff)

**Earlier basis**  Worlds.singles with equality or universal ties and empty or universal accessibility.

**Context only**  [lewis-1986](Bibliography.md#lewis-1986) · [Work](https://djvu.online/file/C0vjtRz2f7g2w) · §1.6 (Isolation), pp. 69–70, discussion of the unity relation.

Lewis asks what unifies the parts of one world and explains why spatiotemporal ties make individuals worldmates, qualifying the proposal in terms of wholly distinct parts.

**Assessment**  PhilLib abstracts ties to an arbitrary relation. With membership fixed by equality, connectedness requires the diagonal and maximality excludes every other tie. Varying ties and modal accessibility separately realizes all four combinations of concreteness and S5. No Lewisian reduction links those components in this test.

- **local** · [`Worlds.singles_iff`](../PhilLib/Metaphysics/Worlds.lean#L132)
- **local** · [`Worlds.access_independent`](../PhilLib/Metaphysics/Worlds.lean#L142) · [Independent](Graph.html#PhilLib.Worlds.access_independent)

<a id="origin-phillibworldsworldbound"></a>

### Concrete worlds and worldbound individuals

[Scope and interpretation](Audit.md#phillibworldsworldbound)

**Earlier basis**  Digitized text, §1.6, Isolation, opening discussion of maximal sums and worldmates.

**Context only**  [lewis-1986](Bibliography.md#lewis-1986) · [Work](https://djvu.online/file/C0vjtRz2f7g2w) · On the Plurality of Worlds, §1.6, pp. 69–70, maximal sums and worldmates, with the qualification concerning universals just before §1.6.

**Assessment**  Lewis uses nonoverlap to motivate maximality. The atlas derives nonoverlap from closure, connectedness and extensionality of world membership. Recovering isolation and exact co-membership and proving the tie laws depend on those choices and coverage of the selected individuals. No unrestricted stock of universals is required.

- **local** · [`Worlds.worldbound`](../PhilLib/Metaphysics/Worlds.lean#L51) · [Implies](Graph.html#PhilLib.Worlds.worldbound)
- **local** · [`Worlds.maximal_iff`](../PhilLib/Metaphysics/Worlds.lean#L57) · [Equivalent](Graph.html#PhilLib.Worlds.maximal_iff)
- **local** · [`Worlds.concrete_iff`](../PhilLib/Metaphysics/Worlds.lean#L70) · [Equivalent](Graph.html#PhilLib.Worlds.concrete_iff)
- **local** · [`Worlds.tie_equivalence`](../PhilLib/Metaphysics/Worlds.lean#L89)

<a id="origins-mind"></a>

## Mind

[The ledger and memorized records](Derivations.md#origin-phillibchineseroominternalization) · [Following the program and answering the stories](Derivations.md#origin-phillibchineseroomrules_strict) · [Who understands after internalization?](Derivations.md#origin-phillibchineseroomsystems_trilemma) · [Limits of exceptionless exclusion](Derivations.md#origin-phillibexclusionabsolute_iff) · [Permitted mixed pairs](Derivations.md#origin-phillibexclusionexception_iff) · [Closure and exclusion](Derivations.md#origin-phillibexclusionsufficient_physical) · [Exchanging the order of causal quantifiers](Derivations.md#origin-phillibexclusionuniform_realizer) · [Reference without reduction](Derivations.md#origin-phillibfolktheoryfixed_denotes) · [Unique realization of a theory](Derivations.md#origin-phillibfolktheoryjoint_iff) · [One term fixed among two](Derivations.md#origin-phillibfolktheorypartial_gap) · [Reference by descriptive agreement](Derivations.md#origin-phillibfolktheoryrefers_iff) · [From roles to individual supervenience](Derivations.md#origin-phillibmachinefunctional_strong) · [Role preservation and finite behavior](Derivations.md#origin-phillibmachinetrace_role) · [Substrates of the same functional state](Derivations.md#origin-phillibmachinetype_iff) · [The disputed premise of the knowledge argument](Derivations.md#origin-phillibmaryknowledge_trilemma) · [The time at which a fact obtains](Derivations.md#origin-phillibmarymissing_fact) · [Skills and factual knowledge on first seeing red](Derivations.md#origin-phillibmarytomato_release) · [Two ways to reject identity](Derivations.md#origin-phillibmindbodydual_failure) · [Which forms of dualism conflict with physicalist theses?](Derivations.md#origin-phillibmindbodydual_realization) · [Physical kinds as their own realizers](Derivations.md#origin-phillibmindbodyidentity_realized) · [Disjunctions of sufficient realizers](Derivations.md#origin-phillibmindbodylaws_realize) · [Sufficiency after refinement](Derivations.md#origin-phillibmindbodylocal_strict) · [Partitioning occurrences by structure](Derivations.md#origin-phillibmindbodysingle_iff) · [One law or many sufficient kinds](Derivations.md#origin-phillibmindbodysplit_realized) · [Realization and duplication](Derivations.md#origin-phillibmindbodytransfer) · [Strict implications for label-based tests](Derivations.md#origin-phillibsupervenienceprofileindividual_strict_invariant) · [One matching or two](Derivations.md#origin-phillibsupervenienceprofileinvariant_strict_shared) · [Changing labels and distributions](Derivations.md#origin-phillibsupervenienceprofileweak_global_independent) · [Functions local to worlds](Derivations.md#origin-phillibsupervenienceclassify_weak) · [Uniform transfer from weak to strong](Derivations.md#origin-phillibsuperveniencecollapse_iff) · [From individual to global constraints](Derivations.md#origin-phillibsupervenienceintermediate_of_isomorphic) · [Role consistency and cross-world labels](Derivations.md#origin-phillibsuperveniencevariable_labels) · [Weak and strong supervenience](Derivations.md#origin-phillibsupervenienceweak_of_strong)

<a id="origin-phillibchineseroominternalization"></a>

### The ledger and memorized records

[Scope and interpretation](Audit.md#phillibchineseroominternalization)

**Context only**  [searle-1980](Bibliography.md#searle-1980) · [Work](https://cse.buffalo.edu/~rapaport/Papers/Papers.by.Others/Searle/searle80-MindsBrainsProgs-BBS.pdf) · Searle (1980), p. 419, response to the systems reply, where the operator memorizes records and performs the calculations mentally.

Searle distinguishes correct answers from following a specified program. He grants the operator both while denying understanding. The systems reply changes the bearer, and Searle responds by moving the records and calculations inside the person.

**Local basis**  Searle (1980), p. 419, response to the systems reply, where the operator memorizes records and performs the calculations mentally.

**Assessment**  The implementation projects both storage locations to one abstract register. The trace equality uses the existing machine role theorem and supplies no inference between bearers of understanding.

- **local** · [`ChineseRoom.internalization`](../PhilLib/Mind/ChineseRoom.lean#L77)

<a id="origin-phillibchineseroomrules_strict"></a>

### Following the program and answering the stories

[Scope and interpretation](Audit.md#phillibchineseroomrules_strict)

**Context only**  [searle-1980](Bibliography.md#searle-1980) · [Work](https://cse.buffalo.edu/~rapaport/Papers/Papers.by.Others/Searle/searle80-MindsBrainsProgs-BBS.pdf) · Searle (1980), pp. 417–418, Schank’s restaurant examples and the distinction between matching outputs and instantiating formal principles.

Searle distinguishes correct answers from following a specified program. He grants the operator both while denying understanding. The systems reply changes the bearer, and Searle responds by moving the records and calculations inside the person.

**Local basis**  Searle (1980), pp. 417–418, Schank’s restaurant examples and the distinction between matching outputs and instantiating formal principles.

**Assessment**  A reader supplies the two expected answers. The marks, register transitions and off-protocol test are library choices that isolate a distinction drawn in the text.

- **local** · [`ChineseRoom.rules_strict`](../PhilLib/Mind/ChineseRoom.lean#L111) · [Strict](Graph.html#PhilLib.ChineseRoom.rules_strict)
- **local** · [`ChineseRoom.room_runs`](../PhilLib/Mind/ChineseRoom.lean#L97)

<a id="origin-phillibchineseroomsystems_trilemma"></a>

### Who understands after internalization?

[Scope and interpretation](Audit.md#phillibchineseroomsystems_trilemma)

**Passage**  [searle-1980](Bibliography.md#searle-1980) · [Work](https://cse.buffalo.edu/~rapaport/Papers/Papers.by.Others/Searle/searle80-MindsBrainsProgs-BBS.pdf) · Searle (1980), p. 418 on literal understanding and p. 419 on the systems reply, internalization and the proposed Chinese subsystem.

Searle distinguishes correct answers from following a specified program. He grants the operator both while denying understanding. The systems reply changes the bearer, and Searle responds by moving the records and calculations inside the person.

**Assessment**  The whole and the person remain distinct candidates even in memory. Transfer applies only to the internalized example. The countermodel permitting the person to understand after memorization is a library variation. The operator argument and the response to the systems reply are reconstructed conditionally. PhilLib adds an explicit transfer premise in the second and supplies the pairwise models separately.

- **local** · [`ChineseRoom.systems_trilemma`](../PhilLib/Mind/ChineseRoom.lean#L171) · [Trilemma](Graph.html#PhilLib.ChineseRoom.systems_trilemma)
- **adapted** · [`ChineseRoom.operator_failure`](../PhilLib/Mind/ChineseRoom.lean#L147)
- **adapted** · [`ChineseRoom.system_failure`](../PhilLib/Mind/ChineseRoom.lean#L152)
- **local** · [`ChineseRoom.systems_reply`](../PhilLib/Mind/ChineseRoom.lean#L162)

<a id="origin-phillibexclusionabsolute_iff"></a>

### Limits of exceptionless exclusion

[Scope and interpretation](Audit.md#phillibexclusionabsolute_iff)

**Earlier basis**  Pp. 43–45, partial causes and the proposed independent sufficient causes.

**Context only**  [kim-1989](Bibliography.md#kim-1989) · [Work](https://www.sfu.ca/~jillmc/Kim1989.pdf) · The Myth of Nonreductive Materialism, pp. 43–45, discussion of partial and independently sufficient causes in the indexed scan.

**Assessment**  Kim considers overdetermination as a response to exclusion. The library models a permission relation on ordered pairs. Removing all permissions restores the ban, while applying the rule in both orders explains why both permissions are required for a mixed pair.

- **local** · [`Exclusion.absolute_iff`](../PhilLib/Mind/CoCauses.lean#L20) · [Equivalent](Graph.html#PhilLib.Exclusion.absolute_iff)
- **local** · [`Exclusion.mixed_required`](../PhilLib/Mind/CoCauses.lean#L27) · [Implies](Graph.html#PhilLib.Exclusion.mixed_required)

<a id="origin-phillibexclusionexception_iff"></a>

### Permitted mixed pairs

[Scope and interpretation](Audit.md#phillibexclusionexception_iff)

**Earlier basis**  Build a two-cause episode on any mutually permitted pair.

**Context only**  [kim-1989](Bibliography.md#kim-1989) · [Work](https://www.sfu.ca/~jillmc/Kim1989.pdf) · Discussion of physical closure and overdetermination, original pp. 43–45, indexed reprint p. 149.

Kim considers partial causes and two independent sufficient causes as distinct responses to causal exclusion.

**Assessment**  PhilLib supplies an ordered permission relation. The model can assign physical and mental classifications freely, so reciprocal permission for one distinct pair is necessary and sufficient for compatibility. The same pair separates defeasible and absolute exclusion. This does not establish that any real causes merit the exception.

- **local** · [`Exclusion.exception_iff`](../PhilLib/Mind/CoCauses.lean#L37) · [Equivalent](Graph.html#PhilLib.Exclusion.exception_iff)
- **local** · [`Exclusion.permission_strict`](../PhilLib/Mind/CoCauses.lean#L56) · [Strict](Graph.html#PhilLib.Exclusion.permission_strict)

<a id="origin-phillibexclusionsufficient_physical"></a>

### Closure and exclusion

[Scope and interpretation](Audit.md#phillibexclusionsufficient_physical)

**Earlier basis**  Pp. 43–45, causal closure and the suggestion of two independently sufficient causes.

**Passage**  [kim-1989](Bibliography.md#kim-1989) · [Work](https://www.sfu.ca/~jillmc/Kim1989.pdf) · The Myth of Nonreductive Materialism, pp. 43–45, causal closure and overdetermination, indexed scan.

**Assessment**  Kim’s exclusion argument is reconstructed for one effect under uniqueness of sufficient causes. The trilemma adds witnesses after dropping each premise, and a shared mental and physical cause realizes the identity response. The intermediate biconditional unpacks the quantifiers over mental causes.

- **adapted** · [`Exclusion.sufficient_physical`](../PhilLib/Mind/Exclusion.lean#L37) · [Implies](Graph.html#PhilLib.Exclusion.sufficient_physical)
- **local** · [`Exclusion.distinction_iff`](../PhilLib/Mind/Exclusion.lean#L45) · [Equivalent](Graph.html#PhilLib.Exclusion.distinction_iff)
- **adapted** · [`Exclusion.exclusion_trilemma`](../PhilLib/Mind/Exclusion.lean#L53) · [Trilemma](Graph.html#PhilLib.Exclusion.exclusion_trilemma)
- **adapted** · [`Exclusion.efficacy_compatible`](../PhilLib/Mind/Exclusion.lean#L65) · [Compatible](Graph.html#PhilLib.Exclusion.efficacy_compatible)

<a id="origin-phillibexclusionuniform_realizer"></a>

### Exchanging the order of causal quantifiers

[Scope and interpretation](Audit.md#phillibexclusionuniform_realizer)

**Earlier basis**  Family.selected and the two instances of Machine.latch in substrates.

**Local basis**  Exclusion.Family.selected, Uniform and the two instances of Machine.latch in substrates.

**Assessment**  Exclusion identifies a uniformly sufficient kind with each selected physical cause, forcing all selections to coincide. Two instances of the same role with different sufficient states witness the failure of exchanging the case and kind quantifiers. The case-specific assignments of sufficiency do substantive work.

- **local** · [`Exclusion.uniform_realizer`](../PhilLib/Mind/Exclusion.lean#L84) · [Implies](Graph.html#PhilLib.Exclusion.uniform_realizer)
- **local** · [`Exclusion.uniform_strict`](../PhilLib/Mind/Exclusion.lean#L99) · [Strict](Graph.html#PhilLib.Exclusion.uniform_strict)

<a id="origin-phillibfolktheoryfixed_denotes"></a>

### Reference without reduction

[Scope and interpretation](Audit.md#phillibfolktheoryfixed_denotes)

**Earlier basis**  Compare fixed, the unconstrained theory and the theory with no admissible assignment.

**Passage**  [lewis-terms-1970](Bibliography.md#lewis-terms-1970) · [Work](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/lewis-theoretical-terms.pdf) · Pages 432–433, unrealized and multiply realized theories.

Lewis considers withholding denotation both when a theory has no realization and when it has several.

**Assessment**  At one term with two candidate referents, failed realization excludes reference and multiple realizations separate the converse. The fixed example additionally varies recognition by the successor vocabulary. It separates reference from reduction. Reduction conflicts with failure because it already requires a realizing assignment.

- **local** · [`FolkTheory.fixed_denotes`](../PhilLib/Mind/Elimination.lean#L71)
- **local** · [`FolkTheory.reduction_strict`](../PhilLib/Mind/Elimination.lean#L75) · [Strict](Graph.html#PhilLib.FolkTheory.reduction_strict)
- **adapted** · [`FolkTheory.failure_strict`](../PhilLib/Mind/Elimination.lean#L82) · [Strict](Graph.html#PhilLib.FolkTheory.failure_strict)
- **local** · [`FolkTheory.reduction_conflict`](../PhilLib/Mind/Elimination.lean#L92) · [Conflict](Graph.html#PhilLib.FolkTheory.reduction_conflict)

<a id="origin-phillibfolktheoryjoint_iff"></a>

### Unique realization of a theory

[Scope and interpretation](Audit.md#phillibfolktheoryjoint_iff)

**Earlier basis**  Pp. 432–433, multiple realizations and denotationlessness.

**Passage**  [lewis-terms-1970](Bibliography.md#lewis-terms-1970) · [Work](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/lewis-theoretical-terms.pdf) · How to Define Theoretical Terms, pp. 432–433, cases of zero, one and many realizations, PDF pp. 6–7.

**Assessment**  Lewis ties reference to a unique realization of the full vocabulary. Extracting a named component implements that policy. The comparisons with the alternative pointwise test require an available name or a singleton vocabulary to recover the full tuple.

- **adapted** · [`FolkTheory.joint_iff`](../PhilLib/Mind/JointReference.lean#L28) · [Equivalent](Graph.html#PhilLib.FolkTheory.joint_iff)
- **local** · [`FolkTheory.all_iff`](../PhilLib/Mind/JointReference.lean#L39) · [Equivalent](Graph.html#PhilLib.FolkTheory.all_iff)
- **local** · [`FolkTheory.single_iff`](../PhilLib/Mind/JointReference.lean#L63) · [Equivalent](Graph.html#PhilLib.FolkTheory.single_iff)

<a id="origin-phillibfolktheorypartial_gap"></a>

### One term fixed among two

[Scope and interpretation](Audit.md#phillibfolktheorypartial_gap)

**Earlier basis**  P. 433, rejection of denotation in the case of multiple realizations.

**Context only**  [lewis-terms-1970](Bibliography.md#lewis-terms-1970) · [Work](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/lewis-theoretical-terms.pdf) · How to Define Theoretical Terms, p. 433, multiply realized theories, PDF p. 7.

**Assessment**  A theory with two terms can fix one component under every realization while leaving the other open. The Boolean assignments and strict comparison measure the difference between Lewis’s joint criterion and the library’s componentwise alternative.

- **local** · [`FolkTheory.partial_gap`](../PhilLib/Mind/JointReference.lean#L49)
- **local** · [`FolkTheory.joint_strict`](../PhilLib/Mind/JointReference.lean#L55) · [Strict](Graph.html#PhilLib.FolkTheory.joint_strict)

<a id="origin-phillibfolktheoryrefers_iff"></a>

### Reference by descriptive agreement

[Scope and interpretation](Audit.md#phillibfolktheoryrefers_iff)

**Earlier basis**  Pp. 432–433, the verdict on a multiply realized theory.

**Passage**  [lewis-terms-1970](Bibliography.md#lewis-terms-1970) · [Work](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/lewis-theoretical-terms.pdf) · How to Define Theoretical Terms, pp. 432–433, PDF pp. 6–7, unique and multiple realizations.

**Assessment**  Agreement on an individual coordinate defines the rival test. Applying it to every name and using function extensionality recovers the whole-vocabulary uniqueness condition associated with Lewis. The nonempty vocabulary lets one extract an actual assignment.

- **local** · [`FolkTheory.refers_iff`](../PhilLib/Mind/Elimination.lean#L39) · [Equivalent](Graph.html#PhilLib.FolkTheory.refers_iff)
- **adapted** · [`FolkTheory.uniqueness`](../PhilLib/Mind/Elimination.lean#L51) · [Equivalent](Graph.html#PhilLib.FolkTheory.uniqueness)

<a id="origin-phillibmachinefunctional_strong"></a>

### From roles to individual supervenience

[Scope and interpretation](Audit.md#phillibmachinefunctional_strong)

**Earlier basis**  Congruence of the fixed labeling in Machine.functional_strong. Compare Supervenience.match_iff for varying labels.

**Passage**  [moyer-2008](Bibliography.md#moyer-2008) · [Work](https://www.uvm.edu/~mmmoyer/papers/WSG.pdf) · Section I, author PDF p. 3, weak and strong supervenience and their functional characterization.

Moyer distinguishes a common function from separate functions for each world. He questions whether the formal distinction persists under further constraints on properties.

**Assessment**  A fixed mental label map gives strong supervenience by substitution alone, regardless of functional role. Permitting unrelated world-label maps reconstructs the strict comparison at the level of logical form. This model includes no recombination constraint on intrinsic properties.

- **adapted** · [`Machine.functional_strong`](../PhilLib/Mind/Roles.lean#L111) · [Implies](Graph.html#PhilLib.Machine.functional_strong)
- **adapted** · [`Machine.strong_strict`](../PhilLib/Mind/Roles.lean#L118) · [Strict](Graph.html#PhilLib.Machine.strong_strict)

<a id="origin-phillibmachinetrace_role"></a>

### Role preservation and finite behavior

[Scope and interpretation](Audit.md#phillibmachinetrace_role)

**Context only**  [putnam-1967](Bibliography.md#putnam-1967) · [Work](https://web.stanford.edu/~paulsko/papers/PutnamNMS.pdf) · Reprint pp. 75–76, section II on machine tables and functional organization.

**Assessment**  Putnam’s machine proposal permits probabilistic transitions. The deterministic implementation here makes equal roles preserve all finite output traces by induction. Existence of labels on occupied roles is the factorization of the supplied mental classification.

- **local** · [`Machine.trace_role`](../PhilLib/Mind/Roles.lean#L34)
- **local** · [`Machine.labels_iff`](../PhilLib/Mind/Roles.lean#L65) · [Equivalent](Graph.html#PhilLib.Machine.labels_iff)

<a id="origin-phillibmachinetype_iff"></a>

### Substrates of the same functional state

[Scope and interpretation](Audit.md#phillibmachinetype_iff)

**Passage**  [putnam-1967](Bibliography.md#putnam-1967) · [Work](https://web.stanford.edu/~paulsko/papers/PutnamNMS.pdf) · Reprint pp. 76–77, section III on the range of organisms for a physical-chemical state.

**Assessment**  Putnam’s multiple-realization objection becomes an implication from different implementations of one role to a repeated mental label. Partition matching then fails at that grain. The exact matching criterion, independent substrate bit, conflict and strictness witnesses belong to the local latch model.

- **local** · [`Machine.type_iff`](../PhilLib/Mind/Roles.lean#L59) · [Equivalent](Graph.html#PhilLib.Machine.type_iff)
- **adapted** · [`Machine.many`](../PhilLib/Mind/Roles.lean#L72) · [Implies](Graph.html#PhilLib.Machine.many)
- **local** · [`Machine.latch_many`](../PhilLib/Mind/Roles.lean#L90)
- **local** · [`Machine.latch_conflict`](../PhilLib/Mind/Roles.lean#L95) · [Conflict](Graph.html#PhilLib.Machine.latch_conflict)
- **local** · [`Machine.latch_strict`](../PhilLib/Mind/Roles.lean#L103) · [Strict](Graph.html#PhilLib.Machine.latch_strict)

<a id="origin-phillibmaryknowledge_trilemma"></a>

### The disputed premise of the knowledge argument

[Scope and interpretation](Audit.md#phillibmaryknowledge_trilemma)

**Context only**  [jackson-1986](Bibliography.md#jackson-1986) · [Work](https://courses.grainger.illinois.edu/PHYS419/sp2021/Jackson1986_WhatMaryDidntKnow.pdf) · Jackson (1986), §II(i), pp. 293–294, formulation of the argument and challenge to premise (2′).

The relevant ignorance concerns facts about other people that already held in the room. A new fact about Mary’s own first experience does not by itself reveal such ignorance.

**Local basis**  Jackson (1986), §II(i), pp. 293–294, formulation of the argument and challenge to premise (2′).

**Assessment**  The restricted comparisons add a first exposure with no forgetting and all three skill gains. The converse counterexample and the three consistency witnesses depend on the finite fact vocabulary.

- **local** · [`Mary.knowledge_trilemma`](../PhilLib/Mind/Mary.lean#L163) · [Trilemma](Graph.html#PhilLib.Mary.knowledge_trilemma)
- **local** · [`Mary.prior_strict`](../PhilLib/Mind/Mary.lean#L151) · [Strict](Graph.html#PhilLib.Mary.prior_strict)

<a id="origin-phillibmarymissing_fact"></a>

### The time at which a fact obtains

[Scope and interpretation](Audit.md#phillibmarymissing_fact)

**Passage**  [jackson-1986](Bibliography.md#jackson-1986) · [Work](https://courses.grainger.illinois.edu/PHYS419/sp2021/Jackson1986_WhatMaryDidntKnow.pdf) · Jackson (1986), §I, pp. 292–293, third clarification, and §II(i), p. 293, claims (1′)–(3′).

The relevant ignorance concerns facts about other people that already held in the room. A new fact about Mary’s own first experience does not by itself reveal such ignorance.

**Assessment**  The generic argument uses the same fact across stages. It requires neither a skill change nor an assumption that experience alone delivers factual knowledge. The missing prior fact reconstructs the information argument with a designated prior set. The general exclusion of any previously unknown fact from that set under physicalism and completeness is a library corollary.

- **adapted** · [`Mary.missing_fact`](../PhilLib/Mind/Mary.lean#L63)
- **local** · [`Mary.missed_not_prior`](../PhilLib/Mind/Mary.lean#L70)
- **local** · [`Mary.only_new_events`](../PhilLib/Mind/Mary.lean#L75)

<a id="origin-phillibmarytomato_release"></a>

### Skills and factual knowledge on first seeing red

[Scope and interpretation](Audit.md#phillibmarytomato_release)

**Context only**  [jackson-1982](Bibliography.md#jackson-1982) · [Work](https://courses.physics.illinois.edu/phys419/sp2021/Jackson1982_EpiphenomenalQualia.pdf) · Jackson (1982), §I, p. 130, and Lewis (1988), 2004 reprint, pp. 98–102, on the three abilities and mixed gains.

[Further context · lewis-experience-1988](Bibliography.md#lewis-experience-1988)

Jackson gives Mary the physical information about color vision and asks whether her first experience of color reveals something missing from that information. Lewis describes remembering, imagining and recognizing experiences as abilities. He allows ordinary information to accompany these gains while disputing the need for a special kind of phenomenal information.

**Local basis**  Jackson (1982), §I, p. 130, and Lewis (1988), 2004 reprint, pp. 98–102, on the three abilities and mixed gains.

**Assessment**  The three facts and the choice to record the new event separately are library constructions. Neither the onset of these capacities nor their causal basis follows from the Lean rules.

- **local** · [`Mary.tomato_release`](../PhilLib/Mind/Mary.lean#L110)
- **local** · [`Mary.tomato_complete`](../PhilLib/Mind/Mary.lean#L118)
- **local** · [`Mary.tomato_prior`](../PhilLib/Mind/Mary.lean#L128)
- **local** · [`Mary.skills_only`](../PhilLib/Mind/Mary.lean#L138)

<a id="origin-phillibmindbodydual_failure"></a>

### Two ways to reject identity

[Scope and interpretation](Audit.md#phillibmindbodydual_failure)

**Context only**  [descartes-1641](Bibliography.md#descartes-1641) · [Work](https://www.earlymoderntexts.com/assets/pdfs/descartes1641.pdf) · Sixth Meditation, paragraph on clear conceptions of thinking self and extended body, Bennett version PDF p. 30.

**Assessment**  Descartes’ contrast between the thinking self and extended body motivates the categories. Primitive bearer classifications and the rule restricting physical properties to material bearers do the inferential work. Each biconditional separately demands a positive instance of the other side of the proposed duality.

- **local** · [`MindBody.dual_failure`](../PhilLib/Mind/Identity.lean#L53) · [Implies](Graph.html#PhilLib.MindBody.dual_failure)
- **local** · [`MindBody.substance_iff`](../PhilLib/Mind/Identity.lean#L59) · [Equivalent](Graph.html#PhilLib.MindBody.substance_iff)
- **local** · [`MindBody.property_iff`](../PhilLib/Mind/Identity.lean#L66) · [Equivalent](Graph.html#PhilLib.MindBody.property_iff)

<a id="origin-phillibmindbodydual_realization"></a>

### Which forms of dualism conflict with physicalist theses?

[Scope and interpretation](Audit.md#phillibmindbodydual_realization)

**Context only**  [chalmers-1995](Bibliography.md#chalmers-1995) · [Work](https://web.ics.purdue.edu/~drkelly/ChalmersHardProblem1995.pdf) · Linked PDF p. 11, naturalistic dualism and bridging principles.

**Assessment**  Chalmers’s psychophysical bridges motivate considering co-instantiation of different kinds. One shared bearer demonstrates compatibility with local sufficiency. The exclusion witnesses follow from the library’s type and subject classifications and give no derivation of substance dualism from naturalistic dualism.

- **local** · [`MindBody.dual_realization`](../PhilLib/Mind/Identity.lean#L168) · [Compatible](Graph.html#PhilLib.MindBody.dual_realization)
- **local** · [`MindBody.token_conflict`](../PhilLib/Mind/Identity.lean#L173) · [Conflict](Graph.html#PhilLib.MindBody.token_conflict)
- **local** · [`MindBody.type_conflict`](../PhilLib/Mind/Identity.lean#L180) · [Conflict](Graph.html#PhilLib.MindBody.type_conflict)

<a id="origin-phillibmindbodyidentity_realized"></a>

### Physical kinds as their own realizers

[Scope and interpretation](Audit.md#phillibmindbodyidentity_realized)

**Earlier basis**  Pp. 38–39, nomological sufficiency and realization relative to a species.

**Context only**  [kim-1989](Bibliography.md#kim-1989) · [Work](https://www.sfu.ca/~jillmc/Kim1989.pdf) · The Myth of Nonreductive Materialism, pp. 38–39, indexed scan on nomological sufficiency and structure-specific laws.

**Assessment**  Kim’s distinction motivates testing a weaker realization condition. The inventory permits a mental property to realize itself and makes the realizer share the bearer. The common and coincident models exploit the difference between an inventory entry and its extension to refute the converse.

- **local** · [`MindBody.identity_realized`](../PhilLib/Mind/Identity.lean#L73) · [Implies](Graph.html#PhilLib.MindBody.identity_realized)
- **local** · [`MindBody.realized_token`](../PhilLib/Mind/Identity.lean#L77) · [Implies](Graph.html#PhilLib.MindBody.realized_token)
- **local** · [`MindBody.common_identity`](../PhilLib/Mind/Identity.lean#L100)
- **local** · [`MindBody.coincident`](../PhilLib/Mind/Identity.lean#L105)
- **local** · [`MindBody.identity_strict`](../PhilLib/Mind/Identity.lean#L111) · [Strict](Graph.html#PhilLib.MindBody.identity_strict)

<a id="origin-phillibmindbodylaws_realize"></a>

### Disjunctions of sufficient realizers

[Scope and interpretation](Audit.md#phillibmindbodylaws_realize)

**Earlier basis**  Pp. 37–38, the disjunction proposal and the distinction between predicates and properties.

**Passage**  [kim-1989](Bibliography.md#kim-1989) · [Work](https://www.sfu.ca/~jillmc/Kim1989.pdf) · The Myth of Nonreductive Materialism, pp. 37–38, indexed PDF pp. 8–9, discussion of the disjunction move.

**Assessment**  Forgetting one direction of a law gives a sufficient condition. The converse constructs the union of suitable realizers within each class, adapting a move Kim discusses but sets aside. Closure under such unions assumes away the question whether they determine genuine physical properties.

- **local** · [`MindBody.laws_realize`](../PhilLib/Mind/RealizationLaws.lean#L29) · [Implies](Graph.html#PhilLib.MindBody.laws_realize)
- **adapted** · [`MindBody.disjunctive_iff`](../PhilLib/Mind/RealizationLaws.lean#L44) · [Equivalent](Graph.html#PhilLib.MindBody.disjunctive_iff)

<a id="origin-phillibmindbodylocal_strict"></a>

### Sufficiency after refinement

[Scope and interpretation](Audit.md#phillibmindbodylocal_strict)

**Earlier basis**  Compare the physical duplicates after separating their structure labels.

**Context only**  [kim-1989](Bibliography.md#kim-1989) · [Work](https://www.sfu.ca/~jillmc/Kim1989.pdf) · Original pp. 38–39, indexed chapter reprint p. 144, structure-relative laws.

Kim distinguishes physical states sufficient for a mental state from biconditionals relative to species or physical structure.

**Assessment**  PhilLib allows the partition to distinguish rows identical on all represented physical properties. The strictness witness exploits that freedom. A substantive account of physical structure would need to justify making this distinction.

- **local** · [`MindBody.local_strict`](../PhilLib/Mind/RealizationLaws.lean#L115) · [Strict](Graph.html#PhilLib.MindBody.local_strict)

<a id="origin-phillibmindbodysingle_iff"></a>

### Partitioning occurrences by structure

[Scope and interpretation](Audit.md#phillibmindbodysingle_iff)

**Earlier basis**  Pp. 38–39, psychophysical laws relative to a biological or physical structure type.

**Context only**  [kim-1989](Bibliography.md#kim-1989) · [Work](https://www.sfu.ca/~jillmc/Kim1989.pdf) · The Myth of Nonreductive Materialism, pp. 38–39, indexed PDF pp. 9–10, species-specific psychophysical biconditionals.

**Assessment**  Kim’s structure types are represented by a classification of bearers. A single class removes relativization and a refinement restricts the same laws to fewer cases. The last implication depends on the same-bearer convention for realization.

- **local** · [`MindBody.single_iff`](../PhilLib/Mind/RealizationLaws.lean#L61) · [Equivalent](Graph.html#PhilLib.MindBody.single_iff)
- **local** · [`MindBody.refine_laws`](../PhilLib/Mind/RealizationLaws.lean#L71) · [Implies](Graph.html#PhilLib.MindBody.refine_laws)
- **local** · [`MindBody.local_token`](../PhilLib/Mind/RealizationLaws.lean#L79) · [Implies](Graph.html#PhilLib.MindBody.local_token)

<a id="origin-phillibmindbodysplit_realized"></a>

### One law or many sufficient kinds

[Scope and interpretation](Audit.md#phillibmindbodysplit_realized)

**Earlier basis**  P. 38, contrast between sufficient physical states and species-specific biconditionals.

**Passage**  [kim-1989](Bibliography.md#kim-1989) · [Work](https://www.sfu.ca/~jillmc/Kim1989.pdf) · The Myth of Nonreductive Materialism, p. 38, indexed PDF p. 9, contrast between sufficient states and species-specific laws.

**Assessment**  Two chosen physical kinds provide the separate realization and failure-of-coverage computations. Their combination sharpens Kim’s distinction into a strict comparison within one class. The vocabulary lacks the physical disjunction that would remove this counterexample.

- **local** · [`MindBody.split_realized`](../PhilLib/Mind/RealizationLaws.lean#L95)
- **local** · [`MindBody.no_uniform`](../PhilLib/Mind/RealizationLaws.lean#L99)
- **adapted** · [`MindBody.law_strict`](../PhilLib/Mind/RealizationLaws.lean#L106) · [Strict](Graph.html#PhilLib.MindBody.law_strict)

<a id="origin-phillibmindbodytransfer"></a>

### Realization and duplication

[Scope and interpretation](Audit.md#phillibmindbodytransfer)

**Earlier basis**  Realized, physicalProfile and mentalProfile. The duplicates model has a shared physical kind and only one mental subject.

**Context only**  [kim-1989](Bibliography.md#kim-1989) · [Work](https://www.sfu.ca/~jillmc/Kim1989.pdf) · Original pp. 38–39, indexed chapter reprint p. 144, sufficient physical realizers.

Kim’s multiple realization discussion allows different physical states to suffice for a given mental state.

**Assessment**  Inclusion of physical profiles transfers a sufficient property and hence the realized instance, yielding determination at equal profiles. The duplicate example fixes a physical profile and changes mental classification. It makes realization strictly stronger than merely requiring material bearers. The inventory supplies the relevant range of cases.

- **local** · [`MindBody.transfer`](../PhilLib/Mind/Identity.lean#L131)
- **local** · [`MindBody.realization_determines`](../PhilLib/Mind/Identity.lean#L140) · [Implies](Graph.html#PhilLib.MindBody.realization_determines)
- **local** · [`MindBody.duplicate_gap`](../PhilLib/Mind/Identity.lean#L150)
- **local** · [`MindBody.realized_strict`](../PhilLib/Mind/Identity.lean#L162) · [Strict](Graph.html#PhilLib.MindBody.realized_strict)

<a id="origin-phillibsupervenienceprofileindividual_strict_invariant"></a>

### Strict implications for label-based tests

[Scope and interpretation](Audit.md#phillibsupervenienceprofileindividual_strict_invariant)

**Earlier basis**  Profile.individual, Profile.invariant and Profile.joint with the unmatched and shifted countermodels.

**Context only**  [shagrir-2002](Bibliography.md#shagrir-2002) · [Work](https://doi.org/10.1023/A:1016224703009) · [Reading copy](https://openscholar.huji.ac.il/sites/default/files/oronshagrir/files/global_supervenience_coincident_entities_and_anti-individualism.pdf) · §§2–3, author PDF pp. 14–15 and 20, definitions and scenario (II).

Shagrir distinguishes one common isomorphism from preservation under every base isomorphism. For the latter even a permutation of twins within a single world must preserve their target properties.

**Assessment**  On these unary Boolean profiles individual agreement covers every matched pair. Swaps and identity matches then yield within-world agreement and fixed-label agreement. Neither step reverses, by unmatched distributions and shifted labels respectively. Their composite is strict too. The conjunction in the last two comparisons is not Shagrir’s intermediate condition.

- **local** · [`Supervenience.Profile.individual_strict_invariant`](../PhilLib/Mind/Global.lean#L172) · [Strict](Graph.html#PhilLib.Supervenience.Profile.individual_strict_invariant)
- **local** · [`Supervenience.Profile.invariant_strict_joint`](../PhilLib/Mind/Global.lean#L177) · [Strict](Graph.html#PhilLib.Supervenience.Profile.invariant_strict_joint)
- **local** · [`Supervenience.Profile.individual_strict_joint`](../PhilLib/Mind/Global.lean#L182) · [Strict](Graph.html#PhilLib.Supervenience.Profile.individual_strict_joint)

<a id="origin-phillibsupervenienceprofileinvariant_strict_shared"></a>

### One matching or two

[Scope and interpretation](Audit.md#phillibsupervenienceprofileinvariant_strict_shared)

**Earlier basis**  Sections 1–3, the quantifiers on the isomorphisms for the three global theses.

**Passage**  [shagrir-2002](Bibliography.md#shagrir-2002) · [Work](https://doi.org/10.1023/A:1016224703009) · [Reading copy](https://openscholar.huji.ac.il/sites/default/files/oronshagrir/files/global_supervenience_coincident_entities_and_anti-individualism.pdf) · Author manuscript §§1–3, scenarios (II) and (III), especially pp. 14–15 and 20 on the rival matchings.

**Assessment**  Shagrir uses a swap of local duplicates and a case in which the only physical match fails mentally. Both strict comparisons reconstruct those patterns with two Boolean indices, unary profiles and explicit realizations of the stronger tests. They establish strictness on this model class.

- **adapted** · [`Supervenience.Profile.invariant_strict_shared`](../PhilLib/Mind/Global.lean#L186) · [Strict](Graph.html#PhilLib.Supervenience.Profile.invariant_strict_shared)
- **adapted** · [`Supervenience.Profile.shared_strict_separate`](../PhilLib/Mind/Global.lean#L195) · [Strict](Graph.html#PhilLib.Supervenience.Profile.shared_strict_separate)

<a id="origin-phillibsupervenienceprofileweak_global_independent"></a>

### Changing labels and distributions

[Scope and interpretation](Audit.md#phillibsupervenienceprofileweak_global_independent)

**Earlier basis**  Profile.weak_global_independent, Profile.unmatched and Profile.shifted on the two-by-two Boolean profiles.

**Passage**  [shagrir-2002](Bibliography.md#shagrir-2002) · [Work](https://doi.org/10.1023/A:1016224703009) · [Reading copy](https://openscholar.huji.ac.il/sites/default/files/oronshagrir/files/global_supervenience_coincident_entities_and_anti-individualism.pdf) · §1, scenario (III), author PDF pp. 5–6, and §2, p. 15.

Shagrir gives two worlds with one positive instance of each predicate apiece. The predicates coincide in one world and diverge in the other, so separate matches exist but no single match preserves both.

**Assessment**  The shifted witness relabels scenario (III) to hold the mental labels fixed while swapping the physical ones. Its comparison tests a different conjunction. The unmatched witness instead blocks any physical bijection across worlds despite a repeated value. Varying mental labels over a constant base realizes all four combinations of within-world and fixed-label agreement, independently of the separate-match test.

- **local** · [`Supervenience.Profile.weak_global_independent`](../PhilLib/Mind/Global.lean#L115) · [Independent](Graph.html#PhilLib.Supervenience.Profile.weak_global_independent)
- **local** · [`Supervenience.Profile.unmatched`](../PhilLib/Mind/Global.lean#L136) · [Separates](Graph.html#PhilLib.Supervenience.Profile.unmatched)
- **adapted** · [`Supervenience.Profile.shifted`](../PhilLib/Mind/Global.lean#L154) · [Separates](Graph.html#PhilLib.Supervenience.Profile.shifted)

<a id="origin-phillibsupervenienceclassify_weak"></a>

### Functions local to worlds

[Scope and interpretation](Audit.md#phillibsupervenienceclassify_weak)

**Earlier basis**  Manuscript page 3, definitions of weak and strong supervenience and the functional presentation.

**Passage**  [moyer-2008](Bibliography.md#moyer-2008) · [Work](https://www.uvm.edu/~mmmoyer/papers/WSG.pdf) · Manuscript p. 3, §I, characterization by a function for each world versus one common function.

**Assessment**  The within-world implication realizes Moyer’s functional reading by composing profiles with world-specific labels. The exact test for cross-world agreement is a library result. It compares labels only where the two worlds actually realize the same input.

- **adapted** · [`Supervenience.classify_weak`](../PhilLib/Mind/WorldLabels.lean#L23)
- **local** · [`Supervenience.match_iff`](../PhilLib/Mind/WorldLabels.lean#L32) · [Equivalent](Graph.html#PhilLib.Supervenience.match_iff)

<a id="origin-phillibsuperveniencecollapse_iff"></a>

### Uniform transfer from weak to strong

[Scope and interpretation](Audit.md#phillibsuperveniencecollapse_iff)

**Earlier basis**  Use labels coding the world and a separate two-world witness.

**Context only**  [moyer-2008](Bibliography.md#moyer-2008) · [Work](https://www.uvm.edu/~mmmoyer/papers/WSG.pdf) · Introduction and §I, author PDF pp. 2–3.

Moyer contrasts a function available separately at each world with a single cross-world function and investigates a collapse for a restricted class of properties.

**Assessment**  PhilLib quantifies over every Boolean assignment. Coding the world into the verdict refutes transfer exactly when a profile recurs across distinct worlds. The strict comparison uses a shared first bit in two worlds. Such arbitrary verdicts need not be admissible under the restrictions motivating Moyer’s collapse.

- **local** · [`Supervenience.collapse_iff`](../PhilLib/Mind/WorldLabels.lean#L45) · [Equivalent](Graph.html#PhilLib.Supervenience.collapse_iff)
- **local** · [`Supervenience.strong_strict`](../PhilLib/Mind/WorldLabels.lean#L71) · [Strict](Graph.html#PhilLib.Supervenience.strong_strict)

<a id="origin-phillibsupervenienceintermediate_of_isomorphic"></a>

### From individual to global constraints

[Scope and interpretation](Audit.md#phillibsupervenienceintermediate_of_isomorphic)

**Earlier basis**  Sections 1–3, weak, intermediate and strong global supervenience.

**Passage**  [shagrir-2002](Bibliography.md#shagrir-2002) · [Work](https://doi.org/10.1023/A:1016224703009) · [Reading copy](https://openscholar.huji.ac.il/sites/default/files/oronshagrir/files/global_supervenience_coincident_entities_and_anti-individualism.pdf) · Author manuscript §§2–3, pp. 14–15 and 20–21, shared versus universal matching and local twins.

**Assessment**  The first two implications transfer Shagrir’s hierarchy to unary profiles on a common domain. The final within-world argument uses his swap pattern, which requires the swap to preserve all admitted physical structure. Applying individual determination pointwise and specializing to the identity permutation give the other two library consequences.

- **adapted** · [`Supervenience.intermediate_of_isomorphic`](../PhilLib/Mind/Global.lean#L44)
- **adapted** · [`Supervenience.weakGlobal_of_intermediate`](../PhilLib/Mind/Global.lean#L50)
- **local** · [`Supervenience.isomorphic_of_strong`](../PhilLib/Mind/Global.lean#L57)
- **local** · [`Supervenience.global_of_isomorphic`](../PhilLib/Mind/Global.lean#L62)
- **adapted** · [`Supervenience.weak_of_isomorphic`](../PhilLib/Mind/Global.lean#L67)

<a id="origin-phillibsuperveniencevariable_labels"></a>

### Role consistency and cross-world labels

[Scope and interpretation](Audit.md#phillibsuperveniencevariable_labels)

**Earlier basis**  Retain the role in each world and flip its label in the second world.

**Local basis**  Machine.latch, Supervenience.classify and variable_labels.

**Assessment**  Cross-world agreement implies local consistency by taking the same world twice. Flipping the label of each role at one world preserves local consistency but defeats the converse even with identical transitions. This tests world-indexed assignments and allows the role-to-label rule itself to vary.

- **local** · [`Supervenience.variable_labels`](../PhilLib/Mind/WorldLabels.lean#L59) · [Strict](Graph.html#PhilLib.Supervenience.variable_labels)

<a id="origin-phillibsupervenienceweak_of_strong"></a>

### Weak and strong supervenience

[Scope and interpretation](Audit.md#phillibsupervenienceweak_of_strong)

**Earlier basis**  Manuscript p. 3, weak and strong definitions and the contrast between local and common functions.

**Passage**  [moyer-2008](Bibliography.md#moyer-2008) · [Work](https://www.uvm.edu/~mmmoyer/papers/WSG.pdf) · Manuscript §I, pp. 3–5, the implication quoted from Kim and the two-world objection before recombination.

**Assessment**  Moyer reports the strong-to-weak implication from Kim. The finite flip reconstructs the objection to the converse that Moyer examines critically, without imposing recombination. Requiring each physical value to identify its world supplies an independent bridge in Lean.

- **attested** · [`Supervenience.weak_of_strong`](../PhilLib/Mind/Supervenience.lean#L22)
- **local** · [`Supervenience.strong_of_weak`](../PhilLib/Mind/Supervenience.lean#L27)
- **adapted** · [`Supervenience.weak_not_strong`](../PhilLib/Mind/Supervenience.lean#L38)

<a id="origins-philosophyofmathematics"></a>

## PhilosophyOfMathematics

[One criterion or two operators](Derivations.md#origin-phillibabstractioncriterion_conflict) · [Translating abstractions](Derivations.md#origin-phillibabstractiondetermines_iff) · [Quotient numbers](Derivations.md#origin-phillibabstractionequinumerous_equivalence) · [Coextension and number](Derivations.md#origin-phillibabstractionextensional_model) · [Diagonal obstruction](Derivations.md#origin-phillibabstractionno_basiclawv) · [Two metatheoretic criteria](Derivations.md#origin-phillibformalgameexplosion_iff) · [A signed formal game](Derivations.md#origin-phillibformalgameplay_sound) · [Uniqueness of the next number](Derivations.md#origin-phillibfregestepextend_inverse) · [Predecessors and nonzero number](Derivations.md#origin-phillibfregestepremove) · [Limits of the domain](Derivations.md#origin-phillibfregesteproom_iff) · [Contact versus explanatory success](Derivations.md#origin-phillibmathaccessaccess_independent) · [A causal objection](Derivations.md#origin-phillibmathaccessobstruction) · [The explanatory objection](Derivations.md#origin-phillibmathaccessreliable_iff) · [Objects and access](Derivations.md#origin-phillibmathaccesssample_iff) · [Generated positions](Derivations.md#origin-phillibpositionsinduction_iff) · [Presentation versus position](Derivations.md#origin-phillibpositionsinvariant_iff) · [Canonical isomorphism](Derivations.md#origin-phillibpositionsterms) · [Two failures of witness extraction](Derivations.md#origin-phillibwitnessesextract_iff) · [Evidence for existence](Derivations.md#origin-phillibwitnessesnone_iff)

<a id="origin-phillibabstractioncriterion_conflict"></a>

### One criterion or two operators

[Scope and interpretation](Audit.md#phillibabstractioncriterion_conflict)

**Earlier basis**  strict_criteria applied to criterion_conflict and no_basicLawV applied to same_domain_impossible.

**Passage**  [walsh-2014](Bibliography.md#walsh-2014) · [Work](https://arxiv.org/pdf/1407.0436) · Proposition 4, preprint pp. 5–6, Russell construction.

Walsh derives inconsistency of Basic Law V with unrestricted comprehension by constructing the diagonal concept.

**Assessment**  Returning every concept’s extension to the original domain makes the diagonal available. The separate conflict is between two exact specifications of one relation. Two distinct individuals provide equinumerous singletons with different extensions. This does not prohibit two operators with different codomains.

- **local** · [`Abstraction.criterion_conflict`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L76) · [Conflict](Graph.html#PhilLib.Abstraction.criterion_conflict)
- **adapted** · [`Abstraction.same_domain_impossible`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L85)

<a id="origin-phillibabstractiondetermines_iff"></a>

### Translating abstractions

[Scope and interpretation](Audit.md#phillibabstractiondetermines_iff)

**Earlier basis**  Abstracts and Determines in determines_iff and same_criterion, then quotient lifting in translate_numbers.

**Passage**  [walsh-ebels-duggan-2015](Bibliography.md#walsh-ebels-duggan-2015) · [Work](https://arxiv.org/pdf/1409.3483) · Section 3, equations (3.4)–(3.6) and Proposition 3.2.

For two abstraction operators on the same concepts the natural bijection pairs their respective outputs, with equality of the first outputs equivalent to equality of the second.

**Assessment**  Mutual determination is the equality test in (3.5). Lean additionally compares two different criteria by one-way refinement. Translating quotient numbers specializes the range map to equinumerosity and only claims injectivity into the chosen codomain. The equality equivalence allows distinct codomains here. It makes no claim of relative categoricity.

- **local** · [`Abstraction.determines_iff`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L34)
- **attested** · [`Abstraction.same_criterion`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L41)
- **adapted** · [`Abstraction.translate_numbers`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L47)

<a id="origin-phillibabstractionequinumerous_equivalence"></a>

### Quotient numbers

[Scope and interpretation](Audit.md#phillibabstractionequinumerous_equivalence)

**Earlier basis**  The Foundations of Arithmetic, §§63 and 68–69, one-to-one correlation and the definition of number.

**Passage**  [frege-1884](Bibliography.md#frege-1884) · [Work](https://www.gutenberg.org/files/48312/48312-h/48312-h.htm) · Die Grundlagen der Arithmetik (1884), §§68–75. The Reader selections give §§68–69 and summarize the subsequent argument. The zero criterion is explicit in §75 of the German original.

[Further context · frege-reader-1997](Bibliography.md#frege-reader-1997)

**Assessment**  Frege composes one-to-one correlations to justify equality of numbers. The quotient packages the equivalence laws and implements numerical abstraction with a separate result type. The arbitrary singleton test is a library consequence. Section 75 states both directions of the zero criterion.

- **adapted** · [`Abstraction.equinumerous_equivalence`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L21)
- **adapted** · [`Abstraction.hume`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L45)
- **local** · [`Abstraction.singleton`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L49)
- **attested** · [`Abstraction.zero_iff`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L56)

<a id="origin-phillibabstractionextensional_model"></a>

### Coextension and number

[Scope and interpretation](Audit.md#phillibabstractionextensional_model)

**Earlier basis**  Sections 9–10, especially p. 16, identification of value-ranges in the modernized transcription.

**Context only**  [frege-1893](Bibliography.md#frege-1893) · [Work](https://www.korpora.org/Frege/PDF/gga1_o_corr.pdf) · Grundgesetze I, §§9–10, especially printed p. 16, modernized transcription of the discussion of value-ranges.

**Assessment**  Pointwise agreement provides the criterion. Interpreting the codomain as predicates makes the identity map available and avoids the same-domain paradox. Matching an object to itself gives equinumerosity, while two different singleton extensions defeat its converse.

- **local** · [`Abstraction.extensional_model`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L58)
- **local** · [`Abstraction.coextension_refines`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L62)
- **local** · [`Abstraction.strict_criteria`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L66) · [Strict](Graph.html#PhilLib.Abstraction.strict_criteria)

<a id="origin-phillibabstractionno_basiclawv"></a>

### Diagonal obstruction

[Scope and interpretation](Audit.md#phillibabstractionno_basiclawv)

**Earlier basis**  Letter to Russell, 22 June 1902, discussion of Grundgesetze §20 and the failure of Law V.

**Passage**  [frege-reader-1997](Bibliography.md#frege-reader-1997) · [Work](https://www.wiley.com/en-us/shop/general-philosophy/the-frege-reader-p-9780631194453) · Frege to Russell, 22 June 1902, reference to Grundgesetze §20, p. 36. Checked against the opening of the indexed Woodward translation.

**Assessment**  The letter concedes the failure of Rule V. The diagonal argument here uses the implication from equal values to coextension and full predicate formation. Its quantified conclusion rules out every such operator into the very domain being classified.

- **adapted** · [`Abstraction.no_basicLawV`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L71)

<a id="origin-phillibformalgameexplosion_iff"></a>

### Two metatheoretic criteria

[Scope and interpretation](Audit.md#phillibformalgameexplosion_iff)

**Earlier basis**  Use the library semantics for consequences and countermodels at the designated token.

**Local basis**  FormalGame.Consistent, Nontrivial and Explosive with Semantics.Sound and Consequence.

**Assessment**  Explosion turns a single derivation into triviality, and the reverse characterization uses classical contradiction. A satisfying model excludes the false token by soundness. Consistency suffices for a model uniformly exactly when semantic refutations at this token are derivable. This weak completeness test concerns no particular calculus.

- **local** · [`FormalGame.explosion_iff`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L28) · [Equivalent](Graph.html#PhilLib.FormalGame.explosion_iff)
- **local** · [`FormalGame.model_consistent`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L40) · [Implies](Graph.html#PhilLib.FormalGame.model_consistent)
- **local** · [`FormalGame.refutation_iff`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L47) · [Equivalent](Graph.html#PhilLib.FormalGame.refutation_iff)

<a id="origin-phillibformalgameplay_sound"></a>

### A signed formal game

[Scope and interpretation](Audit.md#phillibformalgameplay_sound)

**Context only**  [hilbert-1926](Bibliography.md#hilbert-1926) · [Work](https://lawrencecpaulson.github.io/papers/on-the-infinite.pdf) · English translation p. 199, consistency test after group V of the axioms.

**Assessment**  Hilbert tests whether a derivation reaches a contradiction. Here the alphabet, copying, clash and explosion rules determine the entire game. Its valuation construction, soundness and the two strictness witnesses depend on exactly those rules and the selected interpretation.

- **local** · [`FormalGame.play_sound`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L78)
- **local** · [`FormalGame.play_iff`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L87) · [Equivalent](Graph.html#PhilLib.FormalGame.play_iff)
- **local** · [`FormalGame.intended_strict`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L103) · [Strict](Graph.html#PhilLib.FormalGame.intended_strict)
- **local** · [`FormalGame.rules_strict`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L115) · [Strict](Graph.html#PhilLib.FormalGame.rules_strict)

<a id="origin-phillibfregestepextend_inverse"></a>

### Uniqueness of the next number

[Scope and interpretation](Audit.md#phillibfregestepextend_inverse)

**Earlier basis**  Use the quotient equivalence, extending both directions of a bijection by a fresh pair.

**Passage**  [frege-1884](Bibliography.md#frege-1884) · [Work](https://www.gutenberg.org/files/48312/48312-h/48312-h.htm) · Grundlagen §§76–78, especially §78 items 1, 4 and 5.

Frege defines the immediate successor by removing one instance. He identifies one as the successor of zero and requires uniqueness in each direction of the successor relation.

**Assessment**  The functional theorem establishes the successor direction of §78(5). The extension of inverse maps and restoration of deleted points supply the local proof. The singleton step and the equivalence for one use arbitrary domain representatives in place of Frege’s concept of identity with zero. Existence of successors at all numbers remains separate.

- **local** · [`FregeStep.extend_inverse`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L55)
- **local** · [`FregeStep.restore`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L74)
- **attested** · [`FregeStep.functional`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L80)
- **adapted** · [`FregeStep.singleton_step`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L86)
- **adapted** · [`FregeStep.one_iff`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L90) · [Equivalent](Graph.html#PhilLib.FregeStep.one_iff)

<a id="origin-phillibfregestepremove"></a>

### Predecessors and nonzero number

[Scope and interpretation](Audit.md#phillibfregestepremove)

**Earlier basis**  Sections 76–77, immediate succession by deletion and the successor of zero.

**Passage**  [frege-1884](Bibliography.md#frege-1884) · [Work](https://www.gutenberg.org/files/48312/48312-h/48312-h.htm) · Die Grundlagen der Arithmetik, §§75–77, especially the deletion clause of §76.

**Assessment**  Deletion of a member instantiates Frege’s definition of immediate succession with a concept representative. The converse test on quotient classes uses the zero criterion and need not restrict the carrier to finite numbers, so it cannot identify the natural sequence on its own.

- **adapted** · [`FregeStep.remove`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L27)
- **local** · [`FregeStep.nonzero_iff`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L32) · [Equivalent](Graph.html#PhilLib.FregeStep.nonzero_iff)

<a id="origin-phillibfregesteproom_iff"></a>

### Limits of the domain

[Scope and interpretation](Audit.md#phillibfregesteproom_iff)

**Earlier basis**  Adjoin a point to a proper representative and use the singleton domain as a boundary case.

**Context only**  [frege-1884](Bibliography.md#frege-1884) · [Work](https://www.gutenberg.org/files/48312/48312-h/48312-h.htm) · Grundlagen §78, caution after item 5, and §§79–83 on the existence argument.

Frege explicitly separates uniqueness from existence and uses the initial segment ending with a given number in the argument for a further number.

**Assessment**  For concepts on a fixed domain PhilLib instead characterizes the possibility of adjoining a point to some representative. A one-element domain then stops at one. Frege’s initial segment cannot automatically be represented in the arbitrary domain of the quotient construction.

- **local** · [`FregeStep.room_iff`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L96) · [Equivalent](Graph.html#PhilLib.FregeStep.room_iff)
- **local** · [`FregeStep.saturated`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L112)

<a id="origin-phillibmathaccessaccess_independent"></a>

### Contact versus explanatory success

[Scope and interpretation](Audit.md#phillibmathaccessaccess_independent)

**Earlier basis**  Keep the accepted pair and vary the two epistemic assessments.

**Context only**  [baras-2016](Bibliography.md#baras-2016) · [Work](https://danbaras.com/wp-content/uploads/2020/07/Reliability-Explainable-published-version.pdf) · Page 1 of the linked article, abstract and statement of the Benacerraf–Field challenge.

Baras asks for an explanation of the reliability of beliefs about mind-independent noncausal facts and defends the possibility of explaining it.

**Assessment**  The four cases change de re access and explanatory success independently while fixing ontology and judgments. This proves logical independence for unconstrained inputs. It supplies neither an explanation of reliability nor a counterexample to a specific explanatory proposal.

- **local** · [`MathAccess.access_independent`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L72) · [Independent](Graph.html#PhilLib.MathAccess.access_independent)

<a id="origin-phillibmathaccessobstruction"></a>

### A causal objection

[Scope and interpretation](Audit.md#phillibmathaccessobstruction)

**Earlier basis**  P. 671, causal connection to the referents of a mathematical statement.

**Passage**  [benacerraf-1973](Bibliography.md#benacerraf-1973) · [Work](https://www.thatmarcusfamily.org/philosophy/Course_Websites/Math_S08/Readings/Benacerraf.pdf) · Mathematical Truth, p. 671, causal requirement on knowing that a sentence is true, indexed PDF p. 12.

**Assessment**  The access problem changes from causal connection with the referents of a sentence to direct contact with a known object. Causal isolation then suffices for the obstruction. The trilemma and the mixed-domain conflict add separate realizations and isolate abstractness from mind independence.

- **adapted** · [`MathAccess.obstruction`](../PhilLib/PhilosophyOfMathematics/Access.lean#L73)
- **adapted** · [`MathAccess.access_trilemma`](../PhilLib/PhilosophyOfMathematics/Access.lean#L79) · [Trilemma](Graph.html#PhilLib.MathAccess.access_trilemma)
- **adapted** · [`MathAccess.contact_conflict`](../PhilLib/PhilosophyOfMathematics/Access.lean#L86) · [Conflict](Graph.html#PhilLib.MathAccess.contact_conflict)

<a id="origin-phillibmathaccessreliable_iff"></a>

### The explanatory objection

[Scope and interpretation](Audit.md#phillibmathaccessreliable_iff)

**Earlier basis**  Online edition, abstract and §1, pp. 1–2, the epistemic principle and the proposed response.

**Passage**  [baras-2016](Bibliography.md#baras-2016) · [Work](https://danbaras.com/wp-content/uploads/2020/07/Reliability-Explainable-published-version.pdf) · Our Reliability is in Principle Explainable, abstract and §1, opening two pages of the online edition.

**Assessment**  The error-coverage criterion expresses the library’s chosen tolerance policy. The other results reconstruct the challenge reported by Baras, strengthening a reason for doubt into a necessary condition on justification and adding separate witnesses. Baras himself argues that explanation is possible.

- **local** · [`MathAccess.reliable_iff`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L34) · [Equivalent](Graph.html#PhilLib.MathAccess.reliable_iff)
- **adapted** · [`MathAccess.undercut`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L47) · [Implies](Graph.html#PhilLib.MathAccess.undercut)
- **adapted** · [`MathAccess.explanatory_trilemma`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L59) · [Trilemma](Graph.html#PhilLib.MathAccess.explanatory_trilemma)

<a id="origin-phillibmathaccesssample_iff"></a>

### Objects and access

[Scope and interpretation](Audit.md#phillibmathaccesssample_iff)

**Earlier basis**  Section on mind-independent existence, opening characterization of mathematical Platonism.

**Context only**  [piazza-2009](Bibliography.md#piazza-2009) · [Work](https://www.academia.edu/37831436/Platonism_and_mind_independent_existence) · Platonism, and Mind-Independent Existence, discussion of MD3 and the mathematical Platonist, pp. 170–171 in the indexed copy.

**Assessment**  Piazza investigates what the independence of numbers amounts to. Lean treats it as a variable judgment alongside abstraction and knowledge. The sample calculation, strictness over mere existence and four-way test exploit freedom to assign those judgments separately.

- **local** · [`MathAccess.sample_iff`](../PhilLib/PhilosophyOfMathematics/Access.lean#L54)
- **local** · [`MathAccess.realism_strict`](../PhilLib/PhilosophyOfMathematics/Access.lean#L58) · [Strict](Graph.html#PhilLib.MathAccess.realism_strict)
- **local** · [`MathAccess.independent`](../PhilLib/PhilosophyOfMathematics/Access.lean#L65) · [Independent](Graph.html#PhilLib.MathAccess.independent)

<a id="origin-phillibpositionsinduction_iff"></a>

### Generated positions

[Scope and interpretation](Audit.md#phillibpositionsinduction_iff)

**Earlier basis**  The Nature and Meaning of Numbers, §§71 and 80 on simply infinite systems and induction.

**Passage**  [dedekind-1888](Bibliography.md#dedekind-1888) · [Work](https://sgslogic.net/t20/courses/math140/dedekind-book.pdf) · English translation, §§71, 80 and 132, including the injection argument on printed p. 46.

**Assessment**  Induction is recast as full generation from a distinguished base. The iteration-count argument adapts Dedekind’s injectivity reasoning to external natural indices without assuming generation. Locating and recounting coordinates are the library’s checks on the selected inverse.

- **adapted** · [`Positions.induction_iff`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L35) · [Equivalent](Graph.html#PhilLib.Positions.induction_iff)
- **adapted** · [`Positions.distinct`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L47)
- **local** · [`Positions.located`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L65)
- **local** · [`Positions.counted`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L69)

<a id="origin-phillibpositionsinvariant_iff"></a>

### Presentation versus position

[Scope and interpretation](Audit.md#phillibpositionsinvariant_iff)

**Earlier basis**  English translation §§73 and 132, abstraction and similarity of simply infinite systems.

**Context only**  [dedekind-1888](Bibliography.md#dedekind-1888) · [Work](https://sgslogic.net/t20/courses/math140/dedekind-book.pdf) · English translation, §§73, 132 and 134, abstraction from elements and similarity of presentations.

**Assessment**  Dedekind motivates comparing corresponding positions. Valuation agreement under every structure-preserving map becomes pointwise agreement on numeral terms. Tagged implementations separate literal equality from agreement in position, without deciding the ontology of numbers.

- **local** · [`Positions.invariant_iff`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L112) · [Equivalent](Graph.html#PhilLib.Positions.invariant_iff)
- **local** · [`Positions.codes_strict`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L132) · [Strict](Graph.html#PhilLib.Positions.codes_strict)

<a id="origin-phillibpositionsterms"></a>

### Canonical isomorphism

[Scope and interpretation](Audit.md#phillibpositionsterms)

**Earlier basis**  The Nature and Meaning of Numbers, §132, similarity of simply infinite systems.

**Passage**  [dedekind-1888](Bibliography.md#dedekind-1888) · [Work](https://sgslogic.net/t20/courses/math140/dedekind-book.pdf) · English translation, §§126 and 132, recursion and similarity of simply infinite systems, PDF pp. 48 and 51–52.

**Assessment**  Preservation of iterates checks the coordinate definition of transport. Invertibility realizes Dedekind’s similarity argument, and uniqueness combines generation with the recursion principle for maps preserving both chosen operations. Full generation is stronger than a first-order induction scheme.

- **local** · [`Positions.terms`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L81)
- **adapted** · [`Positions.inverse`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L87)
- **adapted** · [`Positions.categorical`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L92) · [Equivalent](Graph.html#PhilLib.Positions.categorical)

<a id="origin-phillibwitnessesextract_iff"></a>

### Two failures of witness extraction

[Scope and interpretation](Audit.md#phillibwitnessesextract_iff)

**Earlier basis**  Use the singleton family of excluded-middle instances, the four-node chain and the fork.

**Local basis**  Witnesses.Extract, Present, Named and Irrefutable over IPC.chain and IPC.fork.

**Assessment**  A singleton family of excluded-middle instances turns unrestricted extraction into frame validity of excluded middle. Conversely that validity removes delay. The chain separates a named irrefutable candidate from present verification, while the fork prevents any one name from working across all alternatives despite irrefutable existence. These are semantic tests on persistent valuations.

- **local** · [`Witnesses.extract_iff`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L74) · [Equivalent](Graph.html#PhilLib.Witnesses.extract_iff)
- **local** · [`Witnesses.delay_strict`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L89) · [Strict](Graph.html#PhilLib.Witnesses.delay_strict)
- **local** · [`Witnesses.branch_strict`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L103) · [Strict](Graph.html#PhilLib.Witnesses.branch_strict)

<a id="origin-phillibwitnessesnone_iff"></a>

### Evidence for existence

[Scope and interpretation](Audit.md#phillibwitnessesnone_iff)

**Earlier basis**  Pp. 95–96, local existence, persistence of domains and clauses (e)–(f).

**Passage**  [kripke-1965](Bibliography.md#kripke-1965) · [Work](https://www.princeton.edu/~hhalvors/restricted/kripke_intuitionism.pdf) · Semantical Analysis of Intuitionistic Logic I, pp. 95–96, clauses (e)–(f), indexed PDF pp. 4–5.

**Assessment**  The no-witness criterion specializes Kripke’s forcing clauses to a constant family of candidates. The density equivalence uses classical reasoning about extensions. The two implications involving a fixed candidate retain its availability throughout, which is stronger than availability of some witness at a later stage.

- **adapted** · [`Witnesses.none_iff`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L36) · [Equivalent](Graph.html#PhilLib.Witnesses.none_iff)
- **local** · [`Witnesses.dense`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L43) · [Equivalent](Graph.html#PhilLib.Witnesses.dense)
- **local** · [`Witnesses.present_named`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L56) · [Implies](Graph.html#PhilLib.Witnesses.present_named)
- **local** · [`Witnesses.named_irrefutable`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L62) · [Implies](Graph.html#PhilLib.Witnesses.named_irrefutable)

<a id="origins-politics"></a>

## Politics

[Agreement on political terms](Derivations.md#origin-phillibciviccommon_strict) · [Constitutions and social rankings](Derivations.md#origin-phillibcivicdecisive_independent) · [Adequate equal liberty](Derivations.md#origin-phillibcivicscheme_iff) · [Equality of what](Derivations.md#origin-phillibfairnesscurrency_iff) · [Priority constraints](Derivations.md#origin-phillibfairnesseligible_iff) · [Distributive disagreement](Derivations.md#origin-phillibfairnesstotal_reversal) · [History versus terminal possession](Derivations.md#origin-phillibtitleconsent_strict) · [Inductive entitlement](Derivations.md#origin-phillibtitleinitial) · [Possible and secure rectification](Derivations.md#origin-phillibtitlesecure_implies_possible)

<a id="origin-phillibciviccommon_strict"></a>

### Agreement on political terms

[Scope and interpretation](Audit.md#phillibciviccommon_strict)

**Context only**  [rawls-1985](Bibliography.md#rawls-1985) · [Work](https://johnjthrasher.com/wp-content/uploads/2013/11/Rawls_1985_Justice_as_fairness_political_not_metaphysical.pdf) · pp. 225–226, description of overlapping consensus.

**Assessment**  Rawls allows different comprehensive beliefs to support a shared political conception. Holding the conception fixed, PhilLib tests existence of a single reason, a choice of reasons and reasons shared in pairs. The choice function and finite separating profiles belong to this quantifier analysis.

- **local** · [`Civic.common_strict`](../PhilLib/Politics/Liberties.lean#L45) · [Strict](Graph.html#PhilLib.Civic.common_strict)
- **local** · [`Civic.acceptance_iff`](../PhilLib/Politics/Liberties.lean#L52) · [Equivalent](Graph.html#PhilLib.Civic.acceptance_iff)
- **local** · [`Civic.pairwise_strict`](../PhilLib/Politics/Liberties.lean#L60) · [Strict](Graph.html#PhilLib.Civic.pairwise_strict)

<a id="origin-phillibcivicdecisive_independent"></a>

### Constitutions and social rankings

[Scope and interpretation](Audit.md#phillibcivicdecisive_independent)

**Earlier basis**  Take the strict rankings of the two-person liberal paradox and vary one guarantee.

**Passage**  [sen-1970](Bibliography.md#sen-1970) · [Work](https://doi.org/10.1086/259614) · [Reading copy](https://www.csc2.ncsu.edu/faculty/mpsingh/local/Social/f24/wrap/readings/Amartya-Sen-Paretian-liberal-1970.pdf) · §§II–III, Theorem II and the two-reader example, pp. 154–155, indexed text.

Sen assigns each reader authority over a different pair of options. Unanimity on the remaining pair closes a cycle in their three-option example.

**Assessment**  The conflict imports that profile into a strict order paired with a separate guarantee. Its witnesses keep the same guarantee in force. Independence of one right from that guarantee comes from freely varying the two coordinates. The example does not identify basic liberties with decisiveness over a pair.

- **local** · [`Civic.decisive_independent`](../PhilLib/Politics/Liberties.lean#L75) · [Independent](Graph.html#PhilLib.Civic.decisive_independent)
- **adapted** · [`Civic.both_rights_conflict`](../PhilLib/Politics/Liberties.lean#L85) · [Conflict](Graph.html#PhilLib.Civic.both_rights_conflict)

<a id="origin-phillibcivicscheme_iff"></a>

### Adequate equal liberty

[Scope and interpretation](Audit.md#phillibcivicscheme_iff)

**Context only**  [rawls-1985](Bibliography.md#rawls-1985) · [Work](https://johnjthrasher.com/wp-content/uploads/2013/11/Rawls_1985_Justice_as_fairness_political_not_metaphysical.pdf) · Pages 227–228, first principle and priority.

**Assessment**  Compatibility of systems of rights motivates the question. Exact equality of sets and inclusion of a designated minimum are stipulated here. A citizen supplies the representative set and a designated liberty separates the minimum from bare equality.

- **local** · [`Civic.scheme_iff`](../PhilLib/Politics/Liberties.lean#L23) · [Equivalent](Graph.html#PhilLib.Civic.scheme_iff)
- **local** · [`Civic.equal_strict`](../PhilLib/Politics/Liberties.lean#L33) · [Strict](Graph.html#PhilLib.Civic.equal_strict)

<a id="origin-phillibfairnesscurrency_iff"></a>

### Equality of what

[Scope and interpretation](Audit.md#phillibfairnesscurrency_iff)

**Earlier basis**  Tanner lecture, section 4, Basic Capability Equality.

**Context only**  [sen-1979](Bibliography.md#sen-1979) · [Work](https://tannerlectures.org/documents/sen80/) · Equality of What?, §4, Basic Capability Equality, differences in converting primary goods.

**Assessment**  Sen questions the adequacy of primary goods in view of differing conversion capacities. The library replaces opportunities with two scalar functions. Equality of both tests then requires a common injective function, and doubling one scale or using two constant functions supplies counterexamples.

- **local** · [`Fairness.currency_iff`](../PhilLib/Politics/Distribution.lean#L106) · [Equivalent](Graph.html#PhilLib.Fairness.currency_iff)
- **local** · [`Fairness.currencies_independent`](../PhilLib/Politics/Distribution.lean#L120) · [Independent](Graph.html#PhilLib.Fairness.currencies_independent)
- **local** · [`Fairness.conversion_strict`](../PhilLib/Politics/Distribution.lean#L126) · [Strict](Graph.html#PhilLib.Fairness.conversion_strict)

<a id="origin-phillibfairnesseligible_iff"></a>

### Priority constraints

[Scope and interpretation](Audit.md#phillibfairnesseligible_iff)

**Passage**  [rawls-1985](Bibliography.md#rawls-1985) · [Work](https://johnjthrasher.com/wp-content/uploads/2013/11/Rawls_1985_Justice_as_fairness_political_not_metaphysical.pdf) · Pages 227–228, two principles and priority.

**Assessment**  The blocked comparison recasts priority of basic liberties in terms of a Boolean gate, with a witness that preference can also arise between eligible schemes. Expanding the comparison at an eligible scheme and deriving a constrained optimum use an added menu and two-position floor. The optimum requires some fully eligible choice.

- **local** · [`Fairness.eligible_iff`](../PhilLib/Politics/Distribution.lean#L30) · [Equivalent](Graph.html#PhilLib.Fairness.eligible_iff)
- **adapted** · [`Fairness.blocked_strict`](../PhilLib/Politics/Distribution.lean#L37) · [Strict](Graph.html#PhilLib.Fairness.blocked_strict)
- **local** · [`Fairness.feasible_iff`](../PhilLib/Politics/Distribution.lean#L53) · [Equivalent](Graph.html#PhilLib.Fairness.feasible_iff)

<a id="origin-phillibfairnesstotal_reversal"></a>

### Distributive disagreement

[Scope and interpretation](Audit.md#phillibfairnesstotal_reversal)

**Earlier basis**  Compare the minimum with the sum and with equality on paired allocations.

**Context only**  [rawls-1985](Bibliography.md#rawls-1985) · [Work](https://johnjthrasher.com/wp-content/uploads/2013/11/Rawls_1985_Justice_as_fairness_political_not_metaphysical.pdf) · Pp. 227–228, formulation of the two principles.

Rawls requires basic liberties and fair opportunity and directs the assessment of inequalities to the least advantaged.

**Assessment**  Lean fixes both eligibility flags and compresses prospects into two numbers. Comparing the minimum to total goods yields a reversal. The feasible pair (1,1) and (2,3) separates equality from the better floor. No institutional feasibility or full index of primary goods is inferred.

- **local** · [`Fairness.total_reversal`](../PhilLib/Politics/Distribution.lean#L74) · [Reversal](Graph.html#PhilLib.Fairness.total_reversal)
- **local** · [`Fairness.equality_conflict`](../PhilLib/Politics/Distribution.lean#L87) · [Conflict](Graph.html#PhilLib.Fairness.equality_conflict)

<a id="origin-phillibtitleconsent_strict"></a>

### History versus terminal possession

[Scope and interpretation](Audit.md#phillibtitleconsent_strict)

**Earlier basis**  Induct on the transaction list and compare histories with the same terminal beneficiary.

**Passage**  [nozick-1974](Bibliography.md#nozick-1974) · [Work](https://www.philosophyandlaw.org/Philosophers/Nozick/NozickExcerptFromAnarchyStateAndUtopia.pdf) · Chapter 7, §I, The Entitlement Theory, excerpt PDF p. 2, clauses 1–3 and the theft example.

Nozick requires a legitimate acquisition or a just transfer from someone entitled. The possibility of a voluntary gift does not justify an actual theft.

**Assessment**  The licensed transfer from a grantor without title tests the transferor condition. Contrasting the same holder with valid and invalid origins adapts the historical objection to endpoint classification. The further prefix result depends on a fixed acquisition and a log of transfers with no operation of rectification.

- **adapted** · [`Title.consent_strict`](../PhilLib/Politics/Entitlement.lean#L91) · [Strict](Graph.html#PhilLib.Title.consent_strict)
- **local** · [`Title.no_cure`](../PhilLib/Politics/Entitlement.lean#L112) · [Implies](Graph.html#PhilLib.Title.no_cure)
- **adapted** · [`Title.endpoint_conflict`](../PhilLib/Politics/Entitlement.lean#L120) · [Conflict](Graph.html#PhilLib.Title.endpoint_conflict)

<a id="origin-phillibtitleinitial"></a>

### Inductive entitlement

[Scope and interpretation](Audit.md#phillibtitleinitial)

**Earlier basis**  Page 151, entitlement clauses 1–3.

**Passage**  [nozick-1974](Bibliography.md#nozick-1974) · [Work](https://www.philosophyandlaw.org/Philosophers/Nozick/NozickExcerptFromAnarchyStateAndUtopia.pdf) · Chapter 7, §I, p. 151, acquisition, transfer and closure clauses 1–3.

**Assessment**  The initial case, licensed step and exhaustion of title by a chain specialize the three entitlement clauses to one holding and an ordered list of transfers. Tracking the last holder and checking the grantor make the recursion explicit. This fragment omits correction of injustice.

- **adapted** · [`Title.initial`](../PhilLib/Politics/Entitlement.lean#L81)
- **adapted** · [`Title.step`](../PhilLib/Politics/Entitlement.lean#L46)
- **adapted** · [`Title.path_iff`](../PhilLib/Politics/Entitlement.lean#L55) · [Equivalent](Graph.html#PhilLib.Title.path_iff)

<a id="origin-phillibtitlesecure_implies_possible"></a>

### Possible and secure rectification

[Scope and interpretation](Audit.md#phillibtitlesecure_implies_possible)

**Passage**  [nozick-1974](Bibliography.md#nozick-1974) · [Work](https://www.philosophyandlaw.org/Philosophers/Nozick/NozickExcerptFromAnarchyStateAndUtopia.pdf) · Chapter 7, section I, pp. 150–153, acquisition, transfer and rectification

**Assessment**  The first three proofs compare universal and existential title across a supplied set of histories. Existence of a history and title uniqueness perform different roles. The resale result applies Nozick’s historical requirement to a log whose only updates are sales, leaving rectification outside the update rule.

- **local** · [`Title.secure_implies_possible`](../PhilLib/Politics/Rectification.lean#L39) · [Implies](Graph.html#PhilLib.Title.secure_implies_possible)
- **local** · [`Title.agreement_iff_unique`](../PhilLib/Politics/Rectification.lean#L45) · [Equivalent](Graph.html#PhilLib.Title.agreement_iff_unique)
- **local** · [`Title.secure_strict`](../PhilLib/Politics/Rectification.lean#L61) · [Strict](Graph.html#PhilLib.Title.secure_strict)
- **adapted** · [`Title.resale_no_cure`](../PhilLib/Politics/Rectification.lean#L83) · [Implies](Graph.html#PhilLib.Title.resale_no_cure)

<a id="origins-religion"></a>

## Religion

[Explanatory priority and temporal priority](Derivations.md#origin-phillibcosmologicalearlier_founded) · [Existence and the explanatory relation](Derivations.md#origin-phillibcosmologicalpsr_iff) · [Incremental support and posterior majority](Derivations.md#origin-phillibdesignevidence_iff) · [Likelihood over rival hypotheses](Derivations.md#origin-phillibdesignodds) · [Adverse evidence without exclusion](Derivations.md#origin-phillibevilagainst_iff) · [Reversals under pooling](Derivations.md#origin-phillibevilcontest_iff) · [A sufficient reason for permission](Derivations.md#origin-phillibevilobstacle) · [A rival within the complement](Derivations.md#origin-phillibevilpooled_iff) · [Which commitment must be withdrawn?](Derivations.md#origin-phillibevilremoval) · [Two uses of possible necessity](Derivations.md#origin-phillibontologicalactual_iff_symmetric) · [Forward and reverse arguments](Derivations.md#origin-phillibontologicallocal_of_stable) · [Competing possibility premises](Derivations.md#origin-phillibontologicalpremises_conflict) · [Local tests of the two possibility arguments](Derivations.md#origin-phillibontologicalstable_along) · [When modal verdicts coincide](Derivations.md#origin-phillibontologicalstable_forward) · [Prevention without either cost](Derivations.md#origin-phillibpreventioncost_iff) · [Reasons that vary with the plan](Derivations.md#origin-phillibpreventionuniform_strict)

<a id="origin-phillibcosmologicalearlier_founded"></a>

### Explanatory priority and temporal priority

[Scope and interpretation](Audit.md#phillibcosmologicalearlier_founded)

**Earlier basis**  Use a strict natural order, Grounding.regress and a two-root explanatory network to isolate the premises.

**Context only**  [leibniz-1714](Bibliography.md#leibniz-1714) · [Work](https://philosophyfaculty.ucsd.edu/faculty/rutherford/Leibniz/translations/Monadology.pdf) · Monadology §§36–39, especially the infinite sequence in §37.

Leibniz seeks a sufficient reason beyond the series of contingent details even when the series is infinite.

**Assessment**  The restricted PSR only supplies a predecessor for each contingent item. A regress therefore satisfies it and universal contingency until well-foundedness is added. Natural dates imply well-foundedness, simultaneous explanations separate the converse, and two roots refute uniqueness under the local premises.

- **local** · [`Cosmological.earlier_founded`](../PhilLib/Religion/Cosmological.lean#L74) · [Implies](Graph.html#PhilLib.Cosmological.earlier_founded)
- **local** · [`Cosmological.temporal_strict`](../PhilLib/Religion/Cosmological.lean#L85) · [Strict](Graph.html#PhilLib.Cosmological.temporal_strict)
- **local** · [`Cosmological.regress_trilemma`](../PhilLib/Religion/Cosmological.lean#L97) · [Trilemma](Graph.html#PhilLib.Cosmological.regress_trilemma)
- **local** · [`Cosmological.two_roots`](../PhilLib/Religion/Cosmological.lean#L108)

<a id="origin-phillibcosmologicalpsr_iff"></a>

### Existence and the explanatory relation

[Scope and interpretation](Audit.md#phillibcosmologicalpsr_iff)

**Earlier basis**  Translated text §§32 and 36–38, sufficient reason and an infinite series of contingencies.

**Passage**  [leibniz-1714](Bibliography.md#leibniz-1714) · [Work](https://philosophyfaculty.ucsd.edu/faculty/rutherford/Leibniz/translations/Monadology.pdf) · Monadology, §§32 and 36–38, translated text on sufficient reason and the contingent series.

**Assessment**  The cosmological inference is reconstructed by replacing an explanation outside the series with a well-founded predecessor relation. Nonemptiness then gives some noncontingent root. Transitivity brings it into direct explanatory contact with the selected item. The equivalence concerning unexplained existents simply rewrites the restricted principle.

- **local** · [`Cosmological.psr_iff`](../PhilLib/Religion/Cosmological.lean#L40) · [Equivalent](Graph.html#PhilLib.Cosmological.psr_iff)
- **adapted** · [`Cosmological.root_explains`](../PhilLib/Religion/Cosmological.lean#L52)
- **adapted** · [`Cosmological.existence`](../PhilLib/Religion/Cosmological.lean#L61) · [Implies](Graph.html#PhilLib.Cosmological.existence)

<a id="origin-phillibdesignevidence_iff"></a>

### Incremental support and posterior majority

[Scope and interpretation](Audit.md#phillibdesignevidence_iff)

**Earlier basis**  Use Confirmation.bayes_likelihood, a pooled pair and an unbalanced count table.

**Passage**  [sober-2004](Bibliography.md#sober-2004) · [Work](https://www.ifac.univ-nantes.fr/IMG/pdf/Sober_The_Design_Argument.pdf) · Indexed PDF, discussion of (LP), the eye example and prior probabilities, pp. 2–4.

Sober compares design with a rival by likelihood and explains that posterior rankings also depend on the prior weights.

**Assessment**  The skewed count table models this distinction by separating superiority over both rivals from a posterior majority. Comparing against the pooled complement gives incremental support. The strictness witness hides a better individual rival, while equal prior masses recover the majority criterion.

- **local** · [`Design.evidence_iff`](../PhilLib/Religion/Design.lean#L73) · [Equivalent](Graph.html#PhilLib.Design.evidence_iff)
- **local** · [`Design.rivals_strict`](../PhilLib/Religion/Design.lean#L78) · [Strict](Graph.html#PhilLib.Design.rivals_strict)
- **adapted** · [`Design.prior_matters`](../PhilLib/Religion/Design.lean#L87) · [Separates](Graph.html#PhilLib.Design.prior_matters)
- **local** · [`Design.balanced_iff`](../PhilLib/Religion/Design.lean#L94)

<a id="origin-phillibdesignodds"></a>

### Likelihood over rival hypotheses

[Scope and interpretation](Audit.md#phillibdesignodds)

**Context only**  [sober-2004](Bibliography.md#sober-2004) · [Work](https://www.ifac.univ-nantes.fr/IMG/pdf/Sober_The_Design_Argument.pdf) · Chapter 6, pp. 118–120, likelihood principle (LP) and vertebrate eye comparison (E).

**Assessment**  Sober’s comparison concerns the likelihood of an observation given each rival. The count-based odds identity is arithmetic on hits and misses. Closure under binary and finite pooling uses nonempty case counts and the induced weights, without any estimate of empirical design likelihoods.

- **local** · [`Design.odds`](../PhilLib/Religion/Design.lean#L29)
- **local** · [`Design.mix`](../PhilLib/Religion/Design.lean#L36)
- **local** · [`Design.mixtures`](../PhilLib/Religion/Design.lean#L44)

<a id="origin-phillibevilagainst_iff"></a>

### Adverse evidence without exclusion

[Scope and interpretation](Audit.md#phillibevilagainst_iff)

**Context only**  [draper-1989](Bibliography.md#draper-1989) · [Work](https://secularfrontier.infidels.org/wp-content/uploads/2022/02/draper-pain-and-pleasure-an-evidential-problem-for-theists.pdf) · Section I, pp. 333–334, claim C and its prima facie significance.

**Assessment**  Draper’s named alternative leaves room for other competitors. The count table instead uses every non-theistic case together. Its likelihood and posterior equivalence, exclusion counterexample and example of a remaining majority concern this coarser partition.

- **local** · [`Evil.against_iff`](../PhilLib/Religion/Evil.lean#L126) · [Equivalent](Graph.html#PhilLib.Evil.against_iff)
- **local** · [`Evil.exclusion_strict`](../PhilLib/Religion/Evil.lean#L138) · [Strict](Graph.html#PhilLib.Evil.exclusion_strict)
- **local** · [`Evil.majority_compatible`](../PhilLib/Religion/Evil.lean#L153) · [Compatible](Graph.html#PhilLib.Evil.majority_compatible)

<a id="origin-phillibevilcontest_iff"></a>

### Reversals under pooling

[Scope and interpretation](Audit.md#phillibevilcontest_iff)

**Context only**  [draper-1989](Bibliography.md#draper-1989) · [Work](https://secularfrontier.infidels.org/wp-content/uploads/2022/02/draper-pain-and-pleasure-an-evidential-problem-for-theists.pdf) · Section I, pp. 333–334, comparative epistemic probabilities in claim C.

**Assessment**  Draper motivates a separate indifference hypothesis. The other non-theistic cases form a residual cell whose weight and likelihood can change the pooled verdict. Four positive tables show independence of the two signs and provide no empirical assessment of either probability.

- **local** · [`Evil.contest_iff`](../PhilLib/Religion/Indifference.lean#L75)
- **local** · [`Evil.rival_independent`](../PhilLib/Religion/Indifference.lean#L82) · [Independent](Graph.html#PhilLib.Evil.rival_independent)

<a id="origin-phillibevilobstacle"></a>

### A sufficient reason for permission

[Scope and interpretation](Audit.md#phillibevilobstacle)

**Earlier basis**  Pp. 335–336, note 1 and argument premises 1–2.

**Passage**  [rowe-1979](Bibliography.md#rowe-1979) · [Work](https://rintintin.colorado.edu/~vancecd/phil201/Rowe.pdf) · The Problem of Evil and Some Varieties of Atheism, pp. 335–336, note 1 and numbered argument, linked PDF p. 3.

**Assessment**  Rowe’s prevention argument survives as an obstacle to simultaneous knowledge and power. The conflict adds separate models for each side. The policy equivalence and the case with a sufficient reason arise from encoding costs in one predicate. They leave the actual existence of such a reason open.

- **adapted** · [`Evil.obstacle`](../PhilLib/Religion/Evil.lean#L43) · [Implies](Graph.html#PhilLib.Evil.obstacle)
- **local** · [`Evil.attributes_iff`](../PhilLib/Religion/Evil.lean#L54) · [Equivalent](Graph.html#PhilLib.Evil.attributes_iff)
- **local** · [`Evil.compatible`](../PhilLib/Religion/Evil.lean#L70) · [Compatible](Graph.html#PhilLib.Evil.compatible)
- **adapted** · [`Evil.gratuitous_conflict`](../PhilLib/Religion/Evil.lean#L76) · [Conflict](Graph.html#PhilLib.Evil.gratuitous_conflict)

<a id="origin-phillibevilpooled_iff"></a>

### A rival within the complement

[Scope and interpretation](Audit.md#phillibevilpooled_iff)

**Context only**  [draper-1989](Bibliography.md#draper-1989) · [Work](https://secularfrontier.infidels.org/wp-content/uploads/2022/02/draper-pain-and-pleasure-an-evidential-problem-for-theists.pdf) · Section I, pp. 333–334, claim C and the entailment from indifference to the denial of theism.

**Assessment**  The residual block is an addition to the comparison with indifference. Summing counts explains why dominance by each rival suffices and why a residual likelihood equal to the theistic one leaves the sign unchanged. These are consequences of the weighting rule.

- **local** · [`Evil.pooled_iff`](../PhilLib/Religion/Indifference.lean#L35) · [Equivalent](Graph.html#PhilLib.Evil.pooled_iff)
- **local** · [`Evil.both_against`](../PhilLib/Religion/Indifference.lean#L41) · [Implies](Graph.html#PhilLib.Evil.both_against)
- **local** · [`Evil.neutral_iff`](../PhilLib/Religion/Indifference.lean#L56) · [Equivalent](Graph.html#PhilLib.Evil.neutral_iff)

<a id="origin-phillibevilremoval"></a>

### Which commitment must be withdrawn?

[Scope and interpretation](Audit.md#phillibevilremoval)

**Earlier basis**  The single model indexed by witness varies with the deleted Premise.

**Context only**  [rowe-1979](Bibliography.md#rowe-1979) · [Work](https://rintintin.colorado.edu/~vancecd/phil201/Rowe.pdf) · Page 336, argument from intense suffering, premises 1 and 2.

Rowe combines preventable suffering without an offsetting reason with a prevention requirement for a wholly good and knowing being.

**Assessment**  Lean separates awareness, preventive power, the local goodness policy and an occurrence without a sufficient reason. The deletion models retain some evil while varying the other conditions. They establish minimal conflict for that decomposition without establishing the evidential premise about actual suffering.

- **local** · [`Evil.removal`](../PhilLib/Religion/Evil.lean#L100)
- **local** · [`Evil.minimal`](../PhilLib/Religion/Evil.lean#L107) · [MinimalConflict](Graph.html#PhilLib.Evil.minimal)

<a id="origin-phillibontologicalactual_iff_symmetric"></a>

### Two uses of possible necessity

[Scope and interpretation](Audit.md#phillibontologicalactual_iff_symmetric)

**Earlier basis**  ToActual and ToNecessary, the symmetry and Euclidean correspondences, and schemas_independent.

**Passage**  [benzmuller-2015](Bibliography.md#benzmuller-2015) · [Work](https://arxiv.org/pdf/1507.08717) · Sections 3.1.2 and 3.1.5, Isabelle theorems A2 and A5.

The authors verify the frame correspondences for B with symmetry and 5 with Euclideanness.

**Assessment**  The two possible-necessity principles are dual presentations of those schemata. Lean recovers edges by quantifying over arbitrary propositions, then identifies validity with B and 5. The independence comparison adds four serial two-point frames. No result depends on one particular theological proposition.

- **adapted** · [`Ontological.actual_iff_symmetric`](../PhilLib/Religion/Ontological.lean#L28) · [Equivalent](Graph.html#PhilLib.Ontological.actual_iff_symmetric)
- **adapted** · [`Ontological.necessary_iff_euclidean`](../PhilLib/Religion/Ontological.lean#L35) · [Equivalent](Graph.html#PhilLib.Ontological.necessary_iff_euclidean)
- **adapted** · [`Ontological.actual_iff_B`](../PhilLib/Religion/Ontological.lean#L41) · [Equivalent](Graph.html#PhilLib.Ontological.actual_iff_B)
- **adapted** · [`Ontological.necessary_iff_five`](../PhilLib/Religion/Ontological.lean#L45) · [Equivalent](Graph.html#PhilLib.Ontological.necessary_iff_five)
- **local** · [`Ontological.schemas_independent`](../PhilLib/Religion/Ontological.lean#L50) · [Independent](Graph.html#PhilLib.Ontological.schemas_independent)

<a id="origin-phillibontologicallocal_of_stable"></a>

### Forward and reverse arguments

[Scope and interpretation](Audit.md#phillibontologicallocal_of_stable)

**Earlier basis**  Chapter X, pp. 214–215, (34)–(39), the possibility premise and the move from greatness to excellence in all worlds.

**Passage**  [plantinga-necessity-1978](Bibliography.md#plantinga-necessity-1978) · [Work](https://doi.org/10.1093/0198244142.001.0001) · The Nature of Necessity, ch. X, pp. 214–215, (34)–(39), maximal greatness and excellence, indexed text.

**Assessment**  The forward argument is represented by a proposition whose truth requires its necessity. Possibility, actuality and necessity then have distinct frame requirements. Restricting global stability to a point and both deductions from possible negation are local tests of that representation. Exemplification by an individual has dropped out.

- **local** · [`Ontological.local_of_stable`](../PhilLib/Religion/Ontological.lean#L83)
- **adapted** · [`Ontological.possible_necessity`](../PhilLib/Religion/Ontological.lean#L87)
- **adapted** · [`Ontological.forward_actual`](../PhilLib/Religion/Ontological.lean#L92)
- **adapted** · [`Ontological.forward_necessary`](../PhilLib/Religion/Ontological.lean#L97)
- **local** · [`Ontological.reverse_necessary`](../PhilLib/Religion/Ontological.lean#L103)
- **local** · [`Ontological.reverse_actual`](../PhilLib/Religion/Ontological.lean#L109)

<a id="origin-phillibontologicalpremises_conflict"></a>

### Competing possibility premises

[Scope and interpretation](Audit.md#phillibontologicalpremises_conflict)

**Context only**  [plantinga-necessity-1978](Bibliography.md#plantinga-necessity-1978) · [Work](https://doi.org/10.1093/0198244142.001.0001) · Chapter X, pp. 218–219, (49)–(54), rival possibility arguments as motivation.

**Assessment**  Plantinga’s rival property premises motivate testing an opposing possibility. Simply negating the same proposition is a library substitution. Serial Euclidean frames, a reflexive transitive counterexample and a local two-world test distinguish the roles of global stability, frame strength and separate satisfiability.

- **local** · [`Ontological.premises_conflict`](../PhilLib/Religion/Ontological.lean#L144) · [Conflict](Graph.html#PhilLib.Ontological.premises_conflict)
- **local** · [`Ontological.s4_both_premises`](../PhilLib/Religion/Ontological.lean#L158)
- **local** · [`Ontological.two_world_trilemma`](../PhilLib/Religion/Ontological.lean#L168) · [Trilemma](Graph.html#PhilLib.Ontological.two_world_trilemma)

<a id="origin-phillibontologicalstable_along"></a>

### Local tests of the two possibility arguments

[Scope and interpretation](Audit.md#phillibontologicalstable_along)

**Local basis**  Stable, StableAt, Frame.Reach and the possibility premises at a fixed world.

**Assessment**  Constant contents test the existence of successors. A forward closure from a successor witnesses failure of a required path. For possible negation, the union of those closures tests whether any successor can return.

- **local** · [`Ontological.stable_along`](../PhilLib/Religion/Ontological.lean#L181)
- **local** · [`Ontological.premises_conflict_iff`](../PhilLib/Religion/Ontological.lean#L186)
- **local** · [`Ontological.possibility_necessity_iff`](../PhilLib/Religion/Ontological.lean#L204)
- **local** · [`Ontological.stable_forward_iff`](../PhilLib/Religion/Ontological.lean#L232)
- **local** · [`Ontological.stable_reverse_iff`](../PhilLib/Religion/Ontological.lean#L244)

<a id="origin-phillibontologicalstable_forward"></a>

### When modal verdicts coincide

[Scope and interpretation](Audit.md#phillibontologicalstable_forward)

**Earlier basis**  stable_forward and stable_reverse on worlds, forward_equivalent and reverse_equivalent on the subtype satisfying StableAt.

**Context only**  [inwagen-2009](Bibliography.md#inwagen-2009) · [Work](https://andrewmbailey.com/pvi/Remarks_Modal_Argument.pdf) · Page 219, the argument schema and the proof using symmetry and transitivity.

Van Inwagen uses symmetry to return from a witness world to actuality, then transitivity to transfer necessity to worlds accessible from actuality.

**Assessment**  PhilLib abstracts from the individual witness to a stable proposition. On serial symmetric frames global stability suffices for both actuality equivalences. With a local stability premise and serial Euclidean access, both possibilities coincide with their necessities. The reverse case uses stability of the positive proposition. These four equivalences go beyond the cited inference.

- **local** · [`Ontological.stable_forward`](../PhilLib/Religion/Ontological.lean#L115) · [Equivalent](Graph.html#PhilLib.Ontological.stable_forward)
- **local** · [`Ontological.stable_reverse`](../PhilLib/Religion/Ontological.lean#L121) · [Equivalent](Graph.html#PhilLib.Ontological.stable_reverse)
- **local** · [`Ontological.forward_equivalent`](../PhilLib/Religion/Ontological.lean#L131) · [Equivalent](Graph.html#PhilLib.Ontological.forward_equivalent)
- **local** · [`Ontological.reverse_equivalent`](../PhilLib/Religion/Ontological.lean#L137) · [Equivalent](Graph.html#PhilLib.Ontological.reverse_equivalent)

<a id="origin-phillibpreventioncost_iff"></a>

### Prevention without either cost

[Scope and interpretation](Audit.md#phillibpreventioncost_iff)

**Earlier basis**  Page 336, premises 1–2 and discussion of greater goods and equally bad evils.

**Passage**  [rowe-1979](Bibliography.md#rowe-1979) · [Work](https://rintintin.colorado.edu/~vancecd/phil201/Rowe.pdf) · P. 336, premises 1–2 concerning prevention, loss of a greater good and comparable harm, linked PDF p. 3.

**Assessment**  The action-level statement of gratuitousness represents Rowe’s two qualifications on the very same available plan. Classical quantifier negation supplies the cost equivalence. Since a free plan already witnesses preventability, the final exclusion can dispense with a separate power premise.

- **local** · [`Prevention.cost_iff`](../PhilLib/Religion/Prevention.lean#L44) · [Equivalent](Graph.html#PhilLib.Prevention.cost_iff)
- **adapted** · [`Prevention.gratuitous_iff`](../PhilLib/Religion/Prevention.lean#L55) · [Equivalent](Graph.html#PhilLib.Prevention.gratuitous_iff)
- **local** · [`Prevention.knowledge_good`](../PhilLib/Religion/Prevention.lean#L67) · [Implies](Graph.html#PhilLib.Prevention.knowledge_good)

<a id="origin-phillibpreventionuniform_strict"></a>

### Reasons that vary with the plan

[Scope and interpretation](Audit.md#phillibpreventionuniform_strict)

**Earlier basis**  Use the two crossed plans and then restrict feasibility to at most one plan.

**Context only**  [rowe-1979](Bibliography.md#rowe-1979) · [Work](https://rintintin.colorado.edu/~vancecd/phil201/Rowe.pdf) · Page 336, premises 1 and 2 on greater goods and other evils.

Rowe gives two kinds of cost that can qualify the demand to prevent suffering.

**Assessment**  PhilLib distributes the disjunction over a menu of plans in two ways. A different cost on each of two available plans separates plan-relative from uniform justification. When at most one plan is feasible they agree, including the vacuous case. These quantifier comparisons are additional.

- **local** · [`Prevention.uniform_strict`](../PhilLib/Religion/Prevention.lean#L80) · [Strict](Graph.html#PhilLib.Prevention.uniform_strict)
- **local** · [`Prevention.unique_iff`](../PhilLib/Religion/Prevention.lean#L95) · [Equivalent](Graph.html#PhilLib.Prevention.unique_iff)

<a id="origins-science"></a>

## Science

[Quality thresholds and unobservable answers](Derivations.md#origin-phillibabductionboth_fit) · [Best among available explanations](Derivations.md#origin-phillibabductionwins_best) · [Complement and certain evidence](Derivations.md#origin-phillibconfirmationcomplement_conflict) · [Prediction and probability thresholds](Derivations.md#origin-phillibconfirmationprediction_strict) · [Two readings of positive evidence](Derivations.md#origin-phillibconfirmationraises_iff) · [Explanatory asymmetry](Derivations.md#origin-phillibexplanationpole_iff) · [Recovering orientation by intervention](Derivations.md#origin-phillibexplanationrecords) · [Adequacy conditions for an explanation](Derivations.md#origin-phillibexplanationtestability) · [Exhaustion and removable assumptions](Derivations.md#origin-phillibfalsificationcounterinstance) · [The target of a failed prediction](Derivations.md#origin-phillibfalsificationdisjunction) · [Learning intervention responses](Derivations.md#origin-phillibidentificationdirect_ignorance) · [Knowledge from exact records](Derivations.md#origin-phillibidentificationobservation_s5) · [Refining information](Derivations.md#origin-phillibidentificationrefinement_equivalent_knowledge) · [Supervenience as information](Derivations.md#origin-phillibidentificationstrong_equivalent_known) · [Closing direct support under a rule of transfer](Derivations.md#origin-phillibnicodextensive) · [When the shoe causes a conflict](Derivations.md#origin-phillibnicodstrict) · [A weaker transfer requirement for the white shoe](Derivations.md#origin-phillibnicodwhite_shoe_conflict_iff) · [How fixed raven prevalence constrains the shoes](Derivations.md#origin-phillibravensscopebalance_iff) · [Extending one support profile](Derivations.md#origin-phillibravensscopeextend_weak) · [Testing the two neutrality assumptions](Derivations.md#origin-phillibravensscopeneutrality_strict) · [Changing the prior information](Derivations.md#origin-phillibravensscopenonblack_predicts) · [One prior for all four observations](Derivations.md#origin-phillibravensscoperealizable_cells) · [Matching qualitative and Bayesian verdicts](Derivations.md#origin-phillibravensscopeweak_fit_iff) · [Conflict or independence under neutrality](Derivations.md#origin-phillibravensscopeweak_independent) · [Bayesian backgrounds for one observation](Derivations.md#origin-phillibravenscells_realized) · [Local compatibility with Bayesian evidence](Derivations.md#origin-phillibravenscompatibility_iff_raises) · [Invariance under contraposition](Derivations.md#origin-phillibravenscontraposition) · [Weakening the invariance premise](Derivations.md#origin-phillibravenscontraposition_trilemma) · [Least support under contraposition](Derivations.md#origin-phillibravensmatching_properties) · [Full invariance and irrelevance](Derivations.md#origin-phillibravenspointwise_trilemma) · [Arbitrary equivalent presentations](Derivations.md#origin-phillibravenssupport_of_satisfaction) · [White and black shoes](Derivations.md#origin-phillibravenswhite_shoe_conflict) · [Belief requirements for acceptance](Derivations.md#origin-phillibscienceadequacybelief_implication) · [Three domains for model fit](Derivations.md#origin-phillibscienceadequacydomain) · [When adequacy determines truth](Derivations.md#origin-phillibscienceadequacyrecovery_iff) · [Cutting incoming edges](Derivations.md#origin-phillibsciencegraphdirect_iff) · [Common cause and direct effect](Derivations.md#origin-phillibsciencegraphedges_independent) · [When representative sampling identifies an intervention](Derivations.md#origin-phillibsciencegraphoverlap_sufficient) · [One possible mediator setting](Derivations.md#origin-phillibsciencemediationeffects_of_subsingleton) · [Cancellation and mediation](Derivations.md#origin-phillibsciencemediationindependent) · [Intervening on a mediator](Derivations.md#origin-phillibsciencemediationreduced_iff) · [Fixed labels and agreement up to isomorphism](Derivations.md#origin-phillibsciencestructurefitfixed) · [Preserving structure beyond the observed part](Derivations.md#origin-phillibsciencestructurefitloopless_fit) · [One edge with its labels reversed](Derivations.md#origin-phillibsciencestructurefitreversed_fit) · [Consistency without identification](Derivations.md#origin-phillibscienceconsistency) · [Coverage in a homogeneous class](Derivations.md#origin-phillibscienceidentified)

<a id="origin-phillibabductionboth_fit"></a>

### Quality thresholds and unobservable answers

[Scope and interpretation](Audit.md#phillibabductionboth_fit)

**Earlier basis**  Both candidates fit the observable part of Adequacy.lab. Their assignments to the hidden question differ.

**Context only**  [harman-1965](Bibliography.md#harman-1965) · [Work](https://fitelson.org/epistemology/harman_ibe.pdf) · [Reading copy](https://www.fitelson.org/125/Harman_IBE.pdf) · P. 89, account of comparative explanation and the detective example (indexed scan).

Harman motivates inferring the truth of a hypothesis by how well it explains the evidence relative to competing accounts.

**Assessment**  Both candidates agree on the data. Numerical merit breaks the tie and a separate floor can reject the winner. The model deliberately leaves the hidden answer independent of merit. Its bad winner refutes a guarantee of truth, without assessing inductive warrant.

- **local** · [`Abduction.both_fit`](../PhilLib/Science/Abduction.lean#L82)
- **local** · [`Abduction.contest_iff`](../PhilLib/Science/Abduction.lean#L90)
- **local** · [`Abduction.threshold_strict`](../PhilLib/Science/Abduction.lean#L100) · [Strict](Graph.html#PhilLib.Abduction.threshold_strict)
- **local** · [`Abduction.bad_winner`](../PhilLib/Science/Abduction.lean#L108) · [Separates](Graph.html#PhilLib.Abduction.bad_winner)

<a id="origin-phillibabductionwins_best"></a>

### Best among available explanations

[Scope and interpretation](Audit.md#phillibabductionwins_best)

**Earlier basis**  Pages 88–89, opening characterization of inference and comparison of alternative hypotheses.

**Context only**  [harman-1965](Bibliography.md#harman-1965) · [Work](https://fitelson.org/epistemology/harman_ibe.pdf) · [Reading copy](https://www.fitelson.org/125/Harman_IBE.pdf) · Pages 88–89, introduction of the inference and comparison with alternative hypotheses.

**Assessment**  Harman supplies the comparison with rival explanations. The direction from winning to maximality, its converse with uniqueness and the exact enlargement test turn on a fixed total numerical order over the candidates. They leave open whether merits shift as the field changes.

- **local** · [`Abduction.wins_best`](../PhilLib/Science/Abduction.lean#L40) · [Implies](Graph.html#PhilLib.Abduction.wins_best)
- **local** · [`Abduction.unique_iff`](../PhilLib/Science/Abduction.lean#L48) · [Equivalent](Graph.html#PhilLib.Abduction.unique_iff)
- **local** · [`Abduction.enlarge`](../PhilLib/Science/Abduction.lean#L61)

<a id="origin-phillibconfirmationcomplement_conflict"></a>

### Complement and certain evidence

[Scope and interpretation](Audit.md#phillibconfirmationcomplement_conflict)

**Earlier basis**  PDF p. 7, difference measure and complementary likelihoods.

**Context only**  [fitelson-2007](Bibliography.md#fitelson-2007) · [Work](https://fitelson.org/synthese/Fitelson_final.pdf) · PDF p. 7, difference measure d and its relation to evidence favoring a hypothesis.

**Assessment**  The sign of the difference measure motivates the tests. Row exchange and two witnesses give a conflict in the table model. Evidence assigned probability one in that model can still be logically contingent.

- **local** · [`Confirmation.complement_conflict`](../PhilLib/Science/Confirmation.lean#L89) · [Conflict](Graph.html#PhilLib.Confirmation.complement_conflict)
- **local** · [`Confirmation.tautology_neutral`](../PhilLib/Science/Confirmation.lean#L100)

<a id="origin-phillibconfirmationprediction_strict"></a>

### Prediction and probability thresholds

[Scope and interpretation](Audit.md#phillibconfirmationprediction_strict)

**Context only**  [fitelson-2007](Bibliography.md#fitelson-2007) · [Work](https://fitelson.org/synthese/Fitelson_final.pdf) · PDF p. 7, probability increase and the difference measure.

**Assessment**  Increasing support, the cited criterion, leaves both a majority cutoff and a nontrivial prediction requirement open. The strict comparison and the four joint models vary numerical cell counts to separate these further tests.

- **local** · [`Confirmation.prediction_strict`](../PhilLib/Science/Confirmation.lean#L60) · [Strict](Graph.html#PhilLib.Confirmation.prediction_strict)
- **local** · [`Confirmation.probability_independent`](../PhilLib/Science/Confirmation.lean#L77) · [Independent](Graph.html#PhilLib.Confirmation.probability_independent)

<a id="origin-phillibconfirmationraises_iff"></a>

### Two readings of positive evidence

[Scope and interpretation](Audit.md#phillibconfirmationraises_iff)

**Passage**  [fitelson-2007](Bibliography.md#fitelson-2007) · [Work](https://fitelson.org/synthese/Fitelson_final.pdf) · PDF p. 7, the difference, ratio and likelihood-ratio measures.

**Assessment**  The published measures compare change in probability with relative likelihood. Lean passes through two determinant calculations and uses an inequality that remains meaningful when the rival likelihood vanishes. This extends the comparison beyond the ordinary domain of a ratio.

- **local** · [`Confirmation.raises_iff`](../PhilLib/Science/Confirmation.lean#L42) · [Equivalent](Graph.html#PhilLib.Confirmation.raises_iff)
- **local** · [`Confirmation.favors_iff`](../PhilLib/Science/Confirmation.lean#L49) · [Equivalent](Graph.html#PhilLib.Confirmation.favors_iff)
- **adapted** · [`Confirmation.bayes_likelihood`](../PhilLib/Science/Confirmation.lean#L56) · [Equivalent](Graph.html#PhilLib.Confirmation.bayes_likelihood)

<a id="origin-phillibexplanationpole_iff"></a>

### Explanatory asymmetry

[Scope and interpretation](Audit.md#phillibexplanationpole_iff)

**Earlier basis**  The pole model separates lawhood, which is varied, from direction, which is fixed by the orientation.

**Passage**  [woodward-2022](Bibliography.md#woodward-2022) · [Work](https://doi.org/10.1387/theoria.21921) · P. 8, opening flagpole example, deduction of S or H at fixed A.

Woodward contrasts deriving the shadow length from the height and elevation with the inverse derivation. The two derivations differ in explanatory status.

**Assessment**  Binary height and shadow replace geometry. Both directions pass DN when lawhood is granted, but only one passes the direction check. The separate comparison with sound deduction uses an accidental regularity obtained by varying lawhood independently.

- **adapted** · [`Explanation.pole_iff`](../PhilLib/Science/Explanation.lean#L90)
- **adapted** · [`Explanation.direction_strict`](../PhilLib/Science/Explanation.lean#L98) · [Strict](Graph.html#PhilLib.Explanation.direction_strict)
- **local** · [`Explanation.law_strict`](../PhilLib/Science/Explanation.lean#L104) · [Strict](Graph.html#PhilLib.Explanation.law_strict)

<a id="origin-phillibexplanationrecords"></a>

### Recovering orientation by intervention

[Scope and interpretation](Audit.md#phillibexplanationrecords)

**Earlier basis**  Reuse Science.same_observations and Graph.direct_iff with manipulation in both directions.

**Passage**  [woodward-2022](Bibliography.md#woodward-2022) · [Work](https://doi.org/10.1387/theoria.21921) · Pp. 8–9, condition (M) and the two directions of intervention.

Under a one-way causal hypothesis Woodward distinguishes interventions changing the effect from interventions on the effect that leave the cause alone.

**Assessment**  The paired mechanisms give the same observational records. Their intervention responses distinguish the designated directions. Equating that distinction with the stronger deductive explanation test additionally fixes lawhood and restricts the argument to these two mechanisms.

- **local** · [`Explanation.records`](../PhilLib/Science/Explanation.lean#L117)
- **adapted** · [`Explanation.direction_iff`](../PhilLib/Science/Explanation.lean#L123) · [Equivalent](Graph.html#PhilLib.Explanation.direction_iff)
- **local** · [`Explanation.intervention_iff`](../PhilLib/Science/Explanation.lean#L132) · [Equivalent](Graph.html#PhilLib.Explanation.intervention_iff)

<a id="origin-phillibexplanationtestability"></a>

### Adequacy conditions for an explanation

[Scope and interpretation](Audit.md#phillibexplanationtestability)

**Passage**  [hempel-oppenheim-1948](Bibliography.md#hempel-oppenheim-1948) · [Work](https://joelvelasco.net/teaching/5330/HempelandOppenheim48-studiesexplanation.pdf) · Page 137, requirements R1–R4 and the observation concerning the empirical content of the explanandum.

**Assessment**  Hempel and Oppenheim infer testability from derivation of an empirical result. Here the proof also uses the need for the law to obtain a point where the observable result fails. This ties testability to the chosen vocabulary. Redundancy of the test, truth transfer and the further risk claim belong to that semantic encoding.

- **adapted** · [`Explanation.testability`](../PhilLib/Science/Explanation.lean#L50) · [Implies](Graph.html#PhilLib.Explanation.testability)
- **local** · [`Explanation.dn_iff`](../PhilLib/Science/Explanation.lean#L56) · [Equivalent](Graph.html#PhilLib.Explanation.dn_iff)
- **local** · [`Explanation.factive`](../PhilLib/Science/Explanation.lean#L63) · [Implies](Graph.html#PhilLib.Explanation.factive)
- **local** · [`Explanation.risk`](../PhilLib/Science/Explanation.lean#L72)

<a id="origin-phillibfalsificationcounterinstance"></a>

### Exhaustion and removable assumptions

[Scope and interpretation](Audit.md#phillibfalsificationcounterinstance)

**Earlier basis**  Use the sampled predicate itself for the converse and restore the missing assumption in the definition of Essential.

**Passage**  [popper-1959](Bibliography.md#popper-1959) · [Work](https://philomatica.org/wp-content/uploads/2023/03/Popper1934.pdf) · §6 on the logical asymmetry of universals, §18 on modus tollens and §22 on reproducibility.

A conflicting singular statement can contradict a universal. Popper separates that logical point from a methodological decision to accept a reproducible falsification.

**Assessment**  Classical quantifier negation supplies the counterinstance equivalence. Testing the sampled predicate itself yields the exact coverage condition. An essential auxiliary fails at a witness keeping the theory and other auxiliaries true. The witness need not be the actual experiment.

- **adapted** · [`Falsification.counterinstance`](../PhilLib/Science/Falsification.lean#L75) · [Equivalent](Graph.html#PhilLib.Falsification.counterinstance)
- **local** · [`Falsification.exhaustiveness`](../PhilLib/Science/Falsification.lean#L81) · [Equivalent](Graph.html#PhilLib.Falsification.exhaustiveness)
- **local** · [`Falsification.essential_false`](../PhilLib/Science/Falsification.lean#L93)

<a id="origin-phillibfalsificationdisjunction"></a>

### The target of a failed prediction

[Scope and interpretation](Audit.md#phillibfalsificationdisjunction)

**Passage**  [popper-1959](Bibliography.md#popper-1959) · [Work](https://philomatica.org/wp-content/uploads/2023/03/Popper1934.pdf) · English edition, chapter I, §6, pp. 19–20, asymmetry and auxiliary hypotheses.

**Assessment**  The deductive asymmetry motivates refutation of a joint prediction and of the hypothesis when auxiliaries are held fixed. The unrestricted family of auxiliary hypotheses is a modeling choice. Distinguishing risk from failure and realizing every pair of the incompatible triple add independent witness obligations.

- **adapted** · [`Falsification.disjunction`](../PhilLib/Science/Falsification.lean#L35) · [Implies](Graph.html#PhilLib.Falsification.disjunction)
- **adapted** · [`Falsification.isolate`](../PhilLib/Science/Falsification.lean#L46) · [Implies](Graph.html#PhilLib.Falsification.isolate)
- **local** · [`Falsification.risk_strict`](../PhilLib/Science/Falsification.lean#L57) · [Strict](Graph.html#PhilLib.Falsification.risk_strict)
- **local** · [`Falsification.test_trilemma`](../PhilLib/Science/Falsification.lean#L65) · [Trilemma](Graph.html#PhilLib.Falsification.test_trilemma)

<a id="origin-phillibidentificationdirect_ignorance"></a>

### Learning intervention responses

[Scope and interpretation](Audit.md#phillibidentificationdirect_ignorance)

**Earlier basis**  Definition 2, p. 109, identifiability by agreement across models.

**Context only**  [pearl-2009](Bibliography.md#pearl-2009) · [Work](https://doi.org/10.1214/09-SS057) · [Reading copy](https://www.cs.columbia.edu/~blei/fogm/2020F/readings/Pearl2009a.pdf) · Page 109, Definition 2 on identifiability, PDF p. 14.

**Assessment**  Pearl’s definition quantifies over models agreeing on an observed distribution. The tests here use the entire function on labeled backgrounds. The direct-cause countermodel, homogeneous coverage result and strict gain from adding treatment responses require that stronger observation language.

- **local** · [`Identification.direct_ignorance`](../PhilLib/Science/Identification.lean#L74)
- **local** · [`Identification.intervention_unknown`](../PhilLib/Science/Identification.lean#L82)
- **local** · [`Identification.covered_intervention_known`](../PhilLib/Science/Identification.lean#L87)
- **local** · [`Identification.experiment_strict`](../PhilLib/Science/Identification.lean#L93) · [Strict](Graph.html#PhilLib.Identification.experiment_strict)

<a id="origin-phillibidentificationobservation_s5"></a>

### Knowledge from exact records

[Scope and interpretation](Audit.md#phillibidentificationobservation_s5)

**Earlier basis**  Pp. 1236–1237, especially the individual knowledge condition following the proposition on p. 1237.

**Passage**  [aumann-1976](Bibliography.md#aumann-1976) · [Work](https://doi.org/10.1214/aos/1176343654) · [Reading copy](https://www.haverford.edu/sites/default/files/Aumann1976.pdf) · Pages 1236–1237, partition semantics and individual knowledge in the reachability argument.

**Assessment**  The information-cell condition is applied to equality of a target value on each observation fiber. That translation gives the determination test. The S5 lemma, arbitrary predicate tests and recovery from the realized range are consequences of representing observations by a function.

- **local** · [`Identification.observation_s5`](../PhilLib/Science/Identification.lean#L24)
- **adapted** · [`Identification.determination_equivalent_known`](../PhilLib/Science/Identification.lean#L37) · [Equivalent](Graph.html#PhilLib.Identification.determination_equivalent_known)
- **local** · [`Identification.known_equivalent_tests`](../PhilLib/Science/Identification.lean#L42) · [Equivalent](Graph.html#PhilLib.Identification.known_equivalent_tests)
- **local** · [`Identification.known_equivalent_reconstruction`](../PhilLib/Science/Identification.lean#L52) · [Equivalent](Graph.html#PhilLib.Identification.known_equivalent_reconstruction)

<a id="origin-phillibidentificationrefinement_equivalent_knowledge"></a>

### Refining information

[Scope and interpretation](Audit.md#phillibidentificationrefinement_equivalent_knowledge)

**Earlier basis**  PhilLib.Identification.Indistinguishable, Known and refinement_equivalent_knowledge.

**Context only**  [aumann-1976](Bibliography.md#aumann-1976) · [Work](https://doi.org/10.1214/aos/1176343654) · [Reading copy](https://www.haverford.edu/sites/default/files/Aumann1976.pdf) · Pp. 1236–1237, information partitions and individual knowledge following the proposition.

An agent knows an event at a state when the information cell there lies within the event.

**Assessment**  For exact observations the cell is a fiber. Containment transfers every known proposition, and taking the coarse cell as a test proposition recovers refinement. Adding a record preserves knowledge of a fixed target even if the record is uninformative. These proofs use no common prior.

- **local** · [`Identification.refinement_equivalent_knowledge`](../PhilLib/Science/Identification.lean#L59) · [Equivalent](Graph.html#PhilLib.Identification.refinement_equivalent_knowledge)
- **local** · [`Identification.known_with_extra`](../PhilLib/Science/Identification.lean#L67) · [Implies](Graph.html#PhilLib.Identification.known_with_extra)

<a id="origin-phillibidentificationstrong_equivalent_known"></a>

### Supervenience as information

[Scope and interpretation](Audit.md#phillibidentificationstrong_equivalent_known)

**Context only**  [moyer-2008](Bibliography.md#moyer-2008) · [Work](https://www.uvm.edu/~mmmoyer/papers/WSG.pdf) · Manuscript PDF pp. 3 and 13, functional formulations of individual and global supervenience.

**Assessment**  Moyer’s supervenience formulations motivate which profiles are grouped together. Adding a world label changes exactly what an ideal observer sees. The three knowledge comparisons require the library’s epistemic reconstruction and the global one retains labels for individuals.

- **local** · [`Identification.strong_equivalent_known`](../PhilLib/Science/Identification.lean#L104) · [Equivalent](Graph.html#PhilLib.Identification.strong_equivalent_known)
- **local** · [`Identification.weak_equivalent_known`](../PhilLib/Science/Identification.lean#L110) · [Equivalent](Graph.html#PhilLib.Identification.weak_equivalent_known)
- **local** · [`Identification.global_equivalent_known`](../PhilLib/Science/Identification.lean#L118) · [Equivalent](Graph.html#PhilLib.Identification.global_equivalent_known)

<a id="origin-phillibnicodextensive"></a>

### Closing direct support under a rule of transfer

[Scope and interpretation](Audit.md#phillibnicodextensive)

**Earlier basis**  Hypothesis Concerning the Two Elementary Relations of a Fact to a Law, Confirmation and Invalidation.

**Context only**  [nicod-1924](Bibliography.md#nicod-1924) · [Work](https://www.fitelson.org/confirmation/nicod.pdf) · Linked English excerpt, PDF p. 9, Hypothesis Concerning the Two Elementary Relations of a Fact to a Law, indexed scan.

**Assessment**  Nicod’s positive judgment motivates the starting rule. The closure operator, its universal property and the characterization of all additional supporting observations use freedom to vary the presentation of a material conditional. They do not settle invalidation or neutrality.

- **local** · [`Nicod.extensive`](../PhilLib/Science/NicodDirect.lean#L27) · [Implies](Graph.html#PhilLib.Nicod.extensive)
- **local** · [`Nicod.invariant`](../PhilLib/Science/NicodDirect.lean#L32)
- **local** · [`Nicod.least`](../PhilLib/Science/NicodDirect.lean#L37) · [Implies](Graph.html#PhilLib.Nicod.least)
- **local** · [`Nicod.fixed_iff`](../PhilLib/Science/NicodDirect.lean#L43) · [Equivalent](Graph.html#PhilLib.Nicod.fixed_iff)
- **local** · [`Nicod.transfer_iff`](../PhilLib/Science/NicodDirect.lean#L53) · [Equivalent](Graph.html#PhilLib.Nicod.transfer_iff)

<a id="origin-phillibnicodstrict"></a>

### When the shoe causes a conflict

[Scope and interpretation](Audit.md#phillibnicodstrict)

**Earlier basis**  Compare Ravens.white_shoe_conflict with the pair of rules Direct and Transfer Direct.

**Passage**  [hempel-1945](Bibliography.md#hempel-1945) · [Work](https://doi.org/10.1093/mind/LIV.213.1) · [Reading copy](https://fitelson.org/confirmation/hempel_studies_1.pdf) · §5, p. 14, S1–S3.

A nonblack nonraven confirms the contrapositive, hence the raven hypothesis by equivalence. Restating the hypothesis with a universal antecedent extends this argument to all nonravens.

**Assessment**  The white shoe adapts the first transfer. Strict inclusion for arbitrary laws uses both a positive instance and a noninstance, with unrestricted equivalent reformulations. PhilLib separates direct and total support to witness consistency, then adds the reverse inclusion to force a conflict between individually satisfiable requirements.

- **local** · [`Nicod.strict`](../PhilLib/Science/NicodDirect.lean#L64) · [Strict](Graph.html#PhilLib.Nicod.strict)
- **adapted** · [`Nicod.shoe_strict`](../PhilLib/Science/NicodDirect.lean#L71) · [Strict](Graph.html#PhilLib.Nicod.shoe_strict)
- **local** · [`Nicod.two_rules`](../PhilLib/Science/NicodDirect.lean#L76) · [Compatible](Graph.html#PhilLib.Nicod.two_rules)
- **local** · [`Nicod.feedback_conflict`](../PhilLib/Science/NicodDirect.lean#L85) · [Conflict](Graph.html#PhilLib.Nicod.feedback_conflict)

<a id="origin-phillibnicodwhite_shoe_conflict_iff"></a>

### A weaker transfer requirement for the white shoe

[Scope and interpretation](Audit.md#phillibnicodwhite_shoe_conflict_iff)

**Local basis**  Ravens.support_of_neither, matching_properties, compatibility_iff_raises and Nicod.Direct.

**Assessment**  The direct-only rule drops transfer. The empty rule drops positivity. Each accommodates the local negative judgment, while a raising table permits both requirements together.

- **local** · [`Nicod.white_shoe_conflict_iff`](../PhilLib/Science/NicodDirect.lean#L99)

<a id="origin-phillibravensscopebalance_iff"></a>

### How fixed raven prevalence constrains the shoes

[Scope and interpretation](Audit.md#phillibravensscopebalance_iff)

**Earlier basis**  July 23 manuscript, opening likelihood decomposition for a black raven and the paragraph before comparison (1).

**Passage**  [hawthorne-2010](Bibliography.md#hawthorne-2010) · [Work](https://fitelson.org/wason_addendum.pdf) · Hawthorne and Fitelson, manuscript dated 23 July 2010, PDF pp. 1–2, likelihood decomposition and the special case just before (1).

**Assessment**  Raven neutrality is the authors’ special case of the likelihood argument. Lean adds a positive white-raven count and uses cross products to recover black-raven support even at a zero rival likelihood. Balance, the sign exchange and the two exact neutrality criteria use the exhaustive table.

- **local** · [`Ravens.Scope.balance_iff`](../PhilLib/Science/RavenScope.lean#L208) · [Equivalent](Graph.html#PhilLib.Ravens.Scope.balance_iff)
- **adapted** · [`Ravens.Scope.raven_positive`](../PhilLib/Science/RavenScope.lean#L221) · [Implies](Graph.html#PhilLib.Ravens.Scope.raven_positive)
- **local** · [`Ravens.Scope.shoe_reversal`](../PhilLib/Science/RavenScope.lean#L230) · [Equivalent](Graph.html#PhilLib.Ravens.Scope.shoe_reversal)
- **local** · [`Ravens.Scope.raven_only_iff`](../PhilLib/Science/RavenScope.lean#L245) · [Equivalent](Graph.html#PhilLib.Ravens.Scope.raven_only_iff)
- **local** · [`Ravens.Scope.joint_neutrality`](../PhilLib/Science/RavenScope.lean#L256) · [Equivalent](Graph.html#PhilLib.Ravens.Scope.joint_neutrality)

<a id="origin-phillibravensscopeextend_weak"></a>

### Extending one support profile

[Scope and interpretation](Audit.md#phillibravensscopeextend_weak)

**Earlier basis**  PhilLib.Ravens.matching_least, material_characterization and PhilLib.Ravens.Scope.extend.

**Passage**  [hempel-1945](Bibliography.md#hempel-1945) · [Work](https://doi.org/10.1093/mind/LIV.213.1) · [Reading copy](https://fitelson.org/confirmation/hempel_studies_1.pdf) · §5, p. 14, S3 and the four observations.

With an unrestricted antecedent the equivalent raven law receives support from each nonraven and each black raven. A nonblack raven disconfirms it.

**Assessment**  Full profiles generalizes the S3 argument to arbitrary laws, adding explicit exclusion of counterexamples to obtain uniqueness. For contraposition alone PhilLib can adjoin any selected material satisfiers to matching. This constructs every admissible profile for one fixed law, with no simultaneous extension claim.

- **local** · [`Ravens.Scope.extend_weak`](../PhilLib/Science/RavenScope.lean#L30)
- **local** · [`Ravens.Scope.weak_profiles`](../PhilLib/Science/RavenScope.lean#L38) · [Equivalent](Graph.html#PhilLib.Ravens.Scope.weak_profiles)
- **adapted** · [`Ravens.Scope.full_profiles`](../PhilLib/Science/RavenScope.lean#L51) · [Equivalent](Graph.html#PhilLib.Ravens.Scope.full_profiles)

<a id="origin-phillibravensscopeneutrality_strict"></a>

### Testing the two neutrality assumptions

[Scope and interpretation](Audit.md#phillibravensscopeneutrality_strict)

**Earlier basis**  December preprint, p. 2, §§2.1–2.2, one raven and one shoe, then sampling without replacement.

**Context only**  [quiggin-2025](Bibliography.md#quiggin-2025) · [Work](https://philsci-archive.pitt.edu/27411/1/Ravens.pdf) · December preprint, p. 2, §§2.1–2.2 on the raven, shoe and observation order. The indexed example supplies context.

**Assessment**  The independent-color story motivates one neutral population. The positive-only support profile allows a shoe to disconfirm, which makes neutrality unnecessarily strong. The proper inclusion and the separate deletion tests rely on extra populations absent from that example.

- **local** · [`Ravens.Scope.neutrality_strict`](../PhilLib/Science/RavenScope.lean#L283) · [Strict](Graph.html#PhilLib.Ravens.Scope.neutrality_strict)
- **local** · [`Ravens.Scope.neutrality_minimal`](../PhilLib/Science/RavenScope.lean#L292) · [MinimalSufficient](Graph.html#PhilLib.Ravens.Scope.neutrality_minimal)

<a id="origin-phillibravensscopenonblack_predicts"></a>

### Changing the prior information

[Scope and interpretation](Audit.md#phillibravensscopenonblack_predicts)

**Context only**  [fitelson-hawthorne-2010](Bibliography.md#fitelson-hawthorne-2010) · [Work](https://doi.org/10.1007/978-90-481-3615-5_11) · pp. 251–252, conditional versus unconditional Bayesian confirmation and the role of background information.

**Assessment**  The authors distinguish confirmation relative to background information. Conditioning first on nonblackness changes the comparison prior. The nonraven prediction, reversal witness and strict inclusion use a particular population with positive white-shoe mass in the hypothesis row.

- **local** · [`Ravens.Scope.nonblack_predicts`](../PhilLib/Science/RavenScope.lean#L319)
- **local** · [`Ravens.Scope.selection_reversal`](../PhilLib/Science/RavenScope.lean#L325) · [Compatible](Graph.html#PhilLib.Ravens.Scope.selection_reversal)
- **local** · [`Ravens.Scope.selection_strict`](../PhilLib/Science/RavenScope.lean#L334) · [Strict](Graph.html#PhilLib.Ravens.Scope.selection_strict)

<a id="origin-phillibravensscoperealizable_cells"></a>

### One prior for all four observations

[Scope and interpretation](Audit.md#phillibravensscoperealizable_cells)

**Earlier basis**  PhilLib.Ravens.Hypothesis and PhilLib.Ravens.Scope.Sample.table.

**Passage**  [hawthorne-2010](Bibliography.md#hawthorne-2010) · [Work](https://fitelson.org/wason_addendum.pdf) · Pp. 1–2, full likelihood ratios and odds form of Bayes’ theorem.

Updating the prior odds uses the likelihood of the entire observation under the hypothesis relative to its likelihood under the rival.

**Assessment**  The frequency test adapts this comparison by cross multiplication, including cells where a likelihood ratio would be undefined. PhilLib realizes positive cells with ordered pairs, using a second white raven for falsity, preserves both row totals on collapse and excludes a first white raven under the hypothesis.

- **local** · [`Ravens.Scope.realizable_cells`](../PhilLib/Science/RavenScope.lean#L100)
- **local** · [`Ravens.Scope.row_totals`](../PhilLib/Science/RavenScope.lean#L123)
- **adapted** · [`Ravens.Scope.supports_iff`](../PhilLib/Science/RavenScope.lean#L129)
- **local** · [`Ravens.Scope.white_raven_excluded`](../PhilLib/Science/RavenScope.lean#L135)

<a id="origin-phillibravensscopeweak_fit_iff"></a>

### Matching qualitative and Bayesian verdicts

[Scope and interpretation](Audit.md#phillibravensscopeweak_fit_iff)

**Earlier basis**  PhilLib.Ravens.Scope.weak_profiles, full_profiles and PhilLib.Ravens.compatibility_iff_raises.

**Local basis**  Ravens.Scope.WeakFit, FullFit, weak_profiles and full_profiles.

**Assessment**  For the four observations, counterexamples cannot raise probability. Matching forces positive updates for a black raven and a white shoe. Full invariance also forces a black shoe. Separate count tables show strict loss of constraints first by dropping black-shoe support, then by testing only the white shoe. The two existence tests need not use the same rule.

- **local** · [`Ravens.Scope.weak_fit_iff`](../PhilLib/Science/RavenScope.lean#L146) · [Equivalent](Graph.html#PhilLib.Ravens.Scope.weak_fit_iff)
- **local** · [`Ravens.Scope.full_fit_iff`](../PhilLib/Science/RavenScope.lean#L161) · [Equivalent](Graph.html#PhilLib.Ravens.Scope.full_fit_iff)
- **local** · [`Ravens.Scope.full_fit_strict`](../PhilLib/Science/RavenScope.lean#L176) · [Strict](Graph.html#PhilLib.Ravens.Scope.full_fit_strict)
- **local** · [`Ravens.Scope.weak_fit_strict`](../PhilLib/Science/RavenScope.lean#L183) · [Strict](Graph.html#PhilLib.Ravens.Scope.weak_fit_strict)

<a id="origin-phillibravensscopeweak_independent"></a>

### Conflict or independence under neutrality

[Scope and interpretation](Audit.md#phillibravensscopeweak_independent)

**Earlier basis**  PhilLib.Ravens.Scope.weak_fit_iff, full_fit_iff and shoe_reversal.

**Context only**  [hawthorne-2010](Bibliography.md#hawthorne-2010) · [Work](https://fitelson.org/wason_addendum.pdf) · P. 2, paragraph immediately after the posterior odds calculation.

Treating the appearance of a raven alone as evidentially neutral is an optional special case of the likelihood analysis.

**Assessment**  In the exhaustive four-cell partition this fixes total nonraven frequency across rows. The shoe effects therefore cannot both be positive, excluding full agreement despite separate witnesses. Four populations realize every pairing of neutrality with weaker agreement, which leaves black-shoe support optional.

- **local** · [`Ravens.Scope.weak_independent`](../PhilLib/Science/RavenScope.lean#L264) · [Independent](Graph.html#PhilLib.Ravens.Scope.weak_independent)
- **local** · [`Ravens.Scope.full_conflict`](../PhilLib/Science/RavenScope.lean#L274) · [Conflict](Graph.html#PhilLib.Ravens.Scope.full_conflict)

<a id="origin-phillibravenscells_realized"></a>

### Bayesian backgrounds for one observation

[Scope and interpretation](Audit.md#phillibravenscells_realized)

**Context only**  [fitelson-hawthorne-2010](Bibliography.md#fitelson-hawthorne-2010) · [Work](https://doi.org/10.1007/978-90-481-3615-5_11) · pp. 251–252, positive relevance relative to background information.

**Assessment**  The two-object world construction independently realizes every occupied cell by multiplicity. Counterfactual changes in the second object allow the law to fail while the first item stays fixed. The opposed and neutral updates illustrate a role for background information without deriving these counts from the text.

- **local** · [`Ravens.cells_realized`](../PhilLib/Science/Ravens.lean#L246)
- **local** · [`Ravens.all_admissible`](../PhilLib/Science/Ravens.lean#L265)
- **local** · [`Ravens.opposed_updates`](../PhilLib/Science/Ravens.lean#L269) · [Conflict](Graph.html#PhilLib.Ravens.opposed_updates)
- **local** · [`Ravens.neutral_update`](../PhilLib/Science/Ravens.lean#L278)

<a id="origin-phillibravenscompatibility_iff_raises"></a>

### Local compatibility with Bayesian evidence

[Scope and interpretation](Audit.md#phillibravenscompatibility_iff_raises)

**Earlier basis**  PhilLib.Ravens.Agrees, compatibility_iff_raises and nonraising_conflict.

**Context only**  [hawthorne-2010](Bibliography.md#hawthorne-2010) · [Work](https://fitelson.org/wason_addendum.pdf) · Pp. 1–2, full likelihood ratios and odds equation.

The evidential effect of a nonblack nonraven depends both on what a nonblack object turns out to be and on the chance of encountering a nonblack object in the first place.

**Assessment**  An invariant positive rule must count the white shoe. The resulting local agreement test therefore reduces to probability raising. For a nonraising table, withholding all positive judgments witnesses agreement alone, so the conflict treats neutral and adverse evidence alike.

- **local** · [`Ravens.compatibility_iff_raises`](../PhilLib/Science/Ravens.lean#L290) · [Equivalent](Graph.html#PhilLib.Ravens.compatibility_iff_raises)
- **local** · [`Ravens.nonraising_conflict`](../PhilLib/Science/Ravens.lean#L305) · [Conflict](Graph.html#PhilLib.Ravens.nonraising_conflict)

<a id="origin-phillibravenscontraposition"></a>

### Invariance under contraposition

[Scope and interpretation](Audit.md#phillibravenscontraposition)

**Earlier basis**  Sections 3(b) and 4, S₁ and S₂ and the equivalence condition.

**Passage**  [hempel-1945](Bibliography.md#hempel-1945) · [Work](https://doi.org/10.1093/mind/LIV.213.1) · [Reading copy](https://fitelson.org/confirmation/hempel_studies_1.pdf) · Part I, §§3(b) and 4, raven formulations S₁ and S₂, pp. 11–12.

**Assessment**  Hempel uses logical equivalence of the raven law and its contrapositive. The formal test is pointwise agreement of arbitrary material predicates on a carrier. Passing from invariance under every such agreement to this one rewrite is an extra restriction argument.

- **adapted** · [`Ravens.contraposition`](../PhilLib/Science/Ravens.lean#L31) · [Equivalent](Graph.html#PhilLib.Ravens.contraposition)
- **local** · [`Ravens.invariant_implies_contrapositive`](../PhilLib/Science/Ravens.lean#L60) · [Implies](Graph.html#PhilLib.Ravens.invariant_implies_contrapositive)

<a id="origin-phillibravenscontraposition_trilemma"></a>

### Weakening the invariance premise

[Scope and interpretation](Audit.md#phillibravenscontraposition_trilemma)

**Earlier basis**  PhilLib.Ravens.contraposition_trilemma_iff and pointwise_trilemma_iff.

**Passage**  [hempel-1945](Bibliography.md#hempel-1945) · [Work](https://doi.org/10.1093/mind/LIV.213.1) · [Reading copy](https://fitelson.org/confirmation/hempel_studies_1.pdf) · §5, p. 14, S1–S3 and cases a–d.

Positive instances and equivalent reformulation give support first from objects with neither property, then from every nonraven.

**Assessment**  The two trilemmas add the rival irrelevance demand to these transfers and supply pairwise witnesses. PhilLib proves the exact obstruction for contraposition by using matching when there is no observation lacking both properties. On an inhabited carrier a universally true consequent separates that test from full invariance.

- **adapted** · [`Ravens.contraposition_trilemma`](../PhilLib/Science/Ravens.lean#L161) · [Trilemma](Graph.html#PhilLib.Ravens.contraposition_trilemma)
- **local** · [`Ravens.contraposition_trilemma_iff`](../PhilLib/Science/Ravens.lean#L172) · [Equivalent](Graph.html#PhilLib.Ravens.contraposition_trilemma_iff)
- **local** · [`Ravens.trilemma_strict`](../PhilLib/Science/Ravens.lean#L187) · [Strict](Graph.html#PhilLib.Ravens.trilemma_strict)
- **adapted** · [`Ravens.hempel_trilemma`](../PhilLib/Science/Ravens.lean#L203) · [Trilemma](Graph.html#PhilLib.Ravens.hempel_trilemma)

<a id="origin-phillibravensmatching_properties"></a>

### Least support under contraposition

[Scope and interpretation](Audit.md#phillibravensmatching_properties)

**Earlier basis**  Part I, §5, S₁ and S₂ in the raven example. The least rule is a reconstruction.

**Passage**  [hempel-1945](Bibliography.md#hempel-1945) · [Work](https://doi.org/10.1093/mind/LIV.213.1) · [Reading copy](https://fitelson.org/confirmation/hempel_studies_1.pdf) · Part I, §5, p. 14, S₁ and S₂ and the consequence for object d.

**Assessment**  The reasoning from a nonblack nonraven is recovered twice, with contraposition alone and with the stronger invariance test. Constructing a matching rule and showing it is least in the inclusion order are further deductions. The lower bound needs no exclusion axiom.

- **local** · [`Ravens.matching_properties`](../PhilLib/Science/Ravens.lean#L69)
- **adapted** · [`Ravens.support_of_neither`](../PhilLib/Science/Ravens.lean#L80)
- **local** · [`Ravens.matching_least`](../PhilLib/Science/Ravens.lean#L87) · [Implies](Graph.html#PhilLib.Ravens.matching_least)
- **adapted** · [`Ravens.contrapositive_support`](../PhilLib/Science/Ravens.lean#L95)

<a id="origin-phillibravenspointwise_trilemma"></a>

### Full invariance and irrelevance

[Scope and interpretation](Audit.md#phillibravenspointwise_trilemma)

**Earlier basis**  Sections 3(b)–4, noninstances and the equivalence condition.

**Passage**  [hempel-1945](Bibliography.md#hempel-1945) · [Work](https://doi.org/10.1093/mind/LIV.213.1) · [Reading copy](https://fitelson.org/confirmation/hempel_studies_1.pdf) · Part I, §§3(b)–4, pp. 11–13 on noninstances and the equivalence condition.

**Assessment**  The paradox motivates the incompatible commitments. Lean interprets irrelevance by absence of positive support and supplies separate models for every pair. The precise condition on when an object outside the antecedent exists adds a converse about the fixed domain.

- **adapted** · [`Ravens.pointwise_trilemma`](../PhilLib/Science/Ravens.lean#L135) · [Trilemma](Graph.html#PhilLib.Ravens.pointwise_trilemma)
- **local** · [`Ravens.pointwise_trilemma_iff`](../PhilLib/Science/Ravens.lean#L147) · [Equivalent](Graph.html#PhilLib.Ravens.pointwise_trilemma_iff)

<a id="origin-phillibravenssupport_of_satisfaction"></a>

### Arbitrary equivalent presentations

[Scope and interpretation](Audit.md#phillibravenssupport_of_satisfaction)

**Earlier basis**  Part I, §5, S₃ and its universally satisfied antecedent.

**Passage**  [hempel-1945](Bibliography.md#hempel-1945) · [Work](https://doi.org/10.1093/mind/LIV.213.1) · [Reading copy](https://fitelson.org/confirmation/hempel_studies_1.pdf) · Part I, §5, p. 14, S₃ and the analytic antecedent.

**Assessment**  Hempel’s S₃ permits a universally satisfied antecedent and makes every satisfying example positive. Lean generalizes the rewrite to arbitrary predicates. The inhabited separation and converse characterization additionally require a constructed matching rule and an exclusion test respectively.

- **adapted** · [`Ravens.support_of_satisfaction`](../PhilLib/Science/Ravens.lean#L102)
- **local** · [`Ravens.invariance_strict`](../PhilLib/Science/Ravens.lean#L111) · [Strict](Graph.html#PhilLib.Ravens.invariance_strict)
- **local** · [`Ravens.material_characterization`](../PhilLib/Science/Ravens.lean#L121) · [Equivalent](Graph.html#PhilLib.Ravens.material_characterization)

<a id="origin-phillibravenswhite_shoe_conflict"></a>

### White and black shoes

[Scope and interpretation](Audit.md#phillibravenswhite_shoe_conflict)

**Earlier basis**  Sections 4–5, pp. 12–14, especially S₃ and confirmation by any nonraven on p. 14.

**Passage**  [hempel-1945](Bibliography.md#hempel-1945) · [Work](https://doi.org/10.1093/mind/LIV.213.1) · [Reading copy](https://fitelson.org/confirmation/hempel_studies_1.pdf) · Part I, §§4–5, pp. 12–14, especially object c and S₃ on p. 14.

**Assessment**  Hempel derives support from a black nonraven via S₃. The formal shoe uses invariance under every pointwise equivalent presentation. The white-shoe conflict additionally checks realizability on each side, so the source argument alone supplies only part of that comparison.

- **adapted** · [`Ravens.white_shoe_conflict`](../PhilLib/Science/Ravens.lean#L221) · [Conflict](Graph.html#PhilLib.Ravens.white_shoe_conflict)
- **adapted** · [`Ravens.black_shoe_support`](../PhilLib/Science/Ravens.lean#L228)

<a id="origin-phillibscienceadequacybelief_implication"></a>

### Belief requirements for acceptance

[Scope and interpretation](Audit.md#phillibscienceadequacybelief_implication)

**Earlier basis**  Preface, PDF pp. 5–6, acceptance and scientific agnosticism.

**Passage**  [fraassen-the-scientific-image](Bibliography.md#fraassen-the-scientific-image) · [Work](https://www.princeton.edu/~fraassen/books/pdfs/Sci_ImagePrefaceGreek.pdf) · Preface to the Greek edition, PDF pp. 5–6, scientific agnosticism and acceptance.

**Assessment**  Van Fraassen allows acceptance with belief in adequacy and suspension about truth. Two alternatives differing only on a hidden question make this possible. Transfer from belief in truth to belief in adequacy uses universal testing over alternatives and does not address pragmatic commitment.

- **local** · [`Science.Adequacy.belief_implication`](../PhilLib/Science/Adequacy.lean#L113) · [Implies](Graph.html#PhilLib.Science.Adequacy.belief_implication)
- **adapted** · [`Science.Adequacy.withholding`](../PhilLib/Science/Adequacy.lean#L120)

<a id="origin-phillibscienceadequacydomain"></a>

### Three domains for model fit

[Scope and interpretation](Audit.md#phillibscienceadequacydomain)

**Earlier basis**  Chapter 3, PDF p. 24, the paragraph introducing empirical substructures and appearances.

**Passage**  [van-fraassen-1980](Bibliography.md#van-fraassen-1980) · [Work](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/vanfraassen-chap3.pdf) · Chapter 3, PDF p. 24, characterization of empirical adequacy using a single model and its empirical substructures.

**Assessment**  The truth-to-adequacy implication reworks the requirement that one model accommodate every appearance. Lean identifies answers by label instead of using arbitrary isomorphisms. Domain monotonicity, full-question fit and observed-data fit use the resulting nested sets of tests.

- **local** · [`Science.Adequacy.domain`](../PhilLib/Science/Adequacy.lean#L40) · [Implies](Graph.html#PhilLib.Science.Adequacy.domain)
- **local** · [`Science.Adequacy.truth_iff`](../PhilLib/Science/Adequacy.lean#L45) · [Equivalent](Graph.html#PhilLib.Science.Adequacy.truth_iff)
- **adapted** · [`Science.Adequacy.truth_adequate`](../PhilLib/Science/Adequacy.lean#L54) · [Implies](Graph.html#PhilLib.Science.Adequacy.truth_adequate)
- **local** · [`Science.Adequacy.adequate_data`](../PhilLib/Science/Adequacy.lean#L58) · [Implies](Graph.html#PhilLib.Science.Adequacy.adequate_data)

<a id="origin-phillibscienceadequacyrecovery_iff"></a>

### When adequacy determines truth

[Scope and interpretation](Audit.md#phillibscienceadequacyrecovery_iff)

**Earlier basis**  The counterassignment flips one hidden answer. The lab supplies a hidden and an unsampled observable question.

**Passage**  [van-fraassen-1980](Bibliography.md#van-fraassen-1980) · [Work](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/vanfraassen-chap3.pdf) · Ch. 3, §§2–3, pp. 44–46, Newton and Leibniz*.

One model must accommodate all observable phenomena, even those never observed. Different absolute velocities leave the appearances alike, so empirical adequacy can leave the truth of the theory open.

**Assessment**  The hidden answer adapts the gap between truth and adequacy to fixed labels. The unsampled observable separately defeats inference from current data. Exact recovery for every theory uses arbitrary singleton theories and the freedom to flip one hidden binary answer, assumptions that could fail under dependencies.

- **local** · [`Science.Adequacy.recovery_iff`](../PhilLib/Science/Adequacy.lean#L63) · [Equivalent](Graph.html#PhilLib.Science.Adequacy.recovery_iff)
- **adapted** · [`Science.Adequacy.truth_strict`](../PhilLib/Science/Adequacy.lean#L88) · [Strict](Graph.html#PhilLib.Science.Adequacy.truth_strict)
- **local** · [`Science.Adequacy.data_strict`](../PhilLib/Science/Adequacy.lean#L96) · [Strict](Graph.html#PhilLib.Science.Adequacy.data_strict)

<a id="origin-phillibsciencegraphdirect_iff"></a>

### Cutting incoming edges

[Scope and interpretation](Audit.md#phillibsciencegraphdirect_iff)

**Earlier basis**  Section 3, intervention equation (6) and surgery diagram. Compare pp. 133–134 on mediation.

**Passage**  [pearl-2009](Bibliography.md#pearl-2009) · [Work](https://doi.org/10.1214/09-SS057) · [Reading copy](https://www.cs.columbia.edu/~blei/fogm/2020F/readings/Pearl2009a.pdf) · Section 3, equation (6) and accompanying intervention diagram, with pp. 133–134 on mediation.

**Assessment**  Pearl’s surgery motivates replacing the treatment assignment while leaving the outcome mechanism intact. PhilLib derives its observation and fork consequences in the reduced system. The direct-edge equivalence assumes no intermediate variable in this two-equation model.

- **local** · [`Science.Graph.direct_iff`](../PhilLib/Science/Graphs.lean#L31) · [Equivalent](Graph.html#PhilLib.Science.Graph.direct_iff)
- **adapted** · [`Science.Graph.record`](../PhilLib/Science/Graphs.lean#L47)
- **adapted** · [`Science.Graph.cut`](../PhilLib/Science/Graphs.lean#L51)

<a id="origin-phillibsciencegraphedges_independent"></a>

### Common cause and direct effect

[Scope and interpretation](Audit.md#phillibsciencegraphedges_independent)

**Earlier basis**  Use Science.direct, Science.commonCause, an exclusive-or outcome and a constant outcome.

**Context only**  [pearl-2009](Bibliography.md#pearl-2009) · [Work](https://doi.org/10.1214/09-SS057) · [Reading copy](https://www.cs.columbia.edu/~blei/fogm/2020F/readings/Pearl2009a.pdf) · §3.2.1, pp. 108–109, Definition 2 and its verbal explanation.

Identifiability requires agreement on the query across admissible models that agree on the observed distribution.

**Assessment**  PhilLib compares the stronger pointwise natural records of Boolean models. Direct dependence and a common parent give equal records but different edge verdicts. An exclusive-or response and a constant response complete the four combinations. A fork records functional dependencies without specifying statistical bias.

- **local** · [`Science.Graph.edges_independent`](../PhilLib/Science/Graphs.lean#L57) · [Independent](Graph.html#PhilLib.Science.Graph.edges_independent)
- **local** · [`Science.Graph.unobserved_edge`](../PhilLib/Science/Graphs.lean#L72)

<a id="origin-phillibsciencegraphoverlap_sufficient"></a>

### When representative sampling identifies an intervention

[Scope and interpretation](Audit.md#phillibsciencegraphoverlap_sufficient)

**Earlier basis**  The converse varies precisely one stratum-treatment cell on an otherwise constant response surface.

**Context only**  [westreich-cole-2010](Bibliography.md#westreich-cole-2010) · [Work](https://doi.org/10.1093/aje/kwp436) · P. 674, abstract, opening definition of positivity.

For binary exposure, positivity calls for representation of both exposure levels within every combination of observed confounders present in the population.

**Assessment**  PhilLib asks about one target treatment and imposes deterministic responses constant within each stratum-treatment cell. A representative then identifies the response for any outcome type. Conversely, unrestricted Boolean surfaces can differ in one missing cell. Identity assignment by Boolean stratum separates global from within-stratum coverage.

- **local** · [`Science.Graph.overlap_sufficient`](../PhilLib/Science/Graphs.lean#L89) · [Implies](Graph.html#PhilLib.Science.Graph.overlap_sufficient)
- **local** · [`Science.Graph.overlap_iff`](../PhilLib/Science/Graphs.lean#L101) · [Equivalent](Graph.html#PhilLib.Science.Graph.overlap_iff)
- **local** · [`Science.Graph.overlap_strict`](../PhilLib/Science/Graphs.lean#L119) · [Strict](Graph.html#PhilLib.Science.Graph.overlap_strict)

<a id="origin-phillibsciencemediationeffects_of_subsingleton"></a>

### One possible mediator setting

[Scope and interpretation](Audit.md#phillibsciencemediationeffects_of_subsingleton)

**Local basis**  Controlled, Natural, natural_controlled and stable_iff.

**Assessment**  Every controlled setting agrees with the baseline value and the mediator is stable across treatments. The two equalities use these facts separately.

- **local** · [`Science.Mediation.effects_of_subsingleton`](../PhilLib/Science/Mediation.lean#L90)

<a id="origin-phillibsciencemediationindependent"></a>

### Cancellation and mediation

[Scope and interpretation](Audit.md#phillibsciencemediationindependent)

**Context only**  [pearl-2009](Bibliography.md#pearl-2009) · [Work](https://doi.org/10.1214/09-SS057) · [Reading copy](https://www.cs.columbia.edu/~blei/fogm/2020F/readings/Pearl2009a.pdf) · Pages 133–134, controlled and natural direct effects.

**Assessment**  The source distinguishes fixed settings from natural values of a mediator. Binary responses give all four combinations of natural and total effects and an off-range setting separates controlled from natural contrasts. Each test asks for a change at some unit, without averaging.

- **local** · [`Science.Mediation.independent`](../PhilLib/Science/Mediation.lean#L74) · [Independent](Graph.html#PhilLib.Science.Mediation.independent)
- **local** · [`Science.Mediation.controlled_strict`](../PhilLib/Science/Mediation.lean#L64) · [Strict](Graph.html#PhilLib.Science.Mediation.controlled_strict)

<a id="origin-phillibsciencemediationreduced_iff"></a>

### Intervening on a mediator

[Scope and interpretation](Audit.md#phillibsciencemediationreduced_iff)

**Earlier basis**  Pages 133–134, setting a mediator and the natural direct effect in equation (47).

**Passage**  [pearl-2009](Bibliography.md#pearl-2009) · [Work](https://doi.org/10.1214/09-SS057) · [Reading copy](https://www.cs.columbia.edu/~blei/fogm/2020F/readings/Pearl2009a.pdf) · Pages 133–134, controlled contrast and equation (47) for the natural direct effect.

**Assessment**  Substituting a unit’s natural mediator value implements one controlled contrast. This reuses the nested-response construction before averaging. Reduction to a total-effect edge and the equality criterion under a stable mediator are further algebraic comparisons.

- **local** · [`Science.Mediation.reduced_iff`](../PhilLib/Science/Mediation.lean#L42) · [Equivalent](Graph.html#PhilLib.Science.Mediation.reduced_iff)
- **adapted** · [`Science.Mediation.natural_controlled`](../PhilLib/Science/Mediation.lean#L47) · [Implies](Graph.html#PhilLib.Science.Mediation.natural_controlled)
- **local** · [`Science.Mediation.stable_iff`](../PhilLib/Science/Mediation.lean#L53) · [Equivalent](Graph.html#PhilLib.Science.Mediation.stable_iff)

<a id="origin-phillibsciencestructurefitfixed"></a>

### Fixed labels and agreement up to isomorphism

[Scope and interpretation](Audit.md#phillibsciencestructurefitfixed)

**Earlier basis**  Chapter 3, pp. 43–46, embedding and empirical substructures.

**Context only**  [van-fraassen-1980](Bibliography.md#van-fraassen-1980) · [Work](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/vanfraassen-chap3.pdf) · Chapter 3, pp. 43–46 on embedding, models of motion and appearances.

**Assessment**  Structural resemblance motivates comparing literal fit to fit up to renaming. The forward witness is the identity map, the reverse uses closure under permutations and the observable test restricts an existing witness. These steps concern fixed-size domains and leave embedding into larger systems open.

- **local** · [`Science.StructureFit.fixed`](../PhilLib/Science/StructuralAdequacy.lean#L48) · [Implies](Graph.html#PhilLib.Science.StructureFit.fixed)
- **local** · [`Science.StructureFit.closed_iff`](../PhilLib/Science/StructuralAdequacy.lean#L54) · [Equivalent](Graph.html#PhilLib.Science.StructureFit.closed_iff)
- **local** · [`Science.StructureFit.observable`](../PhilLib/Science/StructuralAdequacy.lean#L64) · [Implies](Graph.html#PhilLib.Science.StructureFit.observable)

<a id="origin-phillibsciencestructurefitloopless_fit"></a>

### Preserving structure beyond the observed part

[Scope and interpretation](Audit.md#phillibsciencestructurefitloopless_fit)

**Earlier basis**  Discussion of Fresnel and Maxwell, especially the continuity of mathematical relations.

**Context only**  [worrall-1989](Bibliography.md#worrall-1989) · [Work](https://courses.washington.edu/phil560/Worrall2%20.pdf) · Linked PDF pp. 9–11, Fresnel, Maxwell and the continuity of equations, particularly PDF p. 11.

**Assessment**  Worrall discusses continuity of mathematical relations through a theory change. The test here uses full binary isomorphism in finite networks. Hiding a diagonal element motivates the first two calculations. The incomparability and proper inclusion statements concern this signature alone.

- **local** · [`Science.StructureFit.loopless_fit`](../PhilLib/Science/StructuralAdequacy.lean#L104)
- **local** · [`Science.StructureFit.loopless_fails`](../PhilLib/Science/StructuralAdequacy.lean#L112)
- **local** · [`Science.StructureFit.incomparable`](../PhilLib/Science/StructuralAdequacy.lean#L118) · [Incomparable](Graph.html#PhilLib.Science.StructureFit.incomparable)
- **local** · [`Science.StructureFit.structural_strict`](../PhilLib/Science/StructuralAdequacy.lean#L122) · [Strict](Graph.html#PhilLib.Science.StructureFit.structural_strict)

<a id="origin-phillibsciencestructurefitreversed_fit"></a>

### One edge with its labels reversed

[Scope and interpretation](Audit.md#phillibsciencestructurefitreversed_fit)

**Earlier basis**  Use swap to witness transfer and the observed ordered pair (false,true) to refute literal adequacy.

**Context only**  [van-fraassen-1980](Bibliography.md#van-fraassen-1980) · [Work](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/vanfraassen-chap3.pdf) · Ch. 3, §2, pp. 44–45, motions and appearances.

Empirical adequacy for Newton requires a model with motions isomorphic to all actual appearances.

**Assessment**  PhilLib permits one domain-preserving permutation for all queries. Swapping vertices aligns even the hidden loop, while the ordered pair of distinct vertices defeats literal fit. The identity permutation supplies the forward implication. Strictness depends on a singleton theory that omits the relabeled assignment.

- **local** · [`Science.StructureFit.reversed_fit`](../PhilLib/Science/StructuralAdequacy.lean#L84)
- **local** · [`Science.StructureFit.reversed_fails`](../PhilLib/Science/StructuralAdequacy.lean#L88)
- **local** · [`Science.StructureFit.empirical_strict`](../PhilLib/Science/StructuralAdequacy.lean#L96) · [Strict](Graph.html#PhilLib.Science.StructureFit.empirical_strict)

<a id="origin-phillibscienceconsistency"></a>

### Consistency without identification

[Scope and interpretation](Audit.md#phillibscienceconsistency)

**Earlier basis**  Definition 2 on identifiability and equation (36) on consistency.

**Passage**  [pearl-2009](Bibliography.md#pearl-2009) · [Work](https://doi.org/10.1214/09-SS057) · [Reading copy](https://www.cs.columbia.edu/~blei/fogm/2020F/readings/Pearl2009a.pdf) · Definition 2, p. 109, and equation (36), p. 127, with the structural interpretation on p. 128.

**Assessment**  Equation (36) gives the consistency identity pointwise and credits Robins. In this implementation both outcomes reduce to one response function. The two Boolean mechanisms agree on every labeled natural observation, a stronger comparison than equality of observational distributions. Their forced responses establish a separate failure of identification.

- **attested** · [`Science.consistency`](../PhilLib/Science/Intervention.lean#L27)
- **local** · [`Science.same_observations`](../PhilLib/Science/Intervention.lean#L36)
- **local** · [`Science.different_interventions`](../PhilLib/Science/Intervention.lean#L39)
- **local** · [`Science.not_identified`](../PhilLib/Science/Intervention.lean#L45)

<a id="origin-phillibscienceidentified"></a>

### Coverage in a homogeneous class

[Scope and interpretation](Audit.md#phillibscienceidentified)

**Earlier basis**  PhilLib.Science.Homogeneous.toModel, Covered and missing_coverage.

**Local basis**  Science.Homogeneous.toModel, Covered and Determines.

**Assessment**  Homogeneity factors the outcome through treatment alone. Equality of observations at one background receiving the target therefore fixes its response everywhere. With one background and Boolean treatments and outcomes, two homogeneous laws can agree on the sole observed treatment while disagreeing at the missing value.

- **local** · [`Science.identified`](../PhilLib/Science/Intervention.lean#L62)
- **local** · [`Science.missing_coverage`](../PhilLib/Science/Intervention.lean#L75)

<a id="origins-social"></a>

## Social

[Recovering ties from strict comparisons](Derivations.md#origin-phillibpreferencescomplete_iff) · [Ordinal information under risk](Derivations.md#origin-phillibpreferencesrisk_strict) · [Maximizing at certainty](Derivations.md#origin-phillibpreferencessure_above) · [Propagation of decisive coalitions](Derivations.md#origin-phillibsocialchoiceagendaspare) · [Dividing the electorate](Derivations.md#origin-phillibsocialchoicearrowruledivide) · [Narrowing the agenda](Derivations.md#origin-phillibsocialchoiceballotextend_iff) · [Excluding the cyclic triple](Derivations.md#origin-phillibsocialchoicecondorcetorder_strict) · [Exact copying and decisive preference](Derivations.md#origin-phillibsocialchoiceweakprojection) · [Transport to reports with ties](Derivations.md#origin-phillibsocialchoiceweakrestrict_rule) · [Arrow on strict ballots](Derivations.md#origin-phillibsocialchoicearrow) · [A two-outcome exception](Derivations.md#origin-phillibsocialchoicebinary_exception) · [Strategy-proofness with full range](Derivations.md#origin-phillibsocialchoicegibbard) · [Unilateral immunity without global monotonicity](Derivations.md#origin-phillibsocialchoiceinfinite_separation) · [The middle candidate on the shared axis](Derivations.md#origin-phillibsocialchoicepeaks_protect) · [Dictatorship within the attainable range](Derivations.md#origin-phillibsocialchoicerange_iff) · [Binary contests recover a social order](Derivations.md#origin-phillibsocialchoicereduction) · [Finite changes in an unrestricted electorate](Derivations.md#origin-phillibsocialchoicestrategy_iff_finite_changes) · [Both directions of the pair](Derivations.md#origin-phillibsocialchoicestrict_iia_iff) · [Raising a winner](Derivations.md#origin-phillibsocialchoiceswitch_list)

<a id="origin-phillibpreferencescomplete_iff"></a>

### Recovering ties from strict comparisons

[Scope and interpretation](Audit.md#phillibpreferencescomplete_iff)

**Context only**  [arrow-1950](Bibliography.md#arrow-1950) · [Work](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · PDF pp. 4–5, Axioms I and II and Definition 1.

For a complete ranking the absence of a reverse comparison suffices for strict preference. Testing incomplete inputs motivates retaining the forward comparison explicitly.

**Local basis**  PhilLib.Social.Preferences definitions and proofs, beginning with PhilLib.Preferences.complete_iff.

**Assessment**  The split condition of a weak ballot additionally supplies transitivity of the induced ranking. Cyclic comparisons test the weaker round trip.

- **local** · [`Preferences.complete_iff`](../PhilLib/Social/Preferences.lean#L33) · [Equivalent](Graph.html#PhilLib.Preferences.complete_iff)
- **local** · [`Preferences.ballot_order`](../PhilLib/Social/Preferences.lean#L51)

<a id="origin-phillibpreferencesrisk_strict"></a>

### Ordinal information under risk

[Scope and interpretation](Audit.md#phillibpreferencesrisk_strict)

**Context only**  [anscombe-1963](Bibliography.md#anscombe-1963) · [Work](https://pages.stern.nyu.edu/~dbackus/Exotic/1Ambiguity/AnscombeAumann%20AMS%2063.pdf) · [Reading copy](https://faculty.econ.ucsb.edu/~tedb/Courses/GraduateTheoryUCSB/anscombeaumann.pdf) · §3, p. 201, (i)–(iii) on roulette utilities.

The paper supplies a setting for expected utility comparisons. Invariance under all strict-order-preserving changes and the exact prize-count boundary are local questions.

**Local basis**  PhilLib.Social.Preferences definitions and proofs, beginning with PhilLib.Preferences.risk_strict.

**Assessment**  A pair of regraded scales separates the readings. A worst-prize rule and the expectation rule witness individual realizability. The general boundary uses absence of three distinct prizes.

- **local** · [`Preferences.risk_strict`](../PhilLib/Social/Preferences.lean#L97) · [Strict](Graph.html#PhilLib.Preferences.risk_strict)
- **local** · [`Preferences.ordinal_iff_two`](../PhilLib/Social/Preferences.lean#L158)
- **local** · [`Preferences.ordinal_conflict`](../PhilLib/Social/Preferences.lean#L214) · [Conflict](Graph.html#PhilLib.Preferences.ordinal_conflict)

<a id="origin-phillibpreferencessure_above"></a>

### Maximizing at certainty

[Scope and interpretation](Audit.md#phillibpreferencessure_above)

**Context only**  [portmore-2007](Bibliography.md#portmore-2007) · [Work](https://www.public.asu.edu/~dportmor/Consequentializing_Moral_Theories.pdf) · Manuscript p. 7, conditions (1) and (2).

[Further context · anscombe-1963](Bibliography.md#anscombe-1963)

The maximization test uses a fixed ranking. It omits the separate requirement about fitting reasons to prefer an outcome.

**Local basis**  PhilLib.Social.Preferences definitions and proofs, beginning with PhilLib.Preferences.sure_above.

**Assessment**  Sure lotteries have a single ticket. The result uses the supplied score for both interpretations and admits ties.

- **local** · [`Preferences.sure_above`](../PhilLib/Social/Preferences.lean#L70)
- **local** · [`Preferences.best_iff`](../PhilLib/Social/Preferences.lean#L83) · [Equivalent](Graph.html#PhilLib.Preferences.best_iff)

<a id="origin-phillibsocialchoiceagendaspare"></a>

### Propagation of decisive coalitions

[Scope and interpretation](Audit.md#phillibsocialchoiceagendaspare)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [list-polak-2010](Bibliography.md#list-polak-2010) · [Work](https://cowles.yale.edu/sites/default/files/2022-08/d1753.pdf) · Section 3.1, ordering assumptions, Lemma 1(a)–(c) and Table 2, PDF pp. 7–9.

A group winning one pair against unanimous opposition can extend that influence to all pairs. A stronger version allows additional supporters.

**Assessment**  PhilLib calls the all-pairs test against opposition Decisive, corresponding to almost decisiveness here. The spare alternative and permutation construction are helpers. The two transfer steps adapt the profile argument. The spread conclusion adapts Lemma 1(a) to a social relation that can allow indifference. The proof does not need finiteness of the electorate.

- **local** · [`SocialChoice.Agenda.spare`](../PhilLib/Social/Arrow.lean#L41)
- **local** · [`SocialChoice.Ballot.triple`](../PhilLib/Social/Arrow.lean#L75)
- **adapted** · [`SocialChoice.ArrowRule.right`](../PhilLib/Social/Arrow.lean#L122)
- **adapted** · [`SocialChoice.ArrowRule.left`](../PhilLib/Social/Arrow.lean#L146)
- **adapted** · [`SocialChoice.ArrowRule.spread`](../PhilLib/Social/Arrow.lean#L165)

<a id="origin-phillibsocialchoicearrowruledivide"></a>

### Dividing the electorate

[Scope and interpretation](Audit.md#phillibsocialchoicearrowruledivide)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [list-polak-2010](Bibliography.md#list-polak-2010) · [Work](https://cowles.yale.edu/sites/default/files/2022-08/d1753.pdf) · Section 3.3, Lemma 3 and Table 3, PDF p. 13, together with Lemma 1(c).

The contraction argument reduces a winning group to an individual. Contagion then transfers power to comparisons with further supporters.

**Assessment**  A split along any predicate and recursion through a covering roll replace minimization by size. Pareto rules out the empty group. The step from a winning singleton to decisive preference follows the contagion argument. Exact projection additionally uses strict individual rankings and can fail with ties.

- **adapted** · [`SocialChoice.ArrowRule.divide`](../PhilLib/Social/Arrow.lean#L179)
- **local** · [`SocialChoice.ArrowRule.inhabited`](../PhilLib/Social/Arrow.lean#L210)
- **adapted** · [`SocialChoice.ArrowRule.singleton`](../PhilLib/Social/Arrow.lean#L221)
- **adapted** · [`SocialChoice.ArrowRule.dictator`](../PhilLib/Social/Arrow.lean#L237)
- **local** · [`SocialChoice.dictator_iff`](../PhilLib/Social/Arrow.lean#L251)

<a id="origin-phillibsocialchoiceballotextend_iff"></a>

### Narrowing the agenda

[Scope and interpretation](Audit.md#phillibsocialchoiceballotextend_iff)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [gibbard-1973](Bibliography.md#gibbard-1973) · [Work](https://kylewoodward.com/blog-data/pdfs/references/gibbard-econometrica-1973A.pdf) · Section 3, p. 597, clauses (3a)–(3c) and features (i)–(iii) of promotion.

Gibbard promotes a selected set above its complement while retaining comparisons inside that set, using a fixed ordering to resolve ties.

**Assessment**  The extension lemma adapts the within-set clause for a strict ballot on a subtype. Membership of the chosen outcome follows from the range definition. Preservation of the winner and the onto strategy-proof restriction use an exact range certificate and the library’s monotonicity theorem.

- **adapted** · [`SocialChoice.Ballot.extend_iff`](../PhilLib/Social/Range.lean#L44)
- **local** · [`SocialChoice.RangeIs.mem`](../PhilLib/Social/Range.lean#L61)
- **local** · [`SocialChoice.narrow_same`](../PhilLib/Social/Range.lean#L68)
- **local** · [`SocialChoice.narrow_strategy`](../PhilLib/Social/Range.lean#L77)

<a id="origin-phillibsocialchoicecondorcetorder_strict"></a>

### Excluding the cyclic triple

[Scope and interpretation](Audit.md#phillibsocialchoicecondorcetorder_strict)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [black-1948](Bibliography.md#black-1948) · [Work](https://datalaundering.com/download/JofPE-1948-56-23-34.pdf) · Pp. 24–27, single-peaked preferences and the majority comparison with a middle peak.

Black uses a common ordering of alternatives and single-peaked preferences to control majority comparisons.

**Assessment**  Individual ballot laws hold even for the cyclic profile. PhilLib supplies a positive example as well as that failure of collective order and uses its three-voter domain result to exclude every common single-peaked axis for the cycle.

- **local** · [`SocialChoice.Condorcet.order_strict`](../PhilLib/Social/Domain.lean#L94) · [Strict](Graph.html#PhilLib.SocialChoice.Condorcet.order_strict)
- **local** · [`SocialChoice.Condorcet.cycle_excluded`](../PhilLib/Social/Domain.lean#L106) · [Separates](Graph.html#PhilLib.SocialChoice.Condorcet.cycle_excluded)

<a id="origin-phillibsocialchoiceweakprojection"></a>

### Exact copying and decisive preference

[Scope and interpretation](Audit.md#phillibsocialchoiceweakprojection)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [arrow-1950](Bibliography.md#arrow-1950) · [Work](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Condition 5 and the discussion of indifference, PDF p. 12.

Strict preference by a dictator fixes the social verdict. Indifference can leave room for further decisions.

**Assessment**  Lean checks exact projection and constructs a priority tie resolution to separate copying from decisive authority. Its impossibility certificate uses strict unanimity, unrestricted weak reports and two-sided pair independence. The postulates are a variant, so only the conflict is attributed as a reconstruction.

- **local** · [`SocialChoice.Weak.projection`](../PhilLib/Social/WeakArrow.lean#L122) · [Implies](Graph.html#PhilLib.SocialChoice.Weak.projection)
- **local** · [`SocialChoice.Weak.projection_strict`](../PhilLib/Social/WeakArrow.lean#L154) · [Strict](Graph.html#PhilLib.SocialChoice.Weak.projection_strict)
- **adapted** · [`SocialChoice.Weak.conflict`](../PhilLib/Social/WeakArrow.lean#L170) · [Conflict](Graph.html#PhilLib.SocialChoice.Weak.conflict)

<a id="origin-phillibsocialchoiceweakrestrict_rule"></a>

### Transport to reports with ties

[Scope and interpretation](Audit.md#phillibsocialchoiceweakrestrict_rule)

**Earlier basis**  Opening ordering assumptions and the discussion of Condition 3, PDF p. 11.

**Passage**  [arrow-1950](Bibliography.md#arrow-1950) · [Work](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Condition 3, pp. 337–338, three possible reports on a pair, and the Possibility Theorem on p. 342.

**Assessment**  The dictatorship result uses strict unanimity and pair independence on weak ballots. Restricting to strict profiles and inserting a third alternative supply the local proof of extension to weak reports. The voter binds social comparisons on strict preferences, leaving indifferences open.

- **local** · [`SocialChoice.Weak.restrict_rule`](../PhilLib/Social/WeakArrow.lean#L47)
- **local** · [`SocialChoice.Weak.insert`](../PhilLib/Social/WeakArrow.lean#L72)
- **adapted** · [`SocialChoice.Weak.dictatorship`](../PhilLib/Social/WeakArrow.lean#L100) · [Implies](Graph.html#PhilLib.SocialChoice.Weak.dictatorship)

<a id="origin-phillibsocialchoicearrow"></a>

### Arrow on strict ballots

[Scope and interpretation](Audit.md#phillibsocialchoicearrow)

**Earlier basis**  Opening ordering assumptions and the discussion of Condition 3, PDF p. 11.

**Passage**  [arrow-1950](Bibliography.md#arrow-1950) · [Work](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Condition 3 on pp. 337–338 and the Possibility Theorem on p. 342.

**Assessment**  The Possibility Theorem allows the imposed alternative and uses Arrow’s original restrictions. Lean uses strict unanimity and unrestricted strict reports, making exact projection an equivalent condition. The conflict adds a voter to witness an admissible rule and verifies separate realizability of nondictatorship.

- **adapted** · [`SocialChoice.arrow`](../PhilLib/Social/Arrow.lean#L261) · [Equivalent](Graph.html#PhilLib.SocialChoice.arrow)
- **adapted** · [`SocialChoice.arrow_conflict`](../PhilLib/Social/Arrow.lean#L281) · [Conflict](Graph.html#PhilLib.SocialChoice.arrow_conflict)

<a id="origin-phillibsocialchoicebinary_exception"></a>

### A two-outcome exception

[Scope and interpretation](Audit.md#phillibsocialchoicebinary_exception)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Context only**  [gibbard-1973](Bibliography.md#gibbard-1973) · [Work](https://kylewoodward.com/blog-data/pdfs/references/gibbard-econometrica-1973A.pdf) · Section 3, p. 595, theorem and corollary for voting schemes.

The impossibility claim presupposes at least three possible outcomes.

**Assessment**  The bound alone supplies no example at two. On two voters and two alternatives a single supporter secures true. An explicit deviation check proves strategy-proofness. Unanimous profiles witness both outcomes and opposing ballots rule out each candidate dictator.

- **local** · [`SocialChoice.binary_exception`](../PhilLib/Social/Range.lean#L152) · [Separates](Graph.html#PhilLib.SocialChoice.binary_exception)
- **local** · [`SocialChoice.veto_strategy`](../PhilLib/Social/Range.lean#L135)

<a id="origin-phillibsocialchoicegibbard"></a>

### Strategy-proofness with full range

[Scope and interpretation](Audit.md#phillibsocialchoicegibbard)

**Earlier basis**  Voting schemes and the corollary, p. 595.

**Passage**  [gibbard-1973](Bibliography.md#gibbard-1973) · [Work](https://kylewoodward.com/blog-data/pdfs/references/gibbard-econometrica-1973A.pdf) · Pp. 594–595, preference orderings (1a)–(1b), definition of a dictator and voting-scheme corollary.

**Assessment**  The voting corollary becomes a top-choice equivalence and a profitable-deviation result under strict reports and an onto rule. Gibbard permits indifference and defines dictatorship by enforceability. The direct incentive check for top choice and the exact monotonicity equivalence are additional deductions.

- **adapted** · [`SocialChoice.gibbard`](../PhilLib/Social/Strategy.lean#L212) · [Equivalent](Graph.html#PhilLib.SocialChoice.gibbard)
- **local** · [`SocialChoice.top_strategy`](../PhilLib/Social/Strategy.lean#L196) · [Implies](Graph.html#PhilLib.SocialChoice.top_strategy)
- **local** · [`SocialChoice.strategy_iff`](../PhilLib/Social/Strategy.lean#L226) · [Equivalent](Graph.html#PhilLib.SocialChoice.strategy_iff)
- **adapted** · [`SocialChoice.manipulation`](../PhilLib/Social/Strategy.lean#L237) · [Implies](Graph.html#PhilLib.SocialChoice.manipulation)

<a id="origin-phillibsocialchoiceinfinite_separation"></a>

### Unilateral immunity without global monotonicity

[Scope and interpretation](Audit.md#phillibsocialchoiceinfinite_separation)

**Local basis**  binary, StrategyProof and MonotoneChoice.

**Assessment**  One report cannot change unboundedness. Reversing every ranking can change it while raising the previous choice for everyone.

- **local** · [`SocialChoice.infinite_separation`](../PhilLib/Social/Range.lean#L169)

<a id="origin-phillibsocialchoicepeaks_protect"></a>

### The middle candidate on the shared axis

[Scope and interpretation](Audit.md#phillibsocialchoicepeaks_protect)

**Earlier basis**  pp. 29–30, single-peaked preferences and the majority ordering

**Passage**  [black-1948](Bibliography.md#black-1948) · [Work](https://datalaundering.com/download/JofPE-1948-56-23-34.pdf) · Pp. 29–30, transitivity of majority decisions under single-peaked preferences, especially p. 30.

**Assessment**  Black’s transitivity result is reconstructed for three strict voters using absence of valleys on an ordered axis. The intermediate protection condition, last-place obstruction and transitivity proof for protected triples give a separate sufficient route. On unrestricted infinite agendas this yields no existence claim for a peak.

- **local** · [`SocialChoice.peaks_protect`](../PhilLib/Social/Domain.lean#L33) · [Implies](Graph.html#PhilLib.SocialChoice.peaks_protect)
- **local** · [`SocialChoice.last_obstruction`](../PhilLib/Social/Domain.lean#L50)
- **local** · [`SocialChoice.protected_order`](../PhilLib/Social/Domain.lean#L63) · [Implies](Graph.html#PhilLib.SocialChoice.protected_order)
- **adapted** · [`SocialChoice.peaks_order`](../PhilLib/Social/Domain.lean#L84) · [Implies](Graph.html#PhilLib.SocialChoice.peaks_order)

<a id="origin-phillibsocialchoicerange_iff"></a>

### Dictatorship within the attainable range

[Scope and interpretation](Audit.md#phillibsocialchoicerange_iff)

**Earlier basis**  Page 595, voting scheme corollary and its distinction between outcomes and alternatives.

**Passage**  [gibbard-1973](Bibliography.md#gibbard-1973) · [Work](https://kylewoodward.com/blog-data/pdfs/references/gibbard-econometrica-1973A.pdf) · Pp. 594–595, definition of voting schemes over alternatives Z with outcome set X and the corollary.

**Assessment**  Gibbard distinguishes the attainable outcomes from the larger set ranked in a ballot. PhilLib restricts to strict orders and computes the top choice on the fixed range using a background ballot to extend reports. The reverse implication is included in the equivalence.

- **adapted** · [`SocialChoice.range_iff`](../PhilLib/Social/Range.lean#L91) · [Equivalent](Graph.html#PhilLib.SocialChoice.range_iff)

<a id="origin-phillibsocialchoicereduction"></a>

### Binary contests recover a social order

[Scope and interpretation](Audit.md#phillibsocialchoicereduction)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [gibbard-1973](Bibliography.md#gibbard-1973) · [Work](https://kylewoodward.com/blog-data/pdfs/references/gibbard-econometrica-1973A.pdf) · Section 3, pp. 596–601, promoted pairs, Assertions 2–4 and Corollary 3.

Promoted binary choices generate a social ordering. A triple tests its coherence. The resulting dictatorship yields control over the choice outcome.

**Assessment**  This reconstruction starts from onto monotone direct choice on strict ballots. It adapts the reduction, pairwise determination and totality, the triple argument for transitivity and the dictator conclusion. Swapping the order of naming a pair and transporting a winner between profiles are explicit implementation steps.

- **adapted** · [`SocialChoice.reduction`](../PhilLib/Social/Strategy.lean#L172)
- **local** · [`SocialChoice.duel_swap`](../PhilLib/Social/Strategy.lean#L114)
- **local** · [`SocialChoice.pair_win`](../PhilLib/Social/Strategy.lean#L119)
- **adapted** · [`SocialChoice.induced_iia`](../PhilLib/Social/Strategy.lean#L133)
- **adapted** · [`SocialChoice.induced_total`](../PhilLib/Social/Strategy.lean#L142)
- **adapted** · [`SocialChoice.promoted_win`](../PhilLib/Social/Strategy.lean#L149)
- **adapted** · [`SocialChoice.induced_trans`](../PhilLib/Social/Strategy.lean#L157)
- **adapted** · [`SocialChoice.top_of_monotone`](../PhilLib/Social/Strategy.lean#L190)

<a id="origin-phillibsocialchoicestrategy_iff_finite_changes"></a>

### Finite changes in an unrestricted electorate

[Scope and interpretation](Audit.md#phillibsocialchoicestrategy_iff_finite_changes)

**Local basis**  switch_list, Rises and Ballot.raise.

**Assessment**  The forward proof replaces one report at a time. In the reverse proof one intermediate ballot would have to preserve both the truthful choice and a strictly better outcome.

- **local** · [`SocialChoice.strategy_iff_finite_changes`](../PhilLib/Social/Strategy.lean#L245)
- **local** · [`SocialChoice.strategy_of_monotone`](../PhilLib/Social/Strategy.lean#L283)
- **local** · [`SocialChoice.strategy_iff_monotone`](../PhilLib/Social/Strategy.lean#L287)

<a id="origin-phillibsocialchoicestrict_iia_iff"></a>

### Both directions of the pair

[Scope and interpretation](Audit.md#phillibsocialchoicestrict_iia_iff)

**Earlier basis**  Condition 3, agreement of individual orderings on the available alternatives

**Context only**  [arrow-1950](Bibliography.md#arrow-1950) · [Work](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Condition 3, pp. 337–338, discussion of the pairwise choice and indifference (PDF p. 11).

**Assessment**  Arrow describes two strict directions and indifference. One bit recovers the opposite bit only on distinct alternatives in a strict order. The library proves agreement of the rule tests there and uses a local weak-ballot example to separate the report tests.

- **local** · [`SocialChoice.strict_iia_iff`](../PhilLib/Social/Domain.lean#L121) · [Equivalent](Graph.html#PhilLib.SocialChoice.strict_iia_iff)
- **local** · [`SocialChoice.weak_iia`](../PhilLib/Social/Domain.lean#L149) · [Strict](Graph.html#PhilLib.SocialChoice.weak_iia)

<a id="origin-phillibsocialchoiceswitch_list"></a>

### Raising a winner

[Scope and interpretation](Audit.md#phillibsocialchoiceswitch_list)

**Earlier basis**  Derivation from the stated model and the cited Lean premises.

**Passage**  [gibbard-1973](Bibliography.md#gibbard-1973) · [Work](https://kylewoodward.com/blog-data/pdfs/references/gibbard-econometrica-1973A.pdf) · Section 3, pp. 598–599, Assertion 1 and Corollaries 1–3.

The proof changes strategies successively and rules out a change favoring a supposedly dominated outcome. Its corollaries enforce unanimity and constrain the chosen alternative.

**Assessment**  The roll argument and winner monotonicity recast the deviation reasoning for direct ballots. The unanimous-top and efficiency results specialize the outcome argument. Forcing the winner into an arbitrary nonempty promoted set uses that local efficiency lemma.

- **adapted** · [`SocialChoice.switch_list`](../PhilLib/Social/Strategy.lean#L38)
- **adapted** · [`SocialChoice.strategy_monotone`](../PhilLib/Social/Strategy.lean#L67) · [Implies](Graph.html#PhilLib.SocialChoice.strategy_monotone)
- **adapted** · [`SocialChoice.unanimous_top`](../PhilLib/Social/Strategy.lean#L72)
- **adapted** · [`SocialChoice.efficient`](../PhilLib/Social/Strategy.lean#L84)
- **local** · [`SocialChoice.in_promoted`](../PhilLib/Social/Strategy.lean#L100)
