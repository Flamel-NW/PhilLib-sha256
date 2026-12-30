# Justification, evidence and the alternatives a subject must exclude

[Regression examples](../PhilLibTest/EpistemologyP2.lean) · [Earlier knowledge models](../PhilLib/Epistemology/Closure.lean) · [Comparison glossary](Interactions.md)

A conclusion can be true by luck even when its premises are well supported. A reliable method can make a mistake. A justified belief might have a finite route to basic support even though the subject can go on giving reasons forever. These claims involve different objects. The following modules specify the objects before comparing theories.

| Question | Carrier | Lean source |
| --- | --- | --- |
| Did a belief depend on a false premise? | An episode with used premises | [FalseLemmas](../PhilLib/Epistemology/FalseLemmas.lean) |
| Which process produced the belief? | A token and other outputs in a reference population | [Reliability](../PhilLib/Epistemology/Reliability.lean) |
| What fixes the subject's justification? | Cases with knowledge, evidence and mental descriptions | [Evidence](../PhilLib/Epistemology/Evidence.lean) |
| Can challenges continue indefinitely? | A nonempty network of reasons | [Regress](../PhilLib/Epistemology/Regress.lean) |
| Can every claim be recovered from the rest? | An indexed family of propositions | [Coherence](../PhilLib/Epistemology/Coherence.lean) |
| Can an attribution survive a shift in standards? | A subject under two contexts of attribution | [Skepticism](../PhilLib/Epistemology/Skepticism.lean) |

The comparisons are semantic. The Lean proofs use classical reasoning where indicated. The finite models establish possibility under the stated assumptions. They do not estimate how people actually reason.

## Gettier Case I and Barn County

In [Gettier (1963), Case I](https://doi.org/10.1093/analys/23.6.121), Smith infers (e) from (d). The model tracks the successful applicant and both coin counts. The premise about Jones entails the claim about the successful applicant. Smith actually wins, and each candidate has ten coins. The premise fails and the conclusion survives. The inference preserves belief and support by the box semantics of [Gettier.Model](../PhilLib/Epistemology/Gettier.lean).

An episode records the premises that the subject used. We assume they are believed and supported on normal alternatives. We leave their actual truth open. Used premises can include indirect dependencies, and their membership is supplied with the episode. The model does not extract a proof tree or distinguish redundant from indispensable premises. Intensions also identify extensionally equivalent formulations. A proof-sensitive account could treat dependence on two such formulations differently.

[The Analysis of Knowledge, §4](https://plato.stanford.edu/entries/knowledge-analysis/) motivates both the fourth condition and the Barn County challenge. A direct roadside observation uses no inferential premises in this reconstruction. The no-false-lemmas condition therefore holds vacuously even when a facade presents a live alternative. The following table gives the witnesses in [independent_checks](Graph.html#PhilLib.FalseLemmas.independent_checks). All four episodes satisfy justified true belief (JTB).

| Episode | Every used premise true | Relevant alternatives passed |
| --- | --- | --- |
| Real barn, facade ignored | Yes | Yes |
| Real barn, facade admitted | Yes | No |
| Hiring inference, only actual and premise worlds admitted | No | Yes |
| Hiring inference, all outcomes admitted | No | No |

The hiring model does not need to stipulate ignorance. A single admitted outcome in which Smith wins with nine coins defeats the relevance test. Narrowing that policy can restore the verdict even while the inference still uses a falsehood. The table varies the policy and the episode. A uniform rule for selecting relevant alternatives could rule out some rows. If actuality is always normal, the assumed support of every used premise makes the fourth condition automatic.

## Process reliability and internal duplicates

[Goldman and Beddor, §§1.1 and 2.2–2.3](https://plato.stanford.edu/entries/reliabilism/) distinguish frequency from propensity and discuss two challenges to simple process reliabilism. Here the process is non-inferential. A classifier takes token features to process types. We count the target once and filter the remaining sample to that type. Thus the denominator is positive even with no other outputs. The sample encodes frequencies directly. Inferring propensities, assessing defeaters and recursively checking the justification of input beliefs require more structure.

At a cutoff of three quarters, a correct output in a singleton subtype passes. Pool it with one incorrect output and it fails. Conversely, an incorrect singleton fails but passes when pooled with three correct outputs. [generality](Graph.html#PhilLib.Reliability.generality) checks both changes. Neither pooling nor subdivision always increases acceptance. A cutoff of one instead requires every selected token to be correct. The cutoff values are test parameters.

A separate comparison holds the classifier fixed. Ordinary and systematically deceived agents have identical internal descriptions while their processes produce different frequencies. [demon_conflict](Graph.html#PhilLib.Reliability.demon_conflict) rules out an internally determined verdict agreeing everywhere with this assessment. Other reference environments or normal-world policies can change this conclusion.

Following [Littlejohn, §1](https://plato.stanford.edu/entries/justep-intext/), the internal base can represent mental states or what is accessible on reflection. If mental state fixes access, any verdict fixed by access is mentally determined. Strictness needs two mental states that access fails to distinguish. This is a dependence test, leaving the subject's higher-order beliefs open. Invariance under every rational cutoff recovers equal rates on duplicates because the observed rates themselves serve as test cutoffs. The tests include two different rates that the same cutoff accepts.

## Total evidence and primitive knowledge

[Kelly, introduction and §§1–2](https://plato.stanford.edu/entries/evidence/) surveys the identification of evidence with knowledge, the evidentialist dependence thesis and the good and bad cases. A [profile](../PhilLib/Epistemology/Evidence.lean) treats knowledge as primitive and factive. The same proposition index can have different truth values in different cases. The field `mental` records a chosen description of the subject. Its scope matters for each comparison below.

The identity E = K splits into the requirements that evidence include everything known and that it include only what is known. The second suffices for factivity of evidence. The two requirements vary independently. To test logical independence the model even permits a perverse policy supplying evidence only in the bad case.

[Williamson (1997), p. 722, note 11](https://fitelson.org/epistemology/williamson.pdf#page=6) distinguishes internal physical states from mental states. He allows evidence to vary between internal physical duplicates while holding that mental states fix evidence on his account of knowledge. PhilLib’s `Twins` agree on a narrow description. The subject knows a proposition in the good case that is false in the bad case. Consider three principles.

1. Every known proposition is evidence.
2. Every item of evidence is true.
3. Cases agreeing on the chosen description have the same evidence.

The first puts the good-case proposition into evidence, the third transfers it, and the second then forces its truth in the bad case. [evidence_trilemma](Graph.html#PhilLib.Evidence.evidence_trilemma) checks each pair on the same twin background. Evidence equal to knowledge satisfies 1 and 2, universal evidence satisfies 1 and 3, and empty evidence satisfies 2 and 3.

[EvidenceBase](../PhilLib/Epistemology/EvidenceBase.lean) varies the description while keeping truth, knowledge and evidence fixed. Under E = K, the description [fixes evidence exactly when it fixes knowledge](Graph.html#PhilLib.Evidence.base_iff). A description that fixes knowledge [rules out the twin premise](Graph.html#PhilLib.Evidence.base_conflict) by factivity. Appending the knowledge set to the original description always fixes knowledge. In the two-case example this makes [evidence supervenience strictly easier to satisfy](Graph.html#PhilLib.Evidence.enrichment_strict). The trilemma therefore leaves open accounts on which knowing is itself a mental state.

Evidentialism concerns what the evidence justifies. A common rule of fit gives supervenience on total evidence. Conversely, [Determines.iff_factor](../PhilLib/Logic/Determination.lean) recovers a rule on the realized evidence sets using classical choice. This mathematical factorization supplies no normative test of fit. The chosen description fixes every evidence-based verdict exactly when it fixes evidence itself. The converse tests the rule accepting precisely the evidence. With E = K that rule distinguishes the narrow twins, while a constant rule can ignore the difference. These statements concern propositional justification. A subject may never form the belief or may form it for the wrong reason.

## The regress of reasons

[Hasan and Fumerton, introduction and §1](https://plato.stanford.edu/entries/justep-foundational/) discuss basic justification and the premise that inferential support must itself be justified. [Comesaña and Klein, §§6–6.3](https://plato.stanford.edu/entries/skepticism/) discuss Agrippa's modes and replies. Our network contains only claims offered as justified and available for further challenge. An edge points **from the claim to a reason for it**. Every nonbasic claim must have a response. A basic claim receives no further response. Competing routes are alternatives, so joint dependence on several premises would require a richer model.

[agrippa](Graph.html#PhilLib.Regress.agrippa) gives a structural trilemma. If no claim is basic, classical choice yields an endless chain from the initial claim. Either some claim recurs or the entire sequence stays fresh. A two-claim circle permits repetition, the successor chain on the natural numbers permits a fresh infinite regress, and a single basic claim permits termination. The result does not settle whether any of these structures confers warrant or mandates suspension of judgment.

A finite route to a base is weaker than termination of all responses. In the branching example any positive number can appeal directly to zero or ask for its successor. Always choosing the successor produces an endless defense. The stronger infinitist demand in `InfiniteDefense` requires an endless fresh defense **from every node**, including any proposed basic node. Its conflict with universal access to a foundation depends on treating basic nodes as terminal. Allowing supplementary support for independently justified beliefs would change that premise.

## Holistic coherence

[Olsson, §§1–3](https://plato.stanford.edu/entries/justep-coherence/) distinguishes a holistic response from a circular sequence of challenges and presents Ewing's demanding deductive criterion. `Coherence.Deductive` combines joint satisfiability with each member following from the remainder. Equivalently, the family has a model and deleting any one member leaves the model set unchanged. Indexing permits equivalent contents at distinct positions. In the empty family the support condition is vacuous, while consistency still needs a world.

Two independent elementary claims and their conjunction satisfy this criterion. The conjunction needs both other claims together. Requiring a single other member to suffice is strictly stronger. A family with three tautologies witnesses the stronger condition. Replacing the conjunction in the original example with a tautology preserves consistency but removes support for the first claim. Reversing both elementary claims produces a second coherent family. [rival_systems](Graph.html#PhilLib.Coherence.rival_systems) shows that no world verifies both systems. A criterion that selected the true system would need additional information. Probabilistic support and explanatory integration are other possible coherence tests.

## Local skepticism and context shifts

[Epistemic Closure, §2.2](https://plato.stanford.edu/entries/closure-epistemic/) discusses Dretske's zoo. [Skepticism, §§4–5](https://plato.stanford.edu/entries/skepticism/) motivates varying standards across conversations. Our reconstruction changes which rivals an attributor considers relevant. It does not reproduce a numerical threshold theory of justification.

The effective alternatives are the union of the subject's belief range, the base relevant range and the newly salient alternatives. At every fixed context, attributed knowledge is closed under modus ponens. Moving from one context to another preserves every attribution exactly when the destination adds no effective world. This condition also characterizes transfer of a deduction with both premises in the source context and the conclusion in the destination. Necessity uses all intensions, including the effective range itself. A restricted language may lack that test proposition.

The [zoo trilemma](Graph.html#PhilLib.Skepticism.Paddock.closure_trilemma) restricts every candidate analysis to be factive at the zebra and to accept all validities. This keeps the entailment from zebra to absence of a disguised mule available in each witness.

| Analysis | Knows zebra | Cannot rule out painted mule | Closed under modus ponens |
| --- | --- | --- | --- |
| Ordinary context | Yes | No | Yes |
| Heightened scrutiny | No | Yes | Yes |
| [Tracking](../PhilLib/Epistemology/Tracking.lean) | Yes | Yes | No |

The simplified ordinary context at the zebra tests only the actual world, so it accepts every truth on this small domain. Scrutiny adds a painted mule without changing belief or normal support. The mixed-context failure coexists with closure in each context. The tracking witness instead fails closure within a single analysis. The challenge is local and static. It leaves open global skepticism, changes in belief during a deduction and the dynamics of conversational salience.

## Does knowing my thought reveal my environment?

[Armchair](../PhilLib/Epistemology/Armchair.lean) reconstructs the McKinsey argument in [Externalism and Self-Knowledge, §§1–2.1](https://plato.stanford.edu/entries/self-knowledge-externalism/). Take T to say that the subject entertains a particular thought, E that a relevant environmental condition obtains, and A to collect what can be known without further empirical investigation. T and E are actually true. Every proposition in A is true. These assumptions are held fixed.

The [minimal conflict](Graph.html#PhilLib.Armchair.four_way) separates four commitments. Its common model has three possible cases where the truth values of T and E are respectively TT, TF and FF. The actual case is TT. An analysis may test propositions for truth in every case still under consideration or list the propositions it accepts explicitly.

| Commitment deleted | Witness satisfying the other three |
| --- | --- |
| T belongs to A | Test TT and FF. The conditional passes, but T and E both fail. |
| T → E belongs to A | Test TT and TF. T passes, but the conditional and E fail. |
| E lies outside A | Test TT alone. Both premises and E pass. |
| A is closed under modus ponens | Admit just T and T → E. E differs from each as a truth set. |

The TF case tests denial of the link. Requiring T → E at all cases in advance would remove this witness. In a separate comparison, `atUse` takes T to be sameness of lexical content with a selected use and E to be sameness of extension. This is an explicit bridge from [Twin Earth](LangRelations.md#twin-earth) to a thought attribution. On this reading the global conditional for every use amounts to the extension principle.

With relational box semantics all globally valid conditionals are available. Mere closure under modus ponens leaves this open. The selective example registers the specific thought but lacks a rule admitting all validities. Its closure holds because it never admits both premises of an applicable modus ponens inference. The example deliberately tests the weakness of closure alone. Neither this example nor the four-way conflict establishes that semantic externalism by itself precludes self-knowledge. The model also leaves the transmission of warrant across actual reasoning episodes open.
