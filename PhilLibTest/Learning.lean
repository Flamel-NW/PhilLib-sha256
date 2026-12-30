import PhilLib.Epistemology.Learning

/-! Re-evaluation after a truthful update. -/
namespace PhilLibTest.Learning
open PhilLib PublicAnnouncement TwoWorlds

example : LearnWhether indistinguishable (moore heads) := settles _ _

example : ¬ LearnThat indistinguishable (moore heads) :=
  fun h => moore_countermodel.2 ((moore_learn_iff (fun _ => trivial) heads).mp h)

example : LearnThat indistinguishable (fact heads) :=
  fun w h => ⟨heads,h,learn_fact _ _ w h⟩

example : Box (restrict indistinguishable heads) (fun v =>
    ¬ moore heads (restrict indistinguishable heads) v) true :=
  fun _ _ h => h.2 fun _ e => e.2.2

example : ¬ Epistemology.Knowable indistinguishable (Box indistinguishable) := by
  intro h
  have a := (dynamic_static_iff (M := indistinguishable) (fun _ => trivial)
    ⟨indistinguishable,fun _ => trivial⟩).mpr h
  exact moore_countermodel.2 ((moore_learn_iff (fun _ => trivial) heads).mp (a _))

open Epistemology

example : UnknowableTruth indistinguishable (Box indistinguishable) true :=
  ignorance_implies_unknowable _ (of_reflexive (fun _ => trivial)) _
    ⟨heads,moore_countermodel.1⟩

example : UnknowableTruth (fun _ _ : Unit => False) id () ∧ ¬ Ignorance id () := by
  refine ⟨⟨fun _ => True,trivial,?_⟩,?_⟩
  · exact fun ⟨_,a,_⟩ => a
  · exact fun ⟨_,a,b⟩ => b a

example : Ignorance ((later true).atDate () false) true ∧ ¬ Ignorance (ever (later true)) true :=
  ⟨⟨heads,rfl,fun h => Bool.false_ne_true (h false trivial)⟩,
    fun ⟨_,a,b⟩ => b ⟨(),true,a⟩⟩

example : ∃ p : Intension Bool, p true ∧ ∀ v, indistinguishable true v →
    ∀ a t, ¬ (later false).atDate a t p v := by
  apply fitch_histories indistinguishable (later false) true
  refine ⟨heads,rfl,?_⟩
  intro _ t h
  cases t <;> exact Bool.false_ne_true (h false trivial)

example : ever (later true) heads true := ⟨(),true,rfl⟩

end PhilLibTest.Learning
