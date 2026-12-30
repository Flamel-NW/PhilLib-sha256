import PhilLib.Epistemology.Coherence
import PhilLib.Epistemology.EvidenceBase
import PhilLib.Epistemology.Regress
import PhilLib.Epistemology.Tracking

/-! Local tests for the epistemology matrix. The extra assumptions are
specific to these comparisons and do not change the library definitions. -/

namespace PhilLibTest.EpistemologyMatrix
open PhilLib

section Neighborhood
open Tracking Counterfactual

-- A method that misrepresents just one false world detects any mismatch.
-- A true witness matters because the method can only present a world.
example {W : Type} (a : W) (rank : W → W → Nat) (r : Nat) (p : Intension W)
    (realized : ∃ u, p u) :
    (∀ seen, Sensitive ⟨a,rank,seen⟩ p ↔ Safe ⟨a,rank,seen⟩ r p) ↔
    ∀ w, ¬ p w → (closest rank a (fun v => ¬ p v) w ↔ rank a w ≤ r) := by
  classical
  constructor
  · intro agree w bad
    obtain ⟨u,good⟩ := realized
    let seen := fun v : W => if v = w then u else v
    have hit : Believes ⟨a,rank,seen⟩ w p := by simpa [Believes,seen] using good
    constructor
    · intro near
      apply Classical.byContradiction
      intro out
      apply (agree seen).mpr _ w near hit
      intro v inside h
      have ne : v ≠ w := fun e => out (e ▸ inside)
      simpa [Believes,seen,ne] using h
    · intro inside
      apply Classical.byContradiction
      intro far
      apply bad
      apply (agree seen).mp _ w inside hit
      intro v near h
      have ne : v ≠ w := fun e => far (e ▸ near)
      exact near.1 (by simpa [Believes,seen,ne] using h)
  · intro align seen
    constructor
    · intro sensitive w inside h
      exact Classical.byContradiction fun bad => sensitive w ((align w bad).mpr inside) h
    · intro safe w near h
      exact near.1 (safe w ((align w near.1).mp near) h)

-- If there is no true world the two tests always pass, even with disjoint regions.
example : (∀ seen : Unit → Unit, Sensitive ⟨(),fun _ _ => 1,seen⟩ (fun _ => False) ∧
    Safe ⟨(),fun _ _ => 1,seen⟩ 0 (fun _ => False)) ∧
    closest (fun _ _ => 1) () (fun _ => ¬ False) () ∧ ¬ (1 ≤ (0 : Nat)) :=
  ⟨fun _ => ⟨fun _ _ h => h,fun _ _ h => h⟩,⟨id,fun _ _ => Nat.le_refl _⟩,by decide⟩

end Neighborhood

section EvidenceTests
open Evidence Reliability

-- For a fixed classification the evidence must fix each proposition's rate
-- if *all* cutoffs are to produce evidentialist verdicts.
example {X P M F T : Type} [DecidableEq T] (s : Profile X P M) (kind : F → T)
    (sample : X → P → Sample F) :
    (∀ c, Evidentialist s (fun x p => Reliable kind c (sample x p))) ↔
    ∀ p x y, s.evidence x = s.evidence y →
      SameRate (score kind (sample x p)) (score kind (sample y p)) := by
  constructor
  · intro h p
    apply (all_cutoffs_iff s.evidence (fun x => score kind (sample x p))).mp
    exact fun c x y e => congrFun (h c x y e) p
  · intro h c x y e
    exact funext fun p =>
      (all_cutoffs_iff s.evidence (fun x => score kind (sample x p))).mpr (h p) c x y e

-- At a single cutoff only the resulting verdict must agree.
example {X P M F T : Type} [DecidableEq T] (s : Profile X P M) (kind : F → T)
    (sample : X → P → Sample F) (c : Rate) :
    Evidentialist s (fun x p => Reliable kind c (sample x p)) ↔
      ∀ p, ¬ Diverges s.evidence (fun x => Reliable kind c (sample x p)) := by
  constructor
  · rintro h p ⟨x,y,e,a,b⟩
    exact b (Eq.mp (congrFun (h x y e) p) a)
  · intro h x y e
    apply funext
    intro p
    apply propext
    exact ⟨fun a => Classical.byContradiction fun b => h p ⟨x,y,e,a,b⟩,
      fun b => Classical.byContradiction fun a => h p ⟨y,x,e.symm,b,a⟩⟩

-- Keep both samples and both knowledge sets fixed. Vary total evidence.
example : ∃ j : Bool → Unit → Prop, (∀ x p, j x p ↔ Reliable id standard (environment x)) ∧
    EvidenceIsKnowledge (pair (fun x => x = true)) ∧
    Evidentialist (pair (fun x => x = true)) j ∧
    ¬ Evidentialist (pair (fun _ => True)) j := by
  refine ⟨fun x _ => x = true, ?_,fun _ _ => Iff.rfl,Determines.refl _,?_⟩
  · intro x p
    cases p
    cases x <;> unfold Reliable Meets <;> decide
  · intro fixed
    exact Bool.false_ne_true (Eq.mp (congrFun (fixed true false rfl) ()) rfl)

end EvidenceTests

section Reasons
open Regress Coherence

-- When the other claims entail each nonbasic claim, only the basic claims
-- still require the deletion test. Finite routes alone say nothing about entailment.
example (s : System) {W : Type} (b : s.Claim → Intension W)
    (supported : ∀ i, ¬ s.basic i → Entails (Without b i) (b i)) :
    Deductive b ↔ Consistent b ∧ ∀ i, s.basic i → Entails (Without b i) (b i) := by
  constructor
  · exact fun h => ⟨h.1,fun i _ => h.2 i⟩
  · rintro ⟨hc,h⟩
    refine ⟨hc,fun i => ?_⟩
    by_cases basic : s.basic i
    · exact h i basic
    · exact supported i basic

-- The conjunction is basic. Each conjunct can cite it as a sufficient reason.
-- A logical consequence of the rest may still be basic in the reason graph.
private def rootedTriple : System where
  Claim := Claim
  start := .first
  basic i := i = .both
  reason i j := i ≠ .both ∧ j = .both
  terminal := fun _ e _ h => h.1 e
  continueAt := fun _ h => ⟨.both,h,rfl⟩

example : Foundations rootedTriple ∧ Deductive (triple true) ∧
    ∀ i j, rootedTriple.reason i j → Entails (triple true j) (triple true i) := by
  refine ⟨?_,triple_coherent true,?_⟩
  · intro i
    by_cases h : i = Claim.both
    · exact Rooted.base i h
    · exact Rooted.step i Claim.both ⟨h,rfl⟩ (Rooted.base _ rfl)
  · rintro i j ⟨ne,rfl⟩ w h
    change Claim at i
    cases i with
    | first => exact h.1
    | second => exact h.2
    | both => exact False.elim (ne rfl)

-- A stronger reading forbids any basic claim entailed by the others.
example (s : System) {W : Type} (b : s.Claim → Intension W)
    (exclusive : ∀ i, s.basic i → ¬ Entails (Without b i) (b i)) (hc : Deductive b) :
    ¬ Foundations s := by
  intro hf
  have noRoot : ∀ i, Rooted s i → False := by
    intro i hi
    induction hi with
    | base j h => exact exclusive j h (hc.2 j)
    | step _ _ _ _ ih => exact ih
  exact noRoot s.start (hf s.start)

end Reasons

-- The two sides of the last incompatibility can each hold under exclusivity.
-- The family at the singleton node is contingent. The cycle repeats one content.
open Regress Coherence in
example :
    (∃ (s : System) (b : s.Claim → Intension Bool), Foundations s ∧ Consistent b ∧
      ∀ i, s.basic i → ¬ Entails (Without b i) (b i)) ∧
    (∃ (s : System) (b : s.Claim → Intension Bool), Deductive b ∧
      ∀ i, s.basic i → ¬ Entails (Without b i) (b i)) := by
  constructor
  · refine ⟨baseOnly,fun _ w => w = true,foundations_of_termination _ base_terminates,
      ⟨true,fun _ => rfl⟩,?_⟩
    intro i _ h
    apply Bool.false_ne_true
    apply h false
    exact fun j ne => False.elim (ne (Subsingleton.elim (α := Unit) j i))
  · refine ⟨circle,fun _ w => w = true,⟨⟨true,fun _ => rfl⟩,?_⟩,fun _ h => h.elim⟩
    intro i w others
    change Bool at i
    have other : (!i) ≠ i := by cases i <;> decide
    exact others (!i) other

-- Different scores can pass the same threshold.
open Reliability in
example : ∃ a b : Sample Unit, Reliable id standard a ∧ Reliable id standard b ∧
    ¬ SameRate (score id a) (score id b) := by
  refine ⟨environment true,⟨⟨(),false⟩, List.replicate 3 ⟨(),true⟩⟩,?_⟩
  unfold Reliable Meets SameRate
  decide

end PhilLibTest.EpistemologyMatrix
