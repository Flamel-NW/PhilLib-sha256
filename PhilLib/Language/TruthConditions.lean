import PhilLib.Logic.ManyValued
import PhilLib.Logic.Basic

/-!
# Recursive truth conditions and constraints from interpretation

Sentence truth relative to an atomic lexicon is separate from the evidence
used to select that lexicon. The empirical idealization here treats the
recorded answers as accurate constraints in the sampled circumstances.
-/

namespace PhilLib.Language.TruthConditions

open ManyValued Comparison

variable {A W : Type}

/-- Classical evaluation on the same syntax used for partial truth. -/
def satisfies (v : A → Prop) : Formula A → Prop
  | .atom a => v a
  | .neg p => ¬ satisfies v p
  | .conj p q => satisfies v p ∧ satisfies v q
  | .disj p q => satisfies v p ∨ satisfies v q

/-- A classical truth value as a pair of complementary supports. -/
def crisp (p : Prop) : Value := ⟨p, ¬ p⟩

/-- The support semantics agrees with classical recursion on total consistent inputs. -/
theorem classical_eval (v : A → Prop) (p : Formula A) :
    eval (crisp ∘ v) p = crisp (satisfies v p) := by
  induction p with
  | atom => rfl
  | neg _ ih =>
    rw [eval, ih, satisfies]
    simp [crisp, Value.negate]
  | conj _ _ ih ik =>
    rw [eval, ih, ik, satisfies]
    have deMorgan (a b : Prop) : (¬ a ∨ ¬ b) = ¬ (a ∧ b) := by
      apply propext
      exact ⟨fun h c => h.elim (fun n => n c.1) (fun n => n c.2),
        fun h => (Classical.em a).symm.imp_right fun ha hb => h ⟨ha, hb⟩⟩
    simp only [crisp, deMorgan]
  | disj _ _ ih ik =>
    rw [eval, ih, ik, satisfies]
    simp [crisp]

/-- A lexicon determines the truth set of every sentence. -/
def content (v : A → Intension W) (p : Formula A) : Intension W :=
  fun w => satisfies (fun a => v a w) p

/-- Candidate sentence assignments respect the local clauses for all connectives. -/
def Recursive (t : Formula A → Prop) :=
  (∀ p, t (.neg p) ↔ ¬ t p) ∧
  (∀ p q, t (.conj p q) ↔ t p ∧ t q) ∧
  (∀ p q, t (.disj p q) ↔ t p ∨ t q)

/-- The clauses determine exactly one extension of each assignment to letters. -/
theorem recursive_iff :
    Equivalent (Recursive (A := A)) (fun t => t = satisfies (fun a => t (.atom a))) := by
  intro t
  constructor
  · intro h
    funext p
    apply propext
    induction p with
    | atom => exact Iff.rfl
    | neg p ih => exact (h.1 p).trans (not_congr ih)
    | conj p q ih ik => exact (h.2.1 p q).trans (and_congr ih ik)
    | disj p q ih ik => exact (h.2.2 p q).trans (or_congr ih ik)
  · intro h
    suffices ∀ v : A → Prop, Recursive (satisfies v) from h.symm ▸ this _
    exact fun _ => ⟨fun _ => Iff.rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl⟩

/-- A record is a partial body of evidence. Only circumstances in the sample
constrain interpretation. Within them every formula has a reported answer. -/
structure Record (A W : Type) where
  sample : W → Prop
  answer : W → Formula A → Prop

/-- A lexicon matches the observed sentences in every sampled circumstance. -/
def Fits (r : Record A W) (v : A → Intension W) :=
  ∀ w, r.sample w → ∀ p, r.answer w p ↔ content v p w

/-- Fitting the corpus is equivalent to the combination of compositional responses
and agreement on the observed letters. -/
theorem fit_iff (r : Record A W) :
    Equivalent (Fits r) (fun v => ∀ w, r.sample w →
      Recursive (r.answer w) ∧ ∀ a, r.answer w (.atom a) ↔ v a w) := by
  intro v
  constructor
  · intro h w hw
    have eq : r.answer w = satisfies (fun a => v a w) := funext fun p => propext (h w hw p)
    rw [eq]
    exact ⟨⟨fun _ => Iff.rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl⟩, fun _ => Iff.rfl⟩
  · intro h w hw p
    obtain ⟨a, b⟩ := h w hw
    have e := (recursive_iff _).mp a
    have f : (fun i => r.answer w (.atom i)) = fun i => v i w :=
      funext fun i => propext (b i)
    exact Iff.of_eq (congrFun (e.trans (congrArg satisfies f)) p)

/-- A truth-conditional interpretation reproduces a record exactly when the
sampled response patterns themselves obey the recursive clauses. -/
theorem interpretable_iff :
    Equivalent (fun r : Record A W => ∃ v, Fits r v)
      (fun r => ∀ w, r.sample w → Recursive (r.answer w)) := by
  intro r
  exact ⟨fun ⟨v, h⟩ w hw => ((fit_iff r v).mp h w hw).1,
    fun h => ⟨fun a w => r.answer w (.atom a), (fit_iff _ _).mpr
      fun w hw => ⟨h w hw, fun _ => Iff.rfl⟩⟩⟩

/-- With at least one letter and a fitting interpretation, coverage is the
exact condition for unique identification within unrestricted lexica. -/
theorem unique_iff (a : A) (r : Record A W) (v : A → Intension W) (h : Fits r v) :
    (∀ u, Fits r u → u = v) ↔ ∀ w, r.sample w := by
  constructor
  · intro uniq w
    apply Classical.byContradiction
    intro absent
    classical
    let u : A → Intension W := fun i x => if x = w then ¬ v i x else v i x
    have hu : Fits r u := by
      apply (fit_iff _ _).mpr
      intro x hx
      have diff : x ≠ w := fun e => absent (e ▸ hx)
      exact ⟨((fit_iff r v).mp h x hx).1, fun i => by
        simp [u, diff]
        exact h x hx (.atom i)⟩
    have e : u a w = v a w := congrFun (congrFun (uniq u hu) a) w
    simp [u] at e
  · intro full u hu
    funext i w
    exact propext ((hu w (full w) (.atom i)).symm.trans (h w (full w) (.atom i)))

/-- Agreement at one circumstance leaves room for divergent counterfactual truth conditions. -/
theorem sample_strict :
    Strict (fun v : Unit → Intension Bool => ∀ p, Valid (fun w =>
      content v p w ↔ satisfies (fun _ => True) p))
      (Fits ⟨fun w => w = true, fun _ => satisfies (fun _ => True)⟩) := by
  refine ⟨fun _ h _ _ p => (h p _).symm, ⟨fun _ w => w = true, ?_, ?_⟩,
    fun _ _ => True, fun _ _ => Iff.rfl⟩
  · rintro _ rfl p
    have e : (fun _ : Unit => true = true) = fun _ => True :=
      funext fun _ => propext ⟨fun _ => trivial, fun _ => rfl⟩
    exact Iff.of_eq (congrArg (fun v => satisfies v p) e.symm)
  · exact fun h => Bool.false_ne_true ((h (.atom ()) false).mpr trivial)

end PhilLib.Language.TruthConditions
