import PhilLib.Science.Falsification
import PhilLib.Science.Graphs

/-!
# Deductive-nomological explanation and causal direction

One proposed law, one conjunction of initial conditions and an explanandum
are evaluated on possible assignments. Lawhood and direction are separate.
-/

namespace PhilLib.Explanation

open Comparison
variable {W : Type}

/-- A proposed derivation. The explanandum is treated as observable.
Lawhood can be withheld even from an actual generalization. -/
structure Argument (W : Type) where
  actual : W
  law : W → Prop
  initial : W → Prop
  result : W → Prop
  lawful : Prop
  directed : Prop

/-- Every valuation satisfying both premises satisfies the explanandum. -/
def Derives (a : Argument W) :=
  ∀ w, a.law w → a.initial w → a.result w

/-- Deleting the law destroys validity. -/
def Needed (a : Argument W) := ∃ w, a.initial w ∧ ¬ a.result w

/-- There is an observable outcome which the explanans rules out.
Observations here are restricted to whether the result obtains. -/
def Testable (a : Argument W) :=
  ∃ w, ∀ v, a.law v → a.initial v → ¬ (a.result v ↔ a.result w)

/-- Both constituents of the explanans hold in the actual case. -/
def SoundPremises (a : Argument W) := a.law a.actual ∧ a.initial a.actual

/-- Deduction, essential law, empirical content and actual premises. -/
def DN (a : Argument W) :=
  Derives a ∧ a.lawful ∧ Needed a ∧ Testable a ∧ SoundPremises a

/-- A further directional test, which could come from a causal model. -/
def DirectedDN (a : Argument W) := DN a ∧ a.directed

/-- If the proposed law is needed then there is a possible assignment
where the result fails. This yields an excluded observable outcome. -/
theorem testability :
    Implies (fun a : Argument W => Derives a ∧ Needed a) Testable := by
  rintro a ⟨d,w,_,n⟩
  exact ⟨w, fun v l c h => n (h.mp (d v l c))⟩

/-- The empirical-content clause follows in this restricted vocabulary. -/
theorem dn_iff :
    Equivalent (DN (W := W))
      (fun a => Derives a ∧ a.lawful ∧ Needed a ∧ SoundPremises a) :=
  fun a => ⟨fun h => ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.2⟩,
    fun h => ⟨h.1,h.2.1,h.2.2.1,testability a ⟨h.1,h.2.2.1⟩,h.2.2.2⟩⟩

/-- True premises and valid deduction fix the actual explanandum. -/
theorem factive : Implies (DN (W := W)) (fun a => a.result a.actual) :=
  fun _ h => h.1 _ h.2.2.2.2.1 h.2.2.2.2.2

/-- A valid explanation can be tested by treating its initial conditions
as auxiliary assumptions in a prediction from the law. -/
def prediction (a : Argument W) (h : Derives a) : Falsification.Test W Unit :=
  ⟨a.actual, a.law, fun _ => a.initial, a.result, fun w l g => h w l (g ())⟩

/-- Explanatory necessity of the law makes the result falsifiable. -/
theorem risk (a : Argument W) (h : DN a) :
    Falsification.Risk (prediction a h.1) := by
  obtain ⟨w,_,n⟩ := h.2.2.1
  exact ⟨w,n⟩

/-- Two possible heights and shadow lengths at a fixed solar elevation.
The law relates matching levels. The stipulated direction runs from
height to shadow, even when the inference is reversed. -/
def pole (forward : Bool) (lawhood : Prop) : Argument (Bool × Bool) where
  actual := (true,true)
  law w := w.1 = w.2
  initial w := if forward then w.1 = true else w.2 = true
  result w := if forward then w.2 = true else w.1 = true
  lawful := lawhood
  directed := forward = true

/-- Both directions meet the deductive and empirical tests precisely
when the regularity is granted the status of a law. -/
theorem pole_iff (f : Bool) (l : Prop) : DN (pole f l) ↔ l := by
  refine ⟨fun h => h.2.1, fun h => (dn_iff _).mpr ?_⟩
  cases f
  · exact ⟨fun _ e g => e.trans g,h,⟨(false,true),rfl,Bool.false_ne_true⟩,rfl,rfl⟩
  · exact ⟨fun _ e g => e.symm.trans g,h,⟨(true,false),rfl,Bool.false_ne_true⟩,rfl,rfl⟩

/-- The inverse deduction from shadow to pole is eliminated by the
directional requirement. -/
theorem direction_strict : Strict (DirectedDN (W := Bool × Bool)) DN :=
  ⟨fun _ h => h.1, ⟨pole false True, (pole_iff _ _).mpr trivial,
    fun h => Bool.false_ne_true h.2⟩,
    pole true True, (pole_iff _ _).mpr trivial, rfl⟩

/-- Even sound deduction can invoke an accidental generalization. -/
theorem law_strict :
    Strict (DN (W := Bool × Bool)) (fun a => Derives a ∧ SoundPremises a) :=
  ⟨fun _ h => ⟨h.1,h.2.2.2.2⟩, ⟨pole true False,
    ⟨fun _ e g => e.symm.trans g,rfl,rfl⟩, fun h => h.2.1⟩,
    pole true True, (pole_iff _ _).mpr trivial⟩

/-- Natural height is the background. Setting height changes the shadow.
When the shadow is set externally instead, height stays at its natural
level. This is the response asymmetry imposed by the two interventions. -/
def manipulation (forward : Bool) : Science.Model Bool Bool Bool :=
  if forward then Science.direct else Science.commonCause

/-- Natural height and shadow agree in both orientations. -/
theorem records :
    Science.observe (manipulation true) = Science.observe (manipulation false) :=
  Science.same_observations

/-- The extra direction test for the pole can be recovered from
intervention responses in this paired model. -/
theorem direction_iff :
    Equivalent (fun f => (pole f True).directed)
      (fun f => Science.Graph.Direct (manipulation f)) := by
  rintro (_|_)
  · exact ⟨fun h => False.elim (Bool.false_ne_true h),fun ⟨_,_,_,n⟩ => False.elim (n rfl)⟩
  · exact ⟨fun _ => ⟨false,false,true,Bool.false_ne_true⟩,fun _ => rfl⟩

/-- With lawhood granted, the stronger explanation verdict on the pole
coincides with the response difference under intervention. -/
theorem intervention_iff :
    Equivalent (fun f => DirectedDN (pole f True))
      (fun f => ∃ x y, Science.intervene x (manipulation f) ≠
        Science.intervene y (manipulation f)) :=
  fun f => Iff.trans
    ⟨fun h => (direction_iff f).mp h.2,
      fun h => ⟨(pole_iff f True).mpr trivial, (direction_iff f).mpr h⟩⟩
    (Science.Graph.direct_iff _)

end PhilLib.Explanation
