import PhilLib.Logic.ManyValued

/-!
# How many atoms separate the consequence relations?

This comparison concerns finite premise lists, a single positively supported
conclusion and the constant-free language of ManyValued. The valuation classes
themselves remain different when their valid sequents coincide.
-/

namespace PhilLib.ManyValued
open Logic Comparison

variable {A : Type}

/-- A vocabulary containing two distinguishable letters. -/
def TwoLetters (A : Type) := ∃ a b : A, a ≠ b

/-- No connective in this fragment can escape an all-glut assignment. -/
theorem all_glut (v : A → Value) (h : ∀ a, (v a).pos ∧ (v a).neg) (p : Formula A) :
    (eval v p).pos ∧ (eval v p).neg := by
  induction p with
  | atom a => exact h a
  | neg _ i => exact i.symm
  | conj _ _ i j => exact ⟨⟨i.1,j.1⟩,.inl i.2⟩
  | disj _ _ i j => exact ⟨.inl i.1,i.2,j.2⟩

/-- A failed conclusion rules out every glut when there is at most one letter. -/
theorem failure_consistent (h : ¬ TwoLetters A) (v : A → Value) (p : Formula A)
    (n : ¬ (eval v p).pos) : ∀ a, NoGlut (v a) := by
  intro a g
  apply n
  apply (all_glut v _ p).1
  intro b
  have e : a = b := Classical.byContradiction fun k => h ⟨a,b,k⟩
  exact e ▸ g

/-- The two exclusions of gluts leave validity unchanged on a subsingleton vocabulary. -/
theorem no_second_atom (h : ¬ TwoLetters A) (s : Sequent A) :
    (Consequence fde s ↔ Consequence k3 s) ∧
    (Consequence lp s ↔ Consequence classical s) := by
  refine ⟨⟨restrict_values (L := fde) (fun _ _ => trivial) s,?_⟩,
    ⟨restrict_values (L := lp) (M := classical) (fun _ a => a.2) s,?_⟩⟩
  · intro k v _ hp
    exact Classical.byContradiction fun n => n (k v (failure_consistent h v s.conclusion n) hp)
  · intro k v hv hp
    exact Classical.byContradiction fun n =>
      n (k v (fun a => ⟨failure_consistent h v s.conclusion n a,hv a⟩) hp)

/-- Any two distinct atoms separate consistency from unrestricted glut admission. -/
theorem two_letter_explosion {a b : A} (e : a ≠ b) :
    Consequence k3 (explosion (.atom a) (.atom b)) ∧
    ¬ Consequence lp (explosion (.atom a) (.atom b)) := by
  refine ⟨explosion_of_noGlut (L := k3) (fun _ h => h) _ _,?_⟩
  let v : A → Value := fun x => ⟨x = a,True⟩
  intro h
  apply e
  symm
  exact h v (fun _ => .inr trivial) (by
    intro p hp
    obtain rfl := List.mem_singleton.mp hp
    exact ⟨rfl,trivial⟩)

/-- A single atom already detects the admission of a gap. -/
theorem one_letter_middle (a : A) :
    Consequence lp (excludedMiddle (.atom a)) ∧
    ¬ Consequence k3 (excludedMiddle (.atom a)) := by
  refine ⟨excludedMiddle_of_noGap (L := lp) (fun _ h => h) _,?_⟩
  intro h
  have bad : False ∨ False := h (fun _ => ⟨False,False⟩) (fun _ e => e.1)
    (fun _ e => nomatch e)
  exact bad.elim id id

/-- Exactly the same vocabulary threshold governs both strict effects of excluding gluts. -/
theorem consistency_threshold (A : Type) :
    (Strict (Consequence (A := A) fde) (Consequence k3) ↔ TwoLetters A) ∧
    (Strict (Consequence (A := A) lp) (Consequence classical) ↔ TwoLetters A) := by
  constructor
  · constructor
    · rintro ⟨_,⟨s,k,n⟩,_⟩
      exact Classical.byContradiction fun h => n ((no_second_atom h s).1.mpr k)
    · rintro ⟨a,b,e⟩
      obtain ⟨k,l⟩ := two_letter_explosion e
      exact ⟨restrict_values (L := fde) (fun _ _ => trivial),⟨_,k,
        fun f => l (restrict_values (L := fde) (fun _ _ => trivial) _ f)⟩,⟨_,identity _ (.atom a)⟩⟩
  · constructor
    · rintro ⟨_,⟨s,k,n⟩,_⟩
      exact Classical.byContradiction fun h => n ((no_second_atom h s).2.mpr k)
    · rintro ⟨a,b,e⟩
      obtain ⟨k,l⟩ := two_letter_explosion e
      exact ⟨restrict_values (fun _ h => h.2),⟨_,restrict_values (L := k3) (M := classical) (fun _ h => h.1) _ k,l⟩,
        ⟨_,identity _ (.atom a)⟩⟩

/-- Independence of K3 and LP as validity predicates requires exactly two distinct atoms
as a lower bound. Identity and a bare unsupported letter witness agreement. -/
theorem independence_threshold (A : Type) :
    Independent (Consequence (A := A) k3) (Consequence lp) ↔ TwoLetters A := by
  constructor
  · rintro ⟨⟨⟨s,k,n⟩,_⟩,_,_⟩
    exact Classical.byContradiction fun h =>
      n (restrict_values (L := fde) (fun _ _ => trivial) s ((no_second_atom h s).1.mpr k))
  · rintro ⟨a,b,e⟩
    refine ⟨⟨⟨_,two_letter_explosion e⟩,⟨_,one_letter_middle a⟩⟩,
      ⟨_,identity _ (.atom a),identity _ (.atom a)⟩,⟨⟨[],.atom b⟩,?_,?_⟩⟩
    · exact fun h => h (fun _ => ⟨False,True⟩) (fun _ u => u.1) (fun _ u => nomatch u)
    · exact fun h => h (fun _ => ⟨False,True⟩) (fun _ => .inr trivial) (fun _ u => nomatch u)

end PhilLib.ManyValued
