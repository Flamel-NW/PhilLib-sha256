import PhilLib.Logic.Comparison

/-!
# Theories, models and deductions

The sentence and model types are parameters. Restrictions on admissible models
can be part of the model type. A derivation relation is specified separately.
See docs/Semantics.md for the distinction between local and global satisfaction.
-/

namespace PhilLib.Semantics

universe u v
variable {S : Type u} {M : Type v}

/-- A theory specifies which sentences count as premises. -/
abbrev Theory (S : Type u) := S → Prop

/-- A satisfaction relation can use a pointed model or a whole structure. -/
abbrev Satisfaction (S : Type u) (M : Type v) := M → S → Prop

/-- A judgment indexed by a premise set and a conclusion. -/
abbrev Calculus (S : Type u) := Theory S → S → Prop

/-- Every chosen premise holds in this model. -/
def Models (sat : Satisfaction S M) (Γ : Theory S) (m : M) :=
  ∀ p, Γ p → sat m p

/-- The theory has a model of the specified kind. -/
def Satisfiable (sat : Satisfaction S M) (Γ : Theory S) := ∃ m, Models sat Γ m

/-- All models satisfying the premises satisfy the conclusion. -/
def Consequence (sat : Satisfaction S M) (Γ : Theory S) (p : S) :=
  ∀ m, Models sat Γ m → sat m p

/-- One model satisfies the premises and falsifies the conclusion. -/
def Countermodel (sat : Satisfaction S M) (Γ : Theory S) (p : S) :=
  ∃ m, Models sat Γ m ∧ ¬ sat m p

/-- Derivability from a theory implies semantic consequence in this class. -/
def Sound (sat : Satisfaction S M) (d : Calculus S) :=
  ∀ Γ p, d Γ p → Consequence sat Γ p

/-- Semantic consequence in this class implies derivability from the given premises. -/
def Complete (sat : Satisfaction S M) (d : Calculus S) :=
  ∀ Γ p, Consequence sat Γ p → d Γ p

/-- Every derivation available in the first calculus is available in the second. -/
def Extends (d e : Calculus S) := ∀ Γ p, d Γ p → e Γ p

/-- Adding a single sentence as a further assumption. -/
def assume (Γ : Theory S) (p : S) : Theory S := fun q => Γ q ∨ q = p

variable {sat : Satisfaction S M} {Γ Δ : Theory S} {p q : S}

/-- A premise is a semantic consequence of its theory. -/
theorem premise (h : Γ p) : Consequence sat Γ p := fun _ m => m p h

/-- A conclusion follows just when its entire truth region includes the premise models. -/
theorem consequence_iff :
    Consequence sat Γ p ↔ Comparison.Implies (Models sat Γ) (fun m => sat m p) := Iff.rfl

/-- Entailment fails exactly when a countermodel exists, classically. -/
theorem not_consequence_iff : ¬ Consequence sat Γ p ↔ Countermodel sat Γ p :=
  Comparison.not_implies_iff

/-- Theory strength reverses inclusion between classes of models. -/
theorem entails_theory_iff :
    (∀ p, Δ p → Consequence sat Γ p) ↔ Comparison.Implies (Models sat Γ) (Models sat Δ) :=
  ⟨fun h m hm p hp => h p hp m hm, fun h p hp m hm => h m hm p hp⟩

/-- Extensional equivalence of model classes means mutual semantic entailment. -/
theorem mutual_iff :
    Comparison.Equivalent (Models sat Γ) (Models sat Δ) ↔
      (∀ p, Δ p → Consequence sat Γ p) ∧ (∀ p, Γ p → Consequence sat Δ p) := by
  rw [Comparison.equivalent_iff, entails_theory_iff, entails_theory_iff]

/-- Weakening retains consequences when assumptions are added. -/
theorem weaken (inc : ∀ a, Γ a → Δ a) (h : Consequence sat Γ p) :
    Consequence sat Δ p := fun m d => h m (fun a g => d a (inc a g))

/-- A model satisfies the extended theory exactly when it also satisfies the new premise. -/
theorem models_assume (m : M) :
    Models sat (assume Γ p) m ↔ Models sat Γ m ∧ sat m p := by
  constructor
  · exact fun h => ⟨fun a g => h a (.inl g), h p (.inr rfl)⟩
  · rintro ⟨g, hp⟩ a (ha | rfl)
    · exact g a ha
    · exact hp

/-- Cut removes a premise already entailed by the remaining assumptions. -/
theorem cut (hp : Consequence sat Γ p) (hq : Consequence sat (assume Γ p) q) :
    Consequence sat Γ q := fun m h => hq m ((models_assume m).mpr ⟨h, hp m h⟩)

/-- An empty model class makes every semantic consequence vacuous. -/
theorem vacuous (h : ¬ Satisfiable sat Γ) (p : S) :
    Consequence sat Γ p := fun m hm => (h ⟨m, hm⟩).elim

/-- Realizability and a countermodel to the converse are independent obligations
when claiming strict implication between theories. -/
theorem strict_iff :
    Comparison.Strict (Models sat Γ) (Models sat Δ) ↔
      (∀ p, Δ p → Consequence sat Γ p) ∧
      Comparison.Separates (Models sat Δ) (Models sat Γ) ∧ Satisfiable sat Γ := by
  rw [entails_theory_iff]
  exact ⟨fun h => ⟨h.forward, h.converseFails, h.witness⟩,
    fun h => ⟨h.1, h.2.1, h.2.2⟩⟩

/-- Countermodels refute derivability in every sound calculus. -/
theorem Sound.refute {d : Calculus S} (h : Sound sat d) (c : Countermodel sat Γ p) :
    ¬ d Γ p := fun proof => not_consequence_iff.mpr c (h _ _ proof)

/-- Soundness of one calculus and completeness of another give inclusion of judgments. -/
theorem Extends.of_correct {d e : Calculus S} (hs : Sound sat d) (hc : Complete sat e) :
    Extends d e := fun g a h => hc g a (hs g a h)

end PhilLib.Semantics
