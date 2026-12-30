import PhilLib.Language.RevisionTruth
import PhilLib.Logic.Determination
import PhilLib.Foundations.Translation

/-!
# A typed truth definition

An object sentence serves as its own name at the next level. The metalanguage
has a separate sort of atoms for truth ascriptions. They can take names only of
object sentences. The tests concern semantic adequacy, not arithmetization.
-/

namespace PhilLib.Language.Tarski

open ManyValued Comparison Semantics TruthConditions FixedPointTruth RevisionTruth

variable {A : Type}

/-- The next level adds truth ascriptions about the previous level. -/
abbrev Meta (A : Type) := Sentence A (Formula A)

/-- Embed object syntax without adding any truth ascriptions. -/
def copy : Formula A → Meta A
  | .atom a => .atom (.inl a)
  | .neg p => .neg (copy p)
  | .conj p q => .conj (copy p) (copy q)
  | .disj p q => .disj (copy p) (copy q)

/-- A translation of the object sentence is the text associated with its name. -/
def typed (v : A → Prop) : Scheme A (Formula A) := ⟨v, copy⟩

/-- Changing the interpretation of the truth predicate cannot affect copied sentences. -/
theorem copy_truth (v : A → Prop) (h : Formula A → Prop) (p : Formula A) :
    satisfies (Sum.elim v h) (copy p) ↔ satisfies v p := by
  induction p with
  | atom => exact Iff.rfl
  | neg _ ih => exact not_congr ih
  | conj _ _ ih ik => exact and_congr ih ik
  | disj _ _ ih ik => exact or_congr ih ik

/-- A semantic version of Convention T, testing every named object sentence. -/
def Adequate (v : A → Prop) (h : Formula A → Prop) :=
  ∀ p, satisfies (Sum.elim v h) (says p) ↔ satisfies (Sum.elim v h) (copy p)

/-- A candidate passes the whole schema precisely when it is the recursive truth set. -/
theorem adequate_iff (v : A → Prop) :
    Equivalent (Adequate v) (fun h => h = satisfies v) := by
  intro h
  constructor
  · exact fun e => Predication.predicate_eq_iff.mpr fun p => (e p).trans (copy_truth v h p)
  · rintro rfl
    exact fun p => (copy_truth v _ p).symm

/-- Disquotation in the canonical interpretation. -/
theorem disquote (v : A → Prop) (p : Formula A) :
    satisfies (Sum.elim v (satisfies v)) (says p) ↔
    satisfies (Sum.elim v (satisfies v)) (copy p) :=
  (adequate_iff v _).mpr rfl p

/-- Matching atomic truth and respecting the recursive clauses are jointly
necessary and sufficient for the semantic adequacy test. -/
theorem clauses_iff (v : A → Prop) :
    Equivalent (Adequate v) (fun h => Recursive h ∧ ∀ a, h (.atom a) ↔ v a) := by
  apply (adequate_iff v).trans
  intro h
  constructor
  · rintro rfl
    exact ⟨⟨fun _ => Iff.rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl⟩, fun _ => Iff.rfl⟩
  · rintro ⟨r, e⟩
    exact ((recursive_iff h).mp r).trans
      (congrArg satisfies (funext fun a => propext (e a)))

/-- Testing only atomic names fails to constrain the interpretation of a negation. -/
theorem atomic_strict (a : A) (v : A → Prop) :
    Strict (Adequate v) (fun h => ∀ b, h (.atom b) ↔ v b) := by
  refine ⟨fun h ok => ((clauses_iff v h).mp ok).2, ?_, satisfies v,
    (adequate_iff _ _).mpr rfl⟩
  let h : Formula A → Prop := fun p => match p with
    | .atom b => v b
    | _ => v a
  refine ⟨h, fun _ => Iff.rfl, fun ok => ?_⟩
  have e : v a ↔ ¬ v a := Iff.of_eq (congrFun ((adequate_iff v h).mp ok) (.neg (.atom a)))
  have n := fun x => e.mp x x
  exact n (e.mpr n)

/-- One level of typed truth with the canonical admissible interpretations. -/
def hierarchy (A : Type) :
    Translation (satisfies (A := A))
      (fun (v : A → Prop) (p : Meta A) => satisfies (Sum.elim v (satisfies v)) p) :=
  ⟨copy, id, fun v p => copy_truth v _ p⟩

/-- Adding the typed truth predicate preserves and reflects old-language consequence. -/
theorem conservative (Γ : Theory (Formula A)) :
    (hierarchy A).Conservative Γ ((hierarchy A).image Γ) := by
  apply Translation.conservative_image
  exact fun v => ⟨v, rfl⟩

/-- Classical revision obtains the Tarskian verdict after one step from every hypothesis. -/
theorem revision_one (v : A → Prop) (h : Formula A → Prop) :
    revise (typed v) h = satisfies v :=
  Predication.predicate_eq_iff.mpr (copy_truth v h)

/-- Partial evaluation of copied formulas ignores even gappy or inconsistent hypotheses. -/
theorem partial_copy (v : A → Prop) (h : Formula A → Value) (p : Formula A) :
    eval (input (typed v) h) (copy p) = eval (crisp ∘ v) p := by
  induction p with
  | atom => rfl
  | neg _ ih => simp only [copy, eval, ih]
  | conj _ _ ih ik | disj _ _ ih ik => simp only [copy, eval, ih, ik]

/-- The typed system has exactly one fixed point, even among arbitrary support pairs. -/
theorem unique_fixed (v : A → Prop) :
    Equivalent (Transparent (typed v)) (fun h => h = crisp ∘ satisfies v) := by
  intro h
  have e (p : Formula A) := (partial_copy v h p).trans (classical_eval v p)
  exact ⟨fun a => funext fun p => (a p).symm.trans (e p),
    fun a p => (e p).trans (congrFun a.symm p)⟩

/-- The least fixed point recovers the entire classical truth set on this fragment. -/
theorem least_typed (v : A → Prop) :
    least (typed v) = crisp ∘ satisfies v :=
  (unique_fixed v _).mp (transparent_least _)

end PhilLib.Language.Tarski
