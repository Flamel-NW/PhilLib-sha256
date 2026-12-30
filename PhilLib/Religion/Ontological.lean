import PhilLib.Logic.Frames
import PhilLib.Logic.Comparison

/-!
# The propositional core of the modal ontological argument

The interpretation of p is left open. Both directions share the local premise
that every accessible p-world makes p necessary. Neither possibility premise is
assumed by the library. No individuals or de re modalities are introduced.
-/

namespace PhilLib.Ontological

universe u

open Comparison

variable {W : Type u} {R : Relation W} {p : Intension W} {w : W}

/-- The schema from possible necessity to truth at the evaluation world. -/
def ToActual (R : Relation W) := ∀ p, Entails (Diamond R (Box R p)) p

/-- The schema from possible necessity to necessity at the evaluation world. -/
def ToNecessary (R : Relation W) := ∀ p, Entails (Diamond R (Box R p)) (Box R p)

/-- Possible necessity implies actuality for every proposition exactly on symmetric frames.
Taking p to be the successors of v recovers the edge from v back to w. -/
theorem actual_iff_symmetric :
    Equivalent (ToActual (W := W)) Frame.Symmetric :=
  fun r => ⟨fun h x y e => (box_elim_iff_edge r y x).mp (fun p a => h p x ⟨y, e, a⟩),
    fun h p x ⟨y, e, a⟩ => (box_elim_iff_edge r y x).mpr (h x y e) p a⟩

/-- Possible necessity implies necessity for every proposition exactly when
any two successors of the same world are accessible from one another. -/
theorem necessary_iff_euclidean :
    Equivalent (ToNecessary (W := W)) Frame.Euclidean :=
  fun r => ⟨fun h x y z e => (box_transfer_iff r r y x).mp (fun p a => h p x ⟨y, e, a⟩) z,
    fun h p x ⟨y, e, a⟩ => (box_transfer_iff r r y x).mpr (fun z => h x y z e) p a⟩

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
    Diamond R (Box R p) w :=
  diamond_mp h hp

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
satisfiable but jointly impossible at a fixed world among globally stable propositions. -/
theorem premises_conflict (s : Frame.Serial R) (eu : Frame.Euclidean R) (w : W) :
    Conflict (fun p : {q // Stable R q} => Diamond R p.val w)
      (fun p => Diamond R (fun v => ¬ p.val v) w) := by
  obtain ⟨u, hu⟩ := s w
  refine ⟨⟨⟨fun _ => True, fun _ _ _ _ => trivial⟩, u, hu, trivial⟩,
    ⟨⟨fun _ => False, fun _ h _ _ => h⟩, u, hu, id⟩, ?_⟩
  rintro ⟨q, hp, v, hv, hn⟩
  exact hn (forward_necessary eu (local_of_stable q.property w) hp v hv)

/-- A two-world frame with every ordered pair accessible. -/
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

open Frame (Reach)

/-- Stability propagates truth along a finite directed path. -/
theorem stable_along {q : Intension W} {x y : W} (h : Stable R q)
    (route : Reach R x y) (a : q x) : q y :=
  route.propagate h a

/-- For globally stable contents the conflict at w requires a live successor set in which each member reaches every other by a finite path. -/
theorem premises_conflict_iff (w : W) :
    Conflict (fun p : {q // Stable R q} => Diamond R p.val w)
      (fun p => Diamond R (fun v => ¬ p.val v) w) ↔
    (∃ x, R w x) ∧ ∀ x y, R w x → R w y → Reach R x y := by
  constructor
  · intro h
    obtain ⟨_,x,hx,_⟩ := h.left
    refine ⟨⟨x,hx⟩,?_⟩
    intro a b ha hb
    exact Classical.byContradiction fun n => h.incompatible
      ⟨⟨Reach R a,fun _ r _ e => .step r e⟩,⟨a,ha,.start⟩,b,hb,n⟩
  · rintro ⟨⟨x,hx⟩,connected⟩
    refine ⟨⟨⟨fun _ => True,fun _ _ _ _ => trivial⟩,x,hx,trivial⟩,
      ⟨⟨fun _ => False,fun _ h _ _ => h⟩,x,hx,id⟩,?_⟩
    rintro ⟨p,⟨a,ha,yes⟩,b,hb,no⟩
    exact no (stable_along p.property (connected a b ha hb) yes)

/-- At a fixed point, possibility agrees with necessity for either polarity exactly when there is a successor and the successors agree on the proposition. -/
theorem possibility_necessity_iff (p : Intension W) (w : W) :
    ((Diamond R p w ↔ Box R p w) ↔
      (Diamond R (fun v => ¬ p v) w ↔ Box R (fun v => ¬ p v) w)) ∧
    ((Diamond R p w ↔ Box R p w) ↔
      (∃ x, R w x) ∧ ∀ x y, R w x → R w y → (p x ↔ p y)) := by
  have shape (q : Intension W) : (Diamond R q w ↔ Box R q w) ↔
      (∃ x, R w x) ∧ ∀ x y, R w x → R w y → (q x ↔ q y) := by
    constructor
    · intro h
      constructor
      · apply Classical.byContradiction
        intro n
        obtain ⟨x,hx,_⟩ := h.mpr (fun x e => False.elim (n ⟨x,e⟩))
        exact n ⟨x,hx⟩
      · exact fun x y hx hy =>
          ⟨fun a => h.mp ⟨x,hx,a⟩ y hy,fun b => h.mp ⟨y,hy,b⟩ x hx⟩
    · rintro ⟨⟨x,hx⟩,agree⟩
      exact ⟨fun ⟨a,e,h⟩ b f => (agree a b e f).mp h,fun h => ⟨x,hx,h x hx⟩⟩
  refine ⟨?_,shape p⟩
  rw [shape,shape]
  constructor
  · exact fun ⟨h,k⟩ => ⟨h,fun x y a b => not_congr (k x y a b)⟩
  · rintro ⟨h,k⟩
    refine ⟨h,fun x y a b => ?_⟩
    exact ⟨fun u => Classical.byContradiction fun n => (k x y a b).mpr n u,
      fun u => Classical.byContradiction fun n => (k x y a b).mp n u⟩

/-- Uniformly over stable contents, possibility agrees with actuality at a point exactly when it has a successor and every successor can reach it. -/
theorem stable_forward_iff (w : W) :
    (∀ p, Stable R p → (Diamond R p w ↔ p w)) ↔
      (∃ x, R w x) ∧ ∀ x, R w x → Reach R x w := by
  constructor
  · intro h
    obtain ⟨x,hx,_⟩ := (h (fun _ => True) (fun _ _ _ _ => trivial)).mpr trivial
    exact ⟨⟨x,hx⟩,fun y hy => (Reach.iff_invariants R y w).mpr
      (fun p stable a => (h p stable).mp ⟨y,hy,a⟩)⟩
  · rintro ⟨⟨x,hx⟩,back⟩ p h
    exact ⟨fun ⟨y,hy,a⟩ => stable_along h (back y hy) a,fun a => ⟨x,hx,h w a x hx⟩⟩

/-- For negations of stable contents, just one successor with a return path is necessary and sufficient for uniform agreement with actuality. -/
theorem stable_reverse_iff (w : W) :
    (∀ p, Stable R p → (Diamond R (fun x => ¬ p x) w ↔ ¬ p w)) ↔
      ∃ x, R w x ∧ Reach R x w := by
  constructor
  · intro h
    let q := fun y => ∃ x, R w x ∧ Reach R x y
    have stable : Stable R q := fun _ ⟨x,e,r⟩ _ f => ⟨x,e,.step r f⟩
    apply Classical.byContradiction
    intro no
    obtain ⟨x,hx,n⟩ := (h q stable).mpr no
    exact n ⟨x,hx,.start⟩
  · rintro ⟨x,hx,back⟩ p h
    exact ⟨reverse_actual h,fun n => ⟨x,hx,fun a => n (stable_along h back a)⟩⟩

end PhilLib.Ontological
