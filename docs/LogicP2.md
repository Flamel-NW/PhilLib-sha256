# Which assumptions change an inference?

[Logic tests](../PhilLibTest/LogicP2.lean) · [Semantic consequence](Semantics.md) · [Theory register](Theories.md) · [Audit](Audit.md)

A formula can be true at one world, valid for all valuations on one frame, or derivable in a chosen calculus. The comparisons below specify which question is being asked. Each has its own counterexamples.

## What can be proved in a modal calculus?

[ModalSystems](../PhilLib/Logic/ModalSystems.lean) instantiates the [existing Hilbert system](../PhilLib/Logic/ProofSystem.lean) with extra axiom schemata. Each schema admits arbitrary modal formulas, including formulas containing boxes. There is at least one propositional letter in the frame and separation results.

| Schema | Formula | Accessibility condition |
| --- | --- | --- |
| D | □p → ◇p | Serial |
| T | □p → p | Reflexive |
| B | p → □◇p | Symmetric |
| 4 | □p → □□p | Transitive |
| 5 | ◇p → □◇p | Right Euclidean |

See [Modal Logic, §§7–8](https://plato.stanford.edu/entries/logic-modal/). The abbreviation for possibility is ¬□¬. In `atom_correspondence`, varying the truth set of one letter suffices to recover the entire structural condition. In `instance_sound`, the condition validates every instance. Applying soundness to proofs and testing the axioms in the reverse direction yields `validates_iff`. Completeness would additionally have to establish derivability of every formula valid across the whole frame class.

As predicates on formulas, the theorem sets satisfy **K ⊊ KD ⊊ KT ⊊ S4 ⊊ S5**. The arrow from KD to KT uses T twice. If □p and □¬p were both theorems, the two T instances would deliver p and ¬p. The actual proof of D reasons with these formulas inside the Hilbert calculus. Dead ends, a biased serial relation, a reflexive path missing its transitive shortcut and a non-symmetric preorder witness the four strict inclusions.

KD45 uses D, 4 and 5. S5 here uses T, 4 and 5. KD45 sits strictly inside S5. S4 and KD45 are independent as predicates on formulas. T separates S4 from KD45 and 5 separates KD45 from S4. Both prove p → p and neither proves falsity. At the level of frames the inclusion direction reverses, as shown in [KnowledgeBelief](../PhilLib/Epistemology/KnowledgeBelief.lean).

```lean
import PhilLib.Logic.ModalSystems

open PhilLib.Modal PhilLib.Comparison

example : Strict (derives (A := Unit) .kd) (derives .s5) :=
  ((kd_kt ()).trans (kt_s4 ())).trans (s4_s5 ())

example : Independent (derives (A := Unit) .s4) (derives .kd45) :=
  systems_independent ()
```

## When can information growth defeat a classical law?

[Intuitionistic](../PhilLib/Logic/Intuitionistic.lean) starts with persistent atomic information on a preorder. Forcing an implication at a stage requires its conclusion whenever its premise is forced at that or a later stage. Hence ¬p excludes p at **every** continuation. In the classical metalanguage, ¬¬p holds exactly when every continuation has a further extension forcing p. See [Intuitionistic Logic, §§5.1 and 6.1](https://plato.stanford.edu/entries/logic-intuitionistic/).

| Principle required for all formulas and valuations | Exact condition on the preorder |
| --- | --- |
| Excluded middle, equivalently double-negation elimination | Every edge is reversible |
| Gödel–Dummett prelinearity, (p → q) ∨ (q → p) | Every two successors of a common stage are comparable |
| Jankov weak excluded middle, ¬p ∨ ¬¬p | Every two successors of a common stage have a common extension |

The conditions concern pairs with a common predecessor. Distinct components may be unrelated. A principal upset makes an atom true precisely from a chosen stage onward. These valuations supply the converse arguments. Four finite examples use the same carrier.

| Preorder | Excluded middle | Prelinearity | Weak excluded middle |
| --- | --- | --- | --- |
| Equality | yes | yes | yes |
| Chain with proper growth | no | yes | yes |
| Diamond with two incomparable middle points | no | no | yes |
| Fork with unreconciled alternatives | no | no | no |

For example, put p on the upward cone of one branch of the fork. At the root there is an extension forcing p, so ¬p fails. A different branch never reaches p, so ¬¬p also fails. A diamond restores the common extension. This comparison concerns the validity of schemata on frames. It does not supply complete calculi for intermediate logics.

## How does forcing translate into S4?

[Goedel](../PhilLib/Logic/Goedel.lean) uses the translation clauses in [Schurz (2021), §3.2, equation (12)](https://doi.org/10.1007/s11229-021-03367-2). Box atoms and translated implications. Leave conjunction and disjunction local. Negation is an implication to falsity. For every modal valuation on an S4 frame, boxing the letters gives a persistent valuation. Each translated formula has the same truth value at a stage as the original under that persistent valuation. The chain example `material_fails` shows why boxing the atoms alone is insufficient.

Every persistent valuation is recovered by boxing its own atoms. This supplies the model expansion needed by [Translation.conservative_image](../PhilLib/Foundations/Translation.lean). The result covers any set of premises at the same designated world. It proves a semantic correspondence for each fixed frame. The proof does not use a proof-theoretic embedding.

```lean
import PhilLib.Logic.Goedel

open PhilLib PhilLib.IPC PhilLib.Semantics

example {W : Type} (s : Base W) (Γ : Theory (Formula Bool)) (p : Formula Bool) :
    Consequence (pointed s) Γ p ↔
      Consequence (modalPointed s) ((embedding s).image Γ) (goedel p) :=
  goedel_conservative s Γ p
```

Three further results compare validity on the same underlying relation. Weak excluded middle corresponds to modal convergence ◇□p → □◇p. Prelinearity corresponds to the requirement that whenever both p and q are possible, one can be realized with the other still possible. Excluded middle corresponds to S5. The modal tests allow arbitrary valuations. These statements compare frame classes, so they do not identify the truth of two particular formulas at a chosen world.

## Can a substitution capture a variable?

[FirstOrder](../PhilLib/Logic/FirstOrder.lean) models symbols of any finite arity, including constants, and identity. Compare [Classical Logic, §§2 and 4](https://plato.stanford.edu/entries/logic-classical/). Quantification extends the variable type by a fresh slot. Substitution fixes that slot and shifts all old variables in the replacement terms. In the [client tests](../PhilLibTest/LogicP2.lean) substituting a free variable for y in ∃x (x ≠ y) preserves truth on two objects. Capturing the replacement would give the false ∃x (x ≠ x). The semantic substitution theorem works even under nested binders and on restricted ranges.

`FO.eval` ranges over the whole carrier. Use a nonempty carrier for the standard convention. Empty domains remain available to signatures that admit a model there. A constant already precludes such a model. The [language bridge](../PhilLib/Language/FirstOrderBridge.lean) adds binary relations to the monadic fragment and preserves the [Russellian analysis](../PhilLib/Language/DescriptionSyntax.lean). Every old interpretation expands by assigning empty binary relations. Consequently the direct image has exactly the old consequences in the original vocabulary.

The new language separates ∃y ∀x Rxy from ∀x ∃y Rxy. A uniform witness works for each x. For the converse take the diagonal on two objects. Each x has itself as witness and no y is shared by both.

## Which terms can instantiate a universal?

[Free](../PhilLib/Logic/Free.lean) separates the outer values of total terms from the inner range E of the quantifiers. A name counts as empty here when its outer value lies outside E. Compare [Free Logic, §§2.1, 2.3 and 2.5](https://plato.stanford.edu/entries/logic-free/). The signed evaluation uses the support pairs from [ManyValued](../PhilLib/Logic/ManyValued.lean).

| Atomic policy | Verdict on t = t for an empty name | Ordinary predicates with an empty argument |
| --- | --- | --- |
| Positive | true | Use the outer interpretation |
| Strict negative | false | false |
| Neutral, strong Kleene | gap | gap |

All three agree on all formulas if E is full. No evaluation yields a glut. The strong neutral treatment adapts Definition 19 to object assignments, conjunction and existential quantification. There is no primitive existence predicate or partial function interpretation.

In the **positive** reading, a fixed term t licenses every instance of universal instantiation exactly when its value belongs to E. Existential generalization has the same condition. For an empty name, every inner x differs from t but t does not differ from itself. Conversely t = t holds, yet no inner x equals t. These two matrices supply the necessity direction. A single application of either inference can succeed accidentally.
