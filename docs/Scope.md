# Reading the scope of a comparison

For two different relations on the same worlds, continue with [recovering knowledge from belief](BeliefScope.md).

[Lean source](../PhilLib/Epistemology/FrameScope.lean) · [Client tests](../PhilLibTest/PublicAPI.lean) · [Background assumptions](Background.md) · [Graph](Graph.html#PhilLib.Interactions.s5_kd45)

A compact Lean signature may hide an implicit world type. The original `Interactions.s5_kd45` has `W := Bool`. It establishes strictness on two-world frames. The separate `FrameScope` results explain which changes to the carrier or the admissible frames matter.

## One comparison under three restrictions

S5 frames are equivalence relations. KD45 frames are serial, transitive and right Euclidean. On a common space, S5 amounts to KD45 plus factivity T. Factivity tests every proposition on that space and is equivalent to reflexivity.

| Admissible frames | Result | Reason |
| --- | --- | --- |
| All relations on a type with at most one world | Equivalence | At any world, a successor supplied by seriality must be the world itself. |
| All relations on a type with two distinct worlds | Strict implication from S5 to KD45 | Let every world see only a fixed world b. A different world a fails reflexivity. The universal relation witnesses S5. |
| Factive frames on any carrier | Equivalence | Every admissible KD45 frame already meets the additional condition for S5. |

For an arbitrary background B, `background_iff` states the exact test. The analyses agree precisely if every KD45 frame admitted by B is factive. Requiring all frames in B to be factive is sufficient, but stronger than needed. A class excluding both positions can also make them agree vacuously.

```lean
import PhilLib.Epistemology

open PhilLib PhilLib.Frame PhilLib.Epistemology PhilLib.Comparison

example : Strict (S5 (W := Nat)) KD45 :=
  FrameScope.strict_of_distinct Nat.zero_ne_one

example : EquivalentUnder T (S5 (W := Nat)) KD45 :=
  FrameScope.factive_agreement
```

## Interpretive boundary

The two predicates classify **the same relation**. Comparing a knowledge relation K with a distinct belief relation B calls for separate interaction principles, as in [KnowledgeBelief](../PhilLib/Epistemology/KnowledgeBelief.lean). Nothing here requires an actual person to have factive beliefs.

For background see [Modal Logic](https://plato.stanford.edu/entries/logic-modal/) and [Epistemic Logic](https://plato.stanford.edu/entries/logic-epistemic/). The scope analysis above is a library reconstruction, with no priority claim.
