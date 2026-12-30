# Extending the theory register

[Theory register](Theories.md) · [Seven earlier entries](CoreRelations.md) · [Checks and limits](Fidelity.md) · [Offline relation graph](Graph.html)

The following 52 entries received their first scoped proofs in this pass. Select an entry for its definitions, evidence, remaining questions and diagrams. The example in each section illustrates a particular formal comparison. Several entries share the same model, so counting links separately for each position would overstate the number of distinct proofs.

| Area | Entries added | Modules | Named theorems | Indexed comparisons |
| --- | ---: | ---: | ---: | ---: |
| [Philosophy of mind](#mind) | 7 | 4 | 36 | 29 |
| [Philosophy of science](#science) | 6 | 5 | 41 | 30 |
| [Normative and applied ethics](#ethics) | 6 | 5 | 27 | 24 |
| [Metaethics](#metaethics) | 5 | 2 | 22 | 19 |
| [Political philosophy](#politics) | 4 | 3 | 21 | 19 |
| [Decision theory](#decision) | 3 | 3 | 21 | 11 |
| [Social choice theory](#social) | 2 | 3 | 36 | 9 |
| [Philosophy of mathematics](#mathematics) | 5 | 5 | 38 | 24 |
| [Philosophy of religion](#religion) | 3 | 3 | 23 | 16 |
| [Philosophy of action](#action) | 5 | 4 | 25 | 25 |
| [Aesthetics](#aesthetics) | 3 | 2 | 14 | 12 |
| [Philosophy of law](#law) | 3 | 2 | 18 | 18 |
| Total | 52 | 41 | 322 | 236 |

The figures count the new modules, including connections back to earlier entries such as [individual supervenience](Theories.md#topic-individual). The [seven core entries](CoreRelations.md) account for another four modules and 21 comparisons.

<a id="mind"></a>

## Philosophy of mind

[Substance dualism](Theories.md#topic-dualism) · [Physicalism](Theories.md#topic-physicalism) · [Mind–brain identity](Theories.md#topic-type-identity) · [Functionalism](Theories.md#topic-functionalism) · [Eliminative materialism](Theories.md#topic-eliminativism) · [Property dualism](Theories.md#topic-property-dualism) · [Mental causation](Theories.md#topic-mental-causation)

Physical causal closure, exclusion of distinct sufficient causes, and a distinct sufficient mental cause conflict at a fixed level of description. Each pair has a model.

[Comparison](Graph.html#PhilLib.Exclusion.exclusion_trilemma) · [Proof](../PhilLib/Mind/Exclusion.lean#L53) · [Guide](Empirical.md) · [Regression examples](../PhilLibTest/Empirical.lean)

<a id="science"></a>

## Philosophy of science

[Falsificationism](Theories.md#topic-falsification) · [Scientific realism](Theories.md#topic-scientific-realism) · [Constructive empiricism](Theories.md#topic-empiricism) · [Deductive-nomological explanation](Theories.md#topic-explanation) · [Inference to the best explanation](Theories.md#topic-inference-best) · [Graphical causal inference](Theories.md#topic-causal-graphs)

Having observations under both treatments globally can leave an entire stratum without observations for one treatment. The identification target here is the response in each stratum.

[Comparison](Graph.html#PhilLib.Science.Graph.overlap_strict) · [Proof](../PhilLib/Science/Graphs.lean#L119) · [Guide](Empirical.md) · [Regression examples](../PhilLibTest/Empirical.lean)

<a id="ethics"></a>

## Normative and applied ethics

[Consequentialism](Theories.md#topic-consequentialism) · [Act utilitarianism](Theories.md#topic-utilitarianism) · [Kantian deontology](Theories.md#topic-deontology) · [Contractualism](Theories.md#topic-contractualism) · [Virtue ethics](Theories.md#topic-virtue-ethics) · [Doctrine of double effect](Theories.md#topic-double-effect)

In the loan example a deceptive maxim depends on a practice of trust. A conflict with welfare maximization requires both the trust-loss premise and a specified payoff comparison.

[Comparison](Graph.html#PhilLib.UniversalLaw.welfare_conflict) · [Proof](../PhilLib/Ethics/UniversalLaw.lean#L61) · [Guide](Agency.md) · [Regression examples](../PhilLibTest/Agency.lean)

<a id="metaethics"></a>

## Metaethics

[Moral realism](Theories.md#topic-realism) · [Cognitivism](Theories.md#topic-cognitivism) · [Noncognitivism](Theories.md#topic-noncognitivism) · [Moral error theory](Theories.md#topic-error-theory) · [Expressivism](Theories.md#topic-expressivism)

Systematic falsity of all positive moral predications conflicts with success on at least one of them. A gap in a truth assignment is a different verdict from falsity.

[Comparison](Graph.html#PhilLib.MoralClaims.error_conflict) · [Proof](../PhilLib/Metaethics/Realism.lean#L109) · [Guide](Agency.md) · [Regression examples](../PhilLibTest/Agency.lean)

<a id="politics"></a>

## Political philosophy

[Political liberalism](Theories.md#topic-liberalism) · [Egalitarianism](Theories.md#topic-egalitarianism) · [Libertarian entitlement theory](Theories.md#topic-libertarianism) · [Justice as fairness](Theories.md#topic-rawls)

Three citizens may agree in pairs on a ground for a principle while no ground receives unanimous endorsement. This distinguishes two proposed tests of consensus.

[Comparison](Graph.html#PhilLib.Civic.pairwise_strict) · [Proof](../PhilLib/Politics/Liberties.lean#L60) · [Guide](Institutions.md) · [Regression examples](../PhilLibTest/Institutions.lean)

<a id="decision"></a>

## Decision theory

[Expected utility theory](Theories.md#topic-expected) · [Subjective expected utility](Theories.md#topic-subjective) · [Choice under risk and uncertainty](Theories.md#topic-risk)

The Ellsberg preferences violate sure-thing cancellation. The lower expectation over two possible urn compositions realizes them.

[Comparison](Graph.html#PhilLib.Decision.Urn.sure_conflict) · [Proof](../PhilLib/Decision/Ambiguity.lean#L141) · [Guide](Choice.md) · [Regression examples](../PhilLibTest/Choice.lean)

<a id="social"></a>

## Social choice theory

[Arrow impossibility theorem](Theories.md#topic-arrow) · [Gibbard–Satterthwaite theorem](Theories.md#topic-gibbard)

With at least three attainable outcomes, a resolute rule on all strict ballots of a finite electorate is strategy-proof exactly when one fixed voter gets their best attainable outcome. The proof reduces the full-range case to Arrow.

[Comparison](Graph.html#PhilLib.SocialChoice.range_iff) · [Proof](../PhilLib/Social/Range.lean#L91) · [Guide](Choice.md) · [Regression examples](../PhilLibTest/Choice.lean)

<a id="mathematics"></a>

## Philosophy of mathematics

[Logicism](Theories.md#topic-logicism) · [Formalism](Theories.md#topic-formalism) · [Mathematical intuitionism](Theories.md#topic-intuitionism) · [Mathematical structuralism](Theories.md#topic-structuralism) · [Mathematical Platonism](Theories.md#topic-platonism)

For fully generated simply infinite systems the base and successor determine a unique isomorphism. Full generation carries a stronger requirement than a first-order axiom scheme.

[Comparison](Graph.html#PhilLib.Positions.categorical) · [Proof](../PhilLib/PhilosophyOfMathematics/Positions.lean#L92) · [Guide](Institutions.md) · [Regression examples](../PhilLibTest/Institutions.lean)

<a id="religion"></a>

## Philosophy of religion

[Cosmological arguments](Theories.md#topic-cosmological) · [Arguments from design](Theories.md#topic-teleological) · [Problem of evil](Theories.md#topic-evil)

The specified knowledge, ability and prevention policy conflict with a gratuitous evil. An evil accompanied by a sufficient reason for permission fits a separate model.

[Comparison](Graph.html#PhilLib.Evil.gratuitous_conflict) · [Proof](../PhilLib/Religion/Evil.lean#L76) · [Guide](Empirical.md) · [Regression examples](../PhilLibTest/Empirical.lean)

<a id="action"></a>

## Philosophy of action

[Intention](Theories.md#topic-intention) · [Reasons and action explanation](Theories.md#topic-reasons) · [Moral responsibility](Theories.md#topic-responsibility) · [Agent causation](Theories.md#topic-action-causation) · [Free will and determinism](Theories.md#topic-determinism)

When ownership of the actual process is stipulated, an idle controller separates a source condition from that condition combined with alternative possibilities.

[Comparison](Graph.html#PhilLib.Histories.source_strict) · [Proof](../PhilLib/Action/Histories.lean#L109) · [Guide](Agency.md) · [Regression examples](../PhilLibTest/Agency.lean)

<a id="aesthetics"></a>

## Aesthetics

[Definitions of art](Theories.md#topic-art) · [Aesthetic judgment](Theories.md#topic-judgment) · [Aesthetic value](Theories.md#topic-aesthetic-value)

Under the specified response model, disagreement about descriptions and disagreement in evaluation realize all four combinations.

[Comparison](Graph.html#PhilLib.Taste.disagreement_independent) · [Proof](../PhilLib/Aesthetics/Judgment.lean#L75) · [Guide](Institutions.md) · [Regression examples](../PhilLibTest/Institutions.lean)

<a id="law"></a>

## Philosophy of law

[Legal positivism](Theories.md#topic-positivism) · [Natural law theory](Theories.md#topic-natural-law) · [Legal interpretation](Theories.md#topic-legal-interpretation)

If the recognition rule incorporates a uniform qualifying condition, some enactments can meet the source test alone. Strictness also requires at least one enactment that passes both tests.

[Comparison](Graph.html#PhilLib.Recognition.pedigree_strict) · [Proof](../PhilLib/Law/Validity.lean#L42) · [Guide](Institutions.md) · [Regression examples](../PhilLibTest/Institutions.lean)
