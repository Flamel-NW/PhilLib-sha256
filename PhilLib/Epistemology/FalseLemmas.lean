import PhilLib.Epistemology.Closure
import PhilLib.Logic.Background

/-!
# Inferential dependence and environmental luck

A belief episode records the propositions actually used in reaching its conclusion.
They can include indirect premises. Merely believing a false proposition does not
put it on this list. The relevant-alternatives criterion comes from Gettier.Model.
-/

namespace PhilLib.FalseLemmas

open Comparison

/-- A token belief with its own domain, evidence model and supported inferential premises. -/
structure Episode where
  W : Type
  model : Gettier.Model W
  actual : W
  target : Intension W
  used : Intension W → Prop
  supported : ∀ p, used p → Box model.belief p actual ∧ Box model.normal p actual

/-- The conclusion is a justified true belief in the normal-alternatives model. -/
def Tripartite (e : Episode) := Gettier.JTB e.model e.target e.actual

/-- Every proposition used as a premise is true at the actual world. -/
def Clean (e : Episode) := ∀ p, e.used p → p e.actual

/-- The fourth condition augments JTB with the truth of all premises used. -/
def Augmented (e : Episode) := Tripartite e ∧ Clean e

/-- Belief in the conclusion survives the relevant-alternatives test for knowledge. -/
def Relevant (e : Episode) := Gettier.Knows e.model e.target e.actual

/-- Once premises are supported, checking them for truth amounts to checking them for JTB. -/
theorem clean_iff (e : Episode) :
    Clean e ↔ ∀ p, e.used p → Gettier.JTB e.model p e.actual :=
  ⟨fun h p hp => ⟨h p hp, e.supported p hp⟩, fun h p hp => (h p hp).1⟩

/-- When the actual world is normal, supported premises cannot be false. -/
theorem factive_support :
    Equivalent (restrict (fun e => e.model.normal e.actual e.actual) Augmented)
      (restrict (fun e => e.model.normal e.actual e.actual) Tripartite) :=
  fun e => ⟨And.left, fun h => ⟨h, fun p hp => (e.val.supported p hp).2 _ e.property⟩⟩

namespace Job

/-- Exactly one of Smith and Jones gets the job. -/
inductive Candidate where
  | smith | jones

/-- A hiring outcome and the number of coins in each candidate's pocket. -/
structure World where
  hired : Candidate
  coins : Candidate → Nat

/-- Smith takes Jones to be the successful applicant with ten coins. -/
def premise (w : World) := w.hired = .jones ∧ w.coins .jones = 10

/-- The successful applicant has ten coins. -/
def conclusion (w : World) := w.coins w.hired = 10

/-- The inference uses the description of the successful applicant, with a variable referent. -/
theorem entailment : Entails premise conclusion := by
  intro w h
  unfold conclusion
  rw [h.1]
  exact h.2

/-- Smith actually gets the job. Both applicants carry ten coins. -/
def actual : World := ⟨.smith, fun _ => 10⟩

/-- All premise worlds are doxastic and normal. The relevance policy must include them. -/
def scene (admit : World → Prop) : Gettier.Model World where
  belief _ := premise
  normal _ := premise
  relevant w v := v = w ∨ premise v ∨ admit v
  consistent _ := ⟨⟨.jones, fun _ => 10⟩, rfl, rfl⟩
  supported _ := ⟨⟨.jones, fun _ => 10⟩, rfl, rfl⟩
  actual _ := .inl rfl
  normal_possible _ _ hp := .inr (.inl hp)

/-- Smith's explicit inference from the Jones premise, varying only the extra alternatives. -/
def inference (admit : World → Prop) : Episode where
  W := World
  model := scene admit
  actual := actual
  target := conclusion
  used p := p = premise
  supported := by
    rintro _ rfl
    exact ⟨fun _ h => h, fun _ h => h⟩

/-- The deduction preserves support and belief, but the true conclusion depends on a false premise. -/
theorem case_one (admit : World → Prop) :
    Tripartite (inference admit) ∧ ¬ Clean (inference admit) := by
  have support := (inference admit).supported premise rfl
  refine ⟨Gettier.jtb_of_supported_entailment (scene admit) entailment support.1 support.2 rfl, ?_⟩
  intro h
  have impossible : Candidate.smith = .jones := (h premise rfl).1
  cases impossible

/-- The relevant-alternatives verdict turns exactly on the additional worlds admitted. -/
theorem relevant_iff (admit : World → Prop) :
    Relevant (inference admit) ↔ ∀ v, admit v → conclusion v := by
  refine ⟨fun h v hv => h.2 v (.inr (.inr hv)), fun h => ⟨(case_one admit).1.2.1, ?_⟩⟩
  intro v hv
  rcases hv with hEq | hp | ha
  · subst v
    rfl
  · exact entailment v hp
  · exact h v ha

/-- A Smith world with nine coins defeats knowledge if all hiring outcomes are relevant. -/
theorem open_alternatives : ¬ Relevant (inference (fun _ => True)) :=
  fun h => (by decide : (9 : Nat) ≠ 10)
    ((relevant_iff _).mp h ⟨.smith, fun _ => 9⟩ trivial)

end Job

namespace Barn

/-- The actual roadside barn is genuine. A facade looks the same to the driver. -/
def view (includeFacade : Prop) : Episode where
  W := Bool
  model := {
    belief := fun _ v => v = true
    normal := fun _ v => v = true
    relevant := fun w v => v = w ∨ v = true ∨ includeFacade
    consistent := fun _ => ⟨true, rfl⟩
    supported := fun _ => ⟨true, rfl⟩
    actual := fun _ => .inl rfl
    normal_possible := fun _ _ h => .inr (.inl h)
  }
  actual := true
  target v := v = true
  used _ := False
  supported := fun _ h => False.elim h

/-- A direct observation meets the fourth condition even when facades are relevant. -/
theorem direct (f : Prop) : Augmented (view f) :=
  ⟨⟨rfl, fun _ h => h, fun _ h => h⟩, fun _ h => False.elim h⟩

/-- The alternative of a facade is precisely what defeats the relevance test here. -/
theorem relevant_iff (f : Prop) : Relevant (view f) ↔ ¬ f := by
  refine ⟨fun h hf => Bool.false_ne_true (h.2 false (.inr (.inr hf))),
    fun h => ⟨fun _ hv => hv, ?_⟩⟩
  intro v hv
  exact hv.elim id (fun hm => hm.elim id (fun hf => False.elim (h hf)))

end Barn

/-- Gettier Case I separates the fourth-condition analysis from JTB. -/
theorem augmentation_strict : Strict Augmented Tripartite :=
  ⟨fun _ => And.left,
    ⟨_, (Job.case_one (fun _ => True)).1, fun h => (Job.case_one _).2 h.2⟩,
    ⟨_, Barn.direct True⟩⟩

/-- The two checks vary independently even among justified true beliefs. -/
theorem independent_checks :
    Independent (restrict Tripartite Clean) (restrict Tripartite Relevant) := by
  have barn (f : Prop) : Tripartite (Barn.view f) := (Barn.direct f).1
  have job (a : Job.World → Prop) : Tripartite (Job.inference a) := (Job.case_one a).1
  exact ⟨⟨⟨⟨_, barn True⟩, (Barn.direct _).2, fun h => (Barn.relevant_iff True).mp h trivial⟩,
    ⟨⟨_, job (fun _ => False)⟩, (Job.relevant_iff _).mpr (fun _ h => False.elim h),
      (Job.case_one _).2⟩⟩,
    ⟨⟨_, barn False⟩, (Barn.direct _).2, (Barn.relevant_iff _).mpr id⟩,
    ⟨⟨_, job (fun _ => True)⟩, (Job.case_one _).2, Job.open_alternatives⟩⟩

/-! ## Acceptance and the two inferences

The box semantics closes belief under every entailment. It cannot tell whether
a particular inference was made. The extra event below records taking the
step and accepting its conclusion on that basis. -/

/-- A local instance of Gettier's transfer premise (1963, p. 121).
The subject has a justified belief in p. The predicate taken records which
conclusions were deduced from p and accepted on that basis. The extension J
of justified belief may include propositions acquired in other ways. -/
def SupportsSteps {W : Type} (p : Intension W) (taken J : Epistemology.Analysis W) :=
  J p ∧ ∀ q, Entails p q → taken q → J q

/-- Justified beliefs supplied by the premise and its recorded steps alone.
This minimal extension leaves unperformed inferences open in the general rule. -/
def fromBasis {W : Type} (p : Intension W) (taken : Epistemology.Analysis W) :
    Epistemology.Analysis W := fun q => q = p ∨ (Entails p q ∧ taken q)

/-- An extension satisfies the local rule exactly when it contains the basis
and its accepted consequences. Further justified beliefs are permitted. -/
theorem least_basis {W : Type} (p : Intension W) (taken J : Epistemology.Analysis W) :
    SupportsSteps p taken J ↔ ∀ q, fromBasis p taken q → J q := by
  constructor
  · rintro ⟨hp, step⟩ q (rfl | ⟨e, act⟩)
    · exact hp
    · exact step q e act
  · exact fun h => ⟨h _ (.inl rfl),fun q e act => h q (.inr ⟨e,act⟩)⟩

/-- A licensed inference on a specified basis. The event records an actual deduction
and acceptance. Neither support nor entailment supplies this event. -/
def AcceptedStep {W : Type} (m : Gettier.Model W) (w : W) (p q : Intension W)
    (event : Prop) :=
  Box m.belief p w ∧ Box m.normal p w ∧ Entails p q ∧ event

/-- A true conclusion of a licensed inference meets the modal JTB test. -/
theorem step_jtb {W : Type} {m : Gettier.Model W} {w : W} {p q : Intension W} {event : Prop}
    (s : AcceptedStep m w p q event) (t : q w) : Gettier.JTB m q w :=
  Gettier.jtb_of_supported_entailment m s.2.2.1 s.1 s.2.1 t

namespace Job

/-- The job description supports the inference, but substituting the actual
winner's name would require evidence about Smith's own pocket. -/
theorem description_only (admit : World → Prop) (event : Prop) :
    (AcceptedStep (scene admit) actual premise conclusion event ↔ event) ∧
    ¬ Box (scene admit).normal (fun w => w.coins .smith = 10) actual ∧
    ¬ Entails premise (fun w => w.coins .smith = 10) := by
  let other : World := ⟨.jones,fun | .smith => 9 | .jones => 10⟩
  have p : premise other := ⟨rfl,rfl⟩
  have n : other.coins .smith ≠ 10 := by decide
  exact ⟨⟨fun h => h.2.2.2,fun e => ⟨fun _ => id,fun _ => id,entailment,e⟩⟩,
    fun h => n (h other p),fun h => n (h other p)⟩

/-- Vary only Smith's coin count at the actual outcome. Both modal
supports persist, while JTB tracks that unobserved count exactly. -/
theorem vary_count (admit : World → Prop) (n : Nat) :
    let w : World := ⟨.smith,fun | .smith => n | .jones => 10⟩
    ¬ premise w ∧ AcceptedStep (scene admit) w premise conclusion True ∧
      (Gettier.JTB (scene admit) conclusion w ↔ n = 10) := by
  intro w
  have s : AcceptedStep (scene admit) w premise conclusion True :=
    ⟨fun _ => id,fun _ => id,entailment,trivial⟩
  exact ⟨fun h => (by cases h.1),s,⟨fun h => h.1,step_jtb s⟩⟩

end Job

namespace Cities

/-- The three place names in Case II and a residual location. -/
inductive City where
  | boston | barcelona | brestLitovsk | elsewhere
  deriving DecidableEq

/-- Driving a rented Ford does not logically preclude owning another Ford. -/
structure World where
  owns : Prop
  rental : Prop
  location : City

/-- The actual driver is a renter without a Ford of his own. -/
def actual : World := ⟨False,True,.barcelona⟩

/-- Each accepted disjunction has the same ownership disjunct. -/
def claim (c : City) (w : World) := w.owns ∨ w.location = c

/-- The three named cities record Smith's deductions in the narrative.
The residual location represents possibilities beyond his list. -/
def selected (c : City) := c ≠ .elsewhere

/-- The steps from the false ownership premise explicitly accepted in Case II. -/
def deductions : Epistemology.Analysis World := fun q => ∃ c, selected c ∧ q = claim c

/-- Even the local transfer rule gives a justified true belief in the Barcelona
disjunction from a justified false belief. No closure under other entailments is used. -/
theorem selective_case (J : Epistemology.Analysis World)
    (h : SupportsSteps World.owns deductions J) :
    (J World.owns ∧ ¬ World.owns actual) ∧ J (claim .barcelona) ∧ claim .barcelona actual :=
  ⟨⟨h.1,id⟩,h.2 _ (fun _ => Or.inl) ⟨.barcelona,by unfold selected; decide,rfl⟩,.inr rfl⟩

/-- A subject may accept exactly the three recorded disjunctions from the
ownership premise. A world outside those cities separates the fourth claim
from both the premise and the listed conclusions. -/
theorem selective_strict :
    Strict (SupportsSteps World.owns (fun _ => True)) (SupportsSteps World.owns deductions) := by
  refine ⟨fun _ h => ⟨h.1,fun q e _ => h.2 q e trivial⟩, ?_, ?_⟩
  · refine ⟨fromBasis World.owns deductions,(least_basis ..).mpr (fun _ => id),fun h => ?_⟩
    let w : World := ⟨False,False,.elsewhere⟩
    have yes : claim .elsewhere w := .inr rfl
    rcases h.2 (claim .elsewhere) (fun _ => Or.inl) trivial with eq | ⟨_,c,chosen,eq⟩
    · rw [eq] at yes
      exact yes
    · rw [eq] at yes
      exact chosen (yes.resolve_left id).symm
  · exact ⟨fun q => Entails World.owns q,fun _ => id,fun _ e _ => e⟩

/-- Ownership is supported with every location left open. Extra relevance is independent. -/
def scene (admit : World → Prop) : Gettier.Model World where
  belief _ v := v.owns
  normal _ v := v.owns
  relevant w v := v = w ∨ v.owns ∨ admit v
  consistent _ := ⟨⟨True,False,.elsewhere⟩,trivial⟩
  supported _ := ⟨⟨True,False,.elsewhere⟩,trivial⟩
  actual _ := .inl rfl
  normal_possible _ _ h := .inr (.inl h)

/-- The accepted steps concern exactly the named cities. Only one of the
supported disjunctions has a true second disjunct in the actual situation. -/
theorem three_inferences (admit : World → Prop) (c : City) :
    (AcceptedStep (scene admit) actual World.owns (claim c) (selected c) ↔ c ≠ .elsewhere) ∧
    (Gettier.JTB (scene admit) (claim c) actual ↔ City.barcelona = c) := by
  have s : selected c → AcceptedStep (scene admit) actual World.owns (claim c) (selected c) :=
    fun h => ⟨fun _ => id,fun _ => id,fun _ => Or.inl,h⟩
  refine ⟨⟨fun h => h.2.2.2,s⟩,fun h => h.1.resolve_left id,?_⟩
  rintro rfl
  exact step_jtb (s (by decide : City.barcelona ≠ .elsewhere)) (.inr rfl)

/-- Exactly the additional cases with neither disjunct threaten this reading of knowledge. -/
theorem knowledge_iff (admit : World → Prop) :
    Gettier.Knows (scene admit) (claim .barcelona) actual ↔
      ∀ v, admit v → (¬ v.owns → v.location = .barcelona) := by
  refine ⟨fun h v a n => (h.2 v (.inr (.inr a))).resolve_left n,
    fun h => ⟨fun _ => Or.inl,?_⟩⟩
  rintro v (rfl | p | a)
  · exact .inr rfl
  · exact .inl p
  · by_cases o : v.owns
    · exact .inl o
    · exact .inr (h v a o)

/-- Collapse to the earlier three-world model, retaining only the
ownership claim and the target disjunction, with ownership taking priority. -/
noncomputable def collapse (w : World) : Gettier.Ford.World := by
  classical
  exact if w.owns then .ford else if w.location = .barcelona then .barcelona else .neither

/-- The reduction preserves these two claims even when both disjuncts hold. -/
theorem collapse_preserves (w : World) :
    (Gettier.Ford.owns (collapse w) ↔ w.owns) ∧
    (Gettier.Ford.conclusion (collapse w) ↔ claim .barcelona w) := by
  by_cases o : w.owns <;> by_cases l : w.location = .barcelona <;>
    simp [collapse,Gettier.Ford.owns,Gettier.Ford.conclusion,claim,o,l]

end Cities

namespace Barn

/-- Percept generation and classification are distinct. The cue projection
records only features relevant to classification. True denotes the genuine barn. -/
structure Sight (P C : Type) where
  percept : Bool → P
  cue : P → C
  classifies : C → Prop
  localRisk : Prop

/-- The direct perceptual response to either roadside object. -/
def Reports {P C : Type} (s : Sight P C) (object : Bool) :=
  s.classifies (s.cue (s.percept object))

/-- A relevant facade is a defeating alternative if it elicits the belief
through the same salient features. The actual object is genuine throughout. -/
def Discriminates {P C : Type} (s : Sight P C) :=
  Reports s true ∧ ¬ (s.localRisk ∧ Reports s false ∧
    s.cue (s.percept false) = s.cue (s.percept true))

/-- Recover the simpler barn test by counting only relevant matches
in salient cues. A negative response at the actual barn remains disqualifying. -/
theorem cue_reduction {P C : Type} :
    Equivalent (Discriminates (P := P) (C := C))
      (fun s => Reports s true ∧ Relevant (view
        (s.localRisk ∧ s.cue (s.percept false) = s.cue (s.percept true)))) := by
  intro s
  simp only [relevant_iff]
  constructor
  · rintro ⟨h,n⟩
    refine ⟨h,fun ⟨r,e⟩ => n ⟨r,?_,e⟩⟩
    unfold Reports
    rw [e]
    exact h
  · exact fun ⟨h,n⟩ => ⟨h,fun ⟨r,_,e⟩ => n ⟨r,e⟩⟩

end Barn

end PhilLib.FalseLemmas
