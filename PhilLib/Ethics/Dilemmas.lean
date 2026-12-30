import PhilLib.Ethics.Obligation
import PhilLib.Logic.Comparison

/-!
# Ought implies can, agglomeration, and moral dilemmas

First compare two accessibility relations, one for ideal worlds and one for
feasible worlds. Then quantify over arbitrary obligation predicates on feasible
actions, so that rejecting agglomeration is a genuine option.
-/

namespace PhilLib.Deontic

open Comparison

variable {W : Type}

/-- Every ideal requirement is met in some feasible alternative. -/
def OughtImpliesCan (feasible ideal : Relation W) :=
  ∀ p, Entails (Box ideal p) (Diamond feasible p)

/-- Every world admits at least one alternative both feasible and ideal. -/
def SharedSuccessor (feasible ideal : Relation W) :=
  ∀ w, ∃ v, feasible w v ∧ ideal w v

/-- The obligation-to-ability principle holds exactly when each world has a feasible ideal successor. -/
theorem ability_iff (feasible : Relation W) :
    Equivalent (OughtImpliesCan feasible) (SharedSuccessor feasible) := by
  intro ideal
  constructor
  · exact fun h w => h (ideal w) w (fun _ hx => hx)
  · intro h p w ho
    obtain ⟨v, hf, hi⟩ := h w
    exact ⟨v, hf, ho v hi⟩

/-- When ideality and feasibility coincide, ought-implies-can is exactly seriality. -/
theorem single_relation :
    Equivalent (fun r : Relation W => OughtImpliesCan r r) Frame.Serial :=
  fun r => Frame.d_iff r

/-- With only the present world feasible, the ability principle strengthens seriality to reflexivity. -/
theorem actual_only :
    Equivalent (OughtImpliesCan (Eq (α := W))) Frame.Reflexive := by
  intro r
  rw [ability_iff Eq r]
  constructor
  · intro h w
    obtain ⟨v, rfl, hv⟩ := h w
    exact hv
  · exact fun h w => ⟨w, rfl, h w⟩

/-- On two worlds a serial ideal relation can fail the ability principle. -/
theorem ability_strict :
    Strict (OughtImpliesCan (Eq (α := Bool))) Frame.Serial := by
  refine ⟨fun r h w => ⟨w, (actual_only r).mp h w⟩, ?_,
    ⟨Eq, (actual_only _).mpr fun _ => rfl⟩⟩
  refine ⟨fun _ v => v = true, fun _ => ⟨true, rfl⟩, ?_⟩
  intro h
  have bad : false = true := (actual_only _).mp h false
  cases bad

/-- Different feasible and ideal relations still rule out the monadic Chisholm package. -/
theorem chisholm_impossible {feasible ideal : Relation W}
    (h : OughtImpliesCan feasible ideal) (go tell : Intension W) (w : W) :
    ¬ Monadic ideal go tell w := by
  obtain ⟨v, _, hi⟩ := (ability_iff _ _).mp h w
  exact fun hm => no_ideal hm ⟨v, hi⟩

/-- A predicate selecting obligatory properties of actions. -/
abbrev Code (A : Type) := (A → Prop) → Prop
variable {A : Type}

/-- Each duty can be fulfilled by at least one action. -/
def Can (O : Code A) := ∀ p, O p → ∃ a, p a

/-- Conjoining two duties yields another duty. -/
def Agglomerates (O : Code A) :=
  ∀ p q, O p → O q → O (fun a => p a ∧ q a)

/-- Two individually possible obligations have no joint realization. -/
def Dilemma (O : Code A) :=
  ∃ p q, O p ∧ O q ∧ (∃ a, p a) ∧ (∃ a, q a) ∧ ¬ ∃ a, p a ∧ q a

/-- Every standard box obligation at a fixed world agglomerates, even without seriality. -/
theorem box_agglomerates (r : Relation W) (w : W) :
    Agglomerates (fun p => Box r p w) :=
  fun p q hp hq => (box_and r p q w).mpr ⟨hp, hq⟩

/-- A normal box can generate a dilemma only by vacuity. Two distinct worlds
are also needed for the obligations to be individually realizable. -/
theorem box_dilemma_iff (w : W) :
    Equivalent (fun r : Relation W => Dilemma (fun p => Box r p w))
      (fun r => (¬ ∃ v, r w v) ∧ ∃ a b : W, a ≠ b) := by
  intro r
  constructor
  · rintro ⟨p, q, hp, hq, ⟨a, ha⟩, ⟨b, hb⟩, impossible⟩
    refine ⟨?_, a, b, ?_⟩
    · rintro ⟨v, hv⟩
      exact impossible ⟨v, hp v hv, hq v hv⟩
    · rintro rfl
      exact impossible ⟨a, ha, hb⟩
  · rintro ⟨empty, a, b, ne⟩
    have vacuous (p : Intension W) : Box r p w := fun v h => (empty ⟨v, h⟩).elim
    refine ⟨fun v => v = a, fun v => v = b, vacuous _, vacuous _,
      ⟨a, rfl⟩, ⟨b, rfl⟩, ?_⟩
    rintro ⟨v, ha, hb⟩
    exact ne (ha.symm.trans hb)

/-- The three positions are pairwise compatible but jointly inconsistent.
The code accepting every proposition witnesses the cost of giving up ability. -/
theorem dilemma_trilemma :
    Trilemma (Can (A := Bool)) Agglomerates Dilemma := by
  let p : Bool → Prop := fun b => b = true
  let q : Bool → Prop := fun b => b = false
  have split (O : Code Bool) (hp : O p) (hq : O q) : Dilemma O := by
    refine ⟨p, q, hp, hq, ⟨true, rfl⟩, ⟨false, rfl⟩, ?_⟩
    rintro ⟨a, ha, hb⟩
    have bad : true = false := Eq.trans (Eq.symm ha) hb
    cases bad
  refine ⟨⟨fun s => s true, fun _ h => ⟨true, h⟩, fun _ _ h k => ⟨h, k⟩⟩,
    ⟨fun s => ∃ b, s b, fun _ h => h, split _ ⟨true, rfl⟩ ⟨false, rfl⟩⟩,
    ⟨fun _ => True, fun _ _ _ _ => trivial, split _ trivial trivial⟩, ?_⟩
  rintro O can agg ⟨f, g, hf, hg, _, _, impossible⟩
  exact impossible (can _ (agg f g hf hg))

end PhilLib.Deontic
