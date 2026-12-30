import PhilLib.Logic.Comparison

/-!
# Theoretical terms, nonreference and reduction

An interpretation must realize all the constraints of a theory. Reference
is tested under a stipulated requirement of agreement across realizations.
-/

namespace PhilLib.FolkTheory

open Comparison
variable {N D : Type}

/-- Each assignment of a referent to every term is tested on the whole
theory. The replacement vocabulary picks out some possible referents. -/
structure Theory (N D : Type) where
  realizes : (N → D) → Prop
  recognized : D → Prop

/-- The constraints have a simultaneous realization. -/
def Successful (t : Theory N D) := ∃ f, t.realizes f

/-- At the given term, all realizations select the same object and at
least one realization exists. -/
def Denotes (n : N) (t : Theory N D) (d : D) :=
  Successful t ∧ ∀ f, t.realizes f → f n = d

/-- A determinate referent for a term. -/
def Refers (n : N) (t : Theory N D) := ∃ d, Denotes n t d

/-- Local identification with a kind in a successor theory. -/
def Reduced (n : N) (t : Theory N D) := ∃ d, Denotes n t d ∧ t.recognized d

/-- A strong eliminative diagnosis of a failed descriptive theory. -/
def Failed (t : Theory N D) := ¬ Successful t

/-- A local test for reference uses agreement between any two assignments. -/
theorem refers_iff (n : N) :
    Equivalent (Refers (D := D) n) (fun t => Successful t ∧
      ∀ f g, t.realizes f → t.realizes g → f n = g n) := by
  intro t
  constructor
  · rintro ⟨d, h, k⟩
    exact ⟨h, fun f g a b => (k f a).trans (k g b).symm⟩
  · rintro ⟨⟨f,h⟩,k⟩
    exact ⟨f n, ⟨f,h⟩, fun g b => k g f b h⟩

/-- For a nonempty vocabulary, reference of all terms is exactly for the theory to have one
realization. Partial agreement need not fix the whole interpretation. -/
theorem uniqueness [Nonempty N] :
    Equivalent (fun t : Theory N D => ∀ n, Refers n t)
      (fun t => Successful t ∧ ∀ f g, t.realizes f → t.realizes g → f = g)
    := by
  intro t
  constructor
  · intro h
    have h₀ : Nonempty N := by
      exact inferInstance
    obtain ⟨n⟩ := h₀
    exact ⟨((refers_iff n t).mp (h n)).1, fun f g a b => funext fun m =>
      ((refers_iff m t).mp (h m)).2 f g a b⟩
  · rintro ⟨h,k⟩ n
    exact (refers_iff n t).mpr ⟨h, fun f g a b => congrFun (k f g a b) n⟩

/-- A uniquely fixed referent, with recognition of that kind left open. -/
def fixed (recognized : Prop) : Theory Unit Bool :=
  ⟨fun f => f () = true, fun _ => recognized⟩

/-- A successful redescription can preserve a term. -/
theorem fixed_denotes (p : Prop) : Denotes () (fixed p) true :=
  ⟨⟨fun _ => true, rfl⟩, fun _ h => h⟩

/-- Failure to identify a successor kind is insufficient for nonreference. -/
theorem reduction_strict :
    Strict (Reduced (D := Bool) ()) (Refers ()) :=
  ⟨fun _ ⟨d,h,_⟩ => ⟨d,h⟩, ⟨fixed False, ⟨true, fixed_denotes False⟩,
      fun ⟨_,_,e⟩ => e⟩, fixed True, true, fixed_denotes True, trivial⟩

/-- Inconsistent constraints eliminate reference. Multiple realizations
may also defeat the uniqueness criterion without inconsistency. -/
theorem failure_strict :
    Strict (Failed (N := Unit) (D := Bool)) (fun t => ¬ Refers () t) := by
  refine ⟨fun _ h ⟨_,f,_⟩ => h f, ⟨⟨fun _ => True, fun _ => True⟩, ?_,
    fun n => n ⟨fun _ => false, trivial⟩⟩, ⟨fun _ => False, fun _ => False⟩,
    fun ⟨_,e⟩ => e⟩
  intro h
  exact (Ne.symm Bool.false_ne_true) (((refers_iff () _).mp h).2 (fun _ => true) (fun _ => false)
    trivial trivial)

/-- A failed theory and a local reduction cannot coincide. -/
theorem reduction_conflict :
    Conflict (Failed (N := Unit) (D := Bool)) (Reduced ()) :=
  ⟨failure_strict.witness, reduction_strict.witness,
    fun ⟨t,f,r⟩ => failure_strict.forward t f (reduction_strict.forward t r)⟩

end PhilLib.FolkTheory
