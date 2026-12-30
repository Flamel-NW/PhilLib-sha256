# Individuals, worlds, kinds and laws

[Earlier metaphysical comparisons](MetaphysP2.md) · [Regression examples](../PhilLibTest/MetaphysicsCompletion.lean) · [Theory register](Theories.md)

This guide follows nine questions through seven modules. A common distinction runs through the first four modules. An individual can be represented in a model, located at an index, and admitted to the quantifier at an index. These three roles need separate conditions. The remaining modules compare ways to classify particulars, reidentify their bearers and distinguish laws from accidental generalizations.

## Actualism and possibilism

[Actualism](../PhilLib/Metaphysics/Actualism.lean) compares quantifier policies. Let E(w,x) record where an individual occurs and Q(w,x) record where a quantifier ranges over it. The [possibilism–actualism debate, §§2.1–2.2 and 4.1.1](https://plato.stanford.edu/entries/possibilism-actualism/) motivates separating occurrence from quantificational commitment. We assume two bounds.

- Each local occupant counts. E(w,x) implies Q(w,x).
- Each counted individual occurs somewhere. Q(w,x) implies ∃v E(v,x).

An unused label outside every E is therefore outside every Q. This avoids making an existential commitment from the size of a Lean type. The stock can contain such labels, unlike a presentation in which the outer domain is exactly the union of the local domains.

| Test at a selected world a | Requirement |
| --- | --- |
| `ActualistAt a` | Every counted individual occurs at a |
| `PossibilistAt a` | At least one counted individual is absent at a |
| `BroadAt a` | Every individual that occurs anywhere counts at a |

Local quantification makes universal tests using Q and E agree for every predicate. To see why agreement suffices, use E itself as the predicate. The comprehensive policy conflicts with the local one when a possible individual is absent at the chosen world. If every possible individual already occurs there, both policies can agree. With two absent individuals a weaker policy can admit just one. This last policy supplies a logical boundary case in `broad_strict`.

Across all worlds, the comprehensive quantifier has invariant range. Conversely, constancy lets each possible individual count at every world by the first bound. With universal accessibility the [Barcan test](../PhilLib/Logic/Quantified.lean) detects just this condition. Here Barcan is applied to Q. E can vary even when Q is constant. Replacing universal accessibility by a relation with disconnected components can leave cross-component variation undetected.

These are models of quantification. They do not establish that ontology can be read directly from the metalanguage, that a particular formal semantics is the only actualist option, or that possibilism requires necessitism.

## Presentism, eternalism and a growing block

[TemporalOntology](../PhilLib/Metaphysics/TemporalOntology.lean) reads the index as a date. The distinction between temporal location and membership in an unrestricted inventory comes from [Time, §6](https://plato.stanford.edu/entries/time/). The model covers temporal individuals only. In a two-date history let a be located only at the first date and b only at the second.

| Inventory policy | At the first date | At the second date |
| --- | --- | --- |
| Presentism | a | b |
| Growing block | a | a, b |
| Eternalism | a, b | a, b |

The three policies conflict pairwise on this fixed history. Each has a model. Temporal location is unchanged in all three. Without turnover the same quantifier ranges can meet all three descriptions. The growing inventory is the least one containing all local occupants and never losing them along a transitive chronology.

Consider the second date. “There was someone who was a” can be evaluated by choosing the past date and then a witness located there. The reading “Someone in the current inventory was a” requires a witness in Q at the second date. The past claim passes in all three examples. Only the growing and eternalist inventories supply the second witness.

More generally, `scope_iff` shows that moving the existential outside a tense operator works for every predicate just when all occupants of the dates seen by the operator count now. A growing block licenses the exchange for past tense. A local inventory does so precisely when every past occupant persists. Exchange in both directions of time characterizes eternalism on a chronology where any two dates are comparable. Without comparability, a date on a different branch might be invisible to both tests. No inference about tense truthmakers or the passage of time follows.

## Modal realism and concrete worlds

[Worlds](../PhilLib/Metaphysics/Worlds.lean) reconstructs the structural part of Lewisian concretism as presented in [Possible Worlds, §§2.1.1–2.1.2](https://plato.stanford.edu/entries/possible-worlds/). Each world is identified by its represented inhabitants. In this reading, membership stands for parthood in a world. Every world has inhabitants and each individual represented in the atlas has a home. The model leaves out any fusions that would span worlds.

- Connectedness requires a primitive spatiotemporal tie between every pair of inhabitants of a world.
- Maximality requires that every individual tied to an inhabitant be in that world.

If two worlds share x, any other inhabitant of the first is tied to x. Maximality puts that inhabitant into the second world too. The reverse inclusion follows by the same argument. Extensionality identifies the worlds. Thus `worldbound` derives uniqueness of home. The tie is an equivalence relation on the selected stock, and the two structural tests together amount to worldbound membership with the tie exactly tracking co-membership.

The actuality of x for a speaker s is sharing a world with s. Once the speaker's world is given, this test recovers membership in that world. A different speaker can therefore give a different extension to “actual.” If the quantifier includes all inhabitants of all worlds, a second inhabited world always gives a nonlocal witness.

The relation of accessibility between worlds is an additional parameter in `access_independent`. The four combinations of S5 validity and the concrete structural requirements are obtained by varying accessibility and ties separately. Lewis's further proposal to reduce modality to quantification over worlds supplies additional commitments. Our comparison leaves that proposal open.

## Counterparts and identity across worlds

[Counterpart](../PhilLib/Metaphysics/Counterpart.lean) uses [Lewis (1968), pp. 114–118](https://andrewmbailey.com/dkl/Counterpart_Quantified.pdf). The notation C(x,y) says that y represents x, reversing the argument order of Lewis's C. The atlas supplies world membership and coverage. `Lawful` adds the worldbound condition, self-counterparthood and the condition that no distinct occupant of the same world represents x. These are the structural constraints used here from P2 and P5–P6. An ordering of similarities is left open.

For one subject x and a test P(w,y), define the two readings below. The clauses adapt T2i and T2j to one free variable. World-indexed tests are allowed. For an ordinary global predicate on individuals the world argument can be ignored.

- `Could` requires some w containing some y with C(x,y) and P(w,y).
- `Must` requires P(w,y) for each y in each w with C(x,y). A world with no eligible y adds no requirement.

Choosing equality for C implements an existence-conditioned identity policy. The comparison fixes the same atlas on both sides. The unrestricted test vocabulary includes tests of a particular candidate or world. Inclusion of candidate sets is exactly preservation of every possibility. It reverses the inclusion of necessities. A representative in another world makes both implications strict for a worldbound subject. A general [transworld identity theory](https://plato.stanford.edu/entries/identity-transworld/) could instead alter the atlas to permit overlapping worlds.

### The twins

In the model `twins`, the source world has a single occupant. The target world has two distinct twins. Each represents the source and the source represents both twins. Home-world representation is identity. This combines the twin cases on Lewis's p. 116.

| Test at the target | Outcome |
| --- | --- |
| Some counterpart is the first twin | True |
| Some counterpart is the second twin | True |
| Some counterpart is both | False |

The conjunction inference works for all pairs of tests at that target exactly when there is at most one candidate. The relation is symmetric in this example but fails transitivity. A path from one twin through the source to the other twin has no direct link. Axiom 4 fails on this relation **between individuals**. This says nothing by itself about axiom 4 on accessibility between worlds.

```lean
import PhilLib.Metaphysics.Counterpart

open PhilLib PhilLib.Comparison PhilLib.Counterpart

example : Strict (Could twins Eq none) (Could twins matchTwin none) :=
  possibility_strict (w := false) (u := true) (y := some true)
    lawful_twins.2 rfl rfl Bool.false_ne_true (.inr Bool.false_ne_true)

example : Strict (Must twins matchTwin none) (Must twins Eq none) :=
  necessity_strict (w := false) (u := true) (y := some true)
    lawful_twins.2 rfl rfl Bool.false_ne_true (.inr Bool.false_ne_true)
```

## Nominalism and resemblance

[Nominalism](../PhilLib/Metaphysics/Nominalism.lean) compares two extensional reconstructions motivated by [Nominalism in Metaphysics, §4.2](https://plato.stanford.edu/entries/nominalism-metaphysics/). Predicate nominalism starts with appropriate application of a predicate. The resemblance reconstruction tests whether the collection is maximal among collections whose members resemble one another pairwise. The latter is deliberately a simple test. More elaborate nominalist accounts can impose further conditions.

Agreement on exactly the same classifications requires and suffices for three conditions together.

1. Any two individuals satisfying the same predicate resemble one another.
2. No predicate extension omits anyone resembling all its members.
3. Each maximal pairwise community has at least one predicate common to all its members.

Under the first condition, the predicate furnished by the third cannot extend beyond the community, by maximality. Hence it recovers the exact collection. Agreement transfers [the identity of indiscernibles](../PhilLib/Metaphysics/Identity.lean) between these two families of tests.

The [imperfect community difficulty](https://doi.org/10.2307/2653564) arises even when resemblance is equivalent to sharing some predicate. Let each of three objects miss just the predicate bearing its own number.

| Individual | Predicate 0 | Predicate 1 | Predicate 2 |
| --- | --- | --- | --- |
| 0 | no | yes | yes |
| 1 | yes | no | yes |
| 2 | yes | yes | no |

Every pair shares a predicate. No predicate applies to all three. A distinct obstacle appears in `companions` when one extension is strictly contained in another. Both cannot be maximal. Even supplying a common predicate for every maximal community leaves the smaller extension unaccounted for. Conversely, on a nonempty domain with equality as the resemblance test, singleton predicates give a positive example of exact reconstruction. These examples test classification relative to a vocabulary. The metalanguage need not be read as adding universal properties to the ontology reconstructed.

## Substance and change

[Substance](../PhilLib/Metaphysics/Substance.lean) compares two requirements from the discussion of Wiggins in [Substance, §3.3](https://plato.stanford.edu/entries/substance/). A record bears a date and a bearer label. It may fall under multiple kinds. A test of being the same F links only records falling under F and belonging to the same bearer. Such a test can still miss a pair. Its soundness is imposed, while coverage of all relevant pairs remains open.

One requirement asks that some sortal reidentify every pair of records of a bearer. The other asks that each sortal applying at one record reidentify the bearer throughout its career. This second test amounts to stable kind membership together with completeness of the test on matching instances. Given that each record is classified, the second requirement is strictly stronger. A kind applying throughout the career and an additional phase description applying only initially give a separating witness. The point is to see why a phase such as childhood must be distinguished from a proposed ultimate sortal.

The qualitative inventory is a separate input. In `qualities_independent` the same two bearers are recorded at two dates. The sortal reidentifies each bearer throughout. Each record has one quality.

| What the quality encodes | Same bearer implies same profile | Same profile implies same bearer |
| --- | --- | --- |
| Bearer | yes | yes |
| A constant | yes | no |
| Bearer and date | no | yes |
| Date | no | no |

[Bundle extensionality](../PhilLib/Metaphysics/Qualities.lean) applied to the dated records requires the profile to determine both bearer and date. This is stronger than recovering just the bearer. Stages here are observations. The argument is neutral about whether the observed things have temporal parts.

## Laws of nature

[Laws](../PhilLib/Metaphysics/Laws.lean) compares generalizations of the form “all F are G.” The possible interpretations assign extensions to a fixed vocabulary on the same individual carrier. An inclusion can be true even without instances of F.

### Regularity and best systems

Following the deterministic intersection reading in [Laws of Nature, §2](https://plato.stanford.edu/entries/laws-of-nature/), the study supplies true candidate systems and an assessment of the balance of simplicity and strength. A best system ranks at least as high as every competitor. An optimum must exist. The implementation leaves ranking and admissible vocabulary to the user.

A law under the intersection reading follows from every best system. The weaker union test requires a consequence of at least one best system. Both imply actual regularity. The two policies coincide for every generalization exactly when all optima have the same class of models. The proof uses [semantic consequence and mutual entailment](../PhilLib/Foundations/Semantics.lean). Logical consequences such as F → F belong to the common core. A further restriction would be needed to select only contingent laws.

In `study` one system has F → G as its sole axiom and the competitor is empty. F and G both apply to the sole actual individual. Another interpretation makes F true and G false of that individual. The latter shows why the empty theory cannot deliver the target.

| Ranking | Common to all optima | In some optimum | Regularity |
| --- | --- | --- | --- |
| Richer system alone wins | yes | yes | yes |
| Tie | no | yes | yes |
| Empty system alone wins | no | no | yes |

### Governing relations

[Sections 3 and 4 of the same survey](https://plato.stanford.edu/entries/laws-of-nature/) discuss the universals account, its inference problem and supervenience. A relation N between the predicate labels models a proposed necessitation between universals. The condition N(F,G) → ∀x (F(x) → G(x)) is an additional bridge. Without the bridge, the bare relation can connect a counterexample pair. With the bridge, the governing verdict and the common-system verdict still vary independently on an instantiated regularity.

If the distribution of local instances fixes both the candidate theories and the ranking, the common-system verdict is fixed too. Two scenarios that match on local facts but disagree on governance of that regularity cannot both exhibit agreement of the verdicts. The formal conflict includes positive witnesses for each side. No claim here decides whether such governance differences are metaphysically possible. That issue is precisely where rival theories can restrict the comparison class.
