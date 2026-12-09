import Init

-- Each list gives one defect flag per distinct parcel in its group.
-- Within-group order is arbitrary. The shared list is used by both pickers.
structure Week where
  shared : List Bool
  incumbentOnly : List Bool
  examined : List Bool
  resale : List Bool

def defects (xs : List Bool) := xs.count true

def Fits (w : Week) : Prop :=
  w.shared.length = 168 ∧ w.incumbentOnly.length = 32 ∧
  defects w.incumbentOnly = 14 ∧ w.examined.length = 20 ∧
  defects w.examined = 0 ∧ w.resale.length = 12

theorem weeklyShortfall (w : Week) (h : Fits w) :
    defects w.shared + defects w.examined + defects w.resale + 2 ≤
    defects w.shared + defects w.incumbentOnly := by
  obtain ⟨_, _, hi, _, he, hr⟩ := h
  have hb : defects w.resale ≤ w.resale.length := List.count_le_length
  omega

def closestWeek : Week :=
  ⟨List.replicate 168 false,
   List.replicate 14 true ++ List.replicate 18 false,
   List.replicate 20 false, List.replicate 12 true⟩

set_option maxRecDepth 4096 in
theorem closestFits : Fits closestWeek := by unfold Fits; decide

#print axioms weeklyShortfall
#print axioms closestFits
