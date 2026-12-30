import PhilLib.Epistemology.KnowledgeBelief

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

/-- Truth at the evaluation point together with belief and truth on normal alternatives. -/
def JTB (p : Intension W) (w : W) :=
  p w ∧ Box m.belief p w ∧ Box m.normal p w

/-- Knowledge requires belief and truth throughout the relevant alternatives. -/
def Knows (p : Intension W) (w : W) :=
  Box m.belief p w ∧ Box m.relevant p w

/-- The knowledge test ranges over both doxastic and relevant alternatives.
The model requires only normal alternatives to be relevant. -/
def Model.knowledgeRange : Relation W := fun w v => m.belief w v ∨ m.relevant w v

/-- Actuality supplies the truth condition even if neither box is factive. -/
def Model.jtbRange : Relation W := fun w v => v = w ∨ m.belief w v ∨ m.normal w v

/-- Combining the two tests leaves both original relations available. -/
theorem knows_iff_box (p : Intension W) (w : W) :
    Knows m p w ↔ Box m.knowledgeRange p w :=
  ⟨fun h v e => e.elim (h.1 v) (h.2 v),
    fun h => ⟨fun v e => h v (.inl e), fun v e => h v (.inr e)⟩⟩

/-- A relevance-only test recovers this reading of knowledge exactly under
the knowledge-to-belief bridge for the two original boxes. -/
theorem relevance_alone_iff :
    (∀ p w, Knows m p w ↔ Box m.relevant p w) ↔
      Epistemology.KnowledgeImpliesBelief m.relevant m.belief :=
  ⟨fun h p w k => ((h p w).mpr k).1, fun h p w => ⟨And.right, fun k => ⟨h p w k,k⟩⟩⟩

/-- Transfer between two models at possibly different cases tests the
combined ranges by reverse inclusion. The converse uses all intensions. -/
theorem knows_transfer_iff (n : Model W) (w v : W) :
    (∀ p, Knows m p w → Knows n p v) ↔
      ∀ u, n.knowledgeRange v u → m.knowledgeRange w u :=
  Iff.trans
    ⟨fun h p a => (knows_iff_box n p v).mp (h p ((knows_iff_box m p w).mpr a)),
     fun h p a => (knows_iff_box n p v).mpr (h p ((knows_iff_box m p w).mp a))⟩
    (box_transfer_iff m.knowledgeRange n.knowledgeRange w v)

/-- A single range represents JTB without making belief or normal support factive. -/
theorem jtb_iff_box (p : Intension W) (w : W) :
    JTB m p w ↔ Box m.jtbRange p w := by
  constructor
  · rintro h v (rfl | b | n)
    · exact h.1
    · exact h.2.1 v b
    · exact h.2.2 v n
  · exact fun h => ⟨h w (.inl rfl), fun v b => h v (.inr (.inl b)),
      fun v n => h v (.inr (.inr n))⟩

/-- A supported belief can have a true consequence even if the premise is
false. Box closure alone says nothing about actual deduction or basing. -/
theorem jtb_of_supported_entailment {p q : Intension W} {w : W} (step : Entails p q)
    (belief : Box m.belief p w) (support : Box m.normal p w) (truth : q w) : JTB m q w :=
  ⟨truth, box_mono _ step w belief, box_mono _ step w support⟩

/-- This model's knowledge criterion entails justified true belief. -/
theorem jtb_of_knows {p : Intension W} {w : W} (h : Knows m p w) : JTB m p w :=
  ⟨(Frame.t_iff _).mpr m.actual p w h.2, h.1,
    (box_transfer_iff m.relevant m.normal w w).mpr (m.normal_possible w) p h.2⟩

/-- JTB suffices for every proposition exactly when actuality, belief, and normality cover all relevant alternatives. -/
theorem sufficiency_iff (w : W) :
    (∀ p, JTB m p w → Knows m p w) ↔
      ∀ v, m.relevant w v → v = w ∨ m.belief w v ∨ m.normal w v :=
  Iff.trans
    ⟨fun h p b => (h p ((jtb_iff_box m p w).mpr b)).2,
     fun h p j => ⟨j.2.1, h p ((jtb_iff_box m p w).mp j)⟩⟩
    (box_transfer_iff m.jtbRange m.relevant w w)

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

/-- Ford ownership holds only in the corresponding alternative. -/
def owns : Intension World := fun v => v = ford
/-- The disjunction of Ford ownership and the Barcelona alternative. -/
def conclusion : Intension World := fun v => owns v ∨ v = barcelona

/-- The initial belief is supported but false. -/
theorem false_lemma :
    Box scene.belief owns barcelona ∧ Box scene.normal owns barcelona ∧ ¬ owns barcelona :=
  ⟨fun _ h => h, fun _ h => h, by simp [owns]⟩

/-- Disjunction introduction preserves belief and justification. The other disjunct happens to be true. -/
theorem lucky_truth : JTB scene conclusion barcelona := by
  have h : Entails owns conclusion := fun _ h => .inl h
  exact jtb_of_supported_entailment scene h false_lemma.1 false_lemma.2.1 (.inr rfl)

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
