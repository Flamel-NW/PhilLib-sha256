# Belief change, public information, and logical consequence

[Revision](../PhilLib/Epistemology/BeliefRevision.lean) · [Announcements](../PhilLib/Epistemology/PublicAnnouncement.lean) · [Four logics](../PhilLib/Logic/ManyValued.lean) · [Regression examples](../PhilLibTest/BeliefChange.lean)

## Revision and contraction

In the possible-world representation, a state B accepts q when every live world in B satisfies q. Adding worlds weakens the state's commitments. This reversal is essential when comparing the Lean predicates to the usual [AGM postulates for sets of beliefs](https://plato.stanford.edu/entries/logic-belief-revision/). For example, expansion by p intersects B with p.

For a fixed prior B, the Harper construction turns a revision operation R into a contraction H(R). The Levi construction turns a contraction C into a revision L(C).

| Construction | Live worlds | Exact condition for the round trip |
| --- | --- | --- |
| Harper | H(R)(p) = B ∪ R(¬p) | L(H(R)) = R exactly when B ∩ p ⊆ R(p) ⊆ p for every p |
| Levi | L(C)(p) = C(¬p) ∩ p | H(L(C)) = C exactly when B ⊆ C(p) and C(p) ∩ p ⊆ B for every p |

The first condition combines revision inclusion with success. The second combines contraction inclusion with recovery. The proofs work for arbitrary operations on all world predicates. They use extensionality and classical double negation to identify the input after two negations. A language of syntactically distinct belief bases may require additional assumptions about closure or equivalence.

### Ranking and disjunctive factoring

The implementation reuses [closest-world selection](../PhilLib/Logic/Counterfactual.lean) with natural-number plausibility ranks, lower being better. The prior contains every globally minimal world. Revision selects all minimal input worlds. It reduces to expansion for compatible inputs and yields an empty state for an impossible input. No rule updates the ranks themselves.

The theorem `factoring_iff_supplementary` formalizes a semantic version of the disjunctive factoring result attributed to Rott in [Logic of Belief Revision, section 3](https://plato.stanford.edu/entries/logic-belief-revision/). Among operations satisfying success and consistency preservation, the following requirements are equivalent in this setting.

1. Revision by a disjunction selects either one disjunct's result or the union of both results.
2. Every selected p-world satisfying q survives revision by p ∧ q. When some such world exists, those survivors are exactly the result of revision by p ∧ q.

One direction partitions p into p ∧ q and p ∧ ¬q. The reverse direction asks which disjuncts occur among the selected worlds. The library derives factoring for ranked revision without claiming that every AGM operator admits natural-number ranks.

Input monotonicity requires that stronger inputs always select subsets of the worlds selected by weaker inputs. This is equivalent to all worlds tying. Universal decisiveness requires that each revised state accept either q or its negation for every q. The [conditional excluded middle result](../PhilLib/Logic/Counterfactual.lean) makes this equivalent to no ties between distinct worlds. These requirements conflict even on two worlds.

## Truthful public announcements

The [public announcement](https://plato.stanford.edu/entries/dynamic-epistemic/) model keeps the original carrier and restricts accessibility edges to pairs of surviving worlds. A postcondition is evaluated only where the precondition held. An impossible announcement makes the box conditional vacuously true. The formalization covers one agent and a semantic language of relation-dependent predicates. Arbitrary predicates in this language could inspect removed worlds, so the file establishes specific reduction and composition laws rather than a general syntactic elimination theorem.

- When accessibility is reflexive and the prior alternatives agree with the global minima of a ranking, announcing a true fact gives exactly the alternatives selected by ranked revision. If the input contradicts the prior, ranked revision can select previously excluded worlds. Mere restriction cannot.
- Requiring every survivor to retain a successor after every factual announcement is equivalent to reflexivity. Announcing a singleton tests the crucial edge. Combined with [KD45](../PhilLib/Epistemology/KnowledgeBelief.lean), this requirement is equivalent to S5.
- On a reflexive frame, a sentence survives its own announcement exactly when announcing it makes its reevaluated content known. Preservation under every truthful factual announcement is stronger. On a two-world coin model, announcing ignorance of heads preserves that ignorance, while announcing heads removes it.

A Moore sentence asserts p together with ignorance of p. Every surviving alternative satisfies p, so the announcement destroys the ignorance it asserted. The sentence succeeds only if it was nowhere true. On reflexive epistemic and possibility frames, success of **all** Moore sentences is equivalent to the static [Fitch knowability principle](../PhilLib/Epistemology/Knowledge.lean). Each excludes edges to distinct epistemic alternatives. By contrast, truthful factual announcements can teach any true fact even on the two-world countermodel.

## Four consequence relations

[ManyValued](../PhilLib/Logic/ManyValued.lean) gives each atom two independent support flags. Negation swaps the flags. Conjunction requires both positive supports and either negative support. Disjunction is dual. A finite-premise, single-conclusion sequent preserves positive support from every premise to the conclusion. The common language has no primitive conditional, constants, or truth predicate.

| Logic | Gaps allowed | Gluts allowed | Explosion | Excluded middle |
| --- | --- | --- | --- | --- |
| Classical | No | No | Yes | Yes |
| Strong Kleene K3 | Yes | No | Yes | No |
| Priest's LP | No | Yes | No | Yes |
| First-degree entailment (FDE) | Yes | Yes | No | No |

The proofs first lift restrictions on atomic values to arbitrary compounds. They then exhibit all four combinations of explosion and excluded middle. With two distinct atoms, FDE consequence is strictly included in both K3 and LP consequence. Each is strictly included in classical consequence. K3 and LP are incomparable.

The inference from p ∧ ¬p to q ∨ ¬q exposes a further distinction. K3 validates it because the premise cannot receive positive support. LP validates it because the conclusion always receives positive support. FDE permits a glut at p and a gap at q simultaneously, giving a countermodel. Thus the intersection of K3 and LP consequence properly extends FDE. These results concern the specified designated-value semantics. For the underlying interpretation of gaps and gluts, see [Truth Values](https://plato.stanford.edu/entries/truth-values/) and [Liar Paradox](https://plato.stanford.edu/entries/liar-paradox/).

At the other end, some classically valid sequents belong to neither K3 nor LP. Consider the inference from (p ∧ ¬p) ∨ q to (p ∨ ¬p) ∧ q. Both formulas reduce classically to q. In K3 let p be a gap and q true only. In LP let p be a glut and q false only. Each valuation supports the premise but fails to support the conclusion. Here union and intersection refer to sets of sequents, without closing their union under any further rules.
