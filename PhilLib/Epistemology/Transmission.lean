import PhilLib.Epistemology.Testimony

/-!
# Sources along a chain of testimony

When the recipient knows, a knower might be an earlier source of this
particular report. A different question concerns the identity of grounds.
We compare retention of all grounds with retention of at least one.
-/

namespace PhilLib.Testimony
open Comparison CausalKnowledge
variable {X R : Type}

/-- Every report yielding knowledge has a knowledgeable source on its route.
On cyclic networks reachability alone does not ensure temporal priority. -/
def UpstreamSource (m : Network X) :=
  ∀ x y, m.based x y → m.knows y →
    m.knows x ∨ ∃ z, Path m.based z x ∧ m.knows z

/-- Strict priority excludes a return route from the recipient to the source. -/
def PriorSource (m : Network X) :=
  ∀ x y, m.based x y → m.knows y →
    (m.knows x ∧ ¬ Path m.based y x) ∨
      ∃ z, Path m.based z x ∧ m.knows z ∧ ¬ Path m.based y z

/-- No positive-length chain returns to its starting episode. -/
def AcyclicReports (m : Network X) := ∀ x, ¬ Path m.based x x

/-- Forgetting priority leaves a source along the reporting route. -/
theorem prior_upstream : Implies (PriorSource (X := X)) UpstreamSource := by
  intro m h x y e k
  rcases h x y e k with ⟨a,_⟩ | ⟨z,p,a,_⟩
  · exact .inl a
  · exact .inr ⟨z,p,a⟩

/-- On acyclic reports every source on the route is prior to the hearer. -/
theorem acyclic_iff :
    Equivalent (restrict (AcyclicReports (X := X)) PriorSource)
      (restrict AcyclicReports UpstreamSource) := by
  refine fun m => ⟨prior_upstream _, ?_⟩
  intro h x y e k
  rcases h x y e k with a | ⟨z,p,a⟩
  · exact .inl ⟨a,fun q => m.property y (.more q e)⟩
  · exact .inr ⟨z,p,a,fun q => m.property z ((p.more e).append q)⟩

/-- A two-way exchange in which only the second participant knows. -/
def circular : Network Bool where
  trueClaim := True
  based x y := x ≠ y
  believes _ := True
  justified _ := True
  knows x := x = true
  clear _ := True
  uptake _ _ _ := trivial
  status _ _ := ⟨trivial,trivial,trivial,trivial⟩

/-- In a circle the recipient can count as the knower upstream of the speaker. -/
theorem prior_strict : Strict (PriorSource (X := Bool)) UpstreamSource := by
  refine ⟨prior_upstream,⟨circular,?_,?_⟩,exchange True True True True,?_⟩
  · intro x y e k
    exact .inr ⟨y,.edge (Ne.symm e),k⟩
  · intro h
    rcases h false true Bool.false_ne_true rfl with ⟨k,_⟩ | ⟨z,_,k,n⟩
    · exact Bool.false_ne_true k
    · change z = true at k
      subst z
      exact n (.more (.edge (show true ≠ false by decide)) Bool.false_ne_true)
  · rintro _ _ ⟨rfl,rfl⟩ _
    refine .inl ⟨⟨trivial,trivial,trivial⟩,fun q => ?_⟩
    cases q with
    | edge e => exact Bool.false_ne_true e.2
    | more _ e => exact Bool.false_ne_true e.2

/-- A speaker never occupies the hearer position of an earlier exchange. -/
def NoRelay (m : Network X) := ∀ x y, m.based x y → ∀ z, ¬ m.based z x

/-- With no relay, the two demands on a knowledgeable source coincide. -/
theorem single_iff :
    Equivalent (restrict (NoRelay (X := X)) Necessary) (restrict NoRelay UpstreamSource) := by
  intro m
  refine ⟨fun h x y e k => .inl (h x y e k), ?_⟩
  intro h x y e k
  rcases h x y e k with a | ⟨z, p, _⟩
  · exact a
  · cases p with
    | edge t => exact (m.property x y e _ t).elim
    | more _ t => exact (m.property x y e _ t).elim

/-- The middle speaker in the interrupted relay does not know. Nevertheless
the final recipient has a knowledgeable source along that same chain. -/
theorem upstream_strict :
    Strict (Necessary (X := Option Bool)) UpstreamSource := by
  refine ⟨fun _ h x y e k => .inl (h x y e k), ⟨interrupted, ?_, ?_⟩,
    along (exchange True True True True) (fun x : Option Bool => x.getD false),
    (along_exchange ..).2.1.mpr (fun _ => ⟨trivial, trivial, trivial⟩)⟩
  · rintro _ _ (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) _
    · exact .inl (show none ≠ some false by decide)
    · exact .inr ⟨none, .edge (.inl ⟨rfl, rfl⟩), show none ≠ some false by decide⟩
  · exact fun h => h (some false) (some true) (.inr ⟨rfl, rfl⟩)
      (show some true ≠ some false by decide) rfl

/-- At least one of the speaker's grounds figures among those of the recipient. -/
def Shared (m : Grounds X R) :=
  ∀ x y, Acquires m x y → ∃ r, m.reason x r ∧ m.reason y r

/-- Every acquiring recipient shares at least one ground under full retention. -/
theorem retention : Implies (Inherits (X := X) (R := R)) Shared := by
  intro m h x y a
  obtain ⟨⟨r, source⟩, keep⟩ := h x y a
  exact ⟨r, source, keep r source⟩

/-- Ground sharing suffices for full inheritance when each reporting
episode has at most one ground. -/
theorem sole_iff :
    Equivalent (restrict (fun m : Grounds X R =>
      ∀ x y, m.network.based x y → ∀ r s, m.reason x r → m.reason x s → r = s) Inherits)
      (restrict _ Shared) := by
  intro m
  refine ⟨retention m.val, ?_⟩
  intro h x y a
  obtain ⟨r, source, heard⟩ := h x y a
  exact ⟨⟨r, source⟩, fun s hs => (m.property x y a.1 r s source hs) ▸ heard⟩

/-- Retaining just one of two distinct grounds witnesses the gap. -/
theorem sharing_strict : Strict (Inherits (X := Bool) (R := Bool)) Shared := by
  let partialCopy : Grounds Bool Bool :=
    { network := exchange True True False False
      before := fun _ => False
      reason := fun x r => x = false ∨ r = false
      account := by
        intro x
        refine ⟨fun _ => ⟨false, .inr rfl⟩, ?_⟩
        cases x <;> exact fun _ => trivial }
  refine ⟨retention, ⟨partialCopy, ?_, ?_⟩, bases True false, (bases_iff ..).mpr ⟨trivial, rfl⟩⟩
  · exact fun _ _ _ => ⟨false, .inr rfl, .inr rfl⟩
  · intro h
    have n := (h false true ⟨⟨rfl, rfl⟩, id, trivial⟩).2 true (.inl rfl)
    exact n.elim (Ne.symm Bool.false_ne_true) (Ne.symm Bool.false_ne_true)

end PhilLib.Testimony
