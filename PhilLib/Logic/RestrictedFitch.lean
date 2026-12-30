import PhilLib.Logic.Interactions

/-!
# Knowability for a restricted vocabulary

The crucial closure test asks whether the language of admissible truths
allows the conjunction of a truth with ignorance of that very truth.
-/

namespace PhilLib.RestrictedFitch

open Comparison Epistemology

variable {W : Type}

/-- Admissible truths may be known at some accessible point. -/
def Possible (P : Intension W → Prop) (M : Relation W) (K : Operator W) :=
  ∀ p, P p → Entails p (Diamond M (K p))

/-- Admissible truths are already known at every point where they hold. -/
def Actual (P : Intension W → Prop) (K : Operator W) :=
  ∀ p, P p → Entails p (K p)

/-- Closure under the Moore construction used by the Fitch argument. -/
def Closed (P : Intension W → Prop) (K : Operator W) :=
  ∀ p, P p → P (fun w => p w ∧ ¬ K p w)

/-- The unrestricted scheme is the special case of the full vocabulary. -/
theorem unrestricted (M : Relation W) :
    Equivalent (Possible (fun _ => True) M) (Knowable M) :=
  fun _ => ⟨fun h p => h p trivial,fun h p _ => h p⟩

/-- At reflexive possibility, under factivity and conjunction elimination,
restriction blocks collapse only when Moore closure is lost. -/
theorem closure (M : Relation W) (h : Frame.Reflexive M) (K : Operator W)
    (k : FactiveConjunctive K) :
    Equivalent (fun P => Closed P K ∧ Possible P M K)
      (fun P => Closed P K ∧ Actual P K) := by
  intro P
  apply and_congr_right
  intro closed
  constructor
  · intro possible p a w t
    apply Classical.byContradiction
    intro n
    obtain ⟨v,_,b⟩ := possible _ (closed p a) w ⟨t,n⟩
    exact moore_unknowable k p v b
  · exact fun known p a w t => ⟨w,h w,known p a w t⟩

/-- First coordinate gives the fact, second records whether it was observed. -/
abbrev State := Bool × Bool

/-- A factual proposition cannot distinguish observation status. -/
def Factual (p : Intension State) := ∀ x a b, p (x,a) ↔ p (x,b)

/-- Factual claims are closed under Boolean negation. -/
theorem complement :
    Equivalent Factual (fun p => Factual (fun w => ¬ p w)) := by
  intro p
  exact ⟨fun h x a b => not_congr (h x a b),
    fun h x a b => Classical.not_not.symm.trans ((not_congr (h x a b)).trans Classical.not_not)⟩

/-- Combining two factual claims preserves admissibility. -/
theorem conjunction {p q} (a : Factual p) (b : Factual q) :
    Factual (fun w => p w ∧ q w) :=
  fun x i j => and_congr (a x i j) (b x i j)

/-- Observed points are singletons. Unobserved points leave the fact open. -/
def sees (w v : State) := w.2 = v.2 ∧ (w.2 = true → w.1 = v.1)

/-- Ignorance persists as a possibility even with S5 knowledge. -/
theorem equivalence : Frame.S5 sees :=
  ⟨⟨fun _ => ⟨rfl,fun _ => rfl⟩,
    fun _ _ _ a b => ⟨a.1.trans b.1,fun h => (a.2 h).trans (b.2 (a.1.symm.trans h))⟩⟩,
    fun _ _ a => ⟨a.1.symm,fun h => (a.2 (a.1.trans h)).symm⟩⟩

/-- Each factual truth is known in its observed copy. -/
theorem learnable : Possible Factual (fun _ _ => True) (Box sees) := by
  rintro p a ⟨x,i⟩ t
  refine ⟨(x,true),trivial,?_⟩
  rintro ⟨y,j⟩ e
  have eq : x = y := e.2 rfl
  exact eq ▸ (a x i j).mp t

/-- At the unobserved positive point the truth is unknown. -/
theorem unknown : ¬ Actual Factual (Box sees) := by
  intro h
  exact Bool.false_ne_true (h (fun w => w.1 = true) (fun _ _ _ => Iff.rfl)
    (true,false) rfl (false,false) ⟨rfl,fun a => (Bool.false_ne_true a).elim⟩)

/-- Boolean closure leaves the Moore construction outside this vocabulary. -/
theorem not_closed : ¬ Closed Factual (Box sees) := by
  intro h
  exact unknown (((closure _ (fun _ => trivial) _ (of_reflexive equivalence.toS4.1)
    Factual).mp ⟨h,learnable⟩).2)

/-- Factual knowability properly weakens unrestricted knowability, even
when knowledge is evaluated by a reflexive and introspective relation. -/
theorem restricted_strict :
    Strict (fun r : {R : Relation State // Frame.S5 R} =>
      Knowable (fun _ _ => True) (Box r.val))
      (fun r => Possible Factual (fun _ _ => True) (Box r.val)) := by
  refine ⟨fun _ h p _ => h p,⟨⟨sees,equivalence⟩,learnable,?_⟩,?_⟩
  · intro h
    exact unknown (fun p _ => fitch (of_reflexive equivalence.toS4.1) h p)
  · refine ⟨⟨Eq,⟨⟨fun _ => rfl,fun _ _ _ => Eq.trans⟩,fun _ _ => Eq.symm⟩⟩,?_⟩
    exact fun p w a => ⟨w,trivial,fun _ h => h ▸ a⟩

end PhilLib.RestrictedFitch
