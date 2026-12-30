import PhilLib.Ethics.Dilemmas

/-!
# Actualizability and an agent's power to guarantee an outcome

Outcomes of one choice can differ because of chance or the choices of
others. An action must have at least one outcome before it can guarantee
a proposition. This is a one-step reading without a temporal STIT language.
-/
namespace PhilLib.Deontic
open Comparison
variable {A W : Type}

/-- Available actions and their possible outcomes, indexed by the initial point. -/
abbrev Options (W A : Type) := W → A → W → Prop

/-- The union of the outcome sets of available choices. -/
def possible (out : Options W A) : Relation W := fun w v => ∃ a, out w a v

/-- A nonempty choice cell all of whose possible outcomes meet the requirement. -/
def Ensure (out : Options W A) (w : W) (p : Intension W) :=
  ∃ a, (∃ v, out w a v) ∧ ∀ v, out w a v → p v

/-- Every duty can be guaranteed by the agent. -/
def OughtControl (out : Options W A) (ideal : Relation W) :=
  ∀ w p, Box ideal p w → Ensure out w p

/-- With all predicates available, guaranteeing every obligation is equivalent
to the existence of a live option contained in the ideal possibilities. -/
theorem control_iff (out : Options W A) :
    Equivalent (OughtControl out) (fun ideal => ∀ w, Ensure out w (ideal w)) := by
  intro ideal
  constructor
  · exact fun h w => h w (ideal w) (fun _ i => i)
  · intro h w p b
    obtain ⟨a,v,k⟩ := h w
    exact ⟨a,v,fun u e => b u (k u e)⟩

/-- Control implies actualizability on the induced feasibility relation. -/
theorem control_possible (out : Options W A) :
    Implies (OughtControl out) (OughtImpliesCan (possible out)) := by
  intro ideal h p w b
  obtain ⟨a,⟨v,k⟩,c⟩ := h w p b
  exact ⟨v,⟨a,k⟩,c v k⟩

/-- Exact recovery condition for all possible assignments of obligations.
Each attainable outcome must also be available through a singleton choice. -/
theorem control_recovery :
    Equivalent (fun out : Options W A =>
      Equivalent (OughtControl out) (OughtImpliesCan (possible out)))
      (fun out => (∀ w, ∃ v, possible out w v) →
        ∀ w v, possible out w v → Ensure out w (· = v)) := by
  intro out
  constructor
  · intro e live w v b
    let goal : Relation W := fun x y => x = w → y = v
    have h : OughtImpliesCan (possible out) goal := by
      apply (ability_iff _ _).mpr
      intro x
      by_cases k : x = w
      · exact ⟨v,k.symm ▸ b,fun _ => rfl⟩
      obtain ⟨u,a⟩ := live x
      exact ⟨u,a,fun t => (k t).elim⟩
    exact (e goal).mpr h w (· = v) (fun _ a => a rfl)
  · intro recover ideal
    refine ⟨control_possible _ _,fun h w p b => ?_⟩
    have live : ∀ u, ∃ v, possible out u v := by
      intro u
      obtain ⟨v,a,_⟩ := (ability_iff _ _).mp h u
      exact ⟨v,a⟩
    obtain ⟨v,k,c⟩ := h p w b
    obtain ⟨a,l,f⟩ := recover live w v k
    exact ⟨a,l,fun u t => (f u t).symm ▸ c⟩

/-- One action with two outcomes permits a fortunate result without
guaranteeing it. A trivial ideal shows control itself is consistent. -/
theorem control_strict :
    Strict (OughtControl (fun _ _ _ => True : Options Bool Unit))
      (OughtImpliesCan (possible (fun _ _ _ => True : Options Bool Unit))) := by
  refine ⟨control_possible _,⟨fun _ v => v = true,?_,?_⟩,fun _ _ => True,?_⟩
  · exact (ability_iff _ _).mpr fun _ => ⟨true,⟨(),trivial⟩,rfl⟩
  · intro h
    obtain ⟨_,_,a⟩ := (control_iff _ _).mp h true
    exact Bool.false_ne_true (a false trivial)
  · exact (control_iff _ _).mpr fun _ => ⟨(),⟨false,trivial⟩,fun _ _ => trivial⟩

/-- Changing the ability test cannot restore the monadic Chisholm package. -/
theorem control_chisholm (out : Options W A) {ideal : Relation W}
    (h : OughtControl out ideal) (go tell : Intension W) (w : W) :
    ¬ Monadic ideal go tell w :=
  chisholm_impossible (control_possible _ _ h) go tell w

end PhilLib.Deontic
