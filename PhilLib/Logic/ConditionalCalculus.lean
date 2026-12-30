import PhilLib.Logic.Conditionals

/-!
# CK on extensional selection functions

RCEA replaces provably equivalent antecedents in either direction. RCK lifts
a finite list of premises to conditionals with a common antecedent. Curried
material implications encode the list. The empty case matters.
-/

namespace PhilLib.CK

open Comparison Counterfactual

/-- Separate material implication from the conditional under study. -/
inductive Formula (A : Type) where
  | atom (a : A)
  | bot
  | imp (a b : Formula A)
  | would (a b : Formula A)

variable {A W : Type}

/-- Nested conditionals can supply both the antecedent and the consequent. -/
def eval (s : Selection W) (v : A → Intension W) : Formula A → Intension W
  | .atom a => v a
  | .bot => fun _ => False
  | .imp p q => fun w => eval s v p w → eval s v q w
  | .would p q => Would s (eval s v p) (eval s v q)

/-- Evaluate the classical propositional skeleton, treating conditionals as units. -/
def propEval (v : Formula A → Prop) : Formula A → Prop
  | .bot => False
  | .imp a b => propEval v a → propEval v b
  | p => v p

/-- A curried implication from a finite list of premises. -/
def chain (ps : List (Formula A)) (q : Formula A) := ps.foldr Formula.imp q

/-- CK with optional global axioms. Supply the reverse direction of RCEA
by interchanging the two input proofs. -/
inductive Derives (extra : Formula A → Prop) : Formula A → Prop where
  | taut {p} : (∀ v, propEval v p) → Derives extra p
  | ax {p} : extra p → Derives extra p
  | mp {p q} : Derives extra (.imp p q) → Derives extra p → Derives extra q
  | rcea {p q} (c) : Derives extra (.imp p q) → Derives extra (.imp q p) →
      Derives extra (.imp (.would p c) (.would q c))
  | rck (a) {ps : List (Formula A)} {c} : Derives extra (chain ps c) →
      Derives extra (chain (ps.map (Formula.would a)) (.would a c))

/-- CK without additional axioms. -/
def Basic : Formula A → Prop := Derives (fun _ => False)

/-- The classical skeleton reproduces evaluation at a point. -/
theorem prop_eval (s : Selection W) (v : A → Intension W) (w : W) (p : Formula A) :
    propEval (fun f => eval s v f w) p ↔ eval s v p w := by
  induction p with
  | imp _ _ ih ik => exact imp_congr ih ik
  | _ => exact Iff.rfl

/-- All premises in a chain are tested at one and the same point. -/
theorem chain_iff (s : Selection W) (v : A → Intension W) (w : W)
    (ps : List (Formula A)) (c : Formula A) :
    eval s v (chain ps c) w ↔ ((∀ p, p ∈ ps → eval s v p w) → eval s v c w) := by
  induction ps with
  | nil => exact ⟨fun h _ => h, fun h => h (fun _ e => nomatch e)⟩
  | cons a as ih =>
    constructor
    · exact fun h g => ih.mp (h (g _ (.head _))) (fun _ e => g _ (.tail _ e))
    · intro h ha
      apply ih.mpr
      intro rest
      apply h
      intro p hp
      rcases List.mem_cons.mp hp with rfl | e
      · exact ha
      · exact rest p e

/-- Soundness of the two conditional rules and all propositional steps.
The proof of RCK applies the premise at the selected world. -/
theorem sound {extra : Formula A → Prop} {p : Formula A} (h : Derives extra p)
    (s : Selection W) (v : A → Intension W)
    (base : ∀ q, extra q → Valid (eval s v q)) : Valid (eval s v p) := by
  induction h with
  | taut h => exact fun w => (prop_eval s v w _).mp (h _)
  | ax h => exact base _ h
  | mp _ _ ih ik => exact fun w => ih w (ik w)
  | @rcea p q c _ _ ih ik =>
    have same : eval s v p = eval s v q := funext fun w => propext ⟨ih w, ik w⟩
    intro w
    simp only [eval, same, imp_self]
  | @rck a ps c _ ih =>
    intro w
    apply (chain_iff s v w _ _).mpr
    intro g u e
    apply (chain_iff s v u ps c).mp (ih u)
    intro b hb
    exact g (.would a b) (List.mem_map.mpr ⟨b, hb, rfl⟩) u e

/-- With no premises RCK permits any antecedent before a theorem. -/
theorem necessitate {p : Formula A} (a : Formula A) (h : Basic p) : Basic (.would a p) :=
  .rck a (ps := []) (c := p) h

/-- With one premise the consequent position preserves provable implication. -/
theorem consequent {p q : Formula A} (a : Formula A) (h : Basic (.imp p q)) :
    Basic (.imp (.would a p) (.would a q)) :=
  .rck a (ps := [p]) (c := q) h

/-- With two premises RCK internalizes distribution over material implication. -/
theorem distribution (a p q : Formula A) :
    Basic (.imp (.would a (.imp p q)) (.imp (.would a p) (.would a q))) :=
  .rck a (ps := [.imp p q, p]) (c := q) (.taut fun _ h => h)

/-- Two common additions to CK. ID tests success and MP tests weak centering. -/
inductive Extension where
  | id | mp

/-- Each extension contains every substitution instance of its schema. -/
def extra : Extension → Formula A → Prop
  | .id => fun f => ∃ a, f = .would a a
  | .mp => fun f => ∃ a b, f = .imp (.would a b) (.imp a b)

/-- All derivations in the chosen extension hold for every valuation on this selection. -/
def Validates (A : Type) (e : Extension) (s : Selection W) :=
  ∀ p : Formula A, Derives (extra e) p → ∀ v, Valid (eval s v p)

/-- Every selected world satisfies the antecedent. -/
def Success (s : Selection W) := ∀ w p u, s w p u → p u

/-- A world satisfying the antecedent is among its own selections. -/
def Centered (s : Selection W) := ∀ w (p : Intension W), p w → s w p w

/-- The identity extension is sound on a selection exactly when it is successful. -/
theorem id_iff (x : A) :
    Equivalent (Validates (W := W) A .id) Success := by
  intro s
  constructor
  · exact fun h w p => h _ (.ax ⟨.atom x, rfl⟩) (fun _ => p) w
  · intro h p d v
    apply sound d s v
    rintro _ ⟨a, rfl⟩
    exact fun w => h w (eval s v a)

/-- Two distinct letters let the consequent name the selected set itself. -/
theorem mp_iff :
    Equivalent (Validates (W := W) Bool .mp) Centered := by
  intro s
  constructor
  · intro h w p hp
    let v : Bool → Intension W := fun b => if b then p else s w p
    exact h _ (.ax ⟨.atom true, .atom false, rfl⟩) v w (fun _ e => e) hp
  · intro h p d v
    apply sound d s v
    rintro _ ⟨a, b, rfl⟩
    exact fun w hab ha => hab w (h w (eval s v a) ha)

/-- On ranked selections the proof system with MP recovers the familiar rank inequality. -/
theorem ranked_mp :
    Equivalent (fun r : W → W → Nat => Validates Bool .mp (closest r)) WeakCenter := by
  intro r
  apply (mp_iff _).trans
  exact ⟨fun h w u => (h w (fun _ => True) trivial).2 u trivial,
    fun h w _ a => ⟨a, fun u _ => h w u⟩⟩

/-- Four selection policies on one world separate success from weak centering. -/
theorem selection_independence : Independent (Success (W := Unit)) Centered := by
  let inverse : Selection Unit := fun w p _ => ¬ p w
  refine ⟨⟨⟨fun _ _ _ => False, fun _ _ _ e => False.elim e,
    fun h => h () (fun _ => True) trivial⟩,
    ⟨fun _ _ _ => True, fun _ _ _ => trivial, fun h => h () (fun _ => False) () trivial⟩⟩,
    ⟨fun _ p u => p u, fun _ _ _ e => e, fun _ _ e => e⟩,
    inverse, fun h => h () (fun _ => False) () id, fun h => h () (fun _ => True) trivial trivial⟩

/-- Theorem sets of CK+ID and CK+MP are independent. Each has a theorem absent
from the other, and both prove a tautology while neither proves falsity. -/
theorem extensions_independent :
    Independent (Derives (extra (A := Bool) .id)) (Derives (extra .mp)) := by
  obtain ⟨⟨⟨s, hs, ns⟩, ⟨t, ht, nt⟩⟩, ⟨u, hu, ku⟩, _⟩ := selection_independence
  refine ⟨⟨not_implies_iff.mp ?_, not_implies_iff.mp ?_⟩,
    ⟨.imp .bot .bot, .taut fun _ h => h, .taut fun _ h => h⟩,
    ⟨.bot, fun h => (id_iff true u).mpr hu _ h (fun _ _ => False) (),
      fun h => (mp_iff u).mpr ku _ h (fun _ _ => False) ()⟩⟩
  · exact fun inc => nt ((id_iff true t).mp fun p h => (mp_iff t).mpr ht p (inc p h))
  · exact fun inc => ns ((mp_iff s).mp fun p h => (id_iff true s).mpr hs p (inc p h))

/-- Unrestricted strengthening of antecedents has a concrete countermodel
even for centered distance rankings with successful selection. -/
theorem no_strengthening :
    ¬ Basic (A := Bool)
      (.imp (.would (.imp .bot .bot) (.atom false)) (.would (.atom true) (.atom false))) := by
  let v : Bool → Intension (Option Bool) := fun b w => if b then w ≠ none else w = none
  intro h
  have z := sound h (closest ThreeWorlds.distance) v (fun _ e => False.elim e) none
  have impossible : some true = (none : Option Bool) := z (by
    intro u e
    have a : ThreeWorlds.distance none u ≤ ThreeWorlds.distance none none :=
      e.2 none (fun f => f)
    cases u with
    | none => rfl
    | some b => simp [ThreeWorlds.distance] at a) (some true) (ThreeWorlds.selected true)
  cases impossible

end PhilLib.CK
