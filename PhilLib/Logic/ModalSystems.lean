import PhilLib.Logic.ProofSystem
import PhilLib.Epistemology.KnowledgeBelief

/-!
# Hilbert extensions of K

All axiom instances are available at every step. Frame validity quantifies
over every valuation. Soundness refutes proposed derivations on a single
counterframe. No converse to soundness is used.
-/

namespace PhilLib.Modal

open Comparison Epistemology

variable {A W : Type}

/-- The diamond abbreviation in the existing modal language. -/
def possible (p : Formula A) : Formula A := .imp (.box (.imp p .bot)) .bot

/-- Read the abbreviation by existential accessibility. -/
theorem possible_iff (R : Relation W) (v : A → Intension W) (p : Formula A) (w : W) :
    eval R v (possible p) w ↔ Diamond R (eval R v p) w :=
  (diamond_dual R _ w).symm

/-- Five schemata for extending the normal Hilbert calculus. -/
inductive Schema where
  | d | t | b | four | five

/-- Substitute an arbitrary modal formula in one schema. -/
def instanceOf (p : Formula A) : Schema → Formula A
  | .d => .imp (.box p) (possible p)
  | .t => .imp (.box p) p
  | .b => .imp p (.box (possible p))
  | .four => .imp (.box p) (.box (.box p))
  | .five => .imp (possible p) (.box (possible p))

/-- The matching structural conditions on accessibility. -/
def condition (R : Relation W) : Schema → Prop
  | .d => Frame.Serial R
  | .t => Frame.Reflexive R
  | .b => Frame.Symmetric R
  | .four => Frame.Transitive R
  | .five => Frame.Euclidean R

/-- A structural condition validates every substitution instance. -/
theorem instance_sound (R : Relation W) (v : A → Intension W) (p : Formula A) (s : Schema) :
    condition R s → Valid (eval R v (instanceOf p s)) := by
  cases s with
  | d => exact fun h w hp => (possible_iff _ _ _ _).mpr ((Frame.d_iff R).mpr h _ w hp)
  | t => exact fun h => (Frame.t_iff R).mpr h (eval R v p)
  | b => exact fun h w hp u e =>
      (possible_iff _ _ _ u).mpr ((Frame.b_iff R).mpr h (eval R v p) w hp u e)
  | four => exact fun h => (Frame.four_iff R).mpr h (eval R v p)
  | five =>
    exact fun h w hp u e => (possible_iff R v p u).mpr
      ((Frame.five_iff R).mpr h (eval R v p) w ((possible_iff R v p w).mp hp) u e)

/-- Varying just one letter recovers each of the five frame conditions. -/
theorem atom_correspondence (a : A) (s : Schema) :
    Equivalent (fun R : Relation W => ∀ v, Valid (eval R v (instanceOf (.atom a) s)))
      (fun R => condition R s) := by
  intro R
  refine ⟨fun h => ?_, fun e v => instance_sound R v _ s e⟩
  cases s with
  | d => exact (Frame.d_iff R).mp fun p w hp =>
      (possible_iff R (fun _ => p) (.atom a) w).mp (h _ w hp)
  | t => exact (Frame.t_iff R).mp fun p => h (fun _ => p)
  | b => exact (Frame.b_iff R).mp fun p w hp u e =>
      (possible_iff R (fun _ => p) (.atom a) u).mp (h (fun _ => p) w hp u e)
  | four => exact (Frame.four_iff R).mp fun p => h (fun _ => p)
  | five =>
    exact (Frame.five_iff R).mp fun p w hp u e =>
      (possible_iff R (fun _ => p) (.atom a) u).mp
        (h (fun _ => p) w ((possible_iff R (fun _ => p) (.atom a) w).mpr hp) u e)

/-- The additional schemes for six normal systems. -/
inductive System where
  | k | kd | kt | s4 | kd45 | s5

/-- S5 is presented by T, 4 and 5. -/
def includes : System → Schema → Prop
  | .k => fun _ => False
  | .kd => fun s => s = .d
  | .kt => fun s => s = .t
  | .s4 => fun s => s = .t ∨ s = .four
  | .kd45 => fun s => s = .d ∨ s = .four ∨ s = .five
  | .s5 => fun s => s = .t ∨ s = .four ∨ s = .five

/-- Close a collection of schemata under all formula instances. -/
def axioms (S : System) (p : Formula A) := ∃ s, includes S s ∧ ∃ q, p = instanceOf q s

/-- A theorem of the indicated normal system. -/
def derives (S : System) : Formula A → Prop := Provable (axioms S)

/-- All theorems hold globally under every valuation on the frame. -/
def Validates (A : Type) (S : System) (R : Relation W) :=
  ∀ p : Formula A, derives S p → ∀ v, Valid (eval R v p)

/-- A frame validates an extension exactly when it satisfies its listed conditions. -/
theorem validates_iff (a : A) (S : System) :
    Equivalent (Validates (W := W) A S) (fun R => ∀ s, includes S s → condition R s) := by
  intro R
  constructor
  · exact fun h s e => (atom_correspondence a s R).mp
      (h _ (.ax ⟨s, e, .atom a, rfl⟩))
  · intro h p hp v
    apply sound hp R v
    rintro _ ⟨s, e, q, rfl⟩
    exact instance_sound R v q s (h s e)

/-- A syntactic S4 theorem is always sound on preorders, and validity of
all theorems on a frame forces it to be a preorder. -/
theorem s4_frames (a : A) : Equivalent (Validates (W := W) A .s4) Frame.S4 := by
  apply (validates_iff a _).trans
  intro R
  refine ⟨fun h => ⟨h .t (.inl rfl), h .four (.inr rfl)⟩, ?_⟩
  rintro h s (rfl | rfl)
  · exact h.refl
  · exact h.trans

/-- The theorem set of KD45 fits exactly the library's belief frames. -/
theorem kd45_frames (a : A) : Equivalent (Validates (W := W) A .kd45) KD45 := by
  apply (validates_iff a _).trans
  intro R
  refine ⟨fun h => ⟨h .d (.inl rfl), h .four (.inr (.inl rfl)), h .five (.inr (.inr rfl))⟩, ?_⟩
  rintro h s (rfl | rfl | rfl)
  · exact h.serial
  · exact h.trans
  · exact h.euclidean

/-- T and 5 already recover the equivalence frame, including transitivity. -/
theorem s5_frames (a : A) : Equivalent (Validates (W := W) A .s5) Frame.S5 := by
  apply (validates_iff a _).trans
  intro R
  refine ⟨fun h => (Frame.s5_iff R).mpr ⟨(Frame.t_iff R).mpr (h .t (.inl rfl)),
    (Frame.five_iff R).mpr (h .five (.inr (.inr rfl)))⟩, ?_⟩
  rintro h s (rfl | rfl | rfl)
  · exact h.refl
  · exact h.trans
  · exact (Frame.five_iff R).mp ((Frame.s5_iff R).mp h).2

/-- A derivation can be replayed if each additional axiom has a target derivation. -/
theorem replay {Γ Δ : Formula A → Prop} (h : Implies Γ (Provable Δ)) :
    Implies (Provable Γ) (Provable Δ) := by
  intro p hp
  induction hp with
  | taut a => exact .taut a
  | ax a => exact h _ a
  | k p q => exact .k p q
  | mp _ _ ih ik => exact .mp ih ik
  | nec _ ih => exact .nec ih

/-- Applying T to a formula and its negation yields D inside the calculus. -/
theorem d_of_t {S : System} (h : includes S .t) (p : Formula A) :
    derives S (instanceOf p .d) := by
  have t (q : Formula A) : derives S (instanceOf q .t) := .ax ⟨_, h, q, rfl⟩
  have law : Tautology (.imp (instanceOf p .t)
      (.imp (instanceOf (.imp p .bot) .t) (instanceOf p .d))) :=
    fun _ a b c d => b d (a c)
  exact .mp (.mp (.taut law) (t p)) (t _)

/-- Separation of frame classes refutes inclusion of theorem sets in the reverse direction. -/
theorem separate {S T : System} {R : Relation W}
    (h : Validates A T R) (n : ¬ Validates A S R) :
    Separates (derives (A := A) S) (derives T) :=
  not_implies_iff.mp fun i => n fun p hp => h p (i p hp)

/-- Every system has a common theorem. -/
theorem reflexive_imp (S : System) (p : Formula A) : derives S (.imp p p) :=
  .taut fun _ h => h

/-- A dead end refutes D in K. -/
theorem k_kd (a : A) : Strict (derives (A := A) .k) (derives .kd) := by
  let R : Relation Unit := fun _ _ => False
  refine ⟨replay ?_, separate ((validates_iff a .k R).mpr fun _ h => h.elim) ?_,
    _, reflexive_imp _ (.atom a)⟩
  · rintro _ ⟨_, h, _⟩
    exact False.elim h
  · intro h
    obtain ⟨_, e⟩ := (validates_iff a .kd R).mp h .d rfl ()
    exact e

/-- The biased serial frame refutes T in KD. -/
theorem kd_kt (a : A) : Strict (derives (A := A) .kd) (derives .kt) := by
  refine ⟨replay ?_, separate (R := biased) ((validates_iff a .kd _).mpr ?_) ?_,
    _, reflexive_imp _ (.atom a)⟩
  · rintro _ ⟨_, rfl, q, rfl⟩
    exact d_of_t (S := .kt) rfl q
  · rintro s rfl
    exact biased_kd45.1.serial
  · exact fun h => biased_kd45.2 ((Frame.t_iff _).mpr ((validates_iff a .kt _).mp h .t rfl))

/-- Reflexivity permits a two-step path without the shortcut required by 4. -/
theorem kt_s4 (a : A) : Strict (derives (A := A) .kt) (derives .s4) := by
  let R : Relation (Fin 3) := fun x y => x = y ∨ x.val + 1 = y.val
  refine ⟨replay ?_, separate ((validates_iff a .kt R).mpr ?_) ?_,
    _, reflexive_imp _ (.atom a)⟩
  · rintro _ ⟨_, rfl, q, rfl⟩
    exact .ax ⟨.t, .inl rfl, q, rfl⟩
  · rintro s rfl
    exact fun _ => .inl rfl
  · exact fun h => absurd (((s4_frames a R).mp h).trans 0 1 2 (.inr rfl) (.inr rfl))
      (by unfold R; decide)

/-- S4 and KD45 each prove a formula missing from the other, share a theorem
and both fail to prove falsity. -/
theorem systems_independent (a : A) :
    Independent (derives (A := A) .s4) (derives .kd45) := by
  obtain ⟨⟨⟨R, hr, nr⟩, ⟨Q, hq, nq⟩⟩, ⟨U, u, v⟩, _⟩ := s4_kd45_independent
  have x := (s4_frames a U).mpr u
  have y := (kd45_frames a U).mpr v
  exact ⟨⟨separate ((kd45_frames a Q).mpr hq) (fun h => nq ((s4_frames a Q).mp h)),
    separate ((s4_frames a R).mpr hr) (fun h => nr ((kd45_frames a R).mp h))⟩,
    ⟨_, reflexive_imp _ (.atom a), reflexive_imp _ _⟩,
    ⟨.bot, fun h => x _ h (fun _ _ => False) false, fun h => y _ h (fun _ _ => False) false⟩⟩

/-- S5 strictly extends S4 at the level of derivable formulas. -/
theorem s4_s5 (a : A) : Strict (derives (A := A) .s4) (derives .s5) := by
  obtain ⟨R, h, n⟩ := Frame.s4_not_s5
  refine ⟨replay ?_, separate ((s4_frames a R).mpr h) (fun e => n ((s5_frames a R).mp e)),
    _, reflexive_imp _ (.atom a)⟩
  rintro _ ⟨s, hs, q, rfl⟩
  exact .ax ⟨s, hs.imp_right Or.inl, q, rfl⟩

/-- S5 also strictly extends KD45, using the derivation of D from T. -/
theorem kd45_s5 (a : A) : Strict (derives (A := A) .kd45) (derives .s5) := by
  refine ⟨replay ?_, separate ((kd45_frames a biased).mpr biased_kd45.1) ?_,
    _, reflexive_imp _ (.atom a)⟩
  · rintro _ ⟨s, h | h, q, rfl⟩
    · subst s
      exact d_of_t (S := .s5) (.inl rfl) q
    · exact .ax ⟨s, .inr h, q, rfl⟩
  · exact fun h => biased_kd45.2 ((Frame.s5_iff _).mp ((s5_frames a _).mp h)).1

end PhilLib.Modal
