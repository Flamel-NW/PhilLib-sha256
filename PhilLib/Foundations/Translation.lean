import PhilLib.Foundations.Semantics

/-!
# Translating theories

A sentence map goes forward and a model reduct goes backward. Their satisfaction
law controls the direction of transport. See docs/Semantics.md for what is
assumed when extra target axioms are present.
-/

namespace PhilLib.Semantics

universe u v w x y z
variable {S : Type u} {M : Type v} {T : Type w} {N : Type x} {U : Type y} {O : Type z}
variable {s : Satisfaction S M} {t : Satisfaction T N} {r : Satisfaction U O}

/-- An interpretation of sentences with a compatible reduct on models. -/
structure Translation (s : Satisfaction S M) (t : Satisfaction T N) where
  sentence : S → T
  reduct : N → M
  truth : ∀ n p, t n (sentence p) ↔ s (reduct n) p

namespace Translation

/-- The identity changes neither formulas nor models. -/
def identity (s : Satisfaction S M) : Translation s s := ⟨id, id, fun _ _ => Iff.rfl⟩

/-- Compose interpretations in sentence order and take reducts in reverse. -/
def thenTranslate (f : Translation s t) (g : Translation t r) : Translation s r where
  sentence p := g.sentence (f.sentence p)
  reduct o := f.reduct (g.reduct o)
  truth o p := (g.truth o _).trans (f.truth _ p)

variable (f : Translation s t) {Γ : Theory S} {Δ : Theory T} {Ξ : Theory U} {p : S}

/-- The direct image of a set of assumptions in the target language. -/
def image (Γ : Theory S) : Theory T := fun q => ∃ a, Γ a ∧ f.sentence a = q

/-- Reducts of target models respect every source assumption. -/
def Interprets (Γ : Theory S) (Δ : Theory T) :=
  ∀ n, Models t Δ n → Models s Γ (f.reduct n)

/-- Every source model has an expansion satisfying the target theory. -/
def Expands (Γ : Theory S) (Δ : Theory T) :=
  ∀ m, Models s Γ m → ∃ n, Models t Δ n ∧ f.reduct n = m

/-- The target theory preserves and reflects all source-language consequences. -/
def Conservative (Γ : Theory S) (Δ : Theory T) :=
  ∀ a, Consequence s Γ a ↔ Consequence t Δ (f.sentence a)

/-- Proof-theoretic preservation and reflection for two specified calculi. -/
def ProofConservative (d : Calculus S) (e : Calculus T) (Γ : Theory S) (Δ : Theory T) :=
  ∀ a, d Γ a ↔ e Δ (f.sentence a)

/-- Satisfying all translated premises is equivalent to satisfying the originals on the reduct. -/
theorem models_image (n : N) :
    Models t (f.image Γ) n ↔ Models s Γ (f.reduct n) := by
  constructor
  · exact fun h a ha => (f.truth n a).mp (h _ ⟨a, ha, rfl⟩)
  · rintro h _ ⟨a, ha, rfl⟩
    exact (f.truth n a).mpr (h a ha)

/-- The direct image always interprets the original theory. -/
theorem image_interprets (Γ : Theory S) : f.Interprets Γ (f.image Γ) :=
  fun n => (f.models_image n).mp

/-- A target interprets the source exactly when every translated source axiom
follows in the target. Literal occurrence among the premises is optional. -/
theorem interprets_iff :
    f.Interprets Γ Δ ↔ ∀ a, Γ a → Consequence t Δ (f.sentence a) :=
  ⟨fun h a ha n hn => (f.truth n a).mpr (h n hn a ha),
    fun h n hn a ha => (f.truth n a).mp (h a ha n hn)⟩

/-- Interpretations compose even with additional target axioms. -/
theorem compose_interprets (g : Translation t r)
    (h : f.Interprets Γ Δ) (k : g.Interprets Δ Ξ) : (f.thenTranslate g).Interprets Γ Ξ :=
  fun o ho => h _ (k o ho)

/-- A target witness yields a source witness by reduct. -/
theorem relative_satisfiability (h : f.Interprets Γ Δ) :
    Satisfiable t Δ → Satisfiable s Γ :=
  fun ⟨n, hn⟩ => ⟨f.reduct n, h n hn⟩

/-- Consequence goes forward by taking reducts of arbitrary target models. -/
theorem preserve (h : f.Interprets Γ Δ) (c : Consequence s Γ p) :
    Consequence t Δ (f.sentence p) :=
  fun n hn => (f.truth n p).mpr (c _ (h n hn))

/-- To transfer a source countermodel to the target one needs an expansion of it. -/
theorem expand_countermodel (h : f.Expands Γ Δ) (c : Countermodel s Γ p) :
    Countermodel t Δ (f.sentence p) := by
  obtain ⟨m, hm, no⟩ := c
  obtain ⟨n, hn, rfl⟩ := h m hm
  exact ⟨n, hn, fun k => no ((f.truth n p).mp k)⟩

/-- Model expansion reflects target consequences back into the source language. -/
theorem reflect (h : f.Expands Γ Δ) (c : Consequence t Δ (f.sentence p)) :
    Consequence s Γ p := by
  intro m hm
  obtain ⟨n, hn, rfl⟩ := h m hm
  exact (f.truth n p).mp (c n hn)

/-- Interpretation plus expansion suffices for semantic conservativity. -/
theorem conservative_of_expansions (h : f.Interprets Γ Δ) (e : f.Expands Γ Δ) :
    f.Conservative Γ Δ := fun _ => ⟨f.preserve h, f.reflect e⟩

/-- Surjectivity of the reduct suffices when the target has just the translated axioms. -/
theorem conservative_image (onto : ∀ m, ∃ n, f.reduct n = m) (Γ : Theory S) :
    f.Conservative Γ (f.image Γ) := by
  apply f.conservative_of_expansions (f.image_interprets Γ)
  intro m hm
  obtain ⟨n, rfl⟩ := onto m
  exact ⟨n, (f.models_image n).mpr hm, rfl⟩

/-- A chain of conservative translations is conservative for the original language. -/
theorem compose_conservative (g : Translation t r) (h : f.Conservative Γ Δ)
    (k : g.Conservative Δ Ξ) : (f.thenTranslate g).Conservative Γ Ξ :=
  fun a => (h a).trans (k (f.sentence a))

/-- Passing to derivability requires hypotheses about both calculi. -/
theorem proof_conservative {d : Calculus S} {e : Calculus T}
    (h : f.Conservative Γ Δ) (sd : Sound s d) (cd : Complete s d)
    (se : Sound t e) (ce : Complete t e) : f.ProofConservative d e Γ Δ :=
  fun a => ⟨fun k => ce _ _ ((h a).mp (sd _ _ k)), fun k => cd _ _ ((h a).mpr (se _ _ k))⟩

end Translation
end PhilLib.Semantics
