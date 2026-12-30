import PhilLib.Mind.Mary
import PhilLib.Mind.ChineseRoom

/-! Changes of fact inventory and bearer in two thought experiments. -/

namespace PhilLibTest.RoomCases

open PhilLib

section
open Mary

-- Any particular gain must concern a new fact under both inventory hypotheses.
-- case: mary
example {F : Type} (e : Episode F) (c : Complete e) (p : Physicalism e) (f : F)
    (gain : e.after.knows f ∧ ¬ e.before.knows f) : ¬ e.prior f :=
  missed_not_prior c p f gain.2

-- Acquiring all three abilities need not enlarge factual knowledge.
-- case: mary
example :
    let e := tomato True True False
    Gains e .remember ∧ Gains e .imagine ∧ Gains e .recognize ∧ ¬ FactGain e :=
  ⟨skills_only.1.2.2.1 _, skills_only.1.2.2.1 _, skills_only.1.2.2.1 _, skills_only.2.2.2⟩

-- Recording the occurrence of the first experience changes the fact count.
-- case: mary
example :
    let e := tomato True True True
    Complete e ∧ Physicalism e ∧ FactGain e ∧ ¬ PriorGain e := by
  refine ⟨(tomato_complete ..).mpr id, ?_, ⟨.firstSight, trivial, id⟩,
    fun h => (tomato_prior ..).mp h trivial⟩
  intro f
  cases f <;> trivial

-- A gap in the education allows a new discovery even on a physical inventory.
-- case: mary
example :
    let e := tomato False True False
    Release e ∧ Physicalism e ∧ PriorGain e ∧ ¬ Complete e := by
  refine ⟨tomato_release .., ?_, (tomato_prior ..).mpr id,
    fun h => (tomato_complete ..).mp h trivial⟩
  intro f
  cases f <;> trivial

-- Keeping the skill changes and event record fixed still leaves the
-- classification of the newly learned fact open until completeness is added.
-- case: mary
example :
    let e := tomato False False False
    (∀ s, Gains e s) ∧ e.after.knows .lookOfRed ∧ ¬ e.physical .lookOfRed ∧
      ¬ Physicalism e := by
  intro e
  have c : Complete e := (tomato_complete ..).mpr id
  obtain ⟨f, _, _, missed⟩ := missing_fact c ((tomato_prior ..).mpr id)
  exact ⟨(tomato_release ..).2.2.1, trivial, id, fun p => missed (p f)⟩

end

section
open ChineseRoom Machine

-- With no script, the shortcut answers a question that the rules leave blank.
-- case: chinese-room
example (l : Storage) :
    let xs : List Packet := [.story .hook, .question]
    trace (device shortcut) (l, .empty) xs = [none, some .cross] ∧
    trace (device rules) (l, .empty) xs = [none, none] :=
  ⟨rfl, rfl⟩

-- The same internalized run can support different verdicts for the two bearers.
-- case: chinese-room
example :
    trace (device rules) (.ledger, .empty) = trace (device rules) (.memory, .empty) ∧
    systems rules .memory .system ∧ ¬ systems rules .memory .operator ∧
    ¬ Suffices .operator systems :=
  ⟨internalization .., systems_reply.2.1 rules room_runs.1 .memory,
    systems_reply.1 .memory, operator_failure systems_reply.1⟩

-- A transfer principle for memory alone does not settle the ledger case.
-- case: chinese-room
example : ∃ a : Attribution, Ignorant a ∧ Transfer a ∧
    a rules .ledger .system ∧ ¬ Suffices .system a := by
  let a : Attribution := fun p l b => Realizes p ∧ l = .ledger ∧ b = .system
  have i : Ignorant a := fun _ ⟨_, _, eq⟩ => nomatch eq
  have t : Transfer a := fun ⟨_, eq, _⟩ => nomatch eq
  exact ⟨a, i, t, ⟨room_runs.1, rfl, rfl⟩, system_failure i t⟩

end

end PhilLibTest.RoomCases
