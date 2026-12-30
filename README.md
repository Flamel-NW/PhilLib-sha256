# PhilLib · Analytic philosophy in Lean 4

**0.3.0** · [Release notes](https://github.com/Flamel-NW/PhilLib/releases/tag/0.3.0) · [API](docs/API.md) · [Search](docs/Finder.html) · [Theorems](docs/Theorems.md) · [Models](docs/Models.md) · [Contributing](CONTRIBUTING.md)

Which assumptions make two accounts of knowledge equivalent? Can a counterexample distinguish them? Founded by [Xiuyuan Zheng](CREDITS.md), PhilLib brings together reusable definitions, proofs and countermodels for studying questions like these.

This early version contains **216 topic modules, 2072 named theorems and 2072 regression examples**. The library uses only the standard library bundled with [Lean 4.37.1](https://github.com/leanprover/lean4/releases/tag/v4.37.1). See the [Mathlib assessment](docs/Mathlib.md) for dependency decisions.

## What has been checked?

Lean has checked every formal proof in the library against its stated definitions and assumptions. The project made extensive use of AI assistance in development, formalization, testing and documentation. **Philosophical interpretations and source attributions have not undergone comprehensive independent human review.** A proof establishes a claim within a model. Whether that model captures the source argument is open to challenge.

Researchers are welcome to propose competing interpretations, counterexamples and corrections. A [report in prose](.github/ISSUE_TEMPLATE/interpretation.md) can be as useful as a Lean example. Include the declaration, the relevant passage and the assumption that changes the result.

The [review guide](docs/ReviewGuide.md) explains how to assess individual claims.

## First steps

1. [Build and test](#build-and-test) with the pinned toolchain. [Install PhilLib as a dependency](#use-phillib-in-another-project) or build the [workshop](examples/Workshop/README.md).
2. Find the smallest [import](docs/Imports.md) for your topic. Check the [semantic interfaces](docs/Interfaces.md) before combining readings.
3. [Follow one argument](docs/Workshop.md) from a source record through a proof, a rival interpretation and a countermodel. A [source correction](.github/ISSUE_TEMPLATE/interpretation.md) can be made in prose.
4. [Contribute a topic](docs/ContributeTopic.md) using the [example of necessity reports](docs/SuccessorTests.md). Add a proof, a client test and a reading with explicit limits.

## Find and reuse a declaration

Open the [declaration finder](docs/Finder.html) locally after extracting the source. Press `/` to search 3852 declarations by name, type, theory or author. Choose **Copy import + #check** to try a result in Lean. When reading on GitHub, use the [API index](docs/API.md).

Try [conditional excluded middle](docs/Finder.html#PhilLib.Counterfactual.cem_iff_atMostOne). Read the restriction on the number of selected worlds, inspect the proof, then follow the [empty-selection example](docs/Workshop.md#2-reuse-a-proof-and-exhibit-the-lost-witness). A reference in a proof records reuse. To decide whether two theories imply one another, read the statement and its assumptions. The [review worksheets](docs/ReviewGuide.md) and [source checks](docs/ResearchChecks.md) explain how to check the reading and its sources.

## Start with a question

- **Can I change what counts as a world?** Try [worlds, domains and expressible tests](docs/Worlds.md). Treat an entire type as a world, vary the outer domain independently and check when a restricted language can detect a tie.

- **How do competing readings compare?** Explore [20 interactive matrices](docs/Matrix.html) or [browse the tables](docs/Matrix.md). Follow any of 112 pairs to its Lean proof. Each panel also tests a change of interpretation or assumptions. The [region theorems](PhilLib/Foundations/Regions.lean) explain exactly what a binary relation says about possible combinations. The [alignment guide](docs/Alignment.md) explains how to compare different model classes and what changes when a description loses information. [Structured data](docs/Matrix.json) include the named comparison index.
- **Do two modules mean the same thing?** The [vocabulary index](docs/Vocabulary.md) examines 211 names shared by 579 declarations. Read the proposed interpretation and its limits, then inspect the [conversion checks](docs/Alignment.md#when-the-same-word-recurs).
- **Where is a theory represented?** Start with the [theory register](docs/Theories.md). All 179 entries link to checked comparisons and describe open questions. The register covers selected positions, variants, arguments and methods. Each proof concerns the stated reading.
- **Which results come from the literature?** The [derivation index](docs/Derivations.md) classifies all 2072 theorems in 706 groups. Use the [machine-readable records](docs/Attributions.json) to separate attested claims, reconstructions and local deductions. In [five worked cases](docs/DerivationCases.md), follow a proof or counterexample to see which assumptions matter.
- **What does a counterexample show?** Compare [ten classic thought experiments](docs/CaseFidelity.md) with their primary passages. The two Gettier cases have separate records. Follow a changed assumption to a Lean test, or use the [case data](docs/CaseStudies.json) to find diagrams and proofs.
- **Will a counterexample survive a change of model?** The [argument audit](docs/Countermodels.md) covers 126 further entries. Try the [transfer criteria](docs/WitnessTransfer.md) for a single witness, a pair of indistinguishable models or a minimal conflict. The [structured records](docs/Countermodels.json) link each case to its sources and tests.
- **Which assumptions change the answer?** The [explicit restrictions](docs/Assumptions.md) review links 246 comparisons to 252 Lean tests. The [implicit assumptions](docs/Implicit.md) review links the remaining 857 comparisons to 400 tests of definitions, fields and model choices. See also [semantic boundaries](docs/SemanticAudit.md) and the [assumption tests](PhilLibTest/SemanticsAudit.lean). The [epistemology matrix](docs/EpistemologyMatrix.md) compares six pairs of readings. In the graph, filter by **Assumptions** to inspect changes to a premise or model class.
- **Which proofs depend on a choice of interpretation?** The [group review](docs/GroupReview.md) follows 576 theorems in 186 groups from their earlier secondary evidence to the current source and competing reading. Start with the [related comparisons](docs/GroupReview.md#comparisons-testing-another-reading) or see how [the scope of ignorance](docs/KnowledgeDepth.md#can-every-observer-miss-something-without-missing-the-same-thing) depends on which propositions are admitted.
- **Which readings compete?** The [source review](docs/SourceReview.md) pairs one comparison per entry with a passage or an internal definition and a rival reading. See how assumptions change results in [logic and language](docs/MeaningReview.md), [knowledge and science](docs/KnowledgeReview.md), [metaphysics and related fields](docs/OntologyReview.md) and [practical philosophy](docs/PracticeReview.md).
- **Where are the new comparisons?** See the [seven core entries](docs/CoreRelations.md) and the [52 additional entries across twelve areas](docs/Expansion.md). Each register entry now links to all its diagrams.
- **What changed in the four core areas?** The [P2 guide](docs/P2.md) pairs each of the 25 newly covered entries with a checked comparison. Follow the links to inspect a proof or a countermodel.
- **Which concepts can I import?** Look up [concepts and arguments](docs/Concepts.md), [authors](docs/Bibliography.md#author-index) or the [shared interfaces for theories and translations](docs/Semantics.md).
- **How is the reading supported?** Consult the [fidelity report](docs/Fidelity.md). Each group in the [audit](docs/Audit.md) identifies a primary passage, a secondary discussion or a library derivation.
- **When does a conclusion change?** Explore [four worked cases](docs/Pilots.md) on knowledge and belief, raven confirmation, personal identity and individual rights. Compare the proofs with [finite model checks](docs/PilotData.md).
- **What exactly was proved?** Start with the [theorem index](docs/Theorems.md). Each theorem has a source link and an [interpretation with limits](docs/Audit.md). The [bibliography](docs/Bibliography.md) records the source context.
- **Which commitments matter?** Try [background assumptions and minimal conflicts](docs/Background.md). See how changing the number of worlds affects [S5 versus KD45](docs/Scope.md).
- **How do I reuse a result?** Follow the [proof reuse guide](docs/Reuse.md) to choose a rule and check its assumptions. Import `PhilLib.Foundations` for common tools or an [area entry point](docs/API.md) such as `PhilLib.Epistemology`. The original topic paths and `import PhilLib` remain available.
- **How reliable is the reconstruction?** Read the [review policy](FORMALIZATION_GUIDELINES.md). Machine verification and independent scholarly review have separate records. For examples, see the [scope of the evidence](docs/ResearchScope.md).

## Explore the comparisons

Open [docs/Explorer.html](docs/Explorer.html) in a browser from a local checkout or extracted source archive. Search by topic, filter by relation, and expand a result to see the Lean statement, proof and axiom dependencies. The page works offline. For browsing directly on GitHub, use the [Markdown index](docs/Comparisons.md).

The index contains **1103 comparison results** whose conclusions use the [comparison calculus](PhilLib/Logic/Comparison.lean). They include 491 equivalences, 235 strict implications, 76 binary conflicts, 30 three-way conflicts and 57 independence results. [Indexed families](docs/Background.md) record the effect of deleting each commitment. Each [machine-readable result](docs/Relationships.json) includes its signature, model type and ordered arguments. Read the [guide](docs/Interactions.md) before combining results.

Open the [offline relation graph](docs/Graph.html) to inspect the carrier, endpoints, evidence and proof links for a single result. A proof dependency is a use of another theorem. Only a checked statement licenses an inference between positions. See the [graph guide](docs/GraphGuide.md).

| Question | Formal result | Read more |
| --- | --- | --- |
| Does strategy-proofness give a dictator over all attainable outcomes? | For unrestricted strict ballots, a finite electorate and at least three attainable outcomes, the binary contests recover an Arrow rule. Two outcomes admit an exception. | [Decision and social choice](docs/Choice.md) |
| Does a physical realizer have to be identical with a mental property? | The models distinguish coextension, realization and property identity. | [Mind, science and religion](docs/Empirical.md) |
| Can a speaker accept a conditional without asserting its antecedent? | The embedding test separates the interpretation of a normative claim from its assertion. | [Action, ethics and metaethics](docs/Agency.md) |
| Can an authorized transfer give title when its grantor lacks title? | Current permissions alone can miss a defect in the earlier history. | [Politics, law, aesthetics and mathematics](docs/Institutions.md) |
| Can weak excluded middle hold without prelinearity? | Two incomparable stages that can still meet separate the two frame conditions. | [Forcing, modal calculi and quantifiers](docs/LogicP2.md) |
| Does avoiding false premises exclude every Gettier-style problem? | A direct observation can have no false premises and still leave a relevant barn façade unexcluded. | [Justification, evidence and skepticism](docs/EpistemologyP2.md) |
| Does modal necessity suffice for essence? | The singleton example isolates the membership judgment needed to reject sufficiency. | [Essence, constitution and persistence](docs/MetaphysP2.md) |
| Can exchanging conjuncts change which presuppositions must be met? | The resulting positive update can stay fixed while licensing changes. | [Reference, meaning and projection](docs/LangRelations.md) |
| Why can two people know both posterior probabilities and still disagree? | A finite common-prior theorem requires common knowledge. In a countermodel both agents know the reports of 2/3 and 1/3. | [Aumann agreement](docs/Agreement.md) |
| Must a ranked conditional support modus ponens? | Exactly the weakly centered rankings validate the inference. Flat rankings connect strict implication to monotone revision. | [Conditionals](PhilLib/Logic/Conditionals.lean) · [Revision](docs/BeliefChange.md) |
| Can a fixed relevant-alternatives account reproduce tracking? | Closure under modus ponens rules out agreement on every proposition of the zoo example. | [Closure](PhilLib/Epistemology/Closure.lean) · [Tracking](PhilLib/Epistemology/Tracking.lean) |
| Does a truth-value gap determine how disjunction works? | The two support values of the disjuncts determine supertruth for all inputs exactly when there is at most one precisification. | [Semantic support](PhilLib/Language/Support.lean) · [Liar](PhilLib/Language/Truth.lean) |
| Which readings of future claims agree? | A shared future followed by a fork separates future excluded middle from determinacy. | [Branching time](docs/Time.md) |
| Does psychological continuity suffice for personal identity? | Fission separates pairwise consistency from joint consistency of three commitments. | [Personal identity](docs/PersonalIdentity.md) |
| Where do supervenience, knowledge and causal identification meet? | Several questions reduce to whether one observation determines another. Alternative matchings give different global supervenience tests. | [Cross-domain results](docs/Bridges.md) |
| Does a white shoe confirm that all ravens are black? | Qualitative rules and Bayesian relevance can differ. Their local agreement has an exact condition. | [Ravens](docs/Ravens.md) |
| Can responsibility require alternatives? | A standby controller separates actual nonintervention from the availability of another final action. | [Responsibility](PhilLib/Ethics/Alternatives.lean) · [Dilemmas](PhilLib/Ethics/Dilemmas.lean) |
| Which rankings disagree? | Total and average welfare can reverse order as population changes. Newcomb cases separate evidential and causal choices. | [Welfare and decisions](docs/Welfare.md) |
| Does possible necessity imply actuality or necessity? | The two schemas require different frame conditions, even on serial frames. | [Modal ontological arguments](docs/Ontological.md) |
| Can one abstraction criterion serve both numbers and extensions? | Two distinct individuals suffice to separate equinumerosity from coextension. | [Abstraction principles](PhilLib/PhilosophyOfMathematics/Principles.lean) |

## Try composing results

For the same three-world model, strict implication entails the ranked reading, which entails the material reading. The two strict comparisons compose. Their composite supplies a counterexample to the reverse implication.

```lean
import PhilLib.Logic.Conditionals
import PhilLib.Ethics.Dilemmas

open PhilLib PhilLib.Comparison PhilLib.Counterfactual

example : ¬ Implies (Material (W := Option Bool)) Universal :=
  not_implies_iff.mpr (ThreeWorlds.strict_to_ranked.trans
    ThreeWorlds.ranked_to_material).converseFails

example : Conflict (fun o : Deontic.Code Bool => Deontic.Can o ∧ Deontic.Agglomerates o)
    Deontic.Dilemma :=
  Deontic.dilemma_trilemma.combine

example : Strict (fun o : Deontic.Code Bool => Deontic.Can o ∧ Deontic.Agglomerates o)
    Deontic.Can := by
  have t := Deontic.dilemma_trilemma
  obtain ⟨o, can, dilemma⟩ := t.pr
  apply (Equivalent.strict_conj_iff (Q := Deontic.Agglomerates) (fun _ => Iff.rfl)).mpr
  exact ⟨⟨o, can, fun closed => t.impossible o can closed dilemma⟩, t.pq⟩
```

The second proof turns a three-way conflict into a binary one. Combining ability and closure under conjunction rules out two individually possible but jointly impossible obligations. The proof also gives models for each side separately. The third example uses the same trilemma to show that closure genuinely narrows the codes satisfying the ability condition. A code allowing a dilemma supplies the counterexample, and `t.pq` supplies a surviving code. See [more examples](PhilLibTest/Comparisons.lean).

## Build and test

With Elan and a Git client that supports SHA-256 repositories installed, check out the release and run the following commands. [lean-toolchain](lean-toolchain) pins Lean 4.37.1. If you downloaded the [source archive](https://github.com/Flamel-NW/PhilLib/releases/tag/0.3.0), open the extracted project directory and start at `lake build`.

```sh
git clone --branch 0.3.0 --depth 1 https://github.com/Flamel-NW/PhilLib.git PhilLib
cd PhilLib
lake build
lake test
lake env leanchecker PhilLib
```

On Windows, the wrapper uses `.tools/lean-4.37.1-windows/bin` if present and otherwise looks for Lake on the system. Its change to `PATH` lasts only for the command.

```powershell
.\lake.ps1 build
.\lake.ps1 test
.\lake.ps1 env leanchecker PhilLib
```

## Use PhilLib in another project

Use Lean 4.37.1 and add this dependency to your project's `lakefile.toml` to pin the first public release.

```toml
[[require]]
name = "PhilLib"
git = "https://github.com/Flamel-NW/PhilLib.git"
rev = "0.3.0"
```

PhilLib uses Git's SHA-256 object format. Lake 4.37.1 can initialize new dependencies as SHA-1, causing a `mismatched algorithms` error. **Before the first fetch in each fresh downstream checkout**, initialize only PhilLib's package directory. With the default Lake package layout, run these commands from the downstream project root.

```sh
git init --quiet --object-format=sha256 .lake/packages/PhilLib
lake update
lake build
```

Repeat the initialization step in fresh CI workspaces before Lake fetches dependencies. If a failed attempt already created a SHA-1 directory, move that directory aside first to preserve its contents. This setup leaves the Git format of other dependencies unchanged.

For an extracted source archive or adjacent checkout named `PhilLib`, skip the Git initialization and use the following block instead of the Git dependency. Adjust the path to your checkout if necessary.

```toml
[[require]]
name = "PhilLib"
path = "../PhilLib"
```

Use the same toolchain and run `lake update` and `lake build` in the downstream project. Import the whole library with `import PhilLib` or one module with `import PhilLib.Logic.Comparison`.

## License and citation

PhilLib's own contributions use [Apache-2.0](LICENSE). See the [credits and third-party scope](CREDITS.md) and [citation metadata](CITATION.cff). Cite **Xiuyuan Zheng** as the software author. Include Flamel-NW/PhilLib, the exact release or source revision, the import and the fully qualified declaration. Cite the original philosophical work separately. The [reproduction guide](docs/Reproduction.md) explains how to reproduce the distribution.

## Verification and scope

Building and using the Lean library requires no JavaScript. The documentation pipeline uses Node.js 22 or later with no additional packages. See the [reproduction commands](CONTRIBUTING.md) and [changes since 0.2.0](CHANGELOG.md).

The [audit](PhilLibTest/Audit.lean) checks transitive axiom dependencies for all imported library declarations, including generated declarations. Only `propext`, `Classical.choice` and `Quot.sound` are permitted. The [index generator](scripts/Index.lean) extracts signatures, proof locations, dependencies and comparison kinds from the built library.

Lean checks deductions within a stated formalization. Whether its premises are convincing and whether a model captures the intended philosophical position remain open to argument. The [model notes](docs/Models.md) document these choices and give sources for the selected reconstructions.
