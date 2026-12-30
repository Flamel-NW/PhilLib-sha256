# Mind, scientific inference and philosophical theology

[Theory register](Theories.md) · [Evidence and limitations](Audit.md) · [All comparisons](Comparisons.md) · [Regression examples](../PhilLibTest/Empirical.lean)

Each comparison fixes a question, a class of cases and an interpretation of the positions. A counterexample to a formal implication can reveal where a further premise matters. It leaves open whether a philosopher would accept that particular case.

## What does physicalism identify?

[Identity](../PhilLib/Mind/Identity.lean) uses separate inventories for particulars and property kinds. Read a particular as the bearer of a state or, for a token reading, as an occurrence with several descriptions. The chosen reading must stay fixed throughout a comparison. A mental subject instantiates at least one mental property. Every physical property can be instantiated only by a physical particular. See [Physicalism, §§2.2–2.3](https://plato.stanford.edu/entries/physicalism/), [The Mind/Brain Identity Theory, §§5–6](https://plato.stanford.edu/entries/mind-identity/) and [Dualism, §§3.1–3.2 and 4.6](https://plato.stanford.edu/entries/dualism/).

| Thesis | Requirement | What would distinguish it? |
| --- | --- | --- |
| Type identity | Each instantiated mental kind itself belongs to the physical inventory. | Distinct but coextensive properties can fail this test. |
| Realization | Each mental instance has some physical property sufficient for that mental kind across the domain. | Different occurrences may have different realizers. |
| Token physicalism | Each represented mental particular is physical. | A pair of material duplicates can disagree mentally. |
| Substance dualism | An immaterial subject and a material particular both exist. | This contradicts the token thesis. |
| Property dualism | A nonphysical mental property and a physical property are instantiated. | This contradicts the type thesis and can hold under realization. |

The inclusion from identity to realization uses a kind as its own sufficient property. From realization to the token thesis, the restriction on physical properties supplies the material bearer. A second derivation transfers each mental property along inclusion of physical profiles. Applying it twice proves determination of the mental profile by the physical one. The force of this result depends on the range of the inventory. Applying the proof across worlds requires including the relevant instances across worlds.

Two explicit models separate the inclusions. In `coinstantiated` one subject has both kinds and one of the kinds is omitted from the physical inventory. In `duplicates` two material subjects have the same physical kind while only one has a mental kind. This second model violates profile determination.

```lean
import PhilLib.Mind.Identity

open PhilLib Comparison MindBody

example : Strict (Identity (D := Bool) (K := Bool)) Token :=
  identity_strict.trans realized_strict

example : ¬ Realized duplicates :=
  fun h => duplicate_gap.2 (realization_determines _ h)
```

## Can the same mental role have different physical realizers?

[Roles](../PhilLib/Mind/Roles.lean) uses a deterministic special case of the machine approach in [Putnam, *The Nature of Mental States*, §§II–III, pp. 75–77 of the reprint](https://web.stanford.edu/~paulsko/papers/PutnamNMS.pdf). Compare [Functionalism, §§3.1 and 3.5](https://plato.stanford.edu/entries/functionalism/). A projection assigns a role to each physical state. It commutes with the transition function and preserves output. Induction on input lists proves equality of finite output traces for equal roles. The theorem leaves the converse open.

The latch has two physical state bits. Its output is the first bit. Each input updates that bit and leaves the second bit fixed. The second bit records the substrate. Thus the states (true, true) and (true, false) can implement the same role. A functional labeling assigns them the same mental kind. This contradicts matching the mental partition to the full two-bit partition. A coarser physical classification could agree with the role classification. The result concerns the specified grain of physical types.

On the same latch, labeling states by their second bit also identifies some physically distinct states. Yet states in the same role can receive different labels under this assignment. This separates multiple realization from role determination.

A fixed implementation together with a fixed mental labeling gives [strong individual supervenience](../PhilLib/Mind/Supervenience.lean) over physical states. Within-world agreement alone loses the cross-world requirement. The older two-world countermodel supplies the converse failure in `strong_strict`. See [Supervenience](https://plato.stanford.edu/entries/supervenience/).

## When does a term fail to refer?

[Elimination](../PhilLib/Mind/Elimination.lean) tests a descriptive treatment of theoretical vocabulary. See [Eliminative Materialism, §§2.1–2.3](https://plato.stanford.edu/entries/materialism-eliminative/). An admissible assignment must satisfy a whole theory. A term denotes a particular kind if at least one assignment is admissible and all admissible assignments agree on its value. For nonempty vocabularies, every term denotes exactly when there is a unique assignment.

| Assignments satisfying the theory | Verdict under this criterion |
| --- | --- |
| None | Every reference test fails. |
| Two disagreeing on the chosen term | The theory is satisfiable and the term lacks a determinate referent. |
| One, naming a kind outside the successor inventory | The term refers and the proposed local reduction fails. |
| One, naming a recognized successor kind | The local reduction succeeds. |

These possibilities distinguish failure of a descriptive theory from ambiguity and failure of reduction. The descriptive test is one substantive assumption. Accounts allowing partial realization or a causal history of reference may give different verdicts.

## Does a mental cause compete with its physical realizer?

[Exclusion](../PhilLib/Mind/Exclusion.lean) separates the effects of three premises. For one physical outcome, let closure require a physical sufficient cause. Let exclusion allow at most one sufficient cause at the chosen grain. The third claim is that a mental cause is sufficient for this outcome and is nonphysical. See [Mental Causation, §§2.4 and 6.1–6.5](https://plato.stanford.edu/entries/mental-causation/).

| Premise removed | A possible case |
| --- | --- |
| Closure | The sole sufficient cause is mental and nonphysical. |
| Exclusion | A physical cause and a distinct mental cause are each sufficient. |
| Distinct mental sufficiency | One cause falls under both descriptions. |

Mere instantiation of a nonphysical property does not establish the third premise. In the family model each latch implementation has an efficacious state. The states differ across substrates. Requiring a single sufficient kind across cases under exclusion would require their selected physical causes to agree. This conclusion depends on counting causes at the same grain throughout and treating every pair of distinct sufficient causes as competitors.

## How far do the data reach?

[Adequacy](../PhilLib/Science/Adequacy.lean) tests full truth, empirical adequacy and agreement with observations. Compare [Scientific Realism, §§1.1–1.3](https://plato.stanford.edu/entries/scientific-realism/) and [Constructive Empiricism, §§1.4–1.7 and 3.4](https://plato.stanford.edu/entries/constructive-empiricism/). Each model assigns answers to all the questions. A theory is a family of models. The actual assignment must be a member of the family for full truth. Adequacy requires one member agreeing with all observable answers, including those never measured. This uses fixed question labels in place of general structural embeddings.

The lab has three questions. All actual answers are positive. Two questions are observable and only one has been sampled. A theory requiring a negative answer to the hidden question can be adequate and false. Requiring a negative answer to the unsampled observable question allows a theory to fit the data and fail adequacy. More generally, with unrestricted binary theories every adequate theory is true exactly when every question is observable. To prove necessity, one singleton theory flips any hidden answer while keeping all the others.

The epistemic comparison quantifies over assignments compatible with the observer's information. Belief in full truth entails belief in adequacy at fixed observability. In `withholding` the observer admits both answers to the hidden question. The observer believes that the theory requiring a positive answer is adequate, while withholding belief about its truth and its falsity. Pragmatic dimensions of acceptance and selective or approximate realism are left open.

[Abduction](../PhilLib/Science/Abduction.lean) adds the conditions of a choice among candidates. See [Abduction, §§2–3.1](https://plato.stanford.edu/entries/abduction/). A live candidate is considered and fits the sample. Strict victory requires outranking every other live candidate. With a fixed numerical measure this is equivalent to unique maximality. On enlarging the pool the old winner survives precisely when it outranks each added live rival. A quality threshold can exclude a winner in a poor pool. Giving a false account of the hidden question the highest score also shows that exceeding the threshold by itself cannot entail truth. No estimate of the reliability of scientific inference follows from this freely varied score.

## What has an unsuccessful prediction refuted?

[Falsification](../PhilLib/Science/Falsification.lean) models a hypothesis and any family of auxiliary premises jointly entailing a prediction. See [Karl Popper, §§3–4 and 12](https://plato.stanford.edu/entries/popper/). If the result fails, either the hypothesis is false or an auxiliary is false. The judgments of failure, retention of the theory and retention of all auxiliaries are jointly impossible. Each pair has a witness. The logical result leaves the policy for revising accepted claims open.

The generalization test takes an arbitrary predicate and a sample. Positive instances in the sample entail universal truth for every predicate exactly when the sample is exhaustive. For the converse, choose the predicate of being sampled. Restricted hypothesis languages may support stronger inferences.

## Why can deduction go in two directions?

[Explanation](../PhilLib/Science/Explanation.lean) follows [Hempel and Oppenheim (1948), p. 137, R1–R4](https://joelvelasco.net/teaching/5330/HempelandOppenheim48-studiesexplanation.pdf). The model requires a valid deduction, essential use of an accepted law, empirical content and true premises. See also [Carl Hempel, §4](https://plato.stanford.edu/entries/hempel/). A deduction is tested semantically on all valuations. Essentiality supplies a valuation where the initial conditions hold and the result fails. Since the result is observable in this model, the law and initial conditions together exclude at least one observable outcome. The empirical-content test follows. Actual truth of both premises is still needed to infer the actual result.

At a fixed solar elevation, suppose that each of two heights matches one of two shadow lengths. The law links matching levels. Deduction using the law succeeds either from height to shadow or from shadow to height. A directional test asks whether setting the proposed input changes the response at some fixed background. The models for both orientations have identical natural records. Setting height changes shadow, while setting shadow externally leaves height at its natural value. These causal equations are assumptions. They illustrate why direction can add a constraint beyond deduction.

```lean
import PhilLib.Science.Explanation

open PhilLib Explanation

example : DN (pole false True) ∧ ¬ DirectedDN (pole false True) :=
  ⟨(pole_iff _ _).mpr trivial, fun h => Bool.false_ne_true h.2⟩

example : ∃ x y, Science.intervene x (manipulation true) ≠
    Science.intervene y (manipulation true) :=
  (intervention_iff true).mp ⟨(pole_iff _ _).mpr trivial, rfl⟩
```

## When do the data identify a causal response?

[Graphs](../PhilLib/Science/Graphs.lean) builds on the [two-equation intervention model](../PhilLib/Science/Intervention.lean). See [Causal Models, §§2.3 and 3.1–3.2](https://plato.stanford.edu/entries/causal-models/). A parent edge means varying that argument alone can change the structural response. Setting treatment X severs the edge from U to X and leaves the response equation intact. A direct treatment edge and a fork through background U are independent. For the binary examples, X equals U naturally.

| Response Y | Direct edge X to Y | Fork from U |
| --- | --- | --- |
| X | yes | no |
| U | no | yes |
| Exclusive disjunction of U and X | yes | yes |
| Constant | no | no |

A separate identification question fixes the assignment of treatment to each background. Suppose that responses depend on background only through a stratum label Z. To recover the response to treatment x at every background, one observation of x per inhabited stratum suffices. For arbitrary binary response functions it is also necessary. Otherwise two functions can differ only in a missing stratum-treatment cell. This exact criterion concerns deterministic individual responses. Stochastic identification of averages calls for separate assumptions.

## Does an explanatory root have to come first in time?

[Cosmological](../PhilLib/Religion/Cosmological.lean) studies one well-founded version of an argument from contingency. Compare [Cosmological Argument, §§4–5.1](https://plato.stanford.edu/entries/cosmological-argument/) and the library's [grounding relation](../PhilLib/Metaphysics/Grounding.lean). The domain contains existing items. The restricted principle of sufficient reason requires every contingent item to have an explanatory predecessor. Equivalently, every unexplained item is noncontingent.

With an inhabited domain and well-founded explanatory priority, some noncontingent root exists. Transitivity additionally supplies a noncontingent explanation of any specified contingent item. The argument requires a further modal reading to identify noncontingent existence with necessity. It supplies no divine attributes.

In the reverse natural order every item is explained by its successor, allowing all items to be contingent. In the ordinary natural order simultaneous dating is consistent with well-founded priority. Another model gives two distinct roots explaining the same item. Requiring causes to be earlier according to natural-number dates suffices for well-foundedness, and the simultaneous example refutes the converse. More general chronologies need separate tests.

## Which rival is the design hypothesis compared with?

[Design](../PhilLib/Religion/Design.lean) compares the likelihood of a pattern under disjoint explanatory hypotheses. See [Teleological Arguments for God’s Existence, §2.3](https://plato.stanford.edu/entries/teleological-arguments/). Each pair below gives counts of cases with and without the pattern. The observations and weights are examples supplied to the model.

| Hypothesis | With the pattern | Without it | Likelihood |
| --- | ---: | ---: | ---: |
| Design | 1 | 1 | 1/2 |
| First rival | 1 | 0 | 1 |
| Second rival | 0 | 3 | 0 |
| Rivals pooled | 1 | 3 | 1/4 |

Beating every rival implies beating their disjoint union by addition of cross-product inequalities. The result iterates over any nonempty finite list. In the table, design beats the pool but loses to the first rival. If the pool exhausts the complement, the [Bayesian confirmation theorem](../PhilLib/Science/Confirmation.lean) turns a likelihood advantage into an increase over the prior. A posterior majority follows from this advantage when the two prior masses are equal. Unequal priors can separate these two judgments.

## Can evil count against a hypothesis without contradicting it?

[Evil](../PhilLib/Religion/Evil.lean) distinguishes a consistency question from an evidential comparison. See [The Problem of Evil, §§1–2 and 3.4](https://plato.stanford.edu/entries/evil/). In the first model, some evil occurs in every admissible case. The following four commitments together yield a contradiction.

1. Every occurring evil is known.
2. Every indexed evil can be prevented.
3. A known preventable evil is permitted only for a sufficient reason.
4. Some evil occurs without a sufficient reason for permission.

Removing each commitment in turn permits a model. If a reason for permission is supplied, the three local attributes remain compatible with the occurrence of an evil. The model gives no assurance that such a reason is available for any actual event. The index set and the scope of preventability must also be defended.

The second model works with a finite confirmation table. Let H be the hypothesis under discussion and E the specified evil. If no case realizes both H and E and each has positive marginal support, E lowers the probability of H. The converse fails. The counts 3, 4, 1, 1 in the order H with E, H without E, its rival with E and its rival without E give prior 7/9 and posterior 3/4. Even after adverse evidence the hypothesis has a majority. Zero joint support in a finite table has only the force licensed by that table.

```lean
import PhilLib.Religion.Evil

open PhilLib Evil

example (i : Premise) : Comparison.omitOne clause i (witness i) := removal i

example : ¬ Comparison.Compatible Against Confirmation.Raises :=
  fun ⟨t, a, r⟩ => Confirmation.complement_conflict.incompatible
    ⟨t, r, (Confirmation.bayes_likelihood _).mpr a⟩
```
