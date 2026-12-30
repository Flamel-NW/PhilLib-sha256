import PhilLib.Logic.RestrictedFitch
import PhilLib.Language.SecondaryImplicature
import PhilLib.Language.ProjectionOrders

/-! Consistency, vocabulary and order of evaluation in the reassessed fragments. -/

namespace PhilLibTest.MeaningDepth

open PhilLib PhilLib.Comparison

section Fitch

open RestrictedFitch Epistemology

example : Possible Factual (fun _ _ => True) (Box sees) ∧
    ¬ Knowable (fun _ _ => True) (Box sees) := by
  refine ⟨learnable,fun h => ?_⟩
  exact unknown (fun p _ => fitch (of_reflexive equivalence.toS4.1) h p)

example (p q : Intension State) (a : Factual p) (b : Factual q) :
    Factual (fun w => ¬ (p w ∧ q w)) :=
  (complement _).mp (conjunction a b)

-- The fact itself ignores observation status. Its Moore sentence cannot.
example : ¬ Factual (fun w => w.1 = true ∧ ¬ Box sees (fun v => v.1 = true) w) := by
  intro h
  have t := (h true false true).mp ⟨rfl,fun k =>
    Bool.false_ne_true (k (false,false) ⟨rfl,fun e => (Bool.false_ne_true e).elim⟩)⟩
  exact t.2 (fun _ e => (e.2 rfl).symm)

end Fitch

section Alternatives

open Language.Implicature Language.SecondaryImplicature

example : Secondary someDo (fun q => q = allDo) allDo :=
  (singleton _ _).mpr ⟨one,⟨true,rfl⟩,fun h => Bool.false_ne_true (h false)⟩

example : ¬ Secondary someDo (fun q => q = allDo ∨ q = someNotAll) allDo :=
  (blocked _).mp

example : ¬ ∃ s, ∀ q, options q → Strong q s := by
  rintro ⟨s,h⟩
  exact (jointly_impossible s).mp (fun q a => h q ((separately _).mp a))

example : ∃ s, Primary (fun _ => True) options s := by
  obtain ⟨s,h,_⟩ := ((separately (fun i => i = 0)).mpr ⟨0,rfl⟩).2
  exact ⟨s,h⟩

end Alternatives

section Context

open Language.Projection Language.ProjectionOrders

example (w : Bool) (v : Bool → Inputs)
    (h : Symmetric (input v) (pair true) (fun x => x = w)) :
    Uniform v (fun x => x = w) := (singleton w _).mpr h

example : ¬ Implies (fun v : Bool → Inputs => Symmetric (input v) (pair true) (fun _ => True))
    (fun v => Uniform v (fun _ => True)) := by
  obtain ⟨v,a,b⟩ := uniform_strict.converseFails
  exact fun h => b (h v a)

example (v : Bool → Bool → Language.PartialTruth) (c : Intension Bool)
    (h : Licensed v (.neg (pair true)) c) :
    Symmetric v (.neg (pair true)) c :=
  license _ _ _ h

end Context

end PhilLibTest.MeaningDepth
