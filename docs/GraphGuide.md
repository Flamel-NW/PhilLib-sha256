# Reading the relation graph

[Open the graph](Graph.html) · [Comparison definitions](../PhilLib/Logic/Comparison.lean) · [Comparison guide](Interactions.md) · [Theorem index](Theorems.md)

Open `docs/Graph.html` from a local checkout in a browser. The page includes its own data, styles, and scripts. The search, evidence table, proof, and links within the graph work offline. Keep the adjacent files available for the external model notes and Lean source links. The [comparison index](Comparisons.md) also works without JavaScript.

Open the [matrices](Matrix.html) to compare a fixed group of readings. The optional `matrices` field of [Relationships.json](Relationships.json) links a related named theorem to a panel. Its cell proofs may specialize the named theorem or use it as context. The panel states its own carrier and assumptions.

Search for a case title such as `Sleeping Beauty`. The matching diagrams link back to the [classic case records](CaseFidelity.md), where each entry gives primary passages, rival readings and tests. The optional `caseStudies` field in [Relationships.json](Relationships.json) lists these links by comparison. Search also for titles in [Countermodels.md](Countermodels.md). Its records use the optional `countermodels` field, with links to transport tests and competing readings. A shared proof link does not identify two scenarios.

## Read a comparison

1. Search for a theorem, term, or carrier such as `KD45`, `ContrapositiveInvariant`, or `Bool`. Combine filters for area and relation. A space between search words requires both.
2. Select a theorem. The type after **Compared over** gives the domain on which the positions are compared. The variables P, Q and R in the diagram refer to the displayed Lean terms in the context of that theorem.
3. Read **Statement and hypotheses** before drawing a conclusion. Use **Show implicit arguments** when present to see types left implicit in the compact signature. **Model scope** summarizes the surrounding module. The theorem's binders provide its precise assumptions.
4. Select **Read the proof offline** to inspect the source excerpt. The link beneath the summary points to this diagram by declaration name. Paste its fragment after `Graph.html` in a checkout of the same version to revisit it.

## Trace a competing interpretation

Combine **Attribution** with **Relation** to find, for instance, local equivalences. Within the derivation review, searching for a source key also finds its contextual uses. Try `williamson-1997` with **Local** and **Equivalent** to find [the knowledge and evidence test](Graph.html#PhilLib.Evidence.base_iff). **Unresolved** is reserved for attributions still awaiting a decision. An empty result means no record currently carries that flag.

Expand **Check the interpretation and evidence** below the model description. The panel shows the limits of the reading and the passage or derivation used in the scope check. When available, **Reassessment** opens the earlier evidence and **Related comparison** opens the diagram for a different test. The latter link is separate from the arrows showing proof dependencies.

Look up the declaration in [Relationships.json](Relationships.json). For a theorem belonging to the [reassessment cohort](GroupReview.md), the optional `groupReview` object gives the note, earlier source key, current source key and basis. Its optional `related` comparison tests a change in interpretation or assumptions. Check both signatures before drawing an inference. The separate `assessments` array tracks the focal results of entry-level reviews.

For the [derivation review](Derivations.md), **Attribution by theorem** opens the argument for the selected result. The `origin` object in the manifest reports `role` (attested, adapted, local or unresolved), a link in `note` and any follow-up diagrams in `related`. For local or unresolved results `source` is null. A work in `context` supplies background only, even when other theorems in the group come from that work. Compare the [conflict](Graph.html#PhilLib.Interactions.ties_conflict) with [independence](Graph.html#PhilLib.Interactions.untied_independent) after the tie constraint is lifted.

## Inspect assumptions

Expand **Check assumptions** to see proposition-valued binders in the compiled type. The [semantic audit](SemanticAudit.md) distinguishes these from restrictions built into the carrier. For instance, the [shared-ties conflict](Graph.html#PhilLib.Interactions.ties_conflict) needs two size conditions as well as a subtype, while [modal collapse](Graph.html#PhilLib.Interactions.fitch_collapse) restricts the frame through the subtype alone.

In the manifest, `premises` lists each proposition, its position among all outer binders and whether the proof term mentions the corresponding variable after head reduction. `subtypeCarrier` tests whether the carrier directly uses Lean’s subtype constructor. Neither check unfolds philosophical definitions. Follow `semanticReview` for one focused question about the module.

## Interpret the evidence

For a binary comparison the four cells distinguish models of both positions, P alone, Q alone, and neither. The labels summarize information carried by the [comparison predicate](../PhilLib/Logic/Comparison.lean).

| Label | Interpretation under the given hypotheses |
| --- | --- |
| Realizable | The comparison entails the existence of a model in that region. |
| Impossible | The comparison rules out every model in that region. |
| Open here | The comparison predicate by itself gives no verdict. Additional facts or a stronger theorem may decide this case. |

For example, [S5 strictly implies S4 on a two-world carrier](Graph.html#PhilLib.Interactions.s5_s4). Under `Strict`, both positions hold together in some model, and another model satisfies S4 alone. An S5-only model would contradict the forward implication. The status of the fourth region is left open by `Strict` itself.

A [trilemma](Graph.html#PhilLib.SocialChoice.Sen.liberal_paradox) has one three-way joint constraint. Each pair can be satisfied, potentially by a different model. No model satisfies the triple. A `Reversal` instead compares the judgments of two rankings about one pair of alternatives and has no four-region table.

### Inspect an indexed family

For [minimal conflict](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.safe_minimal) and [minimal sufficiency](Graph.html#PhilLib.Ravens.Scope.neutrality_minimal) the cards identify the index type I, a fixed background B, a family F and, when applicable, a goal G. The individual commitments are F(i) for i in I. B is never deleted. With minimal conflict every deletion permits a model of the remaining family. With minimal sufficiency every deletion permits a model of the remaining family that falsifies G. The full family must have a model in the sufficient case. The witnesses may differ across deletions. Neither statement compares the cardinalities of alternative families.

## Test a restriction

Set **Assumptions** to **Explicit restrictions** and select a relation such as **Conflict**. Expand **Check assumptions** to read the local argument, follow the Lean tests and open named refinements where present. The filters for a proof argument and a restricted subtype overlap. **Both restrictions** shows their intersection.

For example, the [Newcomb comparison](Graph.html#PhilLib.Newcomb.recommendation_conflict) needs strict evidential advantage for its conflict and an asymmetric recommendation. At a tie the causal order can extend the strict evidential part. The [full review](Assumptions.md) explains how this differs from equality of the two rankings. In the machine-readable export, `assumptionReview` supplies the note, argument, variations, test links and named refinements. For the other comparisons, set **Assumptions** to **Implicit assumptions** or choose **Definition**, **Structure field** or **Model choice**. Open [strategy-proofness](Graph.html#PhilLib.SocialChoice.strategy_monotone) to trace the role of a finite voter list. Each `implicitReview` has a focal `term`, the `path` of constants connecting the original theorem to it, and links to the analysis, tests and any named refinements. The path may include a reference in a type, a definition or a proof. It provides a way to inspect the choice, without certifying its necessity. See the [complete review](Implicit.md).

## Follow a proof connection

Select a link under **Proof connections** to follow a direct dependency between two indexed comparisons. For example, [S5 versus KD45](Graph.html#PhilLib.Interactions.s5_kd45) reuses a witness from the S5 versus S4 comparison. The link alone does not establish an implication between S4 and KD45. In fact the [independence theorem](Graph.html#PhilLib.Epistemology.s4_kd45_independent) realizes all four combinations on two-world frames.

When a target lies outside the active filters, following the link clears the filters. Browser history returns to previous theorem selections. The connection view only includes other indexed comparisons directly referenced by the compiled proof term. Helpers, unindexed results, and transitive dependencies can also matter. Identical displayed terms in different theorems remain separate occurrences. Composing results requires checking their types and assumptions in Lean.

## Regeneration

The [relationship export](Relationships.json) includes an `assessments` list for each comparison. Each item identifies the topic, the focal result, an optional revision and the [source note](SourceReview.md). The basis refers to the focal passage. Consult the revision’s own audit group for its source. The link between two readings is editorial. Any logical relationship must be justified by the Lean statement.

The API extraction stage records the comparison kind, carrier, and ordered arguments of the elaborated conclusion, plus direct constant references from the proof. The renderer fills [the template](../scripts/Graph.html) with these records and module metadata. Follow [the contribution guide](../CONTRIBUTING.md) to regenerate all documentation, then run `node scripts/CheckGraph.mjs` from the project root. The check compares the diagrams and direct dependencies with the Lean export and exercises navigation and evidence labels.
