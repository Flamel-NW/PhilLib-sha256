import PhilLib.Logic.Counterfactual

/-!
# Truth tracking and epistemic closure

This four-world variant of Dretske's zoo fixes the method of observation and varies the safety radius.
The ranking, striped horse, and specific four-condition analysis are modeling choices.
-/

namespace PhilLib.Tracking

open Counterfactual

variable {W : Type}

/-- At world `w`, the observer believes the situation is as it is at `seen w`. -/
structure Model (W : Type) where
  actual : W
  rank : W → W → Nat
  seen : W → W

/-- Belief is truth at the world presented by the observation method. -/
def Believes (m : Model W) (w : W) (p : Intension W) : Prop := p (m.seen w)

/-- The subject does not believe p in any of the closest worlds where p is false. -/
def Sensitive (m : Model W) (p : Intension W) : Prop :=
  Would (closest m.rank) (fun v => ¬ p v) (fun w => ¬ Believes m w p) m.actual

/-- The subject still believes p in all the closest worlds where it holds. -/
def Adherent (m : Model W) (p : Intension W) : Prop :=
  Would (closest m.rank) p (fun w => Believes m w p) m.actual

/-- Truth and belief at actuality together with sensitivity and adherence. -/
def Tracks (m : Model W) (p : Intension W) : Prop :=
  p m.actual ∧ Believes m m.actual p ∧ Sensitive m p ∧ Adherent m p

/-- Within radius r, the subject never falsely believes p. -/
def Safe (m : Model W) (r : Nat) (p : Intension W) : Prop :=
  ∀ w, m.rank m.actual w ≤ r → Believes m w p → p w

/-- Tracking is closed under modus ponens at the actual world. -/
def MPClosed (m : Model W) : Prop :=
  ∀ p q : Intension W, Tracks m p → Tracks m (fun w => p w → q w) → Tracks m q

/-- Belief under a fixed method of observation is closed under modus ponens. -/
theorem belief_mp {m : Model W} {w : W} {p q : Intension W}
    (hp : Believes m w p) (hpq : Believes m w (fun v => p v → q v)) :
    Believes m w q := hpq hp

/-- Valid propositions have no counterexample worlds, making sensitivity vacuously true. -/
theorem tracks_of_valid (m : Model W) {p : Intension W} (h : Valid p) : Tracks m p :=
  ⟨h m.actual, h (m.seen m.actual), fun w hw => False.elim (hw.1 (h w)),
   fun w _ => h (m.seen w)⟩

/-- Increasing the radius strengthens the safety requirement. -/
theorem safe_antitone {m : Model W} {p : Intension W} {r s : Nat}
    (hrs : r ≤ s) (hs : Safe m s p) : Safe m r p :=
  fun w hw => hs w (Nat.le_trans hw hrs)

/-- A safe neighborhood containing one counterexample contains every closest counterexample. -/
theorem sensitive_of_safe (m : Model W) (p : Intension W) (u : W)
    (hu : ¬ p u) (hs : Safe m (m.rank m.actual u) p) : Sensitive m p :=
  fun w hw hb => hw.1 (hs w (hw.2 u hu) hb)

namespace Zoo

/-- Four situations distinguished by species and possible disguises. -/
inductive World where
  | zebra | ordinaryMule | stripedHorse | paintedMule
  deriving DecidableEq

/-- The observer recognizes an ordinary mule but misidentifies both disguises. Only the zebra-centered ranking matters. -/
def scene : Model World where
  actual := .zebra
  rank _ w := match w with
    | .zebra => 0
    | .ordinaryMule => 1
    | .stripedHorse => 2
    | .paintedMule => 3
  seen
    | .ordinaryMule => .ordinaryMule
    | _ => .zebra

/-- Only the genuine zebra satisfies the species claim. -/
def isZebra : Intension World := fun w => w = .zebra
/-- The animal is not the disguised mule. -/
def notPaintedMule : Intension World := fun w => w ≠ .paintedMule

/-- Being a zebra entails being something other than a painted mule. -/
theorem zebra_entails : Entails isZebra notPaintedMule := by
  intro w hw
  change w = .zebra at hw
  subst w
  simp [notPaintedMule]

/-- The observer distinguishes zebras from ordinary mules within radius one. -/
theorem zebra_safe_one : Safe scene 1 isZebra := by
  intro w
  cases w <;> simp [scene, Believes, isZebra]

/-- The zebra proposition satisfies all four tracking conditions. -/
theorem zebra_tracks : Tracks scene isZebra := by
  refine ⟨rfl, rfl, ?_, ?_⟩
  · exact sensitive_of_safe scene isZebra .ordinaryMule (by simp [isZebra]) zebra_safe_one
  · intro w hw
    have h : w = .zebra := hw.1
    subst w
    rfl

/-- Being a zebra rules out being a painted mule in every world. This implication passes the tracking test. -/
theorem implication_tracks : Tracks scene (fun w => isZebra w → notPaintedMule w) :=
  tracks_of_valid scene zebra_entails

/-- The observer believes the conclusion even though tracking fails. -/
theorem conclusion_believed : Believes scene scene.actual notPaintedMule :=
  belief_mp (m := scene) (w := scene.actual) (p := isZebra) (q := notPaintedMule)
    zebra_tracks.2.1 implication_tracks.2.1

/-- In the closest painted-mule world, the observer still thinks the animal is a zebra. -/
theorem conclusion_not_sensitive : ¬ Sensitive scene notPaintedMule := by
  intro h
  apply h .paintedMule
  · refine ⟨fun hn => hn rfl, ?_⟩
    intro w hw
    have heq : w = .paintedMule := by simpa [notPaintedMule] using hw
    subst w
    exact Nat.le_refl _
  · simp [Believes, scene, notPaintedMule]

/-- The conclusion fails the sensitivity condition for tracking. -/
theorem conclusion_not_tracked : ¬ Tracks scene notPaintedMule :=
  fun h => conclusion_not_sensitive h.2.2.1

/-- Belief preserves modus ponens while tracking fails closure. Only the actual world has rank zero,
so actual true beliefs automatically satisfy adherence here. The implication is valid throughout. -/
theorem closure_fails : ¬ MPClosed scene :=
  fun h => conclusion_not_tracked
    (h isZebra notPaintedMule zebra_tracks implication_tracks)

/-- At radius two, a striped horse can be mistaken for a zebra. -/
theorem zebra_not_safe_two : ¬ Safe scene 2 isZebra := by
  intro h
  have hf : World.stripedHorse = .zebra := h .stripedHorse (Nat.le_refl _) rfl
  cases hf

/-- Radius two excludes the painted mule, so the weaker conclusion remains safe. -/
theorem conclusion_safe_two : Safe scene 2 notPaintedMule := by
  intro w
  cases w <;> simp [scene, Believes, notPaintedMule]

/-- Neither condition entails the other, even with the same observation method, ranking, and radius. -/
theorem sensitivity_safety_separation :
    (Sensitive scene isZebra ∧ ¬ Safe scene 2 isZebra) ∧
    (Safe scene 2 notPaintedMule ∧ ¬ Sensitive scene notPaintedMule) :=
  ⟨⟨zebra_tracks.2.2.1, zebra_not_safe_two⟩,
    ⟨conclusion_safe_two, conclusion_not_sensitive⟩⟩

end Zoo
end PhilLib.Tracking
