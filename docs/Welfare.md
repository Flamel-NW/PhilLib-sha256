# Welfare, rights, and decision rules

[Library](../README.md) · [Theorem index](Theorems.md) · [Regression cases](../PhilLibTest/Welfare.lean)

All rankings in these modules are strict. An absent strict preference can mean indifference or incomparability. A reversal needs two opposite strict judgments. A conflict needs separate witnesses for each commitment and a proof that they have no joint model.

## Sen's liberal paradox

For a classification across profiles, see [rights, unanimity and independence](RightsScope.md).

In the [two-person model](../PhilLib/Ethics/LiberalParadox.lean), alternative **a** means Prude reads the book, **b** means Lewd reads it, and **c** means neither reads it. Lewd ranks a above b above c, while Prude ranks c above a above b. Unanimity requires society to respect every strict comparison on which the two agree. Each right makes its holder decisive about reading versus neither person reading.

| Commitments retained | Admissible social order | Dropped requirement |
| --- | --- | --- |
| Unanimity and Lewd's right | a > b > c | Prude requires c > a |
| Unanimity and Prude's right | c > a > b | Lewd requires b > c |
| Both rights | b > c > a | Both individuals require a > b |

The formalization checks the requirements in both directions on the rights pairs. `liberal_paradox` establishes pairwise compatibility and joint impossibility among strict social orders. The result `same_constraints` applies even to arbitrary social relations. Preserving all three requirements at this profile is equivalent to preserving the three edges of the [Condorcet example](../PhilLib/Ethics/SocialChoice.lean). The examples use different mechanisms to generate the same cycle.

This is the illustrative profile from Sen (1970), *The Impossibility of a Paretian Liberal*. The general unrestricted-domain impossibility theorem has a wider scope. See [Social Choice Theory](https://plato.stanford.edu/archives/spr2024/entries/social-choice/).

## Distributing welfare between two people

[Distribution](../PhilLib/Ethics/Distribution.lean) models two identified persons with nonnegative integer welfare. Pareto improvement means that nobody loses and someone gains. Maximin compares the lower welfare level. Leximin breaks ties by comparing the higher level.

- A Pareto improvement strictly raises both total welfare and the leximin ranking. Either converse can fail.
- Strict maximin comparisons imply strict leximin comparisons. At fixed total they coincide because the lower level determines the upper level.
- A Pareto gain need not raise the minimum. A gain for the worse-off can also impose a loss on the better-off. `pareto_maximin_independent` supplies examples of all four combinations.
- The transfer from (0, 2) to (1, 1) cannot be both a strict improvement and a tie. `transfer_conflict` provides a model for each principle separately. Here `PigouDalton` covers every fixed-total increase in the minimum, including allocations where the person in the lower rank changes.

The discrete prioritarian comparison assumes an additive score with a strictly increasing transformation on levels 0 through n. `diminishing_iff_transfers` characterizes approval of every rank-preserving one-unit transfer by strictly decreasing increments. For levels 0 through 5, the concrete scores are 0, 5, 9, 12, 14, 15. This transformation prefers (2, 2) to (0, 5), against the total criterion, and (1, 5) to (2, 2), against leximin. The bounded domain supports strictly diminishing integer increments. The argument does not require a calculus of continuous utility.

These rules abstract from institutional constraints. In particular, the minimum of two welfare values alone cannot capture Rawls's commitments concerning liberty, opportunity and primary goods. See [Distributive Justice](https://plato.stanford.edu/entries/justice-distributive/) and [Prioritarianism as a Theory of Value](https://plato.stanford.edu/entries/prioritarianism/).

## Comparing populations

[Population](../PhilLib/Ethics/Population.lean) retains the positive population size n and the sum S of nonnegative integer welfare levels. Average comparisons use cross multiplication. For a critical level c, the score is S − cn. The code compares scores by moving the penalties to opposite sides, so negative scores are never truncated.

| Rule | When adding a life at welfare w strictly improves the outcome |
| --- | --- |
| Total | w > 0 |
| Average | wn > S |
| Critical level | w > c |

At equal sizes all three rankings agree. When the proposal has a larger population, raising the critical level from zero to any positive level strictly strengthens the improvement test. Adding a life exactly at that threshold separates the two rules.

Adding one life with positive integer welfare below c gives a strict reversal when c exceeds one. With unrestricted pairs a reversal is already possible at c = 1. A population of three with total welfare four beats a population of one with total welfare three by total value, but their critical-level scores are one and two, respectively.

In `uniform_reversal`, an initial population of n people at level H > 1 is compared with Hn + 1 people at level 1. The larger population wins on total welfare and loses on average welfare. This is a discrete homogeneous instance of the Repugnant Conclusion. Level 1 is the lowest positive value in this model. The result does not quantify over welfare arbitrarily close to zero. The model ignores identities, negative welfare and distribution within a population. See Parfit (1984), *Reasons and Persons*, Part IV, and [The Repugnant Conclusion](https://plato.stanford.edu/entries/repugnant-conclusion/).

## Newcomb's problem

[Newcomb](../PhilLib/Decision/Newcomb.lean) models a sealed opaque box and a visible bonus. The agent values money linearly. The background fixes both the naturally chosen act and whether the opaque box contains the prize. The [intervention model](../PhilLib/Science/Intervention.lean) changes the act while leaving those contents fixed. Taking both boxes therefore adds exactly the bonus in each background state.

The observational table has two equally weighted rows of mass N > 0. Let F₁ and F₂ count full opaque boxes conditional on one-boxing and two-boxing respectively. Let P be the prize and B the bonus. Evidential expected utility conditions on the act, while the causal rule evaluates each intervention over both rows. Each rule compares its own weighted sums with a common denominator.

| Test | Evidential verdict | Causal verdict |
| --- | --- | --- |
| F₁P > F₂P + NB | One box | Both boxes |
| F₁P = F₂P + NB | Tie | Both boxes |
| F₁P < F₂P + NB | Both boxes | Both boxes |

Theorems `reversal_iff` and `agreement_iff` distinguish disagreement by reversal from disagreement by a tie. With a prize of 1,000,000 and bonus of 1,000, a symmetric predictor has a cutoff accuracy of 1001/2000. Tests check chance accuracy, the exact cutoff and 90 percent accuracy. Above the cutoff, `recommendation_conflict` proves that no asymmetric recommendation relation respects both rules.

The equal row masses are a modeling assumption. This example compares one causal rule and one evidential rule for the ordinary opaque-box problem. It does not cover observation of the contents before acting, policy selection or other treatments of counterfactual dependence. See [Normative Theories of Rational Choice](https://plato.stanford.edu/entries/rationality-normative-utility/) and [Causal Decision Theory](https://plato.stanford.edu/entries/decision-causal/).
