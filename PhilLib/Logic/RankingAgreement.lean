import PhilLib.Logic.Background
import PhilLib.Logic.Interactions

/-!
# How much agreement between rankings is needed?

The rankings for similarity and for plausibility can differ. The two
principles compared here only test the presence or absence of ties.
-/

namespace PhilLib.Interactions
open Comparison Counterfactual BeliefRevision

variable {W : Type}

/-- First a ranking for similarity, then a ranking for plausibility. -/
abbrev Rankings (W : Type) := (W → W → Nat) × (W → W → Nat)

/-- The two orders induce the same equivalence classes of tied worlds. -/
def SameTies (r : Rankings W) :=
  ∀ w x y, r.1 w x = r.1 w y ↔ r.2 w x = r.2 w y

/-- The counterfactual agrees with strict implication in every case. -/
def FlatReading (r : Rankings W) := Equivalent Universal (Ranked r.1)

/-- Decisiveness tests the plausibility ranking at one chosen world. -/
def DecidesAt (w : W) (r : Rankings W) := Decisive (revise r.2 w)

/-- The equivalence with monotonicity needs agreement about ties alone. -/
theorem ties_flat :
    Equivalent (restrict (SameTies (W := W)) FlatReading)
      (fun r => ∀ w, MonotoneInputs (revise r.val.2 w)) := by
  intro r
  refine (universal_iff_flat r.val.1).trans ?_
  constructor
  · exact fun h w => (monotone_iff_flat w _).mpr fun x y => (r.property w x y).mp (h w x y)
  · exact fun h w x y => (r.property w x y).mpr ((monotone_iff_flat w _).mp (h w) x y)

/-- Matching ties also suffice to transfer conditional excluded middle. -/
theorem ties_decisive (w : W) :
    Equivalent (restrict SameTies (DecidesAt w))
      (fun r => ∀ p, CEM (closest r.val.1) w p) := by
  intro r
  refine Iff.trans ?_ (revision_cem w r.val.1)
  refine (decisive_iff_no_ties w r.val.2).trans (Iff.trans ?_ (decisive_iff_no_ties w _).symm)
  exact ⟨fun h x y e => h x y ((r.property w x y).mp e),
    fun h x y e => h x y ((r.property w x y).mpr e)⟩

/-- For matching ties, joint satisfaction forces a one-world carrier.
The separate witnesses for a conflict require an injective row of natural ranks. -/
theorem conflict_iff (w : W) :
    Conflict (restrict SameTies FlatReading) (restrict SameTies (DecidesAt w)) ↔
      (∃ x y : W, x ≠ y) ∧ ∃ e : W → Nat, ∀ x y, e x = e y → x = y := by
  let z : W → W → Nat := fun _ _ => 0
  have both : SameTies (z,z) := fun _ _ _ => Iff.rfl
  have flat : FlatReading (z,z) := (universal_iff_flat z).mpr (fun _ _ _ => rfl)
  constructor
  · intro c
    obtain ⟨r,h⟩ := c.right
    refine ⟨Classical.byContradiction fun n => c.incompatible ⟨⟨_,both⟩,flat,?_⟩,
      ⟨r.val.2 w,(decisive_iff_no_ties w _).mp h⟩⟩
    exact (decisive_iff_no_ties w z).mpr fun x y _ =>
      Classical.byContradiction fun d => n ⟨x,y,d⟩
  · rintro ⟨⟨x,y,ne⟩,e,inj⟩
    let b : W → W → Nat := fun _ => e
    have same : SameTies (b,b) := fun _ _ _ => Iff.rfl
    refine ⟨⟨⟨_,both⟩,flat⟩,⟨⟨_,same⟩,(decisive_iff_no_ties w b).mpr inj⟩,?_⟩
    rintro ⟨r,f,d⟩
    exact ne ((decisive_iff_no_ties w r.val.2).mp d x y
      ((r.property w x y).mp ((universal_iff_flat r.val.1).mp f w x y)))

/-- On the same carrier as the independence test below, matching ties
make flat similarity and decisive revision conflict. -/
theorem ties_conflict (w : W) (ne : ∃ x y : W, x ≠ y)
    (row : ∃ e : W → Nat, ∀ x y, e x = e y → x = y) :
    Conflict (restrict SameTies FlatReading) (restrict SameTies (DecidesAt w)) :=
  (conflict_iff w).mpr ⟨ne,row⟩

/-- Independent similarity and plausibility rankings realize all four
combinations under the very same size hypotheses. -/
theorem untied_independent (w : W) (ne : ∃ x y : W, x ≠ y)
    (row : ∃ e : W → Nat, ∀ x y, e x = e y → x = y) :
    Independent FlatReading (DecidesAt w) := by
  have c := ties_conflict w ne row
  obtain ⟨a,h⟩ := c.left
  obtain ⟨b,k⟩ := c.right
  have n : ¬ DecidesAt w a.val := fun d => c.incompatible ⟨a,h,d⟩
  have m : ¬ FlatReading b.val := fun f => c.incompatible ⟨b,f,k⟩
  exact ⟨⟨⟨a.val,h,n⟩,⟨b.val,k,m⟩⟩,⟨(a.val.1,b.val.2),h,k⟩,⟨(b.val.1,a.val.2),m,n⟩⟩

end PhilLib.Interactions
