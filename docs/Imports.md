# Public imports and dependencies

[Getting started](../README.md) · [Interfaces](Interfaces.md) · [Proof reuse](Reuse.md) · [Audit](Audit.md)

Use the module next to a declaration in the [API](API.md) for the narrowest direct import. Use an area entry point to explore a whole subject. The tables count distinct PhilLib topic modules including the selected topic itself. They exclude Lean and Std. Import counts measure dependency scope only.

The [foundation contract](../catalog/foundation-contract.json) checks 233 named signatures across 12 modules. It supplements the release baseline. The development contract records an engineering commitment to detect drift. Independent philosophical review remains separate.

## Entry points

| Import | Direct modules | Topics loaded |
| --- | ---: | ---: |
| [`import PhilLib`](../PhilLib.lean) | 17 | 216 |
| [`import PhilLib.Action`](../PhilLib/Action.lean) | 6 | 11 |
| [`import PhilLib.Aesthetics`](../PhilLib/Aesthetics.lean) | 3 | 5 |
| [`import PhilLib.Decision`](../PhilLib/Decision.lean) | 7 | 15 |
| [`import PhilLib.Epistemology`](../PhilLib/Epistemology.lean) | 32 | 49 |
| [`import PhilLib.Ethics`](../PhilLib/Ethics.lean) | 19 | 27 |
| [`import PhilLib.Foundations`](../PhilLib/Foundations.lean) | 12 | 12 |
| [`import PhilLib.Language`](../PhilLib/Language.lean) | 29 | 50 |
| [`import PhilLib.Law`](../PhilLib/Law.lean) | 2 | 3 |
| [`import PhilLib.Logic`](../PhilLib/Logic.lean) | 35 | 51 |
| [`import PhilLib.Metaethics`](../PhilLib/Metaethics.lean) | 3 | 7 |
| [`import PhilLib.Metaphysics`](../PhilLib/Metaphysics.lean) | 25 | 37 |
| [`import PhilLib.Mind`](../PhilLib/Mind.lean) | 12 | 15 |
| [`import PhilLib.PhilosophyOfMathematics`](../PhilLib/PhilosophyOfMathematics.lean) | 8 | 15 |
| [`import PhilLib.Politics`](../PhilLib/Politics.lean) | 4 | 9 |
| [`import PhilLib.Religion`](../PhilLib/Religion.lean) | 6 | 13 |
| [`import PhilLib.Science`](../PhilLib/Science.lean) | 13 | 21 |
| [`import PhilLib.Social`](../PhilLib/Social.lean) | 6 | 13 |

## Topic imports

The layer column marks the closed foundation, other topics with dependencies confined to their area and the foundation, and topics that import another area beyond the foundation. A bridge can inherit that dependency transitively. Importing a module does not assert its philosophical premises.

### Action

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Action.Descriptions](API.md#phillibactiondescriptions) | Area | 4 | [PhilLib.Action.Reasons](API.md#phillibactionreasons) |
| [PhilLib.Action.Histories](API.md#phillibactionhistories) | Bridge | 5 | [PhilLib.Ethics.Alternatives](API.md#phillibethicsalternatives), [PhilLib.Logic.Basic](API.md#philliblogicbasic), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Action.Initiation](API.md#phillibactioninitiation) | Bridge | 4 | [PhilLib.Epistemology.CausalKnowledge](API.md#phillibepistemologycausalknowledge) |
| [PhilLib.Action.Intention](API.md#phillibactionintention) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Action.PartialPlans](API.md#phillibactionpartialplans) | Area | 3 | [PhilLib.Action.Intention](API.md#phillibactionintention) |
| [PhilLib.Action.Reasons](API.md#phillibactionreasons) | Area | 3 | [PhilLib.Action.Intention](API.md#phillibactionintention) |

### Aesthetics

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Aesthetics.Art](API.md#phillibaestheticsart) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Aesthetics.Judgment](API.md#phillibaestheticsjudgment) | Area | 3 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Aesthetics.Standing](API.md#phillibaestheticsstanding) | Area | 5 | [PhilLib.Aesthetics.Art](API.md#phillibaestheticsart), [PhilLib.Aesthetics.Judgment](API.md#phillibaestheticsjudgment) |

### Decision

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Decision.Ambiguity](API.md#phillibdecisionambiguity) | Area | 3 | [PhilLib.Decision.Lottery](API.md#phillibdecisionlottery) |
| [PhilLib.Decision.ConditionalChoice](API.md#phillibdecisionconditionalchoice) | Bridge | 5 | [PhilLib.Decision.Newcomb](API.md#phillibdecisionnewcomb) |
| [PhilLib.Decision.DaySignal](API.md#phillibdecisiondaysignal) | Bridge | 8 | [PhilLib.Decision.SleepingBeauty](API.md#phillibdecisionsleepingbeauty) |
| [PhilLib.Decision.Lottery](API.md#phillibdecisionlottery) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Decision.Newcomb](API.md#phillibdecisionnewcomb) | Bridge | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Science.Intervention](API.md#phillibscienceintervention) |
| [PhilLib.Decision.SleepingBeauty](API.md#phillibdecisionsleepingbeauty) | Bridge | 7 | [PhilLib.Epistemology.Credence](API.md#phillibepistemologycredence) |
| [PhilLib.Decision.Subjective](API.md#phillibdecisionsubjective) | Bridge | 8 | [PhilLib.Decision.Lottery](API.md#phillibdecisionlottery), [PhilLib.Epistemology.Credence](API.md#phillibepistemologycredence) |

### Epistemology

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Epistemology.Agreement](API.md#phillibepistemologyagreement) | Area | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Frames](API.md#philliblogicframes) |
| [PhilLib.Epistemology.Armchair](API.md#phillibepistemologyarmchair) | Bridge | 17 | [PhilLib.Epistemology.Closure](API.md#phillibepistemologyclosure), [PhilLib.Language.Externalism](API.md#philliblanguageexternalism), [PhilLib.Logic.MinimalConflict](API.md#philliblogicminimalconflict) |
| [PhilLib.Epistemology.Basing](API.md#phillibepistemologybasing) | Area | 11 | [PhilLib.Epistemology.Evidence](API.md#phillibepistemologyevidence), [PhilLib.Epistemology.Gettier](API.md#phillibepistemologygettier) |
| [PhilLib.Epistemology.BeliefRevision](API.md#phillibepistemologybeliefrevision) | Bridge | 5 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Counterfactual](API.md#philliblogiccounterfactual) |
| [PhilLib.Epistemology.BeliefScope](API.md#phillibepistemologybeliefscope) | Bridge | 10 | [PhilLib.Epistemology.FrameScope](API.md#phillibepistemologyframescope), [PhilLib.Logic.MinimalConflict](API.md#philliblogicminimalconflict), [PhilLib.Logic.ProofSystem](API.md#philliblogicproofsystem) |
| [PhilLib.Epistemology.CausalKnowledge](API.md#phillibepistemologycausalknowledge) | Area | 3 | [PhilLib.Logic.Basic](API.md#philliblogicbasic), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Epistemology.Closure](API.md#phillibepistemologyclosure) | Bridge | 10 | [PhilLib.Epistemology.Gettier](API.md#phillibepistemologygettier), [PhilLib.Epistemology.Tracking](API.md#phillibepistemologytracking), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Epistemology.Coherence](API.md#phillibepistemologycoherence) | Area | 3 | [PhilLib.Logic.Basic](API.md#philliblogicbasic), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Epistemology.Conditionalization](API.md#phillibepistemologyconditionalization) | Area | 7 | [PhilLib.Epistemology.Credence](API.md#phillibepistemologycredence) |
| [PhilLib.Epistemology.Credence](API.md#phillibepistemologycredence) | Area | 6 | [PhilLib.Epistemology.Agreement](API.md#phillibepistemologyagreement), [PhilLib.Logic.Background](API.md#philliblogicbackground) |
| [PhilLib.Epistemology.DutchBook](API.md#phillibepistemologydutchbook) | Area | 8 | [PhilLib.Epistemology.Conditionalization](API.md#phillibepistemologyconditionalization) |
| [PhilLib.Epistemology.Evidence](API.md#phillibepistemologyevidence) | Area | 5 | [PhilLib.Epistemology.Reliability](API.md#phillibepistemologyreliability), [PhilLib.Logic.Background](API.md#philliblogicbackground) |
| [PhilLib.Epistemology.EvidenceBase](API.md#phillibepistemologyevidencebase) | Area | 6 | [PhilLib.Epistemology.Evidence](API.md#phillibepistemologyevidence) |
| [PhilLib.Epistemology.FalseLemmas](API.md#phillibepistemologyfalselemmas) | Bridge | 12 | [PhilLib.Epistemology.Closure](API.md#phillibepistemologyclosure), [PhilLib.Logic.Background](API.md#philliblogicbackground) |
| [PhilLib.Epistemology.FitchScope](API.md#phillibepistemologyfitchscope) | Bridge | 11 | [PhilLib.Epistemology.Learning](API.md#phillibepistemologylearning) |
| [PhilLib.Epistemology.FrameScope](API.md#phillibepistemologyframescope) | Area | 7 | [PhilLib.Epistemology.KnowledgeBelief](API.md#phillibepistemologyknowledgebelief), [PhilLib.Logic.Background](API.md#philliblogicbackground) |
| [PhilLib.Epistemology.Gettier](API.md#phillibepistemologygettier) | Area | 6 | [PhilLib.Epistemology.KnowledgeBelief](API.md#phillibepistemologyknowledgebelief) |
| [PhilLib.Epistemology.InferentialReliability](API.md#phillibepistemologyinferentialreliability) | Area | 5 | [PhilLib.Epistemology.Reliability](API.md#phillibepistemologyreliability), [PhilLib.Logic.Background](API.md#philliblogicbackground) |
| [PhilLib.Epistemology.Jeffrey](API.md#phillibepistemologyjeffrey) | Area | 8 | [PhilLib.Epistemology.Conditionalization](API.md#phillibepistemologyconditionalization) |
| [PhilLib.Epistemology.Knowledge](API.md#phillibepistemologyknowledge) | Area | 3 | [PhilLib.Logic.Frames](API.md#philliblogicframes) |
| [PhilLib.Epistemology.KnowledgeBelief](API.md#phillibepistemologyknowledgebelief) | Area | 5 | [PhilLib.Epistemology.Knowledge](API.md#phillibepistemologyknowledge), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Epistemology.Learning](API.md#phillibepistemologylearning) | Bridge | 10 | [PhilLib.Epistemology.PublicAnnouncement](API.md#phillibepistemologypublicannouncement) |
| [PhilLib.Epistemology.MethodTracking](API.md#phillibepistemologymethodtracking) | Bridge | 6 | [PhilLib.Epistemology.Tracking](API.md#phillibepistemologytracking), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Epistemology.PublicAnnouncement](API.md#phillibepistemologypublicannouncement) | Bridge | 9 | [PhilLib.Epistemology.BeliefRevision](API.md#phillibepistemologybeliefrevision), [PhilLib.Epistemology.KnowledgeBelief](API.md#phillibepistemologyknowledgebelief) |
| [PhilLib.Epistemology.Regress](API.md#phillibepistemologyregress) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Epistemology.Reliability](API.md#phillibepistemologyreliability) | Area | 3 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Epistemology.Skepticism](API.md#phillibepistemologyskepticism) | Bridge | 12 | [PhilLib.Epistemology.Closure](API.md#phillibepistemologyclosure), [PhilLib.Logic.Background](API.md#philliblogicbackground) |
| [PhilLib.Epistemology.Standards](API.md#phillibepistemologystandards) | Area | 15 | [PhilLib.Epistemology.Agreement](API.md#phillibepistemologyagreement), [PhilLib.Epistemology.Evidence](API.md#phillibepistemologyevidence), [PhilLib.Foundations.Alignment](API.md#phillibfoundationsalignment) |
| [PhilLib.Epistemology.Testimony](API.md#phillibepistemologytestimony) | Area | 7 | [PhilLib.Epistemology.CausalKnowledge](API.md#phillibepistemologycausalknowledge), [PhilLib.Epistemology.Reliability](API.md#phillibepistemologyreliability), [PhilLib.Logic.Background](API.md#philliblogicbackground) |
| [PhilLib.Epistemology.Tracking](API.md#phillibepistemologytracking) | Bridge | 4 | [PhilLib.Logic.Counterfactual](API.md#philliblogiccounterfactual) |
| [PhilLib.Epistemology.Transmission](API.md#phillibepistemologytransmission) | Area | 8 | [PhilLib.Epistemology.Testimony](API.md#phillibepistemologytestimony) |
| [PhilLib.Epistemology.Virtue](API.md#phillibepistemologyvirtue) | Bridge | 8 | [PhilLib.Epistemology.CausalKnowledge](API.md#phillibepistemologycausalknowledge), [PhilLib.Epistemology.Tracking](API.md#phillibepistemologytracking), [PhilLib.Logic.Background](API.md#philliblogicbackground) |

### Ethics

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Ethics.Alternatives](API.md#phillibethicsalternatives) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Ethics.Character](API.md#phillibethicscharacter) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Ethics.CodeCost](API.md#phillibethicscodecost) | Area | 7 | [PhilLib.Ethics.Consequences](API.md#phillibethicsconsequences) |
| [PhilLib.Ethics.Complaints](API.md#phillibethicscomplaints) | Area | 7 | [PhilLib.Ethics.Consequences](API.md#phillibethicsconsequences) |
| [PhilLib.Ethics.Consequences](API.md#phillibethicsconsequences) | Area | 6 | [PhilLib.Ethics.Population](API.md#phillibethicspopulation), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Ethics.Control](API.md#phillibethicscontrol) | Bridge | 8 | [PhilLib.Ethics.Dilemmas](API.md#phillibethicsdilemmas) |
| [PhilLib.Ethics.Dilemmas](API.md#phillibethicsdilemmas) | Bridge | 7 | [PhilLib.Ethics.Obligation](API.md#phillibethicsobligation), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Ethics.Distribution](API.md#phillibethicsdistribution) | Area | 3 | [PhilLib.Ethics.SocialChoice](API.md#phillibethicssocialchoice), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Ethics.DoubleEffect](API.md#phillibethicsdoubleeffect) | Bridge | 3 | [PhilLib.Action.Intention](API.md#phillibactionintention) |
| [PhilLib.Ethics.Involvement](API.md#phillibethicsinvolvement) | Bridge | 4 | [PhilLib.Ethics.DoubleEffect](API.md#phillibethicsdoubleeffect) |
| [PhilLib.Ethics.LiberalParadox](API.md#phillibethicsliberalparadox) | Area | 3 | [PhilLib.Ethics.SocialChoice](API.md#phillibethicssocialchoice), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Ethics.Obligation](API.md#phillibethicsobligation) | Bridge | 5 | [PhilLib.Logic.Counterfactual](API.md#philliblogiccounterfactual), [PhilLib.Logic.Frames](API.md#philliblogicframes) |
| [PhilLib.Ethics.Population](API.md#phillibethicspopulation) | Area | 4 | [PhilLib.Ethics.Distribution](API.md#phillibethicsdistribution), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Ethics.Reparation](API.md#phillibethicsreparation) | Bridge | 8 | [PhilLib.Ethics.Dilemmas](API.md#phillibethicsdilemmas) |
| [PhilLib.Ethics.Rescue](API.md#phillibethicsrescue) | Area | 8 | [PhilLib.Ethics.Complaints](API.md#phillibethicscomplaints) |
| [PhilLib.Ethics.RightsScope](API.md#phillibethicsrightsscope) | Area | 6 | [PhilLib.Ethics.LiberalParadox](API.md#phillibethicsliberalparadox), [PhilLib.Logic.MinimalConflict](API.md#philliblogicminimalconflict) |
| [PhilLib.Ethics.SocialChoice](API.md#phillibethicssocialchoice) | Area | 1 | None |
| [PhilLib.Ethics.Transfers](API.md#phillibethicstransfers) | Area | 4 | [PhilLib.Ethics.Distribution](API.md#phillibethicsdistribution) |
| [PhilLib.Ethics.UniversalLaw](API.md#phillibethicsuniversallaw) | Area | 7 | [PhilLib.Ethics.Consequences](API.md#phillibethicsconsequences) |

### Foundations

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Foundations.Alignment](API.md#phillibfoundationsalignment) | Foundation | 9 | [PhilLib.Foundations.Regions](API.md#phillibfoundationsregions), [PhilLib.Foundations.Translation](API.md#phillibfoundationstranslation), [PhilLib.Foundations.WitnessTransfer](API.md#phillibfoundationswitnesstransfer) |
| [PhilLib.Foundations.Reflection](API.md#phillibfoundationsreflection) | Foundation | 4 | [PhilLib.Foundations.Translation](API.md#phillibfoundationstranslation) |
| [PhilLib.Foundations.Regions](API.md#phillibfoundationsregions) | Foundation | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Foundations.Semantics](API.md#phillibfoundationssemantics) | Foundation | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Foundations.Translation](API.md#phillibfoundationstranslation) | Foundation | 3 | [PhilLib.Foundations.Semantics](API.md#phillibfoundationssemantics) |
| [PhilLib.Foundations.WitnessTransfer](API.md#phillibfoundationswitnesstransfer) | Foundation | 5 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Determination](API.md#philliblogicdetermination), [PhilLib.Logic.MinimalConflict](API.md#philliblogicminimalconflict) |

### Language

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Language.BeliefContent](API.md#philliblanguagebeliefcontent) | Bridge | 13 | [PhilLib.Epistemology.Tracking](API.md#phillibepistemologytracking), [PhilLib.Language.Implicature](API.md#philliblanguageimplicature), [PhilLib.Science.Adequacy](API.md#phillibscienceadequacy) |
| [PhilLib.Language.Boundaries](API.md#philliblanguageboundaries) | Bridge | 9 | [PhilLib.Language.Reference](API.md#philliblanguagereference), [PhilLib.Language.Vagueness](API.md#philliblanguagevagueness), [PhilLib.Logic.MinimalConflict](API.md#philliblogicminimalconflict) |
| [PhilLib.Language.Character](API.md#philliblanguagecharacter) | Area | 7 | [PhilLib.Language.Descriptions](API.md#philliblanguagedescriptions), [PhilLib.Logic.Background](API.md#philliblogicbackground) |
| [PhilLib.Language.DescriptionSyntax](API.md#philliblanguagedescriptionsyntax) | Area | 8 | [PhilLib.Foundations.Translation](API.md#phillibfoundationstranslation), [PhilLib.Language.Descriptions](API.md#philliblanguagedescriptions) |
| [PhilLib.Language.Descriptions](API.md#philliblanguagedescriptions) | Area | 5 | [PhilLib.Language.Reference](API.md#philliblanguagereference), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Language.Designation](API.md#philliblanguagedesignation) | Bridge | 15 | [PhilLib.Language.PartialDesignation](API.md#philliblanguagepartialdesignation), [PhilLib.Metaphysics.Counterpart](API.md#phillibmetaphysicscounterpart) |
| [PhilLib.Language.Externalism](API.md#philliblanguageexternalism) | Area | 8 | [PhilLib.Language.Character](API.md#philliblanguagecharacter) |
| [PhilLib.Language.FirstOrderBridge](API.md#philliblanguagefirstorderbridge) | Bridge | 10 | [PhilLib.Language.DescriptionSyntax](API.md#philliblanguagedescriptionsyntax), [PhilLib.Logic.FirstOrder](API.md#philliblogicfirstorder) |
| [PhilLib.Language.FixedPointTruth](API.md#philliblanguagefixedpointtruth) | Bridge | 6 | [PhilLib.Language.Truth](API.md#philliblanguagetruth), [PhilLib.Language.TruthConditions](API.md#philliblanguagetruthconditions) |
| [PhilLib.Language.GodelSchmidt](API.md#philliblanguagegodelschmidt) | Area | 9 | [PhilLib.Language.Transmission](API.md#philliblanguagetransmission) |
| [PhilLib.Language.Implicature](API.md#philliblanguageimplicature) | Bridge | 9 | [PhilLib.Language.SpeechActs](API.md#philliblanguagespeechacts) |
| [PhilLib.Language.InferentialRole](API.md#philliblanguageinferentialrole) | Bridge | 5 | [PhilLib.Language.TruthConditions](API.md#philliblanguagetruthconditions) |
| [PhilLib.Language.MaterialInference](API.md#philliblanguagematerialinference) | Bridge | 6 | [PhilLib.Language.InferentialRole](API.md#philliblanguageinferentialrole) |
| [PhilLib.Language.PartialDesignation](API.md#philliblanguagepartialdesignation) | Area | 8 | [PhilLib.Language.Character](API.md#philliblanguagecharacter) |
| [PhilLib.Language.Projection](API.md#philliblanguageprojection) | Bridge | 10 | [PhilLib.Language.Support](API.md#philliblanguagesupport) |
| [PhilLib.Language.ProjectionOrders](API.md#philliblanguageprojectionorders) | Bridge | 12 | [PhilLib.Language.ProjectionSyntax](API.md#philliblanguageprojectionsyntax) |
| [PhilLib.Language.ProjectionSyntax](API.md#philliblanguageprojectionsyntax) | Bridge | 11 | [PhilLib.Language.Projection](API.md#philliblanguageprojection) |
| [PhilLib.Language.Reference](API.md#philliblanguagereference) | Area | 3 | [PhilLib.Logic.Basic](API.md#philliblogicbasic), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Language.RevisionTruth](API.md#philliblanguagerevisiontruth) | Bridge | 7 | [PhilLib.Language.FixedPointTruth](API.md#philliblanguagefixedpointtruth) |
| [PhilLib.Language.SecondaryImplicature](API.md#philliblanguagesecondaryimplicature) | Bridge | 10 | [PhilLib.Language.Implicature](API.md#philliblanguageimplicature) |
| [PhilLib.Language.SpeechActs](API.md#philliblanguagespeechacts) | Bridge | 8 | [PhilLib.Epistemology.Gettier](API.md#phillibepistemologygettier), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Language.Support](API.md#philliblanguagesupport) | Bridge | 9 | [PhilLib.Language.Descriptions](API.md#philliblanguagedescriptions), [PhilLib.Language.Truth](API.md#philliblanguagetruth), [PhilLib.Language.Vagueness](API.md#philliblanguagevagueness), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Language.Tarski](API.md#philliblanguagetarski) | Bridge | 11 | [PhilLib.Foundations.Translation](API.md#phillibfoundationstranslation), [PhilLib.Language.RevisionTruth](API.md#philliblanguagerevisiontruth), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Language.Transmission](API.md#philliblanguagetransmission) | Area | 8 | [PhilLib.Language.Character](API.md#philliblanguagecharacter) |
| [PhilLib.Language.Truth](API.md#philliblanguagetruth) | Bridge | 3 | [PhilLib.Logic.ManyValued](API.md#philliblogicmanyvalued) |
| [PhilLib.Language.TruthConditions](API.md#philliblanguagetruthconditions) | Bridge | 4 | [PhilLib.Logic.Basic](API.md#philliblogicbasic), [PhilLib.Logic.ManyValued](API.md#philliblogicmanyvalued) |
| [PhilLib.Language.TruthSupport](API.md#philliblanguagetruthsupport) | Bridge | 7 | [PhilLib.Language.FixedPointTruth](API.md#philliblanguagefixedpointtruth) |
| [PhilLib.Language.Uptake](API.md#philliblanguageuptake) | Bridge | 9 | [PhilLib.Language.SpeechActs](API.md#philliblanguagespeechacts) |
| [PhilLib.Language.Vagueness](API.md#philliblanguagevagueness) | Bridge | 4 | [PhilLib.Logic.Basic](API.md#philliblogicbasic), [PhilLib.Logic.ManyValued](API.md#philliblogicmanyvalued) |

### Law

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Law.Interpretation](API.md#philliblawinterpretation) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Law.Validity](API.md#philliblawvalidity) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |

### Logic

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Logic.AtomScope](API.md#philliblogicatomscope) | Area | 3 | [PhilLib.Logic.ManyValued](API.md#philliblogicmanyvalued) |
| [PhilLib.Logic.Background](API.md#philliblogicbackground) | Foundation | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Logic.Basic](API.md#philliblogicbasic) | Foundation | 1 | None |
| [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) | Foundation | 1 | None |
| [PhilLib.Logic.ConditionalCalculus](API.md#philliblogicconditionalcalculus) | Area | 6 | [PhilLib.Logic.Conditionals](API.md#philliblogicconditionals) |
| [PhilLib.Logic.Conditionals](API.md#philliblogicconditionals) | Area | 5 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Counterfactual](API.md#philliblogiccounterfactual) |
| [PhilLib.Logic.Counterfactual](API.md#philliblogiccounterfactual) | Area | 3 | [PhilLib.Logic.Basic](API.md#philliblogicbasic), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Logic.Defeasible](API.md#philliblogicdefeasible) | Bridge | 7 | [PhilLib.Epistemology.BeliefRevision](API.md#phillibepistemologybeliefrevision), [PhilLib.Logic.Background](API.md#philliblogicbackground) |
| [PhilLib.Logic.Determination](API.md#philliblogicdetermination) | Foundation | 1 | None |
| [PhilLib.Logic.Disjunctive](API.md#philliblogicdisjunctive) | Bridge | 8 | [PhilLib.Logic.Defeasible](API.md#philliblogicdefeasible) |
| [PhilLib.Logic.FirstOrder](API.md#philliblogicfirstorder) | Area | 4 | [PhilLib.Foundations.Translation](API.md#phillibfoundationstranslation), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Logic.Frames](API.md#philliblogicframes) | Foundation | 2 | [PhilLib.Logic.Basic](API.md#philliblogicbasic) |
| [PhilLib.Logic.Free](API.md#philliblogicfree) | Area | 6 | [PhilLib.Logic.FirstOrder](API.md#philliblogicfirstorder), [PhilLib.Logic.ManyValued](API.md#philliblogicmanyvalued) |
| [PhilLib.Logic.Goedel](API.md#philliblogicgoedel) | Area | 8 | [PhilLib.Foundations.Translation](API.md#phillibfoundationstranslation), [PhilLib.Logic.Intuitionistic](API.md#philliblogicintuitionistic), [PhilLib.Logic.ProofSystem](API.md#philliblogicproofsystem) |
| [PhilLib.Logic.Interactions](API.md#philliblogicinteractions) | Bridge | 13 | [PhilLib.Epistemology.BeliefRevision](API.md#phillibepistemologybeliefrevision), [PhilLib.Epistemology.PublicAnnouncement](API.md#phillibepistemologypublicannouncement), [PhilLib.Ethics.Dilemmas](API.md#phillibethicsdilemmas), [PhilLib.Logic.Conditionals](API.md#philliblogicconditionals) |
| [PhilLib.Logic.Intuitionistic](API.md#philliblogicintuitionistic) | Area | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Frames](API.md#philliblogicframes) |
| [PhilLib.Logic.Limit](API.md#philliblogiclimit) | Area | 5 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Counterfactual](API.md#philliblogiccounterfactual) |
| [PhilLib.Logic.LinearTime](API.md#philliblogiclineartime) | Area | 7 | [PhilLib.Logic.Tense](API.md#philliblogictense) |
| [PhilLib.Logic.ManyValued](API.md#philliblogicmanyvalued) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Logic.MinimalConflict](API.md#philliblogicminimalconflict) | Foundation | 3 | [PhilLib.Logic.Background](API.md#philliblogicbackground) |
| [PhilLib.Logic.MixedStandards](API.md#philliblogicmixedstandards) | Bridge | 9 | [PhilLib.Language.FixedPointTruth](API.md#philliblanguagefixedpointtruth), [PhilLib.Logic.Paraconsistency](API.md#philliblogicparaconsistency) |
| [PhilLib.Logic.ModalSystems](API.md#philliblogicmodalsystems) | Bridge | 7 | [PhilLib.Epistemology.KnowledgeBelief](API.md#phillibepistemologyknowledgebelief), [PhilLib.Logic.ProofSystem](API.md#philliblogicproofsystem) |
| [PhilLib.Logic.ModalTranslation](API.md#philliblogicmodaltranslation) | Area | 7 | [PhilLib.Foundations.Translation](API.md#phillibfoundationstranslation), [PhilLib.Logic.ProofSystem](API.md#philliblogicproofsystem) |
| [PhilLib.Logic.Paraconsistency](API.md#philliblogicparaconsistency) | Area | 5 | [PhilLib.Logic.Relevance](API.md#philliblogicrelevance) |
| [PhilLib.Logic.ProofSystem](API.md#philliblogicproofsystem) | Area | 3 | [PhilLib.Logic.Frames](API.md#philliblogicframes) |
| [PhilLib.Logic.Quantified](API.md#philliblogicquantified) | Area | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Frames](API.md#philliblogicframes) |
| [PhilLib.Logic.RankingAgreement](API.md#philliblogicrankingagreement) | Bridge | 15 | [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.Logic.Interactions](API.md#philliblogicinteractions) |
| [PhilLib.Logic.Relevance](API.md#philliblogicrelevance) | Area | 4 | [PhilLib.Logic.Basic](API.md#philliblogicbasic), [PhilLib.Logic.ManyValued](API.md#philliblogicmanyvalued) |
| [PhilLib.Logic.RestrictedFitch](API.md#philliblogicrestrictedfitch) | Bridge | 14 | [PhilLib.Logic.Interactions](API.md#philliblogicinteractions) |
| [PhilLib.Logic.SelectionMaps](API.md#philliblogicselectionmaps) | Area | 10 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Counterfactual](API.md#philliblogiccounterfactual), [PhilLib.Logic.ModalTranslation](API.md#philliblogicmodaltranslation) |
| [PhilLib.Logic.SuccessorTests](API.md#philliblogicsuccessortests) | Area | 8 | [PhilLib.Foundations.Reflection](API.md#phillibfoundationsreflection), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Counterfactual](API.md#philliblogiccounterfactual) |
| [PhilLib.Logic.SupportSemantics](API.md#philliblogicsupportsemantics) | Area | 4 | [PhilLib.Foundations.Semantics](API.md#phillibfoundationssemantics), [PhilLib.Logic.ManyValued](API.md#philliblogicmanyvalued) |
| [PhilLib.Logic.TemporalApplications](API.md#philliblogictemporalapplications) | Bridge | 17 | [PhilLib.Language.RevisionTruth](API.md#philliblanguagerevisiontruth), [PhilLib.Logic.LinearTime](API.md#philliblogiclineartime), [PhilLib.Metaphysics.TemporalOntology](API.md#phillibmetaphysicstemporalontology) |
| [PhilLib.Logic.Tense](API.md#philliblogictense) | Area | 6 | [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.Logic.Time](API.md#philliblogictime) |
| [PhilLib.Logic.Time](API.md#philliblogictime) | Area | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Frames](API.md#philliblogicframes) |

### Metaethics

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Metaethics.Embedding](API.md#phillibmetaethicsembedding) | Bridge | 6 | [PhilLib.Language.TruthConditions](API.md#philliblanguagetruthconditions), [PhilLib.Metaethics.Realism](API.md#phillibmetaethicsrealism) |
| [PhilLib.Metaethics.Partial](API.md#phillibmetaethicspartial) | Area | 3 | [PhilLib.Metaethics.Realism](API.md#phillibmetaethicsrealism) |
| [PhilLib.Metaethics.Realism](API.md#phillibmetaethicsrealism) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |

### Metaphysics

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Metaphysics.Actualism](API.md#phillibmetaphysicsactualism) | Bridge | 7 | [PhilLib.Metaphysics.Dependence](API.md#phillibmetaphysicsdependence) |
| [PhilLib.Metaphysics.Atomism](API.md#phillibmetaphysicsatomism) | Area | 6 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Metaphysics.Grounding](API.md#phillibmetaphysicsgrounding), [PhilLib.Metaphysics.Mereology](API.md#phillibmetaphysicsmereology) |
| [PhilLib.Metaphysics.BinaryParts](API.md#phillibmetaphysicsbinaryparts) | Area | 7 | [PhilLib.Metaphysics.Atomism](API.md#phillibmetaphysicsatomism) |
| [PhilLib.Metaphysics.Causation](API.md#phillibmetaphysicscausation) | Bridge | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Science.Intervention](API.md#phillibscienceintervention) |
| [PhilLib.Metaphysics.CauseMembership](API.md#phillibmetaphysicscausemembership) | Bridge | 5 | [PhilLib.Metaphysics.Causation](API.md#phillibmetaphysicscausation) |
| [PhilLib.Metaphysics.Constitution](API.md#phillibmetaphysicsconstitution) | Bridge | 10 | [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.Metaphysics.Identity](API.md#phillibmetaphysicsidentity) |
| [PhilLib.Metaphysics.Counterpart](API.md#phillibmetaphysicscounterpart) | Bridge | 9 | [PhilLib.Metaphysics.Worlds](API.md#phillibmetaphysicsworlds) |
| [PhilLib.Metaphysics.Dependence](API.md#phillibmetaphysicsdependence) | Bridge | 6 | [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.Logic.Quantified](API.md#philliblogicquantified) |
| [PhilLib.Metaphysics.Essence](API.md#phillibmetaphysicsessence) | Bridge | 7 | [PhilLib.Metaphysics.Dependence](API.md#phillibmetaphysicsdependence) |
| [PhilLib.Metaphysics.FissionScope](API.md#phillibmetaphysicsfissionscope) | Area | 7 | [PhilLib.Logic.MinimalConflict](API.md#philliblogicminimalconflict), [PhilLib.Metaphysics.PersonalIdentity](API.md#phillibmetaphysicspersonalidentity) |
| [PhilLib.Metaphysics.FoundationsAndParts](API.md#phillibmetaphysicsfoundationsandparts) | Area | 8 | [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.Metaphysics.Atomism](API.md#phillibmetaphysicsatomism) |
| [PhilLib.Metaphysics.Grounding](API.md#phillibmetaphysicsgrounding) | Area | 3 | [PhilLib.Logic.Frames](API.md#philliblogicframes) |
| [PhilLib.Metaphysics.Identity](API.md#phillibmetaphysicsidentity) | Bridge | 8 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Determination](API.md#philliblogicdetermination), [PhilLib.Metaphysics.Mereology](API.md#phillibmetaphysicsmereology), [PhilLib.Mind.Global](API.md#phillibmindglobal) |
| [PhilLib.Metaphysics.Laws](API.md#phillibmetaphysicslaws) | Area | 5 | [PhilLib.Foundations.Semantics](API.md#phillibfoundationssemantics), [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Metaphysics.Mereology](API.md#phillibmetaphysicsmereology) | Area | 3 | [PhilLib.Logic.Frames](API.md#philliblogicframes) |
| [PhilLib.Metaphysics.Nominalism](API.md#phillibmetaphysicsnominalism) | Bridge | 10 | [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.Metaphysics.Identity](API.md#phillibmetaphysicsidentity) |
| [PhilLib.Metaphysics.Persistence](API.md#phillibmetaphysicspersistence) | Bridge | 7 | [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.Logic.Quantified](API.md#philliblogicquantified), [PhilLib.Metaphysics.Mereology](API.md#phillibmetaphysicsmereology) |
| [PhilLib.Metaphysics.PersonalIdentity](API.md#phillibmetaphysicspersonalidentity) | Area | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Frames](API.md#philliblogicframes) |
| [PhilLib.Metaphysics.Qualities](API.md#phillibmetaphysicsqualities) | Bridge | 10 | [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.Metaphysics.Identity](API.md#phillibmetaphysicsidentity) |
| [PhilLib.Metaphysics.RootedDescent](API.md#phillibmetaphysicsrooteddescent) | Area | 9 | [PhilLib.Metaphysics.FoundationsAndParts](API.md#phillibmetaphysicsfoundationsandparts) |
| [PhilLib.Metaphysics.StageGrowth](API.md#phillibmetaphysicsstagegrowth) | Bridge | 10 | [PhilLib.Metaphysics.TemporalOntology](API.md#phillibmetaphysicstemporalontology) |
| [PhilLib.Metaphysics.Substance](API.md#phillibmetaphysicssubstance) | Bridge | 11 | [PhilLib.Logic.Determination](API.md#philliblogicdetermination), [PhilLib.Metaphysics.Qualities](API.md#phillibmetaphysicsqualities) |
| [PhilLib.Metaphysics.TemporalOntology](API.md#phillibmetaphysicstemporalontology) | Bridge | 9 | [PhilLib.Logic.Time](API.md#philliblogictime), [PhilLib.Metaphysics.Actualism](API.md#phillibmetaphysicsactualism) |
| [PhilLib.Metaphysics.Theseus](API.md#phillibmetaphysicstheseus) | Area | 5 | [PhilLib.Metaphysics.PersonalIdentity](API.md#phillibmetaphysicspersonalidentity) |
| [PhilLib.Metaphysics.Worlds](API.md#phillibmetaphysicsworlds) | Bridge | 8 | [PhilLib.Metaphysics.Actualism](API.md#phillibmetaphysicsactualism) |

### Mind

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Mind.ChineseRoom](API.md#phillibmindchineseroom) | Area | 5 | [PhilLib.Mind.Roles](API.md#phillibmindroles) |
| [PhilLib.Mind.CoCauses](API.md#phillibmindcocauses) | Area | 6 | [PhilLib.Mind.Exclusion](API.md#phillibmindexclusion) |
| [PhilLib.Mind.Elimination](API.md#phillibmindelimination) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Mind.Exclusion](API.md#phillibmindexclusion) | Area | 5 | [PhilLib.Mind.Roles](API.md#phillibmindroles) |
| [PhilLib.Mind.Global](API.md#phillibmindglobal) | Area | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Mind.Supervenience](API.md#phillibmindsupervenience) |
| [PhilLib.Mind.Identity](API.md#phillibmindidentity) | Area | 3 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Mind.JointReference](API.md#phillibmindjointreference) | Area | 3 | [PhilLib.Mind.Elimination](API.md#phillibmindelimination) |
| [PhilLib.Mind.Mary](API.md#phillibmindmary) | Area | 3 | [PhilLib.Logic.Background](API.md#philliblogicbackground) |
| [PhilLib.Mind.RealizationLaws](API.md#phillibmindrealizationlaws) | Area | 5 | [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.Mind.Identity](API.md#phillibmindidentity) |
| [PhilLib.Mind.Roles](API.md#phillibmindroles) | Area | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Mind.Supervenience](API.md#phillibmindsupervenience) |
| [PhilLib.Mind.Supervenience](API.md#phillibmindsupervenience) | Area | 2 | [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Mind.WorldLabels](API.md#phillibmindworldlabels) | Area | 6 | [PhilLib.Mind.Global](API.md#phillibmindglobal), [PhilLib.Mind.Roles](API.md#phillibmindroles) |

### PhilosophyOfMathematics

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.PhilosophyOfMathematics.Abstraction](API.md#phillibphilosophyofmathematicsabstraction) | Area | 1 | None |
| [PhilLib.PhilosophyOfMathematics.Access](API.md#phillibphilosophyofmathematicsaccess) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.PhilosophyOfMathematics.Calculus](API.md#phillibphilosophyofmathematicscalculus) | Area | 3 | [PhilLib.Foundations.Semantics](API.md#phillibfoundationssemantics), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.PhilosophyOfMathematics.Positions](API.md#phillibphilosophyofmathematicspositions) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.PhilosophyOfMathematics.Practice](API.md#phillibphilosophyofmathematicspractice) | Area | 4 | [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.PhilosophyOfMathematics.Access](API.md#phillibphilosophyofmathematicsaccess) |
| [PhilLib.PhilosophyOfMathematics.Predecessor](API.md#phillibphilosophyofmathematicspredecessor) | Area | 5 | [PhilLib.PhilosophyOfMathematics.Principles](API.md#phillibphilosophyofmathematicsprinciples) |
| [PhilLib.PhilosophyOfMathematics.Principles](API.md#phillibphilosophyofmathematicsprinciples) | Area | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Determination](API.md#philliblogicdetermination), [PhilLib.PhilosophyOfMathematics.Abstraction](API.md#phillibphilosophyofmathematicsabstraction) |
| [PhilLib.PhilosophyOfMathematics.Witnesses](API.md#phillibphilosophyofmathematicswitnesses) | Bridge | 5 | [PhilLib.Logic.Intuitionistic](API.md#philliblogicintuitionistic) |

### Politics

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Politics.Distribution](API.md#phillibpoliticsdistribution) | Bridge | 4 | [PhilLib.Ethics.Distribution](API.md#phillibethicsdistribution) |
| [PhilLib.Politics.Entitlement](API.md#phillibpoliticsentitlement) | Area | 3 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Politics.Liberties](API.md#phillibpoliticsliberties) | Bridge | 4 | [PhilLib.Ethics.LiberalParadox](API.md#phillibethicsliberalparadox) |
| [PhilLib.Politics.Rectification](API.md#phillibpoliticsrectification) | Area | 4 | [PhilLib.Politics.Entitlement](API.md#phillibpoliticsentitlement) |

### Religion

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Religion.Cosmological](API.md#phillibreligioncosmological) | Bridge | 5 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Metaphysics.Grounding](API.md#phillibmetaphysicsgrounding) |
| [PhilLib.Religion.Design](API.md#phillibreligiondesign) | Bridge | 3 | [PhilLib.Science.Confirmation](API.md#phillibscienceconfirmation) |
| [PhilLib.Religion.Evil](API.md#phillibreligionevil) | Bridge | 5 | [PhilLib.Logic.MinimalConflict](API.md#philliblogicminimalconflict), [PhilLib.Science.Confirmation](API.md#phillibscienceconfirmation) |
| [PhilLib.Religion.Indifference](API.md#phillibreligionindifference) | Bridge | 7 | [PhilLib.Religion.Design](API.md#phillibreligiondesign), [PhilLib.Religion.Evil](API.md#phillibreligionevil) |
| [PhilLib.Religion.Ontological](API.md#phillibreligionontological) | Area | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Frames](API.md#philliblogicframes) |
| [PhilLib.Religion.Prevention](API.md#phillibreligionprevention) | Bridge | 6 | [PhilLib.Religion.Evil](API.md#phillibreligionevil) |

### Science

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Science.Abduction](API.md#phillibscienceabduction) | Area | 3 | [PhilLib.Science.Adequacy](API.md#phillibscienceadequacy) |
| [PhilLib.Science.Adequacy](API.md#phillibscienceadequacy) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Science.Confirmation](API.md#phillibscienceconfirmation) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Science.Explanation](API.md#phillibscienceexplanation) | Area | 6 | [PhilLib.Science.Falsification](API.md#phillibsciencefalsification), [PhilLib.Science.Graphs](API.md#phillibsciencegraphs) |
| [PhilLib.Science.Falsification](API.md#phillibsciencefalsification) | Area | 2 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Science.Graphs](API.md#phillibsciencegraphs) | Area | 4 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Science.Intervention](API.md#phillibscienceintervention) |
| [PhilLib.Science.Identification](API.md#phillibscienceidentification) | Bridge | 8 | [PhilLib.Logic.Comparison](API.md#philliblogiccomparison), [PhilLib.Logic.Frames](API.md#philliblogicframes), [PhilLib.Mind.Global](API.md#phillibmindglobal), [PhilLib.Science.Intervention](API.md#phillibscienceintervention) |
| [PhilLib.Science.Intervention](API.md#phillibscienceintervention) | Area | 2 | [PhilLib.Logic.Determination](API.md#philliblogicdetermination) |
| [PhilLib.Science.Mediation](API.md#phillibsciencemediation) | Area | 6 | [PhilLib.Logic.Background](API.md#philliblogicbackground), [PhilLib.Science.Graphs](API.md#phillibsciencegraphs) |
| [PhilLib.Science.NicodDirect](API.md#phillibsciencenicoddirect) | Area | 4 | [PhilLib.Science.Ravens](API.md#phillibscienceravens) |
| [PhilLib.Science.RavenScope](API.md#phillibscienceravenscope) | Area | 6 | [PhilLib.Logic.MinimalConflict](API.md#philliblogicminimalconflict), [PhilLib.Science.Ravens](API.md#phillibscienceravens) |
| [PhilLib.Science.Ravens](API.md#phillibscienceravens) | Area | 3 | [PhilLib.Science.Confirmation](API.md#phillibscienceconfirmation) |
| [PhilLib.Science.StructuralAdequacy](API.md#phillibsciencestructuraladequacy) | Area | 3 | [PhilLib.Science.Adequacy](API.md#phillibscienceadequacy) |

### Social

| Topic | Layer | Topics loaded | Direct topic dependencies |
| --- | --- | ---: | --- |
| [PhilLib.Social.Arrow](API.md#phillibsocialarrow) | Bridge | 3 | [PhilLib.Ethics.SocialChoice](API.md#phillibethicssocialchoice), [PhilLib.Logic.Comparison](API.md#philliblogiccomparison) |
| [PhilLib.Social.Domain](API.md#phillibsocialdomain) | Bridge | 4 | [PhilLib.Social.Arrow](API.md#phillibsocialarrow) |
| [PhilLib.Social.Preferences](API.md#phillibsocialpreferences) | Bridge | 10 | [PhilLib.Decision.Lottery](API.md#phillibdecisionlottery), [PhilLib.Ethics.Consequences](API.md#phillibethicsconsequences), [PhilLib.Social.Domain](API.md#phillibsocialdomain) |
| [PhilLib.Social.Range](API.md#phillibsocialrange) | Bridge | 5 | [PhilLib.Social.Strategy](API.md#phillibsocialstrategy) |
| [PhilLib.Social.Strategy](API.md#phillibsocialstrategy) | Bridge | 4 | [PhilLib.Social.Arrow](API.md#phillibsocialarrow) |
| [PhilLib.Social.WeakArrow](API.md#phillibsocialweakarrow) | Bridge | 5 | [PhilLib.Social.Domain](API.md#phillibsocialdomain) |
