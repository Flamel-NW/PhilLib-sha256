# Countermodels and scope of arguments

[Classic cases](CaseFidelity.md) · [Argument register](Concepts.md#arguments-and-examples) · [Transfer criteria](WitnessTransfer.md) · [Structured data](Countermodels.json)

This companion reviews the other 126 records in the argument index. It links 424 distinct results, including 300 indexed comparisons, and 130 compiled examples. Each heading identifies a question about a particular formal reading.

A published witness retains the example in the cited work, allowing renaming and explicit coding. A reconstruction changes the setting of a published argument. A library construction uses a new witness for the stated question. A scope check examines a theorem or its applicability. These labels do not assign priority. See [theorem attributions](Derivations.md) for the individual proofs.

A passage may be in a translation, reprint or later formal treatment. A searchable transcript gives the surrounding argument through indexed text of the work. OCR can distort formulas, columns and pagination. Short excerpts alone count as indexed text. A quotation identifies indirect access. The access count below concerns the first reference in each record. Further sources are labeled separately.

Transfer notes describe what to preserve and where an inference may fail. The related links are reading suggestions. Only the linked Lean statements and examples certify formal results. Necessity requires a converse or an appropriate counterexample.

## Coverage

| Area | Published witness | Reconstruction | Library construction | Scope check | Tests |
| --- | ---: | ---: | ---: | ---: | ---: |
| [Logic and language](#area-logic) | 2 | 11 | 17 | 4 | 34 |
| [Knowledge and metaphysics](#area-being) | 2 | 15 | 14 | 3 | 35 |
| [Action, value and related debates](#area-practice) | 2 | 11 | 18 | 0 | 31 |
| [Inference, decision and mathematics](#area-inquiry) | 2 | 7 | 13 | 5 | 30 |

Passage · 108 / Searchable transcript · 18

<a id="area-logic"></a>

## Logic and language

- [The self-defeating announcement](#counter-announcement)
- [Empty descriptions and negation](#counter-king)
- [The morning and evening star](#counter-venus)
- [The liar sentence](#counter-liar)
- [A shifting boundary](#counter-sorites)
- [Normality alone does not yield reflexivity](#counter-t)
- [Barcan and converse directions](#counter-barcan)
- [The diagonal objection to unrestricted extensions](#counter-law-v)
- [Conservativity under vocabulary change](#counter-merging)
- [A shared witness and the diagonal relation](#counter-quantifier-order)
- [An empty name and the two quantifier rules](#counter-empty-term)
- [The chain, the diamond and the fork](#counter-information-growth)
- [Comparing S4 and KD45 theorem sets](#counter-axiom-inclusion)
- [Borrowed names and identifying descriptions](#counter-borrowing)
- [Conjunct order and a definite description](#counter-filtering)
- [A valid consequent with an unrelated letter](#counter-sharing)
- [Material detachment with a glut](#counter-detach)
- [CK with success or weak centering](#counter-ck)
- [Removing a defeater while one best alternative remains](#counter-promotion)
- [Next, until and recurrence at a terminal instant](#counter-final)
- [Both tenses on disconnected dates](#counter-disconnected)
- [Inferential role and truth across interpretations](#counter-roles)
- [Typed truth, a partial fixed point and classical revision](#counter-truth-hierarchy)
- [The liar, the truth teller and delayed reports](#counter-revision)
- [Scalar alternatives and symmetry](#counter-scalar)
- [Delayed evidence and branch-dependent witnesses](#counter-delayed-witness)
- [An empty selection and conditional excluded middle](#counter-no-selection)
- [A component outside a bounded map’s image](#counter-omitted-world)
- [Tie-free changes approaching the center](#counter-unattained-minimum)
- [Changing only the conclusion standard](#counter-mixed-designation)
- [A joint commitment invisible in the unary profile](#counter-joint-material-license)
- [A command taken for a request](#counter-mistaken-force)
- [Individually consistent but jointly impossible exclusions](#counter-secondary-competitors)
- [Makinson’s one-edge counterexample to rational monotonicity](#counter-makinson-edge)

<a id="counter-announcement"></a>

### The self-defeating announcement

**Reconstruction** · [Argument](Concepts.md#case-announcement) · [Area](#area-logic)

**Claim at issue**  Must the content of a truthful announcement remain true immediately after the update?

**Passage**  Hans P. van Ditmarsch, Wiebe van der Hoek and Barteld P. Kooi (2005), [Playing Cards with Hintikka](https://staff.fnwi.uva.nl/d.j.n.vaneijck2/courses/esslli08/playingCards2005_8.pdf), pp. 124–126, Moore formula, Figure 9 and Definition 4. A true report combining a fact with the hearer’s ignorance can destroy its own truth. The library takes the hearer’s perspective and omits the speaker’s outer knowledge operator. [Record](Bibliography.md#ditmarsch-2005)

**Competing reading**  Announcing the fact alone can teach it. Learning whether the initial report was true also differs from preserving its updated content.

**Transfer**  Failure travels along any accessible edge from a point satisfying the fact to one falsifying it. Carrying the Moore result over to unrestricted knowability additionally uses reflexivity assumptions.

**Assumptions and limits**  One such edge suffices even without global reflexivity. The absence of executable announcements makes success vacuous on a fixed relation. The source’s formula-level test quantifies over models.

- [`PublicAnnouncement.moore_self_refuting`](../PhilLib/Epistemology/PublicAnnouncement.lean#L135)
- [`PublicAnnouncement.moore_success_iff`](../PhilLib/Epistemology/PublicAnnouncement.lean#L140) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.moore_success_iff)
- [`PublicAnnouncement.knowability_iff_moore_success`](../PhilLib/Epistemology/PublicAnnouncement.lean#L162) · [Equivalent](Graph.html#PhilLib.PublicAnnouncement.knowability_iff_moore_success)

- [Test · One accessible counterinstance already makes a Moore report executable and unsuccessful.](../PhilLibTest/CounterLogic.lean#L11)

Compare with [Knowability and the Moore conjunction](Countermodels.md#counter-fitch) · [Normality alone does not yield reflexivity](Countermodels.md#counter-t)

<a id="counter-king"></a>

### Empty descriptions and negation

**Reconstruction** · [Argument](Concepts.md#case-king) · [Area](#area-logic)

**Claim at issue**  Does denying that the king is bald commit one to a uniquely existing nonbald king?

**Passage**  Bertrand Russell (1905), [On Denoting](https://www.informationphilosopher.com/solutions/philosophers/russell/Mind-1905-On_Denoting.pdf), p. 490, primary and secondary occurrences under negation. Russell distinguishes denying the entire quantified claim from attributing a negative property to the present king of France. [Record](Bibliography.md#russell-1905)

**Competing reading**  A partial analysis leaves both polarities undefined when unique existence fails. Quantified wide negation is true there.

**Transfer**  Keeping the denotation of the descriptive predicate and equality fixed transports the scope distinction into the monadic syntax. Restricting the context to one bearer erases it.

**Assumptions and limits**  Failure of uniqueness suffices even with many bearers. No assumption about baldness is required.

- [`Language.scope_negation`](../PhilLib/Language/Reference.lean#L70)
- [`Language.gap`](../PhilLib/Language/Descriptions.lean#L54)
- [`Language.negation_agreement`](../PhilLib/Language/Descriptions.lean#L43) · [Equivalent](Graph.html#PhilLib.Language.negation_agreement)
- [`Language.Monadic.narrow_strict`](../PhilLib/Language/DescriptionSyntax.lean#L117) · [Strict](Graph.html#PhilLib.Language.Monadic.narrow_strict)

- [Test · Two kings suffice to reproduce both the scope split and the presupposition gap.](../PhilLibTest/CounterLogic.lean#L22)

Compare with [Conjunct order and a definite description](Countermodels.md#counter-filtering) · [An empty name and the two quantifier rules](Countermodels.md#counter-empty-term)

<a id="counter-venus"></a>

### The morning and evening star

**Reconstruction** · [Argument](Concepts.md#case-venus) · [Area](#area-logic)

**Claim at issue**  Does sameness of reference alone entail sameness of recognition?

**Passage**  Gottlob Frege (1892), [On Sense and Reference (excerpt translated by Max Kölbel)](https://www.ub.edu/grc_logos/wp-content/uploads/files_publication/1263459298-Sense%26Reference.pdf), p. 27, evening and morning star, Kölbel translation. One referent can be presented by different senses. The recognition predicate in Lean illustrates a possible cognitive difference. [Record](Bibliography.md#frege-1892)

**Competing reading**  Extensional predicates factor through denotation. Recognition attached to a guise can vary over a single denotation fiber.

**Transfer**  Distinct guises mapping to one object suffice if the response differs. Co-reference at one world transfers to all worlds for two rigid terms in the fixed domain. Rigidity by itself imposes no restriction on recognition.

**Assumptions and limits**  One object suffices for the guise example. A transworld separation instead requires variation in a denotation.

- [`Language.Venus.recognition_not_extensional`](../PhilLib/Language/Reference.lean#L49)
- [`Language.substitutable`](../PhilLib/Language/Reference.lean#L32)
- [`Language.contingent_coreference`](../PhilLib/Language/Reference.lean#L24)
- [`Language.necessary_identity`](../PhilLib/Language/Reference.lean#L19)

- [Test · No object predicate can reproduce a guise-sensitive response, even with just one referent.](../PhilLibTest/CounterLogic.lean#L33)

Compare with [Borrowed names and identifying descriptions](Countermodels.md#counter-borrowing) · [A bearer that disappears without changing identity](Countermodels.md#counter-absent-bearer)

<a id="counter-liar"></a>

### The liar sentence

**Reconstruction** · [Argument](Concepts.md#case-liar) · [Area](#area-logic)

**Claim at issue**  Can a self-denying sentence have an exhaustive and consistent fixed value?

**Passage**  Alfred Tarski (1944), [The Semantic Conception of Truth and the Foundations of Semantics](https://inters.org/files/tarski1944.pdf), §§7–8, liar antinomy and semantic closure. Tarski isolates assumptions producing the antinomy in a semantically closed language. The support equation here takes the self-denying content as given. [Record](Bibliography.md#tarski-1944)

**Competing reading**  K3 permits a gap, LP a glut. A classical revision sequence can instead alternate without reaching a fixed value.

**Transfer**  Equality of the positive and negative components is invariant under exchanging them. Transport to consistent partial fixed points retains only the gap. Transport to classical two-valued stages loses both solutions.

**Assumptions and limits**  Rejecting either exhaustiveness or consistency restores a solution. A fixed value alone gives no syntactic self-reference construction.

- [`Truth.liar_trilemma`](../PhilLib/Language/Truth.lean#L50) · [Trilemma](Graph.html#PhilLib.Truth.liar_trilemma)
- [`Truth.k3_iff`](../PhilLib/Language/Truth.lean#L61) · [Equivalent](Graph.html#PhilLib.Truth.k3_iff)
- [`Truth.lp_iff`](../PhilLib/Language/Truth.lean#L69) · [Equivalent](Graph.html#PhilLib.Truth.lp_iff)
- [`Language.FixedPointTruth.denial_iff`](../PhilLib/Language/TruthSupport.lean#L37) · [Equivalent](Graph.html#PhilLib.Language.FixedPointTruth.denial_iff)

- [Test · A solution admissible under both three-valued policies would have to be both gap and glut.](../PhilLibTest/CounterLogic.lean#L41)

Compare with [The liar, the truth teller and delayed reports](Countermodels.md#counter-revision) · [Typed truth, a partial fixed point and classical revision](Countermodels.md#counter-truth-hierarchy) · [Material detachment with a glut](Countermodels.md#counter-detach)

<a id="counter-sorites"></a>

### A shifting boundary

**Reconstruction** · [Argument](Concepts.md#case-sorites) · [Area](#area-logic)

**Claim at issue**  Do opposite endpoints imply a single place at which every precisification changes verdict?

**Passage**  Crispin Wright (1975), [On the Coherence of Vague Predicates](https://crispinjwright.com/wp-content/uploads/2019/04/wright-1975-on-the-coherence-of-vague-predicates.pdf), On the Coherence of Vague Predicates, discussion of tolerance, PDF pp. 13–14. Wright connects tolerance to small changes that escape ordinary discrimination. Lean tests the stronger premise of unrestricted forward preservation along a finite series. [Record](Bibliography.md#wright-1975)

**Competing reading**  A precisification can have a sharp transition at its own index. Requiring one common index across all precisifications is stronger.

**Transfer**  A shared transition is a uniform witness. The reversal from individual witnesses to one common witness fails with two precisifications and two steps, just as it does for the diagonal relation.

**Assumptions and limits**  Endpoint disagreement alone forces a failed step for each precisification, without monotonicity. With only one step the failure must be shared.

- [`Vagueness.boundary`](../PhilLib/Language/Vagueness.lean#L72)
- [`Vagueness.no_uniform_boundary`](../PhilLib/Language/Vagueness.lean#L83)
- [`Vagueness.borderline_iff`](../PhilLib/Language/Vagueness.lean#L31) · [Equivalent](Graph.html#PhilLib.Vagueness.borderline_iff)

- [Test · One step forces a shared boundary even for an arbitrary family of precisifications.](../PhilLibTest/CounterLogic.lean#L47)

Compare with [A shared witness and the diagonal relation](Countermodels.md#counter-quantifier-order) · [Two worlds requiring opposite orders](Countermodels.md#counter-uniform-order)

<a id="counter-t"></a>

### Normality alone does not yield reflexivity

**Library construction** · [Argument](Concepts.md#case-t) · [Area](#area-logic)

**Claim at issue**  Can normal rules by themselves derive that necessity implies actuality?

**Passage**  Christoph Benzmüller, Maximilian Claus and Nik Sultana (2015), [Systematic Verification of the Modal Logic Cube in Isabelle/HOL](https://arxiv.org/pdf/1507.08717), §3.1.1, axiom M and reflexivity, and §3.3.8, D over K. The correspondence identifies reflexivity as the frame condition for T. PhilLib uses a dead end and soundness to obtain a syntactic separation. [Record](Bibliography.md#benzmuller-2015)

**Competing reading**  Seriality requires a successor. Factivity requires the point itself to be accessible.

**Transfer**  The dead end is excluded by seriality. A serial two-point model with no self-edge at the test world still refutes T by making the atom true just at successors.

**Assumptions and limits**  One missing loop and a separating valuation suffice. Restricting atom valuations can hide the missing loop.

- [`Modal.valid_T_iff`](../PhilLib/Logic/ProofSystem.lean#L72)
- [`Modal.not_provable_T`](../PhilLib/Logic/ProofSystem.lean#L79)

- [Test · Replacing the dead end with a constant successor preserves failure of T despite seriality.](../PhilLibTest/CounterLogic.lean#L53)

Compare with [Comparing S4 and KD45 theorem sets](Countermodels.md#counter-axiom-inclusion) · [The self-defeating announcement](Countermodels.md#counter-announcement)

<a id="counter-barcan"></a>

### Barcan and converse directions

**Scope check** · [Argument](Concepts.md#case-barcan) · [Area](#area-logic)

**Claim at issue**  Can the two quantifier shifts be separated without empty local domains?

**Passage**  Tim S. Lyon and Eugenio Orlandelli (2023), [Nested Sequents for Quantified Modal Logics](https://arxiv.org/pdf/2307.08032v3), §2, Table 1, rows B, BF and CBF, PDF pp. 3–4. Barcan (1946), p. 2, schema 11, uses an existential with possibility and strict implication. The table in Lyon and Orlandelli treats universal box schemata, with decreasing domains for BF and increasing domains for CBF. Lean ranges over arbitrary world-indexed predicates. [Record](Bibliography.md#lyon-2023)

**Passage**  Ruth C. Barcan (1946), [A Functional Calculus of First Order Based on Strict Implication](https://www.informationphilosopher.com/solutions/philosophers/marcus/Barcan_Calculus.pdf), p. 2, axiom schema 11. The original calculus uses strict implication and the existential possibility formulation. The connection to the universal schemata depends on the dualities in the chosen semantics. [Record](Bibliography.md#barcan-1946)

**Competing reading**  Allowing only constant domains validates both. Symmetry makes the two validity tests coincide even if both fail.

**Transfer**  Keep one permanent individual and change membership of another across a one-way edge. Adding the reverse edge exposes the opposite inclusion failure.

**Assumptions and limits**  No change along any edge gives both shifts. Distinct disconnected domains are harmless. Restricting predicates invalidates the automatic use of the correspondence proof.

- [`Quantified.barcan_independent`](../PhilLib/Logic/Quantified.lean#L94) · [Independent](Graph.html#PhilLib.Quantified.barcan_independent)
- [`Quantified.symmetric_equivalence`](../PhilLib/Logic/Quantified.lean#L81) · [Equivalent](Graph.html#PhilLib.Quantified.symmetric_equivalence)
- [`Quantified.both_iff`](../PhilLib/Logic/Quantified.lean#L67) · [Equivalent](Graph.html#PhilLib.Quantified.both_iff)

- [Test · A growing edge separates Barcan from its converse until the reverse edge is added.](../PhilLibTest/CounterLogic.lean#L62)

Compare with [A bearer that disappears without changing identity](Countermodels.md#counter-absent-bearer) · [Local and unrestricted modal quantifiers](Countermodels.md#counter-inventory)

<a id="counter-law-v"></a>

### The diagonal objection to unrestricted extensions

**Reconstruction** · [Argument](Concepts.md#case-law-v) · [Area](#area-logic)

**Claim at issue**  Can all concepts on one domain receive codes in that domain that determine their extensions?

**Passage**  Gottlob Frege (1893), [Grundgesetze der Arithmetik, Band I](https://www.korpora.org/Frege/PDF/gga1_o_corr.pdf), Grundgesetze I, §§9–10 and §20, law V, transcribed PDF pp. 53 and 73. Frege relates equality of value ranges to pointwise equality of functions. PhilLib restricts the criterion to concepts and tests returning their extensions to the same domain. The diagonal is the objection to this combination. [Record](Bibliography.md#frege-1893)

**Competing reading**  A concept-valued abstraction satisfies extensionality in a larger codomain. A weaker counting criterion identifies distinct singletons.

**Transfer**  The diagonal requires predicate application to the code itself. Changing the output type to predicates blocks that application. Dropping only the direction from coextension to equal codes does not block the argument.

**Assumptions and limits**  Recovering coextension from equal codes suffices for the contradiction given unrestricted predicate formation. Finite cardinality is unnecessary.

- [`Abstraction.no_basicLawV`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L71)
- [`Abstraction.extensional_model`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L58)
- [`Abstraction.strict_criteria`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L66) · [Strict](Graph.html#PhilLib.Abstraction.strict_criteria)

- [Test · Recovering only the membership verdict at the shared code already yields the diagonal.](../PhilLibTest/CounterLogic.lean#L77)

Compare with [Zero and one with no successor of one](Countermodels.md#counter-singleton-domain)

<a id="counter-merging"></a>

### Conservativity under vocabulary change

**Library construction** · [Argument](Concepts.md#case-merging) · [Area](#area-logic)

**Claim at issue**  Does preservation of satisfaction by a reduct guarantee reflection of consequence?

**Passage**  Till Mossakowski and Oliver Kutz (2011), [The Onto-Logical Translation Graph](https://www.dfki.de/fileadmin/user_upload/import/5836_ontotrans.pdf), Definition 15 and Proposition 16, PDF pp. 10–11. Borrowing across institutions depends on conditions connecting target reducts and source models. Identifying propositional letters is a library test of lost reflection. [Record](Bibliography.md#mossakowski-kutz-2011)

**Competing reading**  Free introduction of a fresh letter allows every source valuation to expand. Merging two letters restricts valuations to those agreeing on them.

**Transfer**  A separating valuation transfers exactly when the translation admits a suitable reduct witnessing failure. Requiring every model to expand is sufficient and can be stronger than finding one countermodel.

**Assumptions and limits**  For the merged pair, one point with distinct assigned truth values suffices. A class equating the letters from the start has no such witness.

- [`Semantics.Translation.conservative_of_expansions`](../PhilLib/Foundations/Translation.lean#L104)
- [`Modal.fresh_conservative`](../PhilLib/Logic/ModalTranslation.lean#L86)
- [`Modal.merging_not_conservative`](../PhilLib/Logic/ModalTranslation.lean#L94)

- [Test · No reduct identifying two letters can realize a world distinguishing the pair.](../PhilLibTest/CounterLogic.lean#L88)

Compare with [A component outside a bounded map’s image](Countermodels.md#counter-omitted-world)

<a id="counter-quantifier-order"></a>

### A shared witness and the diagonal relation

**Library construction** · [Argument](Concepts.md#case-quantifier-order) · [Area](#area-logic)

**Claim at issue**  Does a witness for every input give one witness for all inputs?

**Passage**  Solomon Feferman (2006), [What kind of logic is “Independence Friendly” logic?](https://math.stanford.edu/~feferman/papers/hintikka_iia.pdf), Author manuscript p. 2, dependence of existential choices. Feferman discusses dependence in semantic games. The ordinary quantifier-order test isolates the role of a choice that can vary with its input. [Record](Bibliography.md#feferman-if)

**Competing reading**  A strategy responding to the input can choose that very input on the diagonal. A uniform choice cannot do so on two distinct points.

**Transfer**  The diagonal argument transports to any carrier with two distinct elements. In applications to ordering or boundaries one also needs both witness requirements to be realizable in the target vocabulary.

**Assumptions and limits**  On an inhabited singleton both orders coincide. On an empty type the existential-first reading fails while the universal-first reading passes vacuously.

- [`Language.Monadic.orders`](../PhilLib/Language/FirstOrderBridge.lean#L89)
- [`Language.Monadic.quantifier_strict`](../PhilLib/Language/FirstOrderBridge.lean#L97) · [Strict](Graph.html#PhilLib.Language.Monadic.quantifier_strict)

- [Test · Any two distinct elements transport the diagonal witness to an arbitrary domain.](../PhilLibTest/CounterLogic.lean#L96)

Compare with [A shifting boundary](Countermodels.md#counter-sorites) · [Two worlds requiring opposite orders](Countermodels.md#counter-uniform-order)

<a id="counter-empty-term"></a>

### An empty name and the two quantifier rules

**Reconstruction** · [Argument](Concepts.md#case-empty-term) · [Area](#area-logic)

**Claim at issue**  When can a term be used without qualification in universal instantiation and existential generalization?

**Passage**  Bahram Assadian (2024), [Abstraction, Truth, and Free Logic, advance online edition](https://eprints.whiterose.ac.uk/id/eprint/217947/1/pq.%20Abstraction%2C%20truth%2C%20and%20free%20logic%20.pdf), §II, PDF pp. 5–7, empty terms and policies for identity. The positive, negative and neutral evaluations treat the self-identity of an empty term differently. In the library emptiness means falling outside a designated inner range. [Record](Bibliography.md#assadian-2024)

**Competing reading**  Positive equality can hold between two occurrences of an empty term. Strict negative semantics denies that equality and neutral semantics leaves a gap.

**Transfer**  Under positive equality an outsider can be singled out by equality to itself. This probes both quantifier rules. A switch to strict evaluation invalidates that use of the equality matrix.

**Assumptions and limits**  The positive characterization concerns all matrices. A single harmless instance of a rule cannot certify denotation.

- [`FO.Free.empty_name`](../PhilLib/Logic/Free.lean#L102)
- [`FO.Free.ui_iff`](../PhilLib/Logic/Free.lean#L118) · [Equivalent](Graph.html#PhilLib.FO.Free.ui_iff)
- [`FO.Free.eg_iff`](../PhilLib/Logic/Free.lean#L136) · [Equivalent](Graph.html#PhilLib.FO.Free.eg_iff)
- [`FO.Free.ui_eg`](../PhilLib/Logic/Free.lean#L148) · [Equivalent](Graph.html#PhilLib.FO.Free.ui_eg)

- [Test · Enlarging the inner range to include the term repairs both rules at a fixed assignment.](../PhilLibTest/CounterLogic.lean#L107)

Compare with [Empty descriptions and negation](Countermodels.md#counter-king) · [Local and unrestricted modal quantifiers](Countermodels.md#counter-inventory)

<a id="counter-information-growth"></a>

### The chain, the diamond and the fork

**Library construction** · [Argument](Concepts.md#case-information-growth) · [Area](#area-logic)

**Claim at issue**  Does a common future suffice for prelinearity or excluded middle?

**Passage**  T. Lávička, T. Moraschini and J. G. Raftery (2022), [The Algebraic Significance of Weak Excluded Middle Laws](https://moraschini.github.io/files/submitted/weak%20excluded%20middle.pdf), PDF p. 17, KC and principally up-directed frames. The account of KC uses common upper bounds above a stage. PhilLib separates extension, comparability and convergence on small preorders. [Record](Bibliography.md#lavicka-2022)

**Competing reading**  A diamond permits incomparable continuations that reunite. An irreconcilable fork defeats even weak excluded middle.

**Transfer**  On the same preorder, weak excluded middle and modal convergence agree as frame tests. An individual modal valuation need not be persistent, so pointwise truth cannot simply be reused.

**Assumptions and limits**  Adding a common top repairs convergence without making the two middle stages comparable. One strict increase suffices to threaten excluded middle.

- [`IPC.linear_strict`](../PhilLib/Logic/Intuitionistic.lean#L192) · [Strict](Graph.html#PhilLib.IPC.linear_strict)
- [`IPC.em_iff`](../PhilLib/Logic/Intuitionistic.lean#L107) · [Equivalent](Graph.html#PhilLib.IPC.em_iff)
- [`IPC.weak_convergence`](../PhilLib/Logic/Goedel.lean#L112) · [Equivalent](Graph.html#PhilLib.IPC.weak_convergence)
- [`IPC.branching_conflict`](../PhilLib/Logic/Intuitionistic.lean#L200) · [Conflict](Graph.html#PhilLib.IPC.branching_conflict)

- [Test · A common top and two incomparable successors suffice for the diamond separation.](../PhilLibTest/CounterLogic.lean#L116)

Compare with [Delayed evidence and branch-dependent witnesses](Countermodels.md#counter-delayed-witness) · [Comparing S4 and KD45 theorem sets](Countermodels.md#counter-axiom-inclusion)

<a id="counter-axiom-inclusion"></a>

### Comparing S4 and KD45 theorem sets

**Scope check** · [Argument](Concepts.md#case-axiom-inclusion) · [Area](#area-logic)

**Claim at issue**  Does either S4 or KD45 contain all theorems of the other?

**Passage**  Christoph Benzmüller, Maximilian Claus and Nik Sultana (2015), [Systematic Verification of the Modal Logic Cube in Isabelle/HOL](https://arxiv.org/pdf/1507.08717), §§3.1–3.3, frame correspondences, S5 characterizations and strict inclusions. The source uses independent semantic checks for inclusions between modal systems. The library also uses derivability and soundness to separate formula sets. [Record](Bibliography.md#benzmuller-2015)

**Competing reading**  S4 requires reflexivity while KD45 requires seriality and Euclideanness together with transitivity. Both are compatible with an S5 frame.

**Transfer**  A dead end refuting T in K cannot serve as the KD45 witness. A serial transitive Euclidean relation lacking a loop can. A reflexive transitive chain failing Euclideanness supplies the other separation.

**Assumptions and limits**  The four regions concern membership of formulas in theorem sets. Common frames are compatible with independence of these predicates.

- [`Modal.s4_frames`](../PhilLib/Logic/ModalSystems.lean#L114) · [Equivalent](Graph.html#PhilLib.Modal.s4_frames)
- [`Modal.kd45_frames`](../PhilLib/Logic/ModalSystems.lean#L123) · [Equivalent](Graph.html#PhilLib.Modal.kd45_frames)
- [`Modal.systems_independent`](../PhilLib/Logic/ModalSystems.lean#L208) · [Independent](Graph.html#PhilLib.Modal.systems_independent)

- [Test · The same serial nonreflexive frame separates KD45 validation from S4 validation.](../PhilLibTest/CounterLogic.lean#L124)

Compare with [Normality alone does not yield reflexivity](Countermodels.md#counter-t) · [The chain, the diamond and the fork](Countermodels.md#counter-information-growth)

<a id="counter-borrowing"></a>

### Borrowed names and identifying descriptions

**Library construction** · [Argument](Concepts.md#case-borrowing) · [Area](#area-logic)

**Claim at issue**  Must a speaker who inherits a name pick out the unique satisfier of an associated description?

**Passage**  Saul A. Kripke (1980), [Naming and Necessity (lectures I and II)](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf), Lecture II, pp. 90–93, Feynman and chains of communication. Kripke permits borrowing despite sparse identifying knowledge and cautions against an unrestricted causal criterion. Lean stipulates which edges preserve reference. [Record](Bibliography.md#kripke-1980)

**Competing reading**  A descriptive rule can instead initiate a fresh naming. The relay rule follows a stipulated source even when the description is mistaken.

**Transfer**  Transfer to the Gödel case requires a fully rooted path and descriptions comparing the same uses. The generic test requires identification at every use. The learner-only test holds the earlier history fixed.

**Assumptions and limits**  A single path ending at a use whose description excludes the inherited bearer suffices for incompatibility. Failure of uniqueness may eliminate the descriptive model entirely, so a conflict of two realizable accounts requires additional witnesses.

- [`Language.Transmission.mistaken_borrower`](../PhilLib/Language/Transmission.lean#L124) · [Conflict](Graph.html#PhilLib.Language.Transmission.mistaken_borrower)
- [`Language.Transmission.descriptive_conflict`](../PhilLib/Language/Transmission.lean#L111) · [Conflict](Graph.html#PhilLib.Language.Transmission.descriptive_conflict)
- [`Language.Transmission.descriptive_agreement`](../PhilLib/Language/Transmission.lean#L97) · [Equivalent](Graph.html#PhilLib.Language.Transmission.descriptive_agreement)

- [Test · A single path to the disputed use suffices for incompatibility, without global rootedness.](../PhilLibTest/CounterLogic.lean#L134)

Compare with [Gödel and Schmidt](CaseFidelity.md#case-godel-schmidt) · [The morning and evening star](Countermodels.md#counter-venus)

<a id="counter-filtering"></a>

### Conjunct order and a definite description

**Reconstruction** · [Argument](Concepts.md#case-filtering) · [Area](#area-logic)

**Claim at issue**  Does equality of positive updates imply equal felicity of the two conjunct orders?

**Passage**  Philippe Schlenker (2010), [Presuppositions and Local Contexts](https://www.pgrim.org/panominations/schlenkerpre.pdf), §3.3, pp. 385–386, (8) and (9a–b). A second conjunct is assessed against a context restricted by its predecessor. The library instantiates the presupposition with unique existence. [Record](Bibliography.md#schlenker-2010)

**Competing reading**  A symmetric assessment could use both conjuncts as context. A left-to-right test gives the first conjunct no help from the second.

**Transfer**  Empty descriptions yield the same failure of uniqueness as in the king case. A preceding uniqueness assertion can screen off those worlds without changing the positive intersection.

**Assumptions and limits**  Order effects require a live world outside the uniqueness set. Adding prior common ground guaranteeing uniqueness makes both orders licensed.

- [`Language.Projection.license_asymmetry`](../PhilLib/Language/ProjectionSyntax.lean#L134)
- [`Language.Projection.description_after`](../PhilLib/Language/Projection.lean#L151) · [Equivalent](Graph.html#PhilLib.Language.Projection.description_after)
- [`Language.Projection.update_swap`](../PhilLib/Language/ProjectionSyntax.lean#L128) · [Equivalent](Graph.html#PhilLib.Language.Projection.update_swap)

- [Test · A false first conjunct screens an actual empty description only in the forward order.](../PhilLibTest/CounterLogic.lean#L148)

Compare with [Empty descriptions and negation](Countermodels.md#counter-king) · [Two worlds requiring opposite orders](Countermodels.md#counter-uniform-order)

<a id="counter-sharing"></a>

### A valid consequent with an unrelated letter

**Library construction** · [Argument](Concepts.md#case-sharing) · [Area](#area-logic)

**Claim at issue**  Does a classically valid consequent license an implication from a wholly unrelated atom?

**Passage**  Shawn Standefer (2026), [Relevant Deontic Logic Reconsidered](https://link.springer.com/content/pdf/10.1007/s10849-026-09477-9.pdf), §3, Definition 3.1, PDF pp. 3–4. The variable-sharing test constrains theorems with an implication at the top. The library tests it in a constant-free language with a ternary implication. [Record](Bibliography.md#standefer-2026)

**Competing reading**  Material implication validates such a formula. Sharing is necessary in the relevant frames, but repeating a variable does not guarantee implication.

**Transfer**  A singleton fixed-star model interprets the formula materially. To refute the relevant implication one needs the non-normal truth patterns realizable on the larger frame.

**Assumptions and limits**  The disjoint-vocabulary construction uses free choices of atom valuations. A language with constants needs a new argument.

- [`Relevance.sharing_strict`](../PhilLib/Logic/Relevance.lean#L163) · [Strict](Graph.html#PhilLib.Relevance.sharing_strict)
- [`Relevance.variable_sharing`](../PhilLib/Logic/Relevance.lean#L135) · [Implies](Graph.html#PhilLib.Relevance.variable_sharing)
- [`Relevance.relevant_strict_classical`](../PhilLib/Logic/Relevance.lean#L170) · [Strict](Graph.html#PhilLib.Relevance.relevant_strict_classical)

- [Test · A second letter supplies an irrelevant excluded middle for any vocabulary containing a pair.](../PhilLibTest/CounterLogic.lean#L162)

Compare with [Material detachment with a glut](Countermodels.md#counter-detach) · [Changing only the conclusion standard](Countermodels.md#counter-mixed-designation)

<a id="counter-detach"></a>

### Material detachment with a glut

**Published witness** · [Argument](Concepts.md#case-detach) · [Area](#area-logic)

**Claim at issue**  Can the rule of detachment preserve positive support when implication abbreviates negation or the consequent?

**Passage**  Graham Priest (2006), [In Contradiction: A Study of the Transconsistent, second edition](https://eclass.uoa.gr/modules/document/file.php/PHILOSOPHY1048/Graham%20Priest%20-%20In%20Contradiction_%20A%20Study%20of%20the%20Transconsistent%20.pdf), In Contradiction, second edition, §6.1, PDF p. 106, referring to §5.2 Fact 3. Priest uses a dialetheic antecedent to object to detachment for the material conditional. The library tests the same valuation with a false-only consequent. [Record](Bibliography.md#priest-2006)

**Competing reading**  Demanding local consistency at the antecedent repairs that particular step. A conditional gated directly on positive support changes the connective.

**Transfer**  Both LP and FDE admit the glut antecedent and false-only consequent. FDE also admits a gappy consequent, which LP excludes. The single-premise correspondence with B does not automatically transport the two-premise rule.

**Assumptions and limits**  A glut at the antecedent is necessary for this failure. Excluding gluts solely there suffices, without global consistency.

- [`ManyValued.local_detach`](../PhilLib/Logic/Paraconsistency.lean#L33)
- [`ManyValued.detaches_iff`](../PhilLib/Logic/Paraconsistency.lean#L39) · [Equivalent](Graph.html#PhilLib.ManyValued.detaches_iff)
- [`Relevance.first_degree`](../PhilLib/Logic/Paraconsistency.lean#L187) · [Equivalent](Graph.html#PhilLib.Relevance.first_degree)

- [Test · A glut with a false-only consequent defeats LP and FDE detachment, and failure requires a glut.](../PhilLibTest/CounterLogic.lean#L174)

Compare with [Changing only the conclusion standard](Countermodels.md#counter-mixed-designation) · [The liar sentence](Countermodels.md#counter-liar)

<a id="counter-ck"></a>

### CK with success or weak centering

**Scope check** · [Argument](Concepts.md#case-ck) · [Area](#area-logic)

**Claim at issue**  Does either success or weak centering force the other selection restriction?

**Passage**  Nicola Olivetti, Gian Luca Pozzato and Camilla B. Schwind (2004), [A Sequent Calculus and a Theorem Prover for Standard Conditional Logics](https://arxiv.org/pdf/cs/0407064), §2, PDF pp. 4–5, ID and MP selection conditions. ID keeps selected worlds inside the antecedent. MP requires selecting the actual point when the antecedent holds. [Record](Bibliography.md#olivetti-2004)

**Competing reading**  A centered ranking can impose both while still failing antecedent strengthening. The unrestricted selection semantics admits failures in either direction.

**Transfer**  An empty selection at a true antecedent keeps success while losing weak centering. Selecting all worlds keeps weak centering but violates success at an empty antecedent.

**Assumptions and limits**  Neither separation requires ties. Demanding a successful nonempty choice only for possible antecedents rules out the first witness but need not restore weak centering.

- [`CK.selection_independence`](../PhilLib/Logic/ConditionalCalculus.lean#L166) · [Independent](Graph.html#PhilLib.CK.selection_independence)
- [`CK.id_iff`](../PhilLib/Logic/ConditionalCalculus.lean#L134) · [Equivalent](Graph.html#PhilLib.CK.id_iff)
- [`CK.mp_iff`](../PhilLib/Logic/ConditionalCalculus.lean#L145) · [Equivalent](Graph.html#PhilLib.CK.mp_iff)
- [`CK.no_strengthening`](../PhilLib/Logic/ConditionalCalculus.lean#L188)

- [Test · A successful everywhere-nonempty choice on possible antecedents can still miss the actual point.](../PhilLibTest/CounterLogic.lean#L187)

Compare with [An empty selection and conditional excluded middle](Countermodels.md#counter-no-selection) · [Removing a defeater while one best alternative remains](Countermodels.md#counter-promotion)

<a id="counter-promotion"></a>

### Removing a defeater while one best alternative remains

**Library construction** · [Argument](Concepts.md#case-promotion) · [Area](#area-logic)

**Claim at issue**  If some preferred point survives a restriction, may a formerly defeated point now overturn the conclusion?

**Passage**  Daniel Lehmann and Menachem Magidor (1992), [What Does a Conditional Knowledge Base Entail?](https://arxiv.org/pdf/cs/0202022), §3.4, rule (12), PDF p. 17 and Lemma 13, p. 18. Rational monotonicity restricts conclusions after adding information compatible with the old defaults. The library tests survival and promotion directly on sets. [Record](Bibliography.md#lehmann-magidor-1992)

**Competing reading**  A ranking retains the surviving best tier. A partial preference can remove the only defeater while leaving an incomparable best point.

**Transfer**  The one-edge Makinson order supplies the promotion pattern. Passing to a linear ranking changes either the surviving set or which points were initially best.

**Assumptions and limits**  Refuting the rule with the old selected set as conclusion needs no success assumption when that set is expressible. Success is used to recover the full inclusion in the surviving choice.

- [`Defeasible.rational_iff`](../PhilLib/Logic/Defeasible.lean#L79)
- [`Defeasible.ranked_rational`](../PhilLib/Logic/Defeasible.lean#L88)
- [`Defeasible.partial_not_rational`](../PhilLib/Logic/Defeasible.lean#L141)
- [`Defeasible.rational_strict`](../PhilLib/Logic/Defeasible.lean#L165) · [Strict](Graph.html#PhilLib.Defeasible.rational_strict)

- [Test · A surviving old choice plus one newly promoted point refutes the rule even without success.](../PhilLibTest/CounterLogic.lean#L201)

Compare with [Makinson’s one-edge counterexample to rational monotonicity](Countermodels.md#counter-makinson-edge) · [CK with success or weak centering](Countermodels.md#counter-ck)

<a id="counter-final"></a>

### Next, until and recurrence at a terminal instant

**Reconstruction** · [Argument](Concepts.md#case-final) · [Area](#area-logic)

**Claim at issue**  Do the two next operators remain interchangeable when a trace has a final instant?

**Passage**  Giuseppe De Giacomo and Moshe Y. Vardi (2013), [Linear Temporal Logic and Linear Dynamic Logic on Finite Traces](https://www.cs.rice.edu/~vardi/papers/ijcai13.pdf), §2, PDF p. 2, next, weak next, until and Last. The final live index has no successor. The semantics makes strong next fail there and its weak dual hold. [Record](Bibliography.md#degiacomo-vardi-2013)

**Competing reading**  An infinite trace never reaches this case. A finite trace extended by stuttering supplies a different successor semantics.

**Transfer**  The failure transfers to any observed final position. Until at that position reduces to the current right-hand condition. The collapse of recurrence to stabilization cannot be exported to an infinite alternating run.

**Assumptions and limits**  One terminal point suffices for disagreement. A strict implication with a positive witness for strong next also needs a live transition.

- [`LTL.next_iff`](../PhilLib/Logic/LinearTime.lean#L88) · [Equivalent](Graph.html#PhilLib.LTL.next_iff)
- [`LTL.next_strict`](../PhilLib/Logic/LinearTime.lean#L109) · [Strict](Graph.html#PhilLib.LTL.next_strict)
- [`LTL.last_until`](../PhilLib/Logic/LinearTime.lean#L155)
- [`LTL.finite_limit`](../PhilLib/Logic/LinearTime.lean#L204) · [Equivalent](Graph.html#PhilLib.LTL.finite_limit)
- [`LTL.infinite_limit`](../PhilLib/Logic/LinearTime.lean#L218) · [Strict](Graph.html#PhilLib.LTL.infinite_limit)

- [Test · Appending one true successor swaps the strong-next verdict at the former last instant.](../PhilLibTest/CounterLogic.lean#L213)

Compare with [The liar, the truth teller and delayed reports](Countermodels.md#counter-revision) · [Both tenses on disconnected dates](Countermodels.md#counter-disconnected)

<a id="counter-disconnected"></a>

### Both tenses on disconnected dates

**Library construction** · [Argument](Concepts.md#case-disconnected) · [Area](#area-logic)

**Claim at issue**  Do backward and forward linearity suffice to make every occurrence past, present or future relative to every date?

**Passage**  Dick de Jongh, Frank Veltman and Rineke Verbrugge (2004), [Completeness by Construction for Tense Logics of Linear Time](https://festschriften.illc.uva.nl/D65/verbrugge.pdf), §2, Lin axiom schemata 5(a)–(b), p. 2. The tense schemata compare occurrences in either direction from a common date. The inventory test introduces disconnected dates to examine a further global claim. [Record](Bibliography.md#jongh-2004)

**Competing reading**  A global requirement compares every two dates. A local linearity condition can hold separately in each disconnected component.

**Transfer**  A disconnected calendar can hide an occurrence just as a proper image can omit a modal component. A universal time quantifier still reaches the hidden date.

**Assumptions and limits**  Two isolated dates with one individual suffice. Comparability restores coverage, given the stated interpretation of the unrestricted inventory.

- [`Tense.linearities`](../PhilLib/Logic/Tense.lean#L185) · [Independent](Graph.html#PhilLib.Tense.linearities)
- [`Tense.ever_iff`](../PhilLib/Logic/TemporalApplications.lean#L28) · [Equivalent](Graph.html#PhilLib.Tense.ever_iff)
- [`Tense.isolated_exchange`](../PhilLib/Logic/TemporalApplications.lean#L60)
- [`Tense.local_strict`](../PhilLib/Logic/TemporalApplications.lean#L82) · [Strict](Graph.html#PhilLib.Tense.local_strict)

- [Test · The isolated singleton event detects a missing comparison without inventory assumptions.](../PhilLibTest/CounterLogic.lean#L220)

Compare with [A component outside a bounded map’s image](Countermodels.md#counter-omitted-world) · [Two dates and the growing block](Countermodels.md#counter-block)

<a id="counter-roles"></a>

### Inferential role and truth across interpretations

**Library construction** · [Argument](Concepts.md#case-roles) · [Area](#area-logic)

**Claim at issue**  Does validating every licensed inference force the practice to license every truth-preserving inference?

**Passage**  Donald Davidson (1967), [Truth and Meaning](https://www.uh.edu/~garson/Truth%20and%20Meaning.pdf), Truth and Meaning, PDF pp. 10–11, testing a theory in radical translation. Davidson discusses empirical evidence bearing jointly on interpretation and belief. The library supplies complete sampled answers and separates two tests of an inferential practice. [Record](Bibliography.md#davidson-1967)

**Competing reading**  An identity-only practice can miss semantic consequences. Restricting truth checks to one circumstance can license inferences invalid more generally.

**Transfer**  Reconstructing circumstances from the practice can make the tests agree. This need not carry over to an independently fixed collection of worlds or to genuinely joint premises.

**Assumptions and limits**  A separating world omitted from a local test can defeat soundness. Completeness is a distinct inclusion and cannot be obtained from soundness alone.

- [`Language.TruthConditions.interpretable_iff`](../PhilLib/Language/TruthConditions.lean#L104) · [Equivalent](Graph.html#PhilLib.Language.TruthConditions.interpretable_iff)
- [`Language.InferentialRole.represented_role`](../PhilLib/Language/InferentialRole.lean#L84) · [Equivalent](Graph.html#PhilLib.Language.InferentialRole.represented_role)
- [`Language.InferentialRole.sound_strict`](../PhilLib/Language/InferentialRole.lean#L91) · [Strict](Graph.html#PhilLib.Language.InferentialRole.sound_strict)
- [`Language.InferentialRole.local_independence`](../PhilLib/Language/InferentialRole.lean#L123) · [Independent](Graph.html#PhilLib.Language.InferentialRole.local_independence)

- [Test · Soundness for only the two exchanged licenses already transports role agreement.](../PhilLibTest/CounterLogic.lean#L232)

Compare with [A joint commitment invisible in the unary profile](Countermodels.md#counter-joint-material-license) · [A component outside a bounded map’s image](Countermodels.md#counter-omitted-world)

<a id="counter-truth-hierarchy"></a>

### Typed truth, a partial fixed point and classical revision

**Scope check** · [Argument](Concepts.md#case-truth-hierarchy) · [Area](#area-logic)

**Claim at issue**  Does uniqueness of a consistent fixed point imply grounding of every sentence?

**Passage**  Saul A. Kripke (1975), [Outline of a Theory of Truth](https://www.impan.pl/~kz/truthseminar/Kripke_Outline.pdf), Outline of a Theory of Truth, pp. 704–706, smallest fixed point and groundedness. Kripke distinguishes acquisition of support during construction from mere existence of fixed points. The typed comparison uses a separate copying language. [Record](Bibliography.md#kripke-1975)

**Competing reading**  A typed copy of a lower-level sentence stabilizes immediately. An untyped self-denial can have a unique consistent solution and still remain ungrounded.

**Transfer**  The liar witness needs a negative self-reference edge, excluded by the typed copying discipline. Admitting inconsistent solutions adds the glut and removes uniqueness for this one-name scheme.

**Assumptions and limits**  One name suffices. The finite-stage criterion for grounding is confined to the library language and supplies no uniform finite stage for all names.

- [`Language.Tarski.unique_fixed`](../PhilLib/Language/Tarski.lean#L112) · [Equivalent](Graph.html#PhilLib.Language.Tarski.unique_fixed)
- [`Language.FixedPointTruth.grounded_iff`](../PhilLib/Language/FixedPointTruth.lean#L200) · [Equivalent](Graph.html#PhilLib.Language.FixedPointTruth.grounded_iff)
- [`Language.FixedPointTruth.denial_unique`](../PhilLib/Language/TruthSupport.lean#L51)
- [`Language.FixedPointTruth.grounding_strict`](../PhilLib/Language/TruthSupport.lean#L61) · [Strict](Graph.html#PhilLib.Language.FixedPointTruth.grounding_strict)

- [Test · Dropping consistency adds a distinct transparent valuation for the self-denying name.](../PhilLibTest/CounterLogic.lean#L244)

Compare with [The liar sentence](Countermodels.md#counter-liar) · [The liar, the truth teller and delayed reports](Countermodels.md#counter-revision)

<a id="counter-revision"></a>

### The liar, the truth teller and delayed reports

**Reconstruction** · [Argument](Concepts.md#case-revision) · [Area](#area-logic)

**Claim at issue**  Does stabilization of every individual report imply one finite stage at which all reports have settled?

**Passage**  Catrin Campbell-Moore, Leon Horsten and Hannes Leitgeb (2019), [Probability for the Revision Theory of Truth](https://research-information.bris.ac.uk/ws/portalfiles/portal/173852653/Campbell_Moore2018_Article_ProbabilityForTheRevisionTheor.pdf), §4.1, PDF p. 6, iterated truth of the arithmetic identity. The source uses a sequence of iterated truth ascriptions and a universal claim over it. Lean represents the report chain and its finite revision stages. [Record](Bibliography.md#campbell-moore-2019)

**Competing reading**  Pointwise convergence permits arbitrarily late reports. Uniform settling demands a common bound. The separate self-denying sentence need never settle.

**Transfer**  The chain converts into a delayed-witness problem by assigning each name its own stage. Restricting to bounded depth recovers a common bound. A classical oscillation cannot be interpreted as a fixed gap without changing semantics.

**Assumptions and limits**  An unbounded supply of names is essential for this chain. No quantified sentence or transfinite revision policy is evaluated here.

- [`Language.RevisionTruth.pointwise_only`](../PhilLib/Language/RevisionTruth.lean#L209)
- [`Language.RevisionTruth.report_revision`](../PhilLib/Language/RevisionTruth.lean#L198)
- [`LTL.oscillation_iff`](../PhilLib/Logic/TemporalApplications.lean#L139) · [Equivalent](Graph.html#PhilLib.LTL.oscillation_iff)
- [`Language.RevisionTruth.grounded_strict`](../PhilLib/Language/RevisionTruth.lean#L161) · [Strict](Graph.html#PhilLib.Language.RevisionTruth.grounded_strict)

- [Test · On a bounded initial segment the largest report exactly fixes the common settling time.](../PhilLibTest/CounterLogic.lean#L251)

Compare with [The liar sentence](Countermodels.md#counter-liar) · [Delayed evidence and branch-dependent witnesses](Countermodels.md#counter-delayed-witness) · [Next, until and recurrence at a terminal instant](Countermodels.md#counter-final)

<a id="counter-scalar"></a>

### Scalar alternatives and symmetry

**Library construction** · [Argument](Concepts.md#case-scalar) · [Area](#area-logic)

**Claim at issue**  Must failure to be certain of all license certainty that some but not all?

**Passage**  Uli Sauerland (2004), [Scalar Implicatures in Complex Sentences](https://semantics.uchicago.edu/kennedy/classes/w14/implicature/readings/sauerland04.pdf), pp. 383–384, primary and secondary implicatures, (42)–(43). The consistency condition governs strengthening relative to the primary inferences. The library chooses competing alternatives to an existential claim. [Record](Bibliography.md#sauerland-2004)

**Competing reading**  Weak exclusion leaves open both ways to satisfy the existential. Strong exclusion of both possibilities defeats the assertion.

**Transfer**  With two people the universal and partial cases partition the existential worlds. Removing a competitor can make an exclusion admissible. Retaining both blocks the two simultaneous exclusions.

**Assumptions and limits**  At least one live possibility supporting the assertion is required for the contradiction. With a singleton domain the partial alternative loses its witness.

- [`Language.Implicature.explicit_cancellation`](../PhilLib/Language/Implicature.lean#L186)
- [`Language.Implicature.competitors`](../PhilLib/Language/Implicature.lean#L134)
- [`Language.Implicature.symmetry_trilemma`](../PhilLib/Language/Implicature.lean#L164) · [Trilemma](Graph.html#PhilLib.Language.Implicature.symmetry_trilemma)

- [Test · Weak exclusion of each side of a partition blocks strong exclusion of either side.](../PhilLibTest/CounterLogic.lean#L262)

Compare with [Individually consistent but jointly impossible exclusions](Countermodels.md#counter-secondary-competitors)

<a id="counter-delayed-witness"></a>

### Delayed evidence and branch-dependent witnesses

**Library construction** · [Argument](Concepts.md#case-delayed-witness) · [Area](#area-logic)

**Claim at issue**  Does irrefutability of an existential yield a present witness or even one candidate irrefutable on every branch?

**Searchable transcript**  Saul A. Kripke (1965), [Semantical Analysis of Intuitionistic Logic I](https://www.princeton.edu/~hhalvors/restricted/kripke_intuitionism.pdf), pp. 95–96, quantificational model structures, domain function and clauses (e)–(f). Kripke allows nonempty expanding domains and requires a present witness for existential truth. The library uses a common domain and monotone evidence. [Record](Bibliography.md#kripke-1965)

**Competing reading**  A chain can postpone verification of one candidate. A fork can verify distinct candidates on different branches with no uniformly irrefutable choice.

**Transfer**  Irreconcilable continuations support the fork witness. Directed extensions force a candidate already witnessed on one continuation to remain possible above each other continuation.

**Assumptions and limits**  A single candidate suffices for delay. Separating irrefutable existence from an irrefutable named instance requires at least two candidates.

- [`Witnesses.dense`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L43) · [Equivalent](Graph.html#PhilLib.Witnesses.dense)
- [`Witnesses.named_irrefutable`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L62) · [Implies](Graph.html#PhilLib.Witnesses.named_irrefutable)
- [`Witnesses.delay_strict`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L89) · [Strict](Graph.html#PhilLib.Witnesses.delay_strict)
- [`Witnesses.branch_strict`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L103) · [Strict](Graph.html#PhilLib.Witnesses.branch_strict)

- [Test · Directed extensions prevent a branch-dependent obstruction to naming an irrefutable witness.](../PhilLibTest/CounterLogic.lean#L274)

Compare with [The chain, the diamond and the fork](Countermodels.md#counter-information-growth) · [A shared witness and the diagonal relation](Countermodels.md#counter-quantifier-order)

<a id="counter-no-selection"></a>

### An empty selection and conditional excluded middle

**Library construction** · [Argument](Concepts.md#case-no-selection) · [Area](#area-logic)

**Claim at issue**  Does conditional excluded middle alone entail exactly one selected world?

**Passage**  David Lewis (1973), [Counterfactuals and Comparative Possibility](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility), pp. 421–422, Analysis 1 and the exception for impossible antecedents. Lewis distinguishes the unique closest-world proposal for a possible antecedent from the impossible case. The unrestricted selector in Lean can also return nothing at a possible input. [Record](Bibliography.md#lewis-comparative-1973)

**Competing reading**  An empty selection validates both universally quantified disjuncts. Requiring a selected world turns the upper bound into uniqueness.

**Transfer**  No minimum in a descending similarity order can produce an empty minima set at a possible input. The sphere-threshold semantics does not read this set as vacuous success.

**Assumptions and limits**  A separating consequent for each distinct pair suffices to force the upper bound. Existence of an antecedent world does not by itself give selection.

- [`Counterfactual.single_strict`](../PhilLib/Logic/SelectionMaps.lean#L31) · [Strict](Graph.html#PhilLib.Counterfactual.single_strict)
- [`Counterfactual.cem_iff_atMostOne`](../PhilLib/Logic/Counterfactual.lean#L29)
- [`Counterfactual.cem_iff_unique`](../PhilLib/Logic/Counterfactual.lean#L47)

- [Test · At a true antecedent weak centering closes the existence gap in excluded middle.](../PhilLibTest/CounterLogic.lean#L288)

Compare with [Tie-free changes approaching the center](Countermodels.md#counter-unattained-minimum) · [CK with success or weak centering](Countermodels.md#counter-ck)

<a id="counter-omitted-world"></a>

### A component outside a bounded map’s image

**Library construction** · [Argument](Concepts.md#case-omitted-world) · [Area](#area-logic)

**Claim at issue**  Can a formula true everywhere in a source model fail in a target agreeing pointwise along the map?

**Passage**  Valentin Goranko and Martin Otto (2007), [Model Theory of Modal Logic](https://www2.mathematik.tu-darmstadt.de/~otto/papers/Chapter5_21_04_06.pdf), Chapter 5, Bounded morphisms, manuscript PDF p. 11. The bounded-morphism clauses support local invariance. The library allows proper images and tests the additional coverage needed for global truth. [Record](Bibliography.md#goranko-otto-2007)

**Competing reading**  Surjectivity suffices for global transfer. A proper image can still be adequate if the omitted points repeat truth patterns already represented.

**Transfer**  A target point outside the image can be isolated by a fresh atom valuation if valuation choice is free. Fixed valuations must already separate it from the image for this witness.

**Assumptions and limits**  One omitted falsifying point suffices. Merely missing a point does not force a failure in every particular model.

- [`Modal.BoundedMap.local_iff`](../PhilLib/Logic/ModalTranslation.lean#L110)
- [`Modal.image_iff`](../PhilLib/Logic/SelectionMaps.lean#L80) · [Equivalent](Graph.html#PhilLib.Modal.image_iff)
- [`Modal.strict_of_missed`](../PhilLib/Logic/SelectionMaps.lean#L90) · [Strict](Graph.html#PhilLib.Modal.strict_of_missed)
- [`Modal.missing_strict`](../PhilLib/Logic/SelectionMaps.lean#L96) · [Strict](Graph.html#PhilLib.Modal.missing_strict)

- [Test · A proper image can reflect global truth when the omitted point copies a represented point.](../PhilLibTest/CounterLogic.lean#L299)

Compare with [Conservativity under vocabulary change](Countermodels.md#counter-merging) · [Both tenses on disconnected dates](Countermodels.md#counter-disconnected)

<a id="counter-unattained-minimum"></a>

### Tie-free changes approaching the center

**Reconstruction** · [Argument](Concepts.md#case-unattained-minimum) · [Area](#area-logic)

**Claim at issue**  Does freedom from ties guarantee a closest antecedent world or settle every conditional by a unique selection?

**Passage**  David Lewis (1973), [Counterfactuals and Comparative Possibility](https://paperzz.com/doc/7162530/counterfactuals-and-comparative-possibility), pp. 424–425, heights strictly above seven feet and Analysis 3. Lewis describes arbitrarily small positive excesses with no closest permissible height. The library orders successive changes by natural indices without positing a real-valued metric. [Record](Bibliography.md#lewis-comparative-1973)

**Competing reading**  The minimum rule vacuously accepts every consequent when no best point exists. The threshold rule requires its truth throughout a sufficiently close antecedent region.

**Transfer**  An alternating coloring of arbitrarily close changes defeats both threshold disjuncts. Replacing the order with a natural-valued rank changes the example by forcing a minimum for a possible antecedent.

**Assumptions and limits**  Strict improvement at every candidate defeats attainment. Failure of conditional excluded middle also needs both truth values arbitrarily close.

- [`Closeness.limit_iff`](../PhilLib/Logic/Limit.lean#L65) · [Equivalent](Graph.html#PhilLib.Closeness.limit_iff)
- [`Closeness.no_minimum`](../PhilLib/Logic/Limit.lean#L109)
- [`Closeness.eventual`](../PhilLib/Logic/Limit.lean#L124) · [Equivalent](Graph.html#PhilLib.Closeness.eventual)
- [`Closeness.alternating`](../PhilLib/Logic/Limit.lean#L144) · [Separates](Graph.html#PhilLib.Closeness.alternating)

- [Test · With a possible antecedent, disagreement at the false consequent alone detects nonattainment.](../PhilLibTest/CounterLogic.lean#L317)

Compare with [An empty selection and conditional excluded middle](Countermodels.md#counter-no-selection) · [Next, until and recurrence at a terminal instant](Countermodels.md#counter-final)

<a id="counter-mixed-designation"></a>

### Changing only the conclusion standard

**Library construction** · [Argument](Concepts.md#case-mixed-designation) · [Area](#area-logic)

**Claim at issue**  Can rules be transported by preserving only the connective tables while switching which values count at the conclusion?

**Passage**  Quentin Blomet and Paul Égré (2024), [ST and TS as Product and Sum](https://d-nb.info/1356351433/34), p. 1676, Definitions 2.6 and 2.7 on ST and TS satisfaction, PDF p. 4. Blomet and Égré separate standards for premise and conclusion designation. The library fixes a single-conclusion fragment with no constants. [Record](Bibliography.md#blomet-egre-2024)

**Competing reading**  Strict-to-tolerant consequence agrees here with classical validity. Tolerant-to-strict consequence has an all-gap countervaluation for every sequent in this fragment.

**Transfer**  The all-gap assignment transfers by induction when every connective preserves gaps. Adding a truth constant breaks that induction. The alternative detachable conditional is a separate semantic operation.

**Assumptions and limits**  The all-gap countervaluation uses the direction of the two standards. Uniformly tolerant designation also tolerates the conclusion and cannot use the same witness.

- [`MixedStandards.st_iff`](../PhilLib/Logic/MixedStandards.lean#L76) · [Equivalent](Graph.html#PhilLib.MixedStandards.st_iff)
- [`MixedStandards.ts_empty`](../PhilLib/Logic/MixedStandards.lean#L97) · [Equivalent](Graph.html#PhilLib.MixedStandards.ts_empty)
- [`MixedStandards.union_strict`](../PhilLib/Logic/MixedStandards.lean#L108) · [Strict](Graph.html#PhilLib.MixedStandards.union_strict)
- [`MixedStandards.detachable_strict`](../PhilLib/Logic/MixedStandards.lean#L164) · [Strict](Graph.html#PhilLib.MixedStandards.detachable_strict)

- [Test · An identity sequent survives strict-to-tolerant checking but fails its reversal.](../PhilLibTest/CounterLogic.lean#L332)

Compare with [Material detachment with a glut](Countermodels.md#counter-detach) · [The liar sentence](Countermodels.md#counter-liar)

<a id="counter-joint-material-license"></a>

### A joint commitment invisible in the unary profile

**Library construction** · [Argument](Concepts.md#case-joint-material-license) · [Area](#area-logic)

**Claim at issue**  Does a complete list of one-premise permissions determine everything licensed by a set of commitments?

**Passage**  Robert B. Brandom (2000), [Articulating Reasons: An Introduction to Inferentialism](https://pages.jh.edu/rrynasi1/HealeySeminar/literature/Brandom2000ArticulatingReasons.pdf), Articulating Reasons, pp. 86–87, nonmonotonic material inference. Brandom stresses that further premises can defeat material inferences. The library’s generalized cut and premise inclusion instead force monotonicity, isolating a restricted comparison. [Record](Bibliography.md#brandom-2000)

**Competing reading**  The practice generated by individual permissions may omit a consequence requiring both reasons together. Defeasible reasoning can also withdraw a previously licensed conclusion.

**Transfer**  Singleton data determine the whole practice if each consequence has a singleton basis. The lower-bound argument fails to transfer when extra information can defeat an inference.

**Assumptions and limits**  Two distinct usable premises can support a genuinely joint license. Requiring all permissions to arise from singletons excludes that witness.

- [`Language.MaterialInference.monotone`](../PhilLib/Language/MaterialInference.lean#L24) · [Implies](Graph.html#PhilLib.Language.MaterialInference.monotone)
- [`Language.MaterialInference.representation`](../PhilLib/Language/MaterialInference.lean#L43) · [Equivalent](Graph.html#PhilLib.Language.MaterialInference.representation)
- [`Language.MaterialInference.singles`](../PhilLib/Language/MaterialInference.lean#L91) · [Equivalent](Graph.html#PhilLib.Language.MaterialInference.singles)
- [`Language.MaterialInference.jointly_strict`](../PhilLib/Language/MaterialInference.lean#L101) · [Strict](Graph.html#PhilLib.Language.MaterialInference.jointly_strict)

- [Test · A singleton basis requirement is both necessary and sufficient to recover the full practice.](../PhilLibTest/CounterLogic.lean#L345)

Compare with [Inferential role and truth across interpretations](Countermodels.md#counter-roles) · [Removing a defeater while one best alternative remains](Countermodels.md#counter-promotion)

<a id="counter-mistaken-force"></a>

### A command taken for a request

**Library construction** · [Argument](Concepts.md#case-mistaken-force) · [Area](#area-logic)

**Claim at issue**  Can correct identification of the content and subsequent compliance still coexist with mistaken force?

**Passage**  J. L. Austin (1962), [How to Do Things with Words, Lecture IX](https://www.danielwharris.com/teaching/364/readings/Austin-HowTo8-9%2B11-12.pdf), Lecture IX, pp. 115–116, the effect called uptake. Austin distinguishes understanding meaning and force from further effects of an utterance. The command and request with shared content are a local example. [Record](Bibliography.md#austin-uptake)

**Competing reading**  A behavioral test can pass when the hearer takes the command for a request. A two-coordinate test also requires identifying the intended force.

**Transfer**  Preserving extensional content while changing force yields a separation like that between one referent and two presentations. A translation erasing force cannot reflect recognition.

**Assumptions and limits**  Two admissible force values suffice. Certainty singles out the intended move only with retention of that move among the live readings.

- [`Language.Uptake.coordinates`](../PhilLib/Language/Uptake.lean#L35) · [Equivalent](Graph.html#PhilLib.Language.Uptake.coordinates)
- [`Language.Uptake.certain_iff`](../PhilLib/Language/Uptake.lean#L46) · [Equivalent](Graph.html#PhilLib.Language.Uptake.certain_iff)
- [`Language.Uptake.misunderstanding`](../PhilLib/Language/Uptake.lean#L69) · [Separates](Graph.html#PhilLib.Language.Uptake.misunderstanding)
- [`Language.Uptake.uptake_strict`](../PhilLib/Language/Uptake.lean#L88) · [Strict](Graph.html#PhilLib.Language.Uptake.uptake_strict)

- [Test · Keeping both command and request live repairs retention while leaving recognition false.](../PhilLibTest/CounterLogic.lean#L360)

Compare with [The morning and evening star](Countermodels.md#counter-venus)

<a id="counter-secondary-competitors"></a>

### Individually consistent but jointly impossible exclusions

**Library construction** · [Argument](Concepts.md#case-secondary-competitors) · [Area](#area-logic)

**Claim at issue**  Can every exclusion separately satisfy the primary constraints and yet the exclusions together eliminate all live possibilities?

**Passage**  Uli Sauerland (2004), [Scalar Implicatures in Complex Sentences](https://semantics.uchicago.edu/kennedy/classes/w14/implicature/readings/sauerland04.pdf), p. 383, consistency condition (43) and discussion continuing on p. 384. The test considers a proposed strengthening against the assertion and all primary implicatures. PhilLib distinguishes testing each proposal from requiring their joint realization. [Record](Bibliography.md#sauerland-2004)

**Competing reading**  A rule for accepting a jointly coherent subset would require an additional choice. The individual admissibility test leaves the witnesses free to vary.

**Transfer**  A three-cell partition allows any one cell to be removed while leaving counterexamples to each primary alternative. With two exhaustive disjoint cells, removing either forces the other and defeats its primary condition.

**Assumptions and limits**  Joint failure requires that excluding all alternatives leave no permitted live state. A spare asserted world outside every alternative restores a joint witness.

- [`Language.SecondaryImplicature.choice`](../PhilLib/Language/SecondaryImplicature.lean#L23) · [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.choice)
- [`Language.SecondaryImplicature.consistency_iff`](../PhilLib/Language/SecondaryImplicature.lean#L41) · [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.consistency_iff)
- [`Language.SecondaryImplicature.separately`](../PhilLib/Language/SecondaryImplicature.lean#L101) · [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.separately)
- [`Language.SecondaryImplicature.jointly_impossible`](../PhilLib/Language/SecondaryImplicature.lean#L112) · [Equivalent](Graph.html#PhilLib.Language.SecondaryImplicature.jointly_impossible)

- [Test · One asserted point outside every competitor restores simultaneous strong exclusions.](../PhilLibTest/CounterLogic.lean#L380)

Compare with [Scalar alternatives and symmetry](Countermodels.md#counter-scalar) · [A shared witness and the diagonal relation](Countermodels.md#counter-quantifier-order)

<a id="counter-makinson-edge"></a>

### Makinson’s one-edge counterexample to rational monotonicity

**Published witness** · [Argument](Concepts.md#case-makinson-edge) · [Area](#area-logic)

**Claim at issue**  Does disjunctive rationality recover rational monotonicity for regular cumulative choices?

**Passage**  Daniel Lehmann and Menachem Magidor (1992), [What Does a Conditional Knowledge Base Entail?](https://arxiv.org/pdf/cs/0202022), §3.4, Lemma 13 attributed to David Makinson, PDF p. 18. The published three states carry distinct atoms. State 1 alone defeats state 2. They correspond to none and some false in Lean, with some true as the incomparable survivor. Every subset of these states can be defined with the original atoms. [Record](Bibliography.md#lehmann-magidor-1992)

**Competing reading**  Keeping state 0 while removing state 1 promotes state 2. An ordered ranking would prohibit that promotion when a best point survives.

**Transfer**  The witness transfers under relabeling preserving the single preference and the tested proposition extensions. Collapsing states 0 and 1 destroys the independent survivor.

**Assumptions and limits**  The survivor, removed defeater and promoted point play distinct roles. The argument does not characterize all preferential models by their cardinality.

- [`Defeasible.partial_not_rational`](../PhilLib/Logic/Defeasible.lean#L141)
- [`Defeasible.one_edge`](../PhilLib/Logic/Disjunctive.lean#L42)
- [`Defeasible.disjunctive_strict`](../PhilLib/Logic/Disjunctive.lean#L53) · [Strict](Graph.html#PhilLib.Defeasible.disjunctive_strict)

- [Test · The Makinson edge transports to any larger carrier retaining the three distinct roles.](../PhilLibTest/CounterLogic.lean#L393)

Compare with [Removing a defeater while one best alternative remains](Countermodels.md#counter-promotion)

<a id="area-being"></a>

## Knowledge and metaphysics

- [Knowability and the Moore conjunction](#counter-fitch)
- [Implicit versus explicit definition of knowledge](#counter-knowledge)
- [The zebra and the disguised mule](#counter-zoo)
- [Two qualitatively symmetric spheres](#counter-spheres)
- [Memory links and persistence](#counter-memory)
- [One predecessor and two successors](#counter-fission)
- [Internal duplicates and reliability](#counter-demon)
- [Stopping points, repetition and infinite defense](#counter-regress)
- [Rival coherent systems](#counter-rivals)
- [A disguised alternative and closure](#counter-paddock)
- [Evidence as knowledge under a shared narrow description](#counter-evidence-twins)
- [Socrates and his singleton](#counter-singleton)
- [A statue and its clay](#counter-statue)
- [Resembling qualities in distinct bundles](#counter-replicas)
- [A fusion missing a temporal slice](#counter-slices)
- [The McKinsey reductio and its four removable commitments](#counter-mckinsey)
- [A flawed report and a common-cause prediction](#counter-causal-chain)
- [Success through competence and nearby risk](#counter-apt)
- [Testimony and the generation of knowledge](#counter-teacher)
- [A Gettier case under rival assertion norms](#counter-assertion)
- [Two dates and the growing block](#counter-block)
- [Local and unrestricted modal quantifiers](#counter-inventory)
- [Worldmates and accessibility](#counter-worlds)
- [Two counterparts and a conjunction](#counter-twin-counterparts)
- [The imperfect community of resembling objects](#counter-resemblance-triangle)
- [Sortal criteria and changing properties](#counter-substances)
- [Tied best systems and governing relations](#counter-laws)
- [Two atoms without a joint fusion](#counter-two-atoms)
- [Evidence twins with different grounds for belief](#counter-two-bases)
- [Pooled accuracy versus accuracy on true inputs](#counter-true-input)
- [A new method at the nearest counterexample](#counter-method-switch)
- [A bearer that disappears without changing identity](#counter-absent-bearer)
- [Earlier sources and shared grounds](#counter-reporting-route)
- [An unobserved fact known in the observed copy](#counter-factual-ignorance)

<a id="counter-fitch"></a>

### Knowability and the Moore conjunction

**Reconstruction** · [Argument](Concepts.md#case-fitch) · [Area](#area-being)

**Claim at issue**  Can every truth be knowable while a particular truth remains unknown?

**Passage**  Frederic B. Fitch (1963), [A Logical Analysis of Some Value Concepts](https://www.scribd.com/document/391698279/Fitch-1963), pp. 138–139, Theorems 2 and 4 including note 5, linked scan transcription. Fitch derives a true unknowable proposition for a nonomniscient agent. Note 5 credits an earlier referee. The Lean argument separates the possibility relation from the knowledge operator. [Record](Bibliography.md#fitch-1963)

**Competing reading**  A restricted language may admit the fact yet exclude its conjunction with its own being unknown.

**Transfer**  Transport the witness only if the target admits that conjunction and knowledge there is factive and distributes downward over conjunction. Boolean closure of a fact vocabulary need not suffice.

**Assumptions and limits**  One true unknown proposition already provides the crucial instance. No introspection or reflexivity of possibility is needed to refute unrestricted knowability. The general constructive conclusion is double negation.

- [`Epistemology.moore_unknowable`](../PhilLib/Epistemology/Knowledge.lean#L63)
- [`Epistemology.fitch_constructive`](../PhilLib/Epistemology/Knowledge.lean#L70)
- [`Epistemology.knowable_iff_omniscient`](../PhilLib/Epistemology/Knowledge.lean#L83)

- [Test · A single true Moore conjunction suffices to refute knowability on any possibility frame.](../PhilLibTest/CounterBeing.lean#L47)

Compare with [An unobserved fact known in the observed copy](Countermodels.md#counter-factual-ignorance) · [The self-defeating announcement](Countermodels.md#counter-announcement)

<a id="counter-knowledge"></a>

### Implicit versus explicit definition of knowledge

**Scope check** · [Argument](Concepts.md#case-knowledge) · [Area](#area-being)

**Claim at issue**  Must a uniquely determined knowledge relation be expressible by a formula of belief?

**Passage**  Joseph Y. Halpern, Dov Samet and Ella Segev (2009), [Defining Knowledge in Terms of Belief: The Modal Logic Perspective](https://www.cs.cornell.edu/home/halpern/papers/definability2.pdf), Authors’ manuscript §4.1, Theorems 4.1 and 4.4. The joint logic with KD45 belief, S5 knowledge and the two links distinguishes failure of explicit definition from successful implicit determination. PhilLib studies expansions of one fixed belief frame. [Record](Bibliography.md#halpern-samet-segev-2009)

**Competing reading**  Weakening negative introspection permits another endpoint. Restricting belief to factive frames makes the cell expansion explicitly expressible.

**Transfer**  Preserve the belief edges, bridge conditions and full range of valuations. A language that inspects remote worlds directly can bypass the locality argument.

**Assumptions and limits**  On a KD45 frame explicit cell definition coincides with equality of the two endpoints. A single nonreflexive belief point blocks it. General syntactic undefinability concerns a class of frames.

- [`Epistemology.BeliefScope.expresses_cell_iff`](../PhilLib/Epistemology/BeliefScope.lean#L310)
- [`Epistemology.BeliefScope.endpoints_iff`](../PhilLib/Epistemology/BeliefScope.lean#L121)
- [`Epistemology.BeliefScope.definition_conflict`](../PhilLib/Epistemology/BeliefScope.lean#L318) · [Conflict](Graph.html#PhilLib.Epistemology.BeliefScope.definition_conflict)

- [Test · On a fixed KD45 frame explicit definition of the cell holds exactly at endpoint collapse.](../PhilLibTest/CounterBeing.lean#L57)

Compare with [Agreement with a common prior](Countermodels.md#counter-agreement)

<a id="counter-zoo"></a>

### The zebra and the disguised mule

**Reconstruction** · [Argument](Concepts.md#case-zoo) · [Area](#area-being)

**Claim at issue**  Does knowing the zebra claim transmit across the recognized entailment to the denial of disguise?

**Passage**  Fred I. Dretske (1970), [Epistemic Operators](https://joelvelasco.net/teaching/4330/dretske70-epistemicoperators.pdf), pp. 1015–1016, zoo discussion, especially the disguised mule question on p. 1016. Dretske challenges transmission from identifying zebras to excluding a cleverly disguised mule. The ranked ordinary mule, striped horse and safety radii are features of the reconstruction. [Record](Bibliography.md#dretske-1970)

**Competing reading**  A fixed relevant-alternatives test can retain closure by withholding the zebra attribution under scrutiny. Safety and sensitivity also disagree at radius two.

**Transfer**  Moving to another tracking model requires preserving the nearest counterexamples for both claims and the reports there. The entailment alone transfers no ranking.

**Assumptions and limits**  For the mule denial, the exact safety boundary here is radius three. The zebra judgment is already unsafe at two. Neither cutoff is part of Dretske’s argument.

- [`Tracking.Zoo.zebra_tracks`](../PhilLib/Epistemology/Tracking.lean#L102)
- [`Tracking.Zoo.conclusion_not_sensitive`](../PhilLib/Epistemology/Tracking.lean#L120)
- [`Tracking.Zoo.closure_fails`](../PhilLib/Epistemology/Tracking.lean#L136)
- [`Tracking.Zoo.sensitivity_safety_separation`](../PhilLib/Epistemology/Tracking.lean#L152)

- [Test · The mule denial stays safe at precisely the radii below the painted mule.](../PhilLibTest/CounterBeing.lean#L67)

Compare with [A disguised alternative and closure](Countermodels.md#counter-paddock) · [A new method at the nearest counterexample](Countermodels.md#counter-method-switch) · [A real barn among façades](CaseFidelity.md#case-barn)

<a id="counter-spheres"></a>

### Two qualitatively symmetric spheres

**Published witness** · [Argument](Concepts.md#case-spheres) · [Area](#area-being)

**Claim at issue**  Does agreement on all admissible qualitative tests force numerical identity?

**Passage**  Max Black (1952), [The Identity of Indiscernibles](https://rintintin.colorado.edu/~vancecd/phil375/Black.pdf), p. 156, speaker B’s symmetric two-sphere universe, linked PDF p. 2. Black’s pair agrees on intrinsic and symmetrically described relational features. The formal test retains unary predicates invariant under interchange. [Record](Bibliography.md#black-1952)

**Competing reading**  Weak relational discernibility uses a symmetric irreflexive relation. Identity-sensitive predicates give a different unary vocabulary.

**Transfer**  The unary counterexample transports across a symmetry moving one object to another if every test respects that symmetry. A named reference point can destroy invariance.

**Assumptions and limits**  Two distinct objects in one orbit suffice. On the two-element domain a single test true of just one makes the property profile separating again.

- [`Identity.Spheres.weakly_discernible`](../PhilLib/Metaphysics/Identity.lean#L123)
- [`Identity.Spheres.invariant_failure`](../PhilLib/Metaphysics/Identity.lean#L133)
- [`Identity.Spheres.invariant_conflict`](../PhilLib/Metaphysics/Identity.lean#L142) · [Conflict](Graph.html#PhilLib.Identity.Spheres.invariant_conflict)

- [Test · A single identity-sensitive predicate separates the spheres but breaks exchange invariance.](../PhilLibTest/CounterBeing.lean#L79)

Compare with [Resembling qualities in distinct bundles](Countermodels.md#counter-replicas) · [Sortal criteria and changing properties](Countermodels.md#counter-substances)

<a id="counter-memory"></a>

### Memory links and persistence

**Reconstruction** · [Argument](Concepts.md#case-memory) · [Area](#area-being)

**Claim at issue**  Can exact direct memory agreement represent identity across the three times?

**Passage**  Thomas Reid (1785), [Essays on the Intellectual Powers of Man (excerpt on personal identity)](https://courses.edx.org/asset-v1%3AMITx%2B24.00x%2B2T2019%2Btype%40asset%2Bblock/ReidIntellectualPowers.pdf), Essay III, ch. 6, brave officer example, linked excerpt PDF p. 2. The officer remembers the childhood punishment. The general remembers capturing the standard but has forgotten the punishment. The arrows go from the remembered stage to its later rememberer. [Record](Bibliography.md#reid-1785)

**Competing reading**  A chain of connections permits indirect continuity without recall of the earliest episode. Treating memory as sufficient leaves room for more identifications.

**Transfer**  Preserve the two positive links and the missing endpoint link. Replacing memory by its transitive closure eliminates this discrepancy while preserving all constraints of the form that links must share labels.

**Assumptions and limits**  Three ordered stages are enough. On forward pairs alone an exact criterion already conflicts with transitivity of label equality. Causal conditions on memory remain open.

- [`PersonalIdentity.memory_strict`](../PhilLib/Metaphysics/PersonalIdentity.lean#L70) · [Strict](Graph.html#PhilLib.PersonalIdentity.memory_strict)
- [`PersonalIdentity.direct_iff_transitive`](../PhilLib/Metaphysics/PersonalIdentity.lean#L44) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.direct_iff_transitive)
- [`PersonalIdentity.preserves_iff`](../PhilLib/Metaphysics/PersonalIdentity.lean#L86) · [Equivalent](Graph.html#PhilLib.PersonalIdentity.preserves_iff)

- [Test · The officer pattern refutes an exact identity criterion even on forward pairs only.](../PhilLibTest/CounterBeing.lean#L93)

Compare with [One predecessor and two successors](Countermodels.md#counter-fission) · [The ship of Theseus](CaseFidelity.md#case-theseus)

<a id="counter-fission"></a>

### One predecessor and two successors

**Reconstruction** · [Argument](Concepts.md#case-fission) · [Area](#area-being)

**Claim at issue**  Can both continuers be numerically identical with their predecessor while remaining distinct simultaneous people?

**Passage**  Derek Parfit (1984), [Reasons and Persons](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf), Ch. 12, §89, pp. 254–256, My Division. Parfit imagines the two brain halves functioning in different bodies, each successor seeming to remember the earlier life. PhilLib uses links between dated stages as inputs. [Record](Bibliography.md#parfit-1984)

**Competing reading**  One may preserve psychological survival without numerical identity, insist on nonbranching, or allow overlapping people represented by multiple labels per stage.

**Transfer**  The collision also applies to rival ship successors when both paths force one label. Forward uniqueness alone misses two earlier coeval stages merging into one. A prohibition of mergers changes that result.

**Assumptions and limits**  The local contradiction requires two distinct coeval endpoints, a common label forced by preservation, and uniqueness at that date. Direct links and a strict temporal ordering of the root do no extra work there.

- [`PersonalIdentity.Split.branches`](../PhilLib/Metaphysics/PersonalIdentity.lean#L146)
- [`PersonalIdentity.Split.fission_trilemma`](../PhilLib/Metaphysics/PersonalIdentity.lean#L173) · [Trilemma](Graph.html#PhilLib.PersonalIdentity.Split.fission_trilemma)
- [`PersonalIdentity.Fusion.no_split_insufficient`](../PhilLib/Metaphysics/PersonalIdentity.lean#L211) · [Separates](Graph.html#PhilLib.PersonalIdentity.Fusion.no_split_insufficient)
- [`PersonalIdentity.DelayedSplit.no_identity_representation`](../PhilLib/Metaphysics/PersonalIdentity.lean#L285)

- [Test · A shared predecessor suffices for a collision without a time order or direct links.](../PhilLibTest/CounterBeing.lean#L101)

Compare with [Memory links and persistence](Countermodels.md#counter-memory) · [The ship of Theseus](CaseFidelity.md#case-theseus)

<a id="counter-demon"></a>

### Internal duplicates and reliability

**Reconstruction** · [Argument](Concepts.md#case-demon) · [Area](#area-being)

**Claim at issue**  Can a verdict fixed by a narrow internal profile agree throughout with reliability assessed in each subject’s own environment?

**Passage**  Stewart Cohen (1984), [Justification and Truth](https://www.scribd.com/document/1046719420/Cohen-Justification-and-Truth-1984), pp. 281–283 and pp. 293–294 nn. 5–6, scan transcription. Cohen holds available reasons and experiences fixed while reliability varies without the subject’s knowledge. His cross-world case tests necessity for justification. The threshold model uses extreme samples and a shared internal label. The separate contrast between reasoners within a demon world remains open. [Record](Bibliography.md#cohen-1984)

**Passage**  B. J. C. Madison (2021), [Reliabilists Should Still Fear the Demon](https://logos-and-episteme.acadiasi.ro/wp-content/uploads/2021/06/madison.XII_.2.2021.pdf), pp. 200–201 on intrinsic duplicates and external variation in reliability. Madison argues that intrinsic duplicates using the same processes can differ in reliability across environments. This is a later formulation of the demon challenge. PhilLib assigns extreme success frequencies. [Record](Bibliography.md#madison-2021)

**Competing reading**  Calibration in a shared normal environment or allowing an environment-dependent internal base can remove the divergence.

**Transfer**  Keep the common internal label and the difference in verdicts. Moving to inference reliability also requires selecting trials by input truth and can change the rates.

**Assumptions and limits**  Perfect and wholly erroneous samples separate at every positive admissible threshold. At zero the contrast disappears. The model does not identify sample frequencies with propensities.

- [`Reliability.demon_conflict`](../PhilLib/Epistemology/Reliability.lean#L142) · [Conflict](Graph.html#PhilLib.Reliability.demon_conflict)
- [`Reliability.generality`](../PhilLib/Epistemology/Reliability.lean#L149) · [Incomparable](Graph.html#PhilLib.Reliability.generality)

- [Test · Any positive cutoff separates the two extreme samples and zero erases the difference.](../PhilLibTest/CounterBeing.lean#L113)

Compare with [Pooled accuracy versus accuracy on true inputs](Countermodels.md#counter-true-input) · [Evidence as knowledge under a shared narrow description](Countermodels.md#counter-evidence-twins)

<a id="counter-regress"></a>

### Stopping points, repetition and infinite defense

**Reconstruction** · [Argument](Concepts.md#case-regress) · [Area](#area-being)

**Claim at issue**  Can a system without basic claims exclude both repeated and indefinitely fresh defenses?

**Searchable transcript**  Peter D. Klein (1999), [Human Knowledge and the Infinite Regress of Reasons](https://bigfatgenius.com/4340/Klein-Human_Knowledge_and_the_Infinite_Regress_of_Reasons.pdf), pp. 298–299, PAC and the account of evidential ancestry immediately after it. Klein treats evidential ancestry as potentially branching and rejects circular support. The graph imposes demands on every node, including that an unsupported stopping point is basic. [Record](Bibliography.md#klein-1999)

**Competing reading**  A foundational policy may require access to one basic route rather than termination along every route. An infinitist can allow potential indefinitely extendible defense.

**Transfer**  Preserve inhabitedness, the ability to continue from each nonbasic node, and the distinction between revisiting a claim and finding a new one. Deductive coherence of a family does not supply this directed structure.

**Assumptions and limits**  Termination already yields some basic claim. Mere existence of a basic route for each node leaves open a second endless route. The model treats offered reasons singly.

- [`Regress.termination_strict`](../PhilLib/Epistemology/Regress.lean#L114) · [Strict](Graph.html#PhilLib.Regress.termination_strict)
- [`Regress.agrippa`](../PhilLib/Epistemology/Regress.lean#L166) · [Trilemma](Graph.html#PhilLib.Regress.agrippa)
- [`Regress.infinite_of_nonrepetition`](../PhilLib/Epistemology/Regress.lean#L174) · [Implies](Graph.html#PhilLib.Regress.infinite_of_nonrepetition)

- [Test · A terminating defense requires some basic claim without an assumption of nonrepetition.](../PhilLibTest/CounterBeing.lean#L125)

Compare with [Rival coherent systems](Countermodels.md#counter-rivals) · [A regress of contingent existents and a simultaneous two-root network](Countermodels.md#counter-contingent-chain)

<a id="counter-rivals"></a>

### Rival coherent systems

**Library construction** · [Argument](Concepts.md#case-rivals) · [Area](#area-being)

**Claim at issue**  Can deductive coherence alone select which of two incompatible systems is true?

**Searchable transcript**  Laurence BonJour (1976), [The Coherence Theory of Empirical Knowledge](https://bigfatgenius.com/3340/Bonjour%20-%20Coherence%20Theory%20of%20Empirical%20Knowledge.pdf), pp. 288–289, objection (I), and the two-part reply on observation, PDF pp. 9 and 22. BonJour distinguishes constructing initial systems from maintaining equally coherent alternatives under continuing observation. PhilLib tests consistency plus entailment of each member by the rest. [Record](Bibliography.md#bonjour-1976)

**Competing reading**  Diachronic empirical constraints or explanatory coherence may favor one system. BonJour’s reply questions whether unconstrained alternatives persist.

**Transfer**  Preserve simultaneous satisfiability within each family and incompatibility between families. Adding a possible observation entailing one family rules out the other on the observed domain.

**Assumptions and limits**  The example requires no claim that either system is justified. The triples permit collective support and omit tests for explanatory or observational integration.

- [`Coherence.triple_coherent`](../PhilLib/Epistemology/Coherence.lean#L75)
- [`Coherence.collective_only`](../PhilLib/Epistemology/Coherence.lean#L86)
- [`Coherence.rival_systems`](../PhilLib/Epistemology/Coherence.lean#L121) · [Conflict](Graph.html#PhilLib.Coherence.rival_systems)

- [Test · Any observation entailing one of the rival systems excludes every world of the other.](../PhilLibTest/CounterBeing.lean#L137)

Compare with [Stopping points, repetition and infinite defense](Countermodels.md#counter-regress)

<a id="counter-paddock"></a>

### A disguised alternative and closure

**Library construction** · [Argument](Concepts.md#case-paddock) · [Area](#area-being)

**Claim at issue**  Can ordinary zebra knowledge and failure to exclude the disguised mule coexist with closure?

**Passage**  Stewart Cohen (2014), [Contextualism Defended, in Contemporary Debates in Epistemology, second edition](https://fitelson.org/epistemology/text_ch3.pdf), Contextualism Defended, §1, second edition (2014), linked PDF pp. 10–12. Cohen permits standards for knowledge ascriptions to change with the context. The paddock applies this strategy to the zoo case by admitting a particular disguised rival. [Record](Bibliography.md#cohen-2005)

**Competing reading**  A tracking criterion allows the two verdicts at one evaluation by giving up closure. A skeptic can withhold both knowledge claims under the higher standard.

**Transfer**  Retaining the ordinary attribution and the skeptical denial while collapsing contexts into a single standard is impossible if transmission holds for this one entailment. Both contextual policies separately preserve closure.

**Assumptions and limits**  Only local transmission from the species claim to the denial is needed for the obstruction. Context dependence of a numerical justification threshold remains unmodeled.

- [`Skepticism.Paddock.shift`](../PhilLib/Epistemology/Skepticism.lean#L128)
- [`Skepticism.Paddock.scrutiny_strict`](../PhilLib/Epistemology/Skepticism.lean#L141) · [Strict](Graph.html#PhilLib.Skepticism.Paddock.scrutiny_strict)
- [`Skepticism.Paddock.closure_trilemma`](../PhilLib/Epistemology/Skepticism.lean#L152) · [Trilemma](Graph.html#PhilLib.Skepticism.Paddock.closure_trilemma)

- [Test · No single attribution with local transmission along the zebra entailment reproduces both verdicts.](../PhilLibTest/CounterBeing.lean#L149)

Compare with [The zebra and the disguised mule](Countermodels.md#counter-zoo) · [A real barn among façades](CaseFidelity.md#case-barn)

<a id="counter-evidence-twins"></a>

### Evidence as knowledge under a shared narrow description

**Reconstruction** · [Argument](Concepts.md#case-evidence-twins) · [Area](#area-being)

**Claim at issue**  Does equality of a narrow description force equality of evidence when a known fact can fail at the matching case?

**Passage**  Timothy Williamson (1997), [Knowledge as Evidence](https://fitelson.org/epistemology/williamson.pdf), p. 722, Henry V and note 11. Williamson allows a difference in evidence between internal physical duplicates under E = K. Note 11 explicitly allows supervenience on mental states when knowledge counts as mental. [Record](Bibliography.md#williamson-1997)

**Competing reading**  Enriching the description by knowledge blocks the very pair. A justification rule that ignores some evidence can also agree despite different evidence.

**Transfer**  The demon analogy transfers only if the good case actually knows a proposition false at the duplicate. Different reliability scores alone do not establish this.

**Assumptions and limits**  It suffices that this one known proposition enters the first evidence set and is subject to factivity at the second. No reverse evidence inclusion is needed.

- [`Evidence.pair_twins`](../PhilLib/Epistemology/Evidence.lean#L94)
- [`Evidence.twin_obstruction`](../PhilLib/Epistemology/Evidence.lean#L109)
- [`Evidence.evidence_trilemma`](../PhilLib/Epistemology/Evidence.lean#L118) · [Trilemma](Graph.html#PhilLib.Evidence.evidence_trilemma)
- [`Evidence.enrichment_strict`](../PhilLib/Epistemology/EvidenceBase.lean#L57) · [Strict](Graph.html#PhilLib.Evidence.enrichment_strict)

- [Test · The twin obstruction needs evidence inclusion and factivity only at their respective endpoints.](../PhilLibTest/CounterBeing.lean#L160)

Compare with [Internal duplicates and reliability](Countermodels.md#counter-demon) · [Evidence twins with different grounds for belief](Countermodels.md#counter-two-bases)

<a id="counter-singleton"></a>

### Socrates and his singleton

**Reconstruction** · [Argument](Concepts.md#case-singleton) · [Area](#area-being)

**Claim at issue**  Does a property that Socrates has whenever he exists have to belong to his essence?

**Passage**  Kit Fine (1994), [Essence and Modality: The Second Philosophical Perspectives Lecture](https://www.researchgate.net/publication/259861636_Essence_and_Modality_The_Second_Philosophical_Perspectives_Lecture), pp. 4–5 and 7, Socrates and his singleton, including the reverse dependence. Fine questions whether necessary predication captures essence, contrasting the singleton’s dependence on Socrates with Socrates’ relation to the set. The inessentiality judgment is supplied to the model. [Record](Bibliography.md#fine-1994)

**Competing reading**  Reject the inessentiality verdict, vary the rule of singleton availability or distinguish constitutive essence from its consequences.

**Transfer**  Under co-presence membership, preserve existence of this singleton whenever its member exists. Moving to variable domains can block that entailment. Mereological fusion existence is a separate assumption.

**Assumptions and limits**  With the negative essence judgment and the modal analysis fixed there must be a world with the member present and the singleton absent. No global set comprehension is required.

- [`Essence.membership_necessary`](../PhilLib/Metaphysics/Essence.lean#L123)
- [`Essence.singleton_objection`](../PhilLib/Metaphysics/Essence.lean#L130)
- [`Essence.singleton_trilemma`](../PhilLib/Metaphysics/Essence.lean#L180) · [Trilemma](Graph.html#PhilLib.Essence.singleton_trilemma)

- [Test · A singleton counterexample that keeps the modal analysis must have a world without the singleton.](../PhilLibTest/CounterBeing.lean#L175)

Compare with [Local and unrestricted modal quantifiers](Countermodels.md#counter-inventory) · [Two atoms without a joint fusion](Countermodels.md#counter-two-atoms)

<a id="counter-statue"></a>

### A statue and its clay

**Reconstruction** · [Argument](Concepts.md#case-statue) · [Area](#area-being)

**Claim at issue**  Does coincident actual history license identity when one candidate would survive reshaping and the other would not?

**Passage**  Allan Gibbard (1975), [Contingent Identity](https://metaphysicist.com/problems/constitution/Gibbard_Identity.pdf), Linked PDF p. 6, Goliath and Lumpl, formula (3) and squeezing the clay into a ball. Gibbard proposes a contingent identity involving two names and asks how persistence under reshaping affects it. PhilLib represents names by fixed objects, with stages varying across scenarios. [Record](Bibliography.md#gibbard-1975)

**Competing reading**  Gibbard’s contingent identity and counterpart-dependent survival require a different treatment of identification across worlds.

**Transfer**  Carry the modal difference into another rigid model only with a common object domain and the same profile test for both candidates. With counterparts, one actual object may have different representatives under different sortals.

**Assumptions and limits**  Just one unequal stage profile blocks identity on the fixed-object reading. The challenge to the historical rule requires only its application to the disputed pair. The full crushing story is one way to obtain inequality.

- [`Constitution.gibbard`](../PhilLib/Metaphysics/Constitution.lean#L136)
- [`Constitution.survival_distinct`](../PhilLib/Metaphysics/Constitution.lean#L107)
- [`Constitution.modal_strict`](../PhilLib/Metaphysics/Constitution.lean#L164) · [Strict](Graph.html#PhilLib.Constitution.modal_strict)
- [`Constitution.history_trilemma`](../PhilLib/Metaphysics/Constitution.lean#L172) · [Trilemma](Graph.html#PhilLib.Constitution.history_trilemma)

- [Test · One scenario and time of unequal profiles suffice under a criterion restricted to the pair.](../PhilLibTest/CounterBeing.lean#L189)

Compare with [Two counterparts and a conjunction](Countermodels.md#counter-twin-counterparts) · [Sortal criteria and changing properties](Countermodels.md#counter-substances) · [The ship of Theseus](CaseFidelity.md#case-theseus)

<a id="counter-replicas"></a>

### Resembling qualities in distinct bundles

**Library construction** · [Argument](Concepts.md#case-replicas) · [Area](#area-being)

**Claim at issue**  Does separation by particular quality tokens imply separation by kinds of qualities?

**Passage**  Donald C. Williams (1953), [On the Elements of Being I](https://warwick.ac.uk/fac/soc/philosophy/intranets/undergraduate/modules/ph251/2014-15/williams_elements_of_being.pdf), On the Elements of Being I, lollipops and partial similarity, linked PDF p. 3. Williams uses partly similar objects to distinguish shared features from their instances. The two replica bearers and the quotient by exact resemblance are a separate formal experiment. [Record](Bibliography.md#williams-1953)

**Competing reading**  Repeatable universals permit one item to be shared by bearers. A trope theory can keep token incidence distinct even with complete qualitative similarity.

**Transfer**  The map from tokens to resemblance classes preserves instantiation via representatives. It can identify two different bundles. A separation argument using token identity then fails for kind tests.

**Assumptions and limits**  The replica witness needs two bearers and coincident class profiles despite different tokens. If each resemblance class contains at most one token, this source of information loss vanishes.

- [`Qualities.instantiates_iff`](../PhilLib/Metaphysics/Qualities.lean#L63)
- [`Qualities.replica_failure`](../PhilLib/Metaphysics/Qualities.lean#L157)
- [`Qualities.pii_strict`](../PhilLib/Metaphysics/Qualities.lean#L171) · [Strict](Graph.html#PhilLib.Qualities.pii_strict)
- [`Qualities.sharing_trilemma`](../PhilLib/Metaphysics/Qualities.lean#L189) · [Trilemma](Graph.html#PhilLib.Qualities.sharing_trilemma)

- [Test · Quotienting the replica tokens by exact resemblance destroys extensionality of the bundles.](../PhilLibTest/CounterBeing.lean#L200)

Compare with [Two qualitatively symmetric spheres](Countermodels.md#counter-spheres) · [The imperfect community of resembling objects](Countermodels.md#counter-resemblance-triangle)

<a id="counter-slices"></a>

### A fusion missing a temporal slice

**Library construction** · [Argument](Concepts.md#case-slices) · [Area](#area-being)

**Claim at issue**  Does being the overlap fusion of one’s slices guarantee a slice at every occupied time?

**Passage**  Theodore Sider (1997), [Four Dimensionalism](https://tedsider.org/papers/4d.pdf), Author manuscript pp. 9–10, atemporal temporal locality, notes 18–20. Sider draws a fusion consequence from instantaneous temporal parts under background mereological assumptions. PhilLib tests a converse on a weaker order. [Record](Bibliography.md#sider-1997)

**Competing reading**  A theorist using time-indexed parthood can reject the atemporal formulation. A stronger part theory may also forbid the partial attachment witness.

**Transfer**  A transfer to a stronger order must verify all supplementation conditions there. Under the stated background plus local confined parts the converse follows and the counterexample cannot persist.

**Assumptions and limits**  A failed converse must have an occupied instant with no confined part of the subject. This necessity for failure does not say that every such absence produces a fusion.

- [`Persistence.sliced_fusion`](../PhilLib/Metaphysics/Persistence.lean#L71) · [Implies](Graph.html#PhilLib.Persistence.sliced_fusion)
- [`Persistence.sliced_iff`](../PhilLib/Metaphysics/Persistence.lean#L92) · [Equivalent](Graph.html#PhilLib.Persistence.sliced_iff)
- [`Persistence.incomplete_fusion`](../PhilLib/Metaphysics/Persistence.lean#L164)
- [`Persistence.slicing_strict`](../PhilLib/Metaphysics/Persistence.lean#L184) · [Strict](Graph.html#PhilLib.Persistence.slicing_strict)

- [Test · Failure of slicing in a fusion model forces a failure of local part availability.](../PhilLibTest/CounterBeing.lean#L209)

Compare with [Two atoms without a joint fusion](Countermodels.md#counter-two-atoms) · [Two dates and the growing block](Countermodels.md#counter-block)

<a id="counter-mckinsey"></a>

### The McKinsey reductio and its four removable commitments

**Reconstruction** · [Argument](Concepts.md#case-mckinsey) · [Area](#area-being)

**Claim at issue**  Do first-person access and external individuation permit armchair knowledge of the environment?

**Searchable transcript**  Michael McKinsey (1991), [Anti-Individualism and Privileged Access](https://philpapers.org/archive/MCKAAP.pdf), p. 15, conceptual implication (2b) and the argument from (1) and (2b) against (3). McKinsey makes a conceptual connection between Oscar’s water thought and an environmental condition do inferential work. PhilLib distinguishes a semantic implication from the subject’s access to it. [Record](Bibliography.md#mckinsey-1991)

**Competing reading**  Retain semantic externalism while withholding armchair access to the conditional. A stronger idealization admits all validities and blocks this reply.

**Transfer**  Transporting the water contrast supplies an extensional constraint only. The reductio also needs the conditional among the available propositions and a way to detach its consequent.

**Assumptions and limits**  Detachment at this one pair suffices. The four-deletion result treats closure as a separate commitment and keeps the conditional’s availability distinct from its global truth.

- [`Armchair.selective_case`](../PhilLib/Epistemology/Armchair.lean#L81)
- [`Armchair.reductio`](../PhilLib/Epistemology/Armchair.lean#L45) · [Implies](Graph.html#PhilLib.Armchair.reductio)
- [`Armchair.four_way`](../PhilLib/Epistemology/Armchair.lean#L139) · [MinimalConflict](Graph.html#PhilLib.Armchair.four_way)

- [Test · Local detachment for this thought and condition suffices even without a global closure rule.](../PhilLibTest/CounterBeing.lean#L223)

Compare with [Twin Earth and the extension of a natural kind term](CaseFidelity.md#case-twin-earth) · [Implicit versus explicit definition of knowledge](Countermodels.md#counter-knowledge)

<a id="counter-causal-chain"></a>

### A flawed report and a common-cause prediction

**Reconstruction** · [Argument](Concepts.md#case-causal-chain) · [Area](#area-being)

**Claim at issue**  Is causal connection enough, or must the fact itself initiate a properly reconstructed route?

**Passage**  Alvin Goldman (1967), [A Causal Theory of Knowing](https://www.joelvelasco.net/teaching/4330/goldman67-causaltheory.pdf), pp. 363–365, Figure 2, the misprinted report and the downtown prediction. Goldman requires accurate reconstruction of the important links and warranted inference in the report example. A common cause can connect a prediction to the event without an event-to-belief path. [Record](Bibliography.md#goldman-1967)

**Competing reading**  Bare reachability permits compensating errors. A directed chain requirement rules out predictions supported by a common cause.

**Transfer**  Transport the report obstruction only if no independent qualifying path bypasses its defective link. An upstream testimonial knower by itself supplies neither accurate reconstruction nor inferential warrant.

**Assumptions and limits**  On the single report route either defect suffices even when the other test succeeds. Both must be repaired to restore appropriateness.

- [`CausalKnowledge.report_iff`](../PhilLib/Epistemology/CausalKnowledge.lean#L137) · [Equivalent](Graph.html#PhilLib.CausalKnowledge.report_iff)
- [`CausalKnowledge.prediction_fork`](../PhilLib/Epistemology/CausalKnowledge.lean#L157)
- [`CausalKnowledge.directed_strict`](../PhilLib/Epistemology/CausalKnowledge.lean#L168) · [Strict](Graph.html#PhilLib.CausalKnowledge.directed_strict)
- [`CausalKnowledge.appropriate_strict`](../PhilLib/Epistemology/CausalKnowledge.lean#L174) · [Strict](Graph.html#PhilLib.CausalKnowledge.appropriate_strict)

- [Test · A report can keep the same causal route while each separate defect defeats appropriateness.](../PhilLibTest/CounterBeing.lean#L233)

Compare with [Gettier Case II](CaseFidelity.md#case-gettier) · [Earlier sources and shared grounds](Countermodels.md#counter-reporting-route)

<a id="counter-apt"></a>

### Success through competence and nearby risk

**Library construction** · [Argument](Concepts.md#case-apt) · [Area](#area-being)

**Claim at issue**  Does success through competence require safety, and can safety supply credit for success?

**Passage**  Ernest Sosa, [A Virtue Epistemology](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf), Oxford handout, PDF p. 1, points 1–5, the archer, aptness and basis-relative safety. Sosa distinguishes success because of competence from accurate skilled performance. PhilLib supplies a credit graph and a separate nearby error parameter. [Record](Bibliography.md#sosa-apt)

**Competing reading**  A safety account tests errors under relevantly similar conditions. A credit account asks whether skill explains success even if a nearby abnormal attempt would fail.

**Transfer**  A tracking scene supplies possible reports but no credit relation. To preserve aptness as well as safety one must also preserve the explanatory path and the normal range.

**Assumptions and limits**  In the fixed trial family at radius one the two verdicts agree exactly when the rescue and fragility bits match. Universal absence of nearby error is stronger than a likelihood condition.

- [`Virtue.trial_apt`](../PhilLib/Epistemology/Virtue.lean#L140)
- [`Virtue.trial_safe`](../PhilLib/Epistemology/Virtue.lean#L159)
- [`Virtue.independent`](../PhilLib/Epistemology/Virtue.lean#L176) · [Independent](Graph.html#PhilLib.Virtue.independent)
- [`Virtue.apt_strict`](../PhilLib/Epistemology/Virtue.lean#L169) · [Strict](Graph.html#PhilLib.Virtue.apt_strict)

- [Test · In the trial family aptness and safety agree exactly when fragility and rescue coincide.](../PhilLibTest/CounterBeing.lean#L247)

Compare with [A new method at the nearest counterexample](Countermodels.md#counter-method-switch) · [The zebra and the disguised mule](Countermodels.md#counter-zoo)

<a id="counter-teacher"></a>

### Testimony and the generation of knowledge

**Reconstruction** · [Argument](Concepts.md#case-teacher) · [Area](#area-being)

**Claim at issue**  Must the immediate speaker know what the hearer learns, and does an undefeated report from a knower suffice?

**Searchable transcript**  Jennifer Lackey (2017), [The Epistemology of Testimony and Religious Belief](https://philor.org/wp-content/uploads/2022/08/Lackey-Jennifer.-The-Epistemology-of-Testimony-and-Religious-Belief.pdf), Ch. 13, pp. 206–207, creationist teacher and bald eagle report, PDF pp. 4–5. Lackey contrasts a reliable lesson delivered without the instructor’s belief with a true report the speaker would also give in error. PhilLib takes the knowledge verdicts as inputs. [Record](Bibliography.md#lackey-2017)

**Competing reading**  A defender of transmission can seek an earlier knower in the teaching chain. A generative account can ask what grounds the hearer acquires independently.

**Transfer**  Mapping a single exchange into a longer chain preserves the failure of immediate necessity only if the same uptake and knowledge judgments remain. It may restore an upstream source.

**Assumptions and limits**  In the one-edge model with speaker grounds and the additional source condition fixed true, the two transmission directions jointly require agreement of speaker belief with recipient knowledge. Reliability of the lesson is not derived.

- [`Testimony.teacher`](../PhilLib/Epistemology/Testimony.lean#L124) · [Separates](Graph.html#PhilLib.Testimony.teacher)
- [`Testimony.trusting`](../PhilLib/Epistemology/Testimony.lean#L138) · [Separates](Graph.html#PhilLib.Testimony.trusting)
- [`Testimony.exchange_iff`](../PhilLib/Epistemology/Testimony.lean#L108)
- [`Testimony.inheritance_conflict`](../PhilLib/Epistemology/Testimony.lean#L272) · [Conflict](Graph.html#PhilLib.Testimony.inheritance_conflict)

- [Test · With grounds and competence held fixed both transmission principles require matching verdicts.](../PhilLibTest/CounterBeing.lean#L257)

Compare with [Earlier sources and shared grounds](Countermodels.md#counter-reporting-route) · [A flawed report and a common-cause prediction](Countermodels.md#counter-causal-chain)

<a id="counter-assertion"></a>

### A Gettier case under rival assertion norms

**Library construction** · [Argument](Concepts.md#case-assertion) · [Area](#area-being)

**Claim at issue**  Would a true assertion sincerely expressing this lucky belief also satisfy a knowledge requirement?

**Passage**  Edmund L. Gettier (1963), [Is Justified True Belief Knowledge?](https://courses.grainger.illinois.edu/PHYS419/sp2021/Gettier.pdf), pp. 122–123, Case II, disjunction (h). Gettier presents reasoning and belief about the Ford and Barcelona. No assertion or assertion norm is attributed to Smith. The transfer to a norm for speakers is PhilLib’s application. [Record](Bibliography.md#gettier-1963)

**Competing reading**  Truth plus belief can license the utterance where a knowledge rule bars it. Other accounts may impose justification or context-specific requirements.

**Transfer**  Retaining truth and belief in the richer city model preserves the weak verdict. The negative knowledge verdict also requires an admitted world with neither disjunct true.

**Assumptions and limits**  For this particular disjunction, existence of that one rival is necessary and sufficient for failure of the relevant-alternatives requirement. No normative ranking of the tests follows.

- [`Language.SpeechActs.knowledge_strict`](../PhilLib/Language/SpeechActs.lean#L184) · [Strict](Graph.html#PhilLib.Language.SpeechActs.knowledge_strict)
- [`Language.SpeechActs.norms_independent`](../PhilLib/Language/SpeechActs.lean#L191) · [Independent](Graph.html#PhilLib.Language.SpeechActs.norms_independent)

- [Test · The assertion gap survives the richer city model exactly when an admitted rival falsifies both disjuncts.](../PhilLibTest/CounterBeing.lean#L269)

Compare with [Gettier Case II](CaseFidelity.md#case-gettier) · [A disguised alternative and closure](Countermodels.md#counter-paddock)

<a id="counter-block"></a>

### Two dates and the growing block

**Library construction** · [Argument](Concepts.md#case-block) · [Area](#area-being)

**Claim at issue**  Can the same temporal domain policy identify what exists with both current occupants and all occupants to date?

**Passage**  Roberto Loss (2021), [Open Future, Supervaluationism and the Growing-Block Theory: A Stage-Theoretical Account](https://link.springer.com/article/10.1007/s11229-021-03419-7), Figure 2 and preceding account of pictures of temporal passage. Loss contrasts successive pictures on presentist, growing-block and moving-spotlight accounts. PhilLib isolates ranges over occupants at two dates. Its eternalist test does not encode a privileged moving present. [Record](Bibliography.md#loss-2021)

**Competing reading**  A growing block retains past occupants. A fully inclusive range also counts future-only occupants. The drawing of temporal stages alone does not choose an interpretation of quantifiers.

**Transfer**  The inventory argument transfers to an ordered index set if counts and occupation are kept distinct. Recovering an all-dates range from both tense tests requires reaching the relevant dates. Incomparable branches can escape them.

**Assumptions and limits**  A single earlier occupant missing later refutes simultaneous presentism and growth. Neither general turnover nor a finite or linear chronology is needed for that incompatibility.

- [`TemporalOntology.scope_iff`](../PhilLib/Metaphysics/TemporalOntology.lean#L46) · [Equivalent](Graph.html#PhilLib.TemporalOntology.scope_iff)
- [`TemporalOntology.both_iff`](../PhilLib/Metaphysics/TemporalOntology.lean#L71) · [Equivalent](Graph.html#PhilLib.TemporalOntology.both_iff)
- [`TemporalOntology.present_growing`](../PhilLib/Metaphysics/TemporalOntology.lean#L115) · [Conflict](Graph.html#PhilLib.TemporalOntology.present_growing)
- [`TemporalOntology.growing_eternal`](../PhilLib/Metaphysics/TemporalOntology.lean#L125) · [Conflict](Graph.html#PhilLib.TemporalOntology.growing_eternal)

- [Test · One lost occupant suffices to split the presentist and growing policies on any chronology.](../PhilLibTest/CounterBeing.lean#L289)

Compare with [Local and unrestricted modal quantifiers](Countermodels.md#counter-inventory) · [A fusion missing a temporal slice](Countermodels.md#counter-slices)

<a id="counter-inventory"></a>

### Local and unrestricted modal quantifiers

**Scope check** · [Argument](Concepts.md#case-inventory) · [Area](#area-being)

**Claim at issue**  Does reaching one nonlocal individual amount to quantifying over all possible individuals?

**Passage**  Bernard Linsky and Edward N. Zalta (1994), [In Defense of the Simplest Quantified Modal Logic](https://mally.stanford.edu/papers/simple-qml.pdf), Linked PDF pp. 1–2 and 13–14 on contingently nonconcrete objects and the actualist reading of quantifiers. Linsky and Zalta allow an object to be concrete in some worlds and nonconcrete elsewhere. Equating the represented occurrence predicate with existence is a further reading. [Record](Bibliography.md#linsky-1994)

**Competing reading**  A fixed domain can include contingently nonconcrete objects. A local domain policy with varying occupation instead restricts the quantifier.

**Transfer**  Under a comprehensive range the possibility of a missing local occupant exactly witnesses failure of locality. Moving to time indices preserves the range argument if occurrence has the corresponding interpretation.

**Assumptions and limits**  One missing object suffices for conflict at a comprehensive range. Separating partial from comprehensive reach requires another possible object still excluded. The universal scope test allows arbitrary predicates.

- [`Inventory.witness_iff`](../PhilLib/Metaphysics/Actualism.lean#L68) · [Equivalent](Graph.html#PhilLib.Inventory.witness_iff)
- [`Inventory.broad_iff`](../PhilLib/Metaphysics/Actualism.lean#L76) · [Equivalent](Graph.html#PhilLib.Inventory.broad_iff)
- [`Inventory.range_conflict`](../PhilLib/Metaphysics/Actualism.lean#L121) · [Conflict](Graph.html#PhilLib.Inventory.range_conflict)
- [`Inventory.broad_strict`](../PhilLib/Metaphysics/Actualism.lean#L133) · [Strict](Graph.html#PhilLib.Inventory.broad_strict)

- [Test · On a comprehensive inventory a single missing possible object separates the local universal tests.](../PhilLibTest/CounterBeing.lean#L296)

Compare with [Two dates and the growing block](Countermodels.md#counter-block) · [A bearer that disappears without changing identity](Countermodels.md#counter-absent-bearer) · [Socrates and his singleton](Countermodels.md#counter-singleton)

<a id="counter-worlds"></a>

### Worldmates and accessibility

**Scope check** · [Argument](Concepts.md#case-worlds) · [Area](#area-being)

**Claim at issue**  Do membership and isolation conditions on worlds determine an S5 accessibility relation?

**Passage**  David Lewis (1986), [On the Plurality of Worlds](https://djvu.online/file/C0vjtRz2f7g2w), §1.6, pp. 69–70, worldmates and maximal sums, linked transcription. Lewis treats worlds as maximal sums unified by a suitable relation. The atlas retains membership, coverage, extensionality and a tie. A separate modal accessibility relation is left free. [Record](Bibliography.md#lewis-1986)

**Competing reading**  Unrestricted quantification over worlds can supply universal accessibility by design. The atlas comparison allows the modal relation to vary independently.

**Transfer**  The independence witness carries over only when the accessibility policy can vary at fixed world structure. A counterpart interpretation further needs an individual comparison relation.

**Assumptions and limits**  On a concrete atlas an identity tie constrains each world to at most one inhabitant. Even this restriction leaves the independently supplied accessibility relation free.

- [`Worlds.concrete_iff`](../PhilLib/Metaphysics/Worlds.lean#L70) · [Equivalent](Graph.html#PhilLib.Worlds.concrete_iff)
- [`Worlds.singles_iff`](../PhilLib/Metaphysics/Worlds.lean#L132)
- [`Worlds.access_independent`](../PhilLib/Metaphysics/Worlds.lean#L142) · [Independent](Graph.html#PhilLib.Worlds.access_independent)

- [Test · A concrete world contains at most one individual if its tie is identity.](../PhilLibTest/CounterBeing.lean#L306)

Compare with [Two counterparts and a conjunction](Countermodels.md#counter-twin-counterparts) · [Local and unrestricted modal quantifiers](Countermodels.md#counter-inventory)

<a id="counter-twin-counterparts"></a>

### Two counterparts and a conjunction

**Reconstruction** · [Argument](Concepts.md#case-twin-counterparts) · [Area](#area-being)

**Claim at issue**  Does having some counterpart satisfying each predicate ensure one satisfying both?

**Passage**  David Lewis (1968), [Counterpart Theory and Quantified Modal Logic](https://andrewmbailey.com/dkl/Counterpart_Quantified.pdf), pp. 115–116, discussions of nontransitivity and twins at a single world. Lewis permits multiple counterparts at a foreign world. PhilLib chooses symmetric matching and labels the two candidates separately to test conjunction at one target. [Record](Bibliography.md#lewis-1968)

**Competing reading**  A functional counterpart assignment restores the step. Indistinguishable candidates could also agree on all predicates in a restricted vocabulary.

**Transfer**  Transfer requires two target candidates and predicates with disjoint witness sets. The test differs from using two possible worlds and moving conjunction across possibility. Home-world uniqueness remains intact.

**Assumptions and limits**  At a fixed target, uniqueness is necessary and sufficient for unrestricted conjunction transfer. Necessity uses the availability of singleton predicates.

- [`Counterpart.lawful_twins`](../PhilLib/Metaphysics/Counterpart.lean#L156)
- [`Counterpart.multiple`](../PhilLib/Metaphysics/Counterpart.lean#L163) · [Separates](Graph.html#PhilLib.Counterpart.multiple)
- [`Counterpart.conjunction_iff`](../PhilLib/Metaphysics/Counterpart.lean#L110) · [Equivalent](Graph.html#PhilLib.Counterpart.conjunction_iff)
- [`Counterpart.nontransitive`](../PhilLib/Metaphysics/Counterpart.lean#L171) · [Separates](Graph.html#PhilLib.Counterpart.nontransitive)

- [Test · Twin witnesses give incompatible individual predicates at a single target.](../PhilLibTest/CounterBeing.lean#L318)

Compare with [Worldmates and accessibility](Countermodels.md#counter-worlds) · [A statue and its clay](Countermodels.md#counter-statue) · [Two qualitatively symmetric spheres](Countermodels.md#counter-spheres)

<a id="counter-resemblance-triangle"></a>

### The imperfect community of resembling objects

**Published witness** · [Argument](Concepts.md#case-resemblance-triangle) · [Area](#area-being)

**Claim at issue**  Can one replace pairwise sharing by sharing one property throughout the collection?

**Searchable transcript**  Gonzalo Rodriguez-Pereyra (1999), [Resemblance Nominalism and the Imperfect Community](https://philpapers.org/archive/RODRNA-10.pdf), §1.2, Table 2, rows d, e and f, columns F, G and H. Rodriguez-Pereyra gives exactly this incidence matrix. Number d, e, f and F, G, H from zero. Each object lacks only the predicate with its own index. The cluster proof adds an explicit maximality check. [Record](Bibliography.md#rodriguez-pereyra-1999)

**Competing reading**  A theory may impose stronger constraints on admissible resemblance classes or admit a higher-order explanatory relation. The triangle tests the initial difficulty.

**Transfer**  Transfer requires a predicate for every pair and no predicate covering the whole group. Adding a universal predicate defeats this witness even if every old resemblance judgment remains.

**Assumptions and limits**  In any nonempty group where every pair including repetitions shares a predicate, failure of commonality needs at least three members and three predicates. Table 2 attains both bounds. Every proper subcollection here has a common predicate.

- [`Nominalism.triangle_sharing`](../PhilLib/Metaphysics/Nominalism.lean#L127)
- [`Nominalism.imperfect`](../PhilLib/Metaphysics/Nominalism.lean#L134)
- [`Nominalism.common_strict`](../PhilLib/Metaphysics/Nominalism.lean#L140) · [Strict](Graph.html#PhilLib.Nominalism.common_strict)

- [Test · With pairwise sharing in a nonempty community, failure of commonality requires at least three objects and three predicates.](../PhilLibTest/CounterBeing.lean#L333)
- [Test · Every proper subcollection of the imperfect community has a common predicate.](../PhilLibTest/CounterBeing.lean#L352)

Compare with [Resembling qualities in distinct bundles](Countermodels.md#counter-replicas)

<a id="counter-substances"></a>

### Sortal criteria and changing properties

**Library construction** · [Argument](Concepts.md#case-substances) · [Area](#area-being)

**Claim at issue**  Does the availability of some adequate reidentification sortal guarantee that every initially applicable kind remains adequate?

**Passage**  David Wiggins (1967), [Identity and Spatio-Temporal Continuity](https://www.informationphilosopher.com/solutions/philosophers/wiggins/identity.pdf), Linked PDF p. 13, substance concepts and phase sortals. Wiggins distinguishes sortals answering what something fundamentally is from phase descriptions that need not apply throughout its career. PhilLib turns this into a test on dated records of a bearer. [Record](Bibliography.md#wiggins-1967)

**Competing reading**  Restrict the demanded tests to substance sortals. A purely qualitative snapshot criterion instead needs profiles separating bearers, and possibly dates.

**Transfer**  The phase counterexample requires preserving bearer identity across records while a kind ceases to apply. A quotient identifying records just by current qualities may erase either the date or the relevant bearer.

**Assumptions and limits**  With complete reidentification among matching instances, universal success amounts to absence of a lost kind. Without completeness a stable kind might still miss a reidentification.

- [`Substance.sortal_strict`](../PhilLib/Metaphysics/Substance.lean#L118) · [Strict](Graph.html#PhilLib.Substance.sortal_strict)
- [`Substance.profile_iff`](../PhilLib/Metaphysics/Substance.lean#L141) · [Equivalent](Graph.html#PhilLib.Substance.profile_iff)
- [`Substance.bundle_iff`](../PhilLib/Metaphysics/Substance.lean#L152) · [Equivalent](Graph.html#PhilLib.Substance.bundle_iff)

- [Test · With complete reidentification, failure of the all-sortals test requires loss of a kind.](../PhilLibTest/CounterBeing.lean#L363)

Compare with [A statue and its clay](Countermodels.md#counter-statue) · [Resembling qualities in distinct bundles](Countermodels.md#counter-replicas) · [Memory links and persistence](Countermodels.md#counter-memory)

<a id="counter-laws"></a>

### Tied best systems and governing relations

**Library construction** · [Argument](Concepts.md#case-laws) · [Area](#area-being)

**Claim at issue**  Does theoremhood in one best system settle the law status of a generalization when systems tie?

**Passage**  David Lewis (1994), [Humean Supervenience Debugged](https://joelvelasco.net/teaching/3865/lewis%2094%20-%20humean%20supervenience%20debugged.pdf), pp. 478–479 on theoremhood in a best system, balance and robustness. Lewis balances simplicity against strength and considers whether nature provides a robust optimum. PhilLib compares common theoremhood across all winners with membership in some winner. Rankings are supplied. [Record](Bibliography.md#lewis-1994)

**Competing reading**  A governing relation might decide the law independently. It needs a further inference principle to entail actual regularity. A robust unique winner also removes this ambiguity.

**Transfer**  The tied-system witness transfers if the new ranking still selects winners that disagree on the target. Supervenience on data additionally requires fixing the candidates and their ranking across matching data.

**Assumptions and limits**  Disagreement on this particular generalization matters. Unique optimality is stronger than necessary. If every optimum agrees on its status then the existential and universal tests coincide.

- [`Laws.study_law`](../PhilLib/Metaphysics/Laws.lean#L129)
- [`Laws.tie_strict`](../PhilLib/Metaphysics/Laws.lean#L138) · [Strict](Graph.html#PhilLib.Laws.tie_strict)
- [`Laws.independent`](../PhilLib/Metaphysics/Laws.lean#L157) · [Independent](Graph.html#PhilLib.Laws.independent)
- [`Laws.governance_conflict`](../PhilLib/Metaphysics/Laws.lean#L202) · [Conflict](Graph.html#PhilLib.Laws.governance_conflict)

- [Test · Ties need not matter when all optima agree on the particular generalization.](../PhilLibTest/CounterBeing.lean#L376)

Compare with [Rival coherent systems](Countermodels.md#counter-rivals)

<a id="counter-two-atoms"></a>

### Two atoms without a joint fusion

**Library construction** · [Argument](Concepts.md#case-two-atoms) · [Area](#area-being)

**Claim at issue**  Does at most one possible fusion for each collection entail that a fusion exists?

**Passage**  Ben Blumson (2021), [Mereology](https://isa-afp.org/browser_info/current/AFP/Mereology/outline.pdf), Archive of Formal Proofs, Mereology outline §5, p. 8, strong supplementation, with closure treated separately in §6. Blumson distinguishes supplementation assumptions from closure. PhilLib uses the equality order to separate uniqueness by overlap from the existence of a fusion. [Record](Bibliography.md#blumson-2021)

**Competing reading**  Unrestricted composition supplies existence for nonempty collections. A more austere ontology can retain strong supplementation and reject composite objects.

**Transfer**  Use the same overlap definition and check the ontology admits no object realizing the joint overlap profile. Adjoining a suitable whole can destroy the example. A missing temporal part is a different failure.

**Assumptions and limits**  In an equality order an object fuses a collection exactly when the collection consists of that object alone. Any two distinct atoms therefore suffice, with no restriction to a Boolean universe.

- [`Mereology.fusion_strict`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L48) · [Strict](Graph.html#PhilLib.Mereology.fusion_strict)
- [`Mereology.fusion_unique`](../PhilLib/Metaphysics/Mereology.lean#L71)
- [`Mereology.recover_iff`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L41) · [Equivalent](Graph.html#PhilLib.Mereology.recover_iff)

- [Test · In every equality order a fusion exists exactly for a singleton collection.](../PhilLibTest/CounterBeing.lean#L390)

Compare with [A fusion missing a temporal slice](Countermodels.md#counter-slices) · [Socrates and his singleton](Countermodels.md#counter-singleton)

<a id="counter-two-bases"></a>

### Evidence twins with different grounds for belief

**Reconstruction** · [Argument](Concepts.md#case-two-bases) · [Area](#area-being)

**Claim at issue**  Does determination of propositional fit by evidence guarantee determination of well-founded belief?

**Passage**  Richard Feldman and Earl Conee (1985), [Evidentialism](https://joelvelasco.net/teaching/5311/feldmanconee85-evidentialism.pdf), pp. 24–25, Alfred and the definition WF, linked PDF pp. 10–11. Feldman and Conee distinguish an attitude fitting one’s evidence from its being well-founded. The Alfred example raises the possibility of evidence against modus ponens. PhilLib holds total evidence fixed while varying proper basing. [Record](Bibliography.md#feldman-1985)

**Competing reading**  Holding a belief on an appropriate basis adds a dependence condition. Varying evidence about the inference itself could change the fit verdict before any basing test.

**Transfer**  An evidence-twin model transfers only if the two cases agree on total evidence. Narrow internal similarity alone does not ensure this under E = K. A difference in basing matters only if holding and fit permit it to matter.

**Assumptions and limits**  For all fit rules the exact condition is determination of the conjunction of holding and appropriate basing. With no held beliefs, arbitrary variation of basing is invisible.

- [`Evidence.standard_iff`](../PhilLib/Epistemology/Basing.lean#L17) · [Equivalent](Graph.html#PhilLib.Evidence.standard_iff)
- [`Evidence.based_iff`](../PhilLib/Epistemology/Basing.lean#L34) · [Equivalent](Graph.html#PhilLib.Evidence.based_iff)
- [`Evidence.basing_separates`](../PhilLib/Epistemology/Basing.lean#L48) · [Separates](Graph.html#PhilLib.Evidence.basing_separates)

- [Test · Dependence on evidence survives a variable basing test if no belief is held.](../PhilLibTest/CounterBeing.lean#L409)

Compare with [Evidence as knowledge under a shared narrow description](Countermodels.md#counter-evidence-twins) · [Gettier Case I and the job applicant](CaseFidelity.md#case-gettier-one)

<a id="counter-true-input"></a>

### Pooled accuracy versus accuracy on true inputs

**Library construction** · [Argument](Concepts.md#case-true-input) · [Area](#area-being)

**Claim at issue**  Do pooled success and success on true inputs always deliver the same verdict for an inference?

**Passage**  Alvin Goldman (1979), [What Is Justified Belief?](https://home.csulb.edu/~cwallis/382/readings/382/what_is_justified_belief.pdf), Reprint PDF pp. 8–9, conditional reliability and clauses (6A)–(6B). Goldman distinguishes truth production conditional on true inputs from unrestricted reliability and adds justified inputs for the belief-dependent route. The trial frequencies and threshold are library choices. [Record](Bibliography.md#goldman-1979)

**Competing reading**  Process scoring on all trials treats false inputs as part of the calibration. A justification rule may independently require justified inputs for the token.

**Transfer**  Pooling transfers to the one-type reliability score using the same trial multiplicities. Filtering by truth can reverse the verdict. A nonempty true-input stratum is built into the comparison.

**Assumptions and limits**  With one true-input trial and three copies of the other output, the three-quarter tests agree exactly at matching output bits. If every input is true, agreement holds at any threshold.

- [`InferenceReliability.all_true`](../PhilLib/Epistemology/InferentialReliability.lean#L43) · [Equivalent](Graph.html#PhilLib.InferenceReliability.all_true)
- [`InferenceReliability.pooled`](../PhilLib/Epistemology/InferentialReliability.lean#L60)
- [`InferenceReliability.independent`](../PhilLib/Epistemology/InferentialReliability.lean#L80) · [Independent](Graph.html#PhilLib.InferenceReliability.independent)
- [`InferenceReliability.supported_strict`](../PhilLib/Epistemology/InferentialReliability.lean#L91) · [Strict](Graph.html#PhilLib.InferenceReliability.supported_strict)

- [Test · In the four-trial calibration class the tests agree precisely at matching output bits.](../PhilLibTest/CounterBeing.lean#L421)

Compare with [Internal duplicates and reliability](Countermodels.md#counter-demon)

<a id="counter-method-switch"></a>

### A new method at the nearest counterexample

**Library construction** · [Argument](Concepts.md#case-method-switch) · [Area](#area-being)

**Claim at issue**  Can tracking without a method restriction replace tracking among worlds where the subject continues to use the actual method?

**Searchable transcript**  Robert Nozick (1981), [Philosophical Explanations](https://www.andrew.cmu.edu/user/kk3n/epistclass/nozick.pdf), The Analysis of Knowledge, Ways and Methods, conditions (1)–(4), the grandmother and the second situation. Nozick evaluates counterfactual tracking relative to a method and discusses the difficulty of identifying that method across situations. The two ordered error candidates are a library test. [Record](Bibliography.md#nozick-1981)

**Competing reading**  A fixed-radius safety test filters beliefs inside a neighborhood. Removing worlds from that test need not shift a selected counterexample as it can in tracking.

**Transfer**  Retaining all method uses recovers ordinary tracking. A changed method at the nearest false world can move the test to a different report. Preserve both the ranking and relevant reports to transport the zoo contrast.

**Assumptions and limits**  In the switch family, the verdicts agree exactly when the two test outcomes agree. The general account leaves method identity as a predicate and omits competing simultaneous methods.

- [`MethodTracking.constant_iff`](../PhilLib/Epistemology/MethodTracking.lean#L46) · [Equivalent](Graph.html#PhilLib.MethodTracking.constant_iff)
- [`MethodTracking.independent`](../PhilLib/Epistemology/MethodTracking.lean#L119) · [Independent](Graph.html#PhilLib.MethodTracking.independent)
- [`MethodTracking.safeguard`](../PhilLib/Epistemology/MethodTracking.lean#L57) · [Implies](Graph.html#PhilLib.MethodTracking.safeguard)
- [`MethodTracking.safety_strict`](../PhilLib/Epistemology/MethodTracking.lean#L128) · [Strict](Graph.html#PhilLib.MethodTracking.safety_strict)

- [Test · In the switching family excluding the nearest counterexample changes tracking exactly on a report mismatch.](../PhilLibTest/CounterBeing.lean#L433)

Compare with [The zebra and the disguised mule](Countermodels.md#counter-zoo) · [Success through competence and nearby risk](Countermodels.md#counter-apt)

<a id="counter-absent-bearer"></a>

### A bearer that disappears without changing identity

**Library construction** · [Argument](Concepts.md#case-absent-bearer) · [Area](#area-being)

**Claim at issue**  Does sameness of bearer wherever designation succeeds guarantee agreement of narrow and wide scope?

**Passage**  Saul A. Kripke (1980), [Naming and Necessity (lectures I and II)](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf), Naming and Necessity, Lecture I, pp. 48–49, rigidity and possible nonexistence of Nixon. Kripke separates rigidity from necessary existence. PhilLib compares two readings of predication under partial designation. The choice to encode absence by failure of designation is an extra step. [Record](Bibliography.md#kripke-1980)

**Competing reading**  Guard both tests by designation, require a local bearer, or retain an actual object as semantic value even where it does not exist. These policies treat absence differently.

**Transfer**  Transport across a variable-domain inventory only after fixing a link between occurrence and designation. A total bearer map removes the partiality witness even if occurrence still varies.

**Assumptions and limits**  One accessible missing bearer defeats required predication even for a predicate true of everything. Stable identity suffices for the jointly guarded comparison under the full predicate vocabulary.

- [`Language.PartialDesignation.guarded_iff`](../PhilLib/Language/PartialDesignation.lean#L41) · [Equivalent](Graph.html#PhilLib.Language.PartialDesignation.guarded_iff)
- [`Language.PartialDesignation.required_iff`](../PhilLib/Language/PartialDesignation.lean#L59) · [Equivalent](Graph.html#PhilLib.Language.PartialDesignation.required_iff)
- [`Language.PartialDesignation.disappearance`](../PhilLib/Language/PartialDesignation.lean#L83) · [Strict](Graph.html#PhilLib.Language.PartialDesignation.disappearance)

- [Test · Even a universally satisfied predicate can fail the existence-demanding reading at one missing bearer.](../PhilLibTest/CounterBeing.lean#L444)

Compare with [Local and unrestricted modal quantifiers](Countermodels.md#counter-inventory) · [Socrates and his singleton](Countermodels.md#counter-singleton)

<a id="counter-reporting-route"></a>

### Earlier sources and shared grounds

**Reconstruction** · [Argument](Concepts.md#case-reporting-route) · [Area](#area-being)

**Claim at issue**  Does the presence of an upstream knower force the immediate speaker to know or guarantee that the source is prior?

**Passage**  J. Adam Carter and Philip Nickel (2014), [On Testimony and Transmission](https://pure.tue.nl/ws/portalfiles/portal/45864091/CarterTestimony2014.pdf), §2, manuscript PDF p. 4, Faulkner’s suggestion and TEP-N*. Carter and Nickel distinguish a knower somewhere along a chain from an original source with non-testimonial knowledge. Reachability in the graph captures only the former. [Record](Bibliography.md#carter-nickel-2014)

**Competing reading**  A relay may pass on another person’s information. Requiring a prior source rules out circular witnesses. Requiring non-testimonial acquisition would go further.

**Transfer**  The immediate-source counterexample needs a relay. Acyclicity promotes an upstream source to a prior one without identifying the grounds used. Shared identifiers alone do not establish causal transmission.

**Assumptions and limits**  Without relays the immediate and upstream tests coincide. In an acyclic network the upstream and prior tests coincide. These are sufficient structural guarantees, without a claim that every unrelated cycle matters.

- [`Testimony.upstream_strict`](../PhilLib/Epistemology/Transmission.lean#L92) · [Strict](Graph.html#PhilLib.Testimony.upstream_strict)
- [`Testimony.single_iff`](../PhilLib/Epistemology/Transmission.lean#L79) · [Equivalent](Graph.html#PhilLib.Testimony.single_iff)
- [`Testimony.acyclic_iff`](../PhilLib/Epistemology/Transmission.lean#L38) · [Equivalent](Graph.html#PhilLib.Testimony.acyclic_iff)
- [`Testimony.prior_strict`](../PhilLib/Epistemology/Transmission.lean#L59) · [Strict](Graph.html#PhilLib.Testimony.prior_strict)

- [Test · Without relays or cycles the immediate and prior source tests coincide.](../PhilLibTest/CounterBeing.lean#L457)

Compare with [Testimony and the generation of knowledge](Countermodels.md#counter-teacher) · [A flawed report and a common-cause prediction](Countermodels.md#counter-causal-chain)

<a id="counter-factual-ignorance"></a>

### An unobserved fact known in the observed copy

**Library construction** · [Argument](Concepts.md#case-factual-ignorance) · [Area](#area-being)

**Claim at issue**  Can every admitted truth be learnable while some admitted truth is unknown, even for S5 knowledge?

**Passage**  Neil Tennant (2001), [Is Every Truth Knowable? Reply to Williamson](https://bpb-us-w2.wpmucdn.com/u.osu.edu/dist/a/4597/files/2014/07/tennant_ratio2001-1w66fnw.pdf), PDF p. 2, unrestricted and Cartesian knowability, including the consistency criterion. Tennant’s restriction appeals to consistency of knowing the proposition. PhilLib instead uses a factual vocabulary whose truth ignores an observation coordinate. The four-state construction is a different test of restricted knowability. [Record](Bibliography.md#tennant-2001)

**Competing reading**  Allowing the relevant Moore propositions restores the collapse. A logical consistency test would require a separate account of admissibility.

**Transfer**  Maintain an observed copy for each fact and an unobserved situation with an epistemic rival. Universal possibility connects the copies, independently of S5 epistemic access. Identifying the two relations can invalidate this construction.

**Assumptions and limits**  At a particular unknown truth its Moore conjunction must be excluded from any learnable vocabulary under factivity and conjunction elimination. Closure under ordinary conjunction and negation can survive.

- [`RestrictedFitch.learnable`](../PhilLib/Logic/RestrictedFitch.lean#L78)
- [`RestrictedFitch.unknown`](../PhilLib/Logic/RestrictedFitch.lean#L86)
- [`RestrictedFitch.not_closed`](../PhilLib/Logic/RestrictedFitch.lean#L92)
- [`RestrictedFitch.restricted_strict`](../PhilLib/Logic/RestrictedFitch.lean#L99) · [Strict](Graph.html#PhilLib.RestrictedFitch.restricted_strict)

- [Test · A learnable vocabulary admitting an unknown truth must exclude that particular Moore conjunction.](../PhilLibTest/CounterBeing.lean#L467)

Compare with [Knowability and the Moore conjunction](Countermodels.md#counter-fitch) · [The self-defeating announcement](Countermodels.md#counter-announcement)

<a id="area-practice"></a>

## Action, value and related debates

- [The contrary-to-duty puzzle](#counter-chisholm)
- [The Repugnant Conclusion](#counter-addition)
- [The book profile and political rights](#counter-sen)
- [A majority cycle](#counter-condorcet)
- [A realized mental property distinct from its physical realizer](#counter-mental-kinds)
- [A latch implemented by two distinct substrates](#counter-latch)
- [Physical closure, mental sufficiency and exclusion](#counter-exclusion-causes)
- [A regress of contingent existents and a simultaneous two-root network](#counter-contingent-chain)
- [An individual rival that beats design while the mixture loses](#counter-pooled-rivals)
- [Four removable premises and an evidential challenge](#counter-permission-and-evidence)
- [A uniform code sacrificing the local optimum in one circumstance](#counter-uniform-code)
- [One extra life and disjoint maximizing sets](#counter-addition-menu)
- [Five units of burden on one person or three units on each of two](#counter-distributed-burdens)
- [A deceptive promise under general adoption and under a private welfare ranking](#counter-loan-in-need)
- [Reliable conduct and the unobserved motive of an opportunist](#counter-unseen-motives)
- [Operating a switch with a foreseen signal outside the plan](#counter-illuminating)
- [A foreseen harm and two kinds of mistake about causal mediation](#counter-mistaken-mediation)
- [A disturbing thought and an overlooked good reason](#counter-deviant-guidance)
- [Direct agent production with an earlier event as a contributing cause](#counter-joint-production)
- [The same final act on two branches and an idle controller](#counter-branch-readout)
- [Successful predication under one standard and failure under another](#counter-stance-dependent)
- [A normative antecedent with unchanged meaning under embedding](#counter-norm-embedding)
- [A normative update that settles a factual question](#counter-norm-correlation)
- [Common guarantees and independent personal decisions](#counter-liberty-schedule)
- [An unequal scheme that improves both positions](#counter-priority-gates)
- [Two paths to the same holding with different claims to entitlement](#counter-chain-of-title)
- [A sourced enactment with a grave defect](#counter-unjust-rule)
- [A broad purpose and a narrow attributed intent](#counter-contested-reading)
- [An archive with one first work and four later candidates](#counter-art-lineage)
- [Formally identical objects assigned to different critical categories](#counter-critical-category)
- [An unjust directive and a separate reason to prevent harm](#counter-collateral-reason)

<a id="counter-chisholm"></a>

### The contrary-to-duty puzzle

**Reconstruction** · [Argument](Concepts.md#case-chisholm) · [Area](#area-practice)

**Claim at issue**  Can one set of ideal successors support the primary duty, the duty to notify conditional on going, and silence after actual failure?

**Passage**  Christoph Benzmüller, Ali Farjami and Xavier Parent (2018), [A Dyadic Deontic Logic in HOL](https://www.mi.fu-berlin.de/inf/groups/ag-ki/publications/dyadic-deontic-logic/C71.pdf), §5, PDF p. 13 and Figure 2, PDF p. 17. The cited HOL treatment restates Chisholm’s neighbor puzzle. The ranked witness here is a separate selection semantics. [Record](Bibliography.md#ddl-hol)

**Quotation in a later work**  Roderick M. Chisholm (1963), [Contrary-to-Duty Imperatives and Deontic Logic](https://eprints.illc.uva.nl/id/document/2240#page=7), pp. 34–35 as quoted by Pietro Pasotti (2015), PDF p. 7. The helping conditional falls inside the obligation operator. Actual failure to help triggers an obligation to withhold notice. The original four statements were checked through this quotation. The remainder of the original article was unavailable. [Record](Bibliography.md#chisholm-1963)

**Competing reading**  Select the best outcomes separately for going and for staying. Both conditions have instances in the four-world witness.

**Transfer**  The monadic failure transports to any point with one ideal successor shared by the obligations. Replacing this by distinct condition-relative choices breaks the inference.

**Assumptions and limits**  Global seriality is stronger than needed. At a point with no successor, failure to go suffices for the four monadic formulas.

- [`Deontic.no_ideal`](../PhilLib/Ethics/Obligation.lean#L24)
- [`Deontic.Chisholm.dyadic_consistent`](../PhilLib/Ethics/Obligation.lean#L58)

- [Test · Monadic satisfaction is equivalent to an actual omission at a local dead end.](../PhilLibTest/CounterPractice.lean#L42)

Compare with [Normality alone does not yield reflexivity](Countermodels.md#counter-t) · [CK with success or weak centering](Countermodels.md#counter-ck)

<a id="counter-addition"></a>

### The Repugnant Conclusion

**Reconstruction** · [Argument](Concepts.md#case-addition) · [Area](#area-practice)

**Claim at issue**  Does maximizing total welfare preserve the ordering by living standard across uniformly populated outcomes?

**Passage**  Derek Parfit (1984), [Reasons and Persons](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf), Part IV, ch. 17, §131, pp. 387–388. Parfit contrasts very high quality of life with lives barely worth living in a much larger population. Level one is a numerical surrogate. [Record](Bibliography.md#parfit-1984)

**Competing reading**  Ranking by mean ignores the number of people at any fixed welfare level. A critical-level charge changes the contribution of adding a person.

**Transfer**  Transfer the reversal to a menu only if it contains both alternatives and the two welfare rules rank the alternatives as here. A pairwise win alone does not give a menu maximum.

**Assumptions and limits**  With n lives at high and m at one, total strictly favors the larger group precisely when n times high is less than m. At equality the total ranking ties.

- [`Population.uniform_reversal`](../PhilLib/Ethics/Population.lean#L142)
- [`Population.average_uniform`](../PhilLib/Ethics/Population.lean#L134)
- [`Population.critical_addition`](../PhilLib/Ethics/Population.lean#L84)

- [Test · At the exact break-even size the lower quality group cannot win on total.](../PhilLibTest/CounterPractice.lean#L55)

Compare with [One extra life and disjoint maximizing sets](Countermodels.md#counter-addition-menu)

<a id="counter-sen"></a>

### The book profile and political rights

**Published witness** · [Argument](Concepts.md#case-sen) · [Area](#area-practice)

**Claim at issue**  Can one strict social order respect those protected comparisons and unanimity on this profile?

**Searchable transcript**  Amartya Sen (1970), [The Impossibility of a Paretian Liberal](https://www.csc2.ncsu.edu/faculty/mpsingh/local/Social/f24/wrap/readings/Amartya-Sen-Paretian-liberal-1970.pdf), §III, p. 155, the book profile and choices over (x, z), (y, z) and (x, y). With x for Prude reading, y for Lewd reading and z for neither, the individual rankings are z above x above y and x above y above z. Personal authority yields z over x and y over z. Unanimity gives x over y. Cross-profile independence is a separate library test. [Record](Bibliography.md#sen-1970)

**Competing reading**  Changing the admitted profiles can restore a viable choice. Requiring independence across profiles also constrains how local completions fit together.

**Transfer**  The three required comparisons are exactly the majority edges of the Condorcet example. Edge inclusion transfers the obstruction without carrying the number of voters or the origin of authority.

**Assumptions and limits**  Each pair of commitments admits an order. Even without transitivity, preserving all three edges leaves no unbeaten option in the three-element menu.

- [`SocialChoice.Sen.same_constraints`](../PhilLib/Ethics/LiberalParadox.lean#L39) · [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.same_constraints)
- [`SocialChoice.Sen.liberal_paradox`](../PhilLib/Ethics/LiberalParadox.lean#L59) · [Trilemma](Graph.html#PhilLib.SocialChoice.Sen.liberal_paradox)
- [`SocialChoice.Sen.RightsScope.viable_feasibility`](../PhilLib/Ethics/RightsScope.lean#L241) · [Equivalent](Graph.html#PhilLib.SocialChoice.Sen.RightsScope.viable_feasibility)

- [Test · Any relation satisfying the three book demands leaves every candidate beaten.](../PhilLibTest/CounterPractice.lean#L67)

Compare with [A majority cycle](Countermodels.md#counter-condorcet) · [Common guarantees and independent personal decisions](Countermodels.md#counter-liberty-schedule)

<a id="counter-condorcet"></a>

### A majority cycle

**Published witness** · [Argument](Concepts.md#case-condorcet) · [Area](#area-practice)

**Claim at issue**  Do strict individual rankings guarantee a transitive majority ordering or a winner?

**Passage**  Kenneth J. Arrow (1950), [A Difficulty in the Concept of Social Welfare](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf), Opening voting paradox, pp. 328–329. Arrow illustrates the familiar majority cycle with three voters and three alternatives. The witness uses renamed alternatives. [Record](Bibliography.md#arrow-1950)

**Competing reading**  Agreement between two of the three voters on all pairs fixes their shared order as the majority relation.

**Transfer**  Any target relation containing the three victories inherits the cycle. The contradiction requires preservation of these victories plus transitivity and irreflexivity on their images.

**Assumptions and limits**  Completeness of the target is unnecessary. The failure of a winner on the whole menu additionally uses that there is no fourth unbeaten candidate.

- [`SocialChoice.Condorcet.cycle`](../PhilLib/Ethics/SocialChoice.lean#L145)
- [`SocialChoice.Condorcet.no_winner`](../PhilLib/Ethics/SocialChoice.lean#L158)
- [`SocialChoice.Condorcet.no_strict_extension`](../PhilLib/Ethics/SocialChoice.lean#L168)

- [Test · Preserving majority victories in any irreflexive transitive relation is impossible.](../PhilLibTest/CounterPractice.lean#L78)

Compare with [The book profile and political rights](Countermodels.md#counter-sen) · [Finding a decisive voter by splitting a coalition](Countermodels.md#counter-arrowsplit)

<a id="counter-mental-kinds"></a>

### A realized mental property distinct from its physical realizer

**Library construction** · [Argument](Concepts.md#case-mental-kinds) · [Area](#area-practice)

**Claim at issue**  Must a realized mental kind itself belong to the physical inventory?

**Searchable transcript**  Jaegwon Kim (1989), [The Myth of Nonreductive Materialism](https://www.sfu.ca/~jillmc/Kim1989.pdf), pp. 38–39, nomological sufficiency and the stronger species-specific biconditional laws. Kim distinguishes nomological sufficiency from a biconditional relative to a structure. The inventory tests extensional sufficiency among its subjects and separates kind identity from co-instantiation. [Record](Bibliography.md#kim-1989)

**Competing reading**  A token criterion requires material bearers only. An identity criterion requires each instantiated mental kind itself to be physical.

**Transfer**  Preserve physical profile inclusion and within-inventory sufficiency to transport a mental instance. Strong modal supervenience requires the same constraint across the relevant worlds.

**Assumptions and limits**  A single co-instantiated pair of differently classified kinds suffices to defeat identity. Mere materiality permits physical duplicates with different mental profiles.

- [`MindBody.identity_strict`](../PhilLib/Mind/Identity.lean#L111) · [Strict](Graph.html#PhilLib.MindBody.identity_strict)
- [`MindBody.coincident`](../PhilLib/Mind/Identity.lean#L105)
- [`MindBody.realized_strict`](../PhilLib/Mind/Identity.lean#L162) · [Strict](Graph.html#PhilLib.MindBody.realized_strict)

- [Test · One co-instantiation model preserves material bearers and defeats kind identity.](../PhilLibTest/CounterPractice.lean#L90)

Compare with [A latch implemented by two distinct substrates](Countermodels.md#counter-latch) · [Physical closure, mental sufficiency and exclusion](Countermodels.md#counter-exclusion-causes)

<a id="counter-latch"></a>

### A latch implemented by two distinct substrates

**Library construction** · [Argument](Concepts.md#case-latch) · [Area](#area-practice)

**Claim at issue**  Must every role-determined labeling distinguish distinct physical state types?

**Searchable transcript**  Hilary Putnam (1967), [The Nature of Mental States (originally Psychological Predicates)](https://web.stanford.edu/~paulsko/papers/PutnamNMS.pdf), Reprint §§II–III, pp. 75–77, automata, descriptions and the numbered hypothesis about pain. Putnam allows probabilistic machines and questions a common physical type across organisms. PhilLib uses a deterministic two-bit latch as a small implementation. [Record](Bibliography.md#putnam-1967)

**Competing reading**  Reading the substrate bit as mentally significant splits the fibers of the role. The output behavior alone leaves this interpretation open.

**Transfer**  An implementation that commutes with transitions and outputs preserves every finite trace for equal roles. This cannot by itself transport a verdict of understanding to the Chinese room.

**Assumptions and limits**  Two different states with a common role already rule out exact partition agreement for any role-determined label. Removing the substrate bit eliminates this witness.

- [`Machine.trace_role`](../PhilLib/Mind/Roles.lean#L34)
- [`Machine.latch_conflict`](../PhilLib/Mind/Roles.lean#L95) · [Conflict](Graph.html#PhilLib.Machine.latch_conflict)
- [`Machine.latch_strict`](../PhilLib/Mind/Roles.lean#L103) · [Strict](Graph.html#PhilLib.Machine.latch_strict)

- [Test · The substrate label can change with no change in the output on any finite sequence.](../PhilLibTest/CounterPractice.lean#L99)

Compare with [A realized mental property distinct from its physical realizer](Countermodels.md#counter-mental-kinds) · [The Chinese room](CaseFidelity.md#case-chinese-room) · [Physical closure, mental sufficiency and exclusion](Countermodels.md#counter-exclusion-causes)

<a id="counter-exclusion-causes"></a>

### Physical closure, mental sufficiency and exclusion

**Reconstruction** · [Argument](Concepts.md#case-exclusion-causes) · [Area](#area-practice)

**Claim at issue**  Can a distinct nonphysical mental cause be sufficient when a sufficient physical cause exists and distinct sufficient causes are excluded?

**Searchable transcript**  Jaegwon Kim (1989), [The Myth of Nonreductive Materialism](https://www.sfu.ca/~jillmc/Kim1989.pdf), pp. 43–45, time-indexed physical closure and the proposed overdetermination of limb movement. Kim considers competing sufficient causes of one physical outcome. PhilLib tests a particularly strict exclusion principle at a fixed grain of individuation. [Record](Bibliography.md#kim-1989)

**Competing reading**  One sufficient cause may bear both classifications. Alternatively allow joint contributions that are individually insufficient.

**Transfer**  The contradiction carries to a second episode only if sufficiency, physical status and distinctness are preserved for the competing causes. Shared machine roles cannot supply causal sufficiency.

**Assumptions and limits**  Only one physical witness and exclusion against the proposed mental cause are needed. Allowing distinct sufficient causes restores compatibility.

- [`Exclusion.exclusion_trilemma`](../PhilLib/Mind/Exclusion.lean#L53) · [Trilemma](Graph.html#PhilLib.Exclusion.exclusion_trilemma)
- [`Exclusion.efficacy_compatible`](../PhilLib/Mind/Exclusion.lean#L65) · [Compatible](Graph.html#PhilLib.Exclusion.efficacy_compatible)
- [`Exclusion.uniform_strict`](../PhilLib/Mind/Exclusion.lean#L99) · [Strict](Graph.html#PhilLib.Exclusion.uniform_strict)

- [Test · Exclusion only against the selected mental cause already suffices.](../PhilLibTest/CounterPractice.lean#L110)

Compare with [A realized mental property distinct from its physical realizer](Countermodels.md#counter-mental-kinds) · [A latch implemented by two distinct substrates](Countermodels.md#counter-latch) · [Direct agent production with an earlier event as a contributing cause](Countermodels.md#counter-joint-production)

<a id="counter-contingent-chain"></a>

### A regress of contingent existents and a simultaneous two-root network

**Library construction** · [Argument](Concepts.md#case-contingent-chain) · [Area](#area-practice)

**Claim at issue**  Does explaining each contingent item force a noncontingent terminus or a unique source?

**Passage**  Gottfried Wilhelm Leibniz (1714), [Monadology](https://philosophyfaculty.ucsd.edu/faculty/rutherford/Leibniz/translations/Monadology.pdf), Monadology §§32, 36–38, Robert Latta translation revised by Donald Rutherford. Leibniz asks for a sufficient reason even for the whole contingent series. PhilLib instead tests a local predecessor condition, with separate well-foundedness. [Record](Bibliography.md#leibniz-1714)

**Competing reading**  An endless chain meets the local condition. A simultaneous network admits roots without strict temporal priority.

**Transfer**  To carry a root explanation to a distant item one must compose links or assume transitivity. Pulling back a natural-number date that strictly decreases toward predecessors rules out regress. A defense chain in the regress case must be oriented toward the supported item before this test applies.

**Assumptions and limits**  One root plus the local principle already excludes universal contingency. Well-foundedness and nonemptiness ensure a root but leave uniqueness open.

- [`Cosmological.psr_iff`](../PhilLib/Religion/Cosmological.lean#L40) · [Equivalent](Graph.html#PhilLib.Cosmological.psr_iff)
- [`Cosmological.regress_trilemma`](../PhilLib/Religion/Cosmological.lean#L97) · [Trilemma](Graph.html#PhilLib.Cosmological.regress_trilemma)
- [`Cosmological.two_roots`](../PhilLib/Religion/Cosmological.lean#L108)

- [Test · One root suffices for this consequence of the local explanatory principle.](../PhilLibTest/CounterPractice.lean#L121)

Compare with [Stopping points, repetition and infinite defense](Countermodels.md#counter-regress)

<a id="counter-pooled-rivals"></a>

### An individual rival that beats design while the mixture loses

**Library construction** · [Argument](Concepts.md#case-pooled-rivals) · [Area](#area-practice)

**Claim at issue**  Does a likelihood advantage over the combined alternatives imply an advantage over each rival?

**Searchable transcript**  Elliott Sober (2004), [The Design Argument](https://www.ifac.univ-nantes.fr/IMG/pdf/Sober_The_Design_Argument.pdf), Chapter 6, pp. 118–120, (LP), the vertebrate eye example and likelihood versus probability. Sober contrasts likelihoods under hypotheses and separates this from posterior ranking. The two-rival pool and numerical counts are library choices. [Record](Bibliography.md#sober-2004)

**Competing reading**  Compare the strongest rival directly, or use a posterior threshold sensitive to prior mass.

**Transfer**  For a finite disjoint mixture with additive positive counts, beating each component transports to the pool. An aggregate result can conceal a stronger component.

**Assumptions and limits**  A single competitor leaves no gap. With two, varying the weight of the weaker one can change the aggregate verdict without changing either individual rate.

- [`Design.rivals_strict`](../PhilLib/Religion/Design.lean#L78) · [Strict](Graph.html#PhilLib.Design.rivals_strict)
- [`Design.mixtures`](../PhilLib/Religion/Design.lean#L44)
- [`Design.balanced_iff`](../PhilLib/Religion/Design.lean#L94)

- [Test · Both rival rates stay fixed while extra weight on the weaker one reverses the pool.](../PhilLibTest/CounterPractice.lean#L132)

Compare with [Four removable premises and an evidential challenge](Countermodels.md#counter-permission-and-evidence)

<a id="counter-permission-and-evidence"></a>

### Four removable premises and an evidential challenge

**Reconstruction** · [Argument](Concepts.md#case-permission-and-evidence) · [Area](#area-practice)

**Claim at issue**  Does the occurrence of suffering alone defeat the stipulated knowledge, power and goodness conditions?

**Passage**  William L. Rowe (1979), [The Problem of Evil and Some Varieties of Atheism](https://rintintin.colorado.edu/~vancecd/phil201/Rowe.pdf), Pp. 335–336, especially numbered premises 1–2 on p. 336. Rowe asks whether some intense suffering was preventable without losing a greater good or permitting equivalent or greater evil. PhilLib compresses these qualifications into a reason predicate. [Record](Bibliography.md#rowe-1979)

**Competing reading**  A sufficient reason can permit suffering. A separate evidential comparison asks whether suffering lowers support for the hypothesis.

**Transfer**  A logical conflict needs a known, preventable, unjustified occurrence. A likelihood decrease transports no contradiction without additional zero-support conditions.

**Assumptions and limits**  Knowledge and power are required only at the offending instance. The four-way deletion witnesses hold occurrence fixed and range over the stipulated clauses.

- [`Evil.minimal`](../PhilLib/Religion/Evil.lean#L107) · [MinimalConflict](Graph.html#PhilLib.Evil.minimal)
- [`Evil.obstacle`](../PhilLib/Religion/Evil.lean#L43) · [Implies](Graph.html#PhilLib.Evil.obstacle)
- [`Evil.majority_compatible`](../PhilLib/Religion/Evil.lean#L153) · [Compatible](Graph.html#PhilLib.Evil.majority_compatible)

- [Test · Only the knowledge and power concerning this very instance enter the objection.](../PhilLibTest/CounterPractice.lean#L148)

Compare with [An individual rival that beats design while the mixture loses](Countermodels.md#counter-pooled-rivals)

<a id="counter-uniform-code"></a>

### A uniform code sacrificing the local optimum in one circumstance

**Library construction** · [Argument](Concepts.md#case-uniform-code) · [Area](#area-practice)

**Claim at issue**  Must the optimal feasible code prescribe an act optimal for each situation on its own?

**Searchable transcript**  Brad Hooker and Guy Fletcher (2008), [Variable Versus Fixed-Rate Rule-Utilitarianism](https://philpapers.org/archive/HOOVVF.pdf), pp. 344–345, the 90 percent rule by group and the costs of internalization. Hooker and Fletcher vary acceptance rates in assessing codes. The two-context uniformity constraint is a distinct library simplification. [Record](Bibliography.md#hooker-fletcher-2008)

**Competing reading**  Independent replacement allows each recommendation to respond to local payoffs. Uniformity can instead make the gain elsewhere outweigh the local sacrifice.

**Transfer**  Additive scores permit transfer to the first situation if just the first recommendation of the winning code can be freely replaced. A coupled code space can block that step.

**Assumptions and limits**  Global closure under both replacements is stronger than required for a single local conclusion. Even one feasible improving replacement defeats optimality.

- [`Consequences.uniform_conflict`](../PhilLib/Ethics/Consequences.lean#L79) · [Conflict](Graph.html#PhilLib.Consequences.uniform_conflict)
- [`Consequences.separable`](../PhilLib/Ethics/Consequences.lean#L65) · [Equivalent](Graph.html#PhilLib.Consequences.separable)

- [Test · Replacing just the first prescription of the winning code yields local optimality.](../PhilLibTest/CounterPractice.lean#L158)

Compare with [One extra life and disjoint maximizing sets](Countermodels.md#counter-addition-menu) · [A deceptive promise under general adoption and under a private welfare ranking](Countermodels.md#counter-loan-in-need)

<a id="counter-addition-menu"></a>

### One extra life and disjoint maximizing sets

**Library construction** · [Argument](Concepts.md#case-addition-menu) · [Area](#area-practice)

**Claim at issue**  Does a total-welfare maximizing choice also maximize average welfare?

**Passage**  Derek Parfit (1984), [Reasons and Persons](https://eclass.uoa.gr/modules/document/file.php/PHS688/Metaphysics_Bibliography/Parfit%20Reasons%20and%20Persons.pdf), Chapter 17, §§130–131, pp. 386–388, uniform populations A and B. Parfit compares changes in size and living standards. PhilLib builds a binary choice from one added life with the old aggregate preserved. [Record](Bibliography.md#parfit-1984)

**Competing reading**  Fix population size and the ordering by average becomes the ordering by total. On a larger menu a third outcome may dominate both original options.

**Transfer**  From one positive addition below the earlier mean, total and average reverse their strict rankings. A two-act menu turns this reversal into incompatible maxima.

**Assumptions and limits**  At the mean the addition ties on average. Positive welfare by itself does not guarantee a reversal.

- [`Consequences.welfare_conflict`](../PhilLib/Ethics/Consequences.lean#L120) · [Conflict](Graph.html#PhilLib.Consequences.welfare_conflict)
- [`Consequences.fixed`](../PhilLib/Ethics/Consequences.lean#L108) · [Equivalent](Graph.html#PhilLib.Consequences.fixed)
- [`Consequences.total_iff`](../PhilLib/Ethics/Consequences.lean#L101) · [Equivalent](Graph.html#PhilLib.Consequences.total_iff)

- [Test · Both strict comparisons reverse exactly in the positive subaverage interval.](../PhilLibTest/CounterPractice.lean#L169)

Compare with [The Repugnant Conclusion](Countermodels.md#counter-addition) · [Five units of burden on one person or three units on each of two](Countermodels.md#counter-distributed-burdens)

<a id="counter-distributed-burdens"></a>

### Five units of burden on one person or three units on each of two

**Library construction** · [Argument](Concepts.md#case-distributed-burdens) · [Area](#area-practice)

**Claim at issue**  Does summing burdens select the same option as minimizing the largest individual burden?

**Passage**  T. M. Scanlon (1998), [What We Owe to Each Other](https://www.scribd.com/document/127602229/Scanlon-1998-What-We-Owe-to-Each-Other), Chapter 5, pp. 235–236, Jones in the transmitter room during the World Cup. Scanlon argues that increasing the audience does not warrant delaying rescue in this example, while allowing aggregation elsewhere. The peak rule idealizes this contrast with two numerical complaints per option. [Record](Bibliography.md#scanlon-1998)

**Competing reading**  A fixed reference value turns minimizing summed losses into maximizing welfare. Separate objections can favor spreading the burden.

**Transfer**  The peak comparison transfers to the matching condition when each proposal attains its maximum complaint. The welfare translation also requires a common bound to avoid truncated subtraction.

**Assumptions and limits**  A burden k concentrated on one person and two equal burdens m give this reversal precisely when m is below k and k below twice m.

- [`Complaints.reversal`](../PhilLib/Ethics/Complaints.lean#L47) · [Reversal](Graph.html#PhilLib.Complaints.reversal)
- [`Complaints.minimax`](../PhilLib/Ethics/Complaints.lean#L26) · [Equivalent](Graph.html#PhilLib.Complaints.minimax)
- [`Complaints.utility_conflict`](../PhilLib/Ethics/Complaints.lean#L105) · [Conflict](Graph.html#PhilLib.Complaints.utility_conflict)

- [Test · The burden reversal persists on an entire interval and fails at both endpoints.](../PhilLibTest/CounterPractice.lean#L180)

Compare with [One extra life and disjoint maximizing sets](Countermodels.md#counter-addition-menu) · [An unequal scheme that improves both positions](Countermodels.md#counter-priority-gates)

<a id="counter-loan-in-need"></a>

### A deceptive promise under general adoption and under a private welfare ranking

**Reconstruction** · [Argument](Concepts.md#case-loan-in-need) · [Area](#area-practice)

**Claim at issue**  Can the false promise remain effective as a general policy under its own triggering condition?

**Passage**  Immanuel Kant (1785), [Groundwork for the Metaphysic of Morals, chapter 2 (adapted by Jonathan Bennett)](https://www.earlymoderntexts.com/assets/pdfs/kant1785_chapter2.pdf), Groundwork II, Ak. 4:422, second example, Bennett adaptation PDF pp. 12–13. A deceptive promise depends on a practice of trust undermined by universal adoption. PhilLib adds an explicit rule that any nonadopter sustains trust. [Record](Bibliography.md#kant-1785)

**Competing reading**  A private score can reward deception. Changing the score changes the conflict with maximization while leaving universal viability intact.

**Transfer**  A model preserving the need predicate and existence of a nonadopter preserves the viability calculation. A trust threshold depending on how many comply requires a new test.

**Assumptions and limits**  With no needy person the universal test holds vacuously. One needy and one exempt person suffice for viability under the toy trust rule.

- [`UniversalLaw.trust_iff`](../PhilLib/Ethics/UniversalLaw.lean#L44) · [Equivalent](Graph.html#PhilLib.UniversalLaw.trust_iff)
- [`UniversalLaw.deception`](../PhilLib/Ethics/UniversalLaw.lean#L52)
- [`UniversalLaw.welfare_conflict`](../PhilLib/Ethics/UniversalLaw.lean#L61) · [Conflict](Graph.html#PhilLib.UniversalLaw.welfare_conflict)

- [Test · Holding one exempt person fixed restores viability even with a needy borrower.](../PhilLibTest/CounterPractice.lean#L192)

Compare with [A uniform code sacrificing the local optimum in one circumstance](Countermodels.md#counter-uniform-code)

<a id="counter-unseen-motives"></a>

### Reliable conduct and the unobserved motive of an opportunist

**Library construction** · [Argument](Concepts.md#case-unseen-motives) · [Area](#area-practice)

**Claim at issue**  Does observed conformity determine virtue when the motive is unobserved?

**Passage**  Aristotle, [Nicomachean Ethics, book II (translated by W. D. Ross)](https://classics.mit.edu/Aristotle/nicomachaen.2.ii.html), Nicomachean Ethics II.4, 1105a, Ross translation. Aristotle distinguishes doing the appropriate deed from acting with knowledge, choice for its own sake and stable character. The profiles represent stability by agreement throughout a chosen range. [Record](Bibliography.md#aristotle-en)

**Competing reading**  Two agents can perform identically even when one acts solely for gain. Motivation-rich observations provide a stronger test.

**Transfer**  Preserving the observable profile alone cannot carry a disposition verdict. A surjective sampling of circumstances with all three coordinates retained can do so.

**Assumptions and limits**  An unobserved circumstance can support a counterexample even if all observed actions are fully motivated. This requires freedom to vary responses there.

- [`Character.motive_strict`](../PhilLib/Ethics/Character.lean#L28) · [Strict](Graph.html#PhilLib.Character.motive_strict)
- [`Character.coverage`](../PhilLib/Ethics/Character.lean#L36) · [Equivalent](Graph.html#PhilLib.Character.coverage)
- [`Character.episode_independent`](../PhilLib/Ethics/Character.lean#L45) · [Independent](Graph.html#PhilLib.Character.episode_independent)

- [Test · Pulling back to observed circumstances transfers a disposition exactly for full coverage.](../PhilLibTest/CounterPractice.lean#L201)

Compare with [Operating a switch with a foreseen signal outside the plan](Countermodels.md#counter-illuminating) · [A disturbing thought and an overlooked good reason](Countermodels.md#counter-deviant-guidance)

<a id="counter-illuminating"></a>

### Operating a switch with a foreseen signal outside the plan

**Reconstruction** · [Argument](Concepts.md#case-illuminating) · [Area](#area-practice)

**Claim at issue**  Does intention under one description make all anticipated effects intentional?

**Passage**  Donald Davidson (2001), [Essays on Actions and Events, second edition, including Actions, Reasons, and Causes (1963) and Freedom to Act (1973)](https://math-wiki.com/images/f/f6/Donald_davidson.pdf), Actions, Reasons, and Causes, §I, reprint pp. 4–5, PDF pp. 7–8. Davidson’s agent unknowingly alerts a prowler while turning on a light. The library deliberately adds foresight of the signal. The adopted means and the end remain fixed. [Record](Bibliography.md#davidson-1963)

**Competing reading**  A prediction-based reading includes the signal. A plan-based reading starts from illumination and includes flipping as a means.

**Transfer**  Changing foresight alone preserves the closure of ends under adopted means. It changes which witness can separate foresight from intention.

**Assumptions and limits**  Restoring the unanticipated alert removes it from the foreseen set. The example then cannot use that alert to refute the sufficiency of foresight.

- [`Intention.aim_strict`](../PhilLib/Action/Intention.lean#L58) · [Strict](Graph.html#PhilLib.Intention.aim_strict)
- [`Intention.foresight_strict`](../PhilLib/Action/Intention.lean#L63) · [Strict](Graph.html#PhilLib.Intention.foresight_strict)
- [`Intention.closure`](../PhilLib/Action/Intention.lean#L32) · [Equivalent](Graph.html#PhilLib.Intention.closure)

- [Test · Restoring Davidson's unforeseen alert changes foresight without changing intentions.](../PhilLibTest/CounterPractice.lean#L218)

Compare with [A foreseen harm and two kinds of mistake about causal mediation](Countermodels.md#counter-mistaken-mediation) · [A disturbing thought and an overlooked good reason](Countermodels.md#counter-deviant-guidance)

<a id="counter-mistaken-mediation"></a>

### A foreseen harm and two kinds of mistake about causal mediation

**Library construction** · [Argument](Concepts.md#case-mistaken-mediation) · [Area](#area-practice)

**Claim at issue**  Does excluding intended harm already rule out actual production of the good through the harm?

**Passage**  Warren S. Quinn (1989), [Actions, Intentions, and Consequences: The Doctrine of Double Effect](https://pdf.stafforini.com/quinn-1989-actions-intentions-consequencesa.pdf), Pp. 343–344, especially the contrast between direct and indirect harmful agency. Quinn considers deliberate involvement of the victim. The library varies adoption of a harm and its actual causal mediation. Its predicate Direct denotes absence of mediation, a different classification from Quinn’s direct agency. [Record](Bibliography.md#quinn-1989)

**Competing reading**  A planning test can permit an unintended harmful intermediary. A causal test can disqualify it even when the plan is mistaken.

**Transfer**  The causal veto becomes redundant when all mediating harms are adopted means. A shared event description without this bridge cannot transfer the result.

**Assumptions and limits**  On the binary route model the four-clause verdict requires absence of adoption, absence of mediation and proportionality. Initial eligibility is fixed.

- [`DoubleEffect.independent`](../PhilLib/Ethics/DoubleEffect.lean#L57) · [Independent](Graph.html#PhilLib.DoubleEffect.independent)
- [`DoubleEffect.routes_side`](../PhilLib/Ethics/DoubleEffect.lean#L51)
- [`DoubleEffect.mediation_iff`](../PhilLib/Ethics/DoubleEffect.lean#L38) · [Equivalent](Graph.html#PhilLib.DoubleEffect.mediation_iff)

- [Test · The adopted route and actual mediation are separate vetoes in the two-route model.](../PhilLibTest/CounterPractice.lean#L235)

Compare with [Operating a switch with a foreseen signal outside the plan](Countermodels.md#counter-illuminating) · [A disturbing thought and an overlooked good reason](Countermodels.md#counter-deviant-guidance)

<a id="counter-deviant-guidance"></a>

### A disturbing thought and an overlooked good reason

**Reconstruction** · [Argument](Concepts.md#case-deviant-guidance) · [Area](#area-practice)

**Claim at issue**  Must a causally effective apparent reason guide the action?

**Passage**  Donald Davidson (2001), [Essays on Actions and Events, second edition, including Actions, Reasons, and Causes (1963) and Freedom to Act (1973)](https://math-wiki.com/images/f/f6/Donald_davidson.pdf), Freedom to Act, reprint pp. 78–79, climber example on PDF p. 43. The climber’s wish and belief unnerve him and thereby loosen his hold. The explicit guidance predicate represents the feature missing from this causal history. [Record](Bibliography.md#davidson-1963)

**Competing reading**  A motivating explanation requires guidance. A normative explanation also asks whether a consideration actually favors the act.

**Transfer**  Equating causal and motivating readings requires guidance on every taken, causally effective reason. Transporting to intended descriptions additionally requires covering ends and respecting adopted means.

**Assumptions and limits**  A single unguided influence blocks the equivalence. The overlooked normative reason is a separate library variation.

- [`Reasons.causal_strict`](../PhilLib/Action/Reasons.lean#L75) · [Strict](Graph.html#PhilLib.Reasons.causal_strict)
- [`Reasons.nondeviance`](../PhilLib/Action/Reasons.lean#L35) · [Equivalent](Graph.html#PhilLib.Reasons.nondeviance)
- [`Reasons.plan_iff`](../PhilLib/Action/Reasons.lean#L89) · [Equivalent](Graph.html#PhilLib.Reasons.plan_iff)

- [Test · A single deviant causal influence defeats the unrestricted equivalence.](../PhilLibTest/CounterPractice.lean#L246)

Compare with [Operating a switch with a foreseen signal outside the plan](Countermodels.md#counter-illuminating) · [Direct agent production with an earlier event as a contributing cause](Countermodels.md#counter-joint-production)

<a id="counter-joint-production"></a>

### Direct agent production with an earlier event as a contributing cause

**Library construction** · [Argument](Concepts.md#case-joint-production) · [Area](#area-practice)

**Claim at issue**  Can an agent and an earlier event directly contribute to the same target?

**Searchable transcript**  Roderick M. Chisholm (1964), [Human Freedom and the Self](https://iweb.langara.ca/rjohns/files/2016/10/chisholm_free_will.pdf), Human Freedom and the Self, the staff and stone, the brain event and the distinction between immanent and transeunt causation. Chisholm traces the event sequence to an event caused by the agent alone. A target with two immediate producers in different categories tests the effect of relaxing that exclusion. [Record](Bibliography.md#chisholm-1964)

**Competing reading**  One may require only a historical agent source. A relay through an event can supply that weaker connection without direct agent production.

**Transfer**  The exclusion pattern carries from sufficient causes only when the relevant production edges themselves represent sufficient causes and the competing sources remain distinct.

**Assumptions and limits**  Prohibiting mixed immediate parents is enough. Full uniqueness within either producer category is unnecessary.

- [`Initiation.exclusion`](../PhilLib/Action/Initiation.lean#L73) · [Trilemma](Graph.html#PhilLib.Initiation.exclusion)
- [`Initiation.direct_strict`](../PhilLib/Action/Initiation.lean#L94) · [Strict](Graph.html#PhilLib.Initiation.direct_strict)
- [`Initiation.independent`](../PhilLib/Action/Initiation.lean#L63) · [Independent](Graph.html#PhilLib.Initiation.independent)

- [Test · Only exclusion across producer categories is needed to bar joint production.](../PhilLibTest/CounterPractice.lean#L256)

Compare with [Physical closure, mental sufficiency and exclusion](Countermodels.md#counter-exclusion-causes) · [A disturbing thought and an overlooked good reason](Countermodels.md#counter-deviant-guidance)

<a id="counter-branch-readout"></a>

### The same final act on two branches and an idle controller

**Library construction** · [Argument](Concepts.md#case-branch-readout) · [Area](#area-practice)

**Claim at issue**  Does inability to change the final action imply determinism of the entire continuation?

**Searchable transcript**  Harry G. Frankfurt (1969), [Alternate Possibilities and Moral Responsibility](https://www.finophd.eu/wp-content/uploads/2018/01/Frankfurt-Alternate_Possib_JP-1969.pdf), Frankfurt (1969), pp. 835–836, Jones and Black, including the actual course on p. 836. Black would intervene to secure the act. Jones acts on his own in the actual course. The library projects histories onto a final action and separately compares the richer futures. [Record](Bibliography.md#frankfurt-1969)

**Competing reading**  The controller may force agreement about the final action despite differences in inclination or intervention. A finer readout can expose those differences.

**Transfer**  The branch embedding preserves the action-based alternative exactly. Recovering determination of the future requires distinguishing different futures within each common past and law.

**Assumptions and limits**  Two branches and a constant action suffice for failure of the converse. Responsibility requires further attribution premises.

- [`Histories.controller`](../PhilLib/Action/Histories.lean#L73) · [Equivalent](Graph.html#PhilLib.Histories.controller)
- [`Histories.fine_iff`](../PhilLib/Action/Histories.lean#L50) · [Equivalent](Graph.html#PhilLib.Histories.fine_iff)
- [`Histories.deterministic_strict`](../PhilLib/Action/Histories.lean#L65) · [Strict](Graph.html#PhilLib.Histories.deterministic_strict)

- [Test · A standby policy erases the act contrast while retaining distinct future branches.](../PhilLibTest/CounterPractice.lean#L269)

Compare with [The standby intervener](CaseFidelity.md#case-frankfurt)

<a id="counter-stance-dependent"></a>

### Successful predication under one standard and failure under another

**Library construction** · [Argument](Concepts.md#case-stance-dependent) · [Area](#area-practice)

**Claim at issue**  Does one successful positive judgment under the actual standard guarantee stance independence?

**Passage**  J. L. Mackie (1977), [Ethics: Inventing Right and Wrong (chapter 1)](https://spot.colorado.edu/~heathwoo/readings/mackie.pdf), Ethics, ch. 1, on the claim to objectivity and the error theory, PDF p. 11. Mackie treats a claim to objective prescriptivity as part of ordinary moral meaning. The library isolates bivalent assessment, positive success and invariance as different predicates. [Record](Bibliography.md#mackie-1977)

**Competing reading**  A varying report may be cognitive and successful at one stance while having only false positive predications at another. A missing truth value calls for yet another treatment.

**Transfer**  A stance change that preserves the verdict function preserves success. Transferring error also requires the cognitive conditions. Invariance by itself cannot capture objective prescriptivity.

**Assumptions and limits**  Two stances and one predication suffice for this gap. With a single stance invariance is automatic.

- [`MoralClaims.robust_strict`](../PhilLib/Metaethics/Realism.lean#L101) · [Strict](Graph.html#PhilLib.MoralClaims.robust_strict)
- [`MoralClaims.invariant_iff`](../PhilLib/Metaethics/Realism.lean#L49) · [Equivalent](Graph.html#PhilLib.MoralClaims.invariant_iff)
- [`MoralClaims.error_iff`](../PhilLib/Metaethics/Realism.lean#L57) · [Equivalent](Graph.html#PhilLib.MoralClaims.error_iff)

- [Test · At fixed bivalence, switching stance can remove success while preserving cognition.](../PhilLibTest/CounterPractice.lean#L283)

Compare with [A normative antecedent with unchanged meaning under embedding](Countermodels.md#counter-norm-embedding) · [A normative update that settles a factual question](Countermodels.md#counter-norm-correlation)

<a id="counter-norm-embedding"></a>

### A normative antecedent with unchanged meaning under embedding

**Reconstruction** · [Argument](Concepts.md#case-norm-embedding) · [Area](#area-practice)

**Claim at issue**  Can a reading explain detachment while leaving the antecedent of the conditional unasserted?

**Passage**  P. T. Geach (1965), [Assertion](https://phil302ethicaltheory.weebly.com/uploads/1/2/8/7/12874574/geach_-_assertion.pdf), Pp. 463–464, the younger brother and the cat, PDF pp. 16–17. Geach asks how the evaluative predicate can recur in an assertion and in an unasserted antecedent. The library uses valuations pairing factual and normative coordinates. [Record](Bibliography.md#geach-1965)

**Competing reading**  Stable content supports detachment. Encoding absence of assertoric force by a false antecedent can destroy it.

**Transfer**  When arbitrary conclusions are available, detachment requires the standalone content to entail the embedded reading. Equality is sufficient but stronger than this one-direction test.

**Assumptions and limits**  An always true embedded reading permits detachment even when standalone content is stricter. This does not establish semantic adequacy for other embeddings.

- [`NormEmbedding.detach`](../PhilLib/Metaethics/Embedding.lean#L86) · [Implies](Graph.html#PhilLib.NormEmbedding.detach)
- [`NormEmbedding.shift_iff`](../PhilLib/Metaethics/Embedding.lean#L103) · [Equivalent](Graph.html#PhilLib.NormEmbedding.shift_iff)
- [`NormEmbedding.force_failure`](../PhilLib/Metaethics/Embedding.lean#L111) · [Separates](Graph.html#PhilLib.NormEmbedding.force_failure)

- [Test · Detachment can survive an antecedent that is strictly weaker than the standalone claim.](../PhilLibTest/CounterPractice.lean#L298)

Compare with [A normative update that settles a factual question](Countermodels.md#counter-norm-correlation) · [Successful predication under one standard and failure under another](Countermodels.md#counter-stance-dependent)

<a id="counter-norm-correlation"></a>

### A normative update that settles a factual question

**Library construction** · [Argument](Concepts.md#case-norm-correlation) · [Area](#area-practice)

**Claim at issue**  Must acceptance of a possible normative condition preserve the factual possibilities?

**Passage**  Allan Gibbard (2003), [Thinking How to Live (2003, electronic edition 2008)](https://www.zanotowane.pl/1130/4242/), Chapter 3, pp. 44–46 and 56–58, Holmes and combinations of facts and plans. Gibbard’s Holmes example excludes a combination of factual belief and practical decision. PhilLib replaces complete plans with Boolean standards. The correlated state in which a normative update settles a factual question and its projection test are local constructions. [Record](Bibliography.md#gibbard-2003)

**Competing reading**  If the state is a product, one admissible standard works for every factual profile. Correlation can make the update informative about a fact.

**Transfer**  Projection commutes with this restriction precisely when every live factual profile retains some compatible standard. Merely preserving the set of standards loses the correlations.

**Assumptions and limits**  One live factual profile whose entire fiber rejects the norm witnesses failure. Full product structure is sufficient and can be weakened to fiberwise survival.

- [`NormEmbedding.factual_iff`](../PhilLib/Metaethics/Embedding.lean#L125) · [Equivalent](Graph.html#PhilLib.NormEmbedding.factual_iff)
- [`NormEmbedding.rectangular`](../PhilLib/Metaethics/Embedding.lean#L133) · [Equivalent](Graph.html#PhilLib.NormEmbedding.rectangular)
- [`NormEmbedding.correlation`](../PhilLib/Metaethics/Embedding.lean#L142) · [Separates](Graph.html#PhilLib.NormEmbedding.correlation)

- [Test · One factual profile with only dissenting standards prevents factual preservation.](../PhilLibTest/CounterPractice.lean#L305)

Compare with [A normative antecedent with unchanged meaning under embedding](Countermodels.md#counter-norm-embedding) · [Conjunct order and a definite description](Countermodels.md#counter-filtering)

<a id="counter-liberty-schedule"></a>

### Common guarantees and independent personal decisions

**Library construction** · [Argument](Concepts.md#case-liberty-schedule) · [Area](#area-practice)

**Claim at issue**  Does identical treatment already guarantee an adequate schedule or control over a particular social comparison?

**Passage**  John Rawls (1985), [Justice as Fairness: Political not Metaphysical](https://johnjthrasher.com/wp-content/uploads/2013/11/Rawls_1985_Justice_as_fairness_political_not_metaphysical.pdf), Pp. 227–228, basic liberties and their priority. Rawls requires an adequate scheme of equal liberties compatible with a similar scheme for others. PhilLib represents the basic minimum by membership in a fixed set. [Record](Bibliography.md#rawls-1985)

**Competing reading**  An equally empty schedule fails the minimum. Decisiveness in the Sen profile is a separate relational commitment.

**Transfer**  One citizen’s coverage transfers to all under equality of schedules. Moving from a schedule to Sen’s voting conditions additionally requires a bridge to the protected comparisons.

**Assumptions and limits**  One required liberty and one citizen suffice for the deprivation example. With no required liberties equality suffices.

- [`Civic.equal_strict`](../PhilLib/Politics/Liberties.lean#L33) · [Strict](Graph.html#PhilLib.Civic.equal_strict)
- [`Civic.decisive_independent`](../PhilLib/Politics/Liberties.lean#L75) · [Independent](Graph.html#PhilLib.Civic.decisive_independent)
- [`Civic.both_rights_conflict`](../PhilLib/Politics/Liberties.lean#L85) · [Conflict](Graph.html#PhilLib.Civic.both_rights_conflict)

- [Test · At equal schedules, a guarantee at one citizen suffices for all citizens.](../PhilLibTest/CounterPractice.lean#L318)

Compare with [The book profile and political rights](Countermodels.md#counter-sen) · [An unequal scheme that improves both positions](Countermodels.md#counter-priority-gates)

<a id="counter-priority-gates"></a>

### An unequal scheme that improves both positions

**Library construction** · [Argument](Concepts.md#case-priority-gates) · [Area](#area-practice)

**Claim at issue**  Does selecting a scheme by the protected minimum force equal shares or maximize totals?

**Passage**  John Rawls (1985), [Justice as Fairness: Political not Metaphysical](https://johnjthrasher.com/wp-content/uploads/2013/11/Rawls_1985_Justice_as_fairness_political_not_metaphysical.pdf), Pp. 227–228, two principles and the priority of the first. The text gives a liberty guarantee and conditions concerning fair opportunity and the least advantaged. The numerical pair of goods and binary priority gates simplify this structure. [Record](Bibliography.md#rawls-1985)

**Competing reading**  An unequal scheme can improve both positions. Sum maximization can prefer another allocation. Changing the currency can also change equality judgments.

**Transfer**  The restricted maximum characterization needs a jointly eligible option. A peak-complaint rule would match floor maximization only after relating each complaint to a shortfall against a common reference.

**Assumptions and limits**  A singleton menu failing opportunity has a winner that is ineligible. Eligibility cannot be inferred from being unbeaten when no eligible option is feasible.

- [`Fairness.feasible_iff`](../PhilLib/Politics/Distribution.lean#L53) · [Equivalent](Graph.html#PhilLib.Fairness.feasible_iff)
- [`Fairness.equality_conflict`](../PhilLib/Politics/Distribution.lean#L87) · [Conflict](Graph.html#PhilLib.Fairness.equality_conflict)
- [`Fairness.total_reversal`](../PhilLib/Politics/Distribution.lean#L74) · [Reversal](Graph.html#PhilLib.Fairness.total_reversal)

- [Test · If the only feasible scheme lacks opportunity, the chosen scheme need not be eligible.](../PhilLibTest/CounterPractice.lean#L331)

Compare with [Common guarantees and independent personal decisions](Countermodels.md#counter-liberty-schedule) · [Five units of burden on one person or three units on each of two](Countermodels.md#counter-distributed-burdens)

<a id="counter-chain-of-title"></a>

### Two paths to the same holding with different claims to entitlement

**Library construction** · [Argument](Concepts.md#case-chain-of-title) · [Area](#area-practice)

**Claim at issue**  Can two histories ending with the same holder always be assigned the same title status?

**Passage**  Robert Nozick (1974), [Anarchy, State, and Utopia (excerpts on entitlement)](https://www.philosophyandlaw.org/Philosophers/Nozick/NozickExcerptFromAnarchyStateAndUtopia.pdf), Ch. 7, §I, p. 151, clauses 1–3, and the ensuing discussion of past injustice. Nozick requires a just acquisition and authorized transfers from entitled holders in the justice-preserving history. The library models one holding and omits rectification. [Record](Bibliography.md#nozick-1974)

**Competing reading**  A final-state test or a check of local permissions overlooks a defective origin. A rectification rule could create an independent basis for a later claim.

**Transfer**  Preserving only the recipient erases the counterexample. To carry the positive judgment, retain legitimacy of origin, continuity of grantors and authorization of each transaction. Like the art archive this needs a starting point, but a later transfer must track the actual grantor at every step.

**Assumptions and limits**  Even an arbitrary sequence of licensed steps cannot cure a false origin under the inductive rules. This conclusion relies on the absence of independent title creation.

- [`Title.path_iff`](../PhilLib/Politics/Entitlement.lean#L55) · [Equivalent](Graph.html#PhilLib.Title.path_iff)
- [`Title.no_cure`](../PhilLib/Politics/Entitlement.lean#L112) · [Implies](Graph.html#PhilLib.Title.no_cure)
- [`Title.endpoint_conflict`](../PhilLib/Politics/Entitlement.lean#L120) · [Conflict](Graph.html#PhilLib.Title.endpoint_conflict)

- [Test · With arbitrary transfers but no rectification, an invalid origin still defeats title.](../PhilLibTest/CounterPractice.lean#L347)

Compare with [An archive with one first work and four later candidates](Countermodels.md#counter-art-lineage)

<a id="counter-unjust-rule"></a>

### A sourced enactment with a grave defect

**Reconstruction** · [Argument](Concepts.md#case-unjust-rule) · [Area](#area-practice)

**Claim at issue**  Does a grave defect automatically remove a sourced enactment from the recognized system?

**Passage**  H. L. A. Hart (1958), [Positivism and the Separation of Law and Morals](https://legal-wires.com/content/files/2024/11/Hart.pdf), Part I, PDF p. 8, constitutional restraints and explicit legal provisions. Hart allows moral constraints to acquire legal effect through legal provisions. The model distinguishes a recognition criterion from a separate moral authority filter. [Record](Bibliography.md#hart-1958)

**Competing reading**  A source test can retain membership while withholding presumptive authority. An incorporating convention can instead disqualify the rule at recognition.

**Transfer**  Filtering at the two stages agrees exactly when qualification coincides with absence of grave defect on sourced norms. Agreement elsewhere is unnecessary.

**Assumptions and limits**  A single sourced failure defeats extensional agreement with pedigree alone. Strict implication also requires at least one qualifying norm.

- [`Recognition.incorporation_iff`](../PhilLib/Law/Validity.lean#L30) · [Equivalent](Graph.html#PhilLib.Recognition.incorporation_iff)
- [`Recognition.pedigree_strict`](../PhilLib/Law/Validity.lean#L42) · [Strict](Graph.html#PhilLib.Recognition.pedigree_strict)
- [`Recognition.agreement_iff`](../PhilLib/Law/Validity.lean#L74) · [Equivalent](Graph.html#PhilLib.Recognition.agreement_iff)

- [Test · A gravity filter can preserve practical authority while changing legal membership.](../PhilLibTest/CounterPractice.lean#L356)

Compare with [An unjust directive and a separate reason to prevent harm](Countermodels.md#counter-collateral-reason) · [A broad purpose and a narrow attributed intent](Countermodels.md#counter-contested-reading)

<a id="counter-contested-reading"></a>

### A broad purpose and a narrow attributed intent

**Library construction** · [Argument](Concepts.md#case-contested-reading) · [Area](#area-practice)

**Claim at issue**  When may two methods give opposite determinate answers to the same issue?

**Passage**  New York Court of Appeals (1889), [Riggs v. Palmer, 115 N.Y. 506](https://www.nycourts.gov/reporter/archives/riggs_palmer.htm), Riggs v. Palmer, 115 N.Y. 506, Earl at 509–511 and Gray dissenting at 516–520. The majority appeals to purpose and legislative intention against literal allowance of inheritance by the killer. Gray objects to judicial interference. The disjoint purpose and intent sets in Lean are a constructed variation. [Record](Bibliography.md#appeals-1889)

**Competing reading**  One may narrow textual possibilities by purpose, or use a different attributed-intent constraint. A shared candidate blocks opposite secure conclusions.

**Transfer**  A map preserving a common admissible reading into both target supports carries the obstruction. Disjoint supports yield a separating issue only when that issue is expressible.

**Assumptions and limits**  Nonempty supports prevent vacuous security. Disjointness is necessary for opposed answers on one issue but does not by itself fix that issue’s content.

- [`Statute.overlap_iff`](../PhilLib/Law/Interpretation.lean#L65) · [Equivalent](Graph.html#PhilLib.Statute.overlap_iff)
- [`Statute.purpose_intent`](../PhilLib/Law/Interpretation.lean#L79) · [Independent](Graph.html#PhilLib.Statute.purpose_intent)
- [`Statute.scope_iff`](../PhilLib/Law/Interpretation.lean#L23) · [Equivalent](Graph.html#PhilLib.Statute.scope_iff)

- [Test · A shared reading alone blocks opposite secure answers on this one issue.](../PhilLibTest/CounterPractice.lean#L373)

Compare with [A sourced enactment with a grave defect](Countermodels.md#counter-unjust-rule)

<a id="counter-art-lineage"></a>

### An archive with one first work and four later candidates

**Library construction** · [Argument](Concepts.md#case-art-lineage) · [Area](#area-practice)

**Claim at issue**  Does tracing a historical link force institutional conferral, or conversely?

**Searchable transcript**  Jerrold Levinson (1979), [Defining Art Historically](https://is.muni.cz/el/phil/podzim2020/DU2345/um/week_1_introduction_what_is_art/Levinson_Defining_Art_Historically.pdf), p. 236, definition (I), concerning appropriate proprietary right and intended regard. Levinson includes appropriate proprietary right and a sustained intention concerning historically correct ways of regarding art. PhilLib stipulates seeds and two flags for later candidates. It does not derive entitlement or intention from a historical connection. [Record](Bibliography.md#levinson-1979)

**Competing reading**  An institutional rule can recognize a candidate without the required historical intention. The historical rule can accept an intended continuation lacking status conferral.

**Transfer**  The historical recurrence determines a unique extension given strict chronology. Institutional membership matches it if the institutional verdict obeys the same seed and predecessor equation.

**Assumptions and limits**  For each later candidate equality of the two flags suffices and is necessary. Independence in this archive requires access to all four flag pairs.

- [`Art.independent`](../PhilLib/Aesthetics/Art.lean#L136) · [Independent](Graph.html#PhilLib.Art.independent)
- [`Art.agreement_iff`](../PhilLib/Aesthetics/Art.lean#L101) · [Equivalent](Graph.html#PhilLib.Art.agreement_iff)
- [`Art.conferred`](../PhilLib/Aesthetics/Art.lean#L119)
- [`Art.precedent`](../PhilLib/Aesthetics/Art.lean#L123)

- [Test · Every later candidate agrees across the two tests exactly when its two flags agree.](../PhilLibTest/CounterPractice.lean#L383)

Compare with [Formally identical objects assigned to different critical categories](Countermodels.md#counter-critical-category)

<a id="counter-critical-category"></a>

### Formally identical objects assigned to different critical categories

**Reconstruction** · [Argument](Concepts.md#case-critical-category) · [Area](#area-practice)

**Claim at issue**  Must equal form force equal assessment when classification can affect perception?

**Passage**  Kendall L. Walton (1970), [Categories of Art](https://kevinjpatton.com/teaching/phil_3230/readings/Kendall%20Walton%20-%20Categories%20of%20art.pdf), Categories of Art, §§II–III, Guernica and imagined guernicas, PDF p. 15. Walton varies the category under which a surface is perceived. The library permits different category inputs at fixed form and tests their capacity to sustain different verdicts. [Record](Bibliography.md#walton-1970)

**Competing reading**  A purely formal rule factors through form alone. A contextual rule can use both form and category but need not make every category difference aesthetically significant.

**Transfer**  If category is already determined by form, a contextual verdict factors through form. If categories vary independently, a separating verdict can simply report the category.

**Assumptions and limits**  A fixed-form disagreement requires different categories for a contextual rule. The converse for one specified verdict fails when that verdict is constant.

- [`Taste.formal_context`](../PhilLib/Aesthetics/Judgment.lean#L24) · [Implies](Graph.html#PhilLib.Taste.formal_context)
- [`Taste.category_iff`](../PhilLib/Aesthetics/Judgment.lean#L30) · [Equivalent](Graph.html#PhilLib.Taste.category_iff)
- [`Taste.contextual_strict`](../PhilLib/Aesthetics/Judgment.lean#L42) · [Strict](Graph.html#PhilLib.Taste.contextual_strict)

- [Test · A difference of contextual verdict at fixed form requires different categories.](../PhilLibTest/CounterPractice.lean#L395)

Compare with [An archive with one first work and four later candidates](Countermodels.md#counter-art-lineage)

<a id="counter-collateral-reason"></a>

### An unjust directive and a separate reason to prevent harm

**Reconstruction** · [Argument](Concepts.md#case-collateral-reason) · [Area](#area-practice)

**Claim at issue**  Does lack of authority of a directive remove every practical reason to comply?

**Passage**  Thomas Aquinas, [Summa Theologiae, I–II, question 96, article 4](https://www.newadvent.org/summa/2096.htm#article4), Summa Theologiae I–II, q. 96, a. 4, response and reply to objection 3. Aquinas distinguishes laws unjust relative to human good, where avoiding disturbance can matter, from provisions opposed to divine good. PhilLib abstracts a separate reason and a decisive prohibition. [Record](Bibliography.md#aquinas-law)

**Competing reading**  An independent conclusive demand can require the same act even if the directive lacks authority. A decisive prohibition can block either route.

**Transfer**  Transferring a defect verdict from recognition to action requires tracking collateral reasons and bars. Agreement about the enactment alone leaves the practical comparison open.

**Assumptions and limits**  With the grave defect fixed, both an independent demand and absence of a bar are required. With that demand fixed only the bar controls the verdict.

- [`Recognition.collateral_iff`](../PhilLib/Law/Validity.lean#L106) · [Equivalent](Graph.html#PhilLib.Recognition.collateral_iff)
- [`Recognition.practical_independent`](../PhilLib/Law/Validity.lean#L139) · [Independent](Graph.html#PhilLib.Recognition.practical_independent)
- [`Recognition.unjust_iff`](../PhilLib/Law/Validity.lean#L66) · [Equivalent](Graph.html#PhilLib.Recognition.unjust_iff)

- [Test · Barring a required act defeats both routes, even with a collateral demand.](../PhilLibTest/CounterPractice.lean#L363)

Compare with [A sourced enactment with a grave defect](Countermodels.md#counter-unjust-rule)

<a id="area-inquiry"></a>

## Inference, decision and mathematics

- [Agreement with a common prior](#counter-agreement)
- [Possible necessity and competing possibilities](#counter-ontological)
- [Observational agreement with different interventions](#counter-confounding)
- [The white shoe and the black raven](#counter-ravens)
- [Sure loss and weak sure loss](#counter-dutch)
- [Conditionalization, certainty and zero prior mass](#counter-updating)
- [One hidden answer and one unmeasured observable](#counter-hidden-question)
- [Retaining a hypothesis and auxiliaries after a failed prediction](#counter-failed-package)
- [Reversing a deduction between a flagpole and its shadow](#counter-pole-orientation)
- [A winning explanation with a false hidden prediction](#counter-abductive-choice)
- [A treatment observed globally but missing in a stratum](#counter-stratified-response)
- [Zero and one with no successor of one](#counter-singleton-domain)
- [The same numerical position in two presentations](#counter-arithmetic-transport)
- [Clashing signs under different production rules](#counter-signed-tokens)
- [De re knowledge under a causal condition](#counter-abstract-access)
- [A sure three versus an even chance of five](#counter-squaring)
- [Identifying state weights with benchmark bets](#counter-benchmark)
- [Common yellow payoff in the Ellsberg urn](#counter-ellsberg)
- [Finding a decisive voter by splitting a coalition](#counter-arrowsplit)
- [From individual incentives to a collective order](#counter-promotion-vote)
- [Two voters, two attainable alternatives and a veto](#counter-veto)
- [A hidden loop and a reversal of vertex labels](#counter-observable-network)
- [Direct irrelevance of the shoe and transferred confirmation](#counter-transferred-shoe)
- [A larger row and a change in the mechanism](#counter-unbalanced-newcomb)
- [Natural, controlled and total contrasts](#counter-mediated-response)
- [Conditional distributions under uncertain evidence](#counter-uncertain-answer)
- [Two worlds requiring opposite orders](#counter-uniform-order)

<a id="counter-agreement"></a>

### Agreement with a common prior

**Published witness** · [Argument](Concepts.md#case-agreement) · [Area](#area-inquiry)

**Claim at issue**  Does mutual knowledge of both posteriors under a shared prior force agreement?

**Passage**  Robert J. Aumann (1976), [Agreeing to Disagree](https://www.haverford.edu/sites/default/files/Aumann1976.pdf), p. 1237, example after the reachability characterization. At α in the uniform four-state example the partitions are {αβ, γδ} and {αβγ, δ}. The event αδ gives reports of one half and one third. PhilLib also has a six-state variant with different weights. [Record](Bibliography.md#aumann-1976)

**Competing reading**  Common knowledge forces agreement in this model. Changing the prior tests a different premise.

**Transfer**  Both models exhibit mutual knowledge with unequal reports. Keeping the posterior numbers themselves would exclude the second witness. A change of signals must preserve the posterior test on both actual cells.

**Assumptions and limits**  Two information moves α to γ to δ already reach a false report in the original.

- [`Agreement.Original.four_state`](../PhilLib/Epistemology/Agreement.lean#L326)
- [`Agreement.Original.not_common`](../PhilLib/Epistemology/Agreement.lean#L342)
- [`Agreement.Example.mutual_disagreement`](../PhilLib/Epistemology/Agreement.lean#L247)
- [`Agreement.Example.common_stronger`](../PhilLib/Epistemology/Agreement.lean#L261) · [Strict](Graph.html#PhilLib.Agreement.Example.common_stronger)

- [Test · One mutual step holds, but another step reaches the state that breaks the report.](../PhilLibTest/CounterInquiry.lean#L30)
- [Test · Keeping both verdicts requires no map identifying the two state spaces or report values.](../PhilLibTest/CounterInquiry.lean#L37)

Compare with [The self-defeating announcement](Countermodels.md#counter-announcement) · [Conditionalization, certainty and zero prior mass](Countermodels.md#counter-updating)

<a id="counter-ontological"></a>

### Possible necessity and competing possibilities

**Library construction** · [Argument](Concepts.md#case-ontological) · [Area](#area-inquiry)

**Claim at issue**  Does possible truth preclude possible falsity for a proposition that persists along accessibility?

**Passage**  Alvin Plantinga (1978), [The Nature of Necessity](https://discere.pusc.it/pluginfile.php/84744/mod_folder/content/0/Plantinga_Nature%20of%20Necessity.pdf), Chapter X, pp. 218–219, the second objection and arguments C and D, (49)–(54). Plantinga discusses near-maximality and no-maximality and challenges the inference from incompatible arguments to rejection of both. PhilLib uses a stable proposition and its negation, losing the structure of exemplification. [Record](Bibliography.md#plantinga-necessity-1978)

**Competing reading**  A reflexive transitive frame can admit both possibilities. Euclidean frames block the split.

**Transfer**  Retain two accessible points with opposite valuations and persistence of the positive valuation. Adding Euclidean edges may violate persistence.

**Assumptions and limits**  Local stability at accessible worlds suffices with Euclideanness. Seriality witnesses the possibilities separately. Neither condition establishes theological possibility.

- [`Ontological.premises_conflict`](../PhilLib/Religion/Ontological.lean#L144) · [Conflict](Graph.html#PhilLib.Ontological.premises_conflict)
- [`Ontological.s4_both_premises`](../PhilLib/Religion/Ontological.lean#L158)
- [`Ontological.two_world_trilemma`](../PhilLib/Religion/Ontological.lean#L168) · [Trilemma](Graph.html#PhilLib.Ontological.two_world_trilemma)

- [Test · Local stability suffices for the incompatibility without any seriality requirement.](../PhilLibTest/CounterInquiry.lean#L48)

Compare with [Normality alone does not yield reflexivity](Countermodels.md#counter-t) · [Worldmates and accessibility](Countermodels.md#counter-worlds)

<a id="counter-confounding"></a>

### Observational agreement with different interventions

**Library construction** · [Argument](Concepts.md#case-confounding) · [Area](#area-inquiry)

**Claim at issue**  Can the observed treatment and response identify the forced response at treatment true?

**Passage**  Judea Pearl (2009), [Causal inference in statistics: An overview](https://www.cs.columbia.edu/~blei/fogm/2020F/readings/Pearl2009a.pdf), §3.2.1, Definition 2, pp. 108–109. Pearl asks whether models agreeing on observational distributions must agree on a causal quantity. Here the direct and common-cause equations agree on every labeled record, a stronger antecedent. [Record](Bibliography.md#pearl-2009)

**Competing reading**  If response depends on treatment alone, one observed user of the target value suffices. Stratification changes the coverage needed.

**Transfer**  Every common summary of equal records keeps them equal. To transport failure, retain a distinct answer for the two models. An averaging operation on targets needs its own check.

**Assumptions and limits**  A single off-policy response difference suffices for the pointwise target. Requiring the treatment always to equal the intervention removes that difference by consistency.

- [`Science.same_observations`](../PhilLib/Science/Intervention.lean#L36)
- [`Science.different_interventions`](../PhilLib/Science/Intervention.lean#L39)
- [`Science.not_identified`](../PhilLib/Science/Intervention.lean#L45)
- [`Science.identified`](../PhilLib/Science/Intervention.lean#L62)

- [Test · Every coarsening of the observed table retains the direct versus common-cause obstruction.](../PhilLibTest/CounterInquiry.lean#L59)

Compare with [A treatment observed globally but missing in a stratum](Countermodels.md#counter-stratified-response) · [Reversing a deduction between a flagpole and its shadow](Countermodels.md#counter-pole-orientation) · [Natural, controlled and total contrasts](Countermodels.md#counter-mediated-response) · [A larger row and a change in the mechanism](Countermodels.md#counter-unbalanced-newcomb)

<a id="counter-ravens"></a>

### The white shoe and the black raven

**Reconstruction** · [Argument](Concepts.md#case-ravens) · [Area](#area-inquiry)

**Claim at issue**  Can positive instances, presentation invariance and neutrality of every nonraven coexist?

**Passage**  Carl G. Hempel (1945), [Studies in the Logic of Confirmation (I)](https://fitelson.org/confirmation/hempel_studies_1.pdf), Part I, §5, p. 14, S₁–S₃, objects c and d. Hempel transfers confirmation from the contrapositive for a nonblack nonraven. He uses a further reformulation for the black nonraven. The white shoe names a witness of the first kind. [Record](Bibliography.md#hempel-1945)

**Competing reading**  Restrict invariance to contraposition alone, or compare relevance to a specified probabilistic background.

**Transfer**  Retain an observation outside both predicates to carry the contraposition conflict across domains. A black nonraven alone can still defeat full invariance while leaving the narrower rule intact.

**Assumptions and limits**  Existence of a double outsider is necessary and sufficient for the narrower trilemma. Conditional relevance in a population requires additional information about sampling.

- [`Ravens.contraposition_trilemma_iff`](../PhilLib/Science/Ravens.lean#L172) · [Equivalent](Graph.html#PhilLib.Ravens.contraposition_trilemma_iff)
- [`Ravens.white_shoe_conflict`](../PhilLib/Science/Ravens.lean#L221) · [Conflict](Graph.html#PhilLib.Ravens.white_shoe_conflict)
- [`Ravens.black_shoe_support`](../PhilLib/Science/Ravens.lean#L228)
- [`Ravens.Scope.selection_reversal`](../PhilLib/Science/RavenScope.lean#L325) · [Compatible](Graph.html#PhilLib.Ravens.Scope.selection_reversal)

- [Test · A black nonraven can defeat full invariance even when contraposition alone has no such witness.](../PhilLibTest/CounterInquiry.lean#L143)

Compare with [Direct irrelevance of the shoe and transferred confirmation](Countermodels.md#counter-transferred-shoe) · [Conditional distributions under uncertain evidence](Countermodels.md#counter-uncertain-answer)

<a id="counter-dutch"></a>

### Sure loss and weak sure loss

**Scope check** · [Argument](Concepts.md#case-dutch) · [Area](#area-inquiry)

**Claim at issue**  Can absence of a sure loss exclude losses that are weak everywhere and strict somewhere?

**Searchable transcript**  John G. Kemeny (1955), [Fair Bets and Inductive Probabilities](https://www.joelvelasco.net/teaching/3865/kemeny%2055%20-%20fair%20bets%20and%20inductive%20probability.pdf), pp. 264–265 and 269, condition (3′) and the fairness and strict fairness conclusions of Theorems 1–2. Kemeny distinguishes fairness and strict fairness. The library uses finite unconditional tickets and a common integral price scale. The concentrated prior is a library witness. [Record](Bibliography.md#kemeny-1955)

**Competing reading**  Ordinary coherence permits zero prices for some possible atoms. The stronger test requires positive prices for every atom.

**Transfer**  Retain the zero-price atom and the freedom to trade its ticket. Sharp updating on a positive event still assigns it zero. Removing that state changes the sure-loss test.

**Assumptions and limits**  On an inhabited finite list with all singleton tickets available, regularity is the extra condition under coherence. The claim does not address restricted betting menus.

- [`Credence.dutch_iff`](../PhilLib/Epistemology/DutchBook.lean#L159) · [Equivalent](Graph.html#PhilLib.Credence.dutch_iff)
- [`Credence.weak_iff`](../PhilLib/Epistemology/DutchBook.lean#L171) · [Equivalent](Graph.html#PhilLib.Credence.weak_iff)
- [`Credence.weak_strict`](../PhilLib/Epistemology/DutchBook.lean#L193) · [Strict](Graph.html#PhilLib.Credence.weak_strict)

- [Test · A coherent prior with a zero-price atom remains vulnerable to weak loss after sharp updating.](../PhilLibTest/CounterInquiry.lean#L167)

Compare with [Conditionalization, certainty and zero prior mass](Countermodels.md#counter-updating) · [Conditional distributions under uncertain evidence](Countermodels.md#counter-uncertain-answer)

<a id="counter-updating"></a>

### Conditionalization, certainty and zero prior mass

**Library construction** · [Argument](Concepts.md#case-updating) · [Area](#area-inquiry)

**Claim at issue**  Does making the evidence certain suffice to determine the conditional posterior?

**Passage**  Richard Jeffrey (2004), [Subjective Probability: The Real Thing](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf), Chapter 3, §3.1, pp. 51–53, conditioning, certainty and invariance. Jeffrey uses invariance within the evidence and certainty of it. The library contrasts an equal conditional split with a concentrated posterior certain of the same news. [Record](Bibliography.md#jeffrey-2004)

**Competing reading**  Preserving the conditional proportions fixes the posterior. An uncertain report instead allows both answer cells to retain mass.

**Transfer**  To retain the counterexample, preserve at least two distinguishable points inside the evidence with room to reallocate mass. Collapsing the evidence to one atom can erase it.

**Assumptions and limits**  At zero prior price this update relation admits no posterior. Conditioning on a null event by some other rule falls outside that failure of existence.

- [`Credence.update_iff`](../PhilLib/Epistemology/Conditionalization.lean#L40) · [Equivalent](Graph.html#PhilLib.Credence.update_iff)
- [`Credence.update_strict`](../PhilLib/Epistemology/Conditionalization.lean#L198) · [Strict](Graph.html#PhilLib.Credence.update_strict)
- [`Credence.dogmatic_conflict`](../PhilLib/Epistemology/Conditionalization.lean#L210) · [Conflict](Graph.html#PhilLib.Credence.dogmatic_conflict)

- [Test · If the evidence cell is a null event then the update relation has no posterior at all.](../PhilLibTest/CounterInquiry.lean#L175)

Compare with [Conditional distributions under uncertain evidence](Countermodels.md#counter-uncertain-answer) · [Sure loss and weak sure loss](Countermodels.md#counter-dutch) · [Agreement with a common prior](Countermodels.md#counter-agreement)

<a id="counter-hidden-question"></a>

### One hidden answer and one unmeasured observable

**Library construction** · [Argument](Concepts.md#case-hidden-question) · [Area](#area-inquiry)

**Claim at issue**  Must a theory fitting the current data be empirically adequate or true?

**Passage**  Bas C. van Fraassen (1980), [The Scientific Image, chapter 3, To Save the Phenomena](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/vanfraassen-chap3.pdf), Ch. 3, §§2–3, pp. 44–46, Newton and Leibniz*. The two views can agree on the appearances while differing over absolute motion. The laboratory represents the gap with a hidden Boolean question and distinguishes an unmeasured observable. [Record](Bibliography.md#van-fraassen-1980)

**Competing reading**  Belief in adequacy permits suspension about hidden structure. A theorist requiring literal truth also fixes the unobservable answers.

**Transfer**  Keep the actual answers and the boundary between observed, observable and hidden questions. Moving to networks up to renaming changes agreement itself.

**Assumptions and limits**  With arbitrary Boolean theories, adequacy implies truth uniformly exactly when every question is observable. A restricted theory class may already determine a hidden answer.

- [`Science.Adequacy.recovery_iff`](../PhilLib/Science/Adequacy.lean#L63) · [Equivalent](Graph.html#PhilLib.Science.Adequacy.recovery_iff)
- [`Science.Adequacy.truth_strict`](../PhilLib/Science/Adequacy.lean#L88) · [Strict](Graph.html#PhilLib.Science.Adequacy.truth_strict)
- [`Science.Adequacy.data_strict`](../PhilLib/Science/Adequacy.lean#L96) · [Strict](Graph.html#PhilLib.Science.Adequacy.data_strict)
- [`Science.Adequacy.withholding`](../PhilLib/Science/Adequacy.lean#L120)

- [Test · Promoting every question to observable removes the false-but-adequate witness.](../PhilLibTest/CounterInquiry.lean#L105)

Compare with [A hidden loop and a reversal of vertex labels](Countermodels.md#counter-observable-network) · [A winning explanation with a false hidden prediction](Countermodels.md#counter-abductive-choice) · [An unobserved fact known in the observed copy](Countermodels.md#counter-factual-ignorance)

<a id="counter-failed-package"></a>

### Retaining a hypothesis and auxiliaries after a failed prediction

**Reconstruction** · [Argument](Concepts.md#case-failed-package) · [Area](#area-inquiry)

**Claim at issue**  Does a failed prediction refute the focal hypothesis by itself?

**Passage**  Karl Popper (1959), [The Logic of Scientific Discovery](https://philomatica.org/wp-content/uploads/2023/03/Popper1934.pdf), English ed., ch. I, §6, pp. 19–20. Popper contrasts verification and falsification of universals and discusses auxiliary adjustments. The library tests a specified deductive package with a designated failed prediction. [Record](Bibliography.md#popper-1959)

**Competing reading**  One may keep the hypothesis while withdrawing an auxiliary. A failed prediction can also coexist with an intact auxiliary and a false hypothesis.

**Transfer**  The two failures agree in observed verdict and disagree about the theory. Recording the truth of the auxiliary can distinguish those two cases.

**Assumptions and limits**  Truth of the auxiliaries actually needed for the derivation suffices. An essentiality witness at another point need not diagnose the actual fault.

- [`Falsification.disjunction`](../PhilLib/Science/Falsification.lean#L35) · [Implies](Graph.html#PhilLib.Falsification.disjunction)
- [`Falsification.isolate`](../PhilLib/Science/Falsification.lean#L46) · [Implies](Graph.html#PhilLib.Falsification.isolate)
- [`Falsification.test_trilemma`](../PhilLib/Science/Falsification.lean#L65) · [Trilemma](Graph.html#PhilLib.Falsification.test_trilemma)
- [`Falsification.essential_false`](../PhilLib/Science/Falsification.lean#L93)

- [Test · Observing only the failed prediction does not determine which part failed.](../PhilLibTest/CounterInquiry.lean#L130)

Compare with [Observational agreement with different interventions](Countermodels.md#counter-confounding) · [Reversing a deduction between a flagpole and its shadow](Countermodels.md#counter-pole-orientation)

<a id="counter-pole-orientation"></a>

### Reversing a deduction between a flagpole and its shadow

**Reconstruction** · [Argument](Concepts.md#case-pole-orientation) · [Area](#area-inquiry)

**Claim at issue**  Does a sound law-based deduction by itself orient explanation?

**Passage**  James Woodward (2022), [Flagpoles anyone? Causal and explanatory asymmetries](https://ojs.ehu.eus/index.php/THEORIA/article/download/21921/20158/87791), pp. 8–9, the flagpole and condition (M). At fixed angle, height and shadow permit opposite calculations. Woodward contrasts interventions in the two directions. PhilLib condenses the geometry into Boolean dependence. [Record](Bibliography.md#woodward-2022)

**Competing reading**  Demand manipulability in the proposed direction. Alternatively withhold lawhood, in which case even the deductive test can fail.

**Transfer**  Direct and common-cause models supply identical observations with different response verdicts. Their use as a pole model assumes fixed angle and a particular intervention interpretation.

**Assumptions and limits**  In this pair, granting lawhood makes the directed test coincide with a response difference. Dropping lawhood removes that guarantee. The reverse calculation alone establishes no reverse cause.

- [`Explanation.pole_iff`](../PhilLib/Science/Explanation.lean#L90)
- [`Explanation.direction_strict`](../PhilLib/Science/Explanation.lean#L98) · [Strict](Graph.html#PhilLib.Explanation.direction_strict)
- [`Explanation.records`](../PhilLib/Science/Explanation.lean#L117)
- [`Explanation.intervention_iff`](../PhilLib/Science/Explanation.lean#L132) · [Equivalent](Graph.html#PhilLib.Explanation.intervention_iff)

- [Test · The same observational pair defeats recovery of the direction of the pole explanation.](../PhilLibTest/CounterInquiry.lean#L65)

Compare with [Observational agreement with different interventions](Countermodels.md#counter-confounding) · [Retaining a hypothesis and auxiliaries after a failed prediction](Countermodels.md#counter-failed-package)

<a id="counter-abductive-choice"></a>

### A winning explanation with a false hidden prediction

**Library construction** · [Argument](Concepts.md#case-abductive-choice) · [Area](#area-inquiry)

**Claim at issue**  Does unique victory above an absolute merit floor guarantee truth?

**Passage**  Gilbert Harman (1965), [The Inference to the Best Explanation](https://www.fitelson.org/125/Harman_IBE.pdf), pp. 88–89, relative assessment of rival explanations. Harman considers rejecting competitors in favor of the best explanation. The two candidates here fit every observable but give contrary hidden answers. Their scores are supplied independently. [Record](Bibliography.md#harman-1965)

**Competing reading**  One may treat victory as defeasible warrant and require separate justification for the link between explanatory merit and truth.

**Transfer**  The lab witness can be reused whenever the candidate language distinguishes the hidden answer and the scoring rule can favor the wrong candidate. Additional data can remove that freedom.

**Assumptions and limits**  No natural-number threshold suffices on this unbounded scale. Assign the false candidate a score one higher than the threshold and the other zero.

- [`Abduction.both_fit`](../PhilLib/Science/Abduction.lean#L82)
- [`Abduction.contest_iff`](../PhilLib/Science/Abduction.lean#L90)
- [`Abduction.threshold_strict`](../PhilLib/Science/Abduction.lean#L100) · [Strict](Graph.html#PhilLib.Abduction.threshold_strict)
- [`Abduction.bad_winner`](../PhilLib/Science/Abduction.lean#L108) · [Separates](Graph.html#PhilLib.Abduction.bad_winner)

- [Test · No finite merit floor alone excludes the false candidate in the hidden-answer contest.](../PhilLibTest/CounterInquiry.lean#L113)

Compare with [One hidden answer and one unmeasured observable](Countermodels.md#counter-hidden-question) · [An individual rival that beats design while the mixture loses](Countermodels.md#counter-pooled-rivals)

<a id="counter-stratified-response"></a>

### A treatment observed globally but missing in a stratum

**Library construction** · [Argument](Concepts.md#case-stratified-response) · [Area](#area-inquiry)

**Claim at issue**  Is global presence of a treatment enough to determine all responses at that treatment?

**Passage**  Daniel Westreich and Stephen R. Cole (2010), [Invited Commentary: Positivity in Practice](https://www.researchgate.net/profile/Daniel-Westreich/publication/41413638_Invited_Commentary_Positivity_in_Practice/links/541f62100cf203f155c24e5a/Invited-Commentary-Positivity-in-Practice.pdf), pp. 674–676, positivity definition and Table 1, sections A and B, with the discussion of age grouping. Westreich and Cole require exposure variation within relevant strata. Grouping ages by decades restores observed support in Table 1 at the risk of residual confounding. The library asks about one treatment and deterministic responses constant within the chosen cells. [Record](Bibliography.md#westreich-cole-2010)

**Competing reading**  A homogeneous response surface can make global coverage sufficient. A stratified surface can vary at the missing cell alone.

**Transfer**  The hidden cell must remain distinct after relabeling strata. Preserving all observed records still leaves its Boolean response free. A singleton outcome collapses the distinction.

**Assumptions and limits**  With unrestricted Boolean surfaces the exact test is a representative for the target in each occupied stratum. This is a support condition, with no statistical estimation claim.

- [`Science.Graph.overlap_iff`](../PhilLib/Science/Graphs.lean#L101) · [Equivalent](Graph.html#PhilLib.Science.Graph.overlap_iff)
- [`Science.Graph.overlap_strict`](../PhilLib/Science/Graphs.lean#L119) · [Strict](Graph.html#PhilLib.Science.Graph.overlap_strict)
- [`Science.Graph.overlap_sufficient`](../PhilLib/Science/Graphs.lean#L89) · [Implies](Graph.html#PhilLib.Science.Graph.overlap_sufficient)

- [Test · The uncovered cell is fatal for Boolean outcomes but harmless for a singleton response.](../PhilLibTest/CounterInquiry.lean#L76)
- [Test · Coarsening the strata restores the support test but restricts responses to the coarser groups.](../PhilLibTest/CounterInquiry.lean#L84)

Compare with [Observational agreement with different interventions](Countermodels.md#counter-confounding) · [Natural, controlled and total contrasts](Countermodels.md#counter-mediated-response)

<a id="counter-singleton-domain"></a>

### Zero and one with no successor of one

**Library construction** · [Argument](Concepts.md#case-singleton-domain) · [Area](#area-inquiry)

**Claim at issue**  Does the deletion definition alone give a successor to every represented number?

**Passage**  Gottlob Frege (1884), [Die Grundlagen der Arithmetik](https://www.gutenberg.org/files/48312/48312-h/48312-h.htm), Grundlagen §§76–78, immediate succession and the qualification after (5). Frege defines succession by deleting an object and distinguishes uniqueness from existence. A singleton domain in PhilLib can realize zero and one but has no room to go further. [Record](Bibliography.md#frege-1884)

**Competing reading**  Frege’s further existence argument uses resources beyond this arbitrary fixed carrier. Adding a spare object permits extension.

**Transfer**  The obstruction survives when every representative exhausts the domain. Under domain enlargement, a transported representative may have an unused point.

**Assumptions and limits**  A single unused point in any representative is necessary and sufficient for a successor in this quotient model. Exhaustion by just one representative cannot establish failure.

- [`FregeStep.singleton_step`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L86)
- [`FregeStep.room_iff`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L96) · [Equivalent](Graph.html#PhilLib.FregeStep.room_iff)
- [`FregeStep.saturated`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L112)

- [Test · Any representative with an unused point prevents the stopping phenomenon.](../PhilLibTest/CounterInquiry.lean#L191)

Compare with [The same numerical position in two presentations](Countermodels.md#counter-arithmetic-transport) · [The diagonal objection to unrestricted extensions](Countermodels.md#counter-law-v)

<a id="counter-arithmetic-transport"></a>

### The same numerical position in two presentations

**Scope check** · [Argument](Concepts.md#case-arithmetic-transport) · [Area](#area-inquiry)

**Claim at issue**  Must corresponding numerical positions be identical objects?

**Passage**  Richard Dedekind (1888), [The Nature and Meaning of Numbers (English translation in Essays on the Theory of Numbers)](https://sgslogic.net/t20/courses/math140/dedekind-book.pdf), English translation, §§132–134, similarity of simply infinite systems. Dedekind constructs correspondence of positions by iteration from a base. Lean uses external natural indices and a full generation hypothesis. [Record](Bibliography.md#dedekind-1888)

**Competing reading**  Two tagged realizations can disagree on literal object identity. A structural comparison tests preservation of base and successor.

**Transfer**  Transport and its inverse carry every separating witness for predicates pulled along them. Predicates read independently on the two carriers require agreement on corresponding terms.

**Assumptions and limits**  Full generation is used for the inverse on every element. Agreement on all finite iterates alone leaves elements outside their range uncontrolled.

- [`Positions.terms`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L81)
- [`Positions.inverse`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L87)
- [`Positions.categorical`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L92) · [Equivalent](Graph.html#PhilLib.Positions.categorical)
- [`Positions.invariant_iff`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L112) · [Equivalent](Graph.html#PhilLib.Positions.invariant_iff)
- [`Positions.codes_strict`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L132) · [Strict](Graph.html#PhilLib.Positions.codes_strict)

- [Test · Every separating pair of numeral positions survives a change of presentation.](../PhilLibTest/CounterInquiry.lean#L198)

Compare with [Zero and one with no successor of one](Countermodels.md#counter-singleton-domain) · [Conservativity under vocabulary change](Countermodels.md#counter-merging)

<a id="counter-signed-tokens"></a>

### Clashing signs under different production rules

**Library construction** · [Argument](Concepts.md#case-signed-tokens) · [Area](#area-inquiry)

**Claim at issue**  Does syntactic consistency under one rule set guarantee satisfiability under a fixed semantics?

**Passage**  David Hilbert (1926), [On the Infinite](https://lawrencecpaulson.github.io/papers/on-the-infinite.pdf), English translation, p. 199, consistency test following the axiom groups. Hilbert asks whether a contradiction can end a derivation. The signed alphabet, copy rule and clash rule used here are a separate toy calculus. [Record](Bibliography.md#hilbert-1926)

**Competing reading**  Copying opposite signs produces no bottom token. Adding the clash rule can derive bottom from the same premises.

**Transfer**  Transport of derivations requires preserving the active rules. Even without changing the alphabet or the valuation clauses, deleting clash can destroy completeness for bottom.

**Assumptions and limits**  Copying plus clash already refutes the contradictory pair. Explosion concerns what follows from bottom and plays no role in this particular refutation.

- [`FormalGame.play_iff`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L87) · [Equivalent](Graph.html#PhilLib.FormalGame.play_iff)
- [`FormalGame.rules_strict`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L115) · [Strict](Graph.html#PhilLib.FormalGame.rules_strict)
- [`FormalGame.explosion_iff`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L28) · [Equivalent](Graph.html#PhilLib.FormalGame.explosion_iff)

- [Test · Copying both signs can be consistent as a game yet have no model under the same valuation clauses.](../PhilLibTest/CounterInquiry.lean#L207)

Compare with [Material detachment with a glut](Countermodels.md#counter-detach) · [Changing only the conclusion standard](Countermodels.md#counter-mixed-designation)

<a id="counter-abstract-access"></a>

### De re knowledge under a causal condition

**Reconstruction** · [Argument](Concepts.md#case-abstract-access) · [Area](#area-inquiry)

**Claim at issue**  Can an isolated abstract object be known under a direct-contact requirement?

**Searchable transcript**  Paul Benacerraf (1973), [Mathematical Truth](https://thatmarcusfamily.org/philosophy/Course_Websites/Readings/Benacerraf%20-%20Mathematical%20Truth.pdf), p. 671, causal condition on knowledge of sentence truth, immediately before the truffle example. Benacerraf requires an appropriate causal connection in knowing sentence truth. PhilLib strengthens the test to contact with an object known de re and places isolation in the model structure. [Record](Bibliography.md#benacerraf-1973)

**Competing reading**  A causal relation to proof inscriptions or to evidence could matter without causal contact with each abstract referent.

**Transfer**  The obstruction transfers only if the alternative knowledge relation still entails contact with the same isolated object. A change from object to sentence knowledge needs a bridge.

**Assumptions and limits**  One known isolated object suffices. Global independence from minds and universal abstractness do no work in this local contradiction.

- [`MathAccess.obstruction`](../PhilLib/PhilosophyOfMathematics/Access.lean#L73)
- [`MathAccess.access_trilemma`](../PhilLib/PhilosophyOfMathematics/Access.lean#L79) · [Trilemma](Graph.html#PhilLib.MathAccess.access_trilemma)
- [`MathAccess.contact_conflict`](../PhilLib/PhilosophyOfMathematics/Access.lean#L86) · [Conflict](Graph.html#PhilLib.MathAccess.contact_conflict)

- [Test · Only the known object's isolation and causal requirement are used in the clash.](../PhilLibTest/CounterInquiry.lean#L215)

Compare with [A flawed report and a common-cause prediction](Countermodels.md#counter-causal-chain) · [Zero and one with no successor of one](Countermodels.md#counter-singleton-domain)

<a id="counter-squaring"></a>

### A sure three versus an even chance of five

**Library construction** · [Argument](Concepts.md#case-squaring) · [Area](#area-inquiry)

**Claim at issue**  Does preserving the order of sure prizes preserve every lottery ranking?

**Passage**  F. J. Anscombe and Robert J. Aumann (1963), [A Definition of Subjective Probability](https://faculty.econ.ucsb.edu/~tedb/Courses/GraduateTheoryUCSB/anscombeaumann.pdf), §3, p. 201, roulette utility properties (i)–(iii). Anscombe and Aumann use a numerical expectation scale for lotteries. In PhilLib a sure three beats equal tickets for zero and five until prize utilities are squared. [Record](Bibliography.md#anscombe-1963)

**Competing reading**  A positive affine change respects the normalized averages. Squaring is increasing on the nonnegative prizes but changes their relative spacing.

**Transfer**  Positive integral affine changes of the squared scale retain this reversal. Applying a monotone function only to the final expected score preserves the old ranking.

**Assumptions and limits**  The two-ticket comparison suffices to defeat ordinal invariance. The affine theorem proves sufficiency on this scale and supplies no uniqueness theorem.

- [`Decision.certain_iff`](../PhilLib/Decision/Lottery.lean#L39) · [Equivalent](Graph.html#PhilLib.Decision.certain_iff)
- [`Decision.affine_iff`](../PhilLib/Decision/Lottery.lean#L82) · [Equivalent](Graph.html#PhilLib.Decision.affine_iff)
- [`Decision.square_reversal`](../PhilLib/Decision/Lottery.lean#L94) · [Reversal](Graph.html#PhilLib.Decision.square_reversal)

- [Test · A positive affine change of the squared scale preserves the original reversal.](../PhilLibTest/CounterInquiry.lean#L222)

Compare with [Identifying state weights with benchmark bets](Countermodels.md#counter-benchmark) · [Common yellow payoff in the Ellsberg urn](Countermodels.md#counter-ellsberg)

<a id="counter-benchmark"></a>

### Identifying state weights with benchmark bets

**Scope check** · [Argument](Concepts.md#case-benchmark) · [Area](#area-inquiry)

**Claim at issue**  What pins down the weights in a supplied additive score representation?

**Passage**  F. J. Anscombe and Robert J. Aumann (1963), [A Definition of Subjective Probability](https://faculty.econ.ucsb.edu/~tedb/Courses/GraduateTheoryUCSB/anscombeaumann.pdf), §§3–4, pp. 201–203, horse lotteries and unit vectors. The original connects preferences over kinds of lotteries to subjective weights. Here state scores and benchmark utilities are inputs, and one-state bets test their compatibility. [Record](Bibliography.md#anscombe-1963)

**Competing reading**  Ordinal preferences alone allow a change of units. A fixed cardinal score permits pointwise recovery using benchmark bets.

**Transfer**  Preserve the zero prize, the positive unit, the state enumeration and the ability to select one state at a time. Grouped bets may identify only totals on groups.

**Assumptions and limits**  Two representations of the same table on the fixed scale have identical weights. This does not recover cardinal scores from rankings alone.

- [`Decision.isolate`](../PhilLib/Decision/Subjective.lean#L59)
- [`Decision.pointwise`](../PhilLib/Decision/Subjective.lean#L84)
- [`Decision.unique_weights`](../PhilLib/Decision/Subjective.lean#L96)
- [`Decision.representation`](../PhilLib/Decision/Subjective.lean#L105) · [Equivalent](Graph.html#PhilLib.Decision.representation)

- [Test · Two successful representations of a fixed score table have the same weights.](../PhilLibTest/CounterInquiry.lean#L230)

Compare with [A sure three versus an even chance of five](Countermodels.md#counter-squaring) · [Common yellow payoff in the Ellsberg urn](Countermodels.md#counter-ellsberg)

<a id="counter-ellsberg"></a>

### Common yellow payoff in the Ellsberg urn

**Published witness** · [Argument](Concepts.md#case-ellsberg) · [Area](#area-inquiry)

**Claim at issue**  Can both strict preferences respect cancellation of a common consequence on yellow?

**Passage**  Daniel Ellsberg (1961), [Risk, Ambiguity, and the Savage Axioms](https://sites.socsci.uci.edu/~bskyrms/bio/readings/ellsberg.pdf), pp. 653–654, the ninety-ball urn and acts I–IV. Thirty balls are red. The black and yellow numbers sum to sixty. The observed pattern favors red over black, then black-or-yellow over red-or-yellow. Lower expectation is one reconstruction of these preferences. [Record](Bibliography.md#ellsberg-1961)

**Competing reading**  A precise prior satisfies cancellation. A set of compositions with worst-case evaluation can generate the reversal, without identifying the agent’s actual reasoning.

**Transfer**  The three-ticket endpoints and a ninety-ball family agree on this pair of choices exactly when admitted black counts fall on both sides of thirty. Other rankings need a fresh comparison.

**Assumptions and limits**  Counts 29 and 31 already suffice. A family confined to counts at most 30 fails. For the conflict only asymmetry on the second pair and the indicated cancellation instance are needed.

- [`Decision.Urn.pattern_iff`](../PhilLib/Decision/Ambiguity.lean#L196)
- [`Decision.Urn.bag_score`](../PhilLib/Decision/Ambiguity.lean#L184)
- [`Decision.Urn.ambiguity`](../PhilLib/Decision/Ambiguity.lean#L121)
- [`Decision.Urn.sure_conflict`](../PhilLib/Decision/Ambiguity.lean#L141) · [Conflict](Graph.html#PhilLib.Decision.Urn.sure_conflict)
- [`Decision.risk_iff`](../PhilLib/Decision/Ambiguity.lean#L41) · [Equivalent](Graph.html#PhilLib.Decision.risk_iff)

- [Test · Two adjacent departures from a balanced urn suffice, while a one-sided family fails.](../PhilLibTest/CounterInquiry.lean#L238)
- [Test · Failure of sure-thing cancellation uses only asymmetry at the two yellow-inclusive bets.](../PhilLibTest/CounterInquiry.lean#L250)

Compare with [Identifying state weights with benchmark bets](Countermodels.md#counter-benchmark) · [A sure three versus an even chance of five](Countermodels.md#counter-squaring)

<a id="counter-arrowsplit"></a>

### Finding a decisive voter by splitting a coalition

**Scope check** · [Argument](Concepts.md#case-arrowsplit) · [Area](#area-inquiry)

**Claim at issue**  Can every candidate for dictatorship fail to project the social ordering under the Arrow conditions?

**Passage**  Christian List and Ben Polak (2010), [Introduction to Judgment Aggregation](https://cowles.yale.edu/sites/default/files/2022-08/d1753.pdf), §3, Lemma 1 and Lemma 3, Table 3, PDF pp. 7–9, 13. List and Polak contract an almost decisive group. PhilLib splits a covering roll and permits social indifference before deriving projection on strict individual ballots. [Record](Bibliography.md#list-polak-2010)

**Competing reading**  One might restrict the profile domain or allow individual ties. Those changes affect the profiles and the last step from winning to exact projection.

**Transfer**  A failure of projection for each voter refutes the full package only on a domain supplying the split profiles and the spare alternative. Transferring to voting requires an induced social order.

**Assumptions and limits**  The finite roll supports contraction. The earlier spread step uses the spare alternative without that roll. The library does not assert that all infinite cases behave alike.

- [`SocialChoice.ArrowRule.divide`](../PhilLib/Social/Arrow.lean#L179)
- [`SocialChoice.ArrowRule.spread`](../PhilLib/Social/Arrow.lean#L165)
- [`SocialChoice.arrow`](../PhilLib/Social/Arrow.lean#L261) · [Equivalent](Graph.html#PhilLib.SocialChoice.arrow)
- [`SocialChoice.arrow_conflict`](../PhilLib/Social/Arrow.lean#L281) · [Conflict](Graph.html#PhilLib.SocialChoice.arrow_conflict)

- [Test · A single disagreement with each projection rules out the full Arrow package.](../PhilLibTest/CounterInquiry.lean#L260)

Compare with [From individual incentives to a collective order](Countermodels.md#counter-promotion-vote) · [A majority cycle](Countermodels.md#counter-condorcet) · [The book profile and political rights](Countermodels.md#counter-sen)

<a id="counter-promotion-vote"></a>

### From individual incentives to a collective order

**Scope check** · [Argument](Concepts.md#case-promotion-vote) · [Area](#area-inquiry)

**Claim at issue**  Does failure of top choice by one fixed voter imply a profitable misreport?

**Passage**  Allan Gibbard (1973), [Manipulation of Voting Schemes: A General Result](https://kylewoodward.com/blog-data/pdfs/references/gibbard-econometrica-1973A.pdf), §3, pp. 594–601, voting schemes, corollary and promoted pairs. The voting result counts attainable outcomes. The direct mechanism here uses strict reports and builds pairwise social rankings by promotion. [Record](Bibliography.md#gibbard-1973)

**Competing reading**  A binary veto is strategy-proof. Applying the unrestricted theorem to a large ballot menu can obscure that only two options ever win.

**Transfer**  Use the actual range and a background order extending reports from it. Under these conditions the induced ordering can enter the Arrow argument. No bare identification of choice functions with social orders suffices.

**Assumptions and limits**  The range comparison needs three distinct attainable alternatives and a finite roll. Failure of the range-top condition then suffices to refute strategy-proofness.

- [`SocialChoice.reduction`](../PhilLib/Social/Strategy.lean#L172)
- [`SocialChoice.gibbard`](../PhilLib/Social/Strategy.lean#L212) · [Equivalent](Graph.html#PhilLib.SocialChoice.gibbard)
- [`SocialChoice.range_iff`](../PhilLib/Social/Range.lean#L91) · [Equivalent](Graph.html#PhilLib.SocialChoice.range_iff)
- [`SocialChoice.arrow`](../PhilLib/Social/Arrow.lean#L261) · [Equivalent](Graph.html#PhilLib.SocialChoice.arrow)

- [Test · At three attainable outcomes every strategy-proof rule must select the top on its range.](../PhilLibTest/CounterInquiry.lean#L269)

Compare with [Finding a decisive voter by splitting a coalition](Countermodels.md#counter-arrowsplit) · [Two voters, two attainable alternatives and a veto](Countermodels.md#counter-veto)

<a id="counter-veto"></a>

### Two voters, two attainable alternatives and a veto

**Library construction** · [Argument](Concepts.md#case-veto) · [Area](#area-inquiry)

**Claim at issue**  Can a binary onto rule be strategy-proof without selecting one fixed voter’s top?

**Passage**  Allan Gibbard (1973), [Manipulation of Voting Schemes: A General Result](https://kylewoodward.com/blog-data/pdfs/references/gibbard-econometrica-1973A.pdf), pp. 594–595, outcome set and lower bound of three in the corollary. The published theorem leaves two outcomes outside its range. PhilLib supplies a rule choosing true whenever either voter ranks it first. [Record](Bibliography.md#gibbard-1973)

**Competing reading**  Unanimity and the ability of either voter to block false do not make either voter a dictator. Adding a third attainable alternative changes the theorem.

**Transfer**  The rule can be relabeled by exchanging the names of the outcomes and the protected option together. Adding never-selected alternatives leaves the attainable set binary.

**Assumptions and limits**  No triple of distinct Boolean alternatives exists. The explicit two-voter witness supplies both attainability and strategy-proofness beyond the mere failure of a hypothesis.

- [`SocialChoice.binary_exception`](../PhilLib/Social/Range.lean#L152) · [Separates](Graph.html#PhilLib.SocialChoice.binary_exception)
- [`SocialChoice.veto_strategy`](../PhilLib/Social/Range.lean#L135)
- [`SocialChoice.range_iff`](../PhilLib/Social/Range.lean#L91) · [Equivalent](Graph.html#PhilLib.SocialChoice.range_iff)

- [Test · A binary agenda cannot supply the third option needed by the promotion argument.](../PhilLibTest/CounterInquiry.lean#L275)

Compare with [From individual incentives to a collective order](Countermodels.md#counter-promotion-vote) · [Finding a decisive voter by splitting a coalition](Countermodels.md#counter-arrowsplit)

<a id="counter-observable-network"></a>

### A hidden loop and a reversal of vertex labels

**Library construction** · [Argument](Concepts.md#case-observable-network) · [Area](#area-inquiry)

**Claim at issue**  Does literal adequacy coincide with empirical fit after a change of names?

**Passage**  Bas C. van Fraassen (1980), [The Scientific Image, chapter 3, To Save the Phenomena](https://www.princeton.edu/~hhalvors/teaching/phi520_f2012/vanfraassen-chap3.pdf), The Scientific Image, ch. 3, pp. 43–46, appearances and embedding. Van Fraassen distinguishes fitting appearances from literal truth. The library restricts the correspondence to permutations of a two-vertex network and hides a loop. [Record](Bibliography.md#van-fraassen-1980)

**Competing reading**  A structural reading permits a single consistent relabeling. A loopless model can fit observable edges while failing full structural fit.

**Transfer**  Swapping the vertices aligns the reversed singleton. Closing its theory under the admissible permutations would give literal fit as well. Different renamings for separate observations would weaken the test.

**Assumptions and limits**  A missing relabeled assignment allows the strict witness. Closure under all permitted renamings suffices for collapse. Permutations of a fixed domain do not model arbitrary embeddings.

- [`Science.StructureFit.closed_iff`](../PhilLib/Science/StructuralAdequacy.lean#L54) · [Equivalent](Graph.html#PhilLib.Science.StructureFit.closed_iff)
- [`Science.StructureFit.reversed_fails`](../PhilLib/Science/StructuralAdequacy.lean#L88)
- [`Science.StructureFit.empirical_strict`](../PhilLib/Science/StructuralAdequacy.lean#L96) · [Strict](Graph.html#PhilLib.Science.StructureFit.empirical_strict)
- [`Science.StructureFit.incomparable`](../PhilLib/Science/StructuralAdequacy.lean#L118) · [Incomparable](Graph.html#PhilLib.Science.StructureFit.incomparable)

- [Test · Relabeling cannot rescue the reversed singleton if its theory is closed under the renamings.](../PhilLibTest/CounterInquiry.lean#L123)

Compare with [One hidden answer and one unmeasured observable](Countermodels.md#counter-hidden-question) · [The same numerical position in two presentations](Countermodels.md#counter-arithmetic-transport)

<a id="counter-transferred-shoe"></a>

### Direct irrelevance of the shoe and transferred confirmation

**Reconstruction** · [Argument](Concepts.md#case-transferred-shoe) · [Area](#area-inquiry)

**Claim at issue**  Can a noninstance be directly irrelevant and still give support after reformulation?

**Passage**  Jean Nicod (1924), [The Logical Problem of Induction, English translation](https://fitelson.org/confirmation/nicod.pdf), English excerpt, p. 218, PDF p. 9, elementary relations of a fact to a law. Nicod proposes the presence of the consequent in an antecedent case as favorable. Hempel’s equivalence argument motivates a further support relation. The rule closure is a library construction. [Record](Bibliography.md#nicod-1924)

**Competing reading**  Keep direct and transferred support separate. Requiring transferred judgments to count as direct reinstates the contradiction.

**Transfer**  Retain the actual noninstance and an available equivalent presentation making it positive. For a white shoe contraposition suffices. General material satisfaction uses richer reformulations.

**Assumptions and limits**  Returning only the white-shoe verdict already contradicts its direct irrelevance, provided positive instances enter the wider rule and that rule respects contraposition.

- [`Nicod.transfer_iff`](../PhilLib/Science/NicodDirect.lean#L53) · [Equivalent](Graph.html#PhilLib.Nicod.transfer_iff)
- [`Nicod.shoe_strict`](../PhilLib/Science/NicodDirect.lean#L71) · [Strict](Graph.html#PhilLib.Nicod.shoe_strict)
- [`Nicod.two_rules`](../PhilLib/Science/NicodDirect.lean#L76) · [Compatible](Graph.html#PhilLib.Nicod.two_rules)
- [`Nicod.feedback_conflict`](../PhilLib/Science/NicodDirect.lean#L85) · [Conflict](Graph.html#PhilLib.Nicod.feedback_conflict)

- [Test · Only the return of the white-shoe judgment is needed to contradict direct irrelevance.](../PhilLibTest/CounterInquiry.lean#L155)

Compare with [The white shoe and the black raven](Countermodels.md#counter-ravens)

<a id="counter-unbalanced-newcomb"></a>

### A larger row and a change in the mechanism

**Library construction** · [Argument](Concepts.md#case-unbalanced-newcomb) · [Area](#area-inquiry)

**Claim at issue**  Do observed payoffs settle either the conditional ranking or the intervention ranking without further assumptions?

**Passage**  Robert Nozick (1969), [Newcomb’s Problem and Two Principles of Choice](https://danielhoek.com/wp-content/uploads/2020/02/Nozick-Newcombs-Problem-and-Two-Principles-of-Choice.pdf), pp. 134–135, possible causal routes from the decision to the contents. Nozick considers how the predictor operates. The unequal sample sizes and mechanism that responds to intervention are library modifications. [Record](Bibliography.md#nozick-1969)

**Competing reading**  Divide by row sizes for the conditional comparison. To assess causal choice, specify how each unit responds off the observed path.

**Transfer**  Balancing by replication preserves conditional means. Equal observed rows across two mechanisms permit different responses off policy, as in the direct and common-cause pair.

**Assumptions and limits**  Invariance of contents for each background and consistency recover the sealed payoff. The responsive mechanism changes that premise and leaves the original sealed scenario.

- [`ConditionalChoice.normalization`](../PhilLib/Decision/ConditionalChoice.lean#L50) · [Equivalent](Graph.html#PhilLib.ConditionalChoice.normalization)
- [`ConditionalChoice.raw_reversal`](../PhilLib/Decision/ConditionalChoice.lean#L138) · [Reversal](Graph.html#PhilLib.ConditionalChoice.raw_reversal)
- [`ConditionalChoice.mechanism_reversal`](../PhilLib/Decision/ConditionalChoice.lean#L145) · [Reversal](Graph.html#PhilLib.ConditionalChoice.mechanism_reversal)

- [Test · A policy invariant on every intervention has the sealed payoff at every background.](../PhilLibTest/CounterInquiry.lean#L285)

Compare with [Newcomb's boxes](CaseFidelity.md#case-newcomb) · [Observational agreement with different interventions](Countermodels.md#counter-confounding)

<a id="counter-mediated-response"></a>

### Natural, controlled and total contrasts

**Reconstruction** · [Argument](Concepts.md#case-mediated-response) · [Area](#area-inquiry)

**Claim at issue**  Does the total response reveal a natural direct effect?

**Passage**  Judea Pearl (2009), [Causal inference in statistics: An overview](https://www.cs.columbia.edu/~blei/fogm/2020F/readings/Pearl2009a.pdf), §5.1, pp. 133–134, controlled intervention and (47). Pearl compares nested potential responses and then averages. PhilLib asks for a contrast at some unit and retains that unit’s own baseline mediator value. [Record](Bibliography.md#pearl-2009)

**Competing reading**  A pure mediator can transmit the entire effect. Direct and indirect contributions can also cancel. A controlled contrast may require an unreachable setting.

**Transfer**  Two systems can share the entire reduced response and differ in natural direct response. Transporting the latter requires retaining responses under the selected fixed mediator values.

**Assumptions and limits**  A stable mediator at every unit suffices to identify the natural and total tests. The existential contrasts do not determine a population average.

- [`Science.Mediation.independent`](../PhilLib/Science/Mediation.lean#L74) · [Independent](Graph.html#PhilLib.Science.Mediation.independent)
- [`Science.Mediation.stable_iff`](../PhilLib/Science/Mediation.lean#L53) · [Equivalent](Graph.html#PhilLib.Science.Mediation.stable_iff)
- [`Science.Mediation.controlled_strict`](../PhilLib/Science/Mediation.lean#L64) · [Strict](Graph.html#PhilLib.Science.Mediation.controlled_strict)

- [Test · The same reduced equation can transmit all of a change directly or via the mediator.](../PhilLibTest/CounterInquiry.lean#L92)

Compare with [Observational agreement with different interventions](Countermodels.md#counter-confounding) · [A treatment observed globally but missing in a stratum](Countermodels.md#counter-stratified-response)

<a id="counter-uncertain-answer"></a>

### Conditional distributions under uncertain evidence

**Reconstruction** · [Argument](Concepts.md#case-uncertain-answer) · [Area](#area-inquiry)

**Claim at issue**  Does a posterior preserving within-answer proportions have to be a sharp update?

**Passage**  Richard Jeffrey (2004), [Subjective Probability: The Real Thing](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf), Chapter 3, §§3.1–3.2, pp. 52–54, invariance and probability kinematics. Jeffrey distinguishes certain evidence from an uncertain shift in belief over answers. The library uses two cells and a coherent price representation. [Record](Bibliography.md#jeffrey-2004)

**Competing reading**  Soft updating leaves the new answer mass open. Sharp learning demands certainty of one answer.

**Transfer**  Preserve both conditional proportions and the new cell probabilities when translating a mixture. Preserving only the support of each cell loses the ratios.

**Assumptions and limits**  With both old cells positive and both books coherent, a mixture is a sharp update exactly when the news becomes certain. At zero mass the canceled denominator needs a new treatment.

- [`Credence.mixture_iff`](../PhilLib/Epistemology/Jeffrey.lean#L45) · [Equivalent](Graph.html#PhilLib.Credence.mixture_iff)
- [`Credence.sharp_iff`](../PhilLib/Epistemology/Jeffrey.lean#L80) · [Equivalent](Graph.html#PhilLib.Credence.sharp_iff)
- [`Credence.sharp_strict`](../PhilLib/Epistemology/Jeffrey.lean#L102) · [Strict](Graph.html#PhilLib.Credence.sharp_strict)

- [Test · On the shared positive domain the soft-update counterexample is exactly a failure of certainty.](../PhilLibTest/CounterInquiry.lean#L180)

Compare with [Conditionalization, certainty and zero prior mass](Countermodels.md#counter-updating) · [Sure loss and weak sure loss](Countermodels.md#counter-dutch) · [Sleeping Beauty](CaseFidelity.md#case-sleeping-beauty)

<a id="counter-uniform-order"></a>

### Two worlds requiring opposite orders

**Library construction** · [Argument](Concepts.md#case-uniform-order) · [Area](#area-inquiry)

**Claim at issue**  If every world admits an order, must one order suit the entire context?

**Passage**  Philippe Schlenker (2010), [Presuppositions and Local Contexts](https://www.pgrim.org/panominations/schlenkerpre.pdf), §4.1, pp. 388–389, symmetric readings and example (13). Schlenker discusses later material licensing earlier presuppositions. The two-world witness in PhilLib compares the quantifier order over contexts and two orders of conjunction. [Record](Bibliography.md#schlenker-2010)

**Competing reading**  An adaptive order may vary with the world. A uniform test uses the same order throughout. Neither amounts to a general pragmatic account of accommodation.

**Transfer**  Keep both a forward-only and a backward-only requirement to export the conflict to another context. A singleton restriction can lose it even though each local test survives.

**Assumptions and limits**  Two incompatible order requirements suffice. With one world symmetric success supplies a uniform order for this pair. Arbitrary permutations of nested expressions are outside the result.

- [`Language.ProjectionOrders.adaptive`](../PhilLib/Language/ProjectionOrders.lean#L56) · [Equivalent](Graph.html#PhilLib.Language.ProjectionOrders.adaptive)
- [`Language.ProjectionOrders.uniform_iff`](../PhilLib/Language/ProjectionOrders.lean#L78) · [Equivalent](Graph.html#PhilLib.Language.ProjectionOrders.uniform_iff)
- [`Language.ProjectionOrders.singleton`](../PhilLib/Language/ProjectionOrders.lean#L92) · [Equivalent](Graph.html#PhilLib.Language.ProjectionOrders.singleton)
- [`Language.ProjectionOrders.uniform_strict`](../PhilLib/Language/ProjectionOrders.lean#L105) · [Strict](Graph.html#PhilLib.Language.ProjectionOrders.uniform_strict)

- [Test · Every singleton restriction of the nonuniform context admits one order.](../PhilLibTest/CounterInquiry.lean#L297)

Compare with [Conjunct order and a definite description](Countermodels.md#counter-filtering) · [A shared witness and the diagonal relation](Countermodels.md#counter-quantifier-order)
