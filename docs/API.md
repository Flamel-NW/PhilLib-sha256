# Public API

[Home](../README.md) · [Finder](Finder.html) · [Theories](Theories.md) · [Concepts](Concepts.md) · [API](API.md) · [Imports](Imports.md) · [Theorems](Theorems.md) · [Comparisons](Comparisons.md) · [Audit](Audit.md) · [Bibliography](Bibliography.md)

0.3.0 · 216 topic modules · 2072 theorems · 1103 comparisons

Import `PhilLib` for the complete collection, `PhilLib.Foundations` for shared tools, or any subject below. This reference covers 1780 named definitions, abbreviations, structures and inductive types. Follow the source link for fields and constructors. The [theorem index](Theorems.md) completes the set of 3852 author-declared signatures.

## Import paths

- [`import PhilLib.Action`](../PhilLib/Action.lean) — [Descriptions](#phillibactiondescriptions), [Histories](#phillibactionhistories), [Initiation](#phillibactioninitiation), [Intention](#phillibactionintention), [PartialPlans](#phillibactionpartialplans), [Reasons](#phillibactionreasons)
- [`import PhilLib.Aesthetics`](../PhilLib/Aesthetics.lean) — [Art](#phillibaestheticsart), [Judgment](#phillibaestheticsjudgment), [Standing](#phillibaestheticsstanding)
- [`import PhilLib.Decision`](../PhilLib/Decision.lean) — [Ambiguity](#phillibdecisionambiguity), [ConditionalChoice](#phillibdecisionconditionalchoice), [DaySignal](#phillibdecisiondaysignal), [Lottery](#phillibdecisionlottery), [Newcomb](#phillibdecisionnewcomb), [SleepingBeauty](#phillibdecisionsleepingbeauty), [Subjective](#phillibdecisionsubjective)
- [`import PhilLib.Epistemology`](../PhilLib/Epistemology.lean) — [Standards](#phillibepistemologystandards), [Agreement](#phillibepistemologyagreement), [Armchair](#phillibepistemologyarmchair), [Basing](#phillibepistemologybasing), [BeliefRevision](#phillibepistemologybeliefrevision), [BeliefScope](#phillibepistemologybeliefscope), [CausalKnowledge](#phillibepistemologycausalknowledge), [Closure](#phillibepistemologyclosure), [Coherence](#phillibepistemologycoherence), [Conditionalization](#phillibepistemologyconditionalization), [Credence](#phillibepistemologycredence), [DutchBook](#phillibepistemologydutchbook), [Evidence](#phillibepistemologyevidence), [EvidenceBase](#phillibepistemologyevidencebase), [FalseLemmas](#phillibepistemologyfalselemmas), [FitchScope](#phillibepistemologyfitchscope), [FrameScope](#phillibepistemologyframescope), [Gettier](#phillibepistemologygettier), [InferentialReliability](#phillibepistemologyinferentialreliability), [Jeffrey](#phillibepistemologyjeffrey), [Knowledge](#phillibepistemologyknowledge), [KnowledgeBelief](#phillibepistemologyknowledgebelief), [Learning](#phillibepistemologylearning), [MethodTracking](#phillibepistemologymethodtracking), [PublicAnnouncement](#phillibepistemologypublicannouncement), [Regress](#phillibepistemologyregress), [Reliability](#phillibepistemologyreliability), [Skepticism](#phillibepistemologyskepticism), [Testimony](#phillibepistemologytestimony), [Tracking](#phillibepistemologytracking), [Transmission](#phillibepistemologytransmission), [Virtue](#phillibepistemologyvirtue)
- [`import PhilLib.Ethics`](../PhilLib/Ethics.lean) — [Alternatives](#phillibethicsalternatives), [Character](#phillibethicscharacter), [CodeCost](#phillibethicscodecost), [Complaints](#phillibethicscomplaints), [Consequences](#phillibethicsconsequences), [Control](#phillibethicscontrol), [Dilemmas](#phillibethicsdilemmas), [Distribution](#phillibethicsdistribution), [DoubleEffect](#phillibethicsdoubleeffect), [Involvement](#phillibethicsinvolvement), [LiberalParadox](#phillibethicsliberalparadox), [Obligation](#phillibethicsobligation), [Population](#phillibethicspopulation), [Reparation](#phillibethicsreparation), [Rescue](#phillibethicsrescue), [RightsScope](#phillibethicsrightsscope), [SocialChoice](#phillibethicssocialchoice), [Transfers](#phillibethicstransfers), [UniversalLaw](#phillibethicsuniversallaw)
- [`import PhilLib.Foundations`](../PhilLib/Foundations.lean) — [Alignment](#phillibfoundationsalignment), [Semantics](#phillibfoundationssemantics), [Reflection](#phillibfoundationsreflection), [Regions](#phillibfoundationsregions), [Translation](#phillibfoundationstranslation), [WitnessTransfer](#phillibfoundationswitnesstransfer), [Basic](#philliblogicbasic), [Comparison](#philliblogiccomparison), [Background](#philliblogicbackground), [MinimalConflict](#philliblogicminimalconflict), [Determination](#philliblogicdetermination), [Frames](#philliblogicframes)
- [`import PhilLib.Language`](../PhilLib/Language.lean) — [BeliefContent](#philliblanguagebeliefcontent), [Designation](#philliblanguagedesignation), [Boundaries](#philliblanguageboundaries), [Character](#philliblanguagecharacter), [DescriptionSyntax](#philliblanguagedescriptionsyntax), [Descriptions](#philliblanguagedescriptions), [Externalism](#philliblanguageexternalism), [FirstOrderBridge](#philliblanguagefirstorderbridge), [FixedPointTruth](#philliblanguagefixedpointtruth), [GodelSchmidt](#philliblanguagegodelschmidt), [Implicature](#philliblanguageimplicature), [InferentialRole](#philliblanguageinferentialrole), [MaterialInference](#philliblanguagematerialinference), [PartialDesignation](#philliblanguagepartialdesignation), [Projection](#philliblanguageprojection), [ProjectionOrders](#philliblanguageprojectionorders), [ProjectionSyntax](#philliblanguageprojectionsyntax), [Reference](#philliblanguagereference), [RevisionTruth](#philliblanguagerevisiontruth), [SecondaryImplicature](#philliblanguagesecondaryimplicature), [SpeechActs](#philliblanguagespeechacts), [Support](#philliblanguagesupport), [Tarski](#philliblanguagetarski), [Transmission](#philliblanguagetransmission), [Truth](#philliblanguagetruth), [TruthConditions](#philliblanguagetruthconditions), [TruthSupport](#philliblanguagetruthsupport), [Uptake](#philliblanguageuptake), [Vagueness](#philliblanguagevagueness)
- [`import PhilLib.Law`](../PhilLib/Law.lean) — [Interpretation](#philliblawinterpretation), [Validity](#philliblawvalidity)
- [`import PhilLib.Logic`](../PhilLib/Logic.lean) — [Background](#philliblogicbackground), [Basic](#philliblogicbasic), [Comparison](#philliblogiccomparison), [ConditionalCalculus](#philliblogicconditionalcalculus), [Conditionals](#philliblogicconditionals), [Counterfactual](#philliblogiccounterfactual), [Defeasible](#philliblogicdefeasible), [Determination](#philliblogicdetermination), [Disjunctive](#philliblogicdisjunctive), [FirstOrder](#philliblogicfirstorder), [Frames](#philliblogicframes), [Free](#philliblogicfree), [Goedel](#philliblogicgoedel), [Interactions](#philliblogicinteractions), [Intuitionistic](#philliblogicintuitionistic), [Limit](#philliblogiclimit), [LinearTime](#philliblogiclineartime), [AtomScope](#philliblogicatomscope), [ManyValued](#philliblogicmanyvalued), [SupportSemantics](#philliblogicsupportsemantics), [MinimalConflict](#philliblogicminimalconflict), [MixedStandards](#philliblogicmixedstandards), [ModalSystems](#philliblogicmodalsystems), [ModalTranslation](#philliblogicmodaltranslation), [Paraconsistency](#philliblogicparaconsistency), [ProofSystem](#philliblogicproofsystem), [Quantified](#philliblogicquantified), [Relevance](#philliblogicrelevance), [RankingAgreement](#philliblogicrankingagreement), [RestrictedFitch](#philliblogicrestrictedfitch), [SelectionMaps](#philliblogicselectionmaps), [SuccessorTests](#philliblogicsuccessortests), [TemporalApplications](#philliblogictemporalapplications), [Tense](#philliblogictense), [Time](#philliblogictime)
- [`import PhilLib.Metaethics`](../PhilLib/Metaethics.lean) — [Embedding](#phillibmetaethicsembedding), [Partial](#phillibmetaethicspartial), [Realism](#phillibmetaethicsrealism)
- [`import PhilLib.Metaphysics`](../PhilLib/Metaphysics.lean) — [Actualism](#phillibmetaphysicsactualism), [Atomism](#phillibmetaphysicsatomism), [BinaryParts](#phillibmetaphysicsbinaryparts), [Causation](#phillibmetaphysicscausation), [CauseMembership](#phillibmetaphysicscausemembership), [Constitution](#phillibmetaphysicsconstitution), [Counterpart](#phillibmetaphysicscounterpart), [Dependence](#phillibmetaphysicsdependence), [Essence](#phillibmetaphysicsessence), [FissionScope](#phillibmetaphysicsfissionscope), [FoundationsAndParts](#phillibmetaphysicsfoundationsandparts), [Grounding](#phillibmetaphysicsgrounding), [Identity](#phillibmetaphysicsidentity), [Laws](#phillibmetaphysicslaws), [Mereology](#phillibmetaphysicsmereology), [Nominalism](#phillibmetaphysicsnominalism), [Persistence](#phillibmetaphysicspersistence), [PersonalIdentity](#phillibmetaphysicspersonalidentity), [Qualities](#phillibmetaphysicsqualities), [RootedDescent](#phillibmetaphysicsrooteddescent), [Substance](#phillibmetaphysicssubstance), [TemporalOntology](#phillibmetaphysicstemporalontology), [StageGrowth](#phillibmetaphysicsstagegrowth), [Theseus](#phillibmetaphysicstheseus), [Worlds](#phillibmetaphysicsworlds)
- [`import PhilLib.Mind`](../PhilLib/Mind.lean) — [ChineseRoom](#phillibmindchineseroom), [CoCauses](#phillibmindcocauses), [Elimination](#phillibmindelimination), [Exclusion](#phillibmindexclusion), [Global](#phillibmindglobal), [Identity](#phillibmindidentity), [JointReference](#phillibmindjointreference), [Mary](#phillibmindmary), [RealizationLaws](#phillibmindrealizationlaws), [Roles](#phillibmindroles), [Supervenience](#phillibmindsupervenience), [WorldLabels](#phillibmindworldlabels)
- [`import PhilLib.PhilosophyOfMathematics`](../PhilLib/PhilosophyOfMathematics.lean) — [Abstraction](#phillibphilosophyofmathematicsabstraction), [Access](#phillibphilosophyofmathematicsaccess), [Calculus](#phillibphilosophyofmathematicscalculus), [Positions](#phillibphilosophyofmathematicspositions), [Practice](#phillibphilosophyofmathematicspractice), [Predecessor](#phillibphilosophyofmathematicspredecessor), [Principles](#phillibphilosophyofmathematicsprinciples), [Witnesses](#phillibphilosophyofmathematicswitnesses)
- [`import PhilLib.Politics`](../PhilLib/Politics.lean) — [Distribution](#phillibpoliticsdistribution), [Entitlement](#phillibpoliticsentitlement), [Liberties](#phillibpoliticsliberties), [Rectification](#phillibpoliticsrectification)
- [`import PhilLib.Religion`](../PhilLib/Religion.lean) — [Cosmological](#phillibreligioncosmological), [Design](#phillibreligiondesign), [Evil](#phillibreligionevil), [Indifference](#phillibreligionindifference), [Ontological](#phillibreligionontological), [Prevention](#phillibreligionprevention)
- [`import PhilLib.Science`](../PhilLib/Science.lean) — [Abduction](#phillibscienceabduction), [Adequacy](#phillibscienceadequacy), [Confirmation](#phillibscienceconfirmation), [Explanation](#phillibscienceexplanation), [Falsification](#phillibsciencefalsification), [Graphs](#phillibsciencegraphs), [Identification](#phillibscienceidentification), [Intervention](#phillibscienceintervention), [Mediation](#phillibsciencemediation), [NicodDirect](#phillibsciencenicoddirect), [RavenScope](#phillibscienceravenscope), [Ravens](#phillibscienceravens), [StructuralAdequacy](#phillibsciencestructuraladequacy)
- [`import PhilLib.Social`](../PhilLib/Social.lean) — [Preferences](#phillibsocialpreferences), [Arrow](#phillibsocialarrow), [Domain](#phillibsocialdomain), [Range](#phillibsocialrange), [Strategy](#phillibsocialstrategy), [WeakArrow](#phillibsocialweakarrow)

When a file exports only theorems, follow its theorem link for the full list. Import paths name files. The declaration namespace may differ.

## PhilLib.Action.Descriptions

[Source](../PhilLib/Action/Descriptions.lean) · [Guide](PracticeReview.md) · [PhilLib.Action.Descriptions](Audit.md#phillibactiondescriptions) · 2 entries

Fixed plans under varying awareness of the prowler.

[4 theorems in this module](Theorems.md#phillibactiondescriptions)

### [`PhilLib.Intention.switchCase`](../PhilLib/Action/Descriptions.lean#L9)

`def` · Hold ends and adopted means fixed while varying anticipation of the alert.

```lean
PhilLib.Intention.switchCase (expects : Prop) : PhilLib.Intention.Plan PhilLib.Intention.Light
```

### [`PhilLib.Intention.unnoticed`](../PhilLib/Action/Descriptions.lean#L13)

`def` · Davidson's unanticipated alert, with the flip represented as a chosen means.

```lean
PhilLib.Intention.unnoticed : PhilLib.Intention.Plan PhilLib.Intention.Light
```

## PhilLib.Action.Histories

[Source](../PhilLib/Action/Histories.lean) · [Guide](Agency.md) · [PhilLib.Action.Histories](Audit.md#phillibactionhistories) · 12 entries

Actions projected from continuations with fixed pasts and laws, and an attribution rule on branching histories.

[7 theorems in this module](Theorems.md#phillibactionhistories)

### [`PhilLib.Histories.Model`](../PhilLib/Action/Histories.lean#L14)

`structure` · Histories have pasts, laws, continuations and an action read from each continuation.

```lean
PhilLib.Histories.Model (H P L F A : Type) : Type
```

### [`PhilLib.Histories.base`](../PhilLib/Action/Histories.lean#L21)

`def` · The facts and laws held fixed in a counterfactual search.

```lean
PhilLib.Histories.base {H P L F A : Type} (m : PhilLib.Histories.Model H P L F A) (h : H) :
  P × L
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Histories.base {H P L F A : Type} (m : PhilLib.Histories.Model H P L F A) (h : H) : Prod P L
```

</details>

### [`PhilLib.Histories.access`](../PhilLib/Action/Histories.lean#L24)

`def` · Alternative histories agree on both fixed components.

```lean
PhilLib.Histories.access {H P L F A : Type} (m : PhilLib.Histories.Model H P L F A) :
  PhilLib.Relation H
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Histories.access {H P L F A : Type} (m : PhilLib.Histories.Model H P L F A) : PhilLib.Relation H
```

</details>

### [`PhilLib.Histories.Deterministic`](../PhilLib/Action/Histories.lean#L27)

`def` · Same past and laws determine the entire continuation.

```lean
PhilLib.Histories.Deterministic {H P L F A : Type} (m : PhilLib.Histories.Model H P L F A) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Histories.Deterministic {H P L F A : Type} (m : PhilLib.Histories.Model H P L F A) : Prop
```

</details>

### [`PhilLib.Histories.Alternative`](../PhilLib/Action/Histories.lean#L30)

`def` · A different final action somewhere with the same past and laws.

```lean
PhilLib.Histories.Alternative {H P L F A : Type} (m : PhilLib.Histories.Model H P L F A)
  (i : H) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Histories.Alternative {H P L F A : Type} (m : PhilLib.Histories.Model H P L F A) (i : H) : Prop
```

</details>

### [`PhilLib.Histories.Settled`](../PhilLib/Action/Histories.lean#L34)

`def` · All final actions are settled by their pasts and laws.

```lean
PhilLib.Histories.Settled {H P L F A : Type} (m : PhilLib.Histories.Model H P L F A) : Prop
```

### [`PhilLib.Histories.Binary`](../PhilLib/Action/Histories.lean#L58)

`abbrev` · Two possible continuations under a common past and laws.

```lean
PhilLib.Histories.Binary : Type
```

### [`PhilLib.Histories.branches`](../PhilLib/Action/Histories.lean#L61)

`def` · The future may depend on the branch while the action remains fixed.

```lean
PhilLib.Histories.branches (future act : Bool → Bool) : PhilLib.Histories.Binary
```

### [`PhilLib.Histories.Rule`](../PhilLib/Action/Histories.lean#L80)

`abbrev` · An attribution policy on one branching model.

```lean
PhilLib.Histories.Rule : Type
```

### [`PhilLib.Histories.Requires`](../PhilLib/Action/Histories.lean#L83)

`def` · Every positive attribution requires a historical alternative.

```lean
PhilLib.Histories.Requires (r : PhilLib.Histories.Rule) : Prop
```

### [`PhilLib.Histories.Positive`](../PhilLib/Action/Histories.lean#L86)

`def` · There is at least one positive attribution.

```lean
PhilLib.Histories.Positive (r : PhilLib.Histories.Rule) : Prop
```

### [`PhilLib.Histories.OwnSource`](../PhilLib/Action/Histories.lean#L104)

`def` · A source condition local to the actual decision. No actual
intervention and ownership of the process are assessed separately.

```lean
PhilLib.Histories.OwnSource (owns : PhilLib.Agency.Attribution) (s : PhilLib.Agency.Situation) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Histories.OwnSource (owns : PhilLib.Agency.Attribution) (s : PhilLib.Agency.Situation) : Prop
```

</details>

## PhilLib.Action.Initiation

[Source](../PhilLib/Action/Initiation.lean) · [Guide](Agency.md) · [PhilLib.Action.Initiation](Audit.md#phillibactioninitiation) · 8 entries

A graph distinguishes direct agent production from event links, using nonempty causal paths.

[5 theorems in this module](Theorems.md#phillibactioninitiation)

### [`PhilLib.Initiation.Process`](../PhilLib/Action/Initiation.lean#L13)

`structure` · Direct causes of a selected event and other events in its history.
Agents and prior events occupy disjoint sorts.

```lean
PhilLib.Initiation.Process (A E : Type) : Type
```

### [`PhilLib.Initiation.link`](../PhilLib/Action/Initiation.lean#L18)

`def` · Restriction to links between events.

```lean
PhilLib.Initiation.link {A E : Type} (m : PhilLib.Initiation.Process A E) : PhilLib.Relation E
```

### [`PhilLib.Initiation.Agent`](../PhilLib/Action/Initiation.lean#L21)

`def` · Some agent directly produces the target.

```lean
PhilLib.Initiation.Agent {A E : Type} (m : PhilLib.Initiation.Process A E) : Prop
```

### [`PhilLib.Initiation.Event`](../PhilLib/Action/Initiation.lean#L24)

`def` · A prior event directly contributes to the target.

```lean
PhilLib.Initiation.Event {A E : Type} (m : PhilLib.Initiation.Process A E) : Prop
```

### [`PhilLib.Initiation.Source`](../PhilLib/Action/Initiation.lean#L27)

`def` · The agent supplies either the last step or the start of a causal history.

```lean
PhilLib.Initiation.Source {A E : Type} (m : PhilLib.Initiation.Process A E) : Prop
```

### [`PhilLib.Initiation.Exclusive`](../PhilLib/Action/Initiation.lean#L31)

`def` · At most one direct cause of the target across both sorts.

```lean
PhilLib.Initiation.Exclusive {A E : Type} (m : PhilLib.Initiation.Process A E) : Prop
```

### [`PhilLib.Initiation.pair`](../PhilLib/Action/Initiation.lean#L57)

`def` · The earlier event is false and the target is true. Vary the direct
agent and event inputs to the target independently.

```lean
PhilLib.Initiation.pair (a e : Prop) : PhilLib.Initiation.Process Unit Bool
```

### [`PhilLib.Initiation.relayCase`](../PhilLib/Action/Initiation.lean#L88)

`def` · An agent produces the earlier event, which produces the target.

```lean
PhilLib.Initiation.relayCase : PhilLib.Initiation.Process Unit Bool
```

## PhilLib.Action.Intention

[Source](../PhilLib/Action/Intention.lean) · [Guide](Agency.md) · [PhilLib.Action.Intention](Audit.md#phillibactionintention) · 4 entries

Descriptions of one completed act, its ends and adopted means, with foresight as an additional assessment.

[10 theorems in this module](Theorems.md#phillibactionintention)

### [`PhilLib.Intention.Plan`](../PhilLib/Action/Intention.lean#L13)

`structure` · All descriptions in D apply to the realized episode. An adopted means
can itself be the end of a subordinate plan.

```lean
PhilLib.Intention.Plan (D : Type) : Type
```

### [`PhilLib.Intention.Intended`](../PhilLib/Action/Intention.lean#L19)

`inductive` · The least closure of ends under the selected means relation.

```lean
PhilLib.Intention.Intended {D : Type} (p : PhilLib.Intention.Plan D) : D → Prop
```

### [`PhilLib.Intention.Light`](../PhilLib/Action/Intention.lean#L49)

`inductive` · Descriptions of one operation of a household light.

```lean
PhilLib.Intention.Light : Type
```

### [`PhilLib.Intention.lamp`](../PhilLib/Action/Intention.lean#L54)

`def` · The agent flips the switch to illuminate a room, anticipating a signal.

```lean
PhilLib.Intention.lamp : PhilLib.Intention.Plan PhilLib.Intention.Light
```

## PhilLib.Action.PartialPlans

[Source](../PhilLib/Action/PartialPlans.lean) · [Guide](PracticeDepth.md) · [PhilLib.Action.PartialPlans](Audit.md#phillibactionpartialplans) · 5 entries

Prior intentions and persistent elaborations under further deliberation.

[6 theorems in this module](Theorems.md#phillibactionpartialplans)

### [`PhilLib.Intention.Prospect`](../PhilLib/Action/PartialPlans.lean#L16)

`structure` · An inhabited menu of possible elaborations of a prior plan.

```lean
PhilLib.Intention.Prospect (D I : Type) : Type
```

### [`PhilLib.Intention.Required`](../PhilLib/Action/PartialPlans.lean#L24)

`def` · A step occurs in every admitted completion.

```lean
PhilLib.Intention.Required {D I : Type} (p : PhilLib.Intention.Prospect D I) (d : D) : Prop
```

### [`PhilLib.Intention.OpenStep`](../PhilLib/Action/PartialPlans.lean#L27)

`def` · A step occurs in some admitted completion.

```lean
PhilLib.Intention.OpenStep {D I : Type} (p : PhilLib.Intention.Prospect D I) (d : D) : Prop
```

### [`PhilLib.Intention.Journey`](../PhilLib/Action/PartialPlans.lean#L61)

`inductive` · A trip requires a ticket and a choice of two trains.

```lean
PhilLib.Intention.Journey : Type
```

### [`PhilLib.Intention.trip`](../PhilLib/Action/PartialPlans.lean#L71)

`def` · Prior adoption of a destination leaves both selection of a service
and adoption of the necessary purchase to later deliberation.

```lean
PhilLib.Intention.trip : PhilLib.Intention.Prospect PhilLib.Intention.Journey Bool
```

## PhilLib.Action.Reasons

[Source](../PhilLib/Action/Reasons.lean) · [Guide](Agency.md) · [PhilLib.Action.Reasons](Audit.md#phillibactionreasons) · 9 entries

Normative support, uptake and nondeviant guidance for considerations associated with the same act.

[8 theorems in this module](Theorems.md#phillibactionreasons)

### [`PhilLib.Reasons.Episode`](../PhilLib/Action/Reasons.lean#L13)

`structure` · Each consideration concerns the same proposed act. A reason can
causally affect behavior without guiding the agent's performance.

```lean
PhilLib.Reasons.Episode (R : Type) : Type
```

### [`PhilLib.Reasons.Norm`](../PhilLib/Action/Reasons.lean#L22)

`def` · An objective reason in favor of the act.

```lean
PhilLib.Reasons.Norm {R : Type} (m : PhilLib.Reasons.Episode R) (r : R) : Prop
```

### [`PhilLib.Reasons.Motive`](../PhilLib/Action/Reasons.lean#L25)

`def` · A consideration in light of which the agent acts, allowing false beliefs.

```lean
PhilLib.Reasons.Motive {R : Type} (m : PhilLib.Reasons.Episode R) (r : R) : Prop
```

### [`PhilLib.Reasons.Causal`](../PhilLib/Action/Reasons.lean#L28)

`def` · A consideration taken as favoring the act and causally effective.

```lean
PhilLib.Reasons.Causal {R : Type} (m : PhilLib.Reasons.Episode R) (r : R) : Prop
```

### [`PhilLib.Reasons.Factive`](../PhilLib/Action/Reasons.lean#L31)

`def` · A factual consideration playing the motivating role.

```lean
PhilLib.Reasons.Factive {R : Type} (m : PhilLib.Reasons.Episode R) (r : R) : Prop
```

### [`PhilLib.Reasons.casesFour`](../PhilLib/Action/Reasons.lean#L63)

`def` · One episode contains an overlooked reason, an apparent reason, a
genuine guide, and a merely disturbing thought.

```lean
PhilLib.Reasons.casesFour : PhilLib.Reasons.Episode (Bool × Bool)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Reasons.casesFour : PhilLib.Reasons.Episode (Prod Bool Bool)
```

</details>

### [`PhilLib.Reasons.Rationalized`](../PhilLib/Action/Reasons.lean#L81)

`def` · A rationalizing motive under one description can be absent under another.

```lean
PhilLib.Reasons.Rationalized {R D : Type} (e : D → PhilLib.Reasons.Episode R) (d : D) : Prop
```

### [`PhilLib.Reasons.Explained`](../PhilLib/Action/Reasons.lean#L84)

`def` · A proposed criterion using mere causation in place of guidance.

```lean
PhilLib.Reasons.Explained {R D : Type} (e : D → PhilLib.Reasons.Episode R) (d : D) : Prop
```

### [`PhilLib.Reasons.disturbance`](../PhilLib/Action/Reasons.lean#L105)

`def` · In one performance, a thought guides the hand movement but only
causally explains an unplanned disturbance.

```lean
PhilLib.Reasons.disturbance (deliberate : Bool) : PhilLib.Reasons.Episode Unit
```

## PhilLib.Aesthetics.Art

[Source](../PhilLib/Aesthetics/Art.lean) · [Guide](Institutions.md) · [PhilLib.Aesthetics.Art](Audit.md#phillibaestheticsart) · 6 entries

An artworld candidacy test and an intentional relation to prior correct modes of regard in a dated archive.

[7 theorems in this module](Theorems.md#phillibaestheticsart)

### [`PhilLib.Art.Archive`](../PhilLib/Aesthetics/Art.lean#L18)

`structure` · The records of works, artworld representatives and modes of regard.
The intention concerns a way of regarding a work and must be serious.

```lean
PhilLib.Art.Archive (W P M : Type) : Type
```

### [`PhilLib.Art.Institutional`](../PhilLib/Aesthetics/Art.lean#L28)

`def` · An artworld representative has conferred candidacy for appreciation on an artifact.

```lean
PhilLib.Art.Institutional {W P M : Type} (a : PhilLib.Art.Archive W P M) (w : W) : Prop
```

### [`PhilLib.Art.Follows`](../PhilLib/Aesthetics/Art.lean#L32)

`def` · The later object was intended for regard in some way appropriate to the earlier one.

```lean
PhilLib.Art.Follows {W P M : Type} (a : PhilLib.Art.Archive W P M) (u v : W) : Prop
```

### [`PhilLib.Art.Historical`](../PhilLib/Aesthetics/Art.lean#L36)

`inductive` · A first work, or a continuation of an established way of regarding art.

```lean
PhilLib.Art.Historical {W P M : Type} (a : PhilLib.Art.Archive W P M) : W → Prop
```

### [`PhilLib.Art.Closed`](../PhilLib/Aesthetics/Art.lean#L41)

`def` · Close an initial class of works under the intentional relation.

```lean
PhilLib.Art.Closed {W P M : Type} (a : PhilLib.Art.Archive W P M) (p : W → Prop) : Prop
```

### [`PhilLib.Art.sample`](../PhilLib/Aesthetics/Art.lean#L109)

`def` · One first work and four later artifacts. The dates and legitimate
modes are fixed while candidacy and intended regard vary.

```lean
PhilLib.Art.sample : PhilLib.Art.Archive (Option (Bool × Bool)) Unit Unit
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Art.sample : PhilLib.Art.Archive (Option (Prod Bool Bool)) Unit Unit
```

</details>

## PhilLib.Aesthetics.Judgment

[Source](../PhilLib/Aesthetics/Judgment.lean) · [Guide](Institutions.md) · [PhilLib.Aesthetics.Judgment](Audit.md#phillibaestheticsjudgment) · 5 entries

Shared evaluative standards, divergent responses and the dependence of value on form and artistic category.

[7 theorems in this module](Theorems.md#phillibaestheticsjudgment)

### [`PhilLib.Taste.Formal`](../PhilLib/Aesthetics/Judgment.lean#L17)

`def` · Formalism about the verdict in question.

```lean
PhilLib.Taste.Formal {W F V : Type} (form : W → F) (value : W → V) : Prop
```

### [`PhilLib.Taste.Contextual`](../PhilLib/Aesthetics/Judgment.lean#L20)

`def` · The verdict may also depend on the category under which the work falls.

```lean
PhilLib.Taste.Contextual {W F C V : Type} (form : W → F) (category : W → C) (value : W → V) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Taste.Contextual {W F C V : Type} (form : W → F) (category : W → C) (value : W → V) : Prop
```

</details>

### [`PhilLib.Taste.Panel`](../PhilLib/Aesthetics/Judgment.lean#L50)

`structure` · Each judge's reports about the features, response and value of one work.

```lean
PhilLib.Taste.Panel (J F V : Type) : Type
```

### [`PhilLib.Taste.Agrees`](../PhilLib/Aesthetics/Judgment.lean#L56)

`def` · The panel agrees on a report.

```lean
PhilLib.Taste.Agrees {V J : Type} (f : J → V) : Prop
```

### [`PhilLib.Taste.Shared`](../PhilLib/Aesthetics/Judgment.lean#L59)

`def` · The members give the same verdict whenever their descriptions agree.

```lean
PhilLib.Taste.Shared {F V J : Type} (p : PhilLib.Taste.Panel J F V) : Prop
```

## PhilLib.Aesthetics.Standing

[Source](../PhilLib/Aesthetics/Standing.lean) · [Guide](PracticeReview.md) · [PhilLib.Aesthetics.Standing](Audit.md#phillibaestheticsstanding) · 5 entries

Rights in an art history and qualification for a panel of critics.

[5 theorems in this module](Theorems.md#phillibaestheticsstanding)

### [`PhilLib.Art.Provenance`](../PhilLib/Aesthetics/Standing.lean#L18)

`structure` · Unpack the intentional component of an archive. The person whose plan
matters need not be an artworld representative.

```lean
PhilLib.Art.Provenance {W P M : Type} (a : PhilLib.Art.Archive W P M) : Type
```

### [`PhilLib.Art.screened`](../PhilLib/Aesthetics/Standing.lean#L24)

`def` · Only a person with standing can extend the historical chain.

```lean
PhilLib.Art.screened {W P M : Type} (a : PhilLib.Art.Archive W P M)
  (s : PhilLib.Art.Provenance a) : PhilLib.Art.Archive W P M
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Art.screened {W P M : Type} (a : PhilLib.Art.Archive W P M) (s : @PhilLib.Art.Provenance W P M a) :
  PhilLib.Art.Archive W P M
```

</details>

### [`PhilLib.Art.loan`](../PhilLib/Aesthetics/Standing.lean#L50)

`def` · A first work and an object that a stranger intends to exhibit in the same way.

```lean
PhilLib.Art.loan : PhilLib.Art.Archive Bool Unit Unit
```

### [`PhilLib.Art.visitor`](../PhilLib/Aesthetics/Standing.lean#L55)

`def` · The stranger has no proprietary right over the second object.

```lean
PhilLib.Art.visitor : PhilLib.Art.Provenance PhilLib.Art.loan
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Art.visitor : @PhilLib.Art.Provenance Bool Unit Unit PhilLib.Art.loan
```

</details>

### [`PhilLib.Taste.Among`](../PhilLib/Aesthetics/Standing.lean#L77)

`def` · Consensus of an independently specified set of critics.

```lean
PhilLib.Taste.Among {J V : Type} (qualified : J → Prop) (v : J → V) : Prop
```

## PhilLib.Decision.Ambiguity

[Source](../PhilLib/Decision/Ambiguity.lean) · [Guide](Choice.md) · [PhilLib.Decision.Ambiguity](Audit.md#phillibdecisionambiguity) · 18 entries

Common-consequence cancellation and the lower expectation of a set of distributions.

[10 theorems in this module](Theorems.md#phillibdecisionambiguity)

### [`PhilLib.Decision.Ranking`](../PhilLib/Decision/Ambiguity.lean#L17)

`abbrev` · A strict ranking on state-contingent utility acts.

```lean
PhilLib.Decision.Ranking (W : Type) : Type
```

### [`PhilLib.Decision.precise`](../PhilLib/Decision/Ambiguity.lean#L20)

`def` · Maximize expected utility under one given draw.

```lean
PhilLib.Decision.precise {W : Type} (p : PhilLib.Decision.Lottery W) :
  PhilLib.Decision.Ranking W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Decision.precise {W : Type} (p : PhilLib.Decision.Lottery W) : PhilLib.Decision.Ranking W
```

</details>

### [`PhilLib.Decision.Ambiguity`](../PhilLib/Decision/Ambiguity.lean#L23)

`structure` · A nonempty collection of distributions with a common denominator.

```lean
PhilLib.Decision.Ambiguity (W : Type) : Type
```

### [`PhilLib.Decision.Guarantees`](../PhilLib/Decision/Ambiguity.lean#L29)

`def` · A lower bound on the expected utility numerator under every allowed distribution.

```lean
PhilLib.Decision.Guarantees {W : Type} (m : PhilLib.Decision.Ambiguity W) (f : W → Nat)
  (k : Nat) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Decision.Guarantees {W : Type} (m : PhilLib.Decision.Ambiguity W) (f : W → Nat) (k : Nat) : Prop
```

</details>

### [`PhilLib.Decision.maxmin`](../PhilLib/Decision/Ambiguity.lean#L33)

`def` · Strictly greater lower expectation, witnessed by a threshold.

```lean
PhilLib.Decision.maxmin {W : Type} (m : PhilLib.Decision.Ambiguity W) :
  PhilLib.Decision.Ranking W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Decision.maxmin {W : Type} (m : PhilLib.Decision.Ambiguity W) : PhilLib.Decision.Ranking W
```

</details>

### [`PhilLib.Decision.known`](../PhilLib/Decision/Ambiguity.lean#L37)

`def` · Unambiguous risk represented as a singleton set of priors.

```lean
PhilLib.Decision.known {W : Type} (p : PhilLib.Decision.Lottery W) :
  PhilLib.Decision.Ambiguity W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Decision.known {W : Type} (p : PhilLib.Decision.Lottery W) : PhilLib.Decision.Ambiguity W
```

</details>

### [`PhilLib.Decision.paste`](../PhilLib/Decision/Ambiguity.lean#L54)

`def` · Paste one common consequence outside the event being compared.

```lean
PhilLib.Decision.paste {W : Type} (e : W → Bool) (f c : W → Nat) (w : W) : Nat
```

### [`PhilLib.Decision.SureThing`](../PhilLib/Decision/Ambiguity.lean#L57)

`def` · Sure-thing cancellation in a strict preference.

```lean
PhilLib.Decision.SureThing {W : Type} (r : PhilLib.Decision.Ranking W) : Prop
```

### [`PhilLib.Decision.Urn.Color`](../PhilLib/Decision/Ambiguity.lean#L83)

`inductive` · Three payoff-relevant colors.

```lean
PhilLib.Decision.Urn.Color : Type
```

### [`PhilLib.Decision.Urn.endpoint`](../PhilLib/Decision/Ambiguity.lean#L90)

`def` · The two extremal distributions put the unspecified mass on one color each.

```lean
PhilLib.Decision.Urn.endpoint (x : PhilLib.Decision.Urn.Color) :
  PhilLib.Decision.Lottery PhilLib.Decision.Urn.Color
```

### [`PhilLib.Decision.Urn.uncertain`](../PhilLib/Decision/Ambiguity.lean#L93)

`def` · One third is red. The remaining two thirds can be black or yellow.

```lean
PhilLib.Decision.Urn.uncertain : PhilLib.Decision.Ambiguity PhilLib.Decision.Urn.Color
```

### [`PhilLib.Decision.Urn.bet`](../PhilLib/Decision/Ambiguity.lean#L100)

`def` · A unit prize exactly on the selected color.

```lean
PhilLib.Decision.Urn.bet (x y : PhilLib.Decision.Urn.Color) : Nat
```

### [`PhilLib.Decision.Urn.ticket`](../PhilLib/Decision/Ambiguity.lean#L103)

`def` · Both bets receive the same payoff k on yellow.

```lean
PhilLib.Decision.Urn.ticket (x : PhilLib.Decision.Urn.Color) (k : Nat)
  (w : PhilLib.Decision.Urn.Color) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Decision.Urn.ticket (x : PhilLib.Decision.Urn.Color) (k : Nat) (w : PhilLib.Decision.Urn.Color) : Nat
```

</details>

### [`PhilLib.Decision.Urn.Ellsberg`](../PhilLib/Decision/Ambiguity.lean#L106)

`def` · Prefer red alone to black alone and black-or-yellow to red-or-yellow.

```lean
PhilLib.Decision.Urn.Ellsberg (r : PhilLib.Decision.Ranking PhilLib.Decision.Urn.Color) : Prop
```

### [`PhilLib.Decision.Urn.Asymmetric`](../PhilLib/Decision/Ambiguity.lean#L131)

`def` · Rankings used as strict preferences must be asymmetric.

```lean
PhilLib.Decision.Urn.Asymmetric (r : PhilLib.Decision.Ranking PhilLib.Decision.Urn.Color) : Prop
```

### [`PhilLib.Decision.Urn.Counts`](../PhilLib/Decision/Ambiguity.lean#L164)

`structure` · A family of possible counts of black balls, with at least one feasible count.
Only counts from zero to sixty can occur in the urn.

```lean
PhilLib.Decision.Urn.Counts : Type
```

### [`PhilLib.Decision.Urn.bag`](../PhilLib/Decision/Ambiguity.lean#L169)

`def` · A full-size draw list for a given composition, with thirty known red balls.

```lean
PhilLib.Decision.Urn.bag (b y : Nat) : PhilLib.Decision.Lottery PhilLib.Decision.Urn.Color
```

### [`PhilLib.Decision.Urn.family`](../PhilLib/Decision/Ambiguity.lean#L173)

`def` · Every admitted composition has the same ninety-ticket denominator.

```lean
PhilLib.Decision.Urn.family (s : PhilLib.Decision.Urn.Counts) :
  PhilLib.Decision.Ambiguity PhilLib.Decision.Urn.Color
```

## PhilLib.Decision.ConditionalChoice

[Source](../PhilLib/Decision/ConditionalChoice.lean) · [Guide](KnowledgeReview.md) · [PhilLib.Decision.ConditionalChoice](Audit.md#phillibdecisionconditionalchoice) · 13 entries

Compare act-conditional expected payoffs and intervention rankings with unequal act frequencies and alternative response mechanisms.

[9 theorems in this module](Theorems.md#phillibdecisionconditionalchoice)

### [`PhilLib.ConditionalChoice.Data`](../PhilLib/Decision/ConditionalChoice.lean#L15)

`structure` · Counts by naturally chosen act, each with positive mass.

```lean
PhilLib.ConditionalChoice.Data : Type
```

### [`PhilLib.ConditionalChoice.observed`](../PhilLib/Decision/ConditionalChoice.lean#L21)

`def` · Numerator of the evidential conditional mean.

```lean
PhilLib.ConditionalChoice.observed (d : PhilLib.ConditionalChoice.Data)
  (x : PhilLib.Newcomb.Act) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ConditionalChoice.observed (d : PhilLib.ConditionalChoice.Data) (x : PhilLib.Newcomb.Act) : Nat
```

</details>

### [`PhilLib.ConditionalChoice.Conditional`](../PhilLib/Decision/ConditionalChoice.lean#L24)

`def` · Compare conditional means by cross multiplication.

```lean
PhilLib.ConditionalChoice.Conditional (d : PhilLib.ConditionalChoice.Data)
  (x y : PhilLib.Newcomb.Act) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ConditionalChoice.Conditional (d : PhilLib.ConditionalChoice.Data) (x y : PhilLib.Newcomb.Act) : Prop
```

</details>

### [`PhilLib.ConditionalChoice.repeatRow`](../PhilLib/Decision/ConditionalChoice.lean#L28)

`def` · Replicate each case in one row the same number of times.

```lean
PhilLib.ConditionalChoice.repeatRow (k : Nat) (r : PhilLib.Newcomb.Row) : PhilLib.Newcomb.Row
```

### [`PhilLib.ConditionalChoice.balanced`](../PhilLib/Decision/ConditionalChoice.lean#L41)

`def` · Replicate each row by the size of the opposite row. This preserves
conditional probabilities but can change the prior on acts.

```lean
PhilLib.ConditionalChoice.balanced (d : PhilLib.ConditionalChoice.Data) :
  PhilLib.Newcomb.Problem
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ConditionalChoice.balanced (d : PhilLib.ConditionalChoice.Data) : PhilLib.Newcomb.Problem
```

</details>

### [`PhilLib.ConditionalChoice.Mechanism`](../PhilLib/Decision/ConditionalChoice.lean#L59)

`structure` · An arbitrary intervention specifies the box content after changing
the act while the background is held fixed. Natural observations are
reproduced exactly.

```lean
PhilLib.ConditionalChoice.Mechanism : Type
```

### [`PhilLib.ConditionalChoice.value`](../PhilLib/Decision/ConditionalChoice.lean#L64)

`def` · Response when the given act is imposed.

```lean
PhilLib.ConditionalChoice.value (s : PhilLib.Newcomb.Stakes)
  (m : PhilLib.ConditionalChoice.Mechanism) (a : PhilLib.Newcomb.Act) (b : Bool)
  (x : PhilLib.Newcomb.Act) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ConditionalChoice.value (s : PhilLib.Newcomb.Stakes) (m : PhilLib.ConditionalChoice.Mechanism)
  (a : PhilLib.Newcomb.Act) (b : Bool) (x : PhilLib.Newcomb.Act) : Nat
```

</details>

### [`PhilLib.ConditionalChoice.part`](../PhilLib/Decision/ConditionalChoice.lean#L73)

`def` · Row payoff after an intervention.

```lean
PhilLib.ConditionalChoice.part (d : PhilLib.ConditionalChoice.Data)
  (m : PhilLib.ConditionalChoice.Mechanism) (a x : PhilLib.Newcomb.Act) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ConditionalChoice.part (d : PhilLib.ConditionalChoice.Data) (m : PhilLib.ConditionalChoice.Mechanism)
  (a x : PhilLib.Newcomb.Act) : Nat
```

</details>

### [`PhilLib.ConditionalChoice.total`](../PhilLib/Decision/ConditionalChoice.lean#L78)

`def` · Average over the unchanged population of background cases.

```lean
PhilLib.ConditionalChoice.total (d : PhilLib.ConditionalChoice.Data)
  (m : PhilLib.ConditionalChoice.Mechanism) (x : PhilLib.Newcomb.Act) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ConditionalChoice.total (d : PhilLib.ConditionalChoice.Data) (m : PhilLib.ConditionalChoice.Mechanism)
  (x : PhilLib.Newcomb.Act) : Nat
```

</details>

### [`PhilLib.ConditionalChoice.Causal`](../PhilLib/Decision/ConditionalChoice.lean#L82)

`def` · Strict comparison under a specified mechanism.

```lean
PhilLib.ConditionalChoice.Causal (d : PhilLib.ConditionalChoice.Data)
  (m : PhilLib.ConditionalChoice.Mechanism) (x y : PhilLib.Newcomb.Act) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ConditionalChoice.Causal (d : PhilLib.ConditionalChoice.Data) (m : PhilLib.ConditionalChoice.Mechanism)
  (x y : PhilLib.Newcomb.Act) : Prop
```

</details>

### [`PhilLib.ConditionalChoice.sealed`](../PhilLib/Decision/ConditionalChoice.lean#L86)

`def` · The box is sealed and its earlier contents cannot change.

```lean
PhilLib.ConditionalChoice.sealed : PhilLib.ConditionalChoice.Mechanism
```

### [`PhilLib.ConditionalChoice.responsive`](../PhilLib/Decision/ConditionalChoice.lean#L90)

`def` · A later device responds to a departure from the natural act by
filling the box for one-boxing and emptying it for two-boxing.

```lean
PhilLib.ConditionalChoice.responsive : PhilLib.ConditionalChoice.Mechanism
```

### [`PhilLib.ConditionalChoice.unequal`](../PhilLib/Decision/ConditionalChoice.lean#L129)

`def` · The contents are equally likely to be full in both rows. The one-box
row has twice as many observations.

```lean
PhilLib.ConditionalChoice.unequal : PhilLib.ConditionalChoice.Data
```

## PhilLib.Decision.DaySignal

[Source](../PhilLib/Decision/DaySignal.lean) · [Guide](Alignment.md) · [PhilLib.Decision.DaySignal](Audit.md#phillibdecisiondaysignal) · 5 entries

Centered conditioning on noisy day reports and uncentered accounting for a schedule of purchased tickets.

[5 theorems in this module](Theorems.md#phillibdecisiondaysignal)

### [`PhilLib.SleepingBeauty.DaySignal`](../PhilLib/Decision/DaySignal.lean#L17)

`structure` · Relative likelihoods of receiving the same report on Monday and Tuesday.
Monday has positive likelihood. No reliability ordering is imposed.

```lean
PhilLib.SleepingBeauty.DaySignal : Type
```

### [`PhilLib.SleepingBeauty.received`](../PhilLib/Decision/DaySignal.lean#L24)

`def` · Update by multiplying each centered mass by the report's likelihood.
The discarded common denominator is the same at all three centers.

```lean
PhilLib.SleepingBeauty.received (s : PhilLib.SleepingBeauty.DaySignal)
  (w : PhilLib.SleepingBeauty.Weights) : PhilLib.SleepingBeauty.Weights
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SleepingBeauty.received (s : PhilLib.SleepingBeauty.DaySignal) (w : PhilLib.SleepingBeauty.Weights) :
  PhilLib.SleepingBeauty.Weights
```

</details>

### [`PhilLib.SleepingBeauty.Purchases`](../PhilLib/Decision/DaySignal.lean#L58)

`abbrev` · An offer schedule records accepted tickets at each center. It need not
be implementable by an agent unable to distinguish the centers.

```lean
PhilLib.SleepingBeauty.Purchases : Type
```

### [`PhilLib.SleepingBeauty.purchasesOn`](../PhilLib/Decision/DaySignal.lean#L61)

`def` · Sum purchases over the awakenings actually reached in a trial.

```lean
PhilLib.SleepingBeauty.purchasesOn (n : PhilLib.SleepingBeauty.Purchases) :
  PhilLib.SleepingBeauty.Toss → Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SleepingBeauty.purchasesOn (n : PhilLib.SleepingBeauty.Purchases) : PhilLib.SleepingBeauty.Toss → Nat
```

</details>

### [`PhilLib.SleepingBeauty.EvenTicket`](../PhilLib/Decision/DaySignal.lean#L67)

`def` · Sunday break-even for an additive ticket paying a fixed prize on Heads.
Multiply both expected totals by two to work in whole units.

```lean
PhilLib.SleepingBeauty.EvenTicket (n : PhilLib.SleepingBeauty.Purchases) (price prize : Nat) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SleepingBeauty.EvenTicket (n : PhilLib.SleepingBeauty.Purchases) (price prize : Nat) : Prop
```

</details>

## PhilLib.Decision.Lottery

[Source](../PhilLib/Decision/Lottery.lean) · [Guide](Choice.md) · [PhilLib.Decision.Lottery](Audit.md#phillibdecisionlottery) · 6 entries

Normalization, independence and affine changes of scale under objective risk.

[7 theorems in this module](Theorems.md#phillibdecisionlottery)

### [`PhilLib.Decision.Lottery`](../PhilLib/Decision/Lottery.lean#L16)

`structure` · A finite uniform draw on tickets, allowing repeated prizes.

```lean
PhilLib.Decision.Lottery (X : Type) : Type
```

### [`PhilLib.Decision.total`](../PhilLib/Decision/Lottery.lean#L21)

`def` · Unnormalized sum on a list of tickets.

```lean
PhilLib.Decision.total {X : Type} (u : X → Nat) (xs : List X) : Nat
```

### [`PhilLib.Decision.EU`](../PhilLib/Decision/Lottery.lean#L24)

`def` · Weak preference for the first lottery by its normalized expectation.

```lean
PhilLib.Decision.EU {X : Type} (u : X → Nat) (p q : PhilLib.Decision.Lottery X) : Prop
```

### [`PhilLib.Decision.sure`](../PhilLib/Decision/Lottery.lean#L28)

`def` · A one-ticket prospect.

```lean
PhilLib.Decision.sure {X : Type} (x : X) : PhilLib.Decision.Lottery X
```

### [`PhilLib.Decision.pool`](../PhilLib/Decision/Lottery.lean#L31)

`def` · Concatenation mixes in proportion to the original numbers of tickets.

```lean
PhilLib.Decision.pool {X : Type} (p q : PhilLib.Decision.Lottery X) : PhilLib.Decision.Lottery X
```

### [`PhilLib.Decision.Lottery.map`](../PhilLib/Decision/Lottery.lean#L35)

`def` · Map states to prizes while retaining ticket multiplicity.

```lean
PhilLib.Decision.Lottery.map {X Y : Type} (p : PhilLib.Decision.Lottery X) (f : X → Y) :
  PhilLib.Decision.Lottery Y
```

## PhilLib.Decision.Newcomb

[Source](../PhilLib/Decision/Newcomb.lean) · [Guide](Welfare.md) · [PhilLib.Decision.Newcomb](Audit.md#phillibdecisionnewcomb) · 17 entries

Two acts have equal positive mass in a finite payoff table. Evidential choice conditions on an act, while causal choice intervenes on it and keeps the opaque box fixed.

[22 theorems in this module](Theorems.md#phillibdecisionnewcomb)

### [`PhilLib.Newcomb.Act`](../PhilLib/Decision/Newcomb.lean#L19)

`inductive` · Take the opaque box alone or take both boxes.

```lean
PhilLib.Newcomb.Act : Type
```

### [`PhilLib.Newcomb.Stakes`](../PhilLib/Decision/Newcomb.lean#L26)

`structure` · Positive bonus and a strictly larger prize.

```lean
PhilLib.Newcomb.Stakes : Type
```

### [`PhilLib.Newcomb.Row`](../PhilLib/Decision/Newcomb.lean#L33)

`structure` · Counts for the two states of the opaque box conditional on an act.

```lean
PhilLib.Newcomb.Row : Type
```

### [`PhilLib.Newcomb.Row.mass`](../PhilLib/Decision/Newcomb.lean#L38)

`def` · The total count of observations in one row.

```lean
PhilLib.Newcomb.Row.mass (r : PhilLib.Newcomb.Row) : Nat
```

### [`PhilLib.Newcomb.Problem`](../PhilLib/Decision/Newcomb.lean#L41)

`structure` · A payoff schedule and two equally weighted nonempty rows of observations.

```lean
PhilLib.Newcomb.Problem : Type
```

### [`PhilLib.Newcomb.mechanism`](../PhilLib/Decision/Newcomb.lean#L50)

`def` · The background records the naturally chosen act and the preexisting contents.
Intervention changes the act without changing those contents.

```lean
PhilLib.Newcomb.mechanism (s : PhilLib.Newcomb.Stakes) :
  PhilLib.Science.Model (PhilLib.Newcomb.Act × Bool) PhilLib.Newcomb.Act Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Newcomb.mechanism (s : PhilLib.Newcomb.Stakes) :
  PhilLib.Science.Model (Prod PhilLib.Newcomb.Act Bool) PhilLib.Newcomb.Act Nat
```

</details>

### [`PhilLib.Newcomb.evaluate`](../PhilLib/Decision/Newcomb.lean#L61)

`def` · Weighted payoff in a fixed row of the background table.

```lean
PhilLib.Newcomb.evaluate (s : PhilLib.Newcomb.Stakes) (r : PhilLib.Newcomb.Row)
  (natural chosen : PhilLib.Newcomb.Act) : Nat
```

### [`PhilLib.Newcomb.causalValue`](../PhilLib/Decision/Newcomb.lean#L66)

`def` · Sum payoffs over both rows after fixing the act, omitting a common denominator.

```lean
PhilLib.Newcomb.causalValue (p : PhilLib.Newcomb.Problem) (a : PhilLib.Newcomb.Act) : Nat
```

### [`PhilLib.Newcomb.evidentialValue`](../PhilLib/Decision/Newcomb.lean#L70)

`def` · Evaluate each act on its own row, omitting the equal row mass.

```lean
PhilLib.Newcomb.evidentialValue (p : PhilLib.Newcomb.Problem) : PhilLib.Newcomb.Act → Nat
```

### [`PhilLib.Newcomb.CDT`](../PhilLib/Decision/Newcomb.lean#L75)

`def` · Strict preference by causal expected payoff.

```lean
PhilLib.Newcomb.CDT (p : PhilLib.Newcomb.Problem) (a b : PhilLib.Newcomb.Act) : Prop
```

### [`PhilLib.Newcomb.EDT`](../PhilLib/Decision/Newcomb.lean#L77)

`def` · Strict preference by evidential expected payoff.

```lean
PhilLib.Newcomb.EDT (p : PhilLib.Newcomb.Problem) (a b : PhilLib.Newcomb.Act) : Prop
```

### [`PhilLib.Newcomb.AboveThreshold`](../PhilLib/Decision/Newcomb.lean#L94)

`def` · The evidential gain in expected opaque-box contents exceeds the guaranteed bonus.

```lean
PhilLib.Newcomb.AboveThreshold (p : PhilLib.Newcomb.Problem) : Prop
```

### [`PhilLib.Newcomb.BelowThreshold`](../PhilLib/Decision/Newcomb.lean#L99)

`def` · The expected information advantage of one-boxing is smaller than the bonus.

```lean
PhilLib.Newcomb.BelowThreshold (p : PhilLib.Newcomb.Problem) : Prop
```

### [`PhilLib.Newcomb.symmetric`](../PhilLib/Decision/Newcomb.lean#L159)

`def` · A predictor with the same correctness rate conditional on each act.

```lean
PhilLib.Newcomb.symmetric (s : PhilLib.Newcomb.Stakes) (hits misses : Nat)
  (h : 0 < hits + misses) : PhilLib.Newcomb.Problem
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Newcomb.symmetric (s : PhilLib.Newcomb.Stakes) (hits misses : Nat)
  (h :
    @LT.lt Nat instLTNat (@OfNat.ofNat Nat (nat_lit 0) (instOfNatNat (nat_lit 0)))
      (@HAdd.hAdd Nat Nat Nat (@instHAdd Nat instAddNat) hits misses)) :
  PhilLib.Newcomb.Problem
```

</details>

### [`PhilLib.Newcomb.standard`](../PhilLib/Decision/Newcomb.lean#L191)

`def` · The usual thousand-unit bonus and million-unit prize.

```lean
PhilLib.Newcomb.standard : PhilLib.Newcomb.Stakes
```

### [`PhilLib.Newcomb.payout`](../PhilLib/Decision/Newcomb.lean#L239)

`def` · Predicting one box puts the prize in the opaque box. Taking both
adds the visible bonus regardless of the forecast.

```lean
PhilLib.Newcomb.payout (s : PhilLib.Newcomb.Stakes) (forecast act : PhilLib.Newcomb.Act) : Nat
```

### [`PhilLib.Newcomb.forecastAt`](../PhilLib/Decision/Newcomb.lean#L266)

`def` · Given a binary act, knowing whether the prediction was right recovers
which act was forecast.

```lean
PhilLib.Newcomb.forecastAt (correct : Bool) (act : PhilLib.Newcomb.Act) : PhilLib.Newcomb.Act
```

## PhilLib.Decision.SleepingBeauty

[Source](../PhilLib/Decision/SleepingBeauty.lean) · [Guide](CaseFidelity.md) · [PhilLib.Decision.SleepingBeauty](Audit.md#phillibdecisionsleepingbeauty) · 16 entries

Waking and Monday credences on three centered possibilities under two rival policies for a fair toss.

[10 theorems in this module](Theorems.md#phillibdecisionsleepingbeauty)

### [`PhilLib.SleepingBeauty.Toss`](../PhilLib/Decision/SleepingBeauty.lean#L22)

`inductive` · An uncentered trial records the result of the fair toss.

```lean
PhilLib.SleepingBeauty.Toss : Type
```

### [`PhilLib.SleepingBeauty.Center`](../PhilLib/Decision/SleepingBeauty.lean#L27)

`inductive` · The three brief awakenings compatible with Beauty's initial evidence.

```lean
PhilLib.SleepingBeauty.Center : Type
```

### [`PhilLib.SleepingBeauty.trial`](../PhilLib/Decision/SleepingBeauty.lean#L32)

`def` · Forget the day. Both Tails centers belong to the same toss outcome.

```lean
PhilLib.SleepingBeauty.trial : PhilLib.SleepingBeauty.Center → PhilLib.SleepingBeauty.Toss
```

### [`PhilLib.SleepingBeauty.monday`](../PhilLib/Decision/SleepingBeauty.lean#L37)

`def` · Revealing Monday removes exactly the Tails-Tuesday possibility.

```lean
PhilLib.SleepingBeauty.monday : PhilLib.Credence.Event PhilLib.SleepingBeauty.Center
```

### [`PhilLib.SleepingBeauty.sunday`](../PhilLib/Decision/SleepingBeauty.lean#L40)

`def` · Sunday's book gives one unit to each toss outcome.

```lean
PhilLib.SleepingBeauty.sunday : PhilLib.Credence.Book PhilLib.SleepingBeauty.Toss
```

### [`PhilLib.SleepingBeauty.Weights`](../PhilLib/Decision/SleepingBeauty.lean#L45)

`structure` · The waking distribution may give different weights to the three centers.

```lean
PhilLib.SleepingBeauty.Weights : Type
```

### [`PhilLib.SleepingBeauty.Weights.atCenter`](../PhilLib/Decision/SleepingBeauty.lean#L52)

`def` · Read a weight at the specified awakening.

```lean
PhilLib.SleepingBeauty.Weights.atCenter (w : PhilLib.SleepingBeauty.Weights) :
  PhilLib.SleepingBeauty.Center → Nat
```

### [`PhilLib.SleepingBeauty.centers`](../PhilLib/Decision/SleepingBeauty.lean#L58)

`def` · The centered possibilities constitute a complete finite event space.

```lean
PhilLib.SleepingBeauty.centers : PhilLib.Credence.Space PhilLib.SleepingBeauty.Center
```

### [`PhilLib.SleepingBeauty.Weights.book`](../PhilLib/Decision/SleepingBeauty.lean#L62)

`def` · Divide each event's mass by the sum over all three awakenings.

```lean
PhilLib.SleepingBeauty.Weights.book (w : PhilLib.SleepingBeauty.Weights) :
  PhilLib.Credence.Book PhilLib.SleepingBeauty.Center
```

### [`PhilLib.SleepingBeauty.Weights.learnMonday`](../PhilLib/Decision/SleepingBeauty.lean#L73)

`def` · Knowing the day retains the two Monday weights before renormalization.

```lean
PhilLib.SleepingBeauty.Weights.learnMonday (w : PhilLib.SleepingBeauty.Weights) :
  PhilLib.SleepingBeauty.Weights
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SleepingBeauty.Weights.learnMonday (w : PhilLib.SleepingBeauty.Weights) : PhilLib.SleepingBeauty.Weights
```

</details>

### [`PhilLib.SleepingBeauty.rate`](../PhilLib/Decision/SleepingBeauty.lean#L84)

`def` · A coherent book gives an exact rate for an event.

```lean
PhilLib.SleepingBeauty.rate {W : Type} (b : PhilLib.Credence.Book W)
  (h : PhilLib.Credence.Coherent b) (e : PhilLib.Credence.Event W) : PhilLib.Agreement.Rate
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SleepingBeauty.rate {W : Type} (b : PhilLib.Credence.Book W) (h : @PhilLib.Credence.Coherent W b)
  (e : PhilLib.Credence.Event W) : PhilLib.Agreement.Rate
```

</details>

### [`PhilLib.SleepingBeauty.priorHeads`](../PhilLib/Decision/SleepingBeauty.lean#L89)

`def` · The pre-sleep probability of Heads, computed on tosses.

```lean
PhilLib.SleepingBeauty.priorHeads : PhilLib.Agreement.Rate
```

### [`PhilLib.SleepingBeauty.wakingHeads`](../PhilLib/Decision/SleepingBeauty.lean#L93)

`def` · The waking probability of Heads, computed by projecting centers onto tosses.

```lean
PhilLib.SleepingBeauty.wakingHeads (w : PhilLib.SleepingBeauty.Weights) : PhilLib.Agreement.Rate
```

### [`PhilLib.SleepingBeauty.TailsSymmetry`](../PhilLib/Decision/SleepingBeauty.lean#L118)

`def` · Indifference between the two centers within a Tails trial, common to both readings.

```lean
PhilLib.SleepingBeauty.TailsSymmetry (w : PhilLib.SleepingBeauty.Weights) : Prop
```

### [`PhilLib.SleepingBeauty.FairOnMonday`](../PhilLib/Decision/SleepingBeauty.lean#L121)

`def` · Elga's Monday premise gives the fair toss probability once Monday is known.

```lean
PhilLib.SleepingBeauty.FairOnMonday (w : PhilLib.SleepingBeauty.Weights) : Prop
```

### [`PhilLib.SleepingBeauty.PreservesPrior`](../PhilLib/Decision/SleepingBeauty.lean#L125)

`def` · The numerical consequence of Lewis's irrelevance premise preserves the
Sunday toss probability on awakening, before the day is announced.

```lean
PhilLib.SleepingBeauty.PreservesPrior (w : PhilLib.SleepingBeauty.Weights) : Prop
```

## PhilLib.Decision.Subjective

[Source](../PhilLib/Decision/Subjective.lean) · [Guide](Choice.md) · [PhilLib.Decision.Subjective](Audit.md#phillibdecisionsubjective) · 7 entries

Finite additive act scores, normalized utility and recovery of state weights.

[6 theorems in this module](Theorems.md#phillibdecisionsubjective)

### [`PhilLib.Decision.Scores`](../PhilLib/Decision/Subjective.lean#L19)

`structure` · Observed contributions to an additive act score. The benchmark is
valuable in aggregate but can have zero weight in particular states.

```lean
PhilLib.Decision.Scores {W X : Type} (Ω : PhilLib.Credence.Space W) (zero unit : X) : Type
```

### [`PhilLib.Decision.Scale`](../PhilLib/Decision/Subjective.lean#L27)

`structure` · A chosen cardinal utility scale with a zero and positive benchmark.

```lean
PhilLib.Decision.Scale {X : Type} (zero unit : X) : Type
```

### [`PhilLib.Decision.Scores.weight`](../PhilLib/Decision/Subjective.lean#L33)

`def` · Contribution of the benchmark in each state, in the original score units.

```lean
PhilLib.Decision.Scores.weight {W X : Type} {Ω : PhilLib.Credence.Space W} {zero unit : X}
  (m : PhilLib.Decision.Scores Ω zero unit) (w : W) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Decision.Scores.weight {W X : Type} {Ω : PhilLib.Credence.Space W} {zero unit : X}
  (m : @PhilLib.Decision.Scores W X Ω zero unit) (w : W) : Nat
```

</details>

### [`PhilLib.Decision.Scores.score`](../PhilLib/Decision/Subjective.lean#L36)

`def` · Score from a possibly state-dependent table.

```lean
PhilLib.Decision.Scores.score {W X : Type} {Ω : PhilLib.Credence.Space W} {zero unit : X}
  (m : PhilLib.Decision.Scores Ω zero unit) (f : W → X) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Decision.Scores.score {W X : Type} {Ω : PhilLib.Credence.Space W} {zero unit : X}
  (m : @PhilLib.Decision.Scores W X Ω zero unit) (f : W → X) : Nat
```

</details>

### [`PhilLib.Decision.weighted`](../PhilLib/Decision/Subjective.lean#L41)

`def` · Expected utility numerator with state weights b. Its denominator is
the sum of those weights, common to all acts in a given comparison.

```lean
PhilLib.Decision.weighted {W X : Type} (Ω : PhilLib.Credence.Space W) (u : X → Nat)
  (b : W → Nat) (f : W → X) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Decision.weighted {W X : Type} (Ω : PhilLib.Credence.Space W) (u : X → Nat) (b : W → Nat) (f : W → X) :
  Nat
```

</details>

### [`PhilLib.Decision.Aligned`](../PhilLib/Decision/Subjective.lean#L45)

`def` · All rows use the same tradeoffs, allowing zero rows.

```lean
PhilLib.Decision.Aligned {W X : Type} {Ω : PhilLib.Credence.Space W} {zero unit : X}
  (u : PhilLib.Decision.Scale zero unit) (m : PhilLib.Decision.Scores Ω zero unit) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Decision.Aligned {W X : Type} {Ω : PhilLib.Credence.Space W} {zero unit : X}
  (u : @PhilLib.Decision.Scale X zero unit) (m : @PhilLib.Decision.Scores W X Ω zero unit) : Prop
```

</details>

### [`PhilLib.Decision.Represents`](../PhilLib/Decision/Subjective.lean#L49)

`def` · Representation of the whole cardinal score with the scale pinned at the benchmark.

```lean
PhilLib.Decision.Represents {W X : Type} {Ω : PhilLib.Credence.Space W} {zero unit : X}
  (u : PhilLib.Decision.Scale zero unit) (m : PhilLib.Decision.Scores Ω zero unit)
  (b : W → Nat) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Decision.Represents {W X : Type} {Ω : PhilLib.Credence.Space W} {zero unit : X}
  (u : @PhilLib.Decision.Scale X zero unit) (m : @PhilLib.Decision.Scores W X Ω zero unit) (b : W → Nat) : Prop
```

</details>

## PhilLib.Epistemology.Agreement

[Source](../PhilLib/Epistemology/Agreement.lean) · [Guide](Agreement.md) · [PhilLib.Epistemology.Agreement](Audit.md#phillibepistemologyagreement) · 29 entries

Two agents condition a shared, strictly positive integer weighting of finitely many states on their respective partition cells. A closed event witnesses common knowledge of both exact posterior reports.

[11 theorems in this module](Theorems.md#phillibepistemologyagreement)

### [`PhilLib.Agreement.Prior`](../PhilLib/Epistemology/Agreement.lean#L19)

`structure` · Natural-number masses encode a finite rational prior up to normalization.

```lean
PhilLib.Agreement.Prior (W : Type) : Type
```

### [`PhilLib.Agreement.Partition`](../PhilLib/Epistemology/Agreement.lean#L27)

`structure` · A testable information partition, with knowledge interpreted on its S5 frame.

```lean
PhilLib.Agreement.Partition (W : Type) : Type
```

### [`PhilLib.Agreement.observe`](../PhilLib/Epistemology/Agreement.lean#L32)

`def` · Two worlds are epistemic alternatives exactly when the observations agree.

```lean
PhilLib.Agreement.observe {W S : Type} [DecidableEq S] (signal : W → S) :
  PhilLib.Agreement.Partition W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Agreement.observe {W S : Type} [DecidableEq S] (signal : W → S) : PhilLib.Agreement.Partition W
```

</details>

### [`PhilLib.Agreement.Rate`](../PhilLib/Epistemology/Agreement.lean#L42)

`structure` · An exact probability, with no requirement that the fraction be reduced.

```lean
PhilLib.Agreement.Rate : Type
```

### [`PhilLib.Agreement.Same`](../PhilLib/Epistemology/Agreement.lean#L49)

`def` · Equality of reports by cross multiplication, allowing unreduced fractions.

```lean
PhilLib.Agreement.Same (a b : PhilLib.Agreement.Rate) : Prop
```

### [`PhilLib.Agreement.mass`](../PhilLib/Epistemology/Agreement.lean#L52)

`def` · Sum the given weights on the states passing the test.

```lean
PhilLib.Agreement.mass {W : Type} (f : W → Nat) (C : W → Bool) : List W → Nat
```

### [`PhilLib.Agreement.Balanced`](../PhilLib/Epistemology/Agreement.lean#L89)

`def` · The conditional probability equation, homogeneous even for an empty remainder.

```lean
PhilLib.Agreement.Balanced {W : Type} (μ : PhilLib.Agreement.Prior W) (E : W → Bool)
  (q : PhilLib.Agreement.Rate) (C : W → Bool) : Prop
```

### [`PhilLib.Agreement.Posterior`](../PhilLib/Epistemology/Agreement.lean#L94)

`def` · The agent reports q after conditioning on the actual information cell.

```lean
PhilLib.Agreement.Posterior {W : Type} (μ : PhilLib.Agreement.Prior W)
  (A : PhilLib.Agreement.Partition W) (E : W → Bool) (q : PhilLib.Agreement.Rate) :
  PhilLib.Intension W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Agreement.Posterior {W : Type} (μ : PhilLib.Agreement.Prior W) (A : PhilLib.Agreement.Partition W)
  (E : W → Bool) (q : PhilLib.Agreement.Rate) : PhilLib.Intension W
```

</details>

### [`PhilLib.Agreement.Closed`](../PhilLib/Epistemology/Agreement.lean#L98)

`def` · A union of whole information cells.

```lean
PhilLib.Agreement.Closed {W : Type} (A : PhilLib.Agreement.Partition W) (C : W → Bool) : Prop
```

### [`PhilLib.Agreement.Mutual`](../PhilLib/Epistemology/Agreement.lean#L153)

`def` · Both agents know the proposition at the current state.

```lean
PhilLib.Agreement.Mutual {W : Type} (A B : PhilLib.Agreement.Partition W)
  (p : PhilLib.Intension W) : PhilLib.Intension W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Agreement.Mutual {W : Type} (A B : PhilLib.Agreement.Partition W) (p : PhilLib.Intension W) :
  PhilLib.Intension W
```

</details>

### [`PhilLib.Agreement.Common`](../PhilLib/Epistemology/Agreement.lean#L158)

`def` · A common-knowledge witness contains the actual state, is closed under either
agent's alternatives and entails the proposition throughout.

```lean
PhilLib.Agreement.Common {W : Type} (A B : PhilLib.Agreement.Partition W)
  (p : PhilLib.Intension W) : PhilLib.Intension W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Agreement.Common {W : Type} (A B : PhilLib.Agreement.Partition W) (p : PhilLib.Intension W) :
  PhilLib.Intension W
```

</details>

### [`PhilLib.Agreement.level`](../PhilLib/Epistemology/Agreement.lean#L162)

`def` · Iterating mutual knowledge zero times gives the original proposition.

```lean
PhilLib.Agreement.level {W : Type} (A B : PhilLib.Agreement.Partition W)
  (p : PhilLib.Intension W) : Nat → PhilLib.Intension W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Agreement.level {W : Type} (A B : PhilLib.Agreement.Partition W) (p : PhilLib.Intension W) :
  Nat → PhilLib.Intension W
```

</details>

### [`PhilLib.Agreement.Example.State`](../PhilLib/Epistemology/Agreement.lean#L201)

`inductive` · The two middle states share both signals but differ on the target event.

```lean
PhilLib.Agreement.Example.State : Type
```

### [`PhilLib.Agreement.Example.prior`](../PhilLib/Epistemology/Agreement.lean#L208)

`def` · Six states with double weight on the two endpoints.

```lean
PhilLib.Agreement.Example.prior : PhilLib.Agreement.Prior PhilLib.Agreement.Example.State
```

### [`PhilLib.Agreement.Example.alice`](../PhilLib/Epistemology/Agreement.lean#L218)

`def` · Alice groups middle, twin and east in one information cell.

```lean
PhilLib.Agreement.Example.alice : PhilLib.Agreement.Partition PhilLib.Agreement.Example.State
```

### [`PhilLib.Agreement.Example.bob`](../PhilLib/Epistemology/Agreement.lean#L225)

`def` · Bob groups west, middle and twin in one information cell.

```lean
PhilLib.Agreement.Example.bob : PhilLib.Agreement.Partition PhilLib.Agreement.Example.State
```

### [`PhilLib.Agreement.Example.target`](../PhilLib/Epistemology/Agreement.lean#L232)

`def` · The event consisting of the left, middle and east states.

```lean
PhilLib.Agreement.Example.target : PhilLib.Agreement.Example.State → Bool
```

### [`PhilLib.Agreement.Example.high`](../PhilLib/Epistemology/Agreement.lean#L237)

`def` · The higher posterior report of two thirds.

```lean
PhilLib.Agreement.Example.high : PhilLib.Agreement.Rate
```

### [`PhilLib.Agreement.Example.low`](../PhilLib/Epistemology/Agreement.lean#L239)

`def` · The lower posterior report of one third.

```lean
PhilLib.Agreement.Example.low : PhilLib.Agreement.Rate
```

### [`PhilLib.Agreement.Example.reports`](../PhilLib/Epistemology/Agreement.lean#L242)

`def` · Alice reports the higher rate and Bob the lower rate for the same event.

```lean
PhilLib.Agreement.Example.reports : PhilLib.Intension PhilLib.Agreement.Example.State
```

### [`PhilLib.Agreement.Example.biased`](../PhilLib/Epistemology/Agreement.lean#L270)

`def` · The favored state has twice the mass of its alternative.

```lean
PhilLib.Agreement.Example.biased (favor : Bool) : PhilLib.Agreement.Prior Bool
```

### [`PhilLib.Agreement.Example.uninformative`](../PhilLib/Epistemology/Agreement.lean#L278)

`def` · A constant signal that leaves both states possible.

```lean
PhilLib.Agreement.Example.uninformative : PhilLib.Agreement.Partition Bool
```

### [`PhilLib.Agreement.Original.World`](../PhilLib/Epistemology/Agreement.lean#L297)

`inductive` · Aumann (1976, p. 1237) uses four equally likely states.

```lean
PhilLib.Agreement.Original.World : Type
```

### [`PhilLib.Agreement.Original.uniform`](../PhilLib/Epistemology/Agreement.lean#L304)

`def` · The uniform prior on the four states in the printed example.

```lean
PhilLib.Agreement.Original.uniform : PhilLib.Agreement.Prior PhilLib.Agreement.Original.World
```

### [`PhilLib.Agreement.Original.first`](../PhilLib/Epistemology/Agreement.lean#L309)

`def` · Agent one distinguishes the first pair from the second pair.

```lean
PhilLib.Agreement.Original.first : PhilLib.Agreement.Partition PhilLib.Agreement.Original.World
```

### [`PhilLib.Agreement.Original.second`](../PhilLib/Epistemology/Agreement.lean#L312)

`def` · Agent two distinguishes the last state from the other three.

```lean
PhilLib.Agreement.Original.second : PhilLib.Agreement.Partition PhilLib.Agreement.Original.World
```

### [`PhilLib.Agreement.Original.event`](../PhilLib/Epistemology/Agreement.lean#L315)

`def` · The event contains just the first and last states.

```lean
PhilLib.Agreement.Original.event (w : PhilLib.Agreement.Original.World) : Bool
```

### [`PhilLib.Agreement.Original.half`](../PhilLib/Epistemology/Agreement.lean#L318)

`def` · One half is the first agent's posterior in either cell.

```lean
PhilLib.Agreement.Original.half : PhilLib.Agreement.Rate
```

### [`PhilLib.Agreement.Original.reports`](../PhilLib/Epistemology/Agreement.lean#L321)

`def` · The two report values jointly at issue at alpha.

```lean
PhilLib.Agreement.Original.reports : PhilLib.Intension PhilLib.Agreement.Original.World
```

## PhilLib.Epistemology.Armchair

[Source](../PhilLib/Epistemology/Armchair.lean) · [Guide](EpistemologyP2.md) · [PhilLib.Epistemology.Armchair](Audit.md#phillibepistemologyarmchair) · 14 entries

A thought attribution and an environmental condition are both actual. The available propositions are factive. Closure and the availability of the conditional can be removed independently.

[7 theorems in this module](Theorems.md#phillibepistemologyarmchair)

### [`PhilLib.Armchair.Case`](../PhilLib/Epistemology/Armchair.lean#L22)

`structure` · One actual case, a thought attribution, an environmental condition and
the propositions available to the subject from the armchair.

```lean
PhilLib.Armchair.Case (W : Type) : Type
```

### [`PhilLib.Armchair.Background`](../PhilLib/Epistemology/Armchair.lean#L29)

`def` · Both claims are actually true and all available propositions are true.

```lean
PhilLib.Armchair.Background {W : Type} (m : PhilLib.Armchair.Case W) : Prop
```

### [`PhilLib.Armchair.Self`](../PhilLib/Epistemology/Armchair.lean#L33)

`def` · The specific thought attribution is available.

```lean
PhilLib.Armchair.Self {W : Type} (m : PhilLib.Armchair.Case W) : Prop
```

### [`PhilLib.Armchair.Link`](../PhilLib/Epistemology/Armchair.lean#L36)

`def` · The conditional linking this thought to the environment is available.

```lean
PhilLib.Armchair.Link {W : Type} (m : PhilLib.Armchair.Case W) : Prop
```

### [`PhilLib.Armchair.Empirical`](../PhilLib/Epistemology/Armchair.lean#L39)

`def` · Establishing the environmental condition requires going beyond the armchair.

```lean
PhilLib.Armchair.Empirical {W : Type} (m : PhilLib.Armchair.Case W) : Prop
```

### [`PhilLib.Armchair.Deduction`](../PhilLib/Epistemology/Armchair.lean#L42)

`def` · The available propositions are closed under modus ponens.

```lean
PhilLib.Armchair.Deduction {W : Type} (m : PhilLib.Armchair.Case W) : Prop
```

### [`PhilLib.Armchair.atUse`](../PhilLib/Epistemology/Armchair.lean#L52)

`def` · A fixed thought content and its extension at a selected use. Identifying
thought contents with lexical meanings here is a modeling assumption.

```lean
PhilLib.Armchair.atUse {W I M E : Type} (p : PhilLib.Language.Externalism.Profile W I M E)
  (w : W) (a : PhilLib.Epistemology.Analysis W) : PhilLib.Armchair.Case W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Armchair.atUse {W I M E : Type} (p : PhilLib.Language.Externalism.Profile W I M E) (w : W)
  (a : PhilLib.Epistemology.Analysis W) : PhilLib.Armchair.Case W
```

</details>

### [`PhilLib.Armchair.split`](../PhilLib/Epistemology/Armchair.lean#L71)

`def` · Narrow duplicates with three contents. Two uses share an extension
and the third has a distinct extension.

```lean
PhilLib.Armchair.split :
  PhilLib.Language.Externalism.Profile (Option Bool) Unit (Option Bool) Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Armchair.split : PhilLib.Language.Externalism.Profile (Option Bool) Unit (Option Bool) Bool
```

</details>

### [`PhilLib.Armchair.selective`](../PhilLib/Epistemology/Armchair.lean#L76)

`def` · A selective analysis can register a content without registering every
valid conditional about it. This witness tests closure alone.

```lean
PhilLib.Armchair.selective : PhilLib.Epistemology.Analysis (Option Bool)
```

### [`PhilLib.Armchair.Premise`](../PhilLib/Epistemology/Armchair.lean#L99)

`inductive` · Four separately removable commitments.

```lean
PhilLib.Armchair.Premise : Type
```

### [`PhilLib.Armchair.commitment`](../PhilLib/Epistemology/Armchair.lean#L103)

`def` · The family under test includes closure itself.

```lean
PhilLib.Armchair.commitment {W : Type} :
  PhilLib.Armchair.Premise → PhilLib.Armchair.Case W → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Armchair.commitment {W : Type} : PhilLib.Armchair.Premise → PhilLib.Armchair.Case W → Prop
```

</details>

### [`PhilLib.Armchair.test`](../PhilLib/Epistemology/Armchair.lean#L111)

`def` · Three informational possibilities. Both claims hold at none. Only the
thought attribution holds at some false. Neither holds at some true.

```lean
PhilLib.Armchair.test (a : PhilLib.Epistemology.Analysis (Option Bool)) :
  PhilLib.Armchair.Case (Option Bool)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Armchair.test (a : PhilLib.Epistemology.Analysis (Option Bool)) : PhilLib.Armchair.Case (Option Bool)
```

</details>

### [`PhilLib.Armchair.two`](../PhilLib/Epistemology/Armchair.lean#L115)

`def` · Consider actuality and one further possibility, which may be actuality itself.

```lean
PhilLib.Armchair.two (v : Option Bool) : PhilLib.Epistemology.Analysis (Option Bool)
```

### [`PhilLib.Armchair.premisesOnly`](../PhilLib/Epistemology/Armchair.lean#L122)

`def` · Retain the two premises and withhold closure under their combination.

```lean
PhilLib.Armchair.premisesOnly : PhilLib.Epistemology.Analysis (Option Bool)
```

## PhilLib.Epistemology.Basing

[Source](../PhilLib/Epistemology/Basing.lean) · [Guide](CoreRelations.md) · [PhilLib.Epistemology.Basing](Audit.md#phillibepistemologybasing) · 2 entries

Propositional fit, suitable basing and mentalism.

[8 theorems in this module](Theorems.md#phillibepistemologybasing)

### [`PhilLib.Evidence.Based`](../PhilLib/Epistemology/Basing.lean#L29)

`def` · A doxastic verdict requires a suitable basis for the held belief.

```lean
PhilLib.Evidence.Based {X P : Type} (j held proper : X → P → Prop) (x : X) (p : P) : Prop
```

### [`PhilLib.Evidence.ofGettier`](../PhilLib/Epistemology/Basing.lean#L76)

`def` · Keep the Gettier knowledge test and actual truth. The caller supplies
both the description and the evidence, with no assumption of E = K.

```lean
PhilLib.Evidence.ofGettier {M W : Type} (m : PhilLib.Gettier.Model W) (description : W → M)
  (evidence : W → PhilLib.Intension W → Prop) :
  PhilLib.Evidence.Profile W (PhilLib.Intension W) M
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Evidence.ofGettier {M W : Type} (m : PhilLib.Gettier.Model W) (description : W → M)
  (evidence : W → PhilLib.Intension W → Prop) : PhilLib.Evidence.Profile W (PhilLib.Intension W) M
```

</details>

## PhilLib.Epistemology.BeliefRevision

[Source](../PhilLib/Epistemology/BeliefRevision.lean) · [Guide](BeliefChange.md) · [PhilLib.Epistemology.BeliefRevision](Audit.md#phillibepistemologybeliefrevision) · 17 entries

Live worlds represent a belief state. Levi and Harper act on arbitrary change operations, while ranked revision selects minimal worlds for one input against a fixed natural-number ranking.

[18 theorems in this module](Theorems.md#phillibepistemologybeliefrevision)

### [`PhilLib.BeliefRevision.Change`](../PhilLib/Epistemology/BeliefRevision.lean#L20)

`abbrev` · A change operation for a fixed initial state, taking the input proposition as argument.

```lean
PhilLib.BeliefRevision.Change (W : Type) : Type
```

### [`PhilLib.BeliefRevision.expand`](../PhilLib/Epistemology/BeliefRevision.lean#L23)

`def` · Expansion restricts the live worlds to those satisfying the input.

```lean
PhilLib.BeliefRevision.expand {W : Type} (B p : PhilLib.Intension W) : PhilLib.Intension W
```

### [`PhilLib.BeliefRevision.complement`](../PhilLib/Epistemology/BeliefRevision.lean#L25)

`def` · The event in which a proposition fails.

```lean
PhilLib.BeliefRevision.complement {W : Type} (p : PhilLib.Intension W) : PhilLib.Intension W
```

### [`PhilLib.BeliefRevision.harper`](../PhilLib/Epistemology/BeliefRevision.lean#L28)

`def` · Harper contraction retains exactly the commitments shared with revision by the negation.

```lean
PhilLib.BeliefRevision.harper {W : Type} (B : PhilLib.Intension W)
  (R : PhilLib.BeliefRevision.Change W) : PhilLib.BeliefRevision.Change W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.BeliefRevision.harper {W : Type} (B : PhilLib.Intension W) (R : PhilLib.BeliefRevision.Change W) :
  PhilLib.BeliefRevision.Change W
```

</details>

### [`PhilLib.BeliefRevision.levi`](../PhilLib/Epistemology/BeliefRevision.lean#L32)

`def` · Levi revision contracts by the negation before expanding by the input.

```lean
PhilLib.BeliefRevision.levi {W : Type} (C : PhilLib.BeliefRevision.Change W) :
  PhilLib.BeliefRevision.Change W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.BeliefRevision.levi {W : Type} (C : PhilLib.BeliefRevision.Change W) : PhilLib.BeliefRevision.Change W
```

</details>

### [`PhilLib.BeliefRevision.Success`](../PhilLib/Epistemology/BeliefRevision.lean#L35)

`def` · Every world selected by revision satisfies its input.

```lean
PhilLib.BeliefRevision.Success {W : Type} (R : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.BeliefRevision.RevisionInclusion`](../PhilLib/Epistemology/BeliefRevision.lean#L37)

`def` · Every previously live world satisfying the input survives revision.

```lean
PhilLib.BeliefRevision.RevisionInclusion {W : Type} (B : PhilLib.Intension W)
  (R : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.BeliefRevision.ContractionInclusion`](../PhilLib/Epistemology/BeliefRevision.lean#L39)

`def` · Contraction retains every previously live world.

```lean
PhilLib.BeliefRevision.ContractionInclusion {W : Type} (B : PhilLib.Intension W)
  (C : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.BeliefRevision.Recovery`](../PhilLib/Epistemology/BeliefRevision.lean#L41)

`def` · Reintroducing the contracted proposition leaves only worlds from the original state.

```lean
PhilLib.BeliefRevision.Recovery {W : Type} (B : PhilLib.Intension W)
  (C : PhilLib.BeliefRevision.Change W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.BeliefRevision.Recovery {W : Type} (B : PhilLib.Intension W) (C : PhilLib.BeliefRevision.Change W) :
  Prop
```

</details>

### [`PhilLib.BeliefRevision.revise`](../PhilLib/Epistemology/BeliefRevision.lean#L114)

`def` · Revision selects the least-ranked input worlds in the row indexed by w.

```lean
PhilLib.BeliefRevision.revise {W : Type} (r : W → W → Nat) (w : W) :
  PhilLib.BeliefRevision.Change W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.BeliefRevision.revise {W : Type} (r : W → W → Nat) (w : W) : PhilLib.BeliefRevision.Change W
```

</details>

### [`PhilLib.BeliefRevision.prior`](../PhilLib/Epistemology/BeliefRevision.lean#L117)

`def` · The prior consists of all globally minimal worlds in the same row.

```lean
PhilLib.BeliefRevision.prior {W : Type} (r : W → W → Nat) (w : W) : PhilLib.Intension W
```

### [`PhilLib.BeliefRevision.MonotoneInputs`](../PhilLib/Epistemology/BeliefRevision.lean#L183)

`def` · Inclusion between input events is preserved between revised sets of live worlds.

```lean
PhilLib.BeliefRevision.MonotoneInputs {W : Type} (R : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.BeliefRevision.Decisive`](../PhilLib/Epistemology/BeliefRevision.lean#L185)

`def` · Each revised state entails each proposition or its negation, possibly both if empty.

```lean
PhilLib.BeliefRevision.Decisive {W : Type} (R : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.BeliefRevision.either`](../PhilLib/Epistemology/BeliefRevision.lean#L189)

`def` · The union of two input events.

```lean
PhilLib.BeliefRevision.either {W : Type} (p q : PhilLib.Intension W) : PhilLib.Intension W
```

### [`PhilLib.BeliefRevision.DisjunctiveFactoring`](../PhilLib/Epistemology/BeliefRevision.lean#L193)

`def` · Revision by a disjunction selects the first disjunct's result, the second's,
or their union. State union represents intersection of the resulting theories.

```lean
PhilLib.BeliefRevision.DisjunctiveFactoring {W : Type} (R : PhilLib.BeliefRevision.Change W) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.BeliefRevision.DisjunctiveFactoring {W : Type} (R : PhilLib.BeliefRevision.Change W) : Prop
```

</details>

### [`PhilLib.BeliefRevision.Supplementary`](../PhilLib/Epistemology/BeliefRevision.lean#L197)

`def` · The two supplementary AGM postulates expressed together in model sets.

```lean
PhilLib.BeliefRevision.Supplementary {W : Type} (R : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.BeliefRevision.RegularChange`](../PhilLib/Epistemology/BeliefRevision.lean#L202)

`abbrev` · A semantic revision operation with success and consistency preservation.

```lean
PhilLib.BeliefRevision.RegularChange (W : Type) : Type
```

## PhilLib.Epistemology.BeliefScope

[Source](../PhilLib/Epistemology/BeliefScope.lean) · [Guide](BeliefScope.md) · [PhilLib.Epistemology.BeliefScope](Audit.md#phillibepistemologybeliefscope) · 5 entries

Knowledge and belief range over two relations on the very same world type. KD45 belief is fixed while epistemic expansions vary. Modal schemas range over all predicates and explicit expression uses one finite belief formula for all valuations.

[21 theorems in this module](Theorems.md#phillibepistemologybeliefscope)

### [`PhilLib.Epistemology.BeliefScope.Bridges`](../PhilLib/Epistemology/BeliefScope.lean#L21)

`def` · Knowledge entails belief, and a subject knows each of their beliefs.

```lean
PhilLib.Epistemology.BeliefScope.Bridges {W : Type} (B K : PhilLib.Relation W) : Prop
```

### [`PhilLib.Epistemology.BeliefScope.lower`](../PhilLib/Epistemology/BeliefScope.lean#L24)

`def` · A candidate epistemic relation whose box asks for truth and belief.

```lean
PhilLib.Epistemology.BeliefScope.lower {W : Type} (B : PhilLib.Relation W) : PhilLib.Relation W
```

### [`PhilLib.Epistemology.BeliefScope.cell`](../PhilLib/Epistemology/BeliefScope.lean#L27)

`def` · Worlds sharing the same set of doxastic alternatives.

```lean
PhilLib.Epistemology.BeliefScope.cell {W : Type} (B : PhilLib.Relation W) : PhilLib.Relation W
```

### [`PhilLib.Epistemology.BeliefScope.Subrel`](../PhilLib/Epistemology/BeliefScope.lean#L30)

`def` · Inclusion of accessibility relations, ordered by the alternatives admitted.

```lean
PhilLib.Epistemology.BeliefScope.Subrel {W : Type} (R S : PhilLib.Relation W) : Prop
```

### [`PhilLib.Epistemology.BeliefScope.Expresses`](../PhilLib/Epistemology/BeliefScope.lean#L258)

`def` · On this single frame a formula using belief as its only modality
expresses knowledge of atom a for all valuations and all worlds.

```lean
PhilLib.Epistemology.BeliefScope.Expresses {W A : Type} (a : A) (B K : PhilLib.Relation W) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Epistemology.BeliefScope.Expresses {W A : Type} (a : A) (B K : PhilLib.Relation W) : Prop
```

</details>

## PhilLib.Epistemology.CausalKnowledge

[Source](../PhilLib/Epistemology/CausalKnowledge.lean) · [Guide](EpistemologyCompletion.md) · [PhilLib.Epistemology.CausalKnowledge](Audit.md#phillibepistemologycausalknowledge) · 11 entries

Finite directed routes and common-cause forks connect fact and belief. Link eligibility, inferential reconstruction and warrant constrain the qualifying routes.

[14 theorems in this module](Theorems.md#phillibepistemologycausalknowledge)

### [`PhilLib.CausalKnowledge.Path`](../PhilLib/Epistemology/CausalKnowledge.lean#L18)

`inductive` · A nonempty finite causal route, including paths through intermediate events.

```lean
PhilLib.CausalKnowledge.Path {E : Type} (r : PhilLib.Relation E) : E → E → Prop
```

### [`PhilLib.CausalKnowledge.Connected`](../PhilLib/Epistemology/CausalKnowledge.lean#L44)

`def` · Either the fact leads to belief or some event leads to both.

```lean
PhilLib.CausalKnowledge.Connected {E : Type} (r : PhilLib.Relation E) (fact belief : E) : Prop
```

### [`PhilLib.CausalKnowledge.History`](../PhilLib/Epistemology/CausalKnowledge.lean#L62)

`structure` · The graph describes putative causes and effects. Factive tests separately
require occurrence of the fact and formation of the belief.

```lean
PhilLib.CausalKnowledge.History (E : Type) : Type
```

### [`PhilLib.CausalKnowledge.Link`](../PhilLib/Epistemology/CausalKnowledge.lean#L74)

`def` · Only inferential steps require a separate reconstruction and warrant.

```lean
PhilLib.CausalKnowledge.Link {E : Type} (m : PhilLib.CausalKnowledge.History E) :
  PhilLib.Relation E
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.CausalKnowledge.Link {E : Type} (m : PhilLib.CausalKnowledge.History E) : PhilLib.Relation E
```

</details>

### [`PhilLib.CausalKnowledge.TrueBelief`](../PhilLib/Epistemology/CausalKnowledge.lean#L79)

`def` · Truth and belief without a causal condition.

```lean
PhilLib.CausalKnowledge.TrueBelief {E : Type} (m : PhilLib.CausalKnowledge.History E) : Prop
```

### [`PhilLib.CausalKnowledge.Bare`](../PhilLib/Epistemology/CausalKnowledge.lean#L82)

`def` · A mere causal connection of either shape.

```lean
PhilLib.CausalKnowledge.Bare {E : Type} (m : PhilLib.CausalKnowledge.History E) : Prop
```

### [`PhilLib.CausalKnowledge.Appropriate`](../PhilLib/Epistemology/CausalKnowledge.lean#L85)

`def` · The two-shape causal test with an admissible route.

```lean
PhilLib.CausalKnowledge.Appropriate {E : Type} (m : PhilLib.CausalKnowledge.History E) : Prop
```

### [`PhilLib.CausalKnowledge.FromFact`](../PhilLib/Epistemology/CausalKnowledge.lean#L88)

`def` · Requiring the fact itself to lead to belief rules out some predictions.

```lean
PhilLib.CausalKnowledge.FromFact {E : Type} (m : PhilLib.CausalKnowledge.History E) : Prop
```

### [`PhilLib.CausalKnowledge.Event`](../PhilLib/Epistemology/CausalKnowledge.lean#L113)

`inductive` · Three event labels used in two different histories.

```lean
PhilLib.CausalKnowledge.Event : Type
```

### [`PhilLib.CausalKnowledge.report`](../PhilLib/Epistemology/CausalKnowledge.lean#L121)

`def` · A report at the middle stage mediates the subject's belief. The last
transition requires reconstruction of the important details of that report.

```lean
PhilLib.CausalKnowledge.report (accurate warranted : Prop) :
  PhilLib.CausalKnowledge.History PhilLib.CausalKnowledge.Event
```

### [`PhilLib.CausalKnowledge.prediction`](../PhilLib/Epistemology/CausalKnowledge.lean#L153)

`def` · A prior intention at the middle node causes both the later event and
the subject's earlier belief. The event need not cause its own prediction.

```lean
PhilLib.CausalKnowledge.prediction :
  PhilLib.CausalKnowledge.History PhilLib.CausalKnowledge.Event
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.CausalKnowledge.prediction : PhilLib.CausalKnowledge.History PhilLib.CausalKnowledge.Event
```

</details>

## PhilLib.Epistemology.Closure

[Source](../PhilLib/Epistemology/Closure.lean) · [Guide](Interactions.md) · [PhilLib.Epistemology.Closure](Audit.md#phillibepistemologyclosure) · 4 entries

Each analysis classifies propositions at a fixed point. Modus ponens closure separates the two fixed-relation analyses from tracking on the four-world zoo carrier.

[8 theorems in this module](Theorems.md#phillibepistemologyclosure)

### [`PhilLib.Epistemology.Analysis`](../PhilLib/Epistemology/Closure.lean#L20)

`abbrev` · An analysis selects a set of propositions at a fixed point.

```lean
PhilLib.Epistemology.Analysis (W : Type) : Type
```

### [`PhilLib.Epistemology.Closed`](../PhilLib/Epistemology/Closure.lean#L23)

`def` · The propositions admitted by the analysis are closed under modus ponens.

```lean
PhilLib.Epistemology.Closed {W : Type} (A : PhilLib.Epistemology.Analysis W) : Prop
```

### [`PhilLib.Epistemology.Relevant`](../PhilLib/Epistemology/Closure.lean#L27)

`def` · The propositions passing the relevant-alternatives analysis at the given world.

```lean
PhilLib.Epistemology.Relevant {W : Type} (m : PhilLib.Gettier.Model W) (w : W) :
  PhilLib.Epistemology.Analysis W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Epistemology.Relevant {W : Type} (m : PhilLib.Gettier.Model W) (w : W) : PhilLib.Epistemology.Analysis W
```

</details>

### [`PhilLib.Epistemology.Justified`](../PhilLib/Epistemology/Closure.lean#L29)

`def` · The propositions satisfying the justified true belief analysis at the given world.

```lean
PhilLib.Epistemology.Justified {W : Type} (m : PhilLib.Gettier.Model W) (w : W) :
  PhilLib.Epistemology.Analysis W
```

## PhilLib.Epistemology.Coherence

[Source](../PhilLib/Epistemology/Coherence.lean) · [Guide](EpistemologyP2.md) · [PhilLib.Epistemology.Coherence](Audit.md#phillibepistemologycoherence) · 10 entries

Joint satisfiability and collective deductive support in indexed families of propositions.

[7 theorems in this module](Theorems.md#phillibepistemologycoherence)

### [`PhilLib.Coherence.Accepts`](../PhilLib/Epistemology/Coherence.lean#L19)

`def` · All beliefs in the family are true at this world.

```lean
PhilLib.Coherence.Accepts {I W : Type} (b : I → PhilLib.Intension W) (w : W) : Prop
```

### [`PhilLib.Coherence.Without`](../PhilLib/Epistemology/Coherence.lean#L22)

`def` · All beliefs except the indicated one hold at this world.

```lean
PhilLib.Coherence.Without {I W : Type} (b : I → PhilLib.Intension W) (i : I) (w : W) : Prop
```

### [`PhilLib.Coherence.Consistent`](../PhilLib/Epistemology/Coherence.lean#L25)

`def` · There is a possible world verifying the entire family.

```lean
PhilLib.Coherence.Consistent {I W : Type} (b : I → PhilLib.Intension W) : Prop
```

### [`PhilLib.Coherence.Deductive`](../PhilLib/Epistemology/Coherence.lean#L29)

`def` · Derivability from the rest with consistency, omitting the interlinkage
condition discussed by Rescher.

```lean
PhilLib.Coherence.Deductive {I W : Type} (b : I → PhilLib.Intension W) : Prop
```

### [`PhilLib.Coherence.Redundant`](../PhilLib/Epistemology/Coherence.lean#L33)

`def` · Any one belief can be deleted without changing the models of the whole theory.

```lean
PhilLib.Coherence.Redundant {I W : Type} (b : I → PhilLib.Intension W) : Prop
```

### [`PhilLib.Coherence.SingleSupport`](../PhilLib/Epistemology/Coherence.lean#L50)

`def` · The global entailments could be strengthened by requiring a single other supporting member.

```lean
PhilLib.Coherence.SingleSupport {I W : Type} (b : I → PhilLib.Intension W) : Prop
```

### [`PhilLib.Coherence.Claim`](../PhilLib/Epistemology/Coherence.lean#L61)

`inductive` · Two claims and their conjunction.

```lean
PhilLib.Coherence.Claim : Type
```

### [`PhilLib.Coherence.State`](../PhilLib/Epistemology/Coherence.lean#L66)

`abbrev` · The two elementary claims can vary independently.

```lean
PhilLib.Coherence.State : Type
```

### [`PhilLib.Coherence.triple`](../PhilLib/Epistemology/Coherence.lean#L69)

`def` · One system affirms both coordinates. Its rival denies both. Each adds the conjunction.

```lean
PhilLib.Coherence.triple (b : Bool) :
  PhilLib.Coherence.Claim → PhilLib.Intension PhilLib.Coherence.State
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Coherence.triple (b : Bool) : PhilLib.Coherence.Claim → PhilLib.Intension PhilLib.Coherence.State
```

</details>

### [`PhilLib.Coherence.weakened`](../PhilLib/Epistemology/Coherence.lean#L105)

`def` · Replacing the conjunction with a tautology removes support for the first conjunct.

```lean
PhilLib.Coherence.weakened : PhilLib.Coherence.Claim → PhilLib.Intension PhilLib.Coherence.State
```

## PhilLib.Epistemology.Conditionalization

[Source](../PhilLib/Epistemology/Conditionalization.lean) · [Guide](EpistemologyCompletion.md) · [PhilLib.Epistemology.Conditionalization](Audit.md#phillibepistemologyconditionalization) · 9 entries

Update changes a book on receiving exhaustive evidence with positive prior probability. Ratios are exact cross products.

[15 theorems in this module](Theorems.md#phillibepistemologyconditionalization)

### [`PhilLib.Credence.Agree`](../PhilLib/Epistemology/Conditionalization.lean#L19)

`def` · All event prices agree after adjusting for the two units of account.

```lean
PhilLib.Credence.Agree {W : Type} (b c : PhilLib.Credence.Book W) : Prop
```

### [`PhilLib.Credence.Certain`](../PhilLib/Epistemology/Conditionalization.lean#L23)

`def` · The posterior assigns probability one to the evidence.

```lean
PhilLib.Credence.Certain {W : Type} (e : PhilLib.Credence.Event W)
  (c : PhilLib.Credence.Book W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Credence.Certain {W : Type} (e : PhilLib.Credence.Event W) (c : PhilLib.Credence.Book W) : Prop
```

</details>

### [`PhilLib.Credence.Update`](../PhilLib/Epistemology/Conditionalization.lean#L26)

`def` · Exact conditionalization, with a separate positive-probability condition.

```lean
PhilLib.Credence.Update {W : Type} (b : PhilLib.Credence.Book W) (e : PhilLib.Credence.Event W)
  (c : PhilLib.Credence.Book W) : Prop
```

### [`PhilLib.Credence.Ratios`](../PhilLib/Epistemology/Conditionalization.lean#L31)

`def` · The old relative prices are preserved on all parts of the evidence.
Cross products include subevents whose individual prices vanish.

```lean
PhilLib.Credence.Ratios {W : Type} (b : PhilLib.Credence.Book W) (e : PhilLib.Credence.Event W)
  (c : PhilLib.Credence.Book W) : Prop
```

### [`PhilLib.Credence.condition`](../PhilLib/Epistemology/Conditionalization.lean#L36)

`def` · An update in units of the evidence price.

```lean
PhilLib.Credence.condition {W : Type} (b : PhilLib.Credence.Book W)
  (e : PhilLib.Credence.Event W) (p : 0 < b.quote e) : PhilLib.Credence.Book W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Credence.condition {W : Type} (b : PhilLib.Credence.Book W) (e : PhilLib.Credence.Event W)
  (p :
    @LT.lt Nat instLTNat (@OfNat.ofNat Nat (nat_lit 0) (instOfNatNat (nat_lit 0)))
      (@PhilLib.Credence.Book.quote W b e)) :
  PhilLib.Credence.Book W
```

</details>

### [`PhilLib.Credence.three`](../PhilLib/Epistemology/Conditionalization.lean#L180)

`def` · Three equally weighted possibilities.

```lean
PhilLib.Credence.three : PhilLib.Credence.Space (Option Bool)
```

### [`PhilLib.Credence.flat`](../PhilLib/Epistemology/Conditionalization.lean#L186)

`def` · Initially each possibility has probability one third.

```lean
PhilLib.Credence.flat : PhilLib.Credence.Book (Option Bool)
```

### [`PhilLib.Credence.news`](../PhilLib/Epistemology/Conditionalization.lean#L191)

`def` · The evidence rules out just the third possibility.

```lean
PhilLib.Credence.news : PhilLib.Credence.Event (Option Bool)
```

### [`PhilLib.Credence.concentrated`](../PhilLib/Epistemology/Conditionalization.lean#L194)

`def` · All the mass goes to the first possibility.

```lean
PhilLib.Credence.concentrated : PhilLib.Credence.Book (Option Bool)
```

## PhilLib.Epistemology.Credence

[Source](../PhilLib/Epistemology/Credence.lean) · [Guide](EpistemologyCompletion.md) · [PhilLib.Epistemology.Credence](Audit.md#phillibepistemologycredence) · 15 entries

Nonnegative rational event prices are represented at a common positive scale. Coherence means normalization and disjoint additivity.

[9 theorems in this module](Theorems.md#phillibepistemologycredence)

### [`PhilLib.Credence.Event`](../PhilLib/Epistemology/Credence.lean#L18)

`abbrev` · A decidable event on the space of possibilities.

```lean
PhilLib.Credence.Event (W : Type) : Type
```

### [`PhilLib.Credence.Space`](../PhilLib/Epistemology/Credence.lean#L21)

`structure` · A finite enumeration without repetitions.

```lean
PhilLib.Credence.Space (W : Type) : Type
```

### [`PhilLib.Credence.Book`](../PhilLib/Epistemology/Credence.lean#L27)

`structure` · Integer quotes with a common denominator allow unreduced rational credences.

```lean
PhilLib.Credence.Book (W : Type) : Type
```

### [`PhilLib.Credence.full`](../PhilLib/Epistemology/Credence.lean#L35)

`def` · The certain event.

```lean
PhilLib.Credence.full {W : Type} : PhilLib.Credence.Event W
```

### [`PhilLib.Credence.outside`](../PhilLib/Epistemology/Credence.lean#L38)

`def` · The complement of an event.

```lean
PhilLib.Credence.outside {W : Type} (e : PhilLib.Credence.Event W) : PhilLib.Credence.Event W
```

### [`PhilLib.Credence.meet`](../PhilLib/Epistemology/Credence.lean#L41)

`def` · Joint occurrence.

```lean
PhilLib.Credence.meet {W : Type} (e f : PhilLib.Credence.Event W) : PhilLib.Credence.Event W
```

### [`PhilLib.Credence.union`](../PhilLib/Epistemology/Credence.lean#L44)

`def` · Inclusive disjunction of two events.

```lean
PhilLib.Credence.union {W : Type} (e f : PhilLib.Credence.Event W) : PhilLib.Credence.Event W
```

### [`PhilLib.Credence.Apart`](../PhilLib/Epistemology/Credence.lean#L47)

`def` · No possibility realizes both events.

```lean
PhilLib.Credence.Apart {W : Type} (e f : PhilLib.Credence.Event W) : Prop
```

### [`PhilLib.Credence.Coherent`](../PhilLib/Epistemology/Credence.lean#L50)

`structure` · Normalization and finite additivity on the Boolean algebra of all events.

```lean
PhilLib.Credence.Coherent {W : Type} (b : PhilLib.Credence.Book W) : Prop
```

### [`PhilLib.Credence.weighted`](../PhilLib/Epistemology/Credence.lean#L106)

`def` · Build a book by normalizing the total weight. Individual weights may vanish.

```lean
PhilLib.Credence.weighted {W : Type} (Ω : PhilLib.Credence.Space W) (w : W → Nat)
  (h : 0 < PhilLib.Agreement.mass w PhilLib.Credence.full Ω.states) : PhilLib.Credence.Book W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Credence.weighted {W : Type} (Ω : PhilLib.Credence.Space W) (w : W → Nat)
  (h :
    @LT.lt Nat instLTNat (@OfNat.ofNat Nat (nat_lit 0) (instOfNatNat (nat_lit 0)))
      (@PhilLib.Agreement.mass W w (@PhilLib.Credence.full W) (@PhilLib.Credence.Space.states W Ω))) :
  PhilLib.Credence.Book W
```

</details>

### [`PhilLib.Credence.space`](../PhilLib/Epistemology/Credence.lean#L115)

`def` · The enumeration underlying a full-support agreement prior.

```lean
PhilLib.Credence.space {W : Type} (μ : PhilLib.Agreement.Prior W) : PhilLib.Credence.Space W
```

### [`PhilLib.Credence.priorBook`](../PhilLib/Epistemology/Credence.lean#L119)

`def` · The agreement library provides strictly positive weights.
A witness to inhabitation is needed for a nonzero total.

```lean
PhilLib.Credence.priorBook {W : Type} (μ : PhilLib.Agreement.Prior W) (x : W) :
  PhilLib.Credence.Book W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Credence.priorBook {W : Type} (μ : PhilLib.Agreement.Prior W) (x : W) : PhilLib.Credence.Book W
```

</details>

### [`PhilLib.Credence.atom`](../PhilLib/Epistemology/Credence.lean#L129)

`def` · The event that this very possibility obtains.

```lean
PhilLib.Credence.atom {W : Type} [DecidableEq W] (x : W) : PhilLib.Credence.Event W
```

### [`PhilLib.Credence.weights`](../PhilLib/Epistemology/Credence.lean#L132)

`def` · Atomic weights are read from the subject's own quotes.

```lean
PhilLib.Credence.weights {W : Type} [DecidableEq W] (b : PhilLib.Credence.Book W) (x : W) : Nat
```

### [`PhilLib.Credence.Atomic`](../PhilLib/Epistemology/Credence.lean#L189)

`def` · Representation by the subject's own atomic prices.

```lean
PhilLib.Credence.Atomic {W : Type} [DecidableEq W] (Ω : PhilLib.Credence.Space W)
  (b : PhilLib.Credence.Book W) : Prop
```

## PhilLib.Epistemology.DutchBook

[Source](../PhilLib/Epistemology/DutchBook.lean) · [Guide](EpistemologyCompletion.md) · [PhilLib.Epistemology.DutchBook](Audit.md#phillibepistemologydutchbook) · 7 entries

A price book admits purchases and sales of unit bets in finite packages. Net losses are tested pointwise by comparing natural-number receipts and obligations.

[13 theorems in this module](Theorems.md#phillibepistemologydutchbook)

### [`PhilLib.Credence.bill`](../PhilLib/Epistemology/DutchBook.lean#L19)

`def` · Sum the acquisition prices of a list of tickets, allowing repetitions.

```lean
PhilLib.Credence.bill {W : Type} (b : PhilLib.Credence.Book W) :
  List (PhilLib.Credence.Event W) → Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Credence.bill {W : Type} (b : PhilLib.Credence.Book W) : List (PhilLib.Credence.Event W) → Nat
```

</details>

### [`PhilLib.Credence.payout`](../PhilLib/Epistemology/DutchBook.lean#L24)

`def` · Total amount paid out by tickets when the possibility w obtains.

```lean
PhilLib.Credence.payout {W : Type} (b : PhilLib.Credence.Book W) (w : W) :
  List (PhilLib.Credence.Event W) → Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Credence.payout {W : Type} (b : PhilLib.Credence.Book W) (w : W) : List (PhilLib.Credence.Event W) → Nat
```

</details>

### [`PhilLib.Credence.receipts`](../PhilLib/Epistemology/DutchBook.lean#L29)

`def` · Ticket proceeds on purchases plus the initial receipts from sales.

```lean
PhilLib.Credence.receipts {W : Type} (b : PhilLib.Credence.Book W)
  (buy sell : List (PhilLib.Credence.Event W)) (w : W) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Credence.receipts {W : Type} (b : PhilLib.Credence.Book W) (buy sell : List (PhilLib.Credence.Event W))
  (w : W) : Nat
```

</details>

### [`PhilLib.Credence.NoBook`](../PhilLib/Epistemology/DutchBook.lean#L34)

`def` · No package of purchases and sales imposes a strictly negative net payoff
at every possibility. Exchange buy and sell to get the amount owed.

```lean
PhilLib.Credence.NoBook {W : Type} (b : PhilLib.Credence.Book W) : Prop
```

### [`PhilLib.Credence.NoWeakBook`](../PhilLib/Epistemology/DutchBook.lean#L38)

`def` · Also exclude packages that never gain and sometimes lose.

```lean
PhilLib.Credence.NoWeakBook {W : Type} (b : PhilLib.Credence.Book W) : Prop
```

### [`PhilLib.Credence.total`](../PhilLib/Epistemology/DutchBook.lean#L76)

`def` · Unnormalized expectation in a finite weighted space.

```lean
PhilLib.Credence.total {W : Type} (weights f : W → Nat) : List W → Nat
```

### [`PhilLib.Credence.Regular`](../PhilLib/Epistemology/DutchBook.lean#L168)

`def` · Regularity on a finite space means every singleton has positive probability.

```lean
PhilLib.Credence.Regular {W : Type} [DecidableEq W] (b : PhilLib.Credence.Book W) : Prop
```

## PhilLib.Epistemology.Evidence

[Source](../PhilLib/Epistemology/Evidence.lean) · [Guide](EpistemologyP2.md) · [PhilLib.Epistemology.Evidence](Audit.md#phillibepistemologyevidence) · 10 entries

Primitive factive knowledge and propositional total evidence across cases with an independently specified mental description.

[10 theorems in this module](Theorems.md#phillibepistemologyevidence)

### [`PhilLib.Evidence.Profile`](../PhilLib/Epistemology/Evidence.lean#L20)

`structure` · The description can omit environmentally individuated mental states.

```lean
PhilLib.Evidence.Profile (X P M : Type) : Type
```

### [`PhilLib.Evidence.IncludesKnowledge`](../PhilLib/Epistemology/Evidence.lean#L30)

`def` · Every known proposition is among the subject's evidence.

```lean
PhilLib.Evidence.IncludesKnowledge {X P M : Type} (s : PhilLib.Evidence.Profile X P M) : Prop
```

### [`PhilLib.Evidence.OnlyKnowledge`](../PhilLib/Epistemology/Evidence.lean#L33)

`def` · Only known propositions can be evidence.

```lean
PhilLib.Evidence.OnlyKnowledge {X P M : Type} (s : PhilLib.Evidence.Profile X P M) : Prop
```

### [`PhilLib.Evidence.EvidenceIsKnowledge`](../PhilLib/Epistemology/Evidence.lean#L36)

`def` · The propositional evidence set coincides with the knowledge set in every case.

```lean
PhilLib.Evidence.EvidenceIsKnowledge {X P M : Type} (s : PhilLib.Evidence.Profile X P M) : Prop
```

### [`PhilLib.Evidence.FactiveEvidence`](../PhilLib/Epistemology/Evidence.lean#L39)

`def` · All possessed evidence is true.

```lean
PhilLib.Evidence.FactiveEvidence {X P M : Type} (s : PhilLib.Evidence.Profile X P M) : Prop
```

### [`PhilLib.Evidence.InternalEvidence`](../PhilLib/Epistemology/Evidence.lean#L42)

`def` · Agreement on the selected description fixes total evidence.

```lean
PhilLib.Evidence.InternalEvidence {X P M : Type} (s : PhilLib.Evidence.Profile X P M) : Prop
```

### [`PhilLib.Evidence.Evidentialist`](../PhilLib/Epistemology/Evidence.lean#L45)

`def` · Evidentialism as supervenience of the complete justification verdict on total evidence.

```lean
PhilLib.Evidence.Evidentialist {X P M : Type} (s : PhilLib.Evidence.Profile X P M)
  (justified : X → P → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Evidence.Evidentialist {X P M : Type} (s : PhilLib.Evidence.Profile X P M) (justified : X → P → Prop) :
  Prop
```

</details>

### [`PhilLib.Evidence.Fit`](../PhilLib/Epistemology/Evidence.lean#L49)

`def` · A specified standard of fit applies to the whole evidence set, independent of truth.

```lean
PhilLib.Evidence.Fit {X P M : Type} (s : PhilLib.Evidence.Profile X P M)
  (standard : (P → Prop) → P → Prop) (x : X) : P → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Evidence.Fit {X P M : Type} (s : PhilLib.Evidence.Profile X P M) (standard : (P → Prop) → P → Prop)
  (x : X) : P → Prop
```

</details>

### [`PhilLib.Evidence.Twins`](../PhilLib/Epistemology/Evidence.lean#L82)

`def` · The chosen description agrees across two cases, yet something known in
the first case is false in the other. A knowledge-inclusive base precludes this.

```lean
PhilLib.Evidence.Twins {X P M : Type} (s : PhilLib.Evidence.Profile X P M) : Prop
```

### [`PhilLib.Evidence.pair`](../PhilLib/Epistemology/Evidence.lean#L86)

`def` · A minimal pair with one varying proposition. The evidence assignment is left free.

```lean
PhilLib.Evidence.pair (e : Bool → Prop) : PhilLib.Evidence.Profile Bool Unit Unit
```

## PhilLib.Epistemology.EvidenceBase

[Source](../PhilLib/Epistemology/EvidenceBase.lean) · [Guide](DerivationCases.md) · [PhilLib.Epistemology.EvidenceBase](Audit.md#phillibepistemologyevidencebase) · 2 entries

Under E = K, a description determines evidence exactly when it determines knowledge. Appending knowledge to the description precludes a known truth failing in the matching case.

[5 theorems in this module](Theorems.md#phillibepistemologyevidencebase)

### [`PhilLib.Evidence.FixesKnowledge`](../PhilLib/Epistemology/EvidenceBase.lean#L17)

`def` · The chosen description determines the subject's knowledge set.

```lean
PhilLib.Evidence.FixesKnowledge {X P M : Type} (s : PhilLib.Evidence.Profile X P M) : Prop
```

### [`PhilLib.Evidence.enrich`](../PhilLib/Epistemology/EvidenceBase.lean#L20)

`def` · Record knowledge as well as the earlier description.

```lean
PhilLib.Evidence.enrich {X P M : Type} (s : PhilLib.Evidence.Profile X P M) :
  PhilLib.Evidence.Profile X P (M × (P → Prop))
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Evidence.enrich {X P M : Type} (s : PhilLib.Evidence.Profile X P M) :
  PhilLib.Evidence.Profile X P (Prod M (P → Prop))
```

</details>

## PhilLib.Epistemology.FalseLemmas

[Source](../PhilLib/Epistemology/FalseLemmas.lean) · [Guide](EpistemologyP2.md) · [PhilLib.Epistemology.FalseLemmas](Audit.md#phillibepistemologyfalselemmas) · 27 entries

Premise use, actual acceptance and relevance in both Gettier cases, with an independent cue test for Henry’s barn.

[20 theorems in this module](Theorems.md#phillibepistemologyfalselemmas)

### [`PhilLib.FalseLemmas.Episode`](../PhilLib/Epistemology/FalseLemmas.lean#L17)

`structure` · A token belief with its own domain, evidence model and supported inferential premises.

```lean
PhilLib.FalseLemmas.Episode : Type 1
```

### [`PhilLib.FalseLemmas.Tripartite`](../PhilLib/Epistemology/FalseLemmas.lean#L26)

`def` · The conclusion is a justified true belief in the normal-alternatives model.

```lean
PhilLib.FalseLemmas.Tripartite (e : PhilLib.FalseLemmas.Episode) : Prop
```

### [`PhilLib.FalseLemmas.Clean`](../PhilLib/Epistemology/FalseLemmas.lean#L29)

`def` · Every proposition used as a premise is true at the actual world.

```lean
PhilLib.FalseLemmas.Clean (e : PhilLib.FalseLemmas.Episode) : Prop
```

### [`PhilLib.FalseLemmas.Augmented`](../PhilLib/Epistemology/FalseLemmas.lean#L32)

`def` · The fourth condition augments JTB with the truth of all premises used.

```lean
PhilLib.FalseLemmas.Augmented (e : PhilLib.FalseLemmas.Episode) : Prop
```

### [`PhilLib.FalseLemmas.Relevant`](../PhilLib/Epistemology/FalseLemmas.lean#L35)

`def` · Belief in the conclusion survives the relevant-alternatives test for knowledge.

```lean
PhilLib.FalseLemmas.Relevant (e : PhilLib.FalseLemmas.Episode) : Prop
```

### [`PhilLib.FalseLemmas.Job.Candidate`](../PhilLib/Epistemology/FalseLemmas.lean#L51)

`inductive` · Exactly one of Smith and Jones gets the job.

```lean
PhilLib.FalseLemmas.Job.Candidate : Type
```

### [`PhilLib.FalseLemmas.Job.World`](../PhilLib/Epistemology/FalseLemmas.lean#L55)

`structure` · A hiring outcome and the number of coins in each candidate's pocket.

```lean
PhilLib.FalseLemmas.Job.World : Type
```

### [`PhilLib.FalseLemmas.Job.premise`](../PhilLib/Epistemology/FalseLemmas.lean#L60)

`def` · Smith takes Jones to be the successful applicant with ten coins.

```lean
PhilLib.FalseLemmas.Job.premise (w : PhilLib.FalseLemmas.Job.World) : Prop
```

### [`PhilLib.FalseLemmas.Job.conclusion`](../PhilLib/Epistemology/FalseLemmas.lean#L63)

`def` · The successful applicant has ten coins.

```lean
PhilLib.FalseLemmas.Job.conclusion (w : PhilLib.FalseLemmas.Job.World) : Prop
```

### [`PhilLib.FalseLemmas.Job.actual`](../PhilLib/Epistemology/FalseLemmas.lean#L73)

`def` · Smith actually gets the job. Both applicants carry ten coins.

```lean
PhilLib.FalseLemmas.Job.actual : PhilLib.FalseLemmas.Job.World
```

### [`PhilLib.FalseLemmas.Job.scene`](../PhilLib/Epistemology/FalseLemmas.lean#L76)

`def` · All premise worlds are doxastic and normal. The relevance policy must include them.

```lean
PhilLib.FalseLemmas.Job.scene (admit : PhilLib.FalseLemmas.Job.World → Prop) :
  PhilLib.Gettier.Model PhilLib.FalseLemmas.Job.World
```

### [`PhilLib.FalseLemmas.Job.inference`](../PhilLib/Epistemology/FalseLemmas.lean#L86)

`def` · Smith's explicit inference from the Jones premise, varying only the extra alternatives.

```lean
PhilLib.FalseLemmas.Job.inference (admit : PhilLib.FalseLemmas.Job.World → Prop) :
  PhilLib.FalseLemmas.Episode
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FalseLemmas.Job.inference (admit : PhilLib.FalseLemmas.Job.World → Prop) : PhilLib.FalseLemmas.Episode
```

</details>

### [`PhilLib.FalseLemmas.Barn.view`](../PhilLib/Epistemology/FalseLemmas.lean#L126)

`def` · The actual roadside barn is genuine. A facade looks the same to the driver.

```lean
PhilLib.FalseLemmas.Barn.view (includeFacade : Prop) : PhilLib.FalseLemmas.Episode
```

### [`PhilLib.FalseLemmas.SupportsSteps`](../PhilLib/Epistemology/FalseLemmas.lean#L182)

`def` · A local instance of Gettier's transfer premise (1963, p. 121).
The subject has a justified belief in p. The predicate taken records which
conclusions were deduced from p and accepted on that basis. The extension J
of justified belief may include propositions acquired in other ways.

```lean
PhilLib.FalseLemmas.SupportsSteps {W : Type} (p : PhilLib.Intension W)
  (taken J : PhilLib.Epistemology.Analysis W) : Prop
```

### [`PhilLib.FalseLemmas.fromBasis`](../PhilLib/Epistemology/FalseLemmas.lean#L187)

`def` · Justified beliefs supplied by the premise and its recorded steps alone.
This minimal extension leaves unperformed inferences open in the general rule.

```lean
PhilLib.FalseLemmas.fromBasis {W : Type} (p : PhilLib.Intension W)
  (taken : PhilLib.Epistemology.Analysis W) : PhilLib.Epistemology.Analysis W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FalseLemmas.fromBasis {W : Type} (p : PhilLib.Intension W) (taken : PhilLib.Epistemology.Analysis W) :
  PhilLib.Epistemology.Analysis W
```

</details>

### [`PhilLib.FalseLemmas.AcceptedStep`](../PhilLib/Epistemology/FalseLemmas.lean#L202)

`def` · A licensed inference on a specified basis. The event records an actual deduction
and acceptance. Neither support nor entailment supplies this event.

```lean
PhilLib.FalseLemmas.AcceptedStep {W : Type} (m : PhilLib.Gettier.Model W) (w : W)
  (p q : PhilLib.Intension W) (event : Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FalseLemmas.AcceptedStep {W : Type} (m : PhilLib.Gettier.Model W) (w : W) (p q : PhilLib.Intension W)
  (event : Prop) : Prop
```

</details>

### [`PhilLib.FalseLemmas.Cities.City`](../PhilLib/Epistemology/FalseLemmas.lean#L241)

`inductive` · The three place names in Case II and a residual location.

```lean
PhilLib.FalseLemmas.Cities.City : Type
```

### [`PhilLib.FalseLemmas.Cities.World`](../PhilLib/Epistemology/FalseLemmas.lean#L246)

`structure` · Driving a rented Ford does not logically preclude owning another Ford.

```lean
PhilLib.FalseLemmas.Cities.World : Type
```

### [`PhilLib.FalseLemmas.Cities.actual`](../PhilLib/Epistemology/FalseLemmas.lean#L252)

`def` · The actual driver is a renter without a Ford of his own.

```lean
PhilLib.FalseLemmas.Cities.actual : PhilLib.FalseLemmas.Cities.World
```

### [`PhilLib.FalseLemmas.Cities.claim`](../PhilLib/Epistemology/FalseLemmas.lean#L255)

`def` · Each accepted disjunction has the same ownership disjunct.

```lean
PhilLib.FalseLemmas.Cities.claim (c : PhilLib.FalseLemmas.Cities.City)
  (w : PhilLib.FalseLemmas.Cities.World) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FalseLemmas.Cities.claim (c : PhilLib.FalseLemmas.Cities.City) (w : PhilLib.FalseLemmas.Cities.World) :
  Prop
```

</details>

### [`PhilLib.FalseLemmas.Cities.selected`](../PhilLib/Epistemology/FalseLemmas.lean#L259)

`def` · The three named cities record Smith's deductions in the narrative.
The residual location represents possibilities beyond his list.

```lean
PhilLib.FalseLemmas.Cities.selected (c : PhilLib.FalseLemmas.Cities.City) : Prop
```

### [`PhilLib.FalseLemmas.Cities.deductions`](../PhilLib/Epistemology/FalseLemmas.lean#L262)

`def` · The steps from the false ownership premise explicitly accepted in Case II.

```lean
PhilLib.FalseLemmas.Cities.deductions :
  PhilLib.Epistemology.Analysis PhilLib.FalseLemmas.Cities.World
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FalseLemmas.Cities.deductions : PhilLib.Epistemology.Analysis PhilLib.FalseLemmas.Cities.World
```

</details>

### [`PhilLib.FalseLemmas.Cities.scene`](../PhilLib/Epistemology/FalseLemmas.lean#L288)

`def` · Ownership is supported with every location left open. Extra relevance is independent.

```lean
PhilLib.FalseLemmas.Cities.scene (admit : PhilLib.FalseLemmas.Cities.World → Prop) :
  PhilLib.Gettier.Model PhilLib.FalseLemmas.Cities.World
```

### [`PhilLib.FalseLemmas.Cities.collapse`](../PhilLib/Epistemology/FalseLemmas.lean#L323)

`def` · Collapse to the earlier three-world model, retaining only the
ownership claim and the target disjunction, with ownership taking priority.

```lean
PhilLib.FalseLemmas.Cities.collapse (w : PhilLib.FalseLemmas.Cities.World) :
  PhilLib.Gettier.Ford.World
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FalseLemmas.Cities.collapse (w : PhilLib.FalseLemmas.Cities.World) : PhilLib.Gettier.Ford.World
```

</details>

### [`PhilLib.FalseLemmas.Barn.Sight`](../PhilLib/Epistemology/FalseLemmas.lean#L340)

`structure` · Percept generation and classification are distinct. The cue projection
records only features relevant to classification. True denotes the genuine barn.

```lean
PhilLib.FalseLemmas.Barn.Sight (P C : Type) : Type
```

### [`PhilLib.FalseLemmas.Barn.Reports`](../PhilLib/Epistemology/FalseLemmas.lean#L347)

`def` · The direct perceptual response to either roadside object.

```lean
PhilLib.FalseLemmas.Barn.Reports {P C : Type} (s : PhilLib.FalseLemmas.Barn.Sight P C)
  (object : Bool) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FalseLemmas.Barn.Reports {P C : Type} (s : PhilLib.FalseLemmas.Barn.Sight P C) (object : Bool) : Prop
```

</details>

### [`PhilLib.FalseLemmas.Barn.Discriminates`](../PhilLib/Epistemology/FalseLemmas.lean#L352)

`def` · A relevant facade is a defeating alternative if it elicits the belief
through the same salient features. The actual object is genuine throughout.

```lean
PhilLib.FalseLemmas.Barn.Discriminates {P C : Type} (s : PhilLib.FalseLemmas.Barn.Sight P C) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FalseLemmas.Barn.Discriminates {P C : Type} (s : PhilLib.FalseLemmas.Barn.Sight P C) : Prop
```

</details>

## PhilLib.Epistemology.FitchScope

[Source](../PhilLib/Epistemology/FitchScope.lean) · [Guide](KnowledgeDepth.md) · [PhilLib.Epistemology.FitchScope](Audit.md#phillibepistemologyfitchscope) · 4 entries

A fixed history with several observers and dates. Change which true contents can witness ignorance.

[6 theorems in this module](Theorems.md#phillibepistemologyfitchscope)

### [`PhilLib.Epistemology.FitchScope.CommonGap`](../PhilLib/Epistemology/FitchScope.lean#L17)

`def` · A single admitted truth is unknown to everyone throughout the record.

```lean
PhilLib.Epistemology.FitchScope.CommonGap {A T W : Type} (P : PhilLib.Intension W → Prop)
  (w : W) (k : PhilLib.Epistemology.Record A T W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Epistemology.FitchScope.CommonGap {A T W : Type} (P : PhilLib.Intension W → Prop) (w : W)
  (k : PhilLib.Epistemology.Record A T W) : Prop
```

</details>

### [`PhilLib.Epistemology.FitchScope.SeparateGaps`](../PhilLib/Epistemology/FitchScope.lean#L21)

`def` · Each observer on each occasion misses some admitted truth.

```lean
PhilLib.Epistemology.FitchScope.SeparateGaps {A T W : Type} (P : PhilLib.Intension W → Prop)
  (w : W) (k : PhilLib.Epistemology.Record A T W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Epistemology.FitchScope.SeparateGaps {A T W : Type} (P : PhilLib.Intension W → Prop) (w : W)
  (k : PhilLib.Epistemology.Record A T W) : Prop
```

</details>

### [`PhilLib.Epistemology.FitchScope.Bits`](../PhilLib/Epistemology/FitchScope.lean#L66)

`def` · The only admitted propositions report the first or the second bit.

```lean
PhilLib.Epistemology.FitchScope.Bits (p : PhilLib.Intension (Bool × Bool)) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Epistemology.FitchScope.Bits (p : PhilLib.Intension (Prod Bool Bool)) : Prop
```

</details>

### [`PhilLib.Epistemology.FitchScope.sensors`](../PhilLib/Epistemology/FitchScope.lean#L71)

`def` · With sensors enabled, each observer sees a different coordinate.
Otherwise neither observer distinguishes any histories.

```lean
PhilLib.Epistemology.FitchScope.sensors (enabled : Prop) :
  PhilLib.Epistemology.Record Bool Unit (Bool × Bool)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Epistemology.FitchScope.sensors (enabled : Prop) :
  PhilLib.Epistemology.Record Bool Unit (Prod Bool Bool)
```

</details>

## PhilLib.Epistemology.FrameScope

[Source](../PhilLib/Epistemology/FrameScope.lean) · [Guide](Scope.md) · [PhilLib.Epistemology.FrameScope](Audit.md#phillibepistemologyframescope) · 0 entries

S5 and KD45 are frame conditions on one common world type with all predicates available. A fixed-point accessibility relation supplies countermodels on every type with two distinct points.

[6 theorems in this module](Theorems.md#phillibepistemologyframescope)

## PhilLib.Epistemology.Gettier

[Source](../PhilLib/Epistemology/Gettier.lean) · [Guide](Models.md) · [PhilLib.Epistemology.Gettier](Audit.md#phillibepistemologygettier) · 9 entries

Belief, evidential normality and relevance are separate relations. Case II uses three worlds to compare justified true belief with belief that holds throughout the relevant alternatives.

[11 theorems in this module](Theorems.md#phillibepistemologygettier)

### [`PhilLib.Gettier.Model`](../PhilLib/Epistemology/Gettier.lean#L16)

`structure` · Belief and normal evidence each admit a world. The actual world is a relevant alternative.

```lean
PhilLib.Gettier.Model (W : Type) : Type
```

### [`PhilLib.Gettier.JTB`](../PhilLib/Epistemology/Gettier.lean#L28)

`def` · Truth at the evaluation point together with belief and truth on normal alternatives.

```lean
PhilLib.Gettier.JTB {W : Type} (m : PhilLib.Gettier.Model W) (p : PhilLib.Intension W) (w : W) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Gettier.JTB {W : Type} (m : PhilLib.Gettier.Model W) (p : PhilLib.Intension W) (w : W) : Prop
```

</details>

### [`PhilLib.Gettier.Knows`](../PhilLib/Epistemology/Gettier.lean#L32)

`def` · Knowledge requires belief and truth throughout the relevant alternatives.

```lean
PhilLib.Gettier.Knows {W : Type} (m : PhilLib.Gettier.Model W) (p : PhilLib.Intension W)
  (w : W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Gettier.Knows {W : Type} (m : PhilLib.Gettier.Model W) (p : PhilLib.Intension W) (w : W) : Prop
```

</details>

### [`PhilLib.Gettier.Model.knowledgeRange`](../PhilLib/Epistemology/Gettier.lean#L37)

`def` · The knowledge test ranges over both doxastic and relevant alternatives.
The model requires only normal alternatives to be relevant.

```lean
PhilLib.Gettier.Model.knowledgeRange {W : Type} (m : PhilLib.Gettier.Model W) :
  PhilLib.Relation W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Gettier.Model.knowledgeRange {W : Type} (m : PhilLib.Gettier.Model W) : PhilLib.Relation W
```

</details>

### [`PhilLib.Gettier.Model.jtbRange`](../PhilLib/Epistemology/Gettier.lean#L40)

`def` · Actuality supplies the truth condition even if neither box is factive.

```lean
PhilLib.Gettier.Model.jtbRange {W : Type} (m : PhilLib.Gettier.Model W) : PhilLib.Relation W
```

### [`PhilLib.Gettier.Ford.World`](../PhilLib/Epistemology/Gettier.lean#L99)

`inductive` · Jones owns a Ford, Brown happens to be in Barcelona, or neither holds.

```lean
PhilLib.Gettier.Ford.World : Type
```

### [`PhilLib.Gettier.Ford.scene`](../PhilLib/Epistemology/Gettier.lean#L106)

`def` · The apparent evidence is the same throughout. Both belief and normality point to the Ford world.

```lean
PhilLib.Gettier.Ford.scene : PhilLib.Gettier.Model PhilLib.Gettier.Ford.World
```

### [`PhilLib.Gettier.Ford.owns`](../PhilLib/Epistemology/Gettier.lean#L116)

`def` · Ford ownership holds only in the corresponding alternative.

```lean
PhilLib.Gettier.Ford.owns : PhilLib.Intension PhilLib.Gettier.Ford.World
```

### [`PhilLib.Gettier.Ford.conclusion`](../PhilLib/Epistemology/Gettier.lean#L118)

`def` · The disjunction of Ford ownership and the Barcelona alternative.

```lean
PhilLib.Gettier.Ford.conclusion : PhilLib.Intension PhilLib.Gettier.Ford.World
```

## PhilLib.Epistemology.InferentialReliability

[Source](../PhilLib/Epistemology/InferentialReliability.lean) · [Guide](KnowledgeReview.md) · [PhilLib.Epistemology.InferentialReliability](Audit.md#phillibepistemologyinferentialreliability) · 7 entries

Conditional reliability among true-input trials and justified actual premises, compared with pooled output frequencies.

[7 theorems in this module](Theorems.md#phillibepistemologyinferentialreliability)

### [`PhilLib.InferenceReliability.Trial`](../PhilLib/Epistemology/InferentialReliability.lean#L17)

`structure` · A trial reports the joint truth of the input beliefs and the truth of the output.

```lean
PhilLib.InferenceReliability.Trial : Type
```

### [`PhilLib.InferenceReliability.Inference`](../PhilLib/Epistemology/InferentialReliability.lean#L23)

`structure` · A nonempty calibration sample with at least one all-true input row,
plus the status of the target inference's input beliefs.

```lean
PhilLib.InferenceReliability.Inference : Type
```

### [`PhilLib.InferenceReliability.Pass`](../PhilLib/Epistemology/InferentialReliability.lean#L29)

`def` · The frequency threshold on a reference class, using exact counts.

```lean
PhilLib.InferenceReliability.Pass (k : PhilLib.Reliability.Rate)
  (s : List PhilLib.InferenceReliability.Trial) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.InferenceReliability.Pass (k : PhilLib.Reliability.Rate) (s : List PhilLib.InferenceReliability.Trial) :
  Prop
```

</details>

### [`PhilLib.InferenceReliability.Unconditional`](../PhilLib/Epistemology/InferentialReliability.lean#L33)

`def` · The ordinary process test on every trial in the class.

```lean
PhilLib.InferenceReliability.Unconditional (k : PhilLib.Reliability.Rate)
  (m : PhilLib.InferenceReliability.Inference) : Prop
```

### [`PhilLib.InferenceReliability.Conditional`](../PhilLib/Epistemology/InferentialReliability.lean#L36)

`def` · Assess outputs only when the input beliefs are true.

```lean
PhilLib.InferenceReliability.Conditional (k : PhilLib.Reliability.Rate)
  (m : PhilLib.InferenceReliability.Inference) : Prop
```

### [`PhilLib.InferenceReliability.Supported`](../PhilLib/Epistemology/InferentialReliability.lean#L40)

`def` · A sufficient route to justified inferential belief, following clause
6B of Goldman's 1979 proposal at the chosen threshold.

```lean
PhilLib.InferenceReliability.Supported (k : PhilLib.Reliability.Rate)
  (m : PhilLib.InferenceReliability.Inference) : Prop
```

### [`PhilLib.InferenceReliability.batch`](../PhilLib/Epistemology/InferentialReliability.lean#L53)

`def` · A calibration in which the single eligible row is assessed alongside
three ineligible rows. Equal features give a fixed process classification.

```lean
PhilLib.InferenceReliability.batch (clean other : Bool) (j : Prop) :
  PhilLib.InferenceReliability.Inference
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.InferenceReliability.batch (clean other : Bool) (j : Prop) : PhilLib.InferenceReliability.Inference
```

</details>

## PhilLib.Epistemology.Jeffrey

[Source](../PhilLib/Epistemology/Jeffrey.lean) · [Guide](KnowledgeDepth.md) · [PhilLib.Epistemology.Jeffrey](Audit.md#phillibepistemologyjeffrey) · 3 entries

Compare learning one certain answer with revising the weights of two answers while retaining both conditional distributions.

[4 theorems in this module](Theorems.md#phillibepistemologyjeffrey)

### [`PhilLib.Credence.StableCell`](../PhilLib/Epistemology/Jeffrey.lean#L17)

`def` · Each event retains its old conditional price inside one answer.
A zero posterior mass need not define a posterior conditional.

```lean
PhilLib.Credence.StableCell {W : Type} (b : PhilLib.Credence.Book W)
  (e : PhilLib.Credence.Event W) (c : PhilLib.Credence.Book W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Credence.StableCell {W : Type} (b : PhilLib.Credence.Book W) (e : PhilLib.Credence.Event W)
  (c : PhilLib.Credence.Book W) : Prop
```

</details>

### [`PhilLib.Credence.Rigid`](../PhilLib/Epistemology/Jeffrey.lean#L21)

`def` · Rigidity on both cells, allowing the posterior probability of each to vary.

```lean
PhilLib.Credence.Rigid {W : Type} (b : PhilLib.Credence.Book W) (e : PhilLib.Credence.Event W)
  (c : PhilLib.Credence.Book W) : Prop
```

### [`PhilLib.Credence.Mixture`](../PhilLib/Epistemology/Jeffrey.lean#L25)

`def` · Jeffrey's two-answer equation with both denominators cleared.

```lean
PhilLib.Credence.Mixture {W : Type} (b : PhilLib.Credence.Book W) (e : PhilLib.Credence.Event W)
  (c : PhilLib.Credence.Book W) : Prop
```

## PhilLib.Epistemology.Knowledge

[Source](../PhilLib/Epistemology/Knowledge.lean) · [Guide](Models.md) · [PhilLib.Epistemology.Knowledge](Audit.md#phillibepistemologyknowledge) · 5 entries

Fitch’s argument ranges over all predicates of worlds with a factive, conjunction-eliminating knowledge operator and a separate possibility relation. The double-negation result precedes the classical step.

[9 theorems in this module](Theorems.md#phillibepistemologyknowledge)

### [`PhilLib.Epistemology.Operator`](../PhilLib/Epistemology/Knowledge.lean#L17)

`abbrev` · A knowledge operator may come from a Kripke relation or be specified independently.

```lean
PhilLib.Epistemology.Operator.{u} (W : Type u) : Type u
```

### [`PhilLib.Epistemology.boxAt`](../PhilLib/Epistemology/Knowledge.lean#L21)

`def` · A relational box in case-first order, for use as a set of propositions at
each case. The role of the relation can be belief, support or knowledge.

```lean
PhilLib.Epistemology.boxAt.{u} {W : Type u} (R : PhilLib.Relation W) (w : W)
  (p : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Epistemology.boxAt.{u} {W : Type u} (R : PhilLib.Relation W) (w : W) (p : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Epistemology.FactiveConjunctive`](../PhilLib/Epistemology/Knowledge.lean#L35)

`structure` · The knowledge operator is factive and distributes from a conjunction to each conjunct.

```lean
PhilLib.Epistemology.FactiveConjunctive.{u} {W : Type u} (K : PhilLib.Epistemology.Operator W) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Epistemology.FactiveConjunctive.{u} {W : Type u} (K : PhilLib.Epistemology.Operator W) : Prop
```

</details>

### [`PhilLib.Epistemology.Knowable`](../PhilLib/Epistemology/Knowledge.lean#L56)

`def` · Every truth can be known in a possible world, including truths involving the knowledge operator.

```lean
PhilLib.Epistemology.Knowable.{u} {W : Type u} (M : PhilLib.Relation W)
  (K : PhilLib.Epistemology.Operator W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Epistemology.Knowable.{u} {W : Type u} (M : PhilLib.Relation W) (K : PhilLib.Epistemology.Operator W) :
  Prop
```

</details>

### [`PhilLib.Epistemology.Omniscient`](../PhilLib/Epistemology/Knowledge.lean#L60)

`def` · Every truth is known at the very world where it holds.

```lean
PhilLib.Epistemology.Omniscient.{u} {W : Type u} (K : PhilLib.Epistemology.Operator W) : Prop
```

## PhilLib.Epistemology.KnowledgeBelief

[Source](../PhilLib/Epistemology/KnowledgeBelief.lean) · [Guide](Interactions.md) · [PhilLib.Epistemology.KnowledgeBelief](Audit.md#phillibepistemologyknowledgebelief) · 5 entries

Knowledge and belief quantify over separate accessibility relations. Collapse uses S5 knowledge, serial belief and two interaction principles. Independence of S4 and KD45 uses two-world frames.

[8 theorems in this module](Theorems.md#phillibepistemologyknowledgebelief)

### [`PhilLib.Epistemology.KD45`](../PhilLib/Epistemology/KnowledgeBelief.lean#L20)

`structure` · A serial, transitive and right Euclidean doxastic frame.

```lean
PhilLib.Epistemology.KD45.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Epistemology.KnowledgeImpliesBelief`](../PhilLib/Epistemology/KnowledgeBelief.lean#L26)

`def` · Each known proposition is believed.

```lean
PhilLib.Epistemology.KnowledgeImpliesBelief.{u} {W : Type u} (K B : PhilLib.Relation W) : Prop
```

### [`PhilLib.Epistemology.BelievesKnowledge`](../PhilLib/Epistemology/KnowledgeBelief.lean#L28)

`def` · Believing a proposition entails believing that one knows it.

```lean
PhilLib.Epistemology.BelievesKnowledge.{u} {W : Type u} (K B : PhilLib.Relation W) : Prop
```

### [`PhilLib.Epistemology.KnowsBeliefs`](../PhilLib/Epistemology/KnowledgeBelief.lean#L30)

`def` · Each belief is known to be held.

```lean
PhilLib.Epistemology.KnowsBeliefs.{u} {W : Type u} (K B : PhilLib.Relation W) : Prop
```

### [`PhilLib.Epistemology.biased`](../PhilLib/Epistemology/KnowledgeBelief.lean#L76)

`def` · Everyone takes the true-labeled world as the only doxastic alternative.

```lean
PhilLib.Epistemology.biased : PhilLib.Relation Bool
```

## PhilLib.Epistemology.Learning

[Source](../PhilLib/Epistemology/Learning.lean) · [Guide](KnowledgeReview.md) · [PhilLib.Epistemology.Learning](Audit.md#phillibepistemologylearning) · 7 entries

Learning a true content and settling its truth after a truthful restriction.

[10 theorems in this module](Theorems.md#phillibepistemologylearning)

### [`PhilLib.PublicAnnouncement.LearnThat`](../PhilLib/Epistemology/Learning.lean#L16)

`def` · Wherever true initially, the content can become known as true.

```lean
PhilLib.PublicAnnouncement.LearnThat {W : Type} (R : PhilLib.Relation W)
  (P : PhilLib.PublicAnnouncement.Sentence W) : Prop
```

### [`PhilLib.PublicAnnouncement.LearnWhether`](../PhilLib/Epistemology/Learning.lean#L21)

`def` · Some factual announcement settles the new truth value for the agent.
No demand is made that the truth value survive the update.

```lean
PhilLib.PublicAnnouncement.LearnWhether {W : Type} (R : PhilLib.Relation W)
  (P : PhilLib.PublicAnnouncement.Sentence W) : Prop
```

### [`PhilLib.Epistemology.Ignorance`](../PhilLib/Epistemology/Learning.lean#L86)

`def` · There is an unknown truth at the evaluation point.

```lean
PhilLib.Epistemology.Ignorance {W : Type} (K : PhilLib.Epistemology.Operator W) (w : W) : Prop
```

### [`PhilLib.Epistemology.UnknowableTruth`](../PhilLib/Epistemology/Learning.lean#L89)

`def` · Some current truth cannot be known at any accessible point.

```lean
PhilLib.Epistemology.UnknowableTruth {W : Type} (M : PhilLib.Relation W)
  (K : PhilLib.Epistemology.Operator W) (w : W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Epistemology.UnknowableTruth {W : Type} (M : PhilLib.Relation W) (K : PhilLib.Epistemology.Operator W)
  (w : W) : Prop
```

</details>

### [`PhilLib.Epistemology.Record`](../PhilLib/Epistemology/Learning.lean#L127)

`structure` · A world represents a complete history. Content is evaluated at a
history. A particular agent can know that content on a particular date.

```lean
PhilLib.Epistemology.Record (A T W : Type) : Type
```

### [`PhilLib.Epistemology.ever`](../PhilLib/Epistemology/Learning.lean#L134)

`def` · At least one person at some time knows the proposition.

```lean
PhilLib.Epistemology.ever {W A T : Type} (k : PhilLib.Epistemology.Record A T W) :
  PhilLib.Epistemology.Operator W
```

### [`PhilLib.Epistemology.later`](../PhilLib/Epistemology/Learning.lean#L159)

`def` · At the second date an observer may have learned which history obtains.

```lean
PhilLib.Epistemology.later (learns : Bool) : PhilLib.Epistemology.Record Unit Bool Bool
```

## PhilLib.Epistemology.MethodTracking

[Source](../PhilLib/Epistemology/MethodTracking.lean) · [Guide](KnowledgeReview.md) · [PhilLib.Epistemology.MethodTracking](Audit.md#phillibepistemologymethodtracking) · 8 entries

Recompute closest worlds for continued use of the actual observation method. Compare with restricting nearby error checks to that method.

[7 theorems in this module](Theorems.md#phillibepistemologymethodtracking)

### [`PhilLib.MethodTracking.Episode`](../PhilLib/Epistemology/MethodTracking.lean#L18)

`structure` · The actual method is used here and at some specified alternatives.

```lean
PhilLib.MethodTracking.Episode (W : Type) : Type
```

### [`PhilLib.MethodTracking.Detects`](../PhilLib/Epistemology/MethodTracking.lean#L25)

`def` · Select the closest counterexamples among worlds in which the
subject still uses the actual method.

```lean
PhilLib.MethodTracking.Detects {W : Type} (a : PhilLib.MethodTracking.Episode W)
  (p : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.MethodTracking.Detects {W : Type} (a : PhilLib.MethodTracking.Episode W) (p : PhilLib.Intension W) :
  Prop
```

</details>

### [`PhilLib.MethodTracking.Retains`](../PhilLib/Epistemology/MethodTracking.lean#L30)

`def` · Hold the method fixed also when testing continued true belief.

```lean
PhilLib.MethodTracking.Retains {W : Type} (a : PhilLib.MethodTracking.Episode W)
  (p : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.MethodTracking.Retains {W : Type} (a : PhilLib.MethodTracking.Episode W) (p : PhilLib.Intension W) :
  Prop
```

</details>

### [`PhilLib.MethodTracking.Through`](../PhilLib/Epistemology/MethodTracking.lean#L35)

`def` · Truth, belief and the two method-sensitive counterfactuals.

```lean
PhilLib.MethodTracking.Through {W : Type} (a : PhilLib.MethodTracking.Episode W)
  (p : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.MethodTracking.Through {W : Type} (a : PhilLib.MethodTracking.Episode W) (p : PhilLib.Intension W) :
  Prop
```

</details>

### [`PhilLib.MethodTracking.SafeBy`](../PhilLib/Epistemology/MethodTracking.lean#L39)

`def` · Compare only those nearby errors that arise through this method.

```lean
PhilLib.MethodTracking.SafeBy {W : Type} (a : PhilLib.MethodTracking.Episode W) (r : Nat)
  (p : PhilLib.Intension W) : Prop
```

### [`PhilLib.MethodTracking.constant`](../PhilLib/Epistemology/MethodTracking.lean#L43)

`def` · Designate a method used at every world.

```lean
PhilLib.MethodTracking.constant {W : Type} (m : PhilLib.Tracking.Model W) :
  PhilLib.MethodTracking.Episode W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.MethodTracking.constant {W : Type} (m : PhilLib.Tracking.Model W) : PhilLib.MethodTracking.Episode W
```

</details>

### [`PhilLib.MethodTracking.switch`](../PhilLib/Epistemology/MethodTracking.lean#L65)

`def` · The actual state is none. The nearer counterexample uses a different
method. At each counterexample the report can be correct or mistaken.

```lean
PhilLib.MethodTracking.switch (near far : Bool) : PhilLib.MethodTracking.Episode (Option Bool)
```

### [`PhilLib.MethodTracking.claim`](../PhilLib/Epistemology/MethodTracking.lean#L80)

`def` · The claim holds exactly at the actual world.

```lean
PhilLib.MethodTracking.claim (w : Option Bool) : Prop
```

## PhilLib.Epistemology.PublicAnnouncement

[Source](../PhilLib/Epistemology/PublicAnnouncement.lean) · [Guide](BeliefChange.md) · [PhilLib.Epistemology.PublicAnnouncement](Audit.md#phillibepistemologypublicannouncement) · 12 entries

Truthful announcement deletes edges incident on excluded worlds and retains the original carrier. The updated relation determines postconditions at surviving points, including Moore sentences.

[16 theorems in this module](Theorems.md#phillibepistemologypublicannouncement)

### [`PhilLib.PublicAnnouncement.Sentence`](../PhilLib/Epistemology/PublicAnnouncement.lean#L19)

`abbrev` · An announcement-sensitive proposition evaluated relative to an accessibility relation.

```lean
PhilLib.PublicAnnouncement.Sentence (W : Type) : Type
```

### [`PhilLib.PublicAnnouncement.restrict`](../PhilLib/Epistemology/PublicAnnouncement.lean#L22)

`def` · Keep only edges between worlds satisfying the announced proposition.

```lean
PhilLib.PublicAnnouncement.restrict {W : Type} (R : PhilLib.Relation W)
  (p : PhilLib.Intension W) : PhilLib.Relation W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PublicAnnouncement.restrict {W : Type} (R : PhilLib.Relation W) (p : PhilLib.Intension W) :
  PhilLib.Relation W
```

</details>

### [`PhilLib.PublicAnnouncement.fact`](../PhilLib/Epistemology/PublicAnnouncement.lean#L26)

`def` · A sentence whose truth does not depend on the current accessibility relation.

```lean
PhilLib.PublicAnnouncement.fact {W : Type} (p : PhilLib.Intension W) :
  PhilLib.PublicAnnouncement.Sentence W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PublicAnnouncement.fact {W : Type} (p : PhilLib.Intension W) : PhilLib.PublicAnnouncement.Sentence W
```

</details>

### [`PhilLib.PublicAnnouncement.knows`](../PhilLib/Epistemology/PublicAnnouncement.lean#L28)

`def` · Knowledge of a sentence evaluated using the current alternatives.

```lean
PhilLib.PublicAnnouncement.knows {W : Type} (P : PhilLib.PublicAnnouncement.Sentence W) :
  PhilLib.PublicAnnouncement.Sentence W
```

### [`PhilLib.PublicAnnouncement.after`](../PhilLib/Epistemology/PublicAnnouncement.lean#L31)

`def` · The box reading makes unavailable announcements vacuously true.

```lean
PhilLib.PublicAnnouncement.after {W : Type} (P Q : PhilLib.PublicAnnouncement.Sentence W) :
  PhilLib.PublicAnnouncement.Sentence W
```

### [`PhilLib.PublicAnnouncement.Successful`](../PhilLib/Epistemology/PublicAnnouncement.lean#L35)

`def` · The content remains true on its own truthful announcement.

```lean
PhilLib.PublicAnnouncement.Successful {W : Type} (R : PhilLib.Relation W)
  (P : PhilLib.PublicAnnouncement.Sentence W) : Prop
```

### [`PhilLib.PublicAnnouncement.Persistent`](../PhilLib/Epistemology/PublicAnnouncement.lean#L38)

`def` · The content remains true after any truthful factual announcement.

```lean
PhilLib.PublicAnnouncement.Persistent {W : Type} (R : PhilLib.Relation W)
  (P : PhilLib.PublicAnnouncement.Sentence W) : Prop
```

### [`PhilLib.PublicAnnouncement.PreservesSeriality`](../PhilLib/Epistemology/PublicAnnouncement.lean#L42)

`def` · Every surviving world retains an alternative after any truthful announcement.

```lean
PhilLib.PublicAnnouncement.PreservesSeriality {W : Type} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.PublicAnnouncement.moore`](../PhilLib/Epistemology/PublicAnnouncement.lean#L131)

`def` · The single-agent Moore sentence asserts a fact and ignorance of that fact.

```lean
PhilLib.PublicAnnouncement.moore {W : Type} (p : PhilLib.Intension W) :
  PhilLib.PublicAnnouncement.Sentence W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PublicAnnouncement.moore {W : Type} (p : PhilLib.Intension W) : PhilLib.PublicAnnouncement.Sentence W
```

</details>

### [`PhilLib.PublicAnnouncement.TwoWorlds.indistinguishable`](../PhilLib/Epistemology/PublicAnnouncement.lean#L175)

`def` · The agent considers both coin outcomes possible everywhere.

```lean
PhilLib.PublicAnnouncement.TwoWorlds.indistinguishable : PhilLib.Relation Bool
```

### [`PhilLib.PublicAnnouncement.TwoWorlds.heads`](../PhilLib/Epistemology/PublicAnnouncement.lean#L177)

`def` · The coin shows heads in the true-labeled world.

```lean
PhilLib.PublicAnnouncement.TwoWorlds.heads : PhilLib.Intension Bool
```

### [`PhilLib.PublicAnnouncement.TwoWorlds.ignorant`](../PhilLib/Epistemology/PublicAnnouncement.lean#L179)

`def` · The agent does not know that the coin shows heads.

```lean
PhilLib.PublicAnnouncement.TwoWorlds.ignorant : PhilLib.PublicAnnouncement.Sentence Bool
```

## PhilLib.Epistemology.Regress

[Source](../PhilLib/Epistemology/Regress.lean) · [Guide](EpistemologyP2.md) · [PhilLib.Epistemology.Regress](Audit.md#phillibepistemologyregress) · 14 entries

Nonempty networks of available reasons with terminal basic claims and potentially unbounded alternative defenses.

[12 theorems in this module](Theorems.md#phillibepistemologyregress)

### [`PhilLib.Regress.System`](../PhilLib/Epistemology/Regress.lean#L17)

`structure` · A nonempty network of accessible claims. Only basic claims may stop without a reason.

```lean
PhilLib.Regress.System : Type 1
```

### [`PhilLib.Regress.Chain`](../PhilLib/Epistemology/Regress.lean#L26)

`def` · An endless sequence of responses to challenges.

```lean
PhilLib.Regress.Chain (s : PhilLib.Regress.System) (f : Nat → s.Claim) : Prop
```

### [`PhilLib.Regress.Fresh`](../PhilLib/Epistemology/Regress.lean#L29)

`def` · Each new response differs from every earlier response, including the initial claim.

```lean
PhilLib.Regress.Fresh {X : Type} (f : Nat → X) : Prop
```

### [`PhilLib.Regress.NoBasics`](../PhilLib/Epistemology/Regress.lean#L32)

`def` · No accepted claim has a basic status.

```lean
PhilLib.Regress.NoBasics (s : PhilLib.Regress.System) : Prop
```

### [`PhilLib.Regress.NoRepetition`](../PhilLib/Epistemology/Regress.lean#L35)

`def` · Endless chains with a repeated claim are excluded.

```lean
PhilLib.Regress.NoRepetition (s : PhilLib.Regress.System) : Prop
```

### [`PhilLib.Regress.NoFreshRegress`](../PhilLib/Epistemology/Regress.lean#L38)

`def` · No endless chain offers a different claim at every stage.

```lean
PhilLib.Regress.NoFreshRegress (s : PhilLib.Regress.System) : Prop
```

### [`PhilLib.Regress.Terminating`](../PhilLib/Epistemology/Regress.lean#L41)

`def` · Every sequence of responses must terminate.

```lean
PhilLib.Regress.Terminating (s : PhilLib.Regress.System) : Prop
```

### [`PhilLib.Regress.Rooted`](../PhilLib/Epistemology/Regress.lean#L44)

`inductive` · There is a finite route from this claim to a claim with non-inferential support.

```lean
PhilLib.Regress.Rooted (s : PhilLib.Regress.System) : s.Claim → Prop
```

### [`PhilLib.Regress.Foundations`](../PhilLib/Epistemology/Regress.lean#L49)

`def` · Every claim has at least one finite route to a basic claim.

```lean
PhilLib.Regress.Foundations (s : PhilLib.Regress.System) : Prop
```

### [`PhilLib.Regress.InfiniteDefense`](../PhilLib/Epistemology/Regress.lean#L52)

`def` · Every claim can be defended along an available, endless, nonrepeating sequence.

```lean
PhilLib.Regress.InfiniteDefense (s : PhilLib.Regress.System) : Prop
```

### [`PhilLib.Regress.baseOnly`](../PhilLib/Epistemology/Regress.lean#L93)

`def` · A single, non-inferentially supported belief.

```lean
PhilLib.Regress.baseOnly : PhilLib.Regress.System
```

### [`PhilLib.Regress.branching`](../PhilLib/Epistemology/Regress.lean#L105)

`def` · Every positive number can be defended either by the basic zero or by its successor.

```lean
PhilLib.Regress.branching : PhilLib.Regress.System
```

### [`PhilLib.Regress.circle`](../PhilLib/Epistemology/Regress.lean#L125)

`def` · Two claims answer challenges to each other.

```lean
PhilLib.Regress.circle : PhilLib.Regress.System
```

### [`PhilLib.Regress.ascending`](../PhilLib/Epistemology/Regress.lean#L143)

`def` · Each natural number can be defended by its successor.

```lean
PhilLib.Regress.ascending : PhilLib.Regress.System
```

## PhilLib.Epistemology.Reliability

[Source](../PhilLib/Epistemology/Reliability.lean) · [Guide](EpistemologyP2.md) · [PhilLib.Epistemology.Reliability](Audit.md#phillibepistemologyreliability) · 12 entries

Finite non-inferential process samples, rational cutoffs and justification supervenience on fixed case spaces.

[8 theorems in this module](Theorems.md#phillibepistemologyreliability)

### [`PhilLib.Reliability.Token`](../PhilLib/Epistemology/Reliability.lean#L18)

`structure` · A process token carries features used for classification and the truth value of its output.

```lean
PhilLib.Reliability.Token (F : Type) : Type
```

### [`PhilLib.Reliability.Sample`](../PhilLib/Epistemology/Reliability.lean#L23)

`structure` · An output to assess and a list of other outputs in the reference population.

```lean
PhilLib.Reliability.Sample (F : Type) : Type
```

### [`PhilLib.Reliability.Rate`](../PhilLib/Epistemology/Reliability.lean#L28)

`structure` · A rational threshold or observed success rate, with no assumption of reduced form.

```lean
PhilLib.Reliability.Rate : Type
```

### [`PhilLib.Reliability.Meets`](../PhilLib/Epistemology/Reliability.lean#L35)

`def` · Compare rates without rounding.

```lean
PhilLib.Reliability.Meets (cutoff score : PhilLib.Reliability.Rate) : Prop
```

### [`PhilLib.Reliability.SameRate`](../PhilLib/Epistemology/Reliability.lean#L39)

`def` · Numerical equality of rates allows unequal sample sizes.

```lean
PhilLib.Reliability.SameRate (x y : PhilLib.Reliability.Rate) : Prop
```

### [`PhilLib.Reliability.population`](../PhilLib/Epistemology/Reliability.lean#L44)

`def` · The comparison population always contains the target token.

```lean
PhilLib.Reliability.population {F T : Type} [DecidableEq T] (kind : F → T)
  (s : PhilLib.Reliability.Sample F) : List (PhilLib.Reliability.Token F)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Reliability.population {F T : Type} [DecidableEq T] (kind : F → T) (s : PhilLib.Reliability.Sample F) :
  List (PhilLib.Reliability.Token F)
```

</details>

### [`PhilLib.Reliability.score`](../PhilLib/Epistemology/Reliability.lean#L48)

`def` · The proportion of correct outputs among tokens of the selected type.

```lean
PhilLib.Reliability.score {F T : Type} [DecidableEq T] (kind : F → T)
  (s : PhilLib.Reliability.Sample F) : PhilLib.Reliability.Rate
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Reliability.score {F T : Type} [DecidableEq T] (kind : F → T) (s : PhilLib.Reliability.Sample F) :
  PhilLib.Reliability.Rate
```

</details>

### [`PhilLib.Reliability.Reliable`](../PhilLib/Epistemology/Reliability.lean#L55)

`def` · The simple process criterion uses one cutoff across all samples.

```lean
PhilLib.Reliability.Reliable {F T : Type} [DecidableEq T] (kind : F → T)
  (cutoff : PhilLib.Reliability.Rate) (s : PhilLib.Reliability.Sample F) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Reliability.Reliable {F T : Type} [DecidableEq T] (kind : F → T) (cutoff : PhilLib.Reliability.Rate)
  (s : PhilLib.Reliability.Sample F) : Prop
```

</details>

### [`PhilLib.Reliability.Internal`](../PhilLib/Epistemology/Reliability.lean#L80)

`def` · A verdict supervenes on the selected internal description.

```lean
PhilLib.Reliability.Internal {X B : Type} (base : X → B) (verdict : X → Prop) : Prop
```

### [`PhilLib.Reliability.Diverges`](../PhilLib/Epistemology/Reliability.lean#L83)

`def` · The verdict separates at least one pair of internal duplicates.

```lean
PhilLib.Reliability.Diverges {X B : Type} (base : X → B) (verdict : X → Prop) : Prop
```

### [`PhilLib.Reliability.standard`](../PhilLib/Epistemology/Reliability.lean#L135)

`def` · Three quarters is a test value, with no claim to identify a privileged cutoff.

```lean
PhilLib.Reliability.standard : PhilLib.Reliability.Rate
```

### [`PhilLib.Reliability.environment`](../PhilLib/Epistemology/Reliability.lean#L138)

`def` · The two subjects share internal states but one environment systematically deceives.

```lean
PhilLib.Reliability.environment (ordinary : Bool) : PhilLib.Reliability.Sample Unit
```

## PhilLib.Epistemology.Skepticism

[Source](../PhilLib/Epistemology/Skepticism.lean) · [Guide](EpistemologyP2.md) · [PhilLib.Epistemology.Skepticism](Audit.md#phillibepistemologyskepticism) · 9 entries

Context-sensitive additions to relevance with fixed belief and normal support, applied to the zoo case.

[11 theorems in this module](Theorems.md#phillibepistemologyskepticism)

### [`PhilLib.Skepticism.Policy`](../PhilLib/Epistemology/Skepticism.lean#L20)

`structure` · A base model and additional alternatives made salient by each attribution context.

```lean
PhilLib.Skepticism.Policy (W C : Type) : Type
```

### [`PhilLib.Skepticism.context`](../PhilLib/Epistemology/Skepticism.lean#L25)

`def` · Raising alternatives leaves belief and normal support unchanged.

```lean
PhilLib.Skepticism.context {W C : Type} (s : PhilLib.Skepticism.Policy W C) (c : C) :
  PhilLib.Gettier.Model W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Skepticism.context {W C : Type} (s : PhilLib.Skepticism.Policy W C) (c : C) : PhilLib.Gettier.Model W
```

</details>

### [`PhilLib.Skepticism.Attributed`](../PhilLib/Epistemology/Skepticism.lean#L35)

`def` · An attribution tests the same subject against the indicated context's requirements.

```lean
PhilLib.Skepticism.Attributed {W C : Type} (s : PhilLib.Skepticism.Policy W C) (w : W) (c : C) :
  PhilLib.Epistemology.Analysis W
```

### [`PhilLib.Skepticism.Effective`](../PhilLib/Epistemology/Skepticism.lean#L38)

`def` · Effective alternatives come from either the belief condition or the relevance condition.

```lean
PhilLib.Skepticism.Effective {W C : Type} (s : PhilLib.Skepticism.Policy W C) (w : W) (c : C) :
  PhilLib.Intension W
```

### [`PhilLib.Skepticism.Transfer`](../PhilLib/Epistemology/Skepticism.lean#L42)

`def` · Transfer permits a change of context between the two premises and the conclusion.

```lean
PhilLib.Skepticism.Transfer {W : Type} (a b : PhilLib.Epistemology.Analysis W) : Prop
```

### [`PhilLib.Skepticism.Paddock.policy`](../PhilLib/Epistemology/Skepticism.lean#L94)

`def` · Ordinary attribution ignores disguised mules. Scrutiny adds a painted mule as a rival.

```lean
PhilLib.Skepticism.Paddock.policy : PhilLib.Skepticism.Policy PhilLib.Tracking.Zoo.World Bool
```

### [`PhilLib.Skepticism.Paddock.Admissible`](../PhilLib/Epistemology/Skepticism.lean#L107)

`def` · Knowledge is factive here and includes every valid proposition.

```lean
PhilLib.Skepticism.Paddock.Admissible
  (a : PhilLib.Epistemology.Analysis PhilLib.Tracking.Zoo.World) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Skepticism.Paddock.Admissible (a : PhilLib.Epistemology.Analysis PhilLib.Tracking.Zoo.World) : Prop
```

</details>

### [`PhilLib.Skepticism.Paddock.Ordinary`](../PhilLib/Epistemology/Skepticism.lean#L111)

`def` · The subject knows that the animal is a zebra.

```lean
PhilLib.Skepticism.Paddock.Ordinary
  (a : PhilLib.Epistemology.Analysis PhilLib.Tracking.Zoo.World) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Skepticism.Paddock.Ordinary (a : PhilLib.Epistemology.Analysis PhilLib.Tracking.Zoo.World) : Prop
```

</details>

### [`PhilLib.Skepticism.Paddock.Doubt`](../PhilLib/Epistemology/Skepticism.lean#L114)

`def` · The subject lacks knowledge ruling out the painted-mule hypothesis.

```lean
PhilLib.Skepticism.Paddock.Doubt
  (a : PhilLib.Epistemology.Analysis PhilLib.Tracking.Zoo.World) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Skepticism.Paddock.Doubt (a : PhilLib.Epistemology.Analysis PhilLib.Tracking.Zoo.World) : Prop
```

</details>

## PhilLib.Epistemology.Standards

[Source](../PhilLib/Epistemology/Standards.lean) · [Guide](Alignment.md) · [PhilLib.Epistemology.Standards](Audit.md#phillibepistemologystandards) · 10 entries

When process assessments on belief tokens admit a total propositional verdict determined by evidence.

[7 theorems in this module](Theorems.md#phillibepistemologystandards)

### [`PhilLib.Standards.Bridge`](../PhilLib/Epistemology/Standards.lean#L26)

`structure` · Only listed samples concern an actual token of the given proposition.
The current token reports its truth in this case. The other observations
in its reference population need not concern that same proposition.

```lean
PhilLib.Standards.Bridge (X P M F : Type) : Type
```

### [`PhilLib.Standards.Matches`](../PhilLib/Epistemology/Standards.lean#L34)

`def` · A proposed total verdict agrees with each recorded process assessment.

```lean
PhilLib.Standards.Matches {X P M F T : Type} [DecidableEq T]
  (b : PhilLib.Standards.Bridge X P M F) (kind : F → T) (c : PhilLib.Reliability.Rate)
  (j : X → P → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Standards.Matches {X P M F T : Type} [DecidableEq T] (b : PhilLib.Standards.Bridge X P M F)
  (kind : F → T) (c : PhilLib.Reliability.Rate) (j : X → P → Prop) : Prop
```

</details>

### [`PhilLib.Standards.SplitOn`](../PhilLib/Epistemology/Standards.lean#L39)

`def` · Two assessments of one content give opposite verdicts on duplicates
relative to the chosen description. Taking the identity tests one case.

```lean
PhilLib.Standards.SplitOn {X P M F T B : Type} [DecidableEq T]
  (b : PhilLib.Standards.Bridge X P M F) (kind : F → T) (c : PhilLib.Reliability.Rate)
  (base : X → B) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Standards.SplitOn {X P M F T B : Type} [DecidableEq T] (b : PhilLib.Standards.Bridge X P M F)
  (kind : F → T) (c : PhilLib.Reliability.Rate) (base : X → B) : Prop
```

</details>

### [`PhilLib.Standards.Joint`](../PhilLib/Epistemology/Standards.lean#L44)

`def` · Common realizability of the two constraints on justification.

```lean
PhilLib.Standards.Joint {X P M F T : Type} [DecidableEq T] (kind : F → T)
  (c : PhilLib.Reliability.Rate) (b : PhilLib.Standards.Bridge X P M F) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Standards.Joint {X P M F T : Type} [DecidableEq T] (kind : F → T) (c : PhilLib.Reliability.Rate)
  (b : PhilLib.Standards.Bridge X P M F) : Prop
```

</details>

### [`PhilLib.Standards.Clash`](../PhilLib/Epistemology/Standards.lean#L48)

`def` · The two constraints each admit a verdict, but no verdict satisfies both.

```lean
PhilLib.Standards.Clash {X P M F T : Type} [DecidableEq T] (kind : F → T)
  (c : PhilLib.Reliability.Rate) (b : PhilLib.Standards.Bridge X P M F) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Standards.Clash {X P M F T : Type} [DecidableEq T] (kind : F → T) (c : PhilLib.Reliability.Rate)
  (b : PhilLib.Standards.Bridge X P M F) : Prop
```

</details>

### [`PhilLib.Standards.Stable`](../PhilLib/Epistemology/Standards.lean#L53)

`def` · Agreement of numerical success rates across evidence duplicates, for
each proposition separately. Sample sizes can differ.

```lean
PhilLib.Standards.Stable {X P M F T : Type} [DecidableEq T] (kind : F → T)
  (b : PhilLib.Standards.Bridge X P M F) : Prop
```

### [`PhilLib.Standards.observations`](../PhilLib/Epistemology/Standards.lean#L59)

`def` · Project each listed observation to a sample and to its description-content pair.
The projection can be many-to-one in either direction.

```lean
PhilLib.Standards.observations {X P M F B : Type} (b : PhilLib.Standards.Bridge X P M F)
  (base : X → B) :
  PhilLib.Semantics.Alignment { r // b.token r.fst r.snd.fst r.snd.snd }
    (PhilLib.Reliability.Sample F) (B × P)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Standards.observations {X P M F B : Type} (b : PhilLib.Standards.Bridge X P M F) (base : X → B) :
  PhilLib.Semantics.Alignment
    (@Subtype (Prod X (Prod P (PhilLib.Reliability.Sample F))) fun r =>
      @PhilLib.Standards.Bridge.token X P M F b (@Prod.fst X (Prod P (PhilLib.Reliability.Sample F)) r)
        (@Prod.fst P (PhilLib.Reliability.Sample F) (@Prod.snd X (Prod P (PhilLib.Reliability.Sample F)) r))
        (@Prod.snd P (PhilLib.Reliability.Sample F) (@Prod.snd X (Prod P (PhilLib.Reliability.Sample F)) r)))
    (PhilLib.Reliability.Sample F) (Prod B P)
```

</details>

### [`PhilLib.Standards.paired`](../PhilLib/Epistemology/Standards.lean#L127)

`def` · Two cases, one proposition and one sampled token in each case. Vary
the evidence and the other observations independently of the current truth.

```lean
PhilLib.Standards.paired (e : Bool → Prop)
  (others : Bool → List (PhilLib.Reliability.Token Unit)) :
  PhilLib.Standards.Bridge Bool Unit Unit Unit
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Standards.paired (e : Bool → Prop) (others : Bool → List (PhilLib.Reliability.Token Unit)) :
  PhilLib.Standards.Bridge Bool Unit Unit Unit
```

</details>

### [`PhilLib.Standards.asReport`](../PhilLib/Epistemology/Standards.lean#L158)

`def` · Read the frequency numerically as a report, preserving the unreduced denominator.

```lean
PhilLib.Standards.asReport (r : PhilLib.Reliability.Rate) : PhilLib.Agreement.Rate
```

### [`PhilLib.Standards.asCutoff`](../PhilLib/Epistemology/Standards.lean#L162)

`def` · The same fraction can be a cutoff, without postulating a process sample.

```lean
PhilLib.Standards.asCutoff (r : PhilLib.Agreement.Rate) : PhilLib.Reliability.Rate
```

## PhilLib.Epistemology.Testimony

[Source](../PhilLib/Epistemology/Testimony.lean) · [Guide](EpistemologyCompletion.md) · [PhilLib.Epistemology.Testimony](Audit.md#phillibepistemologytestimony) · 22 entries

Networks track knowledge and propositional justification on a single report content. Separate reason records track prior justification and the particular grounds conveyed.

[19 theorems in this module](Theorems.md#phillibepistemologytestimony)

### [`PhilLib.Testimony.Network`](../PhilLib/Epistemology/Testimony.lean#L20)

`structure` · Nodes are speaker or hearer episodes. Justification here is propositional,
so a speaker may possess reasons without believing the content.

```lean
PhilLib.Testimony.Network (X : Type) : Type
```

### [`PhilLib.Testimony.Necessary`](../PhilLib/Epistemology/Testimony.lean#L33)

`def` · No recipient acquires knowledge based on the report of a nonknower.

```lean
PhilLib.Testimony.Necessary {X : Type} (m : PhilLib.Testimony.Network X) : Prop
```

### [`PhilLib.Testimony.Sufficient`](../PhilLib/Epistemology/Testimony.lean#L38)

`def` · A knowledgeable source, belief on this basis and no undefeated defeater
for the hearer suffice for testimonial knowledge.

```lean
PhilLib.Testimony.Sufficient {X : Type} (m : PhilLib.Testimony.Network X) : Prop
```

### [`PhilLib.Testimony.PriorReasons`](../PhilLib/Epistemology/Testimony.lean#L42)

`def` · The source must already possess justification whenever the hearer does.

```lean
PhilLib.Testimony.PriorReasons {X : Type} (m : PhilLib.Testimony.Network X) : Prop
```

### [`PhilLib.Testimony.Generates`](../PhilLib/Epistemology/Testimony.lean#L46)

`def` · A hearer gains knowledge on the basis of a report by a nonknower.

```lean
PhilLib.Testimony.Generates {X : Type} (m : PhilLib.Testimony.Network X) : Prop
```

### [`PhilLib.Testimony.NewReasons`](../PhilLib/Epistemology/Testimony.lean#L51)

`def` · One report carries a justified belief to a hearer whose source lacks
propositional justification. The model does not record earlier hearer states.

```lean
PhilLib.Testimony.NewReasons {X : Type} (m : PhilLib.Testimony.Network X) : Prop
```

### [`PhilLib.Testimony.ClearEdge`](../PhilLib/Epistemology/Testimony.lean#L84)

`def` · The restricted edge relation includes the no-defeater check on each new recipient.

```lean
PhilLib.Testimony.ClearEdge {X : Type} (m : PhilLib.Testimony.Network X) : PhilLib.Relation X
```

### [`PhilLib.Testimony.exchange`](../PhilLib/Epistemology/Testimony.lean#L94)

`def` · A single report. The source may have available reasons but withhold belief.
Independent inputs determine the source's and hearer's credit for knowing.

```lean
PhilLib.Testimony.exchange (belief reasons source recipient : Prop) :
  PhilLib.Testimony.Network Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Testimony.exchange (belief reasons source recipient : Prop) : PhilLib.Testimony.Network Bool
```

</details>

### [`PhilLib.Testimony.interrupted`](../PhilLib/Epistemology/Testimony.lean#L145)

`def` · Two consecutive reports, with a knowledgeable first and third node.
The middle episode lacks knowledge and passes on what it heard.

```lean
PhilLib.Testimony.interrupted : PhilLib.Testimony.Network (Option Bool)
```

### [`PhilLib.Testimony.along`](../PhilLib/Epistemology/Testimony.lean#L156)

`def` · Pull back a network along an episode map without changing verdicts at mapped episodes.

```lean
PhilLib.Testimony.along {X Y : Type} (m : PhilLib.Testimony.Network X) (f : Y → X) :
  PhilLib.Testimony.Network Y
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Testimony.along {X Y : Type} (m : PhilLib.Testimony.Network X) (f : Y → X) : PhilLib.Testimony.Network Y
```

</details>

### [`PhilLib.Testimony.Live`](../PhilLib/Epistemology/Testimony.lean#L167)

`def` · There is a report and all episodes lack undefeated defeaters.

```lean
PhilLib.Testimony.Live {X : Type} (m : PhilLib.Testimony.Network X) : Prop
```

### [`PhilLib.Testimony.Grounds`](../PhilLib/Epistemology/Testimony.lean#L201)

`structure` · Record whether each episode had prior justification, and the particular
grounds now doing the justifying. Justification requires at least one ground.

```lean
PhilLib.Testimony.Grounds (X R : Type) : Type
```

### [`PhilLib.Testimony.Acquires`](../PhilLib/Epistemology/Testimony.lean#L210)

`def` · A recipient without earlier justification gains it on this report.

```lean
PhilLib.Testimony.Acquires {X R : Type} (m : PhilLib.Testimony.Grounds X R) (x y : X) : Prop
```

### [`PhilLib.Testimony.Fresh`](../PhilLib/Epistemology/Testimony.lean#L214)

`def` · Every recipient who takes up a report starts without justification.

```lean
PhilLib.Testimony.Fresh {X R : Type} (m : PhilLib.Testimony.Grounds X R) : Prop
```

### [`PhilLib.Testimony.Inherits`](../PhilLib/Epistemology/Testimony.lean#L218)

`def` · Each new testimonial justification requires a justified source and includes
all of the actual source grounds, while allowing additional hearer grounds.

```lean
PhilLib.Testimony.Inherits {X R : Type} (m : PhilLib.Testimony.Grounds X R) : Prop
```

### [`PhilLib.Testimony.Generated`](../PhilLib/Epistemology/Testimony.lean#L222)

`def` · A recipient gains justification from a source lacking justification.

```lean
PhilLib.Testimony.Generated {X R : Type} (m : PhilLib.Testimony.Grounds X R) : Prop
```

### [`PhilLib.Testimony.bases`](../PhilLib/Epistemology/Testimony.lean#L242)

`def` · A speaker has one ground if justified. The hearer has either this
ground or a distinct ground, as specified by the second parameter.

```lean
PhilLib.Testimony.bases (source : Prop) (heard : Bool) : PhilLib.Testimony.Grounds Bool Bool
```

### [`PhilLib.Testimony.Reception`](../PhilLib/Epistemology/Testimony.lean#L281)

`structure` · A fixed occasion of accepting testimony, the hearer's grounds and a finite
reference sample for assessing the source's reporting reliability.

```lean
PhilLib.Testimony.Reception : Type
```

### [`PhilLib.Testimony.Presumption`](../PhilLib/Epistemology/Testimony.lean#L289)

`def` · Presumptive entitlement in the absence of undefeated defeaters.

```lean
PhilLib.Testimony.Presumption (u : PhilLib.Testimony.Reception) : Prop
```

### [`PhilLib.Testimony.Reduction`](../PhilLib/Epistemology/Testimony.lean#L292)

`def` · A local positive-reasons test requires strong independent grounds.

```lean
PhilLib.Testimony.Reduction (u : PhilLib.Testimony.Reception) : Prop
```

### [`PhilLib.Testimony.Hybrid`](../PhilLib/Epistemology/Testimony.lean#L296)

`def` · The hybrid combines modest independent support with a performance cutoff.
Two thirds is a test parameter of this reconstruction.

```lean
PhilLib.Testimony.Hybrid (u : PhilLib.Testimony.Reception) : Prop
```

### [`PhilLib.Testimony.occasion`](../PhilLib/Epistemology/Testimony.lean#L300)

`def` · Vary the strength of grounds separately from a one-token sample and defeaters.

```lean
PhilLib.Testimony.occasion (clear strong modest : Prop) (h : strong → modest)
  (reliable : Bool) : PhilLib.Testimony.Reception
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Testimony.occasion (clear strong modest : Prop) (h : strong → modest) (reliable : Bool) :
  PhilLib.Testimony.Reception
```

</details>

## PhilLib.Epistemology.Tracking

[Source](../PhilLib/Epistemology/Tracking.lean) · [Guide](Models.md) · [PhilLib.Epistemology.Tracking](Audit.md#phillibepistemologytracking) · 11 entries

A fixed observation method supplies a perceived world. Sensitivity and adherence use closest worlds. Safety quantifies over a chosen radius. The zoo includes a striped horse and a disguised mule.

[15 theorems in this module](Theorems.md#phillibepistemologytracking)

### [`PhilLib.Tracking.Model`](../PhilLib/Epistemology/Tracking.lean#L17)

`structure` · At world `w`, the observer believes the situation is as it is at `seen w`.

```lean
PhilLib.Tracking.Model (W : Type) : Type
```

### [`PhilLib.Tracking.Believes`](../PhilLib/Epistemology/Tracking.lean#L23)

`def` · Belief is truth at the world presented by the observation method.

```lean
PhilLib.Tracking.Believes {W : Type} (m : PhilLib.Tracking.Model W) (w : W)
  (p : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tracking.Believes {W : Type} (m : PhilLib.Tracking.Model W) (w : W) (p : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Tracking.Sensitive`](../PhilLib/Epistemology/Tracking.lean#L26)

`def` · The subject does not believe p in any of the closest worlds where p is false.

```lean
PhilLib.Tracking.Sensitive {W : Type} (m : PhilLib.Tracking.Model W) (p : PhilLib.Intension W) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tracking.Sensitive {W : Type} (m : PhilLib.Tracking.Model W) (p : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Tracking.Adherent`](../PhilLib/Epistemology/Tracking.lean#L30)

`def` · The subject still believes p in all the closest worlds where it holds.

```lean
PhilLib.Tracking.Adherent {W : Type} (m : PhilLib.Tracking.Model W) (p : PhilLib.Intension W) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tracking.Adherent {W : Type} (m : PhilLib.Tracking.Model W) (p : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Tracking.Tracks`](../PhilLib/Epistemology/Tracking.lean#L34)

`def` · Truth and belief at actuality together with sensitivity and adherence.

```lean
PhilLib.Tracking.Tracks {W : Type} (m : PhilLib.Tracking.Model W) (p : PhilLib.Intension W) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tracking.Tracks {W : Type} (m : PhilLib.Tracking.Model W) (p : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Tracking.Safe`](../PhilLib/Epistemology/Tracking.lean#L38)

`def` · Within radius r, the subject never falsely believes p.

```lean
PhilLib.Tracking.Safe {W : Type} (m : PhilLib.Tracking.Model W) (r : Nat)
  (p : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tracking.Safe {W : Type} (m : PhilLib.Tracking.Model W) (r : Nat) (p : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Tracking.MPClosed`](../PhilLib/Epistemology/Tracking.lean#L42)

`def` · Tracking is closed under modus ponens at the actual world.

```lean
PhilLib.Tracking.MPClosed {W : Type} (m : PhilLib.Tracking.Model W) : Prop
```

### [`PhilLib.Tracking.Zoo.World`](../PhilLib/Epistemology/Tracking.lean#L68)

`inductive` · Four situations distinguished by species and possible disguises.

```lean
PhilLib.Tracking.Zoo.World : Type
```

### [`PhilLib.Tracking.Zoo.scene`](../PhilLib/Epistemology/Tracking.lean#L73)

`def` · The observer recognizes an ordinary mule but misidentifies both disguises. Only the zebra-centered ranking matters.

```lean
PhilLib.Tracking.Zoo.scene : PhilLib.Tracking.Model PhilLib.Tracking.Zoo.World
```

### [`PhilLib.Tracking.Zoo.isZebra`](../PhilLib/Epistemology/Tracking.lean#L85)

`def` · Only the genuine zebra satisfies the species claim.

```lean
PhilLib.Tracking.Zoo.isZebra : PhilLib.Intension PhilLib.Tracking.Zoo.World
```

### [`PhilLib.Tracking.Zoo.notPaintedMule`](../PhilLib/Epistemology/Tracking.lean#L87)

`def` · The animal is not the disguised mule.

```lean
PhilLib.Tracking.Zoo.notPaintedMule : PhilLib.Intension PhilLib.Tracking.Zoo.World
```

## PhilLib.Epistemology.Transmission

[Source](../PhilLib/Epistemology/Transmission.lean) · [Guide](KnowledgeDepth.md) · [PhilLib.Epistemology.Transmission](Audit.md#phillibepistemologytransmission) · 6 entries

Vary the location of the required knower and the number of speaker grounds retained by the hearer.

[8 theorems in this module](Theorems.md#phillibepistemologytransmission)

### [`PhilLib.Testimony.UpstreamSource`](../PhilLib/Epistemology/Transmission.lean#L17)

`def` · Every report yielding knowledge has a knowledgeable source on its route.
On cyclic networks reachability alone does not ensure temporal priority.

```lean
PhilLib.Testimony.UpstreamSource {X : Type} (m : PhilLib.Testimony.Network X) : Prop
```

### [`PhilLib.Testimony.PriorSource`](../PhilLib/Epistemology/Transmission.lean#L22)

`def` · Strict priority excludes a return route from the recipient to the source.

```lean
PhilLib.Testimony.PriorSource {X : Type} (m : PhilLib.Testimony.Network X) : Prop
```

### [`PhilLib.Testimony.AcyclicReports`](../PhilLib/Epistemology/Transmission.lean#L28)

`def` · No positive-length chain returns to its starting episode.

```lean
PhilLib.Testimony.AcyclicReports {X : Type} (m : PhilLib.Testimony.Network X) : Prop
```

### [`PhilLib.Testimony.circular`](../PhilLib/Epistemology/Transmission.lean#L48)

`def` · A two-way exchange in which only the second participant knows.

```lean
PhilLib.Testimony.circular : PhilLib.Testimony.Network Bool
```

### [`PhilLib.Testimony.NoRelay`](../PhilLib/Epistemology/Transmission.lean#L76)

`def` · A speaker never occupies the hearer position of an earlier exchange.

```lean
PhilLib.Testimony.NoRelay {X : Type} (m : PhilLib.Testimony.Network X) : Prop
```

### [`PhilLib.Testimony.Shared`](../PhilLib/Epistemology/Transmission.lean#L104)

`def` · At least one of the speaker's grounds figures among those of the recipient.

```lean
PhilLib.Testimony.Shared {X R : Type} (m : PhilLib.Testimony.Grounds X R) : Prop
```

## PhilLib.Epistemology.Virtue

[Source](../PhilLib/Epistemology/Virtue.lean) · [Guide](EpistemologyCompletion.md) · [PhilLib.Epistemology.Virtue](Audit.md#phillibepistemologyvirtue) · 12 entries

A fixed basis, a strong normal-case competence test and an explanatory graph distinguish success, ability and credit.

[12 theorems in this module](Theorems.md#phillibepistemologyvirtue)

### [`PhilLib.Virtue.Performance`](../PhilLib/Epistemology/Virtue.lean#L22)

`structure` · A performance and its explanatory history. At least one case is normal.
The same proposition and method are used throughout.

```lean
PhilLib.Virtue.Performance (W E : Type) : Type
```

### [`PhilLib.Virtue.Accurate`](../PhilLib/Epistemology/Virtue.lean#L34)

`def` · The actual belief is true.

```lean
PhilLib.Virtue.Accurate {W E : Type} (a : PhilLib.Virtue.Performance W E) : Prop
```

### [`PhilLib.Virtue.Adroit`](../PhilLib/Epistemology/Virtue.lean#L38)

`def` · This strong competence test requires a manifested ability whose outputs
on the same basis in normal cases are always true.

```lean
PhilLib.Virtue.Adroit {W E : Type} (a : PhilLib.Virtue.Performance W E) : Prop
```

### [`PhilLib.Virtue.Credit`](../PhilLib/Epistemology/Virtue.lean#L42)

`def` · The explanatory history credits the ability for the successful outcome.

```lean
PhilLib.Virtue.Credit {W E : Type} (a : PhilLib.Virtue.Performance W E) : Prop
```

### [`PhilLib.Virtue.Apt`](../PhilLib/Epistemology/Virtue.lean#L45)

`def` · Sosa's aptness with a graph supplying the explanatory component.

```lean
PhilLib.Virtue.Apt {W E : Type} (a : PhilLib.Virtue.Performance W E) : Prop
```

### [`PhilLib.Virtue.SafeAt`](../PhilLib/Epistemology/Virtue.lean#L48)

`def` · Safety uses all sufficiently close cases under the same observation method.

```lean
PhilLib.Virtue.SafeAt {W E : Type} (r : Nat) (a : PhilLib.Virtue.Performance W E) : Prop
```

### [`PhilLib.Virtue.AntiLuck`](../PhilLib/Epistemology/Virtue.lean#L51)

`def` · Combining aptness with a nearby-error exclusion.

```lean
PhilLib.Virtue.AntiLuck {W E : Type} (r : Nat) (a : PhilLib.Virtue.Performance W E) : Prop
```

### [`PhilLib.Virtue.LinkNode`](../PhilLib/Epistemology/Virtue.lean#L92)

`inductive` · A skill, its initial product, an intervening correction and the success.

```lean
PhilLib.Virtue.LinkNode : Type
```

### [`PhilLib.Virtue.creditGraph`](../PhilLib/Epistemology/Virtue.lean#L100)

`def` · The intervention explains success in the rescue case. The product of
skill reaches the success directly only in the unrescued case.

```lean
PhilLib.Virtue.creditGraph (rescued : Bool) : PhilLib.Relation PhilLib.Virtue.LinkNode
```

### [`PhilLib.Virtue.trial`](../PhilLib/Epistemology/Virtue.lean#L106)

`def` · Only the actual world is normal. Both worlds are nearby. A fragile method
indiscriminately reports the positive case in both worlds.

```lean
PhilLib.Virtue.trial (fragile rescued : Bool) :
  PhilLib.Virtue.Performance Bool PhilLib.Virtue.LinkNode
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Virtue.trial (fragile rescued : Bool) : PhilLib.Virtue.Performance Bool PhilLib.Virtue.LinkNode
```

</details>

### [`PhilLib.Virtue.adverse`](../PhilLib/Epistemology/Virtue.lean#L122)

`def` · In adverse surroundings a method may still manifest an ability yet err.

```lean
PhilLib.Virtue.adverse (ability : Prop) :
  PhilLib.Virtue.Performance Bool PhilLib.Virtue.LinkNode
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Virtue.adverse (ability : Prop) : PhilLib.Virtue.Performance Bool PhilLib.Virtue.LinkNode
```

</details>

### [`PhilLib.Virtue.Reflective`](../PhilLib/Epistemology/Virtue.lean#L191)

`def` · Require an apt second-order assessment of the aptness of a first-order belief.

```lean
PhilLib.Virtue.Reflective {W E : Type} (a b : PhilLib.Virtue.Performance W E) : Prop
```

## PhilLib.Ethics.Alternatives

[Source](../PhilLib/Ethics/Alternatives.lean) · [Guide](Interactions.md) · [PhilLib.Ethics.Alternatives](Audit.md#phillibethicsalternatives) · 12 entries

A binary decision varies under a fixed controller policy. Alternative possibilities concern final actions, and responsibility is an independent attribution rule.

[11 theorems in this module](Theorems.md#phillibethicsalternatives)

### [`PhilLib.Agency.Situation`](../PhilLib/Ethics/Alternatives.lean#L59)

`structure` · A binary decision and a controller that may override either choice.

```lean
PhilLib.Agency.Situation : Type
```

### [`PhilLib.Agency.result`](../PhilLib/Ethics/Alternatives.lean#L64)

`def` · The action after applying any override to the proposed decision.

```lean
PhilLib.Agency.result (s : PhilLib.Agency.Situation) (decision : Bool) : Bool
```

### [`PhilLib.Agency.Unblocked`](../PhilLib/Ethics/Alternatives.lean#L68)

`def` · The controller does not intervene on the actual decision.

```lean
PhilLib.Agency.Unblocked (s : PhilLib.Agency.Situation) : Prop
```

### [`PhilLib.Agency.Alternative`](../PhilLib/Ethics/Alternatives.lean#L71)

`def` · Some possible decision would change the final action.

```lean
PhilLib.Agency.Alternative (s : PhilLib.Agency.Situation) : Prop
```

### [`PhilLib.Agency.openChoice`](../PhilLib/Ethics/Alternatives.lean#L75)

`def` · An agent chooses true with no controller intervention on either branch.

```lean
PhilLib.Agency.openChoice : PhilLib.Agency.Situation
```

### [`PhilLib.Agency.standby`](../PhilLib/Ethics/Alternatives.lean#L78)

`def` · The controller acts only if the agent would decide against the preferred outcome.

```lean
PhilLib.Agency.standby : PhilLib.Agency.Situation
```

### [`PhilLib.Agency.Attribution`](../PhilLib/Ethics/Alternatives.lean#L97)

`abbrev` · A rule assigning responsibility to an agent in a situation.

```lean
PhilLib.Agency.Attribution : Type
```

### [`PhilLib.Agency.PAP`](../PhilLib/Ethics/Alternatives.lean#L100)

`def` · The principle of alternate possibilities in this action-based interpretation.

```lean
PhilLib.Agency.PAP (responsible : PhilLib.Agency.Attribution) : Prop
```

### [`PhilLib.Agency.ActualSuffices`](../PhilLib/Ethics/Alternatives.lean#L103)

`def` · An explicit, disputable sufficiency principle holding other eligibility conditions fixed.

```lean
PhilLib.Agency.ActualSuffices (responsible : PhilLib.Agency.Attribution) : Prop
```

### [`PhilLib.Agency.monitored`](../PhilLib/Ethics/Alternatives.lean#L127)

`def` · Black receives an advance indication of how Jones would decide if left alone.
A positive alarm prompts an effective intervention before the final choice.

```lean
PhilLib.Agency.monitored (alarm : Bool → Bool) : PhilLib.Agency.Situation
```

### [`PhilLib.Agency.SameResponsibility`](../PhilLib/Ethics/Alternatives.lean#L139)

`def` · An attribution is unchanged when a standby device is added without
altering the agent's actual grounds. This is a local evaluative premise.

```lean
PhilLib.Agency.SameResponsibility (r : PhilLib.Agency.Attribution) : Prop
```

### [`PhilLib.Agency.RouteAlternative`](../PhilLib/Ethics/Alternatives.lean#L152)

`def` · A more fine-grained test can count a change in the causal route as an
alternative even when it leaves the final action unchanged.

```lean
PhilLib.Agency.RouteAlternative (s : PhilLib.Agency.Situation) : Prop
```

## PhilLib.Ethics.Character

[Source](../PhilLib/Ethics/Character.lean) · [Guide](Agency.md) · [PhilLib.Ethics.Character](Audit.md#phillibethicscharacter) · 4 entries

Profiles of outward conduct, understanding and motivation over a range of circumstances.

[3 theorems in this module](Theorems.md#phillibethicscharacter)

### [`PhilLib.Character.Profile`](../PhilLib/Ethics/Character.lean#L12)

`structure` · Responses in a chosen range of circumstances.

```lean
PhilLib.Character.Profile (C : Type) : Type
```

### [`PhilLib.Character.Conforms`](../PhilLib/Ethics/Character.lean#L18)

`def` · Outward conformity in the sample.

```lean
PhilLib.Character.Conforms {C : Type} (seen : C → Prop) (p : PhilLib.Character.Profile C) : Prop
```

### [`PhilLib.Character.ActsWell`](../PhilLib/Ethics/Character.lean#L21)

`def` · A well-motivated performance in a particular circumstance.

```lean
PhilLib.Character.ActsWell {C : Type} (p : PhilLib.Character.Profile C) (c : C) : Prop
```

### [`PhilLib.Character.Disposed`](../PhilLib/Ethics/Character.lean#L24)

`def` · A disposition extending to all represented circumstances.

```lean
PhilLib.Character.Disposed {C : Type} (p : PhilLib.Character.Profile C) : Prop
```

## PhilLib.Ethics.CodeCost

[Source](../PhilLib/Ethics/CodeCost.lean) · [Guide](PracticeDepth.md) · [PhilLib.Ethics.CodeCost](Audit.md#phillibethicscodecost) · 4 entries

Two-context rules with a cost for teaching the code.

[6 theorems in this module](Theorems.md#phillibethicscodecost)

### [`PhilLib.Consequences.Net`](../PhilLib/Ethics/CodeCost.lean#L15)

`def` · Weak optimality after charging the whole code.

```lean
PhilLib.Consequences.Net {A : Type} (available : PhilLib.Consequences.Code A → Prop)
  (u v : A → Nat) (cost : PhilLib.Consequences.Code A → Nat) (r : PhilLib.Consequences.Code A) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Consequences.Net {A : Type} (available : PhilLib.Consequences.Code A → Prop) (u v : A → Nat)
  (cost : PhilLib.Consequences.Code A → Nat) (r : PhilLib.Consequences.Code A) : Prop
```

</details>

### [`PhilLib.Consequences.LocalNet`](../PhilLib/Ethics/CodeCost.lean#L33)

`def` · Best action in a single context after its own implementation charge.

```lean
PhilLib.Consequences.LocalNet {A : Type} (u cost : A → Nat) (a : A) : Prop
```

### [`PhilLib.Consequences.teach`](../PhilLib/Ethics/CodeCost.lean#L60)

`def` · A surcharge for distinguishing contexts. Every pair remains feasible.

```lean
PhilLib.Consequences.teach (fee : Nat) (r : PhilLib.Consequences.Code Bool) : Nat
```

### [`PhilLib.Consequences.Curriculum`](../PhilLib/Ethics/CodeCost.lean#L63)

`def` · Acting differently earns two units in one context and three in the other.

```lean
PhilLib.Consequences.Curriculum (fee : Nat) (r : PhilLib.Consequences.Code Bool) : Prop
```

## PhilLib.Ethics.Complaints

[Source](../PhilLib/Ethics/Complaints.lean) · [Guide](Agency.md) · [PhilLib.Ethics.Complaints](Audit.md#phillibethicscomplaints) · 7 entries

Individual objections to principles ordered by natural strength, with an explicit stronger-than-all defeat test.

[8 theorems in this module](Theorems.md#phillibethicscomplaints)

### [`PhilLib.Complaints.Reject`](../PhilLib/Ethics/Complaints.lean#L12)

`def` · A person objects more strongly than anyone could to an alternative.

```lean
PhilLib.Complaints.Reject {A I : Type} (c : A → I → Nat) (a : A) : Prop
```

### [`PhilLib.Complaints.Accept`](../PhilLib/Ethics/Complaints.lean#L16)

`def` · No individual objection defeats the proposal.

```lean
PhilLib.Complaints.Accept {A I : Type} (c : A → I → Nat) (a : A) : Prop
```

### [`PhilLib.Complaints.Pair`](../PhilLib/Ethics/Complaints.lean#L38)

`abbrev` · Two persons' complaints, lower is better.

```lean
PhilLib.Complaints.Pair : Type
```

### [`PhilLib.Complaints.SumBetter`](../PhilLib/Ethics/Complaints.lean#L41)

`def` · Minimize the sum of two burdens.

```lean
PhilLib.Complaints.SumBetter (a b : PhilLib.Complaints.Pair) : Prop
```

### [`PhilLib.Complaints.MaxBetter`](../PhilLib/Ethics/Complaints.lean#L44)

`def` · Minimize the greater individual burden.

```lean
PhilLib.Complaints.MaxBetter (a b : PhilLib.Complaints.Pair) : Prop
```

### [`PhilLib.Complaints.welfare`](../PhilLib/Ethics/Complaints.lean#L68)

`def` · Compare complaints to a welfare scale with a fixed per-person reference.
The bound ensures that natural subtraction represents exact differences.

```lean
PhilLib.Complaints.welfare {A : Type} (c : A → Bool → Nat) (bound : Nat) (a : A) : Nat
```

### [`PhilLib.Complaints.burden`](../PhilLib/Ethics/Complaints.lean#L87)

`def` · The same two principles and two persons as in the ranking reversal.

```lean
PhilLib.Complaints.burden (concentrate person : Bool) : Nat
```

## PhilLib.Ethics.Consequences

[Source](../PhilLib/Ethics/Consequences.lean) · [Guide](Agency.md) · [PhilLib.Ethics.Consequences](Audit.md#phillibethicsconsequences) · 8 entries

A fixed menu, deterministic consequences, equally weighted pairs of contexts and population-valued outcomes.

[7 theorems in this module](Theorems.md#phillibethicsconsequences)

### [`PhilLib.Consequences.Best`](../PhilLib/Ethics/Consequences.lean#L13)

`def` · Every act in the domain is feasible. Ties at the maximum are permitted.

```lean
PhilLib.Consequences.Best {A : Type} (score : A → Nat) (a : A) : Prop
```

### [`PhilLib.Consequences.Act`](../PhilLib/Ethics/Consequences.lean#L16)

`def` · The act passes if its outcome maximizes value over the feasible menu.

```lean
PhilLib.Consequences.Act {A O : Type} (out : A → O) (value : O → Nat) (a : A) : Prop
```

### [`PhilLib.Consequences.Extensional`](../PhilLib/Ethics/Consequences.lean#L19)

`def` · Permission depends only on what the act brings about.

```lean
PhilLib.Consequences.Extensional {A O : Type} (out : A → O) (permit : A → Prop) : Prop
```

### [`PhilLib.Consequences.Code`](../PhilLib/Ethics/Consequences.lean#L54)

`abbrev` · A rule recommends one act in each of two contexts.

```lean
PhilLib.Consequences.Code (A : Type) : Type
```

### [`PhilLib.Consequences.score`](../PhilLib/Ethics/Consequences.lean#L57)

`def` · Actual value of complying in both contexts, with equal weight.

```lean
PhilLib.Consequences.score {A : Type} (u v : A → Nat) (r : PhilLib.Consequences.Code A) : Nat
```

### [`PhilLib.Consequences.Optimal`](../PhilLib/Ethics/Consequences.lean#L60)

`def` · A rule evaluated against a specified set of available codes.

```lean
PhilLib.Consequences.Optimal {A : Type} (available : PhilLib.Consequences.Code A → Prop)
  (u v : A → Nat) (r : PhilLib.Consequences.Code A) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Consequences.Optimal {A : Type} (available : PhilLib.Consequences.Code A → Prop) (u v : A → Nat)
  (r : PhilLib.Consequences.Code A) : Prop
```

</details>

### [`PhilLib.Consequences.Unbeaten`](../PhilLib/Ethics/Consequences.lean#L96)

`def` · Evaluate an act by the absence of any strictly better alternative.

```lean
PhilLib.Consequences.Unbeaten {A : Type} (out : A → PhilLib.Population.Population)
  (better : PhilLib.Population.Population → PhilLib.Population.Population → Prop) (a : A) : Prop
```

### [`PhilLib.Consequences.menu`](../PhilLib/Ethics/Consequences.lean#L116)

`def` · The menu consists of one small population and its extension by a positive life.

```lean
PhilLib.Consequences.menu (add : Bool) : PhilLib.Population.Population
```

## PhilLib.Ethics.Control

[Source](../PhilLib/Ethics/Control.lean) · [Guide](PracticeDepth.md) · [PhilLib.Ethics.Control](Audit.md#phillibethicscontrol) · 4 entries

Distinguish attainable outcomes from choices that secure the requirement.

[5 theorems in this module](Theorems.md#phillibethicscontrol)

### [`PhilLib.Deontic.Options`](../PhilLib/Ethics/Control.lean#L15)

`abbrev` · Available actions and their possible outcomes, indexed by the initial point.

```lean
PhilLib.Deontic.Options (W A : Type) : Type
```

### [`PhilLib.Deontic.possible`](../PhilLib/Ethics/Control.lean#L18)

`def` · The union of the outcome sets of available choices.

```lean
PhilLib.Deontic.possible {A W : Type} (out : PhilLib.Deontic.Options W A) : PhilLib.Relation W
```

### [`PhilLib.Deontic.Ensure`](../PhilLib/Ethics/Control.lean#L21)

`def` · A nonempty choice cell all of whose possible outcomes meet the requirement.

```lean
PhilLib.Deontic.Ensure {A W : Type} (out : PhilLib.Deontic.Options W A) (w : W)
  (p : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Deontic.Ensure {A W : Type} (out : PhilLib.Deontic.Options W A) (w : W) (p : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Deontic.OughtControl`](../PhilLib/Ethics/Control.lean#L25)

`def` · Every duty can be guaranteed by the agent.

```lean
PhilLib.Deontic.OughtControl {A W : Type} (out : PhilLib.Deontic.Options W A)
  (ideal : PhilLib.Relation W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Deontic.OughtControl {A W : Type} (out : PhilLib.Deontic.Options W A) (ideal : PhilLib.Relation W) :
  Prop
```

</details>

## PhilLib.Ethics.Dilemmas

[Source](../PhilLib/Ethics/Dilemmas.lean) · [Guide](Interactions.md) · [PhilLib.Ethics.Dilemmas](Audit.md#phillibethicsdilemmas) · 6 entries

One model relates ideal successors to feasible successors. A second uses arbitrary obligation predicates over feasible actions to compare ability, agglomeration and dilemmas on two actions.

[8 theorems in this module](Theorems.md#phillibethicsdilemmas)

### [`PhilLib.Deontic.OughtImpliesCan`](../PhilLib/Ethics/Dilemmas.lean#L19)

`def` · Every ideal requirement is met in some feasible alternative.

```lean
PhilLib.Deontic.OughtImpliesCan {W : Type} (feasible ideal : PhilLib.Relation W) : Prop
```

### [`PhilLib.Deontic.SharedSuccessor`](../PhilLib/Ethics/Dilemmas.lean#L23)

`def` · Every world admits at least one alternative both feasible and ideal.

```lean
PhilLib.Deontic.SharedSuccessor {W : Type} (feasible ideal : PhilLib.Relation W) : Prop
```

### [`PhilLib.Deontic.Code`](../PhilLib/Ethics/Dilemmas.lean#L70)

`abbrev` · A predicate selecting obligatory properties of actions.

```lean
PhilLib.Deontic.Code (A : Type) : Type
```

### [`PhilLib.Deontic.Can`](../PhilLib/Ethics/Dilemmas.lean#L74)

`def` · Each duty can be fulfilled by at least one action.

```lean
PhilLib.Deontic.Can {A : Type} (O : PhilLib.Deontic.Code A) : Prop
```

### [`PhilLib.Deontic.Agglomerates`](../PhilLib/Ethics/Dilemmas.lean#L77)

`def` · Conjoining two duties yields another duty.

```lean
PhilLib.Deontic.Agglomerates {A : Type} (O : PhilLib.Deontic.Code A) : Prop
```

### [`PhilLib.Deontic.Dilemma`](../PhilLib/Ethics/Dilemmas.lean#L81)

`def` · Two individually possible obligations have no joint realization.

```lean
PhilLib.Deontic.Dilemma {A : Type} (O : PhilLib.Deontic.Code A) : Prop
```

## PhilLib.Ethics.Distribution

[Source](../PhilLib/Ethics/Distribution.lean) · [Guide](Welfare.md) · [PhilLib.Ethics.Distribution](Audit.md#phillibethicsdistribution) · 18 entries

Two identified individuals receive nonnegative integer welfare levels on a common scale. Comparisons include Pareto, total welfare, maximin, leximin and diminishing marginal weights on bounded scales.

[13 theorems in this module](Theorems.md#phillibethicsdistribution)

### [`PhilLib.Distribution.Allocation`](../PhilLib/Ethics/Distribution.lean#L17)

`abbrev` · A pair of nonnegative integer welfare levels for two people.

```lean
PhilLib.Distribution.Allocation : Type
```

### [`PhilLib.Distribution.Pair`](../PhilLib/Ethics/Distribution.lean#L19)

`abbrev` · An ordered comparison of two allocations.

```lean
PhilLib.Distribution.Pair : Type
```

### [`PhilLib.Distribution.worst`](../PhilLib/Ethics/Distribution.lean#L22)

`def` · Welfare of the worse-off person.

```lean
PhilLib.Distribution.worst (x : PhilLib.Distribution.Allocation) : Nat
```

### [`PhilLib.Distribution.best`](../PhilLib/Ethics/Distribution.lean#L24)

`def` · Welfare of the better-off person.

```lean
PhilLib.Distribution.best (x : PhilLib.Distribution.Allocation) : Nat
```

### [`PhilLib.Distribution.sum`](../PhilLib/Ethics/Distribution.lean#L26)

`def` · The combined welfare of both people.

```lean
PhilLib.Distribution.sum (x : PhilLib.Distribution.Allocation) : Nat
```

### [`PhilLib.Distribution.Pareto`](../PhilLib/Ethics/Distribution.lean#L29)

`def` · A weak gain for both persons and a strict gain for at least one.

```lean
PhilLib.Distribution.Pareto (x y : PhilLib.Distribution.Allocation) : Prop
```

### [`PhilLib.Distribution.Total`](../PhilLib/Ethics/Distribution.lean#L33)

`def` · Strict preference for the allocation with greater total welfare.

```lean
PhilLib.Distribution.Total (x y : PhilLib.Distribution.Allocation) : Prop
```

### [`PhilLib.Distribution.Maximin`](../PhilLib/Ethics/Distribution.lean#L35)

`def` · Strict preference for higher welfare of the worse-off person.

```lean
PhilLib.Distribution.Maximin (x y : PhilLib.Distribution.Allocation) : Prop
```

### [`PhilLib.Distribution.Leximin`](../PhilLib/Ethics/Distribution.lean#L37)

`def` · First compare the minimum welfare, breaking ties by the maximum.

```lean
PhilLib.Distribution.Leximin (x y : PhilLib.Distribution.Allocation) : Prop
```

### [`PhilLib.Distribution.prefers`](../PhilLib/Ethics/Distribution.lean#L41)

`def` · Read a strict comparison as a position on ordered pairs of allocations.

```lean
PhilLib.Distribution.prefers
  (r : PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation)
  (p : PhilLib.Distribution.Pair) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Distribution.prefers (r : PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation)
  (p : PhilLib.Distribution.Pair) : Prop
```

</details>

### [`PhilLib.Distribution.PigouDalton`](../PhilLib/Ethics/Distribution.lean#L91)

`def` · At a fixed total, any higher minimum must be strictly preferred,
even when the identities of the two ranks change.

```lean
PhilLib.Distribution.PigouDalton
  (r : PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Distribution.PigouDalton (r : PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation) : Prop
```

</details>

### [`PhilLib.Distribution.SumIndifference`](../PhilLib/Ethics/Distribution.lean#L95)

`def` · The rule never ranks one equal-total allocation strictly above another.

```lean
PhilLib.Distribution.SumIndifference
  (r : PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Distribution.SumIndifference (r : PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation) :
  Prop
```

</details>

### [`PhilLib.Distribution.Scale`](../PhilLib/Ethics/Distribution.lean#L116)

`abbrev` · Each score is strictly increasing on levels zero through n.

```lean
PhilLib.Distribution.Scale (n : Nat) : Type
```

### [`PhilLib.Distribution.Additive`](../PhilLib/Ethics/Distribution.lean#L120)

`def` · Rank allocations by the sum of individually transformed welfare levels.

```lean
PhilLib.Distribution.Additive (f : Nat → Nat) (x y : PhilLib.Distribution.Allocation) : Prop
```

### [`PhilLib.Distribution.Diminishing`](../PhilLib/Ethics/Distribution.lean#L124)

`def` · Discrete strict concavity on the admissible interval.

```lean
PhilLib.Distribution.Diminishing (n : Nat) (f : Nat → Nat) : Prop
```

### [`PhilLib.Distribution.UnitTransfers`](../PhilLib/Ethics/Distribution.lean#L128)

`def` · A one-unit transfer from j+1 to i preserves ranks when i is below j.

```lean
PhilLib.Distribution.UnitTransfers (n : Nat)
  (r : PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation) : Prop
```

### [`PhilLib.Distribution.priority`](../PhilLib/Ethics/Distribution.lean#L148)

`def` · Marginal values of the five steps are 5, 4, 3, 2 and 1.

```lean
PhilLib.Distribution.priority : PhilLib.Distribution.Scale 5
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Distribution.priority :
  PhilLib.Distribution.Scale (@OfNat.ofNat Nat (nat_lit 5) (instOfNatNat (nat_lit 5)))
```

</details>

### [`PhilLib.Distribution.Bounded`](../PhilLib/Ethics/Distribution.lean#L162)

`abbrev` · Allocations in which each welfare level is at most five.

```lean
PhilLib.Distribution.Bounded : Type
```

## PhilLib.Ethics.DoubleEffect

[Source](../PhilLib/Ethics/DoubleEffect.lean) · [Guide](Agency.md) · [PhilLib.Ethics.DoubleEffect](Audit.md#phillibethicsdoubleeffect) · 5 entries

An eligible act with a good aim and a foreseen harm, assessed for proportionality and both planned and causal mediation.

[5 theorems in this module](Theorems.md#phillibethicsdoubleeffect)

### [`PhilLib.DoubleEffect.Case`](../PhilLib/Ethics/DoubleEffect.lean#L12)

`structure` · A good aim and a distinct foreseen harm of the same act.

```lean
PhilLib.DoubleEffect.Case (D : Type) : Type
```

### [`PhilLib.DoubleEffect.Side`](../PhilLib/Ethics/DoubleEffect.lean#L24)

`def` · The harm lies outside the agent's adopted plan.

```lean
PhilLib.DoubleEffect.Side {D : Type} (m : PhilLib.DoubleEffect.Case D) : Prop
```

### [`PhilLib.DoubleEffect.Direct`](../PhilLib/Ethics/DoubleEffect.lean#L27)

`def` · The harm does not causally mediate production of the good.

```lean
PhilLib.DoubleEffect.Direct {D : Type} (m : PhilLib.DoubleEffect.Case D) : Prop
```

### [`PhilLib.DoubleEffect.Permitted`](../PhilLib/Ethics/DoubleEffect.lean#L30)

`def` · A four-clause test for this class of foreseen side effects.

```lean
PhilLib.DoubleEffect.Permitted {D : Type} (m : PhilLib.DoubleEffect.Case D) : Prop
```

### [`PhilLib.DoubleEffect.routes`](../PhilLib/Ethics/DoubleEffect.lean#L46)

`def` · The agent aims at true and foresees false. Vary the planned and actual routes.

```lean
PhilLib.DoubleEffect.routes (adopt via adequate : Prop) : PhilLib.DoubleEffect.Case Bool
```

## PhilLib.Ethics.Involvement

[Source](../PhilLib/Ethics/Involvement.lean) · [Guide](PracticeDepth.md) · [PhilLib.Ethics.Involvement](Audit.md#phillibethicsinvolvement) · 4 entries

Victims can be involved more than once in the same action. Deliberate use and contribution to harm are indexed by episode.

[6 theorems in this module](Theorems.md#phillibethicsinvolvement)

### [`PhilLib.DoubleEffect.Involvement`](../PhilLib/Ethics/Involvement.lean#L18)

`structure` · The episodes in E are actual involvements. A strategic role requires
that the agent deliberately use this person's involvement as such in the
pursuit of the purpose. Contribution concerns this person's injury.

```lean
PhilLib.DoubleEffect.Involvement (D V E : Type) : Type
```

### [`PhilLib.DoubleEffect.DirectAgency`](../PhilLib/Ethics/Involvement.lean#L26)

`def` · Some deliberate involvement contributes to the harm to that victim.

```lean
PhilLib.DoubleEffect.DirectAgency {D V E : Type} (m : PhilLib.DoubleEffect.Involvement D V E) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.DoubleEffect.DirectAgency {D V E : Type} (m : PhilLib.DoubleEffect.Involvement D V E) : Prop
```

</details>

### [`PhilLib.DoubleEffect.CommonVictim`](../PhilLib/Ethics/Involvement.lean#L30)

`def` · A coarser account only asks for a common victim.

```lean
PhilLib.DoubleEffect.CommonVictim {D V E : Type} (m : PhilLib.DoubleEffect.Involvement D V E) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.DoubleEffect.CommonVictim {D V E : Type} (m : PhilLib.DoubleEffect.Involvement D V E) : Prop
```

</details>

### [`PhilLib.DoubleEffect.episodes`](../PhilLib/Ethics/Involvement.lean#L48)

`def` · The same person participates twice. Only the first involvement is
strategic. Vary which causes the injury and whether the injury helps
produce the benefit. Neither route adopts the injury as a means.

```lean
PhilLib.DoubleEffect.episodes (injuryAtFirst via : Prop) :
  PhilLib.DoubleEffect.Involvement Bool Unit Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.DoubleEffect.episodes (injuryAtFirst via : Prop) : PhilLib.DoubleEffect.Involvement Bool Unit Bool
```

</details>

## PhilLib.Ethics.LiberalParadox

[Source](../PhilLib/Ethics/LiberalParadox.lean) · [Guide](Welfare.md) · [PhilLib.Ethics.LiberalParadox](Audit.md#phillibethicsliberalparadox) · 6 entries

One two-person, three-alternative reading profile gives each person decisiveness on a specified pair. Strict social orders witness pairwise compatibility of unanimity and the two rights.

[3 theorems in this module](Theorems.md#phillibethicsliberalparadox)

### [`PhilLib.SocialChoice.Sen.Unanimous`](../PhilLib/Ethics/LiberalParadox.lean#L20)

`def` · The social comparison respects every unanimous strict preference.

```lean
PhilLib.SocialChoice.Sen.Unanimous {A : Type} (p q r : PhilLib.SocialChoice.Preference A) : Prop
```

### [`PhilLib.SocialChoice.Sen.Decisive`](../PhilLib/Ethics/LiberalParadox.lean#L24)

`def` · The holder of a right is decisive in either direction on this pair.

```lean
PhilLib.SocialChoice.Sen.Decisive {A : Type} (p : PhilLib.SocialChoice.Preference A) (x y : A)
  (r : PhilLib.SocialChoice.Preference A) : Prop
```

### [`PhilLib.SocialChoice.Sen.Order`](../PhilLib/Ethics/LiberalParadox.lean#L28)

`abbrev` · Candidate social relations satisfying the strict ranking axioms.

```lean
PhilLib.SocialChoice.Sen.Order : Type
```

### [`PhilLib.SocialChoice.Sen.Pareto`](../PhilLib/Ethics/LiberalParadox.lean#L31)

`def` · The social ranking respects every unanimous strict preference of the two agents.

```lean
PhilLib.SocialChoice.Sen.Pareto (r : PhilLib.SocialChoice.Sen.Order) : Prop
```

### [`PhilLib.SocialChoice.Sen.LewdRight`](../PhilLib/Ethics/LiberalParadox.lean#L33)

`def` · Lewd decides the social ordering of alternatives b and c.

```lean
PhilLib.SocialChoice.Sen.LewdRight (r : PhilLib.SocialChoice.Sen.Order) : Prop
```

### [`PhilLib.SocialChoice.Sen.PrudeRight`](../PhilLib/Ethics/LiberalParadox.lean#L35)

`def` · Prude decides the social ordering of alternatives a and c.

```lean
PhilLib.SocialChoice.Sen.PrudeRight (r : PhilLib.SocialChoice.Sen.Order) : Prop
```

## PhilLib.Ethics.Obligation

[Source](../PhilLib/Ethics/Obligation.lean) · [Guide](Models.md) · [PhilLib.Ethics.Obligation](Audit.md#phillibethicsobligation) · 6 entries

Chisholm’s four statements are translated using a single ideal relation or a best-world selection for each condition. The dyadic interpretation has a four-world witness.

[3 theorems in this module](Theorems.md#phillibethicsobligation)

### [`PhilLib.Deontic.Monadic`](../PhilLib/Ethics/Obligation.lean#L19)

`def` · One ought to go. It ought to be the case that if one goes, one tells.
If one stays home, one ought to remain silent. In fact one stays home.

```lean
PhilLib.Deontic.Monadic {W : Type} (R : PhilLib.Relation W) (go tell : PhilLib.Intension W)
  (w : W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Deontic.Monadic {W : Type} (R : PhilLib.Relation W) (go tell : PhilLib.Intension W) (w : W) : Prop
```

</details>

### [`PhilLib.Deontic.Dyadic`](../PhilLib/Ethics/Obligation.lean#L35)

`def` · The dyadic reading selects the morally best worlds satisfying each antecedent.

```lean
PhilLib.Deontic.Dyadic {W : Type} (rank : W → W → Nat) (go tell : PhilLib.Intension W) (w : W) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Deontic.Dyadic {W : Type} (rank : W → W → Nat) (go tell : PhilLib.Intension W) (w : W) : Prop
```

</details>

### [`PhilLib.Deontic.Chisholm.World`](../PhilLib/Ethics/Obligation.lean#L43)

`abbrev` · The first coordinate records going and the second records telling.

```lean
PhilLib.Deontic.Chisholm.World : Type
```

### [`PhilLib.Deontic.Chisholm.go`](../PhilLib/Ethics/Obligation.lean#L46)

`def` · The agent goes in worlds with the first component set to true.

```lean
PhilLib.Deontic.Chisholm.go : PhilLib.Intension PhilLib.Deontic.Chisholm.World
```

### [`PhilLib.Deontic.Chisholm.tell`](../PhilLib/Ethics/Obligation.lean#L48)

`def` · The agent tells in worlds with the second component set to true.

```lean
PhilLib.Deontic.Chisholm.tell : PhilLib.Intension PhilLib.Deontic.Chisholm.World
```

### [`PhilLib.Deontic.Chisholm.rank`](../PhilLib/Ethics/Obligation.lean#L52)

`def` · Going and telling is best. Staying and remaining silent is next.
The two mixed outcomes tie for last place.

```lean
PhilLib.Deontic.Chisholm.rank :
  PhilLib.Deontic.Chisholm.World → PhilLib.Deontic.Chisholm.World → Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Deontic.Chisholm.rank : PhilLib.Deontic.Chisholm.World → PhilLib.Deontic.Chisholm.World → Nat
```

</details>

## PhilLib.Ethics.Population

[Source](../PhilLib/Ethics/Population.lean) · [Guide](Welfare.md) · [PhilLib.Ethics.Population](Audit.md#phillibethicspopulation) · 10 entries

Nonempty populations are represented by size and total nonnegative integer welfare. Total, average and critical-level rules can agree at fixed size and reverse rankings when size varies.

[18 theorems in this module](Theorems.md#phillibethicspopulation)

### [`PhilLib.Population.Population`](../PhilLib/Ethics/Population.lean#L18)

`structure` · A nonempty population summarized by its size and total nonnegative welfare.

```lean
PhilLib.Population.Population : Type
```

### [`PhilLib.Population.Pair`](../PhilLib/Ethics/Population.lean#L24)

`abbrev` · An ordered pair of populations for comparing welfare criteria.

```lean
PhilLib.Population.Pair : Type
```

### [`PhilLib.Population.Fixed`](../PhilLib/Ethics/Population.lean#L26)

`abbrev` · Ordered comparisons between populations of equal size.

```lean
PhilLib.Population.Fixed : Type
```

### [`PhilLib.Population.Larger`](../PhilLib/Ethics/Population.lean#L28)

`abbrev` · Ordered comparisons where the first population is larger.

```lean
PhilLib.Population.Larger : Type
```

### [`PhilLib.Population.Total`](../PhilLib/Ethics/Population.lean#L31)

`def` · Compare populations by aggregate welfare alone.

```lean
PhilLib.Population.Total (x y : PhilLib.Population.Population) : Prop
```

### [`PhilLib.Population.Average`](../PhilLib/Ethics/Population.lean#L34)

`def` · Compare mean welfare by multiplying by the two positive population sizes.

```lean
PhilLib.Population.Average (x y : PhilLib.Population.Population) : Prop
```

### [`PhilLib.Population.Critical`](../PhilLib/Ethics/Population.lean#L38)

`def` · Compare total welfare after charging a fixed cost per person.

```lean
PhilLib.Population.Critical (c : Nat) (x y : PhilLib.Population.Population) : Prop
```

### [`PhilLib.Population.extend`](../PhilLib/Ethics/Population.lean#L64)

`def` · Append one life without changing any existing welfare.

```lean
PhilLib.Population.extend (p : PhilLib.Population.Population) (w : Nat) :
  PhilLib.Population.Population
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Population.extend (p : PhilLib.Population.Population) (w : Nat) : PhilLib.Population.Population
```

</details>

### [`PhilLib.Population.uniform`](../PhilLib/Ethics/Population.lean#L131)

`def` · A population of the specified positive size with equal individual welfare.

```lean
PhilLib.Population.uniform (n w : Nat) (hn : 0 < n) : PhilLib.Population.Population
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Population.uniform (n w : Nat)
  (hn : @LT.lt Nat instLTNat (@OfNat.ofNat Nat (nat_lit 0) (instOfNatNat (nat_lit 0))) n) :
  PhilLib.Population.Population
```

</details>

### [`PhilLib.Population.ofTwo`](../PhilLib/Ethics/Population.lean#L151)

`def` · Forgetting identities gives an exact population summary for total welfare.

```lean
PhilLib.Population.ofTwo (x : PhilLib.Distribution.Allocation) : PhilLib.Population.Population
```

## PhilLib.Ethics.Reparation

[Source](../PhilLib/Ethics/Reparation.lean) · [Guide](PracticeReview.md) · [PhilLib.Ethics.Reparation](Audit.md#phillibethicsreparation) · 2 entries

Optimal alternatives and conditional obligations after a violation.

[5 theorems in this module](Theorems.md#phillibethicsreparation)

### [`PhilLib.Deontic.Best`](../PhilLib/Ethics/Reparation.lean#L10)

`def` · The global optima at the current index.

```lean
PhilLib.Deontic.Best {W : Type} (r : W → W → Nat) (w v : W) : Prop
```

### [`PhilLib.Deontic.DetachAt`](../PhilLib/Ethics/Reparation.lean#L14)

`def` · Can one detach an unconditional obligation from any true condition?
The quantification is over all possible consequents.

```lean
PhilLib.Deontic.DetachAt {W : Type} (r : W → W → Nat) (w : W) (p : PhilLib.Intension W) : Prop
```

## PhilLib.Ethics.Rescue

[Source](../PhilLib/Ethics/Rescue.lean) · [Guide](PracticeReview.md) · [PhilLib.Ethics.Rescue](Audit.md#phillibethicsrescue) · 5 entries

The role of numbers when the worst complaint ties.

[5 theorems in this module](Theorems.md#phillibethicsrescue)

### [`PhilLib.Complaints.Rescue`](../PhilLib/Ethics/Rescue.lean#L16)

`structure` · The numbers on the two sides are positive. A member is identified
by a side and an index there.

```lean
PhilLib.Complaints.Rescue : Type
```

### [`PhilLib.Complaints.Rescue.Person`](../PhilLib/Ethics/Rescue.lean#L21)

`abbrev` · Distinct persons on the two sides.

```lean
PhilLib.Complaints.Rescue.Person (r : PhilLib.Complaints.Rescue) : Type
```

### [`PhilLib.Complaints.loss`](../PhilLib/Ethics/Rescue.lean#L24)

`def` · Losing a rescue opportunity generates the same complaint on either side.

```lean
PhilLib.Complaints.loss (r : PhilLib.Complaints.Rescue) (b : Bool) (i : r.Person) : Nat
```

### [`PhilLib.Complaints.Count`](../PhilLib/Ethics/Rescue.lean#L27)

`def` · Among plans passing the strongest-complaint test, choose a largest rescue.

```lean
PhilLib.Complaints.Count (r : PhilLib.Complaints.Rescue) (b : Bool) : Prop
```

### [`PhilLib.Complaints.crossing`](../PhilLib/Ethics/Rescue.lean#L56)

`def` · A rescue of two versus one separates the numerical refinement from pure minimax.

```lean
PhilLib.Complaints.crossing : PhilLib.Complaints.Rescue
```

## PhilLib.Ethics.RightsScope

[Source](../PhilLib/Ethics/RightsScope.lean) · [Guide](RightsScope.md) · [PhilLib.Ethics.RightsScope](Audit.md#phillibethicsrightsscope) · 23 entries

Two strict individual orders on three book outcomes determine personal rights on two fixed pairs. Social outputs vary from asymmetric relations to strict rankings. Independence of irrelevant alternatives relates the verdicts across a chosen domain.

[28 theorems in this module](Theorems.md#phillibethicsrightsscope)

### [`PhilLib.SocialChoice.Sen.RightsScope.Profile`](../PhilLib/Ethics/RightsScope.lean#L18)

`abbrev` · Lewd's strict ranking first, then Prude's.

```lean
PhilLib.SocialChoice.Sen.RightsScope.Profile : Type
```

### [`PhilLib.SocialChoice.Sen.RightsScope.Rule`](../PhilLib/Ethics/RightsScope.lean#L21)

`abbrev` · A submitted profile determines one social relation, possibly incomplete.

```lean
PhilLib.SocialChoice.Sen.RightsScope.Rule : Type
```

### [`PhilLib.SocialChoice.Sen.RightsScope.Both`](../PhilLib/Ethics/RightsScope.lean#L24)

`def` · Both agents strictly prefer x to y.

```lean
PhilLib.SocialChoice.Sen.RightsScope.Both (p : PhilLib.SocialChoice.Sen.RightsScope.Profile)
  (x y : PhilLib.SocialChoice.Condorcet.Candidate) : Prop
```

### [`PhilLib.SocialChoice.Sen.RightsScope.Demands`](../PhilLib/Ethics/RightsScope.lean#L27)

`def` · Both protected pairs and every unanimous comparison must be respected.

```lean
PhilLib.SocialChoice.Sen.RightsScope.Demands (p : PhilLib.SocialChoice.Sen.RightsScope.Profile)
  (r : PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate) : Prop
```

### [`PhilLib.SocialChoice.Sen.RightsScope.Viable`](../PhilLib/Ethics/RightsScope.lean#L31)

`def` · Every nonempty menu has some member that no other member defeats.

```lean
PhilLib.SocialChoice.Sen.RightsScope.Viable
  (r : PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate) : Prop
```

### [`PhilLib.SocialChoice.Sen.RightsScope.Asymmetric`](../PhilLib/Ethics/RightsScope.lean#L35)

`def` · A single pair cannot be ranked in both directions.

```lean
PhilLib.SocialChoice.Sen.RightsScope.Asymmetric
  (r : PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate) : Prop
```

### [`PhilLib.SocialChoice.Sen.RightsScope.ChainA`](../PhilLib/Ethics/RightsScope.lean#L38)

`def` · The rights force a above c above b.

```lean
PhilLib.SocialChoice.Sen.RightsScope.ChainA (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.ChainA (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) : Prop
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.ChainB`](../PhilLib/Ethics/RightsScope.lean#L41)

`def` · The rights force b above c above a.

```lean
PhilLib.SocialChoice.Sen.RightsScope.ChainB (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.ChainB (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) : Prop
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.Safe`](../PhilLib/Ethics/RightsScope.lean#L44)

`def` · Neither chain is opposed by a unanimous comparison of its endpoints.

```lean
PhilLib.SocialChoice.Sen.RightsScope.Safe (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.Safe (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) : Prop
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.Feasible`](../PhilLib/Ethics/RightsScope.lean#L47)

`def` · A qualifying social relation exists at this profile.

```lean
PhilLib.SocialChoice.Sen.RightsScope.Feasible
  (Q : PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate → Prop)
  (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) : Prop
```

### [`PhilLib.SocialChoice.Sen.RightsScope.table`](../PhilLib/Ethics/RightsScope.lean#L50)

`def` · Fix the two personal pairs and leave both directions of the remaining pair as inputs.

```lean
PhilLib.SocialChoice.Sen.RightsScope.table (p : PhilLib.SocialChoice.Sen.RightsScope.Profile)
  (ab ba : Prop) : PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.table (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) (ab ba : Prop) :
  PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.required`](../PhilLib/Ethics/RightsScope.lean#L60)

`def` · Include only the comparisons directly required by rights or unanimity.

```lean
PhilLib.SocialChoice.Sen.RightsScope.required
  (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) :
  PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.required (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) :
  PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.SameVotes`](../PhilLib/Ethics/RightsScope.lean#L146)

`def` · The two people make the same respective judgments at p and q on this pair.

```lean
PhilLib.SocialChoice.Sen.RightsScope.SameVotes
  (p q : PhilLib.SocialChoice.Sen.RightsScope.Profile)
  (x y : PhilLib.SocialChoice.Condorcet.Candidate) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.SameVotes (p q : PhilLib.SocialChoice.Sen.RightsScope.Profile)
  (x y : PhilLib.SocialChoice.Condorcet.Candidate) : Prop
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.Acceptable`](../PhilLib/Ethics/RightsScope.lean#L150)

`def` · The rule respects all demands and satisfies Q throughout the selected domain.

```lean
PhilLib.SocialChoice.Sen.RightsScope.Acceptable
  (Q : PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate → Prop)
  (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (f : PhilLib.SocialChoice.Sen.RightsScope.Rule) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.Acceptable
  (Q : PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate → Prop)
  (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop) (f : PhilLib.SocialChoice.Sen.RightsScope.Rule) :
  Prop
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.IIA`](../PhilLib/Ethics/RightsScope.lean#L154)

`def` · Pairwise independence across profiles in D, on strict individual ballots.

```lean
PhilLib.SocialChoice.Sen.RightsScope.IIA
  (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (f : PhilLib.SocialChoice.Sen.RightsScope.Rule) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.IIA (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (f : PhilLib.SocialChoice.Sen.RightsScope.Rule) : Prop
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.AdmitsIIA`](../PhilLib/Ethics/RightsScope.lean#L158)

`def` · A single rule on D meets the demands, Q and pairwise independence.

```lean
PhilLib.SocialChoice.Sen.RightsScope.AdmitsIIA
  (Q : PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate → Prop)
  (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop) : Prop
```

### [`PhilLib.SocialChoice.Sen.RightsScope.Coherent`](../PhilLib/Ethics/RightsScope.lean#L163)

`def` · No two admitted profiles with identical votes on a versus b force opposite
social comparisons of that pair through the two protected pairs.

```lean
PhilLib.SocialChoice.Sen.RightsScope.Coherent
  (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.Coherent (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop) : Prop
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.preferA`](../PhilLib/Ethics/RightsScope.lean#L168)

`def` · On the unprotected pair, prefer a if unanimous or forced by any admitted
profile in the same voting class. Otherwise prefer b.

```lean
PhilLib.SocialChoice.Sen.RightsScope.preferA
  (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.preferA (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) : Prop
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.complete`](../PhilLib/Ethics/RightsScope.lean#L172)

`def` · Complete the personal comparisons using only the votes on the remaining pair.

```lean
PhilLib.SocialChoice.Sen.RightsScope.complete
  (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) :
  PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.complete (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (p : PhilLib.SocialChoice.Sen.RightsScope.Profile) :
  PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.dissent`](../PhilLib/Ethics/RightsScope.lean#L332)

`def` · Opposite strict ballots make every unanimous comparison vacuous.

```lean
PhilLib.SocialChoice.Sen.RightsScope.dissent (r : PhilLib.SocialChoice.Sen.Order) :
  PhilLib.SocialChoice.Sen.RightsScope.Profile
```

### [`PhilLib.SocialChoice.Sen.RightsScope.RespectsPareto`](../PhilLib/Ethics/RightsScope.lean#L404)

`def` · Fixed background requiring unanimity at every admitted profile.

```lean
PhilLib.SocialChoice.Sen.RightsScope.RespectsPareto
  (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (f : PhilLib.SocialChoice.Sen.RightsScope.Rule) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.RespectsPareto (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (f : PhilLib.SocialChoice.Sen.RightsScope.Rule) : Prop
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.RespectsRights`](../PhilLib/Ethics/RightsScope.lean#L408)

`def` · Both personal rights must be respected at every admitted profile.

```lean
PhilLib.SocialChoice.Sen.RightsScope.RespectsRights
  (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (f : PhilLib.SocialChoice.Sen.RightsScope.Rule) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.RespectsRights (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (f : PhilLib.SocialChoice.Sen.RightsScope.Rule) : Prop
```

</details>

### [`PhilLib.SocialChoice.Sen.RightsScope.Ranks`](../PhilLib/Ethics/RightsScope.lean#L412)

`def` · The social output is a strict total order throughout the domain.

```lean
PhilLib.SocialChoice.Sen.RightsScope.Ranks
  (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (f : PhilLib.SocialChoice.Sen.RightsScope.Rule) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Sen.RightsScope.Ranks (D : PhilLib.SocialChoice.Sen.RightsScope.Profile → Prop)
  (f : PhilLib.SocialChoice.Sen.RightsScope.Rule) : Prop
```

</details>

## PhilLib.Ethics.SocialChoice

[Source](../PhilLib/Ethics/SocialChoice.lean) · [Guide](Models.md) · [PhilLib.Ethics.SocialChoice](Audit.md#phillibethicssocialchoice) · 10 entries

Pairwise majority aggregates three strict preferences. A cyclic profile on three candidates has no Condorcet winner and admits no strict social ranking preserving each majority edge.

[15 theorems in this module](Theorems.md#phillibethicssocialchoice)

### [`PhilLib.SocialChoice.Preference`](../PhilLib/Ethics/SocialChoice.lean#L16)

`abbrev` · A binary comparison of alternatives, with ranking axioms supplied separately.

```lean
PhilLib.SocialChoice.Preference.{u} (A : Type u) : Type u
```

### [`PhilLib.SocialChoice.StrictRanking`](../PhilLib/Ethics/SocialChoice.lean#L42)

`structure` · A strict total order excludes indifference between distinct options.

```lean
PhilLib.SocialChoice.StrictRanking.{u} {A : Type u} (r : PhilLib.SocialChoice.Preference A) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.StrictRanking.{u} {A : Type u} (r : PhilLib.SocialChoice.Preference A) : Prop
```

</details>

### [`PhilLib.SocialChoice.byRank`](../PhilLib/Ethics/SocialChoice.lean#L67)

`def` · A lower numerical rank represents a strictly better alternative.

```lean
PhilLib.SocialChoice.byRank.{u} {A : Type u} (rank : A → Nat) :
  PhilLib.SocialChoice.Preference A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.byRank.{u} {A : Type u} (rank : A → Nat) : PhilLib.SocialChoice.Preference A
```

</details>

### [`PhilLib.SocialChoice.majority`](../PhilLib/Ethics/SocialChoice.lean#L78)

`def` · Any two of the three voters suffice for a majority.

```lean
PhilLib.SocialChoice.majority.{u} {A : Type u} (p q r : PhilLib.SocialChoice.Preference A) :
  PhilLib.SocialChoice.Preference A
```

### [`PhilLib.SocialChoice.CondorcetWinner`](../PhilLib/Ethics/SocialChoice.lean#L103)

`def` · An alternative preferred to every distinct rival.

```lean
PhilLib.SocialChoice.CondorcetWinner.{u} {A : Type u} (r : PhilLib.SocialChoice.Preference A)
  (x : A) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.CondorcetWinner.{u} {A : Type u} (r : PhilLib.SocialChoice.Preference A) (x : A) : Prop
```

</details>

### [`PhilLib.SocialChoice.Condorcet.Candidate`](../PhilLib/Ethics/SocialChoice.lean#L109)

`inductive` · The three alternatives of the voting example.

```lean
PhilLib.SocialChoice.Condorcet.Candidate : Type
```

### [`PhilLib.SocialChoice.Condorcet.rank₁`](../PhilLib/Ethics/SocialChoice.lean#L116)

`def` · The first voter ranks a above b above c.

```lean
PhilLib.SocialChoice.Condorcet.rank₁ : PhilLib.SocialChoice.Condorcet.Candidate → Nat
```

### [`PhilLib.SocialChoice.Condorcet.rank₂`](../PhilLib/Ethics/SocialChoice.lean#L122)

`def` · The second voter ranks b above c above a.

```lean
PhilLib.SocialChoice.Condorcet.rank₂ : PhilLib.SocialChoice.Condorcet.Candidate → Nat
```

### [`PhilLib.SocialChoice.Condorcet.rank₃`](../PhilLib/Ethics/SocialChoice.lean#L128)

`def` · The third voter ranks c above a above b.

```lean
PhilLib.SocialChoice.Condorcet.rank₃ : PhilLib.SocialChoice.Condorcet.Candidate → Nat
```

### [`PhilLib.SocialChoice.Condorcet.social`](../PhilLib/Ethics/SocialChoice.lean#L141)

`def` · The pairwise majority relation obtained from the three rankings.

```lean
PhilLib.SocialChoice.Condorcet.social :
  PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Condorcet.social : PhilLib.SocialChoice.Preference PhilLib.SocialChoice.Condorcet.Candidate
```

</details>

## PhilLib.Ethics.Transfers

[Source](../PhilLib/Ethics/Transfers.lean) · [Guide](PracticeDepth.md) · [PhilLib.Ethics.Transfers](Audit.md#phillibethicstransfers) · 3 entries

Two-person transfers with and without switches in relative position.

[4 theorems in this module](Theorems.md#phillibethicstransfers)

### [`PhilLib.Distribution.Aligned`](../PhilLib/Ethics/Transfers.lean#L15)

`def` · The names of the lower and upper ranks can be kept fixed.
Ties at either endpoint allow either compatible ordering.

```lean
PhilLib.Distribution.Aligned (x y : PhilLib.Distribution.Allocation) : Prop
```

### [`PhilLib.Distribution.NoCrossing`](../PhilLib/Ethics/Transfers.lean#L20)

`def` · Require strict improvement only for equalizing transfers that do not
reverse relative positions.

```lean
PhilLib.Distribution.NoCrossing
  (r : PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Distribution.NoCrossing (r : PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation) : Prop
```

</details>

### [`PhilLib.Distribution.AnonymousProposal`](../PhilLib/Ethics/Transfers.lean#L24)

`def` · Invariance under exchanging the names in the proposed allocation.

```lean
PhilLib.Distribution.AnonymousProposal
  (r : PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Distribution.AnonymousProposal (r : PhilLib.SocialChoice.Preference PhilLib.Distribution.Allocation) :
  Prop
```

</details>

## PhilLib.Ethics.UniversalLaw

[Source](../PhilLib/Ethics/UniversalLaw.lean) · [Guide](Agency.md) · [PhilLib.Ethics.UniversalLaw](Audit.md#phillibethicsuniversallaw) · 6 entries

One practical self-defeat test on maxims, adoption patterns and a trust-sensitive lending practice.

[5 theorems in this module](Theorems.md#phillibethicsuniversallaw)

### [`PhilLib.UniversalLaw.Maxim`](../PhilLib/Ethics/UniversalLaw.lean#L13)

`structure` · A class of agents under the triggering circumstances. The end of the
proposed action may depend on which agents adopt it as their policy.

```lean
PhilLib.UniversalLaw.Maxim (I : Type) : Type
```

### [`PhilLib.UniversalLaw.Viable`](../PhilLib/Ethics/UniversalLaw.lean#L18)

`def` · The means to the end remains effective for those who adopt universally.

```lean
PhilLib.UniversalLaw.Viable {I : Type} (m : PhilLib.UniversalLaw.Maxim I) : Prop
```

### [`PhilLib.UniversalLaw.Alone`](../PhilLib/Ethics/UniversalLaw.lean#L21)

`def` · Acting as the sole adopter is effective in each triggering case.

```lean
PhilLib.UniversalLaw.Alone {I : Type} (m : PhilLib.UniversalLaw.Maxim I) : Prop
```

### [`PhilLib.UniversalLaw.SelfDefeat`](../PhilLib/Ethics/UniversalLaw.lean#L25)

`def` · The practical problem of an effective private exception.

```lean
PhilLib.UniversalLaw.SelfDefeat {I : Type} (m : PhilLib.UniversalLaw.Maxim I) : Prop
```

### [`PhilLib.UniversalLaw.loan`](../PhilLib/Ethics/UniversalLaw.lean#L39)

`def` · Promising falsely in need succeeds only while at least one member
of the relevant class keeps promises and thereby sustains trust.

```lean
PhilLib.UniversalLaw.loan {I : Type} (need : I → Prop) : PhilLib.UniversalLaw.Maxim I
```

### [`PhilLib.UniversalLaw.borrowing`](../PhilLib/Ethics/UniversalLaw.lean#L57)

`def` · In a two-act menu the privately profitable deception is the unique
maximizer and a transparent alternative is the unique viable policy.

```lean
PhilLib.UniversalLaw.borrowing (deceive : Bool) : PhilLib.UniversalLaw.Maxim Bool
```

## PhilLib.Foundations.Alignment

[Source](../PhilLib/Foundations/Alignment.lean) · [Guide](Alignment.md) · [PhilLib.Foundations.Alignment](Audit.md#phillibfoundationsalignment) · 5 entries

Partial and many-to-one alignments of model classes, agreement on matched cases and exact representation.

[9 theorems in this module](Theorems.md#phillibfoundationsalignment)

### [`PhilLib.Semantics.Alignment`](../PhilLib/Foundations/Alignment.lean#L17)

`structure` · Two perspectives on a common class of cases, with no imposed laws.

```lean
PhilLib.Semantics.Alignment.{u, v, w} (C : Type u) (A : Type v) (B : Type w) :
  Type (max (max u v) w)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Alignment.{u, v, w} (C : Type u) (A : Type v) (B : Type w) : Type (max (max u v) w)
```

</details>

### [`PhilLib.Semantics.Alignment.someMatch`](../PhilLib/Foundations/Alignment.lean#L26)

`def` · Some matching case satisfies the left reading. False off the represented range.

```lean
PhilLib.Semantics.Alignment.someMatch.{u, v, w} {C : Type u} {A : Type v} {B : Type w}
  (a : PhilLib.Semantics.Alignment C A B) (P : A → Prop) (b : B) : Prop
```

### [`PhilLib.Semantics.Alignment.everyMatch`](../PhilLib/Foundations/Alignment.lean#L29)

`def` · Every matching case satisfies the left reading. True off the represented range.

```lean
PhilLib.Semantics.Alignment.everyMatch.{u, v, w} {C : Type u} {A : Type v} {B : Type w}
  (a : PhilLib.Semantics.Alignment C A B) (P : A → Prop) (b : B) : Prop
```

### [`PhilLib.Semantics.Alignment.join`](../PhilLib/Foundations/Alignment.lean#L92)

`def` · Alignments compose only along cases with the same middle description.

```lean
PhilLib.Semantics.Alignment.join.{u, v, w, x, y} {C : Type u} {A : Type v} {B : Type w}
  {D : Type x} {E : Type y} (a : PhilLib.Semantics.Alignment C A B)
  (b : PhilLib.Semantics.Alignment D B E) :
  PhilLib.Semantics.Alignment { cd // a.right cd.fst = b.left cd.snd } A E
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Alignment.join.{u, v, w, x, y} {C : Type u} {A : Type v} {B : Type w} {D : Type x}
  {E : Type y} (a : PhilLib.Semantics.Alignment C A B) (b : PhilLib.Semantics.Alignment D B E) :
  PhilLib.Semantics.Alignment
    (@Subtype (Prod C D) fun cd =>
      @Eq B (@PhilLib.Semantics.Alignment.right C A B a (@Prod.fst C D cd))
        (@PhilLib.Semantics.Alignment.left D B E b (@Prod.snd C D cd)))
    A E
```

</details>

### [`PhilLib.Semantics.Alignment.ofTranslation`](../PhilLib/Foundations/Alignment.lean#L103)

`def` · Use the reduct of a satisfaction-preserving translation to match models.

```lean
PhilLib.Semantics.Alignment.ofTranslation.{v, w, x, y} {A : Type v} {B : Type w} {S : Type x}
  {T : Type y} {s : PhilLib.Semantics.Satisfaction S A} {t : PhilLib.Semantics.Satisfaction T B}
  (f : PhilLib.Semantics.Translation s t) : PhilLib.Semantics.Alignment B A B
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Alignment.ofTranslation.{v, w, x, y} {A : Type v} {B : Type w} {S : Type x} {T : Type y}
  {s : PhilLib.Semantics.Satisfaction S A} {t : PhilLib.Semantics.Satisfaction T B}
  (f : @PhilLib.Semantics.Translation S A T B s t) : PhilLib.Semantics.Alignment B A B
```

</details>

## PhilLib.Foundations.Reflection

[Source](../PhilLib/Foundations/Reflection.lean) · [Guide](DerivationCases.md) · [PhilLib.Foundations.Reflection](Audit.md#phillibfoundationsreflection) · 4 entries

Conservativity requires interpretation and a target counterexample for each failed consequence. If each source premise model is the unique counterexample to some sentence, this forces a lift of every premise model.

[4 theorems in this module](Theorems.md#phillibfoundationsreflection)

### [`PhilLib.Semantics.Translation.Isolates`](../PhilLib/Foundations/Reflection.lean#L18)

`def` · Every premise model is the sole counterexample to some sentence
among those models. This is stronger than pairwise distinguishability.

```lean
PhilLib.Semantics.Translation.Isolates.{u, v} {S : Type u} {M : Type v}
  (sat : PhilLib.Semantics.Satisfaction S M) (Γ : PhilLib.Semantics.Theory S) : Prop
```

### [`PhilLib.Semantics.Translation.twoLetters`](../PhilLib/Foundations/Reflection.lean#L50)

`def` · Two letters with three models. The third model satisfies both.

```lean
PhilLib.Semantics.Translation.twoLetters : PhilLib.Semantics.Satisfaction Bool (Option Bool)
```

### [`PhilLib.Semantics.Translation.enriched`](../PhilLib/Foundations/Reflection.lean#L72)

`def` · Add a sentence saying that just one letter holds.

```lean
PhilLib.Semantics.Translation.enriched :
  PhilLib.Semantics.Satisfaction (Option Bool) (Option Bool)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Translation.enriched : PhilLib.Semantics.Satisfaction (Option Bool) (Option Bool)
```

</details>

### [`PhilLib.Semantics.Translation.embed`](../PhilLib/Foundations/Reflection.lean#L77)

`def` · The extension leaves the old letters and the underlying models unchanged.

```lean
PhilLib.Semantics.Translation.embed :
  PhilLib.Semantics.Translation PhilLib.Semantics.Translation.twoLetters
    PhilLib.Semantics.Translation.enriched
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Translation.embed :
  @PhilLib.Semantics.Translation Bool (Option Bool) (Option Bool) (Option Bool)
    PhilLib.Semantics.Translation.twoLetters PhilLib.Semantics.Translation.enriched
```

</details>

## PhilLib.Foundations.Regions

[Source](../PhilLib/Foundations/Regions.lean) · [Guide](Alignment.md) · [PhilLib.Foundations.Regions](Audit.md#phillibfoundationsregions) · 8 entries

Logical meaning of the four occupancy constraints behind binary comparisons, including exactness and cross-carrier transfer.

[8 theorems in this module](Theorems.md#phillibfoundationsregions)

### [`PhilLib.Comparison.VerdictPair`](../PhilLib/Foundations/Regions.lean#L18)

`inductive` · The four possible simultaneous verdicts, in matrix display order.

```lean
PhilLib.Comparison.VerdictPair : Type
```

### [`PhilLib.Comparison.matchesCell`](../PhilLib/Foundations/Regions.lean#L23)

`def` · A single model has the indicated pair of verdicts.

```lean
PhilLib.Comparison.matchesCell.{u} {M : Type u} (P Q : M → Prop) (m : M) :
  PhilLib.Comparison.VerdictPair → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Comparison.matchesCell.{u} {M : Type u} (P Q : M → Prop) (m : M) : PhilLib.Comparison.VerdictPair → Prop
```

</details>

### [`PhilLib.Comparison.occupies`](../PhilLib/Foundations/Regions.lean#L30)

`def` · A region is occupied precisely when there is an actual witness.

```lean
PhilLib.Comparison.occupies.{u} {M : Type u} (P Q : M → Prop)
  (r : PhilLib.Comparison.VerdictPair) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Comparison.occupies.{u} {M : Type u} (P Q : M → Prop) (r : PhilLib.Comparison.VerdictPair) : Prop
```

</details>

### [`PhilLib.Comparison.BinaryClaim`](../PhilLib/Foundations/Regions.lean#L34)

`inductive` · The eight predicate comparisons represented by the binary matrix.
Preference reversals, triples and premise families have their own semantics.

```lean
PhilLib.Comparison.BinaryClaim : Type
```

### [`PhilLib.Comparison.denotesClaim`](../PhilLib/Foundations/Regions.lean#L40)

`def` · Interpret a matrix label by the corresponding library comparison.

```lean
PhilLib.Comparison.denotesClaim.{u} {M : Type u} (P Q : M → Prop) :
  PhilLib.Comparison.BinaryClaim → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Comparison.denotesClaim.{u} {M : Type u} (P Q : M → Prop) : PhilLib.Comparison.BinaryClaim → Prop
```

</details>

### [`PhilLib.Comparison.constraintAt`](../PhilLib/Foundations/Regions.lean#L51)

`def` · A required witness, an exclusion, or no constraint on that region.

```lean
PhilLib.Comparison.constraintAt :
  PhilLib.Comparison.BinaryClaim → PhilLib.Comparison.VerdictPair → Option Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Comparison.constraintAt : PhilLib.Comparison.BinaryClaim → PhilLib.Comparison.VerdictPair → Option Bool
```

</details>

### [`PhilLib.Comparison.matchesConstraint`](../PhilLib/Foundations/Regions.lean#L64)

`def` · Read a single constraint as a demand on the occupancy proposition.

```lean
PhilLib.Comparison.matchesConstraint (p : Prop) : Option Bool → Prop
```

### [`PhilLib.Comparison.CoversRegions`](../PhilLib/Foundations/Regions.lean#L159)

`def` · Every occupied region of this particular pair is represented. A change
of models can merge or omit individual models while covering the regions.

```lean
PhilLib.Comparison.CoversRegions.{u, v} {M : Type u} {N : Type v} (f : N → M) (P Q : M → Prop) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Comparison.CoversRegions.{u, v} {M : Type u} {N : Type v} (f : N → M) (P Q : M → Prop) : Prop
```

</details>

## PhilLib.Foundations.Semantics

[Source](../PhilLib/Foundations/Semantics.lean) · [Guide](Semantics.md) · [PhilLib.Foundations.Semantics](Audit.md#phillibfoundationssemantics) · 11 entries

Theories are sentence predicates. The model type and satisfaction relation determine consequence. Soundness and completeness relate a chosen calculus to that semantics.

[12 theorems in this module](Theorems.md#phillibfoundationssemantics)

### [`PhilLib.Semantics.Theory`](../PhilLib/Foundations/Semantics.lean#L17)

`abbrev` · A theory specifies which sentences count as premises.

```lean
PhilLib.Semantics.Theory.{u} (S : Type u) : Type u
```

### [`PhilLib.Semantics.Satisfaction`](../PhilLib/Foundations/Semantics.lean#L20)

`abbrev` · A satisfaction relation can use a pointed model or a whole structure.

```lean
PhilLib.Semantics.Satisfaction.{u, v} (S : Type u) (M : Type v) : Type (max u v)
```

### [`PhilLib.Semantics.Calculus`](../PhilLib/Foundations/Semantics.lean#L23)

`abbrev` · A judgment indexed by a premise set and a conclusion.

```lean
PhilLib.Semantics.Calculus.{u} (S : Type u) : Type u
```

### [`PhilLib.Semantics.Models`](../PhilLib/Foundations/Semantics.lean#L26)

`def` · Every chosen premise holds in this model.

```lean
PhilLib.Semantics.Models.{u, v} {S : Type u} {M : Type v}
  (sat : PhilLib.Semantics.Satisfaction S M) (Γ : PhilLib.Semantics.Theory S) (m : M) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Models.{u, v} {S : Type u} {M : Type v} (sat : PhilLib.Semantics.Satisfaction S M)
  (Γ : PhilLib.Semantics.Theory S) (m : M) : Prop
```

</details>

### [`PhilLib.Semantics.Satisfiable`](../PhilLib/Foundations/Semantics.lean#L30)

`def` · The theory has a model of the specified kind.

```lean
PhilLib.Semantics.Satisfiable.{u, v} {S : Type u} {M : Type v}
  (sat : PhilLib.Semantics.Satisfaction S M) (Γ : PhilLib.Semantics.Theory S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Satisfiable.{u, v} {S : Type u} {M : Type v} (sat : PhilLib.Semantics.Satisfaction S M)
  (Γ : PhilLib.Semantics.Theory S) : Prop
```

</details>

### [`PhilLib.Semantics.Consequence`](../PhilLib/Foundations/Semantics.lean#L33)

`def` · All models satisfying the premises satisfy the conclusion.

```lean
PhilLib.Semantics.Consequence.{u, v} {S : Type u} {M : Type v}
  (sat : PhilLib.Semantics.Satisfaction S M) (Γ : PhilLib.Semantics.Theory S) (p : S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Consequence.{u, v} {S : Type u} {M : Type v} (sat : PhilLib.Semantics.Satisfaction S M)
  (Γ : PhilLib.Semantics.Theory S) (p : S) : Prop
```

</details>

### [`PhilLib.Semantics.Countermodel`](../PhilLib/Foundations/Semantics.lean#L37)

`def` · One model satisfies the premises and falsifies the conclusion.

```lean
PhilLib.Semantics.Countermodel.{u, v} {S : Type u} {M : Type v}
  (sat : PhilLib.Semantics.Satisfaction S M) (Γ : PhilLib.Semantics.Theory S) (p : S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Countermodel.{u, v} {S : Type u} {M : Type v} (sat : PhilLib.Semantics.Satisfaction S M)
  (Γ : PhilLib.Semantics.Theory S) (p : S) : Prop
```

</details>

### [`PhilLib.Semantics.Sound`](../PhilLib/Foundations/Semantics.lean#L41)

`def` · Derivability from a theory implies semantic consequence in this class.

```lean
PhilLib.Semantics.Sound.{u, v} {S : Type u} {M : Type v}
  (sat : PhilLib.Semantics.Satisfaction S M) (d : PhilLib.Semantics.Calculus S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Sound.{u, v} {S : Type u} {M : Type v} (sat : PhilLib.Semantics.Satisfaction S M)
  (d : PhilLib.Semantics.Calculus S) : Prop
```

</details>

### [`PhilLib.Semantics.Complete`](../PhilLib/Foundations/Semantics.lean#L45)

`def` · Semantic consequence in this class implies derivability from the given premises.

```lean
PhilLib.Semantics.Complete.{u, v} {S : Type u} {M : Type v}
  (sat : PhilLib.Semantics.Satisfaction S M) (d : PhilLib.Semantics.Calculus S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Complete.{u, v} {S : Type u} {M : Type v} (sat : PhilLib.Semantics.Satisfaction S M)
  (d : PhilLib.Semantics.Calculus S) : Prop
```

</details>

### [`PhilLib.Semantics.Extends`](../PhilLib/Foundations/Semantics.lean#L49)

`def` · Every derivation available in the first calculus is available in the second.

```lean
PhilLib.Semantics.Extends.{u} {S : Type u} (d e : PhilLib.Semantics.Calculus S) : Prop
```

### [`PhilLib.Semantics.assume`](../PhilLib/Foundations/Semantics.lean#L52)

`def` · Adding a single sentence as a further assumption.

```lean
PhilLib.Semantics.assume.{u} {S : Type u} (Γ : PhilLib.Semantics.Theory S) (p : S) :
  PhilLib.Semantics.Theory S
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.assume.{u} {S : Type u} (Γ : PhilLib.Semantics.Theory S) (p : S) : PhilLib.Semantics.Theory S
```

</details>

## PhilLib.Foundations.Translation

[Source](../PhilLib/Foundations/Translation.lean) · [Guide](Semantics.md) · [PhilLib.Foundations.Translation](Audit.md#phillibfoundationstranslation) · 8 entries

A translation acts on sentences and takes target models back to source models. The satisfaction condition holds for each sentence. Additional target axioms are explicit.

[12 theorems in this module](Theorems.md#phillibfoundationstranslation)

### [`PhilLib.Semantics.Translation`](../PhilLib/Foundations/Translation.lean#L18)

`structure` · An interpretation of sentences with a compatible reduct on models.

```lean
PhilLib.Semantics.Translation.{u, v, w, x} {S : Type u} {M : Type v} {T : Type w} {N : Type x}
  (s : PhilLib.Semantics.Satisfaction S M) (t : PhilLib.Semantics.Satisfaction T N) :
  Type (max (max (max u v) w) x)
```

### [`PhilLib.Semantics.Translation.identity`](../PhilLib/Foundations/Translation.lean#L26)

`def` · The identity changes neither formulas nor models.

```lean
PhilLib.Semantics.Translation.identity.{u, v} {S : Type u} {M : Type v}
  (s : PhilLib.Semantics.Satisfaction S M) : PhilLib.Semantics.Translation s s
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Translation.identity.{u, v} {S : Type u} {M : Type v}
  (s : PhilLib.Semantics.Satisfaction S M) : @PhilLib.Semantics.Translation S M S M s s
```

</details>

### [`PhilLib.Semantics.Translation.thenTranslate`](../PhilLib/Foundations/Translation.lean#L29)

`def` · Compose interpretations in sentence order and take reducts in reverse.

```lean
PhilLib.Semantics.Translation.thenTranslate.{u, v, w, x, y, z} {S : Type u} {M : Type v}
  {T : Type w} {N : Type x} {U : Type y} {O : Type z} {s : PhilLib.Semantics.Satisfaction S M}
  {t : PhilLib.Semantics.Satisfaction T N} {r : PhilLib.Semantics.Satisfaction U O}
  (f : PhilLib.Semantics.Translation s t) (g : PhilLib.Semantics.Translation t r) :
  PhilLib.Semantics.Translation s r
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Translation.thenTranslate.{u, v, w, x, y, z} {S : Type u} {M : Type v} {T : Type w}
  {N : Type x} {U : Type y} {O : Type z} {s : PhilLib.Semantics.Satisfaction S M}
  {t : PhilLib.Semantics.Satisfaction T N} {r : PhilLib.Semantics.Satisfaction U O}
  (f : @PhilLib.Semantics.Translation S M T N s t) (g : @PhilLib.Semantics.Translation T N U O t r) :
  @PhilLib.Semantics.Translation S M U O s r
```

</details>

### [`PhilLib.Semantics.Translation.image`](../PhilLib/Foundations/Translation.lean#L37)

`def` · The direct image of a set of assumptions in the target language.

```lean
PhilLib.Semantics.Translation.image.{u, v, w, x} {S : Type u} {M : Type v} {T : Type w}
  {N : Type x} {s : PhilLib.Semantics.Satisfaction S M} {t : PhilLib.Semantics.Satisfaction T N}
  (f : PhilLib.Semantics.Translation s t) (Γ : PhilLib.Semantics.Theory S) :
  PhilLib.Semantics.Theory T
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Translation.image.{u, v, w, x} {S : Type u} {M : Type v} {T : Type w} {N : Type x}
  {s : PhilLib.Semantics.Satisfaction S M} {t : PhilLib.Semantics.Satisfaction T N}
  (f : @PhilLib.Semantics.Translation S M T N s t) (Γ : PhilLib.Semantics.Theory S) : PhilLib.Semantics.Theory T
```

</details>

### [`PhilLib.Semantics.Translation.Interprets`](../PhilLib/Foundations/Translation.lean#L40)

`def` · Reducts of target models respect every source assumption.

```lean
PhilLib.Semantics.Translation.Interprets.{u, v, w, x} {S : Type u} {M : Type v} {T : Type w}
  {N : Type x} {s : PhilLib.Semantics.Satisfaction S M} {t : PhilLib.Semantics.Satisfaction T N}
  (f : PhilLib.Semantics.Translation s t) (Γ : PhilLib.Semantics.Theory S)
  (Δ : PhilLib.Semantics.Theory T) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Translation.Interprets.{u, v, w, x} {S : Type u} {M : Type v} {T : Type w} {N : Type x}
  {s : PhilLib.Semantics.Satisfaction S M} {t : PhilLib.Semantics.Satisfaction T N}
  (f : @PhilLib.Semantics.Translation S M T N s t) (Γ : PhilLib.Semantics.Theory S)
  (Δ : PhilLib.Semantics.Theory T) : Prop
```

</details>

### [`PhilLib.Semantics.Translation.Expands`](../PhilLib/Foundations/Translation.lean#L44)

`def` · Every source model has an expansion satisfying the target theory.

```lean
PhilLib.Semantics.Translation.Expands.{u, v, w, x} {S : Type u} {M : Type v} {T : Type w}
  {N : Type x} {s : PhilLib.Semantics.Satisfaction S M} {t : PhilLib.Semantics.Satisfaction T N}
  (f : PhilLib.Semantics.Translation s t) (Γ : PhilLib.Semantics.Theory S)
  (Δ : PhilLib.Semantics.Theory T) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Translation.Expands.{u, v, w, x} {S : Type u} {M : Type v} {T : Type w} {N : Type x}
  {s : PhilLib.Semantics.Satisfaction S M} {t : PhilLib.Semantics.Satisfaction T N}
  (f : @PhilLib.Semantics.Translation S M T N s t) (Γ : PhilLib.Semantics.Theory S)
  (Δ : PhilLib.Semantics.Theory T) : Prop
```

</details>

### [`PhilLib.Semantics.Translation.Conservative`](../PhilLib/Foundations/Translation.lean#L48)

`def` · The target theory preserves and reflects all source-language consequences.

```lean
PhilLib.Semantics.Translation.Conservative.{u, v, w, x} {S : Type u} {M : Type v} {T : Type w}
  {N : Type x} {s : PhilLib.Semantics.Satisfaction S M} {t : PhilLib.Semantics.Satisfaction T N}
  (f : PhilLib.Semantics.Translation s t) (Γ : PhilLib.Semantics.Theory S)
  (Δ : PhilLib.Semantics.Theory T) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Translation.Conservative.{u, v, w, x} {S : Type u} {M : Type v} {T : Type w} {N : Type x}
  {s : PhilLib.Semantics.Satisfaction S M} {t : PhilLib.Semantics.Satisfaction T N}
  (f : @PhilLib.Semantics.Translation S M T N s t) (Γ : PhilLib.Semantics.Theory S)
  (Δ : PhilLib.Semantics.Theory T) : Prop
```

</details>

### [`PhilLib.Semantics.Translation.ProofConservative`](../PhilLib/Foundations/Translation.lean#L52)

`def` · Proof-theoretic preservation and reflection for two specified calculi.

```lean
PhilLib.Semantics.Translation.ProofConservative.{u, v, w, x} {S : Type u} {M : Type v}
  {T : Type w} {N : Type x} {s : PhilLib.Semantics.Satisfaction S M}
  {t : PhilLib.Semantics.Satisfaction T N} (f : PhilLib.Semantics.Translation s t)
  (d : PhilLib.Semantics.Calculus S) (e : PhilLib.Semantics.Calculus T)
  (Γ : PhilLib.Semantics.Theory S) (Δ : PhilLib.Semantics.Theory T) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Semantics.Translation.ProofConservative.{u, v, w, x} {S : Type u} {M : Type v} {T : Type w} {N : Type x}
  {s : PhilLib.Semantics.Satisfaction S M} {t : PhilLib.Semantics.Satisfaction T N}
  (f : @PhilLib.Semantics.Translation S M T N s t) (d : PhilLib.Semantics.Calculus S)
  (e : PhilLib.Semantics.Calculus T) (Γ : PhilLib.Semantics.Theory S) (Δ : PhilLib.Semantics.Theory T) : Prop
```

</details>

## PhilLib.Foundations.WitnessTransfer

[Source](../PhilLib/Foundations/WitnessTransfer.lean) · [Guide](WitnessTransfer.md) · [PhilLib.Foundations.WitnessTransfer](Audit.md#phillibfoundationswitnesstransfer) · 1 entries

Exact image conditions for retaining counterexamples and sufficient translations of observational failures.

[10 theorems in this module](Theorems.md#phillibfoundationswitnesstransfer)

### [`PhilLib.Comparison.Hits`](../PhilLib/Foundations/WitnessTransfer.lean#L20)

`def` · An admissible presentation reaches at least one point of the given region.

```lean
PhilLib.Comparison.Hits.{u, v} {M : Type u} {N : Type v} (f : N → M) (region : M → Prop) : Prop
```

## PhilLib.Language.BeliefContent

[Source](../PhilLib/Language/BeliefContent.lean) · [Guide](Alignment.md) · [PhilLib.Language.BeliefContent](Audit.md#philliblanguagebeliefcontent) · 1 entries

Belief reports across nonempty speaker views, sets of scientific alternatives and observation at one presented world.

[5 theorems in this module](Theorems.md#philliblanguagebeliefcontent)

### [`PhilLib.Language.BeliefContent.projected`](../PhilLib/Language/BeliefContent.lean#L18)

`def` · A belief profile under a map that forgets some differences between worlds.

```lean
PhilLib.Language.BeliefContent.projected {W A : Type} (f : W → A)
  (s : PhilLib.Language.Implicature.View W) : PhilLib.Language.Implicature.View A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.BeliefContent.projected {W A : Type} (f : W → A) (s : PhilLib.Language.Implicature.View W) :
  PhilLib.Language.Implicature.View A
```

</details>

## PhilLib.Language.Boundaries

[Source](../PhilLib/Language/Boundaries.lean) · [Guide](CoreRelations.md) · [PhilLib.Language.Boundaries](Audit.md#philliblanguageboundaries) · 1 entries

Referential substitution and finite tolerance tests.

[5 theorems in this module](Theorems.md#philliblanguageboundaries)

### [`PhilLib.Vagueness.Tolerant`](../PhilLib/Language/Boundaries.lean#L33)

`def` · Tolerance through a specified finite series.

```lean
PhilLib.Vagueness.Tolerant (n : Nat) (p : Nat → Prop) : Prop
```

## PhilLib.Language.Character

[Source](../PhilLib/Language/Character.lean) · [Guide](LangRelations.md) · [PhilLib.Language.Character](Audit.md#philliblanguagecharacter) · 12 entries

Two dimensions separate context of use from circumstance. Terms supply objects or uniquely satisfied descriptions. Sentences supply truth conditions in a fixed structure.

[11 theorems in this module](Theorems.md#philliblanguagecharacter)

### [`PhilLib.Language.Character.Contribution`](../PhilLib/Language/Character.lean#L18)

`inductive` · Two possible contributions of a singular term in a context.

```lean
PhilLib.Language.Character.Contribution (W D : Type) : Type
```

### [`PhilLib.Language.Character.denote`](../PhilLib/Language/Character.lean#L23)

`def` · Extensional evaluation forgets how the contribution was presented.

```lean
PhilLib.Language.Character.denote {W D : Type} :
  PhilLib.Language.Character.Contribution W D → W → D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Character.denote {W D : Type} : PhilLib.Language.Character.Contribution W D → W → D
```

</details>

### [`PhilLib.Language.Character.Term`](../PhilLib/Language/Character.lean#L28)

`abbrev` · A term character supplies a contribution for each context of use.

```lean
PhilLib.Language.Character.Term (C W D : Type) : Type
```

### [`PhilLib.Language.Character.Direct`](../PhilLib/Language/Character.lean#L31)

`def` · The contextual contribution of a directly referring term is the object itself.

```lean
PhilLib.Language.Character.Direct {C W D : Type} (t : PhilLib.Language.Character.Term C W D) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Character.Direct {C W D : Type} (t : PhilLib.Language.Character.Term C W D) : Prop
```

</details>

### [`PhilLib.Language.Character.RigidAtUse`](../PhilLib/Language/Character.lean#L34)

`def` · Variation of circumstance leaves designation unchanged when the context is fixed.

```lean
PhilLib.Language.Character.RigidAtUse {C W D : Type}
  (t : PhilLib.Language.Character.Term C W D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Character.RigidAtUse {C W D : Type} (t : PhilLib.Language.Character.Term C W D) : Prop
```

</details>

### [`PhilLib.Language.Character.Constant`](../PhilLib/Language/Character.lean#L37)

`def` · The content supplied by a character is independent of the context.

```lean
PhilLib.Language.Character.Constant {C A : Type} (t : C → A) : Prop
```

### [`PhilLib.Language.Character.speaker`](../PhilLib/Language/Character.lean#L40)

`def` · A pure agent indexical takes the agent of a context as its contribution.

```lean
PhilLib.Language.Character.speaker {C W D : Type} (agent : C → D) :
  PhilLib.Language.Character.Term C W D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Character.speaker {C W D : Type} (agent : C → D) : PhilLib.Language.Character.Term C W D
```

</details>

### [`PhilLib.Language.Character.singleton`](../PhilLib/Language/Character.lean#L43)

`def` · A uniquely identifying condition with a constant bearer.

```lean
PhilLib.Language.Character.singleton {W D : Type} (d : D) : PhilLib.Language.Description W D
```

### [`PhilLib.Language.Character.Sentence`](../PhilLib/Language/Character.lean#L103)

`abbrev` · A sentence character is represented by its truth conditions at each context.

```lean
PhilLib.Language.Character.Sentence (C W : Type) : Type
```

### [`PhilLib.Language.Character.AtUse`](../PhilLib/Language/Character.lean#L106)

`def` · Truth in each context at its own circumstance, within a fixed structure.

```lean
PhilLib.Language.Character.AtUse {C W : Type} (actual : C → W)
  (s : PhilLib.Language.Character.Sentence C W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Character.AtUse {C W : Type} (actual : C → W) (s : PhilLib.Language.Character.Sentence C W) :
  Prop
```

</details>

### [`PhilLib.Language.Character.Everywhere`](../PhilLib/Language/Character.lean#L109)

`def` · Every content expressed is true throughout the space of circumstances.

```lean
PhilLib.Language.Character.Everywhere {C W : Type}
  (s : PhilLib.Language.Character.Sentence C W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Character.Everywhere {C W : Type} (s : PhilLib.Language.Character.Sentence C W) : Prop
```

</details>

### [`PhilLib.Language.Character.actually`](../PhilLib/Language/Character.lean#L112)

`def` · Actuality resets the circumstance while keeping the context fixed.

```lean
PhilLib.Language.Character.actually {C W : Type} (actual : C → W)
  (s : PhilLib.Language.Character.Sentence C W) : PhilLib.Language.Character.Sentence C W
```

## PhilLib.Language.DescriptionSyntax

[Source](../PhilLib/Language/DescriptionSyntax.lean) · [Guide](Semantics.md) · [PhilLib.Language.DescriptionSyntax](Audit.md#philliblanguagedescriptionsyntax) · 8 entries

A deeply embedded monadic language with equality binds a new variable with Option. Closed descriptions are quantified formulas. Predicates range over a fixed, possibly empty domain.

[7 theorems in this module](Theorems.md#philliblanguagedescriptionsyntax)

### [`PhilLib.Language.Monadic.Formula`](../PhilLib/Language/DescriptionSyntax.lean#L17)

`inductive` · Formulas with unary predicates P, equality and free variables V.

```lean
PhilLib.Language.Monadic.Formula (P : Type) : Type → Type 1
```

### [`PhilLib.Language.Monadic.extend`](../PhilLib/Language/DescriptionSyntax.lean#L27)

`def` · Add the witness for a freshly bound variable to a variable assignment.

```lean
PhilLib.Language.Monadic.extend {V D : Type} (ρ : V → D) (d : D) : Option V → D
```

### [`PhilLib.Language.Monadic.eval`](../PhilLib/Language/DescriptionSyntax.lean#L32)

`def` · Interpret formulas by structural recursion, with genuine identity as equality.

```lean
PhilLib.Language.Monadic.eval {P D : Type} (I : P → D → Prop) {V : Type} (ρ : V → D) :
  PhilLib.Language.Monadic.Formula P V → Prop
```

### [`PhilLib.Language.Monadic.Sentence`](../PhilLib/Language/DescriptionSyntax.lean#L40)

`abbrev` · A sentence has no free variables.

```lean
PhilLib.Language.Monadic.Sentence (P : Type) : Type 1
```

### [`PhilLib.Language.Monadic.holds`](../PhilLib/Language/DescriptionSyntax.lean#L43)

`def` · Satisfaction by unary relations on a fixed domain, which may be empty.

```lean
PhilLib.Language.Monadic.holds {P : Type} (D : Type) :
  PhilLib.Semantics.Satisfaction (PhilLib.Language.Monadic.Sentence P) (P → D → Prop)
```

### [`PhilLib.Language.Monadic.rename`](../PhilLib/Language/DescriptionSyntax.lean#L47)

`def` · Rename predicate symbols while leaving the binding structure intact.

```lean
PhilLib.Language.Monadic.rename {P Q : Type} (f : P → Q) {V : Type} :
  PhilLib.Language.Monadic.Formula P V → PhilLib.Language.Monadic.Formula Q V
```

### [`PhilLib.Language.Monadic.translation`](../PhilLib/Language/DescriptionSyntax.lean#L64)

`def` · Interpretation of the original predicate vocabulary within the new one.

```lean
PhilLib.Language.Monadic.translation {P Q : Type} (D : Type) (f : P → Q) :
  PhilLib.Semantics.Translation (PhilLib.Language.Monadic.holds D)
    (PhilLib.Language.Monadic.holds D)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Monadic.translation {P Q : Type} (D : Type) (f : P → Q) :
  @PhilLib.Semantics.Translation (PhilLib.Language.Monadic.Sentence P) (P → D → Prop)
    (PhilLib.Language.Monadic.Sentence Q) (Q → D → Prop) (@PhilLib.Language.Monadic.holds P D)
    (@PhilLib.Language.Monadic.holds Q D)
```

</details>

### [`PhilLib.Language.Monadic.description`](../PhilLib/Language/DescriptionSyntax.lean#L77)

`def` · The unique F is G when the flag is false, and is not G when the flag is true.
Inside the second existential, some none denotes the first bound variable.

```lean
PhilLib.Language.Monadic.description {P : Type} (F G : P) (negative : Bool) :
  PhilLib.Language.Monadic.Sentence P
```

## PhilLib.Language.Descriptions

[Source](../PhilLib/Language/Descriptions.lean) · [Guide](Interactions.md) · [PhilLib.Language.Descriptions](Audit.md#philliblanguagedescriptions) · 7 entries

Partial descriptions take unique existence as a presupposition. A separate modal comparison assumes a unique bearer at every world and tests both scopes against all world-indexed predicates.

[8 theorems in this module](Theorems.md#philliblanguagedescriptions)

### [`PhilLib.Language.PartialTruth`](../PhilLib/Language/Descriptions.lean#L17)

`structure` · A partial proposition has distinct truth and falsity conditions.

```lean
PhilLib.Language.PartialTruth : Type
```

### [`PhilLib.Language.PartialTruth.Defined`](../PhilLib/Language/Descriptions.lean#L23)

`def` · The partial reading receives either positive or negative support.

```lean
PhilLib.Language.PartialTruth.Defined (p : PhilLib.Language.PartialTruth) : Prop
```

### [`PhilLib.Language.presupposing`](../PhilLib/Language/Descriptions.lean#L26)

`def` · Negative predication preserves the presupposition of unique existence.

```lean
PhilLib.Language.presupposing {D : Type} (F G : D → Prop) : PhilLib.Language.PartialTruth
```

### [`PhilLib.Language.Description`](../PhilLib/Language/Descriptions.lean#L59)

`structure` · A description with a unique, possibly varying bearer at each world.

```lean
PhilLib.Language.Description (W D : Type) : Type
```

### [`PhilLib.Language.Description.Dicto`](../PhilLib/Language/Descriptions.lean#L70)

`def` · Apply the predicate to the bearer at each world.

```lean
PhilLib.Language.Description.Dicto {D W : Type} (a : PhilLib.Language.Description W D)
  (G : W → D → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Description.Dicto {D W : Type} (a : PhilLib.Language.Description W D) (G : W → D → Prop) : Prop
```

</details>

### [`PhilLib.Language.Description.Re`](../PhilLib/Language/Descriptions.lean#L73)

`def` · Keep the bearer at w fixed across all worlds.

```lean
PhilLib.Language.Description.Re {D W : Type} (a : PhilLib.Language.Description W D) (w : W)
  (G : W → D → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Description.Re {D W : Type} (a : PhilLib.Language.Description W D) (w : W) (G : W → D → Prop) :
  Prop
```

</details>

### [`PhilLib.Language.Description.varies`](../PhilLib/Language/Descriptions.lean#L99)

`def` · The unique bearer coincides with the world label on the two-world space.

```lean
PhilLib.Language.Description.varies : PhilLib.Language.Description Bool Bool
```

## PhilLib.Language.Designation

[Source](../PhilLib/Language/Designation.lean) · [Guide](Alignment.md) · [PhilLib.Language.Designation](Audit.md#philliblanguagedesignation) · 3 entries

Encoding counterpart quantification by partial singular terms, with optional stability and total designation.

[7 theorems in this module](Theorems.md#philliblanguagedesignation)

### [`PhilLib.Language.Designation.GuardedCode`](../PhilLib/Language/Designation.lean#L23)

`def` · Every predicate has the same necessity verdict under guarded
predication of one partial term as under the candidate relation.

```lean
PhilLib.Language.Designation.GuardedCode {W D : Type} (a : PhilLib.Worlds.Atlas W D) (x : D)
  (w : W) (C : PhilLib.Relation D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Designation.GuardedCode {W D : Type} (a : PhilLib.Worlds.Atlas W D) (x : D) (w : W)
  (C : PhilLib.Relation D) : Prop
```

</details>

### [`PhilLib.Language.Designation.RequiredCode`](../PhilLib/Language/Designation.lean#L27)

`def` · The term must also supply a bearer for every required predication.

```lean
PhilLib.Language.Designation.RequiredCode {W D : Type} (a : PhilLib.Worlds.Atlas W D) (x : D)
  (w : W) (C : PhilLib.Relation D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Designation.RequiredCode {W D : Type} (a : PhilLib.Worlds.Atlas W D) (x : D) (w : W)
  (C : PhilLib.Relation D) : Prop
```

</details>

### [`PhilLib.Language.Designation.StableCode`](../PhilLib/Language/Designation.lean#L31)

`def` · Where defined, the term must retain its bearer.

```lean
PhilLib.Language.Designation.StableCode {W D : Type} (a : PhilLib.Worlds.Atlas W D) (x : D)
  (w : W) (C : PhilLib.Relation D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Designation.StableCode {W D : Type} (a : PhilLib.Worlds.Atlas W D) (x : D) (w : W)
  (C : PhilLib.Relation D) : Prop
```

</details>

## PhilLib.Language.Externalism

[Source](../PhilLib/Language/Externalism.lean) · [Guide](LangRelations.md) · [PhilLib.Language.Externalism](Audit.md#philliblanguageexternalism) · 15 entries

Profiles distinguish narrow psychological state, lexical meaning and extension of a term across uses. An optional environment variable and cross-use extension law have separate roles.

[13 theorems in this module](Theorems.md#philliblanguageexternalism)

### [`PhilLib.Language.Externalism.Profile`](../PhilLib/Language/Externalism.lean#L17)

`structure` · Observations of uses, with a common equality test at each of three levels.

```lean
PhilLib.Language.Externalism.Profile (X I M E : Type) : Type
```

### [`PhilLib.Language.Externalism.Internal`](../PhilLib/Language/Externalism.lean#L23)

`def` · Narrow psychological duplicates cannot differ in lexical meaning.

```lean
PhilLib.Language.Externalism.Internal {X I M E : Type}
  (p : PhilLib.Language.Externalism.Profile X I M E) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Externalism.Internal {X I M E : Type} (p : PhilLib.Language.Externalism.Profile X I M E) : Prop
```

</details>

### [`PhilLib.Language.Externalism.Fixes`](../PhilLib/Language/Externalism.lean#L26)

`def` · Sameness of meaning suffices for sameness of extension across the compared uses.

```lean
PhilLib.Language.Externalism.Fixes {X I M E : Type}
  (p : PhilLib.Language.Externalism.Profile X I M E) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Externalism.Fixes {X I M E : Type} (p : PhilLib.Language.Externalism.Profile X I M E) : Prop
```

</details>

### [`PhilLib.Language.Externalism.Twins`](../PhilLib/Language/Externalism.lean#L29)

`def` · Narrow duplicates differ in extension.

```lean
PhilLib.Language.Externalism.Twins {X I M E : Type}
  (p : PhilLib.Language.Externalism.Profile X I M E) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Externalism.Twins {X I M E : Type} (p : PhilLib.Language.Externalism.Profile X I M E) : Prop
```

</details>

### [`PhilLib.Language.Externalism.Variation`](../PhilLib/Language/Externalism.lean#L33)

`def` · Narrow duplicates differ in meaning.

```lean
PhilLib.Language.Externalism.Variation {X I M E : Type}
  (p : PhilLib.Language.Externalism.Profile X I M E) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Externalism.Variation {X I M E : Type} (p : PhilLib.Language.Externalism.Profile X I M E) :
  Prop
```

</details>

### [`PhilLib.Language.Externalism.Joint`](../PhilLib/Language/Externalism.lean#L37)

`def` · A proposed environment variable and narrow state jointly determine meaning.

```lean
PhilLib.Language.Externalism.Joint {X I M E H : Type} (env : X → H)
  (p : PhilLib.Language.Externalism.Profile X I M E) : Prop
```

### [`PhilLib.Language.Externalism.Across`](../PhilLib/Language/Externalism.lean#L41)

`def` · A meaning difference is witnessed across different environments at fixed state.

```lean
PhilLib.Language.Externalism.Across {X I M E H : Type} (env : X → H)
  (p : PhilLib.Language.Externalism.Profile X I M E) : Prop
```

### [`PhilLib.Language.Externalism.Pair`](../PhilLib/Language/Externalism.lean#L69)

`abbrev` · Two uses by narrow duplicates, with one Boolean code each for meaning and extension.

```lean
PhilLib.Language.Externalism.Pair : Type
```

### [`PhilLib.Language.Externalism.pair`](../PhilLib/Language/Externalism.lean#L72)

`def` · Agreement of narrow state leaves open how meaning and extension vary.

```lean
PhilLib.Language.Externalism.pair (meaning extension : Bool → Bool) :
  PhilLib.Language.Externalism.Pair
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Externalism.pair (meaning extension : Bool → Bool) : PhilLib.Language.Externalism.Pair
```

</details>

### [`PhilLib.Language.Externalism.lexical`](../PhilLib/Language/Externalism.lean#L116)

`def` · A singular term supplies content in context and denotes at that context's circumstance.

```lean
PhilLib.Language.Externalism.lexical {X I W D : Type} (state : X → I) (actual : X → W)
  (t : PhilLib.Language.Character.Term X W D) :
  PhilLib.Language.Externalism.Profile X I (PhilLib.Language.Character.Contribution W D) D
```

### [`PhilLib.Language.Externalism.Water.Use`](../PhilLib/Language/Externalism.lean#L148)

`inductive` · Two uses of a kind term in 1750, before local chemical identification.

```lean
PhilLib.Language.Externalism.Water.Use : Type
```

### [`PhilLib.Language.Externalism.Water.Sample`](../PhilLib/Language/Externalism.lean#L153)

`inductive` · Three samples with familiar appearances, including two different
samples of ordinary water.

```lean
PhilLib.Language.Externalism.Water.Sample : Type
```

### [`PhilLib.Language.Externalism.Water.chemistry`](../PhilLib/Language/Externalism.lean#L158)

`def` · Classification by underlying constitution, fixed for this thought experiment.

```lean
PhilLib.Language.Externalism.Water.chemistry : PhilLib.Language.Externalism.Water.Sample → Bool
```

### [`PhilLib.Language.Externalism.Water.exemplar`](../PhilLib/Language/Externalism.lean#L164)

`def` · The normal local samples that anchor the uses. These are successful
exemplars, not arbitrary objects at which a speaker happens to point.

```lean
PhilLib.Language.Externalism.Water.exemplar :
  PhilLib.Language.Externalism.Water.Use → PhilLib.Language.Externalism.Water.Sample
```

### [`PhilLib.Language.Externalism.Water.usage`](../PhilLib/Language/Externalism.lean#L170)

`def` · The local extension consists of all samples in the exemplar's class.
Changing the classification changes what counts as the same liquid.

```lean
PhilLib.Language.Externalism.Water.usage {K M : Type}
  (classify : PhilLib.Language.Externalism.Water.Sample → K)
  (meaning : PhilLib.Language.Externalism.Water.Use → M) :
  PhilLib.Language.Externalism.Profile PhilLib.Language.Externalism.Water.Use Unit M
    (PhilLib.Language.Externalism.Water.Sample → Prop)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Externalism.Water.usage {K M : Type} (classify : PhilLib.Language.Externalism.Water.Sample → K)
  (meaning : PhilLib.Language.Externalism.Water.Use → M) :
  PhilLib.Language.Externalism.Profile PhilLib.Language.Externalism.Water.Use Unit M
    (PhilLib.Language.Externalism.Water.Sample → Prop)
```

</details>

## PhilLib.Language.FirstOrderBridge

[Source](../PhilLib/Language/FirstOrderBridge.lean) · [Guide](LogicP2.md) · [PhilLib.Language.FirstOrderBridge](Audit.md#philliblanguagefirstorderbridge) · 9 entries

The monadic language embeds into a first-order signature extended by binary predicates. A separate sentence pair tests witness scope.

[5 theorems in this module](Theorems.md#philliblanguagefirstorderbridge)

### [`PhilLib.Language.Monadic.Predicate`](../PhilLib/Language/FirstOrderBridge.lean#L17)

`inductive` · Keep unary and binary predicate symbols distinct.

```lean
PhilLib.Language.Monadic.Predicate (P B : Type) : Nat → Type
```

### [`PhilLib.Language.Monadic.relational`](../PhilLib/Language/FirstOrderBridge.lean#L22)

`def` · No constants are needed, even when the object domain is empty.

```lean
PhilLib.Language.Monadic.relational (P B : Type) : PhilLib.FO.Signature
```

### [`PhilLib.Language.Monadic.intoFO`](../PhilLib/Language/FirstOrderBridge.lean#L27)

`def` · Translate every monadic formula, preserving binder depth and equality.

```lean
PhilLib.Language.Monadic.intoFO {P : Type} (B : Type) {V : Type} :
  PhilLib.Language.Monadic.Formula P V →
    PhilLib.FO.Formula (PhilLib.Language.Monadic.relational P B) V
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Monadic.intoFO {P : Type} (B : Type) {V : Type} :
  PhilLib.Language.Monadic.Formula P V → PhilLib.FO.Formula (PhilLib.Language.Monadic.relational P B) V
```

</details>

### [`PhilLib.Language.Monadic.unaryPart`](../PhilLib/Language/FirstOrderBridge.lean#L35)

`def` · Forget all binary predicates and read a unary tuple as its sole member.

```lean
PhilLib.Language.Monadic.unaryPart {P B D : Type}
  (m : PhilLib.FO.Model (PhilLib.Language.Monadic.relational P B) D) : P → D → Prop
```

### [`PhilLib.Language.Monadic.expandRelations`](../PhilLib/Language/FirstOrderBridge.lean#L39)

`def` · Interpret unary and binary predicate symbols on the same objects.

```lean
PhilLib.Language.Monadic.expandRelations {P B D : Type} (I : P → D → Prop)
  (R : B → D → D → Prop) : PhilLib.FO.Model (PhilLib.Language.Monadic.relational P B) D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Monadic.expandRelations {P B D : Type} (I : P → D → Prop) (R : B → D → D → Prop) :
  PhilLib.FO.Model (PhilLib.Language.Monadic.relational P B) D
```

</details>

### [`PhilLib.Language.Monadic.firstOrder`](../PhilLib/Language/FirstOrderBridge.lean#L59)

`def` · A conservative change of vocabulary for sentences.

```lean
PhilLib.Language.Monadic.firstOrder (P B D : Type) :
  PhilLib.Semantics.Translation (PhilLib.Language.Monadic.holds D) (PhilLib.FO.holds D)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Monadic.firstOrder (P B D : Type) :
  @PhilLib.Semantics.Translation (PhilLib.Language.Monadic.Sentence P) (P → D → Prop)
    (PhilLib.FO.Formula (PhilLib.Language.Monadic.relational P B) Empty)
    (PhilLib.FO.Model (PhilLib.Language.Monadic.relational P B) D) (@PhilLib.Language.Monadic.holds P D)
    (@PhilLib.FO.holds (PhilLib.Language.Monadic.relational P B) D)
```

</details>

### [`PhilLib.Language.Monadic.pair`](../PhilLib/Language/FirstOrderBridge.lean#L77)

`def` · The binary formula Rxy with its arguments in the indicated order.

```lean
PhilLib.Language.Monadic.pair {P B V : Type} (b : B) (x y : V) :
  PhilLib.FO.Formula (PhilLib.Language.Monadic.relational P B) V
```

### [`PhilLib.Language.Monadic.dependent`](../PhilLib/Language/FirstOrderBridge.lean#L81)

`def` · Every object bears the relation to some possibly different object.

```lean
PhilLib.Language.Monadic.dependent {P B : Type} (b : B) :
  PhilLib.FO.Formula (PhilLib.Language.Monadic.relational P B) Empty
```

### [`PhilLib.Language.Monadic.uniform`](../PhilLib/Language/FirstOrderBridge.lean#L85)

`def` · A single object is related from every object.

```lean
PhilLib.Language.Monadic.uniform {P B : Type} (b : B) :
  PhilLib.FO.Formula (PhilLib.Language.Monadic.relational P B) Empty
```

## PhilLib.Language.FixedPointTruth

[Source](../PhilLib/Language/FixedPointTruth.lean) · [Guide](LanguageCompletion.md) · [PhilLib.Language.FixedPointTruth](Audit.md#philliblanguagefixedpointtruth) · 11 entries

Names designate finite propositional sentences containing ground letters and truth ascriptions. The jump uses both positive and negative support with strong Kleene operations on consistent values.

[15 theorems in this module](Theorems.md#philliblanguagefixedpointtruth)

### [`PhilLib.Language.FixedPointTruth.Sentence`](../PhilLib/Language/FixedPointTruth.lean#L21)

`abbrev` · Ground letters and truth ascriptions to sentence names share a formula grammar.

```lean
PhilLib.Language.FixedPointTruth.Sentence (A N : Type) : Type
```

### [`PhilLib.Language.FixedPointTruth.Scheme`](../PhilLib/Language/FixedPointTruth.lean#L24)

`structure` · A reference system assigns each name a sentence and each ground letter a truth value.

```lean
PhilLib.Language.FixedPointTruth.Scheme (A N : Type) : Type
```

### [`PhilLib.Language.FixedPointTruth.says`](../PhilLib/Language/FixedPointTruth.lean#L29)

`def` · The atom asserting truth of the sentence named by i.

```lean
PhilLib.Language.FixedPointTruth.says {A N : Type} (i : N) :
  PhilLib.Language.FixedPointTruth.Sentence A N
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.FixedPointTruth.says {A N : Type} (i : N) : PhilLib.Language.FixedPointTruth.Sentence A N
```

</details>

### [`PhilLib.Language.FixedPointTruth.Refines`](../PhilLib/Language/FixedPointTruth.lean#L32)

`def` · A valuation grows by retaining both kinds of support.

```lean
PhilLib.Language.FixedPointTruth.Refines (u v : PhilLib.ManyValued.Value) : Prop
```

### [`PhilLib.Language.FixedPointTruth.unionValue`](../PhilLib/Language/FixedPointTruth.lean#L57)

`def` · The two supports at the union of a sequence of approximations.

```lean
PhilLib.Language.FixedPointTruth.unionValue (f : Nat → PhilLib.ManyValued.Value) :
  PhilLib.ManyValued.Value
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.FixedPointTruth.unionValue (f : Nat → PhilLib.ManyValued.Value) : PhilLib.ManyValued.Value
```

</details>

### [`PhilLib.Language.FixedPointTruth.input`](../PhilLib/Language/FixedPointTruth.lean#L106)

`def` · Ground atoms are settled. A truth ascription consults the current approximation.

```lean
PhilLib.Language.FixedPointTruth.input {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (v : N → PhilLib.ManyValued.Value) :
  A ⊕ N → PhilLib.ManyValued.Value
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.FixedPointTruth.input {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N)
  (v : N → PhilLib.ManyValued.Value) : Sum A N → PhilLib.ManyValued.Value
```

</details>

### [`PhilLib.Language.FixedPointTruth.jump`](../PhilLib/Language/FixedPointTruth.lean#L109)

`def` · Evaluate every named sentence at the preceding assignment.

```lean
PhilLib.Language.FixedPointTruth.jump {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (v : N → PhilLib.ManyValued.Value) (i : N) :
  PhilLib.ManyValued.Value
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.FixedPointTruth.jump {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N)
  (v : N → PhilLib.ManyValued.Value) (i : N) : PhilLib.ManyValued.Value
```

</details>

### [`PhilLib.Language.FixedPointTruth.Transparent`](../PhilLib/Language/FixedPointTruth.lean#L112)

`def` · Transparency for named sentences requires agreement of both supports.

```lean
PhilLib.Language.FixedPointTruth.Transparent {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (v : N → PhilLib.ManyValued.Value) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.FixedPointTruth.Transparent {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N)
  (v : N → PhilLib.ManyValued.Value) : Prop
```

</details>

### [`PhilLib.Language.FixedPointTruth.stage`](../PhilLib/Language/FixedPointTruth.lean#L123)

`def` · Initially no truth ascription has support.

```lean
PhilLib.Language.FixedPointTruth.stage {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) : Nat → N → PhilLib.ManyValued.Value
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.FixedPointTruth.stage {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N) :
  Nat → N → PhilLib.ManyValued.Value
```

</details>

### [`PhilLib.Language.FixedPointTruth.least`](../PhilLib/Language/FixedPointTruth.lean#L149)

`def` · The union of all finite stages.

```lean
PhilLib.Language.FixedPointTruth.least {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (i : N) : PhilLib.ManyValued.Value
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.FixedPointTruth.least {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N) (i : N) :
  PhilLib.ManyValued.Value
```

</details>

### [`PhilLib.Language.FixedPointTruth.Grounded`](../PhilLib/Language/FixedPointTruth.lean#L197)

`def` · A sentence is grounded when its value is settled at the least fixed point.

```lean
PhilLib.Language.FixedPointTruth.Grounded {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (i : N) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.FixedPointTruth.Grounded {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N)
  (i : N) : Prop
```

</details>

## PhilLib.Language.GodelSchmidt

[Source](../PhilLib/Language/GodelSchmidt.lean) · [Guide](CaseFidelity.md) · [PhilLib.Language.GodelSchmidt](Audit.md#philliblanguagegodelschmidt) · 8 entries

A naming chain with a teacher and a learner, separating discovery, public credit and a fresh naming.

[11 theorems in this module](Theorems.md#philliblanguagegodelschmidt)

### [`PhilLib.Language.GodelSchmidt.Person`](../PhilLib/Language/GodelSchmidt.lean#L22)

`inductive` · The two people in the fictional dispute over authorship.

```lean
PhilLib.Language.GodelSchmidt.Person : Type
```

### [`PhilLib.Language.GodelSchmidt.Use`](../PhilLib/Language/GodelSchmidt.lean#L28)

`inductive` · Three occasions of using the name, ordered from the initial naming to the learner.

```lean
PhilLib.Language.GodelSchmidt.Use : Type
```

### [`PhilLib.Language.GodelSchmidt.Report`](../PhilLib/Language/GodelSchmidt.lean#L36)

`structure` · Discovery and public credit for the same result. Either predicate may have
no instances or multiple instances. Neither predicate determines the name history.

```lean
PhilLib.Language.GodelSchmidt.Report : Type
```

### [`PhilLib.Language.GodelSchmidt.fiction`](../PhilLib/Language/GodelSchmidt.lean#L41)

`def` · Kripke's imagined misattribution, with Schmidt as the sole discoverer.

```lean
PhilLib.Language.GodelSchmidt.fiction : PhilLib.Language.GodelSchmidt.Report
```

### [`PhilLib.Language.GodelSchmidt.relay`](../PhilLib/Language/GodelSchmidt.lean#L45)

`def` · Both readings keep the first borrowing. The flag admits the last link
only when the learner's use counts as a successful borrowing.

```lean
PhilLib.Language.GodelSchmidt.relay (lastLink : Bool) :
  PhilLib.Language.Transmission.History PhilLib.Language.GodelSchmidt.Use
    PhilLib.Language.GodelSchmidt.Person
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.GodelSchmidt.relay (lastLink : Bool) :
  PhilLib.Language.Transmission.History PhilLib.Language.GodelSchmidt.Use PhilLib.Language.GodelSchmidt.Person
```

</details>

### [`PhilLib.Language.GodelSchmidt.ByDescription`](../PhilLib/Language/GodelSchmidt.lean#L52)

`def` · The first two uses keep their source. The learner's referent is the sole
satisfier of the associated description, if one exists.

```lean
PhilLib.Language.GodelSchmidt.ByDescription (F : PhilLib.Language.GodelSchmidt.Person → Prop)
  (r : PhilLib.Language.GodelSchmidt.Use → PhilLib.Language.GodelSchmidt.Person) : Prop
```

### [`PhilLib.Language.GodelSchmidt.reading`](../PhilLib/Language/GodelSchmidt.lean#L56)

`def` · A candidate interpretation with a specified referent at the disputed use.

```lean
PhilLib.Language.GodelSchmidt.reading (d : PhilLib.Language.GodelSchmidt.Person) :
  PhilLib.Language.GodelSchmidt.Use → PhilLib.Language.GodelSchmidt.Person
```

### [`PhilLib.Language.GodelSchmidt.freshNaming`](../PhilLib/Language/GodelSchmidt.lean#L165)

`def` · A deliberate new naming uses the unique satisfier to fix the learner's
reference. The teacher's borrowing remains in place and the last link is absent.

```lean
PhilLib.Language.GodelSchmidt.freshNaming (F : PhilLib.Language.GodelSchmidt.Person → Prop) :
  PhilLib.Language.Transmission.History PhilLib.Language.GodelSchmidt.Use
    PhilLib.Language.GodelSchmidt.Person
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.GodelSchmidt.freshNaming (F : PhilLib.Language.GodelSchmidt.Person → Prop) :
  PhilLib.Language.Transmission.History PhilLib.Language.GodelSchmidt.Use PhilLib.Language.GodelSchmidt.Person
```

</details>

## PhilLib.Language.Implicature

[Source](../PhilLib/Language/Implicature.lean) · [Guide](LanguageCompletion.md) · [PhilLib.Language.Implicature](Audit.md#philliblanguageimplicature) · 15 entries

Competing utterances must strictly strengthen the literal assertion. A relevance policy and a norm for assertion constrain what the speaker may choose.

[13 theorems in this module](Theorems.md#philliblanguageimplicature)

### [`PhilLib.Language.Implicature.Stronger`](../PhilLib/Language/Implicature.lean#L19)

`def` · The second proposition entails the first with a failed converse.

```lean
PhilLib.Language.Implicature.Stronger {W : Type} (p q : PhilLib.Intension W) : Prop
```

### [`PhilLib.Language.Implicature.Choice`](../PhilLib/Language/Implicature.lean#L23)

`def` · The move passes the stipulated test and no relevant strictly stronger
alternative passes it. Equal and incomparable alternatives are ignored.

```lean
PhilLib.Language.Implicature.Choice {W : Type} (p : PhilLib.Intension W)
  (relevant allowed : PhilLib.Intension W → Prop) : Prop
```

### [`PhilLib.Language.Implicature.View`](../PhilLib/Language/Implicature.lean#L40)

`structure` · A nonempty information state for the speaker. No factivity assumption is built in.

```lean
PhilLib.Language.Implicature.View (W : Type) : Type
```

### [`PhilLib.Language.Implicature.Believes`](../PhilLib/Language/Implicature.lean#L45)

`def` · All live possibilities support the proposition.

```lean
PhilLib.Language.Implicature.Believes {W : Type} (s : PhilLib.Language.Implicature.View W)
  (p : PhilLib.Intension W) : Prop
```

### [`PhilLib.Language.Implicature.Weak`](../PhilLib/Language/Implicature.lean#L48)

`def` · The speaker lacks belief in a stronger alternative.

```lean
PhilLib.Language.Implicature.Weak {W : Type} (q : PhilLib.Intension W)
  (s : PhilLib.Language.Implicature.View W) : Prop
```

### [`PhilLib.Language.Implicature.Strong`](../PhilLib/Language/Implicature.lean#L51)

`def` · The speaker believes that the stronger alternative is false.

```lean
PhilLib.Language.Implicature.Strong {W : Type} (q : PhilLib.Intension W)
  (s : PhilLib.Language.Implicature.View W) : Prop
```

### [`PhilLib.Language.Implicature.Settled`](../PhilLib/Language/Implicature.lean#L54)

`def` · The speaker has a settled opinion on the alternative.

```lean
PhilLib.Language.Implicature.Settled {W : Type} (q : PhilLib.Intension W)
  (s : PhilLib.Language.Implicature.View W) : Prop
```

### [`PhilLib.Language.Implicature.certain`](../PhilLib/Language/Implicature.lean#L97)

`def` · A single possibility settles all propositions.

```lean
PhilLib.Language.Implicature.certain {W : Type} (w : W) : PhilLib.Language.Implicature.View W
```

### [`PhilLib.Language.Implicature.Outcome`](../PhilLib/Language/Implicature.lean#L116)

`abbrev` · Which members of a fixed two-person group satisfy the predicate.

```lean
PhilLib.Language.Implicature.Outcome : Type
```

### [`PhilLib.Language.Implicature.someDo`](../PhilLib/Language/Implicature.lean#L119)

`def` · The literal existential assertion.

```lean
PhilLib.Language.Implicature.someDo (w : PhilLib.Language.Implicature.Outcome) : Prop
```

### [`PhilLib.Language.Implicature.allDo`](../PhilLib/Language/Implicature.lean#L122)

`def` · Its universal competitor.

```lean
PhilLib.Language.Implicature.allDo (w : PhilLib.Language.Implicature.Outcome) : Prop
```

### [`PhilLib.Language.Implicature.someNotAll`](../PhilLib/Language/Implicature.lean#L125)

`def` · The enriched assertion that some but not all do.

```lean
PhilLib.Language.Implicature.someNotAll (w : PhilLib.Language.Implicature.Outcome) : Prop
```

### [`PhilLib.Language.Implicature.both`](../PhilLib/Language/Implicature.lean#L128)

`def` · A possibility in which both do.

```lean
PhilLib.Language.Implicature.both : PhilLib.Language.Implicature.Outcome
```

### [`PhilLib.Language.Implicature.one`](../PhilLib/Language/Implicature.lean#L131)

`def` · A possibility in which only one does.

```lean
PhilLib.Language.Implicature.one : PhilLib.Language.Implicature.Outcome
```

### [`PhilLib.Language.Implicature.unsure`](../PhilLib/Language/Implicature.lean#L139)

`def` · Leave open whether the universal is true, while supporting the existential.

```lean
PhilLib.Language.Implicature.unsure :
  PhilLib.Language.Implicature.View PhilLib.Language.Implicature.Outcome
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Implicature.unsure : PhilLib.Language.Implicature.View PhilLib.Language.Implicature.Outcome
```

</details>

## PhilLib.Language.InferentialRole

[Source](../PhilLib/Language/InferentialRole.lean) · [Guide](LanguageCompletion.md) · [PhilLib.Language.InferentialRole](Audit.md#philliblanguageinferentialrole) · 10 entries

An inferential practice is a preorder of single-premise licenses. Its tests for sentence identity are compared with shared truth conditions.

[9 theorems in this module](Theorems.md#philliblanguageinferentialrole)

### [`PhilLib.Language.InferentialRole.Practice`](../PhilLib/Language/InferentialRole.lean#L17)

`structure` · Single-premise licenses with identity and chaining.

```lean
PhilLib.Language.InferentialRole.Practice (S : Type) : Type
```

### [`PhilLib.Language.InferentialRole.semantic`](../PhilLib/Language/InferentialRole.lean#L25)

`def` · An inference is licensed by the proposed truth conditions if it preserves truth.

```lean
PhilLib.Language.InferentialRole.semantic {S W : Type} (v : S → PhilLib.Intension W) :
  PhilLib.Language.InferentialRole.Practice S
```

### [`PhilLib.Language.InferentialRole.SameRole`](../PhilLib/Language/InferentialRole.lean#L29)

`def` · Both the licenses leading to the sentences and those flowing from them coincide.

```lean
PhilLib.Language.InferentialRole.SameRole {S : Type}
  (r : PhilLib.Language.InferentialRole.Practice S) (pq : S × S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.InferentialRole.SameRole {S : Type} (r : PhilLib.Language.InferentialRole.Practice S)
  (pq : Prod S S) : Prop
```

</details>

### [`PhilLib.Language.InferentialRole.Mutual`](../PhilLib/Language/InferentialRole.lean#L34)

`def` · Mutual single-premise derivability.

```lean
PhilLib.Language.InferentialRole.Mutual {S : Type}
  (r : PhilLib.Language.InferentialRole.Practice S) (pq : S × S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.InferentialRole.Mutual {S : Type} (r : PhilLib.Language.InferentialRole.Practice S)
  (pq : Prod S S) : Prop
```

</details>

### [`PhilLib.Language.InferentialRole.SameTruth`](../PhilLib/Language/InferentialRole.lean#L37)

`def` · Agreement of truth conditions over all circumstances in the model.

```lean
PhilLib.Language.InferentialRole.SameTruth {S W : Type} (v : S → PhilLib.Intension W)
  (pq : S × S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.InferentialRole.SameTruth {S W : Type} (v : S → PhilLib.Intension W) (pq : Prod S S) : Prop
```

</details>

### [`PhilLib.Language.InferentialRole.Sound`](../PhilLib/Language/InferentialRole.lean#L49)

`def` · All licensed steps preserve truth.

```lean
PhilLib.Language.InferentialRole.Sound {S W : Type}
  (r : PhilLib.Language.InferentialRole.Practice S) (v : S → PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.InferentialRole.Sound {S W : Type} (r : PhilLib.Language.InferentialRole.Practice S)
  (v : S → PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Language.InferentialRole.Complete`](../PhilLib/Language/InferentialRole.lean#L53)

`def` · The practice licenses every step that preserves truth.

```lean
PhilLib.Language.InferentialRole.Complete {S W : Type}
  (r : PhilLib.Language.InferentialRole.Practice S) (v : S → PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.InferentialRole.Complete {S W : Type} (r : PhilLib.Language.InferentialRole.Practice S)
  (v : S → PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Language.InferentialRole.fromPremise`](../PhilLib/Language/InferentialRole.lean#L76)

`def` · Starting with the practice instead, a circumstance can represent everything
licensed by one supposition.

```lean
PhilLib.Language.InferentialRole.fromPremise {S : Type}
  (r : PhilLib.Language.InferentialRole.Practice S) (p : S) : PhilLib.Intension S
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.InferentialRole.fromPremise {S : Type} (r : PhilLib.Language.InferentialRole.Practice S)
  (p : S) : PhilLib.Intension S
```

</details>

### [`PhilLib.Language.InferentialRole.readings`](../PhilLib/Language/InferentialRole.lean#L104)

`def` · Two letters obtain at opposite circumstances.

```lean
PhilLib.Language.InferentialRole.readings (a : Bool) : PhilLib.Intension Bool
```

### [`PhilLib.Language.InferentialRole.localPractice`](../PhilLib/Language/InferentialRole.lean#L107)

`def` · Restrict the practice to truth preservation at one designated circumstance.

```lean
PhilLib.Language.InferentialRole.localPractice :
  PhilLib.Language.InferentialRole.Practice (PhilLib.ManyValued.Formula Bool)
```

## PhilLib.Language.MaterialInference

[Source](../PhilLib/Language/MaterialInference.lean) · [Guide](MeaningReview.md) · [PhilLib.Language.MaterialInference](Audit.md#philliblanguagematerialinference) · 6 entries

Recover joint material licenses from closed sets of commitments and compare them with the information in the unary fragment.

[7 theorems in this module](Theorems.md#philliblanguagematerialinference)

### [`PhilLib.Language.MaterialInference.Practice`](../PhilLib/Language/MaterialInference.lean#L18)

`structure` · A practice of consequence with premise inclusion and generalized cut.

```lean
PhilLib.Language.MaterialInference.Practice (S : Type) : Type
```

### [`PhilLib.Language.MaterialInference.unary`](../PhilLib/Language/MaterialInference.lean#L29)

`def` · Single-premise extraction discards the jointly licensed inferences.

```lean
PhilLib.Language.MaterialInference.unary {S : Type}
  (m : PhilLib.Language.MaterialInference.Practice S) :
  PhilLib.Language.InferentialRole.Practice S
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.MaterialInference.unary {S : Type} (m : PhilLib.Language.MaterialInference.Practice S) :
  PhilLib.Language.InferentialRole.Practice S
```

</details>

### [`PhilLib.Language.MaterialInference.Closed`](../PhilLib/Language/MaterialInference.lean#L36)

`def` · A body of commitments contains everything licensed by its members.

```lean
PhilLib.Language.MaterialInference.Closed {S : Type}
  (m : PhilLib.Language.MaterialInference.Practice S) (Γ : S → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.MaterialInference.Closed {S : Type} (m : PhilLib.Language.MaterialInference.Practice S)
  (Γ : S → Prop) : Prop
```

</details>

### [`PhilLib.Language.MaterialInference.generated`](../PhilLib/Language/MaterialInference.lean#L50)

`def` · The least extension licenses every consequence supported by a single member.

```lean
PhilLib.Language.MaterialInference.generated {S : Type}
  (r : PhilLib.Language.InferentialRole.Practice S) :
  PhilLib.Language.MaterialInference.Practice S
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.MaterialInference.generated {S : Type} (r : PhilLib.Language.InferentialRole.Practice S) :
  PhilLib.Language.MaterialInference.Practice S
```

</details>

### [`PhilLib.Language.MaterialInference.Letter`](../PhilLib/Language/MaterialInference.lean#L74)

`inductive` · Two material premises and their joint conclusion.

```lean
PhilLib.Language.MaterialInference.Letter : Type
```

### [`PhilLib.Language.MaterialInference.paired`](../PhilLib/Language/MaterialInference.lean#L81)

`def` · Add the single rule from a and b together to c.

```lean
PhilLib.Language.MaterialInference.paired :
  PhilLib.Language.MaterialInference.Practice PhilLib.Language.MaterialInference.Letter
```

## PhilLib.Language.PartialDesignation

[Source](../PhilLib/Language/PartialDesignation.lean) · [Guide](MeaningReview.md) · [PhilLib.Language.PartialDesignation](Audit.md#philliblanguagepartialdesignation) · 5 entries

Separate identity, availability and accessibility in the modal scope test for partial designation.

[5 theorems in this module](Theorems.md#philliblanguagepartialdesignation)

### [`PhilLib.Language.PartialDesignation.Stable`](../PhilLib/Language/PartialDesignation.lean#L18)

`def` · Agreement whenever both ends of an accessible edge have bearers.

```lean
PhilLib.Language.PartialDesignation.Stable {W D : Type} (r : PhilLib.Relation W)
  (b : W → Option D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.PartialDesignation.Stable {W D : Type} (r : PhilLib.Relation W) (b : W → Option D) : Prop
```

</details>

### [`PhilLib.Language.PartialDesignation.Available`](../PhilLib/Language/PartialDesignation.lean#L22)

`def` · An actual bearer is available at every accessible circumstance.

```lean
PhilLib.Language.PartialDesignation.Available {W D : Type} (r : PhilLib.Relation W)
  (b : W → Option D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.PartialDesignation.Available {W D : Type} (r : PhilLib.Relation W) (b : W → Option D) : Prop
```

</details>

### [`PhilLib.Language.PartialDesignation.Guarded`](../PhilLib/Language/PartialDesignation.lean#L27)

`def` · Under the modal operator, predicate the property of the local
bearer if there is one.

```lean
PhilLib.Language.PartialDesignation.Guarded {W D : Type} (r : PhilLib.Relation W)
  (b : W → Option D) (w : W) (g : W → D → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.PartialDesignation.Guarded {W D : Type} (r : PhilLib.Relation W) (b : W → Option D) (w : W)
  (g : W → D → Prop) : Prop
```

</details>

### [`PhilLib.Language.PartialDesignation.Fixed`](../PhilLib/Language/PartialDesignation.lean#L32)

`def` · Predication of a fixed object, still restricted to circumstances
where the term designates.

```lean
PhilLib.Language.PartialDesignation.Fixed {W D : Type} (r : PhilLib.Relation W)
  (b : W → Option D) (w : W) (x : D) (g : W → D → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.PartialDesignation.Fixed {W D : Type} (r : PhilLib.Relation W) (b : W → Option D) (w : W)
  (x : D) (g : W → D → Prop) : Prop
```

</details>

### [`PhilLib.Language.PartialDesignation.Required`](../PhilLib/Language/PartialDesignation.lean#L36)

`def` · Each accessible circumstance must supply a bearer for predication.

```lean
PhilLib.Language.PartialDesignation.Required {W D : Type} (r : PhilLib.Relation W)
  (b : W → Option D) (w : W) (g : W → D → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.PartialDesignation.Required {W D : Type} (r : PhilLib.Relation W) (b : W → Option D) (w : W)
  (g : W → D → Prop) : Prop
```

</details>

## PhilLib.Language.Projection

[Source](../PhilLib/Language/Projection.lean) · [Guide](LangRelations.md) · [PhilLib.Language.Projection](Audit.md#philliblanguageprojection) · 10 entries

Three conjunctions on consistent partial truth values determine when gaps survive. The model compares definedness on ordered pairs and recovers unique existence for a definite description.

[11 theorems in this module](Theorems.md#philliblanguageprojection)

### [`PhilLib.Language.Projection.Inputs`](../PhilLib/Language/Projection.lean#L16)

`abbrev` · Inputs in surface order.

```lean
PhilLib.Language.Projection.Inputs : Type
```

### [`PhilLib.Language.Projection.missing`](../PhilLib/Language/Projection.lean#L19)

`def` · A gap representing an unmet presupposition.

```lean
PhilLib.Language.Projection.missing : PhilLib.Language.PartialTruth
```

### [`PhilLib.Language.Projection.assertion`](../PhilLib/Language/Projection.lean#L22)

`def` · A total assertion in the classical metalanguage.

```lean
PhilLib.Language.Projection.assertion (P : Prop) : PhilLib.Language.PartialTruth
```

### [`PhilLib.Language.Projection.weak`](../PhilLib/Language/Projection.lean#L25)

`def` · Weak Kleene conjunction projects a gap from either input.

```lean
PhilLib.Language.Projection.weak (v : PhilLib.Language.Projection.Inputs) :
  PhilLib.Language.PartialTruth
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Projection.weak (v : PhilLib.Language.Projection.Inputs) : PhilLib.Language.PartialTruth
```

</details>

### [`PhilLib.Language.Projection.middle`](../PhilLib/Language/Projection.lean#L32)

`def` · Middle Kleene conjunction consults the second conjunct only after a true first one.

```lean
PhilLib.Language.Projection.middle (v : PhilLib.Language.Projection.Inputs) :
  PhilLib.Language.PartialTruth
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Projection.middle (v : PhilLib.Language.Projection.Inputs) : PhilLib.Language.PartialTruth
```

</details>

### [`PhilLib.Language.Projection.strong`](../PhilLib/Language/Projection.lean#L39)

`def` · Strong Kleene conjunction allows either false conjunct to settle the result.

```lean
PhilLib.Language.Projection.strong (v : PhilLib.Language.Projection.Inputs) :
  PhilLib.Language.PartialTruth
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Projection.strong (v : PhilLib.Language.Projection.Inputs) : PhilLib.Language.PartialTruth
```

</details>

### [`PhilLib.Language.Projection.Both`](../PhilLib/Language/Projection.lean#L52)

`def` · Global definedness of both inputs.

```lean
PhilLib.Language.Projection.Both (v : PhilLib.Language.Projection.Inputs) : Prop
```

### [`PhilLib.Language.Projection.Forward`](../PhilLib/Language/Projection.lean#L55)

`def` · Definedness of the conditionalized reading in surface order.

```lean
PhilLib.Language.Projection.Forward (v : PhilLib.Language.Projection.Inputs) : Prop
```

### [`PhilLib.Language.Projection.Backward`](../PhilLib/Language/Projection.lean#L58)

`def` · Definedness of the conditionalized reading in reverse order.

```lean
PhilLib.Language.Projection.Backward (v : PhilLib.Language.Projection.Inputs) : Prop
```

### [`PhilLib.Language.Projection.Settled`](../PhilLib/Language/Projection.lean#L61)

`def` · Definedness of the symmetric strong reading.

```lean
PhilLib.Language.Projection.Settled (v : PhilLib.Language.Projection.Inputs) : Prop
```

## PhilLib.Language.ProjectionOrders

[Source](../PhilLib/Language/ProjectionOrders.lean) · [Guide](MeaningDepth.md) · [PhilLib.Language.ProjectionOrders](Audit.md#philliblanguageprojectionorders) · 6 entries

Compare sequential presupposition checks and symmetric strong evaluation throughout a context.

[7 theorems in this module](Theorems.md#philliblanguageprojectionorders)

### [`PhilLib.Language.ProjectionOrders.parallel`](../PhilLib/Language/ProjectionOrders.lean#L17)

`def` · Support computed by strong conjunction throughout a formula.

```lean
PhilLib.Language.ProjectionOrders.parallel {A : Type} (v : A → PhilLib.Language.PartialTruth) :
  PhilLib.Language.Projection.Formula A → PhilLib.Language.PartialTruth
```

### [`PhilLib.Language.ProjectionOrders.Extends`](../PhilLib/Language/ProjectionOrders.lean#L23)

`def` · Preservation of positive and negative support.

```lean
PhilLib.Language.ProjectionOrders.Extends (x y : PhilLib.Language.PartialTruth) : Prop
```

### [`PhilLib.Language.ProjectionOrders.Symmetric`](../PhilLib/Language/ProjectionOrders.lean#L39)

`def` · Strong evaluation is defined throughout the context.

```lean
PhilLib.Language.ProjectionOrders.Symmetric {W A : Type}
  (v : W → A → PhilLib.Language.PartialTruth) (p : PhilLib.Language.Projection.Formula A)
  (c : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.ProjectionOrders.Symmetric {W A : Type} (v : W → A → PhilLib.Language.PartialTruth)
  (p : PhilLib.Language.Projection.Formula A) (c : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Language.ProjectionOrders.input`](../PhilLib/Language/ProjectionOrders.lean#L50)

`def` · Present a pair of values to the atomic conjunction.

```lean
PhilLib.Language.ProjectionOrders.input {W : Type} (v : W → PhilLib.Language.Projection.Inputs)
  (w : W) (b : Bool) : PhilLib.Language.PartialTruth
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.ProjectionOrders.input {W : Type} (v : W → PhilLib.Language.Projection.Inputs) (w : W)
  (b : Bool) : PhilLib.Language.PartialTruth
```

</details>

### [`PhilLib.Language.ProjectionOrders.pair`](../PhilLib/Language/ProjectionOrders.lean#L53)

`def` · The order parameter chooses which atom goes first.

```lean
PhilLib.Language.ProjectionOrders.pair (b : Bool) : PhilLib.Language.Projection.Formula Bool
```

### [`PhilLib.Language.ProjectionOrders.Uniform`](../PhilLib/Language/ProjectionOrders.lean#L73)

`def` · A single order must pass the dynamic test on the entire context.

```lean
PhilLib.Language.ProjectionOrders.Uniform {W : Type}
  (v : W → PhilLib.Language.Projection.Inputs) (c : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.ProjectionOrders.Uniform {W : Type} (v : W → PhilLib.Language.Projection.Inputs)
  (c : PhilLib.Intension W) : Prop
```

</details>

## PhilLib.Language.ProjectionSyntax

[Source](../PhilLib/Language/ProjectionSyntax.lean) · [Guide](LangRelations.md) · [PhilLib.Language.ProjectionSyntax](Audit.md#philliblanguageprojectionsyntax) · 9 entries

One formula category has atomic triggers, negation and ordered conjunction. Pointwise partial values are compared with local satisfaction of presuppositions in contexts of worlds.

[7 theorems in this module](Theorems.md#philliblanguageprojectionsyntax)

### [`PhilLib.Language.Projection.Formula`](../PhilLib/Language/ProjectionSyntax.lean#L17)

`inductive` · One syntactic category with atomic triggers, negation and ordered conjunction.

```lean
PhilLib.Language.Projection.Formula (A : Type) : Type
```

### [`PhilLib.Language.Projection.negate`](../PhilLib/Language/ProjectionSyntax.lean#L23)

`def` · Presupposition-preserving negation exchanges the two kinds of support.

```lean
PhilLib.Language.Projection.negate (v : PhilLib.Language.PartialTruth) :
  PhilLib.Language.PartialTruth
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Projection.negate (v : PhilLib.Language.PartialTruth) : PhilLib.Language.PartialTruth
```

</details>

### [`PhilLib.Language.Projection.eval`](../PhilLib/Language/ProjectionSyntax.lean#L27)

`def` · Evaluate one formula at a valuation of its atoms.

```lean
PhilLib.Language.Projection.eval {A : Type} (v : A → PhilLib.Language.PartialTruth) :
  PhilLib.Language.Projection.Formula A → PhilLib.Language.PartialTruth
```

### [`PhilLib.Language.Projection.subst`](../PhilLib/Language/ProjectionSyntax.lean#L33)

`def` · Replace each atom by a formula in the target vocabulary.

```lean
PhilLib.Language.Projection.subst {A B : Type} (f : A → PhilLib.Language.Projection.Formula B) :
  PhilLib.Language.Projection.Formula A → PhilLib.Language.Projection.Formula B
```

### [`PhilLib.Language.Projection.fill`](../PhilLib/Language/ProjectionSyntax.lean#L47)

`def` · Replace the holes marked by none and leave the ordinary atoms unchanged.

```lean
PhilLib.Language.Projection.fill {A : Type} (p : PhilLib.Language.Projection.Formula A) :
  PhilLib.Language.Projection.Formula (Option A) → PhilLib.Language.Projection.Formula A
```

### [`PhilLib.Language.Projection.Interchangeable`](../PhilLib/Language/ProjectionSyntax.lean#L50)

`def` · Substitution into any frame leaves positive support unchanged.

```lean
PhilLib.Language.Projection.Interchangeable {A : Type} (v : A → PhilLib.Language.PartialTruth)
  (pq : PhilLib.Language.Projection.Formula A × PhilLib.Language.Projection.Formula A) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Projection.Interchangeable {A : Type} (v : A → PhilLib.Language.PartialTruth)
  (pq : Prod (PhilLib.Language.Projection.Formula A) (PhilLib.Language.Projection.Formula A)) : Prop
```

</details>

### [`PhilLib.Language.Projection.update`](../PhilLib/Language/ProjectionSyntax.lean#L90)

`def` · Update a context by retaining worlds with positive support for the formula.

```lean
PhilLib.Language.Projection.update {A W : Type} (v : W → A → PhilLib.Language.PartialTruth)
  (c : PhilLib.Intension W) (p : PhilLib.Language.Projection.Formula A) : PhilLib.Intension W
```

### [`PhilLib.Language.Projection.Licensed`](../PhilLib/Language/ProjectionSyntax.lean#L95)

`def` · Each atomic presupposition must be satisfied throughout its local context.
Only a left conjunct restricts the context of its right sibling.

```lean
PhilLib.Language.Projection.Licensed {A W : Type} (v : W → A → PhilLib.Language.PartialTruth) :
  PhilLib.Language.Projection.Formula A → PhilLib.Intension W → Prop
```

### [`PhilLib.Language.Projection.DefinedIn`](../PhilLib/Language/ProjectionSyntax.lean#L101)

`def` · Every world in the input context gives a classical result.

```lean
PhilLib.Language.Projection.DefinedIn {A W : Type} (v : W → A → PhilLib.Language.PartialTruth)
  (p : PhilLib.Language.Projection.Formula A) (c : PhilLib.Intension W) : Prop
```

## PhilLib.Language.Reference

[Source](../PhilLib/Language/Reference.lean) · [Guide](Models.md) · [PhilLib.Language.Reference](Audit.md#philliblanguagereference) · 6 entries

Total reference functions share one fixed domain of objects. Distinct modes of presentation may co-refer. Definite descriptions require existence, uniqueness and predication.

[7 theorems in this module](Theorems.md#philliblanguagereference)

### [`PhilLib.Language.Rigid`](../PhilLib/Language/Reference.lean#L16)

`def` · A rigid designator keeps its referent across worlds in a fixed domain.

```lean
PhilLib.Language.Rigid {W D : Type} (a : W → D) : Prop
```

### [`PhilLib.Language.Venus.Guise`](../PhilLib/Language/Reference.lean#L39)

`inductive` · Two modes of presentation of the same referent.

```lean
PhilLib.Language.Venus.Guise : Type
```

### [`PhilLib.Language.Venus.denote`](../PhilLib/Language/Reference.lean#L44)

`def` · Two modes of presentation refer to the same object in a one-object Venus model.

```lean
PhilLib.Language.Venus.denote : PhilLib.Language.Venus.Guise → Unit
```

### [`PhilLib.Language.Venus.recognized`](../PhilLib/Language/Reference.lean#L46)

`def` · The observer recognizes the morning guise alone.

```lean
PhilLib.Language.Venus.recognized : PhilLib.Language.Venus.Guise → Prop
```

### [`PhilLib.Language.The`](../PhilLib/Language/Reference.lean#L55)

`def` · On Russell's analysis, exactly one object satisfies F and that object satisfies G.

```lean
PhilLib.Language.The {D : Type} (F G : D → Prop) : Prop
```

### [`PhilLib.Language.Unique`](../PhilLib/Language/Reference.lean#L59)

`def` · Exactly one individual satisfies the description.

```lean
PhilLib.Language.Unique {D : Type} (F : D → Prop) : Prop
```

## PhilLib.Language.RevisionTruth

[Source](../PhilLib/Language/RevisionTruth.lean) · [Guide](LanguageCompletion.md) · [PhilLib.Language.RevisionTruth](Audit.md#philliblanguagerevisiontruth) · 9 entries

Bivalent hypotheses undergo revision at natural-number stages on the same syntax as the partial jump. Different orders of the quantifiers over time and starting hypotheses define distinct tests.

[19 theorems in this module](Theorems.md#philliblanguagerevisiontruth)

### [`PhilLib.Language.RevisionTruth.revise`](../PhilLib/Language/RevisionTruth.lean#L18)

`def` · A single classical revision from an arbitrary hypothesis.

```lean
PhilLib.Language.RevisionTruth.revise {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (h : N → Prop) (i : N) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.RevisionTruth.revise {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N)
  (h : N → Prop) (i : N) : Prop
```

</details>

### [`PhilLib.Language.RevisionTruth.run`](../PhilLib/Language/RevisionTruth.lean#L21)

`def` · Natural-number stages of revision, including the starting hypothesis.

```lean
PhilLib.Language.RevisionTruth.run {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (h : N → Prop) : Nat → N → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.RevisionTruth.run {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N)
  (h : N → Prop) : Nat → N → Prop
```

</details>

### [`PhilLib.Language.RevisionTruth.Stable`](../PhilLib/Language/RevisionTruth.lean#L57)

`def` · One fixed verdict after some finite stage in a given run.

```lean
PhilLib.Language.RevisionTruth.Stable {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (h : N → Prop) (i : N) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.RevisionTruth.Stable {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N)
  (h : N → Prop) (i : N) : Prop
```

</details>

### [`PhilLib.Language.RevisionTruth.Runwise`](../PhilLib/Language/RevisionTruth.lean#L61)

`def` · Each run settles, possibly to a different verdict or after a different delay.

```lean
PhilLib.Language.RevisionTruth.Runwise {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (i : N) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.RevisionTruth.Runwise {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N) (i : N) :
  Prop
```

</details>

### [`PhilLib.Language.RevisionTruth.Agreed`](../PhilLib/Language/RevisionTruth.lean#L64)

`def` · All starts agree on the eventual verdict, but delays may vary.

```lean
PhilLib.Language.RevisionTruth.Agreed {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (i : N) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.RevisionTruth.Agreed {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N) (i : N) :
  Prop
```

</details>

### [`PhilLib.Language.RevisionTruth.Uniform`](../PhilLib/Language/RevisionTruth.lean#L68)

`def` · Both verdict and finite bound are common to all starting hypotheses.

```lean
PhilLib.Language.RevisionTruth.Uniform {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (i : N) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.RevisionTruth.Uniform {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N) (i : N) :
  Prop
```

</details>

### [`PhilLib.Language.RevisionTruth.Name`](../PhilLib/Language/RevisionTruth.lean#L125)

`inductive` · Five names in a shared ground model.

```lean
PhilLib.Language.RevisionTruth.Name : Type
```

### [`PhilLib.Language.RevisionTruth.exampleScheme`](../PhilLib/Language/RevisionTruth.lean#L130)

`def` · A true ground fact, a report of it, self-denial, excluded middle about
self-denial, and a truth teller.

```lean
PhilLib.Language.RevisionTruth.exampleScheme :
  PhilLib.Language.FixedPointTruth.Scheme Unit PhilLib.Language.RevisionTruth.Name
```

### [`PhilLib.Language.RevisionTruth.reports`](../PhilLib/Language/RevisionTruth.lean#L181)

`def` · A countable chain begins with a true ground letter. Each subsequent
name reports the truth of its immediate predecessor.

```lean
PhilLib.Language.RevisionTruth.reports : PhilLib.Language.FixedPointTruth.Scheme Unit Nat
```

## PhilLib.Language.SecondaryImplicature

[Source](../PhilLib/Language/SecondaryImplicature.lean) · [Guide](MeaningDepth.md) · [PhilLib.Language.SecondaryImplicature](Audit.md#philliblanguagesecondaryimplicature) · 4 entries

Test each proposed strengthening against all primary inferences in a common nonempty information state.

[7 theorems in this module](Theorems.md#philliblanguagesecondaryimplicature)

### [`PhilLib.Language.SecondaryImplicature.Primary`](../PhilLib/Language/SecondaryImplicature.lean#L18)

`def` · The assertion is supported and no competitor is believed.

```lean
PhilLib.Language.SecondaryImplicature.Primary {W : Type} (p : PhilLib.Intension W)
  (A : PhilLib.Intension W → Prop) (s : PhilLib.Language.Implicature.View W) : Prop
```

### [`PhilLib.Language.SecondaryImplicature.Secondary`](../PhilLib/Language/SecondaryImplicature.lean#L31)

`def` · A candidate is individually excludable when believing its negation
is consistent with the whole first layer.

```lean
PhilLib.Language.SecondaryImplicature.Secondary {W : Type} (p : PhilLib.Intension W)
  (A : PhilLib.Intension W → Prop) (q : PhilLib.Intension W) : Prop
```

### [`PhilLib.Language.SecondaryImplicature.Avoidable`](../PhilLib/Language/SecondaryImplicature.lean#L36)

`def` · Every other competitor must be falsifiable while the assertion is
true and the candidate false. The witnesses may differ by competitor.

```lean
PhilLib.Language.SecondaryImplicature.Avoidable {W : Type} (p : PhilLib.Intension W)
  (A : PhilLib.Intension W → Prop) (q : PhilLib.Intension W) : Prop
```

### [`PhilLib.Language.SecondaryImplicature.options`](../PhilLib/Language/SecondaryImplicature.lean#L97)

`def` · Three exclusive possibilities, with alternatives naming each one.

```lean
PhilLib.Language.SecondaryImplicature.options (q : PhilLib.Intension (Fin 3)) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.SecondaryImplicature.options
  (q : PhilLib.Intension (Fin (@OfNat.ofNat Nat (nat_lit 3) (instOfNatNat (nat_lit 3))))) : Prop
```

</details>

## PhilLib.Language.SpeechActs

[Source](../PhilLib/Language/SpeechActs.lean) · [Guide](LanguageCompletion.md) · [PhilLib.Language.SpeechActs](Audit.md#philliblanguagespeechacts) · 14 entries

Four forces combine with content. Content eligibility, preparation, sincerity and satisfaction are tested separately. Candidates for assertion norms are compared in a fixed knowledge model.

[11 theorems in this module](Theorems.md#philliblanguagespeechacts)

### [`PhilLib.Language.SpeechActs.Force`](../PhilLib/Language/SpeechActs.lean#L19)

`inductive` · Four modes of presenting a proposition.

```lean
PhilLib.Language.SpeechActs.Force : Type
```

### [`PhilLib.Language.SpeechActs.Move`](../PhilLib/Language/SpeechActs.lean#L23)

`structure` · A proposed speech act pairs force with a propositional content.

```lean
PhilLib.Language.SpeechActs.Move (W : Type) : Type
```

### [`PhilLib.Language.SpeechActs.Situation`](../PhilLib/Language/SpeechActs.lean#L29)

`structure` · Content eligibility, feasibility, authority and attitudes are independent data.
A future act can be described before it is performed.

```lean
PhilLib.Language.SpeechActs.Situation (W : Type) : Type
```

### [`PhilLib.Language.SpeechActs.Eligible`](../PhilLib/Language/SpeechActs.lean#L43)

`def` · Promises concern future speaker actions, directives future hearer actions.

```lean
PhilLib.Language.SpeechActs.Eligible {W : Type} (s : PhilLib.Language.SpeechActs.Situation W)
  (m : PhilLib.Language.SpeechActs.Move W) : Prop
```

### [`PhilLib.Language.SpeechActs.Prepared`](../PhilLib/Language/SpeechActs.lean#L50)

`def` · A simplified preparatory test includes authority for commands.

```lean
PhilLib.Language.SpeechActs.Prepared {W : Type} (s : PhilLib.Language.SpeechActs.Situation W)
  (m : PhilLib.Language.SpeechActs.Move W) : Prop
```

### [`PhilLib.Language.SpeechActs.Sincere`](../PhilLib/Language/SpeechActs.lean#L58)

`def` · The expressed state is belief, intention or desire according to force.

```lean
PhilLib.Language.SpeechActs.Sincere {W : Type} (s : PhilLib.Language.SpeechActs.Situation W)
  (m : PhilLib.Language.SpeechActs.Move W) : Prop
```

### [`PhilLib.Language.SpeechActs.Felicitous`](../PhilLib/Language/SpeechActs.lean#L65)

`def` · Passing the three selected felicity conditions.

```lean
PhilLib.Language.SpeechActs.Felicitous {W : Type} (s : PhilLib.Language.SpeechActs.Situation W)
  (m : PhilLib.Language.SpeechActs.Move W) : Prop
```

### [`PhilLib.Language.SpeechActs.Satisfied`](../PhilLib/Language/SpeechActs.lean#L69)

`def` · Endpoint satisfaction abstracts from how the result was brought about.

```lean
PhilLib.Language.SpeechActs.Satisfied {W : Type} (s : PhilLib.Language.SpeechActs.Situation W)
  (m : PhilLib.Language.SpeechActs.Move W) : Prop
```

### [`PhilLib.Language.SpeechActs.directive`](../PhilLib/Language/SpeechActs.lean#L80)

`def` · One controllable hearer action. The speaker wants it, with authority
and performance left to vary independently.

```lean
PhilLib.Language.SpeechActs.directive (authority : Prop) (performed : Bool) :
  PhilLib.Language.SpeechActs.Situation Bool
```

### [`PhilLib.Language.SpeechActs.done`](../PhilLib/Language/SpeechActs.lean#L92)

`def` · The action is performed at the positive outcome.

```lean
PhilLib.Language.SpeechActs.done : PhilLib.Intension Bool
```

### [`PhilLib.Language.SpeechActs.undertaking`](../PhilLib/Language/SpeechActs.lean#L127)

`def` · One prepared promise with the same content, varying intention and performance.

```lean
PhilLib.Language.SpeechActs.undertaking (intention : Prop) (performed : Bool) :
  PhilLib.Language.SpeechActs.Situation Bool
```

### [`PhilLib.Language.SpeechActs.TruthTest`](../PhilLib/Language/SpeechActs.lean#L144)

`def` · Truth as a candidate requirement for asserting a proposition.

```lean
PhilLib.Language.SpeechActs.TruthTest {W : Type} (w : W) (p : PhilLib.Intension W) : Prop
```

### [`PhilLib.Language.SpeechActs.BeliefTest`](../PhilLib/Language/SpeechActs.lean#L147)

`def` · Belief as a candidate requirement for asserting a proposition.

```lean
PhilLib.Language.SpeechActs.BeliefTest {W : Type} (m : PhilLib.Gettier.Model W) (w : W)
  (p : PhilLib.Intension W) : Prop
```

### [`PhilLib.Language.SpeechActs.KnowledgeTest`](../PhilLib/Language/SpeechActs.lean#L150)

`def` · Knowledge as a candidate requirement, with the relevant-alternatives analysis.

```lean
PhilLib.Language.SpeechActs.KnowledgeTest {W : Type} (m : PhilLib.Gettier.Model W) (w : W)
  (p : PhilLib.Intension W) : Prop
```

## PhilLib.Language.Support

[Source](../PhilLib/Language/Support.lean) · [Guide](Interactions.md) · [PhilLib.Language.Support](Audit.md#philliblanguagesupport) · 2 entries

Positive and negative support encode partial truth and supervaluation alongside the liar equation. The disjunction test ranges over every pair of predicates on precisifications.

[8 theorems in this module](Theorems.md#philliblanguagesupport)

### [`PhilLib.SemanticSupport.encode`](../PhilLib/Language/Support.lean#L23)

`def` · Forget the proof of consistency while preserving positive and negative support.

```lean
PhilLib.SemanticSupport.encode (p : PhilLib.Language.PartialTruth) : PhilLib.ManyValued.Value
```

### [`PhilLib.SemanticSupport.parts`](../PhilLib/Language/Support.lean#L53)

`def` · The input available to a truth function that sees only the two support values.

```lean
PhilLib.SemanticSupport.parts {W : Type} (pq : PhilLib.Intension W × PhilLib.Intension W) :
  PhilLib.ManyValued.Value × PhilLib.ManyValued.Value
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SemanticSupport.parts {W : Type} (pq : Prod (PhilLib.Intension W) (PhilLib.Intension W)) :
  Prod PhilLib.ManyValued.Value PhilLib.ManyValued.Value
```

</details>

## PhilLib.Language.Tarski

[Source](../PhilLib/Language/Tarski.lean) · [Guide](LanguageCompletion.md) · [PhilLib.Language.Tarski](Audit.md#philliblanguagetarski) · 5 entries

Object formulas serve as names at a new level. Truth ascriptions in that metalanguage take names of object formulas only.

[10 theorems in this module](Theorems.md#philliblanguagetarski)

### [`PhilLib.Language.Tarski.Meta`](../PhilLib/Language/Tarski.lean#L20)

`abbrev` · The next level adds truth ascriptions about the previous level.

```lean
PhilLib.Language.Tarski.Meta (A : Type) : Type
```

### [`PhilLib.Language.Tarski.copy`](../PhilLib/Language/Tarski.lean#L23)

`def` · Embed object syntax without adding any truth ascriptions.

```lean
PhilLib.Language.Tarski.copy {A : Type} :
  PhilLib.ManyValued.Formula A → PhilLib.Language.Tarski.Meta A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Tarski.copy {A : Type} : PhilLib.ManyValued.Formula A → PhilLib.Language.Tarski.Meta A
```

</details>

### [`PhilLib.Language.Tarski.typed`](../PhilLib/Language/Tarski.lean#L30)

`def` · A translation of the object sentence is the text associated with its name.

```lean
PhilLib.Language.Tarski.typed {A : Type} (v : A → Prop) :
  PhilLib.Language.FixedPointTruth.Scheme A (PhilLib.ManyValued.Formula A)
```

### [`PhilLib.Language.Tarski.Adequate`](../PhilLib/Language/Tarski.lean#L42)

`def` · A semantic version of Convention T, testing every named object sentence.

```lean
PhilLib.Language.Tarski.Adequate {A : Type} (v : A → Prop)
  (h : PhilLib.ManyValued.Formula A → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Tarski.Adequate {A : Type} (v : A → Prop) (h : PhilLib.ManyValued.Formula A → Prop) : Prop
```

</details>

### [`PhilLib.Language.Tarski.hierarchy`](../PhilLib/Language/Tarski.lean#L87)

`def` · One level of typed truth with the canonical admissible interpretations.

```lean
PhilLib.Language.Tarski.hierarchy (A : Type) :
  PhilLib.Semantics.Translation PhilLib.Language.TruthConditions.satisfies fun v p =>
    PhilLib.Language.TruthConditions.satisfies
      (Sum.elim v (PhilLib.Language.TruthConditions.satisfies v)) p
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Tarski.hierarchy (A : Type) :
  @PhilLib.Semantics.Translation (PhilLib.ManyValued.Formula A) (A → Prop) (PhilLib.Language.Tarski.Meta A)
    (A → Prop) (@PhilLib.Language.TruthConditions.satisfies A) fun v p =>
    @PhilLib.Language.TruthConditions.satisfies (Sum A (PhilLib.ManyValued.Formula A))
      (@Sum.elim A (PhilLib.ManyValued.Formula A) Prop v (@PhilLib.Language.TruthConditions.satisfies A v)) p
```

</details>

## PhilLib.Language.Transmission

[Source](../PhilLib/Language/Transmission.lean) · [Guide](LangRelations.md) · [PhilLib.Language.Transmission](Audit.md#philliblanguagetransmission) · 9 entries

Uses of a name form a directed graph of proposed borrowing links and dubbings. Candidate assignments are total. The history, descriptions and semantic contributions are distinct inputs.

[9 theorems in this module](Theorems.md#philliblanguagetransmission)

### [`PhilLib.Language.Transmission.History`](../PhilLib/Language/Transmission.lean#L17)

`structure` · Proposed dubbings and directed borrowing links between individual uses.

```lean
PhilLib.Language.Transmission.History (X D : Type) : Type
```

### [`PhilLib.Language.Transmission.Origin`](../PhilLib/Language/Transmission.lean#L23)

`inductive` · A finite borrowing chain runs from an initial dubbing to a later use.
The first endpoint of each edge is the lender.

```lean
PhilLib.Language.Transmission.Origin {X D : Type}
  (h : PhilLib.Language.Transmission.History X D) : X → D → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Transmission.Origin {X D : Type} (h : PhilLib.Language.Transmission.History X D) : X → D → Prop
```

</details>

### [`PhilLib.Language.Transmission.Rooted`](../PhilLib/Language/Transmission.lean#L28)

`def` · Every use has a finite chain to at least one dubbing.

```lean
PhilLib.Language.Transmission.Rooted {X D : Type}
  (h : PhilLib.Language.Transmission.History X D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Transmission.Rooted {X D : Type} (h : PhilLib.Language.Transmission.History X D) : Prop
```

</details>

### [`PhilLib.Language.Transmission.Coherent`](../PhilLib/Language/Transmission.lean#L31)

`def` · All chains ending at the same use lead back to the same object.

```lean
PhilLib.Language.Transmission.Coherent {X D : Type}
  (h : PhilLib.Language.Transmission.History X D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Transmission.Coherent {X D : Type} (h : PhilLib.Language.Transmission.History X D) : Prop
```

</details>

### [`PhilLib.Language.Transmission.Local`](../PhilLib/Language/Transmission.lean#L34)

`def` · An assignment respects each individual dubbing and borrowing.

```lean
PhilLib.Language.Transmission.Local {X D : Type} (h : PhilLib.Language.Transmission.History X D)
  (r : X → D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Transmission.Local {X D : Type} (h : PhilLib.Language.Transmission.History X D) (r : X → D) :
  Prop
```

</details>

### [`PhilLib.Language.Transmission.Inherits`](../PhilLib/Language/Transmission.lean#L38)

`def` · An assignment agrees with every origin of each use.

```lean
PhilLib.Language.Transmission.Inherits {X D : Type}
  (h : PhilLib.Language.Transmission.History X D) (r : X → D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Transmission.Inherits {X D : Type} (h : PhilLib.Language.Transmission.History X D)
  (r : X → D) : Prop
```

</details>

### [`PhilLib.Language.Transmission.Identifies`](../PhilLib/Language/Transmission.lean#L41)

`def` · An associated description must single out the assigned referent at every use.

```lean
PhilLib.Language.Transmission.Identifies {X D : Type} (F : X → D → Prop) (r : X → D) : Prop
```

### [`PhilLib.Language.Transmission.relay`](../PhilLib/Language/Transmission.lean#L120)

`def` · An initial use dubs false, and a second use borrows from it.

```lean
PhilLib.Language.Transmission.relay : PhilLib.Language.Transmission.History Bool Bool
```

### [`PhilLib.Language.Transmission.Tracks`](../PhilLib/Language/Transmission.lean#L130)

`def` · Test a term's actual designations against its alleged dubbings and borrowings.

```lean
PhilLib.Language.Transmission.Tracks {X D W : Type}
  (h : PhilLib.Language.Transmission.History X D) (actual : X → W)
  (t : PhilLib.Language.Character.Term X W D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Transmission.Tracks {X D W : Type} (h : PhilLib.Language.Transmission.History X D)
  (actual : X → W) (t : PhilLib.Language.Character.Term X W D) : Prop
```

</details>

## PhilLib.Language.Truth

[Source](../PhilLib/Language/Truth.lean) · [Guide](Interactions.md) · [PhilLib.Language.Truth](Audit.md#philliblanguagetruth) · 3 entries

The liar is a fixed point of support-swapping negation. The gap and glut classifications concern that equation and the four designated semantics of the library.

[7 theorems in this module](Theorems.md#philliblanguagetruth)

### [`PhilLib.Truth.Liar`](../PhilLib/Language/Truth.lean#L16)

`def` · A support value solves the self-denial equation if negation fixes it.

```lean
PhilLib.Truth.Liar (v : PhilLib.ManyValued.Value) : Prop
```

### [`PhilLib.Truth.Gap`](../PhilLib/Language/Truth.lean#L18)

`def` · Neither truth nor falsity receives support.

```lean
PhilLib.Truth.Gap (v : PhilLib.ManyValued.Value) : Prop
```

### [`PhilLib.Truth.Glut`](../PhilLib/Language/Truth.lean#L20)

`def` · Both truth and falsity receive support.

```lean
PhilLib.Truth.Glut (v : PhilLib.ManyValued.Value) : Prop
```

## PhilLib.Language.TruthConditions

[Source](../PhilLib/Language/TruthConditions.lean) · [Guide](LanguageCompletion.md) · [PhilLib.Language.TruthConditions](Audit.md#philliblanguagetruthconditions) · 6 entries

Classical truth conditions for negation, conjunction and disjunction follow from a lexicon. Sampled answer patterns constrain that interpretation.

[6 theorems in this module](Theorems.md#philliblanguagetruthconditions)

### [`PhilLib.Language.TruthConditions.satisfies`](../PhilLib/Language/TruthConditions.lean#L19)

`def` · Classical evaluation on the same syntax used for partial truth.

```lean
PhilLib.Language.TruthConditions.satisfies {A : Type} (v : A → Prop) :
  PhilLib.ManyValued.Formula A → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.TruthConditions.satisfies {A : Type} (v : A → Prop) : PhilLib.ManyValued.Formula A → Prop
```

</details>

### [`PhilLib.Language.TruthConditions.crisp`](../PhilLib/Language/TruthConditions.lean#L26)

`def` · A classical truth value as a pair of complementary supports.

```lean
PhilLib.Language.TruthConditions.crisp (p : Prop) : PhilLib.ManyValued.Value
```

### [`PhilLib.Language.TruthConditions.content`](../PhilLib/Language/TruthConditions.lean#L48)

`def` · A lexicon determines the truth set of every sentence.

```lean
PhilLib.Language.TruthConditions.content {A W : Type} (v : A → PhilLib.Intension W)
  (p : PhilLib.ManyValued.Formula A) : PhilLib.Intension W
```

### [`PhilLib.Language.TruthConditions.Recursive`](../PhilLib/Language/TruthConditions.lean#L52)

`def` · Candidate sentence assignments respect the local clauses for all connectives.

```lean
PhilLib.Language.TruthConditions.Recursive {A : Type}
  (t : PhilLib.ManyValued.Formula A → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.TruthConditions.Recursive {A : Type} (t : PhilLib.ManyValued.Formula A → Prop) : Prop
```

</details>

### [`PhilLib.Language.TruthConditions.Record`](../PhilLib/Language/TruthConditions.lean#L76)

`structure` · A record is a partial body of evidence. Only circumstances in the sample
constrain interpretation. Within them every formula has a reported answer.

```lean
PhilLib.Language.TruthConditions.Record (A W : Type) : Type
```

### [`PhilLib.Language.TruthConditions.Fits`](../PhilLib/Language/TruthConditions.lean#L81)

`def` · A lexicon matches the observed sentences in every sampled circumstance.

```lean
PhilLib.Language.TruthConditions.Fits {A W : Type}
  (r : PhilLib.Language.TruthConditions.Record A W) (v : A → PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.TruthConditions.Fits {A W : Type} (r : PhilLib.Language.TruthConditions.Record A W)
  (v : A → PhilLib.Intension W) : Prop
```

</details>

## PhilLib.Language.TruthSupport

[Source](../PhilLib/Language/TruthSupport.lean) · [Guide](DerivationCases.md) · [PhilLib.Language.TruthSupport](Audit.md#philliblanguagetruthsupport) · 3 entries

Consistent fixed points agree on grounded names. Grounding all names implies uniqueness of the consistent fixed point. The one-name liar defeats the reverse implication.

[6 theorems in this module](Theorems.md#philliblanguagetruthsupport)

### [`PhilLib.Language.FixedPointTruth.ConsistentFix`](../PhilLib/Language/TruthSupport.lean#L10)

`def` · Fixed points in the consistent, three-valued part of the support space.

```lean
PhilLib.Language.FixedPointTruth.ConsistentFix {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) (v : N → PhilLib.ManyValued.Value) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.FixedPointTruth.ConsistentFix {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N)
  (v : N → PhilLib.ManyValued.Value) : Prop
```

</details>

### [`PhilLib.Language.FixedPointTruth.UniqueConsistent`](../PhilLib/Language/TruthSupport.lean#L15)

`def` · Uniqueness refers only to consistent fixed points. Existence follows
from the least fixed point construction.

```lean
PhilLib.Language.FixedPointTruth.UniqueConsistent {A N : Type}
  (s : PhilLib.Language.FixedPointTruth.Scheme A N) : Prop
```

### [`PhilLib.Language.FixedPointTruth.denial`](../PhilLib/Language/TruthSupport.lean#L33)

`def` · A language with just one self-denying name.

```lean
PhilLib.Language.FixedPointTruth.denial : PhilLib.Language.FixedPointTruth.Scheme Unit Unit
```

## PhilLib.Language.Uptake

[Source](../PhilLib/Language/Uptake.lean) · [Guide](MeaningReview.md) · [PhilLib.Language.Uptake](Audit.md#philliblanguageuptake) · 7 entries

Compare recognition of content and force with certainty, satisfaction and the existing conditions for performing a command.

[7 theorems in this module](Theorems.md#philliblanguageuptake)

### [`PhilLib.Language.Uptake.Hearing`](../PhilLib/Language/Uptake.lean#L13)

`structure` · A hearer considers a nonempty range of interpretations possible.
The intended move need not be among them.

```lean
PhilLib.Language.Uptake.Hearing (W : Type) : Type
```

### [`PhilLib.Language.Uptake.Content`](../PhilLib/Language/Uptake.lean#L20)

`def` · Every interpretation the hearer retains has the intended propositional content.

```lean
PhilLib.Language.Uptake.Content {W : Type} (h : PhilLib.Language.Uptake.Hearing W) : Prop
```

### [`PhilLib.Language.Uptake.ForceKnown`](../PhilLib/Language/Uptake.lean#L23)

`def` · The hearer attributes the intended force to every live interpretation.

```lean
PhilLib.Language.Uptake.ForceKnown {W : Type} (h : PhilLib.Language.Uptake.Hearing W) : Prop
```

### [`PhilLib.Language.Uptake.Recognized`](../PhilLib/Language/Uptake.lean#L26)

`def` · Full recognition in the two-coordinate model.

```lean
PhilLib.Language.Uptake.Recognized {W : Type} (h : PhilLib.Language.Uptake.Hearing W) : Prop
```

### [`PhilLib.Language.Uptake.Conditions`](../PhilLib/Language/Uptake.lean#L29)

`def` · The existing three felicity checks on the speaker's intended act.

```lean
PhilLib.Language.Uptake.Conditions {W : Type} (h : PhilLib.Language.Uptake.Hearing W) : Prop
```

### [`PhilLib.Language.Uptake.Certain`](../PhilLib/Language/Uptake.lean#L32)

`def` · A hearer who is sure of the wrong interpretation can still be mistaken.

```lean
PhilLib.Language.Uptake.Certain {W : Type} (h : PhilLib.Language.Uptake.Hearing W) : Prop
```

### [`PhilLib.Language.Uptake.heard`](../PhilLib/Language/Uptake.lean#L54)

`def` · A hearer can take a command for a request with exactly the same content.

```lean
PhilLib.Language.Uptake.heard (authority : Prop) (performed : Bool)
  (f : PhilLib.Language.SpeechActs.Force) : PhilLib.Language.Uptake.Hearing Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Language.Uptake.heard (authority : Prop) (performed : Bool) (f : PhilLib.Language.SpeechActs.Force) :
  PhilLib.Language.Uptake.Hearing Bool
```

</details>

## PhilLib.Language.Vagueness

[Source](../PhilLib/Language/Vagueness.lean) · [Guide](Interactions.md) · [PhilLib.Language.Vagueness](Audit.md#philliblanguagevagueness) · 5 entries

Supervaluation quantifies over classical precisifications. Compositional disjunction combines support values directly. A finite sorites sequence may have a different boundary at each precisification.

[8 theorems in this module](Theorems.md#philliblanguagevagueness)

### [`PhilLib.Vagueness.support`](../PhilLib/Language/Vagueness.lean#L20)

`def` · Record universal truth and universal falsity across precisifications separately.

```lean
PhilLib.Vagueness.support {W : Type} (p : PhilLib.Intension W) : PhilLib.ManyValued.Value
```

### [`PhilLib.Vagueness.Borderline`](../PhilLib/Language/Vagueness.lean#L23)

`def` · Some precisifications affirm and others deny the sentence.

```lean
PhilLib.Vagueness.Borderline {W : Type} (p : PhilLib.Intension W) : Prop
```

### [`PhilLib.Vagueness.disjoin`](../PhilLib/Language/Vagueness.lean#L38)

`def` · Positive support requires either disjunct to have it. Negative support requires both to have it.

```lean
PhilLib.Vagueness.disjoin (x y : PhilLib.ManyValued.Value) : PhilLib.ManyValued.Value
```

### [`PhilLib.Vagueness.KleeneOr`](../PhilLib/Language/Vagueness.lean#L41)

`def` · Combine the two support values before testing for positive support.

```lean
PhilLib.Vagueness.KleeneOr {W : Type} (pq : PhilLib.Intension W × PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Vagueness.KleeneOr {W : Type} (pq : Prod (PhilLib.Intension W) (PhilLib.Intension W)) : Prop
```

</details>

### [`PhilLib.Vagueness.SuperOr`](../PhilLib/Language/Vagueness.lean#L45)

`def` · Disjoin at each precisification before testing for universal truth.

```lean
PhilLib.Vagueness.SuperOr {W : Type} (pq : PhilLib.Intension W × PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Vagueness.SuperOr {W : Type} (pq : Prod (PhilLib.Intension W) (PhilLib.Intension W)) : Prop
```

</details>

## PhilLib.Law.Interpretation

[Source](../PhilLib/Law/Interpretation.lean) · [Guide](Institutions.md) · [PhilLib.Law.Interpretation](Audit.md#philliblawinterpretation) · 5 entries

Many admissible readings for one provision, with additional purpose and intent constraints.

[7 theorems in this module](Theorems.md#philliblawinterpretation)

### [`PhilLib.Statute.Method`](../PhilLib/Law/Interpretation.lean#L16)

`abbrev` · A nonempty set of candidate readings.

```lean
PhilLib.Statute.Method (R : Type) : Type
```

### [`PhilLib.Statute.Secure`](../PhilLib/Law/Interpretation.lean#L19)

`def` · A positive answer is secure across the selected readings.

```lean
PhilLib.Statute.Secure {R : Type} (m : PhilLib.Statute.Method R) (issue : R → Prop) : Prop
```

### [`PhilLib.Statute.text`](../PhilLib/Law/Interpretation.lean#L39)

`def` · One text supports two readings. The purpose filter favors one,
and the evidence of actual intent favors the other.

```lean
PhilLib.Statute.text : PhilLib.Statute.Method Bool
```

### [`PhilLib.Statute.purpose`](../PhilLib/Law/Interpretation.lean#L42)

`def` · The objectified purpose supports extending the provision.

```lean
PhilLib.Statute.purpose : PhilLib.Statute.Method Bool
```

### [`PhilLib.Statute.intent`](../PhilLib/Law/Interpretation.lean#L45)

`def` · The attributed actual intent supports the narrow reading.

```lean
PhilLib.Statute.intent : PhilLib.Statute.Method Bool
```

## PhilLib.Law.Validity

[Source](../PhilLib/Law/Validity.lean) · [Guide](Institutions.md) · [PhilLib.Law.Validity](Audit.md#philliblawvalidity) · 6 entries

Pedigree, incorporated moral tests, systemic membership and defeasible presumptions of obligation.

[13 theorems in this module](Theorems.md#philliblawvalidity)

### [`PhilLib.Recognition.System`](../PhilLib/Law/Validity.lean#L17)

`structure` · Enactments come with social pedigree, moral qualification and an
independent record of defects serious enough to defeat presumptive authority.

```lean
PhilLib.Recognition.System (N : Type) : Type
```

### [`PhilLib.Recognition.Incorporated`](../PhilLib/Law/Validity.lean#L23)

`def` · Official practice uses pedigree and incorporates the qualification test.

```lean
PhilLib.Recognition.Incorporated {N : Type} (s : PhilLib.Recognition.System N) (n : N) : Prop
```

### [`PhilLib.Recognition.Authority`](../PhilLib/Law/Validity.lean#L26)

`def` · A source supplies presumptive authority in the absence of a grave defect.

```lean
PhilLib.Recognition.Authority {N : Type} (s : PhilLib.Recognition.System N) (n : N) : Prop
```

### [`PhilLib.Recognition.mixed`](../PhilLib/Law/Validity.lean#L59)

`def` · A source-based membership rule can coexist with a stricter
presumptive obligation even on a two-rule system.

```lean
PhilLib.Recognition.mixed : PhilLib.Recognition.System Bool
```

### [`PhilLib.Recognition.Circumstances`](../PhilLib/Law/Validity.lean#L95)

`structure` · Reasons concerning the demanded act that do not depend on the directive
itself. An independent bar, when present, is taken to be decisive.

```lean
PhilLib.Recognition.Circumstances (N : Type) : Type
```

### [`PhilLib.Recognition.Required`](../PhilLib/Law/Validity.lean#L101)

`def` · A limited practical test. The enactment or an independent requirement
can support the act, subject to a decisive prohibition.

```lean
PhilLib.Recognition.Required {N : Type} (s : PhilLib.Recognition.System N)
  (c : PhilLib.Recognition.Circumstances N) (n : N) : Prop
```

## PhilLib.Logic.AtomScope

[Source](../PhilLib/Logic/AtomScope.lean) · [Guide](Alignment.md) · [PhilLib.Logic.AtomScope](Audit.md#philliblogicatomscope) · 1 entries

The dependence of positive-support consequence on vocabulary size in the constant-free fragment.

[7 theorems in this module](Theorems.md#philliblogicatomscope)

### [`PhilLib.ManyValued.TwoLetters`](../PhilLib/Logic/AtomScope.lean#L17)

`def` · A vocabulary containing two distinguishable letters.

```lean
PhilLib.ManyValued.TwoLetters (A : Type) : Prop
```

## PhilLib.Logic.Background

[Source](../PhilLib/Logic/Background.lean) · [Guide](Background.md) · [PhilLib.Logic.Background](Audit.md#philliblogicbackground) · 9 entries

All compared positions are predicates on the same type. The background restricts both universal claims and the witnesses available for existential claims.

[16 theorems in this module](Theorems.md#philliblogicbackground)

### [`PhilLib.Comparison.restrict`](../PhilLib/Logic/Background.lean#L18)

`def` · Restrict a position to models satisfying the background B.

```lean
PhilLib.Comparison.restrict.{u} {M : Type u} (B P : M → Prop) (m : { x // B x }) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Comparison.restrict.{u} {M : Type u} (B P : M → Prop) (m : @Subtype M fun x => B x) : Prop
```

</details>

### [`PhilLib.Comparison.RealizableUnder`](../PhilLib/Logic/Background.lean#L21)

`def` · Some admissible model realizes P.

```lean
PhilLib.Comparison.RealizableUnder.{u} {M : Type u} (B P : M → Prop) : Prop
```

### [`PhilLib.Comparison.ImpliesUnder`](../PhilLib/Logic/Background.lean#L24)

`def` · P implies Q on all B-models. This may hold vacuously.

```lean
PhilLib.Comparison.ImpliesUnder.{u} {M : Type u} (B P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.EquivalentUnder`](../PhilLib/Logic/Background.lean#L27)

`def` · P and Q agree on every B-model, possibly without any positive instance.

```lean
PhilLib.Comparison.EquivalentUnder.{u} {M : Type u} (B P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.SeparatesUnder`](../PhilLib/Logic/Background.lean#L30)

`def` · Some B-model satisfies P and falsifies Q.

```lean
PhilLib.Comparison.SeparatesUnder.{u} {M : Type u} (B P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.CompatibleUnder`](../PhilLib/Logic/Background.lean#L33)

`def` · P and Q have a joint model satisfying the background.

```lean
PhilLib.Comparison.CompatibleUnder.{u} {M : Type u} (B P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.StrictUnder`](../PhilLib/Logic/Background.lean#L36)

`def` · P implies Q, with a positive instance and a converse countermodel inside B.

```lean
PhilLib.Comparison.StrictUnder.{u} {M : Type u} (B P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.ConflictUnder`](../PhilLib/Logic/Background.lean#L39)

`def` · No B-model realizes both positions, but B admits each separately.

```lean
PhilLib.Comparison.ConflictUnder.{u} {M : Type u} (B P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.IndependentUnder`](../PhilLib/Logic/Background.lean#L42)

`def` · All four combinations of P and Q occur among B-models.

```lean
PhilLib.Comparison.IndependentUnder.{u} {M : Type u} (B P Q : M → Prop) : Prop
```

## PhilLib.Logic.Basic

[Source](../PhilLib/Logic/Basic.lean) · [Guide](Models.md) · [PhilLib.Logic.Basic](Audit.md#philliblogicbasic) · 6 entries

Propositions are extensional predicates over an arbitrary carrier. A binary relation determines the worlds relevant to each necessity or possibility operator.

[12 theorems in this module](Theorems.md#philliblogicbasic)

### [`PhilLib.Intension`](../PhilLib/Logic/Basic.lean#L15)

`abbrev` · A proposition with a truth value at each world.

```lean
PhilLib.Intension.{u} (W : Type u) : Type u
```

### [`PhilLib.Relation`](../PhilLib/Logic/Basic.lean#L18)

`abbrev` · A binary relation between worlds.

```lean
PhilLib.Relation.{u} (W : Type u) : Type u
```

### [`PhilLib.Valid`](../PhilLib/Logic/Basic.lean#L23)

`def` · Truth at every world.

```lean
PhilLib.Valid.{u} {W : Type u} (p : PhilLib.Intension W) : Prop
```

### [`PhilLib.Entails`](../PhilLib/Logic/Basic.lean#L26)

`def` · Pointwise entailment.

```lean
PhilLib.Entails.{u} {W : Type u} (p q : PhilLib.Intension W) : Prop
```

### [`PhilLib.Box`](../PhilLib/Logic/Basic.lean#L29)

`def` · Truth at all accessible worlds.

```lean
PhilLib.Box.{u} {W : Type u} (R : PhilLib.Relation W) (p : PhilLib.Intension W) :
  PhilLib.Intension W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Box.{u} {W : Type u} (R : PhilLib.Relation W) (p : PhilLib.Intension W) : PhilLib.Intension W
```

</details>

### [`PhilLib.Diamond`](../PhilLib/Logic/Basic.lean#L33)

`def` · Truth at some accessible world.

```lean
PhilLib.Diamond.{u} {W : Type u} (R : PhilLib.Relation W) (p : PhilLib.Intension W) :
  PhilLib.Intension W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Diamond.{u} {W : Type u} (R : PhilLib.Relation W) (p : PhilLib.Intension W) : PhilLib.Intension W
```

</details>

## PhilLib.Logic.Comparison

[Source](../PhilLib/Logic/Comparison.lean) · [Guide](Interactions.md) · [PhilLib.Logic.Comparison](Audit.md#philliblogiccomparison) · 10 entries

Positions are predicates on a common type of models. The witness requirements distinguish strict implication, incompatibility, independence and three-way conflict. Minimal unsatisfiability provides a related notion for finite clause sets.

[28 theorems in this module](Theorems.md#philliblogiccomparison)

### [`PhilLib.Comparison.Implies`](../PhilLib/Logic/Comparison.lean#L17)

`def` · Every model of P is a model of Q.

```lean
PhilLib.Comparison.Implies.{u} {M : Type u} (P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.Equivalent`](../PhilLib/Logic/Comparison.lean#L20)

`def` · The positions agree on every admissible model.

```lean
PhilLib.Comparison.Equivalent.{u} {M : Type u} (P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.Separates`](../PhilLib/Logic/Comparison.lean#L23)

`def` · A countermodel to the proposed implication.

```lean
PhilLib.Comparison.Separates.{u} {M : Type u} (P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.Compatible`](../PhilLib/Logic/Comparison.lean#L26)

`def` · At least one admissible model satisfies both positions.

```lean
PhilLib.Comparison.Compatible.{u} {M : Type u} (P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.Strict`](../PhilLib/Logic/Comparison.lean#L29)

`structure` · Strict implication with a satisfiable antecedent and a countermodel to the converse.

```lean
PhilLib.Comparison.Strict.{u} {M : Type u} (P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.Incomparable`](../PhilLib/Logic/Comparison.lean#L35)

`structure` · Neither position implies the other. They may still be incompatible.

```lean
PhilLib.Comparison.Incomparable.{u} {M : Type u} (P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.Independent`](../PhilLib/Logic/Comparison.lean#L40)

`structure` · Logical independence requires witnesses to all four truth-value combinations.

```lean
PhilLib.Comparison.Independent.{u} {M : Type u} (P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.Conflict`](../PhilLib/Logic/Comparison.lean#L45)

`structure` · Each commitment is individually satisfiable, but there is no joint model.

```lean
PhilLib.Comparison.Conflict.{u} {M : Type u} (P Q : M → Prop) : Prop
```

### [`PhilLib.Comparison.Trilemma`](../PhilLib/Logic/Comparison.lean#L51)

`structure` · Each pair is compatible while the conjunction of all three is impossible.

```lean
PhilLib.Comparison.Trilemma.{u} {M : Type u} (P Q R : M → Prop) : Prop
```

### [`PhilLib.Comparison.Reversal`](../PhilLib/Logic/Comparison.lean#L58)

`def` · Two strict rankings reverse their judgments on at least one pair.

```lean
PhilLib.Comparison.Reversal.{u} {M : Type u} (P Q : M → M → Prop) : Prop
```

## PhilLib.Logic.ConditionalCalculus

[Source](../PhilLib/Logic/ConditionalCalculus.lean) · [Guide](LogicCompletion.md) · [PhilLib.Logic.ConditionalCalculus](Audit.md#philliblogicconditionalcalculus) · 11 entries

CK with propositional tautologies, modus ponens, RCEA and finite RCK uses extensional selections. The ID and MP extensions add entire schemata.

[12 theorems in this module](Theorems.md#philliblogicconditionalcalculus)

### [`PhilLib.CK.Formula`](../PhilLib/Logic/ConditionalCalculus.lean#L16)

`inductive` · Separate material implication from the conditional under study.

```lean
PhilLib.CK.Formula (A : Type) : Type
```

### [`PhilLib.CK.eval`](../PhilLib/Logic/ConditionalCalculus.lean#L25)

`def` · Nested conditionals can supply both the antecedent and the consequent.

```lean
PhilLib.CK.eval {A W : Type} (s : PhilLib.Counterfactual.Selection W)
  (v : A → PhilLib.Intension W) : PhilLib.CK.Formula A → PhilLib.Intension W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.CK.eval {A W : Type} (s : PhilLib.Counterfactual.Selection W) (v : A → PhilLib.Intension W) :
  PhilLib.CK.Formula A → PhilLib.Intension W
```

</details>

### [`PhilLib.CK.propEval`](../PhilLib/Logic/ConditionalCalculus.lean#L32)

`def` · Evaluate the classical propositional skeleton, treating conditionals as units.

```lean
PhilLib.CK.propEval {A : Type} (v : PhilLib.CK.Formula A → Prop) : PhilLib.CK.Formula A → Prop
```

### [`PhilLib.CK.chain`](../PhilLib/Logic/ConditionalCalculus.lean#L38)

`def` · A curried implication from a finite list of premises.

```lean
PhilLib.CK.chain {A : Type} (ps : List (PhilLib.CK.Formula A)) (q : PhilLib.CK.Formula A) :
  PhilLib.CK.Formula A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.CK.chain {A : Type} (ps : List (PhilLib.CK.Formula A)) (q : PhilLib.CK.Formula A) : PhilLib.CK.Formula A
```

</details>

### [`PhilLib.CK.Derives`](../PhilLib/Logic/ConditionalCalculus.lean#L42)

`inductive` · CK with optional global axioms. Supply the reverse direction of RCEA
by interchanging the two input proofs.

```lean
PhilLib.CK.Derives {A : Type} (extra : PhilLib.CK.Formula A → Prop) :
  PhilLib.CK.Formula A → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.CK.Derives {A : Type} (extra : PhilLib.CK.Formula A → Prop) : PhilLib.CK.Formula A → Prop
```

</details>

### [`PhilLib.CK.Basic`](../PhilLib/Logic/ConditionalCalculus.lean#L52)

`def` · CK without additional axioms.

```lean
PhilLib.CK.Basic {A : Type} : PhilLib.CK.Formula A → Prop
```

### [`PhilLib.CK.Extension`](../PhilLib/Logic/ConditionalCalculus.lean#L115)

`inductive` · Two common additions to CK. ID tests success and MP tests weak centering.

```lean
PhilLib.CK.Extension : Type
```

### [`PhilLib.CK.extra`](../PhilLib/Logic/ConditionalCalculus.lean#L119)

`def` · Each extension contains every substitution instance of its schema.

```lean
PhilLib.CK.extra {A : Type} : PhilLib.CK.Extension → PhilLib.CK.Formula A → Prop
```

### [`PhilLib.CK.Validates`](../PhilLib/Logic/ConditionalCalculus.lean#L124)

`def` · All derivations in the chosen extension hold for every valuation on this selection.

```lean
PhilLib.CK.Validates {W : Type} (A : Type) (e : PhilLib.CK.Extension)
  (s : PhilLib.Counterfactual.Selection W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.CK.Validates {W : Type} (A : Type) (e : PhilLib.CK.Extension) (s : PhilLib.Counterfactual.Selection W) :
  Prop
```

</details>

### [`PhilLib.CK.Success`](../PhilLib/Logic/ConditionalCalculus.lean#L128)

`def` · Every selected world satisfies the antecedent.

```lean
PhilLib.CK.Success {W : Type} (s : PhilLib.Counterfactual.Selection W) : Prop
```

### [`PhilLib.CK.Centered`](../PhilLib/Logic/ConditionalCalculus.lean#L131)

`def` · A world satisfying the antecedent is among its own selections.

```lean
PhilLib.CK.Centered {W : Type} (s : PhilLib.Counterfactual.Selection W) : Prop
```

## PhilLib.Logic.Conditionals

[Source](../PhilLib/Logic/Conditionals.lean) · [Guide](Interactions.md) · [PhilLib.Logic.Conditionals](Audit.md#philliblogicconditionals) · 6 entries

One case fixes a point, an antecedent and a consequent. Tests use all worlds, the closest antecedent worlds by natural-number rank, or only the point. Strict separations use a particular three-world ranking.

[8 theorems in this module](Theorems.md#philliblogicconditionals)

### [`PhilLib.Counterfactual.Case`](../PhilLib/Logic/Conditionals.lean#L17)

`structure` · An evaluation point and the two clauses of a conditional.

```lean
PhilLib.Counterfactual.Case (W : Type) : Type
```

### [`PhilLib.Counterfactual.Universal`](../PhilLib/Logic/Conditionals.lean#L23)

`def` · The antecedent entails the consequent throughout the whole domain.

```lean
PhilLib.Counterfactual.Universal {W : Type} (c : PhilLib.Counterfactual.Case W) : Prop
```

### [`PhilLib.Counterfactual.Ranked`](../PhilLib/Logic/Conditionals.lean#L26)

`def` · The consequent holds at every closest antecedent world.

```lean
PhilLib.Counterfactual.Ranked {W : Type} (r : W → W → Nat) (c : PhilLib.Counterfactual.Case W) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Counterfactual.Ranked {W : Type} (r : W → W → Nat) (c : PhilLib.Counterfactual.Case W) : Prop
```

</details>

### [`PhilLib.Counterfactual.Material`](../PhilLib/Logic/Conditionals.lean#L30)

`def` · The antecedent implies the consequent at the evaluation point.

```lean
PhilLib.Counterfactual.Material {W : Type} (c : PhilLib.Counterfactual.Case W) : Prop
```

### [`PhilLib.Counterfactual.WeakCenter`](../PhilLib/Logic/Conditionals.lean#L33)

`def` · Each world is among the closest worlds to itself, allowing ties.

```lean
PhilLib.Counterfactual.WeakCenter {W : Type} (r : W → W → Nat) : Prop
```

### [`PhilLib.Counterfactual.Center`](../PhilLib/Logic/Conditionals.lean#L36)

`def` · Each world is uniquely closest to itself.

```lean
PhilLib.Counterfactual.Center {W : Type} (r : W → W → Nat) : Prop
```

## PhilLib.Logic.Counterfactual

[Source](../PhilLib/Logic/Counterfactual.lean) · [Guide](Models.md) · [PhilLib.Logic.Counterfactual](Audit.md#philliblogiccounterfactual) · 7 entries

Selection sets can be empty, singletons or tied. Conditional excluded middle tests all consequents. Natural-number ranks ensure attainment for satisfiable antecedents.

[12 theorems in this module](Theorems.md#philliblogiccounterfactual)

### [`PhilLib.Counterfactual.Selection`](../PhilLib/Logic/Counterfactual.lean#L18)

`abbrev` · The worlds selected for a given evaluation world and antecedent.

```lean
PhilLib.Counterfactual.Selection.{u} (W : Type u) : Type u
```

### [`PhilLib.Counterfactual.Would`](../PhilLib/Logic/Counterfactual.lean#L21)

`def` · The consequent holds at every selected world. Empty selection gives vacuous truth.

```lean
PhilLib.Counterfactual.Would.{u} {W : Type u} (s : PhilLib.Counterfactual.Selection W)
  (p q : PhilLib.Intension W) : PhilLib.Intension W
```

### [`PhilLib.Counterfactual.CEM`](../PhilLib/Logic/Counterfactual.lean#L25)

`def` · Conditional excluded middle with all predicates on worlds available as consequents.

```lean
PhilLib.Counterfactual.CEM.{u} {W : Type u} (s : PhilLib.Counterfactual.Selection W) (w : W)
  (p : PhilLib.Intension W) : Prop
```

### [`PhilLib.Counterfactual.closest`](../PhilLib/Logic/Counterfactual.lean#L59)

`def` · Lower ranks mean closer worlds. Keep all antecedent worlds tied for first place.

```lean
PhilLib.Counterfactual.closest.{u} {W : Type u} (rank : W → W → Nat) :
  PhilLib.Counterfactual.Selection W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Counterfactual.closest.{u} {W : Type u} (rank : W → W → Nat) : PhilLib.Counterfactual.Selection W
```

</details>

### [`PhilLib.Counterfactual.ThreeWorlds.distance`](../PhilLib/Logic/Counterfactual.lean#L102)

`def` · Every distinct alternative lies at distance one.

```lean
PhilLib.Counterfactual.ThreeWorlds.distance (w v : Option Bool) : Nat
```

### [`PhilLib.Counterfactual.ThreeWorlds.changed`](../PhilLib/Logic/Counterfactual.lean#L105)

`def` · Both alternatives to the distinguished unchanged world satisfy the antecedent.

```lean
PhilLib.Counterfactual.ThreeWorlds.changed : PhilLib.Intension (Option Bool)
```

### [`PhilLib.Counterfactual.CEMFor`](../PhilLib/Logic/Counterfactual.lean#L144)

`def` · Test only the indicated consequents. Their negations in the second disjunct
are semantic complements. No closure of the index language is presupposed.

```lean
PhilLib.Counterfactual.CEMFor.{u, v} {W : Type u} {I : Type v} (test : I → PhilLib.Intension W)
  (s : PhilLib.Counterfactual.Selection W) (w : W) (p : PhilLib.Intension W) : Prop
```

## PhilLib.Logic.Defeasible

[Source](../PhilLib/Logic/Defeasible.lean) · [Guide](LogicCompletion.md) · [PhilLib.Logic.Defeasible](Audit.md#philliblogicdefeasible) · 10 entries

A row of a conditional selection determines defeasible consequence. Rules are compared on full sets of world predicates and connected to one-step revision.

[14 theorems in this module](Theorems.md#philliblogicdefeasible)

### [`PhilLib.Defeasible.Accept`](../PhilLib/Logic/Defeasible.lean#L20)

`def` · A conclusion follows defeasibly from the input on the chosen row.

```lean
PhilLib.Defeasible.Accept {W : Type} (s : PhilLib.BeliefRevision.Change W)
  (p q : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Defeasible.Accept {W : Type} (s : PhilLib.BeliefRevision.Change W) (p q : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Defeasible.Monotone`](../PhilLib/Logic/Defeasible.lean#L23)

`def` · Ordinary monotonicity permits unrestricted strengthening.

```lean
PhilLib.Defeasible.Monotone {W : Type} (s : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.Defeasible.Cautious`](../PhilLib/Logic/Defeasible.lean#L26)

`def` · A conclusion survives adding an already accepted proposition.

```lean
PhilLib.Defeasible.Cautious {W : Type} (s : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.Defeasible.Cut`](../PhilLib/Logic/Defeasible.lean#L30)

`def` · An accepted intermediate proposition may be removed.

```lean
PhilLib.Defeasible.Cut {W : Type} (s : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.Defeasible.Rational`](../PhilLib/Logic/Defeasible.lean#L34)

`def` · Rational monotonicity allows additions whose negations are not accepted.

```lean
PhilLib.Defeasible.Rational {W : Type} (s : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.Defeasible.Regular`](../PhilLib/Logic/Defeasible.lean#L38)

`def` · Selection respects the input and selects something whenever the input is possible.

```lean
PhilLib.Defeasible.Regular {W : Type} (s : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.Defeasible.Cumulative`](../PhilLib/Logic/Defeasible.lean#L41)

`def` · An accepted intermediate proposition leaves the selection unchanged.

```lean
PhilLib.Defeasible.Cumulative {W : Type} (s : PhilLib.BeliefRevision.Change W) : Prop
```

### [`PhilLib.Defeasible.minimal`](../PhilLib/Logic/Defeasible.lean#L100)

`def` · Select all undominated alternatives, with no totality assumption.

```lean
PhilLib.Defeasible.minimal {W : Type} (better : PhilLib.Relation W) :
  PhilLib.BeliefRevision.Change W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Defeasible.minimal {W : Type} (better : PhilLib.Relation W) : PhilLib.BeliefRevision.Change W
```

</details>

### [`PhilLib.Defeasible.Smooth`](../PhilLib/Logic/Defeasible.lean#L104)

`def` · Every nonminimal option is beaten by an available minimal option.

```lean
PhilLib.Defeasible.Smooth {W : Type} (better : PhilLib.Relation W) : Prop
```

### [`PhilLib.Defeasible.partialOrder`](../PhilLib/Logic/Defeasible.lean#L129)

`def` · One comparison, from none to some false, leaves some true incomparable with both.

```lean
PhilLib.Defeasible.partialOrder (x y : Option Bool) : Prop
```

## PhilLib.Logic.Determination

[Source](../PhilLib/Logic/Determination.lean) · [Guide](Models.md) · [PhilLib.Logic.Determination](Audit.md#philliblogicdetermination) · 1 entries

Equality of base observations must imply equality of target observations. Factorization recovers the target on the image of the base, including cases with unobserved codomain values.

[18 theorems in this module](Theorems.md#philliblogicdetermination)

### [`PhilLib.Determines`](../PhilLib/Logic/Determination.lean#L15)

`def` · Equal base values guarantee equal target values for any two inputs.

```lean
PhilLib.Determines.{u, v, w} {X : Type u} {B : Type v} {C : Type w} (base : X → B)
  (target : X → C) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Determines.{u, v, w} {X : Type u} {B : Type v} {C : Type w} (base : X → B) (target : X → C) : Prop
```

</details>

## PhilLib.Logic.Disjunctive

[Source](../PhilLib/Logic/Disjunctive.lean) · [Guide](DerivationCases.md) · [PhilLib.Logic.Disjunctive](Audit.md#philliblogicdisjunctive) · 1 entries

Among regular choices rational monotonicity implies that a conclusion accepted on a union is accepted on at least one disjunct. Even among cumulative regular choices on three points the converse fails.

[4 theorems in this module](Theorems.md#philliblogicdisjunctive)

### [`PhilLib.Defeasible.Disjunctive`](../PhilLib/Logic/Disjunctive.lean#L17)

`def` · A conclusion from a disjunction follows from at least one disjunct.
The converse is a different rule.

```lean
PhilLib.Defeasible.Disjunctive {W : Type} (s : PhilLib.BeliefRevision.Change W) : Prop
```

## PhilLib.Logic.FirstOrder

[Source](../PhilLib/Logic/FirstOrder.lean) · [Guide](LogicP2.md) · [PhilLib.Logic.FirstOrder](Audit.md#philliblogicfirstorder) · 15 entries

First-order terms and binders have arity-indexed symbols, total functions and equality. A quantifier range can be specified separately.

[6 theorems in this module](Theorems.md#philliblogicfirstorder)

### [`PhilLib.FO.Signature`](../PhilLib/Logic/FirstOrder.lean#L17)

`structure` · The two families of symbols include constants and sentence letters at arity zero.

```lean
PhilLib.FO.Signature : Type 1
```

### [`PhilLib.FO.Term`](../PhilLib/Logic/FirstOrder.lean#L22)

`inductive` · A finite term tree. Each function takes exactly its declared number of arguments.

```lean
PhilLib.FO.Term (L : PhilLib.FO.Signature) (V : Type) : Type
```

### [`PhilLib.FO.Formula`](../PhilLib/Logic/FirstOrder.lean#L27)

`inductive` · A binder adds a new variable at none and embeds the old ones via some.

```lean
PhilLib.FO.Formula (L : PhilLib.FO.Signature) : Type → Type 1
```

### [`PhilLib.FO.Model`](../PhilLib/Logic/FirstOrder.lean#L35)

`structure` · An interpretation with total functions and classical relations.

```lean
PhilLib.FO.Model (L : PhilLib.FO.Signature) (D : Type) : Type
```

### [`PhilLib.FO.extend`](../PhilLib/Logic/FirstOrder.lean#L42)

`def` · Extend a variable environment with the bound object.

```lean
PhilLib.FO.extend {V D : Type} (ρ : V → D) (d : D) : Option V → D
```

### [`PhilLib.FO.value`](../PhilLib/Logic/FirstOrder.lean#L47)

`def` · Interpret all occurrences of a function by the same operation.

```lean
PhilLib.FO.value {L : PhilLib.FO.Signature} {V D : Type} (m : PhilLib.FO.Model L D)
  (ρ : V → D) : PhilLib.FO.Term L V → D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FO.value {L : PhilLib.FO.Signature} {V D : Type} (m : PhilLib.FO.Model L D) (ρ : V → D) :
  PhilLib.FO.Term L V → D
```

</details>

### [`PhilLib.FO.evalOn`](../PhilLib/Logic/FirstOrder.lean#L52)

`def` · Evaluate with quantifiers restricted to E. Equality compares the objects themselves.

```lean
PhilLib.FO.evalOn {L : PhilLib.FO.Signature} {D : Type} (E : D → Prop)
  (m : PhilLib.FO.Model L D) {V : Type} (ρ : V → D) : PhilLib.FO.Formula L V → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FO.evalOn {L : PhilLib.FO.Signature} {D : Type} (E : D → Prop) (m : PhilLib.FO.Model L D) {V : Type}
  (ρ : V → D) : PhilLib.FO.Formula L V → Prop
```

</details>

### [`PhilLib.FO.eval`](../PhilLib/Logic/FirstOrder.lean#L60)

`def` · Standard unrestricted evaluation. Impose Nonempty D for the usual nonempty convention.

```lean
PhilLib.FO.eval {L : PhilLib.FO.Signature} {V D : Type} (m : PhilLib.FO.Model L D) (ρ : V → D) :
  PhilLib.FO.Formula L V → Prop
```

### [`PhilLib.FO.holds`](../PhilLib/Logic/FirstOrder.lean#L63)

`def` · Satisfaction for closed formulas on a fixed carrier.

```lean
PhilLib.FO.holds {L : PhilLib.FO.Signature} (D : Type) :
  PhilLib.Semantics.Satisfaction (PhilLib.FO.Formula L Empty) (PhilLib.FO.Model L D)
```

### [`PhilLib.FO.all`](../PhilLib/Logic/FirstOrder.lean#L67)

`def` · Universal quantification defined by classical duality.

```lean
PhilLib.FO.all {L : PhilLib.FO.Signature} {V : Type} (p : PhilLib.FO.Formula L (Option V)) :
  PhilLib.FO.Formula L V
```

### [`PhilLib.FO.replace`](../PhilLib/Logic/FirstOrder.lean#L76)

`def` · Parallel term substitution evaluates each replacement in the original environment.

```lean
PhilLib.FO.replace {L : PhilLib.FO.Signature} {V U : Type} (σ : V → PhilLib.FO.Term L U) :
  PhilLib.FO.Term L V → PhilLib.FO.Term L U
```

### [`PhilLib.FO.weaken`](../PhilLib/Logic/FirstOrder.lean#L88)

`def` · Shift a term under one new binder.

```lean
PhilLib.FO.weaken {L : PhilLib.FO.Signature} {V : Type} (t : PhilLib.FO.Term L V) :
  PhilLib.FO.Term L (Option V)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FO.weaken {L : PhilLib.FO.Signature} {V : Type} (t : PhilLib.FO.Term L V) : PhilLib.FO.Term L (Option V)
```

</details>

### [`PhilLib.FO.lift`](../PhilLib/Logic/FirstOrder.lean#L96)

`def` · Keep the bound variable fixed and shift each replacement under the binder.

```lean
PhilLib.FO.lift {L : PhilLib.FO.Signature} {V U : Type} (σ : V → PhilLib.FO.Term L U) :
  Option V → PhilLib.FO.Term L (Option U)
```

### [`PhilLib.FO.substitute`](../PhilLib/Logic/FirstOrder.lean#L101)

`def` · Capture-avoiding simultaneous substitution for all free variables.

```lean
PhilLib.FO.substitute {L : PhilLib.FO.Signature} {V U : Type} (σ : V → PhilLib.FO.Term L U) :
  PhilLib.FO.Formula L V → PhilLib.FO.Formula L U
```

### [`PhilLib.FO.instantiate`](../PhilLib/Logic/FirstOrder.lean#L127)

`def` · Instantiate the distinguished variable by a term, leaving all other variables free.

```lean
PhilLib.FO.instantiate {L : PhilLib.FO.Signature} {V : Type} (t : PhilLib.FO.Term L V)
  (p : PhilLib.FO.Formula L (Option V)) : PhilLib.FO.Formula L V
```

## PhilLib.Logic.Frames

[Source](../PhilLib/Logic/Frames.lean) · [Guide](Models.md) · [PhilLib.Logic.Frames](Audit.md#philliblogicframes) · 13 entries

All predicates of worlds are available to test T, D, B, 4 and 5 against frame properties. S4 and S5 constrain the relation supplied to each result.

[13 theorems in this module](Theorems.md#philliblogicframes)

### [`PhilLib.Frame.Reflexive`](../PhilLib/Logic/Frames.lean#L16)

`def` · Each world accesses itself.

```lean
PhilLib.Frame.Reflexive.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.Serial`](../PhilLib/Logic/Frames.lean#L18)

`def` · Every world has at least one successor.

```lean
PhilLib.Frame.Serial.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.Symmetric`](../PhilLib/Logic/Frames.lean#L20)

`def` · Each accessibility edge can be traversed in reverse.

```lean
PhilLib.Frame.Symmetric.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.Transitive`](../PhilLib/Logic/Frames.lean#L22)

`def` · Every two-step path has a direct accessibility edge.

```lean
PhilLib.Frame.Transitive.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.Euclidean`](../PhilLib/Logic/Frames.lean#L24)

`def` · Any two successors of a world are related in the stated order.

```lean
PhilLib.Frame.Euclidean.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.T`](../PhilLib/Logic/Frames.lean#L27)

`def` · Axiom T requires every necessity to hold at the evaluation world.

```lean
PhilLib.Frame.T.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.D`](../PhilLib/Logic/Frames.lean#L29)

`def` · Axiom D requires every necessity to be possible.

```lean
PhilLib.Frame.D.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.B`](../PhilLib/Logic/Frames.lean#L31)

`def` · Axiom B requires each truth to remain possible at every accessible world.

```lean
PhilLib.Frame.B.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.Four`](../PhilLib/Logic/Frames.lean#L33)

`def` · Axiom 4 requires every necessity to be necessary at each accessible world.

```lean
PhilLib.Frame.Four.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.Five`](../PhilLib/Logic/Frames.lean#L35)

`def` · Axiom 5 requires every possibility to be necessarily possible.

```lean
PhilLib.Frame.Five.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.S4`](../PhilLib/Logic/Frames.lean#L66)

`structure` · S4 frames carry a preorder.

```lean
PhilLib.Frame.S4.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.S5`](../PhilLib/Logic/Frames.lean#L71)

`structure` · S5 frames carry an equivalence relation.

```lean
PhilLib.Frame.S5.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Frame.Reach`](../PhilLib/Logic/Frames.lean#L105)

`inductive` · Directed reachability in zero or more steps. Used to test the need for
one-step symmetry and Euclideanness in different comparison backgrounds.

```lean
PhilLib.Frame.Reach.{u} {W : Type u} (R : PhilLib.Relation W) (x : W) : W → Prop
```

## PhilLib.Logic.Free

[Source](../PhilLib/Logic/Free.lean) · [Guide](LogicP2.md) · [PhilLib.Logic.Free](Audit.md#philliblogicfree) · 5 entries

Terms take outer values. Positive, strict negative and strong Kleene neutral policies differ on atomic formulas when some argument lies outside the quantifier range.

[10 theorems in this module](Theorems.md#philliblogicfree)

### [`PhilLib.FO.Free.Policy`](../PhilLib/Logic/Free.lean#L20)

`inductive` · Positive, strict negative and truth-gappy atomic predication.

```lean
PhilLib.FO.Free.Policy : Type
```

### [`PhilLib.FO.Free.atom`](../PhilLib/Logic/Free.lean#L26)

`def` · P gives the classical outer verdict and definedness covers every argument.

```lean
PhilLib.FO.Free.atom (definedness P : Prop) : PhilLib.FO.Free.Policy → PhilLib.ManyValued.Value
```

### [`PhilLib.FO.Free.assess`](../PhilLib/Logic/Free.lean#L33)

`def` · Truth and falsity support on the entire first-order syntax.
Existential falsity requires refutation at every inner object.

```lean
PhilLib.FO.Free.assess {L : PhilLib.FO.Signature} {D : Type} (k : PhilLib.FO.Free.Policy)
  (E : D → Prop) (m : PhilLib.FO.Model L D) {V : Type} (ρ : V → D) :
  PhilLib.FO.Formula L V → PhilLib.ManyValued.Value
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FO.Free.assess {L : PhilLib.FO.Signature} {D : Type} (k : PhilLib.FO.Free.Policy) (E : D → Prop)
  (m : PhilLib.FO.Model L D) {V : Type} (ρ : V → D) : PhilLib.FO.Formula L V → PhilLib.ManyValued.Value
```

</details>

### [`PhilLib.FO.Free.UI`](../PhilLib/Logic/Free.lean#L110)

`def` · Universal instantiation for a fixed term, uniformly over all matrix formulas.

```lean
PhilLib.FO.Free.UI {L : PhilLib.FO.Signature} {V D : Type} (E : D → Prop)
  (m : PhilLib.FO.Model L D) (ρ : V → D) (t : PhilLib.FO.Term L V) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FO.Free.UI {L : PhilLib.FO.Signature} {V D : Type} (E : D → Prop) (m : PhilLib.FO.Model L D) (ρ : V → D)
  (t : PhilLib.FO.Term L V) : Prop
```

</details>

### [`PhilLib.FO.Free.EG`](../PhilLib/Logic/Free.lean#L114)

`def` · Existential generalization in the same positive semantics.

```lean
PhilLib.FO.Free.EG {L : PhilLib.FO.Signature} {V D : Type} (E : D → Prop)
  (m : PhilLib.FO.Model L D) (ρ : V → D) (t : PhilLib.FO.Term L V) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FO.Free.EG {L : PhilLib.FO.Signature} {V D : Type} (E : D → Prop) (m : PhilLib.FO.Model L D) (ρ : V → D)
  (t : PhilLib.FO.Term L V) : Prop
```

</details>

## PhilLib.Logic.Goedel

[Source](../PhilLib/Logic/Goedel.lean) · [Guide](LogicP2.md) · [PhilLib.Logic.Goedel](Audit.md#philliblogicgoedel) · 9 entries

Translate propositional forcing into S4 semantics on the same preorder. The modal side admits arbitrary valuations.

[8 theorems in this module](Theorems.md#philliblogicgoedel)

### [`PhilLib.IPC.meet`](../PhilLib/Logic/Goedel.lean#L20)

`def` · Classical conjunction in the implication and falsity basis.

```lean
PhilLib.IPC.meet {A : Type} (p q : PhilLib.Modal.Formula A) : PhilLib.Modal.Formula A
```

### [`PhilLib.IPC.join`](../PhilLib/Logic/Goedel.lean#L24)

`def` · Classical disjunction in the implication and falsity basis.

```lean
PhilLib.IPC.join {A : Type} (p q : PhilLib.Modal.Formula A) : PhilLib.Modal.Formula A
```

### [`PhilLib.IPC.goedel`](../PhilLib/Logic/Goedel.lean#L28)

`def` · Box each atom and implication. Conjunction and disjunction remain local.

```lean
PhilLib.IPC.goedel {A : Type} : PhilLib.IPC.Formula A → PhilLib.Modal.Formula A
```

### [`PhilLib.IPC.interior`](../PhilLib/Logic/Goedel.lean#L36)

`def` · The persistent part of an arbitrary modal valuation.

```lean
PhilLib.IPC.interior {W A : Type} (s : PhilLib.IPC.Base W) (v : A → PhilLib.Intension W) :
  PhilLib.IPC.Valuation s A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.IPC.interior {W A : Type} (s : PhilLib.IPC.Base W) (v : A → PhilLib.Intension W) :
  @PhilLib.IPC.Valuation W s A
```

</details>

### [`PhilLib.IPC.pointed`](../PhilLib/Logic/Goedel.lean#L73)

`def` · Local IPC satisfaction on a fixed preorder.

```lean
PhilLib.IPC.pointed {W A : Type} (s : PhilLib.IPC.Base W) :
  PhilLib.Semantics.Satisfaction (PhilLib.IPC.Formula A) (PhilLib.IPC.Valuation s A × W)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.IPC.pointed {W A : Type} (s : PhilLib.IPC.Base W) :
  PhilLib.Semantics.Satisfaction (PhilLib.IPC.Formula A) (Prod (@PhilLib.IPC.Valuation W s A) W)
```

</details>

### [`PhilLib.IPC.modalPointed`](../PhilLib/Logic/Goedel.lean#L77)

`def` · Local modal satisfaction on the same frame, without requiring persistence.

```lean
PhilLib.IPC.modalPointed {W A : Type} (s : PhilLib.IPC.Base W) :
  PhilLib.Semantics.Satisfaction (PhilLib.Modal.Formula A) ((A → PhilLib.Intension W) × W)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.IPC.modalPointed {W A : Type} (s : PhilLib.IPC.Base W) :
  PhilLib.Semantics.Satisfaction (PhilLib.Modal.Formula A) (Prod (A → PhilLib.Intension W) W)
```

</details>

### [`PhilLib.IPC.embedding`](../PhilLib/Logic/Goedel.lean#L81)

`def` · The translation keeps the designated stage fixed.

```lean
PhilLib.IPC.embedding {W A : Type} (s : PhilLib.IPC.Base W) :
  PhilLib.Semantics.Translation (PhilLib.IPC.pointed s) (PhilLib.IPC.modalPointed s)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.IPC.embedding {W A : Type} (s : PhilLib.IPC.Base W) :
  @PhilLib.Semantics.Translation (PhilLib.IPC.Formula A) (Prod (@PhilLib.IPC.Valuation W s A) W)
    (PhilLib.Modal.Formula A) (Prod (A → PhilLib.Intension W) W) (@PhilLib.IPC.pointed W A s)
    (@PhilLib.IPC.modalPointed W A s)
```

</details>

### [`PhilLib.IPC.Convergence`](../PhilLib/Logic/Goedel.lean#L102)

`def` · The modal convergence principle tests arbitrary predicates, including nonpersistent ones.

```lean
PhilLib.IPC.Convergence {W : Type} (s : PhilLib.IPC.Base W) : Prop
```

### [`PhilLib.IPC.OrderedPossibilities`](../PhilLib/Logic/Goedel.lean#L106)

`def` · Either order of realizing the two possibilities is allowed.

```lean
PhilLib.IPC.OrderedPossibilities {W : Type} (s : PhilLib.IPC.Base W) : Prop
```

## PhilLib.Logic.Interactions

[Source](../PhilLib/Logic/Interactions.lean) · [Guide](Interactions.md) · [PhilLib.Logic.Interactions](Audit.md#philliblogicinteractions) · 0 entries

Transfer theorems identify a ranking for revision and conditionals or a relation across modal readings. Strict comparisons with S5 use frames with two worlds.

[7 theorems in this module](Theorems.md#philliblogicinteractions)

## PhilLib.Logic.Intuitionistic

[Source](../PhilLib/Logic/Intuitionistic.lean) · [Guide](LogicP2.md) · [PhilLib.Logic.Intuitionistic](Audit.md#philliblogicintuitionistic) · 15 entries

Persistent valuations on preorders interpret intuitionistic implication, negation and intermediate schemata. Counterframes use four stages.

[12 theorems in this module](Theorems.md#philliblogicintuitionistic)

### [`PhilLib.IPC.Base`](../PhilLib/Logic/Intuitionistic.lean#L17)

`abbrev` · An information preorder. Equivalent stages need not be identical.

```lean
PhilLib.IPC.Base (W : Type) : Type
```

### [`PhilLib.IPC.Valuation`](../PhilLib/Logic/Intuitionistic.lean#L20)

`structure` · Atomic information persists at every later stage.

```lean
PhilLib.IPC.Valuation {W : Type} (r : PhilLib.IPC.Base W) (A : Type) : Type
```

### [`PhilLib.IPC.Formula`](../PhilLib/Logic/Intuitionistic.lean#L25)

`inductive` · The propositional language with primitive disjunction and falsity.

```lean
PhilLib.IPC.Formula (A : Type) : Type
```

### [`PhilLib.IPC.neg`](../PhilLib/Logic/Intuitionistic.lean#L35)

`def` · Negation is implication to absurdity.

```lean
PhilLib.IPC.neg {A : Type} (p : PhilLib.IPC.Formula A) : PhilLib.IPC.Formula A
```

### [`PhilLib.IPC.forces`](../PhilLib/Logic/Intuitionistic.lean#L38)

`def` · Implication tests all extensions, including the stage under evaluation.

```lean
PhilLib.IPC.forces {W A : Type} {r : PhilLib.IPC.Base W} (v : PhilLib.IPC.Valuation r A) :
  PhilLib.IPC.Formula A → PhilLib.Intension W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.IPC.forces {W A : Type} {r : PhilLib.IPC.Base W} (v : @PhilLib.IPC.Valuation W r A) :
  PhilLib.IPC.Formula A → PhilLib.Intension W
```

</details>

### [`PhilLib.IPC.EM`](../PhilLib/Logic/Intuitionistic.lean#L66)

`def` · Frame validity of excluded middle.

```lean
PhilLib.IPC.EM {W : Type} (s : PhilLib.IPC.Base W) : Prop
```

### [`PhilLib.IPC.DNE`](../PhilLib/Logic/Intuitionistic.lean#L70)

`def` · Frame validity of double-negation elimination.

```lean
PhilLib.IPC.DNE {W : Type} (s : PhilLib.IPC.Base W) : Prop
```

### [`PhilLib.IPC.Prelinearity`](../PhilLib/Logic/Intuitionistic.lean#L74)

`def` · Gödel–Dummett prelinearity.

```lean
PhilLib.IPC.Prelinearity {W : Type} (s : PhilLib.IPC.Base W) : Prop
```

### [`PhilLib.IPC.WeakEM`](../PhilLib/Logic/Intuitionistic.lean#L78)

`def` · The weak excluded middle schema of KC.

```lean
PhilLib.IPC.WeakEM {W : Type} (s : PhilLib.IPC.Base W) : Prop
```

### [`PhilLib.IPC.ConnectedAbove`](../PhilLib/Logic/Intuitionistic.lean#L82)

`def` · Every two stages above a common stage are comparable.

```lean
PhilLib.IPC.ConnectedAbove {W : Type} (s : PhilLib.IPC.Base W) : Prop
```

### [`PhilLib.IPC.DirectedAbove`](../PhilLib/Logic/Intuitionistic.lean#L85)

`def` · Every two stages above a common stage have a common extension.

```lean
PhilLib.IPC.DirectedAbove {W : Type} (s : PhilLib.IPC.Base W) : Prop
```

### [`PhilLib.IPC.principal`](../PhilLib/Logic/Intuitionistic.lean#L89)

`def` · Principal upsets provide persistent valuations for converse arguments.

```lean
PhilLib.IPC.principal {W A : Type} (s : PhilLib.IPC.Base W) (f : A → W) :
  PhilLib.IPC.Valuation s A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.IPC.principal {W A : Type} (s : PhilLib.IPC.Base W) (f : A → W) : @PhilLib.IPC.Valuation W s A
```

</details>

### [`PhilLib.IPC.chain`](../PhilLib/Logic/Intuitionistic.lean#L171)

`def` · The four-stage chain has proper information growth.

```lean
PhilLib.IPC.chain : PhilLib.IPC.Base (Fin 4)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.IPC.chain : PhilLib.IPC.Base (Fin (@OfNat.ofNat Nat (nat_lit 4) (instOfNatNat (nat_lit 4))))
```

</details>

### [`PhilLib.IPC.diamond`](../PhilLib/Logic/Intuitionistic.lean#L174)

`def` · Two incomparable middle stages share a bottom and a top.

```lean
PhilLib.IPC.diamond : PhilLib.IPC.Base (Fin 4)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.IPC.diamond : PhilLib.IPC.Base (Fin (@OfNat.ofNat Nat (nat_lit 4) (instOfNatNat (nat_lit 4))))
```

</details>

### [`PhilLib.IPC.fork`](../PhilLib/Logic/Intuitionistic.lean#L178)

`def` · Three incompatible continuations above the initial stage.

```lean
PhilLib.IPC.fork : PhilLib.IPC.Base (Fin 4)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.IPC.fork : PhilLib.IPC.Base (Fin (@OfNat.ofNat Nat (nat_lit 4) (instOfNatNat (nat_lit 4))))
```

</details>

## PhilLib.Logic.Limit

[Source](../PhilLib/Logic/Limit.lean) · [Guide](MeaningReview.md) · [PhilLib.Logic.Limit](Audit.md#philliblogiclimit) · 8 entries

Compare threshold and minimum readings of counterfactuals on a total preorder, including approaching sequences without a nearest antecedent world.

[9 theorems in this module](Theorems.md#philliblogiclimit)

### [`PhilLib.Closeness.Order`](../PhilLib/Logic/Limit.lean#L19)

`structure` · A total preorder at a fixed evaluation point.

```lean
PhilLib.Closeness.Order (W : Type) : Type
```

### [`PhilLib.Closeness.Sphere`](../PhilLib/Logic/Limit.lean#L26)

`def` · All antecedent worlds at or inside some threshold satisfy the consequent.

```lean
PhilLib.Closeness.Sphere {W : Type} (r : PhilLib.Closeness.Order W)
  (p q : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Closeness.Sphere {W : Type} (r : PhilLib.Closeness.Order W) (p q : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Closeness.Nearest`](../PhilLib/Logic/Limit.lean#L30)

`def` · A world at least as close as every other antecedent world.

```lean
PhilLib.Closeness.Nearest {W : Type} (r : PhilLib.Closeness.Order W) (p : PhilLib.Intension W)
  (u : W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Closeness.Nearest {W : Type} (r : PhilLib.Closeness.Order W) (p : PhilLib.Intension W) (u : W) : Prop
```

</details>

### [`PhilLib.Closeness.Minima`](../PhilLib/Logic/Limit.lean#L34)

`def` · The minimum-based reading can be vacuous even for a possible antecedent.

```lean
PhilLib.Closeness.Minima {W : Type} (r : PhilLib.Closeness.Order W)
  (p q : PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Closeness.Minima {W : Type} (r : PhilLib.Closeness.Order W) (p q : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Closeness.Limit`](../PhilLib/Logic/Limit.lean#L38)

`def` · Attainment, conditional on accessible antecedent worlds existing.

```lean
PhilLib.Closeness.Limit {W : Type} (r : PhilLib.Closeness.Order W) (p : PhilLib.Intension W) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Closeness.Limit {W : Type} (r : PhilLib.Closeness.Order W) (p : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Closeness.byRank`](../PhilLib/Logic/Limit.lean#L83)

`def` · Lower natural numbers represent closer worlds.

```lean
PhilLib.Closeness.byRank {W : Type} (rank : W → W → Nat) (w : W) : PhilLib.Closeness.Order W
```

### [`PhilLib.Closeness.approach`](../PhilLib/Logic/Limit.lean#L94)

`def` · The evaluation point is none. Among other points, larger indices
come strictly closer to it.

```lean
PhilLib.Closeness.approach : PhilLib.Closeness.Order (Option Nat)
```

### [`PhilLib.Closeness.change`](../PhilLib/Logic/Limit.lean#L106)

`def` · Every point other than the evaluation point satisfies this antecedent.

```lean
PhilLib.Closeness.change (w : Option Nat) : Prop
```

## PhilLib.Logic.LinearTime

[Source](../PhilLib/Logic/LinearTime.lean) · [Guide](LogicCompletion.md) · [PhilLib.Logic.LinearTime](Audit.md#philliblogiclineartime) · 14 entries

The live positions of a trace form a nonempty initial segment of natural time. Strong next and inclusive until generate the temporal syntax.

[14 theorems in this module](Theorems.md#philliblogiclineartime)

### [`PhilLib.LTL.Horizon`](../PhilLib/Logic/LinearTime.lean#L16)

`structure` · A finite or infinite prefix of discrete time, starting at zero.

```lean
PhilLib.LTL.Horizon : Type
```

### [`PhilLib.LTL.through`](../PhilLib/Logic/LinearTime.lean#L22)

`def` · A trace ending at the indicated index, inclusive.

```lean
PhilLib.LTL.through (last : Nat) : PhilLib.LTL.Horizon
```

### [`PhilLib.LTL.infinite`](../PhilLib/Logic/LinearTime.lean#L26)

`def` · All natural times are available.

```lean
PhilLib.LTL.infinite : PhilLib.LTL.Horizon
```

### [`PhilLib.LTL.Next`](../PhilLib/Logic/LinearTime.lean#L29)

`def` · Next requires a successor.

```lean
PhilLib.LTL.Next (h : PhilLib.LTL.Horizon) (p : PhilLib.Intension Nat) (i : Nat) : Prop
```

### [`PhilLib.LTL.WeakNext`](../PhilLib/Logic/LinearTime.lean#L32)

`def` · Weak next puts no constraint on a final instant.

```lean
PhilLib.LTL.WeakNext (h : PhilLib.LTL.Horizon) (p : PhilLib.Intension Nat) (i : Nat) : Prop
```

### [`PhilLib.LTL.Until`](../PhilLib/Logic/LinearTime.lean#L35)

`def` · A right-hand witness must occur. The left-hand side holds up to but excluding it.

```lean
PhilLib.LTL.Until (h : PhilLib.LTL.Horizon) (p q : PhilLib.Intension Nat) (i : Nat) : Prop
```

### [`PhilLib.LTL.Eventually`](../PhilLib/Logic/LinearTime.lean#L39)

`def` · Inclusive future possibility.

```lean
PhilLib.LTL.Eventually (h : PhilLib.LTL.Horizon) (p : PhilLib.Intension Nat) (i : Nat) : Prop
```

### [`PhilLib.LTL.Always`](../PhilLib/Logic/LinearTime.lean#L42)

`def` · Inclusive future necessity.

```lean
PhilLib.LTL.Always (h : PhilLib.LTL.Horizon) (p : PhilLib.Intension Nat) (i : Nat) : Prop
```

### [`PhilLib.LTL.WeakUntil`](../PhilLib/Logic/LinearTime.lean#L45)

`def` · Weak until permits indefinitely sustaining the left-hand condition.

```lean
PhilLib.LTL.WeakUntil (h : PhilLib.LTL.Horizon) (p q : PhilLib.Intension Nat) (i : Nat) : Prop
```

### [`PhilLib.LTL.Formula`](../PhilLib/Logic/LinearTime.lean#L49)

`inductive` · A vocabulary for finite-trace LTL as well as the standard infinite reading.

```lean
PhilLib.LTL.Formula (A : Type) : Type
```

### [`PhilLib.LTL.eval`](../PhilLib/Logic/LinearTime.lean#L59)

`def` · The atomic stream may have arbitrary values outside the horizon.

```lean
PhilLib.LTL.eval {A : Type} (h : PhilLib.LTL.Horizon) (v : A → PhilLib.Intension Nat) :
  PhilLib.LTL.Formula A → PhilLib.Intension Nat
```

### [`PhilLib.LTL.before`](../PhilLib/Logic/LinearTime.lean#L173)

`def` · Strict future on this trace omits the current instant.

```lean
PhilLib.LTL.before (h : PhilLib.LTL.Horizon) : PhilLib.Relation Nat
```

### [`PhilLib.LTL.Recurs`](../PhilLib/Logic/LinearTime.lean#L198)

`def` · Repeated occurrence in every remaining suffix.

```lean
PhilLib.LTL.Recurs (h : PhilLib.LTL.Horizon) (p : PhilLib.Intension Nat) : Prop
```

### [`PhilLib.LTL.Stabilizes`](../PhilLib/Logic/LinearTime.lean#L201)

`def` · Some suffix satisfies p throughout.

```lean
PhilLib.LTL.Stabilizes (h : PhilLib.LTL.Horizon) (p : PhilLib.Intension Nat) : Prop
```

## PhilLib.Logic.ManyValued

[Source](../PhilLib/Logic/ManyValued.lean) · [Guide](BeliefChange.md) · [PhilLib.Logic.ManyValued](Audit.md#philliblogicmanyvalued) · 16 entries

Classical logic, K3, LP and FDE vary admissible atomic support pairs for negation, conjunction and disjunction. Single-conclusion consequence preserves positive support. Separations use two atoms.

[18 theorems in this module](Theorems.md#philliblogicmanyvalued)

### [`PhilLib.ManyValued.Value`](../PhilLib/Logic/ManyValued.lean#L16)

`structure` · Independent positive and negative support conditions.

```lean
PhilLib.ManyValued.Value : Type
```

### [`PhilLib.ManyValued.Value.negate`](../PhilLib/Logic/ManyValued.lean#L21)

`def` · Negation exchanges the two support conditions.

```lean
PhilLib.ManyValued.Value.negate (v : PhilLib.ManyValued.Value) : PhilLib.ManyValued.Value
```

### [`PhilLib.ManyValued.NoGlut`](../PhilLib/Logic/ManyValued.lean#L24)

`def` · Positive and negative support cannot both be present.

```lean
PhilLib.ManyValued.NoGlut (v : PhilLib.ManyValued.Value) : Prop
```

### [`PhilLib.ManyValued.NoGap`](../PhilLib/Logic/ManyValued.lean#L26)

`def` · Positive or negative support is present.

```lean
PhilLib.ManyValued.NoGap (v : PhilLib.ManyValued.Value) : Prop
```

### [`PhilLib.ManyValued.Logic`](../PhilLib/Logic/ManyValued.lean#L29)

`inductive` · The four regimes for admitting pairs of truth and falsity support.

```lean
PhilLib.ManyValued.Logic : Type
```

### [`PhilLib.ManyValued.Allows`](../PhilLib/Logic/ManyValued.lean#L35)

`def` · The logics differ only in the support pairs they allow at atoms.

```lean
PhilLib.ManyValued.Allows : PhilLib.ManyValued.Logic → PhilLib.ManyValued.Value → Prop
```

### [`PhilLib.ManyValued.Formula`](../PhilLib/Logic/ManyValued.lean#L42)

`inductive` · Expressions built from atoms, negation, conjunction and disjunction.

```lean
PhilLib.ManyValued.Formula (A : Type) : Type
```

### [`PhilLib.ManyValued.eval`](../PhilLib/Logic/ManyValued.lean#L52)

`def` · Negation interchanges support. Conjunction meets positive information and
joins negative information. Disjunction does the dual operation.

```lean
PhilLib.ManyValued.eval {A : Type} (v : A → PhilLib.ManyValued.Value) :
  PhilLib.ManyValued.Formula A → PhilLib.ManyValued.Value
```

### [`PhilLib.ManyValued.Sequent`](../PhilLib/Logic/ManyValued.lean#L93)

`structure` · A finite list of premises with a single conclusion.

```lean
PhilLib.ManyValued.Sequent (A : Type) : Type
```

### [`PhilLib.ManyValued.Consequence`](../PhilLib/Logic/ManyValued.lean#L98)

`def` · Every admissible valuation supporting all premises also supports the conclusion.

```lean
PhilLib.ManyValued.Consequence {A : Type} (L : PhilLib.ManyValued.Logic)
  (s : PhilLib.ManyValued.Sequent A) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ManyValued.Consequence {A : Type} (L : PhilLib.ManyValued.Logic) (s : PhilLib.ManyValued.Sequent A) :
  Prop
```

</details>

### [`PhilLib.ManyValued.explosion`](../PhilLib/Logic/ManyValued.lean#L108)

`def` · The sequent with a contradiction as premise and an arbitrary conclusion.

```lean
PhilLib.ManyValued.explosion {A : Type} (p q : PhilLib.ManyValued.Formula A) :
  PhilLib.ManyValued.Sequent A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ManyValued.explosion {A : Type} (p q : PhilLib.ManyValued.Formula A) : PhilLib.ManyValued.Sequent A
```

</details>

### [`PhilLib.ManyValued.excludedMiddle`](../PhilLib/Logic/ManyValued.lean#L110)

`def` · The premise-free sequent concluding a formula or its negation.

```lean
PhilLib.ManyValued.excludedMiddle {A : Type} (p : PhilLib.ManyValued.Formula A) :
  PhilLib.ManyValued.Sequent A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ManyValued.excludedMiddle {A : Type} (p : PhilLib.ManyValued.Formula A) : PhilLib.ManyValued.Sequent A
```

</details>

### [`PhilLib.ManyValued.p`](../PhilLib/Logic/ManyValued.lean#L125)

`def` · The first atom used in separating valuations.

```lean
PhilLib.ManyValued.p : PhilLib.ManyValued.Formula Bool
```

### [`PhilLib.ManyValued.q`](../PhilLib/Logic/ManyValued.lean#L127)

`def` · The second atom used in separating valuations.

```lean
PhilLib.ManyValued.q : PhilLib.ManyValued.Formula Bool
```

### [`PhilLib.ManyValued.Explosive`](../PhilLib/Logic/ManyValued.lean#L149)

`def` · Every contradiction over the two-atom vocabulary entails every conclusion.

```lean
PhilLib.ManyValued.Explosive (L : PhilLib.ManyValued.Logic) : Prop
```

### [`PhilLib.ManyValued.ExcludedMiddle`](../PhilLib/Logic/ManyValued.lean#L151)

`def` · Every instance of excluded middle over the two-atom vocabulary is valid.

```lean
PhilLib.ManyValued.ExcludedMiddle (L : PhilLib.ManyValued.Logic) : Prop
```

## PhilLib.Logic.MinimalConflict

[Source](../PhilLib/Logic/MinimalConflict.lean) · [Guide](Background.md) · [PhilLib.Logic.MinimalConflict](Audit.md#philliblogicminimalconflict) · 8 entries

An indexed family of predicates on the background models is tested by deleting individual commitments. The family can be infinite.

[11 theorems in this module](Theorems.md#philliblogicminimalconflict)

### [`PhilLib.Comparison.joint`](../PhilLib/Logic/MinimalConflict.lean#L18)

`def` · All members of the indexed family hold at this model.

```lean
PhilLib.Comparison.joint.{u, v} {M : Type u} {I : Type v} (F : I → M → Prop) (m : M) : Prop
```

### [`PhilLib.Comparison.jointOn`](../PhilLib/Logic/MinimalConflict.lean#L21)

`def` · Only the members whose indices pass the retention test are required.

```lean
PhilLib.Comparison.jointOn.{u, v} {M : Type u} {I : Type v} (F : I → M → Prop) (keep : I → Prop)
  (m : M) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Comparison.jointOn.{u, v} {M : Type u} {I : Type v} (F : I → M → Prop) (keep : I → Prop) (m : M) : Prop
```

</details>

### [`PhilLib.Comparison.omitOne`](../PhilLib/Logic/MinimalConflict.lean#L24)

`def` · Retain every commitment except the one at i.

```lean
PhilLib.Comparison.omitOne.{u, v} {M : Type u} {I : Type v} (F : I → M → Prop) (i : I) (m : M) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Comparison.omitOne.{u, v} {M : Type u} {I : Type v} (F : I → M → Prop) (i : I) (m : M) : Prop
```

</details>

### [`PhilLib.Comparison.MinimalConflict`](../PhilLib/Logic/MinimalConflict.lean#L28)

`structure` · B is possible, the full family is impossible under B, and dropping each
single commitment restores satisfiability under B.

```lean
PhilLib.Comparison.MinimalConflict.{u, v} {M : Type u} {I : Type v} (B : M → Prop)
  (F : I → M → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Comparison.MinimalConflict.{u, v} {M : Type u} {I : Type v} (B : M → Prop) (F : I → M → Prop) : Prop
```

</details>

### [`PhilLib.Comparison.MinimalSufficient`](../PhilLib/Logic/MinimalConflict.lean#L35)

`structure` · The family has a joint admissible instance and entails Q. Every single
deletion admits a countermodel to Q with the background still in place.

```lean
PhilLib.Comparison.MinimalSufficient.{u, v} {M : Type u} {I : Type v} (B : M → Prop)
  (F : I → M → Prop) (Q : M → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Comparison.MinimalSufficient.{u, v} {M : Type u} {I : Type v} (B : M → Prop) (F : I → M → Prop)
  (Q : M → Prop) : Prop
```

</details>

### [`PhilLib.Comparison.adjoin`](../PhilLib/Logic/MinimalConflict.lean#L41)

`def` · Adjoin one extra commitment at a fresh index.

```lean
PhilLib.Comparison.adjoin.{u, v} {M : Type u} {I : Type v} (F : I → M → Prop) (R : M → Prop) :
  Option I → M → Prop
```

### [`PhilLib.Comparison.pairFamily`](../PhilLib/Logic/MinimalConflict.lean#L46)

`def` · Encode a pair of positions with indices true and false, respectively.

```lean
PhilLib.Comparison.pairFamily.{u} {M : Type u} (P Q : M → Prop) : Bool → M → Prop
```

### [`PhilLib.Comparison.tripleFamily`](../PhilLib/Logic/MinimalConflict.lean#L51)

`def` · A third position at none extends the pair at some true and some false.

```lean
PhilLib.Comparison.tripleFamily.{u} {M : Type u} (P Q R : M → Prop) : Option Bool → M → Prop
```

## PhilLib.Logic.MixedStandards

[Source](../PhilLib/Logic/MixedStandards.lean) · [Guide](MeaningReview.md) · [PhilLib.Logic.MixedStandards](Audit.md#philliblogicmixedstandards) · 6 entries

Vary the premise and conclusion standards on one Strong Kleene matrix and compare detachment under two choices of conditional.

[13 theorems in this module](Theorems.md#philliblogicmixedstandards)

### [`PhilLib.MixedStandards.strictTruth`](../PhilLib/Logic/MixedStandards.lean#L13)

`def` · The strict standard demands positive support.

```lean
PhilLib.MixedStandards.strictTruth (v : PhilLib.ManyValued.Value) : Prop
```

### [`PhilLib.MixedStandards.tolerant`](../PhilLib/Logic/MixedStandards.lean#L16)

`def` · The tolerant standard accepts absence of negative support, including a gap.

```lean
PhilLib.MixedStandards.tolerant (v : PhilLib.ManyValued.Value) : Prop
```

### [`PhilLib.MixedStandards.Mixed`](../PhilLib/Logic/MixedStandards.lean#L19)

`def` · Keep the K3 valuations and vary the premise and conclusion standards separately.

```lean
PhilLib.MixedStandards.Mixed {A : Type} (before after : PhilLib.ManyValued.Value → Prop)
  (s : PhilLib.ManyValued.Sequent A) : Prop
```

### [`PhilLib.MixedStandards.dual`](../PhilLib/Logic/MixedStandards.lean#L29)

`def` · Exchange a gap with a glut, leaving classical values unchanged.

```lean
PhilLib.MixedStandards.dual (v : PhilLib.ManyValued.Value) : PhilLib.ManyValued.Value
```

### [`PhilLib.MixedStandards.arrow`](../PhilLib/Logic/MixedStandards.lean#L116)

`def` · If the antecedent is designated, take the consequent's whole value.
Otherwise take the true-only value.

```lean
PhilLib.MixedStandards.arrow (x y : PhilLib.ManyValued.Value) : PhilLib.ManyValued.Value
```

### [`PhilLib.MixedStandards.SupportsMP`](../PhilLib/Logic/MixedStandards.lean#L149)

`def` · Detachment for any binary operation on support values.

```lean
PhilLib.MixedStandards.SupportsMP
  (op : PhilLib.ManyValued.Value → PhilLib.ManyValued.Value → PhilLib.ManyValued.Value)
  (L : PhilLib.ManyValued.Logic) : Prop
```

## PhilLib.Logic.ModalSystems

[Source](../PhilLib/Logic/ModalSystems.lean) · [Guide](LogicP2.md) · [PhilLib.Logic.ModalSystems](Audit.md#philliblogicmodalsystems) · 9 entries

Hilbert extensions use all substitution instances of the designated additional schemata. Frame tests and comparisons of actual derivations are distinguished.

[17 theorems in this module](Theorems.md#philliblogicmodalsystems)

### [`PhilLib.Modal.possible`](../PhilLib/Logic/ModalSystems.lean#L19)

`def` · The diamond abbreviation in the existing modal language.

```lean
PhilLib.Modal.possible {A : Type} (p : PhilLib.Modal.Formula A) : PhilLib.Modal.Formula A
```

### [`PhilLib.Modal.Schema`](../PhilLib/Logic/ModalSystems.lean#L27)

`inductive` · Five schemata for extending the normal Hilbert calculus.

```lean
PhilLib.Modal.Schema : Type
```

### [`PhilLib.Modal.instanceOf`](../PhilLib/Logic/ModalSystems.lean#L31)

`def` · Substitute an arbitrary modal formula in one schema.

```lean
PhilLib.Modal.instanceOf {A : Type} (p : PhilLib.Modal.Formula A) :
  PhilLib.Modal.Schema → PhilLib.Modal.Formula A
```

### [`PhilLib.Modal.condition`](../PhilLib/Logic/ModalSystems.lean#L39)

`def` · The matching structural conditions on accessibility.

```lean
PhilLib.Modal.condition {W : Type} (R : PhilLib.Relation W) : PhilLib.Modal.Schema → Prop
```

### [`PhilLib.Modal.System`](../PhilLib/Logic/ModalSystems.lean#L78)

`inductive` · The additional schemes for six normal systems.

```lean
PhilLib.Modal.System : Type
```

### [`PhilLib.Modal.includes`](../PhilLib/Logic/ModalSystems.lean#L82)

`def` · S5 is presented by T, 4 and 5.

```lean
PhilLib.Modal.includes : PhilLib.Modal.System → PhilLib.Modal.Schema → Prop
```

### [`PhilLib.Modal.axioms`](../PhilLib/Logic/ModalSystems.lean#L91)

`def` · Close a collection of schemata under all formula instances.

```lean
PhilLib.Modal.axioms {A : Type} (S : PhilLib.Modal.System) (p : PhilLib.Modal.Formula A) : Prop
```

### [`PhilLib.Modal.derives`](../PhilLib/Logic/ModalSystems.lean#L94)

`def` · A theorem of the indicated normal system.

```lean
PhilLib.Modal.derives {A : Type} (S : PhilLib.Modal.System) : PhilLib.Modal.Formula A → Prop
```

### [`PhilLib.Modal.Validates`](../PhilLib/Logic/ModalSystems.lean#L97)

`def` · All theorems hold globally under every valuation on the frame.

```lean
PhilLib.Modal.Validates {W : Type} (A : Type) (S : PhilLib.Modal.System)
  (R : PhilLib.Relation W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Modal.Validates {W : Type} (A : Type) (S : PhilLib.Modal.System) (R : PhilLib.Relation W) : Prop
```

</details>

## PhilLib.Logic.ModalTranslation

[Source](../PhilLib/Logic/ModalTranslation.lean) · [Guide](Semantics.md) · [PhilLib.Logic.ModalTranslation](Audit.md#philliblogicmodaltranslation) · 8 entries

A unary modal language is interpreted at a point or throughout a model with a fixed world type. Additional Hilbert axioms are global. Vocabulary maps are simultaneous substitutions.

[9 theorems in this module](Theorems.md#philliblogicmodaltranslation)

### [`PhilLib.Modal.Model`](../PhilLib/Logic/ModalTranslation.lean#L19)

`structure` · A modal model on a fixed carrier, with its relation and atomic valuation.

```lean
PhilLib.Modal.Model (A W : Type) : Type
```

### [`PhilLib.Modal.global`](../PhilLib/Logic/ModalTranslation.lean#L24)

`def` · Global truth of a formula, suitable for premises subject to necessitation.

```lean
PhilLib.Modal.global {A : Type} (W : Type) :
  PhilLib.Semantics.Satisfaction (PhilLib.Modal.Formula A) (PhilLib.Modal.Model A W)
```

### [`PhilLib.Modal.localTruth`](../PhilLib/Logic/ModalTranslation.lean#L28)

`def` · Local truth at a designated world.

```lean
PhilLib.Modal.localTruth {A : Type} (W : Type) :
  PhilLib.Semantics.Satisfaction (PhilLib.Modal.Formula A) (PhilLib.Modal.Model A W × W)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Modal.localTruth {A : Type} (W : Type) :
  PhilLib.Semantics.Satisfaction (PhilLib.Modal.Formula A) (Prod (PhilLib.Modal.Model A W) W)
```

</details>

### [`PhilLib.Modal.substitute`](../PhilLib/Logic/ModalTranslation.lean#L55)

`def` · Uniform, simultaneous replacement of atoms by target formulas.

```lean
PhilLib.Modal.substitute {A B : Type} (σ : A → PhilLib.Modal.Formula B) :
  PhilLib.Modal.Formula A → PhilLib.Modal.Formula B
```

### [`PhilLib.Modal.reduct`](../PhilLib/Logic/ModalTranslation.lean#L62)

`def` · The induced source valuation assigns to each atom its replacement's truth set.

```lean
PhilLib.Modal.reduct {A B W : Type} (σ : A → PhilLib.Modal.Formula B)
  (m : PhilLib.Modal.Model B W) : PhilLib.Modal.Model A W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Modal.reduct {A B W : Type} (σ : A → PhilLib.Modal.Formula B) (m : PhilLib.Modal.Model B W) :
  PhilLib.Modal.Model A W
```

</details>

### [`PhilLib.Modal.translation`](../PhilLib/Logic/ModalTranslation.lean#L76)

`def` · Uniform substitution gives a satisfaction-preserving change of language.

```lean
PhilLib.Modal.translation {A B : Type} (W : Type) (σ : A → PhilLib.Modal.Formula B) :
  PhilLib.Semantics.Translation (PhilLib.Modal.global W) (PhilLib.Modal.global W)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Modal.translation {A B : Type} (W : Type) (σ : A → PhilLib.Modal.Formula B) :
  @PhilLib.Semantics.Translation (PhilLib.Modal.Formula A) (PhilLib.Modal.Model A W) (PhilLib.Modal.Formula B)
    (PhilLib.Modal.Model B W) (@PhilLib.Modal.global A W) (@PhilLib.Modal.global B W)
```

</details>

### [`PhilLib.Modal.fresh`](../PhilLib/Logic/ModalTranslation.lean#L82)

`def` · Add one fresh propositional letter, leaving every old letter distinct.

```lean
PhilLib.Modal.fresh (A W : Type) :
  PhilLib.Semantics.Translation (PhilLib.Modal.global W) (PhilLib.Modal.global W)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Modal.fresh (A W : Type) :
  @PhilLib.Semantics.Translation (PhilLib.Modal.Formula A) (PhilLib.Modal.Model A W)
    (PhilLib.Modal.Formula (Option A)) (PhilLib.Modal.Model (Option A) W) (@PhilLib.Modal.global A W)
    (@PhilLib.Modal.global (Option A) W)
```

</details>

### [`PhilLib.Modal.BoundedMap`](../PhilLib/Logic/ModalTranslation.lean#L104)

`structure` · A map preserving atom values, mapping edges forward and lifting edges back.

```lean
PhilLib.Modal.BoundedMap {A W V : Type} (m : PhilLib.Modal.Model A W)
  (n : PhilLib.Modal.Model A V) (f : W → V) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Modal.BoundedMap {A W V : Type} (m : PhilLib.Modal.Model A W) (n : PhilLib.Modal.Model A V)
  (f : W → V) : Prop
```

</details>

## PhilLib.Logic.Paraconsistency

[Source](../PhilLib/Logic/Paraconsistency.lean) · [Guide](LogicCompletion.md) · [PhilLib.Logic.Paraconsistency](Audit.md#philliblogicparaconsistency) · 8 entries

Compare LP, FDE, K3 and classical support semantics on one syntax. Relate the one-premise FDE fragment to basic relevant implication.

[13 theorems in this module](Theorems.md#philliblogicparaconsistency)

### [`PhilLib.ManyValued.Paraconsistent`](../PhilLib/Logic/Paraconsistency.lean#L18)

`def` · A failure of explosion on the common two-letter vocabulary.

```lean
PhilLib.ManyValued.Paraconsistent (K : PhilLib.ManyValued.Logic) : Prop
```

### [`PhilLib.ManyValued.material`](../PhilLib/Logic/Paraconsistency.lean#L21)

`def` · A disjunction of the negated antecedent and the consequent.

```lean
PhilLib.ManyValued.material {A : Type} (a b : PhilLib.ManyValued.Formula A) :
  PhilLib.ManyValued.Formula A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ManyValued.material {A : Type} (a b : PhilLib.ManyValued.Formula A) : PhilLib.ManyValued.Formula A
```

</details>

### [`PhilLib.ManyValued.Detaches`](../PhilLib/Logic/Paraconsistency.lean#L24)

`def` · Modus ponens with the material connective.

```lean
PhilLib.ManyValued.Detaches (K : PhilLib.ManyValued.Logic) : Prop
```

### [`PhilLib.ManyValued.DisjunctiveSyllogism`](../PhilLib/Logic/Paraconsistency.lean#L28)

`def` · The inference from a disjunction and a denial of its first disjunct.

```lean
PhilLib.ManyValued.DisjunctiveSyllogism (K : PhilLib.ManyValued.Logic) : Prop
```

### [`PhilLib.ManyValued.replace`](../PhilLib/Logic/Paraconsistency.lean#L107)

`def` · Uniform substitution in the implication-free language.

```lean
PhilLib.ManyValued.replace {A B : Type} (σ : A → PhilLib.ManyValued.Formula B) :
  PhilLib.ManyValued.Formula A → PhilLib.ManyValued.Formula B
```

### [`PhilLib.Relevance.embed`](../PhilLib/Logic/Paraconsistency.lean#L146)

`def` · Include the first-degree fragment without reinterpreting its Boolean connectives.

```lean
PhilLib.Relevance.embed {A : Type} : PhilLib.ManyValued.Formula A → PhilLib.Relevance.Formula A
```

### [`PhilLib.Relevance.signs`](../PhilLib/Logic/Paraconsistency.lean#L153)

`def` · Positive support is truth here. Negative support is lack of truth at the twin site.

```lean
PhilLib.Relevance.signs {A W : Type} (f : PhilLib.Relevance.Frame W)
  (v : A → PhilLib.Intension W) (w : W) : A → PhilLib.ManyValued.Value
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Relevance.signs {A W : Type} (f : PhilLib.Relevance.Frame W) (v : A → PhilLib.Intension W) (w : W) :
  A → PhilLib.ManyValued.Value
```

</details>

### [`PhilLib.Relevance.twins`](../PhilLib/Logic/Paraconsistency.lean#L174)

`def` · Every support-pair assignment is represented by a single pair of star-related sites.

```lean
PhilLib.Relevance.twins : PhilLib.Relevance.Frame Bool
```

## PhilLib.Logic.ProofSystem

[Source](../PhilLib/Logic/ProofSystem.lean) · [Guide](Models.md) · [PhilLib.Logic.ProofSystem](Audit.md#philliblogicproofsystem) · 5 entries

A Hilbert calculus combines classical tautologies, K, extra axioms, modus ponens and necessitation. Soundness assumes global validity of the extra axioms under the given interpretation.

[5 theorems in this module](Theorems.md#philliblogicproofsystem)

### [`PhilLib.Modal.Formula`](../PhilLib/Logic/ProofSystem.lean#L14)

`inductive` · Modal formulas generated by atoms, falsity, implication and necessity.

```lean
PhilLib.Modal.Formula (Atom : Type) : Type
```

### [`PhilLib.Modal.propositional`](../PhilLib/Logic/ProofSystem.lean#L23)

`def` · Interpret propositional connectives while treating atoms and boxed formulas as inputs.

```lean
PhilLib.Modal.propositional {A : Type} (v : PhilLib.Modal.Formula A → Prop) :
  PhilLib.Modal.Formula A → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Modal.propositional {A : Type} (v : PhilLib.Modal.Formula A → Prop) : PhilLib.Modal.Formula A → Prop
```

</details>

### [`PhilLib.Modal.Tautology`](../PhilLib/Logic/ProofSystem.lean#L29)

`def` · The formula holds for every propositional valuation of its atoms and boxed subformulas.

```lean
PhilLib.Modal.Tautology {A : Type} (p : PhilLib.Modal.Formula A) : Prop
```

### [`PhilLib.Modal.eval`](../PhilLib/Logic/ProofSystem.lean#L32)

`def` · Interpret the syntactic box using the semantic Box operator.

```lean
PhilLib.Modal.eval {A W : Type} (R : PhilLib.Relation W) (v : A → PhilLib.Intension W) :
  PhilLib.Modal.Formula A → PhilLib.Intension W
```

### [`PhilLib.Modal.Provable`](../PhilLib/Logic/ProofSystem.lean#L47)

`inductive` · Additional axioms must hold globally to support necessitation.

```lean
PhilLib.Modal.Provable {A : Type} (extra : PhilLib.Modal.Formula A → Prop) :
  PhilLib.Modal.Formula A → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Modal.Provable {A : Type} (extra : PhilLib.Modal.Formula A → Prop) : PhilLib.Modal.Formula A → Prop
```

</details>

## PhilLib.Logic.Quantified

[Source](../PhilLib/Logic/Quantified.lean) · [Guide](Interactions.md) · [PhilLib.Logic.Quantified](Audit.md#philliblogicquantified) · 9 entries

Objects retain their identities across worlds. Existence restricts local quantifiers, while predicates range over the outer domain. Domain constancy is tested along accessible edges.

[7 theorems in this module](Theorems.md#philliblogicquantified)

### [`PhilLib.Quantified.Domain`](../PhilLib/Logic/Quantified.lean#L20)

`abbrev` · Select the locally quantified individuals from a fixed outer domain at each world.

```lean
PhilLib.Quantified.Domain.{u, v} (W : Type u) (D : Type v) : Type (max u v)
```

### [`PhilLib.Quantified.All`](../PhilLib/Logic/Quantified.lean#L23)

`def` · All individuals in the local domain satisfy the predicate.

```lean
PhilLib.Quantified.All.{u, v} {W : Type u} {D : Type v} (E : PhilLib.Quantified.Domain W D)
  (P : W → D → Prop) : PhilLib.Intension W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Quantified.All.{u, v} {W : Type u} {D : Type v} (E : PhilLib.Quantified.Domain W D) (P : W → D → Prop) :
  PhilLib.Intension W
```

</details>

### [`PhilLib.Quantified.Barcan`](../PhilLib/Logic/Quantified.lean#L27)

`def` · Universal necessity for current individuals entails necessity of local universal truth.

```lean
PhilLib.Quantified.Barcan.{u, v} {W : Type u} {D : Type v} (R : PhilLib.Relation W)
  (E : PhilLib.Quantified.Domain W D) : Prop
```

### [`PhilLib.Quantified.ConverseBarcan`](../PhilLib/Logic/Quantified.lean#L32)

`def` · Necessary local universal truth entails necessity for every current individual.

```lean
PhilLib.Quantified.ConverseBarcan.{u, v} {W : Type u} {D : Type v} (R : PhilLib.Relation W)
  (E : PhilLib.Quantified.Domain W D) : Prop
```

### [`PhilLib.Quantified.Decreasing`](../PhilLib/Logic/Quantified.lean#L37)

`def` · Accessible worlds introduce no additional individuals.

```lean
PhilLib.Quantified.Decreasing.{u, v} {W : Type u} {D : Type v} (R : PhilLib.Relation W)
  (E : PhilLib.Quantified.Domain W D) : Prop
```

### [`PhilLib.Quantified.Increasing`](../PhilLib/Logic/Quantified.lean#L41)

`def` · Each current individual persists at every accessible world.

```lean
PhilLib.Quantified.Increasing.{u, v} {W : Type u} {D : Type v} (R : PhilLib.Relation W)
  (E : PhilLib.Quantified.Domain W D) : Prop
```

### [`PhilLib.Quantified.ConstantAlong`](../PhilLib/Logic/Quantified.lean#L45)

`def` · The local domains agree across each accessibility edge.

```lean
PhilLib.Quantified.ConstantAlong.{u, v} {W : Type u} {D : Type v} (R : PhilLib.Relation W)
  (E : PhilLib.Quantified.Domain W D) : Prop
```

### [`PhilLib.Quantified.step`](../PhilLib/Logic/Quantified.lean#L88)

`def` · One transition between two worlds, with a permanent object shared by every domain.

```lean
PhilLib.Quantified.step : PhilLib.Relation Bool
```

### [`PhilLib.Quantified.Populated`](../PhilLib/Logic/Quantified.lean#L91)

`abbrev` · Two local domains sharing at least the distinguished permanent individual.

```lean
PhilLib.Quantified.Populated : Type
```

## PhilLib.Logic.RankingAgreement

[Source](../PhilLib/Logic/RankingAgreement.lean) · [Guide](DerivationCases.md) · [PhilLib.Logic.RankingAgreement](Audit.md#philliblogicrankingagreement) · 4 entries

Matching ties suffice for two equivalences between ranked conditionals and revision. With two distinct worlds and an injection into natural numbers, strict-conditional agreement conflicts with decisiveness under matching ties. Freeing the two rankings yields independence.

[5 theorems in this module](Theorems.md#philliblogicrankingagreement)

### [`PhilLib.Interactions.Rankings`](../PhilLib/Logic/RankingAgreement.lean#L17)

`abbrev` · First a ranking for similarity, then a ranking for plausibility.

```lean
PhilLib.Interactions.Rankings (W : Type) : Type
```

### [`PhilLib.Interactions.SameTies`](../PhilLib/Logic/RankingAgreement.lean#L20)

`def` · The two orders induce the same equivalence classes of tied worlds.

```lean
PhilLib.Interactions.SameTies {W : Type} (r : PhilLib.Interactions.Rankings W) : Prop
```

### [`PhilLib.Interactions.FlatReading`](../PhilLib/Logic/RankingAgreement.lean#L24)

`def` · The counterfactual agrees with strict implication in every case.

```lean
PhilLib.Interactions.FlatReading {W : Type} (r : PhilLib.Interactions.Rankings W) : Prop
```

### [`PhilLib.Interactions.DecidesAt`](../PhilLib/Logic/RankingAgreement.lean#L27)

`def` · Decisiveness tests the plausibility ranking at one chosen world.

```lean
PhilLib.Interactions.DecidesAt {W : Type} (w : W) (r : PhilLib.Interactions.Rankings W) : Prop
```

## PhilLib.Logic.Relevance

[Source](../PhilLib/Logic/Relevance.lean) · [Guide](LogicCompletion.md) · [PhilLib.Logic.Relevance](Audit.md#philliblogicrelevance) · 9 entries

Simplified Routley–Meyer semantics for B on pointed frames with a diagonal at the designated point and an involutive star.

[10 theorems in this module](Theorems.md#philliblogicrelevance)

### [`PhilLib.Relevance.Frame`](../PhilLib/Logic/Relevance.lean#L17)

`structure` · A pointed simplified Routley–Meyer frame for basic relevant logic B.

```lean
PhilLib.Relevance.Frame (W : Type) : Type
```

### [`PhilLib.Relevance.Formula`](../PhilLib/Logic/Relevance.lean#L25)

`inductive` · The conditional can be nested on either side of another conditional.

```lean
PhilLib.Relevance.Formula (A : Type) : Type
```

### [`PhilLib.Relevance.eval`](../PhilLib/Logic/Relevance.lean#L35)

`def` · Evaluate on arbitrary sites, including non-normal ones.

```lean
PhilLib.Relevance.eval {A W : Type} (f : PhilLib.Relevance.Frame W)
  (v : A → PhilLib.Intension W) : PhilLib.Relevance.Formula A → PhilLib.Intension W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Relevance.eval {A W : Type} (f : PhilLib.Relevance.Frame W) (v : A → PhilLib.Intension W) :
  PhilLib.Relevance.Formula A → PhilLib.Intension W
```

</details>

### [`PhilLib.Relevance.Theorem`](../PhilLib/Logic/Relevance.lean#L43)

`def` · Quantify over all frames and valuations at the chosen normal point.

```lean
PhilLib.Relevance.Theorem {A : Type} (p : PhilLib.Relevance.Formula A) : Prop
```

### [`PhilLib.Relevance.Occurs`](../PhilLib/Logic/Relevance.lean#L83)

`def` · Syntactic occurrence, including negative and embedded positions.

```lean
PhilLib.Relevance.Occurs {A : Type} (a : A) : PhilLib.Relevance.Formula A → Prop
```

### [`PhilLib.Relevance.Shares`](../PhilLib/Logic/Relevance.lean#L89)

`def` · The two sides have at least one atom in common.

```lean
PhilLib.Relevance.Shares {A : Type}
  (pq : PhilLib.Relevance.Formula A × PhilLib.Relevance.Formula A) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Relevance.Shares {A : Type} (pq : Prod (PhilLib.Relevance.Formula A) (PhilLib.Relevance.Formula A)) :
  Prop
```

</details>

### [`PhilLib.Relevance.separating`](../PhilLib/Logic/Relevance.lean#L92)

`def` · At none the link is diagonal. Each other point compares its twin to itself.

```lean
PhilLib.Relevance.separating : PhilLib.Relevance.Frame (Option Bool)
```

### [`PhilLib.Relevance.singleton`](../PhilLib/Logic/Relevance.lean#L151)

`def` · The singleton with fixed star realizes ordinary bivalent truth tables.

```lean
PhilLib.Relevance.singleton : PhilLib.Relevance.Frame Unit
```

### [`PhilLib.Relevance.ClassicalReading`](../PhilLib/Logic/Relevance.lean#L155)

`def` · The classical reading uses the singleton frame throughout a formula.

```lean
PhilLib.Relevance.ClassicalReading {A : Type} (p : PhilLib.Relevance.Formula A) : Prop
```

## PhilLib.Logic.RestrictedFitch

[Source](../PhilLib/Logic/RestrictedFitch.lean) · [Guide](MeaningDepth.md) · [PhilLib.Logic.RestrictedFitch](Audit.md#philliblogicrestrictedfitch) · 6 entries

Compare factual and unrestricted knowability with distinct epistemic and possibility relations.

[9 theorems in this module](Theorems.md#philliblogicrestrictedfitch)

### [`PhilLib.RestrictedFitch.Possible`](../PhilLib/Logic/RestrictedFitch.lean#L17)

`def` · Admissible truths may be known at some accessible point.

```lean
PhilLib.RestrictedFitch.Possible {W : Type} (P : PhilLib.Intension W → Prop)
  (M : PhilLib.Relation W) (K : PhilLib.Epistemology.Operator W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.RestrictedFitch.Possible {W : Type} (P : PhilLib.Intension W → Prop) (M : PhilLib.Relation W)
  (K : PhilLib.Epistemology.Operator W) : Prop
```

</details>

### [`PhilLib.RestrictedFitch.Actual`](../PhilLib/Logic/RestrictedFitch.lean#L21)

`def` · Admissible truths are already known at every point where they hold.

```lean
PhilLib.RestrictedFitch.Actual {W : Type} (P : PhilLib.Intension W → Prop)
  (K : PhilLib.Epistemology.Operator W) : Prop
```

### [`PhilLib.RestrictedFitch.Closed`](../PhilLib/Logic/RestrictedFitch.lean#L25)

`def` · Closure under the Moore construction used by the Fitch argument.

```lean
PhilLib.RestrictedFitch.Closed {W : Type} (P : PhilLib.Intension W → Prop)
  (K : PhilLib.Epistemology.Operator W) : Prop
```

### [`PhilLib.RestrictedFitch.State`](../PhilLib/Logic/RestrictedFitch.lean#L51)

`abbrev` · First coordinate gives the fact, second records whether it was observed.

```lean
PhilLib.RestrictedFitch.State : Type
```

### [`PhilLib.RestrictedFitch.Factual`](../PhilLib/Logic/RestrictedFitch.lean#L54)

`def` · A factual proposition cannot distinguish observation status.

```lean
PhilLib.RestrictedFitch.Factual (p : PhilLib.Intension PhilLib.RestrictedFitch.State) : Prop
```

### [`PhilLib.RestrictedFitch.sees`](../PhilLib/Logic/RestrictedFitch.lean#L69)

`def` · Observed points are singletons. Unobserved points leave the fact open.

```lean
PhilLib.RestrictedFitch.sees (w v : PhilLib.RestrictedFitch.State) : Prop
```

## PhilLib.Logic.SelectionMaps

[Source](../PhilLib/Logic/SelectionMaps.lean) · [Guide](CoreRelations.md) · [PhilLib.Logic.SelectionMaps](Audit.md#philliblogicselectionmaps) · 1 entries

Selection size, global modal consequence and the image of a bounded map.

[9 theorems in this module](Theorems.md#philliblogicselectionmaps)

### [`PhilLib.Counterfactual.Single`](../PhilLib/Logic/SelectionMaps.lean#L18)

`def` · Exactly one selected world at the given input.

```lean
PhilLib.Counterfactual.Single.{u} {W : Type u} (w : W) (p : PhilLib.Intension W)
  (s : PhilLib.Counterfactual.Selection W) : Prop
```

## PhilLib.Logic.SuccessorTests

[Source](../PhilLib/Logic/SuccessorTests.lean) · [Guide](SuccessorTests.md) · [PhilLib.Logic.SuccessorTests](Audit.md#philliblogicsuccessortests) · 5 entries

Compare the expressive resources needed to tell two selected worlds apart with those needed to identify a full set of alternatives from necessity verdicts.

[8 theorems in this module](Theorems.md#philliblogicsuccessortests)

### [`PhilLib.SuccessorTests.necessityReport`](../PhilLib/Logic/SuccessorTests.lean#L19)

`def` · The report lists which admitted propositions hold throughout a given set.

```lean
PhilLib.SuccessorTests.necessityReport.{u, v} {W : Type u} {I : Type v}
  (test : I → PhilLib.Intension W) (A : PhilLib.Intension W) : I → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SuccessorTests.necessityReport.{u, v} {W : Type u} {I : Type v} (test : I → PhilLib.Intension W)
  (A : PhilLib.Intension W) : I → Prop
```

</details>

### [`PhilLib.SuccessorTests.RecoversRows`](../PhilLib/Logic/SuccessorTests.lean#L23)

`def` · The necessity verdicts determine the set of alternatives, possibly empty.

```lean
PhilLib.SuccessorTests.RecoversRows.{u, v} {W : Type u} {I : Type v}
  (test : I → PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SuccessorTests.RecoversRows.{u, v} {W : Type u} {I : Type v} (test : I → PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.SuccessorTests.RecoversCEM`](../PhilLib/Logic/SuccessorTests.lean#L28)

`def` · Restricted conditional excluded middle suffices for the full principle on
every selector, evaluation world and antecedent.

```lean
PhilLib.SuccessorTests.RecoversCEM.{u, v} {W : Type u} {I : Type v}
  (test : I → PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SuccessorTests.RecoversCEM.{u, v} {W : Type u} {I : Type v} (test : I → PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.SuccessorTests.OmitsEach`](../PhilLib/Logic/SuccessorTests.lean#L33)

`def` · Each point is the sole counterexample to some test. Use the empty
theory so that every world is available as a model.

```lean
PhilLib.SuccessorTests.OmitsEach.{u, v} {W : Type u} {I : Type v}
  (test : I → PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SuccessorTests.OmitsEach.{u, v} {W : Type u} {I : Type v} (test : I → PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.SuccessorTests.BooleanTests`](../PhilLib/Logic/SuccessorTests.lean#L123)

`structure` · A family with a false test and with complements and binary disjunctions
represented at the level of extensions. Indices need not be unique.

```lean
PhilLib.SuccessorTests.BooleanTests.{u, v} {W : Type u} {I : Type v}
  (test : I → PhilLib.Intension W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SuccessorTests.BooleanTests.{u, v} {W : Type u} {I : Type v} (test : I → PhilLib.Intension W) : Prop
```

</details>

## PhilLib.Logic.SupportSemantics

[Source](../PhilLib/Logic/SupportSemantics.lean) · [Guide](Alignment.md) · [PhilLib.Logic.SupportSemantics](Audit.md#philliblogicsupportsemantics) · 3 entries

A uniform satisfaction interface for four support semantics on sequents and the two directions connecting negation to lack of support.

[4 theorems in this module](Theorems.md#philliblogicsupportsemantics)

### [`PhilLib.ManyValued.Assignment`](../PhilLib/Logic/SupportSemantics.lean#L15)

`abbrev` · Admissible valuations over the selected atoms.

```lean
PhilLib.ManyValued.Assignment (L : PhilLib.ManyValued.Logic) (A : Type) : Type
```

### [`PhilLib.ManyValued.supports`](../PhilLib/Logic/SupportSemantics.lean#L18)

`def` · Satisfaction designates positive support only.

```lean
PhilLib.ManyValued.supports {A : Type} (L : PhilLib.ManyValued.Logic) :
  PhilLib.Semantics.Satisfaction (PhilLib.ManyValued.Formula A)
    (PhilLib.ManyValued.Assignment L A)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ManyValued.supports {A : Type} (L : PhilLib.ManyValued.Logic) :
  PhilLib.Semantics.Satisfaction (PhilLib.ManyValued.Formula A) (PhilLib.ManyValued.Assignment L A)
```

</details>

### [`PhilLib.ManyValued.Sequent.context`](../PhilLib/Logic/SupportSemantics.lean#L22)

`def` · List order and multiplicity are irrelevant for this premise semantics.

```lean
PhilLib.ManyValued.Sequent.context {A : Type} (s : PhilLib.ManyValued.Sequent A) :
  PhilLib.Semantics.Theory (PhilLib.ManyValued.Formula A)
```

## PhilLib.Logic.TemporalApplications

[Source](../PhilLib/Logic/TemporalApplications.lean) · [Guide](LogicCompletion.md) · [PhilLib.Logic.TemporalApplications](Audit.md#philliblogictemporalapplications) · 5 entries

Two applications use separate temporal carriers for inventories at dates and truth revisions at finite stages.

[9 theorems in this module](Theorems.md#philliblogictemporalapplications)

### [`PhilLib.Tense.Ever`](../PhilLib/Logic/TemporalApplications.lean#L20)

`def` · The past, present or future relative to a particular date.

```lean
PhilLib.Tense.Ever {T : Type} (r : PhilLib.Relation T) (p : PhilLib.Intension T) (t : T) : Prop
```

### [`PhilLib.Tense.WithinTense`](../PhilLib/Logic/TemporalApplications.lean#L24)

`def` · A temporal quantifier counting exactly the individuals found by the three tenses.

```lean
PhilLib.Tense.WithinTense {T D : Type} (r : PhilLib.Relation T)
  (m : PhilLib.Inventory.Model T D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tense.WithinTense {T D : Type} (r : PhilLib.Relation T) (m : PhilLib.Inventory.Model T D) : Prop
```

</details>

### [`PhilLib.Tense.Exchange`](../PhilLib/Logic/TemporalApplications.lean#L48)

`def` · Test the transfer of each quantified tense to a witness counted now.

```lean
PhilLib.Tense.Exchange {T D : Type} (r : PhilLib.Relation T) (m : PhilLib.Inventory.Model T D) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tense.Exchange {T D : Type} (r : PhilLib.Relation T) (m : PhilLib.Inventory.Model T D) : Prop
```

</details>

### [`PhilLib.Tense.isolated`](../PhilLib/Logic/TemporalApplications.lean#L53)

`def` · One individual is located only at u. Exactly dates comparable with u count it.

```lean
PhilLib.Tense.isolated {T : Type} (r : PhilLib.Relation T) (u : T) :
  PhilLib.Inventory.Model T Unit
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tense.isolated {T : Type} (r : PhilLib.Relation T) (u : T) : PhilLib.Inventory.Model T Unit
```

</details>

### [`PhilLib.LTL.stream`](../PhilLib/Logic/TemporalApplications.lean#L121)

`def` · Observe one sentence in a classical revision run.

```lean
PhilLib.LTL.stream {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N) (h : N → Prop)
  (i : N) : PhilLib.Intension Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.LTL.stream {A N : Type} (s : PhilLib.Language.FixedPointTruth.Scheme A N) (h : N → Prop) (i : N) :
  PhilLib.Intension Nat
```

</details>

## PhilLib.Logic.Tense

[Source](../PhilLib/Logic/Tense.lean) · [Guide](LogicCompletion.md) · [PhilLib.Logic.Tense](Audit.md#philliblogictense) · 16 entries

Prior tense operators and a Hilbert calculus for Kt share one relation. Additional frame principles are isolated from the base calculus.

[10 theorems in this module](Theorems.md#philliblogictense)

### [`PhilLib.Tense.reverse`](../PhilLib/Logic/Tense.lean#L20)

`def` · Reverse the temporal direction.

```lean
PhilLib.Tense.reverse {T : Type} (r : PhilLib.Relation T) : PhilLib.Relation T
```

### [`PhilLib.Tense.F`](../PhilLib/Logic/Tense.lean#L23)

`abbrev` · Some later instant.

```lean
PhilLib.Tense.F {T : Type} (r : PhilLib.Relation T) (p : PhilLib.Intension T) :
  PhilLib.Intension T
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tense.F {T : Type} (r : PhilLib.Relation T) (p : PhilLib.Intension T) : PhilLib.Intension T
```

</details>

### [`PhilLib.Tense.G`](../PhilLib/Logic/Tense.lean#L26)

`abbrev` · All later instants.

```lean
PhilLib.Tense.G {T : Type} (r : PhilLib.Relation T) (p : PhilLib.Intension T) :
  PhilLib.Intension T
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tense.G {T : Type} (r : PhilLib.Relation T) (p : PhilLib.Intension T) : PhilLib.Intension T
```

</details>

### [`PhilLib.Tense.P`](../PhilLib/Logic/Tense.lean#L29)

`abbrev` · Some earlier instant.

```lean
PhilLib.Tense.P {T : Type} (r : PhilLib.Relation T) (p : PhilLib.Intension T) :
  PhilLib.Intension T
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tense.P {T : Type} (r : PhilLib.Relation T) (p : PhilLib.Intension T) : PhilLib.Intension T
```

</details>

### [`PhilLib.Tense.H`](../PhilLib/Logic/Tense.lean#L32)

`abbrev` · All earlier instants.

```lean
PhilLib.Tense.H {T : Type} (r : PhilLib.Relation T) (p : PhilLib.Intension T) :
  PhilLib.Intension T
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tense.H {T : Type} (r : PhilLib.Relation T) (p : PhilLib.Intension T) : PhilLib.Intension T
```

</details>

### [`PhilLib.Tense.Direction`](../PhilLib/Logic/Tense.lean#L52)

`inductive` · A past or future universal modality.

```lean
PhilLib.Tense.Direction : Type
```

### [`PhilLib.Tense.Formula`](../PhilLib/Logic/Tense.lean#L56)

`inductive` · A two-modal propositional language.

```lean
PhilLib.Tense.Formula (A : Type) : Type
```

### [`PhilLib.Tense.access`](../PhilLib/Logic/Tense.lean#L63)

`def` · Use the same ordering for both directions.

```lean
PhilLib.Tense.access {T : Type} (r : PhilLib.Relation T) :
  PhilLib.Tense.Direction → PhilLib.Relation T
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tense.access {T : Type} (r : PhilLib.Relation T) : PhilLib.Tense.Direction → PhilLib.Relation T
```

</details>

### [`PhilLib.Tense.sometime`](../PhilLib/Logic/Tense.lean#L68)

`def` · The dual existential modality gives P or F, according to the direction.

```lean
PhilLib.Tense.sometime {A : Type} (d : PhilLib.Tense.Direction) (p : PhilLib.Tense.Formula A) :
  PhilLib.Tense.Formula A
```

### [`PhilLib.Tense.eval`](../PhilLib/Logic/Tense.lean#L72)

`def` · Interpret nested changes of direction at their successive instants.

```lean
PhilLib.Tense.eval {T A : Type} (r : PhilLib.Relation T) (v : A → PhilLib.Intension T) :
  PhilLib.Tense.Formula A → PhilLib.Intension T
```

### [`PhilLib.Tense.propositional`](../PhilLib/Logic/Tense.lean#L84)

`def` · Truth under an assignment to the Boolean skeleton.

```lean
PhilLib.Tense.propositional {A : Type} (v : PhilLib.Tense.Formula A → Prop) :
  PhilLib.Tense.Formula A → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Tense.propositional {A : Type} (v : PhilLib.Tense.Formula A → Prop) : PhilLib.Tense.Formula A → Prop
```

</details>

### [`PhilLib.Tense.Derives`](../PhilLib/Logic/Tense.lean#L90)

`inductive` · Kt with the two interaction schemata and necessitation in either direction.

```lean
PhilLib.Tense.Derives {A : Type} : PhilLib.Tense.Formula A → Prop
```

### [`PhilLib.Tense.Dense`](../PhilLib/Logic/Tense.lean#L127)

`def` · Every pair of related instants has an intermediate instant.

```lean
PhilLib.Tense.Dense {T : Type} (r : PhilLib.Relation T) : Prop
```

### [`PhilLib.Tense.ForwardLinear`](../PhilLib/Logic/Tense.lean#L150)

`def` · Successors of one instant are comparable, allowing equality.

```lean
PhilLib.Tense.ForwardLinear {T : Type} (r : PhilLib.Relation T) : Prop
```

### [`PhilLib.Tense.LinF`](../PhilLib/Logic/Tense.lean#L155)

`def` · A point is comparable with any point sharing a predecessor with it.
This is the frame test expressed by PFp → (Pp ∨ p ∨ Fp).

```lean
PhilLib.Tense.LinF {T : Type} (r : PhilLib.Relation T) : Prop
```

### [`PhilLib.Tense.StrictFlow`](../PhilLib/Logic/Tense.lean#L181)

`def` · Strict, transitive flows used to test the independence of the two linearities.

```lean
PhilLib.Tense.StrictFlow {T : Type} (r : PhilLib.Relation T) : Prop
```

## PhilLib.Logic.Time

[Source](../PhilLib/Logic/Time.lean) · [Guide](Time.md) · [PhilLib.Logic.Time](Audit.md#philliblogictime) · 17 entries

A future cone at one moment represents histories by indexed maximal chains covering its nodes. Modal comparisons quantify over these histories and arbitrary node events.

[25 theorems in this module](Theorems.md#philliblogictime)

### [`PhilLib.Time.Comparable`](../PhilLib/Logic/Time.lean#L20)

`def` · Two nodes can lie along one line of time.

```lean
PhilLib.Time.Comparable {T : Type} (r : PhilLib.Relation T) (x y : T) : Prop
```

### [`PhilLib.Time.During`](../PhilLib/Logic/Time.lean#L33)

`def` · Some date in the window of context i satisfies the event predicate.
When contexts are dates this has the shape of a relational diamond.

```lean
PhilLib.Time.During {T I : Type} (window : I → T → Prop) (p : PhilLib.Intension T) (i : I) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Time.During {T I : Type} (window : I → T → Prop) (p : PhilLib.Intension T) (i : I) : Prop
```

</details>

### [`PhilLib.Time.followedBy`](../PhilLib/Logic/Time.lean#L37)

`def` · A second window may depend on the date reached in the first one.

```lean
PhilLib.Time.followedBy {T I U : Type} (r : I → T → Prop) (s : T → U → Prop) (i : I) (u : U) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Time.followedBy {T I U : Type} (r : I → T → Prop) (s : T → U → Prop) (i : I) (u : U) : Prop
```

</details>

### [`PhilLib.Time.occurrences`](../PhilLib/Logic/Time.lean#L42)

`def` · Keep both the date and the label of each occurrence. Multiple labels per
date and multiple dates per label are allowed.

```lean
PhilLib.Time.occurrences {T I E : Type} (window : I → T → Prop) (atDate : T → E → Prop) (i : I)
  (z : T × E) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Time.occurrences {T I E : Type} (window : I → T → Prop) (atDate : T → E → Prop) (i : I) (z : Prod T E) :
  Prop
```

</details>

### [`PhilLib.Time.Cone`](../PhilLib/Logic/Time.lean#L144)

`structure` · A rooted future cone with a covering family of maximal chains.
The present itself is omitted. Histories may share a label-independent extension.

```lean
PhilLib.Time.Cone (T H : Type) : Type
```

### [`PhilLib.Time.Along`](../PhilLib/Logic/Time.lean#L158)

`def` · Ockhamist eventuality for an event along the supplied history.

```lean
PhilLib.Time.Along {T H : Type} (c : PhilLib.Time.Cone T H) (p : PhilLib.Intension T) (h : H) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Time.Along {T H : Type} (c : PhilLib.Time.Cone T H) (p : PhilLib.Intension T) (h : H) : Prop
```

</details>

### [`PhilLib.Time.Possible`](../PhilLib/Logic/Time.lean#L161)

`def` · Some admissible history contains an occurrence.

```lean
PhilLib.Time.Possible {T H : Type} (c : PhilLib.Time.Cone T H) (p : PhilLib.Intension T) : Prop
```

### [`PhilLib.Time.Inevitable`](../PhilLib/Logic/Time.lean#L164)

`def` · Every history contains an occurrence, as in the Peircean future operator for events.

```lean
PhilLib.Time.Inevitable {T H : Type} (c : PhilLib.Time.Cone T H) (p : PhilLib.Intension T) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Time.Inevitable {T H : Type} (c : PhilLib.Time.Cone T H) (p : PhilLib.Intension T) : Prop
```

</details>

### [`PhilLib.Time.Shared`](../PhilLib/Logic/Time.lean#L167)

`def` · One and the same future node witnesses the event on every history.

```lean
PhilLib.Time.Shared {T H : Type} (c : PhilLib.Time.Cone T H) (p : PhilLib.Intension T) : Prop
```

### [`PhilLib.Time.Settled`](../PhilLib/Logic/Time.lean#L170)

`def` · Historical necessity of Fp or historical necessity of its negation.

```lean
PhilLib.Time.Settled {T H : Type} (c : PhilLib.Time.Cone T H) (p : PhilLib.Intension T) : Prop
```

### [`PhilLib.Time.Linear`](../PhilLib/Logic/Time.lean#L173)

`def` · Every two future nodes are comparable in the temporal order.

```lean
PhilLib.Time.Linear {T H : Type} (c : PhilLib.Time.Cone T H) : Prop
```

### [`PhilLib.Time.Determinate`](../PhilLib/Logic/Time.lean#L175)

`def` · Every event has the same eventuality verdict across histories.

```lean
PhilLib.Time.Determinate {T H : Type} (c : PhilLib.Time.Cone T H) : Prop
```

### [`PhilLib.Time.ExcludedMiddle`](../PhilLib/Logic/Time.lean#L177)

`def` · Along each given history, an event either eventually occurs or does not.

```lean
PhilLib.Time.ExcludedMiddle {T H : Type} (c : PhilLib.Time.Cone T H) : Prop
```

### [`PhilLib.Time.FutureExcludedMiddle`](../PhilLib/Logic/Time.lean#L180)

`def` · The Peircean schema Fp or F(¬p). Both occurrences of F quantify over histories.

```lean
PhilLib.Time.FutureExcludedMiddle {T H : Type} (c : PhilLib.Time.Cone T H) : Prop
```

### [`PhilLib.Time.Examples.fork`](../PhilLib/Logic/Time.lean#L300)

`def` · Two mutually incomparable future leaves, one per history.

```lean
PhilLib.Time.Examples.fork : PhilLib.Time.Cone Bool Bool
```

### [`PhilLib.Time.Examples.line`](../PhilLib/Logic/Time.lean#L314)

`def` · Both labels designate the same maximal chain, with false preceding true.

```lean
PhilLib.Time.Examples.line : PhilLib.Time.Cone Bool Bool
```

### [`PhilLib.Time.Examples.delayed`](../PhilLib/Logic/Time.lean#L328)

`def` · Both histories visit the same next node before diverging.

```lean
PhilLib.Time.Examples.delayed : PhilLib.Time.Cone (Option Bool) Bool
```

## PhilLib.Metaethics.Embedding

[Source](../PhilLib/Metaethics/Embedding.lean) · [Guide](Agency.md) · [PhilLib.Metaethics.Embedding](Audit.md#phillibmetaethicsembedding) · 10 entries

Mixed factual and normative syntax with complete world-standard pairs and nonempty sets representing partial commitments.

[11 theorems in this module](Theorems.md#phillibmetaethicsembedding)

### [`PhilLib.NormEmbedding.Point`](../PhilLib/Metaethics/Embedding.lean#L13)

`abbrev` · One complete factual assignment paired with one complete standard.

```lean
PhilLib.NormEmbedding.Point (F N : Type) : Type
```

### [`PhilLib.NormEmbedding.Sentence`](../PhilLib/Metaethics/Embedding.lean#L16)

`abbrev` · An expression can contain both factual and normative letters.

```lean
PhilLib.NormEmbedding.Sentence (F N : Type) : Type
```

### [`PhilLib.NormEmbedding.combine`](../PhilLib/Metaethics/Embedding.lean#L19)

`def` · A factual atom constrains the world and a normative one the standard.

```lean
PhilLib.NormEmbedding.combine {F N : Type} (w : PhilLib.NormEmbedding.Point F N) : F ⊕ N → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.NormEmbedding.combine {F N : Type} (w : PhilLib.NormEmbedding.Point F N) : Sum F N → Prop
```

</details>

### [`PhilLib.NormEmbedding.admits`](../PhilLib/Metaethics/Embedding.lean#L22)

`def` · Each complete point either survives the sentence or is ruled out.

```lean
PhilLib.NormEmbedding.admits {F N : Type} (p : PhilLib.NormEmbedding.Sentence F N)
  (w : PhilLib.NormEmbedding.Point F N) : Prop
```

### [`PhilLib.NormEmbedding.Accept`](../PhilLib/Metaethics/Embedding.lean#L25)

`def` · Committing to p rules out every point not admitted by p.

```lean
PhilLib.NormEmbedding.Accept {F N : Type} (live : PhilLib.NormEmbedding.Point F N → Prop)
  (p : PhilLib.NormEmbedding.Sentence F N) : Prop
```

### [`PhilLib.NormEmbedding.AtPoints`](../PhilLib/Metaethics/Embedding.lean#L29)

`def` · Preservation at all complete points.

```lean
PhilLib.NormEmbedding.AtPoints {F N : Type} (s : PhilLib.ManyValued.Sequent (F ⊕ N)) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.NormEmbedding.AtPoints {F N : Type} (s : PhilLib.ManyValued.Sequent (Sum F N)) : Prop
```

</details>

### [`PhilLib.NormEmbedding.AtStates`](../PhilLib/Metaethics/Embedding.lean#L33)

`def` · Preservation at all nonempty states of partial commitment.

```lean
PhilLib.NormEmbedding.AtStates {F N : Type} (s : PhilLib.ManyValued.Sequent (F ⊕ N)) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.NormEmbedding.AtStates {F N : Type} (s : PhilLib.ManyValued.Sequent (Sum F N)) : Prop
```

</details>

### [`PhilLib.NormEmbedding.conditional`](../PhilLib/Metaethics/Embedding.lean#L82)

`def` · The embedded expression keeps the same content as it has alone.

```lean
PhilLib.NormEmbedding.conditional {F N : Type} (p q : PhilLib.NormEmbedding.Sentence F N) :
  PhilLib.NormEmbedding.Sentence F N
```

### [`PhilLib.NormEmbedding.update`](../PhilLib/Metaethics/Embedding.lean#L117)

`def` · Updating a state by a claim removes the points it rules out.

```lean
PhilLib.NormEmbedding.update {F N : Type} (live : PhilLib.NormEmbedding.Point F N → Prop)
  (p : PhilLib.NormEmbedding.Sentence F N) (w : PhilLib.NormEmbedding.Point F N) : Prop
```

### [`PhilLib.NormEmbedding.factual`](../PhilLib/Metaethics/Embedding.lean#L121)

`def` · The worlds still open after forgetting standards.

```lean
PhilLib.NormEmbedding.factual {F N : Type} (live : PhilLib.NormEmbedding.Point F N → Prop)
  (f : F → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.NormEmbedding.factual {F N : Type} (live : PhilLib.NormEmbedding.Point F N → Prop) (f : F → Prop) : Prop
```

</details>

## PhilLib.Metaethics.Partial

[Source](../PhilLib/Metaethics/Partial.lean) · [Guide](PracticeReview.md) · [PhilLib.Metaethics.Partial](Audit.md#phillibmetaethicspartial) · 6 entries

Positive predications with missing verdicts.

[5 theorems in this module](Theorems.md#phillibmetaethicspartial)

### [`PhilLib.MoralClaims.Speech`](../PhilLib/Metaethics/Partial.lean#L16)

`structure` · The existence of a verdict requires truth-apt content. An item can
be truth-apt even though its presupposition fails at a given stance.

```lean
PhilLib.MoralClaims.Speech (S A : Type) : Type
```

### [`PhilLib.MoralClaims.Propositional`](../PhilLib/Metaethics/Partial.lean#L22)

`def` · A belief-expressive practice with truth-apt content, allowing gaps.

```lean
PhilLib.MoralClaims.Propositional {S A : Type} (m : PhilLib.MoralClaims.Speech S A) : Prop
```

### [`PhilLib.MoralClaims.Gap`](../PhilLib/Metaethics/Partial.lean#L25)

`def` · A missing truth value at the actual stance.

```lean
PhilLib.MoralClaims.Gap {S A : Type} (m : PhilLib.MoralClaims.Speech S A) : Prop
```

### [`PhilLib.MoralClaims.ActualTotal`](../PhilLib/Metaethics/Partial.lean#L28)

`def` · Every predication at the actual stance has a verdict.

```lean
PhilLib.MoralClaims.ActualTotal {S A : Type} (m : PhilLib.MoralClaims.Speech S A) : Prop
```

### [`PhilLib.MoralClaims.ActualError`](../PhilLib/Metaethics/Partial.lean#L31)

`def` · Systematic actual falsity need not require totality elsewhere.

```lean
PhilLib.MoralClaims.ActualError {S A : Type} (m : PhilLib.MoralClaims.Speech S A) : Prop
```

### [`PhilLib.MoralClaims.assertion`](../PhilLib/Metaethics/Partial.lean#L84)

`def` · A propositional practice with a single verdict varying by stance.

```lean
PhilLib.MoralClaims.assertion (v : Bool → Option Bool) : PhilLib.MoralClaims.Speech Bool Unit
```

## PhilLib.Metaethics.Realism

[Source](../PhilLib/Metaethics/Realism.lean) · [Guide](Agency.md) · [PhilLib.Metaethics.Realism](Audit.md#phillibmetaethicsrealism) · 12 entries

Bivalent reports about positive moral predications at a fixed factual background, with possible variation in standards and practical force.

[12 theorems in this module](Theorems.md#phillibmetaethicsrealism)

### [`PhilLib.MoralClaims.Practice`](../PhilLib/Metaethics/Realism.lean#L14)

`structure` · At a fixed factual background vary standards S. A positive claim of
type A can have a Boolean factual verdict or no such verdict. Two separate
speech-act components allow mixed expressions of belief and attitude.

```lean
PhilLib.MoralClaims.Practice (S A : Type) : Type
```

### [`PhilLib.MoralClaims.Cognitive`](../PhilLib/Metaethics/Realism.lean#L21)

`def` · A bivalent version of cognitivism with a belief-expressive component.

```lean
PhilLib.MoralClaims.Cognitive {S A : Type} (m : PhilLib.MoralClaims.Practice S A) : Prop
```

### [`PhilLib.MoralClaims.Expressive`](../PhilLib/Metaethics/Realism.lean#L25)

`def` · Every positive predication expresses a practical attitude.

```lean
PhilLib.MoralClaims.Expressive {S A : Type} (m : PhilLib.MoralClaims.Practice S A) : Prop
```

### [`PhilLib.MoralClaims.Pure`](../PhilLib/Metaethics/Realism.lean#L28)

`def` · A traditional pure noncognitivist interpretation.

```lean
PhilLib.MoralClaims.Pure {S A : Type} (m : PhilLib.MoralClaims.Practice S A) : Prop
```

### [`PhilLib.MoralClaims.Success`](../PhilLib/Metaethics/Realism.lean#L32)

`def` · At least one positive predication succeeds at the actual stance.

```lean
PhilLib.MoralClaims.Success {S A : Type} (m : PhilLib.MoralClaims.Practice S A) : Prop
```

### [`PhilLib.MoralClaims.Minimal`](../PhilLib/Metaethics/Realism.lean#L35)

`def` · Cognitivism with success on the specified positive fragment.

```lean
PhilLib.MoralClaims.Minimal {S A : Type} (m : PhilLib.MoralClaims.Practice S A) : Prop
```

### [`PhilLib.MoralClaims.Invariant`](../PhilLib/Metaethics/Realism.lean#L38)

`def` · A variation in standards cannot affect the factual assessments.

```lean
PhilLib.MoralClaims.Invariant {S A : Type} (m : PhilLib.MoralClaims.Practice S A) : Prop
```

### [`PhilLib.MoralClaims.Robust`](../PhilLib/Metaethics/Realism.lean#L41)

`def` · Add stance invariance to the minimal interpretation.

```lean
PhilLib.MoralClaims.Robust {S A : Type} (m : PhilLib.MoralClaims.Practice S A) : Prop
```

### [`PhilLib.MoralClaims.Error`](../PhilLib/Metaethics/Realism.lean#L44)

`def` · Error assigns false to every positive predication at actuality.

```lean
PhilLib.MoralClaims.Error {S A : Type} (m : PhilLib.MoralClaims.Practice S A) : Prop
```

### [`PhilLib.MoralClaims.report`](../PhilLib/Metaethics/Realism.lean#L82)

`def` · A stock of one claim with two possible stances and optional practical force.

```lean
PhilLib.MoralClaims.report (f : Bool → Bool) (practical : Prop) :
  PhilLib.MoralClaims.Practice Bool Unit
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.MoralClaims.report (f : Bool → Bool) (practical : Prop) : PhilLib.MoralClaims.Practice Bool Unit
```

</details>

### [`PhilLib.MoralClaims.constant`](../PhilLib/Metaethics/Realism.lean#L90)

`def` · A fully factual, successful report independent of standards.

```lean
PhilLib.MoralClaims.constant : PhilLib.MoralClaims.Practice Bool Unit
```

### [`PhilLib.MoralClaims.stance`](../PhilLib/Metaethics/Realism.lean#L93)

`def` · An attitude without a factual verdict or expressed belief.

```lean
PhilLib.MoralClaims.stance : PhilLib.MoralClaims.Practice Bool Unit
```

## PhilLib.Metaphysics.Actualism

[Source](../PhilLib/Metaphysics/Actualism.lean) · [Guide](MetaphysicsCompletion.md) · [PhilLib.Metaphysics.Actualism](Audit.md#phillibmetaphysicsactualism) · 10 entries

Local occurrence and the range of quantification are distinguished. All local occupants count and all counted objects occur at some index.

[9 theorems in this module](Theorems.md#phillibmetaphysicsactualism)

### [`PhilLib.Inventory.Model`](../PhilLib/Metaphysics/Actualism.lean#L20)

`structure` · Occurrence and quantification on a common stock of labels. Every local
occupant counts and each counted object occurs somewhere.

```lean
PhilLib.Inventory.Model (W D : Type) : Type
```

### [`PhilLib.Inventory.localOnly`](../PhilLib/Metaphysics/Actualism.lean#L27)

`def` · Admit exactly the local occupants.

```lean
PhilLib.Inventory.localOnly {W D : Type} (e : PhilLib.Quantified.Domain W D) :
  PhilLib.Inventory.Model W D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Inventory.localOnly {W D : Type} (e : PhilLib.Quantified.Domain W D) : PhilLib.Inventory.Model W D
```

</details>

### [`PhilLib.Inventory.total`](../PhilLib/Metaphysics/Actualism.lean#L31)

`def` · Admit all labels that occur at some index.

```lean
PhilLib.Inventory.total {W D : Type} (e : PhilLib.Quantified.Domain W D) :
  PhilLib.Inventory.Model W D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Inventory.total {W D : Type} (e : PhilLib.Quantified.Domain W D) : PhilLib.Inventory.Model W D
```

</details>

### [`PhilLib.Inventory.ActualistAt`](../PhilLib/Metaphysics/Actualism.lean#L35)

`def` · An actualist restriction on the quantifier at the chosen index.

```lean
PhilLib.Inventory.ActualistAt {W D : Type} (a : W) (m : PhilLib.Inventory.Model W D) : Prop
```

### [`PhilLib.Inventory.PossibilistAt`](../PhilLib/Metaphysics/Actualism.lean#L38)

`def` · The quantifier at this index reaches at least one nonlocal individual.

```lean
PhilLib.Inventory.PossibilistAt {W D : Type} (a : W) (m : PhilLib.Inventory.Model W D) : Prop
```

### [`PhilLib.Inventory.BroadAt`](../PhilLib/Metaphysics/Actualism.lean#L41)

`def` · A comprehensive possibilist range includes every possible individual.

```lean
PhilLib.Inventory.BroadAt {W D : Type} (a : W) (m : PhilLib.Inventory.Model W D) : Prop
```

### [`PhilLib.Inventory.Local`](../PhilLib/Metaphysics/Actualism.lean#L45)

`def` · The local restriction holds at all indices.

```lean
PhilLib.Inventory.Local {W D : Type} (m : PhilLib.Inventory.Model W D) : Prop
```

### [`PhilLib.Inventory.Global`](../PhilLib/Metaphysics/Actualism.lean#L48)

`def` · Every index quantifies over all occurrences together.

```lean
PhilLib.Inventory.Global {W D : Type} (m : PhilLib.Inventory.Model W D) : Prop
```

### [`PhilLib.Inventory.Novel`](../PhilLib/Metaphysics/Actualism.lean#L51)

`def` · Some object occurs somewhere but is missing at a chosen index.

```lean
PhilLib.Inventory.Novel {W D : Type} (a : W) (m : PhilLib.Inventory.Model W D) : Prop
```

### [`PhilLib.Inventory.Variation`](../PhilLib/Metaphysics/Actualism.lean#L55)

`def` · Some object is absent at one index but present at another.

```lean
PhilLib.Inventory.Variation {W D : Type} (m : PhilLib.Inventory.Model W D) : Prop
```

## PhilLib.Metaphysics.Atomism

[Source](../PhilLib/Metaphysics/Atomism.lean) · [Guide](Bridges.md) · [PhilLib.Metaphysics.Atomism](Audit.md#phillibmetaphysicsatomism) · 9 entries

Parthood is a partial order. Atoms have no proper parts. A model of nonempty regions of natural numbers distinguishes the existence of atomic parts from well-founded descent.

[15 theorems in this module](Theorems.md#phillibmetaphysicsatomism)

### [`PhilLib.Mereology.Proper`](../PhilLib/Metaphysics/Atomism.lean#L21)

`def` · The first object is a distinct part of the second.

```lean
PhilLib.Mereology.Proper {A : Type} (P : PhilLib.Relation A) (x y : A) : Prop
```

### [`PhilLib.Mereology.Atom`](../PhilLib/Metaphysics/Atomism.lean#L23)

`def` · Every part of the object equals the object itself.

```lean
PhilLib.Mereology.Atom {A : Type} (P : PhilLib.Relation A) (x : A) : Prop
```

### [`PhilLib.Mereology.Atomic`](../PhilLib/Metaphysics/Atomism.lean#L25)

`def` · Each object has at least one atomic part.

```lean
PhilLib.Mereology.Atomic {A : Type} (P : PhilLib.Relation A) : Prop
```

### [`PhilLib.Mereology.Gunk`](../PhilLib/Metaphysics/Atomism.lean#L27)

`def` · Every part of the designated object has a proper part.

```lean
PhilLib.Mereology.Gunk {A : Type} (P : PhilLib.Relation A) (x : A) : Prop
```

### [`PhilLib.Mereology.Atomless`](../PhilLib/Metaphysics/Atomism.lean#L29)

`def` · Every object has a proper part.

```lean
PhilLib.Mereology.Atomless {A : Type} (P : PhilLib.Relation A) : Prop
```

### [`PhilLib.Mereology.Regions.Region`](../PhilLib/Metaphysics/Atomism.lean#L104)

`abbrev` · Nonempty regions avoid introducing an empty common part.

```lean
PhilLib.Mereology.Regions.Region : Type
```

### [`PhilLib.Mereology.Regions.part`](../PhilLib/Metaphysics/Atomism.lean#L107)

`def` · Parthood by inclusion of inhabited regions of natural numbers.

```lean
PhilLib.Mereology.Regions.part (x y : PhilLib.Mereology.Regions.Region) : Prop
```

### [`PhilLib.Mereology.Regions.point`](../PhilLib/Metaphysics/Atomism.lean#L109)

`def` · The region containing exactly one natural number.

```lean
PhilLib.Mereology.Regions.point (n : Nat) : PhilLib.Mereology.Regions.Region
```

### [`PhilLib.Mereology.Regions.tail`](../PhilLib/Metaphysics/Atomism.lean#L111)

`def` · The region consisting of all numbers at or above the cutoff.

```lean
PhilLib.Mereology.Regions.tail (n : Nat) : PhilLib.Mereology.Regions.Region
```

## PhilLib.Metaphysics.BinaryParts

[Source](../PhilLib/Metaphysics/BinaryParts.lean) · [Guide](OntologyDepth.md) · [PhilLib.Metaphysics.BinaryParts](Audit.md#phillibmetaphysicsbinaryparts) · 3 entries

A binary tree of regions with strong supplementation, atomlessness and the fusion of each sibling pair.

[8 theorems in this module](Theorems.md#phillibmetaphysicsbinaryparts)

### [`PhilLib.Mereology.BinaryParts.Address`](../PhilLib/Metaphysics/BinaryParts.lean#L15)

`abbrev` · Addresses of regions, including the empty address for the whole.

```lean
PhilLib.Mereology.BinaryParts.Address : Type
```

### [`PhilLib.Mereology.BinaryParts.part`](../PhilLib/Metaphysics/BinaryParts.lean#L18)

`def` · Longer addresses denote finer regions.

```lean
PhilLib.Mereology.BinaryParts.part (x y : PhilLib.Mereology.BinaryParts.Address) : Prop
```

### [`PhilLib.Mereology.BinaryParts.Supplemented`](../PhilLib/Metaphysics/BinaryParts.lean#L77)

`abbrev` · Order and strong supplementation on one shared nonempty carrier.

```lean
PhilLib.Mereology.BinaryParts.Supplemented : Type
```

## PhilLib.Metaphysics.Causation

[Source](../PhilLib/Metaphysics/Causation.lean) · [Guide](Bridges.md) · [PhilLib.Metaphysics.Causation](Audit.md#phillibmetaphysicscausation) · 14 entries

Two independently settable binary inputs determine a binary outcome. But-for dependence, difference under a contingency and sufficiency concern the positive event. Only the other input varies as a contingency.

[14 theorems in this module](Theorems.md#phillibmetaphysicscausation)

### [`PhilLib.Causation.Situation`](../PhilLib/Metaphysics/Causation.lean#L18)

`structure` · The actual values of X and Z together with the structural response Y = f(X,Z).

```lean
PhilLib.Causation.Situation : Type
```

### [`PhilLib.Causation.asModel`](../PhilLib/Metaphysics/Causation.lean#L24)

`def` · Holding Z as background lets the science library intervene on X.

```lean
PhilLib.Causation.asModel (s : PhilLib.Causation.Situation) :
  PhilLib.Science.Model Bool Bool Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Causation.asModel (s : PhilLib.Causation.Situation) : PhilLib.Science.Model Bool Bool Bool
```

</details>

### [`PhilLib.Causation.Actual`](../PhilLib/Metaphysics/Causation.lean#L28)

`def` · The candidate event and the outcome both occur.

```lean
PhilLib.Causation.Actual (s : PhilLib.Causation.Situation) : Prop
```

### [`PhilLib.Causation.ButFor`](../PhilLib/Metaphysics/Causation.lean#L31)

`def` · Removing X defeats the outcome with the other input fixed at its actual value.

```lean
PhilLib.Causation.ButFor (s : PhilLib.Causation.Situation) : Prop
```

### [`PhilLib.Causation.Contingent`](../PhilLib/Metaphysics/Causation.lean#L34)

`def` · X makes a positive difference in at least one admissible setting of Z.

```lean
PhilLib.Causation.Contingent (s : PhilLib.Causation.Situation) : Prop
```

### [`PhilLib.Causation.Sufficient`](../PhilLib/Metaphysics/Causation.lean#L38)

`def` · The actual positive X guarantees the outcome at every setting of Z.

```lean
PhilLib.Causation.Sufficient (s : PhilLib.Causation.Situation) : Prop
```

### [`PhilLib.Causation.Avoidable`](../PhilLib/Metaphysics/Causation.lean#L41)

`def` · The outcome fails at some joint setting of the inputs.

```lean
PhilLib.Causation.Avoidable (s : PhilLib.Causation.Situation) : Prop
```

### [`PhilLib.Causation.MonotoneX`](../PhilLib/Metaphysics/Causation.lean#L44)

`def` · Turning on X can never turn a positive outcome into a negative one.

```lean
PhilLib.Causation.MonotoneX (s : PhilLib.Causation.Situation) : Prop
```

### [`PhilLib.Causation.swap`](../PhilLib/Metaphysics/Causation.lean#L112)

`def` · Exchange X and Z to test the other contributor using the very same definitions.

```lean
PhilLib.Causation.swap (s : PhilLib.Causation.Situation) : PhilLib.Causation.Situation
```

### [`PhilLib.Causation.Overdetermined`](../PhilLib/Metaphysics/Causation.lean#L116)

`def` · Two active inputs, either sufficient alone, with a negative outcome in their joint absence.

```lean
PhilLib.Causation.Overdetermined (s : PhilLib.Causation.Situation) : Prop
```

### [`PhilLib.Causation.Examples.redundant`](../PhilLib/Metaphysics/Causation.lean#L137)

`def` · Either active input is enough to produce the outcome.

```lean
PhilLib.Causation.Examples.redundant : PhilLib.Causation.Situation
```

### [`PhilLib.Causation.Examples.joint`](../PhilLib/Metaphysics/Causation.lean#L139)

`def` · Both active inputs are needed to produce the outcome.

```lean
PhilLib.Causation.Examples.joint : PhilLib.Causation.Situation
```

### [`PhilLib.Causation.Examples.direct`](../PhilLib/Metaphysics/Causation.lean#L141)

`def` · Only the candidate input controls the outcome.

```lean
PhilLib.Causation.Examples.direct : PhilLib.Causation.Situation
```

### [`PhilLib.Causation.Examples.irrelevant`](../PhilLib/Metaphysics/Causation.lean#L143)

`def` · Only the background input controls the outcome.

```lean
PhilLib.Causation.Examples.irrelevant : PhilLib.Causation.Situation
```

## PhilLib.Metaphysics.CauseMembership

[Source](../PhilLib/Metaphysics/CauseMembership.lean) · [Guide](OntologyReview.md) · [PhilLib.Metaphysics.CauseMembership](Audit.md#phillibmetaphysicscausemembership) · 8 entries

Minimal changes to two independently settable inputs with Boolean outcome and a possibly multivalued second input.

[4 theorems in this module](Theorems.md#phillibmetaphysicscausemembership)

### [`PhilLib.CauseMembership.Case`](../PhilLib/Metaphysics/CauseMembership.lean#L16)

`structure` · The inputs are independently manipulable. The proposed cause is X = true.

```lean
PhilLib.CauseMembership.Case (Z : Type) : Type
```

### [`PhilLib.CauseMembership.Actual`](../PhilLib/Metaphysics/CauseMembership.lean#L22)

`def` · The candidate and the outcome are both actual.

```lean
PhilLib.CauseMembership.Actual {Z : Type} (s : PhilLib.CauseMembership.Case Z) : Prop
```

### [`PhilLib.CauseMembership.Alone`](../PhilLib/Metaphysics/CauseMembership.lean#L25)

`def` · Singleton dependence with all other inputs at their actual values.

```lean
PhilLib.CauseMembership.Alone {Z : Type} (s : PhilLib.CauseMembership.Case Z) : Prop
```

### [`PhilLib.CauseMembership.Joint`](../PhilLib/Metaphysics/CauseMembership.lean#L29)

`def` · A joint change defeats the outcome, and neither input can do so alone.
Minimality quantifies over every possible alternative value of Z.

```lean
PhilLib.CauseMembership.Joint {Z : Type} (s : PhilLib.CauseMembership.Case Z) : Prop
```

### [`PhilLib.CauseMembership.Part`](../PhilLib/Metaphysics/CauseMembership.lean#L34)

`def` · X is a member of a minimal input set whose alteration defeats the outcome.

```lean
PhilLib.CauseMembership.Part {Z : Type} (s : PhilLib.CauseMembership.Case Z) : Prop
```

### [`PhilLib.CauseMembership.Contrast`](../PhilLib/Metaphysics/CauseMembership.lean#L37)

`def` · Some common background exposes a positive difference made by X.

```lean
PhilLib.CauseMembership.Contrast {Z : Type} (s : PhilLib.CauseMembership.Case Z) : Prop
```

### [`PhilLib.CauseMembership.fromSituation`](../PhilLib/Metaphysics/CauseMembership.lean#L66)

`def` · Recover the library's Boolean situation as a special case.

```lean
PhilLib.CauseMembership.fromSituation (s : PhilLib.Causation.Situation) :
  PhilLib.CauseMembership.Case Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.CauseMembership.fromSituation (s : PhilLib.Causation.Situation) : PhilLib.CauseMembership.Case Bool
```

</details>

### [`PhilLib.CauseMembership.three`](../PhilLib/Metaphysics/CauseMembership.lean#L92)

`def` · A background with three choices. At 0, either value of X succeeds.
At 1, success requires X. At 2, neither value succeeds.

```lean
PhilLib.CauseMembership.three : PhilLib.CauseMembership.Case (Fin 3)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.CauseMembership.three :
  PhilLib.CauseMembership.Case (Fin (@OfNat.ofNat Nat (nat_lit 3) (instOfNatNat (nat_lit 3))))
```

</details>

## PhilLib.Metaphysics.Constitution

[Source](../PhilLib/Metaphysics/Constitution.lean) · [Guide](MetaphysP2.md) · [PhilLib.Metaphysics.Constitution](Audit.md#phillibmetaphysicsconstitution) · 13 entries

A constitution relation, a pair of rigidly designated objects and optional material profiles separate present coincidence, agreement over time and agreement across worlds.

[14 theorems in this module](Theorems.md#phillibmetaphysicsconstitution)

### [`PhilLib.Constitution.Case`](../PhilLib/Metaphysics/Constitution.lean#L21)

`structure` · A designated pair, a constitution claim, pointwise profiles and designated crushing scenarios.

```lean
PhilLib.Constitution.Case (W T D K : Type) : Type
```

### [`PhilLib.Constitution.AtIssue`](../PhilLib/Metaphysics/Constitution.lean#L31)

`def` · The designated clay constitutes the statue and both occupy the same material profile now.

```lean
PhilLib.Constitution.AtIssue {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) : Prop
```

### [`PhilLib.Constitution.ConstitutionIdentity`](../PhilLib/Metaphysics/Constitution.lean#L36)

`def` · The identity view for every instance of the stipulated constitution relation.

```lean
PhilLib.Constitution.ConstitutionIdentity {W T D K : Type}
  (m : PhilLib.Constitution.Case W T D K) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Constitution.ConstitutionIdentity {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) : Prop
```

</details>

### [`PhilLib.Constitution.Identical`](../PhilLib/Metaphysics/Constitution.lean#L40)

`def` · Numerical identity of the designated objects.

```lean
PhilLib.Constitution.Identical {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) : Prop
```

### [`PhilLib.Constitution.ActualAgreement`](../PhilLib/Metaphysics/Constitution.lean#L43)

`def` · All actual stages agree, including absence before creation or after destruction.

```lean
PhilLib.Constitution.ActualAgreement {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Constitution.ActualAgreement {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) : Prop
```

</details>

### [`PhilLib.Constitution.ModalAgreement`](../PhilLib/Metaphysics/Constitution.lean#L47)

`def` · Profiles agree at every time in every scenario.

```lean
PhilLib.Constitution.ModalAgreement {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Constitution.ModalAgreement {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) : Prop
```

</details>

### [`PhilLib.Constitution.TemporalDifference`](../PhilLib/Metaphysics/Constitution.lean#L51)

`def` · At some actual time the clay exists and the statue does not.

```lean
PhilLib.Constitution.TemporalDifference {W T D K : Type}
  (m : PhilLib.Constitution.Case W T D K) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Constitution.TemporalDifference {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) : Prop
```

</details>

### [`PhilLib.Constitution.SurvivalDifference`](../PhilLib/Metaphysics/Constitution.lean#L55)

`def` · Some crushing scenario leaves the clay present. No such scenario leaves the statue present.

```lean
PhilLib.Constitution.SurvivalDifference {W T D K : Type}
  (m : PhilLib.Constitution.Case W T D K) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Constitution.SurvivalDifference {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) : Prop
```

</details>

### [`PhilLib.Constitution.HistoricalCriterion`](../PhilLib/Metaphysics/Constitution.lean#L60)

`def` · An extensional criterion individuating all objects by their actual histories.

```lean
PhilLib.Constitution.HistoricalCriterion {W T D K : Type}
  (m : PhilLib.Constitution.Case W T D K) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Constitution.HistoricalCriterion {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) : Prop
```

</details>

### [`PhilLib.Constitution.tests`](../PhilLib/Metaphysics/Constitution.lean#L64)

`def` · Admissible properties specify the profile, possibly absent, at one actual time.

```lean
PhilLib.Constitution.tests {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) :
  PhilLib.Identity.Family D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Constitution.tests {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) : PhilLib.Identity.Family D
```

</details>

### [`PhilLib.Constitution.HistoricalPII`](../PhilLib/Metaphysics/Constitution.lean#L68)

`def` · The identity of indiscernibles applied only to actual profile tests.

```lean
PhilLib.Constitution.HistoricalPII {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Constitution.HistoricalPII {W T D K : Type} (m : PhilLib.Constitution.Case W T D K) : Prop
```

</details>

### [`PhilLib.Constitution.ExampleCase`](../PhilLib/Metaphysics/Constitution.lean#L111)

`abbrev` · Finite test cases use one material profile. False designates actual, now, and the clay.

```lean
PhilLib.Constitution.ExampleCase : Type
```

### [`PhilLib.Constitution.scenario`](../PhilLib/Metaphysics/Constitution.lean#L115)

`def` · The artifact designator and its presence at the other time vary.
The clay is always present. Crushing occurs only at the alternative world's other time.

```lean
PhilLib.Constitution.scenario (artifact : Bool) (survives : Bool → Bool) :
  PhilLib.Constitution.ExampleCase
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Constitution.scenario (artifact : Bool) (survives : Bool → Bool) : PhilLib.Constitution.ExampleCase
```

</details>

## PhilLib.Metaphysics.Counterpart

[Source](../PhilLib/Metaphysics/Counterpart.lean) · [Guide](MetaphysicsCompletion.md) · [PhilLib.Metaphysics.Counterpart](Audit.md#phillibmetaphysicscounterpart) · 7 entries

One subject is evaluated using a relation to candidates inhabiting the target world. The identity comparison uses the same occurrence guard and the same atlas.

[11 theorems in this module](Theorems.md#phillibmetaphysicscounterpart)

### [`PhilLib.Counterpart.Lawful`](../PhilLib/Metaphysics/Counterpart.lean#L19)

`structure` · The represented individuals are worldbound and each is its sole
counterpart in its own world. Coverage supplies the existence clauses.

```lean
PhilLib.Counterpart.Lawful {W D : Type} (a : PhilLib.Worlds.Atlas W D)
  (C : PhilLib.Relation D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Counterpart.Lawful {W D : Type} (a : PhilLib.Worlds.Atlas W D) (C : PhilLib.Relation D) : Prop
```

</details>

### [`PhilLib.Counterpart.AtWorld`](../PhilLib/Metaphysics/Counterpart.lean#L25)

`def` · Some counterpart in the target world passes the test.

```lean
PhilLib.Counterpart.AtWorld {W D : Type} (a : PhilLib.Worlds.Atlas W D) (C : PhilLib.Relation D)
  (x : D) (w : W) (p : D → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Counterpart.AtWorld {W D : Type} (a : PhilLib.Worlds.Atlas W D) (C : PhilLib.Relation D) (x : D) (w : W)
  (p : D → Prop) : Prop
```

</details>

### [`PhilLib.Counterpart.Could`](../PhilLib/Metaphysics/Counterpart.lean#L29)

`def` · A de re possibility, using every world and the relevant counterparts there.

```lean
PhilLib.Counterpart.Could {W D : Type} (a : PhilLib.Worlds.Atlas W D) (C : PhilLib.Relation D)
  (x : D) (p : PhilLib.Quantified.Domain W D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Counterpart.Could {W D : Type} (a : PhilLib.Worlds.Atlas W D) (C : PhilLib.Relation D) (x : D)
  (p : PhilLib.Quantified.Domain W D) : Prop
```

</details>

### [`PhilLib.Counterpart.Must`](../PhilLib/Metaphysics/Counterpart.lean#L33)

`def` · An existence-conditioned necessity. A world lacking counterparts contributes no test.

```lean
PhilLib.Counterpart.Must {W D : Type} (a : PhilLib.Worlds.Atlas W D) (C : PhilLib.Relation D)
  (x : D) (p : PhilLib.Quantified.Domain W D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Counterpart.Must {W D : Type} (a : PhilLib.Worlds.Atlas W D) (C : PhilLib.Relation D) (x : D)
  (p : PhilLib.Quantified.Domain W D) : Prop
```

</details>

### [`PhilLib.Counterpart.UniqueAt`](../PhilLib/Metaphysics/Counterpart.lean#L105)

`def` · A fixed target world has at most one candidate for this subject.

```lean
PhilLib.Counterpart.UniqueAt {W D : Type} (a : PhilLib.Worlds.Atlas W D) (x : D) (w : W)
  (C : PhilLib.Relation D) : Prop
```

### [`PhilLib.Counterpart.twins`](../PhilLib/Metaphysics/Counterpart.lean#L136)

`def` · Two worlds. The source has a single occupant and the target has twins.

```lean
PhilLib.Counterpart.twins : PhilLib.Worlds.Atlas Bool (Option Bool)
```

### [`PhilLib.Counterpart.matchTwin`](../PhilLib/Metaphysics/Counterpart.lean#L153)

`def` · Both twins represent the source and conversely. Distinct twins do not
represent one another in their own world.

```lean
PhilLib.Counterpart.matchTwin (x y : Option Bool) : Prop
```

## PhilLib.Metaphysics.Dependence

[Source](../PhilLib/Metaphysics/Dependence.lean) · [Guide](MetaphysP2.md) · [PhilLib.Metaphysics.Dependence](Audit.md#phillibmetaphysicsdependence) · 9 entries

World-indexed existence on an outer domain supports rigid, generic and one-sided existential necessitation. Role eligibility may vary independently of existence.

[13 theorems in this module](Theorems.md#phillibmetaphysicsdependence)

### [`PhilLib.Dependence.Rigid`](../PhilLib/Metaphysics/Dependence.lean#L20)

`def` · EDR. Whenever the dependent exists, the particular requisite exists.

```lean
PhilLib.Dependence.Rigid {W D : Type} (x y : D) (E : PhilLib.Quantified.Domain W D) : Prop
```

### [`PhilLib.Dependence.Generic`](../PhilLib/Metaphysics/Dependence.lean#L24)

`def` · EDG. Wherever the dependent exists, some existing individual fills the role.

```lean
PhilLib.Dependence.Generic {W D : Type} (x : D) (F E : PhilLib.Quantified.Domain W D) : Prop
```

### [`PhilLib.Dependence.Uniform`](../PhilLib/Metaphysics/Dependence.lean#L28)

`def` · A single individual fills the role in every world containing the dependent.

```lean
PhilLib.Dependence.Uniform {W D : Type} (x : D) (F E : PhilLib.Quantified.Domain W D) : Prop
```

### [`PhilLib.Dependence.FixedMember`](../PhilLib/Metaphysics/Dependence.lean#L32)

`def` · There is some rigid requisite from a world-independent class of candidates.

```lean
PhilLib.Dependence.FixedMember {W D : Type} (x : D) (K : D → Prop)
  (E : PhilLib.Quantified.Domain W D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Dependence.FixedMember {W D : Type} (x : D) (K : D → Prop) (E : PhilLib.Quantified.Domain W D) : Prop
```

</details>

### [`PhilLib.Dependence.Possible`](../PhilLib/Metaphysics/Dependence.lean#L36)

`def` · The dependent exists somewhere. This rules out vacuous necessitation.

```lean
PhilLib.Dependence.Possible {W D : Type} (x : D) (E : PhilLib.Quantified.Domain W D) : Prop
```

### [`PhilLib.Dependence.Covary`](../PhilLib/Metaphysics/Dependence.lean#L39)

`def` · Both individuals occur in precisely the same worlds.

```lean
PhilLib.Dependence.Covary {W D : Type} (x y : D) (E : PhilLib.Quantified.Domain W D) : Prop
```

### [`PhilLib.Dependence.Asymmetric`](../PhilLib/Metaphysics/Dependence.lean#L42)

`def` · EDA. Rigid necessitation holds in exactly the indicated direction.

```lean
PhilLib.Dependence.Asymmetric {W D : Type} (x y : D) (E : PhilLib.Quantified.Domain W D) : Prop
```

### [`PhilLib.Dependence.bearer`](../PhilLib/Metaphysics/Dependence.lean#L116)

`def` · A subject and two distinct eligible bearers. The subject cannot fill its own role.

```lean
PhilLib.Dependence.bearer : Option Bool → Prop
```

### [`PhilLib.Dependence.alternating`](../PhilLib/Metaphysics/Dependence.lean#L119)

`def` · Exactly one bearer is present in each world. Its identity varies across worlds.

```lean
PhilLib.Dependence.alternating : PhilLib.Quantified.Domain Bool (Option Bool)
```

## PhilLib.Metaphysics.Essence

[Source](../PhilLib/Metaphysics/Essence.lean) · [Guide](MetaphysP2.md) · [PhilLib.Metaphysics.Essence](Audit.md#phillibmetaphysicsessence) · 12 entries

Property labels carry extension profiles separately from primitive judgments of essence. Conditional and categorical modal tests differ at worlds lacking the subject.

[13 theorems in this module](Theorems.md#phillibmetaphysicsessence)

### [`PhilLib.Essence.Model`](../PhilLib/Metaphysics/Essence.lean#L20)

`structure` · Existence, predication and a primitive verdict about a subject's nature.

```lean
PhilLib.Essence.Model (W D P : Type) : Type
```

### [`PhilLib.Essence.Categorical`](../PhilLib/Metaphysics/Essence.lean#L26)

`def` · The subject has the property at every world, including worlds where it is absent.

```lean
PhilLib.Essence.Categorical {W D P : Type} (x : D) (p : P) (m : PhilLib.Essence.Model W D P) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Essence.Categorical {W D P : Type} (x : D) (p : P) (m : PhilLib.Essence.Model W D P) : Prop
```

</details>

### [`PhilLib.Essence.Conditional`](../PhilLib/Metaphysics/Essence.lean#L30)

`def` · The property is necessary conditional on the subject's existence.

```lean
PhilLib.Essence.Conditional {W D P : Type} (x : D) (p : P) (m : PhilLib.Essence.Model W D P) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Essence.Conditional {W D P : Type} (x : D) (p : P) (m : PhilLib.Essence.Model W D P) : Prop
```

</details>

### [`PhilLib.Essence.RequiresExistence`](../PhilLib/Metaphysics/Essence.lean#L34)

`def` · This predication requires the subject's existence.

```lean
PhilLib.Essence.RequiresExistence {W D P : Type} (x : D) (p : P)
  (m : PhilLib.Essence.Model W D P) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Essence.RequiresExistence {W D P : Type} (x : D) (p : P) (m : PhilLib.Essence.Model W D P) : Prop
```

</details>

### [`PhilLib.Essence.Sound`](../PhilLib/Metaphysics/Essence.lean#L38)

`def` · Every essential predication passes the existence-conditioned test.

```lean
PhilLib.Essence.Sound {W D P : Type} (m : PhilLib.Essence.Model W D P) : Prop
```

### [`PhilLib.Essence.Analysis`](../PhilLib/Metaphysics/Essence.lean#L42)

`def` · The existence-conditioned test gives a necessary and sufficient analysis of essence.

```lean
PhilLib.Essence.Analysis {W D P : Type} (m : PhilLib.Essence.Model W D P) : Prop
```

### [`PhilLib.Essence.Invariant`](../PhilLib/Metaphysics/Essence.lean#L46)

`def` · At a subject, judgments of essence respect agreement wherever that subject exists.

```lean
PhilLib.Essence.Invariant {W D P : Type} (m : PhilLib.Essence.Model W D P) : Prop
```

### [`PhilLib.Essence.PopulatedEssence`](../PhilLib/Metaphysics/Essence.lean#L81)

`def` · A property essential to each subject supplies a comparison point for coextension.

```lean
PhilLib.Essence.PopulatedEssence {W D P : Type} (m : PhilLib.Essence.Model W D P) : Prop
```

### [`PhilLib.Essence.SingletonExists`](../PhilLib/Metaphysics/Essence.lean#L115)

`def` · The existence of the individual necessitates the existence of its singleton.

```lean
PhilLib.Essence.SingletonExists {W D P : Type} (a s : D) (m : PhilLib.Essence.Model W D P) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Essence.SingletonExists {W D P : Type} (a s : D) (m : PhilLib.Essence.Model W D P) : Prop
```

</details>

### [`PhilLib.Essence.Inessential`](../PhilLib/Metaphysics/Essence.lean#L119)

`def` · The individual's belonging to its specified singleton is inessential to the individual.

```lean
PhilLib.Essence.Inessential {W D P : Type} (a : D) (member : P)
  (m : PhilLib.Essence.Model W D P) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Essence.Inessential {W D P : Type} (a : D) (member : P) (m : PhilLib.Essence.Model W D P) : Prop
```

</details>

### [`PhilLib.Essence.Setting`](../PhilLib/Metaphysics/Essence.lean#L137)

`structure` · Distinct possible subjects, a sound essential containment verdict, and two readings of one fact.

```lean
PhilLib.Essence.Setting {W D P : Type} (a s : D) (member contains : P)
  (m : PhilLib.Essence.Model W D P) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Essence.Setting {W D P : Type} (a s : D) (member contains : P) (m : PhilLib.Essence.Model W D P) : Prop
```

</details>

### [`PhilLib.Essence.pair`](../PhilLib/Metaphysics/Essence.lean#L152)

`def` · The two switches vary singleton availability and the verdict on membership independently.
False denotes the individual or membership. True denotes the set or containment.

```lean
PhilLib.Essence.pair (always essential : Bool) : PhilLib.Essence.Model Bool Bool Bool
```

## PhilLib.Metaphysics.FissionScope

[Source](../PhilLib/Metaphysics/FissionScope.lean) · [Guide](FissionScope.md) · [PhilLib.Metaphysics.FissionScope](Audit.md#phillibmetaphysicsfissionscope) · 17 entries

Directed links between dated stages generate chains and undirected walks. Identity labels must separate contemporaries. Sufficiency and exact representation impose different requirements on the labels.

[28 theorems in this module](Theorems.md#phillibmetaphysicsfissionscope)

### [`PhilLib.PersonalIdentity.FissionScope.Walk`](../PhilLib/Metaphysics/FissionScope.lean#L21)

`inductive` · A finite walk may traverse a psychological link in either direction.
A backward traversal records equality of labels, without reversing causation.

```lean
PhilLib.PersonalIdentity.FissionScope.Walk {S : Type} (C : PhilLib.Relation S) (x : S) :
  S → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Walk {S : Type} (C : PhilLib.Relation S) (x : S) : S → Prop
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Coherent`](../PhilLib/Metaphysics/FissionScope.lean#L27)

`def` · One stage per date is allowed in each component of the undirected graph.

```lean
PhilLib.PersonalIdentity.FissionScope.Coherent {S : Type} (date : S → Nat)
  (C : PhilLib.Relation S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Coherent {S : Type} (date : S → Nat) (C : PhilLib.Relation S) : Prop
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Saturated`](../PhilLib/Metaphysics/FissionScope.lean#L31)

`def` · All earlier and later members of a component are related in the forward direction.

```lean
PhilLib.PersonalIdentity.FissionScope.Saturated {S : Type} (date : S → Nat)
  (C : PhilLib.Relation S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Saturated {S : Type} (date : S → Nat) (C : PhilLib.Relation S) : Prop
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Fits`](../PhilLib/Metaphysics/FissionScope.lean#L36)

`def` · The relation is sufficient for identity in some single-stage assignment.
A set of stages provides a large enough space of labels on every carrier.

```lean
PhilLib.PersonalIdentity.FissionScope.Fits {S : Type} (date : S → Nat)
  (C : PhilLib.Relation S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Fits {S : Type} (date : S → Nat) (C : PhilLib.Relation S) : Prop
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Exact`](../PhilLib/Metaphysics/FissionScope.lean#L40)

`def` · In addition to sufficiency, identity implies the relation on earlier-later pairs.

```lean
PhilLib.PersonalIdentity.FissionScope.Exact {S : Type} (date : S → Nat)
  (C : PhilLib.Relation S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Exact {S : Type} (date : S → Nat) (C : PhilLib.Relation S) : Prop
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.component`](../PhilLib/Metaphysics/FissionScope.lean#L53)

`def` · Label each stage by the set of starting points of walks reaching it.

```lean
PhilLib.PersonalIdentity.FissionScope.component {S : Type} (C : PhilLib.Relation S) (y x : S) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.component {S : Type} (C : PhilLib.Relation S) (y x : S) : Prop
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Merger`](../PhilLib/Metaphysics/FissionScope.lean#L106)

`def` · Two different simultaneous predecessors lead to the same later stage.

```lean
PhilLib.PersonalIdentity.FissionScope.Merger {S : Type} (date : S → Nat)
  (C : PhilLib.Relation S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Merger {S : Type} (date : S → Nat) (C : PhilLib.Relation S) : Prop
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Local`](../PhilLib/Metaphysics/FissionScope.lean#L110)

`def` · Each date supplies at most one rival in either temporal direction.

```lean
PhilLib.PersonalIdentity.FissionScope.Local {S : Type} (date : S → Nat)
  (C : PhilLib.Relation S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Local {S : Type} (date : S → Nat) (C : PhilLib.Relation S) : Prop
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Adjacent`](../PhilLib/Metaphysics/FissionScope.lean#L120)

`def` · The date scale counts every direct connection as a single step.

```lean
PhilLib.PersonalIdentity.FissionScope.Adjacent {S : Type} (date : S → Nat)
  (C : PhilLib.Relation S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Adjacent {S : Type} (date : S → Nat) (C : PhilLib.Relation S) : Prop
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.TwoDates.time`](../PhilLib/Metaphysics/FissionScope.lean#L219)

`def` · Two stages per date on a two-date carrier.

```lean
PhilLib.PersonalIdentity.FissionScope.TwoDates.time (x : Fin 4) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.TwoDates.time
  (x : Fin (@OfNat.ofNat Nat (nat_lit 4) (instOfNatNat (nat_lit 4)))) : Nat
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Crossed.time`](../PhilLib/Metaphysics/FissionScope.lean#L239)

`def` · Stages 0 and 4 are simultaneous. The intervening stages have distinct dates.

```lean
PhilLib.PersonalIdentity.FissionScope.Crossed.time (x : Fin 5) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Crossed.time
  (x : Fin (@OfNat.ofNat Nat (nat_lit 5) (instOfNatNat (nat_lit 5)))) : Nat
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Crossed.links`](../PhilLib/Metaphysics/FissionScope.lean#L243)

`def` · The chain of forced equalities follows the diagram 0 → 1 ← 2 → 3 ← 4.

```lean
PhilLib.PersonalIdentity.FissionScope.Crossed.links : PhilLib.Relation (Fin 5)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Crossed.links :
  PhilLib.Relation (Fin (@OfNat.ofNat Nat (nat_lit 5) (instOfNatNat (nat_lit 5))))
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Crossed.demand`](../PhilLib/Metaphysics/FissionScope.lean#L298)

`def` · Index each required equality by the smaller endpoint in the diagram.
Equality removes the difference in arrow direction.

```lean
PhilLib.PersonalIdentity.FissionScope.Crossed.demand (i : Fin 4) (p : Fin 5 → Bool) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Crossed.demand
  (i : Fin (@OfNat.ofNat Nat (nat_lit 4) (instOfNatNat (nat_lit 4))))
  (p : Fin (@OfNat.ofNat Nat (nat_lit 5) (instOfNatNat (nat_lit 5))) → Bool) : Prop
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Skipped.time`](../PhilLib/Metaphysics/FissionScope.lean#L397)

`def` · Three stages occupy three distinct dates.

```lean
PhilLib.PersonalIdentity.FissionScope.Skipped.time (x : Fin 3) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Skipped.time
  (x : Fin (@OfNat.ofNat Nat (nat_lit 3) (instOfNatNat (nat_lit 3)))) : Nat
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.Skipped.fork`](../PhilLib/Metaphysics/FissionScope.lean#L400)

`def` · The first stage connects to both later stages, which have no link between them.

```lean
PhilLib.PersonalIdentity.FissionScope.Skipped.fork : PhilLib.Relation (Fin 3)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.Skipped.fork :
  PhilLib.Relation (Fin (@OfNat.ofNat Nat (nat_lit 3) (instOfNatNat (nat_lit 3))))
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.SmallCrossed.time`](../PhilLib/Metaphysics/FissionScope.lean#L472)

`def` · Stages one and two occur between the initial and final dates.

```lean
PhilLib.PersonalIdentity.FissionScope.SmallCrossed.time (i : Fin 4) : Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.SmallCrossed.time
  (i : Fin (@OfNat.ofNat Nat (nat_lit 4) (instOfNatNat (nat_lit 4)))) : Nat
```

</details>

### [`PhilLib.PersonalIdentity.FissionScope.SmallCrossed.links`](../PhilLib/Metaphysics/FissionScope.lean#L475)

`def` · The graph 1 ← 0 → 3 ← 2 discovered by enumerating forward graphs.

```lean
PhilLib.PersonalIdentity.FissionScope.SmallCrossed.links : PhilLib.Relation (Fin 4)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.FissionScope.SmallCrossed.links :
  PhilLib.Relation (Fin (@OfNat.ofNat Nat (nat_lit 4) (instOfNatNat (nat_lit 4))))
```

</details>

## PhilLib.Metaphysics.FoundationsAndParts

[Source](../PhilLib/Metaphysics/FoundationsAndParts.lean) · [Guide](CoreRelations.md) · [PhilLib.Metaphysics.FoundationsAndParts](Audit.md#phillibmetaphysicsfoundationsandparts) · 1 entries

Well-foundedness, overlap, and existence of fusions.

[5 theorems in this module](Theorems.md#phillibmetaphysicsfoundationsandparts)

### [`PhilLib.Grounding.Founded`](../PhilLib/Metaphysics/FoundationsAndParts.lean#L12)

`def` · Each fact is fundamental or has a fundamental ground.

```lean
PhilLib.Grounding.Founded {F : Type} (g : PhilLib.Relation F) : Prop
```

## PhilLib.Metaphysics.Grounding

[Source](../PhilLib/Metaphysics/Grounding.lean) · [Guide](Models.md) · [PhilLib.Metaphysics.Grounding](Audit.md#phillibmetaphysicsgrounding) · 3 entries

Binary partial grounding relates facts. Transitivity and well-foundedness are explicit premises for tracing a fact to a fundamental one. Reverse natural-number order witnesses infinite regress.

[5 theorems in this module](Theorems.md#phillibmetaphysicsgrounding)

### [`PhilLib.Grounding.Fundamental`](../PhilLib/Metaphysics/Grounding.lean#L15)

`def` · A fact is fundamental relative to the grounding relation if nothing grounds it.

```lean
PhilLib.Grounding.Fundamental {F : Type} (G : PhilLib.Relation F) (x : F) : Prop
```

### [`PhilLib.Grounding.Strict`](../PhilLib/Metaphysics/Grounding.lean#L18)

`structure` · Strict grounding is irreflexive and transitive.

```lean
PhilLib.Grounding.Strict {F : Type} (G : PhilLib.Relation F) : Prop
```

### [`PhilLib.Grounding.regress`](../PhilLib/Metaphysics/Grounding.lean#L38)

`def` · The reverse order on natural numbers models an infinite regress.

```lean
PhilLib.Grounding.regress : PhilLib.Relation Nat
```

## PhilLib.Metaphysics.Identity

[Source](../PhilLib/Metaphysics/Identity.lean) · [Guide](Bridges.md) · [PhilLib.Metaphysics.Identity](Audit.md#phillibmetaphysicsidentity) · 11 entries

Indiscernibility is relative to a family of unary tests. Families may include individual thisnesses or only predicates invariant under all automorphisms of a given binary relation.

[16 theorems in this module](Theorems.md#phillibmetaphysicsidentity)

### [`PhilLib.Identity.Family`](../PhilLib/Metaphysics/Identity.lean#L21)

`abbrev` · A criterion determining which unary predicates are admissible.

```lean
PhilLib.Identity.Family (D : Type) : Type
```

### [`PhilLib.Identity.Indiscernible`](../PhilLib/Metaphysics/Identity.lean#L24)

`def` · The objects agree on every admissible predicate.

```lean
PhilLib.Identity.Indiscernible {D : Type} (F : PhilLib.Identity.Family D) (x y : D) : Prop
```

### [`PhilLib.Identity.Leibniz`](../PhilLib/Metaphysics/Identity.lean#L28)

`def` · Indiscernibility of identicals, sometimes called Leibniz's Law.

```lean
PhilLib.Identity.Leibniz {D : Type} (F : PhilLib.Identity.Family D) : Prop
```

### [`PhilLib.Identity.PII`](../PhilLib/Metaphysics/Identity.lean#L31)

`def` · Identity of indiscernibles relative to the chosen family of properties.

```lean
PhilLib.Identity.PII {D : Type} (F : PhilLib.Identity.Family D) : Prop
```

### [`PhilLib.Identity.profile`](../PhilLib/Metaphysics/Identity.lean#L38)

`def` · Record the truth value of each admissible test.

```lean
PhilLib.Identity.profile {D : Type} (F : PhilLib.Identity.Family D) (x : D) : Subtype F → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Identity.profile {D : Type} (F : PhilLib.Identity.Family D) (x : D) : @Subtype (D → Prop) F → Prop
```

</details>

### [`PhilLib.Identity.Thisnesses`](../PhilLib/Metaphysics/Identity.lean#L58)

`def` · The family includes a predicate singling out each object.

```lean
PhilLib.Identity.Thisnesses {D : Type} (F : PhilLib.Identity.Family D) : Prop
```

### [`PhilLib.Identity.Enriched`](../PhilLib/Metaphysics/Identity.lean#L61)

`def` · Extend the admissible predicates with every individual singleton.

```lean
PhilLib.Identity.Enriched {D : Type} (F : PhilLib.Identity.Family D) : PhilLib.Identity.Family D
```

### [`PhilLib.Identity.Automorphism`](../PhilLib/Metaphysics/Identity.lean#L77)

`def` · For a binary primitive, automorphisms are permutations preserving and reflecting its truth.

```lean
PhilLib.Identity.Automorphism {D : Type} (R : PhilLib.Relation D) (f : D → D) : Prop
```

### [`PhilLib.Identity.Invariant`](../PhilLib/Metaphysics/Identity.lean#L81)

`def` · All unary properties invariant under automorphisms of the structure.

```lean
PhilLib.Identity.Invariant {D : Type} (R : PhilLib.Relation D) : PhilLib.Identity.Family D
```

### [`PhilLib.Identity.RigidStructure`](../PhilLib/Metaphysics/Identity.lean#L85)

`def` · Every automorphism of the relation fixes all individuals.

```lean
PhilLib.Identity.RigidStructure {D : Type} (R : PhilLib.Relation D) : Prop
```

### [`PhilLib.Identity.Spheres.apart`](../PhilLib/Metaphysics/Identity.lean#L109)

`def` · A two-object structure with a single symmetric positive-distance primitive.

```lean
PhilLib.Identity.Spheres.apart : PhilLib.Relation Bool
```

## PhilLib.Metaphysics.Laws

[Source](../PhilLib/Metaphysics/Laws.lean) · [Guide](MetaphysicsCompletion.md) · [PhilLib.Metaphysics.Laws](Audit.md#phillibmetaphysicslaws) · 12 entries

The language consists of universal predicate inclusions. A ranking compares true candidate systems. A relation of necessitation is given independently.

[14 theorems in this module](Theorems.md#phillibmetaphysicslaws)

### [`PhilLib.Laws.Regular`](../PhilLib/Metaphysics/Laws.lean#L22)

`def` · A generalization F → G holds when each F-instance is a G-instance.
Uninstantiated antecedents are permitted.

```lean
PhilLib.Laws.Regular {P D : Type} : PhilLib.Semantics.Satisfaction (P × P) (P → D → Prop)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Laws.Regular {P D : Type} : PhilLib.Semantics.Satisfaction (Prod P P) (P → D → Prop)
```

</details>

### [`PhilLib.Laws.Study`](../PhilLib/Metaphysics/Laws.lean#L27)

`structure` · A stock of true candidate systems. The supplied ranking compares their
overall balance. At least one optimum must be attained.

```lean
PhilLib.Laws.Study (P D I : Type) : Type
```

### [`PhilLib.Laws.Best`](../PhilLib/Metaphysics/Laws.lean#L36)

`def` · This system ranks at least as high as every competitor.

```lean
PhilLib.Laws.Best {P D I : Type} (s : PhilLib.Laws.Study P D I) (i : I) : Prop
```

### [`PhilLib.Laws.TheoremOf`](../PhilLib/Metaphysics/Laws.lean#L39)

`def` · Universal inclusions following in every interpretation on the same domain.

```lean
PhilLib.Laws.TheoremOf {P D I : Type} (s : PhilLib.Laws.Study P D I) (i : I) (p : P × P) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Laws.TheoremOf {P D I : Type} (s : PhilLib.Laws.Study P D I) (i : I) (p : Prod P P) : Prop
```

</details>

### [`PhilLib.Laws.Law`](../PhilLib/Metaphysics/Laws.lean#L43)

`def` · The deterministic intersection reading of the best-system account.

```lean
PhilLib.Laws.Law {P D I : Type} (s : PhilLib.Laws.Study P D I) (g : P × P) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Laws.Law {P D I : Type} (s : PhilLib.Laws.Study P D I) (g : Prod P P) : Prop
```

</details>

### [`PhilLib.Laws.InSomeBest`](../PhilLib/Metaphysics/Laws.lean#L46)

`def` · A weaker reading for testing the effect of tied systems.

```lean
PhilLib.Laws.InSomeBest {P D I : Type} (s : PhilLib.Laws.Study P D I) (g : P × P) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Laws.InSomeBest {P D I : Type} (s : PhilLib.Laws.Study P D I) (g : Prod P P) : Prop
```

</details>

### [`PhilLib.Laws.Governs`](../PhilLib/Metaphysics/Laws.lean#L49)

`def` · The universal pair is related by the stipulated governing relation.

```lean
PhilLib.Laws.Governs {P D I : Type} (s : PhilLib.Laws.Study P D I) (g : P × P) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Laws.Governs {P D I : Type} (s : PhilLib.Laws.Study P D I) (g : Prod P P) : Prop
```

</details>

### [`PhilLib.Laws.Inference`](../PhilLib/Metaphysics/Laws.lean#L52)

`def` · An explicit bridge from necessitation to actual instances.

```lean
PhilLib.Laws.Inference {P D I : Type} (s : PhilLib.Laws.Study P D I) : Prop
```

### [`PhilLib.Laws.study`](../PhilLib/Metaphysics/Laws.lean#L104)

`def` · Two systems, one with F → G and one empty. Both actual predicates
are instantiated everywhere. The ranking and governance can vary.

```lean
PhilLib.Laws.study (rich sparse governs : Bool) : PhilLib.Laws.Study Bool Unit Bool
```

### [`PhilLib.Laws.FixedStandards`](../PhilLib/Metaphysics/Laws.lean#L172)

`def` · Across scenarios the whole candidate base and ranking are fixed by
the local distribution of instances.

```lean
PhilLib.Laws.FixedStandards {P D I X : Type} (f : X → PhilLib.Laws.Study P D I) : Prop
```

### [`PhilLib.Laws.GoverningDifference`](../PhilLib/Metaphysics/Laws.lean#L184)

`def` · Two scenarios have the same distribution but differ in some governing verdict.

```lean
PhilLib.Laws.GoverningDifference {P D I X : Type} (f : X → PhilLib.Laws.Study P D I) : Prop
```

### [`PhilLib.Laws.Agreement`](../PhilLib/Metaphysics/Laws.lean#L188)

`def` · The two tests of lawhood coincide across the scenarios.

```lean
PhilLib.Laws.Agreement {P D I X : Type} (f : X → PhilLib.Laws.Study P D I) : Prop
```

## PhilLib.Metaphysics.Mereology

[Source](../PhilLib/Metaphysics/Mereology.lean) · [Guide](Models.md) · [PhilLib.Metaphysics.Mereology](Audit.md#phillibmetaphysicsmereology) · 5 entries

Parthood is reflexive, transitive and antisymmetric. Overlap means sharing a part. Strong supplementation supports recovery from overlap profiles and uniqueness of any existing fusion.

[5 theorems in this module](Theorems.md#phillibmetaphysicsmereology)

### [`PhilLib.Mereology.Parthood`](../PhilLib/Metaphysics/Mereology.lean#L15)

`structure` · Parthood is a reflexive, transitive and antisymmetric relation.

```lean
PhilLib.Mereology.Parthood {A : Type} (P : PhilLib.Relation A) : Prop
```

### [`PhilLib.Mereology.Overlap`](../PhilLib/Metaphysics/Mereology.lean#L21)

`def` · The two objects share a part.

```lean
PhilLib.Mereology.Overlap {A : Type} (P : PhilLib.Relation A) (x y : A) : Prop
```

### [`PhilLib.Mereology.StrongSupplementation`](../PhilLib/Metaphysics/Mereology.lean#L24)

`def` · Failure of parthood has a witness disjoint from the second object.

```lean
PhilLib.Mereology.StrongSupplementation {A : Type} (P : PhilLib.Relation A) : Prop
```

### [`PhilLib.Mereology.WeakSupplementation`](../PhilLib/Metaphysics/Mereology.lean#L28)

`def` · A proper part leaves another part of the whole disjoint from it.

```lean
PhilLib.Mereology.WeakSupplementation {A : Type} (P : PhilLib.Relation A) : Prop
```

### [`PhilLib.Mereology.Fusion`](../PhilLib/Metaphysics/Mereology.lean#L67)

`def` · The overlap characterization of fusion leaves existence open.

```lean
PhilLib.Mereology.Fusion {A : Type} (P : PhilLib.Relation A) (F : A → Prop) (x : A) : Prop
```

## PhilLib.Metaphysics.Nominalism

[Source](../PhilLib/Metaphysics/Nominalism.lean) · [Guide](MetaphysicsCompletion.md) · [PhilLib.Metaphysics.Nominalism](Audit.md#phillibmetaphysicsnominalism) · 12 entries

One family of classifications consists of extensions of supplied predicates. Another consists of maximal pairwise resemblance communities.

[11 theorems in this module](Theorems.md#phillibmetaphysicsnominalism)

### [`PhilLib.Nominalism.Profile`](../PhilLib/Metaphysics/Nominalism.lean#L21)

`structure` · A stock of predicates and a symmetric, reflexive resemblance relation.
Similarity need not be transitive.

```lean
PhilLib.Nominalism.Profile (D P : Type) : Type
```

### [`PhilLib.Nominalism.Predicable`](../PhilLib/Metaphysics/Nominalism.lean#L28)

`def` · A classification is the extension of one predicate from the stock.

```lean
PhilLib.Nominalism.Predicable {D P : Type} (m : PhilLib.Nominalism.Profile D P) :
  PhilLib.Identity.Family D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Nominalism.Predicable {D P : Type} (m : PhilLib.Nominalism.Profile D P) : PhilLib.Identity.Family D
```

</details>

### [`PhilLib.Nominalism.Common`](../PhilLib/Metaphysics/Nominalism.lean#L32)

`def` · Some predicate applies throughout the collection, perhaps also beyond it.

```lean
PhilLib.Nominalism.Common {D P : Type} (m : PhilLib.Nominalism.Profile D P) (c : D → Prop) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Nominalism.Common {D P : Type} (m : PhilLib.Nominalism.Profile D P) (c : D → Prop) : Prop
```

</details>

### [`PhilLib.Nominalism.Pairwise`](../PhilLib/Metaphysics/Nominalism.lean#L35)

`def` · Every two members of the collection resemble one another.

```lean
PhilLib.Nominalism.Pairwise {D P : Type} (m : PhilLib.Nominalism.Profile D P) (c : D → Prop) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Nominalism.Pairwise {D P : Type} (m : PhilLib.Nominalism.Profile D P) (c : D → Prop) : Prop
```

</details>

### [`PhilLib.Nominalism.Closed`](../PhilLib/Metaphysics/Nominalism.lean#L39)

`def` · Every individual resembling all members already belongs to the collection.

```lean
PhilLib.Nominalism.Closed {D P : Type} (m : PhilLib.Nominalism.Profile D P) (c : D → Prop) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Nominalism.Closed {D P : Type} (m : PhilLib.Nominalism.Profile D P) (c : D → Prop) : Prop
```

</details>

### [`PhilLib.Nominalism.Cluster`](../PhilLib/Metaphysics/Nominalism.lean#L43)

`def` · A simple resemblance classification picks a maximal pairwise community.

```lean
PhilLib.Nominalism.Cluster {D P : Type} (m : PhilLib.Nominalism.Profile D P) :
  PhilLib.Identity.Family D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Nominalism.Cluster {D P : Type} (m : PhilLib.Nominalism.Profile D P) : PhilLib.Identity.Family D
```

</details>

### [`PhilLib.Nominalism.Agreement`](../PhilLib/Metaphysics/Nominalism.lean#L46)

`def` · Exact agreement on the admissible classifications.

```lean
PhilLib.Nominalism.Agreement {D P : Type} (m : PhilLib.Nominalism.Profile D P) : Prop
```

### [`PhilLib.Nominalism.Link`](../PhilLib/Metaphysics/Nominalism.lean#L49)

`def` · Applying the same predicate supplies a sufficient condition for resemblance.

```lean
PhilLib.Nominalism.Link {D P : Type} (m : PhilLib.Nominalism.Profile D P) : Prop
```

### [`PhilLib.Nominalism.Exhaustive`](../PhilLib/Metaphysics/Nominalism.lean#L52)

`def` · No predicate extension leaves out anyone resembling all its members.

```lean
PhilLib.Nominalism.Exhaustive {D P : Type} (m : PhilLib.Nominalism.Profile D P) : Prop
```

### [`PhilLib.Nominalism.Perfect`](../PhilLib/Metaphysics/Nominalism.lean#L55)

`def` · Maximal resemblance communities always have a common predicate.

```lean
PhilLib.Nominalism.Perfect {D P : Type} (m : PhilLib.Nominalism.Profile D P) : Prop
```

### [`PhilLib.Nominalism.triangle`](../PhilLib/Metaphysics/Nominalism.lean#L123)

`def` · Three particulars. Each misses a different predicate. Resemblance is
verified separately against pairwise predicate sharing.

```lean
PhilLib.Nominalism.triangle : PhilLib.Nominalism.Profile (Fin 3) (Fin 3)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Nominalism.triangle :
  PhilLib.Nominalism.Profile (Fin (@OfNat.ofNat Nat (nat_lit 3) (instOfNatNat (nat_lit 3))))
    (Fin (@OfNat.ofNat Nat (nat_lit 3) (instOfNatNat (nat_lit 3))))
```

</details>

### [`PhilLib.Nominalism.nested`](../PhilLib/Metaphysics/Nominalism.lean#L147)

`def` · A companionship case. One predicate is more discriminating than another
even though every individual resembles every other.

```lean
PhilLib.Nominalism.nested : PhilLib.Nominalism.Profile Bool Bool
```

## PhilLib.Metaphysics.Persistence

[Source](../PhilLib/Metaphysics/Persistence.lean) · [Guide](MetaphysP2.md) · [PhilLib.Metaphysics.Persistence](Audit.md#phillibmetaphysicspersistence) · 10 entries

A persisting subject has atemporal parts with nonempty lifespans included in those of their wholes. Slices must cover the parts present at the specified instant.

[9 theorems in this module](Theorems.md#phillibmetaphysicspersistence)

### [`PhilLib.Persistence.Model`](../PhilLib/Metaphysics/Persistence.lean#L21)

`structure` · A designated object, an atemporal relation of parthood and time-indexed existence.

```lean
PhilLib.Persistence.Model (T D : Type) : Type
```

### [`PhilLib.Persistence.Background`](../PhilLib/Metaphysics/Persistence.lean#L28)

`structure` · The subject exists at two different times. Every part has a nonempty lifespan
contained in its whole's lifespan.

```lean
PhilLib.Persistence.Background {T D : Type} (m : PhilLib.Persistence.Model T D) : Prop
```

### [`PhilLib.Persistence.Confined`](../PhilLib/Metaphysics/Persistence.lean#L35)

`def` · The individual exists at precisely the specified instant.

```lean
PhilLib.Persistence.Confined {T D : Type} (m : PhilLib.Persistence.Model T D) (t : T) (x : D) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Persistence.Confined {T D : Type} (m : PhilLib.Persistence.Model T D) (t : T) (x : D) : Prop
```

</details>

### [`PhilLib.Persistence.Slice`](../PhilLib/Metaphysics/Persistence.lean#L39)

`def` · A part confined to one time which overlaps every part of the subject then present.

```lean
PhilLib.Persistence.Slice {T D : Type} (m : PhilLib.Persistence.Model T D) (t : T) (x : D) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Persistence.Slice {T D : Type} (m : PhilLib.Persistence.Model T D) (t : T) (x : D) : Prop
```

</details>

### [`PhilLib.Persistence.Sliced`](../PhilLib/Metaphysics/Persistence.lean#L44)

`def` · The subject has a slice at each time of its existence.

```lean
PhilLib.Persistence.Sliced {T D : Type} (m : PhilLib.Persistence.Model T D) : Prop
```

### [`PhilLib.Persistence.Unsliced`](../PhilLib/Metaphysics/Persistence.lean#L48)

`def` · No instantaneous slice belongs to this subject.

```lean
PhilLib.Persistence.Unsliced {T D : Type} (m : PhilLib.Persistence.Model T D) : Prop
```

### [`PhilLib.Persistence.AllPartsPresent`](../PhilLib/Metaphysics/Persistence.lean#L51)

`def` · A strong whole-presence requirement on a fixed inventory of atemporal parts.

```lean
PhilLib.Persistence.AllPartsPresent {T D : Type} (m : PhilLib.Persistence.Model T D) : Prop
```

### [`PhilLib.Persistence.LocalParts`](../PhilLib/Metaphysics/Persistence.lean#L55)

`def` · Each occupied instant has some part confined to it, possibly only a spatial fragment.

```lean
PhilLib.Persistence.LocalParts {T D : Type} (m : PhilLib.Persistence.Model T D) : Prop
```

### [`PhilLib.Persistence.SliceFusion`](../PhilLib/Metaphysics/Persistence.lean#L59)

`def` · An object overlaps the subject exactly when it overlaps one of its instantaneous slices.

```lean
PhilLib.Persistence.SliceFusion {T D : Type} (m : PhilLib.Persistence.Model T D) : Prop
```

### [`PhilLib.Persistence.history`](../PhilLib/Metaphysics/Persistence.lean#L105)

`def` · The subject lasts two instants. At selected times the corresponding instantaneous
individual is a part of it. Unselected individuals remain outside the subject.

```lean
PhilLib.Persistence.history (A : Bool → Prop) : PhilLib.Persistence.Model Bool (Option Bool)
```

## PhilLib.Metaphysics.PersonalIdentity

[Source](../PhilLib/Metaphysics/PersonalIdentity.lean) · [Guide](PersonalIdentity.md) · [PhilLib.Metaphysics.PersonalIdentity](Audit.md#phillibmetaphysicspersonalidentity) · 20 entries

Dated stages share an identity exactly when their person labels agree. Psychological continuity is a nonempty finite chain of directed connections. Separate examples test fission, fusion and delayed competition.

[17 theorems in this module](Theorems.md#phillibmetaphysicspersonalidentity)

### [`PhilLib.PersonalIdentity.Continuous`](../PhilLib/Metaphysics/PersonalIdentity.lean#L19)

`inductive` · Every later stage on the chain has a direct link from its predecessor.

```lean
PhilLib.PersonalIdentity.Continuous {S : Type} (C : PhilLib.Relation S) : PhilLib.Relation S
```

### [`PhilLib.PersonalIdentity.Forward`](../PhilLib/Metaphysics/PersonalIdentity.lean#L24)

`def` · Every psychological link goes forward in time.

```lean
PhilLib.PersonalIdentity.Forward {S : Type} (date : S → Nat) (C : PhilLib.Relation S) : Prop
```

### [`PhilLib.PersonalIdentity.Pairs`](../PhilLib/Metaphysics/PersonalIdentity.lean#L28)

`def` · Evaluate a relation on the two components of an ordered pair.

```lean
PhilLib.PersonalIdentity.Pairs {S : Type} (R : PhilLib.Relation S) (xy : S × S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.Pairs {S : Type} (R : PhilLib.Relation S) (xy : Prod S S) : Prop
```

</details>

### [`PhilLib.PersonalIdentity.Single`](../PhilLib/Metaphysics/PersonalIdentity.lean#L77)

`def` · Each person has at most one stage at each date.

```lean
PhilLib.PersonalIdentity.Single {S L : Type} (date : S → Nat) (person : S → L) : Prop
```

### [`PhilLib.PersonalIdentity.Preserves`](../PhilLib/Metaphysics/PersonalIdentity.lean#L81)

`def` · Each related pair of stages belongs to the same person.

```lean
PhilLib.PersonalIdentity.Preserves {S L : Type} (R : PhilLib.Relation S) (person : S → L) : Prop
```

### [`PhilLib.PersonalIdentity.Fission`](../PhilLib/Metaphysics/PersonalIdentity.lean#L97)

`def` · Two distinct continuers occupy the same later date.

```lean
PhilLib.PersonalIdentity.Fission {S : Type} (date : S → Nat) (R : PhilLib.Relation S) : Prop
```

### [`PhilLib.PersonalIdentity.UniqueAt`](../PhilLib/Metaphysics/PersonalIdentity.lean#L107)

`def` · Local uniqueness compares only other continuers of x at the date of y.

```lean
PhilLib.PersonalIdentity.UniqueAt {S : Type} (date : S → Nat) (R : PhilLib.Relation S)
  (x y : S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.UniqueAt {S : Type} (date : S → Nat) (R : PhilLib.Relation S) (x y : S) : Prop
```

</details>

### [`PhilLib.PersonalIdentity.Split.Stage`](../PhilLib/Metaphysics/PersonalIdentity.lean#L135)

`abbrev` · One earlier stage and two simultaneous later stages.

```lean
PhilLib.PersonalIdentity.Split.Stage : Type
```

### [`PhilLib.PersonalIdentity.Split.date`](../PhilLib/Metaphysics/PersonalIdentity.lean#L138)

`def` · The initial stage precedes both continuers by one time step.

```lean
PhilLib.PersonalIdentity.Split.date : PhilLib.PersonalIdentity.Split.Stage → Nat
```

### [`PhilLib.PersonalIdentity.Split.fork`](../PhilLib/Metaphysics/PersonalIdentity.lean#L143)

`def` · The initial stage connects to both continuers.

```lean
PhilLib.PersonalIdentity.Split.fork : PhilLib.Relation PhilLib.PersonalIdentity.Split.Stage
```

### [`PhilLib.PersonalIdentity.Split.Case`](../PhilLib/Metaphysics/PersonalIdentity.lean#L151)

`structure` · The relation and person labels are free to vary, with dates fixed.

```lean
PhilLib.PersonalIdentity.Split.Case : Type
```

### [`PhilLib.PersonalIdentity.Split.SingleStage`](../PhilLib/Metaphysics/PersonalIdentity.lean#L157)

`def` · One person has at most one stage at any given date.

```lean
PhilLib.PersonalIdentity.Split.SingleStage (c : PhilLib.PersonalIdentity.Split.Case) : Prop
```

### [`PhilLib.PersonalIdentity.Split.Sufficient`](../PhilLib/Metaphysics/PersonalIdentity.lean#L159)

`def` · Psychological continuity suffices for equality of person labels.

```lean
PhilLib.PersonalIdentity.Split.Sufficient (c : PhilLib.PersonalIdentity.Split.Case) : Prop
```

### [`PhilLib.PersonalIdentity.Split.Branches`](../PhilLib/Metaphysics/PersonalIdentity.lean#L161)

`def` · Some stage has distinct continuous successors at one date.

```lean
PhilLib.PersonalIdentity.Split.Branches (c : PhilLib.PersonalIdentity.Split.Case) : Prop
```

### [`PhilLib.PersonalIdentity.Fusion.time`](../PhilLib/Metaphysics/PersonalIdentity.lean#L202)

`def` · Reverse the fork and its dates. Both earlier stages now lead to the same later stage.

```lean
PhilLib.PersonalIdentity.Fusion.time : PhilLib.PersonalIdentity.Split.Stage → Nat
```

### [`PhilLib.PersonalIdentity.Fusion.merge`](../PhilLib/Metaphysics/PersonalIdentity.lean#L207)

`def` · Two distinct predecessors have the same single successor.

```lean
PhilLib.PersonalIdentity.Fusion.merge : PhilLib.Relation PhilLib.PersonalIdentity.Split.Stage
```

### [`PhilLib.PersonalIdentity.DelayedSplit.Stage`](../PhilLib/Metaphysics/PersonalIdentity.lean#L233)

`inductive` · Four stages in the delayed branching example.

```lean
PhilLib.PersonalIdentity.DelayedSplit.Stage : Type
```

### [`PhilLib.PersonalIdentity.DelayedSplit.date`](../PhilLib/Metaphysics/PersonalIdentity.lean#L240)

`def` · The two rival continuers share the final date.

```lean
PhilLib.PersonalIdentity.DelayedSplit.date : PhilLib.PersonalIdentity.DelayedSplit.Stage → Nat
```

### [`PhilLib.PersonalIdentity.DelayedSplit.link`](../PhilLib/Metaphysics/PersonalIdentity.lean#L246)

`def` · The original connects directly to a later rival as well as the middle stage.

```lean
PhilLib.PersonalIdentity.DelayedSplit.link :
  PhilLib.Relation PhilLib.PersonalIdentity.DelayedSplit.Stage
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.DelayedSplit.link : PhilLib.Relation PhilLib.PersonalIdentity.DelayedSplit.Stage
```

</details>

### [`PhilLib.PersonalIdentity.DelayedSplit.unique`](../PhilLib/Metaphysics/PersonalIdentity.lean#L254)

`abbrev` · Continuity with uniqueness among continuers at the endpoint date.

```lean
PhilLib.PersonalIdentity.DelayedSplit.unique
  (x y : PhilLib.PersonalIdentity.DelayedSplit.Stage) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.PersonalIdentity.DelayedSplit.unique (x y : PhilLib.PersonalIdentity.DelayedSplit.Stage) : Prop
```

</details>

## PhilLib.Metaphysics.Qualities

[Source](../PhilLib/Metaphysics/Qualities.lean) · [Guide](MetaphysP2.md) · [PhilLib.Metaphysics.Qualities](Audit.md#phillibmetaphysicsqualities) · 14 entries

A bearer-quality relation and an equivalence of exact resemblance support bundle tests before and after taking resemblance classes.

[12 theorems in this module](Theorems.md#phillibmetaphysicsqualities)

### [`PhilLib.Qualities.Model`](../PhilLib/Metaphysics/Qualities.lean#L20)

`structure` · A bearer-quality incidence relation and a classification by exact resemblance.

```lean
PhilLib.Qualities.Model (D Q : Type) : Type
```

### [`PhilLib.Qualities.NoBare`](../PhilLib/Metaphysics/Qualities.lean#L25)

`def` · No admitted bearer lacks all qualities.

```lean
PhilLib.Qualities.NoBare {D Q : Type} (m : PhilLib.Qualities.Model D Q) : Prop
```

### [`PhilLib.Qualities.Particular`](../PhilLib/Metaphysics/Qualities.lean#L28)

`def` · Particularized qualities have at most one bearer within the model.

```lean
PhilLib.Qualities.Particular {D Q : Type} (m : PhilLib.Qualities.Model D Q) : Prop
```

### [`PhilLib.Qualities.Shared`](../PhilLib/Metaphysics/Qualities.lean#L32)

`def` · A quality is actually shared by distinct bearers.

```lean
PhilLib.Qualities.Shared {D Q : Type} (m : PhilLib.Qualities.Model D Q) : Prop
```

### [`PhilLib.Qualities.UniqueQuality`](../PhilLib/Metaphysics/Qualities.lean#L36)

`def` · Each exact quality has just one representative, as in a sparse universal model.

```lean
PhilLib.Qualities.UniqueQuality {D Q : Type} (m : PhilLib.Qualities.Model D Q) : Prop
```

### [`PhilLib.Qualities.CommonKind`](../PhilLib/Metaphysics/Qualities.lean#L40)

`def` · Distinct bearers have exactly resembling qualities, possibly the very same quality.

```lean
PhilLib.Qualities.CommonKind {D Q : Type} (m : PhilLib.Qualities.Model D Q) : Prop
```

### [`PhilLib.Qualities.BundleIdentity`](../PhilLib/Metaphysics/Qualities.lean#L44)

`def` · A bundle is individuated by its members. Multiplicities and order play no role.

```lean
PhilLib.Qualities.BundleIdentity {D Q : Type} (m : PhilLib.Qualities.Model D Q) : Prop
```

### [`PhilLib.Qualities.instantiates`](../PhilLib/Metaphysics/Qualities.lean#L48)

`def` · The bearer has a quality in the indicated exact resemblance class.

```lean
PhilLib.Qualities.instantiates {D Q : Type} (m : PhilLib.Qualities.Model D Q) (x : D)
  (c : Quotient m.exactResemblance) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Qualities.instantiates {D Q : Type} (m : PhilLib.Qualities.Model D Q) (x : D)
  (c : @Quotient Q (@PhilLib.Qualities.Model.exactResemblance D Q m)) : Prop
```

</details>

### [`PhilLib.Qualities.classes`](../PhilLib/Metaphysics/Qualities.lean#L52)

`def` · Replace individual qualities with their exact resemblance classes.

```lean
PhilLib.Qualities.classes {D Q : Type} (m : PhilLib.Qualities.Model D Q) :
  PhilLib.Qualities.Model D (Quotient m.exactResemblance)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Qualities.classes {D Q : Type} (m : PhilLib.Qualities.Model D Q) :
  PhilLib.Qualities.Model D (@Quotient Q (@PhilLib.Qualities.Model.exactResemblance D Q m))
```

</details>

### [`PhilLib.Qualities.qualitative`](../PhilLib/Metaphysics/Qualities.lean#L56)

`def` · Admissible tests concern exact kinds, regardless of their particular representatives.

```lean
PhilLib.Qualities.qualitative {D Q : Type} (m : PhilLib.Qualities.Model D Q) :
  PhilLib.Identity.Family D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Qualities.qualitative {D Q : Type} (m : PhilLib.Qualities.Model D Q) : PhilLib.Identity.Family D
```

</details>

### [`PhilLib.Qualities.QualitativePII`](../PhilLib/Metaphysics/Qualities.lean#L60)

`def` · The identity of indiscernibles for the exact-kind tests.

```lean
PhilLib.Qualities.QualitativePII {D Q : Type} (m : PhilLib.Qualities.Model D Q) : Prop
```

### [`PhilLib.Qualities.replicas`](../PhilLib/Metaphysics/Qualities.lean#L145)

`def` · Two bearers with distinct but exactly resembling tropes.

```lean
PhilLib.Qualities.replicas : PhilLib.Qualities.Model Bool Bool
```

### [`PhilLib.Qualities.contrasted`](../PhilLib/Metaphysics/Qualities.lean#L149)

`def` · Two bearers each with its own quality of a different kind.

```lean
PhilLib.Qualities.contrasted : PhilLib.Qualities.Model Bool Bool
```

### [`PhilLib.Qualities.sharedQuality`](../PhilLib/Metaphysics/Qualities.lean#L153)

`def` · Two bearers which share both qualities in the inventory.

```lean
PhilLib.Qualities.sharedQuality : PhilLib.Qualities.Model Bool Bool
```

## PhilLib.Metaphysics.RootedDescent

[Source](../PhilLib/Metaphysics/RootedDescent.lean) · [Guide](OntologyReview.md) · [PhilLib.Metaphysics.RootedDescent](Audit.md#phillibmetaphysicsrooteddescent) · 1 entries

Access to fundamental grounds and the stronger exclusion of endless descent.

[4 theorems in this module](Theorems.md#phillibmetaphysicsrooteddescent)

### [`PhilLib.Grounding.ladder`](../PhilLib/Metaphysics/RootedDescent.lean#L14)

`def` · The fundamental point grounds every positive rank. Higher positive
ranks ground lower positive ranks.

```lean
PhilLib.Grounding.ladder (x y : Nat) : Prop
```

## PhilLib.Metaphysics.StageGrowth

[Source](../PhilLib/Metaphysics/StageGrowth.lean) · [Guide](OntologyDepth.md) · [PhilLib.Metaphysics.StageGrowth](Audit.md#phillibmetaphysicsstagegrowth) · 4 entries

Stages along one history. Freshness, persistence and proper inclusion of the represented ranges are distinct demands.

[5 theorems in this module](Theorems.md#phillibmetaphysicsstagegrowth)

### [`PhilLib.TemporalOntology.Fresh`](../PhilLib/Metaphysics/StageGrowth.lean#L17)

`def` · GB1. At each stage some entity has never existed before.

```lean
PhilLib.TemporalOntology.Fresh {T D : Type} (r : PhilLib.Relation T)
  (m : PhilLib.Inventory.Model T D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.TemporalOntology.Fresh {T D : Type} (r : PhilLib.Relation T) (m : PhilLib.Inventory.Model T D) : Prop
```

</details>

### [`PhilLib.TemporalOntology.ProperGrowth`](../PhilLib/Metaphysics/StageGrowth.lean#L21)

`def` · Pairwise proper inclusion plus nonemptiness, including at the first stage.

```lean
PhilLib.TemporalOntology.ProperGrowth {T D : Type} (r : PhilLib.Relation T)
  (m : PhilLib.Inventory.Model T D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.TemporalOntology.ProperGrowth {T D : Type} (r : PhilLib.Relation T) (m : PhilLib.Inventory.Model T D) :
  Prop
```

</details>

### [`PhilLib.TemporalOntology.beforeLimit`](../PhilLib/Metaphysics/StageGrowth.lean#L52)

`def` · Every natural stage precedes the limit, represented by none.

```lean
PhilLib.TemporalOntology.beforeLimit : PhilLib.Relation (Option Nat)
```

### [`PhilLib.TemporalOntology.atLimit`](../PhilLib/Metaphysics/StageGrowth.lean#L58)

`def` · At finite stage n the occupants are 0 through n. All exist at the limit.

```lean
PhilLib.TemporalOntology.atLimit : PhilLib.Inventory.Model (Option Nat) Nat
```

## PhilLib.Metaphysics.Substance

[Source](../PhilLib/Metaphysics/Substance.lean) · [Guide](MetaphysicsCompletion.md) · [PhilLib.Metaphysics.Substance](Audit.md#phillibmetaphysicssubstance) · 12 entries

A history assigns a bearer and a date to each record. A same-kind criterion is tested separately from qualitative profiles.

[10 theorems in this module](Theorems.md#phillibmetaphysicssubstance)

### [`PhilLib.Substance.History`](../PhilLib/Metaphysics/Substance.lean#L21)

`structure` · One record per bearer and date at most. Each sortal criterion relates
only instances of that sortal and never joins different bearers.

```lean
PhilLib.Substance.History (S B T K Q : Type) : Type
```

### [`PhilLib.Substance.SomeSortal`](../PhilLib/Metaphysics/Substance.lean#L31)

`def` · Every pair of records of the same bearer passes some sortal criterion.

```lean
PhilLib.Substance.SomeSortal {S B T K Q : Type} (m : PhilLib.Substance.History S B T K Q) : Prop
```

### [`PhilLib.Substance.AllSortals`](../PhilLib/Metaphysics/Substance.lean#L36)

`def` · Every sortal applying at one record must reidentify its bearer at
every other record of that bearer.

```lean
PhilLib.Substance.AllSortals {S B T K Q : Type} (m : PhilLib.Substance.History S B T K Q) : Prop
```

### [`PhilLib.Substance.Classified`](../PhilLib/Metaphysics/Substance.lean#L40)

`def` · Each record falls under at least one of the supplied sortals.

```lean
PhilLib.Substance.Classified {S B T K Q : Type} (m : PhilLib.Substance.History S B T K Q) : Prop
```

### [`PhilLib.Substance.Stable`](../PhilLib/Metaphysics/Substance.lean#L43)

`def` · Sortal membership remains fixed throughout each represented career.

```lean
PhilLib.Substance.Stable {S B T K Q : Type} (m : PhilLib.Substance.History S B T K Q) : Prop
```

### [`PhilLib.Substance.Complete`](../PhilLib/Metaphysics/Substance.lean#L46)

`def` · No missed link between two manifestations of the same bearer under the same kind.

```lean
PhilLib.Substance.Complete {S B T K Q : Type} (m : PhilLib.Substance.History S B T K Q) : Prop
```

### [`PhilLib.Substance.Phase`](../PhilLib/Metaphysics/Substance.lean#L50)

`def` · A sortal can cease to apply despite continuity of the bearer.

```lean
PhilLib.Substance.Phase {S B T K Q : Type} (m : PhilLib.Substance.History S B T K Q) : Prop
```

### [`PhilLib.Substance.careers`](../PhilLib/Metaphysics/Substance.lean#L95)

`def` · Two dates and two enduring bearers. The first coordinate is the date.
The first sortal applies always. The optional phase sortal applies only at the first date.

```lean
PhilLib.Substance.careers {Q : Type} (phase : Bool) (f : Bool × Bool → Q → Prop) :
  PhilLib.Substance.History (Bool × Bool) Bool Bool Bool Q
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Substance.careers {Q : Type} (phase : Bool) (f : Prod Bool Bool → Q → Prop) :
  PhilLib.Substance.History (Prod Bool Bool) Bool Bool Bool Q
```

</details>

### [`PhilLib.Substance.Unchanging`](../PhilLib/Metaphysics/Substance.lean#L131)

`def` · A test of qualitative constancy across all records of the same bearer.

```lean
PhilLib.Substance.Unchanging {S B T K Q : Type} (m : PhilLib.Substance.History S B T K Q) : Prop
```

### [`PhilLib.Substance.ByProfile`](../PhilLib/Metaphysics/Substance.lean#L134)

`def` · A test of reidentification by qualitative profile alone.

```lean
PhilLib.Substance.ByProfile {S B T K Q : Type} (m : PhilLib.Substance.History S B T K Q) : Prop
```

### [`PhilLib.Substance.ProfileCriterion`](../PhilLib/Metaphysics/Substance.lean#L137)

`def` · Equality of qualitative inventories is both necessary and sufficient for persistence.

```lean
PhilLib.Substance.ProfileCriterion {S B T K Q : Type}
  (m : PhilLib.Substance.History S B T K Q) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Substance.ProfileCriterion {S B T K Q : Type} (m : PhilLib.Substance.History S B T K Q) : Prop
```

</details>

### [`PhilLib.Substance.bundles`](../PhilLib/Metaphysics/Substance.lean#L148)

`def` · Read each stage as the bearer of a bundle of its then current qualities.

```lean
PhilLib.Substance.bundles {S B T K Q : Type} (m : PhilLib.Substance.History S B T K Q) :
  PhilLib.Qualities.Model S Q
```

## PhilLib.Metaphysics.TemporalOntology

[Source](../PhilLib/Metaphysics/TemporalOntology.lean) · [Guide](MetaphysicsCompletion.md) · [PhilLib.Metaphysics.TemporalOntology](Audit.md#phillibmetaphysicstemporalontology) · 8 entries

Only temporal individuals are represented. A time of location is distinguished from membership in the unrestricted inventory at a date.

[10 theorems in this module](Theorems.md#phillibmetaphysicstemporalontology)

### [`PhilLib.TemporalOntology.Presentism`](../PhilLib/Metaphysics/TemporalOntology.lean#L19)

`def` · Only what is located at a date counts at that date.

```lean
PhilLib.TemporalOntology.Presentism {T D : Type} (m : PhilLib.Inventory.Model T D) : Prop
```

### [`PhilLib.TemporalOntology.Eternalism`](../PhilLib/Metaphysics/TemporalOntology.lean#L22)

`def` · Every date counts the occupants of all dates.

```lean
PhilLib.TemporalOntology.Eternalism {T D : Type} (m : PhilLib.Inventory.Model T D) : Prop
```

### [`PhilLib.TemporalOntology.Growing`](../PhilLib/Metaphysics/TemporalOntology.lean#L25)

`def` · Count an individual at a date precisely when it occurs then or occurred earlier.

```lean
PhilLib.TemporalOntology.Growing {T D : Type} (r : PhilLib.Relation T)
  (m : PhilLib.Inventory.Model T D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.TemporalOntology.Growing {T D : Type} (r : PhilLib.Relation T) (m : PhilLib.Inventory.Model T D) : Prop
```

</details>

### [`PhilLib.TemporalOntology.accumulate`](../PhilLib/Metaphysics/TemporalOntology.lean#L29)

`def` · The growing inventory generated by time-indexed location.

```lean
PhilLib.TemporalOntology.accumulate {T D : Type} (r : PhilLib.Relation T)
  (e : PhilLib.Quantified.Domain T D) : PhilLib.Inventory.Model T D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.TemporalOntology.accumulate {T D : Type} (r : PhilLib.Relation T) (e : PhilLib.Quantified.Domain T D) :
  PhilLib.Inventory.Model T D
```

</details>

### [`PhilLib.TemporalOntology.Tensed`](../PhilLib/Metaphysics/TemporalOntology.lean#L37)

`def` · A past or future occurrence with a witness drawn inside the tense operator.
The relation points from the evaluation date to the date of predication.

```lean
PhilLib.TemporalOntology.Tensed {T D : Type} (r : PhilLib.Relation T)
  (m : PhilLib.Inventory.Model T D) (t : T) (p : PhilLib.Quantified.Domain T D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.TemporalOntology.Tensed {T D : Type} (r : PhilLib.Relation T) (m : PhilLib.Inventory.Model T D) (t : T)
  (p : PhilLib.Quantified.Domain T D) : Prop
```

</details>

### [`PhilLib.TemporalOntology.Witness`](../PhilLib/Metaphysics/TemporalOntology.lean#L41)

`def` · An individual counted at the evaluation date witnesses the tensed claim.

```lean
PhilLib.TemporalOntology.Witness {T D : Type} (r : PhilLib.Relation T)
  (m : PhilLib.Inventory.Model T D) (t : T) (p : PhilLib.Quantified.Domain T D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.TemporalOntology.Witness {T D : Type} (r : PhilLib.Relation T) (m : PhilLib.Inventory.Model T D) (t : T)
  (p : PhilLib.Quantified.Domain T D) : Prop
```

</details>

### [`PhilLib.TemporalOntology.Turnover`](../PhilLib/Metaphysics/TemporalOntology.lean#L109)

`def` · Two dates with a different individual located exclusively at each.

```lean
PhilLib.TemporalOntology.Turnover (m : PhilLib.Inventory.Model Bool Bool) : Prop
```

### [`PhilLib.TemporalOntology.earlier`](../PhilLib/Metaphysics/TemporalOntology.lean#L112)

`def` · The pair of dates is ordered from false to true.

```lean
PhilLib.TemporalOntology.earlier : PhilLib.Relation Bool
```

## PhilLib.Metaphysics.Theseus

[Source](../PhilLib/Metaphysics/Theseus.lean) · [Guide](CaseFidelity.md) · [PhilLib.Metaphysics.Theseus](Audit.md#phillibmetaphysicstheseus) · 13 entries

Finite sequences of plank replacements with optional reassembly and competing constraints on identity through time.

[11 theorems in this module](Theorems.md#phillibmetaphysicstheseus)

### [`PhilLib.Theseus.Plank`](../PhilLib/Metaphysics/Theseus.lean#L24)

`inductive` · Each slot has two distinct plank tokens, its initial timber and its replacement.

```lean
PhilLib.Theseus.Plank (n : Nat) : Type
```

### [`PhilLib.Theseus.Stage`](../PhilLib/Metaphysics/Theseus.lean#L31)

`inductive` · The service stages count completed repairs. Only the extended history admits
a reconstructed stage. The flag leaves every service stage unchanged.

```lean
PhilLib.Theseus.Stage (n : Nat) (rebuild : Bool) : Type
```

### [`PhilLib.Theseus.start`](../PhilLib/Metaphysics/Theseus.lean#L38)

`def` · The stage before any work starts.

```lean
PhilLib.Theseus.start (n : Nat) (b : Bool) : PhilLib.Theseus.Stage n b
```

### [`PhilLib.Theseus.finish`](../PhilLib/Metaphysics/Theseus.lean#L41)

`def` · The stage in service after the last visit to the yard.

```lean
PhilLib.Theseus.finish (n : Nat) (b : Bool) : PhilLib.Theseus.Stage n b
```

### [`PhilLib.Theseus.date`](../PhilLib/Metaphysics/Theseus.lean#L44)

`def` · The second hull is observed alongside the fully repaired vessel.

```lean
PhilLib.Theseus.date {n : Nat} {b : Bool} : PhilLib.Theseus.Stage n b → Nat
```

### [`PhilLib.Theseus.inventory`](../PhilLib/Metaphysics/Theseus.lean#L49)

`def` · After t visits, slots numbered below t contain fresh timber.

```lean
PhilLib.Theseus.inventory {n : Nat} (t : Nat) (i : Fin n) : PhilLib.Theseus.Plank n
```

### [`PhilLib.Theseus.removed`](../PhilLib/Metaphysics/Theseus.lean#L53)

`def` · Save the actual occupant of each slot immediately before replacing it.

```lean
PhilLib.Theseus.removed {n : Nat} (i : Fin n) : PhilLib.Theseus.Plank n
```

### [`PhilLib.Theseus.hull`](../PhilLib/Metaphysics/Theseus.lean#L56)

`def` · The builder reinstalls each saved token in its previous slot.

```lean
PhilLib.Theseus.hull {n : Nat} {b : Bool} :
  PhilLib.Theseus.Stage n b → Fin n → PhilLib.Theseus.Plank n
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Theseus.hull {n : Nat} {b : Bool} : PhilLib.Theseus.Stage n b → Fin n → PhilLib.Theseus.Plank n
```

</details>

### [`PhilLib.Theseus.Swap`](../PhilLib/Metaphysics/Theseus.lean#L61)

`def` · A swap replaces the indicated original and leaves every other slot intact.

```lean
PhilLib.Theseus.Swap {n : Nat} (before after : Fin n → PhilLib.Theseus.Plank n) (i : Fin n) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Theseus.Swap {n : Nat} (before after : Fin n → PhilLib.Theseus.Plank n) (i : Fin n) : Prop
```

</details>

### [`PhilLib.Theseus.Repair`](../PhilLib/Metaphysics/Theseus.lean#L79)

`def` · A direct link requires successive visits in the service history and the
corresponding change of planks. An unrelated assembly supplies no such link.

```lean
PhilLib.Theseus.Repair {n : Nat} {b : Bool} (x y : PhilLib.Theseus.Stage n b) : Prop
```

### [`PhilLib.Theseus.SameTimber`](../PhilLib/Metaphysics/Theseus.lean#L83)

`def` · Exact recovery of timber and order at a later date is a rival successor test.

```lean
PhilLib.Theseus.SameTimber {n : Nat} {b : Bool} (x y : PhilLib.Theseus.Stage n b) : Prop
```

### [`PhilLib.Theseus.timberLabel`](../PhilLib/Metaphysics/Theseus.lean#L118)

`def` · A label for the ordered inventory counts fresh slots. The saved planks
restore the inventory with count zero.

```lean
PhilLib.Theseus.timberLabel {n : Nat} {b : Bool} : PhilLib.Theseus.Stage n b → Nat
```

### [`PhilLib.Theseus.serviceLabel`](../PhilLib/Metaphysics/Theseus.lean#L165)

`def` · A second labeling gives every service stage one ship and any reconstruction another.

```lean
PhilLib.Theseus.serviceLabel {n : Nat} {b : Bool} : PhilLib.Theseus.Stage n b → Nat
```

## PhilLib.Metaphysics.Worlds

[Source](../PhilLib/Metaphysics/Worlds.lean) · [Guide](MetaphysicsCompletion.md) · [PhilLib.Metaphysics.Worlds](Audit.md#phillibmetaphysicsworlds) · 9 entries

Inhabited worlds are extensional by their individual members. A primitive tie and membership represent the connectedness and maximality conditions on concrete worlds.

[8 theorems in this module](Theorems.md#phillibmetaphysicsworlds)

### [`PhilLib.Worlds.Atlas`](../PhilLib/Metaphysics/Worlds.lean#L19)

`structure` · Extensional, inhabited worlds covering the selected stock of individuals.
The stock can omit fusions that cross worlds.

```lean
PhilLib.Worlds.Atlas (W D : Type) : Type
```

### [`PhilLib.Worlds.Connected`](../PhilLib/Metaphysics/Worlds.lean#L27)

`def` · Inhabitants sharing a world are spatiotemporally related.

```lean
PhilLib.Worlds.Connected {W D : Type} (a : PhilLib.Worlds.Atlas W D) : Prop
```

### [`PhilLib.Worlds.Maximal`](../PhilLib/Metaphysics/Worlds.lean#L31)

`def` · No inhabitant bears the tie to an outsider.

```lean
PhilLib.Worlds.Maximal {W D : Type} (a : PhilLib.Worlds.Atlas W D) : Prop
```

### [`PhilLib.Worlds.Mates`](../PhilLib/Metaphysics/Worlds.lean#L35)

`def` · Two inhabitants share some world.

```lean
PhilLib.Worlds.Mates {W D : Type} (a : PhilLib.Worlds.Atlas W D) : PhilLib.Relation D
```

### [`PhilLib.Worlds.Bound`](../PhilLib/Metaphysics/Worlds.lean#L39)

`def` · Any individual in the modeled stock belongs to at most one world.

```lean
PhilLib.Worlds.Bound {W D : Type} (a : PhilLib.Worlds.Atlas W D) : Prop
```

### [`PhilLib.Worlds.Concrete`](../PhilLib/Metaphysics/Worlds.lean#L43)

`def` · The connectedness and maximality conditions on concrete worlds.

```lean
PhilLib.Worlds.Concrete {W D : Type} (a : PhilLib.Worlds.Atlas W D) : Prop
```

### [`PhilLib.Worlds.Isolated`](../PhilLib/Metaphysics/Worlds.lean#L46)

`def` · Distinct worlds have no tie between their inhabitants.

```lean
PhilLib.Worlds.Isolated {W D : Type} (a : PhilLib.Worlds.Atlas W D) : Prop
```

### [`PhilLib.Worlds.actualFor`](../PhilLib/Metaphysics/Worlds.lean#L104)

`def` · Actuality of an individual relative to a context is membership
at the world containing the speaker.

```lean
PhilLib.Worlds.actualFor {W D : Type} (a : PhilLib.Worlds.Atlas W D) (speaker x : D) : Prop
```

### [`PhilLib.Worlds.singles`](../PhilLib/Metaphysics/Worlds.lean#L123)

`def` · A two-world atlas with singleton worlds and an independently chosen tie.

```lean
PhilLib.Worlds.singles (r : PhilLib.Relation Bool) : PhilLib.Worlds.Atlas Bool Bool
```

## PhilLib.Mind.ChineseRoom

[Source](../PhilLib/Mind/ChineseRoom.lean) · [Guide](CaseFidelity.md) · [PhilLib.Mind.ChineseRoom](Audit.md#phillibmindchineseroom) · 19 entries

Formal execution, two restaurant stories and the attribution of understanding to an operator or a whole system.

[7 theorems in this module](Theorems.md#phillibmindchineseroom)

### [`PhilLib.ChineseRoom.Story`](../PhilLib/Mind/ChineseRoom.lean#L18)

`inductive` · The two restaurant stories as distinguished by the reader.

```lean
PhilLib.ChineseRoom.Story : Type
```

### [`PhilLib.ChineseRoom.Mark`](../PhilLib/Mind/ChineseRoom.lean#L23)

`inductive` · Two shapes available to the operator without any translation manual.

```lean
PhilLib.ChineseRoom.Mark : Type
```

### [`PhilLib.ChineseRoom.Packet`](../PhilLib/Mind/ChineseRoom.lean#L28)

`inductive` · Input batches distinguished by their formal appearance.

```lean
PhilLib.ChineseRoom.Packet : Type
```

### [`PhilLib.ChineseRoom.Register`](../PhilLib/Mind/ChineseRoom.lean#L34)

`inductive` · The script opens a file. A story can then supply its mark.

```lean
PhilLib.ChineseRoom.Register : Type
```

### [`PhilLib.ChineseRoom.Program`](../PhilLib/Mind/ChineseRoom.lean#L40)

`structure` · The formal instructions for updating a register and emitting marks.

```lean
PhilLib.ChineseRoom.Program : Type
```

### [`PhilLib.ChineseRoom.rules`](../PhilLib/Mind/ChineseRoom.lean#L46)

`def` · A shape rule for the examples. The question retrieves the opposite
mark from a filed story. Other packets produce no answer.

```lean
PhilLib.ChineseRoom.rules : PhilLib.ChineseRoom.Program
```

### [`PhilLib.ChineseRoom.Realizes`](../PhilLib/Mind/ChineseRoom.lean#L57)

`def` · Rule compliance checks both operations even off the tested input paths.

```lean
PhilLib.ChineseRoom.Realizes (p : PhilLib.ChineseRoom.Program) : Prop
```

### [`PhilLib.ChineseRoom.Storage`](../PhilLib/Mind/ChineseRoom.lean#L61)

`inductive` · The operator consults external records or has memorized them.

```lean
PhilLib.ChineseRoom.Storage : Type
```

### [`PhilLib.ChineseRoom.device`](../PhilLib/Mind/ChineseRoom.lean#L67)

`def` · Both locations use the same program. Its abstract state omits the
storage location and retains the current register.

```lean
PhilLib.ChineseRoom.device (p : PhilLib.ChineseRoom.Program) :
  PhilLib.Machine.Implementation (PhilLib.ChineseRoom.Storage × PhilLib.ChineseRoom.Register)
    PhilLib.ChineseRoom.Packet (Option PhilLib.ChineseRoom.Mark) PhilLib.ChineseRoom.Register
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ChineseRoom.device (p : PhilLib.ChineseRoom.Program) :
  PhilLib.Machine.Implementation (Prod PhilLib.ChineseRoom.Storage PhilLib.ChineseRoom.Register)
    PhilLib.ChineseRoom.Packet (Option PhilLib.ChineseRoom.Mark) PhilLib.ChineseRoom.Register
```

</details>

### [`PhilLib.ChineseRoom.batches`](../PhilLib/Mind/ChineseRoom.lean#L82)

`def` · A script, one of two coded stories and the question whether the man ate.

```lean
PhilLib.ChineseRoom.batches (s : PhilLib.ChineseRoom.Story) : List PhilLib.ChineseRoom.Packet
```

### [`PhilLib.ChineseRoom.answer`](../PhilLib/Mind/ChineseRoom.lean#L87)

`def` · The reader expects a negative reply for the burned hamburger and an
affirmative reply for the generous tip. The marks encode these answers.

```lean
PhilLib.ChineseRoom.answer : PhilLib.ChineseRoom.Story → PhilLib.ChineseRoom.Mark
```

### [`PhilLib.ChineseRoom.Passes`](../PhilLib/Mind/ChineseRoom.lean#L92)

`def` · Each run starts empty. Only the question should elicit an answer.

```lean
PhilLib.ChineseRoom.Passes (p : PhilLib.ChineseRoom.Program) : Prop
```

### [`PhilLib.ChineseRoom.shortcut`](../PhilLib/Mind/ChineseRoom.lean#L103)

`def` · A shortcut files any story even if no script has arrived.

```lean
PhilLib.ChineseRoom.shortcut : PhilLib.ChineseRoom.Program
```

### [`PhilLib.ChineseRoom.Bearer`](../PhilLib/Mind/ChineseRoom.lean#L124)

`inductive` · Two candidates for literal understanding of the Chinese stories.

```lean
PhilLib.ChineseRoom.Bearer : Type
```

### [`PhilLib.ChineseRoom.Attribution`](../PhilLib/Mind/ChineseRoom.lean#L130)

`abbrev` · A proposed attribution can depend on the instructions, the location
of the records and which candidate is under consideration.

```lean
PhilLib.ChineseRoom.Attribution : Type
```

### [`PhilLib.ChineseRoom.Ignorant`](../PhilLib/Mind/ChineseRoom.lean#L134)

`def` · In Searle's example the operator understands no Chinese even after
memorizing the materials.

```lean
PhilLib.ChineseRoom.Ignorant (a : PhilLib.ChineseRoom.Attribution) : Prop
```

### [`PhilLib.ChineseRoom.Suffices`](../PhilLib/Mind/ChineseRoom.lean#L138)

`def` · Executing the specified instructions suffices for the selected bearer
to understand the Chinese stories at either location.

```lean
PhilLib.ChineseRoom.Suffices (b : PhilLib.ChineseRoom.Bearer)
  (a : PhilLib.ChineseRoom.Attribution) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.ChineseRoom.Suffices (b : PhilLib.ChineseRoom.Bearer) (a : PhilLib.ChineseRoom.Attribution) : Prop
```

</details>

### [`PhilLib.ChineseRoom.Transfer`](../PhilLib/Mind/ChineseRoom.lean#L143)

`def` · The contested inference in Searle's response to reply I. Once everything
is internalized, understanding by the system would require it of the operator.

```lean
PhilLib.ChineseRoom.Transfer (a : PhilLib.ChineseRoom.Attribution) : Prop
```

### [`PhilLib.ChineseRoom.systems`](../PhilLib/Mind/ChineseRoom.lean#L158)

`def` · A systems reading attributes understanding only to a compliant whole,
even when its symbols and instructions reside in the operator's memory.

```lean
PhilLib.ChineseRoom.systems : PhilLib.ChineseRoom.Attribution
```

## PhilLib.Mind.CoCauses

[Source](../PhilLib/Mind/CoCauses.lean) · [Guide](OntologyReview.md) · [PhilLib.Mind.CoCauses](Audit.md#phillibmindcocauses) · 1 entries

Permitting selected pairs of sufficient causes while preserving causal closure for a single effect.

[4 theorems in this module](Theorems.md#phillibmindcocauses)

### [`PhilLib.Exclusion.Defeasible`](../PhilLib/Mind/CoCauses.lean#L16)

`def` · A permitted pair is allowed to be sufficient together for this effect.
Only pairs of different causes affect the criterion.

```lean
PhilLib.Exclusion.Defeasible {K : Type} (permit : K → K → Prop)
  (e : PhilLib.Exclusion.Episode K) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Exclusion.Defeasible {K : Type} (permit : K → K → Prop) (e : PhilLib.Exclusion.Episode K) : Prop
```

</details>

## PhilLib.Mind.Elimination

[Source](../PhilLib/Mind/Elimination.lean) · [Guide](Empirical.md) · [PhilLib.Mind.Elimination](Audit.md#phillibmindelimination) · 7 entries

Compare failed descriptive theories, indeterminate reference and local identification with a successor vocabulary.

[6 theorems in this module](Theorems.md#phillibmindelimination)

### [`PhilLib.FolkTheory.Theory`](../PhilLib/Mind/Elimination.lean#L17)

`structure` · Each assignment of a referent to every term is tested on the whole
theory. The replacement vocabulary picks out some possible referents.

```lean
PhilLib.FolkTheory.Theory (N D : Type) : Type
```

### [`PhilLib.FolkTheory.Successful`](../PhilLib/Mind/Elimination.lean#L22)

`def` · The constraints have a simultaneous realization.

```lean
PhilLib.FolkTheory.Successful {N D : Type} (t : PhilLib.FolkTheory.Theory N D) : Prop
```

### [`PhilLib.FolkTheory.Denotes`](../PhilLib/Mind/Elimination.lean#L26)

`def` · At the given term, all realizations select the same object and at
least one realization exists.

```lean
PhilLib.FolkTheory.Denotes {N D : Type} (n : N) (t : PhilLib.FolkTheory.Theory N D) (d : D) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FolkTheory.Denotes {N D : Type} (n : N) (t : PhilLib.FolkTheory.Theory N D) (d : D) : Prop
```

</details>

### [`PhilLib.FolkTheory.Refers`](../PhilLib/Mind/Elimination.lean#L30)

`def` · A determinate referent for a term.

```lean
PhilLib.FolkTheory.Refers {N D : Type} (n : N) (t : PhilLib.FolkTheory.Theory N D) : Prop
```

### [`PhilLib.FolkTheory.Reduced`](../PhilLib/Mind/Elimination.lean#L33)

`def` · Local identification with a kind in a successor theory.

```lean
PhilLib.FolkTheory.Reduced {N D : Type} (n : N) (t : PhilLib.FolkTheory.Theory N D) : Prop
```

### [`PhilLib.FolkTheory.Failed`](../PhilLib/Mind/Elimination.lean#L36)

`def` · A strong eliminative diagnosis of a failed descriptive theory.

```lean
PhilLib.FolkTheory.Failed {N D : Type} (t : PhilLib.FolkTheory.Theory N D) : Prop
```

### [`PhilLib.FolkTheory.fixed`](../PhilLib/Mind/Elimination.lean#L67)

`def` · A uniquely fixed referent, with recognition of that kind left open.

```lean
PhilLib.FolkTheory.fixed (recognized : Prop) : PhilLib.FolkTheory.Theory Unit Bool
```

## PhilLib.Mind.Exclusion

[Source](../PhilLib/Mind/Exclusion.lean) · [Guide](Empirical.md) · [PhilLib.Mind.Exclusion](Audit.md#phillibmindexclusion) · 8 entries

Sufficient causes of a single physical effect and one proposed sufficient kind across cases.

[6 theorems in this module](Theorems.md#phillibmindexclusion)

### [`PhilLib.Exclusion.Episode`](../PhilLib/Mind/Exclusion.lean#L17)

`structure` · Classifications of sufficient causes of one physical effect. A cause
can fall under more than one classification.

```lean
PhilLib.Exclusion.Episode (K : Type) : Type
```

### [`PhilLib.Exclusion.Closed`](../PhilLib/Mind/Exclusion.lean#L23)

`def` · A physical sufficient cause for the effect.

```lean
PhilLib.Exclusion.Closed {K : Type} (e : PhilLib.Exclusion.Episode K) : Prop
```

### [`PhilLib.Exclusion.Efficacious`](../PhilLib/Mind/Exclusion.lean#L26)

`def` · Some mental item is itself sufficient for the effect.

```lean
PhilLib.Exclusion.Efficacious {K : Type} (e : PhilLib.Exclusion.Episode K) : Prop
```

### [`PhilLib.Exclusion.Distinct`](../PhilLib/Mind/Exclusion.lean#L29)

`def` · Some sufficient mental cause is nonphysical.

```lean
PhilLib.Exclusion.Distinct {K : Type} (e : PhilLib.Exclusion.Episode K) : Prop
```

### [`PhilLib.Exclusion.Exclusive`](../PhilLib/Mind/Exclusion.lean#L33)

`def` · No two distinct sufficient causes are allowed at this grain.

```lean
PhilLib.Exclusion.Exclusive {K : Type} (e : PhilLib.Exclusion.Episode K) : Prop
```

### [`PhilLib.Exclusion.Family`](../PhilLib/Mind/Exclusion.lean#L72)

`structure` · One physical sufficient cause is selected in each case.

```lean
PhilLib.Exclusion.Family (S K : Type) : Type
```

### [`PhilLib.Exclusion.Uniform`](../PhilLib/Mind/Exclusion.lean#L79)

`def` · For each case, the same proposed mental kind is sufficient throughout
the entire family.

```lean
PhilLib.Exclusion.Uniform {K S : Type} (m : PhilLib.Exclusion.Family S K) : Prop
```

### [`PhilLib.Exclusion.substrates`](../PhilLib/Mind/Exclusion.lean#L92)

`def` · Each implementation of one abstract role produces the same output
by its own physical state. Sufficiency is indexed by that state.

```lean
PhilLib.Exclusion.substrates : PhilLib.Exclusion.Family Bool (Bool × Bool)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Exclusion.substrates : PhilLib.Exclusion.Family Bool (Prod Bool Bool)
```

</details>

## PhilLib.Mind.Global

[Source](../PhilLib/Mind/Global.lean) · [Guide](Bridges.md) · [PhilLib.Mind.Global](Audit.md#phillibmindglobal) · 14 entries

Worlds share individuals with unary physical and mental profiles. Global comparisons use fixed labels, every physical matching, one joint matching or separate matchings. Small Boolean models separate the tests.

[13 theorems in this module](Theorems.md#phillibmindglobal)

### [`PhilLib.Supervenience.Global`](../PhilLib/Mind/Global.lean#L19)

`def` · Worlds with identical physical distributions at fixed labels agree mentally.

```lean
PhilLib.Supervenience.Global {W I P M : Type} (physical : W → I → P) (mental : W → I → M) : Prop
```

### [`PhilLib.Supervenience.Permutation`](../PhilLib/Mind/Global.lean#L23)

`def` · A relabeling of the common individual domain.

```lean
PhilLib.Supervenience.Permutation {I : Type} (f : I → I) : Prop
```

### [`PhilLib.Supervenience.Isomorphic`](../PhilLib/Mind/Global.lean#L27)

`def` · Every physical isomorphism preserves mental values under that very mapping.

```lean
PhilLib.Supervenience.Isomorphic {W I P M : Type} (physical : W → I → P) (mental : W → I → M) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Supervenience.Isomorphic {W I P M : Type} (physical : W → I → P) (mental : W → I → M) : Prop
```

</details>

### [`PhilLib.Supervenience.Match`](../PhilLib/Mind/Global.lean#L32)

`def` · The two worlds agree up to some permutation of individual labels.

```lean
PhilLib.Supervenience.Match {W I P : Type} (p : W → I → P) (w v : W) : Prop
```

### [`PhilLib.Supervenience.Intermediate`](../PhilLib/Mind/Global.lean#L36)

`def` · Physically matching worlds admit at least one shared physical and mental matching.

```lean
PhilLib.Supervenience.Intermediate {W I P M : Type} (p : W → I → P) (m : W → I → M) : Prop
```

### [`PhilLib.Supervenience.WeakGlobal`](../PhilLib/Mind/Global.lean#L40)

`def` · A mental matching may use a different permutation from the physical one.

```lean
PhilLib.Supervenience.WeakGlobal {W I P M : Type} (p : W → I → P) (m : W → I → M) : Prop
```

### [`PhilLib.Supervenience.Profile`](../PhilLib/Mind/Global.lean#L95)

`abbrev` · Binary profiles make the strictness and independence witnesses share one carrier.

```lean
PhilLib.Supervenience.Profile : Type
```

### [`PhilLib.Supervenience.Profile.individual`](../PhilLib/Mind/Global.lean#L100)

`def` · Compare each individual across all worlds and individuals.

```lean
PhilLib.Supervenience.Profile.individual (s : PhilLib.Supervenience.Profile) : Prop
```

### [`PhilLib.Supervenience.Profile.invariant`](../PhilLib/Mind/Global.lean#L102)

`def` · Every physically admissible matching must preserve mental profiles.

```lean
PhilLib.Supervenience.Profile.invariant (s : PhilLib.Supervenience.Profile) : Prop
```

### [`PhilLib.Supervenience.Profile.within`](../PhilLib/Mind/Global.lean#L104)

`def` · Compare individual profiles within each world.

```lean
PhilLib.Supervenience.Profile.within (s : PhilLib.Supervenience.Profile) : Prop
```

### [`PhilLib.Supervenience.Profile.fixed`](../PhilLib/Mind/Global.lean#L106)

`def` · Compare whole profiles while keeping individual labels fixed.

```lean
PhilLib.Supervenience.Profile.fixed (s : PhilLib.Supervenience.Profile) : Prop
```

### [`PhilLib.Supervenience.Profile.joint`](../PhilLib/Mind/Global.lean#L108)

`def` · Require both within-world and fixed-label global supervenience.

```lean
PhilLib.Supervenience.Profile.joint (s : PhilLib.Supervenience.Profile) : Prop
```

### [`PhilLib.Supervenience.Profile.shared`](../PhilLib/Mind/Global.lean#L110)

`def` · Require the existence of a matching that preserves both kinds of profile when physical matching is possible.

```lean
PhilLib.Supervenience.Profile.shared (s : PhilLib.Supervenience.Profile) : Prop
```

### [`PhilLib.Supervenience.Profile.separate`](../PhilLib/Mind/Global.lean#L112)

`def` · Allow distinct physical and mental matchings of whole worlds.

```lean
PhilLib.Supervenience.Profile.separate (s : PhilLib.Supervenience.Profile) : Prop
```

## PhilLib.Mind.Identity

[Source](../PhilLib/Mind/Identity.lean) · [Guide](Empirical.md) · [PhilLib.Mind.Identity](Audit.md#phillibmindidentity) · 13 entries

Distinguish particular bearers, instantiated property kinds and sufficient physical realizers.

[15 theorems in this module](Theorems.md#phillibmindidentity)

### [`PhilLib.MindBody.Inventory`](../PhilLib/Mind/Identity.lean#L19)

`structure` · An inventory of subjects and their properties. Every physical property
has only physical bearers. Mental subjects have some mental property.

```lean
PhilLib.MindBody.Inventory (D K : Type) : Type
```

### [`PhilLib.MindBody.Subject`](../PhilLib/Mind/Identity.lean#L27)

`def` · A bearer of at least one mental property.

```lean
PhilLib.MindBody.Subject {D K : Type} (m : PhilLib.MindBody.Inventory D K) (x : D) : Prop
```

### [`PhilLib.MindBody.Token`](../PhilLib/Mind/Identity.lean#L30)

`def` · Every mental subject is a physical particular.

```lean
PhilLib.MindBody.Token {D K : Type} (m : PhilLib.MindBody.Inventory D K) : Prop
```

### [`PhilLib.MindBody.Identity`](../PhilLib/Mind/Identity.lean#L33)

`def` · Every instantiated mental property is itself physical.

```lean
PhilLib.MindBody.Identity {D K : Type} (m : PhilLib.MindBody.Inventory D K) : Prop
```

### [`PhilLib.MindBody.Realized`](../PhilLib/Mind/Identity.lean#L38)

`def` · Every mental instance has a physical property locally sufficient
for the mental property throughout this inventory.

```lean
PhilLib.MindBody.Realized {D K : Type} (m : PhilLib.MindBody.Inventory D K) : Prop
```

### [`PhilLib.MindBody.SubstanceDual`](../PhilLib/Mind/Identity.lean#L43)

`def` · A nonphysical subject alongside a material particular.

```lean
PhilLib.MindBody.SubstanceDual {D K : Type} (m : PhilLib.MindBody.Inventory D K) : Prop
```

### [`PhilLib.MindBody.PropertyDual`](../PhilLib/Mind/Identity.lean#L47)

`def` · Both a nonphysical mental property and a physical property occur.

```lean
PhilLib.MindBody.PropertyDual {D K : Type} (m : PhilLib.MindBody.Inventory D K) : Prop
```

### [`PhilLib.MindBody.coinstantiated`](../PhilLib/Mind/Identity.lean#L84)

`def` · Two distinct kinds with a common bearer. Only the second kind is
listed as physical.

```lean
PhilLib.MindBody.coinstantiated : PhilLib.MindBody.Inventory Bool Bool
```

### [`PhilLib.MindBody.divided`](../PhilLib/Mind/Identity.lean#L90)

`def` · Distinct subjects receive distinct properties. Whether the mental
subject counts as material can vary.

```lean
PhilLib.MindBody.divided (also : Prop) : PhilLib.MindBody.Inventory Bool Bool
```

### [`PhilLib.MindBody.common`](../PhilLib/Mind/Identity.lean#L95)

`def` · A physical kind classified under both descriptions.

```lean
PhilLib.MindBody.common : PhilLib.MindBody.Inventory Bool Bool
```

### [`PhilLib.MindBody.duplicates`](../PhilLib/Mind/Identity.lean#L117)

`def` · Both subjects have the same physical kind. Only the second subject
has the mental kind. The carrier condition is met for both.

```lean
PhilLib.MindBody.duplicates : PhilLib.MindBody.Inventory Bool Bool
```

### [`PhilLib.MindBody.physicalProfile`](../PhilLib/Mind/Identity.lean#L122)

`def` · Agreement on instantiated physical kinds.

```lean
PhilLib.MindBody.physicalProfile {D K : Type} (m : PhilLib.MindBody.Inventory D K) (x : D)
  (p : K) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.MindBody.physicalProfile {D K : Type} (m : PhilLib.MindBody.Inventory D K) (x : D) (p : K) : Prop
```

</details>

### [`PhilLib.MindBody.mentalProfile`](../PhilLib/Mind/Identity.lean#L126)

`def` · Agreement on instantiated mental kinds.

```lean
PhilLib.MindBody.mentalProfile {D K : Type} (m : PhilLib.MindBody.Inventory D K) (x : D)
  (p : K) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.MindBody.mentalProfile {D K : Type} (m : PhilLib.MindBody.Inventory D K) (x : D) (p : K) : Prop
```

</details>

## PhilLib.Mind.JointReference

[Source](../PhilLib/Mind/JointReference.lean) · [Guide](OntologyDepth.md) · [PhilLib.Mind.JointReference](Audit.md#phillibmindjointreference) · 4 entries

Global assignment of reference compared to the values shared by all exact realizations of a theory.

[5 theorems in this module](Theorems.md#phillibmindjointreference)

### [`PhilLib.FolkTheory.UniqueRealization`](../PhilLib/Mind/JointReference.lean#L16)

`def` · A theory has precisely one simultaneous assignment.

```lean
PhilLib.FolkTheory.UniqueRealization {N D : Type} (t : PhilLib.FolkTheory.Theory N D) : Prop
```

### [`PhilLib.FolkTheory.JointDenotes`](../PhilLib/Mind/JointReference.lean#L20)

`def` · Under the joint policy only a unique realizing tuple can assign a denotation.

```lean
PhilLib.FolkTheory.JointDenotes {N D : Type} (n : N) (t : PhilLib.FolkTheory.Theory N D)
  (d : D) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FolkTheory.JointDenotes {N D : Type} (n : N) (t : PhilLib.FolkTheory.Theory N D) (d : D) : Prop
```

</details>

### [`PhilLib.FolkTheory.JointRefers`](../PhilLib/Mind/JointReference.lean#L24)

`def` · There is a value for the given term under the joint policy.

```lean
PhilLib.FolkTheory.JointRefers {N D : Type} (n : N) (t : PhilLib.FolkTheory.Theory N D) : Prop
```

### [`PhilLib.FolkTheory.partialTuple`](../PhilLib/Mind/JointReference.lean#L45)

`def` · A theory determining exactly the first component.

```lean
PhilLib.FolkTheory.partialTuple : PhilLib.FolkTheory.Theory Bool Bool
```

## PhilLib.Mind.Mary

[Source](../PhilLib/Mind/Mary.lean) · [Guide](CaseFidelity.md) · [PhilLib.Mind.Mary](Audit.md#phillibmindmary) · 11 entries

Acquired abilities, prior facts and first-person events in an informational reading of the knowledge argument.

[9 theorems in this module](Theorems.md#phillibmindmary)

### [`PhilLib.Mary.Skill`](../PhilLib/Mind/Mary.lean#L19)

`inductive` · Three abilities concerning the experience of seeing red.

```lean
PhilLib.Mary.Skill : Type
```

### [`PhilLib.Mary.Stage`](../PhilLib/Mind/Mary.lean#L25)

`structure` · Knowledge of true facts, capacities and exposure to color at one stage.

```lean
PhilLib.Mary.Stage (F : Type) : Type
```

### [`PhilLib.Mary.Episode`](../PhilLib/Mind/Mary.lean#L32)

`structure` · The prior predicate marks facts already obtaining. In the tomato model
these concern other people. The domain can also include new events. Physical classification is a separate input.

```lean
PhilLib.Mary.Episode (F : Type) : Type
```

### [`PhilLib.Mary.Gains`](../PhilLib/Mind/Mary.lean#L39)

`def` · The subject acquires a particular skill on release.

```lean
PhilLib.Mary.Gains {F : Type} (e : PhilLib.Mary.Episode F) (s : PhilLib.Mary.Skill) : Prop
```

### [`PhilLib.Mary.Release`](../PhilLib/Mind/Mary.lean#L43)

`def` · Common background for the comparisons. First exposure supplies all three
skills, earlier knowledge concerns existing facts and no knowledge is lost.

```lean
PhilLib.Mary.Release {F : Type} (e : PhilLib.Mary.Episode F) : Prop
```

### [`PhilLib.Mary.Complete`](../PhilLib/Mind/Mary.lean#L48)

`def` · Before release Mary knows every physical fact already in the inventory.

```lean
PhilLib.Mary.Complete {F : Type} (e : PhilLib.Mary.Episode F) : Prop
```

### [`PhilLib.Mary.Physicalism`](../PhilLib/Mind/Mary.lean#L52)

`def` · Jackson's informational thesis restricted to the represented facts.

```lean
PhilLib.Mary.Physicalism {F : Type} (e : PhilLib.Mary.Episode F) : Prop
```

### [`PhilLib.Mary.FactGain`](../PhilLib/Mind/Mary.lean#L55)

`def` · Mary gains factual knowledge, possibly about the new event itself.

```lean
PhilLib.Mary.FactGain {F : Type} (e : PhilLib.Mary.Episode F) : Prop
```

### [`PhilLib.Mary.PriorGain`](../PhilLib/Mind/Mary.lean#L58)

`def` · Mary learns a fact that was already true before release.

```lean
PhilLib.Mary.PriorGain {F : Type} (e : PhilLib.Mary.Episode F) : Prop
```

### [`PhilLib.Mary.Fact`](../PhilLib/Mind/Mary.lean#L82)

`inductive` · The retinal response and the look of red concern other people.
The last fact is the occurrence of Mary's own first sight of red.

```lean
PhilLib.Mary.Fact : Type
```

### [`PhilLib.Mary.tomato`](../PhilLib/Mind/Mary.lean#L90)

`def` · Seeing a ripe tomato. Mary knows the retinal fact throughout and the
appearance fact afterwards. We vary her prior knowledge of the appearance,
its physical classification and whether she registers the new event as a fact.

```lean
PhilLib.Mary.tomato (knewLook physicalLook registersEvent : Prop) :
  PhilLib.Mary.Episode PhilLib.Mary.Fact
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Mary.tomato (knewLook physicalLook registersEvent : Prop) : PhilLib.Mary.Episode PhilLib.Mary.Fact
```

</details>

## PhilLib.Mind.RealizationLaws

[Source](../PhilLib/Mind/RealizationLaws.lean) · [Guide](OntologyDepth.md) · [PhilLib.Mind.RealizationLaws](Audit.md#phillibmindrealizationlaws) · 4 entries

Compare class-relative sufficiency, an unqualified realizer and a structure-specific biconditional over admissible occurrences.

[9 theorems in this module](Theorems.md#phillibmindrealizationlaws)

### [`PhilLib.MindBody.LocalLaws`](../PhilLib/Mind/RealizationLaws.lean#L18)

`def` · A single physical type tracks the mental type both ways throughout
each occupied class in which the mental type occurs.

```lean
PhilLib.MindBody.LocalLaws {D K S : Type} (m : PhilLib.MindBody.Inventory D K) (kind : D → S) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.MindBody.LocalLaws {D K S : Type} (m : PhilLib.MindBody.Inventory D K) (kind : D → S) : Prop
```

</details>

### [`PhilLib.MindBody.LocalRealized`](../PhilLib/Mind/RealizationLaws.lean#L24)

`def` · A realizing property need only suffice within the structure type.
Different instances in the same class may receive different witnesses.

```lean
PhilLib.MindBody.LocalRealized {D K S : Type} (m : PhilLib.MindBody.Inventory D K)
  (kind : D → S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.MindBody.LocalRealized {D K S : Type} (m : PhilLib.MindBody.Inventory D K) (kind : D → S) : Prop
```

</details>

### [`PhilLib.MindBody.Disjunctive`](../PhilLib/Mind/RealizationLaws.lean#L37)

`def` · The physical vocabulary contains a representative for each inhabited
union of physical properties. The union need not be finitely definable.

```lean
PhilLib.MindBody.Disjunctive {D K : Type} (m : PhilLib.MindBody.Inventory D K) : Prop
```

### [`PhilLib.MindBody.splitKinds`](../PhilLib/Mind/RealizationLaws.lean#L87)

`def` · A type is available for each of two substrates, but there is no
additional disjunctive physical type in the vocabulary.

```lean
PhilLib.MindBody.splitKinds : PhilLib.MindBody.Inventory Bool (Option Bool)
```

## PhilLib.Mind.Roles

[Source](../PhilLib/Mind/Roles.lean) · [Guide](Empirical.md) · [PhilLib.Mind.Roles](Audit.md#phillibmindroles) · 6 entries

Compare deterministic machine roles, mental classifications, physical state partitions and individual supervenience.

[9 theorems in this module](Theorems.md#phillibmindroles)

### [`PhilLib.Machine.Implementation`](../PhilLib/Mind/Roles.lean#L18)

`structure` · A deterministic implementation, with inputs I, outputs O and a
projection from physical states S to abstract machine states R.

```lean
PhilLib.Machine.Implementation (S I O R : Type) : Type
```

### [`PhilLib.Machine.trace`](../PhilLib/Mind/Roles.lean#L28)

`def` · All output sequences on finite input lists.

```lean
PhilLib.Machine.trace {S I O R : Type} (a : PhilLib.Machine.Implementation S I O R) (s : S) :
  List I → List O
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Machine.trace {S I O R : Type} (a : PhilLib.Machine.Implementation S I O R) (s : S) : List I → List O
```

</details>

### [`PhilLib.Machine.Functional`](../PhilLib/Mind/Roles.lean#L46)

`def` · Mental classification is fixed by role.

```lean
PhilLib.Machine.Functional {S I O R M : Type} (a : PhilLib.Machine.Implementation S I O R)
  (mental : S → M) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Machine.Functional {S I O R M : Type} (a : PhilLib.Machine.Implementation S I O R) (mental : S → M) :
  Prop
```

</details>

### [`PhilLib.Machine.TypeMatch`](../PhilLib/Mind/Roles.lean#L50)

`def` · Mental agreement matches agreement of the chosen physical state types.

```lean
PhilLib.Machine.TypeMatch {S M : Type} (mental : S → M) : Prop
```

### [`PhilLib.Machine.Multiple`](../PhilLib/Mind/Roles.lean#L54)

`def` · Distinct physical state types realize the same mental kind.

```lean
PhilLib.Machine.Multiple {S M : Type} (mental : S → M) : Prop
```

### [`PhilLib.Machine.latch`](../PhilLib/Mind/Roles.lean#L80)

`def` · The first bit is the abstract state. The second is a substrate label.
The next role stores the input while the output reports the old role.

```lean
PhilLib.Machine.latch : PhilLib.Machine.Implementation (Bool × Bool) Bool Bool Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Machine.latch : PhilLib.Machine.Implementation (Prod Bool Bool) Bool Bool Bool
```

</details>

## PhilLib.Mind.Supervenience

[Source](../PhilLib/Mind/Supervenience.lean) · [Guide](Models.md) · [PhilLib.Mind.Supervenience](Audit.md#phillibmindsupervenience) · 2 entries

Physical and mental profiles share a fixed domain of individuals. Weak supervenience compares duplicates within each world. Strong supervenience also compares duplicates drawn from different worlds.

[3 theorems in this module](Theorems.md#phillibmindsupervenience)

### [`PhilLib.Supervenience.Weak`](../PhilLib/Mind/Supervenience.lean#L14)

`def` · Physical duplicates within a world must be mental duplicates.

```lean
PhilLib.Supervenience.Weak {W I P M : Type} (physical : W → I → P) (mental : W → I → M) : Prop
```

### [`PhilLib.Supervenience.Strong`](../PhilLib/Mind/Supervenience.lean#L18)

`def` · Physical duplicates must be mental duplicates even across worlds.

```lean
PhilLib.Supervenience.Strong {W I P M : Type} (physical : W → I → P) (mental : W → I → M) : Prop
```

## PhilLib.Mind.WorldLabels

[Source](../PhilLib/Mind/WorldLabels.lean) · [Guide](OntologyReview.md) · [PhilLib.Mind.WorldLabels](Audit.md#phillibmindworldlabels) · 3 entries

Local assignment functions, uniformity across worlds and dependence on machine roles.

[5 theorems in this module](Theorems.md#phillibmindworldlabels)

### [`PhilLib.Supervenience.Occurs`](../PhilLib/Mind/WorldLabels.lean#L17)

`def` · The observations available at a given world.

```lean
PhilLib.Supervenience.Occurs {W I P : Type} (p : W → I → P) (w : W) (a : P) : Prop
```

### [`PhilLib.Supervenience.classify`](../PhilLib/Mind/WorldLabels.lean#L20)

`def` · Apply the labeling prevailing in each world to that world's observations.

```lean
PhilLib.Supervenience.classify {W I P M : Type} (p : W → I → P) (f : W → P → M) (w : W)
  (i : I) : M
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Supervenience.classify {W I P M : Type} (p : W → I → P) (f : W → P → M) (w : W) (i : I) : M
```

</details>

### [`PhilLib.Supervenience.AgreeWhereShared`](../PhilLib/Mind/WorldLabels.lean#L27)

`def` · The labels need only agree at profiles jointly represented in both worlds.

```lean
PhilLib.Supervenience.AgreeWhereShared {W I P M : Type} (p : W → I → P) (f : W → P → M) : Prop
```

## PhilLib.PhilosophyOfMathematics.Abstraction

[Source](../PhilLib/PhilosophyOfMathematics/Abstraction.lean) · [Guide](Models.md) · [PhilLib.PhilosophyOfMathematics.Abstraction](Audit.md#phillibphilosophyofmathematicsabstraction) · 5 entries

All unary predicates count as concepts. Quotienting by equinumerosity yields a separate type of numbers. A diagonal construction excludes a same-domain encoding of every extension.

[5 theorems in this module](Theorems.md#phillibphilosophyofmathematicsabstraction)

### [`PhilLib.Abstraction.Equinumerous`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L16)

`def` · The two concepts have instances that can be paired in a bijection.

```lean
PhilLib.Abstraction.Equinumerous {D : Type} (F G : D → Prop) : Prop
```

### [`PhilLib.Abstraction.equinumerosity`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L35)

`def` · The equivalence relation used to form the quotient of concepts by cardinality.

```lean
PhilLib.Abstraction.equinumerosity (D : Type) : Setoid (D → Prop)
```

### [`PhilLib.Abstraction.Number`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L39)

`abbrev` · Cardinalities realized within one fixed domain of individuals.

```lean
PhilLib.Abstraction.Number (D : Type) : Type
```

### [`PhilLib.Abstraction.number`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L42)

`def` · The equivalence class of a concept under equinumerosity.

```lean
PhilLib.Abstraction.number {D : Type} (F : D → Prop) : PhilLib.Abstraction.Number D
```

### [`PhilLib.Abstraction.BasicLawV`](../PhilLib/PhilosophyOfMathematics/Abstraction.lean#L67)

`def` · Basic Law V with all predicates and a single domain of individuals.

```lean
PhilLib.Abstraction.BasicLawV {D : Type} (extension : (D → Prop) → D) : Prop
```

## PhilLib.PhilosophyOfMathematics.Access

[Source](../PhilLib/PhilosophyOfMathematics/Access.lean) · [Guide](Institutions.md) · [PhilLib.PhilosophyOfMathematics.Access](Audit.md#phillibphilosophyofmathematicsaccess) · 8 entries

Object realism, abstractness, mind independence and the causal access objection.

[6 theorems in this module](Theorems.md#phillibphilosophyofmathematicsaccess)

### [`PhilLib.MathAccess.Model`](../PhilLib/PhilosophyOfMathematics/Access.lean#L17)

`structure` · A classification of candidates and a record of de re knowledge.
Abstract objects are assumed to lack causal contact with the knower.

```lean
PhilLib.MathAccess.Model (D : Type) : Type
```

### [`PhilLib.MathAccess.Realism`](../PhilLib/PhilosophyOfMathematics/Access.lean#L26)

`def` · There is some mathematical object.

```lean
PhilLib.MathAccess.Realism {D : Type} (m : PhilLib.MathAccess.Model D) : Prop
```

### [`PhilLib.MathAccess.Abstractness`](../PhilLib/PhilosophyOfMathematics/Access.lean#L29)

`def` · The existing mathematical objects are all abstract.

```lean
PhilLib.MathAccess.Abstractness {D : Type} (m : PhilLib.MathAccess.Model D) : Prop
```

### [`PhilLib.MathAccess.Independence`](../PhilLib/PhilosophyOfMathematics/Access.lean#L32)

`def` · All mathematical objects are independent of minds and practices.

```lean
PhilLib.MathAccess.Independence {D : Type} (m : PhilLib.MathAccess.Model D) : Prop
```

### [`PhilLib.MathAccess.Platonism`](../PhilLib/PhilosophyOfMathematics/Access.lean#L35)

`def` · Three commitments of mathematical platonism.

```lean
PhilLib.MathAccess.Platonism {D : Type} (m : PhilLib.MathAccess.Model D) : Prop
```

### [`PhilLib.MathAccess.Access`](../PhilLib/PhilosophyOfMathematics/Access.lean#L38)

`def` · The agent knows at least one mathematical object de re.

```lean
PhilLib.MathAccess.Access {D : Type} (m : PhilLib.MathAccess.Model D) : Prop
```

### [`PhilLib.MathAccess.Causal`](../PhilLib/PhilosophyOfMathematics/Access.lean#L41)

`def` · Knowledge of an object requires causal contact with that object.

```lean
PhilLib.MathAccess.Causal {D : Type} (m : PhilLib.MathAccess.Model D) : Prop
```

### [`PhilLib.MathAccess.sample`](../PhilLib/PhilosophyOfMathematics/Access.lean#L45)

`def` · A single mathematical object with varied status. This example
supplies contact for every concrete object.

```lean
PhilLib.MathAccess.sample (a i k : Prop) : PhilLib.MathAccess.Model Unit
```

## PhilLib.PhilosophyOfMathematics.Calculus

[Source](../PhilLib/PhilosophyOfMathematics/Calculus.lean) · [Guide](Institutions.md) · [PhilLib.PhilosophyOfMathematics.Calculus](Audit.md#phillibphilosophyofmathematicscalculus) · 6 entries

Derivability, consistency and truth for a formal production game with signed tokens.

[7 theorems in this module](Theorems.md#phillibphilosophyofmathematicscalculus)

### [`PhilLib.FormalGame.Consistent`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L18)

`def` · Consistency relative to a designated absurdity token.

```lean
PhilLib.FormalGame.Consistent {S : Type} (d : PhilLib.Semantics.Calculus S) (bot : S)
  (Γ : PhilLib.Semantics.Theory S) : Prop
```

### [`PhilLib.FormalGame.Nontrivial`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L21)

`def` · A theory leaves at least one expression underivable.

```lean
PhilLib.FormalGame.Nontrivial {S : Type} (d : PhilLib.Semantics.Calculus S)
  (Γ : PhilLib.Semantics.Theory S) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FormalGame.Nontrivial {S : Type} (d : PhilLib.Semantics.Calculus S) (Γ : PhilLib.Semantics.Theory S) :
  Prop
```

</details>

### [`PhilLib.FormalGame.Explosive`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L24)

`def` · A production of absurdity licenses every token.

```lean
PhilLib.FormalGame.Explosive {S : Type} (d : PhilLib.Semantics.Calculus S) (bot : S) : Prop
```

### [`PhilLib.FormalGame.Token`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L62)

`inductive` · A token either makes a signed claim about one letter or signals absurdity.

```lean
PhilLib.FormalGame.Token (A : Type) : Type
```

### [`PhilLib.FormalGame.reads`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L67)

`def` · A signed token is correct when the value of its letter matches its sign.

```lean
PhilLib.FormalGame.reads {A : Type} (v : A → Bool) : PhilLib.FormalGame.Token A → Prop
```

### [`PhilLib.FormalGame.Play`](../PhilLib/PhilosophyOfMathematics/Calculus.lean#L72)

`inductive` · Generate tokens by copying, clashing opposite signs and exploding.

```lean
PhilLib.FormalGame.Play {A : Type} (Γ : PhilLib.Semantics.Theory (PhilLib.FormalGame.Token A)) :
  PhilLib.FormalGame.Token A → Prop
```

## PhilLib.PhilosophyOfMathematics.Positions

[Source](../PhilLib/PhilosophyOfMathematics/Positions.lean) · [Guide](Institutions.md) · [PhilLib.PhilosophyOfMathematics.Positions](Audit.md#phillibphilosophyofmathematicspositions) · 9 entries

Generated pointed successor systems, transport of positions and invariance of numerical valuations.

[9 theorems in this module](Theorems.md#phillibphilosophyofmathematicspositions)

### [`PhilLib.Positions.System`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L16)

`structure` · A pointed successor system with the separation axioms.

```lean
PhilLib.Positions.System (A : Type) : Type
```

### [`PhilLib.Positions.atStep`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L23)

`def` · The position reached in a given number of steps.

```lean
PhilLib.Positions.atStep {A : Type} (s : PhilLib.Positions.System A) : Nat → A
```

### [`PhilLib.Positions.Generated`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L28)

`def` · The base generates every point under finite iteration.

```lean
PhilLib.Positions.Generated {A : Type} (s : PhilLib.Positions.System A) : Prop
```

### [`PhilLib.Positions.Induction`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L31)

`def` · Every closed property of the base holds throughout the system.

```lean
PhilLib.Positions.Induction {A : Type} (s : PhilLib.Positions.System A) : Prop
```

### [`PhilLib.Positions.Presentation`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L59)

`abbrev` · A presentation of the intended generated structure.

```lean
PhilLib.Positions.Presentation (A : Type) : Type
```

### [`PhilLib.Positions.index`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L62)

`def` · The coordinate of a point in a presentation.

```lean
PhilLib.Positions.index {A : Type} (s : PhilLib.Positions.Presentation A) (x : A) : Nat
```

### [`PhilLib.Positions.transport`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L73)

`def` · Transport between presentations preserves the number of steps.

```lean
PhilLib.Positions.transport {A B : Type} (s : PhilLib.Positions.Presentation A)
  (t : PhilLib.Positions.Presentation B) (x : A) : B
```

### [`PhilLib.Positions.Preserves`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L77)

`def` · Base and successor preservation.

```lean
PhilLib.Positions.Preserves {A B : Type} (s : PhilLib.Positions.Presentation A)
  (t : PhilLib.Positions.Presentation B) (f : A → B) : Prop
```

### [`PhilLib.Positions.Code`](../PhilLib/PhilosophyOfMathematics/Positions.lean#L128)

`abbrev` · Distinct tags for different set-theoretic implementations of the same numeral.

```lean
PhilLib.Positions.Code : Type
```

## PhilLib.PhilosophyOfMathematics.Practice

[Source](../PhilLib/PhilosophyOfMathematics/Practice.lean) · [Guide](OntologyReview.md) · [PhilLib.PhilosophyOfMathematics.Practice](Audit.md#phillibphilosophyofmathematicspractice) · 6 entries

A mathematical community’s accepted sentences, allowable exceptions and the possibility of explaining reliability.

[4 theorems in this module](Theorems.md#phillibphilosophyofmathematicspractice)

### [`PhilLib.MathAccess.Practice`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L18)

`structure` · A mathematical community with an ontology and a record of its judgments.
Explanatory possibility and justification are independent input claims.

```lean
PhilLib.MathAccess.Practice (D S : Type) : Type
```

### [`PhilLib.MathAccess.Reliable`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L27)

`def` · Every accepted claim outside the stipulated exception class is true.

```lean
PhilLib.MathAccess.Reliable {D S : Type} (p : PhilLib.MathAccess.Practice D S) : Prop
```

### [`PhilLib.MathAccess.Record`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L31)

`def` · Nonvacuous reliability with at least one acceptance outside the exceptions.

```lean
PhilLib.MathAccess.Record {D S : Type} (p : PhilLib.MathAccess.Practice D S) : Prop
```

### [`PhilLib.MathAccess.Demand`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L41)

`def` · Justification requires the possibility of explaining the recorded reliability.

```lean
PhilLib.MathAccess.Demand {D S : Type} (p : PhilLib.MathAccess.Practice D S) : Prop
```

### [`PhilLib.MathAccess.Barrier`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L44)

`def` · A substantive objection denies an explanation given platonism.

```lean
PhilLib.MathAccess.Barrier {D S : Type} (p : PhilLib.MathAccess.Practice D S) : Prop
```

### [`PhilLib.MathAccess.trial`](../PhilLib/PhilosophyOfMathematics/Practice.lean#L53)

`def` · Both sentences are accepted. One tolerated error leaves a genuine success.

```lean
PhilLib.MathAccess.trial (j e k : Prop) : { p // PhilLib.MathAccess.Record p }
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.MathAccess.trial (j e k : Prop) :
  @Subtype (PhilLib.MathAccess.Practice Unit Bool) fun p => @PhilLib.MathAccess.Record Unit Bool p
```

</details>

## PhilLib.PhilosophyOfMathematics.Predecessor

[Source](../PhilLib/PhilosophyOfMathematics/Predecessor.lean) · [Guide](Institutions.md) · [PhilLib.PhilosophyOfMathematics.Predecessor](Audit.md#phillibphilosophyofmathematicspredecessor) · 4 entries

The deletion definition of predecessor for numbers abstracted by equinumerosity over a fixed domain.

[9 theorems in this module](Theorems.md#phillibphilosophyofmathematicspredecessor)

### [`PhilLib.FregeStep.zero`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L17)

`def` · Number of the empty concept.

```lean
PhilLib.FregeStep.zero (D : Type) : PhilLib.Abstraction.Number D
```

### [`PhilLib.FregeStep.erase`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L20)

`def` · Remove the designated point.

```lean
PhilLib.FregeStep.erase {D : Type} (f : PhilLib.Abstraction.Concept D) (a : D) :
  PhilLib.Abstraction.Concept D
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FregeStep.erase {D : Type} (f : PhilLib.Abstraction.Concept D) (a : D) : PhilLib.Abstraction.Concept D
```

</details>

### [`PhilLib.FregeStep.Before`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L23)

`def` · The upper concept has a distinguished member whose removal yields the lower number.

```lean
PhilLib.FregeStep.Before {D : Type} (m n : PhilLib.Abstraction.Number D) : Prop
```

### [`PhilLib.FregeStep.extend`](../PhilLib/PhilosophyOfMathematics/Predecessor.lean#L48)

`def` · Extend a function between the remainders by sending one distinguished
point to the other.

```lean
PhilLib.FregeStep.extend {D : Type} {f g : PhilLib.Abstraction.Concept D} {a b : D} (h : g b)
  (i : Subtype (PhilLib.FregeStep.erase f a) → Subtype (PhilLib.FregeStep.erase g b))
  (x : Subtype f) : Subtype g
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.FregeStep.extend {D : Type} {f g : PhilLib.Abstraction.Concept D} {a b : D} (h : g b)
  (i : @Subtype D (@PhilLib.FregeStep.erase D f a) → @Subtype D (@PhilLib.FregeStep.erase D g b))
  (x : @Subtype D f) : @Subtype D g
```

</details>

## PhilLib.PhilosophyOfMathematics.Principles

[Source](../PhilLib/PhilosophyOfMathematics/Principles.lean) · [Guide](Interactions.md) · [PhilLib.PhilosophyOfMathematics.Principles](Audit.md#phillibphilosophyofmathematicsprinciples) · 4 entries

Abstraction criteria govern equality of outputs on concepts. Comparisons distinguish two operators with separate codomains from rival criteria imposed on a single relation.

[8 theorems in this module](Theorems.md#phillibphilosophyofmathematicsprinciples)

### [`PhilLib.Abstraction.Concept`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L21)

`abbrev` · A concept is a predicate on the domain of individuals.

```lean
PhilLib.Abstraction.Concept (D : Type) : Type
```

### [`PhilLib.Abstraction.Abstracts`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L24)

`def` · The outputs of an abstraction operator coincide precisely on pairs related by the criterion.

```lean
PhilLib.Abstraction.Abstracts {D A : Type}
  (R : PhilLib.Abstraction.Concept D → PhilLib.Abstraction.Concept D → Prop)
  (f : PhilLib.Abstraction.Concept D → A) : Prop
```

### [`PhilLib.Abstraction.Coextensive`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L28)

`def` · The two concepts have exactly the same instances.

```lean
PhilLib.Abstraction.Coextensive {D : Type} (F G : PhilLib.Abstraction.Concept D) : Prop
```

### [`PhilLib.Abstraction.Refines`](../PhilLib/PhilosophyOfMathematics/Principles.lean#L31)

`def` · Every pair identified by the first criterion is identified by the second.

```lean
PhilLib.Abstraction.Refines {D : Type}
  (R S : PhilLib.Abstraction.Concept D → PhilLib.Abstraction.Concept D → Prop) : Prop
```

## PhilLib.PhilosophyOfMathematics.Witnesses

[Source](../PhilLib/PhilosophyOfMathematics/Witnesses.lean) · [Guide](Institutions.md) · [PhilLib.PhilosophyOfMathematics.Witnesses](Audit.md#phillibphilosophyofmathematicswitnesses) · 8 entries

Constant-domain witnesses in intuitionistic forcing, delayed verification and branching information.

[7 theorems in this module](Theorems.md#phillibphilosophyofmathematicswitnesses)

### [`PhilLib.Witnesses.Family`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L17)

`abbrev` · A family of formulas indexed by potential witnesses.

```lean
PhilLib.Witnesses.Family (D A : Type) : Type
```

### [`PhilLib.Witnesses.Present`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L20)

`def` · A present witness verifies its instance.

```lean
PhilLib.Witnesses.Present {W D A : Type} {s : PhilLib.IPC.Base W}
  (v : PhilLib.IPC.Valuation s A) (p : PhilLib.Witnesses.Family D A) (w : W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Witnesses.Present {W D A : Type} {s : PhilLib.IPC.Base W} (v : @PhilLib.IPC.Valuation W s A)
  (p : PhilLib.Witnesses.Family D A) (w : W) : Prop
```

</details>

### [`PhilLib.Witnesses.NonePossible`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L24)

`def` · Each instance is persistently refuted.

```lean
PhilLib.Witnesses.NonePossible {W D A : Type} {s : PhilLib.IPC.Base W}
  (v : PhilLib.IPC.Valuation s A) (p : PhilLib.Witnesses.Family D A) (w : W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Witnesses.NonePossible {W D A : Type} {s : PhilLib.IPC.Base W} (v : @PhilLib.IPC.Valuation W s A)
  (p : PhilLib.Witnesses.Family D A) (w : W) : Prop
```

</details>

### [`PhilLib.Witnesses.Irrefutable`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L28)

`def` · No extension verifies nonexistence.

```lean
PhilLib.Witnesses.Irrefutable {W D A : Type} {s : PhilLib.IPC.Base W}
  (v : PhilLib.IPC.Valuation s A) (p : PhilLib.Witnesses.Family D A) (w : W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Witnesses.Irrefutable {W D A : Type} {s : PhilLib.IPC.Base W} (v : @PhilLib.IPC.Valuation W s A)
  (p : PhilLib.Witnesses.Family D A) (w : W) : Prop
```

</details>

### [`PhilLib.Witnesses.Named`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L32)

`def` · A specific candidate already has an irrefutable instance.

```lean
PhilLib.Witnesses.Named {W D A : Type} {s : PhilLib.IPC.Base W} (v : PhilLib.IPC.Valuation s A)
  (p : PhilLib.Witnesses.Family D A) (w : W) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Witnesses.Named {W D A : Type} {s : PhilLib.IPC.Base W} (v : @PhilLib.IPC.Valuation W s A)
  (p : PhilLib.Witnesses.Family D A) (w : W) : Prop
```

</details>

### [`PhilLib.Witnesses.Extract`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L68)

`def` · The test of uniform extraction quantifies over every nonempty candidate
domain, every valuation and all families of instances.

```lean
PhilLib.Witnesses.Extract {W : Type} (r : PhilLib.IPC.Base W) : Prop
```

### [`PhilLib.Witnesses.delayed`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L86)

`def` · On a chain the only candidate becomes verifiable one stage late.

```lean
PhilLib.Witnesses.delayed : PhilLib.IPC.Valuation PhilLib.IPC.chain Unit
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Witnesses.delayed :
  @PhilLib.IPC.Valuation (Fin (@OfNat.ofNat Nat (nat_lit 4) (instOfNatNat (nat_lit 4)))) PhilLib.IPC.chain Unit
```

</details>

### [`PhilLib.Witnesses.split`](../PhilLib/PhilosophyOfMathematics/Witnesses.lean#L100)

`def` · Each of three mutually incompatible terminal extensions verifies only
the corresponding candidate.

```lean
PhilLib.Witnesses.split : PhilLib.IPC.Valuation PhilLib.IPC.fork (Fin 3)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Witnesses.split :
  @PhilLib.IPC.Valuation (Fin (@OfNat.ofNat Nat (nat_lit 4) (instOfNatNat (nat_lit 4)))) PhilLib.IPC.fork
    (Fin (@OfNat.ofNat Nat (nat_lit 3) (instOfNatNat (nat_lit 3))))
```

</details>

## PhilLib.Politics.Distribution

[Source](../PhilLib/Politics/Distribution.lean) · [Guide](Institutions.md) · [PhilLib.Politics.Distribution](Audit.md#phillibpoliticsdistribution) · 8 entries

Priority among institutional requirements and distributive comparisons over two representative positions.

[8 theorems in this module](Theorems.md#phillibpoliticsdistribution)

### [`PhilLib.Fairness.Scheme`](../PhilLib/Politics/Distribution.lean#L14)

`structure` · A possible basic structure with two priority tests and an index of primary goods.

```lean
PhilLib.Fairness.Scheme : Type
```

### [`PhilLib.Fairness.Eligible`](../PhilLib/Politics/Distribution.lean#L20)

`def` · Both prior requirements hold.

```lean
PhilLib.Fairness.Eligible (x : PhilLib.Fairness.Scheme) : Prop
```

### [`PhilLib.Fairness.Beats`](../PhilLib/Politics/Distribution.lean#L23)

`def` · A priority ordering, with the floor consulted only after prior tests pass.

```lean
PhilLib.Fairness.Beats (x y : PhilLib.Fairness.Scheme) : Prop
```

### [`PhilLib.Fairness.Chosen`](../PhilLib/Politics/Distribution.lean#L48)

`def` · Unbeaten among feasible schemes.

```lean
PhilLib.Fairness.Chosen (menu : PhilLib.Fairness.Scheme → Prop) (x : PhilLib.Fairness.Scheme) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Fairness.Chosen (menu : PhilLib.Fairness.Scheme → Prop) (x : PhilLib.Fairness.Scheme) : Prop
```

</details>

### [`PhilLib.Fairness.baseline`](../PhilLib/Politics/Distribution.lean#L80)

`def` · A baseline with equal primary goods.

```lean
PhilLib.Fairness.baseline : PhilLib.Fairness.Scheme
```

### [`PhilLib.Fairness.improved`](../PhilLib/Politics/Distribution.lean#L83)

`def` · A feasible scheme improving the goods of each position.

```lean
PhilLib.Fairness.improved : PhilLib.Fairness.Scheme
```

### [`PhilLib.Fairness.Conversion`](../PhilLib/Politics/Distribution.lean#L99)

`abbrev` · A conversion schedule assigns welfare to each amount for each of two people.

```lean
PhilLib.Fairness.Conversion : Type
```

### [`PhilLib.Fairness.Same`](../PhilLib/Politics/Distribution.lean#L102)

`def` · The two welfare levels agree after conversion.

```lean
PhilLib.Fairness.Same (c : PhilLib.Fairness.Conversion) (p : PhilLib.Distribution.Allocation) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Fairness.Same (c : PhilLib.Fairness.Conversion) (p : PhilLib.Distribution.Allocation) : Prop
```

</details>

## PhilLib.Politics.Entitlement

[Source](../PhilLib/Politics/Entitlement.lean) · [Guide](Institutions.md) · [PhilLib.Politics.Entitlement](Audit.md#phillibpoliticsentitlement) · 7 entries

One holding traced through acquisition and a finite chain of purported transfers.

[6 theorems in this module](Theorems.md#phillibpoliticsentitlement)

### [`PhilLib.Title.Transfer`](../PhilLib/Politics/Entitlement.lean#L18)

`structure` · A reported transfer records the grantor, recipient and a certificate
for the local transactional conditions, excluding the prior title check.

```lean
PhilLib.Title.Transfer (P : Type) : Type
```

### [`PhilLib.Title.History`](../PhilLib/Politics/Entitlement.lean#L24)

`structure` · A putative owner, a certificate for acquisition and the later transactions.

```lean
PhilLib.Title.History (P : Type) : Type
```

### [`PhilLib.Title.last`](../PhilLib/Politics/Entitlement.lean#L30)

`def` · The last purported recipient, or the original claimant for an empty log.

```lean
PhilLib.Title.last {P : Type} (x : P) : List (PhilLib.Title.Transfer P) → P
```

### [`PhilLib.Title.Chain`](../PhilLib/Politics/Entitlement.lean#L35)

`def` · The unbroken chain of local permissions and rightful grantors.

```lean
PhilLib.Title.Chain {P : Type} (x : P) : List (PhilLib.Title.Transfer P) → Prop
```

### [`PhilLib.Title.Entitled`](../PhilLib/Politics/Entitlement.lean#L40)

`inductive` · A valid title is transmitted only by a licensed transfer from its holder.

```lean
PhilLib.Title.Entitled {P : Type} (x : P) (ok : Prop) :
  List (PhilLib.Title.Transfer P) → P → Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Title.Entitled {P : Type} (x : P) (ok : Prop) : List (PhilLib.Title.Transfer P) → P → Prop
```

</details>

### [`PhilLib.Title.holder`](../PhilLib/Politics/Entitlement.lean#L85)

`def` · The person in possession according to the record.

```lean
PhilLib.Title.holder {P : Type} (h : PhilLib.Title.History P) : P
```

### [`PhilLib.Title.Valid`](../PhilLib/Politics/Entitlement.lean#L88)

`def` · The record supports that person's entitlement.

```lean
PhilLib.Title.Valid {P : Type} (h : PhilLib.Title.History P) : Prop
```

## PhilLib.Politics.Liberties

[Source](../PhilLib/Politics/Liberties.lean) · [Guide](Institutions.md) · [PhilLib.Politics.Liberties](Audit.md#phillibpoliticsliberties) · 6 entries

A common schedule of basic liberties and approval by holders of diverse public reasons, compared with individual decisiveness.

[7 theorems in this module](Theorems.md#phillibpoliticsliberties)

### [`PhilLib.Civic.Equal`](../PhilLib/Politics/Liberties.lean#L16)

`def` · All citizens enjoy the same set of liberties.

```lean
PhilLib.Civic.Equal {C L : Type} (s : C → L → Prop) : Prop
```

### [`PhilLib.Civic.Scheme`](../PhilLib/Politics/Liberties.lean#L19)

`def` · An equal schedule that covers the specified minimum.

```lean
PhilLib.Civic.Scheme {C L : Type} (basic : L → Prop) (s : C → L → Prop) : Prop
```

### [`PhilLib.Civic.Overlap`](../PhilLib/Politics/Liberties.lean#L39)

`def` · Each citizen can endorse this conception on some ground.

```lean
PhilLib.Civic.Overlap {C R : Type} (support : C → R → Prop) : Prop
```

### [`PhilLib.Civic.Common`](../PhilLib/Politics/Liberties.lean#L42)

`def` · The same ground supports endorsement by all citizens.

```lean
PhilLib.Civic.Common {C R : Type} (support : C → R → Prop) : Prop
```

### [`PhilLib.Civic.Polity`](../PhilLib/Politics/Liberties.lean#L69)

`abbrev` · A two-person constitution coupled with a social ranking from Sen's example.

```lean
PhilLib.Civic.Polity : Type
```

### [`PhilLib.Civic.Basic`](../PhilLib/Politics/Liberties.lean#L72)

`def` · A single required liberty for both citizens.

```lean
PhilLib.Civic.Basic (p : PhilLib.Civic.Polity) : Prop
```

## PhilLib.Politics.Rectification

[Source](../PhilLib/Politics/Rectification.lean) · [Guide](PracticeReview.md) · [PhilLib.Politics.Rectification](Audit.md#phillibpoliticsrectification) · 4 entries

Disagreement among admissible counterfactual reconstructions of title.

[4 theorems in this module](Theorems.md#phillibpoliticsrectification)

### [`PhilLib.Title.Inquiry`](../PhilLib/Politics/Rectification.lean#L20)

`structure` · A disputed record and an independent eligibility test. A valid alternative
must exist so that universal support cannot arise merely from lack of evidence.

```lean
PhilLib.Title.Inquiry (P : Type) : Type
```

### [`PhilLib.Title.Possible`](../PhilLib/Politics/Rectification.lean#L27)

`def` · Some eligible valid alternative entitles the person.

```lean
PhilLib.Title.Possible {P : Type} (i : PhilLib.Title.Inquiry P) (p : P) : Prop
```

### [`PhilLib.Title.Secure`](../PhilLib/Politics/Rectification.lean#L31)

`def` · Every eligible valid alternative entitles the person.

```lean
PhilLib.Title.Secure {P : Type} (i : PhilLib.Title.Inquiry P) (p : P) : Prop
```

### [`PhilLib.Title.UniqueTitle`](../PhilLib/Politics/Rectification.lean#L35)

`def` · The terminal owner is invariant even if the transaction histories differ.

```lean
PhilLib.Title.UniqueTitle {P : Type} (i : PhilLib.Title.Inquiry P) : Prop
```

## PhilLib.Religion.Cosmological

[Source](../PhilLib/Religion/Cosmological.lean) · [Guide](Empirical.md) · [PhilLib.Religion.Cosmological](Audit.md#phillibreligioncosmological) · 7 entries

A restricted principle of sufficient reason and well-founded explanation for existing things, with a separate time order.

[7 theorems in this module](Theorems.md#phillibreligioncosmological)

### [`PhilLib.Cosmological.Account`](../PhilLib/Religion/Cosmological.lean#L19)

`structure` · A relation of explanatory priority, a contingency judgment and an
independent assignment of dates to the represented existents.

```lean
PhilLib.Cosmological.Account (D : Type) : Type
```

### [`PhilLib.Cosmological.PSR`](../PhilLib/Religion/Cosmological.lean#L26)

`def` · Every contingent existent has an explanation in the domain.
Distinctness follows only under an additional irreflexivity assumption.

```lean
PhilLib.Cosmological.PSR {D : Type} (a : PhilLib.Cosmological.Account D) : Prop
```

### [`PhilLib.Cosmological.Root`](../PhilLib/Religion/Cosmological.lean#L30)

`def` · A founder has no explanatory predecessors.

```lean
PhilLib.Cosmological.Root {D : Type} (a : PhilLib.Cosmological.Account D) (x : D) : Prop
```

### [`PhilLib.Cosmological.Founded`](../PhilLib/Religion/Cosmological.lean#L33)

`def` · Explanatory chains are well founded.

```lean
PhilLib.Cosmological.Founded {D : Type} (a : PhilLib.Cosmological.Account D) : Prop
```

### [`PhilLib.Cosmological.Prior`](../PhilLib/Religion/Cosmological.lean#L36)

`def` · Every explanatory link points from an earlier to a later date.

```lean
PhilLib.Cosmological.Prior {D : Type} (a : PhilLib.Cosmological.Account D) : Prop
```

### [`PhilLib.Cosmological.chain`](../PhilLib/Religion/Cosmological.lean#L80)

`def` · The natural order as a transitive explanatory relation with
arbitrary dates and with positive indices contingent.

```lean
PhilLib.Cosmological.chain (dates : Nat → Nat) : PhilLib.Cosmological.Account Nat
```

### [`PhilLib.Cosmological.regress`](../PhilLib/Religion/Cosmological.lean#L93)

`def` · Every item in this regress is contingent and explained by a different
item. The existence of an explanatory root fails.

```lean
PhilLib.Cosmological.regress : PhilLib.Cosmological.Account Nat
```

## PhilLib.Religion.Design

[Source](../PhilLib/Religion/Design.lean) · [Guide](Empirical.md) · [PhilLib.Religion.Design](Audit.md#phillibreligiondesign) · 7 entries

Likelihood comparisons for a design hypothesis and a disjoint family of rival explanations of an observed pattern.

[7 theorems in this module](Theorems.md#phillibreligiondesign)

### [`PhilLib.Design.Block`](../PhilLib/Religion/Design.lean#L15)

`structure` · A block of equiprobable cases classified by presence of the pattern.

```lean
PhilLib.Design.Block : Type
```

### [`PhilLib.Design.pool`](../PhilLib/Religion/Design.lean#L21)

`def` · The disjoint union of two alternative causes.

```lean
PhilLib.Design.pool (a b : PhilLib.Design.Block) : PhilLib.Design.Block
```

### [`PhilLib.Design.Beats`](../PhilLib/Religion/Design.lean#L25)

`def` · Likelihood advantage of the first hypothesis over the second.

```lean
PhilLib.Design.Beats (d a : PhilLib.Design.Block) : Prop
```

### [`PhilLib.Design.Contest`](../PhilLib/Religion/Design.lean#L53)

`structure` · Design and two rival explanations, with positive design likelihood.

```lean
PhilLib.Design.Contest : Type
```

### [`PhilLib.Design.Each`](../PhilLib/Religion/Design.lean#L60)

`def` · Design beats each specific rival.

```lean
PhilLib.Design.Each (m : PhilLib.Design.Contest) : Prop
```

### [`PhilLib.Design.Aggregate`](../PhilLib/Religion/Design.lean#L64)

`def` · Design beats the disjunction of the two rival hypotheses.

```lean
PhilLib.Design.Aggregate (m : PhilLib.Design.Contest) : Prop
```

### [`PhilLib.Design.table`](../PhilLib/Religion/Design.lean#L67)

`def` · The actual evidential partition read as a confirmation table.

```lean
PhilLib.Design.table (m : PhilLib.Design.Contest) : PhilLib.Confirmation.Table
```

## PhilLib.Religion.Evil

[Source](../PhilLib/Religion/Evil.lean) · [Guide](Empirical.md) · [PhilLib.Religion.Evil](Audit.md#phillibreligionevil) · 12 entries

Distinguish the conflict involving a gratuitous evil from an evidential challenge with positive joint support.

[9 theorems in this module](Theorems.md#phillibreligionevil)

### [`PhilLib.Evil.Situation`](../PhilLib/Religion/Evil.lean#L18)

`structure` · Each index describes a possible evil. Reasons to permit it include
unavoidable losses of a greater good or the prevention of worse evils.

```lean
PhilLib.Evil.Situation (E : Type) : Type
```

### [`PhilLib.Evil.Knowledge`](../PhilLib/Religion/Evil.lean#L25)

`def` · Complete awareness of the evils that occur.

```lean
PhilLib.Evil.Knowledge {E : Type} (s : PhilLib.Evil.Situation E) : Prop
```

### [`PhilLib.Evil.Power`](../PhilLib/Religion/Evil.lean#L29)

`def` · Every indexed evil lies within the agent's power to prevent.
The index set must exclude logically impossible preventions.

```lean
PhilLib.Evil.Power {E : Type} (s : PhilLib.Evil.Situation E) : Prop
```

### [`PhilLib.Evil.Good`](../PhilLib/Religion/Evil.lean#L32)

`def` · The agent permits a known preventable evil only with sufficient reason.

```lean
PhilLib.Evil.Good {E : Type} (s : PhilLib.Evil.Situation E) : Prop
```

### [`PhilLib.Evil.Attributes`](../PhilLib/Religion/Evil.lean#L36)

`def` · The conjunction of the three local attributes.

```lean
PhilLib.Evil.Attributes {E : Type} (s : PhilLib.Evil.Situation E) : Prop
```

### [`PhilLib.Evil.Gratuitous`](../PhilLib/Religion/Evil.lean#L39)

`def` · At least one evil occurs without a sufficient reason for permission.

```lean
PhilLib.Evil.Gratuitous {E : Type} (s : PhilLib.Evil.Situation E) : Prop
```

### [`PhilLib.Evil.single`](../PhilLib/Religion/Evil.lean#L65)

`def` · A single occurring evil with three independently specified conditions.

```lean
PhilLib.Evil.single (k p r : Prop) : PhilLib.Evil.Situation Unit
```

### [`PhilLib.Evil.Premise`](../PhilLib/Religion/Evil.lean#L82)

`inductive` · Four independently removable commitments in the logical challenge.

```lean
PhilLib.Evil.Premise : Type
```

### [`PhilLib.Evil.clause`](../PhilLib/Religion/Evil.lean#L86)

`def` · Keep the ability, awareness, moral policy and existence claims separate.

```lean
PhilLib.Evil.clause : PhilLib.Evil.Premise → PhilLib.Evil.Situation Unit → Prop
```

### [`PhilLib.Evil.witness`](../PhilLib/Religion/Evil.lean#L93)

`def` · Each deletion is witnessed by one occurring evil.

```lean
PhilLib.Evil.witness : PhilLib.Evil.Premise → PhilLib.Evil.Situation Unit
```

### [`PhilLib.Evil.Excluded`](../PhilLib/Religion/Evil.lean#L120)

`def` · In an equiprobable table, no case realizes both the hypothesis and
the specified evil. The evidence and hypothesis have positive marginals.

```lean
PhilLib.Evil.Excluded (t : PhilLib.Confirmation.Table) : Prop
```

### [`PhilLib.Evil.Against`](../PhilLib/Religion/Evil.lean#L123)

`def` · The evidence favors the complement over the hypothesis.

```lean
PhilLib.Evil.Against (t : PhilLib.Confirmation.Table) : Prop
```

## PhilLib.Religion.Indifference

[Source](../PhilLib/Religion/Indifference.lean) · [Guide](OntologyDepth.md) · [PhilLib.Religion.Indifference](Audit.md#phillibreligionindifference) · 6 entries

Separate the likelihood advantage of indifference over theism from the effect of the evidence on theism against its full complement.

[5 theorems in this module](Theorems.md#phillibreligionindifference)

### [`PhilLib.Evil.Alternatives`](../PhilLib/Religion/Indifference.lean#L18)

`structure` · Three disjoint blocks, each with positive mass. The observation is
possible under theism, so no logical incompatibility is built in.

```lean
PhilLib.Evil.Alternatives : Type
```

### [`PhilLib.Evil.pooled`](../PhilLib/Religion/Indifference.lean#L25)

`def` · The original table pools all alternatives to theism.

```lean
PhilLib.Evil.pooled (m : PhilLib.Evil.Alternatives) : PhilLib.Confirmation.Table
```

### [`PhilLib.Evil.Specific`](../PhilLib/Religion/Indifference.lean#L29)

`def` · The observation favors indifference over theism.

```lean
PhilLib.Evil.Specific (m : PhilLib.Evil.Alternatives) : Prop
```

### [`PhilLib.Evil.BothRivals`](../PhilLib/Religion/Indifference.lean#L32)

`def` · Both blocks of alternatives beat theism individually.

```lean
PhilLib.Evil.BothRivals (m : PhilLib.Evil.Alternatives) : Prop
```

### [`PhilLib.Evil.Neutral`](../PhilLib/Religion/Indifference.lean#L52)

`def` · A residual block neutral between observing and not observing relative
to theism makes the sign of the specific advantage decisive.

```lean
PhilLib.Evil.Neutral (m : PhilLib.Evil.Alternatives) : Prop
```

### [`PhilLib.Evil.contest`](../PhilLib/Religion/Indifference.lean#L68)

`def` · Theism gives equal weight to observation and nonobservation. The two
competitors independently favor or disfavor the observation.

```lean
PhilLib.Evil.contest (i r : Bool) : PhilLib.Evil.Alternatives
```

## PhilLib.Religion.Ontological

[Source](../PhilLib/Religion/Ontological.lean) · [Guide](Ontological.md) · [PhilLib.Religion.Ontological](Audit.md#phillibreligionontological) · 5 entries

The modal argument treats existence as a proposition. Local and global stability are separate assumptions. Symmetry and right Euclideanness license distinct inferences from possible necessity.

[23 theorems in this module](Theorems.md#phillibreligionontological)

### [`PhilLib.Ontological.ToActual`](../PhilLib/Religion/Ontological.lean#L21)

`def` · The schema from possible necessity to truth at the evaluation world.

```lean
PhilLib.Ontological.ToActual.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Ontological.ToNecessary`](../PhilLib/Religion/Ontological.lean#L24)

`def` · The schema from possible necessity to necessity at the evaluation world.

```lean
PhilLib.Ontological.ToNecessary.{u} {W : Type u} (R : PhilLib.Relation W) : Prop
```

### [`PhilLib.Ontological.Stable`](../PhilLib/Religion/Ontological.lean#L77)

`def` · Global stability of the particular proposition p.

```lean
PhilLib.Ontological.Stable.{u} {W : Type u} (R : PhilLib.Relation W) (p : PhilLib.Intension W) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Ontological.Stable.{u} {W : Type u} (R : PhilLib.Relation W) (p : PhilLib.Intension W) : Prop
```

</details>

### [`PhilLib.Ontological.StableAt`](../PhilLib/Religion/Ontological.lean#L80)

`def` · Local form of the shared modal premise, evaluated at w.

```lean
PhilLib.Ontological.StableAt.{u} {W : Type u} (R : PhilLib.Relation W)
  (p : PhilLib.Intension W) : PhilLib.Intension W
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Ontological.StableAt.{u} {W : Type u} (R : PhilLib.Relation W) (p : PhilLib.Intension W) :
  PhilLib.Intension W
```

</details>

### [`PhilLib.Ontological.universal`](../PhilLib/Religion/Ontological.lean#L154)

`def` · A two-world frame with every ordered pair accessible.

```lean
PhilLib.Ontological.universal : PhilLib.Relation Bool
```

## PhilLib.Religion.Prevention

[Source](../PhilLib/Religion/Prevention.lean) · [Guide](OntologyReview.md) · [PhilLib.Religion.Prevention](Audit.md#phillibreligionprevention) · 7 entries

Possible interventions, greater goods foregone and evils at least as bad allowed instead.

[5 theorems in this module](Theorems.md#phillibreligionprevention)

### [`PhilLib.Prevention.Menu`](../PhilLib/Religion/Prevention.lean#L17)

`structure` · The action menu records possible prevention plans, foregone greater
goods and evils at least as bad that would be permitted instead.

```lean
PhilLib.Prevention.Menu (E A : Type) : Type
```

### [`PhilLib.Prevention.Can`](../PhilLib/Religion/Prevention.lean#L25)

`def` · Some plan can prevent this evil.

```lean
PhilLib.Prevention.Can {E A : Type} (m : PhilLib.Prevention.Menu E A) (e : E) : Prop
```

### [`PhilLib.Prevention.Costly`](../PhilLib/Religion/Prevention.lean#L28)

`def` · Every way to prevent this evil comes with at least one of the two costs.

```lean
PhilLib.Prevention.Costly {E A : Type} (m : PhilLib.Prevention.Menu E A) (e : E) : Prop
```

### [`PhilLib.Prevention.Uniform`](../PhilLib/Religion/Prevention.lean#L32)

`def` · One and the same kind of cost attends every prevention plan.

```lean
PhilLib.Prevention.Uniform {E A : Type} (m : PhilLib.Prevention.Menu E A) (e : E) : Prop
```

### [`PhilLib.Prevention.Free`](../PhilLib/Religion/Prevention.lean#L36)

`def` · A plan avoids both costs and would prevent the evil in question.

```lean
PhilLib.Prevention.Free {E A : Type} (m : PhilLib.Prevention.Menu E A) (e : E) : Prop
```

### [`PhilLib.Prevention.situation`](../PhilLib/Religion/Prevention.lean#L40)

`def` · Map plan-level constraints to the previous local attribute model.

```lean
PhilLib.Prevention.situation {E A : Type} (m : PhilLib.Prevention.Menu E A) :
  PhilLib.Evil.Situation E
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Prevention.situation {E A : Type} (m : PhilLib.Prevention.Menu E A) : PhilLib.Evil.Situation E
```

</details>

### [`PhilLib.Prevention.crossed`](../PhilLib/Religion/Prevention.lean#L76)

`def` · Two plans can each incur a different cost.

```lean
PhilLib.Prevention.crossed : PhilLib.Prevention.Menu Unit Bool
```

## PhilLib.Science.Abduction

[Source](../PhilLib/Science/Abduction.lean) · [Guide](Empirical.md) · [PhilLib.Science.Abduction](Audit.md#phillibscienceabduction) · 6 entries

Compare live candidates for a given sample, a unique winner, a quality threshold and full truth.

[7 theorems in this module](Theorems.md#phillibscienceabduction)

### [`PhilLib.Abduction.Pool`](../PhilLib/Science/Abduction.lean#L17)

`structure` · A pool of proposed explanations with a comparative ranking.
Higher natural numbers record better explanatory merit.

```lean
PhilLib.Abduction.Pool (H Q A : Type) : Type
```

### [`PhilLib.Abduction.Live`](../PhilLib/Science/Abduction.lean#L24)

`def` · A live competitor must have been proposed and fit the observations.

```lean
PhilLib.Abduction.Live {H Q A : Type} (p : PhilLib.Abduction.Pool H Q A) (x : H) : Prop
```

### [`PhilLib.Abduction.Best`](../PhilLib/Science/Abduction.lean#L28)

`def` · Ties are allowed for the highest-ranked candidates.

```lean
PhilLib.Abduction.Best {H Q A : Type} (p : PhilLib.Abduction.Pool H Q A) (x : H) : Prop
```

### [`PhilLib.Abduction.Wins`](../PhilLib/Science/Abduction.lean#L32)

`def` · A unique explanatory winner must strictly outrank every live rival.

```lean
PhilLib.Abduction.Wins {H Q A : Type} (p : PhilLib.Abduction.Pool H Q A) (x : H) : Prop
```

### [`PhilLib.Abduction.Accept`](../PhilLib/Science/Abduction.lean#L36)

`def` · A threshold rule accepts only winners of sufficient quality.

```lean
PhilLib.Abduction.Accept {H Q A : Type} (p : PhilLib.Abduction.Pool H Q A) (k : Nat) (x : H) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Abduction.Accept {H Q A : Type} (p : PhilLib.Abduction.Pool H Q A) (k : Nat) (x : H) : Prop
```

</details>

### [`PhilLib.Abduction.contest`](../PhilLib/Science/Abduction.lean#L75)

`def` · One candidate requires a false hidden answer. The other requires the
correct answer. Both accommodate the recorded data.

```lean
PhilLib.Abduction.contest (score : Bool → Nat) : PhilLib.Abduction.Pool Bool (Option Bool) Bool
```

## PhilLib.Science.Adequacy

[Source](../PhilLib/Science/Adequacy.lean) · [Guide](Empirical.md) · [PhilLib.Science.Adequacy](Audit.md#phillibscienceadequacy) · 8 entries

Agreement of a complete model with actuality, all observable answers or a recorded sample, plus distinct belief requirements.

[9 theorems in this module](Theorems.md#phillibscienceadequacy)

### [`PhilLib.Science.Adequacy.Inquiry`](../PhilLib/Science/Adequacy.lean#L17)

`structure` · A domain of observable questions, a current sample and actual answers.

```lean
PhilLib.Science.Adequacy.Inquiry (Q A : Type) : Type
```

### [`PhilLib.Science.Adequacy.Theory`](../PhilLib/Science/Adequacy.lean#L24)

`abbrev` · A theory allows a family of complete models.

```lean
PhilLib.Science.Adequacy.Theory (Q A : Type) : Type
```

### [`PhilLib.Science.Adequacy.Fits`](../PhilLib/Science/Adequacy.lean#L27)

`def` · At least one model gives all answers correctly on a specified domain.

```lean
PhilLib.Science.Adequacy.Fits {Q A : Type} (i : PhilLib.Science.Adequacy.Inquiry Q A)
  (d : Q → Prop) (t : PhilLib.Science.Adequacy.Theory Q A) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.Adequacy.Fits {Q A : Type} (i : PhilLib.Science.Adequacy.Inquiry Q A) (d : Q → Prop)
  (t : PhilLib.Science.Adequacy.Theory Q A) : Prop
```

</details>

### [`PhilLib.Science.Adequacy.TrueTheory`](../PhilLib/Science/Adequacy.lean#L31)

`def` · The actual complete assignment is a model.

```lean
PhilLib.Science.Adequacy.TrueTheory {Q A : Type} (i : PhilLib.Science.Adequacy.Inquiry Q A)
  (t : PhilLib.Science.Adequacy.Theory Q A) : Prop
```

### [`PhilLib.Science.Adequacy.Adequate`](../PhilLib/Science/Adequacy.lean#L34)

`def` · Empirical adequacy requires a single model for all observable answers.

```lean
PhilLib.Science.Adequacy.Adequate {Q A : Type} (i : PhilLib.Science.Adequacy.Inquiry Q A)
  (t : PhilLib.Science.Adequacy.Theory Q A) : Prop
```

### [`PhilLib.Science.Adequacy.ConfirmedData`](../PhilLib/Science/Adequacy.lean#L37)

`def` · Agreement with the data recorded so far.

```lean
PhilLib.Science.Adequacy.ConfirmedData {Q A : Type} (i : PhilLib.Science.Adequacy.Inquiry Q A)
  (t : PhilLib.Science.Adequacy.Theory Q A) : Prop
```

### [`PhilLib.Science.Adequacy.lab`](../PhilLib/Science/Adequacy.lean#L84)

`def` · Two observable questions, one sampled, and one hidden question.

```lean
PhilLib.Science.Adequacy.lab : PhilLib.Science.Adequacy.Inquiry (Option Bool) Bool
```

### [`PhilLib.Science.Adequacy.Believes`](../PhilLib/Science/Adequacy.lean#L108)

`def` · The strength of belief required for acceptance is tested by a set
of epistemic alternatives, one of which may be the actual assignment.

```lean
PhilLib.Science.Adequacy.Believes {Q A : Type} (alternatives p : (Q → A) → Prop) : Prop
```

## PhilLib.Science.Confirmation

[Source](../PhilLib/Science/Confirmation.lean) · [Guide](Interactions.md) · [PhilLib.Science.Confirmation](Audit.md#phillibscienceconfirmation) · 7 entries

Four exact counts represent a hypothesis, its complement and evidence in a finite equiprobable space. Positive totals ensure meaningful comparisons of prior, posterior and likelihoods.

[7 theorems in this module](Theorems.md#phillibscienceconfirmation)

### [`PhilLib.Confirmation.Table`](../PhilLib/Science/Confirmation.lean#L16)

`structure` · Rows distinguish H from its complement. Columns distinguish E from its complement.

```lean
PhilLib.Confirmation.Table : Type
```

### [`PhilLib.Confirmation.Raises`](../PhilLib/Science/Confirmation.lean#L26)

`def` · The posterior probability of the hypothesis exceeds its prior.

```lean
PhilLib.Confirmation.Raises (t : PhilLib.Confirmation.Table) : Prop
```

### [`PhilLib.Confirmation.Favors`](../PhilLib/Science/Confirmation.lean#L30)

`def` · The evidence is more likely given the hypothesis than given its complement.

```lean
PhilLib.Confirmation.Favors (t : PhilLib.Confirmation.Table) : Prop
```

### [`PhilLib.Confirmation.PositiveAssociation`](../PhilLib/Science/Confirmation.lean#L33)

`def` · The product of the concordant cell counts exceeds that of the discordant cells.

```lean
PhilLib.Confirmation.PositiveAssociation (t : PhilLib.Confirmation.Table) : Prop
```

### [`PhilLib.Confirmation.Probable`](../PhilLib/Science/Confirmation.lean#L36)

`def` · Posterior probability above one half, without comparison to the prior.

```lean
PhilLib.Confirmation.Probable (t : PhilLib.Confirmation.Table) : Prop
```

### [`PhilLib.Confirmation.Predicts`](../PhilLib/Science/Confirmation.lean#L39)

`def` · H entails E and E is not a tautology in the sample space.

```lean
PhilLib.Confirmation.Predicts (t : PhilLib.Confirmation.Table) : Prop
```

### [`PhilLib.Confirmation.complement`](../PhilLib/Science/Confirmation.lean#L85)

`def` · Replacing H by its complement preserves the domain of admissible tables.

```lean
PhilLib.Confirmation.complement (t : PhilLib.Confirmation.Table) : PhilLib.Confirmation.Table
```

## PhilLib.Science.Explanation

[Source](../PhilLib/Science/Explanation.lean) · [Guide](Empirical.md) · [PhilLib.Science.Explanation](Audit.md#phillibscienceexplanation) · 10 entries

A one-law semantic test of deductive-nomological explanation and an intervention-sensitive refinement.

[10 theorems in this module](Theorems.md#phillibscienceexplanation)

### [`PhilLib.Explanation.Argument`](../PhilLib/Science/Explanation.lean#L18)

`structure` · A proposed derivation. The explanandum is treated as observable.
Lawhood can be withheld even from an actual generalization.

```lean
PhilLib.Explanation.Argument (W : Type) : Type
```

### [`PhilLib.Explanation.Derives`](../PhilLib/Science/Explanation.lean#L27)

`def` · Every valuation satisfying both premises satisfies the explanandum.

```lean
PhilLib.Explanation.Derives {W : Type} (a : PhilLib.Explanation.Argument W) : Prop
```

### [`PhilLib.Explanation.Needed`](../PhilLib/Science/Explanation.lean#L31)

`def` · Deleting the law destroys validity.

```lean
PhilLib.Explanation.Needed {W : Type} (a : PhilLib.Explanation.Argument W) : Prop
```

### [`PhilLib.Explanation.Testable`](../PhilLib/Science/Explanation.lean#L35)

`def` · There is an observable outcome which the explanans rules out.
Observations here are restricted to whether the result obtains.

```lean
PhilLib.Explanation.Testable {W : Type} (a : PhilLib.Explanation.Argument W) : Prop
```

### [`PhilLib.Explanation.SoundPremises`](../PhilLib/Science/Explanation.lean#L39)

`def` · Both constituents of the explanans hold in the actual case.

```lean
PhilLib.Explanation.SoundPremises {W : Type} (a : PhilLib.Explanation.Argument W) : Prop
```

### [`PhilLib.Explanation.DN`](../PhilLib/Science/Explanation.lean#L42)

`def` · Deduction, essential law, empirical content and actual premises.

```lean
PhilLib.Explanation.DN {W : Type} (a : PhilLib.Explanation.Argument W) : Prop
```

### [`PhilLib.Explanation.DirectedDN`](../PhilLib/Science/Explanation.lean#L46)

`def` · A further directional test, which could come from a causal model.

```lean
PhilLib.Explanation.DirectedDN {W : Type} (a : PhilLib.Explanation.Argument W) : Prop
```

### [`PhilLib.Explanation.prediction`](../PhilLib/Science/Explanation.lean#L68)

`def` · A valid explanation can be tested by treating its initial conditions
as auxiliary assumptions in a prediction from the law.

```lean
PhilLib.Explanation.prediction {W : Type} (a : PhilLib.Explanation.Argument W)
  (h : PhilLib.Explanation.Derives a) : PhilLib.Falsification.Test W Unit
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Explanation.prediction {W : Type} (a : PhilLib.Explanation.Argument W)
  (h : @PhilLib.Explanation.Derives W a) : PhilLib.Falsification.Test W Unit
```

</details>

### [`PhilLib.Explanation.pole`](../PhilLib/Science/Explanation.lean#L80)

`def` · Two possible heights and shadow lengths at a fixed solar elevation.
The law relates matching levels. The stipulated direction runs from
height to shadow, even when the inference is reversed.

```lean
PhilLib.Explanation.pole (forward : Bool) (lawhood : Prop) :
  PhilLib.Explanation.Argument (Bool × Bool)
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Explanation.pole (forward : Bool) (lawhood : Prop) : PhilLib.Explanation.Argument (Prod Bool Bool)
```

</details>

### [`PhilLib.Explanation.manipulation`](../PhilLib/Science/Explanation.lean#L113)

`def` · Natural height is the background. Setting height changes the shadow.
When the shadow is set externally instead, height stays at its natural
level. This is the response asymmetry imposed by the two interventions.

```lean
PhilLib.Explanation.manipulation (forward : Bool) : PhilLib.Science.Model Bool Bool Bool
```

## PhilLib.Science.Falsification

[Source](../PhilLib/Science/Falsification.lean) · [Guide](Empirical.md) · [PhilLib.Science.Falsification](Audit.md#phillibsciencefalsification) · 7 entries

A deductive prediction from a theory and an arbitrary family of auxiliaries, and tests of universal laws.

[7 theorems in this module](Theorems.md#phillibsciencefalsification)

### [`PhilLib.Falsification.Test`](../PhilLib/Science/Falsification.lean#L14)

`structure` · A prediction is made by a hypothesis together with all its auxiliaries.
The worlds record possible assignments. The observed world is designated.

```lean
PhilLib.Falsification.Test (W I : Type) : Type
```

### [`PhilLib.Falsification.Risk`](../PhilLib/Science/Falsification.lean#L22)

`def` · The observational prediction could fail.

```lean
PhilLib.Falsification.Risk {W I : Type} (t : PhilLib.Falsification.Test W I) : Prop
```

### [`PhilLib.Falsification.Failed`](../PhilLib/Science/Falsification.lean#L25)

`def` · The prediction fails at the designated world.

```lean
PhilLib.Falsification.Failed {W I : Type} (t : PhilLib.Falsification.Test W I) : Prop
```

### [`PhilLib.Falsification.Refuted`](../PhilLib/Science/Falsification.lean#L28)

`def` · The hypothesis is false at the designated world.

```lean
PhilLib.Falsification.Refuted {W I : Type} (t : PhilLib.Falsification.Test W I) : Prop
```

### [`PhilLib.Falsification.Broken`](../PhilLib/Science/Falsification.lean#L31)

`def` · At least one auxiliary is false there.

```lean
PhilLib.Falsification.Broken {W I : Type} (t : PhilLib.Falsification.Test W I) : Prop
```

### [`PhilLib.Falsification.conjunction`](../PhilLib/Science/Falsification.lean#L52)

`def` · The prediction is exactly the conjunction of the two inputs.
Both occurrences of failure therefore have the same observed verdict.

```lean
PhilLib.Falsification.conjunction (x : Bool × Bool) :
  PhilLib.Falsification.Test (Bool × Bool) Unit
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Falsification.conjunction (x : Prod Bool Bool) : PhilLib.Falsification.Test (Prod Bool Bool) Unit
```

</details>

### [`PhilLib.Falsification.Essential`](../PhilLib/Science/Falsification.lean#L89)

`def` · Which assumptions belong in a failed package can be tested by
allowing the world to change when one component is withdrawn.

```lean
PhilLib.Falsification.Essential {W I : Type} (t : PhilLib.Falsification.Test W I) (i : I) : Prop
```

## PhilLib.Science.Graphs

[Source](../PhilLib/Science/Graphs.lean) · [Guide](Empirical.md) · [PhilLib.Science.Graphs](Audit.md#phillibsciencegraphs) · 6 entries

Structural parents and intervention in a deterministic three-node graph, with exact stratified identification.

[8 theorems in this module](Theorems.md#phillibsciencegraphs)

### [`PhilLib.Science.Graph.Direct`](../PhilLib/Science/Graphs.lean#L18)

`def` · A direct edge from treatment X to outcome Y.

```lean
PhilLib.Science.Graph.Direct {U X Y : Type} (m : PhilLib.Science.Model U X Y) : Prop
```

### [`PhilLib.Science.Graph.Background`](../PhilLib/Science/Graphs.lean#L22)

`def` · A direct edge from the background U to outcome Y.

```lean
PhilLib.Science.Graph.Background {U X Y : Type} (m : PhilLib.Science.Model U X Y) : Prop
```

### [`PhilLib.Science.Graph.Fork`](../PhilLib/Science/Graphs.lean#L26)

`def` · U has outgoing edges into treatment and outcome.

```lean
PhilLib.Science.Graph.Fork {U X Y : Type} (m : PhilLib.Science.Model U X Y) : Prop
```

### [`PhilLib.Science.Graph.surgery`](../PhilLib/Science/Graphs.lean#L43)

`def` · Perfect surgery on treatment cuts its incoming edge from U.

```lean
PhilLib.Science.Graph.surgery {U X Y : Type} (x : X) (m : PhilLib.Science.Model U X Y) :
  PhilLib.Science.Model U X Y
```

### [`PhilLib.Science.Graph.Overlap`](../PhilLib/Science/Graphs.lean#L78)

`def` · Every stratum represented in the population receives x somewhere.

```lean
PhilLib.Science.Graph.Overlap {U X Z : Type} (z : U → Z) (x : X) (a : U → X) : Prop
```

### [`PhilLib.Science.Graph.Identifies`](../PhilLib/Science/Graphs.lean#L83)

`def` · The response depends on the background only through stratum Z.
For a fixed assignment, can every response at x be recovered?

```lean
PhilLib.Science.Graph.Identifies {U X Z : Type} (z : U → Z) (x : X) (a : U → X) (Y : Type) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.Graph.Identifies {U X Z : Type} (z : U → Z) (x : X) (a : U → X) (Y : Type) : Prop
```

</details>

## PhilLib.Science.Identification

[Source](../PhilLib/Science/Identification.lean) · [Guide](Bridges.md) · [PhilLib.Science.Identification](Audit.md#phillibscienceidentification) · 3 entries

Equality of observational records induces an S5 information partition. Knowledge of a target means constancy on each cell and can be tested by arbitrary predicates on target values.

[13 theorems in this module](Theorems.md#phillibscienceidentification)

### [`PhilLib.Identification.Indistinguishable`](../PhilLib/Science/Identification.lean#L21)

`def` · Two possible states are indistinguishable when their records coincide.

```lean
PhilLib.Identification.Indistinguishable {X B : Type} (obs : X → B) : PhilLib.Relation X
```

### [`PhilLib.Identification.Known`](../PhilLib/Science/Identification.lean#L28)

`def` · The target's actual value is known at each state.

```lean
PhilLib.Identification.Known {X B C : Type} (obs : X → B) (target : X → C) : Prop
```

### [`PhilLib.Identification.Tests`](../PhilLib/Science/Identification.lean#L32)

`def` · Every true claim about the target passes the observer's knowledge test.

```lean
PhilLib.Identification.Tests {X B C : Type} (obs : X → B) (target : X → C) : Prop
```

## PhilLib.Science.Intervention

[Source](../PhilLib/Science/Intervention.lean) · [Guide](Models.md) · [PhilLib.Science.Intervention](Audit.md#phillibscienceintervention) · 8 entries

Deterministic equations assign a treatment and response for each background state. An intervention fixes treatment. The identification result assumes homogeneous responses and coverage of the requested treatment.

[6 theorems in this module](Theorems.md#phillibscienceintervention)

### [`PhilLib.Science.Model`](../PhilLib/Science/Intervention.lean#L15)

`structure` · The background determines X. The response Y can depend on both the background and X.

```lean
PhilLib.Science.Model (U X Y : Type) : Type
```

### [`PhilLib.Science.observe`](../PhilLib/Science/Intervention.lean#L20)

`def` · The complete record of natural observations.

```lean
PhilLib.Science.observe {U X Y : Type} (m : PhilLib.Science.Model U X Y) (u : U) : X × Y
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.observe {U X Y : Type} (m : PhilLib.Science.Model U X Y) (u : U) : Prod X Y
```

</details>

### [`PhilLib.Science.intervene`](../PhilLib/Science/Intervention.lean#L24)

`def` · Intervention replaces the treatment equation while preserving the response function.

```lean
PhilLib.Science.intervene {U X Y : Type} (x : X) (m : PhilLib.Science.Model U X Y) (u : U) : Y
```

### [`PhilLib.Science.direct`](../PhilLib/Science/Intervention.lean#L31)

`def` · Two models give identical observations on the same background states.

```lean
PhilLib.Science.direct : PhilLib.Science.Model Bool Bool Bool
```

### [`PhilLib.Science.commonCause`](../PhilLib/Science/Intervention.lean#L33)

`def` · A shared background determines treatment and outcome with no treatment effect.

```lean
PhilLib.Science.commonCause : PhilLib.Science.Model Bool Bool Bool
```

### [`PhilLib.Science.Homogeneous`](../PhilLib/Science/Intervention.lean#L50)

`structure` · Each treatment has a constant response across backgrounds. This is stronger than statistical unconfoundedness.

```lean
PhilLib.Science.Homogeneous (U X Y : Type) : Type
```

### [`PhilLib.Science.Homogeneous.toModel`](../PhilLib/Science/Intervention.lean#L55)

`def` · Embed a homogeneous response in the larger class of causal models.

```lean
PhilLib.Science.Homogeneous.toModel {U X Y : Type} (m : PhilLib.Science.Homogeneous U X Y) :
  PhilLib.Science.Model U X Y
```

### [`PhilLib.Science.Covered`](../PhilLib/Science/Intervention.lean#L59)

`abbrev` · Only the treatment value of interest needs to occur in the data.

```lean
PhilLib.Science.Covered {X : Type} (U Y : Type) (x : X) : Type
```

## PhilLib.Science.Mediation

[Source](../PhilLib/Science/Mediation.lean) · [Guide](KnowledgeDepth.md) · [PhilLib.Science.Mediation](Audit.md#phillibsciencemediation) · 6 entries

Separate a direct intervention contrast from a total change after substituting a mediator equation.

[6 theorems in this module](Theorems.md#phillibsciencemediation)

### [`PhilLib.Science.Mediation.System`](../PhilLib/Science/Mediation.lean#L18)

`structure` · An ordered system of treatment, mediator and outcome equations.

```lean
PhilLib.Science.Mediation.System (U X Z Y : Type) : Type
```

### [`PhilLib.Science.Mediation.reduced`](../PhilLib/Science/Mediation.lean#L24)

`def` · Substitute the mediator equation to recover the two-variable model.

```lean
PhilLib.Science.Mediation.reduced {U X Z Y : Type}
  (m : PhilLib.Science.Mediation.System U X Z Y) : PhilLib.Science.Model U X Y
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.Mediation.reduced {U X Z Y : Type} (m : PhilLib.Science.Mediation.System U X Z Y) :
  PhilLib.Science.Model U X Y
```

</details>

### [`PhilLib.Science.Mediation.fixed`](../PhilLib/Science/Mediation.lean#L28)

`def` · Intervene on the mediator, keeping the same value for both treatments.

```lean
PhilLib.Science.Mediation.fixed {U X Z Y : Type} (m : PhilLib.Science.Mediation.System U X Z Y)
  (z : Z) : PhilLib.Science.Model U X Y
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.Mediation.fixed {U X Z Y : Type} (m : PhilLib.Science.Mediation.System U X Z Y) (z : Z) :
  PhilLib.Science.Model U X Y
```

</details>

### [`PhilLib.Science.Mediation.Total`](../PhilLib/Science/Mediation.lean#L32)

`def` · At least one unit has a nonzero total contrast.

```lean
PhilLib.Science.Mediation.Total {U X Z Y : Type}
  (m : PhilLib.Science.Mediation.System U X Z Y) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.Mediation.Total {U X Z Y : Type} (m : PhilLib.Science.Mediation.System U X Z Y) : Prop
```

</details>

### [`PhilLib.Science.Mediation.Controlled`](../PhilLib/Science/Mediation.lean#L35)

`def` · Some joint intervention detects a direct path to the outcome.

```lean
PhilLib.Science.Mediation.Controlled {U X Z Y : Type}
  (m : PhilLib.Science.Mediation.System U X Z Y) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.Mediation.Controlled {U X Z Y : Type} (m : PhilLib.Science.Mediation.System U X Z Y) : Prop
```

</details>

### [`PhilLib.Science.Mediation.Natural`](../PhilLib/Science/Mediation.lean#L38)

`def` · A direct contrast at the mediator value obtained under baseline x.

```lean
PhilLib.Science.Mediation.Natural {U X Z Y : Type}
  (m : PhilLib.Science.Mediation.System U X Z Y) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.Mediation.Natural {U X Z Y : Type} (m : PhilLib.Science.Mediation.System U X Z Y) : Prop
```

</details>

## PhilLib.Science.NicodDirect

[Source](../PhilLib/Science/NicodDirect.lean) · [Guide](KnowledgeReview.md) · [PhilLib.Science.NicodDirect](Audit.md#phillibsciencenicoddirect) · 3 entries

Separate support directly supplied by a positive instance from support mediated by pointwise equivalent presentations.

[10 theorems in this module](Theorems.md#phillibsciencenicoddirect)

### [`PhilLib.Nicod.Direct`](../PhilLib/Science/NicodDirect.lean#L17)

`def` · A directly positive instance supplies both attributes in this presentation.

```lean
PhilLib.Nicod.Direct {A : Type} : PhilLib.Ravens.Rule A
```

### [`PhilLib.Nicod.Transfer`](../PhilLib/Science/NicodDirect.lean#L20)

`def` · Close an arbitrary support rule under pointwise equivalent presentations.

```lean
PhilLib.Nicod.Transfer {A : Type} (r : PhilLib.Ravens.Rule A) : PhilLib.Ravens.Rule A
```

### [`PhilLib.Nicod.Extends`](../PhilLib/Science/NicodDirect.lean#L24)

`def` · Every judgment licensed by the first rule is licensed by the second.

```lean
PhilLib.Nicod.Extends {A : Type} (r s : PhilLib.Ravens.Rule A) : Prop
```

## PhilLib.Science.RavenScope

[Source](../PhilLib/Science/RavenScope.lean) · [Guide](RavenScope.md) · [PhilLib.Science.RavenScope](Audit.md#phillibscienceravenscope) · 16 entries

One law on four observation types is tested against a common seven-cell frequency model. Agreement means matching every positive verdict. Selection conditions on the observed object being nonblack.

[23 theorems in this module](Theorems.md#phillibscienceravenscope)

### [`PhilLib.Ravens.Scope.Weak`](../PhilLib/Science/RavenScope.lean#L19)

`def` · Nicod's positive clause and exclusion of counterexamples, with contraposition.

```lean
PhilLib.Ravens.Scope.Weak {A : Type} (r : PhilLib.Ravens.Rule A) : Prop
```

### [`PhilLib.Ravens.Scope.Full`](../PhilLib/Science/RavenScope.lean#L23)

`def` · The corresponding package requiring invariance under pointwise agreement.

```lean
PhilLib.Ravens.Scope.Full {A : Type} (r : PhilLib.Ravens.Rule A) : Prop
```

### [`PhilLib.Ravens.Scope.extend`](../PhilLib/Science/RavenScope.lean#L27)

`def` · Support every matching pair, plus any satisfying observation selected by S.

```lean
PhilLib.Ravens.Scope.extend {A : Type} (S : A → Prop) : PhilLib.Ravens.Rule A
```

### [`PhilLib.Ravens.Scope.Sample`](../PhilLib/Science/RavenScope.lean#L66)

`structure` · Multiplicities by truth of the hypothesis and identity of the first object.
Each row starts with black ravens, black shoes and white shoes. Only the rival
row can contain white ravens. Every observation has positive marginal mass.

```lean
PhilLib.Ravens.Scope.Sample : Type
```

### [`PhilLib.Ravens.Scope.Sample.hit`](../PhilLib/Science/RavenScope.lean#L79)

`def` · Counts in the row where both objects satisfy the law.

```lean
PhilLib.Ravens.Scope.Sample.hit (s : PhilLib.Ravens.Scope.Sample) :
  PhilLib.Ravens.Observation → Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Ravens.Scope.Sample.hit (s : PhilLib.Ravens.Scope.Sample) : PhilLib.Ravens.Observation → Nat
```

</details>

### [`PhilLib.Ravens.Scope.Sample.miss`](../PhilLib/Science/RavenScope.lean#L86)

`def` · Counts in the row where at least one object falsifies the law.

```lean
PhilLib.Ravens.Scope.Sample.miss (s : PhilLib.Ravens.Scope.Sample) :
  PhilLib.Ravens.Observation → Nat
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Ravens.Scope.Sample.miss (s : PhilLib.Ravens.Scope.Sample) : PhilLib.Ravens.Observation → Nat
```

</details>

### [`PhilLib.Ravens.Scope.Sample.yes`](../PhilLib/Science/RavenScope.lean#L93)

`def` · Number of samples satisfying the hypothesis.

```lean
PhilLib.Ravens.Scope.Sample.yes (s : PhilLib.Ravens.Scope.Sample) : Nat
```

### [`PhilLib.Ravens.Scope.Sample.no`](../PhilLib/Science/RavenScope.lean#L96)

`def` · Number of samples falsifying the hypothesis.

```lean
PhilLib.Ravens.Scope.Sample.no (s : PhilLib.Ravens.Scope.Sample) : Nat
```

### [`PhilLib.Ravens.Scope.Sample.table`](../PhilLib/Science/RavenScope.lean#L110)

`def` · Collapse one evidence column against the other three, preserving both row totals.

```lean
PhilLib.Ravens.Scope.Sample.table (s : PhilLib.Ravens.Scope.Sample)
  (x : PhilLib.Ravens.Observation) : PhilLib.Confirmation.Table
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Ravens.Scope.Sample.table (s : PhilLib.Ravens.Scope.Sample) (x : PhilLib.Ravens.Observation) :
  PhilLib.Confirmation.Table
```

</details>

### [`PhilLib.Ravens.Scope.Supports`](../PhilLib/Science/RavenScope.lean#L120)

`def` · Evidence x raises the probability of the law in this population.

```lean
PhilLib.Ravens.Scope.Supports (s : PhilLib.Ravens.Scope.Sample)
  (x : PhilLib.Ravens.Observation) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Ravens.Scope.Supports (s : PhilLib.Ravens.Scope.Sample) (x : PhilLib.Ravens.Observation) : Prop
```

</details>

### [`PhilLib.Ravens.Scope.WeakFit`](../PhilLib/Science/RavenScope.lean#L139)

`def` · The weaker package can reproduce the positive support verdict for every object.

```lean
PhilLib.Ravens.Scope.WeakFit (s : PhilLib.Ravens.Scope.Sample) : Prop
```

### [`PhilLib.Ravens.Scope.FullFit`](../PhilLib/Science/RavenScope.lean#L142)

`def` · The stronger package can reproduce the positive support verdict for every object.

```lean
PhilLib.Ravens.Scope.FullFit (s : PhilLib.Ravens.Scope.Sample) : Prop
```

### [`PhilLib.Ravens.Scope.RavenNeutral`](../PhilLib/Science/RavenScope.lean#L196)

`def` · The first object is equally likely to be a raven in the two rows.
Every raven in the H row is black.

```lean
PhilLib.Ravens.Scope.RavenNeutral (s : PhilLib.Ravens.Scope.Sample) : Prop
```

### [`PhilLib.Ravens.Scope.Neutral`](../PhilLib/Science/RavenScope.lean#L200)

`def` · Observing x leaves the probability of H unchanged.

```lean
PhilLib.Ravens.Scope.Neutral (x : PhilLib.Ravens.Observation)
  (s : PhilLib.Ravens.Scope.Sample) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Ravens.Scope.Neutral (x : PhilLib.Ravens.Observation) (s : PhilLib.Ravens.Scope.Sample) : Prop
```

</details>

### [`PhilLib.Ravens.Scope.RavenOnly`](../PhilLib/Science/RavenScope.lean#L203)

`def` · Only a black raven gives positive support. The two shoes may be neutral or adverse.

```lean
PhilLib.Ravens.Scope.RavenOnly (s : PhilLib.Ravens.Scope.Sample) : Prop
```

### [`PhilLib.Ravens.Scope.nonblackTable`](../PhilLib/Science/RavenScope.lean#L308)

`def` · Condition on a nonblack first object, then test whether it is a nonraven.
The two retained columns are white shoe and white raven. A positive white-shoe
count in the H row keeps H possible after conditioning.

```lean
PhilLib.Ravens.Scope.nonblackTable (s : { s // 0 < s.yesWhiteShoe }) :
  PhilLib.Confirmation.Table
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Ravens.Scope.nonblackTable
  (s :
    @Subtype PhilLib.Ravens.Scope.Sample fun s =>
      @LT.lt Nat instLTNat (@OfNat.ofNat Nat (nat_lit 0) (instOfNatNat (nat_lit 0))) s.yesWhiteShoe) :
  PhilLib.Confirmation.Table
```

</details>

## PhilLib.Science.Ravens

[Source](../PhilLib/Science/Ravens.lean) · [Guide](Ravens.md) · [PhilLib.Science.Ravens](Audit.md#phillibscienceravens) · 18 entries

Positive support rules compare contraposition with full pointwise invariance on an observation type. A two-object model tests Bayesian agreement for one law and one white-shoe observation.

[23 theorems in this module](Theorems.md#phillibscienceravens)

### [`PhilLib.Ravens.Law`](../PhilLib/Science/Ravens.lean#L17)

`structure` · A presentation of a law by antecedent and consequent predicates.

```lean
PhilLib.Ravens.Law (A : Type) : Type
```

### [`PhilLib.Ravens.Law.holds`](../PhilLib/Science/Ravens.lean#L24)

`def` · Evaluate the material conditional at a single object.

```lean
PhilLib.Ravens.Law.holds {A : Type} (h : PhilLib.Ravens.Law A) (x : A) : Prop
```

### [`PhilLib.Ravens.Law.contrapose`](../PhilLib/Science/Ravens.lean#L27)

`def` · Negate both predicates and reverse their order.

```lean
PhilLib.Ravens.Law.contrapose {A : Type} (h : PhilLib.Ravens.Law A) : PhilLib.Ravens.Law A
```

### [`PhilLib.Ravens.Rule`](../PhilLib/Science/Ravens.lean#L37)

`abbrev` · A positive confirmation judgment for a presentation and an observed object.

```lean
PhilLib.Ravens.Rule (A : Type) : Type
```

### [`PhilLib.Ravens.Positive`](../PhilLib/Science/Ravens.lean#L40)

`def` · Positive clause of Nicod's criterion, with no assumption about other cases.

```lean
PhilLib.Ravens.Positive {A : Type} (r : PhilLib.Ravens.Rule A) : Prop
```

### [`PhilLib.Ravens.ContrapositiveInvariant`](../PhilLib/Science/Ravens.lean#L44)

`def` · The presentation and its contrapositive receive the same positive support.

```lean
PhilLib.Ravens.ContrapositiveInvariant {A : Type} (r : PhilLib.Ravens.Rule A) : Prop
```

### [`PhilLib.Ravens.Invariant`](../PhilLib/Science/Ravens.lean#L48)

`def` · Presentations agreeing pointwise on the observation type receive the same support.

```lean
PhilLib.Ravens.Invariant {A : Type} (r : PhilLib.Ravens.Rule A) : Prop
```

### [`PhilLib.Ravens.ExcludesCounterexamples`](../PhilLib/Science/Ravens.lean#L52)

`def` · Observations falsifying the conditional cannot positively confirm it.

```lean
PhilLib.Ravens.ExcludesCounterexamples {A : Type} (r : PhilLib.Ravens.Rule A) : Prop
```

### [`PhilLib.Ravens.Irrelevant`](../PhilLib/Science/Ravens.lean#L56)

`def` · For the designated law, a non-instance of its antecedent gives no positive support.

```lean
PhilLib.Ravens.Irrelevant {A : Type} (h : PhilLib.Ravens.Law A) (r : PhilLib.Ravens.Rule A) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Ravens.Irrelevant {A : Type} (h : PhilLib.Ravens.Law A) (r : PhilLib.Ravens.Rule A) : Prop
```

</details>

### [`PhilLib.Ravens.matching`](../PhilLib/Science/Ravens.lean#L65)

`def` · Support a law exactly when its predicates have the same truth value on the object.

```lean
PhilLib.Ravens.matching {A : Type} : PhilLib.Ravens.Rule A
```

### [`PhilLib.Ravens.Observation`](../PhilLib/Science/Ravens.lean#L209)

`inductive` · Two colors crossed with ravens and shoes.

```lean
PhilLib.Ravens.Observation : Type
```

### [`PhilLib.Ravens.ravensBlack`](../PhilLib/Science/Ravens.lean#L216)

`def` · The law whose antecedent is being a raven and whose consequent is being black.

```lean
PhilLib.Ravens.ravensBlack : PhilLib.Ravens.Law PhilLib.Ravens.Observation
```

### [`PhilLib.Ravens.World`](../PhilLib/Science/Ravens.lean#L237)

`abbrev` · A possible sample consisting of two ordered objects.

```lean
PhilLib.Ravens.World : Type
```

### [`PhilLib.Ravens.Hypothesis`](../PhilLib/Science/Ravens.lean#L240)

`def` · Both objects satisfy the universal conditional about ravens.

```lean
PhilLib.Ravens.Hypothesis (w : PhilLib.Ravens.World) : Prop
```

### [`PhilLib.Ravens.Evidence`](../PhilLib/Science/Ravens.lean#L242)

`def` · The first of the two observed objects is a white shoe.

```lean
PhilLib.Ravens.Evidence (w : PhilLib.Ravens.World) : Prop
```

### [`PhilLib.Ravens.cell`](../PhilLib/Science/Ravens.lean#L252)

`def` · Counts in the four cells defined by the actual hypothesis and observation.

```lean
PhilLib.Ravens.cell (t : PhilLib.Confirmation.Table) : Bool → Bool → Nat
```

### [`PhilLib.Ravens.Admissible`](../PhilLib/Science/Ravens.lean#L259)

`def` · A table can assign positive count only to realizable cells. Repeated samples are allowed.

```lean
PhilLib.Ravens.Admissible (t : PhilLib.Confirmation.Table) : Prop
```

### [`PhilLib.Ravens.Agrees`](../PhilLib/Science/Ravens.lean#L285)

`def` · A local agreement constraint for one observation and one hypothesis.
Other evidential judgments of the rule remain unspecified.

```lean
PhilLib.Ravens.Agrees (t : PhilLib.Confirmation.Table)
  (r : PhilLib.Ravens.Rule PhilLib.Ravens.Observation) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Ravens.Agrees (t : PhilLib.Confirmation.Table) (r : PhilLib.Ravens.Rule PhilLib.Ravens.Observation) :
  Prop
```

</details>

## PhilLib.Science.StructuralAdequacy

[Source](../PhilLib/Science/StructuralAdequacy.lean) · [Guide](KnowledgeReview.md) · [PhilLib.Science.StructuralAdequacy](Audit.md#phillibsciencestructuraladequacy) · 11 entries

Structural fit on observable and full domains using one common permutation of a binary relational model.

[10 theorems in this module](Theorems.md#phillibsciencestructuraladequacy)

### [`PhilLib.Science.StructureFit.Renaming`](../PhilLib/Science/StructuralAdequacy.lean#L17)

`structure` · A permutation of the entities preserving the observable domain.

```lean
PhilLib.Science.StructureFit.Renaming {D : Type}
  (i : PhilLib.Science.Adequacy.Inquiry (D × D) Bool) : Type
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.StructureFit.Renaming {D : Type} (i : PhilLib.Science.Adequacy.Inquiry (Prod D D) Bool) : Type
```

</details>

### [`PhilLib.Science.StructureFit.unchanged`](../PhilLib/Science/StructuralAdequacy.lean#L25)

`def` · Keep the original labels.

```lean
PhilLib.Science.StructureFit.unchanged {D : Type}
  (i : PhilLib.Science.Adequacy.Inquiry (D × D) Bool) : PhilLib.Science.StructureFit.Renaming i
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.StructureFit.unchanged {D : Type} (i : PhilLib.Science.Adequacy.Inquiry (Prod D D) Bool) :
  @PhilLib.Science.StructureFit.Renaming D i
```

</details>

### [`PhilLib.Science.StructureFit.rename`](../PhilLib/Science/StructuralAdequacy.lean#L29)

`def` · Evaluate the edge after relabeling both endpoints.

```lean
PhilLib.Science.StructureFit.rename {D : Type}
  {i : PhilLib.Science.Adequacy.Inquiry (D × D) Bool}
  (s : PhilLib.Science.StructureFit.Renaming i) (m : D × D → Bool) (q : D × D) : Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.StructureFit.rename {D : Type} {i : PhilLib.Science.Adequacy.Inquiry (Prod D D) Bool}
  (s : @PhilLib.Science.StructureFit.Renaming D i) (m : Prod D D → Bool) (q : Prod D D) : Bool
```

</details>

### [`PhilLib.Science.StructureFit.FitsUpTo`](../PhilLib/Science/StructuralAdequacy.lean#L33)

`def` · The same permutation and model must serve all queries in the domain.

```lean
PhilLib.Science.StructureFit.FitsUpTo {D : Type}
  (i : PhilLib.Science.Adequacy.Inquiry (D × D) Bool) (d : D × D → Prop)
  (t : PhilLib.Science.Adequacy.Theory (D × D) Bool) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.StructureFit.FitsUpTo {D : Type} (i : PhilLib.Science.Adequacy.Inquiry (Prod D D) Bool)
  (d : Prod D D → Prop) (t : PhilLib.Science.Adequacy.Theory (Prod D D) Bool) : Prop
```

</details>

### [`PhilLib.Science.StructureFit.Structural`](../PhilLib/Science/StructuralAdequacy.lean#L38)

`def` · Structural agreement even on the hidden part of the model.

```lean
PhilLib.Science.StructureFit.Structural {D : Type}
  (i : PhilLib.Science.Adequacy.Inquiry (D × D) Bool)
  (t : PhilLib.Science.Adequacy.Theory (D × D) Bool) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.StructureFit.Structural {D : Type} (i : PhilLib.Science.Adequacy.Inquiry (Prod D D) Bool)
  (t : PhilLib.Science.Adequacy.Theory (Prod D D) Bool) : Prop
```

</details>

### [`PhilLib.Science.StructureFit.Empirical`](../PhilLib/Science/StructuralAdequacy.lean#L41)

`def` · Agreement up to isomorphism on the observable domain only.

```lean
PhilLib.Science.StructureFit.Empirical {D : Type}
  (i : PhilLib.Science.Adequacy.Inquiry (D × D) Bool)
  (t : PhilLib.Science.Adequacy.Theory (D × D) Bool) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.StructureFit.Empirical {D : Type} (i : PhilLib.Science.Adequacy.Inquiry (Prod D D) Bool)
  (t : PhilLib.Science.Adequacy.Theory (Prod D D) Bool) : Prop
```

</details>

### [`PhilLib.Science.StructureFit.Closed`](../PhilLib/Science/StructuralAdequacy.lean#L44)

`def` · The theory already includes every admissible relabeling of each model.

```lean
PhilLib.Science.StructureFit.Closed {D : Type}
  (i : PhilLib.Science.Adequacy.Inquiry (D × D) Bool)
  (t : PhilLib.Science.Adequacy.Theory (D × D) Bool) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.StructureFit.Closed {D : Type} (i : PhilLib.Science.Adequacy.Inquiry (Prod D D) Bool)
  (t : PhilLib.Science.Adequacy.Theory (Prod D D) Bool) : Prop
```

</details>

### [`PhilLib.Science.StructureFit.network`](../PhilLib/Science/StructuralAdequacy.lean#L70)

`def` · A directed edge into the second vertex, including a hidden self-loop.
All pairs of distinct vertices are observable.

```lean
PhilLib.Science.StructureFit.network : PhilLib.Science.Adequacy.Inquiry (Bool × Bool) Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.StructureFit.network : PhilLib.Science.Adequacy.Inquiry (Prod Bool Bool) Bool
```

</details>

### [`PhilLib.Science.StructureFit.swap`](../PhilLib/Science/StructuralAdequacy.lean#L74)

`def` · Swap both vertices simultaneously.

```lean
PhilLib.Science.StructureFit.swap :
  PhilLib.Science.StructureFit.Renaming PhilLib.Science.StructureFit.network
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.StructureFit.swap :
  @PhilLib.Science.StructureFit.Renaming Bool PhilLib.Science.StructureFit.network
```

</details>

### [`PhilLib.Science.StructureFit.reversed`](../PhilLib/Science/StructuralAdequacy.lean#L80)

`def` · The only admitted model has its edge and loop pointing to the other vertex.

```lean
PhilLib.Science.StructureFit.reversed : PhilLib.Science.Adequacy.Theory (Bool × Bool) Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.StructureFit.reversed : PhilLib.Science.Adequacy.Theory (Prod Bool Bool) Bool
```

</details>

### [`PhilLib.Science.StructureFit.loopless`](../PhilLib/Science/StructuralAdequacy.lean#L101)

`def` · One theory requires every diagonal entry to be false.

```lean
PhilLib.Science.StructureFit.loopless : PhilLib.Science.Adequacy.Theory (Bool × Bool) Bool
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Science.StructureFit.loopless : PhilLib.Science.Adequacy.Theory (Prod Bool Bool) Bool
```

</details>

## PhilLib.Social.Arrow

[Source](../PhilLib/Social/Arrow.lean) · [Guide](Choice.md) · [PhilLib.Social.Arrow](Audit.md#phillibsocialarrow) · 15 entries

Finite electorates with unrestricted strict ballots and weak social orderings represented by their strict parts.

[12 theorems in this module](Theorems.md#phillibsocialarrow)

### [`PhilLib.SocialChoice.Ballot`](../PhilLib/Social/Arrow.lean#L20)

`structure` · A ballot ranks all distinct alternatives, with no individual ties.

```lean
PhilLib.SocialChoice.Ballot (A : Type) : Type
```

### [`PhilLib.SocialChoice.Profile`](../PhilLib/Social/Arrow.lean#L25)

`abbrev` · Voters may independently submit any strict order.

```lean
PhilLib.SocialChoice.Profile (V A : Type) : Type
```

### [`PhilLib.SocialChoice.Welfare`](../PhilLib/Social/Arrow.lean#L28)

`abbrev` · An aggregation rule reports the strict part of a social order.

```lean
PhilLib.SocialChoice.Welfare (V A : Type) : Type
```

### [`PhilLib.SocialChoice.Agenda`](../PhilLib/Social/Arrow.lean#L31)

`structure` · A background order for filling out ballots and three distinct alternatives.

```lean
PhilLib.SocialChoice.Agenda (A : Type) : Type
```

### [`PhilLib.SocialChoice.Roll`](../PhilLib/Social/Arrow.lean#L52)

`structure` · The voters occur on a finite roll. Repeated names do not confer extra votes.

```lean
PhilLib.SocialChoice.Roll (V : Type) : Type
```

### [`PhilLib.SocialChoice.Ballot.raise`](../PhilLib/Social/Arrow.lean#L57)

`def` · Put a set first, preserving the old order within each of the two blocks.

```lean
PhilLib.SocialChoice.Ballot.raise {A : Type} (p : PhilLib.SocialChoice.Ballot A)
  (s : A → Prop) : PhilLib.SocialChoice.Ballot A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Ballot.raise {A : Type} (p : PhilLib.SocialChoice.Ballot A) (s : A → Prop) :
  PhilLib.SocialChoice.Ballot A
```

</details>

### [`PhilLib.SocialChoice.Ballot.firstThree`](../PhilLib/Social/Arrow.lean#L71)

`def` · A ballot with x first, y second and z third for distinct names.

```lean
PhilLib.SocialChoice.Ballot.firstThree {A : Type} (p : PhilLib.SocialChoice.Ballot A)
  (x y z : A) : PhilLib.SocialChoice.Ballot A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Ballot.firstThree {A : Type} (p : PhilLib.SocialChoice.Ballot A) (x y z : A) :
  PhilLib.SocialChoice.Ballot A
```

</details>

### [`PhilLib.SocialChoice.Ordered`](../PhilLib/Social/Arrow.lean#L82)

`structure` · Strict part of a complete transitive social ordering, permitting ties.

```lean
PhilLib.SocialChoice.Ordered {A V : Type} (F : PhilLib.SocialChoice.Welfare V A) : Prop
```

### [`PhilLib.SocialChoice.Pareto`](../PhilLib/Social/Arrow.lean#L88)

`def` · Unanimous strict preference binds society.

```lean
PhilLib.SocialChoice.Pareto {A V : Type} (F : PhilLib.SocialChoice.Welfare V A) : Prop
```

### [`PhilLib.SocialChoice.IIA`](../PhilLib/Social/Arrow.lean#L92)

`def` · Only the voters' comparisons on the given pair can affect its social comparison.

```lean
PhilLib.SocialChoice.IIA {A V : Type} (F : PhilLib.SocialChoice.Welfare V A) : Prop
```

### [`PhilLib.SocialChoice.Dictatorial`](../PhilLib/Social/Arrow.lean#L96)

`def` · One voter decides every strict comparison on every profile.

```lean
PhilLib.SocialChoice.Dictatorial {A V : Type} (F : PhilLib.SocialChoice.Welfare V A) : Prop
```

### [`PhilLib.SocialChoice.Projection`](../PhilLib/Social/Arrow.lean#L100)

`def` · The social order copies one fixed voter's entire ranking.

```lean
PhilLib.SocialChoice.Projection {A V : Type} (F : PhilLib.SocialChoice.Welfare V A) : Prop
```

### [`PhilLib.SocialChoice.Wins`](../PhilLib/Social/Arrow.lean#L103)

`def` · Decisiveness with all outsiders opposed on this particular pair.

```lean
PhilLib.SocialChoice.Wins {A V : Type} (F : PhilLib.SocialChoice.Welfare V A) (s : V → Prop)
  (x y : A) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Wins {A V : Type} (F : PhilLib.SocialChoice.Welfare V A) (s : V → Prop) (x y : A) : Prop
```

</details>

### [`PhilLib.SocialChoice.Decisive`](../PhilLib/Social/Arrow.lean#L107)

`def` · A coalition wins every distinct pair against unanimous opposition.

```lean
PhilLib.SocialChoice.Decisive {A V : Type} (F : PhilLib.SocialChoice.Welfare V A)
  (s : V → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Decisive {A V : Type} (F : PhilLib.SocialChoice.Welfare V A) (s : V → Prop) : Prop
```

</details>

### [`PhilLib.SocialChoice.ArrowRule`](../PhilLib/Social/Arrow.lean#L110)

`structure` · Arrow's positive requirements on a rule.

```lean
PhilLib.SocialChoice.ArrowRule {A V : Type} (F : PhilLib.SocialChoice.Welfare V A) : Prop
```

## PhilLib.Social.Domain

[Source](../PhilLib/Social/Domain.lean) · [Guide](PracticeReview.md) · [PhilLib.Social.Domain](Audit.md#phillibsocialdomain) · 10 entries

Three strict ballots on a common axis and the information in weak comparisons.

[8 theorems in this module](Theorems.md#phillibsocialdomain)

### [`PhilLib.SocialChoice.Trio`](../PhilLib/Social/Domain.lean#L15)

`abbrev` · Three submitted strict rankings.

```lean
PhilLib.SocialChoice.Trio (A : Type) : Type
```

### [`PhilLib.SocialChoice.tally`](../PhilLib/Social/Domain.lean#L18)

`def` · The majority relation of the original Condorcet module.

```lean
PhilLib.SocialChoice.tally {A : Type} (t : PhilLib.SocialChoice.Trio A) :
  PhilLib.SocialChoice.Preference A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.tally {A : Type} (t : PhilLib.SocialChoice.Trio A) : PhilLib.SocialChoice.Preference A
```

</details>

### [`PhilLib.SocialChoice.NeverLast`](../PhilLib/Social/Domain.lean#L21)

`def` · No voter puts y below both x and z.

```lean
PhilLib.SocialChoice.NeverLast {A : Type} (t : PhilLib.SocialChoice.Trio A) (x y z : A) : Prop
```

### [`PhilLib.SocialChoice.Protected`](../PhilLib/Social/Domain.lean#L25)

`def` · Every triple contains a candidate never ranked last within that triple.

```lean
PhilLib.SocialChoice.Protected {A : Type} (t : PhilLib.SocialChoice.Trio A) : Prop
```

### [`PhilLib.SocialChoice.Peaks`](../PhilLib/Social/Domain.lean#L29)

`def` · Absence of a valley on a common strict axis.

```lean
PhilLib.SocialChoice.Peaks {A : Type} (axis : PhilLib.SocialChoice.Ballot A)
  (t : PhilLib.SocialChoice.Trio A) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Peaks {A : Type} (axis : PhilLib.SocialChoice.Ballot A) (t : PhilLib.SocialChoice.Trio A) :
  Prop
```

</details>

### [`PhilLib.SocialChoice.Condorcet.cyclic`](../PhilLib/Social/Domain.lean#L90)

`def` · The original three rankings as certified ballots.

```lean
PhilLib.SocialChoice.Condorcet.cyclic :
  PhilLib.SocialChoice.Trio PhilLib.SocialChoice.Condorcet.Candidate
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Condorcet.cyclic : PhilLib.SocialChoice.Trio PhilLib.SocialChoice.Condorcet.Candidate
```

</details>

### [`PhilLib.SocialChoice.PairIndependence`](../PhilLib/Social/Domain.lean#L115)

`def` · Agreement on the whole restriction to a pair in Arrow's strict domain.

```lean
PhilLib.SocialChoice.PairIndependence {A V : Type} (f : PhilLib.SocialChoice.Welfare V A) : Prop
```

### [`PhilLib.SocialChoice.WeakBallot`](../PhilLib/Social/Domain.lean#L133)

`structure` · The strict part of an individual weak order can leave distinct candidates tied.

```lean
PhilLib.SocialChoice.WeakBallot (A : Type) : Type
```

### [`PhilLib.SocialChoice.OneBit`](../PhilLib/Social/Domain.lean#L140)

`def` · Only one directional bit about the input pair is available.

```lean
PhilLib.SocialChoice.OneBit {A : Type} (x y : A)
  (test : PhilLib.SocialChoice.WeakBallot A → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.OneBit {A : Type} (x y : A) (test : PhilLib.SocialChoice.WeakBallot A → Prop) : Prop
```

</details>

### [`PhilLib.SocialChoice.BothBits`](../PhilLib/Social/Domain.lean#L144)

`def` · Independence for an output on one pair with both bits of a weak ballot available.

```lean
PhilLib.SocialChoice.BothBits {A : Type} (x y : A)
  (test : PhilLib.SocialChoice.WeakBallot A → Prop) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.BothBits {A : Type} (x y : A) (test : PhilLib.SocialChoice.WeakBallot A → Prop) : Prop
```

</details>

## PhilLib.Social.Preferences

[Source](../PhilLib/Social/Preferences.lean) · [Guide](Alignment.md) · [PhilLib.Social.Preferences](Audit.md#phillibsocialpreferences) · 13 entries

Weak rankings, ordinal ballots, maximization and expected utility on lotteries with equally weighted tickets.

[7 theorems in this module](Theorems.md#phillibsocialpreferences)

### [`PhilLib.Preferences.strictPart`](../PhilLib/Social/Preferences.lean#L21)

`def` · A strict improvement requires a weak comparison without its converse.

```lean
PhilLib.Preferences.strictPart {A : Type} (r : PhilLib.SocialChoice.Preference A) :
  PhilLib.SocialChoice.Preference A
```

### [`PhilLib.Preferences.atLeast`](../PhilLib/Social/Preferences.lean#L24)

`def` · Regard the absence of a strict defeat as a weak victory.

```lean
PhilLib.Preferences.atLeast {A : Type} (s : PhilLib.SocialChoice.Preference A) :
  PhilLib.SocialChoice.Preference A
```

### [`PhilLib.Preferences.Complete`](../PhilLib/Social/Preferences.lean#L27)

`def` · Comparability includes the diagonal. No transitivity is built in.

```lean
PhilLib.Preferences.Complete {A : Type} (r : PhilLib.SocialChoice.Preference A) : Prop
```

### [`PhilLib.Preferences.Recovered`](../PhilLib/Social/Preferences.lean#L30)

`def` · The strict part suffices to reconstruct the original weak comparisons.

```lean
PhilLib.Preferences.Recovered {A : Type} (r : PhilLib.SocialChoice.Preference A) : Prop
```

### [`PhilLib.Preferences.ballot`](../PhilLib/Social/Preferences.lean#L63)

`def` · Higher utility ranks above lower utility. Equal scores are tied.

```lean
PhilLib.Preferences.ballot {A : Type} (u : A → Nat) : PhilLib.SocialChoice.WeakBallot A
```

### [`PhilLib.Preferences.Undefeated`](../PhilLib/Social/Preferences.lean#L79)

`def` · On a fixed feasible menu, no rival is strictly preferred.

```lean
PhilLib.Preferences.Undefeated {A : Type} (s : PhilLib.SocialChoice.Preference A) (x : A) : Prop
```

### [`PhilLib.Preferences.OrdinalAgreement`](../PhilLib/Social/Preferences.lean#L91)

`def` · Two scales agree on all strict comparisons between prizes.

```lean
PhilLib.Preferences.OrdinalAgreement {A : Type} (s : (A → Nat) × (A → Nat)) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Preferences.OrdinalAgreement {A : Type} (s : Prod (A → Nat) (A → Nat)) : Prop
```

</details>

### [`PhilLib.Preferences.RiskAgreement`](../PhilLib/Social/Preferences.lean#L94)

`def` · Both scales give the same weak ranking of every pair of lotteries.

```lean
PhilLib.Preferences.RiskAgreement {A : Type} (s : (A → Nat) × (A → Nat)) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.Preferences.RiskAgreement {A : Type} (s : Prod (A → Nat) (A → Nat)) : Prop
```

</details>

### [`PhilLib.Preferences.Rule`](../PhilLib/Social/Preferences.lean#L111)

`structure` · A rule ranks prospects for every utility scale. It is complete,
transitive and agrees with the supplied ranking on sure prizes.

```lean
PhilLib.Preferences.Rule (A : Type) : Type
```

### [`PhilLib.Preferences.Ordinal`](../PhilLib/Social/Preferences.lean#L118)

`def` · Only the input ballot may affect comparisons under risk.

```lean
PhilLib.Preferences.Ordinal {A : Type} (r : PhilLib.Preferences.Rule A) : Prop
```

### [`PhilLib.Preferences.Expected`](../PhilLib/Social/Preferences.lean#L121)

`def` · At every input scale take expectations using that scale itself.

```lean
PhilLib.Preferences.Expected {A : Type} (r : PhilLib.Preferences.Rule A) : Prop
```

### [`PhilLib.Preferences.expectation`](../PhilLib/Social/Preferences.lean#L124)

`def` · Expected utility uses the ticket counts to normalize both sides.

```lean
PhilLib.Preferences.expectation (A : Type) : PhilLib.Preferences.Rule A
```

### [`PhilLib.Preferences.worstPrize`](../PhilLib/Social/Preferences.lean#L139)

`def` · Compare the worst prizes in the two supports. Multiplicities play no role.

```lean
PhilLib.Preferences.worstPrize (A : Type) : PhilLib.Preferences.Rule A
```

## PhilLib.Social.Range

[Source](../PhilLib/Social/Range.lean) · [Guide](Choice.md) · [PhilLib.Social.Range](Audit.md#phillibsocialrange) · 7 entries

Attainable alternatives, incentives outside the range and a two-outcome exception.

[8 theorems in this module](Theorems.md#phillibsocialrange)

### [`PhilLib.SocialChoice.Ballot.inside`](../PhilLib/Social/Range.lean#L18)

`def` · Restrict an order to a subset of candidates. The inclusion is injective
even if the eligible set is empty or leaves some candidates out.

```lean
PhilLib.SocialChoice.Ballot.inside {A : Type} (p : PhilLib.SocialChoice.Ballot A)
  (s : A → Prop) : PhilLib.SocialChoice.Ballot { x // s x }
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Ballot.inside {A : Type} (p : PhilLib.SocialChoice.Ballot A) (s : A → Prop) :
  PhilLib.SocialChoice.Ballot (@Subtype A fun x => s x)
```

</details>

### [`PhilLib.SocialChoice.Ballot.extend`](../PhilLib/Social/Range.lean#L23)

`def` · Rank eligible candidates first, filling out the complement with a given ballot.

```lean
PhilLib.SocialChoice.Ballot.extend {A : Type} (s : A → Prop)
  (base : PhilLib.SocialChoice.Ballot A) (p : PhilLib.SocialChoice.Ballot { x // s x }) :
  PhilLib.SocialChoice.Ballot A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Ballot.extend {A : Type} (s : A → Prop) (base : PhilLib.SocialChoice.Ballot A)
  (p : PhilLib.SocialChoice.Ballot (@Subtype A fun x => s x)) : PhilLib.SocialChoice.Ballot A
```

</details>

### [`PhilLib.SocialChoice.RangeIs`](../PhilLib/Social/Range.lean#L52)

`def` · The range certificate records exactly the outcomes attainable by some profile.

```lean
PhilLib.SocialChoice.RangeIs {A V : Type} (s : A → Prop) (f : PhilLib.SocialChoice.Choice V A) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.RangeIs {A V : Type} (s : A → Prop) (f : PhilLib.SocialChoice.Choice V A) : Prop
```

</details>

### [`PhilLib.SocialChoice.RangeTop`](../PhilLib/Social/Range.lean#L55)

`def` · One voter obtains their best attainable outcome at every profile.

```lean
PhilLib.SocialChoice.RangeTop {A V : Type} (s : A → Prop)
  (f : PhilLib.SocialChoice.Choice V A) : Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.RangeTop {A V : Type} (s : A → Prop) (f : PhilLib.SocialChoice.Choice V A) : Prop
```

</details>

### [`PhilLib.SocialChoice.narrow`](../PhilLib/Social/Range.lean#L64)

`def` · Restrict reports and outputs to the rule's attainable alternatives.

```lean
PhilLib.SocialChoice.narrow {A V : Type} {s : A → Prop} {f : PhilLib.SocialChoice.Choice V A}
  (base : PhilLib.SocialChoice.Ballot A) (e : PhilLib.SocialChoice.RangeIs s f) :
  PhilLib.SocialChoice.Choice V { x // s x }
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.narrow {A V : Type} {s : A → Prop} {f : PhilLib.SocialChoice.Choice V A}
  (base : PhilLib.SocialChoice.Ballot A) (e : @PhilLib.SocialChoice.RangeIs A V s f) :
  PhilLib.SocialChoice.Choice V (@Subtype A fun x => s x)
```

</details>

### [`PhilLib.SocialChoice.binary`](../PhilLib/Social/Range.lean#L121)

`def` · A binary ballot naming its preferred alternative.

```lean
PhilLib.SocialChoice.binary (x : Bool) : PhilLib.SocialChoice.Ballot Bool
```

### [`PhilLib.SocialChoice.veto`](../PhilLib/Social/Range.lean#L128)

`def` · Either voter can secure true by supporting it.

```lean
PhilLib.SocialChoice.veto (p : PhilLib.SocialChoice.Profile Bool Bool) : Bool
```

## PhilLib.Social.Strategy

[Source](../PhilLib/Social/Strategy.lean) · [Guide](Choice.md) · [PhilLib.Social.Strategy](Audit.md#phillibsocialstrategy) · 10 entries

Resolute choice on unrestricted strict profiles, with an explicit reduction from incentives to social comparisons.

[20 theorems in this module](Theorems.md#phillibsocialstrategy)

### [`PhilLib.SocialChoice.Choice`](../PhilLib/Social/Strategy.lean#L18)

`abbrev` · Resoluteness and an unrestricted domain are part of the type.

```lean
PhilLib.SocialChoice.Choice (V A : Type) : Type
```

### [`PhilLib.SocialChoice.Onto`](../PhilLib/Social/Strategy.lean#L21)

`def` · Every alternative is selected on some profile.

```lean
PhilLib.SocialChoice.Onto {A V : Type} (f : PhilLib.SocialChoice.Choice V A) : Prop
```

### [`PhilLib.SocialChoice.StrategyProof`](../PhilLib/Social/Strategy.lean#L24)

`def` · At a truthful profile the named voter cannot gain by any unilateral change.

```lean
PhilLib.SocialChoice.StrategyProof {A V : Type} (f : PhilLib.SocialChoice.Choice V A) : Prop
```

### [`PhilLib.SocialChoice.ChoosesTop`](../PhilLib/Social/Strategy.lean#L28)

`def` · A single voter always gets their strictly best alternative.

```lean
PhilLib.SocialChoice.ChoosesTop {A V : Type} (f : PhilLib.SocialChoice.Choice V A) : Prop
```

### [`PhilLib.SocialChoice.Rises`](../PhilLib/Social/Strategy.lean#L31)

`def` · Every voter preserves all the old victories of the named alternative.

```lean
PhilLib.SocialChoice.Rises {A V : Type} (p q : PhilLib.SocialChoice.Profile V A) (x : A) : Prop
```

### [`PhilLib.SocialChoice.MonotoneChoice`](../PhilLib/Social/Strategy.lean#L34)

`def` · A rule keeps its choice when that alternative only rises.

```lean
PhilLib.SocialChoice.MonotoneChoice {A V : Type} (f : PhilLib.SocialChoice.Choice V A) : Prop
```

### [`PhilLib.SocialChoice.promote`](../PhilLib/Social/Strategy.lean#L81)

`def` · Put an entire subset before its complement on every ballot.

```lean
PhilLib.SocialChoice.promote {A V : Type} (p : PhilLib.SocialChoice.Profile V A)
  (s : A → Prop) : PhilLib.SocialChoice.Profile V A
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.promote {A V : Type} (p : PhilLib.SocialChoice.Profile V A) (s : A → Prop) :
  PhilLib.SocialChoice.Profile V A
```

</details>

### [`PhilLib.SocialChoice.duel`](../PhilLib/Social/Strategy.lean#L107)

`def` · The binary contest promotes just x and y, preserving their relative ranking.

```lean
PhilLib.SocialChoice.duel {A V : Type} (p : PhilLib.SocialChoice.Profile V A) (x y : A) :
  PhilLib.SocialChoice.Profile V A
```

### [`PhilLib.SocialChoice.induced`](../PhilLib/Social/Strategy.lean#L110)

`def` · The induced social preference ranks a distinct candidate above its defeated rival.

```lean
PhilLib.SocialChoice.induced {A V : Type} (f : PhilLib.SocialChoice.Choice V A) :
  PhilLib.SocialChoice.Welfare V A
```

### [`PhilLib.SocialChoice.Manipulable`](../PhilLib/Social/Strategy.lean#L233)

`def` · A concrete opportunity to improve by changing just one report.

```lean
PhilLib.SocialChoice.Manipulable {A V : Type} (f : PhilLib.SocialChoice.Choice V A) : Prop
```

## PhilLib.Social.WeakArrow

[Source](../PhilLib/Social/WeakArrow.lean) · [Guide](PracticeDepth.md) · [PhilLib.Social.WeakArrow](Audit.md#phillibsocialweakarrow) · 8 entries

A weak-order aggregation theorem with independence for the entire pair.

[6 theorems in this module](Theorems.md#phillibsocialweakarrow)

### [`PhilLib.SocialChoice.Weak.Reports`](../PhilLib/Social/WeakArrow.lean#L18)

`abbrev` · Each voter reports the strict part of a weak order.

```lean
PhilLib.SocialChoice.Weak.Reports (V A : Type) : Type
```

### [`PhilLib.SocialChoice.Weak.Rule`](../PhilLib/Social/WeakArrow.lean#L21)

`abbrev` · The output gives strict comparisons, permitting social indifference.

```lean
PhilLib.SocialChoice.Weak.Rule (V A : Type) : Type
```

### [`PhilLib.SocialChoice.Weak.Admissible`](../PhilLib/Social/WeakArrow.lean#L24)

`structure` · Arrow's positive conditions in a weak-order formulation with strict unanimity.

```lean
PhilLib.SocialChoice.Weak.Admissible {A V : Type} (F : PhilLib.SocialChoice.Weak.Rule V A) :
  Prop
```

<details><summary>Show implicit arguments</summary>

```lean
PhilLib.SocialChoice.Weak.Admissible {A V : Type} (F : PhilLib.SocialChoice.Weak.Rule V A) : Prop
```

</details>

### [`PhilLib.SocialChoice.Weak.Binds`](../PhilLib/Social/WeakArrow.lean#L31)

`def` · A dictator binds society on each strict comparison.

```lean
PhilLib.SocialChoice.Weak.Binds {A V : Type} (F : PhilLib.SocialChoice.Weak.Rule V A) : Prop
```

### [`PhilLib.SocialChoice.Weak.Copies`](../PhilLib/Social/WeakArrow.lean#L34)

`def` · Literal projection requires preserving indifference as well.

```lean
PhilLib.SocialChoice.Weak.Copies {A V : Type} (F : PhilLib.SocialChoice.Weak.Rule V A) : Prop
```

### [`PhilLib.SocialChoice.Weak.embed`](../PhilLib/Social/WeakArrow.lean#L37)

`def` · Regard a strict report as a weak one without ties.

```lean
PhilLib.SocialChoice.Weak.embed {A : Type} (b : PhilLib.SocialChoice.Ballot A) :
  PhilLib.SocialChoice.WeakBallot A
```

### [`PhilLib.SocialChoice.Weak.byScore`](../PhilLib/Social/WeakArrow.lean#L66)

`def` · Equal ranks induce indifference.

```lean
PhilLib.SocialChoice.Weak.byScore {A : Type} (u : A → Nat) : PhilLib.SocialChoice.WeakBallot A
```

### [`PhilLib.SocialChoice.Weak.priority`](../PhilLib/Social/WeakArrow.lean#L134)

`def` · A fixed priority order resolves the chosen voter's ties.

```lean
PhilLib.SocialChoice.Weak.priority {A : Type} (b : PhilLib.SocialChoice.Ballot A)
  (p : PhilLib.SocialChoice.WeakBallot A) : PhilLib.SocialChoice.WeakBallot A
```
