# Choosing acts and aggregating ballots

[Theory register](Theories.md) · [Tests](../PhilLibTest/Choice.lean) · [All comparisons](Comparisons.md) · [Scope records](Audit.md)

## How can a lottery and an act give the same ranking?

An [objective lottery](../PhilLib/Decision/Lottery.lean) is a nonempty list of equally likely tickets. Repeated prizes encode unequal rational probabilities. Each prospect has its own ticket count. The comparison multiplies each utility sum by the other prospect's count. This compares normalized means exactly, including between a single sure prize and a lottery with many tickets.

Consider a sure 3 and an even lottery paying 0 or 5. On the identity scale the means are 3 and 5/2. Squaring the prize values changes the means to 9 and 25/2, reversing the ranking. The ranking of individual prizes is unchanged. [Positive integral affine transformations](Graph.html#PhilLib.Decision.affine_iff) preserve every comparison. When the first two prospects have the same number of tickets, pooling either with the same third list adds a common term and preserves and reflects their original ranking. Equal ticket counts ensure equal mixture weights.

Now let tickets stand for possible states. Map each state to the outcome of an act. The [induced lottery theorem](Graph.html#PhilLib.Decision.induced_iff) says that comparing the two resulting lotteries is equivalent to scoring acts directly on the state list. This step fixes the probability distribution. See [Normative Theories of Rational Choice, §§1 and 2.2.2–3](https://plato.stanford.edu/entries/rationality-normative-utility/) for the distinction between objective lotteries and subjective representation.

## What can cardinal act scores identify?

[Subjective](../PhilLib/Decision/Subjective.lean) starts with a complete finite enumeration of states and a table v(w,x) of nonnegative integral contributions to an additive score. For the baseline outcome o all entries are zero. A benchmark b has positive aggregate contribution. Choose a utility scale with u(o) = 0 and u(b) > 0.

The [representation theorem](Graph.html#PhilLib.Decision.representation) gives the following equivalent requirements.

1. At every state and for every prize, u(b) v(w,x) = v(w,b) u(x).
2. There is a nonzero vector of nonnegative weights a such that, for every act f, its total score multiplied by u(b) equals the sum of a(w) u(f(w)) over the states.

The forward proof takes a(w) = v(w,b). Dividing all weights by their positive sum gives probabilities with the same act ranking. Conversely, test acts returning a single prize at one state and o elsewhere. This recovers the pointwise identity and forces the weights on the given scale, even at states with zero weight. The input already contains cardinal contributions. Deriving beliefs and utilities from ordinal preferences alone, as in a Savage-style representation, remains open.

## Which assumption does Ellsberg's example challenge?

[Ambiguity](../PhilLib/Decision/Ambiguity.lean) compares expected utility with the lower expectation across a nonempty family of same-size ticket lists. On a [singleton family](Graph.html#PhilLib.Decision.risk_iff) they agree. The following example uses the two extremal compositions of an urn with one third red. Entries are expected prize numerators with denominator three.

| Unit prize on | Red, black, black | Red, yellow, yellow | Minimum |
| --- | ---: | ---: | ---: |
| Red | 1 | 1 | 1 |
| Black | 2 | 0 | 0 |
| Red or yellow | 1 | 3 | 1 |
| Black or yellow | 2 | 2 | 2 |

The lower expectation favors red over black, then black-or-yellow over red-or-yellow. With any single prior, changing the payoff on yellow in both acts adds the same amount. The [conflict theorem](Graph.html#PhilLib.Decision.Urn.sure_conflict) isolates the inconsistency of the two strict preferences with sure-thing cancellation among asymmetric rankings. Compare [Rivals to Expected Utility, §§4.1 and 4.3.1](https://plato.stanford.edu/entries/rationality-normative-nonutility/). The formal result evaluates a specified pattern of choices. Its prevalence is an empirical question.

## Arrow's theorem

[Arrow](../PhilLib/Social/Arrow.lean) uses a voter type V with a finite covering list. All profiles of individual strict total orders are admissible. A background order and three distinct candidates suffice to construct the required ballots. The agenda need not be represented by an enumeration. Social comparisons describe the strict part of a weak ordering. Ties are allowed socially. In addition to irreflexivity and transitivity, the social strict part satisfies negative transitivity in the form “if x beats z, then x beats y or y beats z”.

A coalition wins a pair if its unanimous support defeats unanimous opposition from outside it. Three steps give the [projection characterization](Graph.html#PhilLib.SocialChoice.arrow).

1. Independence of irrelevant alternatives lets us test a pair using any profile with the same votes on that pair. Place a third candidate between the two and use unanimous preference on one link. Transitivity carries the win to a new pair. A variant adds supporters.
2. Split a decisive coalition into two camps. The first reports x above z above y. The second reports y above x above z. Outsiders report z above y above x. The coalition wins x over z, so society ranks x above y or y above z. These contests isolate the two camps. The winning camp inherits decisiveness.
3. The empty coalition cannot win against unanimity. Iterating the split along the voter list therefore reaches a decisive singleton. Adding supporters then gives a dictator. Conversely, projecting to any one voter satisfies all the positive requirements.

[Non-dictatorship conflicts with the positive requirements](Graph.html#PhilLib.SocialChoice.arrow_conflict) on a nonempty roll. Projection and universal social indifference witness separate satisfiability. See [Social Choice Theory, §§3.1–3.2](https://plato.stanford.edu/entries/social-choice/). The strict input domain leaves individual indifference outside the result.

## From incentives to the social order

[Strategy](../PhilLib/Social/Strategy.lean) studies single-valued choice functions. A profitable manipulation changes just one report and improves the outcome in the voter's original ordering. A strategy-proof rule preserves its winner if no voter moves it below a former inferior. To see why, change one report at a time. At the first change of winner, one of the old or new reports would permit profitable deviation.

Assume initially that every alternative can win. Monotonicity forces a unanimous top to win and precludes choosing a unanimously dominated alternative. Promote x and y above every other option while preserving each voter's order within each block. One of x and y must win. The winner depends only on how voters rank this pair.

Promote a triple in the same way. Its winner beats each of its rivals in their two-way contests. A cycle would leave no candidate for that win. These binary judgments therefore yield an ordered, Pareto and independent [aggregation rule](../PhilLib/Social/Strategy.lean). The Arrow theorem supplies a dictator for this rule. An original winner also wins every promoted pair containing it, so it must be that voter's top. This yields [Gibbard–Satterthwaite on the full range](Graph.html#PhilLib.SocialChoice.gibbard).

[Range](../PhilLib/Social/Range.lean) then restricts to precisely the attainable outcomes. Each restricted report extends by ranking all outsiders last. Raising that block changes no winner, so the restricted rule is onto. The [general range result](Graph.html#PhilLib.SocialChoice.range_iff) requires at least three attainable outcomes and gives a dictator over those outcomes. Compare [Gibbard (1973), p. 595](https://kylewoodward.com/blog-data/pdfs/references/gibbard-econometrica-1973A.pdf#page=9) and [Social Choice Theory, §3.5](https://plato.stanford.edu/entries/social-choice/). The proof here applies to strict rankings and resolute choice. It makes no assertion about randomized rules or every game form.

[Two alternatives admit an exception](Graph.html#PhilLib.SocialChoice.binary_exception). Let either of two voters secure true by supporting it. Both outcomes are attainable. Each voter can be overruled by the other, yet neither can improve by misreporting.

```lean
import PhilLib.Social.Range

open PhilLib.SocialChoice

example {A V : Type} (d : Agenda A) (r : Roll V) (f : Choice V A)
    (onto : Onto f) (sp : StrategyProof f) : Projection (induced f) :=
  (arrow d r _).mp (reduction onto (strategy_monotone r _ sp))
```
