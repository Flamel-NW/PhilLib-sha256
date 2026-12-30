import PhilLib.Social.Strategy

/-!
# Restricted ranges in the manipulation theorem

Only alternatives attainable by some report can matter to incentives.
Promote the range as a block and retain its internal ordering. This gives
a rule onto the range to which the Arrow reduction applies.
-/

namespace PhilLib.SocialChoice
open Comparison

variable {A V : Type}

/-- Restrict an order to a subset of candidates. The inclusion is injective
even if the eligible set is empty or leaves some candidates out. -/
def Ballot.inside (p : Ballot A) (s : A → Prop) : Ballot {x // s x} where
  above x y := p.above x.val y.val
  law := p.law.pullback Subtype.val (fun _ _ => Subtype.ext)

/-- Rank eligible candidates first, filling out the complement with a given ballot. -/
noncomputable def Ballot.extend (s : A → Prop) (base : Ballot A)
    (p : Ballot {x // s x}) : Ballot A := by
  classical
  refine ⟨fun x y => if hx : s x then
    (if hy : s y then p.above ⟨x,hx⟩ ⟨y,hy⟩ else True)
    else ¬ s y ∧ base.above x y, ?_⟩
  constructor
  · intro x
    by_cases a : s x
    · simpa [a] using p.law.irrefl ⟨x,a⟩
    · simpa [a] using base.law.irrefl x
  · intro x y z
    by_cases a : s x <;> by_cases b : s y <;> by_cases c : s z <;> simp [a,b,c]
    · exact fun h k => p.law.trans h k
    · exact fun h k => base.law.trans h k
  · intro x y ne
    by_cases a : s x <;> by_cases b : s y <;> simp [a,b]
    · exact p.law.total (fun e => ne (congrArg Subtype.val e))
    · exact base.law.total ne

/-- Comparisons made within the given range survive extension in both directions. -/
theorem Ballot.extend_iff {s : A → Prop} (base : Ballot A) (p : Ballot {x // s x})
    (x y : {x // s x}) :
    (Ballot.extend s base p).above x y ↔ p.above x y := by
  rcases x with ⟨x,hx⟩
  rcases y with ⟨y,hy⟩
  simp only [Ballot.extend, dite_eq_left hx, dite_eq_left hy]

/-- The range certificate records exactly the outcomes attainable by some profile. -/
def RangeIs (s : A → Prop) (f : Choice V A) := ∀ x, s x ↔ ∃ p, f p = x

/-- One voter obtains their best attainable outcome at every profile. -/
def RangeTop (s : A → Prop) (f : Choice V A) :=
  ∃ i, ∀ p y, s y → y ≠ f p → (p i).above (f p) y

variable {s : A → Prop} {f : Choice V A}

/-- The chosen alternative is in the range. -/
theorem RangeIs.mem (e : RangeIs s f) (p : Profile V A) : s (f p) := (e _).mpr ⟨p, rfl⟩

/-- Restrict reports and outputs to the rule's attainable alternatives. -/
noncomputable def narrow (base : Ballot A) (e : RangeIs s f) : Choice V {x // s x} :=
  fun p => ⟨f (fun i => Ballot.extend s base (p i)), e.mem _⟩

/-- If the rule is monotone, promoting its entire range preserves the winner. -/
theorem narrow_same (base : Ballot A) (e : RangeIs s f) (mono : MonotoneChoice f)
    (p : Profile V A) : (narrow base e (fun i => (p i).inside s)).val = f p := by
  apply mono
  intro i y a
  by_cases hy : s y
  · exact (Ballot.extend_iff base ((p i).inside s) ⟨_,e.mem p⟩ ⟨y,hy⟩).mpr a
  · simp [Ballot.extend, e.mem p, hy]

/-- Strategy-proofness on the original domain supplies both hypotheses of the onto theorem. -/
theorem narrow_strategy (base : Ballot A) (e : RangeIs s f) (r : Roll V) (sp : StrategyProof f) :
    Onto (narrow base e) ∧ StrategyProof (narrow base e) := by
  constructor
  · intro x
    obtain ⟨p, h⟩ := (e x).mp x.property
    exact ⟨fun i => (p i).inside s, Subtype.ext
      ((narrow_same base e (strategy_monotone r _ sp) p).trans h)⟩
  · intro p q i same a
    exact sp (fun j => Ballot.extend s base (p j)) (fun j => Ballot.extend s base (q j)) i
      (fun j ne => congrArg _ (same j ne))
      ((Ballot.extend_iff base (p i) (narrow base e q) (narrow base e p)).mpr a)

/-- Gibbard–Satterthwaite for any range with at least three alternatives.
The dictatorship conclusion and its converse concern only attainable outcomes. -/
theorem range_iff (s : A → Prop) (d : Agenda {x // s x}) (base : Ballot A) (r : Roll V) :
    Equivalent (fun f : Choice V A => RangeIs s f ∧ StrategyProof f)
      (fun f => RangeIs s f ∧ RangeTop s f) := by
  intro f
  constructor
  · rintro ⟨e, sp⟩
    obtain ⟨i, top⟩ := (gibbard d r _).mp (narrow_strategy base e r sp)
    refine ⟨e, i, ?_⟩
    intro p y sy ne
    let q := fun i => (p i).inside s
    have a : (narrow base e q).val = f p := narrow_same base e (strategy_monotone r _ sp) p
    have b : (p i).above (narrow base e q).val y :=
      top q ⟨y,sy⟩ (fun eq => ne ((congrArg Subtype.val eq).trans a))
    exact a ▸ b
  · rintro ⟨e, i, top⟩
    refine ⟨e, ?_⟩
    intro p q j same gain
    have ne : f q ≠ f p := by
      intro a
      rw [a] at gain
      exact (p j).law.irrefl _ gain
    have m := top p _ (e.mem q) ne
    by_cases ij : i = j
    · subst j
      exact (p i).law.asym gain m
    have n := top q _ (e.mem p) ne.symm
    rw [← same i ij] at n
    exact (p i).law.asym n m

/-- A binary ballot naming its preferred alternative. -/
def binary (x : Bool) : Ballot Bool where
  above a b := a = x ∧ b ≠ x
  law := by
    cases x <;> constructor
    all_goals intros; grind [cases Bool]

/-- Either voter can secure true by supporting it. -/
noncomputable def veto (p : Profile Bool Bool) : Bool := by
  classical
  exact if ∃ i, (p i).above true false then true else false

/-- The binary rule is strategy-proof. A flip toward true would have been
available at the truthful profile. A flip away from true requires that the
only supporter prefers false, contradicting their ballot. -/
theorem veto_strategy : StrategyProof veto := by
  intro p q i agree gain
  classical
  unfold veto at gain
  split at gain <;> split at gain
  · exact (p i).law.irrefl _ gain
  · rename_i _ no
    exact no ⟨i,gain⟩
  · rename_i no yes
    obtain ⟨j, a⟩ := yes
    by_cases e : j = i
    · subst j
      exact (p i).law.asym a gain
    · exact no ⟨j, (agree j e) ▸ a⟩
  · exact (p i).law.irrefl _ gain

/-- The range-size hypothesis cannot be dropped even when every candidate is attainable. -/
theorem binary_exception :
    Separates (fun f : Choice Bool Bool => Onto f ∧ StrategyProof f) ChoosesTop := by
  refine ⟨veto, ⟨?_, veto_strategy⟩, ?_⟩
  · intro x
    refine ⟨fun _ => binary x, ?_⟩
    cases x <;> simp [veto, binary]
  · rintro ⟨i, h⟩
    let p : Profile Bool Bool := fun j => binary (j != i)
    have a : veto p = true := by
      unfold veto
      apply ite_eq_left
      exact ⟨!i, by cases i <;> simp [p, binary]⟩
    have b := h p false (by rw [a]; decide)
    rw [a] at b
    simp [p, binary] at b

/-- On an infinite binary electorate a strategy-proof rule can abandon the winner after infinitely many favorable changes. -/
theorem infinite_separation : ∃ f : Choice Nat Bool, StrategyProof f ∧ ¬ MonotoneChoice f := by
  classical
  let tailRule : Choice Nat Bool := fun p =>
    if ∀ n, ∃ i, n < i ∧ (p i).above false true then true else false
  refine ⟨tailRule,?_⟩
  constructor
  · intro p q i e
    have same : tailRule q = tailRule p := by
      unfold tailRule
      have u : (∀ n, ∃ j, n < j ∧ (q j).above false true) ↔
          (∀ n, ∃ j, n < j ∧ (p j).above false true) := by
        constructor <;> intro h n <;> obtain ⟨j,a,b⟩ := h (n+i) <;>
          refine ⟨j,by omega,?_⟩
        · rw [e j (by omega)]
          exact b
        · rw [← e j (by omega)]
          exact b
      split <;> split
      · rfl
      · rename_i t n
        exact False.elim (n (u.mp t))
      · rename_i n t
        exact False.elim (n (u.mpr t))
      · rfl
    rw [same]
    exact (p i).law.irrefl _
  · intro m
    let p := fun _ : Nat => binary false
    let q := fun _ : Nat => binary true
    have a : tailRule p = true := by
      unfold tailRule
      exact ite_eq_left (fun n => ⟨n+1,Nat.lt_succ_self _,rfl,Ne.symm Bool.false_ne_true⟩)
    have b : tailRule q = false := by simp [tailRule,q,binary]
    have c := m p q (by rw [a]; intro i y h; exact False.elim (Bool.false_ne_true h.1.symm))
    exact Bool.false_ne_true (b.symm.trans (c.trans a))

end PhilLib.SocialChoice
