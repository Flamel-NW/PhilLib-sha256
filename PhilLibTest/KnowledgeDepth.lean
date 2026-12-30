import PhilLib.Science.Mediation
import PhilLib.Epistemology.FitchScope
import PhilLib.Epistemology.Transmission
import PhilLib.Epistemology.Jeffrey

/-! Counterexamples and boundary cases from the comparison-level source review. -/

namespace PhilLibTest.KnowledgeDepth
open PhilLib Comparison

section
open Science.Mediation

private def relay : System Unit Bool Bool Bool :=
  ⟨fun _ => false, fun _ x => x, fun _ _ z => z⟩

private def cancel : System Unit Bool Bool Bool :=
  ⟨fun _ => false, fun _ x => x, fun _ x z => x ^^ z⟩

example : Total relay ∧ ¬ Controlled relay :=
  ⟨(reduced_iff _).mp ⟨(), false, true, Bool.false_ne_true⟩, fun ⟨_, _, _, _, n⟩ => n rfl⟩

example : Natural cancel ∧ ¬ Total cancel := by
  refine ⟨⟨(), false, true, Bool.false_ne_true⟩, ?_⟩
  rw [← reduced_iff]
  rintro ⟨_, x, y, n⟩
  cases x <;> cases y <;> exact n rfl

example : Controlled cancel :=
  natural_controlled _ ⟨(), false, true, Bool.false_ne_true⟩

example : ∃ m : System Unit Bool Bool Bool, Controlled m ∧ ¬ Natural m :=
  controlled_strict.converseFails

example (m : System Unit Bool Bool Bool) (h : ∀ u x y, m.mediator u x = m.mediator u y) :
    Total m ↔ Natural m := stable_iff ⟨m, h⟩

example : Independent (Natural (U := Unit) (X := Bool) (Z := Bool) (Y := Bool)) Total :=
  independent
end

section
open Epistemology FitchScope

example {A T W : Type} (k : Record A T W) (w : W) :
    (∀ a t, Ignorance (k.atDate a t) w) ↔ Ignorance (ever k) w := (full_iff w k).symm

example : SeparateGaps Bits (true,true) (sensors True) := by
  rintro (_ | _) _
  · exact ⟨_,.inl rfl,rfl,fun h => Bool.false_ne_true (h (false,true) (fun _ => rfl))⟩
  · exact ⟨_,.inr rfl,rfl,fun h => Bool.false_ne_true (h (true,false) (fun _ => rfl))⟩

example : ¬ CommonGap Bits (true,true) (sensors True) := by
  rintro ⟨_,(rfl | rfl),_,n⟩
  · exact n ⟨true,(),fun _ e => (e trivial).symm⟩
  · exact n ⟨false,(),fun _ e => (e trivial).symm⟩

example : Ignorance (ever (sensors True)) (true,true) := by
  refine ⟨fun p => p = (true,true),rfl,?_⟩
  rintro ⟨(_ | _),_,h⟩
  · exact Bool.false_ne_true (congrArg Prod.fst (h (false,true) (fun _ => rfl)))
  · exact Bool.false_ne_true (congrArg Prod.snd (h (true,false) (fun _ => rfl)))
end

section
open Testimony

example : UpstreamSource circular := fun _ y e k => .inr ⟨y,.edge (Ne.symm e),k⟩

example : ¬ PriorSource circular := by
  intro h
  rcases h false true Bool.false_ne_true rfl with ⟨k,_⟩ | ⟨z,_,k,n⟩
  · exact Bool.false_ne_true k
  · change z = true at k
    subst z
    exact n (.more (.edge (show true ≠ false by decide)) Bool.false_ne_true)

example {X : Type} (m : Network X) (h : AcyclicReports m) (u : UpstreamSource m) :
    PriorSource m := (acyclic_iff ⟨m,h⟩).mpr u

example (b j k r : Prop) : UpstreamSource (exchange b j k r) ↔ (r → b ∧ j ∧ k) := by
  have h : NoRelay (exchange b j k r) := by
    rintro _ _ ⟨rfl, rfl⟩ _ ⟨_, e⟩
    exact Bool.false_ne_true e
  exact (single_iff ⟨_, h⟩).symm.trans (exchange_iff ..).1

example : ∃ m : Network (Option Bool), UpstreamSource m ∧ Generates m := by
  obtain ⟨m, h, n⟩ := upstream_strict.converseFails
  exact ⟨m, h, Classical.byContradiction (fun a => n ((necessity_iff m).mpr a))⟩

example : ∃ m : Testimony.Grounds Bool Bool, Shared m ∧ ¬ Inherits m :=
  sharing_strict.converseFails

example : Shared (bases True false) := retention _ ((bases_iff ..).mpr ⟨trivial, rfl⟩)

example (m : Testimony.Grounds Bool Unit) : Inherits m ↔ Shared m :=
  sole_iff ⟨m, fun _ _ _ _ _ _ _ => Subsingleton.elim ..⟩
end

section
open Credence

private theorem pos : 0 < flat.quote news := by change 0 < 2; decide
private theorem neg : 0 < flat.quote (outside news) := by change 0 < 1; decide

example : ∃ c : Book (Option Bool), Coherent c ∧ Mixture flat news c ∧ ¬ Certain news c := by
  obtain ⟨c, rigid, notSharp⟩ := sharp_strict.converseFails
  exact ⟨c.val, c.property,
    (mixture_iff flat news (coherent_weighted ..) pos neg c).mp rigid,
    fun certain => notSharp ((sharp_iff flat news pos c).mpr ⟨rigid, certain⟩)⟩

example : Mixture flat news (condition flat news pos) := by
  have u := condition_update flat news pos
  have h := coherent_update (coherent_weighted ..) u
  exact (mixture_iff flat news (coherent_weighted ..) pos neg ⟨_, h⟩).mp
    (sharp_strict.forward ⟨_, h⟩ u)

example : ¬ Rigid flat news concentrated := by
  intro h
  have u := (sharp_iff flat news pos ⟨concentrated, coherent_weighted ..⟩).mpr ⟨h, rfl⟩
  have n := u.2 (atom none)
  change 1 * 2 = 1 * 1 at n
  contradiction

example (q : Book (Option Bool)) : StableCell flat news q ↔ Ratios flat news q :=
  stable_ratios flat news pos q
end

end PhilLibTest.KnowledgeDepth
