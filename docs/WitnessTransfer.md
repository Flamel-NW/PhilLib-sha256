# When a countermodel survives a change of model

[Argument audit](Countermodels.md) · [Classic cases](CaseFidelity.md) · [Lean definitions](../PhilLib/Foundations/WitnessTransfer.lean) · [Boundary tests](../PhilLibTest/WitnessTransfer.lean)

The [deletion examples](Reuse.md#retain-the-right-witnesses) use `MinimalConflict.pullback_iff` and `MinimalSufficient.pullback_iff`. The former requires a model of each remaining family. The latter requires a counterexample to the goal for each deletion and a model of the entire family. Both retain the background when changing cases.

## Specify the question first

A counterexample to an implication consists of one admissible model satisfying the premise and falsifying the conclusion. A witness for failure of identification consists of two admissible models agreeing on the observations and disagreeing on the target. Keep track of the carrier and the test of agreement. In particular, distinguishing the answers at one background can refute recovery of an entire response function even when both models have the same population average.

## A fixed vocabulary

Let `f : N → M` represent a new presentation in the old model class. Interpret every old predicate `P` as `P ∘ f`. Write `Hits f P` when some new model represents a point satisfying `P`. An implication, or the impossibility of a combination, survives this restriction automatically. The following requirements for the stronger result are necessary and sufficient given the condition in the middle column.

| Result on the new models | Condition on the old models | Regions the image must meet |
| --- | --- | --- |
| A counterexample to P implying Q | None | P without Q |
| Strict implication from P to Q | P implies Q | P, and Q without P |
| Conflict between P and Q | No common model | P, and Q |
| Trilemma for P, Q and R | No triple model | Each of the three pairwise intersections |

The distinction matters for [Sleeping Beauty](CaseFidelity.md#case-sleeping-beauty). Require positive Tuesday mass. The two assignments of one half can no longer occur together. The other two pairs retain representatives with weights (1, 1, 1) and (2, 1, 1). The old impossibility survives while its three-way minimality fails.

```lean
import PhilLib.Foundations

open PhilLib.Comparison

example {M N : Type} {P Q : M → Prop} (f : N → M)
    (h : Implies P Q) (positive : Hits f P)
    (gap : Hits f (fun m => Q m ∧ ¬ P m)) :
    Strict (P ∘ f) (Q ∘ f) :=
  (strict_iff_hits h f).mpr ⟨positive, gap⟩
```

Surjectivity suffices for every one of these tests. It is necessary for preserving **all** separations over arbitrary predicates, since each omitted point can be isolated by a singleton predicate. This argument presupposes that singleton tests are available. For a restricted object language, compare [reflection of consequences](../PhilLib/Foundations/Reflection.lean).

## A changed vocabulary

For an old witness `m` and a proposed new witness `n`, check the premise forward and the conclusion backward. If P at m entails U at n and V at n entails Q at m, then P and failure of Q at m give U and failure of V at n. The [two directions](../PhilLibTest/WitnessTransfer.lean) are sufficient for that particular witness. Failure of a proposed map leaves open whether a different witness works.

In [the lighting example](Countermodels.md#counter-illuminating) an unexpected effect can lie outside the plan. Making it foreseen can provide a counterexample to the sufficiency of foresight. Restoring the unexpected effect loses the premise of that implication. The original question about intention under different descriptions remains available.

## A pair of models

In [confounding](Countermodels.md#counter-confounding), the direct mechanism and a shared background generate the same observations. At an intervention setting treatment to true, their responses differ at the false background. Any summary of the observations preserves agreement. Keeping only the response at the true background erases the difference on this pair. The [flagpole](Countermodels.md#counter-pole-orientation) reuses those two mechanisms under a further interpretation of direction and lawhood.

```lean
import PhilLib.Foundations
import PhilLib.Science.Intervention

open PhilLib PhilLib.Comparison PhilLib.Science

example {A : Type} (report : (Bool → Bool × Bool) → A) :
    ¬ Determines (report ∘ observe) (intervene true : Model Bool Bool Bool → _) :=
  transfer_failure id (Determines.post _ report) (Determines.refl _) not_identified
```

In [the stratified example](Countermodels.md#counter-stratified-response), coarsening the strata can restore coverage because the model now demands identical responses within each larger cell. That operation restricts the admissible mechanisms. It does more than summarize the same observations. In [mediation](Countermodels.md#counter-mediated-response), even an entire reduced equation can omit how a response behaves at a fixed intermediate value.

## What a scope claim commits to

- State the comparison, carrier, chosen observables and admitted transformations.
- Give a concrete witness or a theorem locating the necessary region.
- Check what changes on deletion of the disputed assumption. A failed proof attempt does not show necessity.
- Separate a counterexample to a universal claim from an attempted explanation of the historical case. The [urn family](Countermodels.md#counter-ellsberg) characterizes a pair of preferences under lower expectation. It does not identify a unique theory of ambiguity from two choices.
- Preserve the source version alongside variants. [Aumann’s four-state example](Countermodels.md#counter-agreement) and the six-state example exhibit the same failure of agreement under mutual knowledge with different numerical posteriors.
