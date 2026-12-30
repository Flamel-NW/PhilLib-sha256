# A first PhilLib project

This is an independent Lake package. Its only dependency is the adjacent source tree two directories up. It does not import the PhilLib test library. From this directory, use the same Lean toolchain as [the library](../../lean-toolchain).

```sh
lake update
lake build
lake env lean Workshop/Selection.lean
```

To move it elsewhere, copy this directory without the build cache, edit `path` in [lakefile.toml](lakefile.toml) to point to PhilLib and rerun the first two commands. The [local installation guide](../../README.md#use-phillib-in-another-project) gives an example with adjacent projects.

| Your task | Start here | A question to try before reading the proof |
| --- | --- | --- |
| Teach an argument | [Selection](Workshop/Selection.lean) | Which assumption provides an actual closest world? Does it also prohibit ties? |
| Contribute a rival reading | [Vocabulary](Workshop/Vocabulary.lean) | Can a nonconstant observation conceal two tied alternatives? |
| Use a proof across fields | [Knowledge](Workshop/Knowledge.lean) | What changes when only the relevant alternatives change? |
| Check a representation | [Schedule](Workshop/Schedule.lean) | Does seeing every date and every event imply that every pair occurs? |

The [walkthrough](../../docs/Workshop.md) explains the formalization choices and the checks expected for a contribution. The examples are internal integration tests. They carry no independent review status.
