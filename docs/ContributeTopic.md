# Contribute one topic

[Contributing](../CONTRIBUTING.md) · [Formalization guidelines](../FORMALIZATION_GUIDELINES.md) · [Worked comparison](SuccessorTests.md) · [Complete record](../catalog/topics/Logic.SuccessorTests.json)

Start with a question small enough to settle in one file. Does the necessity of a contradiction mean that the actual world is contradictory? With an unrestricted relation it tells us exactly that no world is accessible from the evaluation point. The result uses the universal clause for the box. A serial relation rules out the empty row. It takes an additional philosophical argument to decide whether a given modality should be serial.

To try this walkthrough in a fresh copy, run `node scripts/TryTopic.mjs` from the root with Node 22 or later. The command copies source files into an ignored directory under `.lake`, installs the example there and prints its path. Follow the verification steps below **in that copy**. The example is a teaching exercise outside the distributed Lean API. To build and verify the exercise automatically, run `node scripts/TryTopic.mjs --check` instead. Skip the copy when contributing your own topic.

## 1. Separate a result from its client

Put the first part of this example through `end PhilLib.EmptyAccess` in `PhilLib/Logic/EmptyAccess.lean`. Import it with `import PhilLib.Logic.EmptyAccess` in [the logic entry point](../PhilLib/Logic.lean). The test file `PhilLibTest/Logic/EmptyAccess.lean` should begin with that same direct import followed by the client section. Add `import PhilLibTest.Logic.EmptyAccess` in [the test entry point](../PhilLibTest.lean).

```lean
import PhilLib.Logic.Basic

namespace PhilLib.EmptyAccess

universe u

/-- The evaluation point has no accessible alternatives. -/
def VacantRow {W : Type u} (R : Relation W) (w : W) : Prop :=
  ∀ v, ¬ R w v

/-- Necessity of contradiction detects exactly an empty row. -/
theorem box_false_iff_vacant {W : Type u} (R : Relation W) (w : W) :
    Box R (fun _ => False) w ↔ VacantRow R w :=
  ⟨fun h v hv => h v hv, fun h v hv => h v hv⟩

end PhilLib.EmptyAccess

-- Client section
open PhilLib PhilLib.EmptyAccess

example : Box (fun _ _ : Unit => False) (fun _ => False) () :=
  (box_false_iff_vacant _ _).mpr (fun _ h => h)

example : ¬ Box (fun _ _ : Unit => True) (fun _ => False) () :=
  fun h => (box_false_iff_vacant _ _).mp h () trivial
```

The clients keep the world and proposition fixed and vary accessibility alone. They use the public theorem in both directions. Give real topics their own explanation under `docs/` and link it from the [model guide](Models.md).

## 2. Register the reading once

Create `catalog/topics/Logic.EmptyAccess.json`. The file name supplies the module name and the test path. Every theorem needs one interpretation, a limit and its own attribution. The first result in each reading is its permanent key. This example uses the existing theory identifier `frames`.

```json
{
  "metadata": {
    "kind": "infrastructure",
    "scope": "Detect empty accessibility rows by testing a contradiction.",
    "reviewQuestion": "Does the intended relation permit an empty row?",
    "guide": "ContributeTopic.md",
    "sources": []
  },
  "readings": [{
    "label": "An empty row",
    "topics": ["frames"],
    "interpretation": "The universal box clause holds vacuously at an empty row.",
    "limit": "A serial relation has a successor everywhere.",
    "results": [{"name": "PhilLib.EmptyAccess.box_false_iff_vacant", "origin": "local"}],
    "evidence": {
      "locator": "PhilLib.Logic.Basic, Box",
      "scope": "Apply necessity to a proposed successor. Conversely, eliminate a successor by vacancy.",
      "action": "retain"
    }
  }],
  "boundary": {
    "risk": "domain",
    "term": "PhilLib.EmptyAccess.VacantRow",
    "result": "PhilLib.EmptyAccess.box_false_iff_vacant",
    "assumption": "No frame condition enforces a successor.",
    "probe": "Compare empty and reflexive relations on one world."
  }
}
```

A topic file supplies the data used by the central checks. Leave the existing module, readings, checks, origins and semantic review files untouched for this route. The [theory register](../catalog/theories.json) holds shared identifiers. If a question has no fitting entry, first describe its scope, sources and rivals using the [registration instructions](../CONTRIBUTING.md#register-a-reading). Check for shared names in the [vocabulary](Vocabulary.md) before adding a new definition.

### Literature and interpretation

- Select `infrastructure`, `reconstruction` or `comparison`. The last two require source identifiers from the [bibliography data](../catalog/sources.json). Include every work used by the topic. Give the consulted edition and a precise locator. Describe a rival reading in the guide.
- Use `attested` for a directly supported result and `adapted` for a reconstruction. Include `source`, `locator`, `passage` and `scope` in the evidence. Paraphrase the passage and identify any additional assumptions. Separate groups if different results need different sources.
- Use `local` for a library deduction and `unresolved` for a historical attribution still to check. A purely internal group cites its definitions or proof dependencies in `locator`. For historical background only, supply `context` with `source` and `locator` plus a separate `passage` in the evidence. See the [selection example](../catalog/topics/Logic.SuccessorTests.json).
- Set `action` to `retain`, `qualify` or `correct`. Choose a semantic risk from `definition`, `strength`, `direction`, `levels`, `domain` and `rival`. Explain one change to the assumptions that a reviewer can actually test. Independent approval has its own [review process](ReviewGuide.md).

### Comparisons and countermodels

An ordinary biconditional as above does not register a comparison automatically. To compare theories across models, use a [comparison predicate](../PhilLib/Logic/Comparison.lean) and supply one entry per such conclusion in `comparisons`. Each entry gives `theorem`, `analysis`, `probes` and optionally `lemmas`. Use fully qualified names. Reusable concepts may also be grouped under `concepts` with a title, scope and list of terms.

- A proof premise or direct subtype carrier requires `test`. Describe what changes when the restriction is weakened.
- Otherwise provide `kind` (`definition`, `field` or `model`) and a reachable non-theorem `term`. Explain the hidden commitment.
- In the [client](../PhilLibTest/Logic/SuccessorTests.lean), place an explanatory line comment followed by `-- probe: unique_id` immediately above each linked `example`. A probe can serve several comparisons. Untagged examples also compile. A link confirms the example exists. Read the example to judge whether it isolates the assumption.

## 3. Verify the contribution

Run these commands at the root of the copy containing your contribution.

```sh
lake build
lake test
lake env lean scripts/Index.lean
node scripts/SyncCounts.mjs --write
node scripts/BuildDocs.mjs --check
node scripts/CheckCatalog.mjs
node scripts/CheckTopics.mjs
node scripts/CheckPaths.mjs --source
```

In the example copy, find `VacantRow` in the [API](API.md) and `box_false_iff_vacant` in the [theorem index](Theorems.md). Check the result in the [reading audit](Audit.md) and [attributions](Derivations.md). Inspect the changes to the numerical summaries. A missing import can fail during compilation or indexing. An unknown theory or missing interpretation fails during indexing. The [full checks](../CONTRIBUTING.md#verify-your-changes) also exercise the offline views and Lean snippets. To include new files in a [distribution preview](Reproduction.md), inspect each addition and update the sorted [proposal](../catalog/distribution.json) separately.
