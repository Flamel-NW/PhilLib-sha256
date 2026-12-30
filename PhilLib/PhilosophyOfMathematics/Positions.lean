import PhilLib.Logic.Comparison

/-!
# Arithmetic positions in simply infinite systems

Start from a base element and an injective operation whose range omits
that base. Full induction removes disconnected components. The coordinate
used to compare presentations counts steps from the base, beginning at zero.
-/

namespace PhilLib.Positions
open Comparison
variable {A B V : Type}

/-- A pointed successor system with the separation axioms. -/
structure System (A : Type) where
  base : A
  next : A → A
  fresh : ∀ x, next x ≠ base
  cancel : ∀ x y, next x = next y → x = y

/-- The position reached in a given number of steps. -/
def atStep (s : System A) : Nat → A
  | 0 => s.base
  | n+1 => s.next (atStep s n)

/-- The base generates every point under finite iteration. -/
def Generated (s : System A) := ∀ x, ∃ n, atStep s n = x

/-- Every closed property of the base holds throughout the system. -/
def Induction (s : System A) :=
  ∀ p : A → Prop, p s.base → (∀ x, p x → p (s.next x)) → ∀ x, p x

/-- Full induction is equivalent to generation. -/
theorem induction_iff : Equivalent (Induction (A := A)) Generated := by
  intro s
  constructor
  · exact fun h => h (fun x => ∃ n, atStep s n = x) ⟨0,rfl⟩
      (fun _ ⟨n,e⟩ => ⟨n+1,congrArg s.next e⟩)
  · intro h p b f x
    obtain ⟨n,rfl⟩ := h x
    induction n with
    | zero => exact b
    | succ n ih => exact f _ ih

/-- Distinct iteration counts reach distinct points even before imposing induction. -/
theorem distinct (s : System A) {n m : Nat} (e : atStep s n = atStep s m) : n = m := by
  induction n generalizing m with
  | zero =>
    cases m with
    | zero => rfl
    | succ m => exact (s.fresh _ e.symm).elim
  | succ n ih =>
    cases m with
    | zero => exact (s.fresh _ e).elim
    | succ m => exact congrArg Nat.succ (ih (s.cancel _ _ e))

/-- A presentation of the intended generated structure. -/
abbrev Presentation (A : Type) := {s : System A // Generated s}

/-- The coordinate of a point in a presentation. -/
noncomputable def index (s : Presentation A) (x : A) := Classical.choose (s.property x)

/-- The selected coordinate represents its point. -/
theorem located (s : Presentation A) (x : A) : atStep s.val (index s x) = x :=
  Classical.choose_spec (s.property x)

/-- Coordinate selection recovers the original iteration count. -/
theorem counted (s : Presentation A) (n : Nat) : index s (atStep s.val n) = n :=
  distinct _ (located _ _)

/-- Transport between presentations preserves the number of steps. -/
noncomputable def transport (s : Presentation A) (t : Presentation B) (x : A) :=
  atStep t.val (index s x)

/-- Base and successor preservation. -/
def Preserves (s : Presentation A) (t : Presentation B) (f : A → B) :=
  f s.val.base = t.val.base ∧ ∀ x, f (s.val.next x) = t.val.next (f x)

/-- Transport carries each term to the corresponding term. -/
theorem terms (s : Presentation A) (t : Presentation B) (n : Nat) :
    transport s t (atStep s.val n) = atStep t.val n := by
  unfold transport
  rw [counted]

/-- All presentations are isomorphic. Transport back is an inverse. -/
theorem inverse (s : Presentation A) (t : Presentation B) (x : A) :
    transport t s (transport s t x) = x :=
  (terms t s _).trans (located s x)

/-- The isomorphism is unique even among all structure-preserving functions. -/
theorem categorical (s : Presentation A) (t : Presentation B) :
    Equivalent (Preserves s t) (fun f => f = transport s t) := by
  intro f
  constructor
  · intro h
    funext x
    obtain ⟨n,rfl⟩ := s.property x
    rw [terms]
    induction n with
    | zero => exact h.1
    | succ n ih => exact (h.2 _).trans (congrArg t.val.next ih)
  · rintro rfl
    refine ⟨terms s t 0,?_⟩
    intro x
    obtain ⟨n,rfl⟩ := s.property x
    rw [terms]
    exact terms s t (n+1)

/-- A pair of valuations is invariant under isomorphism if and only if
it gives the same answers to corresponding numeral terms. -/
theorem invariant_iff (s : Presentation A) (t : Presentation B) :
    Equivalent (fun p : (A → V) × (B → V) =>
      ∀ f, Preserves s t f → ∀ x, p.1 x = p.2 (f x))
      (fun p => ∀ n, p.1 (atStep s.val n) = p.2 (atStep t.val n)) := by
  intro p
  constructor
  · intro h n
    rw [← terms s t n]
    exact h _ ((categorical _ _ _).mpr rfl) _
  · intro h f g x
    rw [(categorical _ _ _).mp g]
    obtain ⟨n,rfl⟩ := s.property x
    rw [terms]
    exact h n

/-- Distinct tags for different set-theoretic implementations of the same numeral. -/
abbrev Code := Bool × Nat

/-- Literal identity across implementations implies identity of position
but imposes an extra requirement on the tags. -/
theorem codes_strict :
    Strict (fun p : Code × Code => p.1 = p.2) (fun p => p.1.2 = p.2.2) :=
  ⟨fun _ e => congrArg Prod.snd e,
    ⟨((true,0),(false,0)),rfl,fun e => Bool.false_ne_true (congrArg Prod.fst e.symm)⟩,
    ((true,0),(true,0)),rfl⟩

end PhilLib.Positions
