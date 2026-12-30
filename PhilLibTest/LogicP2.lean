import PhilLib.Language.FirstOrderBridge
import PhilLib.Logic.Free
import PhilLib.Logic.Goedel
import PhilLib.Logic.ModalSystems

/-! Checks at the boundaries of the P2 logics. -/

namespace PhilLibTest.LogicP2

open PhilLib PhilLib.Comparison

section Quantifiers

open FO

-- A zero-argument name and a genuine unary function.
inductive FunctionSymbol : Nat → Type where
  | name : FunctionSymbol 0
  | flip : FunctionSymbol 1

def lang : Signature := ⟨FunctionSymbol, fun _ => Empty⟩

def model : Model lang Bool where
  func := fun {_} f xs => match f with
    | .name => false
    | .flip => !(xs 0)
  rel p := Empty.elim p

def name : Term lang Empty := .app FunctionSymbol.name Fin.elim0
def flip {V : Type} (t : Term lang V) : Term lang V := .app FunctionSymbol.flip (fun _ => t)
def inner (b : Bool) := b = true

example : value model Empty.elim (flip name) = true := rfl

example : ¬ Free.UI inner model Empty.elim name :=
  fun h => Bool.false_ne_true ((Free.ui_iff inner model Empty.elim name).mp h)

example : Free.EG inner model Empty.elim (flip name) :=
  (Free.eg_iff inner model Empty.elim _).mpr rfl

example : (Free.assess .negative inner model Empty.elim (.neg (.eq name name))).pos ∧
    ¬ (Free.assess .neutral inner model Empty.elim (.neg (.eq name name))).pos :=
  ⟨fun h => Bool.false_ne_true h.1.1, fun h => Bool.false_ne_true h.1.1⟩

example (k : Free.Policy) (p : Formula lang Empty) :
    (Free.assess k (fun _ => True) model Empty.elim p).pos ↔ holds Bool model p := by
  rw [Free.total_agreement k _ (fun _ => trivial)]
  exact (Free.positive_iff _ _ _ _).1

-- Substitute a free variable into a formula with an inner binder.
-- If the witness captured the replacement, this would read "some x differs from itself".
example : eval model (fun _ : Unit => false)
    (instantiate (.var ()) (.ex (.neg (.eq (.var none) (.var (some none)))))) :=
  ⟨true, trivial, Ne.symm Bool.false_ne_true⟩

example : ¬ eval model (fun _ : Unit => false)
    (instantiate (.var ()) (.ex (.neg (.eq (.var none) (.var none))))) :=
  fun ⟨_, _, n⟩ => n rfl

example (p : Formula lang (Option Empty)) :
    eval model Empty.elim (instantiate (flip (flip name)) p) ↔
    eval model Empty.elim (instantiate name p) :=
  (substitutivity (fun _ => True) model Empty.elim (flip (flip name)) name).mpr rfl p

open PhilLib.Language.Monadic in
example (Γ : Semantics.Theory (Sentence Bool)) :
    (firstOrder Bool Unit Empty).Conservative Γ ((firstOrder Bool Unit Empty).image Γ) :=
  relational_conservative _ _ Γ

open PhilLib.Language.Monadic in
example : ¬ holds Bool (expandRelations (fun _ : Unit => fun _ => True)
    (fun _ : Unit => Eq)) (uniform ()) := by
  intro h
  obtain ⟨_, e⟩ := (orders _ _ ()).1.mp h
  exact Bool.false_ne_true ((e false).trans (e true).symm)

end Quantifiers

section Stages

open IPC

example : ¬ EM chain := fun h => absurd ((em_iff chain).mp h 0 1
  (by unfold chain; decide)) (by unfold chain; decide)

example : ¬ DNE chain := fun h => absurd ((em_iff chain).mp ((em_dne chain).mpr h)
  0 1 (by unfold chain; decide)) (by unfold chain; decide)

example : Convergence diamond :=
  (weak_convergence _).mp ((weak_iff _).mpr fun _ _ _ _ _ =>
    ⟨3, .inr (.inr rfl), .inr (.inr rfl)⟩)

example : ¬ OrderedPossibilities diamond := by
  intro h
  have e := (prelinearity_iff diamond).mp ((linear_ordered diamond).mpr h)
  exact absurd (e 0 1 2 (.inl rfl) (.inl rfl)) (by unfold diamond; decide)

example : ¬ WeakEM fork := by
  intro h
  obtain ⟨u, a, b⟩ := (weak_iff fork).mp h 0 1 2 (.inl rfl) (.inl rfl)
  have n : ∀ x : Fin 4, ¬ (fork.val 1 x ∧ fork.val 2 x) := by unfold fork; decide
  exact n u ⟨a, b⟩

example (Γ : Semantics.Theory (Formula Bool)) (p : Formula Bool) :
    Semantics.Consequence (pointed diamond) Γ p ↔
      Semantics.Consequence (modalPointed diamond) ((embedding diamond).image Γ) (goedel p) :=
  goedel_conservative diamond Γ p

end Stages

section Systems

open Modal

example : Strict (derives (A := Unit) .k) (derives .s5) :=
  (((k_kd ()).trans (kd_kt ())).trans (kt_s4 ())).trans (s4_s5 ())

example : ¬ derives .kd45 (instanceOf (.atom ()) .t) :=
  fun h => Epistemology.biased_kd45.2 ((Frame.t_iff _).mpr
    ((atom_correspondence () .t _).mp
      ((kd45_frames () _).mpr Epistemology.biased_kd45.1 _ h)))

example : ¬ derives .s4 (instanceOf (.atom ()) .five) := by
  obtain ⟨r, e, n⟩ := Frame.s4_not_s5
  intro h
  have eu := (atom_correspondence () .five r).mp ((s4_frames () r).mpr e _ h)
  exact n ((Frame.s5_iff r).mpr ⟨(Frame.t_iff r).mpr e.refl, (Frame.five_iff r).mpr eu⟩)

example : derives .s4 (instanceOf (.box (.atom ())) .d) :=
  d_of_t (S := .s4) (.inl rfl) _

end Systems
end PhilLibTest.LogicP2
