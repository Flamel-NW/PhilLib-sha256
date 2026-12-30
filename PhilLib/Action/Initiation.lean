import PhilLib.Epistemology.CausalKnowledge

/-! # Agent causation, event histories and exclusion -/

namespace PhilLib.Initiation

open Comparison CausalKnowledge

variable {A E : Type}

/-- Direct causes of a selected event and other events in its history.
Agents and prior events occupy disjoint sorts. -/
structure Process (A E : Type) where
  target : E
  produces : A ⊕ E → E → Prop

/-- Restriction to links between events. -/
def link (m : Process A E) : Relation E := fun x y => m.produces (.inr x) y

/-- Some agent directly produces the target. -/
def Agent (m : Process A E) := ∃ a, m.produces (.inl a) m.target

/-- A prior event directly contributes to the target. -/
def Event (m : Process A E) := ∃ e, link m e m.target

/-- The agent supplies either the last step or the start of a causal history. -/
def Source (m : Process A E) :=
  Agent m ∨ ∃ a e, m.produces (.inl a) e ∧ Path (link m) e m.target

/-- At most one direct cause of the target across both sorts. -/
def Exclusive (m : Process A E) :=
  ∀ x y, m.produces x m.target → m.produces y m.target → x = y

/-- Looking farther back never uncovers an event route unless there is an event parent. -/
theorem event_iff :
    Equivalent (Event (A := A) (E := E)) (fun m => ∃ e, Path (link m) e m.target) := by
  intro m
  constructor
  · exact fun ⟨e,h⟩ => ⟨e,.edge h⟩
  · rintro ⟨e,h⟩
    cases h with
    | edge p => exact ⟨_,p⟩
    | more _ p => exact ⟨_,p⟩

/-- In the absence of any prior event cause, an agent source must be direct. -/
theorem origin_iff :
    Equivalent (fun m : {m : Process A E // ¬ Event m} => Source m.val)
      (fun m => Agent m.val) := by
  intro m
  refine ⟨?_,Or.inl⟩
  rintro (a | ⟨_,e,_,p⟩)
  · exact a
  · exact (m.property ((event_iff _).mpr ⟨e,p⟩)).elim

/-- The earlier event is false and the target is true. Vary the direct
agent and event inputs to the target independently. -/
def pair (a e : Prop) : Process Unit Bool :=
  ⟨true,fun x y => y = true ∧ (match x with
    | .inl _ => a
    | .inr b => b = false ∧ e)⟩

/-- The two direct causes can coexist. Exclusion is a substantive extra condition. -/
theorem independent : Independent (Agent (A := Unit) (E := Bool)) Event := by
  have a (x y) : Agent (pair x y) ↔ x := by simp [Agent,pair]
  have e (x y) : Event (pair x y) ↔ y := by simp [Event,link,pair]
  exact ⟨⟨⟨pair True False,(a ..).mpr trivial,(e ..).mp⟩,
    ⟨pair False True,(e ..).mpr trivial,(a ..).mp⟩⟩,
    ⟨pair True True,(a ..).mpr trivial,(e ..).mpr trivial⟩,
    ⟨pair False False,(a ..).mp,(e ..).mp⟩⟩

/-- Direct agent production, an event cause and uniqueness conflict
jointly, despite pairwise compatibility. -/
theorem exclusion :
    Trilemma (Agent (A := Unit) (E := Bool)) Event Exclusive := by
  refine ⟨independent.both,⟨pair True False,⟨(),rfl,trivial⟩,?_⟩,
    ⟨pair False True,⟨false,rfl,rfl,trivial⟩,?_⟩,?_⟩
  · intro x y
    cases x <;> cases y <;> simp [pair]
  · rintro (_|x) (_|y) h k
    · exact h.2.elim
    · exact h.2.elim
    · exact k.2.elim
    · exact congrArg Sum.inr (h.2.1.trans k.2.1.symm)
  · rintro m ⟨a,h⟩ ⟨e,k⟩ u
    cases u (.inl a) (.inr e) h k

/-- An agent produces the earlier event, which produces the target. -/
def relayCase : Process Unit Bool :=
  ⟨true,fun x y => match x with
    | .inl _ => y = false
    | .inr b => b = false ∧ y = true⟩

/-- An upstream exercise of agency can explain a target lacking direct agent input. -/
theorem direct_strict : Strict (Agent (A := Unit) (E := Bool)) Source :=
  ⟨fun _ => Or.inl,⟨relayCase,.inr ⟨(),false,rfl,.edge ⟨rfl,rfl⟩⟩,
    fun ⟨_,h⟩ => Bool.noConfusion h⟩,⟨pair True False,(),rfl,trivial⟩⟩

end PhilLib.Initiation
