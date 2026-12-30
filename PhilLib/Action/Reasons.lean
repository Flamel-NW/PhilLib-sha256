import PhilLib.Action.Intention

/-! # Reasons in deliberation and explanations of action -/

namespace PhilLib.Reasons

open Comparison

variable {R : Type}

/-- Each consideration concerns the same proposed act. A reason can
causally affect behavior without guiding the agent's performance. -/
structure Episode (R : Type) where
  obtains : R → Prop
  favors : R → Prop
  taken : R → Prop
  causes : R → Prop
  guides : R → Prop
  guidedCause : Implies guides causes

/-- An objective reason in favor of the act. -/
def Norm (m : Episode R) (r : R) := m.obtains r ∧ m.favors r

/-- A consideration in light of which the agent acts, allowing false beliefs. -/
def Motive (m : Episode R) (r : R) := m.taken r ∧ m.guides r

/-- A consideration taken as favoring the act and causally effective. -/
def Causal (m : Episode R) (r : R) := m.taken r ∧ m.causes r

/-- A factual consideration playing the motivating role. -/
def Factive (m : Episode R) (r : R) := m.obtains r ∧ Motive m r

/-- The explanatory test recovers motivation exactly when no apparent
support produces the action through a deviant causal route alone. -/
theorem nondeviance :
    Equivalent (fun m : Episode R => Equivalent (Motive m) (Causal m))
      (fun m => ∀ r, m.taken r → m.causes r → m.guides r) :=
  fun m => ⟨fun h r t c => ((h r).mpr ⟨t,c⟩).2,fun h r =>
    ⟨fun a => ⟨a.1,m.guidedCause r a.2⟩, fun a => ⟨a.1,h r a.1 a.2⟩⟩⟩

/-- Factive and propositional motivation agree exactly when error cases disappear. -/
theorem factive_iff :
    Equivalent (fun m : Episode R => Equivalent (Factive m) (Motive m))
      (fun m => Implies (Motive m) m.obtains) :=
  fun _ => ⟨fun h r m => ((h r).mpr m).1, fun h r => ⟨And.right,fun m => ⟨h r m,m⟩⟩⟩

/-- Different favorable and motivating reasons for the same act do not
ensure that the agent acts for any genuine reason. -/
theorem overlap_strict :
    Strict (fun m : Episode Bool => ∃ r, Norm m r ∧ Motive m r)
      (fun m => (∃ r, Norm m r) ∧ (∃ r, Motive m r)) := by
  let scenario (x : Bool) : Episode Bool :=
    ⟨fun r => r = true,fun _ => True,fun r => r = x,fun _ => True,fun _ => True,
      fun _ _ => trivial⟩
  refine ⟨fun _ ⟨r,n,k⟩ => ⟨⟨r,n⟩,⟨r,k⟩⟩,⟨scenario false,
    ⟨⟨true,rfl,trivial⟩,⟨false,rfl,trivial⟩⟩,?_⟩,
    ⟨scenario true,true,⟨rfl,trivial⟩,rfl,trivial⟩⟩
  rintro ⟨r,h,g⟩
  exact absurd (h.1.symm.trans g.1) (by decide)

/-- One episode contains an overlooked reason, an apparent reason, a
genuine guide, and a merely disturbing thought. -/
def casesFour : Episode (Bool × Bool) :=
  ⟨fun r => r.1 = true,fun _ => True,fun _ => True,fun _ => True,
   fun r => r.2 = true,fun _ _ => trivial⟩

/-- Normative support and actual motivation are independent within this episode. -/
theorem independent : Independent (Norm casesFour) (Motive casesFour) :=
  ⟨⟨⟨(true,false),⟨rfl,trivial⟩,fun h => Bool.noConfusion h.2⟩,
    ⟨(false,true),⟨trivial,rfl⟩,fun h => Bool.noConfusion h.1⟩⟩,
    ⟨(true,true),⟨rfl,trivial⟩,trivial,rfl⟩,
    ⟨(false,false),fun h => Bool.noConfusion h.1,fun h => Bool.noConfusion h.2⟩⟩

/-- Mere causal efficacy does not suffice for a motivating reason. -/
theorem causal_strict : Strict (Motive casesFour) (Causal casesFour) :=
  ⟨fun r h => ⟨h.1,casesFour.guidedCause r h.2⟩,
   ⟨(false,false),⟨trivial,trivial⟩,fun h => Bool.noConfusion h.2⟩,
   ⟨(true,true),trivial,rfl⟩⟩

/-- A rationalizing motive under one description can be absent under another. -/
def Rationalized {D : Type} (e : D → Episode R) (d : D) := ∃ r, Motive (e d) r

/-- A proposed criterion using mere causation in place of guidance. -/
def Explained {D : Type} (e : D → Episode R) (d : D) := ∃ r, Causal (e d) r

/-- A description-level rationalization account agrees with a given plan
exactly when rationalizations cover the goals, extend to adopted means
and stay within the plan. -/
theorem plan_iff {D : Type} (p : Intention.Plan D) :
    Equivalent (fun e : D → Episode R => Equivalent (Intention.Intended p) (Rationalized e))
      (fun e => Implies p.aim (Rationalized e) ∧
        (∀ d f, p.meansTo d f → Rationalized e f → Rationalized e d) ∧
        Implies (Rationalized e) (Intention.Intended p)) :=
  fun e => Intention.realizes_iff p (Rationalized e)

/-- With no deviance under any description, a rationalizing reason is
available exactly where the coarse causal criterion succeeds. -/
theorem no_deviance {D : Type} (e : D → Episode R)
    (h : ∀ d r, (e d).taken r → (e d).causes r → (e d).guides r) :
    Equivalent (Rationalized e) (Explained e) :=
  fun d => exists_congr ((nondeviance (e d)).mpr (h d))

/-- In one performance, a thought guides the hand movement but only
causally explains an unplanned disturbance. -/
def disturbance (deliberate : Bool) : Episode Unit :=
  ⟨fun _ => True,fun _ => True,fun _ => True,fun _ => True,
    fun _ => deliberate = true,fun _ _ => trivial⟩

/-- The existential description criterion still separates the two tests. -/
theorem explanation_strict :
    Strict (Rationalized disturbance) (Explained disturbance) :=
  ⟨fun d ⟨r,h⟩ => ⟨r,h.1,(disturbance d).guidedCause r h.2⟩,
    ⟨false,⟨(),trivial,trivial⟩,fun ⟨_,h⟩ => Bool.noConfusion h.2⟩,
    ⟨true,(),trivial,rfl⟩⟩

end PhilLib.Reasons
