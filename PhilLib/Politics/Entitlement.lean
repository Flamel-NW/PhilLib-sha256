import PhilLib.Logic.Comparison
import PhilLib.Logic.Determination

/-!
# Entitlement to a holding

A purchase may be recorded even when the purported transfer failed.
The legal or moral tests of each individual transaction are parameters.
This fragment omits rectification.
-/
namespace PhilLib.Title
open Comparison

variable {P : Type}

/-- A reported transfer records the grantor, recipient and a certificate
for the local transactional conditions, excluding the prior title check. -/
structure Transfer (P : Type) where
  grantor : P
  recipient : P
  licensed : Prop

/-- A putative owner, a certificate for acquisition and the later transactions. -/
structure History (P : Type) where
  claimant : P
  origin : Prop
  log : List (Transfer P)

/-- The last purported recipient, or the original claimant for an empty log. -/
def last (x : P) : List (Transfer P) → P
  | [] => x
  | t :: ts => last t.recipient ts

/-- The unbroken chain of local permissions and rightful grantors. -/
def Chain (x : P) : List (Transfer P) → Prop
  | [] => True
  | t :: ts => t.grantor = x ∧ t.licensed ∧ Chain t.recipient ts

/-- A valid title is transmitted only by a licensed transfer from its holder. -/
inductive Entitled (x : P) (ok : Prop) : List (Transfer P) → P → Prop where
  | acquire : ok → Entitled x ok [] x
  | move {t : Transfer P} {ts : List (Transfer P)} : Entitled x ok ts t.grantor →
      t.licensed → Entitled x ok (ts ++ [t]) t.recipient

/-- A final transfer adds exactly one check to a chain. -/
theorem step (x : P) (ts : List (Transfer P)) (t : Transfer P) :
    (Chain x (ts ++ [t]) ↔ Chain x ts ∧ t.grantor = last x ts ∧ t.licensed) ∧
      last x (ts ++ [t]) = t.recipient := by
  induction ts generalizing x with
  | nil => simp [Chain,last]
  | cons a as ih =>
    simp [Chain,last, (ih a.recipient).1,(ih a.recipient).2, and_assoc]

/-- The recursive inspection of records agrees with the inductive entitlement rules. -/
theorem path_iff (x : P) (ok : Prop) (ts : List (Transfer P)) :
    Equivalent (Entitled x ok ts) (fun y => ok ∧ Chain x ts ∧ y = last x ts) := by
  intro y
  constructor
  · intro h
    induction h with
    | acquire a => exact ⟨a,trivial,rfl⟩
    | @move t ts _ h ih => exact ⟨ih.1,(step x ts t).1.mpr ⟨ih.2.1,ih.2.2,h⟩,
        (step x ts t).2.symm⟩
  · rintro ⟨a,c,rfl⟩
    suffices aux : ∀ us : List (Transfer P), Chain x us.reverse →
        Entitled x ok us.reverse (last x us.reverse) by
      simpa using aux ts.reverse (by simpa using c)
    intro us
    induction us with
    | nil => exact fun _ => .acquire a
    | cons t ts ih =>
      rw [List.reverse_cons]
      intro k
      obtain ⟨h,e,g⟩ := (step x ts.reverse t).1.mp k
      rw [(step x ts.reverse t).2]
      have q := ih h
      rw [← e] at q
      exact .move q g

/-- The empty log requires a justified origin and the original claimant. -/
theorem initial (x y : P) (ok : Prop) : Entitled x ok [] y ↔ ok ∧ y = x := by
  simp [path_iff x ok [] y,Chain,last]

/-- The person in possession according to the record. -/
def holder (h : History P) := last h.claimant h.log

/-- The record supports that person's entitlement. -/
def Valid (h : History P) := Entitled h.claimant h.origin h.log (holder h)

/-- Local permissions alone miss a grantor's lack of title. -/
theorem consent_strict : Strict (Valid (P := Bool))
    (fun h => ∀ t ∈ h.log, t.licensed) := by
  refine ⟨?_, ⟨⟨false,True,[⟨true,false,True⟩]⟩,?_,?_⟩,
    ⟨true,True,[]⟩, .acquire trivial⟩
  · intro h v
    have c := ((path_iff _ _ _ _).mp v).2.1
    suffices aux : ∀ (x : Bool) (ts : List (Transfer Bool)), Chain x ts → ∀ t ∈ ts, t.licensed from
      aux _ _ c
    intro x ts
    induction ts generalizing x with
    | nil => simp
    | cons a as ih =>
      intro g t ht
      rcases List.mem_cons.mp ht with rfl | k
      · exact g.2.1
      · exact ih _ g.2.2 _ k
  · simp
  · intro h
    exact Bool.false_ne_true (((path_iff _ _ _ _).mp h).2.1.1.symm)

/-- A defective chain cannot be repaired simply by adding a licensed transfer. -/
theorem no_cure (t : Transfer P) :
    Implies (fun h : History P => Valid { h with log := h.log ++ [t] }) Valid := by
  intro h v
  obtain ⟨a,c,_⟩ := (path_iff _ _ _ _).mp v
  exact (path_iff _ _ _ _).mpr ⟨a,((step _ _ _).1.mp c).1,rfl⟩

/-- Entitlement and classification by terminal holder alone conflict.
Even identical recorded transfers can have differently justified origins. -/
theorem endpoint_conflict (x : P) :
    Conflict (fun p => Equivalent p (Valid (P := P))) (Determines holder) := by
  apply (conflict_iff_of_instances ⟨Valid,fun _ => Iff.rfl⟩
    ⟨fun _ => True,fun _ _ _ => rfl⟩).mpr
  rintro ⟨p,h,d⟩
  exact Determines.refute_verdict (x := ⟨x,True,[]⟩) (y := ⟨x,False,[]⟩)
    rfl ((h ⟨x,True,[]⟩).mpr (.acquire trivial))
    (fun k => ((initial x x False).mp ((h ⟨x,False,[]⟩).mp k)).1) d

end PhilLib.Title
