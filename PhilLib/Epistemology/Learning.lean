import PhilLib.Epistemology.PublicAnnouncement

/-!
# Knowing that and finding out whether

A sentence is evaluated again after a truthful restriction. Quantification
over all factual announcements includes singletons. This is a semantic
variant of the language-based account of van Ditmarsch, van der Hoek and Iliev.
-/

namespace PhilLib.PublicAnnouncement
open Comparison
variable {W : Type}

/-- Wherever true initially, the content can become known as true. -/
def LearnThat (R : Relation W) (P : Sentence W) :=
  ∀ w, P R w → ∃ p : Intension W, p w ∧ knows P (restrict R p) w

/-- Some factual announcement settles the new truth value for the agent.
No demand is made that the truth value survive the update. -/
def LearnWhether (R : Relation W) (P : Sentence W) :=
  ∀ w, ∃ p : Intension W, p w ∧
    (knows P (restrict R p) w ∨ Box (restrict R p) (fun v => ¬ P (restrict R p) v) w)

/-- The actual truth set is among the allowed factual restrictions. -/
theorem success_learns {R : Relation W} (h : Frame.Reflexive R) :
    Implies (Successful R) (LearnThat R) :=
  fun P a w b => ⟨P R,b,(successful_iff_learned h P).mp a w b⟩

/-- After the singleton announcement all remaining alternatives are the
actual point. The post-update verdict can go either way. -/
theorem settles (R : Relation W) (P : Sentence W) : LearnWhether R P := by
  intro w
  let p : Intension W := fun v => v = w
  refine ⟨p,rfl,?_⟩
  by_cases e : P (restrict R p) w
  · exact .inl fun v a => (show v = w from a.2.2).symm ▸ e
  · exact .inr fun v a => (show v = w from a.2.2).symm ▸ e

/-- No truthful restriction makes a Moore sentence known at a surviving
reflexive point. Thus learnability and success coincide for this fragment. -/
theorem moore_learn_iff {R : Relation W} (h : Frame.Reflexive R) :
    Equivalent (fun p => LearnThat R (moore p)) (fun p => Successful R (moore p)) := by
  intro p
  refine ⟨?_,success_learns h _⟩
  intro learn w a
  obtain ⟨q,b,k⟩ := learn w a
  exact ((k w ⟨h w,b,b⟩).2 fun v e => (k v e).1).elim

/-- A Moore sentence suffices to separate the two readings on an S5 frame. -/
theorem whether_strict :
    Strict (LearnThat TwoWorlds.indistinguishable) (LearnWhether TwoWorlds.indistinguishable) := by
  have h : Frame.Reflexive TwoWorlds.indistinguishable := fun _ => trivial
  exact ⟨fun P _ => settles _ P,
    ⟨moore TwoWorlds.heads,settles _ _,fun a =>
      TwoWorlds.moore_countermodel.2 ((moore_learn_iff h _).mp a)⟩,
    fact TwoWorlds.heads,fun w a => ⟨TwoWorlds.heads,a,learn_fact _ _ w a⟩⟩

/-- Over the full predicate space, universal learning-that and static
knowability have the same collapse condition. In the reverse direction
a vacuous announcement leaves the original relation unchanged. -/
theorem dynamic_static_iff {M : Relation W} (hm : Frame.Reflexive M) :
    Equivalent (fun R : {S : Relation W // Frame.Reflexive S} => ∀ P, LearnThat R.val P)
      (fun R => Epistemology.Knowable M (Box R.val)) := by
  intro R
  constructor
  · intro h
    exact (knowability_iff_moore_success hm R).mpr fun p =>
      (moore_learn_iff R.property p).mp (h _)
  · intro h P w b
    refine ⟨fun _ => True,trivial,?_⟩
    have e : restrict R.val (fun _ => True) = R.val := by
      funext x y
      simp [restrict]
    rw [e]
    exact (Epistemology.knowable_iff_omniscient (Epistemology.of_reflexive R.property) hm).mp
      h (P R.val) w b

end PhilLib.PublicAnnouncement

namespace PhilLib.Epistemology
open Comparison
variable {W : Type}

/-- There is an unknown truth at the evaluation point. -/
def Ignorance (K : Operator W) (w : W) := ∃ p : Intension W, p w ∧ ¬ K p w

/-- Some current truth cannot be known at any accessible point. -/
def UnknowableTruth (M : Relation W) (K : Operator W) (w : W) :=
  ∃ p : Intension W, p w ∧ ¬ Diamond M (K p) w

/-- The existential form of the Church–Fitch argument needs no classical
step or frame condition. The new witness can differ from the old one. -/
theorem ignorance_implies_unknowable (M : Relation W) {K : Operator W}
    (h : FactiveConjunctive K) : Implies (Ignorance K) (UnknowableTruth M K) := by
  rintro w ⟨p,a,b⟩
  refine ⟨fun v => p v ∧ ¬ K p v,⟨a,b⟩,?_⟩
  rintro ⟨v,_,k⟩
  exact moore_unknowable h p v k

/-- Reflexivity is precisely the condition for the reverse implication
uniformly across factive, conjunction-eliminating knowledge operators.
The identity operator and a singleton content test necessity. -/
theorem ignorance_iff_reflexive :
    Equivalent (fun M : Relation W => ∀ K, FactiveConjunctive K →
      Equivalent (Ignorance K) (UnknowableTruth M K)) Frame.Reflexive := by
  intro M
  constructor
  · intro h w
    apply Classical.byContradiction
    intro no
    have k : FactiveConjunctive (W := W) id :=
      ⟨fun _ _ a => a,fun _ _ _ a => a⟩
    have u : UnknowableTruth M id w := by
      refine ⟨fun v => v = w,rfl,?_⟩
      rintro ⟨v,a,e⟩
      exact no ((show v = w from e) ▸ a)
    obtain ⟨_,a,b⟩ := (h id k w).mpr u
    exact b a
  · intro h K k w
    refine ⟨ignorance_implies_unknowable M k w,?_⟩
    rintro ⟨p,a,b⟩
    exact ⟨p,a,fun c => b ⟨w,h w,c⟩⟩

/-- A world represents a complete history. Content is evaluated at a
history. A particular agent can know that content on a particular date. -/
structure Record (A T W : Type) where
  atDate : A → T → Operator W
  sound : ∀ a t, FactiveConjunctive (atDate a t)

variable {A T : Type}

/-- At least one person at some time knows the proposition. -/
def ever (k : Record A T W) : Operator W :=
  fun p w => ∃ a t, k.atDate a t p w

/-- Elimination of conjunction uses the same person and date for both
conjuncts. Aggregation need not preserve conjunction introduction. -/
theorem ever_sound (k : Record A T W) : FactiveConjunctive (ever k) := by
  constructor
  · rintro p w ⟨a,t,h⟩
    exact (k.sound a t).factive p w h
  · rintro p q w ⟨a,t,h⟩
    obtain ⟨b,c⟩ := (k.sound a t).split p q w h
    exact ⟨⟨a,t,b⟩,⟨a,t,c⟩⟩

/-- One truth must escape all opportunities for knowledge at the actual
history. The conclusion supplies a truth unknown throughout every
possible history, with the same quantification over agents and dates. -/
theorem fitch_histories (M : Relation W) (k : Record A T W) :
    Implies (fun w => ∃ p : Intension W, p w ∧ ∀ a t, ¬ k.atDate a t p w)
      (fun w => ∃ p : Intension W, p w ∧ ∀ v, M w v → ∀ a t, ¬ k.atDate a t p v) := by
  rintro w ⟨p,b,n⟩
  have g : Ignorance (ever k) w := ⟨p,b,fun ⟨a,t,h⟩ => n a t h⟩
  obtain ⟨q,c,u⟩ := ignorance_implies_unknowable M (ever_sound k) w g
  exact ⟨q,c,fun v e a t h => u ⟨v,e,a,t,h⟩⟩

/-- At the second date an observer may have learned which history obtains. -/
def later (learns : Bool) : Record Unit Bool Bool where
  atDate := fun _ t => if t && learns then id else Box (fun _ _ => True)
  sound := by
    intro _ t
    split
    · exact ⟨fun _ _ h => h,fun _ _ _ h => h⟩
    · exact of_reflexive (fun _ => trivial)

/-- Ignorance across the whole record implies ignorance now. Subsequent
learning blocks the converse even with just one person. -/
theorem dated_strict :
    Strict (fun k : Record Unit Bool Bool => Ignorance (ever k) true)
      (fun k => Ignorance (k.atDate () false) true) := by
  constructor
  · rintro k ⟨p,b,n⟩
    exact ⟨p,b,fun h => n ⟨(),false,h⟩⟩
  · refine ⟨later true,⟨fun b => b = true,rfl,fun h => Bool.false_ne_true (h false trivial)⟩,?_⟩
    rintro ⟨p,b,n⟩
    exact n ⟨(),true,b⟩
  · refine ⟨later false,fun b => b = true,rfl,?_⟩
    rintro ⟨_,t,h⟩
    cases t <;> exact Bool.false_ne_true (h false trivial)

end PhilLib.Epistemology
