import PhilLib.Foundations

/-! Modal clients with independent universes for worlds and evidence. -/

namespace PhilLibTest.UniverseClient
open PhilLib

universe u v

-- Evidence recovers the entire row of alternatives exactly when it fixes
-- the verdict on every boxed proposition. The test language is unrestricted.
example {W : Type u} {E : Type v} (evidence : W → E) (R : Relation W) :
    Determines evidence R ↔ ∀ p, Determines evidence (Box R p) := by
  constructor
  · intro h p x y e
    have rows := h x y e
    exact propext ⟨(box_transfer_iff R R x y).mpr
      (fun z => (congrFun rows z).mpr) p,
      (box_transfer_iff R R y x).mpr (fun z => (congrFun rows z).mp) p⟩
  · intro h x y e
    exact Predication.predicate_eq_iff.mpr fun z =>
      ⟨(box_transfer_iff R R y x).mp (fun p => (h p x y e).mpr) z,
       (box_transfer_iff R R x y).mp (fun p => (h p x y e).mp) z⟩

-- A world here is a possible domain, itself a small type. Evidence that the
-- domain is inhabited settles existence but leaves uniqueness open.
example :
    let seen : Type → Prop := fun X => Nonempty X
    let R : Relation Type := fun X Y => seen X = seen Y
    Frame.S5 R ∧ Box R seen Unit ∧ Diamond R Subsingleton Unit ∧
      ¬ Box R Subsingleton Unit ∧ ¬ Determines seen Subsingleton := by
  intro seen R
  have same : seen Unit = seen Bool := propext (iff_of_true ⟨()⟩ ⟨false⟩)
  have no : ¬ Subsingleton Bool := fun h => Bool.false_ne_true (h.elim false true)
  refine ⟨(Frame.s5_iff R).mpr ⟨(Frame.t_iff R).mpr (fun _ => rfl),
    (Frame.five_iff R).mpr (fun _ _ _ e d => Eq.trans (Eq.symm e) d)⟩,
    fun _ e => Eq.mp e ⟨()⟩, ⟨Unit,rfl,inferInstance⟩, fun b => no (b Bool same), ?_⟩
  exact Determines.refute_verdict same (by infer_instance) no

-- Matching every edge between represented cases suffices for box transfer
-- into the larger space precisely when the relevant successors are represented.
example {W : Type u} {E : Type v} (report : W → E) (R : Relation W) (S : Relation E)
    (edges : ∀ x y, R x y ↔ S (report x) (report y)) (x : W) :
    (∀ p : Intension E, Box R (p ∘ report) x → Box S p (report x)) ↔
      ∀ b, S (report x) b → ∃ y, report y = b := by
  constructor
  · exact fun h => h (fun b => ∃ y, report y = b) (fun y _ => ⟨y,rfl⟩)
  · intro cover p h b edge
    obtain ⟨y,rfl⟩ := cover b edge
    exact h y ((edges x y).mpr edge)

-- Restricting the target to the image transfers S5 without requiring any
-- decision about accessibility to or from unobserved evidence values.
example {W : Type u} {E : Type v} (report : W → E) (R : Relation W) (S : Relation E)
    (edges : ∀ x y, R x y ↔ S (report x) (report y)) (h : Frame.S5 R) :
    let Image := {b : E // ∃ x, report x = b}
    Frame.S5 (fun a b : Image => S a.val b.val) := by
  intro Image
  apply (Frame.s5_iff _).mpr
  constructor
  · apply (Frame.t_iff _).mpr
    rintro ⟨_,x,rfl⟩
    exact (edges x x).mp (h.refl x)
  · apply (Frame.five_iff _).mpr
    rintro ⟨_,x,rfl⟩ ⟨_,y,rfl⟩ ⟨_,z,rfl⟩ xy xz
    exact (edges y z).mp (((Frame.five_iff R).mp ((Frame.s5_iff R).mp h).2)
      x y z ((edges x y).mpr xy) ((edges x z).mpr xz))

-- Adding an unreported alternative leaves identity on reported domains.
-- It destroys symmetry and defeats a necessity at the very same report.
example :
    let S : Relation (Option Type) := fun a b => a = b ∨ b = none
    let p : Intension (Option Type) := fun b => ∃ X, b = some X ∧ Nonempty X
    (∀ X Y : Type, X = Y ↔ S (some X) (some Y)) ∧
      Frame.Reach S (some Unit) none ∧ ¬ Frame.S5 S ∧
      Box Eq (p ∘ some) Unit ∧ ¬ Box S p (some Unit) := by
  intro S p
  have hidden : S (some Unit) none := Or.inr rfl
  refine ⟨fun X Y => ⟨fun h => Or.inl (congrArg some h), ?_⟩,
    .step .start hidden, ?_, ?_, ?_⟩
  · rintro (eq | bad)
    · exact Option.some.inj eq
    · cases bad
  · intro h
    rcases h.symm _ _ hidden with eq | eq <;> cases eq
  · rintro _ rfl
    exact ⟨Unit,rfl,⟨()⟩⟩
  · intro h
    obtain ⟨_,eq,_⟩ := h none hidden
    cases eq

-- Even seriality is vacuous on an empty frame. It supplies no designated world.
example (R : Relation (ULift.{1} Empty)) :
    Frame.D R ∧ ¬ Semantics.Satisfiable
      (fun w (p : Intension (ULift.{1} Empty)) => p w) (fun _ => False) :=
  ⟨(Frame.d_iff R).mpr (fun w => w.down.elim), fun ⟨w,_⟩ => w.down.elim⟩

-- Existing clients may pass the rules as values at the original small types.
example : ∀ (W : Type) (R : W → W → Prop), Frame.T R ↔ ∀ w, R w w :=
  @Frame.t_iff

example : ∀ (W : Type) (R : W → W → Prop) (p q : W → Prop) (w : W),
    Box R (fun v => p v → q v) w → Diamond R p w → Diamond R q w :=
  @diamond_mp

end PhilLibTest.UniverseClient
