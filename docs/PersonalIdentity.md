# Personal identity across time

For global consistency and the smallest counterexample to the local bans, see [the fission study](FissionScope.md).

[Lean module](../PhilLib/Metaphysics/PersonalIdentity.lean) · [Regression examples](../PhilLibTest/PersonalIdentity.lean)

The model distinguishes a stage of a life from the person to whom that stage belongs. Stages carry dates. An assignment of person labels induces an equivalence relation by equality of labels. The additional principle `Single` permits at most one stage per person at each date. That principle expresses a substantive constraint on the interpretation of stages.

## Connections and chains

A direct psychological connection is a primitive directed edge. It stands for sufficiently strong, appropriately caused psychological links. The threshold, causal origin, and relative contributions of memory, intention, and character are left open. Psychological continuity is a nonempty finite chain of edges.

The theorem `direct_iff_transitive` shows that the two relations agree exactly when direct connections are transitive. The successive links 0 → 1 and 1 → 2, without a direct 0 → 2 edge, model the structure of Reid's brave officer objection. Despite this difference, requiring identity along each direct link is equivalent to requiring identity along each chain. The proof of `preserves_iff` uses transitivity of label equality. This compares two **sufficiency** conditions and leaves open whether either relation is necessary for identity.

## Fission

In a Parfit-style case, two distinct stages at the same later date both continue the original. The three principles in `Split.fission_trilemma` have no joint model. Every pair has a witness.

| Accepted principles | Witness |
| --- | --- |
| One stage per person per date and continuity sufficient for identity | One genuine link, with the unrelated later stage assigned a different person |
| One stage per person per date and fission | A fork with distinct labels for all stages |
| Continuity sufficient for identity and fission | A fork with a single label for all stages |

The last witness violates the single-stage constraint. It demonstrates the logical cost of dropping that constraint. The proof does not establish that either branch is the original person, or settle which relation matters for survival or prudential concern.

## Two limits of a local nonbranching rule

`UniqueAt` requires that y continue x and that no other continuer of x occupy y's date. For forward relations this changes the relation exactly when fission occurs.

1. **Fusion.** Two simultaneous predecessors can have the same sole successor. Forward uniqueness allows the merger. Identifying both predecessors with the successor would assign one label to distinct simultaneous stages. Theorem `Fusion.no_split_insufficient` separates the two requirements.
2. **Delayed competition.** At date zero the original connects to a middle stage at date one. That stage connects to the left stage at date two. The original also connects directly to a rival right stage at date two. The local rule accepts both adjacent links and rejects the original-to-left chain. The theorem `DelayedSplit.no_identity_representation` rules out every labeling even when tested only on strictly forward comparisons.

The second example permits a direct link to skip a date. It targets uniqueness among continuers at the endpoint date. Other accounts may impose constraints on the full history, prohibit mergers, or distinguish multiple overlapping persons before fission. The counterexamples do not decide those alternatives.

## Sources

- [Personal Identity and Ethics](https://plato.stanford.edu/entries/identity-ethics/) discusses Reid's memory objection and the distinction between psychological connectedness and continuity in Parfit's *Reasons and Persons* (1984).
- [Personal Identity](https://plato.stanford.edu/entries/identity-personal/) surveys persistence criteria, branching, and alternatives to psychological accounts. The finite diagrams, coding of person labels, and precise endpoint restriction above are PhilLib's reconstructions.
