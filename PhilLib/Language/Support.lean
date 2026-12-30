import PhilLib.Language.Descriptions
import PhilLib.Language.Truth
import PhilLib.Language.Vagueness
import PhilLib.Logic.Determination

/-!
# What two bits of semantic support can express

Presupposition failure and disagreement between precisifications can produce
the same support value as a gap solution of the liar equation. These are
comparisons of values, with no claim about the causes of indeterminacy.
The final theorem tests whether the supports of two parts suffice to compute
supertruth of their disjunction.
-/

namespace PhilLib.SemanticSupport

open Comparison Language ManyValued Truth Vagueness

variable {W D : Type}

/-- Forget the proof of consistency while preserving positive and negative support. -/
def encode (p : PartialTruth) : Value := ⟨p.positive, p.negative⟩

/-- The gap test is exactly the failure of exhaustiveness. -/
theorem gap_iff : Equivalent Gap (fun v => ¬ NoGap v) :=
  fun _ => ⟨fun g h => h.elim g.1 g.2, fun h => ⟨fun p => h (.inl p), fun n => h (.inr n)⟩⟩

/-- A failed uniqueness presupposition produces exactly the gap value. -/
theorem presupposition_gap (G : D → Prop) :
    Equivalent (fun F => Gap (encode (presupposing F G))) (fun F => ¬ Unique F) :=
  fun F => (gap_iff _).trans (not_congr (defined_iff G F))

/-- In a consistent support semantics, being fixed by negation amounts to a gap. -/
theorem consistent_fixed {X : Type} (s : X → Value) (h : ∀ x, Allows .k3 (s x)) :
    Equivalent (fun x => Liar (s x)) (fun x => Gap (s x)) :=
  fun x => ⟨fun l => (k3_iff _).mp ⟨l, h x⟩, fun g => ((k3_iff _).mpr g).1⟩

/-- Under the partial interpretation, failure of unique existence characterizes
support values fixed by negation. -/
theorem description_fixed (G : D → Prop) :
    Equivalent (fun F => Liar (encode (presupposing F G))) (fun F => ¬ Unique F) :=
  (consistent_fixed (fun F => encode (presupposing F G)) (fun F => (presupposing F G).disjoint)).trans
    (presupposition_gap G)

/-- With a nonempty space of precisifications, borderline cases give exactly
the negation-fixed supports. On the empty space even a glut would pass the test. -/
theorem borderline_fixed [Nonempty W] :
    Equivalent (Borderline (W := W)) (fun p => Liar (support p)) :=
  borderline_iff.trans ((consistent_fixed support consistent).trans (gap_iff.pullback support)).symm

/-- The input available to a truth function that sees only the two support values. -/
def parts (pq : Intension W × Intension W) := (support pq.1, support pq.2)

/-- A proposition and its negation have equal support exactly in the fixed-point case. -/
theorem negated_support :
    Equivalent (fun p : Intension W => support (fun w => ¬ p w) = support p)
      (fun p => Liar (support p)) := by
  intro p
  have swap : support (fun w => ¬ p w) = (support p).negate := by
    classical
    simp [support, Value.negate, Valid]
  exact Iff.of_eq (congrArg (fun v => v = support p) swap)

/-- Replacing a borderline second disjunct with its negation leaves the support
inputs unchanged but can turn a non-supertrue disjunction into a supertrue one. -/
theorem loses_disjunction {p : Intension W} (h : Borderline p) :
    ¬ Determines (parts (W := W)) SuperOr := by
  obtain ⟨⟨u, hu⟩, ⟨v, hv⟩⟩ := h
  letI : Nonempty W := ⟨u⟩
  have eq := (negated_support p).mpr ((borderline_fixed p).mp ⟨⟨u, hu⟩, ⟨v, hv⟩⟩)
  have same : parts (p, fun w => ¬ p w) = parts (p, p) := congrArg (Prod.mk (support p)) eq
  exact Determines.refute_verdict (x := (p, fun w => ¬ p w)) (y := (p, p))
    same (super_em p) (fun both => (both v).elim hv hv)

/-- A support-based truth function for supertruth of arbitrary disjunctions
exists exactly when there is at most one precisification. -/
theorem truth_functional_iff :
    Determines (parts (W := W)) SuperOr ↔ Subsingleton W := by
  constructor
  · intro det
    refine ⟨fun u v => Classical.byContradiction fun ne => ?_⟩
    exact loses_disjunction (p := fun w => w = v) ⟨⟨v, rfl⟩, ⟨u, ne⟩⟩ det
  · intro small
    have recover (p q : Intension W) (h : support p = support q) : p = q := by
      have eq : Valid p = Valid q := congrArg Value.pos h
      funext w
      apply propext
      exact ⟨fun hp => Eq.mp eq (fun v => (small.allEq w v) ▸ hp) w,
        fun hq => Eq.mpr eq (fun v => (small.allEq w v) ▸ hq) w⟩
    intro pq rs h
    have eq : pq = rs := Prod.ext (recover _ _ (congrArg Prod.fst h))
      (recover _ _ (congrArg Prod.snd h))
    exact congrArg SuperOr eq

end PhilLib.SemanticSupport
