# How to compare two positions

[Comparison calculus](../PhilLib/Logic/Comparison.lean) · [Comparison index](Comparisons.md) · [Cross-domain examples](../PhilLibTest/Comparisons.lean) · [Model notes](Models.md)

A position assigns a proposition to each member of a specified class. For example, the members can be frames, rules for attributing responsibility, or individual inferences. Read the type of that argument first. A comparison over two-world frames supplies concrete counterexamples to unrestricted implications. A positive implication proved only for two-world frames still needs a proof before it can be used for larger frames.

| Claim | What a proof supplies |
| --- | --- |
| `Implies P Q` | Every P satisfies Q. The converse is left open. |
| `Equivalent P Q` | Both implications on the same class, possibly with no positive instances. |
| `Separates P Q` | One model of P that fails Q. |
| `Strict P Q` | An implication P to Q, a model of P, and a counterexample to the converse. |
| `Compatible P Q` | A model satisfying both. |
| `Incomparable P Q` | A countermodel to each direction. |
| `Independent P Q` | Both countermodels, a joint model and a model satisfying neither. |
| `Conflict P Q` | P and Q each have a model, and no model satisfies both. |
| `Trilemma P Q R` | Each pair has a model, and the three have no joint model. |
| `Reversal P Q` | P ranks x above y while Q ranks y above x for some pair. |

`Strict.trans` composes two comparisons on a common carrier. `Equivalent.eq` permits substitution throughout a comparison. Pulling an implication or equivalence back along a map from a new class of models preserves validity. Restriction can remove a countermodel, so `Strict.pullback` asks for a surjection as a sufficient condition. `Conflict.strengthen` similarly requires a witness for the stronger premise.

The [index](Comparisons.md) lists applications whose **outer conclusion** is a comparison predicate after opening binders. It counts each theorem once, including comparisons of formal conditions and tests. General rules of the calculus and ordinary Lean implications, biconditionals and negations remain in the [full theorem index](Theorems.md). For example, `Agreement.agreement` is a substantive result about equality of two rates. It has no comparison predicate at its head.

## Modal quantification

[Quantified](../PhilLib/Logic/Quantified.lean) fixes an outer type of objects D. A predicate E selects the objects quantified over at each world, and predicates P can be evaluated on every member of D even at worlds where it falls outside E. Variables retain the same object across worlds. This combination matters for the correspondence results.

| Schema | Equivalent condition along any edge w to v |
| --- | --- |
| Barcan, ∀x □P(x) → □∀x P(x) | Every member at v is a member at w. |
| Converse Barcan, □∀x P(x) → ∀x □P(x) | Every member at w is a member at v. |
| Both | The two local domains are equal. |

Symmetry makes the two conditions equivalent. On a directed edge the four combinations are realized by a constant domain, growth, shrinkage, and replacement. All four examples retain one permanent individual. Disconnected components may have different domains even when both schemata hold. For background on quantifiers in modal contexts see [Modal Logic](https://plato.stanford.edu/entries/logic-modal/).

## Which conditionals support which inferences?

[Conditionals](../PhilLib/Logic/Conditionals.lean) compares three readings of a case consisting of a point, an antecedent and a consequent. The strict reading considers all worlds in the carrier. The ranked reading considers all antecedent worlds at the least natural-number distance from the point. The material reading evaluates both clauses at that point. An impossible antecedent satisfies each reading.

* Universal entailment always implies the ranked reading. They coincide on every case precisely for rankings that are flat at every point.
* Ranked conditionals validate modus ponens exactly when the actual world is among the closest worlds to itself. With a true antecedent, agreement with the actual consequent for all cases requires the actual world to be uniquely closest.
* For one centered three-world ranking, universal entails ranked and ranked entails material, both strictly. The first separating example uses a contingent actual truth. The second uses a false but possible antecedent.

[Interactions](../PhilLib/Logic/Interactions.lean) reuses the same ordering for [belief revision](BeliefChange.md). Suppose every input p selects a set of live worlds R(p). Requiring R(p) ⊆ R(q) whenever p entails q, at every point, is equivalent to agreement with the strict reading. After every input, deciding each proposition is equivalent to conditional excluded middle at the given point. On two worlds, strict agreement everywhere and this last principle at one point conflict. Using a different ordering for plausibility and similarity would remove the shared parameter in these proofs. See [Counterfactuals](https://plato.stanford.edu/entries/counterfactuals/).

## Knowledge, belief and closure

[KnowledgeBelief](../PhilLib/Epistemology/KnowledgeBelief.lean) interprets K and B by universal quantification over possibly different alternatives. S4 and KD45 admit all four combinations on two-world frames. Adding factivity to KD45 gives exactly S5. Under S5 for K and seriality for B, the principles Kp → Bp and Bp → BKp together are equivalent to equality of the two relations. Replacing the second principle with Bp → KBp leaves room for false belief. An agent who takes just one fixed world seriously can know what they believe while being wrong.

[Closure](../PhilLib/Epistemology/Closure.lean) asks whether an analysis of knowledge can reproduce all judgments of a rival analysis. In the Ford example, relevant-alternatives knowledge strictly implies justified true belief. Both fixed-relation analyses preserve modus ponens in every model. The [zoo](../PhilLib/Epistemology/Tracking.lean) violates this closure condition. Hence neither analysis on that space, under any choice of the specified relations, matches tracking on every proposition. The argument leaves open analyses that vary alternatives with the proposition or context.

The Fitch comparison uses the same reflexive relation for knowledge and possibility. Unrestricted knowability then amounts to every truth being necessary. The [original proof](../PhilLib/Epistemology/Knowledge.lean) states its more general assumptions separately. See [Epistemic Logic](https://plato.stanford.edu/entries/logic-epistemic/) and [Epistemic Closure](https://plato.stanford.edu/entries/closure-epistemic/).

## Reference, gaps and the liar

[Descriptions](../PhilLib/Language/Descriptions.lean) compares denying a Russellian description sentence with predicating the negated property while preserving a uniqueness presupposition. The readings agree exactly when the description has a unique bearer. For the modal comparison, each world has one bearer. Agreement between de dicto and de re readings for every predicate and evaluation world is equivalent to rigidity. Varying the predicate on a fixed nonrigid two-world description yields all four combinations. See [Presupposition](https://plato.stanford.edu/entries/presupposition/) and [Rigid Designators](https://plato.stanford.edu/entries/rigid-designators/).

[Truth](../PhilLib/Language/Truth.lean) assumes the value equation v = ¬v motivated by a transparent, self-denying sentence. With positive and negative support recorded separately, its solutions are the gap and the glut. Exhaustiveness, consistency and the equation are pairwise compatible and jointly impossible. Among the [four consequence relations](BeliefChange.md) tested here, a solution exists just when explosion or excluded middle fails. This is a fixed-point calculation. Constructing self-reference and interpreting an entire truth language are outside its scope. See the [Liar Paradox](https://plato.stanford.edu/entries/liar-paradox/).

## What do truth values forget?

[Vagueness](../PhilLib/Language/Vagueness.lean) treats a predicate of precisifications as a sentence. Positive support means truth on every precisification, negative support means falsity on every one. On a nonempty space a borderline sentence has the same support pair as a failed description presupposition and the K3 solution of the liar equation. [Support](../PhilLib/Language/Support.lean) proves the value comparisons without identifying their explanations.

Consider a borderline p. Both p and ¬p have gap values. The pairs (p, p) and (p, ¬p) supply identical inputs to any truth function on these values. Only the latter disjunction is supertrue. Consequently the two support pairs determine supertruth of the disjunction for **all** inputs exactly when the space has at most one precisification. On the empty space both supports hold vacuously, which explains the nonemptiness assumption in `borderline_fixed`.

For a finite sorites sequence with opposite endpoints, each precisification has a failed tolerance step. Two precisifications can disagree about which step fails. Thus every precisification can have a boundary without any single step being a boundary on every precisification. See the [Sorites Paradox](https://plato.stanford.edu/entries/sorites-paradox/).

## Moral dilemmas and responsibility

[Dilemmas](../PhilLib/Ethics/Dilemmas.lean) separates ideal from feasible alternatives. Ought-implies-can for every proposition requires exactly that every world have an alternative both ideal and feasible. Identifying the two relations gives seriality. Restricting feasible worlds to actuality gives reflexivity. A normal box gives rise to individually possible but jointly impossible duties at w exactly when w has no ideal successor and at least two distinct worlds exist.

For arbitrary obligation predicates over feasible actions, each pair of ability, closure under conjunction and a genuine dilemma can hold together. All three cannot. One witness allows every proposition to be obligatory, including the impossible. Its role is to test dropping ability. See [Moral Dilemmas](https://plato.stanford.edu/entries/moral-dilemmas/).

[Alternatives](../PhilLib/Ethics/Alternatives.lean) uses a standby controller in a two-action model. A decision may pass without intervention even though the final action would be the same under every decision. The principle that responsibility requires another possible final action conflicts with a separate principle that actual nonintervention suffices for responsibility. The latter is a contested premise. A rule requiring both conditions assigns responsibility in an open case and withholds it in the standby case. See the discussion of Frankfurt cases in [Arguments for Incompatibilism](https://plato.stanford.edu/entries/incompatibilism-arguments/).

## Confirmation and abstraction

[Confirmation](../PhilLib/Science/Confirmation.lean) uses exact counts for H and E, H alone, E alone, and neither, in that order. H, its complement, and E have positive counts. Both P(H given E) > P(H) and P(E given H) > P(E given ¬H) reduce to ad > bc. Having a posterior above one half is independent of raising the prior. Entailing evidence that rules out some sample points strictly implies positive relevance. [Hempel's ravens](Ravens.md) tests which qualitative rules can agree with this local criterion. See [Confirmation](https://plato.stanford.edu/entries/confirmation/).

[Principles](../PhilLib/PhilosophyOfMathematics/Principles.lean) compares equality conditions for abstraction operators. One output determines the other exactly when its identity criterion refines the other's. With two distinct individuals, distinct singleton concepts have the same cardinality. Coextension is therefore strictly finer than equinumerosity. Demanding that **one** relation satisfy both criteria creates a conflict. Separate operators with suitable codomains can coexist. Requiring all extensions to be individuals of the original domain leads to the separate diagonal argument in [Abstraction](../PhilLib/PhilosophyOfMathematics/Abstraction.lean). See [Frege's Theorem](https://plato.stanford.edu/entries/frege-theorem/).
