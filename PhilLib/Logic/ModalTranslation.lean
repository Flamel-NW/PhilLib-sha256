import PhilLib.Foundations.Translation
import PhilLib.Logic.ProofSystem

/-!
# Global modal consequence and changes of vocabulary

Local truth is evaluated at a world. Global truth holds throughout a model.
Uniform substitution evaluates each replacement in the original model, even
under a box. A fresh atom can be given an arbitrary interpretation.
-/

namespace PhilLib.Modal

open Semantics

variable {A B W : Type}

/-- A modal model on a fixed carrier, with its relation and atomic valuation. -/
structure Model (A W : Type) where
  access : Relation W
  valuation : A → Intension W

/-- Global truth of a formula, suitable for premises subject to necessitation. -/
def global (W : Type) : Satisfaction (Formula A) (Model A W) :=
  fun m p => Valid (eval m.access m.valuation p)

/-- Local truth at a designated world. -/
def localTruth (W : Type) : Satisfaction (Formula A) (Model A W × W) :=
  fun m p => eval m.1.access m.1.valuation p m.2

/-- Pointwise logical consequence entails global consequence on the same carrier. -/
theorem local_to_global {Γ : Theory (Formula A)} {p : Formula A}
    (h : Consequence (localTruth W) Γ p) : Consequence (global W) Γ p :=
  fun m hm w => h (m, w) (fun a ha => hm a ha w)

/-- The existing Hilbert calculus is sound with its extra axioms read globally. -/
theorem sound_global (A W : Type) :
    Sound (global (A := A) W) Provable :=
  fun _ _ proof m valid => sound proof m.access m.valuation valid

/-- A premise can be necessitated under the global reading. -/
theorem global_nec (W : Type) (p : Formula A) :
    Consequence (global W) (fun q => q = p) (.box p) :=
  sound_global A W _ _ (.nec (.ax rfl))

/-- A point satisfying an atom need not satisfy its box, even on a universal frame. -/
theorem local_nec_fails (a : A) :
    Countermodel (localTruth Bool) (fun q => q = .atom a) (.box (.atom a)) := by
  let m : Model A Bool := ⟨fun _ _ => True, fun _ w => w = true⟩
  refine ⟨(m, true), ?_, fun h => Bool.false_ne_true (h false trivial)⟩
  rintro _ rfl
  exact rfl

/-- Uniform, simultaneous replacement of atoms by target formulas. -/
def substitute (σ : A → Formula B) : Formula A → Formula B
  | .atom a => σ a
  | .bot => .bot
  | .imp p q => .imp (substitute σ p) (substitute σ q)
  | .box p => .box (substitute σ p)

/-- The induced source valuation assigns to each atom its replacement's truth set. -/
def reduct (σ : A → Formula B) (m : Model B W) : Model A W :=
  ⟨m.access, fun a => eval m.access m.valuation (σ a)⟩

/-- Substitution commutes with evaluation, including at successors of the current world. -/
theorem substitution (σ : A → Formula B) (m : Model B W) (p : Formula A) (w : W) :
    eval m.access m.valuation (substitute σ p) w ↔
      eval (reduct σ m).access (reduct σ m).valuation p w := by
  induction p generalizing w with
  | atom | bot => exact Iff.rfl
  | imp _ _ ih ik => exact imp_congr (ih w) (ik w)
  | box _ ih =>
    exact ⟨fun h u e => (ih u).mp (h u e), fun h u e => (ih u).mpr (h u e)⟩

/-- Uniform substitution gives a satisfaction-preserving change of language. -/
def translation (W : Type) (σ : A → Formula B) :
    Translation (global (A := A) W) (global (A := B) W) :=
  ⟨substitute σ, reduct σ, fun m p => ⟨fun h w => (substitution σ m p w).mp (h w),
    fun h w => (substitution σ m p w).mpr (h w)⟩⟩

/-- Add one fresh propositional letter, leaving every old letter distinct. -/
def fresh (A W : Type) : Translation (global (A := A) W) (global (A := Option A) W) :=
  translation W (fun a => .atom (some a))

/-- Adding a free letter cannot create a new consequence in the original language. -/
theorem fresh_conservative (W : Type) (Γ : Theory (Formula A)) :
    (fresh A W).Conservative Γ ((fresh A W).image Γ) := by
  apply Translation.conservative_image
  rintro ⟨r, v⟩
  exact ⟨⟨r, fun i => i.elim (fun _ => False) v⟩, rfl⟩

/-- Identifying two distinct atoms preserves satisfaction on reducts, yet
creates a new implication in the translated language. -/
theorem merging_not_conservative (W : Type) [Nonempty W] :
    ¬ (translation W (fun _ : Bool => Formula.atom ())).Conservative
      (fun _ => False) (fun _ => False) := by
  intro h
  have c := (h (.imp (.atom true) (.atom false))).mpr (fun _ _ _ p => p)
  obtain ⟨w⟩ := (inferInstance : Nonempty W)
  exact Bool.false_ne_true (c ⟨fun _ _ => False, fun b _ => b = true⟩
    (fun _ g => g.elim) w rfl)

/-- A map preserving atom values, mapping edges forward and lifting edges back. -/
structure BoundedMap {V : Type} (m : Model A W) (n : Model A V) (f : W → V) : Prop where
  atoms : ∀ a w, m.valuation a w ↔ n.valuation a (f w)
  forth : ∀ w u, m.access w u → n.access (f w) (f u)
  back : ∀ w v, n.access (f w) v → ∃ u, m.access w u ∧ f u = v

/-- A bounded map preserves and reflects local truth without requiring surjectivity. -/
theorem BoundedMap.local_iff {V : Type} {m : Model A W} {n : Model A V} {f : W → V}
    (h : BoundedMap m n f) (p : Formula A) (w : W) :
    eval m.access m.valuation p w ↔ eval n.access n.valuation p (f w) := by
  induction p generalizing w with
  | atom a => exact h.atoms a w
  | bot => exact Iff.rfl
  | imp _ _ ih ik => exact imp_congr (ih w) (ik w)
  | box _ ih =>
    constructor
    · intro box v e
      obtain ⟨u, hu, rfl⟩ := h.back _ _ e
      exact (ih u).mp (box u hu)
    · exact fun box u e => (ih u).mpr (box _ (h.forth _ _ e))

/-- Surjectivity lets a bounded map compare truth throughout both models. -/
theorem BoundedMap.global_iff {V : Type} {m : Model A W} {n : Model A V} {f : W → V}
    (h : BoundedMap m n f) (onto : ∀ v, ∃ w, f w = v) (p : Formula A) :
    global W m p ↔ global V n p := by
  constructor
  · intro a v
    obtain ⟨w, rfl⟩ := onto v
    exact (h.local_iff p w).mp (a w)
  · exact fun b w => (h.local_iff p w).mpr (b _)

end PhilLib.Modal
