# Contributing a philosophical argument

Read the [formalization guidelines](FORMALIZATION_GUIDELINES.md). State the question, cite the original text or a reliable source, and explain any simplifications. Split the argument into independently checkable claims so contributors with different philosophical commitments can reuse the results. Write code, comments, documentation, and diagnostic messages in English.

**Adding a topic?** Follow the [single-record walkthrough](docs/ContributeTopic.md). It combines the module, readings, evidence and assumption reviews in one file. The underlying checks apply to both formats.

1. Create `PhilLib/<Area>/<Topic>.lean` with minimal imports and its own namespace under `PhilLib`. Import it in `PhilLib/<Area>.lean`. Register any new area in [PhilLib.lean](PhilLib.lean). Keep area entry points free of declarations. Topic modules should import the specific dependencies they use.
2. Define objects, relations, and theoretical assumptions separately. Put philosophical commitments in structure fields or theorem parameters. Avoid building the conclusion into a definition. Document any reliance on vacuous truth, fixed domains, quantification over all predicates, or idealized agents.
3. Prove a general result. When possible, supply a model satisfying the assumptions or a counterexample after dropping one. Use the [comparison calculus](PhilLib/Logic/Comparison.lean) when comparing predicates on a common carrier. Limit conclusions to the interpretations tested.
4. Give every named declaration an English docstring. Keep the declaration keyword and name on one line, as in `theorem name`. Use plain top-level declarations within namespaces. Extend the [extractor](scripts/Index.lean) and its tests if you introduce new declaration forms.
5. For a new topic record, put client examples in `PhilLibTest/<Area>/<Topic>.lean` with a direct import of the topic. For a centrally registered module, add examples to an appropriate file under `PhilLibTest/`. Include any new test module in [PhilLibTest.lean](PhilLibTest.lean). Exercise positive and negative results, including cases where a disputed hypothesis fails. Link the modeling choices, sources and limitations from [Models.md](docs/Models.md).
6. Add a [topic record](catalog/topics/Logic.SuccessorTests.json) and any new [references](catalog/sources.json). For modules already in the [central register](catalog/modules.json), update their [interpretive groups](catalog/readings.json) in place. Use fully qualified theorem names. Each result must occur in exactly one group belonging to its own module. The [review register](docs/Audit.md) is generated. Keep the [active reviews](catalog/reviews.json) empty for a new module unless independent approval has actually been given.

Start with a [working client and rival reading](docs/Workshop.md). The [interpretation report](.github/ISSUE_TEMPLATE/interpretation.md) and [technical report](.github/ISSUE_TEMPLATE/technical.md) separate questions about the source from questions about the implementation. During private development, share reports only through an authorized project channel.

## Contribution terms

Follow the [public file boundary](docs/Reproduction.md#public-file-boundary) before staging changes. Configure both local hooks in every clone. Review the contents of newly listed paths and check the staged tree before sharing it.

Submit work you have the right to contribute under the project's [Apache-2.0 license](LICENSE). Unless you explicitly state otherwise, contributions intentionally submitted for inclusion are governed by section 5 of that license. Flag any separate agreement or exception before inclusion so a maintainer can assess it.

For borrowed or adapted material, identify the source, author, edition or revision, affected files, changes, applicable terms, required notices and the basis for including it. Provide a citation and an original explanation when permission to copy is uncertain. Do not attach the full work to establish a reference. Identify any machine assistance. Use a public credit name you are comfortable sharing. Avoid adding personal addresses to project files. Review reports and reviewer identities require a separate agreement.

Maintain [project credits](CREDITS.md) and [citation metadata](CITATION.cff) when a credit decision changes. Distinguish authorship of the Lean implementation from attribution of the underlying argument.

## Register a reading

For centrally registered modules, follow the steps below. New topic records supply group memberships, evidence and origins directly. Keep shared data such as source and theory identifiers in their existing registers.

Use the first fully qualified theorem in a group as its key. The key is a stable link, so preserve the order where possible. When a key changes, update all references in the same change.

1. In [theory entries](catalog/theories.json) provide an existing discipline, a specific title, any useful aliases, a list of group keys and a concrete next target. An empty list marks a planned entry. Every group needs at least one entry. A shared group can connect multiple readings of one question.
2. Add one item in a JSON array under `catalog/checks/`. The [foundation checks](catalog/checks/foundations.json) illustrate the schema. Copy the group's ordered member names only after checking the assumptions and conclusions of each one. Use the first name as `key`. Identify the interpretive basis, its locator and the scope of the argument. Mark the action `retain`, `qualify` or `correct` and update the reading text itself. A check on an existing reading is distinct from independent approval.
3. List each attributed work in [the source catalog](catalog/sources.json) and the relevant module. When a distinct reading copy was consulted, add its HTTPS link as `textUrl` alongside the publication URL. Index identified authors in [the author register](catalog/philosophers.json). Omit uncertain attributions. An internal derivation has a null source and a locator giving its defining assumptions or proof dependencies.
4. Add reusable declarations to [the concept register](catalog/concepts.json) and classic arguments to [the case register](catalog/arguments.json) as applicable. Use the [discipline list](catalog/disciplines.json) to classify new topics. The comparison data in [Relationships.json](docs/Relationships.json) is generated from compiled types.
5. For each scoped entry maintain one record in [catalog/fidelity](catalog/fidelity). Choose an indexed comparison for `result`. Cite a work, URL and locator, explain the inference in `finding`, and give a concrete competing interpretation in `rival`. Use `primary` for a directly consulted formulation, `secondary` for expositions and `internal` with a null URL for a library definition. Specify any limits of access. Use `retain` for the existing reading, `qualify` for a scope restriction and `revise` with a distinct indexed `repair` when adding a new comparison. Both proofs must belong to that entry. Keep the passage for the focal reading distinct from the sources for its alternative.

6. For a [reassessed group](docs/GroupReview.md), preserve the [original cohort](catalog/secondary-baseline.json). Update the current source, locator, scope and action in the corresponding check. In [catalog/reassessment](catalog/reassessment) use the same key, give the work and the strongest relevant rival, and cite any additional work by bibliography key in `additional`. A `repair` names an indexed comparison in another group with a shared topic. Explain the change of assumptions. Append new comparisons in separate groups so the historical membership remains traceable.

7. For the [derivation index](docs/Derivations.md) preserve the [original checks](catalog/internal-baseline.json). Each record in [catalog/origins](catalog/origins) gives one ordered `results` array with each `name` and its `origin`. For attested or adapted results repeat the primary source key and summarize its passage. For an entirely local group keep the check internal and put any background reference in `context` with its locator. Use `related` for comparisons in other groups on the same topic. Add follow-ups to [the new checks](catalog/checks/origins.json) and [their attributions](catalog/origins/extensions.json).

8. Preserve the [primary baseline](catalog/primary-baseline.json). The corresponding [attributions](catalog/attribution) identify the current reference, precise locator, assessment and ordered result labels. If a group has only local results, a primary reference can still identify the motivation. Use `unresolved` for a specific historical question, with a reason in the assessment. The [complete export](docs/Attributions.json) records a null theorem source for both local and unresolved results.
9. Add one [semantic check](catalog/semantics) per module. Connect a definition to a result and explain the assumption and a concrete probe. Distinguish proposed tests from checked countermodels. The [extractor](scripts/Index.lean) reports separate proof arguments and direct subtype carriers.
10. For each comparison with either feature, add one record in [catalog/limits](catalog/limits). Identify the role of the restriction in `analysis` and describe the exact change and outcome in `test`. Each `probes` entry names a `-- probe: id` line immediately preceding an `example` in the corresponding [Lean suite](scripts/Assumptions.mjs). Use optional `lemmas` for named refinements. Check both directions, distinguish failed realizability from incompatibility, and specify what stays fixed in each countermodel. See the [assumption review](docs/Assumptions.md).
11. For each other comparison add a record in [catalog/implicit](catalog/implicit). Choose one focal `kind` from `definition`, `field` and `model`. The `term` must name a public definition or type reachable through constants in signatures or proofs. Explain its role in `analysis`. Link the `probes` to [the corresponding suite](scripts/Implicit.mjs) and precede each probe marker with an English comment describing the variation and result. List local named refinements in `lemmas` where applicable. A single test can serve several statements if its scope is clear. Check that the model, quantifiers and implication direction match the claim. See the [implicit review](docs/Implicit.md).

After modifying an existing proof or definition, inspect the affected scope notes, downstream group memberships and citations. A member list catches silent additions to a group. Its presence does not verify that a changed proof still matches an old reading.

## Choose a comparison

Use `Implies` for a forward result and `Equivalent` for both directions. A proof of `Strict` also needs a positive example and a countermodel to the converse. Two separating examples give `Incomparable`. For `Independent` also provide a joint model and one satisfying neither position. Prove separate satisfiability for a `Conflict` and pairwise satisfiability for a `Trilemma`. A disagreement between strict rankings on a single pair supports `Reversal`. See the [comparison guide](docs/Interactions.md) for examples.

The comparison index looks at the head symbol of the conclusion after opening parameters. Use the predicate directly as the outer conclusion to make a result discoverable. If the appropriate conclusion is an equality or an ordinary logical connective, keep that statement. It will appear in the full theorem index.

For fixed assumptions use the [background API](docs/Background.md). When a general theorem in the calculus has arbitrary positions as parameters, keep it in an infrastructure module. When an application uses a new comparison predicate, supply its model type, endpoint interpretation and evidence rules in both renderers and tests.

## Preserve imports and attribution

The [foundation contract](catalog/foundation-contract.json) pins the twelve imports in `PhilLib.Foundations` and 233 named signatures in this development series. The [import map](docs/Imports.md) uses Lean's compiled headers. Keep the foundation closed under imports and avoid importing a whole area from a topic. The [semantic interface guide](docs/Interfaces.md) lists the intended clients. New named results may be added without modifying a baseline.

For the [world and domain interfaces](docs/Worlds.md), keep the [old signatures](catalog/worlds-0.json) fixed. The [migration rule](scripts/Worlds.mjs) predicts the current signature from the previous one for this specific list only. The [Lean client check](scripts/CheckUniverses.mjs) checks each declaration at the old type and at higher levels. Do not erase universe annotations globally or infer model equivalence from a type check.

The [baseline](catalog/api-0.2.0.json) records the module, declaration kind and normalized explicit signature for all 862 named declarations of tag 0.2.0, extracted with its pinned Lean version. Keep a compatible alias or wrapper when moving a public declaration. Do not regenerate the baseline to silence a failure. A planned breaking change needs a migration note and review. A Lean upgrade can change printing, so investigate deltas against both toolchains before revising a contract. Signature equality does not certify definition bodies, generated projections or interpretive equivalence.

When changing a definition, follow its consumers, test the intended behavior and revisit affected reading notes. A change to a reviewed source, local dependency, guide or reference invalidates the corresponding fingerprint. Follow the [review procedure](FORMALIZATION_GUIDELINES.md) to keep previous evidence available.

## Verify your changes

Use the pinned Lean toolchain and Node.js 22 or later. All commands run in the checkout. The index script extracts Lean data into the ignored `.lake/` directory, then runs a Node renderer without installing packages. It uses no network services.

```sh
lake build
lake test
lake env leanchecker PhilLib
lake env lean scripts/Index.lean
node scripts/BuildDocs.mjs --check
node scripts/CheckCatalog.mjs
node scripts/CheckTopics.mjs
node scripts/SyncCounts.mjs
node scripts/CheckPaths.mjs --source
lake env node scripts/CheckUniverses.mjs
lake env node scripts/CheckFinder.mjs --imports
node scripts/CheckReviewPackets.mjs
node scripts/PrepareReview.mjs --check
node scripts/CheckDistribution.mjs
node scripts/CheckExplorer.mjs
node scripts/CheckGraph.mjs
node scripts/CheckMatrix.mjs
lake env node scripts/CheckExamples.mjs
```

On Windows, you can replace `lake` with `.\lake.ps1`. Inspect the generated API, theorem, comparison, bibliography and audit Markdown files, plus the four HTML files in `docs/`. Edit [the catalog renderer](scripts/BuildDocs.mjs), [declaration finder](scripts/Finder.html), [comparison explorer](scripts/Explorer.html), [graph template](scripts/Graph.html) or [matrix template](scripts/Matrix.html) for presentation changes. Run `node scripts/SyncCounts.mjs --write` after indexing to refresh the computed README totals. Review any changes to theory coverage and version metadata separately.

The default build and independent Lean examples in guides reject undeclared implicit parameters and treat warnings as errors. Tests reject unfinished proofs, new global axioms, and proofs that rely on trusted native evaluation. The index generator checks for source modules missing from the umbrella import. Keep metaprogramming checks in the tests and index generator.

## Document a classic case

Add the argument and its interpretation groups to [the argument register](catalog/arguments.json). In [the case records](catalog/case-studies.json), distinguish the scenario, disputed claim, assumptions, rival, variation and scope. Cite each relevant primary passage with a locator and a paraphrase. Include the exact Lean names of the focal proofs and at least one indexed comparison. Register each theorem’s origin separately, especially when a converse or a consistency witness goes beyond the text.

In a case suite imported by `PhilLibTest`, give each example a short comment followed by `-- case: argument-id` immediately above `example`. Register new suites in [CaseStudies.mjs](scripts/CaseStudies.mjs). Regenerate the views and check the links with `node scripts/CheckCatalog.mjs`. The checks verify membership and links. A reviewer still needs to compare the premise and its variation with the text.

## Review another argument

Every [argument](catalog/arguments.json) belongs to exactly one of the classic or [further](catalog/countermodels) collections. In the latter, choose the role of the witness separately from the origin of each theorem. Record the source, locator and access level. Use `passage` for the consulted text, `transcript` for a searchable transcription with the surrounding argument, `indexed` for short excerpts and `quotation` for indirect access. Identify the edition and recheck mathematical symbols against the page when available. Document any source copy, rival, transfer requirement, failed variant and links to earlier or competing arguments. Explain which assumptions have a necessity proof.

Add a compiled example to the corresponding suite in [Countermodels.mjs](scripts/Countermodels.mjs). Place its description and then `-- argument: argument-id` above the example. A related argument is a reading suggestion. To claim a formal transfer, prove that the relevant witness or obstruction survives on the new carrier.

## Compare readings across modules

Specify both projections, the class of common cases and the evidence for any preservation law. Use [Alignment](docs/Alignment.md) for different model types and [WitnessTransfer](docs/WitnessTransfer.md) to check what happens to witnesses when narrowing a class. Keep unsupported translations visible as open questions.

Add a namespace to an imported `PhilLibTest/Matrix*.lean` suite following [MatrixScope](PhilLibTest/MatrixScope.lean). Give the panel its own `-- panel: id | title`, `-- scope:` and `-- limit:` lines. Put `-- position: label` immediately before each named predicate abbreviation. For each unordered pair, provide exactly one compiled `example : Strict First Second := ...` or another supported binary comparison. The namespace fixes the predicates and background. The extractor reads the relation and its direction from this header. Include separate panels when varying the background.

Register related named results and a further question in [the matrix catalog](catalog/matrix.json). Use `open` for a question left open by the base model and `unaligned` for one needing a new semantic bridge. Record a scoped variation under [extensions](catalog/extensions) with `id`, `bridge`, `result` and `limit`. Optional `results` must name public theorems. In an imported `PhilLibTest/Extensions*.lean` suite, precede each example by a one-line explanation and then `-- extension: panel-id`. Match the lowercased suite suffix to the JSON filename. Do not silently change a base cell to incorporate the variation. A panel covers its stated positions only. The [matrix check](scripts/CheckMatrix.mjs) tests both orientations, witness displays, search and navigation. Run the Lean suite first.

The binary evidence columns come from [Regions](PhilLib/Foundations/Regions.lean). Run `lake env lean scripts/Index.lean` to refresh the compiled signatures and the local profile table before rendering views. A new binary label requires a definition, evidence characterization, sharpness proof and display tests.

## Review a repeated name

Compare actual definitions, binder order, interpretation and model fields. In [vocabulary](catalog/vocabulary) record the full list of qualified names, a policy, a distinction and a condition on the comparison. Use the [policy descriptions](docs/Vocabulary.md#how-to-use-the-readings). For every mixed group and every conversion or loss claim add an example in the matching imported `PhilLibTest/Names*.lean` suite. Put a short explanation and then `-- vocabulary: ShortName` directly above each example. A mixed entry may cover several pairs, so describe which ones a check covers.

The renderer reports a new fingerprint when a declaration's signature, documentation or source body changes. Recheck the definition and dependent examples before replacing the value in the assessment. If membership changed, review the complete group first. The fingerprint cannot detect all indirect changes of meaning through imports or validate editorial claims.

The [finder check](scripts/CheckFinder.mjs) verifies search records and links. With `--imports` it starts Lean separately for each topic and checks every indexed name using that import alone. The [worksheet check](scripts/CheckReviewPackets.mjs) verifies that a [reviewer](docs/ReviewGuide.md) can retrieve the catalog evidence for each module and theorem.

## Reproduce a private snapshot

Run `lake env node scripts/Reproduce.mjs` from the project root, or `.\lake.ps1 env node scripts/Reproduce.mjs` on Windows. Use the installed toolchain. The [script](scripts/Reproduce.mjs) copies the sources, tests, catalog and documentation into a new `.lake/replication-*` directory. It leaves out Git history, local tools and build caches. It builds the copy, replays the kernel, regenerates and compares the twenty-nine views with normalized line endings, runs the checks and builds both the README example and the [workshop](examples/Workshop/README.md) as separate Lake projects. The CI configuration and contribution templates are included in this manifest.

The documentation build includes four deterministic [finite checks](docs/PilotData.md). When changing a model, update its enumerator and explain how the bounded cases relate to the quantified claim. A successful enumeration cannot replace a Lean proof.

After successful completion the printed directory contains `receipt.json`. Run `node scripts/CheckReceipt.mjs .lake/replication-<id>` with that directory to compare the staged files and current tree against the SHA-256 manifest. The manifest covers the selected text sources, documentation, project files and scripts with CRLF normalized to LF. The verifier checks the toolchain pin, recorded command sequence, output counts and generated artifacts. This is a local consistency check. It cannot authenticate the operator or certify independent replication.

Keep local build results outside the source tree. Both snapshot modes exclude unpublished files.

Follow the [reproduction guide](docs/Reproduction.md) for the allowlist, local hooks, complete history scan and normalized source preview.

## Example

[Closest-world semantics](PhilLib/Logic/Counterfactual.lean) illustrates the approach. For an arbitrary selection function, conditional excluded middle holds exactly when it selects at most one world. A separate existence assumption yields uniqueness. A three-world model shows how ties break the principle. [Truth tracking](PhilLib/Epistemology/Tracking.lean) and [dyadic obligations](PhilLib/Ethics/Obligation.lean) reuse the same selection operation with different interpretations of the ranking.
