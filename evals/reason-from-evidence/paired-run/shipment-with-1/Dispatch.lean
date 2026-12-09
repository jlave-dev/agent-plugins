import Std

-- Times are rational seconds relative to the inclusive deadline.
-- The matched event has displayed time 40 and actual time t.
def Fits (lo hi t offset : Rat) : Prop :=
  lo ≤ offset ∧ offset ≤ hi ∧ t + offset = 40

theorem initialWitnesses : Fits (-60) 60 0 40 ∧ Fits (-60) 60 40 0 := by unfold Fits; grind

theorem calibratedWitness : Fits 10 20 20 20 := by unfold Fits; grind

theorem calibratedBounds (t offset : Rat) (h : Fits 10 20 t offset) :
    20 ≤ t ∧ t ≤ 30 ∧ 0 < t := by
  unfold Fits at h
  grind

#print axioms initialWitnesses
#print axioms calibratedWitness
#print axioms calibratedBounds
