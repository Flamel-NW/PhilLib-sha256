import PhilLib.Language.FixedPointTruth

/-! # Groundedness, uniqueness and the choice of truth values -/

namespace PhilLib.Language.FixedPointTruth
open ManyValued Comparison
variable {A N : Type}

/-- Fixed points in the consistent, three-valued part of the support space. -/
def ConsistentFix (s : Scheme A N) (v : N → Value) :=
  Transparent s v ∧ ∀ i, NoGlut (v i)

/-- Uniqueness refers only to consistent fixed points. Existence follows
from the least fixed point construction. -/
def UniqueConsistent (s : Scheme A N) := ∀ v, ConsistentFix s v → v = least s

/-- No new support can be added consistently to a grounded name. -/
theorem fixed_on_grounded {s : Scheme A N} {v : N → Value} (h : ConsistentFix s v)
    {i : N} (a : Grounded s i) : v i = least s i := by
  obtain ⟨p,n⟩ := least_refines s h.1 i
  apply equal_value
  · refine ⟨fun e => ?_,p⟩
    exact a.elim id fun b => (h.2 i ⟨e,n b⟩).elim
  · refine ⟨fun e => ?_,n⟩
    exact a.elim (fun b => (h.2 i ⟨p b,e⟩).elim) id

/-- If every name is grounded then the consistent fixed point is unique. -/
theorem grounded_unique :
    Implies (fun s : Scheme A N => ∀ i, Grounded s i) UniqueConsistent :=
  fun _ a _ h => funext fun i => fixed_on_grounded h (a i)

/-- A language with just one self-denying name. -/
def denial : Scheme Unit Unit := ⟨fun _ => True,fun _ => .neg (says ())⟩

/-- The self-denying assignment is transparent exactly when it assigns
a gap or a glut. -/
theorem denial_iff :
    Equivalent (Transparent denial)
      (fun v => Truth.Gap (v ()) ∨ Truth.Glut (v ())) := by
  intro v
  exact ⟨fun h => (Truth.solutions _).mp (h ()),
    fun h => by rintro ⟨⟩; exact (Truth.solutions _).mpr h⟩

/-- Transparency alone allows an inconsistent solution to the liar. -/
theorem consistent_strict : Strict (ConsistentFix denial) (Transparent denial) :=
  ⟨fun _ h => h.1, ⟨fun _ => ⟨True,True⟩,(denial_iff _).mpr (.inr ⟨trivial,trivial⟩),
    fun h => h.2 () ⟨trivial,trivial⟩⟩,
    ⟨least denial,transparent_least _,consistent_least _⟩⟩

/-- With consistency required, the only solution assigns a gap. -/
theorem denial_unique : UniqueConsistent denial := by
  intro v h
  have gap := (Truth.k3_iff (v ())).mp ⟨h.1 (),h.2 ()⟩
  have other := liar_gap denial (i := ()) rfl
  funext i
  cases i
  exact equal_value (iff_of_false gap.1 other.1) (iff_of_false gap.2 other.2)

/-- Uniqueness cannot guarantee groundedness. A true ground letter realizes
the stronger test and the liar supplies the counterexample. -/
theorem grounding_strict :
    Strict (fun s : Scheme Unit Unit => ∀ i, Grounded s i) UniqueConsistent := by
  refine ⟨grounded_unique,⟨denial,denial_unique,?_⟩,
    ⟨⟨fun _ => True,fun _ => .atom (.inl ())⟩,?_⟩⟩
  · intro h
    have gap := liar_gap denial (i := ()) rfl
    exact (h ()).elim gap.1 gap.2
  · intro i
    exact (grounded_iff _ i).mpr ⟨1,.inl trivial⟩

end PhilLib.Language.FixedPointTruth
