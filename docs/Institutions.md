# Institutions, judgment and mathematical practice

[Theory register](Theories.md) · [Regression examples](../PhilLibTest/Institutions.lean) · [Interpretations and their limits](Audit.md)

The comparisons in this guide turn on the choice of a criterion. Two criteria can agree in one case, coincide for every case in a model, or yield the same judgments across every possible model. The Lean statements specify which variables can change. The examples use invented cases and stipulate the disputed empirical facts.

## Political philosophy

### Equal liberty and a personal right

[Liberties](../PhilLib/Politics/Liberties.lean) models a schedule of guarantees for each citizen. The first principle in [Rawls (1985), pp. 227–228](https://johnjthrasher.com/wp-content/uploads/2013/11/Rawls_1985_Justice_as_fairness_political_not_metaphysical.pdf#page=6) motivates a test combining equal provision with a required set of liberties. If everyone lacks the same liberty, equal provision can hold while the joint test fails. Compossibility of the listed guarantees and the choice of an adequate minimum are inputs.

A related question concerns agreement on political terms. The relation between citizens and reasons records which grounds each citizen can use to endorse a given conception of justice. Common support is sufficient for [overlapping consensus](https://plato.stanford.edu/entries/rawls/) in the limited sense of individual endorsement here. The converse can fail even if every pair has a ground in common. Give each of three citizens two grounds out of three and let each omit a different one. The intersection across all three is empty. This test leaves open the reasonableness of the doctrines and the stability of support over time.

A [personal right in the Sen example](../PhilLib/Ethics/LiberalParadox.lean) puts a constraint on the social ranking of a pair. Holding the profile constant and changing either the basic guarantee or the social ranking yields all four combinations of a guarantee and Lewd's pairwise right. The constitutional test alone supplies no bridge between the two. If both pairwise rights are imposed along with the guarantee, the conflict with unanimity returns.

### What has priority?

[Distribution](../PhilLib/Politics/Distribution.lean) compares feasible basic structures. A given scheme passes or fails each of the first two tests. These binary inputs summarize adequacy of equal basic liberty and fair equality of opportunity. Only schemes passing both are compared on prospects for the least advantaged. The example uses a common index of primary goods at two representative positions. It reuses the arithmetic of [two-person distributions](../PhilLib/Ethics/Distribution.lean), giving the numbers a different interpretation.

| Scheme | Liberty | Opportunity | Goods | What defeats it |
| --- | --- | --- | --- | --- |
| A | passes | passes | (1, 1) | B raises the floor |
| B | passes | passes | (2, 3) | No scheme here |
| C | passes | fails | (100, 100) | A or B, on opportunity |
| D | fails | passes | (101, 101) | A, B or C, on liberty |

The theorem `feasible_iff` applies to any menu containing at least one scheme passing both tests. An undefeated feasible scheme passes both and maximizes the floor among those passing both. The reverse implication also holds. Without this feasibility premise the undefeated schemes can include failures of a priority constraint. The result does not address the full choice of primary goods, duties to later generations or incentives. See [Distributive Justice, §§2–3](https://plato.stanford.edu/entries/justice-distributive/).

Resource equality and welfare equality can also diverge. Let the first person's welfare equal twice their resources and let the second person's welfare equal their resources. With (1, 1), resources agree and welfare differs. With (1, 2) the verdicts reverse. With (0, 0) both tests pass. With (1, 3) both fail. For agreement on every allocation, testing the diagonal pairs forces a common conversion function. Testing all pairs then forces injectivity. These conditions together suffice. See [Equality, §§3.4–3.5](https://plato.stanford.edu/entries/equality/).

### Can a terminal holding settle entitlement?

[Entitlement](../PhilLib/Politics/Entitlement.lean) follows the ideal acquisition and transfer clauses in [Nozick (1974), p. 151](https://www.rechtsphilosophie.ch/1974_Nozick_Anspruchstheorie.pdf). Each transaction records a grantor, a recipient and a local certificate. The certificate concerns matters such as voluntariness. The proof must separately establish that the grantor is entitled to the holding. The interpretation of acquisition and transfer conditions remains open, as discussed in [Libertarianism, §2](https://plato.stanford.edu/entries/libertarianism/).

The theorem `path_iff` shows that the inductive rules yield exactly the last recipient of an unbroken, licensed path from an admissible acquisition. An impostor can record an apparently consensual transfer. A later licensed transfer alone cannot repair the chain. The model omits rectification. Even two empty transaction logs with the same claimant can differ in the legitimacy of original acquisition, so the final holder cannot determine entitlement.

## Philosophy of law

### What survives a moral defect?

[Validity](../PhilLib/Law/Validity.lean) distinguishes a rule's pedigree, satisfaction of a conventionally incorporated moral standard and a serious defect defeating the presumptive reason to comply. See [Legal Positivism, §§2–3](https://plato.stanford.edu/entries/legal-positivism/) and [Natural Law Theories, §§1.5.1 and 4](https://plato.stanford.edu/entries/natural-law-theories/).

| Question | Test for a norm |
| --- | --- |
| Does it pass a source-only test? | Its social pedigree is recognized. |
| Does it pass the incorporating convention? | Its pedigree is recognized and it meets the incorporated standard. |
| Does it supply the modeled presumption of obedience? | Its pedigree is recognized and no grave defect defeats its authority. |

A sourced rule that fails the incorporated test makes the two definitions of systemic membership conflict. The dispute concerns a single extension of membership. A separate authority predicate can coexist with either convention. In the two-norm example, both norms have the required pedigree, exactly one passes the incorporated test and exactly that norm avoids a grave defect. The last two tests agree extensionally while answering different questions. In general their agreement requires agreement between the substantive tests only on sourced norms.

[Aquinas, I–II, question 96, article 4](https://www.newadvent.org/summa/2096.htm#article4) distinguishes defects in a directive, reasons for avoiding further harm and acts that must be refused. Consider an unjust order to move goods. Someone might have to move the goods anyway to avert injury. The authority of the directive and the reasons for performing the act can come apart.

The model represents an independent demand for the same act and a decisive prohibition as separate inputs. A demand can come from the directive itself or from collateral reasons. A decisive prohibition blocks either route. Holding the seriously defective directive fixed, [a practical requirement entails an independent demand strictly](Graph.html#PhilLib.Recognition.collateral_strict). Varying both circumstances and the two directives yields [all four combinations of presumptive authority and practical requirement](Graph.html#PhilLib.Recognition.practical_independent). This is a limited priority convention. It leaves open which reasons actually apply and how to weigh merely defeasible reasons.

### How can interpreters disagree?

[Interpretation](../PhilLib/Law/Interpretation.lean) represents a provision by its possible readings. A method selects a nonempty class of them. A question is secure if the answer is affirmative on every selected reading. Empty classes are excluded because they would license opposite answers by vacuity.

In the example a provision has a broad and a narrow reading. Its imputed purpose favors the broad reading. The attributed actual intention favors the narrow one. The textual test leaves the matter open. This illustrates one restricted model of the distinctions in [Legal Interpretation, §§2.3 and 3](https://plato.stanford.edu/entries/legal-interpretation/). Purpose in this example can only restrict the textually available readings.

Two results concern the choice of test vocabulary. With every subset of readings available as a question, preserving every secure conclusion of a method is equivalent to selecting a subset of its readings. Two methods can deliver opposite secure answers on some question exactly when they have no reading in common. A restricted set of real disputes might lack such a question.

## Aesthetics

### When does an object become an artwork?

[Art](../PhilLib/Aesthetics/Art.lean) compares an early institutional condition associated with Dickie and an intentional relation to past practice associated with Levinson. See [The Definition of Art, §§4.2–4.3](https://plato.stanford.edu/entries/art-definition/). The institutional test asks whether a suitable representative conferred candidacy for appreciation on an artifact. The historical test begins with given first works and allows further objects intended for a mode of regard appropriate to an earlier work.

The two mechanisms can vary independently within one archive. Each later candidate is an artifact. The same official may or may not confer candidacy, and the intended mode may or may not connect the candidate to the first work. The four candidates realize every combination. Their status includes no judgment of merit.

The least historically closed class satisfies a recursive characterization. Strictly earlier precedents and natural-number dates ensure uniqueness by induction on an upper bound on the date. Without first works the class is empty. The model exposes the need to explain first art and leaves that explanation open.

### What fixes a verdict?

[Judgment](../PhilLib/Aesthetics/Judgment.lean) separates two comparisons.

- **Across works.** If form fixes a verdict, form together with category also fixes it. If two formally identical objects differ in category, a category-sensitive verdict can separate them. When category itself is an available verdict type, the two dependence tests coincide for all verdicts exactly when form already determines category. Compare [The Concept of the Aesthetic, §2.1](https://plato.stanford.edu/entries/aesthetic-concept/).
- **Across judges.** Each reports a description, a response and a verdict on one work. If a single evaluative function on the reported descriptions fits everyone, unanimous descriptions entail unanimous verdicts. Variation in descriptions alone leaves room for both agreement and disagreement. A separately assumed correct verdict cannot match divergent responses for every judge. See [Aesthetic Judgment, §§1.1–1.2](https://plato.stanford.edu/entries/aesthetic-judgment/).

Neither comparison defines critical competence or establishes that aesthetic responses ought to converge.

## Philosophy of mathematics

### What arithmetic follows from abstraction?

[Predecessor](../PhilLib/PhilosophyOfMathematics/Predecessor.lean) uses the [quotient construction of numbers](../PhilLib/PhilosophyOfMathematics/Abstraction.lean) and the deletion clause discussed in [Frege’s Theorem, §4.1](https://plato.stanford.edu/entries/frege-theorem/). A concept has number n and contains a. If deleting a leaves number m, then m immediately precedes n.

The key step extends inverse bijections between the two remainders by matching the deleted elements. Hume's Principle transfers this to equality of the original numbers. Thus a proposed predecessor admits at most one successor. The number of each singleton succeeds zero. A number has some predecessor precisely when it differs from zero. The latter assertion ranges over all represented cardinalities, including any infinite ones.

For existence of a successor some representative must admit a fresh point. The one-individual model contains numbers zero and one but no successor for one. This is a many-sorted abstraction over a fixed domain. Full second-order arithmetic and the status of comprehension as a logical principle remain separate questions.

### Do positions depend on their implementation?

[Positions](../PhilLib/PhilosophyOfMathematics/Positions.lean) follows [Dedekind, §§71, 80 and 132](https://sgslogic.net/t20/courses/math140/dedekind-book.pdf#page=38). A system has a distinguished point and an injective successor whose range excludes that point. Full induction over predicates is equivalent to reaching every element by iterating successor from the base. Lean natural numbers count these iterations from zero.

An element has exactly one iteration count. Transport to another presentation takes the same number of steps there. Reverse transport is an inverse, and every function preserving base and successor must equal this transport. Consequently invariance of valuations under the isomorphism can be checked on corresponding numeral terms. A tagged code can still differ literally from another implementation at the same position. See [Structuralism in the Philosophy of Mathematics, §§1.1–1.2](https://plato.stanford.edu/entries/structuralism-mathematics/).

### Which formal games are consistent?

[Calculus](../PhilLib/PhilosophyOfMathematics/Calculus.lean) treats a game as production rules on expressions. Compare [Formalism in the Philosophy of Mathematics, §2](https://plato.stanford.edu/entries/formalism-mathematics/). The model distinguishes a derivation inside a game from metatheoretic facts concerning all its derivations.

If producing absurdity licenses every expression, avoiding absurdity amounts to leaving some expression underivable. The converse holds uniformly over premise sets. If absurdity is false in every interpretation, completeness at absurdity alone characterizes the implication from consistency to satisfiability.

The example game copies initial signs, produces absurdity on a clash and licenses every token after absurdity. Consistency yields a model by assigning true precisely to letters bearing a positive sign. Fixing an intended interpretation in advance gives a stronger test. Removing the clash rule makes even a contradictory pair consistent in the narrow sense of failing to produce the absurdity token. This game makes no claim about finitistic consistency proofs for arithmetic.

### Does irrefutability give a witness?

[Witnesses](../PhilLib/PhilosophyOfMathematics/Witnesses.lean) uses the existing [intuitionistic forcing models](../PhilLib/Logic/Intuitionistic.lean) to test constant-domain existence. Compare [Intuitionism, §3.1](https://plato.stanford.edu/entries/intuitionism/) and [Intuitionistic Logic, §5.1](https://plato.stanford.edu/entries/logic-intuitionistic/).

| Demand at a stage | Test of the transition to a weaker demand |
| --- | --- |
| A candidate verifies its instance now. | On a chain one candidate becomes verified later. Its instance is already irrefutable. |
| One fixed candidate has an irrefutable instance. | On a fork each branch settles on a different candidate. Existence is irrefutable at the root. |
| No extension can refute all candidates. | Equivalently, every extension has a further witness-bearing extension. |

The unrestricted schema extracting a present witness from irrefutability characterizes frames validating excluded middle. The proof in one direction uses a singleton family whose sole instance is an excluded-middle formula. This result concerns forcing. Computational extraction from a particular proof requires additional structure.

```lean
import PhilLib.PhilosophyOfMathematics.Witnesses

open PhilLib IPC Witnesses

example (s : Base Bool) : Extract s ↔ Frame.Symmetric s.val :=
  (extract_iff s).trans (em_iff s)
```

### Does an abstract object admit knowledge?

[Access](../PhilLib/PhilosophyOfMathematics/Access.lean) separates existence of mathematical objects from abstractness, mind independence and knowledge of a particular object. See [Platonism in the Philosophy of Mathematics, §§1 and 3.1](https://plato.stanford.edu/entries/platonism-mathematics/). Abstractness here excludes causal contact. De re knowledge of an object and the three platonist commitments vary independently. Add the condition that knowledge requires causal contact with its object and all three claims together are impossible. Every pair is compatible.

The obstruction already follows from abstractness in the presence of knowledge and the causal requirement. Mind independence plays no role in that derivation. The model gives no argument for requiring causal contact or against noncausal explanations of mathematical knowledge.
