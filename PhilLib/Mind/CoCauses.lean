import PhilLib.Mind.Exclusion

/-!
# Exclusion with explicit exceptions

A dispute about overdetermination can concern *which pairs* count as
independent lines of causation. Keep permission separate from sufficiency.
-/

namespace PhilLib.Exclusion
open Comparison
variable {K : Type}

/-- A permitted pair is allowed to be sufficient together for this effect.
Only pairs of different causes affect the criterion. -/
def Defeasible (permit : K → K → Prop) (e : Episode K) :=
  ∀ x y, e.sufficient x → e.sufficient y → x ≠ y → permit x y

/-- With no exceptions this is the original ban. -/
theorem absolute_iff :
    Equivalent (Exclusive (K := K)) (Defeasible (fun _ _ => False)) :=
  fun _ => ⟨fun h x y a b n => n (h x y a b),
    fun h x y a b => Classical.byContradiction (h x y a b)⟩

/-- Whenever closure and a distinct sufficient mental cause hold, a
defeasible exclusion rule requires a permitted mixed pair. -/
theorem mixed_required (permit : K → K → Prop) :
    Implies (fun e => Closed e ∧ Distinct e ∧ Defeasible permit e)
      (fun e => ∃ x y, e.sufficient x ∧ e.mental x ∧ ¬ e.physical x ∧
        e.sufficient y ∧ e.physical y ∧ permit x y ∧ permit y x) := by
  rintro e ⟨⟨y,a,b⟩,⟨x,c,d,f⟩,h⟩
  have n : x ≠ y := fun p => f (p.symm ▸ b)
  exact ⟨x,y,c,d,f,a,b,h x y c a n,h y x a c n.symm⟩

/-- In the absence of further constraints on the episode, compatibility
holds exactly when some distinct pair is permitted in both directions. -/
theorem exception_iff :
    Equivalent (fun permit : K → K → Prop =>
      Compatible (fun e => Closed e ∧ Distinct e) (Defeasible permit))
      (fun permit => ∃ x y, x ≠ y ∧ permit x y ∧ permit y x) := by
  intro permit
  constructor
  · rintro ⟨e,⟨a,b⟩,h⟩
    obtain ⟨x,y,_,_,f,_,g,c,d⟩ := mixed_required permit e ⟨a,b,h⟩
    exact ⟨x,y,fun p => f (p.symm ▸ g),c,d⟩
  · rintro ⟨x,y,n,a,b⟩
    refine ⟨⟨fun k => k = x ∨ k = y, fun k => k = x, fun k => k = y⟩,
      ⟨⟨y,.inr rfl,rfl⟩,x,.inl rfl,rfl,n⟩,?_⟩
    rintro i j (rfl | rfl) (rfl | rfl) h
    · exact (h rfl).elim
    · exact a
    · exact b
    · exact (h rfl).elim

/-- A specified permissive exception strictly weakens absolute exclusion. -/
theorem permission_strict {permit : K → K → Prop} {x y : K}
    (n : x ≠ y) (a : permit x y) (b : permit y x) :
    Strict Exclusive (Defeasible permit) := by
  obtain ⟨e,⟨c,d⟩,k⟩ := (exception_iff permit).mpr ⟨x,y,n,a,b⟩
  refine ⟨fun _ h i j g f m => (m (h i j g f)).elim,⟨e,k,?_⟩,
    ⟨fun i => i = x,fun _ => False,fun _ => True⟩,fun _ _ u v => u.trans v.symm⟩
  obtain ⟨z,q,_,r⟩ := d
  exact fun h => r (sufficient_physical e ⟨c,h⟩ z q)

end PhilLib.Exclusion
