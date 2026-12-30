import PhilLib.Ethics.Population
import PhilLib.Logic.Determination

/-! # Outcome dependence, local maximization and optimal rules -/

namespace PhilLib.Consequences

open Comparison

variable {A O : Type}

/-- Every act in the domain is feasible. Ties at the maximum are permitted. -/
def Best (score : A → Nat) (a : A) := ∀ b, score b ≤ score a

/-- The act passes if its outcome maximizes value over the feasible menu. -/
def Act (out : A → O) (value : O → Nat) := Best (value ∘ out)

/-- Permission depends only on what the act brings about. -/
def Extensional (out : A → O) (permit : A → Prop) := Determines out permit

/-- Maximization depends only on consequences even on menus without a maximum. -/
theorem invariant (out : A → O) (v : O → Nat) : Extensional out (Act out v) := by
  intro a b e
  simp [Act, Best, e]

/-- For a nonempty permission set on a fixed menu, outcome dependence is
equivalent to rationalizability by some binary-valued outcome score. -/
theorem representation (out : A → O) :
    Equivalent (fun p : {p : A → Prop // ∃ a, p a} => Extensional out p.val)
      (fun p => ∃ v : O → Nat, (∀ o, v o ≤ 1) ∧ Equivalent p.val (Act out v)) := by
  classical
  intro p
  constructor
  · intro h
    let v (o : O) := if ∃ a, p.val a ∧ out a = o then 1 else 0
    have bound (o) : v o ≤ 1 := by unfold v; split <;> decide
    have val (a) (ha : p.val a) : v (out a) = 1 := ite_eq_left ⟨a, ha, rfl⟩
    refine ⟨v, bound, fun a => ⟨fun ha b => ?_, fun ha => ?_⟩⟩
    · change v (out b) ≤ v (out a)
      rw [val a ha]
      exact bound _
    · obtain ⟨b, hb⟩ := p.property
      have le : v (out b) ≤ v (out a) := ha b
      rw [val b hb] at le
      by_cases e : ∃ c, p.val c ∧ out c = out a
      · obtain ⟨c,hc,ec⟩ := e
        exact (h c a ec) ▸ hc
      · simp [v, e] at le
  · rintro ⟨v, _, hp⟩
    rw [hp.eq]
    exact invariant _ _

/-- A rule recommends one act in each of two contexts. -/
abbrev Code (A : Type) := A × A

/-- Actual value of complying in both contexts, with equal weight. -/
def score (u v : A → Nat) (r : Code A) := u r.1 + v r.2

/-- A rule evaluated against a specified set of available codes. -/
def Optimal (available : Code A → Prop) (u v : A → Nat) (r : Code A) :=
  available r ∧ ∀ s, available s → score u v s ≤ score u v r

/-- Independent replacement of either recommendation suffices for
agreement between local act tests and global rule evaluation. -/
theorem separable (u v : A → Nat) (available : Code A → Prop)
    (replace : ∀ r, available r → ∀ a, available (a, r.2) ∧ available (r.1, a)) :
    Equivalent (Optimal available u v)
      (fun r => available r ∧ Best u r.1 ∧ Best v r.2) := by
  intro r
  constructor
  · rintro ⟨ha,h⟩
    exact ⟨ha, fun a => Nat.le_of_add_le_add_right (h _ (replace r ha a).1),
      fun a => Nat.le_of_add_le_add_left (h _ (replace r ha a).2)⟩
  · rintro ⟨ha,h,k⟩
    exact ⟨ha,fun s _ => Nat.add_le_add (h s.1) (k s.2)⟩

/-- A code that cannot distinguish contexts must sacrifice the first
local optimum to obtain a larger gain in the second. -/
theorem uniform_conflict :
    Conflict (Optimal (fun r : Code Bool => r.1 = r.2)
      (fun a => if a then 1 else 0) (fun a => if a then 0 else 2))
      (fun r => Best (fun a : Bool => if a then 1 else 0) r.1) := by
  refine ⟨⟨(false,false), rfl, ?_⟩, ⟨(true,true), ?_⟩, ?_⟩
  · rintro ⟨a,b⟩ (e : a = b)
    subst b
    cases a <;> decide
  · intro b
    cases b <;> decide
  · rintro ⟨⟨a,b⟩,⟨(e : a = b),h⟩,k⟩
    subst b
    cases a
    · exact absurd (k true) (by decide)
    · exact absurd (h (false,false) rfl) (by decide)

/-- Evaluate an act by the absence of any strictly better alternative. -/
def Unbeaten (out : A → Population.Population)
    (better : Population.Population → Population.Population → Prop) (a : A) :=
  ∀ b, ¬ better (out b) (out a)

/-- The pairwise total welfare ranking induces the total act test. -/
theorem total_iff (out : A → Population.Population) :
    Equivalent (Unbeaten out Population.Total) (Act out Population.Population.welfare) :=
  fun a => SocialChoice.Preference.undefeated_iff
    (fun b c => Population.Total (out b) (out c)) (Population.Population.welfare ∘ out) a
    (fun _ => Iff.rfl)

/-- Equal population size is sufficient for agreement of maximizing sets. -/
theorem fixed (out : A → Population.Population) (size : ∀ a b, (out a).size = (out b).size) :
    Equivalent (Unbeaten out Population.Average) (Act out Population.Population.welfare) := by
  apply Equivalent.trans _ (total_iff out)
  intro a
  exact forall_congr' fun b =>
    not_congr (Population.fixed_average ⟨(out b, out a), size b a⟩)

/-- The menu consists of one small population and its extension by a positive life. -/
def menu (add : Bool) : Population.Population :=
  if add then ⟨2,11,by decide⟩ else ⟨1,10,by decide⟩

/-- Total and average tests select disjoint sets in the addition menu. -/
theorem welfare_conflict :
    Conflict (Act menu Population.Population.welfare) (Unbeaten menu Population.Average) := by
  refine ⟨⟨true, ?_⟩, ⟨false, ?_⟩, ?_⟩
  · intro b
    cases b <;> decide
  · intro b
    cases b <;> simp [Population.Average, menu]
  · rintro ⟨a,h,k⟩
    cases a
    · exact absurd (h true) (by decide)
    · exact k false (by unfold Population.Average; decide)

end PhilLib.Consequences
