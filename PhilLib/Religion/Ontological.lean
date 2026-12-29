import PhilLib.Logic.Frames
import PhilLib.Logic.Comparison

/-!
# The propositional core of the modal ontological argument

The interpretation of p is left open. Both directions share the local premise
that every accessible p-world makes p necessary. Neither possibility premise is
assumed by the library. No individuals or de re modalities are introduced.
-/

namespace PhilLib.Ontological

open Comparison

variable {W : Type} {R : Relation W} {p : Intension W} {w : W}

/-- The schema from possible necessity to truth at the evaluation world. -/
def ToActual (R : Relation W) := ∀ p, Entails (Diamond R (Box R p)) p

/-- The schema from possible necessity to necessity at the evaluation world. -/
def ToNecessary (R : Relation W) := ∀ p, Entails (Diamond R (Box R p)) (Box R p)

/-- Possible necessity implies actuality for every proposition exactly on symmetric frames.
Taking p to be the successors of v recovers the edge from v back to w. -/
theorem actual_iff_symmetric :
    Equivalent (ToActual (W := W)) Frame.Symmetric := by
  intro r
  constructor
  · exact fun h x y hxy => h (r y) x ⟨y, hxy, fun _ e => e⟩
  · rintro h q x ⟨y, hxy, hy⟩
    exact hy x (h x y hxy)

/-- Possible necessity implies necessity for every proposition exactly when
any two successors of the same world are accessible from one another. -/
theorem necessary_iff_euclidean :
    Equivalent (ToNecessary (W := W)) Frame.Euclidean := by
  intro r
  constructor
  · exact fun h x y z hxy hxz => h (r y) x ⟨y, hxy, fun _ e => e⟩ z hxz
  · rintro h q x ⟨y, hxy, hy⟩ z hxz
    exact hy z (h x y z hxy hxz)

/-- The actuality schema has the same frame validity as axiom B. -/
theorem actual_iff_B : Equivalent (ToActual (W := W)) Frame.B :=
  fun r => (actual_iff_symmetric r).trans (Frame.b_iff r).symm

/-- The necessity schema has the same frame validity as axiom 5. -/
theorem necessary_iff_five : Equivalent (ToNecessary (W := W)) Frame.Five :=
  fun r => (necessary_iff_euclidean r).trans (Frame.five_iff r).symm

/-- A two-cycle, a common sink, identity, and an ordered two-point chain
witness all four combinations. All four frames have successors at every world. -/
theorem schemas_independent :
    Independent (ToActual (W := Bool)) ToNecessary := by
  let cycle : Relation Bool := fun x y => x ≠ y
  let sink : Relation Bool := fun _ y => y = true
  let chain : Relation Bool := fun x y => x = true → y = true
  constructor
  · constructor
    · refine ⟨cycle, (actual_iff_symmetric cycle).mpr (fun _ _ h => Ne.symm h), ?_⟩
      intro h
      exact (necessary_iff_euclidean cycle).mp h false true true
        (by change false ≠ true; decide) (by change false ≠ true; decide) rfl
    · refine ⟨sink, (necessary_iff_euclidean sink).mpr (fun _ _ _ _ h => h), ?_⟩
      intro h
      have bad : false = true := (actual_iff_symmetric sink).mp h false true rfl
      cases bad
  · exact ⟨Eq, (actual_iff_symmetric _).mpr (fun _ _ h => h.symm),
      (necessary_iff_euclidean _).mpr (fun _ _ _ h k => h.symm.trans k)⟩
  · refine ⟨chain, ?_, ?_⟩
    · intro h
      have bad : false = true := (actual_iff_symmetric chain).mp h false true (fun _ => rfl) rfl
      cases bad
    · intro h
      have bad : false = true :=
        (necessary_iff_euclidean chain).mp h false true false (fun _ => rfl) id rfl
      cases bad

/-- Global stability of the particular proposition p. -/
def Stable (R : Relation W) (p : Intension W) := Entails p (Box R p)

/-- Local form of the shared modal premise, evaluated at w. -/
def StableAt (R : Relation W) (p : Intension W) := Box R (fun v => p v → Box R p v)

/-- Stability at every world supplies the boxed premise at any chosen world. -/
theorem local_of_stable (h : Stable R p) : Valid (StableAt R p) :=
  necessitate R h

/-- Possibility and the shared premise give possible necessity on any frame. -/
theorem possible_necessity (h : StableAt R p w) (hp : Diamond R p w) :
    Diamond R (Box R p) w := by
  obtain ⟨v, hv, pv⟩ := hp
  exact ⟨v, hv, h v hv pv⟩

/-- Symmetry suffices to conclude actuality from the forward possibility premise. -/
theorem forward_actual (sym : Frame.Symmetric R) (h : StableAt R p w)
    (hp : Diamond R p w) : p w :=
  (actual_iff_symmetric R).mpr sym p w (possible_necessity h hp)

/-- Euclideanness suffices for the forward argument's necessity conclusion. -/
theorem forward_necessary (eu : Frame.Euclidean R) (h : StableAt R p w)
    (hp : Diamond R p w) : Box R p w :=
  (necessary_iff_euclidean R).mpr eu p w (possible_necessity h hp)

/-- The reverse premise is the possibility of the negation. The same stability
assumption now yields necessary negation, with no separate stability assumption for negation. -/
theorem reverse_necessary (eu : Frame.Euclidean R) (h : StableAt R p w)
    (hn : Diamond R (fun v => ¬ p v) w) : Box R (fun v => ¬ p v) w := by
  obtain ⟨u, hu, npu⟩ := hn
  exact fun v hv pv => npu (forward_necessary eu h ⟨v, hv, pv⟩ u hu)

/-- Global stability already rules out actual truth in the presence of a possible negation. -/
theorem reverse_actual (h : Stable R p) (hn : Diamond R (fun v => ¬ p v) w) : ¬ p w := by
  obtain ⟨v, hv, npv⟩ := hn
  exact fun pw => npv (h w pw v hv)

/-- With global stability, seriality and symmetry already make forward possibility
equivalent to actuality, without requiring transitivity or axiom 5. -/
theorem stable_forward (s : Frame.Serial R) (sym : Frame.Symmetric R) (h : Stable R p) :
    Equivalent (Diamond R p) p :=
  fun x => ⟨forward_actual sym (local_of_stable h x),
    fun px => (Frame.d_iff R).mpr s p x (h x px)⟩

/-- On the same frames, the reverse possibility is equivalent to actual negation. -/
theorem stable_reverse (s : Frame.Serial R) (sym : Frame.Symmetric R) (h : Stable R p) :
    Equivalent (Diamond R (fun v => ¬ p v)) (fun v => ¬ p v) := by
  intro x
  refine ⟨reverse_actual h, ?_⟩
  intro hn
  obtain ⟨v, hv⟩ := s x
  exact ⟨v, hv, fun pv => hn (h v pv x (sym x v hv))⟩

/-- On serial Euclidean frames, the local premise makes the forward possibility
equivalent to necessity at each world where the premise holds. -/
theorem forward_equivalent (s : Frame.Serial R) (eu : Frame.Euclidean R) (p : Intension W) :
    Equivalent (fun x : {v // StableAt R p v} => Diamond R p x.val)
      (fun x => Box R p x.val) :=
  fun x => ⟨forward_necessary eu x.property, (Frame.d_iff R).mpr s p x.val⟩

/-- On the same domain the reverse possibility is equivalent to necessary negation. -/
theorem reverse_equivalent (s : Frame.Serial R) (eu : Frame.Euclidean R) (p : Intension W) :
    Equivalent (fun x : {v // StableAt R p v} => Diamond R (fun v => ¬ p v) x.val)
      (fun x => Box R (fun v => ¬ p v) x.val) :=
  fun x => ⟨reverse_necessary eu x.property, (Frame.d_iff R).mpr s _ x.val⟩

/-- On any serial Euclidean frame the two possibility premises are separately
satisfiable but jointly impossible among stable propositions at a fixed world. -/
theorem premises_conflict (s : Frame.Serial R) (eu : Frame.Euclidean R) (w : W) :
    Conflict (fun p : {q // Stable R q} => Diamond R p.val w)
      (fun p => Diamond R (fun v => ¬ p.val v) w) := by
  obtain ⟨u, hu⟩ := s w
  refine ⟨⟨⟨fun _ => True, fun _ _ _ _ => trivial⟩, u, hu, trivial⟩,
    ⟨⟨fun _ => False, fun _ h _ _ => h⟩, u, hu, id⟩, ?_⟩
  rintro ⟨q, hp, v, hv, hn⟩
  exact hn (forward_necessary eu (local_of_stable q.property w) hp v hv)

def universal : Relation Bool := fun _ _ => True

/-- A reflexive transitive frame can admit both possibility premises even for
a globally stable proposition. Neither direction yields its necessity verdict here. -/
theorem s4_both_premises :
    ∃ r : Relation Bool, Frame.S4 r ∧ ∃ q, Stable r q ∧
      Diamond r q false ∧ Diamond r (fun v => ¬ q v) false := by
  let r : Relation Bool := fun x y => x = true → y = true
  exact ⟨r, ⟨fun _ => id, fun _ _ _ f g e => g (f e)⟩,
    fun b => b = true, fun _ e _ h => h e,
    ⟨true, fun _ => rfl, rfl⟩, false, id, by decide⟩

/-- With universal accessibility on two worlds, dropping any one of the shared
premise and the two opposed possibility premises restores consistency. -/
theorem two_world_trilemma :
    Trilemma (fun p => StableAt universal p false) (fun p => Diamond universal p false)
      (fun p => Diamond universal (fun v => ¬ p v) false) := by
  have eu : Frame.Euclidean universal := fun _ _ _ _ _ => trivial
  refine ⟨⟨fun _ => True, fun _ _ _ _ _ => trivial, false, trivial, trivial⟩,
    ⟨fun _ => False, fun _ _ h _ _ => h, false, trivial, id⟩,
    ⟨fun b => b = true, ⟨true, trivial, rfl⟩, false, trivial, by decide⟩, ?_⟩
  rintro _ h hp ⟨v, hv, n⟩
  exact n (forward_necessary eu h hp v hv)

end PhilLib.Ontological
