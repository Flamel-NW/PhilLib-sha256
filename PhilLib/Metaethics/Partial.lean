import PhilLib.Metaethics.Realism

/-!
# Belief, propositional content and gaps

No verdict can record a gap in an assessable claim or the absence
of such a claim. The new field separates these two interpretations.
-/

namespace PhilLib.MoralClaims
open Comparison
variable {S A : Type}

/-- The existence of a verdict requires truth-apt content. An item can
be truth-apt even though its presupposition fails at a given stance. -/
structure Speech (S A : Type) where
  data : Practice S A
  apt : A → Prop
  sound : ∀ s a b, data.verdict s a = some b → apt a

/-- A belief-expressive practice with truth-apt content, allowing gaps. -/
def Propositional (m : Speech S A) := ∀ a, m.apt a ∧ m.data.belief a

/-- A missing truth value at the actual stance. -/
def Gap (m : Speech S A) := ∃ a, m.apt a ∧ m.data.verdict m.data.actual a = none

/-- Every predication at the actual stance has a verdict. -/
def ActualTotal (m : Speech S A) := ∀ a, ∃ b, m.data.verdict m.data.actual a = some b

/-- Systematic actual falsity need not require totality elsewhere. -/
def ActualError (m : Speech S A) :=
  Propositional m ∧ ∀ a, m.data.verdict m.data.actual a = some false

/-- Totality across the whole stance space is the extra condition behind
the original bivalent reading. -/
theorem bivalence_iff :
    Equivalent (fun m : Speech S A => Cognitive m.data)
      (fun m => Propositional m ∧ ∀ s a, ∃ b, m.data.verdict s a = some b) := by
  intro m
  constructor
  · intro h
    refine ⟨fun a => ?_,h.2⟩
    obtain ⟨b,e⟩ := h.2 m.data.actual a
    exact ⟨m.sound _ _ b e,h.1 a⟩
  · exact fun h => ⟨fun a => (h.1 a).2,h.2⟩

/-- Actual failure plus actual totality is enough for the error verdict. -/
theorem actual_error_iff :
    Equivalent (ActualError (S := S) (A := A))
      (fun m => Propositional m ∧ ¬ Success m.data ∧ ActualTotal m) := by
  intro m
  constructor
  · rintro ⟨a,b⟩
    exact ⟨a,(fun ⟨i,e⟩ => by cases (b i).symm.trans e),fun i => ⟨false,b i⟩⟩
  · rintro ⟨a,b,c⟩
    refine ⟨a,fun i => ?_⟩
    obtain ⟨v,e⟩ := c i
    cases v
    · exact e
    · exact (b ⟨i,e⟩).elim

/-- A failed positive predication can also be unsettled. This additional
disjunct is exactly what disappears in the bivalent success/error partition. -/
theorem missing_verdict :
    Equivalent (fun m : Speech S A => Propositional m ∧ ¬ Success m.data)
      (fun m => ActualError m ∨ (Propositional m ∧ ¬ Success m.data ∧ Gap m)) := by
  intro m
  constructor
  · rintro ⟨p,n⟩
    by_cases g : Gap m
    · exact .inr ⟨p,n,g⟩
    left
    apply (actual_error_iff m).mpr
    refine ⟨p,n,fun i => ?_⟩
    cases e : m.data.verdict m.data.actual i with
    | none => exact (g ⟨i,(p i).1,e⟩).elim
    | some b => exact ⟨b,rfl⟩
  · rintro (e|g)
    · have h := (actual_error_iff m).mp e
      exact ⟨h.1,h.2.1⟩
    · exact ⟨g.1,g.2.1⟩

/-- A propositional practice with a single verdict varying by stance. -/
def assertion (v : Bool → Option Bool) : Speech Bool Unit :=
  ⟨⟨true,fun s _ => v s,fun _ => True,fun _ => False⟩, fun _ => True, fun _ _ _ _ => trivial⟩

/-- Without totality, nonsuccess does not imply systematic falsity. -/
theorem gap_strict :
    Strict (ActualError (S := Bool) (A := Unit))
      (fun m => Propositional m ∧ ¬ Success m.data) := by
  refine ⟨fun m h => (missing_verdict m).mpr (.inl h),
    ⟨assertion (fun _ => none), ⟨fun _ => ⟨trivial,trivial⟩,?_⟩,?_⟩,
    assertion (fun _ => some false), fun _ => ⟨trivial,trivial⟩,fun _ => rfl⟩
  · rintro ⟨_,h⟩; cases h
  · exact fun h => by cases h.2 ()

/-- A gap at a counterfactual stance can defeat the older test even when
every actual positive predication is false. -/
theorem global_strict :
    Strict (fun m : Speech Bool Unit => Error m.data) ActualError := by
  refine ⟨fun m h => ⟨((bivalence_iff m).mp h.1).1,h.2⟩,
    ⟨assertion (fun s => if s then some false else none),
      ⟨fun _ => ⟨trivial,trivial⟩,fun _ => rfl⟩,?_⟩,
    assertion (fun _ => some false), ⟨fun _ => trivial,fun _ _ => ⟨false,rfl⟩⟩, fun _ => rfl⟩
  intro h
  obtain ⟨_,e⟩ := h.1.2 false ()
  cases e

end PhilLib.MoralClaims
