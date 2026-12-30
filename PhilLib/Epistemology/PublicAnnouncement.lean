import PhilLib.Epistemology.BeliefRevision
import PhilLib.Epistemology.KnowledgeBelief

/-!
# Truthful public announcements

The new relation keeps edges whose endpoints survive. The carrier stays fixed,
and postconditions are evaluated at surviving worlds. Sentences can depend on
accessibility, so their truth must be reevaluated after an announcement.
-/

namespace PhilLib.PublicAnnouncement

open Comparison

variable {W : Type}

/-- An announcement-sensitive proposition evaluated relative to an accessibility relation. -/
abbrev Sentence (W : Type) := Relation W → Intension W

/-- Keep only edges between worlds satisfying the announced proposition. -/
def restrict (R : Relation W) (p : Intension W) : Relation W :=
  fun w v => R w v ∧ p w ∧ p v

/-- A sentence whose truth does not depend on the current accessibility relation. -/
def fact (p : Intension W) : Sentence W := fun _ => p
/-- Knowledge of a sentence evaluated using the current alternatives. -/
def knows (P : Sentence W) : Sentence W := fun R => Box R (P R)

/-- The box reading makes unavailable announcements vacuously true. -/
def after (P Q : Sentence W) : Sentence W :=
  fun R w => P R w → Q (restrict R (P R)) w

/-- The content remains true on its own truthful announcement. -/
def Successful (R : Relation W) (P : Sentence W) := Valid (after P P R)

/-- The content remains true after any truthful factual announcement. -/
def Persistent (R : Relation W) (P : Sentence W) :=
  ∀ p : Intension W, Entails (P R) (after (fact p) P R)

/-- Every surviving world retains an alternative after any truthful announcement. -/
def PreservesSeriality (R : Relation W) :=
  ∀ p w, p w → ∃ v, restrict R p w v

/-- Requiring consistency after every truthful announcement forces reflexivity.
An announcement that singles out the actual world suffices for the converse test. -/
theorem seriality_iff_reflexive :
    Equivalent (PreservesSeriality (W := W)) Frame.Reflexive := by
  intro R
  constructor
  · intro h w
    obtain ⟨v, hv, _, e⟩ := h (fun u => u = w) w rfl
    exact e ▸ hv
  · exact fun h _ w hp => ⟨w, h w, hp, hp⟩

/-- A KD45 belief frame retains consistency after every truthful announcement
exactly when it is already an S5 frame. -/
theorem stable_kd45_iff_s5 :
    Equivalent (fun R : Relation W => Epistemology.KD45 R ∧ PreservesSeriality R)
      Frame.S5 := by
  intro R
  exact (and_congr Iff.rfl ((seriality_iff_reflexive R).trans (Frame.t_iff R).symm)).trans
    (Epistemology.s5_iff_factive_kd45 R).symm

/-- Initial consistency and introspection alone cannot ensure consistency after
all announcements. Revealing the false-labeled world eliminates the agent's only option. -/
theorem kd45_unstable :
    Separates (Epistemology.KD45 (W := Bool)) PreservesSeriality := by
  refine ⟨Epistemology.biased, Epistemology.biased_kd45.1, ?_⟩
  intro hs
  exact Epistemology.biased_kd45.2
    ((Frame.t_iff _).mpr ((seriality_iff_reflexive _).mp hs))

/-- The public announcement reduction law for knowledge. The right-hand side
tests the postcondition only at alternatives where the announcement is executable. -/
theorem reduction (R : Relation W) (P Q : Sentence W) :
    Equivalent (after P (knows Q) R)
      (fun w => P R w → Box R (after P Q R) w) := by
  intro w
  exact ⟨fun h hp v hv hq => h hp v ⟨hv, hp, hq⟩,
    fun h hp v hv => h hp v hv.1 hv.2.2⟩

/-- Two successive announcements reduce to one. The second precondition must
be evaluated in the relation produced by the first announcement. -/
theorem composition (R : Relation W) (P Q F : Sentence W) :
    Equivalent (after P (after Q F) R)
      (after (fun S w => P S w ∧ Q (restrict S (P S)) w) F R) := by
  let T := restrict R (P R)
  have edges : restrict T (Q T) = restrict R (fun w => P R w ∧ Q T w) := by
    funext w v
    apply propext
    exact ⟨fun h => ⟨h.1.1, ⟨h.1.2.1, h.2.1⟩, h.1.2.2, h.2.2⟩,
      fun h => ⟨⟨h.1, h.2.1.1, h.2.2.1⟩, h.2.1.2, h.2.2.2⟩⟩
  intro w
  change (P R w → Q T w → F (restrict T (Q T)) w) ↔
    (P R w ∧ Q T w → F (restrict R (fun v => P R v ∧ Q T v)) w)
  rw [edges]
  exact ⟨fun h x => h x.1 x.2, fun h p q => h ⟨p, q⟩⟩

/-- Announcing a true fact makes the fact known. -/
theorem learn_fact (R : Relation W) (p : Intension W) :
    Valid (after (fact p) (knows (fact p)) R) :=
  fun _ _ _ h => h.2.2

/-- When the current alternatives are the prior minima, a truthful announcement
on a reflexive frame gives exactly the states selected by ranked revision. -/
theorem announcement_revision {R : Relation W} (hr : Frame.Reflexive R)
    (rank : W → W → Nat) (w : W)
    (prior : Equivalent (R w) (BeliefRevision.prior rank w))
    (p : Intension W) (hp : p w) :
    Equivalent (restrict R p w) (BeliefRevision.revise rank w p) := by
  have vac := BeliefRevision.vacuity rank w p ⟨w, (prior w).mp (hr w), hp⟩
  intro v
  exact Iff.trans
    ⟨fun h => ⟨(prior v).mp h.1, h.2.2⟩, fun h => ⟨(prior v).mpr h.1, hp, h.2⟩⟩ (vac v)

/-- Persistence under arbitrary truthful restrictions implies success under
the special restriction to the current truth set of the sentence itself. -/
theorem persistent_implies_successful (R : Relation W) :
    Implies (Persistent R) (Successful R) :=
  fun P h w hp => h (P R) w hp hp

/-- On reflexive frames self-announcement preserves a sentence exactly when
its announcement makes its reevaluated content known. -/
theorem successful_iff_learned {R : Relation W} (hr : Frame.Reflexive R) :
    Equivalent (Successful R) (fun P => Valid (after P (knows P) R)) := by
  intro P
  exact ⟨fun h _ _ v hv => h v hv.2.2, fun h w hp => h w hp w ⟨hr w, hp, hp⟩⟩

/-- The single-agent Moore sentence asserts a fact and ignorance of that fact. -/
def moore (p : Intension W) : Sentence W := fun R w => p w ∧ ¬ Box R p w

/-- Announcing a Moore sentence makes its factual component known, destroying
the ignorance it asserted. This does not require reflexivity. -/
theorem moore_self_refuting (R : Relation W) (p : Intension W) :
    Valid (after (moore p) (fun S v => ¬ moore p S v) R) :=
  fun _ _ h => h.2 fun _ edge => edge.2.2.1

/-- A Moore sentence is successful exactly when no world initially satisfies it. -/
theorem moore_success_iff (R : Relation W) :
    Equivalent (fun p => Successful R (moore p)) (fun p => Entails p (Box R p)) := by
  intro p
  constructor
  · intro h w hp
    apply Classical.byContradiction
    intro hn
    exact moore_self_refuting R p w ⟨hp, hn⟩ (h w ⟨hp, hn⟩)
  · exact fun h w hw => False.elim (hw.2 (h w hw.1))

/-- Requiring every Moore sentence to be successful is equivalent to excluding
all edges between distinct worlds, with dead ends allowed. -/
theorem universal_moore_iff_collapse :
    Equivalent (fun R : Relation W => ∀ p, Successful R (moore p))
      (fun R => ∀ w v, R w v → v = w) := by
  intro R
  refine Iff.trans ?_ (Frame.collapse_iff R)
  exact ⟨fun h p => (moore_success_iff R p).mp (h p),
    fun h p => (moore_success_iff R p).mpr (h p)⟩

/-- On reflexive frames, static universal knowability and success for all Moore
announcements impose the same condition on epistemic alternatives. -/
theorem knowability_iff_moore_success {M : Relation W} (hm : Frame.Reflexive M) :
    Equivalent (fun R : {S : Relation W // Frame.Reflexive S} =>
      Epistemology.Knowable M (Box R.val))
      (fun R => ∀ p, Successful R.val (moore p)) := by
  intro R
  refine (Epistemology.knowable_iff_identity hm R.property).trans
    (Iff.trans ?_ (universal_moore_iff_collapse R.val).symm)
  exact ⟨fun h w v => (h w v).mp,
    fun h w v => ⟨h w v, fun e => e.symm ▸ R.property w⟩⟩

namespace TwoWorlds

/-- The agent considers both coin outcomes possible everywhere. -/
def indistinguishable : Relation Bool := fun _ _ => True
/-- The coin shows heads in the true-labeled world. -/
def heads : Intension Bool := fun v => v = true
/-- The agent does not know that the coin shows heads. -/
def ignorant : Sentence Bool := fun R v => ¬ Box R heads v

/-- The observer cannot initially distinguish the two outcomes even on an S5 frame. -/
theorem initial_s5 : Frame.S5 indistinguishable :=
  ⟨⟨fun _ => trivial, fun _ _ _ _ _ => trivial⟩, fun _ _ _ => trivial⟩

/-- At heads the Moore announcement is executable and becomes false on execution. -/
theorem moore_countermodel :
    moore heads indistinguishable true ∧ ¬ Successful indistinguishable (moore heads) := by
  have h : moore heads indistinguishable true :=
    ⟨rfl, fun hk => Bool.false_ne_true (hk false trivial)⟩
  exact ⟨h, fun hs => moore_self_refuting _ _ _ h (hs true h)⟩

/-- Announcing ignorance preserves it here, but announcing heads removes it.
Thus arbitrary persistence strictly implies self-announcement success. -/
theorem persistence_strict :
    Strict (Persistent indistinguishable) (Successful indistinguishable) := by
  have unknown (w : Bool) : ignorant indistinguishable w :=
    fun h => Bool.false_ne_true (h false trivial)
  refine ⟨persistent_implies_successful _, ⟨ignorant, ?_, ?_⟩,
    ⟨fact heads, fun _ _ h _ => h⟩⟩
  · intro w hw hk
    exact Bool.false_ne_true (hk false ⟨trivial, hw, unknown false⟩)
  · intro h
    exact h heads true (unknown true) rfl (learn_fact indistinguishable heads true rfl)

end TwoWorlds
end PhilLib.PublicAnnouncement
