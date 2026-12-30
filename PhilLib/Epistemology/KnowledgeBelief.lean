import PhilLib.Epistemology.Knowledge
import PhilLib.Logic.Comparison

/-!
# Knowledge, belief, and introspection

Knowledge and belief may have different accessibility relations on a common space.
All interaction principles here quantify over the full algebra of propositions.
-/

namespace PhilLib.Epistemology

universe u

open Comparison

variable {W : Type u}

/-- A serial, transitive and right Euclidean doxastic frame. -/
structure KD45 (R : Relation W) : Prop where
  serial : Frame.Serial R
  trans : Frame.Transitive R
  euclidean : Frame.Euclidean R

/-- Each known proposition is believed. -/
def KnowledgeImpliesBelief (K B : Relation W) := ∀ p, Entails (Box K p) (Box B p)
/-- Believing a proposition entails believing that one knows it. -/
def BelievesKnowledge (K B : Relation W) := ∀ p, Entails (Box B p) (Box B (Box K p))
/-- Each belief is known to be held. -/
def KnowsBeliefs (K B : Relation W) := ∀ p, Entails (Box B p) (Box K (Box B p))

/-- Knowledge entails belief exactly when every doxastic alternative is epistemically possible. -/
theorem knowledge_belief_iff (K B : Relation W) :
    KnowledgeImpliesBelief K B ↔ ∀ w v, B w v → K w v :=
  ⟨fun h w => (box_transfer_iff K B w w).mp (fun p => h p w),
   fun h p w => (box_transfer_iff K B w w).mpr (h w) p⟩

/-- Believing that one knows every belief is equivalent to closure along B-then-K paths. -/
theorem believes_knowledge_iff (K B : Relation W) :
    BelievesKnowledge K B ↔ ∀ w v u, B w v → K v u → B w u :=
  box_chain_iff B B K

/-- Knowing one's beliefs reverses the order of the two relations in the frame condition. -/
theorem knows_beliefs_iff (K B : Relation W) :
    KnowsBeliefs K B ↔ ∀ w v u, K w v → B v u → B w u :=
  box_chain_iff B K B

/-- Negative introspection for knowledge, consistency of belief, and two bridges force
knowledge and belief to coincide. The reverse direction uses positive introspection. -/
theorem collapse_iff {K B : Relation W} (hk : Frame.S5 K) (hb : Frame.Serial B) :
    KnowledgeImpliesBelief K B ∧ BelievesKnowledge K B ↔ K = B := by
  rw [knowledge_belief_iff, believes_knowledge_iff]
  constructor
  · rintro ⟨incl, step⟩
    funext w v
    apply propext
    constructor
    · intro hv
      obtain ⟨u, hu⟩ := hb w
      exact step w u v hu (hk.trans u w v (hk.symm w u (incl w u hu)) hv)
    · exact incl w v
  · rintro rfl
    exact ⟨fun _ _ h => h, hk.trans⟩

/-- Factivity is exactly the missing condition for KD45 to give S5. -/
theorem s5_iff_factive_kd45 :
    Equivalent (Frame.S5 (W := W)) (fun r => KD45 r ∧ Frame.T r) := by
  intro r
  constructor
  · intro h
    have t5 := (Frame.s5_iff r).mp h
    exact ⟨⟨fun w => ⟨w, h.refl w⟩, h.trans, (Frame.five_iff r).mp t5.2⟩, t5.1⟩
  · exact fun h => (Frame.s5_iff r).mpr ⟨h.2, (Frame.five_iff r).mpr h.1.euclidean⟩

/-- Everyone takes the true-labeled world as the only doxastic alternative. -/
def biased : Relation Bool := fun _ v => v = true

/-- Both introspections and seriality can hold in the presence of false belief. -/
theorem biased_kd45 : KD45 biased ∧ ¬ Frame.T biased := by
  refine ⟨⟨fun _ => ⟨true, rfl⟩, fun _ _ _ _ h => h, fun _ _ _ _ h => h⟩, ?_⟩
  intro h
  have bad : false = true := (Frame.t_iff _).mp h false
  cases bad

/-- Knowing one's beliefs is compatible with false beliefs, even under S5 knowledge. -/
theorem knows_beliefs_without_converse :
    ∃ K B : Relation Bool, Frame.S5 K ∧ KD45 B ∧ ¬ Frame.T B ∧ KnowledgeImpliesBelief K B ∧
      KnowsBeliefs K B ∧ ¬ BelievesKnowledge K B := by
  let k : Relation Bool := fun _ _ => True
  refine ⟨k, biased, ⟨⟨fun _ => trivial, fun _ _ _ _ _ => trivial⟩,
    fun _ _ _ => trivial⟩, biased_kd45.1, biased_kd45.2,
    (knowledge_belief_iff _ _).mpr (fun _ _ _ => trivial),
    (knows_beliefs_iff _ _).mpr (fun _ _ _ _ h => h), ?_⟩
  intro h
  have bad : false = true := (believes_knowledge_iff _ _).mp h false true false rfl trivial
  cases bad

/-- S4 and KD45 realize all four combinations on two-world frames. -/
theorem s4_kd45_independent :
    Independent (Frame.S4 (W := Bool)) KD45 := by
  obtain ⟨r, hr, hn⟩ := Frame.s4_not_s5
  have t : Frame.T r := (Frame.t_iff r).mpr hr.refl
  have nt := biased_kd45.2
  refine ⟨⟨⟨r, hr, fun h => hn ((s5_iff_factive_kd45 r).mpr ⟨h, t⟩)⟩,
    ⟨biased, biased_kd45.1, fun h => nt ((Frame.t_iff _).mpr h.refl)⟩⟩, ?_, ?_⟩
  · exact ⟨fun _ _ => True, ⟨fun _ => trivial, fun _ _ _ _ _ => trivial⟩,
      ⟨fun w => ⟨w, trivial⟩, fun _ _ _ _ _ => trivial, fun _ _ _ _ _ => trivial⟩⟩
  · refine ⟨fun _ _ => False, fun h => h.refl false, ?_⟩
    intro h
    obtain ⟨_, hf⟩ := h.serial false
    exact hf

end PhilLib.Epistemology
