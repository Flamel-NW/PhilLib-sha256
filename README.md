# PhilLib · Analytic philosophy in Lean 4

**0.2.0** · [Theory comparisons](docs/Comparisons.md) · [All theorems](docs/Theorems.md) · [Models and sources](docs/Models.md) · [Contributing](CONTRIBUTING.md)

PhilLib formalizes arguments in analytic philosophy with explicit premises and checkable countermodels. When do two analyses give the same verdict? Which assumptions make them incompatible? What changes if one assumption is removed?

This release contains **47 modules, 464 named theorems and 132 regression examples**. The library uses only the standard library bundled with [Lean 4.37.1](https://github.com/leanprover/lean4/releases/tag/v4.37.1).

## Explore the comparisons

Open [docs/Explorer.html](docs/Explorer.html) in a browser from a local checkout or extracted source archive. Search by topic, filter by relation, and expand a result to see the Lean statement, proof and axiom dependencies. The page works offline. For browsing directly on GitHub, use the [Markdown index](docs/Comparisons.md).

The index contains **204 theorems** whose conclusions use the [comparison calculus](PhilLib/Logic/Comparison.lean). They include 101 equivalences, 39 strict implications, 16 binary conflicts, 8 three-way conflicts and 12 independence results. These counts describe statements about specified models and conditions. The [guide](docs/Interactions.md) explains how to read the direction and scope of each result.

| Question | Formal result | Read more |
| --- | --- | --- |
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
import PhilLib

open PhilLib PhilLib.Comparison PhilLib.Counterfactual

example : ¬ Implies (Material (W := Option Bool)) Universal :=
  not_implies_iff.mpr (ThreeWorlds.strict_to_ranked.trans
    ThreeWorlds.ranked_to_material).converseFails

example : Conflict (fun o : Deontic.Code Bool => Deontic.Can o ∧ Deontic.Agglomerates o)
    Deontic.Dilemma :=
  Deontic.dilemma_trilemma.combine
```

The second proof turns a three-way conflict into a binary one. Combining ability and closure under conjunction rules out two individually possible but jointly impossible obligations. The proof also gives models for each side separately. See [more examples](PhilLibTest/Comparisons.lean).

## Build and test

With Elan installed, run these commands from the project root. [lean-toolchain](lean-toolchain) pins the version.

```sh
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

Add the following dependency to your project's `lakefile.toml` for an adjacent directory named `PhilLib`. Adjust the path to your checkout if necessary.

```toml
[[require]]
name = "PhilLib"
path = "../PhilLib"
```

Use the same toolchain and run `lake update` and `lake build` in the downstream project. Import the whole library with `import PhilLib` or one module with `import PhilLib.Logic.Comparison`.

## Verification and scope

The [audit](PhilLibTest/Audit.lean) checks transitive axiom dependencies for all imported library declarations, including generated declarations. Only `propext`, `Classical.choice` and `Quot.sound` are permitted. The [index generator](scripts/Index.lean) extracts signatures, proof locations, dependencies and comparison kinds from the built library.

Lean checks deductions within a stated formalization. Whether its premises are convincing and whether a model captures the intended philosophical position remain open to argument. The [model notes](docs/Models.md) document these choices and give sources for the selected reconstructions.
