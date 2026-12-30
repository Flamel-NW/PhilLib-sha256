import PhilLib.Social.Preferences
import PhilLib.Social.WeakArrow

/-! Cross-domain checks on orders, ties and changes of utility. -/
namespace PhilLibTest.Preferences
open PhilLib PhilLib.Preferences PhilLib.Comparison PhilLib.SocialChoice PhilLib.Decision

-- A gap and a tie have the same strict observations but different weak comparisons.
-- probe: pref_gap
example :
    strictPart (@Eq Bool) = strictPart (fun _ _ => True) ∧
    ¬ Recovered (@Eq Bool) ∧ Recovered (fun _ _ : Bool => True) := by
  refine ⟨?_,fun h => ?_,(complete_iff _).mp fun _ _ => .inl trivial⟩
  · funext x y
    cases x <;> cases y <;> simp [strictPart]
  · exact ((complete_iff _).mpr h false true).elim Bool.false_ne_true (Ne.symm Bool.false_ne_true)

open Condorcet Condorcet.Candidate

-- Recovery still works for the cyclic majority even though transitivity fails.
-- probe: pref_triangle
example : Recovered (atLeast social) ∧
    ¬ (∀ x y z, atLeast social x y → atLeast social y z → atLeast social x z) := by
  have asym := @majority_asym Candidate _ _ _
    individual_orders.1 individual_orders.2.1 individual_orders.2.2
  obtain ⟨ab,bc,ca⟩ := cycle
  refine ⟨(complete_iff _).mp ?_,fun h => h a b c (asym ab) (asym bc) ca⟩
  exact fun x y => (Classical.em (social y x)).symm.imp_right fun e => asym e

-- Reading a utility as a numerical rank would reverse the strict verdict.
-- probe: pref_rank
example {A : Type} (u : A → Nat) (x y : A) :
    strictPart (EU u) (sure x) (sure y) ↔ (Weak.byScore u).above y x :=
  sure_above u x y

-- Tied best acts pass maximization under certainty but neither defeats its rival.
-- probe: pref_tie
example : let u := fun _ : Bool => 1
    (∀ x, Consequences.Act id u x) ∧
      ¬ ∃ x, CondorcetWinner (ballot u).above x := by
  intro u
  refine ⟨fun _ _ => Nat.le_refl _,?_⟩
  rintro ⟨x,h⟩
  exact Nat.lt_irrefl 1 (h (!x) (by cases x <;> decide))

-- On an unbounded menu neither side of the maximizing equivalence has a witness.
-- probe: pref_empty
example : ¬ ∃ x : Nat, Undefeated (fun a b => strictPart (EU id) (sure a) (sure b)) x := by
  rintro ⟨x,h⟩
  have best := (best_iff id id x).mpr h
  exact Nat.not_succ_le_self x (best x.succ)

-- A positive affine change preserves the entire weak ranking beyond certainty.
-- probe: pref_risk
example {A : Type} (u : A → Nat) {a : Nat} (ha : 0 < a) (b : Nat) :
    RiskAgreement (fun x => a * u x + b,u) := by
  funext p q
  exact propext (affine_iff u ha b (p,q))

-- Even agreement just on strict EU improvements conflicts with ordinal invariance.
-- probe: pref_ordinal
example (r : Rule Nat) (o : Ordinal r)
    (wins : ∀ u p q, strictPart (EU u) p q → strictPart (r.rank u) p q) : False := by
  obtain ⟨p,q,fwd,rev⟩ := square_reversal
  have e : r.rank id = r.rank (fun n => n*n) :=
    o _ _ (by funext x y; exact propext Nat.mul_self_lt_mul_self_iff.symm)
  have h := (wins _ p q fwd).1
  rw [e] at h
  exact (wins _ q p rev).2 h

-- With only two possible prizes a single rule meets both demands on all lotteries.
-- probe: pref_two
example : Compatible (Ordinal (A := Bool)) Expected := by
  refine ⟨expectation Bool,(ordinal_iff_two _).mpr ?_,rfl⟩
  intro x y z
  cases x <;> cases y <;> cases z <;> decide

end PhilLibTest.Preferences
