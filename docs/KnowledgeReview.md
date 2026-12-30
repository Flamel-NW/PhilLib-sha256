# Source review of knowledge, scientific inference and decision

[Review records](../catalog/fidelity/knowledge.json) · [Regression examples](../PhilLibTest/KnowledgeReview.lean) · [Scope checks](Audit.md) · [Comparisons](Comparisons.md)

The 43 records in this review each check one indexed result against a passage and identify an alternative interpretation. A revision adds a comparison of the alternative while preserving the existing result. The nine revisions below concern six models. Source checks document the readings used in the library. They leave independent scholarly assessment open. For the knowability paradox, the [scan transcription](https://www.scribd.com/document/391698279/Fitch-1963) gives the prose of Theorems 1–5 on pp. 138–139. The [article record](Bibliography.md#fitch-1963) identifies the published version. The mathematical symbols in the transcription are unreliable.

## What the existential argument establishes

In Theorem 4 one agent lacks knowledge of some truth. Theorem 5 extends the argument to a truth missed by everyone at every date. The [later exposition](https://plato.stanford.edu/entries/fitch-paradox/) also discusses the knowability formulation. The conjunction of that truth with its being unknown is then a true proposition that cannot be known. The [existential proof](Graph.html#PhilLib.Epistemology.ignorance_implies_unknowable) changes witnesses. It does not establish that the initial proposition can never be known. The forward argument needs factivity and conjunction elimination, with no condition on possibility. The [uniform converse](Graph.html#PhilLib.Epistemology.ignorance_iff_reflexive) needs exactly reflexivity when all such knowledge operators and predicates are allowed. An identity operator and a singleton truth detect a missing self-edge.

[Van Ditmarsch, van der Hoek and Iliev, PDF p. 4](https://personal.us.es/hvd/newpubs/Theoria_final.pdf) reproduce Fitch’s formulation from p. 139. It concerns a truth that escapes everyone at every date. [The indexed reconstruction](Graph.html#PhilLib.Epistemology.fitch_histories) therefore treats worlds as possible histories and specifies knowledge for each person and date. Knowing at some time by some person is factive for fixed contents. Conjunction elimination retains the same witness for both conjuncts. A [two-date counterexample](Graph.html#PhilLib.Epistemology.dated_strict) shows why ignorance now cannot supply the all-dates hypothesis.

## Knowing that and knowing whether

[Van Ditmarsch, van der Hoek and Iliev, Definition 6 and Theorem 1](https://personal.us.es/hvd/newpubs/Theoria_final.pdf) distinguish learning an initial truth as true from settling the updated verdict. [Learning](../PhilLib/Epistemology/Learning.lean) works over arbitrary sentence functions and allows every factual restriction, including one that singles out the actual world. The paper works in a formula language. The singleton shortcut depends on the available announcements.

At heads, an agent unable to distinguish the outcomes can truly say that the coin shows heads and the agent does not know it. Announcing heads makes the conjunction false. The agent now knows its negation. No truthful announcement makes that conjunction known as true. Across all sentences, learning-that on a reflexive frame has exactly the static collapse condition when static possibility is reflexive. The [tests](../PhilLibTest/Learning.lean) use the same two worlds throughout.

## What should be counted when an inference is reliable?

[Goldman, *What Is Justified Belief?*, clauses 6A and 6B](https://www.andrew.cmu.edu/user/kk3n/epistclass/goldmanjust.pdf) separates processes that operate on beliefs from those that do not. For inferences, two questions have different subjects. How often is the output true among trials with true inputs? Are the inputs used in this particular inference justified?

[InferentialReliability](../PhilLib/Epistemology/InferentialReliability.lean) fixes a nonempty sample with at least one trial in which all input beliefs are true. The original [process score](../PhilLib/Epistemology/Reliability.lean) can pool every trial of the selected type. This table uses the same process type throughout. The first trial has true inputs. Each of the other three has some false input. Actual input justification is held fixed.

| Correct output on first trial | Correct output on each other trial | Conditional rate | Pooled rate | Tests passed at three quarters |
| --- | --- | ---: | ---: | --- |
| Yes | Yes | 1 | 1 | Both |
| Yes | No | 1 | 1/4 | Conditional only |
| No | Yes | 0 | 3/4 | Pooled only |
| No | No | 0 | 0 | Neither |

Two boundaries matter. If all input beliefs are true throughout the sample the tests agree at every threshold. At a threshold of one, perfect pooled reliability entails perfect conditional reliability, with failure of the converse in the second row. Even if both scores are perfect, unjustified premises can defeat the proposed route to justified inferential belief. A sampled frequency is used here in place of a propensity. No reference population or numerical cutoff is attributed to Goldman.

## What happens when the method changes?

[Nozick’s discussion of ways and methods](https://www.andrew.cmu.edu/user/kk3n/epistclass/nozick.pdf) holds the method of belief formation fixed in both counterfactuals. [MethodTracking](../PhilLib/Epistemology/MethodTracking.lean) represents continued use by a world predicate. The method-sensitive test finds the closest worlds satisfying both the relevant truth condition and continued use. When every world retains the method the result agrees with [Tracking](../PhilLib/Epistemology/Tracking.lean).

In the separating model, the claim is true only at the actual world. Two counterexamples are ranked first and second by proximity. The nearest counterexample changes methods while the farther one retains the actual method. Both selections are nonempty. The unrestricted test depends on the report at the nearer world. The continued-use test depends on the report at the farther world. Each report can be correct or mistaken independently. The true-side counterfactual selects only actuality in this example.

[Sosa’s handout, §§5 and 8](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf) motivates comparing safety on a given basis. At a **fixed radius**, removing other-method mistakes can only make an error-free test easier. Under a **closest-world** rule, removal may select a new case previously too far away to matter. This is why the method restriction has different effects on the two tests. Treating method use as a proxy for basis and requiring no errors within a radius are explicit idealizations.

```lean
import PhilLib.Epistemology.MethodTracking

open PhilLib Tracking MethodTracking

example : Through (switch false true) claim ∧ ¬ Tracks (switch false true).scene claim :=
  ⟨(through_iff ..).mpr rfl, fun h => Bool.false_ne_true ((ordinary_iff ..).mp h)⟩

example : Tracks (switch true false).scene claim ∧ ¬ Through (switch true false) claim :=
  ⟨(ordinary_iff ..).mpr rfl, fun h => Bool.false_ne_true ((through_iff ..).mp h)⟩
```

## Can an appearance fit a model under different names?

[Van Fraassen, *The Scientific Image*, chapter 3, pp. 43–46](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/vanfraassen-chap3.pdf) illustrates how appearances can be identified with empirical substructures of a model. [Worrall’s structural realist discussion of Fresnel and Maxwell](https://courses.washington.edu/phil560/Worrall2%20.pdf) motivates a different comparison concerning preservation of relationships through changes in description. The finite tests below isolate the role of labels. They leave historical transitions, approximate preservation and the status of unobservables open.

[StructuralAdequacy](../PhilLib/Science/StructuralAdequacy.lean) uses one binary relation and two vertices. The actual edges point to the second vertex, including a loop there. Only pairs of distinct vertices can be observed. Each test requires a single model, and any relabeling must serve every tested pair.

| Candidate | Literal fit on observable pairs | Observable fit up to permutation | Full fit up to permutation |
| --- | --- | --- | --- |
| Edge and loop pointing to the other vertex | No | Yes | Yes |
| Original observable edge with both loops forbidden | Yes | Yes | No |

The first candidate is a theory with one fixed labeled model. If the model family is closed under the admissible relabelings, literal and permuted fit on the same test domain agree. The second candidate separates agreement on the observable part from full structural agreement. Embeddings into larger structures and signatures with more relations would require an extension of this test.

## Which kind of support does the shoe supply?

[Nicod’s discussion of confirmation and invalidation](https://www.fitelson.org/confirmation/nicod.pdf) distinguishes a direct influence of a positive instance from effects mediated by a premise about relations between laws. [Hempel (1945), §3](https://fitelson.org/confirmation/hempel_studies_1.pdf) tests the behavior of a confirmation criterion under equivalent formulations. The [original shoe conflict](../PhilLib/Science/Ravens.lean) places three requirements on **one** rule. The [new comparison](../PhilLib/Science/NicodDirect.lean) asks what follows when two rules have different roles.

1. An object supplies direct positive support if it falls under both predicates of the presentation. The white shoe fails this test for the raven law.
2. A transferred judgment is licensed when there is an equivalent presentation for which the object directly qualifies. The same shoe meets this test through the contrapositive.
3. Closing under every pointwise equivalent presentation is the least invariant extension of the chosen direct rule. With unrestricted presentations, closing the positive-instance rule yields support at every satisfying observation. Even the black shoe passes by a reformulation whose antecedent is always true.

The last result uses an especially permissive transfer premise. Nicod supplies the distinction between routes of support. The unrestricted policy is an additional assumption of the reconstruction. The two judgments coexist consistently. Requiring every transferred judgment to count as direct restores the original obstruction.

```lean
import PhilLib.Science.NicodDirect

open PhilLib Nicod Ravens

example : ¬ Direct ravensBlack .whiteShoe := by simp [Direct, ravensBlack]

example : Transfer Direct ravensBlack .whiteShoe :=
  ⟨ravensBlack.contrapose, contraposition _, by simp [Direct, Law.contrapose, ravensBlack]⟩
```

## How do the weights on acts affect Newcomb’s problem?

[Nozick’s conditional calculation](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf) and [Lewis on causal dependency hypotheses](https://paperzz.com/doc/7263386/causal-decision-theory) motivate two distinct tests. [ConditionalChoice](../PhilLib/Decision/ConditionalChoice.lean) retains the monetary scale of the [sealed-box problem](../PhilLib/Decision/Newcomb.lean). Both acts have positive frequency. The new rows may differ in size.

| Naturally chosen act | Full | Empty | Payoff sum with prize 10 and bonus 1 | Conditional mean |
| --- | ---: | ---: | ---: | ---: |
| Take only the opaque box | 2 | 2 | 20 | 5 |
| Take both | 1 | 1 | 12 | 6 |

The raw sums rank the acts in reverse order to the conditional means. Replicating each row by the size of the opposite row restores equal mass. Every conditional comparison agrees after this conversion. Causal dominance also survives because a sealed box delivers the bonus for taking both whatever the background. Replication can change the prior distribution over acts, so this second argument concerns preservation of the ordering only.

Finally, suppose a later device changes the contents when an intervention changes the act. It fills the box on a switch to one-boxing and empties it on a switch to two-boxing. It leaves natural acts untouched. The recorded observations still match the table. Among the six background cases the interventional sums now favor one box by 40 to 16. In the sealed mechanism taking both wins by 36 to 30. This compares two different causal problems and supplies no backward influence on a previously sealed box.
