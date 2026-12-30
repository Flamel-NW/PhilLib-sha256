# Six comparisons from the ontology review

The [individual readings](../catalog/fidelity/ontology.json) each pair a source passage with a particular indexed result in metaphysics, mind, mathematics or religion. Read the [scope notes](Audit.md) alongside the [Lean tests](../PhilLibTest/OntologyReview.lean). The six extensions below preserve the old theorems and vary the assumptions behind their interpretation.

## Can a foundation coexist with a regress?

[Schaffer, p. 376](https://philosophersannual.org/29articles/schafferonwhat.pdf) adds a condition on paths of grounding to strict ordering. Two ways of ruling out ungrounded derivative facts are worth distinguishing. One demands a fundamental ground somewhere below each such fact. The other requires well-foundedness.

In [RootedDescent](../PhilLib/Metaphysics/RootedDescent.lean), zero grounds each positive integer, and every larger positive integer grounds every smaller positive integer. The relation is irreflexive and transitive. One can move from 1 directly to its fundamental ground 0 or keep choosing 2, 3, 4 and so on. `Grounding.founded_strict` proves the strict implication from well-foundedness to the existence of such a foundation among strict orders on the natural numbers.

## Is an exposed difference enough for causal membership?

[Halpern, §2](https://arxiv.org/pdf/1505.00162) distinguishes changes to background conditions, fixing variables at their actual values, and minimality of the cause. [CauseMembership](../PhilLib/Metaphysics/CauseMembership.lean) studies two independently manipulable inputs with no intermediate variables. We assume that the candidate input X and the outcome are both true.

* `Alone` requires that changing X alone defeats the outcome.
* `Part` also admits X as a member of a minimal joint cause. Changing both inputs can defeat the outcome, while neither can do so alone at any admissible alternative value.
* `Contrast` asks whether some setting of Z makes the outcome track X.

`CauseMembership.binary_iff` recovers the earlier contingency test as membership in a minimal cause for Boolean inputs. If X alone fails to make a difference, a setting exposing X must be the only alternative to the actual Z. A third setting can undo the equivalence.

| Z in `three` | Outcome if X is false | Outcome if X is true |
| --- | --- | --- |
| 0, actual | true | true |
| 1 | false | true |
| 2 | false | false |

Z set to 1 exposes X. Z set to 2 defeats the outcome by itself, so the pair fails minimality. `CauseMembership.three_strict` establishes strict implication from membership to contrast on this larger domain. The calculation leaves open what happens in structural models with intermediate variables.

## Can each world label its own physical profiles?

[Moyer, p. 3](https://www.uvm.edu/~mmmoyer/papers/WSG.pdf) distinguishes separate functions in each world from a common function. The conclusion of `Machine.functional_strong` already follows from applying one fixed labeling to physical states everywhere. The functional-role premise can be dropped for that conclusion.

[WorldLabels](../PhilLib/Mind/WorldLabels.lean) allows a different assignment in each world. `Supervenience.match_iff` requires agreement exactly on profiles that occur in both worlds. In `variable_labels` two worlds implement the very same latch. The first bit determines the mental label in each world, but the second world reverses the labels. This defeats cross-world determination by role. Conversely, `collapse_iff` says that weak determination entails strong determination for **all** Boolean verdicts exactly when no two distinct worlds share an observed profile. A more restricted stock of admissible verdicts could remove the counterexample.

## Which exceptions to causal exclusion matter?

[Kim, pp. 43–45](https://www.sfu.ca/~jillmc/Kim1989.pdf) considers the possibility of two sufficient causes. [CoCauses](../PhilLib/Mind/CoCauses.lean) lets an exception policy specify which distinct causes may both suffice for the same effect. Banning all exceptions recovers absolute exclusion.

`Exclusion.exception_iff` characterizes compatibility with a sufficient physical cause and a distinct sufficient nonphysical mental cause. Some distinct pair must be permitted in **both** orders, since the rule checks every ordered pair of sufficient causes. The converse constructs an episode by classifying the two causes accordingly. This freedom matters if the mental and physical classifications are fixed beforehand. The theorem leaves open which pairs really are independent.

## What must a mathematical practice explain?

[Benacerraf, p. 671](https://thatmarcusfamily.org/philosophy/Course_Websites/Readings/Benacerraf%20-%20Mathematical%20Truth.pdf) discusses a causal connection to the referents of a statement. `MathAccess.access_trilemma` isolates a requirement about knowing an object. [Practice](../PhilLib/PhilosophyOfMathematics/Practice.lean) separately models an explanatory challenge about successful judgments, following the discussion of Field in [Linnebo, §3.1](https://plato.stanford.edu/entries/platonism-mathematics/).

Here every accepted error belongs to an explicit exception class and at least one accepted claim lies outside it. This is a qualitative tolerance rule. It supplies no statistical estimate of reliability. On these records, `MathAccess.explanatory_trilemma` exhibits three commitments that can hold in pairs but cannot all hold together.

1. The modeled platonist thesis holds and the community is justified.
2. Justification requires a possible explanation of the record.
3. Platonism precludes such an explanation.

The second and third claims are substantive premises. In `access_independent` the practice accepts one true sentence and one tolerated error. Holding this record and the platonist classification fixed, the model realizes all four combinations of object-directed knowledge and explainability.

## Must the same cost attend every prevention plan?

[Rowe, pp. 335–336 and note 1](https://rintintin.colorado.edu/~vancecd/phil201/Rowe.pdf) discusses preventing suffering without losing a greater good or permitting an evil at least as bad. [Prevention](../PhilLib/Religion/Prevention.lean) records both costs separately for each feasible prevention plan.

In `crossed` one plan loses a greater good and the other permits another serious evil. Every plan has a cost, though neither cost occurs in every plan. `Prevention.uniform_strict` separates the two readings. `unique_iff` recovers their equivalence when at most one plan is available per evil.

If a sufficient reason is defined by every feasible plan incurring some cost, gratuitousness requires **one feasible plan avoiding both costs**. That witness already supplies preventability. `Prevention.knowledge_good` therefore needs no separate universal power premise for the conflict under this policy. The result settles neither the evidential case for a gratuitous evil nor the adequacy of this account of sufficient reasons.
