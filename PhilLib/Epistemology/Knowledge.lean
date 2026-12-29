import PhilLib.Logic.Frames

/-!
# Knowledge operators and Fitch's paradox

Epistemic and modal accessibility may differ. The proof needs factivity and conjunction elimination.
It uses neither normality nor introspection. The final classical step is separate.
-/

namespace PhilLib.Epistemology

variable {W : Type}

/-- A knowledge operator may come from a Kripke relation or be specified independently. -/
abbrev Operator (W : Type) := Intension W → Intension W

structure FactiveConjunctive (K : Operator W) : Prop where
  factive : ∀ p, Entails (K p) p
  split : ∀ p q w, K (fun v => p v ∧ q v) w → K p w ∧ K q w

/-- Necessity on a reflexive frame is factive and supports conjunction elimination. -/
theorem of_reflexive {R : Relation W} (h : Frame.Reflexive R) :
    FactiveConjunctive (Box R) :=
  ⟨(Frame.t_iff R).mpr h, fun p q w => (box_and R p q w).mp⟩

/-- Transitivity ensures that knowing a proposition entails knowing that one knows it. -/
theorem positive_introspection {R : Relation W} (h : Frame.Transitive R) :
    ∀ p, Entails (Box R p) (Box R (Box R p)) :=
  (Frame.four_iff R).mpr h

/-- Euclideanness ensures that ignorance of a proposition entails knowing that one is ignorant of it. -/
theorem negative_introspection {R : Relation W} (h : Frame.Euclidean R)
    (p : Intension W) :
    Entails (fun w => ¬ Box R p w) (Box R (fun w => ¬ Box R p w)) :=
  fun w hn v hv hk => hn fun u hu => hk u (h w v u hv hu)

/-- Every truth can be known in a possible world, including truths involving the knowledge operator. -/
def Knowable (M : Relation W) (K : Operator W) : Prop :=
  ∀ p, Entails p (Diamond M (K p))

def Omniscient (K : Operator W) : Prop := ∀ p, Entails p (K p)

/-- The conjunction of p and ignorance of p cannot itself be known. -/
theorem moore_unknowable {K : Operator W} (h : FactiveConjunctive K)
    (p : Intension W) (w : W) : ¬ K (fun v => p v ∧ ¬ K p v) w := by
  intro hk
  obtain ⟨hp, hn⟩ := h.split p (fun v => ¬ K p v) w hk
  exact h.factive _ w hn hp

/-- Unknown truths can be ruled out without double negation elimination. -/
theorem fitch_constructive {M : Relation W} {K : Operator W}
    (h : FactiveConjunctive K) (possible : Knowable M K)
    (p : Intension W) (w : W) (hp : p w) : ¬ ¬ K p w := by
  intro hn
  obtain ⟨v, _, hk⟩ := possible (fun u => p u ∧ ¬ K p u) w ⟨hp, hn⟩
  exact moore_unknowable h p v hk

/-- With factivity and conjunction elimination, universal knowability classically entails omniscience. -/
theorem fitch {M : Relation W} {K : Operator W}
    (h : FactiveConjunctive K) (possible : Knowable M K) : Omniscient K :=
  fun p w hp => Classical.byContradiction (fitch_constructive h possible p w hp)

/-- Reflexive possibility lets omniscience imply knowability in the other direction. -/
theorem knowable_iff_omniscient {M : Relation W} {K : Operator W}
    (h : FactiveConjunctive K) (hm : Frame.Reflexive M) :
    Knowable M K ↔ Omniscient K :=
  ⟨fitch h, fun all p w hp => ⟨w, hm w, all p w hp⟩⟩

/-- Under full predicate semantics, universal knowability forces epistemic accessibility to be identity. -/
theorem knowable_iff_identity {M R : Relation W}
    (hm : Frame.Reflexive M) (hr : Frame.Reflexive R) :
    Knowable M (Box R) ↔ ∀ w v, R w v ↔ v = w := by
  rw [knowable_iff_omniscient (of_reflexive hr) hm, Omniscient, Frame.collapse_iff]
  exact ⟨fun h w v => ⟨h w v, fun e => e.symm ▸ hr w⟩,
    fun h w v => (h w v).mp⟩

end PhilLib.Epistemology
