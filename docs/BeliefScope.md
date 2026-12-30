# Can belief determine knowledge without expressing it?

[Lean source](../PhilLib/Epistemology/BeliefScope.lean) · [Tests](../PhilLibTest/BeliefScope.lean) · [One-relation case](Scope.md) · [Finite checks](PilotData.md)

Fix a KD45 belief relation B and vary an epistemic relation K on the same worlds. A bridge is required to hold for every proposition at every world. The letters K and B in a formula denote boxes. In an inclusion between relations, the same letters denote sets of directed edges. More edges make a box harder to satisfy.

## The source question

Halpern, Samet and Segev (2009), [*Defining Knowledge in Terms of Belief: The Modal Logic Perspective*](https://doi.org/10.1017/S1755020309990141), §2 and §4.1, study interaction axioms L1 and L2. Their Theorems 4.1 and 4.4 distinguish failure of explicit definition from implicit determination for the combined logic. See the [authors' copy](https://www.tau.ac.il/~samet/papers/definability2.pdf) for the syntax and frame conditions.

The appendix is directly relevant at the frame level. Proposition A.2 gives the unique bridged S5 extension via a common belief successor. On KD45 frames sharing a successor is equivalent to having identical successor sets, as checked in the [regression examples](../PhilLibTest/KnowledgeFidelity.lean). Proposition A.5 treats the reflexive closure used for true belief.

Here the unit of analysis is **one fixed belief frame**. We quantify over all epistemic expansions of that frame and all valuations. This lets us identify exceptional frames and redundant assumptions. The correspondence below is semantic. We do not prove a completeness theorem for the combined logic, or address every notion of reducibility in the paper.

## Two directions of inclusion

Write C for the relation linking worlds with equal sets of B-successors, and L for B with every self-loop added. A KD45 successor has exactly its source's successors. In particular B is contained in C, which is always an equivalence relation.

| Principle | Frame test on KD45 belief | Proof |
| --- | --- | --- |
| L1. Kp → Bp | B ⊆ K, or equivalently C ⊆ K if K is S5 | [inclusion_iff](Graph.html#PhilLib.Epistemology.BeliefScope.inclusion_iff) |
| L2. Bp → KBp | K ⊆ C | [awareness_iff](Graph.html#PhilLib.Epistemology.BeliefScope.awareness_iff) |
| Factive knowledge plus both bridges | L ⊆ K ⊆ C | [bounds_iff](Graph.html#PhilLib.Epistemology.BeliefScope.bounds_iff) |
| S5 knowledge plus both bridges | K = C | [s5_iff_cell](Graph.html#PhilLib.Epistemology.BeliefScope.s5_iff_cell) |

The lower endpoint L is transitive and reflexive. Intermediate relations require a separate transitivity check for S4. When B is factive the endpoints coincide. Otherwise L supplies an S4 expansion that fails S5. Both bridges remain true. If one instead replaces L2 with **Bp → BKp**, keeping L1 and S5 forces K = B. For nonfactive B, the [two principles then conflict](Graph.html#PhilLib.Epistemology.BeliefScope.reversed_conflict).

## When are both bridges needed?

Take three worlds 0, 1, 2. Worlds 0 and 1 each see only 1 under B. World 2 sees only 2. The epistemic partitions below realize all four verdicts while leaving belief unchanged.

| K partition | Kp → Bp | Bp → KBp |
| --- | --- | --- |
| {0,1}, {2} | Yes | Yes |
| {0,1,2} | Yes | No |
| {0}, {1}, {2} | No | Yes |
| {0,2}, {1} | No | No |

By `independence_iff` every fixed KD45 frame admitting this independence contains two distinct worlds in one cell and a third outside it. These three points also suffice. By `minimal_iff` this is exactly when the two bridges form an inclusion-minimal sufficient family for K = C under S5. On an indiscrete partition L2 is automatic. On a discrete partition L1 is automatic.

## Why explicit definition fails

The predicate `Expresses a B K` asks for one formula of the [belief language](../PhilLib/Logic/ProofSystem.lean) that has the same truth value as K applied to atom a at every world under **every** valuation. Other atoms may occur. An induction on formulas proves `locality`. At a world w, a belief formula on a transitive frame can depend only on atom values at w and its B-successors. If K reaches another world, compare the all-true valuation with one making every atom true exactly in that local region. All belief formulas agree at w, but knowledge of a differs.

For reflexive knowledge satisfying L1, explicit expression therefore requires K = L. Conversely the formula p ∧ Bp defines the L-box. On a bridged S5 expansion this works precisely when B is factive. The [conflict theorem](Graph.html#PhilLib.Epistemology.BeliefScope.definition_conflict) compares explicit definition with negative introspection under bridged S4.

In the two-world example `biased`, every world sees only the true-labeled world under B. At that world a change of valuation at the false-labeled world is invisible to the belief language but visible to the unique S5 expansion.

```lean
import PhilLib.Epistemology.BeliefScope

open PhilLib PhilLib.Frame PhilLib.Epistemology PhilLib.Epistemology.BeliefScope

example : (∀ K, Bridges biased K ∧ S5 K ↔ K = cell biased) ∧
    ¬ Expresses () biased (cell biased) :=
  ⟨s5_iff_cell biased_kd45.1,
    fun h => biased_kd45.2 ((expresses_cell_iff () biased_kd45.1).mp h)⟩
```

The expressibility result is sensitive to the choice of language. A modality that can inspect worlds outside the belief region would require a different locality argument. The reconstruction treats a single idealized agent and assigns no psychological plausibility to either bridge.
