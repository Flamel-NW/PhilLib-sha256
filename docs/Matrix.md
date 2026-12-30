# Theory comparison matrices

[Interactive view](Matrix.html) · [Structured matrix](Matrix.json) · [Alignments](Alignment.md) · [Proof graph](Graph.html) · [Comparison definitions](../PhilLib/Logic/Comparison.lean) · [Verified region constraints](../PhilLib/Foundations/Regions.lean)

These 20 panels check 112 unordered pairs on fixed interpretations. Each cell links to a Lean client proof. Read from row to column. A reversed arrow points back to the stronger reading. The diagonal repeats a position. Related public comparisons can use other carriers. Only the linked cell proves this particular pairing.

⇒! means strict implication with a positive instance and a counterexample to the converse. ⇔ means agreement on this class. × marks individual satisfiability with no common model. ⊥₄ marks all four combinations witnessed. An equivalence alone promises no positive instance.

The interactive index also covers 1054 binary predicate comparisons among 1103 named comparisons. A question mark means that this proof form alone does not settle a region. Rankings with a reversal and results about families or triples keep their own signatures. The display never infers an entailment from shared topic tags.

The [region theorem](../PhilLib/Foundations/Regions.lean) verifies the four entries for each binary relation. The extractor exports the constraints from Lean. Every combination of unspecified entries can be realized when predicates and carriers are unrestricted. For fixed theories, [additional information](../PhilLibTest/Regions.lean) may constrain them.

Each panel now tests a variation. The original question records what the base comparison left open or which interpretation it lacked. The 69 additional Lean checks concern the stated bridges and leave the base cells unchanged. Public results and test examples are linked separately. These variations are PhilLib deductions.

## Questions

- [Which conditions strengthen justified true belief?](#panel-premise-tests)
- [When can process verdicts extend to an evidentialist rule?](#panel-process-cutoffs)
- [Which modal frame conditions distinguish knowledge and belief?](#panel-epistemic-frames)
- [When do the knowledge and belief relations coincide?](#panel-mental-bridges)
- [Can one term represent counterpart necessity?](#panel-counterpart-designation)
- [When do local and comprehensive quantification coincide?](#panel-quantified-inventories)
- [What follows from physical realization of a mental property?](#panel-mental-inventory)
- [Does reference of one theoretical term require a unique theory realization?](#panel-theoretical-reference)
- [Does raising the probability suffice for high probability?](#panel-confirmation)
- [What does direction add to deductive explanation?](#panel-explanation)
- [Which temporal inventories can coexist?](#panel-temporal-freedom)
- [What changes when temporal occupants turn over?](#panel-temporal-turnover)
- [Can each pair of awakening constraints coexist?](#panel-waking)
- [What survives when Tuesday must have positive weight?](#panel-positive-tuesday)
- [Which inferences survive changing the admissible truth values?](#panel-designated-support)
- [Can a mistaken observation settle every conversational alternative?](#panel-speaker-observation)
- [What does the strict part of an ordering retain?](#panel-weak-recovery)
- [Which changes of utility scale can a lottery rule ignore?](#panel-utility-information)
- [Which two-person changes count as improvements?](#panel-distributive-improvement)
- [Does responsibility require an alternative action or a different route?](#panel-responsibility-alternatives)

<a id="panel-premise-tests"></a>

## Which conditions strengthen justified true belief?

Episodes have supported premises and alternatives covering actuality and the normal worlds.

- [Basic](../PhilLibTest/MatrixKnowledge.lean#L16) — Justified true belief
- [CleanBasis](../PhilLibTest/MatrixKnowledge.lean#L18) — Justified true belief with no false premises
- [Robust](../PhilLibTest/MatrixKnowledge.lean#L20) — Belief true throughout the relevant alternatives
- [Combined](../PhilLibTest/MatrixKnowledge.lean#L22) — Both the premise and the alternatives tests

| Row | Basic | CleanBasis | Robust | Combined |
| --- | :---: | :---: | :---: | :---: |
| Basic | · | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L33) | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L34) | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L38) |
| CleanBasis | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L33) | · | [⊥₄](../PhilLibTest/MatrixKnowledge.lean#L39) | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L40) |
| Robust | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L34) | [⊥₄](../PhilLibTest/MatrixKnowledge.lean#L39) | · | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L41) |
| Combined | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L38) | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L40) | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L41) | · |

A direct observation can pass the premise test vacuously. Which alternatives count remains a separate choice.

### Supply a bridge

A causal theory needs a production history. Supported premises alone do not identify a causal route.

**Interpretation**  Align the truth and belief components of a production history with a supported episode. For each premise used, require every final causal step to be inferential and its successful reconstruction to imply the premise's truth. In a separate hiring family the single premise determines accuracy of a warranted report.

**Result**  At any JTB, two reports with identical causes and warrant can disagree on appropriateness. With normal support and the final-step condition, an appropriate route entails JTB with no false premises, even for a common source. In the hiring family, causal appropriateness and relevance realize all four combinations with a premise actually used.

**Limit**  Endpoint agreement supplies no production route. Tracking every used premise in every last step is a sufficient extra assumption. The hiring variants stipulate a report and vary the actual winner and relevance policy.

- [Even with fixed endpoints, actual links and warrant, changing reconstruction changes the causal verdict at any JTB.](../PhilLibTest/ExtensionsKnowledge.lean#L22)
- [Sufficient coverage requires that each premise used be tracked by reconstruction on every possible final step.](../PhilLibTest/ExtensionsKnowledge.lean#L41)
- [On a stipulated warranted report tracking the sole hiring premise, causal adequacy and relevance vary independently.](../PhilLibTest/ExtensionsKnowledge.lean#L88)

[Explore](Matrix.html#premise-tests) · [Test source](../PhilLibTest/MatrixKnowledge.lean#L9) · [FalseLemmas.augmentation_strict](Graph.html#PhilLib.FalseLemmas.augmentation_strict) · [FalseLemmas.independent_checks](Graph.html#PhilLib.FalseLemmas.independent_checks)

<a id="panel-process-cutoffs"></a>

## When can process verdicts extend to an evidentialist rule?

Two cases, one proposition and one process type. Recorded tokens track current truth. Each cutoff may use a different rule.

- [StableRates](../PhilLibTest/MatrixKnowledge.lean#L55) — Equal rates on evidence duplicates
- [Moderate](../PhilLibTest/MatrixKnowledge.lean#L57) — Common rule at three quarters
- [Perfect](../PhilLibTest/MatrixKnowledge.lean#L59) — Common rule at one
- [Opposed](../PhilLibTest/MatrixKnowledge.lean#L61) — Evidentialist and process constraints conflict at three quarters

| Row | StableRates | Moderate | Perfect | Opposed |
| --- | :---: | :---: | :---: | :---: |
| StableRates | · | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L104) | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L105) | [×](../PhilLibTest/MatrixKnowledge.lean#L109) |
| Moderate | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L104) | · | [⊥₄](../PhilLibTest/MatrixKnowledge.lean#L111) | [×](../PhilLibTest/MatrixKnowledge.lean#L116) |
| Perfect | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L105) | [⊥₄](../PhilLibTest/MatrixKnowledge.lean#L111) | · | [⊥₄](../PhilLibTest/MatrixKnowledge.lean#L117) |
| Opposed | [×](../PhilLibTest/MatrixKnowledge.lean#L109) | [×](../PhilLibTest/MatrixKnowledge.lean#L116) | [⊥₄](../PhilLibTest/MatrixKnowledge.lean#L117) | · |

A missing or repeated token is permitted. A disagreement within one case can defeat extension without giving a conflict.

### Vary the background

How do the verdicts compare if each case can choose its own process classifier subject to a common evidence constraint?

**Interpretation**  Choose one admissible feature classifier per case for all its tokens. Require the total verdict on contents to be fixed by evidence, and separately test what happens when evidence must also fix the classifier.

**Result**  A choice exists exactly when each evidence class has a common verdict vector realizable in every member case. Fixed choices extend at every cutoff exactly when rates agree on duplicate evidence for each content. Two cases permit opposite pooling policies at three quarters but no evidence-fixed classifier. Rechoosing policies works at every cutoff while no single family works throughout.

**Limit**  The model tests finite frequencies and leaves classifier admissibility as a parameter. The separation uses Boolean labels and features with one token per case. Rechoosing a classifier after fixing a threshold changes the quantifier order.

- [Local classifiers can be selected exactly when each evidence class admits one verdict vector realizable in every case.](../PhilLibTest/ExtensionsKnowledge.lean#L130)
- [Holding the case choices fixed across all thresholds recovers numerical agreement on duplicate evidence.](../PhilLibTest/ExtensionsKnowledge.lean#L150)
- [At three quarters precisely opposite classification policies work, so a classifier fixed by evidence cannot work.](../PhilLibTest/ExtensionsKnowledge.lean#L202)
- [Rechoosing classifiers at each cutoff is strictly more permissive than fixing one choice per case across cutoffs.](../PhilLibTest/ExtensionsKnowledge.lean#L218)

[Explore](Matrix.html#process-cutoffs) · [Test source](../PhilLibTest/MatrixKnowledge.lean#L46) · [Standards.compatibility_iff](Graph.html#PhilLib.Standards.compatibility_iff) · [Standards.conflict_iff](Graph.html#PhilLib.Standards.conflict_iff) · [Standards.all_cutoffs_iff](Graph.html#PhilLib.Standards.all_cutoffs_iff) · [Standards.cutoff_strict](Graph.html#PhilLib.Standards.cutoff_strict)

<a id="panel-epistemic-frames"></a>

## Which modal frame conditions distinguish knowledge and belief?

All binary relations on two worlds with every proposition available for the modal schemas.

- [Preorder](../PhilLibTest/MatrixKnowledge.lean#L132) — S4 knowledge frames
- [Equivalence](../PhilLibTest/MatrixKnowledge.lean#L134) — S5 knowledge frames
- [Belief](../PhilLibTest/MatrixKnowledge.lean#L136) — KD45 belief frames
- [FactiveBelief](../PhilLibTest/MatrixKnowledge.lean#L138) — KD45 with factivity

| Row | Preorder | Equivalence | Belief | FactiveBelief |
| --- | :---: | :---: | :---: | :---: |
| Preorder | · | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L146) | [⊥₄](../PhilLibTest/MatrixKnowledge.lean#L147) | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L148) |
| Equivalence | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L146) | · | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L149) | [⇔](../PhilLibTest/MatrixKnowledge.lean#L150) |
| Belief | [⊥₄](../PhilLibTest/MatrixKnowledge.lean#L147) | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L149) | · | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L151) |
| FactiveBelief | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L148) | [⇔](../PhilLibTest/MatrixKnowledge.lean#L150) | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L151) | · |

These tests classify a single relation. S5 and KD45 agree on carriers with at most one world.

### Supply a bridge

A single accessibility relation does not specify how separate knowledge and belief relations interact.

**Interpretation**  Hold belief fixed and seek a separate epistemic relation satisfying knowledge implies belief and beliefs are known to be held. Both schemas range over all propositions.

**Result**  An S4 expansion exists exactly when belief satisfies positive introspection. For serial belief an S5 expansion exists exactly for KD45, and then relates precisely the worlds with identical belief alternatives. On two worlds S5 expandability strictly strengthens S4 expandability.

**Limit**  Seriality is explicit for the KD45 characterization. Replacing knowledge of belief with belief in knowledge changes the interaction principles, and restricting the language can invalidate the frame correspondences.

- [With knowledge implying belief and awareness of beliefs, S4 expansions need exactly positive introspection.](../PhilLibTest/ExtensionsKnowledge.lean#L277)
- [For serial belief, S5 adds negative introspection and determines the epistemic relation uniquely.](../PhilLibTest/ExtensionsKnowledge.lean#L281)
- [A serial two-world preorder can have the weaker expansion alone, while biased belief admits both.](../PhilLibTest/ExtensionsKnowledge.lean#L289)

[Explore](Matrix.html#epistemic-frames) · [Test source](../PhilLibTest/MatrixKnowledge.lean#L125) · [Epistemology.FrameScope.strict_of_distinct](Graph.html#PhilLib.Epistemology.FrameScope.strict_of_distinct) · [Epistemology.FrameScope.small_agreement](Graph.html#PhilLib.Epistemology.FrameScope.small_agreement)

<a id="panel-mental-bridges"></a>

## When do the knowledge and belief relations coincide?

Two worlds with S5 knowledge, serial belief and knowledge implying belief for every proposition.

- [Collapse](../PhilLibTest/MatrixKnowledge.lean#L170) — Equal knowledge and belief relations
- [Confidence](../PhilLibTest/MatrixKnowledge.lean#L172) — Believing each believed proposition to be known
- [Awareness](../PhilLibTest/MatrixKnowledge.lean#L174) — Knowing that each belief is held
- [Factivity](../PhilLibTest/MatrixKnowledge.lean#L176) — Factive belief

| Row | Collapse | Confidence | Awareness | Factivity |
| --- | :---: | :---: | :---: | :---: |
| Collapse | · | [⇔](../PhilLibTest/MatrixKnowledge.lean#L223) | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L224) | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L225) |
| Confidence | [⇔](../PhilLibTest/MatrixKnowledge.lean#L223) | · | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L226) | [⇒!](../PhilLibTest/MatrixKnowledge.lean#L227) |
| Awareness | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L224) | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L226) | · | [⊥₄](../PhilLibTest/MatrixKnowledge.lean#L228) |
| Factivity | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L225) | [⇐!](../PhilLibTest/MatrixKnowledge.lean#L227) | [⊥₄](../PhilLibTest/MatrixKnowledge.lean#L228) | · |

No introspection axioms are imposed on belief. The witness failing both weaker conditions switches worlds at each step.

### Vary the background

Which independence witnesses persist with positive introspection imposed on belief?

**Interpretation**  Keep S5 knowledge, serial belief and knowledge implying belief. Require positive introspection for belief and vary the cardinality of the common world domain.

**Result**  On two worlds either awareness of beliefs or factivity must hold. Both one-sided separations and joint satisfaction survive. Independence is equivalent to the existence of three distinct worlds. A deterministic, idempotent belief map witnesses the missing joint failure even with negative introspection.

**Limit**  Knowledge and belief relations vary together across the witness models. This cardinality criterion concerns awareness and factivity over full propositional domains and does not classify expansions of a particular fixed belief relation.

- [The two single failures and the joint positive case survive, but the original switching witness cannot be replaced on Bool.](../PhilLibTest/ExtensionsKnowledge.lean#L384)
- [Independence under positive introspection returns exactly at three distinct worlds, with a KD45 witness for the joint failure.](../PhilLibTest/ExtensionsKnowledge.lean#L394)

[Explore](Matrix.html#mental-bridges) · [Test source](../PhilLibTest/MatrixKnowledge.lean#L156) · [Epistemology.BeliefScope.awareness_iff](Graph.html#PhilLib.Epistemology.BeliefScope.awareness_iff) · [Epistemology.BeliefScope.independent_of_split](Graph.html#PhilLib.Epistemology.BeliefScope.independent_of_split)

<a id="panel-counterpart-designation"></a>

## Can one term represent counterpart necessity?

Lawful relations on a home subject and two twins in another world, using all world-indexed predicates and universal access.

- [Guarded](../PhilLibTest/MatrixMeaning.lean#L19) — Guarded designation
- [Stable](../PhilLibTest/MatrixMeaning.lean#L21) — Stable guarded designation
- [Required](../PhilLibTest/MatrixMeaning.lean#L23) — Designation required everywhere
- [Identity](../PhilLibTest/MatrixMeaning.lean#L25) — Same possibilities as identity

| Row | Guarded | Stable | Required | Identity |
| --- | :---: | :---: | :---: | :---: |
| Guarded | · | [⇐!](../PhilLibTest/MatrixMeaning.lean#L67) | [⇐!](../PhilLibTest/MatrixMeaning.lean#L68) | [⇐!](../PhilLibTest/MatrixMeaning.lean#L71) |
| Stable | [⇒!](../PhilLibTest/MatrixMeaning.lean#L67) | · | [×](../PhilLibTest/MatrixMeaning.lean#L72) | [⇔](../PhilLibTest/MatrixMeaning.lean#L73) |
| Required | [⇒!](../PhilLibTest/MatrixMeaning.lean#L68) | [×](../PhilLibTest/MatrixMeaning.lean#L72) | · | [×](../PhilLibTest/MatrixMeaning.lean#L74) |
| Identity | [⇒!](../PhilLibTest/MatrixMeaning.lean#L71) | [⇔](../PhilLibTest/MatrixMeaning.lean#L73) | [×](../PhilLibTest/MatrixMeaning.lean#L74) | · |

Stability concerns a partial bearer map. Identity agreement compares possibilities with the same existence guard. A selected twin cannot represent both twins for every test.

### Supply a bridge

Term expressibility in a specific syntax requires a language and interpretation. This panel ranges over maps.

**Interpretation**  On two worlds interpret names by fixed objects and allow nested terms to branch on one Boolean observation. A chosen name has a bearer only where its object exists. Test all guarded predications under universal access.

**Result**  With self-counterparthood, a term exists exactly when a guarded map exists, every counterpart has a name and indistinguishable worlds admit a stable guarded map. Singleton worlds separate missing names from missing discrimination. Two simultaneous counterparts defeat representation even with all names and a separating test.

**Limit**  The syntax has one observable test and no descriptive operators. The result concerns the full predication language on a two-world atlas. Restricting predicates can hide the difference between co-present twins.

- [A single world test must separate the worlds whenever the subject changes bearer.](../PhilLibTest/ExtensionsMeaning.lean#L123)
- [Singleton worlds separate failure of observation from failure of the naming vocabulary.](../PhilLibTest/ExtensionsMeaning.lean#L132)
- [Even complete naming and full discrimination cannot express two co-present counterparts.](../PhilLibTest/ExtensionsMeaning.lean#L154)

[Explore](Matrix.html#counterpart-designation) · [Test source](../PhilLibTest/MatrixMeaning.lean#L10) · [Language.Designation.guarded_iff](Graph.html#PhilLib.Language.Designation.guarded_iff) · [Language.Designation.required_iff](Graph.html#PhilLib.Language.Designation.required_iff) · [Language.Designation.stable_conflict](Graph.html#PhilLib.Language.Designation.stable_conflict) · [Language.Designation.required_strict](Graph.html#PhilLib.Language.Designation.required_strict)

<a id="panel-quantified-inventories"></a>

## When do local and comprehensive quantification coincide?

Two indices and two object labels. Each local occupant counts and every counted object occurs somewhere. Barcan uses universal accessibility.

- [Here](../PhilLibTest/MatrixMeaning.lean#L84) — Quantify only over local occupants
- [Broad](../PhilLibTest/MatrixMeaning.lean#L86) — Count every possible occupant
- [Barcan](../PhilLibTest/MatrixMeaning.lean#L88) — Barcan schema on the counted range
- [Fixed](../PhilLibTest/MatrixMeaning.lean#L90) — Invariant occurrence across indices

| Row | Here | Broad | Barcan | Fixed |
| --- | :---: | :---: | :---: | :---: |
| Here | · | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L117) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L118) | [⇐!](../PhilLibTest/MatrixMeaning.lean#L119) |
| Broad | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L117) | · | [⇔](../PhilLibTest/MatrixMeaning.lean#L122) | [⇐!](../PhilLibTest/MatrixMeaning.lean#L123) |
| Barcan | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L118) | [⇔](../PhilLibTest/MatrixMeaning.lean#L122) | · | [⇐!](../PhilLibTest/MatrixMeaning.lean#L124) |
| Fixed | [⇒!](../PhilLibTest/MatrixMeaning.lean#L119) | [⇒!](../PhilLibTest/MatrixMeaning.lean#L123) | [⇒!](../PhilLibTest/MatrixMeaning.lean#L124) | · |

The fixed occurrence criterion concerns the occupants themselves. A constant quantifier range can still include absent individuals.

### Vary the background

Which separations survive if all quantifier ranges must be nonempty and accessibility need only be serial?

**Interpretation**  Keep inclusion of local occupants and support of counted objects. Vary serial accessibility over two worlds with two labels and inhabited occurrence and quantifier ranges. Also test arbitrary frames with nonempty counted ranges.

**Result**  Exactly six truth patterns occur. Comprehensive counting entails Barcan, and invariant occurrence amounts to locality together with comprehensive counting. These constraints suffice. On any frame, Barcan entails comprehensive counting for every inhabited two-label inventory exactly when each world reaches every other by a finite path.

**Limit**  The six witnesses can vary the frame. Strong connectivity characterizes the inference across all inventories on one frame. An individual model may satisfy both claims on a disconnected frame.

- [Two labels suffice to detect every obstruction to strong connectivity, even with inhabited ranges.](../PhilLibTest/ExtensionsMeaning.lean#L190)
- [The four predicates have exactly six possible truth patterns on serial inhabited models.](../PhilLibTest/ExtensionsMeaning.lean#L239)

[Explore](Matrix.html#quantified-inventories) · [Test source](../PhilLibTest/MatrixMeaning.lean#L77) · [Inventory.global_barcan](Graph.html#PhilLib.Inventory.global_barcan)

<a id="panel-mental-inventory"></a>

## What follows from physical realization of a mental property?

Two subjects and two property labels with a material bearer for every physical instance. Materiality can be stipulated without an instantiated physical property.

- [Types](../PhilLibTest/MatrixMeaning.lean#L134) — Type identity
- [Realizers](../PhilLibTest/MatrixMeaning.lean#L136) — Local physical realization
- [Tokens](../PhilLibTest/MatrixMeaning.lean#L138) — Material mental subjects
- [Profiles](../PhilLibTest/MatrixMeaning.lean#L140) — Physical profiles determine mental profiles
- [Properties](../PhilLibTest/MatrixMeaning.lean#L142) — Property duality
- [Substances](../PhilLibTest/MatrixMeaning.lean#L144) — Substance duality

| Row | Types | Realizers | Tokens | Profiles | Properties | Substances |
| --- | :---: | :---: | :---: | :---: | :---: | :---: |
| Types | · | [⇒!](../PhilLibTest/MatrixMeaning.lean#L195) | [⇒!](../PhilLibTest/MatrixMeaning.lean#L196) | [⇒!](../PhilLibTest/MatrixMeaning.lean#L197) | [×](../PhilLibTest/MatrixMeaning.lean#L198) | [×](../PhilLibTest/MatrixMeaning.lean#L199) |
| Realizers | [⇐!](../PhilLibTest/MatrixMeaning.lean#L195) | · | [⇒!](../PhilLibTest/MatrixMeaning.lean#L202) | [⇒!](../PhilLibTest/MatrixMeaning.lean#L203) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L204) | [×](../PhilLibTest/MatrixMeaning.lean#L208) |
| Tokens | [⇐!](../PhilLibTest/MatrixMeaning.lean#L196) | [⇐!](../PhilLibTest/MatrixMeaning.lean#L202) | · | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L210) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L213) | [×](../PhilLibTest/MatrixMeaning.lean#L216) |
| Profiles | [⇐!](../PhilLibTest/MatrixMeaning.lean#L197) | [⇐!](../PhilLibTest/MatrixMeaning.lean#L203) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L210) | · | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L217) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L220) |
| Properties | [×](../PhilLibTest/MatrixMeaning.lean#L198) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L204) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L213) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L217) | · | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L223) |
| Substances | [×](../PhilLibTest/MatrixMeaning.lean#L199) | [×](../PhilLibTest/MatrixMeaning.lean#L208) | [×](../PhilLibTest/MatrixMeaning.lean#L216) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L220) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L223) | · |

Sufficiency and profile determination range only over this inventory. Substance duality needs a material companion and property duality an instantiated physical kind.

### Supply a bridge

An inventory by itself does not select nomologically possible variations or a direction of explanation.

**Interpretation**  Select worlds and pool world-subject pairs with common mental and physical kind classifications. Test sufficiency over the pool. Separately require a strict order of kinds whose arrows preserve instantiation and ask for a physical predecessor of each mental instance.

**Result**  Pooled realization entails local realization and cross-world profile determination. Switching mental bearers defeats both pooled conclusions despite realization within each world. For disjoint kinds, realization is equivalent to existence of a supporting order. Opposite sound orders can disagree over support, and literal identity can lack a distinct predecessor.

**Limit**  The selected worlds and explanatory direction are inputs. An order respecting co-instantiation is only a candidate for explanation. Establishing its existence does not independently justify a law or grounding claim.

- [A sufficient physical kind across the range works within each world and blocks cross-world duplicates.](../PhilLibTest/ExtensionsMeaning.lean#L290)
- [Both worlds contain a realized mental instance, yet the pooled physical profiles underdetermine it.](../PhilLibTest/ExtensionsMeaning.lean#L308)
- [With disjoint kinds, realization characterizes existence of a sound strict ordering supporting every instance.](../PhilLibTest/ExtensionsMeaning.lean#L343)
- [A single coextension admits two opposite nonempty sound orders with different explanatory verdicts.](../PhilLibTest/ExtensionsMeaning.lean#L361)
- [Literal identity can satisfy realization while a demand for an earlier distinct physical kind fails.](../PhilLibTest/ExtensionsMeaning.lean#L380)

[Explore](Matrix.html#mental-inventory) · [Test source](../PhilLibTest/MatrixMeaning.lean#L127) · [MindBody.identity_strict](Graph.html#PhilLib.MindBody.identity_strict) · [MindBody.realized_strict](Graph.html#PhilLib.MindBody.realized_strict)

<a id="panel-theoretical-reference"></a>

## Does reference of one theoretical term require a unique theory realization?

Two terms and two possible referents. The theory constrains whole assignments and the successor vocabulary recognizes a separately specified class of referents.

- [Joint](../PhilLibTest/MatrixMeaning.lean#L238) — Unique joint assignment
- [Component](../PhilLibTest/MatrixMeaning.lean#L240) — Determinate first component
- [Reduction](../PhilLibTest/MatrixMeaning.lean#L242) — Reduction to a recognized kind
- [Description](../PhilLibTest/MatrixMeaning.lean#L244) — The unique candidate is recognized

| Row | Joint | Component | Reduction | Description |
| --- | :---: | :---: | :---: | :---: |
| Joint | · | [⇒!](../PhilLibTest/MatrixMeaning.lean#L275) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L276) | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L277) |
| Component | [⇐!](../PhilLibTest/MatrixMeaning.lean#L275) | · | [⇐!](../PhilLibTest/MatrixMeaning.lean#L278) | [⇐!](../PhilLibTest/MatrixMeaning.lean#L279) |
| Reduction | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L276) | [⇒!](../PhilLibTest/MatrixMeaning.lean#L278) | · | [⇔](../PhilLibTest/MatrixMeaning.lean#L280) |
| Description | [⊥₄](../PhilLibTest/MatrixMeaning.lean#L277) | [⇒!](../PhilLibTest/MatrixMeaning.lean#L279) | [⇔](../PhilLibTest/MatrixMeaning.lean#L280) | · |

The description ranges over possible values of the first component. Uniqueness of a value can coexist with several assignments and recognition can fail even with a unique assignment.

### Supply a bridge

A causal chain of acquisition requires information in addition to assignments satisfying the theory.

**Interpretation**  Anchor selected terms to uses in a common dubbing and borrowing history while requiring the original theory to hold. In a further test, keep a borrowing only when a nonempty causal route connects the associated events.

**Result**  At a rooted use, denotation amounts to a successful fit and an origin for that object. With all marked uses rooted, joint uniqueness requires precisely success and agreement on the remaining terms. The history may determine one term, settle all terms or rule out a unique descriptive solution. In a two-use relay, causal reachability exactly decides reference while both alternatives retain realizations.

**Limit**  Tags, proposed borrowings and event causes are independent inputs. The relay uses an unconstrained theory and no second source. Causal reachability alone supplies no borrowing intention or general criterion of appropriate transmission.

- [A chain suffices at this one use. A successful joint fit rules out conflicting origins there.](../PhilLibTest/ExtensionsMeaning.lean#L409)
- [Unique realization requires precisely success and agreement on the remaining unanchored terms.](../PhilLibTest/ExtensionsMeaning.lean#L421)
- [The second use inherits a recognized value for the first term while two assignments remain.](../PhilLibTest/ExtensionsMeaning.lean#L456)
- [Anchoring both terms to the two linked uses admits one assignment and excludes every other one.](../PhilLibTest/ExtensionsMeaning.lean#L468)
- [Historical and descriptive constraints are separately satisfiable and can jointly defeat reference.](../PhilLibTest/ExtensionsMeaning.lean#L480)
- [A mediated origin requires a route from some actual dubbing within the proposed history.](../PhilLibTest/ExtensionsMeaning.lean#L498)
- [In the relay the theory remains satisfiable on either graph, and a route exactly decides reference.](../PhilLibTest/ExtensionsMeaning.lean#L510)

[Explore](Matrix.html#theoretical-reference) · [Test source](../PhilLibTest/MatrixMeaning.lean#L229) · [FolkTheory.joint_strict](Graph.html#PhilLib.FolkTheory.joint_strict)

<a id="panel-confirmation"></a>

## Does raising the probability suffice for high probability?

Four counts with positive evidence, hypothesis and complement. The rival in the likelihood ratio is exactly the complement.

- [Increase](../PhilLibTest/MatrixScope.lean#L15) — Positive incremental confirmation
- [Advantage](../PhilLibTest/MatrixScope.lean#L17) — Likelihood advantage
- [High](../PhilLibTest/MatrixScope.lean#L19) — Posterior above one half
- [Prediction](../PhilLibTest/MatrixScope.lean#L21) — Nontrivial deductive prediction
- [Opposite](../PhilLibTest/MatrixScope.lean#L23) — Positive confirmation of the complement

| Row | Increase | Advantage | High | Prediction | Opposite |
| --- | :---: | :---: | :---: | :---: | :---: |
| Increase | · | [⇔](../PhilLibTest/MatrixScope.lean#L25) | [⊥₄](../PhilLibTest/MatrixScope.lean#L28) | [⇐!](../PhilLibTest/MatrixScope.lean#L26) | [×](../PhilLibTest/MatrixScope.lean#L30) |
| Advantage | [⇔](../PhilLibTest/MatrixScope.lean#L25) | · | [⊥₄](../PhilLibTest/MatrixScope.lean#L29) | [⇐!](../PhilLibTest/MatrixScope.lean#L27) | [×](../PhilLibTest/MatrixScope.lean#L31) |
| High | [⊥₄](../PhilLibTest/MatrixScope.lean#L28) | [⊥₄](../PhilLibTest/MatrixScope.lean#L29) | · | [⊥₄](../PhilLibTest/MatrixScope.lean#L34) | [⊥₄](../PhilLibTest/MatrixScope.lean#L40) |
| Prediction | [⇒!](../PhilLibTest/MatrixScope.lean#L26) | [⇒!](../PhilLibTest/MatrixScope.lean#L27) | [⊥₄](../PhilLibTest/MatrixScope.lean#L34) | · | [×](../PhilLibTest/MatrixScope.lean#L32) |
| Opposite | [×](../PhilLibTest/MatrixScope.lean#L30) | [×](../PhilLibTest/MatrixScope.lean#L31) | [⊥₄](../PhilLibTest/MatrixScope.lean#L40) | [×](../PhilLibTest/MatrixScope.lean#L32) | · |

Failure to raise either side is possible. The absolute test compares the posterior with one half. A zero cell is allowed.

### Vary the background

Which pairs remain independent if the prior odds are fixed across the admissible tables?

**Interpretation**  Fix any positive integer pair h and r. Admit every table whose hypothesis and rival row totals have ratio h to r by cross multiplication. Keep the complement as rival and a strict posterior threshold of one half. Witnesses can double both totals.

**Result**  All six comparisons omitting the posterior threshold persist. Below prior one half, high posterior strictly implies raising. At one half they coincide, and above it raising strictly implies high posterior. Likelihood advantage follows raising exactly. Only prediction versus high posterior retains independence, precisely below prior one half. Otherwise prediction strictly implies high posterior. Complement confirmation conflicts with high posterior at or below prior one half. Above it they are incomparable and can both hold, but cannot both fail.

**Limit**  These are logical comparisons over finite count tables with variable totals and possible zero cells. Fixing sample size, forbidding empty cells, requiring strict evidence novelty throughout or choosing a rival other than the complement changes the available witnesses.

- [All six comparisons that omit the absolute posterior test persist on every positive odds ray.](../PhilLibTest/ExtensionsConfirmation.lean#L137)
- [Raising and likelihood advantage each lose independence from absolute probability at every fixed prior.](../PhilLibTest/ExtensionsConfirmation.lean#L146)
- [The order between raising and absolute probability reverses as the prior crosses one half.](../PhilLibTest/ExtensionsConfirmation.lean#L152)
- [Prediction retains independence exactly below prior one half and strictly implies high probability otherwise.](../PhilLibTest/ExtensionsConfirmation.lean#L166)
- [Complement confirmation and a high posterior can overlap above prior one half, but then they exhaust the possibilities.](../PhilLibTest/ExtensionsConfirmation.lean#L181)
- [At or below the boundary, evidence occupying both full rows witnesses the joint failure of the two tests.](../PhilLibTest/ExtensionsConfirmation.lean#L199)

[Explore](Matrix.html#confirmation) · [Test source](../PhilLibTest/MatrixScope.lean#L9) · [Confirmation.prediction_strict](Graph.html#PhilLib.Confirmation.prediction_strict) · [Confirmation.bayes_likelihood](Graph.html#PhilLib.Confirmation.bayes_likelihood) · [Confirmation.complement_conflict](Graph.html#PhilLib.Confirmation.complement_conflict) · [Confirmation.probability_independent](Graph.html#PhilLib.Confirmation.probability_independent)

<a id="panel-explanation"></a>

## What does direction add to deductive explanation?

Arguments evaluated on two Boolean coordinates. Direction, lawhood, truth and derivability are separately testable.

- [Sound](../PhilLibTest/MatrixScope.lean#L54) — Deduction from true premises
- [Law](../PhilLibTest/MatrixScope.lean#L56) — Deductive nomological test
- [Cause](../PhilLibTest/MatrixScope.lean#L58) — Directed explanation

| Row | Sound | Law | Cause |
| --- | :---: | :---: | :---: |
| Sound | · | [⇐!](../PhilLibTest/MatrixScope.lean#L61) | [⇐!](../PhilLibTest/MatrixScope.lean#L62) |
| Law | [⇒!](../PhilLibTest/MatrixScope.lean#L61) | · | [⇐!](../PhilLibTest/MatrixScope.lean#L60) |
| Cause | [⇒!](../PhilLibTest/MatrixScope.lean#L62) | [⇒!](../PhilLibTest/MatrixScope.lean#L60) | · |

The flagpole interpretation supplies the orientation. Derivability alone does not choose it.

### Supply a bridge

To compare direction with intervention effects outside the pole example, supply a structural mechanism for each argument.

**Interpretation**  Treat the complete natural observation record of a deterministic model as a candidate law. Assume its lawhood separately. Fix the actual treatment and ask whether changing treatment in the actual background can change the outcome.

**Result**  Directed deduction requires agreement of outcomes on the observed treatment class, acceptance of the candidate law and a contrasting intervention. A direct mechanism and a common cause agree on the record and pass the deductive test but differ on direction. An intervention effect alone need not yield a deduction.

**Limit**  Statistical regularity does not confer lawhood. The effect is local to one background and is only one candidate account of explanatory direction.

- [The directional test requires a contrast within the actual background.](../PhilLibTest/ExtensionsScope.lean#L34)
- [Fix even the complete observational record and the lawhood judgment.](../PhilLibTest/ExtensionsScope.lean#L44)
- [An intervention effect can coexist with failure of observational deduction.](../PhilLibTest/ExtensionsScope.lean#L54)

[Explore](Matrix.html#explanation) · [Test source](../PhilLibTest/MatrixScope.lean#L48) · [Explanation.direction_strict](Graph.html#PhilLib.Explanation.direction_strict) · [Explanation.law_strict](Graph.html#PhilLib.Explanation.law_strict)

<a id="panel-temporal-freedom"></a>

## Which temporal inventories can coexist?

Two dates with two object labels. Every local occupant counts and every counted object occurs somewhere. The occurrence profile is free.

- [Now](../PhilLibTest/MatrixScope.lean#L72) — Present occupants alone
- [Block](../PhilLibTest/MatrixScope.lean#L74) — Past and present occupants
- [AllDates](../PhilLibTest/MatrixScope.lean#L76) — All temporal occupants

| Row | Now | Block | AllDates |
| --- | :---: | :---: | :---: |
| Now | · | [⊥₄](../PhilLibTest/MatrixScope.lean#L96) | [⊥₄](../PhilLibTest/MatrixScope.lean#L98) |
| Block | [⊥₄](../PhilLibTest/MatrixScope.lean#L96) | · | [⊥₄](../PhilLibTest/MatrixScope.lean#L100) |
| AllDates | [⊥₄](../PhilLibTest/MatrixScope.lean#L98) | [⊥₄](../PhilLibTest/MatrixScope.lean#L100) | · |

The shared witness has the same occupants on both dates. A third inventory witnesses failure of both compared readings under turnover.

### Vary the background

Which independent pairs survive on dense orders with a restriction on when objects can recur?

**Interpretation**  Keep two individuals. Every date is occupied and each individual occurs at two ordered dates and at every intermediate date between any two of its occurrences. Use a transitive irreflexive chronology with a four-date chain, supplied on any dense order by one edge.

**Result**  All three inventory readings remain pairwise independent, including on rational time. At fixed occurrences, presentism and accumulation agree for every admissible counting rule exactly when occupants never leave. Accumulation and eternalism agree uniformly exactly when each eventual occupant has appeared by every date.

**Limit**  Convex lifetimes allow permanent exits. The common witness uses two constant occupants, while the separating models split the chronology at a cut. The independence proof allows the occurrence profile to vary.

- [Density needs only one edge to supply the four instants for two convex, lasting individuals.](../PhilLibTest/ExtensionsTemporal.lean#L88)
- [Rational time realizes the assumptions, with midpoints witnessing density.](../PhilLibTest/ExtensionsTemporal.lean#L95)
- [For fixed occurrences, local and accumulated inventories agree uniformly exactly without exits.](../PhilLibTest/ExtensionsTemporal.lean#L111)
- [The block agrees uniformly with the all-times reading when every eventual occupant has appeared by every date.](../PhilLibTest/ExtensionsTemporal.lean#L127)

[Explore](Matrix.html#temporal-freedom) · [Test source](../PhilLibTest/MatrixScope.lean#L67) · [TemporalOntology.constant_iff](Graph.html#PhilLib.TemporalOntology.constant_iff)

<a id="panel-temporal-turnover"></a>

## What changes when temporal occupants turn over?

Keep the same two dates and readings. Require one object to occur only at the first date and another only at the second.

- [Now](../PhilLibTest/MatrixScope.lean#L109) — Present occupants alone
- [Block](../PhilLibTest/MatrixScope.lean#L111) — Past and present occupants
- [AllDates](../PhilLibTest/MatrixScope.lean#L113) — All temporal occupants

| Row | Now | Block | AllDates |
| --- | :---: | :---: | :---: |
| Now | · | [×](../PhilLibTest/MatrixScope.lean#L114) | [×](../PhilLibTest/MatrixScope.lean#L115) |
| Block | [×](../PhilLibTest/MatrixScope.lean#L114) | · | [×](../PhilLibTest/MatrixScope.lean#L116) |
| AllDates | [×](../PhilLibTest/MatrixScope.lean#L115) | [×](../PhilLibTest/MatrixScope.lean#L116) | · |

Turnover removes the common witness used with free occurrence. It still admits each inventory separately.

### Supply a bridge

Temporal parts require a persistence or parthood relation in addition to this temporal inventory.

**Interpretation**  Interpret presence in the persistence model as temporal location. The two original labels each occur at just one date, so adjoin a single persisting subject to both location and quantifier range. Hold this enlarged inventory fixed and vary which local individuals are parts of that subject.

**Result**  The original turnover inventory cannot realize the persistence background. The enlargement preserves and reflects all three inventory tests. Every subset of the two dates can be the set of slice dates, including full slicing and an unsliced subject with all its parts always present.

**Limit**  The third individual changes the original domain. The comparison uses atemporal parthood with lifespan inclusion and the library's instantaneous slice test. It assumes neither unrestricted fusion nor an identification of temporal location with the unrestricted quantifier.

- [The two original occupants each last just one date, so neither can be the persistent whole.](../PhilLibTest/ExtensionsTemporal.lean#L146)
- [Adjoining the subject preserves and reflects all three tests for any original inventory.](../PhilLibTest/ExtensionsTemporal.lean#L173)
- [Changing attachment alone realizes any desired set of slice dates in the fixed inventory.](../PhilLibTest/ExtensionsTemporal.lean#L197)
- [One subject can be fully sliced or have all parts always present and no slice at all.](../PhilLibTest/ExtensionsTemporal.lean#L207)

[Explore](Matrix.html#temporal-turnover) · [Test source](../PhilLibTest/MatrixScope.lean#L104) · [TemporalOntology.present_eternal](Graph.html#PhilLib.TemporalOntology.present_eternal) · [TemporalOntology.present_growing](Graph.html#PhilLib.TemporalOntology.present_growing) · [TemporalOntology.growing_eternal](Graph.html#PhilLib.TemporalOntology.growing_eternal)

<a id="panel-waking"></a>

## Can each pair of awakening constraints coexist?

Natural weights with positive total Monday mass. Tuesday can have zero mass.

- [Symmetry](../PhilLibTest/MatrixScope.lean#L126) — Symmetry between the Tails centers
- [Monday](../PhilLibTest/MatrixScope.lean#L128) — Heads has probability one half after learning Monday
- [Prior](../PhilLibTest/MatrixScope.lean#L130) — Heads has probability one half on awakening

| Row | Symmetry | Monday | Prior |
| --- | :---: | :---: | :---: |
| Symmetry | · | [⊥₄](../PhilLibTest/MatrixScope.lean#L131) | [⊥₄](../PhilLibTest/MatrixScope.lean#L135) |
| Monday | [⊥₄](../PhilLibTest/MatrixScope.lean#L131) | · | [⊥₄](../PhilLibTest/MatrixScope.lean#L139) |
| Prior | [⊥₄](../PhilLibTest/MatrixScope.lean#L135) | [⊥₄](../PhilLibTest/MatrixScope.lean#L139) | · |

Pairwise independence coexists with the proved three-way conflict. The two fairness readings jointly require zero Tuesday mass.

### Supply a bridge

A policy for betting before sleep needs a payoff for each possible sequence of bets. A waking distribution alone leaves this unspecified.

**Interpretation**  Fix the Sunday fair toss and sum the additive cost and reward of tickets purchased at the centers actually reached. Compare one offer per trial with one per awakening.

**Result**  A common positive price for a Heads ticket cannot break even on both schedules. For one ticket at each awakening the prize is three times the fair price. The general test compares counts by a cross product and allows an empty second schedule.

**Limit**  The offer protocol may condition on the day. An amnesic subject need not be able to select a given schedule. A zero price can defeat the cancellation step. Neither a rule for action nor a waking credence follows from Sunday accounting.

- [`SleepingBeauty.schedule_ratio`](../PhilLib/Decision/DaySignal.lean#L73)
- [`SleepingBeauty.offer_frequency`](../PhilLib/Decision/DaySignal.lean#L88)
- [Even under a fixed half-preserving book, the two schedules cannot both break even.](../PhilLibTest/ExtensionsScope.lean#L66)
- [The exact criterion also covers a second schedule with no purchases.](../PhilLibTest/ExtensionsScope.lean#L77)
- [A zero price invalidates cancellation even with a positive purchase count.](../PhilLibTest/ExtensionsScope.lean#L84)

[Explore](Matrix.html#waking) · [Test source](../PhilLibTest/MatrixScope.lean#L121) · [SleepingBeauty.waking_trilemma](Graph.html#PhilLib.SleepingBeauty.waking_trilemma)

<a id="panel-positive-tuesday"></a>

## What survives when Tuesday must have positive weight?

Change only the lower bound for the Tuesday center to strictly positive.

- [Symmetry](../PhilLibTest/MatrixScope.lean#L151) — Symmetry between the Tails centers
- [Monday](../PhilLibTest/MatrixScope.lean#L153) — Heads has probability one half after learning Monday
- [Prior](../PhilLibTest/MatrixScope.lean#L155) — Heads has probability one half on awakening

| Row | Symmetry | Monday | Prior |
| --- | :---: | :---: | :---: |
| Symmetry | · | [⊥₄](../PhilLibTest/MatrixScope.lean#L158) | [⊥₄](../PhilLibTest/MatrixScope.lean#L162) |
| Monday | [⊥₄](../PhilLibTest/MatrixScope.lean#L158) | · | [×](../PhilLibTest/MatrixScope.lean#L157) |
| Prior | [⊥₄](../PhilLibTest/MatrixScope.lean#L162) | [×](../PhilLibTest/MatrixScope.lean#L157) | · |

The two fairness requirements already conflict without symmetry. Positivity here does not force all three weights to be positive.

### Vary the background

How do the separations change if the Monday announcement is a fallible signal rather than a restriction of the book?

**Interpretation**  Reweight both Mondays by the same positive likelihood and Tuesday by any nonnegative likelihood of receiving the report. Keep Tuesday mass positive before updating.

**Result**  The prior-half and report-half tests conflict precisely when day likelihoods differ. Otherwise they agree on the whole class. Symmetry and the report-half test remain independent for every such signal, including a perfect announcement.

**Limit**  The likelihood on Monday cannot depend on the toss here. Reweighting addresses one report and does not give an account of how the waking distribution was formed.

- [`SleepingBeauty.announcement_specializes`](../PhilLib/Decision/DaySignal.lean#L30)
- [`SleepingBeauty.signal_boundary`](../PhilLib/Decision/DaySignal.lean#L36)
- [`SleepingBeauty.imperfect_half`](../PhilLib/Decision/DaySignal.lean#L50)
- [A fallible informative day signal still yields conflict even without Tails symmetry.](../PhilLibTest/ExtensionsScope.lean#L102)
- [An uninformative report leaves the entire half test invariant.](../PhilLibTest/ExtensionsScope.lean#L114)
- [All four regions for symmetry and the posterior half remain inhabited for any report.](../PhilLibTest/ExtensionsScope.lean#L123)

[Explore](Matrix.html#positive-tuesday) · [Test source](../PhilLibTest/MatrixScope.lean#L145) · [SleepingBeauty.positive_tuesday_conflict](Graph.html#PhilLib.SleepingBeauty.positive_tuesday_conflict)

<a id="panel-designated-support"></a>

## Which inferences survive changing the admissible truth values?

Sequents over two atoms with negation, conjunction and disjunction. Premises and conclusion require positive support throughout.

- [Four](../PhilLibTest/MatrixSupport.lean#L20) — FDE admits gaps and gluts
- [Gappy](../PhilLibTest/MatrixSupport.lean#L22) — K3 excludes gluts
- [Glutty](../PhilLibTest/MatrixSupport.lean#L24) — LP excludes gaps
- [Two](../PhilLibTest/MatrixSupport.lean#L26) — Classical valuations exclude both

| Row | Four | Gappy | Glutty | Two |
| --- | :---: | :---: | :---: | :---: |
| Four | · | [⇒!](../PhilLibTest/MatrixSupport.lean#L28) | [⇒!](../PhilLibTest/MatrixSupport.lean#L29) | [⇒!](../PhilLibTest/MatrixSupport.lean#L30) |
| Gappy | [⇐!](../PhilLibTest/MatrixSupport.lean#L28) | · | [⊥₄](../PhilLibTest/MatrixSupport.lean#L33) | [⇒!](../PhilLibTest/MatrixSupport.lean#L36) |
| Glutty | [⇐!](../PhilLibTest/MatrixSupport.lean#L29) | [⊥₄](../PhilLibTest/MatrixSupport.lean#L33) | · | [⇒!](../PhilLibTest/MatrixSupport.lean#L37) |
| Two | [⇐!](../PhilLibTest/MatrixSupport.lean#L30) | [⇐!](../PhilLibTest/MatrixSupport.lean#L36) | [⇐!](../PhilLibTest/MatrixSupport.lean#L37) | · |

Arrows compare sets of valid sequents. The larger the valuation class, the harder validity becomes. Changing the designated standard would change the question.

### Vary the background

Which strict inclusions survive on vocabularies restricted to a single atom?

**Interpretation**  Replace the two-letter vocabulary by a singleton, retaining the same three connectives and exactly one positively designated conclusion.

**Result**  FDE and K3 now agree on all sequents, as do LP and classical consequence. Each member of the first pair is strictly included in each member of the second. Two distinct letters are necessary and sufficient for K3 and LP to be independent and for both exclusions of gluts to strengthen validity strictly.

**Limit**  The valuation classes still differ. The proof that all-glut input cannot refute a sequent depends on the absence of constants and empty conclusions.

- [`ManyValued.no_second_atom`](../PhilLib/Logic/AtomScope.lean#L39)
- [`ManyValued.one_letter_middle`](../PhilLib/Logic/AtomScope.lean#L65)
- [`ManyValued.consistency_threshold`](../PhilLib/Logic/AtomScope.lean#L75)
- [`ManyValued.independence_threshold`](../PhilLib/Logic/AtomScope.lean#L96)
- [Validity coincides despite different valuation spaces.](../PhilLibTest/ExtensionsSupport.lean#L18)
- [All four remaining pairs are strict, including K3 to LP.](../PhilLibTest/ExtensionsSupport.lean#L24)
- [Two letters suffice even when further atoms are available.](../PhilLibTest/ExtensionsSupport.lean#L36)

[Explore](Matrix.html#designated-support) · [Test source](../PhilLibTest/MatrixSupport.lean#L7) · [ManyValued.k3_lp_independent](Graph.html#PhilLib.ManyValued.k3_lp_independent) · [ManyValued.fde_strict_intersection](Graph.html#PhilLib.ManyValued.fde_strict_intersection)

<a id="panel-speaker-observation"></a>

## Can a mistaken observation settle every conversational alternative?

A speaker has a nonempty set of live worlds among three. The tracking method presents a fixed world different from actuality. Every subset is a proposition.

- [Track](../PhilLibTest/MatrixSupport.lean#L49) — Agree with the observation on every proposition
- [Decisive](../PhilLibTest/MatrixSupport.lean#L51) — Weak exclusion always yields strong exclusion
- [Accurate](../PhilLibTest/MatrixSupport.lean#L53) — Every belief holds at the actual world

| Row | Track | Decisive | Accurate |
| --- | :---: | :---: | :---: |
| Track | · | [⇒!](../PhilLibTest/MatrixSupport.lean#L74) | [×](../PhilLibTest/MatrixSupport.lean#L73) |
| Decisive | [⇐!](../PhilLibTest/MatrixSupport.lean#L74) | · | [⊥₄](../PhilLibTest/MatrixSupport.lean#L78) |
| Accurate | [×](../PhilLibTest/MatrixSupport.lean#L73) | [⊥₄](../PhilLibTest/MatrixSupport.lean#L78) | · |

Decisiveness does not establish accuracy. If the presented world were actual, a singleton containing it would satisfy all three tests.

### Supply a bridge

Agreement on which propositions are believed leaves open the best way to define a distance ordering for sensitivity.

**Interpretation**  Keep the presentation function fixed and let two false alternatives exchange priority. Use four worlds so that the actual and the distinct presented world can both satisfy the proposition.

**Result**  The methods agree on every belief at every world and reproduce the same singleton view at actuality. They disagree on sensitivity. Agreement on the closest false alternatives and on beliefs about the target proposition suffices to transfer sensitivity.

**Limit**  The ranking change concerns one target. No epistemic norm for selecting a ranking follows and the counterexample uses one more world than the base panel.

- [Even every belief at every world can be held fixed as the ranking changes.](../PhilLibTest/ExtensionsSupport.lean#L57)
- [Agreement on closest false alternatives suffices without a full rank isomorphism.](../PhilLibTest/ExtensionsSupport.lean#L77)

[Explore](Matrix.html#speaker-observation) · [Test source](../PhilLibTest/MatrixSupport.lean#L40) · [Language.Implicature.opinionated_iff](Graph.html#PhilLib.Language.Implicature.opinionated_iff) · [Language.Implicature.factive_iff](Graph.html#PhilLib.Language.Implicature.factive_iff)

<a id="panel-weak-recovery"></a>

## What does the strict part of an ordering retain?

Arbitrary binary relations on the three candidates in the majority example, read as weak comparisons. Comparability includes the diagonal.

- [Comparable](../PhilLibTest/MatrixValue.lean#L16) — Every pair comparable
- [Recovery](../PhilLibTest/MatrixValue.lean#L18) — Recovery from the strict part
- [Chain](../PhilLibTest/MatrixValue.lean#L20) — Transitivity
- [Ordering](../PhilLibTest/MatrixValue.lean#L22) — Complete transitive weak order

| Row | Comparable | Recovery | Chain | Ordering |
| --- | :---: | :---: | :---: | :---: |
| Comparable | · | [⇔](../PhilLibTest/MatrixValue.lean#L42) | [⊥₄](../PhilLibTest/MatrixValue.lean#L43) | [⇐!](../PhilLibTest/MatrixValue.lean#L45) |
| Recovery | [⇔](../PhilLibTest/MatrixValue.lean#L42) | · | [⊥₄](../PhilLibTest/MatrixValue.lean#L44) | [⇐!](../PhilLibTest/MatrixValue.lean#L46) |
| Chain | [⊥₄](../PhilLibTest/MatrixValue.lean#L43) | [⊥₄](../PhilLibTest/MatrixValue.lean#L44) | · | [⇐!](../PhilLibTest/MatrixValue.lean#L47) |
| Ordering | [⇒!](../PhilLibTest/MatrixValue.lean#L45) | [⇒!](../PhilLibTest/MatrixValue.lean#L46) | [⇒!](../PhilLibTest/MatrixValue.lean#L47) | · |

Equating absence of strict defeat with weak preference fills every gap. A cyclic majority can pass this recovery test.

### Vary the background

How much of an incomplete relation is recoverable if indifference is reported only on selected pairs?

**Interpretation**  Record the entire strict part of an arbitrary weak comparison and the yes or no answer to each selected indifference query. Count a comparison as identified when every relation producing those reports agrees on it.

**Result**  A pair is identified exactly when one direction is strict or either orientation is queried. Thus universal recovery requires and suffices to query every unordered pair, including the diagonal. Equality and universal indifference agree on diagonal queries alone.

**Limit**  Reports are accurate and missing queries carry no information. Additional restrictions such as reflexivity or transitivity may rule out the local gap-to-tie switch used in the necessity proof.

- [Each unqueried non-strict pair admits a local switch between a gap and a tie.](../PhilLibTest/ExtensionsValue.lean#L78)
- [To identify every possible relation, inspect each unordered pair, including the diagonal.](../PhilLibTest/ExtensionsValue.lean#L83)
- [Querying only the diagonal leaves an equality order indistinguishable from universal ties.](../PhilLibTest/ExtensionsValue.lean#L96)

[Explore](Matrix.html#weak-recovery) · [Test source](../PhilLibTest/MatrixValue.lean#L9) · [Preferences.complete_iff](Graph.html#PhilLib.Preferences.complete_iff)

<a id="panel-utility-information"></a>

## Which changes of utility scale can a lottery rule ignore?

Each rule gives complete transitive weak rankings over finite lotteries for every natural utility on natural prizes. Sure comparisons follow utility.

- [Rankings](../PhilLibTest/MatrixValue.lean#L59) — Depend only on prize rankings
- [Means](../PhilLibTest/MatrixValue.lean#L61) — Maximize expected utility
- [Affine](../PhilLibTest/MatrixValue.lean#L63) — Preserve positive affine changes

| Row | Rankings | Means | Affine |
| --- | :---: | :---: | :---: |
| Rankings | · | [×](../PhilLibTest/MatrixValue.lean#L78) | [⇒!](../PhilLibTest/MatrixValue.lean#L79) |
| Means | [×](../PhilLibTest/MatrixValue.lean#L78) | · | [⇒!](../PhilLibTest/MatrixValue.lean#L82) |
| Affine | [⇐!](../PhilLibTest/MatrixValue.lean#L79) | [⇐!](../PhilLibTest/MatrixValue.lean#L82) | · |

Ordinal invariance uses only the ranking of sure prizes. With at most two prizes even expected utility would satisfy it. The affine maps here have integral coefficients and positive slope.

### Vary the background

Which restricted families of lotteries remove reversals on three or more prizes?

**Interpretation**  Restrict each lottery to two equally probable tickets, allowing the same prize twice. Compare whole families under every pair of natural utility scales inducing the same prize ballot.

**Result**  Expected rankings are invariant exactly when each pair of lotteries shares a prize or both lotteries are certain. A common ticket permits arbitrarily many prizes across the family. For disjoint supports with at least one risky lottery, squaring a suitable scale yields a strict reversal.

**Limit**  The criterion quantifies over prize rankings as well as their numerical representations. It leaves open the corresponding classification for a fixed ballot or for unequal ticket probabilities and larger lotteries.

- [For two equally likely tickets, only disjoint pairs with genuine risk permit reversals.](../PhilLibTest/ExtensionsValue.lean#L178)
- [A common ticket allows the other prize to vary over all natural numbers.](../PhilLibTest/ExtensionsValue.lean#L184)
- [A disjoint third prize permits strict reversal against a nondegenerate lottery.](../PhilLibTest/ExtensionsValue.lean#L189)

[Explore](Matrix.html#utility-information) · [Test source](../PhilLibTest/MatrixValue.lean#L52) · [Preferences.ordinal_conflict](Graph.html#PhilLib.Preferences.ordinal_conflict) · [Preferences.risk_strict](Graph.html#PhilLib.Preferences.risk_strict) · [Preferences.best_iff](Graph.html#PhilLib.Preferences.best_iff)

<a id="panel-distributive-improvement"></a>

## Which two-person changes count as improvements?

Ordered pairs of allocations on a common interpersonal scale of nonnegative integers. Persons keep their coordinate identities.

- [Gain](../PhilLibTest/MatrixValue.lean#L94) — Pareto improvement
- [Aggregate](../PhilLibTest/MatrixValue.lean#L96) — Greater total welfare
- [Floor](../PhilLibTest/MatrixValue.lean#L98) — Higher minimum welfare
- [Lexical](../PhilLibTest/MatrixValue.lean#L100) — Leximin improvement

| Row | Gain | Aggregate | Floor | Lexical |
| --- | :---: | :---: | :---: | :---: |
| Gain | · | [⇒!](../PhilLibTest/MatrixValue.lean#L102) | [⊥₄](../PhilLibTest/MatrixValue.lean#L105) | [⇒!](../PhilLibTest/MatrixValue.lean#L103) |
| Aggregate | [⇐!](../PhilLibTest/MatrixValue.lean#L102) | · | [⊥₄](../PhilLibTest/MatrixValue.lean#L106) | [⊥₄](../PhilLibTest/MatrixValue.lean#L110) |
| Floor | [⊥₄](../PhilLibTest/MatrixValue.lean#L105) | [⊥₄](../PhilLibTest/MatrixValue.lean#L106) | · | [⇒!](../PhilLibTest/MatrixValue.lean#L104) |
| Lexical | [⇐!](../PhilLibTest/MatrixValue.lean#L103) | [⊥₄](../PhilLibTest/MatrixValue.lean#L110) | [⇐!](../PhilLibTest/MatrixValue.lean#L104) | · |

Independence concerns strict verdicts about a given change. Holding total welfare fixed makes maximin and leximin coincide here.

### Supply a bridge

An ordinal ballot alone does not provide the interpersonal scale needed to sum benefits.

**Interpretation**  Treat each coordinate of a two-person allocation as a welfare score. Allow independent natural-valued recodings preserving each person's complete ranking of scores and require a strict total gain under every such pair of recodings.

**Result**  A gain survives exactly when it is a Pareto improvement. Any individual loss can be made decisive by rescaling just that person's unit. Opposite choices of the doubled unit reverse a total ranking with both individual ballots unchanged.

**Limit**  This tests what remains of total comparisons when interpersonal units are unspecified. The coordinates already represent individual welfare and the test supplies no ethical argument for summation or any particular interpersonal scale.

- [Exactly Pareto improvements survive all independent ordinal recodings of the two scales.](../PhilLibTest/ExtensionsValue.lean#L244)
- [Weighting one person's unit twice as heavily reverses a total ranking with both ballots fixed.](../PhilLibTest/ExtensionsValue.lean#L248)

[Explore](Matrix.html#distributive-improvement) · [Test source](../PhilLibTest/MatrixValue.lean#L87) · [Distribution.pareto_total](Graph.html#PhilLib.Distribution.pareto_total)

<a id="panel-responsibility-alternatives"></a>

## Does responsibility require an alternative action or a different route?

Attribution rules on binary decisions. Vary the decision at a fixed intervention policy. A route records the intervention and the final action.

- [Action](../PhilLibTest/MatrixValue.lean#L123) — Require another final action
- [Route](../PhilLibTest/MatrixValue.lean#L125) — Require another route
- [Actual](../PhilLibTest/MatrixValue.lean#L127) — Actual nonintervention suffices
- [Transfer](../PhilLibTest/MatrixValue.lean#L129) — Transfer a positive judgment to standby

| Row | Action | Route | Actual | Transfer |
| --- | :---: | :---: | :---: | :---: |
| Action | · | [⇒!](../PhilLibTest/MatrixValue.lean#L144) | [×](../PhilLibTest/MatrixValue.lean#L148) | [×](../PhilLibTest/MatrixValue.lean#L149) |
| Route | [⇐!](../PhilLibTest/MatrixValue.lean#L144) | · | [⊥₄](../PhilLibTest/MatrixValue.lean#L161) | [⊥₄](../PhilLibTest/MatrixValue.lean#L155) |
| Actual | [×](../PhilLibTest/MatrixValue.lean#L148) | [⊥₄](../PhilLibTest/MatrixValue.lean#L161) | · | [⇒!](../PhilLibTest/MatrixValue.lean#L152) |
| Transfer | [×](../PhilLibTest/MatrixValue.lean#L149) | [⊥₄](../PhilLibTest/MatrixValue.lean#L155) | [⇐!](../PhilLibTest/MatrixValue.lean#L152) | · |

Transfer includes a positive judgment in the open case. Counting a different route as a morally relevant alternative is a substantive choice.

### Supply a bridge

Responsiveness to reasons would require reasons and an account of how they vary across alternatives.

**Interpretation**  Give each binary situation admissible reason profiles, a recommended decision per profile and a decision procedure anchored to the actual case. Require agreement with the actual recommendation and with at least one live contrary recommendation. Hold the override policy fixed.

**Result**  An action or route response to contrary reasons is equivalent to this weak decision test together with the corresponding alternative. The same open choice admits responsive and inert mechanisms. Standby permits a route response alone, so granting responsibility to unblocked responsive decisions there conflicts with action-based PAP.

**Limit**  Binary decisions make the contrary choice unique. The test assumes an external recommendation and models neither degrees of reasons nor ownership of a mechanism. Treating the test and nonintervention as sufficient for responsibility remains an independent evaluative premise.

- [A final action or route changes for a contrary reason exactly when both factors are present.](../PhilLibTest/ExtensionsValue.lean#L318)
- [In the open case the very same action opportunities coexist with either mechanism.](../PhilLibTest/ExtensionsValue.lean#L325)
- [A standby controller blocks action variation even while the reason-sensitive route changes.](../PhilLibTest/ExtensionsValue.lean#L331)
- [Granting responsibility for unblocked responsive decisions conflicts with action-based PAP.](../PhilLibTest/ExtensionsValue.lean#L338)

[Explore](Matrix.html#responsibility-alternatives) · [Test source](../PhilLibTest/MatrixValue.lean#L116) · [Agency.pap_conflict](Graph.html#PhilLib.Agency.pap_conflict)
