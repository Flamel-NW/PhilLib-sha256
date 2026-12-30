import PhilLib.Action.Descriptions
import PhilLib.Action.Initiation
import PhilLib.Action.PartialPlans
import PhilLib.Ethics.Alternatives

/-! Tests for changing action descriptions and restricting the information used in attribution. -/

namespace PhilLibTest.AgencyInterface
open PhilLib PhilLib.Comparison PhilLib.Intention

-- A smaller vocabulary records the destination and train but omits the ticket.
-- The ticket is intended, but no step from the smaller vocabulary leads to it.
example (i : Bool) :
    let p : Plan Bool := ⟨(· = true),fun x y => x = false ∧ y = true,fun _ => False⟩
    let f : Bool → Journey := fun d => if d then .arrive else .train i
    Equivalent (Intended p) (fun d => Intended (trip.finish i) (f d)) := by
  intro p f
  have forward := Intended.map p (trip.finish i) f (by rintro _ rfl; rfl)
    (by rintro _ _ ⟨rfl,rfl⟩; exact ⟨.inr rfl,rfl⟩)
  have back := Intended.reflect p (trip.finish i) f
    (by rintro (_|_) h; cases h; rfl) (by
      rintro (_|_) _ ⟨t,rfl⟩ _
      · exact ⟨true,⟨rfl,rfl⟩,rfl⟩
      · rcases t with t | t <;> cases t)
  exact fun d => ⟨forward d,back d⟩

-- Identical goals still allow a new means. A completion need not reflect intention.
example (i : Bool) :
    Equivalent trip.prior.aim (trip.finish i).aim ∧
    ¬ Implies (Intended (trip.finish i)) (Intended trip.prior) := by
  refine ⟨fun _ => Iff.rfl,fun h => ?_⟩
  have t := h _ ((train_iff i i).mpr rfl)
  cases t with
  | goal _ a => cases a
  | means m _ => exact m.elim

-- A narrowly described goal of flipping the switch can count as a means
-- in the larger plan. Intention survives even though goal status does not.
example :
    let p : Plan Unit := ⟨fun _ => True,fun _ _ => False,fun _ => True⟩
    let f : Unit → Light := fun _ => .flip
    (∀ d, Intended p d → Intended lamp (f d)) ∧ ¬ (∀ d, p.aim d → lamp.aim (f d)) := by
  intro p f
  refine ⟨(Intended.map_iff p lamp f).mpr ⟨?_,fun _ _ h => h.elim⟩,?_⟩
  · exact fun _ _ => .means (e := .illuminate) ⟨rfl,rfl⟩ (.goal _ rfl)
  · intro h
    cases h () trivial

-- Closing foresight under means and covering all goals does not rule out
-- the foreseen but unintended alert.
example : Implies lamp.aim lamp.foreseen ∧
    (∀ x y, lamp.meansTo x y → lamp.foreseen y → lamp.foreseen x) ∧
    ¬ Equivalent (Intended lamp) lamp.foreseen := by
  refine ⟨fun _ _ => trivial,fun _ _ _ _ => trivial,fun h => ?_⟩
  have alert := ((realizes_iff lamp lamp.foreseen).mp h).2.2 .alert trivial
  exact (plan_iff True .alert).mp ((same_plan True _).mpr alert) rfl

open PhilLib.Agency

-- Full information permits a positive verdict in the open case alone.
example : ∃ r : Attribution, PAP r ∧ Implies (· = openChoice) r := by
  apply (attribution_iff id Alternative (· = openChoice)).mpr
  rintro _ _ rfl rfl
  exact ⟨false,by decide⟩

-- The actual decision and intervention record agree in the standby case.
-- A rule restricted to these data cannot make that distinction.
example :
    let view := fun s : Situation => (s.decision,s.override s.decision)
    Conflict (fun r => Implies (r ∘ view) Alternative)
      (fun r => Implies (· = openChoice) (r ∘ view)) := by
  intro view
  exact (attribution_conflict_iff view Alternative (· = openChoice)).mpr
    (fun h => frankfurt.2 (h openChoice standby rfl rfl))

-- For the same designated pair, the route criterion allows agreement on
-- responsibility while the criterion of a different final action rules it out.
example : (∃ r : Attribution, r openChoice ∧ SameResponsibility r ∧ Implies r RouteAlternative) ∧
    ¬ (∃ r : Attribution, r openChoice ∧ SameResponsibility r ∧ PAP r) :=
  ⟨routes_compatible,fun h => frankfurt.2 ((pair_iff Alternative openChoice standby).mp h).2⟩

open PhilLib.Initiation

-- A bridge from direct production to alternatives suffices for a source rule
-- on histories without an event parent. The bridge is a separate premise.
example {C A E : Type} (m : C → Process A E) (s : C → Situation)
    (noParent : ∀ c, ¬ Event (m c))
    (bridge : ∀ c, Agent (m c) → Alternative (s c)) :
    ∃ r : C → Prop, Implies r (Alternative ∘ s) ∧ Implies (Source ∘ m) r := by
  apply (attribution_iff id (Alternative ∘ s) (Source ∘ m)).mpr
  rintro c _ h rfl
  exact bridge c ((origin_iff ⟨m c,noParent c⟩).mp h)

-- In the relay case the direct-production premise is vacuous. Pair it
-- with standby to test what happens when the event restriction is dropped.
example : (Agent relayCase → Alternative standby) ∧
    ¬ (∃ r : Unit → Prop, Implies r (fun _ => Alternative standby) ∧
      Implies (fun _ => Source relayCase) r) := by
  refine ⟨fun ⟨_,h⟩ => Bool.noConfusion h,fun rule => ?_⟩
  have src : Source relayCase := .inr ⟨(),false,rfl,.edge ⟨rfl,rfl⟩⟩
  exact frankfurt.2 ((attribution_iff (id : Unit → Unit) (fun _ => Alternative standby)
    (fun _ => Source relayCase)).mp rule () () src rfl)

end PhilLibTest.AgencyInterface
