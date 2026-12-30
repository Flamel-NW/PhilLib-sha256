import PhilLib.Foundations.Regions
import PhilLib.Foundations.Translation
import PhilLib.Foundations.WitnessTransfer

/-!
# Comparing readings on different model types

Each point is a proposed joint interpretation. Coverage and agreement are
separate obligations. See docs/Alignment.md.
-/

namespace PhilLib.Semantics
open Comparison
universe u v w x y

/-- Two perspectives on a common class of cases, with no imposed laws. -/
structure Alignment (C : Type u) (A : Type v) (B : Type w) where
  left : C → A
  right : C → B

namespace Alignment
variable {C : Type u} {A : Type v} {B : Type w} {D : Type x} {E : Type y}
variable (a : Alignment C A B) (P : A → Prop) (Q : B → Prop)

/-- Some matching case satisfies the left reading. False off the represented range. -/
def someMatch (b : B) := ∃ c, a.right c = b ∧ P (a.left c)

/-- Every matching case satisfies the left reading. True off the represented range. -/
def everyMatch (b : B) := ∀ c, a.right c = b → P (a.left c)

/-- Existential projection gives the strongest forced right verdict. -/
theorem forward_iff :
    Implies (P ∘ a.left) (Q ∘ a.right) ↔ Implies (a.someMatch P) Q := by
  constructor
  · rintro h _ ⟨c,rfl,hp⟩
    exact h c hp
  · exact fun h c hp => h _ ⟨c,rfl,hp⟩

/-- Unrepresented right models remain unconstrained. -/
theorem agreement_iff :
    Equivalent (P ∘ a.left) (Q ∘ a.right) ↔
      Implies (a.someMatch P) Q ∧ Implies Q (a.everyMatch P) := by
  rw [equivalent_iff, forward_iff]
  constructor
  · rintro ⟨h,k⟩
    exact ⟨h,fun _ q c e => k c ((congrArg Q e).mpr q)⟩
  · exact fun h => ⟨h.1,fun c q => h.2 _ q c rfl⟩

/-- Exact representation is possible iff the right description preserves all
distinctions relevant to the left verdict. -/
theorem representable_iff :
    (∃ R : B → Prop, Equivalent (P ∘ a.left) (R ∘ a.right)) ↔
      Determines a.right (P ∘ a.left) :=
  (Determines.predicate_iff a.right (P ∘ a.left)).symm

/-- Once a reading is expressible, its total extension is unique precisely
when every right model occurs. -/
theorem unique_iff (h : Determines a.right (P ∘ a.left)) :
    (∀ Q R : B → Prop, Equivalent (P ∘ a.left) (Q ∘ a.right) →
      Equivalent (P ∘ a.left) (R ∘ a.right) → Q = R) ↔
    ∀ b, ∃ c, a.right c = b := by
  constructor
  · intro unique b
    apply Classical.byContradiction
    intro miss
    obtain ⟨R,e⟩ := (a.representable_iff P).mpr h
    have ne (c : C) : a.right c ≠ b := fun eq => miss ⟨c,eq⟩
    have add : Equivalent (P ∘ a.left) ((fun x => R x ∨ x = b) ∘ a.right) :=
      fun c => ⟨fun p => .inl ((e c).mp p),fun q => (e c).mpr (q.resolve_right (ne c))⟩
    have drop : Equivalent (P ∘ a.left) ((fun x => R x ∧ x ≠ b) ∘ a.right) :=
      fun c => ⟨fun p => ⟨(e c).mp p,ne c⟩,fun q => (e c).mpr q.1⟩
    exact ((congrFun (unique _ _ add drop) b).mp (.inr rfl)).2 rfl
  · intro onto Q R q r
    funext b
    obtain ⟨c,rfl⟩ := onto b
    exact propext ((q c).symm.trans (r c))

/-- Disjointness alone leaves a degenerate reading possible. Each side of a
conflict needs its own representative inside the chosen alignment. -/
theorem conflict_iff :
    Conflict (P ∘ a.left) (Q ∘ a.right) ↔
      Hits a.left P ∧ Hits a.right Q ∧ ¬ Compatible (a.someMatch P) Q := by
  constructor
  · rintro h
    refine ⟨h.left,h.right,?_⟩
    rintro ⟨_,⟨c,rfl,p⟩,q⟩
    exact h.incompatible ⟨c,p,q⟩
  · rintro ⟨l,r,n⟩
    exact ⟨l,r,fun ⟨c,p,q⟩ => n ⟨_,⟨c,rfl,p⟩,q⟩⟩

/-- Alignments compose only along cases with the same middle description. -/
def join (b : Alignment D B E) :
    Alignment {cd : C × D // a.right cd.1 = b.left cd.2} A E :=
  ⟨fun cd => a.left cd.val.1,fun cd => b.right cd.val.2⟩

/-- Validity composes. A witness can disappear at the join. -/
theorem join_forward (b : Alignment D B E) (R : E → Prop)
    (h : Implies (P ∘ a.left) (Q ∘ a.right)) (k : Implies (Q ∘ b.left) (R ∘ b.right)) :
    ∀ cd, P ((a.join b).left cd) → R ((a.join b).right cd) :=
  fun cd p => k cd.val.2 ((congrArg Q cd.property).mp (h cd.val.1 p))

/-- Use the reduct of a satisfaction-preserving translation to match models. -/
def ofTranslation {S : Type x} {T : Type y} {s : Satisfaction S A} {t : Satisfaction T B}
    (f : Translation s t) : Alignment B A B := ⟨f.reduct,id⟩

/-- Direct images give agreement on the reducts. Expansion of arbitrary
source models is a separate obligation. -/
theorem translated_iff {S : Type x} {T : Type y} {s : Satisfaction S A} {t : Satisfaction T B}
    (f : Translation s t) (Γ : Theory S) (b : B) :
    Models s Γ ((ofTranslation f).left b) ↔
      Models t (f.image Γ) ((ofTranslation f).right b) :=
  (f.models_image (Γ := Γ) b).symm

/-- Each side covers the occupied regions of its own pair of readings.
Pointwise agreement along the alignment then transports any binary claim.
Neither projection is required to be a function of the other. -/
theorem compare {R : A → Prop} {S : B → Prop}
    (first : Equivalent (P ∘ a.left) (Q ∘ a.right))
    (second : Equivalent (R ∘ a.left) (S ∘ a.right))
    (left : CoversRegions a.left P R) (right : CoversRegions a.right Q S)
    (k : BinaryClaim) :
    denotesClaim P R k ↔ denotesClaim Q S k := by
  rw [left.compare k, right.compare k, first.eq, second.eq]

/-- A truth-preserving translation reflects comparisons of two theories
when its reduct hits each of their occupied regions. This concerns the
direct images only. Extra target axioms may exclude required witnesses. -/
theorem translated_claim {S : Type x} {T : Type y} {s : Satisfaction S A} {t : Satisfaction T B}
    (f : Translation s t) (Γ Δ : Theory S)
    (cover : CoversRegions f.reduct (Models s Γ) (Models s Δ)) (k : BinaryClaim) :
    denotesClaim (Models s Γ) (Models s Δ) k ↔
      denotesClaim (Models t (f.image Γ)) (Models t (f.image Δ)) k :=
  (ofTranslation f).compare (Models s Γ) (Models t (f.image Γ))
    (R := Models s Δ) (S := Models t (f.image Δ))
    (translated_iff f Γ) (translated_iff f Δ) cover
    (CoversRegions.of_surjective (fun b => ⟨b,rfl⟩) _ _) k

end Alignment
end PhilLib.Semantics
