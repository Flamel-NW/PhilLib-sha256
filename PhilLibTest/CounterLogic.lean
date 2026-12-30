import PhilLib

/-! Restriction and transport checks for logical, semantic and pragmatic cases. -/

namespace PhilLibTest.CounterLogic

open PhilLib

-- One accessible counterinstance already makes a Moore report executable and unsuccessful.
-- argument: announcement
example {W : Type} (R : Relation W) (p : Intension W) (w v : W)
    (h : R w v) (a : p w) (b : ¬ p v) :
    PublicAnnouncement.moore p R w ∧
    ¬ PublicAnnouncement.Successful R (PublicAnnouncement.moore p) :=
  ⟨⟨a,fun k => b (k v h)⟩,fun s => b ((PublicAnnouncement.moore_success_iff R p).mp s w a v h)⟩

section
open Language

-- Two kings suffice to reproduce both the scope split and the presupposition gap.
-- argument: king
example (G : Bool → Prop) :
    let F : Bool → Prop := fun _ => True
    ¬ The F G ∧ ¬ The F (fun x => ¬ G x) ∧ ¬ (presupposing F G).Defined := by
  intro F
  have fail : ¬ Language.Unique F := by
    rintro ⟨x,_,only⟩
    exact Bool.false_ne_true ((only false trivial).trans (only true trivial).symm)
  exact ⟨(gap G fail).1,(gap (fun x => ¬ G x) fail).1,(gap G fail).2⟩

-- No object predicate can reproduce a guise-sensitive response, even with just one referent.
-- argument: venus
example : ¬ ∃ p : Unit → Prop, ∀ g, Venus.recognized g = p (Venus.denote g) := by
  rintro ⟨p,h⟩
  exact Venus.recognition_not_extensional fun s t e => by rw [h,h,e]

end

-- A solution admissible under both three-valued policies would have to be both gap and glut.
-- argument: liar
example (v : ManyValued.Value) (h : Truth.Liar v) (k : ManyValued.Allows .k3 v) :
    ¬ ManyValued.Allows .lp v :=
  fun l => ((Truth.k3_iff v).mp ⟨h,k⟩).1 (((Truth.lp_iff v).mp ⟨h,l⟩).1)

-- One step forces a shared boundary even for an arbitrary family of precisifications.
-- argument: sorites
example {W : Type} (p : W → Nat → Prop) (h : ∀ w, p w 0 ∧ ¬ p w 1) :
    ∃ i, i < 1 ∧ ∀ w, p w i ∧ ¬ p w (i+1) :=
  ⟨0,by decide,h⟩

-- Replacing the dead end with a constant successor preserves failure of T despite seriality.
-- argument: t
example : ∃ r : Relation Bool, Frame.Serial r ∧ ¬ Frame.T r :=
  ⟨fun _ v => v = true,fun _ => ⟨true,rfl⟩,
    fun h => Bool.false_ne_true (h (fun v => v = true) false (fun _ => id))⟩

section
open Quantified

-- A growing edge separates Barcan from its converse until the reverse edge is added.
-- argument: barcan
example :
    let E : Domain Bool Bool := fun w x => x = false ∨ w = true
    let r : Relation Bool := fun w v => w = false ∧ v = true
    let both : Relation Bool := fun w v => r w v ∨ r v w
    ConverseBarcan r E ∧ ¬ Barcan r E ∧ ¬ ConverseBarcan both E := by
  intro E r both
  have bad : ¬ E false true := by decide
  have good : E true true := .inr rfl
  exact ⟨(converse_iff r E).mpr fun _ _ h _ _ => .inr h.2,
    fun h => bad ((barcan_iff r E).mp h _ _ ⟨rfl,rfl⟩ true good),
    fun h => bad ((converse_iff both E).mp h _ _ (.inr ⟨rfl,rfl⟩) true good)⟩
end

-- Recovering only the membership verdict at the shared code already yields the diagonal.
-- argument: law-v
example {D : Type} (e : (D → Prop) → D) :
    ¬ (∀ F G, e F = e G → (F (e G) ↔ G (e G))) := by
  intro h
  let d : D → Prop := fun x => ∃ F, e F = x ∧ ¬ F x
  have n : ¬ d (e d) := by
    rintro ⟨F,a,b⟩
    exact b ((h F d a).mpr ⟨F,a,b⟩)
  exact n ⟨d,rfl,n⟩

-- No reduct identifying two letters can realize a world distinguishing the pair.
-- argument: merging
example {W : Type} (m : Modal.Model Bool W) (w : W)
    (a : m.valuation true w) (b : ¬ m.valuation false w) :
    ¬ ∃ n : Modal.Model Unit W, Modal.reduct (fun _ : Bool => .atom ()) n = m := by
  rintro ⟨_,rfl⟩
  exact b a

-- Any two distinct elements transport the diagonal witness to an arbitrary domain.
-- argument: quantifier-order
example {D : Type} (x y : D) (ne : x ≠ y) :
    let m := Language.Monadic.expandRelations (fun _ : Empty => fun _ : D => False)
      (fun _ : Unit => @Eq D)
    FO.holds D m (Language.Monadic.dependent ()) ∧ ¬ FO.holds D m (Language.Monadic.uniform ()) := by
  have h := Language.Monadic.orders (fun _ : Empty => fun _ : D => False) (fun _ : Unit => @Eq D) ()
  refine ⟨h.2.mpr (fun z => ⟨z,rfl⟩),fun u => ?_⟩
  obtain ⟨_,w⟩ := h.1.mp u
  exact ne ((w x).trans (w y).symm)

-- Enlarging the inner range to include the term repairs both rules at a fixed assignment.
-- argument: empty-term
example {L : FO.Signature} {V D : Type} (m : FO.Model L D) (ρ : V → D)
    (E : D → Prop) (t : FO.Term L V) (h : ¬ E (FO.value m ρ t)) :
    let E' := fun x => E x ∨ x = FO.value m ρ t
    ¬ FO.Free.UI E m ρ t ∧ FO.Free.UI E' m ρ t ∧ FO.Free.EG E' m ρ t :=
  ⟨fun u => h ((FO.Free.ui_iff E m ρ t).mp u),
    (FO.Free.ui_iff _ m ρ t).mpr (.inr rfl),(FO.Free.eg_iff _ m ρ t).mpr (.inr rfl)⟩

-- A common top and two incomparable successors suffice for the diamond separation.
-- argument: information-growth
example {W : Type} (s : IPC.Base W) (w x y z : W) (top : ∀ u, s.val u z)
    (a : s.val w x) (b : s.val w y) (c : ¬ s.val x y) (d : ¬ s.val y x) :
    IPC.WeakEM s ∧ ¬ IPC.Prelinearity s :=
  ⟨(IPC.weak_iff s).mpr fun _ _ _ _ _ => ⟨z,top _,top _⟩,
    fun h => ((IPC.prelinearity_iff s).mp h _ _ _ a b).elim c d⟩

-- The same serial nonreflexive frame separates KD45 validation from S4 validation.
-- argument: axiom-inclusion
example : ∃ r : Relation Bool, Modal.Validates Unit .kd45 r ∧ ¬ Modal.Validates Unit .s4 r :=
  ⟨fun _ v => v = true,(Modal.kd45_frames () _).mpr
    ⟨fun _ => ⟨true,rfl⟩,fun _ _ _ _ h => h,fun _ _ _ _ h => h⟩,
    fun h => Bool.false_ne_true (((Modal.s4_frames () _).mp h).refl false)⟩

section
open Language.Transmission

-- A single path to the disputed use suffices for incompatibility, without global rootedness.
-- argument: borrowing
example {X D : Type} (h : History X D) (F : X → D → Prop) (x : X) (d : D)
    (path : Origin h x d) (wrong : ¬ F x d) (r : X → D) (localRule : Local h r) :
    ¬ Identifies F r := by
  intro desc
  have p := (desc x).1
  rw [propagation h r localRule x d path] at p
  exact wrong p
end

section
open Language Language.Projection

-- A false first conjunct screens an actual empty description only in the forward order.
-- argument: filtering
example {D : Type} (G : D → Prop) :
    let v := (assertion False,presupposing (fun _ => False) G)
    Forward v ∧ ¬ Backward v ∧ Settled v := by
  intro v
  have fail : ¬ (presupposing (fun _ => False) G).Defined :=
    (gap G (fun ⟨_,h,_⟩ => h)).2
  exact ⟨.inr (.inl id),fun h => fail (((middle_iff _).mp h).1),.inr (.inl id)⟩
end

section
open Relevance

-- A second letter supplies an irrelevant excluded middle for any vocabulary containing a pair.
-- argument: sharing
example {A : Type} (x y : A) (ne : x ≠ y) :
    ¬ Theorem (.imp (.atom x) (.disj (.atom y) (.neg (.atom y)))) := by
  intro h
  obtain ⟨a,e,k⟩ := variable_sharing (.atom x,.disj (.atom y) (.neg (.atom y))) h
  exact ne ((show a = x from e).symm.trans (k.elim id id))
end

section
open ManyValued

-- A glut with a false-only consequent defeats LP and FDE detachment, and failure requires a glut.
-- argument: detach
example :
    let v : Bool → Value := fun x => ⟨x = true,True⟩
    (∀ x, Allows .lp (v x) ∧ Allows .fde (v x)) ∧
    (eval v (.atom true)).pos ∧ (eval v (material (.atom true) (.atom false))).pos ∧
    ¬ (eval v (.atom false)).pos ∧
    ∀ {A : Type} (u : A → Value) (a b : Formula A), (eval u a).pos →
      (eval u (material a b)).pos → ¬ (eval u b).pos → Truth.Glut (eval u a) :=
  ⟨fun _ => ⟨.inr trivial,trivial⟩,rfl,.inl trivial,Bool.false_ne_true,
    fun _ _ _ p m n => ⟨p,Or.resolve_right m n⟩⟩
end

-- A successful everywhere-nonempty choice on possible antecedents can still miss the actual point.
-- argument: ck
example : ∃ s : Counterfactual.Selection Bool,
    CK.Success s ∧ (∀ w p, (∃ v, p v) → ∃ v, s w p v) ∧ ¬ CK.Centered s := by
  let s : Counterfactual.Selection Bool := fun _ p v => p v ∧ (p true → v = true)
  refine ⟨s,fun _ _ _ h => h.1,?_,fun h => Bool.false_ne_true ((h false (fun _ => True) trivial).2 trivial)⟩
  rintro w p ⟨v,h⟩
  by_cases t : p true
  · exact ⟨true,t,fun _ => rfl⟩
  · exact ⟨v,h,fun k => (t k).elim⟩

section
open Defeasible BeliefRevision

-- A surviving old choice plus one newly promoted point refutes the rule even without success.
-- argument: promotion
example {W : Type} (s : Change W) (p q : Intension W) (a b : W)
    (best : s p a) (kept : q a) (new : s (expand p q) b) (notOld : ¬ s p b) :
    ¬ Rational s := by
  intro h
  exact notOld (h p q (s p) (fun no => no a best kept) (fun _ => id) b new)
end

section
open LTL

-- Appending one true successor swaps the strong-next verdict at the former last instant.
-- argument: final
example (n : Nat) (p : Intension Nat) (h : p (n+1)) :
    ¬ Next (through n) p n ∧ WeakNext (through n) p n ∧ Next (through (n+1)) p n :=
  ⟨fun e => Nat.not_succ_le_self _ e.1,fun _ => h,Nat.le_refl _,h⟩
end

-- The isolated singleton event detects a missing comparison without inventory assumptions.
-- argument: disconnected
example {T : Type} (r : Relation T) (u t : T) (ne : t ≠ u)
    (left : ¬ r u t) (right : ¬ r t u) : ¬ Tense.Ever r (fun x => x = u) t := by
  rintro (⟨_,e,rfl⟩|e|⟨_,e,rfl⟩)
  · exact left e
  · exact ne e
  · exact right e

section
open Language.InferentialRole

-- Soundness for only the two exchanged licenses already transports role agreement.
-- argument: roles
example {S W : Type} (r : Practice S) (v : S → Intension W) (x y : S)
    (a : r.allows x y → Entails (v x) (v y)) (b : r.allows y x → Entails (v y) (v x))
    (s : SameRole r (x,y)) : SameTruth v (x,y) := by
  obtain ⟨i,j⟩ := (role_iff r _).mp s
  exact fun w => ⟨a i w,b j w⟩
end

section
open Language.FixedPointTruth Language.RevisionTruth ManyValued

-- Dropping consistency adds a distinct transparent valuation for the self-denying name.
-- argument: truth-hierarchy
example : ∃ v u, Transparent denial v ∧ Transparent denial u ∧ v () ≠ u () := by
  refine ⟨fun _ => ⟨True,True⟩,fun _ => ⟨False,False⟩,
    (denial_iff _).mpr (.inr ⟨trivial,trivial⟩),(denial_iff _).mpr (.inl ⟨id,id⟩),?_⟩
  exact fun e => Eq.mp (congrArg Value.pos e) trivial

-- On a bounded initial segment the largest report exactly fixes the common settling time.
-- argument: revision
example (n k : Nat) :
    (∀ i, i ≤ k → (stage reports n i).pos) ↔ k < n :=
  ⟨fun h => (report_stage n k).mp (h k (Nat.le_refl _)),
    fun h i e => (report_stage n i).mpr (Nat.lt_of_le_of_lt e h)⟩
end

section
open Language.Implicature

-- Weak exclusion of each side of a partition blocks strong exclusion of either side.
-- argument: scalar
example {W : Type} (s : View W) (p q r : Intension W)
    (a : Believes s p) (split : ∀ w, p w → q w ∨ r w) (x : Weak q s) (y : Weak r s) :
    ¬ Strong q s ∧ ¬ Strong r s :=
  ⟨fun h => y fun w e => (split w (a w e)).resolve_left (h w e),
    fun h => x fun w e => (split w (a w e)).resolve_right (h w e)⟩
end

section
open Witnesses IPC

-- Directed extensions prevent a branch-dependent obstruction to naming an irrefutable witness.
-- argument: delayed-witness
example {W D A : Type} {s : Base W} (v : Valuation s A) (p : Family D A) (w : W)
    (join : ∀ x y, s.val w x → s.val w y → ∃ z, s.val x z ∧ s.val y z)
    (h : Irrefutable v p w) : Named v p w := by
  obtain ⟨x,e,d,f⟩ := (dense v p w).mp h w (s.property.refl w)
  refine ⟨d,fun y g n => ?_⟩
  obtain ⟨z,a,b⟩ := join x y e g
  exact n z b (persistence v _ a f)
end

section
open Counterfactual

-- At a true antecedent weak centering closes the existence gap in excluded middle.
-- argument: no-selection
example {W : Type} (s : Selection W) (w : W) (p : Intension W) (c : CK.Centered s)
    (h : CEM s w p) (a : p w) : ∀ v, s w p v ↔ v = w := by
  intro v
  exact ⟨fun e => (cem_iff_atMostOne ..).mp h v w e (c w p a),fun e => e.symm ▸ c w p a⟩
end

section
open Modal

-- A proper image can reflect global truth when the omitted point copies a represented point.
-- argument: omitted-world
example (v : Unit → Prop) :
    let m : Model Unit Unit := ⟨Eq,fun a _ => v a⟩
    let n : Model Unit Bool := ⟨Eq,fun a _ => v a⟩
    (¬ ∃ w : Unit, (fun _ : Unit => false) w = true) ∧
      ∀ p, global Unit m p ↔ global Bool n p := by
  intro m n
  have each (b : Bool) : BoundedMap m n (fun _ => b) :=
    ⟨fun _ _ => Iff.rfl,fun _ _ _ => rfl,fun w _ e => ⟨w,rfl,e⟩⟩
  exact ⟨fun ⟨_,e⟩ => Bool.false_ne_true e,fun p =>
    ⟨fun h b => ((each b).local_iff p ()).mp (h ()),
     fun h w => ((each false).local_iff p w).mpr (h false)⟩⟩
end

section
open Closeness

-- With a possible antecedent, disagreement at the false consequent alone detects nonattainment.
-- argument: unattained-minimum
example {W : Type} (r : Order W) (p : Intension W) (live : ∃ w, p w) :
    (Minima r p (fun _ => False) → Sphere r p (fun _ => False)) ↔ Limit r p := by
  refine ⟨fun h _ => Classical.byContradiction fun n => ?_,fun l m => ?_⟩
  · rcases h (fun u near => n ⟨u,near⟩) with bad | ⟨x,a,k⟩
    · exact bad live
    · exact k x a (r.refl x)
  · obtain ⟨x,e⟩ := l live
    exact (m x e).elim
end

section
open MixedStandards ManyValued

-- An identity sequent survives strict-to-tolerant checking but fails its reversal.
-- argument: mixed-designation
example {A : Type} (p : Formula A) :
    let s : Sequent A := ⟨[p],p⟩
    Mixed strictTruth tolerant s ∧ ¬ Mixed tolerant strictTruth s := by
  intro s
  refine ⟨?_,fun h => (ts_empty s).mp h⟩
  exact (st_iff s).mpr fun _ _ ok => ok p (by simp [s])
end

section
open Language.MaterialInference

-- A singleton basis requirement is both necessary and sufficient to recover the full practice.
-- argument: joint-material-license
example {S : Type} (m : Practice S) :
    (∀ Γ, (generated (unary m)).gives Γ = m.gives Γ) ↔
    (∀ Γ p, m.gives Γ p → ∃ a, Γ a ∧ m.gives (fun x => x = a) p) := by
  constructor
  · intro agree Γ p h
    rw [← agree Γ] at h
    exact h
  · exact fun h Γ => funext fun p => propext ⟨lower m Γ p,h Γ p⟩
end

section
open Language.Uptake

-- Keeping both command and request live repairs retention while leaving recognition false.
-- argument: mistaken-force
example :
    let h := heard True true .request
    let u := {h with
      live := fun m => h.live m ∨ m = h.intended
      nonempty := ⟨h.intended,.inr rfl⟩}
    Content u ∧ u.live u.intended ∧ ¬ Recognized u := by
  intro h u
  refine ⟨?_,.inr rfl,fun k => ?_⟩
  · rintro m (e | rfl)
    · exact content True true .request m e
    · rfl
  · have bad := k ⟨.request,h.intended.content⟩ (.inl rfl)
    cases bad
end

section
open Language.Implicature Language.SecondaryImplicature

-- One asserted point outside every competitor restores simultaneous strong exclusions.
-- argument: secondary-competitors
example {W : Type} (p : Intension W) (A : Intension W → Prop)
    (w : W) (a : p w) (b : ∀ q, A q → ¬ q w) :
    ∃ s, Primary p A s ∧ ∀ q, A q → Strong q s := by
  let s : View W := ⟨fun x => x = w,w,rfl⟩
  have k : ∀ q, A q → Strong q s := fun q e x same => same.symm ▸ b q e
  exact ⟨s,⟨fun x e => e.symm ▸ a,fun q e => strong_weak _ _ (k q e)⟩,k⟩
end

section
open Defeasible BeliefRevision

-- The Makinson edge transports to any larger carrier retaining the three distinct roles.
-- argument: makinson-edge
example {W : Type} (x y z : W) (d : x ≠ y) (e : z ≠ x) (f : z ≠ y) :
    let s := minimal (fun a b => a = x ∧ b = y)
    Disjunctive s ∧ ¬ Rational s := by
  intro s
  constructor
  · intro p q c a
    by_cases r : p x
    · exact .inl fun w h => a w ⟨.inl h.1,fun u _ k => h.2 u (k.1.symm ▸ r) k⟩
    · refine .inr fun w h => a w ⟨.inr h.1,?_⟩
      rintro u (hp|hq) k
      · exact r (k.1 ▸ hp)
      · exact h.2 u hq k
  · intro h
    let p : Intension W := fun _ => True
    let q : Intension W := fun v => v ≠ x
    let c : Intension W := fun v => v ≠ y
    have zBest : s p z := ⟨trivial,fun _ _ k => f k.2⟩
    have old : Accept s p c := fun u b eq => b.2 x trivial ⟨rfl,eq⟩
    have new : s (expand p q) y := ⟨⟨trivial,Ne.symm d⟩,fun u b k => b.2 k.1⟩
    exact h p q c (fun n => n z zBest e) old y new rfl
end

end PhilLibTest.CounterLogic
