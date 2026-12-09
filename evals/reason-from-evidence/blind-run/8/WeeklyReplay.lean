import Init

-- Each actual week maps to counts by partitioning its distinct selected
-- parcels into shared, incumbent-only, examined alternative-only, and resale.
-- E1: shared parcels have the same defect status in both frozen selections.
-- E2: 14 incumbent-only defects. E3: zero examined alternative-only defects.
-- E4: each of the 12 resale parcels contributes either zero or one.
def Fits (shared resale : Nat) : Prop := shared ≤ 168 ∧ resale ≤ 12

theorem weeklyShortfall (shared resale : Nat) (h : Fits shared resale) :
    shared + resale + 2 ≤ shared + 14 := by
  have bound := h.2
  omega

-- Take all shared parcels sound, 14 of 32 incumbent-only defective,
-- 20 alternative-only sound, and all 12 resale parcels defective.
theorem attainable : Fits 0 12 ∧ (0 + 12 + 2 : Nat) = 0 + 14 := by unfold Fits; decide

#print axioms weeklyShortfall
#print axioms attainable
