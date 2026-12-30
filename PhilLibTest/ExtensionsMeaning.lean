import PhilLib.Epistemology.CausalKnowledge
import PhilLib.Language.Designation
import PhilLib.Language.Transmission
import PhilLib.Metaphysics.Grounding
import PhilLib.Mind.Identity
import PhilLib.Mind.JointReference

/-!
# Extending the four comparisons of meaning and interpretation

Each section supplies information absent from the original comparison.
The results concern the specified enrichments of the models.
-/

namespace PhilLibTest.ExtensionsMeaning

open PhilLib Comparison

namespace Terms

open Worlds Counterpart Language.Designation Language.PartialDesignation

-- Terms may branch on one public yes/no observation at the evaluation world.
inductive Term (N : Type) where
  | name (n : N)
  | branch (yes no : Term N)

variable {N D : Type}

def select : Term N → Bool → N
  | .name n, _ => n
  | .branch yes _, true => select yes true
  | .branch _ no, false => select no false

-- The chosen name contributes a bearer only where its object exists.
noncomputable def bearer (a : Atlas Bool D) (y : D) (w : Bool) : Option D := by
  classical
  exact if a.member w y then some y else none

theorem bearer_iff (a : Atlas Bool D) (y z : D) (w : Bool) :
    bearer a y w = some z ↔ a.member w z ∧ y = z := by
  classical
  by_cases h : a.member w y
  · simp only [bearer, ite_eq_left h, Option.some.injEq]
    exact ⟨fun e => ⟨e ▸ h, e⟩, And.right⟩
  · simp only [bearer, ite_eq_right h]
    exact ⟨fun e => (by cases e), fun ⟨hz, e⟩ => (h (e.symm ▸ hz)).elim⟩

def Expressible (a : Atlas Bool D) (x : D) (C : Relation D)
    (names : N → D) (obs : Bool → Bool) :=
  ∃ t : Term N, Equivalent
    (Guarded (fun _ _ => True) (fun w => bearer a (names (select t (obs w))) w) false)
    (Must a C x)

theorem selection_iff (a : Atlas Bool D) (x : D) (C : Relation D)
    (names : N → D) (obs : Bool → Bool) :
    Expressible a x C names obs ↔
    ∃ t : Term N, ∀ w y, a.member w y → (names (select t (obs w)) = y ↔ C x y) := by
  unfold Expressible
  refine exists_congr fun t => ?_
  rw [graph_iff]
  constructor
  · intro h w y mem
    have k := (bearer_iff a (names (select t (obs w))) y w).symm.trans (h w y)
    exact ⟨fun e => (k.mp ⟨mem, e⟩).2, fun c => (k.mpr ⟨mem, c⟩).2⟩
  · intro h w y
    rw [bearer_iff]
    exact and_congr_right (h w y)

theorem expressible_iff (a : Atlas Bool D) (x : D) (C : Relation D)
    (names : N → D) (obs : Bool → Bool) (self : C x x) :
    Expressible a x C names obs ↔
      GuardedCode a x false C ∧ (∀ y, C x y → ∃ n, names n = y) ∧
      (obs false = obs true → StableCode a x false C) := by
  constructor
  · intro e
    obtain ⟨t, test⟩ := (selection_iff a x C names obs).mp e
    obtain ⟨s, code⟩ := e
    refine ⟨⟨_, code⟩, ?_, ?_⟩
    · intro y cy
      obtain ⟨w, m⟩ := a.covered y
      exact ⟨_, (test w y m).mpr cy⟩
    · intro same
      apply (stable_iff a x false self).mpr
      intro y cy
      obtain ⟨u, mu⟩ := a.covered y
      obtain ⟨v, mv⟩ := a.covered x
      have eq : obs u = obs v := by cases u <;> cases v <;> first | rfl | exact same | exact same.symm
      exact ((test u y mu).mpr cy).symm.trans
        ((congrArg (fun b => names (select t b)) eq).trans ((test v x mv).mpr self))
  · rintro ⟨g, named, stable⟩
    apply (selection_iff a x C names obs).mpr
    obtain ⟨home, hx⟩ := named x self
    by_cases same : obs false = obs true
    · refine ⟨.name home, fun w y _ => ?_⟩
      change names home = y ↔ C x y
      rw [hx]
      exact ⟨fun e => e ▸ self, fun cy => ((stable_iff a x false self).mp (stable same) y cy).symm⟩
    have chooseAt (w : Bool) : ∃ n, ∀ y, a.member w y → (names n = y ↔ C x y) := by
      by_cases existsHere : ∃ z, a.member w z ∧ C x z
      · obtain ⟨z, mz, cz⟩ := existsHere
        obtain ⟨n, en⟩ := named z cz
        refine ⟨n, fun y my => ?_⟩
        rw [en]
        exact ⟨fun e => e ▸ cz, fun cy => (guarded_iff a x false C).mp g w z y mz my cz cy⟩
      · refine ⟨home, fun y my => ?_⟩
        rw [hx]
        exact ⟨fun e => e ▸ self, fun cy => (existsHere ⟨y, my, cy⟩).elim⟩
    obtain ⟨l, left⟩ := chooseAt false
    obtain ⟨r, right⟩ := chooseAt true
    cases e : obs false <;> cases f : obs true
    · exact (same (e.trans f.symm)).elim
    · refine ⟨.branch (.name r) (.name l), ?_⟩
      intro w
      cases w <;> simp only [e, f, select] <;> assumption
    · refine ⟨.branch (.name l) (.name r), ?_⟩
      intro w
      cases w <;> simp only [e, f, select] <;> assumption
    · exact (same (e.trans f.symm)).elim

-- A single world test must separate the worlds whenever the subject changes bearer.
-- extension: counterpart-designation
example (a : Atlas Bool D) (x : D) (C : Relation D) (h : Lawful a C)
    (names : N → D) (obs : Bool → Bool) :
    Expressible a x C names obs ↔
      GuardedCode a x false C ∧ (∀ y, C x y → ∃ n, names n = y) ∧
      (obs false = obs true → StableCode a x false C) :=
  expressible_iff a x C names obs (h.self x)

-- Singleton worlds separate failure of observation from failure of the naming vocabulary.
-- extension: counterpart-designation
example :
    let a := singles Eq
    let c : Relation Bool := fun _ _ => True
    Lawful a c ∧ Expressible a false c id id ∧
      ¬ Expressible a false c id (fun _ => false) ∧
      ¬ Expressible a false c (fun _ : Unit => false) id := by
  intro a c
  have ok : Expressible a false c id id := by
    refine (selection_iff a false c id id).mpr ⟨.branch (.name true) (.name false), ?_⟩
    intro w y mem
    cases w <;> exact ⟨fun _ => trivial, fun _ => mem⟩
  refine ⟨⟨fun _ _ _ h k => Eq.trans h (Eq.symm k), fun _ => trivial,
    fun _ _ _ h k _ => Eq.trans (Eq.symm h) k⟩, ok, ?_, ?_⟩
  · intro e
    have stable := ((expressible_iff a false c _ _ trivial).mp e).2.2 rfl
    exact Bool.false_ne_true (((stable_iff a false false (C := c) trivial).mp stable) true trivial).symm
  · intro e
    obtain ⟨_, bad⟩ := ((expressible_iff a false c _ _ trivial).mp e).2.1 true trivial
    exact Bool.false_ne_true bad

-- Even complete naming and full discrimination cannot express two co-present counterparts.
-- extension: counterpart-designation
example : ¬ Expressible twins none matchTwin id id := by
  intro h
  have g := ((expressible_iff twins none matchTwin id id (.inl rfl)).mp h).1
  have unique := (guarded_iff twins none false matchTwin).mp g true
  exact Bool.false_ne_true (Option.some.inj (unique (some false) (some true) rfl rfl
    (.inr Bool.false_ne_true) (.inr Bool.false_ne_true)))

end Terms

namespace Ranges

open Inventory Quantified

variable {W D : Type}

theorem global_barcan_any (m : Model W D) (r : Relation W) (g : Global m) :
    Barcan r m.counts :=
  (barcan_iff r _).mpr fun w v _ x hx => g w x (m.supported v x hx)

theorem fixed_iff (m : Model W D) : ¬ Variation m ↔ Local m ∧ Global m := by
  constructor
  · intro h
    have both (w) := (joint_range_iff w m).mpr fun n => h ⟨w, n⟩
    exact ⟨fun w => (both w).1, fun w => (both w).2⟩
  · rintro ⟨l, g⟩ ⟨w, n⟩
    exact (joint_range_iff w m).mp ⟨l w, g w⟩ n

-- Barcan makes counted domains decrease along arbitrary finite directed paths.
theorem along {r : Relation W} (m : Model W D) (b : Barcan r m.counts)
    (u v : W) (h : Frame.Reach r u v) (x : D) : m.counts v x → m.counts u x := by
  induction h with
  | start => exact id
  | step _ edge ih => exact fun hv => ih ((barcan_iff r _).mp b _ _ edge x hv)

-- Two labels suffice to detect every obstruction to strong connectivity, even with inhabited ranges.
-- extension: quantified-inventories
example (r : Relation W) :
    (∀ m : Model W Bool, (∀ w, ∃ x, m.counts w x) → Barcan r m.counts → Global m) ↔
      ∀ w v, Frame.Reach r w v := by
  constructor
  · intro forces w v
    let e : Domain W Bool := fun u x => x = false ∨ Frame.Reach r u v
    have step (u z) (h : r u z) : Frame.Reach r z v → Frame.Reach r u v := by
      intro path
      induction path with
      | start => exact .step .start h
      | step _ edge ih => exact .step ih edge
    have b : Barcan r (localOnly e).counts := by
      apply (barcan_iff r _).mpr
      exact fun u z h _ k => k.imp_right (step u z h)
    have g := forces (localOnly e) (fun _ => ⟨false, .inl rfl⟩) b
    exact (g w true ⟨v, .inr .start⟩).resolve_left (Ne.symm Bool.false_ne_true)
  · rintro paths m _ b w x ⟨v, hv⟩
    exact along m b w v (paths w v) x (m.includes v x hv)

-- For two worlds and two labels even the occurrences in these witnesses are inhabited.
structure Situation where
  model : Model Bool Bool
  access : Relation Bool
  serial : Frame.Serial access
  present : ∀ w, ∃ x, model.occurs w x

def Test (l g b f : Prop) :=
  ∃ s : Situation, (∀ w, ∃ x, s.model.counts w x) ∧
    (Local s.model ↔ l) ∧ (Global s.model ↔ g) ∧
    (Barcan s.access s.model.counts ↔ b) ∧ (¬ Variation s.model ↔ f)

-- Switch between identity and universal access without changing the inventory.
theorem realize (l g b : Prop) (m : Model Bool Bool) (pop : ∀ w, ∃ x, m.occurs w x)
    (locality : Local m ↔ l) (broad : Global m ↔ g) (gb : g → b) :
    Test l g b (l ∧ g) := by
  have ranges (w : Bool) : ∃ x, m.counts w x := by
    obtain ⟨x, h⟩ := pop w
    exact ⟨x, m.includes _ _ h⟩
  have f := (fixed_iff m).trans (and_congr locality broad)
  by_cases pass : b
  · refine ⟨⟨m, Eq, fun w => ⟨w, rfl⟩, pop⟩, ranges, locality, broad, ⟨fun _ => pass, ?_⟩, f⟩
    intro _
    apply (barcan_iff Eq _).mpr
    exact fun w v e x h => e.symm ▸ h
  · refine ⟨⟨m, fun _ _ => True, fun w => ⟨w, trivial⟩, pop⟩, ranges, locality, broad,
      ⟨fun h => gb (broad.mp ((global_barcan m).mpr h)), fun h => (pass h).elim⟩, f⟩

-- The four predicates have exactly six possible truth patterns on serial inhabited models.
-- extension: quantified-inventories
example (l g b f : Prop) : Test l g b f ↔ (g → b) ∧ (f ↔ l ∧ g) := by
  constructor
  · rintro ⟨s, _, hl, hg, hb, hf⟩
    exact ⟨fun k => hb.mp (global_barcan_any _ _ (hg.mpr k)),
      hf.symm.trans ((fixed_iff _).trans (and_congr hl hg))⟩
  · rintro ⟨gb, hf⟩
    rw [propext hf]
    by_cases hl : l
    · by_cases hg : g
      · exact realize l g b (localOnly (fun _ _ => True)) (fun w => ⟨w, trivial⟩)
          ⟨fun _ => hl, fun _ _ _ e => e⟩ ⟨fun _ => hg, fun _ _ _ _ => trivial⟩ gb
      · refine realize l g b (localOnly Eq) (fun w => ⟨w, rfl⟩)
          ⟨fun _ => hl, fun _ _ _ e => e⟩ ⟨?_, fun h => (hg h).elim⟩ gb
        exact fun h => (Bool.false_ne_true (h false true ⟨true, rfl⟩)).elim
    · by_cases hg : g
      · refine realize l g b (total Eq) (fun w => ⟨w, rfl⟩)
          ⟨?_, fun h => (hl h).elim⟩ ⟨fun _ => hg, fun _ _ _ e => e⟩ gb
        exact fun h => (Bool.false_ne_true (h false true ⟨true, rfl⟩)).elim
      · let m : Model Bool Bool :=
          ⟨Eq, fun w x => w = x ∨ w = true, fun _ _ e => .inl e, fun _ x _ => ⟨x, rfl⟩⟩
        refine realize l g b m (fun w => ⟨w, rfl⟩)
          ⟨?_, fun h => (hl h).elim⟩ ⟨?_, fun h => (hg h).elim⟩ gb
        · exact fun h => (Bool.false_ne_true (h true false (.inr rfl)).symm).elim
        · intro h
          exact ((h false true ⟨true, rfl⟩).elim Bool.false_ne_true Bool.false_ne_true).elim

end Ranges

namespace Variations

open MindBody

variable {W D K : Type}

-- The selected worlds share their classification of kinds. Bearers may change.
structure Range (W D K : Type) where
  mental : K → Prop
  physical : K → Prop
  has : W → D → K → Prop
  material : W → D → Prop
  carrier : ∀ w x p, has w x p → physical p → material w x

def slice (a : Range W D K) (w : W) : MindBody.Inventory D K :=
  ⟨a.has w, a.mental, a.physical, a.material w, a.carrier w⟩

def pooled (a : Range W D K) : MindBody.Inventory (W × D) K :=
  ⟨fun z => a.has z.1 z.2, a.mental, a.physical, fun z => a.material z.1 z.2,
    fun z => a.carrier z.1 z.2⟩

-- A sufficient physical kind across the range works within each world and blocks cross-world duplicates.
-- extension: mental-inventory
example (a : Range W D K) (h : Realized (pooled a)) :
    (∀ w, Realized (slice a w)) ∧
      Determines (physicalProfile (pooled a)) (mentalProfile (pooled a)) := by
  refine ⟨?_, realization_determines _ h⟩
  intro w x p mp hx
  obtain ⟨q, phys, here, suff⟩ := h (w, x) p mp hx
  exact ⟨q, phys, here, fun y => suff (w, y)⟩

-- Each bearer keeps its physical kind while the mental instance switches bearers.
def exchange : Range Bool Bool (Option Bool) where
  mental p := p = none
  physical p := p ≠ none
  has w x p := p = some x ∨ (p = none ∧ x = w)
  material _ _ := True
  carrier _ _ _ _ _ := trivial

-- Both worlds contain a realized mental instance, yet the pooled physical profiles underdetermine it.
-- extension: mental-inventory
example :
    (∀ w, Realized (slice exchange w) ∧ Subject (slice exchange w) w) ∧
    ¬ Determines (physicalProfile (pooled exchange)) (mentalProfile (pooled exchange)) ∧
    ¬ Realized (pooled exchange) := by
  have gap : ¬ Determines (physicalProfile (pooled exchange)) (mentalProfile (pooled exchange)) := by
    intro h
    have same : physicalProfile (pooled exchange) (false, false) =
        physicalProfile (pooled exchange) (true, false) := by
      funext p
      apply propext
      simp [physicalProfile, pooled, exchange]
      exact fun ne eq => (ne eq).elim
    have bad : mentalProfile (pooled exchange) (true, false) none :=
      Eq.mp (congrFun (h _ _ same) none) ⟨rfl, .inr ⟨rfl, rfl⟩⟩
    exact Bool.false_ne_true (bad.2.resolve_left (by simp)).2
  refine ⟨fun w => ⟨?_, none, rfl, .inr ⟨rfl, rfl⟩⟩, gap,
    fun h => gap (realization_determines _ h)⟩
  intro x p mental hx
  change p = none at mental
  subst p
  have xw : x = w := (hx.resolve_left (by simp)).2
  refine ⟨some x, by simp [slice, exchange], .inl rfl, ?_⟩
  intro y hy
  have xy := Option.some.inj (hy.resolve_right (fun h => by cases h.1))
  exact .inr ⟨rfl, xy.symm.trans xw⟩

-- An explanation order is supplied separately. Its arrows require sufficiency in the selected range.
def Sound (m : MindBody.Inventory D K) (e : Relation K) :=
  ∀ p q, e p q → ∀ x, m.has x p → m.has x q

def Directed (m : MindBody.Inventory D K) (e : Relation K) :=
  ∀ x p, m.mental p → m.has x p → ∃ q, m.physical q ∧ m.has x q ∧ e q p

-- With disjoint kinds, realization characterizes existence of a sound strict ordering supporting every instance.
-- extension: mental-inventory
example (m : MindBody.Inventory D K) (disjoint : ∀ p, m.mental p → ¬ m.physical p) :
    Realized m ↔ ∃ e, Grounding.Strict e ∧ Sound m e ∧ Directed m e := by
  constructor
  · intro h
    let e : Relation K := fun q p =>
      m.physical q ∧ m.mental p ∧ ∀ x, m.has x q → m.has x p
    refine ⟨e, ⟨fun p edge => disjoint p edge.2.1 edge.1,
      fun _ p _ left right => (disjoint p left.2.1 right.1).elim⟩,
      fun _ _ edge => edge.2.2, ?_⟩
    intro x p mp hx
    obtain ⟨q, pq, hq, suff⟩ := h x p mp hx
    exact ⟨q, pq, hq, pq, mp, suff⟩
  · rintro ⟨e, _, sound, dir⟩ x p mp hx
    obtain ⟨q, pq, hq, edge⟩ := dir x p mp hx
    exact ⟨q, pq, hq, sound q p edge⟩

-- A single coextension admits two opposite nonempty sound orders with different explanatory verdicts.
-- extension: mental-inventory
example :
    ∃ e : Relation Bool, (∃ p q, e p q) ∧ Grounding.Strict e ∧
      Sound coinstantiated e ∧ Directed coinstantiated e ∧
      Grounding.Strict (fun x y => e y x) ∧ Sound coinstantiated (fun x y => e y x) ∧
      ¬ Directed coinstantiated (fun x y => e y x) := by
  let e : Relation Bool := fun x y => x = true ∧ y = false
  have strict : Grounding.Strict e :=
    ⟨fun _ k => Bool.false_ne_true (k.2.symm.trans k.1),
      fun _ _ _ a b => ⟨a.1, b.2⟩⟩
  refine ⟨e, ⟨true, false, rfl, rfl⟩, strict, fun _ _ _ _ h => h,
    fun _ _ hp hx => ⟨true, rfl, hx, rfl, hp⟩,
    ⟨strict.irrefl, fun _ _ _ a b => strict.trans _ _ _ b a⟩,
    fun _ _ _ _ h => h, ?_⟩
  intro h
  obtain ⟨_, _, _, edge⟩ := h true false rfl rfl
  exact Bool.false_ne_true edge.1

-- Literal identity can satisfy realization while a demand for an earlier distinct physical kind fails.
-- extension: mental-inventory
example : Realized common ∧ ¬ ∃ e, Grounding.Strict e ∧ Directed common e := by
  refine ⟨identity_realized _ common_identity.1, ?_⟩
  rintro ⟨e, strict, dir⟩
  obtain ⟨q, hq, _, edge⟩ := dir true true rfl rfl
  change q = true at hq
  exact strict.irrefl true (hq ▸ edge)

end Variations

namespace Acquisition

open FolkTheory Language.Transmission

variable {N D X : Type}

-- A term may be anchored to a particular use. Every assigned use must fit one common history.
def anchored (t : Theory N D) (h : History X D) (tag : N → Option X) : Theory N D where
  realizes f := t.realizes f ∧ ∃ r, Local h r ∧ ∀ n x, tag n = some x → f n = r x
  recognized := t.recognized

theorem inherited {t : Theory N D} {h : History X D} {tag : N → Option X}
    {n : N} {x : X} {d : D} {f : N → D}
    (fit : (anchored t h tag).realizes f) (marked : tag n = some x)
    (chain : Origin h x d) : f n = d := by
  obtain ⟨r, localFit, agrees⟩ := fit.2
  exact (agrees n x marked).trans (propagation _ _ localFit x d chain)

-- A chain suffices at this one use. A successful joint fit rules out conflicting origins there.
-- extension: theoretical-reference
example (t : Theory N D) (h : History X D) (tag : N → Option X)
    (n : N) (x : X) (marked : tag n = some x) (root : ∃ d, Origin h x d) (d : D) :
    Denotes n (anchored t h tag) d ↔ Successful (anchored t h tag) ∧ Origin h x d := by
  constructor
  · rintro ⟨⟨f, fit⟩, unique⟩
    obtain ⟨z, chain⟩ := root
    have zd := (inherited fit marked chain).symm.trans (unique f fit)
    exact ⟨⟨f, fit⟩, zd ▸ chain⟩
  · exact fun ⟨ok, chain⟩ => ⟨ok, fun _ fit => inherited fit marked chain⟩

-- Unique realization requires precisely success and agreement on the remaining unanchored terms.
-- extension: theoretical-reference
example (t : Theory N D) (h : History X D) (tag : N → Option X) (n : N)
    (roots : ∀ i x, tag i = some x → ∃ d, Origin h x d) :
    JointRefers n (anchored t h tag) ↔
      Successful (anchored t h tag) ∧ ∀ i, tag i = none → Refers i (anchored t h tag) := by
  rw [all_iff n]
  constructor
  · intro all
    obtain ⟨_, ok, _⟩ := all n
    exact ⟨ok, fun i _ => all i⟩
  · rintro ⟨ok, free⟩ i
    cases e : tag i with
    | none => exact free i e
    | some x =>
      obtain ⟨d, chain⟩ := roots i x e
      exact ⟨d, ok, fun _ fit => inherited fit e chain⟩

-- The two-term theory leaves both components open and recognizes both objects.
def loose : Theory Bool Bool := ⟨fun _ => True, fun _ => True⟩

def firstUse : Bool → Option Bool
  | false => some true
  | true => none

theorem chain : Origin relay true false := .pass (.start ⟨rfl, rfl⟩) ⟨rfl, rfl⟩

theorem fitRelay (f : Bool → Bool) (e : f false = false) :
    (anchored loose relay firstUse).realizes f := by
  refine ⟨trivial, fun _ => false, ⟨fun _ _ h => h.2.symm, fun _ _ _ => rfl⟩, ?_⟩
  intro n x tag
  cases n
  · exact e
  · cases tag

-- The second use inherits a recognized value for the first term while two assignments remain.
-- extension: theoretical-reference
example : ¬ Refers false loose ∧ Reduced false (anchored loose relay firstUse) ∧
    ¬ JointRefers false (anchored loose relay firstUse) := by
  refine ⟨?_, ⟨false, ⟨⟨id, fitRelay id rfl⟩, fun _ fit => inherited fit rfl chain⟩, trivial⟩, ?_⟩
  · intro h
    exact Bool.false_ne_true (((refers_iff false _).mp h).2 id (fun _ => true) trivial trivial)
  · intro h
    have eq := ((joint_iff false _).mp h).2 id (fun _ => false)
      (fitRelay id rfl) (fitRelay _ rfl)
    exact Bool.false_ne_true (congrFun eq true).symm

-- Anchoring both terms to the two linked uses admits one assignment and excludes every other one.
-- extension: theoretical-reference
example : JointDenotes false (anchored loose relay (fun n => some (!n))) false := by
  refine ⟨fun _ => false,
    ⟨trivial, fun _ => false, ⟨fun _ _ h => h.2.symm, fun _ _ _ => rfl⟩, fun _ _ _ => rfl⟩,
    rfl, ?_⟩
  intro f fit
  funext n
  cases n
  · exact inherited fit (n := false) rfl chain
  · exact inherited fit (n := true) (x := false) rfl (.start ⟨rfl, rfl⟩)

-- Historical and descriptive constraints are separately satisfiable and can jointly defeat reference.
-- extension: theoretical-reference
example :
    let t : Theory Bool Bool := ⟨fun f => f = (fun _ => true), fun _ => True⟩
    JointDenotes false t true ∧ Successful (anchored loose relay firstUse) ∧
      Failed (anchored t relay firstUse) := by
  intro t
  refine ⟨⟨fun _ => true, rfl, rfl, fun _ h => h⟩, ⟨id, fitRelay id rfl⟩, ?_⟩
  rintro ⟨f, fit⟩
  have value : f false = true := congrFun (show f = _ from fit.1) false
  exact Bool.false_ne_true ((inherited fit (n := false) rfl chain).symm.trans value)

variable {E : Type}

-- A borrowing is retained only if there is a nonempty route between the associated events.
def supported (h : History X D) (event : X → E) (cause : Relation E) : History X D :=
  ⟨h.dub, fun x y => h.borrows x y ∧ CausalKnowledge.Path cause (event x) (event y)⟩

-- A mediated origin requires a route from some actual dubbing within the proposed history.
-- extension: theoretical-reference
example (h : History X D) (event : X → E) (cause : Relation E) (x : X) (d : D)
    (path : Origin (supported h event cause) x d) :
    h.dub x d ∨ ∃ y, h.dub y d ∧ CausalKnowledge.Path cause (event y) (event x) := by
  induction path with
  | start hd => exact .inl hd
  | pass _ edge ih =>
    rcases ih with start | ⟨y, start, earlier⟩
    · exact .inr ⟨_, start, edge.2⟩
    · exact .inr ⟨y, start, earlier.append edge.2⟩

-- In the relay the theory remains satisfiable on either graph, and a route exactly decides reference.
-- extension: theoretical-reference
example (event : Bool → E) (cause : Relation E) :
    let t := anchored loose (supported relay event cause) firstUse
    Successful t ∧ (Refers false t ↔ CausalKnowledge.Path cause (event false) (event true)) := by
  intro t
  have fits (r : Bool → Bool) (initial : r false = false)
      (passes : CausalKnowledge.Path cause (event false) (event true) → r true = r false) :
      t.realizes (fun _ => r true) := by
    refine ⟨trivial, r, ⟨?_, ?_⟩, ?_⟩
    · rintro _ _ ⟨rfl, rfl⟩
      exact initial
    · rintro _ _ ⟨⟨rfl, rfl⟩, path⟩
      exact passes path
    · intro n x tag
      cases n
      · exact congrArg r (Option.some.inj tag)
      · cases tag
  have zero := fits (fun _ => false) rfl (fun _ => rfl)
  have ok : Successful t := ⟨_, zero⟩
  refine ⟨ok, ?_, ?_⟩
  · intro h
    apply Classical.byContradiction
    intro missing
    have one := fits id rfl (fun path => (missing path).elim)
    exact Bool.false_ne_true (((refers_iff false t).mp h).2 _ _ zero one)
  · intro path
    have origin : Origin (supported relay event cause) true false :=
      .pass (.start ⟨rfl, rfl⟩) ⟨⟨rfl, rfl⟩, path⟩
    exact ⟨false, ok, fun _ fit => inherited fit rfl origin⟩

end Acquisition

end PhilLibTest.ExtensionsMeaning
