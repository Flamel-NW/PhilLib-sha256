# Five model changes after checking the sources

The [group reassessments](GroupReview.md) identify the passage supporting each reconstruction, the assumptions supplied by PhilLib and a competing reading. Each of the five cases below preserves the earlier theorem. The [boundary tests](../PhilLibTest/OntologyDepth.lean) show how the outcome changes when a premise changes.

## Does strict growth force something new at every stage?

[Loss, §1, GB1 and GB2](https://pmc.ncbi.nlm.nih.gov/articles/PMC8581605/) distinguishes a new entity at each stage from the persistence of existing entities. [Accumulation](../PhilLib/Metaphysics/TemporalOntology.lean) implements persistence on transitive chronologies. A constant population satisfies accumulation. [StageGrowth](../PhilLib/Metaphysics/StageGrowth.lean) tests the extra demand for novelty. The comparisons take a single history and count only the entities in the given inventory.

At stage *n* let the inventory be 0 through *n*. At the limit let it be all natural numbers. Each earlier inventory is a proper subset of each later one, yet every entity at the limit occurred before. The [converse holds](Graph.html#PhilLib.TemporalOntology.predecessor_iff) for nonempty inventories when each noninitial stage has a greatest predecessor. [Novelty conflicts with a global inventory](Graph.html#PhilLib.TemporalOntology.fresh_conflict) even without fixing the local occupants of the two dates.

## When is a realized term allowed a referent?

[Lewis, pp. 432–433](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/lewis-theoretical-terms.pdf) considers a theory realized by more than one tuple. His proposal withholds denotation from the theoretical terms. The original `FolkTheory.Refers` asks whether all realizations agree on **the term being tested**. These conditions give different answers even for two terms.

| Admissible assignment | First term | Second term |
| --- | --- | --- |
| Identity | false | true |
| Constant false | false | false |

For the constraint that the first term have value false, both assignments qualify. The first term thus has a determinate value by the componentwise policy. The second term lacks one. Under the joint policy, neither term has a denotation.

[JointReference](../PhilLib/Mind/JointReference.lean) proves strictness in `joint_strict`. It also identifies two ways to remove the difference. With just one term the tests coincide. For any specified term, applying the joint test there is equivalent to requiring the componentwise test to succeed at every term. These results assume exact satisfaction of all constraints. They leave open how much of a failing folk theory a successor theory might recover.

## Does one physical property cover every occurrence?

[Kim, pp. 38–39](https://www.sfu.ca/~jillmc/Kim1989.pdf) distinguishes a sufficient physical state at a mental occurrence from a biconditional relative to a kind of physical organization. In [RealizationLaws](../PhilLib/Mind/RealizationLaws.lean), the inventory is read as a set of possible occurrences under specified laws. Its rows could include the same subject at different times. A second map classifies the rows by structure.

* `LocalRealized` permits a different sufficient physical kind for each mental occurrence.
* `LocalLaws` requires a physical kind whose extension inside the structure class matches the mental kind throughout that class, whenever an instance exists.

In `splitKinds`, two occurrences of one mental type have distinct physical realizers. Each realizer suffices, and neither is present in both rows. A single structure class therefore fails the biconditional test. Giving each row its own structure class makes that test pass. A physical vocabulary containing a disjunction of the two kinds could also change the answer. The model leaves both the vocabulary and the classification open to independent scrutiny.

`law_strict` proves the first separation on a common class. Conversely, `disjunctive_iff` proves that the tests agree if every nonempty family of physical kinds has a physical representative for its union. For a given class and mental kind, take the union of the physical kinds sufficient there. Every mental instance has such a realizer, and each realizer implies the mental kind. Kim considers this response on pp. 37–38 and sets it aside. The proof assumes that the disjunction, possibly infinite, counts as a physical property.

`local_strict` shows the danger of unrestricted refinement. A partition that distinguishes even physical duplicates can make sufficiency true within each class. The classification then carries information missing from the physical inventory.

## Is gunk compatible with strong supplementation?

[Sider, manuscript p. 2](https://www.tedsider.org/papers/gunk.pdf) describes a world without atomic parts. An endless chain of parts suffices for a simple atomless order, but a linear chain cannot provide a disjoint remainder. [Smid, p. S4358](https://pure.uva.nl/ws/files/65727416/Smid2021_Article_ExtensionalityForFusionsAndPlu.pdf) gives an axiomatization containing the stronger requirement that every failure of parthood be witnessed by a disjoint part.

[BinaryParts](../PhilLib/Metaphysics/BinaryParts.lean) uses finite strings of Boolean choices as addresses of regions. Each successive bit selects a subregion. Two regions overlap precisely when one address extends the other. To find a part of X disjoint from Y when X lies outside Y, there are two cases.

1. If the addresses are incomparable, use X itself.
2. If Y lies properly inside X, select the child of X opposite to the first branch leading toward Y.

Every region has two disjoint proper parts and is the fusion of those children under the overlap definition. `supplemented_conflict` contrasts this order with equality on the same nonempty type. The two orders both satisfy strong supplementation and witness opposite answers to atomism. The construction gives sibling fusions. It makes no assertion that arbitrary collections have fusions or that physical space has this structure.

## Which alternative does the evidence favor?

[Draper, pp. 333–334](https://secularfrontier.infidels.org/wp-content/uploads/2022/02/draper-pain-and-pleasure-an-evidential-problem-for-theists.pdf) compares the probability of reports of pain and pleasure under theism and under indifference. Indifference entails the denial of theism. The complement of theism can still include other possibilities.

[Indifference](../PhilLib/Religion/Indifference.lean) partitions a finite sample space into theism, indifference and residual alternatives. In the examples below each pair records the numbers of cases with and without the observation.

| Theism | Indifference | Residual | Indifference beats theism | Pooled alternatives beat theism |
| --- | --- | --- | --- | --- |
| 1, 1 | 2, 1 | 4, 1 | Yes | Yes |
| 1, 1 | 2, 1 | 1, 4 | Yes | No |
| 1, 1 | 1, 2 | 4, 1 | No | Yes |
| 1, 1 | 1, 2 | 1, 4 | No | No |

In the second row, the respective likelihoods for theism, indifference and the pooled alternatives are 1/2, 2/3 and 3/8. The evidence favors indifference over theism while raising the probability of theism relative to its prior.

`rival_independent` verifies the four possibilities. `neutral_iff` proves that the two tests agree whenever the residual block has the same likelihood as theism. If both rivals individually outperform theism, `both_against` gives the pooled advantage. The calculations record the sign of an evidential difference. They provide no estimate of its magnitude for actual observations and no verdict on Draper’s additional epistemic considerations.
