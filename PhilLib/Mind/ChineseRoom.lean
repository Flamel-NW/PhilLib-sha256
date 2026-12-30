import PhilLib.Mind.Roles

/-!
# The Chinese room and the systems reply

Searle (1980) introduces two restaurant stories before the room experiment.
We encode a script, a story and a question as three batches. The machine
sees only packet types and marks. An external reader supplies the answer key.
Searle's response to Reply I moves the ledger into memory and asks who would understand Chinese.
We compare attributions on a single implementation with two storage locations.
-/

namespace PhilLib.ChineseRoom

open Comparison Machine

/-- The two restaurant stories as distinguished by the reader. -/
inductive Story where
  | burned
  | tipped

/-- Two shapes available to the operator without any translation manual. -/
inductive Mark where
  | hook
  | cross

/-- Input batches distinguished by their formal appearance. -/
inductive Packet where
  | script
  | story (mark : Mark)
  | question

/-- The script opens a file. A story can then supply its mark. -/
inductive Register where
  | empty
  | ready
  | filed (mark : Mark)

/-- The formal instructions for updating a register and emitting marks. -/
structure Program where
  next : Register → Packet → Register
  emit : Register → Packet → Option Mark

/-- A shape rule for the examples. The question retrieves the opposite
mark from a filed story. Other packets produce no answer. -/
def rules : Program where
  next
    | _, .script => .ready
    | .ready, .story m => .filed m
    | r, _ => r
  emit
    | .filed .hook, .question => some .cross
    | .filed .cross, .question => some .hook
    | _, _ => none

/-- Rule compliance checks both operations even off the tested input paths. -/
def Realizes (p : Program) :=
  ∀ r i, p.next r i = rules.next r i ∧ p.emit r i = rules.emit r i

/-- The operator consults external records or has memorized them. -/
inductive Storage where
  | ledger
  | memory

/-- Both locations use the same program. Its abstract state omits the
storage location and retains the current register. -/
def device (p : Program) : Implementation (Storage × Register) Packet (Option Mark) Register where
  step s i := (s.1, p.next s.2 i)
  output s i := p.emit s.2 i
  role := Prod.snd
  next := p.next
  response := p.emit
  transition _ _ := rfl
  emission _ _ := rfl

/-- Internalization preserves every finite output trace from matching registers. -/
theorem internalization (p : Program) (r : Register) :
    trace (device p) (.ledger, r) = trace (device p) (.memory, r) :=
  trace_role (device p) _ _ rfl

/-- A script, one of two coded stories and the question whether the man ate. -/
def batches (s : Story) : List Packet :=
  [.script, .story (match s with | .burned => .hook | .tipped => .cross), .question]

/-- The reader expects a negative reply for the burned hamburger and an
affirmative reply for the generous tip. The marks encode these answers. -/
def answer : Story → Mark
  | .burned => .cross
  | .tipped => .hook

/-- Each run starts empty. Only the question should elicit an answer. -/
def Passes (p : Program) :=
  ∀ (l : Storage) (s : Story),
    trace (device p) (l, .empty) (batches s) = [none, none, some (answer s)]

/-- The selected rule table is a live example at both storage locations. -/
theorem room_runs : Realizes rules ∧ Passes rules := by
  refine ⟨fun _ _ => ⟨rfl, rfl⟩, ?_⟩
  intro _ s
  cases s <;> rfl

/-- A shortcut files any story even if no script has arrived. -/
def shortcut : Program where
  next
    | _, .story m => .filed m
    | r, i => rules.next r i
  emit := rules.emit

/-- Answering both stories correctly is strictly weaker than matching
the formal instructions for every register and packet. -/
theorem rules_strict : Strict Realizes Passes := by
  refine ⟨?_, ⟨shortcut, ?_, ?_⟩, rules, room_runs.1⟩
  · intro p h l s
    have step (r i) := (h r i).1
    have out (r i) := (h r i).2
    simp only [batches, trace, device, step, out]
    cases s <;> rfl
  · intro _ s
    cases s <;> rfl
  · intro h
    cases (h .empty (.story .hook)).1

/-- Two candidates for literal understanding of the Chinese stories. -/
inductive Bearer where
  | operator
  | system

/-- A proposed attribution can depend on the instructions, the location
of the records and which candidate is under consideration. -/
abbrev Attribution := Program → Storage → Bearer → Prop

/-- In Searle's example the operator understands no Chinese even after
memorizing the materials. -/
def Ignorant (a : Attribution) := ∀ l, ¬ a rules l .operator

/-- Executing the specified instructions suffices for the selected bearer
to understand the Chinese stories at either location. -/
def Suffices (b : Bearer) (a : Attribution) :=
  ∀ p, Realizes p → ∀ l, a p l b

/-- The contested inference in Searle's response to reply I. Once everything
is internalized, understanding by the system would require it of the operator. -/
def Transfer (a : Attribution) :=
  a rules .memory .system → a rules .memory .operator

/-- Operator ignorance directly refutes sufficiency for that same bearer. -/
theorem operator_failure {a : Attribution} (h : Ignorant a) : ¬ Suffices .operator a :=
  fun s => h .ledger (s rules room_runs.1 .ledger)

/-- Applying the counterexample to the whole system uses the extra premise
about the internalized run. No storage invariance of understanding is assumed. -/
theorem system_failure {a : Attribution} (h : Ignorant a) (t : Transfer a) :
    ¬ Suffices .system a :=
  fun s => h .memory (t (s rules room_runs.1 .memory))

/-- A systems reading attributes understanding only to a compliant whole,
even when its symbols and instructions reside in the operator's memory. -/
def systems : Attribution := fun p _ b => Realizes p ∧ b = .system

/-- The systems reading accepts operator ignorance and sufficiency for
the whole, and it rejects transfer in the internalized case. -/
theorem systems_reply :
    Ignorant systems ∧ Suffices .system systems ∧ ¬ Transfer systems := by
  have h : Ignorant systems := fun _ ⟨_, eq⟩ => nomatch eq
  have s : Suffices .system systems := fun _ r _ => ⟨r, rfl⟩
  exact ⟨h, s, fun t => system_failure h t s⟩

/-- At fixed programs and locations each pair of claims has a model.
Granting the operator understanding after memorization restores consistency
between system sufficiency and transfer. -/
theorem systems_trilemma : Trilemma Ignorant (Suffices .system) Transfer := by
  refine ⟨⟨systems, systems_reply.1, systems_reply.2.1⟩,
    ⟨fun _ _ _ => False, fun _ => id, id⟩, ?_, fun _ h s t => system_failure h t s⟩
  exact ⟨fun p l b => Realizes p ∧ (b = .system ∨ l = .memory),
    fun _ r _ => ⟨r, .inl rfl⟩, fun h => ⟨h.1, .inr rfl⟩⟩

end PhilLib.ChineseRoom
