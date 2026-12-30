# Four worked cases by theorem

[Examples](Pilots.md) · [Attributions](Derivations.md) · [Translation checks](ResearchChecks.md)

The tables link all 100 theorems in these four modules to their Lean statements and proofs, grouped by the question they address. Each letter records the attribution of the individual theorem in the [catalog](Attributions.json). **A** means attested, **R** an adapted reconstruction and **L** a local deduction. A dagger marks a theorem whose conclusion uses a comparison predicate. See the linked case guides for assumptions and sources.

## Knowledge and belief

[Case guide](BeliefScope.md) · 8 groups · 21 theorems · 10 comparisons

| Lean statements | Scope |
| --- | --- |
| [`lower_box`](../PhilLib/Epistemology/BeliefScope.lean#L33) R† · [`cell_s5`](../PhilLib/Epistemology/BeliefScope.lean#L43) L · [`successor_cell`](../PhilLib/Epistemology/BeliefScope.lean#L47) R | The reflexive closure expresses true belief. Worlds in one cell have equal sets of belief successors. |
| [`awareness_iff`](../PhilLib/Epistemology/BeliefScope.lean#L52) R† · [`inclusion_iff`](../PhilLib/Epistemology/BeliefScope.lean#L66) R† · [`bounds_iff`](../PhilLib/Epistemology/BeliefScope.lean#L80) L† | On a fixed KD45 frame, the two bridges bound a reflexive knowledge relation between the reflexive closure and the cell relation. These bounds leave transitivity open. |
| [`lower_admissible`](../PhilLib/Epistemology/BeliefScope.lean#L96) R · [`s5_iff_cell`](../PhilLib/Epistemology/BeliefScope.lean#L109) A† · [`endpoints_iff`](../PhilLib/Epistemology/BeliefScope.lean#L121) L · [`agreement_iff`](../PhilLib/Epistemology/BeliefScope.lean#L140) L · [`strict_of_nonfactive`](../PhilLib/Epistemology/BeliefScope.lean#L156) L† | The cell relation is the unique bridged S5 expansion. The reflexive closure supplies a bridged S4 expansion. Their coincidence requires factive belief. |
| [`reversed_conflict`](../PhilLib/Epistemology/BeliefScope.lean#L166) R† | On a nonfactive KD45 frame, reversing the nesting in one bridge produces a conflict. Each requirement has a separate S5 witness. |
| [`independent_of_split`](../PhilLib/Epistemology/BeliefScope.lean#L180) L† · [`split_of_incomparable`](../PhilLib/Epistemology/BeliefScope.lean#L207) L · [`independence_iff`](../PhilLib/Epistemology/BeliefScope.lean#L230) L · [`minimal_iff`](../PhilLib/Epistemology/BeliefScope.lean#L241) L | Independence of the two bridges requires a cell with two distinct members and a world outside that cell. The same condition makes the pair minimal for recovering the S5 expansion. |
| [`locality`](../PhilLib/Epistemology/BeliefScope.lean#L263) L · [`expresses_iff_lower`](../PhilLib/Epistemology/BeliefScope.lean#L281) R† | A belief formula sees only the current world and its belief successors on a transitive frame. This locality constrains explicit definitions. |
| [`expresses_cell_iff`](../PhilLib/Epistemology/BeliefScope.lean#L310) L · [`definition_conflict`](../PhilLib/Epistemology/BeliefScope.lean#L318) L† | With unrestricted valuations and a designated atom, the cell modality is explicitly expressible exactly when belief is factive. |
| [`reversed_conflict_iff`](../PhilLib/Epistemology/BeliefScope.lean#L330) L | For serial belief, the reversed bridge conflicts with knowledge implying belief exactly when the belief relation fails S5. |

## Ravens

[Case guide](RavenScope.md) · 7 groups · 23 theorems · 17 comparisons

| Lean statements | Scope |
| --- | --- |
| [`extend_weak`](../PhilLib/Science/RavenScope.lean#L30) L · [`weak_profiles`](../PhilLib/Science/RavenScope.lean#L38) L† · [`full_profiles`](../PhilLib/Science/RavenScope.lean#L51) R† | The weak rule can extend an admissible support profile for one law to a rule on all laws. This leaves simultaneous prescriptions for different laws open. |
| [`realizable_cells`](../PhilLib/Science/RavenScope.lean#L100) L · [`row_totals`](../PhilLib/Science/RavenScope.lean#L123) L · [`supports_iff`](../PhilLib/Science/RavenScope.lean#L129) R · [`white_raven_excluded`](../PhilLib/Science/RavenScope.lean#L135) L | Each evidence table comes from one set of ordered pairs. All four observations share a prior. Observing a white raven refutes the hypothesis. |
| [`weak_fit_iff`](../PhilLib/Science/RavenScope.lean#L146) L† · [`full_fit_iff`](../PhilLib/Science/RavenScope.lean#L161) L† · [`full_fit_strict`](../PhilLib/Science/RavenScope.lean#L176) L† · [`weak_fit_strict`](../PhilLib/Science/RavenScope.lean#L183) L† | The signs of the updates determine which qualitative rules fit the given sample. The rule may depend on that sample. |
| [`balance_iff`](../PhilLib/Science/RavenScope.lean#L208) L† · [`raven_positive`](../PhilLib/Science/RavenScope.lean#L221) R† · [`shoe_reversal`](../PhilLib/Science/RavenScope.lean#L230) L† · [`raven_only_iff`](../PhilLib/Science/RavenScope.lean#L245) L† · [`joint_neutrality`](../PhilLib/Science/RavenScope.lean#L256) L† | Under raven neutrality a black raven confirms the hypothesis. A white shoe then confirms exactly when a black shoe disconfirms. |
| [`weak_independent`](../PhilLib/Science/RavenScope.lean#L264) L† · [`full_conflict`](../PhilLib/Science/RavenScope.lean#L274) L† | Raven neutrality and weak fit realize all four combinations. Raven neutrality conflicts with full fit. See the [exchangeable witnesses](ResearchChecks.md#exchangeable-raven-samples). |
| [`neutrality_strict`](../PhilLib/Science/RavenScope.lean#L283) L† · [`neutrality_minimal`](../PhilLib/Science/RavenScope.lean#L292) L† | Two neutrality assumptions suffice for the black-raven-only positive profile. Each deletion admits a counterexample. Other assumptions can also give that profile. |
| [`nonblack_predicts`](../PhilLib/Science/RavenScope.lean#L319) L · [`selection_reversal`](../PhilLib/Science/RavenScope.lean#L325) L† · [`selection_strict`](../PhilLib/Science/RavenScope.lean#L334) L† | Conditioning on nonblack status changes the reference probability. The final report can raise the conditional probability even when it lowers the original one. |

## Personal identity

[Case guide](FissionScope.md) · 9 groups · 28 theorems · 17 comparisons

| Lean statements | Scope |
| --- | --- |
| [`Walk.equal`](../PhilLib/Metaphysics/FissionScope.lean#L45) L · [`component_preserves`](../PhilLib/Metaphysics/FissionScope.lean#L56) L · [`walk_iff`](../PhilLib/Metaphysics/FissionScope.lean#L62) L | Assigning a common label to the endpoints of each link forces equal labels along undirected walks. |
| [`fits_iff`](../PhilLib/Metaphysics/FissionScope.lean#L69) L† · [`exact_iff`](../PhilLib/Metaphysics/FissionScope.lean#L78) L† · [`fits_continuous`](../PhilLib/Metaphysics/FissionScope.lean#L89) L† · [`conflict_iff`](../PhilLib/Metaphysics/FissionScope.lean#L97) L | Preservation permits extra identifications. Exact recovery requires the labels to reflect continuity as well. |
| [`fits_local`](../PhilLib/Metaphysics/FissionScope.lean#L113) R† · [`TwoDates.independent`](../PhilLib/Metaphysics/FissionScope.lean#L223) L† | A single stage per person per date rules out both simultaneous rival successors and simultaneous rival predecessors. Two-date models separate the bans. |
| [`adjacent_forward`](../PhilLib/Metaphysics/FissionScope.lean#L124) L† · [`adjacent_local`](../PhilLib/Metaphysics/FissionScope.lean#L131) L† · [`reduce_walk`](../PhilLib/Metaphysics/FissionScope.lean#L152) L · [`adjacent_exact`](../PhilLib/Metaphysics/FissionScope.lean#L183) L† · [`adjacent_fits`](../PhilLib/Metaphysics/FissionScope.lean#L207) L† | With adjacent dates the two bans make links a partial matching between consecutive dates. This suffices for an exact representation. |
| [`Crossed.forward`](../PhilLib/Metaphysics/FissionScope.lean#L247) L · [`Crossed.no_rivals`](../PhilLib/Metaphysics/FissionScope.lean#L253) L · [`Crossed.conflict`](../PhilLib/Metaphysics/FissionScope.lean#L265) L† · [`Crossed.strict`](../PhilLib/Metaphysics/FissionScope.lean#L276) L† | On five stages an alternating path forces distinct coeval stages to share an identity despite both local bans. |
| [`Crossed.joint_iff`](../PhilLib/Metaphysics/FissionScope.lean#L301) L† · [`Crossed.minimal`](../PhilLib/Metaphysics/FissionScope.lean#L318) L† | Deleting any one link removes the conflict on the fixed five-stage pattern. The minimum possible stage count is a separate question. |
| [`Delayed.fits_unique`](../PhilLib/Metaphysics/FissionScope.lean#L342) L · [`Delayed.exact_strict`](../PhilLib/Metaphysics/FissionScope.lean#L374) L† | In the delayed split, the accepted links can share labels consistently even though the labels cannot recover the criterion exactly. |
| [`Skipped.incomplete`](../PhilLib/Metaphysics/FissionScope.lean#L404) L† · [`Skipped.strict`](../PhilLib/Metaphysics/FissionScope.lean#L423) L† | On three stages a missing comparison can prevent exact recovery after directed closure. |
| [`four_needed`](../PhilLib/Metaphysics/FissionScope.lean#L438) L · [`SmallCrossed.forward`](../PhilLib/Metaphysics/FissionScope.lean#L479) L · [`SmallCrossed.no_rivals`](../PhilLib/Metaphysics/FissionScope.lean#L484) L · [`SmallCrossed.conflict`](../PhilLib/Metaphysics/FissionScope.lean#L497) L† | Four stages suffice for a forward graph satisfying both local bans but admitting no preserving assignment. The lower bound holds without a finite-carrier hypothesis. |

## Rights and unanimity

[Case guide](RightsScope.md) · 7 groups · 28 theorems · 17 comparisons

| Lean statements | Scope |
| --- | --- |
| [`least_relation`](../PhilLib/Ethics/RightsScope.lean#L63) L† · [`required_asymmetric`](../PhilLib/Ethics/RightsScope.lean#L123) L | The required comparisons give a lower bound for every permissible relation under the fixed rights and strict individual ballots. |
| [`ranking_viable`](../PhilLib/Ethics/RightsScope.lean#L80) L† · [`viable_asymmetric`](../PhilLib/Ethics/RightsScope.lean#L106) L† | Strict ranking implies menu viability, which implies asymmetry. Witnesses distinguish the reverse implications. |
| [`viable_safe`](../PhilLib/Ethics/RightsScope.lean#L130) R† · [`table_ranking`](../PhilLib/Ethics/RightsScope.lean#L176) L · [`local_completion`](../PhilLib/Ethics/RightsScope.lean#L220) L · [`strict_feasibility`](../PhilLib/Ethics/RightsScope.lean#L232) L† · [`viable_feasibility`](../PhilLib/Ethics/RightsScope.lean#L241) L† · [`book_unsafe`](../PhilLib/Ethics/RightsScope.lean#L374) A | With three alternatives, safety characterizes both strict and viable feasibility at one profile. The book profile violates safety. |
| [`required_iia`](../PhilLib/Ethics/RightsScope.lean#L249) L · [`same_votes_flip`](../PhilLib/Ethics/RightsScope.lean#L256) L · [`complete_iia`](../PhilLib/Ethics/RightsScope.lean#L265) L · [`complete_acceptable`](../PhilLib/Ethics/RightsScope.lean#L194) L · [`coherence_necessary`](../PhilLib/Ethics/RightsScope.lean#L281) L† · [`strict_domains`](../PhilLib/Ethics/RightsScope.lean#L289) L† | Across a domain a strict independent rule also needs coherence. The rights fix two pairs and the votes on the remaining pair must support a consistent completion. |
| [`required_viable`](../PhilLib/Ethics/RightsScope.lean#L302) L† · [`viable_domains`](../PhilLib/Ethics/RightsScope.lean#L311) L† · [`unrestricted_rules`](../PhilLib/Ethics/RightsScope.lean#L322) L† · [`strict_viable_domains`](../PhilLib/Ethics/RightsScope.lean#L359) L† · [`viable_asymmetric_domains`](../PhilLib/Ethics/RightsScope.lean#L381) L† | The required relation suffices for a viable independent rule on a safe domain. Strict completion at each profile can instead give up independence. |
| [`dissent_safe`](../PhilLib/Ethics/RightsScope.lean#L337) L · [`safety_not_coherent`](../PhilLib/Ethics/RightsScope.lean#L342) L · [`strict_iia_conflict`](../PhilLib/Ethics/RightsScope.lean#L353) L† · [`independent_conditions`](../PhilLib/Ethics/RightsScope.lean#L390) L† | Safety does not imply coherence. Two safe profiles with identical votes on one pair can force opposite social rankings of that pair. |
| [`trilemma_iff`](../PhilLib/Ethics/RightsScope.lean#L416) L · [`safe_trilemma`](../PhilLib/Ethics/RightsScope.lean#L440) L† · [`safe_minimal`](../PhilLib/Ethics/RightsScope.lean#L447) L† | With unanimity fixed on the safe domain, dropping any one of strict ranking, the two rights taken together, or independence removes the conflict. |
