import PhilLib.Epistemology.Closure
import PhilLib.Logic.Background

/-!
# Skeptical alternatives and context shifts

The skeptical hypothesis targets one ordinary claim. Closure is static
modus ponens on a set of propositions. A contextual model permits changes
in the alternatives an attributor requires the subject to exclude, while
holding the subject's beliefs, evidence and actual world fixed.
-/

namespace PhilLib.Skepticism

open Comparison Epistemology Tracking

variable {W C : Type}

/-- A base model and additional alternatives made salient by each attribution context. -/
structure Policy (W C : Type) where
  base : Gettier.Model W
  extra : C → Relation W

/-- Raising alternatives leaves belief and normal support unchanged. -/
def context (s : Policy W C) (c : C) : Gettier.Model W where
  belief := s.base.belief
  normal := s.base.normal
  relevant w v := s.base.relevant w v ∨ s.extra c w v
  consistent := s.base.consistent
  supported := s.base.supported
  actual w := .inl (s.base.actual w)
  normal_possible w v h := .inl (s.base.normal_possible w v h)

/-- An attribution tests the same subject against the indicated context's requirements. -/
def Attributed (s : Policy W C) (w : W) (c : C) : Analysis W := Relevant (context s c) w

/-- Effective alternatives come from either the belief condition or the relevance condition. -/
def Effective (s : Policy W C) (w : W) (c : C) : Intension W :=
  fun v => s.base.belief w v ∨ s.base.relevant w v ∨ s.extra c w v

/-- Transfer permits a change of context between the two premises and the conclusion. -/
def Transfer (a b : Analysis W) :=
  ∀ p q, a p → a (fun w => p w → q w) → b q

/-- Holding the context fixed preserves modus ponens even under heightened scrutiny. -/
theorem fixed_closed (s : Policy W C) (w : W) (c : C) : Closed (Attributed s w c) :=
  relevant_closed (context s c) w

/-- The two box conditions together require truth on exactly the effective alternatives. -/
theorem attributed_iff (s : Policy W C) (w : W) (c : C) (p : Intension W) :
    Attributed s w c p ↔ Entails (Effective s w c) p :=
  Gettier.knows_iff_box (context s c) p w

/-- Preservation across contexts is equivalent to reverse inclusion of effective alternatives.
The converse uses the expressive power to name the whole effective range. -/
theorem preservation_iff (s : Policy W C) (w : W) (c d : C) :
    Implies (Attributed s w c) (Attributed s w d) ↔
      Implies (Effective s w d) (Effective s w c) :=
  Gettier.knows_transfer_iff (context s c) (context s d) w w

/-- Contexts agree on every attribution exactly when they test the same effective alternatives. -/
theorem invariance_iff (s : Policy W C) (w : W) (c d : C) :
    Equivalent (Attributed s w c) (Attributed s w d) ↔
      Equivalent (Effective s w c) (Effective s w d) := by
  rw [equivalent_iff, equivalent_iff, preservation_iff, preservation_iff, and_comm]

/-- A mixed-context deduction succeeds for every instance exactly when the conclusion
context adds no effective alternative. The reverse test uses the identity conditional. -/
theorem transfer_iff (s : Policy W C) (w : W) (c d : C) :
    Transfer (Attributed s w c) (Attributed s w d) ↔
      Implies (Effective s w d) (Effective s w c) := by
  rw [← preservation_iff]
  constructor
  · intro h p hp
    exact h p p hp ((attributed_iff s w c _).mpr (fun _ _ => id))
  · exact fun h p q hp hi => h _ (fixed_closed s w c p q hp hi)

/-- An enlarged range with one genuinely new world strictly reduces the attributed knowledge. -/
theorem expansion_strict (s : Policy W C) (w : W) (c d : C)
    (larger : Implies (Effective s w c) (Effective s w d))
    (fresh : Separates (Effective s w d) (Effective s w c)) :
    Strict (Attributed s w d) (Attributed s w c) := by
  obtain ⟨v, hd, hn⟩ := fresh
  refine ⟨(preservation_iff s w d c).mpr larger,
    ⟨Effective s w c, (attributed_iff _ _ _ _).mpr (fun _ => id), ?_⟩,
    ⟨fun _ => True, (attributed_iff _ _ _ _).mpr (fun _ _ => trivial)⟩⟩
  exact fun h => hn ((attributed_iff s w d _).mp h v hd)

namespace Paddock

open Tracking.Zoo

/-- Ordinary attribution ignores disguised mules. Scrutiny adds a painted mule as a rival. -/
def policy : Policy World Bool where
  base := {
    belief := fun _ v => v = .zebra
    normal := fun _ v => v = .zebra
    relevant := fun w v => v = w ∨ v = .zebra
    consistent := fun _ => ⟨.zebra, rfl⟩
    supported := fun _ => ⟨.zebra, rfl⟩
    actual := fun _ => .inl rfl
    normal_possible := fun _ _ h => .inr h
  }
  extra c _ v := c = true ∧ v = .paintedMule

/-- Knowledge is factive here and includes every valid proposition. -/
def Admissible (a : Analysis World) :=
  (∀ p, a p → p .zebra) ∧ ∀ p, Valid p → a p

/-- The subject knows that the animal is a zebra. -/
def Ordinary (a : Analysis World) := a isZebra

/-- The subject lacks knowledge ruling out the painted-mule hypothesis. -/
def Doubt (a : Analysis World) := ¬ a notPaintedMule

/-- Both contexts are admissible because relevance includes actuality and validities hold everywhere. -/
theorem admissible (c : Bool) : Admissible (Attributed policy .zebra c) :=
  ⟨fun _ h => h.2 .zebra ((context policy c).actual _), fun _ hp =>
    (attributed_iff _ _ _ _).mpr (fun v _ => hp v)⟩

/-- At a single context, closure and ignorance of the denial defeat ordinary knowledge. -/
theorem skeptical_argument :
    Implies (restrict Admissible (fun a => Closed a ∧ Doubt a))
      (restrict Admissible (fun a => ¬ Ordinary a)) :=
  fun a h hz => h.2 (h.1 _ _ hz (a.property.2 _ zebra_entails))

/-- Ordinary knowledge and skeptical ignorance can both be correctly attributed across contexts. -/
theorem shift :
    Ordinary (Attributed policy .zebra false) ∧ Doubt (Attributed policy .zebra true) := by
  constructor
  · apply (attributed_iff _ _ _ _).mpr
    intro v hv
    rcases hv with h | (h | h) | h
    · exact h
    · exact h
    · exact h
    · exact False.elim (Bool.false_ne_true h.1)
  · exact fun h => h.2 .paintedMule (.inr ⟨rfl, rfl⟩) rfl

/-- Adding the mule strictly narrows attribution and invalidates unrestricted transfer. -/
theorem scrutiny_strict :
    Strict (Attributed policy .zebra true) (Attributed policy .zebra false) := by
  apply expansion_strict
  · intro v hv
    exact hv.elim Or.inl (fun h => h.elim (fun k => .inr (.inl k))
      (fun k => False.elim (Bool.false_ne_true k.1)))
  · exact ⟨.paintedMule, .inr (.inr ⟨rfl, rfl⟩),
      by simp [Effective, policy]⟩

/-- The two contexts and the zoo tracking model realize each pair of commitments.
All three analyses accept the valid entailment and are factive at the zebra. -/
theorem closure_trilemma :
    Trilemma (restrict Admissible Ordinary) (restrict Admissible Doubt)
      (restrict Admissible Closed) := by
  have track : Admissible (Tracks scene) :=
    ⟨fun _ h => h.1, fun _ => tracks_of_valid scene⟩
  exact ⟨⟨⟨_, track⟩, zebra_tracks, conclusion_not_tracked⟩,
    ⟨⟨_, admissible false⟩, shift.1, fixed_closed _ _ _⟩,
    ⟨⟨_, admissible true⟩, shift.2, fixed_closed _ _ _⟩,
    fun a ho hd hc => skeptical_argument a ⟨hc, hd⟩ ho⟩

end Paddock
end PhilLib.Skepticism
