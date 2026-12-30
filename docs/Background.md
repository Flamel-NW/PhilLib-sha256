# Which commitments are doing the work?

[Basic comparisons](Interactions.md) · [Background conditions](../PhilLib/Logic/Background.lean) · [Minimal conflicts](../PhilLib/Logic/MinimalConflict.lean) · [Checked examples](../PhilLibTest/Background.lean)

The comparison framework separates three decisions. Choose the models, specify which models are admissible, and identify which commitments a critic may remove. Changing any of these can change the result.

## Restrict the model class

In `PhilLib.Comparison`, a background B and two positions P and Q are predicates on the same type M. The expression `restrict B P` tests P on elements of the subtype `{m : M // B m}`. Every witness in a relative comparison carries a proof of the same background.

| Predicate | What to check under B |
| --- | --- |
| `RealizableUnder B P` | Some model satisfies P. |
| `ImpliesUnder B P Q` | Every P-model also satisfies Q. |
| `EquivalentUnder B P Q` | The positions agree on all models. |
| `SeparatesUnder B P Q` | Some P-model fails Q. |
| `CompatibleUnder B P Q` | Some model satisfies both. |
| `StrictUnder B P Q` | P implies Q, P is realizable, and a Q-model fails P. |
| `ConflictUnder B P Q` | Each position has a model and no model satisfies both. |
| `IndependentUnder B P Q` | All four combinations of P and Q have witnesses. |

When B has no models, both universal tests pass vacuously and each existential test fails. Even with a satisfiable background, P itself may have no models. For a positive comparison, check `RealizableUnder B P` separately if the conclusion does not already supply that witness.

### Example 1. Factive belief

On two-world frames S5 strictly implies KD45. Add factivity T as background and the converse holds as well, because S5 characterizes precisely those KD45 frames satisfying T. A frame relating every world to every world witnesses both positions. The counterexample to the converse in the unrestricted comparison fails T.

```lean
import PhilLib.Logic.Background
import PhilLib.Logic.Interactions

open PhilLib PhilLib.Comparison PhilLib.Frame PhilLib.Epistemology

example : EquivalentUnder T (S5 (W := Bool)) KD45 :=
  fun r => ⟨Interactions.s5_kd45.forward r.val,
    fun k => (s5_iff_factive_kd45 r.val).mpr ⟨k, r.property⟩⟩
```

`ImpliesUnder.equivalent_iff` characterizes this change by the disappearance of all admissible countermodels to the converse. With a witness for P, `ImpliesUnder.strict_iff` makes failure of equivalence sufficient for strictness. When combining arguments with different backgrounds, `ImpliesUnder.compose` keeps their intersection. Check that the intersection still admits the intended models.

[Knowledge and belief](../PhilLib/Epistemology/KnowledgeBelief.lean) uses full predicate semantics. The example tests conditions on accessibility relations. Applying it to a specific agent would require a separate interpretation of both modalities.

## Fixed background or removable premise?

A trilemma has three pairwise compatible commitments with no joint model. Fixing one commitment R narrows the question to the compatibility of P and Q within R. The theorem `trilemma_iff_conflictUnder` identifies the extra information needed for the reverse inference. Some model outside the restricted comparison must realize P and Q together. Otherwise P and Q might already conflict even without R.

### Example 2. A moral dilemma

The [two-action model](../PhilLib/Ethics/Dilemmas.lean) treats obligations as arbitrary predicates on propositions. A dilemma requires individually realizable obligations without a joint realization. Ability requires every obligation to be realizable. Agglomeration requires the conjunction of any two obligations to be obligatory. If both principles hold, every pair of obligations has a joint realization. On a background requiring a dilemma, ability and agglomeration conflict.

```lean
import PhilLib.Logic.MinimalConflict
import PhilLib.Ethics.Dilemmas

open PhilLib.Comparison PhilLib.Deontic

example : ConflictUnder (Dilemma (A := Bool)) Can Agglomerates :=
  dilemma_trilemma.conflictUnder

example : MinimalSufficient (fun _ => True) (pairFamily (Can (A := Bool)) Agglomerates)
    (fun o => ¬ Dilemma o) :=
  trilemma_iff_minimalSufficient.mp dilemma_trilemma
```

The second result varies all three commitments. Ability and agglomeration can hold together. Each alone permits a dilemma. One deletion witness allows even impossible propositions to be obligatory. If a proposed reading of obligation excludes such codes, the witness must be reconsidered.

## Arbitrary families

Let F assign one predicate to each index of type I. `joint F` requires all members. `jointOn F keep` requires only members selected by the predicate `keep`. The expression `omitOne F i` selects every index except i.

| Certificate | Full family under B | Required after deleting any single index |
| --- | --- | --- |
| `MinimalConflict B F` | Impossible, with B itself realizable | A model of the remaining assumptions |
| `MinimalSufficient B F Q` | Realizable and entails Q | A model of the remaining assumptions that falsifies Q |

Given any proper subfamily, choose one omitted index. Its single-deletion witness satisfies everything still required. This proves minimality by inclusion. No assumption of finiteness or decidability is needed. Some converse steps use classical reasoning, recorded in the [theorem index](Theorems.md).

* `MinimalConflict.removalWitness` shows that the model after deletion must falsify the omitted commitment.
* `MinimalConflict.realizable_iff` characterizes the satisfiable subfamilies. `MinimalConflict.not_implies` prevents a redundant premise implied by another member.
* `MinimalSufficient.sufficient_iff` proves that every index must be retained to entail the goal.
* `minimalSufficient_iff_minimalConflict` adds the denial of the goal at a fresh index. Dropping that denial witnesses joint satisfiability of the original premises. Dropping any original premise yields a counterexample to the goal.

The encoding `pairFamily P Q` uses true for P and false for Q. The encoding `tripleFamily P Q R` uses some true for P, some false for Q, and none for R. The theorems `conflictUnder_iff_minimalConflict`, `restricted_trilemma_iff_minimalConflict` and `trilemma_iff_minimalConflict` connect these families to existing binary and ternary comparisons.

### Example 3. Removing a right or unanimity

In [Sen's profile](Welfare.md), fix the available alternatives and the type of strict social rankings. Let the family consist of unanimity and two individual rights. Removing unanimity produces an order satisfying both rights while violating unanimity. Removing either right preserves unanimity and the other right. The [test suite](../PhilLibTest/Background.lean) extracts the first countermodel from a minimal-conflict certificate. It also checks analogous deletion results for [fission](PersonalIdentity.md) and the [raven paradox](Ravens.md).

## What minimality means

Minimality is relative to the fixed background, model class and the chosen units of deletion. Combining two commitments into a single index changes the possible deletions. The results do not select a unique family, minimize its cardinality among alternatives, or identify a philosophically preferred premise to reject. They also do not search for witnesses automatically.

For the general literature on minimal unsatisfiable subsets, see Liffiton and Sakallah, [*Algorithms for Computing Minimal Unsatisfiable Subsets of Constraints*](https://www.markliffiton.com/camus/) (2008), and [*Counting Minimal Unsatisfiable Subsets*](https://link.springer.com/chapter/10.1007/978-3-030-81688-9_15). PhilLib uses predicate semantics and explicit witnesses. The code makes no claim to implement the enumeration or counting algorithms.
