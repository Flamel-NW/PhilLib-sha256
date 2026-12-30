# One prior, four observations and two ways to sample

[Lean source](../PhilLib/Science/RavenScope.lean) · [Regression tests](../PhilLibTest/RavenScope.lean) · [Qualitative background](Ravens.md) · [Bayesian tables](../PhilLib/Science/Confirmation.lean)

Can one confirmation rule reproduce the Bayesian answer for every possible observation of the first object? A local agreement on a white shoe leaves three further judgments open. This case holds the law, population and qualitative rule fixed while varying the observation. The final experiment changes the background information.

## Which patterns of support are possible?

Both packages require support for positive instances and exclude support for counterexamples. `Weak` requires invariance under contraposition. `Full` requires equal support for any presentations whose material conditionals agree at every observation in the given type. Such agreement can be accidental. Equivalence in every interpretation would require a separate formal language and semantics.

For any law h, a proposed set S of supporting observations can be realized by some weak rule exactly when

    matching(h) ⊆ S ⊆ observations satisfying h.

The proof of `weak_profiles` constructs one rule on **all** laws. It accepts matching pairs of truth values and additionally accepts satisfying observations in S. The construction may depend on S. It makes no promise to realize independently specified profiles for multiple laws at once. By `full_profiles`, the stronger package forces the upper bound.

| First observation | Weak | Full |
| --- | --- | --- |
| Black raven | Required | Required |
| White raven | Excluded | Excluded |
| Black shoe | Optional | Required |
| White shoe | Required | Required |

## How the four evidence tables fit together

A world is an ordered pair of objects. H says that both satisfy the conditional that ravens are black. The two rows of `Sample` give multiplicities for H and its complement. The columns describe the first object. A white raven can occur only in the second row. Each other column can occur in either row by choosing the second object appropriately (`realizable_cells`). All four observation categories have positive marginal counts and H has positive count. The model imposes no exchangeability, independent sampling or empirical prior.

For each observation, `Sample.table` merges the other three columns. By `row_totals` every such table has the same prior. By `supports_iff` the observation raises the probability of H exactly when its frequency within H exceeds its frequency within the rival row. Failure of this strict inequality includes both neutrality and disconfirmation.

The following witnesses share a rival row of (1, 1, 1, 1) and prior 3/4. The H row lists black ravens, black shoes and white shoes in that order. Its white-raven entry is always zero. The signs compare each posterior with the prior. A first white raven always refutes H.

| H row | Black raven | Black shoe | White shoe | Raven status neutral | Weak fit | Full fit |
| --- | --- | --- | --- | --- | --- | --- |
| (4, 4, 4) | + | + | + | No | Yes | Yes |
| (6, 2, 4) | + | − | + | Yes | Yes | No |
| (6, 3, 3) | + | 0 | 0 | Yes | No | No |
| (7, 3, 2) | + | 0 | − | No | No | No |
| (2, 3, 7) | − | 0 | + | No | No | No |
| (5, 3, 4) | + | 0 | + | No | Yes | No |

The first two rows separate full from weak fit. The fifth separates fitting the white shoe alone from weak fit. The exact tests are `full_fit_iff` and `weak_fit_iff`. Even full fit compares only whether each observation gives **positive** support. It leaves strength of confirmation open.

## What does neutrality buy?

`RavenNeutral` fixes the conditional frequency of being a raven across the two rows. Since white ravens have positive mass, a black raven must then confirm. The combined frequency of both shoes is fixed as well. Consequently a white shoe confirms exactly when a black shoe disconfirms (`shoe_reversal`). Raven neutrality rules out full fit and is logically independent of weak fit. The first four rows witness every combination of raven neutrality and weak fit.

With raven neutrality fixed, only a black raven confirms exactly when a black shoe is neutral (`raven_only_iff`). The white shoe is then neutral too. The two neutrality assumptions form a minimal sufficient pair for this positive profile. Deleting the black-shoe constraint permits row two. Deleting the raven constraint permits row six. Yet row four has the same positive profile as row three with a strictly adverse white shoe. Minimality among the selected premises leaves other explanations available.

```lean
import PhilLib.Science.RavenScope

open PhilLib.Comparison PhilLib.Ravens PhilLib.Ravens.Scope

example (s : Sample) (n : RavenNeutral s) (b : Neutral Observation.blackShoe s) :
    RavenOnly s ∧ ¬ FullFit s :=
  ⟨neutrality_strict.forward s ⟨n, b⟩, fun h => full_conflict.incompatible ⟨s, n, h⟩⟩
```

## How the same final report can reverse an update

In row four the posterior after seeing a white shoe is 2/3, below the prior 3/4. Now first learn that the object is nonblack. Only white shoes and white ravens remain. H holds in two of those four cases, giving the new prior 1/2. Discovering a nonraven raises this probability to the same posterior 2/3.

`nonblack_predicts` proves that the selected test is a nontrivial deductive prediction. A white raven remains possible and would defeat H. The selection requires positive white-shoe mass under H. If this fails, the first report already rules out H. The comparison in `selection_strict` concerns conditioning on known information in one population. It does not model a causal intervention.

## Source and interpretation

[Hempel (1945), part I](https://doi.org/10.1093/mind/LIV.213.1) motivates the problem. See also [Carl Hempel, §§3.1–3.2](https://plato.stanford.edu/entries/hempel/) on equivalent reformulations. [Confirmation, §§1.2, 2.2 and 3.6](https://plato.stanford.edu/entries/confirmation/) contrasts qualitative, deductive and Bayesian treatments. Section 3.6 credits Mat Coakley with the observation about two neutrality assumptions. Here the independence of raven status and black nonraven status from H is expressed separately by equality of conditional frequencies across the two positive rows.

The seven-cell restriction, profile extension theorem and deletion witnesses are PhilLib reconstructions. Any priority claim would require a closer comparison with existing Bayesian analyses. A reviewer should test whether the evidence event is the same in each argument and whether an author intends neutrality or merely absence of positive confirmation.
