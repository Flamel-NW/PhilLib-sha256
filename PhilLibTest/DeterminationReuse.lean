import PhilLib.Logic.Determination
import PhilLib.Language.Reference
import PhilLib.Mind.Supervenience
import PhilLib.Science.Identification

/-! Recovery, failure and changes of observation across domains. -/
namespace PhilLibTest.DeterminationReuse
open PhilLib

-- A representative of every original case suffices to reflect determination.
example {X Y B C : Type} (b : X → B) (c : X → C) (f : Y → X)
    (covers : ∀ x, ∃ y, f y = x) :
    Determines (b ∘ f) (c ∘ f) ↔ Determines b c := by
  refine ⟨fun h x z => ?_, fun h => h.pullback f⟩
  obtain ⟨u,rfl⟩ := covers x
  obtain ⟨v,rfl⟩ := covers z
  exact h u v

-- Keeping only one guise hides the disagreement even though every referent is retained.
open Language.Venus in
example :
    let f := fun _ : Unit => Guise.morning
    (∀ d, ∃ x, denote (f x) = d) ∧ Determines (denote ∘ f) (recognized ∘ f) ∧
      ¬ Determines denote recognized :=
  ⟨fun _ => ⟨(),rfl⟩, fun _ _ _ => rfl, recognition_not_extensional⟩

-- With no cases, recovery on the image is possible even for an empty target.
-- Total recovery on the observation type can still be impossible.
example :
    let b := fun _ : Empty => ()
    Determines b id ∧ ¬ ∃ f : Unit → Empty, ∀ x, f (b x) = x :=
  ⟨(fun x => nomatch x), fun ⟨f,_⟩ => nomatch f ()⟩

-- Two predicates explain exactly the same verdict and disagree off the image.
example :
    let b := fun _ : Unit => false
    let p := fun _ : Unit => True
    Determines b p ∧ ∃ q r : Bool → Prop, (∀ x, p x ↔ q (b x)) ∧
      (∀ x, p x ↔ r (b x)) ∧ q true ∧ ¬r true := by
  intro b p
  refine ⟨(Determines.predicate_iff b p).mpr ⟨fun _ => True, fun _ => Iff.rfl⟩,
    fun _ => True, fun v => v = false, fun _ => Iff.rfl, ?_, trivial, ?_⟩
  · exact fun _ => ⟨fun _ => rfl, fun _ => trivial⟩
  · exact fun e => Bool.false_ne_true e.symm

-- Adding the world label permits recovery even when the physical value alone does not.
example :
    let p := fun _ : Bool => fun _ : Unit => ()
    let m := fun w : Bool => fun _ : Unit => w
    Identification.Known (fun z : Bool × Unit => (z.1, p z.1 z.2)) (fun z => m z.1 z.2) ∧
      ¬ Supervenience.Strong p m := by
  intro p m
  refine ⟨(Identification.determination_equivalent_known _ _).mp
    ((Determines.context_iff p m).mpr (fun _ _ _ _ => rfl)), ?_⟩
  exact Determines.refute (x := (false, ())) (y := (true, ())) rfl Bool.false_ne_true

-- Recovering a treatment response is stronger than recovering its measured coordinate.
open Science in
example :
    let pair := fun b : Bool => if b then direct else commonCause
    let obs := observe ∘ pair
    let t := intervene true ∘ pair
    Determines obs (fun b => t b true) ∧
      ¬ Determines obs (fun b => (t b true, t b false)) ∧ ¬ Determines obs t := by
  intro pair obs t
  have missing : ¬ Determines obs (fun b => t b false) :=
    Determines.refute (x := true) (y := false) same_observations
      (fun e => Bool.false_ne_true e.symm)
  refine ⟨?_, fun h => missing ((Determines.pair_iff _ _ _).mp h).2,
    fun h => missing ((Determines.pointwise_iff _ _).mp h false)⟩
  intro x y _
  cases x <;> cases y <;> rfl

-- No test at an empty index can expose variation in a function-valued target.
example {X B C : Type} (b : X → B) (c : X → Empty → C) : Determines b c :=
  (Determines.pointwise_iff b c).mpr fun i => nomatch i

-- A concrete positive and negative verdict block any predicate on the coarser records.
example {X B : Type} (b : X → B) (p : X → Prop) {x y : X} (e : b x = b y)
    (yes : p x) (no : ¬ p y) : ¬ ∃ q : B → Prop, ∀ z, p z ↔ q (b z) :=
  fun factor => Determines.refute_verdict e yes no ((Determines.predicate_iff b p).mpr factor)

-- Extract the incompatible pair without assuming that each observation has a representative.
example {X B C : Type} (b : X → B) (c : X → C) (fail : ¬ Identification.Known b c) :
    ∃ x y, b x = b y ∧ c x ≠ c y :=
  (Determines.not_iff b c).mp fun h =>
    fail ((Identification.determination_equivalent_known b c).mp h)

end PhilLibTest.DeterminationReuse
