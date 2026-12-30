import PhilLib.Logic.Comparison
import PhilLib.Logic.MinimalConflict
import PhilLib.Logic.Determination

/-!
# Transferring counterexamples

For a fixed question only the relevant witnesses need representatives.
Requiring this for arbitrary predicates is substantially stronger. For a change
of vocabulary it is enough to preserve the premise and reflect the conclusion
at the witness. Observational underdetermination requires a pair of models.
-/

namespace PhilLib.Comparison

universe u v w x y z
variable {M : Type u} {N : Type v} {P Q R : M → Prop}

/-- An admissible presentation reaches at least one point of the given region. -/
def Hits (f : N → M) (region : M → Prop) := ∃ n, region (f n)

/-- Only the region refuting the implication needs a representative. -/
theorem separation_iff_hits (f : N → M) :
    Separates (P ∘ f) (Q ∘ f) ↔ Hits f (fun m => P m ∧ ¬ Q m) := Iff.rfl

/-- Under a valid implication strictness requires representatives on both
sides of the stronger predicate inside the weaker one. -/
theorem strict_iff_hits (h : Implies P Q) (f : N → M) :
    Strict (P ∘ f) (Q ∘ f) ↔ Hits f P ∧ Hits f (fun m => Q m ∧ ¬ P m) :=
  ⟨fun s => ⟨s.witness,s.converseFails⟩,fun p => ⟨h.pullback f,p.2,p.1⟩⟩

/-- Incompatibility descends automatically. Either separate possibility can disappear. -/
theorem conflict_iff_hits (h : ¬ Compatible P Q) (f : N → M) :
    Conflict (P ∘ f) (Q ∘ f) ↔ Hits f P ∧ Hits f Q :=
  ⟨fun c => ⟨c.left,c.right⟩,
    fun p => ⟨p.1,p.2,fun ⟨n,k⟩ => h ⟨f n,k⟩⟩⟩

/-- Joint impossibility descends, while minimality needs one representative
of each pair. No representatives of singletons or of the empty profile are needed. -/
theorem trilemma_iff_hits (h : ∀ m, P m → Q m → R m → False) (f : N → M) :
    Trilemma (P ∘ f) (Q ∘ f) (R ∘ f) ↔
      Hits f (fun m => P m ∧ Q m) ∧ Hits f (fun m => P m ∧ R m) ∧
        Hits f (fun m => Q m ∧ R m) :=
  ⟨fun t => ⟨t.pq,t.pr,t.qr⟩,fun p => ⟨p.1,p.2.1,p.2.2,fun n => h (f n)⟩⟩

/-- Surjectivity is necessary exactly for the uniform claim over every pair
of predicates. Singleton tests expose any omitted point. -/
theorem all_separations_iff (f : N → M) :
    (∀ A B : M → Prop, Separates A B → Separates (A ∘ f) (B ∘ f)) ↔
      ∀ m, ∃ n, f n = m := by
  constructor
  · intro all m
    obtain ⟨n,eq,_⟩ := all (fun x => x = m) (fun _ => False) ⟨m,rfl,id⟩
    exact ⟨n,eq⟩
  · exact fun onto _ _ s => s.pullback onto

/-- At a specified counterexample, two directions of translation suffice.
No assumptions on unrelated points, totality of the translation or
preservation of the conclusion in the forward direction are used. -/
theorem transfer_at {U V : N → Prop} {m : M} {n : N}
    (p : P m) (q : ¬ Q m) (keep : P m → U n) (reflect : V n → Q m) :
    U n ∧ ¬ V n := ⟨keep p,fun v => q (reflect v)⟩

/-- For a pair of rival explanations the new records must agree and the
new targets must still differ. The two bridges apply only to this pair. -/
theorem transfer_pair {A : Type w} {B : Type x} {C : Type y} {D : Type z}
    {record : M → A} {answer : M → B} {obs : N → C} {target : N → D}
    {a b : M} {c d : N} (same : record a = record b) (diff : answer a ≠ answer b)
    (keep : record a = record b → obs c = obs d)
    (reflect : target c = target d → answer a = answer b) :
    ¬ Determines obs target :=
  Determines.refute (keep same) (fun eq => diff (reflect eq))

/-- Coarsening the records and retaining all target distinctions along a map
suffice to transport a failure of determination. The converse would require
extra assumptions on pairs irrelevant to this particular failure. -/
theorem transfer_failure {A : Type w} {B : Type x} {C : Type y} {D : Type z}
    {record : M → A} {answer : M → B} {obs : N → C} {target : N → D}
    (f : M → N) (keep : Determines record (obs ∘ f))
    (reflect : Determines (target ∘ f) answer) (bad : ¬ Determines record answer) :
    ¬ Determines obs target := by
  intro recovery
  exact bad (keep.trans ((recovery.pullback f).trans reflect))

/-! ## Reindexing deletion certificates -/

variable {I : Type w} {B : M → Prop} {F : I → M → Prop}

/-- A minimal conflict survives a change of cases exactly when each
single-deletion region has a representative. Admissibility is part of
each region. The original conflict guarantees that the index is inhabited. -/
theorem MinimalConflict.pullback_iff (h : MinimalConflict B F) (f : N → M) :
    MinimalConflict (B ∘ f) (fun i => F i ∘ f) ↔
      ∀ i, Hits f (fun m => B m ∧ omitOne F i m) := by
  refine ⟨fun k => k.remove, fun hits => ⟨?_,fun n => h.impossible (f n),hits⟩⟩
  obtain ⟨m,b⟩ := h.background
  obtain ⟨i,_⟩ := (h.realizable_iff (fun _ => False)).mp
    ⟨m,b,fun _ impossible => impossible.elim⟩
  obtain ⟨n,bn,_⟩ := hits i
  exact ⟨n,bn⟩

/-- A minimal sufficient family requires both a joint witness and a
counterexample to the goal after each deletion. The positive witness is
essential even when there are no removable premises. -/
theorem MinimalSufficient.pullback_iff (h : MinimalSufficient B F Q) (f : N → M) :
    MinimalSufficient (B ∘ f) (fun i => F i ∘ f) (Q ∘ f) ↔
      Hits f (fun m => B m ∧ joint F m) ∧
      ∀ i, Hits f (fun m => B m ∧ omitOne F i m ∧ ¬ Q m) := by
  constructor
  · intro k
    refine ⟨k.witness,fun i => ?_⟩
    obtain ⟨n,rest,no⟩ := k.remove i
    exact ⟨n.val,n.property,rest,no⟩
  · rintro ⟨w,hits⟩
    refine ⟨w,fun n => h.sufficient ⟨f n.val,n.property⟩,fun i => ?_⟩
    obtain ⟨n,b,rest,no⟩ := hits i
    exact ⟨⟨n,b⟩,rest,no⟩

end PhilLib.Comparison
