import PhilLib.Logic.Comparison
import PhilLib.Logic.Counterfactual

/-!
# Revision, expansion, and contraction

A state is a set of live worlds. It accepts q exactly when it entails q.
Inclusion between sets of accepted propositions reverses inclusion of states.
The Levi and Harper constructions below operate on this semantic representation.
The ranking is fixed for one change. Iterated rank updates are left unspecified.
-/

namespace PhilLib.BeliefRevision

open Comparison Counterfactual

variable {W : Type}

/-- A change operation for a fixed initial state, taking the input proposition as argument. -/
abbrev Change (W : Type) := Intension W → Intension W

/-- Expansion restricts the live worlds to those satisfying the input. -/
def expand (B p : Intension W) : Intension W := fun v => B v ∧ p v
/-- The event in which a proposition fails. -/
def complement (p : Intension W) : Intension W := fun v => ¬ p v

/-- Harper contraction retains exactly the commitments shared with revision by the negation. -/
def harper (B : Intension W) (R : Change W) : Change W :=
  fun p v => B v ∨ R (complement p) v

/-- Levi revision contracts by the negation before expanding by the input. -/
def levi (C : Change W) : Change W := fun p => expand (C (complement p)) p

/-- Every world selected by revision satisfies its input. -/
def Success (R : Change W) := ∀ p, Entails (R p) p
/-- Every previously live world satisfying the input survives revision. -/
def RevisionInclusion (B : Intension W) (R : Change W) := ∀ p, Entails (expand B p) (R p)
/-- Contraction retains every previously live world. -/
def ContractionInclusion (B : Intension W) (C : Change W) := ∀ p, Entails B (C p)
/-- Reintroducing the contracted proposition leaves only worlds from the original state. -/
def Recovery (B : Intension W) (C : Change W) := ∀ p, Entails (expand (C p) p) B

/-- Acceptance after Harper contraction is the intersection of the two sets of commitments. -/
theorem harper_acceptance (B : Intension W) (R : Change W) (p : Intension W) :
    Equivalent (Entails (harper B R p))
      (fun q => Entails B q ∧ Entails (R (complement p)) q) := by
  intro q
  constructor
  · exact fun h => ⟨fun v hv => h v (.inl hv), fun v hv => h v (.inr hv)⟩
  · rintro ⟨h, k⟩ v (hv | hv)
    · exact h v hv
    · exact k v hv

/-- Converting revision to contraction and back preserves precisely successful,
inclusion-respecting revision operators. No rank assumptions are needed. -/
theorem levi_harper_iff (B : Intension W) :
    Equivalent (fun R => levi (harper B R) = R)
      (fun R => Success R ∧ RevisionInclusion B R) := by
  intro R
  constructor
  · intro h
    constructor
    · intro p v hv
      rw [← h] at hv
      exact hv.2
    · intro p v hv
      rw [← h]
      exact ⟨.inl hv.1, hv.2⟩
  · rintro ⟨hs, hi⟩
    funext p v
    apply propext
    have nn : complement (complement p) = p := by
      funext u
      exact propext (Classical.not_not)
    change (B v ∨ R (complement (complement p)) v) ∧ p v ↔ R p v
    rw [nn]
    constructor
    · rintro ⟨hb | hr, hp⟩
      · exact hi p v ⟨hb, hp⟩
      · exact hr
    · exact fun hr => ⟨.inr hr, hs p v hr⟩

/-- Converting contraction to revision and back preserves precisely the operators
that lose commitments only and recover the old commitments upon re-expansion. -/
theorem harper_levi_iff (B : Intension W) :
    Equivalent (fun C => harper B (levi C) = C)
      (fun C => ContractionInclusion B C ∧ Recovery B C) := by
  intro C
  constructor
  · intro h
    constructor
    · intro p v hv
      rw [← h]
      exact .inl hv
    · rintro p v ⟨hc, hp⟩
      rw [← h] at hc
      exact hc.elim id (fun he => False.elim (he.2 hp))
  · rintro ⟨hi, hr⟩
    funext p v
    apply propext
    have nn : complement (complement p) = p := by
      funext u
      exact propext (Classical.not_not)
    change B v ∨ (C (complement (complement p)) v ∧ ¬ p v) ↔ C p v
    rw [nn]
    constructor
    · exact fun h => h.elim (hi p v) And.left
    · intro hc
      rcases Classical.em (p v) with hp | hp
      · exact .inl (hr p v ⟨hc, hp⟩)
      · exact .inr ⟨hc, hp⟩

/-- Revision selects the least-ranked input worlds in the row indexed by w. -/
def revise (r : W → W → Nat) (w : W) : Change W := closest r w

/-- The prior consists of all globally minimal worlds in the same row. -/
def prior (r : W → W → Nat) (w : W) : Intension W := revise r w (fun _ => True)

variable (r : W → W → Nat) (w : W)

/-- The input is accepted after revision, including vacuous acceptance for impossible inputs. -/
theorem ranked_success : Success (revise r w) := fun _ _ h => h.1

/-- Ranked revision preserves consistency exactly for satisfiable inputs. -/
theorem consistent_iff :
    Equivalent (fun p => ∃ v, revise r w p v) (fun p => ∃ v, p v) := by
  intro p
  constructor
  · rintro ⟨v, hv⟩
    exact ⟨v, hv.1⟩
  · exact closest_nonempty r w p

/-- Superexpansion in possible-world semantics. A minimal p-world satisfying q
is also minimal among the worlds satisfying both. -/
theorem superexpansion (p q : Intension W) :
    Implies (expand (revise r w p) q) (revise r w (expand p q)) :=
  fun _ h => ⟨⟨h.1.1, h.2⟩, fun u hu => h.1.2 u hu.1⟩

/-- If a best p-world satisfies q, adding q just filters the old selection.
The reverse direction of the equivalence is subexpansion under consistency. -/
theorem conditional_expansion (p q : Intension W)
    (live : ∃ v, expand (revise r w p) q v) :
    Equivalent (expand (revise r w p) q) (revise r w (expand p q)) := by
  obtain ⟨v, hv, hq⟩ := live
  intro u
  refine ⟨superexpansion r w p q u, ?_⟩
  intro hu
  exact ⟨⟨hu.1.1, fun z hz => Nat.le_trans (hu.2 v ⟨hv.1, hq⟩) (hv.2 z hz)⟩, hu.1.2⟩

/-- Every prior world consistent with the input survives revision. -/
theorem ranked_inclusion : RevisionInclusion (prior r w) (revise r w) :=
  fun _ _ hv => ⟨hv.2, fun u _ => hv.1.2 u trivial⟩

/-- Revision by an input compatible with the prior agrees with simple expansion. -/
theorem vacuity (p : Intension W) (live : ∃ v, expand (prior r w) p v) :
    Equivalent (expand (prior r w) p) (revise r w p) := by
  obtain ⟨u, hu, hp⟩ := live
  intro v
  exact ⟨ranked_inclusion r w p v,
    fun h => ⟨⟨trivial, fun z _ => Nat.le_trans (h.2 u hp) (hu.2 z trivial)⟩, h.1⟩⟩

/-- Ranked revision can be reconstructed from its Harper contraction. -/
theorem ranked_levi_harper : levi (harper (prior r w) (revise r w)) = revise r w :=
  (levi_harper_iff _ _).mpr ⟨ranked_success r w, ranked_inclusion r w⟩

/-- The contraction induced by ranked revision satisfies inclusion and recovery. -/
theorem ranked_contraction :
    ContractionInclusion (prior r w) (harper (prior r w) (revise r w)) ∧
    Recovery (prior r w) (harper (prior r w) (revise r w)) := by
  apply (harper_levi_iff _ _).mp
  rw [ranked_levi_harper]

/-- Contracting a nonvalid sentence leaves at least one counterexample open. -/
theorem contraction_success (p : Intension W) (hn : ¬ Valid p) :
    ¬ Entails (harper (prior r w) (revise r w) p) p := by
  have hex : ∃ v, complement p v := by
    apply Classical.byContradiction
    exact fun h => hn fun v => Classical.byContradiction fun he => h ⟨v, he⟩
  obtain ⟨v, hv⟩ := (consistent_iff r w _).mpr hex
  exact fun h => hv.1 (h v (.inr hv))

/-- Inclusion between input events is preserved between revised sets of live worlds. -/
def MonotoneInputs (R : Change W) := ∀ p q, Entails p q → Entails (R p) (R q)
/-- Each revised state entails each proposition or its negation, possibly both if empty. -/
def Decisive (R : Change W) :=
  ∀ p q, Entails (R p) q ∨ Entails (R p) (complement q)

/-- The union of two input events. -/
def either (p q : Intension W) : Intension W := fun v => p v ∨ q v

/-- Revision by a disjunction selects the first disjunct's result, the second's,
or their union. State union represents intersection of the resulting theories. -/
def DisjunctiveFactoring (R : Change W) := ∀ p q,
  R (either p q) = R p ∨ R (either p q) = R q ∨ R (either p q) = either (R p) (R q)

/-- The two supplementary AGM postulates expressed together in model sets. -/
def Supplementary (R : Change W) := ∀ p q,
  Entails (expand (R p) q) (R (expand p q)) ∧
  ((∃ v, expand (R p) q v) → Entails (R (expand p q)) (expand (R p) q))

/-- A semantic revision operation with success and consistency preservation. -/
abbrev RegularChange (W : Type) := {R : Change W //
  Success R ∧ ∀ p, (∃ v, p v) → ∃ v, R p v}

/-- If an input is strengthened to a proposition compatible with the old
selection, the supplementary postulates identify the result with that restriction. -/
theorem restrict_selection {R : Change W} (supp : Supplementary R)
    {p q : Intension W} (sub : Entails q p) (live : ∃ v, expand (R p) q v) :
    R q = expand (R p) q := by
  have eq : expand p q = q := by
    funext v
    exact propext ⟨And.right, fun hv => ⟨sub v hv, hv⟩⟩
  have h := supp p q
  rw [eq] at h
  funext v
  exact propext ⟨h.2 live v, h.1 v⟩

/-- In the full predicate semantics, disjunctive factoring is equivalent to
superexpansion and subexpansion together, given success and consistency preservation. -/
theorem factoring_iff_supplementary :
    Equivalent (fun R : RegularChange W => DisjunctiveFactoring R.val)
      (fun R => Supplementary R.val) := by
  rintro ⟨R, success, consistent⟩
  change DisjunctiveFactoring R ↔ Supplementary R
  constructor
  · intro factor p q
    have partition : either (expand p q) (expand p (complement q)) = p := by
      funext v
      apply propext
      constructor
      · exact fun h => h.elim And.left And.left
      · intro hp
        rcases Classical.em (q v) with h | h
        · exact .inl ⟨hp, h⟩
        · exact .inr ⟨hp, h⟩
    have f := factor (expand p q) (expand p (complement q))
    rw [partition] at f
    have no (v : W) (hv : R (expand p (complement q)) v) : ¬ q v :=
      (success _ v hv).2
    rcases f with eq | eq | eq <;> rw [eq]
    · exact ⟨fun _ h => h.1, fun _ v h => ⟨h, (success _ v h).2⟩⟩
    · exact ⟨fun v h => False.elim (no v h.1 h.2),
        fun ⟨v, h⟩ => False.elim (no v h.1 h.2)⟩
    · exact ⟨fun v h => h.1.elim id (fun hv => False.elim (no v hv h.2)),
        fun _ v h => ⟨.inl h, (success _ v h).2⟩⟩
  · intro supp p q
    let U := either p q
    have left (h : ∃ v, expand (R U) p v) :=
      restrict_selection supp (fun _ hv => Or.inl hv : Entails p U) h
    have right (h : ∃ v, expand (R U) q v) :=
      restrict_selection supp (fun _ hv => Or.inr hv : Entails q U) h
    have cover (v : W) (h : R U v) : p v ∨ q v := success U v h
    change R U = R p ∨ R U = R q ∨ R U = either (R p) (R q)
    by_cases hp : ∃ v, expand (R U) p v
    · by_cases hq : ∃ v, expand (R U) q v
      · right; right
        rw [left hp, right hq]
        funext v
        apply propext
        exact ⟨fun h => (cover v h).elim (fun pv => .inl ⟨h, pv⟩) (fun qv => .inr ⟨h, qv⟩),
          fun h => h.elim And.left And.left⟩
      · left
        rw [left hp]
        funext v
        exact propext ⟨fun h => ⟨h, (cover v h).resolve_right (fun h' => hq ⟨v, h, h'⟩)⟩,
          And.left⟩
    · by_cases hq : ∃ v, expand (R U) q v
      · right; left
        rw [right hq]
        funext v
        exact propext ⟨fun h => ⟨h, (cover v h).resolve_left (fun h' => hp ⟨v, h, h'⟩)⟩,
          And.left⟩
      · have empty (v : W) (h : R U v) : False :=
          (cover v h).elim (fun pv => hp ⟨v, h, pv⟩) (fun qv => hq ⟨v, h, qv⟩)
        left
        funext v
        apply propext
        refine ⟨fun h => (empty v h).elim, ?_⟩
        intro hv
        obtain ⟨u, hu⟩ := consistent U ⟨v, .inl (success p v hv)⟩
        exact (empty u hu).elim

/-- Ranked revision factors over disjunctions, including ties and impossible inputs. -/
theorem ranked_factoring : DisjunctiveFactoring (revise r w) := by
  let op : RegularChange W :=
    ⟨revise r w, ranked_success r w, fun p => (consistent_iff r w p).mpr⟩
  apply (factoring_iff_supplementary op).mpr
  intro p q
  exact ⟨superexpansion r w p q,
    fun live v => (conditional_expansion r w p q live v).mpr⟩

/-- Monotonicity in the input holds precisely when all alternatives tie.
Singleton inputs expose every world that a nonconstant ranking would discard. -/
theorem monotone_iff_flat :
    Equivalent (fun rank : W → W → Nat => MonotoneInputs (revise rank w))
      (fun rank => ∀ u v, rank w u = rank w v) := by
  intro rank
  constructor
  · intro h
    have minimal (u : W) : prior rank w u := by
      apply h (fun v => v = u) (fun _ => True) (fun _ _ => trivial) u
      exact ⟨rfl, fun v e => Nat.le_of_eq (congrArg (rank w) e.symm)⟩
    exact fun u v => Nat.le_antisymm ((minimal u).2 v trivial) ((minimal v).2 u trivial)
  · exact fun flat p q h u hu => ⟨h u hu.1, fun v _ => Nat.le_of_eq (flat u v)⟩

/-- Every revised state decides each proposition precisely when distinct worlds
never tie. This is conditional excluded middle under the ranked interpretation. -/
theorem decisive_iff_no_ties :
    Equivalent (fun rank : W → W → Nat => Decisive (revise rank w))
      (fun rank => ∀ u v, rank w u = rank w v → u = v) :=
  fun rank => cem_all_iff_noTies rank w

/-- On two worlds the flat and the injective rankings witness opposing commitments.
Input monotonicity and universal decisiveness cannot hold together. -/
theorem monotonicity_decisiveness_conflict :
    Conflict (fun rank : Bool → Bool → Nat => MonotoneInputs (revise rank false))
      (fun rank => Decisive (revise rank false)) := by
  refine ⟨⟨fun _ _ => 0, (monotone_iff_flat false _).mpr (fun _ _ => rfl)⟩, ?_, ?_⟩
  · refine ⟨fun _ b => if b then 1 else 0, (decisive_iff_no_ties false _).mpr ?_⟩
    intro u v
    cases u <;> cases v <;> simp
  · rintro ⟨rank, hm, hd⟩
    have e := (decisive_iff_no_ties false rank).mp hd false true
      ((monotone_iff_flat false rank).mp hm false true)
    cases e

end PhilLib.BeliefRevision
