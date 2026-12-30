import PhilLib.Logic.Background
import PhilLib.Metaphysics.Identity

/-!
# Shared qualities and bundles of tropes

The same incidence structure can describe bearers of universal qualities
or owners of tropes. Exact resemblance is assumed to be an equivalence
relation. We compare identity tests on individual qualities and on their
resemblance classes. Neither test presupposes a theory of compresence.
-/

namespace PhilLib.Qualities

open Comparison

variable {D Q : Type}

/-- A bearer-quality incidence relation and a classification by exact resemblance. -/
structure Model (D Q : Type) where
  has : D → Q → Prop
  exactResemblance : Setoid Q

/-- No admitted bearer lacks all qualities. -/
def NoBare (m : Model D Q) := ∀ x, ∃ q, m.has x q

/-- Particularized qualities have at most one bearer within the model. -/
def Particular (m : Model D Q) :=
  ∀ x y q, m.has x q → m.has y q → x = y

/-- A quality is actually shared by distinct bearers. -/
def Shared (m : Model D Q) :=
  ∃ x y q, x ≠ y ∧ m.has x q ∧ m.has y q

/-- Each exact quality has just one representative, as in a sparse universal model. -/
def UniqueQuality (m : Model D Q) :=
  ∀ q r, m.exactResemblance.r q r → q = r

/-- Distinct bearers have exactly resembling qualities, possibly the very same quality. -/
def CommonKind (m : Model D Q) :=
  ∃ x y q r, x ≠ y ∧ m.has x q ∧ m.has y r ∧ m.exactResemblance.r q r

/-- A bundle is individuated by its members. Multiplicities and order play no role. -/
def BundleIdentity (m : Model D Q) :=
  ∀ x y, (∀ q, m.has x q ↔ m.has y q) → x = y

/-- The bearer has a quality in the indicated exact resemblance class. -/
def instantiates (m : Model D Q) (x : D) (c : Quotient m.exactResemblance) :=
  ∃ q, m.has x q ∧ Quotient.mk m.exactResemblance q = c

/-- Replace individual qualities with their exact resemblance classes. -/
def classes (m : Model D Q) : Model D (Quotient m.exactResemblance) :=
  ⟨instantiates m, ⟨Eq, Eq.refl, Eq.symm, Eq.trans⟩⟩

/-- Admissible tests concern exact kinds, regardless of their particular representatives. -/
def qualitative (m : Model D Q) : Identity.Family D :=
  fun p => ∃ c, p = fun x => instantiates m x c

/-- The identity of indiscernibles for the exact-kind tests. -/
def QualitativePII (m : Model D Q) := Identity.PII (qualitative m)

/-- An instance of a class has a representative exactly resembling the given quality. -/
theorem instantiates_iff (m : Model D Q) (x : D) (q : Q) :
    instantiates m x (Quotient.mk m.exactResemblance q) ↔
    ∃ r, m.has x r ∧ m.exactResemblance.r r q := by
  constructor
  · rintro ⟨r, hr, h⟩
    exact ⟨r, hr, Quotient.exact h⟩
  · rintro ⟨r, hr, h⟩
    exact ⟨r, hr, Quotient.sound h⟩

/-- Sharing at the level of resemblance classes is precisely having a common exact kind. -/
theorem common_iff (m : Model D Q) : CommonKind m ↔ Shared (classes m) := by
  constructor
  · rintro ⟨x, y, q, r, h, hx, hy, hr⟩
    exact ⟨x, y, _, h, ⟨q, hx, Quotient.sound hr⟩, ⟨r, hy, rfl⟩⟩
  · rintro ⟨x, y, c, h, ⟨q, hx, hq⟩, ⟨r, hy, hr⟩⟩
    exact ⟨x, y, q, r, h, hx, hy, Quotient.exact (hq.trans hr.symm)⟩

/-- Qualitative PII is bundle extensionality for the quotient representation. -/
theorem pii_iff (m : Model D Q) :
    QualitativePII m ↔ BundleIdentity (classes m) := by
  have e := Predication.indexed_iff (instantiates m)
  exact ⟨fun h x y p => h x y ((e x y).mpr p), fun h x y p => h x y ((e x y).mp p)⟩

/-- A shared quality at once supplies exact resemblance. -/
theorem shared_implies : Implies (Shared (D := D) (Q := Q)) CommonKind := by
  rintro m ⟨x, y, q, h, hx, hy⟩
  exact ⟨x, y, q, q, h, hx, hy, m.exactResemblance.iseqv.refl q⟩

/-- With just one representative per exact kind, qualitative sharing is numerical sharing. -/
theorem shared_iff :
    Equivalent (restrict (UniqueQuality (D := D) (Q := Q)) Shared)
      (restrict UniqueQuality CommonKind) := by
  intro m
  refine ⟨shared_implies m.val, ?_⟩
  rintro ⟨x, y, q, r, h, hx, hy, hr⟩
  obtain rfl := m.property q r hr
  exact ⟨x, y, q, h, hx, hy⟩

/-- Under nonemptiness, particular qualities suffice for numerical bundle individuation. -/
theorem particular_implies :
    Implies (restrict (NoBare (D := D) (Q := Q)) Particular)
      (restrict NoBare BundleIdentity) := by
  intro m h x y e
  obtain ⟨q, hq⟩ := m.property x
  exact h x y q hq ((e q).mp hq)

/-- Qualitative PII implies individuation by the finer inventory of qualities. -/
theorem pii_implies : Implies (QualitativePII (D := D) (Q := Q)) BundleIdentity := by
  intro m h x y e
  apply (pii_iff m).mp h x y
  intro c
  constructor
  · rintro ⟨q, hq, rfl⟩
    exact ⟨q, (e q).mp hq, rfl⟩
  · rintro ⟨q, hq, rfl⟩
    exact ⟨q, (e q).mpr hq, rfl⟩

/-- A bundle of unique exact qualities satisfies qualitative PII exactly when extensional. -/
theorem bundle_iff :
    Equivalent (restrict (UniqueQuality (D := D) (Q := Q)) QualitativePII)
      (restrict UniqueQuality BundleIdentity) := by
  intro m
  refine ⟨pii_implies m.val, ?_⟩
  intro h
  apply (pii_iff m.val).mpr
  intro x y e
  apply h x y
  intro q
  have k := e (Quotient.mk m.val.exactResemblance q)
  change instantiates _ _ _ ↔ instantiates _ _ _ at k
  rw [instantiates_iff, instantiates_iff] at k
  constructor
  · intro hx
    obtain ⟨r, hr, he⟩ := k.mp ⟨q, hx, m.val.exactResemblance.iseqv.refl q⟩
    obtain rfl := m.property r q he
    exact hr
  · intro hy
    obtain ⟨r, hr, he⟩ := k.mpr ⟨q, hy, m.val.exactResemblance.iseqv.refl q⟩
    obtain rfl := m.property r q he
    exact hr

/-- Two bearers with distinct but exactly resembling tropes. -/
def replicas : Model Bool Bool :=
  ⟨Eq, ⟨fun _ _ => True, fun _ => trivial, fun _ => trivial, fun _ _ => trivial⟩⟩

/-- Two bearers each with its own quality of a different kind. -/
def contrasted : Model Bool Bool :=
  ⟨Eq, ⟨Eq, Eq.refl, Eq.symm, Eq.trans⟩⟩

/-- Two bearers which share both qualities in the inventory. -/
def sharedQuality : Model Bool Bool :=
  ⟨fun _ _ => True, ⟨Eq, Eq.refl, Eq.symm, Eq.trans⟩⟩

/-- Each replica has a different trope, yet no test on resemblance classes distinguishes them. -/
theorem replica_failure : BundleIdentity replicas ∧ ¬ QualitativePII replicas := by
  refine ⟨fun x y h => (h y).mpr rfl, ?_⟩
  intro h
  have e := (pii_iff replicas).mp h false true
  apply Bool.false_ne_true
  apply e
  intro c
  constructor
  · rintro ⟨q, _, rfl⟩
    exact ⟨true, rfl, Quotient.sound (show replicas.exactResemblance.r true q from trivial)⟩
  · rintro ⟨q, _, rfl⟩
    exact ⟨false, rfl, Quotient.sound (show replicas.exactResemblance.r false q from trivial)⟩

/-- Even with a quality per bearer, qualitative PII is strictly stronger than bundle identity. -/
theorem pii_strict :
    Strict (restrict (NoBare (D := Bool) (Q := Bool)) QualitativePII)
      (restrict NoBare BundleIdentity) := by
  refine ⟨fun m => pii_implies m.val,
    ⟨⟨replicas, fun x => ⟨x, rfl⟩⟩, replica_failure⟩, ?_⟩
  exact ⟨⟨contrasted, fun x => ⟨x, rfl⟩⟩,
    (bundle_iff ⟨contrasted, fun _ _ h => h⟩).mpr (fun _ y h => (h y).mpr rfl)⟩

/-- Actual sharing conflicts with exclusive ownership of every quality. -/
theorem sharing_conflict :
    Conflict (restrict (NoBare (D := Bool) (Q := Bool)) Particular)
      (restrict NoBare Shared) := by
  refine ⟨⟨⟨contrasted, fun x => ⟨x, rfl⟩⟩, fun _ _ _ h k => h.trans k.symm⟩,
    ⟨⟨sharedQuality, fun x => ⟨x, trivial⟩⟩, false, true, true, by decide, trivial, trivial⟩, ?_⟩
  rintro ⟨_, h, x, y, q, ne, hx, hy⟩
  exact ne (h x y q hx hy)

/-- Uniqueness per kind, particularity and actual qualitative commonality conflict only jointly. -/
theorem sharing_trilemma :
    Trilemma (restrict (NoBare (D := Bool) (Q := Bool)) Particular)
      (restrict NoBare UniqueQuality) (restrict NoBare CommonKind) := by
  refine ⟨⟨⟨contrasted, fun x => ⟨x, rfl⟩⟩, fun _ _ _ h k => h.trans k.symm, fun _ _ h => h⟩,
    ⟨⟨replicas, fun x => ⟨x, rfl⟩⟩, fun _ _ _ h k => h.trans k.symm,
      false, true, false, true, by decide, rfl, rfl, trivial⟩,
    ⟨⟨sharedQuality, fun x => ⟨x, trivial⟩⟩, fun _ _ h => h,
      false, true, true, true, by decide, trivial, trivial, rfl⟩, ?_⟩
  intro m h u s
  exact sharing_conflict.incompatible ⟨m, h, (shared_iff ⟨m.val, u⟩).mpr s⟩

end PhilLib.Qualities
