import PhilLib.Logic.Basic

/-!
# Modal axioms and frame correspondence

Schemas range over all predicates on worlds. Frame properties for S4 and S5 are local hypotheses.
-/

namespace PhilLib.Frame

universe u

variable {W : Type u} (R : Relation W)

/-- Each world accesses itself. -/
def Reflexive := ∀ w, R w w
/-- Every world has at least one successor. -/
def Serial := ∀ w, ∃ v, R w v
/-- Each accessibility edge can be traversed in reverse. -/
def Symmetric := ∀ w v, R w v → R v w
/-- Every two-step path has a direct accessibility edge. -/
def Transitive := ∀ w v u, R w v → R v u → R w u
/-- Any two successors of a world are related in the stated order. -/
def Euclidean := ∀ w v u, R w v → R w u → R v u

/-- Axiom T requires every necessity to hold at the evaluation world. -/
def T := ∀ p, Entails (Box R p) p
/-- Axiom D requires every necessity to be possible. -/
def D := ∀ p, Entails (Box R p) (Diamond R p)
/-- Axiom B requires each truth to remain possible at every accessible world. -/
def B := ∀ p, Entails p (Box R (Diamond R p))
/-- Axiom 4 requires every necessity to be necessary at each accessible world. -/
def Four := ∀ p, Entails (Box R p) (Box R (Box R p))
/-- Axiom 5 requires every possibility to be necessarily possible. -/
def Five := ∀ p, Entails (Diamond R p) (Box R (Diamond R p))

/-- T is valid exactly on reflexive frames. -/
theorem t_iff : T R ↔ Reflexive R :=
  ⟨fun h w => (box_elim_iff_edge R w w).mp (fun p => h p w),
   fun h p w => (box_elim_iff_edge R w w).mpr (h w) p⟩

/-- D is valid exactly when each world has a successor. -/
theorem d_iff : D R ↔ Serial R := by
  constructor
  · intro h w
    obtain ⟨v, hv, _⟩ := h (fun _ => True) w (fun _ _ => trivial)
    exact ⟨v, hv⟩
  · intro h _ w hp
    obtain ⟨v, hv⟩ := h w
    exact ⟨v, hv, hp v hv⟩

/-- B characterizes symmetric accessibility. -/
theorem b_iff : B R ↔ Symmetric R :=
  box_diamond_return_iff R R

/-- Axiom 4 characterizes transitivity. -/
theorem four_iff : Four R ↔ Transitive R :=
  box_chain_iff R R R

/-- Axiom 5 characterizes right Euclideanness. -/
theorem five_iff : Five R ↔ Euclidean R :=
  ⟨fun h w v u e => (diamond_transfer_iff R R w v).mp (fun p a => h p w a v e) u,
   fun h p w a v e => (diamond_transfer_iff R R w v).mpr (fun u => h w v u e) p a⟩

/-- S4 frames carry a preorder. -/
structure S4 : Prop where
  refl : Reflexive R
  trans : Transitive R

/-- S5 frames carry an equivalence relation. -/
structure S5 : Prop extends S4 R where
  symm : Symmetric R

/-- T and 4 jointly characterize S4 frames. -/
theorem s4_iff : S4 R ↔ T R ∧ Four R := by
  rw [t_iff, four_iff]
  exact ⟨fun h => ⟨h.refl, h.trans⟩, fun h => ⟨h.1, h.2⟩⟩

/-- T and 5 suffice to characterize S5 frames. -/
theorem s5_iff : S5 R ↔ T R ∧ Five R := by
  rw [t_iff, five_iff]
  constructor
  · intro h
    exact ⟨h.refl, fun x y z hy hz => h.trans y x z (h.symm x y hy) hz⟩
  · rintro ⟨hr, he⟩
    have hs : Symmetric R := fun x y hy => he x y x hy (hr x)
    exact ⟨⟨hr, fun x y z hy hz => he y x z (hs x y hy) hz⟩, hs⟩

/-- Modal collapse rules out edges between distinct worlds. It permits worlds without successors. -/
theorem collapse_iff : (∀ p, Entails p (Box R p)) ↔ ∀ w v, R w v → v = w :=
  ⟨fun h w v hv => h (fun z => z = w) w rfl v hv,
   fun h _ w hp v hv => (h w v hv).symm ▸ hp⟩

/-- A two-world frame is reflexive and transitive but fails symmetry. -/
theorem s4_not_s5 :
    ∃ r : Relation Bool, S4 r ∧ ¬ S5 r := by
  let r : Relation Bool := fun w v => w = true → v = true
  refine ⟨r, ⟨fun _ h => h, fun _ _ _ f g h => g (f h)⟩, ?_⟩
  intro h
  have bad : false = true := h.symm false true (fun _ => rfl) rfl
  cases bad

/-- Directed reachability in zero or more steps. Used to test the need for
one-step symmetry and Euclideanness in different comparison backgrounds. -/
inductive Reach {W : Type u} (R : Relation W) (x : W) : W → Prop where
  | start : Reach R x x
  | step {y z} : Reach R x y → R y z → Reach R x z

namespace Reach

variable {R : Relation W} {x y z : W} {p : Intension W}

/-- A predicate preserved across each edge is preserved along every finite path. -/
theorem propagate (path : Reach R x y) (stable : Entails p (Box R p)) : p x → p y := by
  induction path with
  | start => exact id
  | step _ edge ih => exact fun h => stable _ (ih h) _ edge

/-- A backwards preservation rule transports truth against the path.
This does not require the existence of any reverse edge. -/
theorem reflect (path : Reach R x y) (back : ∀ a b, R a b → p b → p a) : p y → p x :=
  path.propagate (p := fun t => p t → p x) (fun _ k _ edge h => k (back _ _ edge h)) id

/-- Concatenation uses the forward closure of reachability from a fixed point. -/
theorem trans (first : Reach R x y) (second : Reach R y z) : Reach R x z :=
  second.propagate (p := Reach R x) (fun _ route _ e => route.step e) first

/-- All forward-closed predicates together detect finite reachability, including
the zero-step path. The converse uses the set reachable from the starting point. -/
theorem iff_invariants (R : Relation W) (x y : W) :
    Reach R x y ↔ ∀ p, Entails p (Box R p) → p x → p y :=
  ⟨fun route _ stable => route.propagate stable,
   fun h => h (Reach R x) (fun _ route _ e => route.step e) .start⟩

end Reach

end PhilLib.Frame
