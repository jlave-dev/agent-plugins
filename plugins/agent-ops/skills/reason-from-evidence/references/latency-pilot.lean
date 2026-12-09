-- Run with: elan run leanprover/lean4:v4.36.0 lean latency-pilot.lean
namespace LatencyPilot

-- Shared reported telemetry; times are minutes after 14:00 on the reported clocks.
structure Telemetry where
  rolloutMinute : Nat
  latencyRiseMinute : Nat
  poolFull : Bool
  acquisitionTimeouts : Bool
  normalDatabaseCPU : Bool
  clockSkewBelowOneMinute : Bool
deriving DecidableEq

def report : Telemetry := ⟨3, 5, true, true, true, true⟩

inductive Version | A | B deriving DecidableEq
inductive Period | incident | afterRollback deriving DecidableEq

structure History where
  telemetry : Telemetry
  otherACanaryRetains : Bool
  -- Potential outcome on the affected canary under the selected version,
  -- holding that period's background conditions fixed.
  retains : Period → Version → Bool

-- The hypothetical rollback test adds an unaffected A comparator and two
-- measurements on the affected canary. Its incident-period A outcome is unseen.
def Fits (h : History) : Prop :=
  h.telemetry = report ∧ h.otherACanaryRetains = false ∧
  h.retains .incident .B = true ∧ h.retains .afterRollback .A = false

def ButForB (h : History) : Prop :=
  h.retains .incident .B = true ∧ h.retains .incident .A = false

def versionDriven : History :=
  ⟨report, false, fun _ v => decide (v = .B)⟩

-- A transient lock confined to the affected canary's workload.
def transientLock : History :=
  ⟨report, false, fun t _ => decide (t = .incident)⟩

theorem versionWitness : Fits versionDriven ∧ ButForB versionDriven := by
  simp [Fits, ButForB, versionDriven]

theorem lockWitness : Fits transientLock ∧ ¬ ButForB transientLock := by
  simp [Fits, ButForB, transientLock]

-- If A would have retained before rollback, it would still retain afterward.
-- Allows other conditions to change unless they mask retention under A.
def PersistenceUnderA (h : History) : Prop :=
  h.retains .incident .A = true → h.retains .afterRollback .A = true

theorem causalIffPersistence (h : History) (obs : Fits h) :
    ButForB h ↔ PersistenceUnderA h := by
  obtain ⟨_, _, beforeB, afterA⟩ := obs
  constructor
  · intro cause wasRetained
    rw [cause.2] at wasRetained
    contradiction
  · intro persists
    refine ⟨beforeB, ?_⟩
    cases prev : h.retains .incident .A with
    | false => rfl
    | true =>
      have impossible := persists prev
      rw [afterA] at impossible
      contradiction

#print axioms versionWitness
#print axioms lockWitness
#print axioms causalIffPersistence
end LatencyPilot
