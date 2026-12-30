import PhilLib.Language.SpeechActs

/-! # Recognition of force and content, felicity and performance -/

namespace PhilLib.Language.Uptake

open Comparison SpeechActs

variable {W : Type}

/-- A hearer considers a nonempty range of interpretations possible.
The intended move need not be among them. -/
structure Hearing (W : Type) where
  situation : Situation W
  intended : Move W
  live : Move W → Prop
  nonempty : ∃ m, live m

/-- Every interpretation the hearer retains has the intended propositional content. -/
def Content (h : Hearing W) := ∀ m, h.live m → m.content = h.intended.content

/-- The hearer attributes the intended force to every live interpretation. -/
def ForceKnown (h : Hearing W) := ∀ m, h.live m → m.force = h.intended.force

/-- Full recognition in the two-coordinate model. -/
def Recognized (h : Hearing W) := ∀ m, h.live m → m = h.intended

/-- The existing three felicity checks on the speaker's intended act. -/
def Conditions (h : Hearing W) := Felicitous h.situation h.intended

/-- A hearer who is sure of the wrong interpretation can still be mistaken. -/
def Certain (h : Hearing W) := ∀ m n, h.live m → h.live n → m = n

/-- Recognition is equivalent to recognition of both coordinates. -/
theorem coordinates :
    Equivalent (Recognized (W := W)) (fun h => Content h ∧ ForceKnown h) := by
  intro h
  constructor
  · intro k
    exact ⟨fun m v => congrArg Move.content (k m v),fun m v => congrArg Move.force (k m v)⟩
  · rintro ⟨c,f⟩ m v
    exact (Move.mk.injEq ..).mpr ⟨f m v,c m v⟩

/-- No residual ambiguity plus retention of the correct interpretation
is necessary and sufficient for recognition. -/
theorem certain_iff :
    Equivalent (Recognized (W := W)) (fun h => Certain h ∧ h.live h.intended) := by
  intro h
  obtain ⟨a,ha⟩ := h.nonempty
  exact ⟨fun k => ⟨fun m n u v => (k m u).trans (k n v).symm,k a ha ▸ ha⟩,
    fun k m u => k.1 m _ u k.2⟩

/-- A hearer can take a command for a request with exactly the same content. -/
def heard (authority : Prop) (performed : Bool) (f : Force) : Hearing Bool :=
  ⟨directive authority performed,⟨.command,done⟩,
    fun m => m = ⟨f,done⟩,⟨_,rfl⟩⟩

/-- A command in this family is recognized exactly when heard as a command. -/
theorem command_iff (a : Prop) (b : Bool) :
    Equivalent (fun f => Recognized (heard a b f)) (fun f => f = .command) :=
  fun _ => ⟨fun h => congrArg Move.force (h _ rfl), by rintro rfl m e; exact e⟩

/-- The hearer in these cases always identifies the content. -/
theorem content (a b f) : Content (heard a b f) :=
  fun m e => show m.content = (⟨f,done⟩ : Move Bool).content from congrArg Move.content e

/-- Certainty, content recognition and even satisfaction of the intended
content can accompany misunderstanding of force. -/
theorem misunderstanding :
    Separates (fun h : Hearing Bool =>
      Certain h ∧ Content h ∧ Satisfied h.situation h.intended) Recognized :=
  ⟨heard True true .request,
    ⟨fun _ _ e d => e.trans d.symm,content True true .request,rfl⟩,
    fun h => by cases (command_iff _ _ _).mp h⟩

/-- Authority and recognition can vary independently. -/
theorem independence : Independent (Conditions (W := Bool)) Recognized := by
  have ok (a b f) : Conditions (heard a b f) ↔ a :=
    ⟨fun h => h.2.1.2, fun h => ⟨trivial,⟨trivial,h⟩,trivial⟩⟩
  have miss (a) : ¬ Recognized (heard a false .request) :=
    fun h => by cases (command_iff _ _ _).mp h
  exact ⟨⟨⟨heard True false .request,(ok ..).mpr trivial,miss _⟩,
    ⟨heard False false .command,(command_iff ..).mpr rfl,(ok ..).mp⟩⟩,
    ⟨heard True false .command,(ok ..).mpr trivial,(command_iff ..).mpr rfl⟩,
    ⟨heard False false .request,(ok ..).mp,miss _⟩⟩

/-- Requiring uptake properly strengthens the existing test. -/
theorem uptake_strict :
    Strict (fun h : Hearing Bool => Conditions h ∧ Recognized h) Conditions := by
  obtain ⟨h,a,b⟩ := independence.leftOnly
  exact ⟨fun _ => And.left,⟨h,a,fun e => b e.2⟩,independence.both⟩

end PhilLib.Language.Uptake
