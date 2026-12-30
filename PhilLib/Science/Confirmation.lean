import PhilLib.Logic.Comparison

/-!
# Bayesian relevance, likelihood, and deductive prediction

The four cells record exact counts in a finite equiprobable sample space. Positive
counts for H, its complement, and E make all probability comparisons meaningful.
Zero count means that no admissible sample point realizes the corresponding case.
-/

namespace PhilLib.Confirmation

open Comparison

/-- Rows distinguish H from its complement. Columns distinguish E from its complement. -/
structure Table where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  hypothesis : 0 < a + b
  rival : 0 < c + d
  evidence : 0 < a + c

/-- The posterior probability of the hypothesis exceeds its prior. -/
def Raises (t : Table) :=
  t.a * ((t.a + t.b) + (t.c + t.d)) > (t.a + t.b) * (t.a + t.c)

/-- The evidence is more likely given the hypothesis than given its complement. -/
def Favors (t : Table) := t.a * (t.c + t.d) > t.c * (t.a + t.b)

/-- The product of the concordant cell counts exceeds that of the discordant cells. -/
def PositiveAssociation (t : Table) := t.a * t.d > t.b * t.c

/-- Posterior probability above one half, without comparison to the prior. -/
def Probable (t : Table) := t.a > t.c

/-- H entails E and E is not a tautology in the sample space. -/
def Predicts (t : Table) := t.b = 0 ∧ 0 < t.b + t.d

/-- Comparing the posterior with the prior reduces to a cross-product inequality. -/
theorem raises_iff : Equivalent Raises PositiveAssociation := by
  intro t
  unfold Raises PositiveAssociation
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_comm t.b t.a]
  omega

/-- The likelihood comparison reduces to the very same inequality. -/
theorem favors_iff : Equivalent Favors PositiveAssociation := by
  intro t
  unfold Favors PositiveAssociation
  simp only [Nat.mul_add, Nat.mul_comm t.c t.a, Nat.mul_comm t.c t.b]
  omega

/-- Incremental Bayesian confirmation exactly matches a likelihood advantage over the complement. -/
theorem bayes_likelihood : Equivalent Raises Favors :=
  fun t => (raises_iff t).trans (favors_iff t).symm

/-- Nontrivial deductive prediction is strictly stronger than positive Bayesian relevance. -/
theorem prediction_strict : Strict Predicts Raises := by
  constructor
  · intro t h
    apply (raises_iff t).mpr
    have hp := t.hypothesis
    obtain ⟨hb, hd⟩ := h
    unfold PositiveAssociation
    rw [hb, Nat.zero_mul]
    exact Nat.mul_pos (by omega) (by omega)
  · refine ⟨⟨2, 1, 1, 1, by decide, by decide, by decide⟩, ?_, ?_⟩
    · unfold Raises
      decide
    · unfold Predicts
      decide
  · exact ⟨⟨1, 0, 1, 1, by decide, by decide, by decide⟩, rfl, by decide⟩

/-- Raising a probability and making it exceed one half are logically independent. -/
theorem probability_independent : Independent Raises Probable := by
  refine ⟨⟨⟨⟨1, 1, 2, 3, by decide, by decide, by decide⟩, ?_, ?_⟩,
    ⟨⟨2, 3, 1, 1, by decide, by decide, by decide⟩, ?_, ?_⟩⟩,
    ⟨⟨2, 1, 1, 1, by decide, by decide, by decide⟩, ?_, ?_⟩,
    ⟨⟨1, 1, 2, 1, by decide, by decide, by decide⟩, ?_, ?_⟩⟩ <;>
    simp [Raises, Probable]

/-- Replacing H by its complement preserves the domain of admissible tables. -/
def complement (t : Table) : Table :=
  ⟨t.c, t.d, t.a, t.b, t.rival, t.hypothesis, Nat.add_comm t.a t.c ▸ t.evidence⟩

/-- The same evidence cannot raise the probabilities of both H and its complement. -/
theorem complement_conflict : Conflict Raises (fun t => Raises (complement t)) := by
  refine ⟨⟨⟨2, 1, 1, 1, by decide, by decide, by decide⟩, by simp [Raises]⟩,
    ⟨⟨1, 1, 2, 1, by decide, by decide, by decide⟩, by simp [complement, Raises]⟩, ?_⟩
  rintro ⟨t, h, k⟩
  have p := (raises_iff t).mp h
  have q := (raises_iff (complement t)).mp k
  change t.c * t.b > t.d * t.a at q
  rw [Nat.mul_comm t.c, Nat.mul_comm t.d] at q
  exact Nat.not_lt_of_ge (Nat.le_of_lt p) q

/-- Holding the evidence fixed, a prediction with no possibility of failure need not confirm H. -/
theorem tautology_neutral (t : Table) (hb : t.b = 0) (hd : t.d = 0) :
    ¬ Raises t ∧ ¬ Raises (complement t) := by
  rw [raises_iff t, raises_iff (complement t)]
  simp [PositiveAssociation, complement, hb, hd]

end PhilLib.Confirmation
