import PhilLib.Logic.Limit
import PhilLib.Logic.MixedStandards
import PhilLib.Language.PartialDesignation
import PhilLib.Language.MaterialInference
import PhilLib.Language.Uptake

/-! Regression tests for alternative readings of the logic and language results. -/

namespace PhilLibTest.MeaningReview

open PhilLib PhilLib.Comparison

section Thresholds

open Closeness

example : ¬ Equivalent (Sphere approach change) (Minima approach change) := by
  intro h
  obtain ⟨w,e⟩ := (limit_iff _ _).mpr h ⟨some 4,by simp [change]⟩
  exact no_minimum w e

example : Sphere approach change (fun w => 7 ≤ w.getD 0) :=
  (eventual _).mpr ⟨7,fun _ h => h⟩

example : ¬ Sphere approach change (fun w => w = some 7) := by
  intro h
  obtain ⟨m,k⟩ := (eventual _).mp h
  have e := Option.some.inj (k (m+8) (by omega))
  omega

example : Equivalent (Sphere approach (fun _ => False)) (Minima approach (fun _ => False)) :=
  (limit_iff _ _).mp (fun h => h.elim fun _ e => e.elim)

end Thresholds

section Standards

open MixedStandards ManyValued

example (p : Formula Bool) :
    Mixed strictTruth tolerant ⟨[p],p⟩ ∧ ¬ Mixed tolerant strictTruth ⟨[p],p⟩ :=
  ⟨(st_iff _).mpr (identity _ _),(ts_empty _).mp⟩

example : ¬ Implies (Mixed (A := Bool) strictTruth tolerant) (Mixed tolerant tolerant) := by
  obtain ⟨s,h,k⟩ := lp_strict_classical.converseFails
  exact fun f => k ((tolerant_iff _).mp (f s ((st_iff _).mpr h)))

example : Paraconsistent .lp ∧ SupportsMP arrow .lp ∧ ¬ Detaches .lp := by
  have k : Paraconsistent .lp := (paraconsistent_iff _).mpr (.inl rfl)
  exact ⟨k,detaches _,fun h => k ((detaches_iff _).mp h)⟩

example (p : Formula Bool) :
    ∀ v, (∀ i, Allows .fde (v i)) → (arrow (eval v p) (eval v p)).pos :=
  (deduction .fde p p).mp (identity _ _)

end Standards

section Bearers

open Language.PartialDesignation

-- The local term fails at false. Both guarded scopes ignore this point.
private def bearer (w : Bool) : Option Bool := if w then some true else none

example : Equivalent (Guarded (fun _ _ => True) bearer true)
    (Fixed (fun _ _ => True) bearer true true) := by
  refine (guarded_iff (fun _ _ => True) bearer).mp ?_ true true rfl
  intro w v _ x y a b
  cases w <;> cases v <;> simp_all [bearer]

example : ¬ Required (fun _ _ => True) bearer true (fun _ _ => True) := by
  intro h
  obtain ⟨_,e,_⟩ := h false trivial
  cases e

example : ¬ Available (fun _ _ => True) bearer := by
  intro h
  obtain ⟨_,e⟩ := h true false trivial true rfl
  cases e

end Bearers

section Joint

open Language.MaterialInference Letter

example : ∀ T, Closed paired T → T a → T b → T c :=
  fun _ h ha hb => h _ (.inr ⟨ha,hb,rfl⟩)

example : Closed (generated (unary paired)) (fun p => p ≠ c) := by
  rintro p ⟨x,h,k⟩
  exact (singles x p).mp k ▸ h

example : ¬ Closed paired (fun p => p ≠ c) :=
  fun h => h c (.inr ⟨by decide,by decide,rfl⟩) rfl

end Joint

section Recognition

open Language.Uptake

example : Conditions (heard True true .request) ∧ ¬ Recognized (heard True true .request) :=
  ⟨⟨trivial,⟨trivial,trivial⟩,trivial⟩,fun h => by cases (command_iff ..).mp h⟩

example : Recognized (heard False false .command) ∧ ¬ Conditions (heard False false .command) :=
  ⟨(command_iff ..).mpr rfl,fun h => h.2.1.2⟩

example (h : Hearing Unit) (k : Recognized h) : h.live h.intended :=
  ((certain_iff h).mp k).2

end Recognition

end PhilLibTest.MeaningReview
