import PhilLib.Science.Confirmation

/-!
# A likelihood argument from apparent design

The data describe an observed pattern. Competing causes are represented by
disjoint blocks of a finite sample space. All likelihoods are supplied.
-/

namespace PhilLib.Design

open Comparison Confirmation

/-- A block of equiprobable cases classified by presence of the pattern. -/
structure Block where
  yes : Nat
  no : Nat
  positive : 0 < yes + no

/-- The disjoint union of two alternative causes. -/
def pool (a b : Block) : Block :=
  ⟨a.yes + b.yes, a.no + b.no, by have := a.positive; omega⟩

/-- Likelihood advantage of the first hypothesis over the second. -/
def Beats (d a : Block) :=
  d.yes * (a.yes + a.no) > a.yes * (d.yes + d.no)

/-- The cross-product test compares hits and misses without division. -/
theorem odds (d a : Block) : Beats d a ↔ d.yes * a.no > a.yes * d.no := by
  unfold Beats
  rw [Nat.mul_add,Nat.mul_add,Nat.mul_comm a.yes d.yes]
  omega

/-- Beating each alternative separately suffices to beat their mixture,
with weights set by the numbers of cases. -/
theorem mix (d a b : Block) (ha : Beats d a) (hb : Beats d b) :
    Beats d (pool a b) := by
  apply (odds _ _).mpr
  change d.yes * (a.no + b.no) > (a.yes + b.yes) * d.no
  rw [Nat.mul_add, Nat.add_mul]
  exact Nat.add_lt_add ((odds _ _).mp ha) ((odds _ _).mp hb)

/-- The pooling result extends to any nonempty finite list of alternatives. -/
theorem mixtures (d a : Block) (as : List Block)
    (ha : Beats d a) (h : ∀ b, b ∈ as → Beats d b) :
    Beats d (as.foldr pool a) := by
  induction as with
  | nil => exact ha
  | cons b bs ih =>
    exact mix _ _ _ (h b (.head _)) (ih fun c e => h c (.tail _ e))

/-- Design and two rival explanations, with positive design likelihood. -/
structure Contest where
  design : Block
  first : Block
  second : Block
  possible : 0 < design.yes

/-- Design beats each specific rival. -/
def Each (m : Contest) :=
  Beats m.design m.first ∧ Beats m.design m.second

/-- Design beats the disjunction of the two rival hypotheses. -/
def Aggregate (m : Contest) := Beats m.design (pool m.first m.second)

/-- The actual evidential partition read as a confirmation table. -/
def table (m : Contest) : Table :=
  ⟨m.design.yes, m.design.no, (pool m.first m.second).yes, (pool m.first m.second).no,
    m.design.positive, (pool _ _).positive, Nat.lt_of_lt_of_le m.possible (Nat.le_add_right _ _)⟩

/-- Comparing with the entire complement recovers incremental confirmation
of design. -/
theorem evidence_iff : Equivalent Aggregate (fun m => Raises (table m)) :=
  fun m => (bayes_likelihood (table m)).symm

/-- One rival can predict the pattern better even as the pooled
alternative fares worse. -/
theorem rivals_strict : Strict Each Aggregate := by
  refine ⟨fun _ h => mix _ _ _ h.1 h.2,
    ⟨⟨⟨1,1,by decide⟩,⟨1,0,by decide⟩,⟨0,3,by decide⟩,by decide⟩,
      ?_, ?_⟩,
    ⟨⟨1,0,by decide⟩,⟨1,1,by decide⟩,⟨0,1,by decide⟩,by decide⟩, ?_⟩ <;>
      simp [Aggregate, Each, Beats, pool]

/-- Ranking design above every specific rival by likelihood need not
give a posterior majority. The alternative cases outnumber design. -/
theorem prior_matters :
    Separates Each (fun m => Probable (table m)) := by
  refine ⟨⟨⟨1,0,by decide⟩,⟨2,1,by decide⟩,⟨1,1,by decide⟩,by decide⟩,
    ?_, ?_⟩ <;> simp [Each, Beats, Probable, table, pool]

/-- Equal prior weights for design and its entire complement make a
likelihood advantage equivalent to a posterior majority. -/
theorem balanced_iff (m : Contest)
    (balanced : (table m).a + (table m).b = (table m).c + (table m).d) :
    Aggregate m ↔ Probable (table m) := by
  change Favors (table m) ↔ Probable (table m)
  unfold Favors Probable
  rw [balanced]
  exact Nat.mul_lt_mul_right (table m).rival

end PhilLib.Design
