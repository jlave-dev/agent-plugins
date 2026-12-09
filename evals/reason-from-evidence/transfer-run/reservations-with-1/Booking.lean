-- Each entry records the total the dispatcher read and the requested bays.
structure Entry where
  seen : Nat
  bays : Nat

def Allowed (e : Entry) := e.seen + e.bays ≤ 10

-- Apply the accepted entries in append order, starting at total t.
def finish (t : Nat) : List Entry → Nat
  | [] => t
  | e :: es => finish (t + e.bays) es

def ValidSerial (t : Nat) : List Entry → Prop
  | [] => True
  | e :: es => e.seen = t ∧ Allowed e ∧ ValidSerial (t + e.bays) es

theorem serialBound (es : List Entry) (t : Nat) (h : t ≤ 10)
    (v : ValidSerial t es) : finish t es ≤ 10 := by
  induction es generalizing t with
  | nil => exact h
  | cons e es ih =>
    obtain ⟨eq, ok, tail⟩ := v
    exact ih _ (eq ▸ ok) tail

def six : Entry := ⟨0, 6⟩

theorem overlappingReads : Allowed six ∧ finish 0 [six, six] = 12 := by simp [Allowed, six, finish]
theorem laterRead : ValidSerial 0 [six] ∧ ¬ Allowed ⟨6, 6⟩ := by simp [Allowed, ValidSerial, six]

#print axioms serialBound
#print axioms overlappingReads
#print axioms laterRead
