# Vocabulary across modules

[Alignment guide](Alignment.md) · [Theory matrices](Matrix.md) · [All concepts](Concepts.md) · [Signatures and uses](Vocabulary.json)

Two lists serve different purposes. The first follows curated concepts across modules, even when the names differ. The second scans 1780 public non-theorem declarations and finds 211 short names shared across modules by 579 declarations. A matching name supplies no translation. The structured data list direct occurrences in public theorem types. Definitions may introduce further dependencies.

## How to use the readings

Each entry names a distinction and a condition for comparison. These are editorial assessments. 109 Lean checks cover 97 groups. Each checks the linked statement only. All mixed groups include at least one checked example. A separate role without a proposed bridge makes no impossibility claim. These readings have no independent review status. Fingerprints track the listed declarations and their local bodies. Imported assumptions require separate review.

- **exact** (7)  The stated data or verdict coincide under the indicated reading.
- **conditional** (24)  The specified bridge or background is required for this comparison.
- **forward** (4)  A map transports a specified result in one direction.
- **lossy** (3)  A projection discards a distinction that can matter in the source.
- **distinct** (116)  The uses have separate roles. No default identification is proposed.
- **mixed** (57)  Several roles occur together. A bridge for one pair need not extend to the group.

## Start with a distinction

- [Rate](#name-Rate) admits a lossless numerical conversion. Keeping the denominator distinguishes samples of different sizes. [Conversion checks](../PhilLibTest/Vocabulary.lean)
- [Believes](#name-Believes) admits a projection with an explicit expressibility condition. [Belief reports](../PhilLib/Language/BeliefContent.lean)
- [Consequence](#name-Consequence) can share satisfaction by keeping the valuation policy in the carrier. [Positive support](../PhilLib/Logic/SupportSemantics.lean)
- [Prior](#name-Prior), [Strict](#name-Strict) and [Rigid](#name-Rigid) illustrate different senses. A temporal priority relation has no implicit conversion to probability mass.

## Curated concepts with multiple modules

**Translation**  Check the direction of the reduct and specify which axioms are added.

[`Semantics.Translation`](../PhilLib/Foundations/Translation.lean#L18) · [`Semantics.Translation.Interprets`](../PhilLib/Foundations/Translation.lean#L40) · [`Semantics.Translation.Expands`](../PhilLib/Foundations/Translation.lean#L44) · [`Semantics.Translation.Conservative`](../PhilLib/Foundations/Translation.lean#L48) · [`Semantics.Translation.ProofConservative`](../PhilLib/Foundations/Translation.lean#L52) · [`Semantics.Translation.Isolates`](../PhilLib/Foundations/Reflection.lean#L18)

**Background and deletions**  Retained premises differ by index. The background stays fixed.

[`Comparison.restrict`](../PhilLib/Logic/Background.lean#L18) · [`Comparison.MinimalConflict`](../PhilLib/Logic/MinimalConflict.lean#L28) · [`Comparison.MinimalSufficient`](../PhilLib/Logic/MinimalConflict.lean#L35)

**Modal syntax**  A whole-model axiom is stronger than a premise true only at a designated world.

[`Modal.Formula`](../PhilLib/Logic/ProofSystem.lean#L14) · [`Modal.Model`](../PhilLib/Logic/ModalTranslation.lean#L19) · [`Modal.eval`](../PhilLib/Logic/ProofSystem.lean#L32) · [`Modal.Provable`](../PhilLib/Logic/ProofSystem.lean#L47) · [`Modal.global`](../PhilLib/Logic/ModalTranslation.lean#L24) · [`Modal.localTruth`](../PhilLib/Logic/ModalTranslation.lean#L28)

**Individual and domain**  The varying predicate of existence in modal logic differs from a fixed monadic domain.

[`Quantified.Domain`](../PhilLib/Logic/Quantified.lean#L20) · [`Quantified.All`](../PhilLib/Logic/Quantified.lean#L23) · [`Language.Monadic.Sentence`](../PhilLib/Language/DescriptionSyntax.lean#L40) · [`Language.Monadic.holds`](../PhilLib/Language/DescriptionSyntax.lean#L43)

**Property and identity**  Specify the available properties before concluding that duplicates must coincide.

[`Identity.Family`](../PhilLib/Metaphysics/Identity.lean#L21) · [`Identity.Indiscernible`](../PhilLib/Metaphysics/Identity.lean#L24) · [`Identity.Thisnesses`](../PhilLib/Metaphysics/Identity.lean#L58) · [`Language.Rigid`](../PhilLib/Language/Reference.lean#L16)

**Descriptions**  Distinguish uniqueness as an assertion from uniqueness as a presupposition.

[`Language.The`](../PhilLib/Language/Reference.lean#L55) · [`Language.Unique`](../PhilLib/Language/Reference.lean#L59) · [`Language.presupposing`](../PhilLib/Language/Descriptions.lean#L26) · [`Language.Monadic.description`](../PhilLib/Language/DescriptionSyntax.lean#L77)

**Truth and evidence**  An explicit disjointness field excludes a glut in the partial account. Four-valued support need not be disjoint.

[`Language.PartialTruth`](../PhilLib/Language/Descriptions.lean#L17) · [`ManyValued.Value`](../PhilLib/Logic/ManyValued.lean#L16) · [`Truth.Gap`](../PhilLib/Language/Truth.lean#L18) · [`Truth.Glut`](../PhilLib/Language/Truth.lean#L20)

**Time and persistence**  Represented histories and date-labeled stages support different notions of time.

[`Time.Cone`](../PhilLib/Logic/Time.lean#L144) · [`Time.Inevitable`](../PhilLib/Logic/Time.lean#L164) · [`PersonalIdentity.Continuous`](../PhilLib/Metaphysics/PersonalIdentity.lean#L19) · [`PersonalIdentity.Single`](../PhilLib/Metaphysics/PersonalIdentity.lean#L77) · [`Time.During`](../PhilLib/Logic/Time.lean#L33) · [`Time.followedBy`](../PhilLib/Logic/Time.lean#L37) · [`Time.occurrences`](../PhilLib/Logic/Time.lean#L42)

**Agent and information**  A partition models one information structure. Nonfactive belief requires a more permissive relation.

[`Epistemology.Operator`](../PhilLib/Epistemology/Knowledge.lean#L17) · [`Epistemology.KD45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L20) · [`Agreement.Partition`](../PhilLib/Epistemology/Agreement.lean#L27) · [`Agreement.Common`](../PhilLib/Epistemology/Agreement.lean#L158)

**Event and probability**  Weighted event counts and a two-by-two table are different representations. Check normalization before moving between them.

[`Agreement.Prior`](../PhilLib/Epistemology/Agreement.lean#L19) · [`Agreement.Posterior`](../PhilLib/Epistemology/Agreement.lean#L94) · [`Confirmation.Table`](../PhilLib/Science/Confirmation.lean#L16) · [`Confirmation.Raises`](../PhilLib/Science/Confirmation.lean#L26)

**Intervention and causal relevance**  An observation fixes an actual treatment. An intervention varies it holding the stated background fixed.

[`Science.Model`](../PhilLib/Science/Intervention.lean#L15) · [`Science.observe`](../PhilLib/Science/Intervention.lean#L20) · [`Science.intervene`](../PhilLib/Science/Intervention.lean#L24) · [`Causation.Situation`](../PhilLib/Metaphysics/Causation.lean#L18) · [`Causation.ButFor`](../PhilLib/Metaphysics/Causation.lean#L31)

**Dependence**  Extensional determination does not imply explanatory or causal priority.

[`Determines`](../PhilLib/Logic/Determination.lean#L15) · [`Supervenience.Profile`](../PhilLib/Mind/Global.lean#L95) · [`Supervenience.Global`](../PhilLib/Mind/Global.lean#L19)

**Terms, binders and assignments**  Arity is typed. Each binder adds its own variable and shifts the older variables.

[`FO.Signature`](../PhilLib/Logic/FirstOrder.lean#L17) · [`FO.Term`](../PhilLib/Logic/FirstOrder.lean#L22) · [`FO.Formula`](../PhilLib/Logic/FirstOrder.lean#L27) · [`FO.extend`](../PhilLib/Logic/FirstOrder.lean#L42) · [`FO.substitute`](../PhilLib/Logic/FirstOrder.lean#L101) · [`FO.instantiate`](../PhilLib/Logic/FirstOrder.lean#L127) · [`Language.Monadic.intoFO`](../PhilLib/Language/FirstOrderBridge.lean#L27)

**Range and denotation**  Compare an outer term value with inner quantifier eligibility. The two rule tests use positive semantics.

[`FO.evalOn`](../PhilLib/Logic/FirstOrder.lean#L52) · [`FO.Free.Policy`](../PhilLib/Logic/Free.lean#L20) · [`FO.Free.assess`](../PhilLib/Logic/Free.lean#L33) · [`FO.Free.UI`](../PhilLib/Logic/Free.lean#L110) · [`FO.Free.EG`](../PhilLib/Logic/Free.lean#L114)

**Total evidence**  Test determination by a chosen description before and after adding what is known.

[`Evidence.Profile`](../PhilLib/Epistemology/Evidence.lean#L20) · [`Evidence.EvidenceIsKnowledge`](../PhilLib/Epistemology/Evidence.lean#L36) · [`Evidence.Evidentialist`](../PhilLib/Epistemology/Evidence.lean#L45) · [`Evidence.InternalEvidence`](../PhilLib/Epistemology/Evidence.lean#L42) · [`Evidence.FixesKnowledge`](../PhilLib/Epistemology/EvidenceBase.lean#L17) · [`Evidence.enrich`](../PhilLib/Epistemology/EvidenceBase.lean#L20) · [`Evidence.ofGettier`](../PhilLib/Epistemology/Basing.lean#L76)

**Reasons and coherence**  Chains of reasons and holistic support by a set of claims use distinct models.

[`Regress.System`](../PhilLib/Epistemology/Regress.lean#L17) · [`Regress.Foundations`](../PhilLib/Epistemology/Regress.lean#L49) · [`Regress.InfiniteDefense`](../PhilLib/Epistemology/Regress.lean#L52) · [`Coherence.Deductive`](../PhilLib/Epistemology/Coherence.lean#L29) · [`Coherence.Redundant`](../PhilLib/Epistemology/Coherence.lean#L33)

**Environment and name transmission**  Environmental variation and a history of name borrowing test different determinants of reference.

[`Language.Externalism.Variation`](../PhilLib/Language/Externalism.lean#L33) · [`Language.Externalism.Internal`](../PhilLib/Language/Externalism.lean#L23) · [`Language.Transmission.History`](../PhilLib/Language/Transmission.lean#L17) · [`Language.Transmission.Inherits`](../PhilLib/Language/Transmission.lean#L38)

**Presupposition projection**  A connective can pass its left conjunct to the local context of its right conjunct.

[`Language.Projection.Forward`](../PhilLib/Language/Projection.lean#L55) · [`Language.Projection.strong`](../PhilLib/Language/Projection.lean#L39) · [`Language.Projection.Formula`](../PhilLib/Language/ProjectionSyntax.lean#L17) · [`Language.Projection.Licensed`](../PhilLib/Language/ProjectionSyntax.lean#L95) · [`Language.Projection.update`](../PhilLib/Language/ProjectionSyntax.lean#L90)

**Relevant implication**  Normality constrains the ternary relation. A site and its twin recover the two kinds of support.

[`Relevance.Frame`](../PhilLib/Logic/Relevance.lean#L17) · [`Relevance.Formula`](../PhilLib/Logic/Relevance.lean#L25) · [`Relevance.eval`](../PhilLib/Logic/Relevance.lean#L35) · [`Relevance.Occurs`](../PhilLib/Logic/Relevance.lean#L83) · [`Relevance.Shares`](../PhilLib/Logic/Relevance.lean#L89) · [`Relevance.signs`](../PhilLib/Logic/Paraconsistency.lean#L153)

**Defeasible inference**  A fixed selection row licenses consequences. Accepted and merely compatible additions differ.

[`Defeasible.Accept`](../PhilLib/Logic/Defeasible.lean#L20) · [`Defeasible.Cut`](../PhilLib/Logic/Defeasible.lean#L30) · [`Defeasible.Cautious`](../PhilLib/Logic/Defeasible.lean#L26) · [`Defeasible.Rational`](../PhilLib/Logic/Defeasible.lean#L34) · [`Defeasible.Smooth`](../PhilLib/Logic/Defeasible.lean#L104) · [`Defeasible.Disjunctive`](../PhilLib/Logic/Disjunctive.lean#L17)

**Direction of tense**  The past reverses the temporal relation. Global comparability can fail even if both directions are locally linear.

[`Tense.F`](../PhilLib/Logic/Tense.lean#L23) · [`Tense.P`](../PhilLib/Logic/Tense.lean#L29) · [`Tense.G`](../PhilLib/Logic/Tense.lean#L26) · [`Tense.H`](../PhilLib/Logic/Tense.lean#L32) · [`Tense.LinF`](../PhilLib/Logic/Tense.lean#L155) · [`Tense.Ever`](../PhilLib/Logic/TemporalApplications.lean#L20) · [`Tense.Exchange`](../PhilLib/Logic/TemporalApplications.lean#L48)

**Probabilistic coherence**  The event space is finite. Avoiding uniform loss and avoiding weak loss differ on null possibilities.

[`Credence.Space`](../PhilLib/Epistemology/Credence.lean#L21) · [`Credence.Book`](../PhilLib/Epistemology/Credence.lean#L27) · [`Credence.Coherent`](../PhilLib/Epistemology/Credence.lean#L50) · [`Credence.NoBook`](../PhilLib/Epistemology/DutchBook.lean#L34) · [`Credence.NoWeakBook`](../PhilLib/Epistemology/DutchBook.lean#L38)

**Truth and inferential role**  Compare a recursive interpretation with an inferential practice on a shared language.

[`Language.TruthConditions.Recursive`](../PhilLib/Language/TruthConditions.lean#L52) · [`Language.TruthConditions.Fits`](../PhilLib/Language/TruthConditions.lean#L81) · [`Language.InferentialRole.Practice`](../PhilLib/Language/InferentialRole.lean#L17) · [`Language.InferentialRole.SameRole`](../PhilLib/Language/InferentialRole.lean#L29) · [`Language.InferentialRole.SameTruth`](../PhilLib/Language/InferentialRole.lean#L37)

**Levels and fixed points of truth**  Quotation has a level in the typed model. Named sentences in the partial model may refer to one another.

[`Language.Tarski.Meta`](../PhilLib/Language/Tarski.lean#L20) · [`Language.Tarski.Adequate`](../PhilLib/Language/Tarski.lean#L42) · [`Language.FixedPointTruth.Scheme`](../PhilLib/Language/FixedPointTruth.lean#L24) · [`Language.FixedPointTruth.Transparent`](../PhilLib/Language/FixedPointTruth.lean#L112) · [`Language.FixedPointTruth.least`](../PhilLib/Language/FixedPointTruth.lean#L149) · [`Language.FixedPointTruth.ConsistentFix`](../PhilLib/Language/TruthSupport.lean#L10) · [`Language.FixedPointTruth.UniqueConsistent`](../PhilLib/Language/TruthSupport.lean#L15)

**Revision of truth assignments**  Keep one run distinct from agreement across initial hypotheses or a bound uniform in the hypothesis.

[`Language.RevisionTruth.run`](../PhilLib/Language/RevisionTruth.lean#L21) · [`Language.RevisionTruth.Stable`](../PhilLib/Language/RevisionTruth.lean#L57) · [`Language.RevisionTruth.Agreed`](../PhilLib/Language/RevisionTruth.lean#L64) · [`Language.RevisionTruth.Uniform`](../PhilLib/Language/RevisionTruth.lean#L68) · [`LTL.stream`](../PhilLib/Logic/TemporalApplications.lean#L121)

**Worlds and counterparts**  World membership, accessibility and counterpart relations play different roles.

[`Worlds.Atlas`](../PhilLib/Metaphysics/Worlds.lean#L19) · [`Worlds.Concrete`](../PhilLib/Metaphysics/Worlds.lean#L43) · [`Worlds.Mates`](../PhilLib/Metaphysics/Worlds.lean#L35) · [`Counterpart.Could`](../PhilLib/Metaphysics/Counterpart.lean#L29) · [`Counterpart.Must`](../PhilLib/Metaphysics/Counterpart.lean#L33) · [`Counterpart.UniqueAt`](../PhilLib/Metaphysics/Counterpart.lean#L105)

**Adopted means and foreseen effects**  Distinguish an effect included in a plan from a causal intermediary and a merely anticipated effect.

[`Intention.Plan`](../PhilLib/Action/Intention.lean#L13) · [`Intention.Intended`](../PhilLib/Action/Intention.lean#L19) · [`DoubleEffect.Case`](../PhilLib/Ethics/DoubleEffect.lean#L12) · [`DoubleEffect.Side`](../PhilLib/Ethics/DoubleEffect.lean#L24) · [`DoubleEffect.Direct`](../PhilLib/Ethics/DoubleEffect.lean#L27) · [`DoubleEffect.Permitted`](../PhilLib/Ethics/DoubleEffect.lean#L30)

**Fit and basing**  Holding a belief on an appropriate basis adds a condition to propositional fit.

[`Evidence.Evidentialist`](../PhilLib/Epistemology/Evidence.lean#L45) · [`Evidence.Fit`](../PhilLib/Epistemology/Evidence.lean#L49) · [`Evidence.Based`](../PhilLib/Epistemology/Basing.lean#L29)

**Selection cardinality**  All consequents can detect any pair of distinct alternatives. Restricted tests need only agree on the selected set. Neither test requires a witness.

[`Counterfactual.CEM`](../PhilLib/Logic/Counterfactual.lean#L25) · [`Counterfactual.Single`](../PhilLib/Logic/SelectionMaps.lean#L18) · [`Counterfactual.CEMFor`](../PhilLib/Logic/Counterfactual.lean#L144)

**Choice and manipulation**  Only attainable outcomes enter the range-relative dictatorship conclusion.

[`SocialChoice.Choice`](../PhilLib/Social/Strategy.lean#L18) · [`SocialChoice.StrategyProof`](../PhilLib/Social/Strategy.lean#L24) · [`SocialChoice.Manipulable`](../PhilLib/Social/Strategy.lean#L233) · [`SocialChoice.RangeTop`](../PhilLib/Social/Range.lean#L55) · [`SocialChoice.narrow`](../PhilLib/Social/Range.lean#L64)

**Belief as universal support or a presented world**  Compare a point observation with live alternatives only after specifying which propositions distinguish worlds.

[`Tracking.Believes`](../PhilLib/Epistemology/Tracking.lean#L23) · [`Language.Implicature.Believes`](../PhilLib/Language/Implicature.lean#L45) · [`Science.Adequacy.Believes`](../PhilLib/Science/Adequacy.lean#L108) · [`Language.BeliefContent.projected`](../PhilLib/Language/BeliefContent.lean#L18)

**Positive designation and consequence**  Valuation restrictions stay inside the model type. Designation by truth support leaves negative support independent.

[`ManyValued.Consequence`](../PhilLib/Logic/ManyValued.lean#L98) · [`Semantics.Consequence`](../PhilLib/Foundations/Semantics.lean#L33) · [`ManyValued.supports`](../PhilLib/Logic/SupportSemantics.lean#L18)

**Numerical rates across interpretations**  Preserve a numerator and denominator separately from their explanatory role.

[`Agreement.Rate`](../PhilLib/Epistemology/Agreement.lean#L42) · [`Reliability.Rate`](../PhilLib/Epistemology/Reliability.lean#L28) · [`Standards.asReport`](../PhilLib/Epistemology/Standards.lean#L158) · [`Standards.asCutoff`](../PhilLib/Epistemology/Standards.lean#L162)

**Vocabulary size and admissible valuations**  A vocabulary restriction can erase a distinction in consequence even while changing the set of valuations.

[`ManyValued.TwoLetters`](../PhilLib/Logic/AtomScope.lean#L17) · [`ManyValued.Allows`](../PhilLib/Logic/ManyValued.lean#L35) · [`ManyValued.Consequence`](../PhilLib/Logic/ManyValued.lean#L98)

**Reports and ticket schedules**  Updating a centered book and counting tickets across a trial require different inputs.

[`SleepingBeauty.Weights`](../PhilLib/Decision/SleepingBeauty.lean#L45) · [`SleepingBeauty.DaySignal`](../PhilLib/Decision/DaySignal.lean#L17) · [`SleepingBeauty.received`](../PhilLib/Decision/DaySignal.lean#L24) · [`SleepingBeauty.EvenTicket`](../PhilLib/Decision/DaySignal.lean#L67)

**Evidence for a binary comparison**  A pair of verdicts names a region of models. The same pair of predicates can satisfy multiple comparisons.

[`Comparison.BinaryClaim`](../PhilLib/Foundations/Regions.lean#L34) · [`Comparison.VerdictPair`](../PhilLib/Foundations/Regions.lean#L18) · [`Comparison.constraintAt`](../PhilLib/Foundations/Regions.lean#L51) · [`Comparison.occupies`](../PhilLib/Foundations/Regions.lean#L30) · [`Comparison.Strict`](../PhilLib/Logic/Comparison.lean#L29) · [`Comparison.CoversRegions`](../PhilLib/Foundations/Regions.lean#L159)

**Ranges of modal judgments**  Knowledge and justified true belief inspect different unions of alternatives. Equality of all box judgments determines a row when every predicate is available.

[`Epistemology.boxAt`](../PhilLib/Epistemology/Knowledge.lean#L21) · [`Gettier.Model.knowledgeRange`](../PhilLib/Epistemology/Gettier.lean#L37) · [`Gettier.Model.jtbRange`](../PhilLib/Epistemology/Gettier.lean#L40)

**Finite directed reachability**  Transfer one predicate along a given path. Forward stability and backwards preservation have different directions. The source can reach itself in zero steps.

[`Frame.Reach`](../PhilLib/Logic/Frames.lean#L105) · [`Ontological.Stable`](../PhilLib/Religion/Ontological.lean#L77) · [`Quantified.Increasing`](../PhilLib/Logic/Quantified.lean#L41) · [`Quantified.Decreasing`](../PhilLib/Logic/Quantified.lean#L37)

## Repeated names

[`Accept`](#name-Accept) · [`Act`](#name-Act) · [`Actual`](#name-Actual) · [`Adequate`](#name-Adequate) · [`Admissible`](#name-Admissible) · [`Agreement`](#name-Agreement) · [`Agrees`](#name-Agrees) · [`Aligned`](#name-Aligned) · [`Alone`](#name-Alone) · [`Alternative`](#name-Alternative) · [`Analysis`](#name-Analysis) · [`Asymmetric`](#name-Asymmetric) · [`Atomic`](#name-Atomic) · [`Attribution`](#name-Attribution) · [`Avoidable`](#name-Avoidable) · [`Background`](#name-Background) · [`Basic`](#name-Basic) · [`Beats`](#name-Beats) · [`Believes`](#name-Believes) · [`Best`](#name-Best) · [`Both`](#name-Both) · [`Can`](#name-Can) · [`Candidate`](#name-Candidate) · [`Case`](#name-Case) · [`Causal`](#name-Causal) · [`Center`](#name-Center) · [`Certain`](#name-Certain) · [`Chain`](#name-Chain) · [`Choice`](#name-Choice) · [`Closed`](#name-Closed) · [`Code`](#name-Code) · [`Coherent`](#name-Coherent) · [`Common`](#name-Common) · [`Complete`](#name-Complete) · [`Conditional`](#name-Conditional) · [`Connected`](#name-Connected) · [`Consequence`](#name-Consequence) · [`Consistent`](#name-Consistent) · [`Decisive`](#name-Decisive) · [`Derives`](#name-Derives) · [`Direct`](#name-Direct) · [`Disjunctive`](#name-Disjunctive) · [`Eligible`](#name-Eligible) · [`Empirical`](#name-Empirical) · [`Episode`](#name-Episode) · [`Event`](#name-Event) · [`ExcludedMiddle`](#name-ExcludedMiddle) · [`Exclusive`](#name-Exclusive) · [`Explosive`](#name-Explosive) · [`Extends`](#name-Extends) · [`Failed`](#name-Failed) · [`Family`](#name-Family) · [`Fits`](#name-Fits) · [`Fixed`](#name-Fixed) · [`Formula`](#name-Formula) · [`Forward`](#name-Forward) · [`Founded`](#name-Founded) · [`Fresh`](#name-Fresh) · [`Gap`](#name-Gap) · [`Generated`](#name-Generated) · [`Global`](#name-Global) · [`History`](#name-History) · [`IIA`](#name-IIA) · [`Identifies`](#name-Identifies) · [`Inference`](#name-Inference) · [`Inherits`](#name-Inherits) · [`Inquiry`](#name-Inquiry) · [`Internal`](#name-Internal) · [`Invariant`](#name-Invariant) · [`Joint`](#name-Joint) · [`Law`](#name-Law) · [`Link`](#name-Link) · [`Live`](#name-Live) · [`Local`](#name-Local) · [`Model`](#name-Model) · [`Mutual`](#name-Mutual) · [`Neutral`](#name-Neutral) · [`Occurs`](#name-Occurs) · [`Order`](#name-Order) · [`Overlap`](#name-Overlap) · [`Pair`](#name-Pair) · [`Pareto`](#name-Pareto) · [`Person`](#name-Person) · [`Policy`](#name-Policy) · [`Positive`](#name-Positive) · [`Possible`](#name-Possible) · [`Practice`](#name-Practice) · [`Premise`](#name-Premise) · [`Preserves`](#name-Preserves) · [`Prior`](#name-Prior) · [`Profile`](#name-Profile) · [`Rate`](#name-Rate) · [`Record`](#name-Record) · [`Refines`](#name-Refines) · [`Regular`](#name-Regular) · [`Relevant`](#name-Relevant) · [`Reliable`](#name-Reliable) · [`Reports`](#name-Reports) · [`Required`](#name-Required) · [`Rigid`](#name-Rigid) · [`Rooted`](#name-Rooted) · [`Rule`](#name-Rule) · [`Safe`](#name-Safe) · [`Same`](#name-Same) · [`Sample`](#name-Sample) · [`Scale`](#name-Scale) · [`Scheme`](#name-Scheme) · [`Secure`](#name-Secure) · [`Sentence`](#name-Sentence) · [`Settled`](#name-Settled) · [`Shared`](#name-Shared) · [`Single`](#name-Single) · [`Situation`](#name-Situation) · [`Sound`](#name-Sound) · [`Stable`](#name-Stable) · [`Stage`](#name-Stage) · [`State`](#name-State) · [`Strict`](#name-Strict) · [`Strong`](#name-Strong) · [`Success`](#name-Success) · [`Successful`](#name-Successful) · [`Sufficient`](#name-Sufficient) · [`Symmetric`](#name-Symmetric) · [`System`](#name-System) · [`Term`](#name-Term) · [`Theory`](#name-Theory) · [`Token`](#name-Token) · [`Total`](#name-Total) · [`Tracks`](#name-Tracks) · [`Transfer`](#name-Transfer) · [`Twins`](#name-Twins) · [`Uniform`](#name-Uniform) · [`UniqueAt`](#name-UniqueAt) · [`Use`](#name-Use) · [`Valid`](#name-Valid) · [`Validates`](#name-Validates) · [`Variation`](#name-Variation) · [`Viable`](#name-Viable) · [`Weak`](#name-Weak) · [`Wins`](#name-Wins) · [`World`](#name-World) · [`access`](#name-access) · [`assertion`](#name-assertion) · [`atom`](#name-atom) · [`biased`](#name-biased) · [`byRank`](#name-byRank) · [`cell`](#name-cell) · [`chain`](#name-chain) · [`claim`](#name-claim) · [`complement`](#name-complement) · [`conclusion`](#name-conclusion) · [`condition`](#name-condition) · [`constant`](#name-constant) · [`contest`](#name-contest) · [`context`](#name-context) · [`date`](#name-date) · [`delayed`](#name-delayed) · [`denote`](#name-denote) · [`direct`](#name-direct) · [`embed`](#name-embed) · [`eval`](#name-eval) · [`extend`](#name-extend) · [`fixed`](#name-fixed) · [`fork`](#name-fork) · [`holds`](#name-holds) · [`input`](#name-input) · [`join`](#name-join) · [`joint`](#name-joint) · [`link`](#name-link) · [`loan`](#name-loan) · [`mass`](#name-mass) · [`meet`](#name-meet) · [`negate`](#name-negate) · [`observe`](#name-observe) · [`pair`](#name-pair) · [`paired`](#name-paired) · [`part`](#name-part) · [`payout`](#name-payout) · [`pool`](#name-pool) · [`possible`](#name-possible) · [`prediction`](#name-prediction) · [`prior`](#name-prior) · [`priority`](#name-priority) · [`propositional`](#name-propositional) · [`regress`](#name-regress) · [`relay`](#name-relay) · [`rename`](#name-rename) · [`replace`](#name-replace) · [`report`](#name-report) · [`reports`](#name-reports) · [`restrict`](#name-restrict) · [`revise`](#name-revise) · [`sample`](#name-sample) · [`scene`](#name-scene) · [`score`](#name-score) · [`singleton`](#name-singleton) · [`split`](#name-split) · [`standard`](#name-standard) · [`substitute`](#name-substitute) · [`swap`](#name-swap) · [`table`](#name-table) · [`three`](#name-three) · [`time`](#name-time) · [`total`](#name-total) · [`translation`](#name-translation) · [`trial`](#name-trial) · [`twins`](#name-twins) · [`uniform`](#name-uniform) · [`update`](#name-update) · [`value`](#name-value) · [`weighted`](#name-weighted)

<a id="name-Accept"></a>

### `Accept`

- [`Abduction.Accept`](../PhilLib/Science/Abduction.lean#L36) · A threshold rule accepts only winners of sufficient quality.
- [`Complaints.Accept`](../PhilLib/Ethics/Complaints.lean#L16) · No individual objection defeats the proposal.
- [`Defeasible.Accept`](../PhilLib/Logic/Defeasible.lean#L20) · A conclusion follows defeasibly from the input on the chosen row.
- [`NormEmbedding.Accept`](../PhilLib/Metaethics/Embedding.lean#L25) · Committing to p rules out every point not admitted by p.

**mixed**  Abduction requires a unique live winner meeting a merit threshold. Complaints excludes an objection stronger than every objection to a rival. Defeasible consequence tests one revision row, while norm embedding tests a sentence at every live fact–standard pair.

For the latter two, use the live points as the selected row and admission of the sentence as the conclusion. Empty rows pass vacuously. Neither ranking nor individual complaints are encoded by that translation.

- [Only the chosen revision row needs to agree with the live fact–standard pairs.](../PhilLibTest/NamesEarly.lean#L14)

<a id="name-Act"></a>

### `Act`

- [`Consequences.Act`](../PhilLib/Ethics/Consequences.lean#L16) · The act passes if its outcome maximizes value over the feasible menu.
- [`Newcomb.Act`](../PhilLib/Decision/Newcomb.lean#L19) · Take the opaque box alone or take both boxes.

**distinct**  Newcomb supplies two actions, taking one box or both. Consequences supplies a predicate on actions whose outcomes attain maximal value in the entire menu.

Instantiate the menu with the two box choices only after specifying an outcome map and valuation. The choice labels alone settle neither predictions nor the ranking.

<a id="name-Actual"></a>

### `Actual`

- [`Causation.Actual`](../PhilLib/Metaphysics/Causation.lean#L28) · The candidate event and the outcome both occur.
- [`CauseMembership.Actual`](../PhilLib/Metaphysics/CauseMembership.lean#L22) · The candidate and the outcome are both actual.
- [`RestrictedFitch.Actual`](../PhilLib/Logic/RestrictedFitch.lean#L21) · Admissible truths are already known at every point where they hold.

**mixed**  Both causal tests require the positive candidate and positive response at the recorded inputs. Restricted Fitch instead requires every true proposition in a designated class to be known wherever true.

CauseMembership.fromSituation preserves both causal conjuncts for Boolean background inputs. Larger backgrounds require their own response tables. No epistemic operator or restriction on propositions follows from actual occurrence.

- [The Boolean response table preserves actual occurrence and the two dependence tests.](../PhilLibTest/NamesEarly.lean#L22)

<a id="name-Adequate"></a>

### `Adequate`

- [`Language.Tarski.Adequate`](../PhilLib/Language/Tarski.lean#L42) · A semantic version of Convention T, testing every named object sentence.
- [`Science.Adequacy.Adequate`](../PhilLib/Science/Adequacy.lean#L34) · Empirical adequacy requires a single model for all observable answers.

**distinct**  Tarski tests truth ascriptions against copied object sentences for every formula at a valuation. Science requires one permitted model matching all observable answers, including unobserved ones.

Preserve the object language and its truth predicate for the first test. For the second, specify which questions are observable and which assignments the theory permits before assessing fit.

<a id="name-Admissible"></a>

### `Admissible`

- [`Ravens.Admissible`](../PhilLib/Science/Ravens.lean#L259) · A table can assign positive count only to realizable cells. Repeated samples are allowed.
- [`Skepticism.Paddock.Admissible`](../PhilLib/Epistemology/Skepticism.lean#L107) · Knowledge is factive here and includes every valid proposition.
- [`SocialChoice.Weak.Admissible`](../PhilLib/Social/WeakArrow.lean#L24) · Arrow's positive conditions in a weak-order formulation with strict unanimity.

**distinct**  Ravens demands realizable positive cells in an evidence table. Paddock requires truth at the zebra world and acceptance of valid propositions. Weak social choice requires ballot representation, Pareto and pairwise independence.

Test table support by witnesses, the epistemic analysis by its lower and upper bounds, and the social rule over profiles in both comparison directions. These constraints use different domains.

<a id="name-Agreement"></a>

### `Agreement`

- [`Laws.Agreement`](../PhilLib/Metaphysics/Laws.lean#L188) · The two tests of lawhood coincide across the scenarios.
- [`Nominalism.Agreement`](../PhilLib/Metaphysics/Nominalism.lean#L46) · Exact agreement on the admissible classifications.

**distinct**  Laws equates best-system and governing verdicts in every scenario. Nominalism equates exact predicate extensions and closed pairwise resemblance classes in one profile.

Reuse pointwise equivalence after fixing its domain. Lawhood ranges over generalizations for each study, while resemblance ranges over collections of individuals.

<a id="name-Agrees"></a>

### `Agrees`

- [`Ravens.Agrees`](../PhilLib/Science/Ravens.lean#L285) · A local agreement constraint for one observation and one hypothesis. Other evidential judgments of the rule remain unspecified.
- [`Taste.Agrees`](../PhilLib/Aesthetics/Judgment.lean#L56) · The panel agrees on a report.

**distinct**  Ravens compares a confirmation rule with probability raising on the specific white-shoe case. Taste requires a report function to be constant across judges.

Supply the fixed hypothesis, observation and table for Ravens. To compare judges, hold the report coordinate fixed. Unanimous verdicts can differ from unanimous descriptions.

<a id="name-Aligned"></a>

### `Aligned`

- [`Decision.Aligned`](../PhilLib/Decision/Subjective.lean#L45) · All rows use the same tradeoffs, allowing zero rows.
- [`Distribution.Aligned`](../PhilLib/Ethics/Transfers.lean#L15) · The names of the lower and upper ranks can be kept fixed. Ties at either endpoint allow either compatible ordering.

**distinct**  Decision requires every row of state-dependent scores to be proportional to one benchmark utility scale, allowing zero rows. Distribution requires the same weak ordering of two recipients in both allocations.

Keep utility units and state weights in the first test. Keep recipient identities fixed in the second, where ties can satisfy either orientation.

<a id="name-Alone"></a>

### `Alone`

- [`CauseMembership.Alone`](../PhilLib/Metaphysics/CauseMembership.lean#L25) · Singleton dependence with all other inputs at their actual values.
- [`UniversalLaw.Alone`](../PhilLib/Ethics/UniversalLaw.lean#L21) · Acting as the sole adopter is effective in each triggering case.

**distinct**  Cause membership checks whether removing the candidate at the actual background defeats the actual positive outcome. Universal law asks whether each triggered individual would succeed as sole adopter.

Fix other causal inputs at their recorded values for removal. In the maxim model the adopted set is a singleton and success is only required for triggered individuals.

<a id="name-Alternative"></a>

### `Alternative`

- [`Agency.Alternative`](../PhilLib/Ethics/Alternatives.lean#L71) · Some possible decision would change the final action.
- [`Histories.Alternative`](../PhilLib/Action/Histories.lean#L30) · A different final action somewhere with the same past and laws.

**conditional**  Agency varies a Boolean decision and compares final actions after any override. Histories varies a continuation while holding past and laws fixed, then compares its action readout.

Match the actual action and the set of reachable actions. Histories.controller gives the binary embedding with a shared past and laws. Encoding the decision in the past can block a genuine decision alternative.

- [Matching the actual action and the reachable outcomes suffices, even if many histories realize one action.](../PhilLibTest/NamesEarly.lean#L31)

<a id="name-Analysis"></a>

### `Analysis`

- [`Epistemology.Analysis`](../PhilLib/Epistemology/Closure.lean#L20) · An analysis selects a set of propositions at a fixed point.
- [`Essence.Analysis`](../PhilLib/Metaphysics/Essence.lean#L42) · The existence-conditioned test gives a necessary and sufficient analysis of essence.

**distinct**  Epistemology names the type of predicates on intensions. Essence asserts a biconditional between essential predication and holding wherever the object exists.

An epistemic analysis still needs a chosen predicate. The essentialist thesis needs a model of presence and predication, with a separate check for objects present nowhere.

<a id="name-Asymmetric"></a>

### `Asymmetric`

- [`Decision.Urn.Asymmetric`](../PhilLib/Decision/Ambiguity.lean#L131) · Rankings used as strict preferences must be asymmetric.
- [`Dependence.Asymmetric`](../PhilLib/Metaphysics/Dependence.lean#L42) · EDA. Rigid necessitation holds in exactly the indicated direction.
- [`SocialChoice.Sen.RightsScope.Asymmetric`](../PhilLib/Ethics/RightsScope.lean#L35) · A single pair cannot be ranked in both directions.

**mixed**  Urn rankings of acts and rights comparisons of candidates forbid each ordered pair from holding in both directions. Dependence singles out a pair with rigid existential dependence in exactly one direction.

Pull strict rankings back along a chosen map of alternatives. For dependence, use the strict part of rigid dependence to obtain an asymmetric relation. Rigid dependence itself is reflexive.

- [Every ordered pair of acts can be tested by assigning them to two candidates, so all pullbacks reflect asymmetry.](../PhilLibTest/NamesEarly.lean#L184)

<a id="name-Atomic"></a>

### `Atomic`

- [`Credence.Atomic`](../PhilLib/Epistemology/Credence.lean#L189) · Representation by the subject's own atomic prices.
- [`Mereology.Atomic`](../PhilLib/Metaphysics/Atomism.lean#L25) · Each object has at least one atomic part.

**distinct**  Credence requires normalization and reconstruction of every event quote by summing singleton weights over the listed states. Mereology asks for an indivisible part below every object.

Mass reconstruction needs a state space and quotes. Parthood needs an atom criterion and permits atoms with no numerical weight or measure.

<a id="name-Attribution"></a>

### `Attribution`

- [`Agency.Attribution`](../PhilLib/Ethics/Alternatives.lean#L97) · A rule assigning responsibility to an agent in a situation.
- [`ChineseRoom.Attribution`](../PhilLib/Mind/ChineseRoom.lean#L130) · A proposed attribution can depend on the instructions, the location of the records and which candidate is under consideration.

**distinct**  Agency assigns responsibility verdicts to situations containing a decision and controller. Chinese Room assigns understanding relative to a program, storage arrangement and candidate bearer.

Preserve the controller in an agency policy and the operator versus system distinction in an understanding policy. A shared truth value supplies no translation between the bearers.

<a id="name-Avoidable"></a>

### `Avoidable`

- [`Causation.Avoidable`](../PhilLib/Metaphysics/Causation.lean#L41) · The outcome fails at some joint setting of the inputs.
- [`Language.SecondaryImplicature.Avoidable`](../PhilLib/Language/SecondaryImplicature.lean#L36) · Every other competitor must be falsifiable while the assertion is true and the candidate false. The witnesses may differ by competitor.

**distinct**  Causation allows one joint input setting that prevents the outcome. Secondary implicature requires a candidate in the alternative set and a joint falsifier of it and each rival compatible with the assertion.

In the implicature test let the witness depend on the rival. Requiring one world for all rivals strengthens the test. An intervention that prevents an outcome has no such family of alternatives.

<a id="name-Background"></a>

### `Background`

- [`Armchair.Background`](../PhilLib/Epistemology/Armchair.lean#L29) · Both claims are actually true and all available propositions are true.
- [`Persistence.Background`](../PhilLib/Metaphysics/Persistence.lean#L28) · The subject exists at two different times. Every part has a nonempty lifespan contained in its whole's lifespan.
- [`Science.Graph.Background`](../PhilLib/Science/Graphs.lean#L22) · A direct edge from the background U to outcome Y.

**distinct**  Armchair assumes actual truth of a thought and its environment claim plus factivity of available claims. Persistence constrains parthood, presence, temporal inclusion and persistence of the subject. Graph detects variation in response as background varies at fixed input.

Use the first two as packages of premises in their own models. The graph predicate needs two background assignments witnessing a difference, even if the input stays unchanged.

<a id="name-Basic"></a>

### `Basic`

- [`CK.Basic`](../PhilLib/Logic/ConditionalCalculus.lean#L52) · CK without additional axioms.
- [`Civic.Basic`](../PhilLib/Politics/Liberties.lean#L72) · A single required liberty for both citizens.

**distinct**  CK means derivability with no extra axiom schema. Civic requires the sole modeled liberty for both citizens, independently of the social ranking.

Remove only extra axioms when selecting base CK. For the polity test check the liberty assignment, with no assumption about whose preferences prevail.

<a id="name-Beats"></a>

### `Beats`

- [`Design.Beats`](../PhilLib/Religion/Design.lean#L25) · Likelihood advantage of the first hypothesis over the second.
- [`Fairness.Beats`](../PhilLib/Politics/Distribution.lean#L23) · A priority ordering, with the floor consulted only after prior tests pass.

**distinct**  Design compares pattern frequencies in two nonempty blocks by cross multiplication. Fairness gives liberty and opportunity priority over the welfare floor.

Likelihood comparisons require positive block totals. For fairness consult the minimum only after both schemes meet both prior demands, and preserve the possibility of incomparable failures.

<a id="name-Believes"></a>

### `Believes`

- [`Language.Implicature.Believes`](../PhilLib/Language/Implicature.lean#L45) · All live possibilities support the proposition.
- [`Science.Adequacy.Believes`](../PhilLib/Science/Adequacy.lean#L108) · The strength of belief required for acceptance is tested by a set of epistemic alternatives, one of which may be the actual assignment.
- [`Tracking.Believes`](../PhilLib/Epistemology/Tracking.lean#L23) · Belief is truth at the world presented by the observation method.

**conditional**  A speaker quantifies over an inhabited view. Science quantifies over possible assignments, allowing an empty set. Tracking evaluates the claim at one presented world.

On all propositions, an assignment set has a speaker representation exactly when inhabited. To match tracking after projection, every live assignment must project to the presented world. Neither comparison requires factivity.

- [Joint agreement needs a live assignment and agreement of every projected description with the observation.](../PhilLibTest/NamesEarly.lean#L46)

<a id="name-Best"></a>

### `Best`

- [`Abduction.Best`](../PhilLib/Science/Abduction.lean#L28) · Ties are allowed for the highest-ranked candidates.
- [`Consequences.Best`](../PhilLib/Ethics/Consequences.lean#L13) · Every act in the domain is feasible. Ties at the maximum are permitted.
- [`Deontic.Best`](../PhilLib/Ethics/Reparation.lean#L10) · The global optima at the current index.
- [`Laws.Best`](../PhilLib/Metaphysics/Laws.lean#L36) · This system ranks at least as high as every competitor.

**mixed**  Consequences maximizes a score over the entire menu. Abduction maximizes merit only over live hypotheses. Deontic picks minimum rank from the current world. Laws requires comparison at least as good as every system, with attainment stipulated.

Restrict the score domain to live hypotheses to recover abductive optimality. Reverse the numerical order for ranks. Require an order representation before replacing the law ranking by scores. Optimality alone permits ties.

- [A high score of an unconsidered explanation must not enter the comparison.](../PhilLibTest/NamesEarly.lean#L63)

<a id="name-Both"></a>

### `Both`

- [`Language.Projection.Both`](../PhilLib/Language/Projection.lean#L52) · Global definedness of both inputs.
- [`SocialChoice.Sen.RightsScope.Both`](../PhilLib/Ethics/RightsScope.lean#L24) · Both agents strictly prefer x to y.

**distinct**  Projection requires definedness of each partial truth input. RightsScope requires both voters to rank a specified candidate above another.

For projection test each input even when the other settles the compound. For rights preserve the direction of both individual comparisons. Their conjunction records unanimity on that pair.

<a id="name-Can"></a>

### `Can`

- [`Deontic.Can`](../PhilLib/Ethics/Dilemmas.lean#L74) · Each duty can be fulfilled by at least one action.
- [`Prevention.Can`](../PhilLib/Religion/Prevention.lean#L25) · Some plan can prevent this evil.

**conditional**  Deontic feasibility requires a witness for every obligatory action predicate. Prevention asks whether some action is available to prevent one specified evil.

If the code consists exactly of the menu rows for selected evils, feasibility is equivalent to a prevention option for every selected evil. Cost, harm and occurrence are independent of that existence test.

- [Feasibility allows different preventive actions for different evils.](../PhilLibTest/NamesEarly.lean#L70)

<a id="name-Candidate"></a>

### `Candidate`

- [`FalseLemmas.Job.Candidate`](../PhilLib/Epistemology/FalseLemmas.lean#L51) · Exactly one of Smith and Jones gets the job.
- [`SocialChoice.Condorcet.Candidate`](../PhilLib/Ethics/SocialChoice.lean#L109) · The three alternatives of the voting example.

**distinct**  The job example ranges over Smith and Jones, one of whom gets the job. Condorcet uses three alternatives in electoral comparisons.

Embedding the two applicants into an election leaves a third alternative and requires a profile. Hiring outcomes and coin counts supply no ballots.

<a id="name-Case"></a>

### `Case`

- [`Armchair.Case`](../PhilLib/Epistemology/Armchair.lean#L22) · One actual case, a thought attribution, an environmental condition and the propositions available to the subject from the armchair.
- [`CauseMembership.Case`](../PhilLib/Metaphysics/CauseMembership.lean#L16) · The inputs are independently manipulable. The proposed cause is X = true.
- [`Constitution.Case`](../PhilLib/Metaphysics/Constitution.lean#L21) · A designated pair, a constitution claim, pointwise profiles and designated crushing scenarios.
- [`Counterfactual.Case`](../PhilLib/Logic/Conditionals.lean#L17) · An evaluation point and the two clauses of a conditional.
- [`DoubleEffect.Case`](../PhilLib/Ethics/DoubleEffect.lean#L12) · A good aim and a distinct foreseen harm of the same act.
- [`PersonalIdentity.Split.Case`](../PhilLib/Metaphysics/PersonalIdentity.lean#L151) · The relation and person labels are free to vary, with dates fixed.

**distinct**  Armchair records actual thought, environment and available claims. CauseMembership records inputs and a response. Constitution tracks clay, statue and stages. Counterfactual supplies a point and two intensions. DoubleEffect adds a plan, good, harm and moral conditions. Split fixes dates and varies forward connections and person labels.

Specify the question before projecting a case. For example, extracting a counterfactual from a causal response requires choosing which inputs the antecedent changes and how worlds are ranked. It preserves no plan, constitution or identity constraints by default.

<a id="name-Causal"></a>

### `Causal`

- [`ConditionalChoice.Causal`](../PhilLib/Decision/ConditionalChoice.lean#L82) · Strict comparison under a specified mechanism.
- [`MathAccess.Causal`](../PhilLib/PhilosophyOfMathematics/Access.lean#L41) · Knowledge of an object requires causal contact with that object.
- [`Reasons.Causal`](../PhilLib/Action/Reasons.lean#L28) · A consideration taken as favoring the act and causally effective.

**distinct**  ConditionalChoice ranks acts by totals under a mechanism. MathAccess demands contact for each object known. Reasons requires a particular reason to be both taken and causally operative.

Retain the act comparison and mechanism, the universal knowledge constraint, or the local relation to an action respectively. Causing an action alone does not establish guidance.

<a id="name-Center"></a>

### `Center`

- [`Counterfactual.Center`](../PhilLib/Logic/Conditionals.lean#L36) · Each world is uniquely closest to itself.
- [`SleepingBeauty.Center`](../PhilLib/Decision/SleepingBeauty.lean#L27) · The three brief awakenings compatible with Beauty's initial evidence.

**distinct**  Counterfactual centering ranks each world strictly closer to itself than any other world. Sleeping Beauty enumerates three awakening locations in two toss outcomes.

To use awakenings as worlds, specify a ranking and prove the strict inequalities. Forgetting the day identifies two Tails locations, which matters for comparisons between them.

<a id="name-Certain"></a>

### `Certain`

- [`Credence.Certain`](../PhilLib/Epistemology/Conditionalization.lean#L23) · The posterior assigns probability one to the evidence.
- [`Language.Uptake.Certain`](../PhilLib/Language/Uptake.lean#L32) · A hearer who is sure of the wrong interpretation can still be mistaken.

**distinct**  Credence assigns the evidence a quote equal to the scale. Uptake leaves a single live interpretation, which can be the wrong move.

A full-price event can contain many possibilities. To obtain recognition from unique uptake, also require the intended move to remain live.

<a id="name-Chain"></a>

### `Chain`

- [`Regress.Chain`](../PhilLib/Epistemology/Regress.lean#L26) · An endless sequence of responses to challenges.
- [`Title.Chain`](../PhilLib/Politics/Entitlement.lean#L35) · The unbroken chain of local permissions and rightful grantors.

**distinct**  Regress tests an infinite sequence of claims linked by reasons. Title checks a finite list of licensed transfers starting at a given grantor.

A finite prefix supplies no guarantee of endless continuation. Transfer validity needs grantor succession and licenses, while freshness of reasons is a separate constraint.

<a id="name-Choice"></a>

### `Choice`

- [`Language.Implicature.Choice`](../PhilLib/Language/Implicature.lean#L23) · The move passes the stipulated test and no relevant strictly stronger alternative passes it. Equal and incomparable alternatives are ignored.
- [`SocialChoice.Choice`](../PhilLib/Social/Strategy.lean#L18) · Resoluteness and an unrestricted domain are part of the type.

**distinct**  Implicature permits a proposition only if it passes a given test and every relevant strictly stronger rival fails. Social choice maps every admissible voter profile to a single outcome.

A filter on utterances can leave multiple incomparable permitted alternatives or none. A resolute choice function needs a winner on every profile.

<a id="name-Closed"></a>

### `Closed`

- [`Agreement.Closed`](../PhilLib/Epistemology/Agreement.lean#L98) · A union of whole information cells.
- [`Art.Closed`](../PhilLib/Aesthetics/Art.lean#L41) · Close an initial class of works under the intentional relation.
- [`Epistemology.Closed`](../PhilLib/Epistemology/Closure.lean#L23) · The propositions admitted by the analysis are closed under modus ponens.
- [`Exclusion.Closed`](../PhilLib/Mind/Exclusion.lean#L23) · A physical sufficient cause for the effect.
- [`Language.MaterialInference.Closed`](../PhilLib/Language/MaterialInference.lean#L36) · A body of commitments contains everything licensed by its members.
- [`Nominalism.Closed`](../PhilLib/Metaphysics/Nominalism.lean#L39) · Every individual resembling all members already belongs to the collection.
- [`RestrictedFitch.Closed`](../PhilLib/Logic/RestrictedFitch.lean#L25) · Closure under the Moore construction used by the Fitch argument.
- [`Science.StructureFit.Closed`](../PhilLib/Science/StructuralAdequacy.lean#L44) · The theory already includes every admissible relabeling of each model.

**mixed**  Agreement propagates membership within information cells. Art includes seeds and follows intentions. Epistemology closes acceptance under modus ponens. Material inference includes every licensed conclusion. Restricted Fitch forms Moore propositions. Nominalism admits anyone resembling all members. StructureFit preserves models under renaming. Exclusion requires a physical sufficient cause.

Specify carrier, generating operations and required seeds for each closure. A material practice must license the corresponding rule before its closed sets inherit it. Exclusion instead requires an existence witness and supplies no closure operation.

- [Closure under a practice yields detachment if that practice licenses the step on the two premises.](../PhilLibTest/NamesEarly.lean#L80)

<a id="name-Code"></a>

### `Code`

- [`Consequences.Code`](../PhilLib/Ethics/Consequences.lean#L54) · A rule recommends one act in each of two contexts.
- [`Deontic.Code`](../PhilLib/Ethics/Dilemmas.lean#L70) · A predicate selecting obligatory properties of actions.
- [`Positions.Code`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L128) · Distinct tags for different set-theoretic implementations of the same numeral.

**distinct**  Consequences pairs two context-specific recommendations. Deontic selects obligatory action predicates. Positions pairs an implementation tag with a natural number.

Encoding a recommendation as a duty needs a context and a compliance predicate. Erasing an implementation tag preserves a numeral position but can erase literal identity.

<a id="name-Coherent"></a>

### `Coherent`

- [`Credence.Coherent`](../PhilLib/Epistemology/Credence.lean#L50) · Normalization and finite additivity on the Boolean algebra of all events.
- [`Language.Transmission.Coherent`](../PhilLib/Language/Transmission.lean#L31) · All chains ending at the same use lead back to the same object.
- [`PersonalIdentity.FissionScope.Coherent`](../PhilLib/Metaphysics/FissionScope.lean#L27) · One stage per date is allowed in each component of the undirected graph.
- [`SocialChoice.Sen.RightsScope.Coherent`](../PhilLib/Ethics/RightsScope.lean#L163) · No two admitted profiles with identical votes on a versus b force opposite social comparisons of that pair through the two protected pairs.

**distinct**  Credence tests normalization and finite additivity. Transmission requires a unique referent whenever origins exist. FissionScope forbids different simultaneous stages in a connected component. RightsScope rules out opposite forced rankings of the free pair at identical votes on it.

Preserve each test's scope. Transmission permits unrooted uses, fission tests dates within components, and rights compares profiles across the admitted domain. None supplies a measure for the credence test.

<a id="name-Common"></a>

### `Common`

- [`Agreement.Common`](../PhilLib/Epistemology/Agreement.lean#L158) · A common-knowledge witness contains the actual state, is closed under either agent's alternatives and entails the proposition throughout.
- [`Civic.Common`](../PhilLib/Politics/Liberties.lean#L42) · The same ground supports endorsement by all citizens.
- [`Nominalism.Common`](../PhilLib/Metaphysics/Nominalism.lean#L32) · Some predicate applies throughout the collection, perhaps also beyond it.

**mixed**  Agreement needs an event containing the current point, closed under both partitions and implying the proposition. Civic needs one ground supported by all citizens. Nominalism needs one predicate applying to every member of a collection.

Civic and nominalist witnesses match by restricting the individuals to the collection and reading application as support. An exact predicate extension is unnecessary. The epistemic event additionally needs information-cell closure.

- [A shared predicate serves as a common ground on the subtype even if it applies to outsiders.](../PhilLibTest/NamesEarly.lean#L93)

<a id="name-Complete"></a>

### `Complete`

- [`Language.InferentialRole.Complete`](../PhilLib/Language/InferentialRole.lean#L53) · The practice licenses every step that preserves truth.
- [`Mary.Complete`](../PhilLib/Mind/Mary.lean#L48) · Before release Mary knows every physical fact already in the inventory.
- [`Preferences.Complete`](../PhilLib/Social/Preferences.lean#L27) · Comparability includes the diagonal. No transitivity is built in.
- [`Semantics.Complete`](../PhilLib/Foundations/Semantics.lean#L45) · Semantic consequence in this class implies derivability from the given premises.
- [`Substance.Complete`](../PhilLib/Metaphysics/Substance.lean#L46) · No missed link between two manifestations of the same bearer under the same kind.

**mixed**  Semantic completeness covers consequence from every premise set. Inferential role covers truth-preserving unary steps. Preferences compares every pair. Mary knows all prior physical facts before release. Substance connects same-kind stages with the same bearer by the kind-relative criterion.

General completeness gives unary completeness when singleton derivations realize the practice and valuations give satisfaction. The converse needs control of joint premises. Pairwise comparability, prior knowledge and bearer criteria each require their own domain.

- [Completeness on arbitrary premise sets transfers to the singleton fragment.](../PhilLibTest/NamesEarly.lean#L100)

<a id="name-Conditional"></a>

### `Conditional`

- [`ConditionalChoice.Conditional`](../PhilLib/Decision/ConditionalChoice.lean#L24) · Compare conditional means by cross multiplication.
- [`Essence.Conditional`](../PhilLib/Metaphysics/Essence.lean#L30) · The property is necessary conditional on the subject's existence.
- [`InferenceReliability.Conditional`](../PhilLib/Epistemology/InferentialReliability.lean#L36) · Assess outputs only when the input beliefs are true.

**distinct**  ConditionalChoice compares evidential means for two supported act rows. Essence requires a property at each world where the object exists. InferenceReliability tests the success threshold only on trials with true inputs.

Keep the positive row masses and the nonempty true-input sample in their respective calculations. The essentialist condition can hold vacuously for an object present nowhere.

<a id="name-Connected"></a>

### `Connected`

- [`CausalKnowledge.Connected`](../PhilLib/Epistemology/CausalKnowledge.lean#L44) · Either the fact leads to belief or some event leads to both.
- [`Worlds.Connected`](../PhilLib/Metaphysics/Worlds.lean#L27) · Inhabitants sharing a world are spatiotemporally related.

**distinct**  Causal knowledge allows a directed route from fact to belief or a common source with routes to both. Worlds requires a spatiotemporal tie for every pair of inhabitants of each world.

Distinguish direct ties from finite nonempty paths and shared origins. The atlas condition applies even to self-pairs and quantifies over all worlds.

<a id="name-Consequence"></a>

### `Consequence`

- [`ManyValued.Consequence`](../PhilLib/Logic/ManyValued.lean#L98) · Every admissible valuation supporting all premises also supports the conclusion.
- [`Semantics.Consequence`](../PhilLib/Foundations/Semantics.lean#L33) · All models satisfying the premises satisfy the conclusion.

**exact**  Many-valued validity preserves positive support under admissible assignments for a list of premises. The general interface quantifies over models of a theory relative to a satisfaction relation.

Use ManyValued.supports with the chosen logic and Sequent.context for membership. This preserves and reflects sequent validity independently of list order or repetition. It does not represent every arbitrary theory by a list.

- [Preserving premise membership transports validity through reordering or duplication.](../PhilLibTest/NamesEarly.lean#L107)

<a id="name-Consistent"></a>

### `Consistent`

- [`Coherence.Consistent`](../PhilLib/Epistemology/Coherence.lean#L25) · There is a possible world verifying the entire family.
- [`FormalGame.Consistent`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L18) · Consistency relative to a designated absurdity token.

**conditional**  Coherence requires a world jointly verifying an indexed family. FormalGame asks whether a designated absurdity is underivable in a calculus.

Take the range of the family as premises, evaluation at worlds as satisfaction and an everywhere-false absurdity. Soundness at absurdity gives the model-to-consistency implication. Refutation completeness supplies the reverse.

- [Soundness and completeness at absurdity suffice even for empty or repetitious belief families.](../PhilLibTest/NamesEarly.lean#L116)

<a id="name-Decisive"></a>

### `Decisive`

- [`BeliefRevision.Decisive`](../PhilLib/Epistemology/BeliefRevision.lean#L185) · Each revised state entails each proposition or its negation, possibly both if empty.
- [`SocialChoice.Decisive`](../PhilLib/Social/Arrow.lean#L107) · A coalition wins every distinct pair against unanimous opposition.
- [`SocialChoice.Sen.Decisive`](../PhilLib/Ethics/LiberalParadox.lean#L24) · The holder of a right is decisive in either direction on this pair.

**mixed**  Revision settles each proposition or its complement on every output, even an empty one. Arrow tests a coalition against opposed outsiders on every distinct pair. Sen transfers one individual's strict comparisons to a social relation for one pair in both directions.

Specify profile coverage, coalition and the opposition condition before comparing the two voting tests. Revision instead needs a separate nonemptiness condition to exclude vacuous settlement.

- [With exactly two voters, unanimity covers the cases omitted by Arrow's test of a singleton against opposition.](../PhilLibTest/NamesEarly.lean#L194)

<a id="name-Derives"></a>

### `Derives`

- [`CK.Derives`](../PhilLib/Logic/ConditionalCalculus.lean#L42) · CK with optional global axioms. Supply the reverse direction of RCEA by interchanging the two input proofs.
- [`Explanation.Derives`](../PhilLib/Science/Explanation.lean#L27) · Every valuation satisfying both premises satisfies the explanandum.
- [`Tense.Derives`](../PhilLib/Logic/Tense.lean#L90) · Kt with the two interaction schemata and necessitation in either direction.

**mixed**  CK generates conditional proofs relative to extra axioms, with antecedent replacement and lifting. Tense generates proofs with past and future rules. Explanation checks truth of the result wherever law and initial conditions hold.

Interpret the explanatory claim as semantic consequence of those two conditions. A transfer to either proof system would require a formula translation, semantics and a proof of the relevant soundness or completeness direction.

- [Either calculus can certify the semantic explanatory step under matching interpretations and globally valid extra CK axioms.](../PhilLibTest/NamesEarly.lean#L218)
- [A valid argument on one interpretation can fail as a schematic inference in both calculi, even with true premises.](../PhilLibTest/NamesEarly.lean#L230)

<a id="name-Direct"></a>

### `Direct`

- [`DoubleEffect.Direct`](../PhilLib/Ethics/DoubleEffect.lean#L27) · The harm does not causally mediate production of the good.
- [`Language.Character.Direct`](../PhilLib/Language/Character.lean#L31) · The contextual contribution of a directly referring term is the object itself.
- [`Nicod.Direct`](../PhilLib/Science/NicodDirect.lean#L17) · A directly positive instance supplies both attributes in this presentation.
- [`Science.Graph.Direct`](../PhilLib/Science/Graphs.lean#L18) · A direct edge from treatment X to outcome Y.

**distinct**  Double effect excludes mediation of good by harm. Character requires an object contribution in each context. Nicod requires both attributes of an instance. Graph detects treatment variation that changes response at fixed background.

Test the causal pathway, mode of presentation, chosen law presentation or response contrast respectively. A change under intervention by itself says nothing about whether harm mediates a good.

<a id="name-Disjunctive"></a>

### `Disjunctive`

- [`Defeasible.Disjunctive`](../PhilLib/Logic/Disjunctive.lean#L17) · A conclusion from a disjunction follows from at least one disjunct. The converse is a different rule.
- [`MindBody.Disjunctive`](../PhilLib/Mind/RealizationLaws.lean#L37) · The physical vocabulary contains a representative for each inhabited union of physical properties. The union need not be finitely definable.

**distinct**  Defeasible acceptance of a conclusion on disjunctive input must yield acceptance on at least one disjunct. MindBody requires a physical kind realizing the union of every nonempty family of physical kinds.

The former compares three revision rows for one conclusion. The latter needs a kind in the inventory with the right extension, even for a family larger than a binary disjunction.

<a id="name-Eligible"></a>

### `Eligible`

- [`Fairness.Eligible`](../PhilLib/Politics/Distribution.lean#L20) · Both prior requirements hold.
- [`Language.SpeechActs.Eligible`](../PhilLib/Language/SpeechActs.lean#L43) · Promises concern future speaker actions, directives future hearer actions.

**distinct**  Fairness requires both liberty and opportunity. Speech acts allow any assertion content here, require speaker action for a promise and hearer action for a request or command.

Apply the fairness gates before welfare comparisons. Retain force and agent in the speech test, with preparedness and authority evaluated separately.

<a id="name-Empirical"></a>

### `Empirical`

- [`Armchair.Empirical`](../PhilLib/Epistemology/Armchair.lean#L39) · Establishing the environmental condition requires going beyond the armchair.
- [`Science.StructureFit.Empirical`](../PhilLib/Science/StructuralAdequacy.lean#L41) · Agreement up to isomorphism on the observable domain only.

**distinct**  Armchair denies availability of one environmental proposition from the armchair. Structural adequacy asks for agreement on observable answers up to an admissible renaming.

Lack of armchair access gives no model of a scientific theory. Structural fit requires one model and one permutation preserving the observable domain for all tested answers.

<a id="name-Episode"></a>

### `Episode`

- [`Exclusion.Episode`](../PhilLib/Mind/Exclusion.lean#L17) · Classifications of sufficient causes of one physical effect. A cause can fall under more than one classification.
- [`FalseLemmas.Episode`](../PhilLib/Epistemology/FalseLemmas.lean#L17) · A token belief with its own domain, evidence model and supported inferential premises.
- [`Mary.Episode`](../PhilLib/Mind/Mary.lean#L32) · The prior predicate marks facts already obtaining. In the tomato model these concern other people. The domain can also include new events. Physical classification is a separate input.
- [`MethodTracking.Episode`](../PhilLib/Epistemology/MethodTracking.lean#L18) · The actual method is used here and at some specified alternatives.
- [`Reasons.Episode`](../PhilLib/Action/Reasons.lean#L13) · Each consideration concerns the same proposed act. A reason can causally affect behavior without guiding the agent's performance.

**distinct**  Exclusion classifies sufficient, mental and physical causes. FalseLemmas records a target and supported premises in a belief model. Mary tracks knowledge before and after exposure. MethodTracking marks use of a method including actuality. Reasons separates obtaining, favoring, uptake, causation and guidance.

Carry any built-in proofs along a projection. Used premises have belief and normality support, actual method use is required, and guidance entails causation. Neither Mary's prior knowledge nor a physical sufficient cause follows just from the record type.

<a id="name-Event"></a>

### `Event`

- [`CausalKnowledge.Event`](../PhilLib/Epistemology/CausalKnowledge.lean#L113) · Three event labels used in two different histories.
- [`Credence.Event`](../PhilLib/Epistemology/Credence.lean#L18) · A decidable event on the space of possibilities.
- [`Initiation.Event`](../PhilLib/Action/Initiation.lean#L24) · A prior event directly contributes to the target.

**distinct**  CausalKnowledge enumerates three nodes in a causal example. Credence represents an event as a Boolean membership test on states. Initiation asserts that an event directly produces the target.

A probability for a causal node needs a set of states in which it occurs. A claim of event production needs a specific process and incoming link from the event sort.

<a id="name-ExcludedMiddle"></a>

### `ExcludedMiddle`

- [`ManyValued.ExcludedMiddle`](../PhilLib/Logic/ManyValued.lean#L151) · Every instance of excluded middle over the two-atom vocabulary is valid.
- [`Time.ExcludedMiddle`](../PhilLib/Logic/Time.lean#L177) · Along each given history, an event either eventually occurs or does not.

**distinct**  ManyValued asks for positive support of every object-language disjunction of a formula with its negation over two atoms. Time uses classical disjunction about occurrence along an individual history.

An admissible gap refutes the object schema. The history test uses metatheoretic negation and holds even on a fork with an unsettled future. Keep both separate from future excluded middle.

- [Excluded middle holds per history on a fork with an open future, while an object-language gap defeats it in K3.](../PhilLibTest/NamesEarly.lean#L133)

<a id="name-Exclusive"></a>

### `Exclusive`

- [`Exclusion.Exclusive`](../PhilLib/Mind/Exclusion.lean#L33) · No two distinct sufficient causes are allowed at this grain.
- [`Initiation.Exclusive`](../PhilLib/Action/Initiation.lean#L31) · At most one direct cause of the target across both sorts.

**conditional**  Exclusion permits at most one sufficient cause. Initiation permits at most one direct producer across the tagged agent and event sorts. Neither test asserts existence.

Use the same tagged carrier and establish that sufficient causes are exactly direct producers of the chosen target. If production can be merely contributory, the identification requires an extra causal premise.

- [Matching sufficient causes to direct producers requires an explicit premise on the joint carrier.](../PhilLibTest/NamesEarly.lean#L140)

<a id="name-Explosive"></a>

### `Explosive`

- [`FormalGame.Explosive`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L24) · A production of absurdity licenses every token.
- [`ManyValued.Explosive`](../PhilLib/Logic/ManyValued.lean#L149) · Every contradiction over the two-atom vocabulary entails every conclusion.

**conditional**  FormalGame propagates derivability of one distinguished token to every conclusion in any context. ManyValued requires every contradiction of the form A and its negation to entail every formula over the two atoms.

Instantiate derivability by positive-support consequence on admissible valuations. Require formal explosion separately for every such conjunction as absurdity. A single arbitrary token or a different calculus need not test the same principle.

- [Quantifying over contradiction tokens recovers the general schema via semantic consequence.](../PhilLibTest/NamesEarly.lean#L148)

<a id="name-Extends"></a>

### `Extends`

- [`Language.ProjectionOrders.Extends`](../PhilLib/Language/ProjectionOrders.lean#L23) · Preservation of positive and negative support.
- [`Nicod.Extends`](../PhilLib/Science/NicodDirect.lean#L24) · Every judgment licensed by the first rule is licensed by the second.
- [`Semantics.Extends`](../PhilLib/Foundations/Semantics.lean#L49) · Every derivation available in the first calculus is available in the second.

**mixed**  ProjectionOrders preserves positive and negative support separately for one partial truth. Nicod includes one support rule in another for every hypothesis and instance. Semantics includes every derivable conclusion at each premise set.

Reuse pointwise inclusion only with coordinates fixed. For partial truths use both signs, for confirmation retain the hypothesis presentation, and for calculi use the same sentences and contexts.

- [Inclusion of support judgments is exactly extension of the tagged calculus, recovered from singleton observations.](../PhilLibTest/NamesEarly.lean#L259)

<a id="name-Failed"></a>

### `Failed`

- [`Falsification.Failed`](../PhilLib/Science/Falsification.lean#L25) · The prediction fails at the designated world.
- [`FolkTheory.Failed`](../PhilLib/Mind/Elimination.lean#L36) · A strong eliminative diagnosis of a failed descriptive theory.

**distinct**  Falsification checks a false prediction at the actual world given a derivation with auxiliaries. FolkTheory denies the existence of any simultaneous realization of the theoretical roles.

Check the auxiliary assumptions before inferring that the tested theory is false. Failure of a particular assignment cannot by itself establish that every possible role assignment fails.

<a id="name-Family"></a>

### `Family`

- [`Exclusion.Family`](../PhilLib/Mind/Exclusion.lean#L72) · One physical sufficient cause is selected in each case.
- [`Identity.Family`](../PhilLib/Metaphysics/Identity.lean#L21) · A criterion determining which unary predicates are admissible.
- [`Witnesses.Family`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L17) · A family of formulas indexed by potential witnesses.

**distinct**  Exclusion indexes causal episodes together with a selected physical sufficient cause in each. Identity picks admissible unary predicates. Witnesses assigns an intuitionistic formula to each possible witness.

A choice of causes includes existence proofs. Comparing witness formulas to admissible predicates would require a valuation and evaluation world before testing membership in the identity family.

<a id="name-Fits"></a>

### `Fits`

- [`Language.TruthConditions.Fits`](../PhilLib/Language/TruthConditions.lean#L81) · A lexicon matches the observed sentences in every sampled circumstance.
- [`PersonalIdentity.FissionScope.Fits`](../PhilLib/Metaphysics/FissionScope.lean#L36) · The relation is sufficient for identity in some single-stage assignment. A set of stages provides a large enough space of labels on every carrier.
- [`Science.Adequacy.Fits`](../PhilLib/Science/Adequacy.lean#L27) · At least one model gives all answers correctly on a specified domain.

**mixed**  TruthConditions matches a fixed lexicon to every answer in sampled circumstances. Scientific fit seeks a permitted assignment agreeing with actual answers on a chosen domain. FissionScope seeks person labels preserving connections with at most one stage per date per person.

For linguistic fit, treat each sampled world's entire answer function as one answer and allow only the assignment induced by the lexicon. For fission, retain the date constraint and preservation of links, with no converse demanded.

- [A fixed lexicon selects a single assignment of answer functions, constrained only at sampled circumstances.](../PhilLibTest/NamesEarly.lean#L164)

<a id="name-Fixed"></a>

### `Fixed`

- [`Language.PartialDesignation.Fixed`](../PhilLib/Language/PartialDesignation.lean#L32) · Predication of a fixed object, still restricted to circumstances where the term designates.
- [`Population.Fixed`](../PhilLib/Ethics/Population.lean#L26) · Ordered comparisons between populations of equal size.

**distinct**  Partial designation tests a predicate of one object at accessible circumstances with a denoting term. Population comparisons restrict pairs to equal head counts.

Keep the object and the designation guard separate from the equality of population sizes used to type a population comparison.

<a id="name-Formula"></a>

### `Formula`

- [`CK.Formula`](../PhilLib/Logic/ConditionalCalculus.lean#L16) · Separate material implication from the conditional under study.
- [`FO.Formula`](../PhilLib/Logic/FirstOrder.lean#L27) · A binder adds a new variable at none and embeds the old ones via some.
- [`IPC.Formula`](../PhilLib/Logic/Intuitionistic.lean#L25) · The propositional language with primitive disjunction and falsity.
- [`LTL.Formula`](../PhilLib/Logic/LinearTime.lean#L49) · A vocabulary for finite-trace LTL as well as the standard infinite reading.
- [`Language.Monadic.Formula`](../PhilLib/Language/DescriptionSyntax.lean#L17) · Formulas with unary predicates P, equality and free variables V.
- [`Language.Projection.Formula`](../PhilLib/Language/ProjectionSyntax.lean#L17) · One syntactic category with atomic triggers, negation and ordered conjunction.
- [`ManyValued.Formula`](../PhilLib/Logic/ManyValued.lean#L42) · Expressions built from atoms, negation, conjunction and disjunction.
- [`Modal.Formula`](../PhilLib/Logic/ProofSystem.lean#L14) · Modal formulas generated by atoms, falsity, implication and necessity.
- [`Relevance.Formula`](../PhilLib/Logic/Relevance.lean#L25) · The conditional can be nested on either side of another conditional.
- [`Tense.Formula`](../PhilLib/Logic/Tense.lean#L56) · A two-modal propositional language.

**mixed**  FO and Monadic bind variables with Option, but FO has terms and varying arities. CK distinguishes would from implication, IPC has primitive disjunction, Modal has one box and Tense has directional boxes. LTL uses next and until. Projection orders conjunction, ManyValued evaluates support and Relevance includes nested conditionals.

Specify a fragment, interpretation of atoms or predicate symbols, and evaluation points. Check preservation under binders, trace boundaries, support values and context updates wherever they occur before transferring validity.

- [Interpreting unary symbols by their first-order counterparts preserves truth through arbitrary binders.](../PhilLibTest/NamesMiddle.lean#L292)

<a id="name-Forward"></a>

### `Forward`

- [`Language.Projection.Forward`](../PhilLib/Language/Projection.lean#L55) · Definedness of the conditionalized reading in surface order.
- [`PersonalIdentity.Forward`](../PhilLib/Metaphysics/PersonalIdentity.lean#L24) · Every psychological link goes forward in time.

**distinct**  Projection tests definedness in the surface order of a conditionalized reading. Personal identity requires a strict increase of dates along every psychological link.

Only the second condition supplies a time ranking. Reordering clauses requires a separate definedness calculation.

<a id="name-Founded"></a>

### `Founded`

- [`Cosmological.Founded`](../PhilLib/Religion/Cosmological.lean#L33) · Explanatory chains are well founded.
- [`Grounding.Founded`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L12) · Each fact is fundamental or has a fundamental ground.

**conditional**  Cosmological foundation is well-foundedness of explanation. Grounding asks that every fact be fundamental or directly grounded by a fundamental fact.

On the same transitive relation, well-founded induction gives the grounding condition. Direct access to a root can coexist with another infinite descending chain.

- [Transitivity turns a finite path from a fundamental fact into a direct edge.](../PhilLibTest/NamesMiddle.lean#L16)
- [The successor relation has a time ranking, but zero need not directly explain two.](../PhilLibTest/NamesMiddle.lean#L22)
- [Zero directly grounds every positive number alongside an endless descending path.](../PhilLibTest/NamesMiddle.lean#L37)

<a id="name-Fresh"></a>

### `Fresh`

- [`Regress.Fresh`](../PhilLib/Epistemology/Regress.lean#L29) · Each new response differs from every earlier response, including the initial claim.
- [`TemporalOntology.Fresh`](../PhilLib/Metaphysics/StageGrowth.lean#L17) · GB1. At each stage some entity has never existed before.
- [`Testimony.Fresh`](../PhilLib/Epistemology/Testimony.lean#L214) · Every recipient who takes up a report starts without justification.

**mixed**  Regress forbids repeats anywhere in one sequence. Stage growth requires some newly counted object at every time. Testimony excludes prior justification for every recipient of an uptake link.

Identify a sequence of chosen newcomers and show earlier stages precede later ones to infer nonrepetition. A hearer's prior epistemic status needs independent evidence.

- [Choosing one newcomer at each natural stage produces a sequence with no repeated response.](../PhilLibTest/NamesMiddle.lean#L308)

<a id="name-Gap"></a>

### `Gap`

- [`MoralClaims.Gap`](../PhilLib/Metaethics/Partial.lean#L25) · A missing truth value at the actual stance.
- [`Truth.Gap`](../PhilLib/Language/Truth.lean#L18) · Neither truth nor falsity receives support.

**conditional**  MoralClaims requires an apt item without an actual verdict. Truth tests absence of both positive and negative support for one value.

Encode support by the two possible Boolean verdicts, retain aptitude and quantify over items at the actual stance. This encoding leaves gluts outside its range.

- [Truth aptitude survives as a separate guard on the two support flags.](../PhilLibTest/NamesMiddle.lean#L66)

<a id="name-Generated"></a>

### `Generated`

- [`Positions.Generated`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L28) · The base generates every point under finite iteration.
- [`Testimony.Generated`](../PhilLib/Epistemology/Testimony.lean#L222) · A recipient gains justification from a source lacking justification.

**distinct**  Positions requires every point to be reachable by finitely iterating the successor from the base. Testimony witnesses new justification received from an unjustified source.

Iteration alone places no constraint on prior or current justification. Testimonial generation needs an uptake link and both epistemic statuses.

<a id="name-Global"></a>

### `Global`

- [`Inventory.Global`](../PhilLib/Metaphysics/Actualism.lean#L48) · Every index quantifies over all occurrences together.
- [`Supervenience.Global`](../PhilLib/Mind/Global.lean#L19) · Worlds with identical physical distributions at fixed labels agree mentally.

**distinct**  Inventory requires every quantifier range to include every possible occupant. Supervenience fixes labels and compares mental distributions across physically matching worlds.

Quantifier breadth says nothing about which physical and mental attributes coincide. A distribution comparison needs its own carriers and assignments.

<a id="name-History"></a>

### `History`

- [`CausalKnowledge.History`](../PhilLib/Epistemology/CausalKnowledge.lean#L62) · The graph describes putative causes and effects. Factive tests separately require occurrence of the fact and formation of the belief.
- [`Language.Transmission.History`](../PhilLib/Language/Transmission.lean#L17) · Proposed dubbings and directed borrowing links between individual uses.
- [`Substance.History`](../PhilLib/Metaphysics/Substance.lean#L21) · One record per bearer and date at most. Each sortal criterion relates only instances of that sortal and never joins different bearers.
- [`Title.History`](../PhilLib/Politics/Entitlement.lean#L24) · A putative owner, a certificate for acquisition and the later transactions.

**mixed**  CausalKnowledge records fact and belief events, status flags and several edge types. Transmission stores dubbings and borrowing. Substance tracks dated stages of bearers subject to sortal constraints. Title stores a claimant, acquisition status and a transfer log.

An edge projection must specify its direction and preserve the relevant sources. Recovering warranted reconstruction, sortal identity or valid entitlement requires the corresponding extra fields.

- [Borrowing only over eligible causal links recovers reachability from a single initial dubbing.](../PhilLibTest/NamesMiddle.lean#L320)

<a id="name-IIA"></a>

### `IIA`

- [`SocialChoice.IIA`](../PhilLib/Social/Arrow.lean#L92) · Only the voters' comparisons on the given pair can affect its social comparison.
- [`SocialChoice.Sen.RightsScope.IIA`](../PhilLib/Ethics/RightsScope.lean#L154) · Pairwise independence across profiles in D, on strict individual ballots.

**forward**  Arrow compares all strict ballot profiles. RightsScope compares admitted pairs of strict rankings for two agents on three candidates.

Encode the two orders as Boolean-indexed ballots and pull an Arrow rule back to the admitted domain. This leaves its behavior outside that domain untested.

- [Independence across all profiles survives restriction even if no output ranking is imposed.](../PhilLibTest/NamesMiddle.lean#L88)

<a id="name-Identifies"></a>

### `Identifies`

- [`Language.Transmission.Identifies`](../PhilLib/Language/Transmission.lean#L41) · An associated description must single out the assigned referent at every use.
- [`Science.Graph.Identifies`](../PhilLib/Science/Graphs.lean#L83) · The response depends on the background only through stratum Z. For a fixed assignment, can every response at x be recovered?

**distinct**  Transmission requires each description to pick out precisely the referent at a use. Graph identification asks whether equal observed responses force equal responses under a fixed intervention across possible response functions.

Unique denotation needs a description and an assignment. Identification requires a stratum map, a treatment assignment and an outcome space.

<a id="name-Inference"></a>

### `Inference`

- [`InferenceReliability.Inference`](../PhilLib/Epistemology/InferentialReliability.lean#L23) · A nonempty calibration sample with at least one all-true input row, plus the status of the target inference's input beliefs.
- [`Laws.Inference`](../PhilLib/Metaphysics/Laws.lean#L52) · An explicit bridge from necessitation to actual instances.

**distinct**  Inferential reliability records a trial list with some all-true inputs and the justification status of target inputs. Laws posits a bridge from governing to actual regularity.

Use the sample to assess a conditional frequency. Any claim that necessitation secures its instances requires a separate principle.

<a id="name-Inherits"></a>

### `Inherits`

- [`Language.Transmission.Inherits`](../PhilLib/Language/Transmission.lean#L38) · An assignment agrees with every origin of each use.
- [`Testimony.Inherits`](../PhilLib/Epistemology/Testimony.lean#L218) · Each new testimonial justification requires a justified source and includes all of the actual source grounds, while allowing additional hearer grounds.

**distinct**  Reference inheritance requires an assignment to agree with every origin. Testimonial inheritance requires a source ground and inclusion of all source grounds in newly acquired justification.

Trace origins for referential agreement. For testimonial uptake verify acquisition and inclusion of reasons, which permits additional recipient grounds.

<a id="name-Inquiry"></a>

### `Inquiry`

- [`Science.Adequacy.Inquiry`](../PhilLib/Science/Adequacy.lean#L17) · A domain of observable questions, a current sample and actual answers.
- [`Title.Inquiry`](../PhilLib/Politics/Rectification.lean#L20) · A disputed record and an independent eligibility test. A valid alternative must exist so that universal support cannot arise merely from lack of evidence.

**distinct**  Scientific adequacy distinguishes observed questions from observable ones with actual answers. Rectification requires a defective title history and an eligible valid alternative.

Observation coverage belongs to the question domain. Rectification needs an independent eligibility test and a witness of valid repair.

<a id="name-Internal"></a>

### `Internal`

- [`Language.Externalism.Internal`](../PhilLib/Language/Externalism.lean#L23) · Narrow psychological duplicates cannot differ in lexical meaning.
- [`Reliability.Internal`](../PhilLib/Epistemology/Reliability.lean#L80) · A verdict supervenes on the selected internal description.

**conditional**  Externalism asks whether a narrow state determines meaning. Reliability asks whether the selected internal description determines a propositional verdict.

Use a common description and take meanings to be propositions, or supply a verdict encoding reflecting equality of meanings on the observed range. Extension remains a separate field.

- [The verdict projection must distinguish all meanings that occur at the chosen uses.](../PhilLibTest/NamesMiddle.lean#L137)

<a id="name-Invariant"></a>

### `Invariant`

- [`Essence.Invariant`](../PhilLib/Metaphysics/Essence.lean#L46) · At a subject, judgments of essence respect agreement wherever that subject exists.
- [`Identity.Invariant`](../PhilLib/Metaphysics/Identity.lean#L81) · All unary properties invariant under automorphisms of the structure.
- [`MoralClaims.Invariant`](../PhilLib/Metaethics/Realism.lean#L38) · A variation in standards cannot affect the factual assessments.
- [`Ravens.Invariant`](../PhilLib/Science/Ravens.lean#L48) · Presentations agreeing pointwise on the observation type receive the same support.

**mixed**  Essence compares properties where a subject exists. Identity compares objects under automorphisms. MoralClaims fixes assessments across standards. Ravens compares support for presentations agreeing on every observation.

Specify the comparison class and the judgment held fixed. In particular, agreement restricted to a subject's existence worlds need not extend to all evaluation points.

- [Pointwise invariance of support transfers to essence if the law's antecedent guards existence.](../PhilLibTest/NamesMiddle.lean#L339)

<a id="name-Joint"></a>

### `Joint`

- [`CauseMembership.Joint`](../PhilLib/Metaphysics/CauseMembership.lean#L29) · A joint change defeats the outcome, and neither input can do so alone. Minimality quantifies over every possible alternative value of Z.
- [`Language.Externalism.Joint`](../PhilLib/Language/Externalism.lean#L37) · A proposed environment variable and narrow state jointly determine meaning.
- [`Standards.Joint`](../PhilLib/Epistemology/Standards.lean#L44) · Common realizability of the two constraints on justification.

**mixed**  CauseMembership tests defeat of an actual outcome by varying two inputs together with neither sufficient alone. Externalism uses a state and environment pair to determine meaning. Standards asks for a common justification assignment satisfying two constraints.

Check intervention minimality separately. Determination by a pair permits redundant inputs, and common realizability alone does not ensure that either constraint needs the other.

- [A response table is determined by its paired inputs even when changing just one defeats the outcome.](../PhilLibTest/NamesMiddle.lean#L351)

<a id="name-Law"></a>

### `Law`

- [`Laws.Law`](../PhilLib/Metaphysics/Laws.lean#L43) · The deterministic intersection reading of the best-system account.
- [`Ravens.Law`](../PhilLib/Science/Ravens.lean#L17) · A presentation of a law by antecedent and consequent predicates.

**forward**  Laws requires derivability in every best system. A Ravens law presents antecedent and consequent predicates for pointwise tests.

Interpret the predicate pair by the study's actual extensions. Correctness and attainment yield satisfaction at every object. A presentation by itself carries no best-system ranking.

- [A theorem of all best systems yields a true presentation and a true contrapositive.](../PhilLibTest/NamesMiddle.lean#L144)

<a id="name-Link"></a>

### `Link`

- [`Armchair.Link`](../PhilLib/Epistemology/Armchair.lean#L36) · The conditional linking this thought to the environment is available.
- [`CausalKnowledge.Link`](../PhilLib/Epistemology/CausalKnowledge.lean#L74) · Only inferential steps require a separate reconstruction and warrant.
- [`Nominalism.Link`](../PhilLib/Metaphysics/Nominalism.lean#L49) · Applying the same predicate supplies a sufficient condition for resemblance.

**distinct**  Armchair requires availability of a thought-to-environment conditional. CausalKnowledge filters causal edges by eligibility and checks reconstruction and warrant on inferential steps. Nominalism requires resemblance among instances of each predicate.

Use availability for the armchair argument, certified edges for causal paths and pairwise resemblance for the predicate test. Each needs its own witnesses.

<a id="name-Live"></a>

### `Live`

- [`Abduction.Live`](../PhilLib/Science/Abduction.lean#L24) · A live competitor must have been proposed and fit the observations.
- [`Testimony.Live`](../PhilLib/Epistemology/Testimony.lean#L167) · There is a report and all episodes lack undefeated defeaters.

**distinct**  An abductive hypothesis must be considered and fit observed answers. A testimonial network must have an uptake link and every episode must be clear of undefeated defeaters.

Observation fit concerns an individual competitor. Check the whole network when assessing testimonial liveness.

<a id="name-Local"></a>

### `Local`

- [`Inventory.Local`](../PhilLib/Metaphysics/Actualism.lean#L45) · The local restriction holds at all indices.
- [`Language.Transmission.Local`](../PhilLib/Language/Transmission.lean#L34) · An assignment respects each individual dubbing and borrowing.
- [`PersonalIdentity.FissionScope.Local`](../PhilLib/Metaphysics/FissionScope.lean#L110) · Each date supplies at most one rival in either temporal direction.

**mixed**  Inventory restricts quantification to occupants at each index. Transmission checks each dubbing and borrowing against a referent assignment. FissionScope excludes fission and merger at matching dates.

Use the index, edge or date as appropriate. Local transmission can propagate along paths, whereas date-specific uniqueness requires separate analysis of links across dates.

- [Preservation along borrowing edges excludes simultaneous rivals given a unique use per bearer and date.](../PhilLibTest/NamesMiddle.lean#L362)

<a id="name-Model"></a>

### `Model`

- [`Essence.Model`](../PhilLib/Metaphysics/Essence.lean#L20) · Existence, predication and a primitive verdict about a subject's nature.
- [`FO.Model`](../PhilLib/Logic/FirstOrder.lean#L35) · An interpretation with total functions and classical relations.
- [`Gettier.Model`](../PhilLib/Epistemology/Gettier.lean#L16) · Belief and normal evidence each admit a world. The actual world is a relevant alternative.
- [`Histories.Model`](../PhilLib/Action/Histories.lean#L14) · Histories have pasts, laws, continuations and an action read from each continuation.
- [`Inventory.Model`](../PhilLib/Metaphysics/Actualism.lean#L20) · Occurrence and quantification on a common stock of labels. Every local occupant counts and each counted object occurs somewhere.
- [`MathAccess.Model`](../PhilLib/PhilosophyOfMathematics/Access.lean#L17) · A classification of candidates and a record of de re knowledge. Abstract objects are assumed to lack causal contact with the knower.
- [`Modal.Model`](../PhilLib/Logic/ModalTranslation.lean#L19) · A modal model on a fixed carrier, with its relation and atomic valuation.
- [`Persistence.Model`](../PhilLib/Metaphysics/Persistence.lean#L21) · A designated object, an atemporal relation of parthood and time-indexed existence.
- [`Qualities.Model`](../PhilLib/Metaphysics/Qualities.lean#L20) · A bearer-quality incidence relation and a classification by exact resemblance.
- [`Science.Model`](../PhilLib/Science/Intervention.lean#L15) · The background determines X. The response Y can depend on both the background and X.
- [`Tracking.Model`](../PhilLib/Epistemology/Tracking.lean#L17) · At world `w`, the observer believes the situation is as it is at `seen w`.

**mixed**  FO interprets a signature with total functions. Modal carries accessibility and valuation, Gettier constrains three relations and Tracking supplies a point, ranks and appearances. Essence adds primitive essentiality, Inventory constrains counting, Persistence marks a subject and parts, and Qualities classifies resemblance. Histories reads actions from futures, MathAccess bars causal contact with abstracta and Science supplies treatment and response.

Project only specified fields. A relation from Gettier still needs a valuation for Modal. Using presence as an inventory requires a counting domain with inclusion and support. Recovery of any omitted fields requires separate data.

- [A box over the union of belief and relevance represents knowledge with the same atomic valuation.](../PhilLibTest/NamesMiddle.lean#L372)

<a id="name-Mutual"></a>

### `Mutual`

- [`Agreement.Mutual`](../PhilLib/Epistemology/Agreement.lean#L153) · Both agents know the proposition at the current state.
- [`Language.InferentialRole.Mutual`](../PhilLib/Language/InferentialRole.lean#L34) · Mutual single-premise derivability.

**distinct**  Agreement conjoins two agents' knowledge of one event at a world. InferentialRole conjoins licenses from one sentence to another in both directions.

Specify agents and information cells for the knowledge claim. Reversing a derivation concerns two sentences and one practice.

<a id="name-Neutral"></a>

### `Neutral`

- [`Evil.Neutral`](../PhilLib/Religion/Indifference.lean#L52) · A residual block neutral between observing and not observing relative to theism makes the sign of the specific advantage decisive.
- [`Ravens.Scope.Neutral`](../PhilLib/Science/RavenScope.lean#L200) · Observing x leaves the probability of H unchanged.

**conditional**  Evil compares observation odds in the residual and theistic blocks. Raven neutrality compares one observation's frequency across the hypothesis and rival rows.

Match the two blocks to the rows, matching positive counts to observation counts and block totals to row totals. Cross multiplication then agrees without assigning a role to the indifference block.

- [Cross products of successes and failures agree with the row-total comparison.](../PhilLibTest/NamesMiddle.lean#L153)

<a id="name-Occurs"></a>

### `Occurs`

- [`Relevance.Occurs`](../PhilLib/Logic/Relevance.lean#L83) · Syntactic occurrence, including negative and embedded positions.
- [`Supervenience.Occurs`](../PhilLib/Mind/WorldLabels.lean#L17) · The observations available at a given world.

**distinct**  Relevance checks an atom recursively through syntax, including embedded negations. Supervenience asks whether a profile takes a value at some label of a world.

A syntactic occurrence needs a subexpression. A realized value needs a label, independently of the expression used to describe it.

<a id="name-Order"></a>

### `Order`

- [`Closeness.Order`](../PhilLib/Logic/Limit.lean#L19) · A total preorder at a fixed evaluation point.
- [`SocialChoice.Sen.Order`](../PhilLib/Ethics/LiberalParadox.lean#L28) · Candidate social relations satisfying the strict ranking axioms.

**conditional**  Closeness uses a reflexive total preorder on worlds with possible ties. Sen requires a strict ranking of the three candidates.

On the candidate carrier take the strict part, fixing the direction of comparison. It ranks all distinct candidates exactly when ties imply equality.

- [A strict part can serve as Sen's order exactly when the preorder has no distinct ties.](../PhilLibTest/NamesMiddle.lean#L101)

<a id="name-Overlap"></a>

### `Overlap`

- [`Civic.Overlap`](../PhilLib/Politics/Liberties.lean#L39) · Each citizen can endorse this conception on some ground.
- [`Mereology.Overlap`](../PhilLib/Metaphysics/Mereology.lean#L21) · The two objects share a part.
- [`Science.Graph.Overlap`](../PhilLib/Science/Graphs.lean#L78) · Every stratum represented in the population receives x somewhere.

**mixed**  Civic requires each citizen to have a supporting reason. Mereology requires a shared part for a given pair. Graphs requires each represented stratum to realize the treatment.

The civic and treatment tests quantify over all citizens or represented strata and can use different witnesses. A mereological pair needs one witness satisfying both parthood conditions.

- [For two citizens a shared reason corresponds to a common lower witness, while separate support may diverge.](../PhilLibTest/NamesMiddle.lean#L381)

<a id="name-Pair"></a>

### `Pair`

- [`Complaints.Pair`](../PhilLib/Ethics/Complaints.lean#L38) · Two persons' complaints, lower is better.
- [`Distribution.Pair`](../PhilLib/Ethics/Distribution.lean#L19) · An ordered comparison of two allocations.
- [`Language.Externalism.Pair`](../PhilLib/Language/Externalism.lean#L69) · Two uses by narrow duplicates, with one Boolean code each for meaning and extension.
- [`Population.Pair`](../PhilLib/Ethics/Population.lean#L24) · An ordered pair of populations for comparing welfare criteria.

**mixed**  Complaints pairs two personal burdens in one outcome. Distribution compares two welfare vectors, Population compares size and total summaries, and Externalism encodes two narrow duplicates with Boolean meanings and extensions.

Mapping welfare vectors to size-two populations preserves totals but erases individual gains. Changing welfare to burdens reverses the direction of improvement. Duplicate uses require a lexical interpretation.

- [Identical summaries of two-person comparisons can mask disagreement on an individual's loss.](../PhilLibTest/NamesMiddle.lean#L399)

<a id="name-Pareto"></a>

### `Pareto`

- [`Distribution.Pareto`](../PhilLib/Ethics/Distribution.lean#L29) · A weak gain for both persons and a strict gain for at least one.
- [`SocialChoice.Pareto`](../PhilLib/Social/Arrow.lean#L88) · Unanimous strict preference binds society.
- [`SocialChoice.Sen.Pareto`](../PhilLib/Ethics/LiberalParadox.lean#L31) · The social ranking respects every unanimous strict preference of the two agents.

**mixed**  Distribution compares two allocations by weak gains for both people with one strict gain. Arrow binds a rule across profiles under unanimous strict preference. Sen constrains one ranking at a fixed two-person profile.

Restrict Arrow to the specified ballots and require a strict social ranking to obtain Sen's test. A gain for one person with a tie for the other falls outside strict unanimity.

- [One strict gain is enough for a distributive improvement even when the second person ties.](../PhilLibTest/NamesMiddle.lean#L123)

<a id="name-Person"></a>

### `Person`

- [`Complaints.Rescue.Person`](../PhilLib/Ethics/Rescue.lean#L21) · Distinct persons on the two sides.
- [`Language.GodelSchmidt.Person`](../PhilLib/Language/GodelSchmidt.lean#L22) · The two people in the fictional dispute over authorship.

**distinct**  Rescue indexes each person by a side and an index bounded by that side's size. The authorship case enumerates Gödel and Schmidt as candidate referents.

Mapping two names to two sides would omit the individual indices needed to count claims.

<a id="name-Policy"></a>

### `Policy`

- [`FO.Free.Policy`](../PhilLib/Logic/Free.lean#L20) · Positive, strict negative and truth-gappy atomic predication.
- [`Skepticism.Policy`](../PhilLib/Epistemology/Skepticism.lean#L20) · A base model and additional alternatives made salient by each attribution context.

**distinct**  Free logic chooses a positive, negative or neutral atomic evaluation policy. Skepticism extends a Gettier model by alternatives salient in each attribution context.

Changing salience changes the alternatives tested. To evaluate an empty term supply a predication policy independently.

<a id="name-Positive"></a>

### `Positive`

- [`Histories.Positive`](../PhilLib/Action/Histories.lean#L86) · There is at least one positive attribution.
- [`Ravens.Positive`](../PhilLib/Science/Ravens.lean#L40) · Positive clause of Nicod's criterion, with no assumption about other cases.

**distinct**  Histories witnesses at least one positive responsibility attribution on the branches. Ravens requires support for every law and observation satisfying both predicates.

Keep the existential witness explicit. A rule satisfying the positive confirmation clause can have an empty observation domain.

<a id="name-Possible"></a>

### `Possible`

- [`Dependence.Possible`](../PhilLib/Metaphysics/Dependence.lean#L36) · The dependent exists somewhere. This rules out vacuous necessitation.
- [`RestrictedFitch.Possible`](../PhilLib/Logic/RestrictedFitch.lean#L17) · Admissible truths may be known at some accessible point.
- [`Time.Possible`](../PhilLib/Logic/Time.lean#L161) · Some admissible history contains an occurrence.
- [`Title.Possible`](../PhilLib/Politics/Rectification.lean#L27) · Some eligible valid alternative entitles the person.

**mixed**  Dependence witnesses occurrence somewhere. RestrictedFitch requires accessible knowability wherever an admissible proposition is true. Time witnesses an occurrence along an admissible history. Title witnesses entitlement in an eligible valid repair.

Use a domain of admissible histories or valid repairs before projecting to existential occurrence. Restricted knowability additionally depends on the starting point, accessibility and a knowledge operator.

- [Coverage by admissible histories lets an occurrence somewhere witness temporal possibility.](../PhilLibTest/NamesMiddle.lean#L410)

<a id="name-Practice"></a>

### `Practice`

- [`Language.InferentialRole.Practice`](../PhilLib/Language/InferentialRole.lean#L17) · Single-premise licenses with identity and chaining.
- [`Language.MaterialInference.Practice`](../PhilLib/Language/MaterialInference.lean#L18) · A practice of consequence with premise inclusion and generalized cut.
- [`MathAccess.Practice`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L18) · A mathematical community with an ontology and a record of its judgments. Explanatory possibility and justification are independent input claims.
- [`MoralClaims.Practice`](../PhilLib/Metaethics/Realism.lean#L14) · At a fixed factual background vary standards S. A positive claim of type A can have a Boolean factual verdict or no such verdict. Two separate speech-act components allow mixed expressions of belief and attitude.

**mixed**  InferentialRole licenses single-premise transitions. MaterialInference admits premise sets and generalized cut. MathAccess records mathematical acceptance, correctness and exceptions along with ontology and epistemic judgments. MoralClaims separates stance-dependent verdicts from belief and attitude.

MaterialInference.unary preserves singleton licenses and can discard joint ones. Keep acceptance and speech-act data separate from a consequence relation unless a specific connection has been established.

- [Unary extraction preserves singleton judgments and can still lose a joint inference.](../PhilLibTest/NamesMiddle.lean#L169)

<a id="name-Premise"></a>

### `Premise`

- [`Armchair.Premise`](../PhilLib/Epistemology/Armchair.lean#L99) · Four separately removable commitments.
- [`Evil.Premise`](../PhilLib/Religion/Evil.lean#L82) · Four independently removable commitments in the logical challenge.

**distinct**  Armchair indexes access, the environmental bridge, exclusion and closure. Evil indexes knowledge, ability, goodness and gratuitous evil.

Remove a commitment by its argument-specific label. The four-element enumerations supply no correspondence between the resulting consistency tests.

<a id="name-Preserves"></a>

### `Preserves`

- [`PersonalIdentity.Preserves`](../PhilLib/Metaphysics/PersonalIdentity.lean#L81) · Each related pair of stages belongs to the same person.
- [`Positions.Preserves`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L77) · Base and successor preservation.

**distinct**  Personal identity requires a person label to be constant along related stages. Positions requires a map to send base to base and commute with successor.

Constancy along edges collapses endpoints to one label. A structural map must carry an edge to a successor step and respect the distinguished base.

<a id="name-Prior"></a>

### `Prior`

- [`Agreement.Prior`](../PhilLib/Epistemology/Agreement.lean#L19) · Natural-number masses encode a finite rational prior up to normalization.
- [`Cosmological.Prior`](../PhilLib/Religion/Cosmological.lean#L36) · Every explanatory link points from an earlier to a later date.

**distinct**  Agreement provides an exhaustive finite list without duplicates and positive integer masses. Cosmological priority requires strictly increasing dates along explanatory links.

Use the weights for conditioning and the dates for a well-founded ranking. Positivity of masses supplies no temporal comparisons.

<a id="name-Profile"></a>

### `Profile`

- [`Character.Profile`](../PhilLib/Ethics/Character.lean#L12) · Responses in a chosen range of circumstances.
- [`Evidence.Profile`](../PhilLib/Epistemology/Evidence.lean#L20) · The description can omit environmentally individuated mental states.
- [`Language.Externalism.Profile`](../PhilLib/Language/Externalism.lean#L17) · Observations of uses, with a common equality test at each of three levels.
- [`Nominalism.Profile`](../PhilLib/Metaphysics/Nominalism.lean#L21) · A stock of predicates and a symmetric, reflexive resemblance relation. Similarity need not be transitive.
- [`SocialChoice.Profile`](../PhilLib/Social/Arrow.lean#L25) · Voters may independently submit any strict order.
- [`SocialChoice.Sen.RightsScope.Profile`](../PhilLib/Ethics/RightsScope.lean#L18) · Lewd's strict ranking first, then Prude's.
- [`Supervenience.Profile`](../PhilLib/Mind/Global.lean#L95) · Binary profiles make the strictness and independence witnesses share one carrier.

**mixed**  Character records conduct, understanding and motive. Evidence includes factive knowledge and evidence. Externalism records state, meaning and extension. Nominalism pairs predicates with reflexive symmetric resemblance. Supervenience pairs two Boolean distributions. Arrow and RightsScope respectively use indexed ballots and a pair of strict orders.

For the two voting profiles fix the candidate type and a Boolean voter order, then repackage the same rankings. Other profiles require explicit observation maps and retain their own constraints.

- [Preserve the order of the two people when repackaging their strict ballots.](../PhilLibTest/NamesMiddle.lean#L81)

<a id="name-Rate"></a>

### `Rate`

- [`Agreement.Rate`](../PhilLib/Epistemology/Agreement.lean#L42) · An exact probability, with no requirement that the fraction be reduced.
- [`Reliability.Rate`](../PhilLib/Epistemology/Reliability.lean#L28) · A rational threshold or observed success rate, with no assumption of reduced form.

**exact**  Agreement stores a bounded numerator with positive denominator. Reliability stores the same data as hits and total. Both permit unreduced fractions.

Use Standards.asReport and Standards.asCutoff for lossless conversion. Cross multiplication compares numerical values without identifying distinct sample sizes as records.

- [A numerical report equality corresponds to passing each other's cutoffs.](../PhilLibTest/NamesMiddle.lean#L181)
- [Numerical equality and exact round trips can hold for distinct unreduced records.](../PhilLibTest/NamesMiddle.lean#L190)

<a id="name-Record"></a>

### `Record`

- [`Epistemology.Record`](../PhilLib/Epistemology/Learning.lean#L127) · A world represents a complete history. Content is evaluated at a history. A particular agent can know that content on a particular date.
- [`Language.TruthConditions.Record`](../PhilLib/Language/TruthConditions.lean#L76) · A record is a partial body of evidence. Only circumstances in the sample constrain interpretation. Within them every formula has a reported answer.
- [`MathAccess.Record`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L31) · Nonvacuous reliability with at least one acceptance outside the exceptions.

**mixed**  Epistemology indexes factive conjunctive knowledge operators by agent and date. TruthConditions records answers to formulas on sampled circumstances. MathAccess requires reliability and some nonexcepted acceptance.

Sample answers need a factivity and conjunction argument before use as knowledge. A reliable acceptance record separately needs a witness outside the exceptions.

- [If positive responses report knowledge, fitting the data requires knowledge of every sampled truth.](../PhilLibTest/NamesMiddle.lean#L425)

<a id="name-Refines"></a>

### `Refines`

- [`Abstraction.Refines`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L31) · Every pair identified by the first criterion is identified by the second.
- [`Language.FixedPointTruth.Refines`](../PhilLib/Language/FixedPointTruth.lean#L32) · A valuation grows by retaining both kinds of support.

**distinct**  Abstraction includes pairs identified by one criterion among those identified by another. FixedPointTruth transfers both positive and negative support from one value to the next.

Keep the order explicit. Inclusion can coarsen the partition into abstracta while increasing support makes a truth assignment more informative.

<a id="name-Regular"></a>

### `Regular`

- [`Credence.Regular`](../PhilLib/Epistemology/DutchBook.lean#L168) · Regularity on a finite space means every singleton has positive probability.
- [`Defeasible.Regular`](../PhilLib/Logic/Defeasible.lean#L38) · Selection respects the input and selects something whenever the input is possible.
- [`Laws.Regular`](../PhilLib/Metaphysics/Laws.lean#L22) · A generalization F → G holds when each F-instance is a G-instance. Uninstantiated antecedents are permitted.

**distinct**  Credence assigns positive weight to every singleton. Defeasible selection respects its input and is nonempty for possible inputs. Laws requires every actual instance of one predicate to instantiate the other.

Test positivity on each state and selection on each possible input. A law with an empty antecedent can pass its inclusion test without any positive instance.

<a id="name-Relevant"></a>

### `Relevant`

- [`Epistemology.Relevant`](../PhilLib/Epistemology/Closure.lean#L27) · The propositions passing the relevant-alternatives analysis at the given world.
- [`FalseLemmas.Relevant`](../PhilLib/Epistemology/FalseLemmas.lean#L35) · Belief in the conclusion survives the relevant-alternatives test for knowledge.

**exact**  Epistemology returns a knowledge test for arbitrary propositions at a chosen point. FalseLemmas evaluates that test on an episode's target.

Use the episode's own model, actual world and target. The verdict agrees definitionally and makes no additional claim about the truth of used premises.

- [Apply closure at the actual point of the episode to its own target.](../PhilLibTest/NamesMiddle.lean#L199)

<a id="name-Reliable"></a>

### `Reliable`

- [`MathAccess.Reliable`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L27) · Every accepted claim outside the stipulated exception class is true.
- [`Reliability.Reliable`](../PhilLib/Epistemology/Reliability.lean#L55) · The simple process criterion uses one cutoff across all samples.

**conditional**  MathAccess requires correctness of all accepted claims outside the exception class, even when that class of acceptances is empty. Process reliability compares the score of a nonempty selected population with a cutoff.

Use a cutoff of one. Represent all and only nonexcepted acceptances in the selected tokens, with correctness reflected in the token flag. This comparison requires a represented acceptance.

- [Coverage and sound coding transfer exception-sensitive reliability at a perfect cutoff.](../PhilLibTest/NamesMiddle.lean#L208)

<a id="name-Reports"></a>

### `Reports`

- [`FalseLemmas.Barn.Reports`](../PhilLib/Epistemology/FalseLemmas.lean#L347) · The direct perceptual response to either roadside object.
- [`SocialChoice.Weak.Reports`](../PhilLib/Social/WeakArrow.lean#L18) · Each voter reports the strict part of a weak order.

**distinct**  Barn computes a Boolean classification from the percept and cue for one object. Weak social choice collects every voter's strict comparisons from a weak ordering.

A classification gives no ranking of alternatives. A ballot requires the extra weak-order structure.

<a id="name-Required"></a>

### `Required`

- [`Intention.Required`](../PhilLib/Action/PartialPlans.lean#L24) · A step occurs in every admitted completion.
- [`Language.PartialDesignation.Required`](../PhilLib/Language/PartialDesignation.lean#L36) · Each accessible circumstance must supply a bearer for predication.
- [`Recognition.Required`](../PhilLib/Law/Validity.lean#L101) · A limited practical test. The enactment or an independent requirement can support the act, subject to a decisive prohibition.

**mixed**  Intention quantifies over all admitted completions of a plan. PartialDesignation requires an appropriate bearer at each accessible world. Recognition requires authority or collateral support and the absence of a decisive bar.

Track completions and accessible circumstances separately, preserving the existential bearer within each circumstance. The practical judgment depends on authority and defeaters.

- [A partial name for a fixed step must designate in every completion in addition to the plan requirement.](../PhilLibTest/NamesMiddle.lean#L438)

<a id="name-Rigid"></a>

### `Rigid`

- [`Credence.Rigid`](../PhilLib/Epistemology/Jeffrey.lean#L21) · Rigidity on both cells, allowing the posterior probability of each to vary.
- [`Dependence.Rigid`](../PhilLib/Metaphysics/Dependence.lean#L20) · EDR. Whenever the dependent exists, the particular requisite exists.
- [`Language.Rigid`](../PhilLib/Language/Reference.lean#L16) · A rigid designator keeps its referent across worlds in a fixed domain.

**mixed**  Credence stabilizes conditional prices within both answer cells. Dependence requires a particular requisite wherever the dependent exists. Language requires one total designator to keep its value across worlds.

Preserve the cleared price equations for zero-mass cells. For dependence track both existence predicates. Constancy of a designator in a fixed domain supplies neither test.

- [Rigid names for two actual objects leave open whether one can exist without the other.](../PhilLibTest/NamesMiddle.lean#L454)

<a id="name-Rooted"></a>

### `Rooted`

- [`Language.Transmission.Rooted`](../PhilLib/Language/Transmission.lean#L28) · Every use has a finite chain to at least one dubbing.
- [`Regress.Rooted`](../PhilLib/Epistemology/Regress.lean#L44) · There is a finite route from this claim to a claim with non-inferential support.

**conditional**  Transmission traces each use to some dubbing. Regress traces one claim to a basic claim, with terminality of basics and continuation of nonbasics built into the system.

On the claim carrier reverse the reason edges for borrowing, match basic claims to uses with a dubbing and quantify over all claims. This preserves existence of a finite route and leaves uniqueness of the referent open.

- [Reason edges run toward support and borrowing edges run from lender to recipient.](../PhilLibTest/NamesMiddle.lean#L225)

<a id="name-Rule"></a>

### `Rule`

- [`Histories.Rule`](../PhilLib/Action/Histories.lean#L80) · An attribution policy on one branching model.
- [`Preferences.Rule`](../PhilLib/Social/Preferences.lean#L111) · A rule ranks prospects for every utility scale. It is complete, transitive and agrees with the supplied ranking on sure prizes.
- [`Ravens.Rule`](../PhilLib/Science/Ravens.lean#L37) · A positive confirmation judgment for a presentation and an observed object.
- [`SocialChoice.Sen.RightsScope.Rule`](../PhilLib/Ethics/RightsScope.lean#L21) · A submitted profile determines one social relation, possibly incomplete.
- [`SocialChoice.Weak.Rule`](../PhilLib/Social/WeakArrow.lean#L21) · The output gives strict comparisons, permitting social indifference.

**mixed**  Histories pairs a branching model with responsibility verdicts. Preferences ranks lotteries for every utility scale under completeness, transitivity and agreement on sure prizes. Ravens assigns positive support. RightsScope aggregates two strict orders. Weak aggregates reports permitting ties.

Transport aggregation only after matching voter sets, ballot domains and output constraints. Lottery representation, confirmation and responsibility require different inputs and admissibility tests.

- [The tie-free restriction of an admissible weak rule satisfies independence on every rights domain.](../PhilLibTest/NamesMiddle.lean#L472)

<a id="name-Safe"></a>

### `Safe`

- [`SocialChoice.Sen.RightsScope.Safe`](../PhilLib/Ethics/RightsScope.lean#L44) · Neither chain is opposed by a unanimous comparison of its endpoints.
- [`Tracking.Safe`](../PhilLib/Epistemology/Tracking.lean#L38) · Within radius r, the subject never falsely believes p.

**distinct**  RightsScope rules out opposition by unanimous votes to either rights-forced chain. Tracking rules out false belief in a particular proposition within a radius.

The former needs both protected pairs and votes on their endpoints. The latter needs world ranks, a point, a radius and a belief test.

<a id="name-Same"></a>

### `Same`

- [`Agreement.Same`](../PhilLib/Epistemology/Agreement.lean#L49) · Equality of reports by cross multiplication, allowing unreduced fractions.
- [`Fairness.Same`](../PhilLib/Politics/Distribution.lean#L102) · The two welfare levels agree after conversion.

**distinct**  Agreement tests numerical equality of two probability reports by cross multiplication. Fairness compares two individuals' attained welfare after separate resource conversions.

Align conversion functions and resource coordinates for the welfare test. Equality of ratios is meaningful only after supplying the corresponding positive denominators.

<a id="name-Sample"></a>

### `Sample`

- [`Language.Externalism.Water.Sample`](../PhilLib/Language/Externalism.lean#L153) · Three samples with familiar appearances, including two different samples of ordinary water.
- [`Ravens.Scope.Sample`](../PhilLib/Science/RavenScope.lean#L66) · Multiplicities by truth of the hypothesis and identity of the first object. Each row starts with black ravens, black shoes and white shoes. Only the rival row can contain white ravens. Every observation has positive marginal mass.
- [`Reliability.Sample`](../PhilLib/Epistemology/Reliability.lean#L23) · An output to assess and a list of other outputs in the reference population.

**mixed**  Water enumerates lake, rain and XYZ specimens. RavenScope counts observations in hypothesis and rival rows with positive marginal masses. Reliability supplies a distinguished token and a list of other tokens.

A specimen can label a token only after a correctness test is specified. Row counts do not identify a current token or a process type. Preserve the sampling assumptions explicitly.

- [With correctness flags fixed, chemical classification excludes the erroneous XYZ token from the lake comparison.](../PhilLibTest/NamesMiddle.lean#L492)

<a id="name-Scale"></a>

### `Scale`

- [`Decision.Scale`](../PhilLib/Decision/Subjective.lean#L27) · A chosen cardinal utility scale with a zero and positive benchmark.
- [`Distribution.Scale`](../PhilLib/Ethics/Distribution.lean#L116) · Each score is strictly increasing on levels zero through n.

**conditional**  Decision anchors a utility function at zero and a positive benchmark. Distribution requires strict increase on an initial segment of natural welfare levels.

With a positive benchmark inside the segment, subtract the score at zero to obtain an anchored utility preserving comparisons there. An anchored utility may reverse other levels.

- [Subtracting the initial value preserves strict comparison throughout the bounded interval.](../PhilLibTest/NamesMiddle.lean#L246)
- [Two benchmark conditions do not force monotonicity at a third level.](../PhilLibTest/NamesMiddle.lean#L263)

<a id="name-Scheme"></a>

### `Scheme`

- [`Civic.Scheme`](../PhilLib/Politics/Liberties.lean#L19) · An equal schedule that covers the specified minimum.
- [`Fairness.Scheme`](../PhilLib/Politics/Distribution.lean#L14) · A possible basic structure with two priority tests and an index of primary goods.
- [`Language.FixedPointTruth.Scheme`](../PhilLib/Language/FixedPointTruth.lean#L24) · A reference system assigns each name a sentence and each ground letter a truth value.

**distinct**  Civic tests equal liberties with minimum coverage. Fairness records two priority tests and a goods allocation. FixedPointTruth supplies ground truths and a sentence for each name.

A civic test can supply the liberty field only after fixing citizens and basic liberties. Neither distributive data nor reference assignments follow.

<a id="name-Secure"></a>

### `Secure`

- [`Statute.Secure`](../PhilLib/Law/Interpretation.lean#L19) · A positive answer is secure across the selected readings.
- [`Title.Secure`](../PhilLib/Politics/Rectification.lean#L31) · Every eligible valid alternative entitles the person.

**exact**  Statute requires the issue at all admissible readings. Title requires entitlement at all eligible valid histories, with a defective actual record in the background.

Use the eligible valid histories as the method, its viability proof for nonemptiness and entitlement to the person as the issue. This preserves the verdict only.

- [An inquiry supplies a nonempty method only after we filter for both eligibility and validity.](../PhilLibTest/NamesLater.lean#L8)

<a id="name-Sentence"></a>

### `Sentence`

- [`Language.Character.Sentence`](../PhilLib/Language/Character.lean#L103) · A sentence character is represented by its truth conditions at each context.
- [`Language.FixedPointTruth.Sentence`](../PhilLib/Language/FixedPointTruth.lean#L21) · Ground letters and truth ascriptions to sentence names share a formula grammar.
- [`Language.Monadic.Sentence`](../PhilLib/Language/DescriptionSyntax.lean#L40) · A sentence has no free variables.
- [`NormEmbedding.Sentence`](../PhilLib/Metaethics/Embedding.lean#L16) · An expression can contain both factual and normative letters.
- [`PublicAnnouncement.Sentence`](../PhilLib/Epistemology/PublicAnnouncement.lean#L19) · An announcement-sensitive proposition evaluated relative to an accessibility relation.

**mixed**  Character varies truth conditions by context. PublicAnnouncement varies them by accessibility. Monadic closes a variable grammar. FixedPointTruth and NormEmbedding share a sum-letter grammar for ground and truth atoms or factual and normative atoms.

Instantiate context with a relation to compare truth conditions. Reusing a formula tree still requires relating truth-name support to world and standard valuations. Close monadic binders before interpreting them.

- [A sentence true at every relation and world survives every truthful self-announcement.](../PhilLibTest/NamesLater.lean#L188)
- [A contingent fact can survive its own announcement despite failing at another world.](../PhilLibTest/NamesLater.lean#L195)
- [The shared grammar preserves the normative point verdict when all atomic supports are classical.](../PhilLibTest/NamesLater.lean#L202)

<a id="name-Settled"></a>

### `Settled`

- [`Histories.Settled`](../PhilLib/Action/Histories.lean#L34) · All final actions are settled by their pasts and laws.
- [`Language.Implicature.Settled`](../PhilLib/Language/Implicature.lean#L54) · The speaker has a settled opinion on the alternative.
- [`Language.Projection.Settled`](../PhilLib/Language/Projection.lean#L61) · Definedness of the symmetric strong reading.
- [`Time.Settled`](../PhilLib/Logic/Time.lean#L170) · Historical necessity of Fp or historical necessity of its negation.

**mixed**  Histories fixes actions at equal pasts and laws. Time decides eventuality across histories. Implicature decides an alternative across live possibilities. Projection tests definedness of strong conjunction.

Take histories as the live possibilities and eventuality as the alternative to recover Time. Action agreement requires a separate readout. Definedness alone supplies no modal unanimity.

- [Treat histories as the speaker's live possibilities and eventuality as the alternative.](../PhilLibTest/NamesLater.lean#L16)

<a id="name-Shared"></a>

### `Shared`

- [`Qualities.Shared`](../PhilLib/Metaphysics/Qualities.lean#L32) · A quality is actually shared by distinct bearers.
- [`Taste.Shared`](../PhilLib/Aesthetics/Judgment.lean#L59) · The members give the same verdict whenever their descriptions agree.
- [`Testimony.Shared`](../PhilLib/Epistemology/Transmission.lean#L104) · At least one of the speaker's grounds figures among those of the recipient.
- [`Time.Shared`](../PhilLib/Logic/Time.lean#L167) · One and the same future node witnesses the event on every history.

**distinct**  Qualities needs two distinct bearers of one quality. Taste demands verdict agreement at matching descriptions. Testimony requires overlapping grounds for each acquisition. Time requires one event node on all paths.

Preserve witness scope. A common ground may depend on a transmission pair, a common node must work for all histories and verdict agreement needs no distinct duplicates.

<a id="name-Single"></a>

### `Single`

- [`Counterfactual.Single`](../PhilLib/Logic/SelectionMaps.lean#L18) · Exactly one selected world at the given input.
- [`PersonalIdentity.Single`](../PhilLib/Metaphysics/PersonalIdentity.lean#L77) · Each person has at most one stage at each date.

**exact**  Counterfactual requires a selected world and uniqueness at one input. PersonalIdentity requires at most one stage for a given date and person.

Index selection by an existing stage and select exactly the stages with its date and person. Universal singleton selection then expresses the identity constraint without positing stages at unoccupied dates. The existence of the indexing stage supplies the witness. An arbitrary selector has no such guarantee.

- [Every occupied person-date pair has a witness, leaving only uniqueness to check.](../PhilLibTest/NamesLater.lean#L24)

<a id="name-Situation"></a>

### `Situation`

- [`Agency.Situation`](../PhilLib/Ethics/Alternatives.lean#L59) · A binary decision and a controller that may override either choice.
- [`Causation.Situation`](../PhilLib/Metaphysics/Causation.lean#L18) · The actual values of X and Z together with the structural response Y = f(X,Z).
- [`Evil.Situation`](../PhilLib/Religion/Evil.lean#L18) · Each index describes a possible evil. Reasons to permit it include unavoidable losses of a greater good or the prevention of worse evils.
- [`Language.SpeechActs.Situation`](../PhilLib/Language/SpeechActs.lean#L29) · Content eligibility, feasibility, authority and attitudes are independent data. A future act can be described before it is performed.

**distinct**  Agency models a decision and possible override. Causation stores two actual inputs and an outcome function. Evil classifies occurrences, knowledge, preventability and reasons. SpeechActs records action content, feasibility, authority and attitudes at a point.

An override can contribute a response only with a specified intervention interpretation. Supply the evaluative or conversational fields independently before drawing moral or speech-act conclusions.

<a id="name-Sound"></a>

### `Sound`

- [`Essence.Sound`](../PhilLib/Metaphysics/Essence.lean#L38) · Every essential predication passes the existence-conditioned test.
- [`Language.InferentialRole.Sound`](../PhilLib/Language/InferentialRole.lean#L49) · All licensed steps preserve truth.
- [`Semantics.Sound`](../PhilLib/Foundations/Semantics.lean#L41) · Derivability from a theory implies semantic consequence in this class.

**mixed**  Essence checks essential predications under existence. InferentialRole checks single licenses against truth conditions. Semantics checks a calculus against consequence from premise sets.

Represent licenses by derivations from a licensed premise in the set and evaluate sentences at worlds. An essence test also needs a translation of essential predication and its existence restriction.

- [A consequence calculus that uses one licensed premise represents the original soundness test.](../PhilLibTest/NamesLater.lean#L36)

<a id="name-Stable"></a>

### `Stable`

- [`Language.PartialDesignation.Stable`](../PhilLib/Language/PartialDesignation.lean#L18) · Agreement whenever both ends of an accessible edge have bearers.
- [`Language.RevisionTruth.Stable`](../PhilLib/Language/RevisionTruth.lean#L57) · One fixed verdict after some finite stage in a given run.
- [`Ontological.Stable`](../PhilLib/Religion/Ontological.lean#L77) · Global stability of the particular proposition p.
- [`Standards.Stable`](../PhilLib/Epistemology/Standards.lean#L53) · Agreement of numerical success rates across evidence duplicates, for each proposition separately. Sample sizes can differ.
- [`Substance.Stable`](../PhilLib/Metaphysics/Substance.lean#L43) · Sortal membership remains fixed throughout each represented career.

**mixed**  PartialDesignation agrees on jointly defined edge endpoints. Ontological propagates truth forward. RevisionTruth stabilizes one run eventually. Standards matches token rates across evidence duplicates. Substance fixes sortals per bearer.

Specify the comparison domain and direction. Name gaps escape the edge test, verdicts may depend on the initial hypothesis, equal rates allow different counts and a bearer can change other qualities. Forward preservation extends to every finite directed path, including the empty path.

- [Modal stability of each bearer claim requires exactly edge agreement plus availability.](../PhilLibTest/NamesLater.lean#L209)
- [A missing bearer preserves agreement on jointly defined edges while blocking propagation.](../PhilLibTest/NamesLater.lean#L223)

<a id="name-Stage"></a>

### `Stage`

- [`Mary.Stage`](../PhilLib/Mind/Mary.lean#L25) · Knowledge of true facts, capacities and exposure to color at one stage.
- [`PersonalIdentity.DelayedSplit.Stage`](../PhilLib/Metaphysics/PersonalIdentity.lean#L233) · Four stages in the delayed branching example.
- [`PersonalIdentity.Split.Stage`](../PhilLib/Metaphysics/PersonalIdentity.lean#L135) · One earlier stage and two simultaneous later stages.
- [`Theseus.Stage`](../PhilLib/Metaphysics/Theseus.lean#L31) · The service stages count completed repairs. Only the extended history admits a reconstructed stage. The flag leaves every service stage unchanged.

**mixed**  Mary records knowledge, skills and exposure. Split uses an initial stage and two successors. DelayedSplit inserts an intermediate stage. Theseus indexes service by repair count and permits reconstruction only with its flag.

Relate stages by an explicit chronology and specify which connections survive compression. Simultaneous stages need separate identities. A knowledge snapshot has no intrinsic date.

- [Omitting the middle stage preserves reachability between retained stages but creates a direct link.](../PhilLibTest/NamesLater.lean#L232)

<a id="name-State"></a>

### `State`

- [`Agreement.Example.State`](../PhilLib/Epistemology/Agreement.lean#L201) · The two middle states share both signals but differ on the target event.
- [`Coherence.State`](../PhilLib/Epistemology/Coherence.lean#L66) · The two elementary claims can vary independently.
- [`RestrictedFitch.State`](../PhilLib/Logic/RestrictedFitch.lean#L51) · First coordinate gives the fact, second records whether it was observed.

**mixed**  Agreement uses six signal states. Coherence and RestrictedFitch both use Boolean pairs, for two elementary claims and for a fact and observation respectively.

Coordinate reuse requires an interpretation of the second bit and a separate check of information or probability structure. A signal partition cannot be read off the pair type.

- [The same carrier lets the first coordinate pass factuality while observation status fails it.](../PhilLibTest/NamesLater.lean#L49)

<a id="name-Strict"></a>

### `Strict`

- [`Comparison.Strict`](../PhilLib/Logic/Comparison.lean#L29) · Strict implication with a satisfiable antecedent and a countermodel to the converse.
- [`Grounding.Strict`](../PhilLib/Metaphysics/Grounding.lean#L18) · Strict grounding is irreflexive and transitive.

**distinct**  Comparison certifies one-way implication with a converse counterexample and an antecedent witness. Grounding demands an irreflexive transitive relation.

To order positions by strict implication, prove the order laws on those positions. Irreflexivity and transitivity of grounds alone produce no model witnesses.

<a id="name-Strong"></a>

### `Strong`

- [`Language.Implicature.Strong`](../PhilLib/Language/Implicature.lean#L51) · The speaker believes that the stronger alternative is false.
- [`Supervenience.Strong`](../PhilLib/Mind/Supervenience.lean#L18) · Physical duplicates must be mental duplicates even across worlds.

**distinct**  Implicature requires belief in the negation of an alternative. Supervenience requires mental agreement for physical duplicates across world and individual pairs.

Use possibility support to assess belief and physical and mental readouts to compare duplicates. The two strengths are relative to different weaker tests.

<a id="name-Success"></a>

### `Success`

- [`BeliefRevision.Success`](../PhilLib/Epistemology/BeliefRevision.lean#L35) · Every world selected by revision satisfies its input.
- [`CK.Success`](../PhilLib/Logic/ConditionalCalculus.lean#L128) · Every selected world satisfies the antecedent.
- [`MoralClaims.Success`](../PhilLib/Metaethics/Realism.lean#L32) · At least one positive predication succeeds at the actual stance.

**mixed**  Revision returns a subset of its input. CK requires this of selection at every world. MoralClaims asks for one positive verdict at the actual stance.

Fix the evaluation world to obtain a change operation and quantify over every world to recover CK success. Empty outputs can pass these universal tests while moral success requires a witness.

- [Conditional success checks revision success separately at every base world.](../PhilLibTest/NamesLater.lean#L55)

<a id="name-Successful"></a>

### `Successful`

- [`FolkTheory.Successful`](../PhilLib/Mind/Elimination.lean#L22) · The constraints have a simultaneous realization.
- [`PublicAnnouncement.Successful`](../PhilLib/Epistemology/PublicAnnouncement.lean#L35) · The content remains true on its own truthful announcement.

**distinct**  FolkTheory needs a single joint assignment of referents. PublicAnnouncement needs truth to persist after the content restricts the accessibility relation.

Check realizability by an assignment and announcement preservation by reevaluation at initially truthful points. Unannounceable content can pass the latter vacuously.

<a id="name-Sufficient"></a>

### `Sufficient`

- [`Causation.Sufficient`](../PhilLib/Metaphysics/Causation.lean#L38) · The actual positive X guarantees the outcome at every setting of Z.
- [`PersonalIdentity.Split.Sufficient`](../PhilLib/Metaphysics/PersonalIdentity.lean#L159) · Psychological continuity suffices for equality of person labels.
- [`Testimony.Sufficient`](../PhilLib/Epistemology/Testimony.lean#L38) · A knowledgeable source, belief on this basis and no undefeated defeater for the hearer suffice for testimonial knowledge.

**distinct**  Causation requires actuality and a positive response for every background setting. Split requires continuity to preserve person labels. Testimony requires knowledge transmission given basis, source knowledge and clearance.

Retain the causal intervention range, identity assignment and testimonial defeater test separately. Only the causal clause includes an actual positive instance.

<a id="name-Symmetric"></a>

### `Symmetric`

- [`Frame.Symmetric`](../PhilLib/Logic/Frames.lean#L20) · Each accessibility edge can be traversed in reverse.
- [`Language.ProjectionOrders.Symmetric`](../PhilLib/Language/ProjectionOrders.lean#L39) · Strong evaluation is defined throughout the context.

**distinct**  Frame reverses every accessibility edge. ProjectionOrders tests whether parallel evaluation is defined throughout a context.

Exchanging evaluation order does not describe a converse edge. Supply truth supports and a context for projection, and a binary relation for frame symmetry. A finite path back to the source need not give the reverse edge.

<a id="name-System"></a>

### `System`

- [`Modal.System`](../PhilLib/Logic/ModalSystems.lean#L78) · The additional schemes for six normal systems.
- [`Positions.System`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L16) · A pointed successor system with the separation axioms.
- [`Recognition.System`](../PhilLib/Law/Validity.lean#L17) · Enactments come with social pedigree, moral qualification and an independent record of defects serious enough to defeat presumptive authority.
- [`Regress.System`](../PhilLib/Epistemology/Regress.lean#L17) · A nonempty network of accessible claims. Only basic claims may stop without a reason.
- [`Science.Mediation.System`](../PhilLib/Science/Mediation.lean#L18) · An ordered system of treatment, mediator and outcome equations.

**distinct**  Modal enumerates six logics. Positions supplies a base and injective successor missing the base. Recognition records source, qualification and grave defects. Regress constrains reasons from basic and nonbasic claims. Mediation orders three equations.

Choose the intended structure before importing laws. Successor separation gives no modal frame condition, and neither legal authority nor a chain of reasons determines interventions.

<a id="name-Term"></a>

### `Term`

- [`FO.Term`](../PhilLib/Logic/FirstOrder.lean#L22) · A finite term tree. Each function takes exactly its declared number of arguments.
- [`Language.Character.Term`](../PhilLib/Language/Character.lean#L28) · A term character supplies a contribution for each context of use.

**distinct**  FO builds variables and arity-indexed applications. Character maps contexts to object or descriptive contributions.

Translate via a context-sensitive interpretation and variable assignment. Extensional values alone do not retain term trees or the mode of contribution.

<a id="name-Theory"></a>

### `Theory`

- [`FolkTheory.Theory`](../PhilLib/Mind/Elimination.lean#L17) · Each assignment of a referent to every term is tested on the whole theory. The replacement vocabulary picks out some possible referents.
- [`Science.Adequacy.Theory`](../PhilLib/Science/Adequacy.lean#L24) · A theory allows a family of complete models.
- [`Semantics.Theory`](../PhilLib/Foundations/Semantics.lean#L17) · A theory specifies which sentences count as premises.

**mixed**  Semantics specifies premises. Adequacy specifies admissible complete answers. FolkTheory specifies realizations plus a separate recognition predicate on referents.

Use Models with an explicit satisfaction relation to pass from premises to admissible assignments. Viewing realizations as assignments forgets recognition and gives no observable domain.

- [Agreement on observed answers becomes satisfiability after adding the observations as new premises.](../PhilLibTest/NamesLater.lean#L255)
- [The same admissible assignments can give opposite judgments of reduction under different recognition tests.](../PhilLibTest/NamesLater.lean#L278)

<a id="name-Token"></a>

### `Token`

- [`FormalGame.Token`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L62) · A token either makes a signed claim about one letter or signals absurdity.
- [`MindBody.Token`](../PhilLib/Mind/Identity.lean#L30) · Every mental subject is a physical particular.
- [`Reliability.Token`](../PhilLib/Epistemology/Reliability.lean#L18) · A process token carries features used for classification and the truth value of its output.

**distinct**  FormalGame uses a signed letter or absurdity. Reliability records features and output correctness. MindBody states that every mental subject is material.

A proof token needs a production event and correctness criterion to supply reliability data. Subject materiality is a claim about the whole inventory.

<a id="name-Total"></a>

### `Total`

- [`Distribution.Total`](../PhilLib/Ethics/Distribution.lean#L33) · Strict preference for the allocation with greater total welfare.
- [`Population.Total`](../PhilLib/Ethics/Population.lean#L31) · Compare populations by aggregate welfare alone.
- [`Science.Mediation.Total`](../PhilLib/Science/Mediation.lean#L32) · At least one unit has a nonzero total contrast.

**mixed**  Distribution and Population compare welfare sums for two people and positive-sized populations respectively. Mediation detects a difference between intervention response functions.

Map an allocation to size two and summed welfare to preserve strict total comparisons. The summary loses individual shares. A causal contrast supplies no welfare scale.

- [The aggregate preserves total comparisons while forgetting who receives the goods.](../PhilLibTest/NamesLater.lean#L60)

<a id="name-Tracks"></a>

### `Tracks`

- [`Language.Transmission.Tracks`](../PhilLib/Language/Transmission.lean#L130) · Test a term's actual designations against its alleged dubbings and borrowings.
- [`Tracking.Tracks`](../PhilLib/Epistemology/Tracking.lean#L34) · Truth and belief at actuality together with sensitivity and adherence.

**distinct**  Transmission tests actual designations against a history of dubbing and borrowing. Tracking requires actual truth and belief plus sensitivity and adherence.

A history of names would need a target proposition, beliefs and a closeness ranking before epistemic tracking could be tested. Reference preservation supplies none of the counterfactual clauses.

<a id="name-Transfer"></a>

### `Transfer`

- [`ChineseRoom.Transfer`](../PhilLib/Mind/ChineseRoom.lean#L143) · The contested inference in Searle's response to reply I. Once everything is internalized, understanding by the system would require it of the operator.
- [`Nicod.Transfer`](../PhilLib/Science/NicodDirect.lean#L20) · Close an arbitrary support rule under pointwise equivalent presentations.
- [`Skepticism.Transfer`](../PhilLib/Epistemology/Skepticism.lean#L42) · Transfer permits a change of context between the two premises and the conclusion.
- [`Title.Transfer`](../PhilLib/Politics/Entitlement.lean#L18) · A reported transfer records the grantor, recipient and a certificate for the local transactional conditions, excluding the prior title check.

**distinct**  ChineseRoom transfers understanding from system to operator after internalization. Nicod closes a rule under equivalent hypotheses. Skepticism changes analysis across modus ponens. Title records a licensed or unlicensed transaction.

Preserve the attribution level, equivalence test, premise and conclusion contexts, or grantor and recipient respectively. A transaction certificate leaves prior title open.

<a id="name-Twins"></a>

### `Twins`

- [`Evidence.Twins`](../PhilLib/Epistemology/Evidence.lean#L82) · The chosen description agrees across two cases, yet something known in the first case is false in the other. A knowledge-inclusive base precludes this.
- [`Language.Externalism.Twins`](../PhilLib/Language/Externalism.lean#L29) · Narrow duplicates differ in extension.

**forward**  Evidence requires knowledge in one case and falsity in a mental duplicate. Externalism requires different extensions at equal narrow states.

Use the mental description as state and the full truth profile as extension. Factivity gives an extension difference. An extension difference alone need involve no known proposition.

- [Taking the truth profile as extension uses factivity to obtain an actual difference.](../PhilLibTest/NamesLater.lean#L68)
- [Even a real difference in truth profiles can go entirely unknown.](../PhilLibTest/NamesLater.lean#L78)

<a id="name-Uniform"></a>

### `Uniform`

- [`Dependence.Uniform`](../PhilLib/Metaphysics/Dependence.lean#L28) · A single individual fills the role in every world containing the dependent.
- [`Exclusion.Uniform`](../PhilLib/Mind/Exclusion.lean#L79) · For each case, the same proposed mental kind is sufficient throughout the entire family.
- [`Language.ProjectionOrders.Uniform`](../PhilLib/Language/ProjectionOrders.lean#L73) · A single order must pass the dynamic test on the entire context.
- [`Language.RevisionTruth.Uniform`](../PhilLib/Language/RevisionTruth.lean#L68) · Both verdict and finite bound are common to all starting hypotheses.
- [`Prevention.Uniform`](../PhilLib/Religion/Prevention.lean#L32) · One and the same kind of cost attends every prevention plan.

**mixed**  Dependence fixes an individual across relevant worlds. Exclusion fixes a sufficient mental kind across cases. ProjectionOrders fixes an order across context. RevisionTruth fixes a bound and verdict across starts. Prevention fixes a cost category across available plans.

Reuse the common-witness quantifier pattern only with the original restrictions on existence, cases, context, run stages or availability. A different witness per index weakens the requirement.

- [On available plans, one common cost and a cost per plan reproduce uniform and generic dependence.](../PhilLibTest/NamesLater.lean#L286)

<a id="name-UniqueAt"></a>

### `UniqueAt`

- [`Counterpart.UniqueAt`](../PhilLib/Metaphysics/Counterpart.lean#L105) · A fixed target world has at most one candidate for this subject.
- [`PersonalIdentity.UniqueAt`](../PhilLib/Metaphysics/PersonalIdentity.lean#L107) · Local uniqueness compares only other continuers of x at the date of y.

**conditional**  Counterpart requires at most one candidate in a target world. PersonalIdentity requires a specified continuer and uniqueness at its date.

Represent the target world by exactly the stages at that date and retain the proposed continuation edge. The local tests then agree without importing counterpart laws or assuming every date is occupied.

- [At a world representing a date, the proposed edge supplies the missing existence clause.](../PhilLibTest/NamesLater.lean#L93)

<a id="name-Use"></a>

### `Use`

- [`Language.Externalism.Water.Use`](../PhilLib/Language/Externalism.lean#L148) · Two uses of a kind term in 1750, before local chemical identification.
- [`Language.GodelSchmidt.Use`](../PhilLib/Language/GodelSchmidt.lean#L28) · Three occasions of using the name, ordered from the initial naming to the learner.

**distinct**  Water pairs Earth and Twin Earth uses before chemical identification. GodelSchmidt distinguishes a baptism, a teacher and a learner.

Specify whether uses are paired environmental duplicates or successive links of a naming chain. Cross-environment comparison supplies no borrowing order.

<a id="name-Valid"></a>

### `Valid`

- [`Title.Valid`](../PhilLib/Politics/Entitlement.lean#L88) · The record supports that person's entitlement.
- [`Valid`](../PhilLib/Logic/Basic.lean#L23) · Truth at every world.

**distinct**  Title checks entitlement of the terminal holder under a particular record. Logical validity requires truth throughout the world type.

A predicate of valid histories can itself be tested globally. One valid history does not license a universal verdict over records. The universe of the world type is independent of the issue of its inhabitation.

<a id="name-Validates"></a>

### `Validates`

- [`CK.Validates`](../PhilLib/Logic/ConditionalCalculus.lean#L124) · All derivations in the chosen extension hold for every valuation on this selection.
- [`Modal.Validates`](../PhilLib/Logic/ModalSystems.lean#L97) · All theorems hold globally under every valuation on the frame.

**distinct**  CK quantifies over theorems of a conditional extension on a selection function. Modal quantifies over theorems of a normal system on an accessibility relation.

Preserve valuation and global truth quantifiers. Moving a validation result requires translating formulas, preserving evaluation and relating the two derivation systems.

<a id="name-Variation"></a>

### `Variation`

- [`Inventory.Variation`](../PhilLib/Metaphysics/Actualism.lean#L55) · Some object is absent at one index but present at another.
- [`Language.Externalism.Variation`](../PhilLib/Language/Externalism.lean#L33) · Narrow duplicates differ in meaning.

**distinct**  Inventory detects an object missing at one world and present elsewhere. Externalism detects different meanings at equal narrow states.

Supply a domain predicate for novelty or two readouts for semantic variation. Semantic differences need no change in the stock of individuals.

<a id="name-Viable"></a>

### `Viable`

- [`SocialChoice.Sen.RightsScope.Viable`](../PhilLib/Ethics/RightsScope.lean#L31) · Every nonempty menu has some member that no other member defeats.
- [`UniversalLaw.Viable`](../PhilLib/Ethics/UniversalLaw.lean#L18) · The means to the end remains effective for those who adopt universally.

**distinct**  RightsScope requires an undefeated member in each nonempty menu. UniversalLaw requires effectiveness for each triggered agent under universal adoption.

Distinguish the existential choice within a menu from the universal test over adopters. With no triggers the latter has no instances to check.

<a id="name-Weak"></a>

### `Weak`

- [`Language.Implicature.Weak`](../PhilLib/Language/Implicature.lean#L48) · The speaker lacks belief in a stronger alternative.
- [`Ravens.Scope.Weak`](../PhilLib/Science/RavenScope.lean#L19) · Nicod's positive clause and exclusion of counterexamples, with contraposition.
- [`Supervenience.Weak`](../PhilLib/Mind/Supervenience.lean#L14) · Physical duplicates within a world must be mental duplicates.

**distinct**  Implicature withholds belief in a stronger alternative. RavenScope combines positive support, contraposition invariance and exclusion of counterexamples. Supervenience compares duplicates within each world.

Check the appropriate comparison independently. Nonbelief leaves the opposite belief open, support rules need their own hypothesis semantics and within-world agreement leaves cross-world variation open.

<a id="name-Wins"></a>

### `Wins`

- [`Abduction.Wins`](../PhilLib/Science/Abduction.lean#L32) · A unique explanatory winner must strictly outrank every live rival.
- [`SocialChoice.Wins`](../PhilLib/Social/Arrow.lean#L103) · Decisiveness with all outsiders opposed on this particular pair.

**distinct**  Abduction requires a live candidate strictly ahead of every live rival. SocialChoice tests coalition decisiveness on a pair across profiles with exactly that coalition in favor.

Fix the live set and merit score for explanatory choice. A social result also needs a welfare rule and the specified pattern of individual rankings.

<a id="name-World"></a>

### `World`

- [`Agreement.Original.World`](../PhilLib/Epistemology/Agreement.lean#L297) · Aumann (1976, p. 1237) uses four equally likely states.
- [`Deontic.Chisholm.World`](../PhilLib/Ethics/Obligation.lean#L43) · The first coordinate records going and the second records telling.
- [`FalseLemmas.Cities.World`](../PhilLib/Epistemology/FalseLemmas.lean#L246) · Driving a rented Ford does not logically preclude owning another Ford.
- [`FalseLemmas.Job.World`](../PhilLib/Epistemology/FalseLemmas.lean#L55) · A hiring outcome and the number of coins in each candidate's pocket.
- [`Gettier.Ford.World`](../PhilLib/Epistemology/Gettier.lean#L99) · Jones owns a Ford, Brown happens to be in Barcelona, or neither holds.
- [`Ravens.World`](../PhilLib/Science/Ravens.lean#L237) · A possible sample consisting of two ordered objects.
- [`Tracking.Zoo.World`](../PhilLib/Epistemology/Tracking.lean#L68) · Four situations distinguished by species and possible disguises.

**mixed**  Agreement uses four prior states. Chisholm pairs going and telling. Cities records ownership, rental and location. Job records hiring and coins. Ford compresses the disjunction to three cases. Ravens pairs sample objects. Zoo distinguishes four animal appearances or species.

Map Cities to Ford by prioritizing ownership, then Barcelona, then neither. This preserves that disjunction while dropping rental and other locations. Other transfers must respect the relevant prior, obligations, hiring facts, sampling or similarity order.

- [The Ford reduction preserves the disjunction but can lose the Barcelona fact itself.](../PhilLibTest/NamesLater.lean#L105)

<a id="name-access"></a>

### `access`

- [`Histories.access`](../PhilLib/Action/Histories.lean#L24) · Alternative histories agree on both fixed components.
- [`Tense.access`](../PhilLib/Logic/Tense.lean#L63) · Use the same ordering for both directions.

**conditional**  Histories relates histories with matching past and law. Tense keeps the supplied relation for the future and reverses it for the past.

With history access as the input relation both directions coincide by symmetry. Treating this equivalence as temporal precedence would require separate justification.

- [Reversal cannot distinguish temporal directions when the input is agreement on past and law.](../PhilLibTest/NamesLater.lean#L118)

<a id="name-assertion"></a>

### `assertion`

- [`Language.Projection.assertion`](../PhilLib/Language/Projection.lean#L22) · A total assertion in the classical metalanguage.
- [`MoralClaims.assertion`](../PhilLib/Metaethics/Partial.lean#L84) · A propositional practice with a single verdict varying by stance.

**distinct**  Projection builds disjoint positive and negative supports from a proposition and its negation. MoralClaims constructs speech with a single item and optional Boolean verdicts at two stances.

Evaluate the speech at a stance and require a present verdict before using a total assertion. An absent verdict would otherwise be collapsed into a classical answer.

<a id="name-atom"></a>

### `atom`

- [`Credence.atom`](../PhilLib/Epistemology/Credence.lean#L129) · The event that this very possibility obtains.
- [`FO.Free.atom`](../PhilLib/Logic/Free.lean#L26) · P gives the classical outer verdict and definedness covers every argument.

**distinct**  Credence returns the singleton event of a given possibility. Free logic assigns supports for a predication according to argument definedness and the selected policy.

A singleton test uses decidable equality. Neither a choice of denotation policy nor undefined predication is encoded in this event.

<a id="name-biased"></a>

### `biased`

- [`Agreement.Example.biased`](../PhilLib/Epistemology/Agreement.lean#L270) · The favored state has twice the mass of its alternative.
- [`Epistemology.biased`](../PhilLib/Epistemology/KnowledgeBelief.lean#L76) · Everyone takes the true-labeled world as the only doxastic alternative.

**distinct**  Agreement gives the favored Boolean state twice the weight of its rival, with both weights positive. Epistemology admits only the true state as a belief alternative.

Selecting maximizers with true favored would reproduce the relation. Selecting all positive-weight states would retain false as well. The relation alone does not specify odds.

- [The disfavored state retains prior mass while the biased belief relation excludes it.](../PhilLibTest/NamesLater.lean#L125)

<a id="name-byRank"></a>

### `byRank`

- [`Closeness.byRank`](../PhilLib/Logic/Limit.lean#L83) · Lower natural numbers represent closer worlds.
- [`SocialChoice.byRank`](../PhilLib/Ethics/SocialChoice.lean#L67) · A lower numerical rank represents a strictly better alternative.

**exact**  Closeness produces a weak total preorder from the row at a base world. SocialChoice uses a strict comparison of numerical ranks.

Fix the same row. Strict preference is the asymmetric part of closeness and weak closeness is absence of reverse preference. Both conversions retain ties and neither recovers rank magnitudes.

- [Taking the strict part at one base point retains ties as mutual weak comparisons.](../PhilLibTest/NamesLater.lean#L130)

<a id="name-cell"></a>

### `cell`

- [`Epistemology.BeliefScope.cell`](../PhilLib/Epistemology/BeliefScope.lean#L27) · Worlds sharing the same set of doxastic alternatives.
- [`Ravens.cell`](../PhilLib/Science/Ravens.lean#L252) · Counts in the four cells defined by the actual hypothesis and observation.

**distinct**  BeliefScope compares two worlds by equality of their entire belief neighborhoods. Ravens looks up a count by hypothesis and evidence bits.

Choose a sampling scheme and two predicates to obtain a contingency table. Equal doxastic neighborhoods supply no frequencies.

<a id="name-chain"></a>

### `chain`

- [`CK.chain`](../PhilLib/Logic/ConditionalCalculus.lean#L38) · A curried implication from a finite list of premises.
- [`Cosmological.chain`](../PhilLib/Religion/Cosmological.lean#L80) · The natural order as a transitive explanatory relation with arbitrary dates and with positive indices contingent.
- [`IPC.chain`](../PhilLib/Logic/Intuitionistic.lean#L171) · The four-stage chain has proper information growth.

**distinct**  CK folds implications over a finite premise list. Cosmological uses strict natural order for explanation with arbitrary dates. IPC orders four information stages reflexively.

Preserve the direction and reflexivity of each relation. A curried formula has no built-in order of temporal, explanatory or informational growth.

<a id="name-claim"></a>

### `claim`

- [`FalseLemmas.Cities.claim`](../PhilLib/Epistemology/FalseLemmas.lean#L255) · Each accepted disjunction has the same ownership disjunct.
- [`MethodTracking.claim`](../PhilLib/Epistemology/MethodTracking.lean#L80) · The claim holds exactly at the actual world.

**distinct**  Cities evaluates Ford ownership or being in the named location. MethodTracking selects only the distinguished point of an option type.

To preserve truth by a world map, the preimage of the distinguished point must equal the chosen disjunction. Belief, method and deduction data still need their own maps.

<a id="name-complement"></a>

### `complement`

- [`BeliefRevision.complement`](../PhilLib/Epistemology/BeliefRevision.lean#L25) · The event in which a proposition fails.
- [`Confirmation.complement`](../PhilLib/Science/Confirmation.lean#L85) · Replacing H by its complement preserves the domain of admissible tables.

**conditional**  BeliefRevision negates a proposition pointwise. Confirmation exchanges hypothesis and rival rows while preserving the evidence column and table admissibility.

Interpret the rows as the truth and falsity cases of the same proposition, keeping evidence fixed. Complement then commutes with reading the row counts, without reconstructing any worlds.

- [Read both evidence counts for the row selected by a proposition at a given world.](../PhilLibTest/NamesLater.lean#L142)

<a id="name-conclusion"></a>

### `conclusion`

- [`FalseLemmas.Job.conclusion`](../PhilLib/Epistemology/FalseLemmas.lean#L63) · The successful applicant has ten coins.
- [`Gettier.Ford.conclusion`](../PhilLib/Epistemology/Gettier.lean#L118) · The disjunction of Ford ownership and the Barcelona alternative.

**distinct**  Job counts the coins of whoever is hired. Ford states an ownership or location disjunction in a different space.

Reusing a false-lemma argument requires checking the specific premise, entailment and accidental truth of each conclusion separately.

<a id="name-condition"></a>

### `condition`

- [`Credence.condition`](../PhilLib/Epistemology/Conditionalization.lean#L36) · An update in units of the evidence price.
- [`Modal.condition`](../PhilLib/Logic/ModalSystems.lean#L39) · The matching structural conditions on accessibility.

**distinct**  Credence constructs a new book with prices for intersections scaled by a positive evidence price. Modal selects a property of a frame for an axiom schema.

A successful update requires a positive quote. A frame correspondence needs an accessibility relation and the relevant schema. Neither operation tests the other.

<a id="name-constant"></a>

### `constant`

- [`MethodTracking.constant`](../PhilLib/Epistemology/MethodTracking.lean#L43) · Designate a method used at every world.
- [`MoralClaims.constant`](../PhilLib/Metaethics/Realism.lean#L90) · A fully factual, successful report independent of standards.

**distinct**  MethodTracking marks a method as used at every world in an arbitrary tracking scene. MoralClaims gives a uniformly positive factual report across stances.

Unrestricted method use retains the original variation in beliefs and truth. A constant verdict does not describe which method produced it.

<a id="name-contest"></a>

### `contest`

- [`Abduction.contest`](../PhilLib/Science/Abduction.lean#L75) · One candidate requires a false hidden answer. The other requires the correct answer. Both accommodate the recorded data.
- [`Evil.contest`](../PhilLib/Religion/Indifference.lean#L68) · Theism gives equal weight to observation and nonobservation. The two competitors independently favor or disfavor the observation.

**distinct**  Abduction scores two theories that fit the observations but disagree on a hidden answer. Evil sets observation weights for theism, indifference and a residual block.

To relate the examples specify how likelihoods generate merit and which rivals are pooled. A two-candidate merit ranking gives no residual weight.

<a id="name-context"></a>

### `context`

- [`ManyValued.Sequent.context`](../PhilLib/Logic/SupportSemantics.lean#L22) · List order and multiplicity are irrelevant for this premise semantics.
- [`Skepticism.context`](../PhilLib/Epistemology/Skepticism.lean#L25) · Raising alternatives leaves belief and normal support unchanged.

**distinct**  Sequent context is membership in a list of premises. Skepticism extends relevance by context while retaining belief and normal support.

Use premise membership for satisfaction and a policy index for alternative selection. Adding premises and adding relevant worlds affect different arguments of an inference.

<a id="name-date"></a>

### `date`

- [`PersonalIdentity.DelayedSplit.date`](../PhilLib/Metaphysics/PersonalIdentity.lean#L240) · The two rival continuers share the final date.
- [`PersonalIdentity.Split.date`](../PhilLib/Metaphysics/PersonalIdentity.lean#L138) · The initial stage precedes both continuers by one time step.
- [`Theseus.date`](../PhilLib/Metaphysics/Theseus.lean#L44) · The second hull is observed alongside the fully repaired vessel.

**mixed**  Split places rivals at date one. DelayedSplit puts them at two after a middle stage. Theseus dates service by repairs and any reconstructed hull alongside the final service stage.

A one-repair rebuild can match the immediate split chronology, and two repairs the delayed one. Equal dates alone never identify rivals or transfer psychological or material continuity.

- [A date-preserving map from fission to a rebuild can send a branch outside repair continuity.](../PhilLibTest/NamesLater.lean#L151)

<a id="name-delayed"></a>

### `delayed`

- [`Time.Examples.delayed`](../PhilLib/Logic/Time.lean#L328) · Both histories visit the same next node before diverging.
- [`Witnesses.delayed`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L86) · On a chain the only candidate becomes verifiable one stage late.

**distinct**  Time gives two paths with a common first future node before branching. Witnesses makes a single candidate verifiable from stage one on a four-point chain.

Distinguish the shared initial segment of histories from the onset of persistent verification. A common future event need have no evidential significance.

<a id="name-denote"></a>

### `denote`

- [`Language.Character.denote`](../PhilLib/Language/Character.lean#L23) · Extensional evaluation forgets how the contribution was presented.
- [`Language.Venus.denote`](../PhilLib/Language/Reference.lean#L44) · Two modes of presentation refer to the same object in a one-object Venus model.

**lossy**  Character sends a contribution to a world-indexed bearer. Venus sends two guises to one object despite different recognition verdicts.

Lift the Venus referent to an object contribution. Its constant denotation reproduces reference in every circumstance while losing the guise needed to recover recognition.

- [Encoding the referent as an object loses exactly the guise distinction used in recognition.](../PhilLibTest/NamesLater.lean#L169)

<a id="name-direct"></a>

### `direct`

- [`Causation.Examples.direct`](../PhilLib/Metaphysics/Causation.lean#L141) · Only the candidate input controls the outcome.
- [`Science.direct`](../PhilLib/Science/Intervention.lean#L31) · Two models give identical observations on the same background states.

**conditional**  The causal situation fixes both actual inputs at true and copies the first input to the outcome. The science model copies the background to treatment and treatment to outcome.

Use asModel with the second input as background to compare interventions. All treatment responses coincide. Natural treatments and observations disagree at false background.

- [Fixing the treatment equation preserves each intervention but changes natural observations.](../PhilLibTest/NamesLater.lean#L176)

<a id="name-embed"></a>

### `embed`

- [`Relevance.embed`](../PhilLib/Logic/Paraconsistency.lean#L146) · Include the first-degree fragment without reinterpreting its Boolean connectives.
- [`Semantics.Translation.embed`](../PhilLib/Foundations/Reflection.lean#L77) · The extension leaves the old letters and the underlying models unchanged.
- [`SocialChoice.Weak.embed`](../PhilLib/Social/WeakArrow.lean#L37) · Regard a strict report as a weak one without ties.

**mixed**  A fragment inclusion, a translation adding a letter and a strict ballot viewed as weak act on different data.

For each map check separately what a reduct recovers and whether new target objects have preimages.

- [The syntax maps each miss expressions for different syntactic reasons.](../PhilLibTest/NamesLast.lean#L167)

<a id="name-eval"></a>

### `eval`

- [`CK.eval`](../PhilLib/Logic/ConditionalCalculus.lean#L25) · Nested conditionals can supply both the antecedent and the consequent.
- [`FO.eval`](../PhilLib/Logic/FirstOrder.lean#L60) · Standard unrestricted evaluation. Impose Nonempty D for the usual nonempty convention.
- [`LTL.eval`](../PhilLib/Logic/LinearTime.lean#L59) · The atomic stream may have arbitrary values outside the horizon.
- [`Language.Monadic.eval`](../PhilLib/Language/DescriptionSyntax.lean#L32) · Interpret formulas by structural recursion, with genuine identity as equality.
- [`Language.Projection.eval`](../PhilLib/Language/ProjectionSyntax.lean#L27) · Evaluate one formula at a valuation of its atoms.
- [`ManyValued.eval`](../PhilLib/Logic/ManyValued.lean#L52) · Negation interchanges support. Conjunction meets positive information and joins negative information. Disjunction does the dual operation.
- [`Modal.eval`](../PhilLib/Logic/ProofSystem.lean#L32) · Interpret the syntactic box using the semantic Box operator.
- [`Relevance.eval`](../PhilLib/Logic/Relevance.lean#L35) · Evaluate on arbitrary sites, including non-normal ones.
- [`Tense.eval`](../PhilLib/Logic/Tense.lean#L72) · Interpret nested changes of direction at their successive instants.

**mixed**  First-order and monadic satisfaction use assignments. Modal, conditional, temporal and relevance clauses read different frames. Support-based evaluators return finer values than positive truth.

Compare the monadic fragment by restricting relations and translating syntax. Crossing other languages also needs a connective interpretation and a designated-value policy.

- [Forgetting the binary predicates works even under nested quantifiers.](../PhilLibTest/NamesLast.lean#L16)

<a id="name-extend"></a>

### `extend`

- [`FO.extend`](../PhilLib/Logic/FirstOrder.lean#L42) · Extend a variable environment with the bound object.
- [`FregeStep.extend`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L48) · Extend a function between the remainders by sending one distinguished point to the other.
- [`Language.Monadic.extend`](../PhilLib/Language/DescriptionSyntax.lean#L27) · Add the witness for a freshly bound variable to a variable assignment.
- [`Population.extend`](../PhilLib/Ethics/Population.lean#L64) · Append one life without changing any existing welfare.
- [`Ravens.Scope.extend`](../PhilLib/Science/RavenScope.lean#L27) · Support every matching pair, plus any satisfying observation selected by S.
- [`SocialChoice.Ballot.extend`](../PhilLib/Social/Range.lean#L23) · Rank eligible candidates first, filling out the complement with a given ballot.

**mixed**  Two assignment extensions introduce a variable at none. The other operations enlarge a map, population, confirmation rule or ballot.

Use the common Option convention only for the two binders. Extending an order off a subset requires additional ranking data.

- [Both binders reserve exactly the same place for the new witness.](../PhilLibTest/NamesLast.lean#L10)

<a id="name-fixed"></a>

### `fixed`

- [`FolkTheory.fixed`](../PhilLib/Mind/Elimination.lean#L67) · A uniquely fixed referent, with recognition of that kind left open.
- [`Science.Mediation.fixed`](../PhilLib/Science/Mediation.lean#L28) · Intervene on the mediator, keeping the same value for both treatments.
- [`Supervenience.Profile.fixed`](../PhilLib/Mind/Global.lean#L106) · Compare whole profiles while keeping individual labels fixed.

**distinct**  Fixing a recognitional parameter, holding a mediator constant and testing global supervenience on fixed data play different roles.

Distinguish a model constructor from a predicate on profiles. Holding a mediator fixed also specifies which structural equation is bypassed.

<a id="name-fork"></a>

### `fork`

- [`IPC.fork`](../PhilLib/Logic/Intuitionistic.lean#L178) · Three incompatible continuations above the initial stage.
- [`PersonalIdentity.FissionScope.Skipped.fork`](../PhilLib/Metaphysics/FissionScope.lean#L400) · The first stage connects to both later stages, which have no link between them.
- [`PersonalIdentity.Split.fork`](../PhilLib/Metaphysics/PersonalIdentity.lean#L143) · The initial stage connects to both continuers.
- [`Time.Examples.fork`](../PhilLib/Logic/Time.lean#L300) · Two mutually incomparable future leaves, one per history.

**mixed**  A reflexive Kripke frame, two branching continuity diagrams and a temporal cone all depict alternatives.

Compare immediate successors after specifying stages and edge closure. Reflexive reachability would introduce self-links absent from the split diagrams.

- [The split diagrams agree up to relabeling, but reflexive forcing adds loops.](../PhilLibTest/NamesLast.lean#L183)

<a id="name-holds"></a>

### `holds`

- [`FO.holds`](../PhilLib/Logic/FirstOrder.lean#L63) · Satisfaction for closed formulas on a fixed carrier.
- [`Language.Monadic.holds`](../PhilLib/Language/DescriptionSyntax.lean#L43) · Satisfaction by unary relations on a fixed domain, which may be empty.
- [`Ravens.Law.holds`](../PhilLib/Science/Ravens.lean#L24) · Evaluate the material conditional at a single object.

**mixed**  Two notions of sentence satisfaction close an empty assignment. A raven law instead tests an instance of a material conditional.

Translate a monadic sentence and forget unused relations. Turn a law into a sentence only after specifying a domain and quantification.

- [Closing the assignment does not introduce a domain inhabitant.](../PhilLibTest/NamesLast.lean#L22)

<a id="name-input"></a>

### `input`

- [`Language.FixedPointTruth.input`](../PhilLib/Language/FixedPointTruth.lean#L106) · Ground atoms are settled. A truth ascription consults the current approximation.
- [`Language.ProjectionOrders.input`](../PhilLib/Language/ProjectionOrders.lean#L50) · Present a pair of values to the atomic conjunction.

**distinct**  Truth iteration combines ground information with a candidate valuation. Projection order selects one of two inputs at a point.

Keep the ground and name tags separate from the Boolean position selector.

<a id="name-join"></a>

### `join`

- [`IPC.join`](../PhilLib/Logic/Goedel.lean#L24) · Classical disjunction in the implication and falsity basis.
- [`Semantics.Alignment.join`](../PhilLib/Foundations/Alignment.lean#L92) · Alignments compose only along cases with the same middle description.

**distinct**  The IPC helper encodes classical disjunction in modal syntax. Alignment composition forms pairs matching at an intermediate object.

Interpret disjunction through evaluation. Compose comparisons through equality of the actual intermediate readings.

<a id="name-joint"></a>

### `joint`

- [`Causation.Examples.joint`](../PhilLib/Metaphysics/Causation.lean#L139) · Both active inputs are needed to produce the outcome.
- [`Comparison.joint`](../PhilLib/Logic/MinimalConflict.lean#L18) · All members of the indexed family hold at this model.
- [`Supervenience.Profile.joint`](../PhilLib/Mind/Global.lean#L108) · Require both within-world and fixed-label global supervenience.

**mixed**  An example of conjunctive causation is a situation. A comparison tests every indexed premise and the supervenience profile tests two constraints.

A Boolean index can package exactly the two profile constraints. Causal contribution requires the separate response table.

- [A two-premise family can represent the joint test without equating its conjuncts.](../PhilLibTest/NamesLast.lean#L28)

<a id="name-link"></a>

### `link`

- [`Initiation.link`](../PhilLib/Action/Initiation.lean#L18) · Restriction to links between events.
- [`PersonalIdentity.DelayedSplit.link`](../PhilLib/Metaphysics/PersonalIdentity.lean#L246) · The original connects directly to a later rival as well as the middle stage.

**distinct**  Initiation extracts production from events. Delayed fission lists particular continuity links between stages.

A shared binary relation type leaves production, continuity and their transitive closures unspecified.

<a id="name-loan"></a>

### `loan`

- [`Art.loan`](../PhilLib/Aesthetics/Standing.lean#L50) · A first work and an object that a stranger intends to exhibit in the same way.
- [`UniversalLaw.loan`](../PhilLib/Ethics/UniversalLaw.lean#L39) · Promising falsely in need succeeds only while at least one member of the relevant class keeps promises and thereby sustains trust.

**distinct**  A test archive for art classification and a maxim about borrowing supply different objects of assessment.

Specify agents, adoption and circumstances before applying a maxim. Archive scores supply none of these.

<a id="name-mass"></a>

### `mass`

- [`Agreement.mass`](../PhilLib/Epistemology/Agreement.lean#L52) · Sum the given weights on the states passing the test.
- [`Newcomb.Row.mass`](../PhilLib/Decision/Newcomb.lean#L38) · The total count of observations in one row.

**exact**  Full-event mass on two distinct Boolean cells sums the counts in a Newcomb row.

Enumerate full then empty once each and use the row counts as weights. Equality concerns the total only and needs no positive denominator.

- [Summing a row counts both cells exactly once, including the zero row.](../PhilLibTest/NamesLast.lean#L35)

<a id="name-meet"></a>

### `meet`

- [`Credence.meet`](../PhilLib/Epistemology/Credence.lean#L41) · Joint occurrence.
- [`IPC.meet`](../PhilLib/Logic/Goedel.lean#L20) · Classical conjunction in the implication and falsity basis.

**conditional**  An intersection of decidable events can represent classical conjunction encoded in modal implication and falsity.

Read both modal operands by their truth events at the same points. This comparison uses classical evaluation and says nothing about proof syntax.

- [Classical evaluation turns this encoding into intersection of the represented events.](../PhilLibTest/NamesLast.lean#L41)

<a id="name-negate"></a>

### `negate`

- [`Language.Projection.negate`](../PhilLib/Language/ProjectionSyntax.lean#L23) · Presupposition-preserving negation exchanges the two kinds of support.
- [`ManyValued.Value.negate`](../PhilLib/Logic/ManyValued.lean#L21) · Negation exchanges the two support conditions.

**forward**  Swapping the two supports commutes with forgetting the disjointness proof of partial truth.

The reverse construction requires disjointness. A value supported both positively and negatively has no partial preimage.

- [Negation commutes with encoding but a glut cannot come from a partial truth.](../PhilLibTest/NamesLast.lean#L50)

<a id="name-observe"></a>

### `observe`

- [`Agreement.observe`](../PhilLib/Epistemology/Agreement.lean#L32) · Two worlds are epistemic alternatives exactly when the observations agree.
- [`Science.observe`](../PhilLib/Science/Intervention.lean#L20) · The complete record of natural observations.

**distinct**  A signal induces an equivalence partition. Observation in a structural model returns the realized treatment and response.

An observed pair may serve as a signal with decidable equality. Its cells alone cannot specify responses to interventions.

<a id="name-pair"></a>

### `pair`

- [`Essence.pair`](../PhilLib/Metaphysics/Essence.lean#L152) · The two switches vary singleton availability and the verdict on membership independently. False denotes the individual or membership. True denotes the set or containment.
- [`Evidence.pair`](../PhilLib/Epistemology/Evidence.lean#L86) · A minimal pair with one varying proposition. The evidence assignment is left free.
- [`Initiation.pair`](../PhilLib/Action/Initiation.lean#L57) · The earlier event is false and the target is true. Vary the direct agent and event inputs to the target independently.
- [`Language.Externalism.pair`](../PhilLib/Language/Externalism.lean#L72) · Agreement of narrow state leaves open how meaning and extension vary.
- [`Language.Monadic.pair`](../PhilLib/Language/FirstOrderBridge.lean#L77) · The binary formula Rxy with its arguments in the indicated order.
- [`Language.ProjectionOrders.pair`](../PhilLib/Language/ProjectionOrders.lean#L53) · The order parameter chooses which atom goes first.

**mixed**  Several constructors build small models of essence, evidence, agency or externalism. The two syntactic constructors form a binary predication or an ordered conjunction.

Compare models through named observables. Predicate arity and evaluation order require different syntax maps.

- [Aligning extension with truth still leaves the narrow-state test for meaning open.](../PhilLibTest/NamesLast.lean#L205)

<a id="name-paired"></a>

### `paired`

- [`Language.MaterialInference.paired`](../PhilLib/Language/MaterialInference.lean#L81) · Add the single rule from a and b together to c.
- [`Standards.paired`](../PhilLib/Epistemology/Standards.lean#L127) · Two cases, one proposition and one sampled token in each case. Vary the evidence and the other observations independently of the current truth.

**distinct**  One practice requires two premises to license a conclusion. A standards bridge uses a pair of mental duplicates with process samples.

Identify a premise language and a sampling rule before linking inferential license to an evidential classification.

<a id="name-part"></a>

### `part`

- [`ConditionalChoice.part`](../PhilLib/Decision/ConditionalChoice.lean#L73) · Row payoff after an intervention.
- [`Mereology.BinaryParts.part`](../PhilLib/Metaphysics/BinaryParts.lean#L18) · Longer addresses denote finer regions.
- [`Mereology.Regions.part`](../PhilLib/Metaphysics/Atomism.lean#L107) · Parthood by inclusion of inhabited regions of natural numbers.

**mixed**  One numerical summand belongs to a decision calculation. Prefix containment and inclusion are two mereological orders.

An order embedding between address and region models must preserve orientation and the chosen regions. Arithmetic decomposition has no such order built in.

- [Mapping an address to the tail at its depth preserves inclusion but collapses siblings.](../PhilLibTest/NamesLast.lean#L216)

<a id="name-payout"></a>

### `payout`

- [`Credence.payout`](../PhilLib/Epistemology/DutchBook.lean#L24) · Total amount paid out by tickets when the possibility w obtains.
- [`Newcomb.payout`](../PhilLib/Decision/Newcomb.lean#L239) · Predicting one box puts the prize in the opaque box. Taking both adds the visible bonus regardless of the forecast.

**distinct**  A book pays a scaled sum across bets. A Newcomb payoff depends on a forecast and a chosen act.

A comparison needs a coding of bets by acts, an account of box contents and a common unit of payment.

<a id="name-pool"></a>

### `pool`

- [`Decision.pool`](../PhilLib/Decision/Lottery.lean#L31) · Concatenation mixes in proportion to the original numbers of tickets.
- [`Design.pool`](../PhilLib/Religion/Design.lean#L21) · The disjoint union of two alternative causes.

**conditional**  Concatenating binary lottery tickets adds success and failure counts in the same way as pooling blocks.

Forget ticket order and count both outcomes with multiplicity. The block summary cannot recover the original sequence.

- [The count abstraction commutes with pooling, even when ticket order differs.](../PhilLibTest/NamesLast.lean#L68)

<a id="name-possible"></a>

### `possible`

- [`Deontic.possible`](../PhilLib/Ethics/Control.lean#L18) · The union of the outcome sets of available choices.
- [`Modal.possible`](../PhilLib/Logic/ModalSystems.lean#L19) · The diamond abbreviation in the existing modal language.

**lossy**  Taking the union of action outcomes supplies a frame for evaluating modal possibility but forgets which alternatives belong to one choice.

A diamond needs only one reachable witness. Guaranteeing the same proposition requires a nonempty action cell entirely inside it.

- [No seriality or power to choose the particular outcome is needed for possibility.](../PhilLibTest/NamesLast.lean#L75)
- [Identical modal frames can hide opposite verdicts about the power to guarantee a goal.](../PhilLibTest/NamesLast.lean#L83)

<a id="name-prediction"></a>

### `prediction`

- [`CausalKnowledge.prediction`](../PhilLib/Epistemology/CausalKnowledge.lean#L153) · A prior intention at the middle node causes both the later event and the subject's earlier belief. The event need not cause its own prediction.
- [`Explanation.prediction`](../PhilLib/Science/Explanation.lean#L68) · A valid explanation can be tested by treating its initial conditions as auxiliary assumptions in a prediction from the law.

**distinct**  A history models a possible route of belief formation. An explanatory derivation supplies an empirical test.

A successful test needs an additional account of causal uptake to explain how a belief arose.

<a id="name-prior"></a>

### `prior`

- [`Agreement.Example.prior`](../PhilLib/Epistemology/Agreement.lean#L208) · Six states with double weight on the two endpoints.
- [`BeliefRevision.prior`](../PhilLib/Epistemology/BeliefRevision.lean#L117) · The prior consists of all globally minimal worlds in the same row.

**distinct**  A finite weighted prior and the worlds selected by revision on a tautology have different types of content.

Any passage to plausibility ranks must specify ties and support. Selected worlds alone do not specify probability ratios.

<a id="name-priority"></a>

### `priority`

- [`Distribution.priority`](../PhilLib/Ethics/Distribution.lean#L148) · Marginal values of the five steps are 5, 4, 3, 2 and 1.
- [`SocialChoice.Weak.priority`](../PhilLib/Social/WeakArrow.lean#L134) · A fixed priority order resolves the chosen voter's ties.

**distinct**  A concave welfare scale gives marginal priority to benefits. A ballot breaks indifference in a weak ranking.

Choose a welfare-to-ballot rule and a tie policy explicitly. The scale does not rank tied alternatives strictly.

<a id="name-propositional"></a>

### `propositional`

- [`Modal.propositional`](../PhilLib/Logic/ProofSystem.lean#L23) · Interpret propositional connectives while treating atoms and boxed formulas as inputs.
- [`Tense.propositional`](../PhilLib/Logic/Tense.lean#L84) · Truth under an assignment to the Boolean skeleton.

**conditional**  Both propositional skeletons evaluate implication and falsity while accepting external verdicts on opaque formulas.

Synchronize those verdicts under a modal-to-tense formula map preserving the propositional constructors. No tense converse law follows.

- [Treating boxes as opaque requires only matching verdicts on atoms and boxes.](../PhilLibTest/NamesLast.lean#L102)

<a id="name-regress"></a>

### `regress`

- [`Cosmological.regress`](../PhilLib/Religion/Cosmological.lean#L93) · Every item in this regress is contingent and explained by a different item. The existence of an explanatory root fails.
- [`Grounding.regress`](../PhilLib/Metaphysics/Grounding.lean#L38) · The reverse order on natural numbers models an infinite regress.

**lossy**  Projecting the cosmological example to explanatory priority yields the grounding regress.

This projection discards contingency and dates. A different date assignment can preserve every explanatory edge.

- [The relation alone cannot recover an account's chronology.](../PhilLibTest/NamesLast.lean#L114)

<a id="name-relay"></a>

### `relay`

- [`Language.GodelSchmidt.relay`](../PhilLib/Language/GodelSchmidt.lean#L45) · Both readings keep the first borrowing. The flag admits the last link only when the learner's use counts as a successful borrowing.
- [`Language.Transmission.relay`](../PhilLib/Language/Transmission.lean#L120) · An initial use dubs false, and a second use borrows from it.

**mixed**  The two transmission histories differ in their number of uses and the switch controlling the final borrowing link.

Compare a specified segment or reachable source after checking the final link. Collapsing a chain may erase precisely the disputed break.

- [A final borrowing link agrees with the short relay exactly when still present.](../PhilLibTest/NamesLast.lean#L227)

<a id="name-rename"></a>

### `rename`

- [`Language.Monadic.rename`](../PhilLib/Language/DescriptionSyntax.lean#L47) · Rename predicate symbols while leaving the binding structure intact.
- [`Science.StructureFit.rename`](../PhilLib/Science/StructuralAdequacy.lean#L29) · Evaluate the edge after relabeling both endpoints.

**distinct**  Renaming monadic predicates translates formulas. A structural renaming acts on pairs of objects in a tested response.

Distinguish reindexing vocabulary from permuting a domain under an observational constraint.

<a id="name-replace"></a>

### `replace`

- [`FO.replace`](../PhilLib/Logic/FirstOrder.lean#L76) · Parallel term substitution evaluates each replacement in the original environment.
- [`ManyValued.replace`](../PhilLib/Logic/Paraconsistency.lean#L107) · Uniform substitution in the implication-free language.

**distinct**  First-order replacement rewrites term variables while many-valued replacement expands sentence letters into formulas.

Compare substitution laws through their separate valuation actions. Passing under a first-order binder requires a lifted substitution.

<a id="name-report"></a>

### `report`

- [`CausalKnowledge.report`](../PhilLib/Epistemology/CausalKnowledge.lean#L121) · A report at the middle stage mediates the subject's belief. The last transition requires reconstruction of the important details of that report.
- [`MoralClaims.report`](../PhilLib/Metaethics/Realism.lean#L82) · A stock of one claim with two possible stances and optional practical force.

**distinct**  An accuracy and warrant example builds a causal history. A moral reporting practice supplies a truth evaluation and a practical component.

Keep causal transmission separate from whether reporting performs a practical role.

<a id="name-reports"></a>

### `reports`

- [`Agreement.Example.reports`](../PhilLib/Epistemology/Agreement.lean#L242) · Alice reports the higher rate and Bob the lower rate for the same event.
- [`Agreement.Original.reports`](../PhilLib/Epistemology/Agreement.lean#L321) · The two report values jointly at issue at alpha.
- [`Language.RevisionTruth.reports`](../PhilLib/Language/RevisionTruth.lean#L181) · A countable chain begins with a true ground letter. Each subsequent name reports the truth of its immediate predecessor.

**mixed**  Two agreement examples assert pairs of posterior reports in different priors. Revision truth instead supplies a scheme of sentences about truth.

Identify the event, partition and conditioning point for posterior comparison. Stage-indexed truth revision needs a sentence interpreter.

- [Both report patterns occur as mutual knowledge, neither as common knowledge anywhere.](../PhilLibTest/NamesLast.lean#L236)

<a id="name-restrict"></a>

### `restrict`

- [`Comparison.restrict`](../PhilLib/Logic/Background.lean#L18) · Restrict a position to models satisfying the background B.
- [`PublicAnnouncement.restrict`](../PhilLib/Epistemology/PublicAnnouncement.lean#L22) · Keep only edges between worlds satisfying the announced proposition.

**conditional**  Pullback to a subtype keeps the predicate on surviving models. Public restriction gates the two endpoints of a relation on the old domain.

On pairs of surviving endpoints the edges coincide. An excluded old point remains in the gated carrier with no surviving incident edges.

- [Retain both endpoints before comparing pullback with gating.](../PhilLibTest/NamesLast.lean#L121)

<a id="name-revise"></a>

### `revise`

- [`BeliefRevision.revise`](../PhilLib/Epistemology/BeliefRevision.lean#L114) · Revision selects the least-ranked input worlds in the row indexed by w.
- [`Language.RevisionTruth.revise`](../PhilLib/Language/RevisionTruth.lean#L18) · A single classical revision from an arbitrary hypothesis.

**distinct**  Conditioning by nearest worlds acts on an input proposition. Truth revision reevaluates named sentences under a hypothesis.

Specify whether the changing object is an information state or an extension of a truth predicate before comparing iterations.

<a id="name-sample"></a>

### `sample`

- [`Art.sample`](../PhilLib/Aesthetics/Art.lean#L109) · One first work and four later artifacts. The dates and legitimate modes are fixed while candidacy and intended regard vary.
- [`MathAccess.sample`](../PhilLib/PhilosophyOfMathematics/Access.lean#L45) · A single mathematical object with varied status. This example supplies contact for every concrete object.

**distinct**  A heterogeneous archive and a single mathematical object serve as fixtures for different theory comparisons.

Compare witness roles relative to their own theories. Enumeration alone gives no common interpretation.

<a id="name-scene"></a>

### `scene`

- [`FalseLemmas.Cities.scene`](../PhilLib/Epistemology/FalseLemmas.lean#L288) · Ownership is supported with every location left open. Extra relevance is independent.
- [`FalseLemmas.Job.scene`](../PhilLib/Epistemology/FalseLemmas.lean#L76) · All premise worlds are doxastic and normal. The relevance policy must include them.
- [`Gettier.Ford.scene`](../PhilLib/Epistemology/Gettier.lean#L106) · The apparent evidence is the same throughout. Both belief and normality point to the Ford world.
- [`Tracking.Zoo.scene`](../PhilLib/Epistemology/Tracking.lean#L73) · The observer recognizes an ordinary mule but misidentifies both disguises. Only the zebra-centered ranking matters.

**mixed**  The job and cities cases and the Ford fixture use Gettier alternatives. Tracking at the zoo adds an actuality point and a ranking.

A tracking comparison needs a selection of nearby worlds and the proposition being tracked. Admitting an alternative alone does not fix its rank.

- [Aligning these belief edges requires exactly preservation and reflection of premise truth.](../PhilLibTest/NamesLast.lean#L249)

<a id="name-score"></a>

### `score`

- [`Consequences.score`](../PhilLib/Ethics/Consequences.lean#L57) · Actual value of complying in both contexts, with equal weight.
- [`Decision.Scores.score`](../PhilLib/Decision/Subjective.lean#L36) · Score from a possibly state-dependent table.
- [`Reliability.score`](../PhilLib/Epistemology/Reliability.lean#L48) · The proportion of correct outputs among tokens of the selected type.

**mixed**  A code payoff and an act score aggregate utilities. Reliability counts correct tokens within a reference class and retains the sample size.

Reduce a two-state score to a sum only after naming the acts and utilities. A correctness ratio also needs its denominator.

- [On two states a state-dependent score reads exactly the payoff of the two-part code.](../PhilLibTest/NamesLast.lean#L259)

<a id="name-singleton"></a>

### `singleton`

- [`Language.Character.singleton`](../PhilLib/Language/Character.lean#L43) · A uniquely identifying condition with a constant bearer.
- [`Relevance.singleton`](../PhilLib/Logic/Relevance.lean#L151) · The singleton with fixed star realizes ordinary bivalent truth tables.

**distinct**  One construction rigidly describes a particular individual. The other builds a one-point relevance frame.

A description may pick one individual at every world even on a frame with many worlds.

<a id="name-split"></a>

### `split`

- [`Armchair.split`](../PhilLib/Epistemology/Armchair.lean#L71) · Narrow duplicates with three contents. Two uses share an extension and the third has a distinct extension.
- [`Witnesses.split`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L100) · Each of three mutually incompatible terminal extensions verifies only the corresponding candidate.

**distinct**  A profile separates access to certain features. A Kripke valuation distinguishes branches through principal upsets.

To read the profile as forcing, specify a preorder and check persistence for every atomic assignment.

<a id="name-standard"></a>

### `standard`

- [`Newcomb.standard`](../PhilLib/Decision/Newcomb.lean#L191) · The usual thousand-unit bonus and million-unit prize.
- [`Reliability.standard`](../PhilLib/Epistemology/Reliability.lean#L135) · Three quarters is a test value, with no claim to identify a privileged cutoff.

**distinct**  The Newcomb stakes specify two positive payoffs. The reliability benchmark specifies a success fraction.

The two natural numbers have different roles. Changing currency and changing a reliability cutoff affect different judgments.

<a id="name-substitute"></a>

### `substitute`

- [`FO.substitute`](../PhilLib/Logic/FirstOrder.lean#L101) · Capture-avoiding simultaneous substitution for all free variables.
- [`Modal.substitute`](../PhilLib/Logic/ModalTranslation.lean#L55) · Uniform, simultaneous replacement of atoms by target formulas.

**distinct**  A first-order substitution inserts terms without variable capture. A modal substitution inserts formulas for propositional atoms.

Use their separate truth lemmas. The term assignment and the valuation reduct live on different semantic structures.

<a id="name-swap"></a>

### `swap`

- [`Causation.swap`](../PhilLib/Metaphysics/Causation.lean#L112) · Exchange X and Z to test the other contributor using the very same definitions.
- [`Science.StructureFit.swap`](../PhilLib/Science/StructuralAdequacy.lean#L74) · Swap both vertices simultaneously.

**distinct**  One operation exchanges causal inputs and transposes a response. The other witnesses an allowed permutation of a particular network.

Renaming input roles need not preserve data about observed nodes. Check invariance against the actual observation map.

<a id="name-table"></a>

### `table`

- [`Design.table`](../PhilLib/Religion/Design.lean#L67) · The actual evidential partition read as a confirmation table.
- [`Ravens.Scope.Sample.table`](../PhilLib/Science/RavenScope.lean#L110) · Collapse one evidence column against the other three, preserving both row totals.
- [`SocialChoice.Sen.RightsScope.table`](../PhilLib/Ethics/RightsScope.lean#L50) · Fix the two personal pairs and leave both directions of the remaining pair as inputs.

**mixed**  Design contrasts two populations of counts and raven confirmation tabulates hypothesis and evidence. The rights example fills entries of a preference relation.

Declare row and column events and verify margins before transporting counts. A preference entry has no implied frequency.

- [Entrywise equality suffices for confirmation even across different generating stories.](../PhilLibTest/NamesLast.lean#L265)
- [The common table forgets a losing comparison against a particular rival.](../PhilLibTest/NamesLast.lean#L273)

<a id="name-three"></a>

### `three`

- [`CauseMembership.three`](../PhilLib/Metaphysics/CauseMembership.lean#L92) · A background with three choices. At 0, either value of X succeeds. At 1, success requires X. At 2, neither value succeeds.
- [`Credence.three`](../PhilLib/Epistemology/Conditionalization.lean#L180) · Three equally weighted possibilities.

**distinct**  One fixture has three settings of a causal variable. Another enumerates a space of three possibilities.

An equivalence of carriers supplies neither causal responses nor a distribution on states.

<a id="name-time"></a>

### `time`

- [`PersonalIdentity.FissionScope.Crossed.time`](../PhilLib/Metaphysics/FissionScope.lean#L239) · Stages 0 and 4 are simultaneous. The intervening stages have distinct dates.
- [`PersonalIdentity.FissionScope.Skipped.time`](../PhilLib/Metaphysics/FissionScope.lean#L397) · Three stages occupy three distinct dates.
- [`PersonalIdentity.FissionScope.SmallCrossed.time`](../PhilLib/Metaphysics/FissionScope.lean#L472) · Stages one and two occur between the initial and final dates.
- [`PersonalIdentity.FissionScope.TwoDates.time`](../PhilLib/Metaphysics/FissionScope.lean#L219) · Two stages per date on a two-date carrier.
- [`PersonalIdentity.Fusion.time`](../PhilLib/Metaphysics/PersonalIdentity.lean#L202) · Reverse the fork and its dates. Both earlier stages now lead to the same later stage.

**mixed**  The five schedules attach dates to different continuity diagrams. Several schedules identify distinct stages at the same date.

Transport time inequalities by an order-preserving map. Reflection and recovery of stage identity require further conditions on ties.

- [Reversing a split to fusion puts both children at one date and reverses the first edge.](../PhilLibTest/NamesLast.lean#L196)

<a id="name-total"></a>

### `total`

- [`ConditionalChoice.total`](../PhilLib/Decision/ConditionalChoice.lean#L78) · Average over the unchanged population of background cases.
- [`Credence.total`](../PhilLib/Epistemology/DutchBook.lean#L76) · Unnormalized expectation in a finite weighted space.
- [`Decision.total`](../PhilLib/Decision/Lottery.lean#L21) · Unnormalized sum on a list of tickets.
- [`Inventory.total`](../PhilLib/Metaphysics/Actualism.lean#L31) · Admit all labels that occur at some index.

**mixed**  Weighted book payouts and ticket sums agree after weighting each summand. Conditional choice sums over acts and inventory builds an object domain.

Keep multiplicities and weights fixed for arithmetic comparisons. The inventory model has no additive interpretation.

- [Multiplicity matters to both sums, and completeness of the list is unnecessary.](../PhilLibTest/NamesLast.lean#L127)

<a id="name-translation"></a>

### `translation`

- [`Language.Monadic.translation`](../PhilLib/Language/DescriptionSyntax.lean#L64) · Interpretation of the original predicate vocabulary within the new one.
- [`Modal.translation`](../PhilLib/Logic/ModalTranslation.lean#L76) · Uniform substitution gives a satisfaction-preserving change of language.

**distinct**  Predicate renaming and substitution of modal formulas instantiate the satisfaction-preserving interface for different source and target languages.

Use the common translation laws at each typed instance. Composing them would first require an interpretation between monadic sentences and modal formulas.

<a id="name-trial"></a>

### `trial`

- [`MathAccess.trial`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L53) · Both sentences are accepted. One tolerated error leaves a genuine success.
- [`SleepingBeauty.trial`](../PhilLib/Decision/SleepingBeauty.lean#L32) · Forget the day. Both Tails centers belong to the same toss outcome.
- [`Virtue.trial`](../PhilLib/Epistemology/Virtue.lean#L106) · Only the actual world is normal. Both worlds are nearby. A fragile method indiscriminately reports the positive case in both worlds.

**distinct**  A mathematical practice witness, a projection from awakening centers to tosses and a model of cognitive performance have different sample units.

Count centers and tosses separately. Neither the practice nor the performance fixture specifies a sampling protocol.

<a id="name-twins"></a>

### `twins`

- [`Counterpart.twins`](../PhilLib/Metaphysics/Counterpart.lean#L136) · Two worlds. The source has a single occupant and the target has twins.
- [`Relevance.twins`](../PhilLib/Logic/Paraconsistency.lean#L174) · Every support-pair assignment is represented by a single pair of star-related sites.

**distinct**  An atlas relates counterparts across world membership data. A relevance frame pairs points by its negation operation.

A counterpart tie need not select a unique image or implement an involutive negation.

<a id="name-uniform"></a>

### `uniform`

- [`Agreement.Original.uniform`](../PhilLib/Epistemology/Agreement.lean#L304) · The uniform prior on the four states in the printed example.
- [`Language.Monadic.uniform`](../PhilLib/Language/FirstOrderBridge.lean#L85) · A single object is related from every object.
- [`Population.uniform`](../PhilLib/Ethics/Population.lean#L131) · A population of the specified positive size with equal individual welfare.

**mixed**  Equal state weights, one quantifier witness for all inputs and equal welfare per person impose uniformity on different objects.

Keep the quantifier order in view. Equality of individual welfare does not impose a probability over individuals.

- [Agreement of counts here does not by itself interpret welfare as a probability.](../PhilLibTest/NamesLast.lean#L283)

<a id="name-update"></a>

### `update`

- [`Language.Projection.update`](../PhilLib/Language/ProjectionSyntax.lean#L90) · Update a context by retaining worlds with positive support for the formula.
- [`NormEmbedding.update`](../PhilLib/Metaethics/Embedding.lean#L117) · Updating a state by a claim removes the points it rules out.

**conditional**  Both updates retain live points meeting a sentence test. Projection reads positive support while normative admission uses complete assignments.

The outputs agree exactly when the two tests agree on live points under the chosen point map. The output does not distinguish gaps from negative support.

- [A sentence can disagree at discarded points without affecting the two outputs.](../PhilLibTest/NamesLast.lean#L135)

<a id="name-value"></a>

### `value`

- [`ConditionalChoice.value`](../PhilLib/Decision/ConditionalChoice.lean#L64) · Response when the given act is imposed.
- [`FO.value`](../PhilLib/Logic/FirstOrder.lean#L47) · Interpret all occurrences of a function by the same operation.

**distinct**  An intervention-dependent payoff and the denotation of a first-order term are different semantic outputs.

A payoff could be named by a term only after supplying a suitable domain, signature and interpretation.

<a id="name-weighted"></a>

### `weighted`

- [`Credence.weighted`](../PhilLib/Epistemology/Credence.lean#L106) · Build a book by normalizing the total weight. Individual weights may vanish.
- [`Decision.weighted`](../PhilLib/Decision/Subjective.lean#L41) · Expected utility numerator with state weights b. Its denominator is the sum of those weights, common to all acts in a given comparison.

**conditional**  A normalized book quotes the mass of an event. A decision score computes a weighted utility numerator.

Use a zero-one indicator payoff on the same state enumeration and weights. Building the book also needs positive total mass.

- [Indicator acts recover a quote, with the book scale still needed for normalization.](../PhilLibTest/NamesLast.lean#L147)
