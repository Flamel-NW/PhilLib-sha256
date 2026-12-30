import PhilLib.Logic.Counterfactual

/-! Contributor example. Change only the admissible consequents in the CEM test. -/

namespace Workshop.Vocabulary
open PhilLib PhilLib.Counterfactual

variable {W : Type}

/-- Test only the consequents admitted by a vocabulary. -/
def Restricted (tests : Intension W → Prop) (s : Selection W) (w : W) (p : Intension W) :=
  ∀ q, tests q → Would s p q w ∨ Would s p (fun v => ¬ q v) w

/-- This version requires agreement on the admitted tests among selected worlds. -/
theorem restricted_iff (tests : Intension W → Prop) (s : Selection W) (w : W) (p : Intension W) :
    Restricted tests s w p ↔
      ∀ u v, s w p u → s w p v → ∀ q, tests q → (q u ↔ q v) := by
  let admitted : {q // tests q} → Intension W := fun i => i.val
  have bridge : Restricted tests s w p ↔ CEMFor admitted s w p :=
    ⟨fun h i => h _ i.property, fun h q a => h ⟨q,a⟩⟩
  rw [bridge, cemFor_iff]
  exact ⟨fun h x y a b q t => h x y a b ⟨q,t⟩, fun h x y a b i => h x y a b _ i.property⟩

/-- Admitting all singletons suffices to recover the library's unrestricted test. -/
theorem recover (tests : Intension W → Prop) (names : ∀ a, tests (fun x => x = a))
    (s : Selection W) (w : W) (p : Intension W) :
    Restricted tests s w p ↔ CEM s w p := by
  refine ⟨fun restricted => (cem_iff_atMostOne _ _ _).mpr ?_, fun h q _ => h q⟩
  intro u v a b
  exact ((restricted_iff _ _ _ _).mp restricted u v a b _ (names v)).mpr rfl

-- Even a nonconstant test can miss a tie. The changed/unchanged distinction
-- is visible but the two changed worlds cannot be distinguished.
open ThreeWorlds in
example :
    Restricted (fun q => q = changed) (closest distance) none changed ∧
      ¬ CEM (closest distance) none changed := by
  refine ⟨?_, not_cem⟩
  rintro _ rfl
  exact .inl (fun _ selectedWorld => selectedWorld.1)

end Workshop.Vocabulary
