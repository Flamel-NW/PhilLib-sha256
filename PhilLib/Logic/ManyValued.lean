import PhilLib.Logic.Comparison

/-!
# Classical, K3, LP, and FDE consequence

All four semantics interpret the same formulas of negation, conjunction, and
disjunction. Each value records support for truth and falsity independently.
Consequence preserves truth support from all premises to a single conclusion.
-/

namespace PhilLib.ManyValued

open Comparison

/-- Independent positive and negative support conditions. -/
structure Value where
  pos : Prop
  neg : Prop

/-- Negation exchanges the two support conditions. -/
def Value.negate (v : Value) : Value := ⟨v.neg, v.pos⟩

/-- Positive and negative support cannot both be present. -/
def NoGlut (v : Value) := ¬ (v.pos ∧ v.neg)
/-- Positive or negative support is present. -/
def NoGap (v : Value) := v.pos ∨ v.neg

/-- The four regimes for admitting pairs of truth and falsity support. -/
inductive Logic where
  | classical | k3 | lp | fde

open Logic

/-- The logics differ only in the support pairs they allow at atoms. -/
def Allows : Logic → Value → Prop
  | .classical => fun v => NoGlut v ∧ NoGap v
  | .k3 => NoGlut
  | .lp => NoGap
  | .fde => fun _ => True

/-- Expressions built from atoms, negation, conjunction and disjunction. -/
inductive Formula (A : Type) where
  | atom (a : A)
  | neg (p : Formula A)
  | conj (p q : Formula A)
  | disj (p q : Formula A)

variable {A : Type}

/-- Negation interchanges support. Conjunction meets positive information and
joins negative information. Disjunction does the dual operation. -/
def eval (v : A → Value) : Formula A → Value
  | .atom a => v a
  | .neg p => (eval v p).negate
  | .conj p q => ⟨(eval v p).pos ∧ (eval v q).pos, (eval v p).neg ∨ (eval v q).neg⟩
  | .disj p q => ⟨(eval v p).pos ∨ (eval v q).pos, (eval v p).neg ∧ (eval v q).neg⟩

/-- A valuation free of atomic gluts has no gluts even in compound formulas. -/
theorem noGlut_eval {v : A → Value} (hv : ∀ a, NoGlut (v a)) (p : Formula A) :
    NoGlut (eval v p) := by
  induction p with
  | atom a => exact hv a
  | neg p ih => exact fun h => ih ⟨h.2, h.1⟩
  | conj p q hp hq =>
    rintro ⟨⟨a,b⟩, c | d⟩
    · exact hp ⟨a,c⟩
    · exact hq ⟨b,d⟩
  | disj p q hp hq =>
    rintro ⟨a | b, c, d⟩
    · exact hp ⟨a,c⟩
    · exact hq ⟨b,d⟩

/-- The absence of atomic gaps likewise propagates to all formulas. -/
theorem noGap_eval {v : A → Value} (hv : ∀ a, NoGap (v a)) (p : Formula A) :
    NoGap (eval v p) := by
  induction p with
  | atom a => exact hv a
  | neg p ih => exact ih.symm
  | conj p q hp hq =>
    rcases hp with a | a
    · rcases hq with b | b
      · exact .inl ⟨a,b⟩
      · exact .inr (.inr b)
    · exact .inr (.inl a)
  | disj p q hp hq =>
    rcases hp with a | a
    · exact .inl (.inl a)
    · rcases hq with b | b
      · exact .inl (.inr b)
      · exact .inr ⟨a,b⟩

/-- A finite list of premises with a single conclusion. -/
structure Sequent (A : Type) where
  premises : List (Formula A)
  conclusion : Formula A

/-- Every admissible valuation supporting all premises also supports the conclusion. -/
def Consequence (L : Logic) (s : Sequent A) :=
  ∀ v : A → Value, (∀ a, Allows L (v a)) →
    (∀ p, p ∈ s.premises → (eval v p).pos) → (eval v s.conclusion).pos

/-- Restricting admissible valuations preserves every valid sequent. -/
theorem restrict_values {L M : Logic} (h : Implies (Allows M) (Allows L)) :
    Implies (Consequence (A := A) L) (Consequence M) :=
  fun _ hs v hv => hs v (fun a => h _ (hv a))

/-- The sequent with a contradiction as premise and an arbitrary conclusion. -/
def explosion (p q : Formula A) : Sequent A := ⟨[.conj p (.neg p)], q⟩
/-- The premise-free sequent concluding a formula or its negation. -/
def excludedMiddle (p : Formula A) : Sequent A := ⟨[], .disj p (.neg p)⟩

/-- Atomic consistency suffices for explosion at every formula. -/
theorem explosion_of_noGlut {L : Logic} (h : Implies (Allows L) NoGlut)
    (p q : Formula A) : Consequence L (explosion p q) := by
  intro v hv hp
  exact False.elim (noGlut_eval (fun a => h _ (hv a)) p (hp _ (.head _)))

/-- Atomic exhaustiveness suffices for excluded middle at every formula. -/
theorem excludedMiddle_of_noGap {L : Logic} (h : Implies (Allows L) NoGap)
    (p : Formula A) : Consequence L (excludedMiddle p) :=
  fun _ hv _ => noGap_eval (fun a => h _ (hv a)) p

/- Two distinct atoms suffice for both separating examples. -/
/-- The first atom used in separating valuations. -/
def p : Formula Bool := .atom true
/-- The second atom used in separating valuations. -/
def q : Formula Bool := .atom false

/-- A permitted glut on p and a false-only value on q refute explosion. -/
theorem glut_refutes_explosion {L : Logic} (glut : Allows L ⟨True, True⟩)
    (f : Allows L ⟨False, True⟩) : ¬ Consequence L (explosion p q) := by
  let v : Bool → Value := fun b => if b then ⟨True, True⟩ else ⟨False, True⟩
  intro h
  apply h v (by intro a; cases a; exact f; exact glut)
  intro a ha
  have e : a = .conj p (.neg p) := List.mem_singleton.mp ha
  subst a
  exact ⟨trivial, trivial⟩

/-- A permitted gap on p refutes excluded middle. -/
theorem gap_refutes_excludedMiddle {L : Logic} (gap : Allows L ⟨False, False⟩) :
    ¬ Consequence L (excludedMiddle p) := by
  intro h
  have bad : False ∨ False :=
    h (fun _ => ⟨False, False⟩) (fun _ => gap) (fun _ he => nomatch he)
  exact bad.elim id id

/-- Every contradiction over the two-atom vocabulary entails every conclusion. -/
def Explosive (L : Logic) := ∀ a b : Formula Bool, Consequence L (explosion a b)
/-- Every instance of excluded middle over the two-atom vocabulary is valid. -/
def ExcludedMiddle (L : Logic) := ∀ a : Formula Bool, Consequence L (excludedMiddle a)

/-- Over these four logics explosion is equivalent to excluding gluts. -/
theorem explosion_iff :
    Equivalent Explosive (fun L => Implies (Allows L) NoGlut) := by
  intro L
  refine ⟨?_, fun h => explosion_of_noGlut h⟩
  intro h
  cases L with
  | classical => exact fun _ hv => hv.1
  | k3 => exact fun _ hv => hv
  | lp => exact False.elim (glut_refutes_explosion (L := lp) (.inl trivial)
      (.inr trivial) (h p q))
  | fde => exact False.elim (glut_refutes_explosion (L := fde) trivial trivial (h p q))

/-- Over these four logics excluded middle is equivalent to excluding gaps. -/
theorem excludedMiddle_iff :
    Equivalent ExcludedMiddle (fun L => Implies (Allows L) NoGap) := by
  intro L
  refine ⟨?_, fun h => excludedMiddle_of_noGap h⟩
  intro h
  cases L with
  | classical => exact fun _ hv => hv.2
  | lp => exact fun _ hv => hv
  | k3 => exact False.elim (gap_refutes_excludedMiddle (L := k3) (fun e => e.1) (h p))
  | fde => exact False.elim (gap_refutes_excludedMiddle (L := fde) trivial (h p))

/-- K3, LP, classical logic, and FDE respectively witness explosion alone,
excluded middle alone, both principles, and neither. -/
theorem principles_independent : Independent Explosive ExcludedMiddle := by
  refine ⟨⟨⟨k3, (explosion_iff k3).mpr (fun _ h => h), ?_⟩,
    ⟨lp, (excludedMiddle_iff lp).mpr (fun _ h => h), ?_⟩⟩,
    ⟨classical, (explosion_iff classical).mpr (fun _ h => h.1),
      (excludedMiddle_iff classical).mpr (fun _ h => h.2)⟩, ⟨fde, ?_, ?_⟩⟩
  · exact fun h => gap_refutes_excludedMiddle (L := k3) (fun e => e.1) (h p)
  · exact fun h => glut_refutes_explosion (L := lp) (.inl trivial) (.inr trivial) (h p q)
  · exact fun h => glut_refutes_explosion (L := fde) trivial trivial (h p q)
  · exact fun h => gap_refutes_excludedMiddle (L := fde) trivial (h p)

/-- Identity yields a nonempty positive witness for every logic. -/
theorem identity (L : Logic) (a : Formula A) : Consequence L ⟨[a], a⟩ :=
  fun _ _ h => h a (.head _)

/-- Neither K3 nor LP includes the other's consequence relation. Identity and an
unsupported atom additionally witness the two agreement cases. -/
theorem k3_lp_independent :
    Independent (Consequence (A := Bool) k3) (Consequence lp) := by
  have bad : ¬ Consequence classical (⟨[], q⟩ : Sequent Bool) := by
    intro h
    exact h (fun _ => ⟨False, True⟩) (fun _ => ⟨fun e => e.1, .inr trivial⟩)
      (fun _ he => nomatch he)
  refine ⟨⟨⟨explosion p q, explosion_of_noGlut (L := k3) (fun _ h => h) p q,
      glut_refutes_explosion (.inl trivial) (.inr trivial)⟩,
    ⟨excludedMiddle p, excludedMiddle_of_noGap (L := lp) (fun _ h => h) p,
      gap_refutes_excludedMiddle (fun e => e.1)⟩⟩,
    ⟨⟨[p], p⟩, identity k3 p, identity lp p⟩, ⟨⟨[],q⟩, ?_, ?_⟩⟩
  · exact fun h => bad (restrict_values (L := k3) (M := classical) (fun _ e => e.1) _ h)
  · exact fun h => bad (restrict_values (L := lp) (M := classical) (fun _ e => e.2) _ h)

/-- Every FDE inference survives in K3, which additionally validates explosion. -/
theorem fde_strict_k3 : Strict (Consequence (A := Bool) fde) (Consequence k3) :=
  ⟨restrict_values (fun _ _ => trivial),
    ⟨explosion p q, explosion_of_noGlut (L := k3) (fun _ h => h) p q,
      glut_refutes_explosion trivial trivial⟩, ⟨_, identity fde p⟩⟩

/-- Every FDE inference survives in LP, which additionally validates excluded middle. -/
theorem fde_strict_lp : Strict (Consequence (A := Bool) fde) (Consequence lp) :=
  ⟨restrict_values (fun _ _ => trivial),
    ⟨excludedMiddle p, excludedMiddle_of_noGap (L := lp) (fun _ h => h) p,
      gap_refutes_excludedMiddle trivial⟩, ⟨_, identity fde p⟩⟩

/-- Classical consequence extends K3 strictly by validating excluded middle. -/
theorem k3_strict_classical : Strict (Consequence (A := Bool) k3) (Consequence classical) :=
  ⟨restrict_values (fun _ h => h.1),
    ⟨excludedMiddle p, excludedMiddle_of_noGap (L := classical) (fun _ h => h.2) p,
      gap_refutes_excludedMiddle (fun e => e.1)⟩, ⟨_, identity k3 p⟩⟩

/-- Classical consequence extends LP strictly by validating explosion. -/
theorem lp_strict_classical : Strict (Consequence (A := Bool) lp) (Consequence classical) :=
  ⟨restrict_values (fun _ h => h.2),
    ⟨explosion p q, explosion_of_noGlut (L := classical) (fun _ h => h.1) p q,
      glut_refutes_explosion (.inl trivial) (.inr trivial)⟩, ⟨_, identity lp p⟩⟩

/-- The intersection of K3 and LP consequence strictly contains FDE.
Only FDE admits a glut at one atom and a gap at another in a single valuation. -/
theorem fde_strict_intersection :
    Strict (Consequence (A := Bool) fde)
      (fun s => Consequence k3 s ∧ Consequence lp s) := by
  let r := Formula.disj q (.neg q)
  refine ⟨fun s h => ⟨fde_strict_k3.forward s h, fde_strict_lp.forward s h⟩,
    ⟨explosion p r, ⟨explosion_of_noGlut (L := k3) (fun _ h => h) p r, ?_⟩, ?_⟩, ⟨_, identity fde p⟩⟩
  · exact fun _ hv _ => noGap_eval hv q
  · let v : Bool → Value := fun b => ⟨b = true, b = true⟩
    intro h
    have bad : false = true ∨ false = true := h v (fun _ => trivial) (by
      intro a ha
      have e : a = .conj p (.neg p) := List.mem_singleton.mp ha
      subst a
      exact ⟨rfl, rfl⟩)
    exact bad.elim Bool.false_ne_true Bool.false_ne_true

/-- The union of K3 and LP consequence falls strictly below classical consequence.
Classically, disjoining a contradiction and conjoining a tautology both leave q
unchanged. A gap destroys the tautology, while a glut activates the contradiction. -/
theorem union_strict_classical :
    Strict (fun s : Sequent Bool => Consequence k3 s ∨ Consequence lp s)
      (Consequence classical) := by
  let premise := Formula.disj (.conj p (.neg p)) q
  let goal := Formula.conj (.disj p (.neg p)) q
  let s : Sequent Bool := ⟨[premise], goal⟩
  refine ⟨fun t h => h.elim (k3_strict_classical.forward t) (lp_strict_classical.forward t),
    ⟨s, ?_, ?_⟩, ⟨_, .inl (identity k3 p)⟩⟩
  · intro v hv h
    have hp : ((v true).pos ∧ (v true).neg) ∨ (v false).pos := h premise (.head _)
    exact ⟨(hv true).2, hp.resolve_left (hv true).1⟩
  · rintro (hk | hl)
    · let v : Bool → Value := fun b => ⟨b = false, False⟩
      have bad := hk v (fun _ e => e.2) (by
        intro a ha
        have e : a = premise := List.mem_singleton.mp ha
        subst a
        exact .inr rfl)
      exact bad.1.elim (fun e => Bool.false_ne_true e.symm) id
    · let v : Bool → Value := fun b => ⟨b = true, True⟩
      have bad := hl v (fun _ => .inr trivial) (by
        intro a ha
        have e : a = premise := List.mem_singleton.mp ha
        subst a
        exact .inl ⟨rfl, trivial⟩)
      exact Bool.false_ne_true bad.2

end PhilLib.ManyValued
