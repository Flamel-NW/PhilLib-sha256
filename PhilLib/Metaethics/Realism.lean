import PhilLib.Logic.Comparison

/-! # Positive moral predications, systematic error and stance dependence -/

namespace PhilLib.MoralClaims

open Comparison

variable {S A : Type}

/-- At a fixed factual background vary standards S. A positive claim of
type A can have a Boolean factual verdict or no such verdict. Two separate
speech-act components allow mixed expressions of belief and attitude. -/
structure Practice (S A : Type) where
  actual : S
  verdict : S → A → Option Bool
  belief : A → Prop
  attitude : A → Prop

/-- A bivalent version of cognitivism with a belief-expressive component. -/
def Cognitive (m : Practice S A) :=
  (∀ a, m.belief a) ∧ ∀ s a, ∃ b, m.verdict s a = some b

/-- Every positive predication expresses a practical attitude. -/
def Expressive (m : Practice S A) := ∀ a, m.attitude a

/-- A traditional pure noncognitivist interpretation. -/
def Pure (m : Practice S A) :=
  Expressive m ∧ (∀ a, ¬ m.belief a) ∧ ∀ s a, m.verdict s a = none

/-- At least one positive predication succeeds at the actual stance. -/
def Success (m : Practice S A) := ∃ a, m.verdict m.actual a = some true

/-- Cognitivism with success on the specified positive fragment. -/
def Minimal (m : Practice S A) := Cognitive m ∧ Success m

/-- A variation in standards cannot affect the factual assessments. -/
def Invariant (m : Practice S A) := ∀ s t, m.verdict s = m.verdict t

/-- Add stance invariance to the minimal interpretation. -/
def Robust (m : Practice S A) := Minimal m ∧ Invariant m

/-- Error assigns false to every positive predication at actuality. -/
def Error (m : Practice S A) :=
  Cognitive m ∧ ∀ a, m.verdict m.actual a = some false

/-- Stance invariance permits a single assessment that dispenses with
the stance coordinate entirely. -/
theorem invariant_iff :
    Equivalent (Invariant (S := S) (A := A))
      (fun m => ∃ v, ∀ s, m.verdict s = v) :=
  fun m => ⟨fun h => ⟨m.verdict m.actual,fun s => h s _⟩,
    fun ⟨_,h⟩ s t => (h s).trans (h t).symm⟩

/-- The identification of systematic error with failed success here
uses bivalence. No factual verdict would undermine the converse. -/
theorem error_iff :
    Equivalent (Error (S := S) (A := A)) (fun m => Cognitive m ∧ ¬ Success m) := by
  intro m
  constructor
  · rintro ⟨h,f⟩
    refine ⟨h,?_⟩
    rintro ⟨a,p⟩
    cases (f a).symm.trans p
  · rintro ⟨h,f⟩
    refine ⟨h,fun a => ?_⟩
    obtain ⟨b,e⟩ := h.2 m.actual a
    cases b
    · exact e
    · exact (f ⟨a,e⟩).elim

/-- Every cognitive interpretation falls on exactly one side of this
success test. The error theory still expresses beliefs. -/
theorem partition :
    Equivalent (Cognitive (S := S) (A := A)) (fun m => Minimal m ∨ Error m) := by
  intro m
  exact ⟨fun h => (Classical.em (Success m)).elim
    (fun k => .inl ⟨h,k⟩) (fun k => .inr ((error_iff m).mpr ⟨h,k⟩)),
    fun h => h.elim And.left And.left⟩

/-- A stock of one claim with two possible stances and optional practical force. -/
def report (f : Bool → Bool) (practical : Prop) : Practice Bool Unit :=
  ⟨true,fun s _ => some (f s),fun _ => True,fun _ => practical⟩

/-- All reports are cognitive including those expressing attitudes. -/
theorem cognitive_report (f : Bool → Bool) (p : Prop) : Cognitive (report f p) :=
  ⟨fun _ => trivial,fun s _ => ⟨f s,rfl⟩⟩

/-- A fully factual, successful report independent of standards. -/
def constant : Practice Bool Unit := report (fun _ => true) False

/-- An attitude without a factual verdict or expressed belief. -/
def stance : Practice Bool Unit :=
  ⟨true,fun _ _ => none,fun _ => False,fun _ => True⟩

/-- A stable positive report satisfies the stronger realist test. -/
theorem stable : Robust constant :=
  ⟨⟨cognitive_report _ _,⟨(),rfl⟩⟩,fun _ _ => rfl⟩

/-- A successful stance-dependent report separates two readings of realism. -/
theorem robust_strict : Strict (Robust (S := Bool) (A := Unit)) Minimal := by
  refine ⟨fun _ => And.left,
    ⟨report id False,⟨cognitive_report _ _,⟨(),rfl⟩⟩,?_⟩,⟨constant,stable⟩⟩
  intro h
  have e : some false = some true := congrFun (h.2 false true) ()
  contradiction

/-- Error and minimal success are incompatible even with just one claim. -/
theorem error_conflict : Conflict (Minimal (S := Bool) (A := Unit)) Error :=
  ⟨⟨constant,stable.1⟩,⟨report (fun _ => false) False,cognitive_report _ _,fun _ => rfl⟩,
    fun ⟨m,t,e⟩ => ((error_iff m).mp e).2 t.2⟩

/-- Realist success is stronger than bivalent cognitivism. -/
theorem minimal_strict : Strict (Minimal (S := Bool) (A := Unit)) Cognitive :=
  error_conflict.strict_of_common (fun _ => And.left) (fun _ => And.left)

/-- Expression of a practical attitude by itself is compatible with a
belief component. All combinations are realized on this wider class. -/
theorem components : Independent (Cognitive (S := Bool) (A := Unit)) Expressive :=
  ⟨⟨⟨constant,stable.1.1,fun h => h ()⟩,⟨stance,fun _ => trivial,fun h => h.1 ()⟩⟩,
    ⟨report id True,cognitive_report _ _,fun _ => trivial⟩,
    ⟨{stance with attitude := fun _ => False},fun h => h.1 (),fun h => h ()⟩⟩

/-- A suitably strong reading of noncognitivism excludes cognitive reports. -/
theorem pure_conflict : Conflict (Pure (S := Bool) (A := Unit)) Cognitive :=
  ⟨⟨stance,fun _ => trivial,fun _ => id,fun _ _ => rfl⟩,
    ⟨constant,stable.1.1⟩,fun ⟨_,p,c⟩ => p.2.1 () (c.1 ())⟩

/-- Pure expression implies lack of any true predication but fails the
systematic falsity test, even for one positive letter. -/
theorem no_verdict :
    Separates (fun m : Practice Bool Unit => Pure m ∧ ¬ Success m) Error := by
  obtain ⟨m,h⟩ := pure_conflict.left
  refine ⟨m,⟨h,?_⟩,fun e => pure_conflict.incompatible ⟨m,h,e.1⟩⟩
  rintro ⟨a,t⟩
  cases (h.2.2 m.actual a).symm.trans t

/-- Under actual totality, lack of success is equivalent to universal actual falsity. -/
theorem no_success_iff {S A : Type} (m : Practice S A) (h : ∀ a, ∃ b, m.verdict m.actual a = some b) :
    ¬ Success m ↔ ∀ a, m.verdict m.actual a = some false := by
  constructor
  · intro e a
    obtain ⟨_|_,k⟩ := h a
    · exact k
    · exact False.elim (e ⟨a,k⟩)
  · rintro f ⟨a,k⟩
    cases (f a).symm.trans k

end PhilLib.MoralClaims
