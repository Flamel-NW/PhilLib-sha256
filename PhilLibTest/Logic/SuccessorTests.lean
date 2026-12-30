import PhilLib.Logic.SuccessorTests

/-! Separate the size of the world space from the expressive power of the tests. -/

namespace PhilLibTest.SuccessorTests
open PhilLib PhilLib.SuccessorTests

-- Removing the positive alternative leaves two different nonempty rows with
-- exactly the same reports, even though a positive test separates the points.
-- probe: sr_two_rows
example :
    let test : Bool → Intension Bool := fun _ b => b = true
    let A : Intension Bool := fun _ => True
    let B : Intension Bool := fun b => b = false
    RecoversCEM test ∧ A ≠ B ∧ necessityReport test A = necessityReport test B := by
  intro test A B
  refine ⟨(Counterfactual.cemFor_recovery_iff _).mpr ?_,?_,?_⟩
  · intro x y eq
    have h : (x = true) ↔ (y = true) := Iff.of_eq (congrFun eq true)
    cases x <;> cases y <;> simp_all
  · exact fun h => Bool.false_ne_true (((Iff.of_eq (congrFun h true)).mp trivial).symm)
  · exact Predication.predicate_eq_iff.mpr fun _ =>
      ⟨fun all z _ => all z trivial,fun h => (Bool.false_ne_true (h false rfl)).elim⟩

-- Replacing one copy with its complement permits reconstruction of every
-- set, even though the test list contains neither a tautology nor falsity.
-- probe: sr_two_signs
example : RecoversRows (fun i b : Bool => b = i) := by
  apply (recover_iff_omits _).mpr
  intro x _
  refine ⟨!x,?_,?_⟩
  · cases x <;> decide
  · intro y _ no
    cases x <;> cases y <;> simp_all

-- Without a false test an empty row and the only nonempty row can agree.
-- probe: sr_one_world
example : RecoversCEM (fun _ _ : Unit => True) ∧
    ¬ RecoversRows (fun _ _ : Unit => True) := by
  refine ⟨(Counterfactual.cemFor_recovery_iff _).mpr (fun _ _ _ => Subsingleton.elim _ _), ?_⟩
  intro recovers
  obtain ⟨_,bad,_⟩ := (recover_iff_omits _).mp recovers () (fun _ e => e.elim)
  exact bad trivial

-- Include every test that agrees eventually with its answer at the limit point.
private abbrev Slot := {t : Intension (Option Nat) //
  ∃ n, ∀ m, n ≤ m → (t (some m) ↔ t none)}

private def family (i : Slot) := i.val

private theorem closed : BooleanTests family := by
  refine ⟨⟨⟨fun _ => False,0,fun _ _ => Iff.rfl⟩,fun _ => id⟩,?_,?_⟩
  · intro i
    obtain ⟨k,h⟩ := i.property
    exact ⟨⟨fun x => ¬ family i x,k,fun n hn => not_congr (h n hn)⟩,fun _ => Iff.rfl⟩
  · intro i j
    obtain ⟨k,h⟩ := i.property
    obtain ⟨l,g⟩ := j.property
    refine ⟨⟨fun x => family i x ∨ family j x, max k l, ?_⟩,fun _ => Iff.rfl⟩
    intro n hn
    exact or_congr (h n (Nat.le_trans (Nat.le_max_left _ _) hn))
      (g n (Nat.le_trans (Nat.le_max_right _ _) hn))

-- A Boolean family separates each pair yet fails to omit only the limit point.
-- probe: sr_limit
example : BooleanTests family ∧ RecoversCEM family ∧ ¬ RecoversRows family := by
  refine ⟨closed,(Counterfactual.cemFor_recovery_iff _).mpr ?_,?_⟩
  · intro x y eq
    have hit (n : Nat) : x = some n ↔ y = some n := by
      let slot : Slot := ⟨fun z => z = some n,n+1,by
        intro m hm
        have ne := Nat.ne_of_gt hm
        simp [ne]⟩
      exact Iff.of_eq (congrFun eq slot)
    cases x with
    | some n => exact ((hit n).mp rfl).symm
    | none =>
      cases y with
      | some n => exact (hit n).mpr rfl
      | none => rfl
  · intro recovers
    have model (x : Option Nat) : Semantics.Models (fun z i => family i z) (fun _ => False) x :=
      fun _ e => e.elim
    obtain ⟨i,bad,only⟩ := (recover_iff_omits _).mp recovers none (model none)
    obtain ⟨n,h⟩ := i.property
    have absurd := only (some n) (model _) (fun p => bad ((h n (Nat.le_refl n)).mp p))
    cases absurd

-- The two constant tests form a Boolean family and fail both criteria.
-- probe: sr_constants
example :
    let t : Bool → Intension Bool := fun i _ => i = true
    BooleanTests t ∧ ¬ RecoversCEM t ∧ ¬ RecoversRows t := by
  intro t
  have no : ¬ RecoversCEM t := fun h =>
    Bool.false_ne_true ((Counterfactual.cemFor_recovery_iff t).mp h false true rfl)
  refine ⟨⟨⟨false,fun _ => Bool.false_ne_true⟩,?_,?_⟩,no,fun h => no (recoversCEM_of_rows h)⟩
  · intro i
    exact ⟨!i,fun _ => by cases i <;> decide⟩
  · intro i j
    exact ⟨i || j,fun _ => by cases i <;> cases j <;> decide⟩

-- With no slots both closure laws hold vacuously. A singleton space still
-- needs a false test to tell the empty row from the populated row.
-- probe: sr_no_bottom
example :
    let t : Empty → Intension Unit := fun i => nomatch i
    (∀ i, ∃ j, ∀ x, t j x ↔ ¬ t i x) ∧
    (∀ i j, ∃ k, ∀ x, t k x ↔ t i x ∨ t j x) ∧
    RecoversCEM t ∧ ¬ RecoversRows t := by
  intro t
  refine ⟨fun i => i.elim,fun i => i.elim,
    (Counterfactual.cemFor_recovery_iff _).mpr (fun _ _ _ => Subsingleton.elim _ _),?_⟩
  intro h
  obtain ⟨i,_⟩ := (recover_iff_omits _).mp h () (fun _ e => e.elim)
  exact i.elim

-- Falsity and a positive test are closed under disjunction but cannot
-- single out the positive world as the only counterexample.
-- probe: sr_no_neg
example :
    let t : Bool → Intension Bool := fun i x => i = true ∧ x = true
    (∃ i, ∀ x, ¬ t i x) ∧ (∀ i j, ∃ k, ∀ x, t k x ↔ t i x ∨ t j x) ∧
    RecoversCEM t ∧ ¬ RecoversRows t := by
  intro t
  refine ⟨⟨false,fun _ h => Bool.false_ne_true h.1⟩,?_,(Counterfactual.cemFor_recovery_iff _).mpr ?_,?_⟩
  · intro i j
    exact ⟨i || j,fun x => by cases i <;> cases j <;> cases x <;> decide⟩
  · intro a b eq
    have same := Iff.of_eq (congrFun eq true)
    cases a <;> cases b <;> simp_all [t]
  · intro h
    obtain ⟨i,_,only⟩ := (recover_iff_omits _).mp h true (fun _ e => e.elim)
    exact Bool.false_ne_true (only false (fun _ e => e.elim) (fun a => Bool.false_ne_true a.2))

-- Two coordinates and their complements distinguish the four bit pairs.
-- Constants add falsity but no test can isolate one exceptional pair.
-- probe: sr_no_join
example :
    let t : (Option Bool × Bool) → Intension (Bool × Bool) := fun (slot,sign) (a,b) =>
      (match slot with | none => false | some false => a | some true => b) = sign
    (∃ i, ∀ x, ¬ t i x) ∧ (∀ i, ∃ j, ∀ x, t j x ↔ ¬ t i x) ∧
    RecoversCEM t ∧ ¬ RecoversRows t := by
  intro t
  refine ⟨⟨(none,true),fun _ => Bool.false_ne_true⟩,?_,(Counterfactual.cemFor_recovery_iff _).mpr ?_,?_⟩
  · rintro ⟨slot,sign⟩
    refine ⟨(slot,!sign),?_⟩
    rintro ⟨a,b⟩
    cases sign <;> simp [t]
  · rintro ⟨a,b⟩ ⟨c,d⟩ eq
    have ac : c = a := (Iff.of_eq (congrFun eq (some false,a))).mp rfl
    have bd : d = b := (Iff.of_eq (congrFun eq (some true,b))).mp rfl
    exact Prod.ext ac.symm bd.symm
  · intro h
    obtain ⟨⟨slot,sign⟩,bad,only⟩ := (recover_iff_omits _).mp h (false,false) (fun _ e => e.elim)
    cases slot with
    | none => exact Bool.false_ne_true (congrArg Prod.snd (only (false,true) (fun _ e => e.elim) bad)).symm
    | some s =>
      cases s with
      | false => exact Bool.false_ne_true (congrArg Prod.snd (only (false,true) (fun _ e => e.elim) bad)).symm
      | true => exact Bool.false_ne_true (congrArg Prod.fst (only (true,false) (fun _ e => e.elim) bad)).symm

end PhilLibTest.SuccessorTests
