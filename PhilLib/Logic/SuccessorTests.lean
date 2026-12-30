import PhilLib.Logic.Counterfactual
import PhilLib.Logic.Comparison
import PhilLib.Foundations.Reflection

/-!
# When tests recover the alternatives

Can the tests see that two selected worlds differ? Can the necessity
verdicts on those same tests recover a whole set of alternatives?
-/

namespace PhilLib.SuccessorTests

open Comparison Counterfactual Semantics
universe u v
variable {W : Type u} {I : Type v}

/-- The report lists which admitted propositions hold throughout a given set. -/
def necessityReport (test : I → Intension W) (A : Intension W) : I → Prop :=
  fun i => Entails A (test i)

/-- The necessity verdicts determine the set of alternatives, possibly empty. -/
def RecoversRows (test : I → Intension W) :=
  Determines (necessityReport test) id

/-- Restricted conditional excluded middle suffices for the full principle on
every selector, evaluation world and antecedent. -/
def RecoversCEM (test : I → Intension W) :=
  ∀ s w p, CEMFor test s w p → CEM s w p

/-- Each point is the sole counterexample to some test. Use the empty
theory so that every world is available as a model. -/
def OmitsEach (test : I → Intension W) :=
  Translation.Isolates (fun x i => test i x) (fun _ => False)

/-- A report on an accessibility row is the ordinary box for each test. -/
theorem report_box (test : I → Intension W) (R : Relation W) (w : W) (i : I) :
    necessityReport test (R w) i ↔ Box R (test i) w := Iff.rfl

/-- To detect the deletion of x from the full set of alternatives there
must be a test false at x and nowhere else. These tests suffice for all rows. -/
theorem recover_iff_omits (test : I → Intension W) :
    RecoversRows test ↔ OmitsEach test := by
  have models (x : W) : Models (fun x i => test i x) (fun _ => False) x :=
    fun _ h => h.elim
  constructor
  · intro h x _
    let others : Intension W := fun z => z ≠ x
    have diff : necessityReport test others ≠ necessityReport test (fun _ => True) := by
      intro eq
      have sets : others = (fun _ => True) := h _ _ eq
      exact ((Iff.of_eq (congrFun sets x)).mpr trivial) rfl
    apply Classical.byContradiction
    intro missing
    apply diff
    apply Predication.predicate_eq_iff.mpr
    intro i
    refine ⟨fun holds y _ => ?_, fun all y _ => all y trivial⟩
    by_cases e : y = x
    · subst y
      exact Classical.byContradiction fun no => missing
        ⟨i,no,fun z _ bad => Classical.byContradiction fun ne => bad (holds z ne)⟩
    · exact holds y e
  · intro isolate
    apply (Predication.profile_determines_iff (necessityReport test) id).mpr
    intro A B same
    apply Predication.predicate_eq_iff.mpr
    intro x
    obtain ⟨i,bad,only⟩ := isolate x (models x)
    have outside (D : Intension W) (hx : ¬ D x) : necessityReport test D i :=
      fun z hz => Classical.byContradiction fun n => hx ((only z (models z) n) ▸ hz)
    exact ⟨fun a => Classical.byContradiction fun b => bad ((same i).mpr (outside B b) x a),
      fun b => Classical.byContradiction fun a => bad ((same i).mp (outside A a) x b)⟩

/-- Recovering arbitrary sets amounts to recovering any accessibility row
by comparing restricted box verdicts at a fixed evaluation point. -/
theorem recover_iff_box (test : I → Intension W) (w : W) :
    RecoversRows test ↔ ∀ R S : Relation W,
      (∀ i, Box R (test i) w ↔ Box S (test i) w) → R w = S w := by
  unfold RecoversRows
  rw [Predication.profile_determines_iff]
  exact ⟨fun h R S => h (R w) (S w), fun h A B => h (fun _ => A) (fun _ => B)⟩

/-- Restrict row recovery to singleton rows to distinguish individual worlds. -/
theorem recoversCEM_of_rows {test : I → Intension W} (h : RecoversRows test) :
    RecoversCEM test := by
  apply (cemFor_recovery_iff test).mpr
  apply (Predication.profile_determines_iff _ _).mpr
  intro x y same
  have e : (fun z => z = x) = (fun z => z = y) := by
    apply h (fun z => z = x) (fun z => z = y)
    apply Predication.predicate_eq_iff.mpr
    intro i
    constructor
    · rintro a _ rfl
      exact (same i).mp (a x rfl)
    · rintro a _ rfl
      exact (same i).mpr (a y rfl)
  exact (Iff.of_eq (congrFun e x)).mp rfl

/-- The report and isolation criteria agree across all test families. -/
theorem rows_equivalent :
    Equivalent (RecoversRows (W := W) (I := I)) OmitsEach := recover_iff_omits

/-- On two worlds with two test slots, necessity recovery strictly implies
recovery of full CEM. The same positive test may fill both slots. -/
theorem rows_strict :
    Strict (RecoversRows (W := Bool) (I := Bool)) RecoversCEM := by
  let one : Bool → Intension Bool := fun _ b => b = true
  refine ⟨fun _ h => recoversCEM_of_rows h, ⟨one,?_,?_⟩,
    fun i b => b ≠ i, (recover_iff_omits _).mpr ?_⟩
  · apply (cemFor_recovery_iff one).mpr
    intro a b eq
    have same : (a = true) ↔ (b = true) := Iff.of_eq (congrFun eq true)
    cases a <;> cases b <;> simp_all
  · intro h
    obtain ⟨_,bad,_⟩ := (recover_iff_omits one).mp h true (fun _ a => a.elim)
    exact bad rfl
  · exact fun b _ => ⟨b,fun n => n rfl,fun _ _ h => Classical.byContradiction h⟩

/-- A family with a false test and with complements and binary disjunctions
represented at the level of extensions. Indices need not be unique. -/
structure BooleanTests (test : I → Intension W) : Prop where
  bottom : ∃ i, ∀ x, ¬ test i x
  neg : ∀ i, ∃ j, ∀ x, test j x ↔ ¬ test i x
  join : ∀ i j, ∃ k, ∀ x, test k x ↔ test i x ∨ test j x

/-- For a finite list, combine tests separating the distinguished point from
each other listed point. No decision procedure for equality on worlds is needed. -/
theorem BooleanTests.exceptOn {test : I → Intension W} (closed : BooleanTests test)
    (sep : RecoversCEM test) (x : W) (worlds : List W) :
    ∃ i, ¬ test i x ∧ ∀ y ∈ worlds, y ≠ x → test i y := by
  have points := (Predication.profile_determines_iff _ _).mp ((cemFor_recovery_iff test).mp sep)
  induction worlds with
  | nil =>
    obtain ⟨i,b⟩ := closed.bottom
    exact ⟨i,b x,fun _ mem => by cases mem⟩
  | cons y rest ih =>
    obtain ⟨i,no,all⟩ := ih
    by_cases same : y = x
    · refine ⟨i,no,?_⟩
      intro z mem ne
      rcases List.mem_cons.mp mem with rfl | m
      · exact (ne same).elim
      · exact all _ m ne
    have distinguish : ∃ j, ¬ test j x ∧ test j y := by
      apply Classical.byContradiction
      intro h
      apply same
      apply points y x
      intro k
      obtain ⟨n,comp⟩ := closed.neg k
      exact ⟨fun a => Classical.byContradiction fun b => h ⟨k,b,a⟩,
        fun b => Classical.byContradiction fun a =>
          h ⟨n,fun q => (comp x).mp q b,(comp y).mpr a⟩⟩
    obtain ⟨j,hx,hy⟩ := distinguish
    obtain ⟨k,disj⟩ := closed.join i j
    refine ⟨k,fun a => ((disj x).mp a).elim no hx,?_⟩
    intro z mem ne
    apply (disj z).mpr
    rcases List.mem_cons.mp mem with rfl | m
    · exact Or.inr hy
    · exact Or.inl (all _ m ne)

/-- On a finitely covered space, the two recovery standards coincide for
Boolean families. No assumption of a nonempty world type is required. -/
theorem finite_equivalent (worlds : List W) (cover : ∀ w, w ∈ worlds) :
    Equivalent (fun t : {t : I → Intension W // BooleanTests t} => RecoversRows t.val)
      (fun t => RecoversCEM t.val) := by
  intro t
  refine ⟨recoversCEM_of_rows,fun sep => (recover_iff_omits _).mpr ?_⟩
  intro x _
  obtain ⟨i,hx,all⟩ := t.property.exceptOn sep x worlds
  exact ⟨i,hx,fun y _ bad => Classical.byContradiction fun ne => bad (all y (cover y) ne)⟩

end PhilLib.SuccessorTests
