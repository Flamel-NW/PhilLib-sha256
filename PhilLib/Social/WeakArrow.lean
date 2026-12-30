import PhilLib.Social.Domain

/-!
# Arrow with individual indifference

Restrict a rule to strict profiles to identify a decisive voter. To
transport that voter's authority to a tied profile, insert a spare
alternative below the first option and strictly on one side of the
second for every voter. Pair independence now uses both directions.
-/

namespace PhilLib.SocialChoice.Weak
open Comparison

variable {A V : Type}

/-- Each voter reports the strict part of a weak order. -/
abbrev Reports (V A : Type) := V → WeakBallot A

/-- The output gives strict comparisons, permitting social indifference. -/
abbrev Rule (V A : Type) := Reports V A → Preference A

/-- Arrow's positive conditions in a weak-order formulation with strict unanimity. -/
structure Admissible (F : Rule V A) : Prop where
  order : ∀ p, ∃ b : WeakBallot A, b.above = F p
  pareto : ∀ p x y, x ≠ y → (∀ i, (p i).above x y) → F p x y
  pair : ∀ p q x y, (∀ i, (p i).above x y ↔ (q i).above x y) →
    (∀ i, (p i).above y x ↔ (q i).above y x) → (F p x y ↔ F q x y)

/-- A dictator binds society on each strict comparison. -/
def Binds (F : Rule V A) := ∃ i, ∀ p x y, (p i).above x y → F p x y

/-- Literal projection requires preserving indifference as well. -/
def Copies (F : Rule V A) := ∃ i, ∀ p, F p = (p i).above

/-- Regard a strict report as a weak one without ties. -/
def embed (b : Ballot A) : WeakBallot A where
  above := b.above
  irrefl := b.law.irrefl
  trans _ _ _ := b.law.trans
  split x y z e := by
    by_cases h : x = y
    · exact .inr (h ▸ e)
    exact (b.law.total h).imp_right fun a => b.law.trans a e

/-- On strict inputs the two-direction test reduces to the original Arrow rule. -/
theorem restrict_rule {F : Rule V A} (h : Admissible F) :
    ArrowRule (fun p => F (fun i => embed (p i))) := by
  refine ⟨?_,fun p => h.pareto (fun i => embed (p i)),(strict_iia_iff _).mpr ?_⟩
  · constructor
    · intro p
      obtain ⟨b,e⟩ := h.order (fun i => embed (p i))
      rw [← e]
      exact b.irrefl
    · intro p
      obtain ⟨b,e⟩ := h.order (fun i => embed (p i))
      rw [← e]
      exact b.trans
    · intro p
      obtain ⟨b,e⟩ := h.order (fun i => embed (p i))
      rw [← e]
      exact b.split
  · exact fun p q => h.pair (fun i => embed (p i)) (fun i => embed (q i))

/-- Equal ranks induce indifference. -/
def byScore (u : A → Nat) : WeakBallot A :=
  ⟨fun x y => u x < u y,fun _ => Nat.lt_irrefl _,fun _ _ _ => Nat.lt_trans,
    fun x y _ a => (Nat.lt_or_ge (u x) (u y)).imp_right fun b => Nat.lt_of_le_of_lt b a⟩

/-- Preserve the comparison on x,y. Put z between them if x wins,
and last otherwise. The strict companion profile agrees on z,y. -/
theorem insert (b : WeakBallot A) (base : Ballot A) {x y z : A}
    (xy : x ≠ y) (zx : z ≠ x) (zy : z ≠ y) :
    ∃ (q : WeakBallot A) (s : Ballot A),
      (b.above x y ↔ q.above x y) ∧ (b.above y x ↔ q.above y x) ∧
      q.above x z ∧ (q.above z y ↔ s.above z y) ∧ (q.above y z ↔ s.above y z) ∧
      (b.above x y → s.above z y) := by
  by_cases h : b.above x y
  · let t := base.firstThree x z y
    have a := base.triple zx.symm zy xy
    exact ⟨embed t,t,iff_of_true h a.2.2,
      iff_of_false (Preference.asym_of_irrefl_trans b.irrefl b.trans h) (t.law.asym a.2.2),
      a.1,Iff.rfl,Iff.rfl,fun _ => a.2.1⟩
  let s := base.firstThree y x z
  have a := base.triple xy.symm zx.symm zy.symm
  by_cases e : b.above y x
  · exact ⟨embed s,s,iff_of_false h (s.law.asym a.1),iff_of_true e a.1,
      a.2.1,Iff.rfl,Iff.rfl,fun u => (h u).elim⟩
  classical
  let q := byScore (fun i => if i = z then 1 else 0)
  have u : q.above x z := by simp [q,byScore,zx.symm]
  have v : q.above y z := by simp [q,byScore,zy.symm]
  exact ⟨q,s,iff_of_false h (by simp [q,byScore,zx.symm,zy.symm]),
    iff_of_false e (by simp [q,byScore,zx.symm,zy.symm]), u,
    iff_of_false (Preference.asym_of_irrefl_trans q.irrefl q.trans v) (s.law.asym a.2.2),
    iff_of_true v a.2.2,fun t => (h t).elim⟩

/-- Weak-order Arrow theorem with separate satisfiability addressed below.
The proof uses only the strict restriction and auxiliary profiles. -/
theorem dictatorship (d : Agenda A) (r : Roll V) :
    Implies (Admissible (V := V) (A := A)) Binds := by
  intro F h
  obtain ⟨i,k⟩ := (restrict_rule h).dictator d r
  refine ⟨i,?_⟩
  intro p x y pref
  have xy : x ≠ y := by rintro rfl; exact (p i).irrefl x pref
  obtain ⟨z,zx,zy⟩ := d.spare x y
  have aux (j : V) := insert (p j) d.base xy zx zy
  let q := fun j => (aux j).choose
  let s := fun j => (aux j).choose_spec.choose
  have a (j : V) := (aux j).choose_spec.choose_spec
  apply (h.pair p q x y (fun j => (a j).1) (fun j => (a j).2.1)).mpr
  have xz := h.pareto q x z zx.symm (fun j => (a j).2.2.1)
  have sy := k s z y ((a i).2.2.2.2.2 pref)
  have zy' := (h.pair q (fun j => embed (s j)) z y (fun j => (a j).2.2.2.1)
    (fun j => (a j).2.2.2.2.1)).mpr sy
  obtain ⟨b,e⟩ := h.order q
  rw [← e] at xz zy' ⊢
  exact b.trans x z y xz zy'

/-- A projection is a weak-order rule satisfying all three requirements. -/
theorem projection : Implies (Copies (V := V) (A := A)) Admissible := by
  rintro F ⟨i,e⟩
  constructor
  · exact fun p => ⟨p i,(e p).symm⟩
  · intro p x y _ u
    rw [e]
    exact u i
  · intro p q x y a _
    rw [e p,e q]
    exact a i

/-- A fixed priority order resolves the chosen voter's ties. -/
def priority (b : Ballot A) (p : WeakBallot A) : WeakBallot A where
  above x y := p.above x y ∨ (¬ p.above y x ∧ b.above x y)
  irrefl x := fun h => h.elim (p.irrefl x) (fun k => b.law.irrefl x k.2)
  trans x y z := by
    have := p.trans x y z
    have := p.split x z y
    have := p.split y x z
    have := p.split z y x
    have := @b.law.trans x y z
    grind
  split x y z := by
    have := p.split x y z
    have := p.trans z y x
    have := p.split y z x
    have := p.split z x y
    have := (embed b).split x y z
    simp only [embed] at this
    grind

/-- Strict decisiveness need not imply exact projection even among admissible rules. -/
theorem projection_strict (d : Agenda A) (i : V) :
    Strict (Copies (V := V) (A := A)) Admissible := by
  let F : Rule V A := fun p => (priority d.base (p i)).above
  refine ⟨projection,⟨F,?_,?_⟩,fun p => (p i).above,i,fun _ => rfl⟩
  · refine ⟨fun p => ⟨_,rfl⟩,fun _ _ _ _ u => .inl (u i),?_⟩
    intro p q x y e f
    exact or_congr (e i) (and_congr (not_congr (f i)) Iff.rfl)
  · rintro ⟨j,h⟩
    let p : Reports V A := fun _ => byScore (fun _ => 0)
    have fail (x y : A) (a : d.base.above x y) : False := by
      have win : F p x y := Or.inr ⟨Nat.lt_irrefl _,a⟩
      rw [h p] at win
      exact Nat.lt_irrefl _ win
    exact (d.base.law.total d.ab).elim (fail _ _) (fail _ _)

/-- All requirements together exclude non-dictatorship also with tied reports. -/
theorem conflict (d : Agenda A) (r : Roll V) (i : V) :
    Conflict (Admissible (V := V) (A := A)) (fun F => ¬ Binds F) := by
  refine ⟨(projection_strict d i).converseFails.imp (fun _ a => a.1),
    ⟨fun _ _ _ => False,?_⟩,fun ⟨F,h,k⟩ => k (dictatorship d r F h)⟩
  rintro ⟨j,e⟩
  exact e (fun _ => embed (d.base.firstThree d.a d.b d.c)) _ _ (d.base.triple d.ab d.bc d.ac).1

end PhilLib.SocialChoice.Weak
