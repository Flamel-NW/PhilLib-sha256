# Comparing theories across domains

[Model notes](Models.md) · [Theorem index](Theorems.md) · [Test cases](../PhilLibTest/Bridges.lean)

A shared mathematical relation can support different philosophical interpretations. For each comparison below, the assumptions determine which interpretations the proof supports.

## Information, identification, and knowledge

[Identification.lean](../PhilLib/Science/Identification.lean) treats states with identical observation records as epistemic alternatives. Equality of records induces an S5 frame. The observer knows a value at a state if it is constant throughout that state's information cell. The library uses the full space of predicates on values as tests. See [Epistemic Logic](https://plato.stanford.edu/entries/logic-epistemic/).

For an observation `obs` and target `t`, the following conditions are equivalent.

- Equal records always imply equal target values.
- The observer knows the actual target value at every state.
- Every true predicate of the target is known at the state where it holds.
- A function on realized records reconstructs the target.

The key converse chooses the test of equality to the target's actual value. The reconstruction function only has to work on records that can occur. A further equivalence, `refinement_equivalent_knowledge`, says that one measurement determines another exactly when it preserves all the knowledge supplied by the latter.

The [intervention models](../PhilLib/Science/Intervention.lean) make the distinction concrete. A direct effect and a common cause agree on all natural observations but disagree when treatment is forced to true and the background is false. Theorem `experiment_strict` proves a strict gain in information when the observer receives both the natural record and the response to that intervention for every background state. This is an idealized experiment with complete deterministic records. It says nothing about statistical estimation from a finite sample. See [Causal Models](https://plato.stanford.edu/entries/causal-models/).

## Supervenience under different comparisons

[Global.lean](../PhilLib/Mind/Global.lean) fixes the domain of individuals across worlds and compares complete profiles of unary properties. A physical matching is a bijection of individuals that preserves their physical profiles. It need not preserve labels. These distinctions follow the family of global notions discussed in [Supervenience, section 4.3.2](https://plato.stanford.edu/entries/supervenience/).

| Condition | What must agree? |
| --- | --- |
| Strong individual | Mental profiles of any physical duplicates, even across worlds |
| Strong global, `Isomorphic` | Mental profiles under every physical matching |
| Intermediate global | Mental profiles under at least one physical matching whenever physical matching is possible |
| Weak global | Mental distributions up to a possibly different matching whenever physical matching is possible |
| Fixed-label global, `Global` | Entire labeled mental distributions when labeled physical distributions agree |
| Weak individual, `Weak` | Mental profiles of physical duplicates in the same world |

Strong individual strictly implies strong global, which strictly implies intermediate global, which strictly implies weak global. Two worlds and two individuals suffice for all three strictness witnesses.

1. One world contains physical values `[0, 0]`, the other `[0, 1]`. Mental values are constant within each world but differ across worlds. No physical matching connects the two worlds, even though they share a physical value.
2. All physical values coincide. Mental values depend on individual labels. Identity provides a joint matching, but a swap exchanges mentally different duplicates.
3. Physical values are `[0, 1]` and `[1, 0]`. Mental values remain `[0, 1]` in both worlds. The physical swap and mental identity cannot be one matching.

Strong global also implies both weak individual and fixed-label global supervenience. The first follows by exchanging physical duplicates inside a world, the second by using the identity mapping. The third example above refutes the joint converse. Weak individual and fixed-label global supervenience realize all four combinations independently.

Under the observation semantics, strong individual supervenience lets physical profiles determine mental profiles directly. Weak individual supervenience supplies the observer with the world label too. Fixed-label global supervenience instead takes the whole world's physical distribution as input. These results assume no special closure conditions on the collection of worlds, and they establish no causal or reductive claim.

## Atomism, gunk, and infinite descent

[Atomism.lean](../PhilLib/Metaphysics/Atomism.lean) takes parthood to be a partial order. An atom has no proper part. Atomism requires every object to have an atomic part, possibly itself. An object is gunky when all its parts have proper parts. Failure of atomism implies at least one gunky object. Universal atomlessness is the stronger claim that every object has a proper part. See [Mereology](https://plato.stanford.edu/entries/mereology/).

The order-theoretic result `Grounding.has_foundation` applies to proper parthood. It yields an atom beneath each object whenever proper parthood is well-founded. This application does not presuppose that parts metaphysically ground wholes. The distinction between having a fundamental basis and terminating every path also arises in [Fundamentality](https://plato.stanford.edu/entries/fundamentality/).

The converse fails even with strong supplementation. Take all nonempty subsets of the natural numbers ordered by inclusion. Every point supplies a singleton atom. A point of a set difference supplies a disjoint supplement. Nevertheless, the tails beginning at 0, 1, 2, and so on form an infinite descending chain. The equality order on the same carrier witnesses that the stronger position is satisfiable.

A separate conflict theorem uses two partial orders on the natural numbers. Equality satisfies atomism. Reverse numerical order is atomless. The latter example assumes only partial order, without strong supplementation.

## Leibniz's Law and the identity of indiscernibles

[Identity.lean](../PhilLib/Metaphysics/Identity.lean) distinguishes the indiscernibility of identicals from its converse. Equal objects agree on every predicate in any chosen family. The converse, `PII`, holds exactly when the profile of admissible truths determines the object. Enlarging a separating family preserves separation.

Following the two-sphere thought experiment in Max Black (1952), *The Identity of Indiscernibles*, the model has two labels and a symmetric irreflexive positive-distance relation. Exchanging the labels preserves that relation. Every unary predicate invariant under all automorphisms therefore agrees on the two spheres. The distance relation itself witnesses weak relational discernibility. This distinction matters when choosing between unary and relational formulations. See [The Identity of Indiscernibles](https://plato.stanford.edu/entries/identity-indiscernible/).

For the full invariant family, separation is equivalent to every automorphism fixing every object. Invariance here is a structural modeling criterion. The proof quantifies over all invariant predicates and does not require that they be definable in a fixed first-order language. Adding the test of being identical with each particular object restores separation in every model. The use of these [thisnesses](https://plato.stanford.edu/entries/medieval-haecceity/) is an explicit enrichment of the predicate family.

A separate bridge to [mereology](../PhilLib/Metaphysics/Mereology.lean) uses overlap with each chosen probe object as a test. Strong supplementation makes the resulting profiles separating. These tests have individual parameters, which explains why the result is consistent with failure of separation by invariant unary predicates in the two-sphere model.

## Dependence, contingency, and sufficiency

[Causation.lean](../PhilLib/Metaphysics/Causation.lean) compares three tests for an actual positive input X and positive outcome Y. The inputs X and Z can be set independently. The outcome is determined by a binary response function. In the bridge to [Science.intervene](../PhilLib/Science/Intervention.lean), Z serves as the background at which to evaluate the effect of changing X.

- **But-for dependence** requires that removing X at the actual Z would turn Y off.
- **Contingency-based difference making** requires some setting of Z at which Y is on with X and off without X.
- **Sufficiency** requires Y to be on whenever X is on, across both settings of Z.

All examples in the table have both inputs and the outcome on. The contrasting judgments therefore come from changes in the response mechanism.

| Response | But-for | Contingency | Sufficiency |
| --- | --- | --- | --- |
| X alone | Yes | Yes | Yes |
| X and Z | Yes | Yes | No |
| X or Z | No | Yes | Yes |
| Z alone | No | No | No |
| Always on | No | No | Yes |

The OR case exhibits symmetric overdetermination. Each input suffices independently, neither is individually necessary in the actual situation, and switching both off defeats the outcome. The theorem `overdetermination_verdict` derives the judgments for both contributors from these assumptions. The always-on example illustrates a limitation of bare sufficiency. Under sufficiency, a positive difference exists exactly when some setting can avert the outcome.

The theorem `monotone_contingent_iff` connects positive difference making to inequality of intervention responses when X cannot prevent the outcome. A separate counterexample allows prevention. Different response functions alone then need not establish a positive contribution.

For background see [Regularity and Inferential Theories of Causation](https://plato.stanford.edu/entries/causation-regularity/) and Halpern (2015), [A Modification of the Halpern-Pearl Definition of Causality](https://arxiv.org/abs/1505.00162). The library allows a nonactual value of Z and tests only one candidate input at a time. It omits general causal graphs, partitions of endogenous variables, stability under partial restorations, and minimality checks for compound causes. These results describe the stated tests and do not establish agreement with any full Halpern–Pearl definition of actual causation.
