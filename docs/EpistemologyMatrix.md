# Six questions about knowledge and justification

[Comparison diagrams](Graph.html) · [Attributions](Derivations.md) · [Classic cases](CaseFidelity.md) · [Local tests](../PhilLibTest/EpistemologyMatrix.lean)

The [question matrices](Matrix.md) extend these examples with joint tests on frames, belief, JTB and reliability. See [token assessments and evidence](Alignment.md#from-belief-tokens-to-verdicts) for the extension from single observations to missing or multiple samples.

Each row compares specified readings. **Indexed** links to a comparison in the public library. **Tested** identifies a Lean check in the test suite or a direct statement outside the comparison index. **Open** identifies a question the current setup leaves undecided. The additional tests are PhilLib deductions. The [passage notes](Audit.md) and theorem attributions document the sources of the underlying readings.

| Question | Result and background | Limit |
| --- | --- | --- |
| JTB and no false lemmas | **Indexed** · [Adding clean premises strictly strengthens JTB](Graph.html#PhilLib.FalseLemmas.augmentation_strict). Among JTB episodes, [clean premises and success against relevant alternatives vary independently](Graph.html#PhilLib.FalseLemmas.independent_checks). | The stronger condition is the conjunction. A direct perception can pass the premise test vacuously. |
| Sensitivity and safety | **Tested** · In the [zoo model](../PhilLib/Epistemology/Tracking.lean#L152) neither implies the other at radius two. [Uniform agreement](../PhilLibTest/EpistemologyMatrix.lean#L17) has an exact condition on the false worlds when the content is true somewhere. | This quantifies over observation maps. A particular method can agree even where the condition fails. |
| Process reliability and evidentialism | **Tested** · [One threshold](../PhilLibTest/EpistemologyMatrix.lean#L77) requires agreement of verdicts on evidence duplicates. [All thresholds](../PhilLibTest/EpistemologyMatrix.lean#L63) require agreement of rates. | The classifier is fixed and the score is a finite frequency. A [change of classifier](Graph.html#PhilLib.Reliability.generality) can reverse verdicts. |
| Internalism and externalism | **Indexed** · [Duplicate divergence](Graph.html#PhilLib.Reliability.divergence_iff) is exactly failure of determination by a given base. [A process criterion conflicts with a constant base](Graph.html#PhilLib.Reliability.demon_conflict) in the paired environments. | A theory that merely permits divergence need not demand it. [Access and mentality](Graph.html#PhilLib.Reliability.access_strict) require separate descriptions. |
| Knowledge first and evidence first | **Tested** · [E = K, evidential determination and a reliability verdict coexist](../PhilLibTest/EpistemologyMatrix.lean#L92). **Open** · Explanatory priority in either direction. | [Two inclusions](Graph.html#PhilLib.Evidence.identity_iff) give extensional equality. Neither a grounding order nor a reduction of knowledge follows from that definition. |
| Foundationalism and coherentism | **Tested** · [A common model](../PhilLibTest/EpistemologyMatrix.lean#L131) combines finite routes to basic claims with deductive coherence. [Excluding derivable basics](../PhilLibTest/EpistemologyMatrix.lean#L146) makes those requirements incompatible. | **Open** · Independence for richer theories of justification. The chosen coherence test concerns collective entailment. |

## Which worlds can distinguish the two tracking tests?

Fix the actual world, ranking, radius and proposition. Sensitivity checks all closest false worlds, including ties. Safety checks all false worlds within the radius. When a true world exists, the two tests agree for every observation map exactly when those sets coincide. To detect a difference, present a true world at one disputed false world and leave all other observations accurate. This argument relies on freedom to choose the method.

If the proposition is false everywhere, no observation can present a true instance. [Both tests then pass](../PhilLibTest/EpistemologyMatrix.lean#L51) even if the sets differ. Neither test alone requires actual belief. The [full tracking analysis](../PhilLib/Epistemology/Tracking.lean#L34) adds belief, truth and adherence.

## What counts as a duplicate?

In the [paired test](../PhilLibTest/EpistemologyMatrix.lean#L92), both cases share a narrow description. One knowledge set contains the sole proposition and the other is empty. With evidence set equal to knowledge, the process verdict varies with evidence. Giving both cases the same total evidence leaves their process scores untouched and defeats evidential determination. Conversely, even [unequal scores](../PhilLibTest/EpistemologyMatrix.lean#L182) can pass the same cutoff.

The [twin trilemma](Graph.html#PhilLib.Evidence.evidence_trilemma) holds fixed a known truth in one case that is false in its duplicate. Including knowledge in evidence, factivity of evidence and internal determination of evidence cannot then coexist. Each pair has its own witness on that background. [Enriching the description](../PhilLib/Epistemology/EvidenceBase.lean#L37) to include knowledge removes the required duplicate. This changes a premise of the conflict.

## Can the conjunction be basic?

Use three claims, two conjuncts and their conjunction. The conjunction has no outgoing request for a reason. Each conjunct cites the conjunction, so each offered reason entails its target. Meanwhile the two conjuncts jointly entail the conjunction. Every claim has a finite route to a basic claim and the family passes the [single-deletion test](Graph.html#PhilLib.Coherence.deletion_iff).

If the other claims entail each nonbasic claim, [only basic claims remain to be checked](../PhilLibTest/EpistemologyMatrix.lean#L110) beyond consistency. A further exclusion principle forbids any basic claim entailed by the rest. Deductive coherence then rules out every basic node. The system has a start node, so finite routes to basic claims become impossible. [Separate witnesses](../PhilLibTest/EpistemologyMatrix.lean#L162) show that each side remains satisfiable under the exclusion principle. The coherent witness repeats one content at two nodes. Requiring distinct contents would call for another witness.
