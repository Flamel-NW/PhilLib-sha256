import PhilLib.Metaphysics.PersonalIdentity

/-!
# Repair, reassembly and the ship of Theseus

Plutarch, *Life of Theseus* 23.1 (Perrin), reports successive repairs and
opposing judgments about survival. Hobbes, *De Corpore* II.11, supposes
complete replacement and a second ship made from the saved timbers in order.
We model a finite yard with one slot repaired per visit. Completion and
reassembly share a final observation date. The repaired ship stays in service.

We use the chain, preservation and simultaneous-stage tests from
`PersonalIdentity` only as relations on dated stages. A ship label can recur
at different dates. Whether repair or recovery of the ordered planks suffices
for that recurrence is a further premise. No test of seaworthiness is inferred
from the inventory.
-/

namespace PhilLib.Theseus

open Comparison PersonalIdentity

/-- Each slot has two distinct plank tokens, its initial timber and its replacement. -/
inductive Plank (n : Nat) where
  | old (slot : Fin n)
  | fresh (slot : Fin n)
  deriving DecidableEq

/-- The service stages count completed repairs. Only the extended history admits
a reconstructed stage. The flag leaves every service stage unchanged. -/
inductive Stage (n : Nat) (rebuild : Bool) where
  | service (repairs : Fin (n + 1))
  | reconstructed (built : rebuild = true)

variable {n : Nat} {b : Bool}

/-- The stage before any work starts. -/
def start (n : Nat) (b : Bool) : Stage n b := .service 0

/-- The stage in service after the last visit to the yard. -/
def finish (n : Nat) (b : Bool) : Stage n b := .service (Fin.last n)

/-- The second hull is observed alongside the fully repaired vessel. -/
def date : Stage n b → Nat
  | .service t => t.val
  | .reconstructed _ => n

/-- After t visits, slots numbered below t contain fresh timber. -/
def inventory (t : Nat) (i : Fin n) : Plank n :=
  if i.val < t then .fresh i else .old i

/-- Save the actual occupant of each slot immediately before replacing it. -/
def removed (i : Fin n) : Plank n := inventory i.val i

/-- The builder reinstalls each saved token in its previous slot. -/
def hull : Stage n b → Fin n → Plank n
  | .service t => inventory t.val
  | .reconstructed _ => removed

/-- A swap replaces the indicated original and leaves every other slot intact. -/
def Swap (before after : Fin n → Plank n) (i : Fin n) :=
  before i = .old i ∧ after i = .fresh i ∧ ∀ j, j ≠ i → before j = after j

/-- Every scheduled visit makes exactly the proposed one-slot change. -/
theorem one_at_a_time (i : Fin n) : Swap (inventory i.val) (inventory (i.val + 1)) i := by
  refine ⟨by simp [inventory], by simp [inventory], ?_⟩
  intro j ne
  have diff : j.val ≠ i.val := fun e => ne (Fin.ext e)
  have same : j.val < i.val ↔ j.val < i.val + 1 := by omega
  simp only [inventory, same]

/-- The finished vessel and the reassembled one share no plank, even across slots. -/
theorem disjoint_hulls (i j : Fin n) :
    hull (finish n true) i ≠ hull (.reconstructed rfl) j := by
  simp [finish, hull, removed, inventory, i.isLt]

/-- A direct link requires successive visits in the service history and the
corresponding change of planks. An unrelated assembly supplies no such link. -/
def Repair (x y : Stage n b) :=
  ∃ i : Fin n, x = .service i.castSucc ∧ y = .service i.succ ∧ Swap (hull x) (hull y) i

/-- Exact recovery of timber and order at a later date is a rival successor test. -/
def SameTimber (x y : Stage n b) := date x < date y ∧ hull x = hull y

/-- Consecutive verified swaps give a nonempty path to every positive repair count. -/
theorem repair_path (t : Fin (n + 1)) (positive : 0 < t.val) :
    Continuous Repair (start n b) (.service t) := by
  obtain ⟨k, hk⟩ := t
  change 0 < k at positive
  induction k with
  | zero => exact (Nat.lt_irrefl _ positive).elim
  | succ k ih =>
    let i : Fin n := ⟨k, Nat.lt_of_succ_lt_succ hk⟩
    have step : Repair (Stage.service (rebuild := b) i.castSucc) (.service i.succ) :=
      ⟨i, rfl, rfl, one_at_a_time i⟩
    cases k with
    | zero => exact .direct step
    | succ k => exact .extend (ih (by omega) (by omega)) step

/-- In either history, repair continuity selects just the vessel in service
among final stages. A zero-slot yard would give an empty path. -/
theorem repair_successor (positive : 0 < n) (y : Stage n b) :
    (date y = n ∧ Continuous Repair (start n b) y) ↔ y = finish n b := by
  constructor
  · rintro ⟨last, path⟩
    cases y with
    | service t => exact congrArg Stage.service (Fin.ext last)
    | reconstructed _ =>
      cases path with
      | direct h | extend _ h =>
        obtain ⟨_, _, eq, _⟩ := h
        cases eq
  · rintro rfl
    exact ⟨rfl, repair_path (Fin.last n) positive⟩

/-- A label for the ordered inventory counts fresh slots. The saved planks
restore the inventory with count zero. -/
def timberLabel : Stage n b → Nat
  | .service t => t.val
  | .reconstructed _ => 0

/-- The reconstructed inventory coincides slot by slot with the initial one.
For each service stage the count already records its inventory. -/
theorem hull_inventory (x : Stage n b) :
    hull x = inventory (timberLabel x) := by
  cases x with
  | service _ => rfl
  | reconstructed _ =>
    funext i
    simp [hull, removed, inventory, timberLabel]

/-- In this schedule the count recovers the entire ordered inventory. The
first slot changed between unequal counts witnesses a difference. -/
theorem timber_exact (x y : Stage n b) : hull x = hull y ↔ timberLabel x = timberLabel y := by
  have bound (z : Stage n b) : timberLabel z ≤ n := by
    cases z with
    | service t => exact Nat.le_of_lt_succ t.isLt
    | reconstructed _ => exact Nat.zero_le _
  have diff (u v : Stage n b) (lt : timberLabel u < timberLabel v) : hull u ≠ hull v := by
    let i : Fin n := ⟨timberLabel u, Nat.lt_of_lt_of_le lt (bound v)⟩
    rw [hull_inventory, hull_inventory]
    intro e
    have bad := congrFun e i
    simp [inventory, i, lt] at bad
  constructor
  · intro h
    exact Nat.le_antisymm (Nat.le_of_not_lt fun lt => diff y x lt h.symm)
      (Nat.le_of_not_lt fun lt => diff x y lt h)
  · intro h
    rw [hull_inventory, hull_inventory, h]

/-- No later service stage has the original inventory. The alternative history
supplies exactly one such successor by restoring the removed planks. -/
theorem timber_successor (positive : 0 < n) (y : Stage n b) :
    SameTimber (start n b) y ↔ ∃ built : b = true, y = .reconstructed built := by
  unfold SameTimber
  rw [timber_exact]
  cases y with
  | service t =>
    simp [date, start, timberLabel]
    exact Nat.ne_of_lt
  | reconstructed h => exact ⟨fun _ => ⟨h, rfl⟩, fun _ => ⟨positive, rfl⟩⟩

/-- A second labeling gives every service stage one ship and any reconstruction another. -/
def serviceLabel : Stage n b → Nat
  | .service _ => 0
  | .reconstructed _ => 1

/-- Service labels distinguish simultaneous ships and persist through each repair. -/
theorem service_model :
    Single (date (n := n) (b := b)) serviceLabel ∧
    Preserves (S := Stage n b) Repair serviceLabel := by
  constructor
  · intro x y heq labels
    cases x <;> cases y <;> simp_all [date, serviceLabel, Fin.ext_iff]
  · rintro _ _ ⟨_, rfl, rfl, _⟩
    rfl

/-- For a nonempty hull, inventory labels distinguish simultaneous ships and
recur whenever the same planks return in order. -/
theorem timber_model (positive : 0 < n) :
    Single (date (n := n) (b := b)) timberLabel ∧
    Preserves (S := Stage n b) SameTimber timberLabel := by
  constructor
  · intro x y heq labels
    cases x <;> cases y <;> simp_all [date, timberLabel, Fin.ext_iff] <;> omega
  · exact fun x y h => (timber_exact x y).mp h.2

/-- With repair alone, both labelings distinguish simultaneous stages.
They disagree about the persistence of the original through all repairs. -/
theorem repair_only (positive : 0 < n) :
    Single (date (n := n) (b := false)) serviceLabel ∧
    Single (date (n := n) (b := false)) timberLabel ∧
    serviceLabel (start n false) = serviceLabel (finish n false) ∧
    timberLabel (start n false) ≠ timberLabel (finish n false) :=
  ⟨service_model.1, (timber_model positive).1, rfl, Nat.ne_of_lt positive⟩

/-- With reassembly, each pair of demands has a model. Preserving every
repair and restoring identity with the old timbers together give both final
stages one label, violating the demand for distinct coeval ships. -/
theorem reassembly_trilemma (positive : 0 < n) :
    Trilemma (Single (L := Nat) (date (n := n) (b := true)))
      (Preserves Repair) (Preserves SameTimber) := by
  refine ⟨⟨serviceLabel, service_model⟩, ⟨timberLabel, timber_model positive⟩,
    ⟨fun _ => 0, fun _ _ _ => rfl, fun _ _ _ => rfl⟩, ?_⟩
  intro label single repair timber
  have service := (preserves_iff Repair label).mp repair _ _
    ((repair_successor positive (finish n true)).mpr rfl).2
  have restored := timber _ _ ((timber_successor positive (.reconstructed rfl)).mpr ⟨rfl, rfl⟩)
  have collision := single (finish n true) (.reconstructed rfl) rfl (service.symm.trans restored)
  cases collision

end PhilLib.Theseus
