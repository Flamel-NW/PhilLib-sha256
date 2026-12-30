import PhilLib.Logic.Background
import PhilLib.Metaphysics.Identity

/-!
# Predicate and resemblance classifications

Predicate letters and the primitive resemblance test are independent inputs.
The two reconstructions compare which collections of particulars they classify
together. They make no claim that the extensions in the metalanguage are
themselves properties in a nominalist's ontology.
-/

namespace PhilLib.Nominalism

open Comparison Identity

variable {D P : Type}

/-- A stock of predicates and a symmetric, reflexive resemblance relation.
Similarity need not be transitive. -/
structure Profile (D P : Type) where
  applies : P → D → Prop
  alike : Relation D
  refl : ∀ x, alike x x
  symm : ∀ x y, alike x y → alike y x

/-- A classification is the extension of one predicate from the stock. -/
def Predicable (m : Profile D P) : Family D :=
  fun c => ∃ p, c = m.applies p

/-- Some predicate applies throughout the collection, perhaps also beyond it. -/
def Common (m : Profile D P) (c : D → Prop) := ∃ p, ∀ x, c x → m.applies p x

/-- Every two members of the collection resemble one another. -/
def Pairwise (m : Profile D P) (c : D → Prop) :=
  ∀ x y, c x → c y → m.alike x y

/-- Every individual resembling all members already belongs to the collection. -/
def Closed (m : Profile D P) (c : D → Prop) :=
  ∀ x, (∀ y, c y → m.alike x y) → c x

/-- A simple resemblance classification picks a maximal pairwise community. -/
def Cluster (m : Profile D P) : Family D := fun c => Pairwise m c ∧ Closed m c

/-- Exact agreement on the admissible classifications. -/
def Agreement (m : Profile D P) := Equivalent (Predicable m) (Cluster m)

/-- Applying the same predicate supplies a sufficient condition for resemblance. -/
def Link (m : Profile D P) := ∀ p, Pairwise m (m.applies p)

/-- No predicate extension leaves out anyone resembling all its members. -/
def Exhaustive (m : Profile D P) := ∀ p, Closed m (m.applies p)

/-- Maximal resemblance communities always have a common predicate. -/
def Perfect (m : Profile D P) := ∀ c, Cluster m c → Common m c

/-- Closure of a pairwise community is precisely maximality by inclusion. -/
theorem maximal_iff (m : Profile D P) (c : D → Prop) (h : Pairwise m c) :
    Closed m c ↔ ∀ d, Pairwise m d → Implies c d → Implies d c := by
  constructor
  · exact fun e _ k sub x hx => e x fun y hy => k x y hx (sub y hy)
  · intro k x a
    apply k (fun y => y = x ∨ c y) _ (fun _ b => .inr b) x (.inl rfl)
    rintro u v (rfl | p) (rfl | q)
    · exact m.refl _
    · exact a _ q
    · exact m.symm _ _ (a _ p)
    · exact h _ _ p q

/-- Recovering all predicate extensions by resemblance requires the link
and closure of each extension. -/
theorem predicate_iff :
    Equivalent (fun m : Profile D P => Implies (Predicable m) (Cluster m))
      (fun m => Link m ∧ Exhaustive m) := by
  intro m
  constructor
  · exact fun h => ⟨fun p => (h _ ⟨p, rfl⟩).1, fun p => (h _ ⟨p, rfl⟩).2⟩
  · rintro ⟨h, k⟩ _ ⟨p, rfl⟩
    exact ⟨h p, k p⟩

/-- In the reverse direction, maximality turns a common predicate into an
exactly coextensive predicate if each predicate already supplies resemblance. -/
theorem cluster_iff :
    Equivalent (restrict (Link (D := D) (P := P))
      (fun m => Implies (Cluster m) (Predicable m))) (restrict Link Perfect) := by
  intro m
  constructor
  · intro h c e
    obtain ⟨p, rfl⟩ := h c e
    exact ⟨p, fun _ a => a⟩
  · intro h c e
    obtain ⟨p, k⟩ := h c e
    exact ⟨p, (Equivalent.eq fun x => ⟨k x,
      (maximal_iff m.val c e.1).mp e.2 _ (m.property p) k x⟩)⟩

/-- Three distinct questions enter the extensional comparison. -/
theorem agreement_iff :
    Equivalent (Agreement (D := D) (P := P)) (fun m => Link m ∧ Exhaustive m ∧ Perfect m) := by
  intro m
  constructor
  · intro h
    obtain ⟨f, g⟩ := equivalent_iff.mp h
    obtain ⟨a, b⟩ := (predicate_iff m).mp f
    exact ⟨a, b, (cluster_iff ⟨m, a⟩).mp g⟩
  · rintro ⟨a, b, c⟩
    exact equivalent_iff.mpr ⟨(predicate_iff m).mpr ⟨a, b⟩, (cluster_iff ⟨m, a⟩).mpr c⟩

/-- Agreement transfers the identity of indiscernibles between the two vocabularies. -/
theorem pii_iff :
    Equivalent (restrict (Agreement (D := D) (P := P)) (fun m => PII (Predicable m)))
      (restrict Agreement (fun m => PII (Cluster m))) :=
  fun m => iff_of_eq (congrArg PII (Equivalent.eq m.property))

/-- No two strictly nested extensions can both be maximal communities. -/
theorem no_nesting {m : Profile D P} (h : Agreement m) {p q : P}
    (k : Implies (m.applies p) (m.applies q)) : Equivalent (m.applies p) (m.applies q) := by
  have a := (h _).mp ⟨p, rfl⟩
  have b := (h _).mp ⟨q, rfl⟩
  exact equivalent_iff.mpr ⟨k, (maximal_iff _ _ a.1).mp a.2 _ b.1 k⟩

/-- Three particulars. Each misses a different predicate. Resemblance is
verified separately against pairwise predicate sharing. -/
def triangle : Profile (Fin 3) (Fin 3) :=
  ⟨fun p x => p ≠ x, fun _ _ => True, fun _ => trivial, fun _ _ _ => trivial⟩

/-- Even resemblance analyzed as sharing some predicate admits the triangle. -/
theorem triangle_sharing :
    ∀ x y, triangle.alike x y ↔ ∃ p, triangle.applies p x ∧ triangle.applies p y := by
  unfold triangle
  decide

/-- Goodman's imperfect community. Each pair shares a predicate, yet the
maximal collection has none common to all its members. -/
theorem imperfect :
    Link triangle ∧ Cluster triangle (fun _ => True) ∧ ¬ Common triangle (fun _ => True) := by
  refine ⟨fun _ _ _ _ _ => trivial, ⟨fun _ _ _ _ => trivial, fun _ _ => trivial⟩, ?_⟩
  exact fun ⟨p, h⟩ => h p trivial rfl

/-- Sharing a common predicate strictly entails pairwise resemblance in the triangle. -/
theorem common_strict : Strict (Common triangle) (Pairwise triangle) :=
  ⟨fun _ ⟨p, h⟩ x y a b => imperfect.1 p x y (h x a) (h y b),
    ⟨_, imperfect.2.1.1, imperfect.2.2⟩,
    ⟨fun x => x = 0, 1, by rintro _ rfl; change (1 : Fin 3) ≠ 0; decide⟩⟩

/-- A companionship case. One predicate is more discriminating than another
even though every individual resembles every other. -/
def nested : Profile Bool Bool :=
  ⟨fun p x => p = true ∨ x = true, fun _ _ => True, fun _ => trivial, fun _ _ _ => trivial⟩

/-- Even perfect maximal communities may erase a narrower predicate. -/
theorem companions :
    Separates (fun m : Profile Bool Bool => Link m ∧ Perfect m) Agreement := by
  refine ⟨nested, ⟨fun _ _ _ _ _ => trivial, fun _ _ => ⟨true, fun _ _ => .inl rfl⟩⟩, ?_⟩
  intro h
  have k := no_nesting h (p := false) (q := true) (fun _ _ => .inl rfl)
  exact ((k false).mpr (.inl rfl)).elim Bool.false_ne_true Bool.false_ne_true

/-- A discriminating predicate for every singleton suffices when resemblance
is exact identity. Both reconstructions can then succeed together. -/
theorem singleton_agreement (D : Type) [Nonempty D] :
    Agreement (⟨Eq, Eq, Eq.refl, fun _ _ h => h.symm⟩ : Profile D D) := by
  intro c
  constructor
  · rintro ⟨p, rfl⟩
    exact ⟨fun _ _ a b => Eq.trans (Eq.symm a) b, fun _ h => Eq.symm (h p rfl)⟩
  · rintro ⟨h, k⟩
    obtain ⟨d⟩ := (inferInstance : Nonempty D)
    have ex : ∃ x, c x := by
      apply Classical.byContradiction
      exact fun n => n ⟨d, k d (fun y e => (n ⟨y, e⟩).elim)⟩
    obtain ⟨x, a⟩ := ex
    exact ⟨x, Equivalent.eq fun y => ⟨h x y a, fun e => e ▸ a⟩⟩

end PhilLib.Nominalism
