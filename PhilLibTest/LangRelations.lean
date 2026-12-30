import PhilLib.Language.Externalism
import PhilLib.Language.ProjectionSyntax
import PhilLib.Language.Transmission

/-! Regression tests for the two semantic dimensions and the limits of each bridge. -/

namespace PhilLibTest.LangRelations

open PhilLib Language Comparison

section Context

open Language.Character

-- A single context leaves a second circumstance unrepresented.
example : ¬ Implies (restrict Constant (AtUse (fun _ : Unit => true)))
    (restrict Constant Everywhere) := by
  intro h
  obtain ⟨_, bad⟩ := (coverage_iff () _).mp h false
  exact Bool.false_ne_true bad.symm

-- An empty set of contexts makes the comparison vacuous even without coverage.
example (a : Empty → Bool) :
    Equivalent (restrict Constant (AtUse a)) (restrict Constant Everywhere) :=
  fun _ => ⟨fun _ c => c.elim, fun _ c => c.elim⟩

-- Varying the agent changes the content without compromising rigidity.
example : RigidAtUse (speaker (W := Bool) (id : Bool → Bool)) ∧
    ¬ Constant (speaker (W := Bool) (id : Bool → Bool)) :=
  ⟨direct_rigid _ (fun c => ⟨c, rfl⟩),
    fun h => Bool.false_ne_true ((speaker_constant _).mp h false true)⟩

end Context

section Meaning

open Language.Externalism

-- A fixed environment code cannot account for all observed variation in meaning.
example : Variation (pair id id) ∧ ¬ Across (fun _ => ()) (pair id id) ∧
    ¬ Joint (fun _ => ()) (pair id id) := by
  refine ⟨⟨false, true, rfl, Bool.false_ne_true⟩, ?_,
    fun h => Bool.false_ne_true (h false true rfl)⟩
  rintro ⟨_, _, _, ne, _⟩
  exact ne rfl

-- A common intension can yield distinct extensions at different circumstances.
example : Internal (lexical (fun _ => ()) id (fun _ => .description Description.varies)) ∧
    ¬ Fixes (lexical (fun _ => ()) id (fun _ => .description Description.varies)) :=
  ⟨fun _ _ _ => rfl, fun h => Bool.false_ne_true (h false true rfl)⟩

-- The restricted carrier itself must have witnesses on both sides.
example : Incomparable (restrict Fixes (Internal (X := Bool) (I := Unit) (M := Bool) (E := Bool)))
    (restrict Fixes Twins) := twin_conflict.incomparable

end Meaning

section Names

open Language.Transmission

-- Two dubbings of distinct objects feed into one borrowing use.
example : ∃ h : History (Option Bool) Bool, Rooted h ∧ ¬ ∃ r, Local h r := by
  let h : History (Option Bool) Bool :=
    ⟨fun x d => x = some d, fun x y => x ≠ none ∧ y = none⟩
  have origin (d : Bool) : Origin h none d :=
    .pass (x := some d) (.start rfl) ⟨by simp, rfl⟩
  have root : Rooted h := by
    rintro (_ | b)
    · exact ⟨false, origin false⟩
    · exact ⟨b, .start rfl⟩
  refine ⟨h, root, ?_⟩
  intro hr
  exact Bool.false_ne_true ((realization_iff ⟨h, root⟩).mp hr none _ _ (origin false) (origin true))

-- A rooted relay can carry the right referent despite an uninformative description.
example : Separates (Local relay) (Identifies (fun _ _ => True)) := by
  refine ⟨fun _ => false, ⟨fun _ _ h => h.2.symm, fun _ _ _ => rfl⟩, ?_⟩
  exact fun k => Bool.false_ne_true ((k true).2 true trivial).symm

end Names

section Triggers

open Language.Projection

-- A failed uniqueness requirement is filtered only when it follows the false assertion.
example (G : Unit → Prop) :
    Forward (assertion False, presupposing (fun _ => False) G) ∧
      ¬ Forward (presupposing (fun _ => False) G, assertion False) := by
  refine ⟨(description_after _ _ _).mpr False.elim, ?_⟩
  intro h
  obtain ⟨_, bad, _⟩ := (description_before _ _ _).mp h
  exact bad

-- A gap followed by a false assertion distinguishes the forward and strong tests.
example : ¬ Forward (missing, assertion False) ∧ Settled (missing, assertion False) :=
  ⟨fun h => ((middle_iff _).mp h).1.elim id id, .inr (.inr id)⟩

-- Every trigger is vacuously satisfied in an empty context, at arbitrary depth.
example (v : Bool → Bool → PartialTruth) (p : Formula Bool) :
    Licensed v p (fun _ => False) :=
  (projection_iff v p _).mpr (fun _ h => h.elim)

-- Check simultaneous replacement in an assertion and its double negation.
example (v : Bool → PartialTruth) (p q : Formula Bool) (h : eval v p = eval v q) :
    (eval v (.conj p (.neg (.neg p)))).positive ↔
      (eval v (.conj q (.neg (.neg q)))).positive :=
  (substitution_iff v (p, q)).mpr h (.conj (.atom none) (.neg (.neg (.atom none))))

end Triggers

end PhilLibTest.LangRelations
