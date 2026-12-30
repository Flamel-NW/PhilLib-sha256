import PhilLib.Ethics.SocialChoice
import PhilLib.Logic.Comparison

/-!
# Arrow's theorem on the unrestricted strict domain

Individual orders are strict and total. Social strict comparisons may leave
ties. We use transitivity and negative transitivity of the strict part.
A ballot can promote any set of candidates while preserving both internal
orders. This construction also supports the reduction from strategic choice.
-/

namespace PhilLib.SocialChoice

open Comparison

variable {A V : Type}

/-- A ballot ranks all distinct alternatives, with no individual ties. -/
structure Ballot (A : Type) where
  above : Preference A
  law : StrictRanking above

/-- Voters may independently submit any strict order. -/
abbrev Profile (V A : Type) := V → Ballot A

/-- An aggregation rule reports the strict part of a social order. -/
abbrev Welfare (V A : Type) := Profile V A → Preference A

/-- A background order for filling out ballots and three distinct alternatives. -/
structure Agenda (A : Type) where
  base : Ballot A
  a : A
  b : A
  c : A
  ab : a ≠ b
  bc : b ≠ c
  ac : a ≠ c

/-- Every pair leaves an alternative outside it. -/
theorem Agenda.spare (d : Agenda A) (x y : A) : ∃ z, z ≠ x ∧ z ≠ y := by
  have := d.ab
  have := d.bc
  have := d.ac
  by_cases a : d.a ≠ x ∧ d.a ≠ y
  · exact ⟨_, a⟩
  by_cases b : d.b ≠ x ∧ d.b ≠ y
  · exact ⟨_, b⟩
  exact ⟨d.c, by grind⟩

/-- The voters occur on a finite roll. Repeated names do not confer extra votes. -/
structure Roll (V : Type) where
  voters : List V
  covers : ∀ i, i ∈ voters

/-- Put a set first, preserving the old order within each of the two blocks. -/
def Ballot.raise (p : Ballot A) (s : A → Prop) : Ballot A where
  above x y := (s x ∧ ¬ s y) ∨ ((s x ↔ s y) ∧ p.above x y)
  law := by
    constructor
    · intro x
      exact fun h => h.elim (fun a => a.2 a.1) (fun a => p.law.irrefl x a.2)
    · intro x y z a b
      have c : p.above x y → p.above y z → p.above x z := p.law.trans
      grind
    · intro x y ne
      have := p.law.total ne
      grind

/-- A ballot with x first, y second and z third for distinct names. -/
def Ballot.firstThree (p : Ballot A) (x y z : A) : Ballot A :=
  ((p.raise (· = z)).raise (· = y)).raise (· = x)

/-- Three named alternatives can realize any prescribed permutation. -/
theorem Ballot.triple (p : Ballot A) {x y z : A} (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z) :
    let r := p.firstThree x y z
    r.above x y ∧ r.above y z ∧ r.above x z :=
  ⟨.inl ⟨rfl, Ne.symm xy⟩, .inr ⟨iff_of_false (Ne.symm xy) (Ne.symm xz),
    .inl ⟨rfl, Ne.symm yz⟩⟩, .inl ⟨rfl, Ne.symm xz⟩⟩

/-- Strict part of a complete transitive social ordering, permitting ties. -/
structure Ordered (F : Welfare V A) : Prop where
  irrefl : ∀ p x, ¬ F p x x
  trans : ∀ p x y z, F p x y → F p y z → F p x z
  split : ∀ p x y z, F p x z → F p x y ∨ F p y z

/-- Unanimous strict preference binds society. -/
def Pareto (F : Welfare V A) :=
  ∀ p x y, x ≠ y → (∀ i, (p i).above x y) → F p x y

/-- Only the voters' comparisons on the given pair can affect its social comparison. -/
def IIA (F : Welfare V A) :=
  ∀ p q x y, (∀ i, (p i).above x y ↔ (q i).above x y) → (F p x y ↔ F q x y)

/-- One voter decides every strict comparison on every profile. -/
def Dictatorial (F : Welfare V A) :=
  ∃ i, ∀ p x y, (p i).above x y → F p x y

/-- The social order copies one fixed voter's entire ranking. -/
def Projection (F : Welfare V A) := ∃ i, ∀ p x y, F p x y ↔ (p i).above x y

/-- Decisiveness with all outsiders opposed on this particular pair. -/
def Wins (F : Welfare V A) (s : V → Prop) (x y : A) :=
  ∀ p, (∀ i, (p i).above x y ↔ s i) → F p x y

/-- A coalition wins every distinct pair against unanimous opposition. -/
def Decisive (F : Welfare V A) (s : V → Prop) := ∀ x y, x ≠ y → Wins F s x y

/-- Arrow's positive requirements on a rule. -/
structure ArrowRule (F : Welfare V A) : Prop where
  order : Ordered F
  unanimity : Pareto F
  independent : IIA F

namespace ArrowRule

variable {F : Welfare V A} (h : ArrowRule F) {s t : V → Prop} {x y z : A}

include h

/-- Transfer a win to a new opponent and optionally enlarge the supporting coalition. -/
theorem right (base : Ballot A) (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z)
    (win : Wins F s x y) (sub : ∀ i, s i → t i) : Wins F t x z := by
  classical
  let p : Profile V A := fun i => if s i then base.firstThree x y z
    else if t i then base.firstThree y x z else base.firstThree y z x
  have shape (i : V) : ((p i).above x y ↔ s i) ∧ (p i).above y z ∧ ((p i).above x z ↔ t i) := by
    by_cases a : s i
    · have b := base.triple xy yz xz
      simp only [p, ite_eq_left a]
      exact ⟨iff_of_true b.1 a, b.2.1, iff_of_true b.2.2 (sub i a)⟩
    by_cases b : t i
    · have c := base.triple xy.symm xz yz
      simp only [p, ite_eq_right a, ite_eq_left b]
      exact ⟨iff_of_false ((base.firstThree y x z).law.asym c.1) a, c.2.2, iff_of_true c.2.1 b⟩
    · have c := base.triple yz xz.symm xy.symm
      simp only [p, ite_eq_right a, ite_eq_right b]
      have u := (base.firstThree y z x).law
      exact ⟨iff_of_false (u.asym c.2.2) a, c.1, iff_of_false (u.asym c.2.1) b⟩
  intro q same
  apply (h.independent p q x z (fun i => (shape i).2.2.trans (same i).symm)).mp
  exact h.order.trans p x y z (win p (fun i => (shape i).1))
    (h.unanimity p y z yz (fun i => (shape i).2.1))

/-- Transfer a win to a new preferred alternative using an adjacent unanimous comparison. -/
theorem left (base : Ballot A) (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z)
    (win : Wins F s x y) : Wins F s z y := by
  classical
  let p : Profile V A := fun i => if s i then base.firstThree z x y else base.firstThree y z x
  have shape (i : V) : ((p i).above x y ↔ s i) ∧ (p i).above z x ∧ ((p i).above z y ↔ s i) := by
    by_cases a : s i
    · have b := base.triple xz.symm xy yz.symm
      simp only [p, ite_eq_left a]
      exact ⟨iff_of_true b.2.1 a, b.1, iff_of_true b.2.2 a⟩
    · have b := base.triple yz xz.symm xy.symm
      simp only [p, ite_eq_right a]
      have u := (base.firstThree y z x).law
      exact ⟨iff_of_false (u.asym b.2.2) a, b.2.1, iff_of_false (u.asym b.1) a⟩
  intro q same
  apply (h.independent p q z y (fun i => (shape i).2.2.trans (same i).symm)).mp
  exact h.order.trans p z x y (h.unanimity p z x xz.symm (fun i => (shape i).2.1))
    (win p (fun i => (shape i).1))

/-- A win on one ordered pair spreads to all ordered pairs. -/
theorem spread (d : Agenda A) (xy : x ≠ y) (win : Wins F s x y) : Decisive F s := by
  have row {u v : A} (uv : u ≠ v) (w : Wins F s u v) (b : A) (ub : u ≠ b) : Wins F s u b := by
    by_cases e : v = b
    · exact e ▸ w
    exact h.right d.base uv e ub w (fun _ => id)
  intro a b ab
  by_cases xa : x = a
  · subst a
    exact row xy win b ab
  obtain ⟨c, cx, ca⟩ := d.spare x a
  exact row ca.symm (h.left d.base cx.symm ca xa (row xy win c cx.symm)) b ab

/-- A decisive coalition divided into two camps has a decisive subcamp.
Outsiders rank z above y above x, so each contested pair isolates one camp. -/
theorem divide (d : Agenda A) (win : Decisive F s) (t : V → Prop) :
    Decisive F (fun i => s i ∧ t i) ∨ Decisive F (fun i => s i ∧ ¬ t i) := by
  classical
  let p : Profile V A := fun i => if s i then
    (if t i then d.base.firstThree d.a d.c d.b else d.base.firstThree d.b d.a d.c)
    else d.base.firstThree d.c d.b d.a
  have shape (i : V) : ((p i).above d.a d.c ↔ s i) ∧
      ((p i).above d.a d.b ↔ s i ∧ t i) ∧ ((p i).above d.b d.c ↔ s i ∧ ¬ t i) := by
    by_cases a : s i
    · by_cases b : t i
      · have u := d.base.triple d.ac d.bc.symm d.ab
        simp only [p, ite_eq_left a, ite_eq_left b]
        exact ⟨iff_of_true u.1 a, iff_of_true u.2.2 ⟨a,b⟩,
          iff_of_false ((d.base.firstThree d.a d.c d.b).law.asym u.2.1) (fun v => v.2 b)⟩
      · have u := d.base.triple d.ab.symm d.ac d.bc
        simp only [p, ite_eq_left a, ite_eq_right b]
        exact ⟨iff_of_true u.2.1 a,
          iff_of_false ((d.base.firstThree d.b d.a d.c).law.asym u.1) (fun v => b v.2),
          iff_of_true u.2.2 ⟨a,b⟩⟩
    · have u := d.base.triple d.bc.symm d.ab.symm d.ac.symm
      have o := (d.base.firstThree d.c d.b d.a).law
      simp only [p, ite_eq_right a]
      exact ⟨iff_of_false (o.asym u.2.2) a, iff_of_false (o.asym u.2.1) (fun v => a v.1),
        iff_of_false (o.asym u.1) (fun v => a v.1)⟩
  rcases h.order.split p d.a d.b d.c (win _ _ d.ac p (fun i => (shape i).1)) with l | r
  · exact .inl (h.spread d d.ab fun q e =>
      (h.independent p q _ _ (fun i => (shape i).2.1.trans (e i).symm)).mp l)
  · exact .inr (h.spread d d.bc fun q e =>
      (h.independent p q _ _ (fun i => (shape i).2.2.trans (e i).symm)).mp r)

/-- A decisive coalition cannot be empty, by Pareto in the opposite direction. -/
theorem inhabited (d : Agenda A) (win : Decisive F s) : ∃ i, s i := by
  apply Classical.byContradiction
  intro no
  have empty : ∀ i, ¬ s i := fun i a => no ⟨i, a⟩
  let p : Profile V A := fun _ => d.base.firstThree d.b d.a d.c
  have opp (i : V) : (p i).above d.b d.a := (d.base.triple d.ab.symm d.ac d.bc).1
  have l := win _ _ d.ab p (fun i => iff_of_false ((p i).law.asym (opp i)) (empty i))
  exact Preference.asym_of_irrefl_trans (h.order.irrefl p) (h.order.trans p)
    l (h.unanimity p _ _ d.ab.symm opp)

/-- Repeated division along the roll reaches a decisive singleton. -/
theorem singleton (d : Agenda A) (l : List V) (covers : ∀ i, s i → i ∈ l)
    (win : Decisive F s) : ∃ i, Decisive F (fun j => j = i) := by
  induction l generalizing s with
  | nil =>
    obtain ⟨i, hi⟩ := h.inhabited d win
    exact False.elim (List.not_mem_nil (covers i hi))
  | cons i l ih =>
    rcases h.divide d win (· = i) with a | b
    · obtain ⟨j, hj, rfl⟩ := h.inhabited d a
      have e : (fun k => s k ∧ k = j) = (fun k => k = j) := by
        funext k
        exact propext ⟨And.right, fun eq => ⟨eq.symm ▸ hj, eq⟩⟩
      exact ⟨j, e ▸ a⟩
    · exact ih (fun k hk => (List.mem_cons.mp (covers k hk.1)).resolve_left hk.2) b

/-- A decisive singleton prevails even when some other voters join it. -/
theorem dictator (d : Agenda A) (r : Roll V) : Dictatorial F := by
  have u : Decisive F (fun _ => True) :=
    fun x y ne p a => h.unanimity p x y ne (fun i => (a i).mpr trivial)
  obtain ⟨i, win⟩ := h.singleton d r.voters (fun i _ => r.covers i) u
  refine ⟨i, ?_⟩
  intro p x y a
  have xy : x ≠ y := by rintro rfl; exact (p i).law.irrefl x a
  obtain ⟨z, zx, zy⟩ := d.spare x y
  exact h.right (t := fun j => (p j).above x y) d.base zx.symm zy xy (win _ _ zx.symm)
    (fun j e => e.symm ▸ a) p (fun _ => Iff.rfl)

end ArrowRule

/-- On strict ballots a dictator completely determines any ordered output. -/
theorem dictator_iff {F : Welfare V A} (h : Ordered F) : Dictatorial F ↔ Projection F := by
  constructor
  · rintro ⟨i, d⟩
    refine ⟨i, fun p x y => ⟨fun a => ?_, d p x y⟩⟩
    have xy : x ≠ y := by rintro rfl; exact h.irrefl p x a
    exact ((p i).law.total xy).resolve_right
      (fun b => Preference.asym_of_irrefl_trans (h.irrefl p) (h.trans p) a (d p y x b))
  · exact fun ⟨i, d⟩ => ⟨i, fun p x y => (d p x y).mpr⟩

/-- Arrow characterization. Projection onto one voter is also sufficient. -/
theorem arrow (d : Agenda A) (r : Roll V) :
    Equivalent (ArrowRule (V := V) (A := A)) Projection := by
  intro F
  constructor
  · exact fun h => (dictator_iff h.order).mp (h.dictator d r)
  · rintro ⟨i, e⟩
    refine ⟨⟨fun p x a => (p i).law.irrefl x ((e p x x).mp a), ?_, ?_⟩,
      fun p x y _ u => (e p x y).mpr (u i),
      fun p q x y a => (e p x y).trans ((a i).trans (e q x y).symm)⟩
    · exact fun p x y z a b => (e p x z).mpr
        ((p i).law.trans ((e p x y).mp a) ((e p y z).mp b))
    · intro p x y z a
      by_cases eq : x = y
      · exact .inr (eq ▸ a)
      rcases (p i).law.total eq with b | b
      · exact .inl ((e p x y).mpr b)
      exact .inr ((e p y z).mpr ((p i).law.trans b ((e p x z).mp a)))

/-- The positive Arrow conditions conflict with non-dictatorship.
Projection and universal social indifference witness separate satisfiability. -/
theorem arrow_conflict (d : Agenda A) (r : Roll V) (v : V) :
    Conflict (ArrowRule (V := V) (A := A)) (fun F => ¬ Dictatorial F) := by
  refine ⟨⟨fun p => (p v).above, (arrow d r _).mpr ⟨v, fun _ _ _ => Iff.rfl⟩⟩,
    ⟨fun _ _ _ => False, ?_⟩, fun ⟨_, h, no⟩ => no (h.dictator d r)⟩
  rintro ⟨i, e⟩
  exact e (fun _ => d.base.firstThree d.a d.b d.c) d.a d.b (d.base.triple d.ab d.bc d.ac).1

end PhilLib.SocialChoice
