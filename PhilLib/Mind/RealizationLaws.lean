import PhilLib.Mind.Identity
import PhilLib.Logic.Background

/-!
# Realizers under fixed laws

Each row is a possible occurrence under the stipulated laws. The row may
represent a subject in a world at a time. The map to structure types
controls which rows can be compared. Possibility itself is an input.
-/

namespace PhilLib.MindBody
open Comparison
variable {D K S : Type}

/-- A single physical type tracks the mental type both ways throughout
each occupied class in which the mental type occurs. -/
def LocalLaws (m : Inventory D K) (kind : D → S) :=
  ∀ x p, m.mental p → m.has x p →
    ∃ q, m.physical q ∧ ∀ y, kind y = kind x → (m.has y q ↔ m.has y p)

/-- A realizing property need only suffice within the structure type.
Different instances in the same class may receive different witnesses. -/
def LocalRealized (m : Inventory D K) (kind : D → S) :=
  ∀ x p, m.mental p → m.has x p →
    ∃ q, m.physical q ∧ m.has x q ∧ ∀ y, kind y = kind x → m.has y q → m.has y p

/-- Any biconditional supplies a sufficient physical state at each occurrence. -/
theorem laws_realize (kind : D → S) :
    Implies (fun m : Inventory D K => LocalLaws m kind) (fun m => LocalRealized m kind) := by
  intro m h x p a b
  obtain ⟨q,c,k⟩ := h x p a b
  exact ⟨q,c,(k x rfl).mpr b,fun y e => (k y e).mp⟩

/-- The physical vocabulary contains a representative for each inhabited
union of physical properties. The union need not be finitely definable. -/
def Disjunctive (m : Inventory D K) :=
  ∀ f : K → Prop, (∃ q, f q) → (∀ q, f q → m.physical q) →
    ∃ r, m.physical r ∧ ∀ x, m.has x r ↔ ∃ q, f q ∧ m.has x q

/-- The union of every physical kind sufficient within the class covers
exactly the mental instances there. This is an extensional result with
no guarantee that the disjunction is a natural or explanatory kind. -/
theorem disjunctive_iff (kind : D → S) :
    Equivalent (restrict (Disjunctive (D := D) (K := K)) (fun m => LocalLaws m kind))
      (restrict Disjunctive (fun m => LocalRealized m kind)) := by
  rintro ⟨m,d⟩
  refine ⟨laws_realize kind m,?_⟩
  intro h x p a b
  let f (q : K) := m.physical q ∧ ∀ y, kind y = kind x → m.has y q → m.has y p
  obtain ⟨q,c,_,k⟩ := h x p a b
  obtain ⟨r,g,e⟩ := d f ⟨q,c,k⟩ (fun _ t => t.1)
  refine ⟨r,g,fun y u => (e y).trans ⟨?_,?_⟩⟩
  · rintro ⟨_,v,w⟩
    exact v.2 y u w
  · intro v
    obtain ⟨s,l,t,j⟩ := h y p a v
    exact ⟨s,⟨l,fun z w => j z (w.trans u.symm)⟩,t⟩

/-- With all occurrences in one class, local sufficiency is the old test. -/
theorem single_iff :
    Equivalent (fun m : Inventory D K => LocalRealized m (fun _ => ())) Realized :=
  fun _ => ⟨fun h x p a b => by
    obtain ⟨q,c,d,e⟩ := h x p a b
    exact ⟨q,c,d,fun y => e y rfl⟩,
    fun h x p a b => by
      obtain ⟨q,c,d,e⟩ := h x p a b
      exact ⟨q,c,d,fun y _ => e y⟩⟩

/-- Refining the structure types preserves every local biconditional. -/
theorem refine_laws {T : Type} {coarse : D → S} {fine : D → T}
    (h : Determines fine coarse) :
    Implies (fun m : Inventory D K => LocalLaws m coarse) (fun m => LocalLaws m fine) := by
  intro m a x p b c
  obtain ⟨q,d,e⟩ := a x p b c
  exact ⟨q,d,fun y k => e y (h y x k)⟩

/-- Even a local sufficient condition must have the same bearer. -/
theorem local_token (kind : D → S) :
    Implies (fun m : Inventory D K => LocalRealized m kind) Token := by
  rintro m h x ⟨p,a,b⟩
  obtain ⟨q,c,d,_⟩ := h x p a b
  exact m.carrier x q d c

/-- A type is available for each of two substrates, but there is no
additional disjunctive physical type in the vocabulary. -/
def splitKinds : Inventory Bool (Option Bool) where
  mental p := p = none
  physical p := ∃ b, p = some b
  has x p := p = none ∨ p = some x
  material _ := True
  carrier _ _ _ _ := trivial

/-- Every occurrence has a sufficient physical kind on this inventory. -/
theorem split_realized : Realized splitKinds :=
  fun x _ h _ => ⟨some x,⟨x,rfl⟩,.inr rfl,fun _ _ => .inl h⟩

/-- No single physical type covers both occurrences. -/
theorem no_uniform : ¬ LocalLaws splitKinds (fun _ => ()) := by
  intro h
  obtain ⟨_,⟨b,rfl⟩,k⟩ := h false none rfl (.inl rfl)
  have e := (k (!b) rfl).mpr (.inl rfl)
  cases b <;> simp [splitKinds] at e

/-- Adding the reverse direction excludes some cases of multiple realization. -/
theorem law_strict :
    Strict (fun m : Inventory Bool (Option Bool) => LocalLaws m (fun _ => ())) Realized := by
  refine ⟨?_,⟨splitKinds,split_realized,no_uniform⟩,⟨fun _ _ => True,fun p => p = none,fun q => q = some true,fun _ => True,
      fun _ _ _ _ => trivial⟩,?_⟩
  · exact fun m h => (single_iff m).mp (laws_realize _ m h)
  · exact fun _ _ _ _ => ⟨some true,rfl,fun _ _ => Iff.rfl⟩

/-- The two physical rows of the duplicate model agree physically and
disagree mentally. Refining the classes separates the rows. -/
theorem local_strict :
    Strict (Realized (D := Bool) (K := Bool)) (fun m => LocalRealized m id) := by
  refine ⟨?_,⟨duplicates,?_,fun h => duplicate_gap.2 (realization_determines _ h)⟩,
    common,identity_realized _ common_identity.1⟩
  · intro m h x p a b
    obtain ⟨q,c,d,e⟩ := h x p a b
    exact ⟨q,c,d,fun y _ => e y⟩
  · intro x p _ b
    exact ⟨true,rfl,.inl rfl,fun y h _ => (show y = x from h).symm ▸ b⟩

end PhilLib.MindBody
