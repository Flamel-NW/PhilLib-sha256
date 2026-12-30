import PhilLib.Language.Character

/-!
# Semantic internalism and Twin Earth

A profile compares uses of a term across speakers or communities. The equality
criteria for narrow state, lexical meaning and extension are input data. We
separate variation at fixed state from its environmental interpretation.
-/

namespace PhilLib.Language.Externalism

open Comparison Character
variable {X I M E H W D : Type}

/-- Observations of uses, with a common equality test at each of three levels. -/
structure Profile (X I M E : Type) where
  state : X → I
  meaning : X → M
  extension : X → E

/-- Narrow psychological duplicates cannot differ in lexical meaning. -/
def Internal (p : Profile X I M E) := Determines p.state p.meaning

/-- Sameness of meaning suffices for sameness of extension across the compared uses. -/
def Fixes (p : Profile X I M E) := Determines p.meaning p.extension

/-- Narrow duplicates differ in extension. -/
def Twins (p : Profile X I M E) :=
  ∃ x y, p.state x = p.state y ∧ p.extension x ≠ p.extension y

/-- Narrow duplicates differ in meaning. -/
def Variation (p : Profile X I M E) :=
  ∃ x y, p.state x = p.state y ∧ p.meaning x ≠ p.meaning y

/-- A proposed environment variable and narrow state jointly determine meaning. -/
def Joint (env : X → H) (p : Profile X I M E) :=
  Determines (fun x => (p.state x, env x)) p.meaning

/-- A meaning difference is witnessed across different environments at fixed state. -/
def Across (env : X → H) (p : Profile X I M E) :=
  ∃ x y, p.state x = p.state y ∧ env x ≠ env y ∧ p.meaning x ≠ p.meaning y

/-- The duplicate test is the classical negation of narrow-state determination. -/
theorem variation_iff :
    Equivalent (Variation (X := X) (I := I) (M := M) (E := E)) (fun p => ¬ Internal p) :=
  fun p => (Determines.not_iff p.state p.meaning).symm

/-- Under joint determination, a meaning difference at fixed state requires
a difference in the proposed environment variable. -/
theorem across_iff (env : X → H) :
    Equivalent (restrict (Joint env) (Across (I := I) (M := M) (E := E) env))
      (restrict (Joint env) Variation) := by
  intro p
  constructor
  · rintro ⟨x, y, h, _, ne⟩
    exact ⟨x, y, h, ne⟩
  · rintro ⟨x, y, h, ne⟩
    exact ⟨x, y, h, fun e => ne (p.property x y (Prod.ext h e)), ne⟩

/-- The extension argument needs a bridge from equal meanings to equal extensions. -/
theorem twins_variation :
    Implies (restrict Fixes (Twins (X := X) (I := I) (M := M) (E := E)))
      (restrict Fixes Variation) := by
  rintro p ⟨x, y, h, ne⟩
  exact ⟨x, y, h, fun e => ne (p.property x y e)⟩

/-- Two uses by narrow duplicates, with one Boolean code each for meaning and extension. -/
abbrev Pair := Profile Bool Unit Bool Bool

/-- Agreement of narrow state leaves open how meaning and extension vary. -/
def pair (meaning extension : Bool → Bool) : Pair := ⟨fun _ => (), meaning, extension⟩

/-- Distinct meanings can share an extension even under the extension principle. -/
theorem twins_strict :
    Strict (restrict Fixes (Twins (X := Bool) (I := Unit) (M := Bool) (E := Bool)))
      (restrict Fixes Variation) := by
  refine ⟨twins_variation, ⟨⟨pair id (fun _ => false), fun _ _ _ => rfl⟩,
    ⟨false, true, rfl, Bool.false_ne_true⟩, ?_⟩,
    ⟨⟨pair id id, Determines.refl id⟩, false, true, rfl, Bool.false_ne_true⟩⟩
  rintro ⟨_, _, _, ne⟩
  exact ne rfl

/-- If extension also determines meaning, the two duplicate tests coincide. -/
theorem tests_equivalent :
    Equivalent
      (restrict (fun p => Fixes p ∧ Determines p.extension p.meaning)
        (Twins (X := X) (I := I) (M := M) (E := E)))
      (restrict (fun p => Fixes p ∧ Determines p.extension p.meaning) Variation) := by
  intro p
  constructor
  · exact twins_variation ⟨p.val, p.property.1⟩
  · rintro ⟨x, y, h, ne⟩
    exact ⟨x, y, h, fun e => ne (p.property.2 x y e)⟩

/-- The two determination principles and the twin judgment are pairwise consistent.
Their conjunction would make extension a function of narrow state. -/
theorem twin_trilemma : Trilemma (Internal (X := Bool) (I := Unit) (M := Bool) (E := Bool))
    Fixes Twins := by
  refine ⟨⟨pair (fun _ => false) (fun _ => false), fun _ _ _ => rfl, fun _ _ _ => rfl⟩,
    ⟨pair (fun _ => false) id, fun _ _ _ => rfl, false, true, rfl, Bool.false_ne_true⟩,
    ⟨pair id id, Determines.refl id, false, true, rfl, Bool.false_ne_true⟩, ?_⟩
  rintro _ hi hf ⟨x, y, h, ne⟩
  exact ne ((Determines.trans hi hf) x y h)

/-- With the extension principle held fixed, internalism and the twin judgment conflict. -/
theorem twin_conflict :
    Conflict (restrict Fixes (Internal (X := Bool) (I := Unit) (M := Bool) (E := Bool)))
      (restrict Fixes Twins) := by
  obtain ⟨a, hi, hf⟩ := twin_trilemma.pq
  obtain ⟨b, hg, ht⟩ := twin_trilemma.qr
  exact ⟨⟨⟨a, hf⟩, hi⟩, ⟨⟨b, hg⟩, ht⟩, fun ⟨p, i, t⟩ =>
    twin_trilemma.impossible p.val i p.property t⟩

/-- A singular term supplies content in context and denotes at that context's circumstance. -/
def lexical (state : X → I) (actual : X → W) (t : Term X W D) :
    Profile X I (Contribution W D) D :=
  ⟨state, t, fun x => denote (t x) (actual x)⟩

/-- Fixed-context rigidity suffices for the extension principle across uses of a term. -/
theorem rigid_fixes (state : X → I) (actual : X → W) :
    Implies (RigidAtUse (C := X) (W := W) (D := D))
      (fun t => Fixes (lexical state actual t)) := by
  intro t rigid x y h
  change t x = t y at h
  change denote (t x) (actual x) = denote (t y) (actual y)
  rw [h]
  exact rigid y _ _

/-- Direct reference transfers a twin difference in designation to one in content. -/
theorem direct_variation (state : X → I) (actual : X → W) :
    Implies (restrict Direct (fun t : Term X W D => Twins (lexical state actual t)))
      (restrict Direct (fun t => Variation (lexical state actual t))) :=
  fun t => twins_variation ⟨lexical state actual t.val,
    rigid_fixes state actual t.val (direct_rigid _ t.property)⟩

/-- A description with fixed content and varying bearer blocks the transfer. -/
theorem descriptive_twins :
    Separates (fun t : Term Bool Bool Bool => Twins (lexical (fun _ => ()) id t))
      (fun t => Variation (lexical (fun _ => ()) id t)) := by
  refine ⟨fun _ => .description Description.varies, ⟨false, true, rfl, Bool.false_ne_true⟩, ?_⟩
  rintro ⟨_, _, _, ne⟩
  exact ne rfl

namespace Water

/-- Two uses of a kind term in 1750, before local chemical identification. -/
inductive Use where
  | earth | twin

/-- Three samples with familiar appearances, including two different
samples of ordinary water. -/
inductive Sample where
  | lake | rain | xyz
  deriving DecidableEq

/-- Classification by underlying constitution, fixed for this thought experiment. -/
def chemistry : Sample → Bool
  | .lake | .rain => true
  | .xyz => false

/-- The normal local samples that anchor the uses. These are successful
exemplars, not arbitrary objects at which a speaker happens to point. -/
def exemplar : Use → Sample
  | .earth => .lake
  | .twin => .xyz

/-- The local extension consists of all samples in the exemplar's class.
Changing the classification changes what counts as the same liquid. -/
def usage {K M : Type} (classify : Sample → K) (meaning : Use → M) :
    Profile Use Unit M (Sample → Prop) :=
  ⟨fun _ => (),meaning,fun u x => classify x = classify (exemplar u)⟩

/-- For the same classification rule, extensions differ exactly when
the local exemplars fall into different classes. -/
theorem extension_iff {K M : Type} (classify : Sample → K) (meaning : Use → M) (u v : Use) :
    (usage classify meaning).extension u = (usage classify meaning).extension v ↔
      classify (exemplar u) = classify (exemplar v) := by
  constructor
  · intro h
    exact Eq.mp (congrFun h (exemplar u)) rfl
  · intro e
    change (fun x => classify x = classify (exemplar u)) = _
    rw [e]
    rfl

/-- With matching narrow states and two uses, the extension contrast
depends on the proposed sameness test, independently of the meaning code. -/
theorem twin_iff {K M : Type} (meaning : Use → M) :
    Equivalent (fun f : Sample → K => Twins (usage f meaning))
      (fun f => f .lake ≠ f .xyz) := by
  intro f
  constructor
  · rintro ⟨u,v,_,ne⟩ eq
    apply ne
    apply (extension_iff ..).mpr
    cases u <;> cases v
    · rfl
    · exact eq
    · exact eq.symm
    · rfl
  · exact fun n => ⟨.earth,.twin,rfl,fun h => n ((extension_iff ..).mp h)⟩

/-- Chemistry plus the cross-use extension principle forces a meaning
difference. An internal meaning assignment alone does not supply that principle. -/
theorem chemical_variation {M : Type} (m : Use → M) (bridge : Fixes (usage chemistry m)) :
    Variation (usage chemistry m) :=
  twins_variation ⟨_,bridge⟩ ((twin_iff m chemistry).mpr (by decide))

end Water

end PhilLib.Language.Externalism
