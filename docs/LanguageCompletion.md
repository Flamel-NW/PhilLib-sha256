# Truth, inferential role and conversational force

[Models](Models.md) · [Theory register](Theories.md) · [Source notes](Audit.md) · [Regression examples](../PhilLibTest/LanguageCompletion.lean)

The first five modules share the [formula grammar](../PhilLib/Logic/ManyValued.lean) of atoms, negation, conjunction and disjunction. They ask how truth conditions are fixed, which inferential roles they determine and what happens when an atom says that a named sentence is true. Two further modules ask what an utterance does and what a speaker's choice among alternatives can convey.

## What constrains a truth-conditional interpretation?

[TruthConditions](../PhilLib/Language/TruthConditions.lean) gives each atomic letter a set of circumstances. At a particular circumstance, membership in these sets determines the truth of the letters. The three recursive clauses then determine truth for the entire propositional language. `recursive_iff` proves the converse characterization of every sentence assignment obeying those clauses. `classical_eval` connects the result to the earlier support semantics. Supplying a proposition together with its classical negation gives the same pair of supports as evaluating its formula and then taking the two complementary verdicts.

[Davidson (1967), pp. 308–309](https://doi.org/10.1007/BF00485035) motivates the use of a recursive truth theory to explain how understanding parts bears on understanding sentences. The question of which interpretation fits an unfamiliar language requires an additional empirical constraint. Compare [Donald Davidson, §§3.3–3.4](https://plato.stanford.edu/entries/davidson/).

The `Record` model deliberately separates these two questions. It specifies a sample of circumstances and the reported answers for all sentences there. Recorded answers at sampled circumstances must match truth exactly. A fully affirmative record is impossible in a nonempty sample with a sentence and its negation. More generally, an interpretation fits precisely when the answers respect the recursive clauses and agree with its assignments to the letters.

Given a fitting interpretation and at least one letter, uniqueness across unrestricted lexica holds exactly when every circumstance is sampled. At an omitted circumstance the model can reverse the values of the letters while preserving all evidence. In the opposite direction every atomic truth set can be read off a complete record. This idealization sets aside errors, charity, belief attribution and constraints relating different circumstances. Actual speakers may accept false sentences. The result diagnoses the information required by this particular interpretation test.

## Does inferential role recover truth conditions?

[InferentialRole](../PhilLib/Language/InferentialRole.lean) treats a practice of single-premise inferences as a reflexive transitive relation. The incoming role of p consists of the suppositions licensing p. Its outgoing role consists of the conclusions it licenses. By identity and chaining, sameness of both roles is equivalent to mutual license. See [Theories of Meaning, §2.2.3](https://plato.stanford.edu/entries/meaning/) on the explanatory priorities behind inferentialism.

| Assumption about a practice in relation to given truth conditions | Transfer of identity tests |
| --- | --- |
| Every licensed inference preserves truth | Same role implies same truth conditions |
| Every truth-preserving inference is licensed | Same truth conditions imply same role |
| Both | The two tests agree |

Each assumption has a separate job. A practice licensing only identity can distinguish p from its double negation. A practice of testing preservation only at one designated world can identify an atom true there with an excluded-middle sentence even when they differ elsewhere. If the role test uses one circumstance and the truth test another, `local_independence` supplies all four combinations of agreement and disagreement.

A construction in the reverse direction begins with the practice alone. Treat a supposition x as a circumstance. Count p as true at x exactly when x licenses p. Every step in the practice preserves truth by chaining. Conversely a truth-preserving step from p to q must hold when p itself is the supposition. Thus `representation` recovers every license. These circumstances are principal theories. Representability leaves open explanatory priority, material incompatibility, social norms and reasoning with multiple premises.

```lean
import PhilLib.Language.InferentialRole

open PhilLib.Language.InferentialRole

example {S : Type} (r : Practice S) (p q : S) :
    SameRole r (p, q) ↔ ∀ x, r.allows x p ↔ r.allows x q :=
  represented_role r _
```

## Three treatments of truth ascriptions

[FixedPointTruth](../PhilLib/Language/FixedPointTruth.lean) supplies the common syntax. A scheme assigns a truth value to each ground letter and a finite text to every sentence name. The expression `says i` asserts that the sentence named i is true. The name type may be infinite. Choosing the texts controls which reference patterns are possible.

| Reading | Treatment of the named text | Formal comparison |
| --- | --- | --- |
| [Typed truth](../PhilLib/Language/Tarski.lean) | Texts are copies of sentences from a lower level. | One classical step suffices. The unique transparent valuation agrees with the recursive truth set. |
| [Partial fixed points](../PhilLib/Language/FixedPointTruth.lean) | Texts may contain cycles. Approximation starts with gaps for truth ascriptions. | The union of all finite stages is the least transparent assignment in the information order. |
| [Classical revision](../PhilLib/Language/RevisionTruth.lean) | Texts may contain cycles. Each run starts from a bivalent hypothesis. | The hypothesis may settle or keep changing. Agreement across different starts is a further test. |

### A typed level

[Tarski (1944), §9](https://inters.org/files/tarski1944.pdf) and [Tarski’s Truth Definitions, §§1.1–1.3](https://plato.stanford.edu/entries/tarski-truth/) distinguish the language whose sentences receive truth conditions from the language in which those conditions are stated. For each object formula p there are two metalanguage formulas here. The copy embeds its syntax. The truth ascription uses p as a name. Changing the interpretation of the truth predicate cannot affect the copy.

The semantic adequacy condition requires the two formulas to agree for every p. Testing only atomic names leaves a candidate free to get a negation wrong. `clauses_iff` proves that matching the letters and respecting all recursive clauses suffices. `conservative` shows that the canonical expansion preserves and reflects old-language consequence for any set of copied premises. The result concerns semantic equivalence at one typed level. It does not supply arithmetical codes, a truth definition in a particular first-order metatheory or a derivability proof for every T-instance.

The typed scheme can be passed to both other evaluators. The text of every name is independent of the input truth assignment. Hence one classical revision fixes the intended extension and even arbitrary initial support pairs lead to the same unique transparent assignment.

### A least fixed point with named sentences

[Kripke (1975), p. 705](https://files.commons.gc.cuny.edu/wp-content/blogs.dir/1358/files/2019/04/Outline-of-a-Theory-of-Truth.pdf#page=17) describes the minimality of the fixed point reached from an initially undefined truth predicate. Compare [Liar Paradox, §4.1.1](https://plato.stanford.edu/entries/liar-paradox/). In the reconstruction each name receives separate truth and falsity support. Refinement preserves each support that has appeared. The jump evaluates every text using the current supports of the names it mentions.

1. Start with no positive or negative support for any name. Ground letters remain classical.
2. Each jump preserves refinement. The stages increase, and consistency holds at every stage.
3. Take the union of the supports over finite stages. If two supports were needed at different stages, both are available at the larger stage.
4. Induction on expressions shows that evaluation commutes with this union. The union is transparent and consistent.
5. An arbitrary transparent assignment bounds every stage, so it bounds the union.

These arguments use finitary connectives. A quantifier requiring infinitely many instances could invalidate the finite-witness step. A sentence is grounded here exactly when one of its two supports eventually appears. For a self-denying name the transparency equation becomes the [earlier liar equation](../PhilLib/Language/Truth.lean). Consistency then forces a gap.

### What counts as stabilization?

The [revision module](../PhilLib/Language/RevisionTruth.lean) follows the successor rule in [The Revision Theory of Truth, §§3.1–3.2](https://plato.stanford.edu/entries/truth-revision/). At step zero choose any assignment of truth or falsity to the names. At every successor stage evaluate all the named texts classically using the previous assignment.

| Name in `exampleScheme` | Least partial fixed point | Classical revisions |
| --- | --- | --- |
| Base fact | True at stage 1 | True from stage 1 |
| Report that the base is true | True at stage 2 | True from stage 2 |
| Liar | Gap | Alternates at every step |
| Excluded middle about the liar | Gap | True from stage 1 |
| Truth teller | Gap | Keeps its initial verdict |

`stage_bound` proves that every classical run extends the corresponding partial stage. Once the partial rule assigns a support, the run must agree at that stage and all later stages, whatever its starting hypothesis. Three tests distinguish the quantifiers involved.

- `Uniform` requires a common verdict and a common finite bound across all hypotheses for this name.
- `Agreed` requires a common verdict, allowing a bound for each run.
- `Runwise` permits both the bound and the verdict to vary with the starting hypothesis.

Grounding entails uniform stabilization, which entails agreement, which entails runwise stabilization. The excluded-middle sentence refutes the converse from uniform stabilization to grounding. The truth teller refutes the converse from runwise stabilization to agreement. The library makes no strictness claim between uniform stabilization and agreement.

The countable chain in `reports` adapts the report sequence from Example 3.4 of the same source. Report 0 is a true atom. Report i+1 says that report i is true. In the all-false run precisely the reports with index below n are true at stage n. Thus each name settles uniformly across starts even though no finite stage settles all names at once. There are no transfinite revision sequences, limit conventions or predicates quantifying over all names in this fragment.

```lean
import PhilLib.Language.Tarski

open PhilLib.Language.FixedPointTruth PhilLib.Language.RevisionTruth

example : Uniform exampleScheme .excluded ∧ ¬ Grounded exampleScheme .excluded :=
  excluded_case

example (i : Nat) : (least reports i).pos :=
  ⟨i + 1, (report_stage (i + 1) i).mpr (Nat.lt_succ_self i)⟩
```

## What changes when force changes?

[SpeechActs](../PhilLib/Language/SpeechActs.lean) separates intended force and propositional content. A situation records eligibility of future actions, ability, authority and attitudes. The tests select three conditions from the broader analysis in [Speech Acts, §§2.1 and 3.1–3.3](https://plato.stanford.edu/entries/speech-acts/).

| Move | Content eligibility | Preparation in the fragment | Sincerity |
| --- | --- | --- | --- |
| Assertion | Any proposition | No additional test here | Belief |
| Promise | Future speaker action | Speaker ability | Intention |
| Request | Future hearer action | Hearer ability | Desire |
| Command | Future hearer action | Hearer ability and authority | Desire |

A command passes these tests exactly when the corresponding request passes and the speaker has authority. A proposed command without authority can still be complied with. A prepared promise may be insincere and nevertheless fulfilled. The outcome test looks only at what happens. This leaves uptake, recognition, commitment change and the reason for performance open.

The [discussion of assertion norms, §§5.1.2–5.1.4](https://plato.stanford.edu/entries/assertion/) motivates three additional requirements on assertion. With the existing [Gettier model](../PhilLib/Epistemology/Gettier.lean), the knowledge test implies truth and belief jointly. At a point the converse holds for every content exactly when actuality and the speaker's doxastic alternatives cover every relevant world. In the Ford case the lucky disjunction passes both weaker tests while failing knowledge. Truth and belief are themselves independent there. These are conditions used to evaluate possible assertions. The reconstruction does not claim Smith asserted each proposition.

## When does “some” suggest “not all”?

[Implicature](../PhilLib/Language/Implicature.lean) compares utterances against a set of relevant alternatives and a specified assertion test. An utterance passes the choice rule if it is allowed and no relevant strictly stronger alternative is allowed. See [Implicature, §§6 and 8](https://plato.stanford.edu/entries/implicature/) on quantity, ignorance and overgeneration.

Suppose the speaker uses the existential and the universal is the sole competitor. With the belief test, this establishes belief in the existential and lack of belief in the universal. To conclude that the speaker believes the universal false requires a settled opinion. In a nonempty information state the equivalence between these weak and strong exclusions holds exactly when that opinion is settled. To recover actual falsity for every strongly excluded proposition requires that the actual world remain live.

The two-person example contains a possibility in which one person satisfies the predicate and another in which both do. The speaker can keep both possibilities open. Then neither the universal nor the enriched existential “some but not all” is believed. Each is a strictly stronger competitor. Requiring strong exclusion of both would conflict with belief in the original existential. `symmetry_trilemma` constructs a consistent speaker for each pair of these three demands.

[Grice (1975), p. 57](https://terpconnect.umd.edu/~israel/Grice75.pdf#page=17) distinguishes explicit and contextual cancellation. Removing a live competitor strictly relaxes the choice rule. Adding that all do to the assertion that some do is consistent, and the universal ceases to be strictly stronger than this conjunction. These tests establish semantic compatibility and context sensitivity. They leave open how a hearer identifies the relevant competitors or recognizes a cancellation.

Finally `norm_separation` changes the test of assertability while keeping the alternatives fixed. The lucky Ford disjunction is believed and unknown. A tautology with this disjunction as its sole alternative therefore passes the knowledge-based choice test and fails the belief-based one. This artificial choice isolates the effect of the norm.
