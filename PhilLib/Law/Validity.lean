import PhilLib.Logic.Comparison

/-!
# Systemic membership, moral incorporation and authority

A conventional recognition test can incorporate a moral standard. A separate
question concerns reasons for action under a seriously defective enactment.
-/

namespace PhilLib.Recognition
open Comparison

variable {N : Type}

/-- Enactments come with social pedigree, moral qualification and an
independent record of defects serious enough to defeat presumptive authority. -/
structure System (N : Type) where
  source : N → Prop
  qualifies : N → Prop
  grave : N → Prop

/-- Official practice uses pedigree and incorporates the qualification test. -/
def Incorporated (s : System N) (n : N) := s.source n ∧ s.qualifies n

/-- A source supplies presumptive authority in the absence of a grave defect. -/
def Authority (s : System N) (n : N) := s.source n ∧ ¬ s.grave n

/-- Source-only and incorporating conventions pick out the same norms
when every sourced norm passes the incorporated test. -/
theorem incorporation_iff :
    Equivalent (fun s : System N => Equivalent s.source (Incorporated s))
      (fun s => Implies s.source s.qualifies) :=
  fun s => equivalent_and_iff (P := s.source) (Q := s.qualifies)

/-- Incorporation excludes exactly the sourced norms that fail the test. -/
theorem exclusion_iff (s : System N) :
    Equivalent (fun n => s.source n ∧ ¬ Incorporated s n)
      (fun n => s.source n ∧ ¬ s.qualifies n) :=
  fun _ => ⟨fun h => ⟨h.1, fun a => h.2 ⟨h.1,a⟩⟩, fun h => ⟨h.1,fun a => h.2 a.2⟩⟩

/-- With one accepted and one rejected enactment, incorporation is stricter. -/
theorem pedigree_strict {s : System N} (good : ∃ n, Incorporated s n)
    (bad : Separates s.source s.qualifies) : Strict (Incorporated s) s.source :=
  (Equivalent.strict_conj_iff (R := Incorporated s) (P := s.source)
    (Q := s.qualifies) (fun _ => Iff.rfl)).mpr ⟨bad,good⟩

/-- With a failing enactment the two criteria cannot both define
systemic membership. Either can serve as the sole criterion. -/
theorem incorporation_conflict {s : System N} (bad : Separates s.source s.qualifies) :
    Conflict (fun v => Equivalent v s.source) (fun v => Equivalent v (Incorporated s)) := by
  apply (conflict_iff_of_instances ⟨s.source,fun _ => Iff.rfl⟩
    ⟨Incorporated s,fun _ => Iff.rfl⟩).mpr
  rintro ⟨v,h,k⟩
  obtain ⟨n,p,q⟩ := bad
  exact q ((incorporation_iff s).mp (h.symm.trans k) n p)

/-- A source-based membership rule can coexist with a stricter
presumptive obligation even on a two-rule system. -/
def mixed : System Bool := ⟨fun _ => True, fun b => b = true, fun b => b = false⟩

/-- The seriously unjust rule in the example counts systemically. -/
theorem authority_strict : Strict (Authority mixed) mixed.source :=
  ⟨fun _ => And.left, ⟨false,trivial,fun a => a.2 rfl⟩, true,trivial,(Ne.symm Bool.false_ne_true)⟩

/-- Presumptive authority and pedigree diverge just on the seriously defective enactments. -/
theorem unjust_iff (s : System N) :
    Equivalent (fun n => s.source n ∧ ¬ Authority s n)
      (fun n => s.source n ∧ s.grave n) :=
  fun _ => ⟨fun h => ⟨h.1,Classical.byContradiction fun a => h.2 ⟨h.1,a⟩⟩,
    fun h => ⟨h.1,fun a => a.2 h.2⟩⟩

/-- Incorporation as a validity test picks out exactly the presumptively
binding norms iff the two filters coincide on sourced norms. -/
theorem agreement_iff :
    Equivalent (fun s : System N => Equivalent (Incorporated s) (Authority s))
      (fun s => ∀ n, s.source n → (s.qualifies n ↔ ¬ s.grave n)) := by
  intro s
  constructor
  · intro h n a
    exact ⟨fun b => ((h n).mp ⟨a,b⟩).2,fun b => ((h n).mpr ⟨a,b⟩).2⟩
  · intro h n
    exact ⟨fun a => ⟨a.1,(h n a.1).mp a.2⟩,fun a => ⟨a.1,(h n a.1).mpr a.2⟩⟩

/-- A conventional rule of recognition can use the same substantive filter
as an extrinsic defeater of authority without identifying authority with pedigree. -/
theorem overlap : Compatible
    (fun s : System Bool => Equivalent (Incorporated s) (Authority s))
    (fun s => Separates s.source (Authority s)) := by
  refine ⟨mixed,(agreement_iff _).mpr ?_,authority_strict.converseFails⟩
  intro n _
  cases n <;> simp [mixed]

/-- Reasons concerning the demanded act that do not depend on the directive
itself. An independent bar, when present, is taken to be decisive. -/
structure Circumstances (N : Type) where
  collateral : N → Prop
  barred : N → Prop

/-- A limited practical test. The enactment or an independent requirement
can support the act, subject to a decisive prohibition. -/
def Required (s : System N) (c : Circumstances N) (n : N) :=
  (Authority s n ∨ c.collateral n) ∧ ¬ c.barred n

/-- Where the enactment lacks authority, compliance depends entirely on
the surviving independent demand and absence of a prohibition. -/
theorem collateral_iff {s : System N} {n : N} (bad : s.grave n) :
    Equivalent (fun c => Required s c n)
      (fun c => c.collateral n ∧ ¬ c.barred n) := by
  intro c
  exact ⟨fun h => ⟨h.1.resolve_left (fun a => a.2 bad), h.2⟩,
    fun h => ⟨.inr h.1,h.2⟩⟩

/-- A directive's own authority matches the practical verdict precisely
when no authoritative act is barred and no unbarred collateral demand
exceeds the extension of authority. -/
theorem practical_iff (s : System N) :
    Equivalent (fun c => Equivalent (Authority s) (Required s c))
      (fun c => (∀ n, Authority s n → ¬ c.barred n) ∧
        (∀ n, c.collateral n → ¬ c.barred n → Authority s n)) := by
  intro c
  constructor
  · exact fun h => ⟨fun n a => ((h n).mp a).2,
      fun n b k => (h n).mpr ⟨.inr b,k⟩⟩
  · exact fun h n => ⟨fun a => ⟨.inl a, h.1 n a⟩,
      fun r => r.1.elim id (fun b => h.2 n b r.2)⟩

/-- Keep the very same gravely defective directive. Compliance may be
required on collateral grounds, but a decisive bar defeats even that route. -/
theorem collateral_strict :
    Strict (fun c => Required mixed c false)
      (fun c => c.collateral false) := by
  have e := collateral_iff (s := mixed) (n := false) rfl
  exact ⟨fun c a => ((e c).mp a).1,
    ⟨⟨fun _ => True, fun _ => True⟩, trivial, fun h => h.2 trivial⟩,
    ⟨⟨fun _ => True, fun _ => False⟩, .inr trivial, id⟩⟩

/-- In the two-rule example the practical requirement can hold or fail
at either level of source-based authority. -/
theorem practical_independent :
    Independent (fun nc : Bool × Circumstances Bool => Authority mixed nc.1)
      (fun nc => Required mixed nc.2 nc.1) := by
  have good : Authority mixed true := ⟨trivial, Ne.symm Bool.false_ne_true⟩
  have bad : ¬ Authority mixed false := fun a => a.2 rfl
  let openCase : Circumstances Bool := ⟨fun _ => True, fun _ => False⟩
  let barred : Circumstances Bool := ⟨fun _ => True, fun _ => True⟩
  exact ⟨⟨⟨(true,barred),good,fun h => h.2 trivial⟩,
        ⟨(false,openCase),⟨.inr trivial,id⟩,bad⟩⟩,
      ⟨(true,openCase),good,.inl good,id⟩,
      ⟨(false,barred),bad,fun h => h.2 trivial⟩⟩

/-- Authority strictly narrows the source test exactly when one sourced directive is gravely defective and another survives. -/
theorem authority_strict_iff {N : Type} (s : System N) :
    Strict (Authority s) s.source ↔ (∃ n, s.source n ∧ s.grave n) ∧ (∃ n, Authority s n) := by
  rw [Equivalent.strict_conj_iff (R := Authority s) (Q := fun n => ¬ s.grave n)
    (fun _ => Iff.rfl)]
  exact and_congr (exists_congr fun _ => and_congr Iff.rfl Classical.not_not) Iff.rfl

end PhilLib.Recognition
