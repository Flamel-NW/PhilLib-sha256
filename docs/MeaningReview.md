# Alternative readings in logic and philosophy of language

The [individual reviews](../catalog/fidelity/meaning.json) identify an existing theorem for each topic and distinguish textual evidence from the assumptions needed by its proof. The five modules below keep those theorems available. Each changes a specific part of the semantics, then compares the verdicts on common inputs.

## When there is no nearest antecedent world

[Closeness](../PhilLib/Logic/Limit.lean) fixes an evaluation point and orders its alternatives by comparative closeness. [Lewis, pp. 424–425](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility) distinguishes existence of a closest antecedent world from uniqueness. The proof `defeats` links the threshold clause to the comparative witness in his Analysis 3.

* `Sphere` asks whether, beyond some threshold of closeness reached by an antecedent world, all antecedent worlds satisfy the consequent. It also accepts impossible antecedents.
* `Minima` asks whether every nearest antecedent world satisfies the consequent.
* `limit_iff` proves that these tests agree on all consequents exactly when a realized antecedent reaches a minimum. `ranked` gives the bridge to the existing natural-valued rankings.

Let change number 8 be closer than change number 7, and continue indefinitely, excluding the unaltered center. Every sphere meeting the antecedent contains both even and odd changes. Neither parity is eventually true. By `alternating` conditional excluded middle fails on this threshold reading, although distinct alternatives never tie. The minima reading accepts both parities vacuously.

## One matrix, four consequence relations

[MixedStandards](../PhilLib/Logic/MixedStandards.lean) formalizes the distinction in [Blomet and Égré, definitions 2.3–2.8](https://d-nb.info/1356351433/34). Strict acceptance requires positive support. Tolerance excludes negative support. On consistent valuations only the gap distinguishes the tests.

| Premises | Conclusion | Consequence on this language | Lean theorem |
| --- | --- | --- | --- |
| Strict | Strict | K3 | `strict_iff` |
| Tolerant | Tolerant | LP after dualizing support | `tolerant_iff` |
| Strict | Tolerant | Classical | `st_iff` |
| Tolerant | Strict | No valid sequents | `ts_empty` |

The language has single conclusions, negation, conjunction and disjunction. Giving every atom the gap defeats even identity in the last row. A truth constant would change that argument. The classical result concerns object-level sequents and leaves higher-order inferences open.

The conditional is another independent choice. Implication defined by negation and disjunction fails detachment in LP, as [Priest, section 6.1](https://eclass.uoa.gr/modules/document/file.php/PHILOSOPHY1048/Graham%20Priest%20-%20In%20Contradiction_%20A%20Study%20of%20the%20Transconsistent%20.pdf) observes. The operation `arrow` implements [Hazen and Pelletier, Table 3](https://www.uni-log.org/prize/Canada.pdf). It returns the consequent's value on a positively supported antecedent and truth alone otherwise. It supports detachment in all four original regimes while LP remains non-explosive. The theorem `deduction` treats one outermost occurrence. It does not extend the formula grammar.

## A bearer can disappear

[Kripke, Lecture I, pp. 48–49 and 62](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) motivates separating rigidity from necessary existence. [PartialDesignation](../PhilLib/Language/PartialDesignation.lean) represents failure of designation by an empty option. The link between missing designation and nonexistence is an interpretation one may impose.

When both scopes ignore circumstances without a bearer, agreement on every predicate requires identity along edges where both bearers are defined. When narrow scope demands a bearer but wide scope predicates of the original object everywhere, agreement additionally requires persistence of designation. Compare `guarded_iff`, `required_iff` and `disappearance`. Total bearers and universal accessibility recover the previous scope theorem.

## Joint material commitments

[Brandom, chapter 1, section V](https://pages.jh.edu/rrynasi1/HealeySeminar/literature/Brandom2000ArticulatingReasons.pdf) discusses inferences licensed by conceptual content. [MaterialInference](../PhilLib/Language/MaterialInference.lean) asks how much can be recovered from single-premise licenses. The rule from *a* and *b* together to *c* is invisible to singleton tests. Yet every closed set containing both must include *c*. The general representation uses premise inclusion and generalized cut, which imply monotonicity. Defeasible entitlements may violate that assumption.

## A compliant hearer can misunderstand

[Austin, Lecture IX, p. 116](https://www.danielwharris.com/teaching/364/readings/Austin-HowTo8-9%2B11-12.pdf) distinguishes understanding meaning and force from subsequent effects. In [Uptake](../PhilLib/Language/Uptake.lean) a hearer can take a command for a request with the same content, be perfectly certain, and do what was commanded. The model requires every live interpretation to equal the intended move for full recognition. Authority and recognition vary independently. Adding recognition strictly strengthens the earlier conditions.

The [regression tests](../PhilLibTest/MeaningReview.lean) include an impossible antecedent, an unattained minimum, loss of identity under reversed standards, a disappearing bearer, an unclosed pair of premises and a misunderstood directive.
