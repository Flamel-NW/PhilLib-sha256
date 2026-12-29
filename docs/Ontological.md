# The modal ontological argument and its reverse

[Formalization](../PhilLib/Religion/Ontological.lean) · [Frame theory](../PhilLib/Logic/Frames.lean) · [Regression cases](../PhilLibTest/Ontological.lean)

The module isolates the propositional argument and the symmetry challenge discussed in [Ontological Arguments](https://plato.stanford.edu/entries/ontological-arguments/). A reader may interpret **p** as the claim that God exists. The library quantifies over arbitrary propositions and assumes neither possibility premise. It introduces no individuals, existence predicate, divine attributes or de re necessity. In particular, the argument cannot establish that any individual exists necessarily.

## Two different inferences

| Schema, for every p | Exact frame condition | Equivalent frame axiom |
| --- | --- | --- |
| ◇□p → p | Symmetry | B |
| ◇□p → □p | Right Euclideanness | 5 |

The converse proofs choose p to be the successors of a given world. They rely on the availability of all predicates on worlds. The background conditions are described in [Modal Logic](https://plato.stanford.edu/entries/logic-modal/).

The two schemas are independent over unrestricted frames. The theorem `schemas_independent` uses four two-world frames, each with at least one successor per world.

| Accessibility | To actuality | To necessity |
| --- | --- | --- |
| Each world sees only the other | Yes | No |
| Both worlds see only the second | No | Yes |
| Each world sees only itself | Yes | Yes |
| The first sees both, the second sees only itself | No | No |

## A shared premise and competing possibilities

At an evaluation world, `StableAt R p` means **□(p → □p)**. In contrast, `Stable R p` requires **p → □p** at every world. Both concern this particular proposition. Allowing every proposition to satisfy global stability would impose modal collapse.

- **Forward.** Given ◇p, the shared premise yields ◇□p. Symmetry suffices for p and right Euclideanness suffices for □p.
- **Reverse.** Given ◇¬p, the shared premise and right Euclideanness yield □¬p. Any accessible p-world would force p at the accessible counterexample. The reverse argument needs no separate stability premise for ¬p.

S5 supplies both frame conditions and reflexivity, so each boxed verdict implies its corresponding actual verdict. On serial Euclidean frames each possibility is equivalent to the matching necessity under the local premise. With global stability, seriality and symmetry suffice for the two equivalences with actual truth and actual falsity.

`premises_conflict` witnesses separate satisfiability on any fixed serial Euclidean frame by varying the stable proposition. The constant true and false propositions witness the two possibilities separately. On a universal two-world frame, `two_world_trilemma` also checks that removing the shared premise allows both possibilities together. Conversely, the S4 chain in `s4_both_premises` admits both possibilities even with global stability. These results locate the disagreement in the assumptions without deciding which possibility has independent philosophical support.
