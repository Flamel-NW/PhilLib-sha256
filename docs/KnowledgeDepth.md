# Checking the scope of four comparisons

The [group reassessment](GroupReview.md) distinguishes evidence for the premises from results obtained in Lean. The formal comparisons below use the earlier modules unchanged. The [regression tests](../PhilLibTest/KnowledgeDepth.lean) exercise both the general laws and their boundary cases.

## Can every observer miss something without missing the same thing?

[Fitch, pp. 138–139, Theorems 4 and 5](https://www.scribd.com/document/391698279/Fitch-1963) considers first a single agent and then everyone across all dates. The [published article](Bibliography.md#fitch-1963) uses the same argument for both. [FitchScope](../PhilLib/Epistemology/FitchScope.lean) asks a further question. Does an unknown truth for each observer and date give a common truth that nobody ever knows?

* A common gap supplies a separate gap everywhere by using the same truth each time.
* For the [reverse direction](Graph.html#PhilLib.Epistemology.FitchScope.strongest_iff), suppose there is an admitted truth that entails every admitted truth at the history in question. Anyone who knows this strongest truth knows all the others. In this extensional model a stronger content is identical to its conjunction with the weaker content. Conjunction elimination suffices.
* With [all predicates](Graph.html#PhilLib.Epistemology.FitchScope.full_iff) the singleton history supplies that strongest truth. This is a feature of the representation. Fitch does not state the quantifier exchange.

Now admit only two reports, one for each coordinate of a pair of bits. At (true, true) each of two observers knows one report and misses the other. [Separate gaps persist without a common gap](Graph.html#PhilLib.Epistemology.FitchScope.bits_strict). Neither observer knows the conjunction, which would describe that single history. The restriction here concerns witnesses of ignorance. The [separate knowability test](MeaningDepth.md) changes the scope of the knowability principle.

## What happens to an edge when a mediator is omitted?

[Pearl, Causal inference in statistics, pp. 133–134](https://ftp.cs.ucla.edu/pub/stat_ser/r350.pdf#page=38) distinguishes holding a mediator fixed by intervention from assigning its value under a baseline treatment. In [Mediation](../PhilLib/Science/Mediation.lean), a unit is a fixed background value. The three tests ask whether **some** unit and treatment contrast produce different outcomes. Outcome values only need equality. Population averages, sampling and identification from available data require separate assumptions.

For binary treatment `x` and mediator `z = x`, compare changing the treatment while freezing the mediator at its baseline value with letting the mediator respond.

| Outcome equation | Natural direct change | Total change |
| --- | --- | --- |
| Treatment alone | Yes | Yes |
| Mediator alone | No | Yes |
| Exclusive disjunction of treatment and mediator | Yes | No |
| Constant | No | No |

The comparison `independent` constructs all four cases. The two-variable edge criterion detects total change after substitution of the mediator equation. The equivalence `stable_iff` recovers the natural direct test when treatment cannot affect the mediator. A controlled intervention can also reach a value no baseline treatment produces. For instance, a mediator constantly false can conceal an effect that requires setting it to true.

## Who has to know, and which grounds have to survive?

[Carter and Nickel, On Testimony and Transmission, §2](https://www.research.ed.ac.uk/files/17362040/testtransmission.pdf#page=4) discuss a response to the creationist teacher case. The immediate speaker may lack knowledge while an earlier source knew the content. [Transmission](../PhilLib/Epistemology/Transmission.lean) checks for a knower on a finite path ending at that particular speaker. A knower elsewhere in the network does not suffice. The stronger TEP-N* proposal discussed in the article also examines the first speaker and the non-testimonial basis of that speaker’s knowledge. The present network does not encode that basis.

In a three-episode relay, the first and last episodes have knowledge while the middle one lacks it. This separates `UpstreamSource` from `Necessary`. If no speaker received an earlier report, the predicates coincide. Neither conclusion claims that the mere presence of a knower suffices for acquisition.

A path alone does not establish temporal priority. Suppose each of two speakers reports to the other and only the second knows. The second can count as a source for the very report the second receives. [Excluding a return path](Graph.html#PhilLib.Testimony.prior_strict) rules out this witness. [On acyclic networks](Graph.html#PhilLib.Testimony.acyclic_iff) the two tests coincide. Neither test by itself demands that the source acquired knowledge without testimony.

[Owens, p. 228](https://davidowensphilosophy.com/wp-content/uploads/2017/04/12-david-owens-chap10-v1.pdf#page=18) distinguishes justification by a proof from a hearer’s grounds for acquiring a belief. The [inheritance discussion](https://plato.stanford.edu/entries/testimony-episprob/) motivates a separate question about how many grounds the two parties share. An acquiring hearer can share one of two grounds and lack the other. Under at most one reason per speaker the two retention tests coincide, even when a speaker has none. In that case both tests reject an acquisition. Shared identifiers alone do not show that the hearer acquired the ground from the speaker.

## What if an answer remains uncertain?

[Jeffrey, Subjective Probability, chapter 3](https://fitelson.org/probability/jeffrey_subjective_probability_the_real_thing.pdf#page=68) distinguishes conditioning on a settled answer from revising weights under invariance of the conditional distributions. [Jeffrey](../PhilLib/Epistemology/Jeffrey.lean) represents the two-answer calculation with integer prices.

For an event A, let E and its complement both have positive prior probability. Under rigidity the new price is

```text
Q(A) = P(A | E) Q(E) + P(A | ¬E) Q(¬E).
```

The forward proof splits A into disjoint parts. For the converse, apply the same equation to each part separately. This recovers the two conditional constraints, even when the posterior gives one part of the partition zero total weight. Only **prior** cell probabilities are denominators.

| State | Prior | Uncertain evidence | Certain evidence |
| --- | --- | --- | --- |
| First, in E | 1/3 | 2/5 | 1/2 |
| Second, in E | 1/3 | 2/5 | 1/2 |
| Third, outside E | 1/3 | 1/5 | 0 |

Both revisions preserve equal weights within E. Only the last satisfies ordinary conditioning on E. Conversely, putting all weight on the first state makes E certain but violates rigidity. The comparisons leave open what experience warrants any particular posterior cell weights.
