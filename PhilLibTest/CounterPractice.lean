import PhilLib.Action.Histories
import PhilLib.Action.Initiation
import PhilLib.Action.Intention
import PhilLib.Action.Reasons
import PhilLib.Aesthetics.Art
import PhilLib.Aesthetics.Judgment
import PhilLib.Ethics.Character
import PhilLib.Ethics.Complaints
import PhilLib.Ethics.Consequences
import PhilLib.Ethics.DoubleEffect
import PhilLib.Ethics.LiberalParadox
import PhilLib.Ethics.Obligation
import PhilLib.Ethics.Population
import PhilLib.Ethics.RightsScope
import PhilLib.Ethics.SocialChoice
import PhilLib.Ethics.UniversalLaw
import PhilLib.Law.Interpretation
import PhilLib.Law.Validity
import PhilLib.Metaethics.Embedding
import PhilLib.Metaethics.Realism
import PhilLib.Mind.Exclusion
import PhilLib.Mind.Identity
import PhilLib.Mind.Roles
import PhilLib.Politics.Distribution
import PhilLib.Politics.Entitlement
import PhilLib.Politics.Liberties
import PhilLib.Religion.Cosmological
import PhilLib.Religion.Design
import PhilLib.Religion.Evil

/-! Countermodel transport and sensitivity across practical arguments. -/

namespace PhilLibTest.CounterPractice

open PhilLib

section
open Deontic

-- Monadic satisfaction is equivalent to an actual omission at a local dead end.
-- argument: chisholm
example {W : Type} (R : Relation W) (go tell : Intension W) (w : W) :
    Monadic R go tell w ↔ ¬ go w ∧ ¬ ∃ v, R w v := by
  refine ⟨fun h => ⟨h.2.2.2,no_ideal h⟩,?_⟩
  rintro ⟨omission,empty⟩
  exact ⟨fun v e => (empty ⟨v,e⟩).elim,fun v e => (empty ⟨v,e⟩).elim,
    fun _ v e => (empty ⟨v,e⟩).elim,omission⟩
end

section
open Population

-- At the exact break-even size the lower quality group cannot win on total.
-- argument: addition
example (n m high : Nat) (hn : 0 < n) (hm : 0 < m) (hh : 1 < high) :
    (Total (uniform m 1 hm) (uniform n high hn) ∧
      Average (uniform n high hn) (uniform m 1 hm)) ↔ n * high < m := by
  rw [average_uniform]
  simp [Total,uniform,hh,Nat.mul_comm]
end

section
open SocialChoice Condorcet Candidate Sen

-- Any relation satisfying the three book demands leaves every candidate beaten.
-- argument: sen
example (r : Preference Candidate) (p : Unanimous (byRank rank₁) (byRank rank₃) r)
    (l : Decisive (byRank rank₁) b c r) (d : Decisive (byRank rank₃) a c r) :
    ∀ x, ∃ y, r y x := by
  have e := (same_constraints r).mp ⟨p,l,d⟩
  rintro (_ | _ | _)
  · exact ⟨c,e c a cycle.2.2⟩
  · exact ⟨a,e a b cycle.1⟩
  · exact ⟨b,e b c cycle.2.1⟩

-- Preserving majority victories in any irreflexive transitive relation is impossible.
-- argument: condorcet
example {A : Type} (f : Candidate → A) (r : Preference A)
    (ir : ∀ x, ¬ r x x) (tr : ∀ x y z, r x y → r y z → r x z) :
    ¬ ∀ x y, social x y → r (f x) (f y) := by
  intro h
  exact ir _ (tr _ _ _ (tr _ _ _ (h a b cycle.1) (h b c cycle.2.1)) (h c a cycle.2.2))
end

section
open MindBody

-- One co-instantiation model preserves material bearers and defeats kind identity.
-- argument: mental-kinds
example : Token coinstantiated ∧ ¬ Identity coinstantiated :=
  ⟨realized_token _ coincident.1,fun h => type_conflict.incompatible ⟨_,coincident.2,h⟩⟩
end

section
open Machine

-- The substrate label can change with no change in the output on any finite sequence.
-- argument: latch
example (b : Bool) :
    trace latch (b,false) = trace latch (b,true) ∧
    ¬ Functional latch (fun s => s.2) :=
  ⟨trace_role latch _ _ rfl,fun h => Bool.false_ne_true (h (b,false) (b,true) rfl)⟩
end

section
open Exclusion

-- Exclusion only against the selected mental cause already suffices.
-- argument: exclusion-causes
example {K : Type} (e : Episode K) (c : Closed e) (x : K) (s : e.sufficient x)
    (unique : e.sufficient x → ∀ y, e.sufficient y → e.physical y → x = y) : e.physical x := by
  obtain ⟨y,t,p⟩ := c
  exact (unique s y t p).symm ▸ p
end

section
open Cosmological

-- One root suffices for this consequence of the local explanatory principle.
-- argument: contingent-chain
example {D : Type} (a : Account D) (p : PSR a) (r : ∃ x, Root a x) :
    ¬ ∀ x, a.contingent x := by
  obtain ⟨x,h⟩ := r
  exact fun c => (psr_iff a).mp p x h (c x)
end

section
open Design

-- Both rival rates stay fixed while extra weight on the weaker one reverses the pool.
-- argument: pooled-rivals
example :
    let d : Block := ⟨1,1,by decide⟩
    let best : Block := ⟨2,0,by decide⟩
    let small : Block := ⟨0,1,by decide⟩
    let large : Block := ⟨0,3,by decide⟩
    Beats best d ∧ Beats (pool best small) d ∧ Beats d (pool best large) := by
  intro d best small large
  unfold Beats
  decide +revert
end

section
open Evil

-- Only the knowledge and power concerning this very instance enter the objection.
-- argument: permission-and-evidence
example {E : Type} (s : Situation E) (e : E) (o : s.occurs e)
    (k : s.known e) (p : s.preventable e) (g : ¬ s.reason e) : ¬ Good s :=
  fun h => g (h e o k p)
end

section
open Consequences

-- Replacing just the first prescription of the winning code yields local optimality.
-- argument: uniform-code
example {A : Type} (u v : A → Nat) (ok : Code A → Prop) (r : Code A)
    (h : Optimal ok u v r) (allowed : ∀ a, ok (a,r.2)) : Best u r.1 := by
  intro a
  exact Nat.le_of_add_le_add_right (h.2 (a,r.2) (allowed a))
end

section
open Population

-- Both strict comparisons reverse exactly in the positive subaverage interval.
-- argument: addition-menu
example (p : Population.Population) (w : Nat) :
    (Total (extend p w) p ∧ Average p (extend p w)) ↔
      0 < w ∧ w * p.size < p.welfare := by
  rw [total_addition, average_decline]
end

section
open Complaints

-- The burden reversal persists on an entire interval and fails at both endpoints.
-- argument: distributed-burdens
example (k m : Nat) :
    (SumBetter (k,0) (m,m) ∧ MaxBetter (m,m) (k,0)) ↔ m < k ∧ k < 2 * m := by
  unfold SumBetter MaxBetter
  simp only
  omega
end

section
open UniversalLaw

-- Holding one exempt person fixed restores viability even with a needy borrower.
-- argument: loan-in-need
example : Viable (loan (fun i : Bool => i = true)) ∧ ¬ Viable (loan (fun _ : Bool => True)) :=
  ⟨fun _ _ => ⟨false,Bool.false_ne_true⟩,fun h => (h true trivial).elim fun _ n => n trivial⟩
end

section
open Character

-- Pulling back to observed circumstances transfers a disposition exactly for full coverage.
-- argument: unseen-motives
example {C S : Type} (sample : S → C) :
    (∀ p : Profile C, (∀ s, ActsWell p (sample s)) → Disposed p) ↔
      ∀ c, ∃ s, sample s = c := by
  constructor
  · intro h
    apply (coverage (fun c => ∃ s, sample s = c)).mp
    exact fun p acts => h p (fun s => acts _ ⟨s,rfl⟩)
  · intro full p acts c
    obtain ⟨s,rfl⟩ := full c
    exact acts s
end

section
open Intention

-- Restoring Davidson's unforeseen alert changes foresight without changing intentions.
-- argument: illuminating
example :
    let p := {lamp with foreseen := fun d => d ≠ .alert}
    ¬ p.foreseen .alert ∧ lamp.foreseen .alert ∧
      Comparison.Equivalent (Intended p) (Intended lamp) := by
  intro p
  refine ⟨fun h => h rfl,trivial,fun d => ⟨?_,?_⟩⟩
  · exact (preserves_iff p lamp).mpr
      ⟨fun x h => .goal x h,fun _ _ e _ h => .means e h⟩ d
  · exact (preserves_iff lamp p).mpr
      ⟨fun x h => .goal x h,fun _ _ e _ h => .means e h⟩ d
end

section
open DoubleEffect

-- The adopted route and actual mediation are separate vetoes in the two-route model.
-- argument: mistaken-mediation
example (a v p : Prop) : Permitted (routes a v p) ↔ ¬ a ∧ ¬ v ∧ p := by
  unfold Permitted
  rw [routes_side]
  simp [Direct,routes]
end

section
open Reasons

-- A single deviant causal influence defeats the unrestricted equivalence.
-- argument: deviant-guidance
example {R : Type} (m : Episode R) (r : R) (t : m.taken r) (c : m.causes r)
    (g : ¬ m.guides r) : ¬ Comparison.Equivalent (Motive m) (Causal m) :=
  fun eq => g ((nondeviance m).mp eq r t c)
end

section
open Initiation

-- Only exclusion across producer categories is needed to bar joint production.
-- argument: joint-production
example {A E : Type} (m : Process A E)
    (sep : ∀ a e, m.produces (.inl a) m.target → ¬ m.produces (.inr e) m.target)
    (h : Agent m) : ¬ Event m := by
  obtain ⟨a,p⟩ := h
  rintro ⟨e,q⟩
  exact sep a e p q
end

section
open Histories

-- A standby policy erases the act contrast while retaining distinct future branches.
-- argument: branch-readout
example :
    let m := branches id (Agency.result Agency.standby)
    Settled m ∧ ¬ Deterministic m := by
  intro m
  refine ⟨(settled_iff _).mpr ?_,fun h => Bool.false_ne_true (h false true rfl)⟩
  intro x y _
  cases x <;> cases y <;> rfl
end

section
open MoralClaims

-- At fixed bivalence, switching stance can remove success while preserving cognition.
-- argument: stance-dependent
example (p : Prop) :
    Minimal (report id p) ∧ ¬ Invariant (report id p) ∧
      Error {report id p with actual := false} := by
  refine ⟨⟨cognitive_report ..,(),rfl⟩,?_,?_,fun _ => rfl⟩
  · intro h
    have bad : some false = some true := congrFun (h false true) ()
    cases bad
  · exact cognitive_report id p
end

section
open NormEmbedding

-- Detachment can survive an antecedent that is strictly weaker than the standalone claim.
-- argument: norm-embedding
example :
    (∀ (q : Bool → Prop) (w : Bool), w = true → (True → q w) → q w) ∧
      ¬ Comparison.Implies (fun _ : Bool => True) (fun b => b = true) :=
  ⟨fun _ _ _ h => h trivial,fun h => Bool.false_ne_true (h false trivial)⟩

-- One factual profile with only dissenting standards prevents factual preservation.
-- argument: norm-correlation
example {F N : Type} (n : N) (live : Point F N → Prop) (f : F → Prop)
    (p : factual live f) (blocked : ∀ s, live (f,s) → ¬ s n) :
    ¬ Comparison.Equivalent (factual (update live (.atom (.inr n)))) (factual live) := by
  intro eq
  obtain ⟨s,h,a⟩ := (factual_iff n live).mp eq f p
  exact blocked s h a
end

section
open Civic

-- At equal schedules, a guarantee at one citizen suffices for all citizens.
-- argument: liberty-schedule
example {C L : Type} (i : C) (basic : L → Prop) (s : C → L → Prop) (same : Equal s) :
    Scheme basic s ↔ ∀ l, basic l → s i l := by
  refine ⟨fun h => h.2 i,fun h => ⟨same,?_⟩⟩
  intro j l b
  rw [same j i]
  exact h l b
end

section
open Fairness

-- If the only feasible scheme lacks opportunity, the chosen scheme need not be eligible.
-- argument: priority-gates
example :
    let x : Scheme := ⟨True,False,(1,1)⟩
    Chosen (fun y => y = x) x ∧ ¬ Eligible x := by
  intro x
  refine ⟨⟨rfl,?_⟩,fun h => h.2⟩
  rintro _ rfl (h | h | h)
  · exact h.2 h.1
  · exact h.1.2
  · exact h.1.2
end

section
open Title

-- With arbitrary transfers but no rectification, an invalid origin still defeats title.
-- argument: chain-of-title
example {P : Type} (x : P) (ts : List (Transfer P)) : ¬ Valid ⟨x,False,ts⟩ :=
  fun h => ((path_iff x False ts _).mp h).1
end

section
open Recognition

-- A gravity filter can preserve practical authority while changing legal membership.
-- argument: unjust-rule
example {N : Type} (s : System N) (n : N) (src : s.source n) (g : s.grave n) :
    let t := {s with qualifies := fun x => ¬ s.grave x}
    Comparison.Equivalent (Incorporated t) (Authority s) ∧ t.source n ∧ ¬ Incorporated t n :=
  ⟨fun _ => Iff.rfl,src,fun h => h.2 g⟩

-- Barring a required act defeats both routes, even with a collateral demand.
-- argument: collateral-reason
example {N : Type} (s : System N) (c : Circumstances N) (n : N) (h : c.collateral n) :
    Required s c n ↔ ¬ c.barred n :=
  ⟨fun r => r.2,fun unbarred => ⟨.inr h,unbarred⟩⟩
end

section
open Statute

-- A shared reading alone blocks opposite secure answers on this one issue.
-- argument: contested-reading
example {R : Type} (m n : Method R) (q : R → Prop) (x : R) (hm : m.val x)
    (hn : n.val x) (h : Secure m q) : ¬ Secure n (fun r => ¬ q r) :=
  fun k => k x hn (h x hm)
end

section
open Art

-- Every later candidate agrees across the two tests exactly when its two flags agree.
-- argument: art-lineage
example (b : Bool × Bool) :
    (Institutional sample (some b) ↔ Historical sample (some b)) ↔ b.1 = b.2 := by
  rw [conferred,precedent]
  rcases b with ⟨x,y⟩
  cases x <;> cases y <;> decide
end

section
open Taste

-- A difference of contextual verdict at fixed form requires different categories.
-- argument: critical-category
example {W F C V : Type} (f : W → F) (c : W → C) (v : W → V)
    (h : Contextual f c v) (x y : W) (same : f x = f y) (diff : v x ≠ v y) :
    c x ≠ c y :=
  fun eq => diff (h x y (Prod.ext same eq))
end

end PhilLibTest.CounterPractice
