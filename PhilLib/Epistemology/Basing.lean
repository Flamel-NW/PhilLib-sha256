import PhilLib.Epistemology.Evidence
import PhilLib.Epistemology.Gettier

/-!
# Fit, basing and mental duplicates

An appropriately based belief meets the propositional standard and is held
on a suitable basis. The adequacy of that basis is an independent input.
-/

namespace PhilLib.Evidence
open Comparison

variable {X P M : Type}

/-- A single standard on encountered evidence sets suffices exactly for evidentialism. -/
theorem standard_iff (s : Profile X P M) :
    Equivalent (Evidentialist s) (fun j =>
      ∃ f : {e // ∃ x, s.evidence x = e} → P → Prop,
        ∀ x, f ⟨s.evidence x, x, rfl⟩ = j x) := fit_iff s

/-- Universal transfer of evidentialism to mentalism characterizes internal evidence. -/
theorem transfer_iff :
    Equivalent (InternalEvidence (X := X) (P := P) (M := M))
      (fun s => Implies (Evidentialist s) (Determines s.mental)) :=
  fun s => (mentalism_iff s).symm

/-- A doxastic verdict requires a suitable basis for the held belief. -/
def Based (j held proper : X → P → Prop) (x : X) (p : P) :=
  j x p ∧ held x p ∧ proper x p

/-- Across all standards of fit, preservation of evidential supervenience by
basing amounts to supervenience of the joint holding and basing condition. -/
theorem based_iff (s : Profile X P M) (held : X → P → Prop) :
    Equivalent (fun b => ∀ j, Evidentialist s j → Evidentialist s (Based j held b))
      (fun b => Evidentialist s (fun x p => held x p ∧ b x p)) := by
  intro b
  constructor
  · intro h x y e
    have u := h (fun _ _ => True) (fun _ _ _ => rfl) x y e
    funext p
    simpa [Based] using congrFun u p
  · intro h j a
    have joint := (Determines.pair_iff s.evidence j (fun x p => held x p ∧ b x p)).mpr ⟨a,h⟩
    exact joint.trans (Determines.post _ (fun (v : (P → Prop) × (P → Prop)) p => v.1 p ∧ v.2 p))

/-- Same evidence and the same belief can coexist with different basing verdicts. -/
theorem basing_separates :
    Separates (Evidentialist (pair (fun _ => True)))
      (fun j => Evidentialist (pair (fun _ => True))
        (Based j (fun _ _ => True) (fun x _ => x = true))) := by
  refine ⟨fun _ _ => True, fun _ _ _ => rfl, ?_⟩
  intro h
  exact Determines.refute_verdict (x := true) (y := false) rfl ⟨trivial,trivial,rfl⟩
    (fun bad => Bool.false_ne_true bad.2.2) (h.trans (Determines.post _ (fun v => v ())))

/-! ## Relational tests and propositional evidence

The alternatives used to assess a proposition are distinct from the set
of propositions possessed as evidence. Nothing here fixes a basing policy.
-/

open Epistemology

variable {W : Type}

/-- On the full intension space a box used as a justification rule is
evidentialist exactly when evidence determines its alternatives. -/
theorem evidentialist_box_iff (s : Profile W (Intension W) M) (R : Relation W) :
    Evidentialist s (boxAt R) ↔ Determines s.evidence R :=
  ⟨fun h w v e => (boxAt_eq_iff R R w v).mp (h w v e),
    fun h w v e => (boxAt_eq_iff R R w v).mpr (h w v e)⟩

/-- Keep the Gettier knowledge test and actual truth. The caller supplies
both the description and the evidence, with no assumption of E = K. -/
def ofGettier (m : Gettier.Model W) (description : W → M)
    (evidence : W → Intension W → Prop) : Profile W (Intension W) M where
  mental := description
  trueAt w p := p w
  knows w p := Gettier.Knows m p w
  evidence := evidence
  factive _ _ k := (Gettier.jtb_of_knows m k).1

variable {m : Gettier.Model W} {description : W → M} {evidence : W → Intension W → Prop}

/-- Under E = K, agreement on evidence means agreement on the combined
knowledge range. Neither belief alternatives nor relevance alone need agree. -/
theorem ofGettier_evidence_eq_iff (h : EvidenceIsKnowledge (ofGettier m description evidence))
    (w v : W) : evidence w = evidence v ↔ m.knowledgeRange w = m.knowledgeRange v := by
  have eq (u : W) : evidence u = boxAt m.knowledgeRange u :=
    funext fun p => propext ((h u p).trans (Gettier.knows_iff_box m p u))
  rw [eq w, eq v, boxAt_eq_iff]

/-- Even under E = K, the normal-support rule needs a further dependence
condition. This tests supervenience, without identifying support with evidence. -/
theorem support_evidentialist_iff (h : EvidenceIsKnowledge (ofGettier m description evidence)) :
    Evidentialist (ofGettier m description evidence) (boxAt m.normal) ↔
      Determines m.knowledgeRange m.normal := by
  rw [evidentialist_box_iff]
  exact ⟨fun d w v e => d w v ((ofGettier_evidence_eq_iff h w v).mpr e),
    fun d w v e => d w v ((ofGettier_evidence_eq_iff h w v).mp e)⟩

/-- Knowledge in this model supplies belief and normal support. An adequate
basis remains a separate test, even for a known proposition. -/
theorem based_of_known_iff {w : W} {p : Intension W}
    (k : Gettier.Knows m p w) (proper : W → Intension W → Prop) :
    Based (boxAt m.normal) (boxAt m.belief) proper w p ↔ proper w p :=
  ⟨fun h => h.2.2, fun b => ⟨(Gettier.jtb_of_knows m k).2.2, k.1, b⟩⟩

end PhilLib.Evidence
