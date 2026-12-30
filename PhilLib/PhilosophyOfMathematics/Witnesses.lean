import PhilLib.Logic.Intuitionistic

/-!
# Constructive existence in a constant domain

A candidate is available at each stage. A witness must already verify
its instance. Refuting nonexistence can leave both the date and the
identity of a verifying witness dependent on future information.
-/

namespace PhilLib.Witnesses
open Comparison IPC

variable {W D A : Type} {s : Base W}

/-- A family of formulas indexed by potential witnesses. -/
abbrev Family (D A : Type) := D → Formula A

/-- A present witness verifies its instance. -/
def Present (v : Valuation s A) (p : Family D A) (w : W) :=
  ∃ d, forces v (p d) w

/-- Each instance is persistently refuted. -/
def NonePossible (v : Valuation s A) (p : Family D A) (w : W) :=
  ∀ d, forces v (neg (p d)) w

/-- No extension verifies nonexistence. -/
def Irrefutable (v : Valuation s A) (p : Family D A) (w : W) :=
  ∀ u, s.val w u → ¬ NonePossible v p u

/-- A specific candidate already has an irrefutable instance. -/
def Named (v : Valuation s A) (p : Family D A) (w : W) :=
  ∃ d, forces v (neg (neg (p d))) w

/-- No witness is possible exactly when every extension lacks a witness. -/
theorem none_iff (v : Valuation s A) (p : Family D A) :
    Equivalent (NonePossible v p)
      (fun w => ∀ u, s.val w u → ¬ Present v p u) :=
  fun _ => ⟨fun h u e ⟨d,k⟩ => h d u e k,
    fun h d u e k => h u e ⟨d,k⟩⟩

/-- Density of witness-bearing stages characterizes irrefutable existence. -/
theorem dense (v : Valuation s A) (p : Family D A) :
    Equivalent (Irrefutable v p)
      (fun w => ∀ u, s.val w u → ∃ t, s.val u t ∧ Present v p t) := by
  intro w
  constructor
  · intro h u e
    exact Classical.byContradiction fun k =>
      h u e ((none_iff _ _ _).mpr fun t g f => k ⟨t,g,f⟩)
  · intro h u e k
    obtain ⟨t,g,f⟩ := h u e
    exact (none_iff _ _ _).mp k t g f

/-- A present witness stays available and verifies its own double negation. -/
theorem present_named (v : Valuation s A) (p : Family D A) :
    Implies (Present v p) (Named v p) := by
  rintro w ⟨d,h⟩
  exact ⟨d,fun u e k => k u (s.property.refl u) (persistence v _ e h)⟩

/-- Fixing the candidate uniformly suffices for irrefutable existence. -/
theorem named_irrefutable (v : Valuation s A) (p : Family D A) :
    Implies (Named v p) (Irrefutable v p) :=
  fun _ ⟨d,h⟩ u e k => h u e (k d)

/-- The test of uniform extraction quantifies over every nonempty candidate
domain, every valuation and all families of instances. -/
def Extract (r : Base W) :=
  ∀ (D A : Type) (_ : Nonempty D) (v : Valuation r A) (p : Family D A),
    Implies (Irrefutable v p) (Present v p)

/-- Unrestricted extraction from irrefutability is equivalent to frame
validity of excluded middle. A single candidate suffices to force the converse. -/
theorem extract_iff : Equivalent (Extract (W := W)) EM := by
  intro r
  constructor
  · intro h A v p w
    let q := fun _ : Unit => Formula.disj p (neg p)
    exact (h Unit A ⟨()⟩ v q w (named_irrefutable v q w ⟨(),double_em v p w⟩)).elim
      (fun _ k => k)
  · intro h D A _ v p w k
    obtain ⟨u,e,d,f⟩ := (dense v p w).mp k w (r.property.refl w)
    exact ⟨d,persistence v _ ((em_iff r).mp h w u e) f⟩

/-- On a chain the only candidate becomes verifiable one stage late. -/
def delayed := principal chain (fun _ : Unit => (1 : Fin 4))

/-- A candidate may already be irrefutable without a present verification. -/
theorem delay_strict :
    Strict (Present delayed Formula.atom) (Named delayed Formula.atom) := by
  refine ⟨present_named _ _, ⟨0,⟨(),(dense_iff _ _ _).mpr ?_⟩,?_⟩, 1,(),?_⟩
  · intro u _
    exact ⟨3,by change u ≤ 3; omega,by change (1 : Fin 4) ≤ 3; decide⟩
  · rintro ⟨_,e⟩
    exact (by decide : ¬ (1 : Fin 4) ≤ 0) e
  · exact Nat.le_refl 1

/-- Each of three mutually incompatible terminal extensions verifies only
the corresponding candidate. -/
def split : Valuation fork (Fin 3) := principal fork Fin.succ

/-- Irrefutable existence can also leave the choice of candidate unsettled. -/
theorem branch_strict :
    Strict (Named split Formula.atom) (Irrefutable split Formula.atom) := by
  refine ⟨named_irrefutable _ _,⟨0,(dense _ _ _).mpr ?_,?_⟩,1,0,?_⟩
  · change ∀ u : Fin 4, (0 = (0 : Fin 4) ∨ 0 = u) →
      ∃ t : Fin 4, (u = 0 ∨ u = t) ∧ ∃ i : Fin 3, i.succ = 0 ∨ i.succ = t
    decide
  · rintro ⟨i,h⟩
    have e := (dense_iff _ _ _).mp h
    have n : ∀ i : Fin 3, ¬ ∀ u : Fin 4, (0 = (0 : Fin 4) ∨ 0 = u) →
        ∃ t : Fin 4, (u = 0 ∨ u = t) ∧ (i.succ = 0 ∨ i.succ = t) := by decide
    exact n i e
  · exact fun u e k => k u (fork.property.refl u)
      (persistence split (.atom 0) e (.inr rfl))

end PhilLib.Witnesses
