# Reviewing a PhilLib claim

[Review policy](../FORMALIZATION_GUIDELINES.md) · [Topic register](Audit.md) · [Theorem index](Theorems.md) · [Report form](reviews/README.md)

Preparing a blank worksheet demonstrates how to inspect a claim and records no approval. A researcher can also submit a [competing reading, counterexample or correction](../.github/ISSUE_TEMPLATE/interpretation.md) without requesting a formal review.

Start with one disputed inference. Write down what a reader could infer from it, a serious rival interpretation and a case that could separate them. The [preparation script](../scripts/PrepareReview.mjs) keeps the initial reading separate from the project's proposed defense. The [worksheet generator](../scripts/ReviewPacket.mjs) provides the detailed evidence for the second reading. Both produce working material. An export records no independent assessment.

## Agree on scope and independence

Choose a technical or philosophical task for a specified claim. A reader may take just one task. For technical review seek expertise in Lean and the relevant semantics. For philosophical review seek familiarity with the argument, edition and rival accounts. Agree on what remains outside scope, who can see drafts and how disagreements will be retained. Obtain authorization before contacting anyone or sharing private material.

Ask the reader to disclose prior involvement privately. Authors of the contribution cannot review their own work independently. A close collaboration, supervisory relationship or competing interest may call for recusal. Pause the assignment when independence is unclear. Resolve the concern or find another reader, and keep any useful comments distinct from independent review. A reader can decline without a recorded judgment.

The forms include no reviewer name, signature or preset decision. The project name, citations and code remain visible. This is a staged reading, with no guarantee of anonymity.

## Prepare a local copy

Use the repository root, the [pinned toolchain](../lean-toolchain) and Node.js 22 or later. A maintainer preparing a fresh copy can run the following commands in a separate working directory containing the full project.

```sh
lake build
lake test
lake env leanchecker PhilLib
lake env lean scripts/Index.lean
node scripts/BuildDocs.mjs --check
node scripts/CheckCatalog.mjs
```

The index step writes local caches and regenerates documentation. Compare those documents with the intended snapshot and resolve unexpected differences before review. For separate replication with a source receipt, follow the [reproduction procedure](../CONTRIBUTING.md). Retain the exact snapshot, commands and results with the working materials.

## Prepare the first reading

From the matching checkout, check the selection in memory or create a fresh local directory.

```sh
node scripts/PrepareReview.mjs --check
node scripts/PrepareReview.mjs
```

The default selection tests six different inferences. It is a purposive sample. Its results cannot establish the accuracy of unexamined claims or modules.

| Claim | Focus |
| --- | --- |
| `PhilLib.Epistemology.BeliefScope.definition_conflict` | Knowledge and belief, definability and frame conditions |
| `PhilLib.Ravens.Scope.neutrality_minimal` | Confirmation and the role of individual assumptions |
| `PhilLib.PersonalIdentity.FissionScope.Delayed.exact_strict` | Continuity and identity across dated stages |
| `PhilLib.SocialChoice.Sen.RightsScope.safe_minimal` | Rights, ranking and a fixed background |
| `PhilLib.SuccessorTests.finite_equivalent` | Expressive resources and finite coverage |
| `PhilLib.Agency.standby_trilemma` | Attribution of responsibility and alternatives |

To replace the sample, repeat `--claim` once per theorem or lemma. Put `--check` first for a rehearsal without writing files.

```sh
node scripts/PrepareReview.mjs --claim PhilLib.SuccessorTests.finite_equivalent --claim PhilLib.Agency.standby_trilemma
```

Start at the printed `.lake/review-*/README.md`. Each run creates a new directory. Keep it directly under `.lake` in the matching source tree so the evidence links resolve. The directory contains excerpts and references. Replay still requires the source tree, the pinned toolchain and a build.

1. **Read** `first/01.md` for the explicit statement and bibliography. Verify the cited passage independently. A module reference can be background for a different result. Use the accompanying `first/01.lean` to inspect the theorem, its axioms and named definitions. Run `lake env lean` from the project root with the full relative path to that client. Replace `01` with the desired row number.
2. **Record** the first assessment in a copy of `response/01.md` outside the checkout. Distinguish failures of definition, formal inference and historical attribution. Preserve the original notes before opening the project explanation. For multiple independent readers, keep initial responses separate.
3. **Compare** with `context/01.md`. It contains a challenge, the project's AI-assisted interpretation, proof, cited evidence and replay steps. Apply the checks below. Mark any revised judgment and its reasons while retaining dissent.

### Identify the exact material

`summary.json` records the version, toolchain, normalized source SHA-256, claim names, module fingerprints and hashes of the generated files except the summary itself. The source digest hashes the ordered path and digest pairs produced by [the source manifest](../scripts/Snapshot.mjs), with UTF-8 and CRLF normalized to LF. It is comparable to a replication receipt for that exact tree. A private checkout can differ from a prepared preview. Generate the materials from the tree actually under review. A fresh export of the same selection in the same order allows comparison of the summaries before anyone enters feedback. A matching digest establishes neither reviewer identity nor a successful proof replay.

The included [LICENSE](../LICENSE) applies to project-owned source and explanations. External works are cited only. Obtain access to those works separately. The project license grants no rights to a reader's later comments. Obtain separate permission for retention, quotation, naming, publication and licensing as applicable. Keep permissions and contact details outside these unsigned working materials.

## Select a claim or module

For direct access to the project interpretation, use the full Lean name from the [theorem index](Theorems.md) or the full topic module from the [register](Audit.md). A theorem namespace can differ from its module. The two commands below select one result and the enclosing module respectively.

```sh
node scripts/ReviewPacket.mjs --claim PhilLib.Agency.standby_trilemma
node scripts/ReviewPacket.mjs --module PhilLib.Ethics.Alternatives
```

The generator reads the existing index, source and catalog locally. It writes Markdown to standard output, performs no network requests and changes no review records. To keep a copy, redirect the output to a new private file. Links assume a document at the project root. Elsewhere, use the printed paths and line numbers against the matching checkout. Keep working copies outside the distribution and review evidence directories.

The script rejects missing caches, an index older than the checked Lean inputs, and a selected fingerprint absent from the register. Timestamps and a matching register cannot establish that the compiled objects are current. Rebuild after changes to sources, build settings or tools. For a read-only inspection without caches, follow the register links to the [theorems](Theorems.md), [derivations](Derivations.md) and [semantic checks](SemanticAudit.md).

## Read the evidence in layers

1. **Formal claim.** Compare the explicit type with the source excerpt. Follow the linked definitions to recover the domain, feasibility restrictions and quantifier order. Recheck the exact source file in its module context. A proof excerpt can depend on surrounding imports, variables and namespaces.
2. **Interpretation.** Identify the chosen vocabulary and which conclusions would survive a change of model. A module question and its suggested challenge can concern a different theorem. Name the part of the selected statement they actually test.
3. **Attribution.** The evidence for an interpretation group can come from a primary passage, secondary discussion or internal analysis. Inspect the separate label for each theorem. `attested` proposes alignment with a published result or witness, `adapted` records a change of setting, `local` marks a library inference, and `unresolved` leaves the historical attribution open. A local result entails no claim of novelty.
4. **Sources.** Compare the cited edition, exact passage and argument against the paraphrase. Record whether you inspected a full text, transcript, excerpt or indirect quotation. A separate *passage copy* can lead to an intermediary. For example, the [Chisholm record](../catalog/countermodels/practice.json) identifies a quotation in Pasotti (2015), PDF p. 7. Following the DOI alone cannot establish what was checked. Identify any missing premises or inaccessible material. Check a rival reading even when a source is listed as primary.
5. **Assumptions.** Separate explicit proof arguments, subtype restrictions and commitments carried by definitions or fields. Occurrence in an elaborated proof establishes no minimality claim. Try to drop a premise. Give an alternative proof or an admissible countermodel with the other conditions held fixed.
6. **Tests.** Replay the linked examples. A test of an argument can cover only one part of a theorem. A suggested challenge is a prompt. The worksheet indexes registered comparison probes and case tests, so other clients may need a separate search in [PhilLibTest](../PhilLibTest). For full coverage run `lake test`.

## Worked challenges

| Selection | Question to press | Evidence to request |
| --- | --- | --- |
| [`PhilLib.Agency.standby_trilemma`](../PhilLib/Ethics/Alternatives.lean) | Can an idle controller change responsibility? Does a change of causal route count as an alternative? | Check each pairwise witness. Compare transfer in one direction with agreement in both directions, then replace final actions with routes. Record which premise has changed. |
| [`PhilLib.Abstraction.criterion_conflict`](../PhilLib/PhilosophyOfMathematics/Principles.lean) | Does the conflict persist with just one individual or with two separate criteria? | Identify where the distinct pair enters. Keep the type of the shared relation fixed before changing its domain. Evaluate the historical attribution of each result separately. |
| [`PhilLib.Intention.Intended.reflect`](../PhilLib/Action/Intention.lean) | Does preserving goals suffice to read intentions back through a translation? | Inspect the direction of goal reflection and the local lifting condition on adopted means. Compare the [client examples](../PhilLibTest/AgencyInterface.lean) where a completion adds a means. |

The [comparison glossary](Interactions.md) and [assumption register](Assumptions.md) explain the obligations behind individual relation labels. For a translation, specify what is preserved and reflected, which objects lie outside the image, and what the comparison leaves open.

## Return a scoped assessment

Use the [report form](reviews/README.md) for an actual human assessment. Record the full module name and fingerprint, exact claims examined, role, date, independence, conflicts, materials checked, limitations, dissent and decision. Obtain consent before recording identifying details. A partial review should identify outstanding claims explicitly. Keep the report separate from the unfilled worksheet.

For each objection preserve the reader's wording within the agreed permissions, the affected assumption or passage, the maintainer's response and any remaining disagreement. A correction needs a new check against the revised text. If the reviewer cannot reassess it, leave the question open. A technical success cannot settle a dispute about interpretation.

The fingerprint describes the module and the inputs specified in the [policy](../FORMALIZATION_GUIDELINES.md). It cannot attest that an external text at a URL is unchanged. Preserve edition details and the access date. When the fingerprint changes, preserve the prior report and have the reviewer reassess the affected material before renewing an approval.

Only independent technical and philosophical approvals for the current module qualify it as reviewed under the policy. Self-review, automated checks and AI-assisted notes supply no such approval. Record objections or withheld judgments faithfully. Never infer consent or approval from silence.
