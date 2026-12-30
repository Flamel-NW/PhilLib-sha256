import PhilLib.Politics.Entitlement

/-!
# Counterfactual title after an injustice

An inquiry fixes a defective record for one holding and a range of eligible
alternatives supplied by the investigator. Only alternatives passing the
ordinary tests for title count. The two standards below describe the evidence
about who would have held title. Neither authorizes a new transfer, specifies
compensation, or selects a probability distribution over the alternatives.
-/

namespace PhilLib.Title
open Comparison

variable {P : Type}

/-- A disputed record and an independent eligibility test. A valid alternative
must exist so that universal support cannot arise merely from lack of evidence. -/
structure Inquiry (P : Type) where
  actual : History P
  defective : ¬ Valid actual
  eligible : History P → Prop
  viable : ∃ h, eligible h ∧ Valid h

/-- Some eligible valid alternative entitles the person. -/
def Possible (i : Inquiry P) (p : P) : Prop :=
  ∃ h, i.eligible h ∧ Valid h ∧ Entitled h.claimant h.origin h.log p

/-- Every eligible valid alternative entitles the person. -/
def Secure (i : Inquiry P) (p : P) : Prop :=
  ∀ h, i.eligible h → Valid h → Entitled h.claimant h.origin h.log p

/-- The terminal owner is invariant even if the transaction histories differ. -/
def UniqueTitle (i : Inquiry P) : Prop :=
  ∀ h k, i.eligible h → Valid h → i.eligible k → Valid k → holder h = holder k

/-- Viability makes universal support stronger than existential support. -/
theorem secure_implies_possible (i : Inquiry P) : Implies (Secure i) (Possible i) := by
  obtain ⟨h, e, v⟩ := i.viable
  exact fun p s => ⟨h, e, v, s h e v⟩

/-- The two tests agree on every person exactly when the eligible valid
histories agree on the owner. The histories need not themselves coincide. -/
theorem agreement_iff_unique :
    Equivalent (fun i : Inquiry P => Equivalent (Secure i) (Possible i)) UniqueTitle := by
  intro i
  constructor
  · intro agree h k eh vh ek vk
    have s := (agree (holder h)).mpr ⟨h, eh, vh, vh⟩
    exact ((path_iff _ _ _ _).mp (s k ek vk)).2.2
  · intro unique p
    refine ⟨secure_implies_possible i p, ?_⟩
    rintro ⟨h, eh, vh, hp⟩ k ek vk
    have eq : p = holder h := ((path_iff _ _ _ _).mp hp).2.2
    rw [eq, unique h k eh vh ek vk]
    exact vk

/-- With a fixed defective record, admitting a second possible owner
can destroy security without eliminating the first owner's possibility. -/
theorem secure_strict (p : Bool) :
    Strict (fun i : Inquiry Bool => Secure i p) (fun i => Possible i p) := by
  let bad : History Bool := ⟨p, False, []⟩
  have defect : ¬ Valid bad := fun h => ((initial p p False).mp h).1
  let clean (q : Bool) : History Bool := ⟨q, True, []⟩
  have valid (q : Bool) : Valid (clean q) := .acquire trivial
  let broad : Inquiry Bool :=
    ⟨bad, defect, fun h => h = clean p ∨ h = clean (!p), clean p, .inl rfl, valid p⟩
  let narrow : Inquiry Bool :=
    ⟨bad, defect, fun h => h = clean p, clean p, rfl, valid p⟩
  refine ⟨fun i => secure_implies_possible i p, ⟨broad, ?_, ?_⟩, narrow, ?_⟩
  · exact ⟨clean p, .inl rfl, valid p, valid p⟩
  · intro s
    have eq := ((initial (!p) p True).mp (s (clean (!p)) (.inr rfl) (valid (!p)))).2
    cases p <;> contradiction
  · intro h e _
    change h = clean p at e
    rw [e]
    exact valid p

/-- Appending any finite sequence of ordinary resales preserves the defect.
This applies to the actual record of every inquiry, even if a title is secure. -/
theorem resale_no_cure (sales : List (Transfer P)) :
    Implies (fun h : History P => ¬ Valid h)
      (fun h => ¬ Valid { h with log := h.log ++ sales }) := by
  intro h bad
  suffices aux : ∀ ts : List (Transfer P), ¬ Valid { h with log := h.log ++ ts.reverse } by
    simpa using aux sales.reverse
  intro ts
  induction ts with
  | nil => simpa using bad
  | cons t ts ih =>
    rw [List.reverse_cons, ← List.append_assoc]
    exact fun v => ih (no_cure t { h with log := h.log ++ ts.reverse } v)

end PhilLib.Title
