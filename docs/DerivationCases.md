# Five comparisons and the assumptions they need

The [derivation index](Derivations.md) distinguishes results in the literature, formal reconstructions and deductions within PhilLib. In each case below, the graph links give the exact hypotheses and the Lean files give the witnesses.

## Which description fixes evidence?

[Williamson (1997), p. 722, note 11](https://fitelson.org/epistemology/williamson.pdf#page=6) distinguishes internal physical duplication from agreement on mental states that include knowledge. Under E = K, a description fixes evidence [exactly when it fixes knowledge](Graph.html#PhilLib.Evidence.base_iff).

In [EvidenceBase](../PhilLib/Epistemology/EvidenceBase.lean), a single proposition is known in one case and false in another. Give both cases the same label. Appending the knowledge set now distinguishes them without changing anyone’s evidence. Giving each case its own label would distinguish them from the start. Thus [requiring the original description to fix evidence is strictly stronger](Graph.html#PhilLib.Evidence.enrichment_strict) than requiring this of the enriched description. The proof leaves open which description a theory of mind should adopt.

## Does uniqueness settle the liar?

[Kripke (1975), p. 706](https://www.impan.pl/~kz/truthseminar/Kripke_Outline.pdf#page=18) defines groundedness by having a truth value at the least fixed point. In [TruthSupport](../PhilLib/Language/TruthSupport.lean), all consistent fixed points agree on each grounded name. A name for a true ground letter is settled after one step.

For a single name asserting its own falsity, [transparency permits two assignments](Graph.html#PhilLib.Language.FixedPointTruth.denial_iff). A gap has neither positive nor negative support. A glut has both. Consistency excludes the glut, leaving a unique solution that still has a gap. Thus [grounding every name strictly implies uniqueness](Graph.html#PhilLib.Language.FixedPointTruth.grounding_strict) among **consistent** fixed points of these schemes.

## What follows from a disjunction?

[Disjunctive](../PhilLib/Logic/Disjunctive.lean) adapts [Lehmann and Magidor, Lemmas 12–13](https://arxiv.org/pdf/cs/0202022#page=18) to arbitrary sets of worlds. A regular selector stays within its input and selects from every nonempty input. With rational monotonicity, a conclusion accepted from a union must be accepted from at least one disjunct. A selected world identifies a compatible disjunct. For an empty union both disjuncts support every conclusion vacuously.

Makinson’s example has just one preference, A over B, with C incomparable to both. From all three worlds the selector picks A and C, ruling out B. Removing A retains C but promotes B, defeating rational monotonicity. Disjunctive rationality survives, so [the implication remains strict even with cumulativity](Graph.html#PhilLib.Defeasible.cumulative_strict).

The [regression test](../PhilLibTest/Origins.lean) checks all three judgments in Lemma 13. A, B and C correspond to s₁, s₂ and s₀ respectively. Each state has a distinguishing letter, so disjunctions represent every nonempty subset of this model. A contradiction represents the empty set. This explains why the one-edge example transfers directly even though the general regular-choice theorem changes the setting.

## Must similarity and plausibility rank worlds alike?

[RankingAgreement](../PhilLib/Logic/RankingAgreement.lean) requires only the same ties in each row. Flat similarity makes ranked conditionals agree with strict implication. Under matching ties this [amounts to monotonicity of selected sets](Graph.html#PhilLib.Interactions.ties_flat) across all revision inputs and worlds. At a fixed world, [decisive revision corresponds to conditional excluded middle](Graph.html#PhilLib.Interactions.ties_decisive). Both require a row without ties between distinct worlds.

Flatness and decisiveness [conflict under matching ties](Graph.html#PhilLib.Interactions.ties_conflict) exactly when there are two distinct worlds and the domain injects into the natural numbers. These conditions provide separate constant and injective rankings. Allow the rankings to vary independently and their four pairings [realize every combination](Graph.html#PhilLib.Interactions.untied_independent). The size condition reflects the use of natural-number ranks.

## Must every source model expand?

[Mossakowski and Kutz, Proposition 16](https://www.dfki.de/fileadmin/user_upload/import/5836_ontotrans.pdf#page=11) give a sufficient expansion condition for reflecting consequence. In [Reflection](../PhilLib/Foundations/Reflection.lean), translations respect satisfaction. [Conservativity amounts to two conditions](Graph.html#PhilLib.Semantics.Translation.conservative_iff). Target models must reduce to source models, and each source sentence with a countermodel must retain some countermodel after translation. Suppose each model of the source premises is the sole counterexample to some sentence among those models. Conservativity then [forces expansion of every such model](Graph.html#PhilLib.Semantics.Translation.expansion_iff).

Two letters distinguish three models satisfying the first alone, the second alone or both. With no source axioms, requiring exactly one letter removes the third model but leaves a counterexample to each letter. With no target axioms all three expand. Thus [pairwise distinction alone leaves a strict gap](Graph.html#PhilLib.Semantics.Translation.expansion_strict). The source language here contains only the two letters.
