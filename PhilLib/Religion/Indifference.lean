import PhilLib.Religion.Design
import PhilLib.Religion.Evil

/-!
# A specific rival and the full complement

Draper's indifference hypothesis entails the denial of theism. This leaves
open whether other alternatives could change the aggregate comparison.
The model tracks the direction of a likelihood advantage, without a
threshold for the size of the advantage.
-/

namespace PhilLib.Evil
open Comparison Design Confirmation

/-- Three disjoint blocks, each with positive mass. The observation is
possible under theism, so no logical incompatibility is built in. -/
structure Alternatives where
  theism : Block
  indifferent : Block
  residual : Block
  possible : 0 < theism.yes

/-- The original table pools all alternatives to theism. -/
def pooled (m : Alternatives) : Table :=
  Design.table ⟨m.theism,m.indifferent,m.residual,m.possible⟩

/-- The observation favors indifference over theism. -/
def Specific (m : Alternatives) := Beats m.indifferent m.theism

/-- Both blocks of alternatives beat theism individually. -/
def BothRivals (m : Alternatives) := Specific m ∧ Beats m.residual m.theism

/-- Collecting the two rivals reproduces the complemented likelihood test. -/
theorem pooled_iff :
    Equivalent (fun m => Against (pooled m))
      (fun m => Beats (pool m.indifferent m.residual) m.theism) :=
  fun _ => Iff.rfl

/-- Pointwise dominance of theism by both rivals suffices. -/
theorem both_against : Implies BothRivals (fun m => Against (pooled m)) := by
  rintro m ⟨a,b⟩
  apply (pooled_iff m).mpr
  apply (odds _ _).mpr
  change (m.indifferent.yes + m.residual.yes) * m.theism.no >
    m.theism.yes * (m.indifferent.no + m.residual.no)
  rw [Nat.add_mul,Nat.mul_add]
  exact Nat.add_lt_add ((odds _ _).mp a) ((odds _ _).mp b)

/-- A residual block neutral between observing and not observing relative
to theism makes the sign of the specific advantage decisive. -/
def Neutral (m : Alternatives) :=
  m.residual.yes * m.theism.no = m.theism.yes * m.residual.no

/-- Under neutrality the two likelihood questions have identical verdicts. -/
theorem neutral_iff :
    Equivalent (restrict Neutral Specific) (restrict Neutral (fun m => Against (pooled m))) := by
  rintro ⟨m,h⟩
  change Beats m.indifferent m.theism ↔ Against (pooled m)
  change Beats m.indifferent m.theism ↔ Beats (pool m.indifferent m.residual) m.theism
  rw [odds,odds]
  dsimp [pool]
  rw [Nat.add_mul,Nat.mul_add,show m.residual.yes * m.theism.no = _ from h]
  omega

/-- Theism gives equal weight to observation and nonobservation. The two
competitors independently favor or disfavor the observation. -/
def contest (i r : Bool) : Alternatives :=
  ⟨⟨1,1,by decide⟩,
    if i then ⟨2,1,by decide⟩ else ⟨1,2,by decide⟩,
    if r then ⟨4,1,by decide⟩ else ⟨1,4,by decide⟩,
    by decide⟩

/-- Every combination of the two verdicts is realized with all cells positive. -/
theorem contest_iff (i r : Bool) :
    (Specific (contest i r) ↔ i = true) ∧ (Against (pooled (contest i r)) ↔ r = true) := by
  cases i <;> cases r <;>
    simp [Specific,contest,Against,pooled,Design.table,pool,Beats,Favors,complement]

/-- The comparison with indifference and incremental disconfirmation
of theism are independent on this three-block space. -/
theorem rival_independent :
    Independent Specific (fun m => Against (pooled m)) := by
  have a (i r) := (contest_iff i r).1
  have b (i r) := (contest_iff i r).2
  exact ⟨⟨⟨contest true false,(a _ _).mpr rfl,fun h => Bool.false_ne_true ((b _ _).mp h)⟩,
    ⟨contest false true,(b _ _).mpr rfl,fun h => Bool.false_ne_true ((a _ _).mp h)⟩⟩,
    ⟨contest true true,(a _ _).mpr rfl,(b _ _).mpr rfl⟩,
    contest false false,fun h => Bool.false_ne_true ((a _ _).mp h),
    fun h => Bool.false_ne_true ((b _ _).mp h)⟩

end PhilLib.Evil
