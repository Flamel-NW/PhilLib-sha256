import PhilLib.Epistemology.Standards
import PhilLib.Language.BeliefContent
import PhilLib.Logic.SupportSemantics

namespace PhilLibTest.Vocabulary
open PhilLib Comparison Standards

-- Equal fractions with different amounts of data survive both conversions.
example : let r : Reliability.Rate := ⟨1,2,by decide,by decide⟩
    let s : Reliability.Rate := ⟨2,4,by decide,by decide⟩
    Agreement.Same (asReport r) (asReport s) ∧ r ≠ s ∧ asCutoff (asReport s) = s :=
  ⟨rfl,fun e => (by decide : (1 : Nat) ≠ 2) (congrArg Reliability.Rate.hits e),
    rate_roundtrip.1 _⟩

open Language.BeliefContent Language.Implicature

-- The empty information state validates even the impossibility.
example : let u := fun _ : Unit → Bool => False
    Science.Adequacy.Believes u (fun _ => False) ∧
    ¬ ∃ s, Equivalent (Believes s) (Science.Adequacy.Believes u) :=
  ⟨fun _ e => e,fun h => let ⟨_,e⟩ := (speaker_iff _).mp h; e⟩

-- Coarsening to a single description admits a point reading that fails on the full vocabulary.
example : let s : View Bool := ⟨fun _ => True,false,trivial⟩
    let m : Tracking.Model Bool := ⟨false,fun _ _ => 0,id⟩
    let n : Tracking.Model Unit := ⟨(),fun _ _ => 0,id⟩
    ¬ Equivalent (Believes s) (Tracking.Believes m false) ∧
    Equivalent (Believes (projected (fun _ => ()) s)) (Tracking.Believes n ()) := by
  intro s m n
  have h := (tracking_iff (fun _ => ()) s n ()).mpr (fun _ _ => rfl)
  exact ⟨fun k => Bool.false_ne_true (((tracking_iff id s m false).mp k true trivial).symm),
    fun p => (projected_iff _ _ p).trans (h p)⟩

open ManyValued

-- A gap separates failure of satisfaction from support for the object negation.
example : let v : Assignment .k3 Unit := ⟨fun _ => ⟨False,False⟩,fun _ e => e.1⟩
    ¬ supports .k3 v (.atom ()) ∧ ¬ supports .k3 v (.neg (.atom ())) ∧
    ¬ (∀ p, ¬ supports .k3 v p → supports .k3 v (.neg p)) :=
  ⟨id,id,fun h => ((exhaustiveness_iff _).mp h ()).elim id id⟩

-- A glut gives the opposite obstruction.
example : let v : Assignment .lp Unit := ⟨fun _ => ⟨True,True⟩,fun _ => Or.inl trivial⟩
    supports .lp v (.atom ()) ∧ supports .lp v (.neg (.atom ())) ∧
    ¬ (∀ p, supports .lp v (.neg p) → ¬ supports .lp v p) :=
  ⟨trivial,trivial,fun h => (exclusion_iff _).mp h () ⟨trivial,trivial⟩⟩

-- The general interface retains the countermodel to explosion.
example : Semantics.Countermodel (supports .lp) (explosion p q).context q :=
  (countermodel_iff _ (explosion p q)).mpr (glut_refutes_explosion (.inl trivial) (.inr trivial))

end PhilLibTest.Vocabulary
