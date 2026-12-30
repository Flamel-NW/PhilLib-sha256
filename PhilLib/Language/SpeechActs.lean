import PhilLib.Epistemology.Gettier
import PhilLib.Logic.Comparison
import PhilLib.Logic.Determination

/-!
# Illocutionary force, satisfaction and assertion norms

An intended move is distinguished from meeting its content, preparatory and
sincerity conditions. All comparisons hold the act's propositional content
fixed or explicitly quantify over it. The normative tests are candidate
necessary conditions for assertion.
-/

namespace PhilLib.Language.SpeechActs

open Comparison Gettier

/-- Four modes of presenting a proposition. -/
inductive Force where
  | assertion | promise | request | command

/-- A proposed speech act pairs force with a propositional content. -/
structure Move (W : Type) where
  force : Force
  content : Intension W

/-- Content eligibility, feasibility, authority and attitudes are independent data.
A future act can be described before it is performed. -/
structure Situation (W : Type) where
  actual : W
  speakerAction : Intension W → Prop
  hearerAction : Intension W → Prop
  speakerCan : Intension W → Prop
  hearerCan : Intension W → Prop
  authority : Prop
  believes : Intension W → Prop
  intends : Intension W → Prop
  wants : Intension W → Prop

variable {W : Type}

/-- Promises concern future speaker actions, directives future hearer actions. -/
def Eligible (s : Situation W) (m : Move W) : Prop :=
  match m.force with
  | .assertion => True
  | .promise => s.speakerAction m.content
  | .request | .command => s.hearerAction m.content

/-- A simplified preparatory test includes authority for commands. -/
def Prepared (s : Situation W) (m : Move W) : Prop :=
  match m.force with
  | .assertion => True
  | .promise => s.speakerCan m.content
  | .request => s.hearerCan m.content
  | .command => s.hearerCan m.content ∧ s.authority

/-- The expressed state is belief, intention or desire according to force. -/
def Sincere (s : Situation W) (m : Move W) : Prop :=
  match m.force with
  | .assertion => s.believes m.content
  | .promise => s.intends m.content
  | .request | .command => s.wants m.content

/-- Passing the three selected felicity conditions. -/
def Felicitous (s : Situation W) (m : Move W) :=
  Eligible s m ∧ Prepared s m ∧ Sincere s m

/-- Endpoint satisfaction abstracts from how the result was brought about. -/
def Satisfied (s : Situation W) (m : Move W) := m.content s.actual

/-- A command adds an authority requirement to the corresponding request. -/
theorem command_iff (p : Intension W) :
    Equivalent (fun s => Felicitous s ⟨.command, p⟩)
      (fun s => Felicitous s ⟨.request, p⟩ ∧ s.authority) :=
  fun _ => ⟨fun h => ⟨⟨h.1, h.2.1.1, h.2.2⟩, h.2.1.2⟩,
    fun h => ⟨h.1.1, ⟨h.1.2.1, h.2⟩, h.1.2.2⟩⟩

/-- One controllable hearer action. The speaker wants it, with authority
and performance left to vary independently. -/
def directive (authority : Prop) (performed : Bool) : Situation Bool where
  actual := performed
  speakerAction _ := False
  hearerAction _ := True
  speakerCan _ := False
  hearerCan _ := True
  authority := authority
  believes _ := False
  intends _ := False
  wants _ := True

/-- The action is performed at the positive outcome. -/
def done : Intension Bool := fun w => w = true

/-- In this model the command test strictly implies the request test. -/
theorem command_strict :
    Strict (fun s => Felicitous s ⟨.command, done⟩)
      (fun s => Felicitous s ⟨.request, done⟩) :=
  ⟨fun s h => ((command_iff done s).mp h).1,
    ⟨directive False true, ⟨trivial, trivial, trivial⟩, fun h => h.2.1.2⟩,
    ⟨directive True true, trivial, ⟨trivial, trivial⟩, trivial⟩⟩

/-- A request and a command can have matching content and satisfaction
conditions while passing different felicity tests. -/
theorem content_insufficient :
    ¬ Determines (Move.content (W := Bool)) (Felicitous (directive False true)) :=
  Determines.refute_verdict (x := ⟨.request, done⟩) (y := ⟨.command, done⟩)
    rfl ⟨trivial, trivial, trivial⟩ (fun h => h.2.1.2)

/-- A felicitous command can go unfulfilled and a defective one can be fulfilled. -/
theorem directive_independent :
    Independent (fun s => Felicitous s ⟨.command, done⟩)
      (fun s => Satisfied s ⟨.command, done⟩) :=
  ⟨⟨⟨directive True false, ⟨trivial, ⟨trivial, trivial⟩, trivial⟩, Bool.false_ne_true⟩,
    ⟨directive False true, rfl, fun h => h.2.1.2⟩⟩,
    ⟨directive True true, ⟨trivial, ⟨trivial, trivial⟩, trivial⟩, rfl⟩,
    ⟨directive False false, fun h => h.2.1.2, Bool.false_ne_true⟩⟩

/-- Sincere assertion and sincere promising agree on all contents precisely
when belief and intention select the same propositions. -/
theorem promise_iff :
    Equivalent (fun s : Situation W => ∀ p,
        Sincere s ⟨.assertion, p⟩ ↔ Sincere s ⟨.promise, p⟩)
      (fun s => Equivalent s.believes s.intends) :=
  fun _ => Iff.rfl

/-- One prepared promise with the same content, varying intention and performance. -/
def undertaking (intention : Prop) (performed : Bool) : Situation Bool :=
  { directive False performed with
    speakerAction := fun _ => True
    speakerCan := fun _ => True
    intends := fun _ => intention }

/-- Keeping a promise and being sincere when making it are independent
in the model, even when ability and the content test hold. -/
theorem promise_independent :
    Independent (fun x : Prop × Bool => Felicitous (undertaking x.1 x.2) ⟨.promise, done⟩)
      (fun x => Satisfied (undertaking x.1 x.2) ⟨.promise, done⟩) :=
  ⟨⟨⟨(True, false), ⟨trivial, trivial, trivial⟩, Bool.false_ne_true⟩,
    ⟨(False, true), rfl, fun h => h.2.2⟩⟩,
    ⟨(True, true), ⟨trivial, trivial, trivial⟩, rfl⟩,
    ⟨(False, false), fun h => h.2.2, Bool.false_ne_true⟩⟩

/-- Truth as a candidate requirement for asserting a proposition. -/
def TruthTest (w : W) (p : Intension W) := p w

/-- Belief as a candidate requirement for asserting a proposition. -/
def BeliefTest (m : Model W) (w : W) (p : Intension W) := Box m.belief p w

/-- Knowledge as a candidate requirement, with the relevant-alternatives analysis. -/
def KnowledgeTest (m : Model W) (w : W) (p : Intension W) := Knows m p w

/-- A relational speaker's belief norm recovers the sincerity component of assertion. -/
theorem belief_felicity (m : Model W) (s : Situation W)
    (e : s.believes = BeliefTest m s.actual) :
    Equivalent (fun p => Felicitous s ⟨.assertion, p⟩) (BeliefTest m s.actual) :=
  fun p => ⟨fun h => Eq.mp (congrFun e p) h.2.2,
    fun h => ⟨trivial, trivial, Eq.mpr (congrFun e p) h⟩⟩

/-- Passing the knowledge test suffices for both truth and belief. -/
theorem knowledge_implies (m : Model W) (w : W) :
    Implies (KnowledgeTest m w) (fun p => TruthTest w p ∧ BeliefTest m w p) :=
  fun _ h => ⟨(jtb_of_knows m h).1, h.1⟩

/-- The true-belief and knowledge tests coincide exactly when actuality and
doxastic alternatives cover all relevant cases at that point. -/
theorem norms_iff (w : W) :
    Equivalent (fun m => Equivalent (KnowledgeTest m w)
        (fun p => TruthTest w p ∧ BeliefTest m w p))
      (fun m => ∀ u, m.relevant w u → u = w ∨ m.belief w u) := by
  intro m
  constructor
  · exact fun h => ((h (fun u => u = w ∨ m.belief w u)).mpr
      ⟨.inl rfl, fun _ e => .inr e⟩).2
  · intro h p
    refine ⟨knowledge_implies m w p, fun a => ⟨a.2, ?_⟩⟩
    intro u e
    rcases h u e with rfl | b
    · exact a.1
    · exact a.2 u b

open Ford Ford.World

/-- The lucky disjunction passes both weaker tests but fails knowledge. -/
theorem knowledge_strict :
    Strict (KnowledgeTest scene barcelona)
      (fun p => TruthTest barcelona p ∧ BeliefTest scene barcelona p) :=
  ⟨knowledge_implies _ _, ⟨conclusion, ⟨lucky_truth.1, lucky_truth.2.1⟩, not_known⟩,
    ⟨fun _ => True, fun _ _ => trivial, fun _ _ => trivial⟩⟩

/-- The two weaker norms are independent on propositions in the same Ford model. -/
theorem norms_independent :
    Independent (TruthTest barcelona) (BeliefTest scene barcelona) :=
  ⟨⟨⟨fun x => x = barcelona, rfl, fun h => nomatch h ford rfl⟩,
    ⟨owns, false_lemma.1, false_lemma.2.2⟩⟩,
    ⟨conclusion, lucky_truth.1, lucky_truth.2.1⟩,
    ⟨fun _ => False, id, fun h => h ford rfl⟩⟩

end PhilLib.Language.SpeechActs
