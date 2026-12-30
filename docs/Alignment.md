# Comparing readings across model classes

[Question matrices](Matrix.md) · [Cross-module vocabulary](Vocabulary.md) · [Common interfaces](../PhilLib/Foundations/Alignment.lean) · [Transfer criteria](WitnessTransfer.md) · [Semantic consequence](Semantics.md)

[Worked clients](Reuse.md) show how to transport eight comparisons with `Alignment.compare` and when preserving sentence truth can lose a countermodel. For a direct image under a translation, `Alignment.translated_claim` requires the reduct to represent each occupied region of the two theories. See [examples with omitted models](../PhilLibTest/ComparisonReuse.lean).

## What is shared

An alignment supplies two projections from one class of cases. For a case c, compare the left reading at its left projection with the right reading at its right projection. It can model partial coverage, multiple descriptions of one model, or an inventory of observed tokens. State which cases are admitted before interpreting a comparison.

| Question | Interface | Separate obligation |
| --- | --- | --- |
| Do two sentences hold under the same interpretation? | [Satisfaction and theories](Semantics.md) | Specify a pointed or global model and the sentence language. |
| Do two policies agree on particular cases? | [Alignment](../PhilLib/Foundations/Alignment.lean) | Justify both projections and check the represented range. |
| Which worlds count for a modal judgment? | [Intensions and accessibility](../PhilLib/Logic/Basic.lean) | Supply distinct relations for each modality. Agent indexing and frame conditions are optional. |
| Which agents share information? | [Partitions](../PhilLib/Epistemology/Agreement.lean) and [belief conditions](../PhilLib/Epistemology/KnowledgeBelief.lean) | A partition is stronger than an arbitrary belief relation. |
| Can one observation recover another? | [Determination](../PhilLib/Logic/Determination.lean) | Equal input must preserve the target on all represented pairs. |
| What is the domain of quantification? | [Inventories](../PhilLib/Metaphysics/Actualism.lean) and [time](../PhilLib/Metaphysics/TemporalOntology.lean) | Keep occurrence apart from counting. A chronological relation adds structure absent from a bare inventory. |
| What makes two descriptions denote the same thing? | [Partial designation](../PhilLib/Language/Designation.lean) | Choose access, a test language and the treatment of missing bearers. |
| Is this a preferred alternative? | [Preferences](../PhilLib/Social/Preferences.lean) | Check score direction, ties, completeness, scale and menu. |

## Reading the bounds

At one right model, consider the left verdicts on all cases representing it. A positive case forces the right verdict under forward implication. A negative case forbids that verdict under reverse implication. Thus an equivalent verdict lies between existential and universal projection. With both sorts of case present there is no such verdict. With no representatives the right verdict is unconstrained.

```lean
import PhilLib.Foundations

open PhilLib PhilLib.Semantics PhilLib.Comparison

example {C A B : Type} (a : Alignment C A B) (p : A → Prop)
    (preserved : Determines a.right (p ∘ a.left)) :
    ∃ q, Equivalent (p ∘ a.left) (q ∘ a.right) :=
  (a.representable_iff p).mpr preserved
```

The quantification is over all predicates. An equivalent predicate need not be definable in a chosen language. If a representation exists, it is unique on the entire right type exactly under surjectivity of the right projection. The [checks on incomplete coverage](../PhilLibTest/Alignment.lean) vary a missing point, an empty composition, utility scales and intervention records. For composition, match the middle descriptions. A nonempty case on either side alone cannot guarantee a common witness. A satisfaction-preserving translation supplies a special alignment through its reduct.

## Reading a matrix as a theorem

The columns of the evidence display record what happens at one common case. In order they ask for both verdicts, the first alone, the second alone and neither. The predicates may themselves describe validity in a nonclassical logic. The four columns concern their status in Lean's metalanguage.

| Relation from the first position to the second | Both | First alone | Second alone | Neither |
| --- | --- | --- | --- | --- |
| Strict implication | Required | Excluded | Required | Free |
| Equivalence | Free | Excluded | Excluded | Free |
| Conflict | Excluded | Required | Required | Free |
| Independence | Required | Required | Required | Required |

[The region calculus](../PhilLib/Foundations/Regions.lean) proves the interpretation of all eight binary labels in both directions. `matrix_sharp` shows that every choice of the free entries is possible if we may choose the carrier and both predicates afresh. A question mark in an individual diagram has this limited sense. For instance, equivalence allows both positions to fail everywhere. A separate witness could establish that both instead hold somewhere.

The comparison labels alone can lose information. Take two identical predicates. On a one-point class let both hold everywhere. On a two-point class let both hold only at the first point. [All eight labels agree](../PhilLibTest/Regions.lean), but only the second class has a point satisfying neither position. A transfer of the full profile has to preserve that point's verdicts.

```lean
import PhilLib.Foundations

open PhilLib.Comparison

example {A B : Type} (f : B → A) (P Q : A → Prop)
    (cover : ∀ r a, matchesCell P Q a r → ∃ b, matchesCell P Q (f b) r)
    (h : Conflict P Q) : Conflict (P ∘ f) (Q ∘ f) :=
  (matrix_transfer ((region_coverage P Q f).mpr cover) .Conflict).mp h
```

This example uses a sufficient condition for all binary claims. For conflict alone the [witness transfer lemma](../PhilLib/Foundations/WitnessTransfer.lean) needs only one witness for each position. A function missing models can suffice. To compare two readings on different types, first establish the intended verdicts on the chosen alignment. Then check whether each projection preserves the particular witnesses the conclusion needs.

## Two changes of interpretation

### Change the object vocabulary

The [support matrix](Matrix.md#panel-designated-support) starts with two propositional letters. Restrict it to just one with no constants and keep negation, conjunction, disjunction and a single positively designated conclusion. In [AtomScope](../PhilLib/Logic/AtomScope.lean) an assignment giving both supports to that letter gives both to every formula by induction. It cannot falsify a conclusion. Removing that assignment does not change consequence.

Consequently FDE and K3 have the same valid sequents on this fragment, and LP and classical validity coincide. The first pair is strictly included in the second because a gap refutes excluded middle. Adding a second independent letter allows a glut on the first and falsity alone on the second. Explosion now separates K3 and LP in the other direction. This proves the precise lower bound for independence.

```lean
import PhilLib.Logic.AtomScope

open PhilLib.ManyValued

example (s : Sequent Unit) : Consequence .lp s ↔ Consequence .classical s :=
  (no_second_atom (fun ⟨a,b,h⟩ => h (Subsingleton.elim a b)) s).2
```

### Change the observation protocol

The [awakening matrix](Matrix.md#panel-positive-tuesday) treats the Monday announcement as certain. [DaySignal](../PhilLib/Decision/DaySignal.lean) instead uses one report with relative likelihoods on Monday and Tuesday. It assigns the same positive likelihood to the two Mondays. If Heads already has probability one half before the report, then its probability remains one half precisely when the report carries no information between days or the Tuesday weight is zero.

Take weights 3, 2, 2 for Heads Monday, Tails Monday and Tails Tuesday. A report twice as likely on Monday yields 6, 4, 2. Heads now has probability one half, although neither the prior waking book nor restriction to Monday gave that value.

```lean
import PhilLib.Decision.DaySignal

open PhilLib.SleepingBeauty

example (w : Weights) (p : PreservesPrior w) (t : 0 < w.t2) :
    ¬ PreservesPrior (received ⟨2,1,by decide⟩ w) := by
  intro h
  exact ((signal_boundary _ w p).mp h).elim (by decide) (Nat.ne_of_gt t)
```

[Betting before sleep](Matrix.md#panel-waking) changes a different assumption. A single offer per trial charges once under either toss. An offer accepted at every awakening charges twice under Tails. The price comparison assumes additive ticket payoffs and a fair Sunday coin. It does not determine the correct waking belief.

## When the same word recurs

- [Numerical reports](../PhilLib/Epistemology/Standards.lean) and sample frequencies have the same bounded fraction representation. Both conversions preserve the unreduced numerator and denominator. Numerical equivalence allows representations of different sizes. A shared fraction alone cannot license interpreting a prior as an observed rate.
- [Belief](../PhilLib/Language/BeliefContent.lean) as truth throughout the alternatives agrees with a speaker view precisely when the alternative set is inhabited. A fixed presented world reproduces the same verdicts exactly when every live world has that description. With identity as description and the full predicate language this forces a singleton. A coarse description can conceal disagreement. See the [mistaken observation matrix](Matrix.md#panel-speaker-observation).
- [Consequence](../PhilLib/Logic/SupportSemantics.lean) in four support logics embeds into the general satisfaction interface without making negation Boolean. Supported negation rules out positive support for every formula exactly at valuations without atomic gluts. Inferring supported negation from failed satisfaction instead needs the absence of atomic gaps. The [four-logics matrix](Matrix.md#panel-designated-support) orders valid sequents using this interface.

The [vocabulary guide](Vocabulary.md) distinguishes shared representations, conditional matches, directional maps, lossy projections and unrelated uses. It lists separate roles together when a name has several senses. Start with [possible](Vocabulary.md#name-possible). Two action models can induce exactly the same accessible worlds. One agent chooses either outcome directly and the other faces both outcomes after every choice. They agree on modal possibility and disagree on what the agent can guarantee.

[Boundary tests](../PhilLibTest/Vocabulary.lean) vary the denominator, the coarseness of the description and the admission of gaps and gluts.

## Three bridges

### From belief tokens to verdicts

[Evidentialism, p. 15](https://joelvelasco.net/teaching/5311/feldmanconee85-evidentialism.pdf) motivates an evidence constraint. [Goldman’s discussion of reliable processes](https://www.andrew.cmu.edu/user/kk3n/epistclass/goldmanjust.pdf) motivates the process reading. [Standards](../PhilLib/Epistemology/Standards.lean) uses finite observed rates under a fixed classifier. It asks if one total propositional verdict can respect recorded token assessments and agree on evidence duplicates. This imposes an extra relation between two units of justification. It leaves unrecorded contents free, subject to the evidence constraint.

A split across duplicates blocks compatibility. For conflict the process standard must itself have a model. Two incompatible tokens within a single case defeat that condition. The [tests](../PhilLibTest/Standards.lean) also vary the classifier and allow knowledge to coincide with evidence. The latter is an extensional variant of [Williamson’s equation](https://fitelson.org/epistemology/williamson.pdf), with no ordering of explanatory priority.

### From counterparts to partial terms

[Lewis, pp. 114–118](https://andrewmbailey.com/dkl/Counterpart_Quantified.pdf) motivates candidate quantification. Compare [Kripke’s account of rigidity in Lecture I](https://warwick.ac.uk/fac/soc/philosophy/news/seminars/consciousness/kripke_nn_lectures_i_ii.pdf). The library asks a representation question under universal accessibility. A partial map can match all guarded tests exactly when each world has at most one candidate. Required designation needs exactly one. Stability further constrains the map. With self-representation it prohibits displacement. Two disjoint singleton populations create a conflict between stability and total representation. [Overlap can restore compatibility](../PhilLibTest/DesignationLimits.lean). A vocabulary restricted to [world-only tests](../PhilLibTest/Designation.lean) may conceal twins.

### From weak ballots to choice and risk

[Arrow’s ordering assumptions](https://www.stat.uchicago.edu/~lekheng/meetings/mathofranking/ref/arrow.pdf#page=4) include comparability. For incomplete input the library defines strict preference by the weak comparison and failure of its reverse. Recovering weak preference by absence of strict defeat is exact precisely under completeness. It can work even for cycles.

[Portmore, condition (1)](https://www.public.asu.edu/~dportmor/Consequentializing_Moral_Theories.pdf#page=7) motivates the test of an undefeated outcome. The comparison fixes one score and one menu on both sides. It does not model the reasons that would make such a preference fitting. At certainty maximization agrees with avoiding strict defeat. Ties and an unbounded menu test multiplicity and nonexistence.

[Anscombe and Aumann, §3](https://pages.stern.nyu.edu/~dbackus/Exotic/1Ambiguity/AnscombeAumann%20AMS%2063.pdf) distinguish utility scale and lottery ordering. With natural scores and equally weighted tickets, expected utility is invariant under every regrading that preserves strict prize comparisons exactly when there are at most two prizes. The general conflict concerns allowing all ordinal regradings of the input scale. [Positive affine changes](../PhilLibTest/Preferences.lean) preserve the comparisons.

The bridges and matrix proofs are PhilLib deductions. The sources motivate the readings. Equality of verdicts at a fixed interpretation supplies no historical attribution, synonymy, reduction or causal explanation.
