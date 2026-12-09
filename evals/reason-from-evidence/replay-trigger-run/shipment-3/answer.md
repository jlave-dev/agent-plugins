**Initially, no. After calibration, yes.** Actual dispatch time equals the recorded `17:00:40` minus the incident offset.

| Incident offset, inclusive | Possible actual dispatch time, inclusive | Verdict |
|---|---|---|
| −60 to +60 seconds | 16:59:40 to 17:01:40 | **Consistent with the facts:** Either outcome fits. An offset of +40 seconds puts dispatch exactly at 17:00:00, which counts as on time. An offset of +10 seconds puts it at 17:00:30, which is late. |
| +10 to +20 seconds | 17:00:20 to 17:00:30 | **Logically entailed:** Even the earliest admissible dispatch missed the deadline by 20 seconds. |

The [Lean proof](./Dispatch.lean) verifies both initial examples and the calibrated bound under the stated event match and clock model. The examples use no axioms. The bound uses Lean’s standard `propext`, `Classical.choice`, and `Quot.sound` axioms. Replay with `elan run leanprover/lean4:v4.36.0 lean Dispatch.lean`.
