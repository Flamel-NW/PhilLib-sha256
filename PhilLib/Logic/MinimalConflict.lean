import PhilLib.Logic.Background

/-!
# Irredundant premises and minimal inconsistent families

An index stands for a removable commitment. A background condition is fixed
throughout the analysis. Single-deletion witnesses establish minimality by
inclusion even for infinite families. This module checks supplied witnesses
and proves properties of families. It makes no assumption about decidability.
-/

namespace PhilLib.Comparison

universe u v
variable {M : Type u} {I : Type v}

/-- All members of the indexed family hold at this model. -/
def joint (F : I → M → Prop) (m : M) := ∀ i, F i m

/-- Only the members whose indices pass the retention test are required. -/
def jointOn (F : I → M → Prop) (keep : I → Prop) (m : M) := ∀ i, keep i → F i m

/-- Retain every commitment except the one at i. -/
def omitOne (F : I → M → Prop) (i : I) := jointOn F (fun j => j ≠ i)

/-- B is possible, the full family is impossible under B, and dropping each
single commitment restores satisfiability under B. -/
structure MinimalConflict (B : M → Prop) (F : I → M → Prop) : Prop where
  background : ∃ m, B m
  impossible : ∀ m, B m → joint F m → False
  remove : ∀ i, RealizableUnder B (omitOne F i)

/-- The family has a joint admissible instance and entails Q. Every single
deletion admits a countermodel to Q with the background still in place. -/
structure MinimalSufficient (B : M → Prop) (F : I → M → Prop) (Q : M → Prop) : Prop where
  witness : RealizableUnder B (joint F)
  sufficient : ImpliesUnder B (joint F) Q
  remove : ∀ i, SeparatesUnder B (omitOne F i) Q

/-- Adjoin one extra commitment at a fresh index. -/
def adjoin (F : I → M → Prop) (R : M → Prop) : Option I → M → Prop
  | some i => F i
  | none => R

/-- Encode a pair of positions with indices true and false, respectively. -/
def pairFamily (P Q : M → Prop) : Bool → M → Prop
  | true => P
  | false => Q

/-- A third position at none extends the pair at some true and some false. -/
def tripleFamily (P Q R : M → Prop) := adjoin (pairFamily P Q) R

variable {B P Q R : M → Prop} {F : I → M → Prop}

/-- A model satisfying every commitment except possibly i must falsify i
if the full family has no admissible model. -/
theorem MinimalConflict.removalWitness (h : MinimalConflict B F) (i : I) :
    SeparatesUnder B (omitOne F i) (F i) := by
  obtain ⟨m, b, rest⟩ := h.remove i
  refine ⟨⟨m, b⟩, rest, fun p => h.impossible m b ?_⟩
  intro j
  by_cases e : j = i
  · exact e.symm ▸ p
  · exact rest j e

/-- Exactly the proper subfamilies of a minimal conflict have admissible models. -/
theorem MinimalConflict.realizable_iff (h : MinimalConflict B F) (keep : I → Prop) :
    RealizableUnder B (jointOn F keep) ↔ ∃ i, ¬ keep i := by
  constructor
  · rintro ⟨m, b, someMembers⟩
    exact Classical.byContradiction fun all =>
      h.impossible m b fun i => someMembers i (Classical.byContradiction fun n => all ⟨i, n⟩)
  · rintro ⟨i, omitted⟩
    obtain ⟨m, b, rest⟩ := h.remove i
    exact ⟨m, b, fun j k => rest j (fun e => omitted (e ▸ k))⟩

/-- Two distinct members of a minimal conflict cannot entail one another
relative to the fixed background. -/
theorem MinimalConflict.not_implies (h : MinimalConflict B F) {i j : I} (ne : i ≠ j) :
    ¬ ImpliesUnder B (F i) (F j) := by
  obtain ⟨m, rest, neg⟩ := h.removalWitness j
  exact fun imp => neg (imp m (rest i ne))

/-- A minimal sufficient family entails its goal only if all its members
are retained. Other sufficient families may exist outside these indices. -/
theorem MinimalSufficient.sufficient_iff (h : MinimalSufficient B F Q) (keep : I → Prop) :
    ImpliesUnder B (jointOn F keep) Q ↔ ∀ i, keep i := by
  constructor
  · intro suff i
    obtain ⟨m, rest, neg⟩ := h.remove i
    apply Classical.byContradiction
    intro omitted
    exact neg (suff m fun j k => rest j (fun e => omitted (e ▸ k)))
  · exact fun all m someMembers => h.sufficient m fun i => someMembers i (all i)

/-- A nonvacuous minimal premise set for Q corresponds exactly to a minimal
conflict after adding the denial of Q. Removing the denial recovers the witness. -/
theorem minimalSufficient_iff_minimalConflict :
    MinimalSufficient B F Q ↔ MinimalConflict B (adjoin F (fun m => ¬ Q m)) := by
  constructor
  · intro h
    obtain ⟨m, b, all⟩ := h.witness
    refine ⟨⟨m, b⟩, fun x bx k => k none (h.sufficient ⟨x, bx⟩ (fun i => k (some i))), ?_⟩
    rintro (_ | i)
    · refine ⟨m, b, ?_⟩
      rintro (_ | j) ne
      · exact (ne rfl).elim
      · exact all j
    · obtain ⟨x, rest, neg⟩ := h.remove i
      refine ⟨x.val, x.property, ?_⟩
      rintro (_ | j) ne
      · exact neg
      · exact rest j (fun e => ne (congrArg some e))
  · intro h
    obtain ⟨m, b, all⟩ := h.remove none
    refine ⟨⟨m, b, fun i => all (some i) (by simp)⟩, ?_, ?_⟩
    · intro x full
      apply Classical.byContradiction
      intro neg
      apply h.impossible x.val x.property
      rintro (_ | i)
      · exact neg
      · exact full i
    · intro i
      obtain ⟨x, bx, rest⟩ := h.remove (some i)
      exact ⟨⟨x, bx⟩, fun j ne => rest (some j) (fun e => ne (Option.some.inj e)),
        rest none (by simp)⟩

/-- Ordinary binary conflict on admissible models is minimal conflict of a pair. -/
theorem conflictUnder_iff_minimalConflict :
    ConflictUnder B P Q ↔ MinimalConflict B (pairFamily P Q) := by
  constructor
  · rintro ⟨⟨m, p⟩, ⟨n, q⟩, no⟩
    refine ⟨⟨m.val, m.property⟩, fun x bx k => no ⟨⟨x, bx⟩, k true, k false⟩, ?_⟩
    intro i
    cases i
    · exact ⟨m.val, m.property, by intro j ne; cases j; exact (ne rfl).elim; exact p⟩
    · exact ⟨n.val, n.property, by intro j ne; cases j; exact q; exact (ne rfl).elim⟩
  · intro h
    obtain ⟨m, bm, p⟩ := h.remove false
    obtain ⟨n, bn, q⟩ := h.remove true
    refine ⟨⟨⟨m, bm⟩, p true (by decide)⟩, ⟨⟨n, bn⟩, q false (by decide)⟩, ?_⟩
    rintro ⟨x, a, b⟩
    exact h.impossible x.val x.property (by intro i; cases i; exact b; exact a)

/-- A trilemma with all positions restricted by B is exactly a minimal conflict
of the corresponding three indexed commitments under B. -/
theorem restricted_trilemma_iff_minimalConflict :
    Trilemma (restrict B P) (restrict B Q) (restrict B R) ↔
      MinimalConflict B (tripleFamily P Q R) := by
  constructor
  · intro h
    obtain ⟨m, p, q⟩ := h.pq
    refine ⟨⟨m.val, m.property⟩, fun x bx k => h.impossible ⟨x, bx⟩
      (k (some true)) (k (some false)) (k none), ?_⟩
    rintro (_ | (_ | _))
    · refine ⟨m.val, m.property, ?_⟩
      rintro (_ | (_ | _)) ne
      · exact (ne rfl).elim
      · exact q
      · exact p
    · obtain ⟨n, a, c⟩ := h.pr
      refine ⟨n.val, n.property, ?_⟩
      rintro (_ | (_ | _)) ne
      · exact c
      · exact (ne rfl).elim
      · exact a
    · obtain ⟨n, b, c⟩ := h.qr
      refine ⟨n.val, n.property, ?_⟩
      rintro (_ | (_ | _)) ne
      · exact c
      · exact b
      · exact (ne rfl).elim
  · intro h
    obtain ⟨m, bm, pq⟩ := h.remove none
    obtain ⟨n, bn, pr⟩ := h.remove (some false)
    obtain ⟨o, bo, qr⟩ := h.remove (some true)
    refine ⟨⟨⟨m, bm⟩, pq (some true) (by decide), pq (some false) (by decide)⟩,
      ⟨⟨n, bn⟩, pr (some true) (by decide), pr none (by decide)⟩,
      ⟨⟨o, bo⟩, qr (some false) (by decide), qr none (by decide)⟩, ?_⟩
    intro x a b c
    apply h.impossible x.val x.property
    rintro (_ | (_ | _))
    · exact c
    · exact b
    · exact a

/-- Existing unrestricted trilemma proofs give exactly the minimal conflicts
of triples under the universally true background. -/
theorem trilemma_iff_minimalConflict :
    Trilemma P Q R ↔ MinimalConflict (fun _ => True) (tripleFamily P Q R) := by
  rw [← restricted_trilemma_iff_minimalConflict]
  constructor
  · rintro ⟨⟨m, p, q⟩, ⟨n, a, r⟩, ⟨o, b, c⟩, no⟩
    exact ⟨⟨⟨m, trivial⟩, p, q⟩, ⟨⟨n, trivial⟩, a, r⟩, ⟨⟨o, trivial⟩, b, c⟩,
      fun x => no x.val⟩
  · rintro ⟨⟨m, p, q⟩, ⟨n, a, r⟩, ⟨o, b, c⟩, no⟩
    exact ⟨⟨m.val, p, q⟩, ⟨n.val, a, r⟩, ⟨o.val, b, c⟩, fun x => no ⟨x, trivial⟩⟩

/-- Two members of a trilemma form a nonvacuous minimal premise set for the
denial of the third. The converse uses the same pairwise witnesses. -/
theorem trilemma_iff_minimalSufficient :
    Trilemma P Q R ↔
      MinimalSufficient (fun _ => True) (pairFamily P Q) (fun m => ¬ R m) := by
  classical
  rw [minimalSufficient_iff_minimalConflict, trilemma_iff_minimalConflict]
  simp [tripleFamily]

/-! ## Two commitments with a fixed background -/

/-- Deletion-minimal sufficiency for two premises requires a joint instance and both single-premise
counterexamples to the target. This does not require an instance of neither. -/
theorem minimalSufficient_pair_iff :
    MinimalSufficient B (pairFamily P Q) R ↔
      CompatibleUnder B P Q ∧ ImpliesUnder B (fun m => P m ∧ Q m) R ∧
      SeparatesUnder B P R ∧ SeparatesUnder B Q R := by
  constructor
  · intro h
    obtain ⟨m, b, all⟩ := h.witness
    obtain ⟨x, p, nx⟩ := h.remove false
    obtain ⟨y, q, ny⟩ := h.remove true
    refine ⟨⟨⟨m,b⟩,all true,all false⟩, ?_,
      ⟨x,p true (by decide),nx⟩, ⟨y,q false (by decide),ny⟩⟩
    intro z both
    apply h.sufficient z
    rintro (_ | _)
    · exact both.2
    · exact both.1
  · rintro ⟨⟨z,p,q⟩, sufficient, ⟨x,a,n⟩, ⟨y,b,k⟩⟩
    refine ⟨⟨z.val,z.property,?_⟩, fun m h => sufficient m ⟨h true,h false⟩, ?_⟩
    · rintro (_ | _)
      · exact q
      · exact p
    · rintro (_ | _)
      · refine ⟨x,?_,n⟩
        rintro (_ | _) ne
        · exact (ne rfl).elim
        · exact a
      · refine ⟨y,?_,k⟩
        rintro (_ | _) ne
        · exact b
        · exact (ne rfl).elim

/-- If the goal characterizes the conjunction on the fixed background,
minimality amounts to the three occupied regions where at least one premise
holds. No equivalence outside the background is assumed. -/
theorem minimalSufficient_pair_iff_of_exact
    (e : EquivalentUnder B (fun m => P m ∧ Q m) R) :
    MinimalSufficient B (pairFamily P Q) R ↔
      CompatibleUnder B P Q ∧ Incomparable (restrict B P) (restrict B Q) := by
  rw [minimalSufficient_pair_iff]
  constructor
  · rintro ⟨w, _, ⟨x,p,n⟩, ⟨y,q,k⟩⟩
    exact ⟨w, ⟨x,p,fun b => n ((e x).mp ⟨p,b⟩)⟩,
      ⟨y,q,fun a => k ((e y).mp ⟨a,q⟩)⟩⟩
  · rintro ⟨w, ⟨x,p,n⟩, ⟨y,q,k⟩⟩
    exact ⟨w, fun z => (e z).mp, ⟨x,p,fun r => n ((e x).mpr r).2⟩,
      ⟨y,q,fun r => k ((e y).mpr r).1⟩⟩

end PhilLib.Comparison
