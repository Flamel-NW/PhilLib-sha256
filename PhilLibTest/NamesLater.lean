import PhilLib

namespace PhilLibTest.NamesLater
open PhilLib

-- An inquiry supplies a nonempty method only after we filter for both eligibility and validity.
-- vocabulary: Secure
example {P : Type} (i : Title.Inquiry P) (p : P) :
    Title.Secure i p ↔ Statute.Secure
      (⟨fun h => i.eligible h ∧ Title.Valid h, i.viable⟩ : Statute.Method (Title.History P))
      (fun h => Title.Entitled h.claimant h.origin h.log p) :=
  ⟨fun a h b => a h b.1 b.2, fun a h e v => a h ⟨e, v⟩⟩

-- Treat histories as the speaker's live possibilities and eventuality as the alternative.
-- vocabulary: Settled
example {T H : Type} (c : Time.Cone T H) (p : Intension T) :
    Time.Settled c p ↔ Language.Implicature.Settled (Time.Along c p)
      ⟨fun _ => True, c.inhabited.elim fun h => ⟨h, trivial⟩⟩ :=
  ⟨Or.imp (fun a h _ => a h) (fun a h _ => a h),
   Or.imp (fun a h => a h trivial) (fun a h => a h trivial)⟩

-- Every occupied person-date pair has a witness, leaving only uniqueness to check.
-- vocabulary: Single
example {S L : Type} (date : S → Nat) (person : S → L) :
    PersonalIdentity.Single date person ↔
      ∀ x, Counterfactual.Single x (fun _ => True)
        (fun a _ b => date a = date b ∧ person a = person b) := by
  constructor
  · exact fun h x => ⟨x, ⟨rfl, rfl⟩, fun y e => (h x y e.1 e.2).symm⟩
  · intro h x y hd hp
    obtain ⟨_, _, unique⟩ := h x
    exact (unique x ⟨rfl, rfl⟩).trans (unique y ⟨hd, hp⟩).symm

-- A consequence calculus that uses one licensed premise represents the original soundness test.
-- vocabulary: Sound
example {S W : Type} (r : Language.InferentialRole.Practice S) (v : S → Intension W) :
    Language.InferentialRole.Sound r v ↔
      Semantics.Sound (fun w p => v p w) (fun Γ q => ∃ p, Γ p ∧ r.allows p q) := by
  constructor
  · rintro h Γ q ⟨p, hp, allowed⟩ w m
    exact h p q allowed w (m p hp)
  · intro h p q allowed w hp
    apply h (fun x => x = p) q ⟨p, rfl, allowed⟩ w
    rintro _ rfl
    exact hp

-- The same carrier lets the first coordinate pass factuality while observation status fails it.
-- vocabulary: State
example : RestrictedFitch.Factual (Coherence.triple true .first) ∧
    ¬ RestrictedFitch.Factual (Coherence.triple true .second) :=
  ⟨fun _ _ _ => Iff.rfl, fun h => Bool.false_ne_true ((h true true false).mp rfl)⟩

-- Conditional success checks revision success separately at every base world.
-- vocabulary: Success
example {W : Type} (s : Counterfactual.Selection W) :
    CK.Success s ↔ ∀ w, BeliefRevision.Success (s w) := Iff.rfl

-- The aggregate preserves total comparisons while forgetting who receives the goods.
-- vocabulary: Total
example : let summarize : Distribution.Allocation → Population.Population :=
      fun x => ⟨2, Distribution.sum x, by decide⟩
    (∀ x y, Distribution.Total x y ↔ Population.Total (summarize x) (summarize y)) ∧
    ∃ x y, summarize x = summarize y ∧ Distribution.Maximin x y :=
  ⟨fun _ _ => Iff.rfl, (1, 1), (0, 2), rfl, Nat.zero_lt_succ 0⟩

-- Taking the truth profile as extension uses factivity to obtain an actual difference.
-- vocabulary: Twins
example {X P M : Type} (s : Evidence.Profile X P M) (h : Evidence.Twins s) :
    Language.Externalism.Twins
      (⟨s.mental, s.knows, s.trueAt⟩ : Language.Externalism.Profile X M (P → Prop) (P → Prop)) := by
  obtain ⟨x, y, p, same, known, fails⟩ := h
  refine ⟨x, y, same, ?_⟩
  intro e
  exact fails (Eq.mp (congrFun e p) (s.factive x p known))

-- Even a real difference in truth profiles can go entirely unknown.
-- vocabulary: Twins
example : let s : Evidence.Profile Bool Unit Unit :=
      ⟨fun _ => (), fun x _ => x = true, fun _ _ => False, fun _ _ => False,
        fun _ _ h => h.elim⟩
    Language.Externalism.Twins
      (⟨s.mental, s.knows, s.trueAt⟩ : Language.Externalism.Profile Bool Unit
        (Unit → Prop) (Unit → Prop)) ∧ ¬ Evidence.Twins s := by
  intro s
  refine ⟨⟨true, false, rfl, ?_⟩, ?_⟩
  · intro e
    exact Bool.false_ne_true (Eq.mp (congrFun e ()) rfl)
  · rintro ⟨_, _, _, _, h, _⟩
    exact h

-- At a world representing a date, the proposed edge supplies the missing existence clause.
-- vocabulary: UniqueAt
example {W S : Type} (a : Worlds.Atlas W S) (date : S → Nat) (r : Relation S)
    (w : W) (x y : S) (scope : ∀ z, a.member w z ↔ date y = date z) :
    PersonalIdentity.UniqueAt date r x y ↔ r x y ∧ Counterpart.UniqueAt a x w r := by
  constructor
  · rintro ⟨edge, unique⟩
    exact ⟨edge, fun b c hb hc rb rc =>
      (unique b ((scope b).mp hb) rb).symm.trans (unique c ((scope c).mp hc) rc)⟩
  · rintro ⟨edge, unique⟩
    exact ⟨edge, fun z hz rz => unique y z ((scope y).mpr rfl) ((scope z).mpr hz) edge rz⟩

-- The Ford reduction preserves the disjunction but can lose the Barcelona fact itself.
-- vocabulary: World
example : (∀ w : FalseLemmas.Cities.World,
      Gettier.Ford.conclusion (FalseLemmas.Cities.collapse w) ↔
        FalseLemmas.Cities.claim .barcelona w) ∧
    ¬ Determines FalseLemmas.Cities.collapse (fun w => w.location = .barcelona) := by
  refine ⟨fun w => (FalseLemmas.Cities.collapse_preserves w).2, ?_⟩
  intro h
  have e := h ⟨True, False, .barcelona⟩ ⟨True, False, .boston⟩
    (by simp [FalseLemmas.Cities.collapse])
  have bad : FalseLemmas.Cities.City.boston = .barcelona := Eq.mp e rfl
  cases bad

-- Reversal cannot distinguish temporal directions when the input is agreement on past and law.
-- vocabulary: access
example {H P L F A : Type} (m : Histories.Model H P L F A) :
    Tense.access (Histories.access m) .past = Tense.access (Histories.access m) .future := by
  funext i j
  exact propext (eq_comm (a := Histories.base m j) (b := Histories.base m i))

-- The disfavored state retains prior mass while the biased belief relation excludes it.
-- vocabulary: biased
example : 0 < (Agreement.Example.biased true).weight false ∧ ¬ Epistemology.biased true false :=
  ⟨by decide, Bool.false_ne_true⟩

-- Taking the strict part at one base point retains ties as mutual weak comparisons.
-- vocabulary: byRank
example {W : Type} (rank : W → W → Nat) (w x y : W) :
    let r := (Closeness.byRank rank w).le
    let s := SocialChoice.byRank (rank w)
    (s x y ↔ r x y ∧ ¬ r y x) ∧ (r x y ↔ ¬ s y x) := by
  change (rank w x < rank w y ↔ rank w x ≤ rank w y ∧ ¬ rank w y ≤ rank w x) ∧
    (rank w x ≤ rank w y ↔ ¬ rank w y < rank w x)
  omega

open scoped Classical

-- Read both evidence counts for the row selected by a proposition at a given world.
-- vocabulary: complement
example {W : Type} (p : Intension W) (w : W) (t : Confirmation.Table) :
    let row := fun (u : Confirmation.Table) (q : Intension W) =>
      if q w then (u.a, u.b) else (u.c, u.d)
    row (Confirmation.complement t) p = row t (BeliefRevision.complement p) := by
  intro row
  by_cases h : p w <;> simp [row, h, BeliefRevision.complement, Confirmation.complement]

-- A date-preserving map from fission to a rebuild can send a branch outside repair continuity.
-- vocabulary: date
example : let ship : PersonalIdentity.Split.Stage → Theseus.Stage 1 true :=
      fun s => match s with
      | none => Theseus.start 1 true
      | some true => Theseus.finish 1 true
      | some false => .reconstructed rfl
    (∀ s, Theseus.date (ship s) = PersonalIdentity.Split.date s) ∧
    PersonalIdentity.Continuous PersonalIdentity.Split.fork none (some false) ∧
    ¬ PersonalIdentity.Continuous Theseus.Repair (ship none) (ship (some false)) := by
  intro ship
  refine ⟨?_, .direct ⟨rfl, by decide⟩, ?_⟩
  · rintro (_ | (_ | _)) <;> rfl
  · intro path
    have bad := (Theseus.repair_successor (n := 1) (by decide) (ship (some false))).mp
      ⟨rfl, path⟩
    cases bad

-- Encoding the referent as an object loses exactly the guise distinction used in recognition.
-- vocabulary: denote
example {W : Type} (w : W) :
    let d := fun g => Language.Character.denote (.object (Language.Venus.denote g)) w
    d = Language.Venus.denote ∧ ¬ Determines d Language.Venus.recognized :=
  ⟨rfl, Language.Venus.recognition_not_extensional⟩

-- Fixing the treatment equation preserves each intervention but changes natural observations.
-- vocabulary: direct
example : let m := Causation.asModel Causation.Examples.direct
    (∀ x, Science.intervene x m = Science.intervene x Science.direct) ∧
    Science.observe m false ≠ Science.observe Science.direct false :=
  ⟨fun _ => rfl, by decide⟩

end PhilLibTest.NamesLater

namespace PhilLibTest.MoreLater
open PhilLib

-- A sentence true at every relation and world survives every truthful self-announcement.
-- vocabulary: Sentence
example {W : Type} (p : PublicAnnouncement.Sentence W)
    (h : Language.Character.Everywhere (p : Language.Character.Sentence (Relation W) W)) :
    ∀ r, PublicAnnouncement.Successful r p :=
  fun r w _ => h (PublicAnnouncement.restrict r (p r)) w

-- A contingent fact can survive its own announcement despite failing at another world.
-- vocabulary: Sentence
example : let p := PublicAnnouncement.fact (fun w : Bool => w = true)
    (∀ r, PublicAnnouncement.Successful r p ∧ p r true) ∧
    ¬ Language.Character.Everywhere (p : Language.Character.Sentence (Relation Bool) Bool) :=
  ⟨fun _ => ⟨fun _ h => h, rfl⟩, fun h => Bool.false_ne_true (h (fun _ _ => True) false)⟩

-- The shared grammar preserves the normative point verdict when all atomic supports are classical.
-- vocabulary: Sentence
example {A N : Type} (p : Language.FixedPointTruth.Sentence A N) (w : NormEmbedding.Point A N) :
    ManyValued.eval (Language.TruthConditions.crisp ∘ NormEmbedding.combine w) p =
      Language.TruthConditions.crisp (NormEmbedding.admits (p : NormEmbedding.Sentence A N) w) :=
  Language.TruthConditions.classical_eval _ _

-- Modal stability of each bearer claim requires exactly edge agreement plus availability.
-- vocabulary: Stable
example {W D : Type} (r : Relation W) (b : W → Option D) :
    (∀ x, Ontological.Stable r (fun w => b w = some x)) ↔
    Language.PartialDesignation.Stable r b ∧ Language.PartialDesignation.Available r b := by
  constructor
  · intro h
    exact ⟨fun w v edge x y hw hv => Option.some.inj ((h x w hw v edge).symm.trans hv),
      fun w v edge x hw => ⟨x, h x w hw v edge⟩⟩
  · rintro ⟨agrees, live⟩ x w hw v edge
    obtain ⟨y, hy⟩ := live w v edge x hw
    rw [agrees w v edge x y hw hy]
    exact hy

-- A missing bearer preserves agreement on jointly defined edges while blocking propagation.
-- vocabulary: Stable
example : let b : Bool → Option Unit := fun w => if w then some () else none
    let r : Relation Bool := fun _ _ => True
    Language.PartialDesignation.Stable r b ∧ ¬ Ontological.Stable r (fun w => b w = some ()) :=
  ⟨fun _ _ _ _ _ _ _ => rfl, fun h => by cases h true rfl false trivial⟩

open PersonalIdentity

-- Omitting the middle stage preserves reachability between retained stages but creates a direct link.
-- vocabulary: Stage
example : let embed : Split.Stage → DelayedSplit.Stage := fun x => match x with
      | none => .original
      | some false => .left
      | some true => .right
    (∀ x y, Split.fork x y ↔ Continuous DelayedSplit.link (embed x) (embed y)) ∧
    Split.fork none (some false) ∧ ¬ DelayedSplit.link (embed none) (embed (some false)) := by
  intro embed
  refine ⟨?_, ⟨rfl, by decide⟩, by simp [embed, DelayedSplit.link]⟩
  intro x y
  constructor
  · rintro ⟨rfl, ne⟩
    rcases y with _ | (_ | _)
    · exact False.elim (ne rfl)
    · exact continuous_transitive DelayedSplit.link _ .middle _
        DelayedSplit.local_failure.1.1 DelayedSplit.local_failure.2.1.1
    · exact .direct (.inl ⟨rfl, .inr rfl⟩)
  · intro path
    have lt := continuous_forward _ _ DelayedSplit.forward _ _ path
    rcases x with _ | (_ | _) <;> rcases y with _ | (_ | _) <;>
      simp [embed, DelayedSplit.date, Split.fork] at lt ⊢

-- Agreement on observed answers becomes satisfiability after adding the observations as new premises.
-- vocabulary: Theory
example {S Q A : Type} (sat : Semantics.Satisfaction S (Q → A)) (Γ : Semantics.Theory S)
    (i : Science.Adequacy.Inquiry Q A) :
    let t : Science.Adequacy.Theory Q A := Semantics.Models sat Γ
    let f : FolkTheory.Theory Q A :=
      ⟨fun m => t m ∧ ∀ q, i.observed q → m q = i.actual q, fun _ => True⟩
    let joint : Semantics.Satisfaction (S ⊕ Q) (Q → A) :=
      fun m => Sum.elim (sat m) (fun q => m q = i.actual q)
    let premises : Semantics.Theory (S ⊕ Q) := Sum.elim Γ i.observed
    (Science.Adequacy.ConfirmedData i t ↔ FolkTheory.Successful f) ∧
    (FolkTheory.Successful f ↔ Semantics.Satisfiable joint premises) := by
  intro t f joint premises
  refine ⟨Iff.rfl, ?_⟩
  constructor
  · rintro ⟨m, models, agrees⟩
    refine ⟨m, ?_⟩
    rintro (s | q)
    · exact models s
    · exact agrees q
  · rintro ⟨m, h⟩
    exact ⟨m, fun s => h (.inl s), fun q => h (.inr q)⟩

-- The same admissible assignments can give opposite judgments of reduction under different recognition tests.
-- vocabulary: Theory
example : let t : Science.Adequacy.Theory Unit Unit := fun _ => True
    let f : FolkTheory.Theory Unit Unit := ⟨t, fun _ => True⟩
    let g : FolkTheory.Theory Unit Unit := ⟨t, fun _ => False⟩
    f.realizes = g.realizes ∧ FolkTheory.Reduced () f ∧ ¬ FolkTheory.Reduced () g :=
  ⟨rfl, ⟨(), ⟨⟨id, trivial⟩, fun _ _ => rfl⟩, trivial⟩, fun ⟨_, _, h⟩ => h⟩

-- On available plans, one common cost and a cost per plan reproduce uniform and generic dependence.
-- vocabulary: Uniform
example {E A : Type} (m : Prevention.Menu E A) (e : E) :
    let occurs := fun a (_ : Bool) => m.available e a
    let cost := fun a (kind : Bool) => if kind then m.loss e a else m.harm e a
    (Prevention.Uniform m e ↔ Dependence.Uniform true cost occurs) ∧
    (Prevention.Costly m e ↔ Dependence.Generic true cost occurs) := by
  intro occurs cost
  constructor
  · constructor
    · rintro (loss | harm)
      · exact ⟨true, fun a live => ⟨live, loss a live⟩⟩
      · exact ⟨false, fun a live => ⟨live, harm a live⟩⟩
    · rintro ⟨(_ | _), h⟩
      · exact .inr fun a live => (h a live).2
      · exact .inl fun a live => (h a live).2
  · constructor
    · intro h a live
      exact (h a live).elim (fun loss => ⟨true, live, loss⟩) (fun harm => ⟨false, live, harm⟩)
    · intro h a live
      obtain ⟨(_ | _), _, paid⟩ := h a live
      · exact .inr paid
      · exact .inl paid

end PhilLibTest.MoreLater
