# From a philosophical question to a checked contribution

[Run the project](../examples/Workshop/README.md) · [Theory register](Theories.md) · [Contributor checklist](../CONTRIBUTING.md)

## 1. Locate a claim and its scope

Does conditional excluded middle force a unique selected world? Start with the [selection semantics guide](Models.md#2-stalnaker-lewis-and-conditional-excluded-middle). The [source record](../catalog/checks/logic.json) for `PhilLib.Counterfactual.cem_iff_atMostOne` points to Lewis, *Counterfactuals* (1973), p. 58, for the selection setting and its limit assumption. The [bibliography](Bibliography.md#lewis-1973) identifies the edition. The exercise below changes the expressive resources of the test. Treat its conclusions as local deductions.

Read the type of [Selection](../PhilLib/Logic/Counterfactual.lean#L18). It assigns a set of worlds to an evaluation point and an antecedent. Its type imposes no existence, uniqueness, ranking or success requirement. The consequent in `CEM` ranges over every predicate on the worlds.

## 2. Reuse a proof and exhibit the lost witness

Open [Selection.lean](../examples/Workshop/Workshop/Selection.lean). Its only import is `PhilLib.Logic.Counterfactual`. The first proof supplies a witness using an attained natural-number minimum and applies `cem_iff_unique`. In the first counterexample the antecedent is satisfiable, but the selector has no outputs. In the second example two worlds tie for the minimum.

**Exercise.** Remove satisfiability from `uniqueClosest`. Choose the constantly false antecedent. Decide which part of the old conclusion fails before reading the solution.

```lean
import PhilLib.Logic.Counterfactual

open PhilLib PhilLib.Counterfactual

example {W : Type} (rank : W → W → Nat) (w : W) :
    CEM (closest rank) w (fun _ => False) ∧
      ¬ ∃ u, closest rank w (fun _ => False) u := by
  constructor
  · exact (cem_iff_atMostOne _ _ _).mpr fun _ _ h _ => h.1.elim
  · rintro ⟨_,h⟩
    exact h.1
```

## 3. Give a rival reading

Keep exactly the same worlds, antecedent, selection and truth clause. In [Vocabulary.lean](../examples/Workshop/Workshop/Vocabulary.lean), change only the quantifier over consequents. A new predicate records which tests are admitted.

1. Index the admitted tests by their subtype. Use `CEMFor` and `cemFor_iff` to prove that the restricted principle holds precisely when selected worlds agree on all admitted tests.
2. Show that allowing every singleton suffices to recover full CEM. This is a sufficient expressive condition. A [single positive test on two worlds](Worlds.md) already suffices. `cemFor_recovery_iff` identifies the exact requirement when every selector is admitted.
3. Reuse the three-world tie with the single nonconstant test “changed”. Both alternatives pass. The restricted principle holds and full CEM fails.

This is a complete client example of a rival reading. It formalizes an admissibility restriction, leaving open which tests a particular syntax can express. To state a result about a concrete language, first give its interpretation and prove the needed expressibility claims.

## 4. Prepare the contribution

Use the namespace, docstrings and proof order in the [client](../examples/Workshop/Workshop/Vocabulary.lean) as a template. Keep experiments in the workshop until the reading is clear. For a library change, put the definitions and general theorems in a topic module and the counterexample in an imported test module. Record the following fields before adding the interpretation group.

| Field | Example for this exercise |
| --- | --- |
| Question | Does the restricted schema identify a unique selected world? |
| Source and role | Background from the [existing selection record](../catalog/checks/logic.json). The restriction, equivalence and tie are local deductions. |
| Parameters | A world type, selector, point, antecedent and admissible tests. |
| Rival | Full quantification over consequents. |
| Limit | Agreement on admitted tests can identify distinct worlds. The empty selection is still permitted. |
| Countermodel | The same two closest changed worlds with and without separating tests. |
| Recovery | Admit singleton tests and supply a selected world to get uniqueness. |
| Downstream check | Compile the client with just the counterfactual import and run both boundary examples. |

Follow the [registration steps](../CONTRIBUTING.md#register-a-reading) for new public declarations. A correction that leaves the formalization unchanged can instead use the [interpretation report](../.github/ISSUE_TEMPLATE/interpretation.md). Give the exact disputed premise and a source locator. No Lean installation is required for that type of report.

## 5. Try a different domain

[Knowledge.lean](../examples/Workshop/Workshop/Knowledge.lean) proves strictness by using the universal-test theorem with two alternative ranges. [Schedule.lean](../examples/Workshop/Workshop/Schedule.lean) shows how observing two coordinates separately can lose an occurrence. Choose an example and vary a single datum. State which implication you expect to survive, give a model, then check the proof.
