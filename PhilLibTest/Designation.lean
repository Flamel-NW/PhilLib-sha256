import PhilLib.Language.Designation

/-! Which tests distinguish the graph of a partial term from a relation? -/

namespace PhilLibTest.Designation

open PhilLib Comparison Worlds Counterpart Language.PartialDesignation Language.Designation

-- Two alternatives in one world defeat every single term, even with home uniqueness.
-- probe: des_twins
example : Lawful twins matchTwin ∧ ¬ GuardedCode twins none false matchTwin := by
  refine ⟨lawful_twins.2,fun h => ?_⟩
  have k := (Language.Designation.guarded_iff twins none false matchTwin).mp h true
  exact Bool.false_ne_true (Option.some.inj (k (some false) (some true) rfl rfl
    (.inr Bool.false_ne_true) (.inr Bool.false_ne_true)))

-- Restrict the tests to facts about worlds. One selected twin now suffices
-- even for predication requiring a bearer at every world.
-- probe: des_tests
example :
    ∃ b : Bool → Option (Option Bool), ∀ p : Intension Bool,
      Required (fun _ _ => True) b false (fun w _ => p w) ↔
        Must twins matchTwin none (fun w _ => p w) := by
  let pick (v : Bool) := if v then some true else none
  have good (v : Bool) : twins.member v (pick v) ∧ matchTwin none (pick v) := by
    cases v
    · exact ⟨rfl,.inl rfl⟩
    · exact ⟨rfl,.inr Bool.false_ne_true⟩
  refine ⟨some ∘ pick,fun p => ⟨?_,?_⟩⟩
  · intro h v _ _ _
    obtain ⟨_,_,t⟩ := h v trivial
    exact t
  · exact fun h v _ => ⟨pick v,rfl,h v _ (good v).1 (good v).2⟩

-- A term with only a home bearer represents identity by guarded predication.
-- Requiring a bearer makes even the tautological property fail.
-- probe: des_gap
example : GuardedCode (singles Eq) false false Eq ∧
    ¬ RequiredCode (singles Eq) false false Eq ∧
    Must (singles Eq) Eq false (fun _ _ => True) := by
  refine ⟨⟨fun v => if v then none else some false,?_⟩,?_,fun _ _ _ _ => trivial⟩
  · apply (graph_iff _ _ _ _ _).mpr
    intro v y
    cases v <;> cases y <;> simp [singles]
  · intro h
    obtain ⟨_,⟨m,e⟩,_⟩ := (Language.Designation.required_iff _ _ _ _).mp h true
    exact Bool.false_ne_true (e.trans (Eq.symm m))

-- Universal access lets the varying bearer match each singleton world.
-- Home access alone loses the test of another world.
-- probe: des_access
example :
    let b := fun v : Bool => some v
    let check := Must (singles Eq) (fun _ _ => True) false
    Equivalent (Guarded (fun _ _ => True) b false) check ∧
    ¬ Equivalent (Guarded Eq b false) check := by
  intro b check
  refine ⟨(graph_iff _ _ _ _ _).mpr (fun v y => ?_),?_⟩
  · simp [b,singles]
  · intro h
    exact Bool.false_ne_true ((h (fun v _ => v = false)).mp
      (fun _ e _ _ => e.symm) true true rfl trivial).symm

-- A total representation tracks its nonconstant bearer. It accepts the
-- diagonal property and rejects its complement on inhabited worlds.
-- probe: des_nonempty
example :
    let C : Relation Bool := fun _ _ => True
    Lawful (singles Eq) C ∧ RequiredCode (singles Eq) false false C ∧
    Must (singles Eq) C false Eq ∧ ¬ Must (singles Eq) C false Ne := by
  intro C
  refine ⟨⟨fun _ _ _ p q => Eq.trans p (Eq.symm q),fun _ => trivial,
    fun _ _ _ p q _ => Eq.trans (Eq.symm p) q⟩,?_,fun _ _ m _ => m,
    fun h => h false false rfl trivial rfl⟩
  exact (Language.Designation.required_iff _ _ _ _).mpr
    fun v => ⟨v,⟨rfl,trivial⟩,fun _ p => Eq.symm p.1⟩

end PhilLibTest.Designation
