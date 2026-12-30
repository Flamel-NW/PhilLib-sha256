import PhilLib.Foundations.Translation
import PhilLib.Language.Descriptions

/-!
# A monadic fragment with equality and definite descriptions

Binding adds a fresh variable at none. Old variables become some x. Empty
means a sentence is closed and says nothing about the size of its domain.
The description is an abbreviation for a formula, never an individual term.
-/

namespace PhilLib.Language.Monadic

open PhilLib.Semantics

/-- Formulas with unary predicates P, equality and free variables V. -/
inductive Formula (P : Type) : Type → Type 1 where
  | pred {V} (symbol : P) (x : V) : Formula P V
  | eq {V} (x y : V) : Formula P V
  | neg {V} (p : Formula P V) : Formula P V
  | conj {V} (p q : Formula P V) : Formula P V
  | ex {V} (p : Formula P (Option V)) : Formula P V

variable {P Q V D : Type}

/-- Add the witness for a freshly bound variable to a variable assignment. -/
def extend (ρ : V → D) (d : D) : Option V → D
  | none => d
  | some x => ρ x

/-- Interpret formulas by structural recursion, with genuine identity as equality. -/
def eval (I : P → D → Prop) {V : Type} (ρ : V → D) : Formula P V → Prop
  | .pred a x => I a (ρ x)
  | .eq x y => ρ x = ρ y
  | .neg p => ¬ eval I ρ p
  | .conj p q => eval I ρ p ∧ eval I ρ q
  | .ex p => ∃ d, eval I (extend ρ d) p

/-- A sentence has no free variables. -/
abbrev Sentence (P : Type) := Formula P Empty

/-- Satisfaction by unary relations on a fixed domain, which may be empty. -/
def holds (D : Type) : Satisfaction (Sentence P) (P → D → Prop) :=
  fun I p => eval I Empty.elim p

/-- Rename predicate symbols while leaving the binding structure intact. -/
def rename (f : P → Q) {V : Type} : Formula P V → Formula Q V
  | .pred a x => .pred (f a) x
  | .eq x y => .eq x y
  | .neg p => .neg (rename f p)
  | .conj p q => .conj (rename f p) (rename f q)
  | .ex p => .ex (rename f p)

/-- A renamed formula has the original truth value in the reduct, even inside a binder. -/
theorem rename_eval (f : P → Q) (I : Q → D → Prop) (p : Formula P V) (ρ : V → D) :
    eval I ρ (rename f p) ↔ eval (I ∘ f) ρ p := by
  induction p with
  | pred | eq => exact Iff.rfl
  | neg _ ih => exact not_congr (ih ρ)
  | conj _ _ ih ik => exact and_congr (ih ρ) (ik ρ)
  | ex _ ih => exact exists_congr fun d => ih (extend ρ d)

/-- Interpretation of the original predicate vocabulary within the new one. -/
def translation (D : Type) (f : P → Q) :
    Translation (holds (P := P) D) (holds (P := Q) D) :=
  ⟨rename f, fun I => I ∘ f, fun I p => rename_eval f I p Empty.elim⟩

/-- Adding a new predicate with no further axioms is conservative. -/
theorem fresh_conservative (D : Type) (Γ : Theory (Sentence P)) :
    (translation D some).Conservative Γ ((translation D some).image Γ) := by
  apply Translation.conservative_image
  intro I
  exact ⟨fun x => x.elim (fun _ => False) I, rfl⟩

/-- The unique F is G when the flag is false, and is not G when the flag is true.
Inside the second existential, some none denotes the first bound variable. -/
def description (F G : P) (negative : Bool) : Sentence P :=
  .ex (.conj (.pred F none)
    (.conj (.neg (.ex (.conj (.pred F none) (.neg (.eq none (some none))))))
      (if negative then .neg (.pred G none) else .pred G none)))

/-- No distinct second witness is equivalent to the uniqueness clause. -/
theorem no_rival_iff (F : D → Prop) (x : D) :
    (¬ ∃ y, F y ∧ y ≠ x) ↔ ∀ y, F y → y = x :=
  ⟨fun h y hy => Classical.byContradiction fun n => h ⟨y, hy, n⟩,
    fun h ⟨y, hy, n⟩ => n (h y hy)⟩

/-- The quantified analysis recovers the library's shallow Russellian predicate. -/
theorem positive_iff (F G : P) :
    Comparison.Equivalent (fun I => holds D I (description F G false))
      (fun I => The (I F) (I G)) := by
  intro I
  change (∃ x, I F x ∧ (¬ ∃ y, I F y ∧ y ≠ x) ∧ I G x) ↔ The (I F) (I G)
  exact exists_congr fun x => and_congr_right' (and_congr_left' (no_rival_iff _ x))

/-- Negating only the final predication gives the narrow reading. -/
theorem narrow_iff (F G : P) :
    Comparison.Equivalent (fun I => holds D I (description F G true))
      (fun I => The (I F) (fun x => ¬ I G x)) := by
  intro I
  change (∃ x, I F x ∧ (¬ ∃ y, I F y ∧ y ≠ x) ∧ ¬ I G x) ↔ The (I F) (fun x => ¬ I G x)
  exact exists_congr fun x => and_congr_right' (and_congr_left' (no_rival_iff _ x))

/-- With classical semantics, the two negations agree exactly in interpretations
where there is a unique bearer. -/
theorem scope_iff (F G : P) :
    Comparison.Equivalent
      (fun I => holds D I (.neg (description F G false)) ↔ holds D I (description F G true))
      (fun I => Unique (I F)) := by
  intro I
  have a := positive_iff (D := D) F G I
  have b := narrow_iff (D := D) F G I
  exact (iff_congr (not_congr a) b).trans (negation_agreement (I G) (I F))

/-- A negative predication entails wide negation. On an inhabited domain with
two predicate letters the converse fails, and the narrow reading is realizable. -/
theorem narrow_strict (D : Type) [Nonempty D] :
    Comparison.Strict (fun I => holds D I (description true false true))
      (fun I => holds D I (.neg (description true false false))) := by
  obtain ⟨d⟩ := (inferInstance : Nonempty D)
  let I : Bool → D → Prop := fun b x => b = true ∧ x = d
  refine ⟨fun J h k => (presupposing (J true) (J false)).disjoint
    ⟨(positive_iff _ _ J).mp k, (narrow_iff _ _ J).mp h⟩, ?_, I, ?_⟩
  · let J : Bool → D → Prop := fun _ _ => False
    exact ⟨J, fun h => (Exists.choose_spec ((positive_iff _ _ J).mp h)).1,
      fun h => (Exists.choose_spec ((narrow_iff _ _ J).mp h)).1⟩
  · exact (narrow_iff _ _ _).mpr ⟨d, ⟨rfl, rfl⟩, fun _ h => h.2, fun h => Bool.false_ne_true h.1⟩

end PhilLib.Language.Monadic
