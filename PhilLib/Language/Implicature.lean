import PhilLib.Language.SpeechActs

/-!
# Quantity reasoning and its limits

Treat the competing utterances and the speaker's assertion standard as
parameters. Not being in a position to assert an alternative can fall short
of being in a position to assert its negation. The difference matters for
cancellation and for symmetric alternatives.
-/

namespace PhilLib.Language.Implicature

open Comparison SpeechActs

variable {W : Type}

/-- The second proposition entails the first with a failed converse. -/
def Stronger (p q : Intension W) := Entails q p ∧ ¬ Entails p q

/-- The move passes the stipulated test and no relevant strictly stronger
alternative passes it. Equal and incomparable alternatives are ignored. -/
def Choice (p : Intension W) (relevant allowed : Intension W → Prop) :=
  allowed p ∧ ∀ q, relevant q → Stronger p q → ¬ allowed q

/-- Enlarging the alternative set makes the choice constraint harder to meet. -/
theorem fewer_alternatives (p : Intension W) {small large : Intension W → Prop}
    (h : Implies small large) : Implies (Choice p large) (Choice p small) :=
  fun _ ok => ⟨ok.1, fun q e => ok.2 q (h q e)⟩

/-- The quantity constraint considered with a single salient stronger alternative. -/
theorem singleton_iff {p q : Intension W} (h : Stronger p q) :
    Equivalent (Choice p (fun u => u = q)) (fun a => a p ∧ ¬ a q) := by
  intro a
  refine ⟨fun ok => ⟨ok.1, ok.2 q rfl h⟩, fun k => ⟨k.1, ?_⟩⟩
  rintro _ rfl _
  exact k.2

/-- A nonempty information state for the speaker. No factivity assumption is built in. -/
structure View (W : Type) where
  possible : Intension W
  inhabited : ∃ w, possible w

/-- All live possibilities support the proposition. -/
def Believes (s : View W) (p : Intension W) := Entails s.possible p

/-- The speaker lacks belief in a stronger alternative. -/
def Weak (q : Intension W) (s : View W) := ¬ Believes s q

/-- The speaker believes that the stronger alternative is false. -/
def Strong (q : Intension W) (s : View W) := Believes s (fun w => ¬ q w)

/-- The speaker has a settled opinion on the alternative. -/
def Settled (q : Intension W) (s : View W) := Believes s q ∨ Strong q s

/-- Belief in the negation excludes belief in the alternative, given consistency. -/
theorem strong_weak (q : Intension W) : Implies (Strong q) (Weak q) := by
  intro s h b
  obtain ⟨w, e⟩ := s.inhabited
  exact h w e (b w e)

/-- Decisiveness about the alternative is exactly the extra condition
for the weak exclusion to license the stronger conclusion. -/
theorem opinionated_iff (q : Intension W) :
    Equivalent (Settled q) (fun s => Weak q s ↔ Strong q s) := by
  intro s
  constructor
  · exact fun h => ⟨fun e => h.resolve_left e, strong_weak q s⟩
  · intro h
    exact (Classical.em (Believes s q)).imp_right h.mp

/-- On the belief norm, quantity gives the strong reading exactly when the
speaker believes the weak utterance and believes the stronger one false,
provided the stronger alternative is settled. -/
theorem quantity_iff {p q : Intension W} (h : Stronger p q) :
    Equivalent (fun s => Choice p (fun u => u = q) (Believes s) ∧ Settled q s)
      (fun s => Believes s p ∧ Strong q s) := by
  intro s
  constructor
  · rintro ⟨c, settled⟩
    have pair := (singleton_iff h _).mp c
    exact ⟨pair.1, ((opinionated_iff q s).mp settled).mp pair.2⟩
  · exact fun a => ⟨(singleton_iff h _).mpr ⟨a.1, strong_weak _ _ a.2⟩, .inr a.2⟩

/-- Recovering the actual negation from strong readings for all propositions
requires exactly that actuality is a live possibility. -/
theorem factive_iff (w : W) :
    Equivalent (fun s => ∀ q : Intension W, Strong q s → ¬ q w)
      (fun s => s.possible w) := by
  intro s
  constructor
  · exact fun h => Classical.byContradiction fun n =>
      h (fun u => ¬ s.possible u) (fun _ e a => a e) n
  · exact fun e _ h => h w e

/-- A single possibility settles all propositions. -/
def certain (w : W) : View W := ⟨fun u => u = w, w, rfl⟩

/-- Higher informativeness is unnecessary in a context with no live stronger
alternative, which permits belief in the stronger proposition. -/
theorem relevance_strict {p q : Intension W} (h : Stronger p q) (possible : ∃ w, q w) :
    Strict (fun s => Choice p (fun u => u = q) (Believes s))
      (fun s => Choice p (fun _ => False) (Believes s)) := by
  obtain ⟨u, qu⟩ := possible
  have yes : Believes (certain u) q := by rintro _ rfl; exact qu
  have counter : ∃ w, p w ∧ ¬ q w := not_implies_iff.mp h.2
  obtain ⟨w, pw, nq⟩ := counter
  refine ⟨fun s c => ⟨c.1, fun _ e => False.elim e⟩, ⟨certain u, ?_, ?_⟩,
    certain w, (singleton_iff h _).mpr ⟨?_, fun b => nq (b w rfl)⟩⟩
  · exact ⟨fun v e => h.1 _ (yes v e), fun _ a => False.elim a⟩
  · exact fun c => ((singleton_iff h _).mp c).2 yes
  · rintro _ rfl
    exact pw

/-- Which members of a fixed two-person group satisfy the predicate. -/
abbrev Outcome := Bool → Prop

/-- The literal existential assertion. -/
def someDo (w : Outcome) := ∃ i, w i

/-- Its universal competitor. -/
def allDo (w : Outcome) := ∀ i, w i

/-- The enriched assertion that some but not all do. -/
def someNotAll (w : Outcome) := someDo w ∧ ¬ allDo w

/-- A possibility in which both do. -/
def both : Outcome := fun _ => True

/-- A possibility in which only one does. -/
def one : Outcome := fun i => i = true

/-- Both the universal and the enriched existential strictly entail the literal content. -/
theorem competitors : Stronger someDo allDo ∧ Stronger someDo someNotAll := by
  refine ⟨⟨fun _ a => ⟨true, a true⟩, fun h => Bool.false_ne_true (h one ⟨true, rfl⟩ false)⟩,
    ⟨fun _ a => a.1, fun h => (h both ⟨true, trivial⟩).2 (fun _ => trivial)⟩⟩

/-- Leave open whether the universal is true, while supporting the existential. -/
def unsure : View Outcome := ⟨fun w => w = one ∨ w = both, one, .inl rfl⟩

/-- The unresolved case meets quantity even with both symmetric alternatives.
Neither strong exclusion follows. -/
theorem uncertainty :
    Choice someDo (fun q => q = allDo ∨ q = someNotAll) (Believes unsure) ∧
    ¬ Strong allDo unsure ∧ ¬ Strong someNotAll unsure := by
  refine ⟨⟨?_, ?_⟩, fun h => h both (.inr rfl) (fun _ => trivial),
    fun h => h one (.inl rfl) ⟨⟨true, rfl⟩, fun a => Bool.false_ne_true (a false)⟩⟩
  · rintro _ (rfl | rfl)
    · exact ⟨true, rfl⟩
    · exact ⟨true, trivial⟩
  · rintro _ (rfl | rfl) _ b
    · exact Bool.false_ne_true (b one (.inl rfl) false)
    · exact (b both (.inr rfl)).2 (fun _ => trivial)

/-- Strong exclusion strictly implies the weak exclusion of the universal. -/
theorem strong_strict : Strict (Strong allDo) (Weak allDo) := by
  refine ⟨strong_weak _, ⟨unsure, uncertainty.1.2 _ (.inl rfl) competitors.1,
    uncertainty.2.1⟩, certain one, ?_⟩
  rintro _ rfl a
  exact Bool.false_ne_true (a false)

/-- Strong exclusion of both symmetric alternatives conflicts with belief in
the assertion. Every pair is possible with a consistent speaker. -/
theorem symmetry_trilemma :
    Trilemma (fun s => Believes s someDo) (Strong allDo) (Strong someNotAll) := by
  refine ⟨⟨certain one, ?_, ?_⟩, ⟨certain both, ?_, ?_⟩,
    ⟨certain (fun _ => False), ?_, ?_⟩, ?_⟩
  · rintro _ rfl
    exact ⟨true, rfl⟩
  · rintro _ rfl h
    exact Bool.false_ne_true (h false)
  · rintro _ rfl
    exact ⟨true, trivial⟩
  · rintro _ rfl h
    exact h.2 fun _ => trivial
  · rintro _ rfl h
    exact h true
  · rintro _ rfl ⟨⟨_, e⟩, _⟩
    exact e
  · intro s h n m
    obtain ⟨w, e⟩ := s.inhabited
    exact m w e ⟨h w e, n w e⟩

/-- Explicitly adding the universal to the existential is consistent. The
corresponding conjunction entails the universal and no longer competes with it. -/
theorem explicit_cancellation :
    Compatible someDo allDo ∧ ¬ Stronger (fun w => someDo w ∧ allDo w) allDo ∧
    ¬ Entails someDo (fun w => ¬ allDo w) :=
  ⟨⟨both, ⟨true, trivial⟩, fun _ => trivial⟩, fun h => h.2 fun _ a => a.2,
    fun h => h both ⟨true, trivial⟩ (fun _ => trivial)⟩

open Gettier.Ford Gettier.Ford.World

/-- In the Ford model an unasserted alternative can be believed while failing
the knowledge norm. The bare quantity test is relative to the selected norm. -/
theorem norm_separation :
    Separates (fun p => Choice (fun _ => True) (fun q => q = p) (KnowledgeTest scene barcelona))
      (fun p => Choice (fun _ => True) (fun q => q = p) (BeliefTest scene barcelona)) := by
  have h : Stronger (fun _ => True) conclusion := by
    refine ⟨fun _ _ => trivial, fun a => ?_⟩
    have bad := a neither trivial
    simp [conclusion, owns] at bad
  exact ⟨conclusion, (singleton_iff h _).mpr
    ⟨⟨fun _ _ => trivial, fun _ _ => trivial⟩, not_known⟩,
    fun c => ((singleton_iff h _).mp c).2 lucky_truth.2.1⟩

end PhilLib.Language.Implicature
