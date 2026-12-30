import PhilLib.Mind.Supervenience
import PhilLib.Logic.Comparison

/-!
# Individual and global supervenience

All worlds share an individual domain. Global comparisons can preserve either
the labels of individuals or every bijection preserving physical profiles.
There are no additional relations or intrinsic/extrinsic distinctions here.
-/

namespace PhilLib.Supervenience

open Comparison

variable {W I P M : Type}

/-- Worlds with identical physical distributions at fixed labels agree mentally. -/
def Global (physical : W → I → P) (mental : W → I → M) : Prop :=
  Determines physical mental

/-- A relabeling of the common individual domain. -/
def Permutation (f : I → I) : Prop :=
  (∀ i j, f i = f j → i = j) ∧ ∀ j, ∃ i, f i = j

/-- Every physical isomorphism preserves mental values under that very mapping. -/
def Isomorphic (physical : W → I → P) (mental : W → I → M) : Prop :=
  ∀ w v (f : I → I), Permutation f →
    (∀ i, physical w i = physical v (f i)) → ∀ i, mental w i = mental v (f i)

/-- The two worlds agree up to some permutation of individual labels. -/
def Match (p : W → I → P) (w v : W) :=
  ∃ f : I → I, Permutation f ∧ ∀ i, p w i = p v (f i)

/-- Physically matching worlds admit at least one shared physical and mental matching. -/
def Intermediate (p : W → I → P) (m : W → I → M) :=
  ∀ w v, Match p w v → Match (fun x i => (p x i, m x i)) w v

/-- A mental matching may use a different permutation from the physical one. -/
def WeakGlobal (p : W → I → P) (m : W → I → M) :=
  ∀ w v, Match p w v → Match m w v

/-- Preserving every physical isomorphism supplies a joint matching whenever one is needed. -/
theorem intermediate_of_isomorphic {p : W → I → P} {m : W → I → M}
    (h : Isomorphic p m) : Intermediate p m := by
  rintro w v ⟨f, hf, e⟩
  exact ⟨f, hf, fun i => Prod.ext (e i) (h w v f hf e i)⟩

/-- The mental projection of a joint matching gives weak global supervenience. -/
theorem weakGlobal_of_intermediate {p : W → I → P} {m : W → I → M}
    (h : Intermediate p m) : WeakGlobal p m := by
  intro w v e
  obtain ⟨f, hf, k⟩ := h w v e
  exact ⟨f, hf, fun i => congrArg Prod.snd (k i)⟩

/-- Strong individual supervenience applies to each pair in any matching. -/
theorem isomorphic_of_strong {p : W → I → P} {m : W → I → M}
    (h : Strong p m) : Isomorphic p m :=
  fun w v f _ he i => h (w, i) (v, f i) (he i)

/-- Fixing all labels is one admissible physical isomorphism. -/
theorem global_of_isomorphic {p : W → I → P} {m : W → I → M}
    (h : Isomorphic p m) : Global p m :=
  fun w v e => funext (h w v id ⟨fun _ _ he => he, fun i => ⟨i, rfl⟩⟩ (congrFun e))

/-- Swapping physical duplicates inside one world forces their mental profiles to agree. -/
theorem weak_of_isomorphic {p : W → I → P} {m : W → I → M}
    (h : Isomorphic p m) : Weak p m := by
  classical
  intro w i j he
  by_cases hij : i = j
  · exact congrArg (m w) hij
  let swap := fun x : I => if x = i then j else if x = j then i else x
  have invol : ∀ x, swap (swap x) = x := by
    intro x
    by_cases hi : x = i
    · simp [swap, hi, Ne.symm hij]
    by_cases hj : x = j
    · simp [swap, hj, Ne.symm hij]
    · simp [swap, hi, hj]
  have perm : Permutation swap :=
    ⟨fun x y e => (invol x).symm.trans ((congrArg swap e).trans (invol y)),
     fun x => ⟨swap x, invol x⟩⟩
  have preserve : ∀ x, p w x = p w (swap x) := by
    intro x
    unfold swap
    split
    · next hx => exact (congrArg (p w) hx).trans he
    · split
      · next hx => exact (congrArg (p w) hx).trans he.symm
      · exact rfl
  simpa [swap] using h w w swap perm preserve i

/-- Binary profiles make the strictness and independence witnesses share one carrier. -/
abbrev Profile := (Bool → Bool → Bool) × (Bool → Bool → Bool)

namespace Profile

/-- Compare each individual across all worlds and individuals. -/
def individual (s : Profile) := Strong s.1 s.2
/-- Every physically admissible matching must preserve mental profiles. -/
def invariant (s : Profile) := Isomorphic s.1 s.2
/-- Compare individual profiles within each world. -/
def within (s : Profile) := Weak s.1 s.2
/-- Compare whole profiles while keeping individual labels fixed. -/
def fixed (s : Profile) := Global s.1 s.2
/-- Require both within-world and fixed-label global supervenience. -/
def joint (s : Profile) := within s ∧ fixed s
/-- Require the existence of a matching that preserves both kinds of profile when physical matching is possible. -/
def shared (s : Profile) := Intermediate s.1 s.2
/-- Allow distinct physical and mental matchings of whole worlds. -/
def separate (s : Profile) := WeakGlobal s.1 s.2

/-- With constant physical profiles, mental values can vary with either label, both, or neither. -/
theorem weak_global_independent : Independent within fixed := by
  let p : Bool → Bool → Bool := fun _ _ => false
  refine ⟨⟨⟨(p, fun w _ => w), fun _ _ _ _ => rfl, ?_⟩,
    ⟨(p, fun _ i => i), fun _ _ _ => rfl, ?_⟩⟩,
    ⟨(p, p), fun _ _ _ _ => rfl, fun _ _ _ => rfl⟩,
    ⟨(p, fun w i => w ^^ i), ?_, ?_⟩⟩
  · intro h
    have bad : false = true := congrFun (h false true rfl) false
    cases bad
  · intro h
    have bad : false = true := h false false true rfl
    cases bad
  · intro h
    have bad : false = true := h false false true rfl
    cases bad
  · intro h
    have bad : false = true := congrFun (h false true rfl) false
    cases bad

/-- Two worlds have different physical multisets but share one physical value.
Their mental profiles are constant within worlds and differ between worlds. -/
theorem unmatched : Separates invariant individual := by
  let p := fun w i : Bool => w && i
  let m := fun w _ : Bool => w
  refine ⟨(p, m), ?_, ?_⟩
  · intro w v f perm he _
    have h := he true
    obtain ⟨i, hi⟩ := perm.2 true
    have k := he i
    rw [hi] at k
    change w = v
    change (w && true) = (v && f true) at h
    change (w && i) = (v && true) at k
    cases w <;> cases v <;> simp_all
  · intro h
    have bad : false = true := h (false, false) (true, false) rfl
    cases bad

/-- The physical distribution flips under label exchange, but the mental labels stay put. -/
theorem shifted : Separates joint invariant := by
  let p := fun w i : Bool => w ^^ i
  let m := fun _ i : Bool => i
  refine ⟨(p, m), ⟨?_, fun _ _ _ => rfl⟩, ?_⟩
  · intro w i j he
    change (w ^^ i) = (w ^^ j) at he
    change i = j
    cases w <;> cases i <;> cases j <;> simp_all
  · intro h
    have perm : Permutation Bool.not := by
      constructor
      · intro x y
        cases x <;> cases y <;> decide
      · exact fun x => ⟨!x, by cases x <;> rfl⟩
    have bad : false = true := h false true Bool.not perm (fun i => by cases i <;> rfl) false
    cases bad

/-- Strong individual supervenience strictly implies preservation under all physical isomorphisms. -/
theorem individual_strict_invariant : Strict individual invariant := by
  let p := fun w i : Bool => w ^^ i
  exact ⟨fun _ h => isomorphic_of_strong h, unmatched, ⟨(p, p), fun _ _ e => e⟩⟩

/-- Isomorphism preservation strictly implies weak and fixed-label global supervenience together. -/
theorem invariant_strict_joint : Strict invariant joint :=
  ⟨fun _ h => ⟨weak_of_isomorphic h, global_of_isomorphic h⟩, shifted,
   unmatched.elim fun s h => ⟨s, h.1⟩⟩

/-- Even the conjunction of weak and fixed-label global supervenience falls short of strong. -/
theorem individual_strict_joint : Strict individual joint :=
  individual_strict_invariant.trans invariant_strict_joint

/-- Identity witnesses a joint matching, while exchanging physical duplicates can change mental labels. -/
theorem invariant_strict_shared : Strict invariant shared := by
  refine ⟨fun _ h => intermediate_of_isomorphic h,
    ⟨(fun _ _ => false, fun _ i => i), ?_, ?_⟩, unmatched.elim fun s h => ⟨s, h.1⟩⟩
  · exact fun _ _ _ => ⟨id, ⟨fun _ _ e => e, fun i => ⟨i, rfl⟩⟩, fun _ => rfl⟩
  · intro h
    have bad : false = true := weak_of_isomorphic h false false true rfl
    cases bad

/-- A physical swap and a mental identity match separately but cannot work as a single matching. -/
theorem shared_strict_separate : Strict shared separate := by
  obtain ⟨s, hs⟩ := invariant_strict_shared.witness
  refine ⟨fun _ h => weakGlobal_of_intermediate h,
    ⟨(fun w i => w ^^ i, fun _ i => i), ?_, ?_⟩, ⟨s, intermediate_of_isomorphic hs⟩⟩
  · exact fun _ _ _ => ⟨id, ⟨fun _ _ e => e, fun i => ⟨i, rfl⟩⟩, fun _ => rfl⟩
  · intro h
    have perm : Permutation Bool.not := by
      constructor
      · intro x y
        cases x <;> cases y <;> decide
      · exact fun x => ⟨!x, by cases x <;> rfl⟩
    obtain ⟨f, _, hf⟩ := h false true ⟨Bool.not, perm, fun i => by cases i <;> rfl⟩
    have e : (false, false) = (true ^^ f false, f false) := hf false
    cases he : f false <;> simp [he] at e

end Profile
end PhilLib.Supervenience
