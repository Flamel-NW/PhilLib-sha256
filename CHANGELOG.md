# Changelog

## [0.3.0](https://github.com/Flamel-NW/PhilLib/releases/tag/0.3.0) · 2026-12-30

This early version brings the [theory register](docs/Theories.md), [reusable Lean interfaces](docs/Interfaces.md) and [countermodels](docs/Countermodels.md) together in one source package. Lean has checked all included formal proofs. Development relied extensively on AI assistance. Philosophical interpretations and attributions still await comprehensive independent human review. We welcome [alternative readings, counterexamples and corrections](.github/ISSUE_TEMPLATE/interpretation.md).

### Changes since 0.2.0

- Credit [Xiuyuan Zheng](CREDITS.md) as founder and sole first-stage author in the project documentation and [software citation](CITATION.cff).
- Clarify [credit and distribution scope](CREDITS.md) and verify the license text, citation metadata and source inventory.
- Prepare separate [review worksheets](docs/ReviewGuide.md) for independent reading. Pin the three CI actions to reviewed upstream release revisions.
- Compare [necessity reports and point separation](docs/SuccessorTests.md). Eight local theorems and eight tests cover arbitrary rows, finite Boolean families and an infinite counterexample.
- Add a [contributor workflow](docs/ContributeTopic.md) for individual topic records. Check the resulting attributions, assumption probes, numerical summaries and path spelling. Clarify the editions and reading copies of seven sources.
- Generalize 109 signatures across eight modules to larger [worlds and domains](docs/Worlds.md). The old types remain available by specialization. Rebuild dependents and update code inspecting Lean universe parameters.
- Add finite path transfer, the Barcan equivalence criterion with an optional outer witness and a restricted version of conditional excluded middle. Reuse the shared proofs in the quantifier, ontological and Workshop examples. Add twelve local theorems and 22 regression examples, including an equivalence and a strict implication for different test languages.
- Add an executable [world compatibility check](scripts/CheckUniverses.mjs) and [temporary ZIP tests](scripts/TestArchive.py).

- Add an offline [declaration finder](docs/Finder.html) with direct imports, exact statements, proof dependencies and source roles. Check every indexed declaration under its own topic import.
- Add per-claim [review worksheets](docs/ReviewGuide.md) and clarify eight edition records.
- Test the [foundation entry point](PhilLibTest/ClientContract.lean) on seven further client examples. Support a repeatable local ZIP from a [verified source preview](docs/Reproduction.md).

- Add [semantic interfaces](docs/Interfaces.md) for time and events, evidence and belief, action and responsibility, and predication. Include 32 local theorems, seven definitions and 32 regression examples. Preserve existing declaration types.
- Check a 233-signature foundation contract and the [compiled dependency map](docs/Imports.md). Build an independent [workshop](docs/Workshop.md) and a [local source preview](docs/Reproduction.md). The receipt now uses schema 2, records the snapshot mode and includes workshop, workflow and import metadata. Keep earlier receipts with the matching verifier.

- Add [shared proof rules](docs/Reuse.md) for model alignment, deletion tests, observation, modal transfer and preferences. Reuse them across existing theories without changing their public signatures. Add 41 named theorems, one coverage predicate and 33 regression examples.

- Verify the semantics of eight binary [matrix labels](PhilLib/Foundations/Regions.lean) and extract their evidence directly from Lean. Review 211 shared names, add 109 conversion checks and test 20 panel variations in 69 examples. Include [vocabulary thresholds](PhilLib/Logic/AtomScope.lean), [fallible reports and offers](PhilLib/Decision/DaySignal.lean) and four region checks. These three modules supply 17 named results.
- Add [model alignments](docs/Alignment.md) and bridges for process reliability, counterpart designation and risky preference. Compare 112 pairs in [20 question matrices](docs/Matrix.md). Add a [vocabulary index](docs/Vocabulary.md), six modules, 37 named results including 12 comparisons, 145 client examples and an [offline matrix viewer](docs/Matrix.html).

- Review [126 further arguments](docs/Countermodels.md) with 130 linked tests. Add [countermodel transfer criteria](docs/WitnessTransfer.md), nine boundary examples, Aumann’s original partition and a characterization of the Ellsberg preferences on ninety-ball urns. Link the records from the argument index, theorems and graph.
- Reconstruct [ten classic thought experiments](docs/CaseFidelity.md) in 11 records with primary passages, competing readings and [machine-readable links](docs/CaseStudies.json). Add five topic modules, 71 named results including 12 comparisons, 56 case examples and 12 probes of restrictions and implicit assumptions.
- Trace [837 comparisons](docs/Implicit.md) to definitions, fields and choices of model. Add 370 linked tests and 16 library theorems, including finite changes of ballots, delayed revision and a single test for scope rigidity. Expose the review in the graph and relationship data.

- Review [237 comparisons](docs/Assumptions.md), including 111 equivalences and 23 conflicts. Add 235 linked Lean examples, two cross-module checks and 12 public theorems. Reuse directed reachability for the Barcan and stability results. Link the variations, proofs and countermodels from the graph and relationship export.

- Complete [theorem attribution](docs/Attributions.json) for another 1083 results in 349 groups. Revise the treatment of the zero criterion, reference transmission, variable sharing and designated-antecedent detachment.
- Add [semantic checks](docs/SemanticAudit.md) across 200 modules, a guide to [ten classic cases](docs/CaseFidelity.md), proof argument inspection on 1074 diagrams and 13 regression examples for changing assumptions.
- Compare [six epistemological questions](docs/EpistemologyMatrix.md) and check ten additional examples about rankings, evidence, reliability and networks of reasons.

- Trace 707 results from 244 former internal groups in the [derivation index](docs/Derivations.md). Separate direct evidence, adaptations and local deductions in the theorem index, graph and comparison data. Add 23 references and [five modules](docs/DerivationCases.md) with 24 theorems, 18 comparisons and 19 regression examples.

- Reassess all 186 groups previously supported by secondary literature in the [group review](docs/GroupReview.md). Preserve their 576 theorems and original evidence. Add 18 modules, 110 named theorems, 87 indexed comparisons and 85 regression examples. Check the review links in the comparison manifest and the generated views.

- Link each of the 179 scoped entries to a [source assessment and competing reading](docs/SourceReview.md). Add 24 modules, 154 theorems, 122 comparisons and 104 regression examples. Check topic assignments, include the notes in review fingerprints and reproduce the new view.
- Preserve the PhilLib name, existing topic imports and the 862 author-declared signatures recorded for 0.2.0. Add a small foundations import and ten area imports.
- Introduce comparisons under a shared background, minimal conflicts and minimal sufficient families. Characterize the carriers and backgrounds on which S5 and KD45 come apart.
- Give all indexed declarations English docstrings. Show implicit arguments and comparison carriers. Connect each theorem to a reading, a limitation and module-level sources.
- Add an offline relation graph with evidence regions and direct proof connections. Regenerate catalog views and check downstream examples without third-party Node packages.
- Separate AI-assisted interpretation notes from independent technical and philosophical approvals. No new public release or DOI is represented by this entry.
- Extend [four research cases](docs/Pilots.md) with 99 named theorems and 42 regression examples. Add bounded searches for belief frames, observation counts, dated graphs and preference profiles. Document the four-stage lower bound suggested by enumeration.
- Show minimal conflicts and minimal sufficient families in the offline graph. Keep the fixed background and the removable requirements visible separately.
- Add a [theory register](docs/Theories.md), [concept and argument index](docs/Concepts.md), author index and machine-readable comparison data. Link every group to a passage or an internal derivation. Record six corrected interpretations and fifty scope qualifications in the [fidelity pass](docs/Fidelity.md).
- Introduce [semantic consequence, translation and conservativity](docs/Semantics.md), modal substitution and bounded maps, and a quantified syntax for Russellian descriptions. Preserve all previous import paths and assess [Mathlib interoperability](docs/Mathlib.md) separately.
- Expand [logic](docs/LogicP2.md), [epistemology](docs/EpistemologyP2.md), [metaphysics](docs/MetaphysP2.md) and [language](docs/LangRelations.md) with 23 modules, 232 named theorems, 140 indexed comparisons and 79 regression examples. Register their [interpretations and limits](docs/Fidelity.md) alongside the earlier inventory.
- Cover the [remaining 25 P2 entries](docs/P2.md) in 27 modules with 317 named theorems, 177 indexed comparisons and 109 regression examples. Connect each entry to a checked comparison and document the assumptions and limits of the 97 new interpretation groups.

- Connect [seven existing entries](docs/CoreRelations.md) to 21 indexed comparisons and give [52 further entries](docs/Expansion.md) scoped evidence in 41 modules with 322 named theorems and 236 indexed comparisons. Include an Arrow proof, a reduction for strategy-proof voting, a restricted-range theorem and a binary counterexample. Add six area imports and 163 regression examples across the two passes.
- Expose every linked comparison in the register, include public noncomputable definitions in the API and keep individual deletion witnesses separate from comparisons.

## 0.2.0

Added typed comparisons, countermodels, 47 topics, 464 named theorems, 132 examples and an offline explorer.

## 0.1.0

Initial collection of 16 topics and 104 named theorems.
