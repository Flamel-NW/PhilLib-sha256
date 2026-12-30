# Classic thought experiments and countermodels

[Argument index](Concepts.md) · [Theorem attributions](Derivations.md) · [Case data](CaseStudies.json) · [Further countermodels](Countermodels.md) · [How to read the diagrams](GraphGuide.md)

The two Gettier arguments have separate records. Each entry distinguishes the original scenario, the proposition at issue, rival readings and changes made in the formal model. Source notes paraphrase the cited passages. Lean checks the consequences of the encoded premises. The fit between an encoding and its source remains open to independent review.

A comparison link gives its carrier and restrictions. A test link opens a compiled client example. A witness can refute an implication in the indicated class of models without deciding which class best captures the philosophical question.

- [Gettier I · The successful applicant](#case-gettier-one)
- [Gettier II · The Ford and the three cities](#case-gettier)
- [Fake Barn County](#case-barn)
- [Twin Earth](#case-twin-earth)
- [Newcomb’s problem](#case-newcomb)
- [Frankfurt’s standby controller](#case-frankfurt)
- [Gödel and Schmidt](#case-godel-schmidt)
- [Sleeping Beauty](#case-sleeping-beauty)
- [Mary’s room](#case-mary)
- [The Chinese room](#case-chinese-room)
- [The ship of Theseus](#case-theseus)

<a id="case-gettier-one"></a>

## Gettier I · The successful applicant

Smith expects Jones to be hired and has counted Jones’s ten coins. In fact Smith gets the job and, unbeknownst to him, has ten coins too. Smith’s conclusion concerns the successful candidate, whose identity his evidence gets wrong.

**Claim at issue**  Does justification together with true belief suffice for knowledge? The premise that Jones will win is false. Truth of the conclusion comes from a different person’s pocket.

**Key assumptions**  The evidence and belief alternatives satisfy the premise. The conclusion follows at every such world. AcceptedStep additionally records that Smith actually made and accepted this inference on that basis. Premise use and the event are explicit inputs. A separate model starts from justified belief in the premise and requires transfer only along accepted deductions.

**Competing reading**  A no-false-lemmas test rejects this inference regardless of which additional worlds count. A relevant-alternatives account asks whether a possible winner with the wrong number of coins has been ruled out.

**Changing the assumptions**  With nine coins in Smith’s pocket the accepted step survives but its conclusion fails. Without any extra alternatives the relevance test passes while the basis still fails the clean-premise test. Removing the act of deduction leaves modal support intact. In the least extension of the selective rule, withdrawing the step removes the justified belief in the conclusion. Other sources of justification could restore it.

**Scope**  The model encodes the evidence by the alternatives it supports. It neither derives warrant from the president’s testimony nor attributes either repair to Gettier. Evidence about the winner under a description need not support the corresponding claim about Smith by name.

### Primary passages

- Edmund L. Gettier (1963), [Is Justified True Belief Knowledge?](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf), p. 121, analysis (a) and two preliminaries, and p. 122, Case I, (d)–(e). Gettier suggests that the company president assured Smith of Jones’s appointment and that Smith counted Jones’s coins ten minutes earlier. Smith draws the conclusion about whoever gets the job. Gettier requires acceptance on the basis of the deduction and allows justification for a false premise. [Record](Bibliography.md#gettier-1963)

### Checked results

[Argument and interpretation groups](Concepts.md#case-gettier-one)

- [`FalseLemmas.step_jtb`](../PhilLib/Epistemology/FalseLemmas.lean#L207)
- [`FalseLemmas.least_basis`](../PhilLib/Epistemology/FalseLemmas.lean#L192)
- [`FalseLemmas.Job.description_only`](../PhilLib/Epistemology/FalseLemmas.lean#L215)
- [`FalseLemmas.Job.vary_count`](../PhilLib/Epistemology/FalseLemmas.lean#L227)
- [`FalseLemmas.Job.case_one`](../PhilLib/Epistemology/FalseLemmas.lean#L97)
- [`FalseLemmas.Job.relevant_iff`](../PhilLib/Epistemology/FalseLemmas.lean#L106)
- [`FalseLemmas.augmentation_strict`](../PhilLib/Epistemology/FalseLemmas.lean#L156) · [Strict](Graph.html#PhilLib.FalseLemmas.augmentation_strict)

### Tests and variations

- [The modal test still passes when there was no actual deduction.](../PhilLibTest/ClassicCases.lean#L15)
- [Without full closure, withdrawing the sole accepted step can remove warrant.](../PhilLibTest/ClassicCases.lean#L21)
- [The inference survives a change to Smith's pocket but its truth does not.](../PhilLibTest/ClassicCases.lean#L35)
- [With no additional alternative the same false basis passes the relevance test.](../PhilLibTest/ClassicCases.lean#L42)

<a id="case-gettier"></a>

## Gettier II · The Ford and the three cities

Smith accepts three disjunctions. Each says Jones owns a Ford or Brown is in a city Smith picked at random. The cities are Boston, Barcelona and Brest-Litovsk. Jones owns no Ford. Only the Barcelona disjunction happens to be true.

**Claim at issue**  Is a true disjunction known just because it was competently deduced from a justified belief? The evidence for ownership is unrelated to what makes this disjunction true.

**Key assumptions**  The support relations admit ownership worlds. Smith accepts the three named deductions. Rental and nonownership are separate facts at the actual world. Knowledge in the modal reconstruction also requires truth across the designated relevant alternatives.

**Competing reading**  On the causal reading a letter can connect the location to the belief. The relevance model can independently vary which alternatives matter. These tests track different features of the case.

**Changing the assumptions**  Admitting an additional nonowner world with Brown in Boston defeats the Barcelona knowledge test. Excluding all extra worlds restores it. In the separate causal test, removing only the edge to the letter breaks the appropriate path while preserving true belief. Even with only the three accepted steps, every permitted extension contains the justified true belief about Barcelona. The least one omits the residual disjunction, which full closure would include.

**Scope**  The three-world Ford abstraction preserves ownership and the Barcelona disjunction. It can forget rental and Brown’s location when ownership holds. The causal path is a separate model with other links fixed, without a theory of postal reliability. The selective test uses justified belief as one predicate. The judgment that Smith lacks knowledge still requires a separate criterion.

### Primary passages

- Edmund L. Gettier (1963), [Is Justified True Belief Knowledge?](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf), pp. 122–123, Case II, (f) and disjunctions (g)–(i). Jones’s earlier Fords and his present offer of a ride support ownership. Smith has no idea where Brown is. He deduces and accepts three disjunctions. The car is rented and Brown is in Barcelona by coincidence. [Record](Bibliography.md#gettier-1963)
- Alvin Goldman (1967), [A Causal Theory of Knowing](https://www.joelvelasco.net/teaching/4330/goldman67-causaltheory.pdf), pp. 357–358, the Ford case and the postmarked letter. Goldman contrasts the missing causal connection with a route through evidence from Barcelona. His example motivates varying the link from the location fact to the evidence. [Record](Bibliography.md#goldman-1967)

### Checked results

[Argument and interpretation groups](Concepts.md#case-gettier)

- [`FalseLemmas.Cities.three_inferences`](../PhilLib/Epistemology/FalseLemmas.lean#L299)
- [`FalseLemmas.least_basis`](../PhilLib/Epistemology/FalseLemmas.lean#L192)
- [`FalseLemmas.Cities.selective_case`](../PhilLib/Epistemology/FalseLemmas.lean#L266)
- [`FalseLemmas.Cities.selective_strict`](../PhilLib/Epistemology/FalseLemmas.lean#L274) · [Strict](Graph.html#PhilLib.FalseLemmas.Cities.selective_strict)
- [`FalseLemmas.Cities.knowledge_iff`](../PhilLib/Epistemology/FalseLemmas.lean#L309)
- [`FalseLemmas.Cities.collapse_preserves`](../PhilLib/Epistemology/FalseLemmas.lean#L328)
- [`FalseLemmas.step_jtb`](../PhilLib/Epistemology/FalseLemmas.lean#L207)
- [`Gettier.Ford.lucky_truth`](../PhilLib/Epistemology/Gettier.lean#L126)
- [`Gettier.Ford.not_known`](../PhilLib/Epistemology/Gettier.lean#L131)
- [`Epistemology.ford_strict`](../PhilLib/Epistemology/Closure.lean#L51) · [Strict](Graph.html#PhilLib.Epistemology.ford_strict)
- [`CausalKnowledge.report_iff`](../PhilLib/Epistemology/CausalKnowledge.lean#L137) · [Equivalent](Graph.html#PhilLib.CausalKnowledge.report_iff)

### Tests and variations

- [One basis, three accepted disjunctions, just one true at the actual world.](../PhilLibTest/ClassicCases.lean#L52)
- [The residual location is possible and its disjunction supported, yet never selected.](../PhilLibTest/ClassicCases.lean#L68)
- [Every permitted extension contains the lucky belief even under selective transfer.](../PhilLibTest/ClassicCases.lean#L75)
- [Relevance alone switches the verdict without changing the supported premise.](../PhilLibTest/ClassicCases.lean#L81)
- [Rental and ownership can coincide. The coarse world then forgets Brown's location.](../PhilLibTest/ClassicCases.lean#L88)
- [A postmarked letter can link the Barcelona fact to the belief. Disconnect only that first edge to represent reliance on the unrelated ride.](../PhilLibTest/ClassicCases.lean#L100)

<a id="case-barn"></a>

## Fake Barn County

A competent traveler correctly identifies a barn from the road. In the new district, convincing façades would normally elicit the same report. The threat comes from the surroundings even before any actual encounter with a fake.

**Claim at issue**  Can a true, directly supported belief without a false inferential premise still fail as perceptual knowledge? A test over used premises passes vacuously here.

**Key assumptions**  The actual object is a barn and the rival is a façade. A fixed report rule operates on a projection of the percept. Defeat requires a relevant rival with the same operative cues. The actual barn must also be recognized.

**Competing reading**  The no-false-lemmas repair tests the basis of an inference. A discrimination account also asks whether nearby alternatives would be confused. A different pixel need not be a different operative cue.

**Changing the assumptions**  Keep the reports fixed but exclude the façade from relevance and the adverse verdict disappears. Keep the façade relevant but supply a diagnostic cue and discrimination succeeds. Suppressing all affirmative responses fails even in a safe district.

**Scope**  This is a two-object recognition test. Frequency, distance, causal salience and the choice of relevant rivals are inputs. Goldman’s broader account of perceptual knowledge is outside the equivalence.

### Primary passages

- Alvin I. Goldman (1976), [Discrimination and Perceptual Knowledge](https://joelvelasco.net/teaching/4330/goldman76-discrimination.pdf), pp. 772–773, Henry, p. 777 on relevance, p. 783 on perceptual equivalence and pp. 785–786 on (3C). Henry is looking at a genuine barn and has not yet seen a replica. Goldman distinguishes causally operative features from other aspects of a percept and leaves the selection of relevant alternatives open. [Record](Bibliography.md#goldman-1976)

### Checked results

[Argument and interpretation groups](Concepts.md#case-barn)

- [`FalseLemmas.Barn.cue_reduction`](../PhilLib/Epistemology/FalseLemmas.lean#L358) · [Equivalent](Graph.html#PhilLib.FalseLemmas.Barn.cue_reduction)
- [`FalseLemmas.Barn.direct`](../PhilLib/Epistemology/FalseLemmas.lean#L143)
- [`FalseLemmas.Barn.relevant_iff`](../PhilLib/Epistemology/FalseLemmas.lean#L147)
- [`FalseLemmas.independent_checks`](../PhilLib/Epistemology/FalseLemmas.lean#L162) · [Independent](Graph.html#PhilLib.FalseLemmas.independent_checks)

### Tests and variations

- [Incidental differences can leave every causally salient cue unchanged.](../PhilLibTest/ClassicCases.lean#L128)
- [A new diagnostic cue changes the classification while the facade remains nearby.](../PhilLibTest/ClassicCases.lean#L135)

<a id="case-twin-earth"></a>

## Twin Earth

In 1750 the two speakers use “water” in matching narrow psychological states. The local liquid on Earth is H₂O. Its superficially indistinguishable counterpart is XYZ.

**Claim at issue**  Can narrow state determine meaning if meaning fixes extension across both uses? The extension difference challenges the conjunction of the two principles.

**Key assumptions**  A common sample domain includes lake water, rain and XYZ. The respective local exemplars are representative. A common classifier determines which samples belong with each exemplar. Meaning assignments remain free.

**Competing reading**  One may preserve an internal meaning code while allowing extension to depend on the local environment. Descriptions with changing bearers illustrate that logical option. Their behavior does not by itself settle the semantics of “water”.

**Changing the assumptions**  Group by chemistry and rain belongs with the lake while XYZ does not. Group by appearance alone and the extension contrast disappears. Keep chemistry and fix one meaning code across uses and the cross-use extension principle fails.

**Scope**  Equality of a single narrow state abstracts from rival psychological criteria. The toy classifier supplies a sameness relation. It leaves the underlying chemistry, acquisition, anomalous samples and division of linguistic labor unexplained.

### Primary passages

- Hilary Putnam (1973), [Meaning and Reference](https://www.thatmarcusfamily.org/philosophy/Course_Websites/Intuitions_F09/Readings/Putnam_Meaning_Reference.pdf), pp. 700–703, assumptions (1) and (2), the two Oscars in 1750 and the same-liquid relation. Speakers can match psychologically in the narrow sense and defer to their local samples despite ignorance of the underlying chemistry. The classification of samples as the same liquid depends on the kind of substance involved. [Record](Bibliography.md#putnam-1973)
- David J. Chalmers (2012), [Twenty-First Excursus: Twin-Earthability and Internalism](https://consc.net/books/ctw/excursus21.pdf), Twenty-First Excursus, §1(i), discussion of extensions and intensions, and §2. Chalmers distinguishes standards for being twins and the scope of what their matching states determine. A difference in extension need not alone settle a claim about shared intension. [Record](Bibliography.md#chalmers-twins)

### Checked results

[Argument and interpretation groups](Concepts.md#case-twin-earth)

- [`Language.Externalism.Water.extension_iff`](../PhilLib/Language/Externalism.lean#L176)
- [`Language.Externalism.Water.twin_iff`](../PhilLib/Language/Externalism.lean#L189) · [Equivalent](Graph.html#PhilLib.Language.Externalism.Water.twin_iff)
- [`Language.Externalism.Water.chemical_variation`](../PhilLib/Language/Externalism.lean#L206)
- [`Language.Externalism.twin_trilemma`](../PhilLib/Language/Externalism.lean#L98) · [Trilemma](Graph.html#PhilLib.Language.Externalism.twin_trilemma)
- [`Language.Externalism.descriptive_twins`](../PhilLib/Language/Externalism.lean#L138) · [Separates](Graph.html#PhilLib.Language.Externalism.descriptive_twins)

### Tests and variations

- [Agreement about the appearance of all samples hides a difference picked up by chemistry.](../PhilLibTest/ClassicCases.lean#L145)
- [The extension difference alone is compatible with using a constant meaning code.](../PhilLibTest/ClassicCases.lean#L150)

<a id="case-newcomb"></a>

## Newcomb’s problem

A predictor puts $1,000,000 in the opaque box exactly when it forecasts taking that box alone. The agent can take it alone or add a transparent box containing $1,000. The prediction is believed highly reliable.

**Claim at issue**  Which comparisons survive changing the act while holding the forecast fixed, and what changes if one holds the correctness of the prediction fixed?

**Key assumptions**  The binary forecast fixes the contents. Higher dollar payoffs are preferred and expected values use linear utility. The conditional table has equally weighted nonempty rows. A common weighting of correct and incorrect predictions further assumes equal hit rates conditional on either act.

**Competing reading**  With the same contents, taking both always gains the bonus. Conditional on the act, a reliable predictor can make the opaque prize sufficiently more likely for one-boxers to reverse the expected-payoff comparison.

**Changing the assumptions**  A prediction made after the choice from unchanged earlier data still gives the same bonus gain. Holding correctness fixed instead switches the forecast when the act changes. One box wins on a hit and both win on a miss. With the standard stakes, 999 hits per 1,000 yield a reversal while 1,001 per 2,000 give an evidential tie.

**Scope**  The numerical rates are test inputs. The binary forecast omits Nozick’s separate rule for anticipated randomization. The model compares payoffs under specified dependencies and leaves the normative choice between rules open.

### Primary passages

- Robert Nozick (1969), [Newcomb’s Problem and Two Principles of Choice](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf), Nozick (1969), pp. 114–116, pp. 132–133 (variants 1–2 and cell III), pp. 143–144 nn. 1, 6 and 8. Nozick presents both arguments, returns to influence in two delayed versions and favors dominance in cell III. His notes distinguish partitions by box contents and by prediction accuracy. [Record](Bibliography.md#nozick-1969)

### Checked results

[Argument and interpretation groups](Concepts.md#case-newcomb)

- [`Newcomb.forecast_payoff`](../PhilLib/Decision/Newcomb.lean#L244)
- [`Newcomb.bonus_iff_fixed_forecast`](../PhilLib/Decision/Newcomb.lean#L251)
- [`Newcomb.delayed_gain`](../PhilLib/Decision/Newcomb.lean#L259)
- [`Newcomb.recover_forecast`](../PhilLib/Decision/Newcomb.lean#L273)
- [`Newcomb.correctness_crossing`](../PhilLib/Decision/Newcomb.lean#L279)
- [`Newcomb.correctness_value`](../PhilLib/Decision/Newcomb.lean#L288)
- [`Newcomb.both_partitions_iff`](../PhilLib/Decision/Newcomb.lean#L299)
- [`Newcomb.reversal_iff`](../PhilLib/Decision/Newcomb.lean#L127) · [Equivalent](Graph.html#PhilLib.Newcomb.reversal_iff)
- [`Newcomb.recommendation_conflict`](../PhilLib/Decision/Newcomb.lean#L180) · [Conflict](Graph.html#PhilLib.Newcomb.recommendation_conflict)
- [`ConditionalChoice.mechanism_reversal`](../PhilLib/Decision/ConditionalChoice.lean#L145) · [Reversal](Graph.html#PhilLib.ConditionalChoice.mechanism_reversal)

### Tests and variations

- [Recover the intervention payoff from the forecast and its correctness.](../PhilLibTest/DecisionCases.lean#L72)
- [A delayed prediction from fixed data preserves the thousand-dollar gain.](../PhilLibTest/DecisionCases.lean#L79)
- [Fixing correctness when varying the act changes the forecast in both columns.](../PhilLibTest/DecisionCases.lean#L85)
- [Two boxes fail to dominate on the correctness partition.](../PhilLibTest/DecisionCases.lean#L92)
- [The hit-weighted payoff agrees with the evidential calculation.](../PhilLibTest/DecisionCases.lean#L97)
- [Strong symmetric accuracy precludes identical filling rates.](../PhilLibTest/DecisionCases.lean#L104)
- [At 999 hits in 1,000 the two decision rules reverse.](../PhilLibTest/DecisionCases.lean#L110)
- [Strictly better than chance can still give an exact evidential tie.](../PhilLibTest/DecisionCases.lean#L116)

<a id="case-frankfurt"></a>

## Frankfurt’s standby controller

Black wants Jones to act in a particular way. He watches for a sign of a contrary inclination and can force the outcome. Jones acts as Black wishes without intervention.

**Claim at issue**  Does responsibility require the possibility of a different action? With alternatives individuated by final outcomes, a reliable controller prevents that difference.

**Key assumptions**  The actual signal triggers no intervention. An intervention secures the target. The comparison assumes responsibility in the open case and preservation of that verdict when the idle controller is added. It never derives responsibility from nonintervention alone.

**Competing reading**  A finer test counts a different route to the same outcome. A defender of alternate possibilities may instead reject transfer of responsibility or doubt that a prior sign infallibly predicts a free decision.

**Changing the assumptions**  A missed warning permits a different final act. With reliable detection, responsibility in the open case, transfer and the outcome version of PAP have pairwise models but no common model. The route test permits both positive attributions.

**Scope**  An inclination is a signal in a binary policy. The two verdicts do not measure degrees of blame. The route flag alone cannot show that a difference is morally relevant or under the agent’s control. The two actual histories are interpreted as having the same reasons. The policy itself records no reasons.

### Primary passages

- Harry G. Frankfurt (1969), [Alternate Possibilities and Moral Responsibility](https://personal.lse.ac.uk/ROBERT49/teaching/ph103/pdf/Frankfurt1969.pdf), pp. 835–836, Jones₄ and Black, including n. 3 on predicting a choice. Black is ready to intervene before a contrary decision. Jones acts for his own reasons. Frankfurt asks why the presence of this idle mechanism should change an otherwise favorable responsibility judgment. [Record](Bibliography.md#frankfurt-1969)
- Justin A. Capes and Philip Swenson (2017), [Frankfurt cases: the fine-grained response revisited](https://philpapers.org/archive/CAPFCT.pdf), pp. 968–970, the fine-grained response and doing something on one’s own. The objection considers a finer description of what the agent is responsible for. Distinguishing acting on one’s own from acting through interference need not posit two action tokens. [Record](Bibliography.md#capes-swenson-2017)

### Checked results

[Argument and interpretation groups](Concepts.md#case-frankfurt)

- [`Agency.missed_alarm_iff`](../PhilLib/Ethics/Alternatives.lean#L132)
- [`Agency.standby_trilemma`](../PhilLib/Ethics/Alternatives.lean#L144) · [Trilemma](Graph.html#PhilLib.Agency.standby_trilemma)
- [`Agency.routes_compatible`](../PhilLib/Ethics/Alternatives.lean#L156)
- [`Agency.frankfurt`](../PhilLib/Ethics/Alternatives.lean#L81)
- [`Agency.pap_conflict`](../PhilLib/Ethics/Alternatives.lean#L108) · [Conflict](Graph.html#PhilLib.Agency.pap_conflict)
- [`Agency.eligible_conflict_iff`](../PhilLib/Ethics/Alternatives.lean#L119)

### Tests and variations

- [Both devices leave the actual action alone. Only the second misses an adverse signal.](../PhilLibTest/ClassicCases.lean#L161)
- [Preserve both attributions while requiring only an alternative route.](../PhilLibTest/ClassicCases.lean#L169)

<a id="case-godel-schmidt"></a>

## Gödel and Schmidt

In Kripke’s fiction Schmidt discovers the incompleteness of arithmetic. Gödel obtains the manuscript and receives the credit. A learner hears the name “Gödel” and associates only the discovery with it.

**Claim at issue**  Does the learner refer to the unique discoverer, Schmidt, or inherit the teacher’s reference to Gödel? How does each reading evaluate the learner’s claim that Gödel made the discovery?

**Key assumptions**  The initial naming picks out Gödel. Both readings accept a teacher’s borrowing. One also treats the learner’s borrowing as successful. The other requires a unique satisfier of one description at the learner’s use. Discovery and public credit are separate facts.

**Competing reading**  The discovery rule assigns Schmidt and makes the learner’s claim true. The successful relay assigns Gödel and makes the claim false. A learner who deliberately fixes a new use by the discovery can refer to Schmidt.

**Changing the assumptions**  Describing the person who receives public credit restores agreement until credit shifts to Schmidt. If nobody discovers the result, the descriptive test lacks an assignment while the relay continues to name Gödel.

**Scope**  The successful borrowing is an input. The model supplies no criterion for choosing successful links, deriving public attribution from utterances or weighting a cluster of descriptions. The imagined manuscript history makes no claim about actual authorship.

### Primary passages

- Saul A. Kripke (1980), [Naming and Necessity (lectures I and II)](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf), Kripke (1980), Lecture II, pp. 83–84, 85 n. 36, 86–87, 88–89, 91 and 96–97. Kripke asks whether a mistaken description transfers reference to the actual discoverer. He distinguishes deliberate private naming from ordinary transmission and cautions that a causal connection alone may fail. [Record](Bibliography.md#kripke-1980)

### Checked results

[Argument and interpretation groups](Concepts.md#case-godel-schmidt)

- [`Language.GodelSchmidt.common_history`](../PhilLib/Language/GodelSchmidt.lean#L61)
- [`Language.GodelSchmidt.learner_origin`](../PhilLib/Language/GodelSchmidt.lean#L70)
- [`Language.GodelSchmidt.relay_iff`](../PhilLib/Language/GodelSchmidt.lean#L75)
- [`Language.GodelSchmidt.description_iff`](../PhilLib/Language/GodelSchmidt.lean#L90)
- [`Language.GodelSchmidt.agreement_iff`](../PhilLib/Language/GodelSchmidt.lean#L108)
- [`Language.GodelSchmidt.conflict_iff`](../PhilLib/Language/GodelSchmidt.lean#L122)
- [`Language.GodelSchmidt.discovery_conflict`](../PhilLib/Language/GodelSchmidt.lean#L139) · [Conflict](Graph.html#PhilLib.Language.GodelSchmidt.discovery_conflict)
- [`Language.GodelSchmidt.opposite_verdicts`](../PhilLib/Language/GodelSchmidt.lean#L146)
- [`Language.GodelSchmidt.public_credit`](../PhilLib/Language/GodelSchmidt.lean#L157)
- [`Language.GodelSchmidt.no_discoverer`](../PhilLib/Language/GodelSchmidt.lean#L200)
- [`Language.GodelSchmidt.fresh_naming_iff`](../PhilLib/Language/GodelSchmidt.lean#L171)
- [`Language.Transmission.mistaken_borrower`](../PhilLib/Language/Transmission.lean#L124) · [Conflict](Graph.html#PhilLib.Language.Transmission.mistaken_borrower)
- [`Language.Transmission.descriptive_agreement`](../PhilLib/Language/Transmission.lean#L97) · [Equivalent](Graph.html#PhilLib.Language.Transmission.descriptive_agreement)

### Tests and variations

- [Successful borrowing fixes both later users.](../PhilLibTest/IdentityCases.lean#L83)
- [Dropping the final borrowing permits reference to Schmidt.](../PhilLibTest/IdentityCases.lean#L90)
- [Relay and discovery readings disagree about the learner’s referent.](../PhilLibTest/IdentityCases.lean#L97)
- [Public credit agrees with the relay despite misattribution.](../PhilLibTest/IdentityCases.lean#L105)
- [A fresh naming by discovery can refer to Schmidt.](../PhilLibTest/IdentityCases.lean#L112)
- [An empty description fails to root a fresh naming.](../PhilLibTest/IdentityCases.lean#L118)
- [A nonunique description cannot fix a unique referent.](../PhilLibTest/IdentityCases.lean#L129)

<a id="case-sleeping-beauty"></a>

## Sleeping Beauty

A fair toss produces one brief awakening on Heads and two on Tails. Memory erasure makes the Monday and Tuesday awakenings indistinguishable. H₁ is Heads on Monday. T₁ and T₂ are Monday and Tuesday within the same Tails trial.

**Claim at issue**  At which stage should Beauty assign one half to Heads, and how does learning that today is Monday constrain the waking probabilities?

**Key assumptions**  Sunday assigns equal mass to the toss outcomes. Waking weights h, t and u on H₁, T₁ and T₂ are nonnegative integers with h + t positive. Learning Monday conditions on H₁ or T₁, so the Heads fraction changes from h/(h + t + u) to h/(h + t). Both authors accept t = u.

**Competing reading**  Elga places the fair half after the Monday announcement, yielding waking weights proportional to (1, 1, 1). Lewis preserves the fair half on awakening, yielding (2, 1, 1) and a Monday probability of two thirds.

**Changing the assumptions**  With unequal Tails weights, (1, 1, 2) gives a waking quarter and a Monday half. Both stages can give one half together exactly when h = t and u = 0. Positive Tuesday weight rules out that combination even without Tails symmetry.

**Scope**  The model encodes the numerical implications of the competing premises. It does not derive the relevance of self-location, the admissibility of chance information or invariance under changing the timing of the toss. Zero Tuesday weight is a boundary test.

### Primary passages

- Adam Elga (2000), [Self-locating belief and the Sleeping Beauty problem](https://www.princeton.edu/~adame/papers/sleeping/sleeping.html), Elga (2000), Analysis 60(2), pp. 143–147, §§1–2, especially the two toss timings and conditioning on Tails and Monday. Elga distinguishes three awakenings, gives equal weight to the Tails locations and considers a fair toss after the first awakening to motivate one half upon learning Monday. [Record](Bibliography.md#elga-2000)
- David Lewis (2001), [Sleeping Beauty: reply to Elga](https://andrewmbailey.com/dkl/Sleeping_Beauty.pdf), Lewis (2001), Analysis 61(3), pp. 171–175, §§1–5, particularly (1)–(6), (E1)–(E5) and (L1)–(L6). Lewis shares the Tails symmetry and Monday update. He takes the centered evidence on awakening to be irrelevant to the toss, retains the Sunday half and derives two thirds after the announcement. [Record](Bibliography.md#lewis-2001)

### Checked results

[Argument and interpretation groups](Concepts.md#case-sleeping-beauty)

- [`SleepingBeauty.waking_coherent`](../PhilLib/Decision/SleepingBeauty.lean#L69)
- [`SleepingBeauty.monday_update`](../PhilLib/Decision/SleepingBeauty.lean#L77)
- [`SleepingBeauty.heads_rates`](../PhilLib/Decision/SleepingBeauty.lean#L98)
- [`SleepingBeauty.monday_increase_iff`](../PhilLib/Decision/SleepingBeauty.lean#L109)
- [`SleepingBeauty.fair_weights`](../PhilLib/Decision/SleepingBeauty.lean#L128)
- [`SleepingBeauty.elga_iff`](../PhilLib/Decision/SleepingBeauty.lean#L137)
- [`SleepingBeauty.lewis_iff`](../PhilLib/Decision/SleepingBeauty.lean#L149)
- [`SleepingBeauty.both_halves_iff`](../PhilLib/Decision/SleepingBeauty.lean#L161)
- [`SleepingBeauty.waking_trilemma`](../PhilLib/Decision/SleepingBeauty.lean#L168) · [Trilemma](Graph.html#PhilLib.SleepingBeauty.waking_trilemma)
- [`SleepingBeauty.positive_tuesday_conflict`](../PhilLib/Decision/SleepingBeauty.lean#L179) · [Conflict](Graph.html#PhilLib.SleepingBeauty.positive_tuesday_conflict)

### Tests and variations

- [Tails awakenings share a toss outcome but differ in day.](../PhilLibTest/DecisionCases.lean#L16)
- [Learning Monday eliminates Tuesday.](../PhilLibTest/DecisionCases.lean#L20)
- [Monday fairness and Tails symmetry imply a waking third.](../PhilLibTest/DecisionCases.lean#L26)
- [Preservation of the prior and Tails symmetry give two thirds on Monday.](../PhilLibTest/DecisionCases.lean#L31)
- [With unequal Tails weights, a fair Monday can follow a waking quarter.](../PhilLibTest/DecisionCases.lean#L36)
- [A waking half can likewise lead to a Monday probability of four sevenths.](../PhilLibTest/DecisionCases.lean#L42)
- [The two half judgments coexist at zero Tuesday weight.](../PhilLibTest/DecisionCases.lean#L48)
- [Positive Tuesday weight makes the two judgments incompatible.](../PhilLibTest/DecisionCases.lean#L54)
- [Zero Heads weight prevents a strict increase.](../PhilLibTest/DecisionCases.lean#L59)

<a id="case-mary"></a>

## Mary’s room

Mary studies color vision using only black-and-white materials. Jackson asks what she learns on first seeing color. PhilLib uses the sight of a ripe tomato and holds fixed the acquisition of three abilities across the compared episodes.

**Claim at issue**  Does this learning show that some earlier fact about other people’s color vision falls outside the physical inventory?

**Key assumptions**  The comparisons preserve what Mary already knows and give her all three skills. Completeness covers prior physical facts. Informational physicalism classifies every represented fact as physical. A gain about others requires a fact already true before release.

**Competing reading**  Lewis’s ability hypothesis allows the new skills without a newly discovered fact about others. In the model Mary can know every earlier fact before release and still gain all three abilities.

**Changing the assumptions**  Recording Mary’s own first sight of red adds a fact without exposing any earlier gap. If she instead learns how red looked to others, either her physical education was incomplete or that fact falls outside the physical inventory.

**Scope**  The tomato example tracks a retinal response, the appearance of red to others and Mary’s own first experience. It takes fact identity and physical classification as inputs. It leaves open whether a new way of thinking about one fact counts as new information.

### Primary passages

- Frank Jackson (1982), [Epiphenomenal Qualia](https://courses.physics.illinois.edu/phys419/sp2021/Jackson1982_EpiphenomenalQualia.pdf), p. 127 on physical information and §I, p. 130 on Mary and the color monitor. Jackson gives Mary the physical information about color vision and asks whether her first experience of color reveals something missing from that information. [Record](Bibliography.md#jackson-1982)
- Frank Jackson (1986), [What Mary Didn’t Know](https://courses.grainger.illinois.edu/PHYS419/sp2021/Jackson1986_WhatMaryDidntKnow.pdf), §I, pp. 292–293, third clarification, and §II(i), pp. 293–294, claims (1′)–(3′) and the ability objection. The relevant ignorance concerns facts about other people that already held in the room. A new fact about Mary’s own first experience does not by itself reveal such ignorance. [Record](Bibliography.md#jackson-1986)
- David Lewis (1988), [What Experience Teaches](https://www.andrewmbailey.com/dkl/What_Experience_Teaches.pdf), 2004 reprint in There’s Something About Mary, ch. 5, pp. 77–78 on the captive scientist and pp. 98–102 on the ability hypothesis. Lewis describes remembering, imagining and recognizing experiences as abilities. He allows ordinary information to accompany these gains while disputing the need for a special kind of phenomenal information. [Record](Bibliography.md#lewis-experience-1988)

### Checked results

[Argument and interpretation groups](Concepts.md#case-mary)

- [`Mary.missing_fact`](../PhilLib/Mind/Mary.lean#L63)
- [`Mary.missed_not_prior`](../PhilLib/Mind/Mary.lean#L70)
- [`Mary.only_new_events`](../PhilLib/Mind/Mary.lean#L75)
- [`Mary.tomato_release`](../PhilLib/Mind/Mary.lean#L110)
- [`Mary.tomato_complete`](../PhilLib/Mind/Mary.lean#L118)
- [`Mary.tomato_prior`](../PhilLib/Mind/Mary.lean#L128)
- [`Mary.skills_only`](../PhilLib/Mind/Mary.lean#L138)
- [`Mary.knowledge_trilemma`](../PhilLib/Mind/Mary.lean#L163) · [Trilemma](Graph.html#PhilLib.Mary.knowledge_trilemma)
- [`Mary.prior_strict`](../PhilLib/Mind/Mary.lean#L151) · [Strict](Graph.html#PhilLib.Mary.prior_strict)

### Tests and variations

- [Any particular gain must concern a new fact under both inventory hypotheses.](../PhilLibTest/RoomCases.lean#L15)
- [Acquiring all three abilities need not enlarge factual knowledge.](../PhilLibTest/RoomCases.lean#L21)
- [Recording the occurrence of the first experience changes the fact count.](../PhilLibTest/RoomCases.lean#L28)
- [A gap in the education allows a new discovery even on a physical inventory.](../PhilLibTest/RoomCases.lean#L38)
- [Keeping the skill changes and event record fixed still leaves the classification of the newly learned fact open until completeness is added.](../PhilLibTest/RoomCases.lean#L49)

<a id="case-chinese-room"></a>

## The Chinese room

A person follows shape rules for a script, a restaurant story and a question about whether a customer ate. The two coded stories concern a burned hamburger and a pleased customer leaving a generous tip. The operator returns the expected answer in each case.

**Claim at issue**  If the operator follows the program without understanding the Chinese stories, does that also defeat program sufficiency for the entire system?

**Key assumptions**  The same formal rules apply with a ledger or with memorized records. The operator’s ignorance at both locations is a premise. The disputed transfer principle says that understanding by the internalized system would entail understanding by the person.

**Competing reading**  The systems reply can grant the operator’s ignorance while assigning understanding to the organized whole, even after internalization. This attribution rejects transfer.

**Changing the assumptions**  Memorizing the records preserves outputs on every finite input list. If transfer holds, ignorance after memorization refutes sufficiency for the system. Allowing the operator to understand after memorization removes that conflict.

**Scope**  The machine runs a two-story code. Matching two answers falls short of testing unrestricted conversation. Literal understanding remains an attribution, and the proof settles no empirical claim about minds or machines.

### Primary passages

- John R. Searle (1980), [Minds, Brains, and Programs](https://cse.buffalo.edu/~rapaport/Papers/Papers.by.Others/Searle/searle80-MindsBrainsProgs-BBS.pdf), pp. 417–418, restaurant stories and three batches of symbols, and p. 419, the systems reply and Searle’s internalization response. Searle distinguishes correct answers from following a specified program. He grants the operator both while denying understanding. The systems reply changes the bearer, and Searle responds by moving the records and calculations inside the person. [Record](Bibliography.md#searle-1980)

### Checked results

[Argument and interpretation groups](Concepts.md#case-chinese-room)

- [`ChineseRoom.rules_strict`](../PhilLib/Mind/ChineseRoom.lean#L111) · [Strict](Graph.html#PhilLib.ChineseRoom.rules_strict)
- [`ChineseRoom.room_runs`](../PhilLib/Mind/ChineseRoom.lean#L97)
- [`ChineseRoom.internalization`](../PhilLib/Mind/ChineseRoom.lean#L77)
- [`ChineseRoom.systems_trilemma`](../PhilLib/Mind/ChineseRoom.lean#L171) · [Trilemma](Graph.html#PhilLib.ChineseRoom.systems_trilemma)
- [`ChineseRoom.operator_failure`](../PhilLib/Mind/ChineseRoom.lean#L147)
- [`ChineseRoom.system_failure`](../PhilLib/Mind/ChineseRoom.lean#L152)
- [`ChineseRoom.systems_reply`](../PhilLib/Mind/ChineseRoom.lean#L162)

### Tests and variations

- [With no script, the shortcut answers a question that the rules leave blank.](../PhilLibTest/RoomCases.lean#L65)
- [The same internalized run can support different verdicts for the two bearers.](../PhilLibTest/RoomCases.lean#L73)
- [A transfer principle for memory alone does not settle the ledger case.](../PhilLibTest/RoomCases.lean#L82)

<a id="case-theseus"></a>

## The ship of Theseus

The Athenians keep a ship in service by replacing old planks. Hobbes adds a builder who saves the removed planks and reassembles them in their original order after the last replacement.

**Claim at issue**  Can each repair preserve numerical identity and the return of the original planks also suffice for identity, while two ships present together remain distinct?

**Key assumptions**  Each visit replaces one original plank in a fixed sequence. The model observes the completed repair and the reconstruction together. Ship labels can recur across dates. A separate constraint forbids sharing a label between distinct simultaneous stages.

**Competing reading**  Following the uninterrupted series of repairs selects the vessel in service. Tracking the same planks in the same slots selects the reconstruction. Neither successor relation alone forces an identification without a sufficiency premise.

**Changing the assumptions**  With repairs alone, two labelings disagree about survival and both respect the date constraint. Adding the reconstruction leaves every repair intact. Each pair of identity demands still has a model, but all three together force a collision.

**Scope**  The reconstruction uses any positive finite number of slots, one complete round of replacement and ideal preservation of the removed timber. It leaves seaworthiness, interruptions of use, functional continuity and competing accounts of ship identity open.

### Primary passages

- Plutarch, [Life of Theseus](https://lexundria.com/plut_thes/1.23.1/prr), Plutarch, Life of Theseus 23.1, translated by Bernadotte Perrin. The Athenians periodically replace old timbers. Plutarch records disagreement over whether the vessel remains the same. The account leaves the number and order of replacements open. [Record](Bibliography.md#plutarch-theseus)
- Thomas Hobbes (1655), [De Corpore (excerpt on identity)](https://rintintin.colorado.edu/~vancecd/phil1020/Hobbes.pdf), Hobbes (1655), De Corpore, part II, chapter 11, first paragraph of the excerpt on PDF p. 1. Hobbes imagines complete replacement and a second ship assembled from the saved planks in their original order. Accepting both claims to numerical identity would identify the two ships. [Record](Bibliography.md#hobbes-1655)

### Checked results

[Argument and interpretation groups](Concepts.md#case-theseus)

- [`Theseus.one_at_a_time`](../PhilLib/Metaphysics/Theseus.lean#L65)
- [`Theseus.repair_path`](../PhilLib/Metaphysics/Theseus.lean#L86)
- [`Theseus.repair_successor`](../PhilLib/Metaphysics/Theseus.lean#L102)
- [`Theseus.disjoint_hulls`](../PhilLib/Metaphysics/Theseus.lean#L73)
- [`Theseus.hull_inventory`](../PhilLib/Metaphysics/Theseus.lean#L124)
- [`Theseus.timber_exact`](../PhilLib/Metaphysics/Theseus.lean#L134)
- [`Theseus.timber_successor`](../PhilLib/Metaphysics/Theseus.lean#L154)
- [`Theseus.service_model`](../PhilLib/Metaphysics/Theseus.lean#L170)
- [`Theseus.timber_model`](../PhilLib/Metaphysics/Theseus.lean#L181)
- [`Theseus.repair_only`](../PhilLib/Metaphysics/Theseus.lean#L191)
- [`Theseus.reassembly_trilemma`](../PhilLib/Metaphysics/Theseus.lean#L201) · [Trilemma](Graph.html#PhilLib.Theseus.reassembly_trilemma)

### Tests and variations

- [One replacement changes the first slot and saves its plank.](../PhilLibTest/IdentityCases.lean#L16)
- [Each repair changes exactly one slot.](../PhilLibTest/IdentityCases.lean#L22)
- [Saving the old planks leaves the service history unchanged.](../PhilLibTest/IdentityCases.lean#L32)
- [Repair alone can preserve continuity without a later original-timber hull.](../PhilLibTest/IdentityCases.lean#L37)
- [Two admissible labelings disagree on survival after repairs.](../PhilLibTest/IdentityCases.lean#L46)
- [Original timber and uninterrupted service pick out different successors.](../PhilLibTest/IdentityCases.lean#L52)
- [Single occupancy and repair preservation exclude timber preservation.](../PhilLibTest/IdentityCases.lean#L65)
- [The timber labeling collides on empty simultaneous hulls.](../PhilLibTest/IdentityCases.lean#L70)
