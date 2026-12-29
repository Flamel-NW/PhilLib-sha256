# PhilLib · Analytic philosophy in Lean 4

**v0.1.0** · [Theorem index](docs/Theorems.md) · [Models and references](docs/Models.md) · [Runnable examples](PhilLibTest/Examples.lean) · [Contributing](CONTRIBUTING.md)

PhilLib formalizes philosophical arguments as Lean theorems with explicit assumptions. Concrete models test which assumptions matter. Does conditional excluded middle guarantee a closest world? When does the knowability of all truths imply omniscience? Can identical observations yield different results under intervention?

This release includes **16 modules and 104 named theorems**. It uses only the standard library bundled with [Lean 4.37.1](https://github.com/leanprover/lean4/releases/tag/v4.37.1). You can change how models represent knowledge, obligation, and similarity. Structure fields and theorem parameters make disputed assumptions explicit.

## Build and test

With Elan installed, run these commands from the project root. [lean-toolchain](lean-toolchain) pins the Lean version.

```sh
lake build
lake test
lake env lean PhilLibTest/Examples.lean
```

On Windows, the wrapper uses `.tools/lean-4.37.1-windows/bin` when present and otherwise looks for Lake on the system. It adjusts `PATH` only for the duration of the command.

```powershell
.\lake.ps1 build
.\lake.ps1 test
.\lake.ps1 env lean PhilLibTest/Examples.lean
```

## Try the zoo example

An observer distinguishes a zebra from an ordinary mule but mistakes a disguised mule for a zebra. The following proof combines a counterexample to closure under modus ponens with a case where a belief is safe but insensitive.

```lean
import PhilLib

open PhilLib.Tracking PhilLib.Tracking.Zoo

example : ¬ MPClosed scene ∧ Safe scene 2 notPaintedMule ∧ ¬ Sensitive scene notPaintedMule :=
  ⟨closure_fails, sensitivity_safety_separation.2⟩

#print axioms PhilLib.Tracking.Zoo.closure_fails
```

[Tracking.lean](PhilLib/Epistemology/Tracking.lean) defines the observer's method and the relevant neighborhoods. At radius 1, even the stronger claim “This is a zebra” is safe, as `zebra_safe_one` shows. At radius 2, a striped horse provides a counterexample.

## Explore by question

| Question | Start here |
| --- | --- |
| When does necessity imply truth? | [Semantics](PhilLib/Logic/Basic.lean) · [Frame correspondence](PhilLib/Logic/Frames.lean) · [Syntax and soundness](PhilLib/Logic/ProofSystem.lean) |
| What happens to conditional excluded middle when closest worlds tie? | [Counterfactuals](PhilLib/Logic/Counterfactual.lean) |
| When does one kind of information determine another? | [Determination and factorization](PhilLib/Logic/Determination.lean) |
| What follows if every truth is knowable? | [Fitch's paradox](PhilLib/Epistemology/Knowledge.lean) |
| When does justified true belief suffice for knowledge? Is knowledge closed under inference? | [Gettier cases](PhilLib/Epistemology/Gettier.lean) · [Truth tracking](PhilLib/Epistemology/Tracking.lean) |
| Must the Morning Star and Evening Star evoke the same cognitive response? What happens when a description has no referent? | [Reference and descriptions](PhilLib/Language/Reference.lean) |
| Are fusions unique? Can grounding regress indefinitely? | [Mereology](PhilLib/Metaphysics/Mereology.lean) · [Grounding](PhilLib/Metaphysics/Grounding.lean) |
| Does within-world supervenience imply cross-world supervenience? | [Philosophy of mind](PhilLib/Mind/Supervenience.lean) |
| Which assumptions make interventions identifiable? | [Causal models](PhilLib/Science/Intervention.lean) |
| What obligations remain after a violation? Can rational individuals generate cyclic collective preferences? | [Chisholm's paradox](PhilLib/Ethics/Obligation.lean) · [Condorcet's paradox](PhilLib/Ethics/SocialChoice.lean) |
| How does quotienting concepts by equinumerosity differ from assigning extensions within the original domain? | [Hume's Principle and Basic Law V](PhilLib/PhilosophyOfMathematics/Abstraction.lean) |

## Use PhilLib in another project

Add a local dependency to the other project's `lakefile.toml`. The example assumes a sibling directory named `PhilLib`, as in the source archive. For a checkout named `ap-workspace`, use `../ap-workspace` instead.

```toml
[[require]]
name = "PhilLib"
path = "../PhilLib"
```

Use the same toolchain and run `lake update` and `lake build` in the downstream project. Import the whole library with `import PhilLib` or a single module with `import PhilLib.Logic.Counterfactual`.

## Verification and scope

- The [axiom audit](PhilLibTest/Audit.lean) checks transitive dependencies of imported library declarations. It permits only `propext`, `Classical.choice`, and `Quot.sound`. The index lists logical dependencies. Theorem signatures state philosophical assumptions.
- Tests cover examples, countermodels, impossible antecedents, frames without successors, and downstream combinations of modules. Lean's kernel checks proofs produced by ordinary `decide`. To replay the library declarations, run `lake env leanchecker --verbose PhilLib`.
- Lean checks deductions under a specified interpretation. Fidelity to the source, applicability, and the plausibility of premises require separate arguments. The [model notes](docs/Models.md) distinguish positions in the literature from assumptions introduced here.
- This release covers selected arguments. The scope of each reconstruction is documented alongside the definitions and examples.
