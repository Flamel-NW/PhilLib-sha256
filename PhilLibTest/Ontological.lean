import PhilLib.Religion.Ontological

/-! Regression cases for the modal argument and its reverse. -/

open PhilLib PhilLib.Ontological

section
variable {W : Type} {R : Relation W} {p : Intension W} {w : W}

/-- In S5 both conclusions of the forward argument follow from the local premises. -/
example (frame : Frame.S5 R) (h : StableAt R p w) (hp : Diamond R p w) :
    p w ∧ Box R p w :=
  ⟨forward_actual frame.symm h hp,
    forward_necessary ((Frame.five_iff R).mp (((Frame.s5_iff R).mp frame).2)) h hp⟩

/-- The same S5 frame validates the reverse argument, including actual negation. -/
example (frame : Frame.S5 R) (h : StableAt R p w)
    (hn : Diamond R (fun v => ¬ p v) w) : ¬ p w ∧ Box R (fun v => ¬ p v) w := by
  have eu := (Frame.five_iff R).mp (((Frame.s5_iff R).mp frame).2)
  have hbox := reverse_necessary eu h hn
  exact ⟨hbox w (frame.refl w), hbox⟩

/-- The two competing premises can coexist on an S5 frame when stability is removed. -/
example : ∃ q, Diamond universal q false ∧ Diamond universal (fun v => ¬ q v) false :=
  two_world_trilemma.qr

/-- On the S4 countermodel each possible state refutes the rival boxed conclusion. -/
example : ∃ r : Relation Bool, Frame.S4 r ∧ ∃ q, Stable r q ∧
    ¬ Box r q false ∧ ¬ Box r (fun v => ¬ q v) false := by
  obtain ⟨r, frame, q, h, ⟨v, hv, pv⟩, u, hu, nu⟩ := s4_both_premises
  exact ⟨r, frame, q, h, fun hb => nu (hb u hu), fun hb => hb v hv pv⟩

end

/-- At a common sink the forward verdict can be necessary without being actual. -/
example :
    let r : Relation Bool := fun _ v => v = true
    let p : Intension Bool := fun v => v = true
    Stable r p ∧ Diamond r p false ∧ Box r p false ∧ ¬ p false :=
  ⟨fun _ _ _ h => h, ⟨true, rfl, rfl⟩, fun _ h => h, by decide⟩

/-- On a two-cycle the truth of a possible necessity need not itself be necessary. -/
example :
    let r : Relation Bool := fun x y => x ≠ y
    let p : Intension Bool := fun v => v = false
    Diamond r (Box r p) false ∧ p false ∧ ¬ Box r p false := by
  intro r p
  refine ⟨⟨true, by decide, ?_⟩, rfl, ?_⟩
  · intro v hv
    cases v
    · rfl
    · exact False.elim (hv rfl)
  · intro hb
    have h : true = false := hb true (by decide)
    cases h
