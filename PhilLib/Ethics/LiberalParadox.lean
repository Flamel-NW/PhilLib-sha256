import PhilLib.Logic.Comparison
import PhilLib.Ethics.SocialChoice

/-!
# Sen's liberal paradox

In this two-person profile, a means Prude reads, b means Lewd reads, and c means
neither reads. Prude prefers c to a to b, and Lewd prefers a to b to c.
The alternatives reuse the labels from the Condorcet example. No third voter
participates in the rights or unanimity conditions.
-/

namespace PhilLib.SocialChoice.Sen

open Comparison Condorcet Condorcet.Candidate

variable {A : Type}

/-- The social comparison respects every unanimous strict preference. -/
def Unanimous (p q r : Preference A) : Prop :=
  ∀ x y, p x y → q x y → r x y

/-- The holder of a right is decisive in either direction on this pair. -/
def Decisive (p : Preference A) (x y : A) (r : Preference A) : Prop :=
  (p x y → r x y) ∧ (p y x → r y x)

/-- Candidate social relations satisfying the strict ranking axioms. -/
abbrev Order := {r : Preference Candidate // StrictRanking r}

/-- The social ranking respects every unanimous strict preference of the two agents. -/
def Pareto (r : Order) := Unanimous (byRank rank₁) (byRank rank₃) r.val
/-- Lewd decides the social ordering of alternatives b and c. -/
def LewdRight (r : Order) := Decisive (byRank rank₁) b c r.val
/-- Prude decides the social ordering of alternatives a and c. -/
def PrudeRight (r : Order) := Decisive (byRank rank₃) a c r.val

/-- For this profile, the requirements on an arbitrary social relation coincide
with preserving all victories in the *three*-voter Condorcet cycle. -/
theorem same_constraints :
    Equivalent
      (fun r => Unanimous (byRank rank₁) (byRank rank₃) r ∧
        Decisive (byRank rank₁) b c r ∧ Decisive (byRank rank₃) a c r)
      (fun r => ∀ x y, social x y → r x y) := by
  intro r
  constructor
  · rintro ⟨h, hl, hp⟩ x y
    have hab := h a b (by unfold byRank; decide) (by unfold byRank; decide)
    have hbc := hl.1 (by unfold byRank; decide)
    have hca := hp.2 (by unfold byRank; decide)
    cases x <;> cases y <;> simp [social, majority, byRank, rank₁, rank₂, rank₃, hab, hbc, hca]
  · intro h
    refine ⟨?_, ?_, ?_⟩
    · exact fun x y hx hy => h x y (.inr (.inl ⟨hx, hy⟩))
    · exact ⟨fun _ => h b c cycle.2.1, by simp [byRank, rank₁]⟩
    · exact ⟨by simp [byRank, rank₃], fun _ => h c a cycle.2.2⟩

/-- Every pair of commitments admits a strict social order. Their conjunction
requires a cycle and therefore has no strict social order as a model. -/
theorem liberal_paradox : Trilemma Pareto LewdRight PrudeRight := by
  obtain ⟨h₁, h₂, h₃⟩ := individual_orders
  constructor
  · exact ⟨⟨_, h₁⟩, fun _ _ h _ => h, fun h => h, fun h => h⟩
  · exact ⟨⟨_, h₃⟩, fun _ _ _ h => h, fun h => h, fun h => h⟩
  · refine ⟨⟨_, h₂⟩, ?_, ?_⟩ <;>
      simp [LewdRight, PrudeRight, Decisive, byRank, rank₁, rank₂, rank₃]
  · intro r h hl hp
    exact no_strict_extension ⟨r.val, r.property, (same_constraints r.val).mp ⟨h, hl, hp⟩⟩

/-- Respecting both personal rights is feasible, as is unanimity, yet the two
demands conflict on the domain of strict rankings of these alternatives. -/
theorem rights_conflict :
    Conflict (fun r => LewdRight r ∧ PrudeRight r) Pareto := by
  obtain ⟨r, hp, _⟩ := liberal_paradox.pq
  exact ⟨liberal_paradox.qr, ⟨r, hp⟩,
    fun ⟨s, ⟨hl, hr⟩, h⟩ => liberal_paradox.impossible s h hl hr⟩

end PhilLib.SocialChoice.Sen
