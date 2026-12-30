import PhilLib.Logic.ConditionalCalculus
import PhilLib.Logic.Defeasible
import PhilLib.Logic.Paraconsistency
import PhilLib.Logic.TemporalApplications

/-! Cross-check the P2 logical distinctions with explicit witnesses. -/

namespace PhilLibTest.LogicCompletion

open PhilLib Comparison

section Relevant
open Relevance

example : ¬ Theorem (.imp (.conj (.atom true) (.neg (.atom true))) (.atom false)) := by
  intro h
  obtain ⟨x, a, b⟩ := variable_sharing
    (.conj (.atom true) (.neg (.atom true)), .atom false) h
  change x = true ∨ x = true at a
  change x = false at b
  exact Bool.false_ne_true (b.symm.trans (a.elim id id))

example : ¬ Theorem (.imp (.atom true) (.imp (.atom false) (.atom false))) := by
  intro h
  obtain ⟨x, a, b⟩ := variable_sharing (.atom true, .imp (.atom false) (.atom false)) h
  change x = true at a
  change x = false ∨ x = false at b
  exact Bool.false_ne_true ((b.elim id id).symm.trans a)

example (p : ManyValued.Formula Bool) :
    Theorem (.imp (embed p) (embed p)) :=
  (first_degree (p, p)).mpr (ManyValued.identity .fde p)

example : ¬ Theorem (.imp (embed (.conj ManyValued.p (.neg ManyValued.p)))
    (embed ManyValued.q)) :=
  fun h => ManyValued.glut_refutes_explosion (L := .fde) trivial trivial
    ((first_degree (.conj ManyValued.p (.neg ManyValued.p), ManyValued.q)).mp h)

-- A glut at the normal site need not support an unrelated atom there.
example : ∃ v : Bool → Intension Bool, eval twins v (.atom true) false ∧
    eval twins v (.neg (.atom true)) false ∧ ¬ eval twins v (.atom false) false :=
  ⟨fun a w => a = true ∧ w = false, ⟨rfl, rfl⟩,
    fun h => Bool.false_ne_true h.2.symm, fun h => Bool.false_ne_true h.1⟩

end Relevant

section Structural
open ManyValued

example : ¬ Detaches .lp :=
  fun h => (paraconsistent_iff _).mpr (.inl rfl) ((detaches_iff _).mp h)

example : ¬ DisjunctiveSyllogism .fde :=
  fun h => (paraconsistent_iff _).mpr (.inr rfl) ((syllogism_iff _).mp h)

example (x y : Formula Bool) : Consequence .lp ⟨[y, x], x⟩ :=
  premise_inclusion (fun _ e => .tail y e) (identity _ _)

example (x y : Formula Bool) : Consequence .fde ⟨[x, y], x⟩ :=
  cut (Γ := [x]) (Δ := [y]) (identity _ x)
    (premise_inclusion (fun _ e => by
      rw [List.mem_singleton] at e
      subst_vars
      exact .head _) (identity _ x))

example : Consequence .lp ⟨[.neg q], .neg q⟩ :=
  substitution (fun _ : Bool => .neg q) _ (identity _ p)

end Structural

section Conditionals
open CK

example (a b : Formula Bool) : Basic (.would a (.imp b b)) :=
  CK.necessitate _ (.taut fun _ h => h)

example (a b : Formula Bool) : Basic (.imp (.would a b) (.would a b)) :=
  .rcea b (.taut fun _ h => h) (.taut fun _ h => h)

example : ¬ Basic (.would (.atom ()) (.atom ())) := by
  intro h
  exact sound h (fun _ _ _ => True) (fun _ _ => False) (fun _ e => False.elim e)
    () () trivial

example : ¬ Basic (.imp (.would (.atom true) (.atom false)) (.imp (.atom true) (.atom false))) := by
  intro h
  have bad := sound h (fun (_ : Unit) _ _ => False) (fun b _ => b = true)
    (fun _ e => False.elim e)
  exact Bool.false_ne_true (bad () (fun _ e => False.elim e) rfl)

open Defeasible

example : Cumulative (minimal partialOrder) ∧ ¬ Rational (minimal partialOrder) :=
  ⟨smooth_cumulative partial_smooth, partial_not_rational⟩

example : Strict (restrict (Regular (W := Option Bool)) Monotone) (restrict Regular Cautious) :=
  monotone_strict.trans rational_strict

example : Rational (Counterfactual.closest Counterfactual.ThreeWorlds.distance none) :=
  ranked_rational _ _

end Conditionals

section Tenses
open Tense

example (a : Tense.Formula Bool) : Derives (.imp a (.box .past (sometime .future a))) :=
  .hf a

example : ¬ Dense (fun i j : Nat => i < j) := by
  intro d
  obtain ⟨k, h, g⟩ := d 0 1 (by decide)
  omega

example : ¬ F (fun x y : Nat => x < y) (fun t => t = 0) 0 :=
  fun ⟨_, h, e⟩ => Nat.lt_irrefl 0 (e ▸ h)

example : LinF (reverse Time.Examples.delayed.before) := cone_past _

example : ¬ Implies (Exchange (D := Unit) (fun _ _ : Bool => False))
    TemporalOntology.Eternalism :=
  fun h => ((exchange_iff _).mp h false true).elim Bool.false_ne_true (fun a => a.elim id id)

end Tenses

section Traces
open LTL

example (n : Nat) : ¬ Next (through n) (fun _ => True) n :=
  fun h => Nat.not_succ_le_self _ h.1

example (n : Nat) : WeakNext (through n) (fun _ => False) n :=
  Nat.not_succ_le_self _

example : WeakUntil infinite (fun _ => True) (fun _ => False) 0 ∧
    ¬ Until infinite (fun _ => True) (fun _ => False) 0 :=
  ⟨.inr fun _ _ _ => trivial, fun ⟨_, _, _, b, _⟩ => b⟩

example (n : Nat) : Until (through n) (fun _ => False) (fun k => k = n) n :=
  (last_until n _ _).mpr rfl

example (p : Intension Nat) (n : Nat) :
    Recurs (through n) p ↔ Stabilizes (through n) p := finite_limit n p

example : ¬ Implies (Recurs infinite) (Stabilizes infinite) :=
  fun h => not_implies_iff.mpr infinite_limit.converseFails h

open Language.RevisionTruth

example (h : Name → Prop) :
    Recurs infinite (stream exampleScheme h .liar) ∧
      Recurs infinite (fun k => ¬ stream exampleScheme h .liar k) :=
  liar_recurs exampleScheme (i := .liar) rfl h

example (h : Name → Prop) :
    ¬ (Recurs infinite (stream exampleScheme h .teller) ∧
      Recurs infinite (fun k => ¬ stream exampleScheme h .teller k)) :=
  fun both => (oscillation_iff _ _ _).mpr both ((teller exampleScheme rfl).1 h)

end Traces

end PhilLibTest.LogicCompletion
