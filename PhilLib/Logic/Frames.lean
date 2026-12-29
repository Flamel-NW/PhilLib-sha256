import PhilLib.Logic.Basic

/-!
# Modal axioms and frame correspondence

Schemas range over all predicates on worlds. Frame properties for S4 and S5 are local hypotheses.
-/

namespace PhilLib.Frame

variable {W : Type} (R : Relation W)

def Reflexive := ∀ w, R w w
def Serial := ∀ w, ∃ v, R w v
def Symmetric := ∀ w v, R w v → R v w
def Transitive := ∀ w v u, R w v → R v u → R w u
def Euclidean := ∀ w v u, R w v → R w u → R v u

def T := ∀ p, Entails (Box R p) p
def D := ∀ p, Entails (Box R p) (Diamond R p)
def B := ∀ p, Entails p (Box R (Diamond R p))
def Four := ∀ p, Entails (Box R p) (Box R (Box R p))
def Five := ∀ p, Entails (Diamond R p) (Box R (Diamond R p))

/-- T is valid exactly on reflexive frames. -/
theorem t_iff : T R ↔ Reflexive R :=
  ⟨fun h w => h (R w) w (fun _ hv => hv), fun h _ w hp => hp w (h w)⟩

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
theorem b_iff : B R ↔ Symmetric R := by
  constructor
  · intro h w v hwv
    obtain ⟨u, hvu, rfl⟩ := h (fun u => u = w) w rfl v hwv
    exact hvu
  · exact fun h _ w hp v hv => ⟨w, h w v hv, hp⟩

/-- Axiom 4 characterizes transitivity. -/
theorem four_iff : Four R ↔ Transitive R :=
  ⟨fun h w v u hv hu => h (R w) w (fun _ hx => hx) v hv u hu,
   fun h _ w hp v hv u hu => hp u (h w v u hv hu)⟩

/-- Axiom 5 characterizes right Euclideanness. -/
theorem five_iff : Five R ↔ Euclidean R := by
  constructor
  · intro h w v u hv hu
    obtain ⟨z, hvz, rfl⟩ := h (fun z => z = u) w ⟨u, hu, rfl⟩ v hv
    exact hvz
  · rintro h _ w ⟨u, hu, hp⟩ v hv
    exact ⟨u, h w v u hv hu, hp⟩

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

end PhilLib.Frame
