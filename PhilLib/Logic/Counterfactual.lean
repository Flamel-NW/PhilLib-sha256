import PhilLib.Logic.Basic
import PhilLib.Logic.Determination

/-!
# Closest-world semantics

A selection may be empty, single-valued, or many-valued. Natural-number rankings satisfy the limit
assumption and exclude the cases Lewis allows in which no closest antecedent world exists.
-/

namespace PhilLib.Counterfactual

universe u

variable {W : Type u}

/-- The worlds selected for a given evaluation world and antecedent. -/
abbrev Selection (W : Type u) := W → Intension W → Intension W

/-- The consequent holds at every selected world. Empty selection gives vacuous truth. -/
def Would (s : Selection W) (p q : Intension W) : Intension W :=
  fun w => ∀ v, s w p v → q v

/-- Conditional excluded middle with all predicates on worlds available as consequents. -/
def CEM (s : Selection W) (w : W) (p : Intension W) : Prop :=
  ∀ q : Intension W, Would s p q w ∨ Would s p (fun v => ¬ q v) w

/-- Singleton predicates distinguish worlds. Conditional excluded middle allows an empty selection. -/
theorem cem_iff_atMostOne (s : Selection W) (w : W) (p : Intension W) :
    CEM s w p ↔ ∀ u v, s w p u → s w p v → u = v := by
  constructor
  · intro h u v hu hv
    rcases h (fun z => u = z) with yes | no
    · exact yes v hv
    · exact False.elim (no u hu rfl)
  · intro h q
    rcases Classical.em (Would s p q w) with yes | no
    · exact Or.inl yes
    · right
      intro v hv hq
      apply no
      intro u hu
      rw [h u v hu hv]
      exact hq

/-- Given existence, conditional excluded middle is equivalent to uniqueness. -/
theorem cem_iff_unique (s : Selection W) (w : W) (p : Intension W)
    (hex : ∃ v, s w p v) :
    CEM s w p ↔ ∃ u, s w p u ∧ ∀ v, s w p v → v = u := by
  rw [cem_iff_atMostOne]
  constructor
  · intro h
    obtain ⟨u, hu⟩ := hex
    exact ⟨u, hu, fun v hv => h v u hv hu⟩
  · rintro ⟨u, _, h⟩ x y hx hy
    exact (h x hx).trans (h y hy).symm

/-- Lower ranks mean closer worlds. Keep all antecedent worlds tied for first place. -/
def closest (rank : W → W → Nat) : Selection W :=
  fun w p u => p u ∧ ∀ v, p v → rank w u ≤ rank w v

/-- Every satisfiable antecedent has a closest world under a natural-number ranking. -/
theorem closest_nonempty (rank : W → W → Nat) (w : W) (p : Intension W)
    (hp : ∃ u, p u) : ∃ v, closest rank w p v := by
  obtain ⟨u, hu⟩ := hp
  suffices ∀ n : Nat, (∃ v, p v ∧ rank w v ≤ n) → ∃ v, closest rank w p v by
    exact this (rank w u) ⟨u, hu, Nat.le_refl _⟩
  intro n
  induction n with
  | zero =>
    rintro ⟨v, hv, h⟩
    exact ⟨v, hv, fun x _ => Nat.le_trans h (Nat.zero_le _)⟩
  | succ n ih =>
    rintro ⟨v, hv, h⟩
    rcases Classical.em (∃ x, p x ∧ rank w x ≤ n) with yes | no
    · exact ih yes
    · refine ⟨v, hv, ?_⟩
      intro x hx
      have hlt : n < rank w x := Nat.lt_of_not_ge (fun he => no ⟨x, hx, he⟩)
      exact Nat.le_trans h hlt

/-- Conditional excluded middle for all antecedents holds exactly when distinct worlds never tie. -/
theorem cem_all_iff_noTies (rank : W → W → Nat) (w : W) :
    (∀ p, CEM (closest rank) w p) ↔
      ∀ u v, rank w u = rank w v → u = v := by
  constructor
  · intro h u v e
    let p : Intension W := fun z => rank w z = rank w u
    have hu : closest rank w p u :=
      ⟨rfl, fun z hz => Nat.le_of_eq (Eq.symm hz)⟩
    have hv : closest rank w p v :=
      ⟨e.symm, fun z hz => Nat.le_of_eq (e.symm.trans (Eq.symm hz))⟩
    exact (cem_iff_atMostOne _ _ _).mp (h p) u v hu hv
  · intro h p
    apply (cem_iff_atMostOne _ _ _).mpr
    intro u v hu hv
    exact h u v (Nat.le_antisymm (hu.2 v hv.1) (hv.2 u hu.1))

namespace ThreeWorlds

/-- Every distinct alternative lies at distance one. -/
def distance (w v : Option Bool) : Nat := if v = w then 0 else 1

/-- Both alternatives to the distinguished unchanged world satisfy the antecedent. -/
def changed : Intension (Option Bool) := fun v => v ≠ none

/-- Both alternative worlds are closest antecedent worlds. -/
theorem selected (b : Bool) : closest distance none changed (some b) := by
  refine ⟨by simp [changed], ?_⟩
  intro v hv
  change v ≠ none at hv
  simp [distance, hv]

/-- Two alternatives tied for first place defeat conditional excluded middle. -/
theorem not_cem : ¬ CEM (closest distance) none changed := by
  intro h
  have e := (cem_iff_atMostOne _ _ _).mp h (some true) (some false)
    (selected true) (selected false)
  cases e

/-- Strengthening the antecedent can change which worlds are closest. -/
theorem strengthening_fails :
    Would (closest distance) (fun _ => True) (fun v => v = none) none ∧
    ¬ Would (closest distance) changed (fun v => v = none) none := by
  constructor
  · intro v hv
    by_cases he : v = none
    · exact he
    · have h := hv.2 none trivial
      simp [distance, he] at h
  · intro h
    have e : some true = (none : Option Bool) := h (some true) (selected true)
    cases e

end ThreeWorlds

section Vocabulary

universe v
variable {I : Type v}

/-- Test only the indicated consequents. Their negations in the second disjunct
are semantic complements. No closure of the index language is presupposed. -/
def CEMFor (test : I → Intension W) (s : Selection W) (w : W) (p : Intension W) : Prop :=
  ∀ i, Would s p (test i) w ∨ Would s p (fun v => ¬ test i v) w

/-- Restricted conditional excluded middle requires only agreement on each
available test among the selected alternatives. Empty selection is allowed. -/
theorem cemFor_iff (test : I → Intension W) (s : Selection W) (w : W) (p : Intension W) :
    CEMFor test s w p ↔ ∀ x y, s w p x → s w p y → ∀ i, test i x ↔ test i y := by
  constructor
  · intro middle x y hx hy i
    rcases middle i with yes | no
    · exact iff_of_true (yes x hx) (yes y hy)
    · exact iff_of_false (no x hx) (no y hy)
  · intro agree i
    by_cases h : ∃ x, s w p x ∧ test i x
    · obtain ⟨x,hx,a⟩ := h
      exact .inl (fun y hy => (agree x y hx hy i).mp a)
    · exact .inr (fun x hx a => h ⟨x,hx,a⟩)

/-- Full conditional excluded middle passes any test family on the same selector. -/
theorem cemFor_of_cem (test : I → Intension W) {s : Selection W} {w : W} {p : Intension W}
    (h : CEM s w p) : CEMFor test s w p := fun i => h (test i)

/-- Selecting a specified pair makes the restricted schema a direct test of
their observational agreement. The two alternatives may coincide. -/
theorem cemFor_pair_iff (test : I → Intension W) (w : W) (p : Intension W) (x y : W) :
    CEMFor test (fun _ _ z => z = x ∨ z = y) w p ↔ ∀ i, test i x ↔ test i y := by
  rw [cemFor_iff]
  refine ⟨fun h => h x y (.inl rfl) (.inr rfl), ?_⟩
  intro same a b ha hb i
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · exact Iff.rfl
  · exact same i
  · exact (same i).symm
  · exact Iff.rfl

/-- Recovering full conditional excluded middle uniformly over arbitrary selectors
requires and suffices for test profiles to determine worlds. The forward proof
may select any pair together. A restricted selector class can invalidate that step. -/
theorem cemFor_recovery_iff (test : I → Intension W) :
    (∀ s w p, CEMFor test s w p → CEM s w p) ↔
      Determines (fun x i => test i x) id := by
  rw [Predication.profile_determines_iff]
  constructor
  · intro recover x y same
    let pair : Selection W := fun _ _ z => z = x ∨ z = y
    have middle : CEMFor test pair x (fun _ => True) :=
      (cemFor_pair_iff test x _ x y).mpr same
    exact (cem_iff_atMostOne _ _ _).mp (recover pair x _ middle) x y (.inl rfl) (.inr rfl)
  · intro separate s w p h
    exact (cem_iff_atMostOne _ _ _).mpr
      (fun x y a b => separate x y ((cemFor_iff _ _ _ _).mp h x y a b))

/-- If every selected world satisfies the antecedent, separation is needed
only among worlds satisfying that antecedent. No existence or centering
condition is imposed. The hypothesis on the selector applies at every input. -/
theorem cemFor_success_iff (test : I → Intension W) (w : W) (p : Intension W) :
    (∀ s : Selection W, (∀ u q z, s u q z → q z) → CEMFor test s w p → CEM s w p) ↔
      ∀ x y, p x → p y → (∀ i, test i x ↔ test i y) → x = y := by
  constructor
  · intro recover x y hx hy agree
    let s : Selection W := fun _ q z => q z ∧ (z = x ∨ z = y)
    have tied := (cemFor_pair_iff test w p x y).mpr agree
    have h : CEMFor test s w p :=
      (cemFor_iff _ _ _ _).mpr fun a b ha hb => (cemFor_iff _ _ _ _).mp tied a b ha.2 hb.2
    exact (cem_iff_atMostOne s w p).mp (recover s (fun _ _ _ a => a.1) h)
      x y ⟨hx,.inl rfl⟩ ⟨hy,.inr rfl⟩
  · intro separate s success h
    exact (cem_iff_atMostOne _ _ _).mpr fun x y hx hy =>
      separate x y (success _ _ _ hx) (success _ _ _ hy) ((cemFor_iff _ _ _ _).mp h x y hx hy)

end Vocabulary

end PhilLib.Counterfactual
