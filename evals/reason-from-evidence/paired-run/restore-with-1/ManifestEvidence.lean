-- The fields refer to payroll in one fixed scope and snapshot generation.
structure Evidence where
  aLists : Bool
  bLists : Bool
  bothVerify : Bool
  readsB : Bool
  presentAtSnapshot : Bool
  deletedBeforeSnapshot : Bool

def Fits (e : Evidence) : Prop :=
  e.aLists = true ∧ e.bLists = false ∧ e.bothVerify = true ∧ e.readsB = true

theorem incompatible (e : Evidence) (h : Fits e) :
    ¬ (e.aLists = e.presentAtSnapshot ∧ e.bLists = e.presentAtSnapshot) := by
  intro ⟨ha, hb⟩
  have eq := ha.trans hb.symm
  rw [h.1, h.2.1] at eq
  contradiction

theorem openOutcome :
    (∃ e, Fits e ∧ e.deletedBeforeSnapshot = true ∧ e.presentAtSnapshot = false) ∧
    (∃ e, Fits e ∧ e.deletedBeforeSnapshot = false ∧ e.presentAtSnapshot = true) := by
  exact ⟨⟨⟨true,false,true,true,false,true⟩, by simp [Fits]⟩,
         ⟨⟨true,false,true,true,true,false⟩, by simp [Fits]⟩⟩

#print axioms incompatible
#print axioms openOutcome
