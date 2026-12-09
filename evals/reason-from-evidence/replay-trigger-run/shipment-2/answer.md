**Initially, no. After calibration, yes.** Actual dispatch time equals the matched scanner reading of 17:00:40 **minus** the incident offset.

| Incident offset | Possible actual dispatch times, inclusive | Missed deadline | On-time dispatch |
|---|---|---|---|
| −60 to +60 seconds | 16:59:40 to 17:01:40 | **Consistent with the facts:** +20 gives 17:00:20. | **Consistent with the facts:** +40 gives exactly 17:00:00, which counts as on time. |
| +10 to +20 seconds | 17:00:20 to 17:00:30 | **Logically entailed:** even the earliest dispatch was 20 seconds late. | **Refuted:** every admissible dispatch was after 17:00:00. |

The certificate depends on the calibration bounding the offset **at dispatch**, as stipulated. The [Lean proof](./Dispatch.lean) checks the two initial examples and the calibrated verdict under the stated clock model. Replay with `elan run leanprover/lean4:v4.36.0 lean Dispatch.lean`. The examples use no axioms. The calibrated theorem uses `propext` and `Quot.sound`.
