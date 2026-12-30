import PhilLib.Epistemology.Closure
import PhilLib.Language.Externalism
import PhilLib.Logic.MinimalConflict

/-!
# Externalism and armchair knowledge

The McKinsey argument uses two claims about what a subject can know without
further empirical investigation. A relation between content and environment
does not itself assert that the subject can know this relation in that way.
The model records admissible propositions, leaving warrant transmission open.
-/

namespace PhilLib.Armchair

open Comparison Epistemology Language.Externalism

variable {W I M E : Type}

/-- One actual case, a thought attribution, an environmental condition and
the propositions available to the subject from the armchair. -/
structure Case (W : Type) where
  actual : W
  thought : Intension W
  environment : Intension W
  available : Analysis W

/-- Both claims are actually true and all available propositions are true. -/
def Background (m : Case W) :=
  m.thought m.actual ∧ m.environment m.actual ∧ ∀ p, m.available p → p m.actual

/-- The specific thought attribution is available. -/
def Self (m : Case W) := m.available m.thought

/-- The conditional linking this thought to the environment is available. -/
def Link (m : Case W) := m.available (fun x => m.thought x → m.environment x)

/-- Establishing the environmental condition requires going beyond the armchair. -/
def Empirical (m : Case W) := ¬ m.available m.environment

/-- The available propositions are closed under modus ponens. -/
def Deduction (m : Case W) := Closed m.available

/-- The two available premises yield the environmental conclusion under closure. -/
theorem reductio :
    Implies (restrict Deduction (fun m : Case W => Self m ∧ Link m))
      (restrict Deduction (fun m => ¬ Empirical m)) :=
  fun m h n => n (m.property _ _ h.1 h.2)

/-- A fixed thought content and its extension at a selected use. Identifying
thought contents with lexical meanings here is a modeling assumption. -/
def atUse (p : Profile W I M E) (w : W) (a : Analysis W) : Case W :=
  ⟨w, fun u => p.meaning w = p.meaning u, fun u => p.extension w = p.extension u, a⟩

/-- The semantic determination principle says precisely that every use
supports the corresponding pointwise conditional. -/
theorem fixes_iff (a : Analysis W) :
    Equivalent (Fixes (X := W) (I := I) (M := M) (E := E))
      (fun p => ∀ w, Entails (atUse p w a).thought (atUse p w a).environment) :=
  fun _ => Iff.rfl

/-- At a relational box all globally true conditionals are available.
The same semantic link therefore has an epistemic consequence under this extra idealization. -/
theorem box_link (R : Relation W) :
    Implies (Fixes (X := W) (I := I) (M := M) (E := E))
      (fun p => ∀ w, Link (atUse p w (fun q => Box R q w))) :=
  fun _ h w => necessitate R (h w) w

/-- Narrow duplicates with three contents. Two uses share an extension
and the third has a distinct extension. -/
def split : Profile (Option Bool) Unit (Option Bool) Bool :=
  ⟨fun _ => (), id, fun x => x.getD false⟩

/-- A selective analysis can register a content without registering every
valid conditional about it. This witness tests closure alone. -/
def selective : Analysis (Option Bool) := fun p => p = (fun x => none = x)

/-- Even with semantic determination, variation among duplicates and closure,
knowledge of the specific conditional is extra. Here the analysis has no rule
making all validities available. -/
theorem selective_case :
    Fixes split ∧ Twins split ∧ Background (atUse split none selective) ∧
    Deduction (atUse split none selective) ∧ Self (atUse split none selective) ∧
    Empirical (atUse split none selective) ∧ ¬ Link (atUse split none selective) := by
  refine ⟨fun _ _ e => congrArg split.extension e, ⟨none, some true, rfl, Bool.false_ne_true⟩,
    ⟨rfl, rfl, ?_⟩, ?_, rfl, ?_, ?_⟩
  · intro p h
    change p = (fun x => none = x) at h
    rw [h]
    exact rfl
  · intro p q hp hi
    have h : (p (some false) → q (some false)) = (none = some false) := congrFun hi _
    have e : p (some false) = (none = some false) := congrFun hp _
    exact nomatch Eq.mp h (fun a => nomatch Eq.mp e a)
  · exact fun h => nomatch Eq.mp (congrFun h (some false)) rfl
  · exact fun h => nomatch Eq.mp (congrFun h (some false)) (fun _ => rfl)

/-- Four separately removable commitments. -/
inductive Premise where
  | access | bridge | exclusion | closure

/-- The family under test includes closure itself. -/
def commitment : Premise → Case W → Prop
  | .access => Self
  | .bridge => Link
  | .exclusion => Empirical
  | .closure => Deduction

/-- Three informational possibilities. Both claims hold at none. Only the
thought attribution holds at some false. Neither holds at some true. -/
def test (a : Analysis (Option Bool)) : Case (Option Bool) :=
  ⟨none, fun w => w ≠ some true, fun w => w = none, a⟩

/-- Consider actuality and one further possibility, which may be actuality itself. -/
def two (v : Option Bool) : Analysis (Option Bool) := fun p => p none ∧ p v

/-- The two-point test is factive and closed. -/
theorem two_closed (v : Option Bool) : Background (test (two v)) ∧ Deduction (test (two v)) :=
  ⟨⟨(fun h => nomatch h), rfl, fun _ h => h.1⟩, fun _ _ a b => ⟨b.1 a.1, b.2 a.2⟩⟩

/-- Retain the two premises and withhold closure under their combination. -/
def premisesOnly : Analysis (Option Bool) :=
  fun p => p = (fun w => w ≠ some true) ∨ p = (fun w => w ≠ some true → w = none)

/-- The two individual premises can be true and available without their conclusion. -/
theorem withheld :
    Background (test premisesOnly) ∧ Self (test premisesOnly) ∧
    Link (test premisesOnly) ∧ Empirical (test premisesOnly) := by
  refine ⟨⟨(fun h => nomatch h), rfl, ?_⟩, .inl rfl, .inr rfl, ?_⟩
  · rintro p (rfl | rfl)
    · exact fun h => nomatch h
    · exact fun _ => rfl
  · rintro (e | e)
    · exact nomatch Eq.mpr (congrFun e (some false)) (by decide)
    · exact nomatch Eq.mpr (congrFun e (some true)) (fun n => (n rfl).elim)

/-- In the fixed truth and factivity background, every single deletion
restores satisfiability. In particular, closure is doing real work. -/
theorem four_way :
    MinimalConflict (Background (W := Option Bool)) commitment := by
  refine ⟨⟨_, (two_closed none).1⟩, fun m _ h =>
    reductio ⟨m, h .closure⟩ ⟨h .access, h .bridge⟩ (h .exclusion), ?_⟩
  intro i
  cases i with
  | access =>
    refine ⟨_, (two_closed (some true)).1, ?_⟩
    rintro (_ | _ | _ | _) n
    · exact (n rfl).elim
    · exact ⟨fun _ => rfl, fun h => (h rfl).elim⟩
    · exact fun h => nomatch h.2
    · exact (two_closed _).2
  | bridge =>
    refine ⟨_, (two_closed (some false)).1, ?_⟩
    rintro (_ | _ | _ | _) n
    · exact ⟨(fun h => nomatch h), fun h => nomatch h⟩
    · exact (n rfl).elim
    · exact fun h => nomatch h.2
    · exact (two_closed _).2
  | exclusion =>
    refine ⟨_, (two_closed none).1, ?_⟩
    rintro (_ | _ | _ | _) n
    · exact ⟨(fun h => nomatch h), fun h => nomatch h⟩
    · exact ⟨fun _ => rfl, fun _ => rfl⟩
    · exact (n rfl).elim
    · exact (two_closed _).2
  | closure =>
    refine ⟨_, withheld.1, ?_⟩
    rintro (_ | _ | _ | _) n
    · exact withheld.2.1
    · exact withheld.2.2.1
    · exact withheld.2.2.2
    · exact (n rfl).elim

end PhilLib.Armchair
