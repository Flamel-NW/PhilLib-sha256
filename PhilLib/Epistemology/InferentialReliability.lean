import PhilLib.Epistemology.Reliability
import PhilLib.Logic.Background

/-!
# Reliability of inferences with fallible inputs

A reference sample is fixed before assessing one inferential process.
True inputs determine which trials count toward conditional reliability.
Justification of the actual inputs is a distinct condition on the token.
-/

namespace PhilLib.InferenceReliability

open Comparison Reliability

/-- A trial reports the joint truth of the input beliefs and the truth of the output. -/
structure Trial where
  inputs : Bool
  output : Bool

/-- A nonempty calibration sample with at least one all-true input row,
plus the status of the target inference's input beliefs. -/
structure Inference where
  sample : List Trial
  eligible : 0 < (sample.filter Trial.inputs).length
  justified : Prop

/-- The frequency threshold on a reference class, using exact counts. -/
def Pass (k : Rate) (s : List Trial) :=
  k.hits * s.length ≤ (s.filter Trial.output).length * k.total

/-- The ordinary process test on every trial in the class. -/
def Unconditional (k : Rate) (m : Inference) := Pass k m.sample

/-- Assess outputs only when the input beliefs are true. -/
def Conditional (k : Rate) (m : Inference) := Pass k (m.sample.filter Trial.inputs)

/-- A sufficient route to justified inferential belief, following clause
6B of Goldman's 1979 proposal at the chosen threshold. -/
def Supported (k : Rate) (m : Inference) := Conditional k m ∧ m.justified

/-- If every calibration input is true, restriction does nothing. -/
theorem all_true (m : Inference) (h : ∀ t ∈ m.sample, t.inputs = true) :
    Equivalent (fun k => Conditional k m) (fun k => Unconditional k m) := by
  have e : m.sample.filter Trial.inputs = m.sample :=
    List.filter_eq_self.mpr h
  intro k
  unfold Conditional Unconditional
  rw [e]

/-- A calibration in which the single eligible row is assessed alongside
three ineligible rows. Equal features give a fixed process classification. -/
def batch (clean other : Bool) (j : Prop) : Inference where
  sample := [⟨true,clean⟩,⟨false,other⟩,⟨false,other⟩,⟨false,other⟩]
  eligible := by simp
  justified := j

/-- The full sample agrees with a one-type application of the library's
process score. -/
theorem pooled (x y : Bool) (j : Prop) :
    Unconditional standard (batch x y j) ↔
      Reliable id standard
        ⟨⟨(),x⟩,[⟨(),y⟩,⟨(),y⟩,⟨(),y⟩]⟩ := by
  cases x <;> cases y <;>
    simp [Unconditional,Pass,batch,Reliable, Meets,standard,score,population]

/-- At three quarters the conditional test depends exclusively on the
result of the eligible trial. -/
theorem conditional_iff (x y : Bool) (j : Prop) :
    Conditional standard (batch x y j) ↔ x = true := by
  cases x <;> simp [Conditional,Pass,standard,batch]

/-- The other three rows instead determine the pooled verdict. -/
theorem unconditional_iff (x y : Bool) (j : Prop) :
    Unconditional standard (batch x y j) ↔ y = true := by
  cases x <;> cases y <;> simp [Unconditional,Pass,standard,batch]

/-- The two reliability tests vary independently even when actual input
beliefs are justified. -/
theorem independent :
    Independent (restrict (fun m : Inference => m.justified) (Conditional standard))
      (restrict (fun m : Inference => m.justified) (Unconditional standard)) := by
  refine ⟨⟨⟨⟨batch true false True,trivial⟩, ?_, ?_⟩,
    ⟨⟨batch false true True,trivial⟩, ?_, ?_⟩⟩,
    ⟨⟨batch true true True,trivial⟩, ?_, ?_⟩,
    ⟨⟨batch false false True,trivial⟩, ?_, ?_⟩⟩ <;>
    simp [restrict,conditional_iff,unconditional_iff]

/-- An inference based on unjustified inputs can pass both frequency
tests and still fail this sufficient condition for support. -/
theorem supported_strict : Strict (Supported standard) (Conditional standard) :=
  ⟨fun _ h => h.1, ⟨batch true true False, (conditional_iff ..).mpr rfl,
    fun h => h.2⟩, batch true true True, (conditional_iff ..).mpr rfl,trivial⟩

/-- At perfect reliability a pooled success transfers to the eligible
subpopulation. A false input and output separate the converse. -/
theorem perfect_strict :
    Strict (Unconditional ⟨1,1,by decide,by decide⟩) (Conditional ⟨1,1,by decide,by decide⟩) := by
  have perf (s : List Trial) :
      Pass ⟨1,1,by decide,by decide⟩ s ↔ ∀ t ∈ s, t.output = true := by
    change 1 * s.length ≤ (s.filter Trial.output).length * 1 ↔ _
    rw [Nat.one_mul,Nat.mul_one,← List.length_filter_eq_length_iff]
    exact ⟨Nat.le_antisymm (List.length_filter_le _ _),fun e => Nat.le_of_eq e.symm⟩
  refine ⟨fun m h => (perf _).mpr fun t e =>
    (perf _).mp h t (List.mem_filter.mp e).1,
    ⟨batch true false True,?_,?_⟩, batch true true True, ?_⟩ <;>
      simp [Conditional,Unconditional,Pass,batch]

end PhilLib.InferenceReliability
