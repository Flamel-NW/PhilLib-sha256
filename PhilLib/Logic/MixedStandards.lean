import PhilLib.Logic.Paraconsistency
import PhilLib.Language.FixedPointTruth

/-! # Mixed standards for consequence on a common Strong Kleene matrix -/

namespace PhilLib.MixedStandards

open Comparison ManyValued Language.FixedPointTruth

variable {A : Type}

/-- The strict standard demands positive support. -/
def strictTruth (v : Value) := v.pos

/-- The tolerant standard accepts absence of negative support, including a gap. -/
def tolerant (v : Value) := ¬ v.neg

/-- Keep the K3 valuations and vary the premise and conclusion standards separately. -/
def Mixed (before after : Value → Prop) (s : Sequent A) :=
  ∀ v : A → Value, (∀ a, NoGlut (v a)) →
    (∀ p, p ∈ s.premises → before (eval v p)) → after (eval v s.conclusion)

/-- The all-strict interpretation is the original K3 consequence relation. -/
theorem strict_iff :
    Equivalent (Mixed (A := A) strictTruth strictTruth) (Consequence .k3) :=
  fun _ => Iff.rfl

/-- Exchange a gap with a glut, leaving classical values unchanged. -/
def dual (v : Value) : Value := ⟨¬ v.neg,¬ v.pos⟩

/-- The dual operation is an involution. -/
theorem twice (v : Value) : dual (dual v) = v :=
  equal_value Classical.not_not Classical.not_not

/-- Negation, conjunction and disjunction commute with dualization. -/
theorem dual_eval (v : A → Value) (p : Formula A) :
    eval (dual ∘ v) p = dual (eval v p) := by
  induction p with
  | atom => rfl
  | neg _ ih => rw [eval,ih]; rfl
  | conj _ _ ih ik =>
    rw [eval,ih,ik]
    apply equal_value
    · exact not_or.symm
    · exact ⟨fun h k => h.elim (fun a => a k.1) (fun b => b k.2),
        fun n => (Classical.em _).symm.imp_right fun h k => n ⟨h,k⟩⟩
  | disj _ _ ih ik =>
    rw [eval,ih,ik]
    apply equal_value
    · exact ⟨fun h k => h.elim (fun a => a k.1) (fun b => b k.2),
        fun n => (Classical.em _).symm.imp_right fun h k => n ⟨h,k⟩⟩
    · exact not_or.symm

/-- Tolerant-to-tolerant preservation is LP after the change of encoding. -/
theorem tolerant_iff :
    Equivalent (Mixed (A := A) tolerant tolerant) (Consequence .lp) := by
  intro s
  constructor
  · intro h v hv ps
    have e (a) : NoGlut (dual (v a)) :=
      fun k => (show NoGap (v a) from hv a).elim k.2 k.1
    have t (p) : tolerant (eval (dual ∘ v) p) ↔ (eval v p).pos := by
      rw [dual_eval]
      exact Classical.not_not
    exact (t _).mp (h _ e (fun p hp => (t _).mpr (ps p hp)))
  · intro h v hv ps
    have e (a) : NoGap (dual (v a)) :=
      (Classical.em (v a).neg).symm.imp_right fun hn hp => hv a ⟨hp,hn⟩
    have t (p) : (eval (dual ∘ v) p).pos ↔ tolerant (eval v p) := by
      rw [dual_eval]
      exact Iff.rfl
    exact (t _).mp (h _ e (fun p hp => (t _).mpr (ps p hp)))

/-- Classical consequence agrees with strict-to-tolerant preservation.
Any countermodel using gaps extends to a classical countermodel. -/
theorem st_iff :
    Equivalent (Mixed (A := A) strictTruth tolerant) (Consequence .classical) := by
  intro s
  constructor
  · intro h v hv ps
    exact (noGap_eval (fun a => (hv a).2) s.conclusion).resolve_right
      (h v (fun a => (hv a).1) ps)
  · intro h v hv ps bad
    let u := fun a => Language.TruthConditions.crisp (v a).pos
    have k (a) : Allows .classical (u a) := ⟨fun b => b.2 b.1, Classical.em _⟩
    have e (a) : Refines (v a) (u a) := ⟨id,fun n p => hv a ⟨p,n⟩⟩
    have good := h u k (fun p hp => (monotone_eval e p).1 (ps p hp))
    exact noGlut_eval (fun a => (k a).1) s.conclusion
      ⟨good,(monotone_eval e s.conclusion).2 bad⟩

/-- With no truth constants, uniform gaps persist at every formula. -/
theorem all_gap (p : Formula A) :
    eval (fun _ => ⟨False,False⟩) p = ⟨False,False⟩ := by
  induction p <;> simp_all [eval,Value.negate]

/-- Reversing the two standards validates no sequent of this language. -/
theorem ts_empty :
    Equivalent (Mixed (A := A) tolerant strictTruth) (fun _ => False) := by
  intro s
  refine ⟨fun h => ?_,False.elim⟩
  have k := h (fun _ => ⟨False,False⟩) (fun _ c => c.1)
    (fun p _ => by rw [all_gap]; exact id)
  rw [all_gap] at k
  exact k

/-- The two uniform consequence relations taken together still miss
an inference validated by the strict-to-tolerant standard. -/
theorem union_strict :
    Strict (fun s : Sequent Bool => Mixed strictTruth strictTruth s ∨ Mixed tolerant tolerant s)
      (Mixed strictTruth tolerant) := by
  rw [strict_iff.eq,tolerant_iff.eq,st_iff.eq]
  exact union_strict_classical

/-- If the antecedent is designated, take the consequent's whole value.
Otherwise take the true-only value. -/
noncomputable def arrow (x y : Value) : Value := by
  classical
  exact if x.pos then y else ⟨True,False⟩

/-- The operation stays within each allowed set of values. -/
theorem closed (L : Logic) (x y : Value) (h : Allows L y) : Allows L (arrow x y) := by
  unfold arrow
  split
  · exact h
  · cases L
    · exact ⟨fun a => a.2,.inl trivial⟩
    · exact fun a => a.2
    · exact .inl trivial
    · trivial

/-- Validity of a conditional with this outermost operator internalizes
one-premise consequence, including in LP and FDE. -/
theorem deduction (L : Logic) (a : Formula A) :
    Equivalent (fun b => Consequence L ⟨[a],b⟩)
      (fun b => ∀ v, (∀ i, Allows L (v i)) → (arrow (eval v a) (eval v b)).pos) := by
  intro b
  constructor
  · intro h v hv
    unfold arrow
    split
    · rename_i e
      exact h v hv (fun p hp => (List.mem_singleton.mp hp).symm ▸ e)
    · trivial
  · intro h v hv ps
    have k := h v hv
    simpa [arrow,ps a (.head _)] using k

/-- Detachment for any binary operation on support values. -/
def SupportsMP (op : Value → Value → Value) (L : Logic) :=
  ∀ x y, Allows L x → Allows L y → x.pos → (op x y).pos → y.pos

/-- The positive-support conditional detaches in each value regime. -/
theorem detaches (L : Logic) : SupportsMP arrow L := by
  intro x y _ _ a b
  simpa [arrow,a] using b

/-- Unlike the material conditional, this operation permits detachment
even in a logic where contradictions do not entail every formula. -/
theorem nonexplosive : Compatible Paraconsistent (SupportsMP arrow) :=
  ⟨.lp,(paraconsistent_iff _).mpr (.inl rfl),detaches _⟩

/-- Material detachment is strictly more restrictive on these four
semantics than detachment of the positive-support conditional. -/
theorem detachable_strict : Strict Detaches (SupportsMP arrow) := by
  obtain ⟨L,k,h⟩ := nonexplosive
  exact ⟨fun _ _ => detaches _,⟨L,h,fun a => k ((detaches_iff _).mp a)⟩,
    detachment_conflict.right⟩

end PhilLib.MixedStandards
