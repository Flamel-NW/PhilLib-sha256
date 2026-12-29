import PhilLib.Epistemology.Agreement

open PhilLib.Agreement

namespace PhilLibTest.Agreement

example (μ : Prior Bool) (A B : Partition Bool) (p : Bool → Bool)
    (a b : Rate) (x : Bool)
    (h : ∀ n, level A B (fun y => Posterior μ A p a y ∧ Posterior μ B p b y) n x) :
    Same a b :=
  agreement μ A B p a b ((common_iff_all_levels A B _ x).mpr h)

def fair : Prior (Bool × Bool) where
  states := [(false, false), (false, true), (true, false), (true, true)]
  nodup := by decide
  complete := by rintro ⟨x, y⟩ <;> cases x <;> cases y <;> decide
  weight _ := 1
  positive _ := by decide

def half : Rate := ⟨1, 2, by decide, by decide⟩
def twoQuarters : Rate := ⟨2, 4, by decide, by decide⟩

-- Each observer sees only one bit. The probability that the bits match
-- is common knowledge even though the agents have different evidence.
example : Same half twoQuarters := by
  apply agreement fair (observe Prod.fst) (observe Prod.snd)
    (fun pair => pair.1 == pair.2) half twoQuarters (x := (true, false))
  refine ⟨fun _ => true, rfl, fun _ _ _ _ => rfl, fun _ _ _ _ => rfl, ?_⟩
  rintro ⟨x, y⟩ _
  cases x <;> cases y <;> exact ⟨rfl, rfl⟩

open PhilLib.Agreement.Example

example : Mutual alice bob reports State.middle ∧ ¬ Common alice bob reports State.middle :=
  ⟨mutual_disagreement.1, fun h =>
    mutual_disagreement.2 (agreement prior alice bob target high low h)⟩

example : ¬ level alice bob reports 2 State.middle := by
  intro h
  have bad := (h.1 State.east rfl).2 State.right rfl
  have fails : ¬ reports State.right := by
    unfold reports Posterior Balanced
    decide
  exact fails bad

example : Common uninformative uninformative
    (fun y => Posterior (biased true) uninformative id high y ∧
      Posterior (biased false) uninformative id low y) true :=
  different_priors.1

end PhilLibTest.Agreement
