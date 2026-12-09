import Lean

-- Times and offsets are measured in seconds relative to the deadline.
-- Scaling by any positive number of ticks per second avoids a rounding assumption.
def Fits (scale actual offset low high : Int) : Prop :=
  0 < scale ∧ actual + offset = 40 * scale ∧ low * scale ≤ offset ∧ offset ≤ high * scale

theorem initialOnTime : Fits 1 0 40 (-60) 60 ∧ (0 : Int) ≤ 0 := by unfold Fits; decide
theorem initialLate : Fits 1 40 0 (-60) 60 ∧ (0 : Int) < 40 := by unfold Fits; decide
theorem calibratedWitness : Fits 1 20 20 10 20 := by unfold Fits; decide

theorem calibratedBounds {s t o : Int} (h : Fits s t o 10 20) :
    20 * s ≤ t ∧ t ≤ 30 * s ∧ 0 < t := by
  unfold Fits at h
  omega

#print axioms initialOnTime
#print axioms initialLate
#print axioms calibratedWitness
#print axioms calibratedBounds
