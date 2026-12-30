import PhilLib.Foundations

/-!
# A client of the shared interfaces

Two observers can each file a positive report. The archive stores only cases
with at least one report and attaches a tag. The original language has just
the two atomic reports. Consequence in that language, independence of the
reports, and recoverability from the archive are separate questions.
-/

namespace PhilLibTest.ClientContract
open PhilLib PhilLib.Semantics PhilLib.Comparison

universe u v

private abbrev Case := Bool → Prop
private abbrev Entry (Tag : Type u) := {z : Case × Tag // ∃ i, z.1 i}

private def filed : Satisfaction Bool Case := fun m i => m i
private def logged (Tag : Type u) : Satisfaction Bool (Entry Tag) := fun e i => e.val.1 i
private def archive (Tag : Type u) : Translation filed (logged Tag) :=
  ⟨id, fun e => e.val.1, fun _ _ => Iff.rfl⟩

private def cite : Calculus Bool := fun Γ i => Γ i

-- To refute one report we may allow every other report. This need not reproduce
-- the particular countermodel from which we started.
private theorem complete {Tag : Type u} (tag : Tag) : Complete (logged Tag) cite := by
  intro Γ i follows
  let m : Case := fun j => Γ j ∨ j ≠ i
  have other : (!i) ≠ i := by cases i <;> decide
  let e : Entry Tag := ⟨(m,tag), !i, Or.inr other⟩
  exact (follows e (fun _ h => Or.inl h)).resolve_right (fun n => n rfl)

private theorem conservative {Tag : Type u} (tag : Tag) (Γ : Theory Bool) :
    (archive Tag).Conservative Γ Γ := by
  have h : (archive Tag).Interprets Γ Γ := (archive Tag).interprets_iff.mpr
    (fun _ mem => premise mem)
  exact fun _ => ⟨(archive Tag).preserve h, fun k => premise (complete tag _ _ k)⟩

-- Any tag suffices, even in a higher universe. Without one the counterexample
-- to a report from no premises cannot be transferred.
example (Tag : Type u) :
    (∀ Γ, (archive Tag).Conservative Γ Γ) ↔ Nonempty Tag := by
  constructor
  · intro h
    let Γ : Theory Bool := fun _ => False
    have transfer := ((Translation.conservative_iff Γ Γ (archive Tag)).mp (h Γ)).2
    obtain ⟨e,_,_⟩ := transfer true ⟨fun _ => False, fun _ a => a.elim, id⟩
    exact ⟨e.val.2⟩
  · rintro ⟨tag⟩
    exact conservative tag

-- A second translation adds a stamp and a sentence saying that some report
-- was filed. This extra premise already holds in every recorded case.
-- Only the second step needs an expansion of each individual entry.
example {Tag : Type u} {Stamp : Type v} (tag : Tag) (stamp : Stamp) (Γ : Theory Bool) :
    let cert : Satisfaction (Option Bool) (Entry Tag × Stamp) :=
      fun z q => match q with
        | some i => logged Tag z.1 i
        | none => ∃ i, logged Tag z.1 i
    let sign : Translation (logged Tag) cert := ⟨some,Prod.fst,fun _ _ => Iff.rfl⟩
    let Δ := assume (sign.image Γ) none
    let f := (archive Tag).thenTranslate sign
    f.Interprets Γ Δ ∧ f.Conservative Γ Δ ∧
      ∀ i, Countermodel (logged Tag) Γ i → Countermodel cert Δ (f.sentence i) := by
  intro cert sign Δ f
  have reduce : sign.Interprets Γ Δ :=
    fun z h => sign.image_interprets Γ z ((models_assume z).mp h).1
  have expand : sign.Expands Γ Δ := by
    intro e h
    refine ⟨(e,stamp), (models_assume _).mpr ⟨(sign.models_image _).mpr h, e.property⟩, rfl⟩
  have first := conservative tag Γ
  exact ⟨(archive Tag).compose_interprets sign
      (((Translation.conservative_iff Γ Γ (archive Tag)).mp first).1) reduce,
    (archive Tag).compose_conservative sign first (sign.conservative_of_expansions reduce expand),
    fun _ => sign.expand_countermodel expand⟩

-- On the atomic language, citing an assumption is a complete proof system
-- on both sides. A second sound system with no rules loses even this inference.
example {Tag : Type u} (tag : Tag) (Γ : Theory Bool) (i : Bool) (mem : Γ i) :
    let silent : Calculus Bool := fun _ _ => False
    (archive Tag).ProofConservative cite cite Γ Γ ∧ Sound (logged Tag) silent ∧
      ¬ (archive Tag).ProofConservative cite silent Γ Γ := by
  intro silent
  have src : Complete filed cite := fun Δ _ h => h Δ (fun _ a => a)
  exact ⟨(archive Tag).proof_conservative (conservative tag Γ)
    (fun _ _ => premise) src (fun _ _ => premise) (complete tag),
    fun _ _ h => h.elim, fun k => (k i).mp mem⟩

-- With all predicates available, one can exclude precisely the missing case.
-- The same reduct then fails to reflect consequence, even with a tag available.
example (Tag : Type u) :
    let rich : Satisfaction (Intension Case) Case := fun m p => p m
    let view : Satisfaction (Intension Case) (Entry Tag) := fun e p => p e.val.1
    let f : Translation rich view := ⟨id, fun e => e.val.1, fun _ _ => Iff.rfl⟩
    let Γ : Theory (Intension Case) := fun _ => False
    f.Interprets Γ Γ ∧ ¬ f.Conservative Γ Γ := by
  intro rich view f Γ
  have isolate : Translation.Isolates rich Γ :=
    fun m _ => ⟨fun z => z ≠ m, fun n => n rfl, fun _ _ h => Classical.byContradiction h⟩
  refine ⟨fun _ _ _ h => h.elim, fun h => ?_⟩
  have expand := ((Translation.expansion_iff isolate Γ f).mp h).2
  obtain ⟨e,_,eq⟩ := expand (fun _ => False) (fun _ a => a.elim)
  obtain ⟨i,yes⟩ := e.property
  exact (congrFun eq i).mp yes

-- All four truth combinations occur initially. A nonempty archive retains the
-- joint witness and both single-deletion witnesses but loses the fourth cell.
example {Tag : Type u} (tag : Tag) :
    let P := fun m : Case => m true
    let Q := fun m : Case => m false
    let f := (archive Tag).reduct
    Independent P Q ∧ ¬ Independent (P ∘ f) (Q ∘ f) ∧
      MinimalSufficient (fun _ : Entry Tag => True) (pairFamily (P ∘ f) (Q ∘ f))
        (fun e => ∀ i, f e i) := by
  intro P Q f
  let one : Bool → Case := fun i j => i = j
  let witness : Bool → Entry Tag := fun i => ⟨(one i,tag),i,rfl⟩
  have all : Independent P Q :=
    ⟨⟨⟨one true,rfl,Ne.symm Bool.false_ne_true⟩, ⟨one false,rfl,Bool.false_ne_true⟩⟩,
      ⟨fun _ => True,trivial,trivial⟩, fun _ => False,id,id⟩
  refine ⟨all, fun h => ?_, ?_⟩
  · have lost : occupies (P ∘ f) (Q ∘ f) .neither :=
      (matrix_iff _ _ .Independent).mp h .neither
    obtain ⟨e,noP,noQ⟩ := lost
    obtain ⟨i,yes⟩ := e.property
    cases i
    · exact noQ yes
    · exact noP yes
  · apply (minimalSufficient_pair_iff_of_exact _).mpr
    · exact ⟨⟨⟨⟨(fun _ => True,tag),true,trivial⟩,trivial⟩,trivial,trivial⟩,
        ⟨⟨⟨witness true,trivial⟩,rfl,Ne.symm Bool.false_ne_true⟩,
         ⟨⟨witness false,trivial⟩,rfl,Bool.false_ne_true⟩⟩⟩
    · intro e
      exact ⟨fun h i => by cases i; exact h.2; exact h.1, fun h => ⟨h true,h false⟩⟩

-- Observational equivalence is an S5 frame. For a fixed report to be
-- necessary whenever it holds, it must admit an exact reading on observations.
example {W B : Type} (observe : W → B) (p : Intension W) :
    let R : Relation W := fun x y => observe x = observe y
    Frame.S5 R ∧ (Entails p (Box R p) ↔ ∃ q : B → Prop, Equivalent p (q ∘ observe)) := by
  intro R
  let a : Alignment W W B := ⟨id,observe⟩
  refine ⟨(Frame.s5_iff R).mpr ⟨(Frame.t_iff R).mpr (fun _ => rfl),
    (Frame.five_iff R).mpr (fun _ _ _ e d => Eq.trans (Eq.symm e) d)⟩, ?_⟩
  exact Iff.trans
    (show Entails p (Box R p) ↔ Determines observe p from
      ⟨fun h x y e => propext ⟨fun yes => h x yes y e, fun yes => h y yes x e.symm⟩,
       fun d x yes y e => (d x y e).mp yes⟩)
    (a.representable_iff p).symm

-- The same tag may accompany either single report. Even an arbitrary
-- recoding of the tag cannot recover which observer filed.
example {Tag : Type u} {Code : Type} (tag : Tag) (encode : Tag → Code) :
    ¬ Determines (fun e : Entry Tag => encode e.val.2) (fun e => logged Tag e true) := by
  let single : Bool → Entry Tag := fun i => ⟨(fun j => j = i,tag),i,rfl⟩
  exact transfer_failure (record := fun _ => tag) (answer := fun i => true = i) single
    (Determines.post (fun _ => tag) encode) (Determines.refl _)
    (Determines.refute_verdict (x := true) (y := false) rfl rfl (Ne.symm Bool.false_ne_true))

end PhilLibTest.ClientContract
