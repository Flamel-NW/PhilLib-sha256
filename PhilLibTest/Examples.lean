import PhilLib

/-!
# PhilLib examples and regression tests

Importing PhilLib suffices for all these examples of downstream use.
-/

open PhilLib

section
variable {W : Type} (R : Relation W)

/-- An S5 model supports factivity and both positive and negative introspection. -/
example (h : Frame.S5 R) (p : Intension W) :
    Entails (Box R p) p ∧ Entails (Box R p) (Box R (Box R p)) ∧
    Entails (fun w => ¬ Box R p w) (Box R (fun w => ¬ Box R p w)) := by
  have he := (Frame.five_iff R).mp (((Frame.s5_iff R).mp h).2)
  exact ⟨(Frame.t_iff R).mpr h.refl p, Epistemology.positive_introspection h.trans p,
    Epistemology.negative_introspection he p⟩

/-- On a frame without edges, a necessary proposition may be false. -/
example : ¬ Frame.T (fun (_ _ : Unit) => False) :=
  fun ht => (Frame.t_iff _).mp ht ()

/-- Derive a boxed self-implication using syntactic monotonicity. -/
example (p : Modal.Formula Bool) :
    Modal.Provable (fun _ => False) (.imp (.box p) (.box p)) :=
  Modal.regularity (.taut (fun _ h => h))

/-- A distinct epistemic alternative rules out universal knowability. -/
example (h : Frame.Reflexive R) {w v : W} (edge : R w v) (diff : v ≠ w) :
    ¬ Epistemology.Knowable R (Box R) :=
  fun k => diff (((Epistemology.knowable_iff_identity h h).mp k w v).mp edge)

end

open Counterfactual in
/-- An impossible antecedent makes conditional excluded middle vacuous without a closest world. -/
example : CEM (closest (fun (_ _ : Unit) => 0)) () (fun _ => False) ∧
    ¬ ∃ v, closest (fun (_ _ : Unit) => 0) () (fun _ => False) v :=
  ⟨fun _ => .inl (fun _ h => h.1.elim), fun ⟨_, h⟩ => h.1⟩

open Counterfactual in
/-- A satisfiable antecedent has a unique closest world when there are no ties. -/
example {W : Type} (r : W → W → Nat) (w : W) (p : Intension W)
    (strict : ∀ u v, r w u = r w v → u = v) (hp : ∃ u, p u) :
    ∃ u, closest r w p u ∧ ∀ v, closest r w p v → v = u :=
  (cem_iff_unique _ _ _ (closest_nonempty r w p hp)).mp
    ((cem_all_iff_noTies r w).mpr strict p)

open Gettier Gettier.Ford in
example : JTB scene conclusion .barcelona ∧ ¬ Knows scene conclusion .barcelona :=
  ⟨lucky_truth, not_known⟩

open Tracking Tracking.Zoo in
example : ¬ MPClosed scene ∧ Safe scene 2 notPaintedMule ∧ ¬ Sensitive scene notPaintedMule :=
  ⟨closure_fails, sensitivity_safety_separation.2⟩

open Language in
example (G : Bool → Prop) :
    ¬ The (fun _ => True) G ↔ ¬ Unique (fun _ : Bool => True) ∨
      The (fun _ => True) (fun x => ¬ G x) :=
  scope_negation _ G

open Mereology in
/-- A discrete domain satisfies strong supplementation. -/
example {A : Type} : StrongSupplementation (@Eq A) := by
  intro x y h
  refine ⟨x, rfl, ?_⟩
  rintro ⟨z, hx, hy⟩
  exact h (hx.symm.trans hy)

example : ¬ WellFounded Grounding.regress := Grounding.regress_not_wellFounded

open Supervenience in
example {W I P M : Type} (phys : W → I → P) (f : P → M) :
    Weak phys (fun w i => f (phys w i)) :=
  weak_of_strong (physical := phys) (Determines.post (fun x : W × I => phys x.1 x.2) f)

open Science in
example : ¬ ∃ estimate : (Bool → Bool × Bool) → (Bool → Bool),
    ∀ m, estimate (observe m) = intervene true m := by
  rintro ⟨estimate, h⟩
  exact different_interventions ((h direct).symm.trans
    ((congrArg estimate same_observations).trans (h commonCause)))

open Deontic in
/-- The monadic reading is consistent in the absence of ideal successors. -/
example : Monadic (fun (_ _ : Unit) => False) (fun _ => False) (fun _ => True) () :=
  ⟨fun _ h => h, fun _ _ _ => trivial, fun _ _ h => h.elim, id⟩

open SocialChoice.Condorcet in
example : ¬ ∃ x, SocialChoice.CondorcetWinner social x := no_winner

open Abstraction in
example {D : Type} (x : D) : number (fun y => y = x) ≠ number (fun _ => False) :=
  fun h => (zero_iff _).mp h x rfl
