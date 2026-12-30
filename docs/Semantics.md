# From statements to theories

[Concepts](Concepts.md) · [Theory register](Theories.md) · [Scope audit](Audit.md) · [Comparison guide](Interactions.md)

The common interface is parameterized by a type of sentences S, a type of models M and a satisfaction relation `M → S → Prop`. A model may include a world, a valuation, or a restriction such as reflexivity. Two developments can share consequence rules without identifying their propositions or ontologies.

For partial or many-to-one representations, see [comparing different model classes](Alignment.md). The [question matrices](Matrix.md) exercise the resulting comparisons on particular carriers.

## Choose which claim to formalize

| Intended claim | Interface | Evidence needed |
| --- | --- | --- |
| Every bearer of P has Q | `Comparison.Implies P Q` | Pointwise implication on a common type |
| Every model of Γ satisfies p | `Semantics.Consequence sat Γ p` | Satisfaction of the conclusion in every premise model |
| Γ derives p | `Semantics.Calculus S` applied to Γ and p | A derivation in the named system |
| Two theories entail one another | `Semantics.mutual_iff` | Equality of model classes on the same semantics |
| An interpretation preserves consequences | `Translation.preserve` | A truth law and satisfaction of source axioms by reducts |
| A language extension is conservative | `Translation.Conservative` | Preservation and reflection for every old sentence |
| A language extension is proof conservative | `Translation.ProofConservative` | An equivalence of derivations, or the requisite soundness and completeness results |

[Semantics.lean](../PhilLib/Foundations/Semantics.lean) also contains premise introduction, weakening, cut, vacuity and the countermodel test. Monotonicity follows from this definition of consequence. A nonmonotonic relation should be defined and justified separately. `Extends d e` orders judgments by inclusion from d into e.

```lean
import PhilLib.Foundations

open PhilLib.Semantics

example {S M : Type} {sat : Satisfaction S M} {d : Calculus S}
    {Γ : Theory S} {p : S} (h : Sound sat d) (c : Countermodel sat Γ p) :
    ¬ d Γ p := h.refute c
```

## Changing languages

[Translation.lean](../PhilLib/Foundations/Translation.lean) uses the satisfaction condition of [Goguen and Burstall, Definition 1, pp. 101–102](https://courses.grainger.illinois.edu/cs522/sp2016/InstitutionsAbstractModelTheory.pdf#page=7) for a pair of languages. Sentences travel forward and models travel backward. PhilLib takes a single translation as data and does not implement the entire categorical framework.

For every target model n and source sentence a, evaluating the translation of a at n agrees with evaluating a at the reduct of n. A target theory Δ may have additional premises. Check that its models reduce to models of Γ. This gives preservation and relative satisfiability. To recover countermodels it is enough that each Γ-model can be expanded to a Δ-model. A surjective reduct suffices for the direct image of Γ. It can be insufficient after adding further target axioms.

The [client tests](../PhilLibTest/Semantics.lean) also give a conservative translation whose reduct misses a source model. The two source models agree on every sentence. This separates model expansion from preservation and reflection of observable consequences.

## Modal language

[ModalTranslation.lean](../PhilLib/Logic/ModalTranslation.lean) reuses the [deep modal syntax](../PhilLib/Logic/ProofSystem.lean). `localTruth` tests the formula at one designated point and `global` throughout the model. Necessitation can fail for a local assumption. If an atom is true only at one of two universally accessible worlds, it can hold locally while its box fails. The existing Hilbert rules are sound when all extra axioms are required globally. See [Modal Logic §2](https://plato.stanford.edu/entries/logic-modal/) for the role of theoremhood in necessitation.

Simultaneous substitution commutes with evaluation. A fresh letter admits every old valuation as a reduct. By contrast, replacing two distinct atoms by one letter forces agreement and creates a new valid implication on every inhabited carrier. A separate model map with atomic agreement and both edge conditions preserves local truth, as in [Blackburn, de Rijke and Venema, Proposition 2.14](https://www.cambridge.org/core/books/modal-logic/F7CDB0A265026BF05EAD1091A47FCF5B). Surjectivity suffices for the global corollary.

```lean
import PhilLib.Logic.ModalTranslation

open PhilLib PhilLib.Semantics

example (Γ : Theory (Modal.Formula Bool)) :
    (Modal.fresh Bool Nat).Conservative Γ ((Modal.fresh Bool Nat).image Γ) :=
  Modal.fresh_conservative Nat Γ
```

## Quantified descriptions

[DescriptionSyntax.lean](../PhilLib/Language/DescriptionSyntax.lean) adds a monadic first-order language with equality, conjunction, negation and existential binding. A binder adds one variable at `none` and keeps the earlier ones at `some`. A closed formula has no free variable even when its domain is empty.

[Russell, On Denoting, pp. 481–482 and 490](https://doi.org/10.1093/mind/XIV.4.479) motivates the following readings. The displayed object-language paraphrase uses a negated existential for uniqueness.

- Positive predication asserts ∃x (Fx ∧ ¬∃y (Fy ∧ y ≠ x) ∧ Gx).
- Narrow negation replaces Gx by ¬Gx inside the description.
- Wide negation negates the whole positive sentence.

The two predications recover the [existing shallow analysis](../PhilLib/Language/Reference.lean) under every interpretation. The negated readings agree exactly for a unique bearer. [Strictness](Graph.html#PhilLib.Language.Monadic.narrow_strict) uses two predicate letters and a nonempty domain, since the narrow reading requires a witness. An empty domain still allows wide negation. A separate [partial semantics](../PhilLib/Language/Descriptions.lean) represents the absence of a verdict.

```lean
import PhilLib.Language.DescriptionSyntax

open PhilLib.Language PhilLib.Language.Monadic

example (I : Bool → Nat → Prop) :
    holds Nat I (description true false false) ↔ The (I true) (I false) :=
  positive_iff true false I
```

These results concern a small fragment. They do not imply completeness of first-order logic or a theory of conversational reference.
