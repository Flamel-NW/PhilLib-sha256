import PhilLib.Science.Adequacy

/-!
# Empirical fit up to a common relabeling

The signature consists of one binary relation with Boolean answers.
A single bijection must preserve the observable domain and make one model
fit all the requested answers. The entities have no other fixed names.
-/

namespace PhilLib.Science.StructureFit

open Adequacy Comparison
variable {D : Type}

/-- A permutation of the entities preserving the observable domain. -/
structure Renaming (i : Inquiry (D × D) Bool) where
  send : D → D
  undo : D → D
  left : ∀ x, undo (send x) = x
  right : ∀ x, send (undo x) = x
  preserves : ∀ x y, i.observable (send x,send y) ↔ i.observable (x,y)

/-- Keep the original labels. -/
def unchanged (i : Inquiry (D × D) Bool) : Renaming i :=
  ⟨id,id,fun _ => rfl,fun _ => rfl,fun _ _ => Iff.rfl⟩

/-- Evaluate the edge after relabeling both endpoints. -/
def rename {i : Inquiry (D × D) Bool} (s : Renaming i) (m : D × D → Bool) (q : D × D) :=
  m (s.send q.1,s.send q.2)

/-- The same permutation and model must serve all queries in the domain. -/
def FitsUpTo (i : Inquiry (D × D) Bool) (d : D × D → Prop)
    (t : Theory (D × D) Bool) :=
  ∃ s : Renaming i, ∃ m, t m ∧ ∀ q, d q → rename s m q = i.actual q

/-- Structural agreement even on the hidden part of the model. -/
def Structural (i : Inquiry (D × D) Bool) := FitsUpTo i (fun _ => True)

/-- Agreement up to isomorphism on the observable domain only. -/
def Empirical (i : Inquiry (D × D) Bool) := FitsUpTo i i.observable

/-- The theory already includes every admissible relabeling of each model. -/
def Closed (i : Inquiry (D × D) Bool) (t : Theory (D × D) Bool) :=
  ∀ (s : Renaming i) m, t m → t (rename s m)

/-- Fixed-label fit witnesses fit up to renaming. -/
theorem fixed (i : Inquiry (D × D) Bool) (d : D × D → Prop) :
    Implies (Fits i d) (FitsUpTo i d) :=
  fun _ ⟨m,h,g⟩ => ⟨unchanged i,m,h,g⟩

/-- Closure removes the difference between fixed and varying labels
for every domain of tests, observable or unobservable. -/
theorem closed_iff (i : Inquiry (D × D) Bool) (d : D × D → Prop) :
    Equivalent (fun t => Closed i t ∧ FitsUpTo i d t)
      (fun t => Closed i t ∧ Fits i d t) := by
  intro t
  constructor
  · rintro ⟨h,s,m,e,g⟩
    exact ⟨h,rename s m,h s m e,g⟩
  · exact fun h => ⟨h.1,fixed i d t h.2⟩

/-- Agreement on the whole structure restricts to observable agreement. -/
theorem observable (i : Inquiry (D × D) Bool) :
    Implies (Structural i) (Empirical i) :=
  fun _ ⟨s,m,h,g⟩ => ⟨s,m,h,fun q _ => g q trivial⟩

/-- A directed edge into the second vertex, including a hidden self-loop.
All pairs of distinct vertices are observable. -/
def network : Inquiry (Bool × Bool) Bool :=
  ⟨Prod.snd,fun q => q.1 ≠ q.2,fun q => q.1 ≠ q.2,fun _ h => h⟩

/-- Swap both vertices simultaneously. -/
def swap : Renaming network :=
  ⟨Bool.not,Bool.not,Bool.not_not,Bool.not_not,by
    intro x y
    cases x <;> cases y <;> simp [network]⟩

/-- The only admitted model has its edge and loop pointing to the other vertex. -/
def reversed : Theory (Bool × Bool) Bool :=
  fun m => m = fun q => !q.2

/-- The permutation aligns even the hidden loop. -/
theorem reversed_fit : Structural network reversed :=
  ⟨swap,_,rfl,fun q _ => Bool.not_not q.2⟩

/-- The same model fails the fixed-label criterion even on distinct vertices. -/
theorem reversed_fails : ¬ Adequate network reversed := by
  rintro ⟨m,h,g⟩
  have e := g (false,true) Bool.false_ne_true
  unfold reversed at h
  rw [h] at e
  contradiction

/-- Literal adequacy implies empirical fit up to isomorphism strictly. -/
theorem empirical_strict : Strict (Adequate network) (Empirical network) :=
  ⟨fixed _ _,⟨reversed, observable _ _ reversed_fit,reversed_fails⟩,
    fun _ => True,truth_adequate _ _ trivial⟩

/-- One theory requires every diagonal entry to be false. -/
def loopless : Theory (Bool × Bool) Bool := fun m => ∀ x, m (x,x) = false

/-- Hiding the diagonal permits a complete fit on observed data. -/
theorem loopless_fit : Adequate network loopless := by
  refine ⟨fun q => !q.1 && q.2, ?_, ?_⟩
  · intro x
    cases x <;> rfl
  · rintro ⟨x,y⟩ h
    cases x <;> cases y <;> simp [network] at *

/-- No permutation can recover the hidden loop. -/
theorem loopless_fails : ¬ Structural network loopless := by
  rintro ⟨s,m,h,g⟩
  exact Bool.false_ne_true ((h (s.send true)).symm.trans (g (true,true) trivial))

/-- Neither full structural agreement nor literal empirical agreement
implies the other in this signature. -/
theorem incomparable : Incomparable (Structural network) (Adequate network) :=
  ⟨⟨reversed,reversed_fit,reversed_fails⟩,⟨loopless,loopless_fit,loopless_fails⟩⟩

/-- Matching the observable structure leaves some hidden relations open. -/
theorem structural_strict : Strict (Structural network) (Empirical network) :=
  ⟨observable _,⟨loopless,empirical_strict.forward _ loopless_fit,loopless_fails⟩,
    reversed,reversed_fit⟩

end PhilLib.Science.StructureFit
