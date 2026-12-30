import PhilLib.Logic.Comparison

/-!
# Text, purpose and legislative intent

Each admissible reading determines an answer to a question. Secure answers
survive all readings left open by the selected method. An interpretation
that leaves no admissible reading must be rejected before asking for answers.
-/

namespace PhilLib.Statute
open Comparison
variable {R : Type}

/-- A nonempty set of candidate readings. -/
abbrev Method (R : Type) := {m : R → Prop // ∃ r, m r}

/-- A positive answer is secure across the selected readings. -/
def Secure (m : Method R) (issue : R → Prop) := ∀ r, m.val r → issue r

/-- Adding admissible readings weakens the stock of secure conclusions.
Tests on every subset suffice for the converse. -/
theorem scope_iff (text : Method R) :
    Equivalent (fun m : Method R => Implies (Secure text) (Secure m))
      (fun m => Implies m.val text.val) :=
  fun m => universal_iff_subset (P := text.val) (Q := m.val)

/-- The stock of secure answers determines the underlying readings. -/
theorem complete_iff (text : Method R) :
    Equivalent (fun m : Method R => Equivalent (Secure text) (Secure m))
      (fun m => Equivalent text.val m.val) := by
  intro m
  change Equivalent (Secure text) (Secure m) ↔ Equivalent text.val m.val
  rw [equivalent_iff, equivalent_iff]
  exact (and_congr (scope_iff text m) (scope_iff m text)).trans and_comm

/-- One text supports two readings. The purpose filter favors one,
and the evidence of actual intent favors the other. -/
def text : Method Bool := ⟨fun _ => True,false,trivial⟩

/-- The objectified purpose supports extending the provision. -/
def purpose : Method Bool := ⟨fun b => b = true,true,rfl⟩

/-- The attributed actual intent supports the narrow reading. -/
def intent : Method Bool := ⟨fun b => b = false,false,rfl⟩

/-- Purpose settles an issue left open by text alone. -/
theorem text_strict : Strict (Secure text) (Secure purpose) :=
  ⟨(scope_iff text purpose).mpr (fun _ _ => trivial),
    ⟨purpose.val,fun _ => id,fun h => Bool.false_ne_true (h false trivial)⟩,
    fun _ => True,fun _ _ => trivial⟩

/-- On these readings a determinate narrow answer conflicts with
a determinate broad answer concerning a single provision. -/
theorem opposed_conflict :
    Conflict (fun m : Method Bool => Secure m purpose.val)
      (fun m => Secure m intent.val) := by
  refine ⟨⟨purpose,fun _ => id⟩,⟨intent,fun _ => id⟩,?_⟩
  rintro ⟨m,b,n⟩
  obtain ⟨r,h⟩ := m.property
  exact (Ne.symm Bool.false_ne_true) ((b r h).symm.trans (n r h))

/-- No question admits opposite secure conclusions iff there is a reading
the methods share. -/
theorem overlap_iff (m : Method R) :
    Equivalent (fun n : Method R =>
      ¬ ∃ q, Secure m q ∧ Secure n (fun r => ¬ q r))
      (fun n => Compatible m.val n.val) := by
  intro n
  constructor
  · intro h
    exact Classical.byContradiction fun d =>
      h ⟨m.val,fun _ => id,fun r b a => d ⟨r,a,b⟩⟩
  · rintro ⟨r,a,b⟩ ⟨_,c,d⟩
    exact d r b (c r a)

/-- For purpose and intent these two methods generate opposite verdicts,
while sharing tautologies and omitting contradictions. -/
theorem purpose_intent : Independent (Secure purpose) (Secure intent) := by
  refine ⟨⟨⟨purpose.val,fun _ => id,fun h => Bool.false_ne_true (h false rfl)⟩,
    ⟨intent.val,fun _ => id,fun h => (Ne.symm Bool.false_ne_true) (h true rfl)⟩⟩,
    ⟨fun _ => True,fun _ _ => trivial,fun _ _ => trivial⟩,
    fun _ => False,fun h => h true rfl,fun h => h false rfl⟩

/-- For nested sets of readings, secure answers expand strictly exactly when the narrower method excludes a reading. -/
theorem narrowing_iff {R : Type} (m n : Method R) (h : Implies n.val m.val) :
    Strict (Secure m) (Secure n) ↔ Separates m.val n.val :=
  strict_universal_iff h

end PhilLib.Statute
