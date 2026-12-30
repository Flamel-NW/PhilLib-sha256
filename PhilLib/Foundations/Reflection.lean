import PhilLib.Foundations.Translation

/-!
# When reflection of consequences forces model expansion

Countermodel transfer for each individual conclusion need not lift a
specified model. The two tests coincide when the language can isolate
a model by a sentence false there and true everywhere else.
-/
namespace PhilLib.Semantics.Translation
open Comparison
universe u v w x
variable {S : Type u} {M : Type v} {T : Type w} {N : Type x}
variable {s : Satisfaction S M} {t : Satisfaction T N}

/-- Every premise model is the sole counterexample to some sentence
among those models. This is stronger than pairwise distinguishability. -/
def Isolates (sat : Satisfaction S M) (Γ : Theory S) :=
  ∀ m, Models sat Γ m → ∃ p, ¬ sat m p ∧ ∀ a, Models sat Γ a → ¬ sat a p → a = m

/-- Under the satisfaction condition, conservativity is exactly interpretation
plus transfer of the existence of countermodels, one conclusion at a time. -/
theorem conservative_iff (Γ : Theory S) (Δ : Theory T) :
    Equivalent (fun f : Translation s t => f.Conservative Γ Δ)
      (fun f => f.Interprets Γ Δ ∧
        ∀ p, Countermodel s Γ p → Countermodel t Δ (f.sentence p)) := by
  intro f
  constructor
  · intro h
    refine ⟨f.interprets_iff.mpr (fun p a => (h p).mp (premise a)),?_⟩
    exact fun p c => not_consequence_iff.mp fun e => not_consequence_iff.mpr c ((h p).mpr e)
  · rintro ⟨i,c⟩ p
    exact ⟨f.preserve i,fun a => Classical.byContradiction fun n =>
      not_consequence_iff.mpr (c p (not_consequence_iff.mp n)) a⟩

/-- A separating sentence forces any translated counterexample to reduce
to the specified source model. -/
theorem expansion_iff {Γ : Theory S} (h : Isolates s Γ) (Δ : Theory T) :
    Equivalent (fun f : Translation s t => f.Conservative Γ Δ)
      (fun f => f.Interprets Γ Δ ∧ f.Expands Γ Δ) := by
  intro f
  refine ⟨fun a => ?_,fun a => f.conservative_of_expansions a.1 a.2⟩
  obtain ⟨i,c⟩ := (conservative_iff Γ Δ f).mp a
  refine ⟨i,fun m b => ?_⟩
  obtain ⟨p,e,d⟩ := h m b
  obtain ⟨n,r,u⟩ := c p ⟨m,b,e⟩
  exact ⟨n,r,d _ (i _ r) (fun g => u ((f.truth n p).mpr g))⟩

/-- Two letters with three models. The third model satisfies both. -/
def twoLetters : Satisfaction Bool (Option Bool)
  | some b, p => b = p
  | none, _ => True

/-- The original letters already distinguish any two different models. -/
theorem distinguish {m n : Option Bool}
    (e : ∀ p, twoLetters m p ↔ twoLetters n p) : m = n := by
  cases m with
  | none =>
    cases n with
    | none => rfl
    | some b => cases b <;> first
      | exact (Bool.false_ne_true ((e true).mp trivial)).elim
      | exact (Bool.false_ne_true ((e false).mp trivial).symm).elim
  | some a =>
    cases n with
    | none => cases a <;> first
      | exact (Bool.false_ne_true ((e true).mpr trivial)).elim
      | exact (Bool.false_ne_true ((e false).mpr trivial).symm).elim
    | some b => exact congrArg some ((e b).mpr rfl)

/-- Add a sentence saying that just one letter holds. -/
def enriched : Satisfaction (Option Bool) (Option Bool)
  | m, some p => twoLetters m p
  | m, none => m ≠ none

/-- The extension leaves the old letters and the underlying models unchanged. -/
def embed : Translation twoLetters enriched := ⟨some,id,fun _ _ => Iff.rfl⟩

/-- Requiring the extra sentence removes the all-true model, yet adds no
old-language consequence. The empty target theory realizes both tests. -/
theorem expansion_strict :
    Strict (embed.Expands (fun _ => False)) (embed.Conservative (fun _ => False)) := by
  have ok (Δ : Theory (Option Bool)) : embed.Interprets (fun _ => False) Δ :=
    fun _ _ _ a => a.elim
  refine ⟨fun _ => embed.conservative_of_expansions (ok _),
    ⟨fun p => p = none,?_,?_⟩, ⟨fun _ => False,fun m _ => ⟨m,fun _ a => a.elim,rfl⟩⟩⟩
  · intro p
    refine ⟨embed.preserve (ok _),fun h => ?_⟩
    have bad : (!p) = p := h (some (!p)) (by rintro _ rfl; exact nofun)
    cases p <;> contradiction
  · intro h
    obtain ⟨m,a,b⟩ := h none (fun _ e => e.elim)
    exact a none rfl b

end PhilLib.Semantics.Translation
