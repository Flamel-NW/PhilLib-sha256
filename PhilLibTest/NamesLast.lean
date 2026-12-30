import PhilLib

namespace PhilLibTest.NamesLast
open PhilLib Language

variable {A W D V P B : Type}

-- Both binders reserve exactly the same place for the new witness.
-- vocabulary: extend
example (ρ : V → D) (d : D) : FO.extend ρ d = Monadic.extend ρ d := by
  funext x
  cases x <;> rfl

-- Forgetting the binary predicates works even under nested quantifiers.
-- vocabulary: eval
example (m : FO.Model (Monadic.relational P B) D) (ρ : V → D) (p : Monadic.Formula P V) :
    FO.eval m ρ (Monadic.intoFO B p) ↔ Monadic.eval (Monadic.unaryPart m) ρ p :=
  Monadic.intoFO_truth m p ρ

-- Closing the assignment does not introduce a domain inhabitant.
-- vocabulary: holds
example (m : FO.Model (Monadic.relational P B) D) (p : Monadic.Sentence P) :
    FO.holds D m (Monadic.intoFO B p) ↔ Monadic.holds D (Monadic.unaryPart m) p :=
  Monadic.intoFO_truth m p Empty.elim

-- A two-premise family can represent the joint test without equating its conjuncts.
-- vocabulary: joint
example (s : Supervenience.Profile) :
    Supervenience.Profile.joint s ↔ Comparison.joint
      (fun b : Bool => if b then Supervenience.Profile.within else Supervenience.Profile.fixed) s := by
  exact ⟨fun h b => by cases b <;> first | exact h.2 | exact h.1, fun h => ⟨h true,h false⟩⟩

-- Summing a row counts both cells exactly once, including the zero row.
-- vocabulary: mass
example (r : Newcomb.Row) :
    Agreement.mass (fun b : Bool => if b then r.full else r.empty) Credence.full [true,false] =
      r.mass := by simp [Agreement.mass, Credence.full, Newcomb.Row.mass]

-- Classical evaluation turns this encoding into intersection of the represented events.
-- vocabulary: meet
example (R : Relation W) (v : A → Intension W) (p q : Modal.Formula A)
    (e f : Credence.Event W) (he : ∀ w, Modal.eval R v p w ↔ e w = true)
    (hf : ∀ w, Modal.eval R v q w ↔ f w = true) (w : W) :
    Modal.eval R v (IPC.meet p q) w ↔ Credence.meet e f w = true := by
  simp only [IPC.meet, Modal.eval, he, hf, Credence.meet, Bool.and_eq_true]
  cases e w <;> cases f w <;> simp

-- Negation commutes with encoding but a glut cannot come from a partial truth.
-- vocabulary: negate
example (p : PartialTruth) :
    SemanticSupport.encode (Projection.negate p) = (SemanticSupport.encode p).negate ∧
    ¬ ∃ q, SemanticSupport.encode q = ⟨True,True⟩ := by
  refine ⟨rfl, ?_⟩
  rintro ⟨q,h⟩
  have d : ManyValued.Allows .k3 (SemanticSupport.encode q) := q.disjoint
  rw [h] at d
  exact d ⟨trivial,trivial⟩

private def counts (p : Decision.Lottery Bool) : Design.Block :=
  ⟨p.tickets.count true, p.tickets.count false, by
    have h := p.live
    cases e : p.tickets with
    | nil => simp [e] at h
    | cons x xs => cases x <;> simp <;> omega⟩

-- The count abstraction commutes with pooling, even when ticket order differs.
-- vocabulary: pool
example (p q : Decision.Lottery Bool) :
    counts (Decision.pool p q) = Design.pool (counts p) (counts q) ∧
    counts (Decision.pool p q) = counts (Decision.pool q p) := by
  simp [counts, Decision.pool, Design.pool, List.count_append, Nat.add_comm]

-- No seriality or power to choose the particular outcome is needed for possibility.
-- vocabulary: possible
example (out : Deontic.Options W A) (v : B → Intension W) (p : Modal.Formula B) (w : W) :
    Modal.eval (Deontic.possible out) v (Modal.possible p) w ↔
      ∃ u a, out w a u ∧ Modal.eval (Deontic.possible out) v p u := by
  rw [Modal.possible_iff]
  exact ⟨fun ⟨u,⟨a,h⟩,k⟩ => ⟨u,a,h,k⟩, fun ⟨u,a,h,k⟩ => ⟨u,⟨a,h⟩,k⟩⟩

-- Identical modal frames can hide opposite verdicts about the power to guarantee a goal.
-- vocabulary: possible
example : let free : Deontic.Options Bool Bool := fun _ a u => a = u
    let chance : Deontic.Options Bool Bool := fun _ _ _ => True
    Deontic.possible free = Deontic.possible chance ∧
      Deontic.Ensure free false (· = true) ∧ ¬ Deontic.Ensure chance false (· = true) := by
  intro free chance
  refine ⟨?_, ⟨true,⟨true,rfl⟩,fun _ h => h.symm⟩,?_⟩
  · funext w u
    exact propext ⟨fun _ => ⟨true,trivial⟩,fun _ => ⟨u,rfl⟩⟩
  · rintro ⟨_,_,h⟩
    exact Bool.false_ne_true (h false trivial)

private def future : Modal.Formula A → Tense.Formula A
  | .atom a => .atom a
  | .bot => .bot
  | .imp p q => .imp (future p) (future q)
  | .box p => .box .future (future p)

-- Treating boxes as opaque requires only matching verdicts on atoms and boxes.
-- vocabulary: propositional
example (v : Modal.Formula A → Prop) (u : Tense.Formula A → Prop)
    (ha : ∀ a, v (.atom a) ↔ u (.atom a))
    (hb : ∀ p, v (.box p) ↔ u (.box .future (future p))) (p : Modal.Formula A) :
    Modal.propositional v p ↔ Tense.propositional u (future p) := by
  induction p with
  | bot => exact Iff.rfl
  | atom a => exact ha a
  | box p _ => exact hb p
  | imp p q i j => exact imp_congr i j

-- The relation alone cannot recover an account's chronology.
-- vocabulary: regress
example : let a := Cosmological.regress
    let b := { a with date := fun _ => 0 }
    a.explains = Grounding.regress ∧ b.explains = a.explains ∧ a.date 1 ≠ b.date 1 :=
  ⟨rfl,rfl,by decide⟩

-- Retain both endpoints before comparing pullback with gating.
-- vocabulary: restrict
example (R : Relation W) (p : Intension W) (x y : Subtype p) :
    PublicAnnouncement.restrict R p x y ↔ Comparison.restrict p (R x) y :=
  ⟨fun h => h.1,fun h => ⟨h,x.property,y.property⟩⟩

-- Multiplicity matters to both sums, and completeness of the list is unnecessary.
-- vocabulary: total
example (b f : W → Nat) (xs : List W) :
    Credence.total b f xs = Decision.total (fun w => b w * f w) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [Credence.total, Decision.total] at ih ⊢; exact ih

-- A sentence can disagree at discarded points without affecting the two outputs.
-- vocabulary: update
example (v : W → A → PartialTruth) (c : Intension W) (p : Projection.Formula A)
    (f : W → NormEmbedding.Point P B) (live : NormEmbedding.Point P B → Prop)
    (q : NormEmbedding.Sentence P B) (hc : ∀ w, c w ↔ live (f w)) :
    (∀ w, Projection.update v c p w ↔ NormEmbedding.update live q (f w)) ↔
    (∀ w, c w → ((Projection.eval (v w) p).positive ↔ NormEmbedding.admits q (f w))) :=
  ⟨fun h w hw => ⟨fun a => ((h w).mp ⟨hw,a⟩).2,
      fun a => ((h w).mpr ⟨(hc w).mp hw,a⟩).2⟩,
    fun h w => ⟨fun a => ⟨(hc w).mp a.1,(h w a.1).mp a.2⟩,
      fun a => ⟨(hc w).mpr a.1,(h w ((hc w).mpr a.1)).mpr a.2⟩⟩⟩

-- Indicator acts recover a quote, with the book scale still needed for normalization.
-- vocabulary: weighted
example (Ω : Credence.Space W) (b : W → Nat)
    (h : 0 < Agreement.mass b Credence.full Ω.states) (e : Credence.Event W) :
    Decision.weighted Ω (fun x : Bool => if x then 1 else 0) b e =
      (Credence.weighted Ω b h).quote e := by
  change Decision.total (fun w => b w * (if e w then 1 else 0)) Ω.states =
    Agreement.mass b e Ω.states
  generalize Ω.states = xs
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [Decision.total, List.map_cons, List.sum_cons, Agreement.mass] at ih ⊢
    cases e x <;> simp [ih]

end PhilLibTest.NamesLast

namespace PhilLibTest.MoreLast
open PhilLib

-- The syntax maps each miss expressions for different syntactic reasons.
-- vocabulary: embed
example : (¬ ∃ b, Semantics.Translation.embed.sentence b = none) ∧
    (∀ p q : Relevance.Formula Bool, ¬ ∃ r, Relevance.embed r = .imp p q) := by
  constructor
  · rintro ⟨_,h⟩
    cases h
  · rintro p q ⟨r,h⟩
    cases r <;> cases h

namespace Diagram
open PersonalIdentity

private def stage (i : Fin 3) : Option Bool :=
  if i = 0 then none else some (decide (i = 2))

-- The split diagrams agree up to relabeling, but reflexive forcing adds loops.
-- vocabulary: fork
example : (∀ x y, FissionScope.Skipped.fork x y ↔ Split.fork (stage x) (stage y)) ∧
    (∀ y, ∃ x, stage x = y) ∧ (∀ x y, stage x = stage y → x = y) ∧
    IPC.fork.val 0 0 ∧ ¬ Split.fork (stage 0) (stage 0) := by
  refine ⟨?_,?_,by decide, .inl rfl,fun h => h.2 rfl⟩
  · intro x y
    simp [FissionScope.Skipped.fork, Split.fork, stage]
  · rintro (_|(_|_))
    · exact ⟨0,rfl⟩
    · exact ⟨1,rfl⟩
    · exact ⟨2,rfl⟩

-- Reversing a split to fusion puts both children at one date and reverses the first edge.
-- vocabulary: time
example : FissionScope.Skipped.time 0 < FissionScope.Skipped.time 1 ∧
    FissionScope.Skipped.time 1 < FissionScope.Skipped.time 2 ∧
    Fusion.time (stage 1) < Fusion.time (stage 0) ∧
    Fusion.time (stage 1) = Fusion.time (stage 2) := by decide

end Diagram

-- Aligning extension with truth still leaves the narrow-state test for meaning open.
-- vocabulary: pair
example (e : Bool → Prop) (f : Bool → Bool) :
    (∀ x y, (Evidence.pair e).mental x = (Evidence.pair e).mental y ↔
      (Language.Externalism.pair f id).state x = (Language.Externalism.pair f id).state y) ∧
    (∀ x, (Evidence.pair e).trueAt x () ↔ (Language.Externalism.pair f id).extension x = true) ∧
    (Language.Externalism.Internal (Language.Externalism.pair f id) ↔ ∀ x y, f x = f y) :=
  ⟨fun _ _ => Iff.rfl,fun _ => Iff.rfl,⟨fun h x y => h x y rfl,fun h x y _ => h x y⟩⟩

open Mereology

-- Mapping an address to the tail at its depth preserves inclusion but collapses siblings.
-- vocabulary: part
example : (∀ x y, BinaryParts.part x y → Regions.part (Regions.tail x.length) (Regions.tail y.length)) ∧
    Regions.part (Regions.tail [false].length) (Regions.tail [true].length) ∧
    ¬ BinaryParts.part [false] [true] := by
  refine ⟨fun _ _ h _ k => Nat.le_trans (List.IsPrefix.length_le h) k,fun _ h => h,?_⟩
  rintro ⟨_,e⟩
  cases e

open Language

-- A final borrowing link agrees with the short relay exactly when still present.
-- vocabulary: relay
example (last : Bool) :
    (Transmission.relay.borrows false true ↔
      (GodelSchmidt.relay last).borrows .teacher .learner) ↔ last = true := by
  simp [Transmission.relay,GodelSchmidt.relay]

open Agreement

-- Both report patterns occur as mutual knowledge, neither as common knowledge anywhere.
-- vocabulary: reports
example : Mutual Example.alice Example.bob Example.reports .middle ∧
    Mutual Original.first Original.second Original.reports .alpha ∧
    (∀ x, ¬ Common Example.alice Example.bob Example.reports x) ∧
    (∀ y, ¬ Common Original.first Original.second Original.reports y) :=
  ⟨Example.mutual_disagreement.1, Original.four_state.1,
    fun _ h => Example.mutual_disagreement.2
      (agreement Example.prior _ _ Example.target _ _ h),
    fun _ h => Original.four_state.2.1 (agreement Original.uniform _ _ Original.event _ _ h)⟩

open FalseLemmas

-- Aligning these belief edges requires exactly preservation and reflection of premise truth.
-- vocabulary: scene
example (admit : Job.World → Prop) (allow : Cities.World → Prop)
    (f : Job.World → Cities.World) (u : Job.World) :
    (∀ v, (Job.scene admit).belief u v ↔ (Cities.scene allow).belief (f u) (f v)) ↔
      ∀ v, Job.premise v ↔ (f v).owns := Iff.rfl

private def two : Credence.Space Bool :=
  ⟨[false,true],by decide,by intro b; cases b <;> decide⟩

-- On two states a state-dependent score reads exactly the payoff of the two-part code.
-- vocabulary: score
example {A : Type} {z u : A} (m : Decision.Scores two z u) (f : Bool → A) :
    m.score f = Consequences.score (m.value false) (m.value true) (f false,f true) := by
  simp [Decision.Scores.score,Decision.total,two,Consequences.score]

-- Entrywise equality suffices for confirmation even across different generating stories.
-- vocabulary: table
example (c : Design.Contest) (s : Ravens.Scope.Sample) (x : Ravens.Observation)
    (h : Design.table c = s.table x) :
    Design.Aggregate c ↔ Confirmation.Raises (s.table x) := by
  rw [← h]
  exact Design.evidence_iff c

-- The common table forgets a losing comparison against a particular rival.
-- vocabulary: table
example : ∃ c : Design.Contest, ∃ s : Ravens.Scope.Sample,
    Design.table c = s.table .blackRaven ∧ Ravens.Scope.Supports s .blackRaven ∧ ¬ Design.Each c := by
  refine ⟨⟨⟨1,1,by decide⟩,⟨1,0,by decide⟩,⟨0,3,by decide⟩,by decide⟩,
    ⟨1,1,0,1,0,1,2,by decide,by decide⟩,rfl,?_,?_⟩
  · rw [Ravens.Scope.supports_iff]
    decide
  · simp [Design.Each,Design.Beats]

-- Agreement of counts here does not by itself interpret welfare as a probability.
-- vocabulary: uniform
example : mass Original.uniform.weight Credence.full Original.uniform.states =
    (Population.uniform 4 1 (by decide)).welfare ∧
    (Population.uniform 4 1 (by decide)).welfare = (Population.uniform 2 2 (by decide)).welfare ∧
    (Population.uniform 4 1 (by decide)).size ≠ (Population.uniform 2 2 (by decide)).size :=
  ⟨rfl,rfl,by decide⟩

end PhilLibTest.MoreLast
