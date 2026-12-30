import PhilLib.Metaphysics.Dependence

/-!
# What does a quantifier range over?

An index may be a world or a time. Bearers are represented by outer labels.
Occurrence at an index and admission to the quantifier there are separate.
The model concerns objects that occur somewhere. An outer label alone
carries no commitment to a merely possible object.
-/

namespace PhilLib.Inventory

open Comparison Quantified

variable {W D : Type}

/-- Occurrence and quantification on a common stock of labels. Every local
occupant counts and each counted object occurs somewhere. -/
structure Model (W D : Type) where
  occurs : Domain W D
  counts : Domain W D
  includes : ∀ w x, occurs w x → counts w x
  supported : ∀ w x, counts w x → Dependence.Possible x occurs

/-- Admit exactly the local occupants. -/
def localOnly (e : Domain W D) : Model W D :=
  ⟨e, e, fun _ _ h => h, fun w _ h => ⟨w, h⟩⟩

/-- Admit all labels that occur at some index. -/
def total (e : Domain W D) : Model W D :=
  ⟨e, fun _ x => Dependence.Possible x e, fun w _ h => ⟨w, h⟩, fun _ _ h => h⟩

/-- An actualist restriction on the quantifier at the chosen index. -/
def ActualistAt (a : W) (m : Model W D) := ∀ x, m.counts a x → m.occurs a x

/-- The quantifier at this index reaches at least one nonlocal individual. -/
def PossibilistAt (a : W) (m : Model W D) := ∃ x, m.counts a x ∧ ¬ m.occurs a x

/-- A comprehensive possibilist range includes every possible individual. -/
def BroadAt (a : W) (m : Model W D) :=
  ∀ x, Dependence.Possible x m.occurs → m.counts a x

/-- The local restriction holds at all indices. -/
def Local (m : Model W D) := ∀ w, ActualistAt w m

/-- Every index quantifies over all occurrences together. -/
def Global (m : Model W D) := ∀ w, BroadAt w m

/-- Some object occurs somewhere but is missing at a chosen index. -/
def Novel (a : W) (m : Model W D) :=
  ∃ x, Dependence.Possible x m.occurs ∧ ¬ m.occurs a x

/-- Some object is absent at one index but present at another. -/
def Variation (m : Model W D) := ∃ w, Novel w m

/-- Locality amounts to agreement of unrestricted and occurrence-restricted
universal quantification on every predicate. -/
theorem all_iff (a : W) :
    Equivalent (ActualistAt (D := D) a)
      (fun m => ∀ p, All m.counts p a ↔ All m.occurs p a) := by
  intro m
  constructor
  · exact fun h _ => ⟨fun q x e => q x (m.includes _ _ e), fun q x e => q x (h x e)⟩
  · exact fun h => (h m.occurs).mpr fun _ e => e

/-- A nonlocal witness is exactly the classical failure of the local restriction. -/
theorem witness_iff (a : W) :
    Equivalent (PossibilistAt (D := D) a) (fun m => ¬ ActualistAt a m) := by
  intro m
  classical
  simp [PossibilistAt, ActualistAt]

/-- Under comprehensive quantification a nonlocal occupant is available
exactly when one can occur outside the present index. -/
theorem broad_iff (a : W) :
    Equivalent (restrict (BroadAt (D := D) a) (PossibilistAt a))
      (restrict (BroadAt a) (Novel a)) := by
  intro m
  exact ⟨fun ⟨x, h, n⟩ => ⟨x, m.val.supported _ _ h, n⟩,
    fun ⟨x, h, n⟩ => ⟨x, m.property x h, n⟩⟩

/-- Within the two range bounds, comprehensive quantification is precisely
invariance of the range across indices. -/
theorem global_iff :
    Equivalent (Global (W := W) (D := D)) (fun m => ∀ w u, m.counts w = m.counts u) := by
  intro m
  constructor
  · intro h w u
    funext x
    exact propext ⟨fun e => h u x (m.supported _ _ e), fun e => h w x (m.supported _ _ e)⟩
  · rintro h w x ⟨u, e⟩
    exact (congrFun (h u w) x).mp (m.includes _ _ e)

/-- On universal accessibility, the Barcan schema for the chosen range
characterizes comprehensive quantification under the two range bounds. -/
theorem global_barcan :
    Equivalent (Global (W := W) (D := D)) (fun m => Barcan (fun _ _ => True) m.counts) := by
  intro m
  rw [global_iff]
  constructor
  · exact fun h => (barcan_iff _ _).mpr fun w u _ x => (congrFun (h u w) x).mp
  · intro h w u
    have d := (barcan_iff _ _).mp h
    funext x
    exact propext ⟨d u w trivial x, d w u trivial x⟩

/-- If all quantifiers are local, the comprehensive reading is possible
exactly when the occurrence profiles do not vary. -/
theorem agreement_iff :
    Equivalent (restrict (Local (W := W) (D := D)) Global)
      (restrict Local (fun m => ¬ Variation m)) := by
  intro m
  constructor
  · exact fun g ⟨w, x, hx, n⟩ => n (m.property w x (g w x hx))
  · intro h w x hx
    exact m.val.includes _ _ (Classical.byContradiction fun n => h ⟨w, x, hx, n⟩)

/-- When a nonactual individual can occur, the local and comprehensive
restrictions conflict on a common two-world background. -/
theorem range_conflict :
    Conflict (restrict (Novel (D := Bool) false) (ActualistAt false))
      (restrict (Novel false) (BroadAt false)) := by
  have n : Novel false (localOnly (@Eq Bool)) :=
    ⟨true, ⟨true, rfl⟩, Bool.false_ne_true⟩
  refine ⟨⟨⟨localOnly Eq, n⟩, fun _ h => h⟩,
    ⟨⟨total Eq, n⟩, fun _ h => h⟩, ?_⟩
  rintro ⟨⟨m, x, e, a⟩, l, b⟩
  exact a (l x (b x e))

/-- With two nonactual occupants, a single nonlocal witness is strictly
weaker than a comprehensive range, even when all worlds have occupants. -/
theorem broad_strict :
    Strict (restrict (Novel (D := Option Bool) false) (BroadAt false))
      (restrict (Novel false) (PossibilistAt false)) := by
  let e : Domain Bool (Option Bool) := fun w x => x = none ∨ w = true
  let m : Model Bool (Option Bool) :=
    ⟨e, fun w x => e w x ∨ x = some true, fun _ _ h => .inl h, fun _ _ _ => ⟨true, .inr rfl⟩⟩
  have n : Novel false m := ⟨some true, ⟨true, .inr rfl⟩, by simp [m, e]⟩
  refine ⟨fun s h => (broad_iff false ⟨s.val, h⟩).mpr s.property,
    ⟨⟨m, n⟩, ⟨some true, .inr rfl, by simp [m, e]⟩, ?_⟩,
    ⟨⟨total e, n⟩, fun _ h => h⟩⟩
  intro h
  have a := h (some false) ⟨true, .inr rfl⟩
  change (some false = none ∨ false = true) ∨ some false = some true at a
  simp at a

/-- Actualist and broad quantification at the designated world hold together exactly when nothing possible is absent there. -/
theorem joint_range_iff {W D : Type} (a : W) (m : Model W D) :
    ActualistAt a m ∧ BroadAt a m ↔ ¬ Novel a m := by
  constructor
  · exact fun h ⟨x,p,n⟩ => n (h.1 x (h.2 x p))
  · intro h
    have localize (x) (p : Dependence.Possible x m.occurs) : m.occurs a x :=
      Classical.byContradiction fun n => h ⟨x,p,n⟩
    exact ⟨fun x c => localize x (m.supported a x c),fun x p => m.includes _ _ (localize x p)⟩

end PhilLib.Inventory
