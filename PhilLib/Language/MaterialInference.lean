import PhilLib.Language.InferentialRole

/-!
# What a single-premise representation leaves out

A practice can license conclusions from combinations of premises without
licensing them from any individual member. Antecedents are sets, so order
and repetition are immaterial in this reconstruction.
-/

namespace PhilLib.Language.MaterialInference

open Comparison InferentialRole

variable {S : Type}

/-- A practice of consequence with premise inclusion and generalized cut. -/
structure Practice (S : Type) where
  gives : (S → Prop) → S → Prop
  includePremise : ∀ Γ p, Γ p → gives Γ p
  compose : ∀ Γ Δ, Implies Δ (gives Γ) → Implies (gives Δ) (gives Γ)

/-- Increasing a body of premises preserves licenses. -/
theorem monotone (m : Practice S) {Γ Δ : S → Prop} (inc : Implies Γ Δ) :
    Implies (m.gives Γ) (m.gives Δ) :=
  m.compose Δ Γ (fun p hp => m.includePremise Δ p (inc p hp))

/-- Single-premise extraction discards the jointly licensed inferences. -/
def unary (m : Practice S) : InferentialRole.Practice S where
  allows p q := m.gives (fun x => x = p) q
  identity p := m.includePremise _ p rfl
  chain p q _ h k := m.compose (fun x => x = p) (fun x => x = q)
    (fun _ e => e.symm ▸ h) _ k

/-- A body of commitments contains everything licensed by its members. -/
def Closed (m : Practice S) (Γ : S → Prop) := Implies (m.gives Γ) Γ

/-- The license set of any premises is itself closed. -/
theorem close (m : Practice S) (Γ : S → Prop) : Closed m (m.gives Γ) :=
  m.compose Γ (m.gives Γ) (fun _ => id)

/-- All closed sets recover the whole practice, including joint licenses. -/
theorem representation (m : Practice S) (Γ : S → Prop) :
    Equivalent (m.gives Γ)
      (fun p => ∀ T, Closed m T → Implies Γ T → T p) :=
  fun p => ⟨fun h _ c i => c p (monotone m i p h),
    fun h => h _ (close m Γ) (m.includePremise Γ)⟩

/-- The least extension licenses every consequence supported by a single member. -/
def generated (r : InferentialRole.Practice S) : Practice S where
  gives Γ p := ∃ a, Γ a ∧ r.allows a p
  includePremise Γ p h := ⟨p,h,r.identity p⟩
  compose Γ Δ h p k := by
    obtain ⟨b,hb,e⟩ := k
    obtain ⟨a,ha,d⟩ := h b hb
    exact ⟨a,ha,r.chain a b p d e⟩

/-- The extraction recovers every original unary verdict. -/
theorem recovers (r : InferentialRole.Practice S) (a : S) :
    Equivalent (unary (generated r) |>.allows a) (r.allows a) := by
  intro b
  constructor
  · rintro ⟨x,(h : x = a),k⟩
    exact h ▸ k
  · exact fun h => ⟨a,rfl,h⟩

/-- No singleton-based license is lost in the original practice. -/
theorem lower (m : Practice S) (Γ : S → Prop) :
    Implies ((generated (unary m)).gives Γ) (m.gives Γ) := by
  rintro p ⟨a,h,k⟩
  exact monotone m (Γ := fun x => x = a) (fun _ e => e.symm ▸ h) p k

/-- Two material premises and their joint conclusion. -/
inductive Letter where
  | a | b | c
  deriving DecidableEq

open Letter

/-- Add the single rule from a and b together to c. -/
def paired : Practice Letter where
  gives Γ p := Γ p ∨ (Γ a ∧ Γ b ∧ p = c)
  includePremise _ _ h := .inl h
  compose Γ Δ h p k := by
    rcases k with e|⟨ha,hb,rfl⟩
    · exact h p e
    · exact .inr ⟨(h a ha).resolve_right (fun k => by cases k.2.2),
        (h b hb).resolve_right (fun k => by cases k.2.2),rfl⟩

/-- No single premise suffices for any distinct letter. -/
theorem singles (x : Letter) :
    Equivalent ((unary paired).allows x) (fun y => y = x) := by
  intro y
  refine ⟨?_, Or.inl⟩
  rintro (e|⟨ha,hb,_⟩)
  · exact e
  · cases ha.trans hb.symm

/-- Even with identical unary profiles, the generated practice misses a
joint consequence. The reverse separation is blocked by monotonicity. -/
theorem jointly_strict :
    Strict (fun t : (Letter → Prop) × Letter => (generated (unary paired)).gives t.1 t.2)
      (fun t => paired.gives t.1 t.2) := by
  refine ⟨fun t => lower paired t.1 t.2,⟨(fun x => x ≠ c,c),
    .inr ⟨by decide,by decide,rfl⟩,?_⟩,
    ⟨(fun _ => True,a),a,trivial,(unary paired).identity a⟩⟩
  rintro ⟨x,h,k⟩
  exact h ((singles x c).mp k).symm

end PhilLib.Language.MaterialInference
