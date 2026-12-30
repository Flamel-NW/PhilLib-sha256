import PhilLib.Religion.Evil

/-!
# The cost of preventing a particular evil

The options are ways of preventing a given evil. Losing a greater good or
permitting another evil at least as bad can count as a reason against an
option. A reason may vary with the option.
-/

namespace PhilLib.Prevention
open Comparison
variable {E A : Type}

/-- The action menu records possible prevention plans, foregone greater
goods and evils at least as bad that would be permitted instead. -/
structure Menu (E A : Type) where
  occurs : E → Prop
  known : E → Prop
  available : E → A → Prop
  loss : E → A → Prop
  harm : E → A → Prop

/-- Some plan can prevent this evil. -/
def Can (m : Menu E A) (e : E) := ∃ a, m.available e a

/-- Every way to prevent this evil comes with at least one of the two costs. -/
def Costly (m : Menu E A) (e : E) :=
  ∀ a, m.available e a → m.loss e a ∨ m.harm e a

/-- One and the same kind of cost attends every prevention plan. -/
def Uniform (m : Menu E A) (e : E) :=
  (∀ a, m.available e a → m.loss e a) ∨ (∀ a, m.available e a → m.harm e a)

/-- A plan avoids both costs and would prevent the evil in question. -/
def Free (m : Menu E A) (e : E) :=
  ∃ a, m.available e a ∧ ¬ m.loss e a ∧ ¬ m.harm e a

/-- Map plan-level constraints to the previous local attribute model. -/
def situation (m : Menu E A) : Evil.Situation E := ⟨m.occurs,m.known,Can m,Costly m⟩

/-- The absence of a reason under this policy requires a single action
avoiding both costs. -/
theorem cost_iff (m : Menu E A) : Equivalent (Costly m) (fun e => ¬ Free m e) := by
  intro e
  constructor
  · rintro h ⟨a,p,l,k⟩
    exact (h a p).elim l k
  · intro h a p
    by_cases l : m.loss e a
    · exact .inl l
    · exact .inr (Classical.byContradiction fun k => h ⟨a,p,l,k⟩)

/-- An action-level witness characterizes gratuitous evil under this policy. -/
theorem gratuitous_iff :
    Equivalent (fun m : Menu E A => Evil.Gratuitous (situation m))
      (fun m => ∃ e, m.occurs e ∧ Free m e) := by
  intro m
  constructor
  · rintro ⟨e,p,h⟩
    exact ⟨e,p,Classical.byContradiction fun a => h ((cost_iff m e).mpr a)⟩
  · rintro ⟨e,p,a⟩
    exact ⟨e,p,fun h => ((cost_iff m e).mp h) a⟩

/-- Under the induced reason predicate, any gratuitous evil is already
preventable. Knowledge and the moral condition alone suffice for exclusion. -/
theorem knowledge_good :
    Implies (fun m : Menu E A =>
      Evil.Knowledge (situation m) ∧ Evil.Good (situation m))
      (fun m => ¬ Evil.Gratuitous (situation m)) := by
  rintro m ⟨k,g⟩ h
  obtain ⟨e,o,a,p,l,n⟩ := (gratuitous_iff m).mp h
  exact (g e o (k e o) ⟨a,p⟩ a p).elim l n

/-- Two plans can each incur a different cost. -/
def crossed : Menu Unit Bool :=
  ⟨fun _ => True,fun _ => True,fun _ _ => True,fun _ a => a = true,fun _ a => a = false⟩

/-- Uniform justification is strictly stronger even when all plans are available. -/
theorem uniform_strict :
    Strict (fun m : Menu Unit Bool => Uniform m ())
      (fun m => Costly m ()) := by
  refine ⟨?_,⟨crossed,?_,?_⟩,⟨fun _ => True,fun _ => True,fun _ _ => True,
    fun _ _ => True,fun _ _ => False⟩,.inl (fun _ _ => trivial)⟩
  · rintro m (h | k) a p
    · exact .inl (h a p)
    · exact .inr (k a p)
  · intro a _
    cases a <;> simp [crossed]
  · rintro (h | k)
    · exact Bool.false_ne_true (h false trivial)
    · exact Bool.false_ne_true (k true trivial).symm

/-- Uniform and plan-relative costs coincide where prevention is unique. -/
theorem unique_iff (m : Menu E A) (h : ∀ e a b, m.available e a → m.available e b → a = b) :
    Equivalent (Uniform m) (Costly m) := by
  intro e
  constructor
  · rintro (l | k) a p
    · exact .inl (l a p)
    · exact .inr (k a p)
  · intro g
    by_cases l : ∀ a, m.available e a → m.loss e a
    · exact .inl l
    · right
      intro a p
      exact (g a p).resolve_left (fun t => l fun b q => h e a b p q ▸ t)

end PhilLib.Prevention
