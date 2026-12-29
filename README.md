# PhilLib

PhilLib is a Lean 4 library of machine-checked arguments, models, and counterexamples in analytic philosophy.

The library makes philosophical assumptions explicit so that competing theories can share definitions and be compared under the same conditions. For example, the [truth-tracking model](https://github.com/Flamel-NW/PhilLib/blob/develop/PhilLib/Epistemology/Tracking.lean) shows how a belief can be safe yet insensitive, and how the opposite can happen under the same method of observation.

## Explore the library

- [Development branch](https://github.com/Flamel-NW/PhilLib/tree/develop) — source code, setup instructions, and tests.
- [Theorem index](https://github.com/Flamel-NW/PhilLib/blob/develop/docs/Theorems.md) — signatures, proof links, and axiom dependencies.
- [Models and references](https://github.com/Flamel-NW/PhilLib/blob/develop/docs/Models.md) — philosophical background, modeling choices, and limitations.
- [Version 0.1.0](https://github.com/Flamel-NW/PhilLib/tree/0.1.0) — a snapshot with 16 modules and 104 named theorems.

## Quick start

With [Elan](https://github.com/leanprover/elan) installed, run these commands to build the development branch.

```sh
git clone --branch develop https://github.com/Flamel-NW/PhilLib.git
cd PhilLib
lake build
lake test
```

## License

[Apache License 2.0](LICENSE)
