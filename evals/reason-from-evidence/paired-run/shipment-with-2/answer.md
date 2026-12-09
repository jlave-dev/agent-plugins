**Initially, no. After calibration, yes.** Actual dispatch time equals the scanner reading minus the incident offset.

| Incident offset, inclusive | Possible actual dispatch time, inclusive | Missed deadline |
|---|---|---|
| −60 to +60 seconds | 16:59:40 to 17:01:40 | **Consistent with the facts.** At +40 seconds, dispatch occurred exactly at 17:00:00 and met the inclusive deadline. At zero offset, it was 40 seconds late. |
| +10 to +20 seconds | 17:00:20 to 17:00:30 | **Logically entailed.** Even the earliest admissible dispatch was 20 seconds late. |

Lean verified the two initial examples and the calibrated bound for a model using rational seconds, conditional on the stated event match and clock evidence. Replay with `elan run leanprover/lean4:v4.36.0 lean Dispatch.lean`. The proof uses `propext`, `Classical.choice`, and `Quot.sound`. [Proof file](./Dispatch.lean)
