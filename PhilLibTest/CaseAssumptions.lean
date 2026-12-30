import PhilLib.Epistemology.FalseLemmas
import PhilLib.Language.Externalism
import PhilLib.Language.GodelSchmidt
import PhilLib.Ethics.Alternatives
import PhilLib.Mind.ChineseRoom
import PhilLib.Decision.SleepingBeauty

/-! Further checks on the model choices in the classic comparisons. -/
namespace PhilLibTest.CaseAssumptions
open PhilLib Comparison

section
open FalseLemmas FalseLemmas.Barn

-- A successful response at the barn is needed even if no facade is relevant.
-- probe: cc_response
example : ∃ s : Sight Unit Unit, Relevant (view s.localRisk) ∧ ¬ Discriminates s :=
  ⟨⟨fun _ => (),id,fun _ => False,False⟩,(relevant_iff _).mpr id,fun h => h.1⟩
end

section
open FalseLemmas FalseLemmas.Cities

-- Even taking all four city steps need not imply closure under every consequence.
-- probe: cc_unlisted
example :
    let allCities := fun q => ∃ c, q = claim c
    let J := fromBasis World.owns allCities
    SupportsSteps World.owns allCities J ∧ J (claim .elsewhere) ∧
      ¬ SupportsSteps World.owns (fun _ => True) J := by
  intro allCities J
  refine ⟨(least_basis ..).mpr (fun _ => id),.inr ⟨fun _ => Or.inl,_,rfl⟩,fun h => ?_⟩
  have unclaimed (w : World) : (fun _ : World => True) w := trivial
  rcases h.2 (fun _ => True) (fun _ _ => trivial) trivial with eq | ⟨_,c,eq⟩
  · rw [eq] at unclaimed
    exact unclaimed actual
  · rw [eq] at unclaimed
    have b : City.boston = c := (unclaimed ⟨False,False,.boston⟩).resolve_left id
    have e : City.elsewhere = c := (unclaimed ⟨False,False,.elsewhere⟩).resolve_left id
    exact (by decide : City.boston ≠ .elsewhere) (b.trans e.symm)
end

section
open Language.Externalism Water

-- Two distinct samples with the same constitution share the Earth extension.
-- probe: cc_sample
example (m : Use → Bool) :
    let p := usage chemistry m
    Sample.lake ≠ .rain ∧ p.extension .earth .rain ∧ ¬ p.extension .twin .rain ∧
      ¬ Twins (usage (fun _ => true) m) :=
  ⟨by decide,rfl,by change true ≠ false; decide,fun h => (twin_iff _ _).mp h rfl⟩
end

section
open Language Language.Transmission Language.GodelSchmidt

-- Deleting only the learner's borrowing admits the discovery assignment and another referent.
-- probe: cc_last_link
example : Compatible (Local (relay false)) (ByDescription fiction.discovered) ∧
    Separates (Local (relay false)) (ByDescription fiction.discovered) := by
  refine ⟨⟨reading .schmidt,common_history _,common_history _,.schmidt,rfl,fun _ h => h,rfl⟩,
    reading .godel,common_history _,?_⟩
  exact fun h => discovery_conflict.incompatible ⟨_,(relay_iff _).mpr rfl,h⟩
end

section
open Agency

-- Transfer in one direction and a single local PAP instance already cause the clash.
-- probe: cc_local_pap
example (r : Attribution) (baseline : r openChoice) (move : r openChoice → r standby) :
    ¬ (r standby → Alternative standby) :=
  fun h => frankfurt.2 (h (move baseline))
end

section
open ChineseRoom Machine

-- Ignoring one of the stories admits a program giving the same answer to both.
-- probe: cc_story
example : ∃ p : Program,
    (∀ l, trace (device p) (l, .empty) (batches .burned) = [none,none,some (answer .burned)]) ∧
    ¬ Passes p := by
  let p := {rules with emit := fun r i => match r, i with
    | .filed _, .question => some .cross
    | _, _ => none}
  refine ⟨p,fun _ => rfl,fun h => ?_⟩
  have e : [none,none,some Mark.cross] = [none,none,some Mark.hook] := h .ledger .tipped
  cases e

-- A single internalized execution suffices once operator ignorance and transfer apply there.
-- probe: cc_memory
example (a : Attribution) (n : ¬ a rules .memory .operator) (t : Transfer a) :
    ¬ a rules .memory .system :=
  fun h => n (t h)
end

section
open SleepingBeauty

-- Preserving half at both stages precludes even weak priority for Tuesday over Tails-Monday.
-- probe: cc_priority
example (w : Weights) (m : FairOnMonday w) (p : PreservesPrior w) : w.t2 < w.t1 := by
  obtain ⟨e,z⟩ := (both_halves_iff w).mp ⟨m,p⟩
  have := w.support
  omega
end
end PhilLibTest.CaseAssumptions
