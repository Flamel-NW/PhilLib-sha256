# Formalization and review guidelines

[Contribution workflow](CONTRIBUTING.md) · [Scope register](docs/Audit.md) · [Review form](docs/reviews/README.md)

## 1. State the interpretive question

Identify a claim in the primary text or a well-established reconstruction. Record an edition and page, section, proposition or other locator in the topic guide when attributing a specific claim. Provide a stable URL or DOI in [the source catalog](catalog/sources.json). Distinguish a historical attribution from a reading proposed for analysis.

Explain the selected primitives, their intended meanings and at least one serious alternative. If two accounts use different vocabularies, state how to translate between them. A name such as knowledge, causation or rationality should never by itself license transferring a theorem.

| Claim in a paper | Evidence to retain |
| --- | --- |
| Established result | Source passage, aligned assumptions and conclusion |
| Reconstruction | Interpretation, choices left open by the text and a rival reading |
| Generalization | Explicit map from the earlier result, proof of recovery and evidence of wider scope |
| Candidate original result | A precise claim, closest textual and formal precedents, differences in hypotheses and an independent assessment of novelty |

In the [derivation index](docs/Derivations.md) apply the distinction to each theorem. Mark a published statement or concrete witness with aligned assumptions `attested`. Use `adapted` when transferring an argument to a different setting. Use `local` when the inference depends on library definitions or added tests and there is no specific attribution. Mark a genuinely undecided historical attribution `unresolved` and explain the missing evidence. A source for incompatibility alone leaves the two realizability proofs in `Conflict` to be justified. Check the converse witness separately when claiming `Strict`.

These are attribution decisions. The module categories `infrastructure`, `reconstruction` and `comparison` in the catalog describe the role of a module. They do not confer priority.

For a `primary` check, identify an original passage and explain which part of the reconstruction it motivates. For a `secondary` check, identify the discussion and its scope. Use `internal` for a library construction whose support is mathematical, giving the relevant definitions or dependencies as locator. In particular, a proof using an existing idea on a different model class cannot be attributed to an author solely because that author's name occurs in a module guide. Record the evidence through [the registration workflow](CONTRIBUTING.md#register-a-reading).

## 2. Model the claim

- Give the carrier and quantify over precisely the intended objects. Explain whether the domain is inhabited, finite, fixed across worlds or restricted to a subtype.
- State the expressive resources. Quantifying over every predicate can validate a converse that fails in a restricted language. A finite ranking may ensure existence of minima that an unrestricted ordering lacks.
- Separate definitions, philosophical premises and auxiliary mathematical hypotheses. Express disputable principles through parameters and fields.
- Identify the object language and metalogic. For instance, using classical reasoning about K3 does not grant excluded middle to every K3 formula.
- Distinguish model entailment, derivability and interpretation by a translation. The [semantic interfaces](docs/Semantics.md) keep these obligations separate. For a translation give the sentence map, reduct, satisfaction condition and direction of the desired inference. Check expansion or provide a direct reflection proof before claiming conservativity.
- Record any reliance on classical reasoning, impossible antecedents, empty classes, null events, absence of successors, self-reference, ideal agents or exact numerical inputs.

## 3. Test both directions

Use the [comparison glossary](docs/Interactions.md). A forward implication alone leaves its converse open. Supply admissible witnesses for strict implication, independence and conflicts. For competing rankings a reversal concerns one pair. A minimal conflict requires a satisfiable background and a model after each single deletion. An inclusion-minimal family need not have minimum cardinality among possible explanations.

Try an empty type, a singleton and the smallest informative countermodel when meaningful. Check the converse, a weakened hypothesis and the strongest competing interpretation. Explain any case where quantifier order or a shared parameter changes the result. [Frame scope](docs/Scope.md) gives an example.

## 4. Record the evidence

Each source file under `PhilLib/<Area>/` has a record in [modules.json](catalog/modules.json). The record supplies a model scope, guide, question for review, kind and bibliography keys. Infrastructure may use an empty source list for internal constructions. [readings.json](catalog/readings.json) maps every named theorem exactly once to a related group in its own module. Write a specific interpretation and a limit for each group. Split a group if the limit cannot be applied to all members.

The machine audit permits only `propext`, `Classical.choice` and `Quot.sound` as transitive axioms. Keep proof checking in Lean. Rendered prose and diagrams add no logical authority. A successful build cannot certify that a chosen primitive is historically or philosophically adequate.

## 5. Assign maturity

| Level | Meaning |
| --- | --- |
| Experimental | A maintainer explicitly flags the formulation as provisional. |
| Verified | The Lean checks pass. This alone says nothing about the interpretation. |
| Documented | The checked declaration is accompanied by an interpretation, limitation, guide and applicable source context. |
| Reviewed | Independent technical and philosophical approvals are recorded for the current fingerprint. |
| Stable | Both approvals remain valid and an explicit versioned maintenance decision covers the API. |

The evidence requirements for **Reviewed** and **Stable** continue to apply to individual modules. See the [post-release review process](docs/ReviewGuide.md).

All indexed theorems must be documented before the publishing checks pass. A module may remain experimental despite complete documentation. The independent review columns remain pending until there is actual evidence. AI analysis, self-review, authorship and a passing CI run cannot supply independent approval.

## 6. Maintain independent reviews

A technical reviewer should replay proofs, inspect types and hidden arguments, test vacuity, verify dependencies and try a downstream import. A philosophical reviewer should inspect sources, challenge the translation, assess rival readings and document the scope of endorsement. Both roles require independence from the contribution being reviewed. Record disagreements without treating acceptance of a reconstruction as endorsement of its premises.

Use [the review form](docs/reviews/README.md) for each role. In [reviews.json](catalog/reviews.json), key active decisions by the full module name. An empty object means no recorded approvals. An entry may set `experimental` to true. For each approved role (`technical` or `philosophical`), record `reviewer`, `date` in YYYY-MM-DD, `independent` set to true, `decision` set to `approve`, `evidence` as a path in `docs/reviews/`, and the full `fingerprint` from the [register](docs/Audit.md). A `stable` object needs a `version` and a `rationale`.

The fingerprint covers normalized local source text, local imports, the toolchain, the guide, the module record, its reading groups, passage checks, focal reviews for the module’s selected results and revisions, group reassessments, theorem attributions, the module’s semantic check, the previous and additional source records, the source dependencies of a linked comparison, linked argument records, the source trees of their client suites and cited metadata. Changes invalidate active approvals. Preserve historical evidence and clear affected entries before regenerating the register. A reviewer must check the new material before renewing approval. An external publication can change at the same URL. Record editions or archived versions in the report and revisit those sources when warranted.

The checker validates the structure and version of an approval. People must confirm identity, independence, consent, source fidelity and the truth of each report.
