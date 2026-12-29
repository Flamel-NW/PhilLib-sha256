import PhilLib.Logic.Time

/-! History-relative and settled judgments, with the empty future as a boundary case. -/

open PhilLib.Time PhilLib.Time.Examples

namespace TimeTests

def terminal : Cone Empty Unit where
  before := fun _ _ => False
  irreflexive := fun x => nomatch x
  transitive := fun x => nomatch x
  pastLinear := fun x => nomatch x
  onPath := fun _ _ => False
  inhabited := ⟨()⟩
  cover := fun x => nomatch x
  chain := fun _ x => nomatch x
  maximal := fun _ x => nomatch x

example : Determinate terminal :=
  (linear_equivalent_determinate terminal).mp (fun x => nomatch x)

example : ¬ Inevitable terminal (fun _ => True) := by
  intro yes
  obtain ⟨_, hf, _⟩ := yes ()
  exact hf

example : ¬ FutureExcludedMiddle terminal := by
  intro h
  obtain ⟨t, _⟩ := (future_em_equivalent_intersection terminal).mp h () ()
  exact nomatch t

example : FutureExcludedMiddle delayed :=
  (future_em_equivalent_intersection delayed).mpr fun _ _ => ⟨none, .inl rfl, .inl rfl⟩

example : ExcludedMiddle fork ∧ ¬ Determinate fork :=
  ⟨history_excluded_middle fork, fun h => fork_unsettled (h _)⟩

example : ¬ Linear fork :=
  fun hl => fork_unsettled ((linear_equivalent_determinate fork).mp hl _)

example : ∀ p, (∀ x y, p x ↔ p y) → Settled fork p :=
  fun p h => (fork_settled_equivalent_uniform p).mpr (h false true)

example : Inevitable fork (fun _ => True) ∧ ¬ Shared fork (fun _ => True) := by
  refine ⟨fun h => ⟨h, rfl, trivial⟩, ?_⟩
  rintro ⟨t, h, _⟩
  exact Bool.false_ne_true ((show t = false from h false).symm.trans (h true))

example {T H : Type} (c : Cone T H) (hl : Linear c) (h : H) (p : T → Prop) :
    Along c p h ↔ Inevitable c p :=
  (determinacy_equivalent_agreement c).mp ((linear_equivalent_determinate c).mp hl) h p

end TimeTests
