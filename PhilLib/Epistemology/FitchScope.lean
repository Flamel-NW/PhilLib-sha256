import PhilLib.Epistemology.Learning

/-!
# One truth missed by everyone, or one for each observer?

Fitch (1963), pp. 138–139, Theorems 4 and 5 use different scopes.
Here the quantifiers can be exchanged for ignorance at a fixed history
if the vocabulary contains a sufficiently informative proposition.
This depends on extensional contents.
-/

namespace PhilLib.Epistemology.FitchScope
open Comparison
variable {A T W : Type}

/-- A single admitted truth is unknown to everyone throughout the record. -/
def CommonGap (P : Intension W → Prop) (w : W) (k : Record A T W) :=
  ∃ p, P p ∧ p w ∧ ¬ ever k p w

/-- Each observer on each occasion misses some admitted truth. -/
def SeparateGaps (P : Intension W → Prop) (w : W) (k : Record A T W) :=
  ∀ a t, ∃ p, P p ∧ p w ∧ ¬ k.atDate a t p w

/-- A single witness always supplies witnesses for the separate demands. -/
theorem distribute (P : Intension W → Prop) (w : W) :
    Implies (CommonGap (A := A) (T := T) P w) (SeparateGaps P w) :=
  fun _ ⟨p,h,b,n⟩ a t => ⟨p,h,b,fun u => n ⟨a,t,u⟩⟩

/-- For extensional propositions, elimination of conjunction already gives
closure under weakening of content. No closure under introduction is assumed. -/
theorem weaken {K : Operator W} (h : FactiveConjunctive K) {p q : Intension W}
    (e : Entails p q) : Implies (K p) (K q) := by
  have same : p = (fun v => p v ∧ q v) :=
    funext fun v => propext ⟨fun a => ⟨a,e v a⟩, And.left⟩
  exact fun w a => (h.split p q w (congrArg (fun r => K r w) same ▸ a)).2

/-- A strongest admitted truth at w is missed by every observer who misses
any admitted truth. The strongest truth may depend on the history. -/
theorem strongest_iff (P : Intension W → Prop) (w : W)
    (strongest : ∃ p, P p ∧ p w ∧ ∀ q, P q → q w → Entails p q) :
    Equivalent (CommonGap (A := A) (T := T) P w) (SeparateGaps P w) := by
  refine fun k => ⟨distribute P w k,fun gaps => ?_⟩
  obtain ⟨p,h,b,e⟩ := strongest
  refine ⟨p,h,b,?_⟩
  rintro ⟨a,t,u⟩
  obtain ⟨q,f,c,n⟩ := gaps a t
  exact n (weaken (k.sound a t) (e q f c) w u)

/-- Full quantification admits the singleton history. -/
theorem full_iff (w : W) :
    Equivalent (fun k : Record A T W => Ignorance (ever k) w)
      (fun k => ∀ a t, Ignorance (k.atDate a t) w) := by
  have h := strongest_iff (A := A) (T := T) (fun _ => True) w
    ⟨fun v => v = w,trivial,rfl,by rintro q _ b _ rfl; exact b⟩
  intro k
  simpa only [CommonGap,SeparateGaps,true_and,Ignorance] using h k

/-- With the full vocabulary, separate instances of ignorance already
supply the premise for the all-person, all-date inference. -/
theorem separate_fitch (M : Relation W) (k : Record A T W) :
    Implies (fun w => ∀ a t, Ignorance (k.atDate a t) w)
      (UnknowableTruth M (ever k)) :=
  fun w g => ignorance_implies_unknowable M (ever_sound k) w ((full_iff w k).mpr g)

/-- The only admitted propositions report the first or the second bit. -/
def Bits (p : Intension (Bool × Bool)) :=
  p = (fun v => v.1 = true) ∨ p = (fun v => v.2 = true)

/-- With sensors enabled, each observer sees a different coordinate.
Otherwise neither observer distinguishes any histories. -/
def sensors (enabled : Prop) : Record Bool Unit (Bool × Bool) where
  atDate a _ := Box (fun v u => enabled → (if a then v.1 else v.2) =
    (if a then u.1 else u.2))
  sound _ _ := of_reflexive (fun _ _ => rfl)

/-- Each observer misses a bit. Together they cover both admitted truths
with sensors enabled, but nobody knows either bit when disabled. -/
theorem bits_strict :
    Strict (CommonGap (A := Bool) (T := Unit) Bits (true,true))
      (SeparateGaps Bits (true,true)) := by
  refine ⟨distribute _ _,⟨sensors True,?_,?_⟩,sensors False,?_⟩
  · rintro (_ | _) _
    · exact ⟨_,.inl rfl,rfl,fun h => Bool.false_ne_true (h (false,true) (fun _ => rfl))⟩
    · exact ⟨_,.inr rfl,rfl,fun h => Bool.false_ne_true (h (true,false) (fun _ => rfl))⟩
  · rintro ⟨_,(rfl | rfl),_,n⟩
    · exact n ⟨true,(),fun _ e => (e trivial).symm⟩
    · exact n ⟨false,(),fun _ e => (e trivial).symm⟩
  · refine ⟨_,.inl rfl,rfl,?_⟩
    rintro ⟨_,_,h⟩
    exact Bool.false_ne_true (h (false,true) False.elim)

end PhilLib.Epistemology.FitchScope
