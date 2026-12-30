import PhilLib.Logic.Defeasible

/-!
# Disjunctive rationality

Lehmann and Magidor, "What Does a Conditional Knowledge Base Entail?",
Lemmas 12 and 13. The latter is credited to David Makinson. Here inputs
are arbitrary sets of worlds and the rule is stated in its positive form.
-/

namespace PhilLib.Defeasible
open Comparison BeliefRevision
variable {W : Type}

/-- A conclusion from a disjunction follows from at least one disjunct.
The converse is a different rule. -/
def Disjunctive (s : Change W) :=
  ∀ p q c : Intension W, Accept s (fun x => p x ∨ q x) c → Accept s p c ∨ Accept s q c

/-- A selected world in a disjunct lets rational monotonicity recover that
disjunct. If the union is empty both conclusions hold by success. -/
theorem rational_disjunctive :
    Implies (restrict (Regular (W := W)) Rational) (restrict Regular Disjunctive) := by
  intro m h p q c a
  let u : Intension W := fun x => p x ∨ q x
  have choose (v : Intension W) (e : Entails v u) (live : ∃ x, expand (m.val u) v x) :
      Accept m.val v c := by
    have same : expand u v = v :=
      funext fun x => propext ⟨And.right,fun b => ⟨e x b,b⟩⟩
    have keep := h u v c ((compatible_iff ..).mpr live) a
    rw [same] at keep
    exact keep
  by_cases nonempty : ∃ x, u x
  · obtain ⟨x,b⟩ := m.property.2 u nonempty
    rcases m.property.1 u x b with d | d
    · exact .inl (choose p (fun _ => Or.inl) ⟨x,b,d⟩)
    · exact .inr (choose q (fun _ => Or.inr) ⟨x,b,d⟩)
  · exact .inl fun x b => (nonempty ⟨x,.inl (m.property.1 p x b)⟩).elim

/-- The only possible defeater is none. If a disjunct contains it, every
minimal member of that disjunct stays minimal in the union. -/
theorem one_edge : Disjunctive (minimal partialOrder) := by
  intro p q c a
  by_cases h : p none ∨ q none
  · rcases h with b | b
    · exact .inl fun x e => a x ⟨.inl e.1,fun y _ r => e.2 y (r.1.symm ▸ b) r⟩
    · exact .inr fun x e => a x ⟨.inr e.1,fun y _ r => e.2 y (r.1.symm ▸ b) r⟩
  · refine .inl fun x e => a x ⟨.inl e.1,?_⟩
    rintro _ b ⟨rfl,_⟩
    exact h b

/-- A three-state regular choice separates the two rules. -/
theorem disjunctive_strict :
    Strict (restrict (Regular (W := Option Bool)) Rational) (restrict Regular Disjunctive) :=
  ⟨rational_disjunctive,
    ⟨⟨_,smooth_regular partial_smooth⟩,one_edge,partial_not_rational⟩,
    rational_strict.witness⟩

/-- The same example is cumulative, so requiring both cut and cautious
monotonicity still leaves the converse open. -/
theorem cumulative_strict :
    Strict (restrict (fun s : Change (Option Bool) => Regular s ∧ Cumulative s) Rational)
      (restrict (fun s => Regular s ∧ Cumulative s) Disjunctive) := by
  have reg : Regular (id : Change (Option Bool)) := ⟨fun _ _ h => h,fun _ h => h⟩
  have cum : Cumulative (id : Change (Option Bool)) :=
    fun _ _ h => funext fun x => propext ⟨And.left,fun a => ⟨a,h x a⟩⟩
  exact ⟨fun m => rational_disjunctive ⟨_,m.property.1⟩,
    ⟨⟨_,smooth_regular partial_smooth,smooth_cumulative partial_smooth⟩,
      one_edge,partial_not_rational⟩,⟨⟨id,reg,cum⟩,fun _ _ _ _ a x b => a x b.1⟩⟩

end PhilLib.Defeasible
