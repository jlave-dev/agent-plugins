import Std
open Lean.Grind Std
-- Times are signed seconds relative to 17:00:00. The ordered-ring proof
-- also covers fractional seconds. A positive actual time is a miss (C1).
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

-- E1: matched display. E2: initial offset interval.
theorem initialRange (actual offset : R) (display : actual + offset = 40)
    (lo : -60 ≤ offset) (hi : offset ≤ 60) :
    -20 ≤ actual ∧ actual ≤ 100 := by grind

-- Concrete histories (actual, offset) = (0,40) and (20,20).
-- The second history also fits E3, the independent incident calibration.
theorem deadlineWitness :
    (0 : Int) + 40 = 40 ∧ (-60 : Int) ≤ 40 ∧ (40 : Int) ≤ 60 ∧ (0 : Int) ≤ 0 := by decide
theorem lateWitness :
    (20 : Int) + 20 = 40 ∧ (-60 : Int) ≤ 20 ∧ (20 : Int) ≤ 60 ∧
    (10 : Int) ≤ 20 ∧ (20 : Int) ≤ 20 ∧ (0 : Int) < 20 := by decide

theorem calibratedMiss (actual offset : R) (display : actual + offset = 40)
    (lo : 10 ≤ offset) (hi : offset ≤ 20) :
    20 ≤ actual ∧ actual ≤ 30 ∧ 0 < actual := by grind

#print axioms initialRange
#print axioms deadlineWitness
#print axioms lateWitness
#print axioms calibratedMiss
