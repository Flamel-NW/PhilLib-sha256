import PhilLib.Logic.Background
import PhilLib.Logic.Quantified
import PhilLib.Metaphysics.Mereology

/-!
# Instantaneous temporal parts

Sider's atemporal variant of the slice definition separates being confined
to a time from overlapping all parts present at that time. Here we ask about
one designated object in one history. We assume neither unrestricted fusion
nor strong supplementation for the order on parts.
-/

namespace PhilLib.Persistence

open Comparison Quantified Mereology

variable {T D : Type}

/-- A designated object, an atemporal relation of parthood and time-indexed existence. -/
structure Model (T D : Type) where
  subject : D
  part : Relation D
  present : Domain T D

/-- The subject exists at two different times. Every part has a nonempty lifespan
contained in its whole's lifespan. -/
structure Background (m : Model T D) : Prop where
  order : Parthood m.part
  realized : ∀ x, ∃ t, m.present t x
  inclusion : ∀ x y, m.part x y → ∀ t, m.present t x → m.present t y
  persists : ∃ t u, t ≠ u ∧ m.present t m.subject ∧ m.present u m.subject

/-- The individual exists at precisely the specified instant. -/
def Confined (m : Model T D) (t : T) (x : D) :=
  m.present t x ∧ ∀ u, m.present u x → u = t

/-- A part confined to one time which overlaps every part of the subject then present. -/
def Slice (m : Model T D) (t : T) (x : D) :=
  m.part x m.subject ∧ Confined m t x ∧
  ∀ y, m.part y m.subject → m.present t y → Overlap m.part x y

/-- The subject has a slice at each time of its existence. -/
def Sliced (m : Model T D) :=
  ∀ t, m.present t m.subject → ∃ x, Slice m t x

/-- No instantaneous slice belongs to this subject. -/
def Unsliced (m : Model T D) := ∀ t x, ¬ Slice m t x

/-- A strong whole-presence requirement on a fixed inventory of atemporal parts. -/
def AllPartsPresent (m : Model T D) :=
  ∀ t, m.present t m.subject → ∀ x, m.part x m.subject → m.present t x

/-- Each occupied instant has some part confined to it, possibly only a spatial fragment. -/
def LocalParts (m : Model T D) :=
  ∀ t, m.present t m.subject → ∃ x, m.part x m.subject ∧ Confined m t x

/-- An object overlaps the subject exactly when it overlaps one of its instantaneous slices. -/
def SliceFusion (m : Model T D) :=
  ∀ z, Overlap m.part z m.subject ↔ ∃ t x, Slice m t x ∧ Overlap m.part z x

/-- A persisting object with all its atemporal parts always present cannot have a slice. -/
theorem all_parts_unsliced :
    Implies (restrict (Background (T := T) (D := D)) AllPartsPresent)
      (restrict Background Unsliced) := by
  intro m h t x hs
  obtain ⟨u, v, ne, hu, hv⟩ := m.property.persists
  exact ne ((hs.2.1.2 u (h u hu x hs.1)).trans (hs.2.1.2 v (h v hv x hs.1)).symm)

/-- Complete slicing supplies instantaneous parts and recovers the subject by overlap fusion. -/
theorem sliced_fusion :
    Implies (restrict (Background (T := T) (D := D)) Sliced)
      (restrict Background SliceFusion) := by
  intro m h z
  constructor
  · rintro ⟨y, hy, hp⟩
    obtain ⟨t, ht⟩ := m.property.realized y
    obtain ⟨x, hx⟩ := h t (m.property.inclusion y _ hp t ht)
    obtain ⟨u, hu, k⟩ := hx.2.2 y hp ht
    exact ⟨t, x, hx, u, m.property.order.trans u y z k hy, hu⟩
  · rintro ⟨t, x, hx, u, hu, k⟩
    exact ⟨u, hu, m.property.order.trans u x _ k hx.1⟩

/-- Overlapping instantaneous parts must belong to the same instant. -/
theorem same_time {m : Model T D} (h : Background m) {x y : D} {t u : T}
    (hx : Confined m t x) (hy : Confined m u y) (k : Overlap m.part x y) : t = u := by
  obtain ⟨z, hzx, hzy⟩ := k
  obtain ⟨v, hv⟩ := h.realized z
  exact (hx.2 v (h.inclusion z x hzx v hv)).symm.trans (hy.2 v (h.inclusion z y hzy v hv))

/-- With some instantaneous part at every occupied time, fusion implies complete slicing. -/
theorem sliced_iff :
    Equivalent (restrict (fun m : Model T D => Background m ∧ LocalParts m) Sliced)
      (restrict (fun m => Background m ∧ LocalParts m) SliceFusion) := by
  intro m
  refine ⟨sliced_fusion ⟨m.val, m.property.1⟩, ?_⟩
  intro h t ht
  obtain ⟨x, hp, hx⟩ := m.property.2 t ht
  obtain ⟨u, y, hy, k⟩ := (h x).mp ⟨x, m.property.1.order.refl x, hp⟩
  obtain rfl := same_time m.property.1 hx hy.2.1 k
  exact ⟨y, hy⟩

/-- The subject lasts two instants. At selected times the corresponding instantaneous
individual is a part of it. Unselected individuals remain outside the subject. -/
def history (A : Bool → Prop) : Model Bool (Option Bool) where
  subject := none
  part x y := x = y ∨ (y = none ∧ ∃ t, x = some t ∧ A t)
  present t x := x = none ∨ x = some t

/-- Any choice of attachment gives a persistent subject with a partial order of parts. -/
theorem history_background (A : Bool → Prop) : Background (history A) := by
  refine ⟨⟨fun _ => .inl rfl, ?_, ?_⟩, ?_, ?_, false, true, by decide, .inl rfl, .inl rfl⟩
  · rintro x y z (rfl | ⟨rfl, hx⟩) (rfl | ⟨rfl, hy⟩)
    · exact .inl rfl
    · exact .inr ⟨rfl, hy⟩
    · exact .inr ⟨rfl, hx⟩
    · exact .inr ⟨rfl, hx⟩
  · rintro x y (rfl | ⟨rfl, _⟩) h
    · rfl
    · rcases h with h | ⟨h, _⟩
      · exact h.symm
      · exact h
  · rintro (_ | t)
    · exact ⟨false, .inl rfl⟩
    · exact ⟨t, .inr rfl⟩
  · rintro x y (rfl | ⟨rfl, _⟩) t ht
    · exact ht
    · exact .inl rfl

/-- The attached instantaneous individual is exactly the slice at its instant. -/
theorem history_slice (A : Bool → Prop) (t : Bool) (x : Option Bool) :
    Slice (history A) t x ↔ x = some t ∧ A t := by
  constructor
  · rintro ⟨hp, ⟨h | h, k⟩, _⟩
    · subst x
      exact False.elim (Bool.false_ne_true ((k false (.inl rfl)).trans (k true (.inl rfl)).symm))
    · subst x
      obtain ⟨_, u, hu, hA⟩ := hp.resolve_left (by simp [history])
      obtain rfl := Option.some.inj hu
      exact ⟨rfl, hA⟩
  · rintro ⟨rfl, ht⟩
    have hp : (history A).part (some t) none := .inr ⟨rfl, t, rfl, ht⟩
    refine ⟨hp, ⟨.inr rfl, ?_⟩, ?_⟩
    · intro u hu
      exact (Option.some.inj (hu.resolve_left (by simp))).symm
    · rintro y _ (rfl | rfl)
      · exact ⟨some t, .inl rfl, hp⟩
      · exact ⟨some t, .inl rfl, .inl rfl⟩

/-- No slices and complete slicing conflict nonvacuously for persisting subjects. -/
theorem persistence_conflict :
    Conflict (restrict (Background (T := Bool) (D := Option Bool)) Unsliced)
      (restrict Background Sliced) := by
  refine ⟨⟨⟨_, history_background (fun _ => False)⟩,
      fun t x h => ((history_slice _ t x).mp h).2⟩,
    ⟨⟨_, history_background (fun _ => True)⟩,
      fun t _ => ⟨some t, (history_slice _ _ _).mpr ⟨rfl, trivial⟩⟩⟩, ?_⟩
  rintro ⟨m, h, k⟩
  obtain ⟨t, ht⟩ := m.property.realized m.val.subject
  obtain ⟨x, hx⟩ := k t ht
  exact h t x hx

/-- A lone slice can cover all overlaps in a weak mereology while missing one instant. -/
theorem incomplete_fusion :
    SliceFusion (history (fun t => t = false)) ∧ ¬ Sliced (history (fun t => t = false)) := by
  let A : Bool → Prop := fun t => t = false
  have hs := (history_slice A false (some false)).mpr ⟨rfl, rfl⟩
  have tr := (history_background A).order.trans
  constructor
  · intro z
    constructor
    · rintro ⟨y, hy, hp⟩
      refine ⟨false, some false, hs, some false, tr _ y _ ?_ hy, .inl rfl⟩
      rcases hp with rfl | ⟨_, t, rfl, ht⟩
      · exact hs.1
      · exact .inl (congrArg some (Eq.symm ht))
    · rintro ⟨_, x, hx, y, hy, k⟩
      exact ⟨y, hy, tr y x _ k hx.1⟩
  · intro h
    obtain ⟨x, hx⟩ := h true (.inl rfl)
    cases ((history_slice _ true x).mp hx).2

/-- Fusion by overlap alone is strictly weaker than full slicing in this model class. -/
theorem slicing_strict :
    Strict (restrict (Background (T := Bool) (D := Option Bool)) Sliced)
      (restrict Background SliceFusion) :=
  ⟨sliced_fusion, ⟨⟨_, history_background (fun t => t = false)⟩, incomplete_fusion⟩,
    persistence_conflict.right⟩

end PhilLib.Persistence
