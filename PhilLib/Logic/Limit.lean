import PhilLib.Logic.Counterfactual
import PhilLib.Logic.Comparison

/-!
# Counterfactuals without a nearest antecedent world

Fix the evaluation point and let W be its accessible worlds. The order is
read as at least as close. A sphere through an antecedent world supplies a
threshold even when no smallest such sphere exists.
-/

namespace PhilLib.Closeness

open Comparison Counterfactual

variable {W : Type}

/-- A total preorder at a fixed evaluation point. -/
structure Order (W : Type) where
  le : Relation W
  refl : ∀ u, le u u
  trans : ∀ u v w, le u v → le v w → le u w
  total : ∀ u v, le u v ∨ le v u

/-- All antecedent worlds at or inside some threshold satisfy the consequent. -/
def Sphere (r : Order W) (p q : Intension W) :=
  (¬ ∃ u, p u) ∨ ∃ u, p u ∧ ∀ v, p v → r.le v u → q v

/-- A world at least as close as every other antecedent world. -/
def Nearest (r : Order W) (p : Intension W) (u : W) :=
  p u ∧ ∀ v, p v → r.le u v

/-- The minimum-based reading can be vacuous even for a possible antecedent. -/
def Minima (r : Order W) (p q : Intension W) :=
  ∀ v, Nearest r p v → q v

/-- Attainment, conditional on accessible antecedent worlds existing. -/
def Limit (r : Order W) (p : Intension W) :=
  (∃ u, p u) → ∃ v, Nearest r p v

/-- A threshold witness is a good antecedent world strictly closer
than each counterexample. The totality assumption matters here. -/
theorem defeats (r : Order W) (p : Intension W) :
    Equivalent (Sphere r p) (fun q => (¬ ∃ u, p u) ∨
      ∃ u, p u ∧ q u ∧ ∀ v, p v → ¬ q v → r.le u v ∧ ¬ r.le v u) := by
  intro q
  apply or_congr_right
  constructor
  · rintro ⟨u,hu,h⟩
    refine ⟨u,hu,h u hu (r.refl u),fun v hv n => ?_⟩
    have e : ¬ r.le v u := fun k => n (h v hv k)
    exact ⟨(r.total u v).resolve_right e,e⟩
  · rintro ⟨u,hu,_,h⟩
    exact ⟨u,hu,fun v hv k => Classical.byContradiction fun n => (h v hv n).2 k⟩

/-- The threshold reading preserves every consequence at the minima. -/
theorem to_minima (r : Order W) (p : Intension W) :
    Implies (Sphere r p) (Minima r p) := by
  rintro q (n|⟨u,hu,h⟩) v hv
  · exact (n ⟨v,hv.1⟩).elim
  · exact h v hv.1 (hv.2 u hu)

/-- Agreement on all consequents characterizes attainment, antecedent by
antecedent. Falsity suffices to detect a missing minimum. -/
theorem limit_iff (r : Order W) :
    Equivalent (Limit r) (fun p => Equivalent (Sphere r p) (Minima r p)) := by
  intro p
  constructor
  · intro l q
    refine ⟨to_minima r p q,fun k => ?_⟩
    rcases Classical.em (∃ u,p u) with e | n
    · obtain ⟨u,h,b⟩ := l e
      exact .inr ⟨u,h,fun v hv vu => k v ⟨hv,fun w hw => r.trans _ _ _ vu (b w hw)⟩⟩
    · exact .inl n
  · intro h e
    apply Classical.byContradiction
    intro n
    have m : Minima r p (fun _ => False) := fun v hv => n ⟨v,hv⟩
    obtain ⟨u,hp,k⟩ := ((h _).mpr m).resolve_left (fun k => k e)
    exact k u hp (r.refl u)

/-- Lower natural numbers represent closer worlds. -/
def byRank (rank : W → W → Nat) (w : W) : Order W :=
  ⟨fun u v => rank w u ≤ rank w v,fun _ => Nat.le_refl _,
    fun _ _ _ => Nat.le_trans,fun _ _ => Nat.le_total _ _⟩

/-- Reuse the natural-ranking theorem to obtain agreement on every input. -/
theorem ranked (rank : W → W → Nat) (w : W) (p : Intension W) :
    Equivalent (Sphere (byRank rank w) p) (fun q => Would (closest rank) p q w) :=
  (limit_iff _ p).mp (closest_nonempty rank w p)

/-- The evaluation point is none. Among other points, larger indices
come strictly closer to it. -/
def approach : Order (Option Nat) where
  le x y := match x,y with
    | none,_ => True
    | some _,none => False
    | some m,some n => n ≤ m
  refl x := by cases x <;> simp
  trans x y z := by
    cases x <;> cases y <;> cases z <;> simp <;> omega
  total x y := by
    cases x <;> cases y <;> simp <;> omega

/-- Every point other than the evaluation point satisfies this antecedent. -/
def change (w : Option Nat) := w ≠ none

/-- Every proposed closest change admits a closer one. -/
theorem no_minimum (w) : ¬ Nearest approach change w := by
  rintro ⟨h,k⟩
  cases w with
  | none => exact h rfl
  | some n => exact Nat.not_succ_le_self n (k (some (n+1)) (by simp [change]))

/-- A nonempty antecedent and impossible consequent distinguish the readings. -/
theorem stricter : Strict (Sphere approach change) (Minima approach change) := by
  refine ⟨to_minima _ _,⟨fun _ => False,fun v e => (no_minimum v e).elim,?_⟩,
    ⟨fun _ => True,.inr ⟨some 0,by simp [change],fun _ _ _ => trivial⟩⟩⟩
  rintro (n|⟨u,h,k⟩)
  · exact n ⟨some 0,by simp [change]⟩
  · exact k u h (approach.refl u)

/-- On this sequence the threshold test is eventual universal truth. -/
theorem eventual :
    Equivalent (Sphere approach change) (fun q => ∃ m, ∀ n, m ≤ n → q (some n)) := by
  intro q
  constructor
  · rintro (n|⟨_|m,h,k⟩)
    · exact (n ⟨some 0,by simp [change]⟩).elim
    · exact (h rfl).elim
    · exact ⟨m,fun n e => k (some n) (by simp [change]) e⟩
  · rintro ⟨m,h⟩
    refine .inr ⟨some m,by simp [change],?_⟩
    rintro (_|n) k e
    · exact (k rfl).elim
    · exact h n e

/-- The sequence has no distance ties between distinct points. -/
theorem no_ties (x y) (h : approach.le x y) (k : approach.le y x) : x = y := by
  cases x <;> cases y <;> simp [approach] at * <;> omega

/-- Conditional excluded middle fails without ties. Even and odd changes
occur inside every sphere meeting the antecedent. -/
theorem alternating :
    Separates (fun q => Minima approach change q ∧ Minima approach change (fun w => ¬ q w))
      (fun q => Sphere approach change q ∨ Sphere approach change (fun w => ¬ q w)) := by
  let q (w : Option Nat) := w.getD 0 % 2 = 0
  refine ⟨q,⟨fun w e => (no_minimum w e).elim,fun w e => (no_minimum w e).elim⟩,?_⟩
  rintro (h|h)
  · obtain ⟨m,k⟩ := (eventual _).mp h
    have a : (2*m+1)%2 = 0 := k (2*m+1) (by omega)
    omega
  · obtain ⟨m,k⟩ := (eventual _).mp h
    apply k (2*m) (by omega)
    change 2*m%2 = 0
    omega

end PhilLib.Closeness
