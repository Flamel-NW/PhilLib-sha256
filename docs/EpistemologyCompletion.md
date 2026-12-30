# Causal routes, achievement, credences and testimony

[Previous epistemology guide](EpistemologyP2.md) · [Regression examples](../PhilLibTest/EpistemologyCompletion.lean) · [Theory register](Theories.md) · [Scope checks](Audit.md)

What makes a successful belief attributable to the right source? When does one rational assignment of credences follow from another? What has to travel from a speaker to a hearer? The six modules distinguish these questions by varying the underlying explanations, prices and grounds.

## What connects a fact to a belief?

[CausalKnowledge](../PhilLib/Epistemology/CausalKnowledge.lean) reconstructs two patterns in [Goldman (1967), pp. 363–365](https://www.joelvelasco.net/teaching/4330/goldman67-causaltheory.pdf). Each episode has a proposed fact, a belief formation and a graph of causes. A path has at least one link. All three tests require the proposition to be true and believed.

| Test | Route required | Restrictions on links |
| --- | --- | --- |
| `FromFact` | From fact to belief | Each link qualifies |
| `Appropriate` | From fact to belief or from a common cause to both | Each link qualifies |
| `Bare` | Either pattern | Causal connection alone |

An eligible causal link qualifies when any inference it represents is warranted and reconstructs the relevant earlier events accurately. Eligibility and the two safeguards are inputs. A qualifying route need not exhaust all causes of the belief.

The two inclusions down the table are strict. A person's earlier intention can explain both a later action and another person's successful prediction. The action need never cause the prediction. Conversely, a misprint followed by a compensating reading error leaves a route from fact to belief. A failed reconstruction blocks the stronger verdict. The model compresses those errors into the assessment of the final transition. With no incoming cause of the fact, the fork alternative disappears. If every causal link passes its tests, the last two verdicts coincide. Determining which causal processes qualify remains a substantive question.

```lean
import PhilLib.Epistemology.CausalKnowledge

open PhilLib.Comparison PhilLib.CausalKnowledge

example : Strict (FromFact (E := Event)) Bare :=
  directed_strict.trans appropriate_strict

example : ¬ Appropriate (report True False) :=
  fun h => ((report_iff (True, False)).mp h).2
```

## Is a successful exercise of skill apt?

[Virtue](../PhilLib/Epistemology/Virtue.lean) follows the performance distinctions in [Sosa's handout, §§1–3 and 8](https://media.philosophy.ox.ac.uk/assets/pdf_file/0018/909/A_VIRTUE_EPISTEMOLOGY.pdf). [Virtue Epistemology, §5](https://plato.stanford.edu/entries/epistemology-virtue/) discusses how alternative criteria address environmental luck.

* **Accuracy** means that the assessed belief is true.
* **Adroitness** requires exercise of a competence. This reconstruction also requires the method to yield no false belief in a specified nonempty normal range.
* **Aptness** requires both and an explanatory route crediting skill with success. The interpretation of the edges as credit-bearing is supplied separately from mere causation.

The normal-range test idealizes competence as error-free there. This makes adroitness imply accuracy at an actually normal point. An adverse circumstance outside that range can still cause an adroit exercise to miss. A lucky guess gives the opposite separation.

The trial family keeps the actual point normal. A fragile method would still report success in a nearby abnormal case. In a rescue, the initial skillful product does not explain success and an independent intervention does. Each row is an accurate and adroit exercise.

| Fragile | Rescued | Apt | Safe at radius one |
| --- | --- | --- | --- |
| no | no | yes | yes |
| yes | no | yes | no |
| no | yes | no | yes |
| yes | yes | no | no |

The [tracking model](../PhilLib/Epistemology/Tracking.lean) provides the same-basis radius test. For an apt belief, `residual_iff` reduces safety to testing nearby abnormal cases only. If closeness implies normality, the extra anti-luck requirement therefore adds nothing. Holding the basis fixed matters. The fragile trial also illustrates why the chosen radius matters. It is safe at radius zero.

The second-order comparison asks for an apt assessment of first-order aptness in addition to apt belief itself. The assessment varies with first-order belief and truth while treating actual exercise and credit as fixed. This models one reflective requirement. It leaves out a subject's ability to defend an assessment against specific skeptical challenges.

## What does coherence rule out?

[Credence](../PhilLib/Epistemology/Credence.lean) and [Conditionalization](../PhilLib/Epistemology/Conditionalization.lean) distinguish the norms discussed in [Bayesian Epistemology, §1.2](https://plato.stanford.edu/entries/epistemology-bayesian/). Every event is a Boolean test on possibilities. A book quotes each event at a nonnegative integer price relative to its own positive scale. Different books can use different units. Prices may initially be incoherent.

Normalization assigns the full event the price of certainty. Finite additivity prices the union of two disjoint events at the sum of their prices. These two laws imply the ordinary complement, bound, zero and monotonicity laws. On a complete finite list of distinct possibilities, `atomic_iff` proves that the two laws are equivalent to normalization and pricing every event by summing the subject's own singleton prices. The enumerating list supplies the finiteness assumption. A finite common prior from [Agreement](Agreement.md) gives such a book on an inhabited space.

[DutchBook](../PhilLib/Epistemology/DutchBook.lean) compares two possible betting tests. See [Dutch Book Arguments, §§1.1–1.3](https://plato.stanford.edu/entries/dutch-book/). The subject is treated as willing to buy and sell tickets at the stated prices, including in finite packages with repetitions. Each winning ticket pays one unit of certainty. The calculation compares monetary receipts and obligations directly.

| Prohibited package | Equivalent price condition on a finite inhabited space |
| --- | --- |
| Strict loss at every possibility | Coherence |
| No gain at any possibility and a strict loss somewhere | Coherence and a positive price for every singleton |

A violation of additivity gives two portfolios with equal payouts and different prices. Buying the expensive side and selling the cheap side guarantees loss. In the reverse direction, atomic weights make expected receipts and obligations coincide, precluding a strict loss everywhere. For the second criterion, selling a ticket on a zero-priced singleton costs nothing initially and owes one unit if that state occurs. The stronger prohibition therefore rules out zero weights. The comparison makes no independent claim about rational willingness to accept such trades, utility of money or asymmetries between buying and selling.

## What changes after learning?

For evidence E with positive prior price, a posterior q updates a prior p exactly when the following equality holds for every event A.

```text
q.quote(A) × p.quote(E) = p.quote(A ∩ E) × q.scale
```

The canonical update uses the prior price of E as its new scale. Any two updates give the same probabilities by cross multiplication. A coherent prior yields a coherent posterior. Among coherent posteriors, assigning certainty to E and retaining all relative prices within E together characterize the update. The ratios test includes zero-priced subevents and requires no division. Two successive updates give conditioning on the intersection whenever both steps are defined. In particular, positive prior mass of the intersection follows from feasibility.

| Three possibilities | First | Second | Third |
| --- | ---: | ---: | ---: |
| Prior | 1/3 | 1/3 | 1/3 |
| Conditionalize on the first two | 1/2 | 1/2 | 0 |
| Also coherent and certain of the evidence | 1 | 0 | 0 |

The last row changes the ratio of the surviving prices. Once that row is adopted as a prior, an update on positive evidence cannot restore positive probability to the second possibility. This is the conflict in `dogmatic_conflict`. Sharp conditioning assumes the stated observation exhausts the new evidence. Neither uncertain evidence nor a separate change of prior is treated here.

```lean
import PhilLib.Epistemology.DutchBook

open PhilLib.Credence

example : NoBook concentrated :=
  (dutch_iff three _).mp (coherent_weighted _ _ _)

example : ¬ Update concentrated (atom (some false)) flat :=
  fun h => (Nat.lt_irrefl 0) h.1
```

## What can a report transmit?

[Testimony](../PhilLib/Epistemology/Testimony.lean) uses the distinctions in [Epistemological Problems of Testimony, §§1–3](https://plato.stanford.edu/entries/testimony-episprob/). Each network concerns a single content. An edge requires belief by the recipient on the basis of that report. Knowledge requires truth, belief, justification and absence of undefeated defeaters. These necessary conditions leave knowledge as a further judgment.

* **Necessity (TV-N)** requires a knowledgeable source for testimonial knowledge.
* **Sufficiency (TV-S)** gives the hearer knowledge when the source knows and the hearer has no undefeated defeater.

Both principles together characterize recipient knowledge on an edge by the conjunction of source knowledge and recipient freedom from defeaters. Necessity propagates upstream. Sufficiency propagates downstream only with the required checks on intermediate recipients. The finite path interface is shared with the causal model. No identification of testimony with causal knowledge is presupposed.

The two principles vary independently even in networks containing a report and no undefeated defeaters. The creationist teacher example grants the hearer's knowledge and withholds the teacher's belief, despite her having reasons. In the compulsive trust example the source knows, but the listener is denied knowledge. These are contested case judgments. The proofs expose their consequences. In a third network the first and final nodes know and the middle speaker does not. Different links then refute the two principles. A successful exchange between knowers satisfies both.

**Reasons and acquisition.** A static status gap cannot show that a hearer newly acquired justification if the hearer already had it. The grounds model records prior justification explicitly. When each recipient starts without justification, a static gap is equivalent to a new acquisition from an unjustified speaker. Literal inheritance here requires a source ground and the inclusion of every justifying source ground among the recipient's reasons. It permits extra grounds. A speaker with evidence from perception and a hearer with a different reason to trust the speaker can both have justification without literal inheritance. Changing the criterion of sameness of evidence could change this verdict.

**Permission to accept.** The separate reception model compares three proposed tests. Presumptive entitlement requires freedom from defeaters. Local reduction additionally asks for strong independent reasons to trust the report. A hybrid requires more modest reasons plus a reliable reporter. Each extra test strictly strengthens the first, yet the two extra tests vary independently. The illustrative cutoff of two thirds and the one-token separating samples use [Reliability](../PhilLib/Epistemology/Reliability.lean). These choices establish logical separation. They supply no empirical reliability estimate or general recommendation about a cutoff.
