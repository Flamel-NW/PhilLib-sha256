import PhilLib.Foundations.Semantics
import PhilLib.Logic.Comparison

/-!
# Formal games, consistency and interpretation

The rules of a game and the assessment of the game are distinct.
A small signed language illustrates those distinctions without any
identification of consistency with truth in an intended interpretation.
-/

namespace PhilLib.FormalGame
open Comparison Semantics

variable {S M A : Type}

/-- Consistency relative to a designated absurdity token. -/
def Consistent (d : Calculus S) (bot : S) (Γ : Theory S) := ¬ d Γ bot

/-- A theory leaves at least one expression underivable. -/
def Nontrivial (d : Calculus S) (Γ : Theory S) := ∃ p, ¬ d Γ p

/-- A production of absurdity licenses every token. -/
def Explosive (d : Calculus S) (bot : S) := ∀ Γ, d Γ bot → ∀ p, d Γ p

/-- Exactly for explosive games is avoidance of absurdity equivalent to
leaving some token underivable, uniformly over initial positions. -/
theorem explosion_iff (bot : S) :
    Equivalent (fun d => Equivalent (Consistent d bot) (Nontrivial d))
      (fun d => Explosive d bot) := by
  intro d
  constructor
  · intro e Γ h p
    exact Classical.byContradiction fun k => (e Γ).mpr ⟨p,k⟩ h
  · intro h Γ
    exact ⟨fun a => ⟨bot,a⟩,fun ⟨p,g⟩ a => g (h Γ a p)⟩

/-- Any interpreted model witnesses consistency given soundness and a
uniformly false absurdity. -/
theorem model_consistent {sat : Satisfaction S M} {d : Calculus S} {bot : S}
    (h : Sound sat d) (e : ∀ m, ¬ sat m bot) :
    Implies (Satisfiable sat) (Consistent d bot) :=
  fun _ ⟨m,k⟩ a => e m (h _ _ a m k)

/-- The converse for all theories is equivalent to completeness at
absurdity alone. -/
theorem refutation_iff (sat : Satisfaction S M) (bot : S) (e : ∀ m, ¬ sat m bot) :
    Equivalent (fun d => Implies (Consistent d bot) (Satisfiable sat))
      (fun d => ∀ Γ, Consequence sat Γ bot → d Γ bot) := by
  intro d
  constructor
  · intro h Γ c
    apply Classical.byContradiction
    intro k
    obtain ⟨m,f⟩ := h Γ k
    exact e m (c m f)
  · intro h Γ k
    exact Classical.byContradiction fun g =>
      k (h Γ fun m a => (g ⟨m,a⟩).elim)

/-- A token either makes a signed claim about one letter or signals absurdity. -/
inductive Token (A : Type) where
  | sign (a : A) (b : Bool)
  | bot

/-- A signed token is correct when the value of its letter matches its sign. -/
def reads (v : A → Bool) : Token A → Prop
  | .sign a b => v a = b
  | .bot => False

/-- Generate tokens by copying, clashing opposite signs and exploding. -/
inductive Play (Γ : Theory (Token A)) : Token A → Prop where
  | given {p} : Γ p → Play Γ p
  | clash {a} : Play Γ (.sign a true) → Play Γ (.sign a false) → Play Γ .bot
  | out {p} : Play Γ .bot → Play Γ p

/-- Every rule preserves truth in every assignment. -/
theorem play_sound : Sound (reads (A := A)) Play := by
  intro Γ p h v f
  induction h with
  | given g => exact f _ g
  | clash _ _ ih ik => exact Bool.false_ne_true (ik.symm.trans ih)
  | out _ ih => exact False.elim ih

/-- With no derivation of absurdity, assigning truth to precisely the
letters whose positive sign is present produces a model. -/
theorem play_iff :
    Equivalent (Consistent (Play (A := A)) .bot) (Satisfiable reads) := by
  classical
  intro Γ
  refine ⟨?_,model_consistent play_sound (fun _ => id) Γ⟩
  intro h
  refine ⟨fun a => decide (Γ (.sign a true)),?_⟩
  intro p g
  cases p with
  | bot => exact (h (.given g)).elim
  | sign a b =>
    cases b with
    | true => exact decide_eq_true g
    | false => exact decide_eq_false fun k => h (.clash (.given k) (.given g))

/-- An intended assignment rules out some consistent initial positions. -/
theorem intended_strict (a : A) :
    Strict (fun Γ => Models reads Γ (fun _ : A => false))
      (Consistent Play .bot) := by
  refine ⟨fun Γ h => (play_iff Γ).mpr ⟨_,h⟩,
    ⟨fun p => p = .sign a true, (play_iff _).mpr ⟨fun _ => true,?_⟩,?_⟩,
    fun _ => False, fun _ h => h.elim⟩
  · rintro p rfl
    exact rfl
  · exact fun f => Bool.false_ne_true (f _ rfl)

/-- Adding clash and explosion to a copying game can destroy consistency.
Copying alone leaves a contradictory pair of premises unrefuted. -/
theorem rules_strict (a : A) :
    Strict (Consistent (Play (A := A)) .bot) (Consistent (fun Γ => Γ) .bot) := by
  refine ⟨fun _ h g => h (.given g),
    ⟨fun p => p = .sign a true ∨ p = .sign a false,?_,?_⟩,
    fun _ => False,(play_iff _).mpr ⟨fun _ => false,fun _ h => h.elim⟩⟩
  · simp [Consistent]
  · exact fun h => h (.clash (a := a) (.given (.inl rfl)) (.given (.inr rfl)))

end PhilLib.FormalGame
