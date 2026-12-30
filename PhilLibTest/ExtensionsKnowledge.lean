import PhilLib.Epistemology.BeliefScope
import PhilLib.Epistemology.CausalKnowledge
import PhilLib.Epistemology.FalseLemmas
import PhilLib.Epistemology.Standards

/-! # Extensions of the four knowledge comparisons -/

namespace PhilLibTest.ExtensionsKnowledge
open PhilLib Comparison

namespace PremiseTests
open FalseLemmas CausalKnowledge

-- The history concerns this target fact and this belief token. No graph is
-- recovered from the subject's information sets.
def Aligned {E : Type} (e : Episode) (m : History E) :=
  (m.obtains ↔ e.target e.actual) ∧
  (m.believed ↔ Box e.model.belief e.target e.actual)

-- Even with fixed endpoints, actual links and warrant, changing reconstruction changes the causal verdict at any JTB.
-- extension: premise-tests
example (e : Episode) (j : Tripartite e) :
    ∃ m n : History Event, Aligned e m ∧ Aligned e n ∧ m.causes = n.causes ∧
      m.warranted = n.warranted ∧ Bare m ∧ Bare n ∧ Appropriate m ∧ ¬ Appropriate n := by
  have align (p : Prop) : Aligned e (report p True) :=
    ⟨⟨fun _ => j.1, fun _ => trivial⟩, ⟨fun _ => j.2.1, fun _ => trivial⟩⟩
  exact ⟨_, _, align True, align False, rfl, rfl, report_bare _ _, report_bare _ _,
    (report_iff (True, True)).mpr ⟨trivial, trivial⟩,
    fun h => ((report_iff (False, True)).mp h).1⟩

-- Every accepted production route ends with a link, including the belief branch of a common cause.
private theorem lastLink {E : Type} {m : History E} (h : Appropriate m) :
    ∃ a, Link m a m.formation := by
  have last {x : E} (p : Path (Link m) x m.formation) : ∃ a, Link m a m.formation := by
    cases p with
    | edge e | more _ e => exact ⟨_, e⟩
  exact h.2.elim last (fun ⟨_, _, p⟩ => last p)

-- Sufficient coverage requires that each premise used be tracked by reconstruction on every possible final step.
-- extension: premise-tests
example {E : Type} (e : Episode) (m : History E) (align : Aligned e m)
    (justified : Box e.model.normal e.target e.actual)
    (coverage : ∀ p, e.used p → ∀ a, m.causes a m.formation →
      m.inferential a m.formation ∧ (m.reconstructed a m.formation → p e.actual))
    (causal : Appropriate m) : Augmented e := by
  obtain ⟨a, link⟩ := lastLink causal
  refine ⟨⟨align.1.mp causal.1.1, align.2.mp causal.1.2, justified⟩, ?_⟩
  intro p used
  obtain ⟨step, ok⟩ := coverage p used a link.1
  exact ok (link.2.2 step).1

-- The same licensed deduction can have a true or a false premise, with all
-- hiring outcomes still available for the separate relevance test.
private def hire (x : Job.Candidate) (wide : Prop) : Episode :=
  { Job.inference (fun _ => wide) with
    actual := (⟨x, fun _ => 10⟩ : Job.World)
    supported := by
      rintro _ rfl
      exact ⟨fun _ h => h, fun _ h => h⟩ }

private theorem hireJTB (x : Job.Candidate) (wide : Prop) : Tripartite (hire x wide) :=
  ⟨rfl, fun _ h => Job.entailment _ h, fun _ h => Job.entailment _ h⟩

private theorem verdicts (x : Job.Candidate) (wide : Prop) :
    (Appropriate (report (Clean (hire x wide)) True) ↔ x = .jones) ∧
    (Relevant (hire x wide) ↔ ¬ wide) := by
  constructor
  · rw [show Appropriate (report (Clean (hire x wide)) True) ↔ _ from
      report_iff (Clean (hire x wide), True)]
    constructor
    · exact fun h => (h.1 Job.premise rfl).1
    · intro eq
      refine ⟨?_, trivial⟩
      rintro _ rfl
      exact ⟨eq, rfl⟩
  · constructor
    · exact fun h w => (by decide : (9 : Nat) ≠ 10)
        (h.2 (⟨.smith, fun _ => 9⟩ : Job.World) (.inr (.inr w)))
    · intro no
      refine ⟨(hireJTB x wide).2.1, ?_⟩
      rintro _ (rfl | hp | ha)
      · exact (hireJTB x wide).1
      · exact Job.entailment _ hp
      · exact (no ha).elim

-- On a stipulated warranted report tracking the sole hiring premise, causal adequacy and relevance vary independently.
-- extension: premise-tests
example : Independent
    (fun t : Job.Candidate × Prop => Appropriate (report (Clean (hire t.1 t.2)) True))
    (fun t => Relevant (hire t.1 t.2)) ∧
    ∀ x w, Tripartite (hire x w) ∧ (hire x w).used Job.premise ∧
      Aligned (hire x w) (report (Clean (hire x w)) True) := by
  refine ⟨⟨⟨⟨(.jones, True), (verdicts _ _).1.mpr rfl,
    fun h => (verdicts _ _).2.mp h trivial⟩,
    ⟨(.smith, False), (verdicts _ _).2.mpr id, fun h => ?_⟩⟩,
    ⟨(.jones, False), (verdicts _ _).1.mpr rfl, (verdicts _ _).2.mpr id⟩,
    ⟨(.smith, True), fun h => ?_, fun h => (verdicts _ _).2.mp h trivial⟩⟩, ?_⟩
  · cases (verdicts _ _).1.mp h
  · cases (verdicts _ _).1.mp h
  · exact fun x w => ⟨hireJTB x w, rfl, ⟨fun _ => (hireJTB x w).1, fun _ => trivial⟩,
      ⟨fun _ => (hireJTB x w).2.1, fun _ => trivial⟩⟩

end PremiseTests

namespace ProcessCutoffs
open Standards Reliability

variable {X P M F T : Type} [DecidableEq T]

-- The classifier is fixed within each case, including across its recorded contents.
def Agrees (b : Bridge X P M F) (k : X → F → T) (c : Rate) :=
  Compatible (Evidence.Evidentialist b.profile)
    (fun j => ∀ x p a, b.token x p a → (j x p ↔ Reliable (k x) c a))

private theorem agrees_iff (b : Bridge X P M F) (k : X → F → T) (c : Rate) :
    Agrees b k c ↔ ∀ x y p a d, b.profile.evidence x = b.profile.evidence y →
      b.token x p a → b.token y p d → Reliable (k x) c a → Reliable (k y) c d := by
  constructor
  · rintro ⟨j, fixed, ok⟩ x y p a d e u v h
    exact (ok _ _ _ v).mp (Eq.mp (congrFun (fixed x y e) p) ((ok _ _ _ u).mpr h))
  · intro h
    let fits := fun base p =>
      ∃ x a, b.profile.evidence x = base ∧ b.token x p a ∧ Reliable (k x) c a
    refine ⟨Evidence.Fit b.profile fits, Evidence.fit_evidentialist _ _, ?_⟩
    intro y p d v
    exact ⟨fun ⟨x, a, e, u, t⟩ => h x y p a d e u v t, fun t => ⟨y, d, rfl, v, t⟩⟩

-- Local classifiers can be selected exactly when each evidence class admits one verdict vector realizable in every case.
-- extension: process-cutoffs
example (b : Bridge X P M F) (allowed : X → (F → T) → Prop) (c : Rate) :
    (∃ k, (∀ x, allowed x (k x)) ∧ Agrees b k c) ↔
    ∀ e : P → Prop, ∃ v : P → Prop, ∀ x, b.profile.evidence x = e →
      ∃ f, allowed x f ∧ ∀ p a, b.token x p a → (v p ↔ Reliable f c a) := by
  constructor
  · rintro ⟨k, valid, j, fixed, ok⟩ e
    by_cases seen : ∃ y, b.profile.evidence y = e
    · obtain ⟨y, rfl⟩ := seen
      refine ⟨j y, fun x same => ⟨k x, valid x, ?_⟩⟩
      exact fun p a ha => (Iff.of_eq (congrFun (fixed y x same.symm) p)).trans (ok x p a ha)
    · exact ⟨fun _ => False, fun x same => (seen ⟨x, same⟩).elim⟩
  · intro h
    let fit := fun e => Classical.choose (h e)
    have sel := fun x => Classical.choose_spec (h (b.profile.evidence x)) x rfl
    let k := fun x => Classical.choose (sel x)
    exact ⟨k, fun x => (Classical.choose_spec (sel x)).1, Evidence.Fit b.profile fit,
      Evidence.fit_evidentialist _ _, fun x => (Classical.choose_spec (sel x)).2⟩

-- Holding the case choices fixed across all thresholds recovers numerical agreement on duplicate evidence.
-- extension: process-cutoffs
example (b : Bridge X P M F) (k : X → F → T) :
    (∀ c, Agrees b k c) ↔ ∀ x y p a d, b.profile.evidence x = b.profile.evidence y →
      b.token x p a → b.token y p d → SameRate (score (k x) a) (score (k y) d) := by
  constructor
  · intro h x y p a d e u v
    exact Nat.le_antisymm
      ((agrees_iff _ _ _).mp (h (score (k x) a)) x y p a d e u v (Nat.le_refl _))
      ((agrees_iff _ _ _).mp (h (score (k y) d)) y x p d a e.symm v u (Nat.le_refl _))
  · intro h c
    apply (agrees_iff _ _ _).mpr
    exact fun x y p a d e u v pass => lower_cutoff pass _ (Nat.le_of_eq (h x y p a d e u v))

-- At the current feature the scores are 1 and 0. Pooling the other feature
-- changes them to one half and three quarters respectively.
private def sample (x : Bool) : Sample Bool :=
  ⟨⟨false, x⟩, if x then [⟨true, false⟩] else List.replicate 3 ⟨true, true⟩⟩

private def twins : Bridge Bool Unit Unit Bool where
  profile := Evidence.pair (fun _ => False)
  token x _ a := a = sample x
  aligned := by rintro _ _ _ rfl; exact Iff.rfl

private theorem pair_iff (k : Bool → Bool → Bool) (c : Rate) :
    Agrees twins k c ↔
    (Reliable (k true) c (sample true) ↔ Reliable (k false) c (sample false)) := by
  constructor
  · intro h
    have p := (agrees_iff _ _ _).mp h
    exact ⟨p true false () _ _ rfl rfl rfl, p false true () _ _ rfl rfl rfl⟩
  · intro h
    apply (agrees_iff _ _ _).mpr
    rintro x y _ _ _ _ rfl rfl
    cases x <;> cases y
    · exact id
    · exact h.mpr
    · exact h.mp
    · exact id

private def kind (fine x : Bool) := fine && x

private theorem normalize (k : Bool → Bool) (x : Bool) (c : Rate) :
    Reliable k c (sample x) ↔ Reliable (kind (k true != k false)) c (sample x) := by
  have eq : population k (sample x) = population (kind (k true != k false)) (sample x) := by
    have test : (fun t : Token Bool => k t.features == k false) =
        (fun t => kind (k true != k false) t.features == kind (k true != k false) false) := by
      funext t
      cases t.features <;> cases k true <;> cases k false <;> rfl
    simp only [population, sample, test]
  simp only [Reliable, Meets, score, eq]

-- At three quarters precisely opposite classification policies work, so a classifier fixed by evidence cannot work.
-- extension: process-cutoffs
example (k : Bool → Bool → Bool) :
    (Agrees twins k standard ↔ (k true true = k true false ↔ k false true ≠ k false false)) ∧
    (Determines twins.profile.evidence k → ¬ Agrees twins k standard) := by
  have criterion : Agrees twins k standard ↔
      (k true true = k true false ↔ k false true ≠ k false false) := by
    rw [pair_iff, normalize (k true), normalize (k false)]
    cases k true true <;> cases k true false <;> cases k false true <;>
      cases k false false <;> unfold Reliable Meets <;> decide
  refine ⟨criterion, fun fixed h => ?_⟩
  have bad := criterion.mp h
  rw [fixed true false rfl] at bad
  have ne := fun e => bad.mp e e
  exact ne (bad.mpr ne)

-- Rechoosing classifiers at each cutoff is strictly more permissive than fixing one choice per case across cutoffs.
-- extension: process-cutoffs
example : (∀ c, ∃ k : Bool → Bool → Bool, Agrees twins k c) ∧
    ¬ ∃ k : Bool → Bool → Bool, ∀ c, Agrees twins k c := by
  constructor
  · intro c
    by_cases h : Meets c standard
    · refine ⟨kind, (pair_iff _ _).mpr ⟨fun _ => h, fun _ => ?_⟩⟩
      exact lower_cutoff h _ (by unfold Meets; decide)
    · refine ⟨fun x => kind (!x), (pair_iff _ _).mpr ?_⟩
      exact ⟨fun t => (h (lower_cutoff t standard (by unfold Meets; decide))).elim,
        fun t => (h (lower_cutoff t standard (by unfold Meets; decide))).elim⟩
  · rintro ⟨k, h⟩
    have same (c : Rate) := (pair_iff _ _).mp (h c)
    have bad := And.intro (same standard) (And.intro (same ⟨1, 1, by decide, by decide⟩)
      (same ⟨1, 2, by decide, by decide⟩))
    simp only [normalize (k true), normalize (k false)] at bad
    revert bad
    cases (k true true != k true false) <;> cases (k false true != k false false) <;>
      unfold Reliable Meets <;> decide

end ProcessCutoffs

namespace EpistemicFrames
open Epistemology Epistemology.BeliefScope Frame

variable {W : Type}

private theorem fourOfBridges {b k : Relation W} (h : Bridges b k) : Frame.Transitive b :=
  fun x y z p => (knows_beliefs_iff k b).mp h.2 x y z ((knowledge_belief_iff k b).mp h.1 x y p)

private theorem s4Extension (b : Relation W) :
    (∃ k, S4 k ∧ Bridges b k) ↔ Four b := by
  rw [four_iff]
  constructor
  · exact fun ⟨_, _, h⟩ => fourOfBridges h
  · intro t
    refine ⟨lower b, ⟨fun _ => .inl rfl, ?_⟩,
      (knowledge_belief_iff _ _).mpr (fun _ _ h => .inr h), (knows_beliefs_iff _ _).mpr ?_⟩
    · rintro x y z (rfl | p) q
      · exact q
      · rcases q with rfl | q
        · exact .inr p
        · exact .inr (t _ _ _ p q)
    · rintro x y z (rfl | p) q
      · exact q
      · exact t _ _ _ p q

private theorem s5Extension (b : Relation W) (s : Serial b) :
    (∃ k, S5 k ∧ Bridges b k) ↔ KD45 b := by
  constructor
  · rintro ⟨k, strong, h⟩
    refine ⟨s, fourOfBridges h, ?_⟩
    intro x y z a
    exact (knows_beliefs_iff k b).mp h.2 y x z
      (strong.symm x y ((knowledge_belief_iff k b).mp h.1 x y a))
  · intro h
    exact ⟨cell b, cell_s5 _, ((s5_iff_cell h _).mpr rfl).1⟩

-- With knowledge implying belief and awareness of beliefs, S4 expansions need exactly positive introspection.
-- extension: epistemic-frames
example (b : Relation W) : (∃ k, S4 k ∧ Bridges b k) ↔ Four b := s4Extension b

-- For serial belief, S5 adds negative introspection and determines the epistemic relation uniquely.
-- extension: epistemic-frames
example (b : Relation W) (s : Serial b) :
    ((∃ k, S5 k ∧ Bridges b k) ↔ KD45 b) ∧
    (∀ k, S5 k → Bridges b k → k = cell b) :=
  ⟨s5Extension b s, fun k p h =>
    (s5_iff_cell ((s5Extension b s).mp ⟨k, p, h⟩) k).mp ⟨h, p⟩⟩

-- A serial two-world preorder can have the weaker expansion alone, while biased belief admits both.
-- extension: epistemic-frames
example : Strict (fun b : {b : Relation Bool // Serial b} => ∃ k, S5 k ∧ Bridges b.val k)
    (fun b => ∃ k, S4 k ∧ Bridges b.val k) := by
  obtain ⟨r, h, no⟩ := s4_not_s5
  have s : Serial r := fun x => ⟨x, h.refl x⟩
  exact ⟨fun _ ⟨k, str, p⟩ => ⟨k, str.toS4, p⟩,
    ⟨⟨r, s⟩, (s4Extension r).mpr ((four_iff r).mpr h.trans),
      fun p => no ((s5_iff_factive_kd45 r).mpr
        ⟨(s5Extension r s).mp p, (t_iff _).mpr h.refl⟩)⟩,
    ⟨⟨biased, biased_kd45.1.serial⟩, (s5Extension _ biased_kd45.1.serial).mpr biased_kd45.1⟩⟩

end EpistemicFrames

namespace MentalBridges
open Epistemology Frame

variable {W : Type}

structure Scene (W : Type) where
  k : Relation W
  b : Relation W
  strong : S5 k
  serial : Serial b
  accepts : KnowledgeImpliesBelief k b
  positive : Four b

def Awareness (s : Scene W) := KnowsBeliefs s.k s.b
def Factivity (s : Scene W) := T s.b

private def scene (b : Relation W) (p : KD45 b) : Scene W :=
  ⟨fun _ _ => True, b, ⟨⟨fun _ => trivial, fun _ _ _ _ _ => trivial⟩, fun _ _ _ => trivial⟩,
    p.serial, (knowledge_belief_iff _ _).mpr (fun _ _ _ => trivial), (four_iff _).mpr p.trans⟩

private theorem threePatterns {x y : W} (ne : x ≠ y) :
    Incomparable (@Awareness W) Factivity ∧ Compatible (@Awareness W) Factivity := by
  let bias := scene (fun _ v => v = y)
    ⟨fun _ => ⟨y, rfl⟩, fun _ _ _ _ p => p, fun _ _ _ _ p => p⟩
  let ident : Scene W := scene Eq
    ⟨fun v => ⟨v, rfl⟩, fun _ _ _ => Eq.trans, fun _ _ _ p q => p.symm.trans q⟩
  let all : Scene W := scene (fun _ _ => True)
    ⟨fun v => ⟨v, trivial⟩, fun _ _ _ _ _ => trivial, fun _ _ _ _ _ => trivial⟩
  exact ⟨⟨⟨bias, (knows_beliefs_iff _ _).mpr (fun _ _ _ _ h => h),
      fun h => ne ((t_iff _).mp h x)⟩,
    ⟨ident, (t_iff _).mpr (fun _ => rfl),
      fun h => ne ((knows_beliefs_iff _ _).mp h x y y trivial rfl)⟩⟩,
    ⟨all, (knows_beliefs_iff _ _).mpr (fun _ _ _ _ _ => trivial),
      (t_iff _).mpr (fun _ => trivial)⟩⟩

-- If one world lacks a loop on a two-point carrier, seriality and
-- transitivity force both rows to point just to the other world.
private theorem needsThree (s : Scene W) (na : ¬ Awareness s) (nf : ¬ Factivity s) :
    ∃ x y z : W, x ≠ y ∧ x ≠ z ∧ y ≠ z := by
  have missing : ∃ x, ¬ s.b x x := Classical.byContradiction fun no =>
    nf ((t_iff _).mpr fun x => Classical.byContradiction fun n => no ⟨x, n⟩)
  obtain ⟨x, absent⟩ := missing
  obtain ⟨y, xy⟩ := s.serial x
  have ne : x ≠ y := by rintro rfl; exact absent xy
  have trans := (four_iff _).mp s.positive
  apply Classical.byContradiction
  intro small
  have two (z : W) : x = z ∨ y = z := Classical.or_iff_not_imp_left.mpr
    fun a => Classical.byContradiction fun b => small ⟨x, y, z, ne, a, b⟩
  have miss (u : W) : ¬ s.b u x := by
    rcases two u with rfl | rfl
    · exact absent
    · exact fun h => absent (trans _ _ _ xy h)
  have only (u v : W) (a : s.b u v) : y = v :=
    (two v).resolve_left (fun e => miss u (e.symm ▸ a))
  apply na
  apply (knows_beliefs_iff _ _).mpr
  intro u v w _ a
  obtain ⟨z, uz⟩ := s.serial u
  exact ((only u z uz).symm.trans (only v w a)) ▸ uz

private theorem fourth {x y z : W} (xy : x ≠ y) (xz : x ≠ z) (yz : y ≠ z) :
    ∃ s : Scene W, KD45 s.b ∧ ¬ Awareness s ∧ ¬ Factivity s := by
  classical
  let f (u : W) := if u = x then y else u
  have stable (u : W) : f (f u) = f u := by
    by_cases e : u = x <;> simp [f, e]
  have p : KD45 (fun u v => v = f u) := by
    refine ⟨fun u => ⟨f u, rfl⟩, ?_, ?_⟩
    · rintro u _ _ rfl rfl
      exact stable u
    · rintro u _ _ rfl rfl
      exact (stable u).symm
  refine ⟨scene _ p, p, ?_, ?_⟩
  · intro h
    have bad : f z = f x := (knows_beliefs_iff _ _).mp h x z (f z) trivial rfl
    exact yz (by simpa [f, Ne.symm xz] using bad.symm)
  · intro h
    have bad : x = f x := (t_iff _).mp h x
    exact xy (by simpa [f] using bad)

-- The two single failures and the joint positive case survive, but the original switching witness cannot be replaced on Bool.
-- extension: mental-bridges
example : Incomparable (@Awareness Bool) Factivity ∧ Compatible (@Awareness Bool) Factivity ∧
    ∀ s : Scene Bool, Awareness s ∨ Factivity s := by
  obtain ⟨inc, both⟩ := threePatterns Bool.false_ne_true
  refine ⟨inc, both, fun s => Classical.or_iff_not_imp_left.mpr fun na =>
    Classical.byContradiction fun nf => ?_⟩
  obtain ⟨x, y, z, a, b, c⟩ := needsThree s na nf
  cases x <;> cases y <;> cases z <;> contradiction

-- Independence under positive introspection returns exactly at three distinct worlds, with a KD45 witness for the joint failure.
-- extension: mental-bridges
example : Independent (@Awareness W) Factivity ↔
    ∃ x y z : W, x ≠ y ∧ x ≠ z ∧ y ≠ z := by
  constructor
  · intro h
    obtain ⟨s, na, nf⟩ := h.neither
    exact needsThree s na nf
  · rintro ⟨x, y, z, xy, xz, yz⟩
    obtain ⟨inc, both⟩ := threePatterns xy
    obtain ⟨s, _, n⟩ := fourth xy xz yz
    exact ⟨inc, both, s, n⟩

end MentalBridges

end PhilLibTest.ExtensionsKnowledge
