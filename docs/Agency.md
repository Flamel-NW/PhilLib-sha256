# Action, rightness and moral judgment

[Theory register](Theories.md) · [Tests](../PhilLibTest/Agency.lean) · [Reading and scope records](Audit.md)

Three questions recur across these comparisons. What does the agent do and for what reason? What standard would license the act? What kind of commitment does a judgment about it express? The implementations allow an answer to one question to change while the inputs to the other two remain fixed.

## Judging acts, rules and distributions

### Consequences and total welfare

[Bentham, chapter IV, paragraph V](https://laits.utexas.edu/poltheory/bentham/ipml/ipml.c04.html) describes the aggregation of individual benefits and harms. The [population ranking](../PhilLib/Ethics/Population.lean) already takes the resulting sum as an input. [Consequences](../PhilLib/Ethics/Consequences.lean) adds a feasible menu. Each act yields a population and each comparison concerns acts in that menu. Consequences here are actual. The model presupposes comparable individual welfare and uses nonnegative totals. It omits risk, measurement of individual pleasure and many other features of Bentham's proposal.

On one menu, maximization respects identity of outcomes. There is a converse under a nonemptiness assumption. Assign value one to every outcome of a permitted act and zero elsewhere. If two acts with identical outcomes must share a verdict and at least one act is permitted, this score selects exactly the permitted acts. The constructed ranking uses the permission set itself. It supplies no argument for why that set is morally appropriate, and the same score need not work after a menu change. Compare [Consequentialism, §§1–2 and 5](https://plato.stanford.edu/entries/consequentialism/).

The inherited comparison of average and total welfare illustrates why this distinction matters. When all acts produce the same population size, their maximizing sets coincide. Compare an act producing one person at ten units of welfare with one adding a second person at one unit. The total criterion selects the larger population. The average criterion selects the smaller one. This strengthens a reversal of rankings to a conflict of permissions on this particular two-act menu.

### Codes of conduct

A code prescribes one action in each of two circumstances. Compare the values of full compliance in both with equal weights. If either prescription may be replaced independently while remaining in the set of available codes, an optimal code prescribes a local optimum in each circumstance. A suboptimal recommendation could be improved without sacrificing the other. The converse follows by addition. See [Rule Consequentialism, §§6 and 8](https://plato.stanford.edu/entries/consequentialism-rule/) for more demanding models of acceptance and discussion of collapse.

| Act | Value in circumstance 1 | Value in circumstance 2 | Sum for a uniform code |
| --- | ---: | ---: | ---: |
| true | 1 | 0 | 1 |
| false | 0 | 2 | 2 |

On the restricted menu of uniform codes, the best code sacrifices the optimum in the first circumstance. The policy choosing true first and false second would score three if available. The difference in permissions follows from the restriction on available rules.

### Individual complaints

[Contractualism, §§3.1–3.2](https://plato.stanford.edu/entries/contractualism/) contrasts objections grounded in one person's reasons with sums of complaints across persons. [Complaints](../PhilLib/Ethics/Complaints.lean) deliberately supplies a strong comparison rule. A person can defeat one principle by citing a rival when that person's complaint against the first exceeds every person's complaint against the rival. Equal strengths do not defeat one another. The reasons that give each complaint its strength are inputs. This lets the ordering respond to such features as discrimination even when the distribution of welfare stays fixed. The rule idealizes reasonable rejection. Scanlon's account is richer than a numerical minimax procedure, particularly about ties and aggregation. See the [two-against-one rescue](PracticeReview.md#equal-claims-and-unequal-numbers) for a strict separation and the equal-size condition for agreement.

A proposal passes exactly when, for each rival, every objection can be matched by some objection to the rival. When each proposal has a strongest objector, it suffices to compare the top strengths. The distinction matters even if everyone agrees on an interpersonal welfare scale.

| Policy | Burdens | Largest complaint | Total welfare relative to five units per person |
| --- | --- | ---: | ---: |
| Concentrate | (5, 0) | 5 | 5 |
| Distribute | (3, 3) | 3 | 4 |

The individual test chooses distribution. Summing burdens favors concentration. The theorem `utility_iff` verifies the connection to welfare on every such bounded two-person menu, then `utility_conflict` proves disjointness on this one. When a burden falls from two to one alongside a fixed larger burden of four, the aggregate improves but the largest burden does not change.

```lean
import PhilLib.Ethics.Complaints

open PhilLib PhilLib.Complaints

example : ¬ Consequences.Best (welfare burden 5) false :=
  fun h => utility_conflict.incompatible ⟨false, (distributed_iff _).mpr rfl, h⟩
```

### Universal adoption

[Kant, Groundwork II, the second example](https://www.earlymoderntexts.com/assets/pdfs/kant1785_chapter2.pdf#page=13) asks whether the practice enabling a deceptive loan could survive the general adoption of the borrower's maxim. Compare [Kant’s Moral Philosophy, §5](https://plato.stanford.edu/entries/kant-moral/). [UniversalLaw](../PhilLib/Ethics/UniversalLaw.lean) tests one interpretation of practical self-defeat. The formula of humanity, contradictions in the will and perfect versus imperfect duties call for separate tests.

The agent in need proposes to obtain funds by making a false promise. The example uses an explicit dependence of trust on adoption. Any nonadopter suffices to sustain trust. In a population of two agents both in need, each could succeed alone and neither could succeed if both adopted the maxim. If one falls outside the triggering circumstances, the outcome changes. A separate example assigns the deceptive act a higher act score than the transparent alternative. The two criteria then have no common winner. Changing the ranking could remove this conflict.

### Dispositions

[Aristotle, Nicomachean Ethics II.4](https://classics.mit.edu/Aristotle/nicomachaen.2.ii.html) distinguishes doing what a virtuous person does from performing the act knowingly, for its own sake and from stable character. [Character](../PhilLib/Ethics/Character.lean) supplies separate inputs for conduct, understanding and motivation in each circumstance. A represented range of circumstances operationalizes stability. Real stability need not require exceptionless behavior under arbitrary perturbations. The model presupposes an appropriate response and leaves open how practical wisdom identifies it. See [Virtue Ethics, §1](https://plato.stanford.edu/entries/ethics-virtue/).

The behavior test can be passed throughout by a person with an opportunistic motive. Conversely, even a well-motivated performance on one occasion fails to certify reliable conduct elsewhere. A stronger observation regime sees motives and understanding too. With unrestricted profiles, the only samples that establish disposition in every case cover every circumstance. To prove necessity, give a person the appropriate motive exactly in the observed cases.

## Actions and explanations

### Descriptions, intentions and side effects

The [action survey, §2.2](https://plato.stanford.edu/entries/action/) discusses the light-switch example. A single action can be intentional under one description even though another true description gives no part of the agent's aim. [Intention](../PhilLib/Action/Intention.lean) assigns plans to actions and separates deliberate ends, adopted means and foresight. See [Intention, §4](https://plato.stanford.edu/entries/intention/) on the planning function.

[Davidson’s example](SourceReview.md#review-intention) leaves the agent unaware of the alert. [Descriptions](../PhilLib/Action/Descriptions.lean) compares it with the anticipated variant. In the light-switch plan, illuminating the room is an end and flipping the switch an adopted means. Alerting someone is anticipated in this variant. Only the first two descriptions belong to the least set containing the ends and closed under adopted means. A circular chain of possible means with no end cannot make the action intentional on this account.

[Aquinas, Summa Theologiae II–II, 64.7](https://www.newadvent.org/summa/3064.htm#article7) contrasts an intended effect with another effect of the same act and discusses proportionality. [DoubleEffect](../PhilLib/Ethics/DoubleEffect.lean) uses a later four-condition reconstruction discussed in [Doctrine of Double Effect, §1](https://plato.stanford.edu/entries/double-effect/). The contribution of harm to a good outcome is a causal question. The role assigned to harm in an agent's plan is an intentional question. Neither an effect's temporal order nor its foreseeability settles the two questions.

In the four-clause model, the act must be eligible, the harm outside the plan, the good obtained independently of the harm and the harm proportionate to the good. An agent might wrongly believe that harm was needed and adopt it as a means. Conversely an agent might overlook an actual causal intermediary. Both cases fail the test for different reasons. If every harmful causal intermediary is adopted as a means, the intentional condition already rules them out. The two criteria become dependent under that extra premise.

```lean
import PhilLib.Ethics.DoubleEffect

open PhilLib.DoubleEffect

example : Side (routes False True True) ∧ ¬ Permitted (routes False True True) :=
  ⟨(routes_side ..).mpr id, fun h => h.2.2.1 ⟨rfl, rfl, trivial⟩⟩
```

### What moved the agent?

[Reasons for Action, §§2–4](https://plato.stanford.edu/entries/reasons-just-vs-expl/) distinguishes considerations favoring an action from those in light of which the agent acts. [Reasons](../PhilLib/Action/Reasons.lean) uses considerations as the common domain. A false appearance may enter a deliberation and move someone. The model reserves normative force for considerations that obtain and count in favor. Guidance is primitive to make room for the [problem of causal deviance](https://plato.stanford.edu/entries/action/).

Having a good reason and having a motive can involve two different considerations. One can be a neglected fact and the other a mistaken belief. The separate existence claims are weaker than having a motive that is itself a good reason. Even a true consideration can cause the performance by distraction instead of guiding it. The theorem `plan_iff` connects rationalization to intention under a description. Rationalizing motives must cover the ends, pass to adopted means and stay within the plan. These three conditions are jointly necessary and sufficient for extensional agreement.

### What brought the decision about?

[Initiation](../PhilLib/Action/Initiation.lean) keeps causes of different sorts distinct. The [survey of incompatibilist theories, §§2–3](https://plato.stanford.edu/entries/incompatibilism-theories/) discusses positions on which an agent can exercise causal power even while events such as earlier deliberation contribute to the decision. Separating agents and events makes it possible to test extra exclusion assumptions.

The graph reuses the [nonempty event paths](../PhilLib/Epistemology/CausalKnowledge.lean) developed for epistemology. If the target has no parent event, any agent source of it must act directly. In the relay example an agent produces an earlier event, which in turn produces the target. Thus being an agent source is weaker than directly producing the target. A separate test permits the agent and an event to be direct co-causes. Direct agent production, direct event contribution and uniqueness of the direct cause are jointly inconsistent. Any two can hold together. The uniqueness condition is particularly strong because even contributory causes count.

### Fixed pasts and alternative courses

[Histories](../PhilLib/Action/Histories.lean) compares histories that agree both about the past and the laws. See [Causal Determinism, §2](https://plato.stanford.edu/entries/determinism-causal/). The action read from each possible continuation can encode the final bodily movement or a finer description. Holding fixed the earlier history and the laws models one reading of an available alternative. It does not analyze the agent's power to realize every such continuation. See [Free Will, §§2.2–2.4](https://plato.stanford.edu/entries/freewill/) and [Frankfurt (1969)](https://doi.org/10.2307/2023833).

Reading an action from the complete continuation can discard information. Two continuations might differ only in the weather. Determinism fixes the final action, while a constant final action is compatible with these different futures. If the readout distinguishes every pair of different continuations within each fixed background, the converse follows.

The [controller model](../PhilLib/Ethics/Alternatives.lean) embeds into histories with a common past and law. Branches encode decisions and the readout applies the controller's response. Ownership of the actual process and absence of intervention can survive with no final-action alternative. Ownership in the open and standby cases must be supplied explicitly. The responsibility comparison isolates three claims.

| Two conditions retained | Witness | Third condition that fails |
| --- | --- | --- |
| Determinism and an alternative requirement | A constant future with no positive attribution | Positive attribution |
| Determinism and positive attribution | A constant future with responsibility on both branches | Alternative requirement |
| Alternative requirement and positive attribution | Distinct final actions and responsibility on both branches | Determinism |

The alternative requirement quantifies over positive judgments. If there are none, it is vacuously true. The proof uses this distinction to establish the minimality of the conflict.

## Moral assertions and embedded claims

### Success, error and stance independence

[Moral Realism](https://plato.stanford.edu/entries/moral-realism/) distinguishes minimal realism from stronger requirements on the independence of facts. [Moral Anti-Realism, §§1 and 3.2](https://plato.stanford.edu/entries/moral-anti-realism/) discusses error theories. [Realism](../PhilLib/Metaethics/Realism.lean) varies attitudes against a fixed background of circumstances. The test for independence concerns invariance of verdicts under that variation. It cannot by itself establish the direction of metaphysical explanation. The claim stock consists of positive moral predications. A theory assigning falsity to all of those predications can still accept their negations. Systematic error over all sentences of a classically negation-closed language would be incoherent.

The table of factual verdicts records true, false or no factual verdict. The cognitive test requires bivalence and an expressed belief. Success requires at least one true predication at the actual stance. A speaker can accept a true claim under the actual standard that would be false under another, satisfying minimal realism while failing the invariance test.

| One positive claim | Factual verdict | Expresses belief | Expresses practical attitude |
| --- | --- | --- | --- |
| Stance-independent successful report | True | Yes | No |
| Hybrid success at the actual stance | True | Yes | Yes |
| Systematic error | False | Yes | Optional |
| Pure expression | Absent | No | Yes |

On the cognitive domain, failed success is equivalent to systematic error. A practice of pure expression lacks success yet supplies no false verdict. More permissive readings of noncognitivism can allow truth talk or a belief component.

### The force of an unasserted antecedent

[Moral Cognitivism vs. Non-Cognitivism, §§1.1–1.2, 2.4–2.6 and 4.1](https://plato.stanford.edu/entries/moral-cognitivism/) discusses the embedding problem. [Embedding](../PhilLib/Metaethics/Embedding.lean) models the contribution of mixed factual and normative claims by sets of pairs. One coordinate gives the facts and the other specifies accepted normative standards. The formal semantics is inspired by Gibbard. A full account of disagreement, planning and attitude expression needs further psychology and pragmatics.

A state is a nonempty set of live pairs. A sentence is accepted when it holds at all of them. Every point can be made into a singleton state and each assignment to the mixed vocabulary can be realized by a pair. Consequently consequence over these states coincides with classical consequence in the [shared propositional language](../PhilLib/Logic/ManyValued.lean). This agreement of inferences does not imply that a speaker makes a factual report every time a normative sentence occurs.

Consider a claim p and a conditional from p to q. The antecedent need not be asserted when uttering the conditional. Its content can still be kept fixed, preserving detachment. If the embedded occurrence receives another interpretation, detachment for every conclusion works exactly when standalone endorsement entails the embedded interpretation pointwise. Taking the embedded interpretation itself as conclusion proves necessity.

Finally, an update can remove points without eliminating worlds. If the possibilities for facts and for norms vary independently, any possible normative update preserves the whole initial factual range. Correlations matter. Suppose two points agree that the normative letter and the factual letter match but one makes both true and the other both false. Accepting the norm removes the latter point and settles a previously open factual question. The formal counterexample permits all such matching pairs.
