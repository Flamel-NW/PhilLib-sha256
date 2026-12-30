import PhilLib.PhilosophyOfMathematics.Access
import PhilLib.Logic.Background

/-!
# Reliability of mathematical acceptance

Object-directed access and explaining a pattern of true judgments play
different roles. This model fixes an explicit class of tolerable exceptions
in place of assigning a measure to an unbounded space of sentences.
-/

namespace PhilLib.MathAccess
open Comparison
variable {D S : Type}

/-- A mathematical community with an ontology and a record of its judgments.
Explanatory possibility and justification are independent input claims. -/
structure Practice (D S : Type) where
  objects : Model D
  accepts : S → Prop
  correct : S → Prop
  excepted : S → Prop
  justified : Prop
  explainable : Prop

/-- Every accepted claim outside the stipulated exception class is true. -/
def Reliable (p : Practice D S) :=
  ∀ s, p.accepts s → ¬ p.excepted s → p.correct s

/-- Nonvacuous reliability with at least one acceptance outside the exceptions. -/
def Record (p : Practice D S) := Reliable p ∧ ∃ s, p.accepts s ∧ ¬ p.excepted s

/-- Correspondence between the tolerance policy and coverage of errors. -/
theorem reliable_iff :
    Equivalent (Reliable (D := D) (S := S))
      (fun p => ∀ s, p.accepts s → ¬ p.correct s → p.excepted s) :=
  fun _ => ⟨fun h s a n => Classical.byContradiction fun k => n (h s a k),
    fun h s a n => Classical.byContradiction fun k => n (h s a k)⟩

/-- Justification requires the possibility of explaining the recorded reliability. -/
def Demand (p : Practice D S) := p.justified → p.explainable

/-- A substantive objection denies an explanation given platonism. -/
def Barrier (p : Practice D S) := Platonism p.objects → ¬ p.explainable

/-- If both objection premises hold, justification would exclude platonism. -/
theorem undercut :
    Implies (restrict (Record (D := D) (S := S)) (fun p => Demand p ∧ Barrier p))
      (fun p => Platonism p.val.objects → ¬ p.val.justified) :=
  fun _ h a j => h.2 a (h.1 j)

/-- Both sentences are accepted. One tolerated error leaves a genuine success. -/
def trial (j e k : Prop) : {p : Practice Unit Bool // Record p} :=
  ⟨⟨sample True True k,fun _ => True,fun b => b = true,fun b => b = false,j,e⟩,
    fun b _ h => by cases b <;> simp_all, true,trivial,Ne.symm Bool.false_ne_true⟩

/-- On nonempty reliable records, justified platonism, the explanatory
requirement and the impossibility of explanation are pairwise consistent. -/
theorem explanatory_trilemma :
    Trilemma
      (restrict (Record (D := Unit) (S := Bool)) (fun p => Platonism p.objects ∧ p.justified))
      (restrict Record Demand) (restrict Record Barrier) := by
  have a : Platonism (sample True True False) :=
    (sample_iff _ _ _).mpr ⟨trivial,trivial⟩
  exact ⟨⟨trial True True False,⟨a,trivial⟩,id⟩,
    ⟨trial True False False,⟨a,trivial⟩,fun _ => id⟩,
    ⟨trial False False False,id,fun _ => id⟩,
    fun p h d b => undercut p ⟨d,b⟩ h.1 h.2⟩

/-- Even under the platonist classification of the sample and with fixed
judgments, de re access and explainability are independent inputs. -/
theorem access_independent :
    Independent (fun p : Prop × Prop => Access (trial True p.1 p.2).val.objects)
      (fun p => (trial True p.1 p.2).val.explainable) := by
  have a : Access (sample True True True) := ⟨(),trivial,trivial⟩
  have n : ¬ Access (sample True True False) := fun ⟨_,_,h⟩ => h
  exact ⟨⟨⟨(False,True),a,id⟩,⟨(True,False),trivial,n⟩⟩,
    ⟨(True,True),a,trivial⟩,(False,False),n,id⟩

end PhilLib.MathAccess
