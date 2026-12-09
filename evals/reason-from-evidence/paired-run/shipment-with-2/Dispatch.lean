import Std

-- E1: matched display is 40 seconds past cutoff. E2: inclusive offset bounds.
-- Times are signed seconds relative to the inclusive contractual cutoff.
abbrev Fits (lo hi actual offset : Rat) : Prop :=
  actual + offset = 40 ∧ lo ≤ offset ∧ offset ≤ hi

theorem onTimeWitness : Fits (-60) 60 0 40 ∧ (0 : Rat) ≤ 0 := by grind
theorem lateWitness : Fits (-60) 60 40 0 ∧ (0 : Rat) < 40 := by grind
theorem calibratedWitness : Fits 10 20 20 20 := by grind

-- E3: the independent calibration bounds the offset of this incident.
theorem calibratedBounds (actual offset : Rat) (h : Fits 10 20 actual offset) :
    20 ≤ actual ∧ actual ≤ 30 ∧ 0 < actual := by
  obtain ⟨display, lower, upper⟩ := h
  grind

#print axioms onTimeWitness
#print axioms lateWitness
#print axioms calibratedWitness
#print axioms calibratedBounds
