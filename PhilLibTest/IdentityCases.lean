import PhilLib.Metaphysics.Theseus
import PhilLib.Language.GodelSchmidt

/-! Independent clients for the ship and name cases. -/

namespace PhilLibTest.IdentityCases

open PhilLib

section Ship

open Theseus PersonalIdentity

-- One replacement changes the first slot and saves its plank.
-- case: theseus
example : inventory 1 (0 : Fin 3) = .fresh 0 ∧ inventory 1 (1 : Fin 3) = .old 1 ∧
    inventory 1 (2 : Fin 3) = .old 2 ∧ removed (0 : Fin 3) = .old 0 := by
  decide

-- Each repair changes exactly one slot.
-- case: theseus
example (i : Fin 5) : inventory i.val i ≠ inventory (i.val + 1) i ∧
    ∀ j : Fin 5, j ≠ i → inventory i.val j = inventory (i.val + 1) j := by
  obtain ⟨old, fresh, rest⟩ := one_at_a_time i
  refine ⟨?_, rest⟩
  rw [old, fresh]
  intro e
  cases e

-- Saving the old planks leaves the service history unchanged.
-- case: theseus
example (t : Fin 4) :
    hull (Stage.service (rebuild := false) t) = hull (Stage.service (rebuild := true) t) := rfl

-- Repair alone can preserve continuity without a later original-timber hull.
-- case: theseus
example : Continuous Repair (start 3 false) (finish 3 false) ∧
    ¬ ∃ y, SameTimber (start 3 false) y := by
  refine ⟨((repair_successor (by decide) _).mpr rfl).2, ?_⟩
  rintro ⟨y, h⟩
  obtain ⟨bad, _⟩ := (timber_successor (by decide) y).mp h
  cases bad

-- Two admissible labelings disagree on survival after repairs.
-- case: theseus
example : serviceLabel (start 3 false) = serviceLabel (finish 3 false) ∧
    timberLabel (start 3 false) ≠ timberLabel (finish 3 false) :=
  (repair_only (n := 3) (by decide)).2.2

-- Original timber and uninterrupted service pick out different successors.
-- case: theseus
example : SameTimber (start 3 true) (.reconstructed rfl) ∧
    ¬ Continuous Repair (start 3 true) (.reconstructed rfl) ∧
    ¬ SameTimber (start 3 true) (finish 3 true) := by
  refine ⟨(timber_successor (by decide) _).mpr ⟨rfl, rfl⟩, ?_, ?_⟩
  · intro path
    have e := (repair_successor (n := 3) (by decide) (.reconstructed rfl)).mp ⟨rfl, path⟩
    cases e
  · intro timber
    obtain ⟨_, bad⟩ := (timber_successor (by decide) _).mp timber
    cases bad

-- Single occupancy and repair preservation exclude timber preservation.
-- case: theseus
example (p : Stage 3 true → Nat) (h : Single date p) (r : Preserves Repair p) :
    ¬ Preserves SameTimber p := (reassembly_trilemma (by decide : 0 < 3)).impossible p h r

-- The timber labeling collides on empty simultaneous hulls.
-- case: theseus
example : ¬ Single (date (n := 0) (b := true)) timberLabel := by
  intro single
  have e := single (finish 0 true) (.reconstructed rfl) rfl rfl
  cases e

end Ship

section Name

open Language Language.Transmission Language.GodelSchmidt

-- Successful borrowing fixes both later users.
-- case: godel-schmidt
example (r : Use → Person) (h : Local (relay true) r) :
    r .teacher = .godel ∧ r .learner = .godel := by
  rw [(relay_iff r).mp h]
  exact ⟨rfl, rfl⟩

-- Dropping the final borrowing permits reference to Schmidt.
-- case: godel-schmidt
example : Local (relay false) (reading .schmidt) ∧ ¬ Local (relay true) (reading .schmidt) := by
  refine ⟨common_history _, fun h => ?_⟩
  have e : Person.schmidt = .godel := propagation _ _ h _ _ learner_origin
  cases e

-- Relay and discovery readings disagree about the learner’s referent.
-- case: godel-schmidt
example : ∃ r s, Local (relay true) r ∧ ByDescription fiction.discovered s ∧
    ¬ fiction.discovered (r .learner) ∧ fiction.discovered (s .learner) := by
  obtain ⟨r, hr⟩ := discovery_conflict.left
  obtain ⟨s, hs⟩ := discovery_conflict.right
  exact ⟨r, s, hr, hs, (opposite_verdicts hr hs).2.2⟩

-- Public credit agrees with the relay despite misattribution.
-- case: godel-schmidt
example : ByDescription fiction.credited (reading .godel) ∧
    ¬ ByDescription fiction.discovered (reading .godel) := by
  have h := (relay_iff (reading .godel)).mpr rfl
  exact ⟨(public_credit.1 _).mp h, fun g => discovery_conflict.incompatible ⟨_, h, g⟩⟩

-- A fresh naming by discovery can refer to Schmidt.
-- case: godel-schmidt
example : Rooted (freshNaming fiction.discovered) ∧
    Local (freshNaming fiction.discovered) (reading .schmidt) :=
  (fresh_naming_iff _ _).mpr ⟨common_history _, .schmidt, rfl, fun _ e => e, rfl⟩

-- An empty description fails to root a fresh naming.
-- case: godel-schmidt
example : ¬ Rooted (freshNaming (fun _ => False)) := by
  intro root
  have ok : Local (freshNaming (fun _ => False)) (reading .schmidt) := by
    refine ⟨?_, (common_history _).2⟩
    rintro x d (orig | ⟨_, _, bad, _⟩)
    · exact (common_history _).1 x d orig
    · exact bad.elim
  exact no_discoverer.2 ⟨_, (fresh_naming_iff _ _).mp ⟨root, ok⟩⟩

-- A nonunique description cannot fix a unique referent.
-- case: godel-schmidt
example : ¬ ∃ r, ByDescription (fun _ => True) r := by
  rintro ⟨_, _, _, _, only, _⟩
  have bad := (only .godel trivial).trans (only .schmidt trivial).symm
  cases bad

end Name

end PhilLibTest.IdentityCases
