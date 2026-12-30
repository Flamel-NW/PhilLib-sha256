import PhilLib.Metaphysics.TemporalOntology
import PhilLib.Metaphysics.Persistence
import PhilLib.Logic.Tense

/-! Convex lifetimes on a dense chronology and the extra structure needed for temporal parts. -/

namespace PhilLibTest.ExtensionsTemporal
open PhilLib Comparison Inventory TemporalOntology

namespace Lifetimes
variable {T : Type}

-- Each date is occupied. Both individuals last for at least two ordered instants.
-- No individual can disappear at an intermediate instant and return later.
structure Admissible (r : Relation T) (e : T → Bool → Prop) : Prop where
  occupied : ∀ t, ∃ x, e t x
  lasts : ∀ x, ∃ t u, r t u ∧ e t x ∧ e u x
  convex : ∀ x t u v, r t u → r u v → e t x → e v x → e u x

abbrev Space (r : Relation T) := {m : Model T Bool // Admissible r m.occurs}
abbrev Now (r : Relation T) (m : Space r) := Presentism m.val
abbrev Block (r : Relation T) (m : Space r) := Growing r m.val
abbrev AllDates (r : Relation T) (m : Space r) := Eternalism m.val

def Pairwise (r : Relation T) :=
  Independent (Now r) (Block r) ∧ Independent (Now r) (AllDates r) ∧
  Independent (Block r) (AllDates r)

-- The two lifetimes partition the chronology into the strict past of c and its complement.
def shift (r : Relation T) (c t : T) : Bool → Prop
  | false => r t c
  | true => ¬ r t c

theorem four_dates (r : Relation T) (irr : ∀ t, ¬ r t t) (tr : Frame.Transitive r)
    {a b c d : T} (ab : r a b) (bc : r b c) (cd : r c d) :
    Pairwise r := by
  have ac := tr a b c ab bc
  have later : ¬ r d c := fun dc => irr c (tr c d c cd dc)
  have shared : Admissible r (fun _ _ => True) :=
    ⟨fun _ => ⟨false, trivial⟩, fun _ => ⟨a, b, ab, trivial, trivial⟩,
      fun _ _ _ _ _ _ _ _ => trivial⟩
  have change : Admissible r (shift r c) := by
    constructor
    · intro t
      exact (Classical.em (r t c)).elim (fun atPast => ⟨false, atPast⟩)
        (fun atRest => ⟨true, atRest⟩)
    · rintro (_ | _)
      · exact ⟨a, b, ab, ac, bc⟩
      · exact ⟨c, d, cd, irr c, later⟩
    · rintro (_ | _) t u v tu uv first last
      · exact tr u v c uv last
      · exact fun h => first (tr t u c tu h)
  let fixed : Space r := ⟨localOnly (fun _ _ => True), shared⟩
  let now : Space r := ⟨localOnly (shift r c), change⟩
  let block : Space r := ⟨accumulate r (shift r c), change⟩
  let all : Space r := ⟨total (shift r c), change⟩
  have p : Now r fixed := fun _ _ _ => trivial
  have q : Block r fixed := fun _ _ => ⟨fun _ => .inl trivial, fun _ => trivial⟩
  have s : AllDates r fixed := fun _ _ _ => trivial
  have n : Now r now := fun _ _ h => h
  have g : Block r block := fun _ _ => Iff.rfl
  have e : AllDates r all := fun _ _ h => h
  have lost : ¬ Block r now :=
    fun h => irr c ((h c false).mpr (.inr ⟨b, bc, bc⟩))
  have missing : ¬ AllDates r now := fun h => irr c (h c false ⟨b, bc⟩)
  have retained : ¬ Now r block :=
    fun h => irr c (h c false (.inr ⟨b, bc, bc⟩))
  have future : ¬ (shift r c b true ∨ ∃ t, r t b ∧ shift r c t true) := by
    rintro (h | ⟨t, before, h⟩)
    · exact h bc
    · exact h (tr t b c before bc)
  have absent : ¬ AllDates r block := fun h => future (h b true ⟨c, irr c⟩)
  have tooMany : ¬ Now r all := fun h => irr c (h c false ⟨b, bc⟩)
  have tooEarly : ¬ Block r all := fun h => future ((h b true).mp ⟨c, irr c⟩)
  exact ⟨⟨⟨⟨now, n, lost⟩, ⟨block, g, retained⟩⟩, ⟨fixed, p, q⟩, ⟨all, tooMany, tooEarly⟩⟩,
    ⟨⟨⟨now, n, missing⟩, ⟨all, e, tooMany⟩⟩, ⟨fixed, p, s⟩, ⟨block, retained, absent⟩⟩,
    ⟨⟨⟨block, g, absent⟩, ⟨all, e, tooEarly⟩⟩, ⟨fixed, q, s⟩, ⟨now, lost, missing⟩⟩⟩

theorem dense_case (r : Relation T) (irr : ∀ t, ¬ r t t) (tr : Frame.Transitive r)
    (dense : Tense.Dense r) (edge : ∃ t u, r t u) : Pairwise r := by
  obtain ⟨a, d, ad⟩ := edge
  obtain ⟨c, ac, cd⟩ := dense a d ad
  obtain ⟨b, ab, bc⟩ := dense a c ac
  exact four_dates r irr tr ab bc cd

-- Density needs only one edge to supply the four instants for two convex, lasting individuals.
-- extension: temporal-freedom
example (r : Relation T) (irr : ∀ t, ¬ r t t) (tr : Frame.Transitive r)
    (dense : Tense.Dense r) (edge : ∃ t u, r t u) :
    Independent (Now r) (Block r) ∧ Independent (Now r) (AllDates r) ∧
    Independent (Block r) (AllDates r) := dense_case r irr tr dense edge

-- Rational time realizes the assumptions, with midpoints witnessing density.
-- extension: temporal-freedom
example : Pairwise (fun t u : Rat => t < u) := by
  refine dense_case _ (fun _ => Rat.lt_irrefl) ?_ ?_ ⟨0, 1, by decide⟩
  · intro a b c ab bc
    obtain ⟨le, _⟩ := Rat.lt_iff_le_and_not_ge.mp ab
    obtain ⟨le', n⟩ := Rat.lt_iff_le_and_not_ge.mp bc
    exact Rat.lt_iff_le_and_not_ge.mpr ⟨Rat.le_trans le le', fun h => n (Rat.le_trans h le)⟩
  · intro a b ab
    have pos : (0 : Rat) < 1 + 1 := by grind
    refine ⟨(a + b) / (1 + 1), (Rat.lt_div_iff pos).mpr ?_, (Rat.div_lt_iff pos).mpr ?_⟩
    · rw [Rat.mul_add, Rat.mul_one]
      exact Rat.add_lt_add_left.mpr ab
    · rw [Rat.mul_add, Rat.mul_one]
      exact Rat.add_lt_add_right.mpr ab

-- For fixed occurrences, local and accumulated inventories agree uniformly exactly without exits.
-- extension: temporal-freedom
example {D : Type} (r : Relation T) (e : T → D → Prop) :
    (∀ m : Model T D, m.occurs = e → (Presentism m ↔ Growing r m)) ↔
      Quantified.Increasing r e := by
  constructor
  · intro agree u t edge x hx
    have g := (agree (localOnly e) rfl).mp (fun _ _ h => h)
    exact (g t x).mpr (.inr ⟨u, edge, hx⟩)
  · rintro persist m rfl
    have here (t : T) (x : D) :
        (m.occurs t x ∨ ∃ u, r u t ∧ m.occurs u x) → m.occurs t x :=
      fun h => h.elim id (fun ⟨u, edge, hx⟩ => persist u t edge x hx)
    exact ⟨fun p t x => ⟨fun h => .inl (p t x h), fun h => m.includes t x (here t x h)⟩,
      fun g t x h => here t x ((g t x).mp h)⟩

-- The block agrees uniformly with the all-times reading when every eventual occupant has appeared by every date.
-- extension: temporal-freedom
example {D : Type} (r : Relation T) (e : T → D → Prop) :
    (∀ m : Model T D, m.occurs = e → (Growing r m ↔ Eternalism m)) ↔
      ∀ t x, (∃ v, e v x) → (e t x ∨ ∃ u, r u t ∧ e u x) := by
  constructor
  · intro agree t x hx
    exact (agree (accumulate r e) rfl).mp (fun _ _ => Iff.rfl) t x hx
  · rintro appeared m rfl
    constructor
    · exact fun g t x hx => (g t x).mpr (appeared t x hx)
    · intro eternal t x
      exact ⟨fun h => appeared t x (m.supported _ _ h),
        fun h => eternal t x (h.elim (fun a => ⟨t, a⟩) (fun ⟨u, _, a⟩ => ⟨u, a⟩))⟩

end Lifetimes

namespace Parts

-- The two original occupants each last just one date, so neither can be the persistent whole.
-- extension: temporal-turnover
example (m : Model Bool Bool) (h : Turnover m) :
    ¬ ∃ p : Persistence.Model Bool Bool, Persistence.Background p ∧ p.present = m.occurs := by
  rintro ⟨p, bg, link⟩
  obtain ⟨t, u, ne, a, b⟩ := bg.persists
  change m.occurs = Eq at h
  rw [link, h] at a b
  exact ne (a.trans b.symm)

-- Retain both original labels and add a common individual present and counted at both dates.
def adjoin (p : Bool → Prop) : Option Bool → Prop
  | none => True
  | some b => p b

def extend (m : Model Bool Bool) : Model Bool (Option Bool) where
  occurs t := adjoin (m.occurs t)
  counts t := adjoin (m.counts t)
  includes t x := by
    cases x with
    | none => exact id
    | some b => exact m.includes t b
  supported t x h := by
    cases x with
    | none => exact ⟨t, trivial⟩
    | some b => exact m.supported t b h

-- Adjoining the subject preserves and reflects all three tests for any original inventory.
-- extension: temporal-turnover
example (m : Model Bool Bool) (r : Relation Bool) :
    (Presentism (extend m) ↔ Presentism m) ∧
    (Growing r (extend m) ↔ Growing r m) ∧
    (Eternalism (extend m) ↔ Eternalism m) := by
  refine ⟨⟨fun h t x => h t (some x), ?_⟩,
    ⟨fun h t x => h t (some x), ?_⟩, ⟨fun h t x => h t (some x), ?_⟩⟩
  · rintro h t (_ | b)
    · exact id
    · exact h t b
  · rintro h t (_ | b)
    · exact ⟨fun _ => .inl trivial, fun _ => trivial⟩
    · exact h t b
  · rintro h t (_ | b)
    · exact fun _ => trivial
    · exact h t b

theorem location (m : Model Bool Bool) (h : Turnover m) (attach : Bool → Prop) :
    (Persistence.history attach).present = (extend m).occurs := by
  change m.occurs = Eq at h
  funext t x
  cases x <;> simp [Persistence.history, extend, adjoin, h, eq_comm]

-- Changing attachment alone realizes any desired set of slice dates in the fixed inventory.
-- extension: temporal-turnover
example (m : Model Bool Bool) (h : Turnover m) (attach : Bool → Prop) :
    let p := Persistence.history attach
    Persistence.Background p ∧ p.present = (extend m).occurs ∧ p.subject = none ∧
    ∀ t, (∃ x, Persistence.Slice p t x) ↔ attach t :=
  ⟨Persistence.history_background _, location m h _, rfl,
    fun t => ⟨fun ⟨x, hx⟩ => ((Persistence.history_slice _ t x).mp hx).2,
      fun a => ⟨some t, (Persistence.history_slice _ _ _).mpr ⟨rfl, a⟩⟩⟩⟩

-- One subject can be fully sliced or have all parts always present and no slice at all.
-- extension: temporal-turnover
example (m : Model Bool Bool) (h : Turnover m) :
    ∃ p q : Persistence.Model Bool (Option Bool),
      Persistence.Background p ∧ Persistence.Background q ∧ p.subject = q.subject ∧
      p.present = (extend m).occurs ∧ q.present = (extend m).occurs ∧ p.part ≠ q.part ∧
      Persistence.Sliced p ∧ Persistence.AllPartsPresent q ∧ Persistence.Unsliced q := by
  let p := Persistence.history (fun _ => True)
  let q := Persistence.history (fun _ => False)
  have whole : Persistence.AllPartsPresent q := by
    rintro t _ x hp
    rcases hp with e | ⟨_, _, _, bad⟩
    · exact .inl e
    · exact bad.elim
  refine ⟨p, q, Persistence.history_background _, Persistence.history_background _, rfl,
    location m h _, location m h _, ?_, ?_, whole,
    Persistence.all_parts_unsliced ⟨q, Persistence.history_background _⟩ whole⟩
  · intro eq
    have attached : p.part (some true) none := .inr ⟨rfl, true, rfl, trivial⟩
    rw [eq] at attached
    simp [q, Persistence.history] at attached
  · exact fun t _ => ⟨some t, (Persistence.history_slice _ _ _).mpr ⟨rfl, trivial⟩⟩

end Parts

end PhilLibTest.ExtensionsTemporal
