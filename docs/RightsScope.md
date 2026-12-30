# When can a rule satisfy both personal rights and unanimity?

[Lean source](../PhilLib/Ethics/RightsScope.lean) · [Regression cases](../PhilLibTest/RightsScope.lean) · [Original book profile](Welfare.md) · [Minimal conflicts](Background.md)

A profile can admit a strict social order even when neither individual's ranking is acceptable. Two such profiles can require opposite social comparisons despite identical votes on that pair. This separates the existence of a solution at a profile from the existence of a rule satisfying independence of irrelevant alternatives (IIA) across a domain.

## Source and reconstruction

[Sen (1970), *The Impossibility of a Paretian Liberal*](https://doi.org/10.1086/259614), section II, pp. 152–154, distinguishes orderings from relations generating choices. Theorem II concerns unrestricted domain, the Pareto condition and minimal liberalism. Section III, p. 155, gives the book example. See also [Social Choice Theory](https://plato.stanford.edu/entries/social-choice/) for the preference aggregation setting and independence.

We retain the three alternatives in section III. Prude reads in **a**, Lewd reads in **b**, and neither reads in **c**. Lewd decides between b and c. Prude decides between a and c. The agents submit strict total orders, always given in the order Lewd, Prude. The assignment of rights stays fixed even as their preferences change. A rule is a function on profiles. Its obligations apply only to the selected domain D, which can be any predicate on profiles.

The classifications below are PhilLib reconstructions. Sen's Theorem II does not assume IIA. We add it as a separate test of the restricted domains. We make no claim of priority or proof of the full theorem with arbitrary numbers of agents, assignments of rights or individual indifference.

## First test — one profile

Each right settles both directions of its protected pair. Unanimity on that pair cannot contradict the right holder's strict preference. Only the comparison of a with b remains. The theorem `least_relation` proves that every permissible relation must contain exactly the required edges as a lower bound, while allowing further edges.

| Rights force | Unanimity closes a cycle when | Lean predicate for the chain |
| --- | --- | --- |
| a > c > b | Both agents prefer b to a | `ChainA` |
| b > c > a | Both agents prefer a to b | `ChainB` |

A profile is `Safe` when neither row closes a cycle. In the original book profile, Lewd ranks a > b > c and Prude ranks c > a > b. The second row applies. Reversing both rankings gives the first row. Every alternative in the full menu is then defeated.

| Requirement on the output | Profiles admitting an output that meets both rights and unanimity |
| --- | --- |
| Strict total ranking | Exactly the safe profiles, by `strict_feasibility` |
| Some undominated alternative in every nonempty menu | Exactly the same profiles, by `viable_feasibility` |
| Asymmetry | All profiles, by `required_asymmetric` and `least_relation` |

The first requirement strictly implies the second, which strictly implies the third. An empty relation leaves every alternative undominated. The three-voter Condorcet cycle is asymmetric yet leaves no option undominated on the full menu. These witnesses separate output requirements even where they give identical tests of profile feasibility.

The model records strict edges. The formula for menu viability is that some member x has no incoming strict edge from any member y. If one defines weak preference for x over y as absence of a strict preference for y over x, this means x is weakly at least as good as every menu member. The model does not distinguish incomparability from indifference or specify a selection among undominated alternatives.

## Second test — a rule across profiles

IIA requires the rule to keep its verdict on an ordered pair whenever both individuals retain their respective votes on that pair. For strict individual orders, agreement on one direction between profiles entails agreement on the other. `Coherent D` excludes domains with two profiles that have the same votes on a versus b yet force opposite rights chains.

| Output and rule | Necessary and sufficient condition on D | Lean result |
| --- | --- | --- |
| Strict ranking without an IIA requirement | Every admitted profile is safe | `unrestricted_rules` and `viable_domains` |
| Viable relation with IIA | Every admitted profile is safe | `viable_domains` |
| Strict ranking with IIA | Every admitted profile is safe and D is coherent | `strict_domains` |

To construct a strict independent rule on such a domain, group profiles by votes on a versus b. Rank a above b if unanimous or if any profile in that group forces a > c > b. Otherwise rank b above a. Safety prevents a forced verdict from overriding unanimity. Coherence prevents one forced verdict from overriding another. The two rights already determine the remaining comparisons independently. The predicate defining this rule quantifies over D and does not require a decision procedure for membership.

Safety and coherence are logically independent as properties of domains (`independent_conditions`). The singleton original book profile is coherent but unsafe. The domain of all safe profiles has the reverse properties. Identical individual rankings give a domain meeting both conditions. The unrestricted domain fails both.

### Why coherence matters

| Profile | Lewd | Prude | Verdict forced by rights and transitivity |
| --- | --- | --- | --- |
| 1 | c > a > b | b > a > c | a > c > b, hence a > b |
| 2 | a > b > c | c > b > a | b > c > a, hence b > a |

In both rows Lewd ranks a above b and Prude ranks b above a. There are no unanimous strict comparisons in either row. Both are safe. A strict ranking forces different verdicts on a versus b, violating IIA. Keeping only the required edges leaves that pair undecided in both rows and preserves a choice in every nonempty menu. The cross-profile conflict therefore survives even in the absence of an operative Pareto comparison at the two witnesses.

## Third test — which condition can be removed?

On the domain of all safe profiles, hold unanimity fixed. The three requirements of strict ranking, both personal rights as a single commitment, and IIA form a minimal conflict.

| Requirement dropped | Witness satisfying the other two and unanimity |
| --- | --- |
| Strict ranking | Keep just `required`. Some pairs remain undecided. |
| Both rights as a package | Use Lewd's order at every profile. This violates Prude's right at some profiles. |
| IIA | Complete the unprotected pair using the current profile alone, by `local_completion`. |

The result `trilemma_iff` extends this test to every safe domain. The trilemma holds precisely when coherence fails. `safe_minimal` certifies inclusion minimality for the stated three commitments. It does not establish minimality if the rights are split or if transitivity and completeness become separate commitments.

```lean
import PhilLib.Ethics.RightsScope

open PhilLib.SocialChoice Sen.RightsScope

example : AdmitsIIA Viable Safe ∧ ¬ AdmitsIIA StrictRanking Safe :=
  ⟨(viable_domains Safe).mpr (fun _ h => h), strict_iia_conflict.incompatible⟩
```

An independent reviewer can challenge the choice of fixed protected pairs, the use of strict individual orders, or the reading of an absent social comparison. A change to any of these assumptions calls for a new domain analysis.
