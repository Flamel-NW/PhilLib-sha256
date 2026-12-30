# Reproducing the public sources

[Build and test](../README.md#build-and-test) · [Checks](../CONTRIBUTING.md#verify-your-changes) · [CI](../.github/workflows/lean.yml)

Use the toolchain, package metadata and verifier at the revision being tested.
The library depends only on Lean and Std. The documentation checks use Node.js
22 or later. The local archive fixtures require Python 3.10 or later.

## Public file boundary

The repository contains library sources, proofs, tests, usage guides, evidence
for readings, contribution requirements and files needed to reproduce those
results. Preserve citations, limiting assumptions and counterexamples.

Keep working notes, drafts and unpublished material under the ignored
`private/` directory. Never force-add that directory. Check the full diff,
including generated files, before adding a path to the sorted
[public inventory](../catalog/distribution.json).

Install the [local hooks](../.githooks/pre-commit) once in a fresh checkout.
If you already use custom hooks, integrate both checks into those hooks.

```sh
git config --local core.hooksPath .githooks
node scripts/CheckPrivacy.mjs --source
node scripts/CheckPrivacy.mjs --staged
node scripts/CheckPrivacy.mjs --history --all
```

The staged check reads the Git index. The [push check](../.githooks/pre-push)
inspects the proposed tips and their ancestors. The history check needs a
complete clone. Checks on a hosting service run after transfer. Use the local
checks before sharing changes. Review prose and generated data manually as
well. Pattern checks cannot recognize every sensitive statement.

## Clean build

Run from the project root with the pinned Lake binary on the executable path.
Use `./lake.ps1` on Windows when the local toolchain is installed.

```sh
lake env node scripts/Reproduce.mjs --preview
node scripts/CheckReceipt.mjs .lake/replication-<id>
```

Use the directory printed by the first command. The [snapshot code](../scripts/Snapshot.mjs)
checks the source list and writes a separate LF-normalized package. The runner
builds a clean copy, tests the proofs, replays the kernel, regenerates the views,
and compiles the README client and [Workshop](Workshop.md). The receipt binds
the files, checks and outputs to that source snapshot. Verification checks
consistency and does not authenticate authorship or independent replication.
The local and preview modes both exclude the ignored directory.

The optional archive tests run with `python3 -B scripts/TestArchive.py`.
The [archive utility](../scripts/Archive.py) accepts a verified preview directory
and supports `--check` to recheck an existing local ZIP.
