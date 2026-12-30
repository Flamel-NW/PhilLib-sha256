import PhilLib.Language.Implicature

/-!
# Testing a secondary implicature against all primary implicatures

Use the library's belief interpretation of a speaker's information state.
The alternative set contains just the relevant strictly stronger competitors.
Individual consistency is evaluated before any simultaneous enrichment.
-/

namespace PhilLib.Language.SecondaryImplicature

open Comparison Implicature

variable {W : Type}

/-- The assertion is supported and no competitor is believed. -/
def Primary (p : Intension W) (A : Intension W → Prop) (s : View W) :=
  Believes s p ∧ ∀ q, A q → Weak q s

/-- Restricting the relevant alternatives to strict strengthenings
recovers the original quantity constraint. -/
theorem choice (p : Intension W) (A : Intension W → Prop) :
    Equivalent (Primary p (fun q => A q ∧ Stronger p q))
      (fun s => Choice p A (Believes s)) :=
  fun _ => ⟨fun h => ⟨h.1,fun q a k => h.2 q ⟨a,k⟩⟩,
    fun h => ⟨h.1,fun q a => h.2 q a.1 a.2⟩⟩

/-- A candidate is individually excludable when believing its negation
is consistent with the whole first layer. -/
def Secondary (p : Intension W) (A : Intension W → Prop) (q : Intension W) :=
  A q ∧ Compatible (Primary p A) (Strong q)

/-- Every other competitor must be falsifiable while the assertion is
true and the candidate false. The witnesses may differ by competitor. -/
def Avoidable (p : Intension W) (A : Intension W → Prop) (q : Intension W) :=
  A q ∧ ∀ r, A r → ∃ w, p w ∧ ¬ q w ∧ ¬ r w

/-- Membership in the primary layer and nonempty information states
give an exact world test for individual consistency. -/
theorem consistency_iff (p : Intension W) (A : Intension W → Prop) :
    Equivalent (Secondary p A) (Avoidable p A) := by
  intro q
  constructor
  · rintro ⟨a,s,h,k⟩
    refine ⟨a,fun r b => ?_⟩
    obtain ⟨w,e,n⟩ := not_implies_iff.mp (h.2 r b)
    exact ⟨w,h.1 w e,k w e,n⟩
  · rintro ⟨a,c⟩
    obtain ⟨w,h,n,_⟩ := c q a
    refine ⟨a,⟨fun v => p v ∧ ¬ q v,w,h,n⟩,⟨fun _ e => e.1,?_⟩,fun _ e => e.2⟩
    intro r b t
    obtain ⟨v,g,l,m⟩ := c r b
    exact m (t v ⟨g,l⟩)

/-- Adding alternatives can revoke an individual enrichment. -/
theorem singleton (p q : Intension W) :
    Secondary p (fun r => r = q) q ↔ ∃ w, p w ∧ ¬ q w := by
  rw [consistency_iff p _ q]
  constructor
  · intro c
    obtain ⟨w,h,n,_⟩ := c.2 q rfl
    exact ⟨w,h,n⟩
  · rintro ⟨w,h,n⟩
    exact ⟨rfl,by rintro _ rfl; exact ⟨w,h,n,n⟩⟩

/-- A symmetric pair cannot license either secondary inference. -/
theorem blocked :
    Equivalent (Secondary someDo (fun r => r = allDo ∨ r = someNotAll))
      (fun _ => False) := by
  intro q
  refine ⟨fun h => ?_,False.elim⟩
  obtain ⟨a,c⟩ := (consistency_iff _ _ _).mp h
  rcases a with rfl|rfl
  · obtain ⟨_,e,n,m⟩ := c someNotAll (.inr rfl)
    exact m ⟨e,n⟩
  · obtain ⟨_,e,n,m⟩ := c allDo (.inl rfl)
    exact n ⟨e,m⟩

/-- The primary inferences of an actual information state need not
all qualify for individual strengthening. -/
theorem candidate_strict :
    Strict (fun t : (Intension Outcome → Prop) × Intension Outcome =>
      Secondary someDo t.1 t.2)
      (fun t => t.1 t.2 ∧ ∃ s, Primary someDo t.1 s) := by
  refine ⟨?_,⟨(fun r => r = allDo ∨ r = someNotAll,allDo),?_,(blocked _).mp⟩,
    ⟨(fun r => r = allDo,allDo),(singleton _ _).mpr ?_⟩⟩
  · rintro _ ⟨a,s,h,_⟩
    exact ⟨a,s,h⟩
  · refine ⟨.inl rfl,unsure,uncertainty.1.1,?_⟩
    rintro q (rfl|rfl)
    · exact uncertainty.1.2 _ (.inl rfl) competitors.1
    · exact uncertainty.1.2 _ (.inr rfl) competitors.2
  · exact ⟨one,⟨true,rfl⟩,fun a => Bool.false_ne_true (a false)⟩

/-- Three exclusive possibilities, with alternatives naming each one. -/
def options (q : Intension (Fin 3)) := ∃ i, q = fun w => w = i

/-- Each of the three possibilities can individually be ruled out while
keeping uncertainty about the other two. -/
theorem separately :
    Equivalent (Secondary (fun _ => True) options) options := by
  intro q
  refine ⟨And.left,fun a => (consistency_iff _ _ _).mpr ⟨a,?_⟩⟩
  obtain ⟨i,rfl⟩ := a
  rintro _ ⟨j,rfl⟩
  have spare : ∀ x y : Fin 3, ∃ z, z ≠ x ∧ z ≠ y := by decide
  obtain ⟨z,e,f⟩ := spare i j
  exact ⟨z,trivial,e,f⟩

/-- Individual licensing can fail to yield a coherent joint enrichment. -/
theorem jointly_impossible :
    Equivalent (fun s => ∀ q, Secondary (fun _ => True) options q → Strong q s)
      (fun _ => False) := by
  intro s
  refine ⟨fun h => ?_,False.elim⟩
  obtain ⟨i,e⟩ := s.inhabited
  exact h _ ((separately _).mpr ⟨i,rfl⟩) i e rfl

end PhilLib.Language.SecondaryImplicature
