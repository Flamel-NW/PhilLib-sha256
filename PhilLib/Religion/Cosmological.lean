import PhilLib.Metaphysics.Grounding
import PhilLib.Logic.Comparison

/-!
# An argument from contingent existence

Only existing things are in the domain. Contingency is an input. Under
a dichotomy between contingent and necessary existents, a noncontingent
explanans is necessary. Nothing here identifies it as a deity.
-/

namespace PhilLib.Cosmological

open Comparison
variable {D : Type}

/-- A relation of explanatory priority, a contingency judgment and an
independent assignment of dates to the represented existents. -/
structure Account (D : Type) where
  explains : Relation D
  contingent : D → Prop
  date : D → Nat

/-- Every contingent existent has an explanation in the domain.
Distinctness follows only under an additional irreflexivity assumption. -/
def PSR (a : Account D) :=
  ∀ x, a.contingent x → ∃ y, a.explains y x

/-- A founder has no explanatory predecessors. -/
def Root (a : Account D) := Grounding.Fundamental a.explains

/-- Explanatory chains are well founded. -/
def Founded (a : Account D) := WellFounded a.explains

/-- Every explanatory link points from an earlier to a later date. -/
def Prior (a : Account D) :=
  ∀ x y, a.explains x y → a.date x < a.date y

/-- PSR holds exactly when every unexplained existent is noncontingent. -/
theorem psr_iff :
    Equivalent (PSR (D := D)) (fun a => ∀ x, Root a x → ¬ a.contingent x) := by
  intro a
  constructor
  · intro h x r c
    obtain ⟨y,e⟩ := h x c
    exact r y e
  · exact fun h x c => Classical.byContradiction fun n =>
      h x (fun y e => n ⟨y,e⟩) c

/-- With transitivity the noncontingent root explains the particular
contingent item we started with. -/
theorem root_explains (a : Account D) (h : PSR a) (t : Frame.Transitive a.explains)
    (f : Founded a) (x : D) (c : a.contingent x) :
    ∃ y, Root a y ∧ ¬ a.contingent y ∧ a.explains y x := by
  obtain ⟨y,r,e⟩ := Grounding.has_foundation _ t f x
  have n := (psr_iff _).mp h y r
  exact ⟨y,r,n,e.resolve_left (fun g => n (g.symm ▸ c))⟩

/-- For a nonempty domain even transitivity is dispensable for the
existence of some noncontingent root. -/
theorem existence [Nonempty D] :
    Implies (fun a : Account D => PSR a ∧ Founded a)
      (fun a => ∃ x, Root a x ∧ ¬ a.contingent x) := by
  rintro a ⟨h,f⟩
  obtain ⟨x⟩ := (inferInstance : Nonempty D)
  induction x using f.induction with
  | h x ih =>
    rcases Classical.em (∃ y, a.explains y x) with ⟨y,e⟩ | n
    · exact ih y e
    · have r : Root a x := fun y g => n ⟨y,g⟩
      exact ⟨x,r,(psr_iff a).mp h x r⟩

/-- A natural-number time ranking gives well-foundedness. -/
theorem earlier_founded : Implies (Prior (D := D)) Founded := by
  intro a h
  exact Subrelation.wf (fun e => h _ _ e) (measure a.date).wf

/-- The natural order as a transitive explanatory relation with
arbitrary dates and with positive indices contingent. -/
def chain (dates : Nat → Nat) : Account Nat :=
  ⟨Nat.lt, fun n => 0 < n, dates⟩

/-- A simultaneous explanation and a temporal explanation share the
same well-founded explanatory structure. -/
theorem temporal_strict : Strict (Prior (D := Nat)) Founded := by
  refine ⟨earlier_founded, ⟨chain (fun _ => 0), Nat.lt_wfRel.wf, ?_⟩,
    chain id, fun _ _ e => e⟩
  intro h
  exact Nat.lt_irrefl 0 (h 0 1 (Nat.zero_lt_succ 0))

/-- Every item in this regress is contingent and explained by a different
item. The existence of an explanatory root fails. -/
def regress : Account Nat := ⟨Grounding.regress, fun _ => True, id⟩

/-- Well-foundedness, universal contingency and the restricted PSR are
jointly inconsistent. All three pairs remain possible. -/
theorem regress_trilemma :
    Trilemma (PSR (D := Nat)) Founded (fun a => ∀ x, a.contingent x) := by
  refine ⟨⟨chain id, fun _ c => ⟨0,c⟩, Nat.lt_wfRel.wf⟩,
    ⟨regress, fun x _ => ⟨x+1,Nat.lt_succ_self x⟩, fun _ => trivial⟩,
    ⟨⟨Nat.lt,fun _ => True,id⟩, Nat.lt_wfRel.wf, fun _ => trivial⟩, ?_⟩
  intro a p f all
  obtain ⟨x,_,n⟩ := existence a ⟨p,f⟩
  exact n (all x)

/-- Neither temporal priority nor a unique source follows. Two distinct
fundamental items can jointly precede the same contingent item. -/
theorem two_roots :
    ∃ a : Account Nat, PSR a ∧ Founded a ∧ a.contingent 2 ∧
      Root a 0 ∧ Root a 1 ∧ a.explains 0 2 ∧ a.explains 1 2 ∧ ¬ Prior a := by
  let a : Account Nat := ⟨fun x y => x < 2 ∧ 2 ≤ y, fun y => 2 ≤ y, fun _ => 0⟩
  have f : Founded a := Subrelation.wf
    (fun e => Nat.lt_of_lt_of_le e.1 e.2) Nat.lt_wfRel.wf
  exact ⟨a,fun _ c => ⟨0,by decide,c⟩, f, Nat.le_refl _,
    fun _ e => (by decide : ¬ 2 ≤ 0) e.2,
    fun _ e => (by decide : ¬ 2 ≤ 1) e.2,
    ⟨by decide,Nat.le_refl _⟩, ⟨by decide,Nat.le_refl _⟩,
    fun h => Nat.lt_irrefl 0 (h 0 2 ⟨by decide,Nat.le_refl _⟩)⟩

end PhilLib.Cosmological
