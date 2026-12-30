# When does nonbranching recover personal identity?

[Starting model](PersonalIdentity.md) · [Lean proofs](../PhilLib/Metaphysics/FissionScope.lean) · [Regression cases](../PhilLibTest/FissionScope.lean) · [Minimal conflicts](Background.md)

A stage inherits memories or intentions from another stage. Suppose each accepted link suffices for being the same person. Can the links all be honored without assigning two simultaneous stages to one person? If so, can the links also recover every case of identity across time?

[Personal Identity, §§3 and 5](https://plato.stanford.edu/entries/identity-personal/) (revision of 30 June 2023) discusses psychological approaches, nonbranching and multiple occupancy. The dated graphs below are PhilLib reconstructions. They specify a test for one reading of a nonbranching condition. No theorem is attributed to a proponent of that condition.

## Three readings of a successful repair

Fix a set of stages, a natural-number date for each stage, and a directed relation R. A labeling assigns one person to each stage. The `Single` condition permits at most one stage of each person per date. The model leaves open how strong a psychological connection must be.

| Test | What would count as success? |
| --- | --- |
| `Local date R` | No two distinct simultaneous successors of one earlier stage, and no two distinct simultaneous predecessors of one later stage. |
| `Fits date R` | Some single-stage labeling identifies both ends of every link. Additional identifications are allowed. |
| `Exact date R` | Some such labeling also relates every earlier-later pair assigned to the same person. |

On a forward relation, exact representation requires the biconditional between R and label equality on strictly ordered pairs. On arbitrary relations we retain sufficiency for *all* links and ask for necessity only on earlier-later pairs. Person labels may be sets of stages. This guarantees enough possible labels, even on infinite carriers. A fixed upper bound on persons would raise a different problem.

## What forces an identification?

An equality can be used in either direction. Following even a mixed sequence of forward and backward arrows forces the endpoints to have equal labels. A backward traversal makes no claim about causal influence from the future. Labeling each stage by its undirected component realizes exactly the identifications that every respecting assignment must make.

- `fits_iff` characterizes sufficiency by the absence of different stages of the same date in any one component.
- `exact_iff` adds a second condition. Every earlier-later pair in the same component must already be an arrow.
- `conflict_iff` gives the obstruction a second reading. If coherence fails, single-stage identity and link sufficiency conflict. Each principle alone has a model.
- `fits_continuous` permits replacing direct links by their nonempty transitive closure when testing sufficiency. The distinction matters for exactness.

## What changes when links run between consecutive dates?

Let C be the direct connection relation. For consecutive links, `adjacent_local` turns the two local bans into uniqueness of both outgoing and incoming links whenever these exist. A direction change in a walk then retraces an edge. Cancelling retraced edges leaves a single stage or a directed chain. This is the step proved in `reduce_walk`.

Under this hypothesis, the following three demands are equivalent.

1. C has neither fission nor merger.
2. A single-stage assignment can preserve C.
3. Some single-stage assignment represents `Continuous C` exactly on earlier-later pairs.

The last claim permits a new labeling. It does not say that every labeling satisfying the second demand is exact. The two local bans are themselves independent, even on four stages in two dates. A matching, a fork, a merger and the complete two-by-two relation provide the four witnesses in `TwoDates.independent`.

```lean
import PhilLib.Metaphysics.FissionScope

open PhilLib PhilLib.PersonalIdentity PhilLib.PersonalIdentity.FissionScope

example {S : Type} (d : S → Nat) (C : Relation S) (step : Adjacent d C) :
    Local d C ↔ Exact d (Continuous C) :=
  adjacent_exact d ⟨C, step⟩
```

## Two separate failures when links can skip dates

### The local bans can leave a global conflict

In `Crossed`, numbers name stages. The second row gives their dates.

```text
stage      0  →  1  ←  2  →  3  ←  4
date       0     2     1     4     0
```

No directed path has two links. Hence checking continuity adds no further rivals. The two successors of 2 occupy different dates. Each pair of predecessors of a common successor also occupies different dates. Both local bans hold. Still, every edge demands equality, so stages 0 and 4 must belong to one person at date 0. This refutes sufficiency of the local bans even when tested on all continuity chains (`Crossed.strict`).

Fix `Single` as background and number the four demanded equalities from left to right starting at zero. For any omitted equality i, assign the first label to stages at or left of i and the second to those to its right. All retained equalities hold and the two simultaneous endpoints separate. `Crossed.joint_iff` connects this indexed formulation to link preservation. `Crossed.minimal` proves minimality by inclusion on Boolean labels. The unbounded-label obstruction follows separately from `Crossed.conflict`. No claim about the fewest stages or links possible across all models follows.

### How many stages are necessary?

The [finite enumeration](../scripts/CensusFission.mjs) suggested a smaller example. The Lean proofs in `SmallCrossed` check it independently.

```text
stage      1  ←  0  →  3  ←  2
date       1     0     2     1
```

Stage 0 has two successors at different dates. Stage 3 has two predecessors at different dates. Neither successor has any further outgoing links. Thus both local bans hold for direct links and for continuity. The link from 0 to 3 skips the date shared by stages 1 and 2. All three links together force those two simultaneous stages to have the same label.

The general lower bound in `four_needed` shows why this example is smallest by stage count. Take any forward graph with both local bans and no consistent assignment. Two distinct coevals must be joined by an undirected walk. Choose one neighbor of each. Both neighbors lie at dates different from the coevals' date. A shared neighbor would be a common predecessor or a common successor, violating a ban. Hence four different stages are necessary. The same bound applies when the local bans are imposed on all chains, since each direct link is a chain. This reasoning does not assume that the whole graph is finite.

The four-stage bound and the five-stage deletion result answer different questions. The former minimizes the number of stages across graphs. The latter tests whether each link matters in a particular graph.

### Consistent labels can still overidentify

In `Skipped`, each stage occurs at its own date. The only links are 0 → 1 and 0 → 2. Assigning one label to all three stages is consistent. Every preserving assignment identifies 1 with 2, yet no directed chain leads from 1 to 2. Consequently representing continuity exactly is strictly stronger than preserving the links among forward relations on this carrier (`Skipped.strict`).

## Return to the delayed split

The original [delayed competition case](PersonalIdentity.md) applies a uniqueness test at the target date. The test accepts original → middle and middle → left but rejects original → left. Giving the right rival a separate label makes every accepted pair agree in identity. No labeling recovers the rule exactly. Thus this repair is coherent as a sufficient condition and incomplete as a criterion of identity (`Delayed.fits_unique`, `Delayed.exact_strict`).

A reviewer should check whether the chosen psychological links can skip dates and whether every intermediate stage should exist. Adding intervening stages can change the pattern of rivals. A multiple-occupancy proposal may instead revise what counts as a stage or allow one stage to belong to several people. These results do not evaluate that alternative or decide which relation matters for prudential concern.
