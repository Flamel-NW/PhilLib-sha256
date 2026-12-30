import PhilLib.Language.BeliefContent
import PhilLib.Logic.SupportSemantics

namespace PhilLibTest.MatrixSupport
open PhilLib PhilLib.Comparison

-- panel: designated-support | Which inferences survive changing the admissible truth values?
-- scope: Sequents over two atoms with negation, conjunction and disjunction. Premises and conclusion require positive support throughout.
-- limit: Arrows compare sets of valid sequents. The larger the valuation class, the harder validity becomes. Changing the designated standard would change the question.
namespace Support
open ManyValued

def good (l : Logic) (s : Sequent Bool) :=
  Semantics.Consequence (supports l) s.context s.conclusion

private theorem restore (l : Logic) : good l = Consequence l :=
  funext fun s => propext (supports_iff l s)

-- position: FDE admits gaps and gluts
abbrev Four := good .fde
-- position: K3 excludes gluts
abbrev Gappy := good .k3
-- position: LP excludes gaps
abbrev Glutty := good .lp
-- position: Classical valuations exclude both
abbrev Two := good .classical

example : Strict Four Gappy := by rw [Four,Gappy,restore,restore]; exact fde_strict_k3
example : Strict Four Glutty := by rw [Four,Glutty,restore,restore]; exact fde_strict_lp
example : Strict Four Two := by
  rw [Four,Two,restore,restore]
  exact fde_strict_lp.trans lp_strict_classical
example : Independent Gappy Glutty := by
  rw [Gappy,Glutty,restore,restore]
  exact k3_lp_independent
example : Strict Gappy Two := by rw [Gappy,Two,restore,restore]; exact k3_strict_classical
example : Strict Glutty Two := by rw [Glutty,Two,restore,restore]; exact lp_strict_classical
end Support

-- panel: speaker-observation | Can a mistaken observation settle every conversational alternative?
-- scope: A speaker has a nonempty set of live worlds among three. The tracking method presents a fixed world different from actuality. Every subset is a proposition.
-- limit: Decisiveness does not establish accuracy. If the presented world were actual, a singleton containing it would satisfy all three tests.
namespace Speaker
open Language.Implicature Language.BeliefContent

def observer : Tracking.Model (Option Bool) := ⟨none,fun _ _ => 0,fun _ => some true⟩

-- position: Agree with the observation on every proposition
abbrev Track : View (Option Bool) → Prop := fun s => Equivalent (Believes s) (Tracking.Believes observer none)
-- position: Weak exclusion always yields strong exclusion
abbrev Decisive : View (Option Bool) → Prop := fun s => ∀ p, Weak p s → Strong p s
-- position: Every belief holds at the actual world
abbrev Accurate : View (Option Bool) → Prop := fun s => ∀ p, Believes s p → p none

theorem point (s) : Track s ↔ s.possible = (fun x => x = some true) :=
  by
    have h : Equivalent (Entails (fun x => x = some true)) (Tracking.Believes observer none) :=
      fun p => ⟨fun k => k _ rfl,fun k _ e => e.symm ▸ (show p (some true) from k)⟩
    unfold Track
    rw [← h.eq]
    exact profile_iff _ _

theorem accuracy (s) : Accurate s ↔ s.possible none :=
  ⟨fun h => h s.possible (fun _ e => e),fun h _ k => k _ h⟩

theorem clash : Conflict Track Accurate := by
  refine ⟨⟨certain (some true),(point _).mpr rfl⟩,⟨certain none,(accuracy _).mpr rfl⟩,?_⟩
  rintro ⟨s,t,a⟩
  have h := (accuracy s).mp a
  rw [(point s).mp t] at h
  cases h

example : Conflict Track Accurate := clash
example : Strict Track Decisive := by
  refine ⟨fun s t => (decisive_iff s).mpr ⟨_,(point s).mp t⟩,?_,clash.left⟩
  exact ⟨certain none,(decisive_iff _).mpr ⟨none,rfl⟩,
    fun k => clash.incompatible ⟨_,k,(accuracy _).mpr rfl⟩⟩
example : Independent Decisive Accurate := by
  let all : View (Option Bool) := ⟨fun _ => True,none,trivial⟩
  let two : View (Option Bool) := ⟨fun u => u ≠ none,some true,by decide⟩
  have partialFailure (s : View (Option Bool)) (l : s.possible (some false))
      (r : s.possible (some true)) : ¬ Decisive s := by
    intro d
    obtain ⟨_,e⟩ := (decisive_iff s).mp d
    rw [e] at l r
    exact Bool.false_ne_true (Option.some.inj (l.trans r.symm))
  refine ⟨⟨⟨certain (some true),(decisive_iff _).mpr ⟨_,rfl⟩,
    fun h => clash.incompatible ⟨_,(point _).mpr rfl,h⟩⟩,
    ⟨all,(accuracy _).mpr trivial,partialFailure _ trivial trivial⟩⟩,
    ⟨certain none,(decisive_iff _).mpr ⟨_,rfl⟩,(accuracy _).mpr rfl⟩,
    ⟨two,partialFailure _ (by decide) (by decide),fun h => (accuracy _).mp h rfl⟩⟩
end Speaker
end PhilLibTest.MatrixSupport
