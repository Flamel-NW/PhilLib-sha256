import PhilLib.Mind.Identity
import PhilLib.Mind.Roles
import PhilLib.Mind.Elimination
import PhilLib.Mind.Exclusion
import PhilLib.Science.Adequacy
import PhilLib.Science.Falsification
import PhilLib.Science.Explanation
import PhilLib.Science.Abduction
import PhilLib.Science.Graphs
import PhilLib.Religion.Cosmological
import PhilLib.Religion.Design
import PhilLib.Religion.Evil

/-!
# Mind, science and philosophical theology as downstream clients
-/

open PhilLib Comparison

section
open MindBody

example : Strict (Identity (D := Bool) (K := Bool)) Token :=
  identity_strict.trans realized_strict

example : Token coinstantiated ∧ PropertyDual coinstantiated :=
  ⟨realized_token _ coincident.1,coincident.2⟩

example : ¬ Identity coinstantiated :=
  ((property_iff _).mp coincident.2).1

example : ¬ Realized duplicates :=
  fun h => duplicate_gap.2 (realization_determines _ h)

example : ¬ SubstanceDual duplicates :=
  fun h => ((substance_iff _).mp h).1 duplicate_gap.1

example : ¬ Identity (divided False) :=
  dual_failure _ ⟨⟨false,⟨false,rfl,rfl⟩,fun e => e.elim Bool.false_ne_true id⟩,
    true,.inl rfl⟩

end

section
open Machine

example : trace latch (true,false) [false,true,false] = [true,false,true] := rfl

example : trace latch (false,true) = trace latch (false,false) :=
  trace_role latch _ _ rfl

example : Multiple latch.role ∧ ¬ TypeMatch latch.role :=
  ⟨latch_many,fun e => (type_iff _).mp e latch_many⟩

example : Supervenience.Strong (fun b c : Bool => (b,c)) (fun b _ => b) :=
  functional_strong latch (fun b c : Bool => (b,c)) latch.role (Determines.refl _)

example : ∃ p m : Bool → Bool × Bool → Bool,
    Supervenience.Weak p m ∧ ¬ Supervenience.Strong p m := by
  obtain ⟨⟨p,m⟩,h,n⟩ := strong_strict.converseFails
  exact ⟨p,m,h,n⟩

end

section
open FolkTheory

example : Refers () (fixed False) ∧ ¬ Reduced () (fixed False) :=
  ⟨⟨true,fixed_denotes False⟩,fun ⟨_,_,h⟩ => h⟩

example : ¬ Failed (fixed True) :=
  fun h => reduction_conflict.incompatible ⟨_,h,true,fixed_denotes True,trivial⟩

example : ∀ n, Refers n (fixed True) :=
  (uniqueness _).mpr ⟨(fixed_denotes True).1,fun _ _ h k => funext fun
    | () => Eq.trans h (Eq.symm k)⟩

end

section
open Exclusion

example : ∀ b, Closed (substrates.event b) ∧ Efficacious (substrates.event b) :=
  fun b => ⟨⟨_,substrates.selected b⟩,(true,b),rfl,rfl⟩

example : ¬ Uniform substrates := by
  intro h
  have e := uniform_realizer substrates ⟨h,fun _ _ _ x y => Eq.trans x (Eq.symm y)⟩ false true
  exact Bool.false_ne_true (congrArg Prod.snd e)

example : Conflict (fun e : Episode Bool => Closed e ∧ Exclusive e) Distinct :=
  exclusion_trilemma.combine

end

section
open Science.Adequacy

example : Strict (TrueTheory lab) (ConfirmedData lab) :=
  truth_strict.trans data_strict

example : ¬ Implies (Adequate lab) (TrueTheory lab) :=
  fun h => (recovery_iff lab).mp h none rfl

example : ∀ s x, Adequate lab ((Abduction.contest s).theory x) :=
  Abduction.both_fit

example : ∃ p : Abduction.Pool Bool (Option Bool) Bool,
    Abduction.Accept p 2 false ∧ ¬ TrueTheory p.inquiry (p.theory false) :=
  Abduction.bad_winner

example : ¬ Abduction.Wins (Abduction.contest (fun _ => 2)) true :=
  fun h => Nat.lt_irrefl 2 ((Abduction.contest_iff _ _).mp h)

end

section
open Falsification Explanation

example : Failed (conjunction (true,false)) ∧ ¬ Refuted (conjunction (true,false)) :=
  ⟨fun h => Bool.false_ne_true h.2,fun n => n rfl⟩

example : Broken (conjunction (true,false)) :=
  (disjunction (conjunction (true,false)) (fun h => Bool.false_ne_true h.2)).resolve_left
    (fun n => n rfl)

example : Refuted (conjunction (false,true)) :=
  isolate _ ⟨fun h => Bool.false_ne_true h.1,fun _ => rfl⟩

example : ¬ (∀ p : Bool → Prop, (∀ w, w = true → p w) → ∀ w, p w) :=
  fun h => Bool.false_ne_true ((exhaustiveness (fun w => w = true)).mp h false)

example : DN (pole false True) ∧ ¬ DirectedDN (pole false True) :=
  ⟨(pole_iff _ _).mpr trivial,fun h => Bool.false_ne_true h.2⟩

example : ¬ DN (pole true False) := (pole_iff true False).mp

example : Risk (prediction (pole false True) ((pole_iff _ _).mpr trivial).1) :=
  risk _ ((pole_iff _ _).mpr trivial)

example : ∃ x y, Science.intervene x (manipulation true) ≠
    Science.intervene y (manipulation true) :=
  (intervention_iff true).mp ⟨(pole_iff _ _).mpr trivial,rfl⟩

end

section
open Science Graph

example : observe direct = observe commonCause ∧ Direct direct ∧ ¬ Direct commonCause :=
  ⟨same_observations, ⟨false,false,true,Bool.false_ne_true⟩,fun ⟨_,_,_,h⟩ => h rfl⟩

example : Fork commonCause ∧ ¬ Fork (surgery false commonCause) :=
  ⟨⟨⟨false,true,Bool.false_ne_true⟩,false,true,false,Bool.false_ne_true⟩,
    (cut _ _).2⟩

example : Identifies (fun _ : Bool => ()) true id Bool :=
  (overlap_iff _ _ _).mpr (fun _ => ⟨true,rfl,rfl⟩)

example : ¬ Identifies (id : Bool → Bool) true id Bool := by
  intro h
  obtain ⟨_,e,g⟩ := (overlap_iff _ _ _).mp h false
  exact Bool.false_ne_true (e.symm.trans g)

end

section
open Cosmological

example : PSR regress ∧ ¬ Founded regress :=
  ⟨fun x _ => ⟨x+1,Nat.lt_succ_self x⟩,Grounding.regress_not_wellFounded⟩

example : ∃ x, Root (chain id) x ∧ ¬ (chain id).contingent x :=
  existence _ ⟨fun _ c => ⟨0,c⟩,Nat.lt_wfRel.wf⟩

example : Root (chain id) 0 := fun x => Nat.not_lt_zero x

example : ¬ Prior (chain (fun _ => 4)) :=
  fun h => Nat.lt_irrefl 4 (h 0 1 (Nat.zero_lt_succ _))

end

section
open Design Confirmation

example : Strict Each (fun m => Raises (table m)) := by
  rw [← evidence_iff.eq]
  exact rivals_strict

example : ∃ m, Raises (table m) ∧ ¬ Probable (table m) := by
  obtain ⟨m,h,n⟩ := prior_matters
  exact ⟨m,(evidence_iff m).mp (rivals_strict.forward m h),n⟩

example : ∀ t, Evil.Excluded t → Evil.Against t :=
  Evil.exclusion_strict.forward

example : ¬ Compatible Evil.Against Raises :=
  fun ⟨t,a,r⟩ => complement_conflict.incompatible
    ⟨t,r,(bayes_likelihood _).mpr a⟩

end

section
open Evil

example : Gratuitous (single True True False) := ⟨(),trivial,id⟩

example : ¬ Attributes (single True True False) :=
  fun h => gratuitous_conflict.incompatible ⟨_,h,(),trivial,id⟩

example : Attributes (single True True True) :=
  ⟨fun _ _ => trivial,fun _ => trivial,fun _ _ _ _ => trivial⟩

example (i : Premise) : omitOne clause i (witness i) := removal i

end
