import Std

namespace Dispatch
open Lean.Grind Std

-- D1: zero is the inclusive contract deadline; strict positivity is a miss.
-- D2: the correctly matched scanner displayed +40 seconds.
-- D3: displayed = actual + offset; the initial offset bounds are inclusive.
-- D4: later independent calibration bounds this same incident's offset.
-- Generic ordered rings allow fractional seconds, including real-valued models.
variable {T : Type} [CommRing T] [LE T] [LT T] [LawfulOrderLT T]
  [IsLinearOrder T] [OrderedRing T]

def Initial (actual offset : T) : Prop :=
  actual + offset = 40 ∧ -60 ≤ offset ∧ offset ≤ 60

def Calibrated (actual offset : T) : Prop :=
  Initial actual offset ∧ 10 ≤ offset ∧ offset ≤ 20

theorem initialRange (a o : T) (h : Initial a o) : -20 ≤ a ∧ a ≤ 100 := by
  unfold Initial at h
  grind

theorem initialOpen :
    (∃ a o : T, Initial a o ∧ a ≤ 0) ∧
    (∃ a o : T, Initial a o ∧ 0 < a) := by
  constructor
  · exact ⟨0, 40, by unfold Initial; grind⟩
  · exact ⟨40, 0, by unfold Initial; grind⟩

theorem calibratedWitness : Calibrated (20 : T) 20 := by
  unfold Calibrated Initial
  grind

theorem calibratedVerdict (a o : T) (h : Calibrated a o) :
    20 ≤ a ∧ a ≤ 30 ∧ 0 < a := by
  unfold Calibrated Initial at h
  grind

#print axioms initialRange
#print axioms initialOpen
#print axioms calibratedWitness
#print axioms calibratedVerdict
end Dispatch
