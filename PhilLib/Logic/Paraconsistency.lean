import PhilLib.Logic.Relevance

/-!
# Nonexplosive consequence and first-degree relevance

The first part compares the four support-pair semantics already in the library.
It separates closure under structural operations from local detachment for
a particular defined connective. The last part changes semantics explicitly.
-/

namespace PhilLib.ManyValued

open Comparison Logic

variable {A B : Type} {L : Logic}

/-- A failure of explosion on the common two-letter vocabulary. -/
def Paraconsistent (K : Logic) := ¬ Explosive K

/-- A disjunction of the negated antecedent and the consequent. -/
def material (a b : Formula A) : Formula A := .disj (.neg a) b

/-- Modus ponens with the material connective. -/
def Detaches (K : Logic) := ∀ a b : Formula Bool,
  Consequence K ⟨[a, material a b], b⟩

/-- The inference from a disjunction and a denial of its first disjunct. -/
def DisjunctiveSyllogism (K : Logic) := ∀ a b : Formula Bool,
  Consequence K ⟨[.disj a b, .neg a], b⟩

/-- Glut-free antecedents suffice for material detachment in a single valuation.
Other formulas may still carry both kinds of support. -/
theorem local_detach (v : A → Value) (a b : Formula A)
    (h : NoGlut (eval v a)) (ha : (eval v a).pos)
    (hab : (eval v (material a b)).pos) : (eval v b).pos :=
  hab.resolve_left (fun n => h ⟨ha, n⟩)

/-- In the four regimes, unrestricted material detachment has the same boundary as explosion. -/
theorem detaches_iff : Equivalent Detaches Explosive := by
  intro K
  constructor
  · intro h a b v hv hp
    have e : (eval v a).pos ∧ (eval v a).neg := hp _ (.head _)
    apply h a b v hv
    intro c hc
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
    rcases hc with rfl | rfl
    · exact e.1
    · exact .inl e.2
  · intro h a b v hv hp
    exact local_detach v a b (noGlut_eval (fun x => (explosion_iff K).mp h _ (hv x)) a)
      (hp _ (.head _)) (hp _ (.tail _ (.head _)))

/-- Unrestricted disjunctive syllogism also reintroduces explosion. -/
theorem syllogism_iff : Equivalent DisjunctiveSyllogism Explosive := by
  intro K
  constructor
  · intro h a b v hv hp
    have e : (eval v a).pos ∧ (eval v a).neg := hp _ (.head _)
    apply h a b v hv
    intro c hc
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
    rcases hc with rfl | rfl
    · exact .inl e.1
    · exact e.2
  · intro h a b v hv hp
    have hn := noGlut_eval (fun x => (explosion_iff K).mp h _ (hv x)) a
    exact (hp _ (.head _)).resolve_left fun ha => hn ⟨ha, hp _ (.tail _ (.head _))⟩

/-- LP and FDE are exactly the nonexplosive members of this comparison. -/
theorem paraconsistent_iff :
    Equivalent Paraconsistent (fun K => K = lp ∨ K = fde) := by
  intro K
  cases K with
  | classical => exact ⟨fun h => (h (explosion_of_noGlut (fun _ g => g.1))).elim,
      fun h => nomatch h⟩
  | k3 => exact ⟨fun h => (h (explosion_of_noGlut (fun _ g => g))).elim,
      fun h => nomatch h⟩
  | lp => exact ⟨fun _ => .inl rfl, fun _ h =>
      glut_refutes_explosion (L := lp) (.inl trivial) (.inr trivial) (h p q)⟩
  | fde => exact ⟨fun _ => .inr rfl, fun _ h =>
      glut_refutes_explosion (L := fde) trivial trivial (h p q)⟩

/-- Both demands have models, but unrestricted material detachment excludes paraconsistency. -/
theorem detachment_conflict : Conflict Paraconsistent Detaches := by
  refine ⟨⟨lp, (paraconsistent_iff _).mpr (.inl rfl)⟩,
    ⟨k3, (detaches_iff _).mpr (explosion_of_noGlut (fun _ h => h))⟩, ?_⟩
  exact fun ⟨K, n, h⟩ => n ((detaches_iff K).mp h)

/-- Premise membership alone matters, so weakening, exchange and contraction are admissible. -/
theorem premise_inclusion {Γ Δ : List (Formula A)} {a : Formula A}
    (inc : ∀ p, p ∈ Γ → p ∈ Δ) (h : Consequence L ⟨Γ, a⟩) :
    Consequence L ⟨Δ, a⟩ := fun v hv hd => h v hv fun p hp => hd p (inc p hp)

/-- Cut with two possibly different lists of background assumptions. -/
theorem cut {Γ Δ : List (Formula A)} {a b : Formula A}
    (h : Consequence L ⟨Γ, a⟩) (k : Consequence L ⟨a :: Δ, b⟩) :
    Consequence L ⟨Γ ++ Δ, b⟩ := by
  intro v hv g
  apply k v hv
  intro c hc
  rcases List.mem_cons.mp hc with rfl | d
  · exact h v hv fun x e => g _ (List.mem_append.mpr (.inl e))
  · exact g c (List.mem_append.mpr (.inr d))

/-- Uniform substitution in the implication-free language. -/
def replace (σ : A → Formula B) : Formula A → Formula B
  | .atom x => σ x
  | .neg a => .neg (replace σ a)
  | .conj a b => .conj (replace σ a) (replace σ b)
  | .disj a b => .disj (replace σ a) (replace σ b)

/-- The value of a substituted formula is its value under the induced valuation. -/
theorem eval_replace (v : B → Value) (σ : A → Formula B) (a : Formula A) :
    eval v (replace σ a) = eval (fun x => eval v (σ x)) a := by
  induction a <;> simp_all only [eval, replace]

/-- The permitted support pairs in each of the four logics are closed under the connectives. -/
theorem allows_eval {v : A → Value} (h : ∀ x, Allows L (v x)) (a : Formula A) :
    Allows L (eval v a) := by
  cases L with
  | classical => exact ⟨noGlut_eval (fun x => (h x).1) a, noGap_eval (fun x => (h x).2) a⟩
  | lp => exact noGap_eval h a
  | k3 => exact noGlut_eval h a
  | fde => trivial

/-- All four consequences are closed under simultaneous substitution. -/
theorem substitution (σ : A → Formula B) (s : Sequent A) (h : Consequence L s) :
    Consequence L ⟨s.premises.map (replace σ), replace σ s.conclusion⟩ := by
  intro v hv g
  change (eval v (replace σ s.conclusion)).pos
  rw [eval_replace]
  apply h _ (fun x => allows_eval hv (σ x))
  intro a ha
  rw [← eval_replace]
  exact g _ (List.mem_map.mpr ⟨a, ha, rfl⟩)

end PhilLib.ManyValued

namespace PhilLib.Relevance

open Comparison
variable {A W : Type}

/-- Include the first-degree fragment without reinterpreting its Boolean connectives. -/
def embed : ManyValued.Formula A → Formula A
  | .atom a => .atom a
  | .neg p => .neg (embed p)
  | .conj p q => .conj (embed p) (embed q)
  | .disj p q => .disj (embed p) (embed q)

/-- Positive support is truth here. Negative support is lack of truth at the twin site. -/
def signs (f : Frame W) (v : A → Intension W) (w : W) : A → ManyValued.Value :=
  fun a => ⟨v a w, ¬ v a (f.star w)⟩

/-- A simultaneous induction recovers both signs for every implication-free formula. -/
theorem signed_truth (f : Frame W) (v : A → Intension W) (w : W)
    (p : ManyValued.Formula A) :
    ((ManyValued.eval (signs f v w) p).pos ↔ eval f v (embed p) w) ∧
    ((ManyValued.eval (signs f v w) p).neg ↔ ¬ eval f v (embed p) (f.star w)) := by
  induction p with
  | atom => exact ⟨Iff.rfl, Iff.rfl⟩
  | neg p ih =>
    exact ⟨ih.2, ih.1.trans (by simp [eval, embed, f.involution])⟩
  | conj p q ih ik =>
    refine ⟨and_congr ih.1 ik.1, (or_congr ih.2 ik.2).trans ?_⟩
    exact ⟨fun h k => h.elim (fun n => n k.1) (fun n => n k.2),
      fun n => (Classical.em _).symm.imp_right fun a b => n ⟨a, b⟩⟩
  | disj p q ih ik =>
    refine ⟨or_congr ih.1 ik.1, (and_congr ih.2 ik.2).trans ?_⟩
    exact ⟨fun h k => k.elim h.1 h.2, fun n => ⟨fun a => n (.inl a), fun b => n (.inr b)⟩⟩

/-- Every support-pair assignment is represented by a single pair of star-related sites. -/
def twins : Frame Bool :=
  ⟨false, Bool.not, Bool.not_not, fun _ x y => x = y, fun _ _ => Iff.rfl⟩

/-- Represent glut and gap independently using the two distinct sites. -/
theorem realizes (v : A → ManyValued.Value) :
    ∃ u, signs twins u false = v := by
  refine ⟨fun a x => if x then ¬ (v a).neg else (v a).pos, ?_⟩
  funext a
  change ManyValued.Value.mk (v a).pos (¬ ¬ (v a).neg) = v a
  simp

/-- An outer B implication between implication-free formulas is valid exactly
when its one-premise sequent is valid in FDE. -/
theorem first_degree :
    Equivalent (fun pq : ManyValued.Formula A × ManyValued.Formula A =>
      Theorem (.imp (embed pq.1) (embed pq.2)))
      (fun pq => ManyValued.Consequence .fde ⟨[pq.1], pq.2⟩) := by
  rintro ⟨p, q⟩
  constructor
  · intro h v _ g
    obtain ⟨u, rfl⟩ := realizes v
    exact (signed_truth twins u false q).1.mpr
      ((normal_iff twins u _ _).mp (h _ twins u) false
        ((signed_truth twins u false p).1.mp (g _ (.head _))))
  · intro h W f v
    apply (normal_iff f v _ _).mpr
    intro w hp
    apply (signed_truth f v w q).1.mp
    apply h _ (fun _ => trivial)
    intro a ha
    have eq : a = p := List.mem_singleton.mp ha
    subst a
    exact (signed_truth f v w p).1.mpr hp

end PhilLib.Relevance
