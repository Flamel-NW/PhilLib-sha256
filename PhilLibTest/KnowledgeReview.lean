import PhilLib.Epistemology.InferentialReliability
import PhilLib.Epistemology.MethodTracking
import PhilLib.Science.StructuralAdequacy
import PhilLib.Science.NicodDirect
import PhilLib.Decision.ConditionalChoice

/-!
# Regression cases from the source review
-/

open PhilLib Comparison

section
open InferenceReliability Reliability

example : Supported standard (batch true false True) ∧
    ¬ Unconditional standard (batch true false True) :=
  ⟨⟨(conditional_iff ..).mpr rfl,trivial⟩,
    fun h => Bool.false_ne_true ((unconditional_iff ..).mp h)⟩

example : Unconditional standard (batch false true True) ∧
    ¬ Conditional standard (batch false true True) :=
  ⟨(unconditional_iff ..).mpr rfl,fun h => Bool.false_ne_true ((conditional_iff ..).mp h)⟩

example : ¬ Supported standard (batch true true False) := fun h => h.2

example (m : Inference) :
    Unconditional ⟨1,1,by decide,by decide⟩ m →
    Conditional ⟨1,1,by decide,by decide⟩ m :=
  perfect_strict.forward m

example : Conditional standard ⟨[⟨true,true⟩],by simp,True⟩ :=
  (all_true ⟨[⟨true,true⟩],by simp,True⟩ (by simp) standard).mpr
    (by simp [Unconditional,Pass,standard])

end

section
open MethodTracking Tracking

example : Through (constant Zoo.scene) Zoo.isZebra :=
  (constant_iff _ _).mpr Zoo.zebra_tracks

example : ¬ Through (constant Zoo.scene) Zoo.notPaintedMule :=
  fun h => Zoo.conclusion_not_tracked ((constant_iff _ _).mp h)

example : Through (switch false true) claim ∧ ¬ Tracks (switch false true).scene claim :=
  ⟨(through_iff ..).mpr rfl,fun h => Bool.false_ne_true ((ordinary_iff ..).mp h)⟩

example : Tracks (switch true false).scene claim ∧ ¬ Through (switch true false) claim :=
  ⟨(ordinary_iff ..).mpr rfl,fun h => Bool.false_ne_true ((through_iff ..).mp h)⟩

example : ¬ Safe (switch false true).scene 2 claim := by
  intro h
  have e := h (some false) (by change 1 ≤ 2; decide) rfl
  cases e

example : SafeBy (switch false true) 2 claim := by
  rintro (_|(_|_)) _ h b <;> simp [switch,claim,Believes] at *

end

section
open Science.StructureFit Science.Adequacy

example : Empirical network reversed ∧ ¬ Adequate network reversed :=
  ⟨observable _ _ reversed_fit,reversed_fails⟩

example : Empirical network loopless ∧ ¬ Structural network loopless :=
  ⟨empirical_strict.forward _ loopless_fit,loopless_fails⟩

example : ¬ Closed network reversed := by
  intro h
  exact reversed_fails ((closed_iff network network.observable reversed).mp
    ⟨h,observable _ _ reversed_fit⟩).2

example : ¬ TrueTheory network reversed :=
  fun h => reversed_fails (truth_adequate _ _ h)

end

section
open Ravens Nicod

example : Direct ravensBlack .blackRaven := ⟨.inl rfl,.inl rfl⟩

example : ¬ Direct ravensBlack .whiteShoe := by simp [Direct,ravensBlack]

example : Transfer Direct ravensBlack .whiteShoe :=
  ⟨ravensBlack.contrapose,contraposition _,by simp [Direct,Law.contrapose,ravensBlack]⟩

example : Transfer Direct ravensBlack .blackShoe :=
  (transfer_iff _ _).mpr (fun _ => .inr rfl)

example : ¬ Invariant (Direct (A := Observation)) := by
  intro h
  obtain ⟨x,e,n⟩ := shoe_strict.converseFails
  exact n ((fixed_iff _).mp h ravensBlack x e)

example {A : Type} (r : Rule A) : Extends (Transfer (Transfer r)) (Transfer r) :=
  (fixed_iff _).mp (invariant r)

end

section
open ConditionalChoice Newcomb Newcomb.Act

example (d : Data) : Conditional d one two ↔ AboveThreshold (balanced d) :=
  (normalization _ _ d).trans (evidential_one _)

example : Conditional unequal two one := by unfold Conditional; decide

example : observed unequal two < observed unequal one := by decide

example (d : Data) : CDT (balanced d) two one :=
  (sealed_iff _ _ d).mp (dominance d)

example : Causal unequal responsive one two := by unfold Causal; decide

example (s : Stakes) (a : Act) (b : Bool) :
    value s responsive a b a = value s sealed a b a :=
  (natural _ _ _ _).trans (natural _ _ _ _).symm

example (d : Data) (x y : Act) :
    Conditional d x y → EDT (balanced d) x y :=
  (normalization _ _ d).mp

end
