# Reference, meaning and projection

[Models](Models.md) · [Audit register](Audit.md) · [Regression examples](../PhilLibTest/LangRelations.lean)

The two fragments address different questions. The reference fragment compares what an expression contributes, how its referent varies, and what fixes a name's use. The projection fragment asks when a compound containing a presupposition trigger has a truth value. Both reuse [descriptions](../PhilLib/Language/Descriptions.lean). The reference fragment assumes a unique bearer in every circumstance. The projection fragment allows uniqueness to fail.

## Context and circumstance

[Character.lean](../PhilLib/Language/Character.lean) follows the distinctions in [Indexicals](https://plato.stanford.edu/entries/indexicals/), §§3.4–3.5 and §§3.7–3.8. For terms, a context selects a contribution, which is then evaluated at a circumstance. For sentences the model keeps only truth conditions. This lets the term comparison retain the difference between an object and a description even when no change of circumstance can separate their denotations.

| Test | What may change | What must stay fixed |
| --- | --- | --- |
| `Constant` | Use context | Contribution or sentence intension |
| `RigidAtUse` | Circumstance of evaluation | Referent at a fixed context |
| `Direct` | Object selected by the context | Each contribution has the object form |

A speaker indexical can supply different agents as contexts change while remaining rigid at each context. Conversely, the same description can pick a different bearer at each world. These two distinctions account for the separating cases in `rigidity_constant_independent`. A constant object and a mixed character supply the joint and negative cases. The mixed character is a mathematical witness in the full space of term characters. The model makes no lexical claim that a single natural-language expression switches contribution type this way.

Object contribution implies rigidity. A description that uniquely identifies the very same object at every circumstance witnesses failure of the converse. Even perfect agreement of denotation tables cannot recover which constructor supplied the contribution. The model assumes this structured distinction. Collapsing contributions to functions from worlds to objects would identify the copies. For descriptions alone, `descriptive_scope` recovers rigidity from agreement of de re and de dicto tests against **all** world-indexed properties.

For a sentence `s`, `AtUse actual s` checks the entries `s c (actual c)`. `Everywhere s` checks every entry. For a concrete countermodel, take two contexts with actual worlds of the same labels. Let a sentence say that the world is 1. Compare it with its actuality claim by a biconditional.

| Biconditional | World 0 | World 1 |
| --- | --- | --- |
| Context 0 | True | False |
| Context 1 | False | True |

The diagonal is true. The off-diagonal entries falsify necessity. The general result `actuality_agreement` holds for any choice of context and circumstance types. This is the context-truth component of the Kaplanian example. The full logic would require an interpretation of syntax, time, location, proper contexts and quantification over structures.

The library adds a converse test. On context-independent sentence intensions, coverage of every circumstance by some context suffices for agreement of the two tests. If a context exists, coverage is necessary for the converse to hold for every such intension. The proof uses membership in the image of `actual` as a proposition. With no contexts both tests pass vacuously.

## Naming and borrowing

[Transmission.lean](../PhilLib/Language/Transmission.lean) draws on [Reference](https://plato.stanford.edu/entries/reference/), §§2.1–2.2. A dubbing associates a use with an object. A directed edge proposes that the borrower inherits the lender's reference. The use of a familiar name for a newly christened object can enter as a new dubbing without a borrowing edge. Deciding whether an intention, contact or practice warrants an edge remains outside the model.

The assignment under test maps each use to an object. The historical test `Local` checks the dubbings and individual borrowing edges. `Inherits` checks all finite chains from a dubbing. The descriptive test `Identifies` instead requires each speaker's associated condition to pick out the assigned object uniquely.

* Local compliance always propagates along a chain. A disconnected edge between uses with no origins can escape the chain test.
* If each use has an origin, the local and chain tests agree. A total assignment then exists precisely when converging origins agree. If it exists, it is unique. The existence proof chooses an origin for each use. Cycles are permitted and cannot by themselves supply an origin.
* If each inherited object uniquely satisfies its use's description, the two procedures agree on assignments. In `mistaken_borrower`, a second speaker's condition picks the other object. Separate assignments pass the two tests, but no assignment passes both. The error case is a constructed illustration. The regression examples also test a description satisfied by both candidates.

`tracking_independent` puts the historical and direct-reference questions on a shared carrier of term characters. It evaluates each contribution at the circumstance of use before checking the borrowing history. Object contributions and rigid descriptions can each get a given relay right or wrong. The result concerns compliance with a stipulated history, leaving reference change and competing accounts of communication open.

## Twin Earth

For the separate epistemic question of access to an environmental implication, see [the McKinsey argument](EpistemologyP2.md#does-knowing-my-thought-reveal-my-environment).

[Externalism.lean](../PhilLib/Language/Externalism.lean) reconstructs Hilary Putnam's [Meaning and Reference](https://home.sandiego.edu/~baber/analytic/Putnam1973.pdf), *The Journal of Philosophy* 70 (1973), pp. 700–702. The two assumptions appear on p. 700. The imagined duplicates and their uses of “water” supply the crucial contrast on pp. 701–702.

A profile compares uses via a narrow psychological state, a lexical meaning and an extension. Equalities in these three types specify the identity criteria. `Internal` reads Putnam's first assumption as determination of meaning by narrow state. `Fixes` models the second as determination of extension by meaning **across the compared uses**. `Twins` records a pair with the same narrow state and different extensions. These are independently variable premises.

| Meaning across two narrow duplicates | Extension | Premise that fails |
| --- | --- | --- |
| Same | Same | `Twins` |
| Same | Different | `Fixes` |
| Different | Different | `Internal` |

Each row realizes the other two commitments. Together both determination principles force equal extension at equal state by transitivity. The three-way conflict and the binary conflict under `Fixes` record the witnesses explicitly. The table is a formal test of minimality. The imagined chemistry and the judgment about actual reference are inputs.

Two limits matter for reading an externalist conclusion.

1. Different meanings can share an extension. Even assuming `Fixes`, variation in meaning fails to imply variation in extension. Adding determination in the other direction recovers equivalence. A particular environmental code must differ in a pair with different meanings only under an appropriate assumption, such as joint determination by state and that code. This leaves the causal source of the difference unsettled.
2. An intension may yield different extensions at different worlds. The `lexical` construction compares singular-term contributions and actual denotations. Fixed-context rigidity suffices to recover `Fixes` in this construction, so direct contribution also suffices. The same varying description at two contexts supplies a counterexample without the bridge. This example concerns singular terms. It does not analyze the microstructure or extension of a natural kind.

## Presupposition and conjunction

[Projection.lean](../PhilLib/Language/Projection.lean) uses the consistent partial propositions of the description library. The comparison follows [Presupposition](https://plato.stanford.edu/entries/presupposition/), §2, definitions 3–4 and §4.2, definitions 8–10. There are three possible support patterns, true, false and a gap. All three conjunctions are true precisely when both inputs are true. Their decisive differences concern falsity.

| Inputs | Weak Kleene | Middle Kleene / Peters | Strong Kleene |
| --- | --- | --- | --- |
| False, gap | Gap | False | False |
| Gap, false | Gap | Gap | False |
| True, gap | Gap | Gap | Gap |
| Gap, gap | Gap | Gap | Gap |

Weak definedness strictly entails middle definedness, which strictly entails strong definedness. Testing both orders of middle conjunction and requiring **both** to pass recovers weak definedness. Allowing **either** to pass recovers strong definedness. Thus the extreme tests agree precisely on inputs where order does not matter for the middle test. The independence theorem gives four possible patterns of passing the two ordered tests. The library's existing support-pair evaluator computes the strong conjunction after forgetting the proof of consistency.

Consider a total assertion that exactly one object satisfies F and a partial claim that the F is G. In the middle reading, putting the assertion first licenses the conjunction even when uniqueness fails. Reversing the order requires uniqueness outright. More generally, a preceding assertion P changes the requirement to “if P then exactly one F exists.” The derivation uses classical exhaustiveness for P.

## Nested triggers and substitution

[ProjectionSyntax.lean](../PhilLib/Language/ProjectionSyntax.lean) makes the local-context calculation recursive. Atoms require definedness everywhere in the current set of worlds. Negation keeps that set intact. Conjunction tests its left part there and its right part at the worlds positively supporting the left. By induction this licenses a formula precisely when the formula has a defined middle value at every initial world. An empty context licenses everything. Accommodation, quantification and discourse referents are outside the fragment.

The positive update of a conjunction is independent of order. Its licensing can still depend on order. `license_asymmetry` uses two worlds, one object, and an F satisfied at just one world. Positive updates are defined as set operations even for unlicensed inputs, so inspecting the retained worlds alone would miss the failure.

For the substitutional question see [Compositionality](https://plato.stanford.edu/entries/compositionality/), §1.3.1. A frame can contain ordinary atoms and any number of marked holes. At a fixed valuation two formulas are interchangeable for all positive frame tests exactly when their full partial values agree. The bare hole reads positive support and its negation reads negative support. The converse follows from simultaneous substitution. A false formula and a gap have the same positive support, yet their negations differ. This test uses one freely composable syntactic category and all such frames. It gives no general criterion of synonymy for natural languages.
