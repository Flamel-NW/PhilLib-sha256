import PhilLib.Ethics.RightsScope

/-! Reconstruct both cycles and test the shift from a profile to an entire domain. -/

open PhilLib.Comparison PhilLib.SocialChoice
open Condorcet Condorcet.Candidate Sen Sen.RightsScope

namespace PhilLibTest.RightsScope

def abc : Order := ⟨_, individual_orders.1⟩
def cab : Order := ⟨_, individual_orders.2.2⟩

/-- The original obstruction survives even when the social choice may be incomplete. -/
example : ¬ Feasible Viable (abc, cab) :=
  fun h => book_unsafe (viable_safe _ h)

/-- Reversing both ballots produces the other orientation of the cycle. -/
example : ¬ Feasible StrictRanking ((dissent abc).2, (dissent cab).2) := by
  intro h
  have avoid := ((strict_feasibility _).mp h).1
  exact avoid (by simp [ChainA, dissent, abc, cab, byRank, rank₁, rank₃])
    (by simp [Both, dissent, abc, cab, byRank, rank₁, rank₃])

/-- A safe profile may still have both people oppose each other's personal decision. -/
example : Feasible StrictRanking (dissent abc) ∧
    ¬ Demands (dissent abc) abc.val ∧ ¬ Demands (dissent abc) (dissent abc).2.val := by
  refine ⟨(strict_feasibility _).mpr (dissent_safe abc), ?_, ?_⟩
  · exact fun h => abc.property.asym (show abc.val a c by unfold abc byRank; decide)
      (h.2.2.2 (by simp [dissent, abc, byRank, rank₁]))
  · exact fun h => abc.property.asym (show abc.val b c by unfold abc byRank; decide)
      (h.2.1.1 (by simp [dissent, abc, byRank, rank₁]))

/-- Identical individual comparisons of a and b coexist with opposite chains through c. -/
example : SameVotes (dissent cab) (dissent abc) a b ∧
    ChainA (dissent cab) ∧ ChainB (dissent abc) := by
  simp [SameVotes, ChainA, ChainB, dissent, abc, cab, byRank, rank₁, rank₃]

/-- Choosing only the required edges leaves the unprotected pair unranked. -/
example : Viable (required (dissent abc)) ∧
    ¬ required (dissent abc) a b ∧ ¬ required (dissent abc) b a := by
  refine ⟨required_viable _ (dissent_safe _), ?_⟩
  simp [required, table, Both, dissent, abc, byRank, rank₁]

/-- Strict IIA is possible after excluding one chain orientation on the safe domain. -/
example : AdmitsIIA StrictRanking (fun p => Safe p ∧ ¬ ChainB p) :=
  (strict_domains _).mpr ⟨fun _ h => h.1, fun _ _ _ h _ _ hb => h.2 hb⟩

/-- On all safe profiles the same rule cannot both rank strictly and meet IIA. -/
example : AdmitsIIA Viable Safe ∧ ¬ AdmitsIIA StrictRanking Safe :=
  ⟨(viable_domains _).mpr (fun _ h => h), strict_iia_conflict.incompatible⟩

/-- Dropping IIA restores a witness that violates precisely the removed rule. -/
example : SeparatesUnder (RespectsPareto Safe)
    (omitOne (tripleFamily (Ranks Safe) (RespectsRights Safe) (IIA Safe)) none) (IIA Safe) :=
  safe_minimal.removalWitness none

/-- Mere asymmetry permits even the original book profile. -/
example : AdmitsIIA Asymmetric (fun _ => True) :=
  ⟨required, fun p _ => ⟨required_asymmetric p, (least_relation p _).mpr (fun _ _ h => h)⟩,
    required_iia _⟩

end PhilLibTest.RightsScope
