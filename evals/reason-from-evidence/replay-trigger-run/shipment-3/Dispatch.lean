import Std

-- C1: times are seconds relative to the inclusive cutoff. E1: the
-- correctly matched display is +40. C2: display = actual + offset.
-- E2: original offset bounds. E3: independent incident calibration.
-- The universal bound works over an arbitrary ordered ring, allowing
-- fractional seconds. The concrete witnesses use exact integer seconds.
open Std Lean.Grind in
theorem calibratedBounds {R : Type} [CommRing R] [LE R] [LT R]
    [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
    (actual offset : R) (display : actual + offset = 40)
    (low : 10 ≤ offset) (high : offset ≤ 20) :
    20 ≤ actual ∧ actual ≤ 30 ∧ 0 < actual := by grind

abbrev fits (actual offset : Int) : Prop :=
  actual + offset = 40 ∧ -60 ≤ offset ∧ offset ≤ 60

theorem onTimeWitness : fits 0 40 ∧ (0 : Int) ≤ 0 := by decide
theorem lateWitness : fits 30 10 ∧ (0 : Int) < 30 ∧
    (10 : Int) ≤ 10 ∧ (10 : Int) ≤ 20 := by decide

#print axioms calibratedBounds
#print axioms onTimeWitness
#print axioms lateWitness
