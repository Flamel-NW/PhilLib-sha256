import PhilLib.Language.Implicature
import PhilLib.Epistemology.Tracking
import PhilLib.Science.Adequacy

/-!
# Belief across descriptions of the alternatives

The object of comparison is a verdict on each proposition at a point.
No model of conversational choice, tracking or scientific acceptance is
identified with either of the others.
-/

namespace PhilLib.Language.BeliefContent
open Implicature Comparison
variable {W Q A : Type}

/-- A belief profile under a map that forgets some differences between worlds. -/
def projected (f : W → A) (s : View W) : View A where
  possible v := ∃ w, s.possible w ∧ f w = v
  inhabited := by
    obtain ⟨w,h⟩ := s.inhabited
    exact ⟨f w,w,h,rfl⟩

/-- Only propositions expressible after projection are being compared. -/
theorem projected_iff (f : W → A) (s : View W) (p : Intension A) :
    Believes (projected f s) p ↔ Believes s (p ∘ f) := by
  constructor
  · exact fun h w e => h _ ⟨w,e,rfl⟩
  · rintro h _ ⟨w,e,rfl⟩
    exact h w e

/-- Complete agreement on a full predicate language recovers the set of
alternatives, even when the other set was initially allowed to be empty. -/
theorem profile_iff (s : View W) (u : Intension W) :
    Equivalent (Believes s) (Entails u) ↔ s.possible = u := by
  constructor
  · intro h
    funext w
    exact propext ⟨(h u).mpr (fun _ e => e) w,(h s.possible).mp (fun _ e => e) w⟩
  · rintro rfl
    exact fun _ => Iff.rfl

/-- The science reading over assignments can be realized by a speaker
precisely when some assignment is live. Actuality need not be among them. -/
theorem speaker_iff (u : Intension (Q → A)) :
    (∃ s, Equivalent (Believes s) (Science.Adequacy.Believes u)) ↔ ∃ w, u w := by
  constructor
  · rintro ⟨s,h⟩
    rw [← (profile_iff s u).mp h]
    exact s.inhabited
  · exact fun h => ⟨⟨u,h⟩,fun _ => Iff.rfl⟩

/-- The observation semantics can reproduce the speaker on the projected
language exactly when every live world gives the same observed description. -/
theorem tracking_iff (f : W → A) (s : View W) (m : Tracking.Model A) (w : A) :
    Equivalent (fun p => Believes s (p ∘ f)) (Tracking.Believes m w) ↔
      ∀ x, s.possible x → f x = m.seen w := by
  constructor
  · exact fun h => (h (fun z => z = m.seen w)).mpr rfl
  · intro h p
    obtain ⟨x,hx⟩ := s.inhabited
    exact ⟨fun k => (congrArg p (h x hx)).mp (k x hx),
      fun k y hy => (congrArg p (h y hy)).mpr k⟩

/-- With unrestricted propositions the step from absence of belief to
belief in the negation for every alternative requires a singleton live set. -/
theorem decisive_iff (s : View W) :
    (∀ p, Weak p s → Strong p s) ↔ ∃ w, s.possible = (fun u => u = w) := by
  obtain ⟨w,e⟩ := s.inhabited
  constructor
  · intro h
    let p : Intension W := fun u => u = w
    have b : Believes s p := Classical.byContradiction fun n => h p n w e rfl
    exact ⟨w,funext fun u => propext ⟨b u,fun k => k.symm ▸ e⟩⟩
  · rintro ⟨v,k⟩ p h u hu hp
    apply h
    intro z hz
    rw [k] at hu hz
    exact (hu.trans hz.symm) ▸ hp

end PhilLib.Language.BeliefContent
