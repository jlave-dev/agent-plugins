import Lean

open Std Lean.Grind

-- Seconds relative to the inclusive deadline (C1), in any linearly ordered
-- ring, including real-valued seconds. E1 is the matched scanner reading.
section
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem initialRange (actual offset : R) (reading : actual + offset = 40)
    (lo : -60 ≤ offset) (hi : offset ≤ 60) :
    -20 ≤ actual ∧ actual ≤ 100 := by grind

theorem originalWitnesses :
    ((0 : R) + 40 = 40 ∧ -60 ≤ (40 : R) ∧ (40 : R) ≤ 60 ∧ (0 : R) ≤ 0) ∧
    ((30 : R) + 10 = 40 ∧ -60 ≤ (10 : R) ∧ (10 : R) ≤ 60 ∧ (0 : R) < 30) := by grind

-- E2 calibrates the offset of this incident.
theorem calibratedWitness :
    (30 : R) + 10 = 40 ∧ (10 : R) ≤ 10 ∧ (10 : R) ≤ 20 := by grind

theorem calibratedMiss (actual offset : R) (reading : actual + offset = 40)
    (lo : 10 ≤ offset) (hi : offset ≤ 20) :
    20 ≤ actual ∧ actual ≤ 30 ∧ 0 < actual := by grind

end

#print axioms initialRange
#print axioms originalWitnesses
#print axioms calibratedWitness
#print axioms calibratedMiss
