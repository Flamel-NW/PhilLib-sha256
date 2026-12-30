import PhilLib.Ethics.DoubleEffect

/-!
# Deliberate involvement and the source of harm

For a fixed harm, an episode records both the victim and the circumstance
in which the victim is involved. The agent may use the circumstance
without adopting the harm as a means. Compare Quinn (1989), pp. 343–344.
-/

namespace PhilLib.DoubleEffect

open Comparison

/-- The episodes in E are actual involvements. A strategic role requires
that the agent deliberately use this person's involvement as such in the
pursuit of the purpose. Contribution concerns this person's injury. -/
structure Involvement (D V E : Type) extends Case D where
  victim : E → V
  strategic : E → Prop
  contributes : E → Prop

variable {D V E : Type}

/-- Some deliberate involvement contributes to the harm to that victim. -/
def DirectAgency (m : Involvement D V E) :=
  ∃ e, m.strategic e ∧ m.contributes e

/-- A coarser account only asks for a common victim. -/
def CommonVictim (m : Involvement D V E) :=
  ∃ e f, m.victim e = m.victim f ∧ m.strategic e ∧ m.contributes f

/-- The contributing episode itself supplies both witnesses. -/
theorem common : Implies (DirectAgency (D := D) (V := V) (E := E)) CommonVictim :=
  fun _ ⟨e, h⟩ => ⟨e,e,rfl,h⟩

/-- The coarser test is exact if each victim occurs only once. -/
theorem unique_involvement :
    Equivalent (fun m : {m : Involvement D V E // ∀ i j, m.victim i = m.victim j → i = j} =>
      DirectAgency m.val) (fun m => CommonVictim m.val) := by
  refine fun m => ⟨common _, ?_⟩
  rintro ⟨e,f,same,a,b⟩
  exact ⟨e,a,(m.property e f same).symm ▸ b⟩

/-- The same person participates twice. Only the first involvement is
strategic. Vary which causes the injury and whether the injury helps
produce the benefit. Neither route adopts the injury as a means. -/
def episodes (injuryAtFirst via : Prop) : Involvement Bool Unit Bool where
  toCase := routes False via True
  victim := fun _ => ()
  strategic := fun e => e = true
  contributes := fun e => if e then injuryAtFirst else ¬ injuryAtFirst

/-- Classification depends on which episode harms the person. -/
theorem episodes_iff (h v : Prop) : DirectAgency (episodes h v) ↔ h := by
  simp [DirectAgency,episodes]

/-- A common patient does not make two episodes a single route. -/
theorem common_strict :
    Strict (DirectAgency (D := Bool) (V := Unit) (E := Bool)) CommonVictim :=
  ⟨common,⟨episodes False False, ⟨true,false,rfl,rfl,by simp [episodes]⟩,
    (episodes_iff ..).mp⟩,⟨episodes True False,(episodes_iff ..).mpr trivial⟩⟩

/-- Keep the injury outside the plan. Its causal role in the benefit
varies independently of the strategic role of the injurious involvement. -/
theorem agency_independent :
    Independent (fun m : {m : Involvement Bool Unit Bool // Side m.toCase} =>
      DirectAgency m.val) (fun m => Direct m.val.toCase) := by
  let witness (h v : Prop) : {m : Involvement Bool Unit Bool // Side m.toCase} :=
    ⟨episodes h v,(routes_side False v True).mpr id⟩
  have route (h v : Prop) : Direct (witness h v).val.toCase ↔ ¬ v := by
    simp [Direct,witness,episodes,routes]
  exact ⟨⟨⟨witness True True,(episodes_iff ..).mpr trivial,fun a => (route ..).mp a trivial⟩,
      ⟨witness False False,(route ..).mpr id,(episodes_iff ..).mp⟩⟩,
    ⟨witness True False,(episodes_iff ..).mpr trivial,(route ..).mpr id⟩,
    ⟨witness False True,(episodes_iff ..).mp,fun a => (route ..).mp a trivial⟩⟩

/-- Even the four-clause test can pass while the stronger justificatory
burden applies. This asserts no verdict under that burden. -/
theorem permitted_direct :
    Compatible (fun m : Involvement Bool Unit Bool => Permitted m.toCase) DirectAgency :=
  ⟨episodes True False,⟨trivial,(routes_side ..).mpr id,fun h => h.2.2,trivial⟩,
    (episodes_iff ..).mpr trivial⟩

end PhilLib.DoubleEffect
