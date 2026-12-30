import PhilLib.Language.PartialDesignation
import PhilLib.Metaphysics.Counterpart

/-!
# Representing counterpart necessity by a singular term

Fix a subject and ask for one bearer map that preserves all predications.
Counterpart necessity tests every candidate at every world, so the term
side uses universal access too. A partial map may omit worlds. Stability
and a requirement to designate everywhere are separate additional demands.
The representation concerns extensions at circumstances. It leaves open
which terms express those maps and what they contribute to thought.
-/

namespace PhilLib.Language.Designation

open Comparison Worlds Counterpart PartialDesignation

variable {W D : Type} (a : Atlas W D) (x : D) (w : W)

/-- Every predicate has the same necessity verdict under guarded
predication of one partial term as under the candidate relation. -/
def GuardedCode (C : Relation D) :=
  ∃ b, Equivalent (Guarded (fun _ _ => True) b w) (Must a C x)

/-- The term must also supply a bearer for every required predication. -/
def RequiredCode (C : Relation D) :=
  ∃ b, Equivalent (Required (fun _ _ => True) b w) (Must a C x)

/-- Where defined, the term must retain its bearer. -/
def StableCode (C : Relation D) :=
  ∃ b, Stable (fun _ _ => True) b ∧
    Equivalent (Guarded (fun _ _ => True) b w) (Must a C x)

/-- The full test language can ask about the bearer graph and the
candidate graph themselves, so agreement identifies the two graphs. -/
theorem graph_iff (C : Relation D) (b : W → Option D) :
    Equivalent (Guarded (fun _ _ => True) b w) (Must a C x) ↔
      ∀ v y, b v = some y ↔ a.member v y ∧ C x y := by
  constructor
  · intro h v y
    exact ⟨(h (fun u z => a.member u z ∧ C x z)).mpr
      (fun _ _ p q => ⟨p,q⟩) v trivial y, fun p =>
        (h (fun u z => b u = some z)).mp (fun _ _ _ e => e) v y p.1 p.2⟩
  · intro h p
    exact ⟨fun k v y m c => k v trivial y ((h v y).mpr ⟨m,c⟩),
      fun k v _ y e => k v y ((h v y).mp e).1 ((h v y).mp e).2⟩

/-- A singular term can follow all candidates exactly when each world
supplies at most one. The partial term has a gap at every empty fiber. -/
theorem guarded_iff :
    Equivalent (GuardedCode a x w) (fun C => ∀ v, UniqueAt a x v C) := by
  classical
  intro C
  constructor
  · rintro ⟨b,h⟩ v y z p q c d
    have e := (graph_iff a x w C b).mp h v
    exact Option.some.inj (((e y).mpr ⟨p,c⟩).symm.trans ((e z).mpr ⟨q,d⟩))
  · intro h
    let F (v : W) (y : D) := a.member v y ∧ C x y
    let b (v : W) := if e : ∃ y, F v y then some (Classical.choose e) else none
    refine ⟨b,(graph_iff a x w C b).mpr ?_⟩
    intro v y
    change b v = some y ↔ F v y
    unfold b
    split
    · rename_i e
      have k := Classical.choose_spec e
      exact ⟨fun p => Option.some.inj p ▸ k, fun q =>
        congrArg some (h v _ y k.1 q.1 k.2 q.2)⟩
    · rename_i e
      exact ⟨fun p => (by cases p),fun q => (e ⟨y,q⟩).elim⟩

/-- Requiring designation adds existence at every world. The constantly
true predicate detects a gap even if no descriptive condition does. -/
theorem required_iff :
    Equivalent (RequiredCode a x w)
      (fun C => ∀ v, Unique (fun y => a.member v y ∧ C x y)) := by
  intro C
  constructor
  · rintro ⟨b,h⟩ v
    obtain ⟨y,byv,my,cy⟩ := (h (fun u z => a.member u z ∧ C x z)).mpr
      (fun _ _ p q => ⟨p,q⟩) v trivial
    have total (u : W) := (h (fun _ _ => True)).mpr (fun _ _ _ _ => trivial) u trivial
    have matchAll : Must a C x (fun u z => b u = some z) := by
      refine (h (fun u z => b u = some z)).mp ?_
      intro u _
      obtain ⟨z,e,_⟩ := total u
      exact ⟨z,e,e⟩
    exact ⟨y,⟨my,cy⟩,fun z p => Option.some.inj ((matchAll v z p.1 p.2).symm.trans byv)⟩
  · intro h
    let b (v : W) := Classical.choose (h v)
    have hb (v : W) := Classical.choose_spec (h v)
    refine ⟨some ∘ b,fun p => ⟨?_,?_⟩⟩
    · intro k v y m c
      obtain ⟨z,e,g⟩ := k v trivial
      exact ((Option.some.inj e).symm.trans ((hb v).2 y ⟨m,c⟩).symm) ▸ g
    · exact fun k v _ => ⟨b v,rfl,k v _ (hb v).1.1 (hb v).1.2⟩

/-- If the subject represents itself, stable guarded designation recovers
the identity criterion. No assumption on anyone else's counterparts is needed. -/
theorem stable_iff {C : Relation D} (self : C x x) :
    StableCode a x w C ↔ ∀ y, C x y → y = x := by
  constructor
  · rintro ⟨b,s,h⟩ y c
    obtain ⟨v,p⟩ := a.covered y
    obtain ⟨u,q⟩ := a.covered x
    have e := (graph_iff a x w C b).mp h
    exact s v u trivial y x ((e v y).mpr ⟨p,c⟩) ((e u x).mpr ⟨q,self⟩)
  · intro h
    have unique : ∀ v, UniqueAt a x v C :=
      fun _ _ _ _ _ p q => (h _ p).trans (h _ q).symm
    obtain ⟨b,k⟩ := (guarded_iff a x w C).mpr unique
    have e := (graph_iff a x w C b).mp k
    exact ⟨b,fun u v _ y z p q =>
      (h y ((e u y).mp p).2).trans (h z ((e v z).mp q).2).symm,k⟩

/-- With self-representation, admitting both readings requires exactly
ubiquitous membership of the subject and absence of distinct counterparts. -/
theorem joint_iff {C : Relation D} (self : C x x) :
    StableCode a x w C ∧ RequiredCode a x w C ↔
      (∀ v, a.member v x) ∧ ∀ y, C x y → y = x := by
  rw [stable_iff a x w self, required_iff a x w C]
  constructor
  · rintro ⟨h,k⟩
    refine ⟨fun v => ?_,h⟩
    obtain ⟨y,⟨m,c⟩,_⟩ := k v
    exact h y c ▸ m
  · exact fun h => ⟨h.2,fun v => ⟨x,⟨h.1 v,self⟩,fun y p => h.2 y p.2⟩⟩

/-- On two disjoint singleton worlds, identity permits stable gaps.
Universal counterparthood permits total designation. No lawful relation
permits both representations of the chosen subject's necessities. -/
theorem stable_conflict :
    Conflict (restrict (Lawful (singles Eq)) (StableCode (singles Eq) false false))
      (restrict (Lawful (singles Eq)) (RequiredCode (singles Eq) false false)) := by
  have law {C : Relation Bool} (h : ∀ z, C z z) : Lawful (singles Eq) C :=
    ⟨fun _ _ _ p q => Eq.trans p (Eq.symm q),h,fun _ _ _ p q _ => Eq.trans (Eq.symm p) q⟩
  refine ⟨⟨⟨Eq,law (fun _ => rfl)⟩,(stable_iff _ _ _ (Eq.refl false)).mpr
    (fun _ h => h.symm)⟩,⟨⟨fun _ _ => True,law (fun _ => trivial)⟩,?_⟩,?_⟩
  · exact (required_iff _ _ _ _).mpr fun v => ⟨v,⟨rfl,trivial⟩,fun _ p => Eq.symm p.1⟩
  · rintro ⟨m,h,k⟩
    exact Bool.false_ne_true (((joint_iff _ _ _ (m.property.self false)).mp ⟨h,k⟩).1 true).symm

/-- On the same lawful relations, requiring designation strictly
strengthens guarded representation. The identity witness loses its bearer. -/
theorem required_strict :
    Strict (restrict (Lawful (singles Eq)) (RequiredCode (singles Eq) false false))
      (restrict (Lawful (singles Eq)) (GuardedCode (singles Eq) false false)) := by
  obtain ⟨m,⟨b,_,k⟩,n⟩ := stable_conflict.incomparable.leftOnly
  refine ⟨?_,⟨m,⟨b,k⟩,n⟩,stable_conflict.right⟩
  intro c h
  refine (guarded_iff _ _ _ _).mpr fun v y z p q cy cz => ?_
  obtain ⟨_,_,u⟩ := (required_iff _ _ _ c.val).mp h v
  exact (u y ⟨p,cy⟩).trans (u z ⟨q,cz⟩).symm

end PhilLib.Language.Designation
