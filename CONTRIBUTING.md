# Contributing a philosophical argument

State the question, cite the original text or a reliable source, and explain any simplifications. Split the argument into independently checkable claims so contributors with different philosophical commitments can reuse the results. Write code, comments, documentation, and diagnostic messages in English.

1. Create `PhilLib/<Area>/<Topic>.lean` with minimal imports and its own namespace under `PhilLib`. Import the module in [PhilLib.lean](PhilLib.lean).
2. Define objects, relations, and theoretical assumptions separately. Put philosophical commitments in structure fields or theorem parameters. Avoid building the conclusion into a definition. Document any reliance on vacuous truth, fixed domains, quantification over all predicates, or idealized agents.
3. Prove a general result. When possible, supply a model satisfying the assumptions or a counterexample after dropping one. Use the [comparison calculus](PhilLib/Logic/Comparison.lean) when comparing predicates on a common carrier. Limit conclusions to the interpretations tested.
4. Give every named theorem an English docstring. Keep `theorem name` on one line. The index uses declaration locations, signatures, and dependencies from Lean's environment and filters out generated helpers.
5. Add regression examples to a suitable file under `PhilLibTest/` and include any new test module in [PhilLibTest.lean](PhilLibTest.lean). Exercise positive and negative results, including cases where a disputed hypothesis fails. Link the modeling choices, sources and limitations from [Models.md](docs/Models.md).

## Choose a comparison

Use `Implies` for a forward result and `Equivalent` for both directions. A proof of `Strict` also needs a positive example and a countermodel to the converse. Two separating examples give `Incomparable`. For `Independent` also provide a joint model and one satisfying neither position. Prove separate satisfiability for a `Conflict` and pairwise satisfiability for a `Trilemma`. A disagreement between strict rankings on a single pair supports `Reversal`. See the [comparison guide](docs/Interactions.md) for examples.

The comparison index looks at the head symbol of the conclusion after opening parameters. Use the predicate directly as the outer conclusion to make a result discoverable. If the appropriate conclusion is an equality or an ordinary logical connective, keep that statement. It will appear in the full theorem index.

## Verify your changes

```sh
lake build
lake test
lake env lean scripts/Index.lean
node scripts/CheckExplorer.mjs
```

On Windows, you can replace `lake` with `.\lake.ps1`. The last check uses Node.js with no external packages. Review the generated [theorem index](docs/Theorems.md), [comparisons](docs/Comparisons.md) and [offline explorer](docs/Explorer.html). Edit [the template](scripts/Explorer.html) for changes to the interface. Update the README if counts change.

The default build treats warnings as errors. Tests reject unfinished proofs, new global axioms, and proofs that rely on trusted native evaluation. The index generator checks for source modules missing from the umbrella import. Keep metaprogramming checks in the tests and index generator.

## Example

[Closest-world semantics](PhilLib/Logic/Counterfactual.lean) illustrates the approach. For an arbitrary selection function, conditional excluded middle holds exactly when it selects at most one world. A separate existence assumption yields uniqueness. A three-world model shows how ties break the principle. [Truth tracking](PhilLib/Epistemology/Tracking.lean) and [dyadic obligations](PhilLib/Ethics/Obligation.lean) reuse the same selection operation with different interpretations of the ranking.
