import PhilLib.Science.Ravens

/-!
# Direct and transferred support for laws

Nicod distinguishes direct effects of an instance from effects mediated by
premises relating laws. Here a stipulated transfer policy relates equivalent
presentations. The policy is an extra choice, not a general probability law.
-/

namespace PhilLib.Nicod

open Ravens Comparison
variable {A : Type}

/-- A directly positive instance supplies both attributes in this presentation. -/
def Direct : Rule A := fun h x => h.antecedent x ∧ h.consequent x

/-- Close an arbitrary support rule under pointwise equivalent presentations. -/
def Transfer (r : Rule A) : Rule A :=
  fun h x => ∃ k, Equivalent h.holds k.holds ∧ r k x

/-- Every judgment licensed by the first rule is licensed by the second. -/
def Extends (r s : Rule A) := ∀ h, Implies (r h) (s h)

/-- Direct judgments survive transfer. -/
theorem extensive (r : Rule A) (h : Law A) :
    Implies (r h) (Transfer r h) :=
  fun _ e => ⟨h,fun _ => Iff.rfl,e⟩

/-- The transferred judgments respect every pointwise equivalent presentation. -/
theorem invariant (r : Rule A) : Invariant (Transfer r) := by
  intro h k e x
  exact ⟨fun ⟨j,g,f⟩ => ⟨j,e.symm.trans g,f⟩,fun ⟨j,g,f⟩ => ⟨j,e.trans g,f⟩⟩

/-- This operation computes the least invariant extension of a direct rule. -/
theorem least (r : Rule A) :
    Implies (fun s => Invariant s ∧ Extends r s) (Extends (Transfer r)) := by
  rintro s ⟨i,e⟩ h x ⟨k,g,f⟩
  exact (i h k g x).mpr (e k x f)

/-- Invariance says exactly that transfer introduces no new support. -/
theorem fixed_iff :
    Equivalent (Invariant (A := A)) (fun r => Extends (Transfer r) r) := by
  intro r
  constructor
  · exact fun h => least r r ⟨h,fun _ _ => id⟩
  · intro h p q e x
    exact ⟨fun f => h q x ⟨p,e.symm,f⟩,fun f => h p x ⟨q,e,f⟩⟩

/-- Closing the positive-instance rule under all equivalent presentations
yields support at every object satisfying the material conditional. -/
theorem transfer_iff (h : Law A) :
    Equivalent (Transfer Direct h) h.holds := by
  intro x
  constructor
  · rintro ⟨k,g,_,b⟩
    exact (g x).mpr (fun _ => b)
  · exact support_of_satisfaction (r := Transfer Direct)
      (fun k y a b => extensive _ k y ⟨a,b⟩) (invariant _) h x

/-- For a law with a noninstance the distinction is strict whenever a
direct positive instance also exists. -/
theorem strict (h : Law A) (x y : A) (pos : Direct h x) (n : ¬ h.antecedent y) :
    Strict (Direct h) (Transfer Direct h) :=
  ⟨extensive _ _,⟨y,(transfer_iff _ y).mpr (fun a => False.elim (n a)),
    fun d => n d.1⟩,x,pos⟩

/-- A shoe cannot directly instantiate the raven law. Transferred
support nevertheless includes the white shoe. -/
theorem shoe_strict : Strict (Direct ravensBlack) (Transfer Direct ravensBlack) :=
  strict _ .blackRaven .whiteShoe ⟨.inl rfl,.inl rfl⟩ (by simp [ravensBlack])

/-- The positive-instance condition and lack of direct support from
noninstances coexist with invariance of the total support relation. -/
theorem two_rules :
    Compatible (fun p : Rule Observation × Rule Observation =>
      Positive p.1 ∧ Irrelevant ravensBlack p.1)
      (fun p => Extends p.1 p.2 ∧ Invariant p.2) :=
  ⟨(Direct,Transfer Direct),⟨fun _ _ a b => ⟨a,b⟩,fun _ n d => n d.1⟩,
    fun _ => extensive _ _,invariant _⟩

/-- Requiring every transferred judgment to count as direct restores the
incompatibility while preserving satisfiability of the commitments separately. -/
theorem feedback_conflict :
    Conflict (fun p : Rule Observation × Rule Observation =>
      Positive p.1 ∧ Irrelevant ravensBlack p.1 ∧ Extends p.1 p.2)
      (fun p => Invariant p.2 ∧ Extends p.2 p.1) := by
  refine ⟨⟨(Direct,Transfer Direct),fun _ _ a b => ⟨a,b⟩,
    fun _ n d => n d.1,fun _ => extensive _ _⟩,
    ⟨(Transfer Direct,Transfer Direct),invariant _,fun _ _ => id⟩,?_⟩
  rintro ⟨⟨r,s⟩,⟨pos,n,e⟩,i,f⟩
  exact white_shoe_conflict.incompatible
    ⟨s,⟨fun h x a b => e h x (pos h x a b),i⟩,fun x a g => n x a (f _ _ g)⟩

open Confirmation

/-- For the white shoe, invariance under contraposition suffices for conflict exactly on nonraising tables. Each qualitative clause alone permits agreement. -/
theorem white_shoe_conflict_iff (t : Table) :
    (Conflict (fun r => Positive r ∧ ContrapositiveInvariant r) (Agrees t) ↔ ¬ Raises t) ∧
    (¬ Raises t → Compatible Positive (Agrees t) ∧ Compatible ContrapositiveInvariant (Agrees t)) := by
  constructor
  · constructor
    · intro c raises
      obtain ⟨r,⟨p,h⟩,agree⟩ := (compatibility_iff_raises t).mpr raises
      exact c.incompatible ⟨r,⟨p,invariant_implies_contrapositive _ h⟩,agree⟩
    · intro no
      refine ⟨⟨matching,matching_properties.1,matching_properties.2.1⟩,
        (nonraising_conflict t no).right,?_⟩
      rintro ⟨r,⟨p,i⟩,a⟩
      exact no (a.mp (support_of_neither p i _ _ (by simp [ravensBlack]) (by simp [ravensBlack])))
  · intro no
    exact ⟨⟨Nicod.Direct, fun _ _ a b => ⟨a,b⟩,
      fun a => False.elim (by simpa [ravensBlack] using a.1),fun a => False.elim (no a)⟩,
      ⟨fun _ _ => False,fun _ _ => Iff.rfl,fun h => h.elim,no⟩⟩

end PhilLib.Nicod
