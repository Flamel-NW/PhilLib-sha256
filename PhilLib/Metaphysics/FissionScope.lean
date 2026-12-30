import PhilLib.Metaphysics.PersonalIdentity
import PhilLib.Logic.MinimalConflict

/-!
# From local nonbranching to global identity

An accepted link forces equality in either traversal direction. Global
consistency depends on all such paths. On consecutive dates the familiar
local restrictions recover a stronger property, exact representation of
continuity at unequal dates.
-/

namespace PhilLib.PersonalIdentity.FissionScope

open Comparison

variable {S : Type} {date : S → Nat} {C : Relation S} {x y z : S}

/-- A finite walk may traverse a psychological link in either direction.
A backward traversal records equality of labels, without reversing causation. -/
inductive Walk (C : Relation S) (x : S) : S → Prop where
  | start : Walk C x x
  | forth {y z : S} : Walk C x y → C y z → Walk C x z
  | back {y z : S} : Walk C x y → C z y → Walk C x z

/-- One stage per date is allowed in each component of the undirected graph. -/
def Coherent (date : S → Nat) (C : Relation S) :=
  ∀ x y, date x = date y → Walk C x y → x = y

/-- All earlier and later members of a component are related in the forward direction. -/
def Saturated (date : S → Nat) (C : Relation S) :=
  ∀ x y, date x < date y → Walk C x y → C x y

/-- The relation is sufficient for identity in some single-stage assignment.
A set of stages provides a large enough space of labels on every carrier. -/
def Fits (date : S → Nat) (C : Relation S) :=
  ∃ p : S → S → Prop, Single date p ∧ Preserves C p

/-- In addition to sufficiency, identity implies the relation on earlier-later pairs. -/
def Exact (date : S → Nat) (C : Relation S) :=
  ∃ p : S → S → Prop, Single date p ∧ Preserves C p ∧
    ∀ x y, date x < date y → p x = p y → C x y

/-- Every assignment respecting the links is constant on undirected walks. -/
theorem Walk.equal {L : Type} {p : S → L} (w : Walk C x y) (hp : Preserves C p) :
    p x = p y := by
  induction w with
  | start => rfl
  | forth _ a ih => exact ih.trans (hp _ _ a)
  | back _ a ih => exact ih.trans (hp _ _ a).symm

/-- Label each stage by the set of starting points of walks reaching it. -/
def component (C : Relation S) (y : S) := fun x => Walk C x y

/-- Component labels respect every link. -/
theorem component_preserves (C : Relation S) : Preserves C (component C) := by
  intro a b h
  funext t
  exact propext ⟨fun w => Walk.forth w h, fun w => Walk.back w h⟩

/-- Component equality is the least identification forced by the links. -/
theorem walk_iff : Walk C x y ↔ component C x = component C y := by
  refine ⟨fun w => w.equal (component_preserves C), fun e => ?_⟩
  change component C y x
  rw [← e]
  exact .start

/-- Global consistency of a sufficiency rule is precisely absence of coeval collisions. -/
theorem fits_iff (date : S → Nat) : Equivalent (Fits date) (Coherent date) := by
  intro R
  constructor
  · rintro ⟨p, s, h⟩ a b eq w
    exact s a b eq (w.equal h)
  · exact fun h => ⟨component R, fun a b e k => h a b e (walk_iff.mpr k),
      component_preserves R⟩

/-- Exact identity needs both date coherence and every forward identification forced by a walk. -/
theorem exact_iff (date : S → Nat) :
    Equivalent (Exact date) (fun R => Coherent date R ∧ Saturated date R) := by
  intro R
  constructor
  · rintro ⟨p, s, h, complete⟩
    exact ⟨(fits_iff date R).mp ⟨p, s, h⟩, fun a b lt w => complete a b lt (w.equal h)⟩
  · rintro ⟨h, k⟩
    exact ⟨component R, fun a b e q => h a b e (walk_iff.mpr q), component_preserves R,
      fun a b lt q => k a b lt (walk_iff.mpr q)⟩

/-- Passing from direct links to continuity preserves the sufficiency problem. -/
theorem fits_continuous (date : S → Nat) :
    Equivalent (Fits date) (fun R => Fits date (Continuous R)) :=
  fun R => Compatible.congr (P := Single (L := S → Prop) date)
    (R := Single date) (Q := Preserves R) (S := Preserves (Continuous R))
    (fun _ => Iff.rfl) (preserves_iff R)

/-- The two commitments conflict exactly when some walk joins distinct coevals.
Singleton labels meet the date constraint and a constant label respects all links. -/
theorem conflict_iff (date : S → Nat) (C : Relation S) :
    Conflict (Single (L := S → Prop) date) (Preserves C) ↔ ¬ Coherent date C := by
  rw [← fits_iff date C]
  apply conflict_iff_of_instances
  · refine ⟨fun a b => a = b, fun a b _ e => ?_⟩
    exact (congrFun e b).mpr rfl
  · exact ⟨fun _ _ => True, fun _ _ _ => rfl⟩

/-- Two different simultaneous predecessors lead to the same later stage. -/
def Merger (date : S → Nat) (C : Relation S) :=
  ∃ x y z, date x < date z ∧ date x = date y ∧ x ≠ y ∧ C x z ∧ C y z

/-- Each date supplies at most one rival in either temporal direction. -/
def Local (date : S → Nat) (C : Relation S) := ¬ Fission date C ∧ ¬ Merger date C

/-- Any consistent assignment rules out both types of rivalry. -/
theorem fits_local (date : S → Nat) : Implies (Fits date) (Local date) := by
  rintro R ⟨p, s, h⟩
  refine ⟨excludes_fission s h, ?_⟩
  rintro ⟨a, b, c, _, eq, ne, ac, bc⟩
  exact ne (s a b eq ((h a c ac).trans (h b c bc).symm))

/-- The date scale counts every direct connection as a single step. -/
def Adjacent (date : S → Nat) (C : Relation S) :=
  ∀ a b, C a b → date b = date a + 1

/-- A consecutive link is forward. -/
theorem adjacent_forward (date : S → Nat) : Implies (Adjacent date) (Forward date) := by
  intro R h a b e
  rw [h a b e]
  exact Nat.lt_succ_self _

/-- When all direct rivals are simultaneous, both local bans say that the links
form a partial injection. Neither existence nor totality is required. -/
theorem adjacent_local (date : S → Nat) :
    Equivalent (restrict (Adjacent date) (Local date))
      (restrict (Adjacent date) (fun R =>
        (∀ a b c, R a b → R a c → b = c) ∧ (∀ a b c, R a c → R b c → a = b))) := by
  rintro ⟨R, step⟩
  have f := adjacent_forward date R step
  constructor
  · rintro ⟨ns, nm⟩
    constructor
    · intro a b c ab ac
      exact Classical.byContradiction fun ne =>
        ns ⟨a, b, c, f a b ab, (step a b ab).trans (step a c ac).symm, ne, ab, ac⟩
    · intro a b c ac bc
      exact Classical.byContradiction fun ne =>
        nm ⟨a, b, c, f a c ac, Nat.succ.inj ((step a c ac).symm.trans (step b c bc)), ne, ac, bc⟩
  · rintro ⟨outgoing, incoming⟩
    exact ⟨fun ⟨a,b,c,_,_,ne,ab,ac⟩ => ne (outgoing a b c ab ac),
           fun ⟨a,b,c,_,_,ne,ac,bc⟩ => ne (incoming a b c ac bc)⟩

/-- In a partial injection, a walk reduces to one stage or to a directed chain
in one direction. A change of direction cancels the last or first link. -/
theorem reduce_walk
    (outgoing : ∀ a b c, C a b → C a c → b = c)
    (incoming : ∀ a b c, C a c → C b c → a = b) (w : Walk C x y) :
    x = y ∨ Continuous C x y ∨ Continuous C y x := by
  have cancel {a b c} (path : Continuous C a b) (link : C a c) :
      b = c ∨ Continuous C c b := by
    induction path with
    | direct e => exact .inl (outgoing _ _ _ e link)
    | extend _ e ih =>
      rcases ih link with rfl | shorter
      · exact .inr (.direct e)
      · exact .inr (.extend shorter e)
  induction w with
  | start => exact .inl rfl
  | forth _ e ih =>
    rcases ih with rfl | path | path
    · exact .inr (.inl (.direct e))
    · exact .inr (.inl (.extend path e))
    · exact (cancel path e).imp_right Or.inr
  | back _ e ih =>
    rcases ih with rfl | path | path
    · exact .inr (.inr (.direct e))
    · cases path with
      | direct h => exact .inl (incoming _ _ _ h e)
      | extend p h =>
        have eq := incoming _ _ _ h e
        exact .inr (.inl (eq ▸ p))
    · exact .inr (.inr (continuous_transitive C _ _ _ (.direct e) path))

/-- For adjacent links the two local bans together characterize exact
earlier-later representation of psychological continuity on any carrier. -/
theorem adjacent_exact (date : S → Nat) :
    Equivalent (restrict (Adjacent date) (Local date))
      (restrict (Adjacent date) (fun R => Exact date (Continuous R))) := by
  rintro ⟨R, step⟩
  constructor
  · intro ok
    obtain ⟨outgoing, incoming⟩ := (adjacent_local date ⟨R, step⟩).mp ok
    have f := continuous_forward date R (adjacent_forward date R step)
    refine ⟨component R, ?_, (preserves_iff R _).mp (component_preserves R), ?_⟩
    · intro a b heq eq
      rcases reduce_walk outgoing incoming (walk_iff.mpr eq) with same | ab | ba
      · exact same
      · exact (Nat.ne_of_lt (f _ _ ab) heq).elim
      · exact (Nat.ne_of_lt (f _ _ ba) heq.symm).elim
    · intro a b lt eq
      rcases reduce_walk outgoing incoming (walk_iff.mpr eq) with rfl | ab | ba
      · exact (Nat.lt_irrefl _ lt).elim
      · exact ab
      · exact (Nat.lt_asymm lt (f _ _ ba)).elim
  · rintro ⟨p, s, h, _⟩
    exact fits_local date R ((fits_continuous date R).mpr ⟨p, s, h⟩)

/-- With consecutive links even sufficiency alone forces the existence of
an exact representation of continuity, possibly with different labels. -/
theorem adjacent_fits (date : S → Nat) :
    Equivalent (restrict (Adjacent date) (Fits date))
      (restrict (Adjacent date) (fun R => Exact date (Continuous R))) := by
  intro R
  constructor
  · exact fun h => (adjacent_exact date R).mp (fits_local date R.val h)
  · rintro ⟨p, s, h, _⟩
    exact (fits_continuous date R.val).mpr ⟨p, s, h⟩

namespace TwoDates

/-- Two stages per date on a two-date carrier. -/
def time (x : Fin 4) : Nat := if x.val < 2 then 0 else 1

/-- The bans on fission and merger are independent even with consecutive links.
A matching, a fork, a merger and the complete two-by-two graph give all cases. -/
theorem independent :
    Independent (restrict (Adjacent time) (fun R => ¬ Fission time R))
      (restrict (Adjacent time) (fun R => ¬ Merger time R)) := by
  let join : Relation (Fin 4) := fun x y => x.val < 2 ∧ y = 2
  let fork : Relation (Fin 4) := fun x y => x = 0 ∧ 2 ≤ y.val
  let matchPair : Relation (Fin 4) := fun x y => y.val = x.val + 2
  let all : Relation (Fin 4) := fun x y => x.val < 2 ∧ 2 ≤ y.val
  refine ⟨⟨⟨⟨join, ?_⟩, ?_, ?_⟩, ⟨⟨fork, ?_⟩, ?_, ?_⟩⟩,
      ⟨⟨matchPair, ?_⟩, ?_, ?_⟩, ⟨⟨all, ?_⟩, ?_, ?_⟩⟩ <;>
    simp only [restrict, Adjacent, Fission, Merger, join, fork, matchPair, all, time] <;> decide

end TwoDates

namespace Crossed

/-- Stages 0 and 4 are simultaneous. The intervening stages have distinct dates. -/
def time (x : Fin 5) : Nat :=
  if x = 0 ∨ x = 4 then 0 else if x = 2 then 1 else x.val + 1

/-- The chain of forced equalities follows the diagram 0 → 1 ← 2 → 3 ← 4. -/
def links : Relation (Fin 5) := fun x y =>
  (x = 0 ∧ y = 1) ∨ (x = 2 ∧ y = 1) ∨ (x = 2 ∧ y = 3) ∨ (x = 4 ∧ y = 3)

/-- The diagram respects the date ordering. -/
theorem forward : Forward time links := by
  unfold Forward links time
  decide

/-- There are no two successive arrows. The same local tests therefore
hold for the full continuity relation. -/
theorem no_rivals : Local time (Continuous links) := by
  have ht : Frame.Transitive links := by
    unfold Frame.Transitive links
    decide
  have eq : Continuous links = links := by
    funext a b
    exact propext ((direct_iff_transitive links).mpr ht (a, b)).symm
  rw [eq]
  unfold Local Fission Merger links time
  constructor <;> decide

/-- The equality walk between simultaneous endpoints forbids a joint labeling. -/
theorem conflict : Conflict (Single (L := Fin 5 → Prop) time) (Preserves links) := by
  apply (conflict_iff time links).mpr
  intro h
  have w : Walk links 0 4 :=
    .back (.forth (.back (.forth .start (.inl ⟨rfl, rfl⟩))
      (.inr (.inl ⟨rfl, rfl⟩))) (.inr (.inr (.inl ⟨rfl, rfl⟩))))
      (.inr (.inr (.inr ⟨rfl, rfl⟩)))
  exact (by decide : (0 : Fin 5) ≠ 4) (h 0 4 rfl w)

/-- When links can skip dates, consistency strictly implies both local bans
even if the bans cover all continuous successors and predecessors. -/
theorem strict :
    Strict (restrict (Forward time) (Fits time))
      (restrict (Forward time) (fun R => Local time (Continuous R))) := by
  let one : Relation (Fin 5) := fun a b => a = 0 ∧ b = 1
  have f : Forward time one := by
    rintro _ _ ⟨rfl, rfl⟩
    decide
  refine ⟨fun R ok => fits_local time _ ((fits_continuous time R.val).mp ok),
    ⟨⟨links, forward⟩, no_rivals, conflict.incompatible⟩,
    ⟨⟨one, f⟩, fun a _ => a = 4, ?_, ?_⟩⟩
  · intro a b e k
    have iff4 : a = 4 ↔ b = 4 := Iff.of_eq (congrFun k 0)
    have check : ∀ a b, time a = time b → (a = 4 ↔ b = 4) → a = b := by
      unfold time
      decide
    exact check a b e iff4
  · rintro _ _ ⟨rfl, rfl⟩
    funext _
    exact propext (show (0 : Fin 5) = 4 ↔ (1 : Fin 5) = 4 by decide)

/-- Index each required equality by the smaller endpoint in the diagram.
Equality removes the difference in arrow direction. -/
def demand (i : Fin 4) (p : Fin 5 → Bool) := p i.castSucc = p i.succ

/-- Keeping all four demands is exactly preserving the diagram's links. -/
theorem joint_iff : Equivalent (joint demand) (Preserves links) := by
  intro p
  constructor
  · rintro h _ _ (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · exact h 0
    · exact (h 1).symm
    · exact h 2
    · exact (h 3).symm
  · intro h i
    have edge : links i.castSucc i.succ ∨ links i.succ i.castSucc := by
      revert i
      unfold links
      decide
    exact edge.elim (h _ _) (fun e => (h _ _ e).symm)

/-- Every link equality is indispensable against the same single-stage
background. A cut between i and i+1 yields two labels after deleting i. -/
theorem minimal : MinimalConflict (Single time) demand := by
  have cut (i : Fin 4) : RealizableUnder (Single time) (omitOne demand i) := by
    refine ⟨fun a => decide (a.val ≤ i.val), ?_, ?_⟩
    · revert i
      unfold Single time
      decide
    · intro j ne
      change decide (j.val ≤ i.val) = decide (j.val + 1 ≤ i.val)
      simp
      omega
  obtain ⟨p, s, _⟩ := cut 0
  refine ⟨⟨p, s⟩, ?_, cut⟩
  intro q single keep
  have : q 0 = q 4 := (keep 0).trans ((keep 1).trans ((keep 2).trans (keep 3)))
  exact (by decide : (0 : Fin 5) ≠ 4) (single 0 4 rfl this)

end Crossed

namespace Delayed

open DelayedSplit DelayedSplit.Stage

/-- The local delayed-split rule permits a consistent sufficiency assignment.
Give the right rival one label and all the remaining stages a second label. -/
theorem fits_unique : Fits DelayedSplit.date DelayedSplit.unique := by
  refine ⟨fun a _ => a = right, ?_, ?_⟩
  · intro a b eq same
    have iffR : a = right ↔ b = right := Iff.of_eq (congrFun same original)
    cases a <;> cases b <;> simp_all [DelayedSplit.date]
  · intro a b h
    have lt := continuous_forward DelayedSplit.date link forward a b h.1
    have early : a ≠ right := by
      rintro rfl
      cases b <;> simp [DelayedSplit.date] at lt
    have late : b ≠ right := by
      rintro rfl
      have origin : a = original := by
        cases h.1 with
        | direct e =>
          rcases e with ⟨eq, _⟩ | ⟨_, bad⟩
          · exact eq
          · cases bad
        | extend path e =>
          have before := continuous_forward DelayedSplit.date link forward _ _ path
          rcases e with ⟨rfl, _⟩ | ⟨_, bad⟩
          · simp [DelayedSplit.date] at before
          · cases bad
      subst a
      have other := h.2 left rfl
        (continuous_transitive link _ _ _ local_failure.1.1 local_failure.2.1.1)
      cases other
    funext _
    exact propext (iff_of_false early late)

/-- Exact representation strictly implies sufficiency on forward relations.
The uniqueness rule fits labels but rejects a pair forced equal by its own links. -/
theorem exact_strict :
    Strict (restrict (Forward DelayedSplit.date) (Exact DelayedSplit.date))
      (restrict (Forward DelayedSplit.date) (Fits DelayedSplit.date)) := by
  let repaired : Relation Stage := fun a b =>
    DelayedSplit.date a < DelayedSplit.date b ∧ (a = right ↔ b = right)
  have f : Forward DelayedSplit.date DelayedSplit.unique :=
    fun a b h => continuous_forward DelayedSplit.date link forward a b h.1
  refine ⟨fun _ ⟨p, s, h, _⟩ => ⟨p, s, h⟩,
    ⟨⟨DelayedSplit.unique, f⟩, fits_unique, ?_⟩,
    ⟨⟨repaired, fun _ _ h => h.1⟩, fun a _ => a = right, ?_, ?_, ?_⟩⟩
  · rintro ⟨p, _, h, complete⟩
    exact no_identity_representation p fun a b lt => ⟨h a b, complete a b lt⟩
  · intro a b eq same
    have iffR : a = right ↔ b = right := Iff.of_eq (congrFun same original)
    cases a <;> cases b <;> simp_all [DelayedSplit.date]
  · exact fun _ _ h => funext fun _ => propext h.2
  · exact fun _ _ lt eq => ⟨lt, Iff.of_eq (congrFun eq original)⟩

end Delayed

namespace Skipped

/-- Three stages occupy three distinct dates. -/
def time (x : Fin 3) := x.val

/-- The first stage connects to both later stages, which have no link between them. -/
def fork : Relation (Fin 3) := fun a b => a = 0 ∧ b ≠ 0

/-- The fork forces identification of stages one and two without continuity from one to two.
Single-stage sufficiency holds because there are no distinct coevals. -/
theorem incomplete :
    Separates (restrict (Forward time) (Fits time))
      (restrict (Forward time) (fun R => Exact time (Continuous R))) := by
  have f : Forward time fork := by
    unfold Forward time fork
    decide
  refine ⟨⟨fork, f⟩, ⟨fun _ _ => True, fun _ _ h _ => Fin.ext h, fun _ _ _ => rfl⟩, ?_⟩
  rintro ⟨p, _, h, complete⟩
  have first := h 0 1 (.direct ⟨rfl, by decide⟩)
  have second := h 0 2 (.direct ⟨rfl, by decide⟩)
  have reach := complete 1 2 (by decide) (first.symm.trans second)
  have trans : Frame.Transitive fork := by
    unfold Frame.Transitive fork
    decide
  have edge : fork 1 2 := ((direct_iff_transitive fork).mpr trans (1, 2)).mpr reach
  exact (by decide : (1 : Fin 3) ≠ 0) edge.1

/-- Merely forward links do not support the equivalence in adjacent_fits.
The full strict time order witnesses the stronger requirement. -/
theorem strict :
    Strict (restrict (Forward time) (fun R => Exact time (Continuous R)))
      (restrict (Forward time) (Fits time)) := by
  refine ⟨?_, incomplete, ?_⟩
  · rintro R ⟨p, s, h, _⟩
    exact (fits_continuous time R.val).mpr ⟨p, s, h⟩
  · exact ⟨⟨fun a b => time a < time b, fun _ _ h => h⟩,
      fun _ _ => True, fun _ _ h _ => Fin.ext h, fun _ _ _ => rfl,
      fun _ _ lt _ => .direct lt⟩

end Skipped

/-- In a forward graph with both local bans, inconsistent identification
requires at least four distinct stages. Two coeval stages forced equal must
each have a neighbor and cannot have a common neighbor. -/
theorem four_needed (f : Forward date C) (ok : Local date C) (bad : ¬ Fits date C) :
    ∃ x y a b : S, date x = date y ∧ x ≠ y ∧ a ≠ x ∧ a ≠ y ∧ b ≠ x ∧ b ≠ y ∧ a ≠ b := by
  have collision : ∃ x y, date x = date y ∧ x ≠ y ∧ Walk C x y := by
    apply Classical.byContradiction
    intro no
    apply bad
    apply (fits_iff date C).mpr
    intro x y eq w
    exact Classical.byContradiction fun ne => no ⟨x, y, eq, ne, w⟩
  have neighbor {u v : S} (ne : u ≠ v) (w : Walk C u v) : ∃ t, C t v ∨ C v t := by
    cases w with
    | start => exact (ne rfl).elim
    | forth _ edge => exact ⟨_, .inl edge⟩
    | back _ edge => exact ⟨_, .inr edge⟩
  obtain ⟨x, y, eq, ne, w⟩ := collision
  obtain ⟨a, ha⟩ := neighbor ne.symm (walk_iff.mpr (walk_iff.mp w).symm)
  obtain ⟨b, hb⟩ := neighbor ne w
  have diff {s t : S} (h : C s t ∨ C t s) : date s ≠ date t := by
    rcases h with e | e
    · exact Nat.ne_of_lt (f _ _ e)
    · exact (Nat.ne_of_lt (f _ _ e)).symm
  refine ⟨x, y, a, b, eq, ne, fun e => diff ha (congrArg date e),
    fun e => diff ha ((congrArg date e).trans eq.symm),
    fun e => diff hb ((congrArg date e).trans eq), fun e => diff hb (congrArg date e), ?_⟩
  rintro rfl
  rcases ha with ax | xa <;> rcases hb with ay | ya
  · exact ok.1 ⟨a, x, y, f _ _ ax, eq, ne, ax, ay⟩
  · exact (Nat.ne_of_lt (Nat.lt_trans (f _ _ ya) (f _ _ ax))) eq.symm
  · exact (Nat.ne_of_lt (Nat.lt_trans (f _ _ xa) (f _ _ ay))) eq
  · exact ok.2 ⟨x, y, a, f _ _ xa, eq, ne, xa, ya⟩

namespace SmallCrossed

/-- Stages one and two occur between the initial and final dates. -/
def time (i : Fin 4) := if i = 0 then 0 else if i = 3 then 2 else 1

/-- The graph 1 ← 0 → 3 ← 2 discovered by enumerating forward graphs. -/
def links : Relation (Fin 4) := fun i j =>
  (i = 0 ∧ (j = 1 ∨ j = 3)) ∨ (i = 2 ∧ j = 3)

/-- All three arrows point to a later date. The middle arrow skips a date. -/
theorem forward : Forward time links := by
  unfold Forward time links
  decide

/-- Both direct and continuous links pass both rivalry tests. -/
theorem no_rivals : Local time links ∧ Local time (Continuous links) := by
  have ht : Frame.Transitive links := by
    unfold Frame.Transitive links
    decide
  have eq : Continuous links = links := by
    funext a b
    exact propext ((direct_iff_transitive links).mpr ht (a, b)).symm
  rw [eq, and_self]
  unfold Local Fission Merger links time
  constructor <;> decide

/-- Preserving the three links identifies both middle stages, meeting the
lower bound for a forward graph that passes both local bans. -/
theorem conflict : Conflict (Single (L := Fin 4 → Prop) time) (Preserves links) := by
  apply (conflict_iff time links).mpr
  intro h
  have w : Walk links 1 2 :=
    .back (.forth (.back .start (.inl ⟨rfl, .inl rfl⟩)) (.inl ⟨rfl, .inr rfl⟩))
      (.inr ⟨rfl, rfl⟩)
  exact (by decide : (1 : Fin 4) ≠ 2) (h 1 2 rfl w)

end SmallCrossed

end PhilLib.PersonalIdentity.FissionScope
