# Reading PhilLib's formalizations

[Home](../README.md) · [Theorem signatures](Theorems.md) · [Theory comparisons](Comparisons.md) · [Regression examples](../PhilLibTest/Examples.lean)

Start with the quantifiers and assumptions in a theorem's signature. Examine which possibilities the model allows and compare the formalization with the original argument. The references below trace each problem to the literature. The specific models, finite sets of worlds, types, and theorem names belong to PhilLib's reconstructions.

## Guides to comparisons

The numbered sections below introduce the original models. The following guides develop comparisons, countermodels and connections between them.

| Guide | Questions |
| --- | --- |
| [Recovering alternatives](SuccessorTests.md) | When does distinguishing individual worlds let us reconstruct whole sets of accessible worlds? |
| [Theory register](Theories.md) | Which readings have formal evidence and which are still on the agenda? |
| [Core relations](CoreRelations.md) | Which distinctions require extra assumptions about existence, coverage or appropriate basing? |
| [Expansion guide](Expansion.md) | Which models and counterexamples support the 52 additional entries? |
| [P2 guide](P2.md) | Which assumptions and countermodels distinguish the 25 newly covered entries in the four core areas? |
| [Shared vocabulary](Concepts.md) | Which definitions, arguments and countermodels can a new topic reuse? |
| [Theories and translations](Semantics.md) | How do model consequence, derivation, conservative translation and quantified descriptions interact? |
| [Logic](LogicP2.md) | When does a modal translation reflect consequence? Which terms license quantifier inferences? |
| [Epistemology](EpistemologyP2.md) | How do evidence, basing, reliability, regress and alternatives constrain justification and knowledge? |
| [Metaphysics](MetaphysP2.md) | What distinguishes dependence, essence, constitution, persistence and qualitative identity? |
| [Philosophy of language](LangRelations.md) | Which aspects of reference and projection depend on context, environment or order? |
| [Fidelity report](Fidelity.md) | Where did the original explanations need correction? |
| [Scope and review register](Audit.md) | What does each group of results establish? What remains open to independent review? |
| [Background assumptions](Background.md) | What survives restriction, and which commitments can be dropped? |
| [Frame scope](Scope.md) | When does the separation between S5 and KD45 disappear? |
| [Four research cases](Pilots.md) | Which conclusions survive changes to knowledge, sampling, personal identity and social choice? |
| [Bounded checks](PilotData.md) | Which small frames, samples, stage diagrams and preference profiles exhibit the predicted effects? |
| [Using the graph](GraphGuide.md) | What do edges, witnesses and direct proof connections mean? |
| [How to compare positions](Interactions.md) | What distinguishes a strict implication, independence, a conflict and a reversal? Which assumptions govern quantified modality, conditional reasoning, closure, semantics, duties, confirmation and abstraction? |
| [Belief change and consequence](BeliefChange.md) | When do revision and contraction recover each other? Can an announcement undermine itself? Which inferences separate classical logic, K3, LP and FDE? |
| [Bayesian agreement](Agreement.md) | Can two agents know each other's posteriors yet disagree? |
| [Comparisons across domains](Bridges.md) | How do determination, knowledge and identification relate? When do accounts of causation, supervenience, parthood and identity diverge? |
| [Personal identity](PersonalIdentity.md) | What do fission, fusion and delayed branching show about psychological continuity? |
| [Branching time](Time.md) | When do history-relative and historical-necessity readings of future claims agree? |
| [Ravens](Ravens.md) | Which invariance assumption makes a white shoe confirm a generalization about ravens? |
| [Welfare, rights and decision](Welfare.md) | When do social choice principles conflict? When do decision rules and welfare criteria reverse their judgments? |
| [Modal ontological arguments](Ontological.md) | Which frame properties license the two modal steps? What happens with the reverse possibility premise? |

## 1. Logical tools

[Basic](../PhilLib/Logic/Basic.lean) represents intensional propositions as `W → Prop`. In [Frames](../PhilLib/Logic/Frames.lean), T, D, B, 4, and 5 correspond respectively to reflexivity, seriality, symmetry, transitivity, and right Euclideanness. Proofs of converse implications can use a predicate true at a single world or the set of successors of a world. If the object language cannot distinguish these worlds, revisit the statement of the correspondence theorem. See [Modal Logic](https://plato.stanford.edu/entries/logic-modal/).

[ProofSystem](../PhilLib/Logic/ProofSystem.lean) represents syntax explicitly with `Formula`. The calculus includes propositional tautologies, K, additional axioms, modus ponens, and necessitation. Induction on derivations establishes `sound`. To apply this theorem, the additional axioms must hold at every world under the given valuation. Truth at a single world cannot justify necessitation. The library does not yet prove completeness.

[Determination](../PhilLib/Logic/Determination.lean) treats questions of the form `b x = b y → c x = c y`. The theorem `Determines.iff_factor` constructs a function that recovers `c` from values in the image of `b`. This allows the codomain of `b` to contain values that never occur. Determination here concerns the preservation of equality and carries no claim about causation or grounding.

## 2. Stalnaker, Lewis, and conditional excluded middle

In [Counterfactual](../PhilLib/Logic/Counterfactual.lean), `Would s p q w` requires `q` to hold at every world that `s` selects from `w` given antecedent `p`. Consequents range over all predicates, so they can distinguish any two distinct worlds.

| Selected worlds | Conditional excluded middle | Reason |
| --- | --- | --- |
| None | Holds | Both disjuncts are vacuously true |
| Exactly one | Holds | In classical logic, that world satisfies either the consequent or its negation |
| At least two | Fails | A singleton predicate can falsify both disjuncts |

The difference between `cem_iff_atMostOne` and `cem_iff_unique` is an existence assumption. The separate theorem `closest_nonempty` proves that natural-number ranks guarantee a closest world whenever the antecedent is satisfiable. The library covers rankings that attain a minimum. It leaves open cases in which worlds come arbitrarily close without any closest world. An arbitrary selection function need not capture either author's full theory.

See Stalnaker (1968), *A Theory of Conditionals*, Lewis (1973), *Counterfactuals*, and the [SEP discussion of conditional excluded middle](https://plato.stanford.edu/entries/counterfactuals/debates.html).

## 3. Analytic epistemology

### Fitch's paradox

[Knowledge](../PhilLib/Epistemology/Knowledge.lean) uses independent parameters for metaphysical possibility and knowledge. If someone knows `p ∧ ¬Kp`, conjunction elimination yields `Kp` and `K¬Kp`. Factivity then yields `¬Kp`. Extending knowability to such compound propositions rules out unknown truths. The theorem `fitch_constructive` first obtains a double negation, and `fitch` then invokes classical logic. To block the proof, a restriction on knowability must exclude the relevant Moore proposition. Restricting the syntax to atoms alone does not establish that exclusion when every predicate can be an atomic valuation. See [Fitch's Paradox of Knowability](https://plato.stanford.edu/entries/fitch-paradox/) and [Epistemic Logic](https://plato.stanford.edu/entries/logic-epistemic/).

### Gettier's disjunction case

[Gettier](../PhilLib/Epistemology/Gettier.lean) models belief, circumstances normally supported by the evidence, and relevant possibilities separately. The model's criterion for knowledge requires the subject to believe the proposition and the proposition to hold in every relevant possibility. This rules out a class of errors that justified true belief (JTB) permits.

| World | Jones owns a Ford | Brown is in Barcelona | Disjunction | Role in the case |
| --- | --- | --- | --- | --- |
| `ford` | True | False | True | What the subject believes and the evidence normally supports |
| `barcelona` | False | True | True | Actual world |
| `neither` | False | False | False | Relevant possibility still open |

The theorems `false_lemma` and `lucky_truth` check the false premise and the introduction of the disjunction. The proof of `not_known` uses the third world. More generally, `sufficiency_iff` gives the precise condition under which JTB suffices for knowledge of every proposition in this model. The three-world counterexample depends on the chosen criterion for knowledge. It cannot settle every analysis of knowledge on its own. See Case II in Gettier (1963), *Is Justified True Belief Knowledge?*, and [The Analysis of Knowledge](https://plato.stanford.edu/entries/knowledge-analysis/).

### Truth tracking and closure

[Tracking](../PhilLib/Epistemology/Tracking.lean) fixes the method of observation. The subject evaluates propositions at the world presented by observation, so belief respects modus ponens. Sensitivity is tested at the closest worlds where a proposition is false. Safety is tested at every world within a specified radius.

| Rank | World | What the subject sees | Is a zebra | Is not a disguised mule |
| --- | --- | --- | --- | --- |
| 0 | Zebra | Zebra | True | True |
| 1 | Ordinary mule | Ordinary mule | False | True |
| 2 | Striped horse | Zebra | False | True |
| 3 | Disguised mule | Zebra | False | False |

At the closest world where “It is a zebra” is false, the subject avoids error. Yet the subject makes an error within radius two. The reverse holds for “It is not a disguised mule.” PhilLib supplies the radius, striped horse, ranking, and observation function. An implication true at every world has no counterexample, so its sensitivity holds vacuously. Since the actual world is uniquely closest, every actual true belief satisfies adherence in this example.

See Dretske (1970), *Epistemic Operators*, Nozick (1981), *Philosophical Explanations*, chapter 3, and [Epistemic Closure](https://plato.stanford.edu/entries/closure-epistemic/).

## 4. Philosophy of language

[Reference](../PhilLib/Language/Reference.lean) uses a constant domain of individuals and total reference functions. The theorem `necessary_identity` requires both terms to be rigid. The Venus example gives modes of presentation a separate type. Two modes and one object illustrate how co-reference can coexist with different cognitive responses. The example leaves a full semantics of attitude reports open.

`The F G` analyzes definite descriptions through existence, uniqueness, and predication. The theorem `scope_negation` distinguishes “It is not the case that the unique F is G” from “The unique F is not G.” The two readings differ in truth value when there is no unique F. See [Frege](https://plato.stanford.edu/entries/frege/), [Descriptions](https://plato.stanford.edu/entries/descriptions/), and [Rigid Designators](https://plato.stanford.edu/entries/rigid-designators/).

## 5. Metaphysics and philosophy of mind

- [Mereology](../PhilLib/Metaphysics/Mereology.lean) studies reflexive parthood and defines overlap as having a common part. Strong supplementation implies extensionality with respect to overlap and uniqueness of fusion. Existence of a fusion for every collection still requires a separate assumption or proof. See [Mereology](https://plato.stanford.edu/entries/mereology/).
- [Grounding](../PhilLib/Metaphysics/Grounding.lean) treats binary partial grounding. Transitivity is an explicit assumption. The reverse order on natural numbers gives a strict relation that fails to be well-founded. With transitivity and well-foundedness, induction traces grounding back to fundamental facts. See [Metaphysical Grounding](https://plato.stanford.edu/entries/grounding/).
- [Supervenience](../PhilLib/Mind/Supervenience.lean) models weak and strong individual supervenience using a constant domain of individuals and property values. In the counterexample, mental values flip across worlds even though physical values determine them within each world. Supervenience alone establishes neither reduction nor causation. See [Supervenience](https://plato.stanford.edu/entries/supervenience/).

## 6. Philosophy of science

[Intervention](../PhilLib/Science/Intervention.lean) uses deterministic structural equations. One model sets `X = U` and `Y = X`. The other sets `X = U` and `Y = U`. The observational records agree for every background state. When `U` is false, intervening to set `X` to true produces different outcomes for `Y`.

Suppose each treatment value produces the same response across all background states, and the treatment value of interest occurs in the records. The records then determine the outcome of that intervention. The theorem `missing_coverage` supplies a further counterexample when the treatment value is absent. The homogeneity assumption here is stronger than standard statistical unconfoundedness. See [Causal Models and Interventions](https://plato.stanford.edu/entries/causal-models/).

## 7. Ethics and social choice

[Obligation](../PhilLib/Ethics/Obligation.lean) compares two translations of Chisholm's four statements. The monadic translation entails that there are no ideal successors, which conflicts with seriality. The dyadic translation selects the best worlds separately under each condition. A four-world model satisfies all four statements. This difference in satisfiability helps identify the commitments of each translation while leaving room for other interpretations. See [Deontic Logic](https://plato.stanford.edu/entries/logic-deontic/).

[SocialChoice](../PhilLib/Ethics/SocialChoice.lean) applies pairwise majority voting to three distinct strict total orders. It derives a cycle, rules out a Condorcet winner, and proves that no strict total order preserves every majority result. The result concerns three voters and a specific aggregation rule. See [Social Choice Theory](https://plato.stanford.edu/entries/social-choice/).

## 8. Philosophy of mathematics

[Abstraction](../PhilLib/PhilosophyOfMathematics/Abstraction.lean) represents equinumerosity using two mutually inverse maps. Taking the quotient of concepts by equinumerosity constructs a separate type of number objects. The module then proves a many-sorted version of Hume's Principle. A finite domain of individuals yields only the cardinalities realized in that domain.

The single-domain reading of Basic Law V with full quantification over predicates requires an encoding of all concept extensions back into the original domain of individuals. A diagonal argument rules out such an encoding. The result leaves restricted concept domains open and does not reconstruct Frege's theorem in full. See [Frege's Theorem](https://plato.stanford.edu/entries/frege-theorem/) and [Russell's Paradox](https://plato.stanford.edu/entries/russell-paradox/).
