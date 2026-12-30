import PhilLib.Logic.Basic
import PhilLib.Logic.Comparison

/-!
# Appropriate causal connections

Two patterns of connection in Goldman's 1967 analysis are a directed route
from a fact to a belief and a fork from a common cause. A separate assessment
of each link records whether its type is eligible and whether any required
inference is warranted and reconstructs the relevant events correctly.
-/

namespace PhilLib.CausalKnowledge

open Comparison

/-- A nonempty finite causal route, including paths through intermediate events. -/
inductive Path {E : Type} (r : Relation E) : E → E → Prop where
  | edge {x y} : r x y → Path r x y
  | more {x y z} : Path r x y → r y z → Path r x z

variable {E : Type} {r s : Relation E} {x y z : E}

/-- Concatenation of two routes gives a route through their meeting point. -/
theorem Path.append (p : Path r x y) (q : Path r y z) : Path r x z := by
  induction q with
  | edge e => exact .more p e
  | more _ e ih => exact .more ih e

/-- A pointwise enlargement of accepted links preserves every finite route. -/
theorem Path.map (h : ∀ a b, r a b → s a b) (p : Path r x y) : Path s x y := by
  induction p with
  | edge e => exact .edge (h _ _ e)
  | more _ e ih => exact .more ih (h _ _ e)

/-- Any property preserved by every link is preserved along an entire route. -/
theorem Path.invariant (P : E → Prop) (h : ∀ a b, r a b → P a → P b)
    (p : Path r x y) : P x → P y := by
  induction p with
  | edge e => exact h _ _ e
  | more _ e ih => exact fun u => h _ _ e (ih u)

/-- Either the fact leads to belief or some event leads to both. -/
def Connected (r : Relation E) (fact belief : E) :=
  Path r fact belief ∨ ∃ u, Path r u fact ∧ Path r u belief

/-- Connections persist when the set of eligible links grows. -/
theorem connected_mono (h : ∀ a b, r a b → s a b) :
    Connected r x y → Connected s x y := by
  rintro (p | ⟨u, p, q⟩)
  · exact .inl (p.map h)
  · exact .inr ⟨u, p.map h, q.map h⟩

/-- A connection can be extended by an additional causal route to another belief. -/
theorem relay (h : Connected r x y) (p : Path r y z) : Connected r x z := by
  rcases h with q | ⟨u, q, v⟩
  · exact .inl (q.append p)
  · exact .inr ⟨u, q, v.append p⟩

/-- The graph describes putative causes and effects. Factive tests separately
require occurrence of the fact and formation of the belief. -/
structure History (E : Type) where
  fact : E
  formation : E
  obtains : Prop
  believed : Prop
  causes : Relation E
  eligible : Relation E
  inferential : Relation E
  reconstructed : Relation E
  warranted : Relation E

/-- Only inferential steps require a separate reconstruction and warrant. -/
def Link (m : History E) : Relation E := fun a b =>
  m.causes a b ∧ m.eligible a b ∧
    (m.inferential a b → m.reconstructed a b ∧ m.warranted a b)

/-- Truth and belief without a causal condition. -/
def TrueBelief (m : History E) := m.obtains ∧ m.believed

/-- A mere causal connection of either shape. -/
def Bare (m : History E) := TrueBelief m ∧ Connected m.causes m.fact m.formation

/-- The two-shape causal test with an admissible route. -/
def Appropriate (m : History E) := TrueBelief m ∧ Connected (Link m) m.fact m.formation

/-- Requiring the fact itself to lead to belief rules out some predictions. -/
def FromFact (m : History E) := TrueBelief m ∧ Path (Link m) m.fact m.formation

/-- Every accepted fact-to-belief route passes the broader test. -/
theorem from_fact : Implies (FromFact (E := E)) Appropriate :=
  fun _ h => ⟨h.1, .inl h.2⟩

/-- Every admissible connection is an actual connection in the given graph. -/
theorem appropriate_bare : Implies (Appropriate (E := E)) Bare :=
  fun _ h => ⟨h.1, connected_mono (fun _ _ e => e.1) h.2⟩

/-- When all occurring links pass their tests the two connection criteria coincide. -/
theorem all_eligible (m : History E) (h : ∀ a b, m.causes a b → Link m a b) :
    Appropriate m ↔ Bare m :=
  ⟨appropriate_bare m, fun b => ⟨b.1, connected_mono h b.2⟩⟩

/-- A directed test within a graph with no incoming links to the fact is exact. -/
theorem root_iff (m : History E) (root : ∀ a, ¬ m.causes a m.fact) :
    Appropriate m ↔ FromFact m := by
  refine ⟨?_, from_fact m⟩
  rintro ⟨h, p | ⟨_, p, _⟩⟩
  · exact ⟨h, p⟩
  · cases p with
    | edge e | more _ e => exact (root _ e.1).elim

/-- Three event labels used in two different histories. -/
inductive Event where
  | fact | middle | formation
  deriving DecidableEq

open Event

/-- A report at the middle stage mediates the subject's belief. The last
transition requires reconstruction of the important details of that report. -/
def report (accurate warranted : Prop) : History Event where
  fact := fact
  formation := formation
  obtains := True
  believed := True
  causes a b := (a = fact ∧ b = middle) ∨ (a = middle ∧ b = formation)
  eligible _ _ := True
  inferential _ b := b = formation
  reconstructed _ _ := accurate
  warranted _ _ := warranted

/-- Report continuity alone does not test the accuracy of the reader's reconstruction. -/
theorem report_bare (a w : Prop) : Bare (report a w) :=
  ⟨⟨trivial, trivial⟩, .inl (.more (.edge (.inl ⟨rfl, rfl⟩)) (.inr ⟨rfl, rfl⟩))⟩

/-- The report qualifies exactly when both inferential safeguards hold. -/
theorem report_iff :
    Equivalent (fun p : Prop × Prop => Appropriate (report p.1 p.2))
      (fun p => p.1 ∧ p.2) := by
  rintro ⟨a, w⟩
  have root : ∀ x, ¬ (report a w).causes x (report a w).fact := by
    rintro _ (⟨_, e⟩ | ⟨_, e⟩) <;> cases e
  constructor
  · intro h
    have p := ((root_iff _ root).mp h).2
    cases p with
    | edge e | more _ e => exact e.2.2 rfl
  · intro h
    exact (all_eligible _ (fun _ _ e => ⟨e, trivial, fun _ => h⟩)).mpr (report_bare a w)

/-- A prior intention at the middle node causes both the later event and
the subject's earlier belief. The event need not cause its own prediction. -/
def prediction : History Event :=
  { report True True with causes := fun a b => a = middle ∧ b ≠ middle }

/-- The fork survives both tests on links but contains no directed path from the fact. -/
theorem prediction_fork : Appropriate prediction ∧ ¬ FromFact prediction := by
  have link (x : Event) (h : x ≠ middle) : Link prediction middle x :=
    ⟨⟨rfl, h⟩, trivial, fun _ => ⟨trivial, trivial⟩⟩
  refine ⟨⟨⟨trivial, trivial⟩, .inr ⟨middle, .edge (link fact (by decide)),
    .edge (link formation (by decide))⟩⟩, ?_⟩
  intro h
  have e := h.2.invariant (fun x => x = fact)
    (fun _ _ a b => False.elim ((show fact ≠ middle by decide) (b.symm.trans a.1.1))) rfl
  exact (show formation ≠ fact by decide) e

/-- The fork witnesses the proper extension of the fact-to-belief criterion. -/
theorem directed_strict : Strict (FromFact (E := Event)) Appropriate := by
  refine ⟨from_fact, ⟨_, prediction_fork⟩, report True True, ?_⟩
  exact ((root_iff _ (by rintro _ (⟨_, e⟩ | ⟨_, e⟩) <;> cases e)).mp
    ((report_iff (True, True)).mpr ⟨trivial, trivial⟩))

/-- The compressed double-error report has a causal route but fails reconstruction. -/
theorem appropriate_strict : Strict (Appropriate (E := Event)) Bare :=
  ⟨appropriate_bare, ⟨_, report_bare False True,
    fun h => ((report_iff (False, True)).mp h).1⟩, _, prediction_fork.1⟩

end PhilLib.CausalKnowledge
