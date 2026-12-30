import PhilLib.Mind.Supervenience
import PhilLib.Logic.Comparison

/-!
# Machine roles, realizer kinds and individual supervenience

The classification of states by mental kinds induces a partition. Exact
matching of partitions is weaker than identity of the properties themselves.
-/

namespace PhilLib.Machine

open Comparison
variable {S I O R M W D P : Type}

/-- A deterministic implementation, with inputs I, outputs O and a
projection from physical states S to abstract machine states R. -/
structure Implementation (S I O R : Type) where
  step : S → I → S
  output : S → I → O
  role : S → R
  next : R → I → R
  response : R → I → O
  transition : ∀ s i, role (step s i) = next (role s) i
  emission : ∀ s i, output s i = response (role s) i

/-- All output sequences on finite input lists. -/
def trace (a : Implementation S I O R) (s : S) : List I → List O
  | [] => []
  | i :: is => a.output s i :: trace a (a.step s i) is

/-- Implementation preserves the output behavior of equal roles for
every finite sequence of inputs. -/
theorem trace_role (a : Implementation S I O R) :
    Determines a.role (trace a) := by
  intro s t h
  funext xs
  induction xs generalizing s t with
  | nil => rfl
  | cons i is ih =>
    have e : a.role (a.step s i) = a.role (a.step t i) := by
      rw [a.transition, a.transition, h]
    simp only [trace, a.emission, h, ih _ _ e]

/-- Mental classification is fixed by role. -/
def Functional (a : Implementation S I O R) (mental : S → M) :=
  Determines a.role mental

/-- Mental agreement matches agreement of the chosen physical state types. -/
def TypeMatch (mental : S → M) :=
  ∀ x y, mental x = mental y ↔ x = y

/-- Distinct physical state types realize the same mental kind. -/
def Multiple (mental : S → M) :=
  ∃ x y, mental x = mental y ∧ x ≠ y

/-- Equal classifications recover the same physical state exactly in
the absence of multiple realization at this grain. -/
theorem type_iff : Equivalent (TypeMatch (S := S) (M := M)) (fun m => ¬ Multiple m) := by
  intro m
  refine ⟨fun h ⟨x,y,e,n⟩ => n ((h x y).mp e), fun h x y => ⟨?_, congrArg m⟩⟩
  exact fun e => Classical.byContradiction (fun n => h ⟨x,y,e,n⟩)

/-- Role determination is equivalent to a labeling of occupied roles. -/
theorem labels_iff (a : Implementation S I O R) :
    Equivalent (Functional (M := M) a) (fun m =>
      ∃ f : {r : R // ∃ s, a.role s = r} → M, ∀ s, f ⟨a.role s, s, rfl⟩ = m s) :=
  fun _ => Determines.iff_factor _ _

/-- A pair of distinct implementations of one role rules out exact
matching of the mental and physical partitions for any functional labeling. -/
theorem many (a : Implementation S I O R) (h : Multiple a.role) :
    Implies (Functional (M := M) a) Multiple := by
  rintro m f
  obtain ⟨x, y, e, n⟩ := h
  exact ⟨x, y, f x y e, n⟩

/-- The first bit is the abstract state. The second is a substrate label.
The next role stores the input while the output reports the old role. -/
def latch : Implementation (Bool × Bool) Bool Bool Bool where
  step s i := (i, s.2)
  output s _ := s.1
  role := Prod.fst
  next _ i := i
  response r _ := r
  transition _ _ := rfl
  emission _ _ := rfl

/-- Two substrates implement each state of the latch. -/
theorem latch_many : Multiple latch.role :=
  ⟨(false, true), (false, false), rfl, by decide⟩

/-- Functional classification and matching substrate types in the latch
each have realizations but no shared classification. -/
theorem latch_conflict :
    Conflict (Functional (M := Bool × Bool) latch) TypeMatch := by
  refine ⟨⟨fun s => (s.1, false), fun _ _ h => congrArg (fun v => (v, false)) h⟩,
    ⟨id, fun _ _ => Iff.rfl⟩, ?_⟩
  exact fun ⟨m, f, t⟩ => (type_iff m).mp t (many latch latch_many m f)

/-- Classifying by first bit implements a role. Classifying by substrate
instead allows multiple realization but violates the role test. -/
theorem latch_strict : Strict (Functional (M := Bool) latch) Multiple := by
  refine ⟨many latch latch_many, ⟨Prod.snd, ⟨(true,true), (false,true), rfl,
    by decide⟩, ?_⟩, latch.role, Determines.refl _⟩
  intro h
  exact (Ne.symm Bool.false_ne_true) (h (false,true) (false,false) rfl)

/-- The fixed labeling already guarantees strong supervenience of mental
values on physical states, even without the role constraint. -/
theorem functional_strong (a : Implementation S I O R) (state : W → D → S) :
    Implies (Functional (M := M) a) (fun m => Supervenience.Strong state
      (fun w x => m (state w x))) :=
  fun m _ _ _ e => congrArg m e

/-- Strong supervenience is strictly stronger than weak supervenience
when world labels can vary independently of physical profiles. -/
theorem strong_strict :
    Strict (fun p : (Bool → Bool × Bool → Bool) × (Bool → Bool × Bool → Bool) =>
      Supervenience.Strong p.1 p.2) (fun p => Supervenience.Weak p.1 p.2) := by
  obtain ⟨p, m, w, n⟩ := Supervenience.weak_not_strong
  exact ⟨fun _ h => Supervenience.weak_of_strong h, ⟨(p, m), w, n⟩,
    (p, p), fun _ _ e => e⟩

end PhilLib.Machine
