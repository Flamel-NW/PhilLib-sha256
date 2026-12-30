import PhilLib.Ethics.LiberalParadox
import PhilLib.Logic.MinimalConflict

/-!
# Which profile restrictions reconcile personal rights with unanimity?

Both people may submit any strict ordering of the three book alternatives.
The assignment of the two protected pairs is fixed across profiles.
A social relation can be assessed on its own or as the output of a rule
that must give the same pairwise verdict across different profiles.
-/

namespace PhilLib.SocialChoice.Sen.RightsScope

open Comparison Condorcet Condorcet.Candidate

/-- Lewd's strict ranking first, then Prude's. -/
abbrev Profile := Order × Order

/-- A submitted profile determines one social relation, possibly incomplete. -/
abbrev Rule := Profile → Preference Candidate

/-- Both agents strictly prefer x to y. -/
def Both (p : Profile) (x y : Candidate) := p.1.val x y ∧ p.2.val x y

/-- Both protected pairs and every unanimous comparison must be respected. -/
def Demands (p : Profile) (r : Preference Candidate) :=
  Unanimous p.1.val p.2.val r ∧ Decisive p.1.val b c r ∧ Decisive p.2.val a c r

/-- Every nonempty menu has some member that no other member defeats. -/
def Viable (r : Preference Candidate) :=
  ∀ menu : Candidate → Prop, (∃ x, menu x) → ∃ x, menu x ∧ ∀ y, menu y → ¬ r y x

/-- A single pair cannot be ranked in both directions. -/
def Asymmetric (r : Preference Candidate) := ∀ x y, r x y → ¬ r y x

/-- The rights force a above c above b. -/
def ChainA (p : Profile) := p.2.val a c ∧ p.1.val c b

/-- The rights force b above c above a. -/
def ChainB (p : Profile) := p.1.val b c ∧ p.2.val c a

/-- Neither chain is opposed by a unanimous comparison of its endpoints. -/
def Safe (p : Profile) := (ChainA p → ¬ Both p b a) ∧ (ChainB p → ¬ Both p a b)

/-- A qualifying social relation exists at this profile. -/
def Feasible (Q : Preference Candidate → Prop) (p : Profile) := ∃ r, Q r ∧ Demands p r

/-- Fix the two personal pairs and leave both directions of the remaining pair as inputs. -/
def table (p : Profile) (ab ba : Prop) : Preference Candidate
  | a, b => ab
  | b, a => ba
  | b, c => p.1.val b c
  | c, b => p.1.val c b
  | a, c => p.2.val a c
  | c, a => p.2.val c a
  | _, _ => False

/-- Include only the comparisons directly required by rights or unanimity. -/
def required (p : Profile) := table p (Both p a b) (Both p b a)

/-- A complete description of the required edges for every profile and arbitrary output. -/
theorem least_relation (p : Profile) :
    Equivalent (Demands p) (fun r => ∀ x y, required p x y → r x y) := by
  intro r
  constructor
  · rintro ⟨hu, hl, hp⟩ x y
    cases x <;> cases y <;> simp only [required, table, Both, false_implies] <;>
      first | exact hl.1 | exact hl.2 | exact hp.1 | exact hp.2 | exact fun h => hu _ _ h.1 h.2
  · intro h
    refine ⟨?_, ⟨h b c, h c b⟩, ⟨h a c, h c a⟩⟩
    intro x y h₁ h₂
    apply h
    have ne : x ≠ y := fun e => p.1.property.irrefl y (e ▸ h₁)
    cases x <;> cases y <;> simp_all only [required, table, Both, ne_eq, not_true_eq_false,
      and_self] <;> contradiction

/-- Strict rankings yield a choice on every menu. A relation with no edges
leaves every option undominated but does not compare distinct alternatives. -/
theorem ranking_viable : Strict StrictRanking Viable := by
  refine ⟨?_, ⟨fun _ _ => False, ?_, ?_⟩, ⟨_, individual_orders.1⟩⟩
  · intro r hr menu h
    have step (S : Candidate → Prop) (e : ∃ x, menu x ∧ ∀ y, S y → menu y → ¬ r y x)
        (z : Candidate) : ∃ x, menu x ∧ ∀ y, (y = z ∨ S y) → menu y → ¬ r y x := by
      obtain ⟨x, hx, best⟩ := e
      by_cases hz : menu z ∧ r z x
      · refine ⟨z, hz.1, ?_⟩
        rintro y (rfl | s) hy
        · exact hr.irrefl _
        · exact fun h' => best y s hy (hr.trans h' hz.2)
      · refine ⟨x, hx, ?_⟩
        rintro y (rfl | s) hy
        · exact fun h' => hz ⟨hy, h'⟩
        · exact best y s hy
    obtain ⟨w, hw⟩ := h
    have e := step (fun _ => False) ⟨w, hw, fun _ e => e.elim⟩ a
    obtain ⟨x, hx, best⟩ := step _ (step _ e b) c
    exact ⟨x, hx, fun y => best y (by cases y <;> simp)⟩
  · rintro menu ⟨x, hx⟩
    exact ⟨x, hx, fun _ _ k => k⟩
  · intro h
    exact (h.total (show a ≠ b by decide)).elim id id

/-- Any menu choice rules out two-cycles. The Condorcet cycle is asymmetric
yet defeats every candidate in the full menu. -/
theorem viable_asymmetric : Strict Viable Asymmetric := by
  obtain ⟨hp, hq, hr⟩ := individual_orders
  refine ⟨?_, ⟨social, fun _ _ => majority_asym hp hq hr, ?_⟩,
    ⟨_, ranking_viable.forward _ hp⟩⟩
  · intro r h x y xy yx
    obtain ⟨z, e, hz⟩ := h (fun z => z = x ∨ z = y) ⟨x, .inl rfl⟩
    rcases e with rfl | rfl
    · exact hz _ (.inr rfl) yx
    · exact hz _ (.inl rfl) xy
  · intro h
    obtain ⟨z, _, hz⟩ := h (fun _ => True) ⟨a, trivial⟩
    cases z
    · exact hz c trivial cycle.2.2
    · exact hz a trivial cycle.1
    · exact hz b trivial cycle.2.1

/-- Enforcing the direct requirements never produces a two-cycle. -/
theorem required_asymmetric (p : Profile) : Asymmetric (required p) := by
  intro x y
  cases x <;> cases y <;> simp only [required, table, Both, false_implies] <;>
    first | exact p.1.property.asym | exact p.2.property.asym |
      exact fun h k => p.1.property.asym h.1 k.1

/-- Every viable solution excludes each orientation of the forced three-cycle. -/
theorem viable_safe : Implies (Feasible Viable) Safe := by
  rintro p ⟨r, choose, hu, hl, hp⟩
  obtain ⟨x, _, best⟩ := choose (fun _ => True) ⟨a, trivial⟩
  constructor
  · rintro ⟨ac, cb⟩ ⟨ba, ba'⟩
    cases x
    · exact best b trivial (hu b a ba ba')
    · exact best c trivial (hl.2 cb)
    · exact best a trivial (hp.1 ac)
  · rintro ⟨bc, ca⟩ ⟨ab, ab'⟩
    cases x
    · exact best c trivial (hp.2 ca)
    · exact best a trivial (hu a b ab ab')
    · exact best b trivial (hl.1 bc)

/-- The two people make the same respective judgments at p and q on this pair. -/
def SameVotes (p q : Profile) (x y : Candidate) :=
  (p.1.val x y ↔ q.1.val x y) ∧ (p.2.val x y ↔ q.2.val x y)

/-- The rule respects all demands and satisfies Q throughout the selected domain. -/
def Acceptable (Q : Preference Candidate → Prop) (D : Profile → Prop) (f : Rule) :=
  ∀ p, D p → Q (f p) ∧ Demands p (f p)

/-- Pairwise independence across profiles in D, on strict individual ballots. -/
def IIA (D : Profile → Prop) (f : Rule) :=
  ∀ p, D p → ∀ q, D q → ∀ x y, SameVotes p q x y → (f p x y ↔ f q x y)

/-- A single rule on D meets the demands, Q and pairwise independence. -/
def AdmitsIIA (Q : Preference Candidate → Prop) (D : Profile → Prop) :=
  Compatible (Acceptable Q D) (IIA D)

/-- No two admitted profiles with identical votes on a versus b force opposite
social comparisons of that pair through the two protected pairs. -/
def Coherent (D : Profile → Prop) :=
  ∀ p, D p → ∀ q, D q → SameVotes p q a b → ChainA p → ChainB q → False

/-- On the unprotected pair, prefer a if unanimous or forced by any admitted
profile in the same voting class. Otherwise prefer b. -/
def preferA (D : Profile → Prop) (p : Profile) :=
  Both p a b ∨ ∃ q, D q ∧ SameVotes q p a b ∧ ChainA q

/-- Complete the personal comparisons using only the votes on the remaining pair. -/
def complete (D : Profile → Prop) (p : Profile) := table p (preferA D p) (¬ preferA D p)

/-- The two personal pairs and an orientation of the remaining pair yield a
strict ranking as soon as both possible transitive requirements are met. -/
theorem table_ranking (p : Profile) (t : Prop) (ha : ChainA p → t) (hb : ChainB p → ¬ t) :
    StrictRanking (table p t (¬ t)) := by
  have left := p.1.property.total (show b ≠ c by decide)
  have right := p.2.property.total (show a ≠ c by decide)
  have l : p.1.val b c → ¬ p.1.val c b := p.1.property.asym
  have r : p.2.val a c → ¬ p.2.val c a := p.2.property.asym
  unfold ChainA at ha
  unfold ChainB at hb
  constructor
  · intro x
    cases x <;> simp [table]
  · intro x y z
    cases x <;> cases y <;> cases z <;> simp only [table, false_implies] <;> grind
  · intro x y
    cases x <;> cases y <;> simp [table] <;> grind

/-- Safety handles unanimous verdicts. Coherence handles verdicts imposed by
another profile having the same votes on the unprotected pair. -/
theorem complete_acceptable {D : Profile → Prop} (safe : Implies D Safe) (coh : Coherent D) :
    Acceptable StrictRanking D (complete D) := by
  intro p dp
  constructor
  · apply table_ranking
    · exact fun h => .inr ⟨p, dp, ⟨.rfl, .rfl⟩, h⟩
    · rintro h (ab | ⟨q, dq, votes, ha⟩)
      · exact (safe p dp).2 h ab
      · exact coh q dq p dp votes ha h
  · have reject : Both p b a → ¬ preferA D p := by
      rintro ⟨ba, ba'⟩ (ab | ⟨q, dq, votes, ha⟩)
      · exact p.1.property.asym ba ab.1
      · apply (safe q dq).1 ha
        constructor
        · exact (q.1.property.total (show b ≠ a by decide)).resolve_right
            (fun h => p.1.property.asym ba (votes.1.mp h))
        · exact (q.2.property.total (show b ≠ a by decide)).resolve_right
            (fun h => p.2.property.asym ba' (votes.2.mp h))
    apply (least_relation p _).mpr
    intro x y
    cases x <;> cases y <;> simp only [required, complete, table, imp_self]
    · exact Or.inl
    · exact reject

/-- Using only the current profile to complete the unprotected pair
yields one rule that works at every safe profile. -/
theorem local_completion :
    Acceptable StrictRanking Safe (fun p => complete (fun q => q = p) p) := by
  intro p hp
  have coh : Coherent (fun q => q = p) := by
    intro q eq r er _ ha hb
    subst q
    subst r
    exact p.1.property.asym ha.2 hb.1
  exact complete_acceptable (D := fun q => q = p) (fun q e => e.symm ▸ hp) coh p rfl

/-- A safe profile admits a strict solution even if other profiles would
impose conflicting pairwise verdicts on a common rule. -/
theorem strict_feasibility : Equivalent (Feasible StrictRanking) Safe := by
  intro p
  constructor
  · rintro ⟨r, hr, h⟩
    exact viable_safe p ⟨r, ranking_viable.forward r hr, h⟩
  · exact fun hp => ⟨_, local_completion p hp⟩

/-- Permitting incomplete social relations with a choice in every menu
does not enlarge the pointwise domain of feasible profiles. -/
theorem viable_feasibility : Equivalent (Feasible Viable) (Feasible StrictRanking) := by
  intro p
  constructor
  · exact fun h => (strict_feasibility p).mpr (viable_safe p h)
  · rintro ⟨r, hr, h⟩
    exact ⟨r, ranking_viable.forward r hr, h⟩

/-- The least relation depends only on each pair's two individual votes. -/
theorem required_iia (D : Profile → Prop) : IIA D required := by
  intro p _ q _ x y h
  cases x <;> cases y <;> simp only [required, table, Both, iff_self] <;>
    first | exact h.1 | exact h.2 | exact and_congr h.1 h.2

/-- Equal ballots on b against a imply equal ballots on a against b,
because both individuals always submit strict total orders. -/
theorem same_votes_flip {p q : Profile} {x y : Candidate} (h : SameVotes p q x y) (ne : y ≠ x) :
    SameVotes p q y x := by
  have flip (v : Order) : v.val y x ↔ ¬ v.val x y :=
    ⟨v.property.asym, fun k => (v.property.total ne).resolve_right k⟩
  exact ⟨(flip p.1).trans ((not_congr h.1).trans (flip q.1).symm),
    (flip p.2).trans ((not_congr h.2).trans (flip q.2).symm)⟩

/-- The decision about a and b is constant on each voting class, even
when the two personal pairs differ across profiles. -/
theorem complete_iia (D : Profile → Prop) : IIA D (complete D) := by
  have invariant {p q : Profile} (h : SameVotes p q a b) : preferA D p ↔ preferA D q := by
    unfold preferA
    refine or_congr (and_congr h.1 h.2) ?_
    constructor
    · rintro ⟨r, dr, e, hr⟩
      exact ⟨r, dr, ⟨e.1.trans h.1, e.2.trans h.2⟩, hr⟩
    · rintro ⟨r, dr, e, hr⟩
      exact ⟨r, dr, ⟨e.1.trans h.1.symm, e.2.trans h.2.symm⟩, hr⟩
  intro p _ q _ x y h
  cases x <;> cases y <;> simp only [complete, table, iff_self] <;>
    first | exact h.1 | exact h.2 | exact invariant h |
      exact not_congr (invariant (same_votes_flip h (by decide)))

/-- Transitivity converts each rights chain into a verdict on the
unprotected pair. IIA forbids incompatible verdicts within one voting class. -/
theorem coherence_necessary : Implies (AdmitsIIA StrictRanking) Coherent := by
  rintro D ⟨f, ok, iia⟩ p dp q dq h ⟨ac, cb⟩ ⟨bc, ca⟩
  obtain ⟨rp, _, lp, pp⟩ := ok p dp
  obtain ⟨rq, _, lq, pq⟩ := ok q dq
  exact rq.asym ((iia p dp q dq a b h).mp (rp.trans (pp.1 ac) (lp.2 cb)))
    (rq.trans (lq.1 bc) (pq.2 ca))

/-- Exact domain criterion for an independent rule delivering strict rankings. -/
theorem strict_domains :
    Equivalent (AdmitsIIA StrictRanking) (fun D => Implies D Safe ∧ Coherent D) := by
  intro D
  constructor
  · rintro h
    refine ⟨?_, coherence_necessary D h⟩
    obtain ⟨f, ok, _⟩ := h
    exact fun p dp => (strict_feasibility p).mp ⟨f p, ok p dp⟩
  · rintro ⟨safe, coh⟩
    exact ⟨complete D, complete_acceptable safe coh, complete_iia D⟩

/-- Every safe profile admits a menu choice using only the required edges.
Dropping edges from a strict solution preserves its undominated options. -/
theorem required_viable : Implies Safe (fun p => Viable (required p)) := by
  intro p hp
  obtain ⟨r, hr, h⟩ := (strict_feasibility p).mpr hp
  intro menu hm
  obtain ⟨x, hx, best⟩ := ranking_viable.forward r hr menu hm
  exact ⟨x, hx, fun y hy e => best y hy ((least_relation p r).mp h y x e)⟩

/-- Exact domain criterion for an independent rule allowing incomplete
social comparisons with undominated choices in every nonempty menu. -/
theorem viable_domains : Equivalent (AdmitsIIA Viable) (fun D => Implies D Safe) := by
  intro D
  constructor
  · rintro ⟨f, ok, _⟩ p dp
    exact viable_safe p ⟨f p, ok p dp⟩
  · intro safe
    exact ⟨required, fun p dp => ⟨required_viable p (safe p dp),
      (least_relation p _).mpr (fun _ _ h => h)⟩, required_iia D⟩

/-- Even without pairwise independence, allowing strict outputs on a whole domain
requires safety at every admitted profile. The local completion suffices. -/
theorem unrestricted_rules :
    Equivalent (fun D => ∃ f, Acceptable StrictRanking D f) (AdmitsIIA Viable) := by
  intro D
  rw [viable_domains D]
  constructor
  · rintro ⟨f, ok⟩ p dp
    exact (strict_feasibility p).mp ⟨f p, ok p dp⟩
  · exact fun h => ⟨_, fun p dp => local_completion p (h p dp)⟩

/-- Opposite strict ballots make every unanimous comparison vacuous. -/
def dissent (r : Order) : Profile :=
  (r, ⟨fun x y => r.val y x, r.property.irrefl,
    fun h k => r.property.trans k h, fun ne => (r.property.total ne).symm⟩)

/-- With opposite ballots neither rights chain can be closed by unanimity. -/
theorem dissent_safe (r : Order) : Safe (dissent r) :=
  ⟨fun _ h => r.property.asym h.1 h.2, fun _ h => r.property.asym h.1 h.2⟩

/-- Two safe profiles have the same votes about a and b but force
opposite chains through c. -/
theorem safety_not_coherent : ¬ Coherent Safe := by
  intro coh
  let u : Order := ⟨_, individual_orders.2.2⟩
  let v : Order := ⟨_, individual_orders.1⟩
  exact coh _ (dissent_safe u) _ (dissent_safe v)
    (by unfold SameVotes dissent; dsimp [u, v, byRank]; decide)
    (by unfold ChainA dissent; dsimp [u, byRank]; decide)
    (by unfold ChainB dissent; dsimp [v, byRank]; decide)

/-- Every safe profile separately admits a strict output, and pairwise
independence is satisfiable, but no one rule does both on all safe profiles. -/
theorem strict_iia_conflict : Conflict (Acceptable StrictRanking Safe) (IIA Safe) := by
  exact ⟨⟨_, local_completion⟩, ⟨required, required_iia Safe⟩,
    fun h => safety_not_coherent (coherence_necessary Safe h)⟩

/-- With IIA imposed, strict rankings work on strictly fewer domains than
viable relations, despite their pointwise equivalence for feasibility. -/
theorem strict_viable_domains : Strict (AdmitsIIA StrictRanking) (AdmitsIIA Viable) := by
  -- Coherence is the extra constraint when the output must be a ranking.
  have e : Equivalent (AdmitsIIA StrictRanking) (fun D => AdmitsIIA Viable D ∧ Coherent D) :=
    fun D => (strict_domains D).trans (and_congr (viable_domains D).symm Iff.rfl)
  apply e.strict_conj_iff.mpr
  refine ⟨⟨Safe, (viable_domains Safe).mpr (fun _ h => h), safety_not_coherent⟩, ?_⟩
  let D : Profile → Prop := fun p => p.1 = p.2
  refine ⟨D, (e D).mp ⟨fun p => p.1.val, ?_, fun _ _ _ _ _ _ h => h.1⟩⟩
  intro p dp
  refine ⟨p.1.property, fun _ _ h _ => h, ⟨id, id⟩, ?_⟩
  change p.1 = p.2 at dp
  rw [← dp]
  exact ⟨id, id⟩

/-- The original book profile violates safety by forcing b above c above a. -/
theorem book_unsafe :
    ¬ Safe (⟨_, individual_orders.1⟩, ⟨_, individual_orders.2.2⟩) := by
  intro h
  exact h.2 (by unfold ChainB; dsimp [byRank]; decide) (by unfold Both; dsimp [byRank]; decide)

/-- Asymmetry alone admits the unrestricted domain, including the original
book profile. Viability rules out this domain even with incomplete outputs. -/
theorem viable_asymmetric_domains : Strict (AdmitsIIA Viable) (AdmitsIIA Asymmetric) := by
  have all (D : Profile → Prop) : AdmitsIIA Asymmetric D :=
    ⟨required, fun p _ => ⟨required_asymmetric p, (least_relation p _).mpr (fun _ _ h => h)⟩,
      required_iia D⟩
  exact ⟨fun D _ => all D, ⟨fun _ => True, all _, fun h => book_unsafe
    ((viable_domains _).mp h _ trivial)⟩, strict_viable_domains.weaker⟩

/-- Safety and coherence are independent restrictions on the domain.
A singleton cannot have incompatible chains across profiles, even if it is unsafe. -/
theorem independent_conditions : Independent (fun D => Implies D Safe) Coherent := by
  let book : Profile := (⟨_, individual_orders.1⟩, ⟨_, individual_orders.2.2⟩)
  obtain ⟨D, good⟩ := strict_viable_domains.witness
  refine ⟨⟨⟨Safe, fun _ h => h, safety_not_coherent⟩,
      ⟨fun p => p = book, ?_, fun h => book_unsafe (h book rfl)⟩⟩,
      ⟨D, (strict_domains D).mp good⟩, fun _ => True,
      fun h => book_unsafe (h book trivial), ?_⟩
  · intro p ep q eq _ ha hb
    subst p
    subst q
    exact book.1.property.asym ha.2 hb.1
  · exact fun h => safety_not_coherent (fun p _ q _ => h p trivial q trivial)

/-- Fixed background requiring unanimity at every admitted profile. -/
def RespectsPareto (D : Profile → Prop) (f : Rule) :=
  ∀ p, D p → Unanimous p.1.val p.2.val (f p)

/-- Both personal rights must be respected at every admitted profile. -/
def RespectsRights (D : Profile → Prop) (f : Rule) :=
  ∀ p, D p → Decisive p.1.val b c (f p) ∧ Decisive p.2.val a c (f p)

/-- The social output is a strict total order throughout the domain. -/
def Ranks (D : Profile → Prop) (f : Rule) := ∀ p, D p → StrictRanking (f p)

/-- On safe domains a cross-profile clash is exactly the obstruction that
leaves each pair of ranking, rights and IIA consistent under unanimity. -/
theorem trilemma_iff (D : Profile → Prop) (safe : Implies D Safe) :
    Trilemma (restrict (RespectsPareto D) (Ranks D))
      (restrict (RespectsPareto D) (RespectsRights D))
      (restrict (RespectsPareto D) (IIA D)) ↔ ¬ Coherent D := by
  constructor
  · intro t coh
    obtain ⟨f, ok, iia⟩ := (strict_domains D).mpr ⟨safe, coh⟩
    exact t.impossible ⟨f, fun p dp => (ok p dp).2.1⟩
      (fun p dp => (ok p dp).1) (fun p dp => (ok p dp).2.2) iia
  · intro clash
    have ok : Acceptable StrictRanking D (fun p => complete (fun q => q = p) p) :=
      fun p dp => local_completion p (safe p dp)
    have req (p : Profile) := (least_relation p (required p)).mpr (fun _ _ h => h)
    refine ⟨⟨⟨_, fun p dp => (ok p dp).2.1⟩, fun p dp => (ok p dp).1,
        fun p dp => (ok p dp).2.2⟩,
      ⟨⟨fun p => p.1.val, fun _ _ _ _ h _ => h⟩, fun p _ => p.1.property,
        fun _ _ _ _ _ _ h => h.1⟩,
      ⟨⟨required, fun p _ => (req p).1⟩, fun p _ => (req p).2, required_iia D⟩, ?_⟩
    intro f ranks rights iia
    exact clash (coherence_necessary D ⟨f.val,
      fun p dp => ⟨ranks p dp, f.property p dp, rights p dp⟩, iia⟩)

/-- Restricting to every pointwise feasible profile leaves a new trilemma
of social ranking, personal rights and independence under fixed unanimity. -/
theorem safe_trilemma :
    Trilemma (restrict (RespectsPareto Safe) (Ranks Safe))
      (restrict (RespectsPareto Safe) (RespectsRights Safe))
      (restrict (RespectsPareto Safe) (IIA Safe)) :=
  (trilemma_iff Safe (fun _ h => h)).mpr safety_not_coherent

/-- A certificate of inclusion minimality for the three rule requirements. -/
theorem safe_minimal :
    MinimalConflict (RespectsPareto Safe) (tripleFamily (Ranks Safe) (RespectsRights Safe) (IIA Safe)) :=
  restricted_trilemma_iff_minimalConflict.mp safe_trilemma

end PhilLib.SocialChoice.Sen.RightsScope
