import PhilLib.Epistemology.Knowledge

/-!
# Gettier's Ford and Barcelona case

Three relations represent belief, normal outcomes given the evidence, and relevant alternatives.
This model requires knowledge to hold throughout the relevant alternatives. That criterion is an
interpretive choice. Neither JTB nor the case assumptions stipulate a failure of knowledge.
-/

namespace PhilLib.Gettier

variable {W : Type}

/-- Belief and normal evidence each admit a world. The actual world is a relevant alternative. -/
structure Model (W : Type) where
  belief : Relation W
  normal : Relation W
  relevant : Relation W
  consistent : Frame.Serial belief
  supported : Frame.Serial normal
  actual : Frame.Reflexive relevant
  normal_possible : ∀ w v, normal w v → relevant w v

variable (m : Model W)

def JTB (p : Intension W) (w : W) :=
  p w ∧ Box m.belief p w ∧ Box m.normal p w

/-- Knowledge requires belief and truth throughout the relevant alternatives. -/
def Knows (p : Intension W) (w : W) :=
  Box m.belief p w ∧ Box m.relevant p w

/-- This model's knowledge criterion entails justified true belief. -/
theorem jtb_of_knows {p : Intension W} {w : W} (h : Knows m p w) : JTB m p w :=
  ⟨h.2 w (m.actual w), h.1, fun v hv => h.2 v (m.normal_possible w v hv)⟩

/-- JTB suffices for every proposition exactly when actuality, belief, and normality cover all relevant alternatives. -/
theorem sufficiency_iff (w : W) :
    (∀ p, JTB m p w → Knows m p w) ↔
      ∀ v, m.relevant w v → v = w ∨ m.belief w v ∨ m.normal w v := by
  constructor
  · intro h
    let p : Intension W := fun v => v = w ∨ m.belief w v ∨ m.normal w v
    have hp : JTB m p w :=
      ⟨.inl rfl, fun _ hb => .inr (.inl hb), fun _ hn => .inr (.inr hn)⟩
    exact (h p hp).2
  · rintro cover p ⟨ht, hb, hn⟩
    refine ⟨hb, ?_⟩
    intro v hv
    rcases cover v hv with rfl | h | h
    · exact ht
    · exact hb v h
    · exact hn v h

namespace Ford

/-- Jones owns a Ford, Brown happens to be in Barcelona, or neither holds. -/
inductive World where
  | ford | barcelona | neither
  deriving DecidableEq

open World

/-- The apparent evidence is the same throughout. Both belief and normality point to the Ford world. -/
def scene : Model World where
  belief := fun _ v => v = ford
  normal := fun _ v => v = ford
  relevant := fun _ _ => True
  consistent := fun _ => ⟨ford, rfl⟩
  supported := fun _ => ⟨ford, rfl⟩
  actual := fun _ => trivial
  normal_possible := fun _ _ _ => trivial

def owns : Intension World := fun v => v = ford
def conclusion : Intension World := fun v => owns v ∨ v = barcelona

/-- The initial belief is supported but false. -/
theorem false_lemma :
    Box scene.belief owns barcelona ∧ Box scene.normal owns barcelona ∧ ¬ owns barcelona :=
  ⟨fun _ h => h, fun _ h => h, by simp [owns]⟩

/-- Disjunction introduction preserves belief and justification. The other disjunct happens to be true. -/
theorem lucky_truth : JTB scene conclusion barcelona := by
  have h : Entails owns conclusion := fun _ h => .inl h
  exact ⟨.inr rfl, box_mono _ h _ false_lemma.1, box_mono _ h _ false_lemma.2.1⟩

/-- The evidence leaves open a world in which both disjuncts are false. -/
theorem not_known : ¬ Knows scene conclusion barcelona := by
  intro h
  have bad := h.2 neither trivial
  simp [conclusion, owns] at bad

/-- Justified true belief can leave a relevant counterexample open. -/
theorem jtb_insufficient : ¬ ∀ p w, JTB scene p w → Knows scene p w :=
  fun h => not_known (h _ _ lucky_truth)

end Ford
end PhilLib.Gettier
