import PhilLib.Logic.Comparison

/-! # Plans and intentional descriptions of a completed action -/

namespace PhilLib.Intention

open Comparison

variable {D : Type}

/-- All descriptions in D apply to the realized episode. An adopted means
can itself be the end of a subordinate plan. -/
structure Plan (D : Type) where
  aim : D → Prop
  meansTo : D → D → Prop
  foreseen : D → Prop

/-- The least closure of ends under the selected means relation. -/
inductive Intended (p : Plan D) : D → Prop where
  | goal (d) : p.aim d → Intended p d
  | means {d e} : p.meansTo d e → Intended p e → Intended p d

/-- Any attribute of the ends inherited by adopted means holds throughout the plan. -/
theorem least (p : Plan D) (q : D → Prop) (goals : Implies p.aim q)
    (step : ∀ d e, p.meansTo d e → q e → q d) : Implies (Intended p) q := by
  intro d h
  induction h with
  | goal d a => exact goals d a
  | means m _ h => exact step _ _ m h

/-- Intended descriptions are exactly those forced by all closed supersets of the ends. -/
theorem closure (p : Plan D) :
    Equivalent (Intended p) (fun d => ∀ q : D → Prop, Implies p.aim q →
      (∀ x y, p.meansTo x y → q y → q x) → q d) :=
  fun d => ⟨fun h q a b => least p q a b d h,
    fun h => h (Intended p) (.goal) (fun _ _ => Intended.means)⟩

/-- An episode counts as intentional under some description exactly when
its plan contains an end. A cycle of unadopted means cannot initiate it. -/
theorem action_iff :
    Equivalent (fun p : Plan D => ∃ d, Intended p d) (fun p => ∃ d, p.aim d) := by
  intro p
  constructor
  · rintro ⟨d,h⟩
    exact least p (fun _ => ∃ i, p.aim i) (fun i a => ⟨i,a⟩) (fun _ _ _ => id) d h
  · exact fun ⟨d,h⟩ => ⟨d,.goal _ h⟩

/-- Descriptions of one operation of a household light. -/
inductive Light where
  | illuminate | flip | alert
  deriving DecidableEq

/-- The agent flips the switch to illuminate a room, anticipating a signal. -/
def lamp : Plan Light :=
  ⟨fun d => d = .illuminate, fun x y => x = .flip ∧ y = .illuminate, fun _ => True⟩

/-- An adopted means may be intended without being an end. -/
theorem aim_strict : Strict lamp.aim (Intended lamp) :=
  ⟨Intended.goal, ⟨.flip,.means ⟨rfl,rfl⟩ (.goal Light.illuminate rfl), by unfold lamp; decide⟩,
    ⟨.illuminate,rfl⟩⟩

/-- Even perfect foresight of this action fails to turn every true description into an aim or means. -/
theorem foresight_strict : Strict (Intended lamp) lamp.foreseen := by
  refine ⟨fun _ _ => trivial,⟨.alert,trivial,?_⟩,⟨.illuminate,.goal _ rfl⟩⟩
  intro h
  exact least lamp (fun d => d ≠ .alert)
    (fun _ eq => eq ▸ (by decide : Light.illuminate ≠ .alert))
    (fun _ _ m _ => m.1 ▸ (by decide : Light.flip ≠ .alert)) _ h rfl

/-! ## Changing the description of an action

The mapping concerns descriptions and the structure of the selected plan.
It makes no claim about causal mediation, anticipation, or successful execution.
-/

/-- A translation preserves intention exactly when translated goals are intended
and the target inherits the source steps that actually lead to intentions.
An end can be redescribed as an adopted means. -/
theorem Intended.map_iff {E : Type} (p : Plan D) (q : Plan E) (f : D → E) :
    (∀ d, Intended p d → Intended q (f d)) ↔
      (∀ d, p.aim d → Intended q (f d)) ∧
      ∀ x y, p.meansTo x y → Intended p y → Intended q (f y) → Intended q (f x) := by
  constructor
  · exact fun h => ⟨fun d a => h d (.goal d a),fun d _ m i _ => h d (.means m i)⟩
  · rintro ⟨g,s⟩ d a
    induction a with
    | goal x h => exact g x h
    | means m i h => exact s _ _ m i h

/-- Preserving goals and adopted means suffices for forward transport.
Extra target intentions and changed foresight are permitted. -/
theorem Intended.map {E : Type} (p : Plan D) (q : Plan E) (f : D → E)
    (goals : ∀ d, p.aim d → q.aim (f d))
    (steps : ∀ d e, p.meansTo d e → q.meansTo (f d) (f e)) :
    ∀ d, Intended p d → Intended q (f d) :=
  (Intended.map_iff p q f).mpr ⟨fun d h => .goal _ (goals d h),
    fun x y h _ => Intended.means (steps x y h)⟩

/-- To reflect intention it suffices to reflect goals and lift each
target means leading to an intended end from an image description.
Descriptions elsewhere need no preimage. -/
theorem Intended.reflect {E : Type} (p : Plan D) (q : Plan E) (f : D → E)
    (goals : ∀ d, q.aim (f d) → p.aim d)
    (lift : ∀ d e, q.meansTo (f d) e → Intended q e → ∃ a, p.meansTo d a ∧ f a = e) :
    ∀ d, Intended q (f d) → Intended p d := by
  have back (y : E) (h : Intended q y) : ∀ d, f d = y → Intended p d := by
    induction h with
    | goal y a =>
      rintro d rfl
      exact .goal _ (goals d a)
    | means m i ih =>
      rintro d rfl
      obtain ⟨a,s,e⟩ := lift d _ m i
      exact .means s (ih a e)
  exact fun d h => back _ h d rfl

/-- An independent description test recovers intention exactly when it
covers the goals, is closed under adopted means and has no extra positives. -/
theorem realizes_iff (p : Plan D) (test : D → Prop) :
    Equivalent (Intended p) test ↔ Implies p.aim test ∧
      (∀ x y, p.meansTo x y → test y → test x) ∧ Implies test (Intended p) :=
  ⟨fun h => ⟨fun d g => (h d).mp (.goal d g),
    fun d e m k => (h d).mp (.means m ((h e).mpr k)), fun d => (h d).mpr⟩,
    fun ⟨a,s,t⟩ d => ⟨least p _ a s d,t d⟩⟩

/-- A second plan preserves the first exactly when it retains each aim as an intention and inherits adopted means along the first plan. -/
theorem preserves_iff {D : Type} (p q : Plan D) :
    Implies (Intended p) (Intended q) ↔ Implies p.aim (Intended q) ∧
      ∀ x y, p.meansTo x y → Intended p y → Intended q y → Intended q x :=
  Intended.map_iff p q id

end PhilLib.Intention
