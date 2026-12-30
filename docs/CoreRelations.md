# Seven comparisons in the core areas

[Theory register](Theories.md) · [Passage notes](Audit.md) · [Checks](../catalog/checks/core-relations.json)

These proofs reuse the original models and make the varying argument of each comparison explicit. Their conclusions are deductions within those models. The cited works motivate the models and are not being credited with every deduction.

| Entry | Question | Checked result |
| --- | --- | --- |
| [Sense and reference](Theories.md#topic-sense) | Which tests on presentations can be expressed by predicating a property of the referent? | [Exactly those invariant under co-reference](Graph.html#PhilLib.Language.extensional_iff). For each object, ask whether it has any presentation passing the test. An observer recognizing just one Venus guise violates invariance. |
| [Sorites](Theories.md#topic-sorites) | Can tolerance and both endpoints hold together? | [The three demands are minimally inconsistent](Graph.html#PhilLib.Vagueness.sorites_minimal) for any positive number of steps. The endpoints alone allow a cut, and either endpoint with tolerance allows a constant answer. |
| [Single selection](Theories.md#topic-stalnaker) | Does conditional excluded middle require a selected world? | [Exactly one entails excluded middle strictly](Graph.html#PhilLib.Counterfactual.single_strict). An empty selection verifies both disjuncts. This uses arbitrary selections and allows every consequent predicate. |
| [Bounded maps](Theories.md#topic-modal-maps) | What happens to global truth if the map misses a component? | [Truth throughout the source equals truth on the image](Graph.html#PhilLib.Modal.image_iff). In an edgeless target a missed point can falsify a letter true everywhere on the image. |
| [Grounding](Theories.md#topic-grounding) | Does banning cycles entail a foundation? | [A strict regress can lack any fundamental member](Graph.html#PhilLib.Grounding.order_strict). Transitive well-founded grounding supplies a base by induction. |
| [Mereology](Theories.md#topic-mereology) | Does fusion uniqueness suffice for fusion existence? | [The converse fails](Graph.html#PhilLib.Mereology.fusion_strict). Two atoms ordered only by equality satisfy strong supplementation. Each singleton fuses, but nothing overlaps both atoms. |
| [Evidentialism](Theories.md#topic-evidentialism) | When does moving to appropriately based beliefs preserve supervenience on evidence? | [Exactly when holding on a suitable basis is evidence-determined](Graph.html#PhilLib.Evidence.based_iff), if preservation must hold for every evidence-based standard. The all-accepting standard tests necessity. |

## How the assumptions enter

[Presentation tests and cuts](../PhilLib/Language/Boundaries.lean) use a total reference map. A test that respects co-reference can be extended to a predicate on the entire object domain, even when some objects lack a name. For the sorites, a distinct issue arises across precisifications. Each precisification can have a boundary without there being any one boundary common to all. This variation alone supplies no epistemic explanation of ignorance.

[Selection and modal maps](../PhilLib/Logic/SelectionMaps.lean) distinguish changes of vocabulary from changes of model. The fresh-letter translation preserves and reflects global consequences. Allowing a premise to hold just at the designated point blocks the inference from p to its necessitation, even with no change of vocabulary.

[Grounding and parthood](../PhilLib/Metaphysics/FoundationsAndParts.lean) use different relations. The descent argument concerns partial grounds. The fusion claim uses overlap profiles and leaves unrestricted composition as a further existence postulate.

[Fit and basing](../PhilLib/Epistemology/Basing.lean) treat suitable basing as an independent parameter. The countermodel holds evidence, belief and propositional justification fixed while changing that parameter. The result does not choose between causal and explanatory theories of basing.
