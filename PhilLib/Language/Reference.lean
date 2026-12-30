import PhilLib.Logic.Basic
import PhilLib.Logic.Determination

/-!
# Reference and definite descriptions

We use a fixed domain and total reference functions. Modes of presentation have a separate type
to distinguish cognitive value from reference. Descriptions receive a quantificational analysis.
-/

namespace PhilLib.Language

variable {W D S : Type}

/-- A rigid designator keeps its referent across worlds in a fixed domain. -/
def Rigid (a : W → D) := ∀ w v, a w = a v

/-- Two rigid designators that co-refer in any one world co-refer throughout. -/
theorem necessary_identity {a b : W → D} (ha : Rigid a) (hb : Rigid b)
    {w : W} (e : a w = b w) : Valid (fun v => a v = b v) :=
  fun v => (ha v w).trans (e.trans (hb w v))

/-- Actual co-reference need not be necessary when one designator can vary. -/
theorem contingent_coreference :
    ∃ a b : Bool → Bool, Rigid a ∧ a true = b true ∧ ¬ Valid (fun w => a w = b w) := by
  refine ⟨fun _ => true, id, fun _ _ => rfl, rfl, ?_⟩
  intro h
  have bad : true = false := h false
  cases bad

/-- Every extensional property of objects permits substitution of co-referring terms. -/
theorem substitutable (denote : S → D) (pred : D → Prop) :
    Determines denote (fun s => pred (denote s)) :=
  Determines.post denote pred

namespace Venus

/-- Two modes of presentation of the same referent. -/
inductive Guise where
  | morning | evening
  deriving DecidableEq

/-- Two modes of presentation refer to the same object in a one-object Venus model. -/
def denote : Guise → Unit := fun _ => ()
/-- The observer recognizes the morning guise alone. -/
def recognized : Guise → Prop := fun s => s = .morning

/-- The subject recognizes only the morning star. Reference alone cannot recover recognition. -/
theorem recognition_not_extensional : ¬ Determines denote recognized :=
  Determines.refute_verdict (x := .morning) (y := .evening) rfl rfl (by simp [recognized])

end Venus

/-- On Russell's analysis, exactly one object satisfies F and that object satisfies G. -/
def The (F G : D → Prop) : Prop :=
  ∃ x, F x ∧ (∀ y, F y → y = x) ∧ G x

/-- Exactly one individual satisfies the description. -/
def Unique (F : D → Prop) : Prop := ∃ x, F x ∧ ∀ y, F y → y = x

/-- Given a unique instance, the quantificational analysis reduces to predication about it. -/
theorem the_iff {F G : D → Prop} {x : D} (hx : F x) (hu : ∀ y, F y → y = x) :
    The F G ↔ G x := by
  constructor
  · rintro ⟨y, hy, _, hg⟩
    exact hu y hy ▸ hg
  · exact fun hg => ⟨x, hx, hu, hg⟩

/-- Wide-scope negation covers both failure of uniqueness or existence and failure of predication. -/
theorem scope_negation (F G : D → Prop) :
    ¬ The F G ↔ ¬ Unique F ∨ The F (fun x => ¬ G x) := by
  constructor
  · intro h
    rcases Classical.em (Unique F) with ⟨x, hx, hu⟩ | hn
    · exact .inr ⟨x, hx, hu, fun hg => h ⟨x, hx, hu, hg⟩⟩
    · exact .inl hn
  · rintro (hn | ⟨x, hx, hu, hg⟩) ht
    · obtain ⟨x, hx, hu, _⟩ := ht
      exact hn ⟨x, hx, hu⟩
    · exact hg ((the_iff hx hu).mp ht)

/-- With an empty description, sentential negation is true and predicate negation yields a false sentence. -/
theorem empty_description (F G : D → Prop) (empty : ∀ x, ¬ F x) :
    ¬ The F G ∧ ¬ The F (fun x => ¬ G x) := by
  constructor <;> rintro ⟨x, hx, _⟩ <;> exact empty x hx

end PhilLib.Language
