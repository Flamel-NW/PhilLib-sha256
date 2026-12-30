import PhilLib.Language.Character

/-!
# Dubbing, borrowing and descriptive identification

Nodes are uses of a name. Edges represent proposed reference-preserving
borrowings, selected before testing an assignment. Merely hearing a name or
reusing its sound need not count as such an edge.
-/

namespace PhilLib.Language.Transmission

open Comparison Character
variable {X D W : Type}

/-- Proposed dubbings and directed borrowing links between individual uses. -/
structure History (X D : Type) where
  dub : X → D → Prop
  borrows : Relation X

/-- A finite borrowing chain runs from an initial dubbing to a later use.
The first endpoint of each edge is the lender. -/
inductive Origin (h : History X D) : X → D → Prop where
  | start {x d} : h.dub x d → Origin h x d
  | pass {x y d} : Origin h x d → h.borrows x y → Origin h y d

/-- Every use has a finite chain to at least one dubbing. -/
def Rooted (h : History X D) := ∀ x, ∃ d, Origin h x d

/-- All chains ending at the same use lead back to the same object. -/
def Coherent (h : History X D) := ∀ x d e, Origin h x d → Origin h x e → d = e

/-- An assignment respects each individual dubbing and borrowing. -/
def Local (h : History X D) (r : X → D) :=
  (∀ x d, h.dub x d → r x = d) ∧ (∀ x y, h.borrows x y → r y = r x)

/-- An assignment agrees with every origin of each use. -/
def Inherits (h : History X D) (r : X → D) := ∀ x d, Origin h x d → r x = d

/-- An associated description must single out the assigned referent at every use. -/
def Identifies (F : X → D → Prop) (r : X → D) :=
  ∀ x, F x (r x) ∧ ∀ d, F x d → d = r x

/-- Respect for individual links propagates the original reference down arbitrary chains. -/
theorem propagation (h : History X D) : Implies (Local h) (Inherits h) := by
  intro r hr x d chain
  induction chain with
  | start hd => exact hr.1 _ _ hd
  | pass _ link ih => exact (hr.2 _ _ link).trans ih

/-- When every use has a source, agreement with origins recovers each borrowing constraint. -/
theorem local_iff (h : History X D) (root : Rooted h) :
    Equivalent (Local h) (Inherits h) := by
  intro r
  refine ⟨propagation h r, fun k => ⟨fun x d hd => k x d (.start hd), ?_⟩⟩
  intro x y link
  obtain ⟨d, hd⟩ := root x
  exact (k y d (.pass hd link)).trans (k x d hd).symm

/-- A link disconnected from all dubbings escapes an origin-only test. -/
theorem rootless_strict :
    ∃ h : History Bool Bool, ¬ Rooted h ∧ Strict (Local h) (Inherits h) := by
  let h : History Bool Bool := ⟨fun _ _ => False, fun x y => x = false ∧ y = true⟩
  have none : ∀ x d, ¬ Origin h x d := by
    intro x d chain
    induction chain with
    | start hd => exact hd
    | pass _ _ ih => exact ih
  refine ⟨h, ?_, propagation h, ⟨id, fun x d e => (none x d e).elim, ?_⟩,
    ⟨fun _ => true, fun _ _ bad => bad.elim, fun _ _ _ => rfl⟩⟩
  · intro root
    obtain ⟨d, hd⟩ := root false
    exact none _ d hd
  · exact fun k => Bool.false_ne_true (k.2 false true ⟨rfl, rfl⟩).symm

/-- A rooted history admits a total assignment precisely if converging chains agree. -/
theorem realization_iff :
    Equivalent (restrict Rooted (fun h : History X D => ∃ r, Local h r))
      (restrict Rooted Coherent) := by
  intro h
  constructor
  · rintro ⟨r, hr⟩ x d e hd he
    exact (propagation _ _ hr x d hd).symm.trans (propagation _ _ hr x e he)
  · intro agree
    refine ⟨fun x => Classical.choose (h.property x), (local_iff _ h.property _).mpr ?_⟩
    exact fun x d hd => agree x _ d (Classical.choose_spec (h.property x)) hd

/-- Once every use is rooted, any two admissible reference assignments coincide. -/
theorem assignment_unique (h : History X D) (root : Rooted h)
    {r s : X → D} (hr : Local h r) (hs : Local h s) : r = s := by
  funext x
  obtain ⟨d, hd⟩ := root x
  exact (propagation _ _ hr x d hd).trans (propagation _ _ hs x d hd).symm

/-- On a rooted history, the descriptive test recovers exactly the historical assignments
when each inherited referent uniquely satisfies the description supplied at its use. -/
theorem descriptive_agreement (h : History X D) (root : Rooted h) (F : X → D → Prop)
    (accurate : ∀ x d, Origin h x d → F x d ∧ ∀ e, F x e → e = d) :
    Equivalent (Local h) (Identifies F) := by
  intro r
  constructor
  · intro hr x
    obtain ⟨d, hd⟩ := root x
    rw [propagation h r hr x d hd]
    exact accurate x d hd
  · intro k
    exact (local_iff h root r).mpr fun x d hd => (accurate x d hd).2 _ (k x).1

/-- If the associated description excludes an inherited object, the two tests
conflict whenever both have assignments taken separately. -/
theorem descriptive_conflict (h : History X D) (F : X → D → Prop)
    (history : ∃ r, Local h r) (description : ∃ r, Identifies F r)
    {x : X} {d : D} (chain : Origin h x d) (error : ¬ F x d) :
    Conflict (Local h) (Identifies F) := by
  refine ⟨history, description, ?_⟩
  rintro ⟨r, hr, hf⟩
  exact error ((propagation _ _ hr x d chain) ▸ (hf x).1)

/-- An initial use dubs false, and a second use borrows from it. -/
def relay : History Bool Bool :=
  ⟨fun x d => x = false ∧ d = false, fun x y => x = false ∧ y = true⟩

/-- The second speaker's description picks out the other object. -/
theorem mistaken_borrower : Conflict (Local relay) (Identifies (fun x d => d = x)) := by
  have chain : Origin relay true false := .pass (.start ⟨rfl, rfl⟩) ⟨rfl, rfl⟩
  exact descriptive_conflict relay _ ⟨fun _ => false, fun _ _ h => h.2.symm, fun _ _ _ => rfl⟩
    ⟨id, fun _ => ⟨rfl, fun _ e => e⟩⟩ chain Bool.false_ne_true

/-- Test a term's actual designations against its alleged dubbings and borrowings. -/
def Tracks (h : History X D) (actual : X → W) (t : Term X W D) :=
  Local h (fun x => denote (t x) (actual x))

/-- Tracking the stipulated transmission and contributing objects directly are
independent. Rigid descriptions supply the non-direct cases. -/
theorem tracking_independent :
    Independent (Tracks relay (id : Bool → Bool)) Direct := by
  let desc : (Bool → Bool) → Term Bool Bool Bool :=
    fun f x => .description (singleton (f x))
  have indirect : ∀ f, ¬ Direct (desc f) := by
    intro f bad
    obtain ⟨_, e⟩ := bad false
    cases e
  have history : Local relay (fun _ => false) :=
    ⟨fun _ _ h => h.2.symm, fun _ _ _ => rfl⟩
  have fails : ¬ Local relay id :=
    fun h => Bool.false_ne_true (h.2 false true ⟨rfl, rfl⟩).symm
  exact ⟨⟨⟨desc (fun _ => false), history, indirect _⟩,
    ⟨speaker id, fun c => ⟨c, rfl⟩, fails⟩⟩,
    ⟨speaker (fun _ => false), history, fun _ => ⟨false, rfl⟩⟩, ⟨desc id, fails, indirect _⟩⟩

end PhilLib.Language.Transmission
