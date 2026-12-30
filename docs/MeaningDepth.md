# What changes when a quantifier moves?

The [group reassessments](GroupReview.md) give the consulted work, the passage relevant to each proof and a reading that would change the inference. A primary reference supports the specific premise identified in the finding. Further mathematical steps, witnesses and representation choices belong to PhilLib.

## Which truths may enter a knowability principle?

[Tennant, p. 2](https://bpb-us-w2.wpmucdn.com/u.osu.edu/dist/a/4597/files/2014/07/tennant_ratio2001-1w66fnw.pdf) contrasts unrestricted knowability with a restriction to Cartesian propositions. [RestrictedFitch](../PhilLib/Logic/RestrictedFitch.lean) studies a separate condition on any admitted class of propositions. If admitting *p* also admits *p and the agent does not know p*, the Fitch argument still applies to *p*. The proof uses factivity and conjunction elimination. Only the direction from actual to possible knowledge needs reflexive possibility.

In the four-state example a fact can be true or false and independently observed or unobserved. An observer distinguishes the two values. Before observation both remain epistemically open. Every factual truth is known in an observed copy of the state. The fact can nevertheless be unknown in its original state. The factual vocabulary is closed under conjunction and negation. It excludes a Moore conjunction that distinguishes the two observation statuses.

The theorem `restricted_strict` varies S5 knowledge while holding possibility universal. The earlier shared-relation theorem remains available. Neither proof identifies factuality with Tennant’s consistency criterion.

## Which information state must support a stronger inference?

[Sauerland, p. 383, conditions (42) and (43)](https://semantics.uchicago.edu/kennedy/classes/w14/implicature/readings/sauerland04.pdf) distinguishes a weak inference about lack of certainty from a stronger candidate tested for consistency. [SecondaryImplicature](../PhilLib/Language/SecondaryImplicature.lean) requires the assertion throughout a nonempty state and interprets certainty by the existing belief operator.

* Suppose the speaker says *some* and *all* is the only stronger alternative. A world where just one person participates provides a witness for the stronger exclusion.
* Include *some but not all* as a second competitor. A state supporting *some* and excluding either competitor must now support the other one. Neither exclusion passes the primary layer.
* Give three alternatives naming three exclusive possibilities. Ruling out one leaves a state containing two points, enough to avoid certainty of either. Ruling out all three leaves no point at all.

`consistency_iff` characterizes the individual test, while `jointly_impossible` rules out the joint enrichment in the third example. These claims leave open which alternatives discourse actually supplies.

## Must one order work throughout the context?

[Schlenker, pp. 6–7 of the PDF](https://www.pgrim.org/panominations/schlenkerpre.pdf) motivates the restriction of the second conjunct’s context by the first. [ProjectionOrders](../PhilLib/Language/ProjectionOrders.lean) compares this sequential fragment with a symmetric strong conjunction.

| Live world | Left input | Right input | Successful sequential order |
| --- | --- | --- | --- |
| First | False | Gap | Left first |
| Second | Gap | False | Right first |

Each row yields a determinate false value under symmetric conjunction. Each permits one sequential order. No order works in both rows. On a singleton context the policies coincide for this definedness test. An induction over nested formulas proves that moving from the sequential policy to the strong policy preserves each kind of support. The converse fails even for positive support after negating the second row.

[Regression tests](../PhilLibTest/MeaningDepth.lean) check the observation-sensitive conjunction, the primary layer for three competitors, and the change from one live world to a context with incompatible orders.
