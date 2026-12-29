# Future contingents and branching time

[Source](../PhilLib/Logic/Time.lean) · [Regression tests](../PhilLibTest/Time.lean)

Fix a present moment. The cone contains only nodes strictly later than the present. Precedence is transitive and irreflexive, and a node cannot have incomparable predecessors. Histories through the present have nonempty indexing, cover every future node, and each traces a maximal chain. The library allows repeated labels for one chain and does not require that every possible maximal chain be indexed. A terminal present can have an empty future cone.

The model follows the distinction between history-relative and historically necessary future truth described in [Temporal Logic, sections 5.2–5.3](https://plato.stanford.edu/entries/logic-temporal/) and the account of histories in [Branching Time](https://plato.stanford.edu/entries/branching-time/). The formalization covers eventuality for predicates of nodes. It does not interpret an entire language of nested tense operators.

## Four readings of a future event

| Reading | Test |
| --- | --- |
| `Along p h` | Some future node on history h satisfies p |
| `Possible p` | Some history contains an occurrence of p |
| `Inevitable p` | Every history contains an occurrence of p |
| `Shared p` | A single future node common to all histories satisfies p |

`Along` gives an Ockhamist reading at a supplied history. `Inevitable` gives the Peircean reading in this fragment. A common witness suffices for inevitability, which in turn suffices for possibility. The two-leaf fork shows why neither converse holds in general. Every branch contains a future node, yet the branches share no future node. A particular leaf appears on only one branch.

## Three different principles

1. **Ordinary excluded middle** applies at each history. Either p eventually occurs there or it does not.
2. **Settlement** requires every history to agree on whether p eventually occurs. With every node predicate available, settlement of all events is equivalent to linearity and to agreement between every history-relative judgment and inevitability. Singleton predicates expose branching. Maximality makes every history in a linear cone contain all future nodes.
3. **Peircean future excluded middle** requires that either every history eventually sees p or every history eventually sees its complement. The negation in the second disjunct applies to p at a node. This differs from denying that p ever occurs.

The last schema holds exactly when every pair of histories has a common strict future node. In one direction, take p to mean membership in a given history. In the other, if one history never sees p, then every other history meets that one at a node satisfying the complement.

| Model | Ordinary excluded middle | All events settled | Peircean future excluded middle |
| --- | --- | --- | --- |
| Terminal present | Yes | Yes | No |
| Nonempty line | Yes | Yes | Yes |
| Immediate two-leaf fork | Yes | No | No |
| Shared future node, then a fork | Yes | No | Yes |

The fork can appear settled to a restricted language. The theorem `fork_settled_equivalent_uniform` characterizes the settled predicates exactly as those agreeing on both leaves. All equivalences above concern the represented histories at one moment. They entail no thesis about physical laws, free will, or metaphysical necessity across possible worlds.
