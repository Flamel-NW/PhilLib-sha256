import PhilLib.Logic.TemporalApplications

namespace PhilLibTest.TimeInterface
open PhilLib Time

-- A path label is not an instant. Composing membership with an occurrence
-- relation keeps the existential witness inside the selected history.
example {T H E : Type} (c : Cone T H) (e : T → E → Prop) (p : E → Prop) (h : H) :
    During (followedBy c.onPath e) p h ↔ Along c (fun t => ∃ x, e t x ∧ p x) h :=
  during_followedBy c.onPath e p h

-- Occurrence along each path of a fork still supplies no shared instant.
example : (∀ h, During Examples.fork.onPath (fun _ => True) h) ∧
    ¬ Shared Examples.fork (fun _ => True) := by
  refine ⟨fun h => ⟨h,rfl,trivial⟩, ?_⟩
  rintro ⟨t,all,_⟩
  exact Bool.false_ne_true ((show t = false from all false).symm.trans (all true))

-- Combine a two-date clock and two different labels into one coarse report.
-- Only predicates of the reported pair are tested by the transported query.
example : let src := occurrences (fun _ : Unit => fun _ : Bool => True) Eq
    let dst := occurrences (fun _ : Unit => fun _ : Unit => True) (fun _ _ : Unit => True)
    let report := fun _ : Bool × Bool => ((), ())
    ∀ p, During src (p ∘ report) () ↔ During dst p () := by
  intro src dst report
  apply (during_map_iff src dst report () ()).mpr
  rintro ⟨⟨⟩,⟨⟩⟩
  exact ⟨fun _ => ⟨trivial,trivial⟩,fun _ => ⟨(false,false),⟨trivial,rfl⟩,rfl⟩⟩

-- The projections cover all dates and all labels separately. Adding the
-- off-diagonal pairs changes the answer to joint tests.
example : let w := fun _ : Unit => fun _ : Bool => True
    let src := occurrences w Eq
    let dst := occurrences w (fun _ _ : Bool => True)
    (∀ t, ∃ x, src () (t,x)) ∧ (∀ x, ∃ t, src () (t,x)) ∧
    ¬ (∀ p, During src (p ∘ id) () ↔ During dst p ()) := by
  intro w src dst
  refine ⟨fun t => ⟨t,trivial,rfl⟩,fun x => ⟨x,trivial,rfl⟩,?_⟩
  intro agree
  obtain ⟨z,h,e⟩ := ((during_map_iff src dst id () ()).mp agree (false,true)).mpr
    ⟨trivial,trivial⟩
  change z = (false,true) at e
  subst z
  exact Bool.false_ne_true h.2

-- In a local inventory an occupant of a later date can make a tensed
-- existential true without being available as a witness now.
example : let e := Eq (α := Bool)
    let m := Inventory.localOnly e
    let r := TemporalOntology.earlier
    During (occurrences r e) (fun z => z.2 = true) false ∧
    ¬ TemporalOntology.Witness r m false (fun _ x => x = true) := by
  intro e m r
  constructor
  · exact (during_occurrences r e (fun _ x => x = true) false).mpr
      ⟨true,⟨rfl,rfl⟩,true,rfl,rfl⟩
  · rintro ⟨x,here,_,_,_,rfl⟩
    exact Bool.false_ne_true here

-- The last live position is an eligible witness for inclusive eventuality
-- but is excluded by strict Prior future and strong next.
example (n : Nat) : let h := LTL.through n
    LTL.Eventually h (fun _ => True) n ∧ ¬ Tense.F (LTL.before h) (fun _ => True) n := by
  intro h
  refine ⟨⟨n,Nat.le_refl _,Nat.le_refl _,trivial⟩,fun a => ?_⟩
  exact Nat.not_succ_le_self n ((LTL.strict_future h _ n).mp a).1

-- An order embedding into a finer clock can miss events at skipped dates.
example : let r : Relation Nat := (· < ·)
    let f := fun t : Nat => 2 * t
    (∀ i j, r i j ↔ r (f i) (f j)) ∧
    ¬ (∀ p, During r (p ∘ f) 0 ↔ During r p (f 0)) := by
  intro r f
  refine ⟨by unfold r f; intros; omega,fun all => ?_⟩
  obtain ⟨t,_,e⟩ := ((during_map_iff r r f 0 (f 0)).mp all 1).mpr (by decide)
  unfold f at e
  omega

-- Place a root before a reverse copy of the naturals. Every two dates
-- are comparable, but there is no first successor of the root. No choice
-- of enabled steps can factor strict future through an inclusive suffix.
example : let r : Relation (Option Nat) := fun x y =>
      match x,y with
      | _,none => False
      | none,some _ => True
      | some i,some j => j < i
    let suffix := fun t u => t = u ∨ r t u
    Tense.StrictFlow r ∧ (∀ x y, Comparable r x y) ∧
    ¬ ∃ (next : Option Nat → Option Nat) (enabled : Option Nat → Prop),
      ∀ p t, During r p t ↔ enabled t ∧ During suffix p (next t) := by
  intro r suffix
  refine ⟨⟨?_,?_⟩,?_,?_⟩
  · rintro (_ | x) <;> simp [r]
  · rintro (_ | x) (_ | y) (_ | z) <;> simp [r] <;> omega
  · rintro (_ | x) (_ | y) <;> simp [Comparable,r] <;> omega
  · rintro ⟨next,enabled,agree⟩
    have row := (during_next_iff r next enabled suffix).mp agree none
    have ok := ((row (some 0)).mp trivial).1
    cases e : next none with
    | none => exact (row none).mpr ⟨ok,.inl e⟩
    | some k =>
      have bad := ((row (some (k+1))).mp trivial).2
      simp [suffix,e,r] at bad
      omega

end PhilLibTest.TimeInterface
