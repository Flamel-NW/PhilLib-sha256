import PhilLib.Metaphysics.Qualities
import PhilLib.Logic.Determination

/-!
# Substance, sortal reidentification and qualitative change

A stage is a dated record of a bearer. No commitment to temporal parts is
needed. The sortal tests (same F as) are separate from the qualitative
inventory. See the distinctions between phase and substance sortals in
*Substance* §3.3.
-/

namespace PhilLib.Substance

open Comparison

variable {S B T K Q : Type}

/-- One record per bearer and date at most. Each sortal criterion relates
only instances of that sortal and never joins different bearers. -/
structure History (S B T K Q : Type) where
  bearer : S → B
  date : S → T
  unique : ∀ s t, bearer s = bearer t → date s = date t → s = t
  kind : S → K → Prop
  sameAs : K → S → S → Prop
  sound : ∀ k s t, sameAs k s t → kind s k ∧ kind t k ∧ bearer s = bearer t
  has : S → Q → Prop

/-- Every pair of records of the same bearer passes some sortal criterion. -/
def SomeSortal (m : History S B T K Q) :=
  ∀ s t, m.bearer s = m.bearer t → ∃ k, m.sameAs k s t

/-- Every sortal applying at one record must reidentify its bearer at
every other record of that bearer. -/
def AllSortals (m : History S B T K Q) :=
  ∀ s t, m.bearer s = m.bearer t → ∀ k, m.kind s k → m.sameAs k s t

/-- Each record falls under at least one of the supplied sortals. -/
def Classified (m : History S B T K Q) := ∀ s, ∃ k, m.kind s k

/-- Sortal membership remains fixed throughout each represented career. -/
def Stable (m : History S B T K Q) := Determines m.bearer m.kind

/-- No missed link between two manifestations of the same bearer under the same kind. -/
def Complete (m : History S B T K Q) :=
  ∀ k s t, m.kind s k → m.kind t k → m.bearer s = m.bearer t → m.sameAs k s t

/-- A sortal can cease to apply despite continuity of the bearer. -/
def Phase (m : History S B T K Q) :=
  ∃ s t k, m.bearer s = m.bearer t ∧ m.kind s k ∧ ¬ m.kind t k

/-- A criterion works throughout each career exactly when the sortals are
stable and the test misses no pair of matching instances. -/
theorem all_iff :
    Equivalent (AllSortals (S := S) (B := B) (T := T) (K := K) (Q := Q))
      (fun m => Stable m ∧ Complete m) := by
  intro m
  constructor
  · intro h
    refine ⟨?_, fun k s t p _ e => h s t e k p⟩
    intro s t e
    funext k
    exact propext ⟨fun a => (m.sound _ _ _ (h _ _ e k a)).2.1,
      fun a => (m.sound _ _ _ (h _ _ e.symm k a)).2.1⟩
  · rintro ⟨h, c⟩ s t e k a
    exact c _ _ _ a ((congrFun (h s t e) k).mp a) e

/-- If all supplied tests work throughout a career, the existential
condition adds precisely classification of every record. -/
theorem classification_iff :
    Equivalent (restrict (AllSortals (S := S) (B := B) (T := T) (K := K) (Q := Q)) SomeSortal)
      (restrict AllSortals Classified) := by
  intro m
  constructor
  · intro h s
    obtain ⟨k, a⟩ := h s s rfl
    exact ⟨k, (m.val.sound k s s a).1⟩
  · intro h s t e
    obtain ⟨k, a⟩ := h s
    exact ⟨k, m.property s t e k a⟩

/-- Reidentification by at least one sortal recovers the bearer equivalence relation. -/
theorem some_iff (m : History S B T K Q) :
    SomeSortal m ↔ ∀ s t, m.bearer s = m.bearer t ↔ ∃ k, m.sameAs k s t :=
  ⟨fun h s t => ⟨h s t, fun ⟨_, a⟩ => (m.sound _ _ _ a).2.2⟩, fun h s t => (h s t).mp⟩

/-- A phase predicate rules out treating every supplied kind as a substance sortal. -/
theorem phase_excludes {m : History S B T K Q} (p : Phase m) : ¬ AllSortals m := by
  obtain ⟨s, t, k, e, a, b⟩ := p
  exact fun h => b (m.sound _ _ _ (h s t e k a)).2.1

/-- Two dates and two enduring bearers. The first coordinate is the date.
The first sortal applies always. The optional phase sortal applies only at the first date. -/
def careers (phase : Bool) (f : Bool × Bool → Q → Prop) :
    History (Bool × Bool) Bool Bool Bool Q where
  bearer := Prod.snd
  date := Prod.fst
  unique _ _ h e := Prod.ext e h
  kind s k := k = false ∨ phase = true ∧ s.1 = false
  sameAs k s t := (k = false ∨ phase = true ∧ s.1 = false) ∧
    (k = false ∨ phase = true ∧ t.1 = false) ∧ s.2 = t.2
  sound _ _ _ := id
  has := f

/-- The first sortal reidentifies throughout the careers whatever happens to the qualities. -/
theorem careers_some (phase : Bool) (f : Bool × Bool → Q → Prop) :
    SomeSortal (careers phase f) :=
  fun _ _ h => ⟨false, .inl rfl, .inl rfl, h⟩

/-- Omitting phase predicates allows both reidentification principles. -/
theorem careers_all (f : Bool × Bool → Q → Prop) : AllSortals (careers false f) := by
  intro s t e k a
  exact ⟨a, .inl (a.resolve_right fun h => Bool.false_ne_true h.1), e⟩

/-- With classification guaranteed, the universal requirement strictly
strengthens the existential one as soon as phase predicates are admitted. -/
theorem sortal_strict :
    Strict (restrict (Classified (S := Bool × Bool) (B := Bool) (T := Bool)
      (K := Bool) (Q := Bool)) AllSortals) (restrict Classified SomeSortal) := by
  let f := fun _ : Bool × Bool => fun _ : Bool => True
  have c (b) : Classified (careers b f) := fun _ => ⟨false, .inl rfl⟩
  have p : Phase (careers true f) :=
    ⟨(false, false), (true, false), true, rfl, .inr ⟨rfl, rfl⟩,
      fun h => h.elim (fun e => Bool.false_ne_true e.symm)
        (fun e => Bool.false_ne_true e.2.symm)⟩
  exact ⟨fun m h => (classification_iff ⟨m.val, h⟩).mpr m.property,
    ⟨⟨_, c true⟩, careers_some _ _, phase_excludes p⟩, ⟨⟨_, c false⟩, careers_all f⟩⟩

/-- A test of qualitative constancy across all records of the same bearer. -/
def Unchanging (m : History S B T K Q) := Determines m.bearer m.has

/-- A test of reidentification by qualitative profile alone. -/
def ByProfile (m : History S B T K Q) := Determines m.has m.bearer

/-- Equality of qualitative inventories is both necessary and sufficient for persistence. -/
def ProfileCriterion (m : History S B T K Q) :=
  ∀ s t, m.bearer s = m.bearer t ↔ m.has s = m.has t

/-- The profile criterion needs both invariance and separation. -/
theorem profile_iff :
    Equivalent (ProfileCriterion (S := S) (B := B) (T := T) (K := K) (Q := Q))
      (fun m => Unchanging m ∧ ByProfile m) :=
  fun _ => ⟨fun h => ⟨fun s t => (h s t).mp, fun s t => (h s t).mpr⟩,
    fun h s t => ⟨h.1 s t, h.2 s t⟩⟩

/-- Read each stage as the bearer of a bundle of its then current qualities. -/
def bundles (m : History S B T K Q) : Qualities.Model S Q :=
  ⟨m.has, ⟨Eq, Eq.refl, Eq.symm, Eq.trans⟩⟩

/-- Stage-level bundle extensionality requires recovering the date as well as the bearer. -/
theorem bundle_iff :
    Equivalent (fun m : History S B T K Q => Qualities.BundleIdentity (bundles m))
      (fun m => ByProfile m ∧ Determines m.has m.date) := by
  intro m
  have eq := Predication.profile_determines_iff m.has (id : S → S)
  constructor
  · intro h
    have recover := eq.mpr h
    exact ⟨recover.trans (Determines.post id m.bearer),
      recover.trans (Determines.post id m.date)⟩
  · rintro ⟨b, d⟩
    exact eq.mp (fun s t e => m.unique s t (b s t e) (d s t e))

/-- Under the universal sortal requirement, qualitative constancy and
qualitative separation are independent. Each stage has a nonempty inventory. -/
theorem qualities_independent :
    Independent
      (restrict (fun m : History (Bool × Bool) Bool Bool Bool (Bool × Bool) =>
        AllSortals m ∧ Qualities.NoBare (bundles m)) Unchanging)
      (restrict (fun m => AllSortals m ∧ Qualities.NoBare (bundles m)) ByProfile) := by
  let h (f : Bool × Bool → Bool × Bool) := careers false (fun s q => f s = q)
  have adm (f) : AllSortals (h f) ∧ Qualities.NoBare (bundles (h f)) :=
    ⟨careers_all _, fun s => ⟨f s, rfl⟩⟩
  have decode (f : Bool × Bool → Bool × Bool) (s t)
      (e : (h f).has s = (h f).has t) : f s = f t := (congrFun e (f t)).mpr rfl
  refine ⟨⟨⟨⟨_, adm (fun _ => (false, false))⟩, fun _ _ _ => rfl,
    fun b => Bool.false_ne_true (b (false, false) (false, true) rfl)⟩,
    ⟨⟨_, adm id⟩, ?_, ?_⟩⟩, ⟨⟨_, adm (fun s => (false, s.2))⟩, ?_, ?_⟩,
    ⟨⟨_, adm (fun s => (s.1, false))⟩, ?_, ?_⟩⟩
  · exact fun s t e => congrArg Prod.snd (decode id s t e)
  · exact fun a => Bool.false_ne_true
      (congrArg Prod.fst (decode id _ _ (a (false, false) (true, false) rfl)))
  · exact fun _ _ e => congrArg (fun b q => (false, b) = q) e
  · intro s t e
    have eq := congrArg Prod.snd (decode (fun p => (false, p.2)) s t e)
    exact eq
  · exact fun a => Bool.false_ne_true (congrArg Prod.fst
      (decode (fun s => (s.1, false)) _ _ (a (false, false) (true, false) rfl)))
  · exact fun b => Bool.false_ne_true (b (false, false) (false, true) rfl)

end PhilLib.Substance
