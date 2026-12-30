import PhilLib.Ethics.Consequences

/-!
# Cost of teaching a code

Evaluate a code by its benefit less the cost of inculcating it. Costs
are nonnegative. Moving both charges across the comparison preserves
negative net values without truncated subtraction.
-/
namespace PhilLib.Consequences
open Comparison
variable {A : Type}

/-- Weak optimality after charging the whole code. -/
def Net (available : Code A → Prop) (u v : A → Nat) (cost : Code A → Nat) (r : Code A) :=
  available r ∧ ∀ s, available s → score u v s + cost r ≤ score u v r + cost s

/-- A constant burden on available codes leaves their ordering unchanged. -/
theorem constant_cost (ok : Code A → Prop) (u v : A → Nat) (cost : Code A → Nat)
    (flat : ∀ r s, ok r → ok s → cost r = cost s) :
    Equivalent (Net ok u v cost) (Optimal ok u v) := by
  intro r
  constructor
  · rintro ⟨a,b⟩
    refine ⟨a,fun s c => ?_⟩
    have t := b s c
    rw [flat _ _ a c] at t
    exact Nat.le_of_add_le_add_right t
  · rintro ⟨a,b⟩
    exact ⟨a,fun s c => Nat.add_le_add (b s c) (Nat.le_of_eq (flat _ _ a c))⟩

/-- Best action in a single context after its own implementation charge. -/
def LocalNet (u cost : A → Nat) (a : A) :=
  ∀ b, u b + cost a ≤ u a + cost b

/-- The local decision procedure survives additive teaching costs when
both components can be replaced independently. -/
theorem net_separable (u v c d : A → Nat) (ok : Code A → Prop)
    (replace : ∀ r, ok r → ∀ a, ok (a, r.2) ∧ ok (r.1, a)) :
    Equivalent (Net ok u v (fun s => c s.1 + d s.2))
      (fun r => ok r ∧ LocalNet u c r.1 ∧ LocalNet v d r.2) := by
  intro r
  simp only [Net,LocalNet,score]
  constructor
  · rintro ⟨a,b⟩
    refine ⟨a,fun s => ?_,fun s => ?_⟩
    · have := b _ (replace r a s).1
      simp only at this
      omega
    · have := b _ (replace r a s).2
      simp only at this
      omega
  · rintro ⟨a,b,e⟩
    refine ⟨a,fun s _ => ?_⟩
    have := b s.1
    have := e s.2
    omega

/-- A surcharge for distinguishing contexts. Every pair remains feasible. -/
def teach (fee : Nat) (r : Code Bool) := if r.1 = r.2 then 0 else fee

/-- Acting differently earns two units in one context and three in the other. -/
def Curriculum (fee : Nat) := Net (fun _ => True)
  (fun a : Bool => if a then 2 else 0) (fun a => if a then 0 else 3) (teach fee)

/-- The context-sensitive option wins below two. At two it ties the better
uniform code. Above two only the better uniform code survives. -/
theorem cost_frontier (fee : Nat) :
    Equivalent (Curriculum fee) (fun r =>
      (r = (true,false) ∧ fee ≤ 2) ∨ (r = (false,false) ∧ 2 ≤ fee)) := by
  rintro ⟨x,y⟩
  simp only [Curriculum,Net,score,teach,true_and]
  constructor
  · intro h
    have a := h (true,false)
    have b := h (false,false)
    cases x <;> cases y <;> simp_all <;> omega
  · intro h
    rintro ⟨i,j⟩
    rcases h with ⟨e,l⟩|⟨e,l⟩ <;> cases e <;> cases i <;> cases j <;> simp <;> omega

/-- At the threshold a uniform code becomes permissible without displacing
the earlier optimum. -/
theorem teaching_tie : Strict (Curriculum 0) (Curriculum 2) := by
  rw [(cost_frontier 0).eq,(cost_frontier 2).eq]
  simp
  exact ⟨fun _ h => .inl h,⟨(false,false),.inr rfl,by decide⟩,_,rfl⟩

/-- A high charge makes the original and revised recommendations incompatible
even though the same four codes are available under both policies. -/
theorem teaching_conflict : Conflict (Curriculum 0) (Curriculum 3) := by
  rw [(cost_frontier 0).eq,(cost_frontier 3).eq]
  simp
  exact ⟨⟨_,rfl⟩,⟨_,rfl⟩,fun ⟨_,h,k⟩ => by cases h; cases k⟩

/-- The free curriculum conflicts with the priced one exactly above a charge of two. -/
theorem teaching_conflict_iff (fee : Nat) : Conflict (Curriculum 0) (Curriculum fee) ↔ 2 < fee := by
  constructor
  · intro h
    exact Nat.lt_of_not_ge fun le => h.incompatible ⟨(true,false),
      (cost_frontier ..).mpr (.inl ⟨rfl,by decide⟩),(cost_frontier ..).mpr (.inl ⟨rfl,le⟩)⟩
  · intro gt
    refine ⟨teaching_conflict.left,⟨(false,false),(cost_frontier ..).mpr
      (.inr ⟨rfl,Nat.le_of_lt gt⟩)⟩,?_⟩
    rintro ⟨r,a,b⟩
    rcases (cost_frontier 0 r).mp a with ⟨rfl,_⟩ | ⟨_,n⟩
    · rcases (cost_frontier fee _).mp b with h|h
      · exact Nat.not_le_of_lt gt h.2
      · cases h.1
    · contradiction

end PhilLib.Consequences
