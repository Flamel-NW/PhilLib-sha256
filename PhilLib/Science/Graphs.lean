import PhilLib.Science.Intervention
import PhilLib.Logic.Comparison

/-!
# Parents, graph surgery and stratified identification

A deterministic acyclic graph has the order U, X, Y. An edge is present
exactly when the structural equation changes under a change in that
argument with the remaining arguments fixed.
-/

namespace PhilLib.Science.Graph

open Comparison
variable {U X Y Z : Type}

/-- A direct edge from treatment X to outcome Y. -/
def Direct (m : Model U X Y) :=
  ∃ u x y, m.response u x ≠ m.response u y

/-- A direct edge from the background U to outcome Y. -/
def Background (m : Model U X Y) :=
  ∃ u v x, m.response u x ≠ m.response v x

/-- U has outgoing edges into treatment and outcome. -/
def Fork (m : Model U X Y) :=
  (∃ u v, m.treatment u ≠ m.treatment v) ∧ Background m

/-- A direct treatment edge is equivalent to a changed response under
some pair of interventions on the same background. -/
theorem direct_iff :
    Equivalent (Direct (U := U) (X := X) (Y := Y))
      (fun m => ∃ x y, intervene x m ≠ intervene y m) := by
  intro m
  constructor
  · rintro ⟨u,x,y,h⟩
    exact ⟨x,y,fun e => h (congrFun e u)⟩
  · rintro ⟨x,y,h⟩
    apply Classical.byContradiction
    exact fun n => h (funext fun u => Classical.byContradiction fun e => n ⟨u,x,y,e⟩)

/-- Perfect surgery on treatment cuts its incoming edge from U. -/
def surgery (x : X) (m : Model U X Y) : Model U X Y :=
  ⟨fun _ => x, m.response⟩

/-- The altered observational record contains the intervention response. -/
theorem record (x : X) (m : Model U X Y) (u : U) :
    observe (surgery x m) u = (x, intervene x m u) := rfl

/-- Surgery keeps the direct edge and removes the common cause structure. -/
theorem cut (x : X) (m : Model U X Y) :
    (Direct (surgery x m) ↔ Direct m) ∧ ¬ Fork (surgery x m) :=
  ⟨Iff.rfl,fun ⟨⟨_,_,n⟩,_⟩ => n rfl⟩

/-- Direct effect and confounding by a common parent are independent.
The first two witnesses also have identical observational records. -/
theorem edges_independent :
    Independent (Direct (U := Bool) (X := Bool) (Y := Bool)) Fork := by
  have treatment : ∃ u v : Bool, id u ≠ id v := ⟨false,true,Bool.false_ne_true⟩
  refine ⟨⟨⟨direct, ⟨false,false,true,Bool.false_ne_true⟩, ?_⟩,
    ⟨commonCause, ⟨treatment, false,true,false,Bool.false_ne_true⟩, ?_⟩⟩,
    ⟨⟨id,fun u x => u ^^ x⟩, ⟨false,false,true, Bool.false_ne_true⟩,
      treatment, false,true,false,Bool.false_ne_true⟩,
    ⟨⟨id,fun _ _ => false⟩,?_,?_⟩⟩
  · exact fun ⟨_,_,_,_,n⟩ => n rfl
  · exact fun ⟨_,_,_,n⟩ => n rfl
  · exact fun ⟨_,_,_,n⟩ => n rfl
  · exact fun ⟨_,_,_,_,n⟩ => n rfl

/-- Even complete natural observations cannot determine whether the
treatment has a direct causal effect. -/
theorem unobserved_edge :
    ¬ Determines (observe (U := Bool) (X := Bool) (Y := Bool)) Direct :=
  Determines.refute_verdict (x := direct) (y := commonCause) same_observations
    ⟨false,false,true,Bool.false_ne_true⟩ (fun ⟨_,_,_,n⟩ => n rfl)

/-- Every stratum represented in the population receives x somewhere. -/
def Overlap (z : U → Z) (x : X) (a : U → X) :=
  ∀ u, ∃ v, z v = z u ∧ a v = x

/-- The response depends on the background only through stratum Z.
For a fixed assignment, can every response at x be recovered? -/
def Identifies (z : U → Z) (x : X) (a : U → X) (Y : Type) :=
  Determines (fun f : Z → X → Y => fun u => f (z u) (a u))
    (fun f => fun u => f (z u) x)

/-- Responses at the target treatment are identified by sampling a
representative from each stratum, for any outcome space. -/
theorem overlap_sufficient (z : U → Z) (x : X) :
    Implies (Overlap z x) (fun a => Identifies z x a Y) := by
  intro a h
  apply (Determines.pointwise_iff _ _).mpr
  intro u f g e
  obtain ⟨v,k,t⟩ := h u
  have r : f (z v) (a v) = g (z v) (a v) := congrFun e v
  rw [k,t] at r
  exact r

/-- For unrestricted binary response surfaces the same support condition
is necessary. A missing stratum-treatment cell can hide a change. -/
theorem overlap_iff (z : U → Z) (x : X) :
    Equivalent (fun a => Identifies z x a Bool) (Overlap z x) := by
  classical
  intro a
  refine ⟨fun h u => ?_, overlap_sufficient z x a⟩
  apply Classical.byContradiction
  intro absent
  let g : Z → X → Bool := fun k t => if k = z u ∧ t = x then true else false
  have e : (fun v => g (z v) (a v)) = fun _ => false := by
    funext v
    have n : ¬ (z v = z u ∧ a v = x) := fun b => absent ⟨v,b⟩
    simp [g]
    exact fun l r => n ⟨l,r⟩
  have bad : g (z u) x = false :=
    (Determines.pointwise_iff _ _).mp h u g (fun _ _ => false) e
  simp [g] at bad

/-- Global treatment coverage can conceal an uncovered stratum. -/
theorem overlap_strict :
    Strict (Overlap (id : Bool → Bool) true) (fun a => ∃ v, a v = true) := by
  refine ⟨?_, ⟨id, ⟨true,rfl⟩, ?_⟩, fun _ => true, fun u => ⟨u,rfl,rfl⟩⟩
  · intro a h
    obtain ⟨v,_,e⟩ := h false
    exact ⟨v,e⟩
  · intro h
    obtain ⟨v,n,e⟩ := h false
    exact Bool.false_ne_true (n.symm.trans e)

end PhilLib.Science.Graph
