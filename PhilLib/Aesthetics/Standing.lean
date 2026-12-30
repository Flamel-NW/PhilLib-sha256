import PhilLib.Aesthetics.Art
import PhilLib.Aesthetics.Judgment

/-!
# Whose intention or verdict counts?
A bare intention to exhibit an object and a standing to make that decision
can come apart. On the critical side a proposed standard can privilege a
subpanel selected on independent grounds.
-/

namespace PhilLib.Art
open Comparison

variable {W P M : Type}

/-- Unpack the intentional component of an archive. The person whose plan
matters need not be an artworld representative. -/
structure Provenance (a : Archive W P M) where
  plans : P → W → M → Prop
  title : P → W → Prop
  records : ∀ w m, a.intended w m ↔ ∃ p, plans p w m

/-- Only a person with standing can extend the historical chain. -/
def screened (a : Archive W P M) (s : Provenance a) : Archive W P M :=
  { a with intended := fun w m => ∃ p, s.title p w ∧ s.plans p w m }

/-- Forgetting who held the rights preserves historical classification. -/
theorem forget (a : Archive W P M) (s : Provenance a) :
    Implies (Historical (screened a s)) (Historical a) := by
  intro w h
  induction h with
  | first k => exact .first k
  | @later u v _ step ih =>
    obtain ⟨e,m,b,p,_,c⟩ := step
    exact .later ih ⟨e,m,b,(s.records _ _).mpr ⟨p,c⟩⟩

/-- The two histories coincide exactly when every unfiltered continuation
of the screened lineage already belongs to that lineage. Alternative
eligible precedents can therefore make a rejected link redundant. -/
theorem preservation_iff (a : Archive W P M) :
    Equivalent (fun s => Equivalent (Historical (screened a s)) (Historical a))
      (fun s => Closed a (Historical (screened a s))) := by
  intro s
  constructor
  · intro h
    exact ⟨fun _ b => .first b,fun u v p e => (h v).mpr (.later ((h u).mp p) e)⟩
  · exact fun h w => ⟨forget a s w, fun b => (least_iff a w).mp b _ h⟩

/-- A first work and an object that a stranger intends to exhibit in the same way. -/
def loan : Archive Bool Unit Unit :=
  ⟨fun _ => True,fun _ => False,fun _ _ => False, fun b => if b then 1 else 0,
   fun b => b = false,fun _ _ => True, fun b _ => b = true⟩

/-- The stranger has no proprietary right over the second object. -/
def visitor : Provenance loan :=
  ⟨fun _ b _ => b = true,fun _ _ => False,
    fun _ _ => ⟨fun b => ⟨(),b⟩, fun ⟨_,b⟩ => b⟩⟩

/-- Fixing the precedents and mode of regard, the standing test excludes a stranger's plan. -/
theorem standing_strict : Strict (Historical (screened loan visitor)) (Historical loan) := by
  refine ⟨forget _ _, ⟨true,.later (.first (w := false) rfl) ⟨by decide,(),trivial,rfl⟩,?_⟩,
    false, .first rfl⟩
  intro h
  cases h with
  | first b => cases b
  | later _ e =>
    obtain ⟨_,_,_,_,bad,_⟩ := e
    exact bad

end PhilLib.Art

namespace PhilLib.Taste
open Comparison
variable {J V : Type}

/-- Consensus of an independently specified set of critics. -/
def Among (qualified : J → Prop) (v : J → V) :=
  ∀ i j, qualified i → qualified j → v i = v j

/-- A qualified critic anchors the verdict. This assumption prevents
empty panels from trivially supporting every standard. -/
theorem anchor_iff {q : J → Prop} (i : J) (a : q i) :
    Equivalent (Among (V := V) q) (fun v => ∀ j, q j → v j = v i) :=
  fun _ => ⟨fun h _ b => h _ _ b a,fun h j k b c => (h j b).trans (h k c).symm⟩

/-- The two selected critics can agree while the third observer dissents. -/
theorem qualified_strict : Strict (Agrees (J := Fin 3) (V := Bool))
    (Among (fun i => i.val < 2)) := by
  refine ⟨fun _ h i j _ _ => h i j, ⟨fun i => decide (i.val < 2),?_,fun h => ?_⟩,
    fun _ => true,fun _ _ => rfl⟩
  · intro i j a b
    simp [a,b]
  · exact Bool.false_ne_true (h 2 0)

end PhilLib.Taste
