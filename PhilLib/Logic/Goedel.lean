import PhilLib.Foundations.Translation
import PhilLib.Logic.Intuitionistic
import PhilLib.Logic.ProofSystem

/-!
# The Gödel–McKinsey–Tarski translation

Work on the same reflexive transitive relation throughout. Arbitrary modal
valuations become persistent after boxing each letter. The result compares
semantic consequence with premises at a designated world.
-/

namespace PhilLib.IPC

open Semantics Comparison

variable {W A : Type} {r : Base W}

/-- Classical conjunction in the implication and falsity basis. -/
def meet (p q : Modal.Formula A) : Modal.Formula A :=
  .imp (.imp p (.imp q .bot)) .bot

/-- Classical disjunction in the implication and falsity basis. -/
def join (p q : Modal.Formula A) : Modal.Formula A :=
  .imp (.imp p .bot) q

/-- Box each atom and implication. Conjunction and disjunction remain local. -/
def goedel : Formula A → Modal.Formula A
  | .atom a => .box (.atom a)
  | .bot => .bot
  | .conj p q => meet (goedel p) (goedel q)
  | .disj p q => join (goedel p) (goedel q)
  | .imp p q => .box (.imp (goedel p) (goedel q))

/-- The persistent part of an arbitrary modal valuation. -/
def interior (s : Base W) (v : A → Intension W) : Valuation s A :=
  ⟨fun a => Box s.val (v a), fun _ _ _ e h _ f => h _ (s.property.trans _ _ _ e f)⟩

/-- Forgetting the persistence proof and boxing the atoms recovers the valuation. -/
theorem interior_atom (v : Valuation r A) : interior r v.atom = v := by
  have eq : (interior r v.atom).atom = v.atom := by
    funext a w
    exact propext ⟨fun h => h w (r.property.refl w),
      fun h u e => v.persists a w u e h⟩
  generalize interior r v.atom = u at eq ⊢
  cases u
  cases v
  exact Valuation.mk.injEq .. |>.mpr eq

/-- Truth of the translated formula agrees with forcing at every stage. -/
theorem goedel_truth (s : Base W) (v : A → Intension W) (p : Formula A) (w : W) :
    Modal.eval s.val v (goedel p) w ↔ forces (interior s v) p w := by
  induction p generalizing w with
  | atom | bot => exact Iff.rfl
  | conj p q ih ik =>
    simp only [goedel, meet, Modal.eval, forces, ih, ik]
    exact ⟨fun h => ⟨Classical.byContradiction fun n => h fun a _ => n a,
      Classical.byContradiction fun n => h fun _ b => n b⟩, fun h n => n h.1 h.2⟩
  | disj p q ih ik =>
    simp only [goedel, join, Modal.eval, forces, ih, ik]
    exact ⟨fun h => (Classical.em _).imp_right h, fun h n => h.resolve_left n⟩
  | imp p q ih ik =>
    exact ⟨fun h u e a => (ik u).mp (h u e ((ih u).mpr a)),
      fun h u e a => (ik u).mpr (h u e ((ih u).mp a))⟩

/-- Translated formulas are stable under one more box on S4 frames. -/
theorem stable (s : Base W) (v : A → Intension W) (p : Formula A) :
    Equivalent (Modal.eval s.val v (goedel p)) (Box s.val (Modal.eval s.val v (goedel p))) :=
  fun w => ⟨fun h u e => (goedel_truth s v p u).mpr
    (persistence _ _ e ((goedel_truth s v p w).mp h)), fun h => h w (s.property.refl w)⟩

/-- Local IPC satisfaction on a fixed preorder. -/
def pointed (s : Base W) : Satisfaction (Formula A) (Valuation s A × W) :=
  fun m p => forces m.1 p m.2

/-- Local modal satisfaction on the same frame, without requiring persistence. -/
def modalPointed (s : Base W) : Satisfaction (Modal.Formula A) ((A → Intension W) × W) :=
  fun m p => Modal.eval s.val m.1 p m.2

/-- The translation keeps the designated stage fixed. -/
def embedding (s : Base W) :
    Translation (pointed (A := A) s) (modalPointed (A := A) s) :=
  ⟨goedel, fun m => (interior s m.1, m.2), fun m p => goedel_truth s m.1 p m.2⟩

/-- Every persistent valuation has an expansion, so consequence is reflected as well as preserved. -/
theorem goedel_conservative (s : Base W) (Γ : Theory (Formula A)) :
    (embedding s).Conservative Γ ((embedding s).image Γ) := by
  apply Translation.conservative_image
  rintro ⟨v, w⟩
  exact ⟨(v.atom, w), Prod.ext (interior_atom v) rfl⟩

/-- Reading intuitionistic implication as unboxed material implication fails
even for a persistent valuation and an implication to absurdity. -/
theorem material_fails :
    Separates (fun w => Modal.eval chain.val (fun _ : Unit => chain.val 1)
      (.imp (goedel (.atom ())) .bot) w)
      (Modal.eval chain.val (fun _ : Unit => chain.val 1) (goedel (neg (.atom ())))) := by
  refine ⟨0, fun h => absurd (h 0 (chain.property.refl 0)) (by change ¬ (1 : Fin 4) ≤ 0; decide), ?_⟩
  exact fun h => h 1 (by unfold chain; decide) (fun _ e => e)

/-- The modal convergence principle tests arbitrary predicates, including nonpersistent ones. -/
def Convergence (s : Base W) :=
  ∀ p, Entails (Diamond s.val (Box s.val p)) (Box s.val (Diamond s.val p))

/-- Either order of realizing the two possibilities is allowed. -/
def OrderedPossibilities (s : Base W) :=
  ∀ p q w, Diamond s.val p w → Diamond s.val q w →
    Diamond s.val (fun u => p u ∧ Diamond s.val q u) w ∨
    Diamond s.val (fun u => q u ∧ Diamond s.val p u) w

/-- Weak excluded middle and modal convergence agree as frame tests. -/
theorem weak_convergence : Equivalent (WeakEM (W := W)) Convergence := by
  apply weak_iff.trans
  intro s
  constructor
  · rintro h p w ⟨u, e, hp⟩ z f
    obtain ⟨t, a, b⟩ := h w u z e f
    exact ⟨t, b, hp t a⟩
  · intro h w u z e f
    obtain ⟨t, b, a⟩ := h (s.val u) w ⟨u, e, fun _ g => g⟩ z f
    exact ⟨t, a, b⟩

/-- Prelinearity and the modal ordering of possibilities agree as frame tests. -/
theorem linear_ordered : Equivalent (Prelinearity (W := W)) OrderedPossibilities := by
  apply prelinearity_iff.trans
  intro s
  constructor
  · rintro h p q w ⟨u, e, hp⟩ ⟨z, f, hq⟩
    exact (h w u z e f).imp (fun a => ⟨u, e, hp, z, a, hq⟩)
      (fun b => ⟨z, f, hq, u, b, hp⟩)
  · intro h w u z e f
    rcases h (fun t => t = u) (fun t => t = z) w ⟨u, e, rfl⟩ ⟨z, f, rfl⟩ with
      ⟨_, _, rfl, _, a, rfl⟩ | ⟨_, _, rfl, _, b, rfl⟩
    · exact .inl a
    · exact .inr b

/-- On a common information preorder, excluded middle picks out exactly S5 frames. -/
theorem em_s5 : Equivalent (EM (W := W)) (fun s => Frame.S5 s.val) :=
  em_iff.trans fun s => ⟨fun h => ⟨s.property, h⟩, fun h => h.symm⟩

end PhilLib.IPC
