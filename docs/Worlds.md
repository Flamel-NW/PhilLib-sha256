# Worlds, domains and expressible tests

[Foundation imports](Imports.md) · [Semantic interfaces](Interfaces.md) · [Worked exercise](Workshop.md) · [Proof reuse](Reuse.md)

A model builder makes three independent choices. What counts as a world? Which individuals are available at it? What can a test distinguish? The following examples vary one choice at a time. Each code block works in a separate Lean file.

## 1. Take a domain as a world

An investigator is told whether a domain is inhabited. Take small types as worlds. The world carrier itself now lives in `Type 1`. Distinguish knowing that some object exists from knowing that there cannot be two. A singleton and a two-element type give different answers despite giving the same report.

```lean
import PhilLib.Logic.Basic

open PhilLib

example :
    let seen : Type → Prop := fun X => Nonempty X
    let R : Relation Type := fun X Y => seen X = seen Y
    Box R seen Unit ∧ ¬ Box R Subsingleton Unit := by
  intro seen R
  refine ⟨fun X e => (show seen Unit = seen X from e) ▸ (show seen Unit from ⟨()⟩), ?_⟩
  intro h
  have same : R Unit Bool := propext (iff_of_true ⟨()⟩ ⟨false⟩)
  exact Bool.false_ne_true ((h Bool same).elim false true)
```

The model treats the report as an equivalence relation on domains. A different epistemic theory may use a different accessibility relation, or the nonrelational [knowledge operator](../PhilLib/Epistemology/Knowledge.lean). The change of universe does not impose factivity, introspection or an identification of isomorphic domains.

## 2. Track one proposition along a path

A path is a finite sequence of edges. Zero steps are allowed. If the local truth of a proposition guarantees its truth at every immediate successor, the proposition travels forward along any such path. The backwards rule uses a different premise.

```lean
import PhilLib.Logic.Frames

open PhilLib
universe u

example {W : Type u} {R : Relation W} {x y z : W} {p : Intension W}
    (xy : Frame.Reach R x y) (yz : Frame.Reach R y z)
    (back : ∀ a b, R a b → p b → p a) (hz : p z) : p x :=
  (xy.trans yz).reflect back hz
```

The [quantifier proofs](../PhilLib/Logic/Quantified.lean) use `propagate` and `reflect` for the existence of one individual. The [ontological argument](../PhilLib/Religion/Ontological.lean) instead takes a proposition stable throughout the frame. Stability at a single point is insufficient to iterate that inference. The converse in `Frame.Reach.iff_invariants` tests the entire set of points reachable from the origin. A particular language may lack such a predicate. Do not infer a direct edge from a path or a causal interaction from the zero-step case.

## 3. Separate world size from domain size

The outer type supplies transworld individuals. A predicate `E w d` selects the local individuals over which quantification ranges. Worlds and individuals may live in different universes. On a one-way edge a local domain can grow without shrinking, or shrink without growing.

```lean
import PhilLib.Logic.Quantified

open PhilLib PhilLib.Quantified
universe u v

example {W : Type u} (D : Type v) (R : Relation W)
    (back : ∀ x y, R x y → Frame.Reach R y x) :
    Comparison.Equivalent (Barcan (D := D) R) (ConverseBarcan R) :=
  (equivalence_iff_return_if_inhabited R).mpr (fun _ => back)
```

Return paths suffice even when the outer domain is empty. A converse needs an individual to witness the change. With no outer objects both schemata hold on any frame. A single empty **local** domain has no such effect in general. The [boundary tests](../PhilLibTest/WorldBoundaries.lean) keep the same one-way frame and vary only the outer type.

## 4. Limit what a consequent can say

In the [selection semantics](../PhilLib/Logic/Counterfactual.lean), full conditional excluded middle (CEM) quantifies over all predicates. `CEMFor test` considers only consequents indexed by the client. The negation in the second disjunct is interpreted semantically. A separate index for the complement is unnecessary.

```lean
import PhilLib.Logic.Counterfactual

open PhilLib PhilLib.Counterfactual

example :
    let test : Unit → Intension Bool := fun _ b => b = true
    ∀ s w p, CEMFor test s w p → CEM s w p := by
  intro test
  apply (cemFor_recovery_iff test).mpr
  intro x y same
  have agree : (x = true) ↔ (y = true) := Iff.of_eq (congrFun same ())
  cases x <;> cases y <;> simp_all
```

One positive test separates the two worlds. The [workshop](../examples/Workshop/Workshop/Vocabulary.lean) instead takes a predicate of admissibility and uses its subtype as the index. In its three-world example, both closest alternatives pass the same nonconstant test and full CEM fails.

The two directions of `cemFor_recovery_iff` have different requirements. **Necessity of separation** uses a selector that can return any chosen pair. If only single-valued selectors are allowed, even the empty test family suffices. **Sufficiency** holds without that freedom. Both allow an empty selection. Use `cem_iff_unique` only after establishing existence. These results describe the stated test semantics. They do not claim a historical author endorsed a given choice of vocabulary.

## 5. Check which pairs really are admissible

At a fixed world and antecedent the [equivalence](Finder.html#PhilLib.Counterfactual.cemFor_equivalent) and [strict implication](Finder.html#PhilLib.Counterfactual.cemFor_strict) hold on **arbitrary selectors**, depending on whether the profiles distinguish worlds. An indistinguishable pair refutes the converse by being selected together. A singleton gives a model of the stronger principle. In both constructions a selected world could falsify the antecedent.

Impose **success**, so every selected world satisfies the antecedent. The exact criterion for that fixed antecedent becomes separation of its satisfying worlds. The necessity proof uses a selector intersecting the chosen pair with each input proposition. A singleton antecedent needs no distinguishing tests. For an impossible antecedent every successful selector returns the empty set, so CEM holds and exact uniqueness fails.

```lean
import PhilLib.Logic.Counterfactual

open PhilLib PhilLib.Counterfactual
universe u v

example {W : Type u} {I : Type v} (test : I → Intension W) (w x : W)
    (s : Selection W) (success : ∀ u q z, s u q z → q z) :
    CEMFor test s w (fun z => z = x) → CEM s w (fun z => z = x) :=
  (cemFor_success_iff test w _).mpr (fun _ _ a b _ => a.trans b.symm) s success
```

The implication from full to restricted CEM uses instantiation alone. The converse from agreement on the selected set to a disjunction in `cemFor_iff` uses classical reasoning. With a singleton selection and an arbitrary proposition as a constant test, producing that disjunction already requires excluded middle for the proposition.

## Compatibility with small models

The generalization affects 109 declarations in eight modules. The old module paths and binder order remain available. For the familiar `W : Type` usage Lean can infer the former specialization. If a higher-order expression needs an explicit choice, write `@PhilLib.Box.{0}`. The quantified API takes the world level first and the individual level second, as in `PhilLib.Quantified.Domain.{0, 1} Bool Type`. Rebuild compiled dependents after changing versions. Metaprograms that inspect universe parameter lists or compare printed types must accommodate the new signatures.

[Basic](../PhilLib/Logic/Basic.lean), [Frames](../PhilLib/Logic/Frames.lean), [Knowledge](../PhilLib/Epistemology/Knowledge.lean), [KnowledgeBelief](../PhilLib/Epistemology/KnowledgeBelief.lean), [Counterfactual](../PhilLib/Logic/Counterfactual.lean), the selection part of [SelectionMaps](../PhilLib/Logic/SelectionMaps.lean), [Quantified](../PhilLib/Logic/Quantified.lean) and [Ontological](../PhilLib/Religion/Ontological.lean) are the scope of this change. Other modules can still constrain a world or individual to `Type`.

All [historical world signatures](../catalog/worlds-0.json) are checked against the compiled API. Overlapping entries must match the two earlier contracts. The [client check](../scripts/CheckUniverses.mjs) also elaborates each prior type in isolation from other topic imports, followed by 133 larger or mixed-level specializations. See the [foundation client](../PhilLibTest/UniverseClient.lean) for examples involving omitted alternatives and empty frames.
