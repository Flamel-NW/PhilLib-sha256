import PhilLib.Logic.Comparison

/-!
# The target of scientific acceptance

A model is a complete assignment of outcomes to questions. An empirical
substructure here has fixed question labels and the restricted outcome
function. Observed questions can be a proper subset of observable ones.
-/

namespace PhilLib.Science.Adequacy

open Comparison
variable {Q A : Type}

/-- A domain of observable questions, a current sample and actual answers. -/
structure Inquiry (Q A : Type) where
  actual : Q → A
  observable : Q → Prop
  observed : Q → Prop
  access : ∀ q, observed q → observable q

/-- A theory allows a family of complete models. -/
abbrev Theory (Q A : Type) := (Q → A) → Prop

/-- At least one model gives all answers correctly on a specified domain. -/
def Fits (i : Inquiry Q A) (d : Q → Prop) (t : Theory Q A) :=
  ∃ m, t m ∧ ∀ q, d q → m q = i.actual q

/-- The actual complete assignment is a model. -/
def TrueTheory (i : Inquiry Q A) (t : Theory Q A) := t i.actual

/-- Empirical adequacy requires a single model for all observable answers. -/
def Adequate (i : Inquiry Q A) := Fits i i.observable

/-- Agreement with the data recorded so far. -/
def ConfirmedData (i : Inquiry Q A) := Fits i i.observed

/-- Expanding the test domain makes agreement harder. -/
theorem domain (i : Inquiry Q A) (d e : Q → Prop) (le : ∀ q, e q → d q) :
    Implies (Fits i d) (Fits i e) :=
  fun _ ⟨m,h,f⟩ => ⟨m,h,fun q b => f q (le q b)⟩

/-- Full truth equals fit on the entire question set. -/
theorem truth_iff (i : Inquiry Q A) :
    Equivalent (TrueTheory i) (Fits i (fun _ => True)) := by
  intro t
  refine ⟨fun h => ⟨i.actual, h, fun _ _ => rfl⟩, ?_⟩
  rintro ⟨m,h,f⟩
  change t i.actual
  exact (show m = i.actual from funext fun q => f q trivial) ▸ h

/-- Truth supplies the single model required for empirical adequacy. -/
theorem truth_adequate (i : Inquiry Q A) : Implies (TrueTheory i) (Adequate i) :=
  fun _ h => ⟨i.actual,h,fun _ _ => rfl⟩

/-- An empirically adequate theory fits the observed sample. -/
theorem adequate_data (i : Inquiry Q A) : Implies (Adequate i) (ConfirmedData i) :=
  domain i _ _ i.access

/-- For arbitrary theories and binary answers, recovery of full truth
from adequacy is possible exactly when all questions are observable. -/
theorem recovery_iff :
    Equivalent (fun i : Inquiry Q Bool => Implies (Adequate i) (TrueTheory i))
      (fun i => ∀ q, i.observable q) := by
  classical
  intro i
  constructor
  · intro h q
    apply Classical.byContradiction
    intro n
    let m : Q → Bool := fun x => if x = q then !(i.actual x) else i.actual x
    have f : ∀ x, i.observable x → m x = i.actual x := by
      intro x o
      have ne : x ≠ q := fun e => n (e ▸ o)
      simp [m, ne]
    have e : i.actual = m := h (fun v => v = m) ⟨m,rfl,f⟩
    have bad : i.actual q = !(i.actual q) := by simpa [m] using congrFun e q
    cases eq : i.actual q <;> simp [eq] at bad
  · rintro h t ⟨m,g,f⟩
    exact (truth_iff i t).mpr ⟨m,g,fun q _ => f q (h q)⟩

/-- Two observable questions, one sampled, and one hidden question. -/
def lab : Inquiry (Option Bool) Bool :=
  ⟨fun _ => true, fun q => q ≠ none, fun q => q = some true, by simp⟩

/-- The hidden question is unconstrained by empirical adequacy. -/
theorem truth_strict : Strict (TrueTheory lab) (Adequate lab) := by
  refine ⟨truth_adequate lab, ⟨fun m => m none = false,
    ⟨Option.isSome, rfl, ?_⟩, (Ne.symm Bool.false_ne_true)⟩, fun _ => True, trivial⟩
  rintro (_ | _) h
  · exact False.elim (h rfl)
  · rfl

/-- Current success can coexist with failure on an observable question. -/
theorem data_strict : Strict (Adequate lab) (ConfirmedData lab) := by
  refine ⟨adequate_data lab, ⟨fun m => m (some false) = false,
    ⟨fun q => q.getD false, rfl, ?_⟩, ?_⟩, truth_strict.witness.choose,
    truth_adequate lab _ truth_strict.witness.choose_spec⟩
  · rintro q (h : q = some true)
    rw [h]
    rfl
  · rintro ⟨m, hm, g⟩
    exact Bool.false_ne_true (hm.symm.trans (g (some false) (by simp [lab])))

/-- The strength of belief required for acceptance is tested by a set
of epistemic alternatives, one of which may be the actual assignment. -/
def Believes (alternatives : (Q → A) → Prop) (p : (Q → A) → Prop) :=
  ∀ v, alternatives v → p v

/-- The full-truth belief commitment entails belief in empirical adequacy
at every epistemic alternative. Observability stays fixed. -/
theorem belief_implication (i : Inquiry Q A) (b : (Q → A) → Prop) :
    Implies (Believes b) (fun t => Believes b
      (fun v => Adequate {i with actual := v} t)) :=
  fun _ h _ hv => truth_adequate _ _ (h _ hv)

/-- An empirically informed observer can withhold judgment on truth and
falsity. The two alternatives disagree only on the hidden question. -/
theorem withholding :
    let b := fun v : Option Bool → Bool => ∀ x, v (some x) = true
    let t := fun m : Option Bool → Bool => m none = true
    Believes b (fun v => Adequate {lab with actual := v} t) ∧
    ¬ Believes b t ∧ ¬ Believes b (fun v => ¬ t v) := by
  refine ⟨fun v h => ⟨lab.actual, rfl, ?_⟩,
    fun h => Bool.false_ne_true (h Option.isSome (fun _ => rfl)),
    fun h => h lab.actual (fun _ => rfl) rfl⟩
  rintro (_ | x) e
  · exact False.elim (e rfl)
  · exact (h x).symm

end PhilLib.Science.Adequacy
