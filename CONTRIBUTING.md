# Contributing a philosophical argument

State the question, cite the original text or a reliable source, and explain any simplifications. Split the argument into independently checkable claims so contributors with different philosophical commitments can reuse the results. Write code, comments, documentation, and diagnostic messages in English.

1. Create `PhilLib/<Area>/<Topic>.lean` with minimal imports and its own namespace under `PhilLib`. Import the module in [PhilLib.lean](PhilLib.lean).
2. Define objects, relations, and theoretical assumptions separately. Put philosophical commitments in structure fields or theorem parameters. Avoid building the conclusion into a definition. Document any reliance on vacuous truth, fixed domains, quantification over all predicates, or idealized agents.
3. Prove a general result. When possible, supply a model satisfying the assumptions or a counterexample after dropping one. To establish independence, give counterexamples in both directions. Limit conclusions to the interpretations tested.
4. Give every named theorem an English docstring. Keep `theorem name` on one line. The index uses declaration locations, signatures, and dependencies from Lean's environment and filters out generated helpers.
5. Add a regression test using the library entry point in [Examples.lean](PhilLibTest/Examples.lean). Record sources, modeling choices, and limits of the results in the [model notes](docs/Models.md).

## Verify your changes

```sh
lake build
lake test
lake env lean scripts/Index.lean
```

On Windows, you can replace `lake` with `.\lake.ps1`. Review the regenerated [theorem index](docs/Theorems.md) and update the README if module or theorem counts change.

The default build treats warnings as errors. Tests reject unfinished proofs, new global axioms, and proofs that rely on trusted native evaluation. The index generator checks for source modules missing from the umbrella import. Keep metaprogramming checks in the tests and index generator.

## Example

[Closest-world semantics](PhilLib/Logic/Counterfactual.lean) illustrates the approach. For an arbitrary selection function, conditional excluded middle holds exactly when it selects at most one world. A separate existence assumption yields uniqueness. A three-world model shows how ties break the principle. [Truth tracking](PhilLib/Epistemology/Tracking.lean) and [dyadic obligations](PhilLib/Ethics/Obligation.lean) reuse the same selection operation with different interpretations of the ranking.
