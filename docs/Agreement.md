# When must two Bayesian agents agree?

[Agreement.lean](../PhilLib/Epistemology/Agreement.lean) formalizes a finite rational version of Robert J. Aumann's [“Agreeing to Disagree”](https://doi.org/10.1214/aos/1176343654), *The Annals of Statistics* **4** (1976), 1236–1239. See also the [article text](https://www.haverford.edu/sites/default/files/Aumann1976.pdf). The examples below are constructed for PhilLib.

## What the agents know

Each agent has an information partition. At a state, the agent knows a proposition when it holds at every state in the same cell. The two partitions can be different. `observe` constructs a partition from a signal by identifying precisely the states that yield the same observation.

`Mutual A B p` says that both agents know `p`. For `Common A B p`, an event containing the actual state must entail `p` and be closed under both agents' alternatives. The theorem `common_iff_all_levels` proves that this is equivalent to `p` holding at every finite depth of iterated mutual knowledge, with depth zero giving `p` itself. The reverse direction uses classical decidability to represent the conjunction over all depths as a Boolean event.

## Why agreement follows

A finite list enumerates all states exactly once. The prior assigns each state a strictly positive integer weight. The common normalization factor cancels when conditioning. For a target event E and information cell C, a report of n/d means

```text
mass(E ∩ C) × d = mass(C) × n.
```

`Rate` requires a positive denominator and a numerator between zero and the denominator. `cell_positive` rules out conditioning on zero mass. `Balanced` is the same algebraic equation on any event and remains true on the empty remainder in the induction.

`aggregate` proves that if a report holds on each cell of a union, it holds on the union. Its proof removes one whole cell at a time and adds the mass equations for the cell and remainder. Under common knowledge of **both posterior reports**, the same closed event is a union of Alice's cells and a union of Bob's cells. Applying aggregation twice yields two fractions for the same conditional probability. The actual state supplies positive mass, so `agreement` cancels that mass to obtain equality by cross-multiplication.

The [regression tests](../PhilLibTest/Agreement.lean) include two independent fair bits. Alice sees the first bit and Bob the second. The probability that the bits match is common knowledge. The theorem equates their reports of 1/2 and 2/4.

## Which premises matter?

In `Example.mutual_disagreement`, equal labels within a column mean equal signals for that agent.

| State | Prior weight | E | Alice | Bob |
| --- | ---: | --- | ---: | ---: |
| left | 2 | yes | 0 | 0 |
| west | 1 | no | 0 | 1 |
| middle | 1 | yes | 1 | 1 |
| twin | 1 | no | 1 | 1 |
| east | 1 | yes | 1 | 2 |
| right | 2 | no | 2 | 2 |

At **middle**, Alice assigns 2/3 and Bob assigns 1/3. Both know both reports. But Alice considers **east** possible, where Bob considers **right** possible. At **right**, Alice's posterior is zero. The tests check that the reports fail at depth two. `Example.common_stronger` uses this countermodel to prove strict implication from common to mutual knowledge at **middle**.

In `Example.different_priors`, each agent observes a constant signal over two states. Alice puts twice the weight on true and Bob puts twice the weight on false. Their respective reports of 2/3 and 1/3 for true hold everywhere, hence are common knowledge. They have no shared prior for these reports on this partition.

## Scope

The formalization assumes exact conditioning on fixed information partitions, a common target event, and finite rational priors with full support. It leaves infinite state spaces, irrational probabilities, null states and approximate knowledge open. It supplies no communication protocol or claim that ordinary conversations converge to agreement.
