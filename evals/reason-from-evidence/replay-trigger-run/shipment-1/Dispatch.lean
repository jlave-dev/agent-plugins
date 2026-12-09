import Std

-- Times are seconds relative to the inclusive deadline (C1).
-- E1 is the matched scanner reading, C2 the additive offset rule.
def fits (lo hi actual offset : Rat) : Prop :=
  lo ≤ offset ∧ offset ≤ hi ∧ actual + offset = 40

-- C3 is the initial bound. Equality at the deadline counts as timely.
theorem initialWitnesses : fits (-60) 60 0 40 ∧ fits (-60) 60 40 0 := by unfold fits; grind

theorem initialRange (a o : Rat) (h : fits (-60) 60 a o) :
    -20 ≤ a ∧ a ≤ 100 := by
  unfold fits at h
  grind

-- E2 bounds the offset at the incident, even though measured later.
theorem calibratedWitness : fits 10 20 20 20 := by unfold fits; grind

theorem calibratedRange (a o : Rat) (h : fits 10 20 a o) :
    20 ≤ a ∧ a ≤ 30 ∧ 0 < a := by
  unfold fits at h
  grind

#print axioms initialWitnesses
#print axioms initialRange
#print axioms calibratedWitness
#print axioms calibratedRange
