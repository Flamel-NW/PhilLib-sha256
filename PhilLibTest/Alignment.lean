import PhilLib.Foundations.Alignment
import PhilLib.Social.Preferences
import PhilLib.Science.Intervention

namespace PhilLibTest.Alignment
open PhilLib Semantics Comparison

-- An extension can choose either verdict on a missing model.
example : let a : Alignment Unit Unit Bool := ⟨id, fun _ => false⟩
    let accept := fun _ : Unit => True
    a.everyMatch accept true ∧ ¬ a.someMatch accept true ∧
    ¬ (∀ Q R : Bool → Prop, Equivalent (accept ∘ a.left) (Q ∘ a.right) →
      Equivalent (accept ∘ a.left) (R ∘ a.right) → Q = R) := by
  intro a accept
  refine ⟨fun _ _ => trivial,fun ⟨_,e,_⟩ => Bool.false_ne_true e,fun u => ?_⟩
  obtain ⟨_,e⟩ := (a.unique_iff accept (fun _ _ _ => rfl)).mp u true
  exact Bool.false_ne_true e

-- Even two inhabited interpretations can have an empty join.
example : let a : Alignment Unit Unit Bool := ⟨id,fun _ => false⟩
    let b : Alignment Unit Bool Unit := ⟨fun _ => true,id⟩
    let yes := fun _ : Unit => True
    Implies (yes ∘ (a.join b).left) ((fun _ => False) ∘ (a.join b).right) ∧
    ¬ Compatible (yes ∘ (a.join b).left) (yes ∘ (a.join b).right) := by
  intro a b yes
  exact ⟨a.join_forward yes (fun w => w = false) b (fun _ => False)
    (fun _ _ => rfl) (fun _ e => Bool.false_ne_true (Eq.symm e)),
    fun ⟨p,_⟩ => Bool.false_ne_true p.property⟩

-- Exact agreement of strict prize orderings cannot settle agreement on lotteries.
example : let a : Alignment ((Nat → Nat) × (Nat → Nat)) _ _ :=
      ⟨id,fun z => ((Preferences.ballot z.1).above,(Preferences.ballot z.2).above)⟩
    ¬ ∃ q, Equivalent (Preferences.RiskAgreement ∘ a.left) (q ∘ a.right) := by
  intro a h
  obtain ⟨⟨u,v⟩,same,diff⟩ := Preferences.risk_strict.converseFails
  have e : a.right (u,u) = a.right (u,v) := Prod.ext rfl same
  exact diff ((((a.representable_iff _).mp h) _ _ e).mp (show Decision.EU u = Decision.EU u from rfl))

open Science

-- A single intervention question cannot be recovered from full observation.
example : let a : Alignment (Model Bool Bool Bool) _ _ := ⟨id,observe⟩
    let succeeds := fun m => intervene true m false = true
    ¬ ∃ q, Equivalent (succeeds ∘ a.left) (q ∘ a.right) := by
  intro a succeeds h
  have e := (a.representable_iff _).mp h direct commonCause same_observations
  exact Bool.false_ne_true (e.mp rfl)

-- Distinguishing the relevant response along with the records restores agreement.
example : let a : Alignment (Model Bool Bool Bool) _ _ :=
      ⟨id,fun m => (observe m,intervene true m false)⟩
    ∃ q, Equivalent ((fun m => intervene true m false = true) ∘ a.left) (q ∘ a.right) :=
  ⟨fun t => t.2 = true,fun _ => Iff.rfl⟩

end PhilLibTest.Alignment
