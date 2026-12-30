# Four tests of how background assumptions change a result

[Case register](CaseRegister.md) · [Source checks](ResearchChecks.md) · [Finite checks](PilotData.md) · [Review policy](../FORMALIZATION_GUIDELINES.md)

These are worked examples for library users. Each study starts from a result already in PhilLib. It changes one feature of the formalization and asks which inference still goes through. The four modules contain 100 named theorems, including 61 results with a comparison predicate as their outer conclusion. Some comparison results are different presentations of the same argument, for example a trilemma and its deletion certificate. Counts only describe the size of the formalization.

## What is held fixed?

| Study | Fixed data | Change | Consequence |
| --- | --- | --- | --- |
| [Knowledge and belief](BeliefScope.md) | A KD45 relation and two bridges | Strengthen S4 knowledge to S5 | A unique expansion remains. On nonfactive frames its knowledge box cannot be expressed by a belief formula. |
| [Ravens](RavenScope.md) | A law and a population of ordered pairs | Vary the rule of invariance or condition on nonblackness first | The stronger rule conflicts with fixed raven prevalence. The same terminal observation can reverse the direction of an update. |
| [Personal identity](FissionScope.md) | One stage per person per date | Permit links to skip dates | Avoiding local fission and merger can cease to guarantee that any label assignment works. Four stages are necessary and sufficient for such a failure. |
| [Personal rights](RightsScope.md) | Two agents, three alternatives and two protected pairs | Require one pairwise independent rule across profiles | Profile safety suffices for menu viability. Strict ranking additionally requires coherence across profiles. |

## A route through the formal evidence

### 1. Knowledge can be unique yet inexpressible

The [one-relation result](Scope.md) compares two properties of one frame. The new case fixes belief B and solves for a different relation K. Compare [the unique S5 expansion](Graph.html#PhilLib.Epistemology.BeliefScope.s5_iff_cell) with [the conflict between definition and negative introspection](Graph.html#PhilLib.Epistemology.BeliefScope.definition_conflict). A reviewer can try to falsify the locality lemma by changing a valuation outside the reflexive belief cone. A formula containing a new global modality would change the test.

Inspect `independence_iff` and `minimal_iff` in the [source](../PhilLib/Epistemology/BeliefScope.lean). One non-singleton cell with another cell outside it makes both bridges indispensable. The two-world biased frame still separates implicit and explicit definition, even though it fails that independence condition.

### 2. One population can support different updates

The [earlier result](Ravens.md) concerned one observation. Now all four observations share row totals. Compare [full versus weak fit](Graph.html#PhilLib.Ravens.Scope.full_fit_strict) and [independence under the weak rule](Graph.html#PhilLib.Ravens.Scope.weak_independent) with [conflict under the stronger rule](Graph.html#PhilLib.Ravens.Scope.full_conflict). Test [deleting each neutrality assumption](Graph.html#PhilLib.Ravens.Scope.neutrality_minimal) in the [source](../PhilLib/Science/RavenScope.lean).

In the [reversal witness](Graph.html#PhilLib.Ravens.Scope.selection_reversal), the posterior 2/3 after observing a white shoe lies below the initial 3/4 and above the intermediate 1/2 after learning nonblackness. Only the second comparison uses the intermediate prior. The formal conclusion is compatibility of two update signs, since the evidence events are evaluated against different backgrounds.

### 3. Local repairs can fail globally

The [earlier examples](PersonalIdentity.md) challenge a local rule. The new analysis [characterizes existence of a labeling](Graph.html#PhilLib.PersonalIdentity.FissionScope.fits_iff) by the absence of coeval collisions along undirected walks. Compare [consecutive dates](Graph.html#PhilLib.PersonalIdentity.FissionScope.adjacent_exact) with [a four-stage conflict](Graph.html#PhilLib.PersonalIdentity.FissionScope.SmallCrossed.conflict).

The [finite search](PilotData.md#personal-identity-and-fission) suggested the smaller diagram. Inspect `four_needed` and `SmallCrossed` in the [source](../PhilLib/Metaphysics/FissionScope.lean) for the lower bound and attainment. In contrast, the [five-stage conflict](Graph.html#PhilLib.PersonalIdentity.FissionScope.Crossed.minimal) tests removal of each edge. A family can be minimal by deletion even though another graph has fewer stages.

### 4. Two safe profiles can require incompatible decisions

The [book profile](Welfare.md#sens-liberal-paradox) fails the first test. Now set it aside. Of the 36 possible strict ballot profiles, 34 admit a strict social ranking satisfying rights and unanimity. Of the 561 pairs of such profiles, eight have no common rule that also satisfies independence of irrelevant alternatives (IIA). For viable outputs all 561 pairs remain possible. These counts come from the [finite search](PilotData.md#rights-and-unanimity).

The [domain theorem](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_domains) covers arbitrary subsets of the profile space. Inspect the [independence of safety and coherence](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.independent_conditions), [three-way conflict](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.safe_trilemma) and [deletion certificate](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.safe_minimal). In the [source](../PhilLib/Ethics/RightsScope.lean), the two personal rights form one removable commitment. Unanimity is fixed throughout the deletion test.

## Replication and open review

1. Run the [clean reproduction procedure](../CONTRIBUTING.md#reproduce-a-private-snapshot). Keep the printed toolchain, revision or source snapshot, and console results with the research record. No network service enters the proofs or the finite searches.
2. Choose a study and compile its guide example using only the stated topic import. Inspect the explicit signature and the declaration's axioms in the [theorem index](Theorems.md). Reconstruct a missing converse with its witness.
3. Check the [enumeration ranges](PilotData.md). Replace a bounded example with a fresh one, and distinguish a restriction on the input from an implication proved in Lean. The scripts are separate implementations by the development team and can share conceptual mistakes with the proofs.
4. Compare the chosen premise to the [source literature](Bibliography.md), propose a competing reading, and record disagreements using the [review form](reviews/README.md). The [scope register](Audit.md) reports the status of technical and philosophical review separately.
