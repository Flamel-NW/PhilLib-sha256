import PhilLib.Logic.Background

/-!
# What Mary learns on seeing red

Jackson (1982, p. 130) asks what a scientist taught in black and white learns
on release. Jackson (1986, pp. 292–294) singles out earlier facts about other
people. The occurrence of Mary's first color experience can itself be new.
Lewis (1988, reprinted 2004, pp. 100–102) distinguishes capacities from
additional information. We vary the factual premises at fixed skill gains.
-/

namespace PhilLib.Mary

open Comparison
variable {F : Type}

/-- Three abilities concerning the experience of seeing red. -/
inductive Skill where
  | remember
  | imagine
  | recognize

/-- Knowledge of true facts, capacities and exposure to color at one stage. -/
structure Stage (F : Type) where
  knows : F → Prop
  can : Skill → Prop
  seenColor : Prop

/-- The prior predicate marks facts already obtaining. In the tomato model
these concern other people. The domain can also include new events. Physical classification is a separate input. -/
structure Episode (F : Type) where
  prior : F → Prop
  physical : F → Prop
  before : Stage F
  after : Stage F

/-- The subject acquires a particular skill on release. -/
def Gains (e : Episode F) (s : Skill) := e.after.can s ∧ ¬ e.before.can s

/-- Common background for the comparisons. First exposure supplies all three
skills, earlier knowledge concerns existing facts and no knowledge is lost. -/
def Release (e : Episode F) :=
  ¬ e.before.seenColor ∧ e.after.seenColor ∧ (∀ s, Gains e s) ∧
    ∀ f, e.before.knows f → e.prior f ∧ e.after.knows f

/-- Before release Mary knows every physical fact already in the inventory. -/
def Complete (e : Episode F) :=
  ∀ f, e.prior f → e.physical f → e.before.knows f

/-- Jackson's informational thesis restricted to the represented facts. -/
def Physicalism (e : Episode F) := ∀ f, e.physical f

/-- Mary gains factual knowledge, possibly about the new event itself. -/
def FactGain (e : Episode F) := ∃ f, e.after.knows f ∧ ¬ e.before.knows f

/-- Mary learns a fact that was already true before release. -/
def PriorGain (e : Episode F) :=
  ∃ f, e.prior f ∧ e.after.knows f ∧ ¬ e.before.knows f

/-- A newly learned prior fact falls outside the physical inventory
if Mary's earlier physical knowledge was complete. -/
theorem missing_fact {e : Episode F} (c : Complete e) (g : PriorGain e) :
    ∃ f, e.prior f ∧ e.after.knows f ∧ ¬ e.physical f := by
  obtain ⟨f, old, knows, missed⟩ := g
  exact ⟨f, old, knows, fun physical => missed (c f old physical)⟩

/-- The inventory premises exclude any previously unknown fact from the prior set,
even without assuming that Mary later learns it. -/
theorem missed_not_prior {e : Episode F} (c : Complete e) (p : Physicalism e)
    (f : F) (missed : ¬ e.before.knows f) : ¬ e.prior f :=
  fun old => missed (c f old (p f))

/-- Factual gain then supplies at least one known fact outside the prior inventory. -/
theorem only_new_events {e : Episode F} (c : Complete e) (p : Physicalism e)
    (g : FactGain e) : ∃ f, ¬ e.prior f ∧ e.after.knows f := by
  obtain ⟨f, knows, missed⟩ := g
  exact ⟨f, missed_not_prior c p f missed, knows⟩

/-- The retinal response and the look of red concern other people.
The last fact is the occurrence of Mary's own first sight of red. -/
inductive Fact where
  | retinalResponse
  | lookOfRed
  | firstSight

/-- Seeing a ripe tomato. Mary knows the retinal fact throughout and the
appearance fact afterwards. We vary her prior knowledge of the appearance,
its physical classification and whether she registers the new event as a fact. -/
def tomato (knewLook physicalLook registersEvent : Prop) : Episode Fact where
  prior f := f ≠ .firstSight
  physical
    | .lookOfRed => physicalLook
    | _ => True
  before := {
    knows := fun
      | .retinalResponse => True
      | .lookOfRed => knewLook
      | .firstSight => False
    can := fun _ => False
    seenColor := False }
  after := {
    knows := fun
      | .firstSight => registersEvent
      | _ => True
    can := fun _ => True
    seenColor := True }

/-- Every tomato variant preserves known facts and supplies the same skills. -/
theorem tomato_release (k p n : Prop) : Release (tomato k p n) := by
  refine ⟨id, trivial, fun _ => ⟨trivial, id⟩, ?_⟩
  intro f h
  cases f with
  | firstSight => exact False.elim h
  | _ => exact ⟨(fun eq => nomatch eq), trivial⟩

/-- Completeness in the example depends only on the status of the look of red. -/
theorem tomato_complete (k p n : Prop) : Complete (tomato k p n) ↔ (p → k) := by
  refine ⟨fun c => c .lookOfRed (fun eq => nomatch eq), ?_⟩
  intro h f old
  cases f with
  | retinalResponse => exact id
  | lookOfRed => exact h
  | firstSight => exact (old rfl).elim

/-- Learning a prior fact turns on ignorance of the appearance, independently
of how the personal event is recorded. -/
theorem tomato_prior (k p n : Prop) : PriorGain (tomato k p n) ↔ ¬ k := by
  refine ⟨?_, fun h => ⟨.lookOfRed, (fun eq => nomatch eq), trivial, h⟩⟩
  rintro ⟨f, old, _, missed⟩
  cases f with
  | retinalResponse => exact (missed trivial).elim
  | lookOfRed => exact missed
  | firstSight => exact (old rfl).elim

/-- The ability-only reading keeps the factual inventory fixed and fully
physical while all three capacities are acquired. -/
theorem skills_only :
    let e := tomato True True False
    Release e ∧ Complete e ∧ Physicalism e ∧ ¬ FactGain e := by
  refine ⟨tomato_release .., (tomato_complete ..).mpr id, ?_, ?_⟩
  · intro f
    cases f <;> trivial
  · rintro ⟨f, knows, missed⟩
    cases f with
    | firstSight => exact False.elim knows
    | _ => exact missed trivial

/-- Even with complete prior physical knowledge, learning that the first
experience has occurred need not reveal a previously missed fact about others. -/
theorem prior_strict :
    Strict (restrict (fun e : Episode Fact => Release e ∧ Complete e) PriorGain)
      (restrict (fun e => Release e ∧ Complete e) FactGain) := by
  refine ⟨fun _ ⟨f, _, h⟩ => ⟨f, h⟩, ?_, ?_⟩
  · exact ⟨⟨tomato True True True, tomato_release .., (tomato_complete ..).mpr id⟩,
      ⟨.firstSight, trivial, id⟩, fun h => (tomato_prior ..).mp h trivial⟩
  · exact ⟨⟨tomato False False True, tomato_release .., (tomato_complete ..).mpr id⟩,
      (tomato_prior ..).mpr id⟩

/-- Each pair of commitments survives first exposure and the same skill gains.
Their conjunction would make a newly learned earlier fact both physical and
outside the physical inventory. -/
theorem knowledge_trilemma :
    Trilemma (restrict (Release (F := Fact)) Complete)
      (restrict Release PriorGain) (restrict Release Physicalism) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · obtain ⟨e, g⟩ := prior_strict.witness
    exact ⟨⟨e.val, e.property.1⟩, e.property.2, g⟩
  · exact ⟨⟨tomato True True False, skills_only.1⟩, skills_only.2.1, skills_only.2.2.1⟩
  · refine ⟨⟨tomato False True True, tomato_release ..⟩, (tomato_prior ..).mpr id, ?_⟩
    intro f
    cases f <;> trivial
  · intro e c g p
    obtain ⟨f, _, _, no⟩ := missing_fact c g
    exact no (p f)

end PhilLib.Mary
