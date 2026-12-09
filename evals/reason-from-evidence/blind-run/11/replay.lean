import Std

-- Each entry is one distinct parcel's fixed defect status in its group.
structure Week where
  shared : List Bool
  incumbentOnly : List Bool
  examined : List Bool
  resale : List Bool

def Fits (w : Week) : Prop :=
  w.shared.length = 168 ∧ w.incumbentOnly.length = 32 ∧
  w.incumbentOnly.count true = 14 ∧ w.examined.length = 20 ∧
  w.examined.count true = 0 ∧ w.resale.length = 12

def incumbent (w : Week) := (w.shared ++ w.incumbentOnly).count true
def alternative (w : Week) := (w.shared ++ w.examined ++ w.resale).count true

theorem weeklyBound (w : Week) (h : Fits w) :
    alternative w + 2 ≤ incumbent w := by
  obtain ⟨_, _, hi, _, he, hr⟩ := h
  have bound := List.count_le_length (a := true) (l := w.resale)
  simp only [incumbent, alternative, List.count_append, hi, he]
  omega

-- Concrete distinct parcels can be labelled by their group and list index.
def bestCase : Week :=
  ⟨List.replicate 168 false, List.replicate 14 true ++ List.replicate 18 false,
   List.replicate 20 false, List.replicate 12 true⟩

set_option maxRecDepth 8192 in
theorem attainable : Fits bestCase ∧ alternative bestCase + 2 = incumbent bestCase := by
  unfold Fits
  decide

#print axioms weeklyBound
#print axioms attainable
