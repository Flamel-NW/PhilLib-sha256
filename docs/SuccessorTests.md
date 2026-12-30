# What can a necessity report tell us?

[Worlds and tests](Worlds.md) · [Lean proofs](../PhilLib/Logic/SuccessorTests.lean) · [Client examples](../PhilLibTest/Logic/SuccessorTests.lean) · [Topic record](../catalog/topics/Logic.SuccessorTests.json)

Suppose an observer can ask whether each allowed proposition holds throughout the accessible worlds. Can the observer reconstruct the set of accessible worlds? Does it suffice to have a language that distinguishes every pair of worlds?

## Two worlds

Let `p` hold exactly at `true`. Each column below reports whether a test holds everywhere in a row of alternatives.

| Alternatives | Box p | Box (not p) |
| --- | --- | --- |
| Empty | yes | yes |
| Just false | no | yes |
| Just true | yes | no |
| Both | no | no |

The empty row satisfies both universal tests vacuously. With just the first column the singleton rows are distinguishable. Yet removing `true` from the two-world row leaves the answer unchanged. Repeating that test in a second slot gives no extra information. Using the complement in that slot separates all four rows. The failure persists even if empty rows are disallowed.

In the [conditional model](../PhilLib/Logic/Counterfactual.lean), recovering unrestricted conditional excluded middle (CEM) from its restricted form for **all selectors** requires distinguishing any two worlds. Apply row recovery to singleton rows to get this ability. The first column shows why the converse fails. The Lean theorem `rows_strict` fixes two worlds and two test slots and varies their contents. It asserts no strictness for every carrier.

## Reuse the result

A test family assigns a proposition to each index. The indices can denote sentences in a language or simply number the tests. To prove two accessibility rows equal, produce a test false only at each given point, then compare box verdicts.

```lean
import PhilLib.Logic.SuccessorTests

open PhilLib PhilLib.SuccessorTests

example {W I : Type} (test : I → Intension W) (enough : OmitsEach test)
    (w : W) (R S : Relation W)
    (same : ∀ i, Box R (test i) w ↔ Box S (test i) w) : R w = S w :=
  (recover_iff_box test w).mp ((recover_iff_omits test).mpr enough) R S same
```

The condition uses [model isolation](Semantics.md) for the empty background theory. Every world is eligible. A test false only at a given point reports whether that point is absent. Necessity follows by deleting that point from the full row. For a restricted class of relations, first check whether both rows can arise in that class. The result concerns the row at the specified world. It supplies no information about other rows.

## Why finite coverage matters

Take a finite list covering all worlds. Assume the tests distinguish every pair of distinct worlds. Also assume a false test and closure under complement and binary disjunction up to agreement in truth value. Fix a point. For each other point, orient a separating test to be false at the fixed point and true at the other. Start with the false test and take the finite disjunction. This yields precisely the required omission. The base case matters even on a one-world space, where pairwise distinction has no work to do.

The [finite clients](../PhilLibTest/Logic/SuccessorTests.lean) vary one condition at a time.

| Condition dropped | Tests that remain | What fails |
| --- | --- | --- |
| Point separation | Both constants on two worlds | Both recovery properties fail. The equivalence still holds. |
| A false test | No tests on a singleton space | The empty and populated rows agree on all tests. The other two closure laws hold vacuously. |
| Complementation | Falsity and the positive test on two worlds | No test fails only at the positive world. |
| Binary disjunction | Both constants and the two coordinates of a pair of bits, with their complements | Every nonconstant test fails at two points. |

The last three cases refute the unrestricted removal of individual closure hypotheses. They do not show that every successful family needs all three. For example the two complementary tests in the first table already recover all rows on two worlds.

In the infinite client example `sr_limit`, add a limit point to the natural numbers. Admit tests that eventually agree with their value at the limit. Finite Boolean operations preserve this condition. Singletons of natural numbers distinguish every pair, but a test true at every natural number and false at the limit is inadmissible. This refutes dropping the finite cover from the general theorem. Some infinite families still recover all rows, for instance the family of all propositions.

These are PhilLib deductions about the displayed semantics. The model leaves the choice of tests, the constraints on selectors and the interpretation of accessibility to the application.
