import PhilLib.Logic.Tense
import PhilLib.Epistemology.KnowledgeBelief
import PhilLib.Religion.Ontological

namespace PhilLibTest.ModalReuse
open PhilLib

-- Comparing two accessibility rows permits a change of evaluation point.
-- Box transfer and reverse Diamond transfer test the same inclusion.
example {W : Type} (R S : Relation W) (w v : W) :
    (∀ p, Box R p w → Box S p v) ↔ (∀ p, Diamond S p v → Diamond R p w) :=
  (box_transfer_iff R S w v).trans (diamond_transfer_iff S R v w).symm

-- A local implication suffices if the selected witness is still available
-- among the alternatives at the new evaluation point.
example {W : Type} {R S : Relation W} {w v : W} {p q : Intension W}
    (inc : ∀ u, R w u → S v u) (a : Diamond R p w)
    (h : Box S (fun u => p u → q u) v) : Diamond S q v :=
  diamond_mp h ((diamond_transfer_iff R S w v).mpr inc p a)

-- A relation with no accessible alternatives validates every box at that
-- point. It cannot supply the witness required by diamond_mp.
example : let r : Relation Unit := fun _ _ => False
    Box r (fun _ => True → False) () ∧ ¬ Diamond r (fun _ => True) () := by
  intro r
  exact ⟨fun _ h => h.elim, fun ⟨_, h, _⟩ => h⟩

-- Even live alternatives cannot combine if the two premises use different
-- relations. The conditional holds only at the false-labeled successor.
example : let r : Relation Bool := fun _ x => x = false
    let s : Relation Bool := fun _ x => x = true
    Box r (fun x => x = true → False) false ∧
      Diamond s (fun x => x = true) false ∧ ¬ Diamond s (fun _ => False) false := by
  intro r s
  exact ⟨fun _ h e => Bool.false_ne_true (h.symm.trans e), ⟨true,rfl,rfl⟩, fun ⟨_,_,h⟩ => h⟩

-- A restricted stock of propositions can hide a failed frame inclusion.
-- Both observations here have successors, but only constant tests are available.
example : let r : Relation Bool := fun _ x => x = false
    let s : Relation Bool := fun _ x => x = true
    (∀ p : Intension Bool, (∀ x y, p x ↔ p y) → Box r p false → Box s p false) ∧
      ¬ (∀ p, Box r p false → Box s p false) := by
  intro r s
  refine ⟨fun _ k a y _ => (k false y).mp (a false rfl), ?_⟩
  intro all
  have missing : true = false := (box_transfer_iff r s false false).mp all true rfl
  exact Bool.false_ne_true missing.symm

-- An S5 knowledge relation and a KD45 belief relation can distinguish
-- the two orders of accessibility, even if knowledge implies belief.
example : ∃ K B : Relation Bool, Frame.S5 K ∧ Epistemology.KD45 B ∧
    Epistemology.KnowledgeImpliesBelief K B ∧
    (∀ w v u, K w v → B v u → B w u) ∧ ¬ (∀ w v u, B w v → K v u → B w u) := by
  obtain ⟨K,B,k,b,_,incl,yes,no⟩ := Epistemology.knows_beliefs_without_converse
  exact ⟨K,B,k,b,incl,(box_chain_iff B K B).mp yes,fun h => no ((box_chain_iff B B K).mpr h)⟩

-- One return schema cannot make independently given future and past
-- relations exact converses. The proposed past has an extra edge.
example : let future : Relation Bool := Eq
    let past : Relation Bool := fun _ _ => True
    (∀ p, Entails p (Box future (Diamond past p))) ∧ past ≠ Tense.reverse future := by
  intro future past
  refine ⟨(box_diamond_return_iff future past).mpr (fun _ _ _ => trivial), ?_⟩
  intro e
  have h : Tense.reverse future true false := e ▸ (show past true false from trivial)
  exact Bool.false_ne_true h

-- The ontological schema and the tense return schema coincide when a
-- single relation is used twice. This says nothing about the intended content.
example {W : Type} (R : Relation W) :
    Ontological.ToActual R ↔ ∀ p, Entails p (Box R (Diamond R p)) :=
  (Ontological.actual_iff_symmetric R).trans (box_diamond_return_iff R R).symm

end PhilLibTest.ModalReuse
