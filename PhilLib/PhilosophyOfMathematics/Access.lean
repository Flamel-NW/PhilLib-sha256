import PhilLib.Logic.Comparison

/-!
# Mathematical objects and epistemic access

The domain allows candidates that are not mathematical objects. Knowledge
is de re. A proposed necessary condition on its causal origin is distinct
from both the existence claim and the claim of mind independence.
-/

namespace PhilLib.MathAccess
open Comparison
variable {D : Type}

/-- A classification of candidates and a record of de re knowledge.
Abstract objects are assumed to lack causal contact with the knower. -/
structure Model (D : Type) where
  mathematical : D → Prop
  abstract : D → Prop
  independent : D → Prop
  knows : D → Prop
  contact : D → Prop
  isolated : ∀ x, abstract x → ¬ contact x

/-- There is some mathematical object. -/
def Realism (m : Model D) := ∃ x, m.mathematical x

/-- The existing mathematical objects are all abstract. -/
def Abstractness (m : Model D) := ∀ x, m.mathematical x → m.abstract x

/-- All mathematical objects are independent of minds and practices. -/
def Independence (m : Model D) := ∀ x, m.mathematical x → m.independent x

/-- Three commitments of mathematical platonism. -/
def Platonism (m : Model D) := Realism m ∧ Abstractness m ∧ Independence m

/-- The agent knows at least one mathematical object de re. -/
def Access (m : Model D) := ∃ x, m.mathematical x ∧ m.knows x

/-- Knowledge of an object requires causal contact with that object. -/
def Causal (m : Model D) := ∀ x, m.knows x → m.contact x

/-- A single mathematical object with varied status. This example
supplies contact for every concrete object. -/
def sample (a i k : Prop) : Model Unit where
  mathematical := fun _ => True
  abstract := fun _ => a
  independent := fun _ => i
  knows := fun _ => k
  contact := fun _ => ¬ a
  isolated := fun _ h e => e h

/-- In the sample abstractness and mind independence are separate requirements. -/
theorem sample_iff (a i k : Prop) : Platonism (sample a i k) ↔ a ∧ i := by
  simp [Platonism,Realism,Abstractness,Independence,sample]

/-- Existence can hold even for abstract objects constituted by us. -/
theorem realism_strict : Strict (Platonism (D := Unit)) Realism :=
  ⟨fun _ h => h.1, ⟨sample True False False,⟨(),trivial⟩,fun h =>
    ((sample_iff _ _ _).mp h).2⟩,sample True True False,
    (sample_iff _ _ _).mpr ⟨trivial,trivial⟩⟩

/-- Neither platonism nor access entails the other in the absence
of a necessary condition on knowledge. -/
theorem independent : Independent (Platonism (D := Unit)) Access := by
  have p (k) : Platonism (sample True True k) := (sample_iff _ _ _).mpr ⟨trivial,trivial⟩
  have n (k) : ¬ Platonism (sample False True k) := fun h => ((sample_iff _ _ _).mp h).1
  have y (a) : Access (sample a True True) := ⟨(),trivial,trivial⟩
  have z (a) : ¬ Access (sample a True False) := fun ⟨_,_,h⟩ => h
  exact ⟨⟨⟨_,p False,z True⟩,⟨_,y False,n True⟩⟩,⟨_,p True,y True⟩,_,n False,z False⟩

/-- General obstruction. Abstractness suffices without mind independence. -/
theorem obstruction (m : Model D) (a : Abstractness m) (k : Access m) : ¬ Causal m := by
  obtain ⟨x,h,f⟩ := k
  exact fun c => m.isolated x (a x h) (c x f)

/-- Each pair of the three theses can be maintained. The causal premise
is essential to this version of the access objection. -/
theorem access_trilemma : Trilemma (Platonism (D := Unit)) Access Causal :=
  ⟨independent.both, ⟨sample True True False,(sample_iff _ _ _).mpr ⟨trivial,trivial⟩,
    fun _ h => h.elim⟩, ⟨sample False True True,⟨(),trivial,trivial⟩,fun _ _ => id⟩,
    fun m h => obstruction m h.2.1⟩

/-- A causal condition on knowledge conflicts with knowing an abstract
mathematical object even in a mixed ontology. -/
theorem contact_conflict :
    Conflict (Causal (D := Unit))
      (fun m => ∃ x, m.mathematical x ∧ m.abstract x ∧ m.knows x) :=
  ⟨⟨sample False True True,fun _ _ => id⟩,⟨sample True True True,(),trivial,trivial,trivial⟩,
    fun ⟨m,c,x,_,a,k⟩ => m.isolated x a (c x k)⟩

end PhilLib.MathAccess
