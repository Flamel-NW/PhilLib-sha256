# Shared concepts and arguments

[Home](../README.md) · [Concepts and arguments](Concepts.md) · [Scope checks](Audit.md) · [Sources by author](Bibliography.md#author-index) · [Comparisons](Comparisons.md) · [Theory register](Theories.md)

Start with the type of the objects being compared. The declarations below link to the actual definitions. A domain type for agents, stages or facts may vary across models. Reusing the same English word does not justify identifying two types. See [the semantic interfaces](Semantics.md) for a worked example of a translation.

| Concept | Lean declarations | Modeling boundary |
| --- | --- | --- |
| Proposition and predicate | [`Intension`](../PhilLib/Logic/Basic.lean#L15) · [`Valid`](../PhilLib/Logic/Basic.lean#L23) · [`Entails`](../PhilLib/Logic/Basic.lean#L26) | An intension is a predicate on worlds. Coextensive predicates cannot encode distinct senses here. |
| Binary relation and modality | [`Relation`](../PhilLib/Logic/Basic.lean#L18) · [`Box`](../PhilLib/Logic/Basic.lean#L29) · [`Diamond`](../PhilLib/Logic/Basic.lean#L33) | A box is universal over successors. Existence requires a separate seriality premise. |
| Sentence and theory | [`Semantics.Theory`](../PhilLib/Foundations/Semantics.lean#L17) · [`Semantics.Satisfaction`](../PhilLib/Foundations/Semantics.lean#L20) · [`Semantics.Models`](../PhilLib/Foundations/Semantics.lean#L26) | A sentence type can be syntactic or semantic. A theory selects premises without closing them under inference. |
| Inference | [`Semantics.Calculus`](../PhilLib/Foundations/Semantics.lean#L23) · [`Semantics.Sound`](../PhilLib/Foundations/Semantics.lean#L41) · [`Semantics.Complete`](../PhilLib/Foundations/Semantics.lean#L45) · [`Semantics.Consequence`](../PhilLib/Foundations/Semantics.lean#L33) · [`Semantics.Countermodel`](../PhilLib/Foundations/Semantics.lean#L37) | Proof and model consequence use separate judgments. An empty model class validates every sentence. |
| Translation | [`Semantics.Translation`](../PhilLib/Foundations/Translation.lean#L18) · [`Semantics.Translation.Interprets`](../PhilLib/Foundations/Translation.lean#L40) · [`Semantics.Translation.Expands`](../PhilLib/Foundations/Translation.lean#L44) · [`Semantics.Translation.Conservative`](../PhilLib/Foundations/Translation.lean#L48) · [`Semantics.Translation.ProofConservative`](../PhilLib/Foundations/Translation.lean#L52) · [`Semantics.Translation.Isolates`](../PhilLib/Foundations/Reflection.lean#L18) | Check the direction of the reduct and specify which axioms are added. |
| Comparison | [`Comparison.Implies`](../PhilLib/Logic/Comparison.lean#L17) · [`Comparison.Equivalent`](../PhilLib/Logic/Comparison.lean#L20) · [`Comparison.Strict`](../PhilLib/Logic/Comparison.lean#L29) · [`Comparison.Conflict`](../PhilLib/Logic/Comparison.lean#L45) · [`Comparison.Independent`](../PhilLib/Logic/Comparison.lean#L40) | The two positions share a carrier. A theorem comparing frame predicates alone does not compare calculi. |
| Background and deletions | [`Comparison.restrict`](../PhilLib/Logic/Background.lean#L18) · [`Comparison.MinimalConflict`](../PhilLib/Logic/MinimalConflict.lean#L28) · [`Comparison.MinimalSufficient`](../PhilLib/Logic/MinimalConflict.lean#L35) | Retained premises differ by index. The background stays fixed. |
| Modal syntax | [`Modal.Formula`](../PhilLib/Logic/ProofSystem.lean#L14) · [`Modal.Model`](../PhilLib/Logic/ModalTranslation.lean#L19) · [`Modal.eval`](../PhilLib/Logic/ProofSystem.lean#L32) · [`Modal.Provable`](../PhilLib/Logic/ProofSystem.lean#L47) · [`Modal.global`](../PhilLib/Logic/ModalTranslation.lean#L24) · [`Modal.localTruth`](../PhilLib/Logic/ModalTranslation.lean#L28) | A whole-model axiom is stronger than a premise true only at a designated world. |
| Individual and domain | [`Quantified.Domain`](../PhilLib/Logic/Quantified.lean#L20) · [`Quantified.All`](../PhilLib/Logic/Quantified.lean#L23) · [`Language.Monadic.Sentence`](../PhilLib/Language/DescriptionSyntax.lean#L40) · [`Language.Monadic.holds`](../PhilLib/Language/DescriptionSyntax.lean#L43) | The varying predicate of existence in modal logic differs from a fixed monadic domain. |
| Property and identity | [`Identity.Family`](../PhilLib/Metaphysics/Identity.lean#L21) · [`Identity.Indiscernible`](../PhilLib/Metaphysics/Identity.lean#L24) · [`Identity.Thisnesses`](../PhilLib/Metaphysics/Identity.lean#L58) · [`Language.Rigid`](../PhilLib/Language/Reference.lean#L16) | Specify the available properties before concluding that duplicates must coincide. |
| Descriptions | [`Language.The`](../PhilLib/Language/Reference.lean#L55) · [`Language.Unique`](../PhilLib/Language/Reference.lean#L59) · [`Language.presupposing`](../PhilLib/Language/Descriptions.lean#L26) · [`Language.Monadic.description`](../PhilLib/Language/DescriptionSyntax.lean#L77) | Distinguish uniqueness as an assertion from uniqueness as a presupposition. |
| Truth and evidence | [`Language.PartialTruth`](../PhilLib/Language/Descriptions.lean#L17) · [`ManyValued.Value`](../PhilLib/Logic/ManyValued.lean#L16) · [`Truth.Gap`](../PhilLib/Language/Truth.lean#L18) · [`Truth.Glut`](../PhilLib/Language/Truth.lean#L20) | An explicit disjointness field excludes a glut in the partial account. Four-valued support need not be disjoint. |
| Fact and ground | [`Grounding.Strict`](../PhilLib/Metaphysics/Grounding.lean#L18) · [`Grounding.Fundamental`](../PhilLib/Metaphysics/Grounding.lean#L15) | The fact type is a parameter. A binary edge does not express joint grounding by a plurality. |
| Parts and wholes | [`Mereology.Parthood`](../PhilLib/Metaphysics/Mereology.lean#L15) · [`Mereology.Overlap`](../PhilLib/Metaphysics/Mereology.lean#L21) · [`Mereology.Fusion`](../PhilLib/Metaphysics/Mereology.lean#L67) | Existence of a fusion needs its own premise. |
| Time and persistence | [`Time.Cone`](../PhilLib/Logic/Time.lean#L144) · [`Time.Inevitable`](../PhilLib/Logic/Time.lean#L164) · [`PersonalIdentity.Continuous`](../PhilLib/Metaphysics/PersonalIdentity.lean#L19) · [`PersonalIdentity.Single`](../PhilLib/Metaphysics/PersonalIdentity.lean#L77) · [`Time.During`](../PhilLib/Logic/Time.lean#L33) · [`Time.followedBy`](../PhilLib/Logic/Time.lean#L37) · [`Time.occurrences`](../PhilLib/Logic/Time.lean#L42) | Represented histories and date-labeled stages support different notions of time. |
| Agent and information | [`Epistemology.Operator`](../PhilLib/Epistemology/Knowledge.lean#L17) · [`Epistemology.KD45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L20) · [`Agreement.Partition`](../PhilLib/Epistemology/Agreement.lean#L27) · [`Agreement.Common`](../PhilLib/Epistemology/Agreement.lean#L158) | A partition models one information structure. Nonfactive belief requires a more permissive relation. |
| Belief change | [`BeliefRevision.Change`](../PhilLib/Epistemology/BeliefRevision.lean#L20) · [`BeliefRevision.expand`](../PhilLib/Epistemology/BeliefRevision.lean#L23) · [`BeliefRevision.harper`](../PhilLib/Epistemology/BeliefRevision.lean#L28) · [`BeliefRevision.levi`](../PhilLib/Epistemology/BeliefRevision.lean#L32) | More live worlds usually mean fewer accepted propositions. |
| Action and responsibility | [`Agency.Situation`](../PhilLib/Ethics/Alternatives.lean#L59) · [`Agency.Alternative`](../PhilLib/Ethics/Alternatives.lean#L71) · [`Agency.PAP`](../PhilLib/Ethics/Alternatives.lean#L100) | An alternative outcome by varying a decision does not itself determine responsibility. |
| Obligation | [`Deontic.Monadic`](../PhilLib/Ethics/Obligation.lean#L19) · [`Deontic.Dyadic`](../PhilLib/Ethics/Obligation.lean#L35) | Compare unconditional ideal access with conditional selection under an antecedent. |
| Preference and social choice | [`SocialChoice.Preference`](../PhilLib/Ethics/SocialChoice.lean#L16) · [`SocialChoice.StrictRanking`](../PhilLib/Ethics/SocialChoice.lean#L42) · [`SocialChoice.majority`](../PhilLib/Ethics/SocialChoice.lean#L78) | A relation is a candidate output. A rule additionally ranges over profiles. |
| Event and probability | [`Agreement.Prior`](../PhilLib/Epistemology/Agreement.lean#L19) · [`Agreement.Posterior`](../PhilLib/Epistemology/Agreement.lean#L94) · [`Confirmation.Table`](../PhilLib/Science/Confirmation.lean#L16) · [`Confirmation.Raises`](../PhilLib/Science/Confirmation.lean#L26) | Weighted event counts and a two-by-two table are different representations. Check normalization before moving between them. |
| Intervention and causal relevance | [`Science.Model`](../PhilLib/Science/Intervention.lean#L15) · [`Science.observe`](../PhilLib/Science/Intervention.lean#L20) · [`Science.intervene`](../PhilLib/Science/Intervention.lean#L24) · [`Causation.Situation`](../PhilLib/Metaphysics/Causation.lean#L18) · [`Causation.ButFor`](../PhilLib/Metaphysics/Causation.lean#L31) | An observation fixes an actual treatment. An intervention varies it holding the stated background fixed. |
| Dependence | [`Determines`](../PhilLib/Logic/Determination.lean#L15) · [`Supervenience.Profile`](../PhilLib/Mind/Global.lean#L95) · [`Supervenience.Global`](../PhilLib/Mind/Global.lean#L19) | Extensional determination does not imply explanatory or causal priority. |
| Terms, binders and assignments | [`FO.Signature`](../PhilLib/Logic/FirstOrder.lean#L17) · [`FO.Term`](../PhilLib/Logic/FirstOrder.lean#L22) · [`FO.Formula`](../PhilLib/Logic/FirstOrder.lean#L27) · [`FO.extend`](../PhilLib/Logic/FirstOrder.lean#L42) · [`FO.substitute`](../PhilLib/Logic/FirstOrder.lean#L101) · [`FO.instantiate`](../PhilLib/Logic/FirstOrder.lean#L127) · [`Language.Monadic.intoFO`](../PhilLib/Language/FirstOrderBridge.lean#L27) | Arity is typed. Each binder adds its own variable and shifts the older variables. |
| Range and denotation | [`FO.evalOn`](../PhilLib/Logic/FirstOrder.lean#L52) · [`FO.Free.Policy`](../PhilLib/Logic/Free.lean#L20) · [`FO.Free.assess`](../PhilLib/Logic/Free.lean#L33) · [`FO.Free.UI`](../PhilLib/Logic/Free.lean#L110) · [`FO.Free.EG`](../PhilLib/Logic/Free.lean#L114) | Compare an outer term value with inner quantifier eligibility. The two rule tests use positive semantics. |
| Information and persistence | [`IPC.Base`](../PhilLib/Logic/Intuitionistic.lean#L17) · [`IPC.Valuation`](../PhilLib/Logic/Intuitionistic.lean#L20) · [`IPC.forces`](../PhilLib/Logic/Intuitionistic.lean#L38) · [`IPC.EM`](../PhilLib/Logic/Intuitionistic.lean#L66) · [`IPC.Prelinearity`](../PhilLib/Logic/Intuitionistic.lean#L74) · [`IPC.WeakEM`](../PhilLib/Logic/Intuitionistic.lean#L78) | Heredity constrains atomic information. Implication considers all future extensions of a stage. |
| Modal interpretation | [`IPC.goedel`](../PhilLib/Logic/Goedel.lean#L28) · [`IPC.interior`](../PhilLib/Logic/Goedel.lean#L36) · [`IPC.embedding`](../PhilLib/Logic/Goedel.lean#L81) · [`IPC.Convergence`](../PhilLib/Logic/Goedel.lean#L102) · [`IPC.OrderedPossibilities`](../PhilLib/Logic/Goedel.lean#L106) | Use the same preorder on the two sides. The target permits arbitrary modal valuations. |
| Axioms and theorem sets | [`Modal.Schema`](../PhilLib/Logic/ModalSystems.lean#L27) · [`Modal.System`](../PhilLib/Logic/ModalSystems.lean#L78) · [`Modal.axioms`](../PhilLib/Logic/ModalSystems.lean#L91) · [`Modal.derives`](../PhilLib/Logic/ModalSystems.lean#L94) · [`Modal.Validates`](../PhilLib/Logic/ModalSystems.lean#L97) | The first comparison is on formulas and the second asks which frames validate every derivation. |
| Basing and false lemmas | [`FalseLemmas.Episode`](../PhilLib/Epistemology/FalseLemmas.lean#L17) · [`FalseLemmas.Clean`](../PhilLib/Epistemology/FalseLemmas.lean#L29) · [`FalseLemmas.Augmented`](../PhilLib/Epistemology/FalseLemmas.lean#L32) | Actual use of a premise matters even when the conclusion is true for other reasons. |
| Reliability and duplicates | [`Reliability.Sample`](../PhilLib/Epistemology/Reliability.lean#L23) · [`Reliability.Rate`](../PhilLib/Epistemology/Reliability.lean#L28) · [`Reliability.Reliable`](../PhilLib/Epistemology/Reliability.lean#L55) · [`Reliability.Internal`](../PhilLib/Epistemology/Reliability.lean#L80) | Compare a cutoff on a fixed population of process tokens with invariance among mental duplicates. |
| Total evidence | [`Evidence.Profile`](../PhilLib/Epistemology/Evidence.lean#L20) · [`Evidence.EvidenceIsKnowledge`](../PhilLib/Epistemology/Evidence.lean#L36) · [`Evidence.Evidentialist`](../PhilLib/Epistemology/Evidence.lean#L45) · [`Evidence.InternalEvidence`](../PhilLib/Epistemology/Evidence.lean#L42) · [`Evidence.FixesKnowledge`](../PhilLib/Epistemology/EvidenceBase.lean#L17) · [`Evidence.enrich`](../PhilLib/Epistemology/EvidenceBase.lean#L20) · [`Evidence.ofGettier`](../PhilLib/Epistemology/Basing.lean#L76) | Test determination by a chosen description before and after adding what is known. |
| Reasons and coherence | [`Regress.System`](../PhilLib/Epistemology/Regress.lean#L17) · [`Regress.Foundations`](../PhilLib/Epistemology/Regress.lean#L49) · [`Regress.InfiniteDefense`](../PhilLib/Epistemology/Regress.lean#L52) · [`Coherence.Deductive`](../PhilLib/Epistemology/Coherence.lean#L29) · [`Coherence.Redundant`](../PhilLib/Epistemology/Coherence.lean#L33) | Chains of reasons and holistic support by a set of claims use distinct models. |
| Contextual knowledge attribution | [`Skepticism.Policy`](../PhilLib/Epistemology/Skepticism.lean#L20) · [`Skepticism.Effective`](../PhilLib/Epistemology/Skepticism.lean#L38) · [`Skepticism.Attributed`](../PhilLib/Epistemology/Skepticism.lean#L35) · [`Skepticism.Transfer`](../PhilLib/Epistemology/Skepticism.lean#L42) | Distinguish closure in a single context from inference across changing alternatives. |
| Existential dependence | [`Dependence.Rigid`](../PhilLib/Metaphysics/Dependence.lean#L20) · [`Dependence.Generic`](../PhilLib/Metaphysics/Dependence.lean#L24) · [`Dependence.Uniform`](../PhilLib/Metaphysics/Dependence.lean#L28) · [`Dependence.Asymmetric`](../PhilLib/Metaphysics/Dependence.lean#L42) | A role may have different bearers across worlds. Existential requirements alone do not specify explanation. |
| Essence and necessity | [`Essence.Categorical`](../PhilLib/Metaphysics/Essence.lean#L26) · [`Essence.Conditional`](../PhilLib/Metaphysics/Essence.lean#L30) · [`Essence.Analysis`](../PhilLib/Metaphysics/Essence.lean#L42) · [`Essence.Invariant`](../PhilLib/Metaphysics/Essence.lean#L46) | Essentiality and modal properties have separate interpretations. |
| Material constitution | [`Constitution.AtIssue`](../PhilLib/Metaphysics/Constitution.lean#L31) · [`Constitution.Identical`](../PhilLib/Metaphysics/Constitution.lean#L40) · [`Constitution.ActualAgreement`](../PhilLib/Metaphysics/Constitution.lean#L43) · [`Constitution.ModalAgreement`](../PhilLib/Metaphysics/Constitution.lean#L47) | Actual and possible material histories provide distinct tests of identity. |
| Qualities and resemblance | [`Qualities.Particular`](../PhilLib/Metaphysics/Qualities.lean#L28) · [`Qualities.Shared`](../PhilLib/Metaphysics/Qualities.lean#L32) · [`Qualities.BundleIdentity`](../PhilLib/Metaphysics/Qualities.lean#L44) · [`Qualities.QualitativePII`](../PhilLib/Metaphysics/Qualities.lean#L60) · [`Qualities.classes`](../PhilLib/Metaphysics/Qualities.lean#L52) | Compare inventories of qualities with inventories of resemblance classes. |
| Instantaneous parts | [`Persistence.Slice`](../PhilLib/Metaphysics/Persistence.lean#L39) · [`Persistence.SliceFusion`](../PhilLib/Metaphysics/Persistence.lean#L59) · [`Persistence.Sliced`](../PhilLib/Metaphysics/Persistence.lean#L44) · [`Persistence.AllPartsPresent`](../PhilLib/Metaphysics/Persistence.lean#L51) | The part relation is atemporal. The lifespan of a part is recorded separately. |
| Character and content | [`Language.Character.Term`](../PhilLib/Language/Character.lean#L28) · [`Language.Character.Contribution`](../PhilLib/Language/Character.lean#L18) · [`Language.Character.RigidAtUse`](../PhilLib/Language/Character.lean#L34) · [`Language.Character.AtUse`](../PhilLib/Language/Character.lean#L106) | Context fixes a contribution before assessment at a circumstance. |
| Environment and name transmission | [`Language.Externalism.Variation`](../PhilLib/Language/Externalism.lean#L33) · [`Language.Externalism.Internal`](../PhilLib/Language/Externalism.lean#L23) · [`Language.Transmission.History`](../PhilLib/Language/Transmission.lean#L17) · [`Language.Transmission.Inherits`](../PhilLib/Language/Transmission.lean#L38) | Environmental variation and a history of name borrowing test different determinants of reference. |
| Presupposition projection | [`Language.Projection.Forward`](../PhilLib/Language/Projection.lean#L55) · [`Language.Projection.strong`](../PhilLib/Language/Projection.lean#L39) · [`Language.Projection.Formula`](../PhilLib/Language/ProjectionSyntax.lean#L17) · [`Language.Projection.Licensed`](../PhilLib/Language/ProjectionSyntax.lean#L95) · [`Language.Projection.update`](../PhilLib/Language/ProjectionSyntax.lean#L90) | A connective can pass its left conjunct to the local context of its right conjunct. |
| Thought and armchair access | [`Armchair.Case`](../PhilLib/Epistemology/Armchair.lean#L22) · [`Armchair.Self`](../PhilLib/Epistemology/Armchair.lean#L33) · [`Armchair.Link`](../PhilLib/Epistemology/Armchair.lean#L36) · [`Armchair.Empirical`](../PhilLib/Epistemology/Armchair.lean#L39) · [`Armchair.Deduction`](../PhilLib/Epistemology/Armchair.lean#L42) | Availability of a particular conditional is a separate premise from general closure under modus ponens. |
| Relevant implication | [`Relevance.Frame`](../PhilLib/Logic/Relevance.lean#L17) · [`Relevance.Formula`](../PhilLib/Logic/Relevance.lean#L25) · [`Relevance.eval`](../PhilLib/Logic/Relevance.lean#L35) · [`Relevance.Occurs`](../PhilLib/Logic/Relevance.lean#L83) · [`Relevance.Shares`](../PhilLib/Logic/Relevance.lean#L89) · [`Relevance.signs`](../PhilLib/Logic/Paraconsistency.lean#L153) | Normality constrains the ternary relation. A site and its twin recover the two kinds of support. |
| Explosion and detachment | [`ManyValued.Paraconsistent`](../PhilLib/Logic/Paraconsistency.lean#L18) · [`ManyValued.Detaches`](../PhilLib/Logic/Paraconsistency.lean#L24) · [`ManyValued.DisjunctiveSyllogism`](../PhilLib/Logic/Paraconsistency.lean#L28) · [`ManyValued.material`](../PhilLib/Logic/Paraconsistency.lean#L21) | The conditional here abbreviates a disjunction. The comparison ranges over four support regimes. |
| Conditional proof | [`CK.Formula`](../PhilLib/Logic/ConditionalCalculus.lean#L16) · [`CK.Derives`](../PhilLib/Logic/ConditionalCalculus.lean#L42) · [`CK.Validates`](../PhilLib/Logic/ConditionalCalculus.lean#L124) · [`CK.Success`](../PhilLib/Logic/ConditionalCalculus.lean#L128) · [`CK.Centered`](../PhilLib/Logic/ConditionalCalculus.lean#L131) | RCEA and RCK are inference rules. ID and MP impose different selection constraints. |
| Defeasible inference | [`Defeasible.Accept`](../PhilLib/Logic/Defeasible.lean#L20) · [`Defeasible.Cut`](../PhilLib/Logic/Defeasible.lean#L30) · [`Defeasible.Cautious`](../PhilLib/Logic/Defeasible.lean#L26) · [`Defeasible.Rational`](../PhilLib/Logic/Defeasible.lean#L34) · [`Defeasible.Smooth`](../PhilLib/Logic/Defeasible.lean#L104) · [`Defeasible.Disjunctive`](../PhilLib/Logic/Disjunctive.lean#L17) | A fixed selection row licenses consequences. Accepted and merely compatible additions differ. |
| Direction of tense | [`Tense.F`](../PhilLib/Logic/Tense.lean#L23) · [`Tense.P`](../PhilLib/Logic/Tense.lean#L29) · [`Tense.G`](../PhilLib/Logic/Tense.lean#L26) · [`Tense.H`](../PhilLib/Logic/Tense.lean#L32) · [`Tense.LinF`](../PhilLib/Logic/Tense.lean#L155) · [`Tense.Ever`](../PhilLib/Logic/TemporalApplications.lean#L20) · [`Tense.Exchange`](../PhilLib/Logic/TemporalApplications.lean#L48) | The past reverses the temporal relation. Global comparability can fail even if both directions are locally linear. |
| Trace and eventual fulfillment | [`LTL.Horizon`](../PhilLib/Logic/LinearTime.lean#L16) · [`LTL.Next`](../PhilLib/Logic/LinearTime.lean#L29) · [`LTL.WeakNext`](../PhilLib/Logic/LinearTime.lean#L32) · [`LTL.Until`](../PhilLib/Logic/LinearTime.lean#L35) · [`LTL.Recurs`](../PhilLib/Logic/LinearTime.lean#L198) · [`LTL.Stabilizes`](../PhilLib/Logic/LinearTime.lean#L201) | Finite and infinite runs share an inclusive future and differ in the availability of a final step. |
| Epistemic causation | [`CausalKnowledge.History`](../PhilLib/Epistemology/CausalKnowledge.lean#L62) · [`CausalKnowledge.Path`](../PhilLib/Epistemology/CausalKnowledge.lean#L18) · [`CausalKnowledge.Connected`](../PhilLib/Epistemology/CausalKnowledge.lean#L44) · [`CausalKnowledge.Appropriate`](../PhilLib/Epistemology/CausalKnowledge.lean#L85) | A directed link and a common cause give different kinds of connection. Admissible paths constrain the account. |
| Apt performance | [`Virtue.Performance`](../PhilLib/Epistemology/Virtue.lean#L22) · [`Virtue.Accurate`](../PhilLib/Epistemology/Virtue.lean#L34) · [`Virtue.Adroit`](../PhilLib/Epistemology/Virtue.lean#L38) · [`Virtue.Apt`](../PhilLib/Epistemology/Virtue.lean#L45) · [`Virtue.Reflective`](../PhilLib/Epistemology/Virtue.lean#L191) | Separate success, competence, credit and higher-order appraisal. |
| Probabilistic coherence | [`Credence.Space`](../PhilLib/Epistemology/Credence.lean#L21) · [`Credence.Book`](../PhilLib/Epistemology/Credence.lean#L27) · [`Credence.Coherent`](../PhilLib/Epistemology/Credence.lean#L50) · [`Credence.NoBook`](../PhilLib/Epistemology/DutchBook.lean#L34) · [`Credence.NoWeakBook`](../PhilLib/Epistemology/DutchBook.lean#L38) | The event space is finite. Avoiding uniform loss and avoiding weak loss differ on null possibilities. |
| Bayesian change | [`Credence.Update`](../PhilLib/Epistemology/Conditionalization.lean#L26) · [`Credence.condition`](../PhilLib/Epistemology/Conditionalization.lean#L36) · [`Credence.Ratios`](../PhilLib/Epistemology/Conditionalization.lean#L31) · [`Credence.Certain`](../PhilLib/Epistemology/Conditionalization.lean#L23) | Conditionalization relates two books under a specified observation of positive prior weight. |
| Testimonial support | [`Testimony.Reception`](../PhilLib/Epistemology/Testimony.lean#L281) · [`Testimony.Inherits`](../PhilLib/Epistemology/Testimony.lean#L218) · [`Testimony.Generated`](../PhilLib/Epistemology/Testimony.lean#L222) · [`Testimony.Reduction`](../PhilLib/Epistemology/Testimony.lean#L292) · [`Testimony.Presumption`](../PhilLib/Epistemology/Testimony.lean#L289) | A recipient may gain reasons or knowledge. The source and recipient are assessed separately. |
| Truth and inferential role | [`Language.TruthConditions.Recursive`](../PhilLib/Language/TruthConditions.lean#L52) · [`Language.TruthConditions.Fits`](../PhilLib/Language/TruthConditions.lean#L81) · [`Language.InferentialRole.Practice`](../PhilLib/Language/InferentialRole.lean#L17) · [`Language.InferentialRole.SameRole`](../PhilLib/Language/InferentialRole.lean#L29) · [`Language.InferentialRole.SameTruth`](../PhilLib/Language/InferentialRole.lean#L37) | Compare a recursive interpretation with an inferential practice on a shared language. |
| Levels and fixed points of truth | [`Language.Tarski.Meta`](../PhilLib/Language/Tarski.lean#L20) · [`Language.Tarski.Adequate`](../PhilLib/Language/Tarski.lean#L42) · [`Language.FixedPointTruth.Scheme`](../PhilLib/Language/FixedPointTruth.lean#L24) · [`Language.FixedPointTruth.Transparent`](../PhilLib/Language/FixedPointTruth.lean#L112) · [`Language.FixedPointTruth.least`](../PhilLib/Language/FixedPointTruth.lean#L149) · [`Language.FixedPointTruth.ConsistentFix`](../PhilLib/Language/TruthSupport.lean#L10) · [`Language.FixedPointTruth.UniqueConsistent`](../PhilLib/Language/TruthSupport.lean#L15) | Quotation has a level in the typed model. Named sentences in the partial model may refer to one another. |
| Revision of truth assignments | [`Language.RevisionTruth.run`](../PhilLib/Language/RevisionTruth.lean#L21) · [`Language.RevisionTruth.Stable`](../PhilLib/Language/RevisionTruth.lean#L57) · [`Language.RevisionTruth.Agreed`](../PhilLib/Language/RevisionTruth.lean#L64) · [`Language.RevisionTruth.Uniform`](../PhilLib/Language/RevisionTruth.lean#L68) · [`LTL.stream`](../PhilLib/Logic/TemporalApplications.lean#L121) | Keep one run distinct from agreement across initial hypotheses or a bound uniform in the hypothesis. |
| Illocutionary force | [`Language.SpeechActs.Move`](../PhilLib/Language/SpeechActs.lean#L23) · [`Language.SpeechActs.Force`](../PhilLib/Language/SpeechActs.lean#L19) · [`Language.SpeechActs.Felicitous`](../PhilLib/Language/SpeechActs.lean#L65) · [`Language.SpeechActs.Satisfied`](../PhilLib/Language/SpeechActs.lean#L69) | The conditions for making a move and the conditions under which its content is realized are separate. |
| Implicature and alternatives | [`Language.Implicature.View`](../PhilLib/Language/Implicature.lean#L40) · [`Language.Implicature.Stronger`](../PhilLib/Language/Implicature.lean#L19) · [`Language.Implicature.Weak`](../PhilLib/Language/Implicature.lean#L48) · [`Language.Implicature.Strong`](../PhilLib/Language/Implicature.lean#L51) | The alternative set, expectations about belief and the conversational setting affect the inference. |
| Existence and quantifier range | [`Inventory.Model`](../PhilLib/Metaphysics/Actualism.lean#L20) · [`Inventory.ActualistAt`](../PhilLib/Metaphysics/Actualism.lean#L35) · [`Inventory.PossibilistAt`](../PhilLib/Metaphysics/Actualism.lean#L38) · [`Inventory.BroadAt`](../PhilLib/Metaphysics/Actualism.lean#L41) | Occurrence at an index and eligibility as a quantifier witness are distinct. |
| Worlds and counterparts | [`Worlds.Atlas`](../PhilLib/Metaphysics/Worlds.lean#L19) · [`Worlds.Concrete`](../PhilLib/Metaphysics/Worlds.lean#L43) · [`Worlds.Mates`](../PhilLib/Metaphysics/Worlds.lean#L35) · [`Counterpart.Could`](../PhilLib/Metaphysics/Counterpart.lean#L29) · [`Counterpart.Must`](../PhilLib/Metaphysics/Counterpart.lean#L33) · [`Counterpart.UniqueAt`](../PhilLib/Metaphysics/Counterpart.lean#L105) | World membership, accessibility and counterpart relations play different roles. |
| Temporal inventory | [`TemporalOntology.Presentism`](../PhilLib/Metaphysics/TemporalOntology.lean#L19) · [`TemporalOntology.Growing`](../PhilLib/Metaphysics/TemporalOntology.lean#L25) · [`TemporalOntology.Eternalism`](../PhilLib/Metaphysics/TemporalOntology.lean#L22) · [`TemporalOntology.Tensed`](../PhilLib/Metaphysics/TemporalOntology.lean#L37) · [`TemporalOntology.Witness`](../PhilLib/Metaphysics/TemporalOntology.lean#L41) | A time-indexed range does not by itself determine a view about persistence. |
| Nominalist grouping | [`Nominalism.Profile`](../PhilLib/Metaphysics/Nominalism.lean#L21) · [`Nominalism.Predicable`](../PhilLib/Metaphysics/Nominalism.lean#L28) · [`Nominalism.Cluster`](../PhilLib/Metaphysics/Nominalism.lean#L43) · [`Nominalism.Common`](../PhilLib/Metaphysics/Nominalism.lean#L32) | Compare application of predicates and grouping by resemblance without presupposing universals. |
| Substance and sortals | [`Substance.History`](../PhilLib/Metaphysics/Substance.lean#L21) · [`Substance.SomeSortal`](../PhilLib/Metaphysics/Substance.lean#L31) · [`Substance.AllSortals`](../PhilLib/Metaphysics/Substance.lean#L36) · [`Substance.ByProfile`](../PhilLib/Metaphysics/Substance.lean#L134) | Different criteria for tracking a bearer over time can agree about which qualities it has. |
| Regularity, system and governance | [`Laws.Study`](../PhilLib/Metaphysics/Laws.lean#L27) · [`Laws.Regular`](../PhilLib/Metaphysics/Laws.lean#L22) · [`Laws.Best`](../PhilLib/Metaphysics/Laws.lean#L36) · [`Laws.Law`](../PhilLib/Metaphysics/Laws.lean#L43) · [`Laws.Governs`](../PhilLib/Metaphysics/Laws.lean#L49) | Candidate systems, standards and facts of governance are explicit model inputs. |
| Mental properties and bearers | [`MindBody.Inventory`](../PhilLib/Mind/Identity.lean#L19) · [`MindBody.Token`](../PhilLib/Mind/Identity.lean#L30) · [`MindBody.Identity`](../PhilLib/Mind/Identity.lean#L33) · [`MindBody.Realized`](../PhilLib/Mind/Identity.lean#L38) · [`MindBody.SubstanceDual`](../PhilLib/Mind/Identity.lean#L43) · [`MindBody.PropertyDual`](../PhilLib/Mind/Identity.lean#L47) | Separate physical particulars from physical properties and the sufficiency of their instantiation. |
| Functional organization | [`Machine.Implementation`](../PhilLib/Mind/Roles.lean#L18) · [`Machine.trace`](../PhilLib/Mind/Roles.lean#L28) · [`Machine.Functional`](../PhilLib/Mind/Roles.lean#L46) · [`Machine.Multiple`](../PhilLib/Mind/Roles.lean#L54) · [`Machine.TypeMatch`](../PhilLib/Mind/Roles.lean#L50) | Compare roles, state partitions and finite output traces of physical implementations. |
| Reduction and reference | [`FolkTheory.Theory`](../PhilLib/Mind/Elimination.lean#L17) · [`FolkTheory.Denotes`](../PhilLib/Mind/Elimination.lean#L26) · [`FolkTheory.Reduced`](../PhilLib/Mind/Elimination.lean#L33) · [`FolkTheory.Failed`](../PhilLib/Mind/Elimination.lean#L36) | Separate a lack of admissible assignments from disagreement among assignments and successor recognition. |
| Empirical adequacy | [`Science.Adequacy.Inquiry`](../PhilLib/Science/Adequacy.lean#L17) · [`Science.Adequacy.TrueTheory`](../PhilLib/Science/Adequacy.lean#L31) · [`Science.Adequacy.Adequate`](../PhilLib/Science/Adequacy.lean#L34) · [`Science.Adequacy.ConfirmedData`](../PhilLib/Science/Adequacy.lean#L37) · [`Science.Adequacy.Believes`](../PhilLib/Science/Adequacy.lean#L108) | The sample, observable domain and complete assignment support different tests of success and belief. |
| Deductive prediction | [`Falsification.Test`](../PhilLib/Science/Falsification.lean#L14) · [`Falsification.Risk`](../PhilLib/Science/Falsification.lean#L22) · [`Falsification.Failed`](../PhilLib/Science/Falsification.lean#L25) · [`Falsification.Broken`](../PhilLib/Science/Falsification.lean#L31) · [`Falsification.Essential`](../PhilLib/Science/Falsification.lean#L89) | Separate the possibility of refutation, actual disagreement and the revision of a specific auxiliary. |
| Law and explanation | [`Explanation.Argument`](../PhilLib/Science/Explanation.lean#L18) · [`Explanation.Needed`](../PhilLib/Science/Explanation.lean#L31) · [`Explanation.DN`](../PhilLib/Science/Explanation.lean#L42) · [`Explanation.DirectedDN`](../PhilLib/Science/Explanation.lean#L46) · [`Explanation.manipulation`](../PhilLib/Science/Explanation.lean#L113) | Separate essential use of a law from causal orientation and compare orientations using interventions. |
| Explanatory competition | [`Abduction.Pool`](../PhilLib/Science/Abduction.lean#L17) · [`Abduction.Live`](../PhilLib/Science/Abduction.lean#L24) · [`Abduction.Best`](../PhilLib/Science/Abduction.lean#L28) · [`Abduction.Wins`](../PhilLib/Science/Abduction.lean#L32) · [`Abduction.Accept`](../PhilLib/Science/Abduction.lean#L36) | Control the available candidates, rank order and minimum quality before inferring acceptance. |
| Structural edges and support | [`Science.Graph.Direct`](../PhilLib/Science/Graphs.lean#L18) · [`Science.Graph.Background`](../PhilLib/Science/Graphs.lean#L22) · [`Science.Graph.Fork`](../PhilLib/Science/Graphs.lean#L26) · [`Science.Graph.surgery`](../PhilLib/Science/Graphs.lean#L43) · [`Science.Graph.Overlap`](../PhilLib/Science/Graphs.lean#L78) · [`Science.Graph.Identifies`](../PhilLib/Science/Graphs.lean#L83) | Compare changes under intervention with the coverage needed to recover all stratum responses. |
| Contingency and explanation | [`Cosmological.Account`](../PhilLib/Religion/Cosmological.lean#L19) · [`Cosmological.PSR`](../PhilLib/Religion/Cosmological.lean#L26) · [`Cosmological.Root`](../PhilLib/Religion/Cosmological.lean#L30) · [`Cosmological.Founded`](../PhilLib/Religion/Cosmological.lean#L33) · [`Cosmological.Prior`](../PhilLib/Religion/Cosmological.lean#L36) | Compare explanatory grounds, temporal precedence and a restricted principle of sufficient reason. |
| Design likelihoods | [`Design.Block`](../PhilLib/Religion/Design.lean#L15) · [`Design.Beats`](../PhilLib/Religion/Design.lean#L25) · [`Design.Contest`](../PhilLib/Religion/Design.lean#L53) · [`Design.Each`](../PhilLib/Religion/Design.lean#L60) · [`Design.Aggregate`](../PhilLib/Religion/Design.lean#L64) | Compare an evidential pattern under separate rivals and their weighted disjunction. |
| Logical and evidential challenges | [`Evil.Situation`](../PhilLib/Religion/Evil.lean#L18) · [`Evil.Attributes`](../PhilLib/Religion/Evil.lean#L36) · [`Evil.Gratuitous`](../PhilLib/Religion/Evil.lean#L39) · [`Evil.Excluded`](../PhilLib/Religion/Evil.lean#L120) · [`Evil.Against`](../PhilLib/Religion/Evil.lean#L123) | Compare a reason-sensitive prevention requirement with adverse likelihoods for theism. |
| Feasible acts and optimal codes | [`Consequences.Act`](../PhilLib/Ethics/Consequences.lean#L16) · [`Consequences.Extensional`](../PhilLib/Ethics/Consequences.lean#L19) · [`Consequences.Code`](../PhilLib/Ethics/Consequences.lean#L54) · [`Consequences.Optimal`](../PhilLib/Ethics/Consequences.lean#L60) · [`Consequences.Unbeaten`](../PhilLib/Ethics/Consequences.lean#L96) | Separate the value of an act from full compliance with a policy prescribing acts in two contexts. |
| Individual objections and collective burdens | [`Complaints.Reject`](../PhilLib/Ethics/Complaints.lean#L12) · [`Complaints.Accept`](../PhilLib/Ethics/Complaints.lean#L16) · [`Complaints.MaxBetter`](../PhilLib/Ethics/Complaints.lean#L44) · [`Complaints.SumBetter`](../PhilLib/Ethics/Complaints.lean#L41) · [`Complaints.welfare`](../PhilLib/Ethics/Complaints.lean#L68) | Compare individual grounds for opposing principles with aggregate welfare from the same burdens. |
| Universalization and practical self-defeat | [`UniversalLaw.Maxim`](../PhilLib/Ethics/UniversalLaw.lean#L13) · [`UniversalLaw.Viable`](../PhilLib/Ethics/UniversalLaw.lean#L18) · [`UniversalLaw.Alone`](../PhilLib/Ethics/UniversalLaw.lean#L21) · [`UniversalLaw.SelfDefeat`](../PhilLib/Ethics/UniversalLaw.lean#L25) | Vary adoption of a maxim while keeping its circumstances and end fixed. |
| Stable character and motivation | [`Character.Profile`](../PhilLib/Ethics/Character.lean#L12) · [`Character.Conforms`](../PhilLib/Ethics/Character.lean#L18) · [`Character.ActsWell`](../PhilLib/Ethics/Character.lean#L21) · [`Character.Disposed`](../PhilLib/Ethics/Character.lean#L24) | Compare sampled conduct with a disposition to act knowingly for the appropriate reason. |
| Adopted means and foreseen effects | [`Intention.Plan`](../PhilLib/Action/Intention.lean#L13) · [`Intention.Intended`](../PhilLib/Action/Intention.lean#L19) · [`DoubleEffect.Case`](../PhilLib/Ethics/DoubleEffect.lean#L12) · [`DoubleEffect.Side`](../PhilLib/Ethics/DoubleEffect.lean#L24) · [`DoubleEffect.Direct`](../PhilLib/Ethics/DoubleEffect.lean#L27) · [`DoubleEffect.Permitted`](../PhilLib/Ethics/DoubleEffect.lean#L30) | Distinguish an effect included in a plan from a causal intermediary and a merely anticipated effect. |
| Reason, motive and guidance | [`Reasons.Episode`](../PhilLib/Action/Reasons.lean#L13) · [`Reasons.Norm`](../PhilLib/Action/Reasons.lean#L22) · [`Reasons.Motive`](../PhilLib/Action/Reasons.lean#L25) · [`Reasons.Causal`](../PhilLib/Action/Reasons.lean#L28) · [`Reasons.Factive`](../PhilLib/Action/Reasons.lean#L31) · [`Reasons.Rationalized`](../PhilLib/Action/Reasons.lean#L81) | Distinguish considerations that favor an act, guide the agent or explain a movement. |
| Sources and direct causes | [`Initiation.Process`](../PhilLib/Action/Initiation.lean#L13) · [`Initiation.Agent`](../PhilLib/Action/Initiation.lean#L21) · [`Initiation.Event`](../PhilLib/Action/Initiation.lean#L24) · [`Initiation.Source`](../PhilLib/Action/Initiation.lean#L27) · [`Initiation.Exclusive`](../PhilLib/Action/Initiation.lean#L31) | Track an agent contribution through event paths and test exclusion of direct co-causes. |
| Historical alternatives and accountability | [`Histories.Model`](../PhilLib/Action/Histories.lean#L14) · [`Histories.Deterministic`](../PhilLib/Action/Histories.lean#L27) · [`Histories.Alternative`](../PhilLib/Action/Histories.lean#L30) · [`Histories.Settled`](../PhilLib/Action/Histories.lean#L34) · [`Histories.Requires`](../PhilLib/Action/Histories.lean#L83) · [`Histories.OwnSource`](../PhilLib/Action/Histories.lean#L104) | Vary the granularity of actions with past and laws fixed, then compare requirements for responsibility. |
| Moral reports and practical attitudes | [`MoralClaims.Practice`](../PhilLib/Metaethics/Realism.lean#L14) · [`MoralClaims.Cognitive`](../PhilLib/Metaethics/Realism.lean#L21) · [`MoralClaims.Expressive`](../PhilLib/Metaethics/Realism.lean#L25) · [`MoralClaims.Pure`](../PhilLib/Metaethics/Realism.lean#L28) · [`MoralClaims.Minimal`](../PhilLib/Metaethics/Realism.lean#L35) · [`MoralClaims.Robust`](../PhilLib/Metaethics/Realism.lean#L41) · [`MoralClaims.Error`](../PhilLib/Metaethics/Realism.lean#L44) | Separate the type of commitment from actual truth and from invariance under a change of standards. |
| Embedding a normative judgment | [`NormEmbedding.Point`](../PhilLib/Metaethics/Embedding.lean#L13) · [`NormEmbedding.admits`](../PhilLib/Metaethics/Embedding.lean#L22) · [`NormEmbedding.Accept`](../PhilLib/Metaethics/Embedding.lean#L25) · [`NormEmbedding.AtStates`](../PhilLib/Metaethics/Embedding.lean#L33) · [`NormEmbedding.update`](../PhilLib/Metaethics/Embedding.lean#L117) · [`NormEmbedding.factual`](../PhilLib/Metaethics/Embedding.lean#L121) | Track the content of an utterance in mixed arguments and its effect on factual commitments. |
| Basic liberties and public support | [`Civic.Scheme`](../PhilLib/Politics/Liberties.lean#L19) · [`Civic.Overlap`](../PhilLib/Politics/Liberties.lean#L39) · [`Civic.Common`](../PhilLib/Politics/Liberties.lean#L42) · [`Civic.Basic`](../PhilLib/Politics/Liberties.lean#L72) | Separate a common minimum of liberties from pairwise social rights and shared grounds of support. |
| Institutional priority and equality | [`Fairness.Scheme`](../PhilLib/Politics/Distribution.lean#L14) · [`Fairness.Eligible`](../PhilLib/Politics/Distribution.lean#L20) · [`Fairness.Beats`](../PhilLib/Politics/Distribution.lean#L23) · [`Fairness.Chosen`](../PhilLib/Politics/Distribution.lean#L48) · [`Fairness.Same`](../PhilLib/Politics/Distribution.lean#L102) | Compare priority constraints, the minimum of primary goods and equality under conversion to welfare. |
| Chain of title | [`Title.Transfer`](../PhilLib/Politics/Entitlement.lean#L18) · [`Title.History`](../PhilLib/Politics/Entitlement.lean#L24) · [`Title.Chain`](../PhilLib/Politics/Entitlement.lean#L35) · [`Title.Entitled`](../PhilLib/Politics/Entitlement.lean#L40) · [`Title.Valid`](../PhilLib/Politics/Entitlement.lean#L88) | Track an original acquisition and a sequence of transfers for a single holding. |
| Systemic membership and authority | [`Recognition.System`](../PhilLib/Law/Validity.lean#L17) · [`Recognition.Incorporated`](../PhilLib/Law/Validity.lean#L23) · [`Recognition.Authority`](../PhilLib/Law/Validity.lean#L26) | Separate recognition conventions from a presumptive reason for action. |
| Admissible readings | [`Statute.Method`](../PhilLib/Law/Interpretation.lean#L16) · [`Statute.Secure`](../PhilLib/Law/Interpretation.lean#L19) · [`Statute.purpose`](../PhilLib/Law/Interpretation.lean#L42) · [`Statute.intent`](../PhilLib/Law/Interpretation.lean#L45) | Compare holdings secure on all readings selected by a given method. |
| Institutional and historical artwork status | [`Art.Archive`](../PhilLib/Aesthetics/Art.lean#L18) · [`Art.Institutional`](../PhilLib/Aesthetics/Art.lean#L28) · [`Art.Follows`](../PhilLib/Aesthetics/Art.lean#L32) · [`Art.Historical`](../PhilLib/Aesthetics/Art.lean#L36) | Track acts of conferral and legitimate modes of attention to previous works. |
| Aesthetic value and judgment | [`Taste.Formal`](../PhilLib/Aesthetics/Judgment.lean#L17) · [`Taste.Contextual`](../PhilLib/Aesthetics/Judgment.lean#L20) · [`Taste.Panel`](../PhilLib/Aesthetics/Judgment.lean#L50) · [`Taste.Shared`](../PhilLib/Aesthetics/Judgment.lean#L59) | Separate formal bases, critical categories and variation in judgments across observers. |
| Predecessor by deletion | [`FregeStep.zero`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L17) · [`FregeStep.erase`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L20) · [`FregeStep.Before`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L23) | Remove a member of a representative concept and compare the two abstract numbers. |
| Simply infinite systems | [`Positions.System`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L16) · [`Positions.Generated`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L28) · [`Positions.Induction`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L31) · [`Positions.transport`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L73) · [`Positions.Preserves`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L77) | Transport the base and successor structure by counting steps to a point. |
| Witness verification | [`Witnesses.Present`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L20) · [`Witnesses.Named`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L32) · [`Witnesses.Irrefutable`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L28) · [`Witnesses.Extract`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L68) | Distinguish a witness now from a specific irrefutable instance and irrefutable existence. |
| Consistency in a formal game | [`FormalGame.Consistent`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L18) · [`FormalGame.Nontrivial`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L21) · [`FormalGame.Explosive`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L24) · [`FormalGame.Play`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L72) | Compare absence of absurdity, nontriviality, solvability and truth under an intended interpretation. |
| Mathematical existence and access | [`MathAccess.Platonism`](../PhilLib/PhilosophyOfMathematics/Access.lean#L35) · [`MathAccess.Access`](../PhilLib/PhilosophyOfMathematics/Access.lean#L38) · [`MathAccess.Causal`](../PhilLib/PhilosophyOfMathematics/Access.lean#L41) | Relate abstraction and mind independence to a separate criterion of de re knowledge. |
| Fit and basing | [`Evidence.Evidentialist`](../PhilLib/Epistemology/Evidence.lean#L45) · [`Evidence.Fit`](../PhilLib/Epistemology/Evidence.lean#L49) · [`Evidence.Based`](../PhilLib/Epistemology/Basing.lean#L29) | Holding a belief on an appropriate basis adds a condition to propositional fit. |
| Selection cardinality | [`Counterfactual.CEM`](../PhilLib/Logic/Counterfactual.lean#L25) · [`Counterfactual.Single`](../PhilLib/Logic/SelectionMaps.lean#L18) · [`Counterfactual.CEMFor`](../PhilLib/Logic/Counterfactual.lean#L144) | All consequents can detect any pair of distinct alternatives. Restricted tests need only agree on the selected set. Neither test requires a witness. |
| Fusion and overlap | [`Mereology.Fusion`](../PhilLib/Metaphysics/Mereology.lean#L67) · [`Mereology.Overlap`](../PhilLib/Metaphysics/Mereology.lean#L21) · [`Mereology.StrongSupplementation`](../PhilLib/Metaphysics/Mereology.lean#L24) | Overlap tests can identify a fusion without guaranteeing that there is one. |
| Objective risk | [`Decision.Lottery`](../PhilLib/Decision/Lottery.lean#L16) · [`Decision.EU`](../PhilLib/Decision/Lottery.lean#L24) · [`Decision.pool`](../PhilLib/Decision/Lottery.lean#L31) | Normalized utilities are compared by cross multiplication on nonempty ticket lists. |
| Subjective representation | [`Decision.Scores`](../PhilLib/Decision/Subjective.lean#L19) · [`Decision.Scale`](../PhilLib/Decision/Subjective.lean#L27) · [`Decision.Aligned`](../PhilLib/Decision/Subjective.lean#L45) · [`Decision.Represents`](../PhilLib/Decision/Subjective.lean#L49) | Single-state acts recover weights in benchmark units from a supplied additive score. |
| Ambiguity and sure-thing cancellation | [`Decision.Ambiguity`](../PhilLib/Decision/Ambiguity.lean#L23) · [`Decision.maxmin`](../PhilLib/Decision/Ambiguity.lean#L33) · [`Decision.SureThing`](../PhilLib/Decision/Ambiguity.lean#L57) · [`Decision.Urn.Ellsberg`](../PhilLib/Decision/Ambiguity.lean#L106) | Varying a common payoff can change which distribution is worst for each act. |
| Arrow conditions | [`SocialChoice.Ballot`](../PhilLib/Social/Arrow.lean#L20) · [`SocialChoice.Welfare`](../PhilLib/Social/Arrow.lean#L28) · [`SocialChoice.Ordered`](../PhilLib/Social/Arrow.lean#L82) · [`SocialChoice.IIA`](../PhilLib/Social/Arrow.lean#L92) · [`SocialChoice.Pareto`](../PhilLib/Social/Arrow.lean#L88) · [`SocialChoice.Decisive`](../PhilLib/Social/Arrow.lean#L107) | Unrestricted strict individual rankings supply comparison profiles. Social ties remain possible in the definition. |
| Choice and manipulation | [`SocialChoice.Choice`](../PhilLib/Social/Strategy.lean#L18) · [`SocialChoice.StrategyProof`](../PhilLib/Social/Strategy.lean#L24) · [`SocialChoice.Manipulable`](../PhilLib/Social/Strategy.lean#L233) · [`SocialChoice.RangeTop`](../PhilLib/Social/Range.lean#L55) · [`SocialChoice.narrow`](../PhilLib/Social/Range.lean#L64) | Only attainable outcomes enter the range-relative dictatorship conclusion. |
| Presumptive authority and practical requirement | [`Recognition.Authority`](../PhilLib/Law/Validity.lean#L26) · [`Recognition.Circumstances`](../PhilLib/Law/Validity.lean#L95) · [`Recognition.Required`](../PhilLib/Law/Validity.lean#L101) | A grave defect may defeat a rule’s own authority even if an independent reason still requires the same action. |
| Conditional calibration | [`InferenceReliability.Trial`](../PhilLib/Epistemology/InferentialReliability.lean#L17) · [`InferenceReliability.Inference`](../PhilLib/Epistemology/InferentialReliability.lean#L23) · [`InferenceReliability.Conditional`](../PhilLib/Epistemology/InferentialReliability.lean#L36) · [`InferenceReliability.Unconditional`](../PhilLib/Epistemology/InferentialReliability.lean#L33) · [`InferenceReliability.Supported`](../PhilLib/Epistemology/InferentialReliability.lean#L40) | Calibration conditions on truth while the support test asks separately about justification of the actual premises. |
| Continuity of method | [`MethodTracking.Episode`](../PhilLib/Epistemology/MethodTracking.lean#L18) · [`MethodTracking.Detects`](../PhilLib/Epistemology/MethodTracking.lean#L25) · [`MethodTracking.Retains`](../PhilLib/Epistemology/MethodTracking.lean#L30) · [`MethodTracking.Through`](../PhilLib/Epistemology/MethodTracking.lean#L35) · [`MethodTracking.SafeBy`](../PhilLib/Epistemology/MethodTracking.lean#L39) | A world can host belief based on a different method. The actual basis can be held fixed in two distinct counterfactual tests. |
| Empirical structure | [`Science.StructureFit.Renaming`](../PhilLib/Science/StructuralAdequacy.lean#L17) · [`Science.StructureFit.FitsUpTo`](../PhilLib/Science/StructuralAdequacy.lean#L33) · [`Science.StructureFit.Structural`](../PhilLib/Science/StructuralAdequacy.lean#L38) · [`Science.StructureFit.Empirical`](../PhilLib/Science/StructuralAdequacy.lean#L41) · [`Science.StructureFit.Closed`](../PhilLib/Science/StructuralAdequacy.lean#L44) | One permutation must align all tested answers in one model. Closure under relabeling restores literal fit. |
| Two relations of support | [`Nicod.Direct`](../PhilLib/Science/NicodDirect.lean#L17) · [`Nicod.Transfer`](../PhilLib/Science/NicodDirect.lean#L20) · [`Nicod.Extends`](../PhilLib/Science/NicodDirect.lean#L24) | Direct instances and pointwise-equivalence closure can be assessed separately. |
| Act conditionals and interventions | [`ConditionalChoice.Data`](../PhilLib/Decision/ConditionalChoice.lean#L15) · [`ConditionalChoice.Conditional`](../PhilLib/Decision/ConditionalChoice.lean#L24) · [`ConditionalChoice.Mechanism`](../PhilLib/Decision/ConditionalChoice.lean#L59) · [`ConditionalChoice.Causal`](../PhilLib/Decision/ConditionalChoice.lean#L82) · [`ConditionalChoice.balanced`](../PhilLib/Decision/ConditionalChoice.lean#L41) | Separate observational row means, the sampling distribution and the mechanism used to evaluate interventions. |
| Attainment of a counterfactual threshold | [`Closeness.Order`](../PhilLib/Logic/Limit.lean#L19) · [`Closeness.Sphere`](../PhilLib/Logic/Limit.lean#L26) · [`Closeness.Nearest`](../PhilLib/Logic/Limit.lean#L30) · [`Closeness.Minima`](../PhilLib/Logic/Limit.lean#L34) · [`Closeness.Limit`](../PhilLib/Logic/Limit.lean#L38) | Contrast an accessible witness with universal quantification over nearest alternatives. |
| Standards for many-valued consequence | [`MixedStandards.strictTruth`](../PhilLib/Logic/MixedStandards.lean#L13) · [`MixedStandards.tolerant`](../PhilLib/Logic/MixedStandards.lean#L16) · [`MixedStandards.Mixed`](../PhilLib/Logic/MixedStandards.lean#L19) · [`MixedStandards.dual`](../PhilLib/Logic/MixedStandards.lean#L29) · [`MixedStandards.arrow`](../PhilLib/Logic/MixedStandards.lean#L116) · [`MixedStandards.SupportsMP`](../PhilLib/Logic/MixedStandards.lean#L149) | Vary designation and the choice of conditional while keeping the support values available for inspection. |
| Designation at accessible circumstances | [`Language.PartialDesignation.Stable`](../PhilLib/Language/PartialDesignation.lean#L18) · [`Language.PartialDesignation.Available`](../PhilLib/Language/PartialDesignation.lean#L22) · [`Language.PartialDesignation.Guarded`](../PhilLib/Language/PartialDesignation.lean#L27) · [`Language.PartialDesignation.Fixed`](../PhilLib/Language/PartialDesignation.lean#L32) · [`Language.PartialDesignation.Required`](../PhilLib/Language/PartialDesignation.lean#L36) | Compare identity where defined with continued designation and two treatments of missing bearers. |
| Material inference from sets of commitments | [`Language.MaterialInference.Practice`](../PhilLib/Language/MaterialInference.lean#L18) · [`Language.MaterialInference.unary`](../PhilLib/Language/MaterialInference.lean#L29) · [`Language.MaterialInference.Closed`](../PhilLib/Language/MaterialInference.lean#L36) · [`Language.MaterialInference.generated`](../PhilLib/Language/MaterialInference.lean#L50) | Compare all closed sets with the fragment generated by one premise at a time. |
| Recognition of an intended speech act | [`Language.Uptake.Hearing`](../PhilLib/Language/Uptake.lean#L13) · [`Language.Uptake.Content`](../PhilLib/Language/Uptake.lean#L20) · [`Language.Uptake.ForceKnown`](../PhilLib/Language/Uptake.lean#L23) · [`Language.Uptake.Recognized`](../PhilLib/Language/Uptake.lean#L26) · [`Language.Uptake.Conditions`](../PhilLib/Language/Uptake.lean#L29) · [`Language.Uptake.Certain`](../PhilLib/Language/Uptake.lean#L32) | Track possibilities retained by the hearer and distinguish understanding from performance. |
| Natural, controlled and total contrasts | [`Science.Mediation.System`](../PhilLib/Science/Mediation.lean#L18) · [`Science.Mediation.reduced`](../PhilLib/Science/Mediation.lean#L24) · [`Science.Mediation.fixed`](../PhilLib/Science/Mediation.lean#L28) · [`Science.Mediation.Total`](../PhilLib/Science/Mediation.lean#L32) · [`Science.Mediation.Controlled`](../PhilLib/Science/Mediation.lean#L35) · [`Science.Mediation.Natural`](../PhilLib/Science/Mediation.lean#L38) | Separate a direct intervention contrast from a total change after substituting a mediator equation. |
| Earlier sources and shared grounds | [`Testimony.UpstreamSource`](../PhilLib/Epistemology/Transmission.lean#L17) · [`Testimony.NoRelay`](../PhilLib/Epistemology/Transmission.lean#L76) · [`Testimony.Shared`](../PhilLib/Epistemology/Transmission.lean#L104) | Vary the location of the required knower and the number of speaker grounds retained by the hearer. |
| Conditional distributions under uncertain evidence | [`Credence.StableCell`](../PhilLib/Epistemology/Jeffrey.lean#L17) · [`Credence.Rigid`](../PhilLib/Epistemology/Jeffrey.lean#L21) · [`Credence.Mixture`](../PhilLib/Epistemology/Jeffrey.lean#L25) | Compare learning one certain answer with revising the weights of two answers while retaining both conditional distributions. |
| Restricting a knowability principle | [`RestrictedFitch.Possible`](../PhilLib/Logic/RestrictedFitch.lean#L17) · [`RestrictedFitch.Actual`](../PhilLib/Logic/RestrictedFitch.lean#L21) · [`RestrictedFitch.Closed`](../PhilLib/Logic/RestrictedFitch.lean#L25) · [`RestrictedFitch.Factual`](../PhilLib/Logic/RestrictedFitch.lean#L54) · [`RestrictedFitch.sees`](../PhilLib/Logic/RestrictedFitch.lean#L69) | Keep Boolean closure while varying admission of claims about knowledge. |
| Layers of scalar inference | [`Language.SecondaryImplicature.Primary`](../PhilLib/Language/SecondaryImplicature.lean#L18) · [`Language.SecondaryImplicature.Secondary`](../PhilLib/Language/SecondaryImplicature.lean#L31) · [`Language.SecondaryImplicature.Avoidable`](../PhilLib/Language/SecondaryImplicature.lean#L36) · [`Language.SecondaryImplicature.options`](../PhilLib/Language/SecondaryImplicature.lean#L97) | Separate nonbelief, consistency of a stronger belief and joint realization. |
| Context-wide presupposition checks | [`Language.ProjectionOrders.parallel`](../PhilLib/Language/ProjectionOrders.lean#L17) · [`Language.ProjectionOrders.Extends`](../PhilLib/Language/ProjectionOrders.lean#L23) · [`Language.ProjectionOrders.Symmetric`](../PhilLib/Language/ProjectionOrders.lean#L39) · [`Language.ProjectionOrders.input`](../PhilLib/Language/ProjectionOrders.lean#L50) · [`Language.ProjectionOrders.pair`](../PhilLib/Language/ProjectionOrders.lean#L53) · [`Language.ProjectionOrders.Uniform`](../PhilLib/Language/ProjectionOrders.lean#L73) | Change the scope of an order choice relative to the live worlds. |
| Shared and individual ignorance | [`Epistemology.FitchScope.CommonGap`](../PhilLib/Epistemology/FitchScope.lean#L17) · [`Epistemology.FitchScope.SeparateGaps`](../PhilLib/Epistemology/FitchScope.lean#L21) · [`Epistemology.FitchScope.Bits`](../PhilLib/Epistemology/FitchScope.lean#L66) | Vary the order of quantification over observers, dates and admitted truths. |
| Similarity and plausibility rankings | [`Interactions.Rankings`](../PhilLib/Logic/RankingAgreement.lean#L17) · [`Interactions.SameTies`](../PhilLib/Logic/RankingAgreement.lean#L20) · [`Interactions.FlatReading`](../PhilLib/Logic/RankingAgreement.lean#L24) · [`Interactions.DecidesAt`](../PhilLib/Logic/RankingAgreement.lean#L27) | Vary ties separately from the direction of an ordering to test a connection between revision and counterfactuals. |
| Alignment of model classes | [`Semantics.Alignment`](../PhilLib/Foundations/Alignment.lean#L17) · [`Semantics.Alignment.someMatch`](../PhilLib/Foundations/Alignment.lean#L26) · [`Semantics.Alignment.everyMatch`](../PhilLib/Foundations/Alignment.lean#L29) · [`Semantics.Alignment.join`](../PhilLib/Foundations/Alignment.lean#L92) | Keep two projections and an explicit class of joint cases. Test preservation of each verdict on the represented range. |
| Token assessment and propositional verdict | [`Standards.observations`](../PhilLib/Epistemology/Standards.lean#L59) · [`Standards.Matches`](../PhilLib/Epistemology/Standards.lean#L34) · [`Standards.SplitOn`](../PhilLib/Epistemology/Standards.lean#L39) · [`Standards.Clash`](../PhilLib/Epistemology/Standards.lean#L48) | An aligned observation links a particular token to a case and a proposition. The existence of a common verdict can fail. |
| Counterpart representation by a term | [`Language.Designation.GuardedCode`](../PhilLib/Language/Designation.lean#L23) · [`Language.Designation.RequiredCode`](../PhilLib/Language/Designation.lean#L27) · [`Language.Designation.StableCode`](../PhilLib/Language/Designation.lean#L31) | Test functional representation separately from stability and a requirement to designate. |
| Preference information at certainty and under risk | [`Preferences.atLeast`](../PhilLib/Social/Preferences.lean#L24) · [`Preferences.strictPart`](../PhilLib/Social/Preferences.lean#L21) · [`Preferences.Rule`](../PhilLib/Social/Preferences.lean#L111) · [`Preferences.Ordinal`](../PhilLib/Social/Preferences.lean#L118) · [`Preferences.Expected`](../PhilLib/Social/Preferences.lean#L121) | Read the comparison direction and prize domain before transporting a ranking. |
| Belief as universal support or a presented world | [`Tracking.Believes`](../PhilLib/Epistemology/Tracking.lean#L23) · [`Language.Implicature.Believes`](../PhilLib/Language/Implicature.lean#L45) · [`Science.Adequacy.Believes`](../PhilLib/Science/Adequacy.lean#L108) · [`Language.BeliefContent.projected`](../PhilLib/Language/BeliefContent.lean#L18) | Compare a point observation with live alternatives only after specifying which propositions distinguish worlds. |
| Positive designation and consequence | [`ManyValued.Consequence`](../PhilLib/Logic/ManyValued.lean#L98) · [`Semantics.Consequence`](../PhilLib/Foundations/Semantics.lean#L33) · [`ManyValued.supports`](../PhilLib/Logic/SupportSemantics.lean#L18) | Valuation restrictions stay inside the model type. Designation by truth support leaves negative support independent. |
| Numerical rates across interpretations | [`Agreement.Rate`](../PhilLib/Epistemology/Agreement.lean#L42) · [`Reliability.Rate`](../PhilLib/Epistemology/Reliability.lean#L28) · [`Standards.asReport`](../PhilLib/Epistemology/Standards.lean#L158) · [`Standards.asCutoff`](../PhilLib/Epistemology/Standards.lean#L162) | Preserve a numerator and denominator separately from their explanatory role. |
| Vocabulary size and admissible valuations | [`ManyValued.TwoLetters`](../PhilLib/Logic/AtomScope.lean#L17) · [`ManyValued.Allows`](../PhilLib/Logic/ManyValued.lean#L35) · [`ManyValued.Consequence`](../PhilLib/Logic/ManyValued.lean#L98) | A vocabulary restriction can erase a distinction in consequence even while changing the set of valuations. |
| Reports and ticket schedules | [`SleepingBeauty.Weights`](../PhilLib/Decision/SleepingBeauty.lean#L45) · [`SleepingBeauty.DaySignal`](../PhilLib/Decision/DaySignal.lean#L17) · [`SleepingBeauty.received`](../PhilLib/Decision/DaySignal.lean#L24) · [`SleepingBeauty.EvenTicket`](../PhilLib/Decision/DaySignal.lean#L67) | Updating a centered book and counting tickets across a trial require different inputs. |
| Evidence for a binary comparison | [`Comparison.BinaryClaim`](../PhilLib/Foundations/Regions.lean#L34) · [`Comparison.VerdictPair`](../PhilLib/Foundations/Regions.lean#L18) · [`Comparison.constraintAt`](../PhilLib/Foundations/Regions.lean#L51) · [`Comparison.occupies`](../PhilLib/Foundations/Regions.lean#L30) · [`Comparison.Strict`](../PhilLib/Logic/Comparison.lean#L29) · [`Comparison.CoversRegions`](../PhilLib/Foundations/Regions.lean#L159) | A pair of verdicts names a region of models. The same pair of predicates can satisfy multiple comparisons. |
| Ranges of modal judgments | [`Epistemology.boxAt`](../PhilLib/Epistemology/Knowledge.lean#L21) · [`Gettier.Model.knowledgeRange`](../PhilLib/Epistemology/Gettier.lean#L37) · [`Gettier.Model.jtbRange`](../PhilLib/Epistemology/Gettier.lean#L40) | Knowledge and justified true belief inspect different unions of alternatives. Equality of all box judgments determines a row when every predicate is available. |
| Finite directed reachability | [`Frame.Reach`](../PhilLib/Logic/Frames.lean#L105) · [`Ontological.Stable`](../PhilLib/Religion/Ontological.lean#L77) · [`Quantified.Increasing`](../PhilLib/Logic/Quantified.lean#L41) · [`Quantified.Decreasing`](../PhilLib/Logic/Quantified.lean#L37) | Transfer one predicate along a given path. Forward stability and backwards preservation have different directions. The source can reach itself in zero steps. |
| Recovery of alternatives from restricted tests | [`SuccessorTests.necessityReport`](../PhilLib/Logic/SuccessorTests.lean#L19) · [`SuccessorTests.RecoversRows`](../PhilLib/Logic/SuccessorTests.lean#L23) · [`SuccessorTests.RecoversCEM`](../PhilLib/Logic/SuccessorTests.lean#L28) · [`SuccessorTests.OmitsEach`](../PhilLib/Logic/SuccessorTests.lean#L33) · [`SuccessorTests.BooleanTests`](../PhilLib/Logic/SuccessorTests.lean#L123) | Profiles compare single points. Necessity reports aggregate a whole set. Finiteness and closure assumptions govern the passage between them. |

## Arguments and examples

Follow a result for its proof and scope. A case may combine an original argument with later responses or a new countermodel.

<a id="case-newcomb"></a>

### Newcomb's boxes

[Intervening on the act](Audit.md#phillibnewcombstatewise_gain) · [Evidential cutoff](Audit.md#phillibnewcombevidential_one) · [Disagreement and ties](Audit.md#phillibnewcombreversal_iff) · [Limits of joint recommendation](Audit.md#phillibnewcombrecommendation_conflict) · [Forecast and delayed settlement](Audit.md#phillibnewcombforecast_payoff) · [Holding prediction accuracy fixed](Audit.md#phillibnewcombrecover_forecast) · [Hit rates and full-box rates](Audit.md#phillibnewcombcorrectness_value) · [Changing the mechanism while preserving natural observations](Audit.md#phillibconditionalchoicemechanism_reversal)

[Primary passages, assumptions and tests](CaseFidelity.md#case-newcomb)

Related entries · [Causal decision theory](Theories.md#topic-cdt) · [Evidential decision theory](Theories.md#topic-edt) · [Identification of causal responses](Theories.md#topic-identification)

<a id="case-agreement"></a>

### Agreement with a common prior

[Common knowledge and agreement](Audit.md#phillibagreementcommon_iff_all_levels) · [Dropping shared assumptions](Audit.md#phillibagreementexamplemutual_disagreement) · [The original four equiprobable states](Audit.md#phillibagreementoriginalfour_state)

[Countermodel, transfer and limits](Countermodels.md#counter-agreement)

Related entries · [Aumann agreement](Theories.md#topic-agreement)

<a id="case-gettier"></a>

### Gettier Case II

[From relevant truth to justified belief](Audit.md#phillibgettierjtb_of_knows) · [The Ford disjunction](Audit.md#phillibgettierfordfalse_lemma) · [Three accepted disjunctions](Audit.md#phillibfalselemmascitiesthree_inferences) · [Which alternatives survive reduction](Audit.md#phillibfalselemmascitiesknowledge_iff) · [Acceptance and deductive support](Audit.md#phillibfalselemmasstep_jtb) · [Coverage of relevant possibilities](Audit.md#phillibepistemologyrelevant_iff_covered) · [The misprinted report](Audit.md#phillibcausalknowledgereport_bare) · [Transfer along actual deductions](Audit.md#phillibfalselemmasleast_basis)

[Primary passages, assumptions and tests](CaseFidelity.md#case-gettier)

Related entries · [Causal theory of knowledge](Theories.md#topic-causal-knowledge) · [Epistemic closure](Theories.md#topic-closure) · [No false lemmas](Theories.md#topic-false-lemmas) · [Justified true belief](Theories.md#topic-jtb) · [Relevant alternatives](Theories.md#topic-relevant)

<a id="case-fitch"></a>

### Knowability and the Moore conjunction

[Frame conditions for knowledge](Audit.md#phillibepistemologyof_reflexive) · [The Moore conjunction](Audit.md#phillibepistemologymoore_unknowable) · [When knowability collapses](Audit.md#phillibepistemologyknowable_iff_omniscient)

[Countermodel, transfer and limits](Countermodels.md#counter-fitch)

Related entries · [Relational knowledge and belief](Theories.md#topic-epistemic) · [Fitch knowability paradox](Theories.md#topic-knowability)

<a id="case-knowledge"></a>

### Implicit versus explicit definition of knowledge

[Uniqueness of the epistemic expansion](Audit.md#phillibepistemologybeliefscopelower_admissible) · [The expressive boundary](Audit.md#phillibepistemologybeliefscopelocality) · [Implicit determination and explicit expression](Audit.md#phillibepistemologybeliefscopeexpresses_cell_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-knowledge)

Related entries · [Knowledge defined in terms of belief](Theories.md#topic-definability) · [Reflexive transitive frames](Theories.md#topic-s4)

<a id="case-zoo"></a>

### The zebra and the disguised mule

[Tracking the zoo premises](Audit.md#phillibtrackingzoozebra_entails) · [A believed but untracked conclusion](Audit.md#phillibtrackingzooconclusion_believed) · [Safety and sensitivity diverge](Audit.md#phillibtrackingzoozebra_not_safe_two)

[Countermodel, transfer and limits](Countermodels.md#counter-zoo)

Related entries · [Epistemic closure](Theories.md#topic-closure) · [Safety](Theories.md#topic-safety) · [Truth tracking](Theories.md#topic-tracking)

<a id="case-announcement"></a>

### The self-defeating announcement

[Success and persistence](Audit.md#phillibpublicannouncementpersistent_implies_successful) · [Self-defeat of Moore announcements](Audit.md#phillibpublicannouncementmoore_self_refuting)

[Countermodel, transfer and limits](Countermodels.md#counter-announcement)

Related entries · [Public announcement logic](Theories.md#topic-pal)

<a id="case-frankfurt"></a>

### The standby intervener

[Outcome alternatives and intervention](Audit.md#phillibagencyfrankfurt) · [The disputed sufficiency premise](Audit.md#phillibagencypap_conflict) · [Fallible warning and intervention](Audit.md#phillibagencymissed_alarm_iff) · [Responsibility in the comparison case](Audit.md#phillibagencystandby_trilemma) · [Eligibility and alternative possibilities](Audit.md#phillibagencyeligible_conflict_iff)

[Primary passages, assumptions and tests](CaseFidelity.md#case-frankfurt)

Related entries · [Principle of alternative possibilities](Theories.md#topic-alternatives) · [Moral responsibility](Theories.md#topic-responsibility)

<a id="case-chisholm"></a>

### The contrary-to-duty puzzle

[Two translations of violated duty](Audit.md#phillibdeonticno_ideal)

[Countermodel, transfer and limits](Countermodels.md#counter-chisholm)

Related entries · [Monadic and dyadic obligation](Theories.md#topic-deontic)

<a id="case-addition"></a>

### The Repugnant Conclusion

[The value of an added life](Audit.md#phillibpopulationtotal_addition) · [Uniform low-welfare populations](Audit.md#phillibpopulationaverage_uniform)

[Countermodel, transfer and limits](Countermodels.md#counter-addition)

Related entries · [Average utilitarian population ranking](Theories.md#topic-average) · [Critical-level population ranking](Theories.md#topic-critical) · [Total utilitarian population ranking](Theories.md#topic-total)

<a id="case-sen"></a>

### The book profile and political rights

[Rights and a majority cycle](Audit.md#phillibsocialchoicesensame_constraints) · [A profile at a time](Audit.md#phillibsocialchoicesenrightsscopeviable_safe) · [A trilemma after excluding unsafe profiles](Audit.md#phillibsocialchoicesenrightsscopetrilemma_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-sen)

Related entries · [Independence of irrelevant alternatives](Theories.md#topic-iia) · [Sen liberalism and Pareto](Theories.md#topic-liberal) · [Majority voting and the Condorcet cycle](Theories.md#topic-majority)

<a id="case-condorcet"></a>

### A majority cycle

[Three-person majority](Audit.md#phillibsocialchoicestrictrankingasym) · [Condorcet witness](Audit.md#phillibsocialchoicecondorcetindividual_orders)

[Countermodel, transfer and limits](Countermodels.md#counter-condorcet)

Related entries · [Majority voting and the Condorcet cycle](Theories.md#topic-majority)

<a id="case-king"></a>

### Empty descriptions and negation

[Negation and presupposition](Audit.md#philliblanguagedefined_iff) · [Russellian scope](Audit.md#philliblanguagethe_iff) · [Unique description as quantification](Audit.md#philliblanguagemonadicno_rival_iff) · [Two scopes of negation](Audit.md#philliblanguagemonadicscope_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-king)

Related entries · [Russellian descriptions](Theories.md#topic-descriptions) · [Monadic quantification with equality](Theories.md#topic-monadic) · [Presuppositional descriptions](Theories.md#topic-presupposition)

<a id="case-venus"></a>

### The morning and evening star

[Identity across worlds](Audit.md#philliblanguagenecessary_identity) · [Co-reference and recognition](Audit.md#philliblanguagesubstitutable)

[Countermodel, transfer and limits](Countermodels.md#counter-venus)

Related entries · [Rigid designation](Theories.md#topic-rigid) · [Sense and reference](Theories.md#topic-sense)

<a id="case-liar"></a>

### The liar sentence

[Fixed points and bivalence](Audit.md#phillibtruthfixed_iff) · [Solutions under four semantics](Audit.md#phillibtruthk3_iff) · [Consistency, uniqueness and grounded names](Audit.md#philliblanguagefixedpointtruthfixed_on_grounded)

[Countermodel, transfer and limits](Countermodels.md#counter-liar)

Related entries · [Strong Kleene logic](Theories.md#topic-k3) · [Kripke fixed-point theory of truth](Theories.md#topic-kripke-truth) · [Liar paradox and semantic fixed points](Theories.md#topic-liar) · [Logic of Paradox](Theories.md#topic-lp)

<a id="case-sorites"></a>

### A shifting boundary

[Disagreement and gaps](Audit.md#phillibvaguenessconsistent) · [Moving sorites boundaries](Audit.md#phillibvaguenessboundary)

[Countermodel, transfer and limits](Countermodels.md#counter-sorites)

Related entries · [Sorites arguments](Theories.md#topic-sorites) · [Supervaluationism](Theories.md#topic-supervaluation)

<a id="case-t"></a>

### Normality alone does not yield reflexivity

[Soundness of the Hilbert rules](Audit.md#phillibmodaleval_propositional) · [Refuting derivability of T](Audit.md#phillibmodalvalid_t_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-t)

Related entries · [Classical propositional semantics](Theories.md#topic-classical) · [Normal modal logic K](Theories.md#topic-normal)

<a id="case-barcan"></a>

### Barcan and converse directions

[Quantification across one edge](Audit.md#phillibquantifiedbarcan_iff) · [Symmetric and directed frames](Audit.md#phillibquantifiedsymmetric_equivalence)

[Countermodel, transfer and limits](Countermodels.md#counter-barcan)

Related entries · [Quantified modal logic](Theories.md#topic-quantified)

<a id="case-spheres"></a>

### Two qualitatively symmetric spheres

[Which profiles determine identity](Audit.md#phillibidentityleibniz) · [Two symmetric spheres](Audit.md#phillibidentityspheresexchange) · [The cost of invariant vocabulary](Audit.md#phillibidentityspherespii_strict_leibniz)

[Countermodel, transfer and limits](Countermodels.md#counter-spheres)

Related entries · [Identity of indiscernibles](Theories.md#topic-indiscernibles)

<a id="case-memory"></a>

### Memory links and persistence

[Direct connections and chains](Audit.md#phillibpersonalidentitycontinuous_transitive) · [Memory and label preservation](Audit.md#phillibpersonalidentitymemory_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-memory)

Related entries · [Psychological continuity](Theories.md#topic-continuity)

<a id="case-fission"></a>

### One predecessor and two successors

[Fission as a three-way conflict](Audit.md#phillibpersonalidentitysplitbranches) · [Fusion despite forward uniqueness](Audit.md#phillibpersonalidentityfusionno_split_insufficient) · [Delayed competition](Audit.md#phillibpersonalidentitydelayedsplitlocal_failure)

[Countermodel, transfer and limits](Countermodels.md#counter-fission)

Related entries · [Nonbranching criteria for persistence](Theories.md#topic-nonbranching)

<a id="case-law-v"></a>

### The diagonal objection to unrestricted extensions

[Diagonal obstruction](Audit.md#phillibabstractionno_basiclawv) · [Coextension and number](Audit.md#phillibabstractionextensional_model)

[Countermodel, transfer and limits](Countermodels.md#counter-law-v)

Related entries · [Basic Law V and the diagonal objection](Theories.md#topic-extensions) · [Hume's Principle](Theories.md#topic-hume)

<a id="case-ontological"></a>

### Possible necessity and competing possibilities

[Two uses of possible necessity](Audit.md#phillibontologicalactual_iff_symmetric) · [Forward and reverse arguments](Audit.md#phillibontologicallocal_of_stable) · [Competing possibility premises](Audit.md#phillibontologicalpremises_conflict)

[Countermodel, transfer and limits](Countermodels.md#counter-ontological)

Related entries · [Modal ontological arguments](Theories.md#topic-ontological)

<a id="case-confounding"></a>

### Observational agreement with different interventions

[Consistency without identification](Audit.md#phillibscienceconsistency) · [Coverage in a homogeneous class](Audit.md#phillibscienceidentified)

[Countermodel, transfer and limits](Countermodels.md#counter-confounding)

Related entries · [Identification of causal responses](Theories.md#topic-identification)

<a id="case-ravens"></a>

### The white shoe and the black raven

[Invariance under contraposition](Audit.md#phillibravenscontraposition) · [Weakening the invariance premise](Audit.md#phillibravenscontraposition_trilemma) · [White and black shoes](Audit.md#phillibravenswhite_shoe_conflict) · [Bayesian backgrounds for one observation](Audit.md#phillibravenscells_realized) · [Changing the prior information](Audit.md#phillibravensscopenonblack_predicts)

[Countermodel, transfer and limits](Countermodels.md#counter-ravens)

Related entries · [Bayesian relevance confirmation](Theories.md#topic-bayesian) · [Hempel's paradox of confirmation](Theories.md#topic-hempel) · [Positive-instance confirmation](Theories.md#topic-nicod)

<a id="case-merging"></a>

### Conservativity under vocabulary change

[Conservative translations](Audit.md#phillibsemanticstranslationconservative_of_expansions) · [Uniform substitution](Audit.md#phillibmodalsubstitution)

[Countermodel, transfer and limits](Countermodels.md#counter-merging)

Related entries · [Modal substitution and bounded morphisms](Theories.md#topic-modal-maps) · [Theory interpretation and conservativity](Theories.md#topic-translations)

<a id="case-quantifier-order"></a>

### A shared witness and the diagonal relation

[A shared witness or one per individual](Audit.md#philliblanguagemonadicorders)

[Countermodel, transfer and limits](Countermodels.md#counter-quantifier-order)

Related entries · [First-order logic](Theories.md#topic-first-order)

<a id="case-empty-term"></a>

### An empty name and the two quantifier rules

[Testing a name by self-identity](Audit.md#phillibfofreenegative_identity) · [Exact side condition on two rules](Audit.md#phillibfofreeui_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-empty-term)

Related entries · [First-order logic](Theories.md#topic-first-order) · [Free logic](Theories.md#topic-free)

<a id="case-information-growth"></a>

### The chain, the diamond and the fork

[The classical boundary](Audit.md#phillibipcem_dne) · [Intermediate frame conditions](Audit.md#phillibipcprelinearity_iff) · [Chain, diamond and fork](Audit.md#phillibipcclassical_strict) · [Intermediate principles as modal frame tests](Audit.md#phillibipcweak_convergence)

[Countermodel, transfer and limits](Countermodels.md#counter-information-growth)

Related entries · [Classical propositional semantics](Theories.md#topic-classical) · [Intuitionistic logic](Theories.md#topic-intuitionistic) · [Jankov logic](Theories.md#topic-kc) · [Gödel–Dummett logic](Theories.md#topic-lc) · [Reflexive transitive frames](Theories.md#topic-s4) · [Equivalence frames](Theories.md#topic-s5)

<a id="case-axiom-inclusion"></a>

### Comparing S4 and KD45 theorem sets

[When a frame validates a calculus](Audit.md#phillibmodalvalidates_iff) · [Strict extensions and independent theorem sets](Audit.md#phillibmodalk_kd)

[Countermodel, transfer and limits](Countermodels.md#counter-axiom-inclusion)

Related entries · [Modal correspondence for D, T, B, 4 and 5](Theories.md#topic-frames) · [Serial transitive Euclidean frames](Theories.md#topic-kd45) · [Normal modal logic K](Theories.md#topic-normal) · [Reflexive transitive frames](Theories.md#topic-s4) · [Equivalence frames](Theories.md#topic-s5)

<a id="case-gettier-one"></a>

### Gettier Case I and the job applicant

[The successful applicant](Audit.md#phillibfalselemmasjobentailment) · [The added hiring alternatives](Audit.md#phillibfalselemmasjobrelevant_iff) · [Acceptance and deductive support](Audit.md#phillibfalselemmasstep_jtb) · [Changing the winner’s pocket](Audit.md#phillibfalselemmasjobvary_count) · [Two checks on lucky conclusions](Audit.md#phillibfalselemmasaugmentation_strict) · [Transfer along actual deductions](Audit.md#phillibfalselemmasleast_basis)

[Primary passages, assumptions and tests](CaseFidelity.md#case-gettier-one)

Related entries · [Epistemic closure](Theories.md#topic-closure) · [No false lemmas](Theories.md#topic-false-lemmas) · [Justified true belief](Theories.md#topic-jtb) · [Relevant alternatives](Theories.md#topic-relevant)

<a id="case-barn"></a>

### A real barn among façades

[Direct observation in Barn County](Audit.md#phillibfalselemmasbarndirect) · [Two checks on lucky conclusions](Audit.md#phillibfalselemmasaugmentation_strict) · [From perceptual cues to a relevant rival](Audit.md#phillibfalselemmasbarncue_reduction)

[Primary passages, assumptions and tests](CaseFidelity.md#case-barn)

Related entries · [No false lemmas](Theories.md#topic-false-lemmas) · [Justified true belief](Theories.md#topic-jtb) · [Relevant alternatives](Theories.md#topic-relevant) · [Process reliabilism](Theories.md#topic-reliabilism)

<a id="case-demon"></a>

### Internal duplicates and reliability

[Demon and reference class](Audit.md#phillibreliabilitydemon_conflict)

[Countermodel, transfer and limits](Countermodels.md#counter-demon)

Related entries · [Epistemic externalism](Theories.md#topic-externalism) · [Epistemic internalism](Theories.md#topic-internalism) · [Process reliabilism](Theories.md#topic-reliabilism)

<a id="case-regress"></a>

### Stopping points, repetition and infinite defense

[Routes to a foundation](Audit.md#phillibregresstermination_iff) · [A structural Agrippan trilemma](Audit.md#phillibregresscircle_repeats) · [Infinite defenses and terminal bases](Audit.md#phillibregressinfinite_of_nonrepetition)

[Countermodel, transfer and limits](Countermodels.md#counter-regress)

Related entries · [Epistemic foundationalism](Theories.md#topic-foundationalism) · [Epistemic infinitism](Theories.md#topic-infinitism) · [Skeptical arguments](Theories.md#topic-skepticism)

<a id="case-rivals"></a>

### Rival coherent systems

[Collective deductive support](Audit.md#phillibcoherencetriple_coherent) · [Incompatible coherent systems](Audit.md#phillibcoherencerival_systems)

[Countermodel, transfer and limits](Countermodels.md#counter-rivals)

Related entries · [Epistemic coherentism](Theories.md#topic-coherentism)

<a id="case-paddock"></a>

### A disguised alternative and closure

[Shifting the painted-mule standard](Audit.md#phillibskepticismpaddockadmissible) · [A closure challenge at the zoo](Audit.md#phillibskepticismpaddockskeptical_argument)

[Countermodel, transfer and limits](Countermodels.md#counter-paddock)

Related entries · [Epistemic closure](Theories.md#topic-closure) · [Epistemic contextualism](Theories.md#topic-contextualism) · [Relevant alternatives](Theories.md#topic-relevant) · [Skeptical arguments](Theories.md#topic-skepticism) · [Truth tracking](Theories.md#topic-tracking)

<a id="case-evidence-twins"></a>

### Evidence as knowledge under a shared narrow description

[Mental determination and evidence](Audit.md#phillibevidencementalism_iff) · [Known truths under a shared narrow description](Audit.md#phillibevidencepair_twins) · [An evidentialist rule can separate twins](Audit.md#phillibevidenceexternal_verdict) · [When the description includes knowledge](Audit.md#phillibevidencebase_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-evidence-twins)

Related entries · [Evidentialism](Theories.md#topic-evidentialism) · [Epistemic externalism](Theories.md#topic-externalism) · [Epistemic internalism](Theories.md#topic-internalism) · [Knowledge-first epistemology](Theories.md#topic-knowledge-first)

<a id="case-singleton"></a>

### Socrates and his singleton

[Fine’s singleton objection](Audit.md#phillibessencemembership_necessary) · [Which singleton assumptions can coexist?](Audit.md#phillibessencepair_setting)

[Countermodel, transfer and limits](Countermodels.md#counter-singleton)

Related entries · [Ontological dependence](Theories.md#topic-dependence) · [Essentialism](Theories.md#topic-essentialism)

<a id="case-statue"></a>

### A statue and its clay

[The statue and its material](Audit.md#phillibconstitutionidentity_at_issue) · [Actual coincidence and modal divergence](Audit.md#phillibconstitutionscenario_at_issue)

[Countermodel, transfer and limits](Countermodels.md#counter-statue)

Related entries · [Material constitution](Theories.md#topic-constitution)

<a id="case-replicas"></a>

### Resembling qualities in distinct bundles

[Exact resemblance classes](Audit.md#phillibqualitiesinstantiates_iff) · [Duplicate bundles and identity](Audit.md#phillibqualitiesreplica_failure)

[Countermodel, transfer and limits](Countermodels.md#counter-replicas)

Related entries · [Bundle theory](Theories.md#topic-bundle) · [Identity of indiscernibles](Theories.md#topic-indiscernibles) · [Trope theory](Theories.md#topic-tropes) · [Realism about universals](Theories.md#topic-universals)

<a id="case-slices"></a>

### A fusion missing a temporal slice

[Instantaneous parts and overlap fusion](Audit.md#phillibpersistencesliced_fusion) · [When fusion recovers slicing](Audit.md#phillibpersistencesliced_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-slices)

Related entries · [Perdurantism](Theories.md#topic-perdurantism)

<a id="case-twin-earth"></a>

### Twin Earth and the extension of a natural kind term

[Twin Earth and the two determination principles](Audit.md#philliblanguageexternalismtwins_variation) · [How much the twin test detects](Audit.md#philliblanguageexternalismtwins_strict) · [Exemplars and extension](Audit.md#philliblanguageexternalismwaterextension_iff) · [From different classes to meaning](Audit.md#philliblanguageexternalismwaterchemical_variation) · [From designation to content](Audit.md#philliblanguageexternalismrigid_fixes)

[Primary passages, assumptions and tests](CaseFidelity.md#case-twin-earth)

Related entries · [Direct reference](Theories.md#topic-direct-reference) · [Rigid designation](Theories.md#topic-rigid) · [Semantic externalism](Theories.md#topic-semantic-externalism)

<a id="case-borrowing"></a>

### Borrowed names and identifying descriptions

[Identification by an associated description](Audit.md#philliblanguagetransmissiondescriptive_agreement) · [Transmission and direct contribution](Audit.md#philliblanguagetransmissiontracking_independent)

[Countermodel, transfer and limits](Countermodels.md#counter-borrowing)

Related entries · [Russellian descriptions](Theories.md#topic-descriptions) · [Direct reference](Theories.md#topic-direct-reference) · [Causal-historical theory of names](Theories.md#topic-names)

<a id="case-filtering"></a>

### Conjunct order and a definite description

[Partial descriptions in conjunction](Audit.md#philliblanguageprojectiondescription_after) · [Positive updates and order-sensitive licensing](Audit.md#philliblanguageprojectionupdate_conj)

[Countermodel, transfer and limits](Countermodels.md#counter-filtering)

Related entries · [Russellian descriptions](Theories.md#topic-descriptions) · [Presuppositional descriptions](Theories.md#topic-presupposition)

<a id="case-mckinsey"></a>

### The McKinsey reductio and its four removable commitments

[The armchair reductio](Audit.md#phillibarmchairreductio) · [From lexical extension to epistemic availability](Audit.md#phillibarmchairfixes_iff) · [Removing each premise of the externalist challenge](Audit.md#phillibarmchairtwo_closed)

[Countermodel, transfer and limits](Countermodels.md#counter-mckinsey)

Related entries · [Epistemic closure](Theories.md#topic-closure) · [Externalism and self-knowledge](Theories.md#topic-self-knowledge) · [Semantic externalism](Theories.md#topic-semantic-externalism)

<a id="case-sharing"></a>

### A valid consequent with an unrelated letter

[When variables must be shared](Audit.md#phillibrelevancetwin_pattern) · [A tautological consequent](Audit.md#phillibrelevancematerial)

[Countermodel, transfer and limits](Countermodels.md#counter-sharing)

Related entries · [Classical propositional semantics](Theories.md#topic-classical) · [Relevance logic](Theories.md#topic-relevance)

<a id="case-detach"></a>

### Material detachment with a glut

[When material detachment reintroduces explosion](Audit.md#phillibmanyvaluedlocal_detach) · [Structural closure with inconsistent premises](Audit.md#phillibmanyvaluedpremise_inclusion) · [First-degree correspondence](Audit.md#phillibrelevancesigned_truth)

[Countermodel, transfer and limits](Countermodels.md#counter-detach)

Related entries · [First-degree entailment](Theories.md#topic-fde) · [Strong Kleene logic](Theories.md#topic-k3) · [Logic of Paradox](Theories.md#topic-lp) · [Paraconsistent consequence](Theories.md#topic-paraconsistent) · [Relevance logic](Theories.md#topic-relevance)

<a id="case-ck"></a>

### CK with success or weak centering

[Frame conditions for ID and MP](Audit.md#phillibckid_iff) · [Independence of the two conditional extensions](Audit.md#phillibckselection_independence)

[Countermodel, transfer and limits](Countermodels.md#counter-ck)

Related entries · [Strict and variably strict conditionals](Theories.md#topic-conditional) · [Conditional proof systems](Theories.md#topic-conditional-calculi)

<a id="case-promotion"></a>

### Removing a defeater while one best alternative remains

[Rational monotonicity and ranked revision](Audit.md#phillibdefeasiblecompatible_iff) · [Strict hierarchy of strengthening rules](Audit.md#phillibdefeasiblepartial_smooth)

[Countermodel, transfer and limits](Countermodels.md#counter-promotion)

Related entries · [Strict and variably strict conditionals](Theories.md#topic-conditional) · [Conditional proof systems](Theories.md#topic-conditional-calculi) · [Ranked belief revision](Theories.md#topic-ranked)

<a id="case-final"></a>

### Next, until and recurrence at a terminal instant

[Where next can fail](Audit.md#phillibltltrace_ext) · [Fulfillment and the least solution](Audit.md#phillibltluntil_step) · [Repeated truth and stabilization](Audit.md#phillibltlfinite_limit)

[Countermodel, transfer and limits](Countermodels.md#counter-final)

Related entries · [Linear temporal logic](Theories.md#topic-linear-time)

<a id="case-disconnected"></a>

### Both tenses on disconnected dates

[Forward and backward linearity](Audit.md#phillibtenselin_iff) · [What the three tenses cover](Audit.md#phillibtenseever_iff) · [The exact scope of both tense tests](Audit.md#phillibtenseisolated_exchange)

[Countermodel, transfer and limits](Countermodels.md#counter-disconnected)

Related entries · [Branching time and future contingents](Theories.md#topic-branching) · [Eternalism](Theories.md#topic-eternalism) · [Presentism](Theories.md#topic-presentism) · [Prior tense logic](Theories.md#topic-prior)

<a id="case-causal-chain"></a>

### A flawed report and a common-cause prediction

[The misprinted report](Audit.md#phillibcausalknowledgereport_bare) · [Prediction through a common cause](Audit.md#phillibcausalknowledgeprediction_fork)

[Countermodel, transfer and limits](Countermodels.md#counter-causal-chain)

Related entries · [Causal theory of knowledge](Theories.md#topic-causal-knowledge)

<a id="case-apt"></a>

### Success through competence and nearby risk

[Accuracy, skill and rescue](Audit.md#phillibvirtuetrial_adroit) · [Aptness and safety](Audit.md#phillibvirtuetrial_safe) · [Higher-order assessment](Audit.md#phillibvirtuereflective_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-apt)

Related entries · [Safety](Theories.md#topic-safety) · [Virtue epistemology](Theories.md#topic-virtue)

<a id="case-dutch"></a>

### Sure loss and weak sure loss

[Finite Dutch book equivalence](Audit.md#phillibcredencedutch_iff) · [Weak losses and regularity](Audit.md#phillibcredenceweak_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-dutch)

Related entries · [Bayesian epistemology](Theories.md#topic-credence)

<a id="case-updating"></a>

### Conditionalization, certainty and zero prior mass

[Updating a book](Audit.md#phillibcredenceupdate_iff) · [Certainty without rescaling](Audit.md#phillibcredenceupdate_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-updating)

Related entries · [Bayesian epistemology](Theories.md#topic-credence)

<a id="case-teacher"></a>

### Testimony and the generation of knowledge

[The teacher and the trusting listener](Audit.md#phillibtestimonyexchange_iff) · [Inheritance and generation of justification](Audit.md#phillibtestimonygenerated_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-teacher)

Related entries · [Epistemology of testimony](Theories.md#topic-testimony)

<a id="case-roles"></a>

### Inferential role and truth across interpretations

[Empirical constraints on a lexicon](Audit.md#philliblanguagetruthconditionsfit_iff) · [Representing a practice by principal theories](Audit.md#philliblanguageinferentialrolerepresentation) · [When role and truth diverge](Audit.md#philliblanguageinferentialrolesound_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-roles)

Related entries · [Semantic inferentialism](Theories.md#topic-inferentialism) · [Truth-conditional semantics](Theories.md#topic-truth-conditional)

<a id="case-truth-hierarchy"></a>

### Typed truth, a partial fixed point and classical revision

[Consequence after adding a typed truth predicate](Audit.md#philliblanguagetarskiconservative) · [Classical agreement in a typed fragment](Audit.md#philliblanguagetarskirevision_one) · [Grounding and the named liar](Audit.md#philliblanguagefixedpointtruthgrounded_iff) · [Consistency, uniqueness and grounded names](Audit.md#philliblanguagefixedpointtruthfixed_on_grounded)

[Countermodel, transfer and limits](Countermodels.md#counter-truth-hierarchy)

Related entries · [Strong Kleene logic](Theories.md#topic-k3) · [Kripke fixed-point theory of truth](Theories.md#topic-kripke-truth) · [Liar paradox and semantic fixed points](Theories.md#topic-liar) · [Revision theory of truth](Theories.md#topic-revision-truth) · [Tarskian truth](Theories.md#topic-tarski) · [Truth-conditional semantics](Theories.md#topic-truth-conditional)

<a id="case-revision"></a>

### The liar, the truth teller and delayed reports

[Stability without grounding](Audit.md#philliblanguagerevisiontruthreport_delay) · [Unbounded delays along a chain of reports](Audit.md#philliblanguagerevisiontruthreport_stage) · [Oscillation of a truth revision sequence](Audit.md#phillibltllimit_dual)

[Countermodel, transfer and limits](Countermodels.md#counter-revision)

Related entries · [Kripke fixed-point theory of truth](Theories.md#topic-kripke-truth) · [Liar paradox and semantic fixed points](Theories.md#topic-liar) · [Linear temporal logic](Theories.md#topic-linear-time) · [Revision theory of truth](Theories.md#topic-revision-truth)

<a id="case-assertion"></a>

### A Gettier case under rival assertion norms

[Disagreement of assertion tests in the Ford case](Audit.md#philliblanguagespeechactsknowledge_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-assertion)

Related entries · [Justified true belief](Theories.md#topic-jtb) · [Speech act theory](Theories.md#topic-speech)

<a id="case-scalar"></a>

### Scalar alternatives and symmetry

[Removing a competitor and explicitly adding it](Audit.md#philliblanguageimplicaturerelevance_strict) · [Symmetric stronger alternatives](Audit.md#philliblanguageimplicaturecompetitors)

[Countermodel, transfer and limits](Countermodels.md#counter-scalar)

Related entries · [Gricean implicature](Theories.md#topic-grice)

<a id="case-block"></a>

### Two dates and the growing block

[Taking a witness outside a tense operator](Audit.md#phillibtemporalontologyscope_iff) · [Pairwise separation under turnover](Audit.md#phillibtemporalontologypresent_growing)

[Countermodel, transfer and limits](Countermodels.md#counter-block)

Related entries · [Eternalism](Theories.md#topic-eternalism) · [Presentism](Theories.md#topic-presentism)

<a id="case-inventory"></a>

### Local and unrestricted modal quantifiers

[Local quantification and nonactual witnesses](Audit.md#phillibinventoryall_iff) · [How many nonactual witnesses?](Audit.md#phillibinventoryrange_conflict)

[Countermodel, transfer and limits](Countermodels.md#counter-inventory)

Related entries · [Actualism](Theories.md#topic-actualism) · [Possibilism](Theories.md#topic-possibilism) · [Quantified modal logic](Theories.md#topic-quantified)

<a id="case-worlds"></a>

### Worldmates and accessibility

[Concrete worlds and worldbound individuals](Audit.md#phillibworldsworldbound) · [Accessibility and concrete ties](Audit.md#phillibworldssingles_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-worlds)

Related entries · [Counterpart theory](Theories.md#topic-counterparts) · [Modal realism](Theories.md#topic-realism-worlds) · [Equivalence frames](Theories.md#topic-s5)

<a id="case-twin-counterparts"></a>

### Two counterparts and a conjunction

[A representative in another world](Audit.md#phillibcounterpartpossibility_strict) · [Twins and multiple representation](Audit.md#phillibcounterpartconjunction_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-twin-counterparts)

Related entries · [Counterpart theory](Theories.md#topic-counterparts) · [Modal correspondence for D, T, B, 4 and 5](Theories.md#topic-frames) · [Modal realism](Theories.md#topic-realism-worlds)

<a id="case-resemblance-triangle"></a>

### The imperfect community of resembling objects

[Goodman's imperfect community](Audit.md#phillibnominalismtriangle_sharing) · [Companionship and exact reconstruction](Audit.md#phillibnominalismno_nesting)

[Countermodel, transfer and limits](Countermodels.md#counter-resemblance-triangle)

Related entries · [Nominalism](Theories.md#topic-nominalism)

<a id="case-substances"></a>

### Sortal criteria and changing properties

[Phase predicates in a career](Audit.md#phillibsubstancecareers_some) · [Reidentifying a bearer and identifying a dated record](Audit.md#phillibsubstanceprofile_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-substances)

Related entries · [Bundle theory](Theories.md#topic-bundle) · [Identity of indiscernibles](Theories.md#topic-indiscernibles) · [Substance theories](Theories.md#topic-substance)

<a id="case-laws"></a>

### Tied best systems and governing relations

[Inference from a governing relation](Audit.md#philliblawsinference_needed) · [Tied systems and accidental regularities](Audit.md#philliblawsstudy_theorem) · [Variation at fixed facts](Audit.md#philliblawssupervenes)

[Countermodel, transfer and limits](Countermodels.md#counter-laws)

Related entries · [Laws of nature](Theories.md#topic-laws) · [Realism about universals](Theories.md#topic-universals)

<a id="case-mental-kinds"></a>

### A realized mental property distinct from its physical realizer

[Physical kinds as their own realizers](Audit.md#phillibmindbodyidentity_realized) · [Realization and duplication](Audit.md#phillibmindbodytransfer) · [Which forms of dualism conflict with physicalist theses?](Audit.md#phillibmindbodydual_realization)

[Countermodel, transfer and limits](Countermodels.md#counter-mental-kinds)

Related entries · [Substance dualism](Theories.md#topic-dualism) · [Weak and strong supervenience](Theories.md#topic-individual) · [Physicalism](Theories.md#topic-physicalism) · [Property dualism](Theories.md#topic-property-dualism) · [Mind–brain identity](Theories.md#topic-type-identity)

<a id="case-latch"></a>

### A latch implemented by two distinct substrates

[Role preservation and finite behavior](Audit.md#phillibmachinetrace_role) · [Substrates of the same functional state](Audit.md#phillibmachinetype_iff) · [From roles to individual supervenience](Audit.md#phillibmachinefunctional_strong)

[Countermodel, transfer and limits](Countermodels.md#counter-latch)

Related entries · [Functionalism](Theories.md#topic-functionalism) · [Weak and strong supervenience](Theories.md#topic-individual) · [Physicalism](Theories.md#topic-physicalism) · [Mind–brain identity](Theories.md#topic-type-identity)

<a id="case-exclusion-causes"></a>

### Physical closure, mental sufficiency and exclusion

[Closure and exclusion](Audit.md#phillibexclusionsufficient_physical) · [Exchanging the order of causal quantifiers](Audit.md#phillibexclusionuniform_realizer) · [Substrates of the same functional state](Audit.md#phillibmachinetype_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-exclusion-causes)

Related entries · [Functionalism](Theories.md#topic-functionalism) · [Mental causation](Theories.md#topic-mental-causation) · [Physicalism](Theories.md#topic-physicalism) · [Property dualism](Theories.md#topic-property-dualism) · [Mind–brain identity](Theories.md#topic-type-identity)

<a id="case-hidden-question"></a>

### One hidden answer and one unmeasured observable

[When adequacy determines truth](Audit.md#phillibscienceadequacyrecovery_iff) · [Belief requirements for acceptance](Audit.md#phillibscienceadequacybelief_implication)

[Countermodel, transfer and limits](Countermodels.md#counter-hidden-question)

Related entries · [Constructive empiricism](Theories.md#topic-empiricism) · [Scientific realism](Theories.md#topic-scientific-realism)

<a id="case-failed-package"></a>

### Retaining a hypothesis and auxiliaries after a failed prediction

[The target of a failed prediction](Audit.md#phillibfalsificationdisjunction) · [Exhaustion and removable assumptions](Audit.md#phillibfalsificationcounterinstance)

[Countermodel, transfer and limits](Countermodels.md#counter-failed-package)

Related entries · [Falsificationism](Theories.md#topic-falsification)

<a id="case-pole-orientation"></a>

### Reversing a deduction between a flagpole and its shadow

[Adequacy conditions for an explanation](Audit.md#phillibexplanationtestability) · [Explanatory asymmetry](Audit.md#phillibexplanationpole_iff) · [Recovering orientation by intervention](Audit.md#phillibexplanationrecords)

[Countermodel, transfer and limits](Countermodels.md#counter-pole-orientation)

Related entries · [Graphical causal inference](Theories.md#topic-causal-graphs) · [Deductive-nomological explanation](Theories.md#topic-explanation) · [Falsificationism](Theories.md#topic-falsification) · [Identification of causal responses](Theories.md#topic-identification)

<a id="case-abductive-choice"></a>

### A winning explanation with a false hidden prediction

[Best among available explanations](Audit.md#phillibabductionwins_best) · [Quality thresholds and unobservable answers](Audit.md#phillibabductionboth_fit) · [When adequacy determines truth](Audit.md#phillibscienceadequacyrecovery_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-abductive-choice)

Related entries · [Constructive empiricism](Theories.md#topic-empiricism) · [Inference to the best explanation](Theories.md#topic-inference-best) · [Scientific realism](Theories.md#topic-scientific-realism)

<a id="case-stratified-response"></a>

### A treatment observed globally but missing in a stratum

[Common cause and direct effect](Audit.md#phillibsciencegraphedges_independent) · [When representative sampling identifies an intervention](Audit.md#phillibsciencegraphoverlap_sufficient)

[Countermodel, transfer and limits](Countermodels.md#counter-stratified-response)

Related entries · [Graphical causal inference](Theories.md#topic-causal-graphs) · [Identification of causal responses](Theories.md#topic-identification)

<a id="case-contingent-chain"></a>

### A regress of contingent existents and a simultaneous two-root network

[Existence and the explanatory relation](Audit.md#phillibcosmologicalpsr_iff) · [Explanatory priority and temporal priority](Audit.md#phillibcosmologicalearlier_founded)

[Countermodel, transfer and limits](Countermodels.md#counter-contingent-chain)

Related entries · [Cosmological arguments](Theories.md#topic-cosmological) · [Grounding and fundamentality](Theories.md#topic-grounding)

<a id="case-pooled-rivals"></a>

### An individual rival that beats design while the mixture loses

[Likelihood over rival hypotheses](Audit.md#phillibdesignodds) · [Incremental support and posterior majority](Audit.md#phillibdesignevidence_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-pooled-rivals)

Related entries · [Bayesian relevance confirmation](Theories.md#topic-bayesian) · [Arguments from design](Theories.md#topic-teleological)

<a id="case-permission-and-evidence"></a>

### Four removable premises and an evidential challenge

[A sufficient reason for permission](Audit.md#phillibevilobstacle) · [Which commitment must be withdrawn?](Audit.md#phillibevilremoval) · [Adverse evidence without exclusion](Audit.md#phillibevilagainst_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-permission-and-evidence)

Related entries · [Bayesian relevance confirmation](Theories.md#topic-bayesian) · [Problem of evil](Theories.md#topic-evil) · [Minimal premise families](Theories.md#topic-minimality)

<a id="case-uniform-code"></a>

### A uniform code sacrificing the local optimum in one circumstance

[Outcome dependence and maximization](Audit.md#phillibconsequencesinvariant) · [When optimal rules track local optima](Audit.md#phillibconsequencesseparable)

[Countermodel, transfer and limits](Countermodels.md#counter-uniform-code)

Related entries · [Consequentialism](Theories.md#topic-consequentialism) · [Functional determination](Theories.md#topic-determination)

<a id="case-addition-menu"></a>

### One extra life and disjoint maximizing sets

[From aggregate rankings to permissions](Audit.md#phillibconsequencestotal_iff) · [Opposite permissions on an addition menu](Audit.md#phillibconsequenceswelfare_conflict)

[Countermodel, transfer and limits](Countermodels.md#counter-addition-menu)

Related entries · [Average utilitarian population ranking](Theories.md#topic-average) · [Consequentialism](Theories.md#topic-consequentialism) · [Total utilitarian population ranking](Theories.md#topic-total) · [Act utilitarianism](Theories.md#topic-utilitarianism)

<a id="case-distributed-burdens"></a>

### Five units of burden on one person or three units on each of two

[Individual objections and strongest claims](Audit.md#phillibcomplaintsmatched) · [The cost of counting only the largest complaint](Audit.md#phillibcomplaintsreversal) · [Welfare losses and contractual rejection](Audit.md#phillibcomplaintsutility_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-distributed-burdens)

Related entries · [Consequentialism](Theories.md#topic-consequentialism) · [Contractualism](Theories.md#topic-contractualism) · [Act utilitarianism](Theories.md#topic-utilitarianism)

<a id="case-loan-in-need"></a>

### A deceptive promise under general adoption and under a private welfare ranking

[A practice presupposed by a deceptive maxim](Audit.md#phillibuniversallawviable_iff) · [Private success and welfare maximization](Audit.md#phillibuniversallawwelfare_conflict)

[Countermodel, transfer and limits](Countermodels.md#counter-loan-in-need)

Related entries · [Consequentialism](Theories.md#topic-consequentialism) · [Kantian deontology](Theories.md#topic-deontology)

<a id="case-unseen-motives"></a>

### Reliable conduct and the unobserved motive of an opportunist

[Character and individual performance](Audit.md#phillibcharactermotive_strict) · [From observed episodes to disposition](Audit.md#phillibcharactercoverage)

[Countermodel, transfer and limits](Countermodels.md#counter-unseen-motives)

Related entries · [Virtue ethics](Theories.md#topic-virtue-ethics)

<a id="case-illuminating"></a>

### Operating a switch with a foreseen signal outside the plan

[Intention through means and ends](Audit.md#phillibintentionleast) · [Flipping the switch](Audit.md#phillibintentionaim_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-illuminating)

Related entries · [Doctrine of double effect](Theories.md#topic-double-effect) · [Intention](Theories.md#topic-intention)

<a id="case-mistaken-mediation"></a>

### A foreseen harm and two kinds of mistake about causal mediation

[Harm in the plan or causal route](Audit.md#phillibdoubleeffectmeans_block) · [Intended means and actual mediation](Audit.md#phillibdoubleeffectroutes_side) · [Disproportionate side effects](Audit.md#phillibdoubleeffectproportion_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-mistaken-mediation)

Related entries · [Doctrine of double effect](Theories.md#topic-double-effect) · [Intention](Theories.md#topic-intention)

<a id="case-deviant-guidance"></a>

### A disturbing thought and an overlooked good reason

[Factual motivation and causal deviance](Audit.md#phillibreasonsnondeviance) · [Reasons available and reasons followed](Audit.md#phillibreasonsoverlap_strict) · [Rationalization under a description](Audit.md#phillibreasonsplan_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-deviant-guidance)

Related entries · [Intention](Theories.md#topic-intention) · [Reasons and action explanation](Theories.md#topic-reasons)

<a id="case-joint-production"></a>

### Direct agent production with an earlier event as a contributing cause

[Initial exercise and downstream consequence](Audit.md#phillibinitiationevent_iff) · [Exclusion of co-causes](Audit.md#phillibinitiationindependent)

[Countermodel, transfer and limits](Countermodels.md#counter-joint-production)

Related entries · [Agent causation](Theories.md#topic-action-causation)

<a id="case-branch-readout"></a>

### The same final act on two branches and an idle controller

[Determinism and the resolution of actions](Audit.md#phillibhistoriessettled_iff) · [When historical alternatives are required](Audit.md#phillibhistoriescontroller) · [Ownership and the standby controller](Audit.md#phillibhistoriessource_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-branch-readout)

Related entries · [Principle of alternative possibilities](Theories.md#topic-alternatives) · [Functional determination](Theories.md#topic-determination) · [Free will and determinism](Theories.md#topic-determinism) · [Moral responsibility](Theories.md#topic-responsibility)

<a id="case-stance-dependent"></a>

### Successful predication under one standard and failure under another

[Success or systematic error](Audit.md#phillibmoralclaimserror_iff) · [Stance invariance and realist success](Audit.md#phillibmoralclaimsinvariant_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-stance-dependent)

Related entries · [Cognitivism](Theories.md#topic-cognitivism) · [Moral error theory](Theories.md#topic-error-theory) · [Moral realism](Theories.md#topic-realism)

<a id="case-norm-embedding"></a>

### A normative antecedent with unchanged meaning under embedding

[Practical expression and hybrid speech acts](Audit.md#phillibmoralclaimscomponents) · [Valid arguments without changing the antecedent](Audit.md#phillibnormembeddingstates_iff) · [Changing meaning under embedding](Audit.md#phillibnormembeddingshift_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-norm-embedding)

Related entries · [Cognitivism](Theories.md#topic-cognitivism) · [Moral error theory](Theories.md#topic-error-theory) · [Expressivism](Theories.md#topic-expressivism) · [Noncognitivism](Theories.md#topic-noncognitivism)

<a id="case-norm-correlation"></a>

### A normative update that settles a factual question

[Normative updating and factual information](Audit.md#phillibnormembeddingfactual_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-norm-correlation)

Related entries · [Expressivism](Theories.md#topic-expressivism)

<a id="case-liberty-schedule"></a>

### Common guarantees and independent personal decisions

[Adequate equal liberty](Audit.md#phillibcivicscheme_iff) · [Agreement on political terms](Audit.md#phillibciviccommon_strict) · [Constitutions and social rankings](Audit.md#phillibcivicdecisive_independent)

[Countermodel, transfer and limits](Countermodels.md#counter-liberty-schedule)

Related entries · [Sen liberalism and Pareto](Theories.md#topic-liberal) · [Political liberalism](Theories.md#topic-liberalism)

<a id="case-priority-gates"></a>

### An unequal scheme that improves both positions

[Priority constraints](Audit.md#phillibfairnesseligible_iff) · [Distributive disagreement](Audit.md#phillibfairnesstotal_reversal) · [Equality of what](Audit.md#phillibfairnesscurrency_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-priority-gates)

Related entries · [Egalitarianism](Theories.md#topic-egalitarianism) · [Political liberalism](Theories.md#topic-liberalism) · [Justice as fairness](Theories.md#topic-rawls)

<a id="case-chain-of-title"></a>

### Two paths to the same holding with different claims to entitlement

[Inductive entitlement](Audit.md#phillibtitleinitial) · [History versus terminal possession](Audit.md#phillibtitleconsent_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-chain-of-title)

Related entries · [Libertarian entitlement theory](Theories.md#topic-libertarianism)

<a id="case-unjust-rule"></a>

### A sourced enactment with a grave defect

[Validity and incorporation](Audit.md#phillibrecognitionincorporation_iff) · [Authority under serious injustice](Audit.md#phillibrecognitionauthority_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-unjust-rule)

Related entries · [Natural law theory](Theories.md#topic-natural-law) · [Legal positivism](Theories.md#topic-positivism)

<a id="case-contested-reading"></a>

### A broad purpose and a narrow attributed intent

[Restrictions on plausible readings](Audit.md#phillibstatutescope_iff) · [Opposed holdings](Audit.md#phillibstatuteopposed_conflict)

[Countermodel, transfer and limits](Countermodels.md#counter-contested-reading)

Related entries · [Legal interpretation](Theories.md#topic-legal-interpretation)

<a id="case-art-lineage"></a>

### An archive with one first work and four later candidates

[Historical continuation](Audit.md#phillibartleast_iff) · [Institution and tradition](Audit.md#phillibartagreement_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-art-lineage)

Related entries · [Definitions of art](Theories.md#topic-art)

<a id="case-critical-category"></a>

### Formally identical objects assigned to different critical categories

[The base of aesthetic dependence](Audit.md#phillibtasteformal_context) · [Shared standards](Audit.md#phillibtastestandard_iff) · [Variation across judges](Audit.md#phillibtastedisagreement_independent)

[Countermodel, transfer and limits](Countermodels.md#counter-critical-category)

Related entries · [Aesthetic value](Theories.md#topic-aesthetic-value) · [Aesthetic judgment](Theories.md#topic-judgment)

<a id="case-singleton-domain"></a>

### Zero and one with no successor of one

[Predecessors and nonzero number](Audit.md#phillibfregestepremove) · [Uniqueness of the next number](Audit.md#phillibfregestepextend_inverse) · [Limits of the domain](Audit.md#phillibfregesteproom_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-singleton-domain)

Related entries · [Hume's Principle](Theories.md#topic-hume) · [Logicism](Theories.md#topic-logicism)

<a id="case-arithmetic-transport"></a>

### The same numerical position in two presentations

[Generated positions](Audit.md#phillibpositionsinduction_iff) · [Canonical isomorphism](Audit.md#phillibpositionsterms) · [Presentation versus position](Audit.md#phillibpositionsinvariant_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-arithmetic-transport)

Related entries · [Mathematical structuralism](Theories.md#topic-structuralism)

<a id="case-delayed-witness"></a>

### Delayed evidence and branch-dependent witnesses

[Evidence for existence](Audit.md#phillibwitnessesnone_iff) · [Two failures of witness extraction](Audit.md#phillibwitnessesextract_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-delayed-witness)

Related entries · [Mathematical intuitionism](Theories.md#topic-intuitionism)

<a id="case-signed-tokens"></a>

### Clashing signs under different production rules

[Two metatheoretic criteria](Audit.md#phillibformalgameexplosion_iff) · [A signed formal game](Audit.md#phillibformalgameplay_sound)

[Countermodel, transfer and limits](Countermodels.md#counter-signed-tokens)

Related entries · [Semantic consequence and deduction](Theories.md#topic-consequence) · [Formalism](Theories.md#topic-formalism)

<a id="case-abstract-access"></a>

### De re knowledge under a causal condition

[Objects and access](Audit.md#phillibmathaccesssample_iff) · [A causal objection](Audit.md#phillibmathaccessobstruction)

[Countermodel, transfer and limits](Countermodels.md#counter-abstract-access)

Related entries · [Mathematical Platonism](Theories.md#topic-platonism)

<a id="case-no-selection"></a>

### An empty selection and conditional excluded middle

[Existence at a selected input](Audit.md#phillibcounterfactualsingle_iff) · [Excluded middle and selection size](Audit.md#phillibcounterfactualcem_iff_atmostone)

[Countermodel, transfer and limits](Countermodels.md#counter-no-selection)

Related entries · [Closest-set counterfactuals](Theories.md#topic-lewis) · [Single-selection counterfactuals](Theories.md#topic-stalnaker)

<a id="case-omitted-world"></a>

### A component outside a bounded map’s image

[Truth outside the image](Audit.md#phillibmodalimage_iff) · [Bounded maps](Audit.md#phillibmodalboundedmaplocal_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-omitted-world)

Related entries · [Modal substitution and bounded morphisms](Theories.md#topic-modal-maps)

<a id="case-two-atoms"></a>

### Two atoms without a joint fusion

[Existence and uniqueness of fusions](Audit.md#phillibmereologyrecover_iff) · [Uniqueness of wholes](Audit.md#phillibmereologyextensionality)

[Countermodel, transfer and limits](Countermodels.md#counter-two-atoms)

Related entries · [Classical mereology and supplementation](Theories.md#topic-mereology)

<a id="case-two-bases"></a>

### Evidence twins with different grounds for belief

[From fit to mentalism](Audit.md#phillibevidencestandard_iff) · [The effect of basing](Audit.md#phillibevidencebased_iff) · [An evidentialist rule can separate twins](Audit.md#phillibevidenceexternal_verdict)

[Countermodel, transfer and limits](Countermodels.md#counter-two-bases)

Related entries · [Functional determination](Theories.md#topic-determination) · [Evidentialism](Theories.md#topic-evidentialism) · [Epistemic externalism](Theories.md#topic-externalism) · [Knowledge-first epistemology](Theories.md#topic-knowledge-first)

<a id="case-squaring"></a>

### A sure three versus an even chance of five

[Common consequences under risk](Audit.md#phillibdecisioncertain_iff) · [Utility scales and risk](Audit.md#phillibdecisionaffine_total)

[Countermodel, transfer and limits](Countermodels.md#counter-squaring)

Related entries · [Expected utility theory](Theories.md#topic-expected)

<a id="case-benchmark"></a>

### Identifying state weights with benchmark bets

[Induced lotteries](Audit.md#phillibdecisioninduced_iff) · [Recovering belief weights](Audit.md#phillibdecisionisolate) · [When state contributions factor](Audit.md#phillibdecisionrepresentation)

[Countermodel, transfer and limits](Countermodels.md#counter-benchmark)

Related entries · [Expected utility theory](Theories.md#topic-expected) · [Subjective expected utility](Theories.md#topic-subjective)

<a id="case-ellsberg"></a>

### Common yellow payoff in the Ellsberg urn

[Known risk and common consequences](Audit.md#phillibdecisionrisk_iff) · [Two possible compositions of an urn](Audit.md#phillibdecisionurnambiguity) · [The conflict with cancellation](Audit.md#phillibdecisionurnsure_conflict) · [Full urn compositions and the two strict preferences](Audit.md#phillibdecisionurnbag_score)

[Countermodel, transfer and limits](Countermodels.md#counter-ellsberg)

Related entries · [Expected utility theory](Theories.md#topic-expected) · [Choice under risk and uncertainty](Theories.md#topic-risk) · [Subjective expected utility](Theories.md#topic-subjective)

<a id="case-arrowsplit"></a>

### Finding a decisive voter by splitting a coalition

[Dividing the electorate](Audit.md#phillibsocialchoicearrowruledivide) · [Propagation of decisive coalitions](Audit.md#phillibsocialchoiceagendaspare) · [Arrow on strict ballots](Audit.md#phillibsocialchoicearrow)

[Countermodel, transfer and limits](Countermodels.md#counter-arrowsplit)

Related entries · [Arrow impossibility theorem](Theories.md#topic-arrow)

<a id="case-promotion-vote"></a>

### From individual incentives to a collective order

[Binary contests recover a social order](Audit.md#phillibsocialchoicereduction) · [Strategy-proofness with full range](Audit.md#phillibsocialchoicegibbard) · [Dictatorship within the attainable range](Audit.md#phillibsocialchoicerange_iff) · [Arrow on strict ballots](Audit.md#phillibsocialchoicearrow)

[Countermodel, transfer and limits](Countermodels.md#counter-promotion-vote)

Related entries · [Arrow impossibility theorem](Theories.md#topic-arrow) · [Gibbard–Satterthwaite theorem](Theories.md#topic-gibbard)

<a id="case-veto"></a>

### Two voters, two attainable alternatives and a veto

[Dictatorship within the attainable range](Audit.md#phillibsocialchoicerange_iff) · [A two-outcome exception](Audit.md#phillibsocialchoicebinary_exception)

[Countermodel, transfer and limits](Countermodels.md#counter-veto)

Related entries · [Gibbard–Satterthwaite theorem](Theories.md#topic-gibbard)

<a id="case-collateral-reason"></a>

### An unjust directive and a separate reason to prevent harm

[Authority under serious injustice](Audit.md#phillibrecognitionauthority_strict) · [Authority and collateral reasons for performing the act](Audit.md#phillibrecognitioncollateral_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-collateral-reason)

Related entries · [Natural law theory](Theories.md#topic-natural-law) · [Legal positivism](Theories.md#topic-positivism)

<a id="case-true-input"></a>

### Pooled accuracy versus accuracy on true inputs

[Conditional and unconditional calibration](Audit.md#phillibinferencereliabilityall_true) · [Current premises and the threshold](Audit.md#phillibinferencereliabilitysupported_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-true-input)

Related entries · [Process reliabilism](Theories.md#topic-reliabilism)

<a id="case-method-switch"></a>

### A new method at the nearest counterexample

[Reselecting worlds by continued use of a method](Audit.md#phillibmethodtrackingconstant_iff) · [A nearby error through the actual basis](Audit.md#phillibmethodtrackingsafety)

[Countermodel, transfer and limits](Countermodels.md#counter-method-switch)

Related entries · [Safety](Theories.md#topic-safety) · [Truth tracking](Theories.md#topic-tracking)

<a id="case-observable-network"></a>

### A hidden loop and a reversal of vertex labels

[Fixed labels and agreement up to isomorphism](Audit.md#phillibsciencestructurefitfixed) · [One edge with its labels reversed](Audit.md#phillibsciencestructurefitreversed_fit) · [Preserving structure beyond the observed part](Audit.md#phillibsciencestructurefitloopless_fit)

[Countermodel, transfer and limits](Countermodels.md#counter-observable-network)

Related entries · [Constructive empiricism](Theories.md#topic-empiricism) · [Scientific realism](Theories.md#topic-scientific-realism)

<a id="case-transferred-shoe"></a>

### Direct irrelevance of the shoe and transferred confirmation

[Closing direct support under a rule of transfer](Audit.md#phillibnicodextensive) · [When the shoe causes a conflict](Audit.md#phillibnicodstrict)

[Countermodel, transfer and limits](Countermodels.md#counter-transferred-shoe)

Related entries · [Hempel's paradox of confirmation](Theories.md#topic-hempel) · [Positive-instance confirmation](Theories.md#topic-nicod)

<a id="case-unbalanced-newcomb"></a>

### A larger row and a change in the mechanism

[Unequal act probabilities](Audit.md#phillibconditionalchoicemass) · [Dominance with a sealed box](Audit.md#phillibconditionalchoicenatural) · [Changing the mechanism while preserving natural observations](Audit.md#phillibconditionalchoicemechanism_reversal)

[Countermodel, transfer and limits](Countermodels.md#counter-unbalanced-newcomb)

Related entries · [Causal decision theory](Theories.md#topic-cdt) · [Evidential decision theory](Theories.md#topic-edt) · [Expected utility theory](Theories.md#topic-expected) · [Identification of causal responses](Theories.md#topic-identification)

<a id="case-unattained-minimum"></a>

### Tie-free changes approaching the center

[Attainment and rank semantics](Audit.md#phillibclosenesslimit_iff) · [A convergent sequence of changes](Audit.md#phillibclosenessno_minimum) · [No ties without conditional excluded middle](Audit.md#phillibclosenessno_ties)

[Countermodel, transfer and limits](Countermodels.md#counter-unattained-minimum)

Related entries · [Strict and variably strict conditionals](Theories.md#topic-conditional) · [Closest-set counterfactuals](Theories.md#topic-lewis) · [Single-selection counterfactuals](Theories.md#topic-stalnaker)

<a id="case-mixed-designation"></a>

### Changing only the conclusion standard

[Uniform strict and tolerant consequence](Audit.md#phillibmixedstandardsstrict_iff) · [Mixed standards on object sequents](Audit.md#phillibmixedstandardsst_iff) · [Detachment depends on the conditional](Audit.md#phillibmixedstandardsclosed)

[Countermodel, transfer and limits](Countermodels.md#counter-mixed-designation)

Related entries · [Classical propositional semantics](Theories.md#topic-classical) · [First-degree entailment](Theories.md#topic-fde) · [Strong Kleene logic](Theories.md#topic-k3) · [Logic of Paradox](Theories.md#topic-lp) · [Paraconsistent consequence](Theories.md#topic-paraconsistent)

<a id="case-absent-bearer"></a>

### A bearer that disappears without changing identity

[Guarding both scopes](Audit.md#philliblanguagepartialdesignationguarded_iff) · [Requiring a local bearer](Audit.md#philliblanguagepartialdesignationrequired_iff) · [Total designators and local access](Audit.md#philliblanguagepartialdesignationtotal_iff)

[Countermodel, transfer and limits](Countermodels.md#counter-absent-bearer)

Related entries · [Direct reference](Theories.md#topic-direct-reference) · [Rigid designation](Theories.md#topic-rigid) · [De re and de dicto descriptions](Theories.md#topic-scope)

<a id="case-joint-material-license"></a>

### A joint commitment invisible in the unary profile

[Representing joint licenses](Audit.md#philliblanguagematerialinferencemonotone) · [Loss under single-premise extraction](Audit.md#philliblanguagematerialinferencerecovers)

[Countermodel, transfer and limits](Countermodels.md#counter-joint-material-license)

Related entries · [Semantic inferentialism](Theories.md#topic-inferentialism)

<a id="case-mistaken-force"></a>

### A command taken for a request

[Uptake as recognition](Audit.md#philliblanguageuptakecoordinates) · [An obeyed but misunderstood command](Audit.md#philliblanguageuptakecommand_iff) · [Uptake and authority](Audit.md#philliblanguageuptakeindependence)

[Countermodel, transfer and limits](Countermodels.md#counter-mistaken-force)

Related entries · [Speech act theory](Theories.md#topic-speech)

<a id="case-mediated-response"></a>

### Natural, controlled and total contrasts

[Intervening on a mediator](Audit.md#phillibsciencemediationreduced_iff) · [Cancellation and mediation](Audit.md#phillibsciencemediationindependent)

[Countermodel, transfer and limits](Countermodels.md#counter-mediated-response)

Related entries · [Graphical causal inference](Theories.md#topic-causal-graphs) · [Identification of causal responses](Theories.md#topic-identification)

<a id="case-reporting-route"></a>

### Earlier sources and shared grounds

[Knowledge along a route and strict priority](Audit.md#phillibtestimonyupstream_strict) · [Retaining part of the speaker’s grounds](Audit.md#phillibtestimonysharing_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-reporting-route)

Related entries · [Epistemology of testimony](Theories.md#topic-testimony)

<a id="case-uncertain-answer"></a>

### Conditional distributions under uncertain evidence

[Two-answer probability kinematics](Audit.md#phillibcredencemixture_iff) · [Conditioning as a boundary case](Audit.md#phillibcredencesharp_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-uncertain-answer)

Related entries · [Bayesian epistemology](Theories.md#topic-credence)

<a id="case-factual-ignorance"></a>

### An unobserved fact known in the observed copy

[Closure under Moore conjunctions](Audit.md#phillibrestrictedfitchunrestricted) · [Ordinary Boolean operations on factual claims](Audit.md#phillibrestrictedfitchcomplement) · [Factual learnability without omniscience](Audit.md#phillibrestrictedfitchlearnable)

[Countermodel, transfer and limits](Countermodels.md#counter-factual-ignorance)

Related entries · [Fitch knowability paradox](Theories.md#topic-knowability)

<a id="case-secondary-competitors"></a>

### Individually consistent but jointly impossible exclusions

[Consistency with primary inferences](Audit.md#philliblanguagesecondaryimplicaturechoice) · [Symmetric alternatives block strengthening](Audit.md#philliblanguagesecondaryimplicatureblocked) · [Individual and joint enrichment](Audit.md#philliblanguagesecondaryimplicatureseparately)

[Countermodel, transfer and limits](Countermodels.md#counter-secondary-competitors)

Related entries · [Gricean implicature](Theories.md#topic-grice)

<a id="case-uniform-order"></a>

### Two worlds requiring opposite orders

[Preservation under strong conjunction](Audit.md#philliblanguageprojectionorderspreserves) · [One order or a different order per world](Audit.md#philliblanguageprojectionordersadaptive) · [Incompatible orders and negated conjunctions](Audit.md#philliblanguageprojectionordersuniform_strict)

[Countermodel, transfer and limits](Countermodels.md#counter-uniform-order)

Related entries · [Compositionality](Theories.md#topic-compositional) · [Presuppositional descriptions](Theories.md#topic-presupposition)

<a id="case-makinson-edge"></a>

### Makinson’s one-edge counterexample to rational monotonicity

[Strict hierarchy of strengthening rules](Audit.md#phillibdefeasiblepartial_smooth) · [Rational monotonicity and disjunctive rationality](Audit.md#phillibdefeasiblerational_disjunctive)

[Countermodel, transfer and limits](Countermodels.md#counter-makinson-edge)

Related entries · [Strict and variably strict conditionals](Theories.md#topic-conditional) · [Conditional proof systems](Theories.md#topic-conditional-calculi) · [Ranked belief revision](Theories.md#topic-ranked)

<a id="case-godel-schmidt"></a>

### Gödel and Schmidt

[Transmission through a teacher](Audit.md#philliblanguagegodelschmidtcommon_history) · [Unique discovery and mistaken attribution](Audit.md#philliblanguagegodelschmidtdescription_iff) · [Changes in public credit and discovery](Audit.md#philliblanguagegodelschmidtpublic_credit) · [Deliberate reference fixing](Audit.md#philliblanguagegodelschmidtfresh_naming_iff) · [Identification by an associated description](Audit.md#philliblanguagetransmissiondescriptive_agreement)

[Primary passages, assumptions and tests](CaseFidelity.md#case-godel-schmidt)

Related entries · [Russellian descriptions](Theories.md#topic-descriptions) · [Causal-historical theory of names](Theories.md#topic-names)

<a id="case-sleeping-beauty"></a>

### Sleeping Beauty

[Trial outcomes and centered conditioning](Audit.md#phillibsleepingbeautywaking_coherent) · [When the Monday announcement raises credence](Audit.md#phillibsleepingbeautymonday_increase_iff) · [Two applications of the fair toss prior](Audit.md#phillibsleepingbeautyfair_weights) · [A half at both stages](Audit.md#phillibsleepingbeautyboth_halves_iff)

[Primary passages, assumptions and tests](CaseFidelity.md#case-sleeping-beauty)

Related entries · [Bayesian epistemology](Theories.md#topic-credence)

<a id="case-mary"></a>

### Mary’s room

[The time at which a fact obtains](Audit.md#phillibmarymissing_fact) · [Skills and factual knowledge on first seeing red](Audit.md#phillibmarytomato_release) · [The disputed premise of the knowledge argument](Audit.md#phillibmaryknowledge_trilemma)

[Primary passages, assumptions and tests](CaseFidelity.md#case-mary)

Related entries · [Physicalism](Theories.md#topic-physicalism)

<a id="case-chinese-room"></a>

### The Chinese room

[Following the program and answering the stories](Audit.md#phillibchineseroomrules_strict) · [The ledger and memorized records](Audit.md#phillibchineseroominternalization) · [Who understands after internalization?](Audit.md#phillibchineseroomsystems_trilemma)

[Primary passages, assumptions and tests](CaseFidelity.md#case-chinese-room)

Related entries · [Functionalism](Theories.md#topic-functionalism)

<a id="case-theseus"></a>

### The ship of Theseus

[One plank per repair](Audit.md#phillibtheseusone_at_a_time) · [The builder’s inventory](Audit.md#phillibtheseusdisjoint_hulls) · [Opposing judgments about survival](Audit.md#phillibtheseusservice_model) · [Two ships at the final date](Audit.md#phillibtheseusreassembly_trilemma)

[Primary passages, assumptions and tests](CaseFidelity.md#case-theseus)

Related entries · [Material constitution](Theories.md#topic-constitution) · [Psychological continuity](Theories.md#topic-continuity)
