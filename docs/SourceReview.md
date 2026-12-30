# Sources and competing readings

[Theory register](Theories.md) · [Group audit](Audit.md) · [Method](Fidelity.md) · [Records](../catalog/fidelity)

Each scoped entry has one focal comparison. Follow the name for the proof and the relation for its assumptions and diagram. These AI-assisted notes concern the indicated passages and selected reconstructions. Other proofs in the same entry still need separate source assessment.

Primary identifies a text by the author of the formulation under discussion. It may be a translation, reprint, excerpt, abstract or a later formalization. Secondary identifies an exposition. Internal concerns library machinery. A locator describes the relevant passage and the link may lead to the edition record. Counts refer to entries and can reuse a source or proof.

Retain keeps the reading within its stated scope. Qualify records a restriction on the inference. Revise links a further checked comparison that changes or separates readings. The alternatives are interpretive proposals unless explicitly attributed. No label confers independent approval.

| Discipline | Entries | Primary | Secondary | Internal | Retain | Qualify | Revise |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [Shared concepts and methods](#source-tools) | 5 | 4 | 0 | 1 | 0 | 5 | 0 |
| [Logic and philosophical logic](#source-logic) | 27 | 27 | 0 | 0 | 10 | 13 | 4 |
| [Epistemology](#source-epistemology) | 28 | 28 | 0 | 0 | 5 | 18 | 5 |
| [Philosophy of language](#source-language) | 20 | 20 | 0 | 0 | 4 | 12 | 4 |
| [Metaphysics](#source-metaphysics) | 25 | 25 | 0 | 0 | 6 | 17 | 2 |
| [Philosophy of mind](#source-mind) | 9 | 9 | 0 | 0 | 1 | 6 | 2 |
| [Philosophy of science](#source-science) | 10 | 10 | 0 | 0 | 2 | 5 | 3 |
| [Normative and applied ethics](#source-ethics) | 13 | 13 | 0 | 0 | 0 | 11 | 2 |
| [Metaethics](#source-metaethics) | 5 | 5 | 0 | 0 | 0 | 3 | 2 |
| [Political philosophy](#source-politics) | 4 | 4 | 0 | 0 | 0 | 3 | 1 |
| [Decision theory](#source-decision) | 5 | 5 | 0 | 0 | 2 | 1 | 2 |
| [Social choice theory](#source-social) | 5 | 5 | 0 | 0 | 0 | 2 | 3 |
| [Philosophy of mathematics](#source-mathematics) | 7 | 7 | 0 | 0 | 3 | 3 | 1 |
| [Philosophy of religion](#source-religion) | 4 | 4 | 0 | 0 | 0 | 3 | 1 |
| [Philosophy of action](#source-action) | 6 | 6 | 0 | 0 | 0 | 5 | 1 |
| [Aesthetics](#source-aesthetics) | 3 | 3 | 0 | 0 | 0 | 1 | 2 |
| [Philosophy of law](#source-law) | 3 | 3 | 0 | 0 | 0 | 3 | 0 |
| All | 179 | 178 | 0 | 1 | 33 | 111 | 35 |

<a id="source-tools"></a>

## Shared concepts and methods

<a id="review-comparisons"></a>

### [Semantic comparison of positions](Theories.md#topic-comparisons)

**internal** · PhilLib, comparison calculus · Comparison.Trilemma and Vagueness.sorites, positive length chains

**qualify** · [`PhilLib.Vagueness.sorites`](../PhilLib/Language/Boundaries.lean#L36) · [Trilemma](Graph.html#PhilLib.Vagueness.sorites) · [Guide](CoreRelations.md)

The interface demands pairwise witnesses as well as joint impossibility. In the sorites instance the two endpoints are distinct and global tolerance links them.

**Competing reading**  A bare proof of joint impossibility could conceal a contradictory pair. It cannot discharge the stronger interface on its own.

<a id="review-determination"></a>

### [Functional determination](Theories.md#topic-determination)

**primary** · [William W. Armstrong, Dependency Structures of Data Base Relationships (1974)](https://apollo.inf.upol.cz/~urbanec/teaching/2021/data2/files/armstrong.pdf) · Section 1, functional dependencies

**qualify** · [`PhilLib.Language.extensional_iff`](../PhilLib/Language/Boundaries.lean#L17) · [Equivalent](Graph.html#PhilLib.Language.extensional_iff) · [Guide](CoreRelations.md)

Agreement in the determining coordinate forces agreement in the dependent coordinate. In the propositional instance the value on each represented referent can be reconstructed by existential image.

**Competing reading**  A causal or explanatory dependence requires direction beyond agreement in a data set. Even mutual functional determination need not supply that explanation.

<a id="review-minimality"></a>

### [Minimal premise families](Theories.md#topic-minimality)

**primary** · [Jaroslav Bendík and Kuldeep Meel, Counting Minimal Unsatisfiable Subsets (2021)](https://www.cs.toronto.edu/~meel/Papers/cav21-bm.pdf) · Definition 1, minimal unsatisfiable subsets

**qualify** · [`PhilLib.Vagueness.sorites_minimal`](../PhilLib/Language/Boundaries.lean#L46) · [MinimalConflict](Graph.html#PhilLib.Vagueness.sorites_minimal) · [Guide](CoreRelations.md)

The inclusion test corresponds here to deletion witnesses for three named commitments. One commitment packages the entire tolerance schema. The background remains fixed.

**Competing reading**  Cardinality minimality would compare this conflict with all others. Splitting tolerance into separate premises would also change what deletion tests establish.

<a id="review-consequence"></a>

### [Semantic consequence and deduction](Theories.md#topic-consequence)

**primary** · [Alfred Tarski, On the Concept of Logical Consequence (1936, English translation)](https://homepages.uc.edu/~martinj/History_of_Logic/Definition_of_Truth_and_Logical_Consequence/Tarski%20-%20The%20Concept%20of%20Logical%20Consequence.pdf) · p. 417, definition following the model construction, PDF p. 6

**qualify** · [`PhilLib.Modal.local_strict`](../PhilLib/Logic/SelectionMaps.lean#L72) · [Strict](Graph.html#PhilLib.Modal.local_strict) · [Guide](CoreRelations.md)

Truth preservation requires fixing what counts as a model of the premises. Passing from pointed worlds to truth throughout a model changes that class. The strict modal comparison is PhilLib’s instance.

**Competing reading**  Under global hypotheses the atom holds at every successor. A local hypothesis licenses that move only with additional frame or valuation restrictions.

<a id="review-translations"></a>

### [Theory interpretation and conservativity](Theories.md#topic-translations)

**primary** · [Joseph Goguen and Rod Burstall, Institutions: Abstract Model Theory for Specification and Programming (1992)](https://courses.grainger.illinois.edu/cs522/sp2016/InstitutionsAbstractModelTheory.pdf) · Definition 1, satisfaction condition

**qualify** · [`PhilLib.Modal.fresh_iff`](../PhilLib/Logic/SelectionMaps.lean#L66) · [Equivalent](Graph.html#PhilLib.Modal.fresh_iff) · [Guide](CoreRelations.md)

Satisfaction under change of signature motivates the reduct map. The equivalence for adding a fresh letter also uses the ability to extend every source valuation.

**Competing reading**  If target models must satisfy an extra constraint on old letters, some countermodels may have no expansion and reflection of consequence can fail.

<a id="source-logic"></a>

## Logic and philosophical logic

<a id="review-normal"></a>

### [Normal modal logic K](Theories.md#topic-normal)

**primary** · [Lorenz Demey, Logic-Sensitivity of Aristotelian Diagrams in Non-Normal Modal Logics (2021)](https://www.fondationuniversitaire.be/sites/default/files/demey_2021_logic-sensitivity_of_aristotelian_diagrams_in_non-normal_modal_logics.pdf) · Definitions 1–3 and the ensuing specification of K and KD

**qualify** · [`PhilLib.Modal.k_kd`](../PhilLib/Logic/ModalSystems.lean#L174) · [Strict](Graph.html#PhilLib.Modal.k_kd) · [Guide](LogicP2.md)

Demey uses unrestricted frames for K and serial frames for KD, adding D to the least normal system. PhilLib employs axiom schemata, embeds proofs and uses one dead end to separate theorem sets without assuming completeness.

**Competing reading**  If normal frames must already be reflexive, as in one early usage, every point has a successor and this semantic separation disappears.

<a id="review-conditional"></a>

### [Strict and variably strict conditionals](Theories.md#topic-conditional)

**primary** · [David Lewis, 1973, Counterfactuals and Comparative Possibility](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility) · Pages 428–429, spherical modalities and variable strictness.

**qualify** · [`PhilLib.Counterfactual.ThreeWorlds.strict_to_ranked`](../PhilLib/Logic/Conditionals.lean#L104) · [Strict](Graph.html#PhilLib.Counterfactual.ThreeWorlds.strict_to_ranked) · [Guide](Interactions.md)

Lewis allows the relevant threshold of closeness to depend on the antecedent. Lean proves strict inclusion using universal strict accessibility and one fixed three-world distance function. These choices exhibit a separation without characterizing all strict conditionals.

**Competing reading**  Flat rankings make every antecedent world closest, restoring equivalence. Restricting strict accessibility can even remove worlds needed by the ranked test.

<a id="review-stalnaker"></a>

### [Single-selection counterfactuals](Theories.md#topic-stalnaker)

**primary** · [Robert Stalnaker, 2011, Conditional Propositions and Conditional Assertions (earlier draft)](https://fitelson.org/few/few_06/stalnaker.pdf) · Section II, PDF p. 10, selection function and truth clause.

**qualify** · [`PhilLib.Counterfactual.single_iff`](../PhilLib/Logic/SelectionMaps.lean#L22) · [Equivalent](Graph.html#PhilLib.Counterfactual.single_iff) · [Guide](CoreRelations.md)

Stalnaker evaluates a consequent at a selected world. Lean recovers singleton selection from conditional excluded middle over all consequents plus a nonempty selection. This local cardinality criterion does not ensure antecedent success or minimal change.

**Competing reading**  With consequents confined to an impoverished language, two selected worlds can agree on every expressible test. Conditional excluded middle would then tolerate ties.

<a id="review-lewis"></a>

### [Closest-set counterfactuals](Theories.md#topic-lewis)

**primary** · [David Lewis, 1973, Counterfactuals and Comparative Possibility](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility) · Pages 424–425, the seven-foot example and Analysis 3.

**revise** · [`PhilLib.Interactions.revision_conditional`](../PhilLib/Logic/Interactions.lean#L22) · [Equivalent](Graph.html#PhilLib.Interactions.revision_conditional) · [Guide](Interactions.md)

Lewis rejects guaranteed nearest antecedent worlds and uses a witness closer than every counterexample. The original revision comparison quantifies over natural ranks, which always reach a minimum for realized antecedents. It covers only the attained case.

**Competing reading**  In a descending sequence without a closest antecedent world, the minima test accepts every consequent. Requiring a sufficiently close antecedent witness rejects even some consequents that minima accept.

**Revised comparison**  [`PhilLib.Closeness.limit_iff`](../PhilLib/Logic/Limit.lean#L65) · [Equivalent](Graph.html#PhilLib.Closeness.limit_iff) · [Guide](MeaningReview.md)

<a id="review-frames"></a>

### [Modal correspondence for D, T, B, 4 and 5](Theories.md#topic-frames)

**primary** · [Christoph Benzmüller, Maximilian Claus and Nik Sultana, Systematic Verification of the Modal Logic Cube in Isabelle/HOL (2015)](https://arxiv.org/pdf/1507.08717) · §§3.1.1–3.1.5, M, B, D, 4 and 5

**retain** · [`PhilLib.Modal.atom_correspondence`](../PhilLib/Logic/ModalSystems.lean#L60) · [Equivalent](Graph.html#PhilLib.Modal.atom_correspondence) · [Guide](LogicP2.md)

The Isabelle/HOL development checks all five correspondences using predicates on worlds. PhilLib tests one letter of the formula language over every valuation, allowing the letter to express any such predicate. M is called T here.

**Competing reading**  Fixing a valuation can conceal a missing reflexive edge. A true atom everywhere validates its T instance even on a dead end.

<a id="review-s4"></a>

### [Reflexive transitive frames](Theories.md#topic-s4)

**primary** · [Saul A. Kripke, 1963, Semantical Analysis of Modal Logic I: Normal Modal Propositional Calculi](https://www.filosoficas.unam.mx/~morado/Cursos/17Modal/Kripke1963I.pdf) · Section 2, opening definition and transitivity argument, PDF pp. 2–4.

**qualify** · [`PhilLib.Modal.s4_frames`](../PhilLib/Logic/ModalSystems.lean#L114) · [Equivalent](Graph.html#PhilLib.Modal.s4_frames) · [Guide](LogicP2.md)

Kripke takes a nonempty reflexive model structure with a distinguished point and adds transitivity for S4. Lean characterizes frames validating the whole T and 4 calculus globally with a letter available. The empty carrier is allowed and validates it vacuously.

**Competing reading**  At a designated point, a disconnected failure of transitivity cannot be detected by modal formulas there. The global converse would therefore fail for pointed validity.

<a id="review-s5"></a>

### [Equivalence frames](Theories.md#topic-s5)

**primary** · [Saul A. Kripke, 1963, Semantical Analysis of Modal Logic I: Normal Modal Propositional Calculi](https://www.filosoficas.unam.mx/~morado/Cursos/17Modal/Kripke1963I.pdf) · Section 2, S5 model structures and the characteristic axiom, PDF pp. 2–4.

**retain** · [`PhilLib.Modal.s5_frames`](../PhilLib/Logic/ModalSystems.lean#L133) · [Equivalent](Graph.html#PhilLib.Modal.s5_frames) · [Guide](LogicP2.md)

The paper uses equivalence relations for S5. Over unrestricted valuations, validation of the library’s S5 rules and axioms requires exactly that frame property. This characterizes validating frames without establishing proof completeness.

**Competing reading**  Universal accessibility would connect different equivalence classes. Two isolated reflexive points satisfy the theorem and refute this stronger requirement.

<a id="review-kd45"></a>

### [Serial transitive Euclidean frames](Theories.md#topic-kd45)

**primary** · [Joseph Y. Halpern, Dov Samet and Ella Segev, 2009, Defining Knowledge in Terms of Belief: The Modal Logic Perspective](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · PDF pp. 6–7, the belief axioms and conditions on accessibility.

**qualify** · [`PhilLib.Epistemology.s5_iff_factive_kd45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L66) · [Equivalent](Graph.html#PhilLib.Epistemology.s5_iff_factive_kd45) · [Guide](Interactions.md)

The authors adopt KD45 belief. Lean proves a single-relation frame equivalence after adding universal factivity. It does not settle the paper’s problem of defining a separate knowledge modality.

**Competing reading**  With separate accessibility relations for knowledge and belief, the former can be reflexive while the latter omits the actual world. Factivity of knowledge then fails to upgrade belief to S5.

<a id="review-fde"></a>

### [First-degree entailment](Theories.md#topic-fde)

**primary** · [Allen P. Hazen and Francis Jeffry Pelletier, 2019, K3, Ł3, LP, RM3, A3, FDE, M: How to Make Many-Valued Logics Work for You](https://www.uni-log.org/prize/Canada.pdf) · PDF pp. 14–15, the inference separating FDE from the intersection M.

**retain** · [`PhilLib.ManyValued.fde_strict_intersection`](../PhilLib/Logic/ManyValued.lean#L236) · [Strict](Graph.html#PhilLib.ManyValued.fde_strict_intersection) · [Guide](BeliefChange.md)

The authors exhibit a contradiction implying excluded middle on a different atom in both three-valued logics, with a mixed glut-and-gap countervaluation in FDE. Lean proves strict inclusion on two-atom single-conclusion sequents. The theorem does not axiomatize M.

**Competing reading**  A restriction forbidding mixed gap-and-glut valuations recovers the intersection of K3 and LP consequence. The strict gap requires allowing both defects in one valuation.

<a id="review-k3"></a>

### [Strong Kleene logic](Theories.md#topic-k3)

**primary** · [Quentin Blomet and Paul Égré, 2024, ST and TS as Product and Sum](https://d-nb.info/1356351433/34) · Definitions 2.1–2.5, PDF p. 3.

**retain** · [`PhilLib.ManyValued.k3_strict_classical`](../PhilLib/Logic/ManyValued.lean#L223) · [Strict](Graph.html#PhilLib.ManyValued.k3_strict_classical) · [Guide](BeliefChange.md)

The strict standard requires full truth of the conclusion when all premises are fully true. Lean uses consistent pairs of support bits for this matrix. A gap refutes excluded middle and witnesses strictness for single conclusions.

**Competing reading**  Tolerating the middle value solely at the conclusion restores excluded middle. The same truth operations then give a different consequence relation.

<a id="review-lp"></a>

### [Logic of Paradox](Theories.md#topic-lp)

**primary** · [Quentin Blomet and Paul Égré, 2024, ST and TS as Product and Sum](https://d-nb.info/1356351433/34) · Definitions 2.3–2.7, PDF pp. 3–4.

**revise** · [`PhilLib.ManyValued.lp_strict_classical`](../PhilLib/Logic/ManyValued.lean#L229) · [Strict](Graph.html#PhilLib.ManyValued.lp_strict_classical) · [Guide](BeliefChange.md)

The article presents LP by tolerant satisfaction in the three-valued matrix. The original Lean comparison uses glut-permitting pairs, with explosion as a classical sequent refuted in LP. The representation change deserves its own proof.

**Competing reading**  Encoding the middle value as a gap requires reading tolerance as absence of negative support. Keeping the positive-support test on gaps instead validates explosion and yields K3.

**Revised comparison**  [`PhilLib.MixedStandards.tolerant_iff`](../PhilLib/Logic/MixedStandards.lean#L55) · [Equivalent](Graph.html#PhilLib.MixedStandards.tolerant_iff) · [Guide](MeaningReview.md)

<a id="review-classical"></a>

### [Classical propositional semantics](Theories.md#topic-classical)

**primary** · [Quentin Blomet and Paul Égré, 2024, ST and TS as Product and Sum](https://d-nb.info/1356351433/34) · Definitions 2.4–2.8 and discussion of ST validity, PDF pp. 3–5.

**revise** · [`PhilLib.ManyValued.union_strict_classical`](../PhilLib/Logic/ManyValued.lean#L255) · [Strict](Graph.html#PhilLib.ManyValued.union_strict_classical) · [Guide](BeliefChange.md)

The source distinguishes uniform from mixed standards. Lean separates classical consequence from the set-theoretic union of LP and K3 sequents. This union is neither a deductive closure nor the strict-to-tolerant standard.

**Competing reading**  Requiring strict truth for premises and only tolerant truth for the conclusion recovers classical consequence in this constant-free object language. This does not identify the metainferences.

**Revised comparison**  [`PhilLib.MixedStandards.st_iff`](../PhilLib/Logic/MixedStandards.lean#L76) · [Equivalent](Graph.html#PhilLib.MixedStandards.st_iff) · [Guide](MeaningReview.md)

<a id="review-quantified"></a>

### [Quantified modal logic](Theories.md#topic-quantified)

**primary** · [Ruth C. Barcan, 1946, A Functional Calculus of First Order Based on Strict Implication](https://www.informationphilosopher.com/solutions/philosophers/marcus/Barcan_Calculus.pdf) · PDF p. 3, axiom schema 11.

**qualify** · [`PhilLib.Quantified.barcan_iff`](../PhilLib/Logic/Quantified.lean#L49) · [Equivalent](Graph.html#PhilLib.Quantified.barcan_iff) · [Guide](Interactions.md)

Barcan’s existential-possibility schema motivates the dual universal-box direction. The characterization by decreasing domains is a separate semantic result for a common outer domain and all world-relative predicates.

**Competing reading**  Quantifying over all possible individuals at every world forces both directions even when an independent predicate of local existence varies. The converse to decreasing local existence would be lost.

<a id="review-branching"></a>

### [Branching time and future contingents](Theories.md#topic-branching)

**primary** · [Richmond H. Thomason, Truth After the Fact in Indeterminist Tense Logic (2007)](https://web.eecs.umich.edu/~rthomaso/documents/indeterminism/indettns.pdf) · March 24 manuscript, Definitions 2.2(2,4,5) and 2.3

**qualify** · [`PhilLib.Time.Examples.determinacy_strict_excludedMiddle`](../PhilLib/Logic/Time.lean#L396) · [Strict](Graph.html#PhilLib.Time.Examples.determinacy_strict_excludedMiddle) · [Guide](Time.md)

Thomason evaluates future claims along a history and uses all histories through the moment for unqualified truth. For node events at a fixed present, the Lean fork validates excluded middle along every history while histories disagree on eventual occurrence.

**Competing reading**  Moving the history quantifier inside a disjunction asks for agreement across histories. The fork can then refute the disjunction that was valid on each history separately.

<a id="review-modal-maps"></a>

### [Modal substitution and bounded morphisms](Theories.md#topic-modal-maps)

**primary** · [Andrew Bacon and Kit Fine, The Logic of Logical Necessity (2022 manuscript)](https://andrew-bacon.github.io/papers/The%20Logic%20of%20Logical%20Necessity.pdf) · Definition 5 and the preservation statement immediately following it, p. 9

**retain** · [`PhilLib.Modal.image_iff`](../PhilLib/Logic/SelectionMaps.lean#L80) · [Equivalent](Graph.html#PhilLib.Modal.image_iff) · [Guide](CoreRelations.md)

The map preserves truth at corresponding points for formulas built from preserved letters. Lean quantifies over a language whose entire valuation is respected, then lifts pointwise preservation to the image of the original model. The check concerns this formulation of the lemma, leaving historical priority open.

**Competing reading**  Requiring truth in the entire target needs coverage. An isolated target point outside the image can falsify an otherwise globally true atom.

<a id="review-monadic"></a>

### [Monadic quantification with equality](Theories.md#topic-monadic)

**primary** · [Bertrand Russell, 1905, On Denoting](https://www2.lawrence.edu/fast/ryckmant/On%20Denoting.pdf) · PDF p. 7, expansion of the author of Waverley predication.

**qualify** · [`PhilLib.Language.Monadic.relational_description`](../PhilLib/Language/FirstOrderBridge.lean#L70) · [Equivalent](Graph.html#PhilLib.Language.Monadic.relational_description) · [Guide](LogicP2.md)

The quantificational paraphrase supports this example. Preservation on embedding it in a relational syntax follows from PhilLib’s translation with unchanged unary assignments and ordinary equality.

**Competing reading**  Adding relation symbols to the description itself permits dependence on other individuals that the original unary restriction cannot express without parameters.

<a id="review-first-order"></a>

### [First-order logic](Theories.md#topic-first-order)

**primary** · [Solomon Feferman, What Kind of Logic Is Independence Friendly Logic?](https://math.stanford.edu/~feferman/papers/hintikka_iia.pdf) · p. 2, formulas (1)–(2) and the discussion of the first response

**retain** · [`PhilLib.Language.Monadic.quantifier_strict`](../PhilLib/Language/FirstOrderBridge.lean#L97) · [Strict](Graph.html#PhilLib.Language.Monadic.quantifier_strict) · [Guide](LogicP2.md)

In Feferman’s four-quantifier example the first existential move may depend on the initial universal choice. Lean isolates that pair of moves and uses equality on two objects to separate a uniform answer from a dependent one. It does not encode the full game.

**Competing reading**  On a singleton domain every dependent choice has a uniform witness. Strictness cannot be inferred for each domain.

<a id="review-intuitionistic"></a>

### [Intuitionistic logic](Theories.md#topic-intuitionistic)

**primary** · [Saul A. Kripke, Semantical Analysis of Intuitionistic Logic I (1965)](https://www.princeton.edu/~hhalvors/restricted/kripke_intuitionism.pdf) · Section 1, p. 94, indexed excerpt defining model structures and persistence

**qualify** · [`PhilLib.IPC.em_iff`](../PhilLib/Logic/Intuitionistic.lean#L107) · [Equivalent](Graph.html#PhilLib.IPC.em_iff) · [Guide](LogicP2.md)

The model has a distinguished point, reflexive transitive access and persistent atomic assignments. Lean tests excluded middle at all points using all persistent valuations. A principal upset detects any irreversible edge. Symmetry characterizes validity in this class.

**Competing reading**  On antisymmetric frames this amounts to the identity order. If valuations are instead forced to be constant, even strict growth cannot refute excluded middle.

<a id="review-relevance"></a>

### [Relevance logic](Theories.md#topic-relevance)

**primary** · [Greg Restall, 1993, Simplified Semantics for Relevant Logics (and Some of Their Rivals)](https://consequently.org/papers/simpsem.pdf) · Page 484, revised interpretation clause, and Section 6.1, PDF p. 26, involution for B.

**qualify** · [`PhilLib.Relevance.sharing_strict`](../PhilLib/Logic/Relevance.lean#L163) · [Strict](Graph.html#PhilLib.Relevance.sharing_strict) · [Guide](LogicCompletion.md)

Restall sets the ternary relation at the base point to the diagonal and requires an involutive star for B. Using these clauses in a constant-free language, Lean proves variable sharing necessary but insufficient for validity. It makes no claim about every relevant calculus.

**Competing reading**  Adding a truth constant that holds everywhere produces a valid implication from any atom to that constant, defeating the same unrestricted sharing criterion.

<a id="review-free"></a>

### [Free logic](Theories.md#topic-free)

**primary** · [Marcus Kracht and Oliver Kutz, The Semantics of Modal Predicate Logic I. Counterpart-Frames (2001)](https://www.inf.unibz.it/~okutz/resources/counterparts_2000.pdf) · September 3 manuscript, §2, Definitions 2.1 (E! 2) and 2.2, pp. 3–4

**qualify** · [`PhilLib.FO.Free.ui_iff`](../PhilLib/Logic/Free.lean#L118) · [Equivalent](Graph.html#PhilLib.FO.Free.ui_iff) · [Guide](LogicP2.md)

Kracht and Kutz guard instantiation by existence and treat identity in a variable-only language. Lean extends the test to terms. The converse recovers inner-domain membership using the matrix x ≠ t and outer-domain equality.

**Competing reading**  With no equality and predicates unable to distinguish an outsider from an insider, universal instantiation can hold for that outsider. The converse requires expressive resources.

<a id="review-linear-time"></a>

### [Linear temporal logic](Theories.md#topic-linear-time)

**primary** · [Giuseppe De Giacomo and Moshe Y. Vardi, 2013, Linear Temporal Logic and Linear Dynamic Logic on Finite Traces](https://www.cs.rice.edu/~vardi/papers/ijcai13.pdf) · Section 2, PDF p. 2, next-time operator and Last.

**retain** · [`PhilLib.LTL.next_strict`](../PhilLib/Logic/LinearTime.lean#L109) · [Strict](Graph.html#PhilLib.LTL.next_strict) · [Guide](LogicCompletion.md)

The paper’s next operator needs a successor. The proof compares it with dual weak next at live positions of finite traces with at least two instants. The final instant witnesses failure of the converse.

**Competing reading**  On an infinite trace with a successor everywhere, strong and weak next coincide. The strictness proof depends on the endpoint.

<a id="review-prior"></a>

### [Prior tense logic](Theories.md#topic-prior)

**primary** · [Frank Wolter, On Logics with Coimplication (1998)](https://cgi.csc.liv.ac.uk/~frank/publ/paper8.pdf) · §6, manuscript p. 15, definition of S4.t and tense frames

**retain** · [`PhilLib.Tense.converse_iff`](../PhilLib/Logic/Tense.lean#L36) · [Equivalent](Graph.html#PhilLib.Tense.converse_iff) · [Guide](LogicCompletion.md)

Wolter includes p → GPp and p → HFp and works with a quasi-order and its converse. PhilLib isolates the two interaction axioms. Their validity over all predicates forces independently given relations to be converses even without reflexivity or transitivity.

**Competing reading**  Keeping only one interaction axiom forces one inclusion of edges. The independently given reverse relation may still have extra edges.

<a id="review-conditional-calculi"></a>

### [Conditional proof systems](Theories.md#topic-conditional-calculi)

**primary** · [Andreas Herzig, 1996, SCAN and Systems of Conditional Logic](https://pure.mpg.de/rest/items/item_1825041_4/component/file_2578236/content?download=true) · RCK on PDF p. 8 and Sections 3.5.1–3.5.2, CK + ID and CK + CMP.

**retain** · [`PhilLib.CK.extensions_independent`](../PhilLib/Logic/ConditionalCalculus.lean#L176) · [Independent](Graph.html#PhilLib.CK.extensions_independent) · [Guide](LogicCompletion.md)

Herzig identifies success and inclusion of the actual antecedent world as separate constraints. The Lean MP axiom corresponds to CMP. Soundness and separating selection models prove independence of the two extended theorem sets.

**Competing reading**  Selecting just the nearest antecedent worlds under strong centering enforces both constraints together. The independent countermodels need the wider class of selections.

<a id="review-paraconsistent"></a>

### [Paraconsistent consequence](Theories.md#topic-paraconsistent)

**primary** · [Graham Priest, 2006, In Contradiction: A Study of the Transconsistent, second edition](https://eclass.uoa.gr/modules/document/file.php/PHILOSOPHY1048/Graham%20Priest%20-%20In%20Contradiction_%20A%20Study%20of%20the%20Transconsistent%20.pdf) · Section 6.1, PDF p. 106, material implication and modus ponens, referring to Section 5.2, Fact 3.

**revise** · [`PhilLib.ManyValued.detachment_conflict`](../PhilLib/Logic/Paraconsistency.lean#L85) · [Conflict](Graph.html#PhilLib.ManyValued.detachment_conflict) · [Guide](LogicCompletion.md)

Priest rejects the material conditional as a general account of implication because it fails detachment in LP. Lean proves a conflict with non-explosion across four specific value regimes. The new truth operation is an independent illustration, without attributing it to Priest.

**Competing reading**  A conditional that passes the consequent through when the antecedent has positive support and returns truth otherwise permits detachment in LP while retaining a counterexample to explosion.

**Revised comparison**  [`PhilLib.MixedStandards.detachable_strict`](../PhilLib/Logic/MixedStandards.lean#L164) · [Strict](Graph.html#PhilLib.MixedStandards.detachable_strict) · [Guide](MeaningReview.md)

<a id="review-lc"></a>

### [Gödel–Dummett logic](Theories.md#topic-lc)

**primary** · [Gemma Robles and José M. Méndez, A Note on Gödel-Dummet Logic LC (2021)](https://czasopisma.uni.lodz.pl/bulletin/article/download/10010/9719) · pp. 325 and 333–334, cyclic disjunctions and relational semantics

**qualify** · [`PhilLib.IPC.prelinearity_iff`](../PhilLib/Logic/Intuitionistic.lean#L120) · [Equivalent](Graph.html#PhilLib.IPC.prelinearity_iff) · [Guide](LogicP2.md)

The paper includes the two-formula case of its odd-indexed cycle schema, exactly prelinearity. Lean proves the frame test directly for that case using comparability above each node. The paper’s higher cyclic formulas and Dummett’s original matrix argument are outside this check.

**Competing reading**  With a least root, all points lie above it and become comparable. Without it two disconnected chains validate the schema despite global incomparability.

<a id="review-kc"></a>

### [Jankov logic](Theories.md#topic-kc)

**primary** · [V. A. Jankov, The Calculus of the Weak Law of Excluded Middle (1968, English translation)](https://doi.org/10.1070/IM1968v002n05ABEH000690) · Section 1, p. 997, indexed excerpt on the added axiom and algebraic models

**qualify** · [`PhilLib.IPC.weak_iff`](../PhilLib/Logic/Intuitionistic.lean#L139) · [Equivalent](Graph.html#PhilLib.IPC.weak_iff) · [Guide](LogicP2.md)

Jankov adds the disjunction of a negation and its double negation to intuitionistic logic. The indexed result supplies a relational characterization by local common extensions on preorders. This is a different semantic presentation from the algebraic one in the paper.

**Competing reading**  A finite rooted partial order with that property has a greatest point. The natural-number chain has common extensions without a greatest point, blocking the same conclusion in general.

<a id="review-goedel-modal"></a>

### [Gödel–McKinsey–Tarski translation](Theories.md#topic-goedel-modal)

**primary** · [Rodrigo Nicolau Almeida, 2024, Polyatomic Logics and Generalized Blok–Esakia Theory](https://pure.uva.nl/ws/files/310368946/exad043.pdf) · Definition 4.10 and Example 4.11, PDF p. 25, the GMT selector.

**retain** · [`PhilLib.IPC.stable`](../PhilLib/Logic/Goedel.lean#L67) · [Equivalent](Graph.html#PhilLib.IPC.stable) · [Guide](LogicP2.md)

Almeida treats the box as an idempotent selector in S4 and uses the fixed elements as the context for translation. Lean proves stability of every translated formula at the level of relational models, using persistence and reflexivity. This covers one part of the algebraic account.

**Competing reading**  Leaving atoms unboxed allows an atom true now to fail later. Stability of the translation already fails on that atom unless valuations persist independently.

<a id="source-epistemology"></a>

## Epistemology

<a id="review-agreement"></a>

### [Aumann agreement](Theories.md#topic-agreement)

**primary** · [Robert J. Aumann, 1976, Agreeing to Disagree](https://www.haverford.edu/sites/default/files/Aumann1976.pdf) · Pp. 1236–1237, informal definition of common knowledge and formal proposition on equal posteriors.

**retain** · [`PhilLib.Agreement.common_iff_all_levels`](../PhilLib/Epistemology/Agreement.lean#L168) · [Equivalent](Graph.html#PhilLib.Agreement.common_iff_all_levels) · [Guide](Agreement.md)

Aumann describes every finite iteration of mutual knowledge. The equivalence connects these levels to a closed event in the two-partition semantics. The common prior enters the separate agreement theorem.

**Competing reading**  Keep only first-order mutual knowledge of the reports. The six-state example permits different posteriors even with a common prior.

<a id="review-agm"></a>

### [AGM belief change](Theories.md#topic-agm)

**primary** · [Oliver Schulte, 2006, How Do the Harper and Levi Identities Constrain Belief Change?](https://www.cs.sfu.ca/~oschulte/files/pubs/identities.pdf) · Proposition 14, Corollary 15 and the proof of Proposition 14.

**qualify** · [`PhilLib.BeliefRevision.harper_levi_iff`](../PhilLib/Epistemology/BeliefRevision.lean#L85) · [Equivalent](Graph.html#PhilLib.BeliefRevision.harper_levi_iff) · [Guide](BeliefChange.md)

Schulte characterizes when Harper undoes Levi on contraction functions. Lean fixes an initial region and quantifies over arbitrary operations on predicates. It states inclusion explicitly alongside recovery. Double negation is extensional here.

**Competing reading**  Syntactic operators could return different belief sets for equivalent inputs. Without double-negation invariance the semantic cancellation step would need an extra hypothesis.

<a id="review-ranked"></a>

### [Ranked belief revision](Theories.md#topic-ranked)

**primary** · [Daniel Lehmann and Menachem Magidor, 1992, What Does a Conditional Knowledge Base Entail?](https://arxiv.org/pdf/cs/0202022) · Section 3.4, rule (12), and section 3.6, Definition 14 and Lemma 15.

**qualify** · [`PhilLib.Defeasible.rational_strict`](../PhilLib/Logic/Defeasible.lean#L165) · [Strict](Graph.html#PhilLib.Defeasible.rational_strict) · [Guide](LogicCompletion.md)

The paper distinguishes rational from cautious monotonicity and derives rational monotonicity for ranked models. The strict comparison ranges over regular choice functions, using an unranked smooth model for the converse failure.

**Competing reading**  Restrict both endpoints to the ranked choice functions of the library. The opposing witness disappears and both monotonicity conditions hold.

<a id="review-definability"></a>

### [Knowledge defined in terms of belief](Theories.md#topic-definability)

**primary** · [Joseph Y. Halpern, Dov Samet and Ella Segev, 2009, Defining Knowledge in Terms of Belief (The Modal Logic Perspective)](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Section 4.1, Theorem 4.1, and section 4.1.2 on S5 knowledge.

**qualify** · [`PhilLib.Epistemology.BeliefScope.definition_conflict`](../PhilLib/Epistemology/BeliefScope.lean#L318) · [Conflict](Graph.html#PhilLib.Epistemology.BeliefScope.definition_conflict) · [Guide](BeliefScope.md)

The published undefinability claim concerns a logic with two interaction axioms. The indexed result fixes nonfactive KD45 belief and ranges over compatible S4 expansions. It excludes an explicit belief-language formula together with negative introspection.

**Competing reading**  Factive belief collapses the interval of admissible relations. Knowledge can then be expressed by the belief box itself despite negative introspection.

<a id="review-closure"></a>

### [Epistemic closure](Theories.md#topic-closure)

**primary** · [Fred I. Dretske, 1970, Epistemic Operators](https://joelvelasco.net/teaching/4330/dretske70-epistemicoperators.pdf) · Pages 1016–1017, zoo example and the excluded mule consequence.

**qualify** · [`PhilLib.Skepticism.Paddock.closure_trilemma`](../PhilLib/Epistemology/Skepticism.lean#L152) · [Trilemma](Graph.html#PhilLib.Skepticism.Paddock.closure_trilemma) · [Guide](EpistemologyP2.md)

Dretske motivates a tension between a knowledge attribution and its recognized consequence. Lean uses modus ponens closure, includes the entailment in the admissible background and proves that each pair can hold.

**Competing reading**  Closure under competent deduction requires an actual inferential episode and retained justification. A subject who has made no such deduction need not satisfy the unconditional operator rule.

<a id="review-relevant"></a>

### [Relevant alternatives](Theories.md#topic-relevant)

**primary** · [David Lewis, 1996, Elusive Knowledge](https://joelvelasco.net/teaching/hum9/lewis96-elusiveknowledge.pdf) · Page 554, the proviso on properly ignoring uneliminated possibilities.

**qualify** · [`PhilLib.Skepticism.expansion_strict`](../PhilLib/Epistemology/Skepticism.lean#L79) · [Strict](Graph.html#PhilLib.Skepticism.expansion_strict) · [Guide](EpistemologyP2.md)

Lewis distinguishes proper ignoring from the mere absence of attention. The result requires inclusion of effective alternatives and a genuinely new world. The model supplies relevance externally.

**Competing reading**  If the additional possibility has already been eliminated by evidence, it contributes no new effective world and strict loss of attributed knowledge need not follow.

<a id="review-jtb"></a>

### [Justified true belief](Theories.md#topic-jtb)

**primary** · [Edmund L. Gettier, 1963, Is Justified True Belief Knowledge?](https://ifac.univ-nantes.fr/IMG/pdf/gettier.pdf) · Pages 121–122, Case I, the job and the ten coins.

**qualify** · [`PhilLib.FalseLemmas.augmentation_strict`](../PhilLib/Epistemology/FalseLemmas.lean#L156) · [Strict](Graph.html#PhilLib.FalseLemmas.augmentation_strict) · [Guide](EpistemologyP2.md)

The original case establishes the role of a justified false premise in arriving at a true conclusion. The comparison witnesses a strict strengthening of JTB by clean premises. It leaves the sufficiency of the fourth clause unresolved.

**Competing reading**  Treat justification as factive at the actual state. The false premise cannot satisfy the support rule and the two checks coincide in that restricted model.

<a id="review-knowability"></a>

### [Fitch knowability paradox](Theories.md#topic-knowability)

**primary** · [Frederic B. Fitch, 1963, A Logical Analysis of Some Value Concepts](https://www.scribd.com/document/391698279/Fitch-1963) · Pp. 137–139, assumptions on knowing, Theorems 1–2 and 4–5, scan transcription.

**revise** · [`PhilLib.Interactions.fitch_collapse`](../PhilLib/Logic/Interactions.lean#L66) · [Equivalent](Graph.html#PhilLib.Interactions.fitch_collapse) · [Guide](Interactions.md)

Theorem 4 concerns one agent. Theorem 5 takes a truth unknown to anyone at any date. Neither states the frame collapse. The focal Lean equivalence uses a shared reflexive relation and quantifies over all extensional propositions. The dated comparison isolates the change in the ignorance premise.

**Competing reading**  Fixing one date makes ignorance easier to satisfy. Later learning witnesses strict inclusion. With a world representing a complete history, existential aggregation over people and dates preserves factivity and conjunction elimination. The existential argument can then use a different truth as witness.

**Revised comparison**  [`PhilLib.Epistemology.dated_strict`](../PhilLib/Epistemology/Learning.lean#L169) · [Strict](Graph.html#PhilLib.Epistemology.dated_strict) · [Guide](KnowledgeReview.md)

<a id="review-epistemic"></a>

### [Relational knowledge and belief](Theories.md#topic-epistemic)

**primary** · [Joseph Y. Halpern, Dov Samet and Ella Segev, 2009, Defining Knowledge in Terms of Belief (The Modal Logic Perspective)](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf) · Frame characterizations for KD45 belief and S5 knowledge preceding section 3.

**retain** · [`PhilLib.Epistemology.s5_iff_factive_kd45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L66) · [Equivalent](Graph.html#PhilLib.Epistemology.s5_iff_factive_kd45) · [Guide](Interactions.md)

KD45 uses a serial, transitive and Euclidean relation. S5 uses an equivalence relation. The comparison proves the additional role of factivity on the same relation with every valuation available.

**Competing reading**  Distinct relations for knowledge and belief require bridge principles. Factivity of the knowledge relation alone need not make the belief relation reflexive.

<a id="review-pal"></a>

### [Public announcement logic](Theories.md#topic-pal)

**primary** · [Johan van Benthem, Jan van Eijck and Barteld Kooi, 2006, Logics of Communication and Change](https://archive.illc.uva.nl/ESSLLI2008/Materials/vanEijckvanDitmarsch/vanEijckvanDitmarsch.pdf) · Logics of Communication and Change, preprint section 1, p. 2, reduction axiom for individual knowledge.

**retain** · [`PhilLib.PublicAnnouncement.reduction`](../PhilLib/Epistemology/PublicAnnouncement.lean#L76) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.reduction) · [Guide](BeliefChange.md)

The reduction tests whether the announcement can be executed at each considered world. The proof restricts edges at both ends on a fixed carrier and evaluates the postcondition in that modified relation.

**Competing reading**  If a failed announcement is evaluated by an executable diamond, the vacuous truth branch disappears. The corresponding reduction needs an additional truth requirement.

<a id="review-tracking"></a>

### [Truth tracking](Theories.md#topic-tracking)

**primary** · [Robert Nozick, 1981, Philosophical Explanations, Knowledge excerpt](https://www.andrew.cmu.edu/user/kk3n/epistclass/nozick.pdf) · Ways and Methods, conditions (1)–(4) in the definition of knowledge via M.

**revise** · [`PhilLib.Epistemology.tracking_closure_conflict`](../PhilLib/Epistemology/Closure.lean#L58) · [Conflict](Graph.html#PhilLib.Epistemology.tracking_closure_conflict) · [Guide](Interactions.md)

Nozick conditions the counterfactuals on using the actual method. The zoo keeps a single observation map for every world. Its closure failure concerns that interpretation of the four conditions.

**Competing reading**  Select the closest alternatives among continued uses of the method. A switch at the nearest false world can remove an error or reveal a farther one, allowing either verdict to change.

**Revised comparison**  [`PhilLib.MethodTracking.independent`](../PhilLib/Epistemology/MethodTracking.lean#L119) · [Independent](Graph.html#PhilLib.MethodTracking.independent) · [Guide](KnowledgeReview.md)

<a id="review-safety"></a>

### [Safety](Theories.md#topic-safety)

**primary** · [Ernest Sosa, n.d., A Virtue Epistemology, Oxford handout](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf) · Sections 5 and 8 on basis-relative safety and aptness.

**revise** · [`PhilLib.Virtue.independent`](../PhilLib/Epistemology/Virtue.lean#L176) · [Independent](Graph.html#PhilLib.Virtue.independent) · [Guide](EpistemologyCompletion.md)

Sosa distinguishes a specified basis and argues for nonentailment in both directions. The indexed independence proof uses a fixed radius, universal absence of error in range and an adroit-performance restriction.

**Competing reading**  A belief acquired on another basis need not count against the original basis. Holding the radius fixed and restricting to uses of the basis strictly weakens the universal safety test.

**Revised comparison**  [`PhilLib.MethodTracking.safety_strict`](../PhilLib/Epistemology/MethodTracking.lean#L128) · [Strict](Graph.html#PhilLib.MethodTracking.safety_strict) · [Guide](KnowledgeReview.md)

<a id="review-false-lemmas"></a>

### [No false lemmas](Theories.md#topic-false-lemmas)

**primary** · [Michael Clark, 1963, Knowledge and Grounds (A Comment on Mr. Gettier’s Paper)](https://fenix.letras.ulisboa.pt/downloadFile/281582350893384/M.%20Clark%2C%20Knowledge%20and%20grounds.pdf) · Pages 46–48, condition (iv) and the further adaptation of the Jones example.

**qualify** · [`PhilLib.FalseLemmas.independent_checks`](../PhilLib/Epistemology/FalseLemmas.lean#L162) · [Independent](Graph.html#PhilLib.FalseLemmas.independent_checks) · [Guide](EpistemologyP2.md)

Clark considers the truth of grounds and difficulties for its sufficiency. Lean records premises actually used, which can include indirect ones. It varies the truth of those premises independently of a separate environmental alternatives test among JTB episodes.

**Competing reading**  Restrict grounds to immediate premises. A false premise earlier in a chain can then escape the truth test even when downstream reasoning depends on it.

<a id="review-causal-knowledge"></a>

### [Causal theory of knowledge](Theories.md#topic-causal-knowledge)

**primary** · [Alvin Goldman, 1967, A Causal Theory of Knowing](https://www.joelvelasco.net/teaching/4330/goldman67-causaltheory.pdf) · Pages 364–365, the intention, prediction and subsequent trip downtown.

**retain** · [`PhilLib.CausalKnowledge.directed_strict`](../PhilLib/Epistemology/CausalKnowledge.lean#L168) · [Strict](Graph.html#PhilLib.CausalKnowledge.directed_strict) · [Guide](EpistemologyCompletion.md)

Goldman allows an earlier intention to explain both a successful prediction and the later action. This supports the strict gap between an eligible directed path and allowing an eligible common cause. Eligibility and good reconstruction of inferences are inputs.

**Competing reading**  Demand that the very fact known initiate the process. The prediction witness is then excluded even when both branches are otherwise eligible.

<a id="review-reliabilism"></a>

### [Process reliabilism](Theories.md#topic-reliabilism)

**primary** · [Alvin Goldman, 1979, What Is Justified Belief?](https://www.andrew.cmu.edu/user/kk3n/epistclass/goldmanjust.pdf) · Discussion of process-type generality after (5) and conditional reliability principles (6A)–(6B).

**revise** · [`PhilLib.Reliability.generality`](../PhilLib/Epistemology/Reliability.lean#L149) · [Incomparable](Graph.html#PhilLib.Reliability.generality) · [Guide](EpistemologyP2.md)

The two classifications show why observed success depends on grain. A single unconditional rate covers only the noninferential calibration question. Goldman’s belief-dependent case also considers true inputs and the justification of actual premises.

**Competing reading**  Condition the reference class on true inputs and require justified actual premises for the inferential route. Pooled and conditional verdicts can diverge in either direction.

**Revised comparison**  [`PhilLib.InferenceReliability.independent`](../PhilLib/Epistemology/InferentialReliability.lean#L80) · [Independent](Graph.html#PhilLib.InferenceReliability.independent) · [Guide](KnowledgeReview.md)

<a id="review-virtue"></a>

### [Virtue epistemology](Theories.md#topic-virtue)

**primary** · [Ernest Sosa, n.d., A Virtue Epistemology, Oxford handout](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf) · Sections 1–3, the archer and the application of the three dimensions to belief.

**qualify** · [`PhilLib.Virtue.apt_strict`](../PhilLib/Epistemology/Virtue.lean#L169) · [Strict](Graph.html#PhilLib.Virtue.apt_strict) · [Guide](EpistemologyCompletion.md)

The source distinguishes success due to competence from success alongside competence. Lean requires a path in an explanatory graph and perfect accuracy of outputs in the specified normal cases. The rescue witness lacks the credit path.

**Competing reading**  Allow ordinary fallible competence. A reliable but occasionally mistaken performer can then pass the ability test, so normal conditions need no longer guarantee accuracy.

<a id="review-knowledge-first"></a>

### [Knowledge-first epistemology](Theories.md#topic-knowledge-first)

**primary** · [Timothy Williamson, 1997, Knowledge as Evidence](https://fitelson.org/epistemology/williamson.pdf) · P. 722 and note 11 on physical and mental duplication, and p. 732 on factivity.

**revise** · [`PhilLib.Evidence.evidence_trilemma`](../PhilLib/Epistemology/Evidence.lean#L118) · [Trilemma](Graph.html#PhilLib.Evidence.evidence_trilemma) · [Guide](EpistemologyP2.md)

Williamson identifies evidence with knowledge. PhilLib adds a pair agreeing in a narrow description while a truth known in one case fails in the other. Relative to that description, knowledge inclusion, evidence factivity and determination of evidence form a trilemma.

**Competing reading**  Williamson allows knowledge to contribute to a mental profile. Under E = K, adding knowledge to the description guarantees evidence determination even for the separating pair. The trilemma therefore supplies no general objection to mentalism.

**Revised comparison**  [`PhilLib.Evidence.enrichment_strict`](../PhilLib/Epistemology/EvidenceBase.lean#L57) · [Strict](Graph.html#PhilLib.Evidence.enrichment_strict) · [Guide](DerivationCases.md)

<a id="review-internalism"></a>

### [Epistemic internalism](Theories.md#topic-internalism)

**primary** · [Earl Conee and Richard Feldman, 2001, Internalism Defended](https://joelvelasco.net/teaching/4330/FeldmanConee_InternalismDefended.pdf) · Opening distinction between accessibilism and mentalism, especially the supervenience statement M.

**qualify** · [`PhilLib.Reliability.access_strict`](../PhilLib/Epistemology/Reliability.lean#L103) · [Strict](Graph.html#PhilLib.Reliability.access_strict) · [Guide](EpistemologyP2.md)

The authors distinguish reflective access from dependence on mental life. The strict implication concerns two profiles with mental determination of access and at least one hidden mental difference. It is a result about verdict invariance.

**Competing reading**  If every mental difference is accessible, mutual determination of the two profiles makes the conditions equivalent. Requiring actual access would introduce a further condition.

<a id="review-externalism"></a>

### [Epistemic externalism](Theories.md#topic-externalism)

**primary** · [Alvin Goldman, 1979, What Is Justified Belief?](https://www.andrew.cmu.edu/user/kk3n/epistclass/goldmanjust.pdf) · Objections to historical reliabilism, discussion of a benevolent demon and alternative worlds for assessing reliability.

**qualify** · [`PhilLib.Reliability.demon_conflict`](../PhilLib/Epistemology/Reliability.lean#L142) · [Conflict](Graph.html#PhilLib.Reliability.demon_conflict) · [Guide](EpistemologyP2.md)

Goldman distinguishes possible assessment environments and discusses a benevolent demon. The formal witness instead degrades output reliability in one of two environments while holding the internal profile fixed. Its threshold of three quarters is illustrative.

**Competing reading**  Assess the process in a common reference environment across duplicates. Their calibration scores could coincide and the argument for incompatible verdicts would lose its witness.

<a id="review-foundationalism"></a>

### [Epistemic foundationalism](Theories.md#topic-foundationalism)

**primary** · [Laurence BonJour, 1978, Can Empirical Knowledge Have a Foundation?](https://joelvelasco.net/teaching/4330/bonjour78-canempiricalknowledge.pdf) · Pages 3–5, account of basic beliefs and the modest version of strong foundationalism.

**qualify** · [`PhilLib.Regress.termination_strict`](../PhilLib/Epistemology/Regress.lean#L114) · [Strict](Graph.html#PhilLib.Regress.termination_strict) · [Guide](EpistemologyP2.md)

BonJour reconstructs and then criticizes a foundationalist position. The formal result compares termination of every offered chain with existence of at least one finite path to a basic node per claim. Neither path condition confers warrant by itself.

**Competing reading**  Require that the actual justificatory dependence of each belief end in noninferential support. A branch leading to a basic node would not vindicate an agent who relies on the other, circular branch.

<a id="review-coherentism"></a>

### [Epistemic coherentism](Theories.md#topic-coherentism)

**primary** · [Laurence BonJour, 1976, The Coherence Theory of Empirical Knowledge](https://bigfatgenius.com/3340/Bonjour%20-%20Coherence%20Theory%20of%20Empirical%20Knowledge.pdf) · Page 288, discussion of systematic connections and the inadequacy of consistency alone.

**qualify** · [`PhilLib.Coherence.coherence_strict`](../PhilLib/Epistemology/Coherence.lean#L110) · [Strict](Graph.html#PhilLib.Coherence.coherence_strict) · [Guide](EpistemologyP2.md)

BonJour requires connections among beliefs beyond their mutual consistency. The model chooses the strong test that each member follows from the remainder of a consistent family. Strictness is established for this particular deductive surrogate.

**Competing reading**  Allow probabilistic or explanatory reinforcement. Two propositions can support one another without entailing one another, and deletion can change the set of admitted worlds.

<a id="review-infinitism"></a>

### [Epistemic infinitism](Theories.md#topic-infinitism)

**primary** · [Peter D. Klein, 1999, Human Knowledge and the Infinite Regress of Reasons](https://bigfatgenius.com/4340/Klein-Human_Knowledge_and_the_Infinite_Regress_of_Reasons.pdf) · Pages 298–299, the anti-circularity and anti-arbitrariness principles PAC and PAA.

**qualify** · [`PhilLib.Regress.infinite_of_nonrepetition`](../PhilLib/Epistemology/Regress.lean#L174) · [Implies](Graph.html#PhilLib.Regress.infinite_of_nonrepetition) · [Guide](EpistemologyP2.md)

Klein asks for available further reasons without circular ancestry. In the reason network every nonbasic claim has a successor, and the proof uses choice to construct an endless fresh path. It does not require an actually completed performance.

**Competing reading**  Demand only that each finite challenge can be extended somewhere with no coherent sequence fixed across challenges. Arbitrarily long finite paths alone need not yield an infinite branch in an infinitely branching tree.

<a id="review-contextualism"></a>

### [Epistemic contextualism](Theories.md#topic-contextualism)

**primary** · [Stewart Cohen, Contextualism Defended, second edition (2014)](https://fitelson.org/epistemology/text_ch3.pdf) · Section 1, printed pp. 69–71, zebra and disguised mule, skeptical triad (1)–(3).

**qualify** · [`PhilLib.Skepticism.Paddock.scrutiny_strict`](../PhilLib/Epistemology/Skepticism.lean#L141) · [Strict](Graph.html#PhilLib.Skepticism.Paddock.scrutiny_strict) · [Guide](EpistemologyP2.md)

Cohen uses the zebra and disguised mule to discuss shifting epistemic standards. Here the attributor adds a live possibility while the subject’s belief and normal-support profiles remain fixed. Strict loss follows for this particular shift.

**Competing reading**  Subject-sensitive invariantism could change the conditions with the subject’s practical stakes. Raising a possibility only in a distant attributor’s conversation need not affect the verdict.

<a id="review-evidentialism"></a>

### [Evidentialism](Theories.md#topic-evidentialism)

**primary** · [Richard Feldman and Earl Conee, 1985, Evidentialism](https://joelvelasco.net/teaching/5311/feldmanconee85-evidentialism.pdf) · Page 15, EJ and the examples of belief and suspension of judgment.

**qualify** · [`PhilLib.Evidence.based_iff`](../PhilLib/Epistemology/Basing.lean#L34) · [Equivalent](Graph.html#PhilLib.Evidence.based_iff) · [Guide](CoreRelations.md)

EJ relates a fitting doxastic attitude to possessed evidence. The library models a binary justification predicate and adds holding and basing. Its equivalence universally quantifies over standards that supervene on evidence. It does not identify a correct standard of fit.

**Competing reading**  Fix a particular standard. Differences in proper basing outside the range of fitting attitudes may then leave the combined verdict unchanged despite failure of basing supervenience.

<a id="review-skepticism"></a>

### [Skeptical arguments](Theories.md#topic-skepticism)

**primary** · [Stewart Cohen, Contextualism Defended, second edition (2014)](https://fitelson.org/epistemology/text_ch3.pdf) · Section 1, printed pp. 69–71, zebra and disguised mule, skeptical triad (1)–(3).

**retain** · [`PhilLib.Skepticism.Paddock.skeptical_argument`](../PhilLib/Epistemology/Skepticism.lean#L122) · [Implies](Graph.html#PhilLib.Skepticism.Paddock.skeptical_argument) · [Guide](EpistemologyP2.md)

The source presents this as a paradox to resolve. With recognized implication, static closure and ignorance of the denial within one assessment, the skeptical consequence follows. Its premises remain contestable.

**Competing reading**  A Moorean can keep the ordinary claim and closure, thereby rejecting ignorance of the skeptical denial. Allowing two attribution contexts can also block the single-context inference.

<a id="review-credence"></a>

### [Bayesian epistemology](Theories.md#topic-credence)

**primary** · [John G. Kemeny, 1955, Fair Bets and Inductive Probabilities](https://fitelson.org/probability/kemeny.pdf) · Sections 1–2 on fairness and the contrast between Theorems 1 and 2.

**qualify** · [`PhilLib.Credence.dutch_iff`](../PhilLib/Epistemology/DutchBook.lean#L159) · [Equivalent](Graph.html#PhilLib.Credence.dutch_iff) · [Guide](EpistemologyCompletion.md)

Kemeny distinguishes fairness from strict fairness. The library proves both directions of the sure-loss test for unconditional rational quotes on complete finite spaces, assuming two-sided trading in repeatable unit tickets. It leaves conditional bets outside this equivalence.

**Competing reading**  Exclude portfolios with no gain anywhere and loss somewhere. This stronger constraint also rejects zero-priced possible singletons, which ordinary finite coherence permits.

<a id="review-testimony"></a>

### [Epistemology of testimony](Theories.md#topic-testimony)

**primary** · [Jennifer Lackey, 2017, The Epistemology of Testimony and Religious Belief](https://philor.org/wp-content/uploads/2022/08/Lackey-Jennifer.-The-Epistemology-of-Testimony-and-Religious-Belief.pdf) · Chapter 13, p. 206, objection to the necessity part of the transmission view.

**qualify** · [`PhilLib.Testimony.teacher`](../PhilLib/Epistemology/Testimony.lean#L124) · [Separates](Graph.html#PhilLib.Testimony.teacher) · [Guide](EpistemologyCompletion.md)

Lackey describes reliable teaching by a speaker who does not believe the proposition. The countermodel assigns knowledge to the student and denies speaker belief. Positive prior reasons are supplied, so the verdict isolates failure of a speaker condition.

**Competing reading**  Trace the chain to the sources of the teacher’s notes. A transmission principle requiring an earlier knowledgeable source rather than immediate speaker knowledge could survive this case.

<a id="review-self-knowledge"></a>

### [Externalism and self-knowledge](Theories.md#topic-self-knowledge)

**primary** · [Michael McKinsey, 1991, Anti-Individualism and Privileged Access](https://philarchive.org/archive/MCKAAP) · Pages 9–12, privileged access, thesis (B) and the Oscar case.

**qualify** · [`PhilLib.Armchair.four_way`](../PhilLib/Epistemology/Armchair.lean#L139) · [MinimalConflict](Graph.html#PhilLib.Armchair.four_way) · [Guide](EpistemologyP2.md)

McKinsey formulates a tension between first-person access and dependence on the environment. Lean makes availability of the environmental implication and closure independent premises. Minimality is proved over an explicitly factive background, with no general derivation of armchair access to that implication.

**Competing reading**  Keep privileged access to the thought while denying armchair access to its external precondition. A metaphysical dependence can hold without supplying a premise for the armchair deduction.

<a id="source-language"></a>

## Philosophy of language

<a id="review-presupposition"></a>

### [Presuppositional descriptions](Theories.md#topic-presupposition)

**primary** · [P. F. Strawson, 1950, On Referring](https://semantics.uchicago.edu/kennedy/classes/f09/semprag1/strawson50.pdf) · Page 330, the response to the present king utterance.

**qualify** · [`PhilLib.Language.negation_agreement`](../PhilLib/Language/Descriptions.lean#L43) · [Equivalent](Graph.html#PhilLib.Language.negation_agreement) · [Guide](Interactions.md)

Strawson discusses failure to make a true or false assertion on a particular occasion. The equivalence of two negations exactly under uniqueness uses a stronger, uniform semantic gap policy in Lean.

**Competing reading**  If context supplies a salient referent among many, the contextualized utterance can be true or false even though the unqualified predicate fails uniqueness.

<a id="review-scope"></a>

### [De re and de dicto descriptions](Theories.md#topic-scope)

**primary** · [Saul A. Kripke, 1980, Naming and Necessity](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Lecture I, note 25 on the teacher of Alexander, p. 62.

**revise** · [`PhilLib.Language.Description.scope_iff_rigid`](../PhilLib/Language/Descriptions.lean#L85) · [Equivalent](Graph.html#PhilLib.Language.Description.scope_iff_rigid) · [Guide](Interactions.md)

The example supports a modal scope distinction. The converse from scope agreement to rigidity assumes a unique bearer everywhere, all world-indexed predicates and unrestricted access.

**Competing reading**  Quantifying only over accessible worlds can hide a change of bearer on another component. Requiring designation at each accessible point adds an existence condition.

**Revised comparison**  [`PhilLib.Language.PartialDesignation.required_iff`](../PhilLib/Language/PartialDesignation.lean#L59) · [Equivalent](Graph.html#PhilLib.Language.PartialDesignation.required_iff) · [Guide](MeaningReview.md)

<a id="review-rigid"></a>

### [Rigid designation](Theories.md#topic-rigid)

**primary** · [Saul A. Kripke, 1980, Naming and Necessity](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Lecture I, pp. 48–49 on Nixon and possible nonexistence.

**revise** · [`PhilLib.Language.Character.rigidity_constant_independent`](../PhilLib/Language/Character.lean#L87) · [Independent](Graph.html#PhilLib.Language.Character.rigidity_constant_independent) · [Guide](LangRelations.md)

Kripke allows the bearer to be contingent. Independence of rigidity from character constancy is a two-axis result for total maps in PhilLib. Total denotation carries no information about existence.

**Competing reading**  A semantics leaving a term without a bearer where its object is absent can preserve identity across jointly defined worlds while failing persistence of designation.

**Revised comparison**  [`PhilLib.Language.PartialDesignation.disappearance`](../PhilLib/Language/PartialDesignation.lean#L83) · [Strict](Graph.html#PhilLib.Language.PartialDesignation.disappearance) · [Guide](MeaningReview.md)

<a id="review-sense"></a>

### [Sense and reference](Theories.md#topic-sense)

**primary** · [Gottlob Frege, 1892, On Sense and Reference, translated by Max Kölbel](https://www.ub.edu/grc_logos/wp-content/uploads/files_publication/1263459298-Sense%26Reference.pdf) · PDF pp. 3–4, the two names of Venus and indirect reference.

**qualify** · [`PhilLib.Language.guise_strict`](../PhilLib/Language/Boundaries.lean#L22) · [Strict](Graph.html#PhilLib.Language.guise_strict) · [Guide](CoreRelations.md)

The same referent may be presented in different ways. Strictness compares tests factoring through Venus with arbitrary tests on the presentation tokens, whose identity is finer than sameness of sense.

**Competing reading**  Identifying two distinct expressions as synonymous would block the witness if they were the only distinct presentations of a referent.

<a id="review-descriptions"></a>

### [Russellian descriptions](Theories.md#topic-descriptions)

**primary** · [Bertrand Russell, 1905, On Denoting](https://www2.lawrence.edu/fast/ryckmant/On%20Denoting.pdf) · PDF p. 7, analysis of the author of Waverley.

**retain** · [`PhilLib.Language.Monadic.positive_iff`](../PhilLib/Language/DescriptionSyntax.lean#L89) · [Equivalent](Graph.html#PhilLib.Language.Monadic.positive_iff) · [Guide](Semantics.md)

The positive analysis combines existence, uniqueness and predication. The monadic formula realizes those three requirements using identity at a fixed interpretation.

**Competing reading**  Taking existence as presupposed changes negative and embedded uses, although the positive truth condition may agree.

<a id="review-liar"></a>

### [Liar paradox and semantic fixed points](Theories.md#topic-liar)

**primary** · [Alfred Tarski, 1944, The Semantic Conception of Truth and the Foundations of Semantics](https://inters.org/files/tarski1944.pdf) · Sections 7–8 on the liar and semantic closure.

**qualify** · [`PhilLib.Truth.liar_trilemma`](../PhilLib/Language/Truth.lean#L50) · [Trilemma](Graph.html#PhilLib.Truth.liar_trilemma) · [Guide](Interactions.md)

Tarski derives inconsistency under classical assumptions. PhilLib separates exhaustive support from consistency and makes self-denial a fixed-point equation. Pairwise compatibility uses an expanded four-value space.

**Competing reading**  A typed object language blocks the self-ascription. A partial account can solve the equation with a gap while rejecting exhaustiveness.

<a id="review-supervaluation"></a>

### [Supervaluationism](Theories.md#topic-supervaluation)

**primary** · [Bas C. van Fraassen, 1966, Singular Terms, Truth-Value Gaps, and Free Logic](https://homepages.uc.edu/~martinj/History_of_Logic/Aristotle/De_interpretatione/van-fraassen-gaps-and-singular-terms.pdf) · Definition 10, PDF p. 8 on all classical valuations over a model.

**qualify** · [`PhilLib.Vagueness.disjunction_strict`](../PhilLib/Language/Vagueness.lean#L64) · [Strict](Graph.html#PhilLib.Vagueness.disjunction_strict) · [Guide](Interactions.md)

The universal valuation clause motivates supertruth. PhilLib applies it to arbitrary precisifications of a vague proposition. The disjunction separation is an application, with no theory of admissibility taken from Fine.

**Competing reading**  If precisifications all agree on both disjuncts, each supertrue disjunction has a supertrue disjunct. The borderline counterexample depends on allowing disagreement.

<a id="review-sorites"></a>

### [Sorites arguments](Theories.md#topic-sorites)

**primary** · [Crispin Wright, 1975, On the Coherence of Vague Predicates](https://crispinjwright.com/wp-content/uploads/2019/04/wright-1975-on-the-coherence-of-vague-predicates.pdf) · PDF pp. 10–14 on tolerance to marginal change.

**qualify** · [`PhilLib.Vagueness.sorites_minimal`](../PhilLib/Language/Boundaries.lean#L46) · [MinimalConflict](Graph.html#PhilLib.Vagueness.sorites_minimal) · [Guide](CoreRelations.md)

Wright motivates the importance of small changes. The minimal conflict uses exact forward propagation over a finite, nonempty chain and treats all steps together as one removable commitment.

**Competing reading**  A tolerance policy preserving approximate confidence can lose a little at each step. It need not transport categorical truth to the endpoint.

<a id="review-direct-reference"></a>

### [Direct reference](Theories.md#topic-direct-reference)

**primary** · [David Kaplan, 1989, Demonstratives](https://andrewmbailey.com/kap/Kaplan1989D.pdf) · Section IV, pp. 492–495, especially rigid descriptive example (1).

**retain** · [`PhilLib.Language.Character.direct_strict`](../PhilLib/Language/Character.lean#L73) · [Strict](Graph.html#PhilLib.Language.Character.direct_strict) · [Guide](LangRelations.md)

Kaplan distinguishes contribution of an object from a description with constant denotation. The strict implication follows in the tagged model with a context witness. Its strictness depends on retaining those tags.

**Competing reading**  If contributions are identified whenever their intensions agree, the singleton description and the object become indistinguishable by this test.

<a id="review-names"></a>

### [Causal-historical theory of names](Theories.md#topic-names)

**primary** · [Saul A. Kripke, 1980, Naming and Necessity](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf) · Lecture II, pp. 81–82 on Feynman and pp. 96–97 on baptism and borrowing.

**qualify** · [`PhilLib.Language.Transmission.mistaken_borrower`](../PhilLib/Language/Transmission.lean#L124) · [Conflict](Graph.html#PhilLib.Language.Transmission.mistaken_borrower) · [Guide](LangRelations.md)

The acquisition story permits a borrower to refer without adequate identifying knowledge. This conflict uses a stipulated reference-preserving edge and a rival requiring the borrower’s own uniquely identifying description.

**Competing reading**  A causal description referring back to the source, or a link used to rename someone, evades the fixed two-use conflict.

<a id="review-semantic-externalism"></a>

### [Semantic externalism](Theories.md#topic-semantic-externalism)

**primary** · [Hilary Putnam, 1975, The Meaning of “Meaning”, excerpt](https://courses.edx.org/asset-v1%3AMITx%2B24.09x%2B3T2015%2Btype%40asset%2Bblock/16_putnam_meaning_of__meaning_.pdf) · PDF pp. 4–5, Oscar and his Twin Earth counterpart in 1750.

**retain** · [`PhilLib.Language.Externalism.twin_conflict`](../PhilLib/Language/Externalism.lean#L107) · [Conflict](Graph.html#PhilLib.Language.Externalism.twin_conflict) · [Guide](LangRelations.md)

The argument compares narrow duplicates with different extensions. In PhilLib the extension and state identities are data. Their conflict with narrow determination of meaning assumes that meaning determines extension across uses.

**Competing reading**  Treat extension as a joint function of narrow content and environment. Matching narrow content then allows different extensions without contradiction.

<a id="review-kaplan"></a>

### [Indexicals and demonstratives](Theories.md#topic-kaplan)

**primary** · [David Kaplan, 1989, Demonstratives](https://andrewmbailey.com/kap/Kaplan1989D.pdf) · Discussion of (6) and (8), PDF pp. 28–29, I am here now.

**retain** · [`PhilLib.Language.Character.contingent_atUse`](../PhilLib/Language/Character.lean#L125) · [Strict](Graph.html#PhilLib.Language.Character.contingent_atUse) · [Guide](LangRelations.md)

Kaplan distinguishes truth at every proper context from necessity of the content. The two-point diagonal illustrates that distinction in a fixed structure with identity as its actual-circumstance map.

**Competing reading**  If each content is evaluated only at its own circumstance, diagonal truth and truth over all admitted evaluations coincide.

<a id="review-compositional"></a>

### [Compositionality](Theories.md#topic-compositional)

**primary** · [David Kaplan, 1989, Demonstratives](https://andrewmbailey.com/kap/Kaplan1989D.pdf) · PDF pp. 26–27, compositional principles (F1) and (F2).

**qualify** · [`PhilLib.Language.Projection.substitution_iff`](../PhilLib/Language/ProjectionSyntax.lean#L55) · [Equivalent](Graph.html#PhilLib.Language.Projection.substitution_iff) · [Guide](LangRelations.md)

Kaplan motivates dependence of complex character on its parts. The Lean converse recovering equality from replacement tests is specific to positive observations with a hole and its negation in the projection grammar.

**Competing reading**  Remove negated tests and positive support alone may fail to distinguish falsity from a gap. Character across contexts also requires a richer equality than local support.

<a id="review-truth-conditional"></a>

### [Truth-conditional semantics](Theories.md#topic-truth-conditional)

**primary** · [Donald Davidson, 1967, Truth and Meaning](https://www.uh.edu/~garson/Truth%20and%20Meaning.pdf) · PDF pp. 7–8 on recursion and Tarski’s Convention T.

**qualify** · [`PhilLib.Language.TruthConditions.recursive_iff`](../PhilLib/Language/TruthConditions.lean#L58) · [Equivalent](Graph.html#PhilLib.Language.TruthConditions.recursive_iff) · [Guide](LanguageCompletion.md)

A recursive truth theory motivates the assignment of sentence conditions from parts. The equivalence here is uniqueness on a fixed propositional grammar, given atomic verdicts and classical truth functions.

**Competing reading**  Alternative atomic interpretations can fit all observations at a sampled circumstance while differing elsewhere. The recursion theorem supplies no empirical identification of the interpretation.

<a id="review-speech"></a>

### [Speech act theory](Theories.md#topic-speech)

**primary** · [John R. Searle, 1976, A Classification of Illocutionary Acts](https://pdfcoffee.com/searle-j-a-classification-of-illocutionary-acts-pdf-free.html) · Dimension (5) of variation, the general and the private, with the cross-reference to preparatory conditions.

**revise** · [`PhilLib.Language.SpeechActs.command_strict`](../PhilLib/Language/SpeechActs.lean#L95) · [Strict](Graph.html#PhilLib.Language.SpeechActs.command_strict) · [Guide](LanguageCompletion.md)

Searle treats relative status as relevant to classifying a directive and describes the examples probabilistically. Lean turns authority into a necessary condition for commands and holds the remaining tests fixed. The resulting strict implication compares these tests, without reclassifying every command as a request.

**Competing reading**  Requiring the hearer to recognize force and content adds uptake. An authorized and sincere command may be taken for a request even when the action is carried out.

**Revised comparison**  [`PhilLib.Language.Uptake.uptake_strict`](../PhilLib/Language/Uptake.lean#L88) · [Strict](Graph.html#PhilLib.Language.Uptake.uptake_strict) · [Guide](MeaningReview.md)

<a id="review-grice"></a>

### [Gricean implicature](Theories.md#topic-grice)

**primary** · [H. P. Grice, 1975, Logic and Conversation](https://lawandlogic.org/wp-content/uploads/2018/07/grice1975logic-and-conversation.pdf) · PDF pp. 4–5, maxims of Quantity and Quality.

**qualify** · [`PhilLib.Language.Implicature.strong_strict`](../PhilLib/Language/Implicature.lean#L156) · [Strict](Graph.html#PhilLib.Language.Implicature.strong_strict) · [Guide](LanguageCompletion.md)

Grice motivates reasoning about informativeness and evidence. The ordering of strong and weak exclusion is deduced from a nonempty possibility set in PhilLib, without deriving a scalar inference from cooperation alone.

**Competing reading**  Assuming the speaker has settled the stronger alternative makes weak and strong exclusion equivalent. Ignorance makes the converse fail.

<a id="review-inferentialism"></a>

### [Semantic inferentialism](Theories.md#topic-inferentialism)

**primary** · [Robert B. Brandom, 2000, Articulating Reasons](https://pages.jh.edu/rrynasi1/HealeySeminar/literature/Brandom2000ArticulatingReasons.pdf) · Chapter 1, section V on material inference, PDF p. 63.

**revise** · [`PhilLib.Language.InferentialRole.representation`](../PhilLib/Language/InferentialRole.lean#L79) · [Equivalent](Graph.html#PhilLib.Language.InferentialRole.representation) · [Guide](LanguageCompletion.md)

Material inferential connections can determine a conceptual role. The principal-theory representation reconstructs only a preorder of single-premise licenses. It does not recover joint commitments from that preorder.

**Competing reading**  A practice licensing c only from a and b together agrees with the unary fragment but differs on the pair. Quantifying over all closed sets recovers these extra licenses given generalized cut.

**Revised comparison**  [`PhilLib.Language.MaterialInference.jointly_strict`](../PhilLib/Language/MaterialInference.lean#L101) · [Strict](Graph.html#PhilLib.Language.MaterialInference.jointly_strict) · [Guide](MeaningReview.md)

<a id="review-tarski"></a>

### [Tarskian truth](Theories.md#topic-tarski)

**primary** · [Alfred Tarski, 1944, The Semantic Conception of Truth and the Foundations of Semantics](https://inters.org/files/tarski1944.pdf) · Sections 4, 9 and 12 on the T-equivalences, metalanguage and adequacy.

**qualify** · [`PhilLib.Language.Tarski.adequate_iff`](../PhilLib/Language/Tarski.lean#L46) · [Equivalent](Graph.html#PhilLib.Language.Tarski.adequate_iff) · [Guide](LanguageCompletion.md)

Tarski asks that a definition imply every appropriate T-instance. The Lean theorem is extensional uniqueness under all instances at one valuation in a typed propositional fragment.

**Competing reading**  Derivability in a particular formal metatheory or a quantified satisfaction definition needs coding and proof theory beyond the extensional test.

<a id="review-kripke-truth"></a>

### [Kripke fixed-point theory of truth](Theories.md#topic-kripke-truth)

**primary** · [Saul A. Kripke, 1975, Outline of a Theory of Truth](https://www.impan.pl/~kz/truthseminar/Kripke_Outline.pdf) · pp. 704–706, limit construction, minimality and groundedness.

**qualify** · [`PhilLib.Language.FixedPointTruth.grounded_iff`](../PhilLib/Language/FixedPointTruth.lean#L200) · [Equivalent](Graph.html#PhilLib.Language.FixedPointTruth.grounded_iff) · [Guide](LanguageCompletion.md)

Kripke defines groundedness at the least fixed point and allows ordinal stages. The finite-stage biconditional uses continuity of a grammar in which each expression has finite syntax and no quantifiers over names.

**Competing reading**  A universal sentence over infinitely many individually grounded reports may first receive support after their limit. The proof of a joint finite stage no longer applies.

<a id="review-revision-truth"></a>

### [Revision theory of truth](Theories.md#topic-revision-truth)

**primary** · [P. D. Welch, 2001, On Gupta-Belnap Revision Theories of Truth, Kripkean Fixed Points, and the Next Stable Set](https://people.maths.bris.ac.uk/~mapdw/bslgb.pdf) · PDF pp. 9 and 13, stably categorical sentences and discussion immediately before Theorem 6.3.

**qualify** · [`PhilLib.Language.RevisionTruth.agreed_strict`](../PhilLib/Language/RevisionTruth.lean#L166) · [Strict](Graph.html#PhilLib.Language.RevisionTruth.agreed_strict) · [Guide](LanguageCompletion.md)

Welch distinguishes agreement across all starting hypotheses from studying stability relative to each hypothesis. Lean proves strictness for natural-number iterations with Boolean verdicts. Welch’s varied transfinite sequences and their complexity are outside the model.

**Competing reading**  A truth-teller keeps its initial assignment on successor runs. A transfinite revision policy can impose constraints at limits that the present recurrence does not express.

<a id="source-metaphysics"></a>

## Metaphysics

<a id="review-atomism"></a>

### [Mereological atomism and gunk](Theories.md#topic-atomism)

**primary** · [Theodore Sider, 1993, Van Inwagen and the Possibility of Gunk](https://www.tedsider.org/papers/gunk.pdf) · Manuscript p. 2, definition of atomless gunk and the example of points.

**retain** · [`PhilLib.Mereology.gunk_iff_no_atom`](../PhilLib/Metaphysics/Atomism.lean#L56) · [Equivalent](Graph.html#PhilLib.Mereology.gunk_iff_no_atom) · [Guide](Bridges.md)

Sider defines gunk by the absence of atomic parts. The equivalence translates this local condition into a further proper part for each part, including the whole under reflexive parthood.

**Competing reading**  Infinite divisibility along one chosen sequence allows an atom elsewhere. That weaker criterion loses the equivalence.

<a id="review-but-for"></a>

### [Counterfactual dependence](Theories.md#topic-but-for)

**primary** · [Joseph Y. Halpern, 2015, A Modification of the Halpern-Pearl Definition of Causality](https://arxiv.org/pdf/1505.00162) · Section 2, AC1 and the introduction of the but-for test before AC2(a).

**retain** · [`PhilLib.Causation.butFor_equivalent_intervention`](../PhilLib/Metaphysics/Causation.lean#L48) · [Equivalent](Graph.html#PhilLib.Causation.butFor_equivalent_intervention) · [Guide](Bridges.md)

The positive candidate and effect must occur. Removing the candidate while fixing the actual second input is precisely the indexed intervention on this two-input table.

**Competing reading**  A second input downstream of the candidate would have to be recomputed for an ordinary intervention. Holding it fixed can suppress a mediated effect.

<a id="review-contingency"></a>

### [Causation under contingencies](Theories.md#topic-contingency)

**primary** · [Joseph Y. Halpern, 2015, A Modification of the Halpern-Pearl Definition of Causality](https://arxiv.org/pdf/1505.00162) · Section 2, AC2(a), AC2(b), AC2(am) and minimality AC3.

**revise** · [`PhilLib.Causation.Examples.butFor_strict_contingent`](../PhilLib/Metaphysics/Causation.lean#L164) · [Strict](Graph.html#PhilLib.Causation.Examples.butFor_strict_contingent) · [Guide](Bridges.md)

An exposed contrast can survive overdetermination. The old criterion permitted nonactual background settings and did not distinguish singleton dependence from participation in a minimal conjunction.

**Competing reading**  Under actual-value fixing, the redundant disjunction has a joint cause. With three settings a separate disabling value can destroy minimality even while another setting exposes a difference.

**Revised comparison**  [`PhilLib.CauseMembership.three_strict`](../PhilLib/Metaphysics/CauseMembership.lean#L96) · [Strict](Graph.html#PhilLib.CauseMembership.three_strict) · [Guide](OntologyReview.md)

<a id="review-grounding"></a>

### [Grounding and fundamentality](Theories.md#topic-grounding)

**primary** · [Jonathan Schaffer, 2009, On What Grounds What](https://philosophersannual.org/29articles/schafferonwhat.pdf) · P. 376, partial relative grounding and the path condition.

**revise** · [`PhilLib.Grounding.descent`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L16) · [Implies](Graph.html#PhilLib.Grounding.descent) · [Guide](CoreRelations.md)

The passage adds a starting point for every path to strict ordering. The older implication recovers a fundamental ground under well-foundedness but leaves the strength of the path condition unsettled.

**Competing reading**  Some foundationalists require only a direct or indirect base for every derivative fact. A common base beneath an infinite ladder satisfies that weaker condition.

**Revised comparison**  [`PhilLib.Grounding.founded_strict`](../PhilLib/Metaphysics/RootedDescent.lean#L45) · [Strict](Graph.html#PhilLib.Grounding.founded_strict) · [Guide](OntologyReview.md)

<a id="review-indiscernibles"></a>

### [Identity of indiscernibles](Theories.md#topic-indiscernibles)

**primary** · [Max Black, 1952, The Identity of Indiscernibles](https://rintintin.colorado.edu/~vancecd/phil375/Black.pdf) · Dialogue, two iron spheres in an otherwise empty universe, linked reprint PDF p. 2.

**qualify** · [`PhilLib.Identity.Spheres.invariant_conflict`](../PhilLib/Metaphysics/Identity.lean#L142) · [Conflict](Graph.html#PhilLib.Identity.Spheres.invariant_conflict) · [Guide](Bridges.md)

Black proposes symmetrical objects matching in qualitative and relational respects. The proof restricts unary tests to invariants of the exchange of the two objects and derives a conflict with separation.

**Competing reading**  Adding names or thisness predicates distinguishes the spheres. An irreflexive binary relation can also weakly discern them without a distinguishing invariant unary property.

<a id="review-mereology"></a>

### [Classical mereology and supplementation](Theories.md#topic-mereology)

**primary** · [A. J. Cotnoir, 2013, Strange Parts: The Metaphysics of Non-Classical Mereologies](https://research-repository.st-andrews.ac.uk/bitstream/handle/10023/7378/StrangePartsSubmit.pdf?isAllowed=y&sequence=1) · Manuscript pp. 5–6, strong and weak supplementation.

**retain** · [`PhilLib.Mereology.recover_iff`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L41) · [Equivalent](Graph.html#PhilLib.Mereology.recover_iff) · [Guide](CoreRelations.md)

Strong supplementation requires a disjoint remainder whenever inclusion fails. With a partial order, overlap neighborhoods therefore recover inclusion in both directions.

**Competing reading**  Weak supplementation requires a remainder only for a proper part. That condition alone need not separate the overlap neighborhoods of incomparable objects.

<a id="review-continuity"></a>

### [Psychological continuity](Theories.md#topic-continuity)

**primary** · [Derek Parfit, 1984, Reasons and Persons](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Part Three, chapter 10, §78, pp. 205–207.

**qualify** · [`PhilLib.PersonalIdentity.direct_iff_transitive`](../PhilLib/Metaphysics/PersonalIdentity.lean#L44) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.direct_iff_transitive) · [Guide](PersonalIdentity.md)

Parfit distinguishes direct connections from chains of strong connectedness. The library takes positive finite paths through an input relation. Extensionally the paths add nothing precisely when that relation is transitive.

**Competing reading**  A direct memory link need not meet the threshold of strong connectedness. Requiring enough connections and the right causal history can remove paths admitted by a bare memory graph.

<a id="review-nonbranching"></a>

### [Nonbranching criteria for persistence](Theories.md#topic-nonbranching)

**primary** · [Derek Parfit, 1984, Reasons and Persons](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Part Three, chapter 10, §78, p. 207, clauses (2)–(4).

**qualify** · [`PhilLib.PersonalIdentity.uniqueness_iff_no_fission`](../PhilLib/Metaphysics/PersonalIdentity.lean#L112) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.uniqueness_iff_no_fission) · [Guide](PersonalIdentity.md)

The criterion combines continuity, appropriate cause and absence of branching. This result isolates uniqueness of a successor at the target date on a forward relation.

**Competing reading**  A global nonbranching rule can reject a pair when its path split at another date. A backward uniqueness test also excludes mergers that pass this forward rule.

<a id="review-universals"></a>

### [Realism about universals](Theories.md#topic-universals)

**primary** · [Donald C. Williams, 1953, On the Elements of Being I](https://warwick.ac.uk/fac/soc/philosophy/intranets/undergraduate/modules/ph251/2014-15/williams_elements_of_being.pdf) · Linked PDF p. 8, concurrent and precisely similar tropes.

**qualify** · [`PhilLib.Qualities.shared_iff`](../PhilLib/Metaphysics/Qualities.lean#L92) · [Equivalent](Graph.html#PhilLib.Qualities.shared_iff) · [Guide](MetaphysP2.md)

Williams builds a universal from a class or sum of resembling tropes. Numerical sharing of a quality matches having a common exact kind only under the library’s uniqueness condition on representatives.

**Competing reading**  In a trope ontology several exactly similar instances may coexist. The class can be shared while its representatives remain numerically distinct.

<a id="review-nominalism"></a>

### [Nominalism](Theories.md#topic-nominalism)

**primary** · [Gonzalo Rodriguez-Pereyra, 1999, Resemblance Nominalism and the Imperfect Community](https://philpapers.org/archive/RODRNA-10.pdf) · Section 1.2, classification of communities and Table 2.

**retain** · [`PhilLib.Nominalism.common_strict`](../PhilLib/Metaphysics/Nominalism.lean#L140) · [Strict](Graph.html#PhilLib.Nominalism.common_strict) · [Guide](MetaphysicsCompletion.md)

The three-member pattern in Table 2 has pairwise overlaps and lacks a property common to all. The comparison verifies strictness for this interpretation of resemblance.

**Competing reading**  Higher-order resemblance constraints can exclude the triangle. The witness therefore challenges the simple pairwise test alone.

<a id="review-tropes"></a>

### [Trope theory](Theories.md#topic-tropes)

**primary** · [Donald C. Williams, 1953, On the Elements of Being I](https://warwick.ac.uk/fac/soc/philosophy/intranets/undergraduate/modules/ph251/2014-15/williams_elements_of_being.pdf) · Linked PDF pp. 4–6, particular cases of a color and the characterization of tropes.

**qualify** · [`PhilLib.Qualities.particular_implies`](../PhilLib/Metaphysics/Qualities.lean#L102) · [Implies](Graph.html#PhilLib.Qualities.particular_implies) · [Guide](MetaphysP2.md)

The text motivates numerical distinctness of exactly similar occurrences. Here each token is assumed to have at most one bearer. With at least one token per bearer, equal token inventories then identify the bearer.

**Competing reading**  Allowing a trope to be shared by overlapping or coincident objects removes the unique-owner step. Two bearers could then have the same nonempty inventory.

<a id="review-bundle"></a>

### [Bundle theory](Theories.md#topic-bundle)

**primary** · [Donald C. Williams, 1953, On the Elements of Being I](https://warwick.ac.uk/fac/soc/philosophy/intranets/undergraduate/modules/ph251/2014-15/williams_elements_of_being.pdf) · Linked PDF p. 8, the set or sum of concurrent tropes and the class of precisely similar tropes.

**qualify** · [`PhilLib.Qualities.pii_strict`](../PhilLib/Metaphysics/Qualities.lean#L171) · [Strict](Graph.html#PhilLib.Qualities.pii_strict) · [Guide](MetaphysP2.md)

The contrast between concurrency and similarity motivates two identity tests. A pair of nonempty token bundles can differ despite agreeing in all exact resemblance classes.

**Competing reading**  A bundle made of universals identified by exact kind would use the quotient inventory itself. With that base, the two tests coincide. The library leaves compresence primitive.

<a id="review-substance"></a>

### [Substance theories](Theories.md#topic-substance)

**primary** · [David Wiggins, 1967, Identity and Spatio-Temporal Continuity](https://www.informationphilosopher.com/solutions/philosophers/wiggins/identity.pdf) · Opening discussion, pp. 1–2, sortal predicates and covering concepts.

**qualify** · [`PhilLib.Substance.sortal_strict`](../PhilLib/Metaphysics/Substance.lean#L118) · [Strict](Graph.html#PhilLib.Substance.sortal_strict) · [Guide](MetaphysicsCompletion.md)

Wiggins singles out a concept answering the question of sameness. Quantifying over every applicable sortal is a stronger library test when phase predicates can change.

**Competing reading**  Restricting to substance sortals that persist throughout a career can exclude the phase-sort counterexample. The conditions for kind membership then do substantive work.

<a id="review-constitution"></a>

### [Material constitution](Theories.md#topic-constitution)

**primary** · [Allan Gibbard, 1975, Contingent Identity](https://metaphysicist.com/problems/constitution/Gibbard_Identity.pdf) · Linked PDF p. 6, Goliath and Lumpl, formula (3).

**qualify** · [`PhilLib.Constitution.modal_strict`](../PhilLib/Metaphysics/Constitution.lean#L164) · [Strict](Graph.html#PhilLib.Constitution.modal_strict) · [Guide](MetaphysP2.md)

The case motivates a contrast between actual co-history and divergent modal careers. The theorem compares equality of stage data in a shared domain and leaves the semantics of contingent identity open.

**Competing reading**  A counterpart account may let two descriptions pick out distinct representatives elsewhere while preserving actual identity. Rigid cross-world tracking of one object blocks that move.

<a id="review-dependence"></a>

### [Ontological dependence](Theories.md#topic-dependence)

**primary** · [Kathrin Koslicki, 2018, Form, Matter, Substance](https://libra.unine.ch/bitstreams/1180d32a-065d-4745-bcf9-1fd936292685/download) · Chapter 5, Ontological Dependence, §§5.2.2.1–5.2.2.2, ND1 and ND2.

**qualify** · [`PhilLib.Dependence.fixed_strict`](../PhilLib/Metaphysics/Dependence.lean#L132) · [Strict](Graph.html#PhilLib.Dependence.fixed_strict) · [Guide](MetaphysP2.md)

Koslicki argues that necessary coexistence can be too coarse to capture explanatory priority and distinguishes requiring one object from requiring an instance of a role. The theorem proves strictness for modal existence with fixed eligibility and a possible subject. It supplies no direction of explanation.

**Competing reading**  A role occupied by the same bearer whenever the subject exists forces a uniform witness. Generic dependence can then recover the fixed-bearer test.

<a id="review-essentialism"></a>

### [Essentialism](Theories.md#topic-essentialism)

**primary** · [Kit Fine, 1994, Essence and Modality](https://www.researchgate.net/publication/259861636_Essence_and_Modality_The_Second_Philosophical_Perspectives_Lecture) · Pp. 4–5, the counterexample involving Socrates and his singleton.

**qualify** · [`PhilLib.Essence.singleton_trilemma`](../PhilLib/Metaphysics/Essence.lean#L180) · [Trilemma](Graph.html#PhilLib.Essence.singleton_trilemma) · [Guide](MetaphysP2.md)

Fine challenges necessity as sufficient for essence. The conflict takes inessential membership as a judgment, fixes essential containment and soundness, and makes singleton availability explicit.

**Competing reading**  Denying singleton availability at some Socrates-world stops the necessity inference. Accepting essential membership rejects a different premise while keeping the modal analysis.

<a id="review-actualism"></a>

### [Actualism](Theories.md#topic-actualism)

**primary** · [Alvin Plantinga, 1976, Actualism and Possible Worlds](https://www.andrewmbailey.com/ap/Actualism_Possible_Worlds.pdf) · P. 143, definition of actualism following Adams.

**qualify** · [`PhilLib.Inventory.all_iff`](../PhilLib/Metaphysics/Actualism.lean#L59) · [Equivalent](Graph.html#PhilLib.Inventory.all_iff) · [Guide](MetaphysicsCompletion.md)

Plantinga rules out nonexistent objects throughout possibility. Here the test compares the range of quantification with occurrence at one chosen index using all predicates. One local test leaves modal force open.

**Competing reading**  An actualist can quantify over actual proxies for nonactual occupants. Occurrence then needs a representation map and local domain equality need not be the correct test.

<a id="review-possibilism"></a>

### [Possibilism](Theories.md#topic-possibilism)

**primary** · [Bernard Linsky and Edward N. Zalta, 1994, In Defense of the Simplest Quantified Modal Logic](https://mally.stanford.edu/papers/simple-qml.pdf) · Linked text pp. 8–9, discussion of two kinds of possibilism and the thesis of actualism.

**qualify** · [`PhilLib.Inventory.broad_strict`](../PhilLib/Metaphysics/Actualism.lean#L133) · [Strict](Graph.html#PhilLib.Inventory.broad_strict) · [Guide](MetaphysicsCompletion.md)

The authors separate existential import from commitment to the nonactual. The theorem compares two strengths of nonlocal range, conditional on novelty, while leaving existential import fixed.

**Competing reading**  Reinterpreting a constant outer domain as actual objects that are contingently nonconcrete breaks the inference from a broad range to possibilist ontology.

<a id="review-realism-worlds"></a>

### [Modal realism](Theories.md#topic-realism-worlds)

**primary** · [David Lewis, 1968, Counterpart Theory and Quantified Modal Logic](https://andrewmbailey.com/dkl/Counterpart_Quantified.pdf) · Pp. 114–115, postulate P2, ensuing explanation and note on things in more than one world.

**qualify** · [`PhilLib.Worlds.worldbound`](../PhilLib/Metaphysics/Worlds.lean#L51) · [Implies](Graph.html#PhilLib.Worlds.worldbound) · [Guide](MetaphysicsCompletion.md)

Lewis imposes unique world membership for inhabitants. The theorem derives that constraint from connectedness, closure and extensionality of represented worlds. These extra assumptions do not follow from P2 alone.

**Competing reading**  An overlapping-world account can keep different worlds sharing inhabitants by dropping isolation across worlds. A shared inhabitant then need not identify its worlds.

<a id="review-counterparts"></a>

### [Counterpart theory](Theories.md#topic-counterparts)

**primary** · [David Lewis, 1968, Counterpart Theory and Quantified Modal Logic](https://andrewmbailey.com/dkl/Counterpart_Quantified.pdf) · P. 116, example of twin counterparts in W4.

**retain** · [`PhilLib.Counterpart.multiple`](../PhilLib/Metaphysics/Counterpart.lean#L163) · [Separates](Graph.html#PhilLib.Counterpart.multiple) · [Guide](MetaphysicsCompletion.md)

Lewis allows a pair of twins each qualifying as the counterpart of a single individual in another world. The Lean witness checks this against the represented home-world restrictions.

**Competing reading**  Imposing a unique best similarity match would exclude the twins unless a tie-breaker picked one. Separate possibility claims at that target could then be conjoined.

<a id="review-endurantism"></a>

### [Endurantism](Theories.md#topic-endurantism)

**primary** · [Katherine Hawley, 2001, How Things Persist](https://personal.lse.ac.uk/robert49/teaching/ph103/pdf/Hawley_HowThingsPersist.pdf) · Chapter 1, §1.3, discussion of change, endurance and whole presence.

**qualify** · [`PhilLib.Persistence.all_parts_unsliced`](../PhilLib/Metaphysics/Persistence.lean#L63) · [Implies](Graph.html#PhilLib.Persistence.all_parts_unsliced) · [Guide](MetaphysP2.md)

Hawley presents whole presence as a problem for theories of change. PhilLib uses a strong version requiring every fixed atemporal part at each occupied time. This precludes an instantaneous slice of a persisting subject.

**Competing reading**  With time-relative parthood a whole can gain or lose parts. All current parts could be present without satisfying the theorem’s fixed-inventory premise.

<a id="review-perdurantism"></a>

### [Perdurantism](Theories.md#topic-perdurantism)

**primary** · [Theodore Sider, 1997, Four-Dimensionalism](https://tedsider.org/papers/4d.pdf) · Author PDF pp. 9–10, atemporal definition of an instantaneous temporal part.

**qualify** · [`PhilLib.Persistence.sliced_iff`](../PhilLib/Metaphysics/Persistence.lean#L92) · [Equivalent](Graph.html#PhilLib.Persistence.sliced_iff) · [Guide](MetaphysP2.md)

The slice predicate uses atemporal parthood, confinement and overlap with every then-present part. Recovering full slicing from fusion requires the extra hypothesis of a confined part at each occupied time.

**Competing reading**  An interval-only perdurantism with no instantaneous parts can fail the extra hypothesis. A fusion claim about extended intervals would need a different proof.

<a id="review-presentism"></a>

### [Presentism](Theories.md#topic-presentism)

**primary** · [Ned Markosian, 2004, A Defense of Presentism](https://markosian.net/wp-content/uploads/2015/12/defpres.pdf) · Author PDF pp. 1–2, the unrestricted inventory formulation.

**retain** · [`PhilLib.TemporalOntology.present_eternal`](../PhilLib/Metaphysics/TemporalOntology.lean#L136) · [Conflict](Graph.html#PhilLib.TemporalOntology.present_eternal) · [Guide](MetaphysicsCompletion.md)

Counting only present objects is incompatible with counting all temporal occupants on the stipulated turnover history. Existence is represented by the inventory, separately from location.

**Competing reading**  If no individual ever enters or leaves the temporal population the two policies can yield the same ranges. A dispute about privileged time might persist even then.

<a id="review-eternalism"></a>

### [Eternalism](Theories.md#topic-eternalism)

**primary** · [Giuseppe Spolaore and Giuliano Torrengo, 2021, The Moving Spotlight(s)](https://air.unimi.it/retrieve/dfa8b9a0-df7f-748b-e053-3a05fe0a3a96/Academia_Moving_Spotlights%20copia.pdf) · Linked preprint PDF p. 5, definition labeled Eternalism.

**qualify** · [`PhilLib.TemporalOntology.constant_iff`](../PhilLib/Metaphysics/TemporalOntology.lean#L103) · [Equivalent](Graph.html#PhilLib.TemporalOntology.constant_iff) · [Guide](MetaphysicsCompletion.md)

Past, current and future occupants all figure in the unrestricted inventory. Against a presentist background, this holds exactly when local populations are constant. The comparison isolates ontology.

**Competing reading**  Adding an objectively privileged shifting present can leave all those ranges intact. Constancy of the inventory cannot select between moving spotlight and a B-theory.

<a id="review-laws"></a>

### [Laws of nature](Theories.md#topic-laws)

**primary** · [David Lewis, 1994, Humean Supervenience Debugged](https://joelvelasco.net/teaching/3865/lewis%2094%20-%20humean%20supervenience%20debugged.pdf) · Pp. 478–479, true deductive systems, simplicity, strength and competing optima.

**qualify** · [`PhilLib.Laws.tie_strict`](../PhilLib/Metaphysics/Laws.lean#L138) · [Strict](Graph.html#PhilLib.Laws.tie_strict) · [Guide](MetaphysicsCompletion.md)

Lewis compares true systems for informativeness and simplicity. The theorem assumes supplied rankings and a tie, comparing laws common to all optima with membership in one optimum. It does not derive the rankings.

**Competing reading**  A unique optimum eliminates that counterexample. A best-system account of chance would also need to score fit and permit probabilistic laws.

<a id="source-mind"></a>

## Philosophy of mind

<a id="review-individual"></a>

### [Weak and strong supervenience](Theories.md#topic-individual)

**primary** · [Mark Moyer, 2008, Weak and Global Supervenience Are Strong](https://www.uvm.edu/~mmmoyer/papers/WSG.pdf) · Manuscript p. 3, weak and strong definitions and the contrast between local and common functions.

**revise** · [`PhilLib.Machine.functional_strong`](../PhilLib/Mind/Roles.lean#L111) · [Implies](Graph.html#PhilLib.Machine.functional_strong) · [Guide](Empirical.md)

A common function of the physical state guarantees cross-world determination. In the original theorem the fixed labeling already supplies that function, independently of the functional-role premise.

**Competing reading**  Allowing separate labelings makes overlap agreement essential. Within-world role determination can now hold while strong supervenience fails.

**Revised comparison**  [`PhilLib.Supervenience.match_iff`](../PhilLib/Mind/WorldLabels.lean#L32) · [Equivalent](Graph.html#PhilLib.Supervenience.match_iff) · [Guide](OntologyReview.md)

<a id="review-global"></a>

### [Global supervenience](Theories.md#topic-global)

**primary** · [Oron Shagrir, 2002, Global Supervenience, Coincident Entities and Anti-Individualism](https://openscholar.huji.ac.il/sites/default/files/oronshagrir/files/global_supervenience_coincident_entities_and_anti-individualism.pdf) · Sections 2–3, especially author PDF p. 20 on preservation of every base isomorphism.

**retain** · [`PhilLib.Supervenience.Profile.invariant_strict_shared`](../PhilLib/Mind/Global.lean#L186) · [Strict](Graph.html#PhilLib.Supervenience.Profile.invariant_strict_shared) · [Guide](Bridges.md)

The strong condition preserves the mental profile along every physical matching. A joint matching only has to exist for the intermediate condition. The strict example uses unary profiles and a fixed finite population.

**Competing reading**  When the base structure admits a unique matching between any matched worlds, the existential and universal requirements coincide. Allowing richer relational structure can enforce this uniqueness.

<a id="review-dualism"></a>

### [Substance dualism](Theories.md#topic-dualism)

**primary** · [René Descartes, 1641, Meditations on First Philosophy](https://www.earlymoderntexts.com/assets/pdfs/descartes1641.pdf) · Sixth Meditation, paragraph on clear conceptions of thinking self and extended body, Bennett version PDF p. 30.

**qualify** · [`PhilLib.MindBody.token_conflict`](../PhilLib/Mind/Identity.lean#L173) · [Conflict](Graph.html#PhilLib.MindBody.token_conflict) · [Guide](Empirical.md)

The text argues for distinctness and possible separation of mind and body. The model assumes a nonmaterial subject alongside a material individual, contradicting the thesis that all mental subjects are material.

**Competing reading**  Dualism about properties can place experience in a material subject. It therefore avoids the bearer-level contradiction. The proof does not reconstruct the argument from conceivability.

<a id="review-physicalism"></a>

### [Physicalism](Theories.md#topic-physicalism)

**primary** · [Jaegwon Kim, 1989, The Myth of Nonreductive Materialism](https://www.sfu.ca/~jillmc/Kim1989.pdf) · Pp. 38–39, nomological sufficiency and realization relative to a species.

**qualify** · [`PhilLib.MindBody.realized_token`](../PhilLib/Mind/Identity.lean#L77) · [Implies](Graph.html#PhilLib.MindBody.realized_token) · [Guide](Empirical.md)

Kim proposes nomological sufficiency of a realizing physical state within the relevant organism type. The library tests actual co-instantiation and sufficiency over a supplied inventory. Its conclusion that mental subjects are material relies on the extra requirement that realizer and mental property have the same bearer.

**Competing reading**  A distributed realizer could consist of material parts of the subject. Without a further principle transferring materiality from parts to the whole, the same-bearer proof would fail.

<a id="review-type-identity"></a>

### [Mind–brain identity](Theories.md#topic-type-identity)

**primary** · [J. J. C. Smart, 1959, Sensations and Brain Processes](https://zoo.cs.yale.edu/classes/cs471/13s/13s-papers/smart-sensations-brain.pdf) · Remarks on identity, linked PDF p. 6, comparison with lightning and electric discharge.

**qualify** · [`PhilLib.MindBody.identity_strict`](../PhilLib/Mind/Identity.lean#L111) · [Strict](Graph.html#PhilLib.MindBody.identity_strict) · [Guide](Empirical.md)

Smart distinguishes strict identity from a looser association. Here literal inclusion of instantiated mental properties in the physical inventory entails the local sufficiency test. Distinct coextensive properties witness the converse failure.

**Competing reading**  A token theorist could identify particular sensation events with brain events without identifying their types. The type-inclusion condition then need not hold.

<a id="review-functionalism"></a>

### [Functionalism](Theories.md#topic-functionalism)

**primary** · [Hilary Putnam, 1967, Psychological Predicates, reprinted as The Nature of Mental States](https://home.csulb.edu/~cwallis/382/readings/482/putnam.nature.mental.states.pdf) · Linked reprint PDF pp. 4–6, functional organization and species-independent realization.

**qualify** · [`PhilLib.Machine.many`](../PhilLib/Mind/Roles.lean#L72) · [Implies](Graph.html#PhilLib.Machine.many) · [Guide](Empirical.md)

Putnam allows different implementations of a functional organization. In the deterministic reconstruction two physical kinds with the same role must share a mental label if role fixes that label.

**Competing reading**  At a coarser physical classification the two kinds might collapse. A probabilistic machine could also distinguish roles that the chosen deterministic input-output tests merge.

<a id="review-eliminativism"></a>

### [Eliminative materialism](Theories.md#topic-eliminativism)

**primary** · [Paul M. Churchland, 1981, Eliminative Materialism and the Propositional Attitudes](https://web.ics.purdue.edu/~drkelly/ChurchlandEliminativeMaterialismPropAttitudes1981.pdf) · P. 72, comparison between reduction and displacement of folk psychology.

**qualify** · [`PhilLib.FolkTheory.failure_strict`](../PhilLib/Mind/Elimination.lean#L82) · [Strict](Graph.html#PhilLib.FolkTheory.failure_strict) · [Guide](Empirical.md)

Churchland discusses replacement of a failing theory. PhilLib tests exact realizability of an entire descriptive theory. Failure prevents unique reference, but mere multiplicity can also prevent it.

**Competing reading**  A partial or approximate reference account can retain terms even when the entire theory has no exact realization. Failure of the modeled test would then be insufficient for elimination.

<a id="review-property-dualism"></a>

### [Property dualism](Theories.md#topic-property-dualism)

**primary** · [David J. Chalmers, 1995, Facing Up to the Problem of Consciousness](https://web.ics.purdue.edu/~drkelly/ChalmersHardProblem1995.pdf) · Section on nonreductive explanation, linked PDF pp. 10–11, fundamental experience and additional principles.

**qualify** · [`PhilLib.MindBody.dual_realization`](../PhilLib/Mind/Identity.lean#L168) · [Compatible](Graph.html#PhilLib.MindBody.dual_realization) · [Guide](Empirical.md)

Fundamental experience motivates separating property status from correlations. The witness satisfies classification as nonphysical together with local extensional sufficiency of a physical property. It establishes no reductive explanation.

**Competing reading**  Requiring realization across every metaphysically possible physical duplicate can force failure in a zombie scenario. The local sufficiency test places no such demand.

<a id="review-mental-causation"></a>

### [Mental causation](Theories.md#topic-mental-causation)

**primary** · [Jaegwon Kim, 1989, The Myth of Nonreductive Materialism](https://www.sfu.ca/~jillmc/Kim1989.pdf) · Pp. 43–45, causal closure and the suggestion of two independently sufficient causes.

**revise** · [`PhilLib.Exclusion.exclusion_trilemma`](../PhilLib/Mind/Exclusion.lean#L53) · [Trilemma](Graph.html#PhilLib.Exclusion.exclusion_trilemma) · [Guide](Empirical.md)

Kim considers overdetermination as a possible response to closure. The old trilemma forbids every second sufficient cause without representing the disputed exception.

**Competing reading**  Allow exceptions for distinct independently sufficient causes. Compatibility with a distinct mental cause then turns on whether any two distinct causes receive reciprocal permission.

**Revised comparison**  [`PhilLib.Exclusion.exception_iff`](../PhilLib/Mind/CoCauses.lean#L37) · [Equivalent](Graph.html#PhilLib.Exclusion.exception_iff) · [Guide](OntologyReview.md)

<a id="source-science"></a>

## Philosophy of science

<a id="review-bayesian"></a>

### [Bayesian relevance confirmation](Theories.md#topic-bayesian)

**primary** · [Branden Fitelson, 2007, Likelihoodism, Bayesianism, and Relational Confirmation](https://fitelson.org/synthese/Fitelson_final.pdf) · Statement of LL and list of relevance measures d, r and l preceding the comparative schema.

**retain** · [`PhilLib.Confirmation.bayes_likelihood`](../PhilLib/Science/Confirmation.lean#L56) · [Equivalent](Graph.html#PhilLib.Confirmation.bayes_likelihood) · [Guide](Interactions.md)

The text distinguishes support for a hypothesis from favoring it over a particular rival. The equivalence is for H versus its entire complement with positive hypothesis, rival and evidence masses. Cross-products also cover zero likelihood under the rival.

**Competing reading**  Replace the complement by one selected rival among several. A greater likelihood than that rival can coexist with negative incremental support against their mixture.

<a id="review-identification"></a>

### [Identification of causal responses](Theories.md#topic-identification)

**primary** · [Judea Pearl, 2009, Causal Inference in Statistics (An Overview)](https://www.cs.columbia.edu/~blei/fogm/2020F/readings/Pearl2009a.pdf) · Section 3.2.1, p. 109, Definition 2.

**qualify** · [`PhilLib.Identification.experiment_strict`](../PhilLib/Science/Identification.lean#L93) · [Strict](Graph.html#PhilLib.Identification.experiment_strict) · [Guide](Bridges.md)

Pearl requires the target to agree between observationally equivalent models satisfying the assumptions. This proof uses the full pointwise natural record and deterministic response functions. Adding a particular intervention strictly increases what an ideal observer can recover.

**Competing reading**  For a homogeneous response and coverage of the target treatment the observational record already suffices. The experimental advantage for that response disappears.

<a id="review-nicod"></a>

### [Positive-instance confirmation](Theories.md#topic-nicod)

**primary** · [Jean Nicod, 1924, The Logical Problem of Induction, English translation](https://www.fitelson.org/confirmation/nicod.pdf) · Hypothesis Concerning the Two Elementary Relations of a Fact to a Law, opening paragraphs on confirmation and invalidation.

**revise** · [`PhilLib.Ravens.white_shoe_conflict`](../PhilLib/Science/Ravens.lean#L221) · [Conflict](Graph.html#PhilLib.Ravens.white_shoe_conflict) · [Guide](Ravens.md)

Nicod distinguishes direct support by a positive instance from influences mediated by relations between laws. The white-shoe conflict applies when positivity, invariance and absence of support from noninstances are imposed on a single judgment.

**Competing reading**  Separate direct confirmation from support transferred between equivalent presentations. Direct irrelevance of noninstances can then coexist with invariance of total support. The particular transfer rule is an added premise.

**Revised comparison**  [`PhilLib.Nicod.two_rules`](../PhilLib/Science/NicodDirect.lean#L76) · [Compatible](Graph.html#PhilLib.Nicod.two_rules) · [Guide](KnowledgeReview.md)

<a id="review-hempel"></a>

### [Hempel's paradox of confirmation](Theories.md#topic-hempel)

**primary** · [Carl G. Hempel, 1945, Studies in the Logic of Confirmation (I)](https://fitelson.org/confirmation/hempel_studies_1.pdf) · Section 3(b), comparison of S₁ and S₂ and the four types of objects.

**retain** · [`PhilLib.Ravens.hempel_trilemma`](../PhilLib/Science/Ravens.lean#L203) · [Trilemma](Graph.html#PhilLib.Ravens.hempel_trilemma) · [Guide](Ravens.md)

The paradox exploits equivalence and exclusion of confirmation by some objects outside the antecedent. The theorem proves pairwise satisfiability and joint conflict for an object outside both predicates. Its invariance requirement compares pointwise material truth conditions.

**Competing reading**  Use incremental confirmation conditional on how the object was sampled. Outcomes outside the antecedent can have varying evidential effects, undermining a uniform irrelevance constraint.

<a id="review-falsification"></a>

### [Falsificationism](Theories.md#topic-falsification)

**primary** · [Karl Popper, 1959, The Logic of Scientific Discovery](https://bpb-us-e1.wpmucdn.com/sites.northwestern.edu/dist/8/1599/files/2018/04/The-Logic-of-Scientific-Discovery-273zwle.pdf) · Chapter I, section 6, asymmetry of verification and falsification and the objection involving ad hoc auxiliaries.

**qualify** · [`PhilLib.Falsification.test_trilemma`](../PhilLib/Science/Falsification.lean#L65) · [Trilemma](Graph.html#PhilLib.Falsification.test_trilemma) · [Guide](Empirical.md)

Popper distinguishes the logical possibility of a counterinstance from methodological resistance to rejection. Lean fixes a derived prediction and the failed observation. It models retaining the hypothesis together with retaining all auxiliaries as a minimally inconsistent response to that failure.

**Competing reading**  Permit rejection of a basic report or correction of a measurement. The failed-prediction premise may then be withdrawn, leaving the original hypothesis and auxiliaries jointly available.

<a id="review-scientific-realism"></a>

### [Scientific realism](Theories.md#topic-scientific-realism)

**primary** · [John Worrall, 1989, Structural Realism (The Best of Both Worlds?)](https://courses.washington.edu/phil560/Worrall2%20.pdf) · Discussion of continuity of equations in the transition from Fresnel to Maxwell and Poincaré’s account of the structure preserved.

**revise** · [`PhilLib.Science.Adequacy.truth_strict`](../PhilLib/Science/Adequacy.lean#L88) · [Strict](Graph.html#PhilLib.Science.Adequacy.truth_strict) · [Guide](Empirical.md)

Worrall motivates commitment to structure despite change in underlying descriptions. The original exact truth predicate requires the actual labeled assignment itself. Exact truth entails adequacy, but the strict implication alone does not compare structural realism with fixed-label adequacy.

**Competing reading**  Permit a common permutation of entities preserving the observable domain while requiring agreement even on hidden structure. This can disagree in either direction with literal empirical fit.

**Revised comparison**  [`PhilLib.Science.StructureFit.incomparable`](../PhilLib/Science/StructuralAdequacy.lean#L118) · [Incomparable](Graph.html#PhilLib.Science.StructureFit.incomparable) · [Guide](KnowledgeReview.md)

<a id="review-empiricism"></a>

### [Constructive empiricism](Theories.md#topic-empiricism)

**primary** · [Bas C. van Fraassen, 1980, The Scientific Image, chapter 3, To Save the Phenomena](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/vanfraassen-chap3.pdf) · Chapter 3, pp. 43–46, embedding and the empirical substructures of Newtonian models.

**revise** · [`PhilLib.Science.Adequacy.recovery_iff`](../PhilLib/Science/Adequacy.lean#L63) · [Equivalent](Graph.html#PhilLib.Science.Adequacy.recovery_iff) · [Guide](Empirical.md)

Van Fraassen allows embedding appearances through isomorphism. The recovery theorem quantifies over arbitrary binary theories with fixed question labels. The ability to discriminate labeled answers is stronger than agreement up to isomorphism.

**Competing reading**  Allow one shared permutation of entities in a binary relational language. Even all observable answers can then fit after relabeling while fixed-label fit fails. Closure under admissible relabelings restores agreement.

**Revised comparison**  [`PhilLib.Science.StructureFit.empirical_strict`](../PhilLib/Science/StructuralAdequacy.lean#L96) · [Strict](Graph.html#PhilLib.Science.StructureFit.empirical_strict) · [Guide](KnowledgeReview.md)

<a id="review-explanation"></a>

### [Deductive-nomological explanation](Theories.md#topic-explanation)

**primary** · [Carl G. Hempel and Paul Oppenheim, 1948, Studies in the Logic of Explanation](https://joelvelasco.net/teaching/5330/HempelandOppenheim48-studiesexplanation.pdf) · Page 137, adequacy conditions R1–R4 and the remark on the empirical content of the explanandum.

**qualify** · [`PhilLib.Explanation.dn_iff`](../PhilLib/Science/Explanation.lean#L56) · [Equivalent](Graph.html#PhilLib.Explanation.dn_iff) · [Guide](Empirical.md)

The source explicitly discusses why testability can follow from deduction when the explanandum has empirical content. The theorem uses one law whose deletion admits a counterexample to the observable outcome. Lawhood itself is supplied.

**Competing reading**  Permit an unobservable result without an independently specified observational implication. A world falsifying the result might then supply no possible empirical test.

<a id="review-inference-best"></a>

### [Inference to the best explanation](Theories.md#topic-inference-best)

**primary** · [Gilbert Harman, 1965, The Inference to the Best Explanation](https://fitelson.org/epistemology/harman_ibe.pdf) · Pages 88–89, the account of inferring a hypothesis in the presence of competing explanations.

**qualify** · [`PhilLib.Abduction.unique_iff`](../PhilLib/Science/Abduction.lean#L48) · [Equivalent](Graph.html#PhilLib.Abduction.unique_iff) · [Guide](Empirical.md)

Harman considers rejecting competing explanations before inferring the truth of a candidate. Strict victory in a fixed numerical ranking of live candidates equals unique maximality. This equivalence settles selection, leaving the move from relative merit to truth open.

**Competing reading**  Order explanatory virtues partially. A unique maximal candidate need not dominate every competitor in an infinite partial order, and some candidates can remain incomparable.

<a id="review-causal-graphs"></a>

### [Graphical causal inference](Theories.md#topic-causal-graphs)

**primary** · [Judea Pearl, 2009, Causal Inference in Statistics (An Overview)](https://www.cs.columbia.edu/~blei/fogm/2020F/readings/Pearl2009a.pdf) · Section 3, equation (6) and the diagram of the model modified by do(X = x₀).

**qualify** · [`PhilLib.Science.Graph.direct_iff`](../PhilLib/Science/Graphs.lean#L31) · [Equivalent](Graph.html#PhilLib.Science.Graph.direct_iff) · [Guide](Empirical.md)

Pearl replaces the treatment equation and preserves the others. The graph here has one treatment, one response and a background. With no mediators, a functional edge is equivalent to a change in at least one individual intervention response.

**Competing reading**  Allow a mediator on the path from treatment to outcome. Two interventions can then change the response even with no direct edge into the outcome equation.

<a id="source-ethics"></a>

## Normative and applied ethics

<a id="review-dilemmas"></a>

### [Moral dilemmas and agglomeration](Theories.md#topic-dilemmas)

**primary** · [Michael Kühler, The Phenomenological Trouble with Moral Dilemmas (2012)](https://www.uni-muenster.de/imperia/md/content/kfg-normenbegruendung/intern/publikationen/kuehler/35_k__hler_-_moral_dilemmas.pdf) · Working paper 2012/35, pp. 4–5, reconstruction of the inconsistency argument

**qualify** · [`PhilLib.Deontic.dilemma_trilemma`](../PhilLib/Ethics/Dilemmas.lean#L111) · [Trilemma](Graph.html#PhilLib.Deontic.dilemma_trilemma) · [Guide](Interactions.md)

Conjoining two obligations that cannot jointly be fulfilled contradicts an ability condition on the conjunction. The minimal package concerns obligations of the same strength at one point.

**Competing reading**  On a prima facie reading each duty contributes a reason. A rule for conjoining final obligations need not operate on those reasons.

<a id="review-deontic"></a>

### [Monadic and dyadic obligation](Theories.md#topic-deontic)

**primary** · [Christoph Benzmüller, Ali Farjami and Xavier Parent, A Dyadic Deontic Logic in HOL](https://www.mi.fu-berlin.de/inf/groups/ag-ki/publications/dyadic-deontic-logic/C71.pdf) · Section 2 and the Chisholm formalization in Figure 2

**revise** · [`PhilLib.Deontic.single_relation`](../PhilLib/Ethics/Dilemmas.lean#L37) · [Equivalent](Graph.html#PhilLib.Deontic.single_relation) · [Guide](Interactions.md)

The paper distinguishes conditional obligation from monadic obligations. Equating ideal and feasible successors yields a seriality result with no violation context. The new comparison uses ranked optima as an alternative semantics.

**Competing reading**  Unrestricted factual detachment would export the reparative duty to the original ideal. Holding fixed the violation, this conflicts with the ranked package even though the conditional duties have a model.

**Revised comparison**  [`PhilLib.Deontic.reparation_conflict`](../PhilLib/Ethics/Reparation.lean#L58) · [Conflict](Graph.html#PhilLib.Deontic.reparation_conflict) · [Guide](PracticeReview.md)

<a id="review-leximin"></a>

### [Leximin and priority to the worse off](Theories.md#topic-leximin)

**primary** · [Peter Hammond, Interpersonally Comparable Utility (1998 draft)](https://web.stanford.edu/~hammond/icu.pdf) · Chapter 22, discussion of extending maximin lexicographically, PDF p. 13

**qualify** · [`PhilLib.Distribution.maximin_leximin`](../PhilLib/Ethics/Distribution.lean#L62) · [Strict](Graph.html#PhilLib.Distribution.maximin_leximin) · [Guide](Welfare.md)

On the ordered profiles, strict improvement at the minimum suffices for strict leximin improvement. Equal minima leave room for a decision at a later rank.

**Competing reading**  With weak preference, maximin treats ties as mutually acceptable. Refining such ties can remove weak comparisons, so the direction must be checked again.

<a id="review-prioritarian"></a>

### [Prioritarian evaluation](Theories.md#topic-prioritarian)

**primary** · [Derek Parfit, Equality or Priority?](https://andrewmbailey.com/money/readings/parfit.pdf) · Indexed excerpt on the Priority View and absolute levels of benefit

**qualify** · [`PhilLib.Distribution.diminishing_iff_transfers`](../PhilLib/Ethics/Distribution.lean#L133) · [Equivalent](Graph.html#PhilLib.Distribution.diminishing_iff_transfers) · [Guide](Welfare.md)

Giving extra importance to benefits at low levels motivates the marginal test. Its converse from transfers uses additive aggregation, a discrete range and a shared transformation. Parfit supplies no such discrete representation theorem here.

**Competing reading**  A nonseparable weighting can depend on the entire profile. The two marginal gains then cease to be functions of the two starting levels alone.

<a id="review-total"></a>

### [Total utilitarian population ranking](Theories.md#topic-total)

**primary** · [Derek Parfit, Reasons and Persons (1984)](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Part IV, chapter 17, §§130–131, pp. 385–387, impersonal principles

**qualify** · [`PhilLib.Population.fixed_average`](../PhilLib/Ethics/Population.lean#L42) · [Equivalent](Graph.html#PhilLib.Population.fixed_average) · [Guide](Welfare.md)

For positive equal population sizes, common denominators preserve the sum ordering. This conclusion concerns aggregate welfare and omits the identity of the beneficiaries.

**Competing reading**  If numbers vary, an added worthwhile life can lower the mean while raising the sum. A person-affecting test would need identities as well.

<a id="review-average"></a>

### [Average utilitarian population ranking](Theories.md#topic-average)

**primary** · [Derek Parfit, Reasons and Persons (1984)](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf) · Chapter 17, §§130–131, the Impersonal Average Principle

**qualify** · [`PhilLib.Population.mere_addition_reversal`](../PhilLib/Ethics/Population.lean#L112) · [Reversal](Graph.html#PhilLib.Population.mere_addition_reversal) · [Guide](Welfare.md)

A positive addition below the previous average reverses the two strict rankings in the constructed pair. Nonnegative totals and positive headcounts suffice for this example.

**Competing reading**  A threshold for worthwhile addition need not coincide with the current mean. The example alone does not derive the full mere addition paradox.

<a id="review-critical"></a>

### [Critical-level population ranking](Theories.md#topic-critical)

**primary** · [Jean-Yves Duclos and Bouba Housseini, Quality, Quantity and Duration of Lives (2015)](https://www.cirano.qc.ca/files/publications/2015s-12.pdf) · Section 2.2, critical-level generalized utilitarianism, PDF p. 18

**qualify** · [`PhilLib.Population.zero_critical`](../PhilLib/Ethics/Population.lean#L58) · [Equivalent](Graph.html#PhilLib.Population.zero_critical) · [Guide](Welfare.md)

With identity utility and a zero reference level the size correction vanishes. The Lean comparison moves the two penalties across the inequality so natural subtraction cannot erase a deficit.

**Competing reading**  Under transformed individual utility one gets the sum of transformed contributions. Ordering by the original total then needs extra assumptions on the transformation.

<a id="review-consequentialism"></a>

### [Consequentialism](Theories.md#topic-consequentialism)

**primary** · [Brad Hooker, Ideal Code, Real World (2000)](https://academic.oup.com/book/6595) · Publisher’s book abstract, general internalization of a code

**qualify** · [`PhilLib.Consequences.uniform_conflict`](../PhilLib/Ethics/Consequences.lean#L79) · [Conflict](Graph.html#PhilLib.Consequences.uniform_conflict) · [Guide](Agency.md)

A code is assessed by the consequences of its internalization. The two-context calculation replaces that assessment with a sum and restricts the feasible codes to uniform choices. The conflict uses both restrictions.

**Competing reading**  Permit codes to respond to context without additional cost. Both local optima can then be enacted by a single code.

<a id="review-utilitarianism"></a>

### [Act utilitarianism](Theories.md#topic-utilitarianism)

**primary** · [Jeremy Bentham, An Introduction to the Principles of Morals and Legislation](https://laits.utexas.edu/poltheory/bentham/ipml/ipml.c04.html) · Chapter IV, §§IV–V, summing effects across affected persons

**qualify** · [`PhilLib.Consequences.total_iff`](../PhilLib/Ethics/Consequences.lean#L101) · [Equivalent](Graph.html#PhilLib.Consequences.total_iff) · [Guide](Agency.md)

Choosing an unbeaten act for total welfare coincides with maximizing the supplied score. Bentham also counts pains and consequences over time. The score here is an input in natural numbers.

**Competing reading**  A signed balance may rank acts whose totals both truncate to zero. That representation can turn strict betterness into a tie.

<a id="review-deontology"></a>

### [Kantian deontology](Theories.md#topic-deontology)

**primary** · [Immanuel Kant, Groundwork of the Metaphysics of Morals (1785)](https://www.earlymoderntexts.com/assets/pdfs/kant1785_chapter2.pdf) · Section II, Akademie 4:422, false promise example

**qualify** · [`PhilLib.UniversalLaw.trust_iff`](../PhilLib/Ethics/UniversalLaw.lean#L44) · [Equivalent](Graph.html#PhilLib.UniversalLaw.trust_iff) · [Guide](Agency.md)

Universal abuse defeats the practice required for this maxim. The loan model makes one remaining nonabuser enough for viability. Kant’s argument does not specify that threshold.

**Competing reading**  If lenders require a quorum of trustworthy borrowers, one exception ceases to suffice while total abuse still destroys the practice.

<a id="review-contractualism"></a>

### [Contractualism](Theories.md#topic-contractualism)

**primary** · [T. M. Scanlon, What We Owe to Each Other (1998)](https://doi.org/10.4159/9780674248953) · Chapter 5, rescue cases and the explicit departure from the Complaint Model

**revise** · [`PhilLib.Complaints.minimax`](../PhilLib/Ethics/Complaints.lean#L26) · [Equivalent](Graph.html#PhilLib.Complaints.minimax) · [Guide](Agency.md)

Minimizing the highest complaint is exact for the simplified rule with attained peaks. Scanlon allows numbers to matter in equal-stakes rescue and explicitly departs from the simple model there.

**Competing reading**  With positive groups facing equal losses, let numbers decide a tie. The permissible sets coincide exactly at equal sizes. Two against one yields strict inclusion.

**Revised comparison**  [`PhilLib.Complaints.rescue_strict`](../PhilLib/Ethics/Rescue.lean#L59) · [Strict](Graph.html#PhilLib.Complaints.rescue_strict) · [Guide](PracticeReview.md)

<a id="review-virtue-ethics"></a>

### [Virtue ethics](Theories.md#topic-virtue-ethics)

**primary** · [Aristotle, Nicomachean Ethics](https://classics.mit.edu/Aristotle/nicomachaen.2.ii.html) · Book II, chapter 4, conditions on the agent performing just acts

**qualify** · [`PhilLib.Character.motive_strict`](../PhilLib/Ethics/Character.lean#L28) · [Strict](Graph.html#PhilLib.Character.motive_strict) · [Guide](Agency.md)

Knowledge, choice for the act’s own sake and stable character motivate a stronger requirement than outward conformity. The proof ranges over stipulated character records.

**Competing reading**  Reading the question as whether the act is of a just kind allows an unvirtuous performer. Practical wisdom would require further structure on deliberation.

<a id="review-double-effect"></a>

### [Doctrine of double effect](Theories.md#topic-double-effect)

**primary** · [Thomas Aquinas, Summa Theologiae](https://www.newadvent.org/summa/3064.htm) · II–II, q. 64, a. 7, response on self-defense

**qualify** · [`PhilLib.DoubleEffect.independent`](../PhilLib/Ethics/DoubleEffect.lean#L57) · [Independent](Graph.html#PhilLib.DoubleEffect.independent) · [Guide](Agency.md)

The text distinguishes intention from a further effect and restricts the degree of force. The model separates an unselected harm from a harm outside the causal route. Their independence depends on leaving the two relations unconstrained.

**Competing reading**  If all known indispensable means enter the plan, some harmful intermediaries must count as intended. Cases of public authority also require their own qualification.

<a id="source-metaethics"></a>

## Metaethics

<a id="review-realism"></a>

### [Moral realism](Theories.md#topic-realism)

**primary** · [J. L. Mackie, Ethics: Inventing Right and Wrong (1977)](https://spot.colorado.edu/~heathwoo/readings/mackie.pdf) · Chapter 1, opening statement of the denial of objective values

**qualify** · [`PhilLib.MoralClaims.robust_strict`](../PhilLib/Metaethics/Realism.lean#L101) · [Strict](Graph.html#PhilLib.MoralClaims.robust_strict) · [Guide](Agency.md)

The target is objectivity. The strictness proof distinguishes success on some claim from success with verdicts invariant across the specified stances. Invariance is a proxy whose force depends on what may vary.

**Competing reading**  A response-dependent theory can agree across all represented stances. Coincidence of verdicts cannot settle explanatory mind independence.

<a id="review-cognitivism"></a>

### [Cognitivism](Theories.md#topic-cognitivism)

**primary** · [G. E. Moore, Principia Ethica (1903)](https://persweb.wabash.edu/facstaff/helmang/phi110-1516F/phi110-handouts/Moore-prncpethc-sels-2up.pdf) · Chapter I, §§8–9, the predicate good and its definition

**revise** · [`PhilLib.MoralClaims.partition`](../PhilLib/Metaethics/Realism.lean#L74) · [Equivalent](Graph.html#PhilLib.MoralClaims.partition) · [Guide](Agency.md)

Treating goodness as predicated is compatible with asking whether the claim has a determinate extension. The passage supplies no proof of total verdicts across all stances. The old partition presupposes this stronger condition.

**Competing reading**  A belief can express assessable content despite a failed presupposition. Separating aptitude from verdict shows precisely which totality clause recovers the old predicate.

**Revised comparison**  [`PhilLib.MoralClaims.bivalence_iff`](../PhilLib/Metaethics/Partial.lean#L36) · [Equivalent](Graph.html#PhilLib.MoralClaims.bivalence_iff) · [Guide](PracticeReview.md)

<a id="review-noncognitivism"></a>

### [Noncognitivism](Theories.md#topic-noncognitivism)

**primary** · [A. J. Ayer, Language, Truth and Logic](https://www.daimon.org/lib/ebooks/LTL-Ayer.pdf) · Chapter VI, analysis of normative ethical symbols

**qualify** · [`PhilLib.MoralClaims.pure_conflict`](../PhilLib/Metaethics/Realism.lean#L125) · [Conflict](Graph.html#PhilLib.MoralClaims.pure_conflict) · [Guide](Agency.md)

The pure case with no belief or verdict conflicts with the bivalent cognitive practice. Ayer distinguishes emotive ethical force from the factual description that may accompany it.

**Competing reading**  A hybrid can combine expression of attitude with belief. Expressive force alone then supplies no premise for the pure conflict.

<a id="review-error-theory"></a>

### [Moral error theory](Theories.md#topic-error-theory)

**primary** · [J. L. Mackie, Ethics: Inventing Right and Wrong (1977)](https://spot.colorado.edu/~heathwoo/readings/mackie.pdf) · Chapter 1, discussion of the claim to objectivity and error theory

**revise** · [`PhilLib.MoralClaims.error_iff`](../PhilLib/Metaethics/Realism.lean#L57) · [Equivalent](Graph.html#PhilLib.MoralClaims.error_iff) · [Guide](Agency.md)

The objectivity claim motivates the focus on positive ascriptions. The equivalence between failure and universal falsity relies on bivalence. Extending the range to negations would destroy that reading.

**Competing reading**  A gap yields failure without falsity. For belief-expressive truth-apt claims, total verdicts at actuality suffice to recover the inference even with gaps elsewhere.

**Revised comparison**  [`PhilLib.MoralClaims.gap_strict`](../PhilLib/Metaethics/Partial.lean#L88) · [Strict](Graph.html#PhilLib.MoralClaims.gap_strict) · [Guide](PracticeReview.md)

<a id="review-expressivism"></a>

### [Expressivism](Theories.md#topic-expressivism)

**primary** · [P. T. Geach, Assertion (1965)](https://phil302ethicaltheory.weebly.com/uploads/1/2/8/7/12874574/geach_-_assertion.pdf) · Conditional about bad actions and a younger brother, concluding discussion

**qualify** · [`PhilLib.NormEmbedding.shift_iff`](../PhilLib/Metaethics/Embedding.lean#L103) · [Equivalent](Graph.html#PhilLib.NormEmbedding.shift_iff) · [Guide](Agency.md)

Geach challenges an account tied solely to acts of assertion. Preserving every consequent in the Lean detachment test requires the standalone content to entail its embedded counterpart. This tests just one inference pattern.

**Competing reading**  A compositional semantics can demand equality across occurrences. One-way inclusion then passes the detachment test while falling short of the stronger demand.

<a id="source-politics"></a>

## Political philosophy

<a id="review-liberalism"></a>

### [Political liberalism](Theories.md#topic-liberalism)

**primary** · [John Rawls, Justice as Fairness: Political not Metaphysical (1985)](https://johnjthrasher.com/wp-content/uploads/2013/11/Rawls_1985_Justice_as_fairness_political_not_metaphysical.pdf) · pp. 225–226, overlapping consensus

**qualify** · [`PhilLib.Civic.common_strict`](../PhilLib/Politics/Liberties.lean#L45) · [Strict](Graph.html#PhilLib.Civic.common_strict) · [Guide](Institutions.md)

People may affirm one political conception on different grounds. Existence of an identical ground for all is strictly stronger than separate support in the example. The target conception is held fixed.

**Competing reading**  An agreement reached from temporary bargaining advantage can meet the bare support test. Stability for moral reasons needs restrictions on admissible grounds.

<a id="review-egalitarianism"></a>

### [Egalitarianism](Theories.md#topic-egalitarianism)

**primary** · [Amartya Sen, Equality of What? (1979 lecture)](https://tannerlectures.org/documents/sen80/) · Section 4, basic capabilities and the limitations of primary goods

**qualify** · [`PhilLib.Fairness.currencies_independent`](../PhilLib/Politics/Distribution.lean#L120) · [Independent](Graph.html#PhilLib.Fairness.currencies_independent) · [Guide](Institutions.md)

The conversion example makes equal holdings and equal converted amounts independent under different individual functions. A scalar conversion illustrates one obstacle to using goods as a proxy for capability.

**Competing reading**  A common injective conversion restores equivalence. Real opportunity sets may be incomparable and need richer objects than a number.

<a id="review-libertarianism"></a>

### [Libertarian entitlement theory](Theories.md#topic-libertarianism)

**primary** · [Robert Nozick, Anarchy, State, and Utopia (1974)](https://www.philosophyandlaw.org/Philosophers/Nozick/NozickExcerptFromAnarchyStateAndUtopia.pdf) · Chapter 7, section I, pp. 150–153, acquisition, transfer and rectification

**revise** · [`PhilLib.Title.path_iff`](../PhilLib/Politics/Entitlement.lean#L55) · [Equivalent](Graph.html#PhilLib.Title.path_iff) · [Guide](Institutions.md)

The chain criterion applies to a just acquisition followed by valid transfers. Nozick expressly identifies rectification of injustice as a further problem. A broken chain blocks this proof of title.

**Competing reading**  Possible title looks to one eligible just history. Secure title asks for unanimity among them. The tests coincide exactly when the counterfactual holder is unique. Ordinary resale establishes neither remedy.

**Revised comparison**  [`PhilLib.Title.agreement_iff_unique`](../PhilLib/Politics/Rectification.lean#L45) · [Equivalent](Graph.html#PhilLib.Title.agreement_iff_unique) · [Guide](PracticeReview.md)

<a id="review-rawls"></a>

### [Justice as fairness](Theories.md#topic-rawls)

**primary** · [John Rawls, Justice as Fairness: Political not Metaphysical (1985)](https://johnjthrasher.com/wp-content/uploads/2013/11/Rawls_1985_Justice_as_fairness_political_not_metaphysical.pdf) · pp. 227–228, formulation of the two principles

**qualify** · [`PhilLib.Fairness.eligible_iff`](../PhilLib/Politics/Distribution.lean#L30) · [Equivalent](Graph.html#PhilLib.Fairness.eligible_iff) · [Guide](Institutions.md)

With prior requirements met by the candidate, the model excludes ineligible rivals and compares the minimum goods of eligible schemes. The binary screen suppresses distinctions among prior violations.

**Competing reading**  A lexical ranking of inadequate schemes or a different account of the least advantaged requires additional comparisons. Pure maximin alone does not enforce the screen.

<a id="source-decision"></a>

## Decision theory

<a id="review-cdt"></a>

### [Causal decision theory](Theories.md#topic-cdt)

**primary** · [David Lewis, 1981, Causal Decision Theory](https://paperzz.com/doc/7263386/causal-decision-theory) · Discussion introducing dependency hypotheses and the partition they form.

**revise** · [`PhilLib.Newcomb.recommendation_conflict`](../PhilLib/Decision/Newcomb.lean#L180) · [Conflict](Graph.html#PhilLib.Newcomb.recommendation_conflict) · [Guide](Welfare.md)

Lewis makes the causal dependence of outcomes on acts part of the evaluation. The conflict proof fixes a previously filled box and a positive bonus. Its incompatibility requires opposite strict recommendations and an asymmetric ranking.

**Competing reading**  Allow an intervening device to alter contents when the act changes. The same observed outcomes can then support the opposite causal preference. This changes the mechanism of Newcomb’s problem.

**Revised comparison**  [`PhilLib.ConditionalChoice.mechanism_reversal`](../PhilLib/Decision/ConditionalChoice.lean#L145) · [Reversal](Graph.html#PhilLib.ConditionalChoice.mechanism_reversal) · [Guide](KnowledgeReview.md)

<a id="review-edt"></a>

### [Evidential decision theory](Theories.md#topic-edt)

**primary** · [Robert Nozick, 1969, Newcomb’s Problem and Two Principles of Choice](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf) · The example computing conditional expected utility for actions A and B after the Dominance Principle.

**revise** · [`PhilLib.Newcomb.evidential_one`](../PhilLib/Decision/Newcomb.lean#L110) · [Equivalent](Graph.html#PhilLib.Newcomb.evidential_one) · [Guide](Welfare.md)

Nozick contrasts dominance and act-conditional expectations. This theorem computes the latter for monetary payoffs with equal row counts. The numerical threshold is a deduction from that table.

**Competing reading**  Unequal act frequencies require row means. Raw totals can favor one box even when equal conditional fill rates favor taking both.

**Revised comparison**  [`PhilLib.ConditionalChoice.normalization`](../PhilLib/Decision/ConditionalChoice.lean#L50) · [Equivalent](Graph.html#PhilLib.ConditionalChoice.normalization) · [Guide](KnowledgeReview.md)

<a id="review-expected"></a>

### [Expected utility theory](Theories.md#topic-expected)

**primary** · [F. J. Anscombe and Robert J. Aumann, 1963, A Definition of Subjective Probability](https://pages.stern.nyu.edu/~dbackus/Exotic/1Ambiguity/AnscombeAumann%20AMS%2063.pdf) · Section 3, p. 201, properties (i)–(iii) of roulette lotteries.

**retain** · [`PhilLib.Decision.independence`](../PhilLib/Decision/Lottery.lean#L54) · [Equivalent](Graph.html#PhilLib.Decision.independence) · [Guide](Choice.md)

The text uses linear utility in the probabilities of prizes. In Lean, adding the same tickets to equal-sized lists realizes a common mixture proportion. The proof establishes preservation and reflection for the represented strict ranking on positive finite lotteries.

**Competing reading**  Append the same list to lotteries of different sizes. Different mixture weights can then reverse an initial comparison even when each prospect is evaluated by expectation.

<a id="review-subjective"></a>

### [Subjective expected utility](Theories.md#topic-subjective)

**primary** · [F. J. Anscombe and Robert J. Aumann, 1963, A Definition of Subjective Probability](https://pages.stern.nyu.edu/~dbackus/Exotic/1Ambiguity/AnscombeAumann%20AMS%2063.pdf) · Section 4, pp. 202–203, theorem on existence of subjective probabilities and benchmark lotteries.

**qualify** · [`PhilLib.Decision.representation`](../PhilLib/Decision/Subjective.lean#L105) · [Equivalent](Graph.html#PhilLib.Decision.representation) · [Guide](Choice.md)

The paper derives probabilities for horse outcomes from comparisons involving objective lotteries and explicit preference assumptions. Lean begins with an additive cardinal table and a fixed scale. It characterizes factorization by common tradeoffs and identifies state weights at that normalization.

**Competing reading**  Permit state-dependent utility. State contributions can then vary without common tradeoffs and there need be no state-independent representation on the specified scale.

<a id="review-risk"></a>

### [Choice under risk and uncertainty](Theories.md#topic-risk)

**primary** · [Daniel Ellsberg, 1961, Risk, Ambiguity, and the Savage Axioms](https://sites.socsci.uci.edu/~bskyrms/bio/readings/ellsberg.pdf) · Pages 653–655, urn with 30 red balls and actions I–IV.

**retain** · [`PhilLib.Decision.Urn.sure_conflict`](../PhilLib/Decision/Ambiguity.lean#L141) · [Conflict](Graph.html#PhilLib.Decision.Urn.sure_conflict) · [Guide](Choice.md)

The reported preferences I over II and IV over III violate sure-thing cancellation. The proof formalizes this incompatibility for asymmetric rankings after rescaling the prize. A separate lower-expectation construction gives one possible explanation of that pattern.

**Competing reading**  Adopt a single subjective prior on the colors. Common yellow consequences cancel, so the two strict preferences cannot both be retained.

<a id="source-social"></a>

## Social choice theory

<a id="review-liberal"></a>

### [Sen liberalism and Pareto](Theories.md#topic-liberal)

**primary** · [Amartya Sen, The Impossibility of a Paretian Liberal (1970)](https://www.csc2.ncsu.edu/faculty/mpsingh/local/Social/f25/wrap/readings/Amartya-Sen-Paretian-liberal-1970.pdf) · p. 154, condition L* and Theorem II, indexed excerpt

**qualify** · [`PhilLib.SocialChoice.Sen.liberal_paradox`](../PhilLib/Ethics/LiberalParadox.lean#L59) · [Trilemma](Graph.html#PhilLib.SocialChoice.Sen.liberal_paradox) · [Guide](Welfare.md)

Two decisive pairs and a unanimous comparison generate the obstruction in a particular profile. Sen quantifies over domains and decision functions. The local trilemma tests this profile.

**Competing reading**  If rights are permissions to choose actions rather than unconditional control of social pairs, the two imposed edges need separate justification.

<a id="review-iia"></a>

### [Independence of irrelevant alternatives](Theories.md#topic-iia)

**primary** · [Kenneth Arrow, A Difficulty in the Concept of Social Welfare (1950)](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Condition 3, agreement of individual orderings on the available alternatives

**revise** · [`PhilLib.SocialChoice.Sen.RightsScope.strict_iia_conflict`](../PhilLib/Ethics/RightsScope.lean#L353) · [Conflict](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.strict_iia_conflict) · [Guide](RightsScope.md)

For strict comparisons of distinct alternatives a bit fixes the other direction. In the presence of indifference, agreement on a single strict direction need not specify the restriction to the pair.

**Competing reading**  Require both directions to agree. On weak ballots this weakens the invariance demand strictly, so the existing restricted-domain conflict cannot simply be transferred.

**Revised comparison**  [`PhilLib.SocialChoice.weak_iia`](../PhilLib/Social/Domain.lean#L149) · [Strict](Graph.html#PhilLib.SocialChoice.weak_iia) · [Guide](PracticeReview.md)

<a id="review-arrow"></a>

### [Arrow impossibility theorem](Theories.md#topic-arrow)

**primary** · [Kenneth Arrow, A Difficulty in the Concept of Social Welfare (1950)](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf) · Ordering assumptions and Condition 3 on irrelevant alternatives

**revise** · [`PhilLib.SocialChoice.arrow`](../PhilLib/Social/Arrow.lean#L261) · [Equivalent](Graph.html#PhilLib.SocialChoice.arrow) · [Guide](Choice.md)

The paper allows indifference. The Lean projection theorem uses strict individual rankings, a finite voter roll, three distinguished alternatives, unanimity and pair independence. It proves a variant with its own premises.

**Competing reading**  If ties are allowed a dictator can settle strict conflicts while another rule breaks individual ties. Exact projection then requires a stronger indifference clause.

**Revised comparison**  [`PhilLib.SocialChoice.strict_iia_iff`](../PhilLib/Social/Domain.lean#L121) · [Equivalent](Graph.html#PhilLib.SocialChoice.strict_iia_iff) · [Guide](PracticeReview.md)

<a id="review-majority"></a>

### [Majority voting and the Condorcet cycle](Theories.md#topic-majority)

**primary** · [Duncan Black, On the Rationale of Group Decision-making (1948)](https://datalaundering.com/download/JofPE-1948-56-23-34.pdf) · pp. 29–30, single-peaked preferences and the majority ordering

**revise** · [`PhilLib.SocialChoice.Sen.same_constraints`](../PhilLib/Ethics/LiberalParadox.lean#L39) · [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.same_constraints) · [Guide](Welfare.md)

Matching the three edges of a cycle with rights constraints concerns one configuration. Black isolates a domain in which a common ordering of options prevents the cycle. The repair proves transitivity for three strict ballots.

**Competing reading**  Allow a voter to rank a middle alternative last on the shared axis. The protection argument can fail. The older profile shows that transitivity is no longer guaranteed.

**Revised comparison**  [`PhilLib.SocialChoice.peaks_order`](../PhilLib/Social/Domain.lean#L84) · [Implies](Graph.html#PhilLib.SocialChoice.peaks_order) · [Guide](PracticeReview.md)

<a id="review-gibbard"></a>

### [Gibbard–Satterthwaite theorem](Theories.md#topic-gibbard)

**primary** · [Allan Gibbard, Manipulation of Voting Schemes (1973)](https://kylewoodward.com/blog-data/pdfs/references/gibbard-econometrica-1973A.pdf) · p. 595, corollary for voting schemes

**qualify** · [`PhilLib.SocialChoice.range_iff`](../PhilLib/Social/Range.lean#L91) · [Equivalent](Graph.html#PhilLib.SocialChoice.range_iff) · [Guide](Choice.md)

The decisive set of options is the attainable range. In the strict-ballot proof one voter gets their best attainable option with at least three attainable alternatives and the stated roll.

**Competing reading**  Allow only two attainable outcomes. Strategy-proof threshold rules can evade dictatorship. Allowing ties also changes how a unique winner is selected.

<a id="source-mathematics"></a>

## Philosophy of mathematics

<a id="review-hume"></a>

### [Hume's Principle](Theories.md#topic-hume)

**primary** · [Gottlob Frege, 1884, Die Grundlagen der Arithmetik](https://www.gutenberg.org/files/48312/48312-h/48312-h.htm) · Sections 63 and 72–73, one-to-one correspondence and equality of numbers.

**retain** · [`PhilLib.Abstraction.strict_criteria`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L66) · [Strict](Graph.html#PhilLib.Abstraction.strict_criteria) · [Guide](Interactions.md)

The text warrants equal numbers for equinumerous concepts. The proof separates coextension from equinumerosity by singleton predicates of two different individuals. It uses a distinct type for numbers.

**Competing reading**  With at most one individual the separating singleton example disappears and the two criteria agree extensionally. Single-sorted abstraction raises an additional existence question.

<a id="review-extensions"></a>

### [Basic Law V and the diagonal objection](Theories.md#topic-extensions)

**primary** · [Gottlob Frege, 1893, Grundgesetze der Arithmetik, Band I](https://www.korpora.org/Frege/PDF/gga1_o_corr.pdf) · Sections 9–10, especially p. 16, identification of value-ranges in the modernized transcription.

**qualify** · [`PhilLib.Abstraction.criterion_conflict`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L76) · [Conflict](Graph.html#PhilLib.Abstraction.criterion_conflict) · [Guide](Interactions.md)

Frege identifies value-ranges by pointwise agreement. The conflict compares coextension, the predicate specialization of this test, with equinumerosity as rival definitions of a single identity relation over a domain with two individuals.

**Competing reading**  Separate abstraction operators allow both criteria in different codomains. An inconsistency of unrestricted single-sorted extension formation requires the separate diagonal argument.

<a id="review-logicism"></a>

### [Logicism](Theories.md#topic-logicism)

**primary** · [Gottlob Frege, 1884, Die Grundlagen der Arithmetik](https://www.gutenberg.org/files/48312/48312-h/48312-h.htm) · Sections 76–77, immediate succession by deletion and the successor of zero.

**retain** · [`PhilLib.FregeStep.one_iff`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L90) · [Equivalent](Graph.html#PhilLib.FregeStep.one_iff) · [Guide](Institutions.md)

Deletion of one instance from a concept defines predecessor. The proof shows that zero is immediately followed exactly by the number of any singleton. The fixed domain must supply an individual.

**Competing reading**  A one-element domain already runs out of fresh individuals after one. Infinitely many successors require additional domain resources or a single-sorted construction.

<a id="review-formalism"></a>

### [Formalism](Theories.md#topic-formalism)

**primary** · [David Hilbert, 1926, On the Infinite](https://lawrencecpaulson.github.io/papers/on-the-infinite.pdf) · English translation p. 199, consistency test after group V of the axioms.

**qualify** · [`PhilLib.FormalGame.explosion_iff`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L28) · [Equivalent](Graph.html#PhilLib.FormalGame.explosion_iff) · [Guide](Institutions.md)

Hilbert tests whether a proof can terminate in a designated contradiction. This theorem identifies avoidance of one token with nontriviality exactly under explosion. It gives a metatheoretic characterization without supplying Hilbert’s finitist consistency proof.

**Competing reading**  A game without explosion may generate an absurdity token and still leave other tokens underivable. For a finitist program, a separate constraint on the consistency proof matters.

<a id="review-intuitionism"></a>

### [Mathematical intuitionism](Theories.md#topic-intuitionism)

**primary** · [Saul A. Kripke, 1965, Semantical Analysis of Intuitionistic Logic I](https://www.princeton.edu/~hhalvors/restricted/kripke_intuitionism.pdf) · Pp. 95–96, quantificational model and clauses (e)–(f).

**qualify** · [`PhilLib.Witnesses.branch_strict`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L103) · [Strict](Graph.html#PhilLib.Witnesses.branch_strict) · [Guide](Institutions.md)

Existential truth at a node requires a local instance. Using a constant domain, the fork has an irrefutable existential at the root with no single irrefutable candidate. The witness is an application of the semantic clauses.

**Competing reading**  If each branch reaches a common extension, the specific incompatible terminal branches of the example are disallowed. Varying domains would also require tracking when a candidate becomes available.

<a id="review-structuralism"></a>

### [Mathematical structuralism](Theories.md#topic-structuralism)

**primary** · [Richard Dedekind, 1888, The Nature and Meaning of Numbers](https://sgslogic.net/t20/courses/math140/dedekind-book.pdf) · Sections 71, 80 and 132, simply infinite systems, induction and similarity.

**retain** · [`PhilLib.Positions.categorical`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L92) · [Equivalent](Graph.html#PhilLib.Positions.categorical) · [Guide](Institutions.md)

Induction as full generation permits a unique base- and successor-preserving transport between presentations. The companion inverse theorem supplies the isomorphism. Iteration counts use external natural numbers with zero as the base index.

**Competing reading**  First-order induction schemata allow nonstandard models. The argument that every point has an external finite coordinate need not hold there.

<a id="review-platonism"></a>

### [Mathematical Platonism](Theories.md#topic-platonism)

**primary** · [Paul Benacerraf, 1973, Mathematical Truth](https://thatmarcusfamily.org/philosophy/Course_Websites/Readings/Benacerraf%20-%20Mathematical%20Truth.pdf) · P. 671, causal connection to the referents of a mathematical statement.

**revise** · [`PhilLib.MathAccess.access_trilemma`](../PhilLib/PhilosophyOfMathematics/Access.lean#L79) · [Trilemma](Graph.html#PhilLib.MathAccess.access_trilemma) · [Guide](Institutions.md)

The causal requirement concerns knowing a sentence and its referents. PhilLib had isolated a de re analogue with stipulated isolation of abstract objects. It left the separate issue of explaining reliable acceptance unrepresented.

**Competing reading**  An explanatory demand can concern a community’s success without requiring direct causal access to each object. The revised trilemma isolates the further premise that platonism precludes such an explanation.

**Revised comparison**  [`PhilLib.MathAccess.explanatory_trilemma`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L59) · [Trilemma](Graph.html#PhilLib.MathAccess.explanatory_trilemma) · [Guide](OntologyReview.md)

<a id="source-religion"></a>

## Philosophy of religion

<a id="review-ontological"></a>

### [Modal ontological arguments](Theories.md#topic-ontological)

**primary** · [Alvin Plantinga, 1974, The Nature of Necessity](https://discere.pusc.it/pluginfile.php/84744/mod_folder/content/0/Plantinga_Nature%20of%20Necessity.pdf) · Chapter X, §7, A Victorious Modal Version, premises (34)–(36).

**qualify** · [`PhilLib.Ontological.necessary_iff_euclidean`](../PhilLib/Religion/Ontological.lean#L35) · [Equivalent](Graph.html#PhilLib.Ontological.necessary_iff_euclidean) · [Guide](Ontological.md)

The argument assumes possible exemplification of maximal greatness and relates greatness to excellence in every world. The theorem isolates the propositional move from possible necessity to necessity across all valuations. A Euclidean frame suffices and is necessary for this unrestricted schema.

**Competing reading**  Restricting admissible propositions to those expressing stable essential properties can validate a particular instance on a weaker frame. The theorem supplies neither an individual witness nor the possibility premise.

<a id="review-cosmological"></a>

### [Cosmological arguments](Theories.md#topic-cosmological)

**primary** · [Thomas Aquinas, c. 1265–1268, Summa Theologiae, First Part](https://www.newadvent.org/summa/1002.htm) · Question 2, article 3, second and third ways, especially the regress of causes of necessity.

**qualify** · [`PhilLib.Cosmological.existence`](../PhilLib/Religion/Cosmological.lean#L61) · [Implies](Graph.html#PhilLib.Cosmological.existence) · [Guide](Empirical.md)

Aquinas distinguishes contingency, necessity and the source of necessity. The proof combines a supplied explanatory rule with well-foundedness and nonemptiness to get a noncontingent root. It omits the temporal argument and the identification of a deity.

**Competing reading**  A series can be temporally beginningless while admitting a simultaneous sustaining explanation. Replacing explanatory priority by an earlier date introduces a distinct stronger premise.

<a id="review-teleological"></a>

### [Arguments from design](Theories.md#topic-teleological)

**primary** · [Elliott Sober, 2004, The Design Argument](https://www.ifac.univ-nantes.fr/IMG/pdf/Sober_The_Design_Argument.pdf) · Chapter 6, pp. 119–120, likelihood and posterior comparisons using Bayes’s theorem.

**qualify** · [`PhilLib.Design.prior_matters`](../PhilLib/Religion/Design.lean#L87) · [Separates](Graph.html#PhilLib.Design.prior_matters) · [Guide](Empirical.md)

A higher probability of the observation given design does not fix the posterior without the priors. A finite count model beats every particular rival by likelihood while leaving design short of a majority.

**Competing reading**  Treating the test as relative evidential support alone preserves the positive verdict. Changing the prior weights can instead overturn the posterior ranking.

<a id="review-evil"></a>

### [Problem of evil](Theories.md#topic-evil)

**primary** · [William L. Rowe, 1979, The Problem of Evil and Some Varieties of Atheism](https://rintintin.colorado.edu/~vancecd/phil201/Rowe.pdf) · Pp. 335–336, note 1 and argument premises 1–2.

**revise** · [`PhilLib.Evil.gratuitous_conflict`](../PhilLib/Religion/Evil.lean#L76) · [Conflict](Graph.html#PhilLib.Evil.gratuitous_conflict) · [Guide](Empirical.md)

Rowe gives an evidential argument and specifies conditions on loss of a greater good and permission of an equally bad or worse evil. A primitive reason flag hid the dependence of preventability on the available plans.

**Competing reading**  If one plan avoids loss and a different plan avoids further harm, neither need avoid both. The new model shows that the action-level gratuitousness premise itself supplies preventability, changing which premises are necessary.

**Revised comparison**  [`PhilLib.Prevention.knowledge_good`](../PhilLib/Religion/Prevention.lean#L67) · [Implies](Graph.html#PhilLib.Prevention.knowledge_good) · [Guide](OntologyReview.md)

<a id="source-action"></a>

## Philosophy of action

<a id="review-alternatives"></a>

### [Principle of alternative possibilities](Theories.md#topic-alternatives)

**primary** · [Harry Frankfurt, Alternate Possibilities and Moral Responsibility (1969, abridged)](https://iweb.langara.ca/rjohns/files/2016/10/frankfurt_pap_edited.pdf) · Opening principle and the Black and Jones intervention case

**qualify** · [`PhilLib.Agency.pap_conflict`](../PhilLib/Ethics/Alternatives.lean#L108) · [Conflict](Graph.html#PhilLib.Agency.pap_conflict) · [Guide](Interactions.md)

The device closes the alternative while remaining idle in the actual sequence. The conflict also needs an attribution to that sequence. The device alone supplies no verdict of responsibility.

**Competing reading**  A defender of alternatives can count a prior sign or a different way of acting. That enlarges the outcome space and may restore an alternative.

<a id="review-responsibility"></a>

### [Moral responsibility](Theories.md#topic-responsibility)

**primary** · [Harry Frankfurt, Alternate Possibilities and Moral Responsibility (1969, abridged)](https://iweb.langara.ca/rjohns/files/2016/10/frankfurt_pap_edited.pdf) · Black stays out of the sequence when Jones decides independently

**qualify** · [`PhilLib.Histories.source_strict`](../PhilLib/Action/Histories.lean#L109) · [Strict](Graph.html#PhilLib.Histories.source_strict) · [Guide](Agency.md)

The strictness witness assumes attribution in the standby and open cases. The text motivates the contrast without proving that ownership alone settles blame.

**Competing reading**  A historical account may withhold ownership after manipulation. That removes the standby attribution on which the separation relies.

<a id="review-determinism"></a>

### [Free will and determinism](Theories.md#topic-determinism)

**primary** · [Peter van Inwagen, The Incompatibility of Free Will and Determinism (1975)](https://eclass.uoa.gr/modules/document/file.php/PHS688/Inwagen-IncompatibilityFreeDeterminism-1975.pdf) · Section I, specification of a state and the laws

**qualify** · [`PhilLib.Histories.deterministic_strict`](../PhilLib/Action/Histories.lean#L65) · [Strict](Graph.html#PhilLib.Histories.deterministic_strict) · [Guide](Agency.md)

Agreement on the full continuation entails agreement on one recorded action. A settled action can occur in otherwise different futures. Only histories compatible with fixed antecedents should enter this test.

**Competing reading**  If futures are individuated solely by this act, the observation becomes injective and the converse follows. No incompatibilist conclusion follows from projection alone.

<a id="review-action-causation"></a>

### [Agent causation](Theories.md#topic-action-causation)

**primary** · [Roderick Chisholm, Human Freedom and the Self (1964)](https://iweb.langara.ca/rjohns/files/2016/10/chisholm_free_will.pdf) · Discussion of immanent and transeunt causation in the reprint

**qualify** · [`PhilLib.Initiation.direct_strict`](../PhilLib/Action/Initiation.lean#L94) · [Strict](Graph.html#PhilLib.Initiation.direct_strict) · [Guide](Agency.md)

An agent producing the target directly also originates a chain. A chain through an intervening event need not have an agent as its final direct cause. Agency in the text concerns some event involved in the action.

**Competing reading**  Excluding any event contribution to the target needs a further restriction on joint causes. Distinct sorts of producers alone permit both.

<a id="review-intention"></a>

### [Intention](Theories.md#topic-intention)

**primary** · [Donald Davidson, Actions, Reasons, and Causes (1963)](https://math-wiki.com/images/f/f6/Donald_davidson.pdf) · Section I, switch, light and prowler example, reprint pp. 4–5

**revise** · [`PhilLib.Intention.foresight_strict`](../PhilLib/Action/Intention.lean#L63) · [Strict](Graph.html#PhilLib.Intention.foresight_strict) · [Guide](Agency.md)

Davidson has the agent alert the prowler unwittingly. The existing lamp case gives the agent advance awareness. Its extra foreseen effect therefore belongs to a deliberate variant.

**Competing reading**  Hold the selected means and goal fixed and vary awareness of the alert. The plan stays the same while the strict surplus of foreseen effects can disappear.

**Revised comparison**  [`PhilLib.Intention.alert_strict`](../PhilLib/Action/Descriptions.lean#L42) · [Strict](Graph.html#PhilLib.Intention.alert_strict) · [Guide](PracticeReview.md)

<a id="review-reasons"></a>

### [Reasons and action explanation](Theories.md#topic-reasons)

**primary** · [Donald Davidson, Actions, Reasons, and Causes (1963)](https://math-wiki.com/images/f/f6/Donald_davidson.pdf) · Section I, primary reasons, C1 and the second thesis, reprint pp. 3–5

**qualify** · [`PhilLib.Reasons.causal_strict`](../PhilLib/Action/Reasons.lean#L75) · [Strict](Graph.html#PhilLib.Reasons.causal_strict) · [Guide](Agency.md)

The text relates a pro-attitude and a belief to an action under a description. The four cases compress the pair into a consideration and encode guidance separately. They illustrate why causal efficacy can be too permissive.

**Competing reading**  A causal theorist can require the right causal route. With a bridge from that restricted relation to guidance, the deviant witness no longer separates the analyses.

<a id="source-aesthetics"></a>

## Aesthetics

<a id="review-art"></a>

### [Definitions of art](Theories.md#topic-art)

**primary** · [Jerrold Levinson, Defining Art Historically (1979)](https://is.muni.cz/el/phil/podzim2020/DU2345/um/week_1_introduction_what_is_art/Levinson_Defining_Art_Historically.pdf) · Formulation (R), indexed passage on proprietary right and intended regard

**revise** · [`PhilLib.Art.least_iff`](../PhilLib/Aesthetics/Art.lean#L45) · [Equivalent](Graph.html#PhilLib.Art.least_iff) · [Guide](Institutions.md)

The least closed history theorem uses a bare intention predicate. The historical proposal also restricts whose intention can count. A submitted plan can lack proprietary standing.

**Competing reading**  Require the title holder’s intention. Every screened history survives forgetting standing, but a stranger’s projected mode of regard need no longer extend a lineage.

**Revised comparison**  [`PhilLib.Art.standing_strict`](../PhilLib/Aesthetics/Standing.lean#L60) · [Strict](Graph.html#PhilLib.Art.standing_strict) · [Guide](PracticeReview.md)

<a id="review-judgment"></a>

### [Aesthetic judgment](Theories.md#topic-judgment)

**primary** · [David Hume, Of the Standard of Taste (1757)](https://davidhume.org/texts/empl1/st) · Paragraph identifying true judges and their joint verdict

**revise** · [`PhilLib.Taste.standard_iff`](../PhilLib/Aesthetics/Judgment.lean#L62) · [Equivalent](Graph.html#PhilLib.Taste.standard_iff) · [Guide](Institutions.md)

Factorization through description says nothing about who counts as a judge. Hume specifies qualifications including practice, comparison and freedom from prejudice.

**Competing reading**  Fix a qualified panel independently. Agreement among its members can coexist with a dissenting observer. Unanimity within the panel is itself a strong reading of joint verdict.

**Revised comparison**  [`PhilLib.Taste.qualified_strict`](../PhilLib/Aesthetics/Standing.lean#L87) · [Strict](Graph.html#PhilLib.Taste.qualified_strict) · [Guide](PracticeReview.md)

<a id="review-aesthetic-value"></a>

### [Aesthetic value](Theories.md#topic-aesthetic-value)

**primary** · [Kendall Walton, Categories of Art (1970)](https://kevinjpatton.com/teaching/phil_3230/readings/Kendall%20Walton%20-%20Categories%20of%20art.pdf) · Sections II–III, standard features and the Guernicas example

**qualify** · [`PhilLib.Taste.contextual_strict`](../PhilLib/Aesthetics/Judgment.lean#L42) · [Strict](Graph.html#PhilLib.Taste.contextual_strict) · [Guide](Institutions.md)

The example motivates dependence on the category in which features are perceived. Adding an unconstrained category index permits more verdict functions than fixing a visible feature alone.

**Competing reading**  A historically correct category rule constrains admissible indices. When category is determined by the visible features on a sample, the strict separation disappears there.

<a id="source-law"></a>

## Philosophy of law

<a id="review-positivism"></a>

### [Legal positivism](Theories.md#topic-positivism)

**primary** · [H. L. A. Hart, Positivism and the Separation of Law and Morals (1958)](https://legal-wires.com/content/files/2024/11/Hart.pdf) · Part I, pp. 597–599, moral criteria in legal systems

**qualify** · [`PhilLib.Recognition.incorporation_iff`](../PhilLib/Law/Validity.lean#L30) · [Equivalent](Graph.html#PhilLib.Recognition.incorporation_iff) · [Guide](Institutions.md)

Contingent moral tests are compatible with the distinction under discussion. A conjunctive incorporation test gives the same extension as pedigree exactly when every sourced norm already qualifies.

**Competing reading**  A rule authorizing appeal to morality in the absence of a sourced norm can expand the extension. That rule has a different logical form.

<a id="review-natural-law"></a>

### [Natural law theory](Theories.md#topic-natural-law)

**primary** · [Thomas Aquinas, Summa Theologiae](https://www.newadvent.org/summa/2096.htm#article4) · I–II, q. 96, a. 4, unjust laws, scandal and disturbance

**qualify** · [`PhilLib.Recognition.collateral_iff`](../PhilLib/Law/Validity.lean#L106) · [Equivalent](Graph.html#PhilLib.Recognition.collateral_iff) · [Guide](Institutions.md)

Aquinas distinguishes unjust demands that may be complied with to avoid further harm from demands contrary to divine good. In the model grave defect leaves a collateral requirement only if no bar applies.

**Competing reading**  If the question is whether the enactment itself binds in conscience, external reasons to comply cannot by themselves rehabilitate its authority.

<a id="review-legal-interpretation"></a>

### [Legal interpretation](Theories.md#topic-legal-interpretation)

**primary** · [Riggs v. Palmer, 115 N.Y. 506 (1889)](https://www.nycourts.gov/reporter/archives/riggs_palmer.htm) · Earl’s opinion on legislative purpose and common law maxims, Gray’s dissent on testamentary rules

**qualify** · [`PhilLib.Statute.opposed_conflict`](../PhilLib/Law/Interpretation.lean#L55) · [Conflict](Graph.html#PhilLib.Statute.opposed_conflict) · [Guide](Institutions.md)

The opinions divide over allowing a killer to take under the will. The model isolates opposed constraints on permissible resolutions. Its purpose and intent labels do not assign the judges to two exclusive schools.

**Competing reading**  A court might treat public policy as an independent ground for an exception. That changes the admissible readings before the conflict test is applied.
