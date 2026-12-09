-- C1: Zero is the inclusive deadline. Ceiling(actual seconds past zero)
-- is positive exactly when dispatch is late, even for fractional times.
-- E1: The matched display reads +40 seconds. C2: display = actual + offset.
-- Thus ceiling(actual) = 40 - floor(offset), since 40 is an integer.
def late (offsetFloor : Int) := 0 < 40 - offsetFloor

-- C3 and E2 have integer endpoints. Flooring preserves these bounds.
-- C3: initial incident offset lies in [-60, 60].
theorem boundaryWitness : (-60 : Int) ≤ 40 ∧ (40 : Int) ≤ 60 ∧ ¬ late 40 := by unfold late; decide

-- E2: later independent calibration bounds the incident offset to [10, 20].
-- Offset +20 is an exact witness fitting both stages.
theorem missedWitness : (-60 : Int) ≤ 20 ∧ (20 : Int) ≤ 60 ∧
    (10 : Int) ≤ 20 ∧ (20 : Int) ≤ 20 ∧ late 20 := by unfold late; decide

theorem calibratedMiss (offsetFloor : Int) (_lo : 10 ≤ offsetFloor)
    (hi : offsetFloor ≤ 20) : late offsetFloor := by
  unfold late
  omega

#print axioms boundaryWitness
#print axioms missedWitness
#print axioms calibratedMiss
