# Choosing a semantic interface

[Public import map](Imports.md) · [Comparison rules](Reuse.md) · [Independent workshop](Workshop.md) · [Interpretive limits](SemanticAudit.md)

A shared interface specifies what information a proof uses. It can apply to several theories without identifying their intended objects. Use the smallest module that exposes the rule, and state which parameters belong to the reading.

| Import | Question | First declaration to inspect |
| --- | --- | --- |
| [PhilLib.Foundations](../PhilLib/Foundations.lean) | Which description preserves a judgment or a relation? | `Determines.predicate_iff`, `Predication.relation_iff` |
| [PhilLib.Logic.Time](../PhilLib/Logic/Time.lean) | What happened within the observed interval or history? | `Time.during_map_iff`, `Time.during_next_iff` |
| [PhilLib.Epistemology.Gettier](../PhilLib/Epistemology/Gettier.lean) | Which alternatives does a knowledge claim test? | `Gettier.knows_iff_box`, `Gettier.relevance_alone_iff` |
| [PhilLib.Epistemology.Basing](../PhilLib/Epistemology/Basing.lean) | What follows if total evidence equals knowledge? | `Evidence.support_evidentialist_iff`, `Evidence.based_of_known_iff` |
| [PhilLib.Action.Intention](../PhilLib/Action/Intention.lean) | Does a change of action vocabulary preserve intentions? | `Intention.Intended.map_iff`, `Intention.Intended.reflect` |
| [PhilLib.Ethics.Alternatives](../PhilLib/Ethics/Alternatives.lean) | Can a responsibility verdict depend only on a stated description? | `Agency.attribution_iff`, `Agency.pair_iff` |
| [PhilLib.Metaphysics.Identity](../PhilLib/Metaphysics/Identity.lean) | Can unary profiles recover a binary relation? | `Identity.relation_of_pii`, `Identity.Spheres.no_invariant_representation` |

## Which substitutions are legitimate?

Predicates in Lean are functions into Prop. Pointwise equivalence gives equality of those functions. Property names, modes of presentation and epistemic routes can still be distinct. Retain such information as explicit indices when the interpretation requires it.

A binary relation can be represented using only the two descriptions precisely when they allow substitution in each argument independently. The [two-sphere model](../PhilLib/Metaphysics/Identity.lean) exhibits a simultaneous swap preserving distance. Its invariant unary profiles coincide. Replacing one sphere alone would make a positive distance diagonal, so the relation cannot be reconstructed from the profiles. Adding singleton tests restores representation at the cost of admitting individual thisnesses.

[Constitution](../PhilLib/Metaphysics/Constitution.lean) tests equality to each possible stage reading, including absence. [Qualities](../PhilLib/Metaphysics/Qualities.lean) groups qualities by exact resemblance. [Substance](../PhilLib/Metaphysics/Substance.lean) asks about the bearer and date separately. The test families stay explicit in all three applications. Try the [representation tests](../PhilLibTest/PredicationInterface.lean).

## Which dates and events are visible?

`During window event i` asks for one eligible date at context `i`. A context can be a history or a time. A window can be empty. The row need not be ordered. `during_followedBy` preserves the order of successive observations. A reduction to the next date and its suffix needs an exact description of the row, including a guard for dates with no next step. Neither a discrete successor nor a maximal history is postulated by this operation.

For a change of dates and labels, retain the joint occurrence. Surjections onto both coordinates separately can miss a pair. To pull a label quantifier out of a window, check that every visible label is among those admitted. See [schedule](../examples/Workshop/Workshop/Schedule.lean) and [boundary tests](../PhilLibTest/TimeInterface.lean).

## Which alternatives, and what basis?

The [Gettier model](../PhilLib/Epistemology/Gettier.lean) assumes serial belief and normality, reflexive relevance and inclusion of normal alternatives among relevant ones. Its knowledge test checks belief and relevance together. JTB checks actuality, belief and normality. Replacing the first test with relevance alone requires that truth throughout the relevant alternatives entail belief. This condition can be tested independently.

The [basing adapter](../PhilLib/Epistemology/Basing.lean) keeps the evidence assignment open. Under E = K, normal support supervenes on evidence exactly when the combined knowledge range determines the normal range. Reading a row back from the profile uses all intensions. Evidence, propositional support, actually holding the belief and a proper basis remain distinct. [Client tests](../PhilLibTest/EvidenceInterface.lean) vary each condition.

## Which action descriptions can carry responsibility?

[Intentions](../PhilLib/Action/Intention.lean) close aims under adopted means. A map preserving aims and means carries a derivation forward. To reflect an intention, check the aims and locally lift the relevant steps. A mere prediction of a side effect supplies neither an aim nor an adopted means.

Suppose a positive attribution must follow from condition S and must imply condition N. A verdict using only the observed description exists precisely when every case indistinguishable from an S case meets N. Here disagreement can arise from lost information about a route even with the ultimate action held fixed.

```lean
import PhilLib.Ethics.Alternatives

open PhilLib PhilLib.Comparison

example {C X : Type} (view : C → X) (N S : C → Prop) (a b : C)
    (yes : S a) (same : view a = view b) (no : ¬ N b) :
    Conflict (fun r : X → Prop => Implies (r ∘ view) N)
      (fun r => Implies S (r ∘ view)) :=
  (Agency.attribution_conflict_iff view N S).mpr fun h => no (h a b yes same)
```

The theorem supplies a conflict for that information restriction. It leaves the normative choice of S and N to the caller. The [agency tests](../PhilLibTest/AgencyInterface.lean) separate a route from its final action, a designated pair from global invariance, and direct causation from a source condition.

## API commitments

The [import map](Imports.md) is extracted from compiled module headers. The twelve foundation topics import only one another and the bundled library. Topic modules import individual topics. Area files and the root collect imports. An area file may expose a theory without adopting any of its premises.

The [earlier release baseline](../catalog/api-0.2.0.json) and the [development foundation contract](../catalog/foundation-contract.json) are checked independently. They overlap. A new signature can be added without replacing either baseline. Preserve a compatible name at the old import when moving a declaration, document the replacement and test the old client. Review changes in proof assumptions and examples even when types still print identically. See [contributing](../CONTRIBUTING.md#preserve-imports-and-attribution) and [maturity](../FORMALIZATION_GUIDELINES.md#5-assign-maturity).
