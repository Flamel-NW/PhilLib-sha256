import PhilLib.Logic.Comparison

/-!
# Evidence in a binary theory comparison

A cell concerns existence of a common model with specified verdicts. These
bits classify two predicates in the metalanguage, even if either predicate
itself concerns a nonclassical object language. Missing evidence in one
comparison need not be missing in other proofs about the same predicates.
-/

namespace PhilLib.Comparison

universe u v
variable {M : Type u} {N : Type v}

/-- The four possible simultaneous verdicts, in matrix display order. -/
inductive VerdictPair where
  | both | firstOnly | secondOnly | neither
  deriving DecidableEq

/-- A single model has the indicated pair of verdicts. -/
def matchesCell (P Q : M → Prop) (m : M) : VerdictPair → Prop
  | .both => P m ∧ Q m
  | .firstOnly => P m ∧ ¬ Q m
  | .secondOnly => Q m ∧ ¬ P m
  | .neither => ¬ P m ∧ ¬ Q m

/-- A region is occupied precisely when there is an actual witness. -/
def occupies (P Q : M → Prop) (r : VerdictPair) := ∃ m, matchesCell P Q m r

/-- The eight predicate comparisons represented by the binary matrix.
Preference reversals, triples and premise families have their own semantics. -/
inductive BinaryClaim where
  | Strict | Equivalent | Conflict | Independent
  | Implies | Separates | Compatible | Incomparable
  deriving DecidableEq

/-- Interpret a matrix label by the corresponding library comparison. -/
def denotesClaim (P Q : M → Prop) : BinaryClaim → Prop
  | .Strict => Strict P Q
  | .Equivalent => Equivalent P Q
  | .Conflict => Conflict P Q
  | .Independent => Independent P Q
  | .Implies => Implies P Q
  | .Separates => Separates P Q
  | .Compatible => Compatible P Q
  | .Incomparable => Incomparable P Q

/-- A required witness, an exclusion, or no constraint on that region. -/
def constraintAt : BinaryClaim → VerdictPair → Option Bool
  | .Strict, .both | .Strict, .secondOnly => some true
  | .Strict, .firstOnly => some false
  | .Equivalent, .firstOnly | .Equivalent, .secondOnly => some false
  | .Conflict, .both => some false
  | .Conflict, .firstOnly | .Conflict, .secondOnly => some true
  | .Independent, _ => some true
  | .Implies, .firstOnly => some false
  | .Separates, .firstOnly | .Compatible, .both => some true
  | .Incomparable, .firstOnly | .Incomparable, .secondOnly => some true
  | _, _ => none

/-- Read a single constraint as a demand on the occupancy proposition. -/
def matchesConstraint (p : Prop) : Option Bool → Prop
  | some true => p
  | some false => ¬ p
  | none => True

private theorem all_regions (p : VerdictPair → Prop) :
    (∀ r, p r) ↔ p .both ∧ p .firstOnly ∧ p .secondOnly ∧ p .neither :=
  ⟨fun h => ⟨h _,h _,h _,h _⟩,fun h r => by
    cases r
    · exact h.1
    · exact h.2.1
    · exact h.2.2.1
    · exact h.2.2.2⟩

private theorem excludes {P Q : M → Prop} : Implies P Q ↔ ¬ Separates P Q :=
  ⟨fun h ⟨m,p,n⟩ => n (h m p),fun h m p => Classical.byContradiction fun n => h ⟨m,p,n⟩⟩

/-- Each comparison is equivalent to the conjunction of its four constraints.
No inhabitation assumption is made about either position or the domain. -/
theorem matrix_iff (P Q : M → Prop) (k : BinaryClaim) :
    denotesClaim P Q k ↔ ∀ r, matchesConstraint (occupies P Q r) (constraintAt k r) := by
  rw [all_regions]
  cases k <;> simp only [denotesClaim, constraintAt, matchesConstraint, and_true, true_and]
  · exact ⟨fun h => ⟨h.compatible,excludes.mp h.forward,h.converseFails⟩,
      fun ⟨⟨m,p,_⟩,n,q⟩ => ⟨excludes.mpr n,q,m,p⟩⟩
  · exact equivalent_iff.trans (and_congr excludes excludes)
  · exact ⟨fun h => ⟨h.incompatible,h.incomparable.leftOnly,h.incomparable.rightOnly⟩,
      fun ⟨n,⟨x,p,_⟩,⟨y,q,_⟩⟩ => ⟨⟨x,p⟩,⟨y,q⟩,n⟩⟩
  · exact ⟨fun h => ⟨h.both,h.leftOnly,h.rightOnly,h.neither⟩,
      fun ⟨b,l,r,n⟩ => ⟨⟨l,r⟩,b,n⟩⟩
  · exact excludes
  · exact Iff.rfl
  · exact Iff.rfl
  · exact ⟨fun h => ⟨h.leftOnly,h.rightOnly⟩, fun h => ⟨h.1,h.2⟩⟩

/-- Every proposed occupancy profile has a realization with at most four
models. The completely empty profile uses the empty carrier. -/
theorem realize_regions (s : VerdictPair → Prop) :
    ∃ P Q : Subtype s → Prop, ∀ r, occupies P Q r ↔ s r := by
  let P : Subtype s → Prop := fun x => x.val = .both ∨ x.val = .firstOnly
  let Q : Subtype s → Prop := fun x => x.val = .both ∨ x.val = .secondOnly
  have cell (x : Subtype s) (r) : matchesCell P Q x r ↔ x.val = r := by
    obtain ⟨i,h⟩ := x
    cases i <;> cases r <;> simp [matchesCell,P,Q]
  refine ⟨P,Q,fun r => ⟨?_,fun h => ⟨⟨r,h⟩,(cell _ _).mpr rfl⟩⟩⟩
  rintro ⟨x,h⟩
  exact (cell x r).mp h ▸ x.property

/-- The free entries are independently selectable across unrestricted
carriers. Common-model structure or extra premises may fix them in a panel. -/
theorem matrix_sharp (k : BinaryClaim) (free : VerdictPair → Prop) :
    ∃ (D : Type) (P Q : D → Prop), denotesClaim P Q k ∧
      ∀ r, constraintAt k r = none → (occupies P Q r ↔ free r) := by
  let s : VerdictPair → Prop := fun r => (constraintAt k r).elim (free r) (· = true)
  obtain ⟨P,Q,h⟩ := realize_regions s
  refine ⟨_,P,Q,(matrix_iff P Q k).mpr ?_,?_⟩
  · intro r
    rw [h]
    unfold s
    cases constraintAt k r with
    | none => trivial
    | some b => cases b <;> simp [matchesConstraint]
  · intro r e
    rw [h]
    simp [s,e]

/-- A common profile transports every binary claim across model classes. -/
theorem matrix_transfer {P Q : M → Prop} {R S : N → Prop}
    (h : ∀ r, occupies P Q r ↔ occupies R S r) (k : BinaryClaim) :
    denotesClaim P Q k ↔ denotesClaim R S k := by
  rw [matrix_iff, matrix_iff]
  exact forall_congr' fun r => Iff.of_eq (congrArg (fun p => matchesConstraint p (constraintAt k r))
    (propext (h r)))

/-- Exact coverage for a fixed pair of predicates requires just one representative
for each region realized in the original class. -/
theorem region_coverage (P Q : M → Prop) (f : N → M) :
    (∀ r, occupies P Q r ↔ occupies (P ∘ f) (Q ∘ f) r) ↔
      ∀ r m, matchesCell P Q m r → ∃ n, matchesCell P Q (f n) r := by
  have e (n : N) (r) : matchesCell (P ∘ f) (Q ∘ f) n r ↔ matchesCell P Q (f n) r := by
    cases r <;> exact Iff.rfl
  constructor
  · intro h r m hm
    obtain ⟨n,hn⟩ := (h r).mp ⟨m,hm⟩
    exact ⟨n,(e n r).mp hn⟩
  · intro h r
    constructor
    · rintro ⟨m,hm⟩
      obtain ⟨n,hn⟩ := h r m hm
      exact ⟨n,(e n r).mpr hn⟩
    · rintro ⟨n,hn⟩
      exact ⟨f n,(e n r).mp hn⟩

/-- Every occupied region of this particular pair is represented. A change
of models can merge or omit individual models while covering the regions. -/
def CoversRegions (f : N → M) (P Q : M → Prop) :=
  ∀ r m, matchesCell P Q m r → ∃ n, matchesCell P Q (f n) r

/-- Covering every model suffices for any choice of positions. -/
theorem CoversRegions.of_surjective {f : N → M} (onto : ∀ m, ∃ n, f n = m)
    (P Q : M → Prop) : CoversRegions f P Q := by
  intro r m h
  obtain ⟨n,rfl⟩ := onto m
  exact ⟨n,h⟩

/-- Agreement on all eight comparisons is weaker than agreement on all four
regions. The last region can matter only through independence. The reverse
separation test is recoverable even though it has no separate matrix label. -/
theorem matrix_agreement_iff {P Q : M → Prop} {R S : N → Prop} :
    (∀ k, denotesClaim P Q k ↔ denotesClaim R S k) ↔
      (Compatible P Q ↔ Compatible R S) ∧ (Separates P Q ↔ Separates R S) ∧
      (Separates Q P ↔ Separates S R) ∧ (Independent P Q ↔ Independent R S) := by
  constructor
  · intro h
    refine ⟨h .Compatible,h .Separates,?_,h .Independent⟩
    have l : Separates P Q ↔ Separates R S := h .Separates
    by_cases a : Separates P Q
    · have m : Incomparable P Q ↔ Incomparable R S := h .Incomparable
      exact ⟨fun b => (m.mp ⟨a,b⟩).rightOnly,
        fun b => (m.mpr ⟨l.mp a,b⟩).rightOnly⟩
    · have e : Equivalent P Q ↔ Equivalent R S := h .Equivalent
      have b := (not_congr l).mp a
      rw [equivalent_iff, equivalent_iff, excludes, excludes, excludes, excludes,
        and_iff_right a, and_iff_right b] at e
      exact Classical.not_not.symm.trans ((not_congr e).trans Classical.not_not)
  · rintro ⟨c,l,r,i⟩ k
    have both : occupies P Q .both ↔ occupies R S .both := c
    have first : occupies P Q .firstOnly ↔ occupies R S .firstOnly := l
    have second : occupies P Q .secondOnly ↔ occupies R S .secondOnly := r
    cases k
    case Independent => exact i
    all_goals
      rw [matrix_iff, matrix_iff, all_regions, all_regions]
      simp only [constraintAt, matchesConstraint, both, first, second]

/-- Full region coverage suffices to reflect all eight comparisons.
The converse can fail when neither side has a joint model. -/
theorem CoversRegions.compare {f : N → M} {P Q : M → Prop}
    (h : CoversRegions f P Q) (k : BinaryClaim) :
    denotesClaim P Q k ↔ denotesClaim (P ∘ f) (Q ∘ f) k :=
  matrix_transfer ((region_coverage P Q f).mpr h) k

end PhilLib.Comparison
