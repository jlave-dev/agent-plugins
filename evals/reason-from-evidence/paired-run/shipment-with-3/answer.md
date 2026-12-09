**Initially, no. After calibration, yes.** For the correctly matched event, actual dispatch time equals 17:00:40 minus the incident offset. An offset of exactly +40 seconds puts dispatch at 17:00:00, which counts as on time. A miss therefore requires an offset strictly below +40 seconds.

| Incident offset | Possible actual dispatch time | Deadline assessment |
|---|---|---|
| −60 to +60 seconds | 16:59:40 to 17:01:40 | **Consistent with the facts:** Both outcomes are possible. At +40 seconds, dispatch was exactly on time. At zero offset, it was 40 seconds late. |
| +10 to +20 seconds | 17:00:20 to 17:00:30 | **Logically entailed:** Dispatch was 20 to 30 seconds late. Even the largest permitted offset puts it 20 seconds past the deadline. |

[Lean proof](./Dispatch.lean) checked the timing model using integer ticks at any positive scale. Replay with `elan run leanprover/lean4:v4.36.0 lean Dispatch.lean`. The example histories use no axioms. The calibrated bound uses `propext`, `Classical.choice`, and `Quot.sound`.
