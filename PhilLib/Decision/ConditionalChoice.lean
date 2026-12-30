import PhilLib.Decision.Newcomb

/-!
# Unequal act frequencies and two causal mechanisms

Evidential evaluation uses row means. Causal evaluation holds the sampling
population fixed while the mechanism specifies what the act can change.
-/

namespace PhilLib.ConditionalChoice

open Comparison Newcomb Newcomb.Act

/-- Counts by naturally chosen act, each with positive mass. -/
structure Data where
  stakes : Stakes
  row : Act → Row
  support : ∀ a, 0 < (row a).mass

/-- Numerator of the evidential conditional mean. -/
def observed (d : Data) (x : Act) := evaluate d.stakes (d.row x) x x

/-- Compare conditional means by cross multiplication. -/
def Conditional (d : Data) (x y : Act) :=
  observed d y * (d.row x).mass < observed d x * (d.row y).mass

/-- Replicate each case in one row the same number of times. -/
def repeatRow (k : Nat) (r : Row) : Row := ⟨k * r.full,k * r.empty⟩

/-- Replication scales the mass. -/
theorem mass (k : Nat) (r : Row) : (repeatRow k r).mass = k * r.mass :=
  (Nat.mul_add _ _ _).symm

/-- Replication scales expected payoff numerators. -/
theorem scaled (s : Stakes) (k : Nat) (r : Row) (x y : Act) :
    evaluate s (repeatRow k r) x y = k * evaluate s r x y := by
  simp [evaluate,repeatRow,Nat.mul_assoc,Nat.mul_add]

/-- Replicate each row by the size of the opposite row. This preserves
conditional probabilities but can change the prior on acts. -/
def balanced (d : Data) : Problem where
  stakes := d.stakes
  givenOne := repeatRow (d.row two).mass (d.row one)
  givenTwo := repeatRow (d.row one).mass (d.row two)
  balance := by rw [mass,mass,Nat.mul_comm]
  support := by rw [mass]; exact Nat.mul_pos (d.support _) (d.support _)

/-- Every strict evidential comparison is preserved and reflected by
conversion to the balanced library interface. -/
theorem normalization (x y : Act) :
    Equivalent (fun d => Conditional d x y) (fun d => EDT (balanced d) x y) := by
  intro d
  cases x <;> cases y <;>
    simp [Conditional,observed,EDT,evidentialValue,balanced,scaled,Nat.mul_comm]

/-- An arbitrary intervention specifies the box content after changing
the act while the background is held fixed. Natural observations are
reproduced exactly. -/
structure Mechanism where
  content : Act → Bool → Act → Bool
  consistent : ∀ a b, content a b a = b

/-- Response when the given act is imposed. -/
def value (s : Stakes) (m : Mechanism) (a : Act) (b : Bool) (x : Act) :=
  (if m.content a b x then s.prize else 0) + if x = two then s.bonus else 0

/-- A common observational table leaves the off-policy outcomes open. -/
theorem natural (s : Stakes) (m : Mechanism) (a : Act) (b : Bool) :
    value s m a b a = Science.intervene a (mechanism s) (a,b) := by
  simp [value,m.consistent,Science.intervene,mechanism]

/-- Row payoff after an intervention. -/
def part (d : Data) (m : Mechanism) (a x : Act) :=
  (d.row a).full * value d.stakes m a true x +
  (d.row a).empty * value d.stakes m a false x

/-- Average over the unchanged population of background cases. -/
def total (d : Data) (m : Mechanism) (x : Act) :=
  part d m one x + part d m two x

/-- Strict comparison under a specified mechanism. -/
def Causal (d : Data) (m : Mechanism) (x y : Act) :=
  total d m y < total d m x

/-- The box is sealed and its earlier contents cannot change. -/
def sealed : Mechanism := ⟨fun _ b _ => b,fun _ _ => rfl⟩

/-- A later device responds to a departure from the natural act by
filling the box for one-boxing and emptying it for two-boxing. -/
def responsive : Mechanism :=
  ⟨fun a b x => if a = x then b else decide (x = one), by simp⟩

/-- Unequal row sizes preserve dominance with a sealed box. -/
theorem dominance (d : Data) : Causal d sealed two one := by
  change evaluate d.stakes (d.row one) one one + evaluate d.stakes (d.row two) two one <
    evaluate d.stakes (d.row one) one two + evaluate d.stakes (d.row two) two two
  rw [row_gain,row_gain]
  have h := Nat.mul_pos (d.support one) d.stakes.positive
  omega

/-- With a sealed box, the balanced representation also preserves the
strict causal ordering because dominance is independent of row sizes. -/
theorem sealed_iff (x y : Act) :
    Equivalent (fun d => Causal d sealed x y) (fun d => CDT (balanced d) x y) := by
  intro d
  have h := dominance d
  have g := causal_two (balanced d)
  cases x <;> cases y
  · simp [Causal,CDT]
  · exact ⟨fun e => False.elim (Nat.lt_asymm h e),fun e => False.elim (Nat.lt_asymm g e)⟩
  · exact ⟨fun _ => g,fun _ => h⟩
  · simp [Causal,CDT]

/-- The cutoff for a reversal is the original cutoff after balancing. -/
theorem reversal :
    Equivalent (fun d => Reversal (Conditional d) (Causal d sealed))
      (fun d => AboveThreshold (balanced d)) := by
  intro d
  have c : Conditional d = EDT (balanced d) :=
    funext fun x => funext fun y => propext (normalization x y d)
  have g : Causal d sealed = CDT (balanced d) :=
    funext fun x => funext fun y => propext (sealed_iff x y d)
  change Reversal (Conditional d) (Causal d sealed) ↔ _
  rw [c,g]
  exact reversal_iff _

/-- The contents are equally likely to be full in both rows. The one-box
row has twice as many observations. -/
def unequal : Data where
  stakes := ⟨1,10,by decide,by decide⟩
  row a := match a with
    | one => ⟨2,2⟩
    | two => ⟨1,1⟩
  support a := by cases a <;> decide

/-- Raw sums rank one-boxing higher while the conditional mean favors
two-boxing, even with exactly equal conditional full-box rates. -/
theorem raw_reversal : Reversal (fun x y => observed unequal y < observed unequal x)
    (Conditional unequal) :=
  ⟨one,two,by decide,by unfold Conditional; decide⟩

/-- Both mechanisms reproduce the observed rows, while the later device
changes the preferred intervention. This counterfactual mechanism is
outside the original sealed-box problem. -/
theorem mechanism_reversal :
    Reversal (Causal unequal sealed) (Causal unequal responsive) :=
  ⟨two,one,dominance _,by unfold Causal; decide⟩

end PhilLib.ConditionalChoice
