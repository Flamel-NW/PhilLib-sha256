import PhilLib.Epistemology.Reliability
import PhilLib.Logic.Background

/-!
# Total evidence, knowledge and agreement on a selected description

Knowledge is primitive and factive. Evidence is a set of propositions, with no
built-in conditions on their truth or accessibility. We ask how the evidence
base constrains propositional justification. Having justification for a belief
does not entail holding it. The field `mental` records a chosen description.
For the twin examples this is a narrow description. It cannot include
everything the subject knows. See Williamson (1997), p. 722, note 11.
-/

namespace PhilLib.Evidence

open Comparison Reliability

/-- The description can omit environmentally individuated mental states. -/
structure Profile (X P M : Type) where
  mental : X → M
  trueAt : X → P → Prop
  knows : X → P → Prop
  evidence : X → P → Prop
  factive : ∀ x p, knows x p → trueAt x p

variable {X P M : Type}

/-- Every known proposition is among the subject's evidence. -/
def IncludesKnowledge (s : Profile X P M) := ∀ x, Implies (s.knows x) (s.evidence x)

/-- Only known propositions can be evidence. -/
def OnlyKnowledge (s : Profile X P M) := ∀ x, Implies (s.evidence x) (s.knows x)

/-- The propositional evidence set coincides with the knowledge set in every case. -/
def EvidenceIsKnowledge (s : Profile X P M) := ∀ x, Equivalent (s.evidence x) (s.knows x)

/-- All possessed evidence is true. -/
def FactiveEvidence (s : Profile X P M) := ∀ x, Implies (s.evidence x) (s.trueAt x)

/-- Agreement on the selected description fixes total evidence. -/
def InternalEvidence (s : Profile X P M) := Determines s.mental s.evidence

/-- Evidentialism as supervenience of the complete justification verdict on total evidence. -/
def Evidentialist (s : Profile X P M) (justified : X → P → Prop) :=
  Determines s.evidence justified

/-- A specified standard of fit applies to the whole evidence set, independent of truth. -/
def Fit (s : Profile X P M) (standard : (P → Prop) → P → Prop) (x : X) :=
  standard (s.evidence x)

/-- Applying the same standard of fit in every case is evidentialist. -/
theorem fit_evidentialist (s : Profile X P M) (standard : (P → Prop) → P → Prop) :
    Evidentialist s (Fit s standard) := Determines.post s.evidence standard

/-- Supervenience suffices to recover a common standard on realized evidence sets. -/
theorem fit_iff (s : Profile X P M) (justified : X → P → Prop) :
    Evidentialist s justified ↔
      ∃ f : {e // ∃ x, s.evidence x = e} → P → Prop,
        ∀ x, f ⟨s.evidence x, x, rfl⟩ = justified x :=
  Determines.iff_factor _ _

/-- The evidence identity decomposes into two independently stated inclusion principles. -/
theorem identity_iff :
    Equivalent (EvidenceIsKnowledge (X := X) (P := P) (M := M))
      (fun s => IncludesKnowledge s ∧ OnlyKnowledge s) :=
  fun _ => (forall_congr' fun _ => equivalent_iff).trans (forall_and.trans and_comm)

/-- The upper bound alone suffices for truth of evidence, by factivity of knowledge. -/
theorem only_factive :
    Implies (OnlyKnowledge (X := X) (P := P) (M := M)) FactiveEvidence :=
  fun s h x => (h x).trans (s.factive x)

/-- All evidentialist verdicts are mentally determined exactly when total evidence is.
The converse tests the verdict that accepts precisely the evidence. -/
theorem mentalism_iff (s : Profile X P M) :
    Implies (Evidentialist s) (Determines s.mental) ↔ InternalEvidence s :=
  ⟨fun h => h s.evidence (Determines.refl _), fun h _ v => h.trans v⟩

/-- The chosen description agrees across two cases, yet something known in
the first case is false in the other. A knowledge-inclusive base precludes this. -/
def Twins (s : Profile X P M) :=
  ∃ x y p, s.mental x = s.mental y ∧ s.knows x p ∧ ¬ s.trueAt y p

/-- A minimal pair with one varying proposition. The evidence assignment is left free. -/
def pair (e : Bool → Prop) : Profile Bool Unit Unit where
  mental _ := ()
  trueAt x _ := x = true
  knows x _ := x = true
  evidence x _ := e x
  factive _ _ := id

/-- Every assignment in this family leaves the narrow descriptions alike. -/
theorem pair_twins (e : Bool → Prop) : Twins (pair e) :=
  ⟨true, false, (), rfl, rfl, Bool.false_ne_true⟩

/-- The lower and upper bounds on evidence vary independently in the same twin scenario. -/
theorem independent_bounds :
    Independent (restrict (Twins (X := Bool) (P := Unit) (M := Unit)) IncludesKnowledge)
      (restrict Twins OnlyKnowledge) := by
  refine ⟨⟨⟨⟨_, pair_twins (fun _ => True)⟩, fun _ _ _ => trivial,
    fun h => Bool.false_ne_true (h false () trivial)⟩,
    ⟨⟨_, pair_twins (fun _ => False)⟩, fun _ _ h => False.elim h, fun h => h true () rfl⟩⟩,
    ⟨⟨_, pair_twins (fun x => x = true)⟩, fun _ _ => id, fun _ _ => id⟩,
    ⟨⟨_, pair_twins (fun x => x = false)⟩,
      fun h => Bool.false_ne_true (h true () rfl).symm, fun h => Bool.false_ne_true (h false () rfl)⟩⟩

/-- Known evidence, factivity and mental determination of evidence cannot all hold for twins. -/
theorem twin_obstruction (s : Profile X P M) (twins : Twins s)
    (includeK : IncludesKnowledge s) (factive : FactiveEvidence s) :
    ¬ InternalEvidence s := by
  obtain ⟨x, y, p, e, hk, hn⟩ := twins
  intro hi
  exact Determines.refute_verdict e (includeK x p hk) (fun a => hn (factive y p a))
    (hi.trans (Determines.post s.evidence (fun ev => ev p)))

/-- Every two principles have a realization under the same internal-duplicate background. -/
theorem evidence_trilemma :
    Trilemma (restrict (Twins (X := Bool) (P := Unit) (M := Unit)) IncludesKnowledge)
      (restrict Twins FactiveEvidence) (restrict Twins InternalEvidence) :=
  ⟨⟨⟨_, pair_twins (fun x => x = true)⟩, fun _ _ => id, fun _ _ => id⟩,
    ⟨⟨_, pair_twins (fun _ => True)⟩, fun _ _ _ => trivial, fun _ _ _ => rfl⟩,
    ⟨⟨_, pair_twins (fun _ => False)⟩, fun _ _ h => False.elim h, fun _ _ _ => rfl⟩,
    fun s => twin_obstruction _ s.property⟩

/-- With evidence identified with knowledge, a fixed evidentialist rule can distinguish twins.
This is an existence claim, leaving open rules that ignore the evidential difference. -/
theorem external_verdict (s : Profile X P M) (twins : Twins s) (h : EvidenceIsKnowledge s) :
    ∃ p, Diverges s.mental (fun x => Fit s id x p) := by
  obtain ⟨x, y, p, e, hk, hn⟩ := twins
  exact ⟨p, x, y, e, (h x p).mpr hk, fun he => hn (s.factive y p ((h y p).mp he))⟩

end PhilLib.Evidence
