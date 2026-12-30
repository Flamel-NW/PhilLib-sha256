import PhilLib.Logic.Comparison
import PhilLib.Logic.Determination

/-!
# Mental properties and their bearers

Particulars and properties belong to different types. Classification of a
mental property as physical is literal inclusion in the physical inventory.
The extensional co-instantiation of two properties is a separate question.
-/

namespace PhilLib.MindBody

open Comparison
variable {D K : Type}

/-- An inventory of subjects and their properties. Every physical property
has only physical bearers. Mental subjects have some mental property. -/
structure Inventory (D K : Type) where
  has : D → K → Prop
  mental : K → Prop
  physical : K → Prop
  material : D → Prop
  carrier : ∀ x p, has x p → physical p → material x

/-- A bearer of at least one mental property. -/
def Subject (m : Inventory D K) (x : D) := ∃ p, m.mental p ∧ m.has x p

/-- Every mental subject is a physical particular. -/
def Token (m : Inventory D K) := ∀ x, Subject m x → m.material x

/-- Every instantiated mental property is itself physical. -/
def Identity (m : Inventory D K) :=
  ∀ p, m.mental p → (∃ x, m.has x p) → m.physical p

/-- Every mental instance has a physical property locally sufficient
for the mental property throughout this inventory. -/
def Realized (m : Inventory D K) :=
  ∀ x p, m.mental p → m.has x p →
    ∃ q, m.physical q ∧ m.has x q ∧ ∀ y, m.has y q → m.has y p

/-- A nonphysical subject alongside a material particular. -/
def SubstanceDual (m : Inventory D K) :=
  (∃ x, Subject m x ∧ ¬ m.material x) ∧ ∃ y, m.material y

/-- Both a nonphysical mental property and a physical property occur. -/
def PropertyDual (m : Inventory D K) :=
  (∃ p, m.mental p ∧ (∃ x, m.has x p) ∧ ¬ m.physical p) ∧
  ∃ q, m.physical q ∧ ∃ y, m.has y q

/-- A nonphysical subject must have an instantiated nonphysical mental
property given the restriction on physical properties in the inventory. -/
theorem dual_failure : Implies (SubstanceDual (D := D) (K := K)) (fun m => ¬ Identity m) := by
  rintro m ⟨⟨x, ⟨p, hp, h⟩, hn⟩, _⟩ e
  exact hn (m.carrier x p h (e p hp ⟨x, h⟩))

/-- A subject counterexample suffices for substance duality once a
material particular is available. -/
theorem substance_iff :
    Equivalent (SubstanceDual (D := D) (K := K))
      (fun m => ¬ Token m ∧ ∃ x, m.material x) := by
  classical
  simp [Equivalent, SubstanceDual, Token]

/-- Property duality similarly requires an instantiated physical kind. -/
theorem property_iff :
    Equivalent (PropertyDual (D := D) (K := K))
      (fun m => ¬ Identity m ∧ ∃ p, m.physical p ∧ ∃ x, m.has x p) := by
  classical
  simp [Equivalent, PropertyDual, Identity]

/-- The mental kind can serve as its own physical realizer. -/
theorem identity_realized : Implies (Identity (D := D) (K := K)) Realized :=
  fun _ h x p hp e => ⟨p, h p hp ⟨x, e⟩, e, fun _ a => a⟩

/-- The realizer and the mental property have the same bearer. -/
theorem realized_token : Implies (Realized (D := D) (K := K)) Token := by
  rintro m h x ⟨p, hp, e⟩
  obtain ⟨q, hq, g, _⟩ := h x p hp e
  exact m.carrier x q g hq

/-- Two distinct kinds with a common bearer. Only the second kind is
listed as physical. -/
def coinstantiated : Inventory Bool Bool :=
  ⟨fun x _ => x = true, fun p => p = false, fun p => p = true,
    fun x => x = true, fun _ _ h _ => h⟩

/-- Distinct subjects receive distinct properties. Whether the mental
subject counts as material can vary. -/
def divided (also : Prop) : Inventory Bool Bool :=
  ⟨fun x p => x = p, fun p => p = false, fun p => p = true,
    fun x => x = true ∨ also, fun _ _ h e => .inl (h.trans e)⟩

/-- A physical kind classified under both descriptions. -/
def common : Inventory Bool Bool :=
  ⟨fun x p => x = p, fun p => p = true, fun p => p = true,
    fun x => x = true, fun _ _ h e => h.trans e⟩

/-- Identity is satisfiable even with a subject. -/
theorem common_identity : Identity common ∧ Subject common true :=
  ⟨fun _ h _ => h, true, rfl, rfl⟩

/-- The physical property suffices for the mental property even when
they are different members of the inventory. -/
theorem coincident : Realized coinstantiated ∧ PropertyDual coinstantiated :=
  ⟨fun _ _ _ h => ⟨true, rfl, h, fun _ e => e⟩,
    ⟨false, rfl, ⟨true, rfl⟩, Bool.false_ne_true⟩, true, rfl, true, rfl⟩

/-- Distinguishing properties from their extensions separates type identity
from the local sufficiency criterion. -/
theorem identity_strict : Strict (Identity (D := Bool) (K := Bool)) Realized :=
  ⟨identity_realized, ⟨coinstantiated, coincident.1,
    ((property_iff _).mp coincident.2).1⟩, common, common_identity.1⟩

/-- Both subjects have the same physical kind. Only the second subject
has the mental kind. The carrier condition is met for both. -/
def duplicates : Inventory Bool Bool :=
  ⟨fun x p => p = true ∨ x = true, fun p => p = false, fun p => p = true,
    fun _ => True, fun _ _ _ _ => trivial⟩

/-- Agreement on instantiated physical kinds. -/
def physicalProfile (m : Inventory D K) (x : D) (p : K) :=
  m.physical p ∧ m.has x p

/-- Agreement on instantiated mental kinds. -/
def mentalProfile (m : Inventory D K) (x : D) (p : K) :=
  m.mental p ∧ m.has x p

/-- Mental instances transfer along an inclusion of physical profiles.
The sufficiency clause of realization supplies the transfer. -/
theorem transfer {m : Inventory D K} (r : Realized m) {x y : D}
    (inc : ∀ p, physicalProfile m x p → physicalProfile m y p) :
    ∀ p, mentalProfile m x p → mentalProfile m y p := by
  rintro p ⟨hp,h⟩
  obtain ⟨q,g,k,f⟩ := r x p hp h
  exact ⟨hp,f y (inc q ⟨g,k⟩).2⟩

/-- Local realization entails determination without a common realizer
for all instances of each mental property. -/
theorem realization_determines :
    Implies (Realized (D := D) (K := K))
      (fun m => Determines (physicalProfile m) (mentalProfile m)) := by
  intro m r
  apply (Determines.pointwise_iff _ _).mpr
  intro p x y e
  exact propext ⟨transfer r (fun q => Eq.mp (congrFun e q)) p,
    transfer r (fun q => Eq.mpr (congrFun e q)) p⟩

/-- Material subjects can coincide in physical kinds but differ mentally. -/
theorem duplicate_gap :
    Token duplicates ∧ ¬ Determines (physicalProfile duplicates) (mentalProfile duplicates) := by
  refine ⟨fun _ _ => trivial, ?_⟩
  have e : physicalProfile duplicates true = physicalProfile duplicates false := by
    funext p
    exact propext ⟨fun k => ⟨k.1,.inl k.1⟩,fun k => ⟨k.1,.inl k.1⟩⟩
  intro h
  exact Determines.refute_verdict (x := true) (y := false) e ⟨rfl,.inr rfl⟩
    (fun bad => bad.2.elim Bool.false_ne_true Bool.false_ne_true)
    ((Determines.pointwise_iff _ _).mp h false)

/-- Material status of the bearer need not supply a sufficient physical kind. -/
theorem realized_strict : Strict (Realized (D := Bool) (K := Bool)) Token := by
  exact ⟨realized_token, ⟨duplicates, duplicate_gap.1,
    fun h => duplicate_gap.2 (realization_determines _ h)⟩,
    coinstantiated, coincident.1⟩

/-- Property duality admits a physical bearer and local realization. -/
theorem dual_realization : Compatible (PropertyDual (D := Bool) (K := Bool)) Realized :=
  ⟨coinstantiated, coincident.2, coincident.1⟩

/-- The immaterial subject rules out the token thesis. Each position
has an instance with a mental subject and a physical particular. -/
theorem token_conflict : Conflict (SubstanceDual (D := Bool) (K := Bool)) Token := by
  refine ⟨⟨divided False, ⟨false, ⟨false, rfl, rfl⟩, ?_⟩, true, .inl rfl⟩,
    ⟨coinstantiated, realized_token _ coincident.1⟩, ?_⟩
  · exact fun h => h.elim Bool.false_ne_true id
  · exact fun ⟨m, d, h⟩ => ((substance_iff m).mp d).1 h

/-- Property duality directly conflicts with the type thesis. -/
theorem type_conflict : Conflict (PropertyDual (D := Bool) (K := Bool)) Identity :=
  ⟨⟨coinstantiated, coincident.2⟩, ⟨common, common_identity.1⟩,
    fun ⟨m, d, h⟩ => ((property_iff m).mp d).1 h⟩

end PhilLib.MindBody
