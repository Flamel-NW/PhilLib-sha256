import PhilLib.Mind.Mary
import PhilLib.Decision.SleepingBeauty
import PhilLib.Metaphysics.Theseus

/-! Check which parts of the background of a classic comparison matter. -/
namespace PhilLibTest.CaseLimits
open PhilLib Comparison

section
open Mary

-- The contradiction needs neither a sensory change nor skill acquisition.
-- probe: cc_inventory
example {F : Type} (e : Episode F) (c : Complete e) (p : Physicalism e) : ¬ PriorGain e := by
  rintro ⟨f,old,_,missed⟩
  exact missed (c f old (p f))

-- Restriction to a fixed inventory of prior facts collapses the strict comparison.
-- probe: cc_prior
example {F : Type} (e : Episode F) (prior : ∀ f, e.after.knows f → e.prior f) :
    PriorGain e ↔ FactGain e :=
  ⟨fun ⟨f,_,h⟩ => ⟨f,h⟩,fun ⟨f,h,k⟩ => ⟨f,prior f h,h,k⟩⟩
end

section
open SleepingBeauty

-- On any restricted class a common half requires and suffices to admit equal Monday weights and zero Tuesday mass.
-- probe: cc_monday
example (B : Weights → Prop) :
    Compatible (restrict B FairOnMonday) (restrict B PreservesPrior) ↔
      ∃ w, B w ∧ w.h1 = w.t1 ∧ w.t2 = 0 :=
  ⟨fun ⟨w,h⟩ => ⟨w.val,w.property,(both_halves_iff w.val).mp h⟩,
    fun ⟨w,b,h⟩ => ⟨⟨w,b⟩,(both_halves_iff w).mpr h⟩⟩
end

section
open Theseus PersonalIdentity

-- With zero slots the two final stages are simultaneous with the start, so no timber obligation connects them.
-- probe: cc_no_planks
example : ∃ label : Stage 0 true → Nat,
    Single date label ∧ Preserves Repair label ∧ Preserves SameTimber label := by
  refine ⟨serviceLabel,service_model.1,service_model.2,?_⟩
  have zero (s : Stage 0 true) : date s = 0 := by
    cases s with
    | service t => exact Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ t.isLt)
    | reconstructed _ => rfl
  intro x y h
  have lt := h.1
  rw [zero,zero] at lt
  exact False.elim (Nat.lt_irrefl _ lt)
end
end PhilLibTest.CaseLimits
