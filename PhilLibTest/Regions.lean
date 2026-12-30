import PhilLib.Foundations

namespace PhilLibTest.Regions
open PhilLib.Comparison

-- Forgetting an irrelevant coordinate misses models but retains every verdict pair.
example {M : Type} (P Q : M → Prop) (m : M) :
    let f := fun x : M => (x,false)
    (¬ ∀ y, ∃ x, f x = y) ∧
    ∀ k, denotesClaim (M := M × Bool) (P ∘ Prod.fst) (Q ∘ Prod.fst) k ↔ denotesClaim P Q k := by
  intro f
  have h := (region_coverage (P ∘ Prod.fst) (Q ∘ Prod.fst) f).2
    (fun r x hx => ⟨x.1,by cases r <;> exact hx⟩)
  refine ⟨?_,matrix_transfer h⟩
  intro onto
  obtain ⟨_,e⟩ := onto (m,true)
  exact Bool.false_ne_true (congrArg Prod.snd e)

-- A free region can be forced in either direction even with genuine strictness.
example (p : Prop) : ∃ (D : Type) (P Q : D → Prop),
    Strict P Q ∧ (occupies P Q .neither ↔ p) := by
  obtain ⟨D,P,Q,k,h⟩ := matrix_sharp .Strict (fun _ => p)
  exact ⟨D,P,Q,k,h .neither rfl⟩

-- Agreement on all eight relation labels is weaker than agreement on occupancy.
example : let P := fun _ : Unit => True
    let R := fun x : Bool => x = true
    (∀ k, denotesClaim P P k ↔ denotesClaim R R k) ∧
      ¬ occupies P P .neither ∧ occupies R R .neither := by
  intro P R
  refine ⟨?_,fun ⟨_,n,_⟩ => n trivial, false,Bool.false_ne_true,Bool.false_ne_true⟩
  intro k
  have same {D : Type} (S : D → Prop) (a : D) (sa : S a) :
      denotesClaim S S k ↔ k = .Equivalent ∨ k = .Implies ∨ k = .Compatible := by
    have no : ¬ Separates S S := fun ⟨_,b,n⟩ => n b
    have both : Compatible S S := ⟨a,sa,sa⟩
    cases k <;> simp [denotesClaim]
    · exact fun h => no h.converseFails
    · exact fun _ => Iff.rfl
    · exact fun h => h.incompatible both
    · exact fun h => no h.leftOnly
    · exact fun _ h => h
    · exact no
    · exact both
    · exact fun h => no h.leftOnly
  exact (same P () trivial).trans (same R true rfl).symm

-- Equivalence can hold on an empty carrier while neither position has a witness.
example (P Q : Empty → Prop) : Equivalent P Q ∧ ¬ Compatible P Q ∧ ¬ Conflict P Q :=
  ⟨fun e => e.elim,fun ⟨e,_⟩ => e.elim,fun h => h.left.elim fun e _ => e.elim⟩

end PhilLibTest.Regions
