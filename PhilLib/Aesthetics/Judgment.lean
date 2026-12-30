import PhilLib.Logic.Comparison
import PhilLib.Logic.Determination

/-!
# Aesthetic judgment, disagreement and value

A report, a response and a proposed correct verdict have different roles.
Determination is tested across all objects in the given class.
-/

namespace PhilLib.Taste
open Comparison

variable {W F C V J : Type}

/-- Formalism about the verdict in question. -/
def Formal (form : W → F) (value : W → V) := Determines form value

/-- The verdict may also depend on the category under which the work falls. -/
def Contextual (form : W → F) (category : W → C) (value : W → V) :=
  Determines (fun w => (form w,category w)) value

/-- A formal base always suffices after adding category information. -/
theorem formal_context (form : W → F) (category : W → C) :
    Implies (Formal (V := V) form) (Contextual form category) :=
  fun _ h x y e => h x y (congrArg Prod.fst e)

/-- Permitting category as part of the base makes no difference to the
space of judgments exactly when form already fixes category. -/
theorem category_iff (form : W → F) :
    Equivalent (fun c : W → C =>
      Equivalent (Formal (V := C) form) (Contextual form c))
      (Determines form) := by
  intro c
  constructor
  · intro h
    exact (h c).mpr fun _ _ e => congrArg Prod.snd e
  · intro h v
    exact ⟨formal_context _ _ v,fun k x y e => k x y (Prod.ext e (h x y e))⟩

/-- Two works share form but belong to different critical categories. -/
theorem contextual_strict :
    Strict (Formal (V := Bool) (fun _ : Bool => ()))
      (Contextual (fun _ => ()) id) :=
  ⟨formal_context _ _, ⟨id,fun _ _ e => congrArg Prod.snd e,
    fun h => Bool.false_ne_true (h false true rfl)⟩,
    fun _ => true,fun _ _ _ => rfl⟩

/-- Each judge's reports about the features, response and value of one work. -/
structure Panel (J F V : Type) where
  description : J → F
  response : J → V
  verdict : J → V

/-- The panel agrees on a report. -/
def Agrees (f : J → V) := ∀ i j, f i = f j

/-- The members give the same verdict whenever their descriptions agree. -/
def Shared (p : Panel J F V) := Determines p.description p.verdict

/-- One evaluative standard on the reported descriptions fits the panel. -/
theorem standard_iff :
    Equivalent (Shared (J := J) (F := F) (V := V))
      (fun p => ∃ f : {x // ∃ j, p.description j = x} → V,
        ∀ j, f ⟨p.description j,j,rfl⟩ = p.verdict j) :=
  fun p => Determines.iff_factor p.description p.verdict

/-- When descriptions agree, a shared standard is equivalent to agreement in verdict. -/
theorem consensus_iff (d : J → F) (a : Agrees d) :
    Equivalent (fun v : J → V => Determines d v) Agrees :=
  fun _ => ⟨fun h i j => h i j (a i j),fun h i j _ => h i j⟩

/-- Variation in descriptions and variation in verdicts can come apart
even if each judge simply reports the corresponding response. -/
theorem disagreement_independent :
    Independent (fun p : Panel Bool Bool Bool => p.response = p.verdict ∧ Agrees p.description)
      (fun p => p.response = p.verdict ∧ Agrees p.verdict) := by
  have yes : Agrees (fun _ : Bool => true) := fun _ _ => rfl
  have no : ¬ Agrees (id : Bool → Bool) := fun h => Bool.false_ne_true (h false true)
  exact ⟨⟨⟨⟨_,id,id⟩,⟨rfl,yes⟩,fun h => no h.2⟩,
    ⟨⟨id,_,_⟩,⟨rfl,yes⟩,fun h => no h.2⟩⟩,
    ⟨⟨_,_,_⟩,⟨rfl,yes⟩,rfl,yes⟩,
    ⟨id,id,id⟩,fun h => no h.2,fun h => no h.2⟩

/-- A response report and an independently fixed correct verdict can
coincide. If the panel differs in response, they cannot do so for every judge. -/
theorem correctness_conflict {r : J → V} (dis : ¬ Agrees r) (v : V) :
    Conflict (fun j => j = r) (fun j => ∀ i, j i = v) :=
  ⟨⟨r,rfl⟩, ⟨fun _ => v, fun _ => rfl⟩,
    fun ⟨j,e,h⟩ => dis (e ▸ (show Agrees j from fun a b => (h a).trans (h b).symm))⟩

end PhilLib.Taste
