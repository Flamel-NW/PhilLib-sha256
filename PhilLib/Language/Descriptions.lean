import PhilLib.Language.Reference
import PhilLib.Logic.Comparison

/-!
# Definite descriptions, presupposition, and modal scope

A simple partial semantics tests the consequences of treating unique existence
as a presupposition. The modal fragment assumes a unique bearer at each world.
-/

namespace PhilLib.Language

open Comparison
variable {D W : Type}

/-- A partial proposition has distinct truth and falsity conditions. -/
structure PartialTruth where
  positive : Prop
  negative : Prop
  disjoint : ¬ (positive ∧ negative)

/-- The partial reading receives either positive or negative support. -/
def PartialTruth.Defined (p : PartialTruth) := p.positive ∨ p.negative

/-- Negative predication preserves the presupposition of unique existence. -/
def presupposing (F G : D → Prop) : PartialTruth where
  positive := The F G
  negative := The F (fun x => ¬ G x)
  disjoint := fun ⟨yes, no⟩ => (scope_negation _ _).mpr (.inr no) yes

/-- The partial reading has a truth value exactly when the description has a unique bearer. -/
theorem defined_iff (G : D → Prop) :
    Equivalent (fun F => (presupposing F G).Defined) Unique := by
  intro F
  constructor
  · rintro (⟨x, hx, hu, _⟩ | ⟨x, hx, hu, _⟩) <;> exact ⟨x, hx, hu⟩
  · rintro ⟨x, hx, hu⟩
    rcases Classical.em (G x) with h | h
    · exact .inl ⟨x, hx, hu, h⟩
    · exact .inr ⟨x, hx, hu, h⟩

/-- Wide Russellian negation and presupposition-preserving falsity agree exactly where defined. -/
theorem negation_agreement (G : D → Prop) :
    Equivalent (fun F => (¬ The F G ↔ (presupposing F G).negative)) Unique := by
  intro F
  constructor
  · intro agree
    exact (defined_iff G F).mp ((Classical.em (The F G)).imp_right agree.mp)
  · intro hu
    exact ⟨fun h => ((scope_negation F G).mp h).resolve_left (fun n => n hu),
      fun h => (scope_negation _ _).mpr (.inr h)⟩

/-- With no unique bearer, wide negation is true and the partial proposition has a gap. -/
theorem gap {F : D → Prop} (G : D → Prop) (fail : ¬ Unique F) :
    ¬ The F G ∧ ¬ (presupposing F G).Defined :=
  ⟨(scope_negation _ _).mpr (.inl fail), fun h => fail ((defined_iff G F).mp h)⟩

/-- A description with a unique, possibly varying bearer at each world. -/
structure Description (W D : Type) where
  condition : W → D → Prop
  bearer : W → D
  satisfies : ∀ w, condition w (bearer w)
  unique : ∀ w d, condition w d → d = bearer w

namespace Description

variable (a : Description W D)

/-- Apply the predicate to the bearer at each world. -/
def Dicto (G : W → D → Prop) := ∀ w, The (a.condition w) (G w)

/-- Keep the bearer at w fixed across all worlds. -/
def Re (w : W) (G : W → D → Prop) := The (a.condition w) (fun d => ∀ v, G v d)

/-- Evaluating a uniquely satisfied description inside the modal operator. -/
theorem dicto_iff (G : W → D → Prop) : a.Dicto G ↔ ∀ w, G w (a.bearer w) :=
  ⟨fun h w => (the_iff (a.satisfies w) (a.unique w)).mp (h w),
   fun h w => (the_iff (a.satisfies w) (a.unique w)).mpr (h w)⟩

/-- Evaluating the description before varying the world of predication. -/
theorem re_iff (w : W) (G : W → D → Prop) : a.Re w G ↔ ∀ v, G v (a.bearer w) :=
  the_iff (a.satisfies w) (a.unique w)

/-- Agreement of both scopes for every predicate at every world characterizes rigidity. -/
theorem scope_iff_rigid :
    Equivalent (fun a : Description W D => ∀ w, Equivalent a.Dicto (a.Re w))
      (fun a => Rigid a.bearer) := by
  intro d
  constructor
  · intro agree w v
    let G : W → D → Prop := fun u x => x = d.bearer u
    have h := (agree w G).mp ((d.dicto_iff G).mpr fun _ => rfl)
    exact (d.re_iff w G).mp h v
  · intro rigid w G
    rw [dicto_iff, re_iff]
    exact ⟨fun h v => (rigid v w) ▸ h v, fun h v => (rigid w v) ▸ h v⟩

/-- The unique bearer coincides with the world label on the two-world space. -/
def varies : Description Bool Bool :=
  ⟨fun w d => d = w, id, fun _ => rfl, fun _ _ h => h⟩

/-- With a varying bearer, all four combinations of de dicto and de re predication occur. -/
theorem scope_independent : Independent varies.Dicto (varies.Re true) := by
  refine ⟨⟨⟨fun v x => x = v, (varies.dicto_iff _).mpr (fun _ => rfl), ?_⟩,
    ⟨fun _ x => x = true, (varies.re_iff _ _).mpr (fun _ => rfl), ?_⟩⟩,
    ⟨fun _ _ => True, (varies.dicto_iff _).mpr (fun _ => trivial),
      (varies.re_iff _ _).mpr (fun _ => trivial)⟩, ⟨fun _ _ => False, ?_, ?_⟩⟩
  · intro h
    have bad : true = false := (varies.re_iff _ _).mp h false
    cases bad
  · intro h
    have bad : false = true := (varies.dicto_iff _).mp h false
    cases bad
  · exact fun h => (varies.dicto_iff _).mp h true
  · exact fun h => (varies.re_iff _ _).mp h false

/-- At one selected world, one implication from de dicto to de re for the defining condition characterizes rigidity. -/
theorem single_test_iff_rigid (w₀ : W) :
    (a.Dicto a.condition → a.Re w₀ a.condition) ↔ Rigid a.bearer := by
  constructor
  · intro h
    have fix := (a.re_iff w₀ _).mp (h ((a.dicto_iff _).mpr a.satisfies))
    exact fun u v => (a.unique u _ (fix u)).symm.trans (a.unique v _ (fix v))
  · intro h _
    exact (a.re_iff _ _).mpr fun w => (h w w₀) ▸ a.satisfies w

end Description
end PhilLib.Language
