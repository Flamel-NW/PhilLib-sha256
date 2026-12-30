# Mathlib compatibility assessment

[Core toolchain](../lean-toolchain) · [Lake configuration](../lakefile.toml) · [Dependency manifest](../lake-manifest.json) · [Verification](../CONTRIBUTING.md)

## Decision for 0.3 development

Keep the default library and `PhilLib.Foundations` usable with Lean and Std alone. Evaluate interoperability in an optional downstream project. There is no Mathlib checkout in this workspace's Lake packages and no Mathlib build is claimed. A downstream build without Mathlib is part of the [private reproduction check](../CONTRIBUTING.md#reproduce-a-private-snapshot).

PhilLib pins Lean 4.37.1. The [Mathlib v4.37.1 release](https://github.com/leanprover-community/mathlib4/releases/tag/v4.37.1) has the same [lean-toolchain](https://raw.githubusercontent.com/leanprover-community/mathlib4/v4.37.1/lean-toolchain). This removes a toolchain mismatch as a first obstacle. Compilation with that dependency, performance, notation clashes and typeclass behavior still require a joint build. The linked API documentation is a discovery aid. Verify declaration names against the pinned release before adopting them.

## Where an adapter would be valuable

| Existing types | Mathlib candidate | First compatibility test |
| --- | --- | --- |
| [Confirmation tables](../PhilLib/Science/Confirmation.lean) and [common priors](../PhilLib/Epistemology/Agreement.lean) | [Probability mass functions](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/ProbabilityMassFunction/Basic.html) | Normalize counts with an explicitly positive total. Show that the sign of the conditional update agrees with the existing cross-product criterion under positive evidence mass. Test the zero-evidence boundary separately. |
| [Monadic sentences](../PhilLib/Language/DescriptionSyntax.lean) | [First-order semantics](https://leanprover-community.github.io/mathlib4_docs/Mathlib/ModelTheory/Semantics.html) | Map unary symbols and equality into the larger syntax. Prove preservation by induction on the binding structure. Track the treatment of empty domains. |
| [Parthood](../PhilLib/Metaphysics/Mereology.lean) and [grounding](../PhilLib/Metaphysics/Grounding.lean) | [Order definitions](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Order/Defs/PartialOrder.html) | Use a wrapper for each order on a carrier. Show the parthood axioms supply the order laws. Do not infer supplementation, fusion existence or well-foundedness from the order alone. |
| [Social rankings](../PhilLib/Ethics/SocialChoice.lean) | Finite sets and orders | Preserve the distinction between a total individual order and a social relation that may cycle. A global instance on outcomes would conflate the different voters. |

## Integration test plan

1. Use an isolated downstream Lake project with the pinned toolchain. Follow the [Lean project instructions](https://leanprover-community.github.io/install/project.html) and require the matching Mathlib release plus a local PhilLib path. Keep the default project manifest unchanged.
2. First test importing each library in both orders. Then import only the needed Mathlib modules and compile the proposed adapter. Record the exact release, environment, cold and warm build times, cache size and any conflicting names or instances.
3. Prove at least one preservation theorem and test the critical side condition. Keep sample counts and world types in the core examples so the unchanged Lean clients remain usable.
4. Adopt an adapter only once the proofs and implementation justify its additional dependency. For now the standard-library-only rule is checked by the catalog tests. A dependency policy change should update those checks deliberately.
