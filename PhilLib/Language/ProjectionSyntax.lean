import PhilLib.Language.Projection

/-!
# Projection in nested formulas

We compare pointwise Middle Kleene evaluation with local satisfaction of
presuppositions. Formula contexts allow simultaneous replacements in any
number of holes, including occurrences under negation.
-/

namespace PhilLib.Language.Projection

open Comparison
variable {A B W : Type}

/-- One syntactic category with atomic triggers, negation and ordered conjunction. -/
inductive Formula (A : Type) where
  | atom (a : A)
  | neg (p : Formula A)
  | conj (p q : Formula A)

/-- Presupposition-preserving negation exchanges the two kinds of support. -/
def negate (v : PartialTruth) : PartialTruth :=
  ⟨v.negative, v.positive, fun h => v.disjoint h.symm⟩

/-- Evaluate one formula at a valuation of its atoms. -/
def eval (v : A → PartialTruth) : Formula A → PartialTruth
  | .atom a => v a
  | .neg p => negate (eval v p)
  | .conj p q => middle (eval v p, eval v q)

/-- Replace each atom by a formula in the target vocabulary. -/
def subst (f : A → Formula B) : Formula A → Formula B
  | .atom a => f a
  | .neg p => .neg (subst f p)
  | .conj p q => .conj (subst f p) (subst f q)

/-- Simultaneous substitution preserves both support values under the induced valuation. -/
theorem eval_subst (v : B → PartialTruth) (f : A → Formula B) (p : Formula A) :
    eval v (subst f p) = eval (fun a => eval v (f a)) p := by
  induction p with
  | atom => rfl
  | neg _ h => exact congrArg negate h
  | conj _ _ h k => exact congrArg middle (Prod.ext h k)

/-- Replace the holes marked by none and leave the ordinary atoms unchanged. -/
def fill (p : Formula A) := subst (fun a : Option A => a.elim p Formula.atom)

/-- Substitution into any frame leaves positive support unchanged. -/
def Interchangeable (v : A → PartialTruth) (pq : Formula A × Formula A) :=
  ∀ frame, (eval v (fill pq.1 frame)).positive ↔ (eval v (fill pq.2 frame)).positive

/-- Full support equality characterizes indistinguishability by positive tests.
The empty frame and its negation recover the two coordinates. -/
theorem substitution_iff (v : A → PartialTruth) :
    Equivalent (Interchangeable v) (fun pq => eval v pq.1 = eval v pq.2) := by
  intro pq
  constructor
  · intro h
    have pos : (eval v pq.1).positive = (eval v pq.2).positive :=
      propext (h (.atom none))
    have neg : (eval v pq.1).negative = (eval v pq.2).negative :=
      propext (h (.neg (.atom none)))
    change eval v pq.1 = eval v pq.2
    generalize eval v pq.1 = a, eval v pq.2 = b at *
    cases a
    cases b
    simp_all
  · intro eq frame
    have same : (fun a : Option A => eval v (a.elim pq.1 Formula.atom)) =
        (fun a : Option A => eval v (a.elim pq.2 Formula.atom)) := by
      funext a
      cases a
      · exact eq
      · rfl
    unfold fill
    rw [eval_subst, eval_subst, same]

/-- A false atom and a gappy one agree in positive support but separate under negation. -/
theorem positive_insufficient :
    ∃ v : Bool → PartialTruth,
      Separates (fun pq : Formula Bool × Formula Bool =>
        (eval v pq.1).positive ↔ (eval v pq.2).positive) (Interchangeable v) := by
  let v : Bool → PartialTruth := fun b => if b then assertion False else missing
  refine ⟨v, (.atom true, .atom false), Iff.rfl, ?_⟩
  intro h
  exact (h (.neg (.atom none))).mp id

/-- Update a context by retaining worlds with positive support for the formula. -/
def update (v : W → A → PartialTruth) (c : Intension W) (p : Formula A) : Intension W :=
  fun w => c w ∧ (eval (v w) p).positive

/-- Each atomic presupposition must be satisfied throughout its local context.
Only a left conjunct restricts the context of its right sibling. -/
def Licensed (v : W → A → PartialTruth) : Formula A → Intension W → Prop
  | .atom a, c => ∀ w, c w → (v w a).Defined
  | .neg p, c => Licensed v p c
  | .conj p q, c => Licensed v p c ∧ Licensed v q (update v c p)

/-- Every world in the input context gives a classical result. -/
def DefinedIn (v : W → A → PartialTruth) (p : Formula A) (c : Intension W) :=
  ∀ w, c w → (eval (v w) p).Defined

/-- Local satisfaction coincides with global definedness for every nesting depth. -/
theorem projection_iff (v : W → A → PartialTruth) (p : Formula A) :
    Equivalent (Licensed v p) (DefinedIn v p) := by
  induction p with
  | atom => exact fun _ => Iff.rfl
  | neg p ih =>
    intro c
    exact (ih c).trans ⟨fun h w hw => (h w hw).symm, fun h w hw => (h w hw).symm⟩
  | conj p q ih ik =>
    intro c
    rw [Licensed, ih c, ik (update v c p)]
    constructor
    · rintro ⟨hp, hq⟩ w hw
      exact (middle_iff _).mpr ⟨hp w hw, fun ha => hq w ⟨hw, ha⟩⟩
    · intro h
      exact ⟨fun w hw => ((middle_iff _).mp (h w hw)).1,
        fun w hw => ((middle_iff _).mp (h w hw.1)).2 hw.2⟩

/-- Updating by a conjunction agrees with updating by each conjunct in sequence. -/
theorem update_conj (v : W → A → PartialTruth) (c : Intension W) (p q : Formula A) :
    Equivalent (update v c (.conj p q)) (update v (update v c p) q) :=
  fun _ => and_assoc.symm

/-- Conjunction gives the same positive update in either order. -/
theorem update_swap (v : W → A → PartialTruth) (c : Intension W) (p q : Formula A) :
    Equivalent (update v c (.conj p q)) (update v c (.conj q p)) :=
  fun _ => and_congr_right' and_comm

/-- Reversing the order of a description and its existence-and-uniqueness assertion
can lose licensing even though the positive update is unchanged. -/
theorem license_asymmetry :
    ∃ v : Bool → Bool → PartialTruth, Separates
      (Licensed v (.conj (.atom true) (.atom false)))
      (Licensed v (.conj (.atom false) (.atom true))) := by
  let F : Bool → Unit → Prop := fun w _ => w = true
  let G : Unit → Prop := fun _ => True
  let v : Bool → Bool → PartialTruth :=
    fun w b => if b then assertion (Unique (F w)) else presupposing (F w) G
  refine ⟨v, fun _ => True, (projection_iff _ _ _).mpr ?_, ?_⟩
  · exact fun w _ => (description_after (Unique (F w)) G (F w)).mpr id
  · intro h
    have bad := (description_before (Unique (F false)) G (F false)).mp
      ((projection_iff _ _ _).mp h false trivial)
    obtain ⟨_, eq, _⟩ := bad
    exact Bool.false_ne_true eq

end PhilLib.Language.Projection
