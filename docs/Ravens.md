# Hempel's ravens and Bayesian relevance

For a common prior and four observations, continue with the [joint confirmation study](RavenScope.md).

[Library](../README.md) · [Formalization](../PhilLib/Science/Ravens.lean) · [Bayesian tables](../PhilLib/Science/Confirmation.lean) · [Tests](../PhilLibTest/Ravens.lean)

## Three requirements on confirmation

A law presents a universal conditional using two predicates, its antecedent and its consequent. A support rule receives both the presentation and an observed object. It says whether that observation positively confirms the law. Failure to confirm leaves open whether the observation is neutral or disconfirming.

1. **Positive instances.** If the object satisfies both predicates, it confirms the law. This is the positive clause of Nicod's criterion.
2. **Contraposition invariance.** A law and its contrapositive receive support from exactly the same observations.
3. **Irrelevance for the designated law.** Objects outside its antecedent give the law no positive support.

For the claim that all ravens are black, a white shoe satisfies neither predicate. It satisfies both predicates of the contrapositive, which says that all nonblack objects are nonravens. The first two requirements thus make the shoe confirm the original claim, contradicting the third.

The theorem `contraposition_trilemma` applies to any designated law admitting such an observation. To show that each commitment matters, the proof constructs a model for every pair.

| Requirements retained | Support rule |
| --- | --- |
| Positive instances and contraposition invariance | Both predicates hold of the object or both fail. |
| Positive instances and irrelevance | The object satisfies both predicates of the presented law. |
| Contraposition invariance and irrelevance | The object satisfies the designated antecedent and the presented implication. |

In the third row, the designated antecedent remains fixed when the law being evaluated changes. The first row gives the rule `matching`. Every positive-instance rule respecting contraposition must grant at least the support that `matching` grants, as shown by `matching_least`.

## What changes under full pointwise invariance?

The stronger principle `Invariant` gives the same support to laws whose material implications agree on every object of the chosen observation type. This includes accidental agreement within a restricted type. No quantification over alternative interpretations of the predicates is required. The theorem `invariance_strict` separates this principle from `ContrapositiveInvariant` on any inhabited observation type.

A black shoe is a positive instance of neither the original law nor its contrapositive. The rule `matching` accepts the white shoe and rejects the black shoe. Full pointwise invariance changes this verdict because the unrestricted language admits a presentation with a universally true antecedent and the original material implication as consequent. The positive clause now gives support from every satisfying observation by `support_of_satisfaction`. Excluding support from falsifying observations gives the exact characterization `material_characterization`.

| Invariance required | Exact condition for a trilemma with positive instances and irrelevance |
| --- | --- |
| Contraposition | Some object satisfies neither predicate (`contraposition_trilemma_iff`). |
| Full pointwise agreement | Some object falls outside the antecedent (`pointwise_trilemma_iff`). |

On a domain containing just a black raven and a black shoe, only the second condition holds. The theorem `trilemma_strict` proves the strict inclusion of the two classes of laws on any inhabited observation type. The original white-shoe case meets both conditions, so `hempel_trilemma` also applies.

See Hempel (1945), *Studies in the Logic of Confirmation*, and the discussion of the raven paradox in [Carl Hempel](https://plato.stanford.edu/entries/hempel/).

## What changes when background probabilities enter?

A world now contains two objects. The hypothesis says every raven among them is black. The evidence says the first object is a white shoe. The second object can still be a white raven. The theorem `cells_realized` constructs worlds for all four combinations of hypothesis and evidence.

A finite table can assign each witness a multiplicity. The following tables use the cell order (hypothesis and evidence, hypothesis alone, evidence alone, neither).

| Counts | Prior | Posterior | Positive Bayesian support |
| --- | --- | --- | --- |
| (2, 1, 1, 2) | 1/2 | 2/3 | Yes |
| (1, 1, 1, 1) | 1/2 | 1/2 | No change |
| (1, 2, 2, 1) | 1/2 | 1/3 | No, the complement gains |

The formal relation `Agrees` concerns this single hypothesis and evidence pair. The theorem `compatibility_iff_raises` proves that an invariant positive-instance rule can match the local Bayesian verdict exactly when the observation raises the probability of the hypothesis. The two-object construction allows arbitrary background counts and imposes no independence or random sampling assumptions. The result concerns a local agreement test and does not claim a full representation of Bayesian confirmation by a qualitative rule.

See the [Stanford Encyclopedia of Philosophy entry on confirmation](https://plato.stanford.edu/entries/confirmation/) for broader distinctions between qualitative and probabilistic confirmation.
