import PhilLib.Epistemology.Evidence
import PhilLib.Epistemology.Agreement
import PhilLib.Foundations.Alignment

/-!
# When a process test admits an evidentialist extension

A justification verdict assigns a status to each proposition in each case.
A finite process sample assesses a particular belief token. A case can have
several sampled tokens for one proposition or none at all. Keep these two
units distinct and ask whether the token verdicts admit a common extension.

The test uses observed success rates for a fixed classifier. Agreement with
the token verdicts is an extra bridge principle. Neither holding a belief nor
having sampled it is required for propositional justification. Knowledge
remains factive in the imported profile and need not exhaust evidence.
-/

namespace PhilLib.Standards

open Comparison Evidence Reliability

/-- Only listed samples concern an actual token of the given proposition.
The current token reports its truth in this case. The other observations
in its reference population need not concern that same proposition. -/
structure Bridge (X P M F : Type) where
  profile : Profile X P M
  token : X → P → Sample F → Prop
  aligned : ∀ x p a, token x p a → (a.current.correct = true ↔ profile.trueAt x p)

variable {X P M F T B : Type} [DecidableEq T]

/-- A proposed total verdict agrees with each recorded process assessment. -/
def Matches (b : Bridge X P M F) (kind : F → T) (c : Rate) (j : X → P → Prop) :=
  ∀ x p a, b.token x p a → (j x p ↔ Reliable kind c a)

/-- Two assessments of one content give opposite verdicts on duplicates
relative to the chosen description. Taking the identity tests one case. -/
def SplitOn (b : Bridge X P M F) (kind : F → T) (c : Rate) (base : X → B) :=
  ∃ x y p a d, base x = base y ∧ b.token x p a ∧ b.token y p d ∧
    Reliable kind c a ∧ ¬ Reliable kind c d

/-- Common realizability of the two constraints on justification. -/
def Joint (kind : F → T) (c : Rate) (b : Bridge X P M F) :=
  Compatible (Evidentialist b.profile) (Matches b kind c)

/-- The two constraints each admit a verdict, but no verdict satisfies both. -/
def Clash (kind : F → T) (c : Rate) (b : Bridge X P M F) :=
  Conflict (Evidentialist b.profile) (Matches b kind c)

/-- Agreement of numerical success rates across evidence duplicates, for
each proposition separately. Sample sizes can differ. -/
def Stable (kind : F → T) (b : Bridge X P M F) :=
  ∀ x y p a d, b.profile.evidence x = b.profile.evidence y →
    b.token x p a → b.token y p d → SameRate (score kind a) (score kind d)

/-- Project each listed observation to a sample and to its description-content pair.
The projection can be many-to-one in either direction. -/
def observations (b : Bridge X P M F) (base : X → B) :
    Semantics.Alignment {r : X × P × Sample F // b.token r.1 r.2.1 r.2.2}
      (Sample F) (B × P) :=
  ⟨fun r => r.val.2.2,fun r => (base r.val.1,r.val.2.1)⟩

/-- Extend by accepting a content exactly where some recorded positive
instance has that description. Unrepresented contents may be left negative. -/
theorem extension_iff (b : Bridge X P M F) (kind : F → T) (c : Rate) (base : X → B) :
    Compatible (Determines base) (Matches b kind c) ↔ ¬ SplitOn b kind c base := by
  constructor
  · rintro ⟨j,fixed,h⟩ ⟨x,y,p,a,d,e,t,u,k,n⟩
    exact n ((h y p d u).mp (Eq.mp (congrFun (fixed x y e) p) ((h x p a t).mpr k)))
  · intro no
    let a := observations b base
    have fixed : Determines a.right (Reliable kind c ∘ a.left) := by
      apply Classical.byContradiction
      intro fail
      obtain ⟨⟨⟨x,p,s⟩,hs⟩,⟨⟨y,q,t⟩,ht⟩,e,k,n⟩ :=
        (divergence_iff a.right (Reliable kind c ∘ a.left)).mpr fail
      obtain ⟨eq,rfl⟩ := Prod.mk.inj (show (base x,p) = (base y,q) from e)
      exact no ⟨x,y,p,s,t,eq,hs,ht,k,n⟩
    obtain ⟨verdict,agree⟩ := (a.representable_iff _).mpr fixed
    exact ⟨fun x p => verdict (base x,p),Determines.post base (fun d p => verdict (d,p)),
      fun x p s h => (agree ⟨(x,p,s),h⟩).symm⟩

/-- Duplicates need only agree in the verdicts at the chosen cutoff. -/
theorem compatibility_iff (kind : F → T) (c : Rate) :
    Equivalent (Joint (X := X) (P := P) (M := M) kind c)
      (fun b => ¬ SplitOn b kind c b.profile.evidence) :=
  fun b => extension_iff b kind c b.profile.evidence

/-- A split within one case precludes even the process constraint alone.
An inter-theory conflict requires a split on evidence and none on identity. -/
theorem conflict_iff (kind : F → T) (c : Rate) :
    Equivalent (Clash (X := X) (P := P) (M := M) kind c)
      (fun b => SplitOn b kind c b.profile.evidence ∧ ¬ SplitOn b kind c id) := by
  intro b
  constructor
  · rintro ⟨_,⟨j,h⟩,bad⟩
    refine ⟨Classical.byContradiction fun n => bad ((compatibility_iff kind c b).mpr n),
      (extension_iff b kind c id).mp ⟨j,?_,h⟩⟩
    exact Determines.post id j
  · rintro ⟨split,uniform⟩
    obtain ⟨j,_,h⟩ := (extension_iff b kind c id).mpr uniform
    exact (conflict_iff_of_instances ⟨b.profile.evidence,Determines.refl _⟩ ⟨j,h⟩).mpr
      (fun k => (compatibility_iff kind c b).mp k split)

/-- Allow a different extension at each cutoff. Testing at each observed
rate suffices to recover equality of rates on evidence duplicates. -/
theorem all_cutoffs_iff (kind : F → T) :
    Equivalent (fun b : Bridge X P M F => ∀ c, Joint kind c b) (Stable kind) := by
  intro b
  constructor
  · intro h x y p a d e t u
    apply Nat.le_antisymm
    · exact Classical.byContradiction fun n =>
        (compatibility_iff kind _ b).mp (h (score kind a))
          ⟨x,y,p,a,d,e,t,u,Nat.le_refl _,n⟩
    · exact Classical.byContradiction fun n =>
        (compatibility_iff kind _ b).mp (h (score kind d))
          ⟨y,x,p,d,a,e.symm,u,t,Nat.le_refl _,n⟩
  · intro same c
    apply (compatibility_iff kind c b).mpr
    rintro ⟨x,y,p,a,d,e,t,u,k,n⟩
    exact n (lower_cutoff k _ (Nat.le_of_eq (same x y p a d e t u)))

/-- Two cases, one proposition and one sampled token in each case. Vary
the evidence and the other observations independently of the current truth. -/
def paired (e : Bool → Prop) (others : Bool → List (Token Unit)) : Bridge Bool Unit Unit Unit where
  profile := Evidence.pair e
  token x _ a := a = ⟨⟨(),x⟩,others x⟩
  aligned := by
    rintro x p a rfl
    exact Iff.rfl

/-- Rates one and three quarters both pass the example cutoff. Keeping
the populations fixed while separating the evidence gives a positive model. -/
theorem cutoff_strict :
    Strict (Stable (X := Bool) (P := Unit) (M := Unit) (id : Unit → Unit))
      (Joint id standard) := by
  let rest := fun _ : Bool => List.replicate 3 (Token.mk () true)
  refine ⟨fun b h => (all_cutoffs_iff id b).mpr h standard,
    ⟨paired (fun _ => False) rest,?_,?_⟩,⟨paired (fun x => x = true) rest,?_⟩⟩
  · refine ⟨fun _ _ => True,fun _ _ _ => rfl,?_⟩
    rintro x p a rfl
    cases p
    cases x <;> unfold Reliable Meets <;> decide
  · intro h
    have bad := h true false () _ _ rfl rfl rfl
    exact absurd bad (by unfold SameRate; decide)
  · rintro x y p a d e rfl rfl
    have eq : x = y := by
      have v := Iff.of_eq (congrFun e ())
      change (x = true ↔ y = true) at v
      cases x <;> cases y <;> simp_all
    subst y
    exact rfl

/-- Read the frequency numerically as a report, preserving the unreduced denominator. -/
def asReport (r : Reliability.Rate) : Agreement.Rate :=
  ⟨r.hits,r.total,r.positive,r.bounded⟩

/-- The same fraction can be a cutoff, without postulating a process sample. -/
def asCutoff (r : Agreement.Rate) : Reliability.Rate :=
  ⟨r.num,r.den,r.positive,r.bounded⟩

/-- The representation change is lossless even before quotienting by numerical equality. -/
theorem rate_roundtrip :
    (∀ r, asCutoff (asReport r) = r) ∧ (∀ r, asReport (asCutoff r) = r) :=
  ⟨fun _ => rfl,fun _ => rfl⟩

/-- The two numerical equality tests agree and amount to passing each other's cutoffs. -/
theorem rate_iff (r s : Reliability.Rate) :
    (Agreement.Same (asReport r) (asReport s) ↔ SameRate r s) ∧
    (SameRate r s ↔ Meets r s ∧ Meets s r) :=
  ⟨Iff.rfl,⟨fun h => ⟨Nat.le_of_eq h,Nat.le_of_eq (Eq.symm h)⟩,
    fun h => Nat.le_antisymm h.1 h.2⟩⟩

end PhilLib.Standards
