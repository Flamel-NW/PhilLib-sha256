# How stronger assumptions change practical comparisons

[Group review](GroupReview.md) · [Earlier entry-level comparisons](PracticeReview.md) · [Regression examples](../PhilLibTest/PracticeDepth.lean)

## Decisiveness and indifference

[Arrow’s discussion of pairwise independence](Bibliography.md#arrow-1950) allows three reports on a pair. A voter may prefer either option or be indifferent. [WeakArrow](../PhilLib/Social/WeakArrow.lean) models a weak ordering by its strict part. Both directions of preference enter the independence premise.

1. Restrict the rule to strict individual reports. The [existing theorem](Graph.html#PhilLib.SocialChoice.arrow) yields a decisive voter.
2. For a comparison of x and y give every voter a new ballot that preserves both directions on this pair. Put a third option z between x and y when x wins, and below both otherwise.
3. Everyone places x above z. On the pair z and y nobody ties. A strict companion profile therefore transfers the selected voter’s authority to that pair. When that voter prefers x to y, transitivity and unanimity settle the comparison. Independence transports it back.

The [dictatorship result](Graph.html#PhilLib.SocialChoice.Weak.dictatorship) applies to arbitrary weak reports on the stated agenda and finite roll. [A priority order](Graph.html#PhilLib.SocialChoice.Weak.projection_strict) can break the dictator’s ties without infringing strict unanimity or independence. At the all-indifferent profile every projection preserves indifference, so this rule cannot be a projection. The [conflict with nondictatorship](Graph.html#PhilLib.SocialChoice.Weak.conflict) survives. This is a strict-unanimity variant. It does not identify all of Arrow’s original postulates.

## From possibility to control

[Van Berkel and Lyon](Bibliography.md#berkel-lyon-oic) distinguish consistency, actualizability and ability to bring something about. [Control](../PhilLib/Ethics/Control.lean) uses a one-step model. Each feasible action offers a nonempty set of possible results. An empty set represents an unavailable action. Having a chance of success requires one good result. Guaranteeing success requires an entire option whose results are good.

The [recovery theorem](Graph.html#PhilLib.Deontic.control_recovery) compares the two tests for every ideal relation. If each point has some live action, every reachable outcome must be selectable by a singleton action. Necessity follows by making that outcome the only ideal at its point. Other actions may still be risky. If a point has no available action, neither global obligation test can pass. Equivalence at that boundary carries no conclusion about control elsewhere.

## What it costs to teach a code

[Hooker and Fletcher](Bibliography.md#hooker-fletcher-2008) consider net benefits of acceptance. [CodeCost](../PhilLib/Ethics/CodeCost.lean) isolates the cost of teaching a distinction. There are two contexts. Choosing true in the first earns two units and choosing false in the second earns three. Mixed instructions incur a common fee. The four instructions remain available at every fee.

| Fee | Highest scoring codes |
| --- | --- |
| Zero or one | True, false |
| Two | True, false and false, false |
| Three or higher | False, false |

The [exact boundary](Graph.html#PhilLib.Consequences.cost_frontier) includes the tie. [Additive local charges](Graph.html#PhilLib.Consequences.net_separable) still permit separate optimization when replacement is unrestricted. A joint charge can defeat that result. This example holds compliance fixed and gives no empirical estimate of acceptance.

## Transfers between named people

[Transfers](../PhilLib/Ethics/Transfers.lean) separates a [distributional comparison](Bibliography.md#atkinson-1970) from a constraint on the relative positions of two named people. Moving from (0, 4) to (3, 1) improves the minimum but reverses their ranks. Swapping only the proposal produces (1, 3) and aligns the ranks. Simultaneously relabeling both outcomes would leave the reversal in place.

[Independent anonymity of the proposal](Graph.html#PhilLib.Distribution.anonymous_transfer) suffices to recover the stronger transfer rule. Even without this assumption a transfer from (0, 2) to (1, 1) [conflicts with sum indifference](Graph.html#PhilLib.Distribution.transfer_conflict_without_crossing).

## What connects deliberate involvement to injury?

[Quinn, pp. 343–344 and note 16](Bibliography.md#quinn-1989) asks whether an agent deliberately makes use of a person's involvement and that very involvement contributes to harm to the person. The [older causal test](../PhilLib/Ethics/DoubleEffect.lean) asks whether the injury helps produce the benefit. [Involvement](../PhilLib/Ethics/Involvement.lean) lets one person participate twice. The agent uses the first episode for a goal. If the second episode alone injures the person, the reports share a victim yet fail the [same-episode test](Graph.html#PhilLib.DoubleEffect.common_strict).

Even when the injury is outside the plan, its causal role and the strategic role of the injurious episode [vary independently](Graph.html#PhilLib.DoubleEffect.agency_independent). The four-clause test [can pass](Graph.html#PhilLib.DoubleEffect.permitted_direct) in a case of direct harmful agency. Quinn's distinction places a heavier burden on justification. It supplies no blanket prohibition.

## A plan before the means have been chosen

[Bratman](Bibliography.md#bratman-1990) describes ends that guide further decisions. [PartialPlans](../PhilLib/Action/PartialPlans.lean) compares a prior plan to an inhabited family of elaborations. Every adopted step is preserved by assumption. Settling on arrival need not settle how to travel. In the example a ticket is required in both completions, and only one completion uses the early train.

[Equality with the common core](Graph.html#PhilLib.Intention.commitment_iff) requires each unadopted step to be omitted by some elaboration. [Equality of possible and unavoidable steps](Graph.html#PhilLib.Intention.settled_iff) requires all elaborations to agree on intended descriptions. An abandoned end or a change of plan would require a different transition relation.
