import PhilLib.Social.Domain
import PhilLib.Decision.Lottery
import PhilLib.Ethics.Consequences

/-!
# Preference, maximizing choice and risky prospects

The same binary predicate can record a weak comparison or its strict part.
Completeness controls recovery of the weak information. At certainty a
utility ballot suffices both for weak comparison and for maximizing choice.
Under risk we compare rules on utility *scales*, keeping the prize set fixed.
All lotteries have finitely many equiprobable tickets.
-/

namespace PhilLib.Preferences
open Comparison SocialChoice Decision

variable {A O : Type}

/-- A strict improvement requires a weak comparison without its converse. -/
def strictPart (r : Preference A) : Preference A := fun x y => r x y ∧ ¬ r y x

/-- Regard the absence of a strict defeat as a weak victory. -/
def atLeast (s : Preference A) : Preference A := fun x y => ¬ s y x

/-- Comparability includes the diagonal. No transitivity is built in. -/
def Complete (r : Preference A) := ∀ x y, r x y ∨ r y x

/-- The strict part suffices to reconstruct the original weak comparisons. -/
def Recovered (r : Preference A) := atLeast (strictPart r) = r

/-- The round trip forgets exactly the gaps, treating them as ties. -/
theorem complete_iff : Equivalent (Complete (A := A)) Recovered := by
  intro r
  constructor
  · intro h
    funext x y
    apply propext
    exact ⟨fun k => Classical.byContradiction fun n => k ⟨(h x y).resolve_left n,n⟩,
      fun a k => k.2 a⟩
  · intro h x y
    by_cases b : r y x
    · exact .inr b
    left
    change atLeast (strictPart r) = r at h
    rw [← h]
    exact fun e => b e.1

/-- A weak ballot supplies enough structure for the reverse construction.
Its split law yields transitivity of the induced weak comparison. -/
theorem ballot_order (b : WeakBallot A) :
    Complete (atLeast b.above) ∧
    (∀ x y z, atLeast b.above x y → atLeast b.above y z → atLeast b.above x z) ∧
    strictPart (atLeast b.above) = b.above := by
  have asym {x y : A} : b.above x y → ¬ b.above y x :=
    Preference.asym_of_irrefl_trans b.irrefl b.trans
  refine ⟨fun x y => (Classical.em (b.above y x)).symm.imp_right asym,
    fun x y z xy yz zx => (b.split z y x zx).elim yz xy,?_⟩
  funext x y
  exact propext ⟨fun h => Classical.byContradiction h.2,fun h => ⟨asym h,fun n => n h⟩⟩

/-- Higher utility ranks above lower utility. Equal scores are tied. -/
def ballot (u : A → Nat) : WeakBallot A where
  above x y := u y < u x
  irrefl _ := Nat.lt_irrefl _
  trans _ _ _ a b := Nat.lt_trans b a
  split x y _ a := (Nat.lt_or_ge (u y) (u x)).imp_right fun b => Nat.lt_of_lt_of_le a b

/-- A sure strict improvement is precisely a positive ballot comparison. -/
theorem sure_above (u : A → Nat) (x y : A) :
    strictPart (EU u) (sure x) (sure y) ↔ (ballot u).above x y := by
  change (EU u (sure x) (sure y) ∧ ¬ EU u (sure y) (sure x)) ↔ u y < u x
  have xy : EU u (sure x) (sure y) ↔ u y ≤ u x := certain_iff u (x,y)
  have yx : EU u (sure y) (sure x) ↔ u x ≤ u y := certain_iff u (y,x)
  rw [xy,yx]
  omega

/-- On a fixed feasible menu, no rival is strictly preferred. -/
def Undefeated (s : Preference A) (x : A) := ∀ y, ¬ s y x

/-- Maximizing the ethical score agrees with avoiding strict defeats at
certainty when the very same score is used. Tied maxima all qualify. -/
theorem best_iff (out : A → O) (u : O → Nat) :
    Equivalent (Consequences.Act out u)
      (Undefeated (fun x y => strictPart (EU u) (sure (out x)) (sure (out y)))) :=
  fun x => (Preference.undefeated_iff
    (fun y z => strictPart (EU u) (sure (out y)) (sure (out z))) (u ∘ out) x
    (fun y => sure_above u (out y) (out x))).symm

/-- Two scales agree on all strict comparisons between prizes. -/
def OrdinalAgreement (s : (A → Nat) × (A → Nat)) := (ballot s.1).above = (ballot s.2).above

/-- Both scales give the same weak ranking of every pair of lotteries. -/
def RiskAgreement (s : (A → Nat) × (A → Nat)) := EU s.1 = EU s.2

/-- Strict agreement at certainty leaves open a reversal under risk. -/
theorem risk_strict : Strict (RiskAgreement (A := Nat)) OrdinalAgreement := by
  refine ⟨?_,⟨(id,fun n => n*n),?_,?_⟩,⟨(id,id),rfl⟩⟩
  · rintro ⟨u,v⟩ (h : EU u = EU v)
    change (ballot u).above = (ballot v).above
    funext x y
    exact propext (((sure_above u x y).symm.trans (by rw [h])).trans (sure_above v x y))
  · funext x y
    exact propext Nat.mul_self_lt_mul_self_iff.symm
  · intro h
    obtain ⟨p,q,a,_,n⟩ := square_reversal
    exact n (show EU (fun n => n*n) p q from (show EU id = EU (fun n => n*n) from h) ▸ a.1)

/-- A rule ranks prospects for every utility scale. It is complete,
transitive and agrees with the supplied ranking on sure prizes. -/
structure Rule (A : Type) where
  rank : (A → Nat) → Preference (Lottery A)
  complete : ∀ u, Complete (rank u)
  trans : ∀ u p q r, rank u p q → rank u q r → rank u p r
  certain : ∀ u x y, rank u (sure x) (sure y) ↔ u y ≤ u x

/-- Only the input ballot may affect comparisons under risk. -/
def Ordinal (r : Rule A) := Determines (fun u => (ballot u).above) r.rank

/-- At every input scale take expectations using that scale itself. -/
def Expected (r : Rule A) := r.rank = EU

/-- Expected utility uses the ticket counts to normalize both sides. -/
def expectation (A : Type) : Rule A where
  rank := EU
  complete _ _ _ := Nat.le_total _ _
  trans u p q r pq qr := by
    unfold EU at *
    apply (Nat.mul_le_mul_right_iff q.live).mp
    calc
      _ = total u r.tickets * q.tickets.length * p.tickets.length := Nat.mul_right_comm _ _ _
      _ ≤ _ := Nat.mul_le_mul_right _ qr
      _ = total u q.tickets * p.tickets.length * r.tickets.length := Nat.mul_right_comm _ _ _
      _ ≤ _ := Nat.mul_le_mul_right _ pq
      _ = _ := Nat.mul_right_comm _ _ _
  certain u x y := certain_iff u (x,y)

/-- Compare the worst prizes in the two supports. Multiplicities play no role. -/
def worstPrize (A : Type) : Rule A where
  rank u p q := ∀ x ∈ p.tickets, ∃ y ∈ q.tickets, u y ≤ u x
  complete u p q := by
    apply Classical.or_iff_not_imp_left.mpr
    intro h
    have miss : ∃ x ∈ p.tickets, ¬ ∃ y ∈ q.tickets, u y ≤ u x :=
      Classical.byContradiction fun none =>
        h fun x hx => Classical.byContradiction fun e => none ⟨x,hx,e⟩
    obtain ⟨x,hx,bad⟩ := miss
    exact fun y hy => ⟨x,hx,(Nat.le_total _ _).resolve_right fun e => bad ⟨y,hy,e⟩⟩
  trans _ _ _ _ pq qr x hx := by
    obtain ⟨y,hy,xy⟩ := pq x hx
    obtain ⟨z,hz,yz⟩ := qr y hy
    exact ⟨z,hz,Nat.le_trans yz xy⟩
  certain _ _ _ := by simp [sure]

/-- Certainty comparisons determine the expected-utility ranking for
every pair of scales exactly when the prize set has at most two elements.
On two levels one can align the scales by positive affine maps. -/
theorem ordinal_iff_two (A : Type) :
    Ordinal (expectation A) ↔ ∀ x y z : A, x = y ∨ x = z ∨ y = z := by
  classical
  constructor
  · intro h x y z
    by_cases xy : x = y
    · exact .inl xy
    by_cases xz : x = z
    · exact .inr (.inl xz)
    by_cases yz : y = z
    · exact .inr (.inr yz)
    let u (w : A) := if w = x then 0 else if w = y then 3 else 5
    let p := sure y
    let q : Lottery A := ⟨[x,z],by simp⟩
    have e : EU u = EU (fun w => u w * u w) :=
      h u (fun w => u w * u w) (by funext a b; exact propext Nat.mul_self_lt_mul_self_iff.symm)
    have win : EU u p q := by simp [EU,p,q,sure,total,u,Ne.symm xy,Ne.symm xz,Ne.symm yz]
    rw [e] at win
    simp [EU,p,q,sure,total,u,Ne.symm xy,Ne.symm xz,Ne.symm yz] at win
  · intro small u v h
    have same (x y : A) : u x < u y ↔ v x < v y := Iff.of_eq (congrFun (congrFun h y) x)
    funext p q
    apply propext
    change EU u p q ↔ EU v p q
    suffices align : ∃ a b c d : Nat, 0 < a ∧ 0 < c ∧
        (fun x => a * u x + b) = (fun x => c * v x + d) by
      obtain ⟨a,b,c,d,ha,hc,e⟩ := align
      exact ((affine_iff u ha b (p,q)).symm.trans (by rw [e])).trans (affine_iff v hc d (p,q))
    by_cases moving : ∃ x y, u x < u y
    · obtain ⟨x,y,ux⟩ := moving
      have vx := (same x y).mp ux
      let a := v y - v x
      let c := u y - u x
      refine ⟨a,c * v x,c,a * u x,Nat.sub_pos_of_lt vx,Nat.sub_pos_of_lt ux,?_⟩
      funext z
      rcases small x y z with e | e | e
      · exact False.elim (Nat.ne_of_lt ux (congrArg u e))
      · subst z
        exact Nat.add_comm _ _
      · subst z
        have hu : u y = c + u x := (Nat.sub_add_cancel (Nat.le_of_lt ux)).symm
        have hv : v y = a + v x := (Nat.sub_add_cancel (Nat.le_of_lt vx)).symm
        rw [hu,hv,Nat.mul_add,Nat.mul_add]
        ac_rfl
    · obtain ⟨x,_⟩ := List.exists_mem_of_length_pos p.live
      refine ⟨1,v x,1,u x,by decide,by decide,?_⟩
      funext z
      have zx : ¬ u z < u x := fun k => moving ⟨z,x,k⟩
      have xz : ¬ u x < u z := fun k => moving ⟨x,z,k⟩
      have := same z x
      have := same x z
      omega

/-- An ordinal rule and a cardinal rule both exist even with full weak
orders and fixed verdicts on sure prizes. The conflict concerns requiring
one rule to use every ordinally equivalent scale as its utility scale. -/
theorem ordinal_conflict : Conflict (Ordinal (A := Nat)) Expected := by
  refine ⟨⟨worstPrize Nat,?_⟩,⟨expectation Nat,rfl⟩,?_⟩
  · intro u v h
    have same (x y : Nat) : u y ≤ u x ↔ v y ≤ v x := by
      have e : u x < u y ↔ v x < v y := Iff.of_eq (congrFun (congrFun h y) x)
      omega
    funext p q
    change (∀ x ∈ p.tickets, ∃ y ∈ q.tickets, u y ≤ u x) =
      (∀ x ∈ p.tickets, ∃ y ∈ q.tickets, v y ≤ v x)
    simp only [same]
  · rintro ⟨r,h,k⟩
    obtain ⟨⟨u,v⟩,o,n⟩ := risk_strict.converseFails
    have e : r.rank u = r.rank v := h u v o
    rw [show r.rank = EU from k] at e
    exact n e

end PhilLib.Preferences
