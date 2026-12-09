import Lean

open Lean.Grind Std
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

-- All times are in seconds relative to 17:00:00. E1 makes t > 0 late.
-- E2 supplies the matched reading, E3 the initial bounds, E4 the calibration.
def Fits (lo hi t offset : R) : Prop :=
  t + offset = 40 ∧ lo ≤ offset ∧ offset ≤ hi

theorem initialBounds {t o : R} (h : Fits (-60) 60 t o) :
    -20 ≤ t ∧ t ≤ 100 := by
  unfold Fits at h
  grind

theorem oppositeHistories :
    (Fits (-60 : R) 60 0 40 ∧ (0 : R) ≤ 0) ∧
    (Fits (-60 : R) 60 30 10 ∧ (0 : R) < 30) := by
  unfold Fits
  grind

theorem calibratedBounds {t o : R} (h : Fits 10 20 t o) :
    20 ≤ t ∧ t ≤ 30 ∧ 0 < t := by
  unfold Fits at h
  grind

theorem calibratedHistory : Fits (10 : R) 20 20 20 := by
  unfold Fits
  grind

#print axioms initialBounds
#print axioms oppositeHistories
#print axioms calibratedBounds
#print axioms calibratedHistory
