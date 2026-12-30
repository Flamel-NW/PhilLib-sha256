import PhilLib.Social.Arrow

/-!
# Changes to the domain of Arrow and majority comparisons

A sufficient condition on triples rules out the Condorcet cycle. Allowing
individual ties changes how much information independence permits.
-/

namespace PhilLib.SocialChoice
open Comparison
variable {A : Type}

/-- Three submitted strict rankings. -/
abbrev Trio (A : Type) := Ballot A × Ballot A × Ballot A

/-- The majority relation of the original Condorcet module. -/
def tally (t : Trio A) := majority t.1.above t.2.1.above t.2.2.above

/-- No voter puts y below both x and z. -/
def NeverLast (t : Trio A) (x y z : A) :=
  ∀ p ∈ [t.1,t.2.1,t.2.2], ¬ (p.above x y ∧ p.above z y)

/-- Every triple contains a candidate never ranked last within that triple. -/
def Protected (t : Trio A) := ∀ x y z, x ≠ y → y ≠ z → x ≠ z →
  NeverLast t x y z ∨ NeverLast t y z x ∨ NeverLast t z x y

/-- Absence of a valley on a common strict axis. -/
def Peaks (axis : Ballot A) (t : Trio A) :=
  ∀ x y z, axis.above x y → axis.above y z → NeverLast t x y z

/-- The middle of each triple on the axis supplies the required candidate. -/
theorem peaks_protect (a : Ballot A) : Implies (Peaks a) Protected := by
  intro t h x y z xy yz xz
  have rev (i j k : A) (r : NeverLast t i j k) : NeverLast t k j i :=
    fun p hp u => r p hp u.symm
  rcases a.law.total xy with l | l
  · rcases a.law.total yz with b | b
    · exact .inl (h _ _ _ l b)
    rcases a.law.total xz with c | c
    · exact .inr (.inl (rev _ _ _ (h _ _ _ c b)))
    · exact .inr (.inr (h _ _ _ c l))
  · rcases a.law.total xz with b | b
    · exact .inr (.inr (rev _ _ _ (h _ _ _ l b)))
    rcases a.law.total yz with c | c
    · exact .inr (.inl (h _ _ _ c b))
    · exact .inl (rev _ _ _ (h _ _ _ c l))

/-- Two majorities intersect. The common voter puts the end of the chain last. -/
theorem last_obstruction (t : Trio A) {x y z : A}
    (a : tally t x y) (b : tally t z x) : ¬ NeverLast t x y z := by
  intro h
  have force (p : Ballot A) (hp : p ∈ [t.1,t.2.1,t.2.2]) :
      ¬ (p.above x y ∧ p.above z x) :=
    fun r => h p hp ⟨r.1,p.law.trans r.2 r.1⟩
  have := force t.1 (by simp)
  have := force t.2.1 (by simp)
  have := force t.2.2 (by simp)
  unfold tally majority at a b
  grind

/-- Protecting some alternative in each triple prohibits every majority triangle. -/
theorem protected_order : Implies (Protected (A := A)) (fun t => StrictRanking (tally t)) := by
  intro t h
  have asym := @majority_asym A t.1.above t.2.1.above t.2.2.above t.1.law t.2.1.law t.2.2.law
  have irr (x : A) (a : tally t x x) := asym a a
  have total (x y : A) (ne : x ≠ y) : tally t x y ∨ tally t y x := by
    have := t.1.law.total ne
    have := t.2.1.law.total ne
    have := t.2.2.law.total ne
    unfold tally majority
    grind
  refine ⟨irr, ?_, fun {x y} => total x y⟩
  intro x y z xy yz
  have a : x ≠ y := by rintro rfl; exact irr _ xy
  have b : y ≠ z := by rintro rfl; exact irr _ yz
  have c : x ≠ z := by rintro rfl; exact asym xy yz
  apply (total x z c).resolve_right
  intro zx
  exact (h x y z a b c).elim (last_obstruction t xy zx)
    (fun u => u.elim (last_obstruction t yz xy) (last_obstruction t zx yz))

/-- A common axis restores transitive majority for three voters. -/
theorem peaks_order (a : Ballot A) : Implies (Peaks a) (fun t => StrictRanking (tally t)) :=
  fun t h => protected_order t (peaks_protect a t h)

namespace Condorcet

/-- The original three rankings as certified ballots. -/
def cyclic : Trio Candidate :=
  (⟨_,individual_orders.1⟩, ⟨_,individual_orders.2.1⟩, ⟨_,individual_orders.2.2⟩)

/-- Individual rationality does not guarantee an ordered majority. -/
theorem order_strict :
    Strict (fun t : Trio Candidate => StrictRanking (tally t))
      (fun t => StrictRanking t.1.above ∧ StrictRanking t.2.1.above ∧ StrictRanking t.2.2.above) := by
  refine ⟨fun t _ => ⟨t.1.law,t.2.1.law,t.2.2.law⟩,
    ⟨cyclic,individual_orders,fun h => not_transitive (fun _ _ _ => h.trans)⟩, ?_⟩
  let p := cyclic.1
  have e : tally (p,p,p) = p.above := by
    funext x y
    simp [tally, majority]
  exact ⟨(p,p,p), e.symm ▸ p.law⟩

/-- The original cycle is outside every common single-peaked domain. -/
theorem cycle_excluded :
    Separates (fun t : Trio Candidate => ¬ StrictRanking (tally t))
      (fun t => ∃ a, Peaks a t) :=
  ⟨cyclic,fun h => not_transitive (fun _ _ _ => h.trans),
    fun ⟨a,h⟩ => not_transitive (fun _ _ _ => (peaks_order a cyclic h).trans)⟩

end Condorcet

/-- Agreement on the whole restriction to a pair in Arrow's strict domain. -/
def PairIndependence {V : Type} (f : Welfare V A) :=
  ∀ p q x y, (∀ i, (p i).above x y ↔ (q i).above x y) →
    (∀ i, (p i).above y x ↔ (q i).above y x) → (f p x y ↔ f q x y)

/-- Strict ballots supply the missing bit. No assumption about social
ties is needed, and the diagonal follows from irreflexivity. -/
theorem strict_iia_iff {V : Type} :
    Equivalent (IIA (V := V) (A := A)) PairIndependence := by
  intro f
  refine ⟨fun h p q x y e _ => h p q x y e, fun h p q x y e => h p q x y e ?_⟩
  intro i
  by_cases xy : x = y
  · subst y
    exact e i
  · exact ((p i).law.reverse_iff xy).trans
      ((not_congr (e i)).trans ((q i).law.reverse_iff xy).symm)

/-- The strict part of an individual weak order can leave distinct candidates tied. -/
structure WeakBallot (A : Type) where
  above : Preference A
  irrefl : ∀ x, ¬ above x x
  trans : ∀ x y z, above x y → above y z → above x z
  split : ∀ x y z, above x z → above x y ∨ above y z

/-- Only one directional bit about the input pair is available. -/
def OneBit (x y : A) (test : WeakBallot A → Prop) :=
  ∀ p q : WeakBallot A, (p.above x y ↔ q.above x y) → (test p ↔ test q)

/-- Independence for an output on one pair with both bits of a weak ballot available. -/
def BothBits (x y : A) (test : WeakBallot A → Prop) :=
  ∀ p q : WeakBallot A, (p.above x y ↔ q.above x y) →
    (p.above y x ↔ q.above y x) → (test p ↔ test q)

/-- With ties, a comparison can depend only on the pair and still require both directions. -/
theorem weak_iia : Strict (OneBit false true) (BothBits false true) := by
  let tie : WeakBallot Bool := ⟨fun _ _ => False, fun _ => id, fun _ _ _ a => a.elim,
    fun _ _ _ a => a.elim⟩
  let up : WeakBallot Bool := ⟨fun x y => x = true ∧ y = false,
    by grind, by grind, by grind [cases Bool]⟩
  refine ⟨fun _ h p q e _ => h p q e, ⟨fun p => p.above true false,
    fun _ _ _ k => k, ?_⟩, ⟨fun _ => True, fun _ _ _ => Iff.rfl⟩⟩
  intro h
  exact (h tie up (iff_of_false id (fun e => Bool.false_ne_true e.1))).mpr ⟨rfl,rfl⟩

end PhilLib.SocialChoice
