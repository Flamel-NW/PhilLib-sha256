import PhilLib.Language.Designation

/-! Boundary checks on the atlas and on self-representation. -/

namespace PhilLibTest.DesignationLimits

open PhilLib Comparison Worlds Counterpart Language.Designation

-- With a single world, self-representation fills the only possible gap.
-- probe: des_collapse
example {D : Type} (a : Atlas Unit D) (x : D) {C : Relation D} (self : C x x) :
    GuardedCode a x () C ↔ RequiredCode a x () C := by
  rw [guarded_iff a x () C, required_iff a x () C]
  obtain ⟨⟨⟩,m⟩ := a.covered x
  constructor
  · rintro h ⟨⟩
    exact ⟨x,⟨m,self⟩,fun y p => h () y x p.1 m p.2 self⟩
  · intro h v y z p q c d
    obtain ⟨_,_,u⟩ := h v
    exact (u y ⟨p,c⟩).trans (u z ⟨q,d⟩).symm

-- Overlap allows two distinct worlds with the same subject and both
-- representation policies. The stock is covered and both worlds have occupants.
-- probe: des_overlap
example :
    ∃ a : Atlas Bool Bool, ¬ Bound a ∧ StableCode a false false Eq ∧
      RequiredCode a false false Eq := by
  let a : Atlas Bool Bool := {
    member := fun v y => y = false ∨ v = true
    tie := Eq
    inhabited := fun _ => ⟨false,.inl rfl⟩
    covered := fun _ => ⟨true,.inr rfl⟩
    ext := by
      intro v u h
      have e := h true
      cases v <;> cases u <;> simp_all }
  refine ⟨a,fun bound => Bool.false_ne_true (bound false true false (.inl rfl) (.inl rfl)),?_⟩
  exact (joint_iff a false false (Eq.refl false)).mpr ⟨fun _ => .inl rfl,fun _ e => e.symm⟩

-- Without the subject as its own counterpart, a stable term can track
-- a distinct representative in the only world where it designates.
-- probe: des_self
example :
    let C : Relation Bool := fun _ y => y = true
    StableCode (singles Eq) false false C ∧ ¬ C false false ∧ C false true := by
  intro C
  let b (v : Bool) := if v then some true else none
  refine ⟨⟨b,?_,(graph_iff _ _ _ _ _).mpr ?_⟩,Bool.false_ne_true,rfl⟩
  · intro v u _ y z p q
    cases v <;> cases u <;> simp_all [b]
  · intro v y
    cases v <;> cases y <;> simp [b,C,singles]

end PhilLibTest.DesignationLimits
