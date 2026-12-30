import PhilLib.Science.Confirmation
import PhilLib.Logic.MinimalConflict

/-!
# Incompatibility and evidence from evil

The logical challenge concerns a specified intervention policy. The
evidential challenge is a separate comparison of finite likelihoods.
-/

namespace PhilLib.Evil

open Comparison Confirmation
variable {E : Type}

/-- Each index describes a possible evil. Reasons to permit it include
unavoidable losses of a greater good or the prevention of worse evils. -/
structure Situation (E : Type) where
  occurs : E → Prop
  known : E → Prop
  preventable : E → Prop
  reason : E → Prop

/-- Complete awareness of the evils that occur. -/
def Knowledge (s : Situation E) := ∀ e, s.occurs e → s.known e

/-- Every indexed evil lies within the agent's power to prevent.
The index set must exclude logically impossible preventions. -/
def Power (s : Situation E) := ∀ e, s.preventable e

/-- The agent permits a known preventable evil only with sufficient reason. -/
def Good (s : Situation E) :=
  ∀ e, s.occurs e → s.known e → s.preventable e → s.reason e

/-- The conjunction of the three local attributes. -/
def Attributes (s : Situation E) := Knowledge s ∧ Power s ∧ Good s

/-- At least one evil occurs without a sufficient reason for permission. -/
def Gratuitous (s : Situation E) := ∃ e, s.occurs e ∧ ¬ s.reason e

/-- A gratuitous evil under the local goodness condition exhibits a
specific limit of knowledge or power. -/
theorem obstacle :
    Implies (fun s : Situation E => Good s ∧ Gratuitous s)
      (fun s => ∃ e, s.occurs e ∧ (¬ s.known e ∨ ¬ s.preventable e)) := by
  rintro s ⟨g,e,h,n⟩
  refine ⟨e,h,?_⟩
  rcases Classical.em (s.known e) with k|k
  · exact .inr (fun p => n (g e h k p))
  · exact .inl k

/-- Given knowledge and power, the local policy holds exactly when
every occurring evil has a sufficient reason. -/
theorem attributes_iff :
    Equivalent (Attributes (E := E))
      (fun s => Knowledge s ∧ Power s ∧ ¬ Gratuitous s) := by
  intro s
  constructor
  · rintro ⟨k,p,g⟩
    exact ⟨k,p,fun ⟨e,h,n⟩ => n (g e h (k e h) (p e))⟩
  · rintro ⟨k,p,n⟩
    exact ⟨k,p,fun e h _ _ => Classical.byContradiction fun f => n ⟨e,h,f⟩⟩

/-- A single occurring evil with three independently specified conditions. -/
def single (k p r : Prop) : Situation Unit :=
  ⟨fun _ => True,fun _ => k,fun _ => p,fun _ => r⟩

/-- Assuming a reason to permit an evil restores logical compatibility.
The example supplies no argument that such a reason actually obtains. -/
theorem compatible :
    Compatible (Attributes (E := Unit)) (fun s => ∃ e, s.occurs e) :=
  ⟨single True True True, ⟨fun _ _ => trivial,fun _ => trivial,
    fun _ _ _ _ => trivial⟩, (),trivial⟩

/-- The logical incompatibility requires a gratuitous evil. -/
theorem gratuitous_conflict : Conflict (Attributes (E := Unit)) Gratuitous :=
  ⟨⟨compatible.choose,compatible.choose_spec.1⟩,
    ⟨single True True False, (),trivial,id⟩,
    fun ⟨s,a,g⟩ => ((attributes_iff s).mp a).2.2 g⟩

/-- Four independently removable commitments in the logical challenge. -/
inductive Premise where
  | knows | can | good | gratuitous

/-- Keep the ability, awareness, moral policy and existence claims separate. -/
def clause : Premise → Situation Unit → Prop
  | .knows => Knowledge
  | .can => Power
  | .good => Good
  | .gratuitous => Gratuitous

/-- Each deletion is witnessed by one occurring evil. -/
def witness : Premise → Situation Unit
  | .knows => single False True False
  | .can => single True False False
  | .good => single True True False
  | .gratuitous => single True True True

/-- Deleting any commitment permits all the remaining ones. -/
theorem removal (i : Premise) : omitOne clause i (witness i) := by
  intro j h
  cases i <;> cases j <;>
    simp_all [clause,witness,single,Knowledge,Power,Good,Gratuitous]

/-- The four-claim package is minimally inconsistent even when some
evil must occur in every admissible situation. -/
theorem minimal :
    MinimalConflict (fun s => ∃ e, s.occurs e) clause := by
  constructor
  · exact ⟨single True True True, (), trivial⟩
  · intro s _ h
    exact gratuitous_conflict.incompatible
      ⟨s,⟨h .knows,h .can,h .good⟩,h .gratuitous⟩
  · intro i
    refine ⟨witness i, ⟨(), ?_⟩,removal i⟩
    cases i <;> trivial

/-- In an equiprobable table, no case realizes both the hypothesis and
the specified evil. The evidence and hypothesis have positive marginals. -/
def Excluded (t : Table) := t.a = 0

/-- The evidence favors the complement over the hypothesis. -/
def Against (t : Table) := Favors (complement t)

/-- Favoring the complement lowers the probability of the hypothesis. -/
theorem against_iff :
    Equivalent Against (fun t => t.a * ((t.a + t.b) + (t.c + t.d)) <
      (t.a + t.b) * (t.a + t.c)) := by
  intro t
  change Favors (complement t) ↔ _
  rw [favors_iff (complement t)]
  simp only [PositiveAssociation,complement,Nat.mul_add,Nat.add_mul,Nat.mul_comm t.c t.b,
    Nat.mul_comm t.b t.a,Nat.mul_comm t.d t.a]
  omega

/-- Zero joint support suffices for adverse evidence. Positive joint
support is also possible under an adverse likelihood comparison. -/
theorem exclusion_strict : Strict Excluded Against := by
  refine ⟨?_, ⟨⟨1,2,2,1,by decide,by decide,by decide⟩, ?_, ?_⟩,
    ⟨0,1,1,0,by decide,by decide,by decide⟩,rfl⟩
  · intro t h
    have x := t.evidence
    have y := t.hypothesis
    unfold Excluded at h
    apply (favors_iff _).mpr
    change t.c * t.b > t.d * t.a
    rw [h,Nat.mul_zero]
    exact Nat.mul_pos (by omega) (by omega)
  · simp [Against,Favors,complement]
  · simp [Excluded]

/-- Adverse evidence need not deprive the hypothesis of a posterior majority. -/
theorem majority_compatible : Compatible Against Probable :=
  ⟨⟨3,4,1,1,by decide,by decide,by decide⟩,
    by simp [Against,Favors,complement], by simp [Probable]⟩

end PhilLib.Evil
