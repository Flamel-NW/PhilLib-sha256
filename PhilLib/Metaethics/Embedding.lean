import PhilLib.Language.TruthConditions
import PhilLib.Metaethics.Realism

/-! # Embedding normative expressions in mixed arguments -/

namespace PhilLib.NormEmbedding

open Comparison ManyValued Language.TruthConditions

variable {F N : Type}

/-- One complete factual assignment paired with one complete standard. -/
abbrev Point (F N : Type) := (F → Prop) × (N → Prop)

/-- An expression can contain both factual and normative letters. -/
abbrev Sentence (F N : Type) := Formula (F ⊕ N)

/-- A factual atom constrains the world and a normative one the standard. -/
def combine (w : Point F N) : F ⊕ N → Prop := Sum.elim w.1 w.2

/-- Each complete point either survives the sentence or is ruled out. -/
def admits (p : Sentence F N) (w : Point F N) := satisfies (combine w) p

/-- Committing to p rules out every point not admitted by p. -/
def Accept (live : Point F N → Prop) (p : Sentence F N) :=
  ∀ w, live w → admits p w

/-- Preservation at all complete points. -/
def AtPoints (s : Sequent (F ⊕ N)) :=
  ∀ w, (∀ p, p ∈ s.premises → admits p w) → admits s.conclusion w

/-- Preservation at all nonempty states of partial commitment. -/
def AtStates (s : Sequent (F ⊕ N)) :=
  ∀ live, (∃ w, live w) → (∀ p, p ∈ s.premises → Accept live p) → Accept live s.conclusion

/-- A singleton state suffices to witness a failure of consequence. -/
theorem states_iff :
    Equivalent (AtStates (F := F) (N := N)) AtPoints := by
  intro s
  constructor
  · intro h w ps
    apply h (fun z => z = w) ⟨w,rfl⟩ _ w rfl
    rintro p hp z rfl
    exact ps p hp
  · exact fun h _ _ ps w hw => h w (fun p hp => ps p hp w hw)

/-- Every joint valuation can be obtained from a world-standard pair. -/
theorem realize (v : F ⊕ N → Prop) :
    combine (fun f => v (.inl f), fun n => v (.inr n)) = v := by
  funext a
  cases a <;> rfl

/-- Arbitrary pairs recover classical consequence on mixed syntax.
This concerns inference alone and leaves the force of assertion open. -/
theorem consequence_iff :
    Equivalent (AtStates (F := F) (N := N)) (Consequence .classical) := by
  apply states_iff.trans
  intro s
  constructor
  · intro h v hv hp
    let a := fun x => (v x).pos
    have eq : crisp ∘ a = v := by
      funext x
      have law : (¬ (v x).pos) = (v x).neg := propext
        ⟨fun n => (hv x).2.resolve_left n,fun hn t => (hv x).1 ⟨t,hn⟩⟩
      simp [crisp,a,law]
    have ev (p) : (eval v p).pos ↔ satisfies a p := by
      rw [← eq, classical_eval]
      exact Iff.rfl
    apply (ev _).mpr
    have k := h (fun f => a (.inl f), fun n => a (.inr n))
    simp only [admits,realize] at k
    exact k (fun p hm => (ev p).mp (hp p hm))
  · intro h w hp
    have av (a) : Allows .classical (crisp (combine w a)) :=
      ⟨fun e => e.2 e.1,Classical.em _⟩
    have k := h (crisp ∘ combine w) av
    simp only [classical_eval,crisp] at k
    exact k hp

/-- The embedded expression keeps the same content as it has alone. -/
def conditional (p q : Sentence F N) : Sentence F N := .disj (.neg p) q

/-- A normative antecedent can be detached in every state, even one
with uncertainty about the facts and the rest of the standard. -/
theorem detach (p q : Sentence F N) :
    Implies (fun live => Accept live p ∧ Accept live (conditional p q))
      (fun live => Accept live q) :=
  fun _ h w hw => Or.resolve_left (h.2 w hw) (fun n => n (h.1 w hw))

/-- A conditional can be accepted before its normative antecedent is endorsed. -/
theorem unasserted (p : N) :
    Separates (fun live : Point F N → Prop =>
      (∃ w, live w) ∧ Accept live (conditional (.atom (.inr p)) (.atom (.inr p))))
      (fun live => Accept live (.atom (.inr p))) := by
  let w : Point F N := (fun _ => True,fun _ => False)
  exact ⟨fun z => z = w,⟨⟨w,rfl⟩,fun z _ => (Classical.em (z.2 p)).symm⟩,
    fun h => h w rfl⟩

/-- Replace the occurrence in the antecedent by a different interpretation.
Detachment to every possible conclusion survives exactly when standalone
endorsement entails the embedded reading pointwise. -/
theorem shift_iff {W : Type} (standalone : W → Prop) :
    Equivalent (fun embed : W → Prop =>
      ∀ q : W → Prop, ∀ w, standalone w → (embed w → q w) → q w)
      (Implies standalone) :=
  fun embed => ⟨fun h w p => h embed w p id,fun h _ w p k => k (h w p)⟩

/-- Treating an unasserted antecedent as always false invalidates the
inference for a speaker who accepts the standalone occurrence. -/
theorem force_failure :
    Separates (fun w : Point Unit Unit => w.2 () ∧ (False → w.1 ()))
      (fun w => w.1 ()) :=
  ⟨(fun _ => False,fun _ => True),⟨trivial,id⟩,id⟩

/-- Updating a state by a claim removes the points it rules out. -/
def update (live : Point F N → Prop) (p : Sentence F N) (w : Point F N) :=
  live w ∧ admits p w

/-- The worlds still open after forgetting standards. -/
def factual (live : Point F N → Prop) (f : F → Prop) := ∃ n, live (f,n)

/-- No world is lost on accepting a norm exactly when each surviving
world had a compatible way of settling that norm. -/
theorem factual_iff (n : N) :
    Equivalent (fun live : Point F N → Prop =>
        Equivalent (factual (update live (.atom (.inr n)))) (factual live))
      (fun live => ∀ f, factual live f → ∃ s, live (f,s) ∧ s n) :=
  fun _ => ⟨fun h f => (h f).mpr,fun h f => ⟨fun ⟨s,k⟩ => ⟨s,k.1⟩,h f⟩⟩

/-- If world and standard possibilities vary independently, nonempty
normative updating preserves every initial factual possibility. -/
theorem rectangular (n : N) (worlds : (F → Prop) → Prop)
    (norms : (N → Prop) → Prop) (possible : ∃ s, norms s ∧ s n) :
    Equivalent (factual (update (fun w => worlds w.1 ∧ norms w.2) (.atom (.inr n))))
      worlds := by
  obtain ⟨s,h,k⟩ := possible
  exact fun _ => ⟨fun ⟨_,a⟩ => a.1.1,fun a => ⟨s,⟨a,h⟩,k⟩⟩

/-- When the worlds and standards are correlated, settling the norm can
settle a previously open factual question as well. -/
theorem correlation (f : F) (n : N) :
    Separates (fun live : Point F N → Prop =>
      (∃ w, update live (.atom (.inr n)) w) ∧
      Accept (update live (.atom (.inr n))) (.atom (.inl f)))
      (fun live => Accept live (.atom (.inl f))) :=
  ⟨fun w => w.2 n ↔ w.1 f,
    ⟨⟨(fun _ => True, fun _ => True),Iff.rfl,trivial⟩,fun _ h => h.1.mp h.2⟩,
    fun h => h (fun _ => False, fun _ => False) Iff.rfl⟩

/-- Treating each normative atom as a bivalent factual report
would make this particular kind of purely attitudinal practice impossible. -/
theorem force_conflict :
    Conflict (MoralClaims.Pure (S := Bool) (A := Unit))
      (fun m => ∀ p, ∃ b, m.verdict m.actual p = some b) := by
  refine ⟨MoralClaims.pure_conflict.left,
    ⟨MoralClaims.constant,fun _ => ⟨true,rfl⟩⟩,?_⟩
  rintro ⟨m,h,k⟩
  obtain ⟨b,t⟩ := k ()
  cases (h.2.2 m.actual ()).symm.trans t

end PhilLib.NormEmbedding
