# Reusing proofs across theories

[Public API](API.md) · [Comparisons](Interactions.md) · [Changing models](Alignment.md) · [Countermodels](WitnessTransfer.md) · [Evidence for reuse](#measuring-reuse)

Start with the two judgments and the cases on which they are made. If the judgments use different descriptions, specify which descriptions can refer to the same case. Only then choose the comparison.

| Question | First rule to try | Check before applying it |
| --- | --- | --- |
| Can a proposition travel along a path? | `Frame.Reach.propagate`, `Frame.Reach.reflect` | Choose forward or backwards preservation. Neither requires a reverse edge. See [the examples](Worlds.md). |
| Can a restricted vocabulary recover full CEM? | `Counterfactual.cemFor_recovery_iff` | Explain why any pair may be selected together before inferring separation is necessary. |
| Does adding a clause strictly narrow a theory? | `Equivalent.strict_conj_iff` | Exhibit a surviving model and a base model that fails the clause. |
| Can two readings conflict? | `conflict_iff_of_instances`, `Conflict.transfer` | Each reading needs its own model on the new carrier. Reducing a hypothetical joint model is a separate task. |
| Can I recover a judgment from the available data? | `Determines.predicate_iff`, `Determines.refute_verdict` | Fix the observation map. Two cases with equal observations and opposite verdicts refute recovery. |
| Can a result move between modal interpretations? | `box_transfer_iff`, `diamond_transfer_iff` | Fix the evaluation points and check successor inclusion in the correct direction. |
| Can I translate a comparison? | `Alignment.compare`, `Alignment.translated_claim` | Match each judgment and account for its models and countermodels. |
| Can I retain a minimal set of assumptions? | `MinimalConflict.pullback_iff`, `MinimalSufficient.pullback_iff` | Keep the background fixed and retain the appropriate witnesses after each deletion. |
| Can I use a ranking or a score? | `StrictRanking.pullback`, `Preference.undefeated_on_iff` | Check injectivity for strict rankings. For a score, check the eligible challenges and candidate membership separately. |

The first six rows are available with `import PhilLib.Foundations`. The last row lives in `PhilLib.Ethics.SocialChoice` under `PhilLib.SocialChoice`. Each Lean block below is a standalone client.

## From an observation to a comparison

Suppose two tests on cases can each be reconstructed from the same observation. Use their representing predicates to compare the tests. The observations in the range suffice. An arbitrary choice of verdicts elsewhere could introduce a spurious counterexample.

```lean
import PhilLib.Foundations

open PhilLib PhilLib.Comparison

example {X Y : Type} (observe : X → Y) (P Q : X → Prop)
    (p : Determines observe P) (q : Determines observe Q) :
    ∃ U V : Y → Prop, Equivalent P (U ∘ observe) ∧ Equivalent Q (V ∘ observe) ∧
      (Strict P Q ↔ Strict (U ∘ observe) (V ∘ observe)) := by
  obtain ⟨U,h⟩ := (Determines.predicate_iff observe P).mp p
  obtain ⟨V,k⟩ := (Determines.predicate_iff observe Q).mp q
  exact ⟨U,V,h,k,Strict.congr h k⟩
```

For an utterance, retaining the context together with the observation allows different interpretations in different contexts. `Determines.context_iff` says exactly when recovery works separately within each context. Forgetting the context can merge cases that disagree. For a function-valued output, `Determines.pointwise_iff` requires every coordinate. A measured response at one intervention need not identify the whole response function. See [observation tests](../PhilLibTest/DeterminationReuse.lean) and [causal identification](../PhilLib/Science/Identification.lean).

## Modal strength depends on the tests

At the two evaluation points below every S-successor is an R-successor. Necessity over R is therefore at least as demanding. Treating the accessible rows as domains lets us reuse a theorem about **all universal tests** to determine strictness.

```lean
import PhilLib.Foundations

open PhilLib PhilLib.Comparison

example {W : Type} (R S : Relation W) (w v : W)
    (sub : ∀ u, S v u → R w u) :
    Strict (fun p => Box R p w) (fun p => Box S p v) ↔
      ∃ u, R w u ∧ ¬ S v u :=
  strict_universal_iff (P := R w) (Q := S v) sub
```

The model of a reading here is a proposition on worlds. An omitted successor can be exposed using the S-row itself as a proposition. A language with just constant propositions may fail to distinguish two nonempty rows. For diamonds the inclusion reverses. For iterated modalities the order of edges matters. See [modal tests](../PhilLibTest/ModalReuse.lean), [knowledge and belief](../PhilLib/Epistemology/KnowledgeBelief.lean) and [tense](../PhilLib/Logic/Tense.lean).

## Change the descriptions without identifying the models

Two archives keep independent tags on a common case. Align all tag combinations. Neither archive determines the other tag. When both verdicts depend only on the case, the same proof transfers any of the eight binary claims.

```lean
import PhilLib.Foundations

open PhilLib PhilLib.Comparison PhilLib.Semantics

example {X : Type} (P Q : X → Prop) (k : BinaryClaim) :
    denotesClaim (fun x : X × Bool => P x.1) (fun x => Q x.1) k ↔
    denotesClaim (fun y : Bool × X => P y.2) (fun y => Q y.2) k := by
  let a : Alignment (X × Bool × Bool) (X × Bool) (Bool × X) :=
    ⟨fun z => (z.1,z.2.1), fun z => (z.2.2,z.1)⟩
  apply a.compare _ _ (fun _ => Iff.rfl) (fun _ => Iff.rfl) _ _ k
  · exact CoversRegions.of_surjective (fun x => ⟨(x.1,x.2,false),rfl⟩) _ _
  · exact CoversRegions.of_surjective (fun y => ⟨(y.2,false,y.1),rfl⟩) _ _
```

Full coverage of each model class is convenient here. For fixed tests, `CoversRegions` only asks for a representative of each realized verdict pair. [Translation tests](../PhilLibTest/ComparisonReuse.lean) include a reduct that misses models but still preserves the judgments of every pair of translated theories. Another reduct preserves sentence truth but loses a whole side of a conflict. Translation concerns the direct images of the theories. Adding target axioms changes that problem.

For an exact test of agreement use `matrix_agreement_iff`. Check joint feasibility, separation in each direction and independence. In particular, two conflicting positions remain in conflict if a restriction removes only cases satisfying neither. All eight comparisons then agree, yet a distinction important to the [natural logic interpretation](ResearchChecks.md#from-sixteen-profiles-to-seven-relations) has disappeared.

## Retain the right witnesses

- **Belief and knowledge.** [BeliefScope](../PhilLib/Epistemology/BeliefScope.lean) characterizes a goal by two clauses under a background. `minimalSufficient_pair_iff_of_exact` needs one joint case and the two opposed cases. A fourth case satisfying neither clause would be an additional claim.
- **Ravens.** [RavenScope](../PhilLib/Science/RavenScope.lean) uses the one-way version, `minimalSufficient_pair_iff`. Both neutrality conditions suffice. After deleting either, a white shoe can give positive support. The [restricted-table client](../PhilLibTest/ComparisonReuse.lean) retains these failures and a joint table under the [two-position count bound](ResearchChecks.md#exchangeable-raven-samples). It verifies the count restriction only. Restricting instead to jointly neutral tables destroys minimality.
- **Personal identity.** [FissionScope](../PhilLib/Metaphysics/FissionScope.lean) uses `Compatible.congr` for a pointwise change of tests and `conflict_iff_of_instances` once two witnesses are available. Neither step changes which histories are admitted.
- **Rights.** [RightsScope](../PhilLib/Ethics/RightsScope.lean) uses `Equivalent.strict_conj_iff` to compare admissible domains. Its minimal conflict holds Pareto fixed. The [tagged-rule client](../PhilLibTest/ComparisonReuse.lean) reuses the deletion models with that background still in force.

For rankings, a different distinction matters. Injective restriction keeps a strict ranking total on distinct alternatives. Pulling it back along an arbitrary description can collapse distinct options. An undefeated alternative can tie another and might even be absent from the menu. See the [preference tests](../PhilLibTest/OrderReuse.lean) and [comparison of choice and preference](../PhilLib/Social/Preferences.lean).

## Measuring reuse

The [inventory](../scripts/ResearchInventory.mjs) counts a theorem once if its elaborated proof directly mentions a named theorem from a different module outside the signature. It omits indirect calls and use of definitions. It does not measure time saved or agreement between philosophical interpretations.

The comparison below holds the [earlier snapshot](ResearchScope.md#what-has-actually-been-evaluated) fixed at 1,979 theorems. New lemmas may be called but are excluded as clients. The ten modules are the original research sample. The twelve modules imported by `PhilLib.Foundations` form a different sample. Counts in the rows overlap.

| Clients and selected dependencies | Eligible clients | Before | After |
| --- | ---: | ---: | ---: |
| Any other topic module | 1,979 | 407 | 464 |
| The ten common modules in the research inventory | 1,979 | 68 | 90 |
| Clients outside the twelve foundation modules using one of them | 1,872 | 111 | 164 |
| Four case modules using the ten common modules | 100 | 3 | 11 |

Of the previous theorems, 66 in 39 modules directly use a new theorem from another module. At the end of that first pass, 468 of the 2,020 theorems directly use another module. No old declaration acquired an additional axiom dependency. The 41 theorems introduced in that pass are [local deductions](Derivations.md).

Run `node scripts/ResearchInventory.mjs` after [indexing](../README.md#build-and-test) for the current inventory. To repeat the fixed-cohort check, supply the API JSON from a saved earlier build with the same extractor format and toolchain.

```text
node scripts/ResearchInventory.mjs --baseline path/to/previous/PhilLib/.lake/phillib-api.json
```

This optional check requires the old public names, modules, kinds, signature references and comparison data to match. It reports exact printed signatures separately from the 109 [world generalizations](Worlds.md). Only the transformations of the frozen signatures are admitted. Run the separate Lean client check for those types. It rejects new axiom dependencies on those declarations. The generated index cannot establish semantic equivalence of two definitions with the same type. Inspect the definitions and run the [client tests](../PhilLibTest.lean) as well.
