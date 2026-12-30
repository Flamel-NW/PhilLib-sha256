import PhilLib.Language.Support

/-!
# Presupposition projection through conjunction

The three readings share positive support. They disagree about when a false
conjunct can settle the compound in the presence of a gap. The comparisons are
about definedness of one compound on a given pair of partial inputs.
-/

namespace PhilLib.Language.Projection

open Comparison

/-- Inputs in surface order. -/
abbrev Inputs := PartialTruth × PartialTruth

/-- A gap representing an unmet presupposition. -/
def missing : PartialTruth := ⟨False, False, fun h => h.1⟩

/-- A total assertion in the classical metalanguage. -/
def assertion (P : Prop) : PartialTruth := ⟨P, ¬ P, fun h => h.2 h.1⟩

/-- Weak Kleene conjunction projects a gap from either input. -/
def weak (v : Inputs) : PartialTruth where
  positive := v.1.positive ∧ v.2.positive
  negative := (v.1.negative ∨ v.2.negative) ∧ v.1.Defined ∧ v.2.Defined
  disjoint := fun h => h.2.1.elim
    (fun n => v.1.disjoint ⟨h.1.1, n⟩) (fun n => v.2.disjoint ⟨h.1.2, n⟩)

/-- Middle Kleene conjunction consults the second conjunct only after a true first one. -/
def middle (v : Inputs) : PartialTruth where
  positive := v.1.positive ∧ v.2.positive
  negative := v.1.negative ∨ (v.1.positive ∧ v.2.negative)
  disjoint := fun h => h.2.elim
    (fun n => v.1.disjoint ⟨h.1.1, n⟩) (fun n => v.2.disjoint ⟨h.1.2, n.2⟩)

/-- Strong Kleene conjunction allows either false conjunct to settle the result. -/
def strong (v : Inputs) : PartialTruth where
  positive := v.1.positive ∧ v.2.positive
  negative := v.1.negative ∨ v.2.negative
  disjoint := fun h => h.2.elim
    (fun n => v.1.disjoint ⟨h.1.1, n⟩) (fun n => v.2.disjoint ⟨h.1.2, n⟩)

/-- The strong reading recovers conjunction in the library's support semantics. -/
theorem strong_encode (a b : PartialTruth) :
    SemanticSupport.encode (strong (a, b)) =
      ManyValued.eval (fun i : Bool => SemanticSupport.encode (if i then a else b))
        (.conj (.atom true) (.atom false)) := rfl

/-- Global definedness of both inputs. -/
def Both (v : Inputs) := v.1.Defined ∧ v.2.Defined

/-- Definedness of the conditionalized reading in surface order. -/
def Forward (v : Inputs) := (middle v).Defined

/-- Definedness of the conditionalized reading in reverse order. -/
def Backward (v : Inputs) := Forward v.swap

/-- Definedness of the symmetric strong reading. -/
def Settled (v : Inputs) := (strong v).Defined

/-- Uniform projection is exactly the weak truth table's definedness test. -/
theorem weak_iff : Equivalent (fun v => (weak v).Defined) Both := by
  intro v
  constructor
  · rintro (⟨a, b⟩ | ⟨_, h⟩)
    · exact ⟨.inl a, .inl b⟩
    · exact h
  · rintro ⟨a | a, b | b⟩
    · exact .inl ⟨a, b⟩
    · exact .inr ⟨.inr b, .inl a, .inr b⟩
    · exact .inr ⟨.inl a, .inr a, .inl b⟩
    · exact .inr ⟨.inl a, .inr a, .inr b⟩

/-- The left input must be defined. The right need only be defined if the left is true. -/
theorem middle_iff :
    Equivalent Forward (fun v => v.1.Defined ∧ (v.1.positive → v.2.Defined)) := by
  intro v
  constructor
  · rintro (⟨a, b⟩ | n | ⟨a, n⟩)
    · exact ⟨.inl a, fun _ => .inl b⟩
    · exact ⟨.inr n, fun a => (v.1.disjoint ⟨a, n⟩).elim⟩
    · exact ⟨.inl a, fun _ => .inr n⟩
  · rintro ⟨a | n, k⟩
    · exact (k a).elim (fun b => .inl ⟨a, b⟩) (fun m => .inr (.inr ⟨a, m⟩))
    · exact .inr (.inl n)

/-- The weak test requires the middle test to pass in both orders. -/
theorem both_orders : Equivalent Both (fun v => Forward v ∧ Backward v) := by
  intro v
  exact ⟨fun h => ⟨(middle_iff v).mpr ⟨h.1, fun _ => h.2⟩,
    (middle_iff v.swap).mpr ⟨h.2, fun _ => h.1⟩⟩,
    fun h => ⟨((middle_iff v).mp h.1).1, ((middle_iff v.swap).mp h.2).1⟩⟩

/-- The strong test requires the middle test to pass in at least one order. -/
theorem either_order : Equivalent Settled (fun v => Forward v ∨ Backward v) := by
  intro v
  constructor
  · rintro (h | n | n)
    · exact .inl (.inl h)
    · exact .inl (.inr (.inl n))
    · exact .inr (.inr (.inl n))
  · rintro ((h | n | ⟨_, n⟩) | (h | n | ⟨_, n⟩))
    · exact .inl h
    · exact .inr (.inl n)
    · exact .inr (.inr n)
    · exact .inl h.symm
    · exact .inr (.inr n)
    · exact .inr (.inl n)

/-- A false first conjunct filters a gap. A gap in first position survives.
Both orders succeed on two true inputs and fail on two gaps. -/
theorem order_independent : Independent Forward Backward := by
  have fail : ∀ a, ¬ Forward (missing, a) := by
    intro a h
    exact ((middle_iff _).mp h).1.elim id id
  have yes : Forward (assertion False, missing) := .inr (.inl id)
  have both : Forward (assertion True, assertion True) := .inl ⟨trivial, trivial⟩
  exact ⟨⟨⟨(assertion False, missing), yes, fail _⟩,
    ⟨(missing, assertion False), yes, fail _⟩⟩,
    ⟨(assertion True, assertion True), both, both⟩, ⟨(missing, missing), fail _, fail _⟩⟩

/-- Uniform projection strictly entails left-to-right definedness. -/
theorem both_strict : Strict Both Forward := by
  obtain ⟨v, hv, hn⟩ := order_independent.leftOnly
  obtain ⟨u, hu, hk⟩ := order_independent.both
  exact ⟨fun w h => ((both_orders w).mp h).1,
    ⟨v, hv, fun h => hn ((both_orders v).mp h).2⟩, ⟨u, (both_orders u).mpr ⟨hu, hk⟩⟩⟩

/-- Left-to-right definedness strictly entails strong definedness. -/
theorem forward_strict : Strict Forward Settled := by
  obtain ⟨v, hv, hn⟩ := order_independent.rightOnly
  obtain ⟨u, hu, _⟩ := order_independent.both
  exact ⟨fun w h => (either_order w).mpr (.inl h),
    ⟨v, (either_order v).mpr (.inr hv), hn⟩, ⟨u, hu⟩⟩

/-- Weak and strong tests agree exactly on those inputs insensitive to order. -/
theorem agreement_iff :
    Equivalent (fun v => Both v ↔ Settled v) (fun v => Forward v ↔ Backward v) := by
  intro v
  change (Both v ↔ Settled v) ↔ (Forward v ↔ Backward v)
  rw [both_orders v, either_order v]
  exact ⟨fun h => ⟨fun a => (h.mpr (.inl a)).2, fun b => (h.mpr (.inr b)).1⟩,
    fun h => ⟨fun g => .inl g.1, fun g =>
      g.elim (fun a => ⟨a, h.mp a⟩) (fun b => ⟨h.mpr b, b⟩)⟩⟩

variable {D : Type}

/-- A preceding assertion conditionalizes the description's uniqueness requirement. -/
theorem description_after (P : Prop) (G : D → Prop) :
    Equivalent (fun F => Forward (assertion P, presupposing F G))
      (fun F => P → Unique F) := by
  intro F
  exact (middle_iff _).trans ⟨fun h p => (defined_iff G F).mp (h.2 p),
    fun h => ⟨Classical.em P, fun p => (defined_iff G F).mpr (h p)⟩⟩

/-- A following assertion leaves the description's uniqueness requirement intact. -/
theorem description_before (P : Prop) (G : D → Prop) :
    Equivalent (fun F => Forward (presupposing F G, assertion P)) Unique := by
  intro F
  exact (middle_iff _).trans ⟨fun h => (defined_iff G F).mp h.1,
    fun h => ⟨(defined_iff G F).mpr h, fun _ => Classical.em P⟩⟩

end PhilLib.Language.Projection
